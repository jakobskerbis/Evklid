// Predprijava na naročnino (j 2026-11-27, kartica »Da, po 2. 12.«; merilo za s.p. »Uporaba + pripravljenost plačati«:
// ~1.000 registriranih, ≥ 40 % vrnitev po 7 dneh in ~150 »bi plačal«; docs/marza-in-sp.md, poročilo »Evklid – finančna
// vzdržnost«). Dokler prava plačila niso odprta, lahko polnoleten imetnik računa v zavihku Račun izbere »Obvesti me,
// ko bo naročnina odprta«. Shrani se samo čas izbire na obstoječem računu (parents.predprijava_at): brez novih osebnih
// podatkov, brez plačila in brez obveznosti. Skrbnik vidi samo skupno število (server/rast.js growthReport).
// Pošiljanja e-pošte ob odprtju tu ni: to bo ločen korak z odobritvijo j, ko bodo plačila odprta.
import { termsPublished } from "./potrdilo.js";

export function migratePredprijava(db) {
  const cols = db.prepare("PRAGMA table_info(parents)").all().map((c) => c.name);
  if (cols.length && !cols.includes("predprijava_at")) db.exec("ALTER TABLE parents ADD COLUMN predprijava_at TEXT");
}

// Prava plačila so odprta: ključ Stripa ni testni in splošni pogoji so objavljeni (potrdilo.js livePayBlocked).
export const paymentsOpen = (stripe) => !!stripe?.enabled && !stripe.testMode && termsPublished();

// Ponudi se polnoletnemu imetniku z znano starostjo, ki ni gost, ni v pilotu (članom pilota ne ponujamo nakupov,
// j 2026-11-10) in še nima plačane naročnine, dokler prava plačila niso odprta.
export function predprijavaOffered(p, { stripe, minor, pilot, paid }) {
  if (!p || p.is_guest || !p.birth_date || minor || pilot || paid) return false;
  return !paymentsOpen(stripe);
}

// Pogled za zavihek Račun: null = ne ponudi; sicer { on } (ali je izbira vklopljena).
export const predprijavaView = (p, ctx) => (predprijavaOffered(p, ctx) ? { on: !!p.predprijava_at } : null);

// Vklop ali izklop; vrne false, če se ne ponudi (klic se zavrne).
export function setPredprijava(db, p, on, ctx) {
  if (!predprijavaOffered(p, ctx)) return false;
  if (on) db.prepare("UPDATE parents SET predprijava_at = COALESCE(predprijava_at, ?) WHERE id = ?").run(new Date().toISOString(), p.id);
  else db.prepare("UPDATE parents SET predprijava_at = NULL WHERE id = ?").run(p.id);
  return true;
}

// Skupno število (brez skrbnikov in gostov); brez stolpca (baza brez računov) 0.
export function predprijavaCount(db, { adminEmails = [] } = {}) {
  const cols = db.prepare("PRAGMA table_info(parents)").all().map((c) => c.name);
  if (!cols.includes("predprijava_at")) return 0;
  const emails = new Set(adminEmails.map((e) => String(e).trim().toLowerCase()).filter(Boolean));
  return db
    .prepare("SELECT lower(email) AS email, is_admin FROM parents WHERE predprijava_at IS NOT NULL AND COALESCE(is_guest, 0) = 0")
    .all()
    .filter((r) => !r.is_admin && !emails.has(r.email)).length;
}
