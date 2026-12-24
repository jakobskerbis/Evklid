/-
vir: content/lessons/UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije.md
sha256: eb015e4acfb1ed8acad4241af672ab9100feb3ef92254bb26fd97bc08c7dfe1f
Model: sile so v N, dolžine v mm, napetosti in moduli v MPa = N/mm² (skladne enote; pretvorbe so v `mm`, `MPa`, `GPa`), kjer je drugače, je povedano.
Palica (`Palica`) je prizmatična, obremenjena v težišču in v linearnem področju: ravnovesje sile z enakomerno napetostjo, raztezek ΔL = εL₀ in Hookov zakon
σ = Eε (predpostavka modela). Iz tega so izpeljani napetost, deformacija in podaljšek; pri spremenljivi sili in prerezu (`Osna`) je podaljšek integral odvoda premika.
Dva sprijeta dela (`Sestav`) imata skupno deformacijo in vsoto sil F. »≈« so meje na zapisana mesta, tudi za račun z zaokroženimi vmesnimi vrednostmi, kjer ga lekcija zapiše.
Tabelne vrednosti (E, R_e, R_m, trdnost kosti, premer niti) so podatki lekcije.
Ni v Leanu: Hookov zakon, meja tečenja in načelo Saint-Venanta kot izkustvena dejstva, natezni preizkus in oblika diagrama (risba), definicije (raztezek po pretrgu, kontrakcija,
dogovorna meja kot merjena količina), toplotni raztezek (glej lekcijo o osni obremenitvi), utrjevanje in vrat, evrokodi, tkiva, standardi, besedila nalog, navodila;
korak 3 primera 2 (31 392/156,7 = 200,33, zapisano 200,4 velja za nezaokroženo dopustno napetost), prečna deformacija v koraku 7 primera 3 z zaokroženim faktorjem 1,429
(vrednost −4,71 · 10⁻⁴ velja za nezaokroženega) in zmnožek 82,4 · 1257 v koraku 7 naloge 3.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.NapetostiInDeformacije

open Real MeasureTheory Set

/-! ## Orodje -/

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem pi_kv : 9.86959 < π ^ 2 ∧ π ^ 2 < 9.86961 := by have := pi_meji; constructor <;> nlinarith
/-- Približek količnika.
pomozno -/
theorem ulo {x p q a e : ℝ} (h : x = p / q) (hq : 0 < q) (h1 : (a - e) * q < p) (h2 : p < (a + e) * q) : |x - a| < e := by
  rw [h, abs_lt]
  constructor
  · linarith [(lt_div_iff₀ hq).2 h1]
  · linarith [(div_lt_iff₀ hq).2 h2]
/-- Približek večkratnika π.
pomozno -/
theorem kpi {x k a e : ℝ} (h : x = k * π) (b : 0 ≤ k ∧ a - e < k * 3.141592 ∧ k * 3.141593 < a + e) : |x - a| < e := by
  have := mul_le_mul_of_nonneg_left pi_meji.1.le b.1
  have := mul_le_mul_of_nonneg_left pi_meji.2.le b.1
  rw [h, abs_lt]; constructor <;> linarith [b.2.1, b.2.2]
/-- Približek količnika k/π.
pomozno -/
theorem dpi {x k a e : ℝ} (h : x = k / π) (b : 0 ≤ a - e ∧ 0 ≤ a + e ∧ (a - e) * 3.141593 < k ∧ k < (a + e) * 3.141592) : |x - a| < e :=
  ulo h pi_pos (by nlinarith [pi_meji.2]) (by nlinarith [pi_meji.1])
/-- Približek n-tega korena.
pomozno -/
theorem kor {x a e : ℝ} (n : ℕ) (hx : 0 ≤ x) (b : 0 ≤ a + e) (h1 : (a - e) ^ n < x ^ n) (h2 : x ^ n < (a + e) ^ n) : |x - a| < e := by
  rw [abs_lt]
  constructor
  · linarith [lt_of_pow_lt_pow_left₀ n hx h1]
  · linarith [lt_of_pow_lt_pow_left₀ n b h2]
/-- Najmanjša pozitivna rešitev neenačbe q ≤ dⁿ.
pomozno -/
theorem najm (n : ℕ) (hn : n ≠ 0) {q : ℝ} (hq : 0 < q) : ∃ m, 0 < m ∧ m ^ n = q ∧ ∀ d, 0 < d → (q ≤ d ^ n ↔ m ≤ d) := by
  have e : (q ^ (1 / n : ℝ)) ^ n = q := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hq.le, one_div_mul_cancel (by exact_mod_cast hn), Real.rpow_one]
  refine ⟨q ^ (1 / n : ℝ), by positivity, e, fun d hd => ?_⟩
  nth_rw 1 [← e]
  exact pow_le_pow_iff_left₀ (by positivity) hd.le hn

/-- Enote, izražene v osnovnih enotah SI (m, Pa). -/
noncomputable def mm : ℝ := 1 / 1000
/-- Megapaskal v paskalih. -/
noncomputable def MPa : ℝ := 10 ^ 6
/-- Gigapaskal v paskalih. -/
noncomputable def GPa : ℝ := 10 ^ 9

/-- Ploščina kroga s premerom d. -/
noncomputable def presek (d : ℝ) : ℝ := π * d ^ 2 / 4

/-- pomozno -/
theorem presek_poz {d : ℝ} (h : 0 < d) : 0 < presek d := by have := pi_pos; unfold presek; positivity

/-- Prizmatična palica: F osna sila, A prerez, L začetna dolžina, E modul, σ napetost, ε deformacija, dL podaljšek. Ravnovesje enakomerno porazdeljene napetosti s silo,
definicija deformacije in Hookov zakon. -/
structure Palica (F A L E σ ε dL : ℝ) : Prop where
  ravnovesje : σ * A = F
  raztezek : dL = ε * L
  hooke : σ = E * ε

/-- pomozno -/
theorem pal {F A L E σ ε dL : ℝ} (h : A ≠ 0 ∧ E ≠ 0) : Palica F A L E σ ε dL ↔ σ = F / A ∧ ε = F / (E * A) ∧ dL = F * L / (E * A) := by
  obtain ⟨hA, hE⟩ := h
  constructor
  · rintro ⟨a, b, c⟩
    have e : σ = F / A := by rw [← a]; field_simp
    have f : ε = F / (E * A) := by rw [← a, c]; field_simp
    exact ⟨e, f, by rw [b, f]; ring⟩
  · rintro ⟨rfl, rfl, rfl⟩
    constructor <;> field_simp
/-- pomozno -/
theorem zg {F A L E : ℝ} (h : A ≠ 0 ∧ E ≠ 0) : Palica F A L E (F / A) (F / (E * A)) (F * L / (E * A)) := (pal h).2 ⟨rfl, rfl, rfl⟩

/-- Palica s spremenljivo osno silo N(x) in prerezom A(x): u(x) je premik prereza x, ε = u', σA = N, σ = Eε. -/
structure Osna (N A u σ ε : ℝ → ℝ) (E L : ℝ) : Prop where
  premik : ∀ x ∈ Icc 0 L, HasDerivAt u (ε x) x
  ravnovesje : ∀ x ∈ Icc 0 L, σ x * A x = N x
  hooke : ∀ x ∈ Icc 0 L, σ x = E * ε x

/-- pomozno -/
theorem osna {N A u σ ε : ℝ → ℝ} {E L : ℝ} (h : Osna N A u σ ε E L) (hL : 0 ≤ L) (hE : E ≠ 0) (hA : ∀ x ∈ Icc 0 L, A x ≠ 0)
    (hi : IntervalIntegrable (fun x => N x / (E * A x)) volume 0 L) : u L - u 0 = ∫ x in (0 : ℝ)..L, N x / (E * A x) := by
  refine (intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx => ?_) hi).symm
  rw [uIcc_of_le hL] at hx
  refine (h.premik x hx).congr_deriv ?_
  have := hA x hx
  rw [← h.ravnovesje x hx, h.hooke x hx]; field_simp

/-- Palica s stalno silo.
pomozno -/
theorem osna_zgled (F A E L : ℝ) (hA : A ≠ 0) (hE : E ≠ 0) : Osna (fun _ => F) (fun _ => A) (fun x => F / (E * A) * x) (fun _ => F / A) (fun _ => F / (E * A)) E L :=
  ⟨fun x _ => by simpa using (hasDerivAt_id' x).const_mul (F / (E * A)), fun _ _ => by field_simp, fun _ _ => by field_simp⟩

/-- Dva togo povezana dela iz različnih snovi: skupna deformacija ε, sili N₁, N₂ skupaj nosita F. -/
structure Sestav (E₁ A₁ E₂ A₂ F N₁ N₂ σ₁ σ₂ ε : ℝ) : Prop where
  ravnovesje : N₁ + N₂ = F
  sila1 : N₁ = σ₁ * A₁
  sila2 : N₂ = σ₂ * A₂
  hooke1 : σ₁ = E₁ * ε
  hooke2 : σ₂ = E₂ * ε

/-- pomozno -/
theorem ses {E₁ A₁ E₂ A₂ F N₁ N₂ σ₁ σ₂ ε : ℝ} (h0 : 0 < E₁ * A₁ + E₂ * A₂) : Sestav E₁ A₁ E₂ A₂ F N₁ N₂ σ₁ σ₂ ε ↔
    ε = F / (E₁ * A₁ + E₂ * A₂) ∧ σ₁ = E₁ * ε ∧ σ₂ = E₂ * ε ∧ N₁ = E₁ * A₁ * ε ∧ N₂ = E₂ * A₂ * ε := by
  constructor
  · rintro ⟨a, b, c, d, e⟩
    subst d e b c
    exact ⟨by rw [eq_div_iff h0.ne', ← a]; ring, rfl, rfl, by ring, by ring⟩
  · rintro ⟨a, rfl, rfl, rfl, rfl⟩
    rw [eq_div_iff h0.ne'] at a
    exact ⟨by rw [← a]; ring, by ring, by ring, rfl, rfl⟩
/-- pomozno -/
theorem zg2 {E₁ A₁ E₂ A₂ F : ℝ} (h0 : 0 < E₁ * A₁ + E₂ * A₂) : Sestav E₁ A₁ E₂ A₂ F (E₁ * A₁ * (F / (E₁ * A₁ + E₂ * A₂))) (E₂ * A₂ * (F / (E₁ * A₁ + E₂ * A₂)))
    (E₁ * (F / (E₁ * A₁ + E₂ * A₂))) (E₂ * (F / (E₁ * A₁ + E₂ * A₂))) (F / (E₁ * A₁ + E₂ * A₂)) := (ses h0).2 ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Trdnostni pogoj za okroglo palico, izražen s premerom.
pomozno -/
theorem pogoj {F s d : ℝ} (hs : 0 < s) (hd : 0 < d) : F / presek d ≤ s ↔ 4 * F / (π * s) ≤ d ^ 2 := by
  have := pi_pos
  rw [div_le_iff₀ (presek_poz hd), div_le_iff₀ (by positivity), presek]
  constructor <;> intro h <;> nlinarith
/-- Najmanjši celoštevilski premer.
pomozno -/
theorem cel {F s : ℝ} (k : ℕ) (hs : 0 < s) (h1 : k ^ 2 * (π * s) < 4 * F) (h2 : 4 * F ≤ (k + 1) ^ 2 * (π * s)) : IsLeast {d : ℕ | 0 < d ∧ F / presek d ≤ s} (k + 1) := by
  have := pi_pos
  constructor
  · refine ⟨k.succ_pos, (pogoj hs (by positivity)).2 ?_⟩
    rw [div_le_iff₀ (by positivity)]; push_cast; exact h2
  · rintro d ⟨d0, hd⟩
    rw [pogoj hs (by exact_mod_cast d0), div_le_iff₀ (by positivity)] at hd
    by_contra hc
    have : (d : ℝ) ≤ k := by exact_mod_cast (by omega : d ≤ k)
    have : (d : ℝ) ^ 2 ≤ (k : ℝ) ^ 2 := pow_le_pow_left₀ (by positivity) this 2
    have : (d : ℝ) ^ 2 * (π * s) ≤ (k : ℝ) ^ 2 * (π * s) := mul_le_mul_of_nonneg_right this (by positivity)
    linarith

/-! ## Uvod in razlaga -/

/-- Premera 4 µm in 1 mm, pretržni sili 0,014 N in 280 N: razmerje prerezov, napetosti v N/mm² (na desetice pri jeklu, na stotice pri niti) in njuno razmerje.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#pajkova-nit
besedilo: »A žica ima tudi več kot šestdesettisočkrat večji prerez. Če silo delimo s prerezom, dobimo za pajkovo nit okoli $1100\,\mathrm{N/mm^2}$, za jeklo pa le okoli $360\,\mathrm{N/mm^2}$: pajkova svila je na enoto prereza približno trikrat močnejša.« -/
theorem pajkova_nit : presek 1 / presek 0.004 > 60000 ∧ |0.014 / presek 0.004 - 1100| < 50 ∧ |280 / presek 1 - 360| < 5 ∧
    |0.014 / presek 0.004 / (280 / presek 1) - 3| < 0.2 := by
  have hp := pi_pos
  refine ⟨?_, dpi (k := 3500) (by unfold presek; field_simp; norm_num) (by norm_num), dpi (k := 1120) (by unfold presek; field_simp; norm_num) (by norm_num), ?_⟩
  · have : presek 1 / presek 0.004 = 62500 := by unfold presek; field_simp; norm_num
    rw [this]; norm_num
  · have : 0.014 / presek 0.004 / (280 / presek 1) = 3.125 := by unfold presek; field_simp; norm_num
    rw [this]; norm_num [abs_lt]

/-- Meritve iz tabele: F v N, A v mm², L₀ v m, ΔL v mm. -/
noncomputable def meritve : Fin 4 → ℝ × ℝ × ℝ × ℝ := ![(100, 1, 1, 0.5), (200, 1, 1, 1), (200, 2, 1, 0.5), (100, 1, 2, 1)]

/-- Iz tabele: 2. proti 1. meritvi (sila), 3. proti 2. (prerez), 4. proti 1. (dolžina); skupna zveza ΔL = 0,005 · F L₀/A (mm, N, m, mm²); enak F/A da enak relativni podaljšek (L₀ v mm).
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#vzorec-meritev
besedilo: »Dvakratna sila da dvakratni podaljšek. Dvakratni prerez ga razpolovi. Dvakrat daljša žica se podaljša dvakrat več. Vse štiri vrstice opiše ena zveza: $\Delta L$ je sorazmeren z $F L_0/A$. Še bolj povedno: v vrsticah, kjer je $F/A$ enak (prva, tretja in četrta), je enak tudi relativni podaljšek $\Delta L/L_0 = 0{,}0005$.« -/
theorem vzorec_meritev : (meritve 1 = (2 * 100, 1, 1, 2 * 0.5) ∧ meritve 0 = (100, 1, 1, 0.5)) ∧ (meritve 2 = (200, 2 * 1, 1, 1 / 2) ∧ meritve 1 = (200, 1, 1, 1)) ∧
    (meritve 3 = (100, 1, 2 * 1, 2 * 0.5)) ∧ (∀ i, (meritve i).2.2.2 = 0.005 * ((meritve i).1 * (meritve i).2.2.1 / (meritve i).2.1)) ∧
    ∀ i, i ≠ 1 → (meritve i).1 / (meritve i).2.1 = 100 ∧ (meritve i).2.2.2 / (1000 * (meritve i).2.2.1) = 0.0005 := by
  refine ⟨?_, ?_, ?_, fun i => ?_, fun i hi => ?_⟩
  · simp [meritve]; norm_num
  · simp [meritve]; norm_num
  · simp [meritve]; norm_num
  · fin_cases i <;> simp [meritve] <;> norm_num
  · fin_cases i <;> simp [meritve] at hi ⊢ <;> norm_num

example := vzorec_meritev.2.2.2.2 0 (by decide)

/-- F je rezultanta porazdeljene normalne napetosti σ(q) po prerezu P. Povprečje napetosti je F/A; če je napetost enakomerna, je povsod enaka F/A.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#normalna-napetost
besedilo: »$$\sigma = \frac{F}{A},$$« -/
theorem normalna_napetost {P : Set (ℝ × ℝ)} {σ : ℝ × ℝ → ℝ} {F : ℝ} (hP : MeasurableSet P) (h0 : volume.real P ≠ 0) (hF : F = ∫ q in P, σ q) :
    ⨍ q in P, σ q = F / volume.real P ∧ ∀ c, (∀ q ∈ P, σ q = c) → c = F / volume.real P := by
  constructor
  · rw [setAverage_eq, hF, smul_eq_mul]; ring
  · intro c hc
    rw [hF, setIntegral_congr_fun hP hc, setIntegral_const, smul_eq_mul]; field_simp

example := normalna_napetost (P := Icc 0 1 ×ˢ Icc 0 1) (σ := fun _ => 5) (F := 5) (measurableSet_Icc.prod measurableSet_Icc)
  (by rw [Measure.volume_eq_prod, measureReal_prod_prod]; simp) (by rw [setIntegral_const, Measure.volume_eq_prod, measureReal_prod_prod]; simp)

/-- N/mm² v osnovnih enotah je 10⁶ N/m² = 1 MPa; predznak napetosti je predznak sile (nateg pozitiven).
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#enote-in-predznak
besedilo: »v tehniki uporabljamo $\mathrm{MPa} = \mathrm{N/mm^2}$. Pri nategu je $\sigma > 0$, pri tlaku $\sigma < 0$.« -/
theorem enote_in_predznak : 1 / mm ^ 2 = MPa ∧ ∀ F A : ℝ, 0 < A → (0 < F / A ↔ 0 < F) ∧ (F / A < 0 ↔ F < 0) :=
  ⟨by norm_num [mm, MPa], fun F A hA => ⟨div_pos_iff_of_pos_right hA, by rw [div_lt_iff₀ hA, zero_mul]⟩⟩

example := enote_in_predznak.2 (-5) 2 (by norm_num)

/-- Enakomerno raztezanje (odvod premika u je povsod ε): ε je razmerje podaljška in začetne dolžine, enako pa je tudi za vsak kos [a, b] palice.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#specificna-deformacija
besedilo: »$$\varepsilon = \frac{\Delta L}{L_0}.$$« -/
theorem specificna_deformacija {u : ℝ → ℝ} {ε L dL : ℝ} (hL : 0 < L) (h : ∀ x, HasDerivAt u ε x) (hd : dL = u L - u 0) :
    ε = dL / L ∧ ∀ a b, a < b → (u b - u a) / (b - a) = ε := by
  have k : ∀ a b, u b - u a = ε * (b - a) := fun a b => by
    have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := a) (b := b) (fun x _ => h x) intervalIntegrable_const
    rw [intervalIntegral.integral_const, smul_eq_mul] at this; linarith
  refine ⟨by rw [hd, k 0 L]; field_simp; ring, fun a b hab => ?_⟩
  rw [k a b]; exact mul_div_cancel_right₀ _ (sub_pos.2 hab).ne'

example := specificna_deformacija (u := fun x => 0.002 * x) (L := 5) (by norm_num) (fun x => by simpa using (hasDerivAt_id' x).const_mul 0.002) rfl

/-- Palica dolžine L in širine b se po obremenitvi podaljša na L' in zoži na b'. Poissonovo število (negativno razmerje relativnih sprememb) natanko določa novo širino.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#poissonovo-stevilo
besedilo: »$$\nu = -\frac{\varepsilon_q}{\varepsilon}.$$« -/
theorem poissonovo_stevilo {ν ε εq L L' b b' : ℝ} (hL : 0 < L) (hb : 0 < b) (hne : L' ≠ L) (h1 : ε = (L' - L) / L) (h2 : εq = (b' - b) / b) :
    ν = -(εq / ε) ↔ b' = b * (1 - ν * ε) := by
  have : ε ≠ 0 := by rw [h1]; exact div_ne_zero (sub_ne_zero.2 hne) hL.ne'
  have e : b' = b * (1 + εq) := by rw [h2]; field_simp; ring
  rw [e, ← neg_div, eq_div_iff this, mul_right_inj' hb.ne']
  constructor <;> intro h <;> linarith

example := poissonovo_stevilo (ν := 0.3) (L := 100) (L' := 101) (b := 10) (b' := 9.97) (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-- Relativna prostornina (1 + ε)(1 − νε)² ima pri ε = 0 odvod 1 − 2ν: pri majhni deformaciji se prostornina ne spremeni natanko za ν = 1/2; pri ν = 0 se prečna mera ne spremeni.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#prostornina-in-pluta
besedilo: »za gumo skoraj $0{,}5$ (prostornina se skoraj ne spremeni), za pluto skoraj $0$ – zato se zamašek ob vtiskanju v steklenico ne razširi.« -/
theorem prostornina_in_pluta (ν : ℝ) : HasDerivAt (fun ε : ℝ => (1 + ε) * (1 - ν * ε) ^ 2) (1 - 2 * ν) 0 ∧ (1 - 2 * ν = 0 ↔ ν = 0.5) ∧ ∀ ε : ℝ, 1 - 0 * ε = 1 := by
  refine ⟨?_, by constructor <;> intro h <;> norm_num at h ⊢ <;> linarith, fun ε => by ring⟩
  have a := (hasDerivAt_id' (0 : ℝ)).const_add 1
  have b := (((hasDerivAt_id' (0 : ℝ)).const_mul ν).const_sub 1).pow 2
  exact (a.mul b).congr_deriv (by simp; ring)

/-- Hookov zakon (sorazmernost, tu predpostavka: razmerje napetosti in deformacije je enako pri vseh deformacijah od 0 do εₚ) je enakovreden obliki σ = Eε z enim samim E.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#hookov-zakon
besedilo: »$$\sigma = E\,\varepsilon.$$« -/
theorem hookov_zakon {σ : ℝ → ℝ} {εp : ℝ} (hp : 0 < εp) : (∀ a ∈ Icc 0 εp, ∀ b ∈ Icc 0 εp, σ a * b = σ b * a) ↔ ∃! E, ∀ ε ∈ Icc 0 εp, σ ε = E * ε := by
  constructor
  · intro h
    refine ⟨σ εp / εp, fun ε hε => ?_, fun E hE => ?_⟩
    · have := h ε hε εp ⟨hp.le, le_rfl⟩; field_simp; linarith
    · rw [hE εp ⟨hp.le, le_rfl⟩]; field_simp
  · rintro ⟨E, h, -⟩ a ha b hb
    rw [h a ha, h b hb]; ring

example := hookov_zakon (σ := fun x => 210000 * x) (εp := 0.001) (by norm_num)

/-- Čisti strig: tenzorja napetosti in deformacije imata zunaj diagonale τ in γ/2. Za izotropen material velja Hookov zakon ε_n = (σ_n − νσ_m)/E v vsakem paru pravokotnih smeri n, m; od tod zveza med G, E in ν.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#strizni-modul
besedilo: »Pri strigu velja $\tau = G\gamma$ s **strižnim modulom** $G$; za izotropen material so konstante povezane, $G = E/(2(1 + \nu))$.« -/
theorem strizni_modul {E ν G τ γ : ℝ} (hν : 1 + ν ≠ 0) (hγ : γ ≠ 0) (hG : τ = G * γ) (hE : E ≠ 0)
    (h : ∀ n m : Fin 2 → ℝ, n ⬝ᵥ n = 1 → m ⬝ᵥ m = 1 → n ⬝ᵥ m = 0 →
      n ⬝ᵥ Matrix.mulVec !![0, γ / 2; γ / 2, 0] n = (n ⬝ᵥ Matrix.mulVec !![0, τ; τ, 0] n - ν * (m ⬝ᵥ Matrix.mulVec !![0, τ; τ, 0] m)) / E) : G = E / (2 * (1 + ν)) := by
  have := h ![3 / 5, 4 / 5] ![-(4 / 5), 3 / 5] (by simp [dotProduct, Fin.sum_univ_two]; norm_num) (by simp [dotProduct, Fin.sum_univ_two]; norm_num)
    (by simp [dotProduct, Fin.sum_univ_two]; norm_num)
  simp [dotProduct, Matrix.mulVec, Fin.sum_univ_two] at this
  rw [eq_div_iff hE, hG] at this
  rw [eq_div_iff (mul_ne_zero two_ne_zero hν)]
  refine mul_right_cancel₀ hγ ?_
  linear_combination (-25 / 12 : ℝ) * this

/-- Zakon za izotropen material pri čistem strigu res velja v vseh smereh (G = 1, E = 2,5, ν = 1/4).
pomozno -/
theorem strig_zgled (n m : Fin 2 → ℝ) (h1 : n ⬝ᵥ n = 1) (h2 : m ⬝ᵥ m = 1) (h3 : n ⬝ᵥ m = 0) : n ⬝ᵥ Matrix.mulVec !![0, 1 / 2; 1 / 2, 0] n =
    (n ⬝ᵥ Matrix.mulVec !![0, 1; 1, 0] n - 1 / 4 * (m ⬝ᵥ Matrix.mulVec !![0, 1; 1, 0] m)) / (5 / 2) := by
  simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val'] at *
  have : m 0 * m 1 = -(n 0 * n 1) := by linear_combination (n 0 * m 1 + n 1 * m 0) * h3 - (m 0 * m 1) * h1 - (n 0 * n 1) * h2
  linear_combination (1 / 5) * this

example := strizni_modul (E := 5 / 2) (ν := 1 / 4) (G := 1) (τ := 1) (γ := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) strig_zgled

/-- Izpeljava: iz treh zvez sledi podaljšek; velja tudi obrat (F sledi iz podaljška).
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#izpeljava-podaljska
besedilo: »**Izpeljava podaljška palice.** Palica s stalnim prerezom $A$ je obremenjena z osno silo $F$. Iz $\sigma = F/A$, $\varepsilon = \Delta L/L_0$ in $\sigma = E\varepsilon$ sledi« -/
theorem izpeljava_podaljska {F A L₀ E σ ε dL : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L₀) (h1 : σ = F / A) (h2 : ε = dL / L₀) : σ = E * ε ↔ dL = F * L₀ / (E * A) := by
  rw [h1, h2]
  constructor <;> intro h <;> field_simp at h ⊢ <;> linarith

example := izpeljava_podaljska (F := 100) (A := 1) (L₀ := 1000) (E := 200000) (dL := 0.5) (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-- Podaljšek kot premik konca: odvod premika je deformacija, v vsakem prerezu velja ravnovesje s stalno silo F in Hookov zakon.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#podaljsek-palice
besedilo: »$$\Delta L = \frac{F L_0}{E A}.$$« -/
theorem podaljsek_palice {F A L₀ E : ℝ} {u σ ε : ℝ → ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 ≤ L₀) (h : Osna (fun _ => F) (fun _ => A) u σ ε E L₀) :
    u L₀ - u 0 = F * L₀ / (E * A) := by
  rw [osna h hL hE.ne' (fun _ _ => hA.ne') intervalIntegrable_const, intervalIntegral.integral_const, smul_eq_mul]; ring

example := podaljsek_palice (by norm_num) (by norm_num) (by norm_num) (osna_zgled 100 1 200000 1000 (by norm_num) (by norm_num))

/-- Vsaka od štirih meritev (L₀ pretvorjen v mm) da isti modul 200 000 MPa = 200 GPa; EA je razmerje sile in deformacije; pri spremenljivi sili ali prerezu je podaljšek integral.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#modul-iz-meritev
besedilo: »iz njih bi dobili $E = F L_0/(A\,\Delta L) = 200\,\mathrm{GPa}$. Zmnožek $EA$ je **osna togost** prereza. Če se sila ali prerez spreminjata vzdolž palice, palico razdelimo na kratke dele $\mathrm{d}x$ in seštejemo: $\Delta L = \int_0^{L_0} \frac{N(x)}{E A(x)}\,\mathrm{d}x$, kjer je $N(x)$ osna sila v prerezu $x$.« -/
theorem modul_iz_meritev : (∀ i, (meritve i).1 * (1000 * (meritve i).2.2.1) / ((meritve i).2.1 * (meritve i).2.2.2) * MPa = 200 * GPa) ∧
    (∀ F A L E σ ε dL : ℝ, Palica F A L E σ ε dL → F = E * A * ε) ∧
    ∀ (N A u σ ε : ℝ → ℝ) (E L : ℝ), Osna N A u σ ε E L → 0 ≤ L → E ≠ 0 → (∀ x ∈ Icc 0 L, A x ≠ 0) → IntervalIntegrable (fun x => N x / (E * A x)) volume 0 L →
      u L - u 0 = ∫ x in (0 : ℝ)..L, N x / (E * A x) := by
  refine ⟨fun i => ?_, fun F A L E σ ε dL h => ?_, fun N A u σ ε E L h hL hE hA hi => osna h hL hE hA hi⟩
  · fin_cases i <;> simp [meritve, MPa, GPa] <;> norm_num
  · rw [← h.ravnovesje, h.hooke]; ring

example := modul_iz_meritev.2.1 _ _ _ _ _ _ _ (zg (F := 100) (A := 1) (L := 1000) (E := 200000) (by norm_num))
example := modul_iz_meritev.2.2 _ _ _ _ _ _ 1000 (osna_zgled 100 1 200000 1000 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (fun _ _ => by norm_num) intervalIntegrable_const

/-- Sama enačba N₁ + N₂ = F dopušča vsako silo N₁; s skupno deformacijo in Hookovim zakonom pa je delitev določena: v razmerju togosti, napetosti v razmerju modulov.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#dva-materiala
besedilo: »sama ravnotežna enačba $N_1 + N_2 = F$ ne pove, kako se sila razdeli. Ker sta dela sprijeta, imata isto deformacijo $\varepsilon$; s Hookovim zakonom je $N_i = E_iA_i\,\varepsilon$, torej $F = \varepsilon\,(E_1A_1 + E_2A_2)$. Sila se razdeli v razmerju osnih togosti $E_iA_i$, razmerje napetosti pa je $\sigma_1/\sigma_2 = E_1/E_2$.« -/
theorem dva_materiala (E₁ A₁ E₂ A₂ F : ℝ) (h1 : 0 < E₁) (h2 : 0 < A₁) (h3 : 0 < E₂) (h4 : 0 < A₂) (hF : F ≠ 0) : (∀ c, ∃! N₂, c + N₂ = F) ∧
    ∀ N₁ N₂ σ₁ σ₂ ε, Sestav E₁ A₁ E₂ A₂ F N₁ N₂ σ₁ σ₂ ε →
      N₁ = E₁ * A₁ * ε ∧ N₂ = E₂ * A₂ * ε ∧ F = ε * (E₁ * A₁ + E₂ * A₂) ∧ N₁ / N₂ = E₁ * A₁ / (E₂ * A₂) ∧ σ₁ / σ₂ = E₁ / E₂ := by
  refine ⟨fun c => ⟨F - c, by ring, fun y hy => by linarith⟩, fun N₁ N₂ σ₁ σ₂ ε h => ?_⟩
  have h0 : 0 < E₁ * A₁ + E₂ * A₂ := by positivity
  obtain ⟨a, rfl, rfl, rfl, rfl⟩ := (ses h0).1 h
  have : ε ≠ 0 := by rw [a]; exact div_ne_zero hF h0.ne'
  exact ⟨rfl, rfl, by rw [a]; field_simp, by field_simp, by field_simp⟩

example := (dva_materiala 30 2 200 1 26 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 _ _ _ _ _ (zg2 (by norm_num))

/-- Isto jeklo in ista utež: dvakratna dolžina podvoji podaljšek, napetost pa je enaka; polovični prerez podvoji napetost. Napetost ni odvisna od dolžine, podaljšek je.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#dvakrat-daljsa-zica
besedilo: »Daljša žica se podaljša dvakrat bolj, napetost $\sigma = F/A$ pa ostane enaka, zato pretrganju ni bližje. Pri pol manjšem prerezu se napetost podvoji in žica je mnogo bližje porušitvi. Za trdnost šteje napetost, za podaljšek tudi dolžina.« -/
theorem dvakrat_daljsa_zica {F A L E σ ε dL σ' ε' dL' σ'' ε'' dL'' : ℝ} (hA : 0 < A) (hE : 0 < E) (h : Palica F A L E σ ε dL) (h' : Palica F A (2 * L) E σ' ε' dL')
    (h'' : Palica F (A / 2) L E σ'' ε'' dL'') : dL' = 2 * dL ∧ σ' = σ ∧ σ'' = 2 * σ := by
  obtain ⟨rfl, -, rfl⟩ := (pal ⟨hA.ne', hE.ne'⟩).1 h
  obtain ⟨rfl, -, rfl⟩ := (pal ⟨hA.ne', hE.ne'⟩).1 h'
  obtain ⟨rfl, -, rfl⟩ := (pal ⟨by positivity, hE.ne'⟩).1 h''
  refine ⟨by ring, rfl, by field_simp⟩

example := dvakrat_daljsa_zica (F := 100) (A := 1) (L := 1000) (E := 200000) (by norm_num) (by norm_num) (zg (by norm_num)) (zg (by norm_num)) (zg (by norm_num))

/-- Modula iz tabele: jeklo 210 GPa, aluminij 70 GPa; enaka sila, prerez in dolžina.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#aluminij-in-jeklo
besedilo: »Napetost $\sigma = F/A$ je pri obeh enaka, ker sta sila in prerez enaka. Aluminij ima trikrat manjši $E$, zato je pri enaki napetosti deformacija trikrat večja in aluminijasta palica se podaljša trikrat bolj.« -/
theorem aluminij_in_jeklo {F A L σj εj dj σa εa da : ℝ} (hA : 0 < A) (hj : Palica F A L 210000 σj εj dj) (ha : Palica F A L 70000 σa εa da) :
    σa = σj ∧ εa = 3 * εj ∧ da = 3 * dj := by
  obtain ⟨rfl, rfl, rfl⟩ := (pal ⟨hA.ne', by norm_num⟩).1 hj
  obtain ⟨rfl, rfl, rfl⟩ := (pal ⟨hA.ne', by norm_num⟩).1 ha
  refine ⟨rfl, by field_simp; ring, by field_simp; ring⟩

example := aluminij_in_jeklo (F := 1000) (A := 10) (L := 100) (by norm_num) (zg (by norm_num)) (zg (by norm_num))

/-- Smisel definicije: pri n > 1 je dopustna napetost pod mejo tečenja (trdnostjo), zato napetost do dopustne meje ne doseže, tudi n-kratna napetost pa je ne preseže.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#dopustna-napetost
besedilo: »$$\sigma_{dop} = \frac{R_e}{n} \ \text{(duktilni materiali)}, \qquad \sigma_{dop} = \frac{R_m}{n} \ \text{(krhki materiali)},$$« -/
theorem dopustna_napetost {Re Rm n : ℝ} (hn : 1 < n) (h1 : 0 < Re) (h2 : 0 < Rm) :
    (Re / n < Re ∧ ∀ σ, σ ≤ Re / n ↔ n * σ ≤ Re) ∧ (Rm / n < Rm ∧ ∀ σ, σ ≤ Rm / n ↔ n * σ ≤ Rm) := by
  have : 0 < n := by linarith
  exact ⟨⟨div_lt_self h1 hn, fun σ => by rw [le_div_iff₀ this, mul_comm]⟩, div_lt_self h2 hn, fun σ => by rw [le_div_iff₀ this, mul_comm]⟩

example := dopustna_napetost (Re := 235) (Rm := 360) (n := 1.5) (by norm_num) (by norm_num) (by norm_num)

/-- Kontrola |σ| ≤ R_e/n (nateg ali tlak) pomeni, da niti n-kratna sila ne preseže meje tečenja; pri n > 1 je torej |σ| < R_e.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#kontrola
besedilo: »**kontrola**: izračunaj $\sigma = F/A$ in preveri $|\sigma| \leq \sigma_{dop}$;« -/
theorem kontrola {F A Re n σ : ℝ} (_hA : 0 < A) (hn : 1 < n) (hR : 0 < Re) (h : σ = F / A) : (|σ| ≤ Re / n ↔ |n * F / A| ≤ Re) ∧ (|σ| ≤ Re / n → |σ| < Re) := by
  have : 0 < n := by linarith
  refine ⟨?_, fun k => lt_of_le_of_lt k (div_lt_self hR hn)⟩
  rw [h, mul_div_assoc, abs_mul, abs_of_pos this, le_div_iff₀ this, mul_comm]

example := kontrola (F := -2500) (A := 370) (Re := 235) (n := 1.5) (by norm_num) (by norm_num) (by norm_num) rfl

/-- Napetost F/A ne preseže dopustne natanko pri prerezu A ≥ F/σ_dop; zaokrožitev navzgor pogoj ohrani.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#dimenzioniranje
besedilo: »**dimenzioniranje**: izberi prerez $A \geq F/\sigma_{dop}$ in ga zaokroži navzgor na standardno mero.« -/
theorem dimenzioniranje {F s A : ℝ} (hs : 0 < s) (hA : 0 < A) : (F / A ≤ s ↔ A ≥ F / s) ∧ ∀ A', A ≥ F / s → A ≤ A' → F / A' ≤ s := by
  have k : ∀ B, 0 < B → (F / B ≤ s ↔ B ≥ F / s) := fun B hB => by rw [ge_iff_le, div_le_iff₀ hB, div_le_iff₀ hs, mul_comm]
  exact ⟨k A hA, fun A' h h' => (k A' (by linarith)).2 (le_trans h h')⟩

example := (dimenzioniranje (F := 1000) (s := 100) (A := 10) (by norm_num) (by norm_num)).2 12 (by norm_num) (by norm_num)

/-! ## Primer 1: Ahilova tetiva -/

/-- Model palice je enakovreden trem zaporednim obrazcem.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#veriga-obrazcev
besedilo: »$\sigma = \dfrac{F}{A}$, $\varepsilon = \dfrac{\sigma}{E}$, $\Delta L = \varepsilon L_0$« -/
theorem veriga_obrazcev {F A L₀ E σ ε dL : ℝ} (hA : 0 < A) (hE : 0 < E) : Palica F A L₀ E σ ε dL ↔ σ = F / A ∧ ε = σ / E ∧ dL = ε * L₀ := by
  constructor
  · rintro ⟨a, b, c⟩
    exact ⟨by rw [← a]; field_simp, by rw [c]; field_simp, b⟩
  · rintro ⟨a, b, c⟩
    exact ⟨by rw [a]; field_simp, c, by rw [b]; field_simp⟩

example := veriga_obrazcev (F := 3500) (A := 70) (L₀ := 200) (E := 1200) (σ := 50) (ε := 1) (dL := 1) (by norm_num) (by norm_num)

/-- Podatki tetive: F = 3500 N, A = 70 mm², L₀ = 200 mm, E = 1200 MPa.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#tetiva-napetost
besedilo: »Napetost v $\mathrm{N/mm^2}$, ker je prerez v $\mathrm{mm^2}$: $\sigma = 3500/70\,\mathrm{MPa} = 50\,\mathrm{MPa}$.« -/
theorem tetiva_napetost {σ ε dL : ℝ} (h : Palica 3500 70 200 1200 σ ε dL) : σ = 3500 / 70 ∧ σ = 50 := by
  obtain ⟨rfl, -, -⟩ := (pal (by norm_num)).1 h; norm_num

example := tetiva_napetost (zg (by norm_num))

/-- Deformacija iz Hookovega zakona.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#tetiva-deformacija
besedilo: »Deformacija iz Hookovega zakona (enoti se pokrajšata): $\varepsilon = 50/1200 \approx 0{,}0417$, torej okoli $4{,}2\,\%$.« -/
theorem tetiva_deformacija {σ ε dL : ℝ} (h : Palica 3500 70 200 1200 σ ε dL) : ε = 50 / 1200 ∧ |ε - 0.0417| < 0.00005 ∧ |100 * ε - 4.2| < 0.05 := by
  obtain ⟨-, rfl, -⟩ := (pal (by norm_num)).1 h; norm_num [abs_lt]

example := tetiva_deformacija (zg (by norm_num))

/-- Podaljšek: z zaokroženo in z natančno deformacijo.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#tetiva-podaljsek
besedilo: »Podaljšek: $\Delta L = 0{,}0417 \cdot 200\,\mathrm{mm} \approx 8{,}3\,\mathrm{mm}$.« -/
theorem tetiva_podaljsek {σ ε dL : ℝ} (h : Palica 3500 70 200 1200 σ ε dL) : dL = ε * 200 ∧ |(0.0417 : ℝ) * 200 - 8.3| < 0.05 ∧ |dL - 8.3| < 0.05 := by
  obtain ⟨-, rfl, rfl⟩ := (pal (by norm_num)).1 h; norm_num [abs_lt]

example := tetiva_podaljsek (zg (by norm_num))

/-- Varnostni faktor n je določen z nσ = R_m = 100 MPa.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#tetiva-varnost
besedilo: »Varnost glede na trdnost: $n = 100/50 = 2{,}0$.« -/
theorem tetiva_varnost {σ ε dL n : ℝ} (h : Palica 3500 70 200 1200 σ ε dL) : n * σ = 100 ↔ n = 2.0 := by
  obtain ⟨rfl, -, -⟩ := (pal (by norm_num)).1 h
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

example := tetiva_varnost (n := 2) (zg (by norm_num))

/-- Vsi izidi skupaj.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#tetiva-odgovor
besedilo: »Odgovor: napetost je $50\,\mathrm{MPa}$, deformacija okoli $4\,\%$, tetiva se podaljša za približno $8\,\mathrm{mm}$, napetost pa je polovica natezne trdnosti.« -/
theorem tetiva_odgovor {σ ε dL : ℝ} (h : Palica 3500 70 200 1200 σ ε dL) : σ = 50 ∧ |100 * ε - 4| < 0.5 ∧ |dL - 8| < 0.5 ∧ σ = 100 / 2 := by
  obtain ⟨rfl, rfl, rfl⟩ := (pal (by norm_num)).1 h; norm_num [abs_lt]

example := tetiva_odgovor (zg (by norm_num))

/-! ## Primer 2: palica reaktorja -/

/-- Dopustna napetost in najmanjši prerez okrogle palice, izražena s premerom, ter podaljšek.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#obrazci-dimenzioniranja
besedilo: »$\sigma_{dop} = \dfrac{R_e}{n}$, $A \geq \dfrac{F}{\sigma_{dop}}$, $A = \dfrac{\pi d^2}{4}$, $\Delta L = \dfrac{F L_0}{E A}$« -/
theorem obrazci_dimenzioniranja {F Re n d L₀ E σ ε dL : ℝ} (hR : 0 < Re) (hn : 0 < n) (hd : 0 < d) (hE : 0 < E) (h : Palica F (presek d) L₀ E σ ε dL) :
    (σ ≤ Re / n ↔ presek d ≥ F / (Re / n)) ∧ dL = F * L₀ / (E * (π * d ^ 2 / 4)) := by
  obtain ⟨rfl, -, rfl⟩ := (pal ⟨(presek_poz hd).ne', hE.ne'⟩).1 h
  exact ⟨(dimenzioniranje (by positivity) (presek_poz hd)).1, rfl⟩

example := obrazci_dimenzioniranja (F := 31392) (Re := 235) (n := 1.5) (d := 16) (L₀ := 2500) (E := 210000) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (zg ⟨(presek_poz (by norm_num)).ne', by norm_num⟩)

/-- Ravnovesje visečega reaktorja: sila navzgor minus teža mg je nič.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#teza-reaktorja
besedilo: »Sila v palici je teža reaktorja: $F = 3200 \cdot 9{,}81\,\mathrm{N} = 31\,392\,\mathrm{N}$.« -/
theorem teza_reaktorja {F m g : ℝ} (hm : m = 3200) (hg : g = 9.81) (h : F - m * g = 0) : F = 3200 * 9.81 ∧ F = 31392 := by
  subst hm hg; constructor <;> norm_num at h ⊢ <;> linarith

example := teza_reaktorja (F := 31392) rfl rfl (by norm_num)

/-- Meja tečenja 235 MPa, varnostni faktor 1,5.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#dopustna-reaktor
besedilo: »Dopustna napetost: $\sigma_{dop} = 235/1{,}5\,\mathrm{MPa} \approx 156{,}7\,\mathrm{MPa}$.« -/
theorem dopustna_reaktor (s : ℝ) (h : s * 1.5 = 235) : |s - 156.7| < 0.05 := by
  rw [abs_lt]; constructor <;> norm_num at h ⊢ <;> linarith

example := dopustna_reaktor (235 / 1.5) (by norm_num)

/-- Trdnostni pogoj velja natanko od premera m ≈ 15,97 mm naprej (natančna vrednost in račun z 200,4), najmanjše celo število milimetrov je 16.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#premer-palice
besedilo: »Premer: $d \geq \sqrt{4 \cdot 200{,}4/\pi}\,\mathrm{mm} \approx 15{,}97\,\mathrm{mm}$; izberemo $d = 16\,\mathrm{mm}$ z $A = \pi \cdot 16^2/4\,\mathrm{mm^2} \approx 201{,}1\,\mathrm{mm^2}$.« -/
theorem premer_palice : (∃ m, |m - 15.97| < 0.005 ∧ ∀ d, 0 < d → (31392 / presek d ≤ 235 / 1.5 ↔ m ≤ d)) ∧ |√(4 * 200.4 / π) - 15.97| < 0.005 ∧
    IsLeast {d : ℕ | 0 < d ∧ 31392 / presek d ≤ 235 / 1.5} 16 ∧ |presek 16 - 201.1| < 0.05 := by
  have hp := pi_meji; have h0 := pi_pos
  obtain ⟨m, m0, hm, h⟩ := najm 2 two_ne_zero (q := 4 * 31392 / (π * (235 / 1.5))) (by positivity)
  refine ⟨⟨m, ?_, fun d hd => by rw [pogoj (by norm_num) hd, h d hd]⟩, ?_, cel 15 (by norm_num) (by norm_num; linarith) (by norm_num; linarith),
    kpi (k := 64) (by unfold presek; ring) (by norm_num)⟩
  · refine kor 2 m0.le (by norm_num) ?_ ?_ <;> rw [hm]
    · rw [lt_div_iff₀ (by positivity)]; norm_num; linarith
    · rw [div_lt_iff₀ (by positivity)]; norm_num; linarith
  · refine kor 2 (sqrt_nonneg _) (by norm_num) ?_ ?_ <;> rw [sq_sqrt (by positivity)]
    · rw [lt_div_iff₀ (by positivity)]; norm_num; linarith
    · rw [div_lt_iff₀ (by positivity)]; norm_num; linarith

/-- Napetost v palici premera 16 mm je pod dopustno.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#kontrola-palice
besedilo: »Kontrola: $\sigma = 31\,392/201{,}1\,\mathrm{MPa} \approx 156{,}1\,\mathrm{MPa} \leq 156{,}7\,\mathrm{MPa}$. ✓« -/
theorem kontrola_palice {σ ε dL : ℝ} (h : Palica 31392 (presek 16) 2500 210000 σ ε dL) : |(31392 : ℝ) / 201.1 - 156.1| < 0.05 ∧ |σ - 156.1| < 0.05 ∧ σ ≤ 156.7 ∧ σ ≤ 235 / 1.5 := by
  obtain ⟨rfl, -, -⟩ := (pal ⟨(presek_poz (by norm_num)).ne', by norm_num⟩).1 h
  have k : |31392 / presek 16 - 156.13| < 0.01 := dpi (k := 490.5) (by unfold presek; field_simp; norm_num) (by norm_num)
  rw [abs_lt] at k ⊢
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by linarith [k.2], ?_⟩
  have : (235 : ℝ) / 1.5 > 156.66 := by norm_num
  linarith [k.2]

example := kontrola_palice (zg ⟨(presek_poz (by norm_num)).ne', by norm_num⟩)

/-- Podaljšek izbrane palice dolžine 2500 mm.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#podaljsek-palice-reaktorja
besedilo: »Podaljšek: $\Delta L = \sigma L_0/E = 156{,}1 \cdot 2500/210\,000\,\mathrm{mm} \approx 1{,}86\,\mathrm{mm}$.« -/
theorem podaljsek_palice_reaktorja {σ ε dL : ℝ} (h : Palica 31392 (presek 16) 2500 210000 σ ε dL) :
    dL = σ * 2500 / 210000 ∧ |(156.1 : ℝ) * 2500 / 210000 - 1.86| < 0.005 ∧ |dL - 1.86| < 0.005 := by
  obtain ⟨rfl, -, rfl⟩ := (pal ⟨(presek_poz (by norm_num)).ne', by norm_num⟩).1 h
  have := pi_pos
  refine ⟨by unfold presek; field_simp, by norm_num [abs_lt], dpi (k := 490.5 * 2500 / 210000) (by unfold presek; field_simp; norm_num) (by norm_num)⟩

example := podaljsek_palice_reaktorja (zg ⟨(presek_poz (by norm_num)).ne', by norm_num⟩)

/-- Najmanjši celi premer in podaljšek pod polno obremenitvijo.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#odgovor-reaktor
besedilo: »Odgovor: potrebna je palica premera vsaj $16\,\mathrm{mm}$; pod polno obremenitvijo se podaljša za približno $1{,}9\,\mathrm{mm}$« -/
theorem odgovor_reaktor : IsLeast {d : ℕ | 0 < d ∧ 31392 / presek d ≤ 235 / 1.5} 16 ∧ |31392 * 2500 / (210000 * presek 16) - 1.9| < 0.05 := by
  have := pi_pos
  exact ⟨premer_palice.2.2.1, dpi (k := 490.5 * 2500 / 210000) (by unfold presek; field_simp; norm_num) (by norm_num)⟩

/-! ## Primer 3: stopničasta palica -/

/-- Stopničasta palica iz naloge: N₁, N₂ iz ravnovesja odrezanih spodnjih kosov (sila navzgor N, bremena navzdol), nato dva odseka v linearnem področju. -/
structure Stop (N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ : ℝ) : Prop where
  spodnji : N₂ - 30000 = 0
  zgornji : N₁ - 20000 - 30000 = 0
  jeklo : Palica N₁ 400 1500 210000 σ₁ ε₁ d₁
  aluminij : Palica N₂ 300 1000 70000 σ₂ ε₂ d₂

/-- pomozno -/
theorem stop {N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ : ℝ} (h : Stop N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂) :
    N₁ = 50000 ∧ N₂ = 30000 ∧ σ₁ = 125 ∧ σ₂ = 100 ∧ ε₂ = 1 / 700 ∧ d₁ = 25 / 28 ∧ d₂ = 10 / 7 := by
  obtain ⟨a, b, c, d⟩ := h
  obtain rfl : N₂ = 30000 := by linarith
  obtain rfl : N₁ = 50000 := by linarith
  obtain ⟨rfl, -, rfl⟩ := (pal (by norm_num)).1 c
  obtain ⟨rfl, rfl, rfl⟩ := (pal (by norm_num)).1 d
  norm_num
/-- pomozno -/
theorem stop_zg : Stop 50000 30000 125 100 (1 / 1680) (1 / 700) (25 / 28) (10 / 7) := by constructor <;> norm_num <;> constructor <;> norm_num

/-- Iz ravnotežja odrezanih kosov: sila v odseku je vsota sil pod prerezom; skupni podaljšek je vsota podaljškov odsekov, premer pa se spremeni za ε_q d.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#osna-sila-in-podaljsek
besedilo: »osna sila iz ravnotežja odrezanega spodnjega dela; $\sigma_i = \dfrac{N_i}{A_i}$; $\Delta L = \sum_i \dfrac{N_i L_i}{E_i A_i}$; $\varepsilon_q = -\nu\,\varepsilon$, $\Delta d = \varepsilon_q d$« -/
theorem osna_sila_in_podaljsek (n : ℕ) (P N A L E σ ε dL : Fin n → ℝ) (hA : ∀ i, 0 < A i) (hE : ∀ i, 0 < E i) (hN : ∀ i, N i - ∑ j ∈ Finset.univ.filter (i ≤ ·), P j = 0)
    (h : ∀ i, Palica (N i) (A i) (L i) (E i) (σ i) (ε i) (dL i)) : (∀ i, N i = ∑ j ∈ Finset.univ.filter (i ≤ ·), P j) ∧ (∀ i, σ i = N i / A i) ∧
      ∑ i, dL i = ∑ i, N i * L i / (E i * A i) ∧ ∀ ν e d : ℝ, d * (1 + -ν * e) - d = -ν * e * d := by
  have k := fun i => (pal ⟨(hA i).ne', (hE i).ne'⟩).1 (h i)
  exact ⟨fun i => by linarith [hN i], fun i => (k i).1, Finset.sum_congr rfl fun i _ => (k i).2.2, fun ν e d => by ring⟩

example := osna_sila_in_podaljsek 2 (![20000, 30000]) (![50000, 30000]) (![400, 300]) (![1500, 1000]) (![210000, 70000]) (![125, 100]) (![1 / 1680, 1 / 700]) (![25 / 28, 10 / 7])
  (by simp [Fin.forall_fin_two]) (by simp [Fin.forall_fin_two])
  (by simp [Fin.forall_fin_two, Finset.sum_filter, Fin.sum_univ_two]; norm_num) (by simp only [Fin.forall_fin_two]; exact ⟨stop_zg.jeklo, stop_zg.aluminij⟩)

/-- Ravnovesje spodnjega kosa.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#spodnja-sila
besedilo: »nanj deluje le $F_2$, torej $N_2 = 30\,\mathrm{kN}$ (nateg).« -/
theorem spodnja_sila {N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ : ℝ} (h : Stop N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂) : N₂ = 30 * 1000 ∧ 0 < N₂ := by
  rw [(stop h).2.1]; norm_num

example := spodnja_sila stop_zg

/-- Kos pod prerezom v zgornjem delu nosi obe sili.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#zgornja-sila
besedilo: »Osna sila v zgornjem delu: odrezani kos pod prerezom nosi obe sili, $N_1 = 20 + 30 = 50\,\mathrm{kN}$.« -/
theorem zgornja_sila {N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ : ℝ} (h : Stop N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂) : N₁ = (20 + 30) * 1000 ∧ N₁ = 50 * 1000 := by
  rw [(stop h).1]; norm_num

example := zgornja_sila stop_zg

/-- Napetosti v obeh delih.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#napetosti-stopnicaste
besedilo: »Napetosti: $\sigma_1 = 50\,000/400\,\mathrm{MPa} = 125\,\mathrm{MPa}$, $\sigma_2 = 30\,000/300\,\mathrm{MPa} = 100\,\mathrm{MPa}$.« -/
theorem napetosti_stopnicaste {N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ : ℝ} (h : Stop N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂) : σ₁ = 50000 / 400 ∧ σ₁ = 125 ∧ σ₂ = 30000 / 300 ∧ σ₂ = 100 := by
  obtain ⟨-, -, rfl, rfl, -⟩ := stop h; norm_num

example := napetosti_stopnicaste stop_zg

/-- Dopustni napetosti pri faktorju 1,5; aluminij ima manjšo napetost, a večji delež dopustne.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#kontrola-stopnicaste
besedilo: »Kontrola: za jeklo je $\sigma_{dop} = 235/1{,}5 \approx 156{,}7\,\mathrm{MPa} \geq 125\,\mathrm{MPa}$ ✓; za aluminij $\sigma_{dop} = 160/1{,}5 \approx 106{,}7\,\mathrm{MPa} \geq 100\,\mathrm{MPa}$ ✓. Aluminijasti del je bližje meji, čeprav ima manjšo napetost.« -/
theorem kontrola_stopnicaste {N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ : ℝ} (h : Stop N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂) :
    |(235 : ℝ) / 1.5 - 156.7| < 0.05 ∧ σ₁ ≤ 235 / 1.5 ∧ |(160 : ℝ) / 1.5 - 106.7| < 0.05 ∧ σ₂ ≤ 160 / 1.5 ∧ σ₂ < σ₁ ∧ σ₁ / (235 / 1.5) < σ₂ / (160 / 1.5) := by
  obtain ⟨-, -, rfl, rfl, -⟩ := stop h; norm_num [abs_lt]

example := kontrola_stopnicaste stop_zg

/-- Podaljška odsekov.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#podaljska-delov
besedilo: »Podaljška delov: $\Delta L_1 = 125 \cdot 1500/210\,000\,\mathrm{mm} \approx 0{,}893\,\mathrm{mm}$, $\Delta L_2 = 100 \cdot 1000/70\,000\,\mathrm{mm} \approx 1{,}429\,\mathrm{mm}$.« -/
theorem podaljska_delov {N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ : ℝ} (h : Stop N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂) :
    d₁ = 125 * 1500 / 210000 ∧ |d₁ - 0.893| < 0.0005 ∧ d₂ = 100 * 1000 / 70000 ∧ |d₂ - 1.429| < 0.0005 := by
  obtain ⟨-, -, -, -, -, rfl, rfl⟩ := stop h; norm_num [abs_lt]

example := podaljska_delov stop_zg

/-- Vsota zaokroženih podaljškov je 2,322 (natančna 2,3214, razlika pod 0,001); krajši aluminijasti del prispeva več, modul pa je trikrat manjši.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#skupni-podaljsek
besedilo: »Skupni podaljšek: $\Delta L \approx 0{,}893 + 1{,}429 = 2{,}322\,\mathrm{mm}$. Krajši aluminijasti del prispeva več, ker ima trikrat manjši $E$.« -/
theorem skupni_podaljsek {N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ : ℝ} (h : Stop N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂) :
    (0.893 : ℝ) + 1.429 = 2.322 ∧ |d₁ + d₂ - 2.322| < 0.001 ∧ d₁ < d₂ ∧ (70000 : ℝ) = 210000 / 3 := by
  obtain ⟨-, -, -, -, -, rfl, rfl⟩ := stop h; norm_num [abs_lt]

example := skupni_podaljsek stop_zg

/-- Premer spodnjega dela iz ploščine 300 mm².
pomozno -/
theorem premer_al {d : ℝ} (h : 0 < d ∧ presek d = 300) : |d - 19.544| < 0.001 := by
  have hp := pi_meji; have := pi_pos
  have e : d ^ 2 = 1200 / π := by have := h.2; unfold presek at this; field_simp; linarith
  refine kor 2 h.1.le (by norm_num) ?_ ?_ <;> rw [e]
  · rw [lt_div_iff₀ pi_pos]; norm_num; linarith
  · rw [div_lt_iff₀ pi_pos]; norm_num; linarith
/-- pomozno -/
theorem al_zg : 0 < √(4 * 300 / π) ∧ presek √(4 * 300 / π) = 300 := by
  have := pi_pos
  exact ⟨by positivity, by rw [presek, sq_sqrt (by positivity)]; field_simp⟩

/-- Premer iz ploščine 300 mm² in vzdolžna deformacija aluminijastega dela.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#premer-spodnjega-dela
besedilo: »Premer spodnjega dela: $d_2 = \sqrt{4 \cdot 300/\pi}\,\mathrm{mm} \approx 19{,}54\,\mathrm{mm}$. Vzdolžna deformacija $\varepsilon_2 = 100/70\,000 \approx 1{,}429 \cdot 10^{-3}$,« -/
theorem premer_spodnjega_dela {N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ d : ℝ} (h : Stop N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂) (hd : 0 < d ∧ presek d = 300) :
    d = √(4 * 300 / π) ∧ |d - 19.54| < 0.005 ∧ ε₂ = 100 / 70000 ∧ |ε₂ - 1.429 * 10 ^ (-3 : ℤ)| < 0.0005 * 10 ^ (-3 : ℤ) := by
  have := pi_pos
  obtain ⟨-, -, -, -, rfl, -⟩ := stop h
  have k := abs_lt.1 (premer_al hd)
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], by norm_num, by norm_num [abs_lt]⟩
  have e : d ^ 2 = 4 * 300 / π := by have := hd.2; unfold presek at this; field_simp; linarith
  rw [← e, sqrt_sq hd.1.le]

example := premer_spodnjega_dela stop_zg al_zg

/-- Prečna deformacija −0,33 ε₂ ≈ −4,71 · 10⁻⁴ in sprememba premera.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#sprememba-premera
besedilo: »$\Delta d_2 = -4{,}71 \cdot 10^{-4} \cdot 19{,}54\,\mathrm{mm} \approx -9{,}2 \cdot 10^{-3}\,\mathrm{mm}$.« -/
theorem sprememba_premera {N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ d εq : ℝ} (h : Stop N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂) (hd : 0 < d ∧ presek d = 300) (hq : εq = -0.33 * ε₂) :
    |εq * 10 ^ 4 - (-4.71)| < 0.005 ∧ |(-4.71 : ℝ) / 10 ^ 4 * 19.54 * 1000 - (-9.2)| < 0.05 ∧ |εq * d * 1000 - (-9.2)| < 0.05 := by
  obtain ⟨-, -, -, -, rfl, -⟩ := stop h
  have k := abs_lt.1 (premer_al hd)
  subst hq
  refine ⟨by norm_num [abs_lt], by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> norm_num at k ⊢ <;> linarith [k.1, k.2]

example := sprememba_premera stop_zg al_zg rfl

/-- Povzetek izidov (premer v mikrometrih).
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#odgovor-stopnicasta
besedilo: »Odgovor: $\sigma_1 = 125\,\mathrm{MPa}$, $\sigma_2 = 100\,\mathrm{MPa}$, oba dela zadoščata; palica se podaljša za približno $2{,}32\,\mathrm{mm}$, premer spodnjega dela pa se zmanjša za okoli $9\,\mathrm{\mu m}$.« -/
theorem odgovor_stopnicasta {N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂ d : ℝ} (h : Stop N₁ N₂ σ₁ σ₂ ε₁ ε₂ d₁ d₂) (hd : 0 < d ∧ presek d = 300) :
    σ₁ = 125 ∧ σ₂ = 100 ∧ σ₁ ≤ 235 / 1.5 ∧ σ₂ ≤ 160 / 1.5 ∧ |d₁ + d₂ - 2.32| < 0.005 ∧ |-0.33 * ε₂ * d * 1000 - (-9)| < 0.5 := by
  obtain ⟨-, -, rfl, rfl, rfl, rfl, rfl⟩ := stop h
  have k := abs_lt.1 (premer_al hd)
  refine ⟨rfl, rfl, by norm_num, by norm_num, by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> norm_num at k ⊢ <;> linarith [k.1, k.2]

example := odgovor_stopnicasta stop_zg al_zg

/-! ## Primer 4: stegnenica -/

/-- Tlačna sila −2500 N na 370 mm².
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#stegnenica-napetost
besedilo: »Napetost: $\sigma = -2500/370\,\mathrm{MPa} \approx -6{,}76\,\mathrm{MPa}$ (tlak).« -/
theorem stegnenica_napetost {σ ε dL : ℝ} (h : Palica (-2500) 370 400 17000 σ ε dL) : σ = -2500 / 370 ∧ |σ - (-6.76)| < 0.005 ∧ σ < 0 := by
  obtain ⟨rfl, -, -⟩ := (pal (by norm_num)).1 h; norm_num [abs_lt]

example := stegnenica_napetost (zg (by norm_num))

/-- Deformacija (iz nezaokrožene napetosti) in skrček (z zaokroženo in natančno deformacijo); tlačna trdnost kosti 190 MPa.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#stegnenica-skrcek
besedilo: »$\varepsilon = -2500/(370 \cdot 17\,000) \approx -3{,}97 \cdot 10^{-4}$, $\Delta L \approx -3{,}97 \cdot 10^{-4} \cdot 400\,\mathrm{mm} \approx -0{,}16\,\mathrm{mm}$. Napetost je okoli $28$-krat manjša od tlačne trdnosti« -/
theorem stegnenica_skrcek {σ ε dL : ℝ} (h : Palica (-2500) 370 400 17000 σ ε dL) : ε = -2500 / (370 * 17000) ∧ |ε * 10 ^ 4 - (-3.97)| < 0.005 ∧
    |(-3.97 : ℝ) / 10 ^ 4 * 400 - (-0.16)| < 0.005 ∧ |dL - (-0.16)| < 0.005 ∧ |190 / |σ| - 28| < 0.5 := by
  obtain ⟨rfl, rfl, rfl⟩ := (pal (by norm_num)).1 h
  rw [show |(-2500 : ℝ) / 370| = 2500 / 370 by rw [abs_div, abs_neg]; norm_num]
  norm_num [abs_lt]

example := stegnenica_skrcek (zg (by norm_num))

/-! ## Pogoste napake in povzetek -/

/-- Enota N/mm² je MPa in ne N/m²; ista sila in prerez, izražena v N/mm² ali v Pa, se številsko razlikujeta za faktor 10⁶.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#mesanje-enot
besedilo: »**Mešanje enot.** $1\,\mathrm{MPa} = 1\,\mathrm{N/mm^2}$, ne $\mathrm{N/m^2}$. Sila v $\mathrm{N}$ deljena s prerezom v $\mathrm{mm^2}$ da $\mathrm{MPa}$; če prerez pretvoriš v $\mathrm{m^2}$, dobiš $\mathrm{Pa}$. Najpogostejša napaka je faktor $10^6$.« -/
theorem mesanje_enot : 1 / mm ^ 2 = 1 * MPa ∧ 1 / mm ^ 2 ≠ 1 ∧ ∀ F A : ℝ, A ≠ 0 → F / (A * mm ^ 2) = F / A * MPa ∧ F / (A * mm ^ 2) = F / A * 10 ^ 6 := by
  refine ⟨by norm_num [mm, MPa], by norm_num [mm], fun F A hA => ?_⟩
  constructor <;> simp only [mm, MPa] <;> field_simp <;> norm_num

example := mesanje_enot.2.2 100 5 (by norm_num)

/-- Palici, ki se razlikujeta le po dolžini, imata enako napetost, podaljška sta v razmerju dolžin.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#dolzina-in-napetost
besedilo: »Pri osni obremenitvi je napetost $F/A$ neodvisna od dolžine; dolžina vpliva le na podaljšek« -/
theorem dolzina_in_napetost {F A L L' E σ ε dL σ' ε' dL' : ℝ} (hA : 0 < A) (hE : 0 < E) (h : Palica F A L E σ ε dL) (h' : Palica F A L' E σ' ε' dL') :
    σ = F / A ∧ σ' = F / A ∧ dL * L' = dL' * L := by
  obtain ⟨rfl, -, rfl⟩ := (pal ⟨hA.ne', hE.ne'⟩).1 h
  obtain ⟨rfl, -, rfl⟩ := (pal ⟨hA.ne', hE.ne'⟩).1 h'
  exact ⟨rfl, rfl, by ring⟩

example := dolzina_in_napetost (F := 10) (A := 1) (L := 100) (L' := 300) (E := 1000) (by norm_num) (by norm_num) (zg (by norm_num)) (zg (by norm_num))

/-- Ker je R_m > R_e, je R_m/n vedno večji od R_e/n; pri jeklu S235 (235 in 360 MPa) in n = 1,5 je celo nad mejo tečenja, zato obstajajo napetosti pod njim, pri katerih jeklo teče.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#dopustna-iz-trdnosti
besedilo: »Za jeklo je merilo meja tečenja: $R_m/n$ bi dal prevelik $\sigma_{dop}$, palica bi trajno popustila že pod dopustno obtežbo.« -/
theorem dopustna_iz_trdnosti : (∀ Re Rm n : ℝ, 0 < n → Re < Rm → Re / n < Rm / n) ∧ (235 : ℝ) < 360 / 1.5 ∧ ∃ σ : ℝ, 235 < σ ∧ σ < 360 / 1.5 :=
  ⟨fun _ _ _ hn h => div_lt_div_of_pos_right h hn, by norm_num, 237, by norm_num, by norm_num⟩

example := dopustna_iz_trdnosti.1 235 360 1.5 (by norm_num) (by norm_num)

/-- Ploščina (Lebesgueova mera) kroga s premerom d; brez deljenja s 4 je prerez štirikrat prevelik, napetost pa štirikrat premajhna.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#premer-namesto-polmera
besedilo: »**Premer namesto polmera.** $A = \pi d^2/4 = \pi r^2$. Če v $\pi d^2$ pozabiš deliti s $4$, je prerez štirikrat prevelik in napetost štirikrat premajhna.« -/
theorem premer_namesto_polmera (d r F : ℝ) (hd : 0 < d) (hr : r = d / 2) : volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r) = π * d ^ 2 / 4 ∧
    π * d ^ 2 / 4 = π * r ^ 2 ∧ π * d ^ 2 = 4 * presek d ∧ F / (π * d ^ 2) = F / presek d / 4 := by
  have := pi_pos
  subst hr
  refine ⟨?_, by ring, by unfold presek; ring, by unfold presek; field_simp⟩
  rw [Measure.real, EuclideanSpace.volume_ball_fin_two]
  simp [ENNReal.toReal_ofReal (by positivity : 0 ≤ d / 2), ENNReal.toReal_ofReal pi_pos.le]; ring

example := premer_namesto_polmera 2 1 500 (by norm_num) (by norm_num)

/-- Sila f na ploskvico s ploščino A in enotsko normalo n: F je normalna, F_t velikost tangentne komponente. Napetosti σ in τ sta pravokotni komponenti sile na ploščino (Pitagora); N/mm² je MPa.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#komponenti-napetosti
besedilo: »Normalna napetost $\sigma = F/A$, strižna $\tau = F_t/A$; enota $\mathrm{MPa} = \mathrm{N/mm^2}$.« -/
theorem komponenti_napetosti {f n : EuclideanSpace ℝ (Fin 3)} {A F Ft σ τ : ℝ} (_hA : 0 < A) (hn : ‖n‖ = 1) (h1 : F = inner ℝ f n) (h2 : Ft = ‖f - F • n‖) (h3 : σ = F / A) (h4 : τ = Ft / A) :
    σ ^ 2 + τ ^ 2 = (‖f‖ / A) ^ 2 ∧ 1 / mm ^ 2 = MPa := by
  refine ⟨?_, by norm_num [mm, MPa]⟩
  have : Ft ^ 2 = ‖f‖ ^ 2 - F ^ 2 := by
    rw [h2, norm_sub_sq_real, real_inner_smul_right, ← h1, norm_smul, hn, Real.norm_eq_abs, mul_one, sq_abs]; ring
  rw [h3, h4, div_pow, div_pow, div_pow, this]; ring

example := komponenti_napetosti (f := EuclideanSpace.single 0 3) (n := EuclideanSpace.single 0 1) (A := 2) (by norm_num) (by simp) rfl rfl rfl rfl

/-- Podaljšana palica (ε = ΔL/L₀ > 0) z ν > 0 se prečno skrči: prečna deformacija −νε je negativna, novi premer pa d(1 − ν ΔL/L₀) < d.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#precna-deformacija
besedilo: »Specifična deformacija $\varepsilon = \Delta L/L_0$; prečna $\varepsilon_q = -\nu\varepsilon$.« -/
theorem precna_deformacija {ε εq ν dL L₀ d d' : ℝ} (hL : 0 < L₀) (hd : 0 < d) (hν : 0 < ν) (h0 : 0 < dL) (h1 : ε = dL / L₀) (h2 : εq = -ν * ε) (h3 : d' = d * (1 + εq)) :
    0 < ε ∧ εq < 0 ∧ d' = d * (1 - ν * (dL / L₀)) ∧ d' < d := by
  have a : 0 < ε := by rw [h1]; positivity
  have b : εq < 0 := by rw [h2]; nlinarith
  exact ⟨a, b, by rw [h3, h2, h1]; ring, by rw [h3]; nlinarith⟩

example := precna_deformacija (ν := 0.3) (dL := 1) (L₀ := 100) (d := 10) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl rfl

/-- Podaljšek v modelu palice in obrat: iz podaljška dobimo silo.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#povzetek-podaljsek
besedilo: »podaljšek palice $\Delta L = FL_0/(EA)$.« -/
theorem povzetek_podaljsek {F A L₀ E σ ε dL : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L₀) (h : Palica F A L₀ E σ ε dL) : dL = F * L₀ / (E * A) ∧ F = E * A * dL / L₀ := by
  obtain ⟨-, -, rfl⟩ := (pal ⟨hA.ne', hE.ne'⟩).1 h
  exact ⟨rfl, by field_simp⟩

example := povzetek_podaljsek (F := 100) (A := 1) (L₀ := 1000) (E := 200000) (by norm_num) (by norm_num) (by norm_num) (zg (by norm_num))

/-- Za dopustno napetost iz meje tečenja (duktilni) ali trdnosti (krhki): kontrola nateznih in tlačnih sil je enakovredna najmanjšemu prerezu |F|/σ_dop.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#povzetek-dopustna
besedilo: »Dopustna napetost $\sigma_{dop} = R_e/n$ (duktilni) ali $R_m/n$ (krhki); kontrola $|\sigma| \leq \sigma_{dop}$, dimenzioniranje $A \geq F/\sigma_{dop}$.« -/
theorem povzetek_dopustna {R n s F A : ℝ} (hR : 0 < R) (hn : 1 < n) (hs : s = R / n) (hA : 0 < A) : (|F / A| ≤ s ↔ A ≥ |F| / s) ∧ (0 ≤ F → (|F / A| ≤ s ↔ A ≥ F / s)) := by
  have h0 : 0 < s := by rw [hs]; exact div_pos hR (by linarith)
  have k : |F / A| ≤ s ↔ A ≥ |F| / s := by rw [abs_div, abs_of_pos hA]; exact (dimenzioniranje h0 hA).1
  exact ⟨k, fun hF => by rw [k, abs_of_nonneg hF]⟩

example := (povzetek_dopustna (R := 235) (n := 1.5) (F := 1000) (A := 10) (by norm_num) (by norm_num) rfl (by norm_num)).2 (by norm_num)

/-! ## Naloga 1: natezni preizkus -/

/-- Meritve nateznega preizkusa: d₀ = 10 mm, L₀ = 50 mm, pri 10 kN podaljšek 0,0303 mm; E iz linearnega področja, R_e in R_m sta največji sili na začetni prerez. -/
structure Preizkus (σ ε dL E Re Rm : ℝ) : Prop where
  palica : Palica 10000 (presek 10) 50 E σ ε dL
  podaljsek : dL = 0.0303
  tecenje : Re * presek 10 = 18500
  najvecja : Rm * presek 10 = 28300

/-- pomozno -/
theorem prez {σ ε dL E Re Rm : ℝ} (h : Preizkus σ ε dL E Re Rm) :
    σ = 400 / π ∧ ε = 0.0303 / 50 ∧ E = 20000 / 0.0303 / π ∧ Re = 740 / π ∧ Rm = 1132 / π := by
  have := pi_pos
  obtain ⟨⟨a, b, c⟩, d, e, f⟩ := h
  unfold presek at a e f
  have s : σ = 400 / π := by field_simp; linarith
  have t : ε = 0.0303 / 50 := by linarith
  refine ⟨s, t, ?_, by field_simp; linarith, by field_simp; linarith⟩
  rw [s, t] at c
  field_simp at c ⊢; norm_num at c ⊢; linarith
/-- pomozno -/
theorem prez_zg : Preizkus (400 / π) (0.0303 / 50) 0.0303 (20000 / 0.0303 / π) (740 / π) (1132 / π) := by
  have := pi_pos
  constructor
  · constructor
    · unfold presek; field_simp; norm_num
    · norm_num
    · field_simp; norm_num
  · rfl
  · unfold presek; field_simp; norm_num
  · unfold presek; field_simp; norm_num

/-- Prerez preizkušanca premera 10 mm.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#zacetni-prerez
besedilo: »Začetni prerez: $A_0 = \pi \cdot 10{,}0^2/4\,\mathrm{mm^2} \approx 78{,}54\,\mathrm{mm^2}$.« -/
theorem zacetni_prerez : presek 10 = π * 10.0 ^ 2 / 4 ∧ |presek 10 - 78.54| < 0.005 :=
  ⟨by unfold presek; norm_num, kpi (k := 25) (by unfold presek; ring) (by norm_num)⟩

/-- Napetost in deformacija v linearnem področju ter modul (razlika od 210 000 MPa je pod 500 MPa), tudi iz zaokroženih vrednosti.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#modul-preizkusanca
besedilo: »(a) Linearno področje: $\sigma = 10\,000/78{,}54\,\mathrm{MPa} \approx 127{,}3\,\mathrm{MPa}$, $\varepsilon = 0{,}0303/50{,}0 \approx 6{,}06 \cdot 10^{-4}$, zato $E = \sigma/\varepsilon \approx 127{,}3/6{,}06 \cdot 10^{-4}\,\mathrm{MPa} \approx 210\,000\,\mathrm{MPa} = 210\,\mathrm{GPa}$.« -/
theorem modul_preizkusanca {σ ε dL E Re Rm : ℝ} (h : Preizkus σ ε dL E Re Rm) : |(10000 : ℝ) / 78.54 - 127.3| < 0.05 ∧ |σ - 127.3| < 0.05 ∧ ε = 0.0303 / 50.0 ∧
    ε = 6.06 / 10 ^ 4 ∧ E = σ / ε ∧ |(127.3 : ℝ) / (6.06 / 10 ^ 4) - 210000| < 500 ∧ |E - 210000| < 500 ∧ 210000 * MPa = 210 * GPa := by
  have := pi_pos
  obtain ⟨a, b, c, -, -⟩ := prez h
  refine ⟨by norm_num [abs_lt], by rw [a]; exact dpi rfl (by norm_num), by rw [b]; norm_num, by rw [b]; norm_num, ?_, by norm_num [abs_lt],
    by rw [c]; exact dpi rfl (by norm_num), by norm_num [MPa, GPa]⟩
  rw [a, b, c]; field_simp; norm_num

example := modul_preizkusanca prez_zg

/-- Inženirski napetosti pri tečenju in pri največji sili.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#meja-tecenja-in-trdnost
besedilo: »Meja tečenja in natezna trdnost (inženirski napetosti, deljeno z $A_0$): $R_e = 18\,500/78{,}54 \approx 235{,}5\,\mathrm{MPa}$, $R_m = 28\,300/78{,}54 \approx 360{,}3\,\mathrm{MPa}$.« -/
theorem meja_tecenja_in_trdnost {σ ε dL E Re Rm : ℝ} (h : Preizkus σ ε dL E Re Rm) :
    |(18500 : ℝ) / 78.54 - 235.5| < 0.05 ∧ |Re - 235.5| < 0.05 ∧ |(28300 : ℝ) / 78.54 - 360.3| < 0.05 ∧ |Rm - 360.3| < 0.05 := by
  obtain ⟨-, -, -, a, b⟩ := prez h
  exact ⟨by norm_num [abs_lt], by rw [a]; exact dpi rfl (by norm_num), by norm_num [abs_lt], by rw [b]; exact dpi rfl (by norm_num)⟩

example := meja_tecenja_in_trdnost prez_zg

/-- Relativni raztezek merilne dolžine s 50,0 na 63,5 mm: 63,5 = 50(1 + A).
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#raztezek-po-pretrgu
besedilo: »Raztezek po pretrgu: $A = (63{,}5 - 50{,}0)/50{,}0 = 0{,}27$, torej $27\,\%$« -/
theorem raztezek_po_pretrgu (A : ℝ) : 63.5 = 50.0 * (1 + A) ↔ A = 0.27 := by
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Prerez na mestu pretrga (premer 6,2 mm) in relativno zmanjšanje prereza.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#kontrakcija
besedilo: »Kontrakcija: $A_u = \pi \cdot 6{,}2^2/4\,\mathrm{mm^2} \approx 30{,}19\,\mathrm{mm^2}$, $Z = (78{,}54 - 30{,}19)/78{,}54 \approx 0{,}616$, torej okoli $62\,\%$.« -/
theorem kontrakcija (Z : ℝ) (h : presek 6.2 = presek 10 * (1 - Z)) :
    |presek 6.2 - 30.19| < 0.005 ∧ |((78.54 : ℝ) - 30.19) / 78.54 - 0.616| < 0.0005 ∧ |Z - 0.616| < 0.0005 ∧ |100 * Z - 62| < 0.5 := by
  have : Z = 0.6156 := by
    have := pi_pos
    unfold presek at h
    refine mul_left_cancel₀ this.ne' ?_
    linarith
  exact ⟨kpi (k := 9.61) (by unfold presek; norm_num; ring) (by norm_num), by norm_num [abs_lt], by rw [this]; norm_num [abs_lt], by rw [this]; norm_num [abs_lt]⟩

example := kontrakcija 0.6156 (by unfold presek; norm_num; ring)

/-- Dopustna napetost iz izmerjene meje tečenja pri faktorju 1,5.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#dopustna-preizkus
besedilo: »(c) Za duktilen material je merilo meja tečenja: $\sigma_{dop} = 235{,}5/1{,}5\,\mathrm{MPa} \approx 157\,\mathrm{MPa}$.« -/
theorem dopustna_preizkus {σ ε dL E Re Rm : ℝ} (h : Preizkus σ ε dL E Re Rm) : |(235.5 : ℝ) / 1.5 - 157| < 0.5 ∧ |Re / 1.5 - 157| < 0.5 := by
  obtain ⟨-, -, -, a, -⟩ := prez h
  exact ⟨by norm_num [abs_lt], dpi (k := 740 / 1.5) (by rw [a]; ring) (by norm_num)⟩

example := dopustna_preizkus prez_zg

/-- Računa z zaokroženimi vrednostmi in natančen izid: 20 mm pri sili 50 kN ne zadošča, 21 mm je najmanjši celi premer.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#premer-iz-preizkusa
besedilo: »Potreben prerez: $A \geq 50\,000/157\,\mathrm{mm^2} \approx 318{,}5\,\mathrm{mm^2}$, premer $d \geq \sqrt{4 \cdot 318{,}5/\pi}\,\mathrm{mm} \approx 20{,}14\,\mathrm{mm}$; izberemo $d = 21\,\mathrm{mm}$ ($20\,\mathrm{mm}$ bi bil premalo).« -/
theorem premer_iz_preizkusa {σ ε dL E Re Rm : ℝ} (h : Preizkus σ ε dL E Re Rm) : |(50000 : ℝ) / 157 - 318.5| < 0.05 ∧ |√(4 * 318.5 / π) - 20.14| < 0.005 ∧
    ¬ 50000 / presek 20 ≤ Re / 1.5 ∧ IsLeast {d : ℕ | 0 < d ∧ 50000 / presek d ≤ Re / 1.5} 21 := by
  have hp := pi_meji; have h0 := pi_pos
  obtain ⟨-, -, -, rfl, -⟩ := prez h
  have e : π * (740 / π / 1.5) = 740 / 1.5 := by field_simp
  have k : IsLeast {d : ℕ | 0 < d ∧ 50000 / presek d ≤ 740 / π / 1.5} 21 := cel 20 (by positivity) (by rw [e]; norm_num) (by rw [e]; norm_num)
  refine ⟨by norm_num [abs_lt], ?_, fun hc => ?_, k⟩
  · refine kor 2 (sqrt_nonneg _) (by norm_num) ?_ ?_ <;> rw [sq_sqrt (by positivity)]
    · rw [lt_div_iff₀ (by positivity)]; norm_num; linarith
    · rw [div_lt_iff₀ (by positivity)]; norm_num; linarith
  · have := k.2 (show (20 : ℕ) ∈ {d : ℕ | 0 < d ∧ 50000 / presek d ≤ 740 / π / 1.5} from ⟨by norm_num, by exact_mod_cast hc⟩)
    omega

example := premer_iz_preizkusa prez_zg

/-- Zaokroženi izidi preizkusa (modul v GPa).
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#odgovor-preizkus
besedilo: »Odgovor: $E \approx 210\,\mathrm{GPa}$, $R_e \approx 236\,\mathrm{MPa}$, $R_m \approx 360\,\mathrm{MPa}$, $A = 27\,\%$, $Z \approx 62\,\%$;« -/
theorem odgovor_preizkus {σ ε dL E Re Rm A Z : ℝ} (h : Preizkus σ ε dL E Re Rm) (hA : 63.5 = 50.0 * (1 + A)) (hZ : presek 6.2 = presek 10 * (1 - Z)) :
    |E / 1000 - 210| < 0.5 ∧ |Re - 236| < 0.5 ∧ |Rm - 360| < 0.5 ∧ A = 0.27 ∧ |100 * Z - 62| < 0.5 := by
  obtain ⟨-, -, c, a, b⟩ := prez h
  exact ⟨dpi (k := 20000 / 0.0303 / 1000) (by rw [c]; ring) (by norm_num), by rw [a]; exact dpi rfl (by norm_num), by rw [b]; exact dpi rfl (by norm_num),
    (raztezek_po_pretrgu A).1 hA, (kontrakcija Z hZ).2.2.2⟩

example := odgovor_preizkus prez_zg (A := 0.27) (by norm_num) (by unfold presek; norm_num; ring : presek 6.2 = presek 10 * (1 - 0.6156))

/-- Po razbremenitvi (elastično, z naklonom E) pri napetosti σ in deformaciji ε ostane ε − σ/E: trajna deformacija je 0,2 % natanko na premici z naklonom E skozi ε = 0,002. Največja sila na začetni prerez je največja inženirska napetost.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#najvecja-inzenirska-napetost
besedilo: »$R_{p0{,}2}$ je napetost, pri kateri po razbremenitvi ostane $0{,}2\,\%$ trajne deformacije (za materiale brez izrazite meje). $R_m = F_m/A_0$ je največja inženirska napetost.« -/
theorem najvecja_inzenirska_napetost {E A₀ Fm : ℝ} {F : ℝ → ℝ} (hE : 0 < E) (hA : 0 < A₀) (hF : IsGreatest (range F) Fm) :
    (∀ σ ε εt : ℝ, σ = E * (ε - εt) → (εt = 0.2 / 100 ↔ σ = E * (ε - 0.002))) ∧ IsGreatest (range fun t => F t / A₀) (Fm / A₀) := by
  refine ⟨fun σ ε εt h => ?_, ?_, ?_⟩
  · rw [h, mul_right_inj' hE.ne']; constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  · obtain ⟨t, rfl⟩ := hF.1; exact ⟨t, rfl⟩
  · rintro _ ⟨t, rfl⟩; exact div_le_div_of_nonneg_right (hF.2 ⟨t, rfl⟩) hA.le

example := najvecja_inzenirska_napetost (E := 70000) (A₀ := 80) (F := fun _ => 3) (Fm := 3) (by norm_num) (by norm_num) ⟨⟨0, rfl⟩, by rintro _ ⟨t, rfl⟩; exact le_rfl⟩
example := (najvecja_inzenirska_napetost (E := 70000) (A₀ := 80) (F := fun _ => 3) (Fm := 3) (by norm_num) (by norm_num) ⟨⟨0, rfl⟩, by rintro _ ⟨t, rfl⟩; exact le_rfl⟩).1
  70 0.003 0.002 (by norm_num)

/-! ## Naloga 3: armiranobetonski steber (tlačne sile štejemo pozitivno) -/

/-- Prerez štirih jeklenih palic premera 20 mm. -/
noncomputable def As : ℝ := 4 * presek 20
/-- Prerez betona v stebru 300 mm × 300 mm. -/
noncomputable def Ab : ℝ := 300 * 300 - As

/-- pomozno -/
theorem as_ab : As = 400 * π ∧ Ab = 90000 - 400 * π := by constructor <;> simp only [Ab, As, presek] <;> ring
/-- pomozno -/
theorem togost : 30000 * Ab + 200000 * As = 2700000000 + 68000000 * π := by rw [as_ab.1, as_ab.2]; ring
/-- pomozno -/
theorem steber {Nb Ns σb σs ε : ℝ} (h : Sestav 30000 Ab 200000 As 1200000 Nb Ns σb σs ε) : ε = 1200 / (2700000 + 68000 * π) ∧ σb = 30000 * ε ∧ σs = 200000 * ε ∧ Ns = 80000000 * π * ε := by
  have := pi_pos
  obtain ⟨a, b, c, -, e⟩ := (ses (by rw [togost]; positivity)).1 h
  refine ⟨?_, b, c, by rw [e, as_ab.1]; ring⟩
  rw [a, togost]; field_simp; ring
/-- pomozno -/
theorem eps {Nb Ns σb σs ε : ℝ} (h : Sestav 30000 Ab 200000 As 1200000 Nb Ns σb σs ε) : 0.00041185 < ε ∧ ε < 0.00041187 := by
  have := pi_meji
  rw [(steber h).1, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]
  constructor <;> linarith
/-- pomozno -/
theorem steber_zg : Sestav 30000 Ab 200000 As 1200000 (30000 * Ab * (1200000 / (30000 * Ab + 200000 * As))) (200000 * As * (1200000 / (30000 * Ab + 200000 * As)))
    (30000 * (1200000 / (30000 * Ab + 200000 * As))) (200000 * (1200000 / (30000 * Ab + 200000 * As))) (1200000 / (30000 * Ab + 200000 * As)) := zg2 (by rw [togost]; have := pi_pos; positivity)

/-- Ravnotežna enačba sama ima neskončno rešitev (za vsako silo v betonu); z enako deformacijo in Hookovim zakonom je rešitev ena sama.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#staticna-nedolocenost
besedilo: »Naloga je statično nedoločena: ena ravnotežna enačba $N_b + N_s = F$ in dve neznanki. Dodamo pogoj skladnosti: beton in jeklo sta sprijeta, zato imata enako deformacijo $\varepsilon$.« -/
theorem staticna_nedolocenost (F : ℝ) : {N : ℝ × ℝ | N.1 + N.2 = F}.Infinite ∧ ∃! q : ℝ × ℝ × ℝ × ℝ × ℝ, Sestav 30000 Ab 200000 As F q.1 q.2.1 q.2.2.1 q.2.2.2.1 q.2.2.2.2 := by
  have h0 : 0 < 30000 * Ab + 200000 * As := by rw [togost]; have := pi_pos; positivity
  constructor
  · refine infinite_of_injective_forall_mem (f := fun t : ℝ => (t, F - t)) (fun a b h => (Prod.mk.inj h).1) fun t => ?_
    simp
  · refine ⟨(_, _, _, _, _), zg2 h0, ?_⟩
    rintro ⟨a, b, c, d, e⟩ h
    obtain ⟨p, q, r, s, t⟩ := (ses h0).1 h
    dsimp only at p q r s t
    simp only [Prod.mk.injEq]
    exact ⟨by rw [s, p], by rw [t, p], by rw [q, p], by rw [r, p], p⟩

/-- Prereza jekla in betona.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#prereza-stebra
besedilo: »Prereza: $A_s = 4 \cdot \pi \cdot 20^2/4\,\mathrm{mm^2} \approx 1257\,\mathrm{mm^2}$, $A_b = 90\,000 - 1257 \approx 88\,743\,\mathrm{mm^2}$.« -/
theorem prereza_stebra : As = 4 * π * 20 ^ 2 / 4 ∧ |As - 1257| < 0.5 ∧ (90000 : ℝ) - 1257 = 88743 ∧ |Ab - 88743| < 0.5 := by
  have := pi_meji
  refine ⟨by rw [as_ab.1]; ring, kpi (k := 400) as_ab.1 (by norm_num), by norm_num, ?_⟩
  rw [as_ab.2, abs_lt]; constructor <;> linarith

/-- Za poljubna prereza in modula sprijetega para: sila je deformacija krat vsota osnih togosti.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#sila-stebra
besedilo: »S Hookovim zakonom: $F = \varepsilon\,(E_bA_b + E_sA_s)$.« -/
theorem sila_stebra {Eb Ab Es As F Nb Ns σb σs ε : ℝ} (h : Sestav Eb Ab Es As F Nb Ns σb σs ε) : F = ε * (Eb * Ab + Es * As) := by
  rw [← h.ravnovesje, h.sila1, h.sila2, h.hooke1, h.hooke2]; ring

example := sila_stebra steber_zg

/-- Vsota osnih togosti v N (natančno in z zaokroženima prerezoma).
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#togost-stebra
besedilo: »$E_bA_b + E_sA_s \approx 30\,000 \cdot 88\,743 + 200\,000 \cdot 1257\,\mathrm{N} \approx 2{,}914 \cdot 10^9\,\mathrm{N}$.« -/
theorem togost_stebra : |(30000 * 88743 + 200000 * 1257 : ℝ) / 10 ^ 9 - 2.914| < 0.0005 ∧ |(30000 * Ab + 200000 * As) / 10 ^ 9 - 2.914| < 0.0005 := by
  have := pi_meji
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [togost, abs_lt]; constructor <;> norm_num <;> linarith

/-- Skupna deformacija jekla in betona.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#deformacija-stebra
besedilo: »$\varepsilon = 1{,}2 \cdot 10^6/2{,}914 \cdot 10^9 \approx 4{,}12 \cdot 10^{-4}$ (skrček).« -/
theorem deformacija_stebra {Nb Ns σb σs ε : ℝ} (h : Sestav 30000 Ab 200000 As 1200000 Nb Ns σb σs ε) :
    |(1.2 * 10 ^ 6 : ℝ) / (2.914 * 10 ^ 9) * 10 ^ 4 - 4.12| < 0.005 ∧ |ε * 10 ^ 4 - 4.12| < 0.005 := by
  have := eps h
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> norm_num at this ⊢ <;> linarith [this.1, this.2]

example := deformacija_stebra steber_zg

/-- Napetosti v betonu in jeklu (tlak).
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#napetosti-stebra
besedilo: »Napetosti: $\sigma_b = E_b\varepsilon \approx 30\,000 \cdot 4{,}12 \cdot 10^{-4}\,\mathrm{MPa} \approx 12{,}4\,\mathrm{MPa}$, $\sigma_s = E_s\varepsilon \approx 200\,000 \cdot 4{,}12 \cdot 10^{-4}\,\mathrm{MPa} \approx 82{,}4\,\mathrm{MPa}$ (oboje tlak).« -/
theorem napetosti_stebra {Nb Ns σb σs ε : ℝ} (h : Sestav 30000 Ab 200000 As 1200000 Nb Ns σb σs ε) : σb = 30000 * ε ∧ |(30000 : ℝ) * (4.12 / 10 ^ 4) - 12.4| < 0.05 ∧
    |σb - 12.4| < 0.05 ∧ σs = 200000 * ε ∧ (200000 : ℝ) * (4.12 / 10 ^ 4) = 82.4 ∧ |σs - 82.4| < 0.05 := by
  have k := eps h
  obtain ⟨-, a, b, -⟩ := steber h
  refine ⟨a, by norm_num [abs_lt], ?_, b, by norm_num, ?_⟩
  · rw [a, abs_lt]; constructor <;> norm_num at k ⊢ <;> linarith [k.1, k.2]
  · rw [b, abs_lt]; constructor <;> norm_num at k ⊢ <;> linarith [k.1, k.2]

example := napetosti_stebra steber_zg

/-- pomozno -/
theorem sila_jekla {Nb Ns σb σs ε : ℝ} (h : Sestav 30000 Ab 200000 As 1200000 Nb Ns σb σs ε) : |Ns / 1000 - 103.51| < 0.01 := by
  have := pi_meji
  obtain ⟨a, -, -, b⟩ := steber h
  refine ulo (p := 96000000 * π) (q := 2700000 + 68000 * π) (by rw [b, a]; field_simp; norm_num) (by linarith) ?_ ?_ <;> norm_num <;> linarith

/-- Delež sile, ki ga nosi jeklo, in delež prereza (v odstotkih).
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#delez-jekla
besedilo: »okoli $8{,}6\,\%$ sile, čeprav je jekla le $1{,}4\,\%$ prereza.« -/
theorem delez_jekla {Nb Ns σb σs ε : ℝ} (h : Sestav 30000 Ab 200000 As 1200000 Nb Ns σb σs ε) : |100 * Ns / 1200000 - 8.6| < 0.05 ∧ |100 * As / (300 * 300) - 1.4| < 0.05 := by
  have k := abs_lt.1 (sila_jekla h)
  refine ⟨?_, kpi (k := 4 / 9) (by rw [as_ab.1]; ring) (by norm_num)⟩
  rw [abs_lt]; constructor <;> norm_num at k ⊢ <;> linarith [k.1, k.2]

example := delez_jekla steber_zg

/-- Povzetek izidov; razmerje napetosti je razmerje modulov.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#odgovor-steber
besedilo: »Odgovor: beton je tlačen z okoli $12{,}4\,\mathrm{MPa}$, jeklo z okoli $82{,}4\,\mathrm{MPa}$; jeklo nosi približno $104\,\mathrm{kN}$ ali $8{,}6\,\%$ sile. Razmerje napetosti je razmerje modulov, $E_s/E_b \approx 6{,}7$.« -/
theorem odgovor_steber {Nb Ns σb σs ε : ℝ} (h : Sestav 30000 Ab 200000 As 1200000 Nb Ns σb σs ε) : |σb - 12.4| < 0.05 ∧ |σs - 82.4| < 0.05 ∧ |Ns / 1000 - 104| < 0.5 ∧
    |100 * Ns / 1200000 - 8.6| < 0.05 ∧ σs / σb = 200000 / 30000 ∧ |(200000 : ℝ) / 30000 - 6.7| < 0.05 := by
  have k := abs_lt.1 (sila_jekla h); have e := eps h
  refine ⟨(napetosti_stebra h).2.2.1, (napetosti_stebra h).2.2.2.2.2, by rw [abs_lt]; constructor <;> norm_num at k ⊢ <;> linarith [k.1, k.2], (delez_jekla h).1, ?_, by norm_num [abs_lt]⟩
  have : ε ≠ 0 := by linarith [e.1]
  rw [h.hooke1, h.hooke2]; field_simp

example := odgovor_steber steber_zg

/-! ## Korak za korakom: jeklena žica, d = 2 mm, L₀ = 3000 mm, F = 500 N -/

/-- pomozno -/
theorem zica_zg : Palica 500 (presek 2) 3000 210000 (500 / presek 2) (500 / (210000 * presek 2)) (500 * 3000 / (210000 * presek 2)) := zg ⟨(presek_poz (by norm_num)).ne', by norm_num⟩
/-- pomozno -/
theorem zica {σ ε dL : ℝ} (h : Palica 500 (presek 2) 3000 210000 σ ε dL) : |σ - 159.15| < 0.01 ∧ ε = σ / 210000 ∧ dL = σ / 210000 * 3000 := by
  have := pi_pos
  obtain ⟨rfl, rfl, rfl⟩ := (pal ⟨(presek_poz (by norm_num)).ne', by norm_num⟩).1 h
  exact ⟨dpi (k := 500) (by unfold presek; ring) (by norm_num), by ring, by ring⟩

/-- Prerez žice premera 2 mm.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#prerez-zice
besedilo: »**Prerez v mm²:** $A = \pi \cdot 2{,}0^2/4\,\mathrm{mm^2} \approx 3{,}14\,\mathrm{mm^2}$.« -/
theorem prerez_zice : presek 2 = π * 2.0 ^ 2 / 4 ∧ |presek 2 - 3.14| < 0.005 := ⟨by unfold presek; norm_num, kpi (k := 1) (by unfold presek; ring) (by norm_num)⟩

/-- Napetost v žici.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#napetost-zice
besedilo: »**Napetost v MPa:** $\sigma = 500/3{,}14\,\mathrm{MPa} \approx 159\,\mathrm{MPa}$.« -/
theorem napetost_zice {σ ε dL : ℝ} (h : Palica 500 (presek 2) 3000 210000 σ ε dL) : |(500 : ℝ) / 3.14 - 159| < 0.5 ∧ |σ - 159| < 0.5 := by
  have k := abs_lt.1 (zica h).1
  exact ⟨by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [k.1, k.2]⟩

example := napetost_zice zica_zg

/-- Napetost v žici je pod mejo tečenja 235 MPa.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#linearno-podrocje
besedilo: »$159 < 235$, da; Hookov zakon velja.« -/
theorem linearno_podrocje {σ ε dL : ℝ} (h : Palica 500 (presek 2) 3000 210000 σ ε dL) : (159 : ℝ) < 235 ∧ σ < 235 := by
  have k := abs_lt.1 (zica h).1
  exact ⟨by norm_num, by linarith [k.2]⟩

example := linearno_podrocje zica_zg

/-- Deformacija, tudi v promilih.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#deformacija-zice
besedilo: »**Deformacija:** $\varepsilon = 159/210\,000 \approx 7{,}6 \cdot 10^{-4}$, torej $0{,}76\,‰$.« -/
theorem deformacija_zice {σ ε dL : ℝ} (h : Palica 500 (presek 2) 3000 210000 σ ε dL) :
    |(159 : ℝ) / 210000 * 10 ^ 4 - 7.6| < 0.05 ∧ |ε * 10 ^ 4 - 7.6| < 0.05 ∧ (7.6 / 10 ^ 4 : ℝ) * 1000 = 0.76 := by
  obtain ⟨k, e, -⟩ := zica h
  have k := abs_lt.1 k
  refine ⟨by norm_num [abs_lt], ?_, by norm_num⟩
  rw [e, abs_lt]; constructor <;> norm_num at k ⊢ <;> linarith [k.1, k.2]

example := deformacija_zice zica_zg

/-- Podaljšek žice.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#podaljsek-zice
besedilo: »**Podaljšek v mm:** $\Delta L = 7{,}6 \cdot 10^{-4} \cdot 3000\,\mathrm{mm} \approx 2{,}3\,\mathrm{mm}$.« -/
theorem podaljsek_zice {σ ε dL : ℝ} (h : Palica 500 (presek 2) 3000 210000 σ ε dL) : |(7.6 : ℝ) / 10 ^ 4 * 3000 - 2.3| < 0.05 ∧ |dL - 2.3| < 0.05 := by
  obtain ⟨k, -, e⟩ := zica h
  have k := abs_lt.1 k
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [e, abs_lt]; constructor <;> norm_num at k ⊢ <;> linarith [k.1, k.2]

example := podaljsek_zice zica_zg

/-- Varnost n iz nσ = 235 MPa je pod 1,5: pri zahtevani varnosti 1,5 žica ne zadošča.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#varnost-zice
besedilo: »**Varnost:** $n = 235/159 \approx 1{,}48$; pri zahtevanem $1{,}5$ je žica malenkost prešibka« -/
theorem varnost_zice {σ ε dL n : ℝ} (h : Palica 500 (presek 2) 3000 210000 σ ε dL) (hn : n * σ = 235) :
    |(235 : ℝ) / 159 - 1.48| < 0.005 ∧ |n - 1.48| < 0.005 ∧ n < 1.5 ∧ ¬ σ ≤ 235 / 1.5 := by
  have k := abs_lt.1 (zica h).1
  have s : 0 < σ := by linarith [k.1]
  have e : n = 235 / σ := by rw [eq_div_iff s.ne', hn]
  refine ⟨by norm_num [abs_lt], ulo e s (by linarith [k.2]) (by linarith [k.1]), ?_, ?_⟩
  · rw [e, div_lt_iff₀ s]; linarith [k.1]
  · rw [le_div_iff₀ (by norm_num)]; linarith [k.1]

example := varnost_zice zica_zg (n := 235 / (500 / presek 2)) (div_mul_cancel₀ _ (div_pos (by norm_num) (presek_poz (by norm_num))).ne')

/-! ## Bolj natančno in uporaba -/

/-- Prava napetost F/A in logaritemska deformacija ln(L/L₀) ob ohranjeni prostornini AL = A₀L₀ (dokler je preizkušanec enakomeren), izraženi z inženirskima σ = F/A₀ in ε = (L − L₀)/L₀.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#prava-napetost
besedilo: »Prava napetost deli s trenutnim prerezom $A$, prava (logaritemska) deformacija pa je $\varepsilon_t = \ln(L/L_0)$. Ker se pri plastični deformaciji prostornina ohranja, je $\sigma_t = \sigma(1 + \varepsilon)$ in $\varepsilon_t = \ln(1 + \varepsilon)$ do začetka vratu« -/
theorem prava_napetost {F A₀ A L₀ L σ ε σt εt : ℝ} (hA₀ : 0 < A₀) (hA : 0 < A) (hL₀ : 0 < L₀) (_hL : 0 < L) (hV : A * L = A₀ * L₀) (h1 : σ = F / A₀) (h2 : ε = (L - L₀) / L₀)
    (h3 : σt = F / A) (h4 : εt = log (L / L₀)) : σt = σ * (1 + ε) ∧ εt = log (1 + ε) := by
  have e : 1 + ε = L / L₀ := by rw [h2]; field_simp; ring
  refine ⟨?_, by rw [h4, e]⟩
  rw [h3, h1, e, div_mul_div_comm, div_eq_div_iff hA.ne' (by positivity)]
  linear_combination -F * hV

example := prava_napetost (F := 10) (A₀ := 2) (A := 1) (L₀ := 1) (L := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl rfl rfl

/-- Splošni zakon e = ((1 + ν)S − ν sled(S) I)/E za simetrično matriko S daje simetrično e (šest neodvisnih komponent); pri enoosni napetosti σ v smeri 1 je σ = E e₁₁, prečni deformaciji sta −ν e₁₁, strižnih ni.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#enoosni-hookov-zakon
besedilo: »Hookov zakon za izotropen material poveže šest komponent napetosti s šestimi komponentami deformacije prek dveh konstant, $E$ in $\nu$. Enoosni zakon $\sigma = E\varepsilon$ je poseben primer.« -/
theorem enoosni_hookov_zakon {E ν σ : ℝ} (hE : E ≠ 0) {H : Matrix (Fin 3) (Fin 3) ℝ → Matrix (Fin 3) (Fin 3) ℝ} (hH : ∀ S, H S = (1 / E) • ((1 + ν) • S - (ν * S.trace) • 1)) :
    (∀ S, S.IsSymm → (H S).IsSymm) ∧ σ = E * H !![σ, 0, 0; 0, 0, 0; 0, 0, 0] 0 0 ∧
      H !![σ, 0, 0; 0, 0, 0; 0, 0, 0] = !![σ / E, 0, 0; 0, -ν * (σ / E), 0; 0, 0, -ν * (σ / E)] := by
  refine ⟨fun S hS => ?_, ?_, ?_⟩
  · rw [hH, Matrix.IsSymm, Matrix.transpose_smul, Matrix.transpose_sub, Matrix.transpose_smul, Matrix.transpose_smul, hS.eq, Matrix.transpose_one]
  · rw [hH]; simp [Matrix.trace, Fin.sum_univ_three]; field_simp; ring
  · rw [hH]; ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.trace, Fin.sum_univ_three] <;> field_simp <;> ring

example := (enoosni_hookov_zakon (E := 210000) (ν := 0.3) (σ := 100) (by norm_num) (H := fun S => ((1 / 210000 : ℝ) • ((1 + 0.3 : ℝ) • S - ((0.3 : ℝ) * S.trace) • 1))) (fun _ => rfl)).1
  1 Matrix.isSymm_one

/-- Oznaka a.b: a = R_m/100 in b = 10 R_e/R_m; za vsak razred je R_e desetkratni zmnožek števk, za 8.8 je R_m = 800 MPa in R_e = 640 MPa.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#trdnostni-razred
besedilo: »prva številka pomeni $R_m \approx 800\,\mathrm{MPa}$, zmnožek obeh števk krat deset pa mejo tečenja, okoli $640\,\mathrm{MPa}$.« -/
theorem trdnostni_razred {a b Rm Re : ℝ} (ha : 0 < a) (h1 : a = Rm / 100) (h2 : b = 10 * Re / Rm) : Re = a * b * 10 ∧ (a = 8 → b = 8 → Rm = 800 ∧ Re = 640) := by
  have : Rm = 100 * a := by rw [h1]; ring
  have e : Re = a * b * 10 := by rw [h2, this]; field_simp; ring
  exact ⟨e, fun x y => by rw [this, e, x, y]; norm_num⟩

example := (trdnostni_razred (a := 8) (b := 8) (Rm := 800) (Re := 640) (by norm_num) (by norm_num) (by norm_num)).2 rfl rfl

/-! ## Preveri se -/

/-- Diagram σ(ε), ki je na [0, εₚ] oblike σ = Eε: sekanta med poljubnima točkama in odvod v notranjosti sta E.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#naklon-diagrama
besedilo: »V linearnem področju je $\sigma = E\varepsilon$, zato je naklon premice $E$.« -/
theorem naklon_diagrama {σ : ℝ → ℝ} {E εp : ℝ} (h : ∀ ε ∈ Icc 0 εp, σ ε = E * ε) :
    (∀ a ∈ Icc 0 εp, ∀ b ∈ Icc 0 εp, a ≠ b → (σ b - σ a) / (b - a) = E) ∧ ∀ ε ∈ Ioo 0 εp, HasDerivAt σ E ε := by
  refine ⟨fun a ha b hb hab => ?_, fun ε hε => ?_⟩
  · rw [h a ha, h b hb, ← mul_sub]; exact mul_div_cancel_right₀ _ (sub_ne_zero.2 hab.symm)
  · refine HasDerivAt.congr_of_eventuallyEq (by simpa using (hasDerivAt_id' ε).const_mul E) ?_
    filter_upwards [Ioo_mem_nhds hε.1 hε.2] with x hx using h x ⟨hx.1.le, hx.2.le⟩

example := (naklon_diagrama (σ := fun x => 210000 * x) (E := 210000) (εp := 0.001) (fun _ _ => rfl)).1 0 (by norm_num) 0.0005 (by norm_num) (by norm_num)

/-- Napačna pot: prerez πd² je štirikrat prevelik, napetost je potem približno 40 MPa namesto 159 MPa.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#brez-stirice
besedilo: »Prerez si izračunal s $\pi d^2$ brez deljenja s $4$; prerez je bil štirikrat prevelik.« -/
theorem brez_stirice : π * 2 ^ 2 = 4 * presek 2 ∧ |500 / (π * 2 ^ 2) - 40| < 0.5 ∧ 500 / (π * 2 ^ 2) ≠ 500 / presek 2 := by
  have := pi_pos
  have e : π * 2 ^ 2 = 4 * presek 2 := by unfold presek; ring
  refine ⟨e, dpi (k := 125) (by field_simp; norm_num) (by norm_num), fun h => ?_⟩
  have p := presek_poz (d := 2) (by norm_num)
  rw [e] at h; field_simp at h; norm_num at h

/-- N/mm² je MPa in ne Pa.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#newton-na-mm2
besedilo: »Sila v $\mathrm{N}$ deljena s prerezom v $\mathrm{mm^2}$ da $\mathrm{N/mm^2} = \mathrm{MPa}$, ne $\mathrm{Pa}$.« -/
theorem newton_na_mm2 : ∀ F A : ℝ, A ≠ 0 → F / (A * mm ^ 2) = F / A * MPa ∧ (F ≠ 0 → F / (A * mm ^ 2) ≠ F / A) := by
  intro F A hA
  have e : F / (A * mm ^ 2) = F / A * MPa := by simp only [mm, MPa]; field_simp; norm_num
  refine ⟨e, fun hF h => ?_⟩
  rw [e, mul_eq_left₀ (div_ne_zero hF hA)] at h; norm_num [MPa] at h

example := (newton_na_mm2 500 3.14 (by norm_num)).2 (by norm_num)

/-- Prerez in napetost žice premera 2 mm pri 500 N, z enoto MPa v paskalih.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#kviz-zica
besedilo: »$A = \pi \cdot 2{,}0^2/4 \approx 3{,}14\,\mathrm{mm^2}$, $\sigma = 500/3{,}14 \approx 159\,\mathrm{N/mm^2} = 159\,\mathrm{MPa}$.« -/
theorem kviz_zica {σ ε dL L E : ℝ} (hE : 0 < E) (h : Palica 500 (presek 2) L E σ ε dL) : |presek 2 - 3.14| < 0.005 ∧ |(500 : ℝ) / 3.14 - 159| < 0.5 ∧ |σ - 159| < 0.5 ∧
    159 / mm ^ 2 = 159 * MPa := by
  obtain ⟨rfl, -, -⟩ := (pal ⟨(presek_poz (by norm_num)).ne', hE.ne'⟩).1 h
  exact ⟨prerez_zice.2, by norm_num [abs_lt], dpi (k := 500) (by unfold presek; ring) (by norm_num), by norm_num [mm, MPa]⟩

example := kviz_zica (L := 1) (E := 1) (by norm_num) (zg ⟨(presek_poz (by norm_num)).ne', by norm_num⟩)

/-- Korak 1 iz naloge: 200 mm² v kvadratnih metrih.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#pretvorba-prereza
besedilo: »$200\,\mathrm{mm^2} = 200 \cdot 10^{-6}\,\mathrm{m^2} = 2 \cdot 10^{-4}\,\mathrm{m^2}$; pretvorba je pravilna.« -/
theorem pretvorba_prereza : 200 * mm ^ 2 = 200 * (1 / 10 ^ 6) ∧ 200 * mm ^ 2 = 2 * (1 / 10 ^ 4) := by constructor <;> norm_num [mm]

/-- Korak 2 iz naloge: 40 kN na 200 mm² = 2 · 10⁻⁴ m².
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#racun-v-pa
besedilo: »$40\,000/(2 \cdot 10^{-4}) = 2 \cdot 10^8$; račun je pravilen.« -/
theorem racun_v_pa : 40000 / (2 * (1 / 10 ^ 4) : ℝ) = 2 * 10 ^ 8 ∧ 40000 / (200 * mm ^ 2) = 2 * 10 ^ 8 := by constructor <;> norm_num [mm]

/-- Korak 3 iz naloge: 2 · 10⁸ Pa je 200 MPa, ne 2000 MPa; isto da račun v N in mm².
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#napacna-pretvorba
besedilo: »$2 \cdot 10^8\,\mathrm{Pa} = 200\,\mathrm{MPa}$, ne $2000\,\mathrm{MPa}$ ($1\,\mathrm{MPa} = 10^6\,\mathrm{Pa}$). Hitreje: $40\,000\,\mathrm{N}/200\,\mathrm{mm^2} = 200\,\mathrm{MPa}$.« -/
theorem napacna_pretvorba : 2 * 10 ^ 8 = 200 * MPa ∧ 2 * 10 ^ 8 ≠ 2000 * MPa ∧ (40000 : ℝ) / 200 = 200 ∧ 200 / mm ^ 2 = 200 * MPa := by norm_num [mm, MPa]

/-- Napetost iz podaljška.
pomozno -/
theorem iz_podaljska {F A L E σ ε dL : ℝ} (hL : 0 < L) (h : Palica F A L E σ ε dL) : ε = dL / L ∧ σ = E * (dL / L) := by
  have : ε = dL / L := by rw [h.raztezek]; field_simp
  exact ⟨this, by rw [h.hooke, this]⟩

/-- Napačna pot: dolžina 2,0 m = 200 cm ob podaljšku 1,0 mm da 350 MPa, desetkrat preveč.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#dolzina-v-centimetrih
besedilo: »Dolžino si vzel v centimetrih ($200$), podaljšek pa v milimetrih; obe dolžini morata biti v isti enoti.« -/
theorem dolzina_v_centimetrih {F A σ ε : ℝ} (h : Palica F A 2000 70000 σ ε 1) : (70000 : ℝ) * (1 / 200) = 350 ∧ σ = 35 ∧ (350 : ℝ) = 10 * σ := by
  rw [(iz_podaljska (by norm_num) h).2]; norm_num

/-- pomozno -/
theorem al_palica : Palica 3500 100 2000 70000 35 (1 / 2000) 1 := by constructor <;> norm_num

example := dolzina_v_centimetrih al_palica

/-- Napačna pot: 70 namesto 70 000 da 0,035 namesto 35 MPa.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#modul-v-gpa
besedilo: »Modul si vstavil v $\mathrm{GPa}$ ($70$) namesto v $\mathrm{MPa}$ ($70\,000$), rezultat pa zapisal v $\mathrm{MPa}$.« -/
theorem modul_v_gpa {F A σ ε : ℝ} (h : Palica F A 2000 70000 σ ε 1) : 70 * ε = 0.035 ∧ 70 * ε ≠ σ ∧ 70 * GPa = 70000 * MPa := by
  rw [(iz_podaljska (by norm_num) h).1, (iz_podaljska (by norm_num) h).2]; norm_num [GPa, MPa]

example := modul_v_gpa al_palica

/-- Deformacija in napetost iz podaljška 1,0 mm palice dolžine 2000 mm.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#kviz-aluminij
besedilo: »$\varepsilon = 1{,}0/2000 = 5{,}0 \cdot 10^{-4}$, $\sigma = E\varepsilon = 70\,000 \cdot 5{,}0 \cdot 10^{-4}\,\mathrm{MPa} = 35\,\mathrm{MPa}$.« -/
theorem kviz_aluminij {F A σ ε : ℝ} (h : Palica F A 2000 70000 σ ε 1) : ε = 1.0 / 2000 ∧ ε = 5.0 / 10 ^ 4 ∧ σ = 70000 * ε ∧ σ = 35 := by
  rw [(iz_podaljska (by norm_num) h).1, (iz_podaljska (by norm_num) h).2]; norm_num

example := kviz_aluminij al_palica

/-- Napačna pot: razmerje premerov 1,14 ni razmerje napetosti; to je obratno razmerje prerezov, torej kvadrat razmerja premerov.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#razmerje-premerov
besedilo: »Primerjal si premera ($16/14 \approx 1{,}14$). Napetost je obratno sorazmerna s prerezom, ta pa s kvadratom premera.« -/
theorem razmerje_premerov : |(16 : ℝ) / 14 - 1.14| < 0.005 ∧ ∀ F d₁ d₂ : ℝ, 0 < F → 0 < d₁ → 0 < d₂ → F / presek d₂ / (F / presek d₁) = presek d₁ / presek d₂ ∧
    F / presek d₂ / (F / presek d₁) = (d₁ / d₂) ^ 2 := by
  refine ⟨by norm_num [abs_lt], fun F d₁ d₂ hF h1 h2 => ?_⟩
  have := pi_pos
  constructor <;> unfold presek <;> field_simp

example := razmerje_premerov.2 1000 16 14 (by norm_num) (by norm_num) (by norm_num)

/-- Palici premerov 16 mm in 14 mm pri isti sili: napetost naraste za okoli 31 %; če je bila enaka dopustni, je zdaj nad njo.
trditev: UNI-ULFKKT-STROJGRAD/napetosti-in-deformacije#korozija
besedilo: »$\sigma_2/\sigma_1 = A_1/A_2 = (16/14)^2 \approx 1{,}31$. Palica, ki je bila na meji dopustne napetosti, je zdaj nad njo« -/
theorem korozija {F s L E σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ} (hF : 0 < F) (hE : 0 < E) (h1 : Palica F (presek 16) L E σ₁ ε₁ d₁) (h2 : Palica F (presek 14) L E σ₂ ε₂ d₂) :
    σ₂ / σ₁ = presek 16 / presek 14 ∧ σ₂ / σ₁ = (16 / 14) ^ 2 ∧ |σ₂ / σ₁ - 1.31| < 0.005 ∧ (σ₁ = s → s < σ₂) := by
  have p := presek_poz (d := 16) (by norm_num)
  have q := presek_poz (d := 14) (by norm_num)
  obtain ⟨rfl, -, -⟩ := (pal ⟨p.ne', hE.ne'⟩).1 h1
  obtain ⟨rfl, -, -⟩ := (pal ⟨q.ne', hE.ne'⟩).1 h2
  obtain ⟨a, b⟩ := razmerje_premerov.2 F 16 14 hF (by norm_num) (by norm_num)
  refine ⟨a, b, by rw [b]; norm_num [abs_lt], ?_⟩
  rintro rfl
  have := pi_pos
  exact div_lt_div_of_pos_left hF q (by unfold presek; nlinarith)

example := (korozija (F := 1000) (L := 1) (E := 1) (by norm_num) (by norm_num) (zg ⟨(presek_poz (by norm_num)).ne', by norm_num⟩) (zg ⟨(presek_poz (by norm_num)).ne', by norm_num⟩)).2.2.2 rfl

end Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.NapetostiInDeformacije
