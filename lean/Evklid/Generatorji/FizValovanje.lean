/-
Obrazci generatorjev FIZ: valovanje, struna, zvok, Dopplerjev pojav, odboj in lom svetlobe, zrcala, leče, interferenca,
uklon in polarizacija.

Kako brati izreke: predpostavke so definicije (ν = 1/t₀, n = c/c', j = P/S) in zakoni (odbojni in lomni zakon, pogoj za
ojačitev in oslabitev cos(2πΔ/λ) = ±1, valovna enačba za vrv, projekcija električnega polja pri polarizatorju); poti žarkov
so opisane s podobnimi trikotniki. Goriščna razdalja zrcala in navidezna globina sta limiti za ozek snop. Koti s stopinjami v
obrazcu so v izreku v stopinjah, kadar nastopajo le v vsotah. Količine so realna števila brez enot. Ni v Leanu: da zakoni za
resnične pojave veljajo (izkustvo).
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.FizValovanje

private theorem koren {x y : ℝ} (hx : 0 ≤ x) (h : x ^ 2 = y) : x = √y := by
  rw [← h, Real.sqrt_sq hx]

private theorem cel_ge_one {n : ℤ} {x : ℝ} (hx : 0 < x) (h : (n : ℝ) = x) : (1 : ℝ) ≤ n := by
  have : (0 : ℤ) < n := by exact_mod_cast h ▸ hx
  exact_mod_cast this

private theorem cos_ena (l : ℝ) (hl : 0 < l) : IsLeast {x : ℝ | 0 < x ∧ Real.cos (2 * Real.pi * x / l) = 1} l := by
  have hπ := Real.pi_pos
  refine ⟨⟨hl, by rw [mul_div_assoc, div_self hl.ne', mul_one, Real.cos_two_pi]⟩, ?_⟩
  rintro x ⟨hx, h⟩
  obtain ⟨n, hn⟩ := (Real.cos_eq_one_iff _).mp h
  have h₁ : (n : ℝ) = x / l := by field_simp at hn ⊢; linarith
  have h₂ := cel_ge_one (by positivity) h₁
  rwa [h₁, le_div_iff₀ hl, one_mul] at h₂

private theorem sin_nic (l : ℝ) (hl : 0 < l) : IsLeast {x : ℝ | 0 < x ∧ Real.sin (2 * Real.pi * x / l) = 0} (l / 2) := by
  have hπ := Real.pi_pos
  refine ⟨⟨by positivity, by rw [show 2 * Real.pi * (l / 2) / l = Real.pi by field_simp, Real.sin_pi]⟩, ?_⟩
  rintro x ⟨hx, h⟩
  obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp h
  have h₁ : (n : ℝ) = 2 * x / l := by field_simp at hn ⊢; linarith
  have h₂ := cel_ge_one (by positivity) h₁
  rw [h₁, le_div_iff₀ hl] at h₂
  linarith

private theorem cos_minus (l : ℝ) (hl : 0 < l) :
    IsLeast {x : ℝ | 0 < x ∧ Real.cos (2 * Real.pi * x / l) = -1} (l / 2) := by
  have hπ := Real.pi_pos
  refine ⟨⟨by positivity, by rw [show 2 * Real.pi * (l / 2) / l = Real.pi by field_simp, Real.cos_pi]⟩, ?_⟩
  rintro x ⟨hx, h⟩
  refine (sin_nic l hl).2 ⟨hx, ?_⟩
  have := Real.sin_sq_add_cos_sq (2 * Real.pi * x / l)
  rw [h] at this
  exact pow_eq_zero_iff two_ne_zero |>.mp (by linarith)

private theorem cos_nic (l : ℝ) (hl : 0 < l) : IsLeast {x : ℝ | 0 < x ∧ Real.cos (2 * Real.pi * x / l) = 0} (l / 4) := by
  have hπ := Real.pi_pos
  refine ⟨⟨by positivity, by rw [show 2 * Real.pi * (l / 4) / l = Real.pi / 2 by field_simp; ring, Real.cos_pi_div_two]⟩, ?_⟩
  rintro x ⟨hx, h⟩
  obtain ⟨n, hn⟩ := Real.cos_eq_zero_iff.mp h
  have h₁ : ((2 * n + 1 : ℤ) : ℝ) = 4 * x / l := by push_cast; field_simp at hn ⊢; linarith
  have h₂ := cel_ge_one (by positivity) h₁
  rw [h₁, le_div_iff₀ hl] at h₂
  linarith

private theorem abs_cos_ena (l : ℝ) (hl : 0 < l) :
    IsLeast {x : ℝ | 0 < x ∧ |Real.cos (2 * Real.pi * x / l)| = 1} (l / 2) := by
  refine ⟨⟨by positivity, by rw [(cos_minus l hl).1.2]; norm_num⟩, ?_⟩
  rintro x ⟨hx, h⟩
  refine (sin_nic l hl).2 ⟨hx, ?_⟩
  have := Real.sin_sq_add_cos_sq (2 * Real.pi * x / l)
  rw [← sq_abs (Real.cos _), h] at this
  exact pow_eq_zero_iff two_ne_zero |>.mp (by linarith)

private theorem najnizja_frekvenca (c s : ℝ) (hc : 0 < c) (hs : 0 < s) :
    IsLeast {x : ℝ | 0 < x ∧ Real.cos (2 * Real.pi * s / (c / x)) = -1} (c / (2 * s)) := by
  have hπ := Real.pi_pos
  refine ⟨⟨by positivity, by
    rw [show 2 * Real.pi * s / (c / (c / (2 * s))) = Real.pi by field_simp, Real.cos_pi]⟩, ?_⟩
  rintro x ⟨hx, h⟩
  have e := (cos_minus (c / s) (by positivity)).2 ⟨hx, by
    rwa [show 2 * Real.pi * x / (c / s) = 2 * Real.pi * s / (c / x) by field_simp]⟩
  calc c / (2 * s) = c / s / 2 := by field_simp
    _ ≤ x := e

/-! ## Valovanje -/

/-- V enem nihajnem času t₀ napreduje valovanje za eno valovno dolžino; frekvenca je ν = 1/t₀. Velja za val na vrvi,
zvok in svetlobo.
obrazec: »c = \lambda \nu«
obrazec: »c = \lambda\,\nu«
obrazec: »\nu = \dfrac{c}{\lambda}«
obrazec: »v = f\lambda«
obrazec: »c = \lambda_1 \nu_1« -/
theorem hitrost_valovanja (c l ν t₀ : ℝ) (hl : 0 < l) (ht₀ : 0 < t₀) (hν : ν = 1 / t₀) (h : c = l / t₀) :
    c = l * ν ∧ ν = c / l := by
  subst hν h
  constructor <;> field_simp

example := hitrost_valovanja 12 6 2 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Val ima ob nekem času obliko cos(2πx/λ), greben je pri x = 0. Prvi naslednji greben je na razdalji g, prva dolina na
razdalji d. Pri stoječem valovanju ima odklon obliko sin(2πx/λ), prvi vozel za krajiščem je na razdalji v; merjeno od hrbta je
amplituda |cos(2πx/λ)|, sosednji hrbet je na razdalji b.
obrazec: »\lambda = d«
obrazec: »\lambda = 2d«
obrazec: »d = \dfrac{\lambda}{2}« -/
theorem razdalje_v_valu (l g d v b : ℝ) (hl : 0 < l)
    (hg : IsLeast {x : ℝ | 0 < x ∧ Real.cos (2 * Real.pi * x / l) = 1} g)
    (hd : IsLeast {x : ℝ | 0 < x ∧ Real.cos (2 * Real.pi * x / l) = -1} d)
    (hv : IsLeast {x : ℝ | 0 < x ∧ Real.sin (2 * Real.pi * x / l) = 0} v)
    (hb : IsLeast {x : ℝ | 0 < x ∧ |Real.cos (2 * Real.pi * x / l)| = 1} b) :
    l = g ∧ l = 2 * d ∧ v = l / 2 ∧ b = l / 2 := by
  have h₁ := hg.unique (cos_ena l hl)
  have h₂ := hd.unique (cos_minus l hl)
  have h₃ := hv.unique (sin_nic l hl)
  exact ⟨h₁.symm, by linarith, h₃, hb.unique (abs_cos_ena l hl)⟩

example := razdalje_v_valu 6 6 (6 / 2) (6 / 2) (6 / 2) (by norm_num) (cos_ena 6 (by norm_num)) (cos_minus 6 (by norm_num))
  (sin_nic 6 (by norm_num)) (abs_cos_ena 6 (by norm_num))

/-- Zvočnika nihata v fazi s frekvenco ν, hitrost zvoka je c, λ = c/ν. V točki se seštejeta vala z razliko poti s; oslabitev je
pri cos(2πs/λ) = −1. Najnižja frekvenca, pri kateri pride do nje, je ν.
obrazec: »\Delta s = \dfrac{\lambda}{2}« -/
theorem prva_oslabitev (c s ν l : ℝ) (hc : 0 < c) (hs : 0 < s) (hl : l = c / ν)
    (h : IsLeast {x : ℝ | 0 < x ∧ Real.cos (2 * Real.pi * s / (c / x)) = -1} ν) : s = l / 2 := by
  rw [hl, h.unique (najnizja_frekvenca c s hc hs)]
  field_simp

example := prva_oslabitev 340 2 (340 / (2 * 2)) 4 (by norm_num) (by norm_num) (by norm_num)
  (najnizja_frekvenca 340 2 (by norm_num) (by norm_num))

/-- Stoječe valovanje na vrvi dolžine L. Pri vpetem krajišču x = 0 je odklon sorazmeren s sin(2πx/λ). Drugo krajišče je
vpeto (odklon nič) ali prosto (hrbet, cos = 0).
obrazec: »L = n\dfrac{\lambda}{2}«
obrazec: »L = k\dfrac{\lambda}{2}«
obrazec: »L = (2n - 1)\dfrac{\lambda}{4}« -/
theorem stojece_valovanje (L l : ℝ) (hL : 0 < L) (hl : 0 < l) :
    (Real.sin (2 * Real.pi * L / l) = 0 → ∃ n : ℕ, 0 < n ∧ L = n * (l / 2)) ∧
      (Real.cos (2 * Real.pi * L / l) = 0 → ∃ n : ℕ, 0 < n ∧ L = (2 * n - 1) * (l / 4)) := by
  have hπ := Real.pi_pos
  constructor <;> intro h
  · obtain ⟨n, hn⟩ := Real.sin_eq_zero_iff.mp h
    have h₁ : (n : ℝ) = 2 * L / l := by field_simp at hn ⊢; linarith
    have h₂ : (0 : ℤ) < n := by exact_mod_cast h₁ ▸ (by positivity : 0 < 2 * L / l)
    lift n to ℕ using h₂.le
    refine ⟨n, by exact_mod_cast h₂, ?_⟩
    rw [Int.cast_natCast] at h₁
    rw [h₁]
    field_simp
  · obtain ⟨n, hn⟩ := Real.cos_eq_zero_iff.mp h
    have h₁ : ((2 * n + 1 : ℤ) : ℝ) = 4 * L / l := by push_cast; field_simp at hn ⊢; linarith
    have h₂ : (0 : ℤ) < 2 * n + 1 := by exact_mod_cast h₁ ▸ (by positivity : 0 < 4 * L / l)
    have h₃ : 0 ≤ n := by omega
    lift n to ℕ using h₃
    refine ⟨n + 1, by omega, ?_⟩
    push_cast at h₁ ⊢
    rw [show (2 * ((n : ℝ) + 1) - 1) = 2 * n + 1 by ring, h₁]
    field_simp

example := stojece_valovanje 3 2 (by norm_num) (by norm_num)

/-- Vpeta struna dolžine L ima v n-tem lastnem nihanju n hrbtov, vsak je dolg pol valovne dolžine (`razdalje_v_valu`);
osnovno nihanje ima en hrbet. Vozli so na koncih in med hrbti, vseh je n + 1. Hitrost c je pri vseh ista.
obrazec: »\nu_n = \dfrac{n\,c}{2L}«
obrazec: »\nu_n = \dfrac{n c}{2L}«
obrazec: »f_n = \dfrac{n v}{2L}«
obrazec: »\nu_n = n\,\nu_1«
obrazec: »\nu_k = k\nu_1«
obrazec: »\nu_1 = \dfrac{c}{2L}«
obrazec: »\lambda_1 = 2L«
obrazec: »n = N_{vozlov} - 1«
obrazec: »t_0 = \dfrac{1}{\nu_n}« -/
theorem lastna_nihanja (n N : ℕ) (L c l l₁ ν ν₁ t₀ : ℝ) (hn : 0 < n) (hL : 0 < L)
    (h : L = ∑ _i : Fin n, l / 2) (h₁ : L = l₁ / 2) (hc : c = l * ν) (hc₁ : c = l₁ * ν₁) (hN : N = n + 1)
    (hν : ν = 1 / t₀) :
    ν = n * c / (2 * L) ∧ ν = n * ν₁ ∧ ν₁ = c / (2 * L) ∧ l₁ = 2 * L ∧ n = N - 1 ∧ t₀ = 1 / ν := by
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have e₁ : l₁ = 2 * L := by linarith
  have e₂ : ν₁ = c / (2 * L) := by rw [hc₁, ← e₁]; have : l₁ ≠ 0 := by { rw [e₁]; positivity }
                                   field_simp
  have e₃ : l = 2 * L / n := by rw [h]; field_simp
  have e₄ : ν = n * c / (2 * L) := by rw [hc, e₃]; field_simp
  exact ⟨e₄, by rw [e₄, e₂]; ring, e₂, e₁, by omega, by rw [hν, one_div_one_div]⟩

example := lastna_nihanja 3 4 6 8 4 12 2 (2 / 3) 0.5 (by norm_num) (by norm_num)
  (by norm_num [Finset.sum_const]) (by norm_num) (by norm_num) (by norm_num) rfl (by norm_num)

/-- Točka strune niha kot cos(2πt/t₀); v ravni legi je prvič, ko je odklon nič.
obrazec: »t = \dfrac{t_0}{4}« -/
theorem do_ravne_lege (t₀ t : ℝ) (h₀ : 0 < t₀) (h : IsLeast {x : ℝ | 0 < x ∧ Real.cos (2 * Real.pi * x / t₀) = 0} t) :
    t = t₀ / 4 :=
  h.unique (cos_nic t₀ h₀)

example := do_ravne_lege 8 (8 / 4) (by norm_num) (cos_nic 8 (by norm_num))

/-- Val oblike g(x − ct) potuje po vrvi. Drugi Newtonov zakon za kratek kos vrvi (sila F, dolžinska gostota μ, majhni odmiki)
da valovno enačbo μ·y_tt = F·y_xx; val ni povsod raven (g'' ni povsod nič). Dolžinska gostota je μ = m/l.
obrazec: »c = \sqrt{\dfrac{F}{\mu}}«
obrazec: »c = \sqrt{\dfrac{F\,l}{m}}«
pogoj: »majhni odmiki vrvi« -/
theorem hitrost_na_vrvi (F μ m l c u : ℝ) (g g₁ g₂ : ℝ → ℝ) (yx yxx yt ytt : ℝ → ℝ → ℝ) (hμ : 0 < μ)
    (hm : μ = m / l) (hc : 0 ≤ c) (hg : ∀ s, HasDerivAt g (g₁ s) s) (hg₁ : ∀ s, HasDerivAt g₁ (g₂ s) s) (hu : g₂ u ≠ 0)
    (h₁ : ∀ x t, HasDerivAt (fun x => g (x - c * t)) (yx x t) x) (h₂ : ∀ x t, HasDerivAt (fun x => yx x t) (yxx x t) x)
    (h₃ : ∀ x t, HasDerivAt (fun t => g (x - c * t)) (yt x t) t) (h₄ : ∀ x t, HasDerivAt (fun t => yt x t) (ytt x t) t)
    (h : ∀ x t, μ * ytt x t = F * yxx x t) : c = √(F / μ) ∧ c = √(F * l / m) := by
  have dx : ∀ x t : ℝ, HasDerivAt (fun x => x - c * t) 1 x := fun x t => (hasDerivAt_id x).sub_const _
  have dt : ∀ x t : ℝ, HasDerivAt (fun t => x - c * t) (-c) t := fun x t => by
    simpa using ((hasDerivAt_id t).const_mul c).const_sub x
  have e₁ : ∀ x t, yx x t = g₁ (x - c * t) := fun x t => by
    simpa using (h₁ x t).unique ((hg _).comp x (dx x t))
  have e₂ : ∀ x t, yt x t = -c * g₁ (x - c * t) := fun x t => by
    rw [(h₃ x t).unique ((hg _).comp t (dt x t))]; ring
  have e₃ : yxx u 0 = g₂ u := by
    have := h₂ u 0
    simp only [e₁] at this
    simpa using this.unique ((hg₁ _).comp u (dx u 0))
  have e₄ : ytt u 0 = c ^ 2 * g₂ u := by
    have := h₄ u 0
    simp only [e₂] at this
    rw [this.unique (((hg₁ _).comp 0 (dt u 0)).const_mul (-c)), mul_zero, sub_zero]
    ring
  have k := h u 0
  rw [e₃, e₄] at k
  have k' : μ * c ^ 2 = F := mul_right_cancel₀ hu (by linarith)
  have r : c = √(F / μ) := koren hc (by rw [← k']; field_simp)
  refine ⟨r, ?_⟩
  rw [r]
  congr 1
  rw [hm, div_div_eq_mul_div]

private theorem kvadrat (s : ℝ) : HasDerivAt (fun s => s ^ 2) (2 * s) s := by simpa using hasDerivAt_pow 2 s

private theorem dvojni (s : ℝ) : HasDerivAt (fun s => 2 * s) 2 s := by simpa using (hasDerivAt_id s).const_mul (2 : ℝ)

private theorem premik (t x : ℝ) : HasDerivAt (fun x => x - 3 * t) 1 x := (hasDerivAt_id x).sub_const _

private theorem premik_t (x t : ℝ) : HasDerivAt (fun t => x - 3 * t) (-3) t := by
  simpa using ((hasDerivAt_id t).const_mul (3 : ℝ)).const_sub x

example := hitrost_na_vrvi 18 2 4 2 3 0 (fun s => s ^ 2) (fun s => 2 * s) (fun _ => 2) (fun x t => 2 * (x - 3 * t))
  (fun _ _ => 2) (fun x t => -6 * (x - 3 * t)) (fun _ _ => 18) (by norm_num) (by norm_num) (by norm_num)
  kvadrat dvojni (by norm_num) (fun x t => ((kvadrat _).comp x (premik t x)).congr_deriv (by ring))
  (fun x t => ((premik t x).const_mul 2).congr_deriv (by norm_num))
  (fun x t => ((kvadrat _).comp t (premik_t x t)).congr_deriv (by ring))
  (fun x t => ((premik_t x t).const_mul (-6)).congr_deriv (by norm_num)) (fun _ _ => by norm_num)

/-- Osnovna frekvenca je ν = c/(2L) (`lastna_nihanja`), hitrost c = √(F/μ) (`hitrost_na_vrvi`); struna je ista.
obrazec: »\dfrac{F'}{F} = \left(\dfrac{\nu'}{\nu}\right)^2« -/
theorem uglasevanje_strune (F₁ F₂ μ L c₁ c₂ ν₁ ν₂ : ℝ) (hF₁ : 0 < F₁) (hF₂ : 0 < F₂) (hμ : 0 < μ)
    (hL : 0 < L) (hc₁ : c₁ = √(F₁ / μ)) (hc₂ : c₂ = √(F₂ / μ)) (h₁ : ν₁ = c₁ / (2 * L))
    (h₂ : ν₂ = c₂ / (2 * L)) : F₂ / F₁ = (ν₂ / ν₁) ^ 2 := by
  have e₁ : c₁ ^ 2 = F₁ / μ := by rw [hc₁, Real.sq_sqrt (by positivity)]
  have e₂ : c₂ ^ 2 = F₂ / μ := by rw [hc₂, Real.sq_sqrt (by positivity)]
  have : ν₂ / ν₁ = c₂ / c₁ := by rw [h₁, h₂]; field_simp
  rw [this, div_pow, e₁, e₂]
  field_simp

example := uglasevanje_strune 1 4 1 0.5 1 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (koren (by norm_num) (by norm_num)) (by norm_num) (by norm_num)

/-- Isti hitrosti c ustreza pri dolžini L frekvenca ν₁, pri dolžini L' frekvenca ν₁' (ν₁ = c/(2L),
`lastna_nihanja`).
obrazec: »\dfrac{L'}{L} = \dfrac{\nu_1}{\nu_1'}« -/
theorem skrajsana_struna (c L L₂ ν ν₂ : ℝ) (hc : 0 < c) (hL : 0 < L) (hL₂ : 0 < L₂) (h₁ : ν = c / (2 * L))
    (h₂ : ν₂ = c / (2 * L₂)) : L₂ / L = ν / ν₂ := by
  subst h₁ h₂
  field_simp

example := skrajsana_struna 12 2 1 3 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Dopplerjev pojav -/

/-- Izvor odda val vsak t₀ = 1/ν; medtem se val oddalji za c·t₀, izvor pa premakne za v·t₀: pri približevanju je
razdalja med valovoma ct₀ − vt₀, pri oddaljevanju ct₀ + vt₀. Mirujoči opazovalec sliši frekvenco c skozi to
razdaljo.
obrazec: »\nu' = \dfrac{\nu}{1 - v/c}«
obrazec: »\nu' = \dfrac{\nu}{1 + v/c}«
obrazec: »\nu_1 = \dfrac{\nu}{1 - v/c}«
obrazec: »\nu_2 = \dfrac{\nu}{1 + v/c}«
obrazec: »\nu_1 = \dfrac{\nu}{1 - v/c},\ \nu_2 = \dfrac{\nu}{1 + v/c}«
obrazec: »v = c\,\dfrac{\nu_1 - \nu_2}{\nu_1 + \nu_2}«
obrazec: »f' = f \dfrac{v}{v - v_s}« -/
theorem gibanje_izvora (c v ν t₀ l₁ l₂ ν₁ ν₂ : ℝ) (hc : 0 < c) (ht₀ : 0 < t₀) (hv₀ : 0 ≤ v) (hv : v < c)
    (hν : ν = 1 / t₀) (h₁ : l₁ = c * t₀ - v * t₀) (h₂ : l₂ = c * t₀ + v * t₀) (g₁ : ν₁ = c / l₁)
    (g₂ : ν₂ = c / l₂) :
    ν₁ = ν / (1 - v / c) ∧ ν₂ = ν / (1 + v / c) ∧ v = c * ((ν₁ - ν₂) / (ν₁ + ν₂)) ∧ ν₁ = ν * (c / (c - v)) := by
  have a : 0 < c - v := by linarith
  have b : 0 < c + v := by linarith
  have e₁ : ν₁ = ν * (c / (c - v)) := by rw [g₁, h₁, hν, ← sub_mul]; field_simp
  have e₂ : ν₂ = ν * (c / (c + v)) := by rw [g₂, h₂, hν, ← add_mul]; field_simp
  have hν₀ : 0 < ν := by rw [hν]; positivity
  refine ⟨?_, ?_, ?_, e₁⟩
  · rw [e₁, show 1 - v / c = (c - v) / c by field_simp]; field_simp
  · rw [e₂, show 1 + v / c = (c + v) / c by field_simp]; field_simp
  · have s : ν₁ + ν₂ = 2 * ν * c * c / ((c - v) * (c + v)) := by rw [e₁, e₂]; field_simp; ring
    have r : ν₁ - ν₂ = 2 * ν * c * v / ((c - v) * (c + v)) := by rw [e₁, e₂]; field_simp; ring
    rw [s, r]
    field_simp

example := gibanje_izvora 4 2 1 1 2 6 2 (2 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Izvor miruje, valovi so λ = c/ν narazen. Opazovalcu, ki se jim približuje, gredo naproti s hitrostjo c + v, če
se oddaljuje, s c − v.
obrazec: »\nu' = \nu\left(1 + \dfrac{v}{c}\right)«
obrazec: »\nu' = \nu\left(1 - \dfrac{v}{c}\right)« -/
theorem gibanje_opazovalca (c v ν l ν₁ ν₂ : ℝ) (hc : 0 < c) (hν : 0 < ν) (hl : l = c / ν)
    (h₁ : ν₁ = (c + v) / l) (h₂ : ν₂ = (c - v) / l) : ν₁ = ν * (1 + v / c) ∧ ν₂ = ν * (1 - v / c) := by
  subst hl h₁ h₂
  constructor <;> field_simp

example := gibanje_opazovalca 4 1 8 0.5 10 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Stena sliši frekvenco približujočega se izvora ν' = ν/(1 − v/c) (`gibanje_izvora`) in jo odda nazaj; avto se tem
valovom približuje (`gibanje_opazovalca`).
obrazec: »\nu'' = \nu'\left(1 + \dfrac{v}{c}\right) = \nu\,\dfrac{c + v}{c - v}« -/
theorem odboj_od_stene (c v ν ν₁ ν₂ : ℝ) (hc : 0 < c) (hv : v < c) (h₁ : ν₁ = ν / (1 - v / c))
    (h₂ : ν₂ = ν₁ * (1 + v / c)) : ν₂ = ν₁ * (1 + v / c) ∧ ν₁ * (1 + v / c) = ν * ((c + v) / (c - v)) := by
  have a : 0 < c - v := by linarith
  refine ⟨h₂, ?_⟩
  rw [h₁, show 1 - v / c = (c - v) / c by field_simp]
  field_simp

example := odboj_od_stene 4 2 3 6 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Jakost zvoka -/

/-- Moč P se na razdalji r enakomerno porazdeli po krogli s površino 4πr².
obrazec: »j = \dfrac{P}{4\pi r^2}«
obrazec: »r = \sqrt{\dfrac{P}{4\pi j}}«
obrazec: »\dfrac{j_2}{j_1} = \left(\dfrac{r_1}{r_2}\right)^2« -/
theorem jakost_zvoka (P r₁ r₂ S₁ S₂ j₁ j₂ : ℝ) (hP : 0 < P) (hr₁ : 0 < r₁) (hr₂ : 0 < r₂)
    (hS₁ : S₁ = 4 * Real.pi * r₁ ^ 2) (hS₂ : S₂ = 4 * Real.pi * r₂ ^ 2) (h₁ : j₁ = P / S₁)
    (h₂ : j₂ = P / S₂) :
    j₁ = P / (4 * Real.pi * r₁ ^ 2) ∧ r₁ = √(P / (4 * Real.pi * j₁)) ∧ j₂ / j₁ = (r₁ / r₂) ^ 2 := by
  have hπ := Real.pi_pos
  subst hS₁ hS₂ h₁ h₂
  refine ⟨rfl, koren hr₁.le ?_, ?_⟩ <;> field_simp

example := jakost_zvoka (16 * Real.pi) 2 1 (16 * Real.pi) (4 * Real.pi) 1 4 (by positivity) (by norm_num)
  (by norm_num) (by ring) (by ring) (by field_simp) (by field_simp; norm_num)

/-- Neodvisni izvori: gostote energijskega toka N enakih naprav se seštejejo.
obrazec: »j = N j_1« -/
theorem enaki_izvori (N : ℕ) (j j₁ : ℝ) (h : j = ∑ _i : Fin N, j₁) : j = N * j₁ := by simp [h]

example := enaki_izvori 20 60 3 (by norm_num [Finset.sum_const])

/-! ## Svetloba v snovi, odboj -/

/-- Lomni količnik je n = c/c'. Frekvenca (in čas t₀) se pri prehodu ne spremeni, valovna dolžina je hitrost krat
t₀.
obrazec: »c' = \dfrac{c}{n}«
obrazec: »v = \dfrac{c}{n}«
obrazec: »\lambda = \dfrac{\lambda_0}{n}« -/
theorem svetloba_v_snovi (c c₁ n t₀ l₀ l : ℝ) (hc : 0 < c) (hc₁ : 0 < c₁) (hn : n = c / c₁)
    (h₀ : l₀ = c * t₀) (h : l = c₁ * t₀) : c₁ = c / n ∧ l = l₀ / n := by
  subst hn h₀ h
  constructor <;> field_simp

example := svetloba_v_snovi 12 8 1.5 2 24 16 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Koti v stopinjah. Vpadna pravokotnica je pravokotna na zrcalo, zato vpadni kot α in kot θ med žarkom in zrcalom
skupaj merita 90°. Odbojni zakon: α' = α. Kot med vpadnim in odbitim žarkom je α + α'.
obrazec: »\alpha = 90^\circ - \theta«
obrazec: »\alpha = 90^\circ - \beta«
obrazec: »\varphi = 2\alpha«
obrazec: »\gamma = 2\alpha«
obrazec: »\gamma = \alpha + \alpha' = 2\alpha« -/
theorem odboj_koti (α α₁ θ γ : ℝ) (hθ : θ + α = 90) (h : α₁ = α) (hγ : γ = α + α₁) :
    α = 90 - θ ∧ γ = α + α₁ ∧ γ = 2 * α := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := odboj_koti 30 30 60 60 (by norm_num) (by norm_num) (by norm_num)

/-- Žarek med zrcaloma in zrcali tvorijo trikotnik: ob zrcalih sta kota 90° − α₁ in 90° − α₂, tretji je pravi kot.
obrazec: »\alpha_2 = 90^\circ - \alpha_1« -/
theorem pravokotni_zrcali (α₁ α₂ θ₁ θ₂ : ℝ) (h₁ : θ₁ + α₁ = 90) (h₂ : θ₂ + α₂ = 90) (h : θ₁ + θ₂ + 90 = 180) :
    α₂ = 90 - α₁ := by
  linarith

example := pravokotni_zrcali 50 40 40 50 (by norm_num) (by norm_num) (by norm_num)

/-- Smeri merimo kot kote: žarek s, vpadna pravokotnica n₀. Pri zasuku zrcala za φ se za φ zasuče tudi pravokotnica,
stran od žarka.
obrazec: »\alpha = \alpha_0 + \varphi« -/
theorem zasuk_zrcala (s n₀ n₁ φ α₀ α : ℝ) (h₀ : α₀ = s - n₀) (h₁ : n₁ = n₀ - φ) (h : α = s - n₁) :
    α = α₀ + φ := by
  linarith

example := zasuk_zrcala 50 10 (-5) 15 40 55 (by norm_num) (by norm_num) (by norm_num)

/-- Odbiti žarek oklepa z mejo snovi kot 90° − α', lomljeni na drugi strani meje kot δ; meja leži med njima.
obrazec: »\gamma = (90^\circ - \alpha') + (90^\circ - \beta)«
obrazec: »\delta = 90^\circ - \beta« -/
theorem odbiti_in_lomljeni_zarek (α₁ β ε δ γ : ℝ) (h₁ : ε + α₁ = 90) (h₂ : δ + β = 90) (h : γ = ε + δ) :
    γ = 90 - α₁ + (90 - β) ∧ δ = 90 - β := by
  constructor <;> linarith

example := odbiti_in_lomljeni_zarek 75 41 15 49 64 (by norm_num) (by norm_num) (by norm_num)

/-- Žarek iz predmeta (razdalja a) zadene zrcalo na višini y pod vpadnim kotom α; odbiti žarek ima isti kot, njegov
podaljšek seka pravokotnico na razdalji b za zrcalom.
obrazec: »b = a«
obrazec: »d = a + b = 2a«
obrazec: »d = 2a« -/
theorem slika_v_ravnem_zrcalu (a b y α d : ℝ) (ha : 0 < a) (hb : 0 < b) (hy : 0 < y)
    (h₁ : Real.tan α = y / a) (h₂ : Real.tan α = y / b) (hd : d = a + b) : b = a ∧ d = a + b ∧ d = 2 * a := by
  have h : b = a := by rw [h₁, div_eq_div_iff ha.ne' hb.ne'] at h₂; exact mul_left_cancel₀ hy.ne' h₂
  exact ⟨h, hd, by rw [hd, h]; ring⟩

example := slika_v_ravnem_zrcalu 2 2 2 (Real.pi / 4) 4 (by norm_num) (by norm_num) (by norm_num)
  (by rw [Real.tan_pi_div_four]; norm_num) (by rw [Real.tan_pi_div_four]; norm_num) (by norm_num)

/-- Človek stoji x pred zrcalom, oči ima na višini o, teme na višini h. Žarek od čevljev se odbije na višini y,
žarek od temena na višini z; vpadni in odbojni kot sta enaka (isti tangens). Zrcalo sega od y do z.
obrazec: »y = \dfrac{h_o}{2}«
obrazec: »l = \dfrac{h}{2}«
obrazec: »h = \dfrac{H}{2}« -/
theorem najkrajse_zrcalo (x o h y z l : ℝ) (hx : 0 < x) (h₁ : y / x = (o - y) / x)
    (h₂ : (h - z) / x = (z - o) / x) (hl : l = z - y) : y = o / 2 ∧ l = h / 2 := by
  rw [div_left_inj₀ hx.ne'] at h₁ h₂
  constructor <;> linarith

example := najkrajse_zrcalo 2 150 160 75 155 80 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Sončni žarki so vzporedni (isti kot φ): višina proti senci je pri vseh predmetih enaka. Pri točkastem svetilu
sta predmet na razdalji a in senca na razdalji b pod istim kotom ψ.
obrazec: »\dfrac{H}{S} = \dfrac{h}{s}«
obrazec: »H = h \cdot \dfrac{S}{s}«
obrazec: »S = H \cdot \dfrac{s}{h}«
obrazec: »\dfrac{H}{h} = \dfrac{b}{a}«
obrazec: »a = b \cdot \dfrac{h}{H}« -/
theorem sence (H S h s φ a b h₁ H₁ ψ : ℝ) (hS : 0 < S) (hh : 0 < h) (hs : 0 < s) (ha : 0 < a) (hb : 0 < b)
    (hh₁ : 0 < h₁) (e₁ : Real.tan φ = H / S) (e₂ : Real.tan φ = h / s) (g₁ : Real.tan ψ = h₁ / a)
    (g₂ : Real.tan ψ = H₁ / b) :
    H / S = h / s ∧ H = h * (S / s) ∧ S = H * (s / h) ∧ H₁ / h₁ = b / a ∧ a = b * (h₁ / H₁) := by
  have k : H / S = h / s := by rw [← e₁, e₂]
  have k₁ : H = h * (S / s) := by rw [div_eq_iff hS.ne'] at k; rw [k]; ring
  have m₁ : H₁ = h₁ * b / a := by rw [g₁, eq_comm, div_eq_iff hb.ne'] at g₂; rw [g₂]; ring
  refine ⟨k, k₁, ?_, ?_, ?_⟩
  · rw [k₁]; field_simp
  · rw [m₁]; field_simp
  · rw [m₁]; field_simp

example := sence 4 4 1 1 (Real.pi / 4) 2 6 2 6 (Real.pi / 4) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by rw [Real.tan_pi_div_four]; norm_num)
  (by rw [Real.tan_pi_div_four]; norm_num) (by rw [Real.tan_pi_div_four]; norm_num)
  (by rw [Real.tan_pi_div_four]; norm_num)

/-! ## Lom svetlobe -/

/-- Lomni zakon n₁·sin α = n₂·sin β; iz zraka (n₁ = 1) v snov z lomnim količnikom n₂.
obrazec: »\sin\alpha = n \sin\beta«
obrazec: »n = \dfrac{\sin\alpha}{\sin\beta}« -/
theorem lomni_zakon (n₁ n₂ α β : ℝ) (hz : n₁ = 1) (h : n₁ * Real.sin α = n₂ * Real.sin β)
    (hβ : Real.sin β ≠ 0) : Real.sin α = n₂ * Real.sin β ∧ n₂ = Real.sin α / Real.sin β := by
  rw [hz, one_mul] at h
  exact ⟨h, by rw [h]; field_simp⟩

example := lomni_zakon 1 2 (Real.pi / 2) (Real.pi / 6) (by norm_num)
  (by rw [Real.sin_pi_div_two, Real.sin_pi_div_six]; norm_num) (by rw [Real.sin_pi_div_six]; norm_num)

/-- Pri mejnem kotu α je lomni kot β = 90° (lomni zakon). Svetilka v globini h: žarek pod kotom α do gladine ima
dolžino s in se vodoravno odmakne za r.
obrazec: »n_1 \sin\alpha_m = n_2 \sin 90^\circ«
obrazec: »\sin\alpha_m = \dfrac{n_2}{n_1}«
obrazec: »\sin\alpha_m = \dfrac{1}{n}«
obrazec: »\sin C = \dfrac{1}{n}«
obrazec: »r = h \tan\alpha_m«
obrazec: »R = h \tan C«
obrazec: »R = h \tan\alpha_m« -/
theorem mejni_kot (n₁ n₂ α β s h r : ℝ) (hn₁ : 0 < n₁) (hh : 0 < h) (hβ : β = Real.pi / 2)
    (hl : n₁ * Real.sin α = n₂ * Real.sin β) (hs : h = s * Real.cos α) (hr : r = s * Real.sin α) :
    n₁ * Real.sin α = n₂ * Real.sin (Real.pi / 2) ∧ Real.sin α = n₂ / n₁ ∧ (n₂ = 1 → Real.sin α = 1 / n₁) ∧
    r = h * Real.tan α := by
  have e₁ : n₁ * Real.sin α = n₂ * Real.sin (Real.pi / 2) := by rw [hl, hβ]
  have e₂ : Real.sin α = n₂ / n₁ := by
    rw [Real.sin_pi_div_two] at e₁
    rw [eq_div_iff hn₁.ne']
    linarith
  refine ⟨e₁, e₂, fun h => by rw [e₂, h], ?_⟩
  have hc : Real.cos α ≠ 0 := by
    intro h0
    rw [h0, mul_zero] at hs
    exact hh.ne' hs
  rw [hr, hs, Real.tan_eq_sin_div_cos]
  field_simp

example := mejni_kot 2 1 (Real.pi / 6) (Real.pi / 2) 2 (√3) 1 (by norm_num) (by positivity) rfl
  (by rw [Real.sin_pi_div_two, Real.sin_pi_div_six]; norm_num) (by rw [Real.cos_pi_div_six]; ring)
  (by rw [Real.sin_pi_div_six]; norm_num)

/-- Žarek prehodi v plošči debeline d pod lomnim kotom β pot p (p·cos β = d); od smeri vpadnega žarka se odkloni za
kot α − β.
obrazec: »s = \dfrac{d \sin(\alpha - \beta)}{\cos\beta}« -/
theorem planparalelna_plosca (d p α β s : ℝ) (hc : Real.cos β ≠ 0) (h₁ : p * Real.cos β = d)
    (h₂ : s = p * Real.sin (α - β)) : s = d * Real.sin (α - β) / Real.cos β := by
  rw [h₂, ← h₁]
  field_simp

example := planparalelna_plosca 1 2 (Real.pi / 2) (Real.pi / 3) 1 (by rw [Real.cos_pi_div_three]; norm_num)
  (by rw [Real.cos_pi_div_three]; norm_num)
  (by rw [show Real.pi / 2 - Real.pi / 3 = Real.pi / 6 by ring, Real.sin_pi_div_six]; norm_num)

private theorem prizma_min (n α β a b φ i : ℝ) (hn : 1 ≤ n) (hs : a + b = φ) (ha0 : 0 ≤ a) (hb0 : 0 ≤ b)
    (ha : a < Real.pi / 2) (hb : b < Real.pi / 2) (hα0 : 0 ≤ α) (hβ0 : 0 ≤ β) (hα : α ≤ Real.pi / 2) (hβ : β ≤ Real.pi / 2)
    (h₁ : Real.sin α = n * Real.sin a) (h₂ : Real.sin β = n * Real.sin b) (hi : i ≤ Real.pi / 2)
    (h : Real.sin i = n * Real.sin (φ / 2)) : 2 * i - φ ≤ (α - a) + (β - b) := by
  have hπ := Real.pi_pos
  have mono : ∀ x y : ℝ, 0 ≤ x → x < Real.pi / 2 → 0 ≤ y → Real.sin y = n * Real.sin x → x ≤ y := by
    intro x y hx hx' hy e
    by_contra hc
    have h₃ : Real.sin y < Real.sin x := Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) hx'.le (not_le.mp hc)
    have : 0 ≤ Real.sin x := Real.sin_nonneg_of_nonneg_of_le_pi hx (by linarith)
    nlinarith
  have k₁ := mono a α ha0 ha hα0 h₁
  have k₂ := mono b β hb0 hb hβ0 h₂
  have e₁ : Real.sin ((α + β) / 2) * Real.cos ((α - β) / 2) = n * (Real.sin (φ / 2) * Real.cos ((a - b) / 2)) := by
    have u := Real.sin_add_sin α β
    have v := Real.sin_add_sin a b
    rw [hs] at v; rw [h₁, h₂] at u; linear_combination (-1/2) * u + (n / 2) * v
  have e₂ : Real.sin ((α - β) / 2) * Real.cos ((α + β) / 2) = n * (Real.sin ((a - b) / 2) * Real.cos (φ / 2)) := by
    have u := Real.sin_sub_sin α β
    have v := Real.sin_sub_sin a b
    rw [hs] at v; rw [h₁, h₂] at u; linear_combination (-1/2) * u + (n / 2) * v
  suffices i ≤ (α + β) / 2 by linarith
  rcases eq_or_lt_of_le (show (α + β) / 2 ≤ Real.pi / 2 by linarith) with hh | hh
  · linarith
  have c₀ : 0 < Real.cos ((α + β) / 2) := Real.cos_pos_of_mem_Ioo ⟨by linarith, hh⟩
  have c₁ : Real.cos ((α + β) / 2) ≤ Real.cos (φ / 2) := Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) (by linarith)
  have q₀ : 0 < Real.cos ((a - b) / 2) := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have q₁ : 0 ≤ Real.cos ((α - β) / 2) := Real.cos_nonneg_of_mem_Icc ⟨by linarith, by linarith⟩
  have c₂ : Real.cos ((α + β) / 2) ≤ n * Real.cos (φ / 2) := by nlinarith
  have sq : Real.sin ((a - b) / 2) ^ 2 ≤ Real.sin ((α - β) / 2) ^ 2 := by
    have : (Real.sin ((a - b) / 2) * Real.cos ((α + β) / 2)) ^ 2 ≤ (Real.sin ((α - β) / 2) * Real.cos ((α + β) / 2)) ^ 2 := by
      rw [e₂, show n * (Real.sin ((a - b) / 2) * Real.cos (φ / 2)) = Real.sin ((a - b) / 2) * (n * Real.cos (φ / 2)) by ring, mul_pow, mul_pow]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ c₀.le c₂ 2) (sq_nonneg _)
    rw [mul_pow, mul_pow] at this
    exact le_of_mul_le_mul_right this (by positivity)
  have cc : Real.cos ((α - β) / 2) ≤ Real.cos ((a - b) / 2) := by
    refine (sq_le_sq₀ q₁ q₀.le).mp ?_
    rw [Real.cos_sq', Real.cos_sq']; linarith
  have s₀ : 0 ≤ Real.sin ((α + β) / 2) := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have fin : Real.sin i ≤ Real.sin ((α + β) / 2) := by
    refine le_of_mul_le_mul_right ?_ q₀
    rw [h]
    nlinarith [mul_le_mul_of_nonneg_left cc s₀]
  by_contra hc
  exact absurd (Real.sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) hi (not_le.mp hc)) (not_lt.mpr fin)

/-- Prizma s kotom φ iz snovi z lomnim količnikom n ≥ 1. Žarek jo prečka z notranjima kotoma a in b (a + b = φ, vsota kotov v
trikotniku), vpadni in izstopni kot sta α in β; na obeh mejah z zrakom velja lomni zakon. Odklon je (α − a) + (β − b). Med prehodi
z a, b ≥ 0 je odklon najmanjši pri simetričnem, kjer sta notranja kota enaka c, vpadni in izstopni kot pa enaka i.
obrazec: »\sin\alpha = n \sin\dfrac{\varphi}{2}«
obrazec: »\sin i = n \sin\dfrac{A}{2}«
obrazec: »\delta_{min} = 2\alpha - \varphi«
obrazec: »\delta_{min} = 2i - A« -/
theorem prizma (n φ i c δ : ℝ) (hn : 1 ≤ n) (hφ : 0 ≤ φ) (hφ' : φ < Real.pi) (hi₀ : 0 ≤ i) (hi : i ≤ Real.pi / 2)
    (hc : c + c = φ) (hl : 1 * Real.sin i = n * Real.sin c)
    (h : IsLeast {d : ℝ | ∃ α β a b, a + b = φ ∧ (0 ≤ a ∧ a < Real.pi / 2) ∧ (0 ≤ b ∧ b < Real.pi / 2) ∧
      (0 ≤ α ∧ α ≤ Real.pi / 2) ∧ (0 ≤ β ∧ β ≤ Real.pi / 2) ∧ 1 * Real.sin α = n * Real.sin a ∧
      1 * Real.sin β = n * Real.sin b ∧ d = (α - a) + (β - b)} δ) :
    Real.sin i = n * Real.sin (φ / 2) ∧ δ = 2 * i - φ := by
  rw [one_mul, show c = φ / 2 by linarith] at hl
  refine ⟨hl, h.unique ⟨⟨i, i, φ / 2, φ / 2, by ring, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, ⟨hi₀, hi⟩,
    ⟨hi₀, hi⟩, by rw [one_mul, hl], by rw [one_mul, hl], by ring⟩, ?_⟩⟩
  rintro d ⟨α, β, a, b, hs, ha, hb, hα, hβ, h₁, h₂, rfl⟩
  rw [one_mul] at h₁ h₂
  exact prizma_min n α β a b φ i hn hs ha.1 hb.1 ha.2 hb.2 hα.1 hβ.1 hα.2 hβ.2 h₁ h₂ hi hl

private theorem prizma_primer : Real.sin (Real.pi / 2) = 2 * Real.sin (Real.pi / 3 / 2) := by
  rw [show Real.pi / 3 / 2 = Real.pi / 6 by ring, Real.sin_pi_div_two, Real.sin_pi_div_six]; norm_num

example := prizma 2 (Real.pi / 3) (Real.pi / 2) (Real.pi / 3 / 2) (2 * (Real.pi / 2) - Real.pi / 3) (by norm_num) (by positivity)
  (by linarith [Real.pi_pos]) (by positivity) le_rfl (by ring) (by rw [one_mul]; exact prizma_primer)
  ⟨⟨Real.pi / 2, Real.pi / 2, Real.pi / 3 / 2, Real.pi / 3 / 2, by ring, ⟨by positivity, by linarith [Real.pi_pos]⟩,
    ⟨by positivity, by linarith [Real.pi_pos]⟩, ⟨by positivity, le_rfl⟩, ⟨by positivity, le_rfl⟩,
    by rw [one_mul]; exact prizma_primer, by rw [one_mul]; exact prizma_primer, by ring⟩, by
    rintro d ⟨α, β, a, b, hs, ha, hb, hα, hβ, h₁, h₂, rfl⟩
    rw [one_mul] at h₁ h₂
    exact prizma_min 2 α β a b _ _ (by norm_num) hs ha.1 hb.1 ha.2 hb.2 hα.1 hβ.1 hα.2 hβ.2 h₁ h₂ le_rfl prizma_primer⟩

/-- Pogled navpično v tekočino globine d. Žarek z dna pod kotom β do navpičnice izstopi pod kotom a(β) (lomni zakon); njegov
podaljšek seka navpičnico v globini D(β): D·tan a = d·tan β. Navidezna globina d' je limita za ozek snop (β → 0).
obrazec: »d' = \dfrac{d}{n}«
obrazec: »h' = \dfrac{h}{n}«
obrazec: »\Delta d = d - d'«
obrazec: »\Delta h = h - h'« -/
theorem navidezna_globina (n d d' dd : ℝ) (a D : ℝ → ℝ) (hn : 0 < n) (hl : ∀ᶠ β in nhdsWithin 0 {0}ᶜ, Real.sin (a β) = n * Real.sin β)
    (ha : Filter.Tendsto a (nhdsWithin 0 {0}ᶜ) (nhds 0)) 
    (hD : ∀ᶠ β in nhdsWithin 0 {0}ᶜ, D β * Real.tan (a β) = d * Real.tan β)
    (h : Filter.Tendsto D (nhdsWithin 0 {0}ᶜ) (nhds d')) (hdd : dd = d + -d') : d' = d / n ∧ dd = d - d' := by
  refine ⟨?_, by rw [hdd]; ring⟩
  have hid : Filter.Tendsto (fun β : ℝ => β) (nhdsWithin 0 {0}ᶜ) (nhds 0) := Filter.tendsto_id.mono_left nhdsWithin_le_nhds
  have hca : Filter.Tendsto (fun β => Real.cos (a β)) (nhdsWithin 0 {0}ᶜ) (nhds 1) := by
    have := (Real.continuous_cos.tendsto 0).comp ha
    rwa [Real.cos_zero] at this
  have hcb : Filter.Tendsto (fun β : ℝ => Real.cos β) (nhdsWithin 0 {0}ᶜ) (nhds 1) := by
    have := (Real.continuous_cos.tendsto 0).comp hid
    rwa [Real.cos_zero] at this
  have hlim : Filter.Tendsto (fun β => d * Real.cos (a β) / (n * Real.cos β)) (nhdsWithin 0 {0}ᶜ) (nhds (d * 1 / (n * 1))) :=
    (hca.const_mul d).div (hcb.const_mul n) (by simpa using hn.ne')
  rw [mul_one, mul_one] at hlim
  refine tendsto_nhds_unique (h.congr' ?_) hlim
  have hsmall : ∀ᶠ β : ℝ in nhdsWithin 0 {0}ᶜ, β ∈ Set.Ioo (-Real.pi) Real.pi :=
    nhdsWithin_le_nhds (Ioo_mem_nhds (by linarith [Real.pi_pos]) Real.pi_pos)
  filter_upwards [hca.eventually_ne one_ne_zero, hcb.eventually_ne one_ne_zero, hsmall, self_mem_nhdsWithin, hl, hD]
    with β h₁ h₂ h₃ h₄ h₅ k
  have hs : Real.sin β ≠ 0 := fun e => h₄ ((Real.sin_eq_zero_iff_of_lt_of_lt h₃.1 h₃.2).mp e)
  rw [Real.tan_eq_sin_div_cos, Real.tan_eq_sin_div_cos, h₅] at k
  field_simp at k ⊢
  linarith

private theorem pol_sinusa : ∀ᶠ β : ℝ in nhds 0, |2 * Real.sin β| < 1 := by
  have h : ContinuousAt (fun β : ℝ => |2 * Real.sin β|) 0 := by fun_prop
  exact h.eventually_lt continuousAt_const (by simp)

private theorem lomni_kot (β : ℝ) (h : |2 * Real.sin β| < 1) : Real.sin (Real.arcsin (2 * Real.sin β)) = 2 * Real.sin β :=
  Real.sin_arcsin (abs_lt.mp h).1.le (abs_lt.mp h).2.le

example := navidezna_globina 2 6 3 3 (fun β => Real.arcsin (2 * Real.sin β))
  (fun β => 6 * Real.cos (Real.arcsin (2 * Real.sin β)) / (2 * Real.cos β)) (by norm_num)
  (nhdsWithin_le_nhds (pol_sinusa.mono fun β h => lomni_kot β h))
  (by
    have h : ContinuousAt (fun β : ℝ => Real.arcsin (2 * Real.sin β)) 0 := by fun_prop
    have := h.tendsto
    rw [Real.sin_zero, mul_zero, Real.arcsin_zero] at this
    exact this.mono_left nhdsWithin_le_nhds)
  (nhdsWithin_le_nhds (pol_sinusa.mono fun β h => by
    have hc : Real.cos (Real.arcsin (2 * Real.sin β)) ≠ 0 := by
      rw [Real.cos_arcsin]
      exact (Real.sqrt_pos.mpr (by linarith [(sq_lt_one_iff_abs_lt_one _).mpr h])).ne'
    simp only [Real.tan_eq_sin_div_cos, lomni_kot β h]
    field_simp))
  (by
    have h : ContinuousAt (fun β : ℝ => 6 * Real.cos (Real.arcsin (2 * Real.sin β)) / (2 * Real.cos β)) 0 :=
      ContinuousAt.div (by fun_prop) (by fun_prop) (by norm_num)
    have := h.tendsto
    simp only [Real.sin_zero, mul_zero, Real.arcsin_zero, Real.cos_zero] at this
    rw [show (6 * 1 / (2 * 1) : ℝ) = 3 by norm_num] at this
    exact this.mono_left nhdsWithin_le_nhds) (by norm_num)

/-! ## Leče in zrcala -/

/-- Predmet višine y stoji a pred lečo ali zrcalom. Slika je tam, kjer se sekata žarek skozi središče leče (ali teme
zrcala) in žarek, ki pride vzporedno z osjo in gre skozi gorišče: na razdalji b je prvi na višini −y·b/a, drugi
na y·(1 − b/f). Pri razpršilni leči oz. zrcalu je f < 0, pri navidezni sliki b < 0. Višina slike je Y, povečava
M.
obrazec: »\dfrac{1}{f} = \dfrac{1}{a} + \dfrac{1}{b}«
obrazec: »\frac{1}{f} = \frac{1}{a} + \frac{1}{b}«
obrazec: »\dfrac{1}{f} = \dfrac{1}{u} + \dfrac{1}{v}«
obrazec: »\dfrac{y'}{y} = \dfrac{b}{a}«
obrazec: »\dfrac{S}{P} = \dfrac{b}{a}«
obrazec: »\frac{S}{P} = \frac{|b|}{a}«
obrazec: »\dfrac{h'}{h} = \dfrac{v}{u}«
obrazec: »b = M a«
obrazec: »v = m u«
obrazec: »\dfrac{b}{a} = k« -/
theorem enacba_lece (a b f y Y M w : ℝ) (ha : 0 < a) (hy : 0 < y) (hb : b ≠ 0) (h₁ : w = -(y * (b / a)))
    (h₂ : w = y * (1 - b / f)) (hY : Y = |w|) (hM : M = Y / y) :
    1 / f = 1 / a + 1 / b ∧ Y / y = |b| / a ∧ (0 < b → Y / y = b / a ∧ b = M * a ∧ b / a = M) := by
  have k : Y / y = |b| / a := by rw [hY, h₁, abs_neg, abs_mul, abs_div, abs_of_pos hy, abs_of_pos ha]; field_simp
  refine ⟨?_, k, fun hb₁ => ?_⟩
  · have e : -(b / a) = 1 - b / f := mul_left_cancel₀ hy.ne' (by rw [← h₂, h₁]; ring)
    have e₁ : b * (1 / f) = b * (1 / a + 1 / b) := by rw [mul_add, mul_one_div_cancel hb]; ring_nf; ring_nf at e; linarith
    exact mul_left_cancel₀ hb e₁
  · rw [abs_of_pos hb₁] at k
    exact ⟨k, by rw [hM, k]; field_simp, by rw [hM, k]⟩

example := enacba_lece 3 6 2 1 2 2 (-2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

example := enacba_lece 6 (-2) (-3) 3 1 (1 / 3) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Zelo oddaljen predmet (a → ∞): po enačbi leče nastane slika v gorišču, b = f. -/
theorem oddaljen_predmet (f b : ℝ) (B : ℝ → ℝ) (hB : ∀ᶠ a in Filter.atTop, 1 / f = 1 / a + 1 / B a) (hb : b ≠ 0)
    (h : Filter.Tendsto B Filter.atTop (nhds b)) : b = f := by
  have h₁ : Filter.Tendsto (fun a : ℝ => 1 / a + 1 / B a) Filter.atTop (nhds (0 + 1 / b)) :=
    (tendsto_const_nhds.div_atTop Filter.tendsto_id).add (tendsto_const_nhds.div h hb)
  rw [zero_add] at h₁
  have e := tendsto_nhds_unique (tendsto_const_nhds.congr' hB) h₁
  rwa [one_div, one_div, inv_inj, eq_comm] at e

example := oddaljen_predmet 2 2 (fun a => 2 * a / (a - 2))
  (by
    filter_upwards [Filter.eventually_gt_atTop 2] with a ha
    have : a - 2 ≠ 0 := by linarith
    have : a ≠ 0 := by linarith
    field_simp
    ring) (by norm_num)
  (by
    have h : Filter.Tendsto (fun a : ℝ => 2 + 4 / (a - 2)) Filter.atTop (nhds (2 + 0)) :=
      tendsto_const_nhds.add (tendsto_const_nhds.div_atTop (Filter.tendsto_atTop_add_const_right _ (-2) Filter.tendsto_id))
    rw [add_zero] at h
    refine h.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop 2] with a ha
    have : a - 2 ≠ 0 := by linarith
    field_simp
    ring)

/-- Enačba leče 1/f = 1/a + 1/b (`enacba_lece`).
obrazec: »a = 2f \Rightarrow b = 2f« -/
theorem predmet_v_dvojni_goriscni_razdalji (a b f : ℝ) (hf : 0 < f) (h : 1 / f = 1 / a + 1 / b) :
    a = 2 * f → b = 2 * f := by
  rintro rfl
  have : 1 / b = 1 / (2 * f) := by rw [eq_sub_of_add_eq' h.symm]; field_simp; norm_num
  rwa [one_div, one_div, inv_inj] at this

example := predmet_v_dvojni_goriscni_razdalji 60 60 30 (by norm_num) (by norm_num)

/-- Lomnost je D = 1/f (f v metrih); enačba leče je 1/f = 1/a + 1/b (`enacba_lece`).
obrazec: »f = \dfrac{1}{j}«
obrazec: »\frac{1}{b} = D - \frac{1}{a}« -/
theorem lomnost (a b f D : ℝ) (hD : D = 1 / f) (h : 1 / f = 1 / a + 1 / b) : f = 1 / D ∧ 1 / b = D - 1 / a := by
  exact ⟨by rw [hD, one_div_one_div], by linarith⟩

example := lomnost 3 6 2 0.5 (by norm_num) (by norm_num)

/-- Prva leča da sliko na razdalji b₁; ta je za drugo lečo navidezni predmet na razdalji −b₁. Obe skupaj preslikata
a v b.
obrazec: »\dfrac{1}{f} = \dfrac{1}{f_1} + \dfrac{1}{f_2}« -/
theorem stik_dveh_lec (a b b₁ f f₁ f₂ : ℝ) (h₁ : 1 / f₁ = 1 / a + 1 / b₁) (h₂ : 1 / f₂ = 1 / -b₁ + 1 / b)
    (h : 1 / f = 1 / a + 1 / b) : 1 / f = 1 / f₁ + 1 / f₂ := by
  rw [h, h₁, h₂, one_div_neg_eq_neg_one_div]
  ring

example := stik_dveh_lec 3 2 6 1.2 2 3 (by norm_num) (by norm_num) (by norm_num)

/-- Žarek, vzporeden z osjo, zadene okroglo zrcalo s polmerom r pod vpadnim kotom α. Odbiti žarek (odbojni zakon) tvori z osjo
enakokrak trikotnik s krakoma x in osnovnico r: 2x·cos α = r; os seka na razdalji r − x od temena. Gorišče je limita za žarke
blizu osi (α → 0). Izbočeno zrcalo ima gorišče na drugi strani, zato je f negativna (fi).
obrazec: »f = \frac{r}{2}«
obrazec: »f = \dfrac{R}{2}«
obrazec: »R = 2f«
obrazec: »f = -\frac{r}{2}« -/
theorem gorisce_zrcala (r f fi : ℝ) (x : ℝ → ℝ) (h : ∀ α, Real.cos α ≠ 0 → 2 * x α * Real.cos α = r)
    (hf : Filter.Tendsto (fun α => r - x α) (nhds 0) (nhds f)) (hi : fi = -f) :
    f = r / 2 ∧ r = 2 * f ∧ fi = -(r / 2) := by
  have hc : Filter.Tendsto (fun α : ℝ => Real.cos α) (nhds 0) (nhds 1) := by
    simpa using Real.continuous_cos.tendsto 0
  have hl : Filter.Tendsto (fun α : ℝ => r - r / (2 * Real.cos α)) (nhds 0) (nhds (r - r / (2 * 1))) :=
    tendsto_const_nhds.sub (tendsto_const_nhds.div (hc.const_mul 2) (by norm_num))
  have e : f = r / 2 := by
    refine (tendsto_nhds_unique (hf.congr' ?_) hl).trans (by ring)
    filter_upwards [hc.eventually_ne one_ne_zero] with α hα
    rw [← h α hα]
    field_simp
  exact ⟨e, by linarith, by rw [hi, e]⟩

example := gorisce_zrcala 4 2 (-2) (fun α => 4 / (2 * Real.cos α)) (fun α hα => by field_simp)
  (by
    have h : ContinuousAt (fun α : ℝ => 4 - 4 / (2 * Real.cos α)) 0 :=
      continuousAt_const.sub (continuousAt_const.div (by fun_prop) (by norm_num))
    have := h.tendsto
    rwa [Real.cos_zero, show (4 - 4 / (2 * 1) : ℝ) = 2 by norm_num] at this) (by norm_num)

/-- Dogovor s predznaki: razdalje merimo od temena v smeri vpadne svetlobe, zato je u < 0; slika pred zrcalom ima v
< 0. Žarek skozi teme se odbije simetrično: na mestu v je na višini −h·v/u. Žarek, vzporeden z osjo, gre po
odboju skozi gorišče: na mestu v je na višini h·(1 − v/f). Slika je v njunem presečišču, na višini h'.
obrazec: »m = -\dfrac{v}{u} = \dfrac{h'}{h}«
obrazec: »m = -\dfrac{v}{u}«
obrazec: »m = \dfrac{h'}{h} = -\dfrac{v}{u}«
obrazec: »\dfrac{1}{v} + \dfrac{1}{u} = \dfrac{1}{f}« -/
theorem predznaki_pri_zrcalu (u v f h h₂ m : ℝ) (hh : 0 < h) (hu : u ≠ 0) (hv : v ≠ 0)
    (h₁ : h₂ = -(h * (v / u))) (h₃ : h₂ = h * (1 - v / f)) (hm : m = h₂ / h) :
    m = -(v / u) ∧ -(v / u) = h₂ / h ∧ m = h₂ / h ∧ 1 / v + 1 / u = 1 / f := by
  have k : h₂ / h = -(v / u) := by rw [h₁]; field_simp
  refine ⟨by rw [hm, k], k.symm, hm, ?_⟩
  have e : -(v / u) = 1 - v / f := mul_left_cancel₀ hh.ne' (by rw [← h₃, h₁]; ring)
  have e₁ : v * (1 / v + 1 / u) = v * (1 / f) := by rw [mul_add, mul_one_div_cancel hv]; ring_nf; ring_nf at e; linarith
  exact mul_left_cancel₀ hv e₁

example := predznaki_pri_zrcalu (-3) (-6) (-2) 1 (-2) (-2) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-! ## Interferenca in uklon -/

/-- Vala z razliko poti Δ ≥ 0 se ojačita, kadar je cos(2πΔ/λ) = 1, in oslabita, kadar je −1. Pri mrežici in dveh režah z
razmikom d je pod kotom α razlika poti sosednjih žarkov Δ = d·sin α.
obrazec: »d \sin\alpha_N = N\lambda«
obrazec: »\Delta x = n\lambda«
obrazec: »\Delta x = (2n - 1)\dfrac{\lambda}{2}«
obrazec: »\lambda = d \sin\alpha« -/
theorem ojacitve (d α l D : ℝ) (hl : 0 < l) (hD₀ : 0 ≤ D) (hD : D = d * Real.sin α) :
    (Real.cos (2 * Real.pi * D / l) = 1 → ∃ N : ℕ, D = N * l ∧ d * Real.sin α = N * l) ∧
      (Real.cos (2 * Real.pi * D / l) = -1 → ∃ n : ℕ, 0 < n ∧ D = (2 * n - 1) * (l / 2)) ∧
      (IsLeast {x : ℝ | 0 < x ∧ Real.cos (2 * Real.pi * x / l) = 1} D → l = d * Real.sin α) := by
  have hπ := Real.pi_pos
  refine ⟨fun h => ?_, fun h => ?_, fun h => by rw [← hD, h.unique (cos_ena l hl)]⟩
  · obtain ⟨n, hn⟩ := (Real.cos_eq_one_iff _).mp h
    have h₁ : (n : ℝ) = D / l := by field_simp at hn ⊢; linarith
    have h₂ : (0 : ℤ) ≤ n := by exact_mod_cast h₁ ▸ (by positivity : 0 ≤ D / l)
    lift n to ℕ using h₂
    rw [Int.cast_natCast] at h₁
    have e : D = n * l := by rw [h₁]; field_simp
    exact ⟨n, e, by rw [← hD, e]⟩
  · obtain ⟨n, hn⟩ := Real.cos_eq_neg_one_iff.mp h
    have h₁ : ((2 * n + 1 : ℤ) : ℝ) = 2 * D / l := by push_cast; field_simp at hn ⊢; linarith
    have h₂ : (0 : ℤ) ≤ 2 * n + 1 := by exact_mod_cast h₁ ▸ (by positivity : 0 ≤ 2 * D / l)
    have h₃ : 0 ≤ n := by omega
    lift n to ℕ using h₃
    refine ⟨n + 1, by omega, ?_⟩
    push_cast at h₁ ⊢
    rw [show 2 * ((n : ℝ) + 1) - 1 = 2 * n + 1 by ring, h₁]
    field_simp

example := ojacitve 4 (Real.pi / 6) 2 2 (by norm_num) (by norm_num) (by rw [Real.sin_pi_div_six]; norm_num)

/-- Ojačitev reda N je pod kotom α, d·sin α = N·λ (`ojacitve`); sinus ni večji od 1. Pega na zaslonu na razdalji L
je x od sredine.
obrazec: »\sin\alpha_N \le 1 \Rightarrow N \le \dfrac{d}{\lambda}«
obrazec: »\tan\alpha = \dfrac{x}{L}« -/
theorem najvecji_red (d l N α x L s : ℝ) (hd : 0 < d) (hl : 0 < l) (h : d * Real.sin α = N * l)
    (hc : Real.cos α ≠ 0) (hs : s ≠ 0) (hx : x = s * Real.sin α) (hL : L = s * Real.cos α) :
    (Real.sin α ≤ 1 → N ≤ d / l) ∧ N ≤ d / l ∧ Real.tan α = x / L := by
  have k : Real.sin α ≤ 1 → N ≤ d / l := fun h₁ => by
    rw [le_div_iff₀ hl, ← h]
    exact mul_le_of_le_one_right hd.le h₁
  refine ⟨k, k (Real.sin_le_one α), ?_⟩
  rw [hx, hL, Real.tan_eq_sin_div_cos]
  field_simp

example := najvecji_red 4 2 1 (Real.pi / 6) 1 (√3) 2 (by norm_num) (by norm_num)
  (by rw [Real.sin_pi_div_six]; norm_num) (by rw [Real.cos_pi_div_six]; positivity) (by norm_num)
  (by rw [Real.sin_pi_div_six]; norm_num) (by rw [Real.cos_pi_div_six]; ring)

/-- Youngov poskus: k-ta svetla proga je tam, kjer je d·sin α = k·λ (`ojacitve`); za majhne kote je sin α ≈ tan α =
y/D. Lega proge k je y k, sosednji sta B narazen.
obrazec: »y_n = \dfrac{n\lambda D}{d}«
obrazec: »y = \dfrac{n_1\lambda_1 D}{d}«
obrazec: »\beta = \dfrac{\lambda D}{d}«
obrazec: »\Delta x = \dfrac{\lambda L}{d}«
obrazec: »\lambda = \dfrac{d\,\Delta x}{L}«
obrazec: »\lambda = \dfrac{\beta d}{D}«
obrazec: »\beta = \dfrac{x}{n_2 - n_1}«
obrazec: »\Delta x = \dfrac{x}{k - 1}«
pogoj: »majhni koti (sin α ≈ tan α)« -/
theorem proge_na_zaslonu (d D l B x n₁ n₂ : ℝ) (y : ℝ → ℝ) (hd : 0 < d) (hD : 0 < D)
    (h : ∀ k, d * (y k / D) = k * l) (hB : ∀ k, B = y (k + 1) - y k) (hn : n₁ ≠ n₂) (hx : x = y n₂ - y n₁) :
    (∀ n, y n = n * l * D / d) ∧ B = l * D / d ∧ l = d * B / D ∧ B = x / (n₂ - n₁) ∧
    ∀ k, k ≠ 1 → B = (y k - y 1) / (k - 1) := by
  have a : ∀ n, y n = n * l * D / d := fun n => by have := h n; field_simp at this ⊢; linarith
  have b : B = l * D / d := by rw [hB 0, a, a]; ring
  have m : ∀ i j, i ≠ j → B = (y j - y i) / (j - i) := fun i j hij => by
    have : j - i ≠ 0 := sub_ne_zero.mpr hij.symm
    rw [b, a, a]
    field_simp
  exact ⟨a, b, by rw [b]; field_simp, by rw [hx]; exact m _ _ hn, fun k hk => m _ _ hk.symm⟩

example := proge_na_zaslonu 2 4 3 6 30 2 7 (fun k => k * 6) (by norm_num) (by norm_num) (fun k => by ring)
  (fun k => by ring) (by norm_num) (by norm_num)

/-- Na istem mestu (isti kot α) sta svetli progi obeh valovnih dolžin: razlika poti je ista (`ojacitve`).
obrazec: »n_1\lambda_1 = n_2\lambda_2« -/
theorem sovpadanje_prog (d α l₁ l₂ n₁ n₂ : ℝ) (h₁ : d * Real.sin α = n₁ * l₁)
    (h₂ : d * Real.sin α = n₂ * l₂) : n₁ * l₁ = n₂ * l₂ := by
  rw [← h₁, h₂]

example := sovpadanje_prog 12 (Real.pi / 2) 3 2 4 6 (by rw [Real.sin_pi_div_two]; norm_num)
  (by rw [Real.sin_pi_div_two]; norm_num)

/-- Uklon na eni reži širine a, prvi minimum pod kotom θ: žarke razdelimo na pare iz zgornje in spodnje polovice reže, v paru je
razlika poti (a/2)·sin θ; pri najmanjši taki razliki, ki da oslabitev, ugasnejo vsi pari.
obrazec: »a\sin\theta = \lambda« -/
theorem ena_reza (a θ l : ℝ) (hl : 0 < l)
    (h : IsLeast {x : ℝ | 0 < x ∧ Real.cos (2 * Real.pi * x / l) = -1} (a / 2 * Real.sin θ)) : a * Real.sin θ = l := by
  have := h.unique (cos_minus l hl)
  linarith

example := ena_reza 12 (Real.pi / 6) 6 (by norm_num) (by
  rw [Real.sin_pi_div_six, show (12 / 2 * (1 / 2) : ℝ) = 6 / 2 by norm_num]; exact cos_minus 6 (by norm_num))

/-- Prvi minimum: a·sin θ = λ (`ena_reza`), za majhne kote sin θ ≈ tan θ = y/D. Osrednji vrh sega od −y do y.
obrazec: »y_1 = \dfrac{\lambda D}{a}«
obrazec: »w = \dfrac{2\lambda D}{a}«
pogoj: »majhni koti (sin α ≈ tan α)« -/
theorem osrednja_proga_reze (a D l y w : ℝ) (ha : 0 < a) (hD : 0 < D) (h : a * (y / D) = l)
    (hw : w = y - -y) : y = l * D / a ∧ w = 2 * l * D / a := by
  subst h hw
  constructor <;> field_simp
  ring

example := osrednja_proga_reze 2 4 3 6 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Polarizacija -/

/-- Polarizator prepusti komponento električnega polja vzdolž svoje osi: E → E·cos φ, gostota toka je sorazmerna z E². Pri
nepolarizirani svetlobi so vsi koti enako pogosti, zato vzamemo povprečje po φ od 0 do 2π. Drugi polarizator je zasukan za θ,
tretji za ψ glede na drugega.
obrazec: »j_1 = \dfrac{j_0}{2}«
obrazec: »j_2 = j_1 \cos^2\varphi«
obrazec: »I = \dfrac{I_0}{2}\cos^2\theta«
obrazec: »I_3 = \dfrac{I_0}{2}\cos^2\theta\,\cos^2(90^\circ - \theta)« -/
theorem polarizatorji (K E E₁ E₂ E₃ θ ψ j₀ j₁ j₂ j₃ : ℝ) (h₀ : j₀ = K * E ^ 2)
    (h₁ : j₁ = 1 / (2 * Real.pi) * ∫ φ in (0 : ℝ)..2 * Real.pi, K * (E * Real.cos φ) ^ 2) (g₁ : j₁ = K * E₁ ^ 2)
    (hE₂ : E₂ = E₁ * Real.cos θ) (g₂ : j₂ = K * E₂ ^ 2) (hE₃ : E₃ = E₂ * Real.cos ψ) (g₃ : j₃ = K * E₃ ^ 2) :
    j₁ = j₀ / 2 ∧ j₂ = j₁ * Real.cos θ ^ 2 ∧ j₂ = j₀ / 2 * Real.cos θ ^ 2 ∧
      (ψ = Real.pi / 2 - θ → j₃ = j₀ / 2 * Real.cos θ ^ 2 * Real.cos (Real.pi / 2 - θ) ^ 2) := by
  have hπ := Real.pi_pos
  have a : j₁ = j₀ / 2 := by
    simp only [mul_pow] at h₁
    rw [h₁, h₀, intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul, integral_cos_sq]
    simp
    field_simp
  have b : j₂ = j₁ * Real.cos θ ^ 2 := by rw [g₂, hE₂, g₁]; ring
  refine ⟨a, b, by rw [b, a], ?_⟩
  rintro rfl
  rw [g₃, hE₃, mul_pow, ← mul_assoc, ← g₂, b, a]

private theorem povprecje : (1 : ℝ) / (2 * Real.pi) * ∫ φ in (0 : ℝ)..2 * Real.pi, 2 * (1 * Real.cos φ) ^ 2 = 1 := by
  have hπ := Real.pi_pos
  simp only [one_mul]
  rw [intervalIntegral.integral_const_mul, integral_cos_sq]
  simp
  field_simp

example := polarizatorji 2 1 (√(1 / 2)) _ _ (Real.pi / 3) (Real.pi / 6) 2 1 _ _ (by norm_num) povprecje.symm
  (by rw [Real.sq_sqrt (by norm_num)]; norm_num) rfl rfl rfl rfl

end Evklid.Generatorji.FizValovanje
