// Skupne vrednosti strežnika aplikacije (del server/app.js, ki ga uporabljajo poti v server/jedro/app-poti-*.js):
// meje slik in besedila, shranjeni odgovori (cacheKey) in besedilo ob posodobitvi. server/app.js jih izvozi naprej.
import crypto from "node:crypto";
import { asksForSolution } from "../instruktor/nacin.js";
import { jeOs } from "../../public/stopnja.js";

export const IMAGE_TYPES = ["image/jpeg", "image/png", "image/webp", "image/gif"];
export const MAX_IMAGE_B64 = 7 * 1024 * 1024; // ~5 MB slike
export const MAX_TEXT = 6000;
export const ANSWER_CACHE = process.env.EVKLID_ANSWER_CACHE !== "0";

// Ključ za ponovno uporabo odgovora: isto prvo vprašanje pri istih nastavitvah.
// mode: način klica (chat/lite/think/deep); pathTopic: tema učne poti (npr. »Začniva s temo …«).
export function cacheKey(text, settings, mode, lite = false, pathTopic = null, weak = [], tier = "osnovna", gender = "") {
  const norm = text.toLowerCase().replace(/\s+/g, " ").replace(/[\s.!?]+$/, "").trim();
  if (norm.length < 8) return null;
  const parts = [norm, settings.subject, settings.track, settings.educational_track, settings.study_program, settings.study_course, settings.curriculum_level, settings.solving_mode, settings.personality_setting, mode === "deep" ? 1 : 0];
  if (mode === "think") parts.push("think");
  if (mode === "mid") parts.push("mid");
  // Pri temi učne poti tudi šibke točke, da se osebni odgovor ne prenese k drugemu učencu.
  if (pathTopic) parts.push(`tema:${pathTopic}`, weak.join(","));
  // Jezik dodamo samo, kadar ni slovenščina, da obstoječi shranjeni odgovori ostanejo veljavni.
  if (settings.language && settings.language !== "sl") parts.push(settings.language);
  if (settings.region && settings.region !== "SI") parts.push(settings.region);
  if (settings.school_system && settings.school_system !== "SI") parts.push(settings.school_system);
  if (settings.dialect) parts.push(`d:${settings.dialect}`);
  // Slovnični spol (server/varnost/ime-oznaka.js, j 18. 11.): odgovor s »si rešila« ne gre fantu. Neznan spol ostane brez
  // dela ključa (model se spolnim oblikam izogiba), zato shranjeni odgovori ostanejo veljavni.
  if (gender === "m" || gender === "z") parts.push(`g:${gender}`);
  if (lite) parts.push("lite");
  // Kratki odgovori brez stikala »Podrobna razlaga« (27. 11.): shranjeni dolgi odgovori se ne vrnejo; ključi
  // vklopljene podrobne razlage ostanejo enaki kot prej.
  // »k2« (1. 12., popravki poziva po meritvi zlatega nabora: goli napačen rezultat, »ne razumem«, Preverba; j na
  // kartici: »Dvigni k1 → k2«): odgovori s »k1« so nastali pod starim pozivom in se ne vrnejo. Ključi podrobne
  // razlage in lahkega načina ostanejo. Če se katera od teh sprememb poziva vrne po začetku pilota, oznako zamenjaj
  // še enkrat, sicer se do 30 dni vračajo odgovori vrnjene različice.
  else if (settings.detailed === false) parts.push("k2"); // normalizeSettings: privzeto false
  // Način B v krajši obliki (rezultat v prvem stavku, 17. 11.): shranjeni dolgi odgovori se ne vrnejo več, tudi ne ob
  // prošnji za celo rešitev v načinu A; ključi običajnih vprašanj v načinu A ostanejo.
  // »b3« (17. 11., Preizkus 3): vsi deli naloge v enem odgovoru, krajše za OŠ 1.–4., graf narisan; odgovori z »b2« se ne vrnejo.
  // »b5« (18. 11., Preizkus 3, krog 2, PR #836; »b4« je #835): ena definicija seznama vaj, deli z drugim postopkom so ena
  // naloga, OŠ 1.–4. brez »Preverimo«; odgovori z »b3« in »b4« se ne vrnejo.
  // »b6« (18. 11., meritev po #836): OŠ 1.–4. kratko tudi pri »zakaj«; odgovori z »b5« se ne vrnejo.
  // Izrecna prošnja za rešitev v načinu A (server/instruktor/nacin.js, #879): shranjeni odgovori z vodenjem se ne vrnejo.
  if (settings.solving_mode === "B" || /celo\w* rešit|načinu? b\b/i.test(norm) || asksForSolution(norm)) parts.push("b6");
  // »a1« (18. 11., pregled #841): v načinu A je Pojmovno vprašanje za OŠ 1.–4. krajše (dva do trije stavki); le ti ključi
  // načina A se zamenjajo, ključi drugih razredov ostanejo.
  else if (jeOs(settings) && /^[1-4]\.\s*razred/.test(String(settings.curriculum_level || ""))) parts.push("a1");
  // Samo rezultat pri eni nalogi (17. 11., #799): shranjeni dolgi odgovori na isto besedilo se ne vrnejo več.
  // »r2« (17. 11., Preizkus 3): pri podvprašanjih rezultat vsakega dela; odgovori z »r1« se ne vrnejo.
  // »r3« (18. 11., meritev po #836): samo rezultat brez okvirja »Zapomni si«; odgovori z »r2« se ne vrnejo.
  if (/samo (?:končn\w* )?rezultat|brez postopka/i.test(norm)) parts.push("r3");
  // »moram oddati« (17. 11., Preizkus 3, pregled #811): Domača naloga za oddajo loči podvprašanja od seznama vaj;
  // shranjeni odgovori na tako besedilo se ne vrnejo (tudi v načinu A).
  if (/moram oddat/i.test(norm)) parts.push("o1");
  // Zahtevnost po rezultatih učenca (osnovna je privzeta, da shranjeni odgovori ostanejo veljavni).
  if (tier && tier !== "osnovna") parts.push(`zahtevnost:${tier}`);
  return crypto.createHash("sha256").update(parts.join("|")).digest("hex");
}

// Odgovor, ki ga je prekinila zaustavitev strežnika (objava nove različice): odjemalec pokaže svoje besedilo
// (public/app.js, off.serverBusy v jeziku vmesnika), to je za mobilno aplikacijo in starejše odjemalce.
export const POSODOBITEV_TEXT = "Evklid se posodablja. Pošlji vprašanje znova čez minuto.";
