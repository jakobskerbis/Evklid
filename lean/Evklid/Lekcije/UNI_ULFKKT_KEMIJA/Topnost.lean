/-
vir: content/lessons/UNI-ULFKKT-KEMIJA/topnost.md
sha256: 7f3aaea12b7fdf3ef3ef3b18c6f2475ae07ad13b57eaebc3555ae07ec81c565f
Model: koncentracije so pozitivna realna števila v mol/L, množine v mol, mase v g, prostornine v L; enote so izpuščene. `ip m n a b = aᵐ·bⁿ` je ionski produkt soli A_mB_n;
raztopina je nasičena, ko je enak Kₛₚ. Topnost s: s mol soli na liter da m·s kationov in n·s anionov (ohranitev atomov, drugih virov in drugih ravnotežij ni, aktivnostni
koeficienti so 1, kjer ni povedano drugače). Predpostavke lekcije: ΔG = ΔG° + RT ln Q in ΔG° = −RT ln Kₛₚ (`raztapljanje` pomeni ΔG < 0, `obarjanje` ΔG > 0), ionski produkt vode 10⁻¹⁴ (25 °C), pri `hitrosti` stalna hitrost raztapljanja in hitrost obarjanja, sorazmerna s Q,
vrednosti Kₛₚ in molskih mas. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; »=« pri zaokroženih vrednostih enako kot »≈«; »≈ 550«, »≈ 950« in »približno 9000-krat« na dve oziroma eno
veljavno mesto. Kjer lekcija računa z že zaokroženo vrednostjo, je dokazan račun s to vrednostjo, pri topnostih še z nezaokroženo.
Ni v Leanu: definicija topnosti, vrednosti Kₛₚ (podatki) in odvisnost od temperature, koraki in izvedba gravimetrije, lastnosti dobre oborine, amfoterni hidroksidi in kompleksi, soobarjanje,
Debye-Hücklov zakon, uporaba v stroki, hitrost nukleacije, risba.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_KEMIJA.Topnost

open Set

/-- −log₁₀ X: to je pH (X = [H₃O⁺]), pOH (X = [OH⁻]) ali pK (X = K). -/
noncomputable def pX (x : ℝ) : ℝ := -Real.logb 10 x

/-- pomozno -/
theorem pX_pot (n : ℤ) : pX ((10 : ℝ) ^ n) = -n := by
  unfold pX
  rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]

/-- pomozno -/
theorem pX_iff {h : ℝ} (hh : 0 < h) (x : ℝ) : pX h = x ↔ h = (10 : ℝ) ^ (-x) := by
  unfold pX
  rw [neg_eq_iff_eq_neg, Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hh, eq_comm]

/-- pomozno -/
theorem pX_mul {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX (a * b) = pX a + pX b := by
  unfold pX; rw [Real.logb_mul ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pX_div {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX (a / b) = pX a - pX b := by
  unfold pX; rw [Real.logb_div ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pX_lt {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX a < pX b ↔ b < a := by
  unfold pX; rw [neg_lt_neg_iff, Real.logb_lt_logb_iff (by norm_num) hb ha]

/-- pomozno -/
theorem pX_inj {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX a = pX b ↔ a = b := by
  refine ⟨fun h => le_antisymm (not_lt.1 fun k => ?_) (not_lt.1 fun k => ?_), fun h => by rw [h]⟩
  · exact (h ▸ (pX_lt ha hb).2 k).false
  · exact (h ▸ (pX_lt hb ha).2 k).false

/-- Spodnja meja za −log₁₀ c iz cele potence.
pomozno -/
theorem pX_sp (c : ℝ) (q : ℕ) (a : ℤ) (hc : 0 < c) (hq : 0 < q) (h : c ^ q < (10 : ℝ) ^ (-a)) : (a : ℝ) / q < pX c := by
  have k := (pX_lt (zpow_pos (by norm_num) _) (pow_pos hc q)).2 h
  rw [pX_pot] at k
  have e : pX (c ^ q) = q * pX c := by unfold pX; rw [Real.logb_pow]; ring
  rw [e] at k; push_cast at k
  rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith

/-- Zgornja meja za −log₁₀ c iz cele potence.
pomozno -/
theorem pX_zg (c : ℝ) (q : ℕ) (b : ℤ) (hc : 0 < c) (hq : 0 < q) (h : (10 : ℝ) ^ (-b) < c ^ q) : pX c < (b : ℝ) / q := by
  have k := (pX_lt (pow_pos hc q) (zpow_pos (by norm_num) _)).2 h
  rw [pX_pot] at k
  have e : pX (c ^ q) = q * pX c := by unfold pX; rw [Real.logb_pow]; ring
  rw [e] at k; push_cast at k
  rw [lt_div_iff₀ (by exact_mod_cast hq)]; linarith

/-- pomozno -/
theorem pX_man (m : ℝ) (k : ℕ) (hm : 0 < m) : pX (m / 10 ^ k) = pX m + k := by
  rw [pX_div hm (by positivity), ← zpow_natCast, pX_pot]; push_cast; ring

/-- Ionski produkt vode pri 25 °C (merjen podatek lekcije). -/
noncomputable def Kw : ℝ := 1.0e-14

/-- pomozno -/
theorem Kw_poz : 0 < Kw := by unfold Kw; norm_num

/-- pomozno -/
theorem pKw : pX Kw = 14 := by
  rw [Kw, show (1.0e-14 : ℝ) = 10 ^ (-14 : ℤ) by norm_num, pX_pot]; norm_num

/-- pomozno -/
theorem oh_poz {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) : 0 < oh :=
  (pos_iff_pos_of_mul_pos (hK ▸ Kw_poz : 0 < h * oh)).1 hh

/-- pomozno -/
theorem vsota14 {h oh : ℝ} (hh : 0 < h) (hK : h * oh = Kw) : pX h + pX oh = 14 := by
  rw [← pX_mul hh (oh_poz hh hK), hK, pKw]

/-- Meji za kvadratni koren.
pomozno -/
theorem kor {l u a : ℝ} (hu : 0 < u) (h1 : l ^ 2 < a) (h2 : a < u ^ 2) : l < √a ∧ √a < u :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hu).2 h2⟩

/-- Spodnja meja za ln c iz cele potence števila e.
pomozno -/
theorem ln_sp (c : ℝ) (q a : ℕ) (hq : 0 < q) (h : (2.7182818286 : ℝ) ^ a < c ^ q) : (a : ℝ) / q < Real.log c := by
  have k : Real.exp 1 ^ a < c ^ q := lt_of_le_of_lt (pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le a) h
  have k2 := Real.log_lt_log (pow_pos (Real.exp_pos 1) a) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith

/-- Zgornja meja za ln c iz cele potence števila e.
pomozno -/
theorem ln_zg (c : ℝ) (q b : ℕ) (hc : 0 < c) (hq : 0 < q) (h : c ^ q < (2.7182818283 : ℝ) ^ b) : Real.log c < (b : ℝ) / q := by
  have k : c ^ q < Real.exp 1 ^ b := lt_of_lt_of_le h (pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le b)
  have k2 := Real.log_lt_log (pow_pos hc q) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [lt_div_iff₀ (by exact_mod_cast hq)]; linarith

/-- Meji pozitivnega števila iz meja njegove potence.
pomozno -/
theorem pot_vmes {l u x : ℝ} (k : ℕ) (hx : 0 < x) (hu : 0 < u) (h1 : l ^ k < x ^ k) (h2 : x ^ k < u ^ k) : l < x ∧ x < u :=
  ⟨lt_of_pow_lt_pow_left₀ k hx.le h1, lt_of_pow_lt_pow_left₀ k hu.le h2⟩

/-- Kubični koren.
pomozno -/
theorem kub {x y : ℝ} (hy : 0 < y) : 0 < y ^ (1 / 3 : ℝ) ∧ (0 < x → (x ^ 3 = y ↔ x = y ^ (1 / 3 : ℝ))) := by
  refine ⟨by positivity, fun hx => ?_⟩
  rw [show (1 / 3 : ℝ) = ((3 : ℕ) : ℝ)⁻¹ by norm_num]
  constructor
  · intro h; rw [← h, Real.pow_rpow_inv_natCast hx.le (by norm_num)]
  · intro h; rw [h, Real.rpow_inv_natCast_pow hy.le (by norm_num)]

/-! ## Topnostni produkt -/

/-- Ionski produkt soli A_mB_n pri koncentracijah a (kation) in b (anion). -/
def ip (m n : ℕ) (a b : ℝ) : ℝ := a ^ m * b ^ n

/-- Elementi lekcije in naboj q. -/
inductive El | Ag | Cl | Ca | F | Cr | O | q
  deriving DecidableEq

/-- Delec (molekula, ion, formulska enota): seznam atomov s številom, naboj pa kot postavka `q`. -/
abbrev Delec := List (El × ℤ)

/-- Skupno število atomov elementa oziroma skupni naboj (`q`) na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ :=
  (s.map fun p => p.1 * ((p.2.filter fun k => k.1 = e).map Prod.snd).sum).sum

/-- Enačba je urejena: na obeh straneh je enako atomov vsakega elementa in enak naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Splošna konstanta z aktivnostmi (γ·koncentracija, trdna snov aS): pri aS = 1 in γ = 1 je to zmnožek potenc koncentracij ionov, trdna snov pa v njem ne nastopa.
trditev: UNI-ULFKKT-KEMIJA/topnost#izpeljava-ksp
besedilo: »splošna konstanta je $K = a(\mathrm{A})^m a(\mathrm{B})^n / a(\mathrm{A}_m\mathrm{B}_n,\mathrm{s})$; čista trdna snov ima aktivnost $1$, ioni pa $a_i \approx [i]$, zato $K = K_\mathrm{sp}$« -/
theorem izpeljava_ksp (m n : ℕ) (K a b aA aB aS γA γB : ℝ) (hK : K = aA ^ m * aB ^ n / aS) (h1 : aA = γA * a) (h2 : aB = γB * b) (hS : aS = 1) :
    K = γA ^ m * γB ^ n * ip m n a b ∧ (γA = 1 → γB = 1 → K = ip m n a b) := by
  have e : K = γA ^ m * γB ^ n * ip m n a b := by rw [hK, h1, h2, hS, ip, div_one, mul_pow, mul_pow]; ring
  exact ⟨e, fun g1 g2 => by rw [e, g1, g2]; simp⟩

example := (izpeljava_ksp 1 2 12 3 2 3 2 1 1 1 (by norm_num) (by norm_num) (by norm_num) rfl).2 rfl rfl

/-- Koeficienta pri raztapljanju sta z ohranitvijo atomov določena (1 in 1), zato je nasičena raztopina natanko tista z [Ag⁺][Cl⁻] = 1,8·10⁻¹⁰.
trditev: UNI-ULFKKT-KEMIJA/topnost#agcl
besedilo: »$\mathrm{AgCl(s) \rightleftharpoons Ag^+ + Cl^-}$: $K_\mathrm{sp} = [\mathrm{Ag^+}][\mathrm{Cl^-}] = 1{,}8 \cdot 10^{-10}$,« -/
theorem agcl (x y : ℕ) (a b : ℝ) (h : Urejena [(1, [(.Ag, 1), (.Cl, 1)])] [(x, [(.Ag, 1), (.q, 1)]), (y, [(.Cl, 1), (.q, -1)])]) :
    x = 1 ∧ y = 1 ∧ (ip x y a b = 1.8e-10 ↔ a * b = 1.8e-10) := by
  have h1 := h .Ag
  have h2 := h .Cl
  simp [skupaj] at h1 h2
  have e1 : x = 1 := by omega
  have e2 : y = 1 := by omega
  subst e1 e2; simp [ip]

example := agcl 1 1 1 2 (by intro e; cases e <;> rfl)

/-- Kalcijev fluorid: koeficienta 1 in 2, zato [Ca²⁺][F⁻]² = 3,9·10⁻¹¹.
trditev: UNI-ULFKKT-KEMIJA/topnost#caf2
besedilo: »$\mathrm{CaF_2(s) \rightleftharpoons Ca^{2+} + 2\,F^-}$: $K_\mathrm{sp} = [\mathrm{Ca^{2+}}][\mathrm{F^-}]^2 = 3{,}9 \cdot 10^{-11}$,« -/
theorem caf2 (x y : ℕ) (a b : ℝ) (h : Urejena [(1, [(.Ca, 1), (.F, 2)])] [(x, [(.Ca, 1), (.q, 2)]), (y, [(.F, 1), (.q, -1)])]) :
    x = 1 ∧ y = 2 ∧ (ip x y a b = 3.9e-11 ↔ a * b ^ 2 = 3.9e-11) := by
  have h1 := h .Ca
  have h2 := h .F
  simp [skupaj] at h1 h2
  have e1 : x = 1 := by omega
  have e2 : y = 2 := by omega
  subst e1 e2; simp [ip]

example := caf2 1 2 1 2 (by intro e; cases e <;> rfl)

/-- Srebrov kromat: koeficienta 2 in 1, zato [Ag⁺]²[CrO₄²⁻] = 1,1·10⁻¹².
trditev: UNI-ULFKKT-KEMIJA/topnost#ag2cro4
besedilo: »$\mathrm{Ag_2CrO_4(s) \rightleftharpoons 2\,Ag^+ + CrO_4^{2-}}$: $K_\mathrm{sp} = [\mathrm{Ag^+}]^2[\mathrm{CrO_4^{2-}}] = 1{,}1 \cdot 10^{-12}$,« -/
theorem ag2cro4 (x y : ℕ) (a b : ℝ) (h : Urejena [(1, [(.Ag, 2), (.Cr, 1), (.O, 4)])] [(x, [(.Ag, 1), (.q, 1)]), (y, [(.Cr, 1), (.O, 4), (.q, -2)])]) :
    x = 2 ∧ y = 1 ∧ (ip x y a b = 1.1e-12 ↔ a ^ 2 * b = 1.1e-12) := by
  have h1 := h .Ag
  have h2 := h .Cr
  simp [skupaj] at h1 h2
  have e1 : x = 2 := by omega
  have e2 : y = 1 := by omega
  subst e1 e2; simp [ip]

example := ag2cro4 2 1 1 2 (by intro e; cases e <;> rfl)

/-- Dolijemo enako prostornino vode: koncentraciji se razpolovita, Q pade na četrtino Kₛₚ (sol se raztaplja); v novem ravnotežju (spet enaki koncentraciji ionov) je [Ag⁺] enaka kot prej.
trditev: UNI-ULFKKT-KEMIJA/topnost#dolivanje
besedilo: »Takoj po dolivanju se razpolovi, po vzpostavitvi ravnotežja pa je enaka kot prej.« -/
theorem dolivanje (K a V n a' : ℝ) (hV : 0 < V) (ha : 0 < a) (hn : a = n / V) (h : ip 1 1 a a = K) (ha' : 0 < a') (h' : ip 1 1 a' a' = K) :
    n / (2 * V) = a / 2 ∧ ip 1 1 (a / 2) (a / 2) = K / 4 ∧ ip 1 1 (a / 2) (a / 2) < K ∧ a' = a := by
  simp only [ip, pow_one] at h h' ⊢
  refine ⟨by rw [hn]; field_simp, by linarith, by nlinarith, ?_⟩
  exact (mul_self_inj ha'.le ha.le).1 (h'.trans h.symm)

example := dolivanje 4 2 1 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ip]) (by norm_num) (by norm_num [ip])

/-! ## Topnostni produkt in topnost -/

/-- Koeficient mᵐnⁿ. -/
def kf (m n : ℕ) : ℝ := (m : ℝ) ^ m * (n : ℝ) ^ n

/-- pomozno -/
theorem kf_poz {m n : ℕ} (hm : 0 < m) (hn : 0 < n) : 0 < kf m n := by unfold kf; positivity

/-- pomozno -/
theorem ip_kf (m n : ℕ) (s : ℝ) : ip m n (m * s) (n * s) = kf m n * s ^ (m + n) := by unfold ip kf; rw [mul_pow, mul_pow, pow_add]; ring

/-- pomozno -/
theorem topnost_iff {m n : ℕ} {K s : ℝ} (hm : 0 < m) (hn : 0 < n) (hK : 0 < K) (hs : 0 < s) :
    K = kf m n * s ^ (m + n) ↔ s = (K / kf m n) ^ (1 / ((m + n : ℕ) : ℝ)) := by
  have k := kf_poz hm hn
  have e : K = kf m n * s ^ (m + n) ↔ s ^ (m + n) = K / kf m n := by rw [eq_div_iff k.ne', mul_comm, eq_comm]
  rw [e]
  have p : 0 < K / kf m n := div_pos hK k
  constructor
  · intro h; rw [← h, one_div, Real.pow_rpow_inv_natCast hs.le (by omega)]
  · intro h; rw [h, one_div, Real.rpow_inv_natCast_pow p.le (by omega)]

/-- Izrek za čisto vodo ([A] = ms, [B] = ns): Kₛₚ = mᵐnⁿs^(m+n), obratno je s natanko (m+n)-ti koren.
trditev: UNI-ULFKKT-KEMIJA/topnost#izrek
besedilo: »$$K_\mathrm{sp} = (ms)^m(ns)^n = m^m n^n\,s^{m+n}, \qquad s = \sqrt[m+n]{\frac{K_\mathrm{sp}}{m^m n^n}}.$$« -/
theorem izrek (m n : ℕ) (K s : ℝ) (hm : 0 < m) (hn : 0 < n) (hK : 0 < K) (hs : 0 < s) (h : K = ip m n (m * s) (n * s)) :
    K = (m * s) ^ m * (n * s) ^ n ∧ K = (m : ℝ) ^ m * (n : ℝ) ^ n * s ^ (m + n) ∧ s = (K / ((m : ℝ) ^ m * (n : ℝ) ^ n)) ^ (1 / ((m + n : ℕ) : ℝ)) :=
  ⟨h, h.trans (ip_kf m n s), (topnost_iff hm hn hK hs).1 (h.trans (ip_kf m n s))⟩

example := izrek 1 2 4 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [ip])

/-- Iz N mol raztopljene soli v prostornini V nastane mN mol kationov in nN mol anionov; koncentraciji vstavimo v Kₛₚ.
trditev: UNI-ULFKKT-KEMIJA/topnost#dokaz
besedilo: »*Dokaz.* Vsaka raztopljena formulska enota da $m$ kationov in $n$ anionov, drugih virov teh ionov ni, zato je $[\mathrm{A}] = ms$ in $[\mathrm{B}] = ns$; vstavimo v $K_\mathrm{sp}$. $\square$« -/
theorem dokaz (m n : ℕ) (N V s a b K : ℝ) (hs : s = N / V) (ha : a = m * N / V) (hb : b = n * N / V) (hK : K = ip m n a b) :
    a = m * s ∧ b = n * s ∧ K = kf m n * s ^ (m + n) := by
  have e1 : a = m * s := by rw [ha, hs]; ring
  have e2 : b = n * s := by rw [hb, hs]; ring
  exact ⟨e1, e2, by rw [hK, e1, e2, ip_kf]⟩

example := dokaz 1 2 2 2 1 1 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ip])

/-- Izrek s pogojem čiste vode: ioni so le iz soli, zapisan kot v Nalogi.
trditev: UNI-ULFKKT-KEMIJA/topnost#n2-izrek
besedilo: »$K_\mathrm{sp} = m^m n^n s^{m+n}$« -/
theorem n2_izrek (m n : ℕ) (N V a b K : ℝ) (ha : a = m * N / V) (hb : b = n * N / V) (hK : K = ip m n a b) : K = (m : ℝ) ^ m * (n : ℝ) ^ n * (N / V) ^ (m + n) :=
  (dokaz m n N V _ a b K rfl ha hb hK).2.2

example := n2_izrek 1 2 2 2 1 2 4 (by norm_num) (by norm_num) (by norm_num [ip])

/-- Dokaz izreka: v litru raztopine je s mol raztopljene soli, od tod ms kationov in ns anionov.
trditev: UNI-ULFKKT-KEMIJA/topnost#n2-dokaz
besedilo: »iz $s$ mol raztopljene soli na liter nastane $ms$ mol kationov in $ns$ mol anionov, drugih virov ni; vstavimo $[\mathrm{A}] = ms$, $[\mathrm{B}] = ns$ v $K_\mathrm{sp} = [\mathrm{A}]^m[\mathrm{B}]^n$« -/
theorem n2_dokaz (m n : ℕ) (s a b K : ℝ) (ha : a = m * s / 1) (hb : b = n * s / 1) (hK : K = ip m n a b) : a = m * s ∧ b = n * s ∧ K = (m * s) ^ m * (n * s) ^ n := by
  rw [div_one] at ha hb
  exact ⟨ha, hb, by rw [hK, ha, hb, ip]⟩

example := n2_dokaz 1 2 1 1 2 4 (by norm_num) (by norm_num) (by norm_num [ip])

/-- pomozno -/
theorem narasca {m n : ℕ} {K K' s s' : ℝ} (hm : 0 < m) (hn : 0 < n) (hs : 0 < s) (hs' : 0 < s') (h : K = kf m n * s ^ (m + n)) (h' : K' = kf m n * s' ^ (m + n)) :
    K < K' ↔ s < s' := by
  rw [h, h', mul_lt_mul_iff_right₀ (kf_poz hm hn), pow_lt_pow_iff_left₀ hs.le hs'.le (by omega)]

/-- Pri soleh istega tipa ima sol z manjšim Kₛₚ natanko manjšo topnost; s kot funkcija Kₛₚ je na pozitivnih številih strogo naraščajoča.
trditev: UNI-ULFKKT-KEMIJA/topnost#n2-isti-tip
besedilo: »Za soli istega tipa (enaka $m$ in $n$) je $s = (K_\mathrm{sp}/m^m n^n)^{1/(m+n)}$ strogo naraščajoča funkcija $K_\mathrm{sp}$, zato tam manjši $K_\mathrm{sp}$ res pomeni manjšo topnost.« -/
theorem n2_isti_tip (m n : ℕ) (hm : 0 < m) (hn : 0 < n) : StrictMonoOn (fun K : ℝ => (K / ((m : ℝ) ^ m * (n : ℝ) ^ n)) ^ (1 / ((m + n : ℕ) : ℝ))) (Ioi 0) ∧
    ∀ K K' s s' : ℝ, 0 < s → 0 < s' → K = ip m n (m * s) (n * s) → K' = ip m n (m * s') (n * s') → (K < K' ↔ s < s') := by
  have k : 0 < (m : ℝ) ^ m * (n : ℝ) ^ n := kf_poz hm hn
  constructor
  · intro x hx y hy h
    have hx : 0 < x := hx
    exact Real.rpow_lt_rpow (by positivity) (div_lt_div_of_pos_right h k) (by positivity)
  · intro K K' s s' hs hs' h h'
    rw [ip_kf] at h h'
    exact narasca hm hn hs hs' h h'

example := n2_isti_tip 1 2 (by norm_num) (by norm_num)
example := (n2_isti_tip 1 2 (by norm_num) (by norm_num)).2 4 32 1 2 (by norm_num) (by norm_num) (by norm_num [ip]) (by norm_num [ip])

/-- Najpogostejši tipi: AB, AB₂ in A₃B₂.
trditev: UNI-ULFKKT-KEMIJA/topnost#povzetek-tipi
besedilo: »$K_\mathrm{sp} = [\mathrm{A}]^m[\mathrm{B}]^n$; za $\mathrm{AB}$ je $K_\mathrm{sp} = s^2$, za $\mathrm{AB_2}$ $4s^3$, za $\mathrm{A_3B_2}$ $108\,s^5$.« -/
theorem povzetek_tipi (s : ℝ) : (∀ (m n : ℕ) (a b : ℝ), ip m n a b = a ^ m * b ^ n) ∧ ip 1 1 s s = s ^ 2 ∧ ip 1 2 s (2 * s) = 4 * s ^ 3 ∧
    ip 3 2 (3 * s) (2 * s) = 108 * s ^ 5 := by
  refine ⟨fun _ _ _ _ => rfl, ?_, ?_, ?_⟩ <;> unfold ip <;> ring

/-- Izrek, ki ga je treba znati: enakost za vsako sol v čisti vodi in primerjava, ki pri različnih tipih odpove (sol A₂B z manjšim Kₛₚ ima lahko večjo topnost).
trditev: UNI-ULFKKT-KEMIJA/topnost#znam-izrek
besedilo: »izrek $K_\mathrm{sp} = m^m n^n s^{m+n}$ s pogoji in dokazom ter zakaj topnosti soli različnih tipov ne primerjamo po $K_\mathrm{sp}$;« -/
theorem znam_izrek : (∀ (m n : ℕ) (N V a b : ℝ), a = m * N / V → b = n * N / V → ip m n a b = (m : ℝ) ^ m * (n : ℝ) ^ n * (N / V) ^ (m + n)) ∧
    ∃ s s' : ℝ, 0 < s ∧ 0 < s' ∧ ip 2 1 (2 * s) s < ip 1 1 s' s' ∧ s' < s :=
  ⟨fun m n N V a b h1 h2 => n2_izrek m n N V a b _ h1 h2 rfl, 6.5e-5, 1.3e-5, by norm_num, by norm_num, by norm_num [ip], by norm_num⟩

example := znam_izrek.1 1 2 2 2 1 2 (by norm_num) (by norm_num)

/-! ## Smer: raztapljanje in obarjanje -/

/-- pomozno -/
theorem smer {R T Q K G G0 : ℝ} (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) (hK : 0 < K) (hG : G = G0 + R * T * Real.log Q) (h0 : G0 = -R * T * Real.log K) :
    G = R * T * Real.log (Q / K) ∧ (G < 0 ↔ Q < K) ∧ (0 < G ↔ K < Q) ∧ (G = 0 ↔ Q = K) := by
  have rt : 0 < R * T := mul_pos hR hT
  have d : Real.log (Q / K) = Real.log Q - Real.log K := Real.log_div hQ.ne' hK.ne'
  have e : G = R * T * Real.log (Q / K) := by rw [d, hG, h0]; ring
  have a1 : Real.log (Q / K) < 0 ↔ Q < K := by rw [d, sub_neg, Real.log_lt_log_iff hQ hK]
  have a2 : 0 < Real.log (Q / K) ↔ K < Q := by rw [d, sub_pos, Real.log_lt_log_iff hK hQ]
  have a3 : Real.log (Q / K) = 0 ↔ Q = K := by rw [d, sub_eq_zero, Real.log_injOn_pos.eq_iff hQ hK]
  refine ⟨e, ?_, ?_, ?_⟩
  · rw [e, ← a1]; constructor <;> intro k <;> nlinarith
  · rw [e, ← a2, mul_pos_iff_of_pos_left rt]
  · rw [e, ← a3, mul_eq_zero, or_iff_right rt.ne']

/-- Količina oborine x (mol/L), pri kateri Q pade na Kₛₚ, obstaja in je ena sama (splošna sol A_mB_n, na začetku Q > Kₛₚ).
pomozno -/
theorem oborina {m n : ℕ} {a b K : ℝ} (hm : 0 < m) (hn : 0 < n) (ha : 0 < a) (hb : 0 < b) (hK : 0 < K) (h : K < ip m n a b) :
    ∃! x : ℝ, 0 < x ∧ m * x < a ∧ n * x < b ∧ ip m n (a - m * x) (b - n * x) = K := by
  have m0 : (0 : ℝ) < m := by exact_mod_cast hm
  have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  have mono (x y : ℝ) (h1 : x < y) (h2 : m * y ≤ a) (h3 : n * y ≤ b) : ip m n (a - m * y) (b - n * y) < ip m n (a - m * x) (b - n * x) := by
    have p1 : (m : ℝ) * x < m * y := mul_lt_mul_of_pos_left h1 m0
    have p2 : (n : ℝ) * x < n * y := mul_lt_mul_of_pos_left h1 n0
    exact mul_lt_mul'' (pow_lt_pow_left₀ (by linarith) (by linarith) hm.ne') (pow_lt_pow_left₀ (by linarith) (by linarith) hn.ne')
      (pow_nonneg (by linarith) _) (pow_nonneg (by linarith) _)
  set t := min (a / m) (b / n) with ht
  have t0 : 0 < t := lt_min (div_pos ha m0) (div_pos hb n0)
  have t1 : m * t ≤ a := by have := (le_div_iff₀ m0).1 (min_le_left (a / m) (b / n)); rw [← ht] at this; linarith
  have t2 : n * t ≤ b := by have := (le_div_iff₀ n0).1 (min_le_right (a / m) (b / n)); rw [← ht] at this; linarith
  have z : ip m n (a - m * t) (b - n * t) = 0 := by
    rcases min_choice (a / m) (b / n) with c | c
    · have : a - m * t = 0 := by rw [ht, c]; field_simp; ring
      rw [ip, this, zero_pow hm.ne', zero_mul]
    · have : b - n * t = 0 := by rw [ht, c]; field_simp; ring
      rw [ip, this, zero_pow hn.ne', mul_zero]
  have cont : ContinuousOn (fun x : ℝ => ip m n (a - m * x) (b - n * x)) (Icc 0 t) := by unfold ip; fun_prop
  have l1 : ip m n (a - m * t) (b - n * t) ≤ K := by rw [z]; exact hK.le
  have l2 : K ≤ ip m n (a - m * 0) (b - n * 0) := by simpa using h.le
  obtain ⟨x, ⟨x0, xt⟩, hx⟩ := intermediate_value_Icc' t0.le cont (show K ∈ Icc _ _ from ⟨l1, l2⟩)
  have hx : ip m n (a - m * x) (b - n * x) = K := hx
  have x1 : 0 < x := lt_of_le_of_ne x0 fun e => by rw [← e] at hx; simp at hx; linarith
  have x2 : x < t := lt_of_le_of_ne xt fun e => by rw [e, z] at hx; linarith
  have x3 : (m : ℝ) * x < m * t := mul_lt_mul_of_pos_left x2 m0
  have x4 : (n : ℝ) * x < n * t := mul_lt_mul_of_pos_left x2 n0
  refine ⟨x, ⟨x1, by linarith, by linarith, hx⟩, ?_⟩
  rintro y ⟨y0, y1, y2, hy⟩
  rcases lt_trichotomy y x with c | c | c
  · linarith [mono y x c (by linarith) (by linarith)]
  · exact c
  · linarith [mono x y c y1.le y2.le]

/-- Pri Q < Kₛₚ (nenasičena raztopina) je ΔG < 0: teče raztapljanje, ne obarjanje.
trditev: UNI-ULFKKT-KEMIJA/topnost#q-manj
besedilo: »$Q < K_\mathrm{sp}$: raztopina je nenasičena, oborina ne nastane (oziroma se raztaplja),« -/
theorem q_manj (R T Q K G G0 : ℝ) (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) (hK : 0 < K) (hG : G = G0 + R * T * Real.log Q) (h0 : G0 = -R * T * Real.log K) :
    Q < K ↔ G < 0 := (smer hR hT hQ hK hG h0).2.1.symm

example := q_manj 1 1 1 1 0 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp) (by simp)

/-- Q = Kₛₚ natanko v ravnotežju.
trditev: UNI-ULFKKT-KEMIJA/topnost#q-enako
besedilo: »$Q = K_\mathrm{sp}$: nasičena raztopina, ravnotežje,« -/
theorem q_enako (R T Q K G G0 : ℝ) (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) (hK : 0 < K) (hG : G = G0 + R * T * Real.log Q) (h0 : G0 = -R * T * Real.log K) :
    Q = K ↔ G = 0 := (smer hR hT hQ hK hG h0).2.2.2.symm

example := q_enako 1 1 1 1 0 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp) (by simp)

/-- Pri Q > Kₛₚ je ΔG raztapljanja pozitivna (teče obarjanje); natanko ena količina oborine x spravi Q na Kₛₚ.
trditev: UNI-ULFKKT-KEMIJA/topnost#q-vec
besedilo: »$Q > K_\mathrm{sp}$: prenasičena raztopina, nastaja **oborina**, dokler ni $Q = K_\mathrm{sp}$.« -/
theorem q_vec (m n : ℕ) (a b R T K G G0 : ℝ) (hm : 0 < m) (hn : 0 < n) (ha : 0 < a) (hb : 0 < b) (hR : 0 < R) (hT : 0 < T) (hK : 0 < K)
    (hG : G = G0 + R * T * Real.log (ip m n a b)) (h0 : G0 = -R * T * Real.log K) : (K < ip m n a b ↔ 0 < G) ∧
    (K < ip m n a b → ∃! x : ℝ, 0 < x ∧ m * x < a ∧ n * x < b ∧ ip m n (a - m * x) (b - n * x) = K) :=
  ⟨(smer hR hT (by unfold ip; positivity) hK hG h0).2.2.1.symm, oborina hm hn ha hb hK⟩

example := (q_vec 1 2 1 2 1 1 1 _ 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl (by simp)).2 (by norm_num [ip])

/-- Utemeljitev kriterija z Gibbsovo energijo.
trditev: UNI-ULFKKT-KEMIJA/topnost#utemeljitev
besedilo: »Za raztapljanje pri stalnih $T$ in $p$ je $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$ in $\Delta_\mathrm{r}G^\circ = -RT\ln K_\mathrm{sp}$, torej $\Delta_\mathrm{r}G = RT\ln(Q/K_\mathrm{sp})$. Proces poteka sam od sebe v smeri, v kateri je $\Delta G < 0$: pri $Q < K_\mathrm{sp}$ raztapljanje, pri $Q > K_\mathrm{sp}$ obratna reakcija, obarjanje.« -/
theorem utemeljitev (R T Q K G G0 : ℝ) (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) (hK : 0 < K) (hG : G = G0 + R * T * Real.log Q) (h0 : G0 = -R * T * Real.log K) :
    G = R * T * Real.log (Q / K) ∧ (Q < K ↔ G < 0) ∧ (K < Q ↔ -G < 0) := by
  have s := smer hR hT hQ hK hG h0
  exact ⟨s.1, s.2.1.symm, by rw [neg_lt_zero]; exact s.2.2.1.symm⟩

example := utemeljitev 1 1 1 1 0 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp) (by simp)

/-- Povzetek: predznak ΔG in račun Q po mešanju dveh raztopin (koncentraciji se zmanjšata v razmerju prostornin).
trditev: UNI-ULFKKT-KEMIJA/topnost#povzetek-q
besedilo: »$Q > K_\mathrm{sp}$: obarjanje; $Q < K_\mathrm{sp}$: ni oborine; $Q$ po razredčenju zaradi mešanja.« -/
theorem povzetek_q (R T K G G0 cA cB VA VB : ℝ) (m n : ℕ) (hR : 0 < R) (hT : 0 < T) (hK : 0 < K) (h1 : 0 < cA) (h2 : 0 < cB) (h3 : 0 < VA) (h4 : 0 < VB)
    (hG : G = G0 + R * T * Real.log (ip m n (cA * VA / (VA + VB)) (cB * VB / (VA + VB)))) (h0 : G0 = -R * T * Real.log K) :
    (K < ip m n (cA * VA / (VA + VB)) (cB * VB / (VA + VB)) ↔ 0 < G) ∧ (ip m n (cA * VA / (VA + VB)) (cB * VB / (VA + VB)) < K ↔ G < 0) ∧
    cA * VA / (VA + VB) < cA ∧ cB * VB / (VA + VB) < cB := by
  have s := smer hR hT (by unfold ip; positivity) hK hG h0
  refine ⟨s.2.2.1.symm, s.2.1.symm, ?_, ?_⟩ <;> rw [div_lt_iff₀ (by positivity)] <;> nlinarith

example := povzetek_q 1 1 1 _ 0 1 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl (by simp)

/-- Kriterij z ΔG = RT ln(Q/Kₛₚ).
trditev: UNI-ULFKKT-KEMIJA/topnost#znam-kriterij
besedilo: »kriterij obarjanja $Q$ proti $K_\mathrm{sp}$ in njegovo utemeljitev z $\Delta_\mathrm{r}G = RT\ln(Q/K_\mathrm{sp})$;« -/
theorem znam_kriterij (R T Q K : ℝ) (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) (hK : 0 < K) : R * T * Real.log Q + -R * T * Real.log K = R * T * Real.log (Q / K) ∧
    (R * T * Real.log (Q / K) < 0 ↔ Q < K) ∧ (0 < R * T * Real.log (Q / K) ↔ K < Q) ∧ (R * T * Real.log (Q / K) = 0 ↔ Q = K) := by
  have s := smer hR hT hQ hK (add_comm _ _) (rfl : -R * T * Real.log K = _)
  rw [← s.1]; exact ⟨rfl, s.2⟩

example := znam_kriterij 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Hitrost raztapljanja s površine je stalna (k₁), hitrost obarjanja sorazmerna s Q (k₂Q), v ravnotežju pri Q = Kₛₚ sta enaki. Potem je pri Q < Kₛₚ hitrejše odhajanje, pri Q > Kₛₚ vračanje.
trditev: UNI-ULFKKT-KEMIJA/topnost#hitrosti
besedilo: »Pri $Q < K_\mathrm{sp}$ je »odhajanje« hitrejše in kristal se manjša. Pri $Q > K_\mathrm{sp}$ je »vračanje« hitrejše in kristal raste (nastaja oborina).« -/
theorem hitrosti (k₁ k₂ Q K : ℝ) (h2 : 0 < k₂) (h : k₁ = k₂ * K) : (Q < K ↔ k₂ * Q < k₁) ∧ (K < Q ↔ k₁ < k₂ * Q) := by
  subst h; exact ⟨(mul_lt_mul_iff_right₀ h2).symm, (mul_lt_mul_iff_right₀ h2).symm⟩

example := hitrosti 6 2 1 3 (by norm_num) (by norm_num)

/-- Raztapljanje (ΔG < 0) teče le pri Q < Kₛₚ; pri Q > Kₛₚ ne.
trditev: UNI-ULFKKT-KEMIJA/topnost#kviz-raztapljanje
besedilo: »Raztapljanje poteka pri $Q < K_\mathrm{sp}$« -/
theorem kviz_raztapljanje (R T Q K : ℝ) (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) (hK : 0 < K) : (R * T * Real.log (Q / K) < 0 ↔ Q < K) ∧
    (K < Q → ¬ R * T * Real.log (Q / K) < 0) := by
  have s := (znam_kriterij R T Q K hR hT hQ hK).2.1
  exact ⟨s, fun h => fun g => absurd (s.1 g) (not_lt.2 h.le)⟩

example := (kviz_raztapljanje 1 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-- Ravnotežje (ΔG = 0) je le pri Q = Kₛₚ; pri večjem Q je ΔG > 0.
trditev: UNI-ULFKKT-KEMIJA/topnost#kviz-nasicena
besedilo: »Nasičena je pri $Q = K_\mathrm{sp}$; pri večjem $Q$ je prenasičena in ravnotežje se šele vzpostavlja.« -/
theorem kviz_nasicena (R T Q K : ℝ) (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) (hK : 0 < K) : (R * T * Real.log (Q / K) = 0 ↔ Q = K) ∧ (K < Q ↔ 0 < R * T * Real.log (Q / K)) :=
  ⟨(znam_kriterij R T Q K hR hT hQ hK).2.2.2, (znam_kriterij R T Q K hR hT hQ hK).2.2.1.symm⟩

example := kviz_nasicena 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pri Q > Kₛₚ je količina oborine, po kateri je Q = Kₛₚ, natanko ena; pri manjši količini je Q še večji od Kₛₚ (obarjanje se nadaljuje).
trditev: UNI-ULFKKT-KEMIJA/topnost#kviz-prenasicena
besedilo: »Pri $Q > K_\mathrm{sp}$ je raztopina prenasičena; ioni se izločajo kot oborina, dokler ni $Q = K_\mathrm{sp}$.« -/
theorem kviz_prenasicena (m n : ℕ) (a b K : ℝ) (hm : 0 < m) (hn : 0 < n) (ha : 0 < a) (hb : 0 < b) (hK : 0 < K) (h : K < ip m n a b) :
    ∃ x : ℝ, 0 < x ∧ m * x < a ∧ n * x < b ∧ ip m n (a - m * x) (b - n * x) = K ∧ ∀ y : ℝ, 0 ≤ y → y < x → K < ip m n (a - m * y) (b - n * y) := by
  obtain ⟨x, ⟨x0, x1, x2, e⟩, -⟩ := oborina hm hn ha hb hK h
  refine ⟨x, x0, x1, x2, e, fun y _ hy => ?_⟩
  have m0 : (0 : ℝ) < m := by exact_mod_cast hm
  have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  have p1 : (m : ℝ) * y < m * x := mul_lt_mul_of_pos_left hy m0
  have p2 : (n : ℝ) * y < n * x := mul_lt_mul_of_pos_left hy n0
  rw [← e]
  exact mul_lt_mul'' (pow_lt_pow_left₀ (by linarith) (by linarith) hm.ne') (pow_lt_pow_left₀ (by linarith) (by linarith) hn.ne')
    (pow_nonneg (by linarith) _) (pow_nonneg (by linarith) _)

example := kviz_prenasicena 1 2 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [ip])

/-! ## Skupni ion, selektivno obarjanje, solni učinek, pH -/

/-- Sol AB_n v raztopini, ki že vsebuje c mol/L aniona B: s = Kₛₚ/(c + ns)ⁿ, to je Kₛₚ/cⁿ krat (c/(c + ns))ⁿ (pri ns ≪ c skoraj 1), zato s < Kₛₚ/cⁿ; topnost je manjša kot
v čisti vodi (s₀).
trditev: UNI-ULFKKT-KEMIJA/topnost#skupni-ion
besedilo: »naj bo sol $\mathrm{AB}_n$ v raztopini z anionom $\mathrm{B}$ koncentracije $c$, ki ga sol ne spremeni opazno ($ns \ll c$). Potem je $K_\mathrm{sp} = s\,(c + ns)^n \approx s\,c^n$, torej $s \approx K_\mathrm{sp}/c^n$« -/
theorem skupni_ion (n : ℕ) (K c s s₀ : ℝ) (hn : 0 < n) (hc : 0 < c) (hs : 0 < s) (hs₀ : 0 < s₀) (h : K = ip 1 n s (c + n * s)) (h₀ : K = ip 1 n s₀ (n * s₀)) :
    K = s * (c + n * s) ^ n ∧ s = K / c ^ n * (c / (c + n * s)) ^ n ∧ s < K / c ^ n ∧ s < s₀ := by
  simp only [ip, pow_one] at h h₀
  have n0 : (0 : ℝ) < n := by exact_mod_cast hn
  have p : 0 < (n : ℝ) * s := by positivity
  have q : c ^ n < (c + n * s) ^ n := pow_lt_pow_left₀ (by linarith) hc.le hn.ne'
  refine ⟨h, by rw [h, div_pow]; field_simp, ?_, ?_⟩
  · rw [lt_div_iff₀ (by positivity), h]; exact mul_lt_mul_of_pos_left q hs
  · by_contra g
    have g := not_lt.1 g
    have : s₀ * (n * s₀) ^ n < s * (c + n * s) ^ n :=
      mul_lt_mul' g (pow_lt_pow_left₀ (by nlinarith) (by positivity) hn.ne') (by positivity) hs
    linarith

example := skupni_ion 1 6 1 2 (√6) (by norm_num) (by norm_num) (by norm_num) (by positivity) (by norm_num [ip]) (by simp [ip])

/-- Za ion s koncentracijo A in soljo A·Bⁿ je Q > Kₛₚ natanko pri koncentraciji reagenta nad mejo r, pri kateri je Q = Kₛₚ. Sol z manjšo mejo se obarja prva: pri vsaki koncentraciji
reagenta med obema mejama (vključno z drugo) se obarja le ona.
trditev: UNI-ULFKKT-KEMIJA/topnost#selektivno
besedilo: »Za vsak ion izračunamo koncentracijo reagenta, pri kateri je $Q = K_\mathrm{sp}$; najmanjša pove, kateri ion se obarja prvi.« -/
theorem selektivno (n₁ n₂ : ℕ) (A₁ A₂ K₁ K₂ r₁ r₂ : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (a1 : 0 < A₁) (a2 : 0 < A₂) (p1 : 0 < r₁) (p2 : 0 < r₂)
    (e1 : ip 1 n₁ A₁ r₁ = K₁) (e2 : ip 1 n₂ A₂ r₂ = K₂) : (∀ r : ℝ, 0 < r → (K₁ < ip 1 n₁ A₁ r ↔ r₁ < r) ∧ (K₂ < ip 1 n₂ A₂ r ↔ r₂ < r)) ∧
    (r₁ < r₂ → ∀ r : ℝ, r₁ < r → r ≤ r₂ → K₁ < ip 1 n₁ A₁ r ∧ ¬ K₂ < ip 1 n₂ A₂ r) := by
  have k (n : ℕ) (A K r₀ r : ℝ) (hn : 0 < n) (hA : 0 < A) (hr : 0 < r₀) (e : ip 1 n A r₀ = K) (h : 0 < r) : K < ip 1 n A r ↔ r₀ < r := by
    rw [← e, ip, ip, mul_lt_mul_iff_right₀ (by positivity), pow_lt_pow_iff_left₀ hr.le h.le hn.ne']
  refine ⟨fun r hr => ⟨k _ _ _ _ _ h1 a1 p1 e1 hr, k _ _ _ _ _ h2 a2 p2 e2 hr⟩, fun h r q1 q2 => ?_⟩
  have hr : 0 < r := by linarith
  exact ⟨(k _ _ _ _ _ h1 a1 p1 e1 hr).2 q1, fun g => absurd ((k _ _ _ _ _ h2 a2 p2 e2 hr).1 g) (not_lt.2 q2)⟩

example := (selektivno 1 2 1 1 1 9 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [ip]) (by norm_num [ip])).2 (by norm_num) 2 (by norm_num) (by norm_num)

/-- Aktivnostna koeficienta med 0 in 1: da je zmnožek aktivnosti enak Kₛₚ, mora biti zmnožek koncentracij in topnost s večja kot pri koeficientih 1 (s₀).
trditev: UNI-ULFKKT-KEMIJA/topnost#aktivnosti
besedilo: »V raztopinah z veliko ioni (večja ionska moč $I = \tfrac12\sum c_i z_i^2$) so aktivnostni koeficienti $\gamma_i < 1$, zato morajo biti koncentracije večje, da je produkt aktivnosti enak $K_\mathrm{sp}$« -/
theorem aktivnosti (m n : ℕ) (γA γB K s s₀ : ℝ) (hm : 0 < m) (hn : 0 < n) (g1 : 0 < γA) (g2 : γA < 1) (g3 : 0 < γB) (g4 : γB < 1) (hs : 0 < s) (hs₀ : 0 < s₀)
    (h : K = ip m n (γA * (m * s)) (γB * (n * s))) (h₀ : K = ip m n (m * s₀) (n * s₀)) : K < ip m n (m * s) (n * s) ∧ s₀ < s := by
  have a : K < ip m n (m * s) (n * s) := by
    rw [h]; unfold ip
    have p1 : 0 < (m : ℝ) * s := by positivity
    have p2 : 0 < (n : ℝ) * s := by positivity
    exact mul_lt_mul'' (pow_lt_pow_left₀ (by nlinarith) (by positivity) hm.ne') (pow_lt_pow_left₀ (by nlinarith) (by positivity) hn.ne') (by positivity) (by positivity)
  exact ⟨a, (narasca hm hn hs₀ hs (h₀.trans (ip_kf m n s₀)) (ip_kf m n s)).1 a⟩

example := aktivnosti 1 1 (1 / 2) (1 / 2) 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [ip]) (by norm_num [ip])

/-- Sol MA šibke kisline HA: raztopljeni anion je deloma A⁻, deloma HA (skupaj s); iz Kₛₚ = [M][A⁻] in Kₐ = [H⁺][A⁻]/[HA] sledi topnost.
trditev: UNI-ULFKKT-KEMIJA/topnost#topnost-ph
besedilo: »$$s = \sqrt{K_\mathrm{sp}\left(1 + \frac{[\mathrm{H^+}]}{K_\mathrm{a}}\right)},$$« -/
theorem topnost_ph (K Ka h M a ha s : ℝ) (hs : 0 < s) (hh : 0 < h) (hKa : 0 < Ka) (h2 : 0 < ha) (e1 : M = s) (e2 : a + ha = s) (e3 : K = M * a) (e4 : Ka = h * a / ha) :
    s = √(K * (1 + h / Ka)) := by
  have b : ha = h * a / Ka := by rw [eq_div_iff h2.ne'] at e4; rw [eq_div_iff hKa.ne']; linarith
  have c : K * (1 + h / Ka) = s ^ 2 := by
    rw [e3, e1, ← e2, b]; field_simp
  rw [c, Real.sqrt_sq hs.le]

example := topnost_ph 2 1 1 2 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl (by norm_num) (by norm_num) (by norm_num)

/-! ## Gravimetrični faktor -/

/-- Formulska enota tehtalne oblike ima p, iskane snovi r atomov ključnega elementa; atomi se ohranijo (r·n₁ = p·n₂), a in b uravnata njihovo število (a·r = b·p).
Potem je m₁ = m₂·aM₁/(bM₂).
trditev: UNI-ULFKKT-KEMIJA/topnost#gravimetricni
besedilo: »$$m(\text{iskane snovi}) = m(\text{tehtalne oblike}) \cdot \frac{a\,M(\text{iskane snovi})}{b\,M(\text{tehtalne oblike})},$$« -/
theorem gravimetricni (p r a b n₁ n₂ M₁ M₂ m₁ m₂ : ℝ) (hr : 0 < r) (hb : 0 < b) (hM₂ : 0 < M₂) (e : r * n₁ = p * n₂) (ab : a * r = b * p) (h1 : m₁ = n₁ * M₁)
    (h2 : m₂ = n₂ * M₂) : m₁ = m₂ * (a * M₁ / (b * M₂)) := by
  have k : n₁ = n₂ * a / b := by
    rw [eq_div_iff hb.ne']; exact mul_left_cancel₀ hr.ne' (by linear_combination b * e - n₂ * ab)
  rw [h1, h2, k]; field_simp

example := gravimetricni 2 1 2 1 2 1 56 160 112 160 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Tuja si naravna a in b, ki uravnata po en atom S v SO₄²⁻ in v BaSO₄, sta natanko a = b = 1.
trditev: UNI-ULFKKT-KEMIJA/topnost#faktor-sulfat
besedilo: »kjer sta $a$ in $b$ števili, ki uravnata število atomov ključnega elementa (pri sulfatu kot $\mathrm{BaSO_4}$ je $a = b = 1$).« -/
theorem faktor_sulfat (a b : ℕ) (h : Nat.Coprime a b) : a * 1 = b * 1 ↔ a = 1 ∧ b = 1 := by
  constructor
  · intro e
    have : a = b := by omega
    subst this
    exact ⟨(Nat.coprime_self a).1 h, (Nat.coprime_self a).1 h⟩
  · rintro ⟨rfl, rfl⟩; rfl

example := faktor_sulfat 1 1 (by norm_num)

/-- Fe₂O₃ ima v formulski enoti dva atoma Fe, zato iz n mol oksida dobimo 2n mol železa.
trditev: UNI-ULFKKT-KEMIJA/topnost#faktor-fe
besedilo: »$\mathrm{Fe_2O_3}$ vsebuje dva atoma Fe: $m(\mathrm{Fe}) = m(\mathrm{Fe_2O_3}) \cdot 2M(\mathrm{Fe})/M(\mathrm{Fe_2O_3})$« -/
theorem faktor_fe (n nFe MFe Mox mFe mox : ℝ) (hM : 0 < Mox) (e : nFe = 2 * n) (h1 : mFe = nFe * MFe) (h2 : mox = n * Mox) : mFe = mox * 2 * MFe / Mox := by
  rw [h1, h2, e]; field_simp

example := faktor_fe 1 2 56 160 112 160 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Masa iskane snovi kot masa oborine krat faktor, ki ni odvisen od mase vzorca (en ključni atom na formulsko enoto v obeh oblikah).
trditev: UNI-ULFKKT-KEMIJA/topnost#povzetek-gravimetrija
besedilo: »$m(\text{snovi}) = m(\text{oborine}) \cdot$ gravimetrični faktor« -/
theorem povzetek_gravimetrija (M₁ M₂ : ℝ) (hM₂ : 0 < M₂) : ∃ f : ℝ, ∀ n₁ n₂ m₁ m₂ : ℝ, n₁ = n₂ → m₁ = n₁ * M₁ → m₂ = n₂ * M₂ → m₁ = m₂ * f :=
  ⟨M₁ / M₂, fun n₁ n₂ m₁ m₂ e h1 h2 => by rw [h1, h2, e]; field_simp⟩

example := povzetek_gravimetrija 96.06 233.39 (by norm_num)

/-! ## Primer 1: AgCl -/

/-- Meji za koren.
pomozno -/
theorem k18 : 1.341e-5 < √(1.8e-10) ∧ √(1.8e-10) < 1.342e-5 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Meji za koren.
pomozno -/
theorem k11 : 1.048e-5 < √(1.1e-10) ∧ √(1.1e-10) < 1.049e-5 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ab_iff {K s : ℝ} (hs : 0 < s) : K = ip 1 1 s s ↔ s = √K := by
  rw [ip, pow_one, eq_comm (a := s), Real.sqrt_eq_iff_mul_self_eq_of_pos hs, eq_comm]

/-- Obrazci za sol AB: iz [Ag⁺] = [Cl⁻] = s; masna topnost iz mase s mol soli na liter.
trditev: UNI-ULFKKT-KEMIJA/topnost#p1-obrazci
besedilo: »$K_\mathrm{sp} = [\mathrm{Ag^+}][\mathrm{Cl^-}] = s^2$, $\quad s = \sqrt{K_\mathrm{sp}}$, $\quad \gamma = s\,M$« -/
theorem p1_obrazci (K s N V M γ : ℝ) (hs : 0 < s) (h : K = ip 1 1 s s) (e : s = N / V) (hγ : γ = N * M / V) : K = s ^ 2 ∧ s = √K ∧ γ = s * M :=
  ⟨by rw [h, ip]; ring, (ab_iff hs).1 h, by rw [hγ, e]; ring⟩

example := p1_obrazci 4 2 2 1 3 6 (by norm_num) (by norm_num [ip]) (by norm_num) (by norm_num)

/-- Ohranitev Ag in Cl: s mol/L raztopljenega AgCl da enaki koncentraciji ionov s.
trditev: UNI-ULFKKT-KEMIJA/topnost#p1-iona
besedilo: »Raztopi se $s$ mol AgCl na liter, torej $[\mathrm{Ag^+}] = [\mathrm{Cl^-}] = s$.« -/
theorem p1_iona (N V s a b : ℝ) (e : s = N / V) (ha : a = 1 * N / V) (hb : b = 1 * N / V) : a = s ∧ b = s := by rw [ha, hb, e, one_mul]; exact ⟨rfl, rfl⟩

example := p1_iona 1 2 (1 / 2) (1 / 2) (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem agcl_meje {s : ℝ} (hs : 0 < s) (h : 1.8e-10 = ip 1 1 s s) : 1.341e-5 < s ∧ s < 1.342e-5 := by rw [(ab_iff hs).1 h]; exact k18

/-- Množinska topnost AgCl v čisti vodi.
trditev: UNI-ULFKKT-KEMIJA/topnost#p1-topnost
besedilo: »Ker je $K_\mathrm{sp} = s \cdot s$: $s^2 = 1{,}8 \cdot 10^{-10}$, $s = \sqrt{1{,}8 \cdot 10^{-10}} = 1{,}34 \cdot 10^{-5}\,\mathrm{mol/L}$.« -/
theorem p1_topnost (s : ℝ) (hs : 0 < s) (h : 1.8e-10 = ip 1 1 s s) : s ^ 2 = 1.8e-10 ∧ s = √1.8e-10 ∧ |s - 1.34e-5| < 0.005e-5 := by
  have m := agcl_meje hs h
  exact ⟨by rw [h, ip]; ring, (ab_iff hs).1 h, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

/-- pomozno -/
theorem ab_ob {K : ℝ} (hK : 0 < K) : K = ip 1 1 (√K) (√K) := (ab_iff (Real.sqrt_pos.2 hK)).2 rfl

example := p1_topnost (√1.8e-10) (by positivity) (ab_ob (by norm_num))

/-- Masna topnost z zaokroženo in z nezaokroženo topnostjo.
trditev: UNI-ULFKKT-KEMIJA/topnost#p1-masna
besedilo: »Masna topnost (vsak mol tehta $M$ gramov): $\gamma = 1{,}34 \cdot 10^{-5}\,\mathrm{mol/L} \cdot 143{,}32\,\mathrm{g/mol} = 1{,}92 \cdot 10^{-3}\,\mathrm{g/L}$.« -/
theorem p1_masna (s : ℝ) (hs : 0 < s) (h : 1.8e-10 = ip 1 1 s s) : |(1.34e-5 * 143.32 : ℝ) - 1.92e-3| < 0.005e-3 ∧ |s * 143.32 - 1.92e-3| < 0.005e-3 := by
  have m := agcl_meje hs h
  refine ⟨by norm_num [abs_lt], ?_⟩; rw [abs_lt]; constructor <;> linarith [m.1, m.2]

example := p1_masna (√1.8e-10) (by positivity) (ab_ob (by norm_num))

/-! ## Primer 2: CaF₂ -/

/-- pomozno -/
theorem ab2_iff {K s : ℝ} (hK : 0 < K) (hs : 0 < s) : K = ip 1 2 s (2 * s) ↔ s = (K / 4) ^ (1 / 3 : ℝ) := by
  rw [← (kub (show 0 < K / 4 by positivity)).2 hs, ip, eq_div_iff (by norm_num)]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem ab2_ob {K : ℝ} (hK : 0 < K) : 0 < (K / 4) ^ (1 / 3 : ℝ) ∧ K = ip 1 2 ((K / 4) ^ (1 / 3 : ℝ)) (2 * (K / 4) ^ (1 / 3 : ℝ)) :=
  ⟨by positivity, (ab2_iff hK (by positivity)).2 rfl⟩

/-- Izrazi za Kₛₚ v vodi in ob skupnem ionu; pri skupnem ionu je s·0,010² premajhen le za faktor (1 + 200s)².
trditev: UNI-ULFKKT-KEMIJA/topnost#p2-izrazi
besedilo: »$K_\mathrm{sp} = [\mathrm{Ca^{2+}}][\mathrm{F^-}]^2$; v vodi $K_\mathrm{sp} = s(2s)^2 = 4s^3$; s skupnim ionom $K_\mathrm{sp} = s\,(0{,}010 + 2s)^2 \approx s \cdot 0{,}010^2$« -/
theorem p2_izrazi (s : ℝ) (hs : 0 < s) : (∀ a b : ℝ, ip 1 2 a b = a * b ^ 2) ∧ ip 1 2 s (2 * s) = s * (2 * s) ^ 2 ∧ s * (2 * s) ^ 2 = 4 * s ^ 3 ∧
    ip 1 2 s (0.010 + 2 * s) = s * (0.010 + 2 * s) ^ 2 ∧ s * (0.010 + 2 * s) ^ 2 = s * 0.010 ^ 2 * (1 + 200 * s) ^ 2 ∧ s * 0.010 ^ 2 < s * (0.010 + 2 * s) ^ 2 := by
  refine ⟨fun a b => by rw [ip, pow_one], by rw [ip, pow_one], by ring, by rw [ip, pow_one], by norm_num; ring, ?_⟩
  exact mul_lt_mul_of_pos_left (pow_lt_pow_left₀ (by linarith) (by norm_num) two_ne_zero) hs

example := p2_izrazi 1 (by norm_num)

/-- Vsaka formulska enota da dva fluoridna iona, zato 4s₁³ = 3,9·10⁻¹¹.
trditev: UNI-ULFKKT-KEMIJA/topnost#p2-voda
besedilo: »V vodi: $[\mathrm{Ca^{2+}}] = s_1$, $[\mathrm{F^-}] = 2s_1$ (vsaka formulska enota da dva fluoridna iona), $4s_1^3 = 3{,}9 \cdot 10^{-11}$.« -/
theorem p2_voda (N V s a b : ℝ) (e : s = N / V) (ha : a = 1 * N / V) (hb : b = 2 * N / V) (h : 3.9e-11 = ip 1 2 a b) : a = s ∧ b = 2 * s ∧ 4 * s ^ 3 = 3.9e-11 := by
  have h1 : a = s := by rw [ha, e]; ring
  have h2 : b = 2 * s := by rw [hb, e]; ring
  exact ⟨h1, h2, by rw [h, h1, h2, ip]; ring⟩

example := p2_voda ((3.9e-11 / 4 : ℝ) ^ (1 / 3 : ℝ)) 1 ((3.9e-11 / 4 : ℝ) ^ (1 / 3 : ℝ)) ((3.9e-11 / 4 : ℝ) ^ (1 / 3 : ℝ)) (2 * (3.9e-11 / 4 : ℝ) ^ (1 / 3 : ℝ)) (by ring) (by ring) (by ring) ((ab2_ob (by norm_num)).2)

/-- pomozno -/
theorem caf2_meje {s : ℝ} (hs : 0 < s) (h : 3.9e-11 = ip 1 2 s (2 * s)) : 2.136e-4 < s ∧ s < 2.137e-4 := by
  have e : s ^ 3 = 9.75e-12 := by simp only [ip] at h; norm_num at h ⊢; linarith
  exact pot_vmes 3 hs (by norm_num) (by rw [e]; norm_num) (by rw [e]; norm_num)

/-- Topnost CaF₂ v čisti vodi.
trditev: UNI-ULFKKT-KEMIJA/topnost#p2-topnost
besedilo: »$s_1 = \sqrt[3]{3{,}9 \cdot 10^{-11}/4} = \sqrt[3]{9{,}75 \cdot 10^{-12}} = 2{,}14 \cdot 10^{-4}\,\mathrm{mol/L}$.« -/
theorem p2_topnost (s : ℝ) (hs : 0 < s) (h : 3.9e-11 = ip 1 2 s (2 * s)) : s = (3.9e-11 / 4) ^ (1 / 3 : ℝ) ∧ (3.9e-11 / 4 : ℝ) = 9.75e-12 ∧ |s - 2.14e-4| < 0.005e-4 := by
  have m := caf2_meje hs h
  exact ⟨(ab2_iff (by norm_num) hs).1 h, by norm_num, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := p2_topnost _ ((ab2_ob (K := 3.9e-11) (by norm_num)).1) ((ab2_ob (by norm_num)).2)

/-- pomozno -/
theorem naf_meje {s : ℝ} (hs : 0 < s) (h : 3.9e-11 = ip 1 2 s (0.010 + 2 * s)) : 3.899e-7 < s ∧ s < 3.9e-7 := by
  have e : s * (0.010 + 2 * s) ^ 2 = 3.9e-11 := by rw [h, ip, pow_one]
  have b : s < 3.9e-7 := by
    have := (p2_izrazi s hs).2.2.2.2.2
    norm_num at this e ⊢; linarith
  refine ⟨?_, b⟩
  by_contra g
  have g := not_lt.1 g
  have : s * (0.010 + 2 * s) ^ 2 ≤ 3.899e-7 * (0.010 + 2 * 3.9e-7) ^ 2 :=
    mul_le_mul g (pow_le_pow_left₀ (by linarith) (by linarith) 2) (by positivity) (by norm_num)
  norm_num at this e; linarith

/-- Taka topnost obstaja (izrek o vmesni vrednosti).
pomozno -/
theorem naf_ob : ∃ s : ℝ, 0 < s ∧ 3.9e-11 = ip 1 2 s (0.010 + 2 * s) := by
  have c : ContinuousOn (fun s : ℝ => ip 1 2 s (0.010 + 2 * s)) (Icc 0 1) := by unfold ip; fun_prop
  obtain ⟨s, ⟨s0, -⟩, e⟩ := intermediate_value_Icc zero_le_one c (show (3.9e-11 : ℝ) ∈ _ from ⟨by norm_num [ip], by norm_num [ip]⟩)
  have e : ip 1 2 s (0.010 + 2 * s) = 3.9e-11 := e
  exact ⟨s, lt_of_le_of_ne s0 fun g => by rw [← g] at e; norm_num [ip] at e, e.symm⟩

/-- V raztopini NaF je fluorida skupaj 0,010 + 2s₂; delež iz soli je pod 0,01 %, zato na dve mesti 0,010.
trditev: UNI-ULFKKT-KEMIJA/topnost#p2-naf
besedilo: »V raztopini NaF: $[\mathrm{Ca^{2+}}] = s_2$, $[\mathrm{F^-}] = 0{,}010 + 2s_2 \approx 0{,}010\,\mathrm{mol/L}$ (ker bo $s_2$ zelo majhna).« -/
theorem p2_naf (s ca f : ℝ) (hs : 0 < s) (e1 : ca = s) (e2 : f = 0.010 + 2 * s) (h : 3.9e-11 = ip 1 2 ca f) : ca = s ∧ f = 0.010 + 2 * s ∧ |f - 0.010| < 0.0001 * 0.010 := by
  subst e1 e2
  have m := naf_meje hs h
  exact ⟨rfl, rfl, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := p2_naf _ _ _ (naf_ob.choose_spec.1) rfl rfl (naf_ob.choose_spec.2)

/-- Približek 3,9·10⁻⁷ se ujema s pravo vrednostjo s₂ (rešitvijo enačbe s 0,010 + 2s) na zapisani mesti.
trditev: UNI-ULFKKT-KEMIJA/topnost#p2-s2
besedilo: »$s_2 = \dfrac{3{,}9 \cdot 10^{-11}}{(0{,}010)^2} = 3{,}9 \cdot 10^{-7}\,\mathrm{mol/L}$.« -/
theorem p2_s2 (s : ℝ) (hs : 0 < s) (h : 3.9e-11 = ip 1 2 s (0.010 + 2 * s)) : (3.9e-11 / 0.010 ^ 2 : ℝ) = 3.9e-7 ∧ |s - 3.9e-7| < 0.05e-7 := by
  have m := naf_meje hs h
  exact ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := p2_s2 _ (naf_ob.choose_spec.1) (naf_ob.choose_spec.2)

/-- 2s₂ je manj kot desettisočina od 0,010.
trditev: UNI-ULFKKT-KEMIJA/topnost#p2-preizkus
besedilo: »Preizkus približka: $2s_2 = 7{,}8 \cdot 10^{-7} \ll 0{,}010$, približek velja.« -/
theorem p2_preizkus : (2 * 3.9e-7 : ℝ) = 7.8e-7 ∧ (7.8e-7 : ℝ) < 0.0001 * 0.010 := by norm_num

/-- Razmerje topnosti v vodi in v NaF je na dve mesti 550 (z zaokroženima in z nezaokroženima vrednostma).
trditev: UNI-ULFKKT-KEMIJA/topnost#p2-razmerje
besedilo: »Razmerje: $s_1/s_2 = 2{,}14 \cdot 10^{-4}/3{,}9 \cdot 10^{-7} \approx 550$.« -/
theorem p2_razmerje (s₁ s₂ : ℝ) (h1 : 0 < s₁) (h2 : 0 < s₂) (e1 : 3.9e-11 = ip 1 2 s₁ (2 * s₁)) (e2 : 3.9e-11 = ip 1 2 s₂ (0.010 + 2 * s₂)) :
    |(2.14e-4 / 3.9e-7 : ℝ) - 550| < 5 ∧ |s₁ / s₂ - 550| < 5 := by
  have m := caf2_meje h1 e1
  have k := naf_meje h2 e2
  refine ⟨by norm_num [abs_lt], ?_⟩
  have a : 545 < s₁ / s₂ := by rw [lt_div_iff₀ h2]; linarith [m.1, k.2]
  have b : s₁ / s₂ < 555 := by rw [div_lt_iff₀ h2]; linarith [m.2, k.1]
  rw [abs_lt]; constructor <;> linarith

example := p2_razmerje _ _ ((ab2_ob (K := 3.9e-11) (by norm_num)).1) (naf_ob.choose_spec.1) ((ab2_ob (by norm_num)).2) (naf_ob.choose_spec.2)

/-- Prav je 4s³; izraza 2s² in s³ sta za vsako topnost med 0 in 0,5 mol/L napačna.
trditev: UNI-ULFKKT-KEMIJA/topnost#napaka-koeficienti
besedilo: »**Pozabljeni koeficienti v $K_\mathrm{sp}$.** Za $\mathrm{CaF_2}$ je $K_\mathrm{sp} = s \cdot (2s)^2 = 4s^3$, ne $s \cdot 2s = 2s^2$ in ne $s^3$.« -/
theorem napaka_koeficienti (s : ℝ) (hs : 0 < s) (h1 : s < 1 / 2) : ip 1 2 s (2 * s) = s * (2 * s) ^ 2 ∧ s * (2 * s) ^ 2 = 4 * s ^ 3 ∧ s * (2 * s) = 2 * s ^ 2 ∧
    ip 1 2 s (2 * s) ≠ 2 * s ^ 2 ∧ ip 1 2 s (2 * s) ≠ s ^ 3 := by
  have k : ip 1 2 s (2 * s) = s * (2 * s) ^ 2 := by rw [ip, pow_one]
  refine ⟨k, by ring, by ring, ?_, ?_⟩ <;> rw [k] <;> intro e
  · have : 2 * s ^ 2 * (1 - 2 * s) = 0 := by linarith
    have p : 0 < 2 * s ^ 2 * (1 - 2 * s) := mul_pos (by positivity) (by linarith)
    linarith
  · have p : 0 < s ^ 3 := by positivity
    nlinarith

example := napaka_koeficienti 0.0002 (by norm_num) (by norm_num)

/-- Eksponent 3 je pravi, koeficient 1 pa ne: (2s)² = 4s², zato Kₛₚ = 4s³ in s³ ≠ Kₛₚ.
trditev: UNI-ULFKKT-KEMIJA/topnost#kviz-koeficient
besedilo: »$(2s)^2 = 4s^2$, zato je $K_\mathrm{sp} = 4s^3$, ne $s^3$« -/
theorem kviz_koeficient (s : ℝ) (hs : 0 < s) : (2 * s) ^ 2 = 4 * s ^ 2 ∧ ip 1 2 s (2 * s) = 4 * s ^ 3 ∧ ip 1 2 s (2 * s) ≠ s ^ 3 := by
  have p : 0 < s ^ 3 := by positivity
  have k : ip 1 2 s (2 * s) = 4 * s ^ 3 := by rw [ip]; ring
  exact ⟨by ring, k, by rw [k]; intro e; linarith⟩

example := kviz_koeficient 1 (by norm_num)

/-- Prava topnost CaF₂ ≈ 2,1·10⁻⁴.
trditev: UNI-ULFKKT-KEMIJA/topnost#kviz-caf2
besedilo: »Za sol $\mathrm{AB_2}$ je $K_\mathrm{sp} = s(2s)^2 = 4s^3$, zato $s = \sqrt[3]{3{,}9 \cdot 10^{-11}/4} = 2{,}1 \cdot 10^{-4}\,\mathrm{mol/L}$, kot v Primeru 2.« -/
theorem kviz_caf2 (s : ℝ) (hs : 0 < s) (h : 3.9e-11 = ip 1 2 s (2 * s)) : (3.9e-11 : ℝ) = s * (2 * s) ^ 2 ∧ s * (2 * s) ^ 2 = 4 * s ^ 3 ∧ s = (3.9e-11 / 4) ^ (1 / 3 : ℝ) ∧
    |s - 2.1e-4| < 0.05e-4 := by
  have m := caf2_meje hs h
  exact ⟨by rw [h, ip, pow_one], by ring, (ab2_iff (by norm_num) hs).1 h, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := kviz_caf2 _ ((ab2_ob (K := 3.9e-11) (by norm_num)).1) ((ab2_ob (by norm_num)).2)

/-- Sol AB: v izrazu sta dve enaki koncentraciji s.
trditev: UNI-ULFKKT-KEMIJA/topnost#kviz-dve
besedilo: »To je kar topnost $s$; za sol AB sta v izrazu dve koncentraciji, zato je $K_\mathrm{sp} = s \cdot s$.« -/
theorem kviz_dve (s a b : ℝ) (ha : a = s) (hb : b = s) : ip 1 1 a b = s * s ∧ (s = 2.0e-4 → ip 1 1 a b ≠ s) := by
  subst ha
  have e : ip 1 1 a b = a * a := by rw [ip, hb, pow_one]
  refine ⟨e, fun h => ?_⟩
  rw [e, h]; norm_num

example := (kviz_dve 2.0e-4 2.0e-4 2.0e-4 rfl rfl).2 rfl

/-- Meji za koren.
pomozno -/
theorem k2e4 : 1.4e-2 < √(2.0e-4) ∧ √(2.0e-4) < 1.42e-2 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Kₛₚ = s² = 4,0·10⁻⁸; koren topnosti je ≈ 1,4·10⁻².
trditev: UNI-ULFKKT-KEMIJA/topnost#kviz-ab
besedilo: »Za sol $\mathrm{AB}$ je $K_\mathrm{sp} = s^2 = (2{,}0 \cdot 10^{-4})^2 = 4{,}0 \cdot 10^{-8}$. $1{,}4 \cdot 10^{-2}$ je koren topnosti, ne kvadrat.« -/
theorem kviz_ab : ip 1 1 2.0e-4 2.0e-4 = 2.0e-4 ^ 2 ∧ (2.0e-4 ^ 2 : ℝ) = 4.0e-8 ∧ |√2.0e-4 - 1.4e-2| < 0.05e-2 := by
  have k := k2e4
  exact ⟨by norm_num [ip], by norm_num, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

/-! ## Primerjava različnih tipov soli -/

/-- pomozno -/
theorem kromat_iff {K s : ℝ} (hK : 0 < K) (hs : 0 < s) : K = ip 2 1 (2 * s) s ↔ s = (K / 4) ^ (1 / 3 : ℝ) := by
  rw [← ab2_iff hK hs, ip, ip, pow_one, mul_comm ((2 * s) ^ 2)]

/-- pomozno -/
theorem kromat_meje {s : ℝ} (hs : 0 < s) (h : 1.1e-12 = ip 2 1 (2 * s) s) : 6.5e-5 < s ∧ s < 6.51e-5 := by
  have e : s ^ 3 = 2.75e-13 := by simp only [ip] at h; norm_num at h ⊢; linarith
  exact pot_vmes 3 hs (by norm_num) (by rw [e]; norm_num) (by rw [e]; norm_num)

/-- Ag₂CrO₄ ima manjši Kₛₚ, a večjo topnost kot AgCl.
trditev: UNI-ULFKKT-KEMIJA/topnost#razlicni-tipi
besedilo: »$\mathrm{Ag_2CrO_4}$ ima manjši $K_\mathrm{sp}$ ($1{,}1 \cdot 10^{-12}$) kot $\mathrm{AgCl}$ ($1{,}8 \cdot 10^{-10}$), a je bolj topen ($s = 6{,}5 \cdot 10^{-5}$ proti $1{,}3 \cdot 10^{-5}\,\mathrm{mol/L}$« -/
theorem razlicni_tipi (s s' : ℝ) (hs : 0 < s) (hs' : 0 < s') (h : 1.1e-12 = ip 2 1 (2 * s) s) (h' : 1.8e-10 = ip 1 1 s' s') :
    (1.1e-12 : ℝ) < 1.8e-10 ∧ s' < s ∧ |s - 6.5e-5| < 0.05e-5 ∧ |s' - 1.3e-5| < 0.05e-5 := by
  have m := kromat_meje hs h
  have k := agcl_meje hs' h'
  refine ⟨by norm_num, by linarith [m.1, k.2], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [m.1, m.2, k.1, k.2]

/-- pomozno -/
theorem kromat_ob : 0 < (1.1e-12 / 4 : ℝ) ^ (1 / 3 : ℝ) ∧ 1.1e-12 = ip 2 1 (2 * (1.1e-12 / 4) ^ (1 / 3 : ℝ)) ((1.1e-12 / 4) ^ (1 / 3 : ℝ)) :=
  ⟨by positivity, (kromat_iff (by norm_num) (by positivity)).2 rfl⟩

example := razlicni_tipi _ (√1.8e-10) (kromat_ob.1) (by positivity) (kromat_ob.2) (ab_ob (by norm_num))

/-- Protiprimer z obema korenoma.
trditev: UNI-ULFKKT-KEMIJA/topnost#n2-protiprimer
besedilo: »$K_\mathrm{sp}(\mathrm{Ag_2CrO_4}) = 1{,}1 \cdot 10^{-12} < K_\mathrm{sp}(\mathrm{AgCl}) = 1{,}8 \cdot 10^{-10}$, a $s(\mathrm{Ag_2CrO_4}) = \sqrt[3]{1{,}1 \cdot 10^{-12}/4} = 6{,}5 \cdot 10^{-5}\,\mathrm{mol/L}$ je večja od $s(\mathrm{AgCl}) = \sqrt{1{,}8 \cdot 10^{-10}} = 1{,}3 \cdot 10^{-5}\,\mathrm{mol/L}$.« -/
theorem n2_protiprimer (s s' : ℝ) (hs : 0 < s) (hs' : 0 < s') (h : 1.1e-12 = ip 2 1 (2 * s) s) (h' : 1.8e-10 = ip 1 1 s' s') :
    (1.1e-12 : ℝ) < 1.8e-10 ∧ s = (1.1e-12 / 4) ^ (1 / 3 : ℝ) ∧ |s - 6.5e-5| < 0.05e-5 ∧ s' = √1.8e-10 ∧ |s' - 1.3e-5| < 0.05e-5 ∧ s' < s :=
  have r := razlicni_tipi s s' hs hs' h h'
  ⟨r.1, (kromat_iff (by norm_num) hs).1 h, r.2.2.1, (ab_iff hs').1 h', r.2.2.2, r.2.1⟩

example := n2_protiprimer _ (√1.8e-10) (kromat_ob.1) (by positivity) (kromat_ob.2) (ab_ob (by norm_num))

/-! ## Primer 3: gravimetrija sulfata -/

/-- Obrazci: en sulfatni ion na formulsko enoto BaSO₄, masni delež, topnost brez skupnega iona in z njim (s < Kₛₚ/[Ba²⁺] in s = Kₛₚ/([Ba²⁺] + s)).
trditev: UNI-ULFKKT-KEMIJA/topnost#p3-obrazci
besedilo: »$n(\mathrm{SO_4^{2-}}) = n(\mathrm{BaSO_4}) = \dfrac{m(\mathrm{BaSO_4})}{M(\mathrm{BaSO_4})}$, $\quad w = \dfrac{m(\text{iskane snovi})}{m(\text{vzorca})}$, $\quad s = \sqrt{K_\mathrm{sp}}$, s skupnim ionom $s \approx K_\mathrm{sp}/[\mathrm{Ba^{2+}}]$« -/
theorem p3_obrazci (nS nB mB MB K s s' c : ℝ) (hM : 0 < MB) (e : 1 * nS = 1 * nB) (hm : mB = nB * MB) (hs : 0 < s) (h : K = ip 1 1 s s) (hc : 0 < c) (hs' : 0 < s')
    (h' : K = ip 1 1 (c + s') s') : nS = nB ∧ nB = mB / MB ∧ s = √K ∧ s' = K / (c + s') ∧ s' < K / c := by
  simp only [ip, pow_one] at h'
  refine ⟨by linarith, by rw [hm]; field_simp, (ab_iff hs).1 h, ?_, ?_⟩
  · rw [eq_div_iff (by positivity), h']; ring
  · rw [lt_div_iff₀ hc, h']; nlinarith

example := p3_obrazci 1 1 2 2 4 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [ip]) (by norm_num) (by norm_num) (by norm_num [ip])

/-- Množina BaSO₄ in enaka množina sulfata (vsak S iz vzorca konča v eni formulski enoti).
trditev: UNI-ULFKKT-KEMIJA/topnost#p3-mnozina
besedilo: »$n(\mathrm{BaSO_4}) = 0{,}8250/233{,}39 = 3{,}535 \cdot 10^{-3}\,\mathrm{mol}$; vsak sulfatni ion da eno formulsko enoto $\mathrm{BaSO_4}$.« -/
theorem p3_mnozina (n nS : ℝ) (h : 0.8250 = n * 233.39) (e : 1 * nS = 1 * n) : n = 0.8250 / 233.39 ∧ |n - 3.535e-3| < 0.0005e-3 ∧ nS = n := by
  have k : n = 0.8250 / 233.39 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  exact ⟨k, by rw [k]; norm_num [abs_lt], by linarith⟩

example := p3_mnozina (0.8250 / 233.39) (0.8250 / 233.39) (by norm_num) rfl

/-- Masa sulfata (tudi z nezaokroženo množino) in gravimetrični faktor.
trditev: UNI-ULFKKT-KEMIJA/topnost#p3-sulfat
besedilo: »$m(\mathrm{SO_4^{2-}}) = 3{,}535 \cdot 10^{-3} \cdot 96{,}06 = 0{,}3396\,\mathrm{g}$ (gravimetrični faktor $96{,}06/233{,}39 = 0{,}4116$).« -/
theorem p3_sulfat (n : ℝ) (h : 0.8250 = n * 233.39) : |(3.535e-3 * 96.06 : ℝ) - 0.3396| < 0.00005 ∧ |n * 96.06 - 0.3396| < 0.00005 ∧ |(96.06 / 233.39 : ℝ) - 0.4116| < 0.00005 ∧
    n * 96.06 = 0.8250 * (96.06 / 233.39) := by
  have k : n = 0.8250 / 233.39 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  rw [k]; norm_num [abs_lt]

example := p3_sulfat (0.8250 / 233.39) (by norm_num)

/-- Masni delež sulfata v 0,5000 g vzorca.
trditev: UNI-ULFKKT-KEMIJA/topnost#p3-delez
besedilo: »$w(\mathrm{SO_4^{2-}}) = 0{,}3396/0{,}5000 = 0{,}679 = 67{,}9\,\%$.« -/
theorem p3_delez (n : ℝ) (h : 0.8250 = n * 233.39) : |(0.3396 / 0.5000 : ℝ) - 0.679| < 0.0005 ∧ |n * 96.06 / 0.5000 - 0.679| < 0.0005 ∧ (0.679 * 100 : ℝ) = 67.9 := by
  have k : n = 0.8250 / 233.39 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  rw [k]; norm_num [abs_lt]

example := p3_delez (0.8250 / 233.39) (by norm_num)

/-- Masa in delež amonijevega sulfata (en sulfatni ion na formulsko enoto).
trditev: UNI-ULFKKT-KEMIJA/topnost#p3-amonijev
besedilo: »Amonijev sulfat: $m = 3{,}535 \cdot 10^{-3} \cdot 132{,}14 = 0{,}4671\,\mathrm{g}$, $w = 0{,}4671/0{,}5000 = 93{,}4\,\%$ (ob predpostavki, da je ves sulfat v obliki amonijevega sulfata).« -/
theorem p3_amonijev (n nA : ℝ) (h : 0.8250 = n * 233.39) (e : 1 * nA = 1 * n) : |(3.535e-3 * 132.14 : ℝ) - 0.4671| < 0.00005 ∧ |nA * 132.14 - 0.4671| < 0.00005 ∧
    |(0.4671 / 0.5000 * 100 : ℝ) - 93.4| < 0.05 ∧ |nA * 132.14 / 0.5000 * 100 - 93.4| < 0.05 := by
  have k : nA = 0.8250 / 233.39 := by rw [eq_div_iff (by norm_num)]; linarith
  rw [k]; norm_num [abs_lt]

example := p3_amonijev (0.8250 / 233.39) (0.8250 / 233.39) (by norm_num) rfl

/-- Neoborjeni sulfat ob [Ba²⁺] = 0,010: koncentracija, množina v 0,250 L, masa BaSO₄ v μg in delež pod 10⁻⁴ %.
trditev: UNI-ULFKKT-KEMIJA/topnost#p3-presezek
besedilo: »Neoborjeni sulfat s presežkom: $\mathrm{Ba^{2+}}$ je skupni ion, zato $[\mathrm{SO_4^{2-}}] = 1{,}1 \cdot 10^{-10}/0{,}010 = 1{,}1 \cdot 10^{-8}\,\mathrm{mol/L}$; v $0{,}250\,\mathrm{L}$ je to $2{,}75 \cdot 10^{-9}\,\mathrm{mol}$ oziroma $0{,}64\,\mathrm{\mu g}$ $\mathrm{BaSO_4}$, relativno manj kot $10^{-4}\,\%$: obarjanje je kvantitativno.« -/
theorem p3_presezek (s : ℝ) (h : 1.1e-10 = ip 1 1 0.010 s) : s = 1.1e-10 / 0.010 ∧ s = 1.1e-8 ∧ s * 0.250 = 2.75e-9 ∧ |s * 0.250 * 233.39 * 10 ^ 6 - 0.64| < 0.005 ∧
    s * 0.250 * 233.39 / 0.8250 * 100 < 1 / 10 ^ 4 := by
  simp only [ip, pow_one] at h
  have k : s = 1.1e-8 := by norm_num at h ⊢; linarith
  rw [k]; norm_num [abs_lt]

example := p3_presezek 1.1e-8 (by norm_num [ip])

/-- pomozno -/
theorem baso4_meje {s : ℝ} (hs : 0 < s) (h : 1.1e-10 = ip 1 1 s s) : 1.0488e-5 < s ∧ s < 1.0489e-5 := by
  rw [(ab_iff hs).1 h]; exact kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem p3_masa (s : ℝ) : s * 0.250 * 233.39 * 1000 = s * 58347.5 ∧ s * 0.250 * 233.39 / 0.8250 * 100 = s * (5834.75 / 0.825) := by
  constructor <;> ring_nf

/-- Brez presežka (nasičena raztopina BaSO₄ v čisti vodi): topnost, izguba v 0,250 L v mol, mg in odstotkih; razmerje proti presežku ≈ 950.
trditev: UNI-ULFKKT-KEMIJA/topnost#p3-brez
besedilo: »Brez presežka bi bila raztopina le nasičena: $s(\mathrm{BaSO_4}) = \sqrt{1{,}1 \cdot 10^{-10}} = 1{,}05 \cdot 10^{-5}\,\mathrm{mol/L}$, v $0{,}250\,\mathrm{L}$ ostane $2{,}62 \cdot 10^{-6}\,\mathrm{mol}$, to je $0{,}61\,\mathrm{mg}$ oziroma $0{,}07\,\%$; presežek zmanjša izgubo okoli tisočkrat ($1{,}05 \cdot 10^{-5}/1{,}1 \cdot 10^{-8} \approx 950$).« -/
theorem p3_brez (s : ℝ) (hs : 0 < s) (h : 1.1e-10 = ip 1 1 s s) : s = √1.1e-10 ∧ |s - 1.05e-5| < 0.005e-5 ∧ |s * 0.250 - 2.62e-6| < 0.005e-6 ∧
    |s * 0.250 * 233.39 * 1000 - 0.61| < 0.005 ∧ |s * 0.250 * 233.39 / 0.8250 * 100 - 0.07| < 0.005 ∧ |(1.05e-5 / 1.1e-8 : ℝ) - 950| < 5 := by
  have m := baso4_meje hs h
  refine ⟨(ab_iff hs).1 h, ?_, ?_, ?_, ?_, by norm_num [abs_lt]⟩
  · rw [abs_lt]; constructor <;> linarith [m.1, m.2]
  · rw [abs_lt]; constructor <;> linarith [m.1, m.2]
  · rw [(p3_masa s).1, abs_lt]; constructor <;> linarith [m.1, m.2]
  · rw [(p3_masa s).2, abs_lt]; constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := p3_brez (√1.1e-10) (by positivity) (ab_ob (by norm_num))

/-- Izguba pri spiranju z 0,200 L čiste vode, ki se nasiti.
trditev: UNI-ULFKKT-KEMIJA/topnost#p3-spiranje
besedilo: »Izguba pri spiranju s čisto vodo (tam skupnega iona ni): v $0{,}200\,\mathrm{L}$ se raztopi $1{,}05 \cdot 10^{-5} \cdot 0{,}200 = 2{,}10 \cdot 10^{-6}\,\mathrm{mol}$, kar je $2{,}10 \cdot 10^{-6} \cdot 233{,}39\,\mathrm{g} = 0{,}49\,\mathrm{mg}$.« -/
theorem p3_spiranje (s : ℝ) (hs : 0 < s) (h : 1.1e-10 = ip 1 1 s s) : (1.05e-5 * 0.200 : ℝ) = 2.10e-6 ∧ |(2.10e-6 * 233.39 * 1000 : ℝ) - 0.49| < 0.005 ∧
    |s * 0.200 - 2.10e-6| < 0.005e-6 ∧ |s * 0.200 * 233.39 * 1000 - 0.49| < 0.005 := by
  have m := baso4_meje hs h
  refine ⟨by norm_num, by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [m.1, m.2]

example := p3_spiranje (√1.1e-10) (by positivity) (ab_ob (by norm_num))

/-! ## Primer 4: mešanje raztopin -/

/-- Zmešamo 100 mL in 100 mL: koncentraciji se razpolovita (ohranitev množine).
trditev: UNI-ULFKKT-KEMIJA/topnost#p4-razpolovitev
besedilo: »Po mešanju je prostornina $200\,\mathrm{mL}$, zato se obe koncentraciji razpolovita: $[\mathrm{Ba^{2+}}] = [\mathrm{SO_4^{2-}}] = 0{,}0010\,\mathrm{mol/L}$.« -/
theorem p4_razpolovitev (a b : ℝ) (ha : a * (0.100 + 0.100) = 0.0020 * 0.100) (hb : b * (0.100 + 0.100) = 0.0020 * 0.100) :
    (0.100 + 0.100 : ℝ) = 0.200 ∧ a = 0.0020 / 2 ∧ a = 0.0010 ∧ b = 0.0010 := by
  norm_num at ha hb ⊢; refine ⟨?_, ?_⟩ <;> linarith

example := p4_razpolovitev 0.0010 0.0010 (by norm_num) (by norm_num)

/-- Ionski produkt po mešanju.
trditev: UNI-ULFKKT-KEMIJA/topnost#p4-q
besedilo: »Ionski produkt: $Q = 0{,}0010 \cdot 0{,}0010 = 1{,}0 \cdot 10^{-6}$.« -/
theorem p4_q (a b : ℝ) (ha : a * (0.100 + 0.100) = 0.0020 * 0.100) (hb : b * (0.100 + 0.100) = 0.0020 * 0.100) : ip 1 1 a b = 0.0010 * 0.0010 ∧ ip 1 1 a b = 1.0e-6 := by
  have p := p4_razpolovitev a b ha hb
  rw [ip, p.2.2.1, p.2.2.2]; norm_num

example := p4_q 0.0010 0.0010 (by norm_num) (by norm_num)

/-- Q je ≈ 9000-krat večji od Kₛₚ, ΔG raztapljanja je pozitivna; obori se natanko določena količina barija, več kot 98 %.
trditev: UNI-ULFKKT-KEMIJA/topnost#p4-odgovor
besedilo: »$Q = 1{,}0 \cdot 10^{-6}$ je približno $9000$-krat večji od $K_\mathrm{sp} = 1{,}1 \cdot 10^{-10}$, zato je raztopina prenasičena« -/
theorem p4_odgovor (R T : ℝ) (hR : 0 < R) (hT : 0 < T) : |(1.0e-6 / 1.1e-10 : ℝ) - 9000| < 500 ∧ 0 < R * T * Real.log (1.0e-6 / 1.1e-10) ∧
    ∃ x : ℝ, 0.98 * 0.0010 < x ∧ x < 0.0010 ∧ ip 1 1 (0.0010 - x) (0.0010 - x) = 1.1e-10 := by
  refine ⟨by norm_num [abs_lt], (znam_kriterij R T _ _ hR hT (by norm_num) (by norm_num)).2.2.1.2 (by norm_num), 0.0010 - √1.1e-10, ?_, ?_, ?_⟩
  · have := k11.2; linarith
  · have := k11.1; linarith
  · rw [sub_sub_cancel]; exact (ab_ob (by norm_num)).symm

example := p4_odgovor 8.314 298 (by norm_num) (by norm_num)

/-- Koncentraciji po mešanju za poljubni prostornini in kriterij oborine.
trditev: UNI-ULFKKT-KEMIJA/topnost#p4-pravilo
besedilo: »$Q = [\mathrm{Ba^{2+}}][\mathrm{SO_4^{2-}}]$ z razredčenimi koncentracijami; oborina nastane pri $Q > K_\mathrm{sp}$.« -/
theorem p4_pravilo (cA cB VA VB a b K R T : ℝ) (h1 : 0 < cA) (h2 : 0 < cB) (h3 : 0 < VA) (h4 : 0 < VB) (hR : 0 < R) (hT : 0 < T) (hK : 0 < K)
    (ha : a * (VA + VB) = cA * VA) (hb : b * (VA + VB) = cB * VB) : ip 1 1 a b = a * b ∧ a < cA ∧ b < cB ∧ (K < a * b ↔ 0 < R * T * Real.log (a * b / K)) := by
  have a0 : 0 < a := (pos_iff_pos_of_mul_pos (by rw [ha]; positivity)).2 (by positivity)
  have b0 : 0 < b := (pos_iff_pos_of_mul_pos (by rw [hb]; positivity)).2 (by positivity)
  exact ⟨by rw [ip, pow_one, pow_one], by nlinarith, by nlinarith, (znam_kriterij R T _ K hR hT (mul_pos a0 b0) hK).2.2.1.symm⟩

example := p4_pravilo 2 2 1 1 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 1: Fe(OH)₃ in Mg(OH)₂ -/

/-- −log₁₀(2.8e-37) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l28a : |pX (2.8e-37) - (36.553)| < 0.002 := by
  have h1 := pX_sp (2.8) 29 (-13) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (2.8) 47 (-21) (by norm_num) (by norm_num) (by norm_num)
  rw [show (2.8e-37 : ℝ) = 2.8 / 10 ^ 37 by norm_num, pX_man _ 37 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(2.8e-34) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l28b : |pX (2.8e-34) - (33.553)| < 0.002 := by
  have h1 := pX_sp (2.8) 29 (-13) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (2.8) 47 (-21) (by norm_num) (by norm_num) (by norm_num)
  rw [show (2.8e-34 : ℝ) = 2.8 / 10 ^ 34 by norm_num, pX_man _ 34 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- −log₁₀(5.6e-10) na zapisani mesti (iz celih potenc).
pomozno -/
theorem l56 : |pX (5.6e-10) - (9.252)| < 0.001 := by
  have h1 := pX_sp (5.6) 139 (-104) (by norm_num) (by norm_num) (by norm_num)
  have h2 := pX_zg (5.6) 87 (-65) (by norm_num) (by norm_num) (by norm_num)
  rw [show (5.6e-10 : ℝ) = 5.6 / 10 ^ 10 by norm_num, pX_man _ 10 (by norm_num)]
  norm_num at h1 h2 ⊢
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem pX_pow (x : ℝ) (k : ℕ) : pX (x ^ k) = k * pX x := by unfold pX; rw [Real.logb_pow]; ring

/-- pomozno -/
theorem hidroksid {c K oh : ℝ} (k : ℕ) (hc : 0 < c) : ip 1 k c oh = K ↔ oh ^ k = K / c := by rw [ip, pow_one, eq_div_iff hc.ne', mul_comm]

/-- Začetek obarjanja Fe(OH)₃ iz 0,010 mol/L Fe³⁺.
trditev: UNI-ULFKKT-KEMIJA/topnost#n1-fe-oh
besedilo: »Za $\mathrm{Fe(OH)_3}$ je $K_\mathrm{sp} = [\mathrm{Fe^{3+}}][\mathrm{OH^-}]^3$; obarjanje se začne, ko je $Q = K_\mathrm{sp}$: $[\mathrm{OH^-}] = \sqrt[3]{2{,}8 \cdot 10^{-39}/0{,}010} = 6{,}5 \cdot 10^{-13}\,\mathrm{mol/L}$.« -/
theorem n1_fe_oh (oh : ℝ) (ho : 0 < oh) (h : ip 1 3 0.010 oh = 2.8e-39) : oh = (2.8e-39 / 0.010) ^ (1 / 3 : ℝ) ∧ |oh - 6.5e-13| < 0.05e-13 := by
  have e := (hidroksid 3 (by norm_num)).1 h
  have m := pot_vmes (l := 6.5e-13) (u := 6.545e-13) 3 ho (by norm_num) (by rw [e]; norm_num) (by rw [e]; norm_num)
  exact ⟨((kub (by norm_num)).2 ho).1 e, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

/-- pomozno -/
theorem hid_ob {c K : ℝ} (hc : 0 < c) (hK : 0 < K) : 0 < (K / c) ^ (1 / 3 : ℝ) ∧ ip 1 3 c ((K / c) ^ (1 / 3 : ℝ)) = K :=
  ⟨by positivity, (hidroksid 3 hc).2 (((kub (by positivity)).2 (by positivity)).2 rfl)⟩

example := n1_fe_oh _ ((hid_ob (c := 0.010) (K := 2.8e-39) (by norm_num) (by norm_num)).1) ((hid_ob (by norm_num) (by norm_num)).2)

/-- pomozno -/
theorem fe_ph {oh h : ℝ} (ho : 0 < oh) (e : ip 1 3 0.010 oh = 2.8e-39) (hw : h * oh = Kw) : |pX oh - 12.18| < 0.005 ∧ |pX h - 1.82| < 0.005 := by
  have e := (hidroksid 3 (by norm_num)).1 e
  have v := vsota14 (oh_poz ho (by rw [mul_comm]; exact hw)) hw
  have p := pX_pow oh 3
  rw [e, show (2.8e-39 / 0.010 : ℝ) = 2.8e-37 by norm_num] at p
  have l := abs_lt.1 l28a
  push_cast at p
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [l.1, l.2]

/-- pH začetka obarjanja železovega(III) hidroksida (25 °C).
trditev: UNI-ULFKKT-KEMIJA/topnost#n1-fe-ph
besedilo: »$\mathrm{pOH} = -\log[\mathrm{OH^-}] = 12{,}18$, torej $\mathrm{pH} = 14{,}00 - 12{,}18 = 1{,}82$.« -/
theorem n1_fe_ph (oh h : ℝ) (ho : 0 < oh) (e : ip 1 3 0.010 oh = 2.8e-39) (hw : h * oh = Kw) : |pX oh - 12.18| < 0.005 ∧ (14.00 - 12.18 : ℝ) = 1.82 ∧ |pX h - 1.82| < 0.005 :=
  ⟨(fe_ph ho e hw).1, by norm_num, (fe_ph ho e hw).2⟩

example := n1_fe_ph _ (Kw / (2.8e-39 / 0.010) ^ (1 / 3 : ℝ)) ((hid_ob (c := 0.010) (K := 2.8e-39) (by norm_num) (by norm_num)).1) ((hid_ob (by norm_num) (by norm_num)).2) (div_mul_cancel₀ _ (by positivity))

/-- Ko ostane 0,1 % železa, je [OH⁻] desetkrat večja in pH ≈ 2,82; splošno pri M(OH)₃ tisočkrat manjša koncentracija kovine dvigne pH natanko za 1.
trditev: UNI-ULFKKT-KEMIJA/topnost#n1-fe-konec
besedilo: »Pri $99{,}9\,\%$ oborjenega železa ostane $[\mathrm{Fe^{3+}}] = 1{,}0 \cdot 10^{-5}\,\mathrm{mol/L}$: $[\mathrm{OH^-}] = \sqrt[3]{2{,}8 \cdot 10^{-39}/1{,}0 \cdot 10^{-5}} = 6{,}5 \cdot 10^{-12}\,\mathrm{mol/L}$, $\mathrm{pH} = 2{,}82$ (tisočkrat manjša koncentracija kovine pri hidroksidu s tremi $\mathrm{OH^-}$ premakne pH le za $1/3 \cdot \log 1000 = 1$).« -/
theorem n1_fe_konec (oh h : ℝ) (ho : 0 < oh) (e : ip 1 3 ((1 - 99.9 / 100) * 0.010) oh = 2.8e-39) (hw : h * oh = Kw) : ((1 - 99.9 / 100) * 0.010 : ℝ) = 1.0e-5 ∧
    oh = (2.8e-39 / 1.0e-5) ^ (1 / 3 : ℝ) ∧ |oh - 6.5e-12| < 0.05e-12 ∧ |pX h - 2.82| < 0.005 ∧
    ∀ c K x y : ℝ, 0 < c → 0 < x → 0 < y → ip 1 3 c x = K → ip 1 3 (c / 1000) y = K → y = 10 * x ∧ pX x - pX y = 1 / 3 * Real.logb 10 1000 ∧ 1 / 3 * Real.logb 10 1000 = 1 := by
  have c0 : ((1 - 99.9 / 100) * 0.010 : ℝ) = 1.0e-5 := by norm_num
  rw [c0] at e
  have e := (hidroksid 3 (by norm_num)).1 e
  have m := pot_vmes (l := 6.5e-12) (u := 6.545e-12) 3 ho (by norm_num) (by rw [e]; norm_num) (by rw [e]; norm_num)
  have v := vsota14 (oh_poz ho (by rw [mul_comm]; exact hw)) hw
  have p := pX_pow oh 3
  rw [e, show (2.8e-39 / 1.0e-5 : ℝ) = 2.8e-34 by norm_num] at p
  have l := abs_lt.1 l28b
  push_cast at p
  refine ⟨c0, ((kub (by norm_num)).2 ho).1 e, by rw [abs_lt]; constructor <;> linarith [m.1, m.2], by rw [abs_lt]; constructor <;> linarith [l.1, l.2], ?_⟩
  intro c K x y hc hx hy h1 h2
  have g : Real.logb 10 1000 = 3 := by
    rw [show (1000 : ℝ) = 10 ^ (3 : ℕ) by norm_num, Real.logb_pow, Real.logb_self_eq_one (by norm_num)]; norm_num
  have yx : y = 10 * x := by
    have : y ^ 3 = (10 * x) ^ 3 := by
      rw [ip, pow_one] at h1 h2; rw [mul_pow]; exact mul_left_cancel₀ hc.ne' (by linear_combination 1000 * h2 - 1000 * h1)
    exact (pow_left_inj₀ hy.le (by positivity) (by norm_num)).1 this
  refine ⟨yx, ?_, by rw [g]; norm_num⟩
  rw [g, yx, pX_mul (by norm_num) hx, show (10 : ℝ) = 10 ^ (1 : ℤ) by norm_num, pX_pot]; push_cast; ring

example := n1_fe_konec _ (Kw / (2.8e-39 / ((1 - 99.9 / 100) * 0.010)) ^ (1 / 3 : ℝ)) ((hid_ob (c := (1 - 99.9 / 100) * 0.010) (K := 2.8e-39) (by norm_num) (by norm_num)).1) ((hid_ob (by norm_num) (by norm_num)).2)
  (div_mul_cancel₀ _ (ne_of_gt (hid_ob (c := (1 - 99.9 / 100) * 0.010) (K := 2.8e-39) (by norm_num) (by norm_num)).1))
example := (n1_fe_konec _ (Kw / (2.8e-39 / ((1 - 99.9 / 100) * 0.010)) ^ (1 / 3 : ℝ)) ((hid_ob (c := (1 - 99.9 / 100) * 0.010) (K := 2.8e-39) (by norm_num) (by norm_num)).1) ((hid_ob (by norm_num) (by norm_num)).2)
  (div_mul_cancel₀ _ (ne_of_gt (hid_ob (c := (1 - 99.9 / 100) * 0.010) (K := 2.8e-39) (by norm_num) (by norm_num)).1))).2.2.2.2 1000 1000 1 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num [ip]) (by norm_num [ip])

/-- Meji za koren.
pomozno -/
theorem k56 : 2.36e-5 < √(5.6e-12 / 0.010) ∧ √(5.6e-12 / 0.010) < 2.37e-5 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem mg_ph {oh h : ℝ} (ho : 0 < oh) (e : ip 1 2 0.010 oh = 5.6e-12) (hw : h * oh = Kw) :
    oh = √(5.6e-12 / 0.010) ∧ |oh - 2.4e-5| < 0.05e-5 ∧ |pX oh - 4.63| < 0.005 ∧ |pX h - 9.37| < 0.005 := by
  have e := (hidroksid 2 (by norm_num)).1 e
  have r : oh = √(5.6e-12 / 0.010) := by rw [← e, Real.sqrt_sq ho.le]
  have m := k56
  rw [← r] at m
  have v := vsota14 (oh_poz ho (by rw [mul_comm]; exact hw)) hw
  have p := pX_pow oh 2
  rw [e, show (5.6e-12 / 0.010 : ℝ) = 5.6e-10 by norm_num] at p
  have l := abs_lt.1 l56
  push_cast at p
  refine ⟨r, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [l.1, l.2, m.1, m.2]

/-- Začetek obarjanja Mg(OH)₂ iz 0,010 mol/L Mg²⁺ (25 °C).
trditev: UNI-ULFKKT-KEMIJA/topnost#n1-mg
besedilo: »Za $\mathrm{Mg(OH)_2}$: $[\mathrm{OH^-}] = \sqrt{5{,}6 \cdot 10^{-12}/0{,}010} = 2{,}4 \cdot 10^{-5}\,\mathrm{mol/L}$, $\mathrm{pOH} = 4{,}63$, $\mathrm{pH} = 9{,}37$.« -/
theorem n1_mg (oh h : ℝ) (ho : 0 < oh) (e : ip 1 2 0.010 oh = 5.6e-12) (hw : h * oh = Kw) :
    oh = √(5.6e-12 / 0.010) ∧ |oh - 2.4e-5| < 0.05e-5 ∧ |pX oh - 4.63| < 0.005 ∧ |pX h - 9.37| < 0.005 := mg_ph ho e hw

/-- pomozno -/
theorem mg_ob : 0 < √(5.6e-12 / 0.010 : ℝ) ∧ ip 1 2 0.010 (√(5.6e-12 / 0.010)) = 5.6e-12 :=
  ⟨by positivity, (hidroksid 2 (by norm_num)).2 (Real.sq_sqrt (by norm_num))⟩

example := n1_mg _ (Kw / √(5.6e-12 / 0.010)) (mg_ob.1) (mg_ob.2) (div_mul_cancel₀ _ (by positivity))

/-- Ista meja v razdelku Bolj natančno: pH ≈ 9,4.
trditev: UNI-ULFKKT-KEMIJA/topnost#mg-ph
besedilo: »iz $K_\mathrm{sp}(\mathrm{Mg(OH)_2}) = 5{,}6 \cdot 10^{-12}$ in $[\mathrm{Mg^{2+}}] = 0{,}010\,\mathrm{mol/L}$ se oborina začne tvoriti pri $[\mathrm{OH^-}] = \sqrt{5{,}6 \cdot 10^{-12}/0{,}010} = 2{,}4 \cdot 10^{-5}\,\mathrm{mol/L}$, torej pri $\mathrm{pH} \approx 9{,}4$« -/
theorem mg_ph_eno (oh h : ℝ) (ho : 0 < oh) (e : ip 1 2 0.010 oh = 5.6e-12) (hw : h * oh = Kw) : oh = √(5.6e-12 / 0.010) ∧ |oh - 2.4e-5| < 0.05e-5 ∧ |pX h - 9.4| < 0.05 := by
  have m := mg_ph ho e hw
  have k := abs_lt.1 m.2.2.2
  exact ⟨m.1, m.2.1, by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

example := mg_ph_eno _ (Kw / √(5.6e-12 / 0.010)) (mg_ob.1) (mg_ob.2) (div_mul_cancel₀ _ (by positivity))

/-- pomozno -/
theorem ph4 {h oh : ℝ} (hh : 0 < h) (hp : pX h = 4) (hw : h * oh = Kw) : oh = 1.0e-10 := by
  have v := vsota14 hh hw
  have b : pX (1.0e-10) = 10 := by rw [show (1.0e-10 : ℝ) = 10 ^ (-10 : ℤ) by norm_num, pX_pot]; norm_num
  exact (pX_inj (oh_poz hh hw) (by norm_num)).1 (by rw [b]; linarith)

/-- pomozno -/
theorem ph4_ob : pX 1.0e-4 = 4 ∧ (1.0e-4 : ℝ) * 1.0e-10 = Kw := by
  refine ⟨?_, by unfold Kw; norm_num⟩
  rw [show (1.0e-4 : ℝ) = 10 ^ (-4 : ℤ) by norm_num, pX_pot]; norm_num

/-- Pri pH 4,0: preostalo železo v ravnotežju z oborino in njegov delež.
trditev: UNI-ULFKKT-KEMIJA/topnost#n1-fe-ph4
besedilo: »Pri $\mathrm{pH} = 4{,}0$ je $[\mathrm{OH^-}] = 1{,}0 \cdot 10^{-10}\,\mathrm{mol/L}$. Železa ostane $[\mathrm{Fe^{3+}}] = 2{,}8 \cdot 10^{-39}/(1{,}0 \cdot 10^{-10})^3 = 2{,}8 \cdot 10^{-9}\,\mathrm{mol/L}$, kar je $2{,}8 \cdot 10^{-5}\,\%$ začetnega.« -/
theorem n1_fe_ph4 (h oh c : ℝ) (hh : 0 < h) (hp : pX h = 4) (hw : h * oh = Kw) (e : ip 1 3 c oh = 2.8e-39) :
    oh = 1.0e-10 ∧ c = 2.8e-39 / 1.0e-10 ^ 3 ∧ c = 2.8e-9 ∧ c / 0.010 * 100 = 2.8e-5 := by
  have o := ph4 hh hp hw
  rw [o, ip, pow_one] at e
  have k : c = 2.8e-39 / 1.0e-10 ^ 3 := by rw [eq_div_iff (by norm_num)]; exact e
  refine ⟨o, k, ?_, ?_⟩ <;> rw [k] <;> norm_num

example := n1_fe_ph4 1.0e-4 1.0e-10 2.8e-9 (by norm_num) (ph4_ob.1) (ph4_ob.2) (by norm_num [ip])

/-- Pri pH 4,0 je Q magnezijevega hidroksida več kot milijardokrat manjši od Kₛₚ.
trditev: UNI-ULFKKT-KEMIJA/topnost#n1-mg-ph4
besedilo: »Za magnezij je $Q = 0{,}010 \cdot (1{,}0 \cdot 10^{-10})^2 = 1{,}0 \cdot 10^{-22} \ll 5{,}6 \cdot 10^{-12}$, zato se ne obarja nič.« -/
theorem n1_mg_ph4 (h oh : ℝ) (hh : 0 < h) (hp : pX h = 4) (hw : h * oh = Kw) : ip 1 2 0.010 oh = 0.010 * 1.0e-10 ^ 2 ∧ ip 1 2 0.010 oh = 1.0e-22 ∧
    10 ^ 9 * ip 1 2 0.010 oh < 5.6e-12 := by
  rw [ph4 hh hp hw, ip]; norm_num

example := n1_mg_ph4 1.0e-4 1.0e-10 (by norm_num) (ph4_ob.1) (ph4_ob.2)

/-- Odgovor: pH začetka in konca obarjanja železa, pH začetka pri magneziju; pri pH 4,0 je oborjenega železa več kot 99,9 %, magnezij pa se ne obarja.
trditev: UNI-ULFKKT-KEMIJA/topnost#n1-odgovor
besedilo: »Odgovor: $\mathrm{Fe(OH)_3}$ se začne obarjati pri $\mathrm{pH} \approx 1{,}8$ in je pri $\mathrm{pH} \approx 2{,}8$ oborjen $99{,}9\,\%$, $\mathrm{Mg(OH)_2}$ šele pri $\mathrm{pH} \approx 9{,}4$; pri $\mathrm{pH} = 4{,}0$ je ločitev kvantitativna (železo praktično v celoti v oborini, magnezij v celoti v raztopini).« -/
theorem n1_odgovor (oh₁ h₁ oh₂ h₂ oh₃ h₃ h oh c : ℝ) (p1 : 0 < oh₁) (p2 : 0 < oh₂) (p3 : 0 < oh₃) (hh : 0 < h) (e1 : ip 1 3 0.010 oh₁ = 2.8e-39)
    (e2 : ip 1 3 ((1 - 99.9 / 100) * 0.010) oh₂ = 2.8e-39) (e3 : ip 1 2 0.010 oh₃ = 5.6e-12) (w1 : h₁ * oh₁ = Kw) (w2 : h₂ * oh₂ = Kw) (w3 : h₃ * oh₃ = Kw)
    (hp : pX h = 4) (hw : h * oh = Kw) (e : ip 1 3 c oh = 2.8e-39) : |pX h₁ - 1.8| < 0.05 ∧ |pX h₂ - 2.8| < 0.05 ∧ |pX h₃ - 9.4| < 0.05 ∧
    99.9 < (0.010 - c) / 0.010 * 100 ∧ ip 1 2 0.010 oh < 5.6e-12 := by
  have a1 := abs_lt.1 (fe_ph p1 e1 w1).2
  have a2 := abs_lt.1 (n1_fe_konec oh₂ h₂ p2 e2 w2).2.2.2.1
  have m := (n1_fe_ph4 h oh c hh hp hw e).2.2.1
  refine ⟨?_, ?_, (mg_ph_eno oh₃ h₃ p3 e3 w3).2.2, by rw [m]; norm_num, by rw [(n1_mg_ph4 h oh hh hp hw).2.1]; norm_num⟩ <;> rw [abs_lt] <;> constructor <;>
    linarith [a1.1, a1.2, a2.1, a2.2]

example := n1_odgovor _ (Kw / (2.8e-39 / 0.010) ^ (1 / 3 : ℝ)) _ (Kw / (2.8e-39 / ((1 - 99.9 / 100) * 0.010)) ^ (1 / 3 : ℝ)) _ (Kw / √(5.6e-12 / 0.010)) 1.0e-4 1.0e-10 2.8e-9
  ((hid_ob (c := 0.010) (K := 2.8e-39) (by norm_num) (by norm_num)).1) ((hid_ob (c := (1 - 99.9 / 100) * 0.010) (K := 2.8e-39) (by norm_num) (by norm_num)).1) (mg_ob.1) (by norm_num)
  ((hid_ob (by norm_num) (by norm_num)).2) ((hid_ob (by norm_num) (by norm_num)).2) (mg_ob.2) (div_mul_cancel₀ _ (by positivity))
  (div_mul_cancel₀ _ (ne_of_gt (hid_ob (c := (1 - 99.9 / 100) * 0.010) (K := 2.8e-39) (by norm_num) (by norm_num)).1)) (div_mul_cancel₀ _ (by positivity)) (ph4_ob.1) (ph4_ob.2) (by norm_num [ip])

/-! ## Korak za korakom: klorid in kromat -/

/-- AgCl se začne obarjati pri [Ag⁺] = 1,8·10⁻⁸.
trditev: UNI-ULFKKT-KEMIJA/topnost#k-agcl
besedilo: »**Začetek obarjanja AgCl:** $[\mathrm{Ag^+}] = K_\mathrm{sp}/[\mathrm{Cl^-}] = 1{,}8 \cdot 10^{-10}/0{,}010 = 1{,}8 \cdot 10^{-8}\,\mathrm{mol/L}$.« -/
theorem k_agcl (a : ℝ) : (ip 1 1 a 0.010 = 1.8e-10 ↔ a = 1.8e-10 / 0.010) ∧ (1.8e-10 / 0.010 : ℝ) = 1.8e-8 :=
  ⟨by rw [ip, pow_one, pow_one, eq_div_iff (by norm_num)], by norm_num⟩

/-- pomozno -/
theorem k_kromat_iff {a : ℝ} (ha : 0 < a) : ip 2 1 a 0.010 = 1.1e-12 ↔ a = √(1.1e-12 / 0.010) := by
  rw [ip, pow_one, ← eq_div_iff (by norm_num), eq_comm (a := a), Real.sqrt_eq_iff_mul_self_eq_of_pos ha, sq]

/-- pomozno -/
theorem k_kromat_meje {a : ℝ} (ha : 0 < a) (h : ip 2 1 a 0.010 = 1.1e-12) : 1.048e-5 < a ∧ a < 1.049e-5 := by
  rw [(k_kromat_iff ha).1 h, show (1.1e-12 / 0.010 : ℝ) = 1.1e-10 by norm_num]; exact k11

/-- Ag₂CrO₄ se začne obarjati pri [Ag⁺] ≈ 1,05·10⁻⁵.
trditev: UNI-ULFKKT-KEMIJA/topnost#k-kromat
besedilo: »**Začetek obarjanja $\mathrm{Ag_2CrO_4}$:** $[\mathrm{Ag^+}] = \sqrt{K_\mathrm{sp}/[\mathrm{CrO_4^{2-}}]} = \sqrt{1{,}1 \cdot 10^{-12}/0{,}010} = 1{,}05 \cdot 10^{-5}\,\mathrm{mol/L}$.« -/
theorem k_kromat (a : ℝ) (ha : 0 < a) (h : ip 2 1 a 0.010 = 1.1e-12) : a = √(1.1e-12 / 0.010) ∧ |a - 1.05e-5| < 0.005e-5 := by
  have m := k_kromat_meje ha h
  exact ⟨(k_kromat_iff ha).1 h, by rw [abs_lt]; constructor <;> linarith [m.1, m.2]⟩

example := k_kromat (√(1.1e-12 / 0.010)) (by positivity) ((k_kromat_iff (by positivity)).2 rfl)

/-- Preostali klorid, ko se začne obarjati kromat.
trditev: UNI-ULFKKT-KEMIJA/topnost#k-klorid
besedilo: »**Klorid ob začetku obarjanja kromata:** $[\mathrm{Cl^-}] = 1{,}8 \cdot 10^{-10}/1{,}05 \cdot 10^{-5} = 1{,}7 \cdot 10^{-5}\,\mathrm{mol/L}$.« -/
theorem k_klorid (a cl : ℝ) (ha : 0 < a) (h : ip 2 1 a 0.010 = 1.1e-12) (h' : ip 1 1 a cl = 1.8e-10) : |(1.8e-10 / 1.05e-5 : ℝ) - 1.7e-5| < 0.05e-5 ∧ cl = 1.8e-10 / a ∧
    |cl - 1.7e-5| < 0.05e-5 := by
  have m := k_kromat_meje ha h
  have e : cl = 1.8e-10 / a := by rw [ip, pow_one, pow_one] at h'; rw [eq_div_iff ha.ne']; linarith
  have a1 : 1.65e-5 < cl := by rw [e, lt_div_iff₀ ha]; linarith [m.2]
  have a2 : cl < 1.75e-5 := by rw [e, div_lt_iff₀ ha]; linarith [m.1]
  exact ⟨by norm_num [abs_lt], e, by rw [abs_lt]; constructor <;> linarith⟩

example := k_klorid (√(1.1e-12 / 0.010)) (1.8e-10 / √(1.1e-12 / 0.010)) (by positivity) ((k_kromat_iff (by positivity)).2 rfl) (by rw [ip, pow_one, pow_one, mul_div_cancel₀ _ (by positivity)])

/-- Delež oborjenega klorida z zaokroženo in z nezaokroženo preostalo koncentracijo.
trditev: UNI-ULFKKT-KEMIJA/topnost#k-delez
besedilo: »**Delež oborjenega klorida:** $1 - 1{,}7 \cdot 10^{-5}/0{,}010 = 0{,}9983$, torej $99{,}83\,\%$.« -/
theorem k_delez (a cl : ℝ) (ha : 0 < a) (h : ip 2 1 a 0.010 = 1.1e-12) (h' : ip 1 1 a cl = 1.8e-10) : (1 - 1.7e-5 / 0.010 : ℝ) = 0.9983 ∧ (0.9983 * 100 : ℝ) = 99.83 ∧
    |1 - cl / 0.010 - 0.9983| < 0.00005 := by
  have m := k_kromat_meje ha h
  have e := (k_klorid a cl ha h h').2.1
  have a1 : 1.7155e-5 < cl := by rw [e, lt_div_iff₀ ha]; linarith [m.2]
  have a2 : cl < 1.7176e-5 := by rw [e, div_lt_iff₀ ha]; linarith [m.1]
  have d : cl / 0.010 = cl * 100 := by norm_num [div_eq_mul_inv]
  exact ⟨by norm_num, by norm_num, by rw [d, abs_lt]; constructor <;> linarith⟩

example := k_delez (√(1.1e-12 / 0.010)) (1.8e-10 / √(1.1e-12 / 0.010)) (by positivity) ((k_kromat_iff (by positivity)).2 rfl) (by rw [ip, pow_one, pow_one, mul_div_cancel₀ _ (by positivity)])

/-! ## Termodinamika raztapljanja -/

/-- Meji za ln 1.8.
pomozno -/
theorem ln18 : 0.587 < Real.log (1.8) ∧ Real.log (1.8) < 0.589 := by
  have h1 := ln_sp (1.8) 63 37 (by norm_num) (by norm_num)
  have h2 := ln_zg (1.8) 17 10 (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- Meji za ln 10.
pomozno -/
theorem ln10 : 2.3025 < Real.log (10) ∧ Real.log (10) < 2.3035 := by
  have h1 := ln_sp (10) 119 274 (by norm_num) (by rw [show 274 = 2 * 137 from rfl, pow_mul]; norm_num)
  have h2 := ln_zg (10) 33 76 (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- Standardna Gibbsova energija raztapljanja AgCl v kJ/mol iz ravnotežnega pogoja 0 = ΔG° + RT ln Kₛₚ.
trditev: UNI-ULFKKT-KEMIJA/topnost#gibbs-agcl
besedilo: »$\Delta G^\circ = -RT\ln K_\mathrm{sp}$. Za $\mathrm{AgCl}$ je $\Delta G^\circ = -8{,}314 \cdot 298 \cdot \ln(1{,}8 \cdot 10^{-10})\,\mathrm{J/mol} \approx +55{,}6\,\mathrm{kJ/mol}$« -/
theorem gibbs_agcl (G : ℝ) (h : 0 = G + 8.314 * 298 * Real.log 1.8e-10) : G = -8.314 * 298 * Real.log 1.8e-10 ∧ |G / 1000 - 55.6| < 0.05 := by
  have k : Real.log 1.8e-10 = Real.log 1.8 - 10 * Real.log 10 := by
    rw [show (1.8e-10 : ℝ) = 1.8 / 10 ^ 10 by norm_num, Real.log_div (by norm_num) (by norm_num), Real.log_pow]; norm_num
  have e : G = -8.314 * 298 * Real.log 1.8e-10 := by linarith
  refine ⟨e, ?_⟩
  rw [e, k, abs_lt]; constructor <;> linarith [ln18.1, ln18.2, ln10.1, ln10.2]

example := gibbs_agcl (-(8.314 * 298 * Real.log 1.8e-10)) (by ring)

end Evklid.Lekcije.UNI_ULFKKT_KEMIJA.Topnost
