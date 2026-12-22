/-
Obrazci generatorjev FIZ: sile (Newtonovi zakoni, klanec, trenje, vrvi in škripci), teža, prožnost, energija, moč,
gibalna količina in trki.

Kako brati izreke: predpostavke so Newtonovi zakoni, zakon o trenju (F_tr = k_tr·F_N), Hookov zakon (F = k·x), ohranitev
energije in gibalne količine ter to, kar pove naloga; obrazec iz njih sledi. Sile so zapisane po komponentah: vsota sil v
smeri gibanja je m·a, pravokotno nanjo 0. Količine so realna števila brez enot.
Ni v Leanu: da ti zakoni za resnična telesa veljajo (izkustvo), vrednosti konstant, zaokrožanje.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.FizSile

private theorem koren {x y : ℝ} (hx : 0 ≤ x) (h : x ^ 2 = y) : x = √y := by
  rw [← h, Real.sqrt_sq hx]

private theorem kot_s : Real.sin (Real.arcsin (3 / 5)) = 3 / 5 :=
  Real.sin_arcsin (by norm_num) (by norm_num)

private theorem kot_c : Real.cos (Real.arcsin (3 / 5)) = 4 / 5 := by
  rw [Real.cos_arcsin, show (1 : ℝ) - (3 / 5) ^ 2 = (4 / 5) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Teža in drugi Newtonov zakon -/

/-- Teža je F_g = m·g; na Luni in Marsu je drugačen le težni pospešek. Ko telo miruje, ga podlaga ali tehtnica drži
s silo N, ki je enaka teži (pritisna sila, vzmetna tehtnica).
obrazec: »F_p = m \cdot g«
obrazec: »m = \dfrac{F_g}{g}«
obrazec: »m = \dfrac{F_g}{g_M}«
obrazec: »F = F_g« -/
theorem teza (m g F N : ℝ) (hg : 0 < g) (h : F = m * g) (hN : N - F = m * 0) :
    N = m * g ∧ m = F / g ∧ N = F := by
  refine ⟨by linarith, by rw [h]; field_simp, by linarith⟩

example := teza 63 1.62 102.06 102.06 (by norm_num) (by norm_num) (by norm_num)

/-- Masa se sešteva; na vodoravni podlagi je pritisna sila enaka skupni teži.
obrazec: »m = m_1 + m_2«
obrazec: »m = m_1 + m_2 + m_3«
obrazec: »F_p = (m_1 + m_2) \cdot g« -/
theorem skupna_masa (g M₂ M₃ F₁ F₂ F : ℝ) (m : Fin 3 → ℝ) (h₂ : M₂ = ∑ i : Fin 2, m i.castSucc)
    (h₃ : M₃ = ∑ i, m i) (hF₁ : F₁ = m 0 * g) (hF₂ : F₂ = m 1 * g) (hF : F = F₁ + F₂) :
    M₂ = m 0 + m 1 ∧ M₃ = m 0 + m 1 + m 2 ∧ F = (m 0 + m 1) * g := by
  refine ⟨by simp [h₂, Fin.sum_univ_two], by simp [h₃, Fin.sum_univ_three], by rw [hF, hF₁, hF₂]; ring⟩

example := skupna_masa 10 46 90 160 300 460 (fun i => 16 + 14 * (i : ℝ)) (by norm_num [Fin.sum_univ_two])
  (by norm_num [Fin.sum_univ_three]) (by norm_num) (by norm_num) (by norm_num)

/-- Pri kemijski reakciji se atomi ohranijo: vrste i je v reaktantih n₁ i + n₂ i atomov, v produktu enako; atom ima maso a i.
obrazec: »m = m_1 + m_2« -/
theorem masa_produkta {ι : Type} (s : Finset ι) (n₁ n₂ n a : ι → ℝ) (m₁ m₂ m : ℝ) (h₁ : m₁ = ∑ i ∈ s, n₁ i * a i)
    (h₂ : m₂ = ∑ i ∈ s, n₂ i * a i) (h : m = ∑ i ∈ s, n i * a i) (hn : ∀ i ∈ s, n₁ i + n₂ i = n i) : m = m₁ + m₂ := by
  rw [h, h₁, h₂, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i hi => by rw [← hn i hi]; ring

example := masa_produkta (Finset.range 2) (fun i => 1 - i) (fun i => 2 * i) (fun i => 1 + i) (fun i => 12 + 4 * i) 12 32 44
  (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])
  (fun i _ => by ring)

/-- Rezultanta je F = m·a.
obrazec: »a = \dfrac{F}{m}«
obrazec: »m = \dfrac{F}{a}«
obrazec: »a = \dfrac{F_r}{m}«
obrazec: »a = \dfrac{F_x}{m}« -/
theorem drugi_newtonov (m a F : ℝ) (hm : 0 < m) (ha : 0 < a) (h : F = m * a) : a = F / m ∧ m = F / a := by
  subst h
  constructor <;> field_simp

example := drugi_newtonov 22 9 198 (by norm_num) (by norm_num) (by norm_num)

/-- Trenje kaže proti gibanju; rezultanta v vodoravni smeri je F − F_tr = m·a.
obrazec: »F_r = F - F_{tr}«
obrazec: »a = \dfrac{F - F_{tr}}{m}« -/
theorem rezultanta_s_trenjem (F Ftr f Fr m a : ℝ) (hm : 0 < m) (hf : f = -Ftr) (h : Fr = F + f)
    (h₂ : Fr = m * a) : Fr = F - Ftr ∧ a = (F - Ftr) / m := by
  refine ⟨by linarith, ?_⟩
  rw [eq_div_iff hm.ne']
  linarith

example := rezultanta_s_trenjem 197 187 (-187) 10 2 5 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Stalna hitrost pomeni pospešek 0 (prvi Newtonov zakon), zato je vsota sil 0.
obrazec: »F - F_u = 0«
obrazec: »F = F_{tr}«
obrazec: »F_{tr} = F« -/
theorem ravnovesje_uporov (F Fu m a : ℝ) (ha : a = 0) (h : F - Fu = m * a) : F - Fu = 0 ∧ F = Fu := by
  have : F - Fu = 0 := by rw [h, ha, mul_zero]
  exact ⟨this, by linarith⟩

example := ravnovesje_uporov 890 890 1200 0 (by norm_num) (by norm_num)

/-- Sili med telesoma sta nasprotno enaki, vsako telo pospešuje po drugem zakonu (velikosti).
obrazec: »F_1 = F_2 \;\Rightarrow\; m_1 a_1 = m_2 a_2«
obrazec: »a_2 = \dfrac{m_1 a_1}{m_2}« -/
theorem tretji_newtonov (F₁ F₂ m₁ m₂ a₁ a₂ : ℝ) (hm₂ : 0 < m₂) (h₁ : F₁ = m₁ * a₁) (h₂ : F₂ = m₂ * a₂) :
    (F₁ = F₂ → m₁ * a₁ = m₂ * a₂) ∧ (F₁ = F₂ → a₂ = m₁ * a₁ / m₂) := by
  refine ⟨fun h => by rw [← h₁, ← h₂, h], fun h => ?_⟩
  rw [← h₁, h, h₂]
  field_simp

example := tretji_newtonov 60 60 60 50 1 1.2 (by norm_num) (by norm_num) (by norm_num)

/-- Na osebo delujeta teža navzdol in sila podlage (vrvi) N navzgor. Pospešek a kaže navzdol (N₁) oziroma navzgor
(N₂).
obrazec: »m g - N = m a«
obrazec: »N = m (g - a)«
obrazec: »N - m g = m a«
obrazec: »N = m (g + a)«
obrazec: »F = m \cdot (g + a)« -/
theorem dvigalo (m g a R₁ R₂ N₁ N₂ : ℝ) (h₁ : R₁ = m * g + -N₁) (h₃ : R₁ = m * a) (h₂ : R₂ = N₂ + -(m * g))
    (h₄ : R₂ = m * a) : m * g - N₁ = m * a ∧ N₁ = m * (g - a) ∧ N₂ - m * g = m * a ∧ N₂ = m * (g + a) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := dvigalo 70 10 2 140 140 560 840 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zaboja se gibljeta skupaj z istim pospeškom; med njima deluje sila S (na prvega nazaj, na drugega naprej).
obrazec: »a = \dfrac{F}{m_1 + m_2}« -/
theorem dva_zaboja (F S m₁ m₂ a : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (h₁ : F - S = m₁ * a) (h₂ : S = m₂ * a) :
    a = F / (m₁ + m₂) := by
  rw [eq_div_iff (by positivity)]
  linarith

example := dva_zaboja 100 40 30 20 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Sestavljanje in razstavljanje sil -/

/-- Sili na isti premici, F₁ v pozitivni smeri. V isti smeri ima rezultanta velikost R, v nasprotni je S s
predznakom (velikost T).
obrazec: »F_R = F_1 + F_2«
obrazec: »F_R = |F_1 - F_2|«
obrazec: »F_R = F_1 - F_2«
obrazec: »F_2 = F_1 - F_R« -/
theorem vzporedne_sile (F₁ F₂ f₂ R S T : ℝ) (h₁ : 0 ≤ F₁) (h₂ : 0 ≤ F₂) (hR : R = |F₁ + F₂|) (hf : f₂ = -F₂)
    (hS : S = F₁ + f₂) (hT : T = |S|) : R = F₁ + F₂ ∧ T = |F₁ - F₂| ∧ S = F₁ - F₂ ∧ F₂ = F₁ - S := by
  refine ⟨by rw [hR, abs_of_nonneg (by positivity)], by rw [hT, hS, hf, sub_eq_add_neg], by linarith, by linarith⟩

example := vzporedne_sile 95 130 (-130) 225 (-35) 35 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num [abs_of_neg])

/-- V levo in v desno vleče več učencev; F_L in F_D sta vsoti njihovih sil, smer v desno je pozitivna.
obrazec: »F_R = F_\mathrm{D} - F_\mathrm{L}« -/
theorem vlecenje_vrvi (FL FD R : ℝ) {ι κ : Type} [Fintype ι] [Fintype κ] (l : ι → ℝ) (d : κ → ℝ)
    (hL : FL = ∑ i, l i) (hD : FD = ∑ i, d i) (hR : R = ∑ i, d i + ∑ i, -l i) : R = FD - FL := by
  rw [hR, hL, hD, Finset.sum_neg_distrib, sub_eq_add_neg]

example := vlecenje_vrvi 30 40 10 (fun i : Fin 3 => 10 + 0 * (i : ℝ)) (fun i : Fin 2 => 20 + 0 * (i : ℝ))
  (by norm_num) (by norm_num) (by norm_num)

/-- Sili F₁ in F₂ oklepata kot φ (F₁ v smeri osi x); velikost rezultante je dolžina vsote vektorjev.
obrazec: »F_r = \sqrt{F_1^2 + F_2^2 + 2F_1F_2\cos\varphi}« -/
theorem rezultanta_pod_kotom (F₁ F₂ φ R Rx Ry : ℝ) (hx : Rx = F₁ + F₂ * Real.cos φ) (hy : Ry = F₂ * Real.sin φ)
    (hR : 0 ≤ R) (h : R ^ 2 = Rx ^ 2 + Ry ^ 2) : R = √(F₁ ^ 2 + F₂ ^ 2 + 2 * F₁ * F₂ * Real.cos φ) := by
  refine koren hR ?_
  rw [h, hx, hy]
  linear_combination F₂ ^ 2 * Real.sin_sq_add_cos_sq φ

example := rezultanta_pod_kotom 3 5 (Real.pi / 2) (√34) 3 5 (by rw [Real.cos_pi_div_two]; norm_num)
  (by rw [Real.sin_pi_div_two]; norm_num) (Real.sqrt_nonneg _) (by norm_num)

/-- Pravokotni sili (kot 90° v `rezultanta_pod_kotom`): Pitagorov izrek; tretja sila v ravnovesju je po velikosti
enaka rezultanti.
obrazec: »F_r = \sqrt{F_1^2 + F_2^2}«
obrazec: »F_R = \sqrt{F_1^2 + F_2^2}«
obrazec: »F = \sqrt{F_1^2 + F_2^2}«
obrazec: »F_R^2 = F_1^2 + F_2^2«
obrazec: »F_2 = \sqrt{F_R^2 - F_1^2}«
obrazec: »F_3 = F_R« -/
theorem pravokotni_sili (F₁ F₂ R x₃ y₃ F₃ : ℝ) (h₂ : 0 ≤ F₂)
    (hR : R = √((F₁ + F₂ * Real.cos (Real.pi / 2)) ^ 2 + (F₂ * Real.sin (Real.pi / 2)) ^ 2))
    (hx : F₁ + 0 + x₃ = 0) (hy : 0 + F₂ + y₃ = 0) (hF₃ : F₃ = √(x₃ ^ 2 + y₃ ^ 2)) :
    R = √(F₁ ^ 2 + F₂ ^ 2) ∧ R ^ 2 = F₁ ^ 2 + F₂ ^ 2 ∧ F₂ = √(R ^ 2 - F₁ ^ 2) ∧ F₃ = R := by
  have h : R = √(F₁ ^ 2 + F₂ ^ 2) := by rw [hR]; simp
  have h' : R ^ 2 = F₁ ^ 2 + F₂ ^ 2 := by rw [h, Real.sq_sqrt (by positivity)]
  refine ⟨h, h', koren h₂ (by linarith), ?_⟩
  rw [hF₃, h, show x₃ = -F₁ by linarith, show y₃ = -F₂ by linarith, neg_sq, neg_sq]

example := pravokotni_sili 3 4 (√25) (-3) (-4) (√25) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Sila F pod kotom α glede na vodoravnico; cos α in sin α sta razmerji komponent in sile.
obrazec: »F_x = F \cos\alpha«
obrazec: »F_y = F \sin\alpha« -/
theorem komponenti_sile (F α Fx Fy : ℝ) (hF : 0 < F) (hx : Real.cos α = Fx / F) (hy : Real.sin α = Fy / F) :
    Fx = F * Real.cos α ∧ Fy = F * Real.sin α := by
  rw [hx, hy]
  constructor <;> field_simp

example := komponenti_sile 10 (Real.pi / 2) 0 10 (by norm_num) (by rw [Real.cos_pi_div_two]; norm_num)
  (by rw [Real.sin_pi_div_two]; norm_num)

/-- Vsaka polovica vrvi vleče s silo F pod kotom α; navpični komponenti skupaj nosita težo (ravnovesje).
obrazec: »2F\sin\alpha = F_g« -/
theorem plasc_na_vrvi (F α Fg : ℝ) (h : F * Real.sin α + F * Real.sin α - Fg = 0) :
    2 * F * Real.sin α = Fg := by
  linarith

example := plasc_na_vrvi 50 (Real.pi / 2) 100 (by rw [Real.sin_pi_div_two]; norm_num)

/-! ## Klanec in trenje -/

/-- Teža ima v osi klanca (navzdol) in pravokotni osi (v podlago) komponenti m·g·sin α in m·g·cos α: klanec je za α zasukan
koordinatni sistem, teža (0, −mg) se vanj preslika z zasukom. Podlaga drži ravnovesje pravokotno na klanec.
obrazec: »F_\parallel = m g \sin\alpha«
obrazec: »F_\parallel = mg\sin\alpha,\ F_N = mg\cos\alpha« -/
theorem teza_na_klancu (m g α Fp Fn N : ℝ) (hp : Fp = 0 * Real.cos α - -(m * g) * Real.sin α)
    (hn : Fn = -(0 * Real.sin α + -(m * g) * Real.cos α)) (hN : N - Fn = m * 0) :
    Fp = m * g * Real.sin α ∧ N = m * g * Real.cos α :=
  ⟨by rw [hp]; ring, by linarith⟩

example := teza_na_klancu 2 10 (Real.arcsin (3 / 5)) 12 16 16 (by rw [kot_s]; norm_num) (by rw [kot_c]; norm_num)
  (by norm_num)

/-- Vrv drži voziček v ravnovesju s silo F_max = mg·sin α (`teza_na_klancu`).
obrazec: »\sin\alpha = \dfrac{F_{max}}{m g}« -/
theorem najvecji_naklon (m g α F : ℝ) (hm : 0 < m) (hg : 0 < g) (h : F - m * g * Real.sin α = m * 0) :
    Real.sin α = F / (m * g) := by
  rw [eq_div_iff (by positivity)]
  linarith

example := najvecji_naklon 2 10 (Real.arcsin (3 / 5)) 12 (by norm_num) (by norm_num)
  (by rw [kot_s]; norm_num)

/-- Telo drsi po vodoravni podlagi (enakomerno ali pospešeno): navpično je ravnovesje F_N = mg, trenje je F_tr =
k_tr·F_N.
obrazec: »k_{tr} = \dfrac{F_{tr}}{F_N},\ F_N = m g«
obrazec: »F_{tr} = k_{tr}\, m g«
obrazec: »k_{tr} = \dfrac{F_{tr}}{F_p}« -/
theorem trenje_pri_drsenju (Ftr FN k m g : ℝ) (hFN : 0 < FN) (hN : FN - m * g = m * 0) (ht : Ftr = k * FN) :
    k = Ftr / FN ∧ FN = m * g ∧ Ftr = k * (m * g) := by
  have h : FN = m * g := by linarith
  exact ⟨by rw [ht]; field_simp, h, by rw [ht, h]⟩

example := trenje_pri_drsenju 60 200 0.3 20 10 (by norm_num) (by norm_num) (by norm_num)

/-- Pri stalni hitrosti je vodoravna sila F enaka trenju (`trenje_pri_drsenju`).
obrazec: »F = F_{tr} = k_{tr} \cdot F_N = k_{tr}\, m g«
obrazec: »F = k_{tr} \cdot m \cdot g«
obrazec: »F = F_{tr} = k_{tr} \cdot m \cdot g«
obrazec: »m = \dfrac{F}{k_{tr} \cdot g}«
obrazec: »k_{tr} = \dfrac{F}{m g}« -/
theorem enakomerna_vleka (F Ftr FN k m g : ℝ) (hk : 0 < k) (hm : 0 < m) (hg : 0 < g)
    (hN : FN - m * g = m * 0) (ht : Ftr = k * FN) (hF : F - Ftr = m * 0) :
    F = Ftr ∧ F = k * FN ∧ F = k * (m * g) ∧ m = F / (k * g) ∧ k = F / (m * g) := by
  obtain rfl : FN = m * g := by linarith
  obtain rfl : F = Ftr := by linarith
  subst ht
  refine ⟨rfl, rfl, rfl, ?_, ?_⟩ <;> field_simp

example := enakomerna_vleka 60 60 200 0.3 20 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Zavira samo trenje F_tr = k_tr·m·g, zato je m·a = k_tr·m·g.
obrazec: »a = k_{tr}\, g«
obrazec: »k_{tr} m g = m a \;\Rightarrow\; k_{tr} = \dfrac{a}{g}« -/
theorem zaviranje_s_trenjem (k m g a : ℝ) (hm : 0 < m) (hg : 0 < g) (h : m * a = k * (m * g)) :
    a = k * g ∧ k = a / g := by
  have h' : a = k * g := by
    have : m * (a - k * g) = 0 := by linarith
    linarith [(mul_eq_zero.mp this).resolve_left hm.ne']
  exact ⟨h', by rw [h']; field_simp⟩

example := zaviranje_s_trenjem 0.5 1200 10 5 (by norm_num) (by norm_num) (by norm_num)

/-- Vodoravna sila F, trenje k_tr·m·g proti gibanju.
obrazec: »ma = F - \mu m g« -/
theorem vleka_s_trenjem (F k m g a Ftr : ℝ) (ht : Ftr = k * (m * g)) (h : F - Ftr = m * a) :
    m * a = F - k * m * g := by
  linarith

example := vleka_s_trenjem 56 0.5 2 10 23 10 (by norm_num) (by norm_num)

/-- Sila lepenja je največ k_l·F_N. Dokler zaboj miruje, je vsota sil 0, zato je lepenje enako sili F.
obrazec: »F_{l,max} = k_l\, m g«
obrazec: »F_l = F \ \text{(če } F < F_{l,max})« -/
theorem lepenje (F Fl Fmax k m g N a : ℝ) (hN : N - m * g = m * 0) (hmax : Fmax = k * N)
    (hmir : F < Fmax → a = 0) (h : F - Fl = m * a) : Fmax = k * (m * g) ∧ (F < Fmax → Fl = F) := by
  refine ⟨by rw [hmax, show N = m * g by linarith], fun hF => ?_⟩
  rw [hmir hF] at h
  linarith

example := lepenje 51 51 90 0.6 15 10 150 0 (by norm_num) (by norm_num) (fun _ => rfl) (by norm_num)

/-- Predmet ravno še miruje: komponenta teže ob klancu je enaka največjemu lepenju k_l·N, N = mg·cos α
(`teza_na_klancu`).
obrazec: »mg\sin\alpha = k_l\, mg\cos\alpha«
obrazec: »k_l = \tan\alpha« -/
theorem tik_pred_zdrsom (m g k α N Fl : ℝ) (hm : 0 < m) (hg : 0 < g) (hα : 0 < Real.cos α)
    (hN : N = m * g * Real.cos α) (hl : Fl = k * N) (h : m * g * Real.sin α - Fl = m * 0) :
    m * g * Real.sin α = k * (m * g) * Real.cos α ∧ k = Real.tan α := by
  have h' : m * g * Real.sin α = k * (m * g) * Real.cos α := by rw [hl, hN] at h; linarith
  refine ⟨h', ?_⟩
  rw [Real.tan_eq_sin_div_cos, eq_div_iff hα.ne']
  have : m * g * (Real.sin α - k * Real.cos α) = 0 := by linarith
  linarith [(mul_eq_zero.mp this).resolve_left (by positivity)]

example := tik_pred_zdrsom 2 10 0.75 (Real.arcsin (3 / 5)) 16 12 (by norm_num) (by norm_num)
  (by rw [kot_c]; norm_num) (by rw [kot_c]; norm_num) (by norm_num) (by rw [kot_s]; norm_num)

/-- Ob klancu navzdol: mg·sin α − F_tr = m·a, F_tr = k_tr·N, N = mg·cos α (`teza_na_klancu`).
obrazec: »a = g(\sin\alpha - k_{tr}\cos\alpha)«
obrazec: »a = g(\sin\alpha - \mu \cos\alpha)«
obrazec: »m a = m g \sin\alpha - k_{tr} m g \cos\alpha« -/
theorem drsenje_po_klancu (m g k α N Ftr a : ℝ) (hm : 0 < m) (hN : N = m * g * Real.cos α)
    (ht : Ftr = k * N) (h : m * g * Real.sin α - Ftr = m * a) :
    m * a = m * g * Real.sin α - k * (m * g) * Real.cos α ∧ a = g * (Real.sin α - k * Real.cos α) := by
  have h' : m * a = m * g * Real.sin α - k * (m * g) * Real.cos α := by rw [ht, hN] at h; linarith
  refine ⟨h', mul_left_cancel₀ hm.ne' ?_⟩
  rw [h']
  ring

example := drsenje_po_klancu 2 10 0.5 (Real.arcsin (3 / 5)) 16 8 2 (by norm_num) (by rw [kot_c]; norm_num)
  (by norm_num) (by rw [kot_s]; norm_num)

/-- Enakomerno navzgor: trenje in komponenta teže kažeta navzdol, sila F navzgor, vsota je 0.
obrazec: »F = mg\sin\alpha + k_{tr}\, mg\cos\alpha« -/
theorem potiskanje_navzgor (F m g k α N Ftr : ℝ) (hN : N = m * g * Real.cos α) (ht : Ftr = k * N)
    (h : F - m * g * Real.sin α - Ftr = m * 0) : F = m * g * Real.sin α + k * (m * g) * Real.cos α := by
  rw [ht, hN] at h
  linarith

example := potiskanje_navzgor 20 2 10 0.5 (Real.arcsin (3 / 5)) 16 8 (by rw [kot_c]; norm_num) (by norm_num)
  (by rw [kot_s]; norm_num)

/-! ## Vrvi in škripci -/

/-- Klada m₁ drsi po mizi (trenje k·m₁·g), utež m₂ visi; lahka vrv ima povsod isto silo S in telesi isti pospešek.
R₂ je rezultanta na utež.
obrazec: »(m_1 + m_2) a = m_2 g - k_{tr} m_1 g«
obrazec: »a = \dfrac{(m_2 - k_{tr} m_1) g}{m_1 + m_2}«
obrazec: »a = \dfrac{(m_2 - \mu m_1) g}{m_1 + m_2}«
obrazec: »m_2 a = m_2 g - F_v« -/
theorem klada_in_utez (m₁ m₂ g k a S R₂ : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (h₁ : S - k * (m₁ * g) = m₁ * a)
    (h₂ : R₂ = m₂ * g + -S) (h₃ : R₂ = m₂ * a) :
    (m₁ + m₂) * a = m₂ * g - k * m₁ * g ∧ a = (m₂ - k * m₁) * g / (m₁ + m₂) ∧ m₂ * a = m₂ * g - S := by
  refine ⟨by linarith, ?_, by linarith⟩
  rw [eq_div_iff (by positivity)]
  linarith

example := klada_in_utez 3 2 10 (1 / 3) 2 16 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Uteži na lahki vrvi čez lahek škripec brez trenja: m₁ pada, m₂ se dviga z istim pospeškom; sila v vrvi je F.
obrazec: »a = \dfrac{(m_1 - m_2) g}{m_1 + m_2}«
obrazec: »F_v = m_2 (g + a) = \dfrac{2 m_1 m_2 g}{m_1 + m_2}«
obrazec: »T = \dfrac{2 m_1 m_2 g}{m_1 + m_2}« -/
theorem skripec (m₁ m₂ g a F : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (h₁ : m₁ * g - F = m₁ * a)
    (h₂ : F - m₂ * g = m₂ * a) :
    a = (m₁ - m₂) * g / (m₁ + m₂) ∧ F = m₂ * (g + a) ∧ F = 2 * m₁ * m₂ * g / (m₁ + m₂) := by
  have ha : a = (m₁ - m₂) * g / (m₁ + m₂) := by rw [eq_div_iff (by positivity)]; linarith
  have hF : F = m₂ * (g + a) := by linarith
  refine ⟨ha, hF, ?_⟩
  rw [hF, ha]
  field_simp
  ring

example := skripec 5 1 9 6 15 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Prožnost -/

/-- Hookov zakon F = k·x; v ravnovesju je sila vzmeti enaka teži obešene uteži.
obrazec: »k = \dfrac{F}{x}«
obrazec: »x = \dfrac{F}{k}«
obrazec: »k x = m g«
obrazec: »k\,x = m\,g«
obrazec: »k = \dfrac{m\,g}{x}«
obrazec: »x = \dfrac{m\,g}{k}«
obrazec: »m = \dfrac{k\,x}{g}« -/
theorem hookov_zakon (F k x m g : ℝ) (hk : 0 < k) (hx : 0 < x) (hg : 0 < g) (h : F = k * x)
    (h₂ : F - m * g = m * 0) :
    k = F / x ∧ x = F / k ∧ k * x = m * g ∧ k = m * g / x ∧ x = m * g / k ∧ m = k * x / g := by
  have h' : m * g = k * x := by linarith
  refine ⟨?_, ?_, h'.symm, ?_, ?_, ?_⟩
  · rw [h]; field_simp
  · rw [h]; field_simp
  · rw [h']; field_simp
  · rw [h']; field_simp
  · rw [← h']; field_simp

example := hookov_zakon 10 500 0.02 1 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Isti vzmeti: raztezek je sorazmeren s silo oziroma z maso.
obrazec: »x_2 = x_1 \cdot \dfrac{F_2}{F_1}«
obrazec: »\dfrac{x_2}{x_1} = \dfrac{m_2}{m_1}« -/
theorem razmerje_raztezkov (k g x₁ x₂ F₁ F₂ m₁ m₂ : ℝ) (hk : 0 < k) (hg : 0 < g) (hx₁ : 0 < x₁)
    (h₁ : F₁ = k * x₁) (h₂ : F₂ = k * x₂) (hm₁ : F₁ = m₁ * g) (hm₂ : F₂ = m₂ * g) :
    x₂ = x₁ * (F₂ / F₁) ∧ x₂ / x₁ = m₂ / m₁ := by
  have e₁ : m₁ = k * x₁ / g := by rw [← h₁, hm₁]; field_simp
  have e₂ : m₂ = k * x₂ / g := by rw [← h₂, hm₂]; field_simp
  refine ⟨by rw [h₁, h₂]; field_simp, by rw [e₁, e₂]; field_simp⟩

example := razmerje_raztezkov 100 10 0.1 0.2 10 20 1 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zaporedno: v obeh vzmeteh je ista sila F, raztezka se seštejeta. Za enaki vzmeti je k/2.
obrazec: »\dfrac{1}{k} = \dfrac{1}{k_1} + \dfrac{1}{k_2}«
obrazec: »k = \dfrac{k_1\,k_2}{k_1 + k_2}«
obrazec: »k_2 = \dfrac{k_1\,k}{k_1 - k}«
obrazec: »k_{eff} = \dfrac{k}{2}« -/
theorem zaporedni_vzmeti (F k k₁ k₂ x x₁ x₂ : ℝ) (hF : 0 < F) (hk : 0 < k) (hk₁ : 0 < k₁) (hk₂ : 0 < k₂)
    (h₁ : F = k₁ * x₁) (h₂ : F = k₂ * x₂) (hx : x = x₁ + x₂) (h : F = k * x) :
    1 / k = 1 / k₁ + 1 / k₂ ∧ k = k₁ * k₂ / (k₁ + k₂) ∧ k₂ = k₁ * k / (k₁ - k) ∧ (k₁ = k₂ → k = k₁ / 2) := by
  have e₁ : x₁ = F / k₁ := by rw [h₁]; field_simp
  have e₂ : x₂ = F / k₂ := by rw [h₂]; field_simp
  have e : x = F / k := by rw [h]; field_simp
  rw [e, e₁, e₂] at hx
  have a : k₁ * k₂ = k * (k₁ + k₂) := by field_simp at hx; linarith
  have b : 0 < k₁ - k := by
    have : k * k₂ < k₁ * k₂ := by nlinarith [mul_pos hk hk₁]
    linarith [lt_of_mul_lt_mul_right this hk₂.le]
  refine ⟨?_, ?_, ?_, ?_⟩
  · field_simp; linarith
  · rw [eq_div_iff (by positivity)]; linarith
  · rw [eq_div_iff b.ne']; linarith
  · rintro rfl
    have : k₁ * (k₁ - 2 * k) = 0 := by linarith
    linarith [(mul_eq_zero.mp this).resolve_left hk₁.ne']

example := zaporedni_vzmeti 60 20 30 60 3 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := zaporedni_vzmeti 60 15 30 30 4 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vzporedno: raztezek je isti, sili se seštejeta. Za enaki vzmeti je 2k.
obrazec: »k = k_1 + k_2«
obrazec: »k_{eff} = 2k« -/
theorem vzporedni_vzmeti (F k k₁ k₂ x F₁ F₂ : ℝ) (hx : 0 < x) (h₁ : F₁ = k₁ * x) (h₂ : F₂ = k₂ * x)
    (hF : F = F₁ + F₂) (h : F = k * x) : k = k₁ + k₂ ∧ (k₁ = k₂ → k = 2 * k₁) := by
  have : k = k₁ + k₂ := mul_right_cancel₀ hx.ne' (by linarith)
  exact ⟨this, fun e => by rw [this, ← e]; ring⟩

example := vzporedni_vzmeti 26 260 170 90 0.1 17 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

example := vzporedni_vzmeti 36 360 180 180 0.1 18 18 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Vzmet s koeficientom k razrežemo na n enakih delov: v celi vzmeti so deli vezani zaporedno, raztezek celote je vsota
raztezkov delov pri isti sili. Vsi deli vzporedno: raztezek je isti, sile se seštejejo.
obrazec: »k_{\text{d}} = n\,k«
obrazec: »k_{\text{v}} = n\,k_{\text{d}}« -/
theorem razrezana_vzmet (n : ℕ) (F k kd kv x y : ℝ) (hF : 0 < F) (hkd : 0 < kd) (hy : 0 < y) (h : F = k * x)
    (hx : x = ∑ _i : Fin n, F / kd) (hv : kv * y = ∑ _i : Fin n, kd * y) : kd = n * k ∧ kv = n * kd := by
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hx hv
  constructor
  · rw [hx] at h
    field_simp at h
    linarith
  · exact mul_right_cancel₀ hy.ne' (by linarith)

example := razrezana_vzmet 4 60 150 600 2400 0.4 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Finset.sum_const]) (by norm_num [Finset.sum_const])

/-! ## Delo, energija, moč -/

/-- Delo za raztezanje vzmeti je integral sile F = k·u po raztezku; toliko prožnostne energije ima vzmet. V skrajni legi
nihanja (v = 0) je to vsa energija nihanja.
obrazec: »W_{pr} = \dfrac{k x^2}{2}«
obrazec: »W = \dfrac{1}{2} k x_0^2« -/
theorem energija_vzmeti (k x W : ℝ) (h : W = ∫ u in (0 : ℝ)..x, k * u) : W = k * x ^ 2 / 2 := by
  rw [h, intervalIntegral.integral_const_mul, integral_id]
  ring

example := energija_vzmeti 200 0.1 1 (by rw [intervalIntegral.integral_const_mul, integral_id]; norm_num)

/-- Pri dvigu za h opravimo delo proti teži: sila mg na poti h.
obrazec: »E_p = m \cdot g \cdot h«
obrazec: »A = m g h«
obrazec: »h = \dfrac{E_p}{m \cdot g}« -/
theorem potencialna_energija (m g h F E : ℝ) (hm : 0 < m) (hg : 0 < g) (hF : F = m * g) (hE : E = F * h) :
    E = m * g * h ∧ h = E / (m * g) := by
  subst hF hE
  exact ⟨rfl, by field_simp⟩

example := potencialna_energija 16 10 25 160 4000 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kinetična energija je E = mv²/2 (v ≥ 0).
obrazec: »v = \sqrt{\dfrac{2 E_k}{m}}« -/
theorem hitrost_iz_kineticne (m v E : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (h : E = m * v ^ 2 / 2) :
    v = √(2 * E / m) := by
  exact koren hv (by rw [h]; field_simp)

example := hitrost_iz_kineticne 2 3 9 (by norm_num) (by norm_num) (by norm_num)

/-- E = mv²/2; masa se poveča j-krat, hitrost k-krat.
obrazec: »\dfrac{E_k'}{E_k} = \dfrac{(k v)^2}{v^2} = k^2«
obrazec: »\dfrac{E_k'}{E_k} = \dfrac{(j m)(k v)^2}{m v^2} = j \cdot k^2«
obrazec: »E_k' = k^2 \cdot E_k«
obrazec: »\dfrac{W_{k2}}{W_{k1}} = \left(\dfrac{v_2}{v_1}\right)^2« -/
theorem razmerje_kineticnih (m v j k E E₁ E₂ v₂ : ℝ) (hm : 0 < m) (hv : 0 < v) (h : E = m * v ^ 2 / 2)
    (h₁ : E₁ = m * v₂ ^ 2 / 2) (h₂ : E₂ = j * m * v₂ ^ 2 / 2) (hv₂ : v₂ = k * v) :
    E₁ / E = (k * v) ^ 2 / v ^ 2 ∧ E₁ / E = k ^ 2 ∧ E₂ / E = j * m * (k * v) ^ 2 / (m * v ^ 2) ∧
    E₂ / E = j * k ^ 2 ∧ E₁ = k ^ 2 * E ∧ E₁ / E = (v₂ / v) ^ 2 := by
  subst h h₁ h₂ hv₂
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> field_simp

example := razmerje_kineticnih 2 3 3 2 9 36 108 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Brez upora se vsota kinetične in potencialne energije ohrani; na začetku telo miruje na višini h.
obrazec: »W_p = W_k \;\Rightarrow\; m \cdot g \cdot h = \dfrac{m \cdot v^2}{2}«
obrazec: »m g h = \dfrac{m v^2}{2}«
obrazec: »v = \sqrt{2 \cdot g \cdot h}«
obrazec: »v = \sqrt{2 g h}«
obrazec: »m g h = \dfrac{m v^2}{2} \;\Rightarrow\; v = \sqrt{2 g h}« -/
theorem padec_z_visine (m g h v Wp Wk : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (hp : Wp = m * g * h)
    (hk : Wk = m * v ^ 2 / 2) (hE : m * 0 ^ 2 / 2 + Wp = Wk + m * g * 0) :
    Wp = Wk ∧ m * g * h = m * v ^ 2 / 2 ∧ v = √(2 * g * h) := by
  have h₁ : m * g * h = m * v ^ 2 / 2 := by rw [hp, hk] at hE; linarith
  refine ⟨by linarith, h₁, koren hv ?_⟩
  refine mul_left_cancel₀ hm.ne' ?_
  linarith

example := padec_z_visine 2 10 5 10 100 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Ohranitev energije pri metu v poljubni smeri: na začetku mv₀²/2, na višini h je mv²/2 + mgh. Pri navpičnem metu
je na najvišji točki H hitrost nič.
obrazec: »v = \sqrt{v_0^2 - 2 g h}«
obrazec: »\dfrac{m v_0^2}{2} = \dfrac{m v^2}{2} + m g h«
obrazec: »h = \dfrac{u^2}{2g}« -/
theorem met_z_energijo (m g h v₀ v H : ℝ) (hm : 0 < m) (hg : 0 < g) (hv : 0 ≤ v)
    (hE : m * v₀ ^ 2 / 2 + m * g * 0 = m * v ^ 2 / 2 + m * g * h) (hH : m * v₀ ^ 2 / 2 = m * g * H) :
    m * v₀ ^ 2 / 2 = m * v ^ 2 / 2 + m * g * h ∧ v = √(v₀ ^ 2 - 2 * g * h) ∧ H = v₀ ^ 2 / (2 * g) := by
  refine ⟨by linarith, koren hv (mul_left_cancel₀ hm.ne' (by linarith)), ?_⟩
  rw [eq_div_iff (by positivity)]
  refine mul_left_cancel₀ hm.ne' ?_
  linarith

example := met_z_energijo 2 10 15 20 10 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Klanec dolžine L z naklonom α: sin α je višina skozi dolžino.
obrazec: »h = L\sin\alpha« -/
theorem visina_na_klancu (h L α : ℝ) (hL : 0 < L) (hs : Real.sin α = h / L) : h = L * Real.sin α := by
  rw [hs]
  field_simp

example := visina_na_klancu 5 5 (Real.pi / 2) (by norm_num) (by rw [Real.sin_pi_div_two]; norm_num)

/-- Nihalo dolžine l: odklonjeno za α je za l·cos α pod obesiščem, v najnižji legi za l.
obrazec: »h = l(1 - \cos\alpha)«
obrazec: »h = L(1 - \cos\theta)« -/
theorem visina_nihala (l α y h : ℝ) (hy : y = l * Real.cos α) (hh : h = l - y) : h = l * (1 - Real.cos α) := by
  rw [hh, hy]
  ring

example := visina_nihala 2 (Real.pi / 2) 0 2 (by rw [Real.cos_pi_div_two]; norm_num) (by norm_num)

/-- Klanec dolžine L pod kotom α ima višino h = L·sin α. Delo trenja je sila k_tr·m·g·cos α na poti L; za toliko je
kinetična energija manjša od začetne potencialne.
obrazec: »A_{tr} = k_{tr}\, m g \cos\alpha \cdot L«
obrazec: »\dfrac{m v^2}{2} = m g h - A_{tr}« -/
theorem drsenje_z_izgubo (m g h k α L v N Ftr A : ℝ) (hh : h = L * Real.sin α) (hN : N = m * g * Real.cos α)
    (ht : Ftr = k * N) (hA : A = Ftr * L) (hE : m * g * h = m * v ^ 2 / 2 + A) :
    A = k * (m * g) * Real.cos α * L ∧ m * v ^ 2 / 2 = m * g * h - A ∧ h = L * Real.sin α := by
  exact ⟨by rw [hA, ht, hN]; ring, by linarith, hh⟩

example := drsenje_z_izgubo 2 10 3 0.5 (Real.arcsin (3 / 5)) 5 (√20) 16 8 40 (by rw [kot_s]; norm_num)
  (by rw [kot_c]; norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prožnostna energija vzmeti (`energija_vzmeti`) se v celoti spremeni v kinetično.
obrazec: »\dfrac{k x^2}{2} = \dfrac{m v^2}{2}«
obrazec: »v = x \sqrt{\dfrac{k}{m}}« -/
theorem vzmet_izstreli (k x m v Wp Wk : ℝ) (hm : 0 < m) (hx : 0 ≤ x) (hv : 0 ≤ v) (hp : Wp = k * x ^ 2 / 2)
    (hk : Wk = m * v ^ 2 / 2) (hE : Wp + 0 = 0 + Wk) : k * x ^ 2 / 2 = m * v ^ 2 / 2 ∧ v = x * √(k / m) := by
  have h : k * x ^ 2 / 2 = m * v ^ 2 / 2 := by rw [← hp, ← hk]; linarith
  refine ⟨h, ?_⟩
  have h' : v ^ 2 = x ^ 2 * (k / m) := by field_simp; linarith
  rw [koren hv h', Real.sqrt_mul (sq_nonneg x), Real.sqrt_sq hx]

example := vzmet_izstreli 200 0.1 2 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Prožnostna energija se porabi za delo trenja k_tr·m·g na poti s.
obrazec: »\dfrac{k x^2}{2} = k_{tr} m g s«
obrazec: »s = \dfrac{k x^2}{2 k_{tr} m g}« -/
theorem vzmet_in_trenje (k x μ m g s Ftr : ℝ) (hμ : 0 < μ) (hm : 0 < m) (hg : 0 < g)
    (ht : Ftr = μ * (m * g)) (hE : k * x ^ 2 / 2 - Ftr * s = 0) :
    k * x ^ 2 / 2 = μ * (m * g) * s ∧ s = k * x ^ 2 / (2 * μ * m * g) := by
  have h : k * x ^ 2 / 2 = μ * (m * g) * s := by rw [ht] at hE; linarith
  refine ⟨h, ?_⟩
  rw [eq_div_iff (by positivity)]
  linarith

example := vzmet_in_trenje 1000 0.1 0.5 1 10 1 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Utež pade z višine h nad vzmetjo in jo skrči za x: spusti se za h + x, na koncu miruje.
obrazec: »m g (h + x) = \dfrac{k x^2}{2}«
obrazec: »x = \dfrac{m g + \sqrt{(m g)^2 + 2 k m g h}}{k}« -/
theorem padec_na_vzmet (m g h k x W : ℝ) (hm : 0 < m) (hg : 0 < g) (hh : 0 < h) (hk : 0 < k) (hx : 0 < x)
    (hW : W = m * g * (h + x)) (hE : W = k * x ^ 2 / 2) :
    m * g * (h + x) = k * x ^ 2 / 2 ∧ x = (m * g + √((m * g) ^ 2 + 2 * k * m * g * h)) / k := by
  have h₁ : m * g * (h + x) = k * x ^ 2 / 2 := by rw [← hW, hE]
  have h₂ : 0 ≤ k * x - m * g := by
    have h₃ : 0 < m * g * h := by positivity
    have h₄ : 0 < x * (k * x / 2 - m * g) := by nlinarith
    nlinarith [(mul_pos_iff_of_pos_left hx).mp h₄, mul_pos hm hg]
  refine ⟨h₁, ?_⟩
  rw [← koren (x := k * x - m * g) h₂ (by nlinarith)]
  field_simp
  ring

example := padec_na_vzmet 1 10 0.4 100 0.4 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Moč je delo skozi čas; na poti s s stalno silo F je A = F·s, hitrost je v = s/t. Pri dvigu je A = mgh.
obrazec: »P = F v«
obrazec: »P = \dfrac{mgh}{t}«
obrazec: »P_k = \dfrac{m g h}{t}« -/
theorem moc (P A F s t v m g h Pd Ad : ℝ) (hP : P = A / t) (hA : A = F * s) (hv : v = s / t)
    (hPd : Pd = Ad / t) (hAd : Ad = m * g * h) : P = F * v ∧ Pd = m * g * h / t := by
  refine ⟨by rw [hP, hA, hv]; ring, by rw [hPd, hAd]⟩

example := moc 30 60 15 4 2 2 1 10 3 15 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Izkoristek je η = koristna moč (delo) skozi vloženo.
obrazec: »P_{el} = \dfrac{P_k}{\eta}«
obrazec: »P = \dfrac{A}{t \, \eta}« -/
theorem izkoristek (η Pk Pel A t : ℝ) (hη : 0 < η) (hPel : 0 < Pel) (h : η = Pk / Pel) (hA : Pk = A / t) :
    Pel = Pk / η ∧ Pel = A / (t * η) := by
  have h' : Pel = Pk / η := by
    have h₁ : Pk = η * Pel := by rw [h]; field_simp
    rw [h₁]
    field_simp
  refine ⟨h', ?_⟩
  rw [h', hA, div_div]

example := izkoristek 0.8 80 100 160 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Gibalna količina in trki -/

/-- Sunek sile je integral sile po času, pri stalni (povprečni) sili F·Δt. Pospešek je sprememba hitrosti v času Δt; po
F = m·a je sunek enak spremembi gibalne količine ΔG = m·v₂ − m·v₁.
obrazec: »\text{sunek} = F \Delta t = \Delta G«
obrazec: »F \Delta t = \Delta G«
obrazec: »\Delta p = F \Delta t«
obrazec: »F = \frac{\Delta p}{\Delta t}« -/
theorem sunek_sile (F m a v₁ v₂ dt dG sunek : ℝ) (hdt : 0 < dt) (hs : sunek = ∫ _t in (0 : ℝ)..dt, F)
    (ha : a = (v₂ - v₁) / dt) (hF : F = m * a) (hG : dG = m * v₂ - m * v₁) :
    sunek = F * dt ∧ F * dt = dG ∧ F = dG / dt := by
  subst ha hF hG
  refine ⟨?_, ?_, ?_⟩
  · rw [hs, intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_comm]
  · field_simp
  · field_simp

example := sunek_sile 160 80 2 1 5 2 320 _ (by norm_num) rfl (by norm_num) (by norm_num) (by norm_num)

/-- Izmed hitrosti pred sunkom in po njem je ena nič (ustavljanje ali brca), druga v; velikost spremembe je mv.
obrazec: »F \Delta t = \Delta G = m v«
obrazec: »F \Delta t = m v« -/
theorem sunek_iz_mirovanja (F m v₁ v₂ v dt dG : ℝ) (h : F * dt = dG) (hG : dG = |m * v₂ - m * v₁|)
    (hm : 0 ≤ m * v) (hv : (v₁ = v ∧ v₂ = 0) ∨ (v₁ = 0 ∧ v₂ = v)) : F * dt = dG ∧ dG = m * v := by
  refine ⟨h, ?_⟩
  rcases hv with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [hG, mul_zero, zero_sub, abs_neg, abs_of_nonneg hm]
  · rw [hG, mul_zero, sub_zero, abs_of_nonneg hm]

example := sunek_iz_mirovanja 700 0.44 0 14 14 0.0088 6.16 (by norm_num) (by norm_num) (by norm_num)
  (Or.inr ⟨rfl, rfl⟩)

/-- Plošček se odbije z enako hitrostjo nazaj: pred trkom −v, po trku +v (smer od stene je pozitivna).
obrazec: »\Delta G = m v - (-m v) = 2 m v« -/
theorem odboj (m v v₁ v₂ dG : ℝ) (h₁ : v₁ = -v) (h₂ : v₂ = v) (hG : dG = m * v₂ - m * v₁) :
    dG = m * v - -(m * v) ∧ dG = 2 * m * v := by
  subst h₁ h₂ hG
  constructor <;> ring

example := odboj 0.165 7 (-7) 7 2.31 (by norm_num) (by norm_num) (by norm_num)

/-- Med trkom na telesi delujeta nasprotni sili (tretji zakon) enak čas Δt; po `sunek_sile` je zato vsota gibalnih količin
pred trkom in po njem enaka.
obrazec: »m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'« -/
theorem ohranitev_gibalne (m₁ m₂ v₁ v₂ w₁ w₂ F₁ F₂ dt : ℝ) (h₁ : F₁ * dt = m₁ * w₁ - m₁ * v₁)
    (h₂ : F₂ * dt = m₂ * w₂ - m₂ * v₂) (h₃ : F₁ = -F₂) : m₁ * v₁ + m₂ * v₂ = m₁ * w₁ + m₂ * w₂ := by
  rw [h₃] at h₁
  linarith

example := ohranitev_gibalne 1 5 12 0 (-8) 4 (-200) 200 0.1 (by norm_num) (by norm_num) (by norm_num)

/-- Po trku se telesi gibljeta skupaj z isto hitrostjo u (w₁ = w₂ = u); gibalna količina se ohrani
(`ohranitev_gibalne`).
obrazec: »m_1 v_1 + m_2 v_2 = (m_1 + m_2) u« -/
theorem neprozni_trk (m₁ m₂ v₁ v₂ w₁ w₂ u : ℝ) (h : m₁ * v₁ + m₂ * v₂ = m₁ * w₁ + m₂ * w₂) (h₁ : w₁ = u)
    (h₂ : w₂ = u) : m₁ * v₁ + m₂ * v₂ = (m₁ + m₂) * u := by
  rw [h, h₁, h₂]
  ring

example := neprozni_trk 1 2 9 3 5 5 5 (by norm_num) (by norm_num) (by norm_num)

/-- Kot `neprozni_trk`, drugo telo pred trkom miruje.
obrazec: »m_1 v_1 = (m_1 + m_2)\, v«
obrazec: »m_1 v_1 = (m_1 + m_2)v«
obrazec: »m v = (m + M) V«
obrazec: »m v = (m + M) u« -/
theorem trk_z_mirujocim (m₁ m₂ v₁ v₂ u : ℝ) (hv : v₂ = 0) (h : m₁ * v₁ + m₂ * v₂ = m₁ * u + m₂ * u) :
    m₁ * v₁ = (m₁ + m₂) * u := by
  rw [hv] at h
  linarith

example := trk_z_mirujocim 1 5 12 0 2 (by norm_num) (by norm_num)

/-- Na začetku obe mirujeta (gibalna količina 0); po odrivu se gibljeta v nasprotnih smereh s hitrostma v₁ in v₂.
obrazec: »m_1 v_1 = m_2 v_2«
obrazec: »d = (v_1 + v_2)\, t« -/
theorem odriv (m₁ m₂ v₁ v₂ x₁ x₂ t d : ℝ) (h : m₁ * 0 + m₂ * 0 = m₁ * v₁ + m₂ * -v₂) (hx₁ : x₁ = v₁ * t)
    (hx₂ : x₂ = -v₂ * t) (hd : d = x₁ - x₂) : m₁ * v₁ = m₂ * v₂ ∧ d = (v₁ + v₂) * t := by
  refine ⟨by linarith, by rw [hd, hx₁, hx₂]; ring⟩

example := odriv 60 50 1 1.2 3 (-3.6) 3 6.6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Izgubljena kinetična energija je razlika pred trkom in po njem (skupna hitrost u).
obrazec: »\Delta W_k = \tfrac{1}{2} m_1 v_1^2 + \tfrac{1}{2} m_2 v_2^2 - \tfrac{1}{2}(m_1 + m_2) u^2« -/
theorem izguba_pri_trku (m₁ m₂ v₁ v₂ u W₁ W₂ dW : ℝ) (h₁ : W₁ = m₁ * v₁ ^ 2 / 2 + m₂ * v₂ ^ 2 / 2)
    (h₂ : W₂ = m₁ * u ^ 2 / 2 + m₂ * u ^ 2 / 2) (h : dW = W₁ - W₂) :
    dW = 1 / 2 * m₁ * v₁ ^ 2 + 1 / 2 * m₂ * v₂ ^ 2 - 1 / 2 * (m₁ + m₂) * u ^ 2 := by
  rw [h, h₁, h₂]
  ring

example := izguba_pri_trku 1 2 9 3 5 49.5 37.5 12 (by norm_num) (by norm_num) (by norm_num)

/-- Po trku se kinetična energija klade s kroglo spremeni v potencialno.
obrazec: »\dfrac{(m + M) V^2}{2} = (m + M) g h«
obrazec: »h = \dfrac{u^2}{2g}« -/
theorem balisticno_nihalo (m M g V h Wk Wp : ℝ) (hm : 0 < m) (hM : 0 < M) (hg : 0 < g)
    (hk : Wk = (m + M) * V ^ 2 / 2) (hp : Wp = (m + M) * g * h) (hE : Wk + 0 = 0 + Wp) :
    (m + M) * V ^ 2 / 2 = (m + M) * g * h ∧ h = V ^ 2 / (2 * g) := by
  have h₁ : (m + M) * V ^ 2 / 2 = (m + M) * g * h := by rw [← hk, ← hp]; linarith
  refine ⟨h₁, ?_⟩
  rw [eq_div_iff (by positivity)]
  refine mul_left_cancel₀ (show m + M ≠ 0 by positivity) ?_
  linarith

example := balisticno_nihalo 1 9 10 2 0.2 20 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Čelni prožni trk: ohranita se gibalna količina in kinetična energija; hitrosti se pri trku spremenita (w₁ ≠ v₁).
Razlika hitrosti zamenja predznak; če drugo telo miruje, dobimo hitrosti po trku.
obrazec: »v_1 - v_2 = v_2' - v_1'«
obrazec: »v_1' = \frac{m_1 - m_2}{m_1 + m_2}\,v_1«
obrazec: »v_2' = \frac{2 m_1}{m_1 + m_2}\,v_1«
obrazec: »v_2' = \dfrac{2 m_1}{m_1 + m_2} v_1« -/
theorem prozni_trk (m₁ m₂ v₁ v₂ w₁ w₂ : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hw : w₁ ≠ v₁)
    (hG : m₁ * v₁ + m₂ * v₂ = m₁ * w₁ + m₂ * w₂)
    (hW : m₁ * v₁ ^ 2 / 2 + m₂ * v₂ ^ 2 / 2 = m₁ * w₁ ^ 2 / 2 + m₂ * w₂ ^ 2 / 2) :
    v₁ - v₂ = w₂ - w₁ ∧ (v₂ = 0 → w₁ = (m₁ - m₂) / (m₁ + m₂) * v₁) ∧ (v₂ = 0 → w₂ = 2 * m₁ / (m₁ + m₂) * v₁) := by
  have h : v₁ - v₂ = w₂ - w₁ := by
    have h₁ : m₁ * (v₁ - w₁) = m₂ * (w₂ - v₂) := by linarith
    have h₂ : m₁ * (v₁ - w₁) * (v₁ + w₁) = m₂ * (w₂ - v₂) * (w₂ + v₂) := by linarith
    rw [← h₁] at h₂
    have h₃ : m₁ * (v₁ - w₁) ≠ 0 := mul_ne_zero hm₁.ne' (sub_ne_zero.mpr (Ne.symm hw))
    linarith [mul_left_cancel₀ h₃ h₂]
  refine ⟨h, ?_, ?_⟩ <;> rintro rfl <;> rw [div_mul_eq_mul_div, eq_div_iff (by positivity)]
  · linear_combination m₂ * h - hG
  · linear_combination -m₁ * h - hG

example := prozni_trk 1 5 12 0 (-8) 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Trk v ravnini: gibalna količina se ohrani kot vektor (količine s puščico so vektorji v ℝ²); enaki masi in mirujoča
druga krogla. Pri prožnem trku se ohrani še kinetična energija, m·‖v‖²/2.
obrazec: »\vec v_1 = \vec v_1' + \vec v_2'«
obrazec: »v_1^2 = v_1'^2 + v_2'^2« -/
theorem trk_enakih_krogel (m : ℝ) (hm : 0 < m) (v₁ w₁ w₂ : EuclideanSpace ℝ (Fin 2))
    (hG : m • v₁ + m • (0 : EuclideanSpace ℝ (Fin 2)) = m • w₁ + m • w₂)
    (hW : m * ‖v₁‖ ^ 2 / 2 + m * 0 ^ 2 / 2 = m * ‖w₁‖ ^ 2 / 2 + m * ‖w₂‖ ^ 2 / 2) :
    v₁ = w₁ + w₂ ∧ ‖v₁‖ ^ 2 = ‖w₁‖ ^ 2 + ‖w₂‖ ^ 2 := by
  refine ⟨smul_right_injective _ hm.ne' (by simpa [smul_add] using hG), mul_left_cancel₀ hm.ne' (by linarith)⟩

example := trk_enakih_krogel 1 (by norm_num) (EuclideanSpace.single 0 3 + EuclideanSpace.single 1 4)
  (EuclideanSpace.single 0 3) (EuclideanSpace.single 1 4) (by simp)
  (by simp only [EuclideanSpace.norm_sq_eq, Fin.sum_univ_two]; simp; norm_num)

/-- Sprememba gibalne količine kot vektor in sunek sile (drugi Newtonov zakon s hitrostjo pred stikom in po njem).
obrazec: »\Delta\vec p = m\,\vec v' - m\,\vec v«
obrazec: »\vec F\,\Delta t = \Delta\vec p« -/
theorem vektorski_sunek (m dt : ℝ) (hdt : dt ≠ 0) (v w a F p₁ p₂ dp : EuclideanSpace ℝ (Fin 2))
    (h₁ : p₁ = m • v) (h₂ : p₂ = m • w) (hp : p₁ + dp = p₂) (ha : a = dt⁻¹ • (w - v)) (hF : F = m • a) :
    dp = m • w - m • v ∧ dt • F = dp := by
  have h : dp = m • w - m • v := by rw [← h₁, ← h₂, ← hp, add_sub_cancel_left]
  refine ⟨h, ?_⟩
  rw [h, hF, ha, smul_comm dt m, smul_inv_smul₀ hdt, smul_sub]

example := vektorski_sunek 2 1 (by norm_num) (EuclideanSpace.single 0 3) 0 (-EuclideanSpace.single 0 3)
  (-((2 : ℝ) • EuclideanSpace.single 0 3)) ((2 : ℝ) • EuclideanSpace.single 0 3) 0
  (-((2 : ℝ) • EuclideanSpace.single 0 3)) rfl (by simp) (by simp) (by simp) (by simp)

/-- Pri odboju brez trenja se vzporedna komponenta hitrosti ohrani, pravokotna obrne predznak; Δp ima velikost
√(Δp_x² + Δp_y²).
obrazec: »\Delta p = 2 m v_\perp« -/
theorem odboj_pod_kotom (m vx vy wx wy dp : ℝ) (hm : 0 < m) (hy₀ : 0 ≤ vy) (hx : wx = vx) (hy : wy = -vy)
    (h : dp = √((m * wx - m * vx) ^ 2 + (m * wy - m * vy) ^ 2)) : dp = 2 * m * vy := by
  rw [h, hx, hy]
  exact (koren (by positivity) (by ring)).symm

example := odboj_pod_kotom 0.5 3 4 3 (-4) 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (koren (by norm_num) (by norm_num))

/-- A se giblje v smeri x, B v smeri y; po trku se sprimeta (hitrost v pod kotom α glede na x). Gibalna količina se
ohrani v vsaki smeri posebej.
obrazec: »p' = \sqrt{p_A^2 + p_B^2}«
obrazec: »v' = \frac{p'}{m_A + m_B}«
obrazec: »\tan\beta = \frac{p_B}{p_A}«
obrazec: »m_B v_B = (m_A + m_B)\,v'\sin\alpha«
obrazec: »m_A v_A = (m_A + m_B)\,v'\cos\alpha« -/
theorem pravokotni_trk (mA mB vA vB v α pA pB p : ℝ) (hmA : 0 < mA) (hmB : 0 < mB) (hvA : 0 < vA)
    (hv : 0 < v) (hA : pA = mA * vA + mB * 0) (hB : pB = mA * 0 + mB * vB) (hp : p = (mA + mB) * v)
    (hx : pA = (mA + mB) * (v * Real.cos α)) (hy : pB = (mA + mB) * (v * Real.sin α)) :
    p = √(pA ^ 2 + pB ^ 2) ∧ v = p / (mA + mB) ∧ Real.tan α = pB / pA ∧ mB * vB = (mA + mB) * v * Real.sin α ∧
    mA * vA = (mA + mB) * v * Real.cos α := by
  have hc : Real.cos α ≠ 0 := by
    intro h0
    rw [h0, hA] at hx
    have := mul_pos hmA hvA
    linarith
  refine ⟨koren (by rw [hp]; positivity) ?_, by rw [hp]; field_simp, ?_, by linarith, by linarith⟩
  · rw [hp, hx, hy]
    linear_combination -((mA + mB) * v) ^ 2 * Real.sin_sq_add_cos_sq α
  · rw [hx, hy, Real.tan_eq_sin_div_cos]
    field_simp

example := pravokotni_trk 1 1 4 3 2.5 (Real.arcsin (3 / 5)) 4 3 5 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [kot_c]; norm_num)
  (by rw [kot_s]; norm_num)

end Evklid.Generatorji.FizSile
