/-
vir: content/lessons/UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir.md
sha256: 184e5bbd1b19667caa36e366110579a0f7ae5db98f78ac1ce7e060ec98a2a70b
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene (kΩ, MΩ, mA, mW so faktorji potenc 10). Splošno linearno vezje
so enačbe M·x = s + I·p za vse tokove in napetosti x (Kirchhoffova zakona, Ohmov zakon in linearno krmiljeni viri so vrstice matrike M,
neodvisni viri so desna stran s, I je tok, ki ga breme vleče iz sponk), napetost sponk je U = q·x; predpostavka je, da ima vezje
natanko eno rešitev (det M ≠ 0). Izklopljen vir ima vrednost 0. Konkretna vezja so podana s Kirchhoffovim zakonom v vozlišču:
`Vez U₀ I₀ R₁ R₂ R₃ I UA U` (vir U₀ z R₁ do A, tokovni vir I₀ v A, R₂ od A do mase, R₃ od A do sponk) in `Most`. `Breme` je
Theveninov vir z bremenom. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: Kirchhoffova zakona in Ohmov zakon (predpostavke modela); da ima dano resnično vezje linearne elemente; pojma linearnega vezja in
krmiljenega vira kot definiciji; navodila (kaj narediti z viri) in opozorila; mikrobne gorivne celice, elektrofiziologija, šum √R_Th,
linearizacija nelinearnih elementov, elektroenergetika; uvodna zgodba, besedila nalog (podatki so v predpostavkah izrekov), risbi.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFE_OE1.TheveninovInNortonovNadomestniVir

open Real Filter Topology Matrix

/-- Linearno vezje, gledano s sponk: pri toku I iz sponk je napetost sponk U. -/
def Sponke {ι : Type} [Fintype ι] (M : Matrix ι ι ℝ) (s p q : ι → ℝ) (I U : ℝ) : Prop := ∃ x : ι → ℝ, M *ᵥ x = s + I • p ∧ U = q ⬝ᵥ x

/-- Vir U₀ z uporom R₁ do vozlišča A, tokovni vir I₀ v A, upor R₂ od A do mase, upor R₃ od A do sponk; iz sponk teče tok I. -/
structure Vez (U₀ I₀ R₁ R₂ R₃ I UA U : ℝ) : Prop where
  kzt : (U₀ - UA) / R₁ + I₀ = UA / R₂ + I
  sponke : U = UA - R₃ * I
/-- Theveninov vir z bremenom R_L. -/
structure Breme (Uth Rth RL I U : ℝ) : Prop where
  vir : U = Uth - Rth * I
  ohm : U = RL * I
/-- Mostič: vir U₀ napaja delilnika R₁, R₂ (srednja točka C) in R₃, R₄ (srednja točka D); I teče skozi breme od D do C, U = U_D − U_C. -/
structure Most (U₀ R₁ R₂ R₃ R₄ I UC UD U : ℝ) : Prop where
  kztD : (U₀ - UD) / R₃ = UD / R₄ + I
  kztC : (U₀ - UC) / R₁ + I = UC / R₂
  sponke : U = UD - UC

/-! ## Pomožno -/
/-- pomozno -/
theorem med {y c e : ℝ} (h1 : c - e < y) (h2 : y < c + e) : |y - c| < e := abs_lt.2 ⟨by linarith, by linarith⟩
/-- pomozno -/
theorem enolicna {ι : Type} [Fintype ι] [DecidableEq ι] {M : Matrix ι ι ℝ} (hM : M.det ≠ 0) {x y : ι → ℝ} (h : M *ᵥ x = M *ᵥ y) : x = y :=
  Matrix.mulVec_injective_of_isUnit ((Matrix.isUnit_iff_isUnit_det M).2 (isUnit_iff_ne_zero.2 hM)) h
/-- pomozno -/
theorem resi {ι : Type} [Fintype ι] [DecidableEq ι] {M : Matrix ι ι ℝ} (hM : M.det ≠ 0) (b : ι → ℝ) : ∃ x, M *ᵥ x = b :=
  ⟨M⁻¹ *ᵥ b, by rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.2 hM), Matrix.one_mulVec]⟩
/-- Splošna zveza na sponkah.
pomozno -/
theorem sponke_vse {ι : Type} [Fintype ι] [DecidableEq ι] {M : Matrix ι ι ℝ} (hM : M.det ≠ 0) (s p q : ι → ℝ) : ∃ Uth Rth : ℝ,
    (∀ I U, Sponke M s p q I U ↔ U = Uth - Rth * I) ∧ ∀ I U, Sponke M 0 p q I U ↔ U = -(Rth * I) := by
  obtain ⟨a, ha⟩ := resi hM s
  obtain ⟨b, hb⟩ := resi hM p
  have key : ∀ (c t : ι → ℝ), M *ᵥ c = t → ∀ I U, Sponke M t p q I U ↔ U = q ⬝ᵥ c - -(q ⬝ᵥ b) * I := fun c t hc I U => by
    have e : M *ᵥ (c + I • b) = t + I • p := by rw [Matrix.mulVec_add, Matrix.mulVec_smul, hc, hb]
    have f : q ⬝ᵥ (c + I • b) = q ⬝ᵥ c - -(q ⬝ᵥ b) * I := by rw [dotProduct_add, dotProduct_smul, smul_eq_mul]; ring
    constructor
    · rintro ⟨x, hx, hU⟩
      rw [hU, enolicna hM (hx.trans e.symm), f]
    · intro hU
      exact ⟨_, e, by rw [hU, f]⟩
  refine ⟨q ⬝ᵥ a, -(q ⬝ᵥ b), key a s ha, fun I U => ?_⟩
  rw [key 0 0 (Matrix.mulVec_zero M) I U, dotProduct_zero, zero_sub]

/-- pomozno -/
theorem vez {U₀ I₀ R₁ R₂ R₃ I UA U : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) : Vez U₀ I₀ R₁ R₂ R₃ I UA U ↔
    UA = U₀ * (R₂ / (R₁ + R₂)) + I₀ * (R₁ * R₂ / (R₁ + R₂)) - R₁ * R₂ / (R₁ + R₂) * I ∧ U = UA - R₃ * I := by
  constructor
  · rintro ⟨k, s⟩
    refine ⟨?_, s⟩
    field_simp at k ⊢; linarith
  · rintro ⟨k, s⟩
    refine ⟨?_, s⟩
    rw [k]; field_simp; ring
/-- pomozno -/
theorem breme {Uth Rth RL I U : ℝ} (hR : 0 < Rth) (hL : 0 < RL) : Breme Uth Rth RL I U ↔ I = Uth / (Rth + RL) ∧ U = RL * I := by
  constructor
  · rintro ⟨a, b⟩
    exact ⟨by rw [eq_div_iff (by positivity)]; linarith, b⟩
  · rintro ⟨a, b⟩
    refine ⟨?_, b⟩
    rw [b, a]; field_simp; ring
/-- pomozno -/
theorem most {U₀ R₁ R₂ R₃ R₄ I UC UD U : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (h3 : 0 < R₃) (h4 : 0 < R₄) : Most U₀ R₁ R₂ R₃ R₄ I UC UD U ↔
    UD = U₀ * (R₄ / (R₃ + R₄)) - R₃ * R₄ / (R₃ + R₄) * I ∧ UC = U₀ * (R₂ / (R₁ + R₂)) + R₁ * R₂ / (R₁ + R₂) * I ∧ U = UD - UC := by
  constructor
  · rintro ⟨a, b, c⟩
    refine ⟨?_, ?_, c⟩
    · field_simp at a ⊢; linarith
    · field_simp at b ⊢; linarith
  · rintro ⟨a, b, c⟩
    refine ⟨?_, ?_, c⟩
    · rw [a]; field_simp; ring
    · rw [b]; field_simp; ring

/-- Moč na bremenu R_L pri viru Uth, Rth. -/
noncomputable def moc (Uth Rth RL : ℝ) : ℝ := Uth ^ 2 * RL / (Rth + RL) ^ 2
/-- pomozno -/
theorem moc_breme {Uth Rth RL I U : ℝ} (hR : 0 < Rth) (hL : 0 < RL) (h : Breme Uth Rth RL I U) : U * I = moc Uth Rth RL := by
  obtain ⟨a, b⟩ := (breme hR hL).1 h
  rw [b, a, moc]; field_simp
/-- pomozno -/
theorem moc_max {Uth Rth : ℝ} (hR : 0 < Rth) : moc Uth Rth Rth = Uth ^ 2 / (4 * Rth) ∧ ∀ RL, 0 < RL → moc Uth Rth RL ≤ moc Uth Rth Rth := by
  have e : moc Uth Rth Rth = Uth ^ 2 / (4 * Rth) := by unfold moc; field_simp; norm_num
  refine ⟨e, fun RL hL => ?_⟩
  rw [e, moc, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_nonneg (sq_nonneg Uth) (sq_nonneg (Rth - RL))]
/-- pomozno -/
theorem moc_strogo {Uth Rth RL : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) (hL : 0 < RL) (h : RL ≠ Rth) : moc Uth Rth RL < moc Uth Rth Rth := by
  rw [(moc_max hR).1, moc, div_lt_div_iff₀ (by positivity) (by positivity)]
  have : 0 < Uth ^ 2 * (Rth - RL) ^ 2 := by have := sub_ne_zero.2 h.symm; positivity
  nlinarith

/-! ## Superpozicija -/
/-- Vezje M·x = Σ s_k·b_k s poljubno mnogo neodvisnimi viri s_k; y k je rešitev, ko deluje samo vir k (vsi drugi imajo vrednost 0). Vsak tok in vsaka
napetost x i je vsota prispevkov.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#superpozicija
besedilo: »**Izrek (superpozicija).** V linearnem vezju z več neodvisnimi viri je vsak tok (napetost) vsota prispevkov posameznih virov. Prispevek vira izračunamo tako, da so vsi drugi neodvisni viri izklopljeni: napetostni vir nadomestimo s kratkim stikom ($U = 0$), tokovni vir z odprtimi sponkami ($I = 0$).« -/
theorem superpozicija {ι κ : Type} [Fintype ι] [DecidableEq ι] [Fintype κ] [DecidableEq κ] {M : Matrix ι ι ℝ} (hM : M.det ≠ 0) (s : κ → ℝ) (b : κ → ι → ℝ)
    (x : ι → ℝ) (y : κ → ι → ℝ) (hx : M *ᵥ x = ∑ k, s k • b k) (hy : ∀ k, M *ᵥ y k = ∑ j, (if j = k then s j else 0) • b j) (i : ι) : x i = ∑ k, y k i := by
  have e : M *ᵥ (∑ k, y k) = ∑ k, s k • b k := by
    rw [Matrix.mulVec_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [hy k]; simp [ite_smul]
  rw [enolicna hM (hx.trans e.symm), Finset.sum_apply]
example := superpozicija (ι := Fin 1) (κ := Fin 2) (M := !![2]) (by simp) (![4, 6]) (fun _ => ![1]) (![5]) (![![2], ![3]])
  (by ext i; fin_cases i; simp [Matrix.mulVec, dotProduct]; norm_num)
  (by intro k; ext i; fin_cases i; fin_cases k <;> simp [Matrix.mulVec, dotProduct] <;> norm_num) 0

/-- Moč ni aditivna: enakost velja le, če je mešani člen 2I′I″R enak nič.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#moc-ni-aditivna
besedilo: »Superpozicija velja za tokove in napetosti, *ne pa za moč*, ker je moč kvadratna: $(I' + I'')^2 R \neq I'^2 R + I''^2 R$.« -/
theorem moc_ni_aditivna {R I₁ I₂ : ℝ} (hR : R ≠ 0) (h1 : I₁ ≠ 0) (h2 : I₂ ≠ 0) : (I₁ + I₂) ^ 2 * R ≠ I₁ ^ 2 * R + I₂ ^ 2 * R := by
  intro h
  have : I₁ * I₂ * R = 0 := by linarith
  exact mul_ne_zero (mul_ne_zero h1 h2) hR this
example := moc_ni_aditivna (R := 1) (I₁ := 2) (I₂ := 3) one_ne_zero two_ne_zero (by norm_num)

/-! ## Theveninov in Nortonov izrek -/
/-- pomozno -/
theorem det1 : (!![(2 : ℝ)] : Matrix (Fin 1) (Fin 1) ℝ).det ≠ 0 := by simp

/-- Theveninov izrek: obstajata U_Th (napetost pri I = 0) in R_Th (upornost sponk pri izklopljenih neodvisnih virih), da ima vezje pri vsakem bremenu
(poljubni zvezi B med tokom in napetostjo) iste rešitve kot vir U_Th z zaporednim R_Th.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#thevenin
besedilo: »Linearno vezje, gledano s sponk A in B, lahko nadomestimo z idealnim napetostnim virom $U_\mathrm{Th}$ in zaporednim uporom $R_\mathrm{Th}$, tako da sta za vsako breme tok in napetost na bremenu enaka kot v prvotnem vezju.« -/
theorem thevenin {ι : Type} [Fintype ι] [DecidableEq ι] {M : Matrix ι ι ℝ} (hM : M.det ≠ 0) (s p q : ι → ℝ) : ∃ Uth Rth : ℝ,
    Sponke M s p q 0 Uth ∧ (∀ I U, Sponke M 0 p q I U ↔ U = -(Rth * I)) ∧
      ∀ (B : ℝ → ℝ → Prop) (I U : ℝ), (Sponke M s p q I U ∧ B I U) ↔ (U = Uth - Rth * I ∧ B I U) := by
  obtain ⟨Uth, Rth, a, b⟩ := sponke_vse hM s p q
  exact ⟨Uth, Rth, (a 0 Uth).2 (by ring), b, fun B I U => by rw [a]⟩
example := thevenin det1 (![4]) (![-1]) (![1])

/-- Izpeljava: U′ je napetost pri I = 0, U″ napetost pri izklopljenih notranjih virih (s = 0); U = U′ + U″, U″ = −R_Th·I z istim R_Th pri vsakem I.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#izpeljava
besedilo: »**Izpeljava.** Breme nadomestimo s tokovnim virom $I$, ki vleče isti tok iz sponk. Vezje je zdaj linearno z viri vezja in virom $I$. Po superpoziciji je napetost sponk $U = U' + U''$. Del $U'$ prispevajo notranji viri pri $I = 0$; to je napetost odprtih sponk, $U' = U_\mathrm{Th}$. Del $U''$ prispeva le $I$ pri izklopljenih notranjih virih; takrat je vezje brez neodvisnih virov (upori in morebitni krmiljeni viri) in se s sponk vidi kot upornost $R_\mathrm{Th}$, zato $U'' = -R_\mathrm{Th} I$. Skupaj:« -/
theorem izpeljava {ι : Type} [Fintype ι] [DecidableEq ι] {M : Matrix ι ι ℝ} (hM : M.det ≠ 0) (s p q : ι → ℝ) : ∃ Uth Rth : ℝ, ∀ I U U' U'' : ℝ,
    Sponke M s p q I U → Sponke M s p q 0 U' → Sponke M 0 p q I U'' → U = U' + U'' ∧ U' = Uth ∧ U'' = -Rth * I := by
  obtain ⟨Uth, Rth, a, b⟩ := sponke_vse hM s p q
  refine ⟨Uth, Rth, fun I U U' U'' h1 h2 h3 => ?_⟩
  rw [(a _ _).1 h1, (a _ _).1 h2, (b _ _).1 h3]; exact ⟨by ring, by ring, by ring⟩
example := izpeljava det1 (![4]) (![-1]) (![1])

/-- Enačba sponk.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#enacba-sponk
besedilo: »$$U = U_\mathrm{Th} - R_\mathrm{Th} I.$$« -/
theorem enacba_sponk {ι : Type} [Fintype ι] [DecidableEq ι] {M : Matrix ι ι ℝ} (hM : M.det ≠ 0) (s p q : ι → ℝ) : ∃ Uth Rth : ℝ,
    Sponke M s p q 0 Uth ∧ ∀ I U, Sponke M s p q I U ↔ U = Uth - Rth * I := by
  obtain ⟨Uth, Rth, a, -⟩ := sponke_vse hM s p q
  exact ⟨Uth, Rth, (a 0 Uth).2 (by ring), a⟩
example := enacba_sponk det1 (![4]) (![-1]) (![1])

/-- Nortonov vir: tokovni vir I_N z vzporednim R; na sponkah je I_N = U/R + I. I_N je tok kratkega stika (U = 0).
pomozno -/
theorem norton_vir {Uth R : ℝ} (hR : R ≠ 0) (In : ℝ) : (∀ I U, U = Uth - R * I ↔ In = U / R + I) ↔ Uth = R * In := by
  constructor
  · intro h
    have := (h (Uth / R) 0).1 (by field_simp; ring)
    rw [this]; field_simp; ring
  · intro h I U
    rw [h, ← sub_eq_iff_eq_add, eq_div_iff hR]; constructor <;> intro e <;> linarith

/-- Nortonov izrek za splošno linearno vezje z R_Th ≠ 0: na sponkah je enako tokovnemu viru I_N z vzporednim R_Th, I_N je tok kratkega stika.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#norton
besedilo: »Isto vezje lahko nadomestimo tudi z idealnim tokovnim virom $I_\mathrm{N}$ in vzporednim uporom $R_\mathrm{N} = R_\mathrm{Th}$. Tok $I_\mathrm{N}$ je tok kratkega stika med sponkama.« -/
theorem norton {ι : Type} [Fintype ι] [DecidableEq ι] {M : Matrix ι ι ℝ} (hM : M.det ≠ 0) (s p q : ι → ℝ) {R : ℝ} (hR : R ≠ 0)
    (h0 : ∀ I U, Sponke M 0 p q I U ↔ U = -(R * I)) : ∃ In : ℝ, Sponke M s p q In 0 ∧ ∀ I U, Sponke M s p q I U ↔ In = U / R + I := by
  obtain ⟨Uth, Rth, a, b⟩ := sponke_vse hM s p q
  have e : Rth = R := by have := (h0 1 _).1 ((b 1 _).2 rfl); linarith
  subst e
  refine ⟨Uth / Rth, (a _ _).2 (by field_simp; ring), fun I U => ?_⟩
  rw [a]; exact (norton_vir hR _).2 (by field_simp) I U

/-- pomozno -/
theorem sp1 (I U : ℝ) : Sponke !![(2 : ℝ)] 0 (![-1]) (![1]) I U ↔ U = -(1 / 2 * I) := by
  constructor
  · rintro ⟨x, hx, hU⟩
    have := congrFun hx 0
    simp [Matrix.mulVec, dotProduct] at this hU
    rw [hU]; linarith
  · intro h
    refine ⟨![U], ?_, by simp [dotProduct]⟩
    ext i; fin_cases i; simp [Matrix.mulVec, dotProduct]; rw [h]; ring
example := norton det1 (![4]) (![-1]) (![1]) (R := 1 / 2) (by norm_num) sp1

/-- Zveza obeh nadomestitev: Theveninov in Nortonov vir z istim R imata iste pare (I, U) natanko pri U_Th = R_Th·I_N.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#uth-in
besedilo: »$$U_\mathrm{Th} = R_\mathrm{Th} \cdot I_\mathrm{N}.$$« -/
theorem uth_in {Uth R : ℝ} (hR : R ≠ 0) (In : ℝ) : (∀ I U, U = Uth - R * I ↔ In = U / R + I) ↔ Uth = R * In := norton_vir hR In
example := uth_in (Uth := 6) (R := 2) two_ne_zero 3

/-- Iz napetosti odprtih sponk in toka kratkega stika je R_Th = U_Th/I_N; vsaki dve količini določata tretjo (pri I_N ≠ 0 in R_Th ≠ 0;
brez neodvisnih virov je U_Th = I_N = 0 in R_Th iz teh dveh meritev ni določen).
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#dve-meritvi
besedilo: »Kadar sta $U_\mathrm{Th}$ in $I_\mathrm{N}$ različna od nič, zadostujeta katerikoli dve od treh meritev: napetost odprtih sponk, tok kratkega stika, upornost izklopljenega vezja. V laboratoriju $R_\mathrm{Th}$ pogosto dobimo kot $\frac{U_\mathrm{Th}}{I_\mathrm{N}}$, ker virov iz naprave ne moremo »izklopiti«.« -/
theorem dve_meritvi {Uth R In U₀ : ℝ} (hI : In ≠ 0) (hR : R ≠ 0) (odprte : U₀ = Uth - R * 0) (kratki : 0 = Uth - R * In) : U₀ = Uth ∧ R = U₀ / In ∧ In = U₀ / R ∧ U₀ = R * In := by
  have a : U₀ = R * In := by linarith
  exact ⟨by linarith, by rw [a]; field_simp, by rw [a]; field_simp, a⟩
example := dve_meritvi (Uth := 6) (R := 2) (In := 3) (U₀ := 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Obe poti do R_Th v splošnem linearnem vezju (krmiljeni viri so v M): iz U_Th in I_N ter s testnim virom U_t, ki pri izklopljenih neodvisnih virih
požene v vezje tok I_t (= −I). Pogoja sta I_N ≠ 0 in I_t ≠ 0; brez neodvisnih virov je U_Th = I_N = 0 in R_Th da le pot s testnim virom.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#testni-vir
besedilo: »Uporabimo eno od dveh poti: $R_\mathrm{Th} = \frac{U_\mathrm{Th}}{I_\mathrm{N}}$, ali pa izklopimo le neodvisne vire, na sponke priključimo testni vir $U_\mathrm{t}$ in izračunamo tok $I_\mathrm{t}$, ki ga ta požene v vezje; tedaj je $R_\mathrm{Th} = \frac{U_\mathrm{t}}{I_\mathrm{t}}$.« -/
theorem testni_vir {ι : Type} [Fintype ι] [DecidableEq ι] {M : Matrix ι ι ℝ} (hM : M.det ≠ 0) (s p q : ι → ℝ) {Uth In Ut It R : ℝ} (hI : In ≠ 0) (ht : It ≠ 0)
    (h0 : ∀ I U, Sponke M 0 p q I U ↔ U = -(R * I)) (hU : Sponke M s p q 0 Uth) (hN : Sponke M s p q In 0) (hT : Sponke M 0 p q (-It) Ut) :
    R = Uth / In ∧ R = Ut / It := by
  obtain ⟨V, Rth, a, b⟩ := sponke_vse hM s p q
  have e : Rth = R := by have := (h0 1 _).1 ((b 1 _).2 rfl); linarith
  subst e
  have h1 := (a _ _).1 hU; have h2 := (a _ _).1 hN; have h3 := (b _ _).1 hT
  exact ⟨by rw [eq_div_iff hI]; linarith, by rw [eq_div_iff ht]; linarith⟩

/-- pomozno -/
theorem sp2 {I U : ℝ} (h : 2 * U = 4 - I) : Sponke !![(2 : ℝ)] (![4]) (![-1]) (![1]) I U := by
  refine ⟨![U], ?_, by simp [dotProduct]⟩
  ext i; fin_cases i; simp [Matrix.mulVec, dotProduct]; linarith
example := testni_vir det1 (![4]) (![-1]) (![1]) (Uth := 2) (In := 4) (Ut := 1) (It := 2) (R := 1 / 2) (by norm_num) (by norm_num) sp1
  (sp2 (by norm_num)) (sp2 (by norm_num)) ((sp1 _ _).2 (by norm_num))

/-- Vir U₀ z uporom 4 Ω do A, od A do mase 4 Ω in krmiljeni tokovni vir g·U_A; iz sponke A teče tok I. -/
def Krmiljen (U₀ g I UA : ℝ) : Prop := (U₀ - UA) / 4 = UA / 4 + g * UA + I

/-- Primer s krmiljenim virom: U_Th, I_N, R_Th in testni vir; brez krmiljenega vira (g = 0) bi dobili 2 Ω.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#krmiljeni-primer
besedilo: »Odprte sponke: $\frac{12 - U_\mathrm{A}}{4} = \frac{U_\mathrm{A}}{4} + 0{,}25\,U_\mathrm{A}$ da $U_\mathrm{Th} = 4\,\mathrm{V}$. Kratek stik: $U_\mathrm{A} = 0$, krmiljeni vir ne vodi, $I_\mathrm{N} = \frac{12}{4} = 3\,\mathrm{A}$. Torej $R_\mathrm{Th} = \frac{4}{3}\,\Omega$. Testni vir da isto: $I_\mathrm{t} = \frac{U_\mathrm{t}}{4} + \frac{U_\mathrm{t}}{4} + 0{,}25\,U_\mathrm{t} = 0{,}75\,U_\mathrm{t}$. Kdor bi krmiljeni vir »izklopil«, bi dobil napačnih $2\,\Omega$.« -/
theorem krmiljeni : (∀ U : ℝ, (12 - U) / 4 = U / 4 + 0.25 * U ↔ U = 4) ∧ (∀ I, Krmiljen 12 0.25 I 0 ↔ I = 12 / 4) ∧ (12 / 4 : ℝ) = 3 ∧
    (∀ I U, Krmiljen 12 0.25 I U ↔ U = 4 - 4 / 3 * I) ∧ (∀ It Ut, Krmiljen 0 0.25 (-It) Ut ↔ It = Ut / 4 + Ut / 4 + 0.25 * Ut) ∧
      (∀ Ut : ℝ, Ut / 4 + Ut / 4 + 0.25 * Ut = 0.75 * Ut) ∧ (∀ It Ut, It ≠ 0 → Krmiljen 0 0.25 (-It) Ut → Ut / It = 4 / 3) ∧
        ∀ It Ut, It ≠ 0 → Krmiljen 0 0 (-It) Ut → Ut / It = 2 := by
  unfold Krmiljen
  norm_num
  refine ⟨fun U => ?_, fun I => ?_, fun I U => ?_, fun It Ut => ?_, fun Ut => by ring, fun It Ut h k => ?_, fun It Ut h k => ?_⟩
  · constructor <;> intro h <;> linarith
  · exact eq_comm
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · rw [div_eq_iff h]; linarith
  · rw [div_eq_iff h]; linarith
example := krmiljeni.2.2.2.2.2.2.1 3 4 (by norm_num) (by unfold Krmiljen; norm_num)
example := krmiljeni.2.2.2.2.2.2.2 1 2 (by norm_num) (by unfold Krmiljen; norm_num)

/-! ## Prilagoditev bremena -/
/-- pomozno -/
theorem br_je {Uth Rth RL : ℝ} (hR : 0 < Rth) (hL : 0 < RL) : Breme Uth Rth RL (Uth / (Rth + RL)) (RL * (Uth / (Rth + RL))) := (breme hR hL).2 ⟨rfl, rfl⟩

/-- Tok bremena.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#tok-bremena
besedilo: »Breme $R_\mathrm{L}$ na viru $U_\mathrm{Th}$, $R_\mathrm{Th}$ prejme tok $I = \frac{U_\mathrm{Th}}{R_\mathrm{Th} + R_\mathrm{L}}$ in moč« -/
theorem tok_bremena {Uth Rth RL I U : ℝ} (hR : 0 < Rth) (hL : 0 < RL) (h : Breme Uth Rth RL I U) : I = Uth / (Rth + RL) ∧ U * I = I ^ 2 * RL := by
  obtain ⟨a, b⟩ := (breme hR hL).1 h; exact ⟨a, by rw [b]; ring⟩
example := tok_bremena one_pos two_pos (br_je (Uth := 5) one_pos two_pos)

/-- Moč P = UI na bremenu.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#moc-bremena
besedilo: »$$P = \frac{U_\mathrm{Th}^2 R_\mathrm{L}}{(R_\mathrm{Th} + R_\mathrm{L})^2}.$$« -/
theorem moc_bremena {Uth Rth RL I U : ℝ} (hR : 0 < Rth) (hL : 0 < RL) (h : Breme Uth Rth RL I U) : U * I = Uth ^ 2 * RL / (Rth + RL) ^ 2 := moc_breme hR hL h
example := moc_bremena one_pos two_pos (br_je (Uth := 5) one_pos two_pos)

/-- Izrek o največji moči: maksimum je dosežen le pri R_L = R_Th.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#najvecja-moc
besedilo: »Moč na bremenu je največja pri $R_\mathrm{L} = R_\mathrm{Th}$ in je tedaj« -/
theorem najvecja_moc {Uth Rth : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) : (∀ RL I U Im Um, 0 < RL → Breme Uth Rth RL I U → Breme Uth Rth Rth Im Um → U * I ≤ Um * Im ∧
    (U * I = Um * Im ↔ RL = Rth)) := by
  intro RL I U Im Um hL h hm
  rw [moc_breme hR hL h, moc_breme hR hR hm]
  refine ⟨(moc_max hR).2 RL hL, fun e => ?_, fun e => by rw [e]⟩
  by_contra n; exact (moc_strogo hU hR hL n).ne e
example := najvecja_moc (Uth := 5) (Rth := 1) (by norm_num) one_pos 2 _ _ _ _ two_pos (br_je one_pos two_pos) (br_je one_pos one_pos)

/-- Največja moč.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#p-max
besedilo: »$$P_\mathrm{max} = \frac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}.$$« -/
theorem p_max {Uth Rth I U : ℝ} (hR : 0 < Rth) (h : Breme Uth Rth Rth I U) : U * I = Uth ^ 2 / (4 * Rth) ∧ ∀ RL, 0 < RL → moc Uth Rth RL ≤ Uth ^ 2 / (4 * Rth) :=
  ⟨by rw [moc_breme hR hR h, (moc_max hR).1], fun RL hL => (moc_max hR).1 ▸ (moc_max hR).2 RL hL⟩
example := p_max one_pos (br_je (Uth := 5) one_pos one_pos)

/-- pomozno -/
theorem moc_odvod {Uth Rth RL : ℝ} (hR : 0 < Rth) (hL : 0 < RL) : HasDerivAt (moc Uth Rth) (Uth ^ 2 * ((Rth + RL - 2 * RL) / (Rth + RL) ^ 3)) RL := by
  have hs : Rth + RL ≠ 0 := by positivity
  refine (((hasDerivAt_id RL).const_mul (Uth ^ 2)).div (((hasDerivAt_id RL).const_add Rth).pow 2) (pow_ne_zero 2 hs)).congr_deriv ?_
  simp only [id, Pi.pow_apply]; push_cast; field_simp
/-- pomozno -/
theorem moc_lim (Uth : ℝ) {Rth : ℝ} (hR : 0 < Rth) : Tendsto (moc Uth Rth) (𝓝[>] 0) (𝓝 0) ∧ Tendsto (moc Uth Rth) atTop (𝓝 0) := by
  constructor
  · have c : ContinuousAt (moc Uth Rth) 0 := by
      unfold moc; exact ContinuousAt.div (by fun_prop) (by fun_prop) (by positivity)
    have : moc Uth Rth 0 = 0 := by simp [moc]
    exact (this ▸ c.tendsto).mono_left nhdsWithin_le_nhds
  · have t : Tendsto (fun r : ℝ => Uth ^ 2 * r⁻¹) atTop (𝓝 0) := by simpa using (tendsto_inv_atTop_zero (𝕜 := ℝ)).const_mul (Uth ^ 2)
    refine squeeze_zero' ?_ ?_ t
    · filter_upwards [eventually_gt_atTop 0] with r hr
      unfold moc; positivity
    · filter_upwards [eventually_gt_atTop 0] with r hr
      unfold moc
      rw [← div_eq_mul_inv, div_le_div_iff₀ (by positivity) hr]
      nlinarith [mul_nonneg (sq_nonneg Uth) (mul_pos hR hr).le, mul_nonneg (sq_nonneg Uth) (sq_nonneg Rth)]

/-- Na obeh koncih je moč nič (U → 0 pri R_L → 0, I → 0 pri R_L → ∞), vmes je en sam vrh: do R_Th moč strogo raste, potem strogo pada.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#en-vrh
besedilo: »Pri $R_\mathrm{L} \to 0$ je napetost nič, pri $R_\mathrm{L} \to \infty$ tok nič; moč je nič na obeh koncih in ima vmes en sam vrh.« -/
theorem en_vrh {Uth Rth : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) : (Tendsto (fun RL => RL * (Uth / (Rth + RL))) (𝓝[>] 0) (𝓝 0) ∧ Tendsto (fun RL => Uth / (Rth + RL)) atTop (𝓝 0)) ∧
    (Tendsto (moc Uth Rth) (𝓝[>] 0) (𝓝 0) ∧ Tendsto (moc Uth Rth) atTop (𝓝 0)) ∧ StrictMonoOn (moc Uth Rth) (Set.Ioc 0 Rth) ∧ StrictAntiOn (moc Uth Rth) (Set.Ici Rth) := by
  refine ⟨⟨?_, ?_⟩, moc_lim Uth hR, ?_, ?_⟩
  · have c : ContinuousAt (fun RL => RL * (Uth / (Rth + RL))) 0 := by
      exact ContinuousAt.mul continuousAt_id (ContinuousAt.div (by fun_prop) (by fun_prop) (by positivity))
    have := c.tendsto; simp only [zero_mul] at this
    exact this.mono_left nhdsWithin_le_nhds
  · exact tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ _ tendsto_id)
  · refine strictMonoOn_of_deriv_pos (convex_Ioc 0 Rth) (fun x hx => (moc_odvod hR hx.1).continuousAt.continuousWithinAt) fun x hx => ?_
    rw [interior_Ioc] at hx
    have hx0 := hx.1; have := sub_pos.2 hx.2
    rw [(moc_odvod hR hx.1).deriv, show Rth + x - 2 * x = Rth - x by ring]; positivity
  · refine strictAntiOn_of_deriv_neg (convex_Ici Rth) (fun x hx => (moc_odvod hR (hR.trans_le hx)).continuousAt.continuousWithinAt) fun x hx => ?_
    rw [interior_Ici] at hx
    have hx0 : 0 < x := hR.trans hx; have := sub_pos.2 (Set.mem_Ioi.1 hx)
    rw [(moc_odvod hR hx0).deriv, show Uth ^ 2 * ((Rth + x - 2 * x) / (Rth + x) ^ 3) = -(Uth ^ 2 * ((x - Rth) / (Rth + x) ^ 3)) by ring]
    exact neg_neg_of_pos (by positivity)
example := en_vrh (Uth := 5) (Rth := 1) (by norm_num) one_pos

/-! ## Primer 1: delilnik za merilnik prevodnosti -/
/-- pomozno -/
theorem vez_je {U₀ I₀ R₁ R₂ R₃ I : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) : Vez U₀ I₀ R₁ R₂ R₃ I (U₀ * (R₂ / (R₁ + R₂)) + I₀ * (R₁ * R₂ / (R₁ + R₂)) - R₁ * R₂ / (R₁ + R₂) * I)
    (U₀ * (R₂ / (R₁ + R₂)) + I₀ * (R₁ * R₂ / (R₁ + R₂)) - R₁ * R₂ / (R₁ + R₂) * I - R₃ * I) := (vez h1 h2).2 ⟨rfl, rfl⟩

/-- Upornost sponk pri izklopljenih virih (U₀ = 0, I₀ = 0): napetost je −R·I pri vsakem toku. -/
def Upornost (R₁ R₂ R₃ R : ℝ) : Prop := ∀ I UA U, Vez 0 0 R₁ R₂ R₃ I UA U → U = -(R * I)
/-- pomozno -/
theorem upornost {R₁ R₂ R₃ R : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) : Upornost R₁ R₂ R₃ R ↔ R = R₁ * R₂ / (R₁ + R₂) + R₃ := by
  constructor
  · intro h
    have := h 1 _ _ (vez_je h1 h2); linarith
  · intro h I UA U k
    obtain ⟨a, b⟩ := (vez h1 h2).1 k
    rw [b, a, h]; ring

/-- Obrazci delilnika: napetost odprtih sponk, upornost pri kratko sklenjenem viru, napetost z bremenom R_L.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#obrazci-1
besedilo: »$U_\mathrm{Th} = U_0 \dfrac{R_2}{R_1 + R_2}$, $R_\mathrm{Th} = \dfrac{R_1 R_2}{R_1 + R_2}$, $U_\mathrm{L} = U_\mathrm{Th}\dfrac{R_\mathrm{L}}{R_\mathrm{Th} + R_\mathrm{L}}$« -/
theorem obrazci_1 {U₀ R₁ R₂ RL Uth Rth UA UB I UL : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (hL : 0 < RL) (odprte : Vez U₀ 0 R₁ R₂ 0 0 UA Uth) (hR : Upornost R₁ R₂ 0 Rth)
    (h : Vez U₀ 0 R₁ R₂ 0 I UB UL) (ohm : UL = RL * I) : Uth = U₀ * (R₂ / (R₁ + R₂)) ∧ Rth = R₁ * R₂ / (R₁ + R₂) ∧ UL = Uth * (RL / (Rth + RL)) := by
  have a := (vez h1 h2).1 odprte
  have r := (upornost h1 h2).1 hR
  have b := (vez h1 h2).1 h
  have u : Uth = U₀ * (R₂ / (R₁ + R₂)) := by rw [a.2, a.1]; ring
  rw [add_zero] at r
  have hr : 0 < Rth := by rw [r]; positivity
  refine ⟨u, r, ?_⟩
  have k : UL = Uth - Rth * I := by rw [b.2, b.1, u, r]; ring
  rw [((breme hr hL).1 ⟨k, ohm⟩).1] at ohm
  rw [ohm]; ring

/-- pomozno -/
theorem up_je {R₁ R₂ : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (R₃ : ℝ) : Upornost R₁ R₂ R₃ (R₁ * R₂ / (R₁ + R₂) + R₃) := (upornost h1 h2).2 rfl

/-- Elektroda R_L = 6 kΩ na delilniku 24 V, 6 kΩ, 3 kΩ. -/
abbrev Elektroda (I UL : ℝ) : Prop := Vez 24 0 6e3 3e3 0 I UL UL ∧ UL = 6e3 * I
/-- pomozno -/
theorem el_je : Elektroda 1e-3 6 := ⟨(vez (by norm_num) (by norm_num)).2 (by norm_num), by norm_num⟩
example := obrazci_1 (by norm_num) (by norm_num) (by norm_num) (vez_je (U₀ := 24) (R₁ := 6e3) (R₂ := 3e3) (by norm_num) (by norm_num)) (up_je (by norm_num) (by norm_num) 0) el_je.1 el_je.2

/-- Korak 1: odprte sponke.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#delilnik-1
besedilo: »Brez elektrode je to navaden delilnik: $U_\mathrm{Th} = 24 \cdot \frac{3}{6 + 3} = 8\,\mathrm{V}$.« -/
theorem delilnik_1 {UA U : ℝ} (h : Vez 24 0 6e3 3e3 0 0 UA U) : U = 24 * (3 / (6 + 3)) ∧ U = 8 := by
  obtain ⟨a, b⟩ := (vez (by norm_num) (by norm_num)).1 h
  rw [b, a]; norm_num
example := delilnik_1 (vez_je (by norm_num) (by norm_num))

/-- Korak 2: upornost pri kratko sklenjenem viru.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#delilnik-2
besedilo: »Vir kratko sklenemo; s sponk vidimo $R_1$ in $R_2$ vzporedno: $R_\mathrm{Th} = \frac{6 \cdot 3}{6 + 3} = 2\,\mathrm{k\Omega}$.« -/
theorem delilnik_2 (R : ℝ) : Upornost 6e3 3e3 0 R ↔ R = 6 * 3 / (6 + 3) * 1e3 ∧ (6 * 3 / (6 + 3) * 1e3 : ℝ) = 2e3 := by
  rw [upornost (by norm_num) (by norm_num)]; norm_num

/-- Korak 3: napetost na elektrodi.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#delilnik-3
besedilo: »Z elektrodo: $U_\mathrm{L} = 8 \cdot \frac{6}{2 + 6} = 6\,\mathrm{V}$.« -/
theorem delilnik_3 {I UL : ℝ} (h : Elektroda I UL) : UL = 8 * (6 / (2 + 6)) ∧ UL = 6 := by
  have a := ((vez (by norm_num) (by norm_num)).1 h.1).1
  have b := h.2
  norm_num at a b ⊢; linarith
example := delilnik_3 el_je

/-- Odgovor: elektroda delilnik obremeni.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#delilnik-odgovor
besedilo: »Odgovor: nadomestni vir je $8\,\mathrm{V}$ z $2\,\mathrm{k\Omega}$; elektroda dobi $6\,\mathrm{V}$, ne $8\,\mathrm{V}$, ker obremeni delilnik.« -/
theorem delilnik_4 {UA U R I UL : ℝ} (h : Vez 24 0 6e3 3e3 0 0 UA U) (hR : Upornost 6e3 3e3 0 R) (k : Elektroda I UL) : U = 8 ∧ R = 2e3 ∧ UL = 6 ∧ UL ≠ 8 ∧ UL < U := by
  have a := (delilnik_1 h).2; have b := (delilnik_2 R).1 hR; have c := (delilnik_3 k).2
  exact ⟨a, b.1.trans b.2, c, by rw [c]; norm_num, by rw [a, c]; norm_num⟩
example := delilnik_4 (vez_je (by norm_num) (by norm_num)) ((delilnik_2 _).2 ⟨rfl, by norm_num⟩) el_je

/-! ## Primer 2: superpozicija dveh virov -/
/-- Obrazec: U_A je vsota prispevkov, vsak je izračunan pri drugem viru z vrednostjo 0.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#obrazci-2
besedilo: »$U_\mathrm{A} = U_\mathrm{A}' + U_\mathrm{A}''$; $U_\mathrm{A}' = U_1\dfrac{R_2}{R_1 + R_2}$ (tokovni vir odprt), $U_\mathrm{A}'' = I_0 \dfrac{R_1 R_2}{R_1 + R_2}$ (napetostni vir kratko sklenjen)« -/
theorem obrazci_2 {U₁ I₀ R₁ R₂ UA UA' UA'' a b c : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (h : Vez U₁ I₀ R₁ R₂ 0 0 UA a) (h' : Vez U₁ 0 R₁ R₂ 0 0 UA' b) (h'' : Vez 0 I₀ R₁ R₂ 0 0 UA'' c) :
    UA = UA' + UA'' ∧ UA' = U₁ * (R₂ / (R₁ + R₂)) ∧ UA'' = I₀ * (R₁ * R₂ / (R₁ + R₂)) := by
  rw [((vez h1 h2).1 h).1, ((vez h1 h2).1 h').1, ((vez h1 h2).1 h'').1]
  exact ⟨by ring, by ring, by ring⟩
example := obrazci_2 (U₁ := 12) (I₀ := 2) (R₁ := 4) (R₂ := 6) (by norm_num) (by norm_num) (vez_je (by norm_num) (by norm_num)) (vez_je (by norm_num) (by norm_num))
  (vez_je (by norm_num) (by norm_num))

/-- Korak 1: samo U₁.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#celica-1
besedilo: »Samo $U_1$, tokovni vir odprt: delilnik, $U_\mathrm{A}' = 12 \cdot \frac{6}{10} = 7{,}2\,\mathrm{V}$.« -/
theorem celica_1 {UA U : ℝ} (h : Vez 12 0 4 6 0 0 UA U) : UA = 12 * (6 / 10) ∧ UA = 7.2 := by rw [((vez (by norm_num) (by norm_num)).1 h).1]; norm_num
example := celica_1 (vez_je (by norm_num) (by norm_num))

/-- Korak 2: samo I₀; upornost pri izklopljenih virih je 2,4 Ω.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#celica-2
besedilo: »Samo $I_0$, napetostni vir kratko sklenjen: $R_1$ in $R_2$ sta vzporedna, $\frac{4 \cdot 6}{4 + 6} = 2{,}4\,\Omega$, zato $U_\mathrm{A}'' = 2 \cdot 2{,}4 = 4{,}8\,\mathrm{V}$.« -/
theorem celica_2 {UA U R : ℝ} (h : Vez 0 2 4 6 0 0 UA U) (hR : Upornost 4 6 0 R) : R = 4 * 6 / (4 + 6) ∧ R = 2.4 ∧ UA = 2 * 2.4 ∧ UA = 4.8 := by
  rw [((vez (by norm_num) (by norm_num)).1 h).1, (upornost (by norm_num) (by norm_num)).1 hR]; norm_num
example := celica_2 (vez_je (by norm_num) (by norm_num)) (up_je (by norm_num) (by norm_num) 0)

/-- Korak 3: vsota prispevkov je potencial v vezju z obema viroma.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#celica-3
besedilo: »Vsota: $U_\mathrm{A} = 7{,}2 + 4{,}8 = 12\,\mathrm{V}$.« -/
theorem celica_3 {UA UA' UA'' a b c : ℝ} (h : Vez 12 2 4 6 0 0 UA a) (h' : Vez 12 0 4 6 0 0 UA' b) (h'' : Vez 0 2 4 6 0 0 UA'' c) :
    UA = UA' + UA'' ∧ UA' + UA'' = 7.2 + 4.8 ∧ UA = 12 := by
  rw [((vez (by norm_num) (by norm_num)).1 h).1, ((vez (by norm_num) (by norm_num)).1 h').1, ((vez (by norm_num) (by norm_num)).1 h'').1]; norm_num
example := celica_3 (vez_je (by norm_num) (by norm_num)) (vez_je (by norm_num) (by norm_num)) (vez_je (by norm_num) (by norm_num))

/-- Korak 4: tokovi v A pri U_A = 12 V.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#celica-4
besedilo: »Preizkus s Kirchhoffovim tokovnim zakonom v A: iz $R_1$ priteče $\frac{12 - 12}{4} = 0\,\mathrm{A}$, iz vira $2\,\mathrm{A}$, skozi $R_2$ odteče $\frac{12}{6} = 2\,\mathrm{A}$. Drži.« -/
theorem celica_4 {UA U : ℝ} (h : Vez 12 2 4 6 0 0 UA U) : (12 - UA) / 4 = (12 - 12) / 4 ∧ (12 - UA) / 4 = 0 ∧ UA / 6 = 12 / 6 ∧ UA / 6 = 2 ∧ (12 - UA) / 4 + 2 = UA / 6 := by
  rw [((vez (by norm_num) (by norm_num)).1 h).1]; norm_num
example := celica_4 (vez_je (by norm_num) (by norm_num))

/-- Odgovor: tok skozi celico je nič, tok pretvornika 2 A je enak toku skozi R₂.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#celica-odgovor
besedilo: »Odgovor: $U_\mathrm{A} = 12\,\mathrm{V}$. Zanimivo: tok skozi gorivno celico je ravno nič, ker pretvornik sam pokrije porabo upora $R_2$.« -/
theorem celica_5 {UA U : ℝ} (h : Vez 12 2 4 6 0 0 UA U) : UA = 12 ∧ (12 - UA) / 4 = 0 ∧ UA / 6 = 2 := by
  have k := celica_4 h
  exact ⟨by rw [((vez (by norm_num) (by norm_num)).1 h).1]; norm_num, k.2.1, k.2.2.2.1⟩
example := celica_5 (vez_je (by norm_num) (by norm_num))

/-! ## Primer 3: prilagoditev in izkoristek -/
/-- Vezje iz primera 3: U₁ = 12 V, I₀ = 2 A, R₁ = 4 Ω, R₂ = 6 Ω, R₃ = 3,6 Ω. -/
abbrev Crp (I UA U : ℝ) : Prop := Vez 12 2 4 6 3.6 I UA U
/-- pomozno -/
theorem crp {I UA U : ℝ} : Crp I UA U ↔ UA = 12 - 2.4 * I ∧ U = 12 - 6 * I := by
  rw [Crp, vez (by norm_num) (by norm_num)]
  constructor
  · rintro ⟨a, b⟩; norm_num at a b ⊢; constructor <;> linarith
  · rintro ⟨a, b⟩; norm_num at a b ⊢; constructor <;> linarith
/-- Izkoristek vezja: moč bremena / moč obeh virov (celica 12 V s tokom (12 − U_A)/4, tokovni vir 2 A pri napetosti U_A). -/
noncomputable def izk (I UA U : ℝ) : ℝ := U * I / (12 * ((12 - UA) / 4) + 2 * UA)

/-- Obrazci: največja moč pri R_L = R_Th in Nortonov tok (tok pri U = 0).
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#obrazci-3
besedilo: »$R_\mathrm{L} = R_\mathrm{Th}$, $P_\mathrm{max} = \dfrac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}$, $I_\mathrm{N} = \dfrac{U_\mathrm{Th}}{R_\mathrm{Th}}$« -/
theorem obrazci_3 {Uth Rth In : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) (hN : 0 = Uth - Rth * In) :
    (∀ RL, 0 < RL → (moc Uth Rth RL = Uth ^ 2 / (4 * Rth) ↔ RL = Rth)) ∧ (∀ RL, 0 < RL → moc Uth Rth RL ≤ Uth ^ 2 / (4 * Rth)) ∧ In = Uth / Rth := by
  have m := moc_max (Uth := Uth) hR
  refine ⟨fun RL hL => ⟨fun e => ?_, fun e => by rw [e, m.1]⟩, fun RL hL => m.1 ▸ m.2 RL hL, by rw [eq_div_iff hR.ne']; linarith⟩
  by_contra n; have := moc_strogo hU hR hL n; rw [e, m.1] at this; exact lt_irrefl _ this
example := obrazci_3 (Uth := 12) (Rth := 6) (In := 2) (by norm_num) (by norm_num) (by norm_num)

/-- Korak 1: pri odprtih sponkah skozi R₃ ne teče tok.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#crpalka-1
besedilo: »Odprte sponke: skozi $R_3$ ne teče tok, zato je $U_\mathrm{Th} = U_\mathrm{A} = 12\,\mathrm{V}$ iz Primera 2.« -/
theorem crpalka_1 {UA U : ℝ} (h : Crp 0 UA U) : U = UA ∧ UA = 12 := by obtain ⟨a, b⟩ := crp.1 h; rw [a, b]; norm_num
example := crpalka_1 (crp.2 ⟨rfl, rfl⟩)

/-- Korak 2.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#crpalka-2
besedilo: »Izklopimo vira ($U_1$ kratek stik, $I_0$ odprt). S sponk vidimo $R_3$ zaporedno z $R_1 \parallel R_2$: $R_\mathrm{Th} = 2{,}4 + 3{,}6 = 6\,\Omega$.« -/
theorem crpalka_2 {R R₁₂ : ℝ} (h : Upornost 4 6 3.6 R) (h' : Upornost 4 6 0 R₁₂) : R = R₁₂ + 3.6 ∧ R₁₂ = 2.4 ∧ R = 6 := by
  rw [(upornost (by norm_num) (by norm_num)).1 h, (upornost (by norm_num) (by norm_num)).1 h']; norm_num
example := crpalka_2 (up_je (by norm_num) (by norm_num) _) (up_je (by norm_num) (by norm_num) _)

/-- Korak 3: tok kratkega stika.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#crpalka-3
besedilo: »Nortonov tok: $I_\mathrm{N} = \frac{12}{6} = 2\,\mathrm{A}$.« -/
theorem crpalka_3 {I UA : ℝ} (h : Crp I UA 0) : I = 12 / 6 ∧ I = 2 := by obtain ⟨-, b⟩ := crp.1 h; constructor <;> linarith
example := crpalka_3 (I := 2) (crp.2 ⟨rfl, by norm_num⟩)

/-- pomozno -/
theorem crp_moc {RL I UA U : ℝ} (hL : 0 < RL) (h : Crp I UA U) (ohm : U = RL * I) : U * I = moc 12 6 RL := moc_breme (by norm_num) hL ⟨(crp.1 h).2, ohm⟩
/-- pomozno -/
theorem crp_je : Crp 1 9.6 6 := crp.2 (by norm_num)

/-- Korak 4: moč črpalke je pri vsakem R_L največ 6 W, enaka 6 W natanko pri R_L = 6 Ω.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#crpalka-4
besedilo: »Največja moč pri $R_\mathrm{L} = 6\,\Omega$: $P_\mathrm{max} = \frac{12^2}{4 \cdot 6} = 6\,\mathrm{W}$.« -/
theorem crpalka_4 {RL I UA U : ℝ} (hL : 0 < RL) (h : Crp I UA U) (ohm : U = RL * I) : U * I ≤ 12 ^ 2 / (4 * 6) ∧ (12 ^ 2 / (4 * 6) : ℝ) = 6 ∧ (U * I = 6 ↔ RL = 6) := by
  rw [crp_moc hL h ohm]
  have k := obrazci_3 (Uth := 12) (Rth := 6) (In := 2) (by norm_num) (by norm_num) (by norm_num)
  have e := k.1 RL hL
  rw [show (12 ^ 2 / (4 * 6) : ℝ) = 6 by norm_num] at e
  exact ⟨k.2.1 RL hL, by norm_num, e⟩
example := crpalka_4 (RL := 6) (by norm_num) crp_je (by norm_num)

/-- pomozno -/
theorem crp6 {I UA U : ℝ} (h : Crp I UA U) (ohm : U = 6 * I) : I = 1 ∧ U = 6 ∧ UA = 9.6 := by
  obtain ⟨a, b⟩ := crp.1 h
  have i : I = 1 := by linarith
  rw [a, ohm, i]; norm_num

/-- Korak 5: prvotno vezje z bremenom 6 Ω.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#crpalka-5
besedilo: »Za izkoristek se vrnemo v prvotno vezje. Tok bremena je $I_\mathrm{L} = \frac{12}{12} = 1\,\mathrm{A}$, napetost na bremenu $6\,\mathrm{V}$, zato $U_\mathrm{A} = 6 + 3{,}6 \cdot 1 = 9{,}6\,\mathrm{V}$.« -/
theorem crpalka_5 {I UA U : ℝ} (h : Crp I UA U) (ohm : U = 6 * I) : I = 12 / 12 ∧ I = 1 ∧ U = 6 ∧ UA = 6 + 3.6 * 1 ∧ UA = 9.6 := by
  obtain ⟨a, b, c⟩ := crp6 h ohm; rw [a, b, c]; norm_num
example := crpalka_5 crp_je (by norm_num)

/-- Korak 6: moči obeh virov.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#crpalka-6
besedilo: »Gorivna celica daje tok $\frac{12 - 9{,}6}{4} = 0{,}6\,\mathrm{A}$ in moč $12 \cdot 0{,}6 = 7{,}2\,\mathrm{W}$. Tokovni vir daje $2 \cdot 9{,}6 = 19{,}2\,\mathrm{W}$. Skupaj $26{,}4\,\mathrm{W}$.« -/
theorem crpalka_6 {I UA U : ℝ} (h : Crp I UA U) (ohm : U = 6 * I) : (12 - UA) / 4 = (12 - 9.6) / 4 ∧ (12 - UA) / 4 = 0.6 ∧ 12 * ((12 - UA) / 4) = 7.2 ∧
    2 * UA = 2 * 9.6 ∧ 2 * UA = 19.2 ∧ 12 * ((12 - UA) / 4) + 2 * UA = 26.4 := by
  rw [(crp6 h ohm).2.2]; norm_num
example := crpalka_6 crp_je (by norm_num)

/-- Korak 7: preizkus v A.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#crpalka-7
besedilo: »Preizkus v A: priteče $0{,}6 + 2 = 2{,}6\,\mathrm{A}$, odteče $\frac{9{,}6}{6} + 1 = 2{,}6\,\mathrm{A}$. Drži.« -/
theorem crpalka_7 {I UA U : ℝ} (h : Crp I UA U) (ohm : U = 6 * I) : (12 - UA) / 4 + 2 = 0.6 + 2 ∧ (0.6 + 2 : ℝ) = 2.6 ∧ UA / 6 + I = 9.6 / 6 + 1 ∧ (9.6 / 6 + 1 : ℝ) = 2.6 := by
  rw [(crp6 h ohm).2.2, (crp6 h ohm).1]; norm_num
example := crpalka_7 crp_je (by norm_num)

/-- Korak 8.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#crpalka-8
besedilo: »Izkoristek: $\eta = \frac{6}{26{,}4} \approx 0{,}227$.« -/
theorem crpalka_8 {I UA U : ℝ} (h : Crp I UA U) (ohm : U = 6 * I) : izk I UA U = 6 / 26.4 ∧ |izk I UA U - 0.227| < 0.0005 := by
  obtain ⟨a, b, c⟩ := crp6 h ohm
  have e : izk I UA U = 6 / 26.4 := by rw [izk, a, b, c]; norm_num
  exact ⟨e, by rw [e]; apply med <;> norm_num⟩
example := crpalka_8 crp_je (by norm_num)

/-- Odgovor.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#crpalka-odgovor
besedilo: »Odgovor: $U_\mathrm{Th} = 12\,\mathrm{V}$, $R_\mathrm{Th} = 6\,\Omega$, $I_\mathrm{N} = 2\,\mathrm{A}$; največja moč $6\,\mathrm{W}$ pri $R_\mathrm{L} = 6\,\Omega$; izkoristek prvotnega vezja je le okoli $23\,\%$, ne $50\,\%$.« -/
theorem crpalka_9 {UA₀ U₀ R In UAn RL I UA U : ℝ} (h₀ : Crp 0 UA₀ U₀) (hR : Upornost 4 6 3.6 R) (hN : Crp In UAn 0) (hL : 0 < RL) (h : Crp I UA U) (ohm : U = RL * I) :
    U₀ = 12 ∧ R = 6 ∧ In = 2 ∧ (U * I ≤ 6 ∧ (U * I = 6 ↔ RL = 6)) ∧ (RL = 6 → |izk I UA U - 0.23| < 0.005 ∧ izk I UA U ≠ 0.50) := by
  have k := crpalka_4 hL h ohm
  refine ⟨(crpalka_1 h₀).1.trans (crpalka_1 h₀).2, ?_, (crpalka_3 hN).2, ⟨k.2.1 ▸ k.1, k.2.2⟩, fun e => ?_⟩
  · rw [(upornost (by norm_num) (by norm_num)).1 hR]; norm_num
  · rw [(crpalka_8 h (e ▸ ohm)).1]
    exact ⟨by apply med <;> norm_num, by norm_num⟩
example := (crpalka_9 (crp.2 ⟨rfl, rfl⟩) (up_je (by norm_num) (by norm_num) _) (In := 2) (crp.2 ⟨rfl, by norm_num⟩) (RL := 6) (by norm_num) crp_je (by norm_num)).2.2.2.2 rfl

/-! ## Primer 4: grelec -/
/-- Vezje iz uvoda: 12 V, R₁ = 4 Ω, R₂ = 12 Ω, R₃ = 2 Ω. -/
abbrev Gr (I UA U : ℝ) : Prop := Vez 12 0 4 12 2 I UA U
/-- pomozno -/
theorem gr {I UA U : ℝ} (h : Gr I UA U) : U = 9 - 5 * I ∧ UA = 9 - 3 * I := by
  obtain ⟨a, b⟩ := (vez (by norm_num) (by norm_num)).1 h
  norm_num at a b; constructor <;> linarith
/-- pomozno -/
theorem gr_je (I : ℝ) : Gr I (9 - 3 * I) (9 - 3 * I - 2 * I) := (vez (by norm_num) (by norm_num)).2 ⟨by norm_num, rfl⟩
/-- pomozno -/
theorem gr_moc {RL I UA U : ℝ} (hL : 0 < RL) (h : Gr I UA U) (ohm : U = RL * I) : U * I = moc 9 5 RL := moc_breme (by norm_num) hL ⟨(gr h).1, ohm⟩

/-- Obrazec: največja moč natanko pri R_L = R_Th.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#obrazci-4
besedilo: »$R_\mathrm{L} = R_\mathrm{Th}$, $P_\mathrm{max} = \dfrac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}$« -/
theorem obrazci_4 {Uth Rth RL : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) (hL : 0 < RL) : ((∀ r, 0 < r → moc Uth Rth r ≤ moc Uth Rth RL) ↔ RL = Rth) ∧ moc Uth Rth Rth = Uth ^ 2 / (4 * Rth) := by
  refine ⟨⟨fun h => ?_, fun e => by rw [e]; exact (moc_max hR).2⟩, (moc_max hR).1⟩
  by_contra n; exact absurd (h Rth hR) (not_le.2 (moc_strogo hU hR hL n))
example := obrazci_4 (Uth := 9) (Rth := 5) (RL := 2) (by norm_num) (by norm_num) two_pos

/-- Korak 1: odprte sponke, skozi R₃ ne teče tok (U = U_A).
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#grelec-1
besedilo: »Odprte sponke: $U_\mathrm{Th} = 12 \cdot \frac{12}{4 + 12} = 9\,\mathrm{V}$, ker skozi $R_3$ ne teče tok.« -/
theorem grelec_1 {UA U : ℝ} (h : Gr 0 UA U) : U = UA ∧ U = 12 * (12 / (4 + 12)) ∧ U = 9 := by obtain ⟨a, b⟩ := gr h; rw [a, b]; norm_num
example := grelec_1 (gr_je 0)

/-- Korak 2.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#grelec-2
besedilo: »Vir kratko sklenjen: $R_\mathrm{Th} = \frac{4 \cdot 12}{4 + 12} + 2 = 5\,\Omega$.« -/
theorem grelec_2 (R : ℝ) : Upornost 4 12 2 R ↔ R = 4 * 12 / (4 + 12) + 2 ∧ (4 * 12 / (4 + 12) + 2 : ℝ) = 5 := by
  rw [upornost (by norm_num) (by norm_num)]; norm_num

/-- Rešitev uvodne naloge: največja moč pri 5 Ω, pri 2 Ω in 10 Ω manjša.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#grelec-3
besedilo: »$R_\mathrm{L} = 5\,\Omega$ in $P_\mathrm{max} = \frac{9^2}{4 \cdot 5} = 4{,}05\,\mathrm{W}$. Pri $2\,\Omega$ je $P = \left(\frac{9}{7}\right)^2 \cdot 2 \approx 3{,}31\,\mathrm{W}$, pri $10\,\Omega$ je $P = \left(\frac{9}{15}\right)^2 \cdot 10 = 3{,}6\,\mathrm{W}$. Oboje manj, kot napove izrek.« -/
theorem grelec_3 {RL I UA U : ℝ} (hL : 0 < RL) (h : Gr I UA U) (ohm : U = RL * I) : (U * I ≤ 9 ^ 2 / (4 * 5) ∧ (U * I = 9 ^ 2 / (4 * 5) ↔ RL = 5)) ∧ (9 ^ 2 / (4 * 5) : ℝ) = 4.05 ∧
    (RL = 2 → U * I = (9 / 7) ^ 2 * 2 ∧ |U * I - 3.31| < 0.005 ∧ U * I < 4.05) ∧ (RL = 10 → U * I = (9 / 15) ^ 2 * 10 ∧ U * I = 3.6 ∧ U * I < 4.05) := by
  have k := obrazci_3 (Uth := 9) (Rth := 5) (In := 9 / 5) (by norm_num) (by norm_num) (by norm_num)
  rw [gr_moc hL h ohm]
  refine ⟨⟨k.2.1 RL hL, k.1 RL hL⟩, by norm_num, fun e => ?_, fun e => ?_⟩
  · rw [e, show moc 9 5 2 = (9 / 7) ^ 2 * 2 by unfold moc; norm_num]
    exact ⟨rfl, by apply med <;> norm_num, by norm_num⟩
  · rw [e, show moc 9 5 10 = (9 / 15) ^ 2 * 10 by unfold moc; norm_num]
    exact ⟨rfl, by norm_num, by norm_num⟩
example := (grelec_3 (RL := 2) (by norm_num) (gr_je (9 / 7)) (by norm_num)).2.2.1 rfl
example := (grelec_3 (RL := 10) (by norm_num) (gr_je (9 / 15)) (by norm_num)).2.2.2 rfl

/-! ## Povzetek -/
/-- Norton: na sponkah I_N = U/R_Th + I, I_N je tok kratkega stika in U_Th = R_Th·I_N.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#povzetek-norton
besedilo: »Norton: tokovni vir $I_\mathrm{N}$ (tok kratkega stika) z vzporednim $R_\mathrm{Th}$; $U_\mathrm{Th} = R_\mathrm{Th} I_\mathrm{N}$.« -/
theorem povzetek_norton {ι : Type} [Fintype ι] [DecidableEq ι] {M : Matrix ι ι ℝ} (hM : M.det ≠ 0) (s p q : ι → ℝ) {R : ℝ} (hR : R ≠ 0)
    (h0 : ∀ I U, Sponke M 0 p q I U ↔ U = -(R * I)) : ∃ In Uth : ℝ, Sponke M s p q In 0 ∧ Sponke M s p q 0 Uth ∧ (∀ I U, Sponke M s p q I U ↔ In = U / R + I) ∧ Uth = R * In := by
  obtain ⟨In, a, b⟩ := norton hM s p q hR h0
  exact ⟨In, R * In, a, (b _ _).2 (by field_simp; ring), b, rfl⟩
example := povzetek_norton det1 (![4]) (![-1]) (![1]) (R := 1 / 2) (by norm_num) sp1

/-- pomozno -/
theorem izk_th {Uth Rth I U : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) (h : Breme Uth Rth Rth I U) : Uth * I = 2 * (Uth ^ 2 / (4 * Rth)) ∧ U * I / (Uth * I) = 1 / 2 := by
  obtain ⟨a, b⟩ := (breme hR hR).1 h
  constructor
  · rw [a]; field_simp; norm_num
  · rw [b, a]; field_simp; norm_num
/-- Največja moč pri R_L = R_Th; izkoristek nadomestnega vira je tedaj 1/2, prvotnega vezja iz primera 3 pa ne.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#povzetek-moc
besedilo: »Največja moč na bremenu pri $R_\mathrm{L} = R_\mathrm{Th}$, $P_\mathrm{max} = \frac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}$; izkoristek $50\,\%$ velja samo za nadomestni vir« -/
theorem povzetek_moc {Uth Rth RL I U : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) (hL : 0 < RL) (h : Breme Uth Rth Rth I U) :
    ((∀ r, 0 < r → moc Uth Rth r ≤ moc Uth Rth RL) ↔ RL = Rth) ∧ U * I = Uth ^ 2 / (4 * Rth) ∧ U * I / (Uth * I) = 0.50 ∧
      ∀ I UA U, Crp I UA U → U = 6 * I → izk I UA U < 0.25 := by
  refine ⟨(obrazci_4 hU hR hL).1, (p_max hR h).1, by rw [(izk_th hU hR h).2]; norm_num, fun I UA U k o => ?_⟩
  rw [(crpalka_8 k o).1]; norm_num
example := (povzetek_moc (Uth := 5) (Rth := 1) (by norm_num) one_pos two_pos (br_je one_pos one_pos)).2.2.2 _ _ _ crp_je (by norm_num)

/-- Izpeljava iz superpozicije: prispevek notranjih virov (I = 0) plus prispevek toka I (viri izklopljeni).
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#izpit-izpeljava
besedilo: »$U = U_\mathrm{Th} - R_\mathrm{Th} I$ iz superpozicije;« -/
theorem izpit_izpeljava {ι : Type} [Fintype ι] {M : Matrix ι ι ℝ} (s p q : ι → ℝ) {Uth Rth : ℝ} (h0 : Sponke M s p q 0 Uth)
    (hR : ∀ I U, Sponke M 0 p q I U ↔ U = -(Rth * I)) {I U : ℝ} (h : Sponke M s p q I U) : U = Uth - Rth * I := by
  obtain ⟨x, hx, hU⟩ := h
  obtain ⟨y, hy, hV⟩ := h0
  have k : Sponke M 0 p q I (U - Uth) := ⟨x - y, by rw [Matrix.mulVec_sub, hx, hy]; simp, by rw [hU, hV, dotProduct_sub]⟩
  have := (hR _ _).1 k; linarith
example := izpit_izpeljava (![4]) (![-1]) (![1]) (sp2 (I := 0) (U := 2) (by norm_num)) sp1 (sp2 (I := 2) (U := 1) (by norm_num))

/-! ## Naloga 1: mostič -/
/-- Most iz naloge: 10 V, R₁ = R₂ = R₃ = 1 kΩ, R₄ = 1,5 kΩ. -/
abbrev M1 (I UC UD U : ℝ) : Prop := Most 10 1e3 1e3 1e3 1.5e3 I UC UD U
/-- pomozno -/
theorem m1 {I UC UD U : ℝ} : M1 I UC UD U ↔ UD = 6 - 600 * I ∧ UC = 5 + 500 * I ∧ U = 1 - 1100 * I := by
  rw [M1, most (by norm_num) (by norm_num) (by norm_num) (by norm_num)]
  constructor
  · rintro ⟨a, b, c⟩; norm_num at a b; exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨a, b, c⟩; norm_num; exact ⟨by linarith, by linarith, by linarith⟩
/-- pomozno -/
theorem m1_je (I : ℝ) : M1 I (5 + 500 * I) (6 - 600 * I) (1 - 1100 * I) := m1.2 ⟨rfl, rfl, rfl⟩
/-- pomozno -/
theorem m1_moc {RL I UC UD U : ℝ} (hL : 0 < RL) (h : M1 I UC UD U) (ohm : U = RL * I) : U * I = moc 1 1100 RL := moc_breme (by norm_num) hL ⟨(m1.1 h).2.2, ohm⟩

/-- Korak 1: odprte sponke.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#most-1
besedilo: »Odprte sponke: $U_\mathrm{D} = 10 \cdot \frac{1{,}5}{2{,}5} = 6\,\mathrm{V}$ in $U_\mathrm{C} = 10 \cdot \frac{1}{2} = 5\,\mathrm{V}$, zato $U_\mathrm{Th} = 6 - 5 = 1\,\mathrm{V}$.« -/
theorem most_1 {UC UD U : ℝ} (h : M1 0 UC UD U) : UD = 10 * (1.5 / 2.5) ∧ UD = 6 ∧ UC = 10 * (1 / 2) ∧ UC = 5 ∧ U = 6 - 5 ∧ U = 1 := by
  obtain ⟨a, b, c⟩ := m1.1 h; rw [a, b, c]; norm_num
example := most_1 (m1_je 0)

/-- Korak 2: pri U₀ = 0 je potencial C (tok I priteče) 500 Ω·I, potencial D (tok I odteče) −600 Ω·I glede na skupno vozlišče.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#most-2
besedilo: »Vir kratko sklenemo: zgornje in spodnje vozlišče postaneta eno. Od C do tega vozlišča sta $R_1$ in $R_2$ vzporedna ($500\,\Omega$), od D sta $R_3$ in $R_4$ vzporedna ($\frac{1000 \cdot 1500}{2500} = 600\,\Omega$).« -/
theorem most_2 {I UC UD U : ℝ} (h : Most 0 1e3 1e3 1e3 1.5e3 I UC UD U) : (UC = 1e3 * 1e3 / (1e3 + 1e3) * I ∧ UC = 500 * I) ∧
    (UD = -(1000 * 1500 / 2500 * I) ∧ (1000 * 1500 / 2500 : ℝ) = 600) := by
  obtain ⟨a, b, -⟩ := (most (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 h
  norm_num at a b ⊢; exact ⟨b, a⟩

/-- pomozno -/
theorem m0_je (I : ℝ) : Most 0 1e3 1e3 1e3 1.5e3 I (500 * I) (-(600 * I)) (-(1100 * I)) :=
  (most (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num; ring)
example := most_2 (m0_je 1)

/-- Korak 3.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#most-3
besedilo: »Ti dve upornosti sta zaporedni: $R_\mathrm{Th} = 500 + 600 = 1100\,\Omega$.« -/
theorem most_3 (R : ℝ) : (∀ I UC UD U, Most 0 1e3 1e3 1e3 1.5e3 I UC UD U → U = -(R * I)) ↔ R = 500 + 600 ∧ (500 + 600 : ℝ) = 1100 := by
  constructor
  · intro h
    have := h 1 _ _ _ (m0_je 1); norm_num at this ⊢; linarith
  · rintro ⟨e, -⟩ I UC UD U h
    obtain ⟨⟨-, a⟩, b, c⟩ := most_2 h
    rw [h.sponke, a, b, c, e]; ring

/-- Korak 4: tok kratkega stika.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#most-4
besedilo: »Nortonov tok: $I_\mathrm{N} = \frac{1}{1100}\,\mathrm{A} \approx 0{,}909\,\mathrm{mA}$.« -/
theorem most_4 {I UC UD : ℝ} (h : M1 I UC UD 0) : I = 1 / 1100 ∧ |I - 0.909e-3| < 0.0005e-3 := by
  have e : I = 1 / 1100 := by have := (m1.1 h).2.2; linarith
  exact ⟨e, by rw [e]; apply med <;> norm_num⟩
example := most_4 (I := 1 / 1100) (m1.2 ⟨rfl, rfl, by norm_num⟩)

/-- pomozno -/
theorem oj_U {I UC UD U : ℝ} (h : M1 I UC UD U) (ohm : U = 10e3 * I) : U = 1 * (10000 / (1100 + 10000)) := by
  have := (m1.1 h).2.2; norm_num at ohm ⊢; linarith
/-- pomozno -/
theorem oj_je : M1 (1 / 11100) (5 + 500 * (1 / 11100)) (6 - 600 * (1 / 11100)) (10e3 * (1 / 11100)) := m1.2 ⟨rfl, rfl, by norm_num⟩
/-- Korak 5: ojačevalnik z vhodno upornostjo 10 kΩ; primanjkljaj glede na odprte sponke je na desetino zaokroženo 10 %.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#most-5
besedilo: »Ojačevalnik: $U_\mathrm{L} = 1 \cdot \frac{10000}{1100 + 10000} \approx 0{,}901\,\mathrm{V}$, torej okoli $10\,\%$ manj od napetosti odprtih sponk.« -/
theorem most_5 {I UC UD U : ℝ} (h : M1 I UC UD U) (ohm : U = 10e3 * I) : U = 1 * (10000 / (1100 + 10000)) ∧ |U - 0.901| < 0.0005 ∧ |(1 - U) / 1 - 0.10| < 0.005 := by
  have e := oj_U h ohm
  refine ⟨e, ?_, ?_⟩ <;> rw [e] <;> apply med <;> norm_num
example := most_5 oj_je rfl

/-- Korak 6: največja moč.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#most-6
besedilo: »Največja moč pri $R_\mathrm{L} = 1100\,\Omega$: $P_\mathrm{max} = \frac{1}{4 \cdot 1100}\,\mathrm{W} \approx 0{,}227\,\mathrm{mW}$.« -/
theorem most_6 {RL I UC UD U : ℝ} (hL : 0 < RL) (h : M1 I UC UD U) (ohm : U = RL * I) : U * I ≤ 1 / (4 * 1100) ∧ (U * I = 1 / (4 * 1100) ↔ RL = 1100) ∧
    |(1 / (4 * 1100) : ℝ) - 0.227e-3| < 0.0005e-3 := by
  have k := obrazci_3 (Uth := 1) (Rth := 1100) (In := 1 / 1100) (by norm_num) (by norm_num) (by norm_num)
  rw [m1_moc hL h ohm]
  rw [one_pow] at k
  exact ⟨k.2.1 RL hL, k.1 RL hL, by apply med <;> norm_num⟩
example := most_6 (RL := 10e3) (by norm_num) oj_je rfl

/-- Odgovor.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#most-odgovor
besedilo: »Odgovor: $U_\mathrm{Th} = 1\,\mathrm{V}$ (D pozitivnejša od C), $R_\mathrm{Th} = 1{,}1\,\mathrm{k\Omega}$, $I_\mathrm{N} \approx 0{,}91\,\mathrm{mA}$; ojačevalnik pokaže okoli $0{,}90\,\mathrm{V}$; največja moč je okoli $0{,}23\,\mathrm{mW}$.« -/
theorem most_7 {UC₀ UD₀ U₀ In UCn UDn R I UC UD U : ℝ} (h₀ : M1 0 UC₀ UD₀ U₀) (hR : ∀ I UC UD U, Most 0 1e3 1e3 1e3 1.5e3 I UC UD U → U = -(R * I)) (hN : M1 In UCn UDn 0)
    (h : M1 I UC UD U) (ohm : U = 10e3 * I) : (U₀ = 1 ∧ UC₀ < UD₀) ∧ R = 1.1e3 ∧ |In - 0.91e-3| < 0.005e-3 ∧ |U - 0.90| < 0.005 ∧
      (∀ RL I UC UD U, 0 < RL → M1 I UC UD U → U = RL * I → U * I ≤ 1 / (4 * 1100)) ∧ |(1 / (4 * 1100) : ℝ) - 0.23e-3| < 0.005e-3 := by
  have k := most_1 h₀
  have r := (most_3 R).1 hR
  refine ⟨⟨k.2.2.2.2.2, by rw [k.2.1, k.2.2.2.1]; norm_num⟩, by rw [r.1]; norm_num, ?_, ?_, fun RL I UC UD U a b c => (most_6 a b c).1, by apply med <;> norm_num⟩
  · rw [(most_4 hN).1]; apply med <;> norm_num
  · rw [oj_U h ohm]; apply med <;> norm_num
example := (most_7 (m1_je 0) ((most_3 _).2 ⟨rfl, by norm_num⟩) (In := 1 / 1100) (m1.2 ⟨rfl, rfl, by norm_num⟩) oj_je rfl).2.2.2.2.1 (10e3) _ _ _ _ (by norm_num) oj_je rfl

/-! ## Naloga 2: dokaz izreka o največji moči -/
/-- Korak 1.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#dokaz-1
besedilo: »Moč na bremenu: $P(R_\mathrm{L}) = \dfrac{U_\mathrm{Th}^2 R_\mathrm{L}}{(R_\mathrm{Th} + R_\mathrm{L})^2}$.« -/
theorem dokaz_1 {Uth Rth RL I U : ℝ} (hR : 0 < Rth) (hL : 0 < RL) (h : Breme Uth Rth RL I U) : U * I = moc Uth Rth RL ∧ moc Uth Rth RL = Uth ^ 2 * RL / (Rth + RL) ^ 2 :=
  ⟨moc_breme hR hL h, rfl⟩
example := dokaz_1 one_pos two_pos (br_je (Uth := 5) one_pos two_pos)

/-- Korak 2: odvod moči.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#dokaz-2
besedilo: »Odvod po pravilu za kvocient: $P'(R_\mathrm{L}) = U_\mathrm{Th}^2 \dfrac{(R_\mathrm{Th} + R_\mathrm{L}) - 2R_\mathrm{L}}{(R_\mathrm{Th} + R_\mathrm{L})^3} = U_\mathrm{Th}^2 \dfrac{R_\mathrm{Th} - R_\mathrm{L}}{(R_\mathrm{Th} + R_\mathrm{L})^3}$.« -/
theorem dokaz_2 {Uth Rth RL : ℝ} (hR : 0 < Rth) (hL : 0 < RL) : HasDerivAt (fun r => Uth ^ 2 * r / (Rth + r) ^ 2) (Uth ^ 2 * ((Rth + RL - 2 * RL) / (Rth + RL) ^ 3)) RL ∧
    Uth ^ 2 * ((Rth + RL - 2 * RL) / (Rth + RL) ^ 3) = Uth ^ 2 * ((Rth - RL) / (Rth + RL) ^ 3) := ⟨moc_odvod hR hL, by congr 2; ring⟩
example := dokaz_2 (Uth := 5) one_pos two_pos

/-- Korak 3: ničla in predznak odvoda, zato globalni maksimum na (0, ∞).
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#dokaz-3
besedilo: »Odvod je nič samo pri $R_\mathrm{L} = R_\mathrm{Th}$. Za $R_\mathrm{L} < R_\mathrm{Th}$ je pozitiven (moč raste), za $R_\mathrm{L} > R_\mathrm{Th}$ negativen (moč pada). Zato je tam globalni maksimum na $(0, \infty)$.« -/
theorem dokaz_3 {Uth Rth : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) : (∀ RL, 0 < RL → (deriv (moc Uth Rth) RL = 0 ↔ RL = Rth) ∧ (RL < Rth → 0 < deriv (moc Uth Rth) RL) ∧
    (Rth < RL → deriv (moc Uth Rth) RL < 0)) ∧ StrictMonoOn (moc Uth Rth) (Set.Ioc 0 Rth) ∧ StrictAntiOn (moc Uth Rth) (Set.Ici Rth) ∧ IsMaxOn (moc Uth Rth) (Set.Ioi 0) Rth := by
  refine ⟨fun RL hL => ?_, (en_vrh hU hR).2.2.1, (en_vrh hU hR).2.2.2, fun r hr => (moc_max hR).2 r hr⟩
  have c : 0 < Uth ^ 2 / (Rth + RL) ^ 3 := by positivity
  rw [(moc_odvod hR hL).deriv, show Uth ^ 2 * ((Rth + RL - 2 * RL) / (Rth + RL) ^ 3) = Uth ^ 2 / (Rth + RL) ^ 3 * (Rth - RL) by ring]
  refine ⟨?_, fun h => mul_pos c (sub_pos.2 h), fun h => mul_neg_of_pos_of_neg c (sub_neg.2 h)⟩
  rw [mul_eq_zero, or_iff_right c.ne', sub_eq_zero, eq_comm]
example := ((dokaz_3 (Uth := 5) (by norm_num) one_pos).1 2 two_pos).2.2 (by norm_num)
example := ((dokaz_3 (Uth := 5) (by norm_num) two_pos).1 1 one_pos).2.1 (by norm_num)

/-- Korak 4.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#dokaz-4
besedilo: »Vstavimo: $P_\mathrm{max} = \dfrac{U_\mathrm{Th}^2 R_\mathrm{Th}}{4R_\mathrm{Th}^2} = \dfrac{U_\mathrm{Th}^2}{4R_\mathrm{Th}}$.« -/
theorem dokaz_4 {Uth Rth : ℝ} (hR : 0 < Rth) : moc Uth Rth Rth = Uth ^ 2 * Rth / (4 * Rth ^ 2) ∧ Uth ^ 2 * Rth / (4 * Rth ^ 2) = Uth ^ 2 / (4 * Rth) := by
  have b : Uth ^ 2 * Rth / (4 * Rth ^ 2) = Uth ^ 2 / (4 * Rth) := by field_simp
  exact ⟨by rw [(moc_max hR).1, b], b⟩
example := dokaz_4 (Uth := 5) one_pos

/-- Korak 5: skozi R_Th in R_L teče isti tok, moči se delita kot upornosti; pri R_L = R_Th vir odda 2P_max, izkoristek je 1/2.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#dokaz-5
besedilo: »Skozi $R_\mathrm{Th}$ in $R_\mathrm{L}$ teče isti tok, zato se moči delita kot upornosti. Pri $R_\mathrm{L} = R_\mathrm{Th}$ sta enaki, vir odda $2P_\mathrm{max}$ in izkoristek je $\frac{1}{2}$.« -/
theorem dokaz_5 {Uth Rth : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) : (∀ RL I U, 0 < RL → Breme Uth Rth RL I U → I ^ 2 * Rth / (U * I) = Rth / RL ∧ Uth * I = I ^ 2 * Rth + U * I) ∧
    ∀ I U, Breme Uth Rth Rth I U → I ^ 2 * Rth = U * I ∧ Uth * I = 2 * (Uth ^ 2 / (4 * Rth)) ∧ U * I / (Uth * I) = 1 / 2 := by
  refine ⟨fun RL I U hL h => ⟨?_, by have := h.vir; rw [this]; ring⟩, fun I U h => ⟨by rw [h.ohm]; ring, izk_th hU hR h⟩⟩
  have i : I ≠ 0 := by rw [((breme hR hL).1 h).1]; positivity
  rw [h.ohm]; field_simp
example := (dokaz_5 (Uth := 5) (by norm_num) one_pos).1 2 _ _ two_pos (br_je one_pos two_pos)
example := (dokaz_5 (Uth := 5) (by norm_num) one_pos).2 _ _ (br_je one_pos one_pos)

/-! ## Na sliki in bolj natančno -/
/-- Premica vira v ravnini (I, U): odseka na oseh, naklon, presečišče z bremenom; ploščina pravokotnika pod točko premice U·I je največja na sredini.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#premica-vira
besedilo: »Premica seka os $U$ pri $U_\mathrm{Th}$ (odprte sponke, $I = 0$) in os $I$ pri $I_\mathrm{N}$ (kratek stik, $U = 0$). Njen naklon je $-R_\mathrm{Th}$. Breme je premica $U = R_\mathrm{L} I$ skozi izhodišče; delovna točka je presečišče. Moč je ploščina pravokotnika pod delovno točko. Ta je največja, ko je delovna točka na sredini premice vira: tam je $U = \frac{U_\mathrm{Th}}{2}$ in $I = \frac{I_\mathrm{N}}{2}$.« -/
theorem premica {Uth Rth In : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) (hN : In = Uth / Rth) : ((Uth - Rth * 0 = Uth) ∧ ∀ I, Uth - Rth * I = 0 ↔ I = In) ∧
    (∀ I, HasDerivAt (fun I => Uth - Rth * I) (-Rth) I) ∧ (∀ RL, 0 < RL → ∃! T : ℝ × ℝ, T.2 = Uth - Rth * T.1 ∧ T.2 = RL * T.1) ∧
      (∀ I, (Uth - Rth * I) * I ≤ Uth / 2 * (In / 2) ∧ ((Uth - Rth * I) * I = Uth / 2 * (In / 2) ↔ I = In / 2)) ∧ Uth - Rth * (In / 2) = Uth / 2 := by
  have e : ∀ I, Uth / 2 * (In / 2) - (Uth - Rth * I) * I = Rth * (I - In / 2) ^ 2 := fun I => by rw [hN]; field_simp; ring
  refine ⟨⟨by ring, fun I => ?_⟩, fun I => ?_, fun RL hL => ?_, fun I => ⟨?_, ?_⟩, by rw [hN]; field_simp; ring⟩
  · rw [hN, eq_div_iff hR.ne']; constructor <;> intro h <;> linarith
  · simpa using ((hasDerivAt_id I).const_mul Rth).const_sub Uth
  · refine ⟨(Uth / (Rth + RL), RL * (Uth / (Rth + RL))), ⟨(br_je hR hL).vir, rfl⟩, fun T hT => ?_⟩
    obtain ⟨a, b⟩ := (breme hR hL).1 ⟨hT.1, hT.2⟩
    exact Prod.ext a (by rw [b, a])
  · have := e I; have : 0 ≤ Rth * (I - In / 2) ^ 2 := by positivity
    linarith
  · have k := e I
    constructor
    · intro h
      rw [h, sub_self, zero_eq_mul, or_iff_right hR.ne', sq_eq_zero_iff, sub_eq_zero] at k; exact k
    · intro h
      rw [h, sub_self] at k; rw [h]; linarith
example := (premica (Uth := 6) (Rth := 2) (In := 3) (by norm_num) two_pos (by norm_num)).2.2.1 1 one_pos

/-- Izmenični tok: delovna moč bremena R + jX je |I|²R, I = U/(Z_Th + Z_L) s kompleksnimi kazalci (efektivne vrednosti). Največja je pri konjugirani
impedanci; jalovi del se tedaj izniči in ostane U²/(4R_Th).
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#konjugirana-impedanca
besedilo: »Največjo delovno moč dobi breme s konjugirano impedanco, $\underline{Z}_\mathrm{L} = R_\mathrm{Th} - \mathrm{j}X_\mathrm{Th}$: jalovi del se izniči« -/
theorem konjugirana {Uth : ℂ} {Rth Xth : ℝ} (hR : 0 < Rth) : (∀ R X : ℝ, 0 < R → ‖Uth / ((Rth + Xth * Complex.I) + (R + X * Complex.I))‖ ^ 2 * R ≤
    ‖Uth / ((Rth + Xth * Complex.I) + (Rth - Xth * Complex.I))‖ ^ 2 * Rth) ∧ ((Rth + Xth * Complex.I) + (Rth - Xth * Complex.I) : ℂ).im = 0 ∧
      ‖Uth / ((Rth + Xth * Complex.I) + (Rth - Xth * Complex.I))‖ ^ 2 * Rth = ‖Uth‖ ^ 2 / (4 * Rth) := by
  have n : ∀ R X : ℝ, ‖((Rth + Xth * Complex.I) + (R + X * Complex.I) : ℂ)‖ ^ 2 = (Rth + R) ^ 2 + (Xth + X) ^ 2 := fun R X => by
    rw [← Complex.normSq_eq_norm_sq, show ((Rth + Xth * Complex.I) + (R + X * Complex.I) : ℂ) = ((Rth + R : ℝ) : ℂ) + ((Xth + X : ℝ) : ℂ) * Complex.I by push_cast; ring,
      Complex.normSq_add_mul_I]
  have m : ‖Uth / ((Rth + Xth * Complex.I) + (Rth - Xth * Complex.I))‖ ^ 2 * Rth = ‖Uth‖ ^ 2 / (4 * Rth) := by
    have := n Rth (-Xth)
    rw [show ((Rth : ℂ) + Xth * Complex.I + (Rth - Xth * Complex.I)) = (Rth + Xth * Complex.I) + (Rth + ((-Xth : ℝ) : ℂ) * Complex.I) by push_cast; ring, norm_div, div_pow, this]
    rw [add_neg_cancel]; field_simp; ring
  refine ⟨fun R X h => ?_, by simp, m⟩
  rw [m, norm_div, div_pow, n, div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_nonneg (sq_nonneg ‖Uth‖) (sq_nonneg (Rth - R)), mul_nonneg (mul_nonneg (sq_nonneg ‖Uth‖) (sq_nonneg (Xth + X))) hR.le]
example := (konjugirana (Uth := 3) (Rth := 1) (Xth := 2) one_pos).1 2 1 two_pos

/-! ## Preveri se -/
/-- Tabela vira 6 V, 2 Ω: U = 6 − 2I (tok I vleče poljubno breme).
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#tabela-vira
besedilo: »$U = 6 - 2I$: pri $1\,\mathrm{A}$ je $4\,\mathrm{V}$, pri $3\,\mathrm{A}$ (kratek stik) $0\,\mathrm{V}$.« -/
theorem tabela {RL I U : ℝ} (h : Breme 6 2 RL I U) : U = 6 - 2 * I ∧ (I = 1 → U = 4) ∧ (I = 3 → U = 0) := by
  have e : U = 6 - 2 * I := h.vir
  exact ⟨e, fun i => by rw [e, i]; norm_num, fun i => by rw [e, i]; norm_num⟩
example := (tabela (RL := 4) (I := 1) ⟨by norm_num, rfl⟩).2.1 rfl
example := (tabela (RL := 0) (I := 3) ⟨by norm_num, rfl⟩).2.2 rfl

/-- pomozno -/
theorem mikro {Uth I U : ℝ} (hU : Uth ≠ 0) (h : Breme Uth 1e6 10e6 I U) : U / Uth = 10 / (1 + 10) := by
  obtain ⟨a, b⟩ := (breme (by norm_num) (by norm_num)).1 h
  rw [b, a]; field_simp; norm_num
/-- Mikroelektroda 1 MΩ in voltmeter 10 MΩ: izmeri 10/11 prave napetosti.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#mikroelektroda
besedilo: »$\frac{10}{1 + 10} \approx 0{,}91$.« -/
theorem mikroelektroda {Uth I U : ℝ} (hU : Uth ≠ 0) (h : Breme Uth 1e6 10e6 I U) : U / Uth = 10 / (1 + 10) ∧ |U / Uth - 0.91| < 0.005 := by
  rw [mikro hU h]; exact ⟨rfl, by apply med <;> norm_num⟩
example := mikroelektroda (Uth := 5) (by norm_num) (br_je (by norm_num) (by norm_num))

/-- Napačno razmerje 1/10 namesto delilnika R_L/(R_Th + R_L).
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#napacno-razmerje
besedilo: »To je razmerje $\frac{1}{10}$; delilnik pa da $\frac{R_\mathrm{L}}{R_\mathrm{Th} + R_\mathrm{L}}$.« -/
theorem napacno_razmerje {Uth Rth RL I U : ℝ} (hU : Uth ≠ 0) (hR : 0 < Rth) (hL : 0 < RL) (h : Breme Uth Rth RL I U) : U / Uth = RL / (Rth + RL) ∧
    (Rth = 1e6 → RL = 10e6 → Rth / RL = 1 / 10 ∧ U / Uth ≠ 1 / 10) := by
  obtain ⟨a, b⟩ := (breme hR hL).1 h
  refine ⟨by rw [b, a]; field_simp, fun r l => ⟨by rw [r, l]; norm_num, ?_⟩⟩
  subst r; subst l; rw [mikro hU h]; norm_num
example := (napacno_razmerje (Uth := 5) (Rth := 1e6) (RL := 10e6) (by norm_num) (by norm_num) (by norm_num) (br_je (by norm_num) (by norm_num))).2 rfl rfl

/-- Mešani člen 2I′I″R je razlika med močjo vsote in vsoto moči.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#mesani-clen
besedilo: »Mešani člen $2I'I''R$ manjka, če seštevaš moči. Najprej seštej tokove.« -/
theorem mesani_clen (I₁ I₂ R : ℝ) : (I₁ + I₂) ^ 2 * R - (I₁ ^ 2 * R + I₂ ^ 2 * R) = 2 * I₁ * I₂ * R := by ring

/-- Napačno: količnik R_Th/I_N da 40, prava napetost je R_Th·I_N = 10.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#napacen-kolicnik
besedilo: »To je $\frac{R_\mathrm{Th}}{I_\mathrm{N}}$. Velja $U_\mathrm{Th} = R_\mathrm{Th} I_\mathrm{N}$.« -/
theorem napacen_kolicnik {Uth In R : ℝ} (hR : R = 20) (hI : In = 0.5) (h : ∀ I U, U = Uth - R * I ↔ In = U / R + I) : R / In = 40 ∧ Uth = R * In ∧ Uth ≠ R / In := by
  have e := (norton_vir (by rw [hR]; norm_num) In).1 h
  exact ⟨by rw [hR, hI]; norm_num, e, by rw [e, hR, hI]; norm_num⟩
example := napacen_kolicnik (Uth := 20 * 0.5) rfl rfl ((norton_vir (by norm_num) _).2 rfl)

/-- Nortonov vir 0,5 A, 20 Ω je enak Theveninovemu 10 V, 20 Ω.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#norton-10v
besedilo: »$U_\mathrm{Th} = 20 \cdot 0{,}5 = 10\,\mathrm{V}$.« -/
theorem norton_10 (Uth : ℝ) : (∀ I U : ℝ, U = Uth - 20 * I ↔ 0.5 = U / 20 + I) ↔ Uth = 20 * 0.5 ∧ (20 * 0.5 : ℝ) = 10 := by
  rw [norton_vir (by norm_num)]; norm_num

/-- pomozno -/
theorem celica {Uth Rth : ℝ} (odprte : 0.8 = Uth - Rth * 0) (kratki : 0 = Uth - Rth * 0.004) : Uth = 0.8 ∧ Rth = 200 := by
  constructor
  · linarith
  · norm_num at *; linarith

/-- Napačnih 100 Ω: pri prilagojenem bremenu sta napetost in tok oba polovična.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#napacnih-100
besedilo: »To je $\frac{0{,}4}{0{,}004}$: pri prilagojenem bremenu je napetost res polovica $U_\mathrm{Th}$, a tudi tok je le polovica $I_\mathrm{N}$, zato $R_\mathrm{L} = \frac{0{,}4}{0{,}002} = 200\,\Omega$.« -/
theorem napacnih_100 {Uth Rth I U : ℝ} (odprte : 0.8 = Uth - Rth * 0) (kratki : 0 = Uth - Rth * 0.004) (h : Breme Uth Rth Rth I U) :
    (0.4 / 0.004 : ℝ) = 100 ∧ (U = Uth / 2 ∧ U = 0.4) ∧ (I = 0.004 / 2 ∧ I = 0.002) ∧ Rth = 0.4 / 0.002 ∧ Rth = 200 ∧ Rth ≠ 100 := by
  obtain ⟨a, b⟩ := celica odprte kratki
  subst a; subst b
  obtain ⟨i, u⟩ := (breme (by norm_num) (by norm_num)).1 h
  rw [i] at u; rw [i, u]; norm_num
example := napacnih_100 (Uth := 0.8) (Rth := 200) (by norm_num) (by norm_num) (br_je (by norm_num) (by norm_num))

/-- Tok 4 namesto 0,004 da napačnih 0,2.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#miliamperi
besedilo: »Tok si vstavil v miliamperih: $\frac{0{,}8}{4} = 0{,}2$. V amperih je $\frac{0{,}8}{0{,}004} = 200\,\Omega$.« -/
theorem miliamperi {Uth Rth : ℝ} (odprte : 0.8 = Uth - Rth * 0) (kratki : 0 = Uth - Rth * 0.004) : (0.8 / 4 : ℝ) = 0.2 ∧ Rth = 0.8 / 0.004 ∧ Rth = 200 ∧ Rth ≠ 0.8 / 4 := by
  rw [(celica odprte kratki).2]; norm_num
example := miliamperi (Uth := 0.8) (Rth := 200) (by norm_num) (by norm_num)

/-- Mikrobna gorivna celica: R_Th = 200 Ω, največja moč 0,8 mW, dosežena natanko pri R_L = 200 Ω.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#celica-200
besedilo: »$R_\mathrm{Th} = \frac{0{,}8}{0{,}004} = 200\,\Omega$ in $P_\mathrm{max} = \frac{0{,}8^2}{4 \cdot 200} = 0{,}8\,\mathrm{mW}$.« -/
theorem celica_200 {Uth Rth RL I U : ℝ} (odprte : 0.8 = Uth - Rth * 0) (kratki : 0 = Uth - Rth * 0.004) (hL : 0 < RL) (h : Breme Uth Rth RL I U) :
    Rth = 0.8 / 0.004 ∧ Rth = 200 ∧ U * I ≤ 0.8 ^ 2 / (4 * 200) ∧ (0.8 ^ 2 / (4 * 200) : ℝ) = 0.8e-3 ∧ (U * I = 0.8 ^ 2 / (4 * 200) ↔ RL = 200) := by
  obtain ⟨a, b⟩ := celica odprte kratki
  subst a; subst b
  have k := obrazci_3 (Uth := 0.8) (Rth := 200) (In := 0.004) (by norm_num) (by norm_num) (by norm_num)
  rw [moc_breme (by norm_num) hL h]
  exact ⟨by norm_num, rfl, k.2.1 RL hL, by norm_num, k.1 RL hL⟩
example := celica_200 (Uth := 0.8) (Rth := 200) (RL := 100) (by norm_num) (by norm_num) (by norm_num) (br_je (by norm_num) (by norm_num))

/-- Pri kratkem stiku (R_L = 0) je napetost nič in moč nič, čeprav je tok največji.
trditev: UNI-ULFE-OE1/theveninov-in-nortonov-nadomestni-vir#kratki-stik
besedilo: »Pri kratkem stiku je napetost nič in je moč tudi nič.« -/
theorem kratki_stik {Uth Rth I U : ℝ} (hU : 0 < Uth) (hR : 0 < Rth) (h : Breme Uth Rth 0 I U) : U = 0 ∧ U * I = 0 ∧ ∀ RL I' U', 0 < RL → Breme Uth Rth RL I' U' → I' < I := by
  have u : U = 0 := by rw [h.ohm, zero_mul]
  refine ⟨u, by rw [u, zero_mul], fun RL I' U' hL k => ?_⟩
  have i : I = Uth / Rth := by have := h.vir; rw [eq_div_iff hR.ne']; linarith
  rw [i, ((breme hR hL).1 k).1]
  exact div_lt_div_of_pos_left hU hR (by linarith)
example := (kratki_stik (Uth := 6) (Rth := 2) (I := 3) (by norm_num) two_pos ⟨by norm_num, rfl⟩).2.2 1 _ _ one_pos (br_je two_pos one_pos)

end Evklid.Lekcije.UNI_ULFE_OE1.TheveninovInNortonovNadomestniVir
