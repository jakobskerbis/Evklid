/-
vir: content/lessons/UNI-ULFKKT-ANAL1/kompleksometrija.md
sha256: 47ca4a549dc56e055c31cefb38f3b0dc000780cf757b6fdac5e301d2508c382a
Model: koncentracije so realna števila v mol/L, prostornine v mL, množine v mmol (mol/L · mL), masne koncentracije v mg/L; enote so izpuščene. `lg` je log₁₀, `pX x = −log₁₀ x` (pH, pOH, pCa).
Predpostavke (zakoni in podatki lekcije): izrazi za konstante tvorbe in kislinske konstante (zakon o vplivu koncentracij), ohranitev kovine in EDTA pri mešanju, razmerje 1 : 1 v kompleksu MY,
kovino veže le Y⁴⁻, log K_f in pKₐ. Iz njih so izpeljani deleži α (tudi tabela α po pH, iz pKₐ 2,00; 2,69; 6,13; 10,37), pogojna konstanta, pogoj za titracijo in titracijska krivulja Ca/EDTA
(`Tit`: ravnotežje brez približka [MY] ≈ c). Kjer lekcija vzame [MY] ≈ c, je to predpostavka izreka, napaka približka pa je dokazana posebej (`ep-koren`).
»≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; »=« pri zaokroženih vrednostih enako. Naloge s podatkom log α računajo z zaokroženo vrednostjo iz tabele.
Ni v Leanu: zgradba kompleksov in donorski atomi, izkustvo, da se EDTA veže v enem koraku in 1 : 1 (v modelu je to formula kompleksa MY), oblika krivulje pri amoniaku, barve in moč kompleksa
z indikatorjem, da pH 13 ni primeren, značilna trdota izvirov, načini titracije, uporaba v stroki, risba, veljavnost aktivnosti ≈ koncentracije.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option exponentiation.threshold 1000

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_ANAL1.Kompleksometrija

local notation "lg" => Real.logb 10

/-- −log₁₀ x: pH (x = [H₃O⁺]), pOH (x = [OH⁻]), pK (x = K) ali pM (x = [M]). -/
noncomputable def pX (x : ℝ) : ℝ := -Real.logb 10 x

/-- pomozno -/
theorem lg_pot (n : ℤ) : Real.logb 10 ((10 : ℝ) ^ n) = n := by
  rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]

/-- Meji za log₁₀ x iz celih potenc: `10^a < lo^q` in `hi^q' < 10^b`.
pomozno -/
theorem lgint {x t e : ℝ} (lo hi : ℝ) (q q' : ℕ) (a b : ℤ) (h0 : 0 < lo) (hq : 0 < q) (hq' : 0 < q') (A : (10 : ℝ) ^ a < lo ^ q) (B : hi ^ q' < (10 : ℝ) ^ b)
    (T1 : t - e ≤ (a : ℝ) / q) (T2 : (b : ℝ) / q' ≤ t + e) (h1 : lo ≤ x) (h2 : x ≤ hi) : |Real.logb 10 x - t| < e := by
  have hx : 0 < x := h0.trans_le h1
  have k1 := (Real.logb_lt_logb_iff (b := 10) (by norm_num) (zpow_pos (by norm_num) a) (pow_pos hx q)).2 (A.trans_le (pow_le_pow_left₀ h0.le h1 q))
  have k2 := (Real.logb_lt_logb_iff (b := 10) (by norm_num) (pow_pos hx q') (zpow_pos (by norm_num) b)).2 ((pow_le_pow_left₀ hx.le h2 q').trans_lt B)
  rw [lg_pot, Real.logb_pow] at k1 k2
  have m1 : (a : ℝ) / q < Real.logb 10 x := by rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith
  have m2 : Real.logb 10 x < (b : ℝ) / q' := by rw [lt_div_iff₀ (by exact_mod_cast hq')]; linarith
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem pX_iz {x t e : ℝ} (h : |Real.logb 10 x - -t| < e) : |pX x - t| < e := by
  unfold pX; rw [abs_lt] at h ⊢; constructor <;> linarith [h.1, h.2]

/-- pomozno -/
theorem pX_pot (n : ℤ) : pX ((10 : ℝ) ^ n) = -n := by unfold pX; rw [lg_pot]

/-- pomozno -/
theorem pX_iff {h : ℝ} (hh : 0 < h) (x : ℝ) : pX h = x ↔ h = (10 : ℝ) ^ (-x) := by
  unfold pX
  rw [neg_eq_iff_eq_neg, Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hh, eq_comm]

/-- pomozno -/
theorem pX_mul {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX (a * b) = pX a + pX b := by
  unfold pX; rw [Real.logb_mul ha.ne' hb.ne']; ring

/-- pomozno -/
theorem pX_lt {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : pX a < pX b ↔ b < a := by
  unfold pX; rw [neg_lt_neg_iff, Real.logb_lt_logb_iff (by norm_num) hb ha]

/-- pomozno -/
theorem pX_koren {a : ℝ} (ha : 0 < a) : pX √a = 1 / 2 * pX a := by
  have := pX_mul (Real.sqrt_pos.2 ha) (Real.sqrt_pos.2 ha)
  rw [Real.mul_self_sqrt ha.le] at this; linarith

/-- Meji za `10^(−p/q)` iz celih potenc.
pomozno -/
theorem pot (l u : ℝ) (p : ℤ) (q : ℕ) (hq : 0 < q) (hu : 0 ≤ u) (h1 : l ^ q < (10 : ℝ) ^ (-p)) (h2 : (10 : ℝ) ^ (-p) < u ^ q) :
    l < (10 : ℝ) ^ (-((p : ℝ) / q)) ∧ (10 : ℝ) ^ (-((p : ℝ) / q)) < u := by
  have q0 : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  have e : ((10 : ℝ) ^ (-((p : ℝ) / q))) ^ q = (10 : ℝ) ^ (-p) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), show -((p : ℝ) / q) * q = ((-p : ℤ) : ℝ) by push_cast; field_simp, Real.rpow_intCast]
  have y0 : 0 ≤ (10 : ℝ) ^ (-((p : ℝ) / q)) := Real.rpow_nonneg (by norm_num) _
  exact ⟨lt_of_pow_lt_pow_left₀ q y0 (e ▸ h1), lt_of_pow_lt_pow_left₀ q hu (e ▸ h2)⟩

/-- Meji za kvadratni koren.
pomozno -/
theorem kor {l u a : ℝ} (hu : 0 < u) (h1 : l ^ 2 < a) (h2 : a < u ^ 2) : l < √a ∧ √a < u :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hu).2 h2⟩

/-- pomozno -/
theorem lg_deset {x : ℝ} (hx : 0 < x) (y : ℝ) : lg x = y ↔ x = (10 : ℝ) ^ y := by
  rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hx, eq_comm]

/-- pomozno -/
theorem lg_iz (y : ℝ) : lg ((10 : ℝ) ^ y) = y := (lg_deset (by positivity) y).2 rfl

/-- Koncentracija snovi po mešanju V mL raztopine s koncentracijo c in V' mL druge raztopine. -/
noncomputable def zmes (c V V' : ℝ) : ℝ := c * V / (V + V')

/-! ## Konstanta tvorbe -/

/-- Iz `K_f = [ML]/([M][L])` sledi delež vezane kovine `K_f[L]/(1 + K_f[L])`; K_f je natančno določen z ravnotežnimi koncentracijami.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#konstanta-tvorbe
besedilo: »$$K_f = \frac{[\mathrm{ML}]}{[\mathrm{M}]\,[\mathrm{L}]}$$« -/
theorem konstanta_tvorbe (K M L ML : ℝ) (hM : 0 < M) (hL : 0 < L) (hK : 0 < K) : (K = ML / (M * L) ↔ ML = K * M * L) ∧ (K = ML / (M * L) → ML / (M + ML) = K * L / (1 + K * L)) := by
  have a : K = ML / (M * L) ↔ ML = K * M * L := by rw [eq_div_iff (by positivity), mul_assoc, eq_comm]
  refine ⟨a, fun e => ?_⟩
  rw [a.1 e]; field_simp

example := (konstanta_tvorbe 1 1 1 1 one_pos one_pos one_pos).2 (by norm_num)

/-- Pri istih skupnih koncentracijah kovine cM in liganda cL (vezano x) pomeni večja K_f natanko več vezane kovine.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#vecja-konstanta
besedilo: »Večja $K_f$ pomeni, da je pri ravnotežju več kovine vezane« -/
theorem vecja_konstanta (cM cL K K' x x' : ℝ) (h1 : x < cM) (h2 : x < cL) (hx' : 0 < x') (h1' : x' < cM) (h2' : x' < cL)
    (e : K = x / ((cM - x) * (cL - x))) (e' : K' = x' / ((cM - x') * (cL - x'))) : K < K' ↔ x < x' := by
  have key : ∀ u v : ℝ, 0 < u → v < cM → v < cL → u ≤ v → u / ((cM - u) * (cL - u)) ≤ v / ((cM - v) * (cL - v)) := by
    intro u v hu a b l
    have : 0 < (cM - v) * (cL - v) := mul_pos (by linarith) (by linarith)
    exact div_le_div₀ (by linarith) l this (mul_le_mul (by linarith) (by linarith) (by linarith) (by linarith))
  have strog : x < x' → K < K' := by
    intro l
    rw [e, e']
    have p : 0 < (cM - x') * (cL - x') := mul_pos (by linarith) (by linarith)
    exact div_lt_div₀ l (mul_le_mul (by linarith) (by linarith) (by linarith) (by linarith)) hx'.le p
  refine ⟨fun k => ?_, strog⟩
  by_contra hn
  rw [not_lt] at hn
  have := key x' x hx' h1 h2 hn
  rw [← e, ← e'] at this; linarith

example := vecja_konstanta 3 3 (1 / 4) 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem produkt (c : ℕ → ℝ) (L : ℝ) (hL : 0 < L) (hc : ∀ i, 0 < c i) (n : ℕ) : ∏ i ∈ Finset.range n, c (i + 1) / (c i * L) = c n / (c 0 * L ^ n) := by
  induction n with
  | zero => simp [(hc 0).ne']
  | succ n ih =>
    have := hc n; have := hc 0
    rw [Finset.prod_range_succ, ih, pow_succ]; field_simp

/-- Stopenjska in celokupna konstanta: za vsak i ≥ 1 je `[ML_i] = K_i [ML_{i−1}][L]`, celokupna β_n pa da `[ML_n] = β_n [M][L]^n`. (c i je [ML_i], c 0 = [M].)
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#stopenjske
besedilo: »korak $\mathrm{ML}_{i-1} + \mathrm{L} \rightleftharpoons \mathrm{ML}_i$ ima **stopenjsko konstanto** $K_i = \dfrac{[\mathrm{ML}_i]}{[\mathrm{ML}_{i-1}][\mathrm{L}]}$, za celoten proces $\mathrm{M} + n\,\mathrm{L} \rightleftharpoons \mathrm{ML}_n$ pa je **celokupna konstanta** $\beta_n = \dfrac{[\mathrm{ML}_n]}{[\mathrm{M}][\mathrm{L}]^n}$« -/
theorem stopenjske (c K β : ℕ → ℝ) (L : ℝ) (hL : 0 < L) (hc : ∀ i, 0 < c i) (hK : ∀ i, K (i + 1) = c (i + 1) / (c i * L)) (hβ : ∀ n, β n = c n / (c 0 * L ^ n)) :
    (∀ i, c (i + 1) = K (i + 1) * c i * L) ∧ (∀ n, c n = β n * c 0 * L ^ n) ∧ ∀ n, β (n + 1) = β n * K (n + 1) := by
  refine ⟨fun i => ?_, fun n => ?_, fun n => ?_⟩
  · have := hc i; rw [hK]; field_simp
  · have := hc 0; rw [hβ]; field_simp
  · have := hc n; have := hc 0; rw [hβ, hβ, hK, pow_succ]; field_simp

example := stopenjske (fun _ => 1) (fun _ => 1) (fun _ => 1) 1 one_pos (fun _ => one_pos) (fun _ => by norm_num) (fun _ => by norm_num)

/-- Za poljuben n: produkt stopenjskih konstant je celokupna konstanta, ker se vmesne zvrsti krajšajo; logaritmi se seštejejo.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#produkt-stopenjskih
besedilo: »*Trditev:* $\beta_n = K_1 K_2 \cdots K_n$. *Dokaz:* v produktu $\dfrac{[\mathrm{ML}]}{[\mathrm{M}][\mathrm{L}]} \cdot \dfrac{[\mathrm{ML_2}]}{[\mathrm{ML}][\mathrm{L}]} \cdots \dfrac{[\mathrm{ML}_n]}{[\mathrm{ML}_{n-1}][\mathrm{L}]}$ se vmesne zvrsti krajšajo, ostane $\dfrac{[\mathrm{ML}_n]}{[\mathrm{M}][\mathrm{L}]^n} = \beta_n$. Zato je $\log\beta_n = \log K_1 + \cdots + \log K_n$.« -/
theorem produkt_stopenjskih (c K : ℕ → ℝ) (β L : ℝ) (n : ℕ) (hL : 0 < L) (hc : ∀ i, 0 < c i) (hK : ∀ i, K (i + 1) = c (i + 1) / (c i * L)) (hβ : β = c n / (c 0 * L ^ n)) :
    (∏ i ∈ Finset.range n, c (i + 1) / (c i * L)) = c n / (c 0 * L ^ n) ∧ β = ∏ i ∈ Finset.range n, K (i + 1) ∧ lg β = ∑ i ∈ Finset.range n, lg (K (i + 1)) := by
  have a := produkt c L hL hc n
  have b : β = ∏ i ∈ Finset.range n, K (i + 1) := by rw [hβ, ← a]; exact Finset.prod_congr rfl fun i _ => (hK i).symm
  refine ⟨a, b, ?_⟩
  rw [b, Real.logb_prod _ _ fun i _ => ?_]
  rw [hK]; exact (div_pos (hc _) (mul_pos (hc _) hL)).ne'

example := produkt_stopenjskih (fun _ => 1) (fun _ => 1) 1 1 4 one_pos (fun _ => one_pos) (fun _ => by norm_num) (by norm_num)

/-- Preizkus: K₁ = 10⁴ in K₂ = 10³ dasta log β₂ = 7.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#preizkus-beta
besedilo: »$K_1 = 10^4$, $K_2 = 10^3$. Koliko je $\log \beta_2$? *(7: logaritmi se seštejejo« -/
theorem preizkus_beta (M L ML ML2 : ℝ) (hM : 0 < M) (hL : 0 < L) (h1 : 0 < ML) (e1 : (10 : ℝ) ^ 4 = ML / (M * L)) (e2 : (10 : ℝ) ^ 3 = ML2 / (ML * L)) :
    lg (ML2 / (M * L ^ 2)) = lg (10 ^ 4) + lg (10 ^ 3) ∧ lg (ML2 / (M * L ^ 2)) = 7 := by
  have e : ML2 / (M * L ^ 2) = (10 : ℝ) ^ 4 * 10 ^ 3 := by rw [e1, e2]; field_simp
  have a := lg_pot 4; have b := lg_pot 3
  rw [e, Real.logb_mul (by norm_num) (by norm_num)]
  norm_num at a b ⊢; rw [a, b]; norm_num

example := preizkus_beta 1 1 (10 ^ 4) (10 ^ 7) one_pos one_pos (by norm_num) (by norm_num) (by norm_num)

/-! ## EDTA: razmerje 1 : 1 -/

/-- Delci: ogrodje kovine M, ogrodje EDTA Y in naboj q. -/
inductive El | M | Y | q
  deriving DecidableEq

/-- Delec: seznam gradnikov s številom, naboj kot postavka `q`. -/
abbrev Delec := List (El × ℤ)

/-- Skupno število gradnika oziroma skupni naboj na eni strani enačbe. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ :=
  (s.map fun p => p.1 * ((p.2.filter fun k => k.1 = e).map Prod.snd).sum).sum

/-- Enačba je urejena: ohranijo se kovina, EDTA in naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Ion kovine z nabojem z. -/
def Ion (z : ℤ) : Delec := [(.M, 1), (.q, z)]
/-- Popolnoma deprotonirana EDTA, Y⁴⁻. -/
def Y4 : Delec := [(.Y, 1), (.q, -4)]
/-- Kompleks MY z nabojem w. -/
def MY (w : ℤ) : Delec := [(.M, 1), (.Y, 1), (.q, w)]

/-- pomozno -/
theorem ena_ena (z w a b c : ℤ) : Urejena [(a, Ion z), (b, Y4)] [(c, MY w)] ↔ a = c ∧ b = c ∧ c * (w - (z - 4)) = 0 := by
  constructor
  · intro h; have h1 := h .M; have h2 := h .Y; have h3 := h .q
    simp [skupaj, Ion, Y4, MY] at h1 h2 h3
    subst h1 h2; exact ⟨rfl, rfl, by linarith⟩
  · rintro ⟨rfl, rfl, h⟩ e
    cases e <;> simp [skupaj, Ion, Y4, MY] <;> linarith

/-- Ca²⁺ in Al³⁺: pri kompleksu MY so vsi koeficienti enaki, naboj kompleksa je z − 4 (−2 oziroma −1).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#enacbi-edta
besedilo: »$$\mathrm{Ca^{2+} + Y^{4-} \rightleftharpoons CaY^{2-}} \qquad \mathrm{Al^{3+} + Y^{4-} \rightleftharpoons AlY^{-}}$$« -/
theorem enacbi_edta : (∀ w : ℤ, Urejena [(1, Ion 2), (1, Y4)] [(1, MY w)] ↔ w = -2) ∧ (∀ w : ℤ, Urejena [(1, Ion 3), (1, Y4)] [(1, MY w)] ↔ w = -1) := by
  constructor <;> intro w <;> rw [ena_ena] <;> constructor <;> intro h <;> omega

/-- Koeficienta iona in EDTA sta enaka pri vsakem naboju iona z, zato sta pri obsegu reakcije ξ porabljeni množini enaki.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#mnozini-enaki
besedilo: »Ena stopnja pomeni en oster preskok. Iz titracije zato sledi preprosto: $n(\mathrm{M}) = n(\mathrm{EDTA})$.« -/
theorem mnozini_enaki (z w a b c : ℤ) (nM nE ξ : ℝ) (u : Urejena [(a, Ion z), (b, Y4)] [(c, MY w)]) (h1 : nM = a * ξ) (h2 : nE = b * ξ) : nM = nE := by
  obtain ⟨p, q, -⟩ := (ena_ena z w a b c).1 u
  rw [h1, h2, p, q]

example := mnozini_enaki 3 (-1) 1 1 1 2 2 2 ((ena_ena _ _ _ _ _).2 (by norm_num)) (by norm_num) (by norm_num)

/-- Preizkus: 1 mol Fe³⁺ porabi 1 mol EDTA.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#preizkus-zelezo
besedilo: »koliko mol EDTA porabi $1\ \mathrm{mol}$ $\mathrm{Fe^{3+}}$? *(1 mol.« -/
theorem preizkus_zelezo (w a b c : ℤ) (nE ξ : ℝ) (u : Urejena [(a, Ion 3), (b, Y4)] [(c, MY w)]) (h1 : 1 = a * ξ) (h2 : nE = b * ξ) : nE = 1 :=
  (mnozini_enaki 3 w a b c 1 nE ξ u h1 h2).symm

example := preizkus_zelezo (-1) 1 1 1 1 1 ((ena_ena _ _ _ _ _).2 (by norm_num)) (by norm_num) (by norm_num)

/-! ## Delež Y⁴⁻ -/

/-- Ravnotežje petih oblik EDTA pri koncentraciji H⁺ enaki h; Kᵢ so zaporedne kislinske konstante. -/
structure Edta (K1 K2 K3 K4 h h4y h3y h2y hy y : ℝ) : Prop where
  h0 : 0 < h
  y0 : 0 < y
  k1 : 0 < K1
  k2 : 0 < K2
  k3 : 0 < K3
  k4 : 0 < K4
  e1 : K1 * h4y = h * h3y
  e2 : K2 * h3y = h * h2y
  e3 : K3 * h2y = h * hy
  e4 : K4 * hy = h * y

/-- Delež α kot funkcija [H⁺]. -/
noncomputable def alfa (K1 K2 K3 K4 h : ℝ) : ℝ := K1 * K2 * K3 * K4 / (h ^ 4 + K1 * h ^ 3 + K1 * K2 * h ^ 2 + K1 * K2 * K3 * h + K1 * K2 * K3 * K4)

/-- pomozno -/
theorem Edta.oblike {K1 K2 K3 K4 h h4y h3y h2y hy y : ℝ} (s : Edta K1 K2 K3 K4 h h4y h3y h2y hy y) :
    hy = h * y / K4 ∧ h2y = h ^ 2 * y / (K3 * K4) ∧ h3y = h ^ 3 * y / (K2 * K3 * K4) ∧ h4y = h ^ 4 * y / (K1 * K2 * K3 * K4) := by
  obtain ⟨-, -, k1, k2, k3, k4, e1, e2, e3, e4⟩ := s
  have a : hy = h * y / K4 := by rw [eq_div_iff k4.ne']; linarith
  have b : h2y = h ^ 2 * y / (K3 * K4) := by rw [eq_div_iff (by positivity)]; linear_combination K4 * e3 + h * e4
  have c : h3y = h ^ 3 * y / (K2 * K3 * K4) := by rw [eq_div_iff (by positivity)]; linear_combination K3 * K4 * e2 + h * K4 * e3 + h ^ 2 * e4
  exact ⟨a, b, c, by rw [eq_div_iff (by positivity)]; linear_combination K2 * K3 * K4 * e1 + h * K3 * K4 * e2 + h ^ 2 * K4 * e3 + h ^ 3 * e4⟩

/-- pomozno -/
theorem Edta.delez {K1 K2 K3 K4 h h4y h3y h2y hy y : ℝ} (s : Edta K1 K2 K3 K4 h h4y h3y h2y hy y) :
    0 < h4y ∧ 0 < h3y ∧ 0 < h2y ∧ 0 < hy ∧ y / (h4y + h3y + h2y + hy + y) = alfa K1 K2 K3 K4 h := by
  obtain ⟨a, b, c, d⟩ := s.oblike
  have := s.h0; have := s.y0; have := s.k1; have := s.k2; have := s.k3; have := s.k4
  refine ⟨by rw [d]; positivity, by rw [c]; positivity, by rw [b]; positivity, by rw [a]; positivity, ?_⟩
  rw [a, b, c, d, alfa, div_eq_div_iff (by positivity) (by positivity)]; field_simp

/-- Model je izpolnljiv.
pomozno -/
theorem e0 : Edta 1 1 1 1 1 1 1 1 1 1 := ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Delež Y⁴⁻ med vsemi petimi oblikami nevezane EDTA je strogo med 0 in 1.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#delez-definicija
besedilo: »$$\alpha_{\mathrm{Y^{4-}}} = \frac{[\mathrm{Y^{4-}}]}{[\mathrm{EDTA}]'}, \qquad [\mathrm{EDTA}]' = [\mathrm{H_4Y}] + [\mathrm{H_3Y^-}] + [\mathrm{H_2Y^{2-}}] + [\mathrm{HY^{3-}}] + [\mathrm{Y^{4-}}]$$« -/
theorem delez_definicija (K1 K2 K3 K4 h h4y h3y h2y hy y α E : ℝ) (s : Edta K1 K2 K3 K4 h h4y h3y h2y hy y) (hα : α = y / E) (hE : E = h4y + h3y + h2y + hy + y) :
    0 < α ∧ α < 1 ∧ y = α * E := by
  obtain ⟨a, b, c, d, -⟩ := s.delez
  have := s.y0
  have p : 0 < E := by rw [hE]; positivity
  exact ⟨by rw [hα]; positivity, by rw [hα, div_lt_one p, hE]; linarith, by rw [hα]; field_simp⟩

example := delez_definicija _ _ _ _ _ _ _ _ _ _ (1 / 5) 5 e0 (by norm_num) (by norm_num)

/-- Izpeljava: oblike izražene z [Y⁴⁻]; po vstavitvi v vsoto dobimo izraz za α, ki je odvisen samo od [H⁺].
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#delez-izpeljava
besedilo: »Iz njih je $[\mathrm{HY^{3-}}] = \dfrac{[\mathrm{H^+}][\mathrm{Y^{4-}}]}{K_4}$, $[\mathrm{H_2Y^{2-}}] = \dfrac{[\mathrm{H^+}]^2[\mathrm{Y^{4-}}]}{K_3K_4}$ in tako naprej. Vstavimo v vsoto, $[\mathrm{Y^{4-}}]$ se krajša in po množenju s $K_1K_2K_3K_4$ dobimo izraz v razdelku »Bolj natančno«. Delež je odvisen samo od pH« -/
theorem delez_izpeljava (K1 K2 K3 K4 h h4y h3y h2y hy y : ℝ) (s : Edta K1 K2 K3 K4 h h4y h3y h2y hy y) : hy = h * y / K4 ∧ h2y = h ^ 2 * y / (K3 * K4) ∧
    h3y = h ^ 3 * y / (K2 * K3 * K4) ∧ h4y = h ^ 4 * y / (K1 * K2 * K3 * K4) ∧
      y / (h4y + h3y + h2y + hy + y) = K1 * K2 * K3 * K4 / (h ^ 4 + K1 * h ^ 3 + K1 * K2 * h ^ 2 + K1 * K2 * K3 * h + K1 * K2 * K3 * K4) :=
  ⟨s.oblike.1, s.oblike.2.1, s.oblike.2.2.1, s.oblike.2.2.2, s.delez.2.2.2.2⟩

example := delez_izpeljava _ _ _ _ _ _ _ _ _ _ e0

/-- Kislinska konstanta iz pK. -/
noncomputable def iz (p : ℝ) : ℝ := (10 : ℝ) ^ (-p)

/-- Delež Y⁴⁻ pri danem pH s pKₐ iz lekcije (2,00; 2,69; 6,13; 10,37). -/
noncomputable def alfaPH (p : ℝ) : ℝ := alfa (iz 2.00) (iz 2.69) (iz 6.13) (iz 10.37) (iz p)

/-- Obratna vrednost deleža kot vsota potenc števila 10.
pomozno -/
theorem alfa_vsota (p : ℝ) : alfaPH p = 1 / (1 + (10 : ℝ) ^ (10.37 - p) + (10 : ℝ) ^ (16.5 - 2 * p) + (10 : ℝ) ^ (19.19 - 3 * p) + (10 : ℝ) ^ (21.19 - 4 * p)) := by
  have t : (0 : ℝ) < 10 := by norm_num
  have e1 : (10 : ℝ) ^ (10.37 - p) = iz p / iz 10.37 := by unfold iz; rw [← Real.rpow_sub t]; congr 1; ring
  have e2 : (10 : ℝ) ^ (16.5 - 2 * p) = iz p ^ 2 / (iz 6.13 * iz 10.37) := by
    unfold iz; rw [← Real.rpow_natCast, ← Real.rpow_mul t.le, ← Real.rpow_add t, ← Real.rpow_sub t]; congr 1; push_cast; ring
  have e3 : (10 : ℝ) ^ (19.19 - 3 * p) = iz p ^ 3 / (iz 2.69 * iz 6.13 * iz 10.37) := by
    unfold iz; rw [← Real.rpow_natCast, ← Real.rpow_mul t.le, ← Real.rpow_add t, ← Real.rpow_add t, ← Real.rpow_sub t]; congr 1; push_cast; ring
  have e4 : (10 : ℝ) ^ (21.19 - 4 * p) = iz p ^ 4 / (iz 2.00 * iz 2.69 * iz 6.13 * iz 10.37) := by
    unfold iz; rw [← Real.rpow_natCast, ← Real.rpow_mul t.le, ← Real.rpow_add t, ← Real.rpow_add t, ← Real.rpow_add t, ← Real.rpow_sub t]; congr 1; push_cast; linarith
  rw [e1, e2, e3, e4, alfaPH, alfa]
  have h : ∀ q, 0 < iz q := fun q => Real.rpow_pos_of_pos t _
  have := h p; have := h 2.00; have := h 2.69; have := h 6.13; have := h 10.37
  generalize iz p = x at *; generalize iz 2.00 = a at *; generalize iz 2.69 = b at *; generalize iz 6.13 = c at *; generalize iz 10.37 = d at *
  rw [div_eq_div_iff (by positivity) (by positivity)]; field_simp; ring

/-- pomozno -/
theorem p37 : 2.344 < (10 : ℝ) ^ (0.37 : ℝ) ∧ (10 : ℝ) ^ (0.37 : ℝ) < 2.345 := by
  have := pot 2.344 2.345 (-37) 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num); norm_num at this ⊢; exact this
/-- pomozno -/
theorem p50 : 3.162 < (10 : ℝ) ^ (0.50 : ℝ) ∧ (10 : ℝ) ^ (0.50 : ℝ) < 3.163 := by
  have := pot 3.162 3.163 (-1) 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num); norm_num at this ⊢; exact this
/-- pomozno -/
theorem p19 : 1.548 < (10 : ℝ) ^ (0.19 : ℝ) ∧ (10 : ℝ) ^ (0.19 : ℝ) < 1.549 := by
  have := pot 1.548 1.549 (-19) 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num); norm_num at this ⊢; exact this
/-- pomozno -/
theorem p65 : 4.466 < (10 : ℝ) ^ (0.65 : ℝ) ∧ (10 : ℝ) ^ (0.65 : ℝ) < 4.467 := by
  have := pot 4.466 4.467 (-13) 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num); norm_num at this ⊢; exact this

/-- pomozno -/
theorem premik (x : ℝ) (n : ℤ) (y : ℝ) (e : y = x + n) : (10 : ℝ) ^ y = (10 : ℝ) ^ x * (10 : ℝ) ^ n := by
  rw [e, Real.rpow_add (by norm_num), Real.rpow_intCast]

/-- pomozno -/
theorem alfa_cela (p : ℝ) (n : ℤ) (e : p = n) : (alfaPH p)⁻¹ = 1 + (10 : ℝ) ^ (0.37 : ℝ) * (10 : ℝ) ^ (10 - n) + (10 : ℝ) ^ (0.50 : ℝ) * (10 : ℝ) ^ (16 - 2 * n)
    + (10 : ℝ) ^ (0.19 : ℝ) * (10 : ℝ) ^ (19 - 3 * n) + (10 : ℝ) ^ (0.19 : ℝ) * (10 : ℝ) ^ (21 - 4 * n) := by
  rw [alfa_vsota, one_div, inv_inv, premik 0.37 (10 - n) (10.37 - p) (by rw [e]; push_cast; ring), premik 0.50 (16 - 2 * n) (16.5 - 2 * p) (by rw [e]; push_cast; ring),
    premik 0.19 (19 - 3 * n) (19.19 - 3 * p) (by rw [e]; push_cast; ring), premik 0.19 (21 - 4 * n) (21.19 - 4 * p) (by rw [e]; push_cast; ring)]

/-- pomozno -/
theorem obrat {a l u : ℝ} (hl : 0 < l) (h1 : l < a⁻¹) (h2 : a⁻¹ < u) : 1 / u < a ∧ a < 1 / l := by
  have a0 : 0 < a := inv_pos.1 (hl.trans h1)
  constructor
  · rw [one_div]; exact inv_lt_of_inv_lt₀ a0 h2
  · rw [one_div]; exact lt_inv_of_lt_inv₀ hl h1

/-- Meje deležev pri pH 6, 8, 10 in 12.
pomozno -/
theorem a6 : 1.8149e-5 < alfaPH 6 ∧ alfaPH 6 < 1.8157e-5 := by
  have k := alfa_cela 6 6 (by norm_num); have a := p37; have b := p50; have c := p19
  norm_num at k a b c
  have o := obrat (a := alfaPH 6) (l := 55076) (u := 55097) (by norm_num) (by rw [k]; linarith) (by rw [k]; linarith)
  exact ⟨lt_of_le_of_lt (by norm_num) o.1, lt_of_lt_of_le o.2 (by norm_num)⟩
/-- pomozno -/
theorem a8 : 4.1899e-3 < alfaPH 8 ∧ alfaPH 8 < 4.1919e-3 := by
  have k := alfa_cela 8 8 (by norm_num); have a := p37; have b := p50; have c := p19
  norm_num at k a b c
  have o := obrat (a := alfaPH 8) (l := 238.56) (u := 238.665) (by norm_num) (by rw [k]; norm_num; linarith) (by rw [k]; norm_num; linarith)
  exact ⟨lt_of_le_of_lt (by norm_num) o.1, lt_of_lt_of_le o.2 (by norm_num)⟩
/-- pomozno -/
theorem a10 : 0.2989 < alfaPH 10 ∧ alfaPH 10 < 0.29902 := by
  have k := alfa_cela 10 10 (by norm_num); have a := p37; have b := p50; have c := p19
  norm_num at k a b c
  have o := obrat (a := alfaPH 10) (l := 3.3443) (u := 3.3454) (by norm_num) (by rw [k]; norm_num; linarith) (by rw [k]; norm_num; linarith)
  exact ⟨lt_of_le_of_lt (by norm_num) o.1, lt_of_lt_of_le o.2 (by norm_num)⟩
/-- pomozno -/
theorem a12 : 0.977 < alfaPH 12 ∧ alfaPH 12 < 0.9772 := by
  have k := alfa_cela 12 12 (by norm_num); have a := p37; have b := p50; have c := p19
  norm_num at k a b c
  have o := obrat (a := alfaPH 12) (l := 1.0234) (u := 1.0235) (by norm_num) (by rw [k]; norm_num; linarith) (by rw [k]; norm_num; linarith)
  exact ⟨lt_of_le_of_lt (by norm_num) o.1, lt_of_lt_of_le o.2 (by norm_num)⟩

/-- pomozno -/
theorem gm : 5.999 < lg 999000 := by
  have h := lgint (x := 0.999) (t := 0) (e := 0.001) 0.999 0.999 1000 1 (-1) 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) le_rfl le_rfl
  have k := lg_pot 6
  rw [abs_lt] at h
  rw [show (999000 : ℝ) = 0.999 * 10 ^ (6 : ℤ) by norm_num, Real.logb_mul (by norm_num) (by norm_num), k]; push_cast; linarith [h.1]

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem g6 {x : ℝ} (h1 : (1.8149e-5 : ℝ) ≤ x) (h2 : x ≤ (1.8157e-5 : ℝ)) : |Real.logb 10 x - (-4.74)| < 0.005 := lgint (1.8149e-5) (1.8157e-5) 31 19 (-147) (-90) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem g8 {x : ℝ} (h1 : (4.1899e-3 : ℝ) ≤ x) (h2 : x ≤ (4.1919e-3 : ℝ)) : |Real.logb 10 x - (-2.38)| < 0.005 := lgint (4.1899e-3) (4.1919e-3) 13 8 (-31) (-19) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem g10 {x : ℝ} (h1 : (0.2989 : ℝ) ≤ x) (h2 : x ≤ (0.29902 : ℝ)) : |Real.logb 10 x - (-0.52)| < 0.005 := lgint (0.2989) (0.29902) 40 21 (-21) (-11) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem g12 {x : ℝ} (h1 : (0.977 : ℝ) ≤ x) (h2 : x ≤ (0.9772 : ℝ)) : |Real.logb 10 x - (-0.01)| < 0.005 := lgint (0.977) (0.9772) 67 100 (-1) (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- Tabela α: vrstici pH 6 in 8, izračunani iz štirih pKₐ.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#tabela-6
besedilo: »$1{,}8 \cdot 10^{-5}$ | $-4{,}74$« -/
theorem tabela_6 : |alfaPH 6 - 1.8e-5| < 0.05e-5 ∧ |lg (alfaPH 6) - (-4.74)| < 0.005 :=
  ⟨by rw [abs_lt]; constructor <;> linarith [a6.1, a6.2], g6 a6.1.le a6.2.le⟩

/-- Tabela α, vrstica pH 8.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#tabela-8
besedilo: »$4{,}2 \cdot 10^{-3}$ | $-2{,}38$« -/
theorem tabela_8 : |alfaPH 8 - 4.2e-3| < 0.05e-3 ∧ |lg (alfaPH 8) - (-2.38)| < 0.005 :=
  ⟨by rw [abs_lt]; constructor <;> linarith [a8.1, a8.2], g8 a8.1.le a8.2.le⟩

/-- Tabela α, vrstici pH 10 in pH 12: pri pH 12 je skoraj vsa EDTA (nad 97 %) v obliki Y⁴⁻, pri drugih pH iz tabele manj kot tretjina.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#tabela-12
besedilo: »pri katerem pH iz tabele je skoraj vsa EDTA v obliki $\mathrm{Y^{4-}}$? *(Pri 12.« -/
theorem tabela_12 : (|alfaPH 10 - 0.30| < 0.005 ∧ |lg (alfaPH 10) - (-0.52)| < 0.005) ∧ (|alfaPH 12 - 0.98| < 0.005 ∧ |lg (alfaPH 12) - (-0.01)| < 0.005) ∧ 0.97 < alfaPH 12 ∧
    alfaPH 6 < 1 / 3 ∧ alfaPH 8 < 1 / 3 ∧ alfaPH 10 < 1 / 3 := by
  have a := a6; have b := a8; have c := a10; have d := a12
  exact ⟨⟨by rw [abs_lt]; constructor <;> linarith, g10 c.1.le c.2.le⟩, ⟨by rw [abs_lt]; constructor <;> linarith, g12 d.1.le d.2.le⟩, by linarith,
    by linarith [a.2], by linarith [b.2], by linarith [c.2]⟩

/-- pomozno -/
theorem alfa_pada {K1 K2 K3 K4 h h' : ℝ} (k1 : 0 < K1) (k2 : 0 < K2) (k3 : 0 < K3) (k4 : 0 < K4) (h0 : 0 < h) (l : h < h') :
    0 < alfa K1 K2 K3 K4 h' ∧ alfa K1 K2 K3 K4 h' < alfa K1 K2 K3 K4 h ∧ alfa K1 K2 K3 K4 h < 1 := by
  have h1 : 0 < h' := h0.trans l
  unfold alfa
  refine ⟨by positivity, div_lt_div_of_pos_left (by positivity) (by positivity) (by gcongr), ?_⟩
  rw [div_lt_one (by positivity)]
  have : 0 < h ^ 4 + K1 * h ^ 3 + K1 * K2 * h ^ 2 + K1 * K2 * K3 * h := by positivity
  linarith

/-- Pri večji [H⁺] (bolj kisla raztopina) je delež Y⁴⁻ strogo manjši.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kislost-delez
besedilo: »Bolj kisla kot je raztopina, manj $\mathrm{Y^{4-}}$ je na voljo« -/
theorem kislost_delez (K1 K2 K3 K4 h h' : ℝ) (k1 : 0 < K1) (k2 : 0 < K2) (k3 : 0 < K3) (k4 : 0 < K4) (h0 : 0 < h) (l : h < h') :
    alfa K1 K2 K3 K4 h' < alfa K1 K2 K3 K4 h := (alfa_pada k1 k2 k3 k4 h0 l).2.1

example := kislost_delez 1 1 1 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogojna konstanta -/

/-- pomozno -/
theorem pogojna {Kf α M E MY Y : ℝ} (hM : 0 < M) (hE : 0 < E) (hα : 0 < α) (hMY : 0 < MY) (hY : Y = α * E) (e : Kf = MY / (M * Y)) :
    0 < Kf ∧ MY / (M * E) = α * Kf ∧ lg (MY / (M * E)) = lg Kf + lg α := by
  have k : 0 < Kf := by rw [e, hY]; positivity
  have a : MY / (M * E) = α * Kf := by rw [e, hY]; field_simp
  exact ⟨k, a, by rw [a, Real.logb_mul hα.ne' k.ne', add_comm]⟩

/-- Pogojna konstanta `K'_f = [MY]/([M][EDTA]')` je α·K_f, v logaritmih vsota.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#pogojna-konstanta
besedilo: »$$K'_f = \alpha_{\mathrm{Y^{4-}}} \cdot K_f \qquad \log K'_f = \log K_f + \log \alpha_{\mathrm{Y^{4-}}}$$« -/
theorem pogojna_konstanta (Kf K' α M E MY Y : ℝ) (hM : 0 < M) (hE : 0 < E) (hα : 0 < α) (hMY : 0 < MY) (hY : α = Y / E) (e : Kf = MY / (M * Y)) (e' : K' = MY / (M * E)) :
    K' = α * Kf ∧ lg K' = lg Kf + lg α := by
  have k := pogojna hM hE hα hMY (by rw [hY]; field_simp) e
  rw [e']; exact k.2

example := pogojna_konstanta 2 1 (1 / 2) 1 2 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Izpeljava K'_f = αK_f; ker α strogo pada z [H⁺], je K'_f enaka pri dveh vrednostih [H⁺] le, če sta ti enaki (stalen pH).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#pogojna-izpeljava
besedilo: »$[\mathrm{Y^{4-}}] = \alpha_{\mathrm{Y^{4-}}}[\mathrm{EDTA}]'$ vstavimo v $K_f$ in dobimo $\dfrac{[\mathrm{MY}]}{[\mathrm{M}][\mathrm{EDTA}]'} = \alpha_{\mathrm{Y^{4-}}}K_f = K'_f$. Pogojna konstanta je konstantna le, dokler je pH stalen« -/
theorem pogojna_izpeljava (Kf α M E MY Y : ℝ) (hM : 0 < M) (hE : 0 < E) (hα : 0 < α) (hMY : 0 < MY) (hY : Y = α * E) (e : Kf = MY / (M * Y))
    (K1 K2 K3 K4 h h' : ℝ) (k1 : 0 < K1) (k2 : 0 < K2) (k3 : 0 < K3) (k4 : 0 < K4) (h0 : 0 < h) (h0' : 0 < h') :
    MY / (M * E) = α * Kf ∧ (alfa K1 K2 K3 K4 h * Kf = alfa K1 K2 K3 K4 h' * Kf ↔ h = h') := by
  have k := pogojna hM hE hα hMY hY e
  refine ⟨k.2.1, fun q => ?_, fun q => by rw [q]⟩
  have q2 := mul_right_cancel₀ k.1.ne' q
  rcases lt_trichotomy h h' with l | l | l
  · have := (alfa_pada k1 k2 k3 k4 h0 l).2.1; linarith
  · exact l
  · have := (alfa_pada k1 k2 k3 k4 h0' l).2.1; linarith

example := pogojna_izpeljava 2 (1 / 2) 1 2 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) 1 1 1 1 1 2
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Ekvivalentna točka in pogoj za titracijo -/

/-- Ravnotežje pri titraciji kovine (skupno cM) z EDTA (skupno cE) s pogojno konstanto K: `[MY] = K[M][EDTA]'`, ohranitev kovine in EDTA. -/
structure Tit (K cM cE M E MY : ℝ) : Prop where
  hM : 0 < M
  hE : 0 ≤ E
  k : MY = K * M * E
  kov : M + MY = cM
  edta : E + MY = cE

/-- pomozno -/
theorem Tit.meje {K cM cE M E MY K1 K2 lo hi : ℝ} (t : Tit K cM cE M E MY) (k0 : 0 < K1) (k1 : K1 < K) (k2 : K < K2) (l0 : 0 < lo) (a : K2 * lo * (cE - cM + lo) < cM - lo)
    (h0 : 0 ≤ cE - cM + hi) (b : cM - hi < K1 * hi * (cE - cM + hi)) (hh : 0 < hi) : lo < M ∧ M < hi := by
  have e : K * M * E = cM - M := by linarith [t.k, t.kov]
  have eE : E = cE - cM + M := by linarith [t.kov, t.edta]
  have K0 : 0 < K := k0.trans k1
  constructor <;> by_contra hn <;> rw [not_lt] at hn
  · have h1 : K * M * E ≤ K2 * lo * (cE - cM + lo) :=
      mul_le_mul (mul_le_mul k2.le hn t.hM.le (K0.trans k2).le) (by linarith) t.hE (mul_pos (K0.trans k2) l0).le
    linarith
  · have h1 : K1 * hi * (cE - cM + hi) ≤ K * M * E := mul_le_mul (mul_le_mul k1.le hn hh.le K0.le) (by linarith) h0 (mul_pos K0 t.hM).le
    linarith

/-- Rešitev ravnotežja (obstaja po izreku o vmesni vrednosti). -/
noncomputable def Mr (K cM cE : ℝ) : ℝ := Classical.epsilon fun M => 0 < M ∧ K * M * (cE - cM + M) = cM - M

/-- pomozno -/
theorem tit0 {K cM cE : ℝ} (hK : 0 < K) (h1 : 0 < cM) (h2 : 0 ≤ cE) : Tit K cM cE (Mr K cM cE) (cE - cM + Mr K cM cE) (cM - Mr K cM cE) := by
  have hc : ContinuousOn (fun M => K * M * (cE - cM + M) - (cM - M)) (Set.Icc 0 cM) := by fun_prop
  obtain ⟨x, hx, e⟩ := intermediate_value_Icc h1.le hc (show (0 : ℝ) ∈ _ from ⟨by simp; linarith, by simp; positivity⟩)
  have x0 : 0 < x := lt_of_le_of_ne hx.1 (by rintro rfl; simp at e; linarith)
  have q : 0 < Mr K cM cE ∧ K * Mr K cM cE * (cE - cM + Mr K cM cE) = cM - Mr K cM cE :=
    Classical.epsilon_spec (p := fun M => 0 < M ∧ K * M * (cE - cM + M) = cM - M) ⟨x, x0, by simpa [sub_eq_zero] using e⟩
  generalize Mr K cM cE = M at *
  refine ⟨q.1, ?_, q.2.symm, by ring, by ring⟩
  by_contra hn
  rw [not_le] at hn
  have := mul_neg_of_pos_of_neg (mul_pos hK q.1) hn
  linarith

/-- pomozno -/
theorem koren_ep {K c M : ℝ} (hc : 0 < c) (hM : 0 < M) (e : K = c / M ^ 2) : 0 < K ∧ M = √(c / K) ∧ M / c = 1 / √(c * K) ∧ (1 / √(c * K) ≤ 1.0e-3 ↔ 1.0e6 ≤ c * K) ∧
    (1.0e6 ≤ c * K ↔ 6 ≤ lg (c * K)) := by
  have hK : 0 < K := by rw [e]; positivity
  have a : c / K = M ^ 2 := by rw [e]; field_simp
  have b : c * K = (c / M) ^ 2 := by rw [e]; field_simp
  have p : 0 < c / M := div_pos hc hM
  have s6 := (Real.le_logb_iff_rpow_le (b := 10) (x := 6) (by norm_num) (mul_pos hc hK)).symm
  refine ⟨hK, by rw [a, Real.sqrt_sq hM.le], by rw [b, Real.sqrt_sq p.le, one_div_div], ?_, by norm_num at s6 ⊢; exact s6⟩
  rw [b, Real.sqrt_sq p.le, div_le_iff₀ p]
  constructor
  · intro h; have : (1000 : ℝ) ≤ c / M := by linarith
    nlinarith
  · intro h; have : (1000 : ℝ) ≤ c / M := le_of_not_gt fun k => by nlinarith
    linarith

/-- Pogoj za titracijo: iz [M] = [EDTA]' in [MY] = c (približek lekcije) sledi [M] = √(c/K'), delež proste kovine pa je največ 0,1 % natanko pri log(cK') ≥ 6.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#pogoj-izpeljava
besedilo: »Vstavimo v $K'_f$: $K'_f = c/[\mathrm{M}]^2$, torej $[\mathrm{M}] = \sqrt{c/K'_f}$. Če zahtevamo, da ostane prostega največ $0{,}1\ \%$ kovine, mora biti $\dfrac{[\mathrm{M}]}{c} = \dfrac{1}{\sqrt{c\,K'_f}} \leq 10^{-3}$« -/
theorem pogoj_izpeljava (K' c M E MY : ℝ) (hc : 0 < c) (hM : 0 < M) (h1 : M = E) (h2 : MY = c) (e : K' = MY / (M * E)) :
    K' = c / M ^ 2 ∧ M = √(c / K') ∧ M / c = 1 / √(c * K') ∧ (M / c ≤ 1.0e-3 ↔ 1 / √(c * K') ≤ 1.0e-3) := by
  have a : K' = c / M ^ 2 := by rw [e, h2, ← h1, sq]
  have k := koren_ep hc hM a
  exact ⟨a, k.2.1, k.2.2.1, by rw [k.2.2.1]⟩

example := pogoj_izpeljava 1 1 1 1 1 one_pos one_pos rfl rfl (by norm_num)

/-- pomozno -/
theorem tocno {K c M E MY : ℝ} (t : Tit K c c M E MY) : M = E ∧ MY = c - M ∧ K * M ^ 2 = c - M := by
  have e1 : M = E := by linarith [t.kov, t.edta]
  have e2 : MY = c - M := by linarith [t.kov]
  exact ⟨e1, e2, by rw [← e2, t.k, ← e1]; ring⟩

/-- Pogoj log(cK') ≥ 6 brez približka [MY] ≈ c: v natančnem ravnotežju v EP ostane pri njem manj kot 0,1 % proste kovine, in če ostane največ 0,1 %, je cK' ≥ 999 000 (log vsaj 5,999).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#pogoj-sest
besedilo: »$$\log(c\,K'_f) \geq 6.$$« -/
theorem pogoj_sest (K c M E MY : ℝ) (hc : 0 < c) (hK : 0 < K) (t : Tit K c c M E MY) : (6 ≤ lg (c * K) → M / c < 1.0e-3) ∧ (M / c ≤ 1.0e-3 → 999000 ≤ c * K ∧ 5.999 < lg (c * K)) := by
  obtain ⟨-, -, e⟩ := tocno t
  have hM := t.hM
  have p := mul_pos hc hK
  constructor
  · intro h
    have h6 : (1000000 : ℝ) ≤ c * K := by
      have := (Real.le_logb_iff_rpow_le (b := 10) (x := 6) (by norm_num) p).1 h
      norm_num at this; exact this
    rw [div_lt_iff₀ hc]
    by_contra hn
    rw [not_lt] at hn
    have h1 : c ^ 2 ≤ 1000000 * M ^ 2 := by nlinarith
    have h2 : 1000000 * M ^ 2 ≤ c * K * M ^ 2 := by gcongr
    have h3 : c * K * M ^ 2 = c * (c - M) := by rw [mul_assoc, e]
    nlinarith [mul_pos hc hM]
  · intro h
    rw [div_le_iff₀ hc] at h
    have h1 : c * K * M ^ 2 = c * (c - M) := by rw [mul_assoc, e]
    have h2 : 0.999 * c ^ 2 ≤ c * K * M ^ 2 := by rw [h1]; nlinarith
    have h3 : M ^ 2 ≤ 1.0e-6 * c ^ 2 := by nlinarith
    have h4 : 999000 ≤ c * K := by
      by_contra hn
      rw [not_le] at hn
      have : c * K * M ^ 2 < 999000 * M ^ 2 := by gcongr
      nlinarith
    refine ⟨h4, lt_of_lt_of_le gm (Real.logb_le_logb_of_le (by norm_num) (by norm_num) h4)⟩

example := (pogoj_sest 1 1 _ _ _ one_pos one_pos (tit0 one_pos one_pos zero_le_one))

/-- Pri c = 0,01 mol/L je pogoj log(cK') ≥ 6 enakovreden log K' ≥ 8.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#meja-osem
besedilo: »Za raztopine s $c \approx 0{,}01\ \mathrm{mol/L}$ to pomeni približno $\log K'_f \geq 8$.« -/
theorem meja_osem (K : ℝ) (hK : 0 < K) : 6 ≤ lg (0.01 * K) ↔ 8 ≤ lg K := by
  have : lg (0.01 : ℝ) = -2 := by have := lg_pot (-2); norm_num at this ⊢; exact this
  rw [Real.logb_mul (by norm_num) hK.ne', this]; constructor <;> intro h <;> linarith

example := meja_osem 1 one_pos

/-- Magnezij: pri pH 8 je log K' = 6,41 pod mejo, pri pH 10 8,27 nad njo (z log α iz tabele; prave vrednosti iz pKₐ se ujemajo na dve decimalki). Šibkejši kompleks (K₁ < K_f)
doseže isto pogojno konstanto šele pri višjem pH.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#premisli-magnezij
besedilo: »Ni: $\log K'_f = 8{,}79 - 2{,}38 = 6{,}41$, kar je pod mejo 8. Pri $\mathrm{pH}\ 10$ je $8{,}79 - 0{,}52 = 8{,}27$ in titracija uspe. Šibkejši kompleks potrebuje bolj bazično raztopino.« -/
theorem premisli_magnezij (Kf : ℝ) (hK : 0 < Kf) (h : lg Kf = 8.79) : (8.79 - 2.38 : ℝ) = 6.41 ∧ |lg (alfaPH 8 * Kf) - 6.41| < 0.005 ∧ lg (alfaPH 8 * Kf) < 8 ∧
    (8.79 - 0.52 : ℝ) = 8.27 ∧ |lg (alfaPH 10 * Kf) - 8.27| < 0.005 ∧ 8 < lg (alfaPH 10 * Kf) ∧
      ∀ K1 p p1, 0 < K1 → K1 < Kf → alfaPH p1 * K1 = alfaPH p * Kf → p < p1 := by
  have a := g8 a8.1.le a8.2.le; have b := g10 a10.1.le a10.2.le
  have a0 : 0 < alfaPH 8 := lt_trans (by norm_num) a8.1
  have b0 : 0 < alfaPH 10 := lt_trans (by norm_num) a10.1
  rw [abs_lt] at a b
  rw [Real.logb_mul a0.ne' hK.ne', Real.logb_mul b0.ne' hK.ne', h]
  refine ⟨by norm_num, ?_, by linarith [a.2], by norm_num, ?_, by linarith [b.1], fun K1 p p1 h1 l e => ?_⟩ 
  · rw [abs_lt]; constructor <;> linarith [a.1, a.2]
  · rw [abs_lt]; constructor <;> linarith [b.1, b.2]
  · by_contra hn
    rw [not_lt] at hn
    have t : (1 : ℝ) < 10 := by norm_num
    have m := fun (x y : ℝ) => alfa_pada (h := x) (h' := y) (K1 := iz 2.00) (K2 := iz 2.69) (K3 := iz 6.13) (K4 := iz 10.37) (Real.rpow_pos_of_pos (by norm_num) _) (Real.rpow_pos_of_pos (by norm_num) _)
      (Real.rpow_pos_of_pos (by norm_num) _) (Real.rpow_pos_of_pos (by norm_num) _)
    have g : 0 < alfaPH p1 ∧ alfaPH p1 ≤ alfaPH p := by
      rcases hn.eq_or_lt with q | q
      · rw [q]; exact ⟨(m _ _ (Real.rpow_pos_of_pos (by norm_num) (-(p + 1))) (Real.rpow_lt_rpow_of_exponent_lt t (show -(p + 1) < -p by linarith))).1, le_rfl⟩
      · have w := m _ _ (Real.rpow_pos_of_pos (by norm_num) (-p)) (Real.rpow_lt_rpow_of_exponent_lt t (show -p < -p1 by linarith))
        exact ⟨w.1, w.2.1.le⟩
    have : alfaPH p1 * K1 < alfaPH p * Kf := by
      calc alfaPH p1 * K1 ≤ alfaPH p * K1 := mul_le_mul_of_nonneg_right g.2 h1.le
        _ < _ := mul_lt_mul_of_pos_left l (g.1.trans_le g.2)
    linarith

example := premisli_magnezij ((10 : ℝ) ^ (8.79 : ℝ)) (by positivity) (lg_iz _)

/-! ## Primera 1 in 2 -/

/-- Koncentracija kovine iz porabe EDTA (razmerje 1 : 1 iz ohranitve gradnikov).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p1-formula
besedilo: »$n(\mathrm{M}) = n(\mathrm{EDTA}) = c(\mathrm{EDTA}) \cdot V(\mathrm{EDTA})$, $\quad c(\mathrm{M}) = \dfrac{n(\mathrm{M})}{V(\text{vzorec})}$« -/
theorem p1_formula (z w a b c : ℤ) (nM nE ξ cE VE cM V : ℝ) (hV : V ≠ 0) (u : Urejena [(a, Ion z), (b, Y4)] [(c, MY w)]) (h1 : nM = a * ξ) (h2 : nE = b * ξ)
    (h3 : nE = cE * VE) (h4 : nM = cM * V) : nM = nE ∧ nM = cE * VE ∧ cM = nM / V := by
  have k := mnozini_enaki z w a b c nM nE ξ u h1 h2
  exact ⟨k, k.trans h3, by rw [h4]; field_simp⟩

example := p1_formula 2 (-2) 1 1 1 1 1 1 1 1 1 1 one_ne_zero ((ena_ena _ _ _ _ _).2 (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Množina EDTA v 14,60 mL; mL · mol/L = mmol.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p1-mnozina
besedilo: »Množina EDTA: $0{,}01000 \cdot 14{,}60 = 0{,}1460$, torej $0{,}1460\ \mathrm{mmol}$ (mol/L krat mL da mmol).« -/
theorem p1_mnozina (n : ℝ) (h : n = 0.01000 * (14.60 * 0.001)) : (0.01000 * 14.60 : ℝ) = 0.1460 ∧ n * 1000 = 0.1460 := by subst h; norm_num

example := p1_mnozina _ rfl

/-- Skupna koncentracija Ca in Mg iz 1 : 1.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p1-koncentracija
besedilo: »Koncentracija: $\dfrac{0{,}1460}{50{,}00} = 0{,}002920$, torej $0{,}002920\ \mathrm{mol/L}$.« -/
theorem p1_koncentracija (cM : ℝ) (h : cM * 50.00 = 0.01000 * 14.60) : cM = 0.1460 / 50.00 ∧ cM = 0.002920 ∧ cM * 1000 = 2.920 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num at h ⊢ <;> linarith

example := p1_koncentracija 0.00292 (by norm_num)

/-- pomozno -/
theorem lgK {Kf α x y : ℝ} (hK : 0 < Kf) (hα : 0 < α) (h1 : lg Kf = x) (h2 : lg α = y) : lg (α * Kf) = x + y := by rw [Real.logb_mul hα.ne' hK.ne', h1, h2, add_comm]

/-- Zveza v primeru 2 za vsak pH, pri katerem je [H⁺] = h.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p2-formula
besedilo: »$\log K'_f = \log K_f + \log \alpha_{\mathrm{Y^{4-}}}$« -/
theorem p2_formula (Kf K1 K2 K3 K4 h : ℝ) (hK : 0 < Kf) (k1 : 0 < K1) (k2 : 0 < K2) (k3 : 0 < K3) (k4 : 0 < K4) (h0 : 0 < h) :
    lg (alfa K1 K2 K3 K4 h * Kf) = lg Kf + lg (alfa K1 K2 K3 K4 h) := by
  have a : 0 < alfa K1 K2 K3 K4 h := by unfold alfa; positivity
  rw [Real.logb_mul a.ne' hK.ne', add_comm]

example := p2_formula 1 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos one_pos

/-- Kalcij pri pH 10: log K' = 10,13, nad mejo 8; delež Y⁴⁻ je med 0,29 in 1/3. Tudi z α iz pKₐ je log K' = 10,13 (na dve mesti).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p2-ph10
besedilo: »Pri $\mathrm{pH}\ 10$: $10{,}65 - 0{,}52 = 10{,}13$. To je nad mejo, ker je skoraj tretjina EDTA prosta $\mathrm{Y^{4-}}$.« -/
theorem p2_ph10 (Kf α : ℝ) (hK : 0 < Kf) (hα : 0 < α) (h1 : lg Kf = 10.65) (h2 : lg α = -0.52) : lg (α * Kf) = 10.65 - 0.52 ∧ lg (α * Kf) = 10.13 ∧ 8 ≤ lg (α * Kf) ∧
    0.29 < alfaPH 10 ∧ alfaPH 10 < 1 / 3 ∧ |lg (alfaPH 10 * Kf) - 10.13| < 0.005 := by
  have k := lgK hK hα h1 h2
  have b := g10 a10.1.le a10.2.le
  have q := lgK hK (lt_trans (by norm_num) a10.1) h1 (rfl : lg (alfaPH 10) = _)
  refine ⟨by rw [k]; ring, by rw [k]; norm_num, by rw [k]; norm_num, by linarith [a10.1], by linarith [a10.2], ?_⟩
  rw [q]; rw [abs_lt] at b ⊢; constructor <;> linarith [b.1, b.2]

example := p2_ph10 ((10 : ℝ) ^ (10.65 : ℝ)) ((10 : ℝ) ^ (-0.52 : ℝ)) (by positivity) (by positivity) (lg_iz _) (lg_iz _)

/-- Kalcij pri pH 6: log K' = 5,91 (pod 8), K' je več kot 10⁴-krat manjša od K_f.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p2-ph6
besedilo: »Pri $\mathrm{pH}\ 6$: $10{,}65 - 4{,}74 = 5{,}91$. Protoni zasedejo skoraj ves ligand, zato je efektivna konstanta več kot desettisočkrat manjša.« -/
theorem p2_ph6 (Kf α : ℝ) (hK : 0 < Kf) (hα : 0 < α) (h1 : lg Kf = 10.65) (h2 : lg α = -4.74) : lg (α * Kf) = 10.65 - 4.74 ∧ lg (α * Kf) = 5.91 ∧ lg (α * Kf) < 8 ∧
    alfaPH 6 < 0.0001 ∧ 10000 * (α * Kf) < Kf := by
  have k := lgK hK hα h1 h2
  refine ⟨by rw [k]; ring, by rw [k]; norm_num, by rw [k]; norm_num, by linarith [a6.2], ?_⟩
  have : α < 1 / 10000 := by
    rw [(lg_deset hα _).1 h2]
    calc (10 : ℝ) ^ (-4.74 : ℝ) < (10 : ℝ) ^ (-4 : ℝ) := Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)
      _ = 1 / 10000 := by rw [Real.rpow_neg (by norm_num)]; norm_num
  nlinarith

example := p2_ph6 ((10 : ℝ) ^ (10.65 : ℝ)) ((10 : ℝ) ^ (-4.74 : ℝ)) (by positivity) (by positivity) (lg_iz _) (lg_iz _)

/-- Razlika log K' je 4,22: pogojni konstanti se razlikujeta za več kot faktor 10⁴.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p2-primerjava
besedilo: »Primerjava: $10{,}13 - 5{,}91 = 4{,}22$, pogojni konstanti se razlikujeta za več kot štiri velikostne razrede.« -/
theorem p2_primerjava (K K' : ℝ) (hK : 0 < K) (hK' : 0 < K') (h1 : lg K = 10.13) (h2 : lg K' = 5.91) : lg K - lg K' = 4.22 ∧ 10000 < K / K' := by
  have e : lg (K / K') = 4.22 := by rw [Real.logb_div hK.ne' hK'.ne', h1, h2]; norm_num
  refine ⟨by rw [h1, h2]; norm_num, ?_⟩
  rw [(lg_deset (div_pos hK hK') _).1 e]
  calc (10000 : ℝ) = (10 : ℝ) ^ (4 : ℝ) := by norm_num
    _ < (10 : ℝ) ^ (4.22 : ℝ) := Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)

example := p2_primerjava ((10 : ℝ) ^ (10.13 : ℝ)) ((10 : ℝ) ^ (5.91 : ℝ)) (by positivity) (by positivity) (lg_iz _) (lg_iz _)

/-! ## Primer 3 -/

/-- Obrazci dveh titracij: pri pH 10 se titrirata oba iona, pri 12,5 le kalcij (`h2`), topnost omeji [Mg²⁺].
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p3-formula
besedilo: »$c(\mathrm{Ca}+\mathrm{Mg}) = \dfrac{c(\mathrm{EDTA})\, V_{10}}{V(\text{vzorec})}$, $\quad c(\mathrm{Ca}) = \dfrac{c(\mathrm{EDTA})\, V_{12{,}5}}{V(\text{vzorec})}$, $\quad c(\mathrm{Mg}) = c(\mathrm{Ca}+\mathrm{Mg}) - c(\mathrm{Ca})$, $\quad \gamma = c \cdot M$, $\quad [\mathrm{Mg^{2+}}] = \dfrac{K_{sp}}{[\mathrm{OH^-}]^2}$« -/
theorem p3_formula (cE V10 V12 V cCa cMg M γ Ksp oh mg : ℝ) (hV : 0 < V) (ho : 0 < oh) (h1 : (cCa + cMg) * V = cE * V10) (h2 : cCa * V = cE * V12) (hγ : γ * V = cCa * V * M)
    (hs : Ksp = mg * oh ^ 2) : cCa + cMg = cE * V10 / V ∧ cCa = cE * V12 / V ∧ cMg = cE * V10 / V - cE * V12 / V ∧ γ = cCa * M ∧ mg = Ksp / oh ^ 2 := by
  have a : cCa + cMg = cE * V10 / V := by rw [eq_div_iff hV.ne', h1]
  have b : cCa = cE * V12 / V := by rw [eq_div_iff hV.ne', h2]
  exact ⟨a, b, by linarith, mul_right_cancel₀ hV.ne' (by rw [hγ]; ring), by rw [hs]; field_simp⟩

example := p3_formula 1 2 1 1 1 1 1 1 1 1 1 one_pos one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem p3 {cCa cMg : ℝ} (h1 : (cCa + cMg) * 100.0 = 0.01000 * 18.40) (h2 : cCa * 100.0 = 0.01000 * 13.10) : cCa * 1000 = 1.310 ∧ cMg * 1000 = 0.530 := by
  constructor <;> norm_num at h1 h2 ⊢ <;> linarith

/-- Skupna koncentracija Ca in Mg (mmol/L).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p3-skupaj
besedilo: »Skupaj: $0{,}01000 \cdot 18{,}40 = 0{,}1840$, torej $0{,}1840\ \mathrm{mmol}$ v $0{,}1000\ \mathrm{L}$, kar je $1{,}840\ \mathrm{mmol/L}$.« -/
theorem p3_skupaj (c : ℝ) (h1 : c * 100.0 = 0.01000 * 18.40) : (0.01000 * 18.40 : ℝ) = 0.1840 ∧ 0.1840 / 0.1000 = (1.840 : ℝ) ∧ c * 1000 = 1.840 := by
  refine ⟨by norm_num, by norm_num, ?_⟩; norm_num at h1 ⊢; linarith

example := p3_skupaj 0.00184 (by norm_num)

/-- Kalcij iz titracije pri pH 12,5 (magnezij je oborjen, titrira se le kalcij: `h2`).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p3-kalcij
besedilo: »druga titracija zajame le kalcij: $0{,}01000 \cdot 13{,}10 = 0{,}1310$, torej $1{,}310\ \mathrm{mmol/L}$« -/
theorem p3_kalcij (cCa : ℝ) (h2 : cCa * 100.0 = 0.01000 * 13.10) : (0.01000 * 13.10 : ℝ) = 0.1310 ∧ cCa * 1000 = 1.310 := by
  refine ⟨by norm_num, ?_⟩; norm_num at h2 ⊢; linarith

example := p3_kalcij 0.00131 (by norm_num)

/-- Masna koncentracija kalcija, na dve decimalki 52,50 mg/L.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p3-masa-ca
besedilo: »Kalcij v mg/L: $1{,}310 \cdot 40{,}08 \approx 52{,}50$, torej $\gamma(\mathrm{Ca}) \approx 52{,}50\ \mathrm{mg/L}$.« -/
theorem p3_masa_ca (cCa γ : ℝ) (h2 : cCa * 100.0 = 0.01000 * 13.10) (hγ : γ = cCa * 1000 * 40.08) : γ = 1.310 * 40.08 ∧ |γ - 52.50| < 0.005 := by
  have k : cCa * 1000 = 1.310 := (p3_kalcij cCa h2).2
  rw [hγ, k]; norm_num [abs_lt]

example := p3_masa_ca 0.00131 (1.31 * 40.08) (by norm_num) (by norm_num)

/-- Magnezij iz razlike obeh titracij.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p3-magnezij
besedilo: »Magnezij iz razlike: $1{,}840 - 1{,}310 = 0{,}530$, torej $0{,}530\ \mathrm{mmol/L}$.« -/
theorem p3_magnezij (cCa cMg : ℝ) (h1 : (cCa + cMg) * 100.0 = 0.01000 * 18.40) (h2 : cCa * 100.0 = 0.01000 * 13.10) : (1.840 - 1.310 : ℝ) = 0.530 ∧ cMg * 1000 = 0.530 :=
  ⟨by norm_num, (p3 h1 h2).2⟩

example := p3_magnezij 0.00131 0.00053 (by norm_num) (by norm_num)

/-- Masna koncentracija magnezija.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p3-masa-mg
besedilo: »$\gamma(\mathrm{Mg}) = 0{,}530 \cdot 24{,}31 \approx 12{,}9$, torej $12{,}9\ \mathrm{mg/L}$« -/
theorem p3_masa_mg (cCa cMg γ : ℝ) (h1 : (cCa + cMg) * 100.0 = 0.01000 * 18.40) (h2 : cCa * 100.0 = 0.01000 * 13.10) (hγ : γ = cMg * 1000 * 24.31) :
    γ = 0.530 * 24.31 ∧ |γ - 12.9| < 0.05 := by
  rw [hγ, (p3 h1 h2).2]; norm_num [abs_lt]

example := p3_masa_mg 0.00131 0.00053 (0.53 * 24.31) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem oh125 {oh : ℝ} (ho : 0 < oh) (hp : 12.5 + pX oh = 14.00) : pX oh = 1.5 ∧ oh ^ 2 = 1.0e-3 := by
  have a : pX oh = 1.5 := by linarith
  refine ⟨a, ?_⟩
  rw [(pX_iff ho _).1 a, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
  norm_num [Real.rpow_neg]

/-- pOH in največja [Mg²⁺] pri pH 12,5: ker je [Mg²⁺][OH⁻]² ≤ K_sp, ostane največ 5,6·10⁻⁹ mol/L.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p3-topnost
besedilo: »Pri $\mathrm{pH}\ 12{,}5$ je $\mathrm{pOH} = 14{,}00 - 12{,}5 = 1{,}5$ in $[\mathrm{OH^-}]^2 = 10^{-3{,}0} = 1{,}0 \cdot 10^{-3}$. V raztopini lahko ostane največ $[\mathrm{Mg^{2+}}] = 5{,}6 \cdot 10^{-12} / 1{,}0 \cdot 10^{-3} = 5{,}6 \cdot 10^{-9}\ \mathrm{mol/L}$.« -/
theorem p3_topnost (oh : ℝ) (ho : 0 < oh) (hp : 12.5 + pX oh = 14.00) : pX oh = 14.00 - 12.5 ∧ pX oh = 1.5 ∧ oh ^ 2 = 1.0e-3 ∧
    IsGreatest {mg : ℝ | mg * oh ^ 2 ≤ 5.6e-12} 5.6e-9 ∧ (5.6e-12 / 1.0e-3 : ℝ) = 5.6e-9 := by
  obtain ⟨a, b⟩ := oh125 ho hp
  refine ⟨by rw [a]; norm_num, a, b, ⟨?_, fun x (hx : x * oh ^ 2 ≤ 5.6e-12) => ?_⟩, by norm_num⟩
  · show 5.6e-9 * oh ^ 2 ≤ 5.6e-12
    rw [b]; norm_num
  · rw [b] at hx; norm_num at hx ⊢; linarith

example := p3_topnost ((10 : ℝ) ^ (-(1.5 : ℝ))) (by positivity) (by rw [(pX_iff (by positivity) _).2 rfl]; norm_num)

/-- Neoborjenega magnezija je največ okoli 0,001 %, daleč pod 0,1 %.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#p3-delez
besedilo: »Delež neoborjenega magnezija: $5{,}6 \cdot 10^{-9} / 5{,}30 \cdot 10^{-4} \approx 1{,}1 \cdot 10^{-5}$, to je $0{,}001\ \%$, kar je daleč pod $0{,}1\ \%$.« -/
theorem p3_delez (cCa cMg oh mg : ℝ) (h1 : (cCa + cMg) * 100.0 = 0.01000 * 18.40) (h2 : cCa * 100.0 = 0.01000 * 13.10) (ho : 0 < oh) (hp : 12.5 + pX oh = 14.00)
    (hs : mg * oh ^ 2 = 5.6e-12) : cMg = 5.30e-4 ∧ |mg / cMg - 1.1e-5| < 0.05e-5 ∧ |mg / cMg * 100 - 0.001| < 0.0005 ∧ mg / cMg * 100 < 0.1 := by
  have a : cMg = 5.30e-4 := by have := (p3 h1 h2).2; norm_num at this ⊢; linarith
  rw [(oh125 ho hp).2] at hs
  have b : mg = 5.6e-9 := by norm_num at hs ⊢; linarith
  rw [a, b]; norm_num [abs_lt]

example := p3_delez 0.00131 0.00053 ((10 : ℝ) ^ (-(1.5 : ℝ))) 5.6e-9 (by norm_num) (by norm_num) (by positivity) (by rw [(pX_iff (by positivity) _).2 rfl]; norm_num)
  (by rw [(oh125 (oh := (10 : ℝ) ^ (-(1.5 : ℝ))) (by positivity) (by rw [(pX_iff (by positivity) _).2 rfl]; norm_num)).2]; norm_num)

/-! ## Napake in povzetek -/

/-- Al³⁺ (naboj 3) porabi enako množino EDTA, ne trikratne.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#napaka-naboj
besedilo: »**Razmerje po naboju.** »$\mathrm{Al^{3+}}$ ima trikratni naboj, torej porabi tri EDTA.« Napačno, ker se en ion EDTA ovije okoli enega kovinskega iona ne glede na naboj. Popravek: pri EDTA vedno $n(\mathrm{M}) = n(\mathrm{EDTA})$.« -/
theorem napaka_naboj (z w a b c : ℤ) (nM nE ξ : ℝ) (u : Urejena [(a, Ion z), (b, Y4)] [(c, MY w)]) (h1 : nM = a * ξ) (h2 : nE = b * ξ) (hn : 0 < nM) : nM = nE ∧ nE ≠ 3 * nM := by
  have k := mnozini_enaki z w a b c nM nE ξ u h1 h2
  exact ⟨k, fun h => by linarith⟩

example := napaka_naboj 3 (-1) 1 1 1 1 1 1 ((ena_ena _ _ _ _ _).2 (by norm_num)) (by norm_num) (by norm_num) one_pos

/-- pH je pomemben: pri istem K_f se K' pri pH 10 in 6 razlikuje več kot desettisočkrat; popravek je vsota logaritmov.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#napaka-ph
besedilo: »$K_f$ velja le za $\mathrm{Y^{4-}}$, ki ga je v kislem zelo malo. Popravek: vedno izračunaj $\log K'_f = \log K_f + \log \alpha_{\mathrm{Y^{4-}}}$.« -/
theorem napaka_ph (Kf : ℝ) (hK : 0 < Kf) : alfaPH 6 < 2.0e-5 ∧ (∀ α, 0 < α → lg (α * Kf) = lg Kf + lg α) ∧ 10000 * (alfaPH 6 * Kf) < alfaPH 10 * Kf := by
  refine ⟨by linarith [a6.2], fun α h => by rw [Real.logb_mul h.ne' hK.ne', add_comm], ?_⟩
  have := a6.2; have := a10.1; nlinarith

example := napaka_ph 1 one_pos

/-- Deljenje z α bi dalo konstanto, večjo od K_f; prava (množenje z α < 1) je manjša.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#napaka-deljenje
besedilo: »**Deljenje z $\alpha$.** »$K'_f = K_f / \alpha$«, kar bi pomenilo, da se kompleks v kislem tvori lažje. Ker je $\alpha < 1$, mora biti pogojna konstanta manjša od $K_f$. Popravek: množi z $\alpha_{\mathrm{Y^{4-}}}$.« -/
theorem napaka_deljenje (Kf α : ℝ) (hK : 0 < Kf) (h0 : 0 < α) (h1 : α < 1) : α * Kf < Kf ∧ Kf < Kf / α ∧ Kf / α ≠ α * Kf := by
  have a : α * Kf < Kf := by nlinarith
  have b : Kf < Kf / α := by rw [lt_div_iff₀ h0]; nlinarith
  exact ⟨a, b, (a.trans b).ne'⟩

example := napaka_deljenje 1 (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: vezana kovina iz K_f in produkt stopenjskih konstant.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#povzetek-konstanti
besedilo: »$K_f = \dfrac{[\mathrm{ML}]}{[\mathrm{M}][\mathrm{L}]}$, pri stopenjskem vezanju $\beta_n = K_1 K_2 \cdots K_n$« -/
theorem povzetek_konstanti (c : ℕ → ℝ) (Kf L : ℝ) (n : ℕ) (hL : 0 < L) (hc : ∀ i, 0 < c i) (hK : Kf = c 1 / (c 0 * L)) :
    c 1 / (c 0 + c 1) = Kf * L / (1 + Kf * L) ∧ c n / (c 0 * L ^ n) = ∏ i ∈ Finset.range n, c (i + 1) / (c i * L) := by
  have := hc 0; have := hc 1
  exact ⟨(konstanta_tvorbe Kf (c 0) L (c 1) (hc 0) hL (by rw [hK]; positivity)).2 hK, (produkt c L hL hc n).symm⟩

example := povzetek_konstanti (fun _ => 1) 1 1 3 one_pos (fun _ => one_pos) (by norm_num)

/-- EDTA in ion reagirata 1 : 1 pri vsakem naboju z: enačba je urejena natanko z enakimi koeficienti in nabojem kompleksa z − 4.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#povzetek-edta
besedilo: »s kovino vedno reagira 1 : 1 v enem koraku: $n(\mathrm{M}) = n(\mathrm{EDTA})$« -/
theorem povzetek_edta (z w a b c : ℤ) (hc : 0 < c) : Urejena [(a, Ion z), (b, Y4)] [(c, MY w)] ↔ a = c ∧ b = c ∧ w = z - 4 := by
  rw [ena_ena]
  constructor
  · rintro ⟨h1, h2, h3⟩; rcases mul_eq_zero.1 h3 with h | h <;> [omega; exact ⟨h1, h2, by omega⟩]
  · rintro ⟨h1, h2, rfl⟩; exact ⟨h1, h2, by ring⟩

example := povzetek_edta 3 (-1) 1 1 1 one_pos

/-- Pogojna konstanta in njena meja: pri c = 0,01 mol/L pomeni zahteva »prostega največ 0,1 %« ([MY] ≈ c) natanko log K_f + log α ≥ 8.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#povzetek-pogojna
besedilo: »pogojna konstanta $\log K'_f = \log K_f + \log \alpha_{\mathrm{Y^{4-}}}$ mora biti približno vsaj 8« -/
theorem povzetek_pogojna (Kf α M : ℝ) (hK : 0 < Kf) (hα : 0 < α) (hM : 0 < M) (e : α * Kf = 0.01 / M ^ 2) :
    lg (α * Kf) = lg Kf + lg α ∧ (M / 0.01 ≤ 1.0e-3 ↔ 8 ≤ lg Kf + lg α) := by
  have k := koren_ep (by norm_num) hM e
  have l : lg (α * Kf) = lg Kf + lg α := by rw [Real.logb_mul hα.ne' hK.ne', add_comm]
  exact ⟨l, by rw [k.2.2.1, k.2.2.2.1, k.2.2.2.2, meja_osem _ (mul_pos hα hK), l]⟩

example := povzetek_pogojna 1 1 (1 / 10) one_pos one_pos (by norm_num) (by norm_num)

/-- Dokaz β_n = K₁⋯K_n.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#izpit-beta
besedilo: »$\beta_n = K_1K_2\cdots K_n$« -/
theorem izpit_beta (c K : ℕ → ℝ) (β L : ℝ) (n : ℕ) (hL : 0 < L) (hc : ∀ i, 0 < c i) (hK : ∀ i, K (i + 1) = c (i + 1) / (c i * L)) (hβ : β = c n / (c 0 * L ^ n)) :
    β = ∏ i ∈ Finset.range n, K (i + 1) := (produkt_stopenjskih c K β L n hL hc hK hβ).2.1

example := izpit_beta (fun _ => 1) (fun _ => 1) 1 1 4 one_pos (fun _ => one_pos) (fun _ => by norm_num) (by norm_num)

/-- K'_f = αK_f neposredno iz ravnotežij vseh oblik EDTA (brez privzetka o α).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#izpit-pogojna
besedilo: »izpeljavo $K'_f = \alpha_{\mathrm{Y^{4-}}}K_f$;« -/
theorem izpit_pogojna (K1 K2 K3 K4 h h4y h3y h2y hy y Kf M MY : ℝ) (s : Edta K1 K2 K3 K4 h h4y h3y h2y hy y) (hM : 0 < M) (e : Kf = MY / (M * y)) :
    MY / (M * (h4y + h3y + h2y + hy + y)) = alfa K1 K2 K3 K4 h * Kf := by
  obtain ⟨a, b, c, d, q⟩ := s.delez
  have := s.y0
  rw [← q, e]; field_simp

example := izpit_pogojna _ _ _ _ _ _ _ _ _ _ 1 1 1 e0 one_pos (by norm_num)

/-- [M] v EP in pogoj, oboje iz `K' = c/[M]²`.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#izpit-ep
besedilo: »izpeljavo $[\mathrm{M}] = \sqrt{c/K'_f}$ v ekvivalentni točki in pogoja $\log(c\,K'_f) \geq 6$;« -/
theorem izpit_ep (K c M : ℝ) (hc : 0 < c) (hM : 0 < M) (e : K = c / M ^ 2) : M = √(c / K) ∧ (M ≤ 0.001 * c ↔ 6 ≤ lg (c * K)) := by
  have k := koren_ep hc hM e
  refine ⟨k.2.1, ?_⟩
  rw [← k.2.2.2.2, ← k.2.2.2.1, ← k.2.2.1, div_le_iff₀ hc]; norm_num

example := izpit_ep 1 1 1 one_pos one_pos (by norm_num)

/-! ## Naloga 1 -/

/-- Korak 1: števec in imenovalec delimo s K₁K₂K₃.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n1-deljenje
besedilo: »Števec in imenovalec izraza za $\alpha_{\mathrm{Y^{4-}}}$ delimo s $K_1K_2K_3$: $\alpha = \dfrac{K_4}{\frac{[\mathrm{H^+}]^4}{K_1K_2K_3} + \frac{[\mathrm{H^+}]^3}{K_2K_3} + \frac{[\mathrm{H^+}]^2}{K_3} + [\mathrm{H^+}] + K_4}$.« -/
theorem n1_deljenje (K1 K2 K3 K4 h : ℝ) (k1 : 0 < K1) (k2 : 0 < K2) (k3 : 0 < K3) (k4 : 0 < K4) (h0 : 0 < h) :
    alfa K1 K2 K3 K4 h = K4 / (h ^ 4 / (K1 * K2 * K3) + h ^ 3 / (K2 * K3) + h ^ 2 / K3 + h + K4) := by
  unfold alfa; rw [div_eq_div_iff (by positivity) (by positivity)]; field_simp

example := n1_deljenje 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos

/-- pomozno -/
theorem lg_alfa (p : ℝ) : lg (alfaPH p) ≤ p - 10.37 ∧ (8 ≤ p → p ≤ 9 → p - 10.37 - 0.025 < lg (alfaPH p)) := by
  have t : (1 : ℝ) < 10 := by norm_num
  have q : ∀ x : ℝ, 0 < (10 : ℝ) ^ x := fun x => by positivity
  have a0 : 0 < alfaPH p := by rw [alfa_vsota]; have := q (10.37 - p); have := q (16.5 - 2 * p); have := q (19.19 - 3 * p); have := q (21.19 - 4 * p); positivity
  constructor
  · rw [Real.logb_le_iff_le_rpow t a0, alfa_vsota, show p - 10.37 = -(10.37 - p) by ring, Real.rpow_neg (by norm_num), ← one_div]
    exact one_div_le_one_div_of_le (q _) (by linarith [q (10.37 - p), q (16.5 - 2 * p), q (19.19 - 3 * p), q (21.19 - 4 * p)])
  · intro h1 h2
    rw [Real.lt_logb_iff_rpow_lt t a0, alfa_vsota, show p - 10.37 - 0.025 = -((10.37 - p) + 0.025) by ring, Real.rpow_neg (by norm_num), ← one_div]
    have w := q (10.37 - p)
    have m : ∀ x y : ℝ, x ≤ y → (10 : ℝ) ^ x ≤ (10 : ℝ) ^ y := fun x y h => Real.rpow_le_rpow_of_exponent_le t.le h
    have c1 : (1 : ℝ) ≤ (10 : ℝ) ^ (10.37 - p) * (1 / 23) := by
      have := m 1.37 (10.37 - p) (by linarith)
      rw [premik 0.37 1 1.37 (by norm_num)] at this
      have := p37.1; norm_num at *; linarith
    have c2 : (10 : ℝ) ^ (16.5 - 2 * p) ≤ (10 : ℝ) ^ (10.37 - p) * 0.0136 := by
      rw [show 16.5 - 2 * p = (10.37 - p) + (6.13 - p) by ring, Real.rpow_add (by norm_num)]
      have b := m (6.13 - p) (-1.87) (by linarith)
      refine mul_le_mul_of_nonneg_left (b.trans ?_) w.le
      have := (pot 0.0134 0.0136 187 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2
      norm_num at this ⊢; exact this.le
    have small : (10 : ℝ) ^ (-3 : ℝ) = 0.001 := by rw [Real.rpow_neg (by norm_num)]; norm_num
    have c3 : (10 : ℝ) ^ (19.19 - 3 * p) ≤ (10 : ℝ) ^ (10.37 - p) * 0.0001 := by
      rw [show 19.19 - 3 * p = (10.37 - p) + (8.82 - 2 * p) by ring, Real.rpow_add (by norm_num)]
      refine mul_le_mul_of_nonneg_left ((m _ (-4) (by linarith)).trans ?_) w.le
      rw [Real.rpow_neg (by norm_num)]; norm_num
    have c4 : (10 : ℝ) ^ (21.19 - 4 * p) ≤ (10 : ℝ) ^ (10.37 - p) * 0.0001 := by
      rw [show 21.19 - 4 * p = (10.37 - p) + (10.82 - 3 * p) by ring, Real.rpow_add (by norm_num)]
      refine mul_le_mul_of_nonneg_left ((m _ (-4) (by linarith)).trans ?_) w.le
      rw [Real.rpow_neg (by norm_num)]; norm_num
    have c5 : (1.0585 : ℝ) < (10 : ℝ) ^ (0.025 : ℝ) := by
      have := (pot 1.0585 1.06 (-1) 40 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1
      norm_num at this ⊢; exact this
    refine one_div_lt_one_div_of_lt (by have := q (16.5 - 2 * p); have := q (19.19 - 3 * p); have := q (21.19 - 4 * p); positivity) ?_
    rw [Real.rpow_add (by norm_num)]
    nlinarith [mul_lt_mul_of_pos_left c5 w]

/-- Korak 2: velikosti razmerij pri pH 8 in 9; v vsem območju pH 8 do 9 se log α od pH − pK₄ razlikuje za manj kot 0,025 (in je vedno manjši ali enak).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n1-priblizek
besedilo: »Pri $\mathrm{pH}\ 8$ je $[\mathrm{H^+}]/K_3 = 10^{-8}/10^{-6{,}13} \approx 0{,}013$ in $K_4/[\mathrm{H^+}] = 10^{-10{,}37}/10^{-8} \approx 0{,}004$; prvi trije členi in $K_4$ so zanemarljivi proti $[\mathrm{H^+}]$. Pri $\mathrm{pH}\ 9$ je $K_4/[\mathrm{H^+}] \approx 0{,}04$ in $[\mathrm{H^+}]/K_3 \approx 0{,}001$, približek torej velja v vsem območju. Zato $\alpha \approx K_4/[\mathrm{H^+}]$ in $\log\alpha \approx \mathrm{pH} - \mathrm{p}K_4$.« -/
theorem n1_priblizek : (|iz 8 / iz 6.13 - 0.013| < 0.0005 ∧ |iz 10.37 / iz 8 - 0.004| < 0.0005) ∧ (|iz 10.37 / iz 9 - 0.04| < 0.005 ∧ |iz 9 / iz 6.13 - 0.001| < 0.0005) ∧
    ∀ p, 8 ≤ p → p ≤ 9 → |lg (alfaPH p) - (p - 10.37)| < 0.025 := by
  have r : ∀ x y : ℝ, iz x / iz y = (10 : ℝ) ^ (-(x - y)) := fun x y => by unfold iz; rw [← Real.rpow_sub (by norm_num)]; congr 1; ring
  have a := pot 0.01345 0.01350 187 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := pot 0.0042 0.0043 237 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c := pot 0.042 0.043 137 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have d := pot 0.0013 0.0014 287 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, fun p h1 h2 => ?_⟩
  · rw [r]; norm_num at a ⊢; rw [abs_lt]; constructor <;> linarith [a.1, a.2]
  · rw [r]; norm_num at b ⊢; rw [abs_lt]; constructor <;> linarith [b.1, b.2]
  · rw [r]; norm_num at c ⊢; rw [abs_lt]; constructor <;> linarith [c.1, c.2]
  · rw [r]; norm_num at d ⊢; rw [abs_lt]; constructor <;> linarith [d.1, d.2]
  · have k := lg_alfa p; rw [abs_lt]; constructor <;> linarith [k.1, k.2 h1 h2]

example := n1_priblizek.2.2 8.5 (by norm_num) (by norm_num)

/-- Korak 3: koncentracija kompleksa v EP (enaki množini, zato 50,00 mL + 50,00 mL).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n1-koncentracija
besedilo: »V ekvivalentni točki je $0{,}01000 \cdot 50{,}00 = 0{,}5000\ \mathrm{mmol}$ $\mathrm{CaY^{2-}}$ v $100{,}0\ \mathrm{mL}$: $c = 0{,}005000\ \mathrm{mol/L}$.« -/
theorem n1_koncentracija (V : ℝ) (hV : 0 ≤ V) (e : 0.01000 * V = 0.01000 * 50.00) : (0.01000 * 50.00 : ℝ) = 0.5000 ∧ 50.00 + V = 100.0 ∧ zmes 0.01000 50.00 V = 0.005000 := by
  have : V = 50.00 := by norm_num at e ⊢; linarith
  subst this; norm_num [zmes]

example := n1_koncentracija 50 (by norm_num) (by norm_num)

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem l005 {x : ℝ} (h1 : (0.005000 : ℝ) ≤ x) (h2 : x ≤ (0.005000 : ℝ)) : |Real.logb 10 x - (-2.30)| < 0.005 := lgint (0.005000) (0.005000) 23 10 (-53) (-23) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- Meja za log₁₀ iz celih potenc.
pomozno -/
theorem l005' {x : ℝ} (h1 : (0.005000 : ℝ) ≤ x) (h2 : x ≤ (0.005000 : ℝ)) : |Real.logb 10 x - (-2.301)| < 0.0005 := lgint (0.005000) (0.005000) 73 103 (-168) (-237) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2

/-- Korak 4: pogoj za K' pri c = 0,005000 mol/L.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n1-pogoj
besedilo: »Pogoj $\log(c\,K'_f) \geq 6$ da $\log K'_f \geq 6 - \log 0{,}005000 = 6 + 2{,}30 = 8{,}30$.« -/
theorem n1_pogoj (K : ℝ) (hK : 0 < K) : (6 ≤ lg (0.005000 * K) ↔ 6 - lg 0.005000 ≤ lg K) ∧ |(6 - lg 0.005000) - 8.30| < 0.005 ∧ (6 + 2.30 : ℝ) = 8.30 := by
  have l := l005 le_rfl le_rfl
  rw [Real.logb_mul (by norm_num) hK.ne']
  refine ⟨by constructor <;> intro h <;> linarith, ?_, by norm_num⟩
  rw [abs_lt] at *; constructor <;> linarith [l.1, l.2]

example := n1_pogoj 1 one_pos

/-- Korak 5: s približkom log α = pH − 10,37 da zahteva 8,30 natanko pH ≥ 8,02. Brez približka: za vsak pH je pogoj izpolnjen le pri pH > 8,02, od 8,05 do 9 pa zagotovo.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n1-najnizji
besedilo: »$\log\alpha \geq 8{,}30 - 10{,}65 = -2{,}35$, torej $\mathrm{pH} - 10{,}37 \geq -2{,}35$ in $\mathrm{pH} \geq 8{,}02$. Ta pH leži v območju, kjer približek iz koraka 2 velja.« -/
theorem n1_najnizji (Kf : ℝ) (hK : 0 < Kf) (h : lg Kf = 10.65) : (8.30 - 10.65 : ℝ) = -2.35 ∧ (∀ p : ℝ, 8.30 ≤ 10.65 + (p - 10.37) ↔ 8.02 ≤ p) ∧
    (∀ p, 6 ≤ lg (0.005000 * (alfaPH p * Kf)) → 8.02 < p) ∧ (∀ p, 8.05 ≤ p → p ≤ 9 → 6 ≤ lg (0.005000 * (alfaPH p * Kf))) := by
  have l := l005' le_rfl le_rfl
  rw [abs_lt] at l
  have e : ∀ p, lg (0.005000 * (alfaPH p * Kf)) = lg 0.005000 + (lg (alfaPH p) + 10.65) := fun p => by
    have q : ∀ x : ℝ, 0 < (10 : ℝ) ^ x := fun x => by positivity
    have : 0 < alfaPH p := by rw [alfa_vsota]; have := q (10.37 - p); have := q (16.5 - 2 * p); have := q (19.19 - 3 * p); have := q (21.19 - 4 * p); positivity
    rw [Real.logb_mul (by norm_num) (by positivity), Real.logb_mul this.ne' hK.ne', h]
  refine ⟨by norm_num, fun p => by constructor <;> intro k <;> linarith, fun p k => ?_, fun p k1 k2 => ?_⟩
  · rw [e] at k; linarith [(lg_alfa p).1, l.1, l.2]
  · rw [e]; linarith [(lg_alfa p).2 (by linarith) k2, l.1, l.2]

example := n1_najnizji ((10 : ℝ) ^ (10.65 : ℝ)) (by positivity) (lg_iz _)

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem p5e6 {x : ℝ} (h1 : (5.0e-6 : ℝ) ≤ x) (h2 : x ≤ (5.0e-6 : ℝ)) : |pX x - (5.30)| < 0.005 := pX_iz (lgint (5.0e-6) (5.0e-6) 23 10 (-122) (-53) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- Korak 6: na meji (log(cK') = 6, [MY] ≈ c) je prostega natanko 0,1 % kalcija in pCa = 5,30.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n1-pca
besedilo: »Pri $\mathrm{pH}\ 8{,}02$ je ravno $[\mathrm{Ca^{2+}}] = 10^{-3} \cdot 0{,}005000 = 5{,}0 \cdot 10^{-6}\ \mathrm{mol/L}$, $\mathrm{pCa} = 5{,}30$.« -/
theorem n1_pca (K M : ℝ) (hM : 0 < M) (e : K = 0.005000 / M ^ 2) (h : lg (0.005000 * K) = 6) : M = 10 ^ (-3 : ℤ) * 0.005000 ∧ M = 5.0e-6 ∧ |pX M - 5.30| < 0.005 := by
  have k := koren_ep (by norm_num) hM e
  have q : 0.005000 * K = 1.0e6 := by
    rw [(lg_deset (mul_pos (by norm_num) k.1) _).1 h]; norm_num
  have m := k.2.2.1
  rw [q, show (1.0e6 : ℝ) = 1000 ^ 2 by norm_num, Real.sqrt_sq (by norm_num), div_eq_iff (by norm_num)] at m
  have m2 : M = 5.0e-6 := by rw [m]; norm_num
  exact ⟨by rw [m2]; norm_num, m2, p5e6 m2.ge m2.le⟩

example := n1_pca (0.005000 / 5.0e-6 ^ 2) 5.0e-6 (by norm_num) rfl (by have := lg_pot 6; norm_num at this ⊢; exact this)

/-- pomozno -/
theorem pca {K c M : ℝ} (hc : 0 < c) (hM : 0 < M) (e : K = c / M ^ 2) : pX M = 1 / 2 * (lg K - lg c) := by
  have k := koren_ep hc hM e
  rw [show lg K - lg c = lg (K / c) from (Real.logb_div k.1.ne' hc.ne').symm]
  conv_lhs => rw [k.2.1]
  rw [pX_koren (div_pos hc k.1), pX, ← Real.logb_inv, inv_div]

/-- Korak 7: pCa v EP pri pH 10 iz log K' = 10,13.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n1-pca10
besedilo: »Pri $\mathrm{pH}\ 10$: $\log K'_f = 10{,}13$, $\mathrm{pCa} = \tfrac12(\log K'_f - \log c) = \tfrac12(10{,}13 + 2{,}30) \approx 6{,}2$.« -/
theorem n1_pca10 (K M : ℝ) (hM : 0 < M) (e : K = 0.005000 / M ^ 2) (h : lg K = 10.13) : pX M = 1 / 2 * (lg K - lg 0.005000) ∧ |1 / 2 * (10.13 + 2.30) - (6.2 : ℝ)| < 0.05 ∧ |pX M - 6.2| < 0.05 := by
  have k := pca (by norm_num) hM e
  have l := l005 le_rfl le_rfl
  refine ⟨k, by norm_num [abs_lt], ?_⟩
  rw [k, h]; rw [abs_lt] at *; constructor <;> linarith [l.1, l.2]

/-- pomozno -/
theorem prica (y c : ℝ) (hc : 0 < c) : (10 : ℝ) ^ y = c / √(c / (10 : ℝ) ^ y) ^ 2 := by
  have : 0 < (10 : ℝ) ^ y := by positivity
  rw [Real.sq_sqrt (by positivity)]; field_simp

example := n1_pca10 ((10 : ℝ) ^ (10.13 : ℝ)) (√(0.005000 / (10 : ℝ) ^ (10.13 : ℝ))) (Real.sqrt_pos.2 (by positivity)) (prica _ _ (by norm_num)) (lg_iz _)

/-! ## Naloga 2 -/

/-- Korak 1 in 2: pogojna konstanta iz definicije deleža; velja za vsako razporeditev [M], [EDTA]', [MY] > 0.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n2-pogojna
besedilo: »Po definiciji deleža je $[\mathrm{Y^{4-}}] = \alpha_{\mathrm{Y^{4-}}}[\mathrm{EDTA}]'$. Vstavimo v $K_f = \dfrac{[\mathrm{MY}]}{[\mathrm{M}][\mathrm{Y^{4-}}]}$ in preuredimo: $\dfrac{[\mathrm{MY}]}{[\mathrm{M}][\mathrm{EDTA}]'} = \alpha_{\mathrm{Y^{4-}}}K_f$.« -/
theorem n2_pogojna (Kf α M E MY Y : ℝ) (hM : 0 < M) (hE : 0 < E) (hα : 0 < α) (hMY : 0 < MY) (h : α = Y / E) (e : Kf = MY / (M * Y)) :
    Y = α * E ∧ MY / (M * E) = α * Kf := by
  have y : Y = α * E := by rw [h]; field_simp
  exact ⟨y, (pogojna hM hE hα hMY y e).2.1⟩

example := n2_pogojna 2 (1 / 2) 1 2 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Korak 3: v EP (enaki skupni koncentraciji) je [M] = [EDTA]'; [MY] = c − [M], pri log(cK') ≥ 6 torej več kot 99,9 % c.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n2-ep
besedilo: »V ekvivalentni točki smo dodali $n(\mathrm{EDTA}) = n(\mathrm{M})$; ker MY razpada na M in EDTA v razmerju $1 : 1$, je $[\mathrm{M}] = [\mathrm{EDTA}]'$, in ker je skoraj vse vezano, $[\mathrm{MY}] \approx c$.« -/
theorem n2_ep (K c M E MY : ℝ) (hc : 0 < c) (hK : 0 < K) (t : Tit K c c M E MY) : M = E ∧ MY = c - M ∧ (6 ≤ lg (c * K) → 0.999 * c < MY) := by
  obtain ⟨a, b, -⟩ := tocno t
  refine ⟨a, b, fun h => ?_⟩
  have := (pogoj_sest K c M E MY hc hK t).1 h
  rw [div_lt_iff₀ hc] at this; rw [b]; linarith

example := (n2_ep 1.0e6 1 _ _ _ one_pos (by norm_num) (tit0 (by norm_num) one_pos zero_le_one)).2.2 (by have := lg_pot 6; norm_num at this ⊢; exact this.ge)

/-- Korak 4: [M] = √(c/K'); v natančnem ravnotežju je [M] = √([MY]/K') in zato malo manjši od √(c/K').
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n2-koren
besedilo: »Iz koraka 1: $K'_f = c/[\mathrm{M}]^2$, torej $[\mathrm{M}] = \sqrt{c/K'_f}$.« -/
theorem n2_koren (K c M : ℝ) (hc : 0 < c) (hM : 0 < M) (e : K = c / M ^ 2) : M = √(c / K) ∧ ∀ c' M' E' MY', Tit K c' c' M' E' MY' → M' = √(MY' / K) ∧ M' < √(c' / K) := by
  have hK := (koren_ep hc hM e).1
  refine ⟨(koren_ep hc hM e).2.1, fun c' M' E' MY' t => ?_⟩
  obtain ⟨a, b, q⟩ := tocno t
  have h1 : M' ^ 2 = MY' / K := by rw [eq_div_iff hK.ne', b, ← q]; ring
  refine ⟨by rw [← h1, Real.sqrt_sq t.hM.le], ?_⟩
  rw [Real.lt_sqrt t.hM.le, h1, b]; gcongr; linarith [t.hM]

example := (n2_koren 1 1 1 one_pos one_pos (by norm_num)).2 1 _ _ _ (tit0 one_pos one_pos zero_le_one)

/-- Korak 5: delež proste kovine in enakovrednost pogojev.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n2-delez
besedilo: »Delež proste kovine je $\dfrac{[\mathrm{M}]}{c} = \dfrac{1}{\sqrt{c\,K'_f}}$. Neenakost $\dfrac{1}{\sqrt{c\,K'_f}} \leq 10^{-3}$ je ekvivalentna $c\,K'_f \geq 10^6$, to je $\log(c\,K'_f) \geq 6$.« -/
theorem n2_delez (K c M : ℝ) (hc : 0 < c) (hM : 0 < M) (e : K = c / M ^ 2) : M / c = 1 / √(c * K) ∧ (1 / √(c * K) ≤ 1.0e-3 ↔ 1.0e6 ≤ c * K) ∧ (1.0e6 ≤ c * K ↔ 6 ≤ lg (c * K)) :=
  (koren_ep hc hM e).2.2

example := n2_delez 1 1 1 one_pos one_pos (by norm_num)

/-- Korak 6: magnezij pri pH 10.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n2-magnezij
besedilo: »Magnezij: $\log K'_f = 8{,}79 - 0{,}52 = 8{,}27$, $\log(c\,K'_f) = 8{,}27 + \log 0{,}00500 = 8{,}27 - 2{,}30 = 5{,}97$.« -/
theorem n2_magnezij (Kf α : ℝ) (hK : 0 < Kf) (hα : 0 < α) (h1 : lg Kf = 8.79) (h2 : lg α = -0.52) : lg (α * Kf) = 8.27 ∧ lg (0.00500 * (α * Kf)) = 8.27 + lg 0.00500 ∧
    |lg 0.00500 - (-2.30)| < 0.005 ∧ (8.27 - 2.30 : ℝ) = 5.97 ∧ |lg (0.00500 * (α * Kf)) - 5.97| < 0.005 := by
  have k : lg (α * Kf) = 8.27 := by rw [lgK hK hα h1 h2]; norm_num
  have e : lg (0.00500 * (α * Kf)) = 8.27 + lg 0.00500 := by rw [Real.logb_mul (by norm_num) (by positivity), k]; ring
  have l := l005 (x := 0.00500) (by norm_num) (by norm_num)
  refine ⟨k, e, l, by norm_num, ?_⟩
  rw [e]; rw [abs_lt] at *; constructor <;> linarith [l.1, l.2]

example := n2_magnezij ((10 : ℝ) ^ (8.79 : ℝ)) ((10 : ℝ) ^ (-0.52 : ℝ)) (by positivity) (by positivity) (lg_iz _) (lg_iz _)

/-- pomozno -/
theorem delez_pot {K c M y : ℝ} (hc : 0 < c) (hM : 0 < M) (e : K = c / M ^ 2) (h : lg (c * K) = y) : M / c = (10 : ℝ) ^ (-(y / 2)) := by
  have k := koren_ep hc hM e
  rw [k.2.2.1, (lg_deset (mul_pos hc k.1) _).1 h, Real.sqrt_eq_rpow, ← Real.rpow_mul (by norm_num), one_div, ← Real.rpow_neg (by norm_num)]; congr 1; ring

/-- pomozno -/
theorem d597 : |(10 : ℝ) ^ (-(5.97 / 2 : ℝ)) - 1.0e-3| < 0.05e-3 := by
  have := pot 1.03e-3 1.04e-3 597 200 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  norm_num at this ⊢; rw [abs_lt]; constructor <;> linarith [this.1, this.2]

/-- Korak 7: delež prostega magnezija pri log(cK') = 5,97, zaokrožen 0,10 %.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n2-delez-mg
besedilo: »Delež prostega Mg: $10^{-5{,}97/2} \approx 1{,}0 \cdot 10^{-3}$« -/
theorem n2_delez_mg (K M : ℝ) (hM : 0 < M) (e : K = 0.00500 / M ^ 2) (h : lg (0.00500 * K) = 5.97) : M / 0.00500 = (10 : ℝ) ^ (-(5.97 / 2 : ℝ)) ∧ |M / 0.00500 - 1.0e-3| < 0.05e-3 := by
  have k := delez_pot (by norm_num) hM e h
  exact ⟨k, by rw [k]; exact d597⟩

example := n2_delez_mg ((10 : ℝ) ^ (5.97 : ℝ) / 0.00500) (√(0.00500 / ((10 : ℝ) ^ (5.97 : ℝ) / 0.00500))) (Real.sqrt_pos.2 (by positivity))
  (by have : 0 < (10 : ℝ) ^ (5.97 : ℝ) := by positivity
      rw [Real.sq_sqrt (by positivity)]; field_simp) (by rw [show (0.00500 * ((10 : ℝ) ^ (5.97 : ℝ) / 0.00500)) = (10 : ℝ) ^ (5.97 : ℝ) by field_simp]; exact lg_iz _)

/-- Odgovor za pH 8: log(cK') = 6,41 − 2,30 = 4,11, prostega magnezija je okoli 0,9 %, torej več od 0,1 %.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#n2-odgovor
besedilo: »pri $\mathrm{pH}\ 8$ bi bil $\log(c\,K'_f) = 6{,}41 - 2{,}30 = 4{,}11$ in prostega magnezija okoli $0{,}9\ \%$« -/
theorem n2_odgovor (K M : ℝ) (hM : 0 < M) (hK : 0 < K) (e : K = 0.00500 / M ^ 2) (h : lg K = 6.41) :
    (6.41 - 2.30 : ℝ) = 4.11 ∧ |lg (0.00500 * K) - 4.11| < 0.005 ∧ |M / 0.00500 * 100 - 0.9| < 0.05 ∧ 0.1 < M / 0.00500 * 100 := by
  have l := l005 (x := 0.00500) (by norm_num) (by norm_num)
  have q : lg (0.00500 * K) = lg 0.00500 + 6.41 := by rw [Real.logb_mul (by norm_num) hK.ne', h]
  have k := delez_pot (by norm_num) hM e rfl
  have a := pot 8.7e-3 8.8e-3 823 400 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := pot 8.8e-3 8.9e-3 821 400 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [abs_lt] at l
  have m1 : (10 : ℝ) ^ (-(4.115 / 2 : ℝ)) ≤ M / 0.00500 := by rw [k, q]; exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith [l.2])
  have m2 : M / 0.00500 ≤ (10 : ℝ) ^ (-(4.105 / 2 : ℝ)) := by rw [k, q]; exact Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith [l.1])
  norm_num at a b m1 m2 ⊢
  refine ⟨?_, ?_, by linarith [a.1]⟩
  · rw [abs_lt]; norm_num at q l; constructor <;> linarith [l.1, l.2]
  · rw [abs_lt]; constructor <;> linarith [a.1, b.2]

example := n2_odgovor ((10 : ℝ) ^ (6.41 : ℝ)) (√(0.00500 / (10 : ℝ) ^ (6.41 : ℝ))) (Real.sqrt_pos.2 (by positivity)) (by positivity) (prica _ _ (by norm_num)) (lg_iz _)

/-! ## Krivulja in natančnejša izpeljava -/

/-- pomozno -/
theorem kpog : 1.3348e10 < alfaPH 10 * (10 : ℝ) ^ (10.65 : ℝ) ∧ alfaPH 10 * (10 : ℝ) ^ (10.65 : ℝ) < 1.3358e10 ∧ 8.10e5 < alfaPH 6 * (10 : ℝ) ^ (10.65 : ℝ) ∧
    alfaPH 6 * (10 : ℝ) ^ (10.65 : ℝ) < 8.12e5 := by
  have a := a10; have b := a6; have c := p65
  have e : (10 : ℝ) ^ (10.65 : ℝ) = (10 : ℝ) ^ (0.65 : ℝ) * 10 ^ (10 : ℤ) := premik _ _ _ (by norm_num)
  rw [e]
  generalize (10 : ℝ) ^ (0.65 : ℝ) = x at *
  norm_num at *
  refine ⟨?_, ?_, ?_, ?_⟩ <;> nlinarith [a.1, a.2, b.1, b.2, c.1, c.2]

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem c25 {x : ℝ} (h1 : (0.0033333 : ℝ) ≤ x) (h2 : x ≤ (0.0033334 : ℝ)) : |pX x - (2.48)| < 0.005 := pX_iz (lgint (0.0033333) (0.0033334) 23 21 (-57) (-52) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem c50 {x : ℝ} (h1 : (6.11e-7 : ℝ) ≤ x) (h2 : x ≤ (6.13e-7 : ℝ)) : |pX x - (6.21)| < 0.005 := pX_iz (lgint (6.11e-7) (6.13e-7) 14 19 (-87) (-118) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem c60 {x : ℝ} (h1 : (3.741e-10 : ℝ) ≤ x) (h2 : x ≤ (3.747e-10 : ℝ)) : |pX x - (9.43)| < 0.005 := pX_iz (lgint (3.741e-10) (3.747e-10) 7 40 (-66) (-377) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem c60k {x : ℝ} (h1 : (6.0e-6 : ℝ) ≤ x) (h2 : x ≤ (6.2e-6 : ℝ)) : |pX x - (5.2)| < 0.05 := pX_iz (lgint (6.0e-6) (6.2e-6) 4 5 (-21) (-26) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- Tabela pCa pri titraciji Ca²⁺ z EDTA pri pH 10: iz K_f = 10^10,65, α iz štirih pKₐ in natančnega ravnotežja (M V je [Ca²⁺] po dodatku V mL). Pri 0 mL je pCa natanko 2.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#krivulja
besedilo: »riše $\mathrm{pCa} = -\log[\mathrm{Ca^{2+}}]$. Za $50{,}00\ \mathrm{mL}$ $0{,}0100\ \mathrm{mol/L}$ $\mathrm{Ca^{2+}}$ z $0{,}0100\ \mathrm{mol/L}$ EDTA pri $\mathrm{pH}\ 10$:« -/
theorem krivulja (M E MY : ℝ → ℝ) (t : ∀ V ≥ 0, Tit (alfaPH 10 * (10 : ℝ) ^ (10.65 : ℝ)) (zmes 0.0100 50.00 V) (zmes 0.0100 V 50.00) (M V) (E V) (MY V)) :
    pX (M 0) = 2 ∧ |pX (M 25) - 2.48| < 0.005 ∧ |pX (M 50) - 6.21| < 0.005 ∧ |pX (M 60) - 9.43| < 0.005 := by
  obtain ⟨a, b, -, -⟩ := kpog
  refine ⟨?_, ?_, ?_, ?_⟩
  · have s := t 0 le_rfl
    have p : 0 ≤ MY 0 := by rw [s.k]; exact mul_nonneg (mul_nonneg (by linarith) s.hM.le) s.hE
    have h1 := s.edta; have h2 := s.kov
    norm_num [zmes] at h1 h2
    have : M 0 = 10 ^ (-2 : ℤ) := by norm_num; linarith [s.hE]
    rw [this, pX_pot]; norm_num
  · have k := (t 25 (by norm_num)).meje (lo := 0.0033333) (hi := 0.0033334) (by norm_num) a b (by norm_num) (by norm_num [zmes]) (by norm_num [zmes]) (by norm_num [zmes]) (by norm_num)
    exact c25 k.1.le k.2.le
  · have k := (t 50 (by norm_num)).meje (lo := 6.11e-7) (hi := 6.13e-7) (by norm_num) a b (by norm_num) (by norm_num [zmes]) (by norm_num [zmes]) (by norm_num [zmes]) (by norm_num)
    exact c50 k.1.le k.2.le
  · have k := (t 60 (by norm_num)).meje (lo := 3.741e-10) (hi := 3.747e-10) (by norm_num) a b (by norm_num) (by norm_num [zmes]) (by norm_num [zmes]) (by norm_num [zmes]) (by norm_num)
    exact c60 k.1.le k.2.le

/-- pomozno -/
theorem kp {p : ℝ} (hp : 0 < alfaPH p) {V : ℝ} (hV : V ≥ 0) : 0 < alfaPH p * (10 : ℝ) ^ (10.65 : ℝ) ∧ 0 < zmes 0.0100 50.00 V ∧ 0 ≤ zmes 0.0100 V 50.00 :=
  ⟨by positivity, by unfold zmes; positivity, by unfold zmes; positivity⟩

example := krivulja _ _ _ (fun V hV => have k := kp (p := 10) (lt_trans (by norm_num) a10.1) hV; tit0 k.1 k.2.1 k.2.2)

/-- Pri pH 6 je pCa pri 60 mL (za EP) okoli 5,2, pri pH 10 okoli 9,4.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#krivulja-ph6
besedilo: »Pri $\mathrm{pH}\ 6$ bi se pCa za ekvivalentno točko ustavil pri približno 5,2 namesto 9,4« -/
theorem krivulja_ph6 (M E MY M' E' MY' : ℝ) (t : Tit (alfaPH 6 * (10 : ℝ) ^ (10.65 : ℝ)) (zmes 0.0100 50.00 60) (zmes 0.0100 60 50.00) M E MY)
    (t' : Tit (alfaPH 10 * (10 : ℝ) ^ (10.65 : ℝ)) (zmes 0.0100 50.00 60) (zmes 0.0100 60 50.00) M' E' MY') : |pX M - 5.2| < 0.05 ∧ |pX M' - 9.4| < 0.05 := by
  obtain ⟨a, b, c, d⟩ := kpog
  have k := t.meje (lo := 6.0e-6) (hi := 6.2e-6) (by norm_num) c d (by norm_num) (by norm_num [zmes]) (by norm_num [zmes]) (by norm_num [zmes]) (by norm_num)
  have k' := t'.meje (lo := 3.741e-10) (hi := 3.747e-10) (by norm_num) a b (by norm_num) (by norm_num [zmes]) (by norm_num [zmes]) (by norm_num [zmes]) (by norm_num)
  have q := c60 k'.1.le k'.2.le
  refine ⟨c60k k.1.le k.2.le, ?_⟩
  rw [abs_lt] at *; constructor <;> linarith [q.1, q.2]

example := krivulja_ph6 _ _ _ _ _ _ (have k := kp (p := 6) (V := 60) (lt_trans (by norm_num) a6.1) (by norm_num); tit0 k.1 k.2.1 k.2.2)
  (have k := kp (p := 10) (V := 60) (lt_trans (by norm_num) a10.1) (by norm_num); tit0 k.1 k.2.1 k.2.2)

/-- Izraz za delež Y⁴⁻ iz štirih kislinskih konstant.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#natancno-delez
besedilo: »$$\alpha_{\mathrm{Y^{4-}}} = \frac{K_1K_2K_3K_4}{[\mathrm{H^+}]^4 + K_1[\mathrm{H^+}]^3 + K_1K_2[\mathrm{H^+}]^2 + K_1K_2K_3[\mathrm{H^+}] + K_1K_2K_3K_4}$$« -/
theorem natancno_delez (K1 K2 K3 K4 h h4y h3y h2y hy y : ℝ) (s : Edta K1 K2 K3 K4 h h4y h3y h2y hy y) :
    y / (h4y + h3y + h2y + hy + y) = K1 * K2 * K3 * K4 / (h ^ 4 + K1 * h ^ 3 + K1 * K2 * h ^ 2 + K1 * K2 * K3 * h + K1 * K2 * K3 * K4) := s.delez.2.2.2.2

example := natancno_delez _ _ _ _ _ _ _ _ _ _ e0

/-- Pri pH 10 je K₄/([H⁺] + K₄) ≈ 0,30; od pravega deleža se razlikuje za manj kot 0,0005, ker so drugi trije členi majhni.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#natancno-ph10
besedilo: »Pri $\mathrm{pH}\ 10$ prevladujeta zadnja dva člena, zato je $\alpha \approx \dfrac{K_4}{[\mathrm{H^+}] + K_4} = 0{,}30$.« -/
theorem natancno_ph10 : |iz 10.37 / (iz 10 + iz 10.37) - 0.30| < 0.005 ∧ |alfaPH 10 - iz 10.37 / (iz 10 + iz 10.37)| < 0.0005 := by
  have e : iz 10.37 / (iz 10 + iz 10.37) = 1 / (1 + (10 : ℝ) ^ (0.37 : ℝ)) := by
    have h : (10 : ℝ) ^ (0.37 : ℝ) = iz 10 / iz 10.37 := by unfold iz; rw [← Real.rpow_sub (by norm_num)]; norm_num
    have a : 0 < iz 10 := by unfold iz; positivity
    have b : 0 < iz 10.37 := by unfold iz; positivity
    rw [h]; field_simp; ring
  have p := p37; have q := a10
  have l : 0.2989 < 1 / (1 + (10 : ℝ) ^ (0.37 : ℝ)) := by rw [lt_div_iff₀ (by linarith)]; linarith
  have u : 1 / (1 + (10 : ℝ) ^ (0.37 : ℝ)) < 0.2991 := by rw [div_lt_iff₀ (by linarith)]; linarith
  rw [e]; constructor <;> rw [abs_lt] <;> constructor <;> linarith [q.1, q.2]

/-- Izpeljava za kalcij v obliki $K_f$ z vstavljenim deležem; obe enakosti sta enakovredni.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#natancno-izpeljava
besedilo: »$$K_f = \frac{[\mathrm{CaY^{2-}}]}{[\mathrm{Ca^{2+}}]\,\alpha_{\mathrm{Y^{4-}}}[\mathrm{EDTA}]'} \;\Rightarrow\; \frac{[\mathrm{CaY^{2-}}]}{[\mathrm{Ca^{2+}}][\mathrm{EDTA}]'} = \alpha_{\mathrm{Y^{4-}}} K_f = K'_f$$« -/
theorem natancno_izpeljava (Kf α Ca E CaY : ℝ) (hC : 0 < Ca) (hE : 0 < E) (hα : 0 < α) : Kf = CaY / (Ca * (α * E)) ↔ CaY / (Ca * E) = α * Kf := by
  constructor
  · intro h; rw [h]; field_simp
  · intro h
    have : CaY = α * Kf * (Ca * E) := by rw [← h]; field_simp
    rw [this]; field_simp

example := natancno_izpeljava 1 1 1 1 1 one_pos one_pos one_pos

/-- Meja za −log₁₀ iz celih potenc.
pomozno -/
theorem c62 {x : ℝ} (h1 : (6.2e-7 : ℝ) ≤ x) (h2 : x ≤ (6.21e-7 : ℝ)) : |pX x - (6.21)| < 0.005 := pX_iz (lgint (6.2e-7) (6.21e-7) 14 29 (-87) (-180) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h1 h2)

/-- pCa v EP za c = 0,00500 in K' = 1,3·10¹⁰: približek √(c/K') in natančno ravnotežje dasta oba 6,2·10⁻⁷ mol/L in 6,21.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#natancno-ep
besedilo: »**Ekvivalentna točka.** Tam je $[\mathrm{Ca^{2+}}] = [\mathrm{EDTA}]'$, zato $[\mathrm{Ca^{2+}}] = \sqrt{c(\mathrm{CaY^{2-}})/K'_f}$. Pri $c = 0{,}00500\ \mathrm{mol/L}$ in $K'_f = 1{,}3 \cdot 10^{10}$ dobimo $[\mathrm{Ca^{2+}}] = 6{,}2 \cdot 10^{-7}\ \mathrm{mol/L}$ in $\mathrm{pCa} = 6{,}21$.« -/
theorem natancno_ep (Ca E CaY : ℝ) (t : Tit 1.3e10 0.00500 0.00500 Ca E CaY) : Ca = E ∧ (|√(0.00500 / 1.3e10) - 6.2e-7| < 0.05e-7 ∧ |pX √(0.00500 / 1.3e10) - 6.21| < 0.005) ∧
    |Ca - 6.2e-7| < 0.05e-7 ∧ |pX Ca - 6.21| < 0.005 := by
  have r : 6.2e-7 < √(0.00500 / 1.3e10) ∧ √(0.00500 / 1.3e10) < 6.21e-7 := kor (by norm_num) (by norm_num) (by norm_num)
  have k := t.meje (K1 := 1.2999e10) (K2 := 1.3001e10) (lo := 6.2e-7) (hi := 6.21e-7) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨(tocno t).1, ⟨?_, c62 r.1.le r.2.le⟩, ?_, c62 k.1.le k.2.le⟩ <;> rw [abs_lt] <;> constructor <;> linarith [r.1, r.2, k.1, k.2]

example := natancno_ep _ _ _ (tit0 (by norm_num) (by norm_num) (by norm_num))

/-- Pomožni ligand: s skupno koncentracijo proste kovine M' in deležem α_M = [M]/M' je dvakrat pogojna konstanta α_M α_Y K_f; ker je α_M < 1, je manjša od K'.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#natancno-pomozni
besedilo: »uvedemo še delež proste kovine $\alpha_{\mathrm{M}}$ in $K''_f = \alpha_{\mathrm{M}}\,\alpha_{\mathrm{Y^{4-}}}\,K_f$« -/
theorem natancno_pomozni (Kf αM αY M M' E Y MY : ℝ) (hM : 0 < M) (hM' : M < M') (hE : 0 < E) (hY : 0 < Y) (hMY : 0 < MY) (h1 : αM = M / M') (h2 : αY = Y / E) (e : Kf = MY / (M * Y)) :
    MY / (M' * E) = αM * αY * Kf ∧ αM * αY * Kf < αY * Kf := by
  have m : 0 < M' := hM.trans hM'
  refine ⟨by rw [h1, h2, e]; field_simp, ?_⟩
  have : αM < 1 := by rw [h1, div_lt_one m]; exact hM'
  have p : 0 < αY * Kf := by rw [h2, e]; positivity
  nlinarith

example := natancno_pomozni 1 (1 / 2) 1 1 2 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Kviz -/

/-- Razmerje ni odvisno od naboja.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kviz-naboj
besedilo: »Razmerje ni odvisno od naboja: šestvezni ligand objame en ion.« -/
theorem kviz_naboj (z z' w w' a b c a' b' c' : ℤ) (hc : 0 < c) (hc' : 0 < c') (u : Urejena [(a, Ion z), (b, Y4)] [(c, MY w)]) (u' : Urejena [(a', Ion z'), (b', Y4)] [(c', MY w')]) :
    (b : ℚ) / a = 1 ∧ (b' : ℚ) / a' = 1 := by
  obtain ⟨h1, h2, -⟩ := (ena_ena ..).1 u
  obtain ⟨h1', h2', -⟩ := (ena_ena ..).1 u'
  rw [h1, h2, h1', h2']
  exact ⟨div_self (by exact_mod_cast hc.ne'), div_self (by exact_mod_cast hc'.ne')⟩

example := kviz_naboj 3 2 (-1) (-2) 1 1 1 1 1 1 one_pos one_pos ((ena_ena _ _ _ _ _).2 (by norm_num)) ((ena_ena _ _ _ _ _).2 (by norm_num))

/-- Ena molekula EDTA na ion: iz formule kompleksa MY sledi n(M) = n(EDTA).
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kviz-kelat
besedilo: »zato $n(\mathrm{M}) = n(\mathrm{EDTA})$« -/
theorem kviz_kelat (z w a b c : ℤ) (ξ : ℝ) (u : Urejena [(a, Ion z), (b, Y4)] [(c, MY w)]) : (a * ξ : ℝ) = b * ξ := mnozini_enaki z w a b c _ _ ξ u rfl rfl

example := kviz_kelat 2 (-2) 1 1 1 1 ((ena_ena _ _ _ _ _).2 (by norm_num))

/-- pomozno -/
theorem kv {c : ℝ} (h : c * 25.00 = 0.02000 * 9.80) : c = 0.00784 := by norm_num at h ⊢; linarith

/-- Deljenje z 2 da 3,92 mmol/L, prava vrednost je 7,84.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kviz-deljeno
besedilo: »To dobiš, če deliš z 2, ker misliš, da $\mathrm{Ca^{2+}}$ veže pol EDTA. Razmerje je 1 : 1.« -/
theorem kviz_deljeno (c : ℝ) (h : c * 25.00 = 0.02000 * 9.80) : c / 2 * 1000 = 3.92 ∧ c * 1000 ≠ 3.92 := by rw [kv h]; norm_num

example := kviz_deljeno 0.00784 (by norm_num)

/-- Zamenjani prostornini data 51,0 mmol/L, prava vrednost je 7,84.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kviz-zamenjano
besedilo: »Zamenjal si volumna: računal si $c \cdot V(\text{vzorec})/V(\mathrm{EDTA})$.« -/
theorem kviz_zamenjano (c : ℝ) (h : c * 25.00 = 0.02000 * 9.80) : |(0.02000 * 25.00 / 9.80 * 1000 : ℝ) - 51.0| < 0.05 ∧ c * 1000 < 0.02000 * 25.00 / 9.80 * 1000 := by
  rw [kv h]; norm_num [abs_lt]

example := kviz_zamenjano 0.00784 (by norm_num)

/-- Množenje z 2 zaradi naboja da 15,7 mmol/L, prava vrednost je 7,84.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kviz-pomnozeno
besedilo: »Pomnožil si z 2 zaradi naboja $2+$. Naboj ne vpliva na razmerje z EDTA.« -/
theorem kviz_pomnozeno (c : ℝ) (h : c * 25.00 = 0.02000 * 9.80) : |2 * c * 1000 - 15.7| < 0.05 ∧ c * 1000 ≠ 2 * c * 1000 := by rw [kv h]; norm_num [abs_lt]

example := kviz_pomnozeno 0.00784 (by norm_num)

/-- Koncentracija Ca²⁺ iz porabe EDTA.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kviz-koncentracija
besedilo: »$n = 0{,}02000 \cdot 9{,}80 = 0{,}196\ \mathrm{mmol}$, $c = 0{,}196\ \mathrm{mmol} / 0{,}02500\ \mathrm{L} = 7{,}84\ \mathrm{mmol/L}$.« -/
theorem kviz_koncentracija (c : ℝ) (h : c * 25.00 = 0.02000 * 9.80) : (0.02000 * 9.80 : ℝ) = 0.196 ∧ (0.196 / 0.02500 : ℝ) = 7.84 ∧ c * 1000 = 7.84 := by rw [kv h]; norm_num

example := kviz_koncentracija 0.00784 (by norm_num)

/-- Napačen predznak pri log α ustreza deljenju z α.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kviz-predznak
besedilo: »Logaritmiranje ni težava. Narobe je predznak, ki ustreza deljenju z $\alpha$.« -/
theorem kviz_predznak (Kf α : ℝ) (hK : 0 < Kf) (hα : 0 < α) : lg Kf - lg α = lg (Kf / α) ∧ lg Kf + lg α = lg (Kf * α) :=
  ⟨(Real.logb_div hK.ne' hα.ne').symm, (Real.logb_mul hK.ne' hα.ne').symm⟩

example := kviz_predznak 1 1 one_pos one_pos

/-- Pravi log K' = 5,91 je manjši od log K_f; 15,39 bi bil logaritem K_f/α.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kviz-manjsa
besedilo: »$K'_f = \alpha K_f$ in $\alpha < 1$, zato mora biti $K'_f$ manjša od $K_f$. Rezultat 15,39 bi pomenil deljenje z $\alpha$.« -/
theorem kviz_manjsa (Kf α : ℝ) (hK : 0 < Kf) (hα : 0 < α) (h1 : lg Kf = 10.65) (h2 : lg α = -4.74) : α < 1 ∧ α * Kf < Kf ∧ lg (α * Kf) = 5.91 ∧ lg (Kf / α) = 15.39 := by
  have a : α < 1 := by
    by_contra h; rw [not_lt] at h
    have := Real.logb_nonneg (b := 10) (by norm_num) h; linarith
  refine ⟨a, by nlinarith, by rw [lgK hK hα h1 h2]; norm_num, by rw [Real.logb_div hK.ne' hα.ne', h1, h2]; norm_num⟩

example := kviz_manjsa ((10 : ℝ) ^ (10.65 : ℝ)) ((10 : ℝ) ^ (-4.74 : ℝ)) (by positivity) (by positivity) (lg_iz _) (lg_iz _)

/-- Pri večji K' ostane v EP manj proste kovine (pri isti c), zato je pM večji; magnezij z 8,27 je nad mejo 8, a ima manjši pM od kalcija z 10,13.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kviz-preskok
besedilo: »Obe vrednosti presegata 8, zato EDTA pri $\mathrm{pH}\ 10$ zajame Ca in Mg. Manjša $K'_f$ pomeni nižji preskok.« -/
theorem kviz_preskok (K K' c M M' : ℝ) (hc : 0 < c) (hM : 0 < M) (hM' : 0 < M') (e : K = c / M ^ 2) (e' : K' = c / M' ^ 2) (h : lg K = 10.13) (h' : lg K' = 8.27) :
    (8 < lg K ∧ 8 < lg K') ∧ pX M' < pX M ∧ pX M - pX M' = 0.93 := by
  rw [pca hc hM e, pca hc hM' e', h, h']; exact ⟨by norm_num, by linarith, by linarith⟩

example := kviz_preskok ((10 : ℝ) ^ (10.13 : ℝ)) ((10 : ℝ) ^ (8.27 : ℝ)) 1 _ _ one_pos (Real.sqrt_pos.2 (by positivity)) (Real.sqrt_pos.2 (by positivity)) (prica _ 1 one_pos) (prica _ 1 one_pos)
  (lg_iz _) (lg_iz _)

/-- Magnezij je natanko razlika porab: prostornina EDTA, ki ustreza magneziju, je 4,2 mL.
trditev: UNI-ULFKKT-ANAL1/kompleksometrija#kviz-razlika
besedilo: »Razlika $15{,}2 - 11{,}0 = 4{,}2\ \mathrm{mL}$ ustreza magneziju v vzorcu.« -/
theorem kviz_razlika (cE nCa nMg VMg : ℝ) (hc : 0 < cE) (h1 : nCa + nMg = cE * 15.2) (h2 : nCa = cE * 11.0) (h3 : nMg = cE * VMg) : (15.2 - 11.0 : ℝ) = 4.2 ∧ VMg = 4.2 := by
  refine ⟨by norm_num, mul_left_cancel₀ hc.ne' ?_⟩
  rw [← h3]; norm_num at *; linarith

example := kviz_razlika 1 11 4.2 4.2 one_pos (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_ANAL1.Kompleksometrija
