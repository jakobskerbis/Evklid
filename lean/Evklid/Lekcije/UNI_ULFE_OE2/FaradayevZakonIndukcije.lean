/-
vir: content/lessons/UNI-ULFE-OE2/faradayev-zakon-indukcije.md
sha256: c2f08db360075162be4094f0cc32392362d50f69c6a560461b68331d6f1e05ec
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene (cm², ms, mV, mA, mN, mW so potence 10); vektorji so v ℝ³
(`Fin 3 → ℝ`), `norma` je dolžina, `Kot a b α` kot med vektorjema. Naravni zakoni so predpostavke: indukcijski zakon za en ovoj, u = −Φ'
(`Ovoj`), tuljava je zaporedje ovojev (`Tuljava`), Lorentzova sila q(v × B) (`silaN`), sila na vodnik F = NibB, Ohmov zakon i = u/R, polje
dolgega ravnega vodnika μ₀i/(2πr) (`polje`, iz lekcije Magnetno polje toka). Pretok (`pretok`) je integral B·n po ravni ploskvi z enotsko
normalo n, ploskev je podana z množico v ravnini; pretok zanke ob vodniku (`zanka`) je dvojni integral po pravokotniku. μ₀ = 4π·10⁻⁷ (`mu0`).
Trapezno pravilo je dokazano kot natančen integral odsekoma linearne napetosti med vzorci, »≈« pri njem pomeni ta model. Drugod je »≈«
dokazan z mejo pol enote zadnjega zapisanega mesta (pri 78,5 za zaokroženi produkt z ≤).
Ni v Leanu: da zakoni veljajo (izkustvo, Faradayev poskus); pravilo desne roke kot kretnja; smeri induciranih tokov in odboj obroča;
Lenzovo pravilo kot posledica ohranitve energije v splošnem (dokazano je ravnovesje moči pri palici); Maxwellova enačba za ∮E·dl, dva
voltmetra, Faradayev disk; vrtinčni tokovi, Rogowskijeva tuljava, preizkušanje; analogije; meritve napetosti (podatki); enote; risba;
besedila nalog (podatki so v predpostavkah izrekov); seznam »Za izpit« kot navodilo (izpeljave same so dokazane).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFE_OE2.FaradayevZakonIndukcije

open Real Matrix

/-! ## Količine in zakoni -/

/-- Indukcijska konstanta. -/
noncomputable def mu0 : ℝ := 4 * π * 10 ^ (-7 : ℤ)
/-- Dolžina vektorja. -/
noncomputable def norma (a : Fin 3 → ℝ) : ℝ := √(a ⬝ᵥ a)
/-- α je kot med vektorjema a in b. -/
def Kot (a b : Fin 3 → ℝ) (α : ℝ) : Prop := 0 ≤ α ∧ α ≤ π ∧ a ⬝ᵥ b = norma a * norma b * cos α
/-- Pretok polja B skozi ravno ploskev S z enotsko normalo n. -/
noncomputable def pretok (S : Set (ℝ × ℝ)) (B : ℝ × ℝ → Fin 3 → ℝ) (n : Fin 3 → ℝ) : ℝ := ∫ x in S, B x ⬝ᵥ n
/-- Lorentzova sila na naboj q s hitrostjo v v polju B. -/
noncomputable def silaN (q : ℝ) (v B : Fin 3 → ℝ) : Fin 3 → ℝ := q • (v ⨯₃ B)
/-- Indukcijski zakon za en ovoj ob času t. -/
def Ovoj (Φ : ℝ → ℝ) (u t : ℝ) : Prop := HasDerivAt Φ (-u) t
/-- Tuljava iz N ovojev s pretoki Φ_k: napetost je vsota napetosti ovojev. -/
def Tuljava {N : ℕ} (Φ : Fin N → ℝ → ℝ) (u t : ℝ) : Prop := ∃ e : Fin N → ℝ, (∀ k, Ovoj (Φ k) (e k) t) ∧ u = ∑ k, e k
/-- Tuljava iz N ovojev z istim pretokom Φ. -/
def Navitje (N : ℕ) (Φ : ℝ → ℝ) (u t : ℝ) : Prop := Tuljava (fun _ : Fin N => Φ) u t
/-- Polje dolgega ravnega vodnika s tokom i na razdalji r. -/
noncomputable def polje (i r : ℝ) : ℝ := mu0 * i / (2 * π * r)
/-- Pretok skozi pravokotno zanko ob vodniku: stranica b vzdolž vodnika, od r₁ do r₂. -/
noncomputable def zanka (i b r₁ r₂ : ℝ) : ℝ := ∫ r in r₁..r₂, ∫ _y in (0 : ℝ)..b, polje i r

/-! ## Pomožni izreki -/

/-- pomozno -/
theorem mu0_pos : 0 < mu0 := by unfold mu0; positivity
/-- pomozno -/
theorem kon : mu0 / (2 * π) = 2 * 10 ^ (-7 : ℤ) := by have := pi_ne_zero; unfold mu0; field_simp; norm_num
/-- pomozno -/
theorem polje_eq (i r : ℝ) : polje i r = 2 * 10 ^ (-7 : ℤ) * i / r := by rw [← kon, polje]; field_simp
/-- pomozno -/
theorem raste (c t : ℝ) : HasDerivAt (fun t => c * t) c t := by simpa using (hasDerivAt_id t).const_mul c
/-- pomozno -/
theorem navitje_u {N : ℕ} {Φ : ℝ → ℝ} {u t d : ℝ} (h : Navitje N Φ u t) (hd : HasDerivAt Φ d t) : u = -(N * d) := by
  obtain ⟨e, he, rfl⟩ := h
  have k : ∀ k, e k = -d := fun k => by rw [← (he k).unique hd, neg_neg]
  simp [k]
/-- pomozno -/
theorem navitje_je {N : ℕ} {Φ : ℝ → ℝ} {t d : ℝ} (hd : HasDerivAt Φ d t) : Navitje N Φ (-(N * d)) t :=
  ⟨fun _ => -d, fun _ => by rw [Ovoj, neg_neg]; exact hd, by simp⟩
/-- pomozno -/
theorem koren {x y : ℝ} (hy : 0 ≤ y) (h : x = y ^ 2) : √x = y := by rw [h, Real.sqrt_sq hy]
/-- pomozno -/
theorem zanka_eq {b r₁ r₂ : ℝ} (i : ℝ) (h1 : 0 < r₁) (h2 : 0 < r₂) : zanka i b r₁ r₂ = mu0 * i * b / (2 * π) * log (r₂ / r₁) := by
  unfold zanka
  rw [← integral_inv_of_pos h1 h2, ← intervalIntegral.integral_const_mul]
  refine intervalIntegral.integral_congr fun r _ => ?_
  simp only [intervalIntegral.integral_const, smul_eq_mul, polje]; ring
set_option exponentiation.threshold 500 in
/-- pomozno -/
theorem ln5 : 1.6094 < log 5 ∧ log 5 < 1.6095 := by
  have a : 339 * log 2 < 146 * log 5 := by
    rw [← Nat.cast_ofNat (n := 339), ← Nat.cast_ofNat (n := 146), ← Real.log_pow, ← Real.log_pow]
    exact Real.log_lt_log (by positivity) (by norm_num)
  have b : 205 * log 5 < 476 * log 2 := by
    rw [← Nat.cast_ofNat (n := 205), ← Nat.cast_ofNat (n := 476), ← Real.log_pow, ← Real.log_pow]
    exact Real.log_lt_log (by positivity) (by norm_num)
  constructor <;> linarith [log_two_gt_d9, log_two_lt_d9]
/-! ## Uvodni primer -/

/-- Ploščina ovoja s stranico 0,04.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#uvod-1
besedilo: »Ploščina enega ovoja: $A = 0{,}04 \cdot 0{,}04 = 0{,}0016\,\mathrm{m^2}$.« -/
theorem uvod_1 : MeasureTheory.volume.real (Set.Icc (0 : ℝ) 0.04 ×ˢ Set.Icc (0 : ℝ) 0.04) = 0.04 * 0.04 ∧ (0.04 * 0.04 : ℝ) = 0.0016 := by
  refine ⟨?_, by norm_num⟩
  rw [MeasureTheory.measureReal_def, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, ENNReal.toReal_mul, Real.volume_Icc, ENNReal.toReal_ofReal (by norm_num)]; norm_num

/-- pomozno -/
theorem homogeno (S : Set (ℝ × ℝ)) {A : ℝ} (hA : MeasureTheory.volume.real S = A) (B n : Fin 3 → ℝ) : pretok S (fun _ => B) n = A * (B ⬝ᵥ n) := by
  rw [pretok, MeasureTheory.setIntegral_const, hA, smul_eq_mul]

/-- Uvodni primer: polje z gostoto b(t) pravokotno na ovoje, b naraste od 0 do 0,30. -/
def Uvod (Φ b : ℝ → ℝ) : Prop := (∀ t, Φ t = pretok (Set.Icc 0 0.04 ×ˢ Set.Icc 0 0.04) (fun _ => ![0, 0, b t]) ![0, 0, 1]) ∧
  (∃ c, ∀ t, b t = c * t) ∧ b 0.020 = 0.30
/-- pomozno -/
theorem uvod_F {Φ b : ℝ → ℝ} (h : Uvod Φ b) : ∀ t, Φ t = 0.024 * t := by
  obtain ⟨h1, ⟨c, hc⟩, h2⟩ := h
  have k : c = 15 := by rw [hc] at h2; norm_num at h2; linarith
  intro t
  rw [h1, homogeno _ uvod_1.1, hc, k]; simp [Fin.sum_univ_three, dotProduct]; ring
/-- pomozno -/
theorem uvod_je : Uvod (fun t => pretok (Set.Icc 0 0.04 ×ˢ Set.Icc 0 0.04) (fun _ => ![0, 0, 15 * t]) ![0, 0, 1]) (fun t => 15 * t) :=
  ⟨fun _ => rfl, ⟨15, fun _ => rfl⟩, by norm_num⟩

/-- Uvodni primer: sprememba skupnega pretoka skozi 50 ovojev.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#uvod-2
besedilo: »Sprememba skupnega pretoka skozi vse ovoje: $N A \Delta B = 50 \cdot 0{,}0016 \cdot 0{,}30 = 0{,}024\,\mathrm{Wb}$.« -/
theorem uvod_2 {Φ b : ℝ → ℝ} (h : Uvod Φ b) : ∑ _k : Fin 50, Φ 0.020 - ∑ _k : Fin 50, Φ 0 = 50 * 0.0016 * 0.30 ∧ (50 * 0.0016 * 0.30 : ℝ) = 0.024 := by
  simp only [uvod_F h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; norm_num

example := uvod_2 uvod_je

/-- Uvodni primer: velikost napetosti je ves čas 1,2.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#uvod-3
besedilo: »Napetost: $0{,}024\,\mathrm{Wb} / 0{,}020\,\mathrm{s} = 1{,}2\,\mathrm{V}$.« -/
theorem uvod_3 {Φ b : ℝ → ℝ} (h : Uvod Φ b) {u t : ℝ} (hu : Navitje 50 Φ u t) : |u| = 0.024 / 0.020 ∧ |u| = 1.2 := by
  have : u = -1.2 := by rw [navitje_u hu (d := 0.024) (by rw [funext (uvod_F h)]; exact raste _ _)]; norm_num
  rw [this]; norm_num

/-- pomozno -/
theorem uvod_u : Navitje 50 (fun t => pretok (Set.Icc 0 0.04 ×ˢ Set.Icc 0 0.04) (fun _ => ![0, 0, 15 * t]) ![0, 0, 1]) (-((50 : ℕ) * 0.024)) 0 :=
  navitje_je (by have := uvod_F uvod_je; rw [funext this]; exact raste _ _)

example := uvod_3 uvod_je uvod_u

/-- Uvodni primer: tok v krogu z upornostjo 20 po Ohmovem zakonu.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#uvod-4
besedilo: »Če sta tuljava in voltmeter sklenjena v krog z upornostjo $20\,\mathrm{\Omega}$, teče tok $1{,}2 / 20 = 0{,}06\,\mathrm{A}$« -/
theorem uvod_4 {Φ b : ℝ → ℝ} (h : Uvod Φ b) {u t i : ℝ} (hu : Navitje 50 Φ u t) (hi : |u| = 20 * i) : i = 1.2 / 20 ∧ i = 0.06 := by
  rw [(uvod_3 h hu).2] at hi; norm_num at hi ⊢; linarith

example := uvod_4 uvod_je uvod_u (i := 0.06) (by rw [(uvod_3 uvod_je uvod_u).2]; norm_num)

/-! ## Pretok in Faradayev zakon -/

/-- Homogeno polje in ravna ploskev s ploščino A.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#homogeno-polje
besedilo: »V homogenem polju in na ravni ploskvi je $\Phi = B A \cos\alpha$, kjer je $\alpha$ kot med $\vec B$ in normalo.« -/
theorem homogeno_polje (S : Set (ℝ × ℝ)) {A α : ℝ} {B n : Fin 3 → ℝ} (hA : MeasureTheory.volume.real S = A) (hn : norma n = 1) (h : Kot B n α) :
    pretok S (fun _ => B) n = norma B * A * cos α := by rw [homogeno S hA, h.2.2, hn]; ring

/-- pomozno -/
theorem kot_pravi : norma ![0, 0, 1] = 1 ∧ Kot ![0, 0, 1] ![0, 0, 1] 0 := by
  have : norma ![0, 0, 1] = 1 := koren zero_le_one (by simp [dotProduct, Fin.sum_univ_three])
  exact ⟨this, le_rfl, pi_pos.le, by rw [this]; simp [dotProduct, Fin.sum_univ_three]⟩

example := homogeno_polje _ uvod_1.1 kot_pravi.1 kot_pravi.2

/-- Sklopljeni pretok je vsota pretokov ovojev; pri enakih je NΦ.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#sklopljeni
besedilo: »**Definicija.** Če $N$ ovojev objema isti pretok $\Phi$, je **sklopljeni pretok** tuljave $\Psi = N\Phi$. Kadar so pretoki skozi ovoje različni, je $\Psi$ njihova vsota.« -/
theorem sklopljeni {N : ℕ} (φ : Fin N → ℝ) : (∀ Φ, (∀ k, φ k = Φ) → ∑ k, φ k = N * Φ) := fun Φ h => by simp [h]

example := sklopljeni (N := 2) (fun _ => 3) 3 (fun _ => rfl)

/-- Faradayev zakon za tuljavo: iz zakona za posamezne ovoje (pretoki so lahko različni).
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#faraday
besedilo: »$$u_i = -\frac{\mathrm{d}\Psi}{\mathrm{d}t}$$« -/
theorem faraday {N : ℕ} {Φ : Fin N → ℝ → ℝ} {u t : ℝ} (h : Tuljava Φ u t) : u = -deriv (fun t => ∑ k, Φ k t) t := by
  obtain ⟨e, he, rfl⟩ := h
  rw [(HasDerivAt.fun_sum fun k _ => he k).deriv]; simp

example := faraday (N := 2) (Φ := fun _ t => 3 * t) (t := 1) (navitje_je (raste 3 1))

/-! ## Gibalna napetost -/

/-- Ravnovesje v palici vzdolž osi y, ki se giblje vzdolž x v polju vzdolž z: električna sila uravnovesi magnetno, napetost med koncema je Blv.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#ravnovesje
besedilo: »Elektroni se kopičijo na enem koncu, dokler električno polje ne uravnovesi magnetne sile. Takrat je med koncema napetost.« -/
theorem ravnovesje {q v b l : ℝ} {E : Fin 3 → ℝ} (hq : q ≠ 0) (h : q • E + silaN q ![v, 0, 0] ![0, 0, b] = 0) :
    E = ![0, v * b, 0] ∧ ∫ _y in (0 : ℝ)..l, E 1 = b * l * v := by
  have e : E = -(![v, 0, 0] ⨯₃ ![0, 0, b]) := by
    rw [silaN, ← smul_add] at h
    exact eq_neg_of_add_eq_zero_left ((smul_eq_zero.1 h).resolve_left hq)
  have e' : E = ![0, v * b, 0] := by rw [e]; ext i; fin_cases i <;> simp [cross_apply]
  refine ⟨e', ?_⟩
  rw [e']; simp; ring

example := ravnovesje (q := 1) (v := 2) (b := 3) (l := 4) (E := ![0, 2 * 3, 0]) one_ne_zero (by ext i; fin_cases i <;> simp [silaN, cross_apply])

/-- Delo magnetne sile na naboj q vzdolž palice (0, −l, 0), na enoto naboja.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#gibalna
besedilo: »$$u_i = B l v$$«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem gibalna {q : ℝ} (hq : q ≠ 0) (v b l : ℝ) : silaN q ![v, 0, 0] ![0, 0, b] ⬝ᵥ ![0, -l, 0] = q * v * b * l ∧
    silaN q ![v, 0, 0] ![0, 0, b] ⬝ᵥ ![0, -l, 0] / q = b * l * v := by
  have e : silaN q ![v, 0, 0] ![0, 0, b] ⬝ᵥ ![0, -l, 0] = q * v * b * l := by simp [silaN, cross_apply, dotProduct, Fin.sum_univ_three]; exact Or.inl (by ring)
  exact ⟨e, by rw [e]; field_simp⟩

example := gibalna two_ne_zero 3 4 5

/-- pomozno -/
theorem tirnici_F {b l v u t : ℝ} {x Φ : ℝ → ℝ} (hx : HasDerivAt x v t) (hF : ∀ t, Φ t = b * (l * x t)) (hu : Ovoj Φ u t) :
    HasDerivAt Φ (b * l * v) t ∧ u = -(b * l * v) := by
  have d : HasDerivAt Φ (b * l * v) t := by rw [funext hF]; exact ((hx.const_mul l).const_mul b).congr_deriv (by ring)
  exact ⟨d, by rw [← hu.unique d, neg_neg]⟩

/-- Palica na tirnicah: ploščina lx(t) raste s hitrostjo lv, pretok s hitrostjo Blv; velikost je enaka delu Lorentzove sile na enoto naboja.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#tirnici
besedilo: »Če palica drsi po dveh tirnicah, ki sta na koncu sklenjeni, se ploščina zanke v času $\mathrm{d}t$ poveča za $l v\,\mathrm{d}t$. Pretok se poveča za $B l v\,\mathrm{d}t$, zato je $\left|\mathrm{d}\Phi/\mathrm{d}t\right| = B l v$. Obe razlagi, z Lorentzovo silo in s spremembo pretoka, se ujemata.« -/
theorem tirnici {q b l v u t : ℝ} {x Φ : ℝ → ℝ} (hq : q ≠ 0) (hx : HasDerivAt x v t) (hF : ∀ t, Φ t = b * (l * x t)) (hu : Ovoj Φ u t)
    (hb : 0 ≤ b) (hl : 0 ≤ l) (hv : 0 ≤ v) : HasDerivAt (fun t => l * x t) (l * v) t ∧ HasDerivAt Φ (b * l * v) t ∧ |deriv Φ t| = b * l * v ∧
      |u| = silaN q ![v, 0, 0] ![0, 0, b] ⬝ᵥ ![0, -l, 0] / q := by
  obtain ⟨d, e⟩ := tirnici_F hx hF hu
  exact ⟨hx.const_mul l, d, by rw [d.deriv, abs_of_nonneg (by positivity)], by rw [(gibalna hq v b l).2, e, abs_neg, abs_of_nonneg (by positivity)]⟩

/-- pomozno -/
theorem tirnici_je : Ovoj (fun t => 4 * (5 * (3 * t))) (-(4 * 5 * 3)) 1 := by
  rw [Ovoj, neg_neg]; exact (((raste 3 1).const_mul 5).const_mul 4).congr_deriv (by ring)

example := tirnici (q := 1) (b := 4) (l := 5) one_ne_zero (raste 3 1) (fun _ => rfl) tirnici_je (by norm_num) (by norm_num) (by norm_num)

/-! ## Vrteča se tuljava -/

/-- pomozno -/
theorem vrt_n (α : ℝ) : norma ![cos α, sin α, 0] = 1 := koren zero_le_one (by
  simp [dotProduct, Fin.sum_univ_three]; linear_combination sin_sq_add_cos_sq α)

/-- Normala (cos ωt, sin ωt, 0) oklepa s poljem (B, 0, 0) kot ωt; sklopljeni pretok.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#vrtenje-pretok
besedilo: »Kot med normalo in poljem je $\alpha = \omega t$, sklopljeni pretok je $\Psi = N B A \cos\omega t$.« -/
theorem vrtenje_pretok (N : ℕ) (S : Set (ℝ × ℝ)) {A b ω t : ℝ} (hA : MeasureTheory.volume.real S = A) (hb : 0 ≤ b) (h0 : 0 ≤ ω * t) (hp : ω * t ≤ π) :
    Kot ![b, 0, 0] ![cos (ω * t), sin (ω * t), 0] (ω * t) ∧ ∀ s, ∑ _k : Fin N, pretok S (fun _ => ![b, 0, 0]) ![cos (ω * s), sin (ω * s), 0] = N * b * A * cos (ω * s) := by
  refine ⟨⟨h0, hp, ?_⟩, fun s => ?_⟩
  · rw [vrt_n, norma, koren hb (by simp [dotProduct, Fin.sum_univ_three, sq])]; simp [dotProduct, Fin.sum_univ_three]
  · rw [homogeno S hA]; simp [dotProduct, Fin.sum_univ_three]; ring

example := vrtenje_pretok 2 _ uvod_1.1 (b := 3) (ω := 1) (t := 1) (by norm_num) (by norm_num) (by linarith [pi_gt_three])

/-- pomozno -/
theorem cos_odvod (a ω t : ℝ) : HasDerivAt (fun t => a * cos (ω * t)) (-(a * ω * sin (ω * t))) t :=
  (((raste ω t).cos).const_mul a).congr_deriv (by ring)

/-- Napetost vrteče se tuljave; Φ je pretok skozi en ovoj.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#vrtenje
besedilo: »$$u_i = N B A \omega \sin\omega t$$« -/
theorem vrtenje {N : ℕ} {S : Set (ℝ × ℝ)} {A b ω t u : ℝ} (hA : MeasureTheory.volume.real S = A)
    (hu : Navitje N (fun s => pretok S (fun _ => ![b, 0, 0]) ![cos (ω * s), sin (ω * s), 0]) u t) : u = N * b * A * ω * sin (ω * t) := by
  have e : (fun s => pretok S (fun _ => ![b, 0, 0]) ![cos (ω * s), sin (ω * s), 0]) = fun s => b * A * cos (ω * s) := by
    funext s; rw [homogeno S hA]; simp [dotProduct, Fin.sum_univ_three]; ring
  rw [e] at hu
  rw [navitje_u hu (cos_odvod _ _ _)]; ring

/-- pomozno -/
theorem vrtenje_je (N : ℕ) (b ω t : ℝ) : Navitje N (fun s => pretok (Set.Icc (0 : ℝ) 0.04 ×ˢ Set.Icc (0 : ℝ) 0.04) (fun _ => ![b, 0, 0]) ![cos (ω * s), sin (ω * s), 0])
    (-(N * -(b * (0.04 * 0.04) * ω * sin (ω * t)))) t := by
  refine navitje_je ?_
  rw [show (fun s => pretok (Set.Icc (0 : ℝ) 0.04 ×ˢ Set.Icc (0 : ℝ) 0.04) (fun _ => ![b, 0, 0]) ![cos (ω * s), sin (ω * s), 0]) = fun s => b * (0.04 * 0.04) * cos (ω * s) by
    funext s; rw [homogeno _ uvod_1.1]; simp [dotProduct, Fin.sum_univ_three]; ring]
  exact cos_odvod _ _ _

example := vrtenje uvod_1.1 (vrtenje_je 2 3 5 1)

/-- Efektivna vrednost: kvadratno povprečje v eni periodi 2π/ω.
pomozno -/
theorem efektivna {a ω : ℝ} (ha : 0 ≤ a) (hw : 0 < ω) : √(1 / (2 * π / ω) * ∫ t in (0 : ℝ)..(2 * π / ω), (a * sin (ω * t)) ^ 2) = a / √2 := by
  have k : ∫ t in (0 : ℝ)..(2 * π / ω), (a * sin (ω * t)) ^ 2 = a ^ 2 * (ω⁻¹ * π) := by
    simp only [mul_pow]
    rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_comp_mul_left (fun x => sin x ^ 2) hw.ne', mul_zero, mul_div_cancel₀ _ hw.ne',
      integral_sin_sq]
    simp
  have p := pi_pos
  refine koren (by positivity) ?_
  rw [k, div_pow, Real.sq_sqrt (by norm_num)]; field_simp

/-- Amplituda NBAω (dosežena) in efektivna vrednost.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#amplituda
besedilo: »To je izmenična napetost z amplitudo $\hat u = N B A \omega$ in efektivno vrednostjo $\hat u / \sqrt 2$« -/
theorem amplituda {N : ℕ} {b A ω : ℝ} (hb : 0 ≤ b) (hA : 0 ≤ A) (hw : 0 < ω) : (∀ t, |N * b * A * ω * sin (ω * t)| ≤ N * b * A * ω) ∧
    (∃ t, N * b * A * ω * sin (ω * t) = N * b * A * ω) ∧
    √(1 / (2 * π / ω) * ∫ t in (0 : ℝ)..(2 * π / ω), (N * b * A * ω * sin (ω * t)) ^ 2) = N * b * A * ω / √2 := by
  have p : 0 ≤ N * b * A * ω := by positivity
  refine ⟨fun t => ?_, ⟨π / 2 / ω, by rw [mul_div_cancel₀ _ hw.ne', sin_pi_div_two, mul_one]⟩, efektivna p hw⟩
  rw [abs_mul, abs_of_nonneg p]; exact mul_le_of_le_one_right p (abs_sin_le_one _)

example := amplituda (N := 2) (b := 1) (A := 1) (ω := 3) (by norm_num) (by norm_num) (by norm_num)

/-- Premisli: velikost napetosti je največja natanko tedaj, ko je pretok nič; pri kotu 90° je pretok nič.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#najvecja
besedilo: »Ko je pretok nič (ravnina tuljave je vzporedna s poljem, $\alpha = 90^\circ$). Napetost ni odvisna od pretoka, ampak od hitrosti njegove spremembe, ta pa je največja tam, kjer kosinus prečka ničlo.« -/
theorem najvecja {a ω t : ℝ} (ha : 0 < a) (hw : 0 < ω) : (|a * ω * sin (ω * t)| = a * ω ↔ a * cos (ω * t) = 0) ∧ a * cos (π / 2) = 0 ∧
    |deriv (fun t => a * cos (ω * t)) t| = |a * ω * sin (ω * t)| := by
  have p : 0 < a * ω := by positivity
  refine ⟨?_, by simp, by rw [(cos_odvod a ω t).deriv, abs_neg]⟩
  rw [abs_mul, abs_of_pos p, mul_eq_left₀ p.ne', mul_eq_zero, or_iff_right ha.ne']
  have k := sin_sq_add_cos_sq (ω * t)
  constructor <;> intro h
  · rw [← sq_abs, h] at k; exact pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
  · rw [h] at k; exact (sq_eq_sq₀ (abs_nonneg _) zero_le_one).1 (by rw [sq_abs]; linarith)

example := najvecja (t := 1) two_pos three_pos

/-! ## Tuljava ob vodniku -/

/-- Polje pada z razdaljo, ni homogeno; pas pri r z višino b prispeva B(r)·b.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#pasovi
besedilo: »Polje ni homogeno, zato pretok seštejemo po pasovih širine $\mathrm{d}r$:« -/
theorem pasovi {i r₁ r₂ : ℝ} (b : ℝ) (hi : 0 < i) (h1 : 0 < r₁) (h2 : r₁ < r₂) : polje i r₂ < polje i r₁ ∧ zanka i b r₁ r₂ = ∫ r in r₁..r₂, b * polje i r := by
  have m := mu0_pos
  have p := pi_pos
  exact ⟨by unfold polje; gcongr, by simp [zanka]⟩

example := pasovi 1 one_pos one_pos one_lt_two

/-- Pretok skozi zanko ob vodniku.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#ob-vodniku
besedilo: »$$\Phi = \frac{\mu_0 i b}{2\pi} \ln\frac{r_2}{r_1}$$« -/
theorem ob_vodniku {r₁ r₂ : ℝ} (i b : ℝ) (h1 : 0 < r₁) (h2 : 0 < r₂) : zanka i b r₁ r₂ = mu0 * i * b / (2 * π) * log (r₂ / r₁) := zanka_eq i h1 h2

example := ob_vodniku 1 1 one_pos two_pos

/-- Spremenljiv tok: napetost v zanki je sorazmerna z di/dt.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#presluh
besedilo: »Ko se tok $i$ spreminja, se v zanki inducira napetost, sorazmerna z $\mathrm{d}i/\mathrm{d}t$.« -/
theorem presluh {N : ℕ} {i : ℝ → ℝ} {i' u t b r₁ r₂ : ℝ} (h1 : 0 < r₁) (h2 : 0 < r₂) (hi : HasDerivAt i i' t) (hu : Navitje N (fun t => zanka (i t) b r₁ r₂) u t) :
    u = -(N * (mu0 * b / (2 * π) * log (r₂ / r₁))) * i' := by
  have e : (fun t => zanka (i t) b r₁ r₂) = fun t => mu0 * b / (2 * π) * log (r₂ / r₁) * i t := by funext t; rw [zanka_eq _ h1 h2]; ring
  rw [e] at hu
  rw [navitje_u hu (hi.const_mul _)]; ring

/-- pomozno -/
theorem presluh_je (N : ℕ) (c t b : ℝ) {r₁ r₂ : ℝ} (h1 : 0 < r₁) (h2 : 0 < r₂) :
    Navitje N (fun t => zanka (c * t) b r₁ r₂) (-(N * (mu0 * b / (2 * π) * log (r₂ / r₁) * c))) t := by
  refine navitje_je ?_
  rw [show (fun t => zanka (c * t) b r₁ r₂) = fun t => mu0 * b / (2 * π) * log (r₂ / r₁) * (c * t) by funext t; rw [zanka_eq _ h1 h2]; ring]
  exact (raste c t).const_mul _

example := presluh one_pos two_pos (raste 3 1) (presluh_je 2 3 1 1 one_pos two_pos)

/-! ## Primer 1 -/

/-- Primer 1, obrazca: pri polju, ki v času d enakomerno naraste z B₁ na B₂ pod stalnim kotom, je velikost napetosti ΔΨ/Δt.
Projekcija B·n = B cos α je predpostavka (za polje in normalo s kotom α jo izpelje `homogeno_polje`).
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#obrazci-1
besedilo: »$\Psi = N B A \cos\alpha$, $\lvert u_i \rvert = \dfrac{\Delta \Psi}{\Delta t}$ (pri enakomerni spremembi)« -/
theorem obrazci_1 {N : ℕ} {S : Set (ℝ × ℝ)} {A α B₁ B₂ d u t : ℝ} {n : Fin 3 → ℝ} {B : ℝ → Fin 3 → ℝ} (hA : MeasureTheory.volume.real S = A)
    (_hn : norma n = 1) (hB : ∀ s, B s ⬝ᵥ n = (B₁ + (B₂ - B₁) / d * s) * cos α) (hd : 0 < d) (hu : Navitje N (fun s => pretok S (fun _ => B s) n) u t) :
    (∀ s, ∑ _k : Fin N, pretok S (fun _ => B s) n = N * (B₁ + (B₂ - B₁) / d * s) * A * cos α) ∧
      |u| = |∑ _k : Fin N, pretok S (fun _ => B d) n - ∑ _k : Fin N, pretok S (fun _ => B 0) n| / d := by
  have e : ∀ s, ∑ _k : Fin N, pretok S (fun _ => B s) n = N * (B₁ + (B₂ - B₁) / d * s) * A * cos α := fun s => by
    rw [homogeno S hA, hB]; simp; ring
  refine ⟨e, ?_⟩
  have f : (fun s => pretok S (fun _ => B s) n) = fun s => A * cos α * B₁ + A * cos α * ((B₂ - B₁) / d) * s := by funext s; rw [homogeno S hA, hB]; ring
  rw [f] at hu
  rw [e, e, navitje_u hu ((raste _ t).const_add _), ← abs_of_pos hd, ← abs_div, ← abs_neg, abs_of_pos hd]
  congr 1; field_simp; ring

example := obrazci_1 (N := 3) (S := Set.Icc 0 0.04 ×ˢ Set.Icc 0 0.04) (α := 0) (B₁ := 1) (B₂ := 2) (d := 1) (t := 0) (n := ![0, 0, 1])
  (B := fun s => ![0, 0, 1 + (2 - 1) / 1 * s]) uvod_1.1 kot_pravi.1 (fun s => by simp [dotProduct, Fin.sum_univ_three]) one_pos
  (navitje_je (d := 0.04 * 0.04 * 1) (by
    have : (fun s : ℝ => pretok (Set.Icc 0 0.04 ×ˢ Set.Icc 0 0.04) (fun _ => ![0, 0, 1 + (2 - 1) / 1 * s]) ![0, 0, 1]) = fun s => 0.04 * 0.04 * (1 + 1 * s) := by
      funext s; rw [homogeno _ uvod_1.1]; simp [dotProduct, Fin.sum_univ_three]; norm_num
    rw [this]; exact ((raste 1 0).const_add 1).const_mul _))

/-- Merilna tuljavica: 200 ovojev, 1,5 cm², kot 60°, gostota z 0,10 na 0,50 v 40 ms; pretok skozi en ovoj je BA cos α. -/
def Tuljavica (Φ : ℝ → ℝ) : Prop := ∀ t, Φ t = (0.10 + (0.50 - 0.10) / 0.040 * t) * (1.5 * 10 ^ (-4 : ℤ)) * cos (π / 3)
/-- pomozno -/
theorem tuljavica_F {Φ : ℝ → ℝ} (h : Tuljavica Φ) : Φ = fun t => 0.0000075 + 0.00075 * t := by
  funext t; rw [h, cos_pi_div_three]; norm_num; ring
/-- pomozno -/
theorem tuljavica_je : Tuljavica (fun t => (0.10 + (0.50 - 0.10) / 0.040 * t) * (1.5 * 10 ^ (-4 : ℤ)) * cos (π / 3)) := fun _ => rfl

/-- Primer 1, korak 1.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer1-1
besedilo: »Sklopljeni pretok na začetku: $\Psi_1 = 200 \cdot 0{,}10 \cdot 1{,}5 \cdot 10^{-4} \cdot 0{,}5 = 0{,}0015\,\mathrm{Wb}$.« -/
theorem primer1_1 {Φ : ℝ → ℝ} (h : Tuljavica Φ) : ∑ _k : Fin 200, Φ 0 = 200 * 0.10 * 1.5 * 10 ^ (-4 : ℤ) * 0.5 ∧ ∑ _k : Fin 200, Φ 0 = 0.0015 := by
  simp only [tuljavica_F h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; norm_num

example := primer1_1 tuljavica_je

/-- Primer 1, korak 2: ob času 40 ms.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer1-2
besedilo: »Na koncu: $\Psi_2 = 200 \cdot 0{,}50 \cdot 1{,}5 \cdot 10^{-4} \cdot 0{,}5 = 0{,}0075\,\mathrm{Wb}$.« -/
theorem primer1_2 {Φ : ℝ → ℝ} (h : Tuljavica Φ) : ∑ _k : Fin 200, Φ 0.040 = 200 * 0.50 * 1.5 * 10 ^ (-4 : ℤ) * 0.5 ∧ ∑ _k : Fin 200, Φ 0.040 = 0.0075 := by
  simp only [tuljavica_F h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; norm_num

example := primer1_2 tuljavica_je

/-- Primer 1, korak 3.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer1-3
besedilo: »Sprememba je $\Delta\Psi = 0{,}0060\,\mathrm{Wb}$« -/
theorem primer1_3 {Φ : ℝ → ℝ} (h : Tuljavica Φ) : ∑ _k : Fin 200, Φ 0.040 - ∑ _k : Fin 200, Φ 0 = 0.0060 := by
  rw [(primer1_1 h).2, (primer1_2 h).2]; norm_num

example := primer1_3 tuljavica_je

/-- pomozno -/
theorem tuljavica_d {Φ : ℝ → ℝ} (h : Tuljavica Φ) (t : ℝ) : HasDerivAt Φ 0.00075 t := by rw [tuljavica_F h]; exact (raste _ t).const_add _

/-- Primer 1, korak 4: ob vsakem času ista velikost.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer1-4
besedilo: »Sprememba je enakomerna, zato je napetost ves čas enaka: $0{,}0060 / 0{,}040 = 0{,}15$, torej $\lvert u_i \rvert = 0{,}15\,\mathrm{V}$.« -/
theorem primer1_4 {Φ : ℝ → ℝ} (h : Tuljavica Φ) {u t : ℝ} (hu : Navitje 200 Φ u t) : |u| = 0.0060 / 0.040 ∧ |u| = 0.15 := by
  have : u = -0.15 := by rw [navitje_u hu (tuljavica_d h t)]; norm_num
  rw [this]; norm_num

example := primer1_4 tuljavica_je (navitje_je (tuljavica_d tuljavica_je 0))

/-- Primer 1, odgovor: v pravokotni legi (α = 0) je dvakrat večja.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer1-5
besedilo: »Odgovor: inducira se napetost $0{,}15\,\mathrm{V}$. Pri pravokotni legi bi bila dvakrat večja, ker je $\cos 60^\circ = 0{,}5$.« -/
theorem primer1_5 {Φ F : ℝ → ℝ} (h : Tuljavica Φ) {u w t : ℝ} (hu : Navitje 200 Φ u t) (hF : ∀ t, F t = (0.10 + (0.50 - 0.10) / 0.040 * t) * (1.5 * 10 ^ (-4 : ℤ)) * cos 0)
    (hw : Navitje 200 F w t) : |u| = 0.15 ∧ |w| = 2 * |u| ∧ cos (π / 3) = 0.5 := by
  have e : F = fun t => 0.000015 + 0.0015 * t := by funext t; rw [hF, cos_zero]; norm_num; ring
  have k : w = -0.3 := by rw [e] at hw; rw [navitje_u hw ((raste _ t).const_add _)]; norm_num
  rw [(primer1_4 h hu).2, k, cos_pi_div_three]; norm_num

example := primer1_5 (t := 0) tuljavica_je (navitje_je (tuljavica_d tuljavica_je 0)) (fun _ => rfl) (navitje_je (d := 0.0015) (by
  rw [show (fun t : ℝ => (0.10 + (0.50 - 0.10) / 0.040 * t) * (1.5 * 10 ^ (-4 : ℤ)) * cos 0) = fun t => 0.000015 + 0.0015 * t by funext t; rw [cos_zero]; norm_num; ring]
  exact (raste _ 0).const_add _))

/-! ## Primer 2: pretok iz zapisa meritve -/

/-- pomozno -/
theorem trapez (n : ℕ) (u : ℕ → ℝ) (h : ℝ) : ∑ k ∈ Finset.range (n + 1), h * ((u k + u (k + 1)) / 2) =
    h * (u 0 / 2 + ∑ k ∈ Finset.range n, u (k + 1) + u (n + 1) / 2) := by
  induction n with
  | zero => simp; exact Or.inl (by ring)
  | succ n ih => rw [Finset.sum_range_succ, ih, Finset.sum_range_succ (fun k => u (k + 1)) n]; ring

/-- Primer 2, obrazca: zmanjšanje sklopljenega pretoka Ψ₁ − Ψ₂ od začetka do T (kjer je polje nič) je integral napetosti u = −dΨ/dt, zato je B₁ = (Ψ₁ − Ψ₂)/(NA); med vzorcema linearna napetost
ima za integral trapez; vsota trapezov je zapisani izraz.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#obrazci-2
besedilo: »$\Psi_1 - \Psi_2 = \int u_i\,\mathrm{d}t \approx h\left(\tfrac{u_0}{2} + u_1 + \dots + u_{n-1} + \tfrac{u_n}{2}\right)$ (trapezno pravilo), $B_1 = \dfrac{\Psi_1 - \Psi_2}{N A}$« -/
theorem obrazci_2 {N : ℕ} {Φ u : ℝ → ℝ} {T A B₁ : ℝ} (hN : 0 < N) (hA : 0 < A) (hu : ∀ t, Navitje N Φ (u t) t) (hc : Continuous u) (h0 : Φ 0 = B₁ * A) (hT : Φ T = 0) :
    N * Φ 0 - N * Φ T = ∫ t in (0 : ℝ)..T, u t ∧ B₁ = (∫ t in (0 : ℝ)..T, u t) / (N * A) ∧
    (∀ a b h : ℝ, 0 < h → ∫ s in (0 : ℝ)..h, (a + (b - a) / h * s) = h * ((a + b) / 2)) ∧
    ∀ (n : ℕ) (w : ℕ → ℝ) (h : ℝ), ∑ k ∈ Finset.range (n + 1), h * ((w k + w (k + 1)) / 2) = h * (w 0 / 2 + ∑ k ∈ Finset.range n, w (k + 1) + w (n + 1) / 2) := by
  have n0 : (0 : ℝ) < N := by exact_mod_cast hN
  have d : ∀ t, HasDerivAt (fun t => -(N * Φ t)) (u t) t := fun t => by
    obtain ⟨e, he, hs⟩ := hu t
    have k := navitje_u (hu t) (he ⟨0, hN⟩)
    exact ((he ⟨0, hN⟩).const_mul (N : ℝ)).fun_neg.congr_deriv k.symm
  have i : N * Φ 0 - N * Φ T = ∫ t in (0 : ℝ)..T, u t := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => d t) (hc.intervalIntegrable _ _)]; ring
  refine ⟨i, by rw [← i, hT, h0]; field_simp; ring, fun a b h hh => ?_, fun n w h => trapez n w h⟩
  rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, integral_id, intervalIntegral.integral_const, smul_eq_mul]
  field_simp; ring

/-- pomozno -/
theorem odvod_je : HasDerivAt (fun t : ℝ => 6 - 3 * t) (-3) 0 ∧ ∀ t : ℝ, HasDerivAt (fun t : ℝ => 6 - 3 * t) (-3) t :=
  ⟨(raste 3 0).const_sub 6, fun t => (raste 3 t).const_sub 6⟩

example := obrazci_2 (N := 2) (Φ := fun t => 6 - 3 * t) (u := fun _ => -((2 : ℕ) * -3)) (T := 2) (A := 1) (B₁ := 6) (by norm_num) one_pos (fun t => navitje_je (odvod_je.2 t))
  (by fun_prop) (by norm_num) (by norm_num)

/-- Izmerjeni vzorci napetosti ob 0, 2, 4, 6, 8, 10 ms. -/
def vzorci : List ℝ := [0, 0.6, 1.0, 0.8, 0.4, 0]
/-- Trapezna vsota vzorcev s korakom 2 ms. -/
noncomputable def fluks : ℝ := ∑ k ∈ Finset.range 5, 0.002 * ((vzorci.getD k 0 + vzorci.getD (k + 1) 0) / 2)
/-- pomozno -/
theorem fluks_eq : fluks = 0.0056 := by norm_num [fluks, vzorci, Finset.sum_range_succ]

/-- Primer 2, korak 2: krajna vzorca sta 0.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer2-2
besedilo: »Krajna vzorca sta nič, zato ostane vsota notranjih: $0{,}6 + 1{,}0 + 0{,}8 + 0{,}4 = 2{,}8\,\mathrm{V}$.« -/
theorem primer2_2 : vzorci.getD 0 0 = 0 ∧ vzorci.getD 5 0 = 0 ∧ vzorci.getD 0 0 / 2 + ∑ k ∈ Finset.range 4, vzorci.getD (k + 1) 0 + vzorci.getD 5 0 / 2 = 0.6 + 1.0 + 0.8 + 0.4 ∧
    (0.6 + 1.0 + 0.8 + 0.4 : ℝ) = 2.8 := by norm_num [vzorci, Finset.sum_range_succ]

/-- Primer 2, korak 3: trapezna vsota.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer2-3
besedilo: »Integral: $\Psi_1 - \Psi_2 \approx 0{,}002 \cdot 2{,}8 = 0{,}0056\,\mathrm{Wb}$.« -/
theorem primer2_3 : fluks = 0.002 * 2.8 ∧ fluks = 0.0056 := by rw [fluks_eq]; norm_num

/-- Primer 2, korak 4: gostota pred premikom iz NAB₁ − NA·0 = Ψ₁ − Ψ₂.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer2-4
besedilo: »Gostota: $B_1 = \dfrac{0{,}0056}{200 \cdot 1{,}0 \cdot 10^{-4}} = 0{,}28\,\mathrm{T}$.« -/
theorem primer2_4 {B₁ : ℝ} (h : 200 * (B₁ * (1.0 * 10 ^ (-4 : ℤ))) - 200 * (0 * (1.0 * 10 ^ (-4 : ℤ))) = fluks) :
    B₁ = 0.0056 / (200 * (1.0 * 10 ^ (-4 : ℤ))) ∧ B₁ = 0.28 := by
  rw [fluks_eq] at h; norm_num at h ⊢; linarith

example := primer2_4 (B₁ := 0.28) (by rw [fluks_eq]; norm_num)

/-! ## Primer 3: zanka ob kablu -/

/-- Primer 3, obrazci.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#obrazci-3
besedilo: »$\Psi = N\dfrac{\mu_0 i b}{2\pi} \ln\dfrac{r_2}{r_1}$, $\lvert u_i \rvert = \left|\dfrac{\mathrm{d}\Psi}{\mathrm{d}t}\right|$, $i_z = \dfrac{u_i}{R}$« -/
theorem obrazci_3 {N : ℕ} {i : ℝ → ℝ} {u t b r₁ r₂ R iz : ℝ} (h1 : 0 < r₁) (h2 : 0 < r₂) (hR : 0 < R) (hu : Navitje N (fun t => zanka (i t) b r₁ r₂) u t)
    (ohm : u = R * iz) : ∑ _k : Fin N, zanka (i t) b r₁ r₂ = N * (mu0 * i t * b / (2 * π)) * log (r₂ / r₁) ∧
      |u| = |deriv (fun t => ∑ _k : Fin N, zanka (i t) b r₁ r₂) t| ∧ iz = u / R :=
  ⟨by rw [zanka_eq _ h1 h2]; simp; ring, by rw [faraday hu, abs_neg], by rw [ohm]; field_simp⟩

example := obrazci_3 (iz := -((2 : ℕ) * (mu0 * 1 / (2 * π) * log (2 / 1) * 3)) / 5) one_pos two_pos (by norm_num : (0 : ℝ) < 5) (presluh_je 2 3 1 1 one_pos two_pos)
  (by field_simp)

/-- pomozno -/
theorem kabel (I : ℝ) : zanka I 0.20 0.02 0.10 = 4 * 10 ^ (-8 : ℤ) * I * log 5 := by
  rw [zanka_eq _ (by norm_num) (by norm_num), show mu0 * I * 0.20 / (2 * π) = mu0 / (2 * π) * I * 0.20 by ring, kon]; norm_num; ring

/-- Primer 3, korak 1.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer3-1
besedilo: »Razmerje razdalj: $r_2 / r_1 = 5$, $\ln 5 \approx 1{,}609$.« -/
theorem primer3_1 : (0.10 / 0.02 : ℝ) = 5 ∧ |log 5 - 1.609| ≤ 0.0005 := by
  obtain ⟨a, b⟩ := ln5
  exact ⟨by norm_num, by rw [abs_le]; constructor <;> linarith⟩

/-- Primer 3, korak 2: pretok skozi en ovoj pri 100 A.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer3-2
besedilo: »Pretok skozi en ovoj pri končnem toku: $\Phi = 2 \cdot 10^{-7} \cdot 100 \cdot 0{,}20 \cdot 1{,}609 \approx 6{,}44 \cdot 10^{-6}\,\mathrm{Wb}$ (ker je $\mu_0 / (2\pi) = 2 \cdot 10^{-7}\,\mathrm{V\,s/(A\,m)}$).« -/
theorem primer3_2 : mu0 / (2 * π) = 2 * 10 ^ (-7 : ℤ) ∧ zanka 100 0.20 0.02 0.10 = 2 * 10 ^ (-7 : ℤ) * 100 * 0.20 * log 5 ∧
    |2 * 10 ^ (-7 : ℤ) * 100 * 0.20 * 1.609 - 6.44 * 10 ^ (-6 : ℤ)| ≤ (0.005 * 10 ^ (-6 : ℤ) : ℝ) ∧ |zanka 100 0.20 0.02 0.10 - 6.44 * 10 ^ (-6 : ℤ)| ≤ 0.005 * 10 ^ (-6 : ℤ) := by
  obtain ⟨a, b⟩ := ln5
  refine ⟨kon, by rw [kabel]; norm_num, by norm_num [abs_le], ?_⟩
  rw [kabel, abs_le]; norm_num at a b ⊢; constructor <;> linarith

/-- Primer 3, korak 3: sklopljeni pretok 10 ovojev.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer3-3
besedilo: »Sklopljeni pretok: $\Psi = 10 \cdot 6{,}44 \cdot 10^{-6} = 6{,}44 \cdot 10^{-5}\,\mathrm{Wb}$.« -/
theorem primer3_3 : (10 * (6.44 * 10 ^ (-6 : ℤ)) : ℝ) = 6.44 * 10 ^ (-5 : ℤ) ∧ |∑ _k : Fin 10, zanka 100 0.20 0.02 0.10 - 6.44 * 10 ^ (-5 : ℤ)| ≤ 0.005 * 10 ^ (-5 : ℤ) := by
  obtain ⟨a, b⟩ := ln5
  refine ⟨by norm_num, ?_⟩
  simp only [kabel, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [abs_le]; norm_num at a b ⊢; constructor <;> linarith

/-- pomozno -/
theorem kabel_u {u t : ℝ} (hu : Navitje 10 (fun t => zanka (100 / 0.005 * t) 0.20 0.02 0.10) u t) : |u| = 0.008 * log 5 := by
  rw [show (fun t => zanka (100 / 0.005 * t) 0.20 0.02 0.10) = fun t => 0.0008 * log 5 * t by funext t; rw [kabel]; norm_num; ring] at hu
  have p : 0 < log 5 := by linarith [ln5.1]
  rw [navitje_u hu (raste _ t), abs_neg, abs_of_pos (by positivity)]; norm_num; ring
/-- pomozno -/
theorem kabel_je : Navitje 10 (fun t => zanka (100 / 0.005 * t) 0.20 0.02 0.10) (-((10 : ℕ) * (mu0 * 0.20 / (2 * π) * log (0.10 / 0.02) * (100 / 0.005)))) 0 :=
  presluh_je 10 _ _ _ (by norm_num) (by norm_num)

/-- Primer 3, korak 4: tok 100·t/0,005 narašča enakomerno, velikost napetosti je ves čas ista.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer3-4
besedilo: »Tok narašča enakomerno, zato je napetost stalna: $\lvert u_i \rvert = 6{,}44 \cdot 10^{-5} / 0{,}005 \approx 0{,}0129\,\mathrm{V} = 12{,}9\,\mathrm{mV}$.« -/
theorem primer3_4 {u t : ℝ} (hu : Navitje 10 (fun t => zanka (100 / 0.005 * t) 0.20 0.02 0.10) u t) : |6.44 * 10 ^ (-5 : ℤ) / 0.005 - 0.0129| ≤ (0.00005 : ℝ) ∧
    |u| = 0.008 * log 5 ∧ abs (|u| - 0.0129) ≤ 0.00005 ∧ (0.0129 : ℝ) = 12.9 * 10 ^ (-3 : ℤ) := by
  obtain ⟨a, b⟩ := ln5
  refine ⟨by norm_num [abs_le], kabel_u hu, ?_, by norm_num⟩
  rw [kabel_u hu, abs_le]; constructor <;> linarith

example := primer3_4 kabel_je

/-- Primer 3, korak 5: Ohmov zakon z upornostjo 0,5.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer3-5
besedilo: »Tok v zanki: $i_z = 0{,}0129 / 0{,}5 \approx 0{,}0258\,\mathrm{A} = 25{,}8\,\mathrm{mA}$.« -/
theorem primer3_5 {u t iz : ℝ} (hu : Navitje 10 (fun t => zanka (100 / 0.005 * t) 0.20 0.02 0.10) u t) (ohm : |u| = 0.5 * iz) :
    |0.0129 / 0.5 - 0.0258| ≤ (0.00005 : ℝ) ∧ |iz - 0.0258| ≤ 0.00005 ∧ (0.0258 : ℝ) = 25.8 * 10 ^ (-3 : ℤ) := by
  obtain ⟨a, b⟩ := ln5
  rw [kabel_u hu] at ohm
  refine ⟨by norm_num [abs_le], ?_, by norm_num⟩
  rw [abs_le]; constructor <;> linarith

example := primer3_5 (iz := 0.016 * log 5) kabel_je (by rw [kabel_u kabel_je]; ring)

/-! ## Primer 4: generator -/

/-- Primer 4, obrazci: perioda pri n vrtljajih na sekundo je 1/n = 2π/ω.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#obrazci-4
besedilo: »$\omega = 2\pi n$, $\hat u = N B A \omega$, $U = \dfrac{\hat u}{\sqrt 2}$« -/
theorem obrazci_4 {N : ℕ} {b A n ω : ℝ} (hb : 0 ≤ b) (hA : 0 ≤ A) (hn : 0 < n) (hw : ω * (1 / n) = 2 * π) : ω = 2 * π * n ∧
    IsGreatest (Set.range fun t => N * b * A * ω * sin (ω * t)) (N * b * A * ω) ∧
    √(1 / (2 * π / ω) * ∫ t in (0 : ℝ)..(2 * π / ω), (N * b * A * ω * sin (ω * t)) ^ 2) = N * b * A * ω / √2 := by
  have e : ω = 2 * π * n := by rw [← hw]; field_simp
  have p : 0 < ω := by rw [e]; have := pi_pos; positivity
  obtain ⟨x, y, z⟩ := amplituda (N := N) hb hA p
  exact ⟨e, ⟨y, by rintro _ ⟨t, rfl⟩; exact (le_abs_self _).trans (x t)⟩, z⟩

example := obrazci_4 (N := 2) (b := 1) (A := 1) (n := 1) (ω := 2 * π) (by norm_num) (by norm_num) one_pos (by ring)

/-- Primer 4, korak 1: 1500 vrtljajev v 60 s.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer4-1
besedilo: »Vrtljaje pretvorimo v sekunde: $n = 1500 / 60 = 25\,\mathrm{s^{-1}}$.« -/
theorem primer4_1 {n : ℝ} (h : n * 60 = 1500) : n = 1500 / 60 ∧ n = 25 := by constructor <;> linarith

example := primer4_1 (n := 25) (by norm_num)

/-- Primer 4, korak 2.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer4-2
besedilo: »Kotna hitrost: $\omega = 2\pi \cdot 25 \approx 157{,}1\,\mathrm{s^{-1}}$.« -/
theorem primer4_2 {n ω : ℝ} (h : n * 60 = 1500) (hw : ω * (1 / n) = 2 * π) : ω = 2 * π * 25 ∧ |ω - 157.1| ≤ 0.05 := by
  have e : ω = 2 * π * 25 := by rw [(primer4_1 h).2] at hw; linarith
  refine ⟨e, ?_⟩
  rw [e, abs_le]; constructor <;> linarith [pi_gt_d4, pi_lt_d4]

example := primer4_2 (n := 25) (ω := 50 * π) (by norm_num) (by ring)

/-- Primer 4, odgovor.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#primer4-3
besedilo: »$\hat u = 100 \cdot 0{,}25 \cdot 0{,}020 \cdot 157{,}1 \approx 78{,}5\,\mathrm{V}$, $U = 78{,}5 / \sqrt 2 \approx 55{,}5\,\mathrm{V}$.« -/
theorem primer4_3 {n ω û U : ℝ} (h : n * 60 = 1500) (hw : ω * (1 / n) = 2 * π) (hu : û = 100 * 0.25 * 0.020 * ω)
    (hU : U = √(1 / (2 * π / ω) * ∫ t in (0 : ℝ)..(2 * π / ω), (û * sin (ω * t)) ^ 2)) : |100 * 0.25 * 0.020 * 157.1 - 78.5| ≤ (0.05 : ℝ) ∧ |û - 78.5| ≤ 0.05 ∧
      U = û / √2 ∧ |U - 55.5| ≤ 0.05 := by
  have e := (primer4_2 h hw).1
  have p := pi_pos
  have f : û = 25 * π := by rw [hu, e]; norm_num; ring
  have g : U = û / √2 := by rw [hU, efektivna (by rw [f]; positivity) (by rw [e]; positivity)]
  have s1 : (1.41421 : ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have s2 : √2 < (1.41422 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have s : (0 : ℝ) < √2 := by positivity
  refine ⟨by norm_num [abs_le], by rw [f, abs_le]; constructor <;> linarith [pi_gt_d4, pi_lt_d4], g, ?_⟩
  rw [g, f, abs_le, le_sub_iff_add_le, sub_le_iff_le_add, le_div_iff₀ s, div_le_iff₀ s]; constructor <;> linarith [pi_gt_d4, pi_lt_d4]

example := primer4_3 (n := 25) (ω := 50 * π) (by norm_num) (by ring) rfl rfl

/-! ## Pogoste napake in povzetek -/

/-- Napaka 1: tuljava miruje v stalnem polju poljubne gostote, napetosti ni.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#stalno-polje
besedilo: »Tuljava, ki miruje v stalnem polju $1\,\mathrm{T}$, nima inducirane napetosti.« -/
theorem stalno_polje {N : ℕ} (S : Set (ℝ × ℝ)) (B n : Fin 3 → ℝ) {u t : ℝ} (h : Navitje N (fun _ => pretok S (fun _ => B) n) u t) : u = 0 := by
  rw [navitje_u h (hasDerivAt_const t _)]; simp

example := stalno_polje (N := 2) (Set.Icc 0 1) (![0, 0, 1]) (![0, 0, 1]) (t := 0) (navitje_je (hasDerivAt_const 0 _))

/-- Napaka 3: brez faktorja N je napetost N-krat premajhna.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#brez-n
besedilo: »Pretok skozi en ovoj je $BA\cos\alpha$, sklopljeni pretok $N$-krat večji. Če pozabiš $N$, je rezultat napačen za faktor $N$.« -/
theorem brez_n {N : ℕ} {S : Set (ℝ × ℝ)} {A α : ℝ} {B n : Fin 3 → ℝ} {Φ : ℝ → ℝ} {u w t : ℝ} (hA : MeasureTheory.volume.real S = A) (hn : norma n = 1) (h : Kot B n α)
    (hu : Navitje N Φ u t) (hw : Ovoj Φ w t) : pretok S (fun _ => B) n = norma B * A * cos α ∧ ∑ _k : Fin N, pretok S (fun _ => B) n = N * (norma B * A * cos α) ∧
      u = N * w := by
  have e := homogeno_polje S hA hn h
  exact ⟨e, by rw [e]; simp, by rw [navitje_u hu hw]; ring⟩

example := brez_n (N := 2) uvod_1.1 kot_pravi.1 kot_pravi.2 (navitje_je (raste 3 1)) (w := -3) (by rw [Ovoj, neg_neg]; exact raste 3 1)

/-- Povzetek 1.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#povzetek-1
besedilo: »Magnetni pretok je $\Phi = \int \vec B \cdot \mathrm{d}\vec A$ (v homogenem polju $BA\cos\alpha$), enota $\mathrm{Wb} = \mathrm{V\,s}$; sklopljeni pretok tuljave je $\Psi = N\Phi$.« -/
theorem povzetek_1 {S : Set (ℝ × ℝ)} {A α : ℝ} {B n : Fin 3 → ℝ} (hA : MeasureTheory.volume.real S = A) (hn : norma n = 1) (h : Kot B n α) :
    ∫ _x in S, B ⬝ᵥ n = norma B * A * cos α ∧ ∀ N : ℕ, ∑ _k : Fin N, pretok S (fun _ => B) n = N * pretok S (fun _ => B) n :=
  ⟨homogeno_polje S hA hn h, fun N => by simp⟩

example := povzetek_1 uvod_1.1 kot_pravi.1 kot_pravi.2

/-- Povzetek 2: velja za poljubne pretoke ovojev.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#povzetek-2
besedilo: »Faradayev zakon: $u_i = -\mathrm{d}\Psi/\mathrm{d}t$« -/
theorem povzetek_2 {N : ℕ} {Φ : Fin N → ℝ → ℝ} {Ψ : ℝ → ℝ} {u t : ℝ} (hP : ∀ t, Ψ t = ∑ k, Φ k t) (h : Tuljava Φ u t) : u = -deriv Ψ t := by
  rw [faraday h, funext hP]

example := povzetek_2 (N := 2) (Φ := fun _ t => 3 * t) (t := 1) (fun _ => rfl) (navitje_je (raste 3 1))

/-- Povzetek 4: iz Lorentzove sile in iz spremembe ploščine dobimo isto.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#povzetek-4
besedilo: »Gibalna napetost palice: $u_i = Blv$; izpeljemo jo iz Lorentzove sile ali iz spremembe ploščine.« -/
theorem povzetek_4 {q b l v u t : ℝ} {x Φ : ℝ → ℝ} (hq : q ≠ 0) (hx : HasDerivAt x v t) (hF : ∀ t, Φ t = b * (l * x t)) (hu : Ovoj Φ u t) :
    silaN q ![v, 0, 0] ![0, 0, b] ⬝ᵥ ![0, -l, 0] / q = b * l * v ∧ -u = b * l * v := ⟨(gibalna hq v b l).2, by rw [(tirnici_F hx hF hu).2, neg_neg]⟩

example := povzetek_4 (q := 1) (b := 4) (l := 5) one_ne_zero (raste 3 1) (fun _ => rfl) tirnici_je

/-- Povzetek 5.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#povzetek-5
besedilo: »Vrteča se tuljava: $u_i = NBA\omega\sin\omega t$, amplituda $NBA\omega$.« -/
theorem povzetek_5 {N : ℕ} {S : Set (ℝ × ℝ)} {A b ω : ℝ} {u : ℝ → ℝ} (hA : MeasureTheory.volume.real S = A) (hb : 0 ≤ b) (hA0 : 0 ≤ A) (hw : 0 < ω)
    (hu : ∀ t, Navitje N (fun s => pretok S (fun _ => ![b, 0, 0]) ![cos (ω * s), sin (ω * s), 0]) (u t) t) :
    (∀ t, u t = N * b * A * ω * sin (ω * t)) ∧ (∀ t, |u t| ≤ N * b * A * ω) ∧ ∃ t, u t = N * b * A * ω := by
  have e : ∀ t, u t = N * b * A * ω * sin (ω * t) := fun t => vrtenje hA (hu t)
  obtain ⟨x, y, -⟩ := amplituda (N := N) hb hA0 hw
  exact ⟨e, fun t => by rw [e]; exact x t, by obtain ⟨t, h⟩ := y; exact ⟨t, by rw [e, h]⟩⟩

example := povzetek_5 (b := 3) (ω := 5) uvod_1.1 (by norm_num) (by norm_num) (by norm_num) (fun t => vrtenje_je 2 3 5 t)

/-! ## Naloga 1 -/

/-- Naloga 1, korak 1: polji ob stranicah pri x = 5 cm.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal1-1
besedilo: »Polje ob bližnji stranici: $B_1 = 2 \cdot 10^{-7} \cdot 200 / 0{,}05 = 8{,}0 \cdot 10^{-4}\,\mathrm{T}$; ob daljni ($0{,}15\,\mathrm{m}$): $B_2 = 2 \cdot 10^{-7} \cdot 200 / 0{,}15 \approx 2{,}67 \cdot 10^{-4}\,\mathrm{T}$.« -/
theorem nal1_1 : polje 200 0.05 = 2 * 10 ^ (-7 : ℤ) * 200 / 0.05 ∧ polje 200 0.05 = 8.0 * 10 ^ (-4 : ℤ) ∧ polje 200 0.15 = 2 * 10 ^ (-7 : ℤ) * 200 / 0.15 ∧
    |polje 200 0.15 - 2.67 * 10 ^ (-4 : ℤ)| ≤ 0.005 * 10 ^ (-4 : ℤ) := by rw [polje_eq, polje_eq]; norm_num [abs_le]

/-- Naloga 1, korak 2: gibalni napetosti stranic (Lorentzova sila na enoto naboja vzdolž stranice, 50 ovojev).
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal1-2
besedilo: »Gibalna napetost bližnje stranice: $N B_1 b v = 50 \cdot 8{,}0 \cdot 10^{-4} \cdot 0{,}30 \cdot 5 = 0{,}060\,\mathrm{V}$; daljne: $50 \cdot 2{,}67 \cdot 10^{-4} \cdot 0{,}30 \cdot 5 \approx 0{,}020\,\mathrm{V}$.« -/
theorem nal1_2 {q : ℝ} (hq : q ≠ 0) : 50 * (silaN q ![5, 0, 0] ![0, 0, polje 200 0.05] ⬝ᵥ ![0, -0.30, 0] / q) = 50 * polje 200 0.05 * 0.30 * 5 ∧
    50 * polje 200 0.05 * 0.30 * 5 = 0.060 ∧ 50 * (silaN q ![5, 0, 0] ![0, 0, polje 200 0.15] ⬝ᵥ ![0, -0.30, 0] / q) = 50 * polje 200 0.15 * 0.30 * 5 ∧
    50 * polje 200 0.15 * 0.30 * 5 = 0.020 ∧ |50 * (2.67 * 10 ^ (-4 : ℤ)) * 0.30 * 5 - 0.020| ≤ (0.0005 : ℝ) := by
  rw [(gibalna hq _ _ _).2, (gibalna hq _ _ _).2, polje_eq, polje_eq]; norm_num [abs_le]

example := nal1_2 one_ne_zero

/-- pomozno -/
theorem nal_d {x : ℝ → ℝ} {v t a b I : ℝ} (hx : HasDerivAt x v t) (h0 : 0 < x t) (ha : 0 < a) :
    HasDerivAt (fun t => zanka I b (x t) (x t + a)) (mu0 * I * b / (2 * π) * (1 / (x t + a) - 1 / x t) * v) t := by
  have p : ∀ᶠ s in nhds t, 0 < x s := hx.continuousAt.eventually (lt_mem_nhds h0)
  have e : (fun s => zanka I b (x s) (x s + a)) =ᶠ[nhds t] fun s => mu0 * I * b / (2 * π) * (log (x s + a) - log (x s)) := by
    filter_upwards [p] with s hs
    rw [zanka_eq _ hs (by positivity), Real.log_div (by positivity) hs.ne']
  refine HasDerivAt.congr_of_eventuallyEq ?_ e
  exact (((hx.add_const a).log (by positivity)).sub (hx.log h0.ne')).const_mul _ |>.congr_deriv (by ring)
/-- Tuljava s 50 ovoji, ki se s hitrostjo 5 odmika od vodnika s tokom 200; bližnja stranica je ob času t na x(t). -/
def Odmik (x : ℝ → ℝ) (u t : ℝ) : Prop := (∀ s, HasDerivAt x 5 s) ∧ Navitje 50 (fun s => zanka 200 0.30 (x s) (x s + 0.10)) u t
/-- pomozno -/
theorem odmik_u {x : ℝ → ℝ} {u t : ℝ} (h : Odmik x u t) (h0 : 0 < x t) : u = 0.003 * (1 / x t - 1 / (x t + 0.10)) := by
  rw [navitje_u h.2 (nal_d (h.1 t) h0 (by norm_num)), show mu0 * 200 * 0.30 / (2 * π) = mu0 / (2 * π) * 60 by ring, kon]; norm_num; ring
/-- pomozno -/
theorem odmik_je {c : ℝ} (hc : 0 < c) : Odmik (fun t => c + 5 * t) (-((50 : ℕ) * (mu0 * 200 * 0.30 / (2 * π) * (1 / (c + 5 * 0 + 0.10) - 1 / (c + 5 * 0)) * 5))) 0 :=
  ⟨fun s => (raste 5 s).const_add c, navitje_je (nal_d (x := fun t => c + 5 * t) ((raste 5 0).const_add c) (by simpa using hc) (by norm_num))⟩

/-- Naloga 1, korak 3: razlika gibalnih napetosti; vzdolž stranic, pravokotnih na vodnik (smer x), sila ne opravi dela; ujema se z indukcijskim zakonom.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal1-3
besedilo: »Napetosti stranic v zanki delujeta druga proti drugi (obe stranici se gibljeta v isto smer), zato je $u_i = 0{,}060 - 0{,}020 = 0{,}040\,\mathrm{V}$« -/
theorem nal1_3 {x : ℝ → ℝ} {u t : ℝ} (h : Odmik x u t) (h0 : x t = 0.05) : u = 50 * polje 200 0.05 * 0.30 * 5 - 50 * polje 200 0.15 * 0.30 * 5 ∧
    (0.060 - 0.020 : ℝ) = 0.040 ∧ u = 0.040 ∧ ∀ q b s, silaN q ![5, 0, 0] ![0, 0, b] ⬝ᵥ ![s, 0, 0] = 0 := by
  have e : u = 0.040 := by rw [odmik_u h (by rw [h0]; norm_num), h0]; norm_num
  rw [(nal1_2 one_ne_zero).2.1, (nal1_2 one_ne_zero).2.2.2.1, e]
  exact ⟨by norm_num, by norm_num, rfl, fun q b s => by simp [silaN, cross_apply, dotProduct, Fin.sum_univ_three]⟩

example := nal1_3 (odmik_je (c := 0.05) (by norm_num)) (by norm_num)

/-- Naloga 1, korak 4: pretok kot funkcija lege in njegov odvod po času.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal1-4
besedilo: »Drugi način: $\Psi(x) = N \dfrac{\mu_0 I b}{2\pi} \ln\dfrac{x + a}{x}$. Odvod po času je $\dfrac{\mathrm{d}\Psi}{\mathrm{d}t} = N\dfrac{\mu_0 I b}{2\pi}\left(\dfrac{1}{x + a} - \dfrac{1}{x}\right) v$.« -/
theorem nal1_4 {N : ℕ} {x : ℝ → ℝ} {v t a b I : ℝ} (hx : HasDerivAt x v t) (h0 : 0 < x t) (ha : 0 < a) :
    ∑ _k : Fin N, zanka I b (x t) (x t + a) = N * (mu0 * I * b / (2 * π)) * log ((x t + a) / x t) ∧
    deriv (fun t => ∑ _k : Fin N, zanka I b (x t) (x t + a)) t = N * (mu0 * I * b / (2 * π)) * (1 / (x t + a) - 1 / x t) * v := by
  refine ⟨by rw [zanka_eq _ h0 (by positivity)]; simp; ring, ?_⟩
  rw [(HasDerivAt.fun_sum fun (_ : Fin N) _ => nal_d hx h0 ha).deriv]; simp; ring

example := nal1_4 (N := 2) (b := 1) (I := 1) (raste 2 1) (by norm_num) one_pos

/-- Naloga 1, korak 5: odvod sklopljenega pretoka pri x = 0,05 je −u.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal1-5
besedilo: »Številke: $50 \cdot 2 \cdot 10^{-7} \cdot 200 \cdot 0{,}30 \cdot (6{,}667 - 20) \cdot 5 \approx -0{,}040\,\mathrm{V}$, torej $\lvert u_i \rvert = 0{,}040\,\mathrm{V}$, enako kot zgoraj.« -/
theorem nal1_5 {x : ℝ → ℝ} {u t : ℝ} (h : Odmik x u t) (h0 : x t = 0.05) : |(1 / 0.15 - 6.667 : ℝ)| ≤ 0.0005 ∧
    |50 * (2 * 10 ^ (-7 : ℤ)) * 200 * 0.30 * (6.667 - 20) * 5 - -0.040| ≤ (0.0005 : ℝ) ∧ 50 * (2 * 10 ^ (-7 : ℤ)) * 200 * 0.30 * (1 / (0.05 + 0.1) - 1 / 0.05) * 5 = (-0.040 : ℝ) ∧
    -u = -0.040 ∧ |u| = 0.040 := by rw [(nal1_3 h h0).2.2.1]; norm_num [abs_le]

example := nal1_5 (odmik_je (c := 0.05) (by norm_num)) (by norm_num)

/-- Naloga 1, korak 6: tok pri upornosti 2 (brez smeri).
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal1-6
besedilo: »Tok: $i_z = 0{,}040 / 2 = 0{,}020\,\mathrm{A}$« -/
theorem nal1_6 {x : ℝ → ℝ} {u t i : ℝ} (h : Odmik x u t) (h0 : x t = 0.05) (ohm : u = 2 * i) : i = 0.040 / 2 ∧ i = 0.020 := by
  rw [(nal1_3 h h0).2.2.1] at ohm; norm_num at ohm ⊢; linarith

/-- pomozno -/
theorem odmik_05 : ∃ u, Odmik (fun t => 0.05 + 5 * t) u 0 ∧ u = 2 * 0.020 :=
  ⟨_, odmik_je (by norm_num), by rw [(nal1_3 (odmik_je (c := 0.05) (by norm_num)) (by norm_num)).2.2.1]; norm_num⟩

example := nal1_6 (i := 0.020) (odmik_je (c := 0.05) (by norm_num)) (by norm_num) (by rw [(nal1_3 (odmik_je (c := 0.05) (by norm_num)) (by norm_num)).2.2.1]; norm_num)

/-- Naloga 1, korak 7: sili NibB₁ in NibB₂ na nasprotni stranici sta nasprotni.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal1-7
besedilo: »Rezultanta sil: $F = N i_z b (B_1 - B_2) = 50 \cdot 0{,}020 \cdot 0{,}30 \cdot 5{,}33 \cdot 10^{-4} \approx 1{,}6 \cdot 10^{-4}\,\mathrm{N}$« -/
theorem nal1_7 {i F : ℝ} (hi : i = 0.020) (hF : F = 50 * i * 0.30 * polje 200 0.05 - 50 * i * 0.30 * polje 200 0.15) :
    F = 50 * i * 0.30 * (polje 200 0.05 - polje 200 0.15) ∧ |polje 200 0.05 - polje 200 0.15 - 5.33 * 10 ^ (-4 : ℤ)| ≤ 0.005 * 10 ^ (-4 : ℤ) ∧
    |50 * 0.020 * 0.30 * (5.33 * 10 ^ (-4 : ℤ)) - 1.6 * 10 ^ (-4 : ℤ)| ≤ (0.05 * 10 ^ (-4 : ℤ) : ℝ) ∧ F = 1.6 * 10 ^ (-4 : ℤ) := by
  rw [hF, hi, polje_eq, polje_eq]; norm_num [abs_le]

example := nal1_7 rfl rfl

/-- Naloga 1, korak 8: mehanska in toplotna moč.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal1-8
besedilo: »Moči: $F v = 1{,}6 \cdot 10^{-4} \cdot 5 = 8{,}0 \cdot 10^{-4}\,\mathrm{W}$ in $u_i i_z = 0{,}040 \cdot 0{,}020 = 8{,}0 \cdot 10^{-4}\,\mathrm{W}$. Vloženo delo se v celoti spremeni v toploto.« -/
theorem nal1_8 {x : ℝ → ℝ} {u t i F : ℝ} (h : Odmik x u t) (h0 : x t = 0.05) (ohm : u = 2 * i) (hF : F = 50 * i * 0.30 * polje 200 0.05 - 50 * i * 0.30 * polje 200 0.15) :
    F * 5 = 1.6 * 10 ^ (-4 : ℤ) * 5 ∧ F * 5 = 8.0 * 10 ^ (-4 : ℤ) ∧ u * i = 0.040 * 0.020 ∧ u * i = 8.0 * 10 ^ (-4 : ℤ) ∧ F * 5 = u * i := by
  have a := (nal1_6 h h0 ohm).2
  rw [(nal1_7 a hF).2.2.2, (nal1_3 h h0).2.2.1, a]; norm_num

example := nal1_8 (i := 0.020) (odmik_je (c := 0.05) (by norm_num)) (by norm_num) (by rw [(nal1_3 (odmik_je (c := 0.05) (by norm_num)) (by norm_num)).2.2.1]; norm_num) rfl

/-- Naloga 1, korak 9: x = 15 cm.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal1-9
besedilo: »(c) Pri $x = 0{,}15\,\mathrm{m}$: $\dfrac{1}{0{,}15} - \dfrac{1}{0{,}25} \approx 2{,}667\,\mathrm{m^{-1}}$ namesto $13{,}33\,\mathrm{m^{-1}}$, zato je napetost $5$-krat manjša, $0{,}0080\,\mathrm{V}$.« -/
theorem nal1_9 {x : ℝ → ℝ} {u t : ℝ} (h : Odmik x u t) (h0 : x t = 0.15) : |1 / 0.15 - 1 / 0.25 - 2.667| ≤ (0.0005 : ℝ) ∧
    |1 / 0.05 - 1 / 0.15 - 13.33| ≤ (0.005 : ℝ) ∧ (1 / 0.05 - 1 / 0.15 : ℝ) = 5 * (1 / 0.15 - 1 / 0.25) ∧ u = 0.040 / 5 ∧ u = 0.0080 := by
  rw [odmik_u h (by rw [h0]; norm_num), h0]; norm_num [abs_le]

example := nal1_9 (odmik_je (c := 0.15) (by norm_num)) (by norm_num)

/-- Naloga 1, odgovor.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal1-10
besedilo: »Odgovor: (a) $40\,\mathrm{mV}$; (b) $20\,\mathrm{mA}$, sila $0{,}16\,\mathrm{mN}$, obe moči $0{,}80\,\mathrm{mW}$; (c) $8{,}0\,\mathrm{mV}$.« -/
theorem nal1_10 {x : ℝ → ℝ} {u w t s i F : ℝ} (h : Odmik x u t) (h0 : x t = 0.05) (ohm : u = 2 * i) (hF : F = 50 * i * 0.30 * polje 200 0.05 - 50 * i * 0.30 * polje 200 0.15)
    (h' : Odmik x w s) (h1 : x s = 0.15) : u = 40 * 10 ^ (-3 : ℤ) ∧ i = 20 * 10 ^ (-3 : ℤ) ∧ F = 0.16 * 10 ^ (-3 : ℤ) ∧ F * 5 = 0.80 * 10 ^ (-3 : ℤ) ∧
      u * i = 0.80 * 10 ^ (-3 : ℤ) ∧ w = 8.0 * 10 ^ (-3 : ℤ) := by
  have a := (nal1_6 h h0 ohm).2
  rw [(nal1_7 a hF).2.2.2, (nal1_3 h h0).2.2.1, a, (nal1_9 h' h1).2.2.2.2]; norm_num

/-- pomozno -/
theorem odmik_je' (c s : ℝ) (hc : 0 < c + 5 * s) : Odmik (fun t => c + 5 * t) (-((50 : ℕ) * (mu0 * 200 * 0.30 / (2 * π) * (1 / (c + 5 * s + 0.10) - 1 / (c + 5 * s)) * 5))) s :=
  ⟨fun s => (raste 5 s).const_add c, navitje_je (nal_d (x := fun t => c + 5 * t) ((raste 5 s).const_add c) hc (by norm_num))⟩

example := nal1_10 (i := 0.020) (odmik_je (c := 0.05) (by norm_num)) (by norm_num) (by rw [(nal1_3 (odmik_je (c := 0.05) (by norm_num)) (by norm_num)).2.2.1]; norm_num) rfl
  (odmik_je' 0.05 0.02 (by norm_num)) (by norm_num)

/-! ## Naloga 2, analogija in uporaba -/

/-- Naloga 2, korak 1: zakon za zanko z N ovoji (minus velja za smer obhoda, ki pripada normali v `pretok`).
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal2-1
besedilo: »v sklenjeni zanki se inducira $u_i = -\mathrm{d}\Psi/\mathrm{d}t$« -/
theorem nal2_1 {N : ℕ} {S : Set (ℝ × ℝ)} {B : ℝ → ℝ × ℝ → Fin 3 → ℝ} {n : Fin 3 → ℝ} {u t : ℝ} (h : Navitje N (fun t => pretok S (B t) n) u t) :
    u = -deriv (fun t => ∑ _k : Fin N, pretok S (B t) n) t := faraday h

example := nal2_1 (N := 2) (S := Set.Icc 0 0.04 ×ˢ Set.Icc 0 0.04) (B := fun t _ => ![0, 0, 15 * t]) (n := ![0, 0, 1]) (t := 0)
  (navitje_je (d := 0.024) (by have := uvod_F uvod_je; rw [funext this]; exact raste _ _))

/-- Naloga 2, korak 2: sila je vzdolž palice (y), njeno delo na poti l na enoto naboja je Blv.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal2-2
besedilo: »Lorentzova sila na prosti naboj v palici je $q v B$ vzdolž palice. Njeno delo na poti $l$ je $q v B l$. Delo na enoto naboja je napetost $u_i = Blv$.« -/
theorem nal2_2 {q : ℝ} (hq : q ≠ 0) (v b l : ℝ) : silaN q ![v, 0, 0] ![0, 0, b] = ![0, -(q * v * b), 0] ∧
    silaN q ![v, 0, 0] ![0, 0, b] ⬝ᵥ ![0, -l, 0] = q * v * b * l ∧ silaN q ![v, 0, 0] ![0, 0, b] ⬝ᵥ ![0, -l, 0] / q = b * l * v :=
  ⟨by ext i; fin_cases i <;> simp [silaN, cross_apply]; ring, gibalna hq v b l⟩

example := nal2_2 two_ne_zero 3 4 5

/-- Naloga 2, korak 3.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal2-3
besedilo: »Ploščina zanke se v času $\mathrm{d}t$ spremeni za $\mathrm{d}A = l v\,\mathrm{d}t$, pretok za $\mathrm{d}\Phi = B l v\,\mathrm{d}t$. Iz zakona: $\lvert u_i \rvert = Blv$« -/
theorem nal2_3 {b l v u t : ℝ} {x Φ : ℝ → ℝ} (hx : HasDerivAt x v t) (hF : ∀ t, Φ t = b * (l * x t)) (hu : Ovoj Φ u t) (hb : 0 ≤ b) (hl : 0 ≤ l) (hv : 0 ≤ v) :
    deriv (fun t => l * x t) t = l * v ∧ deriv Φ t = b * l * v ∧ |u| = b * l * v := by
  obtain ⟨d, e⟩ := tirnici_F hx hF hu
  exact ⟨(hx.const_mul l).deriv, d.deriv, by rw [e, abs_neg, abs_of_nonneg (by positivity)]⟩

example := nal2_3 (b := 4) (l := 5) (raste 3 1) (fun _ => rfl) tirnici_je (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2, korak 4: moč vlečne sile je enaka električni moči ui in toplotni moči Ri².
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#nal2-4
besedilo: »tok $i = u_i/R$ v palici čuti silo $F = i l B$. Pri minusu sila zavira palico, zato moramo vleči z močjo $F v = i Blv = u_i i$, kar je toplotna moč upora« -/
theorem nal2_4 {B l v u R i F : ℝ} (hR : R ≠ 0) (hu : u = B * l * v) (hi : i = u / R) (hF : F = i * l * B) : F * v = i * (B * l * v) ∧ F * v = u * i ∧ F * v = R * i ^ 2 := by
  subst hF hi hu; refine ⟨by ring, by ring, by field_simp⟩

example := nal2_4 (B := 1) (l := 2) (v := 3) (R := 2) two_ne_zero rfl rfl rfl

/-- Analogija: zaviralna sila na palico je sorazmerna s hitrostjo; pri manjšem uporu je (za B, l ≠ 0 in v > 0) večja.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#viskozno
besedilo: »Pri palici na tirnicah je zaviralna sila $F = B^2 l^2 v / R$, torej sorazmerna s hitrostjo« -/
theorem viskozno {B l v u R i F : ℝ} (hu : u = B * l * v) (hi : i = u / R) (hF : F = i * l * B) : F = B ^ 2 * l ^ 2 * v / R ∧ (∀ k, B ^ 2 * l ^ 2 * (k * v) / R = k * F) ∧
    ∀ R₁ R₂, 0 < R₁ → R₁ < R₂ → B ≠ 0 → l ≠ 0 → 0 < v → B ^ 2 * l ^ 2 * v / R₂ < B ^ 2 * l ^ 2 * v / R₁ := by
  subst hF hi hu
  exact ⟨by ring, fun k => by ring, fun R₁ R₂ h1 h2 hB hl hv => div_lt_div_of_pos_left (by positivity) h1 h2⟩

example := (viskozno (B := 1) (l := 2) (v := 3) (R := 2) rfl rfl rfl).2.2 1 2 one_pos one_lt_two one_ne_zero two_ne_zero (by norm_num)

/-- Merilnik pretoka: tekočina med elektrodama je palica dolžine d.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#merilnik
besedilo: »Prevodna tekočina teče s hitrostjo $v$ skozi cev s premerom $d$ v polju $B$. Elektrodi na steni izmerita $u = B d v$« -/
theorem merilnik {q : ℝ} (hq : q ≠ 0) (v b d : ℝ) : silaN q ![v, 0, 0] ![0, 0, b] ⬝ᵥ ![0, -d, 0] / q = b * d * v := (gibalna hq v b d).2

example := merilnik one_ne_zero 2 3 4

/-! ## Preveri se -/

/-- Vprašanje 2: gostota pade z 0,5 na 0 v 0,1 s, ploščina 10⁻³. -/
def Pada (Φ : ℝ → ℝ) : Prop := ∀ t, Φ t = (0.5 - 0.5 / 0.1 * t) * 10 ^ (-3 : ℤ)
/-- pomozno -/
theorem pada_d {Φ : ℝ → ℝ} (h : Pada Φ) (t : ℝ) : HasDerivAt Φ (-0.005) t := by
  rw [show Φ = fun t => 0.0005 - 0.005 * t by funext t; rw [h]; norm_num; ring]; exact (raste _ t).const_sub _

/-- Vprašanje 2, odgovor.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#kviz-pada
besedilo: »$\lvert u_i \rvert = 100 \cdot 10^{-3} \cdot 0{,}5 / 0{,}1 = 0{,}5\,\mathrm{V}$.« -/
theorem kviz_pada {Φ : ℝ → ℝ} (h : Pada Φ) {u t : ℝ} (hu : Navitje 100 Φ u t) : |u| = 100 * 10 ^ (-3 : ℤ) * 0.5 / 0.1 ∧ |u| = 0.5 := by
  rw [navitje_u hu (pada_d h t)]; norm_num

example := kviz_pada (fun _ => rfl) (navitje_je (pada_d (fun _ => rfl) 0))

/-- Vprašanje 2, napačna pot: 5 mV je napetost enega ovoja.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#kviz-en-ovoj
besedilo: »To je napetost enega ovoja. Pozabljeno je število ovojev.« -/
theorem kviz_en_ovoj {Φ : ℝ → ℝ} (h : Pada Φ) {u w t : ℝ} (hw : Ovoj Φ w t) (hu : Navitje 100 Φ u t) : w = 5 * 10 ^ (-3 : ℤ) ∧ u = 100 * w := by
  have e : w = 0.005 := by have := hw.unique (pada_d h t); linarith
  rw [navitje_u hu (pada_d h t), e]; norm_num

example := kviz_en_ovoj (fun _ => rfl) (w := 0.005) (pada_d (fun _ => rfl) 0) (navitje_je (pada_d (fun _ => rfl) 0))

/-- Vprašanje 2, napačna pot: s ploščino 10⁻¹ bi dobil 50.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#kviz-ploscina
besedilo: »Ploščina je pretvorjena kot dolžina, s faktorjem $10^{-2}$: $10\,\mathrm{cm^2} = 10^{-3}\,\mathrm{m^2}$, ne $10^{-1}\,\mathrm{m^2}$.« -/
theorem kviz_ploscina : 10 * ((10 : ℝ) ^ (-2 : ℤ)) ^ 2 = 10 ^ (-3 : ℤ) ∧ 10 * ((10 : ℝ) ^ (-2 : ℤ)) ^ 2 ≠ 10 ^ (-1 : ℤ) ∧ (10 * 10 ^ (-2 : ℤ) : ℝ) = 10 ^ (-1 : ℤ) ∧
    (100 * 10 ^ (-1 : ℤ) * 0.5 / 0.1 : ℝ) = 50 := by norm_num

/-- Vprašanje 4: krožna ploskev s polmerom 0,02, polje naraste od 0 na 0,2 v 10 ms.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#kviz-krog
besedilo: »$A = \pi \cdot 0{,}02^2 \approx 1{,}257 \cdot 10^{-3}\,\mathrm{m^2}$, $u_i = 100 \cdot 1{,}257 \cdot 10^{-3} \cdot 0{,}2 / 0{,}01 \approx 2{,}51\,\mathrm{V}$.« -/
theorem kviz_krog {A u t : ℝ} (hA : A = π * 0.02 ^ 2) (hu : Navitje 100 (fun t => 0.2 / 0.01 * t * A) u t) : |A - 1.257 * 10 ^ (-3 : ℤ)| ≤ 0.0005 * 10 ^ (-3 : ℤ) ∧
    |100 * (1.257 * 10 ^ (-3 : ℤ)) * 0.2 / 0.01 - 2.51| ≤ (0.005 : ℝ) ∧ |u| = 100 * A * 0.2 / 0.01 ∧ abs (|u| - 2.51) ≤ 0.005 := by
  have p := pi_pos
  have e : |u| = 0.8 * π := by
    rw [show (fun t : ℝ => 0.2 / 0.01 * t * A) = fun t => 20 * A * t by funext t; norm_num; ring] at hu
    rw [navitje_u hu (raste _ t), hA, abs_neg, abs_of_pos (by positivity)]; norm_num; ring
  refine ⟨?_, by norm_num [abs_le], by rw [e, hA]; norm_num; ring, ?_⟩
  · rw [hA, abs_le]; norm_num; constructor <;> linarith [pi_gt_d4, pi_lt_d4]
  · rw [e, abs_le]; constructor <;> linarith [pi_gt_d4, pi_lt_d4]

example := kviz_krog (t := 0) rfl (navitje_je (d := 0.2 / 0.01 * (π * 0.02 ^ 2)) (by
  simpa using ((raste (0.2 / 0.01) 0).mul_const (π * 0.02 ^ 2))))

/-- Vprašanje 4: ploščina πd² z d = 2r je štirikrat prevelika.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#kviz-premer
besedilo: »Ploščina kroga je $\pi r^2$ ali $\pi d^2/4$, ne $\pi d^2$; napaka da štirikrat preveliko napetost.« -/
theorem kviz_premer {r d : ℝ} (hr : 0 < r) (hd : d = 2 * r) : π * r ^ 2 = π * d ^ 2 / 4 ∧ π * r ^ 2 ≠ π * d ^ 2 ∧ ∀ N b T : ℝ, N * (π * d ^ 2) * b / T = 4 * (N * (π * r ^ 2) * b / T) := by
  have p : 0 < π * r ^ 2 := by positivity
  subst hd
  exact ⟨by ring, by intro h; nlinarith, fun N b T => by ring⟩

example := kviz_premer one_pos (d := 2) (by norm_num)

/-- Vprašanje 5: gibalna napetost med elektrodama.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#kviz-merilnik
besedilo: »$u = Bdv = 0{,}010 \cdot 0{,}10 \cdot 2 = 0{,}002\,\mathrm{V}$.« -/
theorem kviz_merilnik {q : ℝ} (hq : q ≠ 0) : silaN q ![2, 0, 0] ![0, 0, 0.010] ⬝ᵥ ![0, -0.10, 0] / q = 0.010 * 0.10 * 2 ∧ (0.010 * 0.10 * 2 : ℝ) = 0.002 :=
  ⟨(gibalna hq _ _ _).2, by norm_num⟩

example := kviz_merilnik one_ne_zero

/-- Vprašanje 5, napačna pot: premer v centimetrih.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#kviz-cm
besedilo: »Premer je vstavljen v centimetrih: $0{,}010 \cdot 10 \cdot 2 = 0{,}2$. Pred računom pretvori $d = 0{,}10\,\mathrm{m}$.« -/
theorem kviz_cm : (0.010 * 10 * 2 : ℝ) = 0.2 ∧ (10 * 10 ^ (-2 : ℤ) : ℝ) = 0.10 ∧ (0.010 * 10 * 2 : ℝ) ≠ 0.010 * 0.10 * 2 := by norm_num

/-- Vprašanje 5, napačna pot: brez premera.
trditev: UNI-ULFE-OE2/faradayev-zakon-indukcije#kviz-brez-d
besedilo: »To je $Bv = 0{,}010 \cdot 2 = 0{,}02\,\mathrm{V}$: pozabljen je premer. Dolžina »palice« med elektrodama je ves premer $d$.« -/
theorem kviz_brez_d {q : ℝ} (hq : q ≠ 0) : (0.010 * 2 : ℝ) = 0.02 ∧ silaN q ![2, 0, 0] ![0, 0, 0.010] ⬝ᵥ ![0, -0.10, 0] / q = 0.02 * 0.10 ∧
    silaN q ![2, 0, 0] ![0, 0, 0.010] ⬝ᵥ ![0, -0.10, 0] / q ≠ 0.02 := by rw [(gibalna hq _ _ _).2]; norm_num

example := kviz_brez_d one_ne_zero

end Evklid.Lekcije.UNI_ULFE_OE2.FaradayevZakonIndukcije
