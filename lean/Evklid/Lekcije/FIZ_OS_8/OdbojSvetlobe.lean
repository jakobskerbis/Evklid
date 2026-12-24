/-
vir: content/lessons/FIZ-OS-8/odboj-svetlobe.md
sha256: 7f59dab58484ec0371087bc5454492715d3e0e2a6701ebf08fa13198787a5f3b
Model: ravno zrcalo ima enotsko pravokotnico n, žarek s smerjo v (proti zrcalu: v·n ≤ 0) se odbije v smer
v − 2(v·n)n: komponenta vzdolž pravokotnice se obrne, komponenta ob zrcalu ostane. Iz tega je izpeljan odbojni zakon. Vpadni kot
α je med −v in n, odbojni β med odbito smerjo in n, φ med −v in odbito smerjo, γ = 90° − α je kot z zrcalom (koti so v
radianih, stopinja je st = π/180). V navpični ravnini je zrcalo premica x = 0, točka na višini u in razdalji a > 0
pred njim je (a, u); žarek od nje se odbije na višini y v oko (b, o), kadar sta kota z vodoravno pravokotnico
enaka. Slika točke (a, u) je (−a, u): dokazano je, da gre skoznjo podaljšek vsakega odbitega žarka. Človek je navpična
daljica od 0 do h, oko je na višini o. Dolžine so v enoti naloge (m, cm).
Ni v Leanu: da se resnična svetloba odbija po tem zakonu (meritve v tabeli), razpršeni odboj in vidnost papirja, zamenjava
leve in desne strani (dogovor o poimenovanju), navidezna velikost zrcala in slike, slika v žlici, zgodbe, simulacija,
risba, nakupni nasvet; zakaj oko podaljša žarek naravnost.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_8.OdbojSvetlobe

open Real InnerProductGeometry

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Stopinja v radianih. -/
noncomputable def st : ℝ := π / 180

/-- Smer odbitega žarka pri zrcalu z enotsko pravokotnico n. -/
noncomputable def odbij (n v : V) : V := v - (2 * inner ℝ v n) • n

/-- Odboj žarka s smerjo v na zrcalu s pravokotnico n: vpadni kot α, odbojni kot β, kot φ med žarkoma, kot γ z zrcalom. -/
structure Odboj (n v : V) (α β φ γ : ℝ) : Prop where
  enotska : ‖n‖ = 1
  v_ne : v ≠ 0
  proti : inner ℝ v n ≤ 0
  vpadni : α = angle (-v) n
  odbojni : β = angle (odbij n v) n
  med : φ = angle (-v) (odbij n v)
  zrcalo : γ = π / 2 - α

/-- pomozno -/
theorem inner_odbij (n v : V) (hn : ‖n‖ = 1) : inner ℝ (odbij n v) n = -inner ℝ v n := by
  unfold odbij
  rw [inner_sub_left, real_inner_smul_left, real_inner_self_eq_norm_sq, hn]
  ring

/-- pomozno -/
theorem norm_odbij (n v : V) (hn : ‖n‖ = 1) : ‖odbij n v‖ = ‖v‖ := by
  have : ‖odbij n v‖ ^ 2 = ‖v‖ ^ 2 := by
    unfold odbij
    rw [norm_sub_sq_real, real_inner_smul_right, norm_smul, hn, mul_one, Real.norm_eq_abs, sq_abs]
    ring
  exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp this

/-- pomozno -/
theorem kota_enaka (n v : V) (hn : ‖n‖ = 1) : angle (odbij n v) n = angle (-v) n := by
  unfold angle
  rw [inner_odbij n v hn, norm_odbij n v hn, inner_neg_left, norm_neg]

/-- pomozno -/
theorem vpadni_le (n v : V) (h : inner ℝ v n ≤ 0) : angle (-v) n ≤ π / 2 := by
  unfold angle
  rw [arccos_le_pi_div_two, inner_neg_left]
  exact div_nonneg (by linarith) (by positivity)

/-- pomozno -/
theorem med_zarkoma (n v : V) (hn : ‖n‖ = 1) (hv : v ≠ 0) (h : inner ℝ v n ≤ 0) :
    angle (-v) (odbij n v) = 2 * angle (-v) n := by
  have hv' : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr hv
  refine injOn_cos ⟨angle_nonneg _ _, angle_le_pi _ _⟩
    ⟨by linarith [angle_nonneg (-v) n], by linarith [vpadni_le n v h]⟩ ?_
  rw [cos_two_mul, cos_angle, cos_angle, norm_neg, norm_odbij n v hn, hn, inner_neg_left, inner_neg_left]
  have : inner ℝ v (odbij n v) = ‖v‖ ^ 2 - 2 * inner ℝ v n ^ 2 := by
    unfold odbij
    rw [inner_sub_right, real_inner_smul_right, real_inner_self_eq_norm_sq]
    ring
  rw [this]
  field_simp
  ring

/-- Vse zveze med koti odboja.
pomozno -/
theorem Odboj.koti {n v : V} {α β φ γ : ℝ} (h : Odboj n v α β φ γ) :
    β = α ∧ φ = α + β ∧ γ = π / 2 - α ∧ 0 ≤ α ∧ α ≤ π / 2 := by
  have e : β = α := by rw [h.odbojni, h.vpadni]; exact kota_enaka n v h.enotska
  refine ⟨e, ?_, h.zrcalo, by rw [h.vpadni]; exact angle_nonneg _ _, by rw [h.vpadni]; exact vpadni_le n v h.proti⟩
  rw [e, h.med, h.vpadni, med_zarkoma n v h.enotska h.v_ne h.proti]
  ring

/-- Smer žarka v ravnini ℂ, ki pade na zrcalo s pravokotnico 1 pod kotom θ. -/
noncomputable def smer (θ : ℝ) : ℂ := -(Complex.cos θ + Complex.sin θ * Complex.I)

/-- Odboj pod vsakim kotom θ od 0° do 90° obstaja (za primere izpolnljivosti).
pomozno -/
theorem zgled (θ : ℝ) (h₀ : 0 ≤ θ) (h₁ : θ ≤ π / 2) : Odboj (1 : ℂ) (smer θ) θ θ (θ + θ) (π / 2 - θ) := by
  have hp := pi_pos
  have hn : ‖(1 : ℂ)‖ = 1 := norm_one
  have hne : Complex.cos θ + Complex.sin θ * Complex.I ≠ 0 := by
    rw [← Complex.exp_mul_I]; exact Complex.exp_ne_zero _
  have hv : smer θ ≠ 0 := neg_ne_zero.mpr hne
  have ha : θ = angle (-smer θ) 1 := by
    rw [smer, neg_neg, Complex.angle_eq_abs_arg hne one_ne_zero, div_one,
      Complex.arg_cos_add_sin_mul_I ⟨by linarith, by linarith⟩, abs_of_nonneg h₀]
  have hi : inner ℝ (smer θ) (1 : ℂ) ≤ 0 := by
    by_contra hc
    have : π / 2 < angle (-smer θ) 1 := by
      unfold angle
      rw [← not_le, arccos_le_pi_div_two, not_le, inner_neg_left]
      have := norm_pos_iff.mpr hv
      exact div_neg_of_neg_of_pos (by linarith) (by rw [norm_neg, norm_one]; linarith)
    linarith
  refine ⟨hn, hv, hi, ha, ?_, ?_, rfl⟩
  · rw [kota_enaka _ _ hn]; exact ha
  · rw [med_zarkoma _ _ hn hv hi, ← ha]; ring

/-- pomozno -/
theorem st_poz : 0 < st := by unfold st; positivity

/-- pomozno -/
theorem devetdeset : π / 2 = 90 * st := by unfold st; ring

/-- pomozno -/
theorem zgled_st (x : ℝ) (h₀ : 0 ≤ x) (h₁ : x ≤ 90) :
    Odboj (1 : ℂ) (smer (x * st)) (x * st) (x * st) (x * st + x * st) (π / 2 - x * st) :=
  zgled _ (mul_nonneg h₀ st_poz.le) (by rw [devetdeset]; exact mul_le_mul_of_nonneg_right h₁ st_poz.le)

/-! ## Odbojni zakon -/

/-- Odbojni zakon, 1. del: iz obrata pravokotne komponente smeri sledi β = α.
trditev: FIZ-OS-8/odboj-svetlobe#odbojni-zakon
besedilo: »Odbojni kot je enak vpadnemu: $\beta = \alpha$.« -/
theorem odbojni_zakon (n v : V) (α β : ℝ) (hn : ‖n‖ = 1) (hα : α = angle (-v) n) (hβ : β = angle (odbij n v) n) :
    β = α := by rw [hα, hβ, kota_enaka n v hn]

example := odbojni_zakon (1 : ℂ) (smer 1) _ _ norm_one rfl rfl

/-- Odbojni zakon, 2. del: odbita smer je v ravnini, ki jo napenjata vpadni žarek in vpadna pravokotnica.
trditev: FIZ-OS-8/odboj-svetlobe#ista-ravnina
besedilo: »Vpadni žarek, odbiti žarek in vpadna pravokotnica ležijo v isti ravnini.« -/
theorem ista_ravnina (n v : V) : odbij n v ∈ Submodule.span ℝ {v, n} := by
  rw [Submodule.mem_span_pair]
  exact ⟨1, -(2 * inner ℝ v n), by unfold odbij; rw [one_smul, neg_smul, sub_eq_add_neg]⟩

/-- Premisli: pri α = 0° je β = 0° in odbita smer je nasprotna vpadni (nazaj po isti poti).
trditev: FIZ-OS-8/odboj-svetlobe#pravokotno
besedilo: »Nazaj vase, po isti poti. Ker je $\alpha = 0^\circ$, je tudi $\beta = 0^\circ$: odbiti žarek leži kar na vpadni pravokotnici.« -/
theorem pravokotno (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hα : α = 0) :
    β = 0 ∧ odbij n v = -v ∧ ∃ c : ℝ, 0 < c ∧ odbij n v = c • n := by
  have h0 : angle (-v) n = 0 := by rw [← h.vpadni, hα]
  obtain ⟨-, r, hr, hn⟩ := angle_eq_zero_iff.mp h0
  have hv : v = -((1 / r) • n) := by
    rw [hn, smul_smul, one_div_mul_cancel hr.ne', one_smul, neg_neg]
  have hi : inner ℝ v n = -(1 / r) := by
    nth_rewrite 1 [hv]
    rw [inner_neg_left, real_inner_smul_left, real_inner_self_eq_norm_sq, h.enotska]
    ring
  have ho : odbij n v = (1 / r) • n := by
    unfold odbij
    rw [hi]
    nth_rewrite 1 [hv]
    module
  refine ⟨by rw [h.koti.1, hα], ?_, 1 / r, by positivity, ho⟩
  calc odbij n v = (1 / r) • n := ho
    _ = -v := by rw [hv, neg_neg]

example := pravokotno (1 : ℂ) (smer 0) 0 0 (0 + 0) (π / 2 - 0) (zgled 0 le_rfl (by positivity)) rfl

/-! ## Slika v ravnem zrcalu -/

/-- Žarek od točke (a, u) se na zrcalu x = 0 odbije na višini y in pride v oko (b, o): kota z vodoravno pravokotnico
sta enaka (na nasprotnih straneh). -/
def Pot (a u b o y : ℝ) : Prop := arctan ((y - u) / a) = arctan ((o - y) / b)

/-- Slika točke v zrcalu x = 0. -/
def slika (p : ℝ × ℝ) : ℝ × ℝ := (-p.1, p.2)

/-- Višina premice skozi oko (b, o) in točko odboja (0, y) pri vodoravni koordinati x. -/
noncomputable def podaljsek (b o y x : ℝ) : ℝ := y + (o - y) / b * x

/-- pomozno -/
theorem skozi_sliko {a u b o y : ℝ} (ha : 0 < a) (h : Pot a u b o y) : podaljsek b o y (slika (a, u)).1 = (slika (a, u)).2 := by
  have e := arctan_injective h
  unfold podaljsek slika
  rw [← e]
  field_simp
  ring

/-- Podaljški odbitih žarkov do vseh očes (b, o) gredo skozi isto točko za zrcalom, enako oddaljeno kot predmet; dve
različni smeri imata le to skupno točko.
trditev: FIZ-OS-8/odboj-svetlobe#podaljski
besedilo: »Vsi podaljški se sekajo v eni točki, ki je **za zrcalom, enako daleč, kot je nos pred njim« -/
theorem podaljski (a u : ℝ) (ha : 0 < a) :
    (∀ b o y, 0 < b → Pot a u b o y → podaljsek b o y (-a) = u) ∧
    (∀ b o y b' o' y' x, Pot a u b o y → Pot a u b' o' y' → (o - y) / b ≠ (o' - y') / b' →
      podaljsek b o y x = podaljsek b' o' y' x → x = -a) := by
  refine ⟨fun b o y _ h => skozi_sliko ha h, fun b o y b' o' y' x h h' hne he => ?_⟩
  have h1 : podaljsek b o y (-a) = u := skozi_sliko ha h
  have h2 : podaljsek b' o' y' (-a) = u := skozi_sliko ha h'
  unfold podaljsek at *
  have : ((o - y) / b - (o' - y') / b') * (x + a) = 0 := by linarith
  linarith [(mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hne)]

example := (podaljski 1 0 (by norm_num)).2 1 2 1 1 4 2 (-1) (by norm_num [Pot]) (by norm_num [Pot]) (by norm_num)
  (by norm_num [podaljsek])

/-- Slika je enako velika: razdalja slik dveh točk je enaka razdalji točk.
trditev: FIZ-OS-8/odboj-svetlobe#enako-velika
besedilo: »**enako velika** kot predmet;« -/
theorem enako_velika (p q : ℝ × ℝ) :
    √(((slika p).1 - (slika q).1) ^ 2 + ((slika p).2 - (slika q).2) ^ 2) = √((p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2) := by
  unfold slika; congr 1; ring

/-- Slika točke pred zrcalom (a > 0) je na drugi strani (negativna koordinata), na isti razdalji od zrcala.
trditev: FIZ-OS-8/odboj-svetlobe#enako-oddaljena
besedilo: »**enako oddaljena** od zrcala kot predmet, le na drugi strani;« -/
theorem enako_oddaljena (a u : ℝ) (ha : 0 < a) : |(slika (a, u)).1| = |a| ∧ (slika (a, u)).1 < 0 := by
  unfold slika
  exact ⟨abs_neg a, by change -a < 0; linarith⟩

example := enako_oddaljena 1.5 1.6 (by norm_num)

/-! ## Koliko zrcala potrebuješ -/

/-- Točka odboja je na sredini med višino točke in očesa, ko sta obe v isti razdalji a > 0 od zrcala.
pomozno -/
theorem sredina {a u o y : ℝ} (ha : 0 < a) : Pot a u a o y ↔ y = (u + o) / 2 := by
  unfold Pot
  rw [arctan_injective.eq_iff, div_left_inj₀ ha.ne']
  constructor <;> intro h <;> linarith

/-- Človek višine h z očmi na višini o v razdalji a vidi vse telo v zrcalu od višine s do t. -/
def VidiVse (a h o s t : ℝ) : Prop := ∀ u, 0 ≤ u → u ≤ h → ∀ y, Pot a u a o y → s ≤ y ∧ y ≤ t

/-- pomozno -/
theorem vidi_vse {a h o s t : ℝ} (ha : 0 < a) (hh : 0 ≤ h) : VidiVse a h o s t ↔ s ≤ o / 2 ∧ (o + h) / 2 ≤ t := by
  constructor
  · intro H
    have h1 := H 0 le_rfl hh ((0 + o) / 2) ((sredina ha).mpr rfl)
    have h2 := H h hh le_rfl ((h + o) / 2) ((sredina ha).mpr rfl)
    constructor <;> linarith [h1.1, h2.2]
  · rintro ⟨h1, h2⟩ u hu hu' y hy
    rw [(sredina ha).mp hy]
    constructor <;> linarith

/-- Žarek od stopal (višina 0) pride v oko (višina o) natanko tedaj, ko se odbije na polovici višine oči.
trditev: FIZ-OS-8/odboj-svetlobe#polovica-visine
besedilo: »Ker sta vpadni in odbojni kot enaka, se žarek odbije v točki, ki je natanko na polovici višine med tlemi in očmi.« -/
theorem polovica_visine (a o y : ℝ) (ha : 0 < a) : Pot a 0 a o y ↔ y = o / 2 := by
  rw [sredina ha, zero_add]

example := polovica_visine 100 152 76 (by norm_num)

/-- Žarek od temena h se odbije na polovici med očmi o in temenom; razdalja točk odboja je h/2; vsako zrcalo od s do t, v
katerem se človek vidi ves, je visoko vsaj h/2, in zrcalo te višine zadošča.
trditev: FIZ-OS-8/odboj-svetlobe#polovica-telesa
besedilo: »Žarek od temena se odbije na polovici med očmi in temenom. Razdalja med tema točkama je polovica Majine višine. Zrcalo mora segati od ene točke do druge, torej mora biti visoko vsaj **polovico višine telesa**.« -/
theorem polovica_telesa (a h o y y' : ℝ) (ha : 0 < a) (hh : 0 ≤ h) (h₁ : Pot a 0 a o y) (h₂ : Pot a h a o y') :
    y' = (o + h) / 2 ∧ y' - y = h / 2 ∧ (∀ s t, VidiVse a h o s t → s ≤ y ∧ y' ≤ t ∧ h / 2 ≤ t - s) ∧
    VidiVse a h o y y' := by
  have e1 := (sredina ha).mp h₁
  have e2 := (sredina ha).mp h₂
  refine ⟨by linarith, by linarith, fun s t H => ?_, (vidi_vse ha hh).mpr ⟨by linarith, by linarith⟩⟩
  have := (vidi_vse ha hh).mp H
  refine ⟨?_, ?_, ?_⟩ <;> linarith [this.1, this.2]

example := polovica_telesa 100 164 152 76 158 (by norm_num) (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))
  ((sredina (by norm_num)).mpr (by norm_num))

/-- Premisli: pri dvakratni razdalji 2a sta točki odboja na istih višinah.
trditev: FIZ-OS-8/odboj-svetlobe#dvakrat-dlje
besedilo: »Ne. Žarek od stopal se še vedno odbije na polovici višine oči, žarek od temena pa na polovici med očmi in temenom. Razdalja do zrcala teh dveh višin ne spremeni.« -/
theorem dvakrat_dlje (a h o y : ℝ) (ha : 0 < a) :
    (Pot (2 * a) 0 (2 * a) o y ↔ y = o / 2) ∧ (Pot (2 * a) h (2 * a) o y ↔ y = (o + h) / 2) ∧
    (Pot (2 * a) 0 (2 * a) o y ↔ Pot a 0 a o y) ∧ (Pot (2 * a) h (2 * a) o y ↔ Pot a h a o y) := by
  have h2 : 0 < 2 * a := by linarith
  rw [sredina h2, sredina h2, sredina ha, sredina ha, zero_add, add_comm h o]
  exact ⟨Iff.rfl, Iff.rfl, Iff.rfl, Iff.rfl⟩

example := dvakrat_dlje 100 164 152 76 (by norm_num)

/-! ## Primer 1: žaromet -/

/-- Primer 1, obrazca.
trditev: FIZ-OS-8/odboj-svetlobe#formula-1
besedilo: »Odbojni zakon: $\beta = \alpha$; kot med žarkoma: $\varphi = \alpha + \beta$« -/
theorem formula_1 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) : β = α ∧ φ = α + β := ⟨h.koti.1, h.koti.2.1⟩

example := formula_1 (1 : ℂ) (smer (30 * st)) _ _ _ _ (zgled_st 30 (by norm_num) (by norm_num))

/-- Primer 1, 1. korak.
trditev: FIZ-OS-8/odboj-svetlobe#zaromet-1
besedilo: »Po odbojnem zakonu je $\beta = \alpha = 30^\circ$.« -/
theorem zaromet_1 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hα : α = 30 * st) : β = α ∧ α = 30 * st :=
  ⟨h.koti.1, hα⟩

example := zaromet_1 (1 : ℂ) (smer (30 * st)) _ _ _ _ (zgled_st 30 (by norm_num) (by norm_num)) rfl

/-- Primer 1, 2. korak.
trditev: FIZ-OS-8/odboj-svetlobe#zaromet-2
besedilo: »Žarka ležita na nasprotnih straneh vpadne pravokotnice, zato kota seštejemo: $\varphi = 30^\circ + 30^\circ = 60^\circ$.« -/
theorem zaromet_2 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hα : α = 30 * st) :
    φ = 30 * st + 30 * st ∧ φ = 60 * st := by
  have := h.koti
  constructor <;> linarith [this.1, this.2.1]

example := zaromet_2 (1 : ℂ) (smer (30 * st)) _ _ _ _ (zgled_st 30 (by norm_num) (by norm_num)) rfl

/-- Primer 1, odgovor.
trditev: FIZ-OS-8/odboj-svetlobe#zaromet-3
besedilo: »Odgovor: odbojni kot je $30^\circ$, vpadni in odbiti žarek oklepata $60^\circ$.« -/
theorem zaromet_3 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hα : α = 30 * st) : β = 30 * st ∧ φ = 60 * st := by
  have := h.koti
  constructor <;> linarith [this.1, this.2.1]

example := zaromet_3 (1 : ℂ) (smer (30 * st)) _ _ _ _ (zgled_st 30 (by norm_num) (by norm_num)) rfl

/-! ## Primer 2: kitarist -/

/-- Razdalja od točke (a, u) do njene slike. -/
noncomputable def doSlike (a u : ℝ) : ℝ := √((a - (slika (a, u)).1) ^ 2 + (u - (slika (a, u)).2) ^ 2)

/-- pomozno -/
theorem do_slike {a : ℝ} (ha : 0 ≤ a) (u : ℝ) : doSlike a u = 2 * a := by
  unfold doSlike slika
  have : (a - -a) ^ 2 + (u - u) ^ 2 = (2 * a) ^ 2 := by ring
  change √((a - -a) ^ 2 + (u - u) ^ 2) = 2 * a
  rw [this, sqrt_sq (by linarith)]

/-- Primer 2, obrazec: d = 2a.
trditev: FIZ-OS-8/odboj-svetlobe#formula-2
besedilo: »Slika je enako daleč za zrcalom kot predmet pred njim, zato $d = 2 \cdot a$« -/
theorem formula_2 (a u d : ℝ) (ha : 0 < a) (hd : d = doSlike a u) : |(slika (a, u)).1| = a ∧ d = 2 * a :=
  ⟨by rw [(enako_oddaljena a u ha).1, abs_of_pos ha], by rw [hd, do_slike ha.le]⟩

example := formula_2 1.5 1.6 3 (by norm_num) (by rw [do_slike (by norm_num)]; norm_num)

/-- Primer 2, 1. korak.
trditev: FIZ-OS-8/odboj-svetlobe#kitarist-1
besedilo: »Kitarist je $1{,}5\,\text{m}$ pred zrcalom, slika $1{,}5\,\text{m}$ za njim: $d_1 = 2 \cdot 1{,}5\,\text{m} = 3\,\text{m}$.« -/
theorem kitarist_1 (u : ℝ) : (slika (1.5, u)).1 = -1.5 ∧ doSlike 1.5 u = 2 * 1.5 ∧ (2 : ℝ) * 1.5 = 3 :=
  ⟨rfl, do_slike (by norm_num) u, by norm_num⟩

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/odboj-svetlobe#kitarist-2
besedilo: »Po premiku je do zrcala $a_2 = 1{,}5\,\text{m} - 0{,}5\,\text{m} = 1\,\text{m}$.« -/
theorem kitarist_2 (a₁ a₂ : ℝ) (h₁ : a₁ = 1.5) (h : a₂ = a₁ - 0.5) : a₂ = 1.5 - 0.5 ∧ a₂ = 1 := by
  subst h₁ h; norm_num

example := kitarist_2 1.5 1 rfl (by norm_num)

/-- Primer 2, 3. korak.
trditev: FIZ-OS-8/odboj-svetlobe#kitarist-3
besedilo: »Tudi slika je zdaj le $1\,\text{m}$ za zrcalom, zato $d_2 = 2 \cdot 1\,\text{m} = 2\,\text{m}$.« -/
theorem kitarist_3 (u : ℝ) : (slika (1, u)).1 = -1 ∧ doSlike 1 u = 2 * 1 ∧ (2 : ℝ) * 1 = 2 :=
  ⟨rfl, do_slike (by norm_num) u, by norm_num⟩

/-- Primer 2, odgovor: premik za x proti zrcalu razdaljo do slike zmanjša za 2x; pri 0,5 m za 1 m, od tega slika 0,5 m.
trditev: FIZ-OS-8/odboj-svetlobe#kitarist-4
besedilo: »Odgovor: najprej vidi sliko $3\,\text{m}$ od sebe, po premiku $2\,\text{m}$. Sam se je premaknil za $0{,}5\,\text{m}$, razdalja do slike pa se je zmanjšala za $1\,\text{m}$, ker se mu je slika približala.« -/
theorem kitarist_4 (u : ℝ) : doSlike 1.5 u = 3 ∧ doSlike (1.5 - 0.5) u = 2 ∧
    doSlike 1.5 u - doSlike (1.5 - 0.5) u = 1 ∧ (slika (1.5 - 0.5, u)).1 - (slika (1.5, u)).1 = 0.5 := by
  rw [do_slike (by norm_num), do_slike (by norm_num)]
  norm_num [slika]

/-! ## Primer 3: Majino zrcalo -/

/-- Primer 3, obrazec: robova najnižjega zrcala za višino h in oči o; višina zrcala je h/2.
trditev: FIZ-OS-8/odboj-svetlobe#formula-3
besedilo: »Spodnji rob je na polovici višine oči, zgornji na polovici med očmi in temenom; $z = t - s = \dfrac{h}{2}$« -/
theorem formula_3 (a h o s t z : ℝ) (ha : 0 < a) (hs : Pot a 0 a o s) (ht : Pot a h a o t) (hz : z = t - s) :
    s = o / 2 ∧ t = (o + h) / 2 ∧ z = h / 2 := by
  have e1 := (sredina ha).mp hs
  have e2 := (sredina ha).mp ht
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := formula_3 100 164 152 76 158 82 (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))
  ((sredina (by norm_num)).mpr (by norm_num)) (by norm_num)

/-- Primer 3, 1. korak.
trditev: FIZ-OS-8/odboj-svetlobe#maja-1
besedilo: »Oči so na višini $h_o = 164\,\text{cm} - 12\,\text{cm} = 152\,\text{cm}$.« -/
theorem maja_1 (o : ℝ) (h : o + 12 = 164) : o = 164 - 12 ∧ o = 152 := by constructor <;> linarith

example := maja_1 152 (by norm_num)

/-- Primer 3, 2. korak: za vsako razdaljo a > 0.
trditev: FIZ-OS-8/odboj-svetlobe#maja-2
besedilo: »Žarek od stopal se odbije na polovici višine oči: $s = \dfrac{152\,\text{cm}}{2} = 76\,\text{cm}$.« -/
theorem maja_2 (a s : ℝ) (ha : 0 < a) (hs : Pot a 0 a 152 s) : s = 152 / 2 ∧ s = 76 := by
  have := (sredina ha).mp hs
  constructor <;> linarith

example := maja_2 100 76 (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))

/-- Primer 3, 3. korak.
trditev: FIZ-OS-8/odboj-svetlobe#maja-3
besedilo: »Žarek od temena se odbije na polovici med očmi in temenom: $t = 152\,\text{cm} + \dfrac{12\,\text{cm}}{2} = 158\,\text{cm}$.« -/
theorem maja_3 (a t : ℝ) (ha : 0 < a) (ht : Pot a 164 a 152 t) : t = 152 + 12 / 2 ∧ t = 158 := by
  have := (sredina ha).mp ht
  constructor <;> linarith

example := maja_3 100 158 (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))

/-- Primer 3, 4. korak.
trditev: FIZ-OS-8/odboj-svetlobe#maja-4
besedilo: »Višina zrcala: $z = 158\,\text{cm} - 76\,\text{cm} = 82\,\text{cm}$, kar je res polovica od $164\,\text{cm}$.« -/
theorem maja_4 : (158 : ℝ) - 76 = 82 ∧ (82 : ℝ) = 164 / 2 := by norm_num

/-- Primer 3, odgovor: v zrcalu od 76 do 158 cm se Maja vidi vsa, vsako tako zrcalo je visoko vsaj 82 cm; 90-centimetrsko
je dovolj visoko pri pravi legi (npr. od 70 cm), pri napačni (npr. od 80 cm) pa ne.
trditev: FIZ-OS-8/odboj-svetlobe#maja-5
besedilo: »Odgovor: zadošča zrcalo, visoko $82\,\text{cm}$, s spodnjim robom $76\,\text{cm}$ in zgornjim robom $158\,\text{cm}$ nad tlemi. Cenejše zrcalo ($90\,\text{cm}$) je dovolj visoko, le pravilno ga mora obesiti.« -/
theorem maja_5 (a : ℝ) (ha : 0 < a) : VidiVse a 164 152 76 158 ∧ (∀ s t, VidiVse a 164 152 s t → 82 ≤ t - s) ∧
    VidiVse a 164 152 70 (70 + 90) ∧ ¬ VidiVse a 164 152 80 (80 + 90) := by
  have key := fun s t => vidi_vse (h := 164) (o := 152) (s := s) (t := t) ha (by norm_num)
  refine ⟨(key _ _).mpr (by norm_num), fun s t h => ?_, (key _ _).mpr (by norm_num), fun h => ?_⟩
  · have := (key _ _).mp h
    linarith [this.1, this.2]
  · have := (key _ _).mp h
    norm_num at this

example := (maja_5 100 (by norm_num)).2.1 76 158 (maja_5 100 (by norm_num)).1

/-! ## Primer 4: laserski žarek -/

/-- Primer 4, obrazci.
trditev: FIZ-OS-8/odboj-svetlobe#formula-4
besedilo: »$\beta = \alpha$, zato $\alpha = \dfrac{\varphi}{2}$; pravokotnica z zrcalom oklepa $90^\circ$, zato $\gamma = 90^\circ - \alpha$« -/
theorem formula_4 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) :
    β = α ∧ α = φ / 2 ∧ γ = 90 * st - α := by
  have := h.koti
  rw [devetdeset] at this
  refine ⟨this.1, ?_, this.2.2.1⟩
  linarith [this.1, this.2.1]

example := formula_4 (1 : ℂ) (smer (55 * st)) _ _ _ _ (zgled_st 55 (by norm_num) (by norm_num))

/-- Primer 4, 1. korak: pravokotnica z vsakim žarkom oklepa polovico kota med žarkoma.
trditev: FIZ-OS-8/odboj-svetlobe#laser-1
besedilo: »Ker je $\beta = \alpha$, vpadna pravokotnica razpolovi kot med žarkoma.« -/
theorem laser_1 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) : α = φ / 2 ∧ β = φ / 2 := by
  have := h.koti
  constructor <;> linarith [this.1, this.2.1]

example := laser_1 (1 : ℂ) (smer (55 * st)) _ _ _ _ (zgled_st 55 (by norm_num) (by norm_num))

/-- Primer 4, 2. korak.
trditev: FIZ-OS-8/odboj-svetlobe#laser-2
besedilo: »Vpadni kot je torej polovica kota $\varphi$. Kot z zrcalom dopolni vpadni kot do $90^\circ$.« -/
theorem laser_2 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) : α = φ / 2 ∧ α + γ = 90 * st := by
  have := formula_4 n v α β φ γ h
  exact ⟨this.2.1, by linarith [this.2.2]⟩

example := laser_2 (1 : ℂ) (smer (55 * st)) _ _ _ _ (zgled_st 55 (by norm_num) (by norm_num))

/-- Primer 4: φ = 110° da α = 55° in γ = 35°.
trditev: FIZ-OS-8/odboj-svetlobe#laser-3
besedilo: »$\alpha = \dfrac{110^\circ}{2} = 55^\circ$ in $\gamma = 90^\circ - 55^\circ = 35^\circ$.« -/
theorem laser_3 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hφ : φ = 110 * st) :
    α = 110 * st / 2 ∧ α = 55 * st ∧ γ = 90 * st - 55 * st ∧ γ = 35 * st := by
  have := formula_4 n v α β φ γ h
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith [this.2.1, this.2.2]

example := laser_3 (1 : ℂ) (smer (55 * st)) _ _ _ _ (zgled_st 55 (by norm_num) (by norm_num)) (by ring)

/-! ## Pogoste napake -/

/-- Kot z zrcalom 25° da vpadni in odbojni kot 65° (ne 25°).
trditev: FIZ-OS-8/odboj-svetlobe#kot-od-zrcala
besedilo: »Kota merimo od vpadne pravokotnice. Če je dan kot z zrcalom, ga odštej od $90^\circ$: vpadni in odbojni kot sta $65^\circ$.« -/
theorem kot_od_zrcala (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hγ : γ = 25 * st) :
    α = 90 * st - γ ∧ α = 65 * st ∧ β = 65 * st ∧ β ≠ 25 * st := by
  have := formula_4 n v α β φ γ h
  have hp := st_poz
  have hb : β = 65 * st := by linarith [this.1, this.2.2]
  refine ⟨by linarith [this.2.2], by linarith [this.2.2], hb, fun hc => ?_⟩
  linarith

example := kot_od_zrcala (1 : ℂ) (smer (65 * st)) _ _ _ _ (zgled_st 65 (by norm_num) (by norm_num))
  (by rw [devetdeset]; ring)

/-- Slika na površini zrcala bi bila oddaljena a; v resnici je 2a, dvakrat toliko.
trditev: FIZ-OS-8/odboj-svetlobe#slika-na-povrsini
besedilo: »Potem bi bila razdalja do slike enaka razdalji do zrcala. Slika je enako daleč *za* zrcalom, zato je od tebe dvakrat dlje kot zrcalo.« -/
theorem slika_na_povrsini (a u : ℝ) (ha : 0 < a) :
    a - 0 = a ∧ doSlike a u = 2 * a ∧ doSlike a u ≠ a := by
  rw [do_slike ha.le]
  exact ⟨sub_zero a, rfl, by linarith⟩

example := slika_na_povrsini 1.5 1.6 (by norm_num)

/-- Zadošča zrcalo višine h/2 (h > 0) s spodnjim robom na o/2; je nižje od h.
trditev: FIZ-OS-8/odboj-svetlobe#pol-visine-zadosca
besedilo: »Žarek od stopal se odbije na polovici višine oči, žarek od temena na polovici med očmi in temenom. Dovolj je zrcalo s polovico tvoje višine, če je pravilno obešeno.« -/
theorem pol_visine_zadosca (a h o : ℝ) (ha : 0 < a) (hh : 0 < h) :
    (∀ y, Pot a 0 a o y ↔ y = o / 2) ∧ (∀ y, Pot a h a o y ↔ y = (o + h) / 2) ∧
    VidiVse a h o (o / 2) (o / 2 + h / 2) ∧ h / 2 < h := by
  refine ⟨fun y => by rw [sredina ha, zero_add], fun y => by rw [sredina ha, add_comm], ?_, by linarith⟩
  exact (vidi_vse ha hh.le).mpr ⟨le_rfl, by linarith⟩

example := pol_visine_zadosca 100 164 152 (by norm_num) (by norm_num)

/-- Pri vsaki razdalji a, a' sta točki odboja in vidni del telesa v danem zrcalu enaka.
trditev: FIZ-OS-8/odboj-svetlobe#stopim-nazaj
besedilo: »Točki odboja za stopala in teme ostaneta na istih višinah. Na vsaki razdalji vidiš enak del sebe.« -/
theorem stopim_nazaj (a a' h o : ℝ) (ha : 0 < a) (ha' : 0 < a') :
    (∀ y, Pot a 0 a o y ↔ Pot a' 0 a' o y) ∧ (∀ y, Pot a h a o y ↔ Pot a' h a' o y) ∧
    ∀ s t u, (∃ y, Pot a u a o y ∧ s ≤ y ∧ y ≤ t) ↔ ∃ y, Pot a' u a' o y ∧ s ≤ y ∧ y ≤ t := by
  refine ⟨fun y => ?_, fun y => ?_, fun s t u => ?_⟩ <;> simp only [sredina ha, sredina ha']

example := stopim_nazaj 100 200 164 152 (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: oba dela odbojnega zakona.
trditev: FIZ-OS-8/odboj-svetlobe#povzetek-zakon
besedilo: »Odbojni zakon: odbojni kot je enak vpadnemu, $\beta = \alpha$. Vpadni žarek, odbiti žarek in vpadna pravokotnica ležijo v isti ravnini.« -/
theorem povzetek_zakon (n v : V) (hn : ‖n‖ = 1) :
    angle (odbij n v) n = angle (-v) n ∧ odbij n v ∈ Submodule.span ℝ {v, n} :=
  ⟨kota_enaka n v hn, ista_ravnina n v⟩

example := povzetek_zakon (1 : ℂ) (smer 1) norm_one

/-- Povzetek: najmanjša višina zrcala za vse telo je h/2 pri vsaki razdalji a > 0.
trditev: FIZ-OS-8/odboj-svetlobe#povzetek-zrcalo
besedilo: »Da se vidiš ves, potrebuješ zrcalo s polovico svoje višine, ne glede na razdaljo do njega.« -/
theorem povzetek_zrcalo (h o z : ℝ) (hh : 0 ≤ h) :
    ∀ a, 0 < a → ((∃ s, VidiVse a h o s (s + z)) ↔ h / 2 ≤ z) := by
  intro a ha
  constructor
  · rintro ⟨s, hs⟩
    have := (vidi_vse ha hh).mp hs
    linarith [this.1, this.2]
  · intro hz
    exact ⟨o / 2, (vidi_vse ha hh).mpr ⟨le_rfl, by linarith⟩⟩

example := povzetek_zrcalo 164 152 90 (by norm_num) 100 (by norm_num)

/-! ## Drugače -/

/-- Zgodba: pevkina usta (a, u) bobnar vidi za zrcalom na podaljšku žarka, na isti razdalji.
trditev: FIZ-OS-8/odboj-svetlobe#bobnar
besedilo: »Zato pevkina usta »vidi« tam, od koder bi svetloba prišla po ravni črti: za steno, enako daleč za zrcalom, kot so usta pred njim.« -/
theorem bobnar (a u b o y : ℝ) (ha : 0 < a) (h : Pot a u b o y) :
    podaljsek b o y (-a) = u ∧ |-a| = a := ⟨skozi_sliko ha h, by rw [abs_neg, abs_of_pos ha]⟩

example := bobnar 1 0 1 2 1 (by norm_num) (by norm_num [Pot])

/-- Koti s številkami, 2. korak: kot z zrcalom 40°.
trditev: FIZ-OS-8/odboj-svetlobe#koti-2
besedilo: »Odštej ga od $90^\circ$: $\alpha = 90^\circ - 40^\circ = 50^\circ$.« -/
theorem koti_2 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hγ : γ = 40 * st) :
    α = 90 * st - 40 * st ∧ α = 50 * st := by
  have := (formula_4 n v α β φ γ h).2.2
  constructor <;> linarith

example := koti_2 (1 : ℂ) (smer (50 * st)) _ _ _ _ (zgled_st 50 (by norm_num) (by norm_num)) (by rw [devetdeset]; ring)

/-- Koti s številkami, 3. korak.
trditev: FIZ-OS-8/odboj-svetlobe#koti-3
besedilo: »Odbojni kot je enak vpadnemu: $\beta = 50^\circ$.« -/
theorem koti_3 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hγ : γ = 40 * st) : β = α ∧ β = 50 * st := by
  have := formula_4 n v α β φ γ h
  constructor <;> linarith [this.1, this.2.2]

example := koti_3 (1 : ℂ) (smer (50 * st)) _ _ _ _ (zgled_st 50 (by norm_num) (by norm_num)) (by rw [devetdeset]; ring)

/-- Koti s številkami, 4. korak.
trditev: FIZ-OS-8/odboj-svetlobe#koti-4
besedilo: »Če naloga sprašuje po kotu med žarkoma, seštej: $50^\circ + 50^\circ = 100^\circ$.« -/
theorem koti_4 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hγ : γ = 40 * st) :
    φ = 50 * st + 50 * st ∧ φ = 100 * st := by
  have := formula_4 n v α β φ γ h
  constructor <;> linarith [this.2.1, this.2.2]

example := koti_4 (1 : ℂ) (smer (50 * st)) _ _ _ _ (zgled_st 50 (by norm_num) (by norm_num)) (by rw [devetdeset]; ring)

/-- Deček, višina oči.
trditev: FIZ-OS-8/odboj-svetlobe#decek-1
besedilo: »Višina oči: $150\,\text{cm} - 10\,\text{cm} = 140\,\text{cm}$.« -/
theorem decek_1 (o : ℝ) (h : o + 10 = 150) : o = 150 - 10 ∧ o = 140 := by constructor <;> linarith

example := decek_1 140 (by norm_num)

/-- Deček, spodnji rob.
trditev: FIZ-OS-8/odboj-svetlobe#decek-2
besedilo: »Spodnji rob zrcala je na polovici višine oči: $\dfrac{140\,\text{cm}}{2} = 70\,\text{cm}$.« -/
theorem decek_2 (a s : ℝ) (ha : 0 < a) (hs : Pot a 0 a 140 s) : s = 140 / 2 ∧ s = 70 := by
  have := (sredina ha).mp hs
  constructor <;> linarith

example := decek_2 100 70 (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))

/-- Deček, zgornji rob.
trditev: FIZ-OS-8/odboj-svetlobe#decek-3
besedilo: »Zgornji rob je na polovici med očmi in temenom: $140\,\text{cm} + \dfrac{10\,\text{cm}}{2} = 145\,\text{cm}$.« -/
theorem decek_3 (a t : ℝ) (ha : 0 < a) (ht : Pot a 150 a 140 t) : t = 140 + 10 / 2 ∧ t = 145 := by
  have := (sredina ha).mp ht
  constructor <;> linarith

example := decek_3 100 145 (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))

/-- Deček, višina zrcala.
trditev: FIZ-OS-8/odboj-svetlobe#decek-4
besedilo: »Višina zrcala: $145\,\text{cm} - 70\,\text{cm} = 75\,\text{cm}$, polovica od $150\,\text{cm}$.« -/
theorem decek_4 : (145 : ℝ) - 70 = 75 ∧ (75 : ℝ) = 150 / 2 := by norm_num

/-! ## Preveri se -/

/-- Kviz 1: razdalja do slike je dvakrat razdalja do zrcala.
trditev: FIZ-OS-8/odboj-svetlobe#kviz-1-razdalja
besedilo: »Zato je razdalja od tebe do slike dvakrat večja od razdalje do zrcala.« -/
theorem kviz_1_razdalja (a u : ℝ) (ha : 0 ≤ a) : doSlike a u = 2 * a := do_slike ha u

example := kviz_1_razdalja 1 1.6 (by norm_num)

/-- Kviz 2: 25° z zrcalom; dvojni kot 50° ni odbojni kot.
trditev: FIZ-OS-8/odboj-svetlobe#kviz-2-podvojen
besedilo: »Kota z zrcalom ne podvojimo. Odbojni kot je enak vpadnemu, ki ga najprej izračunaš iz kota z zrcalom.« -/
theorem kviz_2_podvojen (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hγ : γ = 25 * st) :
    β = α ∧ α = 90 * st - γ ∧ β ≠ 2 * γ := by
  have := kot_od_zrcala n v α β φ γ h hγ
  have hp := st_poz
  refine ⟨h.koti.1, this.1, fun hc => ?_⟩
  linarith [this.2.2.1]

example := kviz_2_podvojen (1 : ℂ) (smer (65 * st)) _ _ _ _ (zgled_st 65 (by norm_num) (by norm_num))
  (by rw [devetdeset]; ring)

/-- Kviz 2: 130° = 65° + 65° je kot med žarkoma, ne odbojni kot.
trditev: FIZ-OS-8/odboj-svetlobe#kviz-2-med
besedilo: »To je kot med vpadnim in odbitim žarkom ($65^\circ + 65^\circ$), ne odbojni kot.« -/
theorem kviz_2_med (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hγ : γ = 25 * st) :
    φ = 65 * st + 65 * st ∧ φ = 130 * st ∧ β ≠ 130 * st := by
  have h1 := kot_od_zrcala n v α β φ γ h hγ
  have h2 := h.koti.2.1
  have hp := st_poz
  refine ⟨by linarith [h1.2.1, h1.2.2.1], by linarith [h1.2.1, h1.2.2.1], fun hc => ?_⟩
  linarith [h1.2.2.1]

example := kviz_2_med (1 : ℂ) (smer (65 * st)) _ _ _ _ (zgled_st 65 (by norm_num) (by norm_num))
  (by rw [devetdeset]; ring)

/-- Kviz 2, razlaga.
trditev: FIZ-OS-8/odboj-svetlobe#kviz-2
besedilo: »Vpadni kot je $90^\circ - 25^\circ = 65^\circ$. Odbojni kot je enak vpadnemu: $\beta = 65^\circ$.« -/
theorem kviz_2 (n v : V) (α β φ γ : ℝ) (h : Odboj n v α β φ γ) (hγ : γ = 25 * st) :
    α = 90 * st - 25 * st ∧ α = 65 * st ∧ β = α ∧ β = 65 * st := by
  have h1 := kot_od_zrcala n v α β φ γ h hγ
  exact ⟨by linarith [h1.2.1], h1.2.1, h.koti.1, h1.2.2.1⟩

example := kviz_2 (1 : ℂ) (smer (65 * st)) _ _ _ _ (zgled_st 65 (by norm_num) (by norm_num))
  (by rw [devetdeset]; ring)

/-- Kviz 4: 2 m je le razdalja od zrcala (0) do slike; do Luke je še a.
trditev: FIZ-OS-8/odboj-svetlobe#luka-2
besedilo: »Luka je izračunal le razdaljo od zrcala do slike. Prišteti mora še svojo razdaljo do zrcala.« -/
theorem luka_2 (u : ℝ) : 0 - (slika (2, u)).1 = 2 ∧ doSlike 2 u = (0 - (slika (2, u)).1) + 2 ∧ doSlike 2 u ≠ 2 := by
  rw [do_slike (by norm_num)]
  norm_num [slika]

/-- Kviz 4, razlaga.
trditev: FIZ-OS-8/odboj-svetlobe#luka
besedilo: »Razdalja do slike je $2\,\text{m} + 2\,\text{m} = 4\,\text{m}$. Luka je pozabil, da je tudi sam $2\,\text{m}$ od zrcala.« -/
theorem luka (u : ℝ) : doSlike 2 u = 2 + 2 ∧ (2 : ℝ) + 2 = 4 := by
  rw [do_slike (by norm_num)]; norm_num

/-- Kviz 5: višini točk odboja; zadošča polovica višine 180 cm, 45 cm pa ne.
trditev: FIZ-OS-8/odboj-svetlobe#kviz-5-polovica
besedilo: »Žarek od stopal se odbije na polovici višine oči, žarek od temena na polovici med očmi in temenom, zato zadošča polovica višine.« -/
theorem kviz_5_polovica (a o : ℝ) (ha : 0 < a) :
    (∀ y, Pot a 0 a o y ↔ y = o / 2) ∧ (∀ y, Pot a 180 a o y ↔ y = (o + 180) / 2) ∧
    ∃ s, VidiVse a 180 o s (s + 180 / 2) := by
  refine ⟨fun y => by rw [sredina ha, zero_add], fun y => by rw [sredina ha, add_comm], ?_⟩
  exact (povzetek_zrcalo 180 o _ (by norm_num) a ha).mpr le_rfl

example := kviz_5_polovica 100 168 (by norm_num)

/-- Kviz 5: oddaljenost ne pomaga: v zrcalu 45 cm se ne vidi ves pri nobeni razdalji, vidni del telesa je enak.
trditev: FIZ-OS-8/odboj-svetlobe#kviz-5-oddaljenost
besedilo: »Oddaljenost ne pomaga: točki odboja ostaneta na istih višinah, zato na vsaki razdalji vidi enak del sebe.« -/
theorem kviz_5_oddaljenost (a a' o : ℝ) (ha : 0 < a) (ha' : 0 < a') :
    (¬ ∃ s, VidiVse a 180 o s (s + 45)) ∧
    ∀ s t u, (∃ y, Pot a u a o y ∧ s ≤ y ∧ y ≤ t) ↔ ∃ y, Pot a' u a' o y ∧ s ≤ y ∧ y ≤ t := by
  refine ⟨?_, (stopim_nazaj a a' 180 o ha ha').2.2⟩
  rw [povzetek_zrcalo 180 o 45 (by norm_num) a ha]
  norm_num

example := kviz_5_oddaljenost 100 1000 168 (by norm_num) (by norm_num)

/-- Kviz 5, razlaga: višina z zadošča natanko pri z ≥ 90 cm, za vsako razdaljo.
trditev: FIZ-OS-8/odboj-svetlobe#kviz-5
besedilo: »Najnižje zrcalo je polovica višine: $\dfrac{180\,\text{cm}}{2} = 90\,\text{cm}$, ne glede na to, kako daleč stoji.« -/
theorem kviz_5 (o z : ℝ) : (180 : ℝ) / 2 = 90 ∧ ∀ a, 0 < a → ((∃ s, VidiVse a 180 o s (s + z)) ↔ 90 ≤ z) := by
  refine ⟨by norm_num, fun a ha => ?_⟩
  rw [povzetek_zrcalo 180 o z (by norm_num) a ha]
  norm_num

example := (kviz_5 168 90).2 100 (by norm_num)

end Evklid.Lekcije.FIZ_OS_8.OdbojSvetlobe
