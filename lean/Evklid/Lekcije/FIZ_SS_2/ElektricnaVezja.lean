/-
vir: content/lessons/FIZ-SS-2/elektricna-vezja.md
sha256: e32eef7ba77e4fade92af62d35e0a9bafe3b1e77c2fd15418a3ab24cd8a028c6
Model: tokovi, napetosti, upori, moči, naboji in časi so realna števila v enotah A, V, Ω, W, As, s (enote so izpuščene).
Naravni zakoni so predpostavke: 1. Kirchhoffov zakon je `Vozlisce [vtekajoči] [iztekajoči]` (enaki vsoti), 2. Kirchhoffov
zakon `Zanka [viri] [padci]`, Ohmov zakon U = I·R za vsak upornik. Vezave so strukture `Zaporedno`, `Vzporedno`, `Mesano`
in `DvaVira`, ki vsebujejo le te zakone za posamezna vozlišča, zanke in upornike; obrazci in rešitve primerov iz njih
sledijo. Nadomestni upor R je določen z U = I·R (I skupni tok). Stalni tok in moč sta odvoda naboja in dela po času.
»≈« je dokazan z mejo pol enote zadnjega zapisanega mesta. Kjer je zapisano 1/R ali U/R, je predpostavljeno, da so upori pozitivni.
Ni v Leanu: da Kirchhoffova in Ohmov zakon veljajo za resnična vezja (izkustvo; razlaga s kopičenjem naboja je dokazana kot
posledica stalnega naboja v vozlišču, z energijo kot posledica ohranitve energije); vrstica »en element odpove« (obnašanje naprav); premostitev žarnice (kratek stik), varovalke kot naprave,
stalnost upora grelne žice; besedila nalog (podatki so v predpostavkah izrekov); analogija s smučiščem; risbe in grafa
(dokazane so le navedene vrednosti in lega krivulj); tabela oznak na koncu; definicije (vozlišče, veja, zanka, vat).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_2.ElektricnaVezja

/-- Prvi Kirchhoffov zakon za vozlišče: vsota vtekajočih tokov je enaka vsoti iztekajočih. -/
def Vozlisce (vt iz : List ℝ) : Prop := vt.sum = iz.sum

/-- Drugi Kirchhoffov zakon za zanko: vsota napetosti virov je enaka vsoti padcev napetosti. -/
def Zanka (viri padci : List ℝ) : Prop := viri.sum = padci.sum

/-- Zaporedna vezava dveh upornikov na vir U: vmes ni razcepa (v vsakem stiku en tok priteče in en odteče), ena zanka. -/
structure Zaporedno (U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ) : Prop where
  stik₁ : Vozlisce [I] [I₁]
  stik₂ : Vozlisce [I₁] [I₂]
  zanka : Zanka [U] [U₁, U₂]
  ohm₁ : U₁ = I₁ * R₁
  ohm₂ : U₂ = I₂ * R₂

/-- Vzporedna vezava dveh upornikov na vir U: eno vozlišče z dvema vejama, zanka skozi vsako vejo. -/
structure Vzporedno (U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ) : Prop where
  vozlisce : Vozlisce [I] [I₁, I₂]
  zanka₁ : Zanka [U] [U₁]
  zanka₂ : Zanka [U] [U₂]
  ohm₁ : U₁ = I₁ * R₁
  ohm₂ : U₂ = I₂ * R₂

/-- Mešana vezava: R₁ zaporedno z vzporedno vezavo R₂ in R₃. -/
structure Mesano (U I U₁ U₂₃ I₂ I₃ R₁ R₂ R₃ : ℝ) : Prop where
  vozlisce : Vozlisce [I] [I₂, I₃]
  zanka : Zanka [U] [U₁, U₂₃]
  ohm₁ : U₁ = I * R₁
  ohm₂ : U₂₃ = I₂ * R₂
  ohm₃ : U₂₃ = I₃ * R₃

/-- Vezje s tremi vejami (Primer 5): leva veja vir V₁ in R₁, desna vir V₂ in R₂, srednja R₃; I₁, I₂ proti A, I₃ od A. -/
structure DvaVira (V₁ V₂ R₁ R₂ R₃ I₁ I₂ I₃ : ℝ) : Prop where
  vozlisce : Vozlisce [I₁, I₂] [I₃]
  leva : Zanka [V₁] [R₁ * I₁, R₃ * I₃]
  desna : Zanka [V₂] [R₂ * I₂, R₃ * I₃]

/-- Zaporedna vezava kot enačbe.
pomozno -/
theorem zap_iff {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} : Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂ ↔
    I = I₁ ∧ I₁ = I₂ ∧ U = U₁ + U₂ ∧ U₁ = I₁ * R₁ ∧ U₂ = I₂ * R₂ := by
  constructor
  · rintro ⟨a, b, c, d, e⟩
    simp only [Vozlisce, Zanka, List.sum_cons, List.sum_nil, add_zero] at a b c
    exact ⟨a, b, c, d, e⟩
  · rintro ⟨a, b, c, d, e⟩
    exact ⟨by simpa [Vozlisce] using a, by simpa [Vozlisce] using b, by simpa [Zanka] using c, d, e⟩

/-- Vzporedna vezava kot enačbe.
pomozno -/
theorem vzp_iff {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} : Vzporedno U I U₁ U₂ I₁ I₂ R₁ R₂ ↔
    I = I₁ + I₂ ∧ U = U₁ ∧ U = U₂ ∧ U₁ = I₁ * R₁ ∧ U₂ = I₂ * R₂ := by
  constructor
  · rintro ⟨a, b, c, d, e⟩
    simp only [Vozlisce, Zanka, List.sum_cons, List.sum_nil, add_zero] at a b c
    exact ⟨a, b, c, d, e⟩
  · rintro ⟨a, b, c, d, e⟩
    exact ⟨by simpa [Vozlisce] using a, by simpa [Zanka] using b, by simpa [Zanka] using c, d, e⟩

/-- Mešana vezava kot enačbe.
pomozno -/
theorem mes_iff {U I U₁ U₂₃ I₂ I₃ R₁ R₂ R₃ : ℝ} : Mesano U I U₁ U₂₃ I₂ I₃ R₁ R₂ R₃ ↔
    I = I₂ + I₃ ∧ U = U₁ + U₂₃ ∧ U₁ = I * R₁ ∧ U₂₃ = I₂ * R₂ ∧ U₂₃ = I₃ * R₃ := by
  constructor
  · rintro ⟨a, b, c, d, e⟩
    simp only [Vozlisce, Zanka, List.sum_cons, List.sum_nil, add_zero] at a b
    exact ⟨a, b, c, d, e⟩
  · rintro ⟨a, b, c, d, e⟩
    exact ⟨by simpa [Vozlisce] using a, by simpa [Zanka] using b, c, d, e⟩

/-- Vezje z dvema viroma kot enačbe.
pomozno -/
theorem dva_iff {V₁ V₂ R₁ R₂ R₃ I₁ I₂ I₃ : ℝ} : DvaVira V₁ V₂ R₁ R₂ R₃ I₁ I₂ I₃ ↔
    I₁ + I₂ = I₃ ∧ V₁ = R₁ * I₁ + R₃ * I₃ ∧ V₂ = R₂ * I₂ + R₃ * I₃ := by
  constructor
  · rintro ⟨a, b, c⟩
    simp only [Vozlisce, Zanka, List.sum_cons, List.sum_nil, add_zero] at a b c
    exact ⟨a, b, c⟩
  · rintro ⟨a, b, c⟩
    exact ⟨by simpa [Vozlisce] using a, by simpa [Zanka] using b, by simpa [Zanka] using c⟩

/-- Vezje z navigacijo in torbo (12 V; 24 Ω, 3 Ω).
pomozno -/
theorem vzp_avto : Vzporedno 12 4.5 12 12 0.5 4 24 3 := vzp_iff.mpr (by norm_num)

/-- Vezje 12 V z upornikoma 20 Ω in 40 Ω zaporedno.
pomozno -/
theorem zap_zgled : Zaporedno 12 0.2 4 8 0.2 0.2 20 40 := zap_iff.mpr (by norm_num)

/-- Količina s stalnim odvodom (tok, moč) raste linearno.
pomozno -/
theorem stalen_odvod {f : ℝ → ℝ} {c : ℝ} (h : ∀ t, HasDerivAt f c t) (h0 : f 0 = 0) (t : ℝ) : f t = c * t := by
  have hd : ∀ t, HasDerivAt (fun x => f x - c * x) 0 t := fun t => by
    have := (h t).sub ((hasDerivAt_id t).const_mul c)
    rw [mul_one, sub_self] at this
    exact this
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [h0, mul_zero, sub_zero] at this
  linarith

/-! ## Razlaga 1: navigacija in torba -/

/-- Razlaga 1: iz Ohmovega zakona 12 = I·24 je tok skozi navigacijo 0,5 A.
trditev: FIZ-SS-2/elektricna-vezja#tok-navigacije
besedilo: »$$I_N = \frac{12}{24} = 0{,}5\,\text{A}$$« -/
theorem tok_navigacije (I : ℝ) : (12 = I * 24 ↔ I = 12 / 24) ∧ (12 / 24 : ℝ) = 0.5 :=
  ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-- Razlaga 1: iz Ohmovega zakona 12 = I·3 je tok skozi torbo 4 A.
trditev: FIZ-SS-2/elektricna-vezja#tok-torbe
besedilo: »$$I_T = \frac{12}{3} = 4\,\text{A}$$« -/
theorem tok_torbe (I : ℝ) : (12 = I * 3 ↔ I = 12 / 3) ∧ (12 / 3 : ℝ) = 4 :=
  ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-- Razlaga 1: vzporedna vezava 24 Ω in 3 Ω na 12 V je natanko določena: tokova 0,5 A in 4 A, skupaj 4,5 A.
trditev: FIZ-SS-2/elektricna-vezja#skupni-tok-avto
besedilo: »zato po tej žici teče $0{,}5 + 4 = 4{,}5\,\text{A}$.« -/
theorem skupni_tok_avto (I U₁ U₂ I₁ I₂ : ℝ) : Vzporedno 12 I U₁ U₂ I₁ I₂ 24 3 ↔
    I = 4.5 ∧ U₁ = 12 ∧ U₂ = 12 ∧ I₁ = 0.5 ∧ I₂ = 4 := by
  rw [vzp_iff]
  constructor
  · rintro ⟨a, b, c, d, e⟩
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩; norm_num

/-- Razlaga 1: nadomestni upor iz 12 = 4,5·R.
trditev: FIZ-SS-2/elektricna-vezja#upor-avto
besedilo: »$$R = \frac{12}{4{,}5} \approx 2{,}67\,\Omega$$« -/
theorem upor_avto (R : ℝ) : (12 = 4.5 * R ↔ R = 12 / 4.5) ∧ |(12 / 4.5 : ℝ) - 2.67| < 0.005 := by
  refine ⟨⟨fun h => ?_, fun h => by rw [h]; norm_num⟩, by rw [abs_lt]; norm_num⟩
  rw [eq_div_iff (by norm_num)]; linarith

/-- Razlaga 1: nadomestni upor je manjši od 3 Ω, čeprav smo dodali napravo; splošno dodana veja (R₂ > 0) vedno
zmanjša upor pod R₁.
trditev: FIZ-SS-2/elektricna-vezja#manj-od-treh
besedilo: »To je *manj* od $3\,\Omega$, čeprav smo dodali napravo.« -/
theorem manj_od_treh : (12 / 4.5 : ℝ) < 3 ∧ ∀ R₁ R₂ : ℝ, 0 < R₁ → 0 < R₂ → R₁ * R₂ / (R₁ + R₂) < R₁ := by
  refine ⟨by norm_num, fun R₁ R₂ h₁ h₂ => ?_⟩
  rw [div_lt_iff₀ (by positivity)]
  nlinarith

example := manj_od_treh.2 3 24 (by norm_num) (by norm_num)

/-! ## Razlaga 2: prvi Kirchhoffov zakon -/

/-- Razlaga 2: naboj q v vozlišču se spreminja s hitrostjo (vsota vtekajočih − vsota iztekajočih); če se ne nabira in ne
izgine (q je stalen), sta vsoti enaki.
trditev: FIZ-SS-2/elektricna-vezja#prvi-kirchhoff
besedilo: »$$\sum I_{\text{vtekajoči}} = \sum I_{\text{iztekajoči}}$$« -/
theorem prvi_kirchhoff (q : ℝ → ℝ) (vt iz : List ℝ) (hq : ∀ t, HasDerivAt q (vt.sum - iz.sum) t)
    (hs : ∀ t, q t = q 0) : Vozlisce vt iz := by
  have h1 : HasDerivAt q 0 0 := by
    have : q = fun _ => q 0 := funext hs
    rw [this]; exact hasDerivAt_const _ _
  exact sub_eq_zero.mp ((hq 0).unique h1)

example := prvi_kirchhoff (fun _ => 1) [4.5] [0.5, 4]
  (fun t => (hasDerivAt_const t (1 : ℝ)).congr_deriv (by norm_num)) (fun _ => rfl)

/-- Razlaga 2: v A priteče 4,5 A, odteče 0,5 A + 4 A.
trditev: FIZ-SS-2/elektricna-vezja#vozlisce-avto
besedilo: »V A priteče $4{,}5\,\text{A}$, odteče $0{,}5\,\text{A} + 4\,\text{A}$.« -/
theorem vozlisce_avto : Vozlisce [4.5] [0.5, 4] := by norm_num [Vozlisce]

/-! ## Razlaga 3: vzporedna vezava -/

/-- Razlaga 3: iz 2. Kirchhoffovega zakona za zanko skozi vsako vejo.
trditev: FIZ-SS-2/elektricna-vezja#vzporedno-napetost
besedilo: »Napetost je na vseh vejah enaka: $U = U_1 = U_2$.« -/
theorem vzporedno_napetost {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} (h : Vzporedno U I U₁ U₂ I₁ I₂ R₁ R₂) : U = U₁ ∧ U₁ = U₂ := by
  obtain ⟨-, b, c, -, -⟩ := vzp_iff.mp h
  exact ⟨b, b ▸ c⟩

example := vzporedno_napetost (h := vzp_avto)

/-- Razlaga 3: iz 1. Kirchhoffovega zakona; tok vsake veje je U/R_k.
trditev: FIZ-SS-2/elektricna-vezja#vzporedno-tok
besedilo: »Tokovi se seštevajo: $I = I_1 + I_2$.« -/
theorem vzporedno_tok {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} (h : Vzporedno U I U₁ U₂ I₁ I₂ R₁ R₂) : I = I₁ + I₂ :=
  (vzp_iff.mp h).1

example := vzporedno_tok (h := vzp_avto)

/-- Razlaga 3: I_k = U/R_k, zato U/R = U/R₁ + U/R₂, kjer je R nadomestni upor (U = I·R).
trditev: FIZ-SS-2/elektricna-vezja#vzporedno-izpeljava
besedilo: »Ker je $I_k = \dfrac{U}{R_k}$, sledi $\dfrac{U}{R} = \dfrac{U}{R_1} + \dfrac{U}{R_2}$. Delimo z $U$:« -/
theorem vzporedno_izpeljava {U I U₁ U₂ I₁ I₂ R₁ R₂ R : ℝ} (h : Vzporedno U I U₁ U₂ I₁ I₂ R₁ R₂) (h₁ : 0 < R₁)
    (h₂ : 0 < R₂) (hR : 0 < R) (hU : U = I * R) :
    I₁ = U / R₁ ∧ I₂ = U / R₂ ∧ U / R = U / R₁ + U / R₂ := by
  obtain ⟨a, b, c, d, e⟩ := vzp_iff.mp h
  have e1 : I₁ = U / R₁ := by rw [eq_div_iff h₁.ne', b, d]
  have e2 : I₂ = U / R₂ := by rw [eq_div_iff h₂.ne', c, e]
  refine ⟨e1, e2, ?_⟩
  rw [← e1, ← e2, ← a, div_eq_iff hR.ne', hU]

example := vzporedno_izpeljava (R := 12 / 4.5) vzp_avto (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3: 1/R = 1/R₁ + 1/R₂ (ko teče tok, U ≠ 0).
trditev: FIZ-SS-2/elektricna-vezja#vzporedno-obratne
besedilo: »$$\frac{1}{R} = \frac{1}{R_1} + \frac{1}{R_2}$$« -/
theorem vzporedno_obratne {U I U₁ U₂ I₁ I₂ R₁ R₂ R : ℝ} (h : Vzporedno U I U₁ U₂ I₁ I₂ R₁ R₂) (h₁ : 0 < R₁)
    (h₂ : 0 < R₂) (hR : 0 < R) (hU : U = I * R) (h0 : U ≠ 0) : 1 / R = 1 / R₁ + 1 / R₂ := by
  have := (vzporedno_izpeljava h h₁ h₂ hR hU).2.2
  refine mul_left_cancel₀ h0 ?_
  rw [mul_add, mul_one_div, mul_one_div, mul_one_div, this]

example := vzporedno_obratne (R := 12 / 4.5) vzp_avto (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3: en upornik R₁R₂/(R₁+R₂) vleče iz vsakega vira U enak tok kot obe veji skupaj in je edini tak;
za avto 24·3/27 ≈ 2,67, isto kot 12/4,5.
trditev: FIZ-SS-2/elektricna-vezja#nadomestni-upor
besedilo: »Upor $R$ je **nadomestni upor**: en sam upornik, ki bi iz vira vlekel enak tok kot celotna vezava. Za dva upornika lahko pišemo tudi $R = \dfrac{R_1 R_2}{R_1 + R_2}$; za avto $\dfrac{24 \cdot 3}{27} \approx 2{,}67\,\Omega$, kot zgoraj.« -/
theorem nadomestni_upor (R₁ R₂ : ℝ) (h₁ : 0 < R₁) (h₂ : 0 < R₂) :
    (∀ R : ℝ, 0 < R → ((∀ U : ℝ, U / R = U / R₁ + U / R₂) ↔ R = R₁ * R₂ / (R₁ + R₂))) ∧
      |(24 * 3 / 27 : ℝ) - 2.67| < 0.005 ∧ (24 * 3 / (24 + 3) : ℝ) = 24 * 3 / 27 ∧ (24 * 3 / 27 : ℝ) = 12 / 4.5 := by
  refine ⟨fun R hR => ⟨fun h => ?_, ?_⟩, by rw [abs_lt]; norm_num, by norm_num, by norm_num⟩
  · have := h 1
    field_simp at this ⊢
    linarith
  · rintro rfl U
    field_simp
    ring

example := nadomestni_upor 24 3 (by norm_num) (by norm_num)
example := (nadomestni_upor 24 3 (by norm_num) (by norm_num)).1 (8 / 3) (by norm_num)

/-- Premisli po razlagi 3: veja z najmanjšim uporom vleče U/R_min, vsaka druga (n vej, vsaj ena dodatna) temu nekaj doda,
zato je skupni tok I večji in nadomestni upor U/I manjši od R_min.
trditev: FIZ-SS-2/elektricna-vezja#manjsi-od-najmanjsega
besedilo: »Vsaka druga veja temu toku nekaj *doda*, zato je skupni tok večji, nadomestni upor $\dfrac{U}{I}$ pa manjši od $R_{\min}$.« -/
theorem manjsi_od_najmanjsega {n : ℕ} (U Rmin : ℝ) (R : Fin (n + 1) → ℝ) (hU : 0 < U) (hm : 0 < Rmin)
    (hR : ∀ i, 0 < R i) : U / Rmin < U / Rmin + ∑ i, U / R i ∧ U / (U / Rmin + ∑ i, U / R i) < Rmin := by
  have hs : 0 < ∑ i, U / R i := Finset.sum_pos (fun i _ => div_pos hU (hR i)) Finset.univ_nonempty
  have h0 : 0 < U / Rmin := div_pos hU hm
  refine ⟨by linarith, ?_⟩
  rw [div_lt_iff₀ (by linarith)]
  have : Rmin * (U / Rmin) = U := by field_simp
  nlinarith [mul_pos hm hs]

example := manjsi_od_najmanjsega (n := 1) (U := 12) (Rmin := 3) (R := ![24, 12]) (hU := by norm_num) (hm := by norm_num)
  (hR := Fin.forall_fin_two.mpr (by norm_num))

/-! ## Razlaga 4: zaporedna vezava -/

/-- Razlaga 4: v stikih ni razcepa, zato je tok povsod enak.
trditev: FIZ-SS-2/elektricna-vezja#zaporedno-tok
besedilo: »Tok je povsod enak: $I = I_1 = I_2$.« -/
theorem zaporedno_tok {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} (h : Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂) : I = I₁ ∧ I₁ = I₂ :=
  ⟨(zap_iff.mp h).1, (zap_iff.mp h).2.1⟩

example := zaporedno_tok (h := zap_zgled)

/-- Razlaga 4: naboj e dobi na viru energijo e·U in jo odda na upornikih (e·U₁ + e·U₂), zato U = U₁ + U₂.
trditev: FIZ-SS-2/elektricna-vezja#zaporedno-napetost
besedilo: »Napetosti se seštevajo: $U = U_1 + U_2$.« -/
theorem zaporedno_napetost (e U U₁ U₂ : ℝ) (he : e ≠ 0) (hE : e * U = e * U₁ + e * U₂) : U = U₁ + U₂ :=
  mul_left_cancel₀ he (by rw [hE, mul_add])

example := zaporedno_napetost 2 12 4 8 (by norm_num) (by norm_num)

/-- Razlaga 4: n zaporednih upornikov z istim tokom I ≠ 0; nadomestni upor je vsota uporov.
trditev: FIZ-SS-2/elektricna-vezja#zaporedno-upor
besedilo: »Skupni upor: $R = R_1 + R_2 + \dots$« -/
theorem zaporedno_upor {n : ℕ} (I U R : ℝ) (Uk Rk : Fin n → ℝ) (hI : I ≠ 0) (hO : ∀ k, Uk k = I * Rk k)
    (hU : U = ∑ k, Uk k) (hR : U = I * R) : R = ∑ k, Rk k := by
  refine mul_left_cancel₀ hI ?_
  rw [← hR, hU, Finset.mul_sum]
  exact Finset.sum_congr rfl fun k _ => hO k

example := zaporedno_upor (n := 2) (I := 0.2) (U := 12) (R := 60) (Uk := ![4, 8]) (Rk := ![20, 40]) (hI := by norm_num)
  (hO := Fin.forall_fin_two.mpr (by norm_num)) (hU := by norm_num) (hR := by norm_num)

/-- Razlaga 4: 2. Kirchhoffov zakon iz ohranitve energije: naboj e ≠ 0 na viru dobi e·U, na porabnikih odda e·U_k.
trditev: FIZ-SS-2/elektricna-vezja#drugi-kirchhoff
besedilo: »$$U_{\text{vira}} = U_1 + U_2 + \dots$$« -/
theorem drugi_kirchhoff (e U : ℝ) (padci : List ℝ) (he : e ≠ 0) (hE : e * U = (padci.map (e * ·)).sum) :
    Zanka [U] padci := by
  rw [List.sum_map_mul_left, List.map_id'] at hE
  simpa [Zanka] using mul_left_cancel₀ he hE

example := drugi_kirchhoff 2 12 [4, 8] (by norm_num) (by norm_num)

/-- Razlaga 4: v zaporedni vezavi je I·R = I·R₁ + I·R₂, zato (I ≠ 0) R = R₁ + R₂.
trditev: FIZ-SS-2/elektricna-vezja#zaporedno-izpeljava
besedilo: »Ker je tok skozi oba upornika enak, je $IR = IR_1 + IR_2$, od tod $R = R_1 + R_2$.« -/
theorem zaporedno_izpeljava {U I U₁ U₂ I₁ I₂ R₁ R₂ R : ℝ} (h : Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂) (hI : I ≠ 0)
    (hR : U = I * R) : I * R = I * R₁ + I * R₂ ∧ R = R₁ + R₂ := by
  obtain ⟨rfl, rfl, c, rfl, rfl⟩ := zap_iff.mp h
  rw [hR] at c
  exact ⟨c, mul_left_cancel₀ hI (by rw [c]; ring)⟩

example := zaporedno_izpeljava (R := 60) zap_zgled (by norm_num) (by norm_num)

/-- Tabela, vrstica »tok«: zaporedno je tok povsod enak, vzporedno je I = I₁ + I₂.
trditev: FIZ-SS-2/elektricna-vezja#tabela-tok
besedilo: »| tok | povsod enak | $I = I_1 + I_2$ |« -/
theorem tabela_tok {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} :
    (Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂ → I = I₁ ∧ I = I₂) ∧ (Vzporedno U I U₁ U₂ I₁ I₂ R₁ R₂ → I = I₁ + I₂) :=
  ⟨fun h => ⟨(zaporedno_tok h).1, (zaporedno_tok h).1.trans (zaporedno_tok h).2⟩, vzporedno_tok⟩

example := tabela_tok.1 zap_zgled
example := tabela_tok.2 vzp_avto

/-- Tabela, vrstica »napetost«: zaporedno U = U₁ + U₂, vzporedno je napetost povsod enaka.
trditev: FIZ-SS-2/elektricna-vezja#tabela-napetost
besedilo: »| napetost | $U = U_1 + U_2$ | povsod enaka |« -/
theorem tabela_napetost {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} :
    (Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂ → U = U₁ + U₂) ∧ (Vzporedno U I U₁ U₂ I₁ I₂ R₁ R₂ → U = U₁ ∧ U = U₂) :=
  ⟨fun h => (zap_iff.mp h).2.2.1, fun h => ⟨(vzp_iff.mp h).2.1, (vzp_iff.mp h).2.2.1⟩⟩

example := tabela_napetost.1 zap_zgled
example := tabela_napetost.2 vzp_avto

/-- Tabela, vrstica »skupni upor«: zaporedni R₁ + R₂ je večji od vsakega, vzporedni R₁R₂/(R₁+R₂) manjši od vsakega.
trditev: FIZ-SS-2/elektricna-vezja#tabela-upor
besedilo: »| skupni upor | večji od vsakega | manjši od vsakega |« -/
theorem tabela_upor (R₁ R₂ : ℝ) (h₁ : 0 < R₁) (h₂ : 0 < R₂) :
    (R₁ < R₁ + R₂ ∧ R₂ < R₁ + R₂) ∧ (R₁ * R₂ / (R₁ + R₂) < R₁ ∧ R₁ * R₂ / (R₁ + R₂) < R₂) := by
  refine ⟨⟨by linarith, by linarith⟩, manj_od_treh.2 _ _ h₁ h₂, ?_⟩
  rw [mul_comm, add_comm]
  exact manj_od_treh.2 _ _ h₂ h₁

example := tabela_upor 10 10 (by norm_num) (by norm_num)

/-- Graf uporov: pri R₁ = R₂ = 10 Ω je zaporedno 20 Ω, vzporedno 5 Ω.
trditev: FIZ-SS-2/elektricna-vezja#graf-uporov
besedilo: »Pri $R_2 = 10\,\Omega$ je zaporedni upor $20\,\Omega$, vzporedni $5\,\Omega$.« -/
theorem graf_uporov (R : ℝ) (hR : 0 < R) :
    (10 + 10 : ℝ) = 20 ∧ ((∀ U : ℝ, U / R = U / 10 + U / 10) ↔ R = 5) := by
  refine ⟨by norm_num, ?_⟩
  rw [(nadomestni_upor 10 10 (by norm_num) (by norm_num)).1 R hR]
  norm_num

example := graf_uporov 5 (by norm_num)

/-! ## Razlaga 5: električna moč -/

/-- Razlaga 5: moč P je odvod dela po času, tok I odvod naboja; delo pri napetosti U je A = U·q, zato P = U·I.
trditev: FIZ-SS-2/elektricna-vezja#moc
besedilo: »Napetost je delo na enoto naboja, tok pa naboj na sekundo, zato je njun produkt delo na sekundo« -/
theorem moc (q A : ℝ → ℝ) (U I P t : ℝ) (hI : HasDerivAt q I t) (hA : ∀ s, A s = U * q s) (hP : HasDerivAt A P t) :
    P = U * I := by
  have : A = fun s => U * q s := funext hA
  rw [this] at hP
  exact hP.unique (hI.const_mul U)

example := moc (fun t => 4 * t) (fun t => 12 * (4 * t)) 12 4 48 1
  (by simpa using (hasDerivAt_id (1 : ℝ)).const_mul 4) (fun _ => rfl)
  ((((hasDerivAt_id (1 : ℝ)).const_mul 4).const_mul 12).congr_deriv (by norm_num))

/-- Razlaga 5: iz P = U·I in Ohmovega zakona U = I·R (R ≠ 0).
trditev: FIZ-SS-2/elektricna-vezja#moc-ohm
besedilo: »$$P = I^2 R \qquad P = \frac{U^2}{R}$$« -/
theorem moc_ohm (P U I R : ℝ) (hR : R ≠ 0) (hP : P = U * I) (hO : U = I * R) : P = I ^ 2 * R ∧ P = U ^ 2 / R := by
  subst hP hO
  exact ⟨by ring, by field_simp⟩

example := moc_ohm 48 12 4 3 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5: pri stalni moči P (odvod dela) je A(t) = P·t; torba (12 V, 3 Ω) ima moč 48 W.
trditev: FIZ-SS-2/elektricna-vezja#delo-in-torba
besedilo: »Opravljeno delo (porabljena energija) je $A = P \cdot t$. Hladilna torba iz avta ima moč $P = 12 \cdot 4 = 48\,\text{W}$.« -/
theorem delo_in_torba :
    (∀ (A : ℝ → ℝ) (P : ℝ), (∀ t, HasDerivAt A P t) → A 0 = 0 → ∀ t, A t = P * t) ∧
      (∀ I : ℝ, 12 = I * 3 → 12 * I = 12 * 4 ∧ (12 * 4 : ℝ) = 48) :=
  ⟨fun _ _ h h0 t => stalen_odvod h h0 t, fun I h => ⟨by linarith, by norm_num⟩⟩

example := delo_in_torba.1 (fun t => 48 * t) 48 (fun t => by simpa using (hasDerivAt_id t).const_mul (48 : ℝ)) (by norm_num) 2
example := delo_in_torba.2 4 (by norm_num)

/-- Razlaga 5: dva enaka grelnika R: zaporedno 2R, vzporedno R/2 (štirikrat manj), vzporedna moč štirikrat večja;
pri 6 Ω in 12 V 12 W in 48 W.
trditev: FIZ-SS-2/elektricna-vezja#dva-grelnika
besedilo: »Zaporedno je skupni upor $2R$, vzporedno $\dfrac{R}{2}$, štirikrat manj. Zato je vzporedna moč štirikrat večja. Na grafu je $R = 6\,\Omega$: pri $12\,\text{V}$ dasta grelnika zaporedno $12\,\text{W}$, vzporedno $48\,\text{W}$.« -/
theorem dva_grelnika (R U : ℝ) (hR : 0 < R) :
    R + R = 2 * R ∧ R * R / (R + R) = R / 2 ∧ 2 * R = 4 * (R / 2) ∧ U ^ 2 / (R / 2) = 4 * (U ^ 2 / (2 * R)) ∧
      (12 ^ 2 / (2 * 6) : ℝ) = 12 ∧ (12 ^ 2 / (6 / 2) : ℝ) = 48 := by
  refine ⟨by ring, by field_simp; ring, by ring, by field_simp; ring, by norm_num, by norm_num⟩

example := dva_grelnika 6 12 (by norm_num)

/-! ## Razlaga 6: vezja z več viri -/

/-- Razlaga 6: zanka okoli vsega (leva veja gor, desna dol) je razlika drugih dveh, zato nove enačbe ne da.
trditev: FIZ-SS-2/elektricna-vezja#tretja-zanka
besedilo: »tretja zanka okoli vsega ne da nove enačbe.« -/
theorem tretja_zanka {V₁ V₂ R₁ R₂ R₃ I₁ I₂ I₃ : ℝ} (h₁ : Zanka [V₁] [R₁ * I₁, R₃ * I₃])
    (h₂ : Zanka [V₂] [R₂ * I₂, R₃ * I₃]) : Zanka [V₁, -V₂] [R₁ * I₁, -(R₂ * I₂)] := by
  simp only [Zanka, List.sum_cons, List.sum_nil, add_zero] at *
  linarith

example := tretja_zanka (V₁ := 12) (V₂ := 10) (R₁ := 3) (R₂ := 2) (R₃ := 6) (I₁ := 1) (I₂ := 0.5) (I₃ := 1.5)
  (by norm_num [Zanka]) (by norm_num [Zanka])

/-! ## Primer 1 -/

/-- Primer 1, obrazci: zaporedna vezava z R₁ + R₂ ≠ 0; R je nadomestni upor (U = I·R, I ≠ 0).
trditev: FIZ-SS-2/elektricna-vezja#primer1-obrazci
besedilo: »Zaporedna vezava: $R = R_1 + R_2$, $I = \dfrac{U}{R}$, $U_1 = I R_1$, $U_2 = I R_2$« -/
theorem primer1_obrazci {U I U₁ U₂ I₁ I₂ R₁ R₂ R : ℝ} (h : Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂) (hI : I ≠ 0) (h0 : R ≠ 0)
    (hR : U = I * R) : R = R₁ + R₂ ∧ I = U / R ∧ U₁ = I * R₁ ∧ U₂ = I * R₂ := by
  refine ⟨(zaporedno_izpeljava h hI hR).2, by rw [hR]; field_simp, ?_⟩
  obtain ⟨rfl, rfl, -, d, e⟩ := zap_iff.mp h
  exact ⟨d, e⟩

example := primer1_obrazci (R := 60) zap_zgled (by norm_num) (by norm_num) (by norm_num)

/-- Vezje 12 V, 20 Ω, 40 Ω zaporedno ima natanko eno rešitev.
pomozno -/
theorem p1_resitev (I U₁ U₂ I₁ I₂ : ℝ) : Zaporedno 12 I U₁ U₂ I₁ I₂ 20 40 ↔
    I = 0.2 ∧ I₁ = 0.2 ∧ I₂ = 0.2 ∧ U₁ = 4 ∧ U₂ = 8 := by
  rw [zap_iff]
  constructor
  · rintro ⟨a, b, c, d, e⟩
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩; norm_num

/-- Primer 1, korak 1: nadomestni upor R (12 = I·R) je 20 + 40 = 60 Ω.
trditev: FIZ-SS-2/elektricna-vezja#primer1-upor
besedilo: »Pri zaporedni vezavi se upori seštevajo: $R = 20 + 40 = 60\,\Omega$.« -/
theorem primer1_upor {I U₁ U₂ I₁ I₂ R : ℝ} (h : Zaporedno 12 I U₁ U₂ I₁ I₂ 20 40) (hR : 12 = I * R) :
    R = 20 + 40 ∧ (20 + 40 : ℝ) = 60 := by
  obtain ⟨rfl, -⟩ := (p1_resitev ..).mp h
  exact ⟨by linarith, by norm_num⟩

example := primer1_upor (R := 60) zap_zgled (by norm_num)

/-- Primer 1, korak 2: I = U/R = 12/60 = 0,2 A, enak v celotnem vezju.
trditev: FIZ-SS-2/elektricna-vezja#primer1-tok
besedilo: »Skupni tok: $I = \dfrac{U}{R} = \dfrac{12}{60} = 0{,}2\,\text{A}$. Tok je v celotnem vezju enak.« -/
theorem primer1_tok {I U₁ U₂ I₁ I₂ : ℝ} (h : Zaporedno 12 I U₁ U₂ I₁ I₂ 20 40) :
    I = 12 / 60 ∧ (12 / 60 : ℝ) = 0.2 ∧ I₁ = 0.2 ∧ I₂ = 0.2 := by
  obtain ⟨rfl, rfl, rfl, -⟩ := (p1_resitev ..).mp h
  norm_num

example := primer1_tok zap_zgled

/-- Primer 1, korak 3: U₁ = I·R₁ = 0,2·20 = 4 V in U₂ = I·R₂ = 0,2·40 = 8 V.
trditev: FIZ-SS-2/elektricna-vezja#primer1-napetosti
besedilo: »Napetosti: $U_1 = I R_1 = 0{,}2 \cdot 20 = 4\,\text{V}$ in $U_2 = I R_2 = 0{,}2 \cdot 40 = 8\,\text{V}$.« -/
theorem primer1_napetosti {I U₁ U₂ I₁ I₂ : ℝ} (h : Zaporedno 12 I U₁ U₂ I₁ I₂ 20 40) :
    (U₁ = I * 20 ∧ I * 20 = 0.2 * 20 ∧ (0.2 * 20 : ℝ) = 4) ∧ (U₂ = I * 40 ∧ I * 40 = 0.2 * 40 ∧ (0.2 * 40 : ℝ) = 8) := by
  obtain ⟨rfl, -, -, rfl, rfl⟩ := (p1_resitev ..).mp h
  norm_num

example := primer1_napetosti zap_zgled

/-- Primer 1, korak 4: preizkus z 2. Kirchhoffovim zakonom, 4 + 8 = 12.
trditev: FIZ-SS-2/elektricna-vezja#primer1-preizkus
besedilo: »Preverimo z drugim Kirchhoffovim zakonom: $U_1 + U_2 = 4 + 8 = 12\,\text{V}$, kar je enako napetosti vira. ✓« -/
theorem primer1_preizkus : (4 + 8 : ℝ) = 12 ∧ Zanka [12] [4, 8] := by norm_num [Zanka]

/-- Primer 1, odgovor: edina rešitev vezja; pri enakem toku I > 0 ima večji upornik večji padec, U_k = I·R_k.
trditev: FIZ-SS-2/elektricna-vezja#primer1-odgovor
besedilo: »Odgovor: tok je $0{,}2\,\text{A}$, napetosti na upornikih sta $4\,\text{V}$ in $8\,\text{V}$. Večji upornik ima večji padec napetosti, ker je pri enakem toku $U_k = I R_k$ sorazmerna z uporom.« -/
theorem primer1_odgovor (I U₁ U₂ I₁ I₂ : ℝ) :
    (Zaporedno 12 I U₁ U₂ I₁ I₂ 20 40 ↔ I = 0.2 ∧ I₁ = 0.2 ∧ I₂ = 0.2 ∧ U₁ = 4 ∧ U₂ = 8) ∧
      ∀ i R c : ℝ, 0 < i → (∀ R' : ℝ, R < R' ↔ i * R < i * R') ∧ i * (c * R) = c * (i * R) :=
  ⟨p1_resitev .., fun i R c hi => ⟨fun _ => (mul_lt_mul_iff_right₀ hi).symm, by ring⟩⟩

example := (primer1_odgovor 0.2 4 8 0.2 0.2).2 0.2 20 2 (by norm_num)

/-! ## Primer 2 -/

/-- Primer 2, obrazci: iz P_k = U·I_k (U ≠ 0), 1. Kirchhoffovega zakona in U = I·R (I ≠ 0).
trditev: FIZ-SS-2/elektricna-vezja#primer2-obrazci
besedilo: »$I_k = \dfrac{P_k}{U}$, $I = I_1 + I_2$, $R = \dfrac{U}{I}$« -/
theorem primer2_obrazci (U I I₁ I₂ P₁ P₂ R : ℝ) (hU : U ≠ 0) (hI : I ≠ 0) (h₁ : P₁ = U * I₁) (h₂ : P₂ = U * I₂)
    (hv : Vozlisce [I] [I₁, I₂]) (hR : U = I * R) : I₁ = P₁ / U ∧ I₂ = P₂ / U ∧ I = I₁ + I₂ ∧ R = U / I := by
  refine ⟨by rw [h₁]; field_simp, by rw [h₂]; field_simp, by simpa [Vozlisce] using hv, ?_⟩
  rw [eq_div_iff hI, hR]; ring

example := primer2_obrazci 230 (3000 / 230) (2000 / 230) (1000 / 230) 2000 1000 (230 ^ 2 / 3000) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num [Vozlisce]) (by norm_num)

/-- Primer 2, korak 1: iz 2000 = 230·I₁ in 1000 = 230·I₂.
trditev: FIZ-SS-2/elektricna-vezja#primer2-tokova
besedilo: »Vzporedno ima vsaka naprava celotno napetost $230\,\text{V}$, zato tok vsake dobimo iz $P = UI$: $I_1 = \dfrac{2000}{230} \approx 8{,}70\,\text{A}$ in $I_2 = \dfrac{1000}{230} \approx 4{,}35\,\text{A}$.« -/
theorem primer2_tokova (I₁ I₂ : ℝ) : (2000 = 230 * I₁ ↔ I₁ = 2000 / 230) ∧ |(2000 / 230 : ℝ) - 8.70| < 0.005 ∧
    (1000 = 230 * I₂ ↔ I₂ = 1000 / 230) ∧ |(1000 / 230 : ℝ) - 4.35| < 0.005 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by rw [abs_lt]; norm_num,
    ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by rw [abs_lt]; norm_num⟩

/-- Primer 2, korak 2: 8,70 + 4,35 = 13,05; natančneje je skupni tok 3000/230 ≈ 13,04; razlika nastane le zaradi
zaokroževanja (vsota napak dveh zaokroženih tokov).
trditev: FIZ-SS-2/elektricna-vezja#primer2-skupni-tok
besedilo: »Po prvem Kirchhoffovem zakonu se tokova v vozlišču seštejeta: $I \approx 8{,}70 + 4{,}35 = 13{,}05\,\text{A}$. Natančneje: $I = \dfrac{3000}{230} \approx 13{,}04\,\text{A}$ (razlika je le zaradi zaokroževanja).« -/
theorem primer2_skupni_tok (I I₁ I₂ : ℝ) (h₁ : 2000 = 230 * I₁) (h₂ : 1000 = 230 * I₂) (hv : Vozlisce [I] [I₁, I₂]) :
    (8.70 + 4.35 : ℝ) = 13.05 ∧ |I - 13.05| < 0.01 ∧ I = 3000 / 230 ∧ |(3000 / 230 : ℝ) - 13.04| < 0.005 ∧
      13.05 - I = (8.70 - I₁) + (4.35 - I₂) := by
  have h : I = I₁ + I₂ := by simpa [Vozlisce] using hv
  have h3 : I = 3000 / 230 := by linarith
  refine ⟨by norm_num, by rw [h3, abs_lt]; norm_num, h3, by rw [abs_lt]; norm_num, by rw [h]; ring⟩

example := primer2_skupni_tok (3000 / 230) (2000 / 230) (1000 / 230) (by norm_num) (by norm_num) (by norm_num [Vozlisce])

/-- Primer 2, korak 3: R = U/I = U²/P (P = U·I) = 230²/3000 ≈ 17,6.
trditev: FIZ-SS-2/elektricna-vezja#primer2-upor
besedilo: »Nadomestni upor: $R = \dfrac{U}{I} = \dfrac{230^2}{3000} \approx 17{,}6\,\Omega$, ker je $\dfrac{U}{I} = \dfrac{U^2}{P}$.« -/
theorem primer2_upor :
    (∀ U I P : ℝ, U ≠ 0 → I ≠ 0 → P = U * I → U / I = U ^ 2 / P) ∧
      (230 / (3000 / 230) : ℝ) = 230 ^ 2 / 3000 ∧ |(230 ^ 2 / 3000 : ℝ) - 17.6| < 0.05 := by
  refine ⟨?_, by norm_num, by rw [abs_lt]; norm_num⟩
  rintro U I P hU hI rfl
  field_simp

example := primer2_upor.1 230 5 1150 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 4: sam kuhalnik ima 26,45 Ω, nadomestni upor je manjši.
trditev: FIZ-SS-2/elektricna-vezja#primer2-preizkus
besedilo: »Preverimo: sam kuhalnik ima $\dfrac{230^2}{2000} = 26{,}45\,\Omega$. Nadomestni upor je manjši, kot mora biti pri vzporedni vezavi. ✓« -/
theorem primer2_preizkus : (230 ^ 2 / 2000 : ℝ) = 26.45 ∧ (230 ^ 2 / 3000 : ℝ) < 230 ^ 2 / 2000 := by norm_num

/-- Primer 2, korak 5: tok 3000/230 (≈ 13 A) presega 10 A; pri 230 V je tok največ 10 A natanko do 2300 W; vsaka naprava
je pod mejo, obe skupaj nad njo.
trditev: FIZ-SS-2/elektricna-vezja#primer2-varovalka
besedilo: »Tok $13\,\text{A}$ je večji, zato varovalka izklopi. Največja dovoljena moč je $P = U I = 230 \cdot 10 = 2300\,\text{W}$. Vsaka naprava posebej je pod to mejo, obe hkrati pa ne smeta delovati.« -/
theorem primer2_varovalka : (13 : ℝ) > 10 ∧ |(3000 / 230 : ℝ) - 13| < 0.5 ∧ (3000 / 230 : ℝ) > 10 ∧
    (∀ P I : ℝ, P = 230 * I → (I ≤ 10 ↔ P ≤ 230 * 10)) ∧ (230 * 10 : ℝ) = 2300 ∧ (2000 : ℝ) < 2300 ∧ (1000 : ℝ) < 2300 ∧
    (2000 + 1000 : ℝ) > 2300 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, by norm_num, ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rintro P I rfl
  constructor <;> intro h <;> linarith

example := primer2_varovalka.2.2.2.1 2300 10 (by norm_num)

/-- Primer 2, odgovor: 3000/230 ≈ 13 in 230²/3000 ≈ 17,6.
trditev: FIZ-SS-2/elektricna-vezja#primer2-odgovor
besedilo: »Odgovor: po kablu teče približno $13\,\text{A}$, nadomestni upor je približno $17{,}6\,\Omega$.« -/
theorem primer2_odgovor (I R : ℝ) (hP : 2000 + 1000 = 230 * I) (hR : 230 = I * R) :
    |I - 13| < 0.5 ∧ |R - 17.6| < 0.05 := by
  have h1 : I = 3000 / 230 := by linarith
  have h2 : R = 230 ^ 2 / 3000 := by rw [h1] at hR; linarith
  rw [h1, h2, abs_lt, abs_lt]; norm_num

example := primer2_odgovor (3000 / 230) (230 ^ 2 / 3000) (by norm_num) (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3, obrazci mešane vezave (upori pozitivni).
trditev: FIZ-SS-2/elektricna-vezja#primer3-obrazci
besedilo: »Vzporedni del: $R_{23} = \dfrac{R_2 R_3}{R_2 + R_3}$; celoten upor $R = R_1 + R_{23}$; $I = \dfrac{U}{R}$; $U_1 = I R_1$, $U_{23} = U - U_1$; $I_2 = \dfrac{U_{23}}{R_2}$, $I_3 = \dfrac{U_{23}}{R_3}$; $P_1 = I^2 R_1$« -/
theorem primer3_obrazci {U I U₁ U₂₃ I₂ I₃ R₁ R₂ R₃ R₂₃ R P₁ : ℝ} (h : Mesano U I U₁ U₂₃ I₂ I₃ R₁ R₂ R₃) (h₁ : 0 < R₁)
    (h₂ : 0 < R₂) (h₃ : 0 < R₃) (hI : I ≠ 0) (h23 : U₂₃ = I * R₂₃) (hR : U = I * R) (hP : P₁ = U₁ * I) :
    R₂₃ = R₂ * R₃ / (R₂ + R₃) ∧ R = R₁ + R₂₃ ∧ I = U / R ∧ U₁ = I * R₁ ∧ U₂₃ = U - U₁ ∧ I₂ = U₂₃ / R₂ ∧
      I₃ = U₂₃ / R₃ ∧ P₁ = I ^ 2 * R₁ := by
  obtain ⟨a, b, c, d, e⟩ := mes_iff.mp h
  have e2 : I₂ = U₂₃ / R₂ := by rw [eq_div_iff h₂.ne', ← d]
  have e3 : I₃ = U₂₃ / R₃ := by rw [eq_div_iff h₃.ne', ← e]
  have hs : I * (R₂ * R₃) = U₂₃ * (R₂ + R₃) := by rw [a, e2, e3]; field_simp; ring
  have r23 : R₂₃ = R₂ * R₃ / (R₂ + R₃) := by
    rw [eq_div_iff (by positivity)]
    refine mul_left_cancel₀ hI ?_
    rw [hs, h23]; ring
  have rr : R = R₁ + R₂₃ := mul_left_cancel₀ hI (by rw [← hR, b, c, h23]; ring)
  have hpos : 0 < R := by rw [rr, r23]; positivity
  exact ⟨r23, rr, by rw [eq_div_iff hpos.ne', ← hR], c, by linarith, e2, e3, by rw [hP, c]; ring⟩

/-- Mešano vezje 24 V, 10 Ω, 30 Ω ∥ 60 Ω: vrednosti.
pomozno -/
theorem mes_zgled : Mesano 24 0.8 8 16 (16 / 30) (16 / 60) 10 30 60 := mes_iff.mpr (by norm_num)

example := primer3_obrazci (R₂₃ := 20) (R := 30) (P₁ := 6.4) mes_zgled (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Mešano vezje 24 V, 10 Ω, 30 Ω ∥ 60 Ω ima natanko eno rešitev.
pomozno -/
theorem p3_resitev (I U₁ U₂₃ I₂ I₃ : ℝ) : Mesano 24 I U₁ U₂₃ I₂ I₃ 10 30 60 ↔
    I = 0.8 ∧ U₁ = 8 ∧ U₂₃ = 16 ∧ I₂ = 16 / 30 ∧ I₃ = 16 / 60 := by
  rw [mes_iff]
  constructor
  · rintro ⟨a, b, c, d, e⟩
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩; norm_num

/-- Primer 3, korak 1: nadomestni upor vzporednih 30 Ω in 60 Ω.
trditev: FIZ-SS-2/elektricna-vezja#primer3-vzporedni
besedilo: »**Vzporedni del.** $R_{23} = \dfrac{30 \cdot 60}{30 + 60} = 20\,\Omega$.« -/
theorem primer3_vzporedni (R : ℝ) (hR : 0 < R) :
    ((∀ U : ℝ, U / R = U / 30 + U / 60) ↔ R = 30 * 60 / (30 + 60)) ∧ (30 * 60 / (30 + 60) : ℝ) = 20 :=
  ⟨(nadomestni_upor 30 60 (by norm_num) (by norm_num)).1 R hR, by norm_num⟩

example := primer3_vzporedni 20 (by norm_num)

/-- Primer 3, korak 2: R = 10 + 20 = 30 (R iz 24 = I·R).
trditev: FIZ-SS-2/elektricna-vezja#primer3-celoten
besedilo: »**Celoten upor.** Ta del je zaporedno z $R_1$: $R = 10 + 20 = 30\,\Omega$.« -/
theorem primer3_celoten {I U₁ U₂₃ I₂ I₃ R : ℝ} (h : Mesano 24 I U₁ U₂₃ I₂ I₃ 10 30 60) (hR : 24 = I * R) :
    R = 10 + 20 ∧ (10 + 20 : ℝ) = 30 := by
  obtain ⟨rfl, -⟩ := (p3_resitev ..).mp h
  exact ⟨by linarith, by norm_num⟩

example := primer3_celoten (R := 30) mes_zgled (by norm_num)

/-- Primer 3, korak 3: skupni tok I (teče skozi R₁).
trditev: FIZ-SS-2/elektricna-vezja#primer3-tok
besedilo: »**Skupni tok.** $I = \dfrac{24}{30} = 0{,}8\,\text{A}$. Ta tok teče skozi $R_1$« -/
theorem primer3_tok {I U₁ U₂₃ I₂ I₃ : ℝ} (h : Mesano 24 I U₁ U₂₃ I₂ I₃ 10 30 60) :
    I = 24 / 30 ∧ (24 / 30 : ℝ) = 0.8 ∧ U₁ = I * 10 := by
  obtain ⟨rfl, rfl, -⟩ := (p3_resitev ..).mp h
  norm_num

example := primer3_tok mes_zgled

/-- Primer 3, korak 4: napetost na R₁.
trditev: FIZ-SS-2/elektricna-vezja#primer3-napetost1
besedilo: »**Napetost na $R_1$.** $U_1 = 0{,}8 \cdot 10 = 8\,\text{V}$.« -/
theorem primer3_napetost1 {I U₁ U₂₃ I₂ I₃ : ℝ} (h : Mesano 24 I U₁ U₂₃ I₂ I₃ 10 30 60) :
    U₁ = 0.8 * 10 ∧ (0.8 * 10 : ℝ) = 8 := by
  obtain ⟨rfl, rfl, -⟩ := (p3_resitev ..).mp h
  norm_num

example := primer3_napetost1 mes_zgled

/-- Primer 3, korak 5: napetost na vzporednem delu in preizkus z nadomestnim uporom 20 Ω.
trditev: FIZ-SS-2/elektricna-vezja#primer3-napetost23
besedilo: »**Napetost na vzporednem delu.** Po drugem Kirchhoffovem zakonu: $U_{23} = 24 - 8 = 16\,\text{V}$. Preverimo: $0{,}8 \cdot 20 = 16\,\text{V}$. ✓« -/
theorem primer3_napetost23 {I U₁ U₂₃ I₂ I₃ : ℝ} (h : Mesano 24 I U₁ U₂₃ I₂ I₃ 10 30 60) :
    U₂₃ = 24 - 8 ∧ (24 - 8 : ℝ) = 16 ∧ U₂₃ = 0.8 * 20 ∧ (0.8 * 20 : ℝ) = 16 := by
  obtain ⟨rfl, rfl, rfl, -⟩ := (p3_resitev ..).mp h
  norm_num

example := primer3_napetost23 mes_zgled

/-- Primer 3, korak 6: tokova po vejah in njuna vsota.
trditev: FIZ-SS-2/elektricna-vezja#primer3-veji
besedilo: »**Tokova po vejah.** $I_2 = \dfrac{16}{30} \approx 0{,}53\,\text{A}$ in $I_3 = \dfrac{16}{60} \approx 0{,}27\,\text{A}$. Vsota je $0{,}8\,\text{A}$, kar ustreza prvemu Kirchhoffovemu zakonu. ✓« -/
theorem primer3_veji {I U₁ U₂₃ I₂ I₃ : ℝ} (h : Mesano 24 I U₁ U₂₃ I₂ I₃ 10 30 60) :
    I₂ = 16 / 30 ∧ |(16 / 30 : ℝ) - 0.53| < 0.005 ∧ I₃ = 16 / 60 ∧ |(16 / 60 : ℝ) - 0.27| < 0.005 ∧ I₂ + I₃ = 0.8 ∧
      Vozlisce [0.8] [I₂, I₃] := by
  obtain ⟨-, -, -, rfl, rfl⟩ := (p3_resitev ..).mp h
  refine ⟨rfl, by rw [abs_lt]; norm_num, rfl, by rw [abs_lt]; norm_num, by norm_num, by norm_num [Vozlisce]⟩

example := primer3_veji mes_zgled

/-- Primer 3, korak 7: moč na R₁ (P₁ = U₁·I = I²R₁).
trditev: FIZ-SS-2/elektricna-vezja#primer3-moc
besedilo: »**Moč na $R_1$.** $P_1 = I^2 R_1 = 0{,}8^2 \cdot 10 = 0{,}64 \cdot 10 = 6{,}4\,\text{W}$.« -/
theorem primer3_moc {I U₁ U₂₃ I₂ I₃ : ℝ} (h : Mesano 24 I U₁ U₂₃ I₂ I₃ 10 30 60) :
    U₁ * I = I ^ 2 * 10 ∧ I ^ 2 * 10 = 0.8 ^ 2 * 10 ∧ (0.8 ^ 2 * 10 : ℝ) = 0.64 * 10 ∧ (0.64 * 10 : ℝ) = 6.4 := by
  obtain ⟨rfl, rfl, -⟩ := (p3_resitev ..).mp h
  norm_num

example := primer3_moc mes_zgled

/-- Primer 3, odgovor.
trditev: FIZ-SS-2/elektricna-vezja#primer3-odgovor
besedilo: »**Odgovor.** Skozi $R_1$ teče $0{,}8\,\text{A}$, skozi $R_2$ približno $0{,}53\,\text{A}$, skozi $R_3$ približno $0{,}27\,\text{A}$. Moč na $R_1$ je $6{,}4\,\text{W}$.« -/
theorem primer3_odgovor {I U₁ U₂₃ I₂ I₃ : ℝ} (h : Mesano 24 I U₁ U₂₃ I₂ I₃ 10 30 60) :
    I = 0.8 ∧ |I₂ - 0.53| < 0.005 ∧ |I₃ - 0.27| < 0.005 ∧ I ^ 2 * 10 = 6.4 := by
  obtain ⟨rfl, -, -, rfl, rfl⟩ := (p3_resitev ..).mp h
  refine ⟨rfl, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, by norm_num⟩

example := primer3_odgovor mes_zgled

/-! ## Primer 4 -/

/-- Primer 4, obrazci: 1. Kirchhoffov zakon, P = U·I (moč obeh naprav skupaj) in delo pri stalni moči.
trditev: FIZ-SS-2/elektricna-vezja#primer4-obrazci
besedilo: »$I = I_1 + I_2$, $P = U \cdot I$, $A = P \cdot t$« -/
theorem primer4_obrazci (U I I₁ I₂ P : ℝ) (A : ℝ → ℝ) (hv : Vozlisce [I] [I₁, I₂]) (hP : P = U * I₁ + U * I₂)
    (hA : ∀ t, HasDerivAt A P t) (h0 : A 0 = 0) (t : ℝ) : I = I₁ + I₂ ∧ P = U * I ∧ A t = P * t := by
  have h : I = I₁ + I₂ := by simpa [Vozlisce] using hv
  exact ⟨h, by rw [hP, h]; ring, stalen_odvod hA h0 t⟩

example := primer4_obrazci 5 3 2 1 15 (fun t => 15 * t) (by norm_num [Vozlisce]) (by norm_num)
  (fun t => by simpa using (hasDerivAt_id t).const_mul (15 : ℝ)) (by norm_num) 3600

/-- Primer 4, korak 2: skupni tok.
trditev: FIZ-SS-2/elektricna-vezja#primer4-tok
besedilo: »Skupni tok po prvem Kirchhoffovem zakonu: $I = 2\,\text{A} + 1\,\text{A} = 3\,\text{A}$.« -/
theorem primer4_tok (I : ℝ) : (Vozlisce [I] [2, 1] ↔ I = 2 + 1) ∧ (2 + 1 : ℝ) = 3 := by norm_num [Vozlisce]

/-- Primer 4, rešitev: moč in energija v eni uri (3600 s).
trditev: FIZ-SS-2/elektricna-vezja#primer4-energija
besedilo: »$P = U \cdot I = 5\,\text{V} \cdot 3\,\text{A} = 15\,\text{W}$, nato $A = P \cdot t = 15\,\text{W} \cdot 3600\,\text{s} = 54\,000\,\text{J}$. Postaja v eni uri da $54\,000\,\text{J}$ energije.« -/
theorem primer4_energija (I P A : ℝ) (hI : Vozlisce [I] [2, 1]) (hP : P = 5 * I) (hA : A = P * (1 * 3600)) :
    P = 5 * 3 ∧ (5 * 3 : ℝ) = 15 ∧ A = 15 * 3600 ∧ (15 * 3600 : ℝ) = 54000 := by
  have h : I = 3 := by have := (primer4_tok I).1.mp hI; linarith
  subst hA hP h; norm_num

example := primer4_energija 3 15 54000 (by norm_num [Vozlisce]) (by norm_num) (by norm_num)

/-! ## Primer 5 -/

/-- Primer 5, zakona: enačbe vezja z dvema viroma; pri pozitivnih uporih imajo natanko eno rešitev.
trditev: FIZ-SS-2/elektricna-vezja#primer5-zakona
besedilo: »Prvi zakon za vozlišče A: $I_1 + I_2 = I_3$. Drugi zakon za vsako zanko: vsota dvigov na virih je enaka vsoti padcev $IR$ na upornikih.« -/
theorem primer5_zakona (V₁ V₂ R₁ R₂ R₃ : ℝ) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h₃ : 0 < R₃) :
    (∀ I₁ I₂ I₃ : ℝ, DvaVira V₁ V₂ R₁ R₂ R₃ I₁ I₂ I₃ ↔
      I₁ + I₂ = I₃ ∧ V₁ = R₁ * I₁ + R₃ * I₃ ∧ V₂ = R₂ * I₂ + R₃ * I₃) ∧
    ∃! I : ℝ × ℝ × ℝ, DvaVira V₁ V₂ R₁ R₂ R₃ I.1 I.2.1 I.2.2 := by
  refine ⟨fun _ _ _ => dva_iff, ?_⟩
  have hD : 0 < R₁ * R₂ + R₁ * R₃ + R₂ * R₃ := by positivity
  refine ⟨((V₁ * R₂ + V₁ * R₃ - V₂ * R₃) / (R₁ * R₂ + R₁ * R₃ + R₂ * R₃),
    (V₂ * R₁ + V₂ * R₃ - V₁ * R₃) / (R₁ * R₂ + R₁ * R₃ + R₂ * R₃),
    (V₁ * R₂ + V₂ * R₁) / (R₁ * R₂ + R₁ * R₃ + R₂ * R₃)), ?_, ?_⟩
  · refine dva_iff.mpr ⟨?_, ?_, ?_⟩ <;> field_simp <;> ring
  · rintro ⟨a, b, c⟩ h
    obtain ⟨e1, e2, e3⟩ := dva_iff.mp h
    simp only at e1 e2 e3
    subst e1
    ext
    · rw [eq_div_iff hD.ne']; linear_combination (-(R₂ + R₃)) * e2 + R₃ * e3
    · rw [eq_div_iff hD.ne']; linear_combination R₃ * e2 - (R₁ + R₃) * e3
    · rw [eq_div_iff hD.ne']; linear_combination (-R₂) * e2 - R₁ * e3

example := primer5_zakona 12 10 3 2 6 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 5, korak 2: v vozlišče A tečeta I₁ in I₂, iz njega I₃; naboj se v A ne nabira.
trditev: FIZ-SS-2/elektricna-vezja#primer5-vozlisce
besedilo: »Vozlišče A, enačba: $I_1 + I_2 = I_3$.« -/
theorem primer5_vozlisce (q : ℝ → ℝ) (I₁ I₂ I₃ : ℝ) (hq : ∀ t, HasDerivAt q (I₁ + I₂ - I₃) t) (hs : ∀ t, q t = q 0) :
    I₁ + I₂ = I₃ := by
  have := prvi_kirchhoff q [I₁, I₂] [I₃] (fun t => by simpa using hq t) hs
  simpa [Vozlisce] using this

example := primer5_vozlisce (fun _ => 1) 1 0.5 1.5
  (fun t => (hasDerivAt_const t (1 : ℝ)).congr_deriv (by norm_num)) (fun _ => rfl)

/-- Primer 5, korak 3: 2. Kirchhoffov zakon za levo zanko.
trditev: FIZ-SS-2/elektricna-vezja#primer5-leva
besedilo: »Enačba: $12\,\text{V} - 3\,\Omega \cdot I_1 - 6\,\Omega \cdot I_3 = 0$.« -/
theorem primer5_leva (I₁ I₃ : ℝ) : Zanka [12] [3 * I₁, 6 * I₃] ↔ 12 - 3 * I₁ - 6 * I₃ = 0 := by
  simp only [Zanka, List.sum_cons, List.sum_nil, add_zero]
  constructor <;> intro h <;> linarith

/-- Primer 5, korak 4: 2. Kirchhoffov zakon za desno zanko.
trditev: FIZ-SS-2/elektricna-vezja#primer5-desna
besedilo: »Enačba: $10\,\text{V} - 2\,\Omega \cdot I_2 - 6\,\Omega \cdot I_3 = 0$.« -/
theorem primer5_desna (I₂ I₃ : ℝ) : Zanka [10] [2 * I₂, 6 * I₃] ↔ 10 - 2 * I₂ - 6 * I₃ = 0 := by
  simp only [Zanka, List.sum_cons, List.sum_nil, add_zero]
  constructor <;> intro h <;> linarith

/-- Primer 5, korak 5: izražava tokov in enačba za I₃.
trditev: FIZ-SS-2/elektricna-vezja#primer5-enacba
besedilo: »Iz enačb zank izrazimo (tokovi v amperih): $I_1 = 4 - 2\,I_3$ in $I_2 = 5 - 3\,I_3$. Vstavimo v enačbo vozlišča in dobimo enačbo $4 - 2\,I_3 + 5 - 3\,I_3 = I_3$, torej $6\,I_3 = 9$ in $I_3 = 1{,}5\,\text{A}$.« -/
theorem primer5_enacba (I₁ I₂ I₃ : ℝ) : (12 - 3 * I₁ - 6 * I₃ = 0 ↔ I₁ = 4 - 2 * I₃) ∧
    (10 - 2 * I₂ - 6 * I₃ = 0 ↔ I₂ = 5 - 3 * I₃) ∧ (4 - 2 * I₃ + 5 - 3 * I₃ = I₃ ↔ 6 * I₃ = 9) ∧
    (6 * I₃ = 9 ↔ I₃ = 1.5) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> intro h <;> linarith

/-- Vezje z viroma 12 V, 10 V in upori 3 Ω, 2 Ω, 6 Ω ima natanko eno rešitev.
pomozno -/
theorem p5_resitev (I₁ I₂ I₃ : ℝ) : DvaVira 12 10 3 2 6 I₁ I₂ I₃ ↔ I₁ = 1 ∧ I₂ = 0.5 ∧ I₃ = 1.5 := by
  rw [dva_iff]
  constructor
  · rintro ⟨a, b, c⟩
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Primer 5, korak 6: vsi tokovi so pozitivni (tečejo v izbranih smereh).
trditev: FIZ-SS-2/elektricna-vezja#primer5-nazaj
besedilo: »Nazaj: $I_1 = 4\,\text{A} - 2 \cdot 1{,}5\,\text{A} = 1\,\text{A}$ in $I_2 = 5\,\text{A} - 3 \cdot 1{,}5\,\text{A} = 0{,}5\,\text{A}$. Vsi tokovi so pozitivni, zato tečejo v izbranih smereh.« -/
theorem primer5_nazaj {I₁ I₂ I₃ : ℝ} (h : DvaVira 12 10 3 2 6 I₁ I₂ I₃) :
    (I₁ = 4 - 2 * 1.5 ∧ (4 - 2 * 1.5 : ℝ) = 1) ∧ (I₂ = 5 - 3 * 1.5 ∧ (5 - 3 * 1.5 : ℝ) = 0.5) ∧
      0 < I₁ ∧ 0 < I₂ ∧ 0 < I₃ := by
  obtain ⟨rfl, rfl, rfl⟩ := (p5_resitev ..).mp h
  norm_num

example := primer5_nazaj ((p5_resitev 1 0.5 1.5).mpr (by norm_num))

/-- Primer 5, korak 7: napetost med A in B po vsaki od treh vej.
trditev: FIZ-SS-2/elektricna-vezja#primer5-preizkus
besedilo: »Preizkus z napetostjo med A in B: po srednji veji $U_{AB} = 1{,}5\,\text{A} \cdot 6\,\Omega = 9\,\text{V}$; po levi $12\,\text{V} - 1\,\text{A} \cdot 3\,\Omega = 9\,\text{V}$; po desni $10\,\text{V} - 0{,}5\,\text{A} \cdot 2\,\Omega = 9\,\text{V}$. ✓« -/
theorem primer5_preizkus : (1.5 * 6 : ℝ) = 9 ∧ (12 - 1 * 3 : ℝ) = 9 ∧ (10 - 0.5 * 2 : ℝ) = 9 := by norm_num

/-- Primer 5, odgovor: edina rešitev vezja; moči virov 12·I₁ > 10·I₂ > 0 (oba oddajata energijo, prvi več).
trditev: FIZ-SS-2/elektricna-vezja#primer5-odgovor
besedilo: »Odgovor: $I_1 = 1\,\text{A}$, $I_2 = 0{,}5\,\text{A}$, skozi $R_3$ teče $I_3 = 1{,}5\,\text{A}$. Oba vira oddajata energijo, močnejši več.« -/
theorem primer5_odgovor (I₁ I₂ I₃ : ℝ) : (DvaVira 12 10 3 2 6 I₁ I₂ I₃ ↔ I₁ = 1 ∧ I₂ = 0.5 ∧ I₃ = 1.5) ∧
    (0 : ℝ) < 10 * 0.5 ∧ (10 * 0.5 : ℝ) < 12 * 1 := ⟨p5_resitev .., by norm_num, by norm_num⟩

/-! ## Pogoste napake -/

/-- Pogosta napaka: 1/20 + 1/30 = 5/60 je 1/R; upor je obratna vrednost 60/5 = 12, ne 5/60.
trditev: FIZ-SS-2/elektricna-vezja#pozabljeno-obracanje
besedilo: »Izračunal si $\dfrac{1}{R}$, ne $R$. Na koncu ulomek obrni: $R = \dfrac{60}{5} = 12\,\Omega$.« -/
theorem pozabljeno_obracanje (R : ℝ) (hR : 0 < R) : (1 / 20 + 1 / 30 : ℝ) = 5 / 60 ∧
    (1 / R = 5 / 60 ↔ R = 60 / 5) ∧ (60 / 5 : ℝ) = 12 ∧ (5 / 60 : ℝ) ≠ 12 := by
  refine ⟨by norm_num, ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num⟩
  field_simp at h ⊢
  linarith

example := pozabljeno_obracanje 12 (by norm_num)

/-- Pogosta napaka: seštevek vseh tokov je 3,2, pravi tok po tretji žici pa iz 2 = 0,5 + 0,7 + I₃ 0,8.
trditev: FIZ-SS-2/elektricna-vezja#napacni-predznak
besedilo: »Seštel si vse tokove ne glede na smer. Vtekajoči so na eni strani enačbe, iztekajoči na drugi: $2 = 0{,}5 + 0{,}7 + I_3$.« -/
theorem napacni_predznak (I₃ : ℝ) : (2 + 0.5 + 0.7 : ℝ) = 3.2 ∧ (Vozlisce [2] [0.5, 0.7, I₃] ↔ 2 = 0.5 + 0.7 + I₃) ∧
    (2 = 0.5 + 0.7 + I₃ ↔ I₃ = 0.8) ∧ (0.8 : ℝ) ≠ 3.2 := by
  refine ⟨by norm_num, ?_, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩
  simp only [Vozlisce, List.sum_cons, List.sum_nil, add_zero, add_assoc]

/-- Pogosta napaka: 2000 W v 1 h (3600 s) je 2000·3600 J, ne 2000 J.
trditev: FIZ-SS-2/elektricna-vezja#moc-in-energija
besedilo: »Pri tem čas pretvori v sekunde: $2000\,\text{W} \cdot 1\,\text{h}$ ni $2000\,\text{J}$, temveč $2000 \cdot 3600\,\text{J}$.« -/
theorem moc_in_energija (A : ℝ → ℝ) (hA : ∀ t, HasDerivAt A 2000 t) (h0 : A 0 = 0) :
    A (1 * 3600) = 2000 * 3600 ∧ A (1 * 3600) ≠ 2000 := by
  rw [stalen_odvod hA h0]; norm_num

example := moc_in_energija (fun t => 2000 * t) (fun t => by simpa using (hasDerivAt_id t).const_mul (2000 : ℝ)) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: zaporedna vezava (I ≠ 0, nadomestni upor U = I·R).
trditev: FIZ-SS-2/elektricna-vezja#povzetek-zaporedno
besedilo: »Zaporedno: enak tok, $U = U_1 + U_2$, $R = R_1 + R_2$.« -/
theorem povzetek_zaporedno {U I U₁ U₂ I₁ I₂ R₁ R₂ R : ℝ} (h : Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂) (hI : I ≠ 0)
    (hR : U = I * R) : (I = I₁ ∧ I = I₂) ∧ U = U₁ + U₂ ∧ R = R₁ + R₂ :=
  ⟨tabela_tok.1 h, tabela_napetost.1 h, (zaporedno_izpeljava h hI hR).2⟩

example := povzetek_zaporedno (R := 60) zap_zgled (by norm_num) (by norm_num)

/-- Povzetek: vzporedna vezava; nova veja (upor R' > 0) zmanjša skupni upor R.
trditev: FIZ-SS-2/elektricna-vezja#povzetek-vzporedno
besedilo: »Vzporedno: enaka napetost, $I = I_1 + I_2$, $\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$; vsaka nova veja zmanjša skupni upor.« -/
theorem povzetek_vzporedno {U I U₁ U₂ I₁ I₂ R₁ R₂ R : ℝ} (h : Vzporedno U I U₁ U₂ I₁ I₂ R₁ R₂) (h₁ : 0 < R₁)
    (h₂ : 0 < R₂) (hR : 0 < R) (hU : U = I * R) (h0 : U ≠ 0) :
    (U = U₁ ∧ U = U₂) ∧ I = I₁ + I₂ ∧ 1 / R = 1 / R₁ + 1 / R₂ ∧
      ∀ R' Rn : ℝ, 0 < R' → 0 < Rn → 1 / Rn = 1 / R + 1 / R' → Rn < R := by
  refine ⟨tabela_napetost.2 h, vzporedno_tok h, vzporedno_obratne h h₁ h₂ hR hU h0, fun R' Rn hp hn he => ?_⟩
  refine (one_div_lt_one_div hR hn).mp ?_
  rw [he]
  exact lt_add_of_pos_right _ (by positivity)

example := (povzetek_vzporedno (R := 12 / 4.5) vzp_avto (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)).2.2.2 (8 / 3) (4 / 3) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: moč (Ohmov zakon U = I·R, R ≠ 0) in delo pri stalni moči.
trditev: FIZ-SS-2/elektricna-vezja#povzetek-moc
besedilo: »Moč: $P = UI = I^2 R = \dfrac{U^2}{R}$, delo $A = Pt$.« -/
theorem povzetek_moc (q A : ℝ → ℝ) (U I R P : ℝ) (hR : R ≠ 0) (hO : U = I * R) (hI : ∀ t, HasDerivAt q I t)
    (hq : q 0 = 0) (hA : ∀ s, A s = U * q s) (hP : ∀ t, HasDerivAt A P t) (t : ℝ) :
    P = U * I ∧ U * I = I ^ 2 * R ∧ I ^ 2 * R = U ^ 2 / R ∧ A t = P * t := by
  have h := moc q A U I P 0 (hI 0) hA (hP 0)
  obtain ⟨a, b⟩ := moc_ohm P U I R hR h hO
  exact ⟨h, h ▸ a, a ▸ b, stalen_odvod hP (by rw [hA, hq, mul_zero]) t⟩

example := povzetek_moc (fun t => 4 * t) (fun t => 12 * (4 * t)) 12 4 3 48 (by norm_num) (by norm_num)
  (fun t => by simpa using (hasDerivAt_id t).const_mul 4) (by norm_num) (fun _ => rfl)
  (fun t => (((hasDerivAt_id t).const_mul 4).const_mul 12).congr_deriv (by norm_num)) 2

/-! ## Bolj natančno -/

/-- Bolj natančno: n ≥ 1 enakih upornikov R₀ > 0 zaporedno n·R₀, vzporedno R₀/n; trije po 10 Ω dajo ≈ 3,33.
trditev: FIZ-SS-2/elektricna-vezja#enaki-uporniki
besedilo: »**Več enakih upornikov.** Za $n$ enakih upornikov z uporom $R_0$ da zaporedna vezava $n R_0$. Vzporedno je $\dfrac{1}{R} = \dfrac{n}{R_0}$, torej $R = \dfrac{R_0}{n}$. Trije uporniki po $10\,\Omega$ vzporedno dajo $\dfrac{10}{3} \approx 3{,}33\,\Omega$.« -/
theorem enaki_uporniki (n : ℕ) (R₀ R : ℝ) (hn : n ≠ 0) (h0 : 0 < R₀) (hR : 0 < R) :
    (∑ _k : Fin n, R₀) = n * R₀ ∧ (∑ _k : Fin n, 1 / R₀) = n / R₀ ∧ (1 / R = n / R₀ ↔ R = R₀ / n) ∧
      |(10 / 3 : ℝ) - 3.33| < 0.005 := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  refine ⟨by simp, by simp [div_eq_mul_inv], ⟨fun h => ?_, fun h => by rw [h]; field_simp⟩, by rw [abs_lt]; norm_num⟩
  field_simp at h ⊢
  linarith

example := enaki_uporniki 3 10 (10 / 3) (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: tok zaporedne vezave (R₁ + R₂ ≠ 0).
trditev: FIZ-SS-2/elektricna-vezja#delilnik-tok
besedilo: »Pri zaporedni vezavi je tok $I = \dfrac{U}{R_1 + R_2}$« -/
theorem delilnik_tok {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} (h : Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂) (h0 : R₁ + R₂ ≠ 0) :
    I = U / (R₁ + R₂) := by
  obtain ⟨rfl, rfl, c, d, e⟩ := zap_iff.mp h
  rw [eq_div_iff h0, c, d, e]; ring

example := delilnik_tok zap_zgled (by norm_num)

/-- Bolj natančno: delilnik napetosti.
trditev: FIZ-SS-2/elektricna-vezja#delilnik-napetost
besedilo: »$$U_1 = U \cdot \frac{R_1}{R_1 + R_2}$$« -/
theorem delilnik_napetost {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} (h : Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂) (h0 : R₁ + R₂ ≠ 0) :
    U₁ = U * (R₁ / (R₁ + R₂)) := by
  have hi := delilnik_tok h h0
  obtain ⟨rfl, rfl, -, d, -⟩ := zap_iff.mp h
  rw [d, hi]; ring

example := delilnik_napetost zap_zgled (by norm_num)

/-- Bolj natančno: U₁ : U₂ = R₁ : R₂ (navzkrižno U₁·R₂ = U₂·R₁); v Primeru 1 12·20/60 = 4 V.
trditev: FIZ-SS-2/elektricna-vezja#delilnik-razmerje
besedilo: »Napetost vira se razdeli v razmerju uporov. V Primeru 1: $U_1 = 12 \cdot \dfrac{20}{60} = 4\,\text{V}$, brez računanja toka.« -/
theorem delilnik_razmerje {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} (h : Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂) (h₂ : R₂ ≠ 0) (hU : U₂ ≠ 0) :
    U₁ / U₂ = R₁ / R₂ ∧ (12 * (20 / 60) : ℝ) = 4 ∧
      ∀ i u₁ u₂ i₁ i₂ : ℝ, Zaporedno 12 i u₁ u₂ i₁ i₂ 20 40 → u₁ = 12 * (20 / 60) := by
  refine ⟨?_, by norm_num, fun i u₁ u₂ i₁ i₂ hz => ?_⟩
  · obtain ⟨rfl, rfl, -, d, e⟩ := zap_iff.mp h
    rw [div_eq_div_iff hU h₂, d, e]; ring
  · have := delilnik_napetost hz (by norm_num)
    rw [this]; norm_num

example := (delilnik_razmerje zap_zgled (by norm_num) (by norm_num)).2.2 _ _ _ _ _ zap_zgled

/-- Bolj natančno: iz U = A/e, I = e/t in P = A/t (e, t ≠ 0) sledi P = U·e/t = U·I.
trditev: FIZ-SS-2/elektricna-vezja#izvor-moci
besedilo: »**Izvor moči.** Električna napetost je delo na enoto naboja: $U = \dfrac{A}{e}$ (tukaj $e$ označuje naboj, ki preteče). Tok je $I = \dfrac{e}{t}$. Moč je delo na čas: $P = \dfrac{A}{t} = \dfrac{U e}{t} = U I$.« -/
theorem izvor_moci (A e t U I P : ℝ) (he : e ≠ 0) (hU : U = A / e) (hI : I = e / t) (hP : P = A / t) :
    P = U * e / t ∧ U * e / t = U * I := by
  subst hU hI hP
  exact ⟨by field_simp, by ring⟩

example := izvor_moci 48 4 1 12 4 48 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: ohranitev energije v zaporedni in vzporedni vezavi; avto 54 W = 6 W + 48 W, varovalka 180 W,
s tremi dodatnimi torbami 198 W > 180 W.
trditev: FIZ-SS-2/elektricna-vezja#ohranitev-energije
besedilo: »Pri zaporedni vezavi: $UI = U_1 I + U_2 I$, kar je ravno drugi Kirchhoffov zakon, pomnožen s tokom. Pri vzporedni: $UI = UI_1 + UI_2$, kar je prvi zakon, pomnožen z napetostjo. V primeru z avtom: $12 \cdot 4{,}5 = 54\,\text{W}$, kar je $6\,\text{W}$ za navigacijo in $48\,\text{W}$ za torbo. Varovalka za $15\,\text{A}$ dovoli največ $12 \cdot 15 = 180\,\text{W}$. Navigacija in torba sta pod mejo, s tremi dodatnimi torbami pa bi bilo $54 + 3 \cdot 48 = 198\,\text{W}$« -/
theorem ohranitev_energije {U I U₁ U₂ I₁ I₂ R₁ R₂ : ℝ} :
    (Zaporedno U I U₁ U₂ I₁ I₂ R₁ R₂ → U * I = U₁ * I + U₂ * I) ∧
    (Vzporedno U I U₁ U₂ I₁ I₂ R₁ R₂ → U * I = U * I₁ + U * I₂) ∧
    ((12 * 4.5 : ℝ) = 54 ∧ (12 * 0.5 : ℝ) = 6 ∧ (12 * 4 : ℝ) = 48 ∧ (54 : ℝ) = 6 + 48) ∧
    (∀ P i : ℝ, P = 12 * i → (i ≤ 15 ↔ P ≤ 12 * 15)) ∧ (12 * 15 : ℝ) = 180 ∧ (54 : ℝ) < 180 ∧
    (54 + 3 * 48 : ℝ) = 198 ∧ (198 : ℝ) > 180 := by
  refine ⟨fun h => ?_, fun h => ?_, by norm_num, ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · rw [(zap_iff.mp h).2.2.1]; ring
  · rw [(vzp_iff.mp h).1]; ring
  · rintro P i rfl
    constructor <;> intro h <;> linarith

example := ohranitev_energije.1 zap_zgled
example := ohranitev_energije.2.1 vzp_avto
example := (@ohranitev_energije 1 1 1 1 1 1 1 1).2.2.2.1 180 15 (by norm_num)

/-! ## Preveri se -/

/-- Kviz (vozlišče): I₃ = 0,8 A.
trditev: FIZ-SS-2/elektricna-vezja#kviz-vozlisce
besedilo: »$2\,\text{A} = 0{,}5\,\text{A} + 0{,}7\,\text{A} + I_3$, zato je $I_3 = 0{,}8\,\text{A}$.« -/
theorem kviz_vozlisce (I₃ : ℝ) : Vozlisce [2] [0.5, 0.7, I₃] ↔ I₃ = 0.8 :=
  (napacni_predznak I₃).2.1.trans (napacni_predznak I₃).2.2.1

/-- Kviz (vozlišče), napačni odgovor 1,2: vsota znanih odtekajočih tokov, ostane 2 − 1,2 = 0,8.
trditev: FIZ-SS-2/elektricna-vezja#kviz-vozlisce-napaka
besedilo: »Seštel si samo odtekajoča tokova. $I_3$ je tisto, kar od $2\,\text{A}$ še ostane.« -/
theorem kviz_vozlisce_napaka : (0.5 + 0.7 : ℝ) = 1.2 ∧ (2 - 1.2 : ℝ) = 0.8 ∧ (1.2 : ℝ) ≠ 0.8 := by norm_num

/-- Kviz (trije uporniki po 10 Ω): vsi vzporedno, 20 Ω ∥ 10 Ω, en sam, 5 Ω + 10 Ω, vsi zaporedno; vrednosti in vrstni red.
trditev: FIZ-SS-2/elektricna-vezja#kviz-trije
besedilo: »Vrednosti so $3{,}33\,\Omega$; $6{,}67\,\Omega$; $10\,\Omega$; $15\,\Omega$; $30\,\Omega$.« -/
theorem kviz_trije : |(1 / (1 / 10 + 1 / 10 + 1 / 10) : ℝ) - 3.33| < 0.005 ∧
    |((10 + 10) * 10 / ((10 + 10) + 10) : ℝ) - 6.67| < 0.005 ∧ (10 * 10 / (10 + 10) + 10 : ℝ) = 15 ∧
    (10 + 10 + 10 : ℝ) = 30 ∧ (1 / (1 / 10 + 1 / 10 + 1 / 10) : ℝ) < (10 + 10) * 10 / ((10 + 10) + 10) ∧
    ((10 + 10) * 10 / ((10 + 10) + 10) : ℝ) < 10 ∧ (10 : ℝ) < 15 ∧ (15 : ℝ) < 30 := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_⟩
  norm_num

/-- Kviz (grelnika): zaporedna moč U²/(2R), vzporedna 2U²/R, razmerje 4 (R > 0, U ≠ 0).
trditev: FIZ-SS-2/elektricna-vezja#kviz-grelnika
besedilo: »$P = \dfrac{U^2}{R}$: zaporedno $\dfrac{U^2}{2R}$, vzporedno $\dfrac{2U^2}{R}$. Razmerje je $4$« -/
theorem kviz_grelnika (U R : ℝ) (hU : U ≠ 0) (hR : 0 < R) :
    U ^ 2 / (R + R) = U ^ 2 / (2 * R) ∧ U ^ 2 / (R * R / (R + R)) = 2 * U ^ 2 / R ∧
      2 * U ^ 2 / R / (U ^ 2 / (2 * R)) = 4 := by
  refine ⟨by rw [two_mul], by field_simp; ring, by field_simp; norm_num⟩

example := kviz_grelnika 12 6 (by norm_num) (by norm_num)

/-- Kviz (tablica), napačni odgovor 18: to je moč; energija je 18 W krat 5400 s.
trditev: FIZ-SS-2/elektricna-vezja#kviz-tablica-moc
besedilo: »To je moč v vatih. Pozabil si pomnožiti s časom: $A = P \cdot t$.« -/
theorem kviz_tablica_moc (P A : ℝ) (hP : P = 9 * 2) (hA : A = P * (1.5 * 3600)) : P = 18 ∧ A = 97200 ∧ A ≠ 18 := by
  subst hA hP; norm_num

example := kviz_tablica_moc 18 97200 (by norm_num) (by norm_num)

/-- Kviz (tablica), napačni odgovor 27: 18·1,5 s časom v urah; 1,5 h = 5400 s.
trditev: FIZ-SS-2/elektricna-vezja#kviz-tablica-ure
besedilo: »Čas si pustil v urah. $1{,}5\,\text{h} = 5400\,\text{s}$, šele potem dobiš džule.« -/
theorem kviz_tablica_ure : (9 * 2 * 1.5 : ℝ) = 27 ∧ (1.5 * 3600 : ℝ) = 5400 ∧ (9 * 2 * 5400 : ℝ) = 97200 ∧
    (27 : ℝ) ≠ 97200 := by norm_num

/-- Kviz (tablica), rešitev: 9 V, 2 A, 1,5 h.
trditev: FIZ-SS-2/elektricna-vezja#kviz-tablica
besedilo: »$P = U I = 9\,\text{V} \cdot 2\,\text{A} = 18\,\text{W}$, $t = 1{,}5 \cdot 3600\,\text{s} = 5400\,\text{s}$, $A = P t = 18 \cdot 5400 = 97\,200\,\text{J}$.« -/
theorem kviz_tablica (P t A : ℝ) (hP : P = 9 * 2) (ht : t = 1.5 * 3600) (hA : A = P * t) :
    P = 18 ∧ t = 5400 ∧ A = 18 * 5400 ∧ (18 * 5400 : ℝ) = 97200 := by
  subst hA hP ht; norm_num

example := kviz_tablica 18 5400 97200 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz (Ana), rešitev: iz 1/R = 5/60 je R = 12 Ω < 20 Ω.
trditev: FIZ-SS-2/elektricna-vezja#kviz-ana
besedilo: »$R = \dfrac{60}{5} = 12\,\Omega$. To je manj od $20\,\Omega$, kot mora biti pri vzporedni vezavi.« -/
theorem kviz_ana (R : ℝ) (hR : 0 < R) (h : 1 / R = 1 / 20 + 1 / 30) : R = 60 / 5 ∧ (60 / 5 : ℝ) = 12 ∧ R < 20 := by
  have := (pozabljeno_obracanje R hR).2.1.mp (by rw [h]; norm_num)
  exact ⟨this, by norm_num, by rw [this]; norm_num⟩

example := kviz_ana 12 (by norm_num) (by norm_num)

/-- Kviz (Ana), napačni odgovor 0,083 = 5/60 = 1/R.
trditev: FIZ-SS-2/elektricna-vezja#kviz-ana-napaka
besedilo: »To je $\dfrac{5}{60}$, torej $\dfrac{1}{R}$.« -/
theorem kviz_ana_napaka (R : ℝ) (hR : 0 < R) (h : 1 / R = 1 / 20 + 1 / 30) :
    1 / R = 5 / 60 ∧ |(5 / 60 : ℝ) - 0.083| < 0.0005 ∧ R ≠ 5 / 60 := by
  refine ⟨by rw [h]; norm_num, by rw [abs_lt]; norm_num, ?_⟩
  rw [(kviz_ana R hR h).1]; norm_num

example := kviz_ana_napaka 12 (by norm_num) (by norm_num)

/-- Kviz (mešana vezava 12 V, 4 Ω, 6 Ω ∥ 12 Ω): edina rešitev in vmesni koraki.
trditev: FIZ-SS-2/elektricna-vezja#kviz-mesana
besedilo: »Vzporedni del: $\dfrac{6 \cdot 12}{18} = 4\,\Omega$, skupaj $8\,\Omega$. Skupni tok $\dfrac{12}{8} = 1{,}5\,\text{A}$, $U_{AB} = 1{,}5 \cdot 4 = 6\,\text{V}$, tok skozi $12\,\Omega$ je $\dfrac{6}{12} = 0{,}5\,\text{A}$.« -/
theorem kviz_mesana (I U₁ U I₂ I₃ : ℝ) :
    (Mesano 12 I U₁ U I₂ I₃ 4 6 12 ↔ I = 1.5 ∧ U₁ = 6 ∧ U = 6 ∧ I₂ = 1 ∧ I₃ = 0.5) ∧
      (6 * 12 / (6 + 12) : ℝ) = 6 * 12 / 18 ∧ (6 * 12 / 18 : ℝ) = 4 ∧ (4 + 4 : ℝ) = 8 ∧ (12 / 8 : ℝ) = 1.5 ∧
      (1.5 * 4 : ℝ) = 6 ∧ (6 / 12 : ℝ) = 0.5 := by
  refine ⟨?_, by norm_num⟩
  rw [mes_iff]
  constructor
  · rintro ⟨a, b, c, d, e⟩
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩; norm_num

/-- Kviz (mešana vezava), napačni odgovor 0,55: 12/(4 + 6 + 12), ni 0,5.
trditev: FIZ-SS-2/elektricna-vezja#kviz-mesana-napaka
besedilo: »Vse tri upornike si seštel kot zaporedne.« -/
theorem kviz_mesana_napaka : |(12 / (4 + 6 + 12) : ℝ) - 0.55| < 0.005 ∧ (12 / (4 + 6 + 12) : ℝ) ≠ 0.5 := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num⟩

/-- Kviz (dva vira 9 V, 4 V; 1 Ω, 2 Ω, 3 Ω): enačbe, izražava, 5,5·I₃ = 11 in edina rešitev (3, −1, 2); moč vira 4 V je
4·I₂ < 0 (prejema energijo).
trditev: FIZ-SS-2/elektricna-vezja#kviz-dva-vira
besedilo: »Enačbe: vozlišče A $I_1 + I_2 = I_3$, leva zanka $9 - 1 \cdot I_1 - 3\,I_3 = 0$, desna zanka $4 - 2\,I_2 - 3\,I_3 = 0$. Od tod $I_1 = 9 - 3\,I_3$, $I_2 = 2 - 1{,}5\,I_3$ in enačba $5{,}5\,I_3 = 11$, torej $I_3 = 2\,\text{A}$. Tedaj je $I_1 = 3\,\text{A}$ in $I_2 = -1\,\text{A}$: skozi vir $4\,\text{V}$ teče tok v nasprotni smeri od puščice, zato ta vir energijo prejema (polni se).« -/
theorem kviz_dva_vira (I₁ I₂ I₃ : ℝ) :
    (DvaVira 9 4 1 2 3 I₁ I₂ I₃ ↔ I₁ + I₂ = I₃ ∧ 9 - 1 * I₁ - 3 * I₃ = 0 ∧ 4 - 2 * I₂ - 3 * I₃ = 0) ∧
    (9 - 1 * I₁ - 3 * I₃ = 0 ↔ I₁ = 9 - 3 * I₃) ∧ (4 - 2 * I₂ - 3 * I₃ = 0 ↔ I₂ = 2 - 1.5 * I₃) ∧
    (9 - 3 * I₃ + (2 - 1.5 * I₃) = I₃ ↔ 5.5 * I₃ = 11) ∧ (5.5 * I₃ = 11 ↔ I₃ = 2) ∧
    (DvaVira 9 4 1 2 3 I₁ I₂ I₃ ↔ I₁ = 3 ∧ I₂ = -1 ∧ I₃ = 2) ∧ (4 * (-1) : ℝ) < 0 := by
  rw [dva_iff]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, by norm_num⟩
  · rintro ⟨a, b, c⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨a, b, c⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  iterate 8 (intro h; linarith)
  · rintro ⟨a, b, c⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Kviz (dva vira), napačni odgovor 2,25: le leva zanka, 9/(1 + 3), ni 2.
trditev: FIZ-SS-2/elektricna-vezja#kviz-dva-vira-leva
besedilo: »Upošteval si le levo zanko, kot da desne veje ni: $\dfrac{9}{1 + 3}$.« -/
theorem kviz_dva_vira_leva (I : ℝ) : (Zanka [9] [1 * I, 3 * I] ↔ I = 9 / (1 + 3)) ∧ (9 / (1 + 3) : ℝ) = 2.25 ∧
    (2.25 : ℝ) ≠ 2 := by
  simp only [Zanka, List.sum_cons, List.sum_nil, add_zero]
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num⟩

/-- Kviz (dva vira), napačni odgovor 1,67: zunanja zanka brez srednje veje, (9 − 4)/(1 + 2), ni 2.
trditev: FIZ-SS-2/elektricna-vezja#kviz-dva-vira-zunanja
besedilo: »To je tok okoli zunanje zanke, kot da srednje veje ni: $\dfrac{9 - 4}{1 + 2}$.« -/
theorem kviz_dva_vira_zunanja (I : ℝ) : (Zanka [9, -4] [1 * I, 2 * I] ↔ I = (9 - 4) / (1 + 2)) ∧
    |((9 - 4) / (1 + 2) : ℝ) - 1.67| < 0.005 ∧ ((9 - 4) / (1 + 2) : ℝ) ≠ 2 := by
  simp only [Zanka, List.sum_cons, List.sum_nil, add_zero]
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by rw [abs_lt]; norm_num, by norm_num⟩

end Evklid.Lekcije.FIZ_SS_2.ElektricnaVezja
