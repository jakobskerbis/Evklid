/-
vir: content/lessons/MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom.md
sha256: 5a6966295f37c9f60e9c3347e1411ea26b1592236f2456b3fc4f9b325e44b365
Model: parameter in neznanke so realna števila, rešitev neenačbe ali enačbe je ↔ oziroma množica {x | …}. Premica je množica
  točk y = kx + n (`premica`) ali ax + by = c (`premicaS`); »se sekata« = natanko ena skupna točka, »vzporedni« = različni
  množici brez skupne točke (pri y = kx + n z enakim k), »sovpadata« = enaki množici, »pravokotni« = vsak premik po prvi
  ima z vsakim premikom po drugi skalarni produkt 0, »neskončno rešitev« = Set.Infinite ali vse
  točke iste premice. Enote (mg, h) so izpuščene, čas je t ≥ 0.
Ni v Leanu: zgodovina (Viète) in zdravniški zgledi kot modeli, prekratka obrazca 20 + at ≥ 12 in 30 + at ≤ 45 (rešena sta v
  `r1_minus2`, `r1_plus3`, `r1_nic`, `p4`); zapisa sistemov {…} (definiciji `sistem4`, `sistemN2`); risbe, drsnik in simulacija;
  »determinanta« kot poimenovanje; prekratka vrstica »a ≠ 0 | ena« in glavi preglednic v Povzetku (vsebina: `zdruzena`,
  `enacba_ena`); navodila (»preveri s konkretno vrednostjo«, »poišči vrednosti, kjer je a = 0«, razvrščanje korakov v Preveri se 5);
  planinske poti kot opis (garaža: `obrat`); vprašanja, besedila nalog, točkovanje, ponujeni odgovori in Juretovi koraki A–D
  (ovrednoteni v `preveri_3`, `preveri_3_b`, `preveri_3_d`). Naloga 2 e) je dokazana v branju »kadar ima sistem natanko eno rešitev«
  (`m2_e_ena`); kot opomba je dokazano še, da pri m = 3 (neskončno rešitev) na y = 2x leži (3/8, 3/4).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.EnacbeNeenacbeInSistemiSParametrom

/-! ## Razlaga 1: en bolnik -/

/-- Razlaga 1, RACUN: pri a = −2: 20 − 2t ≥ 12 ⇔ −2t ≥ −8 ⇔ t ≤ 4 (zdravilo deluje 4 ure).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r1-minus2
besedilo: »Dobimo $-2t \ge -8$. Delimo z negativnim številom $-2$, zato se znak obrne: $t \le 4$. Zdravilo deluje $4$ ure.« -/
theorem r1_minus2 (t : ℝ) : 20 + (-2) * t ≥ 12 ↔ t ≤ 4 := by
  calc 20 + (-2) * t ≥ 12 ↔ -2 * t ≥ -8 := by constructor <;> intro h <;> linarith
    _ ↔ t ≤ 4 := by constructor <;> intro h <;> linarith

/-- Razlaga 1, RACUN: pri a = 3: 20 + 3t ≥ 12 ⇔ 3t ≥ −8 ⇔ t ≥ −8/3; to velja za vsak t ≥ 0.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r1-plus3
besedilo: »Pri $a = 3$ (dovajanje prevlada) je $3t \ge -8$, torej $t \ge -\dfrac{8}{3}$. To velja za vsak $t \ge 0$: zdravilo deluje ves čas.« -/
theorem r1_plus3 (t : ℝ) : (20 + 3 * t ≥ 12 ↔ t ≥ -8 / 3) ∧ (0 ≤ t → 20 + 3 * t ≥ 12) := by
  refine ⟨?_, fun h => by linarith⟩
  calc 20 + 3 * t ≥ 12 ↔ 3 * t ≥ -8 := by constructor <;> intro h <;> linarith
    _ ↔ t ≥ -8 / 3 := by constructor <;> intro h <;> linarith
/-- Predpostavke trditve `r1_plus3` se dajo izpolniti (t = 1). -/
example := (r1_plus3 1).2 (by norm_num)

/-- Razlaga 1: pri a = 0: 0·t ≥ −8 velja vedno.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r1-nic
besedilo: »Pri $a = 0$ dobimo $0 \cdot t \ge -8$, kar prav tako velja vedno.« -/
theorem r1_nic (t : ℝ) : 20 + 0 * t ≥ (12:ℝ) := by linarith

/-! ## Razlaga 2: neenačba ax > b -/

/-- Razlaga 2: ax > b delimo z a: pri a > 0 znak ostane, pri a < 0 se obrne, ax/a = x za a ≠ 0; pri a = 0 deljenje ni
mogoče, ker 0·x ne določa x (0·1 = 0·2).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r2-deljenje
besedilo: »Deliti smemo le z $a \neq 0$, pri negativnem $a$ pa se znak obrne« -/
theorem r2_deljenje (a b x : ℝ) : (0 < a → (a * x > b ↔ a * x / a > b / a)) ∧
    (a < 0 → (a * x > b ↔ a * x / a < b / a)) ∧ (a ≠ 0 → a * x / a = x) ∧ (0 : ℝ) * 1 = 0 * 2 :=
  ⟨fun ha => (div_lt_div_iff_of_pos_right ha).symm, fun ha => (div_lt_div_right_of_neg ha).symm,
    mul_div_cancel_left₀ x, by norm_num⟩
/-- Predpostavke trditve `r2_deljenje` se dajo izpolniti (a = 2 in a = −2). -/
example := And.intro ((r2_deljenje 2 3 5).1 (by norm_num))
  (And.intro ((r2_deljenje (-2) 3 5).2.1 (by norm_num)) ((r2_deljenje (-2) 3 5).2.2.1 (by norm_num)))

/-- Razlaga 2, Ustno 1, Povzetek: pri a > 0 je ax > b ⇔ x > b/a.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#neen-poz
besedilo: »Za $a > 0$ obe strani delimo s pozitivnim številom, znak ostane in rešitev je $x > \dfrac{b}{a}$.« -/
theorem neen_poz (a b x : ℝ) (ha : 0 < a) : a * x > b ↔ x > b / a := by
  rw [gt_iff_lt, gt_iff_lt, div_lt_iff₀ ha]
  constructor <;> intro h <;> linarith

/-- Predpostavka `neen_poz` se da izpolniti (a = 2). -/
example := neen_poz 2 3 5 (by norm_num)

/-- Razlaga 2, Ustno 1, Povzetek: pri a < 0 je ax > b ⇔ x < b/a (znak obrnjen).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#neen-neg
besedilo: »Za $a < 0$ delimo z negativnim številom, zato se znak obrne in rešitev je $x < \dfrac{b}{a}$.« -/
theorem neen_neg (a b x : ℝ) (ha : a < 0) : a * x > b ↔ x < b / a := by
  rw [gt_iff_lt, lt_div_iff_of_neg ha]
  constructor <;> intro h <;> linarith

/-- Predpostavka `neen_neg` se da izpolniti (a = −2). -/
example := neen_neg (-2) 3 (-4) (by norm_num)

/-- Razlaga 2, Ustno 1, Pogoste napake 3: pri a = 0 je 0·x > b za vsak x, če je b < 0.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#neen-nic-vsi
besedilo: »Ta neenačba velja za vsak $x$, če je $b < 0$« -/
theorem neen_nic_vsi (b : ℝ) (hb : b < 0) : ∀ x : ℝ, 0 * x > b := by
  intro x; simpa using hb

/-- Predpostavka `neen_nic_vsi` se da izpolniti (b = −1). -/
example := neen_nic_vsi (-1) (by norm_num)

/-- Razlaga 2, Ustno 1: pri a = 0 in b ≥ 0 neenačba 0·x > b nima rešitve.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#neen-nic-noben
besedilo: »in za noben $x$, če je $b \ge 0$« -/
theorem neen_nic_noben (b : ℝ) (hb : 0 ≤ b) : ∀ x : ℝ, ¬ (0 * x > b) := by
  intro x h; simp at h; linarith

/-- Predpostavka `neen_nic_noben` se da izpolniti (b = 0). -/
example := neen_nic_noben 0 le_rfl

/-- Razlaga 2 in Povzetek, preglednica: pri a > 0 je množica rešitev ax > b enaka (b/a, ∞).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#tabela-poz
besedilo: »| $a > 0$ | $x > \frac{b}{a}$ |« -/
theorem tabela_poz (a b : ℝ) (ha : a > 0) : {x : ℝ | a * x > b} = Set.Ioi (b / a) :=
  Set.ext fun x => neen_poz a b x ha
/-- Predpostavka trditve `tabela_poz` se da izpolniti (2x > 6). -/
example := tabela_poz 2 6 (by norm_num)

/-- Razlaga 2 in Povzetek, preglednica: pri a < 0 je množica rešitev ax > b enaka (−∞, b/a).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#tabela-neg
besedilo: »| $a < 0$ | $x < \frac{b}{a}$« -/
theorem tabela_neg (a b : ℝ) (ha : a < 0) : {x : ℝ | a * x > b} = Set.Iio (b / a) :=
  Set.ext fun x => neen_neg a b x ha
/-- Predpostavka trditve `tabela_neg` se da izpolniti (−2x > −8). -/
example := tabela_neg (-2) (-8) (by norm_num)

/-- Razlaga 2, preglednica: pri a = 0 in b < 0 je rešitev ax > b vsak x ∈ ℝ.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#tabela-vsi
besedilo: »| $a = 0$, $b < 0$ | vsak $x \in \mathbb{R}$ |« -/
theorem tabela_vsi (a b : ℝ) (ha : a = 0) (hb : b < 0) : {x : ℝ | a * x > b} = Set.univ := by
  subst ha; exact Set.eq_univ_of_forall (neen_nic_vsi b hb)
/-- Predpostavki trditve `tabela_vsi` se dasta izpolniti (0·x > −8). -/
example := tabela_vsi 0 (-8) rfl (by norm_num)

/-- Razlaga 2, preglednica: pri a = 0 in b ≥ 0 neenačba ax > b nima rešitve.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#tabela-noben
besedilo: »| $a = 0$, $b \ge 0$ | ni rešitve |« -/
theorem tabela_noben (a b : ℝ) (ha : a = 0) (hb : b ≥ 0) : {x : ℝ | a * x > b} = ∅ := by
  subst ha; exact Set.eq_empty_of_forall_notMem (neen_nic_noben b hb)
/-- Predpostavki trditve `tabela_noben` se dasta izpolniti (0·x > 4). -/
example := tabela_noben 0 4 rfl (by norm_num)

/-- Razlaga 2: pri a = 0 je 0·x > b za vsak x isto kot 0 > b, zato velja za vse x ali za nobenega; 0·x ≥ b je isto kot
0 ≥ b, zato pri b = 0 rešitev tvorijo vsa realna števila.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r2-zadnji-vrstici
besedilo: »Zadnji vrstici sledita iz neenačbe $0 > b$, v kateri $x$ sploh ne nastopa: ali velja za vse $x$ ali za nobenega. Pri nestrogi neenačbi $ax \ge b$ in $a = 0$ preveriš $0 \ge b$, zato pri $b = 0$ rešitev tvorijo vsa realna števila.« -/
theorem r2_zadnji_vrstici (b : ℝ) : (∀ x : ℝ, (0 * x > b ↔ 0 > b)) ∧
    ((∀ x : ℝ, 0 * x > b) ∨ ∀ x : ℝ, ¬ 0 * x > b) ∧ (∀ x : ℝ, (0 * x ≥ b ↔ 0 ≥ b)) ∧
    {x : ℝ | 0 * x ≥ 0} = Set.univ := by
  refine ⟨fun x => by rw [zero_mul], ?_, fun x => by rw [zero_mul], Set.eq_univ_of_forall fun x => ?_⟩
  · rcases lt_or_ge b 0 with h | h
    · exact Or.inl (neen_nic_vsi b h)
    · exact Or.inr (neen_nic_noben b h)
  · rw [Set.mem_ofPred_eq, zero_mul]

/-- Razlaga 2, Pogoste napake 3: pri ax ≥ b in a = b = 0 so rešitev vsa realna števila (0 ≥ 0 velja,
0 > 0 ne).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#neen-nestroga-nic
besedilo: »Pazi še na strogost: $0 > 0$ ne velja, $0 \ge 0$ velja.« -/
theorem neen_nestroga_nic (x : ℝ) : 0 * x ≥ (0:ℝ) ∧ ¬ (0 * x > (0:ℝ)) := by
  constructor <;> simp

/-- Razlaga 2: koeficient m − 1 je pozitiven za m > 1, negativen za m < 1, enak 0 pri m = 1.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r2-koeficient
besedilo: »Pri $(m-1)x > 3$ je koeficient $m - 1$: pozitiven za $m > 1$, negativen za $m < 1$, enak $0$ pri $m = 1$.« -/
theorem r2_koeficient (m : ℝ) : (m > 1 ↔ m - 1 > 0) ∧ (m < 1 ↔ m - 1 < 0) ∧ (m = 1 ↔ m - 1 = 0) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Razlaga 2, Premisli (Ana): pri m = 0 x = 0 ni rešitev −x > 3 (0 > 3 ne velja), po Aninem zapisu pa bi bil
(0 > 3/(0 − 1) = −3); za m < 1 je rešitev x < 3/(m − 1).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r2-ana
besedilo: »Pri $m = 0$ je neenačba $-x > 3$, za $x = 0$ dobimo $0 > 3$, kar ne velja. Po Aninem zapisu pa bi bil $x = 0$ rešitev, saj je $0 > -3$. Za $m < 1$ je koeficient negativen in znak se obrne: $x < \dfrac{3}{m-1}$.« -/
theorem r2_ana : ¬ ((0 - 1) * (0:ℝ) > 3) ∧ (0:ℝ) > 3 / (0 - 1) ∧
    ∀ m x : ℝ, m < 1 → ((m - 1) * x > 3 ↔ x < 3 / (m - 1)) := by
  refine ⟨by norm_num, by norm_num, fun m x hm => neen_neg (m - 1) 3 x (by linarith)⟩
/-- Predpostavke trditve `r2_ana` se dajo izpolniti (m = 0, x = −4). -/
example := r2_ana.2.2 0 (-4) (by norm_num)

/-! ## Razlaga 3: enačba ax = b -/

/-- Razlaga 3, Povzetek: pri a ≠ 0 je ax = b ⇔ x = b/a (ena rešitev).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#enacba-ena
besedilo: »$ax = b$, $a \ne 0$: ena rešitev $x = \frac{b}{a}$« -/
theorem enacba_ena (a b x : ℝ) (ha : a ≠ 0) : a * x = b ↔ x = b / a := by
  rw [eq_div_iff ha]
  constructor <;> intro h <;> linarith

/-- Predpostavka `enacba_ena` se da izpolniti (a = 3). -/
example := enacba_ena 3 180 60 (by norm_num)

/-- Razlaga 3, Povzetek, Ustno 3: pri a = 0, b ≠ 0 ni rešitve (npr. 0 = 5, 0 = 8).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#enacba-nobena
besedilo: »pri $a = 0$ in $b \neq 0$ nobene« -/
theorem enacba_nobena (b : ℝ) (hb : b ≠ 0) : ∀ x : ℝ, 0 * x ≠ b := by
  intro x h; simp at h; exact hb h.symm

/-- Predpostavka `enacba_nobena` se da izpolniti (b = 5). -/
example := enacba_nobena 5 (by norm_num)

/-- Razlaga 3, Povzetek, Ustno 3, Pogoste napake 4: pri a = b = 0 je rešitev vsak x (0 = 0 ne pomeni x = 0).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#enacba-vse
besedilo: »pri $a = 0$ in $b = 0$ pa je rešitev vsako realno število« -/
theorem enacba_vse (x : ℝ) : 0 * x = (0:ℝ) := by ring

/-- Razlaga 3, RACUN: m² − 4 = (m − 2)(m + 2) in (m − 2)/((m − 2)(m + 2)) = 1/(m + 2) za m ≠ ±2.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r3-razstavi
besedilo: »Koeficient razstavimo: $(m-2)(m+2)x = m - 2$.« -/
theorem r3_razstavi (m : ℝ) (h2 : m ≠ 2) (_h2' : m ≠ -2) :
    m ^ 2 - 4 = (m - 2) * (m + 2) ∧ (m - 2) / ((m - 2) * (m + 2)) = 1 / (m + 2) := by
  have ha : m - 2 ≠ 0 := sub_ne_zero.mpr h2
  refine ⟨by ring, ?_⟩
  rw [div_mul_eq_div_div, div_self ha]

/-- Predpostavki `r3_razstavi` se dasta izpolniti (m = 1). -/
example := r3_razstavi 1 (by norm_num) (by norm_num)

/-- Razlaga 3: za m ≠ ±2 je (m² − 4)x = m − 2 ⇔ x = 1/(m + 2).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r3-ena
besedilo: »Za $m \neq 2$ in $m \neq -2$: $x = \dfrac{m-2}{(m-2)(m+2)} = \dfrac{1}{m+2}$.« -/
theorem r3_ena (m x : ℝ) (h2 : m ≠ 2) (h2' : m ≠ -2) : (m ^ 2 - 4) * x = m - 2 ↔ x = 1 / (m + 2) := by
  have ha : m - 2 ≠ 0 := sub_ne_zero.mpr h2
  have hb : m + 2 ≠ 0 := fun h => h2' (by linarith)
  rw [eq_div_iff hb]
  constructor
  · intro h
    have : (m - 2) * (x * (m + 2) - 1) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 ha
    · linarith
  · intro h; linear_combination (m - 2) * h

/-- Predpostavki `r3_ena` se dasta izpolniti (m = 1). -/
example := r3_ena 1 (1 / 3) (by norm_num) (by norm_num)

/-- Razlaga 3, RACUN: pri m = 1 je (1² − 4)x = 1 − 2 ⇔ x = 1/3 (= 1/(1 + 2)).
pomozno – le vrstica bloka RACUN (preizkus pri m = 1); v vidnem besedilu tega primera ni -/
theorem r3_m1 (x : ℝ) : (1 ^ 2 - 4) * x = 1 - 2 ↔ x = 1 / 3 :=
  ⟨fun h => by linarith, fun h => by subst h; norm_num⟩

/-- Razlaga 3: pri m = 2 je enačba 0·x = 0 (vsak x), pri m = −2 je 0·x = −4 (rešitve ni).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r3-posebni
besedilo: »Za $m = 2$: $0 \cdot x = 0$, rešitev je vsako realno število. - Za $m = -2$: $0 \cdot x = -4$, rešitve ni.« -/
theorem r3_posebni (x : ℝ) : ((2:ℝ) ^ 2 - 4) * x = 2 - 2 ∧ ¬ (((-2:ℝ) ^ 2 - 4) * x = -2 - 2) := by
  constructor
  · ring
  · intro h; norm_num at h

/-- Razlaga 3: pri m = 2 je (m² − 4)x = m − 2 enačba 0·x = 0, množica rešitev je ℝ.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r3-m2
besedilo: »Za $m = 2$: $0 \cdot x = 0$, rešitev je vsako realno število.« -/
theorem r3_m2 (m : ℝ) (hm : m = 2) : (∀ x, ((m ^ 2 - 4) * x = m - 2 ↔ 0 * x = 0)) ∧
    {x : ℝ | (m ^ 2 - 4) * x = m - 2} = Set.univ := by
  subst hm
  exact ⟨fun x => by norm_num, Set.eq_univ_of_forall fun x => (r3_posebni x).1⟩
/-- Predpostavka trditve `r3_m2` se da izpolniti. -/
example := r3_m2 2 rfl

/-- Razlaga 3: pri m = −2 je (m² − 4)x = m − 2 enačba 0·x = −4, ki nima rešitve.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r3-m-minus2
besedilo: »Za $m = -2$: $0 \cdot x = -4$, rešitve ni.« -/
theorem r3_m_minus2 (m : ℝ) (hm : m = -2) : (∀ x, ((m ^ 2 - 4) * x = m - 2 ↔ 0 * x = -4)) ∧
    ¬ ∃ x : ℝ, (m ^ 2 - 4) * x = m - 2 := by
  subst hm
  exact ⟨fun x => by norm_num, fun ⟨x, hx⟩ => (r3_posebni x).2 hx⟩
/-- Predpostavka trditve `r3_m_minus2` se da izpolniti. -/
example := r3_m_minus2 (-2) rfl

/-! ## Razlaga 4: sistem s parametrom -/

/-- Pomožno: sistem iz Razlage 4: y = mx + 1, y = (m² − 2)x + m − 1. -/
def sistem4 (m x y : ℝ) : Prop := y = m * x + 1 ∧ y = (m ^ 2 - 2) * x + m - 1

/-- Razlaga 4, RACUN: pri m = 1 (y = x + 1, y = −x) je x + 1 = −x ⇔ x = −1/2, rešitev natanko (−1/2, 1/2).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r4-m1
besedilo: »Izenačimo: $x + 1 = -x$, torej $x = -\dfrac{1}{2}$ in $y = \dfrac{1}{2}$.« -/
theorem r4_m1 (x y : ℝ) : (x + 1 = -x ↔ x = -1 / 2) ∧ (sistem4 1 x y ↔ (x = -1 / 2 ∧ y = 1 / 2)) := by
  refine ⟨⟨fun h => by linarith, fun h => by subst h; norm_num⟩, ?_⟩
  unfold sistem4
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> nlinarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Razlaga 4, RACUN: mx + 1 = (m² − 2)x + m − 1 ⇔ (m − m² + 2)x = m − 2, in m − m² + 2 = −(m − 2)(m + 1).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r4-izenaci
besedilo: »Izenačimo desni strani: $mx + 1 = (m^2 - 2)x + m - 1$. Člene z $x$ zberemo na levi: $(m - m^2 + 2)x = m - 2$. Koeficient razstavimo, $m - m^2 + 2 = -(m-2)(m+1)$« -/
theorem r4_izenaci (m x : ℝ) : (m * x + 1 = (m ^ 2 - 2) * x + m - 1 ↔ (m - m ^ 2 + 2) * x = m - 2) ∧
    m - m ^ 2 + 2 = -(m - 2) * (m + 1) :=
  ⟨⟨fun h => by linear_combination h, fun h => by linear_combination h⟩, by ring⟩

/-- Razlaga 4, RACUN: za m ≠ 2, −1 ima sistem natanko rešitev x = −1/(m + 1), y = m·x + 1 = 1/(m + 1).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r4-ena
besedilo: »Za $m \neq 2$ in $m \neq -1$: $x = -\dfrac{1}{m+1}$ in $y = mx + 1 = \dfrac{1}{m+1}$. Ena rešitev.« -/
theorem r4_ena (m x y : ℝ) (h2 : m ≠ 2) (h1 : m ≠ -1) :
    sistem4 m x y ↔ (x = -1 / (m + 1) ∧ y = 1 / (m + 1)) := by
  have ha : m - 2 ≠ 0 := sub_ne_zero.mpr h2
  have hb : m + 1 ≠ 0 := fun h => h1 (by linarith)
  unfold sistem4
  rw [eq_div_iff hb, eq_div_iff hb]
  constructor
  · rintro ⟨e1, e2⟩
    have : (m - 2) * ((m + 1) * x + 1) = 0 := by linear_combination e1 - e2
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 ha
    · exact ⟨by linarith, by rw [e1]; linear_combination m * h0⟩
  · rintro ⟨e1, e2⟩
    have hx : x = -1 / (m + 1) := by rw [eq_div_iff hb]; exact e1
    have hy : y = 1 / (m + 1) := by rw [eq_div_iff hb]; exact e2
    subst hx hy
    constructor <;> field_simp <;> ring

/-- Predpostavki `r4_ena` se dasta izpolniti (m = 1). -/
example := r4_ena 1 (-1 / 2) (1 / 2) (by norm_num) (by norm_num)

/-- Razlaga 4, RACUN: m·(−1/(m + 1)) + 1 = 1/(m + 1) (za m ≠ −1); pri m = 1 formula da (−1/2, 1/2),
pri m = 3 (−1/4, 1/4).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r4-preizkus
besedilo: »Preizkus pri $m = 1$: formula da $x = -\dfrac{1}{2}$ in $y = \dfrac{1}{2}$, enako kot zgoraj.« -/
theorem r4_preizkus (m : ℝ) (h1 : m ≠ -1) : m * (-1 / (m + 1)) + 1 = 1 / (m + 1) ∧
    (-1:ℝ) / (1 + 1) = -1 / 2 ∧ (1:ℝ) / (1 + 1) = 1 / 2 ∧ (-1:ℝ) / (3 + 1) = -1 / 4 := by
  have hb : m + 1 ≠ 0 := fun h => h1 (by linarith)
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  field_simp; ring

/-- Predpostavka `r4_preizkus` se da izpolniti (m = 1). -/
example := r4_preizkus 1 (by norm_num)

/-- Razlaga 4, RACUN (m = 3): y = 3x + 1, y = 7x + 2 ima natanko rešitev (−1/4, 1/4).
pomozno – le vrstica bloka RACUN (sistem pri m = 3); v vidnem besedilu tega primera ni -/
theorem r4_m3 (x y : ℝ) : sistem4 3 x y ↔ (x = -1 / 4 ∧ y = 1 / 4) := by
  rw [r4_ena 3 x y (by norm_num) (by norm_num)]; norm_num

/-- Razlaga 4: pri m = 2 sta obe enačbi y = 2x + 1 (0·x = 0, neskončno rešitev).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r4-m2
besedilo: »Za $m = 2$: $0 \cdot x = 0$. Obe enačbi sta $y = 2x + 1$: neskončno rešitev.« -/
theorem r4_m2 (x y : ℝ) : sistem4 2 x y ↔ y = 2 * x + 1 := by
  unfold sistem4
  constructor
  · rintro ⟨h, _⟩; exact h
  · intro h; exact ⟨h, by rw [h]; ring⟩

/-- Razlaga 4: pri m = −1 sta premici y = −x + 1 in y = −x − 2 (0·x = −3), rešitve ni.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r4-m-minus1
besedilo: »Za $m = -1$: $0 \cdot x = -3$. Premici $y = -x + 1$ in $y = -x - 2$ sta vzporedni: rešitve ni.« -/
theorem r4_m_minus1 (x y : ℝ) : ((-1) * x + 1 = -x + 1 ∧ ((-1:ℝ) ^ 2 - 2) * x + (-1) - 1 = -x - 2) ∧
    ¬ sistem4 (-1) x y := by
  refine ⟨⟨by ring, by ring⟩, ?_⟩
  unfold sistem4
  rintro ⟨h1, h2⟩
  nlinarith

/-- Razlaga 4, Premisli: smerna koeficienta m in m² − 2 sta enaka natanko pri m = 2 ali m = −1; pri m = 2 sta
začetni vrednosti 1 in 2 − 1 = 1 enaki, pri m = −1 sta 1 in −2 različni.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r4-premisli
besedilo: »Smerna koeficienta sta $m$ in $m^2 - 2$; enaka sta, ko je $m^2 - m - 2 = 0$, torej pri $m = 2$ in $m = -1$.« -/
theorem r4_premisli (m : ℝ) : (m = m ^ 2 - 2 ↔ m = 2 ∨ m = -1) ∧ (2:ℝ) - 1 = 1 ∧ (-1:ℝ) - 1 ≠ 1 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  constructor
  · intro h
    have : (m - 2) * (m + 1) = 0 := by linear_combination -h
    rcases mul_eq_zero.mp this with h0 | h0
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- Premica y = kx + n kot množica točk. -/
def premica (k n : ℝ) : Set (ℝ × ℝ) := {p | p.2 = k * p.1 + n}

/-- Premica ax + by = c kot množica točk. -/
def premicaS (a b c : ℝ) : Set (ℝ × ℝ) := {p | a * p.1 + b * p.2 = c}

/-- Na premici y = kx + n je neskončno točk.
pomozno -/
theorem premica_neskoncna (k n : ℝ) : (premica k n).Infinite :=
  Set.infinite_of_injective_forall_mem (f := fun x : ℝ => (x, k * x + n))
    (fun _ _ h => congrArg Prod.fst h) fun x => by simp only [premica, Set.mem_ofPred_eq]

/-- Razlaga 4: rešitve sistema (skupne točke premic y = mx + 1 in y = (m² − 2)x + m − 1) so natanko točke (x, mx + 1), kjer x
reši združeno enačbo Ax = B z A = −(m − 2)(m + 1), B = m − 2; različnim x pripadajo različne točke.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#r4-zdruzitev
besedilo: »Ko enačbe sistema združimo v eno enačbo $Ax = B$ (tu $A = -(m-2)(m+1)$, $B = m - 2$)« -/
theorem r4_zdruzitev (m : ℝ) :
    {p : ℝ × ℝ | sistem4 m p.1 p.2} = premica m 1 ∩ premica (m ^ 2 - 2) (m - 1) ∧
    {p : ℝ × ℝ | sistem4 m p.1 p.2} = (fun x : ℝ => (x, m * x + 1)) '' {x | -(m - 2) * (m + 1) * x = m - 2} ∧
    Function.Injective (fun x : ℝ => (x, m * x + 1)) := by
  refine ⟨?_, ?_, fun _ _ h => congrArg Prod.fst h⟩
  · ext ⟨x, y⟩
    simp only [sistem4, premica, Set.mem_inter_iff, Set.mem_ofPred_eq, add_sub_assoc]
  · ext ⟨x, y⟩
    simp only [sistem4, Set.mem_ofPred_eq, Set.mem_image, Prod.mk.injEq]
    constructor
    · rintro ⟨h1, h2⟩; exact ⟨x, by linear_combination h2 - h1, rfl, h1.symm⟩
    · rintro ⟨x, h, rfl, rfl⟩; exact ⟨rfl, by linear_combination h⟩

/-- Razlaga 4: premici y = k₁x + n₁, y = k₂x + n₂ združimo v Ax = B z A = k₁ − k₂, B = n₂ − n₁; pri A ≠ 0 imata natanko eno
skupno točko (sekata se).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#lega-sekata
besedilo: »$A \neq 0$: ena rešitev, premici se sekata;« -/
theorem lega_sekata (k₁ n₁ k₂ n₂ : ℝ) (hA : k₁ - k₂ ≠ 0) :
    (∀ x, (k₁ * x + n₁ = k₂ * x + n₂ ↔ (k₁ - k₂) * x = n₂ - n₁)) ∧ ∃! p, p ∈ premica k₁ n₁ ∩ premica k₂ n₂ := by
  have hc : (n₂ - n₁) / (k₁ - k₂) * (k₁ - k₂) = n₂ - n₁ := div_mul_cancel₀ _ hA
  refine ⟨fun x => ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨((n₂ - n₁) / (k₁ - k₂), k₁ * ((n₂ - n₁) / (k₁ - k₂)) + n₁), ⟨?_, ?_⟩, ?_⟩⟩
  · simp only [premica, Set.mem_ofPred_eq]
  · simp only [premica, Set.mem_ofPred_eq]; linear_combination hc
  · rintro ⟨x, y⟩ ⟨h1, h2⟩
    simp only [premica, Set.mem_ofPred_eq] at h1 h2
    have hx : x = (n₂ - n₁) / (k₁ - k₂) := by rw [eq_div_iff hA]; linear_combination h2 - h1
    rw [Prod.mk.injEq]; exact ⟨hx, by rw [h1, hx]⟩
/-- Predpostavka trditve `lega_sekata` se da izpolniti (sistem pri m = 1: y = x + 1, y = −x). -/
example := lega_sekata 1 1 (-1) 0 (by norm_num)

/-- Razlaga 4: pri A = k₁ − k₂ = 0, B = n₂ − n₁ ≠ 0 sta premici vzporedni (enaka smerna koeficienta, različni množici) in
nimata skupne točke.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#lega-vzporedni
besedilo: »$A = 0$, $B \neq 0$: nobene rešitve, premici sta vzporedni;« -/
theorem lega_vzporedni (k₁ n₁ k₂ n₂ : ℝ) (hA : k₁ - k₂ = 0) (hB : n₂ - n₁ ≠ 0) :
    k₁ = k₂ ∧ premica k₁ n₁ ≠ premica k₂ n₂ ∧ premica k₁ n₁ ∩ premica k₂ n₂ = ∅ := by
  have hk : k₁ = k₂ := by linarith
  have h0 : premica k₁ n₁ ∩ premica k₂ n₂ = ∅ := by
    refine Set.eq_empty_of_forall_notMem ?_
    rintro ⟨x, y⟩ ⟨h1, h2⟩
    simp only [premica, Set.mem_ofPred_eq] at h1 h2
    subst hk; exact hB (by linarith)
  refine ⟨hk, fun h => ?_, h0⟩
  rw [h, Set.inter_self] at h0
  exact (premica_neskoncna k₂ n₂).nonempty.ne_empty h0
/-- Predpostavki trditve `lega_vzporedni` se dasta izpolniti (sistem pri m = −1: y = −x + 1, y = −x − 2). -/
example := lega_vzporedni (-1) 1 (-1) (-2) (by norm_num) (by norm_num)

/-- Razlaga 4: pri A = 0 in B = 0 je premica ista (sovpadata) in skupnih točk je neskončno.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#lega-sovpadata
besedilo: »$A = 0$, $B = 0$: neskončno rešitev, premici sovpadata.« -/
theorem lega_sovpadata (k₁ n₁ k₂ n₂ : ℝ) (hA : k₁ - k₂ = 0) (hB : n₂ - n₁ = 0) :
    premica k₁ n₁ = premica k₂ n₂ ∧ (premica k₁ n₁ ∩ premica k₂ n₂).Infinite := by
  obtain rfl : k₁ = k₂ := by linarith
  obtain rfl : n₂ = n₁ := by linarith
  rw [Set.inter_self]; exact ⟨rfl, premica_neskoncna _ _⟩
/-- Predpostavki trditve `lega_sovpadata` se dasta izpolniti (sistem pri m = 2: dvakrat y = 2x + 1). -/
example := lega_sovpadata 2 1 2 1 (by norm_num) (by norm_num)

/-- Razlaga 4: združena enačba Ax = B: pri A ≠ 0 ena rešitev, pri A = 0, B ≠ 0 nobena, pri A = B = 0 vsak x.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#zdruzena
besedilo: »| $a \neq 0$ | ena | | $a = 0$, $b \neq 0$ | nobena | | $a = 0$, $b = 0$ | vsak $x \in \mathbb{R}$ |« -/
theorem zdruzena (A B : ℝ) : (A ≠ 0 → ∃! x : ℝ, A * x = B) ∧ (A = 0 → B ≠ 0 → ∀ x : ℝ, A * x ≠ B) ∧
    (A = 0 → B = 0 → ∀ x : ℝ, A * x = B) := by
  refine ⟨fun hA => ⟨B / A, by field_simp, fun y hy => (enacba_ena A B y hA).mp hy⟩, ?_, ?_⟩
  · rintro rfl hB x h; simp at h; exact hB h.symm
  · rintro rfl rfl x; ring
/-- Predpostavke trditve `zdruzena` se dajo izpolniti (2x = 3, 0·x = 8, 0·x = 0). -/
example := And.intro ((zdruzena 2 3).1 (by norm_num))
  (And.intro ((zdruzena 0 8).2.1 rfl (by norm_num) 1) ((zdruzena 0 0).2.2 rfl rfl 1))

/-! ## Primer 1 -/

/-- Primer 1, pravilo: ax > b ⇔ x > b/a pri a > 0, ⇔ x < b/a pri a < 0, ⇔ 0 > b pri a = 0.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#formula1
besedilo: »$ax > b$: za $a > 0$ je $x > \dfrac{b}{a}$, za $a < 0$ je $x < \dfrac{b}{a}$, za $a = 0$ preveri $0 > b$« -/
theorem formula1 (a b x : ℝ) : (a > 0 → (a * x > b ↔ x > b / a)) ∧ (a < 0 → (a * x > b ↔ x < b / a)) ∧
    (a = 0 → (a * x > b ↔ 0 > b)) :=
  ⟨neen_poz a b x, neen_neg a b x, fun ha => by rw [ha, zero_mul]⟩
/-- Predpostavke trditve `formula1` se dajo izpolniti (a = 2, −2, 0; b = 4). -/
example := And.intro ((formula1 2 4 3).1 (by norm_num))
  (And.intro ((formula1 (-2) 4 (-3)).2.1 (by norm_num)) ((formula1 0 4 1).2.2 rfl))

/-- Primer 1, korak 1: mx − 1 > 2x + 3 ⇔ (m − 2)x > 4.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer1-uredi
besedilo: »Člene z $x$ zberemo na levi: $mx - 2x > 3 + 1$, torej $(m - 2)x > 4$.« -/
theorem p1_uredi (m x : ℝ) : m * x - 1 > 2 * x + 3 ↔ (m - 2) * x > 4 := by
  constructor <;> intro h <;> linarith

/-- Primer 1, koraki 2–4 in 6: za m > 2 je x > 4/(m − 2), za m < 2 je x < 4/(m − 2), za m = 2 rešitve ni.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer1
besedilo: »Odgovor: za $m > 2$ je $x \in \left(\dfrac{4}{m-2}, \infty\right)$, za $m < 2$ je $x \in \left(-\infty, \dfrac{4}{m-2}\right)$, za $m = 2$ rešitve ni.« -/
theorem p1_resitev (m x : ℝ) :
    (m > 2 → (m * x - 1 > 2 * x + 3 ↔ x ∈ Set.Ioi (4 / (m - 2)))) ∧
    (m < 2 → (m * x - 1 > 2 * x + 3 ↔ x ∈ Set.Iio (4 / (m - 2)))) ∧
    (m = 2 → ¬ (m * x - 1 > 2 * x + 3)) := by
  refine ⟨fun hm => ?_, fun hm => ?_, fun hm => ?_⟩
  · rw [p1_uredi, Set.mem_Ioi]; exact neen_poz _ _ _ (by linarith)
  · rw [p1_uredi, Set.mem_Iio]; exact neen_neg _ _ _ (by linarith)
  · rw [p1_uredi, hm]; simp
/-- Predpostavke trditve `p1_resitev` se dajo izpolniti (m = 4, m = 0, m = 2). -/
example := And.intro ((p1_resitev 4 3).1 (by norm_num))
  (And.intro ((p1_resitev 0 (-3)).2.1 (by norm_num)) ((p1_resitev 2 1).2.2 rfl))

/-- Primer 1, 2. korak: za m > 2 je m − 2 > 0 in rešitev neenačbe mx − 1 > 2x + 3 je x > 4/(m − 2).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer1-k2
besedilo: »Za $m > 2$ je koeficient pozitiven: $x > \dfrac{4}{m-2}$.« -/
theorem p1_k2 (m x : ℝ) (hm : m > 2) : m - 2 > 0 ∧ (m * x - 1 > 2 * x + 3 ↔ x > 4 / (m - 2)) :=
  ⟨by linarith, (p1_resitev m x).1 hm⟩
/-- Predpostavka trditve `p1_k2` se da izpolniti (m = 4). -/
example := p1_k2 4 3 (by norm_num)

/-- Primer 1, 3. korak: za m < 2 je m − 2 < 0 in rešitev je x < 4/(m − 2).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer1-k3
besedilo: »Za $m < 2$ je negativen, znak se obrne: $x < \dfrac{4}{m-2}$.« -/
theorem p1_k3 (m x : ℝ) (hm : m < 2) : m - 2 < 0 ∧ (m * x - 1 > 2 * x + 3 ↔ x < 4 / (m - 2)) :=
  ⟨by linarith, (p1_resitev m x).2.1 hm⟩
/-- Predpostavka trditve `p1_k3` se da izpolniti (m = 0). -/
example := p1_k3 0 (-3) (by norm_num)

/-- Primer 1, 4. korak: za m = 2 je neenačba enakovredna 0·x > 4 in ne velja za noben x.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer1-k4
besedilo: »Za $m = 2$: $0 \cdot x > 4$, kar ne velja za noben $x$.« -/
theorem p1_k4 (m x : ℝ) (hm : m = 2) : (m * x - 1 > 2 * x + 3 ↔ 0 * x > 4) ∧ ¬ (m * x - 1 > 2 * x + 3) :=
  ⟨by rw [p1_uredi, hm, sub_self], (p1_resitev m x).2.2 hm⟩
/-- Predpostavka trditve `p1_k4` se da izpolniti (x = 7). -/
example := p1_k4 2 7 rfl

/-- Primer 1, korak 5, RACUN: pri m = 0: −2x > 4 ⇔ x < −2, formula 4/(0 − 2) = −2; pri m = 4: 2x > 4 ⇔ x > 2.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer1-preizkus
besedilo: »Preizkus pri $m = 0$: $-2x > 4$ da $x < -2$, formula da $\dfrac{4}{0 - 2} = -2$.« -/
theorem p1_preizkus (x : ℝ) : (-2 * x > 4 ↔ x < -2) ∧ (4:ℝ) / (0 - 2) = -2 ∧ (2 * x > 4 ↔ x > 2) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Pogoste napake 1: zapis x > 4/(m − 2) za vse m je napačen: pri m = 0 je x = −3 rešitev, ne pa x > −2.
pomozno – izrek je le protiprimer pri m = 0 (x = −3); lekcija trdi splošno »za m < 2 ravno nasprotne rešitve« (p1_resitev) -/
theorem p1_napaka : (0:ℝ) * (-3) - 1 > 2 * (-3) + 3 ∧ ¬ ((-3:ℝ) > 4 / (0 - 2)) := by norm_num

/-! ## Primer 2 -/

/-- Primer 2, pravilo: ax ≤ b ⇔ x ≤ b/a pri a > 0, ⇔ x ≥ b/a pri a < 0 (obrnjen znak), ⇔ 0 ≤ b pri a = 0.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#formula2
besedilo: »$ax \le b$: deli s pozitivnim koeficientom, pri negativnem obrni znak, primer $0$ reši posebej« -/
theorem formula2 (a b x : ℝ) : (a > 0 → (a * x ≤ b ↔ x ≤ b / a)) ∧ (a < 0 → (a * x ≤ b ↔ x ≥ b / a)) ∧
    (a = 0 → (a * x ≤ b ↔ 0 ≤ b)) :=
  ⟨fun ha => by rw [le_div_iff₀ ha, mul_comm], fun ha => by rw [ge_iff_le, div_le_iff_of_neg ha, mul_comm],
    fun ha => by rw [ha, zero_mul]⟩
/-- Predpostavke trditve `formula2` se dajo izpolniti (a = 2, −2, 0; b = 4). -/
example := And.intro ((formula2 2 4 1).1 (by norm_num))
  (And.intro ((formula2 (-2) 4 1).2.1 (by norm_num)) ((formula2 0 4 1).2.2 rfl))

/-- Primer 2, korak 1: ax + 3 ≤ x + a + 2 ⇔ (a − 1)x ≤ a − 1.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer2-uredi
besedilo: »Uredimo: $ax - x \le a + 2 - 3$, torej $(a - 1)x \le a - 1$.« -/
theorem p2_uredi (a x : ℝ) : a * x + 3 ≤ x + a + 2 ↔ (a - 1) * x ≤ a - 1 := by
  constructor <;> intro h <;> linarith

/-- Primer 2, koraki 2–5, RACUN: za a > 1 je x ≤ 1, za a < 1 je x ≥ 1, za a = 1 vsak x.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer2
besedilo: »Odgovor: za $a > 1$ je $x \in (-\infty, 1]$, za $a < 1$ je $x \in [1, \infty)$, za $a = 1$ je rešitev vsako realno število.« -/
theorem p2_resitev (a x : ℝ) :
    (a > 1 → (a * x + 3 ≤ x + a + 2 ↔ x ∈ Set.Iic 1)) ∧
    (a < 1 → (a * x + 3 ≤ x + a + 2 ↔ x ∈ Set.Ici 1)) ∧
    (a = 1 → a * x + 3 ≤ x + a + 2) := by
  refine ⟨fun ha => ?_, fun ha => ?_, fun ha => ?_⟩
  · rw [p2_uredi, Set.mem_Iic]
    constructor
    · intro h; nlinarith
    · intro h; nlinarith
  · rw [p2_uredi, Set.mem_Ici]
    constructor
    · intro h; nlinarith
    · intro h; nlinarith
  · rw [p2_uredi, ha]; simp
/-- Predpostavke trditve `p2_resitev` se dajo izpolniti (a = 2, a = 0, a = 1). -/
example := And.intro ((p2_resitev 2 0).1 (by norm_num))
  (And.intro ((p2_resitev 0 2).2.1 (by norm_num)) ((p2_resitev 1 7).2.2 rfl))

/-- Primer 2, 2. korak: za a > 1 delimo z a − 1 > 0: x ≤ (a − 1)/(a − 1) = 1.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer2-k2
besedilo: »Za $a > 1$ delimo s pozitivnim $a - 1$: $x \le 1$.« -/
theorem p2_k2 (a x : ℝ) (ha : a > 1) : a - 1 > 0 ∧ ((a - 1) * x ≤ a - 1 ↔ x ≤ (a - 1) / (a - 1)) ∧
    (a - 1) / (a - 1) = 1 ∧ (a * x + 3 ≤ x + a + 2 ↔ x ≤ 1) := by
  have h : a - 1 > 0 := by linarith
  exact ⟨h, (formula2 (a - 1) (a - 1) x).1 h, div_self h.ne', (p2_resitev a x).1 ha⟩
/-- Predpostavka trditve `p2_k2` se da izpolniti (a = 2). -/
example := p2_k2 2 0 (by norm_num)

/-- Primer 2, 3. korak: za a < 1 delimo z a − 1 < 0 in znak obrnemo: x ≥ (a − 1)/(a − 1) = 1.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer2-k3
besedilo: »Za $a < 1$ delimo z negativnim $a - 1$ in znak obrnemo: $x \ge 1$.« -/
theorem p2_k3 (a x : ℝ) (ha : a < 1) : a - 1 < 0 ∧ ((a - 1) * x ≤ a - 1 ↔ x ≥ (a - 1) / (a - 1)) ∧
    (a - 1) / (a - 1) = 1 ∧ (a * x + 3 ≤ x + a + 2 ↔ x ≥ 1) := by
  have h : a - 1 < 0 := by linarith
  exact ⟨h, (formula2 (a - 1) (a - 1) x).2.1 h, div_self h.ne, (p2_resitev a x).2.1 ha⟩
/-- Predpostavka trditve `p2_k3` se da izpolniti (a = 0). -/
example := p2_k3 0 2 (by norm_num)

/-- Primer 2, 4. korak: za a = 1 je neenačba enakovredna 0·x ≤ 0 in velja za vsak x.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer2-k4
besedilo: »Za $a = 1$: $0 \cdot x \le 0$, kar velja za vsak $x$ (neenačba je nestroga).« -/
theorem p2_k4 (a : ℝ) (ha : a = 1) : (∀ x, (a * x + 3 ≤ x + a + 2 ↔ 0 * x ≤ 0)) ∧ (∀ x : ℝ, 0 * x ≤ 0) ∧
    {x : ℝ | a * x + 3 ≤ x + a + 2} = Set.univ :=
  ⟨fun x => by rw [p2_uredi, ha, sub_self], fun x => (zero_mul x).le,
    Set.eq_univ_of_forall fun x => (p2_resitev a x).2.2 ha⟩
/-- Predpostavka trditve `p2_k4` se da izpolniti. -/
example := p2_k4 1 rfl

/-- Primer 2 (primerjava): enačba (a − 1)x = a − 1 ima za vsak a ≠ 1 isto rešitev x = 1.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer2-enacba
besedilo: »Primerjaj z enačbo $(a-1)x = a - 1$: tam je za vse $a \neq 1$ rešitev ista, $x = 1$.« -/
theorem p2_enacba (a x : ℝ) (ha : a ≠ 1) : (a - 1) * x = a - 1 ↔ x = 1 := by
  have h : a - 1 ≠ 0 := sub_ne_zero.mpr ha
  rw [enacba_ena _ _ _ h, div_self h]

/-- Predpostavka `p2_enacba` se da izpolniti (a = 2). -/
example := p2_enacba 2 1 (by norm_num)

/-! ## Primer 3 -/

/-- Pomožno: sistem iz Primera 3: x + my = 2, mx + 4y = 4. -/
def sistemP3 (m x y : ℝ) : Prop := x + m * y = 2 ∧ m * x + 4 * y = 4

/-- Primer 3, postopek zamenjave: sistem je enakovreden x = 2 − my in enačbi Ay = B z A = 4 − m², B = 4 − 2m.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#formula3
besedilo: »zamenjava: iz prve enačbe $x = 2 - my$, vstavi v drugo; dobiš enačbo $Ay = B$ s parametrom« -/
theorem formula3 (m x y : ℝ) : sistemP3 m x y ↔ x = 2 - m * y ∧ (4 - m ^ 2) * y = 4 - 2 * m := by
  unfold sistemP3
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linear_combination h1, by linear_combination h2 - m * h1⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linear_combination h1, by linear_combination h2 + m * h1⟩

/-- Primer 3, 1. korak: x + my = 2 ⇔ x = 2 − my.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer3-k1
besedilo: »Iz prve enačbe: $x = 2 - my$.« -/
theorem p3_k1 (m x y : ℝ) : x + m * y = 2 ↔ x = 2 - m * y :=
  ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩

/-- Primer 3, 2. korak: v mx + 4y = 4 vstavimo x = 2 − my in uredimo v (4 − m²)y = 4 − 2m.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer3-k2
besedilo: »Vstavimo v drugo: $m(2 - my) + 4y = 4$, torej $(4 - m^2)y = 4 - 2m$.« -/
theorem p3_k2 (m x y : ℝ) (hx : x = 2 - m * y) : (m * x + 4 * y = 4 ↔ m * (2 - m * y) + 4 * y = 4) ∧
    (m * (2 - m * y) + 4 * y = 4 ↔ (4 - m ^ 2) * y = 4 - 2 * m) := by
  subst hx; exact ⟨Iff.rfl, ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩⟩
/-- Predpostavka trditve `p3_k2` se da izpolniti (m = 3, y = 2/5, x = 4/5). -/
example := p3_k2 3 (4 / 5) (2 / 5) (by norm_num)

/-- Primer 3, 3. korak: 4 − m² = (2 − m)(2 + m), 4 − 2m = 2(2 − m).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer3-k3
besedilo: »Razstavimo: $(2 - m)(2 + m)y = 2(2 - m)$.« -/
theorem p3_k3 (m y : ℝ) : 4 - m ^ 2 = (2 - m) * (2 + m) ∧ 4 - 2 * m = 2 * (2 - m) ∧
    ((4 - m ^ 2) * y = 4 - 2 * m ↔ (2 - m) * (2 + m) * y = 2 * (2 - m)) :=
  ⟨by ring, by ring, ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩⟩

/-- Primer 3, koraka 1–3, RACUN: iz x = 2 − my: m(2 − my) + 4y = 4 ⇔ (4 − m²)y = 4 − 2m, in
(2 − m)(2 + m) = 4 − m², 4 − 2m = 2(2 − m).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer3-koraki
besedilo: »Vstavimo v drugo: $m(2 - my) + 4y = 4$, torej $(4 - m^2)y = 4 - 2m$. 3. Razstavimo: $(2 - m)(2 + m)y = 2(2 - m)$.« -/
theorem p3_koraki (m y : ℝ) : (m * (2 - m * y) + 4 * y = 4 ↔ (4 - m ^ 2) * y = 4 - 2 * m) ∧
    (2 - m) * (2 + m) = 4 - m ^ 2 ∧ 4 - 2 * m = 2 * (2 - m) :=
  ⟨⟨fun h => by linear_combination h, fun h => by linear_combination h⟩, by ring, by ring⟩

/-- Primer 3, korak 4, RACUN: za m ≠ ±2 ima sistem natanko rešitev (4/(m + 2), 2/(m + 2)).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer3
besedilo: »za $m \neq \pm 2$ je ena rešitev $\left(\dfrac{4}{m+2}, \dfrac{2}{m+2}\right)$« -/
theorem p3_ena (m x y : ℝ) (h2 : m ≠ 2) (h2' : m ≠ -2) :
    sistemP3 m x y ↔ (x = 4 / (m + 2) ∧ y = 2 / (m + 2)) := by
  have ha : 2 - m ≠ 0 := fun h => h2 (by linarith)
  have hb : m + 2 ≠ 0 := fun h => h2' (by linarith)
  unfold sistemP3
  rw [eq_div_iff hb, eq_div_iff hb]
  constructor
  · rintro ⟨e1, e2⟩
    have : (2 - m) * (y * (m + 2) - 2) = 0 := by linear_combination e2 - m * e1
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 ha
    · have hy : y * (m + 2) = 2 := by linarith
      exact ⟨by linear_combination (m + 2) * e1 - m * hy, hy⟩
  · rintro ⟨e1, e2⟩
    have hx : x = 4 / (m + 2) := by rw [eq_div_iff hb]; exact e1
    have hy : y = 2 / (m + 2) := by rw [eq_div_iff hb]; exact e2
    subst hx hy
    constructor
    · field_simp; ring
    · field_simp

/-- Predpostavki `p3_ena` se dasta izpolniti (m = 0). -/
example := p3_ena 0 2 1 (by norm_num) (by norm_num)

/-- Primer 3, korak 4, RACUN: 2 − 2m/(m + 2) = 4/(m + 2) (za m ≠ −2).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer3-x
besedilo: »$x = 2 - \dfrac{2m}{m+2} = \dfrac{4}{m+2}$« -/
theorem p3_x (m : ℝ) (h2' : m ≠ -2) : 2 - 2 * m / (m + 2) = 4 / (m + 2) := by
  have hb : m + 2 ≠ 0 := fun h => h2' (by linarith)
  field_simp; ring

/-- Predpostavka `p3_x` se da izpolniti (m = 0). -/
example := p3_x 0 (by norm_num)

/-- Primer 3, korak 5: pri m = 2 je druga enačba 2x + 4y = 4 dvakratnik prve, rešitve so vsi pari prve.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer3-m2
besedilo: »Za $m = 2$: $0 \cdot y = 0$. Druga enačba $2x + 4y = 4$ je dvakratnik prve: premici sovpadata, rešitev je neskončno.« -/
theorem p3_m2 (x y : ℝ) : sistemP3 2 x y ↔ x + 2 * y = 2 := by
  unfold sistemP3
  exact ⟨fun h => h.1, fun h => ⟨h, by linarith⟩⟩

/-- Primer 3, korak 6, RACUN: pri m = −2 (0·y = 8; x − 2y = 2 in −2x + 4y = 4, tj. x − 2y = −2) rešitve ni.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer3-m-minus2
besedilo: »Za $m = -2$: $0 \cdot y = 8$. Enačbi sta $x - 2y = 2$ in $-2x + 4y = 4$, kar je po deljenju z $-2$ enako $x - 2y = -2$: vzporedni premici, rešitve ni.« -/
theorem p3_m_minus2 (x y : ℝ) : (-2 * x + 4 * y = 4 ↔ x - 2 * y = -2) ∧ ¬ sistemP3 (-2) x y := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩
  unfold sistemP3
  rintro ⟨h1, h2⟩; linarith

/-- Primer 3, korak 7, RACUN: pri m = 0 ima sistem x = 2, 4y = 4 rešitev (2, 1) = (4/2, 2/2); pri m = 3
(x + 3y = 2, 3x + 4y = 4) rešitev (4/5, 2/5).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer3-preizkus
besedilo: »Preizkus pri $m = 0$: sistem $x = 2$, $4y = 4$ ima rešitev $(2, 1)$, formula da $\left(\dfrac{4}{2}, \dfrac{2}{2}\right) = (2, 1)$.« -/
theorem p3_preizkus (x y : ℝ) : (sistemP3 0 x y ↔ (x = 2 ∧ y = 1)) ∧ (4:ℝ) / 2 = 2 ∧ (2:ℝ) / 2 = 1 ∧
    (sistemP3 3 x y ↔ (x = 4 / 5 ∧ y = 2 / 5)) := by
  refine ⟨?_, by norm_num, by norm_num, ?_⟩
  · rw [p3_ena 0 x y (by norm_num) (by norm_num)]; norm_num
  · rw [p3_ena 3 x y (by norm_num) (by norm_num)]; norm_num

/-- Pogoste napake 1: za m < 2 so rešitve mx − 1 > 2x + 3 ravno nasprotne od x > 4/(m − 2): vsak x, ki ni meja
4/(m − 2), je rešitev natanko tedaj, ko zanj x > 4/(m − 2) ne velja.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#napaka-delim
besedilo: »Kdor za vse $m$ zapiše $x > \dfrac{4}{m-2}$, ima za $m < 2$ ravno nasprotne rešitve.« -/
theorem napaka_delim (m x : ℝ) (hm : m < 2) (hx : x ≠ 4 / (m - 2)) :
    m * x - 1 > 2 * x + 3 ↔ ¬ x > 4 / (m - 2) :=
  ((p1_resitev m x).2.1 hm).trans ⟨fun h => not_lt.mpr (le_of_lt h), fun h => lt_of_le_of_ne (not_lt.mp h) hx⟩
/-- Predpostavki trditve `napaka_delim` se dasta izpolniti (m = 0, x = −3). -/
example := napaka_delim 0 (-3) (by norm_num) (by norm_num)

/-- Pogoste napake 4: 0 = 0 (enačba 0·x = 0) reši vsak x, ne le x = 0; pri sistemu (m = 2) premici x + 2y = 2 in
2x + 4y = 4 sovpadata; 0 = 8 (0·y = 8, m = −2) nima rešitve.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#napaka-nic-nic
besedilo: »Pri sistemu ali enačbi enakost $0 = 0$ pove, da zadošča vsak $x$ (premici sovpadata), ne da je $x = 0$. $0 = 8$ pa pomeni, da rešitve ni.« -/
theorem napaka_nic_nic : {x : ℝ | 0 * x = 0} = Set.univ ∧ {x : ℝ | 0 * x = 0} ≠ {0} ∧
    premicaS 1 2 2 = premicaS 2 4 4 ∧ (¬ ∃ y : ℝ, 0 * y = 8) ∧ ¬ ∃ x y : ℝ, sistemP3 (-2) x y := by
  refine ⟨Set.eq_univ_of_forall zero_mul, fun h => ?_, ?_, fun ⟨y, hy⟩ => ?_, fun ⟨x, y, h⟩ => (p3_m_minus2 x y).2 h⟩
  · have : (1 : ℝ) ∈ {x : ℝ | 0 * x = 0} := zero_mul 1
    rw [h] at this; exact one_ne_zero this
  · ext ⟨x, y⟩
    simp only [premicaS, Set.mem_ofPred_eq]
    exact ⟨fun h => by linarith, fun h => by linarith⟩
  · rw [zero_mul] at hy; norm_num at hy

/-- Pogoste napake 5: kdor v (2 − m)(2 + m)y = 2(2 − m) krajša 2 − m, dobi (2 + m)y = 2, ki pri m = 2 da
samo y = 1/2, prvotna enačba pa pri m = 2 velja za vsak y (izgubljen primer).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#napaka-krajsanje
besedilo: »Kdor v $(2 - m)(2 + m)y = 2(2 - m)$ kar krajša $2 - m$, izgubi primer $m = 2$ z neskončno rešitvami.« -/
theorem napaka_krajsanje : (∀ y : ℝ, (2 - 2) * (2 + 2) * y = 2 * (2 - 2)) ∧
    ¬ (∀ y : ℝ, (2 + 2) * y = (2:ℝ)) := by
  refine ⟨fun y => by ring, fun h => ?_⟩
  have := h 0
  norm_num at this

/-! ## Primer 4 -/

/-- Primer 4, 1. korak: 30 + at ≤ 45 ⇔ at ≤ 15.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer4-k1
besedilo: »Uredimo: $a t \le 15$.« -/
theorem p4_k1 (a t : ℝ) : 30 + a * t ≤ 45 ↔ a * t ≤ 15 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 4, 2. korak: pri a ≤ 0 je za vsak t ≥ 0 at ≤ 0 < 15 in količina 30 + at ne preseže 45.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer4-k2
besedilo: »Pri $a \le 0$ je $a t \le 0 < 15$ za vsak $t \ge 0$: bolnik je ves čas varen.« -/
theorem p4_k2 (a : ℝ) (ha : a ≤ 0) : ∀ t : ℝ, t ≥ 0 → a * t ≤ 0 ∧ (0 : ℝ) < 15 ∧ 30 + a * t ≤ 45 := by
  intro t ht
  have h : a * t ≤ 0 := mul_nonpos_of_nonpos_of_nonneg ha ht
  exact ⟨h, by norm_num, by linarith⟩
/-- Predpostavki trditve `p4_k2` se dasta izpolniti (a = −1, t = 2). -/
example := p4_k2 (-1) (by norm_num) 2 (by norm_num)

/-- Primer 4: 30 + at ≤ 45 ⇔ at ≤ 15; pri a ≤ 0 je to res za vsak t ≥ 0; pri a > 0 je t ≤ 15/a;
pri a = 5 t ≤ 15/5 = 3 (RACUN: 30 + 5t ≤ 45 ⇔ t ≤ 3).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#primer4
besedilo: »Za $a > 0$ delimo s pozitivnim številom in znak ostane: $t \le \dfrac{15}{a}$. Pri $a = 5$ je $t \le \dfrac{15}{5} = 3$: bolnik je varen $3$ ure.« -/
theorem p4 (a t : ℝ) : (30 + a * t ≤ 45 ↔ a * t ≤ 15) ∧ (a ≤ 0 → 0 ≤ t → 30 + a * t ≤ 45) ∧
    (0 < a → (30 + a * t ≤ 45 ↔ t ≤ 15 / a)) ∧ (30 + 5 * t ≤ 45 ↔ t ≤ 3) ∧ (15:ℝ) / 5 = 3 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, fun ha ht => by nlinarith, fun ha => ?_,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩
  rw [le_div_iff₀ ha]
  constructor <;> intro h <;> linarith
/-- Predpostavke trditve `p4` se dajo izpolniti (a = −1 in a = 5, t = 2). -/
example := And.intro ((p4 (-1) 2).2.1 (by norm_num) (by norm_num)) ((p4 5 2).2.2.1 (by norm_num))

/-! ## Povzetek in Ponovitev -/

/-- Povzetek, preglednica: ax = b pri a = 0, b ≠ 0 nima rešitve.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#povzetek-nobena
besedilo: »| $a = 0$, $b \neq 0$ | nobena |« -/
theorem povzetek_nobena (a b : ℝ) (ha : a = 0) (hb : b ≠ 0) : ¬ ∃ x : ℝ, a * x = b :=
  fun ⟨x, hx⟩ => (zdruzena a b).2.1 ha hb x hx
/-- Predpostavki trditve `povzetek_nobena` se dasta izpolniti (0·x = −4). -/
example := povzetek_nobena 0 (-4) rfl (by norm_num)

/-- Povzetek, preglednica: ax = b pri a = 0, b = 0 reši vsak x ∈ ℝ.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#povzetek-vsak
besedilo: »| $a = 0$, $b = 0$ | vsak $x \in \mathbb{R}$ |« -/
theorem povzetek_vsak (a b : ℝ) (ha : a = 0) (hb : b = 0) : {x : ℝ | a * x = b} = Set.univ :=
  Set.eq_univ_of_forall ((zdruzena a b).2.2 ha hb)
/-- Predpostavki trditve `povzetek_vsak` se dasta izpolniti. -/
example := povzetek_vsak 0 0 rfl rfl

/-- Povzetek, preglednica: ax > b pri a = 0 rešijo vsi x ali noben.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#povzetek-vsi-noben
besedilo: »| $a = 0$ | vsi $x$ ali noben |« -/
theorem povzetek_vsi_noben (a b : ℝ) (ha : a = 0) :
    {x : ℝ | a * x > b} = Set.univ ∨ {x : ℝ | a * x > b} = ∅ :=
  (lt_or_ge b 0).imp (tabela_vsi a b ha) (tabela_noben a b ha)
/-- Predpostavka trditve `povzetek_vsi_noben` se da izpolniti (b = 4). -/
example := povzetek_vsi_noben 0 4 rfl

/-- Povzetek: pri a = 0 so rešitev ax > b vsi x natanko tedaj, ko velja 0 > b; če ne velja, rešitve ni.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#povzetek-preveri
besedilo: »Pri $a = 0$ preverimo $0 > b$: če velja, so rešitev vsi $x$, sicer noben.« -/
theorem povzetek_preveri (a b : ℝ) (ha : a = 0) : ({x : ℝ | a * x > b} = Set.univ ↔ 0 > b) ∧
    ({x : ℝ | a * x > b} = ∅ ↔ ¬ 0 > b) := by
  subst ha
  simp only [zero_mul, Set.eq_univ_iff_forall, Set.eq_empty_iff_forall_notMem, Set.mem_ofPred_eq, forall_const, and_self]
/-- Predpostavka trditve `povzetek_preveri` se da izpolniti (b = −8). -/
example := povzetek_preveri 0 (-8) rfl

/-- Povzetek: sistem a₁x + b₁y = c₁, a₂x + b₂y = c₂ prevedemo na eno enačbo Ax = B (pri b₁ ≠ 0 z izločitvijo y) oziroma
Ay = B (pri a₁ ≠ 0 z izločitvijo x), A = a₁b₂ − a₂b₁; druga neznanka je z njo določena.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#povzetek-sistem
besedilo: »**Sistem** dveh linearnih enačb s parametrom prevedemo na enačbo $Ax = B$« -/
theorem povzetek_sistem (a₁ b₁ c₁ a₂ b₂ c₂ x y : ℝ) :
    (b₁ ≠ 0 → (a₁ * x + b₁ * y = c₁ ∧ a₂ * x + b₂ * y = c₂ ↔
      (a₁ * b₂ - a₂ * b₁) * x = c₁ * b₂ - c₂ * b₁ ∧ y = (c₁ - a₁ * x) / b₁)) ∧
    (a₁ ≠ 0 → (a₁ * x + b₁ * y = c₁ ∧ a₂ * x + b₂ * y = c₂ ↔
      (a₁ * b₂ - a₂ * b₁) * y = a₁ * c₂ - a₂ * c₁ ∧ x = (c₁ - b₁ * y) / a₁)) := by
  constructor <;> intro h <;> rw [eq_div_iff h] <;> constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linear_combination b₂ * h1 - b₁ * h2, by linear_combination h1⟩
  · rintro ⟨h1, h2⟩
    exact ⟨by linear_combination h2, mul_left_cancel₀ h (by linear_combination b₂ * h2 - h1)⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linear_combination a₁ * h2 - a₂ * h1, by linear_combination h1⟩
  · rintro ⟨h1, h2⟩
    exact ⟨by linear_combination h2, mul_left_cancel₀ h (by linear_combination a₂ * h2 + h1)⟩
/-- Predpostavki trditve `povzetek_sistem` se dasta izpolniti (sistem x + 2y = 3, 4x − y = 0). -/
example := And.intro ((povzetek_sistem 1 2 3 4 (-1) 0 (1 / 3) (4 / 3)).1 (by norm_num))
  ((povzetek_sistem 1 2 3 4 (-1) 0 (1 / 3) (4 / 3)).2 (by norm_num))

/-- Ponovitev: ax > b ima pri a > 0 rešitev x > b/a, pri a < 0 rešitev x < b/a.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#ponovitev-neenacba
besedilo: »$ax > b$, $a > 0$: $x > \frac{b}{a}$; $a < 0$: $x < \frac{b}{a}$« -/
theorem ponovitev_neenacba (a b x : ℝ) : (a > 0 → (a * x > b ↔ x > b / a)) ∧ (a < 0 → (a * x > b ↔ x < b / a)) :=
  ⟨neen_poz a b x, neen_neg a b x⟩
/-- Predpostavki trditve `ponovitev_neenacba` se dasta izpolniti (a = 2, a = −2). -/
example := And.intro ((ponovitev_neenacba 2 6 4).1 (by norm_num)) ((ponovitev_neenacba (-2) 6 (-4)).2 (by norm_num))

/-- Ponovitev: pri a = 0 je ax > b isto kot 0 > b; velja za vse x ali za nobenega.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#ponovitev-neenacba-nic
besedilo: »$ax > b$, $a = 0$: preveri $0 > b$ (vsi $x$ ali noben)« -/
theorem ponovitev_neenacba_nic (a b : ℝ) (ha : a = 0) : (∀ x : ℝ, (a * x > b ↔ 0 > b)) ∧
    ((∀ x : ℝ, a * x > b) ∨ ∀ x : ℝ, ¬ a * x > b) := by
  subst ha; exact ⟨(r2_zadnji_vrstici b).1, (r2_zadnji_vrstici b).2.1⟩
/-- Predpostavka trditve `ponovitev_neenacba_nic` se da izpolniti (b = 4). -/
example := ponovitev_neenacba_nic 0 4 rfl

/-- Ponovitev: 0·x = b pri b ≠ 0 nima rešitve, pri b = 0 je rešitev vsak x ∈ ℝ.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#ponovitev-enacba-nic
besedilo: »$0 \cdot x = b$: $b \ne 0$ nobene, $b = 0$ vsi $x \in \mathbb{R}$« -/
theorem ponovitev_enacba_nic (b : ℝ) : (b ≠ 0 → {x : ℝ | 0 * x = b} = ∅) ∧ (b = 0 → {x : ℝ | 0 * x = b} = Set.univ) :=
  ⟨fun hb => Set.eq_empty_of_forall_notMem (enacba_nobena b hb), povzetek_vsak 0 b rfl⟩
/-- Predpostavki trditve `ponovitev_enacba_nic` se dasta izpolniti (b = 8, b = 0). -/
example := And.intro ((ponovitev_enacba_nic 8).1 (by norm_num)) ((ponovitev_enacba_nic 0).2 rfl)

/-- Ponovitev, postopek: px + q = rx + s in px + q > rx + s preoblikujemo v ax = b oziroma ax > b z a = p − r, b = s − q.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#ponovitev-preoblikuj
besedilo: »Preoblikuj v $ax = b$ ali $ax > b$« -/
theorem ponovitev_preoblikuj (p q r s x : ℝ) : (p * x + q = r * x + s ↔ (p - r) * x = s - q) ∧
    (p * x + q > r * x + s ↔ (p - r) * x > s - q) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Ponovitev, postopek: neenačbo p > q pri a > 0 delimo brez obrata znaka, pri a < 0 znak obrnemo.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#ponovitev-deli
besedilo: »Za $a > 0$ in $a < 0$ deli posebej, pri $a < 0$ obrni znak.« -/
theorem ponovitev_deli (a p q : ℝ) : (a > 0 → (p > q ↔ p / a > q / a)) ∧ (a < 0 → (p > q ↔ p / a < q / a)) :=
  ⟨fun ha => (div_lt_div_iff_of_pos_right ha).symm, fun ha => (div_lt_div_right_of_neg ha).symm⟩
/-- Predpostavki trditve `ponovitev_deli` se dasta izpolniti (8 > 6, a = 2 in a = −2). -/
example := And.intro ((ponovitev_deli 2 8 6).1 (by norm_num)) ((ponovitev_deli (-2) 8 6).2 (by norm_num))

/-- Ponovitev, Pazi na: iz ap = aq smemo (za vse p, q) sklepati p = q natanko tedaj, ko je a ≠ 0.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#ponovitev-izloci
besedilo: »Z izrazom s parametrom deli šele, ko izločiš primer $a = 0$.« -/
theorem ponovitev_izloci (a : ℝ) : (∀ p q : ℝ, a * p = a * q → p = q) ↔ a ≠ 0 := by
  refine ⟨fun h ha => ?_, fun ha p q h => mul_left_cancel₀ ha h⟩
  have := h 0 1 (by rw [ha]; ring); norm_num at this
/-- Predpostavki trditve `ponovitev_izloci` se dasta izpolniti (a = 5, p = q = 2). -/
example := (ponovitev_izloci 5).mpr (by norm_num) 2 2 rfl

/-- Ponovitev, Pazi na: premici y = k₁x + n₁, y = k₂x + n₂ združimo v (k₁ − k₂)x = n₂ − n₁; če je to 0 = 0, enačbi zadošča vsak
x in premici sovpadata, če je 0 = 8, rešitve ni.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#ponovitev-nic-osem
besedilo: »$0 = 0$ pomeni vsak $x$ (premici sovpadata), $0 = 8$ pa nobene rešitve.« -/
theorem ponovitev_nic_osem (k₁ n₁ k₂ n₂ : ℝ) (hA : k₁ - k₂ = 0) :
    (n₂ - n₁ = 0 → (∀ x, k₁ * x + n₁ = k₂ * x + n₂) ∧ premica k₁ n₁ = premica k₂ n₂) ∧
    (n₂ - n₁ = 8 → (∀ x, k₁ * x + n₁ ≠ k₂ * x + n₂) ∧ premica k₁ n₁ ∩ premica k₂ n₂ = ∅) := by
  obtain rfl : k₁ = k₂ := by linarith
  exact ⟨fun h => ⟨fun x => by linarith, (lega_sovpadata _ _ _ _ hA h).1⟩,
    fun h => ⟨fun x e => by linarith, (lega_vzporedni _ _ _ _ hA (by rw [h]; norm_num)).2.2⟩⟩
/-- Predpostavke trditve `ponovitev_nic_osem` se dajo izpolniti (y = 2x + 1 dvakrat; y = 2x + 1 in y = 2x + 9). -/
example := And.intro ((ponovitev_nic_osem 2 1 2 1 (by norm_num)).1 (by norm_num))
  ((ponovitev_nic_osem 2 1 2 9 (by norm_num)).2 (by norm_num))

/-! ## Za maturo: Naloga 1 -/

/-- Naloga 1 a), RACUN: pri m = 0: 0 ≥ 3x − 6 ⇔ 3x ≤ 6 ⇔ x ≤ 2, interval (−∞, 2].
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga1a
besedilo: »Pri $m = 0$ je neenačba $0 \ge 3x - 6$, torej $3x \le 6$ in $x \le 2$, kar je interval $(-\infty, 2]$.« -/
theorem m1_a (x : ℝ) : 0 * (x - 1) ≥ 3 * x - 6 ↔ x ∈ Set.Iic (2:ℝ) := by
  rw [Set.mem_Iic]
  calc 0 * (x - 1) ≥ 3 * x - 6 ↔ 3 * x ≤ 6 := by constructor <;> intro h <;> linarith
    _ ↔ x ≤ 2 := by constructor <;> intro h <;> linarith

/-- Naloga 1 b), korak 2, RACUN: m(x − 1) ≥ 3x − 6 ⇔ (m − 3)x ≥ m − 6, ker
m(x − 1) − (3x − 6) = (m − 3)x − (m − 6).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga1-uredi
besedilo: »Uredimo: $mx - m \ge 3x - 6$, $mx - 3x \ge m - 6$, torej $(m - 3)x \ge m - 6$.« -/
theorem m1_uredi (m x : ℝ) : (m * (x - 1) - (3 * x - 6) = (m - 3) * x - (m - 6)) ∧
    (m * (x - 1) ≥ 3 * x - 6 ↔ (m - 3) * x ≥ m - 6) :=
  ⟨by ring, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Naloga 1 b), koraki 3–5: za m > 3 je x ≥ (m − 6)/(m − 3), za m < 3 je x ≤ (m − 6)/(m − 3), za m = 3
vsak x (0·x ≥ −3).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga1b
besedilo: »b) za $m > 3$ je $x \in \left[\dfrac{m - 6}{m - 3}, \infty\right)$, za $m < 3$ je $x \in \left(-\infty, \dfrac{m - 6}{m - 3}\right]$, za $m = 3$ je rešitev vsako realno število« -/
theorem m1_b (m x : ℝ) :
    (m > 3 → (m * (x - 1) ≥ 3 * x - 6 ↔ x ∈ Set.Ici ((m - 6) / (m - 3)))) ∧
    (m < 3 → (m * (x - 1) ≥ 3 * x - 6 ↔ x ∈ Set.Iic ((m - 6) / (m - 3)))) ∧
    (m = 3 → m * (x - 1) ≥ 3 * x - 6) := by
  refine ⟨fun hm => ?_, fun hm => ?_, fun hm => ?_⟩
  · rw [(m1_uredi m x).2, Set.mem_Ici, ge_iff_le, div_le_iff₀ (by linarith)]
    constructor <;> intro h <;> linarith
  · rw [(m1_uredi m x).2, Set.mem_Iic, le_div_iff_of_neg (by linarith)]
    constructor <;> intro h <;> linarith
  · subst hm; linarith
/-- Predpostavke trditve `m1_b` se dajo izpolniti (m = 4, m = 0, m = 3). -/
example := And.intro ((m1_b 4 0).1 (by norm_num))
  (And.intro ((m1_b 0 1).2.1 (by norm_num)) ((m1_b 3 7).2.2 rfl))

/-- Naloga 1 b), 3. korak: za m > 3 je m − 3 > 0 in rešitev je x ≥ (m − 6)/(m − 3).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga1b-k3
besedilo: »b) Za $m > 3$ je koeficient $m - 3$ pozitiven in znak ostane: $x \ge \dfrac{m - 6}{m - 3}$.« -/
theorem m1_k3 (m x : ℝ) (hm : m > 3) : m - 3 > 0 ∧ (m * (x - 1) ≥ 3 * x - 6 ↔ x ≥ (m - 6) / (m - 3)) :=
  ⟨by linarith, (m1_b m x).1 hm⟩
/-- Predpostavka trditve `m1_k3` se da izpolniti (m = 4). -/
example := m1_k3 4 0 (by norm_num)

/-- Naloga 1 b), 4. korak: za m < 3 je m − 3 < 0 in rešitev je x ≤ (m − 6)/(m − 3).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga1b-k4
besedilo: »b) Za $m < 3$ je koeficient negativen, zato se znak obrne: $x \le \dfrac{m - 6}{m - 3}$.« -/
theorem m1_k4 (m x : ℝ) (hm : m < 3) : m - 3 < 0 ∧ (m * (x - 1) ≥ 3 * x - 6 ↔ x ≤ (m - 6) / (m - 3)) :=
  ⟨by linarith, (m1_b m x).2.1 hm⟩
/-- Predpostavka trditve `m1_k4` se da izpolniti (m = 0). -/
example := m1_k4 0 1 (by norm_num)

/-- Naloga 1 b), 5. korak: za m = 3 je neenačba enakovredna 0·x ≥ −3 in velja za vsak x.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga1b-k5
besedilo: »b) Za $m = 3$ dobimo $0 \cdot x \ge -3$, kar velja za vsak $x$.« -/
theorem m1_k5 (m x : ℝ) (hm : m = 3) : (m * (x - 1) ≥ 3 * x - 6 ↔ 0 * x ≥ -3) ∧ 0 * x ≥ -3 := by
  subst hm; exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, by linarith⟩
/-- Predpostavka trditve `m1_k5` se da izpolniti (x = 7). -/
example := m1_k5 3 7 rfl

/-- Naloga 1 b), korak 6, RACUN: (0 − 6)/(0 − 3) = 2; pri m = 4: 4(x − 1) ≥ 3x − 6 ⇔ x ≥ −2 in
(4 − 6)/(4 − 3) = −2.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga1-preizkus
besedilo: »Preizkus pri $m = 0$: $\dfrac{0 - 6}{0 - 3} = 2$ in $x \le 2$, enako kot v a). Pri $m = 4$: $4x - 4 \ge 3x - 6$ da $x \ge -2$, formula pa $\dfrac{4 - 6}{4 - 3} = -2$.« -/
theorem m1_preizkus (x : ℝ) : (0 - 6 : ℝ) / (0 - 3) = 2 ∧ (4 * (x - 1) ≥ 3 * x - 6 ↔ x ≥ -2) ∧
    (4 - 6 : ℝ) / (4 - 3) = -2 :=
  ⟨by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Naloga 1 c), RACUN: 0 je rešitev natanko za m ≤ 6 (m(0 − 1) ≥ 0 − 6 ⇔ −m ≥ −6).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga1c
besedilo: »Vstavimo $x = 0$: $m \cdot (0 - 1) \ge 0 - 6$, torej $-m \ge -6$ in $m \le 6$.« -/
theorem m1_c (m : ℝ) : m * (0 - 1) ≥ 3 * 0 - 6 ↔ m ≤ 6 := by
  calc m * (0 - 1) ≥ 3 * 0 - 6 ↔ -m ≥ -6 := by constructor <;> intro h <;> linarith
    _ ↔ m ≤ 6 := by constructor <;> intro h <;> linarith

/-! ## Za maturo: Naloga 2 -/

/-- Pomožno: sistem Naloge 2: (m + 1)x + 2y = 3, 4x + (m − 1)y = m. -/
def sistemN2 (m x y : ℝ) : Prop := (m + 1) * x + 2 * y = 3 ∧ 4 * x + (m - 1) * y = m

/-- Naloga 2 a), RACUN: pri m = 0 (x + 2y = 3, 4x − y = 0, y = 4x, 9x = 3) je rešitev natanko (1/3, 4/3).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2a
besedilo: »Pri $m = 0$ je sistem $x + 2y = 3$, $4x - y = 0$. Iz druge enačbe je $y = 4x$; vstavimo v prvo: $9x = 3$, torej $x = \dfrac{1}{3}$ in $y = \dfrac{4}{3}$.« -/
theorem m2_a (x y : ℝ) : (x + 8 * x = 3 ↔ x = 1 / 3) ∧ (sistemN2 0 x y ↔ (x = 1 / 3 ∧ y = 4 / 3)) := by
  refine ⟨⟨fun h => by linarith, fun h => by subst h; norm_num⟩, ?_⟩
  unfold sistemN2
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Naloga 2 b), 1. del: iz prve enačbe z množenjem z m − 1 sledi (m + 1)(m − 1)x + 2(m − 1)y = 3(m − 1), druga je
enakovredna 8x + 2(m − 1)y = 2m.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2b-mnozenje
besedilo: »b) Prvo enačbo pomnožimo z $m - 1$, drugo z $2$: $(m + 1)(m - 1)x + 2(m - 1)y = 3(m - 1)$ in $8x + 2(m - 1)y = 2m$.« -/
theorem m2_mnozenje (m x y : ℝ) :
    ((m + 1) * x + 2 * y = 3 → (m + 1) * (m - 1) * x + 2 * (m - 1) * y = 3 * (m - 1)) ∧
    (4 * x + (m - 1) * y = m ↔ 8 * x + 2 * (m - 1) * y = 2 * m) :=
  ⟨fun h => by linear_combination (m - 1) * h, ⟨fun h => by linear_combination 2 * h,
    fun h => by linear_combination h / 2⟩⟩
/-- Predpostavka trditve `m2_mnozenje` se da izpolniti (m = 0, (1/3, 4/3)). -/
example := (m2_mnozenje 0 (1 / 3) (4 / 3)).1 (by norm_num)

/-- Naloga 2 b), RACUN: (m + 1)(m − 1) − 8 = m² − 9, 3(m − 1) − 2m = m − 3, in iz sistema sledi
(m² − 9)x = m − 3 (prva·(m − 1) − druga·2).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2b
besedilo: »Enačbi odštejemo: $\big((m + 1)(m - 1) - 8\big)x = 3(m - 1) - 2m$, torej $(m^2 - 9)x = m - 3$.« -/
theorem m2_b (m x y : ℝ) : (m + 1) * (m - 1) - 8 = m ^ 2 - 9 ∧ 3 * (m - 1) - 2 * m = m - 3 ∧
    (sistemN2 m x y → (m ^ 2 - 9) * x = m - 3) :=
  ⟨by ring, by ring, fun ⟨h1, h2⟩ => by linear_combination (m - 1) * h1 - 2 * h2⟩
/-- Predpostavke trditve `m2_b` se dajo izpolniti (m = 0, rešitev (1/3, 4/3)). -/
example := (m2_b 0 (1 / 3) (4 / 3)).2.2 ((m2_a (1 / 3) (4 / 3)).2.mpr ⟨rfl, rfl⟩)

/-- Naloga 2 c), d), RACUN: za m ≠ ±3 ima sistem natanko rešitev (1/(m + 3), (m + 4)/(m + 3)).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2-ena
besedilo: »d) $\left(\dfrac{1}{m + 3}, \dfrac{m + 4}{m + 3}\right)$« -/
theorem m2_ena (m x y : ℝ) (h3 : m ≠ 3) (h3' : m ≠ -3) :
    sistemN2 m x y ↔ (x = 1 / (m + 3) ∧ y = (m + 4) / (m + 3)) := by
  have ha : m - 3 ≠ 0 := sub_ne_zero.mpr h3
  have hb : m + 3 ≠ 0 := fun h => h3' (by linarith)
  constructor
  · intro hs
    obtain ⟨e1, e2⟩ := hs
    have hk := (m2_b m x y).2.2 ⟨e1, e2⟩
    have : (m - 3) * (x * (m + 3) - 1) = 0 := by linear_combination hk
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd h0 ha
    · have hx : x * (m + 3) = 1 := by linarith
      rw [eq_div_iff hb, eq_div_iff hb]
      exact ⟨hx, by linear_combination (m + 3) / 2 * e1 - (m + 1) / 2 * hx⟩
  · rintro ⟨rfl, rfl⟩
    unfold sistemN2
    constructor <;> field_simp <;> ring

/-- Predpostavki `m2_ena` se dasta izpolniti (m = 0). -/
example := m2_ena 0 (1 / 3) (4 / 3) (by norm_num) (by norm_num)

/-- Naloga 2 c), ena rešitev: (m² − 9)x = m − 3 ⇔ (m − 3)(m + 3)x = m − 3; za m ≠ ±3 koeficient ni 0 in sistem ima natanko eno
rešitev, ki je edina skupna točka premic.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2c-ena
besedilo: »c) Razstavimo: $(m - 3)(m + 3)x = m - 3$. Za $m \neq 3$ in $m \neq -3$ je koeficient različen od $0$, sistem ima natanko eno rešitev in premici se sekata.« -/
theorem m2_c_ena (m : ℝ) (h3 : m ≠ 3) (h3' : m ≠ -3) :
    (∀ x : ℝ, ((m ^ 2 - 9) * x = m - 3 ↔ (m - 3) * (m + 3) * x = m - 3)) ∧ (m - 3) * (m + 3) ≠ 0 ∧
    (∃! p : ℝ × ℝ, sistemN2 m p.1 p.2) ∧ ∃! p, p ∈ premicaS (m + 1) 2 3 ∩ premicaS 4 (m - 1) m := by
  have hu : ∃! p : ℝ × ℝ, sistemN2 m p.1 p.2 :=
    ⟨(1 / (m + 3), (m + 4) / (m + 3)), (m2_ena m _ _ h3 h3').mpr ⟨rfl, rfl⟩,
      fun p hp => Prod.ext ((m2_ena m _ _ h3 h3').mp hp).1 ((m2_ena m _ _ h3 h3').mp hp).2⟩
  refine ⟨fun x => ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩,
    mul_ne_zero (sub_ne_zero.mpr h3) (fun h => h3' (by linarith)), hu, ?_⟩
  simpa only [sistemN2, premicaS, Set.mem_inter_iff, Set.mem_ofPred_eq] using hu
/-- Predpostavki trditve `m2_c_ena` se dasta izpolniti (m = 0). -/
example := m2_c_ena 0 (by norm_num) (by norm_num)

/-- Naloga 2 d), RACUN: (m − 3)/(m² − 9) = 1/(m + 3) in (3 − (m + 1)/(m + 3))/2 = (m + 4)/(m + 3), ker
3 − (m + 1)/(m + 3) = (2m + 8)/(m + 3) (m ≠ ±3); pri m = 0 je to (1/3, 4/3).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2d
besedilo: »Za $m \neq \pm 3$ je $x = \dfrac{m - 3}{(m - 3)(m + 3)} = \dfrac{1}{m + 3}$. 8. d) Iz prve enačbe: $2y = 3 - \dfrac{m + 1}{m + 3} = \dfrac{3m + 9 - m - 1}{m + 3} = \dfrac{2m + 8}{m + 3}$, torej $y = \dfrac{m + 4}{m + 3}$. Preizkus pri $m = 0$ da $\left(\dfrac{1}{3}, \dfrac{4}{3}\right)$, enako kot v a).« -/
theorem m2_d (m : ℝ) (h3 : m ≠ 3) (h3' : m ≠ -3) : (m - 3) / (m ^ 2 - 9) = 1 / (m + 3) ∧
    3 - (m + 1) / (m + 3) = (3 * m + 9 - m - 1) / (m + 3) ∧
    (3 * m + 9 - m - 1) / (m + 3) = (2 * m + 8) / (m + 3) ∧
    (3 - (m + 1) / (m + 3)) / 2 = (m + 4) / (m + 3) ∧
    (1:ℝ) / (0 + 3) = 1 / 3 ∧ (0 + 4 : ℝ) / (0 + 3) = 4 / 3 := by
  have ha : m - 3 ≠ 0 := sub_ne_zero.mpr h3
  have hb : m + 3 ≠ 0 := fun h => h3' (by linarith)
  have hm : m ^ 2 - 9 = (m - 3) * (m + 3) := by ring
  refine ⟨?_, ?_, ?_, ?_, by norm_num, by norm_num⟩
  · rw [hm, div_mul_eq_div_div, div_self ha]
  · field_simp; ring
  · congr 1; ring
  · field_simp; ring

/-- Predpostavki `m2_d` se dasta izpolniti (m = 0). -/
example := m2_d 0 (by norm_num) (by norm_num)

/-- Naloga 2 d), x: za m ≠ ±3 ima vsaka rešitev sistema x = (m − 3)/((m − 3)(m + 3)) = 1/(m + 3).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2d-x
besedilo: »d) Za $m \neq \pm 3$ je $x = \dfrac{m - 3}{(m - 3)(m + 3)} = \dfrac{1}{m + 3}$.« -/
theorem m2_d_x (m x y : ℝ) (h3 : m ≠ 3) (h3' : m ≠ -3) (hs : sistemN2 m x y) :
    x = (m - 3) / ((m - 3) * (m + 3)) ∧ (m - 3) / ((m - 3) * (m + 3)) = 1 / (m + 3) := by
  have e : (m - 3) / ((m - 3) * (m + 3)) = 1 / (m + 3) := by
    rw [div_mul_eq_div_div, div_self (sub_ne_zero.mpr h3)]
  exact ⟨by rw [e]; exact ((m2_ena m x y h3 h3').mp hs).1, e⟩
/-- Predpostavke trditve `m2_d_x` se dajo izpolniti (m = 0, (1/3, 4/3)). -/
example := m2_d_x 0 (1 / 3) (4 / 3) (by norm_num) (by norm_num) ((m2_a _ _).2.mpr ⟨rfl, rfl⟩)

/-- Naloga 2 d), y: za rešitev sistema pri m ≠ ±3 je 2y = 3 − (m + 1)/(m + 3) = (3m + 9 − m − 1)/(m + 3) = (2m + 8)/(m + 3) in
y = (m + 4)/(m + 3); pri m = 0 je rešitev natanko (1/3, 4/3).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2d-y
besedilo: »d) Iz prve enačbe: $2y = 3 - \dfrac{m + 1}{m + 3} = \dfrac{3m + 9 - m - 1}{m + 3} = \dfrac{2m + 8}{m + 3}$, torej $y = \dfrac{m + 4}{m + 3}$. Preizkus pri $m = 0$ da $\left(\dfrac{1}{3}, \dfrac{4}{3}\right)$, enako kot v a).« -/
theorem m2_d_y (m x y : ℝ) (h3 : m ≠ 3) (h3' : m ≠ -3) (hs : sistemN2 m x y) :
    2 * y = 3 - (m + 1) / (m + 3) ∧ 3 - (m + 1) / (m + 3) = (3 * m + 9 - m - 1) / (m + 3) ∧
    (3 * m + 9 - m - 1) / (m + 3) = (2 * m + 8) / (m + 3) ∧ y = (m + 4) / (m + 3) ∧
    ∀ u v : ℝ, (sistemN2 0 u v ↔ u = 1 / 3 ∧ v = 4 / 3) := by
  obtain ⟨-, hy⟩ := (m2_ena m x y h3 h3').mp hs
  obtain ⟨-, d1, d2, d3, -, -⟩ := m2_d m h3 h3'
  exact ⟨by rw [hy, ← d3]; ring, d1, d2, hy, fun u v => (m2_a u v).2⟩
/-- Predpostavke trditve `m2_d_y` se dajo izpolniti (m = 0, (1/3, 4/3)). -/
example := m2_d_y 0 (1 / 3) (4 / 3) (by norm_num) (by norm_num) ((m2_a _ _).2.mpr ⟨rfl, rfl⟩)

/-- Naloga 2 c): pri m = 3 sta obe enačbi 4x + 2y = 3 (sovpadata, neskončno rešitev).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2-m3
besedilo: »Za $m = 3$ sta obe enačbi $4x + 2y = 3$: premici sovpadata in rešitev je neskončno.« -/
theorem m2_m3 (x y : ℝ) : sistemN2 3 x y ↔ 4 * x + 2 * y = 3 := by
  unfold sistemN2
  constructor
  · rintro ⟨h1, _⟩; linarith
  · intro h; constructor <;> linarith

/-- Naloga 2 c), RACUN: pri m = −3 sta enačbi −2x + 2y = 3 in 4x − 4y = −3 (deljena z −2:
−2x + 2y = 3/2), vzporedni; rešitve ni (0·x = −6).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2-m-minus3
besedilo: »Za $m = -3$ sta enačbi $-2x + 2y = 3$ in $4x - 4y = -3$. Druga, deljena z $-2$, je $-2x + 2y = \dfrac{3}{2}$. Premici sta vzporedni in različni, rešitve ni (enačba iz b) da $0 \cdot x = -6$).« -/
theorem m2_m_minus3 (x y : ℝ) : (4 * x - 4 * y = -3 ↔ -2 * x + 2 * y = 3 / 2) ∧ ((-3:ℝ) - 3 = -6) ∧
    ¬ sistemN2 (-3) x y := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ?_⟩
  unfold sistemN2
  rintro ⟨h1, h2⟩; linarith

/-- Naloga 2 e), RACUN (algebra): pri m ≠ ±3, kjer je rešitev ena, leži na y = 2x natanko pri m = −2:
(m + 4)/(m + 3) = 2/(m + 3) ⇔ m + 4 = 2 ⇔ m = −2.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2e
besedilo: »Iz $y = 2x$ sledi $\dfrac{m + 4}{m + 3} = \dfrac{2}{m + 3}$, torej $m + 4 = 2$ in $m = -2$, kar ni izločena vrednost.« -/
theorem m2_e (m : ℝ) (h3 : m ≠ 3) (h3' : m ≠ -3) :
    ((m + 4) / (m + 3) = 2 * (1 / (m + 3)) ↔ m = -2) := by
  have hb : m + 3 ≠ 0 := fun h => h3' (by linarith)
  rw [mul_one_div]
  constructor
  · intro h
    have := (div_left_inj₀ hb).mp h
    linarith
  · rintro rfl; norm_num

/-- Predpostavki `m2_e` se dasta izpolniti (m = −2). -/
example := m2_e (-2) (by norm_num) (by norm_num)

/-- Naloga 2 e): kadar ima sistem natanko eno rešitev, ta leži na premici y = 2x natanko pri m = −2.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2e-ena
besedilo: »torej $m + 4 = 2$ in $m = -2$, kar ni izločena vrednost« -/
theorem m2_e_ena (m : ℝ) (h : ∃! p : ℝ × ℝ, sistemN2 m p.1 p.2) :
    (∃ x y : ℝ, sistemN2 m x y ∧ y = 2 * x) ↔ m = -2 := by
  by_cases h3 : m = 3
  · subst h3
    exfalso
    obtain ⟨p, -, hu⟩ := h
    have a := hu (3 / 4, 0) (by unfold sistemN2; norm_num)
    have b := hu (0, 3 / 2) (by unfold sistemN2; norm_num)
    rw [← b] at a
    simp [Prod.ext_iff] at a
  by_cases h3' : m = -3
  · subst h3'
    exfalso
    obtain ⟨p, hp, -⟩ := h
    exact (m2_m_minus3 p.1 p.2).2.2 hp
  constructor
  · rintro ⟨x, y, hs, hy⟩
    rw [m2_ena m x y h3 h3'] at hs
    obtain ⟨rfl, rfl⟩ := hs
    exact (m2_e m h3 h3').mp hy
  · rintro rfl
    exact ⟨1, 2, by unfold sistemN2; norm_num, by norm_num⟩

/-- Predpostavka `m2_e_ena` se da izpolniti: pri m = −2 je rešitev natanko ena. -/
example := m2_e_ena (-2)
  ⟨(1, 2), by unfold sistemN2; norm_num, fun p hp => by
    obtain ⟨h1, h2⟩ := (m2_ena (-2) p.1 p.2 (by norm_num) (by norm_num)).mp hp
    ext <;> simp only [h1, h2] <;> norm_num⟩

/-- Naloga 2 e), opomba: pri m = 3 (neskončno rešitev, 4x + 2y = 3) na premici y = 2x leži rešitev
(3/8, 3/4); zato pogoj »natanko ena rešitev« v nalogi ni odveč.
pomozno – opomba v Leanu (pri m = 3 leži rešitev na y = 2x, zato je pogoj »natanko ena rešitev« potreben); v lekciji je ni -/
theorem m2_e_m3 : sistemN2 3 (3 / 8) (3 / 4) ∧ (3:ℝ) / 4 = 2 * (3 / 8) := by
  unfold sistemN2; norm_num

/-- Naloga 2 e), RACUN: pri m = −2 (−x + 2y = 3, 4x − 3y = −2) je rešitev natanko (1, 2); −1 + 4 = 3,
4 − 6 = −2.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#naloga2e-preizkus
besedilo: »Preizkus: pri $m = -2$ je rešitev $(1, 2)$; res je $-1 + 4 = 3$ in $4 - 6 = -2$.« -/
theorem m2_e_preizkus (x y : ℝ) : (sistemN2 (-2) x y ↔ (x = 1 ∧ y = 2)) ∧ (-1:ℝ) + 4 = 3 ∧ (4:ℝ) - 6 = -2 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [m2_ena (-2) x y (by norm_num) (by norm_num)]; norm_num

/-! ## Ustna vprašanja, Bolj natančno -/

/-- Ustno 2, RACUN: sistem x + my = 1, x + y = 2 pri m = 1 (x + y = 1, x + y = 2) nima rešitve.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#ustno2
besedilo: »Ti premici sta vzporedni in različni, zato sistem pri $m = 1$ nima rešitve.« -/
theorem ustno2 (x y : ℝ) : ¬ (x + 1 * y = 1 ∧ x + y = 2) := by
  rintro ⟨h1, h2⟩; linarith

/-- Ustno 3: 0 = 0 velja za vsak x (rešitev enačbe 0·x = 0 je ℝ, ne le x = 0); če pri sistemu y = k₁x + n₁, y = k₂x + n₂ enačba
(k₁ − k₂)x = n₂ − n₁ postane 0 = 0, premici sovpadata in rešitev je neskončno. 0 = 5 ne velja za noben x; če pri sistemu
nastane 0 = 5, sta premici vzporedni (enak k, različni množici) in rešitve ni.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#ustno3
besedilo: »Enakost $0 = 0$ je resnična za vsako vrednost neznanke, zato je rešitev vsako realno število, pri sistemu pa je rešitev neskončno, ker premici sovpadata. Enakost $0 = 5$ ni resnična za nobeno vrednost neznanke, zato enačba ali sistem nima rešitve, pri sistemu sta premici vzporedni. Napačno je sklepati, da $0 = 0$ pomeni $x = 0$.« -/
theorem ustno3 : {x : ℝ | 0 * x = 0} = Set.univ ∧ {x : ℝ | 0 * x = 0} ≠ {0} ∧
    (∀ k₁ n₁ k₂ n₂ : ℝ, k₁ - k₂ = 0 → n₂ - n₁ = 0 →
      premica k₁ n₁ = premica k₂ n₂ ∧ (premica k₁ n₁ ∩ premica k₂ n₂).Infinite) ∧ (¬ ∃ x : ℝ, 0 * x = 5) ∧
    ∀ k₁ n₁ k₂ n₂ : ℝ, k₁ - k₂ = 0 → n₂ - n₁ = 5 →
      k₁ = k₂ ∧ premica k₁ n₁ ≠ premica k₂ n₂ ∧ premica k₁ n₁ ∩ premica k₂ n₂ = ∅ :=
  ⟨napaka_nic_nic.1, napaka_nic_nic.2.1, lega_sovpadata, fun ⟨x, hx⟩ => enacba_nobena 5 (by norm_num) x hx,
    fun k₁ n₁ k₂ n₂ hA hB => lega_vzporedni k₁ n₁ k₂ n₂ hA (by rw [hB]; norm_num)⟩
/-- Predpostavke trditve `ustno3` se dajo izpolniti (y = 2x + 1 dvakrat; y = 2x + 1 in y = 2x + 6). -/
example := And.intro (ustno3.2.2.1 2 1 2 1 (by norm_num) (by norm_num)) (ustno3.2.2.2.2 2 1 2 6 (by norm_num) (by norm_num))

/-- Bolj natančno: če je a₁b₂ − a₂b₁ ≠ 0, ima sistem a₁x + b₁y = c₁, a₂x + b₂y = c₂ natanko eno rešitev
(premici se sekata).
pomozno – izrek dokaže eno smer (a₁b₂ ≠ a₂b₁ ⇒ natanko ena rešitev); lekcija pove le »natanko takrat« o legi premic -/
theorem det_ena (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (hD : a₁ * b₂ - a₂ * b₁ ≠ 0) :
    ∃! p : ℝ × ℝ, a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂ := by
  refine ⟨((c₁ * b₂ - c₂ * b₁) / (a₁ * b₂ - a₂ * b₁), (a₁ * c₂ - a₂ * c₁) / (a₁ * b₂ - a₂ * b₁)),
    ⟨?_, ?_⟩, ?_⟩
  · simp only
    rw [mul_div_assoc', mul_div_assoc', ← add_div, div_eq_iff hD]; ring
  · simp only
    rw [mul_div_assoc', mul_div_assoc', ← add_div, div_eq_iff hD]; ring
  · rintro ⟨x, y⟩ ⟨h1, h2⟩
    simp only at h1 h2
    refine Prod.ext ?_ ?_
    · show x = _
      rw [eq_div_iff hD]; linear_combination b₂ * h1 - b₁ * h2
    · show y = _
      rw [eq_div_iff hD]; linear_combination a₁ * h2 - a₂ * h1

/-- Predpostavka `det_ena` se da izpolniti (Primer 3 pri m = 0: 1·4 − 0·0 ≠ 0). -/
example := det_ena 1 0 2 0 4 4 (by norm_num)

/-- Bolj natančno: če je a₁b₂ = a₂b₁ (in a₁, b₁ nista oba 0), sistem nima natanko ene rešitve (premici sta
vzporedni ali sovpadata).
pomozno – izrek dokaže eno smer (a₁b₂ = a₂b₁ ⇒ ni natanko ene rešitve); lekcija pove le »natanko takrat« o legi premic -/
theorem det_nic (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (hD : a₁ * b₂ = a₂ * b₁) :
    ¬ ∃! p : ℝ × ℝ, a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂ := by
  rintro ⟨⟨x, y⟩, ⟨h1, h2⟩, hu⟩
  simp only at h1 h2
  have := hu (x + b₁, y - a₁) ⟨by simp only; linear_combination h1,
    by simp only; linear_combination h2 - hD⟩
  have e1 : x + b₁ = x := congrArg Prod.fst this
  have e2 : y - a₁ = y := congrArg Prod.snd this
  rcases h₁ with h | h
  · exact h (by linarith)
  · exact h (by linarith)

/-- Predpostavke `det_nic` se dajo izpolniti (Primer 3 pri m = 2: 1·4 = 2·2). -/
example := det_nic 1 2 2 2 4 4 (by norm_num) (by norm_num)

/-- Če je a₁b₂ = a₂b₁ in imata premici skupno točko (x, y), leži vsaka točka (u, v) prve premice tudi na drugi.
pomozno -/
theorem det_prenos (a₁ b₁ c₁ a₂ b₂ c₂ x y u v : ℝ) (h : a₁ ≠ 0 ∨ b₁ ≠ 0) (hD : a₁ * b₂ = a₂ * b₁)
    (h1 : a₁ * x + b₁ * y = c₁) (h2 : a₂ * x + b₂ * y = c₂) (h3 : a₁ * u + b₁ * v = c₁) :
    a₂ * u + b₂ * v = c₂ := by
  rcases h with h | h
  · exact mul_left_cancel₀ h (by linear_combination a₂ * (h3 - h1) + a₁ * h2 + (v - y) * hD)
  · exact mul_left_cancel₀ h (by linear_combination b₂ * (h3 - h1) + b₁ * h2 - (u - x) * hD)

/-- Bolj natančno: premici a₁x + b₁y = c₁ in a₂x + b₂y = c₂ (koeficienta pri nobeni nista oba 0) nimata skupne točke
(vzporedni) ali sta isti množici točk (sovpadata) natanko tedaj, ko je a₁b₂ = a₂b₁.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#det-lega
besedilo: »Premici $a_1 x + b_1 y = c_1$ in $a_2 x + b_2 y = c_2$ sta vzporedni ali sovpadata natanko takrat, ko velja« -/
theorem det_lega (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) (h₂ : a₂ ≠ 0 ∨ b₂ ≠ 0) :
    (premicaS a₁ b₁ c₁ ∩ premicaS a₂ b₂ c₂ = ∅ ∨ premicaS a₁ b₁ c₁ = premicaS a₂ b₂ c₂) ↔ a₁ * b₂ = a₂ * b₁ := by
  constructor
  · intro h
    by_contra hD
    obtain ⟨p, hp, hu⟩ := det_ena a₁ b₁ c₁ a₂ b₂ c₂ (sub_ne_zero.mpr hD)
    rcases h with h | h
    · exact Set.eq_empty_iff_forall_notMem.mp h p hp
    · have q1 : (p.1 + b₁, p.2 - a₁) ∈ premicaS a₁ b₁ c₁ := by
        simp only [premicaS, Set.mem_ofPred_eq]; linear_combination hp.1
      have q2 := h ▸ q1
      have e := hu _ ⟨q1, q2⟩
      have e1 : p.1 + b₁ = p.1 := congrArg Prod.fst e
      have e2 : p.2 - a₁ = p.2 := congrArg Prod.snd e
      rcases h₁ with h | h
      · exact h (by linarith)
      · exact h (by linarith)
  · intro hD
    by_cases h : ∃ p, p ∈ premicaS a₁ b₁ c₁ ∩ premicaS a₂ b₂ c₂
    · obtain ⟨p, hp1, hp2⟩ := h
      refine Or.inr (Set.ext fun q => ⟨fun hq => ?_, fun hq => ?_⟩)
      · exact det_prenos a₁ b₁ c₁ a₂ b₂ c₂ p.1 p.2 q.1 q.2 h₁ hD hp1 hp2 hq
      · exact det_prenos a₂ b₂ c₂ a₁ b₁ c₁ p.1 p.2 q.1 q.2 h₂ hD.symm hp2 hp1 hq
    · exact Or.inl (Set.eq_empty_of_forall_notMem fun p hp => h ⟨p, hp⟩)
/-- Predpostavki trditve `det_lega` se dasta izpolniti (Primer 3 pri m = −2: x − 2y = 2, −2x + 4y = 4). -/
example := det_lega 1 (-2) 2 (-2) 4 4 (by norm_num) (by norm_num)

/-- Bolj natančno: pogoj a₁b₂ = a₂b₁ velja natanko tedaj, ko sistem nima natanko ene rešitve (premici se ne sekata v eni sami
točki); velja tudi za navpični premici (b₁ = b₂ = 0).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#det-pogoj
besedilo: »$$a_1 b_2 = a_2 b_1$$« -/
theorem det_pogoj (a₁ b₁ c₁ a₂ b₂ c₂ : ℝ) (h₁ : a₁ ≠ 0 ∨ b₁ ≠ 0) :
    a₁ * b₂ = a₂ * b₁ ↔ ¬ ∃! p : ℝ × ℝ, a₁ * p.1 + b₁ * p.2 = c₁ ∧ a₂ * p.1 + b₂ * p.2 = c₂ := by
  refine ⟨det_nic a₁ b₁ c₁ a₂ b₂ c₂ h₁, fun h => ?_⟩
  by_contra hD
  exact h (det_ena a₁ b₁ c₁ a₂ b₂ c₂ (sub_ne_zero.mpr hD))
/-- Predpostavka trditve `det_pogoj` se da izpolniti (navpični premici x = 1 in 2x = 5). -/
example := det_pogoj 1 0 1 2 0 5 (by norm_num)

/-- Bolj natančno: pri b₁, b₂ ≠ 0 je a₁b₂ = a₂b₁ isto kot −a₁/b₁ = −a₂/b₂ (enaka smerna koeficienta).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#det-smerna
besedilo: »Pri $b_1 \neq 0$ in $b_2 \neq 0$ je to isto kot $-\dfrac{a_1}{b_1} = -\dfrac{a_2}{b_2}$, torej enaka smerna koeficienta« -/
theorem det_smerna (a₁ b₁ a₂ b₂ : ℝ) (hb₁ : b₁ ≠ 0) (hb₂ : b₂ ≠ 0) :
    a₁ * b₂ = a₂ * b₁ ↔ -a₁ / b₁ = -a₂ / b₂ := by
  rw [div_eq_div_iff hb₁ hb₂]
  constructor <;> intro h <;> linarith

/-- Predpostavki `det_smerna` se dasta izpolniti (b₁ = 2, b₂ = 4). -/
example := det_smerna 1 2 2 4 (by norm_num) (by norm_num)

/-- Bolj natančno: v Primeru 3 je pogoj 1·4 = m·m natanko m = 2 ali m = −2.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#det-p3
besedilo: »pogoj $4 = m^2$ pa da ravno $m = \pm 2$« -/
theorem det_p3 (m : ℝ) : 1 * 4 = m * m ↔ m = 2 ∨ m = -2 := by
  constructor
  · intro h
    have : (m - 2) * (m + 2) = 0 := by linear_combination -h
    rcases mul_eq_zero.mp this with h0 | h0
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- Bolj natančno in Z analogijo (garaža): množenje z negativnim številom obrne vrstni red (1 < 3, −3 < −1);
pri a < 0 je tudi 1/a < 0.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#obrat
besedilo: »če je $a < 0$, neenačbo $ax > b$ pomnožimo z negativnim številom $\dfrac{1}{a}$, to pa obrne vrstni red vseh števil na številski premici.« -/
theorem obrat (a x y : ℝ) (ha : a < 0) (h : x < y) : a * y < a * x ∧ 1 / a < 0 ∧ (-3:ℝ) < -1 :=
  ⟨by nlinarith, by rw [one_div]; exact inv_lt_zero.mpr ha, by norm_num⟩

/-- Predpostavki `obrat` se dasta izpolniti (a = −1, x = 1, y = 3). -/
example := obrat (-1) 1 3 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1, RACUN: −2x > 6, 3x < −9 in −x/3 > 1 imajo rešitev x < −3, −2x < 6 pa x > −3 (izjema).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri1
besedilo: »Ostale tri imajo rešitev $x < -3$. Pri $-2x < 6$ deljenje z $-2$ obrne znak in da $x > -3$.« -/
theorem preveri_1 (x : ℝ) : (-2 * x > 6 ↔ x < -3) ∧ (3 * x < -9 ↔ x < -3) ∧ (-x / 3 > 1 ↔ x < -3) ∧
    (-2 * x < 6 ↔ x > -3) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Preveri se 1: −2x > 6 delimo z −2 in obrnemo znak: x < 6/(−2) = −3.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri1-prva
besedilo: »Deliš z $-2$ in obrneš znak: $x < -3$, enako kot pri ostalih dveh.« -/
theorem preveri_1_prva (x : ℝ) : (-2 * x > 6 ↔ x < 6 / -2) ∧ (6 / -2 : ℝ) = -3 ∧
    ({x : ℝ | -2 * x > 6} = {x | 3 * x < -9} ∧ {x : ℝ | -2 * x > 6} = {x | -x / 3 > 1}) :=
  ⟨neen_neg (-2) 6 x (by norm_num), by norm_num,
    Set.ext fun x => (preveri_1 x).1.trans (preveri_1 x).2.1.symm,
    Set.ext fun x => (preveri_1 x).1.trans (preveri_1 x).2.2.1.symm⟩

/-- Preveri se 1: 3x < −9 delimo s 3 > 0, znak ostane: x < −9/3 = −3.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri1-druga
besedilo: »Deliš s pozitivnim $3$, znak ostane: $x < -3$.« -/
theorem preveri_1_druga (x : ℝ) : (0 : ℝ) < 3 ∧ (3 * x < -9 ↔ x < -9 / 3) ∧ (-9 / 3 : ℝ) = -3 :=
  ⟨by norm_num, by rw [lt_div_iff₀ (by norm_num), mul_comm], by norm_num⟩

/-- Preveri se 1: −x/3 > 1 pomnožimo z −3 in obrnemo znak: (−x/3)·(−3) = x < 1·(−3) = −3.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri1-tretja
besedilo: »Pomnožiš z $-3$ in obrneš znak: $x < -3$.« -/
theorem preveri_1_tretja (x : ℝ) : (-3 : ℝ) < 0 ∧ -(x / 3) * -3 = x ∧ (-(x / 3) > 1 ↔ x < 1 * -3) ∧
    (1 * -3 : ℝ) = -3 :=
  ⟨by norm_num, by ring, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Preveri se 2, RACUN: sistem y = mx + 1, y = −2x + 3 nima rešitve natanko pri m = −2; pri m = 0 je
presečišče (1, 1).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri2
besedilo: »Vzporedni sta pri $m = -2$; začetni vrednosti $1$ in $3$ sta različni, zato se premici ne sekata in rešitve ni.« -/
theorem preveri_2 (m : ℝ) : (¬ ∃ x y : ℝ, y = m * x + 1 ∧ y = -2 * x + 3) ↔ m = -2 := by
  constructor
  · intro h
    by_contra hm
    have hd : m + 2 ≠ 0 := fun h' => hm (by linarith)
    apply h
    refine ⟨2 / (m + 2), m * (2 / (m + 2)) + 1, rfl, ?_⟩
    have hc : 2 / (m + 2) * (m + 2) = 2 := div_mul_cancel₀ _ hd
    linear_combination hc
  · rintro rfl ⟨x, y, h1, h2⟩
    linarith

/-- Preveri se 2: pri m = 0 se premici sekata v (1, 1).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri2-m0
besedilo: »Pri $m = 0$ (na sliki) se premici sekata v $(1, 1)$« -/
theorem preveri_2_m0 : (1:ℝ) = 0 * 1 + 1 ∧ (1:ℝ) = -2 * 1 + 3 := by norm_num

/-- Preveri se 2: premici y = k₁x + 1 in y = k₂x + 3 sta pravokotni (vsak premik AB po prvi in CD po drugi imata skalarni
produkt 0) natanko pri k₁k₂ = −1, kar pri k₂ = −2 da 0,5; sistem nima rešitve natanko pri k₁ = k₂, pri 0,5 pa rešitev ima.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri2-pravokotnost
besedilo: »To je pogoj za pravokotnost ($k_1 k_2 = -1$). Rešitve ni, ko sta premici vzporedni: $k_1 = k_2$.« -/
theorem preveri_2_pravokotnost (k₁ k₂ : ℝ) : ((∀ A ∈ premica k₁ 1, ∀ B ∈ premica k₁ 1, ∀ C ∈ premica k₂ 3,
      ∀ D ∈ premica k₂ 3, (B.1 - A.1) * (D.1 - C.1) + (B.2 - A.2) * (D.2 - C.2) = 0) ↔ k₁ * k₂ = -1) ∧
    (k₁ * -2 = -1 ↔ k₁ = 0.5) ∧
    ((¬ ∃ x y : ℝ, y = k₁ * x + 1 ∧ y = k₂ * x + 3) ↔ k₁ = k₂) ∧ ∃ x y : ℝ, y = 0.5 * x + 1 ∧ y = -2 * x + 3 := by
  refine ⟨⟨fun h => ?_, ?_⟩, ⟨fun h => by norm_num; linarith, fun h => by rw [h]; norm_num⟩,
    ⟨fun h => ?_, ?_⟩, ⟨0.8, 1.4, by norm_num, by norm_num⟩⟩
  · have := h (0, k₁ * 0 + 1) rfl (1, k₁ * 1 + 1) rfl (0, k₂ * 0 + 3) rfl (1, k₂ * 1 + 3) rfl
    simp only at this; linarith
  · rintro h ⟨a, a'⟩ ha ⟨b, b'⟩ hb ⟨c, c'⟩ hc ⟨d, d'⟩ hd
    simp only [premica, Set.mem_ofPred_eq] at ha hb hc hd
    subst ha hb hc hd
    simp only; linear_combination (b - a) * (d - c) * h
  · by_contra hk
    have hd : k₁ - k₂ ≠ 0 := sub_ne_zero.mpr hk
    have hc : 2 / (k₁ - k₂) * (k₁ - k₂) = 2 := div_mul_cancel₀ _ hd
    exact h ⟨2 / (k₁ - k₂), k₁ * (2 / (k₁ - k₂)) + 1, rfl, by linear_combination hc⟩
  · rintro rfl ⟨x, y, h1, h2⟩; linarith
/-- Predpostavke trditve `preveri_2_pravokotnost` se dajo izpolniti (y = 0,5x + 1 in y = −2x + 3). -/
example := (preveri_2_pravokotnost 0.5 (-2)).1.2 (by norm_num) (0, 1) (by norm_num [premica]) (2, 2)
  (by norm_num [premica]) (0, 3) (by norm_num [premica]) (1, 1) (by norm_num [premica])

/-- Preveri se 3: mx + 3 < 3x + m ⇔ (m − 3)x < m − 3 (koraka A, B pravilna); za m > 3 je x < 1, za m < 3
x > 1 (korak C je napačen), za m = 3 rešitve ni (D pravilen).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri3
besedilo: »Za $m < 3$ je $m - 3$ negativen, zato se znak obrne: $x > 1$. Pravilno: za $m > 3$ je $x < 1$, za $m < 3$ je $x > 1$.« -/
theorem preveri_3 (m x : ℝ) : (m * x + 3 < 3 * x + m ↔ m * x - 3 * x < m - 3) ∧
    (m * x - 3 * x = (m - 3) * x) ∧
    (m > 3 → (m * x + 3 < 3 * x + m ↔ x < 1)) ∧ (m < 3 → (m * x + 3 < 3 * x + m ↔ x > 1)) ∧
    (m = 3 → ¬ (m * x + 3 < 3 * x + m)) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by ring, fun hm => ⟨fun h => ?_, fun h => ?_⟩,
    fun hm => ⟨fun h => ?_, fun h => ?_⟩, fun hm h => ?_⟩
  · nlinarith
  · nlinarith
  · nlinarith
  · nlinarith
  · subst hm; linarith
/-- Predpostavke trditve `preveri_3` se dajo izpolniti (m = 4, m = 0, m = 3). -/
example := And.intro ((preveri_3 4 0).2.2.1 (by norm_num))
  (And.intro ((preveri_3 0 2).2.2.2.1 (by norm_num)) ((preveri_3 3 5).2.2.2.2 rfl))

/-- Preveri se 3: korak C je napačen: pri m = 0 je x = 0 < 1, ni pa rešitev (3 < 0 ne velja).
pomozno – protiprimer (m = 0, x = 0) za napačni korak C; razlaga kviza 3 ga ne navede -/
theorem preveri_3_c : (0:ℝ) < 1 ∧ ¬ ((0:ℝ) * 0 + 3 < 3 * 0 + 0) := by norm_num

/-- Preveri se 3, korak B: mx − 3x = (m − 3)x, zato mx − 3x < m − 3 ⇔ (m − 3)x < m − 3.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri3-b
besedilo: »Izpostavljanje $x$ je pravilno: $mx - 3x = (m-3)x$.« -/
theorem preveri_3_b (m x : ℝ) : m * x - 3 * x = (m - 3) * x ∧ (m * x - 3 * x < m - 3 ↔ (m - 3) * x < m - 3) := by
  have h : m * x - 3 * x = (m - 3) * x := by ring
  exact ⟨h, by rw [h]⟩

/-- Preveri se 3, korak D: pri m = 3 je neenačba enakovredna 0 < 0, kar ne velja, zato rešitve ni.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri3-d
besedilo: »$0 < 0$ res ne velja (neenačba je stroga), zato rešitve ni. Korak je pravilen.« -/
theorem preveri_3_d (m : ℝ) (hm : m = 3) : (∀ x, (m * x + 3 < 3 * x + m ↔ (0 : ℝ) < 0)) ∧ ¬ (0 : ℝ) < 0 ∧
    ¬ ∃ x, m * x + 3 < 3 * x + m :=
  ⟨fun x => ⟨fun h => absurd h ((preveri_3 m x).2.2.2.2 hm), fun h => absurd h (lt_irrefl 0)⟩, lt_irrefl 0,
    fun ⟨x, h⟩ => (preveri_3 m x).2.2.2.2 hm h⟩
/-- Predpostavka trditve `preveri_3_d` se da izpolniti. -/
example := preveri_3_d 3 rfl

/-- Preveri se 4, RACUN: sistem 2x + my = 1, 4x + 6y = 5 nima rešitve natanko pri m = 3 (2·6 = 4m; tedaj
2x + 3y = 1 in 2x + 3y = 5/2).
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri4
besedilo: »$2 \cdot 6 = 4m$ da $m = 3$. Tedaj je prva enačba $2x + 3y = 1$, druga pa $2x + 3y = \dfrac{5}{2}$: vzporedni premici, rešitve ni.« -/
theorem preveri_4 (m : ℝ) : (¬ ∃ x y : ℝ, 2 * x + m * y = 1 ∧ 4 * x + 6 * y = 5) ↔ m = 3 := by
  constructor
  · intro h
    by_contra hm
    have hD : 2 * 6 - 4 * m ≠ 0 := fun h' => hm (by linarith)
    obtain ⟨⟨x, y⟩, ⟨h1, h2⟩, _⟩ := det_ena 2 m 1 4 6 5 hD
    exact h ⟨x, y, h1, h2⟩
  · rintro rfl ⟨x, y, h1, h2⟩
    linarith

/-- Preveri se 4: 2·6 = 4m ⇔ m = 3; pri m = 3 je druga enačba (deljena z 2) 2x + 3y = 5/2.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri4-pogoj
besedilo: »$2 \cdot 6 = 4m$ da $m = 3$. Tedaj je prva enačba $2x + 3y = 1$, druga pa $2x + 3y = \dfrac{5}{2}$« -/
theorem preveri_4_pogoj (m x y : ℝ) : (2 * 6 = 4 * m ↔ m = 3) ∧ (4 * x + 6 * y = 5 ↔ 2 * x + 3 * y = 5 / 2) :=
  ⟨⟨fun h => by linarith, fun h => by subst h; norm_num⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Preveri se 4: 2x + my = 1 (m ≠ 0) je y = −(2/m)x + 1/m, 4x + 6y = 5 je y = −(2/3)x + 5/6; smerna koeficienta sta enaka
natanko pri m = 3; pri m = −3 ima sistem rešitev, zato −3 ni pravilno.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri4-predznak
besedilo: »Predznak: smerna koeficienta sta $-\dfrac{2}{m}$ in $-\dfrac{2}{3}$, enaka sta pri $m = 3$.« -/
theorem preveri_4_predznak (m x y : ℝ) (hm : m ≠ 0) : (2 * x + m * y = 1 ↔ y = -(2 / m) * x + 1 / m) ∧
    (4 * x + 6 * y = 5 ↔ y = -(2 / 3) * x + 5 / 6) ∧ (-(2 / m) = -(2 / 3) ↔ m = 3) ∧
    ∃ u v : ℝ, 2 * u + -3 * v = 1 ∧ 4 * u + 6 * v = 5 := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩, ?_, ⟨7 / 8, 1 / 4, by norm_num, by norm_num⟩⟩
  · rw [show -(2 / m) * x + 1 / m = (1 - 2 * x) / m by ring, eq_div_iff hm]
    exact ⟨fun h => by linarith, fun h => by linarith⟩
  · rw [neg_inj, div_eq_div_iff hm (by norm_num)]
    exact ⟨fun h => by linarith, fun h => by linarith⟩
/-- Predpostavka trditve `preveri_4_predznak` se da izpolniti (m = 3). -/
example := preveri_4_predznak 3 1 0 (by norm_num)

/-- Preveri se 4: sistem 2x + my = 1, 4x + 6y = 5 nima rešitve natanko pri 2·6 = 4·m; pri obrnjenem razmerju m = 4/3 (≈ 1,33) ima
rešitev.
trditev: MAT-SS-1/enacbe-neenacbe-in-sistemi-s-parametrom#preveri4-razmerje
besedilo: »Razmerje je obrnjeno. Pogoj je $2 \cdot 6 = 4 \cdot m$.« -/
theorem preveri_4_razmerje (m : ℝ) : ((¬ ∃ x y : ℝ, 2 * x + m * y = 1 ∧ 4 * x + 6 * y = 5) ↔ 2 * 6 = 4 * m) ∧
    |(4 / 3 : ℝ) - 1.33| < 0.005 ∧ ∃ x y : ℝ, 2 * x + 4 / 3 * y = 1 ∧ 4 * x + 6 * y = 5 := by
  refine ⟨(preveri_4 m).trans (preveri_4_pogoj m 0 0).1.symm, by rw [abs_lt]; constructor <;> norm_num,
    ⟨-1 / 10, 9 / 10, by norm_num, by norm_num⟩⟩

end Evklid.Lekcije.MAT_SS_1.EnacbeNeenacbeInSistemiSParametrom
