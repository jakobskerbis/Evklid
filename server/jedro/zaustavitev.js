// Nadzorovana zaustavitev strežnika (DATA-002; server/index.js ob SIGTERM/SIGINT, objava na Renderju).
// Prej je proces izstopil takoj, ko ni bilo več klicev AI, ne glede na druge zahteve v teku (nalaganje fotografije,
// izbris računa, Stripe), baze pa ni zaprl. Zdaj:
//   1. novih povezav ne sprejmemo (server.close), vprašanja v vrsti za AI takoj dobijo obvestilo o posodobitvi;
//   2. čakamo, da se končajo vse zahteve HTTP v teku (tudi ne-AI) in klici AI (da se zapiše njihov pravi strošek);
//   3. po roku (rokMs, največ 25 s, Render ubije po 30 s) odgovore AI prekinemo z obvestilom (vprašanje ne šteje) in
//      počakamo še največ cakajMs, da se zapišejo in pošljejo; kar takrat še teče, prekinemo in zapišemo v dnevnik;
//   4. bazo zapremo (zapis WAL v bazo), pobrišemo oznako teka (čista zaustavitev) in izstopimo s kodo 0.
// Zahteve štejemo na ravni strežnika HTTP (dogodek »request« do »close« odgovora), brez sprememb v poteh aplikacije.

export function sledenjeZahtevam(server) {
  const odprte = new Set();
  server.on("request", (req, res) => {
    odprte.add(res);
    const konec = () => odprte.delete(res);
    res.once("close", konec);
    // Zahtevki v vrsti iste povezave (HTTP pipelining): ob zaprti povezavi njihov odgovor ne odda »close«.
    req.socket?.once("close", konec);
  });
  return { odprtih: () => odprte.size };
}

/**
 * @param {{ server: import("node:http").Server, app: any, store?: { db: any }, zdravje?: any, rokMs: number,
 *   cakajMs?: number, korakMs?: number, log?: Console, izhod?: (code: number) => void, ura?: () => number }} o
 */
export function ustvariZaustavitev({ server, app, store, zdravje, rokMs, cakajMs = 2000, korakMs = 250, log = console, izhod = (c) => process.exit(c), ura = Date.now }) {
  const zahteve = sledenjeZahtevam(server);
  let ustavlja = false;
  const aiVTeku = () => (app.locals.usage?.inflight?.size || 0) + (app.locals.odgovoriVTeku?.() || 0);

  function koncaj(razlog) {
    try {
      if (store?.db && store.db.isOpen !== false) store.db.close();
    } catch (e) {
      log.error?.(`[evklid] zapiranje baze ob zaustavitvi: ${e.message}`);
    }
    zdravje?.cistaZaustavitev();
    log.log?.(`[evklid] zaustavljeno (${razlog})`);
    izhod(0);
  }

  function zaustavi(signal) {
    if (ustavlja) return;
    ustavlja = true;
    log.log?.(`[evklid] ${signal}: zaustavljam, čakam na zahteve in klice AI v teku …`);
    server.close();
    // Če se zanka dogodkov izprazni pred naslednjim tikom, Node izstopi sam: oznaka teka se pobriše tudi takrat.
    process.once("beforeExit", () => zdravje?.cistaZaustavitev());
    app.locals.zaustaviOdgovore?.({ samoVrsta: true });
    const t0 = ura();
    let prekinjeno = 0; // čas, ko so bili odgovori AI po roku prekinjeni
    const tick = () => {
      const ai = aiVTeku();
      const http = zahteve.odprtih();
      if ((ai || http) && !prekinjeno && ura() - t0 > rokMs) {
        prekinjeno = ura();
        const n = app.locals.zaustaviOdgovore?.() || 0;
        if (n) log.log?.(`[evklid] ${n} odgovorov v teku prekinjenih z obvestilom o posodobitvi`);
      }
      if (!ai && !http) return koncaj(prekinjeno ? "po roku" : "vse zahteve končane");
      if (prekinjeno && ura() - prekinjeno > cakajMs) {
        log.error?.(`[evklid] zaustavitev: po roku prekinjenih ${http} zahtev HTTP in ${ai} klicev AI`);
        server.closeAllConnections?.();
        return koncaj("rok");
      }
      setTimeout(tick, korakMs); // brez unref: zaustavitev se vedno konča tu, s pobrisano oznako teka
    };
    tick();
  }

  return { zaustavi, zahteve, get ustavlja() { return ustavlja; } };
}
