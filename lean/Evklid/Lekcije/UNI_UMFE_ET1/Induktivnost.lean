/-
vir: content/lessons/UNI-UMFE-ET1/induktivnost.md
sha256: 9c030e7816857ac4d91feb17ecb433e4250a74f838a1fcb06bc5575bc7395e27
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene (mm, mH, mJ, µH so potence 10). Naravni zakoni so
predpostavke: Ohmov zakon magnetnega kroga RΦ = NI (`Krog`; NI je vsota tokov ovojev `vzb`), indukcijski zakon v porabniški smeri
(napetost je vsota odvodov pretoka po ovojih, `Inducira`), pri sklopljenih tuljavah linearni enačbi u₁ = L₁i₁' + Mi₂', u₂ = L₂i₂' + Mi₁'
(`Sklop`), Amperov zakon za krožnice okoli osi kabla (`Koaks`) in gostota energije B²/(2μ₀) pri kablu. Delo vira je časovni integral moči
ui (`vir`; v dokazu z energijo toka naraščata enakomerno, časovno enoto sme bralec izbrati). μ₀ = 4π·10⁻⁷ (`mu0`). Iz tega so izpeljani vsi
obrazci in izidi. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta za nezaokroženo vrednost.
Ni v Leanu: da zakoni veljajo (izkustvo), nasičenje pločevine, pomen pik kot dogovora o risanju, izguba energije v diodi in upad toka skozi
njo, dioda 0,7 V, iskra in preboj, Neumannova formula, histereza, kožni pojav; opisni deleži sklopa pri polnilnikih; produkt
20·0,327 z zaokroženo vrednostjo je 6,54 (6,55 je nezaokrožena vrednost), vsota zaokroženih uporov je 8,756·10⁶ (8,75·10⁶ je nezaokrožena vrednost);
da energija 0 pomeni, da je polje povsod 0; analogija z maso; enote; risba; besedila nalog (podatki so v
predpostavkah izrekov); seznam »Za izpit« kot navodilo (izpeljave same so dokazane).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UMFE_ET1.Induktivnost

open Real

/-! ## Količine in model -/

/-- Indukcijska konstanta. -/
noncomputable def mu0 : ℝ := 4 * π * 10 ^ (-7 : ℤ)
/-- Magnetna napetost: vsota tokov N ovojev s tokom I. -/
noncomputable def vzb (N : ℕ) (I : ℝ) : ℝ := ∑ _k : Fin N, I
/-- Magnetni upor odseka. -/
noncomputable def Rm (l μr A : ℝ) : ℝ := l / (mu0 * μr * A)
/-- Magnetni krog z uporom R in tuljavo z N ovoji: tok I poganja pretok Φ (Ohmov zakon magnetnega kroga). -/
def Krog (N : ℕ) (R I Φ : ℝ) : Prop := R * Φ = vzb N I
/-- Spreženi pretok: vsota pretokov skozi N ovojev. -/
noncomputable def sprez (N : ℕ) (Φ : ℝ) : ℝ := ∑ _k : Fin N, Φ
/-- Indukcijski zakon ob času t: v vsakem od N ovojev se inducira odvod pretoka, u je vsota (porabniška smer). -/
def Inducira (N : ℕ) (Φ : ℝ → ℝ) (u t : ℝ) : Prop := ∃ e, HasDerivAt Φ e t ∧ u = ∑ _k : Fin N, e
/-- Sklopljeni tuljavi: a₁, a₂ sta hitrosti spreminjanja tokov, u₁, u₂ napetosti. -/
def Sklop (L₁ L₂ M a₁ a₂ u₁ u₂ : ℝ) : Prop := u₁ = L₁ * a₁ + M * a₂ ∧ u₂ = L₂ * a₂ + M * a₁
/-- Delo vira tuljave s tokom i v času od 0 do 1, ko v drugi tuljavi teče tok j: integral moči (Li' + Mj')i. -/
noncomputable def vir (L M : ℝ) (i j : ℝ → ℝ) : ℝ := ∫ t in (0 : ℝ)..1, (L * deriv i t + M * deriv j t) * i t
/-- Delo obeh virov, če najprej naraste i₁ od 0 do I₁ in nato i₂ od 0 do I₂. -/
noncomputable def redA (L₁ L₂ M₁₂ M₂₁ I₁ I₂ : ℝ) : ℝ := (vir L₁ M₁₂ (fun t => I₁ * t) (fun _ => 0) + vir L₂ M₂₁ (fun _ => 0) (fun t => I₁ * t)) +
  (vir L₁ M₁₂ (fun _ => I₁) (fun t => I₂ * t) + vir L₂ M₂₁ (fun t => I₂ * t) (fun _ => I₁))
/-- Delo obeh virov v obratnem vrstnem redu. -/
noncomputable def redB (L₁ L₂ M₁₂ M₂₁ I₁ I₂ : ℝ) : ℝ := (vir L₂ M₂₁ (fun t => I₂ * t) (fun _ => 0) + vir L₁ M₁₂ (fun _ => 0) (fun t => I₂ * t)) +
  (vir L₂ M₂₁ (fun _ => I₂) (fun t => I₁ * t) + vir L₁ M₁₂ (fun t => I₁ * t) (fun _ => I₂))
/-- Tok, ki ga v koaksialnem kablu objame krožnica s polmerom r: v notranjem vodniku delež preseka, med vodnikoma I, zunaj I − I. -/
noncomputable def objet (a b I r : ℝ) : ℝ := if r ≤ a then I * (π * r ^ 2 / (π * a ^ 2)) else if r ≤ b then I else I - I
/-- Amperov zakon za krožnice okoli osi kabla. -/
def Koaks (a b I : ℝ) (B : ℝ → ℝ) : Prop := ∀ r, 0 < r → B r * (2 * π * r) = mu0 * objet a b I r

/-! ## Pomožni izreki -/

/-- pomozno -/
theorem mu0_pos : 0 < mu0 := by unfold mu0; positivity
/-- pomozno -/
theorem vzb_eq (N : ℕ) (I : ℝ) : vzb N I = N * I := by simp [vzb]
/-- pomozno -/
theorem sprez_eq (N : ℕ) (Φ : ℝ) : sprez N Φ = N * Φ := by simp [sprez]
/-- pomozno -/
theorem Rm_pos {l μr A : ℝ} (hl : 0 < l) (hm : 0 < μr) (hA : 0 < A) : 0 < Rm l μr A := by
  have := mu0_pos; unfold Rm; positivity
/-- pomozno -/
theorem Rm_pi (l μr A : ℝ) : Rm l μr A * π = l / (4 * 10 ^ (-7 : ℤ) * μr * A) := by
  have : Rm l μr A = l / (4 * 10 ^ (-7 : ℤ) * μr * A) / π := by rw [Rm, mu0, div_div]; congr 1; ring
  rw [this, div_mul_cancel₀ _ pi_ne_zero]
/-- pomozno -/
theorem krog_iff {N : ℕ} {R I Φ : ℝ} (hR : 0 < R) : Krog N R I Φ ↔ Φ = N * I / R := by
  rw [Krog, vzb_eq, eq_div_iff hR.ne', mul_comm]
/-- pomozno -/
theorem ind_eq {N : ℕ} {Φ : ℝ → ℝ} {u t e : ℝ} (h : Inducira N Φ u t) (he : HasDerivAt Φ e t) : u = N * e := by
  obtain ⟨e', h', rfl⟩ := h; rw [h'.unique he]; simp
/-- pomozno -/
theorem ind_je {N : ℕ} {Φ : ℝ → ℝ} {t e : ℝ} (he : HasDerivAt Φ e t) : Inducira N Φ (N * e) t := ⟨e, he, by simp⟩
/-- pomozno -/
theorem raste (c t : ℝ) : HasDerivAt (fun t => c * t) c t := by simpa using (hasDerivAt_id t).const_mul c
/-- pomozno -/
theorem lin (a b : ℝ) : ∫ t in (0 : ℝ)..1, (a * t + b) = a / 2 + b := by
  rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _)]
  rw [intervalIntegral.integral_const_mul, integral_id]; simp; ring
/-- pomozno -/
theorem vir_raste (L M I J : ℝ) : vir L M (fun t => I * t) (fun _ => J) = 1 / 2 * L * I ^ 2 := by
  unfold vir
  rw [show (fun t => (L * deriv (fun t => I * t) t + M * deriv (fun _ => J) t) * (I * t)) = fun t => (L * I ^ 2) * t + 0 by
    funext t; rw [(raste I t).deriv, deriv_const]; ring, lin]; ring
/-- pomozno -/
theorem vir_drzi (L M I J : ℝ) : vir L M (fun _ => I) (fun t => J * t) = M * I * J := by
  unfold vir
  rw [show (fun t => (L * deriv (fun _ => I) t + M * deriv (fun t => J * t) t) * I) = fun t => 0 * t + M * I * J by
    funext t; rw [(raste J t).deriv, deriv_const]; ring, lin]; ring
/-- pomozno -/
theorem redA_eq (L₁ L₂ M₁₂ M₂₁ I₁ I₂ : ℝ) : redA L₁ L₂ M₁₂ M₂₁ I₁ I₂ = 1 / 2 * L₁ * I₁ ^ 2 + 1 / 2 * L₂ * I₂ ^ 2 + M₁₂ * I₁ * I₂ := by
  rw [redA, vir_raste, vir_raste, vir_drzi, vir_drzi]; ring
/-- pomozno -/
theorem redB_eq (L₁ L₂ M₁₂ M₂₁ I₁ I₂ : ℝ) : redB L₁ L₂ M₁₂ M₂₁ I₁ I₂ = 1 / 2 * L₁ * I₁ ^ 2 + 1 / 2 * L₂ * I₂ ^ 2 + M₂₁ * I₁ * I₂ := by
  rw [redB, vir_raste, vir_raste, vir_drzi, vir_drzi]; ring
/-- pomozno -/
theorem obrni {R c x : ℝ} (hc : c ≠ 0) (h : R * π = c) : x / R = x / c * π := by
  have : R ≠ 0 := fun k => hc (by rw [← h, k, zero_mul])
  rw [← h]; field_simp
/-- pomozno -/
theorem pi_del {x c v e : ℝ} (h : x * π = c) (h0 : 0 ≤ v - e) (hv : 0 ≤ v + e) (h1 : (v - e) * 3.141593 ≤ c) (h2 : c ≤ (v + e) * 3.141592) :
    |x - v| ≤ e := by
  have a := pi_gt_d6
  have b := pi_lt_d6
  have p := pi_pos
  rw [abs_le]; constructor
  · by_contra k; push Not at k; nlinarith [mul_lt_mul_of_pos_right (show x < v - e by linarith) p, mul_le_mul_of_nonneg_left b.le h0]
  · by_contra k; push Not at k; nlinarith [mul_lt_mul_of_pos_right (show v + e < x by linarith) p, mul_le_mul_of_nonneg_left a.le hv]
/-- pomozno -/
theorem pi_krat {x c v e : ℝ} (h : x = c * π) (hc : 0 ≤ c) (h1 : v - e ≤ c * 3.141592) (h2 : c * 3.141593 ≤ v + e) : |x - v| ≤ e := by
  have a := mul_le_mul_of_nonneg_left pi_gt_d6.le hc
  have b := mul_le_mul_of_nonneg_left pi_lt_d6.le hc
  rw [h, abs_le]; constructor <;> linarith

/-! ## Toroid in lastna induktivnost -/

/-- pomozno -/
theorem toroid : Rm 0.1 1000 (10 ^ (-4 : ℤ)) * π = 2500000 := by rw [Rm_pi]; norm_num
/-- pomozno -/
theorem toroid_L : 500 ^ 2 / Rm 0.1 1000 (10 ^ (-4 : ℤ)) = 0.1 * π := by rw [obrni (by norm_num) toroid]; norm_num

/-- Toroid, magnetni upor (l = 10 cm, A = 1 cm², μ_r = 1000).
trditev: UNI-UMFE-ET1/induktivnost#toroid-upor
besedilo: »magnetni upor $R_m = l/(\mu_0\mu_r A) \approx 7{,}96 \cdot 10^5\,\mathrm{A/Wb}$;« -/
theorem toroid_upor : Rm 0.1 1000 (10 ^ (-4 : ℤ)) = 0.1 / (mu0 * 1000 * 10 ^ (-4 : ℤ)) ∧ |Rm 0.1 1000 (10 ^ (-4 : ℤ)) - 7.96 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 :=
  ⟨rfl, pi_del toroid (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Toroid, magnetna napetost in pretok.
trditev: UNI-UMFE-ET1/induktivnost#toroid-pretok
besedilo: »pri toku $I$ je magnetna napetost $NI$ in pretok $\Phi = NI/R_m$.« -/
theorem toroid_pretok {N : ℕ} {R I Φ : ℝ} (hR : 0 < R) (h : Krog N R I Φ) : vzb N I = N * I ∧ Φ = N * I / R := ⟨vzb_eq N I, (krog_iff hR).1 h⟩

example := toroid_pretok (N := 3) (I := 2) two_pos ((krog_iff two_pos).2 rfl)

/-- pomozno -/
theorem u_iz_toka {N : ℕ} {R : ℝ} {i Φ : ℝ → ℝ} {i' u t : ℝ} (hR : 0 < R) (h : ∀ t, Krog N R (i t) (Φ t)) (hi : HasDerivAt i i' t)
    (hu : Inducira N Φ u t) : HasDerivAt Φ (N / R * i') t ∧ u = N * (N / R * i') := by
  have d : HasDerivAt Φ (N / R * i') t := by
    rw [show Φ = fun t => N / R * i t from funext fun t => by rw [(krog_iff hR).1 (h t)]; ring]; exact hi.const_mul _
  exact ⟨d, ind_eq hu d⟩

/-- Toroid: napetost vseh ovojev je sorazmerna s hitrostjo spreminjanja toka, faktor N²/R_m je pri N = 500 približno 0,314.
trditev: UNI-UMFE-ET1/induktivnost#toroid-napetost
besedilo: »Vsak od $500$ ovojev objame ta pretok. Če tok spremenimo, se inducira napetost v vsakem ovoju. Skupaj je to $N\,\mathrm{d}\Phi/\mathrm{d}t = (N^2/R_m)\,\mathrm{d}I/\mathrm{d}t$. Napetost je torej sorazmerna s hitrostjo spreminjanja toka, sorazmernostni faktor $N^2/R_m \approx 0{,}314\,\mathrm{H}$ pa je odvisen le od navitja in jedra. Ta faktor je induktivnost.« -/
theorem toroid_napetost {N : ℕ} {R : ℝ} {i Φ : ℝ → ℝ} {i' u t : ℝ} (hR : 0 < R) (h : ∀ t, Krog N R (i t) (Φ t)) (hi : HasDerivAt i i' t)
    (hu : Inducira N Φ u t) : u = N * deriv Φ t ∧ u = N ^ 2 / R * deriv i t ∧ |500 ^ 2 / Rm 0.1 1000 (10 ^ (-4 : ℤ)) - 0.314| ≤ 0.0005 := by
  obtain ⟨d, e⟩ := u_iz_toka hR h hi hu
  exact ⟨by rw [d.deriv, e], by rw [hi.deriv, e]; ring, pi_krat toroid_L (by norm_num) (by norm_num) (by norm_num)⟩

/-- pomozno -/
theorem krog_je (N : ℕ) (R c : ℝ) (hR : 0 < R) (t : ℝ) : Krog N R (c * t) (N * c / R * t) := (krog_iff hR).2 (by ring)

example := toroid_napetost (N := 3) (t := 1) two_pos (krog_je 3 2 5 two_pos) (raste 5 1) (ind_je (raste _ 1))

/-- Definicija: vsota enakih pretokov N ovojev je NΦ.
trditev: UNI-UMFE-ET1/induktivnost#sprezeni
besedilo: »**Spreženi magnetni pretok** (magnetni sklep) tuljave je vsota pretokov skozi vse ovoje, $\Psi = N\Phi$, če vsi ovoji objemajo enak pretok.« -/
theorem sprezeni {N : ℕ} (φ : Fin N → ℝ) (Φ : ℝ) (h : ∀ k, φ k = Φ) : ∑ k, φ k = N * Φ := by simp [h]

example := sprezeni (N := 2) (fun _ => 3) 3 (fun _ => rfl)

/-- Razmerje Ψ/I je sorazmernostni faktor med tokom in spreženim pretokom, zato določa napetost u = (Ψ/I)·i'.
trditev: UNI-UMFE-ET1/induktivnost#definicija
besedilo: »$$L = \frac{\Psi}{I}.$$« -/
theorem definicija_L {N : ℕ} {R I Φ : ℝ} {i F : ℝ → ℝ} {i' u t : ℝ} (hR : 0 < R) (hI : I ≠ 0) (h : Krog N R I Φ) (hF : ∀ t, Krog N R (i t) (F t))
    (hi : HasDerivAt i i' t) (hu : Inducira N F u t) : (∀ t, sprez N (F t) = sprez N Φ / I * i t) ∧ u = sprez N Φ / I * i' := by
  have e : sprez N Φ / I = N ^ 2 / R := by rw [sprez_eq, (krog_iff hR).1 h]; field_simp
  rw [e]
  exact ⟨fun t => by rw [sprez_eq, (krog_iff hR).1 (hF t)]; ring, by rw [(u_iz_toka hR hF hi hu).2]; ring⟩

example := definicija_L (N := 3) (I := 4) (t := 1) two_pos (by norm_num) ((krog_iff two_pos).2 rfl) (krog_je 3 2 5 two_pos) (raste 5 1) (ind_je (raste _ 1))

/-- V linearnem krogu je razmerje Ψ/I pri vseh tokovih isto.
trditev: UNI-UMFE-ET1/induktivnost#linearno
besedilo: »V linearnem okolju (brez nasičenja železa) $L$ ni odvisna od toka.« -/
theorem linearno {N : ℕ} {R I J Φ F : ℝ} (hR : 0 < R) (hI : I ≠ 0) (hJ : J ≠ 0) (h : Krog N R I Φ) (h' : Krog N R J F) :
    sprez N Φ / I = sprez N F / J := by
  rw [sprez_eq, sprez_eq, (krog_iff hR).1 h, (krog_iff hR).1 h']; field_simp

example := linearno (N := 3) (I := 4) (J := 5) two_pos (by norm_num) (by norm_num) ((krog_iff two_pos).2 rfl) ((krog_iff two_pos).2 rfl)

/-- Napetost na tuljavi z NΦ = Li.
trditev: UNI-UMFE-ET1/induktivnost#napetost
besedilo: »$$u = L\,\frac{\mathrm{d}i}{\mathrm{d}t}.$$« -/
theorem napetost {N : ℕ} {L : ℝ} {i Φ : ℝ → ℝ} {i' u t : ℝ} (hL : ∀ t, sprez N (Φ t) = L * i t) (hi : HasDerivAt i i' t) (hu : Inducira N Φ u t) :
    u = L * i' := by
  obtain ⟨e, he, rfl⟩ := hu
  have d : HasDerivAt (fun t => sprez N (Φ t)) (∑ _k : Fin N, e) t := by unfold sprez; exact HasDerivAt.fun_sum fun _ _ => he
  rw [funext hL] at d
  exact d.unique (hi.const_mul L)

example := napetost (N := 2) (L := 6) (i := fun t => 5 * t) (Φ := fun t => 15 * t) (t := 1) (fun t => by rw [sprez_eq]; push_cast; ring) (raste 5 1) (ind_je (raste 15 1))

/-- Pri stalnem toku je napetost 0.
trditev: UNI-UMFE-ET1/induktivnost#stalni-tok
besedilo: »Pri stalnem toku idealna tuljava nima napetosti« -/
theorem stalni_tok {N : ℕ} {L I : ℝ} {Φ : ℝ → ℝ} {u t : ℝ} (hL : ∀ t, sprez N (Φ t) = L * I) (hu : Inducira N Φ u t) : u = 0 := by
  rw [napetost (i := fun _ => I) hL (hasDerivAt_const t I) hu, mul_zero]

example := stalni_tok (N := 2) (L := 6) (I := 1) (Φ := fun _ => 3) (t := 0) (fun t => by rw [sprez_eq]; norm_num) (ind_je (hasDerivAt_const 0 3))

/-- Spreženi pretok iz magnetnega kroga.
trditev: UNI-UMFE-ET1/induktivnost#sprezeni-krog
besedilo: »Za tuljavo z $N$ ovoji na krogu z magnetnim uporom $R_m$« -/
theorem sprezeni_krog {N : ℕ} {R I Φ : ℝ} (hR : 0 < R) (h : Krog N R I Φ) : sprez N Φ = N * (N * I / R) := by rw [sprez_eq, (krog_iff hR).1 h]

example := sprezeni_krog (N := 3) (I := 2) two_pos ((krog_iff two_pos).2 rfl)

/-- Induktivnost Ψ/I iz magnetnega kroga.
trditev: UNI-UMFE-ET1/induktivnost#iz-kroga
besedilo: »$$L = \frac{N^2}{R_m}.$$« -/
theorem iz_kroga {N : ℕ} {R I Φ L : ℝ} (hR : 0 < R) (hI : I ≠ 0) (h : Krog N R I Φ) (hL : L = sprez N Φ / I) : L = N ^ 2 / R := by
  rw [hL, sprezeni_krog hR h]; field_simp

example := iz_kroga (N := 3) (I := 2) two_pos two_ne_zero ((krog_iff two_pos).2 rfl) rfl

/-- Dvakrat več ovojev: dvakratna magnetna napetost, štirikratna induktivnost; obrazec za toroid.
trditev: UNI-UMFE-ET1/induktivnost#kvadrat-ovojev
besedilo: »Induktivnost raste s kvadratom števila ovojev: dvakrat več ovojev pomeni dvakrat večjo magnetno napetost in dvakrat več ovojev, ki pretok objamejo. Za toroid ali dolgo tuljavo s presekom $A$ in dolžino $l$ je $L = \mu_0\mu_r N^2 A/l$.« -/
theorem kvadrat_ovojev {N : ℕ} {R I J Φ F l μr A : ℝ} (hR : 0 < R) (hI : I ≠ 0) (hJ : J ≠ 0) (h : Krog N R I Φ) (h' : Krog (2 * N) R J F) :
    vzb (2 * N) I = 2 * vzb N I ∧ sprez (2 * N) F / J = 2 ^ 2 * (sprez N Φ / I) ∧ (N : ℝ) ^ 2 / Rm l μr A = mu0 * μr * N ^ 2 * A / l := by
  refine ⟨by rw [vzb_eq, vzb_eq]; push_cast; ring, ?_, by rw [Rm, div_div_eq_mul_div]; ring⟩
  rw [iz_kroga hR hI h rfl, iz_kroga hR hJ h' rfl]; push_cast; ring

example := kvadrat_ovojev (N := 3) (I := 2) (J := 5) (l := 1) (μr := 1) (A := 1) two_pos two_ne_zero (by norm_num) ((krog_iff two_pos).2 rfl) ((krog_iff two_pos).2 rfl)

/-- pomozno -/
theorem rezani : (Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ))) * π = 27500000 := by rw [add_mul, Rm_pi, Rm_pi]; norm_num

/-- Premisli: 1 mm zraka ima upor kot 1000 mm železa; skupni upor je 11-krat večji, induktivnost 11-krat manjša.
trditev: UNI-UMFE-ET1/induktivnost#reza
besedilo: »Reža ima permeabilnost zraka, zato je njen magnetni upor tak kot upor $1000\,\mathrm{mm}$ železa. Skupni upor naraste s $7{,}96 \cdot 10^5$ na okoli $8{,}75 \cdot 10^6\,\mathrm{A/Wb}$, induktivnost pa pade skoraj enajstkrat.« -/
theorem reza (A : ℝ) : Rm (10 ^ (-3 : ℤ)) 1 A = Rm (1000 * 10 ^ (-3 : ℤ)) 1000 A ∧ |Rm 0.1 1000 (10 ^ (-4 : ℤ)) - 7.96 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 ∧
    |Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) - 8.75 * 10 ^ 6| ≤ 0.005 * 10 ^ 6 ∧
    500 ^ 2 / (Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ))) = 500 ^ 2 / Rm 0.1 1000 (10 ^ (-4 : ℤ)) / 11 := by
  refine ⟨?_, toroid_upor.2, pi_del rezani (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  · unfold Rm
    rw [show mu0 * 1000 * A = 1000 * (mu0 * 1 * A) by ring, mul_div_mul_left _ _ (by norm_num)]
  · rw [obrni (by norm_num) rezani, obrni (by norm_num) toroid]; ring

/-! ## Medsebojna induktivnost -/

/-- Pretok prve tuljave, sprežen z drugo, je sorazmeren s tokom i₁: razmerje M₂₁ = Ψ₂₁/I₁ je faktor, s katerim i₁' da napetost.
trditev: UNI-UMFE-ET1/induktivnost#medsebojna
besedilo: »$$M_{21} = \frac{\Psi_{21}}{I_1}.$$« -/
theorem definicija_M {N₂ : ℕ} {R I₁ Φ₁ M : ℝ} {N₁ : ℕ} {i F : ℝ → ℝ} {i' u t : ℝ} (hR : 0 < R) (hI : I₁ ≠ 0) (h : Krog N₁ R I₁ Φ₁)
    (hM : M = sprez N₂ Φ₁ / I₁) (hF : ∀ t, Krog N₁ R (i t) (F t)) (hi : HasDerivAt i i' t) (hu : Inducira N₂ F u t) :
    (∀ t, sprez N₂ (F t) = M * i t) ∧ u = M * i' := by
  have e : ∀ t, sprez N₂ (F t) = M * i t := fun t => by
    rw [hM, sprez_eq, sprez_eq, (krog_iff hR).1 h, (krog_iff hR).1 (hF t)]; field_simp
  exact ⟨e, napetost e hi hu⟩

example := definicija_M (N₂ := 7) (N₁ := 3) (I₁ := 4) (t := 1) two_pos (by norm_num) ((krog_iff two_pos).2 rfl) rfl (krog_je 3 2 5 two_pos) (raste 5 1)
  (ind_je (raste _ 1))

/-- Napetost na drugi tuljavi iz spreženega pretoka Mi₁.
trditev: UNI-UMFE-ET1/induktivnost#napetost-druge
besedilo: »Ko se $i_1$ spreminja, se v drugi tuljavi inducira napetost $u_2 = M\,\mathrm{d}i_1/\mathrm{d}t$« -/
theorem napetost_M {N₂ : ℕ} {M : ℝ} {i₁ Φ : ℝ → ℝ} {a u₂ t : ℝ} (hM : ∀ t, sprez N₂ (Φ t) = M * i₁ t) (hi : HasDerivAt i₁ a t) (hu : Inducira N₂ Φ u₂ t) :
    u₂ = M * a := napetost hM hi hu

example := napetost_M (N₂ := 2) (M := 6) (i₁ := fun t => 5 * t) (Φ := fun t => 15 * t) (t := 1) (fun t => by rw [sprez_eq]; push_cast; ring) (raste 5 1)
  (ind_je (raste 15 1))

/-- Izrek o vzajemnosti: če je energija končnega stanja neodvisna od vrstnega reda, sta medsebojni induktivnosti enaki.
trditev: UNI-UMFE-ET1/induktivnost#vzajemnost
besedilo: »**Izrek (vzajemnost).** V linearnem okolju je $M_{21} = M_{12} = M$.« -/
theorem vzajemnost {L₁ L₂ M₁₂ M₂₁ I₁ I₂ : ℝ} (h1 : I₁ ≠ 0) (h2 : I₂ ≠ 0) (h : redA L₁ L₂ M₁₂ M₂₁ I₁ I₂ = redB L₁ L₂ M₁₂ M₂₁ I₁ I₂) : M₂₁ = M₁₂ := by
  rw [redA_eq, redB_eq] at h
  exact (mul_right_cancel₀ (mul_ne_zero h1 h2) (by linarith)).symm

example := vzajemnost (L₁ := 1) (L₂ := 1) (M₁₂ := 3) (M₂₁ := 3) one_ne_zero two_ne_zero (by rw [redA_eq, redB_eq])

/-- Dokaz z energijo: dela obeh virov po korakih v obeh vrstnih redih.
trditev: UNI-UMFE-ET1/induktivnost#dokaz-energija
besedilo: »*Dokaz z energijo.* Tuljavi napajamo na dva načina in v obeh dosežemo toka $I_1$ in $I_2$. Najprej povečamo $i_1$ od $0$ do $I_1$ (vir 1 opravi delo $\tfrac{1}{2}L_1I_1^2$), nato $i_2$ do $I_2$. Med drugim korakom vir 2 opravi $\tfrac{1}{2}L_2I_2^2$, vir 1 pa mora držati $I_1$ proti inducirani napetosti $M_{12}\,\mathrm{d}i_2/\mathrm{d}t$, kar zahteva še $M_{12}I_1I_2$. V obratnem vrstnem redu je dodatno delo $M_{21}I_1I_2$. Končno stanje je enako, zato mora biti tudi shranjena energija enaka: $M_{12} = M_{21}$.« -/
theorem dokaz_energija (L₁ L₂ M₁₂ M₂₁ I₁ I₂ : ℝ) : vir L₁ M₁₂ (fun t => I₁ * t) (fun _ => 0) = 1 / 2 * L₁ * I₁ ^ 2 ∧
    vir L₂ M₂₁ (fun t => I₂ * t) (fun _ => I₁) = 1 / 2 * L₂ * I₂ ^ 2 ∧ vir L₁ M₁₂ (fun _ => I₁) (fun t => I₂ * t) = M₁₂ * I₁ * I₂ ∧
    vir L₂ M₂₁ (fun _ => I₂) (fun t => I₁ * t) = M₂₁ * I₁ * I₂ ∧
    (I₁ ≠ 0 → I₂ ≠ 0 → (redA L₁ L₂ M₁₂ M₂₁ I₁ I₂ = redB L₁ L₂ M₁₂ M₂₁ I₁ I₂ ↔ M₁₂ = M₂₁)) :=
  ⟨vir_raste _ _ _ _, vir_raste _ _ _ _, vir_drzi _ _ _ _, by rw [vir_drzi]; ring,
    fun h1 h2 => ⟨fun h => (vzajemnost h1 h2 h).symm, fun h => by rw [redA_eq, redB_eq, h]⟩⟩

example := (dokaz_energija 1 2 3 4 5 6).2.2.2.2 (by norm_num) (by norm_num)

/-- Skupno jedro brez stresanja: isti pretok objame obe navitji.
trditev: UNI-UMFE-ET1/induktivnost#skupno-jedro
besedilo: »Za tuljavi na skupnem jedru brez stresanja je $M = N_1N_2/R_m$« -/
theorem skupno_jedro {N₁ N₂ : ℕ} {R I₁ Φ : ℝ} (hR : 0 < R) (hI : I₁ ≠ 0) (h : Krog N₁ R I₁ Φ) : sprez N₂ Φ / I₁ = N₁ * N₂ / R := by
  rw [sprez_eq, (krog_iff hR).1 h]; field_simp

example := skupno_jedro (N₁ := 3) (N₂ := 5) (I₁ := 2) two_pos two_ne_zero ((krog_iff two_pos).2 rfl)

/-- pomozno -/
theorem diskriminanta {L₁ L₂ M : ℝ} (h1 : 0 < L₁) : (∀ x : ℝ, 0 ≤ 1 / 2 * L₁ * x ^ 2 + M * x + 1 / 2 * L₂) ↔ M ^ 2 - L₁ * L₂ ≤ 0 := by
  have e : ∀ x, 2 * L₁ * (1 / 2 * L₁ * x ^ 2 + M * x + 1 / 2 * L₂) = (L₁ * x + M) ^ 2 + (L₁ * L₂ - M ^ 2) := fun x => by ring
  constructor <;> intro h
  · have k := mul_nonneg (by positivity : 0 ≤ 2 * L₁) (h (-M / L₁))
    rw [e, mul_div_cancel₀ _ h1.ne'] at k; linarith
  · intro x
    have k : 0 ≤ 2 * L₁ * (1 / 2 * L₁ * x ^ 2 + M * x + 1 / 2 * L₂) := by rw [e]; nlinarith [sq_nonneg (L₁ * x + M)]
    exact nonneg_of_mul_nonneg_right k (by positivity)
/-- Energija ½L₁I₁² + ½L₂I₂² + MI₁I₂ ni negativna, zato |M| ≤ √(L₁L₂).
pomozno -/
theorem meja_M {L₁ L₂ M : ℝ} (h1 : 0 < L₁) (hW : ∀ I₁ I₂, 0 ≤ redA L₁ L₂ M M I₁ I₂) : |M| ≤ √(L₁ * L₂) := by
  apply Real.abs_le_sqrt
  have := (diskriminanta (L₂ := L₂) (M := M) h1).1 fun x => by have := hW x 1; rw [redA_eq] at this; linarith
  linarith

/-- Faktor sklopa je med 0 in 1 (M ≥ 0), ker energija polja ni nikoli negativna.
trditev: UNI-UMFE-ET1/induktivnost#faktor-sklopa
besedilo: »$$k = \frac{M}{\sqrt{L_1 L_2}}, \qquad 0 \le k \le 1.$$« -/
theorem faktor_sklopa {L₁ L₂ M k : ℝ} (h1 : 0 < L₁) (h2 : 0 < L₂) (hM : 0 ≤ M) (hW : ∀ I₁ I₂, 0 ≤ redA L₁ L₂ M M I₁ I₂) (hk : k = M / √(L₁ * L₂)) :
    0 ≤ k ∧ k ≤ 1 := by
  have p : 0 < √(L₁ * L₂) := Real.sqrt_pos.2 (by positivity)
  exact ⟨by rw [hk]; positivity, by rw [hk, div_le_one p]; exact (le_abs_self M).trans (meja_M h1 hW)⟩

/-- pomozno -/
theorem energija_je (I₁ I₂ : ℝ) : 0 ≤ redA 2 3 1 1 I₁ I₂ := by rw [redA_eq]; nlinarith [sq_nonneg (I₁ + I₂), sq_nonneg I₁, sq_nonneg I₂]

example := faktor_sklopa two_pos three_pos (by norm_num) energija_je rfl

/-- Stresanje: od pretoka Φ₁ = L₁I₁/N₁ prve tuljave objame drugo delež p, od pretoka druge prvo delež q (med 0 in 1). Potem je k² = pq,
k = 1 natanko pri p = q = 1, k = 0 natanko tedaj, ko tok prve v drugi ne inducira ničesar.
trditev: UNI-UMFE-ET1/induktivnost#popoln-sklop
besedilo: »Pri $k = 1$ ves pretok ene tuljave objame tudi drugo (idealni transformator), pri $k = 0$ tuljavi ne vplivata druga na drugo.« -/
theorem popoln_sklop {L₁ L₂ M k p q : ℝ} {N₁ N₂ : ℕ} (n1 : N₁ ≠ 0) (n2 : N₂ ≠ 0) (h1 : 0 < L₁) (h2 : 0 < L₂) (hp : 0 ≤ p ∧ p ≤ 1) (hq : 0 ≤ q ∧ q ≤ 1)
    (h21 : ∀ I, sprez N₂ (p * (L₁ * I / N₁)) = M * I) (h12 : ∀ I, sprez N₁ (q * (L₂ * I / N₂)) = M * I) (hk : k = M / √(L₁ * L₂)) :
    k ^ 2 = p * q ∧ (k = 1 ↔ p = 1 ∧ q = 1) ∧ (k = 0 ↔ ∀ a, M * a = 0) := by
  have a : M = N₂ * (p * (L₁ / N₁)) := by have := h21 1; rw [sprez_eq] at this; simpa using this.symm
  have b : M = N₁ * (q * (L₂ / N₂)) := by have := h12 1; rw [sprez_eq] at this; simpa using this.symm
  have n1' : (0 : ℝ) < N₁ := by positivity
  have n2' : (0 : ℝ) < N₂ := by positivity
  have s : 0 < √(L₁ * L₂) := Real.sqrt_pos.2 (by positivity)
  have mm : M ^ 2 = p * q * (L₁ * L₂) := by rw [sq]; nth_rw 1 [a]; rw [b]; field_simp
  have m0 : 0 ≤ M := by rw [a]; exact mul_nonneg n2'.le (mul_nonneg hp.1 (by positivity))
  have k2 : k ^ 2 = p * q := by rw [hk, div_pow, Real.sq_sqrt (by positivity), mm]; field_simp
  have k0 : 0 ≤ k := by rw [hk]; positivity
  refine ⟨k2, ⟨fun h => ?_, fun ⟨h, h'⟩ => ?_⟩, ⟨fun h a => ?_, fun h => ?_⟩⟩
  · rw [h, one_pow] at k2
    constructor <;> nlinarith [mul_nonneg (sub_nonneg.2 hp.2) hq.1, mul_nonneg (sub_nonneg.2 hq.2) hp.1, hp.2, hq.2]
  · rw [h, h', mul_one] at k2; nlinarith
  · rw [hk, div_eq_zero_iff] at h; rcases h with h | h
    · rw [h, zero_mul]
    · exact absurd h s.ne'
  · rw [hk, show M = 0 by simpa using h 1, zero_div]

example := popoln_sklop (L₁ := 4) (L₂ := 1) (M := 1) (p := 1 / 2) (q := 1 / 2) (N₁ := 2) (N₂ := 1) (by norm_num) (by norm_num) (by norm_num) one_pos (by norm_num)
  (by norm_num) (fun I => by rw [sprez_eq]; push_cast; ring) (fun I => by rw [sprez_eq]; push_cast; ring) rfl

/-- Zaporedna vezava: skozi obe tuljavi teče isti tok (sopojno a₂ = a₁, protipojno drugo tuljavo obrnemo), napetosti se seštejeta.
trditev: UNI-UMFE-ET1/induktivnost#zaporedna
besedilo: »**Zaporedna vezava sklopljenih tuljav.** Če toka v obeh tuljavah krepita skupni pretok (**sopojna** vezava), je $L_{s} = L_1 + L_2 + 2M$; če se pretoka odštevata (**protipojna**), je $L_{p} = L_1 + L_2 - 2M$. Razlika obeh meritev da $M = (L_s - L_p)/4$; tako $M$ izmerimo z navadnim merilnikom induktivnosti.« -/
theorem zaporedna {L₁ L₂ M Ls Lp a us₁ us₂ up₁ up₂ : ℝ} (ha : a ≠ 0) (hs : Sklop L₁ L₂ M a a us₁ us₂) (hp : Sklop L₁ L₂ M a (-a) up₁ up₂)
    (hLs : us₁ + us₂ = Ls * a) (hLp : up₁ - up₂ = Lp * a) : Ls = L₁ + L₂ + 2 * M ∧ Lp = L₁ + L₂ - 2 * M ∧ M = (Ls - Lp) / 4 := by
  obtain ⟨rfl, rfl⟩ := hs
  obtain ⟨rfl, rfl⟩ := hp
  have x : Ls = L₁ + L₂ + 2 * M := mul_right_cancel₀ ha (by linarith)
  have y : Lp = L₁ + L₂ - 2 * M := mul_right_cancel₀ ha (by linarith)
  exact ⟨x, y, by rw [x, y]; ring⟩

example := zaporedna (L₁ := 3) (L₂ := 2) (M := 1) (a := 2) (Ls := 7) (Lp := 3) two_ne_zero ⟨rfl, rfl⟩ ⟨rfl, rfl⟩ (by norm_num) (by norm_num)

/-! ## Energija magnetnega polja -/

/-- Moč je ui.
trditev: UNI-UMFE-ET1/induktivnost#moc
besedilo: »Moč je $p = ui = Li\,\mathrm{d}i/\mathrm{d}t$« -/
theorem moc {N : ℕ} {L : ℝ} {i Φ : ℝ → ℝ} {i' u t : ℝ} (hL : ∀ t, sprez N (Φ t) = L * i t) (hi : HasDerivAt i i' t) (hu : Inducira N Φ u t) :
    u * i t = L * i t * i' := by rw [napetost hL hi hu]; ring

example := moc (N := 2) (L := 6) (i := fun t => 5 * t) (Φ := fun t => 15 * t) (t := 1) (fun t => by rw [sprez_eq]; push_cast; ring) (raste 5 1) (ind_je (raste 15 1))

/-- Integral po toku; isto da časovni integral moči za vsak zvezno odvedljiv potek toka od 0 do I.
trditev: UNI-UMFE-ET1/induktivnost#energija
besedilo: »$$W = \int_0^I L\,i\,\mathrm{d}i = \frac{1}{2}LI^2.$$« -/
theorem energija (L I : ℝ) : ∫ i in (0 : ℝ)..I, L * i = 1 / 2 * L * I ^ 2 ∧ ∀ (i i' : ℝ → ℝ) (T : ℝ), (∀ t, HasDerivAt i (i' t) t) → Continuous i' →
    i 0 = 0 → i T = I → ∫ t in (0 : ℝ)..T, L * i' t * i t = 1 / 2 * L * I ^ 2 := by
  refine ⟨by rw [intervalIntegral.integral_const_mul, integral_id]; ring, fun i i' T h hc h0 hT => ?_⟩
  have ci : Continuous i := continuous_iff_continuousAt.2 fun t => (h t).continuousAt
  have d : ∀ t, HasDerivAt (fun t => 1 / 2 * L * i t ^ 2) (L * i' t * i t) t := fun t => (((h t).fun_pow 2).const_mul (1 / 2 * L)).congr_deriv (by push_cast; ring)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => d t) (Continuous.intervalIntegrable (by fun_prop) _ _), h0, hT]; ring

example := (energija 2 3).2 (fun t => 3 * t) (fun _ => 3) 1 (raste 3) (by fun_prop) (by norm_num) (by norm_num)

/-- Toroid: energija, izražena z jakostjo H = NI/l in prostornino Al.
trditev: UNI-UMFE-ET1/induktivnost#energija-polja
besedilo: »Za toroid vstavimo $L = \mu N^2A/l$ in $H = NI/l$: $W = \tfrac{1}{2}\mu H^2 \cdot Al$« -/
theorem energija_polja {μ l A L H I : ℝ} {N : ℕ} (hl : 0 < l) (hL : L = μ * N ^ 2 * A / l) (hH : H = N * I / l) :
    1 / 2 * L * I ^ 2 = 1 / 2 * μ * H ^ 2 * (A * l) := by rw [hL, hH]; field_simp

example := energija_polja (μ := 1) (A := 1) (N := 3) (I := 2) two_pos rfl rfl

/-- Gostota energije: energija toroida na prostornino jedra (B = μH).
trditev: UNI-UMFE-ET1/induktivnost#gostota
besedilo: »$$w = \frac{B^2}{2\mu} = \frac{1}{2}BH.$$« -/
theorem gostota {μ l A L H I B : ℝ} {N : ℕ} (hm : 0 < μ) (hl : 0 < l) (hA : 0 < A) (hL : L = μ * N ^ 2 * A / l) (hH : H = N * I / l) (hB : B = μ * H) :
    1 / 2 * L * I ^ 2 / (A * l) = B ^ 2 / (2 * μ) ∧ B ^ 2 / (2 * μ) = 1 / 2 * B * H := by
  rw [energija_polja hl hL hH, hB]; constructor <;> field_simp

example := gostota (N := 3) (I := 2) one_pos two_pos three_pos rfl rfl rfl

/-- Pri isti gostoti B je gostota energije v zraku μ_r-krat tista v železu.
trditev: UNI-UMFE-ET1/induktivnost#v-rezi
besedilo: »Pri dani gostoti $B$ je gostota energije v zraku $\mu_r$-krat večja kot v železu.« -/
theorem v_rezi {μr B : ℝ} (hm : 0 < μr) : B ^ 2 / (2 * mu0) = μr * (B ^ 2 / (2 * (mu0 * μr))) := by
  have := mu0_pos; field_simp

example := v_rezi (B := 1) two_pos

/-- Energija sklopljenih tuljav kot delo virov; pri nasprotnem navijanju je medsebojni člen negativen.
trditev: UNI-UMFE-ET1/induktivnost#energija-sklop
besedilo: »$$W = \frac{1}{2}L_1I_1^2 + \frac{1}{2}L_2I_2^2 \pm MI_1I_2,$$« -/
theorem energija_sklop (L₁ L₂ M I₁ I₂ : ℝ) : redA L₁ L₂ M M I₁ I₂ = 1 / 2 * L₁ * I₁ ^ 2 + 1 / 2 * L₂ * I₂ ^ 2 + M * I₁ * I₂ ∧
    redA L₁ L₂ (-M) (-M) I₁ I₂ = 1 / 2 * L₁ * I₁ ^ 2 + 1 / 2 * L₂ * I₂ ^ 2 - M * I₁ * I₂ := by rw [redA_eq, redA_eq]; exact ⟨rfl, by ring⟩

/-- Premisli: če tok I enakomerno pade na nič v času δ, je velikost napetosti LI/δ, ki ob δ → 0 preseže vsako mejo.
trditev: UNI-UMFE-ET1/induktivnost#prekinitev
besedilo: »Ob nenadni prekinitvi bi bil $\mathrm{d}i/\mathrm{d}t$« -/
theorem prekinitev {L I : ℝ} (hL : 0 < L) (hI : 0 < I) : (∀ δ t, 0 < δ → HasDerivAt (fun t => I - I / δ * t) (-(I / δ)) t) ∧
    Filter.Tendsto (fun δ => |L * -(I / δ)|) (nhdsWithin 0 (Set.Ioi 0)) Filter.atTop := by
  refine ⟨fun δ t _ => ((raste (I / δ) t).const_sub I), ?_⟩
  have h : Filter.Tendsto (fun δ : ℝ => L * I * δ⁻¹) (nhdsWithin 0 (Set.Ioi 0)) Filter.atTop := tendsto_inv_nhdsGT_zero.const_mul_atTop (by positivity)
  refine h.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with δ hδ
  have : (0 : ℝ) < δ := hδ
  rw [mul_neg, abs_neg, abs_of_pos (by positivity)]; ring

example := (prekinitev two_pos three_pos).1 1 0 one_pos

/-! ## Primera 1 in 2 -/

/-- Primer 1, obrazci (pretok Φ = BA).
trditev: UNI-UMFE-ET1/induktivnost#obrazci-1
besedilo: »$R_m = \dfrac{l}{\mu_0\mu_r A}$, $L = \dfrac{N^2}{R_m}$, $B = \dfrac{NI}{R_m A}$, $W = \dfrac{1}{2}LI^2$« -/
theorem obrazci_1 {N : ℕ} {l μr A I B : ℝ} (hl : 0 < l) (hm : 0 < μr) (hA : 0 < A) (hI : I ≠ 0) (h : Krog N (Rm l μr A) I (B * A)) :
    Rm l μr A = l / (mu0 * μr * A) ∧ sprez N (B * A) / I = N ^ 2 / Rm l μr A ∧ B = N * I / (Rm l μr A * A) ∧
      ∫ i in (0 : ℝ)..I, sprez N (B * A) / I * i = 1 / 2 * (sprez N (B * A) / I) * I ^ 2 := by
  have p := Rm_pos hl hm hA
  refine ⟨rfl, iz_kroga p hI h rfl, ?_, (energija _ _).1⟩
  rw [← div_div, ← (krog_iff p).1 h]; field_simp

/-- pomozno -/
theorem krog_B {R A : ℝ} (hR : 0 < R) (hA : 0 < A) (N : ℕ) (I : ℝ) : Krog N R I (N * I / R / A * A) := (krog_iff hR).2 (by field_simp)

example := obrazci_1 one_pos two_pos three_pos two_ne_zero (krog_B (Rm_pos one_pos two_pos three_pos) three_pos 3 2)

/-- Primer 1, korak 1.
trditev: UNI-UMFE-ET1/induktivnost#primer1-1
besedilo: »Magnetni upor: $R_m = 0{,}10/(4\pi \cdot 10^{-7} \cdot 1000 \cdot 10^{-4})\,\mathrm{A/Wb} \approx 7{,}96 \cdot 10^5\,\mathrm{A/Wb}$.« -/
theorem primer1_1 : Rm 0.1 1000 (10 ^ (-4 : ℤ)) = 0.10 / (4 * π * 10 ^ (-7 : ℤ) * 1000 * 10 ^ (-4 : ℤ)) ∧
    |Rm 0.1 1000 (10 ^ (-4 : ℤ)) - 7.96 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 := ⟨by rw [Rm, mu0]; norm_num, toroid_upor.2⟩

/-- Primer 1, korak 2: induktivnost Ψ/I toroida.
trditev: UNI-UMFE-ET1/induktivnost#primer1-2
besedilo: »Induktivnost: $L = 500^2/(7{,}96 \cdot 10^5)\,\mathrm{H} \approx 0{,}314\,\mathrm{H}$.« -/
theorem primer1_2 {I Φ : ℝ} (hI : I ≠ 0) (h : Krog 500 (Rm 0.1 1000 (10 ^ (-4 : ℤ))) I Φ) : sprez 500 Φ / I = 500 ^ 2 / Rm 0.1 1000 (10 ^ (-4 : ℤ)) ∧
    |500 ^ 2 / (7.96 * 10 ^ 5) - 0.314| ≤ (0.0005 : ℝ) ∧ |sprez 500 Φ / I - 0.314| ≤ 0.0005 := by
  have e := iz_kroga (Rm_pos (by norm_num) (by norm_num) (by norm_num)) hI h rfl
  push_cast at e
  exact ⟨e, by norm_num [abs_le], pi_krat (e.trans toroid_L) (by norm_num) (by norm_num) (by norm_num)⟩

/-- pomozno -/
theorem toroid_je (I : ℝ) : Krog 500 (Rm 0.1 1000 (10 ^ (-4 : ℤ))) I ((500 : ℕ) * I / Rm 0.1 1000 (10 ^ (-4 : ℤ))) :=
  (krog_iff (Rm_pos (by norm_num) (by norm_num) (by norm_num))).2 rfl

example := primer1_2 one_ne_zero (toroid_je 1)

/-- pomozno -/
theorem toroid_F {I Φ : ℝ} (h : Krog 500 (Rm 0.1 1000 (10 ^ (-4 : ℤ))) I Φ) : Φ = I / 5000 * π := by
  rw [(krog_iff (Rm_pos (by norm_num) (by norm_num) (by norm_num))).1 h, obrni (by norm_num) toroid]; push_cast; ring

/-- Primer 1, korak 3: pretok pri 0,10 A in gostota iz Φ = BA.
trditev: UNI-UMFE-ET1/induktivnost#primer1-3
besedilo: »Pretok $\Phi = NI/R_m = 50/(7{,}96 \cdot 10^5)\,\mathrm{Wb} \approx 6{,}28 \cdot 10^{-5}\,\mathrm{Wb}$, gostota $B = \Phi/A \approx 0{,}628\,\mathrm{T}$« -/
theorem primer1_3 {Φ B : ℝ} (h : Krog 500 (Rm 0.1 1000 (10 ^ (-4 : ℤ))) 0.1 Φ) (hB : Φ = B * 10 ^ (-4 : ℤ)) : vzb 500 0.1 = 50 ∧
    Φ = vzb 500 0.1 / Rm 0.1 1000 (10 ^ (-4 : ℤ)) ∧ |50 / (7.96 * 10 ^ 5) - 6.28 * 10 ^ (-5 : ℤ)| ≤ (0.005 * 10 ^ (-5 : ℤ) : ℝ) ∧
    |Φ - 6.28 * 10 ^ (-5 : ℤ)| ≤ 0.005 * 10 ^ (-5 : ℤ) ∧ B = Φ / 10 ^ (-4 : ℤ) ∧ |B - 0.628| ≤ 0.0005 ∧ B < 1.5 := by
  have f := toroid_F h
  have b : B = 0.2 * π := by rw [hB] at f; norm_num at f ⊢; linarith
  have c := pi_krat (v := 0.628) (e := 0.0005) b (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [vzb_eq]; norm_num, ?_, by norm_num [abs_le], pi_krat f (by norm_num) (by norm_num) (by norm_num), by rw [hB]; field_simp, c, ?_⟩
  · rw [vzb_eq]; exact (krog_iff (Rm_pos (by norm_num) (by norm_num) (by norm_num))).1 h
  · have := (abs_le.1 c).2; norm_num at this ⊢; linarith

example := primer1_3 (toroid_je 0.1) (B := (500 : ℕ) * 0.1 / Rm 0.1 1000 (10 ^ (-4 : ℤ)) / 10 ^ (-4 : ℤ)) (by field_simp)

/-- Primer 1, korak 4.
trditev: UNI-UMFE-ET1/induktivnost#primer1-4
besedilo: »Energija: $W = 0{,}5 \cdot 0{,}314 \cdot 0{,}10^2\,\mathrm{J} \approx 1{,}57\,\mathrm{mJ}$.« -/
theorem primer1_4 : |0.5 * 0.314 * 0.10 ^ 2 - 1.57 * 10 ^ (-3 : ℤ)| ≤ (0.005 * 10 ^ (-3 : ℤ) : ℝ) ∧
    |(∫ i in (0 : ℝ)..0.1, 500 ^ 2 / Rm 0.1 1000 (10 ^ (-4 : ℤ)) * i) - 1.57 * 10 ^ (-3 : ℤ)| ≤ 0.005 * 10 ^ (-3 : ℤ) := by
  refine ⟨by norm_num [abs_le], pi_krat (c := 0.0005) ?_ (by norm_num) (by norm_num) (by norm_num)⟩
  rw [(energija _ _).1, toroid_L]; ring

/-- Primer 2, obrazci: gostota ne preseže B_max natanko tedaj, ko je tok največ B_max·A·R/N.
trditev: UNI-UMFE-ET1/induktivnost#obrazci-2
besedilo: »$R_r = \dfrac{l_r}{\mu_0 A}$, $L = \dfrac{N^2}{R_m}$, $I_{max} = \dfrac{B_{max} A R_m}{N}$, $w = \dfrac{B^2}{2\mu}$« -/
theorem obrazci_2 {N : ℕ} {R A Bmax l μ : ℝ} (hN : 0 < N) (hR : 0 < R) (hA : 0 < A) :
    Rm l 1 A = l / (mu0 * A) ∧ (∀ I Φ, I ≠ 0 → Krog N R I Φ → sprez N Φ / I = N ^ 2 / R) ∧
    (∀ I B, Krog N R I (B * A) → (B ≤ Bmax ↔ I ≤ Bmax * A * R / N)) ∧ (0 < μ → ∀ B H, B = μ * H → 1 / 2 * B * H = B ^ 2 / (2 * μ)) := by
  have n : (0 : ℝ) < N := by exact_mod_cast hN
  refine ⟨by rw [Rm, mul_one], fun I Φ hI h => iz_kroga hR hI h rfl, fun I B h => ?_, fun hm B H e => by rw [e]; field_simp⟩
  rw [Krog, vzb_eq] at h
  rw [le_div_iff₀ n, mul_comm I, ← h, show R * (B * A) = B * (A * R) by ring, mul_assoc]
  exact (mul_le_mul_iff_left₀ (by positivity)).symm

example := (obrazci_2 (N := 3) (R := 2) (A := 1) (Bmax := 5) (l := 1) (μ := 1) (by norm_num) two_pos one_pos).2.1 1 _ one_ne_zero ((krog_iff two_pos).2 rfl)

/-- Primer 2, korak 1.
trditev: UNI-UMFE-ET1/induktivnost#primer2-1
besedilo: »Upor reže: $R_r = 10^{-3}/(4\pi \cdot 10^{-7} \cdot 10^{-4})\,\mathrm{A/Wb} \approx 7{,}96 \cdot 10^6\,\mathrm{A/Wb}$, desetkrat več kot vse železo.« -/
theorem primer2_1 : Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) = 10 ^ (-3 : ℤ) / (4 * π * 10 ^ (-7 : ℤ) * 10 ^ (-4 : ℤ)) ∧
    |Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) - 7.96 * 10 ^ 6| ≤ 0.005 * 10 ^ 6 ∧
    Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) = 10 * Rm 0.1 1000 (10 ^ (-4 : ℤ)) := by
  refine ⟨by rw [Rm, mu0, mul_one], pi_del (Rm_pi _ _ _) (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  refine mul_right_cancel₀ pi_ne_zero ?_
  rw [mul_assoc, toroid, Rm_pi]; norm_num

/-- pomozno -/
theorem rezani_L : 500 ^ 2 / (Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ))) = 1 / 110 * π := by
  rw [obrni (by norm_num) rezani]; norm_num

/-- Primer 2, korak 2.
trditev: UNI-UMFE-ET1/induktivnost#primer2-2
besedilo: »Skupni upor: $7{,}96 \cdot 10^5 + 7{,}96 \cdot 10^6 \approx 8{,}75 \cdot 10^6\,\mathrm{A/Wb}$ (z nezaokroženima vrednostma); induktivnost $L' = 500^2/(8{,}75 \cdot 10^6)\,\mathrm{H} \approx 28{,}6\,\mathrm{mH}$.« -/
theorem primer2_2 : |7.96 * 10 ^ 5 + 7.96 * 10 ^ 6 - 8.75 * 10 ^ 6| ≤ (0.01 * 10 ^ 6 : ℝ) ∧
    |Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) - 8.75 * 10 ^ 6| ≤ 0.005 * 10 ^ 6 ∧
    |500 ^ 2 / (8.75 * 10 ^ 6) - 28.6 * 10 ^ (-3 : ℤ)| ≤ (0.05 * 10 ^ (-3 : ℤ) : ℝ) ∧
    |500 ^ 2 / (Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ))) - 28.6 * 10 ^ (-3 : ℤ)| ≤ 0.05 * 10 ^ (-3 : ℤ) :=
  ⟨by norm_num [abs_le], pi_del rezani (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_le],
    pi_krat rezani_L (by norm_num) (by norm_num) (by norm_num)⟩

/-- pomozno -/
theorem Imax {R c I : ℝ} (hR : R * π = c) (h : Krog 500 R I (1.2 * 10 ^ (-4 : ℤ))) : I * π = 1.2 * 10 ^ (-4 : ℤ) * c / 500 := by
  rw [Krog, vzb_eq] at h; push_cast at h
  rw [← hR]; linear_combination (-π / 500) * h
/-- pomozno -/
theorem W_pi {L a I b : ℝ} (hL : L = a * π) (hI : I * π = b) : 1 / 2 * L * I ^ 2 * π = 1 / 2 * a * b ^ 2 := by rw [hL, ← hI]; ring
/-- pomozno -/
theorem Imax_je {R : ℝ} (hR : 0 < R) : Krog 500 R (R * (1.2 * 10 ^ (-4 : ℤ)) / 500) (1.2 * 10 ^ (-4 : ℤ)) := by rw [Krog, vzb_eq]; push_cast; field_simp

/-- Primer 2, korak 3: tok, pri katerem je gostota v jedru 1,2 T, brez reže, in energija ½LI².
trditev: UNI-UMFE-ET1/induktivnost#primer2-3
besedilo: »Največji tok brez reže: $I_{max} = 1{,}2 \cdot 10^{-4} \cdot 7{,}96 \cdot 10^5/500\,\mathrm{A} \approx 0{,}191\,\mathrm{A}$; energija $0{,}5 \cdot 0{,}314 \cdot 0{,}191^2\,\mathrm{J} \approx 5{,}73\,\mathrm{mJ}$.« -/
theorem primer2_3 {I : ℝ} (h : Krog 500 (Rm 0.1 1000 (10 ^ (-4 : ℤ))) I (1.2 * 10 ^ (-4 : ℤ))) :
    |1.2 * 10 ^ (-4 : ℤ) * (7.96 * 10 ^ 5) / 500 - 0.191| ≤ (0.0005 : ℝ) ∧ |I - 0.191| ≤ 0.0005 ∧ |0.5 * 0.314 * 0.191 ^ 2 - 5.73 * 10 ^ (-3 : ℤ)| ≤
      (0.005 * 10 ^ (-3 : ℤ) : ℝ) ∧ |1 / 2 * (500 ^ 2 / Rm 0.1 1000 (10 ^ (-4 : ℤ))) * I ^ 2 - 5.73 * 10 ^ (-3 : ℤ)| ≤ 0.005 * 10 ^ (-3 : ℤ) := by
  have e := Imax toroid h
  exact ⟨by norm_num [abs_le], pi_del e (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_le],
    pi_del (W_pi toroid_L e) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := primer2_3 (Imax_je (Rm_pos (by norm_num) (by norm_num) (by norm_num)))

/-- Primer 2, korak 4: isto z režo.
trditev: UNI-UMFE-ET1/induktivnost#primer2-4
besedilo: »Z režo: $I'_{max} = 1{,}2 \cdot 10^{-4} \cdot 8{,}75 \cdot 10^6/500\,\mathrm{A} \approx 2{,}10\,\mathrm{A}$; energija $0{,}5 \cdot 0{,}0286 \cdot 2{,}10^2\,\mathrm{J} \approx 63\,\mathrm{mJ}$.« -/
theorem primer2_4 {I : ℝ} (h : Krog 500 (Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ))) I (1.2 * 10 ^ (-4 : ℤ))) :
    |1.2 * 10 ^ (-4 : ℤ) * (8.75 * 10 ^ 6) / 500 - 2.10| ≤ (0.005 : ℝ) ∧ |I - 2.10| ≤ 0.005 ∧ |0.5 * 0.0286 * 2.10 ^ 2 - 63 * 10 ^ (-3 : ℤ)| ≤
      (0.5 * 10 ^ (-3 : ℤ) : ℝ) ∧ |1 / 2 * (500 ^ 2 / (Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)))) * I ^ 2 - 63 * 10 ^ (-3 : ℤ)| ≤
      0.5 * 10 ^ (-3 : ℤ) := by
  have e := Imax rezani h
  exact ⟨by norm_num [abs_le], pi_del e (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_le],
    pi_del (W_pi rezani_L e) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- pomozno -/
theorem rezani_pos : 0 < Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) :=
  add_pos (Rm_pos (by norm_num) (by norm_num) (by norm_num)) (Rm_pos (by norm_num) (by norm_num) (by norm_num))

example := primer2_4 (Imax_je rezani_pos)

/-- pomozno -/
theorem w_pi (μr V : ℝ) (hm : μr ≠ 0) : 1.2 ^ 2 / (2 * (mu0 * μr)) * V * π = 1800000 * V / μr := by
  have := pi_ne_zero; unfold mu0; field_simp; norm_num; ring

/-- Primer 2, korak 5: gostota energije krat prostornina v reži in v železu (prostornini A·l_r in A·l).
trditev: UNI-UMFE-ET1/induktivnost#primer2-5
besedilo: »Kje je energija: v reži $w = 1{,}2^2/(2\mu_0) \approx 5{,}73 \cdot 10^5\,\mathrm{J/m^3}$, krat prostornina $10^{-7}\,\mathrm{m^3}$ da $57{,}3\,\mathrm{mJ}$; v železu je gostota $1000$-krat manjša, a prostornina $100$-krat večja: $5{,}73\,\mathrm{mJ}$.« -/
theorem primer2_5 : |1.2 ^ 2 / (2 * mu0) - 5.73 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 ∧ (10 ^ (-4 : ℤ) * 10 ^ (-3 : ℤ) : ℝ) = 10 ^ (-7 : ℤ) ∧
    |1.2 ^ 2 / (2 * mu0) * 10 ^ (-7 : ℤ) - 57.3 * 10 ^ (-3 : ℤ)| ≤ 0.05 * 10 ^ (-3 : ℤ) ∧ 1.2 ^ 2 / (2 * (mu0 * 1000)) = 1.2 ^ 2 / (2 * mu0) / 1000 ∧
    (10 ^ (-4 : ℤ) * 0.1 : ℝ) = 100 * 10 ^ (-7 : ℤ) ∧ |1.2 ^ 2 / (2 * (mu0 * 1000)) * (10 ^ (-4 : ℤ) * 0.1) - 5.73 * 10 ^ (-3 : ℤ)| ≤ 0.005 * 10 ^ (-3 : ℤ) := by
  have m := mu0_pos
  have a := w_pi 1 1 one_ne_zero
  have b := w_pi 1 (10 ^ (-7 : ℤ)) one_ne_zero
  rw [mul_one] at a b
  rw [mul_one] at a
  refine ⟨pi_del a (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num, pi_del b (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    by field_simp, by norm_num, pi_del (w_pi 1000 _ (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 2, odgovor: induktivnost je 11-krat manjša, tok in energija pa 11-krat večja; v reži je 10/11 energije, ki je vsota energij reže in železa.
trditev: UNI-UMFE-ET1/induktivnost#primer2-6
besedilo: »Odgovor: reža zmanjša induktivnost enajstkrat (na $28{,}6\,\mathrm{mH}$), a dovoli enajstkrat večji tok in shrani enajstkrat več energije ($63\,\mathrm{mJ}$ namesto $5{,}7\,\mathrm{mJ}$); od tega je $91\,\%$ v reži.« -/
theorem primer2_6 {I I' : ℝ} (h : Krog 500 (Rm 0.1 1000 (10 ^ (-4 : ℤ))) I (1.2 * 10 ^ (-4 : ℤ)))
    (h' : Krog 500 (Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ))) I' (1.2 * 10 ^ (-4 : ℤ))) :
    500 ^ 2 / Rm 0.1 1000 (10 ^ (-4 : ℤ)) = 11 * (500 ^ 2 / (Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)))) ∧ I' = 11 * I ∧
    1 / 2 * (500 ^ 2 / (Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)))) * I' ^ 2 =
      11 * (1 / 2 * (500 ^ 2 / Rm 0.1 1000 (10 ^ (-4 : ℤ))) * I ^ 2) ∧
    |1 / 2 * (500 ^ 2 / (Rm 0.1 1000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)))) * I' ^ 2 - 63 * 10 ^ (-3 : ℤ)| ≤ 0.5 * 10 ^ (-3 : ℤ) ∧
    |1 / 2 * (500 ^ 2 / Rm 0.1 1000 (10 ^ (-4 : ℤ))) * I ^ 2 - 5.7 * 10 ^ (-3 : ℤ)| ≤ 0.05 * 10 ^ (-3 : ℤ) ∧
    1.2 ^ 2 / (2 * mu0) * 10 ^ (-7 : ℤ) / (1.2 ^ 2 / (2 * mu0) * 10 ^ (-7 : ℤ) + 1.2 ^ 2 / (2 * (mu0 * 1000)) * (10 ^ (-4 : ℤ) * 0.1)) = 10 / 11 ∧
    |(10 / 11 : ℝ) - 0.91| ≤ 0.005 := by
  have m := mu0_pos
  have p := pi_ne_zero
  have e := Imax toroid h
  have e' := Imax rezani h'
  have w := W_pi toroid_L e
  have w' := W_pi rezani_L e'
  have f : I * π = 0.6 := by rw [e]; norm_num
  have f' : I' * π = 6.6 := by rw [e']; norm_num
  have g := w.trans (show _ = (0.018 : ℝ) by norm_num)
  have g' := w'.trans (show _ = (0.198 : ℝ) by norm_num)
  refine ⟨by rw [toroid_L, rezani_L]; ring, mul_right_cancel₀ p (by rw [f', mul_assoc, f]; norm_num),
    mul_right_cancel₀ p (by rw [g', mul_assoc, g]; norm_num), (primer2_4 h').2.2.2,
    pi_del w (by norm_num) (by norm_num) (by norm_num) (by norm_num), by field_simp; norm_num, by norm_num [abs_le]⟩

example := primer2_6 (Imax_je (Rm_pos (by norm_num) (by norm_num) (by norm_num))) (Imax_je rezani_pos)

/-! ## Primera 3 in 4 -/

/-- Primer 3, obrazci.
trditev: UNI-UMFE-ET1/induktivnost#obrazci-3
besedilo: »$L_s = L_1 + L_2 + 2M$, $L_p = L_1 + L_2 - 2M$, $k = \dfrac{M}{\sqrt{L_1L_2}}$, $u_2 = M\dfrac{\mathrm{d}i_1}{\mathrm{d}t}$, $W = \dfrac{1}{2}L_1I_1^2 + \dfrac{1}{2}L_2I_2^2 + MI_1I_2$« -/
theorem obrazci_3 {L₁ L₂ M Ls Lp a us₁ us₂ up₁ up₂ k : ℝ} (ha : a ≠ 0) (hs : Sklop L₁ L₂ M a a us₁ us₂) (hp : Sklop L₁ L₂ M a (-a) up₁ up₂)
    (hLs : us₁ + us₂ = Ls * a) (hLp : up₁ - up₂ = Lp * a) (h1 : 0 < L₁) (h2 : 0 < L₂) (hk : M = k * √(L₁ * L₂)) :
    Ls = L₁ + L₂ + 2 * M ∧ Lp = L₁ + L₂ - 2 * M ∧ k = M / √(L₁ * L₂) ∧ (∀ a₁ u₁ u₂, Sklop L₁ L₂ M a₁ 0 u₁ u₂ → u₂ = M * a₁) ∧
      ∀ I₁ I₂, redA L₁ L₂ M M I₁ I₂ = 1 / 2 * L₁ * I₁ ^ 2 + 1 / 2 * L₂ * I₂ ^ 2 + M * I₁ * I₂ := by
  obtain ⟨x, y, -⟩ := zaporedna ha hs hp hLs hLp
  have : 0 < √(L₁ * L₂) := Real.sqrt_pos.2 (by positivity)
  exact ⟨x, y, by rw [hk]; field_simp, fun a₁ u₁ u₂ h => by rw [h.2]; ring, fun I₁ I₂ => redA_eq _ _ _ _ _ _⟩

example := obrazci_3 (L₁ := 3) (L₂ := 2) (M := 1) (a := 2) (Ls := 7) (Lp := 3) (k := 1 / √(3 * 2)) two_ne_zero ⟨rfl, rfl⟩ ⟨rfl, rfl⟩ (by norm_num) (by norm_num)
  three_pos two_pos (by field_simp)

/-- Primer 3, korak 1: vsota meritev.
trditev: UNI-UMFE-ET1/induktivnost#primer3-1
besedilo: »Večja vrednost je sopojna vezava. Vsota obeh meritev odstrani $M$: $L_1 + L_2 = (0{,}52 + 0{,}12)/2\,\mathrm{H} = 0{,}32\,\mathrm{H}$, zato $L_2 = 0{,}12\,\mathrm{H}$.« -/
theorem primer3_1 {L₁ L₂ M : ℝ} (h1 : L₁ = 0.20) (hs : L₁ + L₂ + 2 * M = 0.52) (hp : L₁ + L₂ - 2 * M = 0.12) :
    L₁ + L₂ = (0.52 + 0.12) / 2 ∧ L₁ + L₂ = 0.32 ∧ L₂ = 0.12 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num at * <;> linarith

example := primer3_1 (L₁ := 0.20) (L₂ := 0.12) (M := 0.10) rfl (by norm_num) (by norm_num)

/-- Primer 3, korak 2: razlika meritev.
trditev: UNI-UMFE-ET1/induktivnost#primer3-2
besedilo: »Razlika odstrani lastni induktivnosti: $M = (0{,}52 - 0{,}12)/4\,\mathrm{H} = 0{,}10\,\mathrm{H}$.« -/
theorem primer3_2 {L₁ L₂ M : ℝ} (hs : L₁ + L₂ + 2 * M = 0.52) (hp : L₁ + L₂ - 2 * M = 0.12) : M = (0.52 - 0.12) / 4 ∧ M = 0.10 := by
  constructor <;> norm_num at * <;> linarith

example := primer3_2 (L₁ := 0.20) (L₂ := 0.12) (M := 0.10) (by norm_num) (by norm_num)

/-- pomozno -/
theorem sklop_k {L₁ L₂ M : ℝ} (h1 : L₁ = 0.20) (hs : L₁ + L₂ + 2 * M = 0.52) (hp : L₁ + L₂ - 2 * M = 0.12) :
    M / √(L₁ * L₂) = 0.10 / √(0.20 * 0.12) ∧ 0.6454 ≤ M / √(L₁ * L₂) ∧ M / √(L₁ * L₂) ≤ 0.6455 := by
  have e : M / √(L₁ * L₂) = 0.10 / √(0.20 * 0.12) := by rw [(primer3_1 h1 hs hp).2.2, (primer3_2 hs hp).2, h1]
  have s1 : (0.154919 : ℝ) < √(0.20 * 0.12) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have s2 : √(0.20 * 0.12) < (0.15492 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have p : 0 < √((0.20 : ℝ) * 0.12) := by positivity
  refine ⟨e, ?_⟩
  rw [e, le_div_iff₀ p, div_le_iff₀ p]; constructor <;> linarith

/-- Primer 3, korak 3.
trditev: UNI-UMFE-ET1/induktivnost#primer3-3
besedilo: »Faktor sklopa: $k = 0{,}10/\sqrt{0{,}20 \cdot 0{,}12} \approx 0{,}645$« -/
theorem primer3_3 {L₁ L₂ M : ℝ} (h1 : L₁ = 0.20) (hs : L₁ + L₂ + 2 * M = 0.52) (hp : L₁ + L₂ - 2 * M = 0.12) :
    M / √(L₁ * L₂) = 0.10 / √(0.20 * 0.12) ∧ |M / √(L₁ * L₂) - 0.645| ≤ 0.0005 := by
  obtain ⟨e, a, b⟩ := sklop_k h1 hs hp
  exact ⟨e, by rw [abs_le]; constructor <;> linarith⟩

example := primer3_3 (L₁ := 0.20) (L₂ := 0.12) (M := 0.10) rfl (by norm_num) (by norm_num)

/-- Primer 3, korak 4: enakomerno naraščanje od 0 do 2,0 A v 5,0 ms.
trditev: UNI-UMFE-ET1/induktivnost#primer3-4
besedilo: »b) Hitrost spreminjanja toka: $\mathrm{d}i_1/\mathrm{d}t = 2{,}0/0{,}005\,\mathrm{A/s} = 400\,\mathrm{A/s}$.« -/
theorem primer3_4 {i : ℝ → ℝ} {a : ℝ} (hi : ∀ t, i t = a * t) (h : i (5.0 * 10 ^ (-3 : ℤ)) = 2.0) (t : ℝ) :
    HasDerivAt i a t ∧ a = 2.0 / 0.005 ∧ a = 400 := by
  have e : a = 400 := by rw [hi] at h; norm_num at h; linarith
  exact ⟨by rw [show i = fun t => a * t from funext hi]; exact raste a t, by rw [e]; norm_num, e⟩

example := primer3_4 (i := fun t => 400 * t) (fun _ => rfl) (by norm_num) 0

/-- Primer 3, korak 5: druga tuljava je odprta (i₂ = 0, zato i₂' = 0), na prvo ne vpliva.
trditev: UNI-UMFE-ET1/induktivnost#primer3-5
besedilo: »Inducirana napetost: $u_2 = 0{,}10 \cdot 400\,\mathrm{V} = 40\,\mathrm{V}$. Sponke so odprte, zato tok v drugi ne teče in ne vpliva nazaj na prvo.« -/
theorem primer3_5 {L₁ L₂ M u₁ u₂ : ℝ} (hs : L₁ + L₂ + 2 * M = 0.52) (hp : L₁ + L₂ - 2 * M = 0.12) (h : Sklop L₁ L₂ M 400 0 u₁ u₂) :
    u₂ = 0.10 * 400 ∧ u₂ = 40 ∧ u₁ = L₁ * 400 := by
  rw [h.1, h.2, (primer3_2 hs hp).2]; norm_num

example := primer3_5 (L₁ := 0.20) (L₂ := 0.12) (M := 0.10) (by norm_num) (by norm_num) ⟨rfl, rfl⟩

/-- Primer 3, korak 6: delo virov do I₁ = 1,0 in I₂ = 0,50.
trditev: UNI-UMFE-ET1/induktivnost#primer3-6
besedilo: »c) Energija: $W = 0{,}5 \cdot 0{,}20 \cdot 1{,}0^2 + 0{,}5 \cdot 0{,}12 \cdot 0{,}50^2 + 0{,}10 \cdot 1{,}0 \cdot 0{,}50 = 0{,}165\,\mathrm{J}$.« -/
theorem primer3_6 {L₁ L₂ M : ℝ} (h1 : L₁ = 0.20) (hs : L₁ + L₂ + 2 * M = 0.52) (hp : L₁ + L₂ - 2 * M = 0.12) :
    redA L₁ L₂ M M 1.0 0.50 = 0.5 * 0.20 * 1.0 ^ 2 + 0.5 * 0.12 * 0.50 ^ 2 + 0.10 * 1.0 * 0.50 ∧ redA L₁ L₂ M M 1.0 0.50 = 0.165 := by
  rw [redA_eq, (primer3_1 h1 hs hp).2.2, (primer3_2 hs hp).2, h1]; norm_num

example := primer3_6 (L₁ := 0.20) (L₂ := 0.12) (M := 0.10) rfl (by norm_num) (by norm_num)

/-- Primer 3, odgovor; prispevek sklopa k energiji je MI₁I₂.
trditev: UNI-UMFE-ET1/induktivnost#primer3-7
besedilo: »Odgovor: $L_2 = 0{,}12\,\mathrm{H}$, $M = 0{,}10\,\mathrm{H}$, $k \approx 0{,}65$; inducirana napetost je $40\,\mathrm{V}$; energija polja $0{,}165\,\mathrm{J}$, od tega $0{,}05\,\mathrm{J}$ prispeva sklop.« -/
theorem primer3_7 {L₁ L₂ M u₁ u₂ : ℝ} (h1 : L₁ = 0.20) (hs : L₁ + L₂ + 2 * M = 0.52) (hp : L₁ + L₂ - 2 * M = 0.12) (h : Sklop L₁ L₂ M 400 0 u₁ u₂) :
    L₂ = 0.12 ∧ M = 0.10 ∧ |M / √(L₁ * L₂) - 0.65| ≤ 0.005 ∧ u₂ = 40 ∧ redA L₁ L₂ M M 1.0 0.50 = 0.165 ∧
      redA L₁ L₂ M M 1.0 0.50 - redA L₁ L₂ 0 0 1.0 0.50 = 0.05 := by
  have k := (sklop_k h1 hs hp).2
  refine ⟨(primer3_1 h1 hs hp).2.2, (primer3_2 hs hp).2, abs_le.2 ⟨by linarith [k.1], by linarith [k.2]⟩, (primer3_5 hs hp h).2.1, (primer3_6 h1 hs hp).2, ?_⟩
  rw [redA_eq, redA_eq, (primer3_2 hs hp).2]; norm_num

example := primer3_7 (L₁ := 0.20) (L₂ := 0.12) (M := 0.10) rfl (by norm_num) (by norm_num) ⟨rfl, rfl⟩

/-- Primer 4, obrazca: pri enakomerni spremembi toka za D v času d je napetost L·D/d; energija ½LI².
trditev: UNI-UMFE-ET1/induktivnost#obrazci-4
besedilo: »$u \approx L\dfrac{\Delta i}{\Delta t}$, $W = \dfrac{1}{2}LI^2$« -/
theorem obrazci_4 {N : ℕ} {L I₀ D d u t : ℝ} {Φ : ℝ → ℝ} (hL : ∀ t, sprez N (Φ t) = L * (I₀ + D / d * t)) (hu : Inducira N Φ u t) :
    u = L * (D / d) ∧ ∀ I, ∫ i in (0 : ℝ)..I, L * i = 1 / 2 * L * I ^ 2 :=
  ⟨napetost hL ((raste (D / d) t).const_add I₀) hu, fun I => (energija L I).1⟩

example := obrazci_4 (N := 2) (L := 2) (I₀ := 1) (D := 3) (d := 1) (t := 0) (Φ := fun t => 1 + 3 / 1 * t) (fun t => by rw [sprez_eq]; push_cast; ring)
  (ind_je ((raste (3 / 1) 0).const_add 1))

/-- Primer 4, korak 1: sprememba toka (po velikosti).
trditev: UNI-UMFE-ET1/induktivnost#primer4-1
besedilo: »Tok pade z $0{,}060\,\mathrm{A}$ na nič, torej $\Delta i = 0{,}060\,\mathrm{A}$.« -/
theorem primer4_1 {i : ℝ → ℝ} {d : ℝ} (h0 : i 0 = 0.060) (hd : i d = 0) : |i d - i 0| = 0.060 := by rw [h0, hd]; norm_num

example := primer4_1 (i := fun t => 0.060 - 0.060 * t) (d := 1) (by norm_num) (by norm_num)

/-- Primer 4, korak 2: pri enakomernem padcu v 10 µs je velikost napetosti 3000, več od 40.
trditev: UNI-UMFE-ET1/induktivnost#primer4-2
besedilo: »Napetost: $u \approx 0{,}50 \cdot 0{,}060/(10 \cdot 10^{-6})\,\mathrm{V} = 3000\,\mathrm{V}$. Tranzistor za $40\,\mathrm{V}$ tega ne zdrži.« -/
theorem primer4_2 {N : ℕ} {u t : ℝ} {Φ : ℝ → ℝ} (hL : ∀ t, sprez N (Φ t) = 0.50 * (0.060 + -0.060 / (10 * 10 ^ (-6 : ℤ)) * t)) (hu : Inducira N Φ u t) :
    |u| = 0.50 * 0.060 / (10 * 10 ^ (-6 : ℤ)) ∧ |u| = 3000 ∧ 40 < |u| := by
  have e : u = -3000 := by rw [(obrazci_4 hL hu).1]; norm_num
  rw [e]; norm_num

example := primer4_2 (N := 1) (t := 0) (Φ := fun t => 0.03 + -3000 * t) (fun t => by rw [sprez_eq]; norm_num; ring) (ind_je ((raste (-3000) 0).const_add 0.03))

/-- Primer 4, energija.
trditev: UNI-UMFE-ET1/induktivnost#primer4-3
besedilo: »$W = 0{,}5 \cdot 0{,}50 \cdot 0{,}060^2\,\mathrm{J} = 0{,}90\,\mathrm{mJ}$« -/
theorem primer4_3 : ∫ i in (0 : ℝ)..0.060, 0.50 * i = 0.5 * 0.50 * 0.060 ^ 2 ∧ ∫ i in (0 : ℝ)..0.060, 0.50 * i = 0.90 * 10 ^ (-3 : ℤ) := by
  rw [(energija _ _).1]; norm_num

/-! ## Pogoste napake in povzetek -/

/-- Napaka 2: dvakrat več ovojev da dvakraten pretok in štirikratno induktivnost, ne dvakratne.
trditev: UNI-UMFE-ET1/induktivnost#napaka-ovoji
besedilo: »Ne: $L = N^2/R_m$, zato štirikrat. Ovoji dvakrat povečajo pretok in dvakrat več ovojev ga objame.« -/
theorem napaka_ovoji {N : ℕ} {R I Φ F : ℝ} (hN : 0 < N) (hR : 0 < R) (hI : I ≠ 0) (h : Krog N R I Φ) (h' : Krog (2 * N) R I F) :
    F = 2 * Φ ∧ sprez (2 * N) F / I = 4 * (sprez N Φ / I) ∧ sprez (2 * N) F / I ≠ 2 * (sprez N Φ / I) ∧ sprez N Φ / I = N ^ 2 / R := by
  have a := iz_kroga hR hI h rfl
  have b : sprez (2 * N) F / I = 4 * (sprez N Φ / I) := by rw [a, iz_kroga hR hI h' rfl]; push_cast; ring
  refine ⟨by rw [(krog_iff hR).1 h, (krog_iff hR).1 h']; push_cast; ring, b, ?_, a⟩
  have : (0 : ℝ) < N ^ 2 / R := by positivity
  rw [b, a]; intro k; linarith

example := napaka_ovoji (N := 3) (I := 2) (by norm_num) two_pos two_ne_zero ((krog_iff two_pos).2 rfl) ((krog_iff two_pos).2 rfl)

/-- Povzetek 1.
trditev: UNI-UMFE-ET1/induktivnost#povzetek-1
besedilo: »Spreženi pretok $\Psi = N\Phi$; lastna induktivnost $L = \Psi/I$, enota henry; napetost $u = L\,\mathrm{d}i/\mathrm{d}t$.« -/
theorem povzetek_1 {N : ℕ} {L I : ℝ} {i Φ : ℝ → ℝ} {i' u t : ℝ} (hI : i t = I) (hI0 : I ≠ 0) (hL : ∀ t, sprez N (Φ t) = L * i t) (hi : HasDerivAt i i' t)
    (hu : Inducira N Φ u t) : sprez N (Φ t) = N * Φ t ∧ L = sprez N (Φ t) / I ∧ u = L * i' :=
  ⟨sprez_eq _ _, by rw [hL, hI]; field_simp, napetost hL hi hu⟩

example := povzetek_1 (N := 2) (L := 6) (i := fun t => 5 * t) (Φ := fun t => 15 * t) (t := 1) rfl (by norm_num) (fun t => by rw [sprez_eq]; push_cast; ring) (raste 5 1)
  (ind_je (raste 15 1))

/-- Povzetek 2: obrazca in vpliv reže δ z upora μ_r-krat daljšega železa.
trditev: UNI-UMFE-ET1/induktivnost#povzetek-2
besedilo: »Iz magnetnega kroga $L = N^2/R_m$; toroid ali dolga tuljava $L = \mu_0\mu_r N^2 A/l$; zračna reža močno zmanjša $L$.« -/
theorem povzetek_2 {N : ℕ} {l μr A I Φ F δ : ℝ} (hN : 0 < N) (hl : 0 < l) (hm : 0 < μr) (hA : 0 < A) (hd : 0 < δ) (hI : I ≠ 0) (h : Krog N (Rm l μr A) I Φ)
    (h' : Krog N (Rm l μr A + Rm δ 1 A) I F) : sprez N Φ / I = N ^ 2 / Rm l μr A ∧ sprez N Φ / I = mu0 * μr * N ^ 2 * A / l ∧
      sprez N F / I < sprez N Φ / I ∧ sprez N Φ / I = (1 + μr * δ / l) * (sprez N F / I) := by
  have p := Rm_pos hl hm hA
  have q := Rm_pos hd one_pos hA
  have m := mu0_pos
  have a := iz_kroga p hI h rfl
  have b := iz_kroga (add_pos p q) hI h' rfl
  refine ⟨a, by rw [a, Rm, div_div_eq_mul_div]; ring, ?_, ?_⟩
  · rw [a, b]; exact div_lt_div_of_pos_left (by positivity) p (by linarith)
  · rw [a, b]
    have : Rm l μr A + Rm δ 1 A = (1 + μr * δ / l) * Rm l μr A := by unfold Rm; field_simp
    rw [this]; field_simp

example := povzetek_2 (N := 3) (I := 2) (by norm_num) one_pos two_pos three_pos one_pos two_ne_zero ((krog_iff (Rm_pos one_pos two_pos three_pos)).2 rfl)
  ((krog_iff (add_pos (Rm_pos one_pos two_pos three_pos) (Rm_pos one_pos one_pos three_pos))).2 rfl)

/-- Povzetek 3: na skupnem jedru sta obe razmerji enaki M, napetost je Mi₁'.
trditev: UNI-UMFE-ET1/induktivnost#povzetek-3
besedilo: »Medsebojna induktivnost $M = \Psi_{21}/I_1 = \Psi_{12}/I_2$ (vzajemnost), $u_2 = M\,\mathrm{d}i_1/\mathrm{d}t$« -/
theorem povzetek_3 {N₁ N₂ : ℕ} {R I₁ I₂ Φ₁ Φ₂ M : ℝ} {i F : ℝ → ℝ} {i' u t : ℝ} (hR : 0 < R) (h1 : I₁ ≠ 0) (h2 : I₂ ≠ 0) (h : Krog N₁ R I₁ Φ₁)
    (h' : Krog N₂ R I₂ Φ₂) (hM : M = sprez N₂ Φ₁ / I₁) (hF : ∀ t, Krog N₁ R (i t) (F t)) (hi : HasDerivAt i i' t) (hu : Inducira N₂ F u t) :
    M = sprez N₁ Φ₂ / I₂ ∧ u = M * i' :=
  ⟨by rw [hM, skupno_jedro hR h1 h, skupno_jedro hR h2 h']; ring, (definicija_M hR h1 h hM hF hi hu).2⟩

example := povzetek_3 (N₂ := 7) (N₁ := 3) (I₁ := 4) (I₂ := 5) (t := 1) two_pos (by norm_num) (by norm_num) ((krog_iff two_pos).2 rfl) ((krog_iff two_pos).2 rfl) rfl
  (krog_je 3 2 5 two_pos) (raste 5 1) (ind_je (raste _ 1))

/-- Povzetek 4.
trditev: UNI-UMFE-ET1/induktivnost#povzetek-4
besedilo: »Faktor sklopa $k = M/\sqrt{L_1L_2}$, $0 \le k \le 1$; zaporedno $L = L_1 + L_2 \pm 2M$, $M = (L_s - L_p)/4$.« -/
theorem povzetek_4 {L₁ L₂ M Ls Lp a us₁ us₂ up₁ up₂ : ℝ} (ha : a ≠ 0) (h1 : 0 < L₁) (h2 : 0 < L₂) (hM : 0 ≤ M) (hW : ∀ I₁ I₂, 0 ≤ redA L₁ L₂ M M I₁ I₂)
    (hs : Sklop L₁ L₂ M a a us₁ us₂) (hp : Sklop L₁ L₂ M a (-a) up₁ up₂) (hLs : us₁ + us₂ = Ls * a) (hLp : up₁ - up₂ = Lp * a) :
    0 ≤ M / √(L₁ * L₂) ∧ M / √(L₁ * L₂) ≤ 1 ∧ Ls = L₁ + L₂ + 2 * M ∧ Lp = L₁ + L₂ - 2 * M ∧ M = (Ls - Lp) / 4 :=
  ⟨(faktor_sklopa h1 h2 hM hW rfl).1, (faktor_sklopa h1 h2 hM hW rfl).2, zaporedna ha hs hp hLs hLp⟩

example := povzetek_4 (L₁ := 2) (L₂ := 3) (M := 1) (a := 2) (Ls := 7) (Lp := 3) two_ne_zero two_pos three_pos (by norm_num) energija_je ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
  (by norm_num) (by norm_num)

/-- Povzetek 5.
trditev: UNI-UMFE-ET1/induktivnost#povzetek-5
besedilo: »Energija $W = \tfrac{1}{2}LI^2$, gostota $w = B^2/(2\mu)$; sklopljeni tuljavi $W = \tfrac{1}{2}L_1I_1^2 + \tfrac{1}{2}L_2I_2^2 \pm MI_1I_2$.« -/
theorem povzetek_5 {μ l A L H I B : ℝ} {N : ℕ} (hm : 0 < μ) (hl : 0 < l) (hA : 0 < A) (hL : L = μ * N ^ 2 * A / l) (hH : H = N * I / l) (hB : B = μ * H) :
    ∫ i in (0 : ℝ)..I, L * i = 1 / 2 * L * I ^ 2 ∧ (∫ i in (0 : ℝ)..I, L * i) / (A * l) = B ^ 2 / (2 * μ) ∧ ∀ L₁ L₂ M I₁ I₂ : ℝ,
      redA L₁ L₂ M M I₁ I₂ = 1 / 2 * L₁ * I₁ ^ 2 + 1 / 2 * L₂ * I₂ ^ 2 + M * I₁ * I₂ ∧
      redA L₁ L₂ (-M) (-M) I₁ I₂ = 1 / 2 * L₁ * I₁ ^ 2 + 1 / 2 * L₂ * I₂ ^ 2 - M * I₁ * I₂ :=
  ⟨(energija L I).1, by rw [(energija L I).1, (gostota hm hl hA hL hH hB).1], energija_sklop⟩

example := povzetek_5 (N := 3) (I := 2) one_pos two_pos three_pos rfl rfl rfl

/-! ## Naloga 1: koaksialni kabel -/

/-- pomozno -/
theorem koaks_B {a b I : ℝ} {B : ℝ → ℝ} (h : Koaks a b I B) (ha : 0 < a) {r : ℝ} (hr : 0 < r) : (a < r → r ≤ b → B r = mu0 * I / (2 * π * r)) ∧
    (r ≤ a → B r = mu0 * I * r / (2 * π * a ^ 2)) ∧ (a < r → b < r → B r = 0) := by
  have p := pi_pos
  have e : B r = mu0 * objet a b I r / (2 * π * r) := by rw [eq_div_iff (by positivity)]; exact h r hr
  refine ⟨fun x y => ?_, fun x => ?_, fun x y => ?_⟩ <;> rw [e, objet]
  · simp [not_le.2 x, y]
  · simp only [x, ite_true]; field_simp
  · simp [not_le.2 x, not_le.2 y]
/-- pomozno -/
theorem koaks_je (a b I : ℝ) : Koaks a b I (fun r => mu0 * objet a b I r / (2 * π * r)) := fun r hr => by field_simp

/-- Naloga 1, korak 1: polje iz Amperovega zakona v vseh treh območjih.
trditev: UNI-UMFE-ET1/induktivnost#kabel-1
besedilo: »Po Amperovem zakonu je med vodnikoma ($a < r < b$) $B = \mu_0 I/(2\pi r)$, v notranjem vodniku ($r < a$) $B = \mu_0 I r/(2\pi a^2)$, zunaj plašča $B = 0$.« -/
theorem kabel_1 {a b I : ℝ} {B : ℝ → ℝ} (h : Koaks a b I B) (ha : 0 < a) (hab : a < b) : (∀ r, a < r → r < b → B r = mu0 * I / (2 * π * r)) ∧
    (∀ r, 0 < r → r < a → B r = mu0 * I * r / (2 * π * a ^ 2)) ∧ ∀ r, b < r → B r = 0 :=
  ⟨fun _ x y => (koaks_B h ha (ha.trans x)).1 x y.le, fun _ x y => (koaks_B h ha x).2.1 y.le,
    fun _ x => (koaks_B h ha (ha.trans (hab.trans x))).2.2 (hab.trans x) x⟩

example := (kabel_1 (koaks_je 1 2 3) one_pos one_lt_two).1 1.5 (by norm_num) (by norm_num)

/-- Naloga 1, korak 2: presek med polmeroma r in r + h, pomnožen z w, ima po h odvod w·2πr.
trditev: UNI-UMFE-ET1/induktivnost#kabel-2
besedilo: »Energija na enoto dolžine v tanki lupini s polmerom $r$ je $w \cdot 2\pi r\,\mathrm{d}r$« -/
theorem kabel_2 (w r : ℝ) : HasDerivAt (fun h => w * (π * (r + h) ^ 2 - π * r ^ 2)) (w * (2 * π * r)) 0 := by
  have d : HasDerivAt (fun h : ℝ => r + h) 1 0 := (hasDerivAt_id 0).const_add r
  exact (((d.fun_pow 2).const_mul π).sub_const (π * r ^ 2)).const_mul w |>.congr_deriv (by push_cast; ring)

/-- Naloga 1, korak 3: energija na enoto dolžine med vodnikoma.
trditev: UNI-UMFE-ET1/induktivnost#kabel-3
besedilo: »Med vodnikoma: $W'_z = \int_a^b \frac{\mu_0 I^2}{8\pi^2 r^2}\,2\pi r\,\mathrm{d}r = \frac{\mu_0 I^2}{4\pi}\ln\frac{b}{a}$.« -/
theorem kabel_3 {a b I : ℝ} {B : ℝ → ℝ} (h : Koaks a b I B) (ha : 0 < a) (hab : a < b) :
    ∫ r in a..b, B r ^ 2 / (2 * mu0) * (2 * π * r) = ∫ r in a..b, mu0 * I ^ 2 / (8 * π ^ 2 * r ^ 2) * (2 * π * r) ∧
    ∫ r in a..b, B r ^ 2 / (2 * mu0) * (2 * π * r) = mu0 * I ^ 2 / (4 * π) * log (b / a) := by
  have m := mu0_pos
  have e : ∀ r ∈ Set.uIcc a b, B r = mu0 * I / (2 * π * r) := fun r hr => by
    rw [Set.uIcc_of_le hab.le] at hr
    rcases hr.1.eq_or_lt with k | k
    · rw [← k, (koaks_B h ha ha).2.1 le_rfl]; field_simp
    · exact (koaks_B h ha (ha.trans k)).1 k hr.2
  have p := pi_pos
  have x : ∫ r in a..b, B r ^ 2 / (2 * mu0) * (2 * π * r) = ∫ r in a..b, mu0 * I ^ 2 / (8 * π ^ 2 * r ^ 2) * (2 * π * r) :=
    intervalIntegral.integral_congr fun r hr => by
      have : 0 < r := by rw [Set.uIcc_of_le hab.le] at hr; exact ha.trans_le hr.1
      simp only [e r hr]; field_simp; norm_num
  refine ⟨x, ?_⟩
  rw [x, ← integral_inv_of_pos ha (ha.trans hab), ← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun r hr => ?_
  have : 0 < r := by rw [Set.uIcc_of_le hab.le] at hr; exact ha.trans_le hr.1
  field_simp; ring

example := kabel_3 (koaks_je 1 2 3) one_pos one_lt_two

/-- Naloga 1, korak 4: energija na enoto dolžine v notranjem vodniku.
trditev: UNI-UMFE-ET1/induktivnost#kabel-4
besedilo: »V notranjem vodniku: $W'_n = \int_0^a \frac{\mu_0 I^2 r^2}{8\pi^2 a^4}\,2\pi r\,\mathrm{d}r = \frac{\mu_0 I^2}{16\pi}$.« -/
theorem kabel_4 {a b I : ℝ} {B : ℝ → ℝ} (h : Koaks a b I B) (ha : 0 < a) :
    ∫ r in (0 : ℝ)..a, B r ^ 2 / (2 * mu0) * (2 * π * r) = ∫ r in (0 : ℝ)..a, mu0 * I ^ 2 * r ^ 2 / (8 * π ^ 2 * a ^ 4) * (2 * π * r) ∧
    ∫ r in (0 : ℝ)..a, B r ^ 2 / (2 * mu0) * (2 * π * r) = mu0 * I ^ 2 / (16 * π) := by
  have m := mu0_pos
  have p := pi_pos
  have x : ∫ r in (0 : ℝ)..a, B r ^ 2 / (2 * mu0) * (2 * π * r) = ∫ r in (0 : ℝ)..a, mu0 * I ^ 2 * r ^ 2 / (8 * π ^ 2 * a ^ 4) * (2 * π * r) :=
    intervalIntegral.integral_congr fun r hr => by
      rw [Set.uIcc_of_le ha.le] at hr
      rcases hr.1.eq_or_lt with k | k
      · simp [← k]
      · simp only [(koaks_B h ha k).2.1 hr.2]; field_simp; norm_num
  refine ⟨x, ?_⟩
  rw [x, show (fun r => mu0 * I ^ 2 * r ^ 2 / (8 * π ^ 2 * a ^ 4) * (2 * π * r)) = fun r => mu0 * I ^ 2 / (4 * π * a ^ 4) * r ^ 3 by
    funext r; field_simp; ring, intervalIntegral.integral_const_mul, integral_pow]
  field_simp; ring

example := kabel_4 (koaks_je 1 2 3) one_pos

/-- Naloga 1, korak 5: induktivnosti na enoto dolžine iz W' = ½L'I²; notranja ni odvisna od a.
trditev: UNI-UMFE-ET1/induktivnost#kabel-5
besedilo: »Iz $W' = \tfrac{1}{2}L'I^2$: $L'_z = \frac{\mu_0}{2\pi}\ln\frac{b}{a}$ in $L'_n = \frac{\mu_0}{8\pi}$ (neodvisno od $a$).« -/
theorem kabel_5 {a b I Lz Ln : ℝ} {B : ℝ → ℝ} (h : Koaks a b I B) (ha : 0 < a) (hab : a < b) (hI : I ≠ 0)
    (hz : ∫ r in a..b, B r ^ 2 / (2 * mu0) * (2 * π * r) = 1 / 2 * Lz * I ^ 2) (hn : ∫ r in (0 : ℝ)..a, B r ^ 2 / (2 * mu0) * (2 * π * r) = 1 / 2 * Ln * I ^ 2) :
    Lz = mu0 / (2 * π) * log (b / a) ∧ Ln = mu0 / (8 * π) := by
  have p := pi_pos
  have i : I ^ 2 ≠ 0 := pow_ne_zero 2 hI
  rw [(kabel_3 h ha hab).2] at hz
  rw [(kabel_4 h ha).2] at hn
  constructor <;> refine mul_right_cancel₀ i ?_
  · rw [show Lz * I ^ 2 = 2 * (1 / 2 * Lz * I ^ 2) by ring, ← hz]; field_simp; ring
  · rw [show Ln * I ^ 2 = 2 * (1 / 2 * Ln * I ^ 2) by ring, ← hn]; field_simp; ring

example := kabel_5 (Lz := 2 * (mu0 * 3 ^ 2 / (4 * π) * log (2 / 1)) / 3 ^ 2) (Ln := 2 * (mu0 * 3 ^ 2 / (16 * π)) / 3 ^ 2) (koaks_je 1 2 3) one_pos one_lt_two three_ne_zero
  (by rw [(kabel_3 (koaks_je 1 2 3) one_pos one_lt_two).2]; ring) (by rw [(kabel_4 (koaks_je 1 2 3) one_pos).2]; ring)

/-- pomozno -/
theorem ln4 : 1.38629 < log 4 ∧ log 4 < 1.3863 := by
  have : log 4 = 2 * log 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
  rw [this]; constructor <;> linarith [log_two_gt_d9, log_two_lt_d9]
/-- pomozno -/
theorem kon : mu0 / (2 * π) = 2 * 10 ^ (-7 : ℤ) ∧ mu0 / (8 * π) = 0.5 * 10 ^ (-7 : ℤ) := by
  have := pi_ne_zero; constructor <;> unfold mu0 <;> field_simp <;> norm_num

/-- Naloga 1, korak 6: b/a = 2,0/0,50 = 4.
trditev: UNI-UMFE-ET1/induktivnost#kabel-6
besedilo: »Številke: $L'_z = 2 \cdot 10^{-7} \cdot \ln 4\,\mathrm{H/m} \approx 0{,}277\,\mu\mathrm{H/m}$; $L'_n = 0{,}050\,\mu\mathrm{H/m}$; skupaj $0{,}327\,\mu\mathrm{H/m}$.« -/
theorem kabel_6 {Lz Ln : ℝ} (hz : Lz = mu0 / (2 * π) * log (2.0 * 10 ^ (-3 : ℤ) / (0.50 * 10 ^ (-3 : ℤ)))) (hn : Ln = mu0 / (8 * π)) :
    Lz = 2 * 10 ^ (-7 : ℤ) * log 4 ∧ |Lz - 0.277 * 10 ^ (-6 : ℤ)| ≤ 0.0005 * 10 ^ (-6 : ℤ) ∧ Ln = 0.050 * 10 ^ (-6 : ℤ) ∧
      |Lz + Ln - 0.327 * 10 ^ (-6 : ℤ)| ≤ 0.0005 * 10 ^ (-6 : ℤ) := by
  obtain ⟨a, b⟩ := ln4
  have e : Lz = 2 * 10 ^ (-7 : ℤ) * log 4 := by rw [hz, kon.1]; norm_num
  have f : Ln = 0.050 * 10 ^ (-6 : ℤ) := by rw [hn, kon.2]; norm_num
  refine ⟨e, ?_, f, ?_⟩
  · rw [e, abs_le]; norm_num at a b ⊢; constructor <;> linarith
  · rw [e, f, abs_le]; norm_num at a b ⊢; constructor <;> linarith

example := kabel_6 rfl rfl

/-- Naloga 1, korak 7: 20 m kabla pri 10 A.
trditev: UNI-UMFE-ET1/induktivnost#kabel-7
besedilo: »b) Za $20\,\mathrm{m}$: $L = 20 \cdot 0{,}327\,\mu\mathrm{H} \approx 6{,}55\,\mu\mathrm{H}$; energija $W = 0{,}5 \cdot 6{,}55 \cdot 10^{-6} \cdot 10^2\,\mathrm{J} \approx 0{,}33\,\mathrm{mJ}$.« -/
theorem kabel_7 {Lz Ln L : ℝ} (hz : Lz = mu0 / (2 * π) * log (2.0 * 10 ^ (-3 : ℤ) / (0.50 * 10 ^ (-3 : ℤ)))) (hn : Ln = mu0 / (8 * π)) (hL : L = 20 * (Lz + Ln)) :
    |20 * 0.327 - 6.55| ≤ (0.01 : ℝ) ∧ |L - 6.55 * 10 ^ (-6 : ℤ)| ≤ 0.005 * 10 ^ (-6 : ℤ) ∧
      |0.5 * (6.55 * 10 ^ (-6 : ℤ)) * 10 ^ 2 - 0.33 * 10 ^ (-3 : ℤ)| ≤ (0.005 * 10 ^ (-3 : ℤ) : ℝ) ∧ |1 / 2 * L * 10 ^ 2 - 0.33 * 10 ^ (-3 : ℤ)| ≤ 0.005 * 10 ^ (-3 : ℤ) := by
  obtain ⟨a, b⟩ := ln4
  obtain ⟨e, -, f, -⟩ := kabel_6 hz hn
  refine ⟨by norm_num [abs_le], ?_, by norm_num [abs_le], ?_⟩ <;> rw [hL, e, f, abs_le] <;> norm_num at a b ⊢ <;> constructor <;> linarith

example := kabel_7 rfl rfl rfl

/-- Naloga 1, odgovor (brez opombe o visokih frekvencah): delež notranjega dela je približno 15 %.
trditev: UNI-UMFE-ET1/induktivnost#kabel-8
besedilo: »$L' = \frac{\mu_0}{2\pi}\ln\frac{b}{a} + \frac{\mu_0}{8\pi} \approx 0{,}33\,\mu\mathrm{H/m}$; $20\,\mathrm{m}$ kabla ima okoli $6{,}5\,\mu\mathrm{H}$ in pri $10\,\mathrm{A}$ hrani okoli $0{,}33\,\mathrm{mJ}$. Notranji del je $15\,\%$ celote« -/
theorem kabel_8 {Lz Ln L : ℝ} (hz : Lz = mu0 / (2 * π) * log (2.0 * 10 ^ (-3 : ℤ) / (0.50 * 10 ^ (-3 : ℤ)))) (hn : Ln = mu0 / (8 * π)) (hL : L = 20 * (Lz + Ln)) :
    Lz + Ln = mu0 / (2 * π) * log (2.0 * 10 ^ (-3 : ℤ) / (0.50 * 10 ^ (-3 : ℤ))) + mu0 / (8 * π) ∧ |Lz + Ln - 0.33 * 10 ^ (-6 : ℤ)| ≤ 0.005 * 10 ^ (-6 : ℤ) ∧
      |L - 6.5 * 10 ^ (-6 : ℤ)| ≤ 0.05 * 10 ^ (-6 : ℤ) ∧ |1 / 2 * L * 10 ^ 2 - 0.33 * 10 ^ (-3 : ℤ)| ≤ 0.005 * 10 ^ (-3 : ℤ) ∧ |Ln / (Lz + Ln) - 0.15| ≤ 0.005 := by
  obtain ⟨a, b⟩ := ln4
  obtain ⟨e, -, f, -⟩ := kabel_6 hz hn
  refine ⟨by rw [hz, hn], ?_, ?_, (kabel_7 hz hn hL).2.2.2, ?_⟩
  · rw [e, f, abs_le]; norm_num at a b ⊢; constructor <;> linarith
  · rw [hL, e, f, abs_le]; norm_num at a b ⊢; constructor <;> linarith
  · have p : 0 < Lz + Ln := by rw [e, f]; norm_num at a ⊢; linarith
    rw [abs_le, le_sub_iff_add_le, sub_le_iff_le_add, le_div_iff₀ p, div_le_iff₀ p, e, f]; norm_num at a b ⊢; constructor <;> linarith

example := kabel_8 rfl rfl rfl

/-! ## Naloga 2: k ≤ 1 -/

/-- Naloga 2, korak 1.
trditev: UNI-UMFE-ET1/induktivnost#sklop-1
besedilo: »Najprej povečamo $i_1$ od $0$ do $I_1$ pri $i_2 = 0$: vir 1 opravi $\tfrac{1}{2}L_1I_1^2$.« -/
theorem sklop_1 (L₁ L₂ M I₁ : ℝ) : vir L₁ M (fun t => I₁ * t) (fun _ => 0) = 1 / 2 * L₁ * I₁ ^ 2 ∧ vir L₂ M (fun _ => 0) (fun t => I₁ * t) = 0 :=
  ⟨vir_raste _ _ _ _, by rw [vir_drzi]; ring⟩

/-- Naloga 2, korak 2.
trditev: UNI-UMFE-ET1/induktivnost#sklop-2
besedilo: »Nato povečamo $i_2$ do $I_2$. Vir 2 opravi $\tfrac{1}{2}L_2I_2^2$. Vir 1 drži $I_1$ proti napetosti $M\,\mathrm{d}i_2/\mathrm{d}t$ in opravi $\int I_1 M\,\mathrm{d}i_2 = MI_1I_2$.« -/
theorem sklop_2 (L₁ L₂ M I₁ I₂ : ℝ) : vir L₂ M (fun t => I₂ * t) (fun _ => I₁) = 1 / 2 * L₂ * I₂ ^ 2 ∧
    vir L₁ M (fun _ => I₁) (fun t => I₂ * t) = ∫ _j in (0 : ℝ)..I₂, I₁ * M ∧ ∫ _j in (0 : ℝ)..I₂, I₁ * M = M * I₁ * I₂ := by
  have : ∫ _j in (0 : ℝ)..I₂, I₁ * M = M * I₁ * I₂ := by rw [intervalIntegral.integral_const, smul_eq_mul]; ring
  exact ⟨vir_raste _ _ _ _, by rw [this, vir_drzi], this⟩

/-- Naloga 2, korak 3 (M ima poljuben predznak).
trditev: UNI-UMFE-ET1/induktivnost#sklop-3
besedilo: »Skupaj $W = \tfrac{1}{2}L_1I_1^2 + MI_1I_2 + \tfrac{1}{2}L_2I_2^2$« -/
theorem sklop_3 (L₁ L₂ M I₁ I₂ : ℝ) : redA L₁ L₂ M M I₁ I₂ = 1 / 2 * L₁ * I₁ ^ 2 + M * I₁ * I₂ + 1 / 2 * L₂ * I₂ ^ 2 := by rw [redA_eq]; ring

/-- Naloga 2, korak 4: integral B²/(2μ) po prostoru ni negativen.
trditev: UNI-UMFE-ET1/induktivnost#sklop-4
besedilo: »Energija polja je integral $B^2/(2\mu)$ po prostoru, zato je $W \ge 0$ za vse $I_1$, $I_2$.« -/
theorem sklop_4 {μ : ℝ} (hm : 0 < μ) (B : ℝ → ℝ → (Fin 3 → ℝ) → ℝ) (W : ℝ → ℝ → ℝ) (hW : ∀ I₁ I₂, W I₁ I₂ = ∫ x, B I₁ I₂ x ^ 2 / (2 * μ)) (I₁ I₂ : ℝ) :
    0 ≤ W I₁ I₂ := by rw [hW]; exact MeasureTheory.integral_nonneg fun x => by positivity

example := sklop_4 one_pos (fun _ _ _ => 1) _ (fun _ _ => rfl) 1 2

/-- Naloga 2, korak 5: z x = I₁/I₂ je izraz nenegativen za vse x natanko tedaj, ko je energija nenegativna za vse tokove z I₂ ≠ 0.
trditev: UNI-UMFE-ET1/induktivnost#sklop-5
besedilo: »Za $I_2 \ne 0$ označimo $x = I_1/I_2$: $W/I_2^2 = \tfrac{1}{2}L_1x^2 + Mx + \tfrac{1}{2}L_2 \ge 0$ za vse $x$.« -/
theorem sklop_5 (L₁ L₂ M : ℝ) : (∀ I₁ I₂, I₂ ≠ 0 → redA L₁ L₂ M M I₁ I₂ / I₂ ^ 2 = 1 / 2 * L₁ * (I₁ / I₂) ^ 2 + M * (I₁ / I₂) + 1 / 2 * L₂) ∧
    ((∀ I₁ I₂, I₂ ≠ 0 → 0 ≤ redA L₁ L₂ M M I₁ I₂) ↔ ∀ x : ℝ, 0 ≤ 1 / 2 * L₁ * x ^ 2 + M * x + 1 / 2 * L₂) := by
  have e : ∀ I₁ I₂, I₂ ≠ 0 → redA L₁ L₂ M M I₁ I₂ / I₂ ^ 2 = 1 / 2 * L₁ * (I₁ / I₂) ^ 2 + M * (I₁ / I₂) + 1 / 2 * L₂ := fun I₁ I₂ h => by
    rw [redA_eq]; field_simp; ring
  refine ⟨e, fun h x => ?_, fun h I₁ I₂ h2 => ?_⟩
  · have := h x 1 one_ne_zero; rw [redA_eq] at this; linarith
  · have k := h (I₁ / I₂)
    rw [← e I₁ I₂ h2, le_div_iff₀ (by positivity), zero_mul] at k; exact k

example := (sklop_5 2 3 1).1 1 2 two_ne_zero
example := (sklop_5 2 3 1).2.1 (fun _ _ _ => energija_je _ _) 1

/-- Naloga 2, korak 6: kvadratna funkcija ½L₁x² + Mx + ½L₂ ima diskriminanto M² − L₁L₂.
trditev: UNI-UMFE-ET1/induktivnost#sklop-6
besedilo: »Kvadratna funkcija s pozitivnim vodilnim koeficientom je povsod nenegativna natanko tedaj, ko diskriminanta ni pozitivna: $M^2 - L_1L_2 \le 0$.« -/
theorem sklop_6 {L₁ L₂ M : ℝ} (h1 : 0 < L₁) : M ^ 2 - 4 * (1 / 2 * L₁) * (1 / 2 * L₂) = M ^ 2 - L₁ * L₂ ∧
    ((∀ x : ℝ, 0 ≤ 1 / 2 * L₁ * x ^ 2 + M * x + 1 / 2 * L₂) ↔ M ^ 2 - L₁ * L₂ ≤ 0) := ⟨by ring, diskriminanta h1⟩

example := sklop_6 (L₂ := 3) (M := 1) two_pos

/-- Naloga 2, korak 7: k ≤ 1; enakost natanko tedaj, ko je pri nekem razmerju tokov energija polja 0.
trditev: UNI-UMFE-ET1/induktivnost#sklop-7
besedilo: »Torej $|M| \le \sqrt{L_1L_2}$ in $k = |M|/\sqrt{L_1L_2} \le 1$. Enakost velja, ko obstaja razmerje tokov, pri katerem je polje povsod nič« -/
theorem sklop_7 {L₁ L₂ M : ℝ} (h1 : 0 < L₁) (h2 : 0 < L₂) (hW : ∀ I₁ I₂, 0 ≤ redA L₁ L₂ M M I₁ I₂) : |M| ≤ √(L₁ * L₂) ∧ |M| / √(L₁ * L₂) ≤ 1 ∧
    (|M| / √(L₁ * L₂) = 1 ↔ ∃ x, redA L₁ L₂ M M x 1 = 0) := by
  have m := meja_M h1 hW
  have s : 0 < √(L₁ * L₂) := Real.sqrt_pos.2 (by positivity)
  refine ⟨m, (div_le_one s).2 m, ?_⟩
  have e : ∀ x, 2 * L₁ * redA L₁ L₂ M M x 1 = (L₁ * x + M) ^ 2 + (L₁ * L₂ - M ^ 2) := fun x => by rw [redA_eq]; ring
  have q : M ^ 2 ≤ L₁ * L₂ := by rw [← sq_abs, ← Real.sq_sqrt (show 0 ≤ L₁ * L₂ by positivity)]; exact pow_le_pow_left₀ (abs_nonneg M) m 2
  rw [div_eq_one_iff_eq s.ne']
  constructor
  · intro h
    have k : M ^ 2 = L₁ * L₂ := by rw [← sq_abs, h, Real.sq_sqrt (by positivity)]
    refine ⟨-M / L₁, ?_⟩
    have := e (-M / L₁)
    rw [mul_div_cancel₀ _ h1.ne', k] at this
    exact (mul_eq_zero.1 (this.trans (by ring))).resolve_left (by positivity)
  · rintro ⟨x, hx⟩
    have := e x
    rw [hx, mul_zero] at this
    have k : L₁ * L₂ = M ^ 2 := by nlinarith [sq_nonneg (L₁ * x + M)]
    rw [k, Real.sqrt_sq_eq_abs]

example := sklop_7 two_pos three_pos energija_je

/-! ## Bolj natančno in Preveri se -/

/-- Nelinearna tuljava: pri krivulji Ψ = f(i) določa napetost diferencialna induktivnost f'(i).
trditev: UNI-UMFE-ET1/induktivnost#diferencialna
besedilo: »**diferencialno** $\mathrm{d}\Psi/\mathrm{d}i$, ki določa napetost $u = (\mathrm{d}\Psi/\mathrm{d}i)\,\mathrm{d}i/\mathrm{d}t$« -/
theorem diferencialna {f i : ℝ → ℝ} {f' i' t : ℝ} (hf : HasDerivAt f f' (i t)) (hi : HasDerivAt i i' t) : HasDerivAt (fun t => f (i t)) (f' * i') t :=
  hf.comp t hi

example := diferencialna (f := fun x => 2 * x) (i := fun t => 3 * t) (t := 1) (raste 2 _) (raste 3 1)

/-- Vprašanje 1: večje število ovojev da večjo induktivnost, s kvadratom.
trditev: UNI-UMFE-ET1/induktivnost#kviz-ovoji
besedilo: »$L = N^2/R_m$ narašča s kvadratom števila ovojev.« -/
theorem kviz_ovoji {N K : ℕ} {R I J Φ F : ℝ} (hR : 0 < R) (hI : I ≠ 0) (hJ : J ≠ 0) (hNK : N < K) (h : Krog N R I Φ) (h' : Krog K R J F) :
    sprez N Φ / I = N ^ 2 / R ∧ sprez N Φ / I < sprez K F / J := by
  have a := iz_kroga hR hI h rfl
  refine ⟨a, ?_⟩
  rw [a, iz_kroga hR hJ h' rfl]
  have : (N : ℝ) < K := by exact_mod_cast hNK
  gcongr

example := kviz_ovoji (N := 3) (K := 4) (I := 2) (J := 1) two_pos two_ne_zero one_ne_zero (by norm_num) ((krog_iff two_pos).2 rfl) ((krog_iff two_pos).2 rfl)

/-- Vprašanje 1, napačni poti: večja permeabilnost in večji presek zmanjšata R_m in povečata N²/R_m.
trditev: UNI-UMFE-ET1/induktivnost#kviz-permeabilnost
besedilo: »Večja $\mu_r$ zmanjša magnetni upor in poveča $L$.« -/
theorem kviz_permeabilnost {N : ℕ} {l μ μ' A : ℝ} (hN : 0 < N) (hl : 0 < l) (hm : 0 < μ) (hA : 0 < A) (h : μ < μ') :
    Rm l μ' A < Rm l μ A ∧ (N : ℝ) ^ 2 / Rm l μ A < N ^ 2 / Rm l μ' A := by
  have m := mu0_pos
  have a : Rm l μ' A < Rm l μ A := by unfold Rm; gcongr
  have p := Rm_pos hl (hm.trans h) hA
  exact ⟨a, by gcongr⟩

example := kviz_permeabilnost (N := 3) (by norm_num) one_pos one_pos one_pos one_lt_two

/-- Vprašanje 1, napačna pot: večji presek.
trditev: UNI-UMFE-ET1/induktivnost#kviz-presek
besedilo: »Večji presek zmanjša magnetni upor, zato $L$ naraste.« -/
theorem kviz_presek {N : ℕ} {l μ A A' : ℝ} (hN : 0 < N) (hl : 0 < l) (hm : 0 < μ) (hA : 0 < A) (h : A < A') :
    Rm l μ A' < Rm l μ A ∧ (N : ℝ) ^ 2 / Rm l μ A < N ^ 2 / Rm l μ A' := by
  have m := mu0_pos
  have a : Rm l μ A' < Rm l μ A := by unfold Rm; gcongr
  have p := Rm_pos hl hm (hA.trans h)
  exact ⟨a, by gcongr⟩

example := kviz_presek (N := 3) (by norm_num) one_pos one_pos one_pos one_lt_two

/-- Vprašanje 2: tok 1,0 + (2,0/0,004)t naraste v 4 ms na 3,0; napetost.
trditev: UNI-UMFE-ET1/induktivnost#kviz-napetost
besedilo: »$u = L\,\Delta i/\Delta t = 0{,}020 \cdot 2{,}0/0{,}004\,\mathrm{V} = 10\,\mathrm{V}$.« -/
theorem kviz_napetost {N : ℕ} {u t : ℝ} {Φ : ℝ → ℝ} (hL : ∀ t, sprez N (Φ t) = 0.020 * (1.0 + 2.0 / 0.004 * t)) (hu : Inducira N Φ u t) :
    (1.0 + 2.0 / 0.004 * (4.0 * 10 ^ (-3 : ℤ)) : ℝ) = 3.0 ∧ u = 0.020 * 2.0 / 0.004 ∧ u = 10 := by
  rw [(obrazci_4 hL hu).1]; norm_num

example := kviz_napetost (N := 1) (t := 0) (Φ := fun t => 0.02 + 10 * t) (fun t => by rw [sprez_eq]; norm_num; ring) (ind_je ((raste 10 0).const_add 0.02))

/-- Vprašanje 2, napačna pot: s končnim tokom 3 namesto s spremembo 2 dobiš 15, ne 10.
trditev: UNI-UMFE-ET1/induktivnost#kviz-koncni
besedilo: »Vzel si končni tok $3\,\mathrm{A}$ namesto spremembe $2\,\mathrm{A}$.« -/
theorem kviz_koncni {N : ℕ} {u t : ℝ} {Φ : ℝ → ℝ} (hL : ∀ t, sprez N (Φ t) = 0.020 * (1.0 + 2.0 / 0.004 * t)) (hu : Inducira N Φ u t) :
    (3.0 - 1.0 : ℝ) = 2.0 ∧ (0.020 * 3 / 0.004 : ℝ) = 15 ∧ u ≠ 0.020 * 3 / 0.004 := by
  rw [(kviz_napetost hL hu).2.2]; norm_num

example := kviz_koncni (N := 1) (t := 0) (Φ := fun t => 0.02 + 10 * t) (fun t => by rw [sprez_eq]; norm_num; ring) (ind_je ((raste 10 0).const_add 0.02))

/-- Vprašanje 3: razlika sopojne in protipojne vezave.
trditev: UNI-UMFE-ET1/induktivnost#kviz-razlika
besedilo: »$L_s - L_p = (L_1 + L_2 + 2M) - (L_1 + L_2 - 2M) = 4M$.« -/
theorem kviz_razlika {L₁ L₂ M Ls Lp a us₁ us₂ up₁ up₂ : ℝ} (ha : a ≠ 0) (hs : Sklop L₁ L₂ M a a us₁ us₂) (hp : Sklop L₁ L₂ M a (-a) up₁ up₂)
    (hLs : us₁ + us₂ = Ls * a) (hLp : up₁ - up₂ = Lp * a) : Ls - Lp = (L₁ + L₂ + 2 * M) - (L₁ + L₂ - 2 * M) ∧ Ls - Lp = 4 * M := by
  obtain ⟨x, y, -⟩ := zaporedna ha hs hp hLs hLp
  rw [x, y]; exact ⟨rfl, by ring⟩

example := kviz_razlika (L₁ := 3) (L₂ := 2) (M := 1) (a := 2) (Ls := 7) (Lp := 3) two_ne_zero ⟨rfl, rfl⟩ ⟨rfl, rfl⟩ (by norm_num) (by norm_num)

/-- Vprašanje 4: obrazec velja.
trditev: UNI-UMFE-ET1/induktivnost#kviz-formula
besedilo: »Formula $W = \tfrac{1}{2}LI^2$ je pravilna.« -/
theorem kviz_formula (L I : ℝ) : ∫ i in (0 : ℝ)..I, L * i = 1 / 2 * L * I ^ 2 := (energija L I).1

/-- Vprašanje 4: kvadrat toka.
trditev: UNI-UMFE-ET1/induktivnost#kviz-kvadrat
besedilo: »$0{,}50^2 = 0{,}25$ je pravilno.« -/
theorem kviz_kvadrat : (0.50 : ℝ) ^ 2 = 0.25 := by norm_num

/-- Vprašanje 4: prava energija je polovica zapisane.
trditev: UNI-UMFE-ET1/induktivnost#kviz-polovica
besedilo: »Pozabil je faktor $\tfrac{1}{2}$: $W = 0{,}5 \cdot 0{,}40 \cdot 0{,}25\,\mathrm{J} = 0{,}050\,\mathrm{J}$.« -/
theorem kviz_polovica : ∫ i in (0 : ℝ)..0.50, 0.40 * i = 0.5 * 0.40 * 0.25 ∧ ∫ i in (0 : ℝ)..0.50, 0.40 * i = 0.050 ∧
    (0.40 * 0.25 : ℝ) = 0.10 ∧ ∫ i in (0 : ℝ)..0.50, 0.40 * i ≠ 0.40 * 0.25 := by
  rw [(energija _ _).1]; norm_num

end Evklid.Lekcije.UNI_UMFE_ET1.Induktivnost
