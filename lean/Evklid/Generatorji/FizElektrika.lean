/-
Obrazci generatorjev FIZ: elektrika in magnetizem (naboj, električno polje, kondenzator, tok in vezja, magnetno polje in
sila, indukcija, izmenični tok, nihajni krog, polprevodniki, moč naprav, azimut).

Kako brati izreke: predpostavke so definicije (U = A/e, I = e/t, R = U/I, C = e/U, P = A/t) in zakoni (Coulombov, Gaussov,
Ampèrov, indukcijski, Kirchhoffova izreka, ohranitev naboja in energije); obrazec iz njih sledi. Efektivne vrednosti in
povprečna moč so integral po periodi, inducirana napetost je odvod pretoka. Upor `Z` je velikost kompleksnega upora.
Količine so realna števila brez enot. Ni v Leanu: da zakoni za resnične naprave veljajo (izkustvo), vrednosti konstant.
-/
module

public import Mathlib
public import Evklid.Generatorji.FizVrtenje

public section

namespace Evklid.Generatorji.FizElektrika

private theorem koren {x y : ℝ} (hx : 0 ≤ x) (h : x ^ 2 = y) : x = √y := by
  rw [← h, Real.sqrt_sq hx]

/-! ## Naboj -/

/-- Proton ima naboj +e₀, elektron −e₀; naboj telesa je vsota. Po oddaji ali prejemu N_e elektronov (vsak −e₀) se
naboj ohrani.
obrazec: »e = (N_p - N_e) \cdot e_0«
obrazec: »e = e_z - N_e \cdot e_0«
obrazec: »e = e_z + N_e \cdot e_0« -/
theorem naboj_telesa (Np Ne N e₀ e ez e₁ e₂ : ℝ) (h : e = Np * e₀ + Ne * -e₀) (h₁ : e₁ = ez + N * -e₀)
    (h₂ : e₂ + N * -e₀ = ez) : e = (Np - Ne) * e₀ ∧ e₁ = ez - N * e₀ ∧ e₂ = ez + N * e₀ := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := naboj_telesa 112 121 1500 1 (-9) 1000 (-500) 2500 (by norm_num) (by norm_num) (by norm_num)

/-- Presežek N protonov (naboj +N·e₀) ali elektronov (−N·e₀).
obrazec: »N = \dfrac{|e|}{e_0}«
obrazec: »N = \dfrac{e}{e_0}« -/
theorem stevilo_osnovnih_nabojev (N e₀ e : ℝ) (he₀ : 0 < e₀) (hN : 0 ≤ N) (h : e = N * e₀ ∨ e = -(N * e₀)) :
    N = |e| / e₀ ∧ (0 ≤ e → N = e / e₀) := by
  have h₁ : |e| = N * e₀ := by
    rcases h with h | h
    · rw [h, abs_of_nonneg (by positivity)]
    · rw [h, abs_neg, abs_of_nonneg (by positivity)]
  refine ⟨by rw [h₁]; field_simp, fun h₂ => ?_⟩
  rw [abs_of_nonneg h₂] at h₁
  rw [h₁]
  field_simp

example := stevilo_osnovnih_nabojev 11 2 (-22) (by norm_num) (by norm_num) (Or.inr (by norm_num))

/-- Enaki kroglici imata po dotiku enaka naboja (e₁' = e₂'), skupni naboj se ohrani.
obrazec: »e' = \dfrac{e_1 + e_2}{2}« -/
theorem dotik_kroglic (e₁ e₂ u₁ u₂ : ℝ) (h : u₁ + u₂ = e₁ + e₂) (hs : u₁ = u₂) : u₁ = (e₁ + e₂) / 2 := by
  linarith

example := dotik_kroglic 7 (-11) (-2) (-2) (by norm_num) (by norm_num)

/-! ## Coulombov zakon in električno polje -/

/-- Sila med točkastima nabojema (Coulombov zakon, velikosti nabojev). Ko se en naboj in razdalja spremenita, je razmerje
sil določeno; enaka naboja e' dasta e'²; razdalja je pozitivna rešitev.
obrazec: »F_2 = F_1 \cdot \dfrac{e_2'}{e_2} \cdot \left(\dfrac{r_1}{r_2}\right)^2«
obrazec: »F = \dfrac{e'^2}{4\pi\varepsilon_0 r^2}«
obrazec: »r = \sqrt{\dfrac{e_1 e_2}{4\pi\varepsilon_0 F}}« -/
theorem coulombova_sila (e₁ e₂ e₃ e ε r₁ r₂ F₁ F₂ F : ℝ) (he₁ : 0 < e₁) (he₂ : 0 < e₂) (hε : 0 < ε) (hr₁ : 0 < r₁)
    (hr₂ : 0 < r₂) (h₁ : F₁ = e₁ * e₂ / (4 * Real.pi * ε * r₁ ^ 2)) (h₂ : F₂ = e₁ * e₃ / (4 * Real.pi * ε * r₂ ^ 2))
    (h : F = |e * e| / (4 * Real.pi * ε * r₁ ^ 2)) :
    F₂ = F₁ * (e₃ / e₂) * (r₁ / r₂) ^ 2 ∧ F = e ^ 2 / (4 * Real.pi * ε * r₁ ^ 2) ∧
      r₁ = √(e₁ * e₂ / (4 * Real.pi * ε * F₁)) := by
  have hπ := Real.pi_pos
  refine ⟨by rw [h₁, h₂]; field_simp, by rw [h, abs_mul_self, ← sq], koren hr₁.le ?_⟩
  rw [h₁]
  field_simp

example := coulombova_sila 1 2 4 (-2) 1 1 0.5 (2 / (4 * Real.pi)) (16 / (4 * Real.pi)) (4 / (4 * Real.pi)) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by ring) (by ring) (by norm_num)

/-- Jakost polja je sila na naboj q, deljena s q: E = F/q; sila je Coulombova. Velja za vsak naboj posebej in za oba
predznaka q; če na (prosti) naboj ni sile, je polje nič.
obrazec: »E = \dfrac{e}{4\pi\varepsilon_0 r^2}«
obrazec: »E_i = \frac{e_i}{4\pi\varepsilon_0 r_i^2}«
obrazec: »\vec{F} = e\,\vec{E}« -/
theorem polje_naboja (e q ε r F E : ℝ) (Ev Fv : EuclideanSpace ℝ (Fin 3)) (hq : q ≠ 0)
    (hF : F = e * q / (4 * Real.pi * ε * r ^ 2)) (hE : E = F / q) (hEv : Ev = q⁻¹ • Fv) :
    E = e / (4 * Real.pi * ε * r ^ 2) ∧ Fv = q • Ev ∧ (Fv = 0 → Ev = 0) := by
  refine ⟨by rw [hE, hF]; field_simp, by rw [hEv, smul_inv_smul₀ hq], fun h => by rw [hEv, h, smul_zero]⟩

example := polje_naboja 8 (-2) 1 1 (-4 / Real.pi) (2 / Real.pi) 0 0 (by norm_num) (by field_simp; norm_num)
  (by ring) (by simp)

/-- V homogenem polju E deluje na naboj e stalna sila eE; na poti d vzdolž polja opravi delo eEd. Napetost je delo
na naboj.
obrazec: »U = E d« -/
theorem delo_v_polju (e E d U A F : ℝ) (he : 0 < e) (hF : F = e * E) (hA : A = F * d) (hU : U = A / e) :
    U = E * d := by
  subst hF hA hU
  field_simp

example := delo_v_polju 2 330 0.1 33 66 660 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Polje med ploščama je homogeno, zato je U = E·d (`delo_v_polju`).
obrazec: »E = \dfrac{U}{d}«
pogoj: »brez robnih pojavov (plošči sta blizu)« -/
theorem polje_med_ploscama (E d U : ℝ) (hd : 0 < d) (h : U = E * d) : E = U / d := by
  rw [h]
  field_simp

example := polje_med_ploscama 330 0.1 33 (by norm_num) (by norm_num)

/-- Naboj e (poljubnega predznaka) se v homogenem polju E premakne za vektor s; sila je F = eE, delo F·s. Napetost med krajiščema
je delo na enoto naboja, E·s. Po ekvipotencialni ploskvi (U = 0) je sila pravokotna na premik.
obrazec: »A_e = e U_{AB}« -/
theorem delo_pri_premiku (e A U : ℝ) (E F s : EuclideanSpace ℝ (Fin 3)) (he : e ≠ 0) (hF : F = e • E)
    (hA : A = inner ℝ F s) (hU : U = inner ℝ E s) : A = e * U ∧ (U = 0 ↔ inner ℝ F s = 0) := by
  have h : A = e * U := by rw [hA, hF, hU, real_inner_smul_left]
  refine ⟨h, ?_⟩
  rw [← hA, h]
  simp [he]

example := delo_pri_premiku (-2) (-12) 6 (EuclideanSpace.single 0 3) (EuclideanSpace.single 0 (-6))
  (EuclideanSpace.single 0 2) (by norm_num)
  (by ext i; fin_cases i <;> simp; norm_num) (by rw [EuclideanSpace.inner_single_left]; simp; norm_num)
  (by rw [EuclideanSpace.inner_single_left]; simp; norm_num)

/-- Kapljica lebdi med ploščama: električna sila eE uravnovesi težo, E = U/d.
obrazec: »e\dfrac{U}{d} = m g«
pogoj: »brez robnih pojavov (plošči sta blizu)« -/
theorem lebdeca_kapljica (e E U d m g : ℝ) (hE : E = U / d) (h : e * E - m * g = 0) : e * (U / d) = m * g := by
  rw [hE] at h
  linarith

example := lebdeca_kapljica 2 50 500 10 10 10 (by norm_num) (by norm_num)

/-- Delo električne sile eU gre v kinetično energijo delca, ki sprva miruje.
obrazec: »e_0 U = \dfrac{m_e v^2}{2}«
obrazec: »e_0 U = \dfrac{m v^2}{2}«
obrazec: »v = \sqrt{\dfrac{2 e_0 U}{m_e}}« -/
theorem pospeseni_delec (e U m v : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (h : m * 0 ^ 2 / 2 + e * U = m * v ^ 2 / 2) :
    e * U = m * v ^ 2 / 2 ∧ v = √(2 * e * U / m) := by
  refine ⟨by linarith, koren hv ?_⟩
  field_simp
  linarith

example := pospeseni_delec 2 9 4 3 (by norm_num) (by norm_num) (by norm_num)

/-- Pozitivna naboja na razdalji d; točka na zveznici je x od prvega. Polji kažeta v nasprotni smeri, vsota je nič.
obrazec: »\dfrac{e_1}{4\pi\varepsilon_0 x^2} = \dfrac{e_2}{4\pi\varepsilon_0 (d-x)^2}«
obrazec: »\dfrac{d - x}{x} = \sqrt{\dfrac{e_2}{e_1}}«
obrazec: »\dfrac{q_1}{x^2} = \dfrac{q_2}{(d - x)^2}«
obrazec: »x = \dfrac{d}{1 + \sqrt{q_2/q_1}}« -/
theorem polje_nic (e₁ e₂ ε d x : ℝ) (he₁ : 0 < e₁) (hε : 0 < ε) (hx : 0 < x) (hxd : x < d)
    (h : e₁ / (4 * Real.pi * ε * x ^ 2) - e₂ / (4 * Real.pi * ε * (d - x) ^ 2) = 0) :
    e₁ / (4 * Real.pi * ε * x ^ 2) = e₂ / (4 * Real.pi * ε * (d - x) ^ 2) ∧ (d - x) / x = √(e₂ / e₁) ∧
    e₁ / x ^ 2 = e₂ / (d - x) ^ 2 ∧ x = d / (1 + √(e₂ / e₁)) := by
  have hπ := Real.pi_pos
  have hy : 0 < d - x := by linarith
  have h₁ := sub_eq_zero.mp h
  have h₂ : e₁ / x ^ 2 = e₂ / (d - x) ^ 2 := by field_simp at h₁; field_simp; linarith
  have h₃ : (d - x) / x = √(e₂ / e₁) := koren (by positivity) (by field_simp at h₂; field_simp; linarith)
  refine ⟨h₁, h₃, h₂, ?_⟩
  rw [← h₃]
  field_simp
  ring

example := polje_nic 1 9 1 4 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by ring)

/-- Gaussov zakon za valj s prerezom P skozi neskončno enakomerno nabito ploščo (površinska gostota e/S): pretok
2·E₁·P je zaobjeti naboj skozi ε₀. Med ploščama z nabojema +e in −e se polji E₁ seštejeta.
obrazec: »E = \frac{e}{2\varepsilon_0 S}«
obrazec: »E_1 = \frac{e}{2\varepsilon_0 S}«
obrazec: »E = \frac{e}{\varepsilon_0 S}« -/
theorem nabita_plosca (e S ε P E₁ E : ℝ) (hS : 0 < S) (hε : 0 < ε) (hP : 0 < P)
    (h : E₁ * P + E₁ * P = e / S * P / ε) (hE : E = E₁ + E₁) : E₁ = e / (2 * ε * S) ∧ E = e / (ε * S) := by
  have h₁ : E₁ = e / (2 * ε * S) := by
    refine mul_right_cancel₀ (show 2 * P ≠ 0 by positivity) ?_
    rw [show E₁ * (2 * P) = E₁ * P + E₁ * P by ring, h]
    field_simp
  refine ⟨h₁, ?_⟩
  rw [hE, h₁]
  field_simp
  ring

example := nabita_plosca 8 2 1 3 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Polja nabojev se seštejejo kot vektorji (po komponentah); velikost je evklidska norma. Točka P leži h nad sredino daljice
AB; razdalja r do krajišča A(−a/2, 0) je po Pitagorovem izreku v koordinatah (P(0, h)), do B je zaradi simetrije enaka.
obrazec: »E_x = E_{1x} + E_{2x}«
obrazec: »E = \sqrt{E_x^2 + E_y^2}«
obrazec: »r = \sqrt{(\overline{AB}/2)^2 + h^2}« -/
theorem vsota_polj (E₁ E₂ E A P : EuclideanSpace ℝ (Fin 2)) (a h r : ℝ) (hE : E = E₁ + E₂) (hA₀ : A 0 = -(a / 2))
    (hA₁ : A 1 = 0) (hP₀ : P 0 = 0) (hP₁ : P 1 = h) (hr : r = dist A P) :
    E 0 = E₁ 0 + E₂ 0 ∧ ‖E‖ = √(E 0 ^ 2 + E 1 ^ 2) ∧ r = √((a / 2) ^ 2 + h ^ 2) := by
  refine ⟨by rw [hE]; rfl, ?_, ?_⟩
  · rw [EuclideanSpace.norm_eq]
    simp [Fin.sum_univ_two]
  · rw [hr, EuclideanSpace.dist_eq]
    simp [Fin.sum_univ_two, hA₀, hA₁, hP₀, hP₁, Real.dist_eq, sq_abs]

example := vsota_polj 0 0 0 (WithLp.toLp 2 fun i => -4 + 4 * (i : ℝ)) (WithLp.toLp 2 fun i => 3 * (i : ℝ)) 8 3 _ (by simp)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-! ## Kondenzator -/

/-- Kapaciteta je C = e/U. Energija je delo pri polnjenju: vsak nov naboj dq prenesemo pri napetosti q/C.
obrazec: »e = C U«
obrazec: »W_e = \dfrac{C U^2}{2}«
obrazec: »W = \tfrac{1}{2} C U^2« -/
theorem kondenzator (C U e W : ℝ) (hU : 0 < U) (he : 0 < e) (h : C = e / U) (hW : W = ∫ q in (0 : ℝ)..e, q / C) :
    e = C * U ∧ W = C * U ^ 2 / 2 := by
  have h₁ : e = C * U := by rw [h]; field_simp
  have hC : 0 < C := by rw [h]; positivity
  refine ⟨h₁, ?_⟩
  rw [hW, intervalIntegral.integral_div, integral_id, h₁]
  field_simp
  ring

example := kondenzator 2 3 6 9 (by norm_num) (by norm_num) (by norm_num)
  (by rw [intervalIntegral.integral_div, integral_id]; norm_num)

/-- Med ploščama je E = e/(ε₀S) (`nabita_plosca`), U = E·d (`delo_v_polju`), C = e/U.
obrazec: »C = \dfrac{\varepsilon_0 S}{d}«
obrazec: »C = \varepsilon_0 \dfrac{S}{d}«
pogoj: »brez robnih pojavov (plošči sta blizu)« -/
theorem ploscati_kondenzator (ε S d e E U C : ℝ) (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (he : 0 < e)
    (hE : E = e / (ε * S)) (hU : U = E * d) (hC : C = e / U) : C = ε * S / d ∧ C = ε * (S / d) := by
  subst hE hU hC
  constructor <;> field_simp

example := ploscati_kondenzator 1 6 2 3 0.5 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Zaporedno: na obeh je enak naboj e, napetosti se seštejeta. Vzporedno: napetost je ista, naboja se seštejeta.
obrazec: »\dfrac{1}{C} = \dfrac{1}{C_1} + \dfrac{1}{C_2}«
obrazec: »C = C_1 + C_2« -/
theorem vezava_kondenzatorjev (C₁ C₂ Cz Cv e U₁ U₂ Uz U e₁ e₂ ev : ℝ) (hC₁ : 0 < C₁) (hC₂ : 0 < C₂)
    (hU : 0 < U) (h₁ : C₁ = e / U₁) (h₂ : C₂ = e / U₂) (hz : Uz = U₁ + U₂) (hCz : Cz = e / Uz)
    (g₁ : e₁ = C₁ * U) (g₂ : e₂ = C₂ * U) (gv : ev = e₁ + e₂) (hCv : Cv = ev / U) :
    1 / Cz = 1 / C₁ + 1 / C₂ ∧ Cv = C₁ + C₂ := by
  refine ⟨?_, by rw [hCv, gv, g₁, g₂]; field_simp⟩
  rw [hCz, h₁, h₂, hz, one_div_div, one_div_div, one_div_div]
  ring

example := vezava_kondenzatorjev 12 6 4 18 12 1 2 3 1 12 6 18 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Nabit kondenzator (naboj e = C₁U₀) odklopimo in mu vzporedno vežemo praznega: naboj se ohrani, napetost postane
enaka.
obrazec: »e = C_1 U_0«
obrazec: »U = \dfrac{e}{C_1 + C_2}« -/
theorem prelitje_naboja (C₁ C₂ U₀ U e e₁ e₂ : ℝ) (hC₁ : 0 < C₁) (hC₂ : 0 < C₂) (hU₀ : 0 < U₀)
    (h₀ : C₁ = e / U₀) (h₁ : e₁ = C₁ * U) (h₂ : e₂ = C₂ * U) (h : e₁ + e₂ = e) :
    e = C₁ * U₀ ∧ U = e / (C₁ + C₂) := by
  refine ⟨by rw [h₀]; field_simp, ?_⟩
  rw [eq_div_iff (by positivity)]
  linarith

example := prelitje_naboja 100 300 40 10 4000 1000 3000 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kondenzator po polnjenju odklopimo od vira: naboj e ne more odteči. Ko razmaknemo plošči, se kapaciteta spremeni
s C₁ na C₂ in napetost z U₁ na U₂; vsakič je C = e/U.
obrazec: »e = C U = \text{konst.}« -/
theorem odklopljen_kondenzator (C₁ C₂ U₁ U₂ e₁ e₂ : ℝ) (hU₁ : 0 < U₁) (hU₂ : 0 < U₂) (h₁ : C₁ = e₁ / U₁)
    (h₂ : C₂ = e₂ / U₂) (h : e₂ = e₁) : e₁ = C₁ * U₁ ∧ e₁ = C₂ * U₂ ∧ C₁ * U₁ = C₂ * U₂ := by
  subst h₁ h₂ h
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

example := odklopljen_kondenzator 6 3 20 40 120 120 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-! ## Tok, napetost, upor -/

/-- Tok je pretečeni naboj na enoto časa.
obrazec: »e = I \cdot t«
obrazec: »t = \dfrac{e}{I}« -/
theorem naboj_in_tok (e I t : ℝ) (hI : 0 < I) (ht : 0 < t) (h : I = e / t) : e = I * t ∧ t = e / I := by
  have h₁ : e = I * t := by rw [h]; field_simp
  exact ⟨h₁, by rw [h₁]; field_simp⟩

example := naboj_in_tok 1056 0.44 2400 (by norm_num) (by norm_num) (by norm_num)

/-- Ohmov zakon U = R·I; vir z inducirano napetostjo ali žica pri dani napetosti dasta tok I.
obrazec: »I = \dfrac{U_i}{R}«
obrazec: »I = \dfrac{V}{R}«
obrazec: »R = \dfrac{U}{I}«
obrazec: »I_3 = \dfrac{U}{R_3}« -/
theorem ohmov_zakon (U I R : ℝ) (hI : 0 < I) (hR : 0 < R) (h : U = R * I) : I = U / R ∧ R = U / I := by
  subst h
  constructor <;> field_simp

example := ohmov_zakon 12 3 4 (by norm_num) (by norm_num) (by norm_num)

/-- n enakih baterij zaporedno: napetosti se seštejejo.
obrazec: »U = n \cdot U_1«
obrazec: »n = \dfrac{U}{U_1}« -/
theorem baterije_zaporedno (n : ℕ) (U U₁ : ℝ) (hU₁ : 0 < U₁) (h : U = ∑ _i : Fin n, U₁) :
    U = n * U₁ ∧ (n : ℝ) = U / U₁ := by
  have h₁ : U = n * U₁ := by simp [h]
  exact ⟨h₁, by rw [h₁]; field_simp⟩

example := baterije_zaporedno 8 12 1.5 (by norm_num) (by norm_num [Finset.sum_const])

/-- Drugi Kirchhoffov izrek: vsota napetosti v zanki (vir +, porabniki −) je nič. Prvi: vsota tokov v vozlišču
(pritekajo +, odtekajo −) je nič.
obrazec: »U = U_1 + U_2«
obrazec: »U_2 = U - U_1«
obrazec: »U = U_1 + U_2 + U_3«
obrazec: »I_1 + I_2 = I_3 + I_4« -/
theorem kirchhoffova_izreka (U U₁ U₂ V V₁ V₂ V₃ I₁ I₂ I₃ I₄ : ℝ) (h : U - U₁ - U₂ = 0)
    (hV : V - V₁ - V₂ - V₃ = 0) (hI : I₁ + I₂ - I₃ - I₄ = 0) :
    U = U₁ + U₂ ∧ U₂ = U - U₁ ∧ V = V₁ + V₂ + V₃ ∧ I₁ + I₂ = I₃ + I₄ := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := kirchhoffova_izreka 12 6 6 24 7 5 12 0.7 1.1 0.9 0.9 (by norm_num) (by norm_num) (by norm_num)

/-- Zaporedno teče skozi oba upornika isti tok, napetosti R₁I in R₂I se seštejeta.
obrazec: »R = R_1 + R_2«
obrazec: »I = \dfrac{V}{R_1 + R_2}«
obrazec: »I = \dfrac{U}{R_1 + R_2}« -/
theorem zaporedna_vezava (R₁ R₂ R I U U₁ U₂ : ℝ) (hR₁ : 0 < R₁) (hR₂ : 0 < R₂) (hI : 0 < I)
    (h₁ : U₁ = R₁ * I) (h₂ : U₂ = R₂ * I) (hU : U = U₁ + U₂) (hR : R = U / I) :
    R = R₁ + R₂ ∧ I = U / (R₁ + R₂) := by
  subst h₁ h₂ hU hR
  constructor <;> field_simp

example := zaporedna_vezava 4 28 32 0.5 16 2 14 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Vzporedno je na obeh ista napetost, tokova U/R₁ in U/R₂ se seštejeta. Zaporedno s tem še R₀: upora se seštejeta.
obrazec: »\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_2}«
obrazec: »R = \dfrac{R_1 \cdot R_2}{R_1 + R_2}«
obrazec: »R = \dfrac{R_1 R_2}{R_1 + R_2}«
obrazec: »\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_x}«
obrazec: »R = R_1 + \dfrac{R_2 R_3}{R_2 + R_3}« -/
theorem vzporedna_vezava (R₀ R₁ R₂ R Rs U I I₁ I₂ : ℝ) (hR₁ : 0 < R₁) (hR₂ : 0 < R₂) (hU : 0 < U)
    (h₁ : I₁ = U / R₁) (h₂ : I₂ = U / R₂) (hI : I = I₁ + I₂) (hR : R = U / I) (hs : Rs = R₀ + R) :
    1 / R = 1 / R₁ + 1 / R₂ ∧ R = R₁ * R₂ / (R₁ + R₂) ∧ Rs = R₀ + R₁ * R₂ / (R₁ + R₂) := by
  have h : R = R₁ * R₂ / (R₁ + R₂) := by rw [hR, hI, h₁, h₂]; field_simp; ring
  refine ⟨by rw [h]; field_simp; ring, h, by rw [hs, h]⟩

example := vzporedna_vezava 30 20 30 12 42 60 5 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vir z gonilno napetostjo ε in notranjim uporom r: ε − I·r − I·R = 0, na polih je U = I·R.
obrazec: »U = \varepsilon - I r«
obrazec: »U = U_g - I R_n«
obrazec: »I = \dfrac{U_g}{R + R_n}« -/
theorem realni_vir (ε r R I U : ℝ) (hr : 0 < r) (hR : 0 < R) (h : ε - I * r - I * R = 0) (hU : U = I * R) :
    U = ε - I * r ∧ I = ε / (R + r) := by
  refine ⟨by linarith, ?_⟩
  rw [eq_div_iff (by positivity)]
  linarith

example := realni_vir 12 1 5 2 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Moč na zunanjem uporu R je P(R) = I²R, I = U_g/(R + R_n) (`realni_vir`). Največja je natanko pri R = R_n.
obrazec: »R = R_n«
obrazec: »P_{\max} = \dfrac{U_g^2}{4 R_n}« -/
theorem najvecja_moc_vira (Ug Rn : ℝ) (P : ℝ → ℝ) (hUg : 0 < Ug) (hRn : 0 < Rn)
    (hP : ∀ R, P R = (Ug / (R + Rn)) ^ 2 * R) :
    P Rn = Ug ^ 2 / (4 * Rn) ∧ ∀ R, 0 < R → P R ≤ P Rn ∧ (P R = P Rn → R = Rn) := by
  have h₀ : P Rn = Ug ^ 2 / (4 * Rn) := by rw [hP]; field_simp; ring
  refine ⟨h₀, fun R hR => ?_⟩
  have h₁ : P Rn - P R = Ug ^ 2 * (R - Rn) ^ 2 / (4 * Rn * (R + Rn) ^ 2) := by rw [h₀, hP]; field_simp; ring
  refine ⟨?_, fun h => ?_⟩
  · have : 0 ≤ P Rn - P R := by rw [h₁]; positivity
    linarith
  · rw [h, sub_self, eq_comm, div_eq_zero_iff, or_iff_left (by positivity), mul_eq_zero,
      or_iff_right (by positivity)] at h₁
    linarith [pow_eq_zero_iff two_ne_zero |>.mp h₁]

example := najvecja_moc_vira 4 2 (fun R => (4 / (R + 2)) ^ 2 * R) (by norm_num) (by norm_num) (fun _ => rfl)

/-- Vozlišče s potencialom U: toka iz virov skozi R₁ in R₂ pritečeta, skozi R₃ odteče.
obrazec: »\dfrac{U_1 - U}{R_1} + \dfrac{U_2 - U}{R_2} = \dfrac{U}{R_3}« -/
theorem dva_vira (U₁ U₂ U R₁ R₂ R₃ I₁ I₂ I₃ : ℝ) (hR₁ : 0 < R₁) (hR₂ : 0 < R₂) (hR₃ : 0 < R₃)
    (h₁ : U₁ - I₁ * R₁ = U) (h₂ : U₂ - I₂ * R₂ = U) (h₃ : U = I₃ * R₃) (hI : I₁ + I₂ - I₃ = 0) :
    (U₁ - U) / R₁ + (U₂ - U) / R₂ = U / R₃ := by
  have e₁ : (U₁ - U) / R₁ = I₁ := by rw [div_eq_iff hR₁.ne']; linarith
  have e₂ : (U₂ - U) / R₂ = I₂ := by rw [div_eq_iff hR₂.ne']; linarith
  have e₃ : U / R₃ = I₃ := by rw [div_eq_iff hR₃.ne']; linarith
  rw [e₁, e₂, e₃]
  linarith

example := dva_vira 10 8 6 2 2 2 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Moč in energija -/

/-- Delo pri pretoku naboja e skozi napetost U je eU; moč je delo na čas, tok I = e/t, upor R = U/I.
obrazec: »P = \dfrac{U^2}{R}«
obrazec: »P = \dfrac{V^2}{R}«
obrazec: »P' = \dfrac{V'^2}{R}«
obrazec: »P = I^2 R«
obrazec: »P_{izg} = I^2 R«
obrazec: »I = \dfrac{P}{U}«
obrazec: »I = \dfrac{P}{V}«
obrazec: »I_1 = \dfrac{P}{U_1}«
obrazec: »I_1 = \dfrac{P_1}{U_1}«
obrazec: »R = \dfrac{U^2}{P}«
obrazec: »R = \dfrac{V^2}{P}« -/
theorem elektricna_moc (e t U I R P A : ℝ) (he : 0 < e) (ht : 0 < t) (hU : 0 < U) (hI : I = e / t)
    (hR : R = U / I) (hA : A = e * U) (hP : P = A / t) :
    P = U ^ 2 / R ∧ P = I ^ 2 * R ∧ I = P / U ∧ R = U ^ 2 / P := by
  subst hI hR hA hP
  refine ⟨?_, ?_, ?_, ?_⟩ <;> field_simp

example := elektricna_moc 20 10 230 2 115 460 4600 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Moč je energija na enoto časa. Zamenjava žarnice prihrani razliko energij.
obrazec: »W = P t«
obrazec: »W = P \cdot t«
obrazec: »E = P\,t«
obrazec: »E = P t«
obrazec: »t = \dfrac{W}{P}«
obrazec: »\Delta W = (P_1 - P_2) \cdot t« -/
theorem energija_iz_moci (W P t W₁ W₂ P₁ P₂ dW : ℝ) (hP : 0 < P) (ht : 0 < t) (h : P = W / t)
    (h₁ : P₁ = W₁ / t) (h₂ : P₂ = W₂ / t) (hd : W₁ = W₂ + dW) : W = P * t ∧ t = W / P ∧ dW = (P₁ - P₂) * t := by
  have e : W = P * t := by rw [h]; field_simp
  refine ⟨e, by rw [e]; field_simp, ?_⟩
  rw [h₁, h₂, hd]
  field_simp
  ring

example := energija_iz_moci 800 200 4 240 20 60 5 220 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Vzporedno priključeni porabniki pri napetosti U: tokovi se seštejejo, zato tudi moči. Varovalka dopušča tok I_max,
to je moč P_max = U·I_max (`varovalka`); n enakih porabnikov z močjo P₁ ne sme preseči tega toka.
obrazec: »P_{total} = P_1 + P_2 + \ldots«
obrazec: »I = \dfrac{P_{total}}{V}«
obrazec: »n \le \dfrac{P_{max}}{P_1}«
obrazec: »N \le \dfrac{P_{max}}{P_1}« -/
theorem porabniki_na_vodu {ι : Type} [Fintype ι] (P I : ι → ℝ) (U Is Ps Imax Pmax P₁ : ℝ) (n : ℕ)
    (hU : 0 < U) (hP₁ : 0 < P₁) (hI : ∀ i, P i = U * I i) (hIs : Is = ∑ i, I i) (hPs : Ps = U * Is)
    (hmax : Pmax = U * Imax) (hn : (∑ _i : Fin n, P₁ / U) ≤ Imax) :
    Ps = ∑ i, P i ∧ Is = Ps / U ∧ (n : ℝ) ≤ Pmax / P₁ := by
  refine ⟨?_, by rw [hPs]; field_simp, ?_⟩
  · rw [hPs, hIs, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => (hI i).symm
  · simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hn
    rw [le_div_iff₀ hP₁, hmax]
    have := mul_le_mul_of_nonneg_left hn hU.le
    rwa [show U * (n * (P₁ / U)) = n * P₁ by field_simp] at this

example := porabniki_na_vodu (fun i : Fin 2 => 100 + 100 * (i : ℝ)) (fun i => 1 + (i : ℝ)) 100 3 300 16 1600 500 3
  (by norm_num) (by norm_num) (fun i => by ring) (by norm_num [Fin.sum_univ_two]) (by norm_num)
  (by norm_num) (by norm_num [Finset.sum_const])

/-- Porabniki so priključeni vzporedno pri napetosti U, P je njihova skupna moč. Ko skozi varovalko teče največji dovoljeni tok
I_max, je P največja moč.
obrazec: »P_{max} = V I_{max}«
obrazec: »P_{max} = U \cdot I_{max}« -/
theorem varovalka {ι : Type} [Fintype ι] (U Imax Pm : ℝ) (P I : ι → ℝ) (hI : ∀ i, P i = U * I i) (hP : Pm = ∑ i, P i)
    (hm : ∑ i, I i = Imax) : Pm = U * Imax := by
  rw [hP, ← hm, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => hI i

/-- Skupna moč treh vzporednih porabnikov: tokovi se seštejejo, P = U·I.
obrazec: »P = P_1 + P_2 + P_3«
obrazec: »P_{max} = P_1 + P_2 + P_3« -/
theorem trije_porabniki (U Is Ps : ℝ) (P I : Fin 3 → ℝ) (hI : ∀ i, P i = U * I i) (hs : Is = ∑ i, I i) (hP : Ps = U * Is) :
    Ps = P 0 + P 1 + P 2 := by
  rw [hP, hs, Fin.sum_univ_three, hI, hI, hI]
  ring

example := trije_porabniki 230 6 1380 (fun i => 230 * (1 + (i : ℝ))) (fun i => 1 + (i : ℝ)) (fun _ => rfl)
  (by norm_num [Fin.sum_univ_three]) (by norm_num)

example := varovalka 230 6 1380 (fun i : Fin 3 => 230 * (1 + (i : ℝ))) (fun i => 1 + (i : ℝ)) (fun _ => rfl)
  (by norm_num [Fin.sum_univ_three]) (by norm_num [Fin.sum_univ_three])

/-- Upor grelnika se ne spremeni: P = U²/R in P' = U'²/R (`elektricna_moc`).
obrazec: »P' = P \left(\dfrac{U'}{U}\right)^2« -/
theorem moc_pri_drugi_napetosti (U U₂ R P P₂ : ℝ) (hU : 0 < U) (hR : 0 < R) (h₁ : P = U ^ 2 / R)
    (h₂ : P₂ = U₂ ^ 2 / R) : P₂ = P * (U₂ / U) ^ 2 := by
  subst h₁ h₂
  field_simp

example := moc_pri_drugi_napetosti 2 4 2 2 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Izkoristek je koristna toplota skozi porabljeno električno energijo P·t.
obrazec: »t = \dfrac{Q}{\eta P}«
obrazec: »\eta P t = Q« -/
theorem grelnik (η P t Q W : ℝ) (hη : 0 < η) (hP : 0 < P) (ht : 0 < t) (hW : W = P * t) (h : η = Q / W) :
    η * P * t = Q ∧ t = Q / (η * P) := by
  have h₁ : η * P * t = Q := by rw [h, hW]; field_simp
  exact ⟨h₁, by rw [← h₁]; field_simp⟩

example := grelnik 0.5 2000 300 300000 600000 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Vpadna moč je gostota toka j krat površina. Izkoristek je oddana (električna) moč skozi vhodno; razlika gre v
okolico.
obrazec: »P_{\text{vh}} = j\,S«
obrazec: »S = \dfrac{P_{\text{vh}}}{j}«
obrazec: »P_{\text{el}} = \eta\,P_{\text{vh}}«
obrazec: »P_{\text{vh}} = \dfrac{P_{\text{el}}}{\eta}«
obrazec: »P_{\text{t}} = \dfrac{P_{\text{el}}}{\eta}«
obrazec: »P_{\text{okolica}} = P_{\text{t}} - P_{\text{el}}« -/
theorem moc_naprave (j S Pv Pe η Po : ℝ) (hj : 0 < j) (hS : 0 < S) (hη : 0 < η) (hj : j = Pv / S)
    (hη : η = Pe / Pv) (ho : Pv = Pe + Po) :
    Pv = j * S ∧ S = Pv / j ∧ Pe = η * Pv ∧ Pv = Pe / η ∧ Po = Pv - Pe := by
  have h₁ : Pv = j * S := by rw [hj]; field_simp
  have hP : 0 < Pv := by rw [h₁]; positivity
  have h₂ : Pe = η * Pv := by rw [hη]; field_simp
  exact ⟨h₁, by rw [h₁]; field_simp, h₂, by rw [h₂]; field_simp, by linarith⟩

example := moc_naprave 1000 8 8000 1600 0.2 6400 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Transformator -/

/-- Isti spreminjajoči se magnetni pretok gre skozi vse ovoje, v vsakem se inducira U₀ (indukcijski zakon). Idealni
transformator ne izgublja energije, sicer je izkoristek η = P₂/P₁.
obrazec: »\dfrac{U_2}{U_1} = \dfrac{N_2}{N_1}«
obrazec: »\dfrac{N_2}{N_1} = \dfrac{U_2}{U_1}«
obrazec: »\dfrac{V_s}{V_p} = \dfrac{N_s}{N_p}«
obrazec: »P_1 = P_2«
obrazec: »V_p I_p = V_s I_s«
obrazec: »P_1 = \dfrac{P_2}{\eta}« -/
theorem transformator (U₀ U₁ U₂ N₁ N₂ P₁ P₂ I₁ I₂ t W₁ W₂ η Q₁ Q₂ : ℝ) (hU₀ : 0 < U₀) (hN₁ : 0 < N₁)
    (hη : 0 < η) (hQ₁ : 0 < Q₁) (h₁ : U₁ = N₁ * U₀) (h₂ : U₂ = N₂ * U₀) (hW₁ : P₁ = W₁ / t)
    (hW₂ : P₂ = W₂ / t) (hW : W₁ = W₂) (hP₁ : P₁ = U₁ * I₁) (hP₂ : P₂ = U₂ * I₂) (hηQ : η = Q₂ / Q₁) :
    U₂ / U₁ = N₂ / N₁ ∧ N₂ / N₁ = U₂ / U₁ ∧ P₁ = P₂ ∧ U₁ * I₁ = U₂ * I₂ ∧ Q₁ = Q₂ / η := by
  have h : U₂ / U₁ = N₂ / N₁ := by rw [h₁, h₂]; field_simp
  have hP : P₁ = P₂ := by rw [hW₁, hW₂, hW]
  refine ⟨h, h.symm, hP, by rw [← hP₁, ← hP₂, hP], ?_⟩
  have : Q₂ = η * Q₁ := by rw [hηQ]; field_simp
  rw [this]
  field_simp

example := transformator 0.2 200 20 1000 100 100 100 0.5 5 2 200 200 0.8 100 80 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-! ## Magnetno polje in sila -/

/-- Ampèrov zakon za dolgo tuljavo: vzdolž silnice dolžine l znotraj tuljave je B·l = μ₀·N·I (polje zunaj
zanemarimo).
obrazec: »B = \dfrac{\mu_0 N I}{l}« -/
theorem polje_tuljave (μ N I l B : ℝ) (hl : 0 < l) (h : B * l = μ * (N * I)) : B = μ * N * I / l := by
  rw [eq_div_iff hl.ne']
  linarith

example := polje_tuljave 2 100 3 6 100 (by norm_num) (by norm_num)

/-- Polje dolge tuljave je B = μ₀NI/l (`polje_tuljave`).
obrazec: »I = \dfrac{B l}{\mu_0 N}«
obrazec: »N = \dfrac{B l}{\mu_0 I}«
pogoj: »dolga tuljava« -/
theorem tok_in_ovoji_tuljave (μ N I l B : ℝ) (hμ : 0 < μ) (hN : 0 < N) (hI : 0 < I) (hl : 0 < l)
    (h : B = μ * N * I / l) : I = B * l / (μ * N) ∧ N = B * l / (μ * I) := by
  subst h
  constructor <;> field_simp

example := tok_in_ovoji_tuljave 2 100 3 6 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Polje tuljave je B = μ₀NI/l (`polje_tuljave`).
obrazec: »\dfrac{B_2}{B_1} = \dfrac{N_2}{N_1} \cdot \dfrac{I_2}{I_1} \cdot \dfrac{l_1}{l_2}« -/
theorem primerjava_tuljav (μ N₁ I₁ l₁ B₁ N₂ I₂ l₂ B₂ : ℝ) (hμ : 0 < μ) (hN₁ : 0 < N₁) (hI₁ : 0 < I₁)
    (hl₁ : 0 < l₁) (hl₂ : 0 < l₂) (h₁ : B₁ = μ * N₁ * I₁ / l₁) (h₂ : B₂ = μ * N₂ * I₂ / l₂) :
    B₂ / B₁ = N₂ / N₁ * (I₂ / I₁) * (l₁ / l₂) := by
  subst h₁ h₂
  field_simp

example := primerjava_tuljav 2 100 3 6 100 200 3 3 400 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Enaki dolžini l (B = μ₀NI/l): polje je sorazmerno z N·I, pri istem N s tokom; enako polje pomeni enak produkt
N·I.
obrazec: »\dfrac{B_2}{B_1} = \dfrac{I_2}{I_1}«
obrazec: »\dfrac{B_2}{B_1} = \dfrac{N_2 \cdot I_2}{N_1 \cdot I_1}«
obrazec: »N_1 \cdot I_1 = N_2 \cdot I_2«
obrazec: »I_2 = \dfrac{N_1 \cdot I_1}{N_2}« -/
theorem enako_dolgi_tuljavi (μ l N₁ I₁ B₁ N₂ I₂ B₂ : ℝ) (hμ : 0 < μ) (hl : 0 < l) (hN₁ : 0 < N₁)
    (hI₁ : 0 < I₁) (hN₂ : 0 < N₂) (h₁ : B₁ = μ * N₁ * I₁ / l) (h₂ : B₂ = μ * N₂ * I₂ / l) :
    (N₁ = N₂ → B₂ / B₁ = I₂ / I₁) ∧ B₂ / B₁ = N₂ * I₂ / (N₁ * I₁) ∧ (B₁ = B₂ → N₁ * I₁ = N₂ * I₂) ∧
    (B₁ = B₂ → I₂ = N₁ * I₁ / N₂) := by
  have h : B₁ = B₂ → N₁ * I₁ = N₂ * I₂ := fun e => by
    rw [h₁, h₂] at e
    field_simp at e
    linarith
  refine ⟨fun e => by rw [h₁, h₂, e]; field_simp, by rw [h₁, h₂]; field_simp, h, fun e => ?_⟩
  rw [h e]
  field_simp

example := enako_dolgi_tuljavi 2 1 200 0.8 320 400 0.4 320 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ampèrov zakon za dolg raven vodnik: vzdolž krožnice s polmerom r je B·2πr = μ₀·I.
obrazec: »B = \dfrac{\mu_0 I}{2\pi r}«
obrazec: »r = \dfrac{\mu_0 I}{2\pi B}«
pogoj: »dolg raven vodnik« -/
theorem polje_vodnika (μ I r B : ℝ) (hr : 0 < r) (hB : 0 < B) (h : B * (2 * Real.pi * r) = μ * I) :
    B = μ * I / (2 * Real.pi * r) ∧ r = μ * I / (2 * Real.pi * B) := by
  have hπ := Real.pi_pos
  constructor <;> rw [← h] <;> field_simp

example := polje_vodnika Real.pi 4 1 2 (by norm_num) (by norm_num) (by ring)

/-- Vodnika sta pravokotna na ravnino, prvi v točki −d/2, drugi v d/2 na osi x; tok ven iz ravnine je pozitiven. Polje toka I
na mestu x od vodnika kaže pravokotno na os x (komponenta y je μ₀I/(2πx) s predznakom x). Pri tokovih v isti smeri je
velikost na sredini |B₁ − B₂|, pri nasprotnih B₁ + B₂; B₁ in B₂ sta velikosti posameznih polj.
obrazec: »B = \dfrac{\mu_0 I}{2\pi r},\ r = \dfrac{d}{2}«
obrazec: »B = |B_1 - B_2|«
obrazec: »B = B_1 + B_2« -/
theorem vodnika_na_sredini (μ I₁ I₂ d r B₁ B₂ Bi Bn : ℝ) (hμ : 0 < μ) (hI₁ : 0 < I₁) (hI₂ : 0 < I₂) (hd : 0 < d)
    (hr : r = |0 - -(d / 2)|) (h₁ : B₁ = |μ * I₁ / (2 * Real.pi * (0 - -(d / 2)))|)
    (h₂ : B₂ = |μ * I₂ / (2 * Real.pi * (0 - d / 2))|)
    (hi : Bi = |μ * I₁ / (2 * Real.pi * (0 - -(d / 2))) + μ * I₂ / (2 * Real.pi * (0 - d / 2))|)
    (hn : Bn = |μ * I₁ / (2 * Real.pi * (0 - -(d / 2))) + μ * -I₂ / (2 * Real.pi * (0 - d / 2))|) :
    r = d / 2 ∧ B₁ = μ * I₁ / (2 * Real.pi * r) ∧ B₂ = μ * I₂ / (2 * Real.pi * r) ∧ Bi = |B₁ - B₂| ∧ Bn = B₁ + B₂ := by
  have hπ := Real.pi_pos
  have hr' : r = d / 2 := by rw [hr, zero_sub, neg_neg, abs_of_pos (by positivity)]
  have e₂ : μ * I₂ / (2 * Real.pi * (0 - d / 2)) = -(μ * I₂ / (2 * Real.pi * (d / 2))) := by
    rw [zero_sub, mul_neg, div_neg]
  have e₃ : μ * -I₂ / (2 * Real.pi * (0 - d / 2)) = μ * I₂ / (2 * Real.pi * (d / 2)) := by
    rw [zero_sub, mul_neg, mul_neg, neg_div_neg_eq]
  have g₁ : B₁ = μ * I₁ / (2 * Real.pi * (d / 2)) := by rw [h₁, zero_sub, neg_neg, abs_of_pos (by positivity)]
  have g₂ : B₂ = μ * I₂ / (2 * Real.pi * (d / 2)) := by rw [h₂, e₂, abs_neg, abs_of_pos (by positivity)]
  refine ⟨hr', by rw [hr', g₁], by rw [hr', g₂], ?_, ?_⟩
  · rw [hi, e₂, zero_sub, neg_neg, ← g₁, ← g₂, sub_eq_add_neg]
  · rw [hn, e₃, zero_sub, neg_neg, ← g₁, ← g₂, abs_of_pos (by rw [g₁, g₂]; positivity)]

example := vodnika_na_sredini 1 2 1 2 _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl rfl rfl rfl

/-- Ampèrov zakon za dolg raven vodnik (kot `polje_vodnika`): B_v·2πr = μ₀·I.
obrazec: »B_v = \dfrac{\mu_0 I}{2\pi r}« -/
theorem polje_dolgega_vodnika (μ I r B : ℝ) (hr : 0 < r) (h : B * (2 * Real.pi * r) = μ * I) :
    B = μ * I / (2 * Real.pi * r) := by
  have hπ := Real.pi_pos
  rw [← h]
  field_simp

example := polje_dolgega_vodnika Real.pi 4 1 2 (by norm_num) (by ring)

/-- Igla se postavi v smer skupnega polja z velikostjo B: vzdolž severa ima B_Z, pravokotno nanj B_v.
obrazec: »\tan\varphi = \dfrac{B_v}{B_Z}« -/
theorem odklon_igle (B φ Bv Bz : ℝ) (hBz : 0 < Bz) (h₁ : Bv = B * Real.sin φ) (h₂ : Bz = B * Real.cos φ) :
    Real.tan φ = Bv / Bz := by
  have hc : B * Real.cos φ ≠ 0 := by rw [← h₂]; exact hBz.ne'
  have hB : B ≠ 0 := left_ne_zero_of_mul hc
  have hφ : Real.cos φ ≠ 0 := right_ne_zero_of_mul hc
  rw [Real.tan_eq_sin_div_cos, h₁, h₂]
  field_simp

example := odklon_igle 2 (Real.pi / 3) (√3) 1 (by norm_num) (by rw [Real.sin_pi_div_three]; ring)
  (by rw [Real.cos_pi_div_three]; norm_num)

/-- Delec leti pravokotno na silnice: magnetna sila e·v·B daje radialni pospešek v²/r. Obhod je 2πr v času t₀, ν =
1/t₀.
obrazec: »e_0 v B = \dfrac{m v^2}{r}«
obrazec: »r = \dfrac{m v}{e_0 B}«
obrazec: »r = \dfrac{m v}{q B}«
obrazec: »r = \dfrac{m v}{e B}«
obrazec: »t_0 = \dfrac{2\pi m}{e_0 B}«
obrazec: »t_0 = \dfrac{2\pi m}{e B}«
obrazec: »\nu = \dfrac{1}{t_0} = \dfrac{e_0 B}{2\pi m}« -/
theorem krozenje_v_magnetnem_polju (e v B m r F t₀ ν : ℝ) (he : 0 < e) (hv : 0 < v) (hB : 0 < B)
    (hr : 0 < r) (ht₀ : 0 < t₀) (hF : F = e * v * B * Real.sin (Real.pi / 2)) (h : F = m * (v ^ 2 / r))
    (hvo : v = 2 * Real.pi * r / t₀) (hν : ν = 1 / t₀) :
    e * v * B = m * v ^ 2 / r ∧ r = m * v / (e * B) ∧ t₀ = 2 * Real.pi * m / (e * B) ∧ ν = 1 / t₀ ∧
    ν = e * B / (2 * Real.pi * m) := by
  have hπ := Real.pi_pos
  rw [Real.sin_pi_div_two, mul_one] at hF
  have h₁ : e * v * B = m * v ^ 2 / r := by rw [← hF, h]; ring
  have h₂ : r = m * v / (e * B) := by
    field_simp at h₁
    rw [eq_div_iff (by positivity)]
    linarith
  have hm : m ≠ 0 := by rintro rfl; rw [zero_mul, zero_div] at h₂; exact hr.ne' h₂
  have h₃ : t₀ = 2 * Real.pi * m / (e * B) := by
    have e₁ : t₀ = 2 * Real.pi * r / v := by rw [hvo]; field_simp
    rw [e₁, h₂]; field_simp
  exact ⟨h₁, h₂, h₃, hν, by rw [hν, h₃]; field_simp⟩

example := krozenje_v_magnetnem_polju 1 1 1 1 1 1 (2 * Real.pi) (1 / (2 * Real.pi)) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by positivity) (by rw [Real.sin_pi_div_two]; norm_num)
  (by norm_num) (by field_simp) rfl

/-- Palica je pravokotna na polje; magnetna sila I·l·B uravnovesi težo (vodnika sta razbremenjena).
obrazec: »I l B = m g«
obrazec: »I = \dfrac{m g}{l B}« -/
theorem lebdeca_palica (I l B m g F : ℝ) (hl : 0 < l) (hB : 0 < B)
    (hF : F = I * l * B * Real.sin (Real.pi / 2)) (h : F - m * g = 0) :
    I * l * B = m * g ∧ I = m * g / (l * B) := by
  rw [Real.sin_pi_div_two, mul_one] at hF
  have h₁ : I * l * B = m * g := by linarith
  refine ⟨h₁, ?_⟩
  rw [eq_div_iff (by positivity)]
  linarith

example := lebdeca_palica 5 0.5 0.2 0.05 10 0.5 (by norm_num) (by norm_num)
  (by rw [Real.sin_pi_div_two]; norm_num) (by norm_num)

/-! ## Indukcija -/

/-- Palica dolžine l se s hitrostjo v giblje pravokotno na polje B (pri letalu je to navpična komponenta B_z): v času t prereže
ploščino l·v·t, pretok je Φ = B·l·v·t; inducirana napetost je po velikosti odvod pretoka.
obrazec: »U_i = B l v«
obrazec: »U_i = B_z l v« -/
theorem gibajoca_se_palica (B l v Ui : ℝ) (Φ : ℝ → ℝ) (hΦ : ∀ t, Φ t = B * (l * (v * t)))
    (h : ∀ t, HasDerivAt Φ Ui t) : Ui = B * l * v := by
  obtain rfl : Φ = fun t => B * l * v * t := funext fun t => by rw [hΦ]; ring
  have := (hasDerivAt_id (0 : ℝ)).const_mul (B * l * v)
  rw [mul_one] at this
  exact (h 0).unique this

example := gibajoca_se_palica 2 3 5 30 (fun t => 2 * (3 * (5 * t))) (fun _ => rfl)
  (fun t => ((((hasDerivAt_id t).const_mul (5 : ℝ)).const_mul 3).const_mul 2).congr_deriv (by norm_num))

/-- Generator: tuljava z N ovoji s ploščino S se v polju B vrti s kotno hitrostjo ω, pretok skozi ovoj je B·S·cos ωt.
Napetost je −N·dΦ/dt; njena največja vrednost (amplituda) je U₀.
obrazec: »U_0 = N B S \omega« -/
theorem generator (N B S ω U₀ : ℝ) (Φ Φ' U : ℝ → ℝ) (hN : 0 ≤ N) (hB : 0 ≤ B) (hS : 0 ≤ S) (hω : 0 < ω)
    (hΦ : ∀ t, Φ t = B * S * Real.cos (ω * t)) (hd : ∀ t, HasDerivAt Φ (Φ' t) t) (hU : ∀ t, U t = -(N * Φ' t))
    (h₀ : IsGreatest (Set.range U) U₀) : U₀ = N * B * S * ω := by
  obtain rfl : Φ = fun t => B * S * Real.cos (ω * t) := funext hΦ
  have hl : ∀ t : ℝ, HasDerivAt (fun t => ω * t) ω t := fun t => by simpa using (hasDerivAt_id t).const_mul ω
  have e : ∀ t, U t = N * B * S * ω * Real.sin (ω * t) := fun t => by
    rw [hU, (hd t).unique ((hl t).cos.const_mul (B * S))]; ring
  refine h₀.unique ⟨⟨Real.pi / 2 / ω, ?_⟩, ?_⟩
  · rw [e, show ω * (Real.pi / 2 / ω) = Real.pi / 2 by field_simp, Real.sin_pi_div_two, mul_one]
  · rintro _ ⟨t, rfl⟩
    rw [e]
    exact mul_le_of_le_one_right (by positivity) (Real.sin_le_one _)

private theorem pretok (t : ℝ) : HasDerivAt (fun t => (1 : ℝ) * 1 * Real.cos (1 * t)) (-Real.sin t) t := by
  simpa using Real.hasDerivAt_cos t

example := generator 1 1 1 1 1 (fun t => 1 * 1 * Real.cos (1 * t)) (fun t => -Real.sin t) Real.sin (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (fun _ => rfl) pretok (fun t => by ring)
  ⟨⟨Real.pi / 2, Real.sin_pi_div_two⟩, by rintro _ ⟨t, rfl⟩; exact Real.sin_le_one t⟩

/-! ## Izmenični tok -/

private theorem povprecje_sin_sq : ∫ x in (0 : ℝ)..2 * Real.pi, Real.sin x ^ 2 = Real.pi := by
  rw [integral_sin_sq]
  simp

private theorem povprecje_sin_cos : ∫ x in (0 : ℝ)..2 * Real.pi, Real.sin x * Real.cos x = 0 := by
  rw [integral_sin_mul_cos₁]
  simp

/-- Efektivna napetost je koren povprečja u² po eni periodi (x = ωt gre od 0 do 2π), u = U₀·sin x.
obrazec: »V_{rms} = \dfrac{V_0}{\sqrt{2}}«
obrazec: »U_{\text{ef}} = \dfrac{U_0}{\sqrt{2}}«
obrazec: »U_0 = \sqrt{2}\,U_{\text{ef}}« -/
theorem efektivna_napetost (U₀ Uef : ℝ) (hU₀ : 0 ≤ U₀)
    (h : Uef = √(1 / (2 * Real.pi) * ∫ x in (0 : ℝ)..2 * Real.pi, (U₀ * Real.sin x) ^ 2)) :
    Uef = U₀ / √2 ∧ U₀ = √2 * Uef := by
  have hπ := Real.pi_pos
  have h₁ : Uef = U₀ / √2 := by
    simp only [mul_pow] at h
    rw [h, intervalIntegral.integral_const_mul, povprecje_sin_sq]
    refine (koren (by positivity) ?_).symm
    rw [div_pow, Real.sq_sqrt (by norm_num)]
    field_simp
  exact ⟨h₁, by rw [h₁]; field_simp⟩

example := efektivna_napetost 2 _ (by norm_num) rfl

/-- Povprečna moč pri napetosti U₀·sin x in toku I₀·sin(x − φ) po eni periodi; U_ef = U₀/√2, I_ef = I₀/√2.
Na uporniku je φ = 0 in U₀ = R·I₀.
obrazec: »P_{av} = V_{rms} I_{rms} \cos\phi«
obrazec: »P = U_{\text{ef}}\,I_{\text{ef}}«
obrazec: »\bar{P} = \dfrac{U_{\text{ef}}^2}{R}« -/
theorem povprecna_moc (U₀ I₀ φ P Uef Ief : ℝ) (hU : Uef = U₀ / √2) (hI : Ief = I₀ / √2)
    (h : P = 1 / (2 * Real.pi) * ∫ x in (0 : ℝ)..2 * Real.pi, U₀ * Real.sin x * (I₀ * Real.sin (x - φ))) :
    P = Uef * Ief * Real.cos φ ∧ (φ = 0 → P = Uef * Ief) ∧
      ∀ R, 0 < R → φ = 0 → U₀ = R * I₀ → P = Uef ^ 2 / R := by
  have hπ := Real.pi_pos
  have h₂ : Uef * Ief = U₀ * I₀ / 2 := by rw [hU, hI, div_mul_div_comm, Real.mul_self_sqrt (by norm_num)]
  have h₁ : P = Uef * Ief * Real.cos φ := by
    have e : (fun x : ℝ => U₀ * Real.sin x * (I₀ * Real.sin (x - φ))) = fun x =>
        U₀ * I₀ * Real.cos φ * Real.sin x ^ 2 - U₀ * I₀ * Real.sin φ * (Real.sin x * Real.cos x) := by
      funext x; rw [Real.sin_sub]; ring
    rw [h, e, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _), intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, povprecje_sin_sq, povprecje_sin_cos, h₂]
    field_simp
    ring
  have h₃ : φ = 0 → P = Uef * Ief := fun e => by rw [h₁, e, Real.cos_zero, mul_one]
  refine ⟨h₁, h₃, fun R hR e hUI => ?_⟩
  rw [h₃ e, hI, hU, hUI]
  field_simp

example := povprecna_moc 2 1 0 _ _ _ rfl rfl rfl

/-- Tuljava: napetost je L·dI/dt, tok I₀·sin ωt; razmerje amplitud je X_L. Kondenzator: tok je C·dU/dt, napetost U₀·sin ωt;
razmerje amplitud je X_C. Pri tem je ω = 2πf.
obrazec: »X_L = \omega L = 2\pi f L«
obrazec: »X_C = \dfrac{1}{\omega C} = \dfrac{1}{2\pi f C}«
obrazec: »X_C = \dfrac{1}{2\pi f C}«
obrazec: »X_L = \omega L,\quad X_C = \dfrac{1}{\omega C}« -/
theorem reaktanci (L C ω f A XL XC : ℝ) (i di uC duC : ℝ → ℝ) (hC : 0 < C) (hA : 0 < A) (hω : 0 < ω)
    (hf : ω = 2 * Real.pi * f) (hi : ∀ t, i t = A * Real.sin (ω * t)) (hdi : ∀ t, HasDerivAt i (di t) t)
    (hu : ∀ t, uC t = A * Real.sin (ω * t)) (hdu : ∀ t, HasDerivAt uC (duC t) t)
    (hXL : ∀ t, L * di t = XL * A * Real.cos (ω * t)) (hXC : ∀ t, C * duC t = A / XC * Real.cos (ω * t)) :
    XL = ω * L ∧ XL = 2 * Real.pi * f * L ∧ XC = 1 / (ω * C) ∧ XC = 1 / (2 * Real.pi * f * C) := by
  have hl : HasDerivAt (fun t => ω * t) ω 0 := by simpa using (hasDerivAt_id (0 : ℝ)).const_mul ω
  have hs := hl.sin.const_mul A
  obtain rfl : i = fun t => A * Real.sin (ω * t) := funext hi
  obtain rfl : uC = fun t => A * Real.sin (ω * t) := funext hu
  have h₁ := hXL 0
  have h₂ := hXC 0
  rw [(hdi 0).unique hs] at h₁
  rw [(hdu 0).unique hs] at h₂
  simp only [mul_zero, Real.cos_zero, one_mul, mul_one] at h₁ h₂
  have e₁ : XL = ω * L := mul_right_cancel₀ hA.ne' (by linarith)
  have e₂ : XC = 1 / (ω * C) := by
    have hX : XC ≠ 0 := by
      rintro rfl
      rw [div_zero] at h₂
      exact (by positivity : C * (A * ω) ≠ 0) h₂
    field_simp at h₂ ⊢
    linarith
  exact ⟨e₁, by rw [e₁, hf], e₂, by rw [e₂, hf]⟩

private theorem sin_odvod (t : ℝ) : HasDerivAt (fun t => (1 : ℝ) * Real.sin (1 * t)) (Real.cos t) t := by
  simpa using Real.hasDerivAt_sin t

example := reaktanci 1 1 1 (1 / (2 * Real.pi)) 1 1 1 _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by field_simp)
  (fun _ => rfl) sin_odvod (fun _ => rfl) sin_odvod (fun t => by simp) (fun t => by simp)

/-- Zaporedni krog RLC: skozi vse teče isti tok, napetosti na R, L in C so kot kompleksna števila I·R, I·iX_L in −I·iX_C.
Impedanca Z je velikost vsote skozi tok, fazni kot φ je argument. Povprečna moč je P = V·I·cos φ (`povprecna_moc`). V resonanci
(X_L = X_C) je I = V/R.
obrazec: »Z = \sqrt{R^2 + (X_L - X_C)^2}«
obrazec: »\cos\phi = \dfrac{R}{Z}«
obrazec: »P = I_{rms}^2 R = V_{rms} I_{rms} \cos\phi«
obrazec: »I = \dfrac{V}{R}« -/
theorem impedanca (R XL XC Z φ V I P : ℝ) (z : ℂ) (hR : 0 < R) (hz : z = R + XL * Complex.I - XC * Complex.I)
    (hZ : Z = ‖z‖) (hφ : φ = z.arg) (hV : V = I * Z) (hP : P = V * I * Real.cos φ) :
    Z = √(R ^ 2 + (XL - XC) ^ 2) ∧ Real.cos φ = R / Z ∧ P = I ^ 2 * R ∧ (XL = XC → I = V / R) := by
  have hre : z.re = R := by simp [hz]
  have him : z.im = XL - XC := by simp [hz]
  have h₀ : z ≠ 0 := fun h => by rw [h, Complex.zero_re] at hre; exact hR.ne hre
  have hZ₀ : Z ≠ 0 := by rw [hZ]; exact norm_ne_zero_iff.mpr h₀
  have h₁ : Real.cos φ = R / Z := by rw [hφ, Complex.cos_arg h₀, hre, hZ]
  have h₂ : Z = √(R ^ 2 + (XL - XC) ^ 2) := by
    rw [hZ]
    exact koren (norm_nonneg z) (by rw [Complex.sq_norm, Complex.normSq_apply, hre, him]; ring)
  refine ⟨h₂, h₁, by rw [hP, h₁, hV]; field_simp, fun h => ?_⟩
  have h₃ : Z = R := by rw [h₂, h, sub_self, zero_pow two_ne_zero, add_zero, Real.sqrt_sq hR.le]
  rw [hV, h₃]
  field_simp

example := impedanca 3 5 1 _ _ _ 2 _ _ (by norm_num) rfl rfl rfl rfl rfl

example := impedanca 3 5 5 _ _ _ 2 _ _ (by norm_num) rfl rfl rfl rfl rfl

/-- Tuljava in kondenzator (nihajni krog brez upora): L·q'' = −q/C. Enačba je ista kot za utež na vzmeti (m → L, k → 1/C,
`FizVrtenje.enacba_nihanja`). Pri vsiljenem nihanju z uporom je resonanca
pri X_L = X_C, to je natanko pri isti krožni frekvenci.
obrazec: »\nu_0 = \dfrac{1}{2\pi\sqrt{LC}}«
obrazec: »\nu_0 = \dfrac{1}{2\pi\sqrt{L\,C}}«
obrazec: »f_0 = \dfrac{1}{2\pi\sqrt{LC}}«
obrazec: »\omega_0 = \dfrac{1}{\sqrt{LC}}«
obrazec: »C = \dfrac{1}{4\pi^2 \nu^2 L}«
obrazec: »C = \dfrac{1}{4\pi^2 f_0^2 L}« -/
theorem nihajni_krog (L C q₀ ω ν : ℝ) (q i a : ℝ → ℝ) (hL : 0 < L) (hC : 0 < C) (hq₀ : 0 < q₀) (hω : 0 < ω)
    (hq : ∀ t, q t = q₀ * Real.sin (ω * t)) (hi : ∀ t, HasDerivAt q (i t) t) (ha : ∀ t, HasDerivAt i (a t) t)
    (h : ∀ t, L * a t = -(1 / C * q t)) (hν : ω = 2 * Real.pi * ν) :
    ω = 1 / √(L * C) ∧ ν = 1 / (2 * Real.pi * √(L * C)) ∧ C = 1 / (4 * Real.pi ^ 2 * ν ^ 2 * L) ∧
      ω * L = 1 / (ω * C) ∧ ∀ ω₁, 0 < ω₁ → ω₁ * L = 1 / (ω₁ * C) → ω₁ = 1 / √(L * C) := by
  have hπ := Real.pi_pos
  have h₁ : 1 / C = L * ω ^ 2 := FizVrtenje.enacba_nihanja L (1 / C) q₀ ω q i a hq₀ hω hq hi ha h
  have h₂ : L * C * ω ^ 2 = 1 := by field_simp at h₁; linarith
  have h₃ : 1 / ω = √(L * C) := koren (by positivity) (by field_simp; linarith)
  have hν₀ : ν = ω / (2 * Real.pi) := by rw [hν]; field_simp
  refine ⟨by rw [← h₃, one_div_one_div], ?_, ?_, ?_, fun ω₁ h₄ h₅ => ?_⟩
  · rw [← h₃, hν₀]; field_simp
  · rw [hν₀]; field_simp; linarith
  · field_simp; linarith
  · rw [← koren (show 0 ≤ 1 / ω₁ by positivity) (show (1 / ω₁) ^ 2 = L * C by field_simp at h₅ ⊢; linarith), one_div_one_div]

example := nihajni_krog 1 1 1 1 (1 / (2 * Real.pi)) (fun t => 1 * Real.sin (1 * t)) Real.cos (fun t => -Real.sin t)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (fun _ => rfl) sin_odvod Real.hasDerivAt_cos
  (fun t => by simp) (by field_simp)

/-- Razmerje napetosti in toka na kondenzatorju je X_C; na tuljavi v resonanci V_L = I·X_L, X_L = ω₀L (`reaktanci`).
obrazec: »I = \dfrac{V}{X_C}«
obrazec: »V_L = I \omega_0 L« -/
theorem napetost_in_tok_ac (V I XC VL XL ω₀ L : ℝ) (hI : 0 < I) (hXC : 0 < XC) (h : XC = V / I)
    (h₁ : XL = VL / I) (h₂ : XL = ω₀ * L) : I = V / XC ∧ VL = I * ω₀ * L := by
  have e₁ : V = XC * I := by rw [h]; field_simp
  have e₂ : VL = XL * I := by rw [h₁]; field_simp
  exact ⟨by rw [e₁]; field_simp, by rw [e₂, h₂]; ring⟩

example := napetost_in_tok_ac 220 2 110 50 25 1000 0.025 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Energija kondenzatorja CU²/2 in tuljave LI²/2 se v krogu brez upora ohrani: na začetku teče tok 0, pri največjem
toku je U = 0.
obrazec: »\tfrac{1}{2} C U_0^2 = \tfrac{1}{2} L I_0^2« -/
theorem energija_nihajnega_kroga (C L U₀ I₀ : ℝ)
    (h : 1 / 2 * C * U₀ ^ 2 + 1 / 2 * L * 0 ^ 2 = 1 / 2 * C * 0 ^ 2 + 1 / 2 * L * I₀ ^ 2) :
    1 / 2 * C * U₀ ^ 2 = 1 / 2 * L * I₀ ^ 2 := by
  linarith

example := energija_nihajnega_kroga 4 1 3 6 (by norm_num)

/-- Ista tuljava, ν = 1/(2π√(LC)) (`nihajni_krog`).
obrazec: »\dfrac{C_2}{C_1} = \left(\dfrac{\nu_1}{\nu_2}\right)^2« -/
theorem uglasevanje (L C₁ C₂ ν₁ ν₂ : ℝ) (hL : 0 < L) (hC₁ : 0 < C₁) (hC₂ : 0 < C₂)
    (h₁ : ν₁ = 1 / (2 * Real.pi * √(L * C₁))) (h₂ : ν₂ = 1 / (2 * Real.pi * √(L * C₂))) :
    C₂ / C₁ = (ν₁ / ν₂) ^ 2 := by
  have hπ := Real.pi_pos
  have e₁ : ν₁ ^ 2 = 1 / (4 * Real.pi ^ 2 * (L * C₁)) := by
    rw [h₁, div_pow, mul_pow, Real.sq_sqrt (by positivity)]; ring
  have e₂ : ν₂ ^ 2 = 1 / (4 * Real.pi ^ 2 * (L * C₂)) := by
    rw [h₂, div_pow, mul_pow, Real.sq_sqrt (by positivity)]; ring
  rw [div_pow, e₁, e₂]
  field_simp

example := uglasevanje 1 1 4 _ _ (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-! ## Polprevodniki in logična vrata -/

private theorem polnovalna (f : ℝ) (hf : 0 < f) :
    IsLeast {T : ℝ | 0 < T ∧ Function.Periodic (fun t => |Real.sin (2 * Real.pi * f * t)|) T} (1 / (2 * f)) := by
  have hπ := Real.pi_pos
  refine ⟨⟨by positivity, fun t => ?_⟩, ?_⟩
  · have : 2 * Real.pi * f * (t + 1 / (2 * f)) = 2 * Real.pi * f * t + Real.pi := by field_simp
    simp only [this, Real.sin_add_pi, abs_neg]
  · rintro T ⟨hT, hp⟩
    have h := hp 0
    simp only [zero_add, mul_zero, Real.sin_zero, abs_zero, abs_eq_zero] at h
    obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp h
    have hn' : (n : ℝ) = 2 * f * T := mul_right_cancel₀ hπ.ne' (by linarith)
    have : (0 : ℝ) < n := by rw [hn']; positivity
    have : (1 : ℝ) ≤ n := by exact_mod_cast Int.add_one_le_iff.mpr (by exact_mod_cast this : (0 : ℤ) < n)
    rw [div_le_iff₀ (by positivity)]
    linarith

private theorem polvalna (f : ℝ) (hf : 0 < f) :
    IsLeast {T : ℝ | 0 < T ∧ Function.Periodic (fun t => max (Real.sin (2 * Real.pi * f * t)) 0) T} (1 / f) := by
  have hπ := Real.pi_pos
  refine ⟨⟨by positivity, fun t => ?_⟩, ?_⟩
  · have : 2 * Real.pi * f * (t + 1 / f) = 2 * Real.pi * f * t + 2 * Real.pi := by field_simp
    simp only [this, Real.sin_add_two_pi]
  · rintro T ⟨hT, hp⟩
    have h := hp (1 / (4 * f))
    have a : 2 * Real.pi * f * (1 / (4 * f)) = Real.pi / 2 := by field_simp; ring
    have b : 2 * Real.pi * f * (1 / (4 * f) + T) = 2 * Real.pi * f * T + Real.pi / 2 := by rw [mul_add, a]; ring
    simp only [a, b, Real.sin_add_pi_div_two, Real.sin_pi_div_two] at h
    rw [max_eq_left (zero_le_one' ℝ)] at h
    have hc : Real.cos (2 * Real.pi * f * T) = 1 := by
      rcases max_choice (Real.cos (2 * Real.pi * f * T)) 0 with h' | h' <;> rw [h'] at h
      · exact h
      · exact absurd h zero_ne_one
    obtain ⟨n, hn⟩ := (Real.cos_eq_one_iff _).mp hc
    have hn' : (n : ℝ) = f * T := mul_right_cancel₀ (show 2 * Real.pi ≠ 0 by positivity) (by linarith)
    have : (0 : ℝ) < n := by rw [hn']; positivity
    have : (1 : ℝ) ≤ n := by exact_mod_cast Int.add_one_le_iff.mpr (by exact_mod_cast this : (0 : ℤ) < n)
    rw [div_le_iff₀ hf]
    linarith

/-- Polnovalni usmernik da |sin ωt|, polvalni max(sin ωt, 0). Osnovna perioda je najmanjša perioda T; vhod ima ω = 2πf.
obrazec: »f_{out} = 2 f_{in}«
obrazec: »f_{out} = 2f«
obrazec: »f_{out} = f_{in}«
obrazec: »f_{out} = f«
obrazec: »T = \dfrac{1}{f_{out}}« -/
theorem usmernika (f T₂ T₁ f₂ f₁ : ℝ) (hf : 0 < f)
    (h₂ : IsLeast {T : ℝ | 0 < T ∧ Function.Periodic (fun t => |Real.sin (2 * Real.pi * f * t)|) T} T₂)
    (h₁ : IsLeast {T : ℝ | 0 < T ∧ Function.Periodic (fun t => max (Real.sin (2 * Real.pi * f * t)) 0) T} T₁)
    (hf₂ : f₂ = 1 / T₂) (hf₁ : f₁ = 1 / T₁) : f₂ = 2 * f ∧ f₁ = f ∧ T₂ = 1 / f₂ ∧ T₁ = 1 / f₁ := by
  have e₂ := h₂.unique (polnovalna f hf)
  have e₁ := h₁.unique (polvalna f hf)
  exact ⟨by rw [hf₂, e₂, one_div_one_div], by rw [hf₁, e₁, one_div_one_div], by rw [hf₂, one_div_one_div],
    by rw [hf₁, one_div_one_div]⟩

example := usmernika 50 _ _ _ _ (by norm_num) (polnovalna 50 (by norm_num)) (polvalna 50 (by norm_num)) rfl rfl

/-- Dvojna negacija in De Morganova zakona za logični vrednosti 0 in 1.
obrazec: »\overline{\overline{X}} = X«
obrazec: »\overline{A \cdot B} = \overline{A} + \overline{B},\quad \overline{A + B} = \overline{A} \cdot \overline{B}« -/
theorem logicna_vrata (X A B : Bool) : (!!X) = X ∧ (!(A && B)) = (!A || !B) ∧ (!(A || B)) = (!A && !B) := by
  revert X A B
  decide

/-- Diode v prevodni smeri zaporedno z uporom: vsota napetosti v zanki je nič, V − Σ V_D − I·R = 0.
Če katera od diod zapira, je njen V_D vsa preostala napetost in I = 0.
obrazec: »I = \dfrac{V - V_D}{R}«
obrazec: »I = \dfrac{V - \sum V_D}{R}« -/
theorem diode_in_upornik {ι : Type} [Fintype ι] (V R I V₁ I₁ : ℝ) (VD : ι → ℝ) (hR : 0 < R)
    (h : V - ∑ i, VD i - I * R = 0) (h₁ : V - V₁ - I₁ * R = 0) : I = (V - ∑ i, VD i) / R ∧ I₁ = (V - V₁) / R := by
  constructor <;> rw [eq_div_iff hR.ne'] <;> linarith

example := diode_in_upornik 6 2 2 2 2 (fun _ : Fin 2 => 1) (by norm_num) (by norm_num [Finset.sum_const]) (by norm_num)

/-- Pari nastajajo s hitrostjo G, ki je odvisna le od temperature, in izginjajo s hitrostjo r·n_e·n_h. V ravnovesju
sta enaki, tudi v čistem polprevodniku, kjer je n_e = n_h = n_i; koeficient r je v čistem in dopiranem
polprevodniku isti.
obrazec: »n_e n_h = n_i^2« -/
theorem elektroni_in_vrzeli (G r ne nh ni : ℝ) (hr : 0 < r) (h : G = r * ne * nh) (h₁ : G = r * ni * ni) :
    ne * nh = ni ^ 2 := by
  exact mul_left_cancel₀ hr.ne' (by linarith)

example := elektroni_in_vrzeli 36 1 18 2 6 (by norm_num) (by norm_num) (by norm_num)

/-! ## Azimut -/

/-- Azimuta A in A' ∈ [0°, 360°). Nasprotna smer je zasuk za 180° (do polnih krogov natančno).
obrazec: »A' = A - 180^\circ«
obrazec: »A' = A + 180^\circ« -/
theorem nasprotni_azimut (A A₁ : ℝ) (k : ℤ) (h₀ : 0 ≤ A) (h₁ : A < 360) (h₂ : 0 ≤ A₁) (h₃ : A₁ < 360)
    (h : A₁ = A + 180 + 360 * k) : (180 ≤ A → A₁ = A - 180) ∧ (A < 180 → A₁ = A + 180) := by
  have a : (k : ℝ) < 1 := by linarith
  have b : (-2 : ℝ) < k := by linarith
  have a' : k < 1 := by exact_mod_cast a
  have b' : -2 < k := by exact_mod_cast b
  have hk : k = -1 ∨ k = 0 := by omega
  rcases hk with rfl | rfl <;> push_cast at h <;> exact ⟨fun _ => by linarith, fun _ => by linarith⟩

example := nasprotni_azimut 195 15 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Deklinacija δ je kot, za katerega je magnetni sever vzhodno od geografskega: azimut iste smeri je od
geografskega severa za δ večji.
obrazec: »A_g = A_m + \delta«
obrazec: »A_m = A_g - \delta« -/
theorem deklinacija (Ag Am δ : ℝ) (h : δ = Ag - Am) : Ag = Am + δ ∧ Am = Ag - δ := by
  constructor <;> linarith

example := deklinacija 330 326 4 (by norm_num)

end Evklid.Generatorji.FizElektrika
