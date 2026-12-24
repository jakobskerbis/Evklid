/-
vir: content/lessons/UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov.md
sha256: 31b96f6bd67754a7a9c6849c7b2c115b5e1fb6e37605c39c023ac34ba31a7d3e
Model: sile so v N, dolžine v mm, napetosti in modul E v MPa = N/mm², energije v J, mase v kg, višine v m. Prečni presek palice (`presek`) je ploščina kroga (Lebesguova mera
v ravnini). Elastično področje (`Elast`) je Hookov zakon F/S₀ = E·(ΔL/L₀); da ga jeklo do meje tečenja res izpolnjuje, je predpostavka. Trdota po Brinellu je 0,102·F, deljeno s ploščino odtisa;
odtis je krogelna kapica, njena ploščina je integral po rotacijski ploskvi (`kapica`). Charpyjev preizkus (`Charpy`) je ohranitev energije nihala pred udarcem in po njem.
»≈« so meje na pol enote zadnjega zapisanega mesta, za natančno vrednost in za račun z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: oblika diagrama napetost–raztezek, vrat in padec krivulje po R_m, poves nosilca, vrednosti E, R_e in R_m za posamezna jekla in aluminij (tabelirani podatki), ocena R_m ≈ 3,5·HB
(izkustvena, uporabljena kot podatek), prehodna temperatura, Vickers in Rockwell, sklep o vrsti jekla ali zlitine iz izračunane vrednosti, vrednosti kosinusov v nalogi 3 (podatek naloge),
zgodba o dletu, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_UMFE_MEHTEH.MehanskeLastnostiMaterialov

open Real MeasureTheory Set

/-! ## Orodje -/

/-- pomozno -/
theorem delj {a b x e : ℝ} (hb : 0 < b) (h1 : (x - e) * b < a) (h2 : a < (x + e) * b) : |a / b - x| < e := by
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hb, div_lt_iff₀ hb]
  constructor <;> linarith

/-- pomozno -/
theorem kor {x a e : ℝ} (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩

/-- Prečni presek okrogle palice s premerom d: ploščina kroga s polmerom d/2. -/
noncomputable def presek (d : ℝ) : ℝ := volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (d / 2))

/-- pomozno -/
theorem presek_eq {d : ℝ} (hd : 0 ≤ d) : presek d = π * d ^ 2 / 4 := by
  rw [presek, Measure.real, EuclideanSpace.volume_ball_fin_two, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal (by linarith),
    ENNReal.toReal_ofReal pi_pos.le]
  ring

/-- pomozno -/
theorem presek_poz {d : ℝ} (hd : 0 < d) : 0 < presek d := by rw [presek_eq hd.le]; have := pi_pos; positivity

/-- pomozno -/
theorem nap {F d x e : ℝ} (hd : 0 < d) (h1 : (x - e) * (π * d ^ 2 / 4) < F) (h2 : F < (x + e) * (π * d ^ 2 / 4)) : |F / presek d - x| < e :=
  delj (presek_poz hd) (by rwa [presek_eq hd.le]) (by rwa [presek_eq hd.le])

/-- Hookov zakon za palico s premerom d in merilno dolžino L₀, ki jo sila F podaljša za ΔL. -/
def Elast (E F d L₀ ΔL : ℝ) : Prop := F / presek d = E * (ΔL / L₀)

/-- pomozno -/
theorem elast_iff {E F d L₀ ΔL : ℝ} (hE : E ≠ 0) (hL : L₀ ≠ 0) : Elast E F d L₀ ΔL ↔ ΔL = F / presek d / E * L₀ := by
  rw [Elast]
  constructor
  · intro h; rw [h]; field_simp
  · rintro rfl; field_simp

/-- Ploščina krogelne kapice z višino h na krogli s premerom D: rotacijska ploskev, ki jo opiše lok s polmerom √(z(D − z)) na globini z, 0 < z < h. -/
noncomputable def kapica (D h : ℝ) : ℝ := ∫ z in (0 : ℝ)..h, 2 * π * √(z * (D - z)) * √(1 + deriv (fun y => √(y * (D - y))) z ^ 2)

/-- pomozno -/
theorem kapica_eq {D h : ℝ} (h0 : 0 ≤ h) (h1 : h ≤ D) : kapica D h = π * D * h := by
  have e : ∀ z ∈ Set.Ioo 0 h, 2 * π * √(z * (D - z)) * √(1 + deriv (fun y => √(y * (D - y))) z ^ 2) = π * D := by
    rintro z ⟨a, b⟩
    have p : 0 < z * (D - z) := mul_pos a (by linarith)
    have d : HasDerivAt (fun y => √(y * (D - y))) ((1 * (D - z) + z * (-1)) / (2 * √(z * (D - z)))) z :=
      HasDerivAt.sqrt ((hasDerivAt_id' z).mul ((hasDerivAt_id' z).const_sub D)) p.ne'
    have q := Real.sqrt_pos.2 p
    rw [d.deriv, mul_assoc, ← Real.sqrt_mul p.le]
    have : z * (D - z) * (1 + ((1 * (D - z) + z * (-1)) / (2 * √(z * (D - z)))) ^ 2) = (D / 2) ^ 2 := by
      rw [div_pow, mul_pow, Real.sq_sqrt p.le]
      have p1 : z ≠ 0 := a.ne'
      have p2 : D - z ≠ 0 := by linarith
      field_simp
      ring
    rw [this, Real.sqrt_sq (by linarith)]
    ring
  rw [kapica, intervalIntegral.integral_of_le h0, MeasureTheory.integral_Ioc_eq_integral_Ioo, MeasureTheory.setIntegral_congr_fun measurableSet_Ioo e]
  simp [MeasureTheory.setIntegral_const, h0]
  ring

/-- Trdota po Brinellu z obrazcem iz lekcije. -/
noncomputable def hb (F D d : ℝ) : ℝ := 0.102 * (2 * F) / (π * D * (D - √(D ^ 2 - d ^ 2)))

/-- pomozno -/
theorem oklepaj_poz {D d : ℝ} (hd : 0 < d) (hD : d ≤ D) : 0 < D - √(D ^ 2 - d ^ 2) := by
  have : √(D ^ 2 - d ^ 2) < D := (Real.sqrt_lt' (by linarith)).2 (by nlinarith)
  linarith

/-- Nihalo z maso m pade z višine h₁ (hitrost v₁ tik pred udarcem) in se po udarcu s hitrostjo v₂ dvigne do h₂; preizkušanec porabi KV = razlika kinetičnih energij. -/
def Charpy (m g h₁ h₂ KV : ℝ) : Prop :=
  ∃ v₁ v₂ : ℝ, m * g * h₁ = 1 / 2 * m * v₁ ^ 2 ∧ 1 / 2 * m * v₂ ^ 2 = m * g * h₂ ∧ KV = 1 / 2 * m * v₁ ^ 2 - 1 / 2 * m * v₂ ^ 2

/-- pomozno -/
theorem charpy_iff {m g h₁ h₂ KV : ℝ} (hg : 0 ≤ g) (h1 : 0 ≤ h₁) (h2 : 0 ≤ h₂) : Charpy m g h₁ h₂ KV ↔ KV = m * g * (h₁ - h₂) := by
  constructor
  · rintro ⟨v, w, a, b, c⟩; rw [c, ← a, b]; ring
  · intro h
    refine ⟨√(2 * g * h₁), √(2 * g * h₂), ?_, ?_, ?_⟩
    all_goals simp only [Real.sq_sqrt (show 0 ≤ 2 * g * h₁ by positivity), Real.sq_sqrt (show 0 ≤ 2 * g * h₂ by positivity)]
    all_goals first | (rw [h]; ring) | ring

/-! ## Razlaga -/

/-- Ploščina kroga s premerom d₀.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#presek
besedilo: »Prečni presek okrogle palice je $S_0 = \pi d_0^2/4$« -/
theorem presek_palice (d : ℝ) (hd : 0 ≤ d) : volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (d / 2)) = π * d ^ 2 / 4 := presek_eq hd

example := presek_palice 12 (by norm_num)

/-- Prva palica: presek in napetost pri pretrgu.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#tabela-8
besedilo: »| 8 | 50,3 | 28,1 | 559 |« -/
theorem tabela_8 : |presek 8 - 50.3| < 0.05 ∧ |28100 / presek 8 - 559| < 0.5 := by
  have := pi_meji
  refine ⟨?_, nap (by norm_num) (by linarith) (by linarith)⟩
  rw [presek_eq (by norm_num), abs_lt]; constructor <;> linarith

/-- Druga palica.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#tabela-12
besedilo: »| 12 | 113,1 | 63,3 | 560 |« -/
theorem tabela_12 : |presek 12 - 113.1| < 0.05 ∧ |63300 / presek 12 - 560| < 0.5 := by
  have := pi_meji
  refine ⟨?_, nap (by norm_num) (by linarith) (by linarith)⟩
  rw [presek_eq (by norm_num), abs_lt]; constructor <;> linarith

/-- Tretja palica.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#tabela-16
besedilo: »| 16 | 201,1 | 112,6 | 560 |« -/
theorem tabela_16 : |presek 16 - 201.1| < 0.05 ∧ |112600 / presek 16 - 560| < 0.5 := by
  have := pi_meji
  refine ⟨?_, nap (by norm_num) (by linarith) (by linarith)⟩
  rw [presek_eq (by norm_num), abs_lt]; constructor <;> linarith

/-- Napetost σ, enakomerno porazdeljena po prečnem preseku palice s premerom d, da skupno silo F natanko tedaj, ko je σ = F/S₀.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#napetost
besedilo: »$$\sigma = \frac{F}{S_0}$$« -/
theorem napetost (F σ d : ℝ) (hd : 0 < d) : (∫ _ in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (d / 2), σ) = F ↔ σ = F / presek d := by
  rw [setIntegral_const, smul_eq_mul, eq_div_iff (presek_poz hd).ne', mul_comm]
  rfl

example := napetost 28100 559 8 (by norm_num)

/-- pomozno -/
theorem stalna {f : ℝ → ℝ} (h : ∀ t, HasDerivAt f 0 t) (t u : ℝ) : f t = f u :=
  is_const_of_deriv_eq_zero (fun s => (h s).differentiableAt) (fun s => (h s).deriv) t u

/-- Palica se razteza enakomerno: točka na mestu x se premakne za u(x) z du/dx = ε. Relativni podaljšek merilne dolžine od 0 do L₀ je potem ε.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#raztezek
besedilo: »$$\varepsilon = \frac{\Delta L}{L_0}$$« -/
theorem raztezek (u : ℝ → ℝ) (ε L₀ : ℝ) (hu : ∀ x, HasDerivAt u ε x) (hL : 0 < L₀) : ε = (u L₀ - u 0) / L₀ := by
  have k := stalna (f := fun x => u x - ε * x) (fun x => ((hu x).sub ((hasDerivAt_id' x).const_mul ε)).congr_deriv (by ring)) L₀ 0
  rw [eq_div_iff hL.ne']
  linarith

/-- pomozno -/
theorem linearna (c x : ℝ) : HasDerivAt (fun y => c * y) c x := by simpa using (hasDerivAt_id' x).const_mul c

example := raztezek (fun x => 0.001 * x) 0.001 50 (linearna 0.001) (by norm_num)

/-- Diagram s(ε) se začne v izhodišču in ima do raztezka e povsod naklon E; tam velja Hookov zakon.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#hookov-zakon
besedilo: »$$\sigma = E \cdot \varepsilon$$« -/
theorem hookov_zakon (s : ℝ → ℝ) (E e : ℝ) (h0 : s 0 = 0) (hs : ∀ x ∈ Icc 0 e, HasDerivWithinAt s E (Icc 0 e) x) : ∀ ε ∈ Icc 0 e, s ε = E * ε := by
  intro ε hε
  have d : ∀ x ∈ Icc 0 e, HasDerivWithinAt (fun x => s x - E * x) 0 (Icc 0 e) x := fun x hx =>
    ((hs x hx).sub (linearna E x).hasDerivWithinAt).congr_deriv (by ring)
  have := (convex_Icc 0 e).norm_image_sub_le_of_norm_hasDerivWithin_le (C := 0) d (by simp) (x := 0) (y := ε) ⟨le_rfl, hε.1.trans hε.2⟩ hε
  rw [zero_mul, norm_le_zero_iff, h0] at this
  linarith

example := hookov_zakon (fun x => 210000 * x) 210000 0.001 (by norm_num) (fun x _ => (linearna 210000 x).hasDerivWithinAt) 0.0005 (by norm_num)

/-- Dve palici enakih mer iz jekel z enakim E pri enaki sili: raztezek je σ/E, podaljška sta enaka.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#enak-modul
besedilo: »V elastičnem področju je raztezek $\varepsilon = \sigma/E$, $E$ pa je pri obeh jeklih enak, $210\,\mathrm{GPa}$.« -/
theorem enak_modul (F d L a b : ℝ) (hL : 0 < L) (ha : Elast 210000 F d L a) (hb : Elast 210000 F d L b) :
    a / L = F / presek d / 210000 ∧ b / L = F / presek d / 210000 ∧ a = b := by
  rw [elast_iff (by norm_num) hL.ne'] at ha hb
  subst ha hb
  exact ⟨by field_simp, by field_simp, rfl⟩

example := enak_modul 12000 10 2500 _ _ (by norm_num) ((elast_iff (by norm_num) (by norm_num)).2 rfl) ((elast_iff (by norm_num) (by norm_num)).2 rfl)

/-- A je natanko tisti odstotek, za katerega je končna merilna dolžina večja od začetne.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#raztezek-po-pretrgu
besedilo: »$$A = \frac{L_u - L_0}{L_0} \cdot 100\,\%$$« -/
theorem raztezek_po_pretrgu (A L₀ Lu : ℝ) (hL : 0 < L₀) : A = (Lu - L₀) / L₀ * 100 ↔ Lu = L₀ * (1 + A / 100) := by
  constructor
  · rintro rfl; field_simp; ring
  · rintro rfl; field_simp; ring

example := raztezek_po_pretrgu 13 60 67.8 (by norm_num)

/-- Globina odtisa iz pravokotnega trikotnika v krogli.
pomozno -/
theorem globina {D d h : ℝ} (hd : 0 ≤ d) (hD : d ≤ D) (h1 : h ≤ D / 2) : (d / 2) ^ 2 + (D / 2 - h) ^ 2 = (D / 2) ^ 2 ↔ h = (D - √(D ^ 2 - d ^ 2)) / 2 := by
  have p : 0 ≤ D ^ 2 - d ^ 2 := by nlinarith
  constructor
  · intro e
    have : √(D ^ 2 - d ^ 2) = D - 2 * h := by
      rw [Real.sqrt_eq_iff_eq_sq p (by linarith)]; linarith
    rw [this]; ring
  · rintro rfl
    have := Real.sq_sqrt p
    linear_combination this / 4

/-- Kroglica s premerom D pusti odtis z globino h in premerom roba d: trdota je 0,102·F, deljeno s ploščino krogelne kapice; iz tega sledi obrazec.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#brinell
besedilo: »$$\mathrm{HB} = \frac{0{,}102 \cdot 2F}{\pi D \left(D - \sqrt{D^2 - d^2}\right)}$$« -/
theorem brinell (F D d h : ℝ) (hd : 0 < d) (hD : d ≤ D) (h0 : 0 ≤ h) (h1 : h ≤ D / 2) (e : (d / 2) ^ 2 + (D / 2 - h) ^ 2 = (D / 2) ^ 2) :
    0.102 * F / kapica D h = 0.102 * (2 * F) / (π * D * (D - √(D ^ 2 - d ^ 2))) := by
  have p := oklepaj_poz hd hD
  have q := pi_pos
  have r : 0 < D := by linarith
  rw [kapica_eq h0 (by linarith), (globina hd.le hD h1).1 e]
  field_simp

example := brinell 29420 10 8 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Porabljena energija iz ohranitve energije nihala.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#charpy
besedilo: »$\mathrm{KV} = m g (h_1 - h_2)$« -/
theorem charpy (m g h₁ h₂ KV : ℝ) (hg : 0 ≤ g) (h1 : 0 ≤ h₁) (h2 : 0 ≤ h₂) : Charpy m g h₁ h₂ KV ↔ KV = m * g * (h₁ - h₂) := charpy_iff hg h1 h2

example := charpy 20 9.81 1.5 1.1 78.48 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primeri -/

/-- Presek je ploščina kroga; F(t) je sila med preizkusom, F_m največja: največja napetost preizkusa je F_m/S₀. Tretji del: A kot v razlagi.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#obrazci-natezni-preizkus
besedilo: »$S_0 = \dfrac{\pi d_0^2}{4}$, $R_m = \dfrac{F_m}{S_0}$, $A = \dfrac{L_u - L_0}{L_0} \cdot 100\,\%$« -/
theorem obrazci_natezni_preizkus (F : ℝ → ℝ) (T Fm d L₀ Lu A : ℝ) (hd : 0 < d) (hF : IsGreatest (F '' Icc 0 T) Fm) (hL : 0 < L₀) :
    presek d = π * d ^ 2 / 4 ∧ IsGreatest ((fun t => F t / presek d) '' Icc 0 T) (Fm / presek d) ∧ (Lu = L₀ * (1 + A / 100) ↔ A = (Lu - L₀) / L₀ * 100) := by
  refine ⟨presek_eq hd.le, ⟨?_, ?_⟩, (raztezek_po_pretrgu A L₀ Lu hL).symm⟩
  · obtain ⟨t, ht, e⟩ := hF.1
    exact ⟨t, ht, by simp only [e]⟩
  · rintro _ ⟨t, ht, rfl⟩
    exact div_le_div_of_nonneg_right (hF.2 ⟨t, ht, rfl⟩) (presek_poz hd).le

/-- pomozno -/
theorem najvecja_zgled : IsGreatest ((fun t : ℝ => 64500 * t) '' Icc 0 1) 64500 :=
  ⟨⟨1, by norm_num, by norm_num⟩, by rintro _ ⟨t, ht, rfl⟩; simp only; linarith [ht.2]⟩

example := obrazci_natezni_preizkus (fun t => 64500 * t) 1 64500 12 60 67.8 13 (by norm_num) najvecja_zgled (by norm_num)

/-- Presek palice s premerom 12 mm.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-1-presek
besedilo: »$S_0 = \dfrac{\pi \cdot 12^2}{4}\,\mathrm{mm^2} \approx 113{,}1\,\mathrm{mm^2}$.« -/
theorem primer_1_presek : presek 12 = π * 12 ^ 2 / 4 ∧ |π * 12 ^ 2 / 4 - 113.1| < 0.05 := by
  have := pi_meji
  exact ⟨presek_eq (by norm_num), by rw [abs_lt]; constructor <;> linarith⟩

/-- Predpona kilo. -/
def kilo : ℝ := 1000

/-- 64,5 kN v newtonih; s silo v N in ploščino v mm² je rezultat v MPa: 1 N/(1 mm)² = 10⁶ N/m².
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-1-sila
besedilo: »Silo pretvorimo v newtone, da dobimo $\mathrm{N/mm^2}$: $F_m = 64\,500\,\mathrm{N}$.« -/
theorem primer_1_sila : 64.5 * kilo = 64500 ∧ (1 : ℝ) / 0.001 ^ 2 = 10 ^ 6 := by norm_num [kilo]

/-- Natezna trdnost, natančno in z zaokroženim presekom.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-1-trdnost
besedilo: »$R_m = \dfrac{64\,500\,\mathrm{N}}{113{,}1\,\mathrm{mm^2}} \approx 570\,\mathrm{MPa}$.« -/
theorem primer_1_trdnost : |64500 / presek 12 - 570| < 0.5 ∧ |(64500 : ℝ) / 113.1 - 570| < 0.5 := by
  have := pi_meji
  exact ⟨nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt]⟩

/-- Podaljšek Lᵤ − L₀.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-1-podaljsek
besedilo: »Trajni podaljšek: $67{,}8 - 60 = 7{,}8$ (v mm).« -/
theorem primer_1_podaljsek : (67.8 : ℝ) - 60 = 7.8 := by norm_num

/-- Iz podatkov Lᵤ = 67,8 in L₀ = 60 sledi natanko 13 %.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-1-raztezek
besedilo: »$A = \dfrac{7{,}8}{60} \cdot 100\,\% = 13\,\%$.« -/
theorem primer_1_raztezek (A : ℝ) : 67.8 = 60 * (1 + A / 100) ↔ A = 7.8 / 60 * 100 ∧ A = 13 := by
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨-, rfl⟩; norm_num

/-- Podaljšek iz napetosti in Hookovega zakona; za podatke primera je približno 1,8 mm.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#obrazci-vez
besedilo: »$\sigma = \dfrac{F}{S_0}$, $\varepsilon = \dfrac{\sigma}{E}$, $\Delta L = \varepsilon \cdot L_0$« -/
theorem obrazci_vez (E F d L₀ σ ε ΔL : ℝ) (hE : 0 < E) (hL : 0 < L₀) (hσ : σ = F / presek d) (hε : ε = ΔL / L₀) (h : Elast E F d L₀ ΔL) :
    ε = σ / E ∧ ΔL = ε * L₀ ∧ |12000 / presek 10 / 210000 * 2500 - 1.8| < 0.05 := by
  have := pi_meji
  refine ⟨?_, by rw [hε]; field_simp, ?_⟩
  · rw [Elast, ← hσ, ← hε] at h; rw [h]; field_simp
  · have := abs_lt.1 (nap (F := 12000) (d := 10) (x := 152.8) (e := 0.05) (by norm_num) (by linarith) (by linarith))
    rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example := obrazci_vez 210000 21000 10 2500 _ _ _ (by norm_num) (by norm_num) rfl rfl ((elast_iff (by norm_num) (by norm_num)).2 rfl)

/-- Presek palice s premerom 10 mm.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#presek-10
besedilo: »Presek: $S_0 = \dfrac{\pi \cdot 10^2}{4}\,\mathrm{mm^2} \approx 78{,}54\,\mathrm{mm^2}$.« -/
theorem presek_10 : presek 10 = π * 10 ^ 2 / 4 ∧ |π * 10 ^ 2 / 4 - 78.54| < 0.005 := by
  have := pi_meji
  exact ⟨presek_eq (by norm_num), by rw [abs_lt]; constructor <;> linarith⟩

/-- Napetost v vezi.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-2-napetost
besedilo: »Napetost: $\sigma = \dfrac{12\,000\,\mathrm{N}}{78{,}54\,\mathrm{mm^2}} \approx 152{,}8\,\mathrm{MPa}$.« -/
theorem primer_2_napetost : |12000 / presek 10 - 152.8| < 0.05 ∧ |(12000 : ℝ) / 78.54 - 152.8| < 0.05 := by
  have := pi_meji
  exact ⟨nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt]⟩

/-- Napetost je pod mejo tečenja. Podaljšek x(F) palice iz jekla, ki je pod 235 MPa elastično, zato pri 12 kN izpolnjuje Hookov zakon.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-2-elasticno
besedilo: »$152{,}8\,\mathrm{MPa} < 235\,\mathrm{MPa}$, zato je vez v elastičnem področju in Hookov zakon velja.« -/
theorem primer_2_elasticno (x : ℝ → ℝ) (jeklo : ∀ F, F / presek 10 < 235 → Elast 210000 F 10 2500 (x F)) :
    (152.8 : ℝ) < 235 ∧ 12000 / presek 10 < 235 ∧ Elast 210000 12000 10 2500 (x 12000) := by
  have a := (abs_lt.1 primer_2_napetost.1).2
  exact ⟨by norm_num, by linarith, jeklo _ (by linarith)⟩

example := primer_2_elasticno (fun F => F / presek 10 / 210000 * 2500) (fun _ _ => (elast_iff (by norm_num) (by norm_num)).2 rfl)

/-- pomozno -/
theorem vez_napetost : -0.005 < 12000 / presek 10 - 152.79 ∧ 12000 / presek 10 - 152.79 < 0.005 := by
  have := pi_meji
  have := abs_lt.1 (nap (F := 12000) (d := 10) (x := 152.79) (e := 0.005) (by norm_num) (by linarith) (by linarith))
  constructor <;> linarith [this.1, this.2]

/-- Raztezek vezi iz Hookovega zakona (ΔL je podaljšek pri 12 kN) in z zaokroženo napetostjo.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-2-raztezek
besedilo: »Raztezek: $\varepsilon = \dfrac{152{,}8}{210\,000} \approx 7{,}28 \cdot 10^{-4}$.« -/
theorem primer_2_raztezek (ΔL : ℝ) (h : Elast 210000 12000 10 2500 ΔL) : |ΔL / 2500 - 7.28e-4| < 0.005e-4 ∧ |(152.8 : ℝ) / 210000 - 7.28e-4| < 0.005e-4 := by
  have b := vez_napetost
  rw [elast_iff (by norm_num) (by norm_num)] at h
  subst h
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [abs_lt]; constructor <;> linarith [b.1, b.2]

example := primer_2_raztezek _ ((elast_iff (by norm_num) (by norm_num)).2 rfl)

/-- Podaljšek vezi.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-2-podaljsek
besedilo: »Podaljšek: $\Delta L \approx 7{,}28 \cdot 10^{-4} \cdot 2500\,\mathrm{mm} \approx 1{,}82\,\mathrm{mm}$.« -/
theorem primer_2_podaljsek (ΔL : ℝ) (h : Elast 210000 12000 10 2500 ΔL) : |ΔL - 1.82| < 0.005 ∧ |(7.28e-4 : ℝ) * 2500 - 1.82| < 0.005 := by
  have b := vez_napetost
  rw [elast_iff (by norm_num) (by norm_num)] at h
  subst h
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [abs_lt]; constructor <;> linarith [b.1, b.2]

example := primer_2_podaljsek _ ((elast_iff (by norm_num) (by norm_num)).2 rfl)

/-- Obrazec za trdoto iz ploščine kapice pri podatkih primera (D = 10, d = 4,8); h je globina odtisa. Trdota je 155,65 ≈ 156, ocena trdnosti Rₘ = 3,5·HB (podatek) je ≈ 545, z zaokroženim HB 546.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#obrazec-trdota
besedilo: »$\mathrm{HB} = \dfrac{0{,}102 \cdot 2F}{\pi D \left(D - \sqrt{D^2 - d^2}\right)}$, nato $R_m \approx 3{,}5 \cdot \mathrm{HB}$« -/
theorem obrazec_trdota (h Rm : ℝ) (h0 : 0 ≤ h) (h1 : h ≤ 5) (e : (4.8 / 2) ^ 2 + (10 / 2 - h) ^ 2 = ((10 : ℝ) / 2) ^ 2) (hR : Rm = 3.5 * (0.102 * 29420 / kapica 10 h)) :
    0.102 * 29420 / kapica 10 h = 0.102 * (2 * 29420) / (π * 10 * (10 - √(10 ^ 2 - 4.8 ^ 2))) ∧ |0.102 * 29420 / kapica 10 h - 156| < 0.5 ∧ |Rm - 545| < 0.5 ∧ (3.5 * 156 : ℝ) = 546 := by
  have a := brinell 29420 10 4.8 h (by norm_num) (by norm_num) h0 (by linarith) e
  have p := pi_meji
  have k := abs_lt.1 (kor (x := 10 ^ 2 - 4.8 ^ 2) (a := 8.7727) (e := 0.0001) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  have o := oklepaj_poz (D := 10) (d := 4.8) (by norm_num) (by norm_num)
  have b : |0.102 * 29420 / kapica 10 h - 155.65| < 0.05 := by
    rw [a]
    have m1 := mul_pos (sub_pos.2 p.1) o
    have m2 := mul_pos (sub_pos.2 p.2) o
    refine delj (by positivity) ?_ ?_ <;> linarith [k.1, k.2]
  rw [abs_lt] at b
  refine ⟨a, ?_, ?_, by norm_num⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [hR, abs_lt]; constructor <;> linarith

/-- Globina odtisa pri d = 4,8 mm.
pomozno -/
theorem globina_zgled : (0 : ℝ) ≤ (10 - √(10 ^ 2 - 4.8 ^ 2)) / 2 ∧ (10 - √(10 ^ 2 - 4.8 ^ 2)) / 2 ≤ (5 : ℝ) := by
  have o := oklepaj_poz (D := 10) (d := 4.8) (by norm_num) (by norm_num)
  have := Real.sqrt_nonneg ((10 : ℝ) ^ 2 - 4.8 ^ 2)
  constructor <;> linarith

example := obrazec_trdota _ _ globina_zgled.1 globina_zgled.2 ((globina (by norm_num) (by norm_num) (by linarith [globina_zgled.2])).2 rfl) rfl

/-- Koren v Brinellovi enačbi.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-3-koren
besedilo: »Pod korenom: $D^2 - d^2 = 100 - 23{,}04 = 76{,}96$, $\sqrt{76{,}96} \approx 8{,}773$.« -/
theorem primer_3_koren : (10 : ℝ) ^ 2 - 4.8 ^ 2 = 100 - 23.04 ∧ (100 : ℝ) - 23.04 = 76.96 ∧ |√76.96 - 8.773| < 0.0005 :=
  ⟨by norm_num, by norm_num, kor (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Oklepaj je natanko dvakratna globina odtisa h iz pravokotnega trikotnika v krogli.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-3-oklepaj
besedilo: »Oklepaj: $10 - 8{,}773 = 1{,}227$ (v mm); to je globina odtisa krat dva.« -/
theorem primer_3_oklepaj (h : ℝ) (h1 : h ≤ 5) (e : (4.8 / 2) ^ 2 + (10 / 2 - h) ^ 2 = ((10 : ℝ) / 2) ^ 2) :
    (10 : ℝ) - 8.773 = 1.227 ∧ 10 - √(10 ^ 2 - 4.8 ^ 2) = 2 * h ∧ |2 * h - 1.227| < 0.0005 := by
  have a := (globina (by norm_num) (by norm_num) (by linarith)).1 e
  have k := abs_lt.1 (kor (x := 10 ^ 2 - 4.8 ^ 2) (a := 8.773) (e := 0.0005) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  refine ⟨by norm_num, by rw [a]; ring, ?_⟩
  rw [a, abs_lt]; constructor <;> linarith [k.1, k.2]

example := primer_3_oklepaj _ globina_zgled.2 ((globina (by norm_num) (by norm_num) (by linarith [globina_zgled.2])).2 rfl)

/-- Ocena trdnosti po podanem obrazcu Rₘ ≈ 3,5·HB z zaokroženo trdoto; leži nad 510 in med 470 in 630.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-3-ocena
besedilo: »Ocena trdnosti: $R_m \approx 3{,}5 \cdot 156 = 546$ (v MPa).« -/
theorem primer_3_ocena : (3.5 : ℝ) * 156 = 546 ∧ (510 : ℝ) < 3.5 * 156 ∧ (3.5 * 156 : ℝ) ∈ Icc 470 630 := by norm_num

/-- Pri +20 °C (z 1,50 m na 1,10 m).
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-4-toplo
besedilo: »Pri $+20\,^\circ\mathrm{C}$: $\mathrm{KV} = 20 \cdot 9{,}81 \cdot 0{,}40 = 78{,}48$, torej okoli $78\,\mathrm{J}$« -/
theorem primer_4_toplo (KV : ℝ) (h : Charpy 20 9.81 1.50 1.10 KV) : KV = 20 * 9.81 * 0.40 ∧ KV = 78.48 ∧ |KV - 78| < 0.5 := by
  rw [charpy_iff (by norm_num) (by norm_num) (by norm_num)] at h
  subst h
  norm_num [abs_lt]

example := primer_4_toplo 78.48 ((charpy_iff (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))

/-- Razlika višin pri −20 °C.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-4-razlika
besedilo: »Pri $-20\,^\circ\mathrm{C}$ je razlika višin $1{,}50 - 1{,}40 = 0{,}10$ (v m).« -/
theorem primer_4_razlika : (1.50 : ℝ) - 1.40 = 0.10 := by norm_num

/-- Pri −20 °C (z 1,50 m na 1,40 m) zahteva 27 J ni izpolnjena.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#primer-4-mraz
besedilo: »$\mathrm{KV} = 20\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} \cdot 0{,}10\,\mathrm{m} \approx 19{,}6\,\mathrm{J}$. To je manj kot $27\,\mathrm{J}$, zato jeklo ne ustreza« -/
theorem primer_4_mraz (KV : ℝ) (h : Charpy 20 9.81 1.50 1.40 KV) : KV = 20 * 9.81 * 0.10 ∧ |KV - 19.6| < 0.05 ∧ KV < 27 ∧ ¬ 27 ≤ KV := by
  rw [charpy_iff (by norm_num) (by norm_num) (by norm_num)] at h
  subst h
  norm_num [abs_lt]

example := primer_4_mraz 19.62 ((charpy_iff (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))

/-! ## Pogoste napake in povzetek -/

/-- Palici iz istega materiala, ki zdrži napetost R: pretržni sili sta v razmerju kvadratov premerov, napetosti pri pretrgu pa enaki.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#sila-ali-napetost
besedilo: »Sila je odvisna od velikosti kosa, material pa opisuje napetost $\sigma = F/S_0$.« -/
theorem sila_ali_napetost (R d e F G : ℝ) (hd : 0 < d) (he : 0 < e) (hR : 0 < R) (hF : ∫ _ in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (d / 2), R = F)
    (hG : ∫ _ in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (e / 2), R = G) :
    G / F = (e / d) ^ 2 ∧ (F = G ↔ d = e) ∧ F / presek d = R ∧ G / presek e = R := by
  have a := (napetost F R d hd).1 hF
  have b := (napetost G R e he).1 hG
  have pd := presek_poz hd
  have pe := presek_poz he
  have hF' : F = R * presek d := by rw [a]; field_simp
  have hG' : G = R * presek e := by rw [b]; field_simp
  have hp := pi_pos
  refine ⟨?_, ?_, a.symm, b.symm⟩
  · rw [hF', hG', presek_eq hd.le, presek_eq he.le]; field_simp
  · rw [hF', hG', presek_eq hd.le, presek_eq he.le]
    constructor
    · intro h
      have : d ^ 2 = e ^ 2 := by field_simp at h; exact h
      exact (pow_left_inj₀ hd.le he.le two_ne_zero).1 this
    · rintro rfl; rfl

example := sila_ali_napetost 560 8 16 (560 * presek 8) (560 * presek 16) (by norm_num) (by norm_num) (by norm_num)
  ((napetost _ _ _ (by norm_num)).2 (mul_div_cancel_right₀ _ (presek_poz (by norm_num)).ne').symm)
  ((napetost _ _ _ (by norm_num)).2 (mul_div_cancel_right₀ _ (presek_poz (by norm_num)).ne').symm)

/-- Račun s premerom namesto polmera.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#premer-namesto-polmera
besedilo: »$S_0 = \pi d_0^2$ je štirikrat preveč, napetost pa štirikrat premalo. Pravilno je $S_0 = \pi d_0^2/4 = \pi r^2$.« -/
theorem premer_namesto_polmera (d r F : ℝ) (hd : 0 < d) (hr : r = d / 2) :
    π * d ^ 2 = 4 * presek d ∧ F / (π * d ^ 2) = F / presek d / 4 ∧ presek d = π * d ^ 2 / 4 ∧ presek d = π * r ^ 2 := by
  have p := pi_pos
  rw [presek_eq hd.le, hr]
  refine ⟨by ring, by field_simp, rfl, by ring⟩

example := premer_namesto_polmera 10 5 15000 (by norm_num) (by norm_num)

/-- Kos je sestavljen iz enakih gradnikov (sila f, presek s, dolžina l, podaljšek δ): n vzporedno (sile in preseki se seštejejo), k zaporedno (dolžine in podaljški se seštejejo).
Napetost in raztezek sta enaka kot pri enem gradniku. Dodano: 1 N/mm² = 10⁶ N/m².
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#neodvisno-od-velikosti
besedilo: »Napetost $\sigma = F/S_0$ (MPa = N/mm²) opisuje material neodvisno od velikosti kosa; raztezek $\varepsilon = \Delta L/L_0$.« -/
theorem neodvisno_od_velikosti (n k : ℕ) (hn : 0 < n) (hk : 0 < k) (f s l δ : ℝ) :
    (∑ _ : Fin n, f) / (∑ _ : Fin n, s) = f / s ∧ (∑ _ : Fin k, δ) / (∑ _ : Fin k, l) = δ / l ∧ (1 : ℝ) / (10⁻¹ ^ 3) ^ 2 = 10 ^ 6 := by
  have a : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have b : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  exact ⟨mul_div_mul_left _ _ a, mul_div_mul_left _ _ b, by norm_num⟩

example := neodvisno_od_velikosti 3 5 (by norm_num) (by norm_num) 100 2 10 0.01

/-- Iz ene meritve v elastičnem področju (sila F, podaljšek ΔL > 0) je E natanko določen kot količnik napetosti in raztezka.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#modul-iz-meritve
besedilo: »Natezni preizkus da $E$ (togost, Hookov zakon $\sigma = E\varepsilon$« -/
theorem modul_iz_meritve (E F d L₀ ΔL : ℝ) (hL : 0 < L₀) (hx : 0 < ΔL) : Elast E F d L₀ ΔL ↔ E = F / presek d / (ΔL / L₀) := by
  rw [Elast, eq_div_iff (by positivity)]
  exact eq_comm

example := modul_iz_meritve 210000 12000 10 2500 1.8 (by norm_num) (by norm_num)

/-! ## Za izpit -/

/-- Gradnik (presek s, dolžina l) se pri podaljšku x upira s silo φ(x). Kos iz n vzporednih in k zaporednih gradnikov ima pri podaljšku x silo n·φ(x/k); zveza med napetostjo
in raztezkom ε je za vse velikosti kosa ista funkcija φ(εl)/s.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#material-ne-kos
besedilo: »definicije napetosti $\sigma = F/S_0$ in raztezka $\varepsilon = \Delta L/L_0$ ter zakaj z njima opišemo material neodvisno od velikosti kosa;« -/
theorem material_ne_kos (φ : ℝ → ℝ) (s l ε : ℝ) (n k : ℕ) (hn : 0 < n) (hk : 0 < k) (x : ℝ) (hx : ε = x / (k * l)) (hl : 0 < l) :
    n * φ (x / k) / (n * s) = φ (ε * l) / s := by
  have a : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have b : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  rw [mul_div_mul_left _ _ a, hx]
  congr 2
  field_simp

example := material_ne_kos (fun x => 5 * x) 2 10 0.01 3 4 (by norm_num) (by norm_num) 0.4 (by norm_num) (by norm_num)

/-- Napetost in raztezek v ravnem delu.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-ravni-del
besedilo: »V ravnem delu: $\sigma = \dfrac{5500}{78{,}54} \approx 70{,}03\,\mathrm{MPa}$ in $\varepsilon = \dfrac{0{,}050}{50} = 0{,}001$.« -/
theorem naloga_1_ravni_del : |5500 / presek 10 - 70.03| < 0.005 ∧ |(5500 : ℝ) / 78.54 - 70.03| < 0.005 ∧ (0.050 : ℝ) / 50 = 0.001 := by
  have := pi_meji
  exact ⟨nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt], by norm_num⟩

/-- Modul iz meritve 5,5 kN in 0,050 mm (natančno in z zaokroženo napetostjo); od tretjine 210 GPa se razlikuje za manj kot 50 MPa.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-modul
besedilo: »$E = \dfrac{70{,}03}{0{,}001} = 70\,030\,\mathrm{MPa} \approx 70\,\mathrm{GPa}$. To je tretjina vrednosti za jeklo ($210\,\mathrm{GPa}$)« -/
theorem naloga_1_modul (E : ℝ) (h : Elast E 5500 10 50 0.050) :
    (70.03 : ℝ) / 0.001 = 70030 ∧ |E - 70000| < 500 ∧ |E - 70030| < 5 ∧ |E - 210000 / 3| < 50 := by
  have a := abs_lt.1 naloga_1_ravni_del.1
  have b := (modul_iz_meritve _ _ _ _ _ (by norm_num) (by norm_num)).1 h
  have c : E = 5500 / presek 10 * 1000 := by rw [b]; norm_num; ring
  refine ⟨by norm_num, ?_, ?_, ?_⟩ <;> rw [c, abs_lt] <;> constructor <;> linarith [a.1, a.2]

example := naloga_1_modul _ ((modul_iz_meritve _ _ _ _ _ (by norm_num) (by norm_num)).2 rfl)

/-- Napetost in celotni raztezek pri 21,2 kN.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-tecenje
besedilo: »Pri $21{,}2\,\mathrm{kN}$: $\sigma = \dfrac{21\,200}{78{,}54} \approx 269{,}9\,\mathrm{MPa}$, celotni raztezek $\varepsilon = \dfrac{0{,}293}{50} = 0{,}00586$.« -/
theorem naloga_1_tecenje : |21200 / presek 10 - 269.9| < 0.05 ∧ |(21200 : ℝ) / 78.54 - 269.9| < 0.05 ∧ (0.293 : ℝ) / 50 = 0.00586 := by
  have := pi_meji
  exact ⟨nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt], by norm_num⟩

/-- Elastični del raztezka σ/E z E iz meritve, natančno in z zaokroženimi vrednostmi.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-elasticni-del
besedilo: »$\varepsilon_\mathrm{el} = \dfrac{269{,}9}{70\,030} \approx 0{,}00385$.« -/
theorem naloga_1_elasticni_del (E : ℝ) (h : Elast E 5500 10 50 0.050) :
    |21200 / presek 10 / E - 0.00385| < 0.000005 ∧ |(269.9 : ℝ) / 70030 - 0.00385| < 0.000005 := by
  have b := (modul_iz_meritve _ _ _ _ _ (by norm_num) (by norm_num)).1 h
  have p := presek_poz (d := 10) (by norm_num)
  have c : 21200 / presek 10 / E = 21200 / 5500 * 0.001 := by rw [b]; field_simp; norm_num
  rw [c]; norm_num [abs_lt]

example := naloga_1_elasticni_del _ ((modul_iz_meritve _ _ _ _ _ (by norm_num) (by norm_num)).2 rfl)

/-- Trajni raztezek (celotni minus σ/E) pri 21,2 kN je 0,2 %, zato je tamkajšnja napetost po definiciji R_p0,2.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-trajni-del
besedilo: »Trajni del: $0{,}00586 - 0{,}00385 = 0{,}00201$, torej $0{,}2\,\%$. Po definiciji je zato $R_{p0,2} \approx 270\,\mathrm{MPa}$.« -/
theorem naloga_1_trajni_del (E : ℝ) (h : Elast E 5500 10 50 0.050) :
    (0.00586 : ℝ) - 0.00385 = 0.00201 ∧ |0.293 / 50 - 21200 / presek 10 / E - 0.2 / 100| < 0.00005 ∧ |21200 / presek 10 - 270| < 0.5 := by
  have a := abs_lt.1 (naloga_1_elasticni_del E h).1
  have b := abs_lt.1 naloga_1_tecenje.1
  refine ⟨by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2, b.1, b.2]

example := naloga_1_trajni_del _ ((modul_iz_meritve _ _ _ _ _ (by norm_num) (by norm_num)).2 rfl)

/-- Natezna trdnost in raztezek po pretrgu.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-trdnost
besedilo: »$R_m = \dfrac{24\,300}{78{,}54} \approx 309\,\mathrm{MPa}$ in $A = \dfrac{56{,}0 - 50}{50} \cdot 100\,\% = 12\,\%$.« -/
theorem naloga_1_trdnost : |24300 / presek 10 - 309| < 0.5 ∧ |(24300 : ℝ) / 78.54 - 309| < 0.5 ∧ (56.0 - 50 : ℝ) / 50 * 100 = 12 := by
  have := pi_meji
  exact ⟨nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt], by norm_num⟩

/-- Dopustna napetost in presek S, pri katerem 30 kN povzroči natanko tolikšno napetost; napetost je dopustna natanko pri večjih ali enakih presekih.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-dopustna
besedilo: »Dopustna napetost: $\dfrac{270}{1{,}5} = 180\,\mathrm{MPa}$. Potrebni presek: $\dfrac{30\,000}{180} \approx 166{,}7\,\mathrm{mm^2}$.« -/
theorem naloga_1_dopustna (S : ℝ) (hS : 0 < S) : (270 : ℝ) / 1.5 = 180 ∧ (30000 / S ≤ 180 ↔ 30000 / 180 ≤ S) ∧ |(30000 : ℝ) / 180 - 166.7| < 0.05 := by
  refine ⟨by norm_num, ?_, by norm_num [abs_lt]⟩
  rw [div_le_iff₀ hS]
  constructor <;> intro h <;> linarith

example := naloga_1_dopustna 200 (by norm_num)

/-- Napetost v palici s premerom d je dopustna natanko pri d ≥ √(4·(30000/180)/π); med palicami 12, 14 in 16 mm je najmanjša primerna 16 mm.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-premer
besedilo: »Najmanjši premer: $d = \sqrt{\dfrac{4 \cdot 166{,}7}{\pi}} \approx 14{,}57\,\mathrm{mm}$. Palica s $14\,\mathrm{mm}$ je pretanka, izberemo $16\,\mathrm{mm}$.« -/
theorem naloga_1_premer : (∀ d > 0, 30000 / presek d ≤ 180 ↔ √(4 * (30000 / 180) / π) ≤ d) ∧ |√(4 * (30000 / 180) / π) - 14.57| < 0.005 ∧
    |√(4 * 166.7 / π) - 14.57| < 0.005 ∧ ¬ 30000 / presek 14 ≤ 180 ∧ IsLeast {d : ℝ | (d = 12 ∨ d = 14 ∨ d = 16) ∧ 30000 / presek d ≤ 180} 16 := by
  have p := pi_meji
  have q := pi_pos
  have a : ∀ d > 0, 30000 / presek d ≤ 180 ↔ √(4 * (30000 / 180) / π) ≤ d := fun d hd => by
    rw [(naloga_1_dopustna _ (presek_poz hd)).2.1, Real.sqrt_le_left hd.le, div_le_iff₀ q, presek_eq hd.le]
    constructor <;> intro h <;> linarith
  have k : ∀ y : ℝ, 666.6 < y → y < 666.9 → |√(y / π) - 14.57| < 0.005 := fun y h1 h2 => by
    refine kor (by norm_num) (by norm_num) ?_ ?_
    · rw [lt_div_iff₀ q]; norm_num; linarith
    · rw [div_lt_iff₀ q]; norm_num; linarith
  have b := k (4 * (30000 / 180)) (by norm_num) (by norm_num)
  have b' := abs_lt.1 b
  have c : ∀ d : ℝ, 0 < d → d ≤ 14 → ¬ 30000 / presek d ≤ 180 := fun d hd h => by rw [a d hd]; linarith [b'.1]
  refine ⟨a, b, k _ (by norm_num) (by norm_num), c 14 (by norm_num) le_rfl, ⟨Or.inr (Or.inr rfl), (a 16 (by norm_num)).2 (by linarith [b'.2])⟩, ?_⟩
  rintro d ⟨rfl | rfl | rfl, h⟩
  · exact absurd h (c 12 (by norm_num) (by norm_num))
  · exact absurd h (c 14 (by norm_num) le_rfl)
  · exact le_rfl

example := naloga_1_premer.1 16 (by norm_num)

/-- Presek in napetost pri 16 mm.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-napetost-16
besedilo: »Za $16\,\mathrm{mm}$: $S = \dfrac{\pi \cdot 16^2}{4} \approx 201{,}1\,\mathrm{mm^2}$, $\sigma = \dfrac{30\,000}{201{,}1} \approx 149{,}2\,\mathrm{MPa}$.« -/
theorem naloga_1_napetost_16 : presek 16 = π * 16 ^ 2 / 4 ∧ |presek 16 - 201.1| < 0.05 ∧ |30000 / presek 16 - 149.2| < 0.05 ∧ |(30000 : ℝ) / 201.1 - 149.2| < 0.05 := by
  have := pi_meji
  exact ⟨presek_eq (by norm_num), tabela_16.1, nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt]⟩

/-- Podaljšek vezi z modulom iz meritve je natanko 30000·(10/16)²·0,001/5500·2000.
pomozno -/
theorem vez_podaljsek (E x : ℝ) (h : Elast E 5500 10 50 0.050) (hx : Elast E 30000 16 2000 x) : x = 30000 * (100 / 256) * (0.001 / 5500) * 2000 := by
  have b := (modul_iz_meritve _ _ _ _ _ (by norm_num) (by norm_num)).1 h
  have p := presek_poz (d := 10) (by norm_num)
  have hE : E ≠ 0 := by rw [b]; positivity
  have q := pi_pos
  rw [(elast_iff hE (by norm_num)).1 hx, b, presek_eq (by norm_num), presek_eq (by norm_num)]
  field_simp
  norm_num

/-- pomozno -/
theorem vez_modul : (5500 / presek 10 / (0.050 / 50) : ℝ) ≠ 0 := by have := presek_poz (d := 10) (by norm_num); positivity

/-- Podaljšek aluminijeve vezi dolžine 2000 mm.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-podaljsek
besedilo: »Podaljšek: $\Delta L = \dfrac{149{,}2}{70\,030} \cdot 2000\,\mathrm{mm} \approx 4{,}26\,\mathrm{mm}$.« -/
theorem naloga_1_podaljsek (E x : ℝ) (h : Elast E 5500 10 50 0.050) (hx : Elast E 30000 16 2000 x) : |x - 4.26| < 0.005 ∧ |(149.2 : ℝ) / 70030 * 2000 - 4.26| < 0.005 := by
  rw [vez_podaljsek E x h hx]; norm_num [abs_lt]

example := naloga_1_podaljsek _ _ ((modul_iz_meritve _ _ _ _ _ (by norm_num) (by norm_num)).2 rfl) ((elast_iff vez_modul (by norm_num)).2 rfl)

/-- Podaljšek x izbrane palice in podaljšek y enake jeklene palice (E = 210 GPa): y/x se od 1/3 razlikuje za manj kot 0,001.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-1-odgovor
besedilo: »palica s premerom $16\,\mathrm{mm}$, ki se podaljša za približno $4{,}3\,\mathrm{mm}$. Enako obremenjena jeklena vez enakega preseka bi se podaljšala le za tretjino tega.« -/
theorem naloga_1_odgovor (E x y : ℝ) (h : Elast E 5500 10 50 0.050) (hx : Elast E 30000 16 2000 x) (hy : Elast 210000 30000 16 2000 y) :
    |x - 4.3| < 0.05 ∧ |y / x - 1 / 3| < 0.001 := by
  have a := vez_podaljsek E x h hx
  have b := abs_lt.1 naloga_1_napetost_16.2.2.1
  have c := (elast_iff (by norm_num) (by norm_num)).1 hy
  refine ⟨by rw [a]; norm_num [abs_lt], delj (by rw [a]; norm_num) ?_ ?_⟩ <;> rw [a, c] <;> linarith [b.1, b.2]

example := naloga_1_odgovor _ _ _ ((modul_iz_meritve _ _ _ _ _ (by norm_num) (by norm_num)).2 rfl) ((elast_iff vez_modul (by norm_num)).2 rfl)
  ((elast_iff (by norm_num) (by norm_num)).2 rfl)

/-- Največja sila F_m preizkusa ustreza največji napetosti R_m = F_m/S₀.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-2-trdnost
besedilo: »$R_m = F_m/S_0$ je največja sila preizkusa, deljena z začetnim presekom« -/
theorem naloga_2_trdnost (F : ℝ → ℝ) (T R d : ℝ) (hd : 0 < d) :
    IsGreatest ((fun t => F t / presek d) '' Icc 0 T) R ↔ ∃ Fm, IsGreatest (F '' Icc 0 T) Fm ∧ R = Fm / presek d := by
  have p := presek_poz hd
  constructor
  · rintro ⟨⟨t, ht, rfl⟩, h⟩
    refine ⟨F t, ⟨⟨t, ht, rfl⟩, ?_⟩, rfl⟩
    rintro _ ⟨s, hs, rfl⟩
    exact (div_le_div_iff_of_pos_right p).1 (h ⟨s, hs, rfl⟩)
  · rintro ⟨Fm, h, rfl⟩
    exact (obrazci_natezni_preizkus F T Fm d 1 1 0 hd h one_pos).2.1

example := naloga_2_trdnost (fun t => 64500 * t) 1 (64500 / presek 12) 12 (by norm_num)

/-- Raztezka na meji tečenja sta edini rešitvi σ = Eε.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-2-raztezka
besedilo: »Raztezek na meji tečenja: S235 $\varepsilon = \dfrac{235}{210\,000} \approx 0{,}00112$, vzmetno jeklo $\varepsilon = \dfrac{1200}{210\,000} \approx 0{,}00571$.« -/
theorem naloga_2_raztezka (a b : ℝ) (ha : 235 = 210000 * a) (hb : 1200 = 210000 * b) :
    a = 235 / 210000 ∧ |a - 0.00112| < 0.000005 ∧ b = 1200 / 210000 ∧ |b - 0.00571| < 0.000005 := by
  have a' : a = 235 / 210000 := by linarith
  have b' : b = 1200 / 210000 := by linarith
  subst a' b'
  norm_num [abs_lt]

example := naloga_2_raztezka (235 / 210000) (1200 / 210000) (by norm_num) (by norm_num)

/-- Najmanjša trdota, ki po oceni Rₘ = 3,5·HB da vsaj 470 MPa.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-3-trdota
besedilo: »Najmanjša trdota: $\mathrm{HB} = \dfrac{470}{3{,}5} \approx 134{,}3$.« -/
theorem naloga_3_trdota : IsLeast {HB : ℝ | 470 ≤ 3.5 * HB} (470 / 3.5) ∧ |(470 : ℝ) / 3.5 - 134.3| < 0.05 := by
  refine ⟨⟨?_, fun x hx => ?_⟩, by norm_num [abs_lt]⟩
  · rw [Set.mem_ofPred_eq]; norm_num
  · rw [Set.mem_ofPred_eq] at hx; norm_num; linarith

/-- Obrat Brinellove enačbe in vrednost oklepaja: s števcem 6002, ki ga zapiše lekcija, 1,423, z nezaokroženim števcem je razlika do 1,423 pod 0,0006.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-3-oklepaj
besedilo: »Iz Brinellove enačbe izrazimo oklepaj: $D - \sqrt{D^2 - d^2} = \dfrac{0{,}102 \cdot 2F}{\pi D \cdot \mathrm{HB}} = \dfrac{6002}{\pi \cdot 10 \cdot 134{,}3} \approx 1{,}423$ (v mm).« -/
theorem naloga_3_oklepaj (F D d H : ℝ) (hd : 0 < d) (hD : d ≤ D) (hH : 0 < H) :
    (hb F D d = H ↔ D - √(D ^ 2 - d ^ 2) = 0.102 * (2 * F) / (π * D * H)) ∧ |0.102 * (2 * 29420) / (π * 10 * 134.3) - 1.423| < 0.0006 ∧
      |6002 / (π * 10 * 134.3) - 1.423| < 0.0005 := by
  have p := oklepaj_poz hd hD
  have q := pi_pos
  have r : 0 < D := by linarith
  have w := pi_meji
  refine ⟨?_, delj (by positivity) (by linarith) (by linarith), delj (by positivity) (by linarith) (by linarith)⟩
  rw [hb, div_eq_iff (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := naloga_3_oklepaj 29420 10 5 145 (by norm_num) (by norm_num) (by norm_num)

/-- Koren iz oklepaja: enačbi sta enakovredni.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-3-koren
besedilo: »Koren: $\sqrt{D^2 - d^2} = 10 - 1{,}423 = 8{,}577$ (v mm).« -/
theorem naloga_3_koren (d : ℝ) : (10 - √(10 ^ 2 - d ^ 2) = 1.423 ↔ √(10 ^ 2 - d ^ 2) = 10 - 1.423) ∧ (10 : ℝ) - 1.423 = 8.577 := by
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Vrednost premera; trdota z večanjem odtisa (do premera kroglice) strogo pada, zato zahteva Rₘ = 3,5·HB ≥ 470 pomeni d ≤ dₘ z dₘ ≈ 5,14 (največji dovoljeni premer).
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-3-premer
besedilo: »$d = \sqrt{100 - 8{,}577^2} = \sqrt{100 - 73{,}56} \approx 5{,}14$ (v mm). Večji odtis pomeni manjšo trdoto, zato mora biti $d \leq 5{,}14\,\mathrm{mm}$.« -/
theorem naloga_3_premer : |√(100 - 8.577 ^ 2) - 5.14| < 0.005 ∧ |(8.577 : ℝ) ^ 2 - 73.56| < 0.005 ∧ |√(100 - 73.56) - 5.14| < 0.005 ∧
    (∀ d e : ℝ, 0 < d → d < e → e ≤ 10 → hb 29420 10 e < hb 29420 10 d) ∧
      ∃ m, IsGreatest {d : ℝ | 0 < d ∧ d ≤ 10 ∧ 470 ≤ 3.5 * hb 29420 10 d} m ∧ |m - 5.14| < 0.005 := by
  have q := pi_pos
  have w := pi_meji
  refine ⟨kor (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_lt], kor (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_, ?_⟩
  · intro d e hd de he
    have p := oklepaj_poz hd (de.le.trans he)
    have r : √((10 : ℝ) ^ 2 - e ^ 2) < √(10 ^ 2 - d ^ 2) := Real.sqrt_lt_sqrt (by nlinarith) (by nlinarith)
    refine div_lt_div_of_pos_left (by norm_num) (by positivity) ?_
    exact mul_lt_mul_of_pos_left (by linarith) (by positivity)
  · obtain ⟨c, hc⟩ : ∃ c, c = 3.5 * (0.102 * (2 * 29420)) / (π * 10 * 470) := ⟨_, rfl⟩
    have c1 : |c - 1.4226| < 0.0002 := by rw [hc]; exact delj (by positivity) (by linarith) (by linarith)
    rw [abs_lt] at c1
    have key : ∀ d : ℝ, 0 < d → d ≤ 10 → (470 ≤ 3.5 * hb 29420 10 d ↔ d ≤ √(100 - (10 - c) ^ 2)) := fun d hd h => by
      have p := oklepaj_poz hd h
      have s0 : (0 : ℝ) ≤ 10 ^ 2 - d ^ 2 := by nlinarith
      have e1 : 470 ≤ 3.5 * hb 29420 10 d ↔ 10 - √(10 ^ 2 - d ^ 2) ≤ c := by
        rw [hb, hc, ← mul_div_assoc, le_div_iff₀ (by positivity), le_div_iff₀ (by positivity)]
        constructor <;> intro h <;> linarith
      rw [e1, Real.le_sqrt' hd, sub_le_comm, Real.le_sqrt' (by linarith)]
      constructor <;> intro h <;> linarith
    have k : |√(100 - (10 - c) ^ 2) - 5.14| < 0.005 := kor (by norm_num) (by norm_num) (by nlinarith) (by nlinarith)
    have k' := abs_lt.1 k
    refine ⟨_, ⟨⟨by linarith, by linarith, (key _ (by linarith) (by linarith)).2 le_rfl⟩, ?_⟩, k⟩
    rintro d ⟨h1, h2, h3⟩
    exact (key d h1 h2).1 h3

example := naloga_3_premer.2.2.2.1 4 5 (by norm_num) (by norm_num) (by norm_num)

/-- Udarno delo z odklonoma α₁ (pred) in α₂ (po): h = l(1 − cos α).
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-3-charpy
besedilo: »Charpy: iz $h = l(1 - \cos\alpha)$ sledi $h_1 - h_2 = l(\cos\alpha_2 - \cos\alpha_1)$, torej $\mathrm{KV} = m g\, l(\cos\alpha_2 - \cos\alpha_1)$.« -/
theorem naloga_3_charpy (m g l a b h₁ h₂ KV : ℝ) (hg : 0 ≤ g) (hl : 0 ≤ l) (h1 : h₁ = l * (1 - cos a)) (h2 : h₂ = l * (1 - cos b)) :
    h₁ - h₂ = l * (cos b - cos a) ∧ (Charpy m g h₁ h₂ KV ↔ KV = m * g * l * (cos b - cos a)) := by
  have e : h₁ - h₂ = l * (cos b - cos a) := by rw [h1, h2]; ring
  refine ⟨e, ?_⟩
  rw [charpy_iff hg (by rw [h1]; exact mul_nonneg hl (by linarith [cos_le_one a])) (by rw [h2]; exact mul_nonneg hl (by linarith [cos_le_one b])), e]
  constructor <;> intro h <;> rw [h] <;> ring

example := naloga_3_charpy 22 9.81 0.8 2.4 2 _ _ 5 (by norm_num) (by norm_num) rfl rfl

/-- Produkt mgl.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-3-stalni-del
besedilo: »$m g\, l = 22 \cdot 9{,}81 \cdot 0{,}80 \approx 172{,}7$ (v J).« -/
theorem naloga_3_stalni_del : |(22 : ℝ) * 9.81 * 0.80 - 172.7| < 0.05 := by norm_num [abs_lt]

/-- Pri +20 °C z danimi (zaokroženimi) kosinusi.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-3-toplo
besedilo: »Pri $+20\,^\circ\mathrm{C}$: $\cos 115° - \cos 140° = -0{,}423 + 0{,}766 = 0{,}343$, $\mathrm{KV} \approx 172{,}7 \cdot 0{,}343 \approx 59{,}2\,\mathrm{J}$.« -/
theorem naloga_3_toplo : (-0.423 : ℝ) + 0.766 = 0.343 ∧ |(172.7 : ℝ) * 0.343 - 59.2| < 0.05 ∧ |(22 : ℝ) * 9.81 * 0.80 * (-0.423 - -0.766) - 59.2| < 0.05 := by norm_num [abs_lt]

/-- Pri −20 °C z danimi (zaokroženimi) kosinusi.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-3-mraz
besedilo: »Pri $-20\,^\circ\mathrm{C}$: $-0{,}616 + 0{,}766 = 0{,}150$, $\mathrm{KV} \approx 172{,}7 \cdot 0{,}150 \approx 25{,}9\,\mathrm{J}$.« -/
theorem naloga_3_mraz : (-0.616 : ℝ) + 0.766 = 0.150 ∧ |(172.7 : ℝ) * 0.150 - 25.9| < 0.05 ∧ |(22 : ℝ) * 9.81 * 0.80 * (-0.616 - -0.766) - 25.9| < 0.05 := by norm_num [abs_lt]

/-- Sklep velja za vsak odklon a pred udarcem ter b (mraz) in c (toplo) po njem, katerih kosinusi se na tri decimalke ujemajo z danimi: udarno delo K v mrazu je pod 27 J,
udarno delo T pri sobni temperaturi je približno 59 J.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#naloga-3-odgovor
besedilo: »$25{,}9\,\mathrm{J} < 27\,\mathrm{J}$, jeklo zahteve pri $-20\,^\circ\mathrm{C}$ ne izpolni, čeprav ima pri sobni temperaturi $59\,\mathrm{J}$« -/
theorem naloga_3_odgovor (a b c K T : ℝ) (ha : |cos a - -0.766| ≤ 0.0005) (hb : |cos b - -0.616| ≤ 0.0005) (hc : |cos c - -0.423| ≤ 0.0005)
    (hK : Charpy 22 9.81 (0.80 * (1 - cos a)) (0.80 * (1 - cos b)) K) (hT : Charpy 22 9.81 (0.80 * (1 - cos a)) (0.80 * (1 - cos c)) T) :
    (25.9 : ℝ) < 27 ∧ K < 27 ∧ |T - 59| < 0.5 := by
  rw [(naloga_3_charpy 22 9.81 0.80 a _ _ _ _ (by norm_num) (by norm_num) rfl rfl).2] at hK hT
  rw [abs_le] at ha hb hc
  refine ⟨by norm_num, by rw [hK]; linarith [ha.1, hb.2], ?_⟩
  rw [hT, abs_lt]; constructor <;> linarith [ha.1, ha.2, hc.1, hc.2]

/-- pomozno -/
theorem arkus (x : ℝ) (h1 : -1 ≤ x) (h2 : x ≤ 1) : |cos (arccos x) - x| ≤ 0.0005 := by rw [cos_arccos h1 h2]; norm_num

example := naloga_3_odgovor (arccos (-0.766)) (arccos (-0.616)) (arccos (-0.423)) _ _ (arkus _ (by norm_num) (by norm_num)) (arkus _ (by norm_num) (by norm_num))
  (arkus _ (by norm_num) (by norm_num)) ((naloga_3_charpy 22 9.81 0.80 _ _ _ _ _ (by norm_num) (by norm_num) rfl rfl).2.2 rfl)
  ((naloga_3_charpy 22 9.81 0.80 _ _ _ _ _ (by norm_num) (by norm_num) rfl rfl).2.2 rfl)

/-! ## Korak za korakom s številkami -/

/-- pomozno -/
theorem vrstica (F x s e : ℝ) (h1 : (s - 0.05) * (π * 10 ^ 2 / 4) < F) (h2 : F < (s + 0.05) * (π * 10 ^ 2 / 4)) (h3 : x / 50 = e) :
    |F / presek 10 - s| < 0.05 ∧ x / 50 = e := ⟨nap (by norm_num) h1 h2, h3⟩

/-- Napetost in raztezek pri 5 kN.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#izpis-5
besedilo: »| 5 | 0,0152 | 63,7 | 0,000304 |« -/
theorem izpis_5 : |5000 / presek 10 - 63.7| < 0.05 ∧ (0.0152 : ℝ) / 50 = 0.000304 := by
  have := pi_meji; exact vrstica _ _ _ _ (by linarith) (by linarith) (by norm_num)

/-- Napetost in raztezek pri 10 kN.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#izpis-10
besedilo: »| 10 | 0,0303 | 127,3 | 0,000606 |« -/
theorem izpis_10 : |10000 / presek 10 - 127.3| < 0.05 ∧ (0.0303 : ℝ) / 50 = 0.000606 := by
  have := pi_meji; exact vrstica _ _ _ _ (by linarith) (by linarith) (by norm_num)

/-- Napetost in raztezek pri 15 kN.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#izpis-15
besedilo: »| 15 | 0,0455 | 191,0 | 0,000910 |« -/
theorem izpis_15 : |15000 / presek 10 - 191.0| < 0.05 ∧ (0.0455 : ℝ) / 50 = 0.000910 := by
  have := pi_meji; exact vrstica _ _ _ _ (by linarith) (by linarith) (by norm_num)

/-- Stolpec ε: vsi trije podaljški, deljeni s 50.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#izpis-raztezki
besedilo: »Vsak podaljšek deli z $L_0 = 50\,\mathrm{mm}$: dobiš stolpec $\varepsilon$.« -/
theorem izpis_raztezki : ([0.0152, 0.0303, 0.0455] : List ℝ).map (· / 50) = [0.000304, 0.000606, 0.000910] := by norm_num

/-- Naklon iz tretje vrstice; na cel GPa je 210.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#izpis-naklon
besedilo: »Naklon: $191{,}0 / 0{,}000910 \approx 210\,000\,\mathrm{MPa} = 210\,\mathrm{GPa}$. To je $E$.« -/
theorem izpis_naklon (E : ℝ) (h : Elast E 15000 10 50 0.0455) : |(191.0 : ℝ) / 0.000910 - 210000| < 500 ∧ |E - 210000| < 500 := by
  have a := abs_lt.1 izpis_15.1
  have b := (modul_iz_meritve _ _ _ _ _ (by norm_num) (by norm_num)).1 h
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [b, abs_lt]; norm_num at a ⊢; constructor <;> linarith [a.1, a.2]

example := izpis_naklon _ ((modul_iz_meritve _ _ _ _ _ (by norm_num) (by norm_num)).2 rfl)

/-- Meja tečenja iz sile 18,5 kN.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#izpis-meja-tecenja
besedilo: »$R_e = 18\,500 / 78{,}54 \approx 236\,\mathrm{MPa}$.« -/
theorem izpis_meja_tecenja : |18500 / presek 10 - 236| < 0.5 ∧ |(18500 : ℝ) / 78.54 - 236| < 0.5 := by
  have := pi_meji
  exact ⟨nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt]⟩

/-- Natezna trdnost iz sile 28,3 kN.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#izpis-trdnost
besedilo: »$R_m = 28\,300 / 78{,}54 \approx 360\,\mathrm{MPa}$.« -/
theorem izpis_trdnost : |28300 / presek 10 - 360| < 0.5 ∧ |(28300 : ℝ) / 78.54 - 360| < 0.5 := by
  have := pi_meji
  exact ⟨nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt]⟩

/-- Raztezek po pretrgu iz Lᵤ = 63 in L₀ = 50.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#izpis-pretrg
besedilo: »Po pretrgu je $L_u = 63\,\mathrm{mm}$: $A = 13/50 \cdot 100\,\% = 26\,\%$« -/
theorem izpis_pretrg (A : ℝ) : 63 = 50 * (1 + A / 100) ↔ A = 13 / 50 * 100 ∧ A = 26 := by
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨-, rfl⟩; norm_num

/-! ## Preveri se -/

/-- Diagram z začetkom v izhodišču ustreza Hookovemu zakonu na [0, e] natanko tedaj, ko ima vsaka njegova tetiva v tem delu naklon E.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#kviz-naklon
besedilo: »V elastičnem področju velja $\sigma = E\varepsilon$, zato je naklon ravnega dela $E$« -/
theorem kviz_naklon (s : ℝ → ℝ) (E e : ℝ) (h0 : s 0 = 0) (he : 0 ≤ e) :
    (∀ ε ∈ Icc 0 e, s ε = E * ε) ↔ ∀ a ∈ Icc 0 e, ∀ b ∈ Icc 0 e, a ≠ b → (s b - s a) / (b - a) = E := by
  constructor
  · intro h a ha b hb ab
    have : b - a ≠ 0 := sub_ne_zero.2 ab.symm
    rw [h a ha, h b hb]; field_simp
  · intro h ε hε
    rcases eq_or_ne ε 0 with rfl | hn
    · rw [h0, mul_zero]
    · have := h 0 ⟨le_rfl, he⟩ ε hε hn.symm
      rw [h0, sub_zero, sub_zero, div_eq_iff hn] at this
      exact this

example := kviz_naklon (fun x => 210000 * x) 210000 0.001 (by norm_num) (by norm_num)

/-- Napačni presek πd² da 112 MPa, kar je četrtina prave vrednosti.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#kviz-brez-cetrtine
besedilo: »To dobiš z $S_0 = \pi d_0^2$. Presek kroga je $\pi d_0^2/4$, sicer je štirikrat prevelik.« -/
theorem kviz_brez_cetrtine : |141000 / (π * 20 ^ 2) - 112| < 0.5 ∧ π * 20 ^ 2 = 4 * presek 20 ∧ presek 20 = π * 20 ^ 2 / 4 ∧ 141000 / (π * 20 ^ 2) ≠ 141000 / presek 20 := by
  have := pi_meji
  have p := pi_pos
  have q := presek_eq (d := 20) (by norm_num)
  refine ⟨delj (by positivity) (by linarith) (by linarith), by rw [q]; ring, q, ?_⟩
  rw [q, Ne, div_eq_div_iff (by positivity) (by positivity)]
  intro h; linarith

/-- Napačni presek d² = 400 da 352,5, zaokroženo 353 (točno na polovici zadnjega mesta), kar ni prava vrednost.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#kviz-kvadrat
besedilo: »To dobiš, če presek izračunaš kot $d_0^2 = 400\,\mathrm{mm^2}$, torej kot kvadrat namesto kroga.« -/
theorem kviz_kvadrat : (20 : ℝ) ^ 2 = 400 ∧ |(141000 : ℝ) / 400 - 353| ≤ 0.5 ∧ (141000 : ℝ) / 400 < 141000 / presek 20 := by
  have := pi_meji
  refine ⟨by norm_num, by norm_num [abs_le], ?_⟩
  have := (abs_lt.1 (nap (F := 141000) (d := 20) (x := 449) (e := 0.5) (by norm_num) (by linarith) (by linarith))).1
  norm_num; linarith

/-- Pravilni račun.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#kviz-trdnost
besedilo: »$S_0 = \pi \cdot 20^2/4 \approx 314{,}2\,\mathrm{mm^2}$, $R_m = 141\,000/314{,}2 \approx 449\,\mathrm{MPa}$.« -/
theorem kviz_trdnost : presek 20 = π * 20 ^ 2 / 4 ∧ |π * 20 ^ 2 / 4 - 314.2| < 0.05 ∧ |141000 / presek 20 - 449| < 0.5 ∧ |(141000 : ℝ) / 314.2 - 449| < 0.5 := by
  have := pi_meji
  exact ⟨presek_eq (by norm_num), by rw [abs_lt]; constructor <;> linarith, nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt]⟩

/-- Palica s premerom 10 mm pri 15 kN; študentov račun (presek 314, napetost 47,8) da štirikrat premalo.
trditev: UNI-UMFE-MEHTEH/mehanske-lastnosti-materialov#kviz-pravilni-racun
besedilo: »Pravilno: $S_0 = \pi \cdot 5^2 \approx 78{,}5\,\mathrm{mm^2}$, $\sigma \approx 191\,\mathrm{MPa}$. To je še vedno pod $R_e$« -/
theorem kviz_pravilni_racun : presek 10 = π * 5 ^ 2 ∧ |π * 5 ^ 2 - 78.5| < 0.05 ∧ |15000 / presek 10 - 191| < 0.5 ∧ 15000 / presek 10 < 235 ∧
    15000 / (π * 10 ^ 2) = 15000 / presek 10 / 4 ∧ |15000 / (π * 10 ^ 2) - 47.8| < 0.06 := by
  have := pi_meji
  have p := pi_pos
  have q := presek_eq (d := 10) (by norm_num)
  have a := nap (F := 15000) (d := 10) (x := 191) (e := 0.5) (by norm_num) (by linarith) (by linarith)
  refine ⟨by rw [q]; ring, by rw [abs_lt]; constructor <;> linarith, a, by linarith [(abs_lt.1 a).2], by rw [q]; field_simp,
    delj (by positivity) (by linarith) (by linarith)⟩

end Evklid.Lekcije.UNI_UMFE_MEHTEH.MehanskeLastnostiMaterialov
