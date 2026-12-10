// Nadzorovana zaustavitev strežnika (DATA-002, REV-SRV-001/002; server/index.js ob SIGTERM/SIGINT, objava na Renderju).
//   1. novih povezav ne sprejmemo (server.close), odgovori na obstoječih povezavah keep-alive dobijo »Connection: close«
//      (nova zahteva na njih ne čaka na naslednji krog), nova opravila se ne začnejo (server/proces/opravila.js: poti plačil,
//      izbrisa, webhookov odgovorijo 503, opravila v ozadju se preskočijo), vprašanja v vrsti za AI takoj dobijo
//      obvestilo o posodobitvi;
//   2. čakamo, da se končajo zahteve HTTP v teku, klici AI in opravila. Povezava in opravilo nimata istega življenjskega
//      cikla: opravilo (npr. izbris računa, ki čaka na Stripe) teče naprej, tudi ko odjemalec povezavo prekine;
//   3. po roku (rokMs, največ 25 s; Render pošlje SIGKILL po 30 s) odgovore AI prekinemo z obvestilom in sprožimo signal
//      opravil (klici Stripa, pošte, shrambe se prekinejo, njihova obdelava napake se izvede), nato čakamo še največ
//      cakajMs; kar takrat še teče, zapišemo v dnevnik;
//   4. bazo zapremo (zapis WAL v bazo). Čista zaustavitev (oznaka teka pobrisana, izhod 0) je samo, če so se vsa opravila
//      in klici AI končali in se je baza zaprla. Sicer oznaka teka ostane z razlogom (naslednji zagon šteje nepričakovan
//      zagon in skrbnik dobi e-pošto, server/jedro/zdravje.js) in izhod je 1.
// Zahteve HTTP, ki ob roku še visijo (npr. nedokončano nalaganje), ne pomenijo izgube podatkov: zapremo jih in izstopimo
// čisto (zapisane v dnevnik).
import { opravila as privzetaOpravila } from "../proces/opravila.js";

// Render pošlje SIGKILL 30 s po SIGTERM: rok + čakanje morata biti manj (rezerva za zapiranje baze).
export const RENDER_SIGKILL_MS = 30_000;

// Odprti odgovori. Ob zaprti povezavi odgovori zahtevkov v vrsti iste povezave (HTTP pipelining) ne oddajo »close«,
// zato jih pobriše ena poslušalka na povezavo (ne ena na zahtevek: na povezavi keep-alive bi se kopičile, REV-SRV-002).
export function sledenjeZahtevam(server) {
  const odprte = new Set();
  const poPovezavi = new WeakMap(); // vtičnica → odgovori v teku na njej
  let zapiraj = false;
  // Pred Express (prependListener): oznaka »zapri povezavo« mora biti na odgovoru, preden pot zapiše glave.
  server.prependListener("request", (req, res) => {
    odprte.add(res);
    if (zapiraj) res.shouldKeepAlive = false; // med zaustavitvijo: po tem odgovoru se povezava zapre
    const s = req.socket;
    let naPovezavi = s && poPovezavi.get(s);
    if (s && !naPovezavi) {
      naPovezavi = new Set();
      poPovezavi.set(s, naPovezavi);
      s.once("close", () => {
        for (const r of naPovezavi) odprte.delete(r);
        naPovezavi.clear();
      });
    }
    naPovezavi?.add(res);
    res.once("close", () => {
      odprte.delete(res);
      naPovezavi?.delete(res);
    });
  });
  return {
    odprtih: () => odprte.size,
    zapiraj() {
      zapiraj = true;
      // Odgovori v teku, ki glav še niso poslali, zaprejo povezavo po koncu (keep-alive se ne nadaljuje).
      for (const r of odprte) if (!r.headersSent) r.shouldKeepAlive = false;
    },
  };
}

/**
 * @param {{ server: import("node:http").Server, app: any, store?: { db: any }, zdravje?: any, rokMs: number,
 *   cakajMs?: number, korakMs?: number, log?: Console, izhod?: (code: number) => void, ura?: () => number,
 *   opravila?: ReturnType<typeof import("../proces/opravila.js").ustvariOpravila> }} o
 */
export function ustvariZaustavitev({ server, app, store, zdravje, rokMs, cakajMs = 2000, korakMs = 250, log = console, izhod = (c) => process.exit(c), ura = Date.now, opravila = privzetaOpravila }) {
  if (rokMs + cakajMs >= RENDER_SIGKILL_MS - 1000) throw new Error(`rok zaustavitve ${rokMs} + ${cakajMs} ms ni krajši od ${RENDER_SIGKILL_MS - 1000} ms (Render SIGKILL)`);
  const zahteve = sledenjeZahtevam(server);
  let ustavlja = false;
  const aiVTeku = () => (app.locals.usage?.inflight?.size || 0) + (app.locals.odgovoriVTeku?.() || 0);

  // ostanek: opravila in klici AI, ki se niso končali (null = vse končano).
  function koncaj(razlog, ostanek = null) {
    let napaka = ostanek;
    try {
      if (store?.db && store.db.isOpen !== false) store.db.close();
    } catch (e) {
      log.error?.(`[evklid] zapiranje baze ob zaustavitvi: ${e.message}`);
      napaka = napaka ? `${napaka}; baza ni zaprta` : "baza ni zaprta";
    }
    if (napaka) {
      // Oznaka teka ostane z razlogom: naslednji zagon šteje nepričakovan zagon (stanje, alarm, e-pošta skrbniku).
      zdravje?.sesutje(new Error(napaka), "zaustavitev_nepopolna");
      log.error?.(`[evklid] zaustavitev ni čista (${razlog}): ${napaka}`);
      return izhod(1);
    }
    zdravje?.cistaZaustavitev();
    log.log?.(`[evklid] zaustavljeno (${razlog})`);
    izhod(0);
  }

  function zaustavi(signal) {
    if (ustavlja) return; // drugi SIGTERM/SIGINT med zaustavljanjem nič ne spremeni
    ustavlja = true;
    log.log?.(`[evklid] ${signal}: zaustavljam, čakam na zahteve, opravila in klice AI v teku …`);
    opravila.zapri();
    zahteve.zapiraj();
    server.close(); // Node 22: zapre tudi mirujoče povezave keep-alive
    app.locals.zaustaviOdgovore?.({ samoVrsta: true });
    const t0 = ura();
    let prekinjeno = 0; // čas, ko so bili odgovori AI in opravila po roku prekinjeni
    const tick = () => {
      const ai = aiVTeku();
      const opr = opravila.stevilo();
      const http = zahteve.odprtih();
      if ((ai || http || opr) && !prekinjeno && ura() - t0 > rokMs) {
        prekinjeno = ura();
        const n = app.locals.zaustaviOdgovore?.() || 0;
        if (n) log.log?.(`[evklid] ${n} odgovorov v teku prekinjenih z obvestilom o posodobitvi`);
        if (opr) log.log?.(`[evklid] rok zaustavitve: prekinjam klice opravil v teku (${opravila.seznam().join(", ")})`);
        opravila.prekini();
      }
      if (!ai && !opr && !http) return koncaj(prekinjeno ? "po roku" : "vse zahteve končane");
      server.closeIdleConnections?.(); // povezave, ki so medtem postale mirujoče (zasedenih ne zapre)
      if (prekinjeno && ura() - prekinjeno > cakajMs) {
        server.closeAllConnections?.();
        if (!ai && !opr) {
          log.error?.(`[evklid] zaustavitev: po roku prekinjenih ${http} zahtev HTTP (opravil in klicev AI ni več v teku)`);
          return koncaj("rok");
        }
        // Nečista zaustavitev samo zaradi opravil (podatki, plačila). Klic AI, ki po prekinitvi še ni zapisan, izgubi le
        // zapis stroška (kot prej): v dnevnik, izhod ostane čist.
        if (ai) log.error?.(`[evklid] zaustavitev: po roku ${ai} klicev AI brez zapisa stroška`);
        return koncaj("rok", opr ? `nedokončana opravila: ${opravila.seznam().join(", ")}` : null);
      }
      setTimeout(tick, korakMs); // brez unref: zaustavitev se vedno konča tu
    };
    tick();
  }

  return { zaustavi, zahteve, opravila, get ustavlja() { return ustavlja; } };
}
