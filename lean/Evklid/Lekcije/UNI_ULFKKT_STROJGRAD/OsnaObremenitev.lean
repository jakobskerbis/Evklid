/-
vir: content/lessons/UNI-ULFKKT-STROJGRAD/osna-obremenitev.md
sha256: e95a7625851e6c071b80e4ba2299e7b7224d23b6ce4695d14f523d51f09f9486
Model: sile so v N, dolžine v mm, napetosti in moduli v MPa = N/mm² (skladne enote), temperature v K ali °C; pri lastni teži osnovne enote SI. Palica (`Palica`) je prizmatična
in v linearno elastičnem področju: ravnovesje σA = F (nateg pozitiven), ΔL = εL in superpozicija ε = σ/E + αΔT (Hookov zakon in linearni toplotni raztezek sta predpostavki modela).
Toga stena predpiše ΔL = 0, stena z režo δ (`Reza`) pa ΔL ≤ δ, sila je lahko le tlačna in je nič, dokler se palica stene ne dotika. Enakomernost napetosti je izpeljana iz
Bernoullijeve hipoteze (`Prerez`), integral za ΔL iz odvoda premika (`Osna`), sila lastne teže iz ravnovesja spodnjega kosa. »≈« so meje na zapisana mesta, tudi za račun z
zaokroženimi vmesnimi vrednostmi, kjer ga lekcija zapiše. Moduli, α in meja tečenja so podatki lekcije.
Ni v Leanu: Hookov zakon, meja proporcionalnosti, Saint-Venantovo načelo in vrednosti α, E kot izkustvena dejstva, metoda prereza kot postopek, uklon, enakost reakcij v splošni podpori,
drugi del koraka 5 primera 3 (200 000 · 0,00107 = 214, zapisano 213 velja za nezaokroženo deformacijo), vijačni spoji, dvigala, tirnice, natezni preizkus, zgodbe, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.OsnaObremenitev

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

/-- Prizmatična palica: F osna sila, A prerez, L dolžina, E modul, α razteznostni koeficient, ΔT segretje, σ napetost, ε deformacija, dL podaljšek. -/
structure Palica (F A L E α ΔT σ ε dL : ℝ) : Prop where
  ravnovesje : σ * A = F
  raztezek : dL = ε * L
  zveza : ε = σ / E + α * ΔT

/-- pomozno -/
theorem pal {F A L E α ΔT σ ε dL : ℝ} (h : A ≠ 0 ∧ E ≠ 0) :
    Palica F A L E α ΔT σ ε dL ↔ σ = F / A ∧ ε = F / (E * A) + α * ΔT ∧ dL = F * L / (E * A) + α * ΔT * L := by
  obtain ⟨hA, hE⟩ := h
  constructor
  · rintro ⟨a, b, c⟩
    have e : σ = F / A := by rw [← a]; field_simp
    have f : ε = F / (E * A) + α * ΔT := by rw [c, e]; field_simp
    exact ⟨e, f, by rw [b, f]; ring⟩
  · rintro ⟨rfl, rfl, rfl⟩
    constructor <;> field_simp
/-- pomozno -/
theorem zg {F A L E α ΔT : ℝ} (h : A ≠ 0 ∧ E ≠ 0) : Palica F A L E α ΔT (F / A) (F / (E * A) + α * ΔT) (F * L / (E * A) + α * ΔT * L) := (pal h).2 ⟨rfl, rfl, rfl⟩
/-- Brez segrevanja.
pomozno -/
theorem meh {F A L E α σ ε dL : ℝ} (h : A ≠ 0 ∧ E ≠ 0) : Palica F A L E α 0 σ ε dL ↔ σ = F / A ∧ ε = F / (E * A) ∧ dL = F * L / (E * A) := by
  rw [pal h]; simp
/-- pomozno -/
theorem mzg {F A L E α : ℝ} (h : A ≠ 0 ∧ E ≠ 0) : Palica F A L E α 0 (F / A) (F / (E * A)) (F * L / (E * A)) := (meh h).2 ⟨rfl, rfl, rfl⟩
/-- Vpeta palica: podaljšek je nič.
pomozno -/
theorem vpeta {F A L E α ΔT σ ε : ℝ} (h : A ≠ 0 ∧ E ≠ 0) (hL : L ≠ 0) : Palica F A L E α ΔT σ ε 0 ↔ σ = -E * α * ΔT ∧ ε = 0 ∧ F = -E * α * ΔT * A := by
  obtain ⟨hA, hE⟩ := h
  constructor
  · rintro ⟨a, b, c⟩
    have e : ε = 0 := by have := b.symm; rwa [mul_eq_zero, or_iff_left hL] at this
    have s : σ = -E * α * ΔT := by rw [e] at c; field_simp at c; linarith
    exact ⟨s, e, by rw [← a, s]⟩
  · rintro ⟨rfl, rfl, rfl⟩
    refine ⟨rfl, by ring, by field_simp; ring⟩
/-- pomozno -/
theorem vzg {A L E α ΔT : ℝ} (h : A ≠ 0 ∧ E ≠ 0 ∧ L ≠ 0) : Palica (-E * α * ΔT * A) A L E α ΔT (-E * α * ΔT) 0 0 := (vpeta ⟨h.1, h.2.1⟩ h.2.2).2 ⟨rfl, rfl, rfl⟩

/-- Palica med togima stenama s skupno režo δ: ne more se podaljšati za več kot δ, stena lahko le potiska, in to samo, ko je reža zaprta. -/
structure Reza (F A L E α ΔT σ ε dL δ : ℝ) : Prop where
  palica : Palica F A L E α ΔT σ ε dL
  stena : dL ≤ δ
  potisk : F ≤ 0
  dotik : F = 0 ∨ dL = δ

/-- pomozno -/
theorem reza {F A L E α ΔT σ ε dL δ : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (h : Reza F A L E α ΔT σ ε dL δ) :
    (α * ΔT * L ≤ δ → σ = 0 ∧ dL = α * ΔT * L) ∧ (δ ≤ α * ΔT * L → σ = -E * ((α * ΔT * L - δ) / L) ∧ dL = δ) := by
  obtain ⟨p, s, f, d⟩ := h
  obtain ⟨rfl, -, e⟩ := (pal ⟨hA.ne', hE.ne'⟩).1 p
  have c : 0 < L / (E * A) := by positivity
  have e' : dL = F * (L / (E * A)) + α * ΔT * L := by rw [e]; ring
  constructor
  · intro t
    have : F = 0 := by
      rcases d with d | d
      · exact d
      · by_contra hF
        have : F < 0 := lt_of_le_of_ne f hF
        nlinarith
    subst this; exact ⟨zero_div _, by rw [e']; ring⟩
  · intro t
    have k : dL = δ := by
      rcases d with d | d
      · subst d; linarith
      · exact d
    refine ⟨?_, k⟩
    have : F * (L / (E * A)) = δ - α * ΔT * L := by linarith
    field_simp at this ⊢; linarith
/-- pomozno -/
theorem rzg {A L E α ΔT δ : ℝ} (h : 0 < A ∧ 0 < E ∧ 0 < L) (t : δ ≤ α * ΔT * L) :
    Reza (-E * ((α * ΔT * L - δ) / L) * A) A L E α ΔT (-E * ((α * ΔT * L - δ) / L)) (δ / L) δ δ := by
  obtain ⟨hA, hE, hL⟩ := h
  refine ⟨⟨rfl, by field_simp, by field_simp; ring⟩, le_rfl, ?_, Or.inr rfl⟩
  have : 0 ≤ E * ((α * ΔT * L - δ) / L) * A := mul_nonneg (mul_nonneg hE.le (div_nonneg (by linarith) hL.le)) hA.le
  linarith

/-- Bernoullijeva hipoteza v prerezu P pri x₀: vzdolžni premik u(x, q) je za vsa vlakna q enak (prerezi ostanejo ravni in vzporedni); ε je odvod premika vlakna, σ = Eε,
N je rezultanta napetosti po prerezu. -/
structure Prerez (P : Set (ℝ × ℝ)) (u : ℝ → ℝ × ℝ → ℝ) (x₀ E N : ℝ) (ε σ : ℝ × ℝ → ℝ) : Prop where
  ravni : ∃ c : ℝ → ℝ, ∀ x, ∀ q ∈ P, u x q = c x
  vlakna : ∀ q ∈ P, HasDerivAt (fun x => u x q) (ε q) x₀
  hooke : ∀ q ∈ P, σ q = E * ε q
  ravnovesje : N = ∫ q in P, σ q

/-- pomozno -/
theorem prerez {P : Set (ℝ × ℝ)} {u : ℝ → ℝ × ℝ → ℝ} {x₀ E N : ℝ} {ε σ : ℝ × ℝ → ℝ} (hP : MeasurableSet P) (h0 : volume.real P ≠ 0) (h : Prerez P u x₀ E N ε σ) :
    (∀ q ∈ P, ∀ r ∈ P, ε q = ε r ∧ σ q = σ r) ∧ ∀ q ∈ P, N = σ q * volume.real P ∧ σ q = N / volume.real P := by
  obtain ⟨c, hc⟩ := h.ravni
  have a : ∀ q ∈ P, ∀ r ∈ P, ε q = ε r := fun q hq r hr => by
    refine (h.vlakna q hq).unique ?_
    have e : (fun x => u x q) = fun x => u x r := funext fun x => by rw [hc x q hq, hc x r hr]
    rw [e]; exact h.vlakna r hr
  have b : ∀ q ∈ P, ∀ r ∈ P, σ q = σ r := fun q hq r hr => by rw [h.hooke q hq, h.hooke r hr, a q hq r hr]
  refine ⟨fun q hq r hr => ⟨a q hq r hr, b q hq r hr⟩, fun q hq => ?_⟩
  have e : N = σ q * volume.real P := by
    rw [h.ravnovesje, setIntegral_congr_fun hP fun r hr => b r hr q hq, setIntegral_const, smul_eq_mul, mul_comm]
  exact ⟨e, by rw [e]; field_simp⟩
/-- Kvadratni prerez 1 × 1, u = 0,001 x.
pomozno -/
theorem prerez_zg : MeasurableSet (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ∧ volume.real (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ≠ 0 ∧
    Prerez (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) (fun x _ => 0.001 * x) 3 200000 (200000 * 0.001) (fun _ => 0.001) (fun _ => 200000 * 0.001) := by
  have v : volume.real (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) = 1 := by rw [Measure.volume_eq_prod, measureReal_prod_prod]; simp
  refine ⟨measurableSet_Icc.prod measurableSet_Icc, by rw [v]; norm_num, ⟨fun x => 0.001 * x, fun _ _ _ => rfl⟩, fun q _ => ?_, fun _ _ => rfl, ?_⟩
  · simpa using (hasDerivAt_id' (3 : ℝ)).const_mul 0.001
  · rw [setIntegral_const, v, one_smul]

/-! ## Uvod in razlaga -/

/-- Posoda 16 kg na štirih palicah (premer 5 mm, dolžina 800 mm, E = 200 GPa) in rešetka 450 mm, segreta za 200 K: sila in podaljšek ene palice, podaljšek rešetke in razmerje.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#obesalo-in-resetka
besedilo: »Vsaka palica obešala nosi približno $39\,\mathrm{N}$ in se podaljša za komaj $0{,}008\,\mathrm{mm}$. Rešetka v pečici se podaljša za cel milimeter, več kot stokrat bolj.« -/
theorem obesalo_in_resetka {F σ ε dL F' A' σ' ε' dT : ℝ} (hF : 4 * F = 16 * 9.81) (h : Palica F (presek 5) 800 200000 0 0 σ ε dL)
    (h' : Palica F' A' 450 200000 (12 / 10 ^ 6) (220 - 20) σ' ε' dT) (h0 : F' = 0) (hA : 0 < A') :
    |F - 39| < 0.5 ∧ |dL - 0.008| < 0.0005 ∧ |dT - 1| < 0.1 ∧ 100 * dL < dT := by
  have := pi_pos
  obtain rfl : F = 39.24 := by linarith
  obtain ⟨-, -, rfl⟩ := (meh ⟨(presek_poz (by norm_num)).ne', by norm_num⟩).1 h
  obtain ⟨-, -, rfl⟩ := (pal ⟨hA.ne', by norm_num⟩).1 h'
  have k : |39.24 * 800 / (200000 * presek 5) - 0.008| < 0.0005 := dpi (k := 39.24 * 800 * 4 / (200000 * 25)) (by unfold presek; field_simp; norm_num) (by norm_num)
  subst h0
  refine ⟨by norm_num [abs_lt], k, by norm_num [abs_lt], ?_⟩
  have := (abs_lt.1 k).2
  norm_num at this ⊢; linarith

example := obesalo_in_resetka (F := 39.24) (by norm_num) (mzg ⟨(presek_poz (by norm_num)).ne', by norm_num⟩) (zg (A := 1) (by norm_num)) rfl (by norm_num)

/-- Preizkus s palicami a–e: F, A, L, E in izmerjeni ΔL. -/
noncomputable def palice : Fin 5 → ℝ × ℝ × ℝ × ℝ × ℝ :=
  ![(1000, 10, 1000, 200000, 0.50), (2000, 10, 1000, 200000, 1.00), (1000, 10, 2000, 200000, 1.00), (1000, 20, 1000, 200000, 0.25), (1000, 10, 1000, 70000, 1.43)]

/-- Splošno za palici z enakimi ostalimi podatki in za tabelo a–e, katere vrednosti se na zapisana mesta ujemajo z obrazcem; razmerje modulov 200/70 je med 2,5 in 3.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#primerjava-palic
besedilo: »Dvakratna sila da dvakratni podaljšek. Dvakratna dolžina tudi. Dvakratni presek ga razpolovi. Aluminij se pri enaki sili podaljša skoraj trikrat bolj, ker je mehkejši: njegov modul elastičnosti je $E \approx 70\,\mathrm{GPa}$, jeklo ima $E \approx 200\,\mathrm{GPa}$.« -/
theorem primerjava_palic : (∀ F A L E : ℝ, 0 < A → 0 < E → 2 * F * L / (E * A) = 2 * (F * L / (E * A)) ∧ F * (2 * L) / (E * A) = 2 * (F * L / (E * A)) ∧
      F * L / (E * (2 * A)) = F * L / (E * A) / 2 ∧ F * L / (70000 * A) = 200 / 70 * (F * L / (200000 * A))) ∧ (2.5 < (200 : ℝ) / 70 ∧ (200 : ℝ) / 70 < 3) ∧
    ∀ i, |(palice i).1 * (palice i).2.2.1 / ((palice i).2.2.2.1 * (palice i).2.1) - (palice i).2.2.2.2| < 0.005 := by
  refine ⟨fun F A L E hA hE => ⟨by ring, by ring, by field_simp, by field_simp; ring⟩, by norm_num, fun i => ?_⟩
  fin_cases i <;> simp [palice] <;> norm_num [abs_lt]

example := primerjava_palic.1 1000 10 1000 200000 (by norm_num) (by norm_num)

/-- Palica a (ΔL = 0,50 mm) in trikrat daljša z dvojnim presekom pri isti sili.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#trikrat-daljsa
besedilo: »$0{,}75\,\mathrm{mm}$. Dolžina ga potroji, presek razpolovi: $0{,}50\,\mathrm{mm} \cdot 3 / 2 = 0{,}75\,\mathrm{mm}$.« -/
theorem trikrat_daljsa {F A L E α σ ε σ' ε' dL' : ℝ} (hA : 0 < A) (hE : 0 < E) (h : Palica F A L E α 0 σ ε 0.50) (h' : Palica F (2 * A) (3 * L) E α 0 σ' ε' dL') :
    dL' = 0.50 * 3 / 2 ∧ dL' = 0.75 := by
  obtain ⟨-, -, e⟩ := (meh ⟨hA.ne', hE.ne'⟩).1 h
  obtain ⟨-, -, rfl⟩ := (meh ⟨by positivity, hE.ne'⟩).1 h'
  have : F * (3 * L) / (E * (2 * A)) = F * L / (E * A) * (3 / 2) := by field_simp
  rw [this, ← e]; norm_num

example := trikrat_daljsa (F := 1000) (A := 10) (L := 1000) (E := 200000) (α := 0) (σ := 100) (ε := 1 / 2000) (by norm_num) (by norm_num) (by constructor <;> norm_num) (mzg (by norm_num))

/-- Podaljšek palice (brez segrevanja) in sorazmernosti: s silo in dolžino premo, z modulom in presekom obratno.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#podaljsek
besedilo: »$$\Delta L = \frac{F L}{E A}$$« -/
theorem podaljsek {F A L E α σ ε dL : ℝ} (hA : 0 < A) (hE : 0 < E) (h : Palica F A L E α 0 σ ε dL) : dL = F * L / (E * A) ∧
    ∀ k : ℝ, 0 < k → k * F * L / (E * A) = k * dL ∧ F * (k * L) / (E * A) = k * dL ∧ F * L / (k * E * A) = dL / k ∧ F * L / (E * (k * A)) = dL / k := by
  obtain ⟨-, -, rfl⟩ := (meh ⟨hA.ne', hE.ne'⟩).1 h
  exact ⟨rfl, fun k hk => ⟨by ring, by ring, by field_simp, by field_simp⟩⟩

example := (podaljsek (F := 1000) (A := 10) (L := 1000) (E := 200000) (α := 0) (by norm_num) (by norm_num) (mzg (by norm_num))).2 3 (by norm_num)

/-- Izpeljava z vstavljanjem: ΔL = εL, ε = σ/E, σ = F/A.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#izpeljava
besedilo: »Ni nova fizika: v $\Delta L = \varepsilon L$ vstavi $\varepsilon = \sigma / E$ (Hookov zakon), nato še $\sigma = F / A$.« -/
theorem izpeljava {F A L E σ ε dL : ℝ} (hA : A ≠ 0) (hE : E ≠ 0) (h1 : dL = ε * L) (h2 : ε = σ / E) (h3 : σ = F / A) : dL = F / A / E * L ∧ dL = F * L / (E * A) := by
  subst h3 h2 h1; exact ⟨rfl, by field_simp⟩

example := izpeljava (F := 1000) (A := 10) (L := 1000) (E := 200000) (by norm_num) (by norm_num) rfl rfl rfl

/-- Trditev za poljuben merljiv prerez P s ploščino |P|: iz Bernoullijeve hipoteze sledi σ(q) = N/|P| v vsaki točki prereza.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#enakomerna-napetost
besedilo: »**Trditev.** Če ob teh predpostavkah prerezi ostanejo ravni, pravokotni na os in med seboj vzporedni (Bernoullijeva hipoteza za osno obremenitev), potem je normalna napetost po prerezu enakomerna, $\sigma = N/A$.« -/
theorem enakomerna_napetost {P : Set (ℝ × ℝ)} {u : ℝ → ℝ × ℝ → ℝ} {x₀ E N : ℝ} {ε σ : ℝ × ℝ → ℝ} (hP : MeasurableSet P) (h0 : volume.real P ≠ 0) (h : Prerez P u x₀ E N ε σ) :
    ∀ q ∈ P, σ q = N / volume.real P := fun q hq => ((prerez hP h0 h).2 q hq).2

example := enakomerna_napetost prerez_zg.1 prerez_zg.2.1 prerez_zg.2.2 (0, 0) (by simp)

/-- Koraki dokaza: vsa vlakna imajo enako deformacijo in po Hookovem zakonu enako napetost, integral po prerezu je σ krat ploščina.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#dokaz-enakomernosti
besedilo: »vsa vlakna med njima enako deformacijo $\varepsilon$. Po Hookovem zakonu je povsod enaka tudi $\sigma = E\varepsilon$. Ravnovesje dela palice da $N = \int_A \sigma\,\mathrm{d}A = \sigma A$.« -/
theorem dokaz_enakomernosti {P : Set (ℝ × ℝ)} {u : ℝ → ℝ × ℝ → ℝ} {x₀ E N : ℝ} {ε σ : ℝ × ℝ → ℝ} (hP : MeasurableSet P) (h0 : volume.real P ≠ 0) (h : Prerez P u x₀ E N ε σ) :
    ∀ q ∈ P, (∀ r ∈ P, ε q = ε r ∧ σ q = σ r) ∧ σ q = E * ε q ∧ N = ∫ r in P, σ r ∧ N = σ q * volume.real P := fun q hq =>
  ⟨fun r hr => (prerez hP h0 h).1 q hq r hr, h.hooke q hq, h.ravnovesje, ((prerez hP h0 h).2 q hq).1⟩

example := dokaz_enakomernosti prerez_zg.1 prerez_zg.2.1 prerez_zg.2.2 (0, 0) (by simp)

/-- Vsota podaljškov prizmatičnih odsekov in integral pri zveznem spreminjanju (N in A zvezni, A ≠ 0).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#po-odsekih
besedilo: »Če se $N$, $E$ ali $A$ spreminjajo po odsekih, podaljške odsekov seštejemo, $\Delta L = \sum_i \frac{N_i L_i}{E_i A_i}$, pri zveznem spreminjanju pa $\Delta L = \int_0^L \frac{N(x)}{E A(x)}\,\mathrm{d}x$.« -/
theorem po_odsekih : (∀ (n : ℕ) (N A L E α σ ε dL : Fin n → ℝ), (∀ i, A i ≠ 0 ∧ E i ≠ 0) → (∀ i, Palica (N i) (A i) (L i) (E i) (α i) 0 (σ i) (ε i) (dL i)) →
      ∑ i, dL i = ∑ i, N i * L i / (E i * A i)) ∧
    ∀ (N A u σ ε : ℝ → ℝ) (E L : ℝ), Osna N A u σ ε E L → 0 ≤ L → E ≠ 0 → (∀ x ∈ Icc 0 L, A x ≠ 0) → Continuous N → ContinuousOn A (Icc 0 L) →
      u L - u 0 = ∫ x in (0 : ℝ)..L, N x / (E * A x) := by
  refine ⟨fun n N A L E α σ ε dL h0 h => Finset.sum_congr rfl fun i _ => ((meh (h0 i)).1 (h i)).2.2, fun N A u σ ε E L h hL hE hA hN hc => osna h hL hE hA ?_⟩
  refine ContinuousOn.intervalIntegrable ?_
  rw [uIcc_of_le hL]
  exact hN.continuousOn.div (continuousOn_const.mul hc) fun x hx => mul_ne_zero hE (hA x hx)

example := po_odsekih.1 1 (fun _ => 1000) (fun _ => 10) (fun _ => 1000) (fun _ => 200000) (fun _ => 0) _ _ _ (fun _ => by norm_num) (fun _ => mzg (by norm_num))
example := po_odsekih.2 _ _ _ _ _ _ 1000 (osna_zgled 100 1 200000 1000 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (fun _ _ => by norm_num) continuous_const continuousOn_const

/-- F = kΔL s k = EA/L; daljša palica ima manjšo konstanto; predznaka sile in podaljška sta enaka.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#palica-kot-vzmet
besedilo: »Palica se obnaša kot vzmet s konstanto $k = EA/L$: daljša palica je mehkejša vzmet. Pri nategu je $F > 0$ in $\Delta L > 0$, pri tlaku sta obe negativni.« -/
theorem palica_kot_vzmet {F A L E α σ ε dL k : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (hk : k = E * A / L) (h : Palica F A L E α 0 σ ε dL) :
    F = k * dL ∧ (∀ L', L < L' → E * A / L' < k) ∧ (0 < F ↔ 0 < dL) ∧ (F < 0 ↔ dL < 0) := by
  obtain ⟨-, -, e⟩ := (meh ⟨hA.ne', hE.ne'⟩).1 h
  have k0 : 0 < k := by rw [hk]; positivity
  have f : F = k * dL := by rw [e, hk]; field_simp
  refine ⟨f, fun L' h => by rw [hk]; exact div_lt_div_of_pos_left (by positivity) hL h, ?_, ?_⟩
  · rw [f]; exact mul_pos_iff_of_pos_left k0
  · rw [f]; constructor <;> intro h <;> nlinarith

example := (palica_kot_vzmet (F := 1000) (A := 10) (L := 1000) (E := 200000) (α := 0) (by norm_num) (by norm_num) (by norm_num) rfl (mzg (by norm_num))).2.1 2000 (by norm_num)

/-- Pri nategu (ε > 0) in ν > 0 je prečna deformacija negativna: palica širine b se zoži na b(1 − νε) < b.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#precna-zozitev
besedilo: »Natezana palica se hkrati prečno zoži: prečna deformacija je $\varepsilon_\mathrm{q} = -\nu\,\varepsilon$, kjer je $\nu$ Poissonovo število« -/
theorem precna_zozitev {ν ε εq b b' : ℝ} (hν : 0 < ν) (hε : 0 < ε) (hb : 0 < b) (h1 : εq = -ν * ε) (h2 : b' = b * (1 + εq)) : εq < 0 ∧ b' < b ∧ (b - b') / b = ν * ε := by
  have : εq < 0 := by rw [h1]; nlinarith
  exact ⟨this, by rw [h2]; nlinarith, by rw [h2, h1]; field_simp; ring⟩

example := precna_zozitev (ν := 0.3) (ε := 0.001) (b := 10) (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-- Pogoj je enakovreden S|N| ≤ R_e A; pri S > 1 je napetost strogo pod mejo tečenja.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#trdnostni-pogoj
besedilo: »Palica je pravilno dimenzionirana, če je $|\sigma| = |N|/A \le \sigma_\mathrm{dop} = R_\mathrm{e}/S$, kjer je $R_\mathrm{e}$ meja tečenja in $S > 1$ varnostni faktor.« -/
theorem trdnostni_pogoj {N A L E α σ ε dL Re S : ℝ} (hA : 0 < A) (hE : E ≠ 0) (hR : 0 < Re) (hS : 1 < S) (h : Palica N A L E α 0 σ ε dL) :
    |σ| = |N| / A ∧ (|N| / A ≤ Re / S ↔ S * |N| ≤ Re * A) ∧ (|N| / A ≤ Re / S → |σ| < Re) := by
  have s0 : 0 < S := by linarith
  have e : |σ| = |N| / A := by rw [((meh ⟨hA.ne', hE⟩).1 h).1, abs_div, abs_of_pos hA]
  exact ⟨e, by rw [div_le_div_iff₀ hA s0, mul_comm], fun k => by rw [e]; exact lt_of_le_of_lt k (div_lt_self hR hS)⟩

example := (trdnostni_pogoj (N := -1000) (A := 10) (L := 1) (E := 1) (α := 0) (Re := 235) (S := 1.5) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (mzg (by norm_num))).2.2
  (by norm_num [abs_of_neg])

/-- Enote, izražene v osnovnih enotah SI.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#enote
besedilo: »$1\,\mathrm{MPa} = 1\,\mathrm{N/mm^2}$ in $200\,\mathrm{GPa} = 200\,000\,\mathrm{MPa}$.« -/
theorem enote : MPa = 1 / mm ^ 2 ∧ 200 * GPa = 200000 * MPa := by norm_num [MPa, GPa, mm]

/-- Prosta palica (sila nič), segreta za ΔT.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#toplotni-raztezek
besedilo: »$$\Delta L_T = \alpha\, \Delta T\, L$$« -/
theorem toplotni_raztezek {F A L E α ΔT σ ε dL : ℝ} (hA : 0 < A) (hE : 0 < E) (h : Palica F A L E α ΔT σ ε dL) (hF : F = 0) : dL = α * ΔT * L ∧ σ = 0 := by
  subst hF
  obtain ⟨rfl, -, rfl⟩ := (pal ⟨hA.ne', hE.ne'⟩).1 h
  exact ⟨by ring, by ring⟩

example := toplotni_raztezek (A := 10) (L := 1000) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 50) (by norm_num) (by norm_num) (zg (by norm_num)) rfl

/-- Prosti palici iz iste snovi z različnima presekoma, enako segreti: enak podaljšek, deformacija αΔT.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#presek-ne-vpliva
besedilo: »Presek pri tem ne igra vloge. Toplotna deformacija je $\varepsilon_T = \alpha\,\Delta T$.« -/
theorem presek_ne_vpliva {A A' L E α ΔT σ ε dL σ' ε' dL' : ℝ} (hA : 0 < A) (hA' : 0 < A') (hE : 0 < E) (h : Palica 0 A L E α ΔT σ ε dL) (h' : Palica 0 A' L E α ΔT σ' ε' dL') :
    dL = dL' ∧ ε = α * ΔT ∧ ε' = α * ΔT := by
  obtain ⟨-, rfl, rfl⟩ := (pal ⟨hA.ne', hE.ne'⟩).1 h
  obtain ⟨-, rfl, rfl⟩ := (pal ⟨hA'.ne', hE.ne'⟩).1 h'
  exact ⟨by ring, by ring, by ring⟩

example := presek_ne_vpliva (A := 10) (A' := 20) (L := 1000) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 50) (by norm_num) (by norm_num) (by norm_num) (zg (by norm_num)) (zg (by norm_num))

/-- Tlačna sila velikosti F (v modelu −F) vrne segreto palico na prvotno dolžino natanko tedaj, ko je njen skrček enak prostemu raztezku.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#vrnjena-stena
besedilo: »s tlačno silo $F$, za katero velja $\dfrac{F L}{E A} = \alpha\,\Delta T\, L$.« -/
theorem vrnjena_stena {F A L E α ΔT σ ε dL : ℝ} (hA : 0 < A) (hE : 0 < E) (h : Palica (-F) A L E α ΔT σ ε dL) : dL = 0 ↔ F * L / (E * A) = α * ΔT * L := by
  obtain ⟨-, -, rfl⟩ := (pal ⟨hA.ne', hE.ne'⟩).1 h
  rw [neg_mul, neg_div]; constructor <;> intro h <;> linarith

example := vrnjena_stena (F := 10) (A := 10) (L := 1000) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 50) (by norm_num) (by norm_num) (zg (by norm_num))

/-- Pogoj iz prejšnjega koraka je enakovreden F/A = EαΔT; napetost tlačne sile velikosti F je −F/A.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#deljenje-z-dolzino
besedilo: »Enačbo delimo z $L$ in pomnožimo z $E$, pa dobimo $F/A = E\,\alpha\,\Delta T$. Ker sila tlači, napetost dobi minus:« -/
theorem deljenje_z_dolzino {F A L E α ΔT σ ε dL : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (h : Palica (-F) A L E α ΔT σ ε dL) :
    (F * L / (E * A) = α * ΔT * L ↔ F / A = E * α * ΔT) ∧ (F / A = E * α * ΔT → σ = -(E * α * ΔT)) := by
  refine ⟨?_, fun k => by rw [((pal ⟨hA.ne', hE.ne'⟩).1 h).1, neg_div, k]⟩
  have : F * L / (E * A) = F / A / E * L := by field_simp
  rw [this, mul_left_inj' hL.ne', div_eq_iff hE.ne']
  constructor <;> intro h <;> linarith

example := (deljenje_z_dolzino (F := 1200) (A := 10) (L := 1000) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 50) (by norm_num) (by norm_num) (by norm_num) (zg (by norm_num))).2 (by norm_num)

/-- Vpeta palica: toga stena predpiše podaljšek nič. Napetost je enolično določena, prav tako sila stene.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#toplotna-napetost
besedilo: »$$\sigma_T = -E\,\alpha\,\Delta T$$« -/
theorem toplotna_napetost {F A L E α ΔT σ ε : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (h : Palica F A L E α ΔT σ ε 0) : σ = -E * α * ΔT ∧ F = -E * α * ΔT * A :=
  have k := (vpeta ⟨hA.ne', hE.ne'⟩ hL.ne').1 h
  ⟨k.1, k.2.2⟩

example := toplotna_napetost (A := 10) (L := 1000) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 50) (by norm_num) (by norm_num) (by norm_num) (vzg (by norm_num))

/-- Pri α > 0: segreta vpeta palica je tlačena (σ < 0), ohlajena natezno napeta (σ > 0).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#minus-pomeni-tlak
besedilo: »Minus pomeni tlak. Ohlajena vpeta palica ($\Delta T < 0$) je napeta natezno.« -/
theorem minus_pomeni_tlak {F A L E α ΔT σ ε : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (hα : 0 < α) (h : Palica F A L E α ΔT σ ε 0) : (0 < ΔT ↔ σ < 0) ∧ (ΔT < 0 ↔ 0 < σ) := by
  rw [(toplotna_napetost hA hE hL h).1]
  have : 0 < E * α := by positivity
  constructor <;> constructor <;> intro h <;> nlinarith

example := minus_pomeni_tlak (A := 10) (L := 1000) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 50) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (vzg (by norm_num))

/-- Reakciji sten R₁, R₂ na palico (ravnovesje R₁ − R₂ = 0): enačba dopušča vsako skupno velikost R; pri vpeti segreti palici jo določi šele pogoj podaljšek = 0.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#skladnost-vpete
besedilo: »Vpeta palica je statično nedoločena: ravnovesje pove le, da sta reakciji sten enako veliki, ne pa, kolikšni.« -/
theorem skladnost_vpete {A L E α ΔT : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) : (∀ R₁ R₂ : ℝ, R₁ - R₂ = 0 ↔ R₁ = R₂) ∧ (∀ R : ℝ, ∃ R₁ R₂ : ℝ, R₁ - R₂ = 0 ∧ R₁ = R) ∧
    ∃! R : ℝ, ∃ σ ε, Palica (-R) A L E α ΔT σ ε 0 := by
  refine ⟨fun _ _ => sub_eq_zero, fun R => ⟨R, R, sub_self R, rfl⟩, E * α * ΔT * A, ⟨_, _, by convert vzg (A := A) (L := L) (E := E) (α := α) (ΔT := ΔT) ⟨hA.ne', hE.ne', hL.ne'⟩ using 1; ring⟩, ?_⟩
  rintro R ⟨σ, ε, h⟩
  have := (toplotna_napetost hA hE hL h).2
  linarith

example := skladnost_vpete (A := 10) (L := 1000) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 50) (by norm_num) (by norm_num) (by norm_num)

/-- Desetkrat daljša palica iz iste snovi: prosti raztezek je desetkraten, napetost vpete pa enaka; preprečena deformacija je v obeh αΔT.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#daljsa-vpeta
besedilo: »Napetost je enaka. Daljša palica bi se prosto res podaljšala desetkrat bolj, a jo je treba stisniti za desetkrat daljši kos na desetkrat daljši dolžini. Deformacija, ki jo stena prepreči, je v obeh $\alpha\,\Delta T$.« -/
theorem daljsa_vpeta {F F' A L E α ΔT σ ε σ' ε' : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (h : Palica F A L E α ΔT σ ε 0) (h' : Palica F' A (10 * L) E α ΔT σ' ε' 0) :
    σ' = σ ∧ α * ΔT * (10 * L) = 10 * (α * ΔT * L) ∧ -σ / E = α * ΔT ∧ -σ' / E = α * ΔT := by
  rw [(toplotna_napetost hA hE hL h).1, (toplotna_napetost hA hE (by positivity) h').1]
  exact ⟨rfl, by ring, by field_simp, by field_simp⟩

example := daljsa_vpeta (A := 10) (L := 500) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 30) (by norm_num) (by norm_num) (by norm_num) (vzg (by norm_num)) (vzg (by norm_num))

/-- Palica z režo δ: dokler prosti raztezek ne preseže reže, napetosti ni; nato stena prepreči le presežek.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#reza-med-steno
besedilo: »Če je med palico in steno reža $\delta$, se palica najprej prosto podaljša. Napetost začne rasti šele, ko se reža zapre. Stena tedaj prepreči samo preostanek $\alpha\,\Delta T\,L - \delta$, zato je za $\alpha\,\Delta T\,L > \delta$ napetost $\sigma = -E\,\dfrac{\alpha\,\Delta T\,L - \delta}{L}$.« -/
theorem reza_med_steno {F A L E α ΔT σ ε dL δ : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (h : Reza F A L E α ΔT σ ε dL δ) :
    (α * ΔT * L ≤ δ → σ = 0 ∧ dL = α * ΔT * L) ∧ (α * ΔT * L > δ → σ = -E * ((α * ΔT * L - δ) / L) ∧ σ < 0) := by
  refine ⟨(reza hA hE hL h).1, fun k => ?_⟩
  have e := ((reza hA hE hL h).2 (le_of_lt k)).1
  have : 0 < (α * ΔT * L - δ) / L := div_pos (by linarith) hL
  exact ⟨e, by rw [e]; nlinarith⟩

example := (reza_med_steno (A := 10) (L := 450) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 200) (δ := 0.6) (by norm_num) (by norm_num) (by norm_num) (rzg (by norm_num) (by norm_num))).2 (by norm_num)

/-! ## Primer 1: polica (F = 400 N, L = 1500 mm, A = 20 mm², E = 200 000 MPa) -/

/-- Model palice brez segrevanja je enakovreden zaporedju obrazcev, skupaj pa da ΔL = FL/(EA).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#obrazci-palice
besedilo: »$\sigma = \dfrac{F}{A}$, $\varepsilon = \dfrac{\sigma}{E}$, $\Delta L = \varepsilon L$ (skupaj $\Delta L = \dfrac{FL}{EA}$)« -/
theorem obrazci_palice {F A L E α σ ε dL : ℝ} (hA : 0 < A) (hE : 0 < E) :
    (Palica F A L E α 0 σ ε dL ↔ σ = F / A ∧ ε = σ / E ∧ dL = ε * L) ∧ (Palica F A L E α 0 σ ε dL → dL = F * L / (E * A)) := by
  refine ⟨?_, fun h => ((meh ⟨hA.ne', hE.ne'⟩).1 h).2.2⟩
  constructor
  · rintro ⟨a, b, c⟩; exact ⟨by rw [← a]; field_simp, by rw [c]; ring, b⟩
  · rintro ⟨a, b, c⟩; exact ⟨by rw [a]; field_simp, c, by rw [b]; ring⟩

example := (obrazci_palice (F := 400) (A := 20) (L := 1500) (E := 200000) (α := 0) (by norm_num) (by norm_num)).2 (mzg (by norm_num))

/-- Napetost v palici.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#polica-napetost
besedilo: »$\sigma = \dfrac{400\,\mathrm{N}}{20\,\mathrm{mm^2}} = 20\,\mathrm{MPa}$. To je daleč pod mejo jekla.« -/
theorem polica_napetost {σ ε dL : ℝ} (h : Palica 400 20 1500 200000 0 0 σ ε dL) : σ = 400 / 20 ∧ σ = 20 ∧ σ < 235 / 10 := by
  obtain ⟨rfl, -, -⟩ := (meh (by norm_num)).1 h; norm_num

example := polica_napetost (mzg (by norm_num))

/-- Deformacija palice.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#polica-deformacija
besedilo: »Deformacija: $\varepsilon = \dfrac{20\,\mathrm{MPa}}{200\,000\,\mathrm{MPa}} = 0{,}0001$.« -/
theorem polica_deformacija {σ ε dL : ℝ} (h : Palica 400 20 1500 200000 0 0 σ ε dL) : ε = 20 / 200000 ∧ ε = 0.0001 := by
  obtain ⟨-, rfl, -⟩ := (meh (by norm_num)).1 h; norm_num

example := polica_deformacija (mzg (by norm_num))

/-- Podaljšek palice.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#polica-podaljsek
besedilo: »Podaljšek: $\Delta L = 0{,}0001 \cdot 1500\,\mathrm{mm} = 0{,}15\,\mathrm{mm}$.« -/
theorem polica_podaljsek {σ ε dL : ℝ} (h : Palica 400 20 1500 200000 0 0 σ ε dL) : dL = 0.0001 * 1500 ∧ dL = 0.15 := by
  obtain ⟨-, -, rfl⟩ := (meh (by norm_num)).1 h; norm_num

example := polica_podaljsek (mzg (by norm_num))

/-! ## Primer 2: aluminijasta letev (L = 800 mm, α = 23 · 10⁻⁶, E = 70 000 MPa, 20 → 60 °C) -/

/-- Isti palici pustimo prosta konca (sila 0) ali pa jo vpnemo (podaljšek 0).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#obrazca-raztezek-napetost
besedilo: »$\Delta L_T = \alpha\,\Delta T\,L$, $\quad \sigma_T = -E\,\alpha\,\Delta T$« -/
theorem obrazca_raztezek_napetost {A L E α ΔT σ ε dL F σT ε' : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (h : Palica 0 A L E α ΔT σ ε dL) (h' : Palica F A L E α ΔT σT ε' 0) :
    dL = α * ΔT * L ∧ σT = -E * α * ΔT ∧ σT = -E * (dL / L) := by
  rw [(toplotni_raztezek hA hE h rfl).1, (toplotna_napetost hA hE hL h').1]
  exact ⟨rfl, rfl, by field_simp⟩

example := obrazca_raztezek_napetost (A := 10) (L := 800) (E := 70000) (α := 23 / 10 ^ 6) (ΔT := 40) (by norm_num) (by norm_num) (by norm_num) (zg (by norm_num)) (vzg (by norm_num))

/-- Prosta letev, segreta z 20 na 60 °C.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#letev-raztezek
besedilo: »Prosti podaljšek: $\Delta L_T = 23 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 40\,\mathrm{K} \cdot 800\,\mathrm{mm} \approx 0{,}74\,\mathrm{mm}$.« -/
theorem letev_raztezek {A σ ε dL : ℝ} (hA : 0 < A) (h : Palica 0 A 800 70000 (23 / 10 ^ 6) (60 - 20) σ ε dL) : dL = 23 / 10 ^ 6 * 40 * 800 ∧ |dL - 0.74| < 0.005 := by
  rw [(toplotni_raztezek hA (by norm_num) h rfl).1]; norm_num [abs_lt]

example := letev_raztezek (A := 10) (by norm_num) (zg (by norm_num))

/-- Vpeta letev: skupna deformacija je nič, zato je mehanska nasprotna toplotni αΔT = 0,00092.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#letev-preprecena
besedilo: »Pri vpetju stena prepreči celotno toplotno deformacijo $\varepsilon_T = \alpha\,\Delta T = 0{,}00092$.« -/
theorem letev_preprecena {F A σ ε : ℝ} (hA : 0 < A) (h : Palica F A 800 70000 (23 / 10 ^ 6) (60 - 20) σ ε 0) : ε = 0 ∧ σ / 70000 = -0.00092 ∧ (23 / 10 ^ 6 * (60 - 20) : ℝ) = 0.00092 := by
  obtain ⟨rfl, rfl, -⟩ := (vpeta ⟨hA.ne', by norm_num⟩ (by norm_num)).1 h; norm_num

example := letev_preprecena (A := 10) (by norm_num) (vzg (by norm_num))

/-- Napetost vpete letve.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#letev-napetost
besedilo: »Napetost: $\sigma_T = -70\,000\,\mathrm{MPa} \cdot 0{,}00092 \approx -64{,}4\,\mathrm{MPa}$.« -/
theorem letev_napetost {F A σ ε : ℝ} (hA : 0 < A) (h : Palica F A 800 70000 (23 / 10 ^ 6) (60 - 20) σ ε 0) : σ = -70000 * 0.00092 ∧ σ = -64.4 := by
  rw [(toplotna_napetost hA (by norm_num) (by norm_num) h).1]; norm_num

example := letev_napetost (A := 10) (by norm_num) (vzg (by norm_num))

/-- Prosta in vpeta letev.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#letev-odgovor
besedilo: »Odgovor: prosta letev se podaljša za približno $0{,}74\,\mathrm{mm}$. Vpeta bi bila stisnjena z napetostjo okoli $64\,\mathrm{MPa}$« -/
theorem letev_odgovor {A σ ε dL F σT ε' : ℝ} (hA : 0 < A) (h : Palica 0 A 800 70000 (23 / 10 ^ 6) (60 - 20) σ ε dL) (h' : Palica F A 800 70000 (23 / 10 ^ 6) (60 - 20) σT ε' 0) :
    |dL - 0.74| < 0.005 ∧ σT < 0 ∧ |(|σT|) - 64| < 0.5 := by
  refine ⟨(letev_raztezek hA h).2, ?_⟩
  rw [(letev_napetost hA h').2]; norm_num [abs_lt, abs_of_neg]

example := letev_odgovor (A := 10) (by norm_num) (zg (by norm_num)) (vzg (by norm_num))

/-! ## Primer 3: rešetka z režo (L = 450 mm, δ = 0,6 mm, α = 12 · 10⁻⁶, E = 200 000 MPa) -/

/-- Prosta palica se stene dotakne pri αΔT_d L = δ; pri večjem segretju je napetost določena s presežkom.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#dotik-in-napetost
besedilo: »Dotik: $\alpha\,\Delta T_d\,L = \delta$. Napetost: $\sigma = -E\,\dfrac{\alpha\,\Delta T\,L - \delta}{L}$« -/
theorem dotik_in_napetost {F A L E α ΔT σ ε dL δ : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (hα : 0 < α) (h : Reza F A L E α ΔT σ ε dL δ) :
    (∀ Td, α * Td * L = δ → (dL = δ ↔ Td ≤ ΔT)) ∧ (δ ≤ α * ΔT * L → σ = -E * ((α * ΔT * L - δ) / L)) := by
  refine ⟨fun Td e => ?_, fun k => ((reza hA hE hL h).2 k).1⟩
  have c : 0 < α * L := by positivity
  constructor
  · intro k
    by_contra hc
    have := ((reza hA hE hL h).1 (by nlinarith)).2
    nlinarith
  · intro k; exact ((reza hA hE hL h).2 (by nlinarith)).2

example := (dotik_in_napetost (A := 10) (L := 450) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 200) (δ := 0.6) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (rzg (by norm_num) (by norm_num))).1
  (0.6 / (12 / 10 ^ 6 * 450)) (by norm_num)
example := (dotik_in_napetost (A := 10) (L := 450) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 200) (δ := 0.6) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (rzg (by norm_num) (by norm_num))).2
  (by norm_num)

/-- Prosti podaljšek je enak reži natanko pri ΔT_d ≈ 111 K.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#segretje-do-dotika
besedilo: »Reža se zapre, ko je prosti podaljšek enak $\delta$: $\Delta T_d = \dfrac{0{,}6\,\mathrm{mm}}{12 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 450\,\mathrm{mm}} \approx 111\,\mathrm{K}$.« -/
theorem segretje_do_dotika (Td : ℝ) : 12 / 10 ^ 6 * Td * 450 = 0.6 ↔ Td = 0.6 / (12 / 10 ^ 6 * 450) ∧ |Td - 111| < 0.5 := by
  constructor
  · intro h
    have : Td = 1000 / 9 := by linarith
    rw [this]; norm_num [abs_lt]
  · rintro ⟨rfl, -⟩; norm_num

/-- Rešetka se od 20 °C naprej dotika sten natanko od temperature T_d ≈ 131 °C.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#temperatura-dotika
besedilo: »Temperatura dotika: $T_d \approx 20\,^\circ\mathrm{C} + 111\,\mathrm{K} \approx 131\,^\circ\mathrm{C}$.« -/
theorem temperatura_dotika : ∃ Td : ℝ, |Td - (20 + 111)| < 0.5 ∧ |Td - 131| < 0.5 ∧ ∀ T F A σ ε dL : ℝ, 0 < A → Reza F A 450 200000 (12 / 10 ^ 6) (T - 20) σ ε dL 0.6 → (dL = 0.6 ↔ Td ≤ T) := by
  refine ⟨20 + 1000 / 9, by norm_num [abs_lt], by norm_num [abs_lt], fun T F A σ ε dL hA h => ?_⟩
  rw [(dotik_in_napetost hA (by norm_num) (by norm_num) (by norm_num) h).1 (1000 / 9) (by norm_num)]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem resetka_zg : Reza (-200000 * ((12 / 10 ^ 6 * (220 - 20) * 450 - 0.6) / 450) * 10) 10 450 200000 (12 / 10 ^ 6) (220 - 20) (-200000 * ((12 / 10 ^ 6 * (220 - 20) * 450 - 0.6) / 450))
    (0.6 / 450) 0.6 0.6 := rzg (by norm_num) (by norm_num)

example := temperatura_dotika.choose_spec.2.2 220 _ _ _ _ _ (by norm_num) resetka_zg

/-- Rešetka brez sten pri 220 °C.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#prosti-podaljsek-resetke
besedilo: »Pri $220\,^\circ\mathrm{C}$ je $\Delta T = 200\,\mathrm{K}$, prosti podaljšek bi bil $12 \cdot 10^{-6} \cdot 200 \cdot 450\,\mathrm{mm} = 1{,}08\,\mathrm{mm}$.« -/
theorem prosti_podaljsek_resetke {A σ ε dL ΔT : ℝ} (hA : 0 < A) (hT : ΔT = 220 - 20) (h : Palica 0 A 450 200000 (12 / 10 ^ 6) ΔT σ ε dL) :
    ΔT = 200 ∧ dL = 12 / 10 ^ 6 * 200 * 450 ∧ dL = 1.08 := by
  rw [(toplotni_raztezek hA (by norm_num) h rfl).1, hT]; norm_num

example := prosti_podaljsek_resetke (A := 10) (by norm_num) rfl (zg (by norm_num))

/-- Stena pusti podaljšek 0,6 mm; preprečeni del je razlika do prostega podaljška.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#preprecen-del
besedilo: »Steni preprečita le del nad režo: $1{,}08\,\mathrm{mm} - 0{,}6\,\mathrm{mm} = 0{,}48\,\mathrm{mm}$.« -/
theorem preprecen_del {F A σ ε dL : ℝ} (hA : 0 < A) (h : Reza F A 450 200000 (12 / 10 ^ 6) (220 - 20) σ ε dL 0.6) :
    dL = 0.6 ∧ 12 / 10 ^ 6 * (220 - 20) * 450 - dL = 1.08 - 0.6 ∧ (1.08 : ℝ) - 0.6 = 0.48 := by
  rw [((reza hA (by norm_num) (by norm_num) h).2 (by norm_num)).2]; norm_num

example := preprecen_del (by norm_num) resetka_zg

/-- Preprečena deformacija: razlika med αΔT in dejansko deformacijo rešetke.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#preprecena-deformacija
besedilo: »Preprečena deformacija: $\varepsilon = \dfrac{0{,}48\,\mathrm{mm}}{450\,\mathrm{mm}} \approx 0{,}00107$« -/
theorem preprecena_deformacija {F A σ ε dL : ℝ} (hA : 0 < A) (h : Reza F A 450 200000 (12 / 10 ^ 6) (220 - 20) σ ε dL 0.6) :
    12 / 10 ^ 6 * (220 - 20) - ε = 0.48 / 450 ∧ |(0.48 : ℝ) / 450 - 0.00107| < 0.000005 := by
  have e := ((reza hA (by norm_num) (by norm_num) h).2 (by norm_num)).2
  have := h.palica.raztezek
  exact ⟨by rw [e] at this; norm_num at this ⊢; linarith, by norm_num [abs_lt]⟩

example := preprecena_deformacija (by norm_num) resetka_zg

/-- Preprečen podaljšek x ustreza napetosti Ex/L; pri 100 MPa je x = 0,225 mm.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#dovoljen-preprecen
besedilo: »Obratno vprašanje: pri $|\sigma| = 100\,\mathrm{MPa}$ sme stena preprečiti le $\dfrac{100\,\mathrm{MPa}}{200\,000\,\mathrm{MPa}} \cdot 450\,\mathrm{mm} = 0{,}225\,\mathrm{mm}$.« -/
theorem dovoljen_preprecen (x : ℝ) : 200000 * (x / 450) = 100 ↔ x = 100 / 200000 * 450 ∧ x = 0.225 := by
  constructor
  · intro h
    have : x = 0.225 := by norm_num at h ⊢; linarith
    rw [this]; norm_num
  · rintro ⟨-, rfl⟩; norm_num

/-- Pri 220 °C je |σ| ≤ 100 MPa natanko pri δ ≥ 0,855 mm.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#najmanjsa-reza
besedilo: »Ostanek mora pobrati reža: $\delta_\mathrm{min} = 1{,}08\,\mathrm{mm} - 0{,}225\,\mathrm{mm} = 0{,}855\,\mathrm{mm}$.« -/
theorem najmanjsa_reza {F A σ ε dL δ : ℝ} (hA : 0 < A) (h : Reza F A 450 200000 (12 / 10 ^ 6) (220 - 20) σ ε dL δ) :
    (|σ| ≤ 100 ↔ 1.08 - 0.225 ≤ δ) ∧ (1.08 : ℝ) - 0.225 = 0.855 := by
  refine ⟨?_, by norm_num⟩
  have r := reza hA (by norm_num) (by norm_num) h
  rcases le_or_gt δ 1.08 with hδ | hδ
  swap
  · rw [(r.1 (by norm_num at hδ ⊢; linarith)).1]; norm_num at hδ ⊢; linarith
  rw [(r.2 (by norm_num at hδ ⊢; linarith)).1]
  rw [show -200000 * ((12 / 10 ^ 6 * (220 - 20) * 450 - δ) / 450) = -(200000 / 450 * (1.08 - δ)) by ring, abs_neg, abs_of_nonneg (mul_nonneg (by norm_num) (by linarith))]
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

example := najmanjsa_reza (by norm_num) resetka_zg

/-- Dotik, napetost pri 220 °C z režo 0,6 mm (blizu meje tečenja 235 MPa, razlika pod 10 %) in najmanjša reža za 100 MPa: pogoj velja natanko od 0,855 mm naprej, zaokroženo navzgor 0,86 mm.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#odgovor-resetka
besedilo: »rešetka se sten dotakne pri okoli $131\,^\circ\mathrm{C}$; pri $220\,^\circ\mathrm{C}$ bi bila stisnjena z okoli $213\,\mathrm{MPa}$, blizu meje tečenja navadnega jekla. Za največ $100\,\mathrm{MPa}$ bi potrebovali režo vsaj $0{,}86\,\mathrm{mm}$« -/
theorem odgovor_resetka {F A σ ε dL : ℝ} (hA : 0 < A) (h : Reza F A 450 200000 (12 / 10 ^ 6) (220 - 20) σ ε dL 0.6) :
    |(20 + 0.6 / (12 / 10 ^ 6 * 450) : ℝ) - 131| < 0.5 ∧ σ < 0 ∧ |(|σ|) - 213| < 0.5 ∧ 0.9 * 235 < |σ| ∧
      (∀ F' s e l δ : ℝ, Reza F' A 450 200000 (12 / 10 ^ 6) (220 - 20) s e l δ → (|s| ≤ 100 ↔ 0.855 ≤ δ)) ∧ |(0.855 : ℝ) - 0.86| ≤ 0.005 ∧ (0.855 : ℝ) ≤ 0.86 := by
  have n : ∀ F' s e l δ : ℝ, Reza F' A 450 200000 (12 / 10 ^ 6) (220 - 20) s e l δ → (|s| ≤ 100 ↔ 0.855 ≤ δ) := fun F' s e l δ k => by
    have m := najmanjsa_reza hA k; rw [← m.2]; exact m.1
  refine ⟨by norm_num [abs_lt], ?_, ?_, ?_, n, by norm_num [abs_le], by norm_num⟩ <;>
    rw [((reza hA (by norm_num) (by norm_num) h).2 (by norm_num)).1] <;> norm_num [abs_lt, abs_of_neg]

example := (odgovor_resetka (by norm_num) resetka_zg).2.2.2.2.1 _ _ _ _ 0.86 (rzg (A := 10) (by norm_num) (by norm_num))

/-! ## Primer 4: svetilka na žici (L = 2000 mm, d = 2 mm, ΔL = 0,5 mm) -/

/-- Sila iz podaljška okrogle palice.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#obrazca-za-silo
besedilo: »$F = \dfrac{E A\,\Delta L}{L}$, $\quad A = \dfrac{\pi d^2}{4}$« -/
theorem obrazca_za_silo {F d L E α σ ε dL : ℝ} (hd : 0 < d) (hE : 0 < E) (hL : 0 < L) (h : Palica F (presek d) L E α 0 σ ε dL) : F = E * (π * d ^ 2 / 4) * dL / L := by
  have p := presek_poz hd
  obtain ⟨-, -, rfl⟩ := (meh ⟨p.ne', hE.ne'⟩).1 h
  change F = E * presek d * _ / L
  field_simp

example := obrazca_za_silo (F := 157) (d := 2) (L := 2000) (E := 200000) (α := 0) (by norm_num) (by norm_num) (by norm_num) (mzg ⟨(presek_poz (by norm_num)).ne', by norm_num⟩)

/-- Obrat obrazca za podaljšek.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#obrat-na-silo
besedilo: »Neznanka je sila, zato $\Delta L = \dfrac{FL}{EA}$ obrnemo v $F = \dfrac{EA\,\Delta L}{L}$.« -/
theorem obrat_na_silo {F A L E dL : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) : dL = F * L / (E * A) ↔ F = E * A * dL / L := by
  constructor
  · rintro rfl; field_simp
  · rintro rfl; field_simp

example := obrat_na_silo (F := 157) (A := 3.14) (L := 2000) (E := 200000) (dL := 0.5) (by norm_num) (by norm_num) (by norm_num)

/-- Presek žice premera 2 mm.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#presek-zice
besedilo: »Presek: $A = \dfrac{\pi \cdot (2\,\mathrm{mm})^2}{4} \approx 3{,}14\,\mathrm{mm^2}$.« -/
theorem presek_zice : presek 2 = π * 2 ^ 2 / 4 ∧ |presek 2 - 3.14| < 0.005 := ⟨rfl, kpi (k := 1) (by unfold presek; ring) (by norm_num)⟩

/-- Sila z zaokroženim in natančnim presekom ter masa m iz F = mg.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#sila-svetilke
besedilo: »$F = \dfrac{200\,000\,\mathrm{MPa} \cdot 3{,}14\,\mathrm{mm^2} \cdot 0{,}5\,\mathrm{mm}}{2000\,\mathrm{mm}} \approx 157\,\mathrm{N}$, kar ustreza masi okoli $16\,\mathrm{kg}$ ($m = F/g$).« -/
theorem sila_svetilke {F σ ε m : ℝ} (h : Palica F (presek 2) 2000 200000 0 0 σ ε 0.5) (hm : F = m * 9.81) :
    |(200000 : ℝ) * 3.14 * 0.5 / 2000 - 157| < 0.5 ∧ |F - 157| < 0.5 ∧ |m - 16| < 0.5 := by
  have e : F = 50 * π := by rw [obrazca_za_silo (by norm_num) (by norm_num) (by norm_num) h]; ring
  have k : |F - 157| < 0.5 := kpi e (by norm_num)
  refine ⟨by norm_num [abs_lt], k, ?_⟩
  have := abs_lt.1 k
  rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example := sila_svetilke (F := 50 * π) (σ := 50) (ε := 0.00025) (m := 50 * π / 9.81) (by constructor <;> norm_num [presek]) (by field_simp)

/-! ## Pogoste napake in povzetek -/

/-- Napačna pot: L v metrih (številska vrednost L/1000), ΔL v milimetrih; dobljeni modul FL/(AΔL) je tisočkrat premajhen.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#metri-in-milimetri
besedilo: »Kdor vstavi $L$ v metrih, $\Delta L$ pa v milimetrih, dobi modul, ki je tisočkrat napačen.« -/
theorem metri_in_milimetri {F A L dL : ℝ} (_hA : 0 < A) (_hd : dL ≠ 0) : F * (L / 1000) / (A * dL) = F * L / (A * dL) / 1000 := by ring

example := metri_in_milimetri (F := 10000) (A := 50) (L := 2000) (dL := 2) (by norm_num) (by norm_num)

/-- Vpeti palici različnih dolžin imata enako napetost (dolžina se pokrajša), z enako režo δ > 0, ki se zapre, pa ima daljša večjo tlačno napetost.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#daljsa-in-napetost
besedilo: »Daljša se prosto podaljša bolj, a je tudi stisnjena na daljši dolžini. Dolžina se pokrajša: $\sigma_T = -E\alpha\,\Delta T$. Dolžina šteje le, ko je vmes reža.« -/
theorem daljsa_in_napetost {E α ΔT A L L' : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (hLL : L < L') (hT : 0 < α * ΔT) :
    α * ΔT * L < α * ΔT * L' ∧ (∀ F σ ε F' σ' ε', Palica F A L E α ΔT σ ε 0 → Palica F' A L' E α ΔT σ' ε' 0 → σ = -E * α * ΔT ∧ σ' = -E * α * ΔT) ∧
      ∀ δ F σ ε dL F' σ' ε' dL', 0 < δ → δ ≤ α * ΔT * L → Reza F A L E α ΔT σ ε dL δ → Reza F' A L' E α ΔT σ' ε' dL' δ → σ' < σ := by
  have hL' : 0 < L' := by linarith
  refine ⟨mul_lt_mul_of_pos_left hLL hT, fun F σ ε F' σ' ε' h h' => ⟨(toplotna_napetost hA hE hL h).1, (toplotna_napetost hA hE hL' h').1⟩, fun δ F σ ε dL F' σ' ε' dL' hδ hd h h' => ?_⟩
  rw [((reza hA hE hL h).2 hd).1, ((reza hA hE hL' h').2 (by nlinarith)).1]
  have a : (α * ΔT * L - δ) / L = α * ΔT - δ / L := by field_simp
  have b : (α * ΔT * L' - δ) / L' = α * ΔT - δ / L' := by field_simp
  have : δ / L' < δ / L := div_lt_div_of_pos_left hδ hL hLL
  rw [a, b]; nlinarith

example := (daljsa_in_napetost (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 200) (A := 10) (L := 450) (L' := 900) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2
  0.6 _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) (rzg (by norm_num) (by norm_num)) (rzg (by norm_num) (by norm_num))
example := (daljsa_in_napetost (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 200) (A := 10) (L := 450) (L' := 900) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1
  _ _ _ _ _ _ (vzg (by norm_num)) (vzg (by norm_num))

/-- Jeklo 200 GPa, aluminij 70 GPa: enaka napetost, podaljšek aluminija je 200/70 ≈ 2,9-krat večji.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#enaka-napetost-enak-podaljsek
besedilo: »Pri enaki sili in preseku imata jeklo in aluminij enako $\sigma$, a aluminij se podaljša skoraj trikrat bolj, ker ima manjši $E$.« -/
theorem enaka_napetost_enak_podaljsek {F A L α β σj εj dj σa εa da : ℝ} (hA : 0 < A) (hj : Palica F A L 200000 α 0 σj εj dj) (ha : Palica F A L 70000 β 0 σa εa da) :
    σj = σa ∧ da = 200 / 70 * dj ∧ |(200 : ℝ) / 70 - 3| < 0.15 := by
  obtain ⟨rfl, -, rfl⟩ := (meh ⟨hA.ne', by norm_num⟩).1 hj
  obtain ⟨rfl, -, rfl⟩ := (meh ⟨hA.ne', by norm_num⟩).1 ha
  exact ⟨rfl, by field_simp; ring, by norm_num [abs_lt]⟩

example := enaka_napetost_enak_podaljsek (F := 1000) (A := 10) (L := 1000) (α := 0) (β := 0) (by norm_num) (mzg (by norm_num)) (mzg (by norm_num))

/-- Napetost pri osni sili F: v vsaki točki preseka je enaka F deljeno s ploščino, zato je tudi v poljubnih dveh točkah enaka.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#napetost-po-preseku
besedilo: »Osna obremenitev: sila vzdolž osi, napetost $\sigma = F/A$ je po preseku enakomerna.« -/
theorem napetost_po_preseku {P : Set (ℝ × ℝ)} {u : ℝ → ℝ × ℝ → ℝ} {x₀ E F : ℝ} {ε σ : ℝ × ℝ → ℝ} (hP : MeasurableSet P) (h0 : volume.real P ≠ 0) (h : Prerez P u x₀ E F ε σ) :
    ∀ q ∈ P, σ q = F / volume.real P ∧ ∀ r ∈ P, σ r = σ q := fun q hq => ⟨((prerez hP h0 h).2 q hq).2, fun r hr => ((prerez hP h0 h).1 r hr q hq).2⟩

example := napetost_po_preseku prerez_zg.1 prerez_zg.2.1 prerez_zg.2.2 (0, 0) (by simp)

/-- Podaljšek in Hookov zakon vzmeti s k = EA/L; dve palici zapored (ista sila) se obnašata kot vzmeti, 1/k = 1/k₁ + 1/k₂.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#togost-in-vzmet
besedilo: »Podaljšek palice: $\Delta L = \dfrac{FL}{EA}$; $EA$ je osna togost, palica deluje kot vzmet s $k = EA/L$.« -/
theorem togost_in_vzmet {F A L E α σ ε dL A' L' E' α' σ' ε' dL' : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (hA' : 0 < A') (hE' : 0 < E') (h : Palica F A L E α 0 σ ε dL)
    (h' : Palica F A' L' E' α' 0 σ' ε' dL') : dL = F * L / (E * A) ∧ F = E * A / L * dL ∧ dL + dL' = F * (1 / (E * A / L) + 1 / (E' * A' / L')) := by
  obtain ⟨-, -, rfl⟩ := (meh ⟨hA.ne', hE.ne'⟩).1 h
  obtain ⟨-, -, rfl⟩ := (meh ⟨hA'.ne', hE'.ne'⟩).1 h'
  exact ⟨rfl, by field_simp, by rw [one_div_div, one_div_div]; ring⟩

example := togost_in_vzmet (F := 100) (A := 1) (L := 10) (E := 5) (α := 0) (A' := 1) (L' := 10) (E' := 5) (α' := 0) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (mzg (by norm_num)) (mzg (by norm_num))

/-- Podaljšek nenapete palice za vsak presek A.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#prosti-raztezek
besedilo: »Prosti toplotni raztezek: $\Delta L_T = \alpha\,\Delta T\,L$, ne glede na presek.« -/
theorem prosti_raztezek {L E α ΔT dL : ℝ} (hE : 0 < E) (h : ∃ A σ ε, 0 < A ∧ Palica 0 A L E α ΔT σ ε dL) : dL = α * ΔT * L ∧ ∀ A, 0 < A → ∃ σ ε, Palica 0 A L E α ΔT σ ε dL := by
  obtain ⟨A, σ, ε, hA, h⟩ := h
  have e := (toplotni_raztezek hA hE h rfl).1
  refine ⟨e, fun B hB => ⟨0, α * ΔT, by ring, e, by ring⟩⟩

example := (prosti_raztezek (L := 1000) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 50) (by norm_num) ⟨10, _, _, by norm_num, zg (by norm_num)⟩).2 5 (by norm_num)

/-- Napetost vpete palice za poljubna preseka in dolžini; z režo δ je mehanski skrček presežek αΔTL − δ.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#povzetek-vpeta
besedilo: »Vpeta palica pri segretju: $\sigma_T = -E\alpha\,\Delta T$ (tlak), neodvisno od dolžine in preseka. Z režo $\delta$ šteje le preostanek $\alpha\,\Delta T\,L - \delta$.« -/
theorem povzetek_vpeta {F A L F' A' L' E α ΔT σ ε σ' ε' : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (hA' : 0 < A') (hL' : 0 < L') (h : Palica F A L E α ΔT σ ε 0)
    (h' : Palica F' A' L' E α ΔT σ' ε' 0) : σ = -E * α * ΔT ∧ σ' = σ ∧ (0 < α * ΔT → σ < 0) ∧
      ∀ G s e d δ, δ ≤ α * ΔT * L → Reza G A L E α ΔT s e d δ → -(s / E * L) = α * ΔT * L - δ := by
  rw [(toplotna_napetost hA hE hL h).1, (toplotna_napetost hA' hE hL' h').1]
  refine ⟨rfl, rfl, fun k => by nlinarith, fun G s e d δ hd k => ?_⟩
  rw [((reza hA hE hL k).2 hd).1]; field_simp

example := (povzetek_vpeta (A := 10) (L := 450) (A' := 1) (L' := 9) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 200) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (vzg (by norm_num)) (vzg (by norm_num))).2.2.2 _ _ _ _ 0.6 (by norm_num) (rzg (by norm_num) (by norm_num))
example := (povzetek_vpeta (A := 10) (L := 450) (A' := 1) (L' := 9) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 200) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (vzg (by norm_num)) (vzg (by norm_num))).2.2.1 (by norm_num)

/-! ## Naloga 1: jeklena in aluminijasta palica zapored z režo -/

/-- Obe palici nosita isto osno silo F; skupaj se smeta podaljšati za 0,1 mm, stena le potiska in to šele ob dotiku. -/
structure Sklop (ΔT F σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ) : Prop where
  jeklo : Palica F 400 300 200000 (12 / 10 ^ 6) ΔT σ₁ ε₁ d₁
  aluminij : Palica F 800 200 70000 (23 / 10 ^ 6) ΔT σ₂ ε₂ d₂
  stena : d₁ + d₂ ≤ 0.1
  potisk : F ≤ 0
  dotik : F = 0 ∨ d₁ + d₂ = 0.1

/-- pomozno -/
theorem sklop {ΔT F σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ} (h : Sklop ΔT F σ₁ ε₁ d₁ σ₂ ε₂ d₂) :
    d₁ = 3 / 800000 * F + 0.0036 * ΔT ∧ d₂ = 1 / 280000 * F + 0.0046 * ΔT ∧ σ₁ = F / 400 ∧ σ₂ = F / 800 := by
  obtain ⟨a, -, b⟩ := (pal (by norm_num)).1 h.jeklo
  obtain ⟨c, -, d⟩ := (pal (by norm_num)).1 h.aluminij
  exact ⟨by rw [b]; norm_num; ring, by rw [d]; norm_num; ring, a, c⟩
/-- pomozno -/
theorem sklop50 {F σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ} (h : Sklop 50 F σ₁ ε₁ d₁ σ₂ ε₂ d₂) : F = -1736000 / 41 ∧ d₁ + d₂ = 0.1 := by
  obtain ⟨a, b, -, -⟩ := sklop h
  have k := h.stena; have f := h.potisk
  rcases h.dotik with d | d
  · rw [a, b, d] at k; norm_num at k
  · refine ⟨?_, d⟩
    rw [a, b] at d; norm_num at d ⊢; linarith
/-- pomozno -/
theorem sklop_zg : Sklop 50 (-1736000 / 41) (-1736000 / 41 / 400) (-1736000 / 41 / (200000 * 400) + 12 / 10 ^ 6 * 50) (-1736000 / 41 * 300 / (200000 * 400) + 12 / 10 ^ 6 * 50 * 300)
    (-1736000 / 41 / 800) (-1736000 / 41 / (70000 * 800) + 23 / 10 ^ 6 * 50) (-1736000 / 41 * 200 / (70000 * 800) + 23 / 10 ^ 6 * 50 * 200) :=
  ⟨zg (by norm_num), zg (by norm_num), by norm_num, by norm_num, Or.inr (by norm_num)⟩

/-- Raztezek sklopa na kelvin; reža je zaprta natanko od segretja 0,1/0,0082 ≈ 12,2 K naprej.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#zaprtje-reze
besedilo: »(a) Prosti podaljšek sklopa na kelvin: $\alpha_1 L_1 + \alpha_2 L_2 = 0{,}0036 + 0{,}0046 = 0{,}0082\,\mathrm{mm/K}$, zato se reža zapre pri $\Delta T_d = 0{,}1/0{,}0082 \approx 12{,}2\,\mathrm{K}$.« -/
theorem zaprtje_reze {ΔT F σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ} (h : Sklop ΔT F σ₁ ε₁ d₁ σ₂ ε₂ d₂) : (12 / 10 ^ 6 * 300 = (0.0036 : ℝ) ∧ 23 / 10 ^ 6 * 200 = (0.0046 : ℝ) ∧ (0.0036 : ℝ) + 0.0046 = 0.0082) ∧
    (d₁ + d₂ = 0.1 ↔ 0.1 / 0.0082 ≤ ΔT) ∧ |(0.1 : ℝ) / 0.0082 - 12.2| < 0.05 := by
  obtain ⟨a, b, -, -⟩ := sklop h
  have k := h.stena; have f := h.potisk
  refine ⟨by norm_num, ?_, by norm_num [abs_lt]⟩
  rw [div_le_iff₀ (by norm_num)]
  constructor
  · intro d; rw [a, b] at d; norm_num at d ⊢; linarith
  · intro d
    rcases h.dotik with e | e
    · rw [a, b, e] at k ⊢; norm_num at k d ⊢; linarith
    · exact e

example := zaprtje_reze sklop_zg

/-- Podaljška brez sile pri 50 K.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#prosta-podaljska
besedilo: »(b) Prosta podaljška pri $50\,\mathrm{K}$: jeklo $12 \cdot 10^{-6} \cdot 50 \cdot 300 = 0{,}18\,\mathrm{mm}$, aluminij $23 \cdot 10^{-6} \cdot 50 \cdot 200 = 0{,}23\,\mathrm{mm}$, skupaj $0{,}41\,\mathrm{mm}$.« -/
theorem prosta_podaljska {σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ} (h1 : Palica 0 400 300 200000 (12 / 10 ^ 6) 50 σ₁ ε₁ d₁) (h2 : Palica 0 800 200 70000 (23 / 10 ^ 6) 50 σ₂ ε₂ d₂) :
    d₁ = 12 / 10 ^ 6 * 50 * 300 ∧ d₁ = 0.18 ∧ d₂ = 23 / 10 ^ 6 * 50 * 200 ∧ d₂ = 0.23 ∧ d₁ + d₂ = 0.41 := by
  rw [(toplotni_raztezek (by norm_num) (by norm_num) h1 rfl).1, (toplotni_raztezek (by norm_num) (by norm_num) h2 rfl).1]; norm_num

example := prosta_podaljska (zg (by norm_num)) (zg (by norm_num))

/-- Velikost tlačne sile N = −F mora odvzeti 0,31 mm.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#skladnost-sklopa
besedilo: »Skladnost: skupni podaljšek sme biti le $\delta$, zato mora sila odvzeti $0{,}41 - 0{,}1 = 0{,}31\,\mathrm{mm}$: $N\big(\frac{L_1}{E_1 A_1} + \frac{L_2}{E_2 A_2}\big) = 0{,}31\,\mathrm{mm}$.« -/
theorem skladnost_sklopa {F σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ} (h : Sklop 50 F σ₁ ε₁ d₁ σ₂ ε₂ d₂) :
    d₁ + d₂ = 0.1 ∧ (0.41 : ℝ) - 0.1 = 0.31 ∧ -F * (300 / (200000 * 400) + 200 / (70000 * 800)) = 0.31 := by
  rw [(sklop50 h).1]; exact ⟨(sklop50 h).2, by norm_num, by norm_num⟩

example := skladnost_sklopa sklop_zg

/-- Podajnosti palic (v 10⁻⁶ mm/N).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#podajnosti
besedilo: »Podajnosti: $\frac{300}{200\,000 \cdot 400} = 3{,}75 \cdot 10^{-6}\,\mathrm{mm/N}$ in $\frac{200}{70\,000 \cdot 800} \approx 3{,}571 \cdot 10^{-6}\,\mathrm{mm/N}$, vsota $7{,}321 \cdot 10^{-6}\,\mathrm{mm/N}$.« -/
theorem podajnosti : (300 / (200000 * 400) : ℝ) = 3.75 / 10 ^ 6 ∧ |(200 / (70000 * 800) : ℝ) * 10 ^ 6 - 3.571| < 0.0005 ∧
    |(300 / (200000 * 400) + 200 / (70000 * 800) : ℝ) * 10 ^ 6 - 7.321| < 0.0005 := by norm_num [abs_lt]

/-- Sila (na desetice), tlačna.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#sila-sklopa
besedilo: »$N = 0{,}31/(7{,}321 \cdot 10^{-6}) \approx 42\,340\,\mathrm{N}$, tlačna.« -/
theorem sila_sklopa {F σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ} (h : Sklop 50 F σ₁ ε₁ d₁ σ₂ ε₂ d₂) : |(0.31 : ℝ) / (7.321 / 10 ^ 6) - 42340| < 5 ∧ |-F - 42340| < 5 ∧ F < 0 := by
  rw [(sklop50 h).1]; norm_num [abs_lt]

example := sila_sklopa sklop_zg

/-- Napetosti v jeklu in aluminiju (42 340/400 = 105,85 je točno na polovici zadnjega mesta).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#napetosti-sklopa
besedilo: »Napetosti: $\sigma_1 = -42\,340/400 \approx -105{,}9\,\mathrm{MPa}$, $\sigma_2 = -42\,340/800 \approx -52{,}9\,\mathrm{MPa}$.« -/
theorem napetosti_sklopa {F σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ} (h : Sklop 50 F σ₁ ε₁ d₁ σ₂ ε₂ d₂) :
    |(-42340 : ℝ) / 400 - (-105.9)| ≤ 0.05 ∧ |σ₁ - (-105.9)| < 0.05 ∧ |(-42340 : ℝ) / 800 - (-52.9)| < 0.05 ∧ |σ₂ - (-52.9)| < 0.05 := by
  obtain ⟨-, -, a, b⟩ := sklop h
  rw [a, b, (sklop50 h).1]; norm_num [abs_lt, abs_le]

example := napetosti_sklopa sklop_zg

/-- Podaljška palic v končnem stanju; stik se premakne za podaljšek jeklene palice, vsota podaljškov je reža.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#premik-stika
besedilo: »(c) Jeklo se skupaj podaljša za $0{,}18 - 42\,340 \cdot 3{,}75 \cdot 10^{-6} \approx 0{,}18 - 0{,}159 = 0{,}021\,\mathrm{mm}$; za kontrolo aluminij za $0{,}23 - 0{,}151 = 0{,}079\,\mathrm{mm}$, vsota je $0{,}1\,\mathrm{mm} = \delta$.« -/
theorem premik_stika {F σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ} (h : Sklop 50 F σ₁ ε₁ d₁ σ₂ ε₂ d₂) : |(42340 : ℝ) * (3.75 / 10 ^ 6) - 0.159| < 0.0005 ∧ (0.18 : ℝ) - 0.159 = 0.021 ∧ |d₁ - 0.021| < 0.0005 ∧
    (0.23 : ℝ) - 0.151 = 0.079 ∧ |d₂ - 0.079| < 0.0005 ∧ d₁ + d₂ = 0.1 := by
  obtain ⟨a, b, -, -⟩ := sklop h
  refine ⟨by norm_num [abs_lt], by norm_num, ?_, by norm_num, ?_, (sklop50 h).2⟩
  · rw [a, (sklop50 h).1]; norm_num [abs_lt]
  · rw [b, (sklop50 h).1]; norm_num [abs_lt]

example := premik_stika sklop_zg

/-- Povzetek; podaljšek jekla je pozitiven, zato se stik premakne proti desni steni.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#odgovor-sklop
besedilo: »Odgovor: reža se zapre pri segretju okoli $12\,\mathrm{K}$; pri $50\,\mathrm{K}$ je jeklo stisnjeno z okoli $106\,\mathrm{MPa}$, aluminij z okoli $53\,\mathrm{MPa}$; stik se premakne za okoli $0{,}021\,\mathrm{mm}$ proti desni steni.« -/
theorem odgovor_sklop {F σ₁ ε₁ d₁ σ₂ ε₂ d₂ : ℝ} (h : Sklop 50 F σ₁ ε₁ d₁ σ₂ ε₂ d₂) :
    |(0.1 : ℝ) / 0.0082 - 12| < 0.5 ∧ |-σ₁ - 106| < 0.5 ∧ |-σ₂ - 53| < 0.5 ∧ |d₁ - 0.021| < 0.0005 ∧ 0 < d₁ := by
  obtain ⟨a, b, c, d⟩ := sklop h
  rw [a, c, d, (sklop50 h).1]; norm_num [abs_lt]

example := odgovor_sklop sklop_zg

/-! ## Naloga 2: lastna teža (SI) -/

/-- Navpična palica s stalnim presekom A visi pod lastno težo; x merimo od spodnjega konca. Ravnovesje kosa pod prerezom x: sila N(x) nosi težo ∫₀ˣ ρgA. -/
structure Visi (ρ g A E L : ℝ) (N u σ ε : ℝ → ℝ) : Prop where
  osna : Osna N (fun _ => A) u σ ε E L
  teza : ∀ x ∈ Icc 0 L, N x - ∫ _ in (0 : ℝ)..x, ρ * g * A = 0

/-- pomozno -/
theorem visi {ρ g A E L : ℝ} {N u σ ε : ℝ → ℝ} (h : Visi ρ g A E L N u σ ε) (hL : 0 ≤ L) (hE : E ≠ 0) (hA : A ≠ 0) :
    (∀ x ∈ Icc 0 L, N x = ρ * g * A * x) ∧ u L - u 0 = ∫ x in (0 : ℝ)..L, ρ * g * A * x / (E * A) := by
  have n : ∀ x ∈ Icc 0 L, N x = ρ * g * A * x := fun x hx => by
    have := h.teza x hx
    rw [intervalIntegral.integral_const, smul_eq_mul] at this; linarith
  have e : ∀ x ∈ uIcc 0 L, N x / (E * A) = ρ * g * A * x / (E * A) := fun x hx => by rw [n x (by rwa [uIcc_of_le hL] at hx)]
  have i : IntervalIntegrable (fun x => N x / (E * A)) volume 0 L :=
    (Continuous.intervalIntegrable (by fun_prop) 0 L : IntervalIntegrable (fun x => ρ * g * A * x / (E * A)) volume 0 L).congr fun x hx => (e x (uIoc_subset_uIcc hx)).symm
  exact ⟨n, by rw [Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.OsnaObremenitev.osna h.osna hL hE (fun _ _ => hA) i]; exact intervalIntegral.integral_congr e⟩
/-- pomozno -/
theorem visi_int {ρ g A E L : ℝ} (hE : E ≠ 0) (hA : A ≠ 0) : ∫ x in (0 : ℝ)..L, ρ * g * A * x / (E * A) = ρ * g / E * (L ^ 2 / 2) := by
  have : (fun x : ℝ => ρ * g * A * x / (E * A)) = fun x => ρ * g / E * x := by funext x; field_simp
  rw [this, intervalIntegral.integral_const_mul, integral_id]; ring
/-- pomozno -/
theorem visi_zg (ρ g A E L : ℝ) (_hA : A ≠ 0) (hE : E ≠ 0) :
    Visi ρ g A E L (fun x => ρ * g * A * x) (fun x => ρ * g / (2 * E) * x ^ 2) (fun x => ρ * g * x) (fun x => ρ * g / E * x) := by
  refine ⟨⟨fun x _ => ?_, fun x _ => by ring, fun x _ => by field_simp⟩, fun x _ => ?_⟩
  · exact ((hasDerivAt_pow 2 x).const_mul (ρ * g / (2 * E))).congr_deriv (by field_simp; ring)
  · rw [intervalIntegral.integral_const, smul_eq_mul]; ring

/-- Ob Bernoullijevi hipotezi (prerezi ostanejo ravni) in Hookovem zakonu je v vsaki točki prereza σ = N/A.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#predpostavke-napetost
besedilo: »Tedaj $\sigma = N/A$.« -/
theorem predpostavke_napetost {P : Set (ℝ × ℝ)} {u : ℝ → ℝ × ℝ → ℝ} {x₀ E N : ℝ} {ε σ : ℝ × ℝ → ℝ} (hP : MeasurableSet P) (h0 : volume.real P ≠ 0) (h : Prerez P u x₀ E N ε σ) :
    σ '' P ⊆ {N / volume.real P} := by
  rintro _ ⟨q, hq, rfl⟩; exact ((prerez hP h0 h).2 q hq).2

example := predpostavke_napetost prerez_zg.1 prerez_zg.2.1 prerez_zg.2.2

/-- Deformacija v prerezu x in linearni del podaljška koščka [x, x + dx] (odvod premika).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#koscek-palice
besedilo: »Košček dolžine $\mathrm{d}x$ ima $\varepsilon = \frac{\sigma}{E} = \frac{N(x)}{E A(x)}$ in se podaljša za $\varepsilon\,\mathrm{d}x$.« -/
theorem koscek_palice {N A u σ ε : ℝ → ℝ} {E L x : ℝ} (h : Osna N A u σ ε E L) (hE : E ≠ 0) (hx : x ∈ Icc 0 L) (hA : A x ≠ 0) :
    ε x = σ x / E ∧ σ x / E = N x / (E * A x) ∧ (fun dx => u (x + dx) - u x - ε x * dx) =o[nhds 0] fun dx => dx := by
  refine ⟨by rw [h.hooke x hx]; field_simp, by rw [← h.ravnovesje x hx]; field_simp, ?_⟩
  have := hasDerivAt_iff_isLittleO_nhds_zero.1 (h.premik x hx)
  simpa [mul_comm] using this

example := koscek_palice (osna_zgled 100 1 200000 1000 (by norm_num) (by norm_num)) (by norm_num) (x := 5) (by norm_num) (by norm_num)

/-- Podaljšek palice je integral deformacije N(x)/(EA(x)).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#sestevek-kosckov
besedilo: »Seštejemo vse koščke: $\Delta L = \int_0^L \frac{N(x)}{E A(x)}\,\mathrm{d}x$.« -/
theorem sestevek_kosckov {N A u σ ε : ℝ → ℝ} {E L : ℝ} (h : Osna N A u σ ε E L) (hL : 0 ≤ L) (hE : 0 < E) (hA : ∀ x ∈ Icc 0 L, 0 < A x) (hN : ContinuousOn N (Icc 0 L))
    (hc : ContinuousOn A (Icc 0 L)) : u L - u 0 = ∫ x in (0 : ℝ)..L, N x / (E * A x) := by
  refine osna h hL hE.ne' (fun x hx => (hA x hx).ne') (ContinuousOn.intervalIntegrable ?_)
  rw [uIcc_of_le hL]
  exact hN.div (continuousOn_const.mul hc) fun x hx => (mul_pos hE (hA x hx)).ne'

example := sestevek_kosckov (osna_zgled 100 1 200000 1000 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (fun _ _ => by norm_num) continuousOn_const continuousOn_const

/-- Iz ravnovesja kosa pod prerezom x.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#sila-lastne-teze
besedilo: »Lastna teža: z $x$ od spodnjega konca prerez na višini $x$ nosi težo dela pod seboj, $N(x) = \rho g A x$.« -/
theorem sila_lastne_teze {ρ g A E L : ℝ} {N u σ ε : ℝ → ℝ} (h : Visi ρ g A E L N u σ ε) (hL : 0 ≤ L) (hE : E ≠ 0) (hA : A ≠ 0) (x : ℝ) (hx : x ∈ Icc 0 L) : N x = ρ * g * A * x :=
  (visi h hL hE hA).1 x hx

example := sila_lastne_teze (visi_zg 7850 9.81 0.01 (200 * 10 ^ 9) 100 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) 50 (by norm_num)

/-- Podaljšek pod lastno težo z vsemi koraki.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#podaljsek-lastne-teze
besedilo: »$\Delta L = \int_0^L \frac{\rho g A x}{E A}\,\mathrm{d}x = \frac{\rho g}{E} \cdot \frac{L^2}{2} = \frac{\rho g L^2}{2E}$.« -/
theorem podaljsek_lastne_teze {ρ g A E L : ℝ} {N u σ ε : ℝ → ℝ} (h : Visi ρ g A E L N u σ ε) (hL : 0 ≤ L) (hE : E ≠ 0) (hA : A ≠ 0) :
    u L - u 0 = ∫ x in (0 : ℝ)..L, ρ * g * A * x / (E * A) ∧ ∫ x in (0 : ℝ)..L, ρ * g * A * x / (E * A) = ρ * g / E * (L ^ 2 / 2) ∧ u L - u 0 = ρ * g * L ^ 2 / (2 * E) := by
  refine ⟨(visi h hL hE hA).2, visi_int hE hA, ?_⟩
  rw [(visi h hL hE hA).2, visi_int hE hA]; ring

example := podaljsek_lastne_teze (visi_zg 7850 9.81 0.01 (200 * 10 ^ 9) 100 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num)

/-- Dve palici iz iste snovi in enake dolžine z različnima presekoma: večja teža, enak podaljšek.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#presek-se-pokrajsa
besedilo: »$A$ se pokrajša: večji presek pomeni sorazmerno večjo težo, zato se podaljšek ne zmanjša.« -/
theorem presek_se_pokrajsa {ρ g A A' E L : ℝ} {N u σ ε N' u' σ' ε' : ℝ → ℝ} (hρ : 0 < ρ * g) (h : Visi ρ g A E L N u σ ε) (h' : Visi ρ g A' E L N' u' σ' ε') (hL : 0 < L) (hE : E ≠ 0)
    (hA : 0 < A) (hAA : A < A') : N L < N' L ∧ N' L / N L = A' / A ∧ u' L - u' 0 = u L - u 0 := by
  have hA' : 0 < A' := by linarith
  have m : L ∈ Icc 0 L := ⟨hL.le, le_rfl⟩
  rw [(podaljsek_lastne_teze h hL.le hE hA.ne').2.2, (podaljsek_lastne_teze h' hL.le hE hA'.ne').2.2, (visi h hL.le hE hA.ne').1 L m, (visi h' hL.le hE hA'.ne').1 L m]
  refine ⟨mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hAA hρ) hL, ?_, rfl⟩
  rw [mul_div_mul_right _ _ hL.ne', mul_div_mul_left _ _ hρ.ne']

example := presek_se_pokrajsa (by norm_num) (visi_zg 7850 9.81 0.01 (200 * 10 ^ 9) 100 (by norm_num) (by norm_num)) (visi_zg 7850 9.81 0.02 (200 * 10 ^ 9) 100 (by norm_num) (by norm_num))
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Jeklena palica dolžine 100 m, ρ = 7850 kg/m³, E = 200 GPa.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#lastna-teza-stevilsko
besedilo: »Številsko: $\Delta L = \frac{7850 \cdot 9{,}81 \cdot 100^2}{2 \cdot 200 \cdot 10^9}\,\mathrm{m} \approx 1{,}93 \cdot 10^{-3}\,\mathrm{m}$.« -/
theorem lastna_teza_stevilsko {A : ℝ} {N u σ ε : ℝ → ℝ} (h : Visi 7850 9.81 A (200 * 10 ^ 9) 100 N u σ ε) (hA : A ≠ 0) :
    u 100 - u 0 = 7850 * 9.81 * 100 ^ 2 / (2 * 200 * 10 ^ 9) ∧ |(u 100 - u 0) * 10 ^ 3 - 1.93| < 0.005 := by
  rw [(podaljsek_lastne_teze h (by norm_num) (by norm_num) hA).2.2]; norm_num [abs_lt]

example := lastna_teza_stevilsko (visi_zg 7850 9.81 0.01 (200 * 10 ^ 9) 100 (by norm_num) (by norm_num)) (by norm_num)

/-- Podaljšek v mm in največja napetost (na vrhu, x = L) v MPa.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#odgovor-lastna-teza
besedilo: »Odgovor: podaljšek je $\frac{\rho g L^2}{2E}$, neodvisen od preseka; za $100\,\mathrm{m}$ jekla je okoli $1{,}9\,\mathrm{mm}$, največja napetost je na vrhu, kjer je $N = \rho g A L$, torej $\sigma = \rho g L \approx 7{,}7\,\mathrm{MPa}$.« -/
theorem odgovor_lastna_teza {ρ g A E L : ℝ} {N u σ ε : ℝ → ℝ} (hρ : 0 < ρ * g) (h : Visi ρ g A E L N u σ ε) (hL : 0 ≤ L) (hE : E ≠ 0) (hA : 0 < A) :
    u L - u 0 = ρ * g * L ^ 2 / (2 * E) ∧ N L = ρ * g * A * L ∧ σ L = ρ * g * L ∧ (∀ x ∈ Icc 0 L, σ x ≤ σ L) ∧ |(7850 * 9.81 * 100 ^ 2 / (2 * (200 * 10 ^ 9)) : ℝ) * 1000 - 1.9| < 0.05 ∧
      |(7850 * 9.81 * 100 : ℝ) / 10 ^ 6 - 7.7| < 0.05 := by
  have n := (visi h hL hE hA.ne').1
  have s : ∀ x ∈ Icc 0 L, σ x = ρ * g * x := fun x hx => by
    refine mul_right_cancel₀ hA.ne' ?_
    rw [h.osna.ravnovesje x hx, n x hx]; ring
  have m : L ∈ Icc 0 L := ⟨hL, le_rfl⟩
  refine ⟨(podaljsek_lastne_teze h hL hE hA.ne').2.2, n L m, s L m, fun x hx => ?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  rw [s x hx, s L m]; exact mul_le_mul_of_nonneg_left hx.2 hρ.le

example := (odgovor_lastna_teza (by norm_num) (visi_zg 7850 9.81 0.01 (200 * 10 ^ 9) 100 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num)).2.2.2.1 50 (by norm_num)

/-! ## Korak za korakom: jeklena palica L = 1000 mm, A = 50 mm², segreta za 50 K -/

/-- Prosta palica.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#korak-brez-sten
besedilo: »Brez sten: $\Delta L_T = 12 \cdot 10^{-6} \cdot 50 \cdot 1000\,\mathrm{mm} = 0{,}6\,\mathrm{mm}$.« -/
theorem korak_brez_sten {σ ε dL : ℝ} (h : Palica 0 50 1000 200000 (12 / 10 ^ 6) 50 σ ε dL) : dL = 12 / 10 ^ 6 * 50 * 1000 ∧ dL = 0.6 := by
  rw [(toplotni_raztezek (by norm_num) (by norm_num) h rfl).1]; norm_num

example := korak_brez_sten (zg (by norm_num))

/-- pomozno -/
theorem med_stenama {F σ ε : ℝ} (h : Palica F 50 1000 200000 (12 / 10 ^ 6) 50 σ ε 0) : σ = -120 ∧ F = -6000 := by
  have := toplotna_napetost (by norm_num) (by norm_num) (by norm_num) h
  rw [this.1, this.2]; norm_num

/-- Mehanska deformacija σ/E vpete palice je skrček 0,6 mm na 1000 mm.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#korak-deformacija
besedilo: »Steni morata palico skrajšati za teh $0{,}6\,\mathrm{mm}$. Deformacija: $\varepsilon = 0{,}6 / 1000 = 0{,}0006$.« -/
theorem korak_deformacija {F σ ε : ℝ} (h : Palica F 50 1000 200000 (12 / 10 ^ 6) 50 σ ε 0) : -(σ / 200000) * 1000 = 0.6 ∧ -(σ / 200000) = 0.6 / 1000 ∧ (0.6 : ℝ) / 1000 = 0.0006 := by
  rw [(med_stenama h).1]; norm_num

example := korak_deformacija (vzg (by norm_num))

/-- Napetost je tlačna, velikosti 120 MPa.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#korak-napetost
besedilo: »Napetost po Hookovem zakonu: $\sigma = 200\,000\,\mathrm{MPa} \cdot 0{,}0006 = 120\,\mathrm{MPa}$, tlačna.« -/
theorem korak_napetost {F σ ε : ℝ} (h : Palica F 50 1000 200000 (12 / 10 ^ 6) 50 σ ε 0) : |σ| = 200000 * 0.0006 ∧ |σ| = 120 ∧ σ < 0 := by
  rw [(med_stenama h).1]; norm_num [abs_of_neg]

example := korak_napetost (vzg (by norm_num))

/-- Velikost sile na steno.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#korak-sila
besedilo: »Sila na steno: $F = \sigma A = 120\,\mathrm{MPa} \cdot 50\,\mathrm{mm^2} = 6000\,\mathrm{N}$« -/
theorem korak_sila {F σ ε : ℝ} (h : Palica F 50 1000 200000 (12 / 10 ^ 6) 50 σ ε 0) : |F| = |σ| * 50 ∧ |F| = 120 * 50 ∧ |F| = 6000 := by
  rw [(med_stenama h).1, (med_stenama h).2]; norm_num [abs_of_neg]

example := korak_sila (vzg (by norm_num))

/-- Ista palica dolžine 2000 mm.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#korak-dvakrat-daljsa
besedilo: »Preizkus z dvakrat daljšo palico: v 1. koraku dobiš $1{,}2\,\mathrm{mm}$, v 2. koraku $1{,}2/2000$, kar je spet $0{,}0006$. Napetost ostane $120\,\mathrm{MPa}$.« -/
theorem korak_dvakrat_daljsa {F σ ε σ' ε' dL : ℝ} (h' : Palica 0 50 2000 200000 (12 / 10 ^ 6) 50 σ' ε' dL) (h : Palica F 50 2000 200000 (12 / 10 ^ 6) 50 σ ε 0) :
    dL = 1.2 ∧ (1.2 : ℝ) / 2000 = 0.0006 ∧ -(σ / 200000) = 0.0006 ∧ |σ| = 120 := by
  rw [(toplotni_raztezek (by norm_num) (by norm_num) h' rfl).1, (toplotna_napetost (by norm_num) (by norm_num) (by norm_num) h).1]; norm_num [abs_of_neg]

example := korak_dvakrat_daljsa (zg (by norm_num)) (vzg (by norm_num))

/-! ## Uporaba v stroki in bolj natančno -/

/-- Cevovod 50 m = 50 000 mm, segret z 20 na 180 °C: prosti podaljšek in napetost ob vpetju (meja tečenja S235 je 235 MPa).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#cevovod
besedilo: »Jeklen parni cevovod dolžine $50\,\mathrm{m}$, segret z $20\,^\circ\mathrm{C}$ na $180\,^\circ\mathrm{C}$, se prosto podaljša za $12 \cdot 10^{-6} \cdot 160 \cdot 50\,000\,\mathrm{mm} = 96\,\mathrm{mm}$. Vpet bi imel $\sigma_T = -384\,\mathrm{MPa}$, več kot meja tečenja jekla S235.« -/
theorem cevovod {A σ ε dL F σT ε' : ℝ} (hA : 0 < A) (h : Palica 0 A 50000 200000 (12 / 10 ^ 6) (180 - 20) σ ε dL) (h' : Palica F A 50000 200000 (12 / 10 ^ 6) (180 - 20) σT ε' 0) :
    dL = 12 / 10 ^ 6 * 160 * 50000 ∧ dL = 96 ∧ σT = -384 ∧ 235 < |σT| := by
  rw [(toplotni_raztezek hA (by norm_num) h rfl).1, (toplotna_napetost hA (by norm_num) (by norm_num) h').1]; norm_num [abs_of_neg]

example := cevovod (A := 100) (by norm_num) (zg (by norm_num)) (vzg (by norm_num))

/-- Pri stalnih N = F, E in A integral deformacij da FL/(EA).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#stalne-kolicine
besedilo: »Formula $\Delta L = FL/(EA)$ predpostavlja stalne $F$, $E$ in $A$ vzdolž palice. Splošno seštejemo deformacije kratkih kosov $\mathrm{d}x$:« -/
theorem stalne_kolicine {F A E L : ℝ} {u σ ε : ℝ → ℝ} (h : Osna (fun _ => F) (fun _ => A) u σ ε E L) (hL : 0 ≤ L) (hE : 0 < E) (hA : 0 < A) :
    u L - u 0 = ∫ x in (0 : ℝ)..L, ε x ∧ u L - u 0 = F * L / (E * A) := by
  have k := osna h hL hE.ne' (fun _ _ => hA.ne') intervalIntegrable_const
  refine ⟨?_, by rw [k, intervalIntegral.integral_const, smul_eq_mul]; ring⟩
  rw [k]
  refine intervalIntegral.integral_congr fun x hx => ?_
  rw [uIcc_of_le hL] at hx
  have := h.ravnovesje x hx
  have e : F = E * ε x * A := by rw [← h.hooke x hx]; exact this.symm
  change F / (E * A) = ε x
  rw [e]; field_simp

example := stalne_kolicine (osna_zgled 100 1 200000 1000 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num)

/-- Splošni podaljšek od poljubnega prereza a do b: integral je aditiven po delih palice.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#splosni-integral
besedilo: »$$\Delta L = \int_0^L \frac{N(x)}{E\,A(x)}\,\mathrm{d}x$$« -/
theorem splosni_integral {N A u σ ε : ℝ → ℝ} {E L : ℝ} (h : Osna N A u σ ε E L) (hL : 0 ≤ L) (hE : 0 < E) (hA : ∀ x ∈ Icc 0 L, 0 < A x) (hN : ContinuousOn N (Icc 0 L))
    (hc : ContinuousOn A (Icc 0 L)) : u L - u 0 = ∫ x in (0 : ℝ)..L, N x / (E * A x) ∧ ∀ l ∈ Icc 0 L, u l - u 0 = ∫ x in (0 : ℝ)..l, N x / (E * A x) := by
  refine ⟨sestevek_kosckov h hL hE hA hN hc, fun l hl => ?_⟩
  have s : Icc 0 l ⊆ Icc 0 L := Icc_subset_Icc_right hl.2
  exact sestevek_kosckov ⟨fun x hx => h.premik x (s hx), fun x hx => h.ravnovesje x (s hx), fun x hx => h.hooke x (s hx)⟩ hl.1 hE (fun x hx => hA x (s hx)) (hN.mono s) (hc.mono s)

example := (splosni_integral (osna_zgled 100 1 200000 1000 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (fun _ _ => by norm_num) continuousOn_const continuousOn_const).2 5 (by norm_num)

/-- Notranja sila viseče palice; na spodnjem koncu je nič, na vrhu cela teža ρgAL.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#notranja-sila-teze
besedilo: »kjer je $N(x)$ notranja osna sila. Za palico, ki visi pod lastno težo (gostota $\rho$), je $N(x) = \rho g A x$, merjeno od spodnjega konca, in« -/
theorem notranja_sila_teze {ρ g A E L : ℝ} {N u σ ε : ℝ → ℝ} (h : Visi ρ g A E L N u σ ε) (hL : 0 ≤ L) (hE : E ≠ 0) (hA : A ≠ 0) :
    (∀ x ∈ Icc 0 L, N x = ρ * g * A * x) ∧ N 0 = 0 ∧ N L = ρ * g * A * L := by
  have k := (visi h hL hE hA).1
  exact ⟨k, by rw [k 0 ⟨le_rfl, hL⟩, mul_zero], k L ⟨hL, le_rfl⟩⟩

example := notranja_sila_teze (visi_zg 7850 9.81 0.01 (200 * 10 ^ 9) 100 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num)

/-- Podaljšek viseče palice: dvakratna dolžina ga poveča štirikrat.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#podaljsek-pod-tezo
besedilo: »$$\Delta L = \frac{\rho g L^2}{2E}$$« -/
theorem podaljsek_pod_tezo {ρ g A E L : ℝ} {N u σ ε N' u' σ' ε' : ℝ → ℝ} (h : Visi ρ g A E L N u σ ε) (h' : Visi ρ g A E (2 * L) N' u' σ' ε') (hL : 0 ≤ L) (hE : E ≠ 0) (hA : A ≠ 0) :
    u L - u 0 = ρ * g * L ^ 2 / (2 * E) ∧ u' (2 * L) - u' 0 = 4 * (u L - u 0) := by
  rw [(podaljsek_lastne_teze h hL hE hA).2.2, (podaljsek_lastne_teze h' (by linarith) hE hA).2.2]
  exact ⟨rfl, by ring⟩

example := podaljsek_pod_tezo (visi_zg 7850 9.81 0.01 (200 * 10 ^ 9) 100 (by norm_num) (by norm_num)) (visi_zg 7850 9.81 0.01 (200 * 10 ^ 9) (2 * 100) (by norm_num) (by norm_num))
  (by norm_num) (by norm_num) (by norm_num)

/-- Breztežna palica z vso težo ρgAL na spodnjem koncu bi se podaljšala dvakrat toliko.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#polovica-podaljska
besedilo: »To je polovica podaljška, ki bi ga povzročila vsa teža na spodnjem koncu.« -/
theorem polovica_podaljska {ρ g A E L α s e dL : ℝ} {N u σ ε : ℝ → ℝ} (h : Visi ρ g A E L N u σ ε) (hL : 0 ≤ L) (hE : E ≠ 0) (hA : A ≠ 0) (h' : Palica (ρ * g * A * L) A L E α 0 s e dL) :
    u L - u 0 = dL / 2 := by
  rw [(podaljsek_lastne_teze h hL hE hA).2.2, ((meh ⟨hA, hE⟩).1 h').2.2]; field_simp

example := polovica_podaljska (α := 0) (visi_zg 7850 9.81 0.01 (200 * 10 ^ 9) 100 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (mzg (by norm_num))

/-- Iz superpozicije: deformacija nič natanko pri σ = −EαΔT.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#celotna-deformacija
besedilo: »Celotna deformacija je vsota mehanske in toplotne: $\varepsilon = \dfrac{\sigma}{E} + \alpha\,\Delta T$. Pri vpetju je $\varepsilon = 0$, od tod $\sigma = -E\alpha\,\Delta T$.« -/
theorem celotna_deformacija {F A L E α ΔT σ ε dL : ℝ} (hE : 0 < E) (h : Palica F A L E α ΔT σ ε dL) : ε = σ / E + α * ΔT ∧ (ε = 0 ↔ σ = -E * α * ΔT) := by
  refine ⟨h.zveza, ?_⟩
  rw [h.zveza]; field_simp
  constructor <;> intro h <;> linarith

example := celotna_deformacija (F := 100) (A := 10) (L := 1000) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 50) (by norm_num) (zg (by norm_num))

/-! ## Preveri se -/

/-- Meritve 0,05; 0,20; 0,45 mm pri 100, 200, 300 N so sorazmerne s F² in niso sorazmerne s F, kot zahteva ΔL = FL/(EA).
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#kvadratna-meritev
besedilo: »Tu podaljšek raste s kvadratom sile. Po $\Delta L = FL/(EA)$ je odvisnost linearna.« -/
theorem kvadratna_meritev : (∃ k : ℝ, 0.05 = k * 100 ^ 2 ∧ 0.20 = k * 200 ^ 2 ∧ 0.45 = k * 300 ^ 2) ∧ (¬ ∃ k : ℝ, 0.05 = k * 100 ∧ 0.20 = k * 200 ∧ 0.45 = k * 300) ∧
    ∀ F A L E : ℝ, F * L / (E * A) = L / (E * A) * F := by
  refine ⟨⟨0.05 / 100 ^ 2, by norm_num, by norm_num, by norm_num⟩, ?_, fun F A L E => by ring⟩
  rintro ⟨k, a, b, -⟩
  norm_num at a b; linarith

/-- Meritve 0,05; 0,10; 0,15 mm pri 100, 200, 300 N so premo sorazmerne; splošno dvakratna sila podvoji podaljšek.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#premo-sorazmerje
besedilo: »V elastičnem območju je $\Delta L$ premo sorazmeren z $F$: dvakratna sila, dvakratni podaljšek.« -/
theorem premo_sorazmerje : (∃ k : ℝ, 0.05 = k * 100 ∧ 0.10 = k * 200 ∧ 0.15 = k * 300) ∧
    ∀ F A L E α σ ε dL σ' ε' dL' : ℝ, 0 < A → 0 < E → Palica F A L E α 0 σ ε dL → Palica (2 * F) A L E α 0 σ' ε' dL' → dL' = 2 * dL := by
  refine ⟨⟨0.05 / 100, by norm_num, by norm_num, by norm_num⟩, fun F A L E α σ ε dL σ' ε' dL' hA hE h h' => ?_⟩
  rw [((meh ⟨hA.ne', hE.ne'⟩).1 h).2.2, ((meh ⟨hA.ne', hE.ne'⟩).1 h').2.2]; ring

example := premo_sorazmerje.2 100 1 1 1 0 _ _ _ _ _ _ (by norm_num) (by norm_num) (mzg (by norm_num)) (mzg (by norm_num))

/-- Pri enakih F, A, L je razmerje podaljškov obratno razmerju modulov.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#razmerje-modulov
besedilo: »$\Delta L \propto 1/E$, razmerje modulov je $200/70 \approx 2{,}9$.« -/
theorem razmerje_modulov : (∀ F A L E E' : ℝ, F ≠ 0 → A ≠ 0 → L ≠ 0 → E ≠ 0 → E' ≠ 0 → F * L / (E' * A) / (F * L / (E * A)) = E / E') ∧ |(200 : ℝ) / 70 - 2.9| < 0.05 :=
  ⟨fun F A L E E' _ _ _ _ _ => by field_simp, by norm_num [abs_lt]⟩

example := razmerje_modulov.1 1000 10 1000 200000 70000 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Velikost napetosti vpete palice iz preprečenega podaljška αΔTL na dolžini L.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#dolzina-se-pokrajsa
besedilo: »$\sigma = E\,\dfrac{\alpha\,\Delta T\,L}{L} = E\alpha\,\Delta T$: dolžina se pokrajša.« -/
theorem dolzina_se_pokrajsa {F A L E α ΔT σ ε : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (h : Palica F A L E α ΔT σ ε 0) : -σ = E * (α * ΔT * L / L) ∧ -σ = E * α * ΔT := by
  rw [(toplotna_napetost hA hE hL h).1]; exact ⟨by field_simp, by ring⟩

example := dolzina_se_pokrajsa (A := 10) (L := 1000) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 50) (by norm_num) (by norm_num) (by norm_num) (vzg (by norm_num))

/-- Modul iz izmerjenega podaljška.
pomozno -/
theorem modul {F A L E σ ε dL : ℝ} (hA : 0 < A) (hE : 0 < E) (hd : dL ≠ 0) (h : Palica F A L E 0 0 σ ε dL) : E = F * L / (A * dL) := by
  have e := ((meh ⟨hA.ne', hE.ne'⟩).1 h).2.2
  field_simp at e ⊢; linarith

/-- Palica 2 m, 50 mm², 10 kN, podaljšek 2 mm.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#modul-iz-podaljska
besedilo: »$E = \dfrac{FL}{A\,\Delta L} = \dfrac{10\,000\,\mathrm{N} \cdot 2000\,\mathrm{mm}}{50\,\mathrm{mm^2} \cdot 2\,\mathrm{mm}} = 200\,000\,\mathrm{MPa} = 200\,\mathrm{GPa}$.« -/
theorem modul_iz_podaljska {E σ ε : ℝ} (hE : 0 < E) (h : Palica 10000 50 2000 E 0 0 σ ε 2) : E = 10000 * 2000 / (50 * 2) ∧ E = 200000 ∧ E * MPa = 200 * GPa := by
  rw [modul (by norm_num) hE (by norm_num) h]; norm_num [MPa, GPa]

/-- pomozno -/
theorem mod_zg : Palica 10000 50 2000 200000 0 0 200 0.001 2 := by constructor <;> norm_num

example := modul_iz_podaljska (by norm_num) mod_zg

/-- Napačna pot: L = 2 m, ΔL = 2 mm da 200 MPa, tisočkrat premalo.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#modul-v-metrih
besedilo: »To dobiš, če $L$ vstaviš v metrih, $\Delta L$ pa v milimetrih. Obe dolžini morata biti v istih enotah.« -/
theorem modul_v_metrih {E σ ε : ℝ} (hE : 0 < E) (h : Palica 10000 50 2000 E 0 0 σ ε 2) : (10000 * 2 / (50 * 2) : ℝ) = 200 ∧ E = 1000 * 200 := by
  rw [modul (by norm_num) hE (by norm_num) h]; norm_num

example := modul_v_metrih (by norm_num) mod_zg

/-- Napačna pot: σ deljena z L/ΔL namesto z ΔL/L da 0,2 MPa.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#obrnjeno-razmerje
besedilo: »Tu je razmerje obrnjeno: deformacija je $\Delta L / L$, ne $L/\Delta L$.« -/
theorem obrnjeno_razmerje {E σ ε : ℝ} (hE : 0 < E) (h : Palica 10000 50 2000 E 0 0 σ ε 2) : ε = 2 / 2000 ∧ σ / (2000 / 2) = 0.2 ∧ σ / (2000 / 2) ≠ E := by
  have e := (modul_iz_podaljska hE h).2.1
  subst e
  obtain ⟨rfl, rfl, -⟩ := (meh (by norm_num)).1 h; norm_num

example := obrnjeno_razmerje (by norm_num) mod_zg

/-- Velikost napetosti ni odvisna od dolžine cevi.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#vpetje-brez-reze
besedilo: »Pri vpetju brez reže se dolžina pokrajša: $\sigma = E\alpha\,\Delta T$.« -/
theorem vpetje_brez_reze {F F' A L L' E α ΔT σ ε σ' ε' : ℝ} (hA : 0 < A) (hE : 0 < E) (hL : 0 < L) (hL' : 0 < L') (hT : 0 < α * ΔT) (h : Palica F A L E α ΔT σ ε 0)
    (h' : Palica F' A L' E α ΔT σ' ε' 0) : |σ| = E * α * ΔT ∧ |σ'| = |σ| := by
  rw [(toplotna_napetost hA hE hL h).1, (toplotna_napetost hA hE hL' h').1]
  refine ⟨?_, rfl⟩
  rw [show -E * α * ΔT = -(E * (α * ΔT)) by ring, abs_neg, abs_of_pos (by positivity)]; ring

example := vpetje_brez_reze (A := 10) (L := 1000) (L' := 50) (E := 200000) (α := 12 / 10 ^ 6) (ΔT := 30) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (vzg (by norm_num)) (vzg (by norm_num))

/-- Vpeta jeklena cev poljubne dolžine, segreta za 30 K.
trditev: UNI-ULFKKT-STROJGRAD/osna-obremenitev#cev-za-vodo
besedilo: »$\sigma = 200\,000\,\mathrm{MPa} \cdot 12 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 30\,\mathrm{K} = 72\,\mathrm{MPa}$, tlačna.« -/
theorem cev_za_vodo {F A L σ ε : ℝ} (hA : 0 < A) (hL : 0 < L) (h : Palica F A L 200000 (12 / 10 ^ 6) 30 σ ε 0) : -σ = 200000 * (12 / 10 ^ 6) * 30 ∧ -σ = 72 ∧ σ < 0 := by
  rw [(toplotna_napetost hA (by norm_num) hL h).1]; norm_num

example := cev_za_vodo (A := 10) (L := 1000) (by norm_num) (by norm_num) (vzg (by norm_num))

end Evklid.Lekcije.UNI_ULFKKT_STROJGRAD.OsnaObremenitev
