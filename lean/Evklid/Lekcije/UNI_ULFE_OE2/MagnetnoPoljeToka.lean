/-
vir: content/lessons/UNI-ULFE-OE2/magnetno-polje-toka.md
sha256: fd751f9649520b04fe3b3a0f89e777743dc9e67f2db97c6cd37b7522ca9e8427
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene (mm, mT, µT so potence 10); vektorji so v ℝ³ (`Fin 3 → ℝ`),
`norma` je dolžina. Biot-Savartov zakon s superpozicijo je definicija polja tanke žice: prispevek kosa dl v točki na zveznici r je
μ₀I/(4π)·(dl × r̂)/r² (`prisp`), polje je integral prispevkov po komponentah (`biot`). Dolg raven vodnik (`Dolg`) je limita odseka od −L do L,
ko L → ∞. Amperov zakon je za poljubno sklenjeno pot okoli ravnih vzporednih vodnikov dokazan (`krivuljni`, `vod`; `Obhod … n` pove, da je
pot sklenjena, gladka, vodnika se ne dotakne in ga obkroži n-krat, zapisana v polarnih koordinatah okoli vodnika), pri debelem vodniku,
toroidu in kablu pa je predpostavka za krožnice okoli osi, z osno simetrijo polja (`Osno`; objeti tok je tokovna gostota krat skupna ploščina).
μ₀ = 4π·10⁻⁷ (`mu0`). »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta za nezaokroženo vrednost.
Ni v Leanu: da zakona veljata (izkustvo), Amperov zakon za tokove poljubne oblike, pravilo desne roke kot kretnja, tabela tipičnih polj, kompasi,
silnice kot risba, polje v železu, zakaj Amperov zakon pri zanki ne zadošča, primerjava z elektrostatiko, Helmholtzov par, predpisane meje,
tokovne klešče; enote; besedila nalog (podatki so v predpostavkah izrekov); seznam »Za izpit« kot navodilo (izpeljave same so dokazane).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFE_OE2.MagnetnoPoljeToka

open Real Matrix Filter

/-! ## Količine in zakona -/

/-- Indukcijska konstanta. -/
noncomputable def mu0 : ℝ := 4 * π * 10 ^ (-7 : ℤ)
/-- Dolžina vektorja. -/
noncomputable def norma (a : Fin 3 → ℝ) : ℝ := √(a ⬝ᵥ a)
/-- φ je kot med vektorjema a in b. -/
def Kot (a b : Fin 3 → ℝ) (φ : ℝ) : Prop := 0 ≤ φ ∧ φ ≤ π ∧ a ⬝ᵥ b = norma a * norma b * cos φ
/-- Biot-Savartov zakon: prispevek kosa dl s tokom I; r je vektor od kosa do točke. -/
noncomputable def prisp (I : ℝ) (dl r : Fin 3 → ℝ) : Fin 3 → ℝ := (mu0 * I / (4 * π)) • ((norma r ^ 2)⁻¹ • (dl ⨯₃ ((norma r)⁻¹ • r)))
/-- Superpozicija: komponenta i polja žice γ (γ' je njen odvod, s₀ ≤ s ≤ s₁) v točki P. -/
noncomputable def biot (I : ℝ) (γ γ' : ℝ → Fin 3 → ℝ) (P : Fin 3 → ℝ) (s₀ s₁ : ℝ) (i : Fin 3) : ℝ := ∫ s in s₀..s₁, prisp I (γ' s) (P - γ s) i
/-- Polje ravnega odseka na osi x od x₁ do x₂ v točki (0, a, 0), komponenta z. -/
noncomputable def odsek (I a x₁ x₂ : ℝ) : ℝ := biot I (fun x => ![x, 0, 0]) (fun _ => ![1, 0, 0]) ![0, a, 0] x₁ x₂ 2
/-- Polje dolgega ravnega vodnika na razdalji a: limita odsekov od −L do L. -/
def Dolg (I a B : ℝ) : Prop := Tendsto (fun L => odsek I a (-L) L) atTop (nhds B)
/-- Krožnica s polmerom R in njen odvod. -/
noncomputable def krog (R φ : ℝ) : Fin 3 → ℝ := ![R * cos φ, R * sin φ, 0]
/-- Odvod poti krog po kotu. -/
noncomputable def krog' (R φ : ℝ) : Fin 3 → ℝ := ![-(R * sin φ), R * cos φ, 0]
/-- Polje N enakih krožnih ovojev na osi pri z, komponenta vzdolž osi. -/
noncomputable def ovoji (N : ℕ) (I R z : ℝ) : ℝ := ∑ _k : Fin N, biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2
/-- Polje ravnega vodnika s tokom I (pravokotno na ravnino, skozi točko (p, q)) v ravnini: velikost μ₀I/(2πr), tangentno na krožnice. -/
noncomputable def vod (p q I x y : ℝ) : ℝ × ℝ :=
  (mu0 * I / (2 * π) * (-(y - q) / ((x - p) ^ 2 + (y - q) ^ 2)), mu0 * I / (2 * π) * ((x - p) / ((x - p) ^ 2 + (y - q) ^ 2)))
/-- Krivuljni integral ravninskega polja F po poti (x(t), y(t)), 0 ≤ t ≤ 1. -/
noncomputable def krivuljni (F : ℝ → ℝ → ℝ × ℝ) (x y : ℝ → ℝ) : ℝ := ∫ t in (0 : ℝ)..1, ((F (x t) (y t)).1 * deriv x t + (F (x t) (y t)).2 * deriv y t)
/-- Sklenjena gladka pot, ki se točke (p, q) ne dotakne in jo obkroži n-krat. -/
def Obhod (p q : ℝ) (x y : ℝ → ℝ) (n : ℤ) : Prop := ∃ r θ : ℝ → ℝ, ContDiff ℝ 1 r ∧ ContDiff ℝ 1 θ ∧ (∀ t, 0 < r t) ∧
  (∀ t, x t = p + r t * cos (θ t) ∧ y t = q + r t * sin (θ t)) ∧ r 1 = r 0 ∧ θ 1 = θ 0 + 2 * π * n
/-- Krožni integral ravninskega polja po krožnici s polmerom r okoli osi. -/
noncomputable def poKrogu (F : ℝ → ℝ → ℝ × ℝ) (r : ℝ) : ℝ :=
  ∫ φ in (0 : ℝ)..(2 * π), ((F (r * cos φ) (r * sin φ)).1 * (-(r * sin φ)) + (F (r * cos φ) (r * sin φ)).2 * (r * cos φ))
/-- Osno simetrično polje: na razdalji r velikosti b(r) in tangentno na krožnico. -/
noncomputable def krozno (b : ℝ → ℝ) (x y : ℝ) : ℝ × ℝ := (b √(x ^ 2 + y ^ 2) * (-y / √(x ^ 2 + y ^ 2)), b √(x ^ 2 + y ^ 2) * (x / √(x ^ 2 + y ^ 2)))
/-- Amperov zakon za krožnice okoli osi; J(r) je objeti tok. -/
def Osno (J b : ℝ → ℝ) : Prop := ∀ r, 0 < r → poKrogu (krozno b) r = mu0 * J r
/-- Objeti tok pri debelem vodniku: gostota I/(πR²) krat skupna ploščina krogov s polmeroma r in R. -/
noncomputable def jValj (I R r : ℝ) : ℝ := I / (π * R ^ 2) * (π * min r R ^ 2)
/-- Objeti tok pri kablu: notranji vodnik s polmerom a, povratni tok v cevi od b do c. -/
noncomputable def jKabel (I a b c r : ℝ) : ℝ := jValj I a r - I / (π * c ^ 2 - π * b ^ 2) * (π * min r c ^ 2 - π * min r b ^ 2)
/-- Objeti tok pri toroidu med polmeroma r₁ in r₂: v obroču N vodnikov, zunaj še N povratnih. -/
noncomputable def jToroid (N : ℕ) (I r₁ r₂ r : ℝ) : ℝ := if r < r₁ then 0 else if r ≤ r₂ then ∑ _k : Fin N, I else ∑ _k : Fin N, I + ∑ _k : Fin N, -I

/-! ## Pomožni izreki -/

/-- pomozno -/
theorem mu0_pos : 0 < mu0 := by unfold mu0; positivity
/-- pomozno -/
theorem kon : mu0 / (2 * π) = 2 * 10 ^ (-7 : ℤ) := by have := pi_ne_zero; unfold mu0; field_simp; norm_num
/-- pomozno -/
theorem kon2 (I r : ℝ) : mu0 * I / (2 * π * r) = 2 * 10 ^ (-7 : ℤ) * I / r := by rw [← kon]; field_simp
/-- pomozno -/
theorem dot3 (a b : Fin 3 → ℝ) : a ⬝ᵥ b = a 0 * b 0 + a 1 * b 1 + a 2 * b 2 := by simp [dotProduct, Fin.sum_univ_three]
/-- pomozno -/
theorem norma3 (x y z : ℝ) : norma ![x, y, z] = √(x ^ 2 + y ^ 2 + z ^ 2) := by rw [norma, dot3]; congr 1; simp; ring
/-- pomozno -/
theorem norma_nn (a : Fin 3 → ℝ) : 0 ≤ norma a := Real.sqrt_nonneg _
/-- pomozno -/
theorem norma_sq (a : Fin 3 → ℝ) : norma a ^ 2 = a ⬝ᵥ a := Real.sq_sqrt (by
  rw [dot3]; nlinarith [mul_self_nonneg (a 0), mul_self_nonneg (a 1), mul_self_nonneg (a 2)])
/-- pomozno -/
theorem norma_smul (c : ℝ) (a : Fin 3 → ℝ) : norma (c • a) = |c| * norma a := by
  unfold norma
  rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← sq, Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq_eq_abs]
/-- pomozno -/
theorem koren {x y : ℝ} (hy : 0 ≤ y) (h : x = y ^ 2) : √x = y := by rw [h, Real.sqrt_sq hy]
/-- pomozno -/
theorem norma_cross {a b : Fin 3 → ℝ} {θ : ℝ} (h : Kot a b θ) : norma (a ⨯₃ b) = norma a * norma b * sin θ := by
  obtain ⟨h0, hp, hd⟩ := h
  have hs := sin_nonneg_of_nonneg_of_le_pi h0 hp
  have hsq : (a ⨯₃ b) ⬝ᵥ (a ⨯₃ b) = (norma a * norma b * sin θ) ^ 2 := by
    rw [cross_dot_cross, dotProduct_comm b a, hd, ← norma_sq a, ← norma_sq b]
    linear_combination (norma a ^ 2 * norma b ^ 2) * (-sin_sq_add_cos_sq θ)
  rw [norma, hsq]; exact Real.sqrt_sq (mul_nonneg (mul_nonneg (norma_nn a) (norma_nn b)) hs)
/-- pomozno -/
theorem prisp_eq (I : ℝ) (dl r : Fin 3 → ℝ) : prisp I dl r = (mu0 * I / (4 * π) / norma r ^ 3) • (dl ⨯₃ r) := by
  rw [prisp, map_smul, smul_smul, smul_smul]; congr 1; ring
/-- pomozno -/
theorem pot32 {x : ℝ} (hx : 0 ≤ x) : x ^ (3 / 2 : ℝ) = √x ^ 3 := by
  rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul hx]; norm_num
/-- pomozno -/
theorem raste (c t : ℝ) : HasDerivAt (fun t => c * t) c t := by simpa using (hasDerivAt_id t).const_mul c
/-- pomozno -/
theorem odsek_f (I a x : ℝ) : prisp I ![1, 0, 0] (![0, a, 0] - ![x, 0, 0]) 2 = mu0 * I / (4 * π) * (a / √(x ^ 2 + a ^ 2) ^ 3) := by
  rw [show (![0, a, 0] - ![x, 0, 0] : Fin 3 → ℝ) = ![-x, a, 0] by ext i; fin_cases i <;> simp, prisp_eq, norma3]
  simp [cross_apply]; ring
/-- pomozno -/
theorem odsek_int {a : ℝ} (ha : 0 < a) (x₁ x₂ : ℝ) : ∫ x in x₁..x₂, a / √(x ^ 2 + a ^ 2) ^ 3 = (x₂ / √(x₂ ^ 2 + a ^ 2) - x₁ / √(x₁ ^ 2 + a ^ 2)) / a := by
  have p : ∀ x : ℝ, 0 < x ^ 2 + a ^ 2 := fun x => by positivity
  have d : ∀ x, HasDerivAt (fun x => x / √(x ^ 2 + a ^ 2) / a) (a / √(x ^ 2 + a ^ 2) ^ 3) x := fun x => by
    have h1 : HasDerivAt (fun x : ℝ => x ^ 2 + a ^ 2) (2 * x) x := by simpa using (hasDerivAt_pow 2 x).add_const (a ^ 2)
    have h2 := ((hasDerivAt_id x).div (h1.sqrt (p x).ne') (Real.sqrt_pos.2 (p x)).ne').div_const a
    refine h2.congr_deriv ?_
    have s := Real.sqrt_pos.2 (p x)
    have q := Real.sq_sqrt (p x).le
    generalize √(x ^ 2 + a ^ 2) = w at *
    simp only [id]; field_simp; linear_combination q
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => d x) (Continuous.intervalIntegrable (by
    refine continuous_const.div (by fun_prop) fun x => ?_
    have := Real.sqrt_pos.2 (p x); positivity) _ _)]; ring
/-- pomozno -/
theorem odsek_eq {a : ℝ} (ha : 0 < a) (I x₁ x₂ : ℝ) : odsek I a x₁ x₂ = mu0 * I / (4 * π * a) * (x₂ / √(x₂ ^ 2 + a ^ 2) - x₁ / √(x₁ ^ 2 + a ^ 2)) := by
  rw [odsek, biot]; simp only [odsek_f]
  rw [intervalIntegral.integral_const_mul, odsek_int ha]; field_simp
/-- pomozno -/
theorem tan_koren {a β : ℝ} (ha : 0 < a) (hc : 0 < cos β) : √((a * tan β) ^ 2 + a ^ 2) = a / cos β := koren (by positivity) (by
  rw [tan_eq_sin_div_cos]; field_simp; linear_combination sin_sq_add_cos_sq β)
/-- pomozno -/
theorem tan_sin {a β : ℝ} (ha : 0 < a) (hc : 0 < cos β) : a * tan β / √((a * tan β) ^ 2 + a ^ 2) = sin β := by
  rw [tan_koren ha hc, tan_eq_sin_div_cos]; field_simp
/-- pomozno -/
theorem ena {a : ℝ} (ha : 0 < a) : Tendsto (fun L : ℝ => L / √(L ^ 2 + a ^ 2)) atTop (nhds 1) := by
  have e : (fun L : ℝ => L / √(L ^ 2 + a ^ 2)) = fun L => sin (arctan (L / a)) := by
    funext L
    rw [sin_arctan, show 1 + (L / a) ^ 2 = (L ^ 2 + a ^ 2) / a ^ 2 by field_simp; ring, Real.sqrt_div (by positivity), Real.sqrt_sq ha.le]; field_simp
  rw [e, ← sin_pi_div_two]
  exact (continuous_sin.tendsto _).comp ((tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds).comp (tendsto_id.atTop_div_const ha))
/-- pomozno -/
theorem dolg_je {a : ℝ} (ha : 0 < a) (I : ℝ) : Dolg I a (mu0 * I / (2 * π * a)) := by
  have h := ((ena ha).add (ena ha)).const_mul (mu0 * I / (4 * π * a))
  rw [show mu0 * I / (4 * π * a) * (1 + 1) = mu0 * I / (2 * π * a) by field_simp; ring] at h
  refine h.congr fun L => ?_
  rw [odsek_eq ha, neg_sq, neg_div, sub_neg_eq_add]
/-- pomozno -/
theorem dolg_B {I a B : ℝ} (ha : 0 < a) (h : Dolg I a B) : B = mu0 * I / (2 * π * a) := tendsto_nhds_unique h (dolg_je ha I)
/-- pomozno -/
theorem zveznica (R z φ : ℝ) : (![0, 0, z] - krog R φ : Fin 3 → ℝ) = ![-(R * cos φ), -(R * sin φ), z] := by ext i; fin_cases i <;> simp [krog]
/-- pomozno -/
theorem zanka_n (R z φ : ℝ) : norma (![0, 0, z] - krog R φ) = √(R ^ 2 + z ^ 2) := by
  rw [zveznica, norma3]; congr 1; linear_combination R ^ 2 * sin_sq_add_cos_sq φ
/-- pomozno -/
theorem zanka_f (I R z φ : ℝ) : prisp I (krog' R φ) (![0, 0, z] - krog R φ) =
    ![mu0 * I / (4 * π) / √(R ^ 2 + z ^ 2) ^ 3 * (R * z * cos φ), mu0 * I / (4 * π) / √(R ^ 2 + z ^ 2) ^ 3 * (R * z * sin φ),
      mu0 * I / (4 * π) / √(R ^ 2 + z ^ 2) ^ 3 * R ^ 2] := by
  rw [prisp_eq, zanka_n, zveznica]
  ext i; fin_cases i
  · simp [krog', cross_apply]; exact Or.inl (by ring)
  · simp [krog', cross_apply]; exact Or.inl (by ring)
  · simp [krog', cross_apply]; exact Or.inl (by linear_combination R ^ 2 * sin_sq_add_cos_sq φ)
/-- pomozno -/
theorem zanka_B (I R z : ℝ) : biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 = mu0 * I * R ^ 2 / (2 * √(R ^ 2 + z ^ 2) ^ 3) := by
  have := pi_ne_zero
  simp only [biot, zanka_f]; simp; field_simp; ring
/-- pomozno -/
theorem ovoji_B (N : ℕ) (I R z : ℝ) : ovoji N I R z = mu0 * N * I * R ^ 2 / (2 * √(R ^ 2 + z ^ 2) ^ 3) := by
  simp only [ovoji, zanka_B, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring
/-- pomozno -/
theorem ovoji_0 (N : ℕ) (I : ℝ) {R : ℝ} (hR : 0 < R) : ovoji N I R 0 = mu0 * N * I / (2 * R) := by
  rw [ovoji_B, koren hR.le (by ring)]; field_simp
/-- Krožni integral tangentnega polja po krožnici je b(r)·2πr.
pomozno -/
theorem krog_int (b : ℝ → ℝ) {r : ℝ} (hr : 0 < r) : poKrogu (krozno b) r = b r * (2 * π * r) := by
  have e : ∀ φ, √((r * cos φ) ^ 2 + (r * sin φ) ^ 2) = r := fun φ => koren hr.le (by linear_combination r ^ 2 * sin_sq_add_cos_sq φ)
  have f : ∀ φ, (krozno b (r * cos φ) (r * sin φ)).1 * (-(r * sin φ)) + (krozno b (r * cos φ) (r * sin φ)).2 * (r * cos φ) = b r * r := fun φ => by
    simp only [krozno, e]; field_simp; linear_combination b r * sin_sq_add_cos_sq φ
  simp only [poKrogu, f, intervalIntegral.integral_const, smul_eq_mul]; ring
/-- pomozno -/
theorem osno_B {J b : ℝ → ℝ} (h : Osno J b) {r : ℝ} (hr : 0 < r) : b r = mu0 * J r / (2 * π * r) := by
  have p := pi_pos; rw [eq_div_iff (by positivity), ← h r hr, krog_int b hr]
/-- pomozno -/
theorem osno_je (J : ℝ → ℝ) : Osno J (fun r => mu0 * J r / (2 * π * r)) := fun r hr => by rw [krog_int _ hr]; field_simp
/-- pomozno -/
theorem valj_n {I R r : ℝ} (hR : 0 < R) (h : r ≤ R) : jValj I R r = I * (r ^ 2 / R ^ 2) := by rw [jValj, min_eq_left h]; field_simp
/-- pomozno -/
theorem valj_z {I R r : ℝ} (hR : 0 < R) (h : R ≤ r) : jValj I R r = I := by rw [jValj, min_eq_right h]; field_simp
/-! ## Biot-Savartov zakon -/

/-- Velikost prispevka kosa dl; φ je kot med dl in zveznico r (oziroma r̂, ki ima isto smer).
trditev: UNI-ULFE-OE2/magnetno-polje-toka#velikost
besedilo: »Velikost prispevka je $\mathrm{d}B = \frac{\mu_0 I}{4\pi}\,\frac{\mathrm{d}l\,\sin\varphi}{r^2}$, kjer je $\varphi$ kot med $\mathrm{d}\vec{l}$ in $\hat{r}$.« -/
theorem velikost {I φ : ℝ} {dl r : Fin 3 → ℝ} (hI : 0 ≤ I) (hr : 0 < norma r) (h : Kot dl r φ) :
    norma (prisp I dl r) = mu0 * I / (4 * π) * (norma dl * sin φ / norma r ^ 2) ∧ norma ((norma r)⁻¹ • r) = 1 := by
  have m := mu0_pos
  have p := pi_pos
  refine ⟨?_, by rw [norma_smul, abs_of_pos (by positivity)]; field_simp⟩
  rw [prisp_eq, norma_smul, norma_cross h, abs_of_nonneg (by positivity)]; field_simp

/-- pomozno -/
theorem kot_pravi : Kot ![1, 0, 0] ![0, 2, 0] (π / 2) := ⟨by positivity, by linarith [pi_pos], by simp⟩

example := velikost (I := 3) (by norm_num) (by rw [norma3]; positivity) kot_pravi

/-- Tri lastnosti prispevka: k-krat daljša zveznica ga zmanjša za k²; na premici kosa je nič; pravokoten je na kos in na zveznico.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#tri-lastnosti
besedilo: »Iz zakona razberemo tri stvari. Prispevek pada s kvadratom razdalje. Kos ne prispeva nič v točkah na svoji premici ($\sin\varphi = 0$). Prispevek je pravokoten na kos in na smer proti točki.« -/
theorem tri_lastnosti (I : ℝ) (dl r : Fin 3 → ℝ) : (∀ k : ℝ, 0 < k → prisp I dl (k • r) = (k ^ 2)⁻¹ • prisp I dl r) ∧ (∀ c : ℝ, prisp I dl (c • dl) = 0) ∧
    prisp I dl r ⬝ᵥ dl = 0 ∧ prisp I dl r ⬝ᵥ r = 0 := by
  refine ⟨fun k hk => ?_, fun c => by rw [prisp_eq, map_smul]; simp, ?_, ?_⟩
  · rw [prisp_eq, prisp_eq, norma_smul, abs_of_pos hk, map_smul, smul_smul, smul_smul]; congr 1; field_simp
  · rw [prisp_eq, smul_dotProduct, dotProduct_comm, dot_self_cross, smul_zero]
  · rw [prisp_eq, smul_dotProduct, dotProduct_comm, dot_cross_self, smul_zero]

example := (tri_lastnosti 1 ![1, 0, 0] ![0, 1, 0]).1 2 two_pos

/-- Ravni odsek, izpeljava: razdalja, sin φ = a/r, zamenjava x = a tan β in prispevek na enoto kota.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#izpeljava-odsek
besedilo: »*Izpeljava.* Kos na mestu $x$ od pravokotnice ima $r = \sqrt{x^2 + a^2}$ in $\sin\varphi = a/r$. Vpeljemo $x = a\tan\beta$, torej $\mathrm{d}x = a\,\mathrm{d}\beta/\cos^2\beta$ in $r = a/\cos\beta$. Prispevek je potem $\frac{\mu_0 I}{4\pi a}\cos\beta\,\mathrm{d}\beta$. Integral od $-\beta_1$ do $\beta_2$ da« -/
theorem izpeljava_odsek {I a β : ℝ} (ha : 0 < a) (h1 : -(π / 2) < β) (h2 : β < π / 2) :
    (∀ x, norma (![0, a, 0] - ![x, 0, 0]) = √(x ^ 2 + a ^ 2) ∧ prisp I ![1, 0, 0] (![0, a, 0] - ![x, 0, 0]) 2 =
      mu0 * I / (4 * π) * (a / √(x ^ 2 + a ^ 2)) / √(x ^ 2 + a ^ 2) ^ 2) ∧
    HasDerivAt (fun β => a * tan β) (a / cos β ^ 2) β ∧ √((a * tan β) ^ 2 + a ^ 2) = a / cos β ∧
    prisp I ![1, 0, 0] (![0, a, 0] - ![a * tan β, 0, 0]) 2 * (a / cos β ^ 2) = mu0 * I / (4 * π * a) * cos β ∧
    ∀ β₁ β₂, ∫ β in (-β₁)..β₂, mu0 * I / (4 * π * a) * cos β = mu0 * I / (4 * π * a) * (sin β₁ + sin β₂) := by
  have c := cos_pos_of_mem_Ioo ⟨h1, h2⟩
  refine ⟨fun x => ⟨?_, by rw [odsek_f]; ring⟩, ((hasDerivAt_tan c.ne').const_mul a).congr_deriv (by ring), tan_koren ha c, ?_, fun β₁ β₂ => ?_⟩
  · rw [show (![0, a, 0] - ![x, 0, 0] : Fin 3 → ℝ) = ![-x, a, 0] by ext i; fin_cases i <;> simp, norma3]; congr 1; ring
  · rw [odsek_f, tan_koren ha c]; field_simp
  · rw [intervalIntegral.integral_const_mul, integral_cos, sin_neg]; ring

example := izpeljava_odsek (I := 1) (β := 0) one_pos (by linarith [pi_pos]) (by linarith [pi_pos])

/-- Ravni odsek, ki ga iz točke vidimo pod kotoma β₁ in β₂ (konca pri −a tan β₁ in a tan β₂).
trditev: UNI-ULFE-OE2/magnetno-polje-toka#odsek
besedilo: »$$B = \frac{\mu_0 I}{4\pi a}\left(\sin\beta_1 + \sin\beta_2\right).$$« -/
theorem odsek_kota {a β₁ β₂ : ℝ} (I : ℝ) (ha : 0 < a) (h1 : |β₁| < π / 2) (h2 : |β₂| < π / 2) :
    odsek I a (-(a * tan β₁)) (a * tan β₂) = mu0 * I / (4 * π * a) * (sin β₁ + sin β₂) := by
  rw [abs_lt] at h1 h2
  rw [odsek_eq ha, neg_sq, neg_div, tan_sin ha (cos_pos_of_mem_Ioo h1), tan_sin ha (cos_pos_of_mem_Ioo h2)]; ring

example := odsek_kota (β₁ := 0) (β₂ := 0) 1 one_pos (by simp [pi_pos]) (by simp [pi_pos])

/-- Neskončno dolg vodnik: limita odsekov; ista vrednost kot obrazec za odsek pri obeh kotih 90°.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#dolg-vodnik
besedilo: »$$B = \frac{\mu_0 I}{2\pi a}.$$« -/
theorem dolg_vodnik {I a B : ℝ} (ha : 0 < a) (h : Dolg I a B) : B = mu0 * I / (2 * π * a) ∧ mu0 * I / (4 * π * a) * (sin (π / 2) + sin (π / 2)) = B := by
  have e := dolg_B ha h
  refine ⟨e, ?_⟩
  rw [e, sin_pi_div_two]; field_simp; ring

example := dolg_vodnik one_pos (dolg_je one_pos 2)

/-- Krožna zanka, točka na osi: velikost prispevka, izničenje prečnih komponent nasprotnih kosov, osna komponenta, obseg.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#zanka-kosi
besedilo: »**Krožna zanka, točka na osi.** Zanka s polmerom $R$, točka na osi na razdalji $z$ od središča. Vsak kos je pravokoten na smer proti točki, zato je $\mathrm{d}B = \frac{\mu_0 I\,\mathrm{d}l}{4\pi(R^2 + z^2)}$. Prečne komponente nasprotnih kosov se odštejejo; ostane komponenta vzdolž osi, pomnožena z $R/\sqrt{R^2 + z^2}$. Vsota vseh $\mathrm{d}l$ je obseg $2\pi R$:« -/
theorem zanka_kosi {I R z : ℝ} (hI : 0 ≤ I) (hR : 0 < R) (φ : ℝ) : krog' R φ ⬝ᵥ (![0, 0, z] - krog R φ) = 0 ∧
    norma (prisp I (krog' R φ) (![0, 0, z] - krog R φ)) = mu0 * I * norma (krog' R φ) / (4 * π * (R ^ 2 + z ^ 2)) ∧
    prisp I (krog' R φ) (![0, 0, z] - krog R φ) 0 + prisp I (krog' R (φ + π)) (![0, 0, z] - krog R (φ + π)) 0 = 0 ∧
    prisp I (krog' R φ) (![0, 0, z] - krog R φ) 1 + prisp I (krog' R (φ + π)) (![0, 0, z] - krog R (φ + π)) 1 = 0 ∧
    prisp I (krog' R φ) (![0, 0, z] - krog R φ) 2 = norma (prisp I (krog' R φ) (![0, 0, z] - krog R φ)) * (R / √(R ^ 2 + z ^ 2)) ∧
    ∫ φ in (0 : ℝ)..(2 * π), norma (krog' R φ) = 2 * π * R := by
  have m := mu0_pos
  have p := pi_pos
  have n : ∀ φ, norma (krog' R φ) = R := fun φ => by rw [krog', norma3]; exact koren hR.le (by linear_combination R ^ 2 * sin_sq_add_cos_sq φ)
  have o : krog' R φ ⬝ᵥ (![0, 0, z] - krog R φ) = 0 := by rw [zveznica, dot3]; simp [krog']; ring
  have s : 0 < √(R ^ 2 + z ^ 2) := Real.sqrt_pos.2 (by positivity)
  have q : √(R ^ 2 + z ^ 2) ^ 2 = R ^ 2 + z ^ 2 := Real.sq_sqrt (by positivity)
  have v : norma (prisp I (krog' R φ) (![0, 0, z] - krog R φ)) = mu0 * I * R / (4 * π * √(R ^ 2 + z ^ 2) ^ 2) := by
    rw [(velikost (φ := π / 2) hI (by rw [zanka_n]; exact s) ⟨by positivity, by linarith, by rw [o]; simp⟩).1, zanka_n, n, sin_pi_div_two]; field_simp
  refine ⟨o, by rw [v, q, n], ?_, ?_, ?_, ?_⟩
  · rw [zanka_f, zanka_f, cos_add_pi]; simp
  · rw [zanka_f, zanka_f, sin_add_pi]; simp
  · rw [v, zanka_f]; simp; field_simp
  · simp only [n]; simp

example := zanka_kosi (I := 1) (z := 1) (by norm_num) one_pos 0

/-- Polje zanke na osi iz Biot-Savartovega zakona; prečni komponenti sta 0.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#zanka-os
besedilo: »$$B = \frac{\mu_0 I R^2}{2\left(R^2 + z^2\right)^{3/2}}.$$« -/
theorem zanka_os (I R z : ℝ) : biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 = mu0 * I * R ^ 2 / (2 * (R ^ 2 + z ^ 2) ^ (3 / 2 : ℝ)) ∧
    biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 0 = 0 ∧ biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 1 = 0 := by
  refine ⟨by rw [zanka_B, pot32 (by positivity)], ?_, ?_⟩ <;> simp only [biot, zanka_f] <;> simp

/-- V središču zanke in pri N ovojih.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#zanka-sredisce
besedilo: »V središču ($z = 0$) je $B = \mu_0 I/(2R)$. Tuljava z $N$ tesno navitimi ovoji ima $N$-krat večje polje.« -/
theorem zanka_sredisce (N : ℕ) (I : ℝ) {R : ℝ} (hR : 0 < R) : biot I (krog R) (krog' R) ![0, 0, 0] 0 (2 * π) 2 = mu0 * I / (2 * R) ∧
    ∀ z, ovoji N I R z = N * biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 := by
  refine ⟨?_, fun z => by simp [ovoji]⟩
  have := ovoji_0 1 I hR
  simpa [ovoji] using this

example := zanka_sredisce 3 1 one_pos

/-- pomozno -/
theorem dalec (I R : ℝ) : Tendsto (fun z => biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 * z ^ 3) atTop (nhds (mu0 * I * R ^ 2 / 2)) := by
  rcases eq_or_ne R 0 with rfl | hR
  · simp [zanka_B]
  have h := ((ena (abs_pos.2 hR)).pow 3).const_mul (mu0 * I * R ^ 2 / 2)
  rw [one_pow, mul_one] at h
  refine h.congr fun z => ?_
  rw [zanka_B, sq_abs, add_comm (z ^ 2), div_pow]; ring

/-- Premisli: (z²)^(3/2) = z³ in B·z³ ima končno neničelno limito, zato polje na osi pada z 1/z³.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#zanka-dalec
besedilo: »Z $1/z^3$: v imenovalcu ostane $(z^2)^{3/2} = z^3$.« -/
theorem zanka_dalec {I R : ℝ} (hI : 0 < I) (hR : 0 < R) : (∀ z : ℝ, 0 ≤ z → (z ^ 2) ^ (3 / 2 : ℝ) = z ^ 3) ∧ 0 < mu0 * I * R ^ 2 / 2 ∧
    Tendsto (fun z => biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 * z ^ 3) atTop (nhds (mu0 * I * R ^ 2 / 2)) :=
  ⟨fun z hz => by rw [pot32 (by positivity), Real.sqrt_sq hz], by have := mu0_pos; positivity, dalec I R⟩

example := (zanka_dalec one_pos one_pos).1 2 (by norm_num)

/-! ## Amperov zakon -/

/-- Integrand vzdolž poti okoli vodnika je μ₀I/(2π)·θ'.
pomozno -/
theorem vod_obhod {p q I : ℝ} {x y : ℝ → ℝ} {n : ℤ} (h : Obhod p q x y n) : ∃ θ : ℝ → ℝ, ContDiff ℝ 1 θ ∧ θ 1 = θ 0 + 2 * π * n ∧
    ∀ t, (vod p q I (x t) (y t)).1 * deriv x t + (vod p q I (x t) (y t)).2 * deriv y t = mu0 * I / (2 * π) * deriv θ t := by
  obtain ⟨r, θ, hr, hθ, pos, hp, -, h1⟩ := h
  refine ⟨θ, hθ, h1, fun t => ?_⟩
  have dr := (hr.differentiable one_ne_zero t).hasDerivAt
  have dθ := (hθ.differentiable one_ne_zero t).hasDerivAt
  have ex : x = fun t => p + r t * cos (θ t) := funext fun t => (hp t).1
  have ey : y = fun t => q + r t * sin (θ t) := funext fun t => (hp t).2
  have dx : deriv x t = deriv r t * cos (θ t) - r t * sin (θ t) * deriv θ t := by
    rw [ex]; exact ((dr.mul dθ.cos).const_add p).deriv.trans (by ring)
  have dy : deriv y t = deriv r t * sin (θ t) + r t * cos (θ t) * deriv θ t := by
    rw [ey]; exact ((dr.mul dθ.sin).const_add q).deriv.trans (by ring)
  have k := sin_sq_add_cos_sq (θ t)
  have w : (x t - p) ^ 2 + (y t - q) ^ 2 = r t ^ 2 := by rw [(hp t).1, (hp t).2]; linear_combination r t ^ 2 * k
  have rp := pos t
  simp only [vod, w]
  rw [dx, dy, (hp t).1, (hp t).2]
  generalize mu0 * I / (2 * π) = c
  field_simp; linear_combination c * r t ^ 2 * deriv θ t * k
/-- pomozno -/
theorem amper {m : ℕ} {x y : ℝ → ℝ} (p q I : Fin m → ℝ) (n : Fin m → ℤ) (h : ∀ k, Obhod (p k) (q k) x y (n k)) :
    krivuljni (fun x y => ∑ k, vod (p k) (q k) (I k) x y) x y = mu0 * ∑ k, n k * I k := by
  choose θ hθ h1 hF using fun k => vod_obhod (I := I k) (h k)
  have e : ∀ t, (∑ k, vod (p k) (q k) (I k) (x t) (y t)).1 * deriv x t + (∑ k, vod (p k) (q k) (I k) (x t) (y t)).2 * deriv y t =
      ∑ k, mu0 * I k / (2 * π) * deriv (θ k) t := fun t => by
    rw [Prod.fst_sum, Prod.snd_sum, Finset.sum_mul, Finset.sum_mul, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun k _ => hF k t
  have c : ∀ k, Continuous (deriv (θ k)) := fun k => (hθ k).continuous_deriv le_rfl
  simp only [krivuljni, e]
  rw [intervalIntegral.integral_finsetSum fun k _ => ((c k).const_mul _).intervalIntegrable _ _, Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun t _ => ((hθ k).differentiable one_ne_zero t).hasDerivAt) ((c k).intervalIntegrable _ _), h1 k]
  have := pi_ne_zero
  field_simp; ring

/-- Enotska krožnica okoli izhodišča obkroži izhodišče enkrat.
pomozno -/
theorem krog_obhod : Obhod 0 0 (fun t => cos (2 * π * t)) (fun t => sin (2 * π * t)) 1 :=
  ⟨fun _ => 1, fun t => 2 * π * t, by fun_prop, by fun_prop, fun _ => one_pos, fun t => by simp, rfl, by simp⟩
/-- Pot, ki ostane levo od vodnika, ga ne obkroži.
pomozno -/
theorem levo_obhod {p q : ℝ} {x y : ℝ → ℝ} (hx : ContDiff ℝ 1 x) (hy : ContDiff ℝ 1 y) (h : ∀ t, x t < p) (x1 : x 1 = x 0) (y1 : y 1 = y 0) : Obhod p q x y 0 := by
  have ne : ∀ t, x t - p ≠ 0 := fun t => (sub_neg.2 (h t)).ne
  have pp : ∀ t, 0 < (x t - p) ^ 2 + (y t - q) ^ 2 := fun t => by have := ne t; positivity
  refine ⟨fun t => √((x t - p) ^ 2 + (y t - q) ^ 2), fun t => arctan ((y t - q) / (x t - p)) + π, ?_, ?_, fun t => Real.sqrt_pos.2 (pp t), fun t => ?_, by simp only [x1, y1], by
    simp [x1, y1]⟩
  · exact ContDiff.sqrt (by fun_prop) fun t => (pp t).ne'
  · exact (ContDiff.arctan ((hy.sub contDiff_const).div (hx.sub contDiff_const) ne)).add contDiff_const
  · have s := Real.sqrt_pos.2 (pp t)
    have w : √(1 + ((y t - q) / (x t - p)) ^ 2) = √((x t - p) ^ 2 + (y t - q) ^ 2) / (p - x t) := by
      have : 0 < p - x t := sub_pos.2 (h t)
      refine koren (by positivity) ?_
      rw [div_pow, div_pow, Real.sq_sqrt (pp t).le, show (p - x t) ^ 2 = (x t - p) ^ 2 by ring]
      have := ne t; field_simp
    have := ne t
    have k : p - x t ≠ 0 := (sub_pos.2 (h t)).ne'
    simp only [cos_add_pi, sin_add_pi, cos_arctan, sin_arctan, w]
    constructor
    · field_simp; ring
    · rw [show x t - p = -(p - x t) by ring]; field_simp; ring

/-- Amperov zakon, dokazan za m ravnih vzporednih vodnikov in poljubno gladko sklenjeno pot, ki vodnike iz S obkroži enkrat v pozitivni smeri,
drugih pa ne objame: I_obj je vsota tokov iz S.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#amper
besedilo: »$$\oint \vec{B} \cdot \mathrm{d}\vec{s} = \mu_0 I_{obj},$$« -/
theorem amper_zakon {m : ℕ} {x y : ℝ → ℝ} (p q I : Fin m → ℝ) (S : Finset (Fin m)) (h1 : ∀ k ∈ S, Obhod (p k) (q k) x y 1) (h0 : ∀ k ∉ S, Obhod (p k) (q k) x y 0) :
    krivuljni (fun x y => ∑ k, vod (p k) (q k) (I k) x y) x y = mu0 * ∑ k ∈ S, I k := by
  rw [amper p q I (fun k => if k ∈ S then 1 else 0) fun k => by by_cases hk : k ∈ S <;> simp [hk, h1, h0]]
  congr 1
  push_cast
  simp [ite_mul, Finset.sum_ite_mem]

/-- pomozno -/
theorem zunaj3 : Obhod 3 0 (fun t => cos (2 * π * t)) (fun t => sin (2 * π * t)) 0 :=
  levo_obhod (by fun_prop) (by fun_prop) (fun t => by linarith [cos_le_one (2 * π * t)]) (by simp) (by simp)

example := amper_zakon (![0, 3]) (![0, 0]) (![1, 2]) {0} (x := fun t => cos (2 * π * t)) (y := fun t => sin (2 * π * t))
  (fun k hk => by fin_cases k <;> simp at hk ⊢; exact krog_obhod) (fun k hk => by fin_cases k <;> simp at hk ⊢; exact zunaj3)

/-- Dokaz za raven vodnik: kos poti prispeva μ₀I/(2π)·dφ; pot z enim obhodom da μ₀I, pot brez obhoda 0.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#amper-dokaz
besedilo: »*Dokaz za raven vodnik.* Polje je $\mu_0 I/(2\pi r)$ in kaže tangentno na krožnico. Za kos poti je zato $\vec{B} \cdot \mathrm{d}\vec{s} = \frac{\mu_0 I}{2\pi r}\,r\,\mathrm{d}\phi = \frac{\mu_0 I}{2\pi}\,\mathrm{d}\phi$, kjer je $\mathrm{d}\phi$ kot, pod katerim kos vidimo iz vodnika. Pot, ki vodnik objame, naredi poln obhod ($2\pi$), zato je integral $\mu_0 I$. Pot, ki vodnika ne objame, se vrne na isti kot, zato je integral nič.« -/
theorem amper_dokaz {p q : ℝ} (I : ℝ) {x y : ℝ → ℝ} {n : ℤ} (h : Obhod p q x y n) :
    (∃ φ : ℝ → ℝ, φ 1 = φ 0 + 2 * π * n ∧ ∀ t, (vod p q I (x t) (y t)).1 * deriv x t + (vod p q I (x t) (y t)).2 * deriv y t = mu0 * I / (2 * π) * deriv φ t) ∧
    (n = 1 → krivuljni (vod p q I) x y = mu0 * I) ∧ (n = 0 → krivuljni (vod p q I) x y = 0) := by
  obtain ⟨θ, -, h1, h2⟩ := vod_obhod (I := I) h
  have a := amper (m := 1) (fun _ => p) (fun _ => q) (fun _ => I) (fun _ => n) fun _ => h
  simp only [Finset.univ_unique, Finset.sum_singleton] at a
  refine ⟨⟨θ, h1, h2⟩, fun hn => ?_, fun hn => ?_⟩
  · rw [show vod p q I = fun x y => vod p q I x y from rfl, a, hn]; simp
  · rw [show vod p q I = fun x y => vod p q I x y from rfl, a, hn]; simp

example := (amper_dokaz 2 krog_obhod).2.1 rfl
example := (amper_dokaz 2 zunaj3).2.2 rfl

/-- Magnetna poljska jakost H = B/μ₀ ima krožni integral enak objetemu toku (za iste vodnike in poti).
trditev: UNI-ULFE-OE2/magnetno-polje-toka#jakost
besedilo: »V elektrotehniki pogosto pišemo z **magnetno poljsko jakostjo** $\vec{H} = \vec{B}/\mu_0$ (v vakuumu, enota $\mathrm{A/m}$): $\oint \vec{H} \cdot \mathrm{d}\vec{s} = I_{obj}$« -/
theorem jakost {m : ℕ} {x y : ℝ → ℝ} (p q I : Fin m → ℝ) (S : Finset (Fin m)) (h1 : ∀ k ∈ S, Obhod (p k) (q k) x y 1) (h0 : ∀ k ∉ S, Obhod (p k) (q k) x y 0) :
    krivuljni (fun x y => mu0⁻¹ • ∑ k, vod (p k) (q k) (I k) x y) x y = ∑ k ∈ S, I k := by
  have a := amper_zakon p q I S h1 h0
  have m := mu0_pos
  have e : krivuljni (fun x y => mu0⁻¹ • ∑ k, vod (p k) (q k) (I k) x y) x y = mu0⁻¹ * krivuljni (fun x y => ∑ k, vod (p k) (q k) (I k) x y) x y := by
    rw [krivuljni, krivuljni, ← intervalIntegral.integral_const_mul]
    congr 1; funext t; simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring
  rw [e, a]; field_simp

example := jakost (![0, 3]) (![0, 0]) (![1, 2]) {0} (x := fun t => cos (2 * π * t)) (y := fun t => sin (2 * π * t))
  (fun k hk => by fin_cases k <;> simp at hk ⊢; exact krog_obhod) (fun k hk => by fin_cases k <;> simp at hk ⊢; exact zunaj3)

/-- Debel vodnik: zunaj kot da bi bil ves tok v osi; znotraj je objeti delež r²/R².
trditev: UNI-ULFE-OE2/magnetno-polje-toka#debel-zunaj
besedilo: »Zunaj ($r \ge R$) je $B = \mu_0 I/(2\pi r)$, kot da bi bil ves tok v osi. Znotraj krožnica s polmerom $r$ objame le delež $r^2/R^2$ toka:« -/
theorem debel_zunaj {I R : ℝ} {b : ℝ → ℝ} (hR : 0 < R) (h : Osno (jValj I R) b) : (∀ r, R ≤ r → b r = mu0 * I / (2 * π * r)) ∧
    ∀ r, 0 < r → r ≤ R → jValj I R r = I * (r ^ 2 / R ^ 2) :=
  ⟨fun r hr => by rw [osno_B h (hR.trans_le hr), valj_z hR hr], fun _ _ hr => valj_n hR hr⟩

example := (debel_zunaj one_pos (osno_je (jValj 2 1))).1 2 (by norm_num)

/-- Debel vodnik znotraj.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#debel-znotraj
besedilo: »$$B = \frac{\mu_0 I r}{2\pi R^2}.$$« -/
theorem debel_znotraj {I R r : ℝ} {b : ℝ → ℝ} (hR : 0 < R) (h : Osno (jValj I R) b) (hr : 0 < r) (hr' : r ≤ R) : b r = mu0 * I * r / (2 * π * R ^ 2) := by
  rw [osno_B h hr, valj_n hR hr']; field_simp

example := debel_znotraj two_pos (osno_je (jValj 2 2)) one_pos (by norm_num)

/-- Največje polje je na površini, znotraj je sorazmerno z r, zunaj z 1/r.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#najvecje
besedilo: »Polje narašča linearno do površine, kjer je največje, nato pada z $1/r$.« -/
theorem najvecje {I R : ℝ} {b : ℝ → ℝ} (hI : 0 < I) (hR : 0 < R) (h : Osno (jValj I R) b) : (∀ r, 0 < r → r ≤ R → b r = b R * (r / R)) ∧
    (∀ r, R ≤ r → b r = b R * (R / r)) ∧ ∀ r, 0 < r → b r ≤ b R := by
  have m := mu0_pos
  have p := pi_pos
  have k := debel_znotraj hR h hR le_rfl
  have k0 : 0 < b R := by rw [k]; positivity
  have x : ∀ r, 0 < r → r ≤ R → b r = b R * (r / R) := fun r hr hr' => by rw [debel_znotraj hR h hr hr', k]; field_simp
  have y : ∀ r, R ≤ r → b r = b R * (R / r) := fun r hr => by
    have := hR.trans_le hr
    rw [(debel_zunaj hR h).1 r hr, k]; field_simp
  refine ⟨x, y, fun r hr => ?_⟩
  rcases le_total r R with c | c
  · rw [x r hr c]; exact mul_le_of_le_one_right k0.le ((div_le_one hR).2 c)
  · rw [y r c]; exact mul_le_of_le_one_right k0.le ((div_le_one hr).2 c)

example := (najvecje one_pos two_pos (osno_je (jValj 1 2))).2.2 1 one_pos

/-- Toroid: krožnica v obroču objame N vodnikov.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#toroid-tok
besedilo: »Krožnica s polmerom $r$ v notranjosti obroča objame $N$ vodnikov, zato $B \cdot 2\pi r = \mu_0 N I$« -/
theorem toroid_tok {N : ℕ} {I r₁ r₂ r : ℝ} {b : ℝ → ℝ} (h1 : 0 < r₁) (h : Osno (jToroid N I r₁ r₂) b) (hr : r₁ ≤ r) (hr' : r ≤ r₂) :
    jToroid N I r₁ r₂ r = N * I ∧ b r * (2 * π * r) = mu0 * N * I := by
  have e : jToroid N I r₁ r₂ r = N * I := by simp [jToroid, not_lt.2 hr, hr']
  exact ⟨e, by rw [← krog_int b (h1.trans_le hr), h r (h1.trans_le hr), e]; ring⟩

example := toroid_tok (N := 3) (I := 2) one_pos (osno_je (jToroid 3 2 1 2)) le_rfl (by norm_num)

/-- pomozno -/
theorem toroid_B {N : ℕ} {I r₁ r₂ r : ℝ} {b : ℝ → ℝ} (h1 : 0 < r₁) (h : Osno (jToroid N I r₁ r₂) b) (hr : r₁ ≤ r) (hr' : r ≤ r₂) : b r = mu0 * N * I / (2 * π * r) := by
  have p := pi_pos
  have := h1.trans_le hr
  rw [eq_div_iff (by positivity), (toroid_tok h1 h hr hr').2]

/-- Polje v toroidu.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#toroid
besedilo: »$$B = \frac{\mu_0 N I}{2\pi r}.$$« -/
theorem toroid {N : ℕ} {I r₁ r₂ r : ℝ} {b : ℝ → ℝ} (h1 : 0 < r₁) (h : Osno (jToroid N I r₁ r₂) b) (hr : r₁ ≤ r) (hr' : r ≤ r₂) : b r = mu0 * N * I / (2 * π * r) :=
  toroid_B h1 h hr hr'

example := toroid (N := 3) (I := 2) one_pos (osno_je (jToroid 3 2 1 2)) le_rfl (by norm_num)

/-- Zunaj toroida je objeti tok NI − NI = 0, v odprtini ga ni.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#toroid-zunaj
besedilo: »Zunaj toroida je polje nič, ker vsaka zunanja krožnica objame enako toka v obe smeri.« -/
theorem toroid_zunaj {N : ℕ} {I r₁ r₂ r : ℝ} {b : ℝ → ℝ} (h12 : r₁ ≤ r₂) (h : Osno (jToroid N I r₁ r₂) b) (h0 : 0 < r) (hr : r < r₁ ∨ r₂ < r) : b r = 0 := by
  rw [osno_B h h0]
  rcases hr with c | c
  · simp [jToroid, c]
  · simp [jToroid, not_lt.2 (h12.trans c.le), not_le.2 c]

example := toroid_zunaj (N := 3) (I := 2) (r := 3) one_le_two (osno_je (jToroid 3 2 1 2)) (by norm_num) (Or.inr (by norm_num))

/-- Dolga tuljava kot meja toroida: pri srednji dolžini l = 2πr je B = μ₀NI/l; če gostota ovojev n = N/(2πr) ostane ista in r → ∞, gre polje na poljubni
stalni oddaljenosti s od srednje silnice proti isti vrednosti μ₀nI (polje postane homogeno).
trditev: UNI-ULFE-OE2/magnetno-polje-toka#dolga-tuljava
besedilo: »**Dolga tuljava** z $N$ ovoji na dolžini $l$: v notranjosti $B = \mu_0 N I/l$. To je meja toroida, ko polmer zelo naraste.« -/
theorem dolga_tuljava (N I n s : ℝ) : (∀ l r, l = 2 * π * r → mu0 * N * I / (2 * π * r) = mu0 * N * I / l) ∧
    Tendsto (fun r => mu0 * (n * (2 * π * r)) * I / (2 * π * (r + s))) atTop (nhds (mu0 * n * I)) := by
  refine ⟨fun l r h => by rw [h], ?_⟩
  have h : Tendsto (fun r : ℝ => mu0 * n * I - mu0 * n * I * s * (r + s)⁻¹) atTop (nhds (mu0 * n * I - mu0 * n * I * s * 0)) :=
    tendsto_const_nhds.sub ((tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_right _ s tendsto_id)).const_mul _)
  rw [mul_zero, sub_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop (-s)] with r hr
  have : r + s ≠ 0 := by linarith
  have := pi_ne_zero
  field_simp; ring

example := (dolga_tuljava 1 1 1 1).1 (2 * π * 3) 3 rfl

/-- pomozno -/
theorem kabel_zunaj {I a b c r : ℝ} (ha : 0 < a) (hab : a < b) (hbc : b < c) (hr : c ≤ r) : jKabel I a b c r = I - I := by
  have p : π * c ^ 2 - π * b ^ 2 ≠ 0 := by rw [← mul_sub]; exact mul_ne_zero pi_ne_zero (by nlinarith)
  rw [jKabel, valj_z ha (by linarith), min_eq_right hr, min_eq_right (by linarith), div_mul_cancel₀ _ p]

/-- Premisli: zunaj koaksialnega kabla je objeti tok I − I = 0 in polje 0.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#koaksialni
besedilo: »Nič. Krožnica okoli celega kabla objame tok $I - I = 0$« -/
theorem koaksialni {I a b c r : ℝ} {B : ℝ → ℝ} (ha : 0 < a) (hab : a < b) (hbc : b < c) (h : Osno (jKabel I a b c) B) (hr : c ≤ r) :
    jKabel I a b c r = I - I ∧ B r * (2 * π * r) = 0 ∧ B r = 0 := by
  have r0 : 0 < r := by linarith
  have e := kabel_zunaj (I := I) ha hab hbc hr
  exact ⟨e, by rw [← krog_int B r0, h r r0, e, sub_self, mul_zero], by rw [osno_B h r0, e]; simp⟩

example := koaksialni (I := 5) one_pos one_lt_two (by norm_num : (2 : ℝ) < 3) (osno_je _) (by norm_num : (3 : ℝ) ≤ 4)

/-! ## Primera 1 in 2 -/

/-- Primer 1, obrazec: dolg raven vodnik iz Biot-Savartovega zakona.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#obrazec-1
besedilo: »$B = \dfrac{\mu_0 I}{2\pi a}$« -/
theorem obrazec_1 {I a B : ℝ} (ha : 0 < a) (h : Dolg I a B) : B = mu0 * I / (2 * π * a) := dolg_B ha h

example := obrazec_1 one_pos (dolg_je one_pos 2)

/-- Primer 1, korak 1.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer1-1
besedilo: »Pomagamo si z $\mu_0/(2\pi) = 2 \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$.« -/
theorem primer1_1 : mu0 / (2 * π) = 2 * 10 ^ (-7 : ℤ) := kon

/-- Primer 1, korak 2.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer1-2
besedilo: »Na dnu: $B_1 = 2 \cdot 10^{-7} \cdot 1200/1{,}0\,\mathrm{T} = 2{,}4 \cdot 10^{-4}\,\mathrm{T} = 240\,\mu\mathrm{T}$.« -/
theorem primer1_2 {B : ℝ} (h : Dolg 1200 1.0 B) : B = 2 * 10 ^ (-7 : ℤ) * 1200 / 1.0 ∧ B = 2.4 * 10 ^ (-4 : ℤ) ∧ B = 240 * 10 ^ (-6 : ℤ) := by
  rw [dolg_B (by norm_num) h, kon2]; norm_num

example := primer1_2 (dolg_je (by norm_num) 1200)

/-- Primer 1, korak 3.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer1-3
besedilo: »Na razdalji $5{,}0\,\mathrm{m}$: polje pada z $1/a$, zato $B_2 = 240\,\mu\mathrm{T}/5 = 48\,\mu\mathrm{T}$.« -/
theorem primer1_3 {B₁ B₂ : ℝ} (h : Dolg 1200 1.0 B₁) (h' : Dolg 1200 5.0 B₂) : B₂ = B₁ / 5 ∧ B₂ = 48 * 10 ^ (-6 : ℤ) ∧
    ∀ I a k B B', 0 < a → 0 < k → Dolg I a B → Dolg I (k * a) B' → B' = B / k := by
  refine ⟨?_, ?_, fun I a k B B' ha hk x y => ?_⟩
  · rw [dolg_B (by norm_num) h', (primer1_2 h).2.1, kon2]; norm_num
  · rw [dolg_B (by norm_num) h', kon2]; norm_num
  · rw [dolg_B ha x, dolg_B (by positivity) y]; field_simp

example := (primer1_3 (dolg_je (by norm_num) 1200) (dolg_je (by norm_num) 1200)).2.2 1 1 2 _ _ one_pos two_pos (dolg_je one_pos 1) (dolg_je (by norm_num) 1)

/-- Primer 1, korak 4.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer1-4
besedilo: »Primerjava: $240\,\mu\mathrm{T}/50\,\mu\mathrm{T} = 4{,}8$.« -/
theorem primer1_4 {B : ℝ} (h : Dolg 1200 1.0 B) : B / (50 * 10 ^ (-6 : ℤ)) = 4.8 := by rw [(primer1_2 h).2.2]; norm_num

example := primer1_4 (dolg_je (by norm_num) 1200)

/-- Primer 2, obrazca: tuljava z N ovoji na osi in v središču.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#obrazci-2
besedilo: »$B(z) = \dfrac{\mu_0 N I R^2}{2\left(R^2 + z^2\right)^{3/2}}$, v središču $B_0 = \dfrac{\mu_0 N I}{2R}$« -/
theorem obrazci_2 (N : ℕ) (I z : ℝ) {R : ℝ} (hR : 0 < R) : ovoji N I R z = mu0 * N * I * R ^ 2 / (2 * (R ^ 2 + z ^ 2) ^ (3 / 2 : ℝ)) ∧
    ovoji N I R 0 = mu0 * N * I / (2 * R) := ⟨by rw [ovoji_B, pot32 (by positivity)], ovoji_0 N I hR⟩

example := obrazci_2 3 1 1 one_pos

/-- Primer 2, korak 1.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer2-1
besedilo: »Iz polja v središču izrazimo tok: $I = 2RB_0/(\mu_0 N)$.« -/
theorem primer2_1 {N : ℕ} {I R B₀ : ℝ} (hN : 0 < N) (hR : 0 < R) : ovoji N I R 0 = B₀ ↔ I = 2 * R * B₀ / (mu0 * N) := by
  have m := mu0_pos
  have n : (0 : ℝ) < N := by exact_mod_cast hN
  rw [ovoji_0 N I hR, div_eq_iff (by positivity), eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith

example := primer2_1 (N := 3) (I := 1) (B₀ := 1) (by norm_num) one_pos

/-- pomozno -/
theorem tuljava_I {I : ℝ} (h : ovoji 40 I 0.20 0 = 50 * 10 ^ (-6 : ℤ)) : I * π = 1.25 := by
  have m := mu0_pos
  rw [(primer2_1 (by norm_num) (by norm_num)).1 h, mu0]; have := pi_ne_zero; push_cast; field_simp; norm_num
/-- pomozno -/
theorem tuljava_je : ovoji 40 (2 * 0.20 * (50 * 10 ^ (-6 : ℤ)) / (mu0 * (40 : ℕ))) 0.20 0 = 50 * 10 ^ (-6 : ℤ) := (primer2_1 (by norm_num) (by norm_num)).2 rfl
/-- pomozno -/
theorem tuljava_meje {I : ℝ} (h : ovoji 40 I 0.20 0 = 50 * 10 ^ (-6 : ℤ)) : 0.3978 < I ∧ I < 0.398 := by
  have e := tuljava_I h
  have p := pi_pos
  constructor <;> by_contra k <;> push Not at k <;> nlinarith [mul_le_mul_of_nonneg_right k p.le, pi_gt_d4, pi_lt_d4]

/-- Primer 2, korak 2.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer2-2
besedilo: »$I = 2 \cdot 0{,}20 \cdot 5{,}0 \cdot 10^{-5}/(4\pi \cdot 10^{-7} \cdot 40)\,\mathrm{A} \approx 0{,}398\,\mathrm{A}$.« -/
theorem primer2_2 {I : ℝ} (h : ovoji 40 I 0.20 0 = 50 * 10 ^ (-6 : ℤ)) : I = 2 * 0.20 * (5.0 * 10 ^ (-5 : ℤ)) / (4 * π * 10 ^ (-7 : ℤ) * 40) ∧ |I - 0.398| ≤ 0.0005 := by
  obtain ⟨a, b⟩ := tuljava_meje h
  refine ⟨?_, by rw [abs_le]; constructor <;> linarith⟩
  rw [(primer2_1 (by norm_num) (by norm_num)).1 h, mu0]; norm_num

example := primer2_2 tuljava_je

/-- Primer 2, korak 3: razmerje polj ni odvisno ne od toka ne od števila ovojev.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer2-3
besedilo: »Na osi delimo $B(z)$ z $B_0$; tok in število ovojev se krajšata: $B(z)/B_0 = \left(R^2/(R^2 + z^2)\right)^{3/2}$.« -/
theorem primer2_3 {N : ℕ} {I R : ℝ} (hN : 0 < N) (hI : I ≠ 0) (hR : 0 < R) (z : ℝ) : ovoji N I R z / ovoji N I R 0 = (R ^ 2 / (R ^ 2 + z ^ 2)) ^ (3 / 2 : ℝ) := by
  have m := mu0_pos
  have n : (0 : ℝ) < N := by exact_mod_cast hN
  have s : 0 < √(R ^ 2 + z ^ 2) := Real.sqrt_pos.2 (by positivity)
  rw [pot32 (by positivity), Real.sqrt_div (by positivity), Real.sqrt_sq hR.le, ovoji_0 N I hR, ovoji_B]; field_simp

example := primer2_3 (N := 3) (by norm_num) one_ne_zero one_pos 1

/-- pomozno -/
theorem osem : 0.7155 < (0.8 : ℝ) ^ (3 / 2 : ℝ) ∧ (0.8 : ℝ) ^ (3 / 2 : ℝ) < 0.7156 := by
  have a : (0.89442 : ℝ) < √0.8 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √0.8 < (0.89443 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have c : (√0.8 : ℝ) ^ 3 = 0.8 * √0.8 := by rw [pow_succ, Real.sq_sqrt (by norm_num)]
  rw [pot32 (by norm_num), c]; constructor <;> linarith

/-- Primer 2, korak 4.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer2-4
besedilo: »$R^2/(R^2 + z^2) = 0{,}04/0{,}05 = 0{,}8$, in $0{,}8^{3/2} \approx 0{,}716$.« -/
theorem primer2_4 : (0.20 ^ 2 / (0.20 ^ 2 + 0.10 ^ 2) : ℝ) = 0.04 / 0.05 ∧ (0.04 / 0.05 : ℝ) = 0.8 ∧ |(0.8 : ℝ) ^ (3 / 2 : ℝ) - 0.716| ≤ 0.0005 := by
  obtain ⟨a, b⟩ := osem
  exact ⟨by norm_num, by norm_num, by rw [abs_le]; constructor <;> linarith⟩

/-- pomozno -/
theorem tuljava_z {I : ℝ} (h : ovoji 40 I 0.20 0 = 50 * 10 ^ (-6 : ℤ)) : ovoji 40 I 0.20 0.10 = (0.8 : ℝ) ^ (3 / 2 : ℝ) * (50 * 10 ^ (-6 : ℤ)) := by
  have k := primer2_3 (N := 40) (I := I) (by norm_num) (by linarith [(tuljava_meje h).1] : (0 : ℝ) < I).ne' (by norm_num : (0 : ℝ) < 0.20) 0.10
  rw [h, primer2_4.1, primer2_4.2.1, div_eq_iff (by norm_num)] at k; exact k

/-- Primer 2, korak 5.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer2-5
besedilo: »$B(z) \approx 0{,}716 \cdot 50\,\mu\mathrm{T} \approx 35{,}8\,\mu\mathrm{T}$.« -/
theorem primer2_5 {I : ℝ} (h : ovoji 40 I 0.20 0 = 50 * 10 ^ (-6 : ℤ)) : (0.716 * 50 : ℝ) = 35.8 ∧ |ovoji 40 I 0.20 0.10 - 35.8 * 10 ^ (-6 : ℤ)| ≤ 0.05 * 10 ^ (-6 : ℤ) := by
  obtain ⟨a, b⟩ := osem
  refine ⟨by norm_num, ?_⟩
  rw [tuljava_z h, abs_le]; norm_num at a b ⊢; constructor <;> linarith

example := primer2_5 tuljava_je

/-- Primer 2, odgovor: na 10 cm je polje manjše za več kot četrtino in manj kot 30 %.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer2-6
besedilo: »potrebujemo tok okoli $0{,}40\,\mathrm{A}$. Že $10\,\mathrm{cm}$ od središča pa je polje za dobro četrtino manjše« -/
theorem primer2_6 {I : ℝ} (h : ovoji 40 I 0.20 0 = 50 * 10 ^ (-6 : ℤ)) : |I - 0.40| ≤ 0.005 ∧ ovoji 40 I 0.20 0.10 < (1 - 1 / 4) * ovoji 40 I 0.20 0 ∧
    (1 - 0.3) * ovoji 40 I 0.20 0 < ovoji 40 I 0.20 0.10 := by
  obtain ⟨a, b⟩ := osem
  obtain ⟨c, d⟩ := tuljava_meje h
  rw [tuljava_z h, h]
  refine ⟨by rw [abs_le]; constructor <;> linarith, ?_, ?_⟩ <;> norm_num at a b ⊢ <;> linarith

example := primer2_6 tuljava_je

/-! ## Primer 3: par kablov z nasprotnima tokovoma -/

/-- Vsota polj kablov v točki (0, h): levi pri −d/2 s tokom I iz lista, desni pri d/2 s tokom −I. -/
noncomputable def par (I d h : ℝ) : ℝ × ℝ := vod (-(d / 2)) 0 I 0 h + vod (d / 2) 0 (-I) 0 h
/-- pomozno -/
theorem vod_neg (p q I x y : ℝ) : vod p q (-I) x y = -vod p q I x y := by
  ext <;> simp only [vod, Prod.fst_neg, Prod.snd_neg] <;> ring
/-- pomozno -/
theorem par_eq {I d h : ℝ} (hh : 0 < h) : par I d h = (0, mu0 * I * d / (2 * π * (h ^ 2 + (d / 2) ^ 2))) := by
  have p := pi_pos
  have q : 0 < h ^ 2 + (d / 2) ^ 2 := by positivity
  have e : (0 - -(d / 2)) ^ 2 + (h - 0) ^ 2 = h ^ 2 + (d / 2) ^ 2 := by ring
  have f : (0 - d / 2) ^ 2 + (h - 0) ^ 2 = h ^ 2 + (d / 2) ^ 2 := by ring
  rw [par, vod, vod, e, f]
  ext
  · simp; ring
  · simp; field_simp; ring

/-- Primer 3, obrazca: polje enega kabla je velikosti μ₀I/(2πr); polje para je pri velikem h približno μ₀Id/(2πh²) (razmerje je h²/(h² + d²/4) → 1).
trditev: UNI-ULFE-OE2/magnetno-polje-toka#obrazci-3
besedilo: »$B_1 = \dfrac{\mu_0 I}{2\pi r}$ za vsak kabel; vektorska vsota; od daleč $B \approx \dfrac{\mu_0 I d}{2\pi h^2}$« -/
theorem obrazci_3 {I d : ℝ} (hI : 0 < I) (hd : 0 < d) : (∀ p q x y r, 0 < r → r ^ 2 = (x - p) ^ 2 + (y - q) ^ 2 →
      √((vod p q I x y).1 ^ 2 + (vod p q I x y).2 ^ 2) = mu0 * I / (2 * π * r)) ∧ (∀ h, 0 < h → (par I d h).2 = mu0 * I * d / (2 * π * (h ^ 2 + (d / 2) ^ 2))) ∧
    Tendsto (fun h => (par I d h).2 / (mu0 * I * d / (2 * π * h ^ 2))) atTop (nhds 1) := by
  have m := mu0_pos
  have pp := pi_pos
  refine ⟨fun p q x y r hr e => ?_, fun h hh => by rw [par_eq hh], ?_⟩
  · refine koren (by positivity) ?_
    simp only [vod, ← e]; field_simp; linear_combination -e
  · have t := (ena (show 0 < d / 2 by positivity)).pow 2
    rw [one_pow] at t
    refine t.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with h hh
    rw [par_eq hh, div_pow, Real.sq_sqrt (by positivity)]; field_simp

example := (obrazci_3 one_pos one_pos).1 0 0 3 4 5 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: razdalja kabla od P.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer3-1
besedilo: »Razdalja od vsakega kabla do $P$: $r = \sqrt{h^2 + (d/2)^2} = \sqrt{1{,}0025}\,\mathrm{m} \approx 1{,}0012\,\mathrm{m}$.« -/
theorem primer3_1 : √((0 - 0.10 / 2) ^ 2 + (1.0 - 0) ^ 2) = √(1.0 ^ 2 + (0.10 / 2) ^ 2) ∧ √(1.0 ^ 2 + (0.10 / 2) ^ 2) = √(1.0025 : ℝ) ∧ |√(1.0025 : ℝ) - 1.0012| ≤ 0.00005 := by
  have a : (1.00124 : ℝ) < √1.0025 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √1.0025 < (1.00125 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  exact ⟨by norm_num, by norm_num, by rw [abs_le]; constructor <;> linarith⟩

/-- Primer 3, korak 2: velikosti obeh polj sta enaki, vektorja pa ne.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer3-2
besedilo: »Velikost polja vsakega kabla v $P$: $B_1 = \mu_0 I/(2\pi r) \approx 2{,}397 \cdot 10^{-4}\,\mathrm{T}$. Velikosti sta enaki, smeri pa ne.« -/
theorem primer3_2 : √((vod (-(0.10 / 2)) 0 1200 0 1.0).1 ^ 2 + (vod (-(0.10 / 2)) 0 1200 0 1.0).2 ^ 2) = mu0 * 1200 / (2 * π * √1.0025) ∧
    √((vod (0.10 / 2) 0 (-1200) 0 1.0).1 ^ 2 + (vod (0.10 / 2) 0 (-1200) 0 1.0).2 ^ 2) = mu0 * 1200 / (2 * π * √1.0025) ∧
    |mu0 * 1200 / (2 * π * √1.0025) - 2.397 * 10 ^ (-4 : ℤ)| ≤ 0.0005 * 10 ^ (-4 : ℤ) ∧ vod (-(0.10 / 2)) 0 1200 0 1.0 ≠ vod (0.10 / 2) 0 (-1200) 0 1.0 := by
  have m := mu0_pos
  have pp := pi_pos
  have a : (1.00124 : ℝ) < √1.0025 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √1.0025 < (1.00125 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have s : (0 : ℝ) < √1.0025 := by linarith
  have q : √(1.0025 : ℝ) ^ 2 = 1.0025 := Real.sq_sqrt (by norm_num)
  have k := (obrazci_3 (I := 1200) (d := 1) (by norm_num) one_pos).1
  refine ⟨k _ _ _ _ _ s (by rw [q]; norm_num), ?_, ?_, ?_⟩
  · rw [← k (0.10 / 2) 0 0 1.0 _ s (by rw [q]; norm_num)]; rw [vod_neg]; simp
  · rw [kon2, abs_le, le_sub_iff_add_le, sub_le_iff_le_add, le_div_iff₀ s, div_le_iff₀ s]; norm_num at a b ⊢; constructor <;> linarith
  · intro h
    have := congrArg Prod.fst h
    have k0 : 0 < mu0 * 1200 / (2 * π) := by positivity
    rw [vod_neg, Prod.fst_neg] at this
    simp only [vod] at this
    have l : ∀ p, mu0 * 1200 / (2 * π) * (-(1.0 - 0) / ((0 - p) ^ 2 + (1.0 - 0) ^ 2)) < 0 := fun p =>
      mul_neg_of_pos_of_neg k0 (div_neg_of_neg_of_pos (by norm_num) (by positivity))
    linarith [l (-(0.10 / 2)), l (0.10 / 2)]

/-- Primer 3, korak 3: polje kabla je pravokotno na zveznico kabel–P, vodoravni komponenti se odštejeta, navpični seštejeta; navpična komponenta je B₁(d/2)/r.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer3-3
besedilo: »Vsak vektor je pravokoten na zveznico kabel–$P$. Ker sta tokova nasprotna, se **vodoravni** komponenti odštejeta, **navpični** pa seštejeta. Navpična komponenta posameznega polja je $B_1 \cdot (d/2)/r$.« -/
theorem primer3_3 {I d h r : ℝ} (hr : 0 < r) (e : r ^ 2 = h ^ 2 + (d / 2) ^ 2) :
    (vod (-(d / 2)) 0 I 0 h).1 * (d / 2) + (vod (-(d / 2)) 0 I 0 h).2 * h = 0 ∧ (vod (d / 2) 0 (-I) 0 h).1 * (-(d / 2)) + (vod (d / 2) 0 (-I) 0 h).2 * h = 0 ∧
    (vod (-(d / 2)) 0 I 0 h).1 + (vod (d / 2) 0 (-I) 0 h).1 = 0 ∧ (vod (-(d / 2)) 0 I 0 h).2 = mu0 * I / (2 * π * r) * ((d / 2) / r) ∧
    (vod (d / 2) 0 (-I) 0 h).2 = mu0 * I / (2 * π * r) * ((d / 2) / r) := by
  have p := pi_pos
  have e1 : (0 - -(d / 2)) ^ 2 + (h - 0) ^ 2 = r ^ 2 := by rw [e]; ring
  have e2 : (0 - d / 2) ^ 2 + (h - 0) ^ 2 = r ^ 2 := by rw [e]; ring
  simp only [vod, e1, e2]
  refine ⟨by ring, by ring, by ring, ?_, ?_⟩ <;> field_simp <;> ring

example := primer3_3 (I := 1) (d := 6) (h := 4) (r := 5) (by norm_num) (by norm_num)

/-- Primer 3, korak 4: vsota kaže navpično navzgor.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer3-4
besedilo: »Skupaj: $B_P = 2B_1 \cdot \dfrac{d/2}{r} = \dfrac{\mu_0 I d}{2\pi r^2}$.« -/
theorem primer3_4 {I d h r : ℝ} (hh : 0 < h) (hr : 0 < r) (e : r ^ 2 = h ^ 2 + (d / 2) ^ 2) :
    par I d h = (0, 2 * (mu0 * I / (2 * π * r)) * ((d / 2) / r)) ∧ 2 * (mu0 * I / (2 * π * r)) * ((d / 2) / r) = mu0 * I * d / (2 * π * r ^ 2) := by
  have p := pi_pos
  have k : 2 * (mu0 * I / (2 * π * r)) * ((d / 2) / r) = mu0 * I * d / (2 * π * r ^ 2) := by field_simp
  exact ⟨by rw [k, par_eq hh, e], k⟩

example := primer3_4 (I := 1) (d := 6) (h := 4) (r := 5) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem par_st {h : ℝ} (hh : 0 < h) : (par 1200 0.10 h).2 = 2 * 10 ^ (-7 : ℤ) * 1200 * 0.10 / (h ^ 2 + 0.0025) := by
  rw [par_eq hh, show mu0 * 1200 * 0.10 / (2 * π * (h ^ 2 + (0.10 / 2) ^ 2)) = mu0 * (1200 * 0.10) / (2 * π * (h ^ 2 + (0.10 / 2) ^ 2)) by ring, kon2]; norm_num

/-- Primer 3, korak 5: navpična komponenta je pozitivna (navzgor), vodoravna 0.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer3-5
besedilo: »$B_P = 2 \cdot 10^{-7} \cdot 1200 \cdot 0{,}10/1{,}0025\,\mathrm{T} \approx 2{,}39 \cdot 10^{-5}\,\mathrm{T} = 23{,}9\,\mu\mathrm{T}$, navpično navzgor (pri smereh tokov na sliki).« -/
theorem primer3_5 : (par 1200 0.10 1.0).1 = 0 ∧ (par 1200 0.10 1.0).2 = 2 * 10 ^ (-7 : ℤ) * 1200 * 0.10 / 1.0025 ∧
    |(par 1200 0.10 1.0).2 - 2.39 * 10 ^ (-5 : ℤ)| ≤ 0.005 * 10 ^ (-5 : ℤ) ∧ (2.39 * 10 ^ (-5 : ℤ) : ℝ) = 23.9 * 10 ^ (-6 : ℤ) := by
  refine ⟨by rw [par_eq (by norm_num)], ?_, ?_, by norm_num⟩ <;> rw [par_st (by norm_num)] <;> norm_num [abs_le]

/-- Primer 3, korak 6: razmerje z enim kablom.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer3-6
besedilo: »b) En kabel na razdalji $1{,}0\,\mathrm{m}$ (Primer 1) da $240\,\mu\mathrm{T}$; razmerje je $240/23{,}9 \approx 10$.« -/
theorem primer3_6 {B : ℝ} (h : Dolg 1200 1.0 B) : B = 240 * 10 ^ (-6 : ℤ) ∧ |240 / 23.9 - 10| ≤ (0.5 : ℝ) ∧ |B / (par 1200 0.10 1.0).2 - 10| ≤ 0.5 := by
  rw [par_st (by norm_num), (primer1_2 h).2.2]; norm_num [abs_le]

example := primer3_6 (dolg_je (by norm_num) 1200)

/-- Primer 3, korak 7: poenostavljeni račun in natančna vrednost.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer3-7
besedilo: »c) Pri $h_2 = 6{,}0\,\mathrm{m}$ je $d/2$ zanemarljiv: $B \approx 2 \cdot 10^{-7} \cdot 1200 \cdot 0{,}10/36\,\mathrm{T} \approx 6{,}7 \cdot 10^{-7}\,\mathrm{T} = 0{,}67\,\mu\mathrm{T}$.« -/
theorem primer3_7 : |2 * 10 ^ (-7 : ℤ) * 1200 * 0.10 / 36 - 6.7 * 10 ^ (-7 : ℤ)| ≤ (0.05 * 10 ^ (-7 : ℤ) : ℝ) ∧ (6.7 * 10 ^ (-7 : ℤ) : ℝ) = 0.67 * 10 ^ (-6 : ℤ) ∧
    |(par 1200 0.10 6.0).2 - 6.7 * 10 ^ (-7 : ℤ)| ≤ 0.05 * 10 ^ (-7 : ℤ) := by rw [par_st (by norm_num)]; norm_num [abs_le]

/-- Primer 3, korak 8.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer3-8
besedilo: »En kabel: $2 \cdot 10^{-7} \cdot 1200/6{,}0\,\mathrm{T} = 4{,}0 \cdot 10^{-5}\,\mathrm{T} = 40\,\mu\mathrm{T}$; razmerje $40/0{,}67 \approx 60$.« -/
theorem primer3_8 {B : ℝ} (h : Dolg 1200 6.0 B) : B = 2 * 10 ^ (-7 : ℤ) * 1200 / 6.0 ∧ B = 4.0 * 10 ^ (-5 : ℤ) ∧ B = 40 * 10 ^ (-6 : ℤ) ∧ |40 / 0.67 - 60| ≤ (0.5 : ℝ) ∧
    |B / (par 1200 0.10 6.0).2 - 60| ≤ 0.5 := by
  rw [par_st (by norm_num), dolg_B (by norm_num) h, kon2]; norm_num [abs_le]

example := primer3_8 (dolg_je (by norm_num) 1200)

/-- Primer 3, odgovor.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer3-9
besedilo: »Odgovor: par kablov da na dnu navpično polje okoli $24\,\mu\mathrm{T}$, desetkrat manj kot en kabel. Polje para pada z $1/h^2$, polje enega kabla z $1/h$, zato je $5\,\mathrm{m}$ nad dnom razlika že šestdesetkratna, polje para pa okoli $75$-krat šibkejše od zemeljskega.« -/
theorem primer3_9 {B B' : ℝ} (h : Dolg 1200 1.0 B) (h' : Dolg 1200 6.0 B') : |(par 1200 0.10 1.0).2 - 24 * 10 ^ (-6 : ℤ)| ≤ 0.5 * 10 ^ (-6 : ℤ) ∧
    |B / (par 1200 0.10 1.0).2 - 10| ≤ 0.5 ∧ |B' / (par 1200 0.10 6.0).2 - 60| ≤ 0.5 ∧ |50 * 10 ^ (-6 : ℤ) / (par 1200 0.10 6.0).2 - 75| ≤ 0.5 ∧
    ∀ k h I d : ℝ, k ≠ 0 → mu0 * I * d / (2 * π * (k * h) ^ 2) = mu0 * I * d / (2 * π * h ^ 2) / k ^ 2 ∧ mu0 * I / (2 * π * (k * h)) = mu0 * I / (2 * π * h) / k := by
  refine ⟨by rw [par_st (by norm_num)]; norm_num [abs_le], (primer3_6 h).2.2, (primer3_8 h').2.2.2.2, by rw [par_st (by norm_num)]; norm_num [abs_le], fun k h I d hk => ?_⟩
  constructor <;> field_simp

example := (primer3_9 (dolg_je (by norm_num) 1200) (dolg_je (by norm_num) 1200)).2.2.2.2 2 1 1 1 two_ne_zero

/-! ## Primer 4: zbiralka -/

/-- Primer 4, obrazca.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#obrazca-4
besedilo: »znotraj $B = \dfrac{\mu_0 I r}{2\pi R^2}$, zunaj $B = \dfrac{\mu_0 I}{2\pi r}$« -/
theorem obrazca_4 {I R r : ℝ} {b : ℝ → ℝ} (hR : 0 < R) (h : Osno (jValj I R) b) (hr : 0 < r) : (r ≤ R → b r = mu0 * I * r / (2 * π * R ^ 2)) ∧
    (R ≤ r → b r = mu0 * I / (2 * π * r)) := ⟨debel_znotraj hR h hr, (debel_zunaj hR h).1 r⟩

example := (obrazca_4 two_pos (osno_je (jValj 2 2)) one_pos).1 (by norm_num)
example := (obrazca_4 two_pos (osno_je (jValj 2 2)) three_pos).2 (by norm_num)

/-- pomozno -/
theorem zbiralka {b : ℝ → ℝ} (h : Osno (jValj 900 0.015) b) : b 0.015 = 0.012 := by rw [(debel_zunaj (by norm_num) h).1 _ le_rfl, kon2]; norm_num

/-- Primer 4, korak 2: na površini.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer4-2
besedilo: »Na površini: $B(R) = 2 \cdot 10^{-7} \cdot 900/0{,}015\,\mathrm{T} = 0{,}012\,\mathrm{T} = 12\,\mathrm{mT}$.« -/
theorem primer4_2 {b : ℝ → ℝ} (h : Osno (jValj 900 0.015) b) : b 0.015 = 2 * 10 ^ (-7 : ℤ) * 900 / 0.015 ∧ b 0.015 = 0.012 ∧ b 0.015 = 12 * 10 ^ (-3 : ℤ) := by
  rw [zbiralka h]; norm_num

example := primer4_2 (osno_je (jValj 900 0.015))

/-- Primer 4, odgovor.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#primer4-3
besedilo: »$r_1$ je znotraj, krožnica objame tretjino polmera, torej $1/9$ toka: $B(r_1) = 2 \cdot 10^{-7} \cdot 900 \cdot 0{,}0050/0{,}015^2\,\mathrm{T} = 4{,}0\,\mathrm{mT}$ (tretjina vrednosti na površini, ker polje znotraj raste linearno). $r_3$ je zunaj, od osi dvakrat dlje kot površina ($r_3 = 2R$), zato je polje pol manjše kot na površini: $B(r_3) = 12\,\mathrm{mT}/2 = 6{,}0\,\mathrm{mT}$.« -/
theorem primer4_3 {b : ℝ → ℝ} (h : Osno (jValj 900 0.015) b) : (0.0050 : ℝ) = 0.015 / 3 ∧ jValj 900 0.015 0.0050 = 1 / 9 * 900 ∧
    b 0.0050 = 2 * 10 ^ (-7 : ℤ) * 900 * 0.0050 / 0.015 ^ 2 ∧ b 0.0050 = 4.0 * 10 ^ (-3 : ℤ) ∧ b 0.0050 = b 0.015 / 3 ∧ (0.030 : ℝ) = 2 * 0.015 ∧
    b 0.030 = b 0.015 / 2 ∧ b 0.030 = 6.0 * 10 ^ (-3 : ℤ) := by
  have a : b 0.0050 = 0.004 := by
    rw [debel_znotraj (by norm_num) h (by norm_num) (by norm_num), show mu0 * 900 * 0.0050 / (2 * π * 0.015 ^ 2) = mu0 * (900 * 0.0050) / (2 * π * 0.015 ^ 2) by ring, kon2]; norm_num
  have c : b 0.030 = 0.006 := by rw [(debel_zunaj (by norm_num) h).1 _ (by norm_num), kon2]; norm_num
  rw [a, c, zbiralka h, valj_n (by norm_num) (by norm_num)]; norm_num

example := primer4_3 (osno_je (jValj 900 0.015))

/-! ## Pogoste napake in povzetek -/

/-- Napaka 1: v središču zanke je polje za faktor π večje od μ₀I/(2πR).
trditev: UNI-ULFE-OE2/magnetno-polje-toka#napaka-zanka
besedilo: »Zapis $\mu_0 I/(2\pi R)$ za središče zanke je napačen: tam je $\mu_0 I/(2R)$, za faktor $\pi$ več.« -/
theorem napaka_zanka {I R : ℝ} (hI : 0 < I) (hR : 0 < R) : biot I (krog R) (krog' R) ![0, 0, 0] 0 (2 * π) 2 = mu0 * I / (2 * R) ∧
    mu0 * I / (2 * R) = π * (mu0 * I / (2 * π * R)) ∧ mu0 * I / (2 * π * R) ≠ biot I (krog R) (krog' R) ![0, 0, 0] 0 (2 * π) 2 := by
  have m := mu0_pos
  have p := pi_pos
  have e := (zanka_sredisce 1 I hR).1
  have f : mu0 * I / (2 * R) = π * (mu0 * I / (2 * π * R)) := by field_simp
  refine ⟨e, f, ?_⟩
  have q : 0 < mu0 * I / (2 * π * R) := by positivity
  rw [e, f]; intro h; nlinarith [pi_gt_three]

example := napaka_zanka one_pos one_pos

/-- Napaka 3: z vsem tokom bi polje proti osi raslo čez vse meje, pravo polje gre proti 0.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#napaka-tok
besedilo: »Pot znotraj vodnika objame le delež $r^2/R^2$ toka. Kdor vzame ves tok, dobi polje, ki proti osi neskončno naraste, v resnici pa je v osi nič.« -/
theorem napaka_tok {I R : ℝ} {b : ℝ → ℝ} (hI : 0 < I) (hR : 0 < R) (h : Osno (jValj I R) b) : (∀ r, 0 < r → r ≤ R → jValj I R r = I * (r ^ 2 / R ^ 2)) ∧
    Tendsto (fun r => mu0 * I / (2 * π * r)) (nhdsWithin 0 (Set.Ioi 0)) atTop ∧ Tendsto b (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
  have m := mu0_pos
  have p := pi_pos
  refine ⟨fun _ _ x => valj_n hR x, ?_, ?_⟩
  · have t : Tendsto (fun r : ℝ => mu0 * I / (2 * π) * r⁻¹) (nhdsWithin 0 (Set.Ioi 0)) atTop := tendsto_inv_nhdsGT_zero.const_mul_atTop (by positivity)
    exact t.congr fun r => by ring
  · have t : Tendsto (fun r : ℝ => mu0 * I / (2 * π * R ^ 2) * r) (nhdsWithin 0 (Set.Ioi 0)) (nhds 0) := by
      have : Tendsto (fun r : ℝ => mu0 * I / (2 * π * R ^ 2) * r) (nhds 0) (nhds (mu0 * I / (2 * π * R ^ 2) * 0)) := tendsto_id.const_mul _
      rw [mul_zero] at this; exact this.mono_left nhdsWithin_le_nhds
    refine t.congr' ?_
    filter_upwards [Ioc_mem_nhdsGT hR] with r hr
    rw [debel_znotraj hR h hr.1 hr.2]; ring

example := (napaka_tok one_pos two_pos (osno_je (jValj 1 2))).1 1 one_pos (by norm_num)

/-- Napaka 4: polje enega kabla je 240 µT, vsota vektorjev obeh pa približno 24 µT, ne 2·240 µT.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#napaka-vektorji
besedilo: »Pri dveh kablih z nasprotnima tokovoma »$2 \cdot 240\,\mu\mathrm{T}$« ni pravilno; seštevamo vektorje,« -/
theorem napaka_vektorji {B : ℝ} (h : Dolg 1200 1.0 B) : B = 240 * 10 ^ (-6 : ℤ) ∧ √((par 1200 0.10 1.0).1 ^ 2 + (par 1200 0.10 1.0).2 ^ 2) < 2 * 240 * 10 ^ (-6 : ℤ) / 20 := by
  refine ⟨(primer1_2 h).2.2, ?_⟩
  have k := par_st (show (0 : ℝ) < 1.0 by norm_num)
  rw [koren (y := (par 1200 0.10 1.0).2) (by rw [k]; norm_num) (by rw [show (par 1200 0.10 1.0).1 = 0 by rw [par_eq (by norm_num)]]; ring), k]; norm_num

example := napaka_vektorji (dolg_je (by norm_num) 1200)

/-- Povzetek 3: odsek, dolg vodnik, zanka na osi in v središču.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#povzetek-3
besedilo: »Odsek: $B = \frac{\mu_0 I}{4\pi a}(\sin\beta_1 + \sin\beta_2)$; dolg vodnik $\mu_0 I/(2\pi a)$; zanka na osi $\mu_0 I R^2/(2(R^2 + z^2)^{3/2})$, v središču $\mu_0 I/(2R)$.« -/
theorem povzetek_3 {a β₁ β₂ I R B : ℝ} (z : ℝ) (ha : 0 < a) (h1 : |β₁| < π / 2) (h2 : |β₂| < π / 2) (hR : 0 < R) (h : Dolg I a B) :
    odsek I a (-(a * tan β₁)) (a * tan β₂) = mu0 * I / (4 * π * a) * (sin β₁ + sin β₂) ∧ B = mu0 * I / (2 * π * a) ∧
    biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 = mu0 * I * R ^ 2 / (2 * (R ^ 2 + z ^ 2) ^ (3 / 2 : ℝ)) ∧
    biot I (krog R) (krog' R) ![0, 0, 0] 0 (2 * π) 2 = mu0 * I / (2 * R) :=
  ⟨odsek_kota I ha h1 h2, dolg_B ha h, (zanka_os I R z).1, (zanka_sredisce 1 I hR).1⟩

example := povzetek_3 (β₁ := 0) (β₂ := 0) 1 one_pos (by simp [pi_pos]) (by simp [pi_pos]) one_pos (dolg_je one_pos 2)

/-- Povzetek 4: Amperov zakon za ravne vodnike in poljubno pot; ob osni simetriji iz njega sledi B.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#povzetek-4
besedilo: »Amper: $\oint \vec{B} \cdot \mathrm{d}\vec{s} = \mu_0 I_{obj}$« -/
theorem povzetek_4 {m : ℕ} {x y : ℝ → ℝ} (p q I : Fin m → ℝ) (S : Finset (Fin m)) (h1 : ∀ k ∈ S, Obhod (p k) (q k) x y 1) (h0 : ∀ k ∉ S, Obhod (p k) (q k) x y 0) :
    krivuljni (fun x y => ∑ k, vod (p k) (q k) (I k) x y) x y = mu0 * ∑ k ∈ S, I k ∧
    ∀ (J b : ℝ → ℝ) (r : ℝ), Osno J b → 0 < r → b r = mu0 * J r / (2 * π * r) := ⟨amper_zakon p q I S h1 h0, fun _ _ _ h hr => osno_B h hr⟩

example := povzetek_4 (![0, 3]) (![0, 0]) (![1, 2]) {0} (x := fun t => cos (2 * π * t)) (y := fun t => sin (2 * π * t))
  (fun k hk => by fin_cases k <;> simp at hk ⊢; exact krog_obhod) (fun k hk => by fin_cases k <;> simp at hk ⊢; exact zunaj3)

/-- Povzetek 6: par nasprotnih tokov od daleč (razmerje polja in približka gre proti 1).
trditev: UNI-ULFE-OE2/magnetno-polje-toka#povzetek-6
besedilo: »Par nasprotnih tokov: od daleč $B \approx \mu_0 I d/(2\pi h^2)$.« -/
theorem povzetek_6 {I d : ℝ} (hI : 0 < I) (hd : 0 < d) : Tendsto (fun h => (par I d h).2 / (mu0 * I * d / (2 * π * h ^ 2))) atTop (nhds 1) := (obrazci_3 hI hd).2.2

example := povzetek_6 one_pos one_pos

/-- Povzetek 5: debel vodnik znotraj, toroid, koaksialni kabel zunaj.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#povzetek-5
besedilo: »Debel vodnik: znotraj $\mu_0 I r/(2\pi R^2)$; toroid $\mu_0 N I/(2\pi r)$; koaksialni kabel zunaj nič.« -/
theorem povzetek_5 {N : ℕ} {I R r₁ r₂ a b c r s t : ℝ} {B T K : ℝ → ℝ} (hR : 0 < R) (h : Osno (jValj I R) B) (hr : 0 < r) (hr' : r ≤ R) (h1 : 0 < r₁)
    (hT : Osno (jToroid N I r₁ r₂) T) (hs : r₁ ≤ s) (hs' : s ≤ r₂) (ha : 0 < a) (hab : a < b) (hbc : b < c) (hK : Osno (jKabel I a b c) K) (ht : c ≤ t) :
    B r = mu0 * I * r / (2 * π * R ^ 2) ∧ T s = mu0 * N * I / (2 * π * s) ∧ K t = 0 :=
  ⟨debel_znotraj hR h hr hr', toroid_B h1 hT hs hs', (koaksialni ha hab hbc hK ht).2.2⟩

example := povzetek_5 (N := 3) (I := 2) (r := 1) (s := 1) (t := 4) two_pos (osno_je (jValj 2 2)) one_pos (by norm_num) one_pos (osno_je (jToroid 3 2 1 2)) le_rfl (by norm_num)
  one_pos one_lt_two (by norm_num : (2 : ℝ) < 3) (osno_je _) (by norm_num)

/-! ## Naloga 1: koaksialni kabel -/

/-- Naloga 1, korak 1: krožni integral po krožnici s polmerom r.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal1-1
besedilo: »$\oint \vec{B} \cdot \mathrm{d}\vec{s} = B \cdot 2\pi r = \mu_0 I_{obj}(r)$.« -/
theorem nal1_1 {I a b c r : ℝ} {B : ℝ → ℝ} (h : Osno (jKabel I a b c) B) (hr : 0 < r) : poKrogu (krozno B) r = B r * (2 * π * r) ∧
    B r * (2 * π * r) = mu0 * jKabel I a b c r := ⟨krog_int B hr, by rw [← krog_int B hr, h r hr]⟩

example := nal1_1 (osno_je (jKabel 5 1 2 3)) one_pos

/-- pomozno -/
theorem kabel_n {I a b c r : ℝ} (ha : 0 < a) (hab : a < b) (hbc : b < c) (hr : r ≤ a) : jKabel I a b c r = I * (r ^ 2 / a ^ 2) := by
  rw [jKabel, valj_n ha hr, min_eq_left (by linarith : r ≤ c), min_eq_left (by linarith : r ≤ b)]; ring
/-- pomozno -/
theorem kabel_v {I a b c r : ℝ} (ha : 0 < a) (hbc : b < c) (hr : a ≤ r) (hr' : r ≤ b) : jKabel I a b c r = I := by
  rw [jKabel, valj_z ha hr, min_eq_left (by linarith : r ≤ c), min_eq_left hr']; ring
/-- pomozno -/
theorem kabel_c {I a b c r : ℝ} (ha : 0 < a) (hab : a < b) (hbc : b < c) (hr : b ≤ r) (hr' : r ≤ c) :
    jKabel I a b c r = I * (1 - (r ^ 2 - b ^ 2) / (c ^ 2 - b ^ 2)) := by
  have p : c ^ 2 - b ^ 2 ≠ 0 := by nlinarith
  rw [jKabel, valj_z ha (by linarith), min_eq_left hr', min_eq_right hr, ← mul_sub, ← mul_sub]; field_simp

/-- Kabel iz naloge: a = 1,0 mm, b = 3,5 mm, c = 4,0 mm, tok 10. -/
def Kabel (B : ℝ → ℝ) : Prop := Osno (jKabel 10 (1.0 * 10 ^ (-3 : ℤ)) (3.5 * 10 ^ (-3 : ℤ)) (4.0 * 10 ^ (-3 : ℤ))) B
/-- pomozno -/
theorem kabel_je : Kabel (fun r => mu0 * jKabel 10 (1.0 * 10 ^ (-3 : ℤ)) (3.5 * 10 ^ (-3 : ℤ)) (4.0 * 10 ^ (-3 : ℤ)) r / (2 * π * r)) := osno_je _
/-- pomozno -/
theorem kabel_B {B : ℝ → ℝ} (h : Kabel B) {r : ℝ} (hr : 0 < r) :
    B r = 2 * 10 ^ (-7 : ℤ) * jKabel 10 (1.0 * 10 ^ (-3 : ℤ)) (3.5 * 10 ^ (-3 : ℤ)) (4.0 * 10 ^ (-3 : ℤ)) r / r := by rw [osno_B h hr, kon2]

/-- Naloga 1, korak 2: v notranjem vodniku, splošno in pri 0,50 mm.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal1-2
besedilo: »$r \le a$: $I_{obj} = I r^2/a^2$, zato $B = \mu_0 I r/(2\pi a^2)$. Pri $0{,}50\,\mathrm{mm}$: $B = 2 \cdot 10^{-7} \cdot 10 \cdot 0{,}0005/0{,}001^2\,\mathrm{T} = 1{,}0\,\mathrm{mT}$.« -/
theorem nal1_2 {I a b c r : ℝ} {B K : ℝ → ℝ} (ha : 0 < a) (hab : a < b) (hbc : b < c) (h : Osno (jKabel I a b c) B) (hr : 0 < r) (hr' : r ≤ a) (hK : Kabel K) :
    jKabel I a b c r = I * r ^ 2 / a ^ 2 ∧ B r = mu0 * I * r / (2 * π * a ^ 2) ∧ K (0.50 * 10 ^ (-3 : ℤ)) = 2 * 10 ^ (-7 : ℤ) * 10 * 0.0005 / 0.001 ^ 2 ∧
      K (0.50 * 10 ^ (-3 : ℤ)) = 1.0 * 10 ^ (-3 : ℤ) := by
  have e := kabel_n (I := I) ha hab hbc hr'
  refine ⟨by rw [e]; ring, by rw [osno_B h hr, e]; field_simp, ?_, ?_⟩ <;>
    rw [kabel_B hK (by norm_num), kabel_n (by norm_num) (by norm_num) (by norm_num) (by norm_num)] <;> norm_num

example := nal1_2 two_pos (by norm_num : (2 : ℝ) < 3) (by norm_num : (3 : ℝ) < 4) (osno_je (jKabel 5 2 3 4)) one_pos (by norm_num) kabel_je

/-- Naloga 1, korak 3: med vodnikoma, splošno in pri 2,0 mm.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal1-3
besedilo: »$a \le r \le b$: $I_{obj} = I$, $B = \mu_0 I/(2\pi r)$. Pri $2{,}0\,\mathrm{mm}$: $B = 2 \cdot 10^{-7} \cdot 10/0{,}002\,\mathrm{T} = 1{,}0\,\mathrm{mT}$.« -/
theorem nal1_3 {I a b c r : ℝ} {B K : ℝ → ℝ} (ha : 0 < a) (hbc : b < c) (h : Osno (jKabel I a b c) B) (hr : a ≤ r) (hr' : r ≤ b) (hK : Kabel K) :
    jKabel I a b c r = I ∧ B r = mu0 * I / (2 * π * r) ∧ K (2.0 * 10 ^ (-3 : ℤ)) = 2 * 10 ^ (-7 : ℤ) * 10 / 0.002 ∧ K (2.0 * 10 ^ (-3 : ℤ)) = 1.0 * 10 ^ (-3 : ℤ) := by
  have e := kabel_v (I := I) ha hbc hr hr'
  refine ⟨e, by rw [osno_B h (by linarith), e], ?_, ?_⟩ <;>
    rw [kabel_B hK (by norm_num), kabel_v (by norm_num) (by norm_num) (by norm_num) (by norm_num)] <;> norm_num

example := nal1_3 one_pos (by norm_num : (3 : ℝ) < 4) (osno_je (jKabel 5 1 3 4)) (by norm_num : (1 : ℝ) ≤ 2) (by norm_num) kabel_je

/-- Naloga 1, korak 4: v cevi.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal1-4
besedilo: »zato $I_{obj} = I\left(1 - \frac{r^2 - b^2}{c^2 - b^2}\right) = I\,\frac{c^2 - r^2}{c^2 - b^2}$ in $B = \frac{\mu_0 I}{2\pi r} \cdot \frac{c^2 - r^2}{c^2 - b^2}$.« -/
theorem nal1_4 {I a b c r : ℝ} {B : ℝ → ℝ} (ha : 0 < a) (hab : a < b) (hbc : b < c) (h : Osno (jKabel I a b c) B) (hr : b ≤ r) (hr' : r ≤ c) :
    jKabel I a b c r = I * (1 - (r ^ 2 - b ^ 2) / (c ^ 2 - b ^ 2)) ∧ I * (1 - (r ^ 2 - b ^ 2) / (c ^ 2 - b ^ 2)) = I * ((c ^ 2 - r ^ 2) / (c ^ 2 - b ^ 2)) ∧
      B r = mu0 * I / (2 * π * r) * ((c ^ 2 - r ^ 2) / (c ^ 2 - b ^ 2)) := by
  have p : c ^ 2 - b ^ 2 ≠ 0 := by nlinarith
  have e := kabel_c (I := I) ha hab hbc hr hr'
  have f : I * (1 - (r ^ 2 - b ^ 2) / (c ^ 2 - b ^ 2)) = I * ((c ^ 2 - r ^ 2) / (c ^ 2 - b ^ 2)) := by congr 1; field_simp; ring
  exact ⟨e, f, by rw [osno_B h (by linarith), e, f]; ring⟩

example := nal1_4 one_pos one_lt_two (by norm_num : (2 : ℝ) < 4) (osno_je (jKabel 5 1 2 4)) (by norm_num : (2 : ℝ) ≤ 3) (by norm_num)

/-- pomozno -/
theorem kabel_38 : jKabel 10 (1.0 * 10 ^ (-3 : ℤ)) (3.5 * 10 ^ (-3 : ℤ)) (4.0 * 10 ^ (-3 : ℤ)) (3.8 * 10 ^ (-3 : ℤ)) = 4.16 := by
  rw [kabel_c (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)]; norm_num

/-- Naloga 1, korak 5: pri 3,8 mm (kvadrati polmerov v mm²).
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal1-5
besedilo: »Pri $3{,}8\,\mathrm{mm}$: $\frac{16 - 14{,}44}{16 - 12{,}25} = 0{,}416$, torej $I_{obj} = 4{,}16\,\mathrm{A}$ in $B = 2 \cdot 10^{-7} \cdot 4{,}16/0{,}0038\,\mathrm{T} \approx 0{,}219\,\mathrm{mT}$.« -/
theorem nal1_5 {B : ℝ → ℝ} (h : Kabel B) : ((4.0 ^ 2 - 3.8 ^ 2) / (4.0 ^ 2 - 3.5 ^ 2) : ℝ) = (16 - 14.44) / (16 - 12.25) ∧ ((16 - 14.44) / (16 - 12.25) : ℝ) = 0.416 ∧
    jKabel 10 (1.0 * 10 ^ (-3 : ℤ)) (3.5 * 10 ^ (-3 : ℤ)) (4.0 * 10 ^ (-3 : ℤ)) (3.8 * 10 ^ (-3 : ℤ)) = 4.16 ∧
    B (3.8 * 10 ^ (-3 : ℤ)) = 2 * 10 ^ (-7 : ℤ) * 4.16 / 0.0038 ∧ |B (3.8 * 10 ^ (-3 : ℤ)) - 0.219 * 10 ^ (-3 : ℤ)| ≤ 0.0005 * 10 ^ (-3 : ℤ) := by
  rw [kabel_B h (by norm_num), kabel_38]; norm_num [abs_le]

example := nal1_5 kabel_je

/-- Naloga 1, korak 6: zunaj kabla.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal1-6
besedilo: »$r \ge c$: $I_{obj} = I - I = 0$, zato $B = 0$; tudi pri $5{,}0\,\mathrm{mm}$.« -/
theorem nal1_6 {I a b c r : ℝ} {B K : ℝ → ℝ} (ha : 0 < a) (hab : a < b) (hbc : b < c) (h : Osno (jKabel I a b c) B) (hr : c ≤ r) (hK : Kabel K) :
    jKabel I a b c r = I - I ∧ I - I = 0 ∧ B r = 0 ∧ K (5.0 * 10 ^ (-3 : ℤ)) = 0 := by
  obtain ⟨x, -, y⟩ := koaksialni ha hab hbc h hr
  exact ⟨x, sub_self I, y, (koaksialni (by norm_num) (by norm_num) (by norm_num) hK (by norm_num)).2.2⟩

example := nal1_6 one_pos one_lt_two (by norm_num : (2 : ℝ) < 3) (osno_je (jKabel 5 1 2 3)) (by norm_num : (3 : ℝ) ≤ 4) kabel_je

/-- Naloga 1, korak 7: znotraj polje raste, za r ≥ a se objeti tok ne povečuje, zato je B(r) ≤ B(a) za vsak r.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal1-7
besedilo: »Polje znotraj narašča, za $r > a$ pada. Največje je na površini notranjega vodnika: $B(a) = 2 \cdot 10^{-7} \cdot 10/0{,}001\,\mathrm{T} = 2{,}0\,\mathrm{mT}$.« -/
theorem nal1_7 {B : ℝ → ℝ} (h : Kabel B) : (∀ r s, 0 < r → r < s → s ≤ 1.0 * 10 ^ (-3 : ℤ) → B r < B s) ∧
    (∀ r s, 1.0 * 10 ^ (-3 : ℤ) ≤ r → r < s → s ≤ 4.0 * 10 ^ (-3 : ℤ) → B s < B r) ∧ (∀ r, 0 < r → B r ≤ B (1.0 * 10 ^ (-3 : ℤ))) ∧
    B (1.0 * 10 ^ (-3 : ℤ)) = 2 * 10 ^ (-7 : ℤ) * 10 / 0.001 ∧ B (1.0 * 10 ^ (-3 : ℤ)) = 2.0 * 10 ^ (-3 : ℤ) := by
  have v : B (1.0 * 10 ^ (-3 : ℤ)) = 2 * 10 ^ (-7 : ℤ) * 10 / 0.001 := by
    rw [kabel_B h (by norm_num), kabel_v (by norm_num) (by norm_num) le_rfl (by norm_num)]; norm_num
  have n : ∀ r, 0 < r → r ≤ 1.0 * 10 ^ (-3 : ℤ) → B r = 2 * r := fun r hr hr' => by
    rw [kabel_B h hr, kabel_n (by norm_num) (by norm_num) (by norm_num) hr']; field_simp; norm_num
  have j : ∀ r s, 1.0 * 10 ^ (-3 : ℤ) ≤ r → r ≤ s → s ≤ 4.0 * 10 ^ (-3 : ℤ) → jKabel 10 (1.0 * 10 ^ (-3 : ℤ)) (3.5 * 10 ^ (-3 : ℤ)) (4.0 * 10 ^ (-3 : ℤ)) s ≤
      jKabel 10 (1.0 * 10 ^ (-3 : ℤ)) (3.5 * 10 ^ (-3 : ℤ)) (4.0 * 10 ^ (-3 : ℤ)) r ∧ 0 ≤ jKabel 10 (1.0 * 10 ^ (-3 : ℤ)) (3.5 * 10 ^ (-3 : ℤ)) (4.0 * 10 ^ (-3 : ℤ)) s := by
    intro r s h1 h2 h3
    have c1 : ∀ x, 3.5 * 10 ^ (-3 : ℤ) ≤ x → x ≤ 4.0 * 10 ^ (-3 : ℤ) → jKabel 10 (1.0 * 10 ^ (-3 : ℤ)) (3.5 * 10 ^ (-3 : ℤ)) (4.0 * 10 ^ (-3 : ℤ)) x =
        10 * (1 - (x ^ 2 - 0.00001225) / 0.00000375) := fun x a b => by rw [kabel_c (by norm_num) (by norm_num) (by norm_num) a b]; norm_num
    rcases le_total s (3.5 * 10 ^ (-3 : ℤ)) with c | c
    · rw [kabel_v (by norm_num) (by norm_num) (h1.trans h2) c, kabel_v (by norm_num) (by norm_num) h1 (h2.trans c)]; norm_num
    · rw [c1 s c h3]
      have q : 0 ≤ 10 * (1 - (s ^ 2 - 0.00001225) / 0.00000375) := by norm_num at c h3 ⊢; linarith [mul_nonneg (sub_nonneg.2 h3) (show 0 ≤ 1 / 250 + s by linarith)]
      refine ⟨?_, q⟩
      rcases le_total r (3.5 * 10 ^ (-3 : ℤ)) with d | d
      · rw [kabel_v (by norm_num) (by norm_num) h1 d]; norm_num at c ⊢; nlinarith
      · rw [c1 r d (h2.trans h3)]; norm_num at d ⊢; nlinarith
  have z : ∀ r s, 1.0 * 10 ^ (-3 : ℤ) ≤ r → r < s → s ≤ 4.0 * 10 ^ (-3 : ℤ) → B s < B r := fun r s h1 h2 h3 => by
    have r0 : 0 < r := lt_of_lt_of_le (by norm_num) h1
    obtain ⟨a, b⟩ := j r s h1 h2.le h3
    rw [kabel_B h r0, kabel_B h (r0.trans h2)]
    rcases b.eq_or_lt with e | e
    · rw [← e, mul_zero, zero_div]
      have : 0 < jKabel 10 (1.0 * 10 ^ (-3 : ℤ)) (3.5 * 10 ^ (-3 : ℤ)) (4.0 * 10 ^ (-3 : ℤ)) r := by
        rcases le_total r (3.5 * 10 ^ (-3 : ℤ)) with d | d
        · rw [kabel_v (by norm_num) (by norm_num) h1 d]; norm_num
        · rw [kabel_c (by norm_num) (by norm_num) (by norm_num) d (h2.le.trans h3)]
          have := h2.trans_le h3
          norm_num at d this ⊢; rw [div_lt_one (by norm_num)]; nlinarith
      positivity
    · exact lt_of_lt_of_le (div_lt_div_of_pos_left (by positivity) r0 h2) (div_le_div_of_nonneg_right (by gcongr) r0.le)
  refine ⟨fun r s h1 h2 h3 => by rw [n r h1 (h2.le.trans h3), n s (h1.trans h2) h3]; linarith, z, fun r hr => ?_, v, by rw [v]; norm_num⟩
  rcases le_total r (1.0 * 10 ^ (-3 : ℤ)) with c | c
  · rw [n r hr c, n _ (by norm_num) le_rfl]; linarith
  · rcases c.eq_or_lt with e | e
    · rw [← e]
    · rcases le_total r (4.0 * 10 ^ (-3 : ℤ)) with d | d
      · exact (z _ r le_rfl e d).le
      · rw [(koaksialni (by norm_num) (by norm_num) (by norm_num) h d).2.2, v]; norm_num

example := (nal1_7 kabel_je).2.2.1 1 one_pos

/-- Naloga 1, odgovor.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal1-8
besedilo: »Odgovor: $B$ je $1{,}0\,\mathrm{mT}$; $1{,}0\,\mathrm{mT}$; $0{,}22\,\mathrm{mT}$ in $0$. Največje polje, $2{,}0\,\mathrm{mT}$, je na površini notranjega vodnika; zunaj kabla polja ni.« -/
theorem nal1_8 {B : ℝ → ℝ} (h : Kabel B) : B (0.50 * 10 ^ (-3 : ℤ)) = 1.0 * 10 ^ (-3 : ℤ) ∧ B (2.0 * 10 ^ (-3 : ℤ)) = 1.0 * 10 ^ (-3 : ℤ) ∧
    |B (3.8 * 10 ^ (-3 : ℤ)) - 0.22 * 10 ^ (-3 : ℤ)| ≤ 0.005 * 10 ^ (-3 : ℤ) ∧ B (5.0 * 10 ^ (-3 : ℤ)) = 0 ∧ (∀ r, 0 < r → B r ≤ 2.0 * 10 ^ (-3 : ℤ)) ∧
    B (1.0 * 10 ^ (-3 : ℤ)) = 2.0 * 10 ^ (-3 : ℤ) ∧ ∀ r, 4.0 * 10 ^ (-3 : ℤ) ≤ r → B r = 0 := by
  have z : ∀ r, 4.0 * 10 ^ (-3 : ℤ) ≤ r → B r = 0 := fun r hr => (koaksialni (by norm_num) (by norm_num) (by norm_num) h hr).2.2
  obtain ⟨-, -, m, -, e⟩ := nal1_7 h
  refine ⟨(nal1_2 (r := 1) two_pos (by norm_num : (2 : ℝ) < 3) (by norm_num : (3 : ℝ) < 4) (osno_je (jKabel 5 2 3 4)) one_pos (by norm_num) h).2.2.2,
    (nal1_3 one_pos (by norm_num : (3 : ℝ) < 4) (osno_je (jKabel 5 1 3 4)) (by norm_num : (1 : ℝ) ≤ 2) (by norm_num) h).2.2.2, ?_, z _ (by norm_num),
    fun r hr => by rw [← e]; exact m r hr, e, z⟩
  rw [(nal1_5 h).2.2.2.1]; norm_num [abs_le]

example := (nal1_8 kabel_je).2.2.2.2.2.2 1 (by norm_num)

/-! ## Naloga 2: krožna zanka -/

/-- Naloga 2, korak 1.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal2-1
besedilo: »Vsak kos $\mathrm{d}\vec{l}$ je pravokoten na zveznico do točke na osi, zato je $\sin\varphi = 1$ in $\mathrm{d}B = \frac{\mu_0 I\,\mathrm{d}l}{4\pi(R^2 + z^2)}$.« -/
theorem nal2_1 {I R z : ℝ} (hI : 0 ≤ I) (hR : 0 < R) (φ : ℝ) : Kot (krog' R φ) (![0, 0, z] - krog R φ) (π / 2) ∧ sin (π / 2) = 1 ∧
    norma (prisp I (krog' R φ) (![0, 0, z] - krog R φ)) = mu0 * I * norma (krog' R φ) / (4 * π * (R ^ 2 + z ^ 2)) := by
  have k := zanka_kosi (z := z) hI hR φ
  exact ⟨⟨by positivity, by linarith [pi_pos], by rw [k.1]; simp⟩, sin_pi_div_two, k.2.1⟩

example := nal2_1 (I := 1) (z := 1) (by norm_num) one_pos 0

/-- Naloga 2, korak 3: osna komponenta; razdalja je za vse kose ista.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal2-3
besedilo: »Osna komponenta je $\mathrm{d}B \cdot \frac{R}{\sqrt{R^2 + z^2}}$; vsi kosi imajo isto razdaljo in isti kot.« -/
theorem nal2_3 {I R z : ℝ} (hI : 0 ≤ I) (hR : 0 < R) (φ ψ : ℝ) :
    prisp I (krog' R φ) (![0, 0, z] - krog R φ) 2 = norma (prisp I (krog' R φ) (![0, 0, z] - krog R φ)) * (R / √(R ^ 2 + z ^ 2)) ∧
    norma (![0, 0, z] - krog R φ) = norma (![0, 0, z] - krog R ψ) ∧ prisp I (krog' R φ) (![0, 0, z] - krog R φ) 2 = prisp I (krog' R ψ) (![0, 0, z] - krog R ψ) 2 :=
  ⟨(zanka_kosi hI hR φ).2.2.2.2.1, by rw [zanka_n, zanka_n], by rw [zanka_f, zanka_f]; rfl⟩

example := nal2_3 (I := 1) (z := 1) (by norm_num) one_pos 0 1

/-- Naloga 2, korak 4.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal2-4
besedilo: »Seštejemo po obsegu, $\oint \mathrm{d}l = 2\pi R$: $B = \frac{\mu_0 I}{4\pi(R^2 + z^2)} \cdot \frac{R}{\sqrt{R^2 + z^2}} \cdot 2\pi R = \frac{\mu_0 I R^2}{2(R^2 + z^2)^{3/2}}$.« -/
theorem nal2_4 {I R z : ℝ} (hR : 0 < R) : ∫ φ in (0 : ℝ)..(2 * π), norma (krog' R φ) = 2 * π * R ∧
    biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 = mu0 * I / (4 * π * (R ^ 2 + z ^ 2)) * (R / √(R ^ 2 + z ^ 2)) * (2 * π * R) ∧
    biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 = mu0 * I * R ^ 2 / (2 * (R ^ 2 + z ^ 2) ^ (3 / 2 : ℝ)) := by
  have p := pi_pos
  have s : 0 < √(R ^ 2 + z ^ 2) := Real.sqrt_pos.2 (by positivity)
  refine ⟨(zanka_kosi (I := 0) (z := z) le_rfl hR 0).2.2.2.2.2, ?_, (zanka_os I R z).1⟩
  rw [zanka_B, ← Real.sq_sqrt (show 0 ≤ R ^ 2 + z ^ 2 by positivity)]
  rw [Real.sqrt_sq s.le]; field_simp; norm_num

example := nal2_4 (I := 1) (z := 1) one_pos

/-- Naloga 2, korak 5: razmerje polja in približka μ₀m/(2πz³), m = IπR², gre proti 1, ko gre z → ∞.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal2-5
besedilo: »Za $z \gg R$ je $(R^2 + z^2)^{3/2} \approx z^3$, torej $B \approx \frac{\mu_0 I R^2}{2z^3} = \frac{\mu_0 I\pi R^2}{2\pi z^3} = \frac{\mu_0 m}{2\pi z^3}$.« -/
theorem nal2_5 {I R m : ℝ} (hI : 0 < I) (hR : 0 < R) (hm : m = I * π * R ^ 2) : (∀ z : ℝ, z ≠ 0 → mu0 * I * R ^ 2 / (2 * z ^ 3) = mu0 * I * π * R ^ 2 / (2 * π * z ^ 3) ∧
      mu0 * I * π * R ^ 2 / (2 * π * z ^ 3) = mu0 * m / (2 * π * z ^ 3)) ∧
    Tendsto (fun z => (R ^ 2 + z ^ 2) ^ (3 / 2 : ℝ) / z ^ 3) atTop (nhds 1) ∧
    Tendsto (fun z => biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 / (mu0 * m / (2 * π * z ^ 3))) atTop (nhds 1) := by
  have u := mu0_pos
  have p := pi_pos
  have t := (ena hR).pow 3
  rw [one_pow] at t
  refine ⟨fun z hz => ⟨by field_simp, by rw [hm]; ring⟩, ?_, ?_⟩
  · have t' := t.inv₀ one_ne_zero
    rw [inv_one] at t'
    refine t'.congr fun z => ?_
    rw [pot32 (by positivity), div_pow, inv_div, add_comm (z ^ 2)]
  · refine t.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with z hz
    have s : 0 < √(R ^ 2 + z ^ 2) := Real.sqrt_pos.2 (by positivity)
    rw [zanka_B, hm, add_comm (z ^ 2), div_pow]; field_simp

example := (nal2_5 one_pos one_pos rfl).1 2 two_ne_zero

/-- Naloga 2, odgovor: obrazec in končna neničelna limita B·z³.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#nal2-7
besedilo: »$B = \mu_0 I R^2/(2(R^2 + z^2)^{3/2})$; daleč od zanke pada z $1/z^3$« -/
theorem nal2_7 {I R : ℝ} (hI : 0 < I) (hR : 0 < R) : (∀ z, biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 = mu0 * I * R ^ 2 / (2 * (R ^ 2 + z ^ 2) ^ (3 / 2 : ℝ))) ∧
    ∃ c, 0 < c ∧ Tendsto (fun z => biot I (krog R) (krog' R) ![0, 0, z] 0 (2 * π) 2 * z ^ 3) atTop (nhds c) :=
  ⟨fun z => (zanka_os I R z).1, _, (zanka_dalec hI hR).2.1, dalec I R⟩

example := nal2_7 one_pos one_pos

/-! ## Korak za korakom: kvadratna zanka -/

/-- Štiri stranice kvadrata s stranico 2a v ravnini z = 0 s središčem v izhodišču, prehojene v isti smeri: polje v središču. -/
noncomputable def kvadrat (I a : ℝ) (i : Fin 3) : ℝ :=
  biot I (fun s => ![s, -a, 0]) (fun _ => ![1, 0, 0]) 0 (-a) a i + biot I (fun s => ![a, s, 0]) (fun _ => ![0, 1, 0]) 0 (-a) a i +
  biot I (fun s => ![-s, a, 0]) (fun _ => ![-1, 0, 0]) 0 (-a) a i + biot I (fun s => ![-a, -s, 0]) (fun _ => ![0, -1, 0]) 0 (-a) a i
/-- pomozno -/
theorem kv_f {I a : ℝ} (γ : Fin 3 → ℝ) (dl : Fin 3 → ℝ) (s : ℝ) (h : γ 0 ^ 2 + γ 1 ^ 2 + γ 2 ^ 2 = s ^ 2 + a ^ 2) (c0 : (dl ⨯₃ γ) 2 = -a) :
    prisp I dl (0 - γ) 2 = mu0 * I / (4 * π) * (a / √(s ^ 2 + a ^ 2) ^ 3) := by
  have n : norma (0 - γ) = √(s ^ 2 + a ^ 2) := by rw [norma, dot3, ← h]; congr 1; simp; ring
  rw [prisp_eq, n, zero_sub, map_neg, Pi.smul_apply, Pi.neg_apply, c0, smul_eq_mul]; ring
/-- pomozno -/
theorem kvadrat_eq (I a : ℝ) : kvadrat I a 2 = 4 * odsek I a (-a) a := by
  rw [kvadrat, odsek]; simp only [biot, odsek_f]
  rw [funext fun s : ℝ => kv_f (I := I) (a := a) ![s, -a, 0] ![1, 0, 0] s (by simp) (by simp [cross_apply]),
    funext fun s : ℝ => kv_f (I := I) (a := a) ![a, s, 0] ![0, 1, 0] s (by simp; ring) (by simp [cross_apply]),
    funext fun s : ℝ => kv_f (I := I) (a := a) ![-s, a, 0] ![-1, 0, 0] s (by simp) (by simp [cross_apply]),
    funext fun s : ℝ => kv_f (I := I) (a := a) ![-a, -s, 0] ![0, -1, 0] s (by simp; ring) (by simp [cross_apply])]
  ring

/-- Korak 1: središče je od stranice oddaljeno polovico stranice.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kvadrat-1
besedilo: »Vsaka stranica je odsek; središče je od nje oddaljeno $a = 0{,}10\,\mathrm{m}$.« -/
theorem kvadrat_1 : (0.20 / 2 : ℝ) = 0.10 ∧ (∀ s : ℝ, 0.10 ≤ norma (0 - ![s, -0.10, 0])) ∧ norma (0 - ![0, -0.10, 0]) = 0.10 := by
  have n : ∀ s : ℝ, norma (0 - ![s, -0.10, 0]) = √(s ^ 2 + 0.10 ^ 2) := fun s => by rw [norma, dot3]; congr 1; simp; ring
  refine ⟨by norm_num, fun s => ?_, by rw [n]; exact koren (by norm_num) (by norm_num)⟩
  rw [n]; exact Real.le_sqrt_of_sq_le (by nlinarith [sq_nonneg s])

/-- Korak 2: konca stranice sta pri ±a = ±a tan 45°.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kvadrat-2
besedilo: »Konca stranice vidimo iz središča pod kotoma $\beta_1 = \beta_2 = 45^\circ$.« -/
theorem kvadrat_2 {β : ℝ} (h : |β| < π / 2) : 0.10 * tan β = 0.10 ↔ β = π / 4 := by
  rw [abs_lt] at h
  constructor
  · intro e
    refine injOn_tan (Set.mem_Ioo.2 h) (Set.mem_Ioo.2 ⟨by linarith [pi_pos], by linarith [pi_pos]⟩) ?_
    rw [tan_pi_div_four]; linarith
  · rintro rfl; rw [tan_pi_div_four, mul_one]

example := kvadrat_2 (β := π / 4) (by rw [abs_of_pos (by positivity)]; linarith [pi_pos])

/-- pomozno -/
theorem stranica : odsek 5.0 0.10 (-0.10) 0.10 = 10 ^ (-7 : ℤ) * 5.0 / 0.10 * (2 * sin (π / 4)) := by
  have k : |π / 4| < π / 2 := by rw [abs_of_pos (by positivity)]; linarith [pi_pos]
  have e := odsek_kota (β₁ := π / 4) (β₂ := π / 4) 5.0 (show (0 : ℝ) < 0.10 by norm_num) k k
  rw [tan_pi_div_four, mul_one] at e
  have := pi_ne_zero
  rw [e, mu0]; field_simp; ring
/-- pomozno -/
theorem stranica_m : 7.071 * 10 ^ (-6 : ℤ) < odsek 5.0 0.10 (-0.10) 0.10 ∧ odsek 5.0 0.10 (-0.10) 0.10 < 7.0711 * 10 ^ (-6 : ℤ) := by
  have a : (1.41421 : ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √2 < (1.41422 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [stranica, sin_pi_div_four]; norm_num at a b ⊢; constructor <;> linarith

/-- Korak 3: ena stranica.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kvadrat-3
besedilo: »Ena stranica: $B_s = 10^{-7} \cdot 5{,}0/0{,}10 \cdot 2\sin 45^\circ\,\mathrm{T} \approx 7{,}07\,\mu\mathrm{T}$.« -/
theorem kvadrat_3 : odsek 5.0 0.10 (-0.10) 0.10 = 10 ^ (-7 : ℤ) * 5.0 / 0.10 * (2 * sin (π / 4)) ∧ |odsek 5.0 0.10 (-0.10) 0.10 - 7.07 * 10 ^ (-6 : ℤ)| ≤ 0.005 * 10 ^ (-6 : ℤ) := by
  obtain ⟨a, b⟩ := stranica_m
  refine ⟨stranica, ?_⟩
  rw [abs_le]; norm_num at a b ⊢; constructor <;> linarith

/-- Korak 4: vsaka stranica da isto komponento z, prečnih komponent ni; skupaj štirikratnik.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kvadrat-4
besedilo: »Vse štiri stranice dajo polje v isto smer: $B = 4B_s \approx 28{,}3\,\mu\mathrm{T}$.« -/
theorem kvadrat_4 : kvadrat 5.0 0.10 2 = 4 * odsek 5.0 0.10 (-0.10) 0.10 ∧ |kvadrat 5.0 0.10 2 - 28.3 * 10 ^ (-6 : ℤ)| ≤ 0.05 * 10 ^ (-6 : ℤ) ∧
    kvadrat 5.0 0.10 0 = 0 ∧ kvadrat 5.0 0.10 1 = 0 := by
  obtain ⟨a, b⟩ := stranica_m
  refine ⟨kvadrat_eq _ _, ?_, ?_, ?_⟩
  · rw [kvadrat_eq, abs_le]; norm_num at a b ⊢; constructor <;> linarith
  · simp [kvadrat, biot, prisp_eq, cross_apply]
  · simp [kvadrat, biot, prisp_eq, cross_apply]

/-- Korak 5: včrtana krožna zanka ima v središču večje polje.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kvadrat-5
besedilo: »Za primerjavo, včrtana krožna zanka s polmerom $0{,}10\,\mathrm{m}$: $\mu_0 I/(2R) \approx 31{,}4\,\mu\mathrm{T}$« -/
theorem kvadrat_5 : biot 5.0 (krog 0.10) (krog' 0.10) ![0, 0, 0] 0 (2 * π) 2 = mu0 * 5.0 / (2 * 0.10) ∧ |mu0 * 5.0 / (2 * 0.10) - 31.4 * 10 ^ (-6 : ℤ)| ≤ 0.05 * 10 ^ (-6 : ℤ) ∧
    kvadrat 5.0 0.10 2 < mu0 * 5.0 / (2 * 0.10) := by
  have e : mu0 * 5.0 / (2 * 0.10) = 10 ^ (-5 : ℤ) * π := by unfold mu0; norm_num; ring
  obtain ⟨a, b⟩ := stranica_m
  refine ⟨(zanka_sredisce 1 5.0 (by norm_num)).1, ?_, ?_⟩
  · rw [e, abs_le]; norm_num; constructor <;> linarith [pi_gt_d4, pi_lt_d4]
  · rw [e, kvadrat_eq]; norm_num at a b ⊢; linarith [pi_gt_d4]

/-! ## Preveri se -/

/-- Vprašanje 1: trije vodniki v poti, četrti zunaj; integral je μ₀·6 ne glede na tok I₄ zunanjega vodnika.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kviz-amper
besedilo: »Objeti tok je $5 + 3 - 2 = 6\,\mathrm{A}$. Zunanji vodnik spremeni polje na poti, ne pa integrala.« -/
theorem kviz_amper {x y : ℝ → ℝ} (p q : Fin 4 → ℝ) (I₄ : ℝ) (h : ∀ k, k ≠ 3 → Obhod (p k) (q k) x y 1) (h3 : Obhod (p 3) (q 3) x y 0) :
    (5 + 3 - 2 : ℝ) = 6 ∧ krivuljni (fun x y => ∑ k, vod (p k) (q k) (![5, 3, -2, I₄] k) x y) x y = mu0 * 6 := by
  refine ⟨by norm_num, ?_⟩
  rw [amper p q _ (fun k => if k = 3 then 0 else 1) fun k => by
    by_cases hk : k = 3
    · simp only [hk, ite_true]; exact h3
    · simp only [hk, ite_false]; exact h k hk]
  simp [Fin.sum_univ_four]; exact Or.inl (by norm_num)

example := kviz_amper (![0, 0, 0, 3]) (![0, 0, 0, 0]) 10 (fun k hk => by fin_cases k <;> first | exact krog_obhod | exact absurd rfl hk) zunaj3

/-- Vprašanje 2: vrstni red polj središče zanke, raven vodnik, kabel zunaj.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kviz-vrstni-red
besedilo: »$\mu_0 I/(2R) > \mu_0 I/(2\pi R) > 0$.« -/
theorem kviz_vrstni_red {I R a b c B : ℝ} {K : ℝ → ℝ} (hI : 0 < I) (hR : 0 < R) (h : Dolg I R B) (ha : 0 < a) (hab : a < b) (hbc : b < c) (hK : Osno (jKabel I a b c) K)
    (hr : c ≤ R) : mu0 * I / (2 * R) > mu0 * I / (2 * π * R) ∧ mu0 * I / (2 * π * R) > 0 ∧ biot I (krog R) (krog' R) ![0, 0, 0] 0 (2 * π) 2 > B ∧ B > K R := by
  have m := mu0_pos
  have p := pi_pos
  have q : 0 < mu0 * I / (2 * π * R) := by positivity
  have f : mu0 * I / (2 * R) = π * (mu0 * I / (2 * π * R)) := by field_simp
  have g : mu0 * I / (2 * R) > mu0 * I / (2 * π * R) := by rw [f]; nlinarith [pi_gt_three]
  exact ⟨g, q, by rw [(zanka_sredisce 1 I hR).1, dolg_B hR h]; exact g, by rw [dolg_B hR h, (koaksialni ha hab hbc hK hr).2.2]; exact q⟩

example := kviz_vrstni_red (I := 5) (R := 4) (by norm_num) (by norm_num) (dolg_je (by norm_num) 5) one_pos one_lt_two (by norm_num : (2 : ℝ) < 3) (osno_je _) (by norm_num)

/-- Vprašanje 3: dvakrat večja razdalja da četrtino približka.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kviz-cetrtina
besedilo: »Od daleč $B \approx \mu_0 I d/(2\pi h^2)$, zato podvojitev $h$ da četrtino polja.« -/
theorem kviz_cetrtina {I d : ℝ} (hI : 0 < I) (hd : 0 < d) : (∀ h : ℝ, h ≠ 0 → mu0 * I * d / (2 * π * (2 * h) ^ 2) = mu0 * I * d / (2 * π * h ^ 2) / 4) ∧
    Tendsto (fun h => (par I d h).2 / (mu0 * I * d / (2 * π * h ^ 2))) atTop (nhds 1) :=
  ⟨fun h hh => by have := pi_ne_zero; field_simp; norm_num, (obrazci_3 hI hd).2.2⟩

example := (kviz_cetrtina one_pos one_pos).1 1 one_ne_zero

/-- Vprašanje 4: toroid s 1000 ovoji pri r = 0,10.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kviz-toroid
besedilo: »$B = \mu_0 N I/(2\pi r) = 2 \cdot 10^{-7} \cdot 1000 \cdot 0{,}50/0{,}10\,\mathrm{T} = 1{,}0\,\mathrm{mT}$.« -/
theorem kviz_toroid {r₁ r₂ : ℝ} {b : ℝ → ℝ} (h1 : 0 < r₁) (h : Osno (jToroid 1000 0.50 r₁ r₂) b) (hr : r₁ ≤ 0.10) (hr' : 0.10 ≤ r₂) :
    b 0.10 = mu0 * (1000 : ℕ) * 0.50 / (2 * π * 0.10) ∧ b 0.10 = 2 * 10 ^ (-7 : ℤ) * 1000 * 0.50 / 0.10 ∧ b 0.10 = 1.0 * 10 ^ (-3 : ℤ) := by
  have e := toroid_B h1 h hr hr'
  refine ⟨e, ?_, ?_⟩ <;> rw [e, mul_assoc, kon2] <;> norm_num

example := kviz_toroid (r₁ := 0.05) (r₂ := 0.15) (by norm_num) (osno_je _) (by norm_num) (by norm_num)

/-- Vprašanje 4, napačna pot: z dolžino 0,10 namesto obsega 2πr dobiš približno 6,3 mT.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kviz-dolzina
besedilo: »Uporabil si formulo tuljave z dolžino $l = 0{,}10\,\mathrm{m}$; dolžina silnice v toroidu je obseg $2\pi r$.« -/
theorem kviz_dolzina {r₁ r₂ : ℝ} {b : ℝ → ℝ} (h1 : 0 < r₁) (h : Osno (jToroid 1000 0.50 r₁ r₂) b) (hr : r₁ ≤ 0.10) (hr' : 0.10 ≤ r₂) :
    |mu0 * 1000 * 0.50 / 0.10 - 6.3 * 10 ^ (-3 : ℤ)| ≤ 0.05 * 10 ^ (-3 : ℤ) ∧ b 0.10 ≠ mu0 * 1000 * 0.50 / 0.10 ∧ b 0.10 = mu0 * (1000 : ℕ) * 0.50 / (2 * π * 0.10) := by
  have e : mu0 * 1000 * 0.50 / 0.10 = 2 * 10 ^ (-3 : ℤ) * π := by unfold mu0; norm_num; ring
  refine ⟨?_, ?_, (kviz_toroid h1 h hr hr').1⟩
  · rw [e, abs_le]; norm_num; constructor <;> linarith [pi_gt_d4, pi_lt_d4]
  · rw [e, (kviz_toroid h1 h hr hr').2.2]; norm_num; intro k; linarith [pi_gt_three]

example := kviz_dolzina (r₁ := 0.05) (r₂ := 0.15) (by norm_num) (osno_je _) (by norm_num) (by norm_num)

/-- Vprašanje 5: središče zanke s polmerom 5,0 cm, tok 10.
trditev: UNI-ULFE-OE2/magnetno-polje-toka#kviz-zanka
besedilo: »$B = \mu_0 I/(2R) = 4\pi \cdot 10^{-7} \cdot 10/0{,}10\,\mathrm{T} \approx 1{,}26 \cdot 10^{-4}\,\mathrm{T}$.« -/
theorem kviz_zanka : biot 10 (krog 0.050) (krog' 0.050) ![0, 0, 0] 0 (2 * π) 2 = mu0 * 10 / (2 * 0.050) ∧ mu0 * 10 / (2 * 0.050) = 4 * π * 10 ^ (-7 : ℤ) * 10 / 0.10 ∧
    |mu0 * 10 / (2 * 0.050) - 1.26 * 10 ^ (-4 : ℤ)| ≤ 0.005 * 10 ^ (-4 : ℤ) := by
  have e : mu0 * 10 / (2 * 0.050) = 4 * 10 ^ (-5 : ℤ) * π := by unfold mu0; norm_num; ring
  refine ⟨(zanka_sredisce 1 10 (by norm_num)).1, by rw [mu0]; norm_num, ?_⟩
  rw [e, abs_le]; norm_num; constructor <;> linarith [pi_gt_d4, pi_lt_d4]

end Evklid.Lekcije.UNI_ULFE_OE2.MagnetnoPoljeToka
