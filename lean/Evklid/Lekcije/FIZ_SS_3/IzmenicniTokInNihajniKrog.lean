/-
vir: content/lessons/FIZ-SS-3/izmenicni-tok-in-nihajni-krog.md
sha256: 3efa2fb81a29800736e1ca3b216c80e7138a8058d383f4056d45c8d80ca8df5d
Model: količine so realna števila v osnovnih enotah SI (V, A, Ω, s, H, F, T, m², J); predpone in enote so faktorji `ms`, `mH`, `cm2` ….
Generator (`Generator N S B ω U`): pretok skozi vse ovoje je N·(B S cos ωt), napetost je po indukcijskem zakonu njegov
negativni odvod. Upornik (`Upornik R U₀ ω U I`): U(t) = U₀ sin ωt in Ohmov zakon U(t) = R I(t) v vsakem trenutku.
`povp f T` je povprečje funkcije f na [0, T] (integral deljen s T), nihajni čas je najmanjša perioda. Efektivna napetost
je nenegativna stalna napetost z enako povprečno močjo. Nihajni krog brez upora (`NihajniKrog L C q I I'`): I = dq/dt in
L dI/dt + q/C = 0 (vsota napetosti v krogu); iz tega so izpeljani nihajni čas, lastna frekvenca in ohranitev energije.
Magnetna energija je delo vira proti inducirani napetosti. Kjer je vrednost zaokrožena, je
dokazana meja, ki ustreza zapisanim mestom.
Ni v Leanu: opis poskusa z grafi, simulacij in stolpcev; besedni opis nihanja po četrtinah periode (tabela); dušenje zaradi
upora žic; preskok iskre; definicije enot in imen količin; zakaj večji kondenzator več sprejme; zgodba o kuhalniku;
vloga elektronike v indukcijski plošči; stotica sprememb smeri toka v sekundi.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.IzmenicniTokInNihajniKrog

open Real intervalIntegral

/-! ## Osnove -/

/-- Milisekunda. -/
noncomputable def ms : ℝ := 1 / 1000
/-- Milihenry. -/
noncomputable def mH : ℝ := 1 / 1000
/-- Kvadratni centimeter v kvadratnih metrih. -/
noncomputable def cm2 : ℝ := 1 / 10000
/-- Povprečje funkcije na [0, T]. -/
noncomputable def povp (f : ℝ → ℝ) (T : ℝ) : ℝ := (∫ t in (0 : ℝ)..T, f t) / T
/-- Nihajni čas nihajnega kroga. -/
noncomputable def T0 (L C : ℝ) : ℝ := 2 * π * √(L * C)
/-- Lastna frekvenca nihajnega kroga. -/
noncomputable def nu0 (L C : ℝ) : ℝ := 1 / (2 * π * √(L * C))
/-- Množica period funkcije. -/
def Periode (f : ℝ → ℝ) : Set ℝ := {T | 0 < T ∧ ∀ t, f (t + T) = f t}

/-- Generator: napetost je negativni odvod pretoka N·(B S cos ωt) skozi vse ovoje. -/
def Generator (N S B ω : ℝ) (U : ℝ → ℝ) : Prop := ∀ t, HasDerivAt (fun t => N * (B * S * cos (ω * t))) (-U t) t

/-- Upornik na sinusni napetosti: Ohmov zakon v vsakem trenutku. -/
structure Upornik (R U₀ ω : ℝ) (U I : ℝ → ℝ) : Prop where
  hU : ∀ t, U t = U₀ * sin (ω * t)
  ohm : ∀ t, U t = R * I t

/-- Nihajni krog brez upora: tok je odvod naboja, vsota napetosti na tuljavi in kondenzatorju je nič. -/
structure NihajniKrog (L C : ℝ) (q I I' : ℝ → ℝ) : Prop where
  hq : ∀ t, HasDerivAt q (I t) t
  hI : ∀ t, HasDerivAt I (I' t) t
  K : ∀ t, L * I' t + q t / C = 0

/-- pomozno -/
theorem pim : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem k2 : 1.41421 < √2 ∧ √2 < 1.41422 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- pomozno -/
theorem k2s : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
/-- pomozno -/
theorem deli_k2 (x : ℝ) : x / √2 = x * √2 / 2 := by
  have := k2s; have h := k2.1
  rw [div_eq_div_iff (by linarith) (by norm_num)]; linear_combination (-x) * k2s

/-- pomozno -/
theorem odvod_cos (w t : ℝ) : HasDerivAt (fun t => cos (w * t)) (-w * sin (w * t)) t :=
  (((hasDerivAt_id' t).const_mul w).cos).congr_deriv (by ring)
/-- pomozno -/
theorem odvod_sin (w t : ℝ) : HasDerivAt (fun t => sin (w * t)) (w * cos (w * t)) t :=
  (((hasDerivAt_id' t).const_mul w).sin).congr_deriv (by ring)
/-- pomozno -/
theorem konst (f : ℝ → ℝ) (h : ∀ t, HasDerivAt f 0 t) (t s : ℝ) : f t = f s :=
  is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t s

/-- Najmanjša perioda funkcije A sin ωt.
pomozno -/
theorem per_sin (A w : ℝ) (hA : A ≠ 0) (hw : 0 < w) : IsLeast (Periode fun t => A * sin (w * t)) (2 * π / w) := by
  have hp := pi_pos
  constructor
  · refine ⟨by positivity, fun t => ?_⟩
    change A * sin (w * (t + 2 * π / w)) = _
    rw [mul_add, mul_div_cancel₀ _ hw.ne', sin_add_two_pi]
  · rintro T ⟨hT, hper⟩
    have h1 := hper (π / 2 / w)
    change A * sin (w * (π / 2 / w + T)) = A * sin (w * (π / 2 / w)) at h1
    rw [mul_add, mul_div_cancel₀ _ hw.ne', sin_pi_div_two, add_comm, sin_add_pi_div_two] at h1
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 (mul_left_cancel₀ hA h1)
    have hpos : 0 < (n : ℝ) * (2 * π) := by rw [hn]; positivity
    have hn0 : (0 : ℝ) < n := pos_of_mul_pos_left hpos (by positivity)
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.cast_pos.1 hn0
    rw [div_le_iff₀ hw]; nlinarith

/-- Najmanjša perioda funkcije A sin² ωt je pol manjša.
pomozno -/
theorem per_sin2 (A w : ℝ) (hA : A ≠ 0) (hw : 0 < w) : IsLeast (Periode fun t => A * sin (w * t) ^ 2) (π / w) := by
  have hp := pi_pos
  constructor
  · refine ⟨by positivity, fun t => ?_⟩
    change A * sin (w * (t + π / w)) ^ 2 = _
    rw [mul_add, mul_div_cancel₀ _ hw.ne', sin_add_pi, neg_sq]
  · rintro T ⟨hT, hper⟩
    have h1 := hper 0
    change A * sin (w * (0 + T)) ^ 2 = A * sin (w * 0) ^ 2 at h1
    rw [zero_add, mul_zero, sin_zero] at h1
    have h2 : sin (w * T) = 0 := by
      have : sin (w * T) ^ 2 = 0 := mul_left_cancel₀ hA (by rw [h1]; ring)
      exact pow_eq_zero_iff two_ne_zero |>.1 this
    obtain ⟨n, hn⟩ := sin_eq_zero_iff.1 h2
    have hpos : 0 < (n : ℝ) * π := by rw [hn]; positivity
    have hn0 : (0 : ℝ) < n := pos_of_mul_pos_left hpos hp.le
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.cast_pos.1 hn0
    rw [div_le_iff₀ hw]; nlinarith

/-- Največja vrednost funkcije A sin ωt.
pomozno -/
theorem vrh_sin (A w : ℝ) (hA : 0 ≤ A) (hw : 0 < w) : IsGreatest (Set.range fun t => A * sin (w * t)) A := by
  refine ⟨⟨π / 2 / w, ?_⟩, ?_⟩
  · change A * sin (w * (π / 2 / w)) = A
    rw [mul_div_cancel₀ _ hw.ne', sin_pi_div_two, mul_one]
  · rintro _ ⟨t, rfl⟩
    have := sin_le_one (w * t)
    change A * sin (w * t) ≤ A
    nlinarith

/-- pomozno -/
theorem povp_sin2 (A w : ℝ) (hw : 0 < w) : povp (fun t => A * sin (w * t) ^ 2) (2 * π / w) = A / 2 := by
  have hp := pi_pos
  rw [povp, integral_const_mul, integral_comp_mul_left (fun x => sin x ^ 2) hw.ne', integral_sin_sq, mul_zero,
    mul_div_cancel₀ _ hw.ne', sin_zero, sin_two_pi, smul_eq_mul]
  field_simp; ring

/-- pomozno -/
theorem povp_sin (A w : ℝ) (hw : 0 < w) : povp (fun t => A * sin (w * t)) (2 * π / w) = 0 := by
  rw [povp, integral_const_mul, integral_comp_mul_left (fun x => sin x) hw.ne', integral_sin, mul_zero,
    mul_div_cancel₀ _ hw.ne', cos_zero, cos_two_pi]
  simp

/-- pomozno -/
theorem povp_cos (A w : ℝ) (hw : 0 < w) : povp (fun t => A * cos (w * t)) (2 * π / w) = 0 := by
  rw [povp, integral_const_mul, integral_comp_mul_left (fun x => cos x) hw.ne', integral_cos, mul_zero,
    mul_div_cancel₀ _ hw.ne', sin_zero, sin_two_pi]
  simp

/-- pomozno -/
theorem gen_U {N S B w : ℝ} {U : ℝ → ℝ} (h : Generator N S B w U) (t : ℝ) : U t = N * S * B * w * sin (w * t) := by
  have := (h t).unique (((odvod_cos w t).const_mul (B * S)).const_mul N)
  linarith
/-- pomozno -/
theorem gen_obstaja (N S B w : ℝ) : Generator N S B w (fun t => N * S * B * w * sin (w * t)) := fun t =>
  (((odvod_cos w t).const_mul (B * S)).const_mul N).congr_deriv (by ring)

/-- pomozno -/
theorem moc_U {R U₀ w : ℝ} {U I : ℝ → ℝ} (hR : 0 < R) (h : Upornik R U₀ w U I) (t : ℝ) :
    U t * I t = U₀ ^ 2 / R * sin (w * t) ^ 2 := by
  have e : I t = U₀ * sin (w * t) / R := by rw [← h.hU, h.ohm]; field_simp
  rw [h.hU, e]; field_simp
/-- pomozno -/
theorem moc_povp {R U₀ w : ℝ} {U I : ℝ → ℝ} (hR : 0 < R) (hw : 0 < w) (h : Upornik R U₀ w U I) :
    povp (fun t => U t * I t) (2 * π / w) = 1 / 2 * (U₀ ^ 2 / R) := by
  rw [show (fun t => U t * I t) = fun t => U₀ ^ 2 / R * sin (w * t) ^ 2 from funext (moc_U hR h), povp_sin2 _ _ hw]
  ring
/-- Upornik 2 Ω pri U₀ = 6 V, ω = 1.
pomozno -/
theorem upor_zgled : Upornik 2 6 1 (fun t => 6 * sin (1 * t)) (fun t => 3 * sin (1 * t)) :=
  ⟨fun _ => rfl, fun t => by ring⟩

/-- pomozno -/
theorem krog_w {L C : ℝ} (hL : 0 < L) (hC : 0 < C) :
    0 < 1 / √(L * C) ∧ (1 / √(L * C)) ^ 2 = 1 / (L * C) ∧ 2 * π / (1 / √(L * C)) = T0 L C := by
  refine ⟨by positivity, ?_, ?_⟩
  · rw [div_pow, Real.sq_sqrt (by positivity), one_pow]
  · rw [T0]; field_simp

/-- Rešitev enačbe nihajnega kroga pri začetnem naboju q(0) in toku I(0).
pomozno -/
theorem resitev {L C : ℝ} {q I I' : ℝ → ℝ} (hL : 0 < L) (hC : 0 < C) (h : NihajniKrog L C q I I') (t : ℝ) :
    q t = q 0 * cos (1 / √(L * C) * t) + I 0 / (1 / √(L * C)) * sin (1 / √(L * C) * t) := by
  obtain ⟨hw, hw2, -⟩ := krog_w hL hC
  have ha : ∀ t, I' t = -(1 / √(L * C)) ^ 2 * q t := fun t => by
    have := h.K t
    rw [hw2]; field_simp at this ⊢; linarith
  generalize 1 / √(L * C) = w at *
  have h1 : q t * cos (w * t) - I t / w * sin (w * t) = q 0 := by
    have := konst (fun t => q t * cos (w * t) - I t / w * sin (w * t)) (fun t =>
      (((h.hq t).mul (odvod_cos w t)).sub (((h.hI t).div_const w).mul (odvod_sin w t))).congr_deriv
        (by rw [ha]; field_simp; ring)) t 0
    simpa using this
  have h2 : q t * sin (w * t) + I t / w * cos (w * t) = I 0 / w := by
    have := konst (fun t => q t * sin (w * t) + I t / w * cos (w * t)) (fun t =>
      (((h.hq t).mul (odvod_sin w t)).add (((h.hI t).div_const w).mul (odvod_cos w t))).congr_deriv
        (by rw [ha]; field_simp; ring)) t 0
    simpa using this
  linear_combination (-q t) * sin_sq_add_cos_sq (w * t) + cos (w * t) * h1 + sin (w * t) * h2

/-- Nihajni čas kroga z nabitim kondenzatorjem in tokom 0 na začetku.
pomozno -/
theorem krog_perioda {L C : ℝ} {q I I' : ℝ → ℝ} (hL : 0 < L) (hC : 0 < C) (h : NihajniKrog L C q I I') (hq : q 0 ≠ 0)
    (hI : I 0 = 0) : IsLeast (Periode q) (T0 L C) := by
  obtain ⟨hw, -, hT⟩ := krog_w hL hC
  have e : ∀ t, q t = q 0 * cos (1 / √(L * C) * t) := fun t => by rw [resitev hL hC h t, hI]; ring
  rw [← hT]
  generalize 1 / √(L * C) = w at *
  have hp := pi_pos
  constructor
  · refine ⟨by positivity, fun t => ?_⟩
    rw [e, e t, mul_add, mul_div_cancel₀ _ hw.ne', cos_add_two_pi]
  · rintro T ⟨hT, hper⟩
    have h0 := hper 0
    rw [zero_add, e T] at h0
    have h1 : cos (w * T) = 1 := mul_left_cancel₀ hq (by rw [h0, mul_one])
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 h1
    have hpos : 0 < (n : ℝ) * (2 * π) := by rw [hn]; positivity
    have hn0 : (0 : ℝ) < n := pos_of_mul_pos_left hpos (by positivity)
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.cast_pos.1 hn0
    rw [div_le_iff₀ hw]; nlinarith

/-- pomozno -/
theorem krog_energija {L C : ℝ} {q I I' : ℝ → ℝ} (h : NihajniKrog L C q I I') (t s : ℝ) :
    q t ^ 2 / (2 * C) + L * I t ^ 2 / 2 = q s ^ 2 / (2 * C) + L * I s ^ 2 / 2 := by
  refine konst (fun t => q t ^ 2 / (2 * C) + L * I t ^ 2 / 2) (fun t => ?_) t s
  refine ((((h.hq t).pow 2).div_const (2 * C)).add ((((h.hI t).pow 2).const_mul L).div_const 2)).congr_deriv ?_
  have e : ((2 : ℕ) : ℝ) * q t ^ (2 - 1) * I t / (2 * C) = I t * (q t / C) := by
    norm_num; rw [mul_comm 2 C, ← div_div]; ring
  rw [e]; push_cast; linear_combination I t * h.K t

/-- Krog z L = 1 H, C = 1 F in začetnim nabojem 1 As.
pomozno -/
theorem krog_zgled : NihajniKrog 1 1 (fun t => cos (1 * t)) (fun t => -1 * sin (1 * t)) (fun t => -1 * cos (1 * t)) where
  hq t := odvod_cos 1 t
  hI t := ((odvod_sin 1 t).const_mul (-1)).congr_deriv (by ring)
  K t := by ring

/-- pomozno -/
theorem T0_stiri (L C : ℝ) : T0 L (4 * C) = 2 * T0 L C ∧ nu0 L (4 * C) = nu0 L C / 2 := by
  have e : √(L * (4 * C)) = 2 * √(L * C) := by
    rw [show L * (4 * C) = 2 ^ 2 * (L * C) by ring, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  constructor
  · rw [T0, T0, e]; ring
  · rw [nu0, nu0, e, div_div]; congr 1; ring

/-- pomozno -/
theorem nu0_mono {L C C' : ℝ} (hL : 0 < L) (hC : 0 < C) (h : C < C') : nu0 L C' < nu0 L C := by
  have hp := pi_pos
  have : √(L * C) < √(L * C') := Real.sqrt_lt_sqrt (by positivity) (by gcongr)
  have h0 : 0 < √(L * C) := by positivity
  unfold nu0
  gcongr
/-- pomozno -/
theorem nu0_sim (L C : ℝ) : nu0 L C = nu0 C L ∧ T0 L C = T0 C L := by
  unfold nu0 T0; rw [mul_comm L C]; exact ⟨rfl, rfl⟩
/-- pomozno -/
theorem T0_nu0 (L C : ℝ) : nu0 L C = 1 / T0 L C := by unfold nu0 T0; rfl
/-- pomozno -/
theorem T0_poz {L C : ℝ} (hL : 0 < L) (hC : 0 < C) : 0 < T0 L C := by
  have hp := pi_pos; unfold T0; positivity

/-- Koren produkta LC za 2,0 mH in 50 nF.
pomozno -/
theorem koren_lc : √((2.0 * mH) * (50 / 10 ^ 9)) = 1 / 10 ^ 5 := by
  rw [show (2.0 * mH) * (50 / 10 ^ 9) = (1 / 10 ^ 5) ^ 2 by norm_num [mH], Real.sqrt_sq (by norm_num)]

/-- Kapaciteta iz lastne frekvence.
pomozno -/
theorem kapaciteta (L C ν : ℝ) (hL : 0 < L) (hC : 0 < C) (hν : 0 < ν) :
    (ν = 1 / (2 * π * √(L * C)) ↔ C = 1 / (4 * π ^ 2 * ν ^ 2 * L)) ∧
      (ν = 1 / (2 * π * √(L * C)) ↔ ν ^ 2 = 1 / (4 * π ^ 2 * L * C)) := by
  have hp := pi_pos
  have hs : √(L * C) ^ 2 = L * C := Real.sq_sqrt (by positivity)
  have e : (1 / (2 * π * √(L * C))) ^ 2 = 1 / (4 * π ^ 2 * L * C) := by
    rw [div_pow, mul_pow, hs]; congr 1 <;> ring
  have h2 : ν = 1 / (2 * π * √(L * C)) ↔ ν ^ 2 = 1 / (4 * π ^ 2 * L * C) := by
    rw [← e]; exact (pow_left_inj₀ hν.le (by positivity) two_ne_zero).symm
  refine ⟨h2.trans ?_, h2⟩
  rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

/-! ## Razlaga 1: generator -/

/-- Razlaga 1: iz indukcijskega zakona za vrtečo se tuljavo sledi sinusna napetost U₀ sin ωt z U₀ = NSBω.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#sinusna-napetost
besedilo: »$$U = U_0 \sin(\omega t)$$« -/
theorem sinusna_napetost (N S B w : ℝ) (U : ℝ → ℝ) (h : Generator N S B w U) :
    ∃ U₀, U₀ = N * S * B * w ∧ ∀ t, U t = U₀ * sin (w * t) := ⟨_, rfl, gen_U h⟩

example := sinusna_napetost 200 0.01 0.12 314 _ (gen_obstaja _ _ _ _)

/-- Razlaga 1: največja vrednost napetosti U₀ sin ωt je U₀; nihajni čas (najmanjša perioda) je 1/ν natanko tedaj, ko je
ω = 2πν.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#temenska-in-krozna
besedilo: »Največjo vrednost $U_0$ imenujemo **temenska napetost**. Količina $\omega$ je **krožna frekvenca**, $\omega = 2\pi\nu$, kjer je $\nu$ **frekvenca**, število nihajev v sekundi. En cel nihaj traja **nihajni čas** $t_0 = \dfrac{1}{\nu}$.« -/
theorem temenska_in_krozna (U₀ w ν : ℝ) (hU : 0 < U₀) (hw : 0 < w) (hν : 0 < ν) :
    IsGreatest (Set.range fun t => U₀ * sin (w * t)) U₀ ∧
      (IsLeast (Periode fun t => U₀ * sin (w * t)) (1 / ν) ↔ w = 2 * π * ν) := by
  have hp := pi_pos
  refine ⟨vrh_sin _ _ hU.le hw, fun h => ?_, fun h => ?_⟩
  · have := h.unique (per_sin U₀ w hU.ne' hw)
    field_simp at this; linarith
  · have := per_sin U₀ w hU.ne' hw
    rwa [h, show 2 * π / (2 * π * ν) = 1 / ν by field_simp, ← h] at this

example := temenska_in_krozna 325 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Preizkus: pri 50 Hz (ω = 2π·50) je nihajni čas 0,02 s = 20 ms.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#nihajni-cas-50
besedilo: »$t_0 = 0{,}02\,\mathrm{s} = 20\,\mathrm{ms}$« -/
theorem nihajni_cas_50 (U₀ : ℝ) (hU : 0 < U₀) :
    IsLeast (Periode fun t => U₀ * sin (2 * π * 50 * t)) 0.02 ∧ (0.02 : ℝ) = 20 * ms := by
  have hp := pi_pos
  refine ⟨?_, by norm_num [ms]⟩
  have := per_sin U₀ (2 * π * 50) hU.ne' (by positivity)
  rwa [show 2 * π / (2 * π * 50) = 0.02 by field_simp; norm_num] at this

example := nihajni_cas_50 325 (by norm_num)

/-- Razlaga 1: pretok BS cos ωt se najhitreje spreminja (|napetost| je največja) natanko tedaj, ko je cos ωt = 0, torej ko
pretoka skozi ovoj ni in je ravnina ovoja vzporedna s silnicami.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#najhitrejsa-sprememba
besedilo: »Pretok skozi en ovoj je $\Phi_1 = BS\cos\omega t$. Najhitreje se spreminja, ko je ravnina ovoja vzporedna s silnicami; takrat je napetost največja.« -/
theorem najhitrejsa_sprememba (S B w : ℝ) (U : ℝ → ℝ) (hS : 0 < S) (hB : 0 < B) (hw : 0 < w) (h : Generator 1 S B w U)
    (t : ℝ) : (∀ s, |U s| ≤ |U t|) ↔ B * S * cos (w * t) = 0 := by
  have e : ∀ s, |U s| = S * B * w * |sin (w * s)| := fun s => by
    rw [gen_U h, abs_mul, abs_of_pos (by positivity)]; ring
  have hk : 0 < S * B * w := by positivity
  have hq := sin_sq_add_cos_sq (w * t)
  constructor
  · intro hs
    have h1 := hs (π / 2 / w)
    rw [e, e, mul_div_cancel₀ _ hw.ne', sin_pi_div_two, abs_one] at h1
    have h2 : 1 ≤ |sin (w * t)| := le_of_mul_le_mul_left h1 hk
    have h3 : 1 ≤ sin (w * t) ^ 2 := by rw [← sq_abs]; nlinarith
    have h4 : cos (w * t) = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by nlinarith [sq_nonneg (cos (w * t))])
    rw [h4, mul_zero]
  · intro hc s
    have h4 : cos (w * t) = 0 := (mul_eq_zero.1 hc).resolve_left (by positivity)
    have h5 : |sin (w * t)| = 1 := by
      rw [h4] at hq; exact (sq_eq_sq₀ (abs_nonneg _) zero_le_one).1 (by rw [sq_abs]; linarith)
    rw [e, e, h5]
    exact mul_le_mul_of_nonneg_left (abs_sin_le_one _) hk.le

example := najhitrejsa_sprememba 1 1 1 _ (by norm_num) (by norm_num) (by norm_num) (gen_obstaja _ _ _ _) 0

/-- Razlaga 1: napetost v enem ovoju iz indukcijskega zakona.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#napetost-ovoja
besedilo: »$$U_i = \omega S B \sin\omega t$$« -/
theorem napetost_ovoja (S B w : ℝ) (U : ℝ → ℝ) (h : ∀ t, HasDerivAt (fun t => B * S * cos (w * t)) (-U t) t) (t : ℝ) :
    U t = w * S * B * sin (w * t) := by
  have := (h t).unique ((odvod_cos w t).const_mul (B * S)); linarith

example := napetost_ovoja 1 2 3 (fun t => 3 * 1 * 2 * sin (3 * t))
  (fun t => ((odvod_cos 3 t).const_mul (2 * 1)).congr_deriv (by ring)) 0

/-- Razlaga 1: vsota N enakih napetosti ωSB sin ωt zaporedno vezanih ovojev ima največjo vrednost NSBω.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#temenska-generatorja
besedilo: »$$U_0 = NSB\omega$$« -/
theorem temenska_generatorja (N : ℕ) (S B w : ℝ) (hS : 0 ≤ S) (hB : 0 ≤ B) (hw : 0 < w) :
    IsGreatest (Set.range fun t => ∑ _i : Fin N, w * S * B * sin (w * t)) (N * S * B * w) := by
  have := vrh_sin (N * S * B * w) w (by positivity) hw
  convert this using 3 with t
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring

example := temenska_generatorja 200 0.01 0.12 314 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 1: temenska napetost NSBω strogo raste z ω, N, S in B; pri 50 obratih v sekundi (kot 2π·50·t) je nihajni čas
napetosti 1/50 s, torej frekvenca 50 Hz.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#od-cesa-je-odvisna
besedilo: »Napetost je večja, če se tuljava vrti hitreje, ima več ovojev ali večjo ploskev ali če je polje močnejše. Tuljava, ki naredi $50$ obratov v sekundi, da napetost s frekvenco $50\,\mathrm{Hz}$.« -/
theorem od_cesa_je_odvisna (N S B w N' S' B' w' : ℝ) (hN : 0 < N) (hS : 0 < S) (hB : 0 < B) (hw : 0 < w)
    (h1 : N < N') (h2 : S < S') (h3 : B < B') (h4 : w < w') :
    N * S * B * w < N * S * B * w' ∧ N * S * B * w < N' * S * B * w ∧ N * S * B * w < N * S' * B * w ∧
      N * S * B * w < N * S * B' * w ∧
      ∀ U, Generator N S B (2 * π * 50) U → IsLeast (Periode U) (1 / 50) := by
  refine ⟨by gcongr, by gcongr, by gcongr, by gcongr, fun U h => ?_⟩
  have hp := pi_pos
  have := per_sin (N * S * B * (2 * π * 50)) (2 * π * 50) (by positivity) (by positivity)
  rwa [← show U = fun t => N * S * B * (2 * π * 50) * sin (2 * π * 50 * t) from funext (gen_U h),
    show 2 * π / (2 * π * 50) = 1 / 50 by field_simp] at this

example := (od_cesa_je_odvisna 1 1 1 1 2 2 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)).2.2.2.2 _ (gen_obstaja _ _ _ _)

/-! ## Razlaga 2 do 4: upornik, moč, efektivne vrednosti -/

/-- Razlaga 2: iz Ohmovega zakona je tok (U₀/R) sin ωt, vrh doseže hkrati z napetostjo, ob negativni napetosti je negativen.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#tok-upornika
besedilo: »Ohmov zakon velja v vsakem trenutku, zato je tudi tok sinusen in doseže vrh hkrati z napetostjo: $I = I_0 \sin(\omega t)$ s temenskim tokom $I_0 = \dfrac{U_0}{R}$. Ko je napetost negativna, teče tok v drugo smer.« -/
theorem tok_upornika (R U₀ w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (h : Upornik R U₀ w U I) :
    (∀ t, I t = U₀ / R * sin (w * t)) ∧ (∀ t, U t = U₀ ↔ I t = U₀ / R) ∧ ∀ t, U t < 0 → I t < 0 := by
  refine ⟨fun t => ?_, fun t => ?_, fun t ht => ?_⟩
  · have := h.ohm t; rw [h.hU] at this; field_simp; linarith
  · rw [h.ohm, eq_div_iff hR.ne', mul_comm]
  · rw [h.ohm] at ht; exact neg_of_mul_neg_right ht hR.le

example := (tok_upornika 2 6 1 _ _ (by norm_num) upor_zgled).2.2 (-π / 2)
  (by rw [one_mul, neg_div, sin_neg, sin_pi_div_two]; norm_num)

/-- Razlaga 3: ob negativnih U in I je moč pozitivna; moč zavzame najmanjšo vrednost 0 in največjo U₀I₀, na vsak nihaj
napetosti prideta dve grbi (najmanjša perioda moči je polovica nihajnega časa).
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#moc-niha
besedilo: »Moč na grelcu je produkt napetosti in toka, $P = U I$. Ko sta oba negativna, je produkt pozitiven. Grelec se torej greje v obeh polovicah nihaja, moč niha med $0$ in največjo vrednostjo $P_0 = U_0 I_0$. Graf moči je »grbast«: same grbe nad osjo, dve na vsak nihaj napetosti.« -/
theorem moc_niha (R U₀ w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hU : 0 < U₀) (hw : 0 < w) (h : Upornik R U₀ w U I) :
    (∀ t, U t < 0 → I t < 0 → 0 < U t * I t) ∧ IsLeast (Set.range fun t => U t * I t) 0 ∧
      IsGreatest (Set.range fun t => U t * I t) (U₀ * (U₀ / R)) ∧
      IsLeast (Periode fun t => U t * I t) (2 * π / w / 2) := by
  have e : (fun t => U t * I t) = fun t => U₀ ^ 2 / R * sin (w * t) ^ 2 := funext (moc_U hR h)
  have hk : 0 < U₀ ^ 2 / R := by positivity
  refine ⟨fun t a b => mul_pos_of_neg_of_neg a b, ?_, ?_, ?_⟩
  · rw [e]; refine ⟨⟨0, by simp⟩, ?_⟩
    rintro _ ⟨t, rfl⟩; change 0 ≤ U₀ ^ 2 / R * sin (w * t) ^ 2; positivity
  · rw [e, show U₀ * (U₀ / R) = U₀ ^ 2 / R by ring]
    refine ⟨⟨π / 2 / w, ?_⟩, ?_⟩
    · change U₀ ^ 2 / R * sin (w * (π / 2 / w)) ^ 2 = _
      rw [mul_div_cancel₀ _ hw.ne', sin_pi_div_two]; ring
    · rintro _ ⟨t, rfl⟩
      have := sin_sq_le_one (w * t)
      change U₀ ^ 2 / R * sin (w * t) ^ 2 ≤ _
      nlinarith
  · rw [e, show 2 * π / w / 2 = π / w by ring]; exact per_sin2 _ _ hk.ne' hw

example := (moc_niha 2 6 1 _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled).1 (-π / 2)
  (by rw [one_mul, neg_div, sin_neg, sin_pi_div_two]; norm_num) (by rw [one_mul, neg_div, sin_neg, sin_pi_div_two]; norm_num)

/-- Razlaga 3: povprečje moči po celem nihaju je polovica vrha P₀ = U₀I₀.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#povprecna-moc
besedilo: »$$\bar P = \frac{P_0}{2}$$« -/
theorem povprecna_moc (R U₀ w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hw : 0 < w) (h : Upornik R U₀ w U I) :
    povp (fun t => U t * I t) (2 * π / w) = U₀ * (U₀ / R) / 2 := by
  rw [moc_povp hR hw h]; ring

example := povprecna_moc 2 6 1 _ _ (by norm_num) (by norm_num) upor_zgled

/-- Premisli: UI = U²/R, kvadrat ni nikoli negativen, pri U ≠ 0 je pozitiven; povprečje napetosti v nihaju je nič, moč v drugi polovici nihaja je enaka
moči v prvi (prispevka se seštejeta), povprečna moč je pozitivna.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#zakaj-greje
besedilo: »Moč je $P = U I = \dfrac{U^2}{R}$, kvadrat pa ni nikoli negativen. Pozitivni in negativni del napetosti se pri moči ne odštejeta, ampak se seštejeta.« -/
theorem zakaj_greje (R U₀ w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hU : 0 < U₀) (hw : 0 < w) (h : Upornik R U₀ w U I) :
    (∀ t, U t * I t = U t ^ 2 / R) ∧ (∀ t, 0 ≤ U t ^ 2 ∧ (U t ≠ 0 → 0 < U t ^ 2)) ∧ povp U (2 * π / w) = 0 ∧
      (∀ t, U (t + π / w) = -U t ∧ U (t + π / w) * I (t + π / w) = U t * I t) ∧
      0 < povp (fun t => U t * I t) (2 * π / w) := by
  refine ⟨fun t => ?_, fun t => ⟨by positivity, fun ht => by positivity⟩, ?_, fun t => ?_, by rw [moc_povp hR hw h]; positivity⟩
  · rw [h.ohm]; field_simp
  · rw [show U = fun t => U₀ * sin (w * t) from funext h.hU, povp_sin _ _ hw]
  · rw [moc_U hR h, moc_U hR h, h.hU, h.hU, mul_add, mul_div_cancel₀ _ hw.ne', sin_add_pi]
    constructor <;> ring

example := ((zakaj_greje 2 6 1 _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled).2.1 (π / 2)).2
  (by rw [one_mul, sin_pi_div_two]; norm_num)

/-- Razlaga 4: zahteva »stalna napetost Uₑ da enako povprečno moč« je natanko Uₑ²/R = ½·U₀²/R.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#zahteva
besedilo: »Zahtevamo $\dfrac{U_{\mathrm{ef}}^2}{R} = \dfrac{1}{2}\cdot\dfrac{U_0^2}{R}$« -/
theorem zahteva (R U₀ w Ue : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hw : 0 < w) (h : Upornik R U₀ w U I) :
    Ue ^ 2 / R = povp (fun t => U t * I t) (2 * π / w) ↔ Ue ^ 2 / R = 1 / 2 * (U₀ ^ 2 / R) := by
  rw [moc_povp hR hw h]

example := zahteva 2 6 1 3 _ _ (by norm_num) (by norm_num) upor_zgled

/-- Razlaga 4: nenegativna stalna napetost z enako povprečno močjo je natanko U₀/√2.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#efektivna-napetost
besedilo: »$$U_{\mathrm{ef}} = \frac{U_0}{\sqrt{2}}$$« -/
theorem efektivna_napetost (R U₀ w Ue : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hU : 0 ≤ U₀) (hw : 0 < w)
    (h : Upornik R U₀ w U I) (hUe : 0 ≤ Ue) :
    Ue ^ 2 / R = povp (fun t => U t * I t) (2 * π / w) ↔ Ue = U₀ / √2 := by
  rw [moc_povp hR hw h, ← pow_left_inj₀ hUe (by positivity) two_ne_zero, div_pow, Real.sq_sqrt (by norm_num)]
  constructor <;> intro h <;> field_simp at h ⊢ <;> linarith

example := efektivna_napetost 2 6 1 3 _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled (by norm_num)

/-- Razlaga 4: stalni tok z enako povprečno močjo je I₀/√2, povprečna moč je UₑIₑ; 230 V·√2 ≈ 325 V.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#efektivni-tok
besedilo: »Enako velja za tok, $I_{\mathrm{ef}} = \dfrac{I_0}{\sqrt{2}}$, povprečna moč pa je $\bar P = U_{\mathrm{ef}} I_{\mathrm{ef}}$.« -/
theorem efektivni_tok (R U₀ w Ie : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hU : 0 ≤ U₀) (hw : 0 < w)
    (h : Upornik R U₀ w U I) (hIe : 0 ≤ Ie) :
    (R * Ie ^ 2 = povp (fun t => U t * I t) (2 * π / w) ↔ Ie = U₀ / R / √2) ∧
      povp (fun t => U t * I t) (2 * π / w) = U₀ / √2 * (U₀ / R / √2) ∧ |230 * √2 - 325| < 0.5 := by
  have hs := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  refine ⟨?_, ?_, ?_⟩
  · rw [moc_povp hR hw h, ← pow_left_inj₀ hIe (by positivity) two_ne_zero, div_pow, hs]
    constructor <;> intro h <;> field_simp at h ⊢ <;> linarith
  · rw [moc_povp hR hw h, deli_k2, deli_k2]
    linear_combination (-(U₀ ^ 2 / R / 4)) * k2s
  · obtain ⟨a, b⟩ := k2; rw [abs_lt]; constructor <;> linarith

example := efektivni_tok 2 6 1 2 _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled (by norm_num)

/-- Preizkus: efektivna napetost U₀/√2 je manjša od temenske, približno 71 % temenske.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#sedemdeset-odstotkov
besedilo: »(Manjša, približno $71\,\%$ temenske.)« -/
theorem sedemdeset_odstotkov (U₀ : ℝ) (hU : 0 < U₀) : U₀ / √2 < U₀ ∧ |U₀ / √2 / U₀ - 0.71| < 0.005 := by
  obtain ⟨a, b⟩ := k2
  have e : U₀ / √2 / U₀ = √2 / 2 := by rw [deli_k2]; field_simp
  refine ⟨by rw [deli_k2]; nlinarith, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := sedemdeset_odstotkov 325 (by norm_num)

/-! ## Razlaga 5 do 7: nihajni krog -/

/-- Razlaga 7: Thomsonova enačba iz enačbe nihajnega kroga: naboj se prvič ponovi po času 2π√(LC).
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#thomson
besedilo: »$$t_0 = 2\pi\sqrt{LC}$$« -/
theorem thomson (L C : ℝ) (q I I' : ℝ → ℝ) (hL : 0 < L) (hC : 0 < C) (h : NihajniKrog L C q I I') (hq : q 0 ≠ 0)
    (hI : I 0 = 0) : IsLeast {T | 0 < T ∧ ∀ t, q (t + T) = q t} (2 * π * √(L * C)) :=
  krog_perioda hL hC h hq hI

example := thomson 1 1 _ _ _ (by norm_num) (by norm_num) krog_zgled (by simp) (by simp)

/-- Razlaga 7: frekvenca ν z nihajnim časom 1/ν je natanko 1/(2π√(LC)).
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#lastna-frekvenca
besedilo: »$$\nu_0 = \frac{1}{2\pi\sqrt{LC}}$$« -/
theorem lastna_frekvenca (L C ν : ℝ) (q I I' : ℝ → ℝ) (hL : 0 < L) (hC : 0 < C) (h : NihajniKrog L C q I I')
    (hq : q 0 ≠ 0) (hI : I 0 = 0) : IsLeast (Periode q) (1 / ν) ↔ ν = 1 / (2 * π * √(L * C)) := by
  have hT := krog_perioda hL hC h hq hI
  constructor
  · intro h1
    have := h1.unique hT
    rw [T0] at this; rw [← this, one_div_one_div]
  · rintro rfl; rw [one_div_one_div]; exact hT

example := lastna_frekvenca 1 1 1 _ _ _ (by norm_num) (by norm_num) krog_zgled (by simp) (by simp)

/-- Premisli: štirikratna kapaciteta: produkt LC štirikrat večji, koren dvakrat, nihajni čas dvakrat, frekvenca polovična.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#stirikratna-kapaciteta
besedilo: »Lastna frekvenca se razpolovi. Produkt $LC$ je štirikrat večji, njegov koren pa le dvakrat ($\sqrt{4} = 2$). Nihajni čas se zato podvoji, frekvenca pa razpolovi.« -/
theorem stirikratna_kapaciteta (L C : ℝ) :
    L * (4 * C) = 4 * (L * C) ∧ √(L * (4 * C)) = 2 * √(L * C) ∧ √4 = (2 : ℝ) ∧ T0 L (4 * C) = 2 * T0 L C ∧
      nu0 L (4 * C) = nu0 L C / 2 := by
  have e4 : √4 = (2 : ℝ) := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨by ring, ?_, e4, T0_stiri L C⟩
  rw [show L * (4 * C) = 4 * (L * C) by ring, Real.sqrt_mul (by norm_num), e4]

/-! ## Razlaga 8: induktivnost -/

/-- Razlaga 8: če je pretok sorazmeren s tokom, je razmerje Φ/I pri vsakem toku enako koeficientu L.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#induktivnost
besedilo: »$$L = \frac{\Phi}{I}$$« -/
theorem induktivnost (L : ℝ) (Φ : ℝ → ℝ) (h : ∀ I, Φ I = L * I) (I : ℝ) (hI : I ≠ 0) : L = Φ I / I := by
  rw [h]; field_simp

example := induktivnost 0.015 (fun I => 0.015 * I) (fun _ => rfl) 2 (by norm_num)

/-- Razlaga 8: pretok skozi vseh N enakih ovojev je N·Φ₁.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#pretok-vseh-ovojev
besedilo: »Tu je $\Phi$ pretok skozi vse ovoje skupaj, $N$-krat pretok skozi en ovoj: $\Phi = N\Phi_1$« -/
theorem pretok_vseh_ovojev (N : ℕ) (Φ₁ : ℝ) : ∑ _i : Fin N, Φ₁ = N * Φ₁ := by simp

/-- Razlaga 8: iz U Δt = −ΔΦ in Φ = LI sledi U = −L ΔI/Δt = −ΔΦ/Δt; predznak nasprotuje spremembi toka.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#samoindukcija
besedilo: »Za inducirano napetost velja $U_i = -L\dfrac{\Delta I}{\Delta t}$; minus pove, da nasprotuje spremembi toka (Lenzovo pravilo).« -/
theorem samoindukcija (L I₁ I₂ Δt U : ℝ) (hL : 0 < L) (ht : 0 < Δt) (h : U * Δt = -(L * I₂ - L * I₁)) :
    U = -L * ((I₂ - I₁) / Δt) ∧ U = -((L * I₂ - L * I₁) / Δt) ∧ (I₁ < I₂ → U < 0) ∧ (I₂ < I₁ → 0 < U) := by
  have e : U = -((L * I₂ - L * I₁) / Δt) := by rw [← neg_div, eq_div_iff ht.ne', h]
  refine ⟨by rw [e]; ring, e, fun h1 => ?_, fun h1 => ?_⟩
  · have : 0 < L * (I₂ - I₁) := mul_pos hL (by linarith)
    by_contra hh; nlinarith [mul_nonneg (not_lt.1 hh) ht.le]
  · have : 0 < L * (I₁ - I₂) := mul_pos hL (by linarith)
    by_contra hh; nlinarith [mul_nonneg (neg_nonneg.2 (not_lt.1 hh)) ht.le]

example := (samoindukcija 0.015 2 0 0.001 30 (by norm_num) (by norm_num) (by norm_num)).2.2.2 (by norm_num)

/-- Razlaga 8: delo vira proti inducirani napetosti L dI/dt pri vklopu od toka 0 do toka I(T) je L I²/2.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#magnetna-energija
besedilo: »$$W_{\mathrm{m}} = \frac{LI^2}{2}$$« -/
theorem magnetna_energija (L T : ℝ) (I I' : ℝ → ℝ) (h : ∀ t, HasDerivAt I (I' t) t) (hc : Continuous I')
    (h0 : I 0 = 0) : ∫ t in (0 : ℝ)..T, L * I' t * I t = L * I T ^ 2 / 2 := by
  have hI : Continuous I := continuous_iff_continuousAt.2 fun t => (h t).continuousAt
  rw [integral_eq_sub_of_hasDerivAt (f := fun t => L * I t ^ 2 / 2)]
  · rw [h0]; ring
  · intro t _
    refine ((((h t).pow 2).const_mul L).div_const 2).congr_deriv ?_
    push_cast; ring
  · exact (((continuous_const.mul hc).mul hI)).intervalIntegrable _ _

example := magnetna_energija 2 3 (fun t => t) (fun _ => 1) (fun t => hasDerivAt_id' t) continuous_const rfl

/-! ## Rešeni primeri 1 in 2 -/

/-- Primer 1: U₀ = √2 Uₑ je natanko obrnjena zveza Uₑ = U₀/√2; nihajni čas napetosti s ω = 2πν je 1/ν.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#obrazci-1
besedilo: »$U_0 = \sqrt{2}\, U_{\mathrm{ef}}$ in $t_0 = \dfrac{1}{\nu}$« -/
theorem obrazci_1 (U₀ Ue ν : ℝ) (hU : 0 < U₀) (hν : 0 < ν) :
    (Ue = U₀ / √2 ↔ U₀ = √2 * Ue) ∧ IsLeast (Periode fun t => U₀ * sin (2 * π * ν * t)) (1 / ν) := by
  have hp := pi_pos
  have h2 : √2 ≠ 0 := by have := k2.1; linarith
  exact ⟨by rw [eq_div_iff h2, eq_comm, mul_comm],
    ((temenska_in_krozna U₀ (2 * π * ν) ν hU (by positivity) hν).2.2 rfl)⟩

example := obrazci_1 325 230 50 (by norm_num) (by norm_num)

/-- Primer 1: iz Uₑ = U₀/√2 = 230 V je U₀ = √2·230 ≈ 325 V, prav tako 1,414·230.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#vticnica-u0
besedilo: »Temenska napetost je $\sqrt{2}$-krat večja od efektivne, saj efektivno dobimo z deljenjem s $\sqrt{2}$: $U_0 = 1{,}414 \cdot 230\,\mathrm{V} \approx 325\,\mathrm{V}$.« -/
theorem vticnica_U0 (U₀ : ℝ) (h : 230 = U₀ / √2) :
    U₀ = √2 * 230 ∧ |U₀ - 325| < 0.5 ∧ |1.414 * 230 - (325 : ℝ)| < 0.5 := by
  obtain ⟨a, b⟩ := k2
  have e : U₀ = √2 * 230 := by rw [eq_div_iff (by linarith)] at h; linarith
  refine ⟨e, by rw [e, abs_lt]; constructor <;> linarith, by rw [abs_lt]; norm_num⟩

example := vticnica_U0 (230 * √2) (by have := k2.1; field_simp)

/-- Primer 1: nihajni čas pri 50 Hz je 1/50 s = 0,02 s.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#vticnica-t0
besedilo: »Nihajni čas je obratna vrednost frekvence: $t_0 = \dfrac{1}{50\,\mathrm{Hz}} = 0{,}02\,\mathrm{s}$.« -/
theorem vticnica_t0 (t₀ : ℝ) (h : 50 * t₀ = 1) : t₀ = 1 / 50 ∧ t₀ = 0.02 := by constructor <;> linarith

example := vticnica_t0 0.02 (by norm_num)

/-- Primer 1, odgovor: napetost z Uₑ = 230 V, 50 Hz ima vrh √2·230 ≈ 325 V, najnižjo vrednost −√2·230, nihaj 20 ms.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#vticnica-odgovor
besedilo: »napetost v vtičnici niha med $+325\,\mathrm{V}$ in $-325\,\mathrm{V}$, en nihaj traja $20\,\mathrm{ms}$.« -/
theorem vticnica_odgovor :
    IsGreatest (Set.range fun t => √2 * 230 * sin (2 * π * 50 * t)) (√2 * 230) ∧
      IsLeast (Set.range fun t => √2 * 230 * sin (2 * π * 50 * t)) (-(√2 * 230)) ∧ |√2 * 230 - 325| < 0.5 ∧
      IsLeast (Periode fun t => √2 * 230 * sin (2 * π * 50 * t)) (20 * ms) := by
  have hp := pi_pos
  obtain ⟨a, b⟩ := k2
  have hA : 0 < √2 * 230 := by positivity
  have hw : 0 < 2 * π * 50 := by positivity
  refine ⟨vrh_sin _ _ hA.le hw, ⟨⟨-(π / 2) / (2 * π * 50), ?_⟩, ?_⟩, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  · change √2 * 230 * sin (2 * π * 50 * (-(π / 2) / (2 * π * 50))) = _
    rw [mul_div_cancel₀ _ hw.ne', sin_neg, sin_pi_div_two]; ring
  · rintro _ ⟨t, rfl⟩
    have := neg_one_le_sin (2 * π * 50 * t)
    change _ ≤ √2 * 230 * sin (2 * π * 50 * t)
    nlinarith
  · have := (nihajni_cas_50 _ hA).1
    rwa [(nihajni_cas_50 1 one_pos).2] at this

/-- Primer 2: iz Ohmovega zakona in efektivnih vrednosti: P̄ = UₑIₑ, R = Uₑ/Iₑ, I₀ = √2 Iₑ.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#obrazci-2
besedilo: »$\bar P = U_{\mathrm{ef}} I_{\mathrm{ef}}$, $R = \dfrac{U_{\mathrm{ef}}}{I_{\mathrm{ef}}}$, $I_0 = \sqrt{2}\, I_{\mathrm{ef}}$« -/
theorem obrazci_2 (R U₀ w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hU : 0 < U₀) (hw : 0 < w) (h : Upornik R U₀ w U I) :
    povp (fun t => U t * I t) (2 * π / w) = U₀ / √2 * (U₀ / R / √2) ∧ R = U₀ / √2 / (U₀ / R / √2) ∧
      U₀ / R = √2 * (U₀ / R / √2) := by
  refine ⟨(efektivni_tok R U₀ w 0 U I hR hU.le hw h le_rfl).2.1, by field_simp, by field_simp⟩

example := obrazci_2 2 6 1 _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled

/-- Primer 2: iz 1500 = 230·Iₑ je Iₑ ≈ 6,52 A.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#plosca-tok
besedilo: »Moč na nalepki je povprečna, zato iz nje dobimo efektivni tok: $I_{\mathrm{ef}} = \dfrac{1500\,\mathrm{W}}{230\,\mathrm{V}} \approx 6{,}52\,\mathrm{A}$.« -/
theorem plosca_tok (Ie : ℝ) (h : 1500 = 230 * Ie) : Ie = 1500 / 230 ∧ |Ie - 6.52| < 0.005 := by
  have e : Ie = 1500 / 230 := by linarith
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩

example := plosca_tok (1500 / 230) (by norm_num)

/-- Primer 2: Ohmov zakon U₀ = R I₀ velja natanko tedaj kot za efektivni vrednosti; 230/6,52 ≈ 35,3 Ω.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#plosca-upor
besedilo: »Ohmov zakon velja tudi za efektivni vrednosti, ker obe dobimo iz temenskih z deljenjem s $\sqrt{2}$: $R = \dfrac{230\,\mathrm{V}}{6{,}52\,\mathrm{A}} \approx 35{,}3\,\Omega$.« -/
theorem plosca_upor (R U₀ I₀ : ℝ) : (U₀ = R * I₀ ↔ U₀ / √2 = R * (I₀ / √2)) ∧ |230 / 6.52 - (35.3 : ℝ)| < 0.05 := by
  have h2 : √2 ≠ 0 := by have := k2.1; linarith
  exact ⟨by rw [← mul_div_assoc, div_left_inj₀ h2], by rw [abs_lt]; norm_num⟩

/-- Primer 2: I₀ = √2 Iₑ; 1,414·6,52 ≈ 9,22 A, enako natančna vrednost √2·1500/230.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#plosca-temenski
besedilo: »Temenski tok je $\sqrt{2}$-krat večji: $I_0 = 1{,}414 \cdot 6{,}52\,\mathrm{A} \approx 9{,}22\,\mathrm{A}$.« -/
theorem plosca_temenski (I₀ : ℝ) (h : 1500 / 230 = I₀ / √2) :
    I₀ = √2 * (1500 / 230) ∧ |1.414 * 6.52 - (9.22 : ℝ)| < 0.005 ∧ |I₀ - 9.22| < 0.005 := by
  obtain ⟨a, b⟩ := k2
  have e : I₀ = √2 * (1500 / 230) := by rw [eq_div_iff (by linarith)] at h; linarith
  refine ⟨e, by rw [abs_lt]; norm_num, by rw [e, abs_lt]; constructor <;> linarith⟩

example := plosca_temenski (1500 / 230 * √2) (by have := k2.1; field_simp)

/-- Primer 2, odgovor: iz 1500 = 230·Iₑ in 230 = R·Iₑ: 6,5 A, 35 Ω, vrh 9,2 A.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#plosca-odgovor
besedilo: »skozi ploščo teče efektivni tok $6{,}5\,\mathrm{A}$, njen upor je $35\,\Omega$, tok pa v vrhu doseže $9{,}2\,\mathrm{A}$.« -/
theorem plosca_odgovor (Ie R : ℝ) (h1 : 1500 = 230 * Ie) (h2 : 230 = R * Ie) :
    |Ie - 6.5| < 0.05 ∧ |R - 35| < 0.5 ∧ |√2 * Ie - 9.2| < 0.05 := by
  obtain ⟨a, b⟩ := k2
  have e : Ie = 1500 / 230 := by linarith
  subst e
  have e : R = 230 * 230 / 1500 := by linarith
  subst e
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩

example := plosca_odgovor (1500 / 230) (230 * 230 / 1500) (by norm_num) (by norm_num)

/-! ## Rešena primera 3 in 4 -/

/-- Primer 3: obrat enačbe za lastno frekvenco, za pozitivne L, C, ν enakovredna oblika.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kapaciteta-obrat
besedilo: »Iz $\nu_0 = \dfrac{1}{2\pi\sqrt{LC}}$ izrazimo $C = \dfrac{1}{4\pi^2 \nu_0^2 L}$.« -/
theorem kapaciteta_obrat (L C ν : ℝ) (hL : 0 < L) (hC : 0 < C) (hν : 0 < ν) :
    ν = 1 / (2 * π * √(L * C)) ↔ C = 1 / (4 * π ^ 2 * ν ^ 2 * L) := (kapaciteta L C ν hL hC hν).1

example := kapaciteta_obrat 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: kvadrirana enačba; C in ν² v njej zamenjata mesti.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kvadriranje
besedilo: »Enačbo za lastno frekvenco kvadriramo, da se znebimo korena: $\nu_0^2 = \dfrac{1}{4\pi^2 L C}$. Nato $C$ in $\nu_0^2$ zamenjata mesti.« -/
theorem kvadriranje (L C ν : ℝ) (hL : 0 < L) (hC : 0 < C) (hν : 0 < ν) :
    (ν = 1 / (2 * π * √(L * C)) ↔ ν ^ 2 = 1 / (4 * π ^ 2 * L * C)) ∧
      (ν ^ 2 = 1 / (4 * π ^ 2 * L * C) ↔ C = 1 / (4 * π ^ 2 * L * ν ^ 2)) := by
  obtain ⟨h1, h2⟩ := kapaciteta L C ν hL hC hν
  refine ⟨h2, h2.symm.trans (h1.trans ?_)⟩
  rw [show 4 * π ^ 2 * ν ^ 2 * L = 4 * π ^ 2 * L * ν ^ 2 by ring]

example := kvadriranje 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem pi2m : 39.4784 < 4 * π ^ 2 ∧ 4 * π ^ 2 < 39.4785 := by
  obtain ⟨a, b⟩ := pim; constructor <;> nlinarith

/-- Primer 3, korak 2: 4π² ≈ 39,48, ν² = 6,25·10⁸, ν²L = 3,75·10⁴.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#imenovalec-po-delih
besedilo: »Izračunamo imenovalec po delih: $4\pi^2 \approx 39{,}48$ in $\nu_0^2 = 6{,}25\cdot10^{8}\,\mathrm{Hz^2}$, pomnoženo z $L$: $\nu_0^2 L = 6{,}25\cdot10^{8} \cdot 6{,}0\cdot10^{-5} = 3{,}75\cdot10^{4}$ (v osnovnih enotah).« -/
theorem imenovalec_po_delih : |4 * π ^ 2 - 39.48| < 0.005 ∧ ((2.5 * 10 ^ 4) ^ 2 : ℝ) = 6.25 * 10 ^ 8 ∧
    ((2.5 * 10 ^ 4) ^ 2 * (6.0 * 10 ^ (-5 : ℤ)) : ℝ) = 6.25 * 10 ^ 8 * (6.0 * 10 ^ (-5 : ℤ)) ∧
    (6.25 * 10 ^ 8 * (6.0 * 10 ^ (-5 : ℤ)) : ℝ) = 3.75 * 10 ^ 4 := by
  obtain ⟨a, b⟩ := pi2m
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by norm_num, by norm_num, by norm_num⟩

/-- Primer 3, korak 3: 39,48·3,75·10⁴ ≈ 1,48·10⁶.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#imenovalec
besedilo: »Imenovalec: $39{,}48 \cdot 3{,}75\cdot10^{4} \approx 1{,}48\cdot10^{6}$.« -/
theorem imenovalec : |39.48 * (3.75 * 10 ^ 4) - (1.48 * 10 ^ 6 : ℝ)| < 0.005 * 10 ^ 6 := by rw [abs_lt]; norm_num

/-- Primer 3, korak 4: 1/(1,48·10⁶) ≈ 6,8·10⁻⁷ F.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kapaciteta-izid
besedilo: »$C = \dfrac{1}{1{,}48\cdot10^{6}}\,\mathrm{F} \approx 6{,}8\cdot10^{-7}\,\mathrm{F}$.« -/
theorem kapaciteta_izid : |1 / (1.48 * 10 ^ 6) - (6.8 * 10 ^ (-7 : ℤ) : ℝ)| < 0.05 * 10 ^ (-7 : ℤ) := by
  rw [abs_lt]; norm_num

/-- Primer 3, odgovor: krog z L = 60 µH in lastno frekvenco 25 kHz ima C ≈ 0,68 µF (na stotinko).
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kapaciteta-odgovor
besedilo: »potrebujemo kondenzator s kapaciteto približno $0{,}68\,\mu\mathrm{F}$.« -/
theorem kapaciteta_odgovor (C : ℝ) (hC : 0 < C) (h : 2.5 * 10 ^ 4 = nu0 (60 / 10 ^ 6) C) :
    |C - 0.68 / 10 ^ 6| < 0.005 / 10 ^ 6 := by
  have e := (kapaciteta _ C _ (by norm_num) hC (by norm_num)).1.1 h
  obtain ⟨a, b⟩ := pi2m
  have hD : 0 < 4 * π ^ 2 * (2.5 * 10 ^ 4) ^ 2 * (60 / 10 ^ 6) := by positivity
  rw [eq_div_iff hD.ne'] at e
  rw [abs_lt]; constructor <;> · norm_num at e ⊢; nlinarith

example := kapaciteta_odgovor (1 / (4 * π ^ 2 * (2.5 * 10 ^ 4) ^ 2 * (60 / 10 ^ 6))) (by positivity)
  ((kapaciteta _ _ _ (by norm_num) (by positivity) (by norm_num)).1.2 rfl)

/-- Primer 4: nihajni čas nihajnega kroga in njegova obratna vrednost, lastna frekvenca.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#obrazci-4
besedilo: »$t_0 = 2\pi\sqrt{LC}$ in $\nu_0 = \dfrac{1}{t_0}$« -/
theorem obrazci_4 (L C ν : ℝ) (q I I' : ℝ → ℝ) (hL : 0 < L) (hC : 0 < C) (h : NihajniKrog L C q I I') (hq : q 0 ≠ 0)
    (hI : I 0 = 0) : IsLeast (Periode q) (2 * π * √(L * C)) ∧
      (ν * (2 * π * √(L * C)) = 1 ↔ ν = 1 / (2 * π * √(L * C))) := by
  have := T0_poz hL hC
  rw [T0] at this
  exact ⟨krog_perioda hL hC h hq hI, (eq_div_iff this.ne').symm⟩

example := obrazci_4 1 1 1 _ _ _ (by norm_num) (by norm_num) krog_zgled (by simp) (by simp)

/-- Primer 4, korak 1: produkt LC.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#radio-produkt
besedilo: »Produkt: $LC = 2{,}5\cdot10^{-4} \cdot 1{,}0\cdot10^{-10} = 2{,}5\cdot10^{-14}$ (v $\mathrm{s^2}$).« -/
theorem radio_produkt : (0.25 * mH) * (100 / 10 ^ 12) = 2.5 * 10 ^ (-4 : ℤ) * (1.0 * 10 ^ (-10 : ℤ)) ∧
    (2.5 * 10 ^ (-4 : ℤ) * (1.0 * 10 ^ (-10 : ℤ)) : ℝ) = 2.5 * 10 ^ (-14 : ℤ) := by constructor <;> norm_num [mH]

/-- pomozno -/
theorem radio_k : 1.581 / 10 ^ 7 < √(2.5 * 10 ^ (-14 : ℤ)) ∧ √(2.5 * 10 ^ (-14 : ℤ)) < 1.5812 / 10 ^ 7 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Primer 4, korak 2: koren iz 2,5·10⁻¹⁴ ≈ 1,58·10⁻⁷.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#radio-koren
besedilo: »Koren: $\sqrt{2{,}5\cdot10^{-14}} \approx 1{,}58\cdot10^{-7}$ (v $\mathrm{s}$).« -/
theorem radio_koren : |√(2.5 * 10 ^ (-14 : ℤ)) - 1.58 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) := by
  obtain ⟨a, b⟩ := radio_k
  norm_num at a b ⊢; rw [abs_lt]; constructor <;> linarith

/-- Primer 4: t₀ ≈ 9,9·10⁻⁷ s (iz zaokroženega korena in natančno), manj kot 1 µs; ν₀ ≈ 1,0·10⁶ Hz = 1,0 MHz.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#radio-izid
besedilo: »$t_0 = 2\pi \cdot 1{,}58\cdot10^{-7}\,\mathrm{s} \approx 9{,}9\cdot10^{-7}\,\mathrm{s}$, torej skoraj $1\,\mu\mathrm{s}$. Lastna frekvenca je $\nu_0 = \dfrac{1}{t_0} \approx 1{,}0\cdot10^{6}\,\mathrm{Hz} = 1{,}0\,\mathrm{MHz}$« -/
theorem radio_izid : |2 * π * (1.58 / 10 ^ 7) - 9.9 / 10 ^ 7| < 0.05 / 10 ^ 7 ∧
    |T0 (0.25 * mH) (100 / 10 ^ 12) - 9.9 / 10 ^ 7| < 0.05 / 10 ^ 7 ∧ T0 (0.25 * mH) (100 / 10 ^ 12) < 1 / 10 ^ 6 ∧
    |nu0 (0.25 * mH) (100 / 10 ^ 12) - 1.0 * 10 ^ 6| < 0.05 * 10 ^ 6 := by
  obtain ⟨a, b⟩ := pim
  obtain ⟨c, d⟩ := radio_k
  have e : (0.25 * mH) * (100 / 10 ^ 12) = 2.5 * 10 ^ (-14 : ℤ) := by norm_num [mH]
  rw [T0_nu0, T0, e]
  generalize √(2.5 * 10 ^ (-14 : ℤ)) = s at *
  have hs : 0 < s := by norm_num at c; linarith
  have t1 : 9.93 / 10 ^ 7 < 2 * π * s := by norm_num at c ⊢; nlinarith
  have t2 : 2 * π * s < 9.94 / 10 ^ 7 := by norm_num at c d ⊢; nlinarith
  generalize 2 * π * s = T at *
  have hT : 0 < T := by norm_num at t1; linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · norm_num; rw [abs_lt]; constructor <;> linarith
  · norm_num at t1 t2 ⊢; rw [abs_lt]; constructor <;> linarith
  · norm_num at t2 ⊢; linarith
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hT, div_lt_iff₀ hT]
    norm_num at t1 t2 ⊢; constructor <;> linarith

/-! ## Rešeni primer 5: šolski generator -/

/-- Primer 5: za generator pri ν obratih v sekundi je temenska napetost NSB·2πν, efektivna pa U₀/√2.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#obrazci-5
besedilo: »$\omega = 2\pi\nu$, $U_0 = NSB\omega$ in $U_{\mathrm{ef}} = \dfrac{U_0}{\sqrt{2}}$« -/
theorem obrazci_5 (N S B ν R Ue : ℝ) (U I : ℝ → ℝ) (hN : 0 < N) (hS : 0 < S) (hB : 0 < B) (hν : 0 < ν) (hR : 0 < R)
    (h : Generator N S B (2 * π * ν) U) (hI : ∀ t, U t = R * I t) (hUe : 0 ≤ Ue) :
    IsLeast (Periode U) (1 / ν) ∧ IsGreatest (Set.range U) (N * S * B * (2 * π * ν)) ∧
      (Ue ^ 2 / R = povp (fun t => U t * I t) (1 / ν) ↔ Ue = N * S * B * (2 * π * ν) / √2) := by
  have hp := pi_pos
  have hw : 0 < 2 * π * ν := by positivity
  have hA : 0 < N * S * B * (2 * π * ν) := by positivity
  have e := gen_U h
  have eT : 2 * π / (2 * π * ν) = 1 / ν := by field_simp
  have := efektivna_napetost R _ _ Ue U I hR hA.le hw ⟨e, hI⟩ hUe
  rw [eT] at this
  refine ⟨?_, ?_, this⟩
  · rw [show U = _ from funext e, ← eT]; exact per_sin _ _ hA.ne' hw
  · rw [show U = _ from funext e]; exact vrh_sin _ _ hA.le hw

example := obrazci_5 1 1 1 1 1 1 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (gen_obstaja _ _ _ _) (fun t => (one_mul _).symm) (by norm_num)

/-- Primer 5, korak 1: 100 cm² = 0,01 m².
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#generator-ploskev
besedilo: »Ploskev v kvadratnih metrih: $S = 0{,}01\,\mathrm{m^2}$.« -/
theorem generator_ploskev : 100 * cm2 = 0.01 := by norm_num [cm2]
/-- Primer 5, korak 2: 2π·50 = 314 na celo število.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#generator-omega
besedilo: »$\omega = 2\pi \cdot 50\,\mathrm{Hz} \approx 314\,\mathrm{s^{-1}}$.« -/
theorem generator_omega : |2 * π * 50 - 314| < 0.5 := by
  obtain ⟨a, b⟩ := pim; rw [abs_lt]; constructor <;> linarith
/-- Primer 5, korak 3: NSB = 0,24.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#generator-nsb
besedilo: »$NSB = 200 \cdot 0{,}01 \cdot 0{,}12\,\mathrm{Vs}$, to je $0{,}24\,\mathrm{Vs}$.« -/
theorem generator_nsb : 200 * (100 * cm2) * 0.12 = 200 * 0.01 * 0.12 ∧ (200 * 0.01 * 0.12 : ℝ) = 0.24 := by
  constructor <;> norm_num [cm2]
/-- Primer 5, korak 4: 0,24·314 je na desetinko 75,4 V, enako natančna temenska napetost.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#generator-u0
besedilo: »$U_0 = 0{,}24\,\mathrm{Vs} \cdot 314\,\mathrm{s^{-1}}$, to je približno $75{,}4\,\mathrm{V}$.« -/
theorem generator_u0 : |0.24 * 314 - (75.4 : ℝ)| < 0.05 ∧ |200 * (100 * cm2) * 0.12 * (2 * π * 50) - 75.4| < 0.05 := by
  obtain ⟨a, b⟩ := pim
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  norm_num [cm2]; rw [abs_lt]; constructor <;> linarith
/-- pomozno -/
theorem obrk2 : 0.707105 < 1 / √2 ∧ 1 / √2 < 0.70711 := by
  obtain ⟨a, b⟩ := k2; rw [deli_k2]; constructor <;> linarith
/-- Primer 5, korak 5: 75,4/√2 je na desetinko 53,3 V, enako natančna efektivna napetost.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#generator-uef
besedilo: »$U_{\mathrm{ef}} = \dfrac{75{,}4\,\mathrm{V}}{\sqrt{2}} \approx 53{,}3\,\mathrm{V}$.« -/
theorem generator_uef : |75.4 / √2 - 53.3| < 0.05 ∧ |200 * (100 * cm2) * 0.12 * (2 * π * 50) / √2 - 53.3| < 0.05 := by
  obtain ⟨a, b⟩ := pim
  obtain ⟨c, d⟩ := obrk2
  rw [div_eq_mul_one_div, div_eq_mul_one_div (_ * _)]
  generalize 1 / √2 = r at *
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  norm_num [cm2]; rw [abs_lt]; constructor <;> nlinarith
/-- Primer 5, odgovor: temenska napetost 75 V, efektivna 53 V (na volt).
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#generator-odgovor
besedilo: »generator da temensko napetost $75\,\mathrm{V}$ in efektivno $53\,\mathrm{V}$.« -/
theorem generator_odgovor : |200 * (100 * cm2) * 0.12 * (2 * π * 50) - 75| < 0.5 ∧
    |200 * (100 * cm2) * 0.12 * (2 * π * 50) / √2 - 53| < 0.5 := by
  have h1 := abs_lt.1 generator_u0.2; have h2 := abs_lt.1 generator_uef.2
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

/-! ## Rešeni primer 6: energija tuljave -/

/-- Primer 6: iz Φ = LI, energije kot dela pri linearnem naraščanju toka in indukcijskega zakona za |U|.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#obrazci-6
besedilo: »$L = \dfrac{\Phi}{I}$, $W_{\mathrm{m}} = \dfrac{LI^2}{2}$ in $|U_i| = L\dfrac{\Delta I}{\Delta t}$« -/
theorem obrazci_6 (L I Φ Δt U : ℝ) (hI : 0 < I) (hL : 0 < L) (ht : 0 < Δt) (hΦ : Φ = L * I)
    (hU : U * Δt = -(L * 0 - L * I)) :
    L = Φ / I ∧ (∫ t in (0 : ℝ)..1, L * I * (I * t)) = L * I ^ 2 / 2 ∧ |U| = L * (I / Δt) := by
  refine ⟨by rw [hΦ]; field_simp, ?_, ?_⟩
  · have := magnetna_energija L 1 (fun t => I * t) (fun _ => I)
      (fun t => ((hasDerivAt_id' t).const_mul I).congr_deriv (by ring)) continuous_const (by ring)
    rwa [mul_one] at this
  · have e : U = L * (I / Δt) := by rw [← mul_div_assoc, eq_div_iff ht.ne', hU]; ring
    rw [e, abs_of_pos (by positivity)]

example := obrazci_6 0.015 2 0.03 0.001 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 6, korak 1: iz 0,030 = L·2,0 je L = 0,015 H = 15 mH.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#tuljava-l
besedilo: »$L = \dfrac{0{,}030\,\mathrm{Vs}}{2{,}0\,\mathrm{A}} = 0{,}015\,\mathrm{H}$, to je $15\,\mathrm{mH}$.« -/
theorem tuljava_l (L : ℝ) (h : 0.030 = L * 2.0) : L = 0.030 / 2.0 ∧ L = 0.015 ∧ L = 15 * mH := by
  have e : L = 0.015 := by norm_num at h ⊢; linarith
  rw [e]; refine ⟨?_, ?_, ?_⟩ <;> norm_num [mH]
example := tuljava_l 0.015 (by norm_num)
/-- Primer 6, korak 2: energija 0,030 J.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#tuljava-w
besedilo: »$W_{\mathrm{m}} = \dfrac{0{,}015\,\mathrm{H} \cdot (2{,}0\,\mathrm{A})^2}{2}$, to je $0{,}030\,\mathrm{J}$.« -/
theorem tuljava_w (L : ℝ) (h : 0.030 = L * 2.0) :
    L * 2.0 ^ 2 / 2 = 0.015 * 2.0 ^ 2 / 2 ∧ (0.015 * 2.0 ^ 2 / 2 : ℝ) = 0.030 := by
  rw [(tuljava_l L h).2.1]; norm_num
example := tuljava_w 0.015 (by norm_num)
/-- Primer 6, korak 3: tok pade z 2,0 A na 0, čas 1,0 ms je 0,001 s.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#tuljava-padec
besedilo: »Tok pade za $\Delta I = 2{,}0\,\mathrm{A}$ v $\Delta t = 0{,}001\,\mathrm{s}$.« -/
theorem tuljava_padec : |0 - 2.0| = (2.0 : ℝ) ∧ 1.0 * ms = 0.001 := by constructor <;> norm_num [ms]
/-- Primer 6, korak 4: |U| = 0,015·2,0/0,001 = 30 V.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#tuljava-u
besedilo: »$|U_i| = 0{,}015\,\mathrm{H} \cdot \dfrac{2{,}0\,\mathrm{A}}{0{,}001\,\mathrm{s}}$, to je $30\,\mathrm{V}$.« -/
theorem tuljava_u (U : ℝ) (h : U * 0.001 = -(0.015 * 0 - 0.015 * 2.0)) :
    |U| = 0.015 * (2.0 / 0.001) ∧ (0.015 * (2.0 / 0.001) : ℝ) = 30 := by
  have e : U = 30 := by norm_num at h; linarith
  rw [e]; norm_num
example := tuljava_u 30 (by norm_num)
/-- Primer 6, odgovor: 15 mH, 0,030 J, 30 V; krajši čas izklopa da večjo napetost.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#tuljava-odgovor
besedilo: »induktivnost je $15\,\mathrm{mH}$, tuljava hrani $0{,}030\,\mathrm{J}$. Ob izklopu se inducira okoli $30\,\mathrm{V}$, pri hitrejšem izklopu še več.« -/
theorem tuljava_odgovor (L Δt : ℝ) (h : 0.030 = L * 2.0) (h0 : 0 < Δt) (h1 : Δt < 1.0 * ms) :
    L = 15 * mH ∧ L * 2.0 ^ 2 / 2 = 0.030 ∧ L * (2.0 / (1.0 * ms)) = 30 ∧ 30 < L * (2.0 / Δt) := by
  have e := (tuljava_l L h).2.1
  refine ⟨(tuljava_l L h).2.2, (tuljava_w L h).1.trans (tuljava_w L h).2, by rw [e]; norm_num [ms], ?_⟩
  rw [e, ← mul_div_assoc, lt_div_iff₀ h0]; norm_num [ms] at h1 ⊢; linarith
example := tuljava_odgovor 0.015 0.0005 (by norm_num) (by norm_num) (by norm_num [ms])

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: napetost z efektivno vrednostjo 230 V ima vrh √2·230 ≈ 325 V, ki je večji od 230 V.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#napaka-najvec-230
besedilo: »Številka na nalepki je efektivna vrednost. Napetost v vrhu doseže $325\,\mathrm{V}$.« -/
theorem napaka_najvec_230 (U₀ w : ℝ) (h : 230 = U₀ / √2) (hw : 0 < w) :
    IsGreatest (Set.range fun t => U₀ * sin (w * t)) U₀ ∧ |U₀ - 325| < 0.5 ∧ 230 < U₀ := by
  obtain ⟨e, h1, -⟩ := vticnica_U0 U₀ h
  have := k2.1
  exact ⟨vrh_sin _ _ (by rw [e]; positivity) hw, h1, by linarith⟩
example := napaka_najvec_230 (230 * √2) 1 (by have := k2.1; field_simp) (by norm_num)

/-- Pogoste napake: moč ½U₀²/R (polovica največje) ima stalna napetost U₀/√2 ≈ 0,71 U₀, ne U₀/2 (ta da le četrtino).
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#napaka-polovica
besedilo: »Ker je moč sorazmerna s kvadratom napetosti, se napetost deli s $\sqrt{2}$, ne z $2$: $U_{\mathrm{ef}} \approx 0{,}71\,U_0$.« -/
theorem napaka_polovica (U₀ R : ℝ) (hU : 0 < U₀) (hR : 0 < R) :
    (U₀ / √2) ^ 2 / R = 1 / 2 * (U₀ ^ 2 / R) ∧ (U₀ / 2) ^ 2 / R = 1 / 4 * (U₀ ^ 2 / R) ∧
      (U₀ / 2) ^ 2 / R ≠ 1 / 2 * (U₀ ^ 2 / R) ∧ |U₀ / √2 - 0.71 * U₀| < 0.005 * U₀ := by
  have e : (U₀ / 2) ^ 2 / R = 1 / 4 * (U₀ ^ 2 / R) := by ring
  have hk : 0 < U₀ ^ 2 / R := by positivity
  obtain ⟨a, b⟩ := k2
  refine ⟨by rw [div_pow, Real.sq_sqrt (by norm_num)]; ring, e, fun h => by linarith, ?_⟩
  rw [deli_k2, abs_lt]; constructor <;> nlinarith
example := napaka_polovica 325 2 (by norm_num) (by norm_num)

/-- Pogoste napake: povprečje sinusne napetosti v celem nihaju je nič, efektivna napetost U₀/√2 (z enako povprečno močjo) ni.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#napaka-povprecje
besedilo: »Povprečje sinusne napetosti v celem nihaju je nič. Efektivna vrednost ni povprečje napetosti, ampak tista enosmerna napetost, ki da enako povprečno moč.« -/
theorem napaka_povprecje (R U₀ w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hU : 0 < U₀) (hw : 0 < w) (h : Upornik R U₀ w U I) :
    povp U (2 * π / w) = 0 ∧ U₀ / √2 ≠ povp U (2 * π / w) ∧
      ∀ Ue, 0 ≤ Ue → (Ue ^ 2 / R = povp (fun t => U t * I t) (2 * π / w) ↔ Ue = U₀ / √2) := by
  have e := (zakaj_greje R U₀ w U I hR hU hw h).2.2.1
  exact ⟨e, by rw [e]; positivity, fun Ue h1 => efektivna_napetost R U₀ w Ue U I hR hU.le hw h h1⟩
example := (napaka_povprecje 2 6 1 _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled).2.2 1 (by norm_num)

/-- Pogoste napake: ν₀·√(LC) je stalno (obratna sorazmernost s korenom); štirikratni C frekvenco razpolovi, ne početvrti.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#napaka-koren
besedilo: »Lastna frekvenca je obratno sorazmerna s $\sqrt{LC}$, zato štirikrat večji $C$ frekvenco le razpolovi.« -/
theorem napaka_koren (L C : ℝ) (hL : 0 < L) (hC : 0 < C) :
    nu0 L C * √(L * C) = 1 / (2 * π) ∧ nu0 L (4 * C) = nu0 L C / 2 ∧ nu0 L (4 * C) ≠ nu0 L C / 4 := by
  have hp := pi_pos
  have h0 : 0 < nu0 L C := by unfold nu0; positivity
  refine ⟨by unfold nu0; field_simp, (T0_stiri L C).2, by rw [(T0_stiri L C).2]; intro h; linarith⟩
example := napaka_koren 1 1 (by norm_num) (by norm_num)

/-- Pogoste napake: ko je kondenzator prazen (q = 0), je tok po velikosti največji in vsa energija je LI²/2.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#napaka-prazen
besedilo: »V tem trenutku je tok največji in vsa energija je v magnetnem polju tuljave.« -/
theorem napaka_prazen (L C : ℝ) (q I I' : ℝ → ℝ) (hL : 0 < L) (hC : 0 < C) (h : NihajniKrog L C q I I') (t : ℝ)
    (hq : q t = 0) : (∀ s, |I s| ≤ |I t|) ∧ ∀ s, q s ^ 2 / (2 * C) + L * I s ^ 2 / 2 = L * I t ^ 2 / 2 := by
  have e : ∀ s, q s ^ 2 / (2 * C) + L * I s ^ 2 / 2 = L * I t ^ 2 / 2 := fun s => by
    rw [krog_energija h s t, hq]; ring
  refine ⟨fun s => sq_le_sq.1 ?_, e⟩
  have h1 := e s
  have : 0 ≤ q s ^ 2 / (2 * C) := by positivity
  have h2 : L * I s ^ 2 ≤ L * I t ^ 2 := by linarith
  exact le_of_mul_le_mul_left h2 hL
example := napaka_prazen 1 1 _ _ _ (by norm_num) (by norm_num) krog_zgled (π / 2) (by simp)

/-- Povzetek: generator pri ν obratih na sekundo da sinusno napetost z nihajnim časom 1/ν; pri 50 Hz je to 20 ms.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#povzetek-generator
besedilo: »Generator ustvari sinusno napetost $U = U_0 \sin(\omega t)$, $\omega = 2\pi\nu$, $t_0 = \dfrac{1}{\nu}$. Omrežje: $50\,\mathrm{Hz}$, $t_0 = 20\,\mathrm{ms}$.« -/
theorem povzetek_generator (N S B ν : ℝ) (U : ℝ → ℝ) (hN : 0 < N) (hS : 0 < S) (hB : 0 < B) (hν : 0 < ν)
    (h : Generator N S B (2 * π * ν) U) :
    (∃ U₀, 0 < U₀ ∧ ∀ t, U t = U₀ * sin (2 * π * ν * t)) ∧ IsLeast (Periode U) (1 / ν) ∧ 1 / 50 = 20 * ms := by
  have hp := pi_pos
  have hA : 0 < N * S * B * (2 * π * ν) := by positivity
  refine ⟨⟨_, hA, gen_U h⟩, ?_, by norm_num [ms]⟩
  rw [show U = _ from funext (gen_U h), ← show 2 * π / (2 * π * ν) = 1 / ν by field_simp]
  exact per_sin _ _ hA.ne' (by positivity)
example := povzetek_generator 1 1 1 1 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (gen_obstaja _ _ _ _)

/-- Povzetek: moč na uporniku je med 0 in P₀ = U₀I₀ (obe vrednosti doseže), povprečna je P₀/2.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#povzetek-moc
besedilo: »Moč na uporniku niha med $0$ in $P_0$; povprečna moč je $\bar P = \dfrac{P_0}{2}$.« -/
theorem povzetek_moc (R U₀ w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hU : 0 < U₀) (hw : 0 < w) (h : Upornik R U₀ w U I) :
    IsLeast (Set.range fun t => U t * I t) 0 ∧ IsGreatest (Set.range fun t => U t * I t) (U₀ * (U₀ / R)) ∧
      povp (fun t => U t * I t) (2 * π / w) = U₀ * (U₀ / R) / 2 :=
  ⟨(moc_niha R U₀ w U I hR hU hw h).2.1, (moc_niha R U₀ w U I hR hU hw h).2.2.1, povprecna_moc R U₀ w U I hR hw h⟩
example := povzetek_moc 2 6 1 _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled

/-- Povzetek: efektivni vrednosti kot stalni vrednosti z enako povprečno močjo, P̄ = UₑIₑ; 325 V je √2·230 V.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#povzetek-efektivna
besedilo: »Efektivna vrednost je enosmerna vrednost z enako povprečno močjo: $U_{\mathrm{ef}} = \dfrac{U_0}{\sqrt{2}}$, $I_{\mathrm{ef}} = \dfrac{I_0}{\sqrt{2}}$, $\bar P = U_{\mathrm{ef}} I_{\mathrm{ef}}$. Omrežje: $230\,\mathrm{V}$ efektivno, $325\,\mathrm{V}$ temensko.« -/
theorem povzetek_efektivna (R U₀ w Ue Ie : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hU : 0 < U₀) (hw : 0 < w)
    (h : Upornik R U₀ w U I) (h1 : 0 ≤ Ue) (h2 : 0 ≤ Ie) (h3 : Ue ^ 2 / R = povp (fun t => U t * I t) (2 * π / w))
    (h4 : R * Ie ^ 2 = povp (fun t => U t * I t) (2 * π / w)) :
    Ue = U₀ / √2 ∧ Ie = U₀ / R / √2 ∧ povp (fun t => U t * I t) (2 * π / w) = Ue * Ie ∧ |√2 * 230 - 325| < 0.5 := by
  have a := (efektivna_napetost R U₀ w Ue U I hR hU.le hw h h1).1 h3
  obtain ⟨b, c, d⟩ := efektivni_tok R U₀ w Ie U I hR hU.le hw h h2
  exact ⟨a, b.1 h4, by rw [a, b.1 h4, c], by rwa [mul_comm]⟩
example := povzetek_efektivna 2 6 1 (6 / √2) (6 / 2 / √2) _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled
  (by positivity) (by positivity)
  ((efektivna_napetost 2 6 1 _ _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled (by positivity)).2 rfl)
  ((efektivni_tok 2 6 1 _ _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled (by positivity)).1.2 rfl)

/-- Povzetek: temenska napetost generatorja z N ovoji in napetost enega ovoja.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#povzetek-ovoji
besedilo: »Generator z $N$ ovoji: $U_0 = NSB\omega$ (priloga za en ovoj: $U_i = \omega S B \sin\omega t$).« -/
theorem povzetek_ovoji (N S B w : ℝ) (U U₁ : ℝ → ℝ) (hN : 0 < N) (hS : 0 < S) (hB : 0 < B) (hw : 0 < w)
    (h : Generator N S B w U) (h1 : ∀ t, HasDerivAt (fun t => B * S * cos (w * t)) (-U₁ t) t) :
    IsGreatest (Set.range U) (N * S * B * w) ∧ ∀ t, U₁ t = w * S * B * sin (w * t) := by
  refine ⟨?_, napetost_ovoja S B w U₁ h1⟩
  rw [show U = _ from funext (gen_U h)]; exact vrh_sin _ _ (by positivity) hw
example := povzetek_ovoji 5 1 2 3 _ (fun t => 3 * 1 * 2 * sin (3 * t)) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (gen_obstaja _ _ _ _) (fun t => ((odvod_cos 3 t).const_mul (2 * 1)).congr_deriv (by ring))

/-- Povzetek: L = Φ/I, energija kot delo pri vklopu, inducirana napetost ima nasprotni predznak kot sprememba toka.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#povzetek-tuljava
besedilo: »Tuljava: $L = \dfrac{\Phi}{I}$, $W_{\mathrm{m}} = \dfrac{LI^2}{2}$; samoindukcija nasprotuje spremembi toka.« -/
theorem povzetek_tuljava (L i Φ I₂ Δt U : ℝ) (hL : 0 < L) (hi : 0 < i) (ht : 0 < Δt) (hΦ : Φ = L * i)
    (hU : U * Δt = -(L * I₂ - L * i)) :
    L = Φ / i ∧ (∫ t in (0 : ℝ)..1, L * i * (i * t)) = L * i ^ 2 / 2 ∧ (i < I₂ → U < 0) ∧ (I₂ < i → 0 < U) := by
  have h1 := obrazci_6 L i Φ 1 (L * i) hi hL one_pos hΦ (by ring)
  exact ⟨h1.1, h1.2.1, (samoindukcija L i I₂ Δt U hL ht hU).2.2⟩
example := (povzetek_tuljava 0.015 2 0.03 0 0.001 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)).2.2.2 (by norm_num)

/-- Povzetek: Thomsonova enačba, lastna frekvenca; večja L ali C pomeni nižjo frekvenco, odvisna je od korena produkta.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#povzetek-thomson
besedilo: »Thomsonova enačba: $t_0 = 2\pi\sqrt{LC}$, lastna frekvenca $\nu_0 = \dfrac{1}{2\pi\sqrt{LC}}$; večja $L$ ali $C$ pomeni nižjo frekvenco, odvisnost je korenska.« -/
theorem povzetek_thomson (L C L' C' : ℝ) (q I I' : ℝ → ℝ) (hL : 0 < L) (hC : 0 < C) (h : NihajniKrog L C q I I')
    (hq : q 0 ≠ 0) (hI : I 0 = 0) (h1 : L < L') (h2 : C < C') :
    IsLeast (Periode q) (2 * π * √(L * C)) ∧ nu0 L C = 1 / (2 * π * √(L * C)) ∧
      IsLeast (Periode q) (1 / nu0 L C) ∧ nu0 L' C < nu0 L C ∧ nu0 L C' < nu0 L C := by
  refine ⟨krog_perioda hL hC h hq hI, by unfold nu0; rfl,
    (lastna_frekvenca L C _ q I I' hL hC h hq hI).2 (by unfold nu0; rfl), ?_, nu0_mono hL hC h2⟩
  rw [(nu0_sim L' C).1, (nu0_sim L C).1]; exact nu0_mono hC hL h1
example := povzetek_thomson 1 1 2 2 _ _ _ (by norm_num) (by norm_num) krog_zgled (by simp) (by simp) (by norm_num)
  (by norm_num)

/-! ## Drugače: na sliki in bolj natančno -/

/-- Na sliki: vrh kvadrata napetosti pri U₀ = 325 V je 325² ≈ 105 600 (na stotice); grb je dvakrat več kot nihajev
(perioda kvadrata je polovica periode napetosti).
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kvadrat-napetosti
besedilo: »same grbe nad osjo, vrhovi pri $325^2 \approx 105\,600\,\mathrm{V^2}$. Grb je dvakrat več kot nihajev.« -/
theorem kvadrat_napetosti (w : ℝ) (hw : 0 < w) :
    (∀ t, 0 ≤ (325 * sin (w * t)) ^ 2 ∧ (325 * sin (w * t)) ^ 2 ≤ 325 ^ 2) ∧ (325 * sin (w * (π / 2 / w))) ^ 2 = 325 ^ 2 ∧
      |(325 : ℝ) ^ 2 - 105600| < 50 ∧ IsLeast (Periode fun t => 325 * sin (w * t)) (2 * π / w) ∧
      IsLeast (Periode fun t => (325 * sin (w * t)) ^ 2) (2 * π / w / 2) := by
  refine ⟨fun t => ⟨by positivity, ?_⟩, ?_, by rw [abs_lt]; norm_num, per_sin _ _ (by norm_num) hw, ?_⟩
  · have := sin_sq_le_one (w * t); rw [mul_pow]; nlinarith
  · rw [mul_div_cancel₀ _ hw.ne', sin_pi_div_two, mul_one]
  · have := per_sin2 (325 ^ 2) w (by norm_num) hw
    rw [show 2 * π / w / 2 = π / w by ring]
    simpa only [mul_pow] using this
example := kvadrat_napetosti 1 (by norm_num)

/-- Na sliki: odmik grbe od polovične višine je po polovici periode grbe (četrtini nihaja napetosti) ravno nasproten
(vrhovi zapolnijo doline), zato je povprečje sin² po nihaju natanko ½.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#vrhovi-v-doline
besedilo: »Odreži vrhove grb nad črto in jih obrni v doline pod njo: natanko jih zapolnijo. Zato je povprečje točno polovica.« -/
theorem vrhovi_v_doline (w : ℝ) (hw : 0 < w) :
    (∀ x, sin (x + π / 2) ^ 2 - 1 / 2 = -(sin x ^ 2 - 1 / 2)) ∧
      povp (fun t => 1 * sin (w * t) ^ 2) (2 * π / w) = 1 / 2 := by
  refine ⟨fun x => ?_, povp_sin2 1 w hw⟩
  rw [sin_add_pi_div_two]; linarith [sin_sq_add_cos_sq x]
example := vrhovi_v_doline 1 (by norm_num)

/-- Na sliki: koren povprečja kvadratov pri U₀ = 325 V: √(½·325²) = 325/√2 ≈ 230 V.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#rms
besedilo: »Efektivna napetost je koren te črte povprečja: $\sqrt{\tfrac{1}{2}\cdot 325^2} \approx 230$. Od tod ime, ki ga srečaš v angleških besedilih: *root mean square* (RMS), koren povprečja kvadratov.« -/
theorem rms (w : ℝ) (hw : 0 < w) : povp (fun t => (325 * sin (w * t)) ^ 2) (2 * π / w) = 1 / 2 * 325 ^ 2 ∧
    √(1 / 2 * 325 ^ 2) = 325 / √2 ∧ |√(1 / 2 * 325 ^ 2) - 230| < 0.5 := by
  have a : 229.8 < √(1 / 2 * 325 ^ 2) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √(1 / 2 * 325 ^ 2) < 229.9 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨?_, ?_, by rw [abs_lt]; constructor <;> linarith⟩
  · have := povp_sin2 (325 ^ 2) w hw
    simp only [mul_pow]; rw [this]; ring
  · rw [show (1 / 2 * 325 ^ 2 : ℝ) = 325 ^ 2 / 2 by ring, Real.sqrt_div (by norm_num), Real.sqrt_sq (by norm_num)]
example := rms 1 (by norm_num)

/-- Na sliki: vsota energij kondenzatorja in tuljave ostane ves čas enaka: kolikor se ena poveča, se druga zmanjša.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#dva-stolpca
besedilo: »Ko se eden polni, se drugi prazni; njuna skupna višina ostane enaka.« -/
theorem dva_stolpca (L C : ℝ) (q I I' : ℝ → ℝ) (h : NihajniKrog L C q I I') (t s : ℝ) :
    q t ^ 2 / (2 * C) + L * I t ^ 2 / 2 = q s ^ 2 / (2 * C) + L * I s ^ 2 / 2 ∧
      (q t ^ 2 / (2 * C) < q s ^ 2 / (2 * C) ↔ L * I s ^ 2 / 2 < L * I t ^ 2 / 2) := by
  have e := krog_energija h t s
  exact ⟨e, by constructor <;> intro _ <;> linarith⟩
example := dva_stolpca 1 1 _ _ _ krog_zgled 0 1

/-- Bolj natančno: moč na uporniku je (U₀²/R) sin² ωt.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#moc-sin2
besedilo: »Moč na uporniku je $P = \dfrac{U_0^2}{R}\sin^2(\omega t)$« -/
theorem moc_sin2 (R U₀ w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (h : Upornik R U₀ w U I) (t : ℝ) :
    U t * I t = U₀ ^ 2 / R * sin (w * t) ^ 2 := moc_U hR h t
example := moc_sin2 2 6 1 _ _ (by norm_num) upor_zgled 1

/-- Bolj natančno: identiteta za kvadrat sinusa.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#sin2-identiteta
besedilo: »$$\sin^2 x = \frac{1 - \cos 2x}{2}$$« -/
theorem sin2_identiteta (x : ℝ) : sin x ^ 2 = (1 - cos (2 * x)) / 2 := by
  rw [cos_two_mul]; linarith [sin_sq_add_cos_sq x]

/-- Bolj natančno: povprečje kosinusnega člena v celem nihaju je nič, povprečje (1 − cos 2ωt)/2 je ½, zato
P̄ = ½·U₀²/R.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#ostane-polovica
besedilo: »Člen s kosinusom je v celem nihaju v povprečju nič, ostane $\dfrac{1}{2}$. Zato $\bar P = \dfrac{1}{2}\cdot\dfrac{U_0^2}{R}$.« -/
theorem ostane_polovica (R U₀ w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hw : 0 < w) (h : Upornik R U₀ w U I) :
    povp (fun t => 1 * cos (2 * w * t)) (2 * π / w) = 0 ∧ povp (fun t => (1 - cos (2 * (w * t))) / 2) (2 * π / w) = 1 / 2 ∧
      povp (fun t => U t * I t) (2 * π / w) = 1 / 2 * (U₀ ^ 2 / R) := by
  refine ⟨?_, ?_, moc_povp hR hw h⟩
  · rw [povp, integral_const_mul, integral_comp_mul_left (fun x => cos x) (by positivity), integral_cos, mul_zero, sin_zero,
      show 2 * w * (2 * π / w) = 2 * π + 2 * π by field_simp; ring, sin_add_two_pi, sin_two_pi]
    simp
  · rw [← povp_sin2 1 w hw]; congr 1; funext t; rw [one_mul, sin2_identiteta]
example := ostane_polovica 2 6 1 _ _ (by norm_num) (by norm_num) upor_zgled

/-- Bolj natančno: brez upora je vsota energij q²/(2C) + LI²/2 stalna; ko je ves naboj na kondenzatorju (I = 0), je enaka
q₀²/(2C); q = q₀ cos ωt da največji tok ωq₀, ob njem je kondenzator prazen in energija LI₀²/2.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#energija-kroga
besedilo: »Brez upora je vsota stalna. Ko je ves naboj $q_0$ na kondenzatorju, je energija $\dfrac{q_0^2}{2C}$; četrt nihaja pozneje teče največji tok $I_0$ in energija je $\dfrac{L I_0^2}{2}$. Naboj niha sinusno, $q = q_0\cos(\omega t)$, zato je največji tok $I_0 = \omega q_0$.« -/
theorem energija_kroga (L C q₀ w : ℝ) (I I' : ℝ → ℝ) (hq : 0 < q₀) (hw : 0 < w)
    (h : NihajniKrog L C (fun t => q₀ * cos (w * t)) I I') :
    (∀ t, (q₀ * cos (w * t)) ^ 2 / (2 * C) + L * I t ^ 2 / 2 = q₀ ^ 2 / (2 * C)) ∧
      IsGreatest (Set.range fun t => |I t|) (w * q₀) ∧ q₀ * cos (w * (2 * π / w / 4)) = 0 ∧
      |I (2 * π / w / 4)| = w * q₀ ∧ L * I (2 * π / w / 4) ^ 2 / 2 = L * (w * q₀) ^ 2 / 2 := by
  have e : ∀ t, I t = -(w * q₀) * sin (w * t) := fun t => by
    have := (h.hq t).unique ((odvod_cos w t).const_mul q₀); linarith
  have hk : 0 < w * q₀ := by positivity
  have ea : ∀ t, |I t| = w * q₀ * |sin (w * t)| := fun t => by rw [e, abs_mul, abs_neg, abs_of_pos hk]
  have e4 : w * (2 * π / w / 4) = π / 2 := by field_simp; ring
  have e5 : |I (2 * π / w / 4)| = w * q₀ := by rw [ea, e4, sin_pi_div_two, abs_one, mul_one]
  refine ⟨fun t => ?_, ⟨⟨_, e5⟩, ?_⟩, by rw [e4, cos_pi_div_two, mul_zero], e5, by rw [← sq_abs (I _), e5]⟩
  · have := krog_energija h t 0
    rw [this, e 0, mul_zero, cos_zero, sin_zero]; ring
  · rintro _ ⟨t, rfl⟩
    change |I t| ≤ _
    rw [ea]; have := abs_sin_le_one (w * t); nlinarith
/-- pomozno -/
theorem krog_zgled1 : NihajniKrog 1 1 (fun t => 1 * cos (1 * t)) (fun t => -1 * sin (1 * t)) (fun t => -1 * cos (1 * t)) := by
  simpa only [one_mul] using krog_zgled
example := energija_kroga 1 1 1 1 _ _ (by norm_num) (by norm_num) krog_zgled1

/-- Bolj natančno: enakost začetne energije in energije pri največjem toku.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#enakost-energij
besedilo: »$$\frac{q_0^2}{2C} = \frac{L \omega^2 q_0^2}{2}$$« -/
theorem enakost_energij (L C q₀ w : ℝ) (I I' : ℝ → ℝ) (hq : 0 < q₀) (hw : 0 < w)
    (h : NihajniKrog L C (fun t => q₀ * cos (w * t)) I I') : q₀ ^ 2 / (2 * C) = L * w ^ 2 * q₀ ^ 2 / 2 := by
  obtain ⟨h1, -, h3, -, h5⟩ := energija_kroga L C q₀ w I I' hq hw h
  have := h1 (2 * π / w / 4)
  rw [h3, h5] at this
  rw [← this]; ring
example := enakost_energij 1 1 1 1 _ _ (by norm_num) (by norm_num) krog_zgled1

/-- Bolj natančno: iz enakosti energij sledi ω² = 1/(LC) in 2π/ω = 2π√(LC).
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#omega-iz-energij
besedilo: »in od tod $\omega^2 = \dfrac{1}{LC}$ ter $t_0 = \dfrac{2\pi}{\omega} = 2\pi\sqrt{LC}$.« -/
theorem omega_iz_energij (L C q₀ w : ℝ) (hL : 0 < L) (hC : 0 < C) (hq : 0 < q₀) (hw : 0 < w)
    (h : q₀ ^ 2 / (2 * C) = L * w ^ 2 * q₀ ^ 2 / 2) : w ^ 2 = 1 / (L * C) ∧ 2 * π / w = 2 * π * √(L * C) := by
  have h1 : w ^ 2 = 1 / (L * C) := by field_simp at h ⊢; linarith
  refine ⟨h1, ?_⟩
  have h2 : √(L * C) = 1 / w := by
    rw [show L * C = (1 / w) ^ 2 by rw [div_pow, h1]; field_simp, Real.sqrt_sq (by positivity)]
  rw [h2]; ring
example := omega_iz_energij 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: pri tuljavi (U = L dI/dt, I = I₀ sin ωt) je napetost četrt nihaja pred tokom, pri kondenzatorju
(I = C dU/dt, U = U₀ sin ωt) je tok četrt nihaja pred napetostjo.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#zamik
besedilo: »Pri tuljavi in kondenzatorju v krogu izmeničnega toka tok in napetost nista več v koraku; zamik za četrt nihaja spoznaš pozneje.« -/
theorem zamik (L C I₀ U₀ w : ℝ) (hw : 0 < w) (U Ic : ℝ → ℝ) (h1 : ∀ t, HasDerivAt (fun t => L * (I₀ * sin (w * t))) (U t) t)
    (h2 : ∀ t, HasDerivAt (fun t => C * (U₀ * sin (w * t))) (Ic t) t) (t : ℝ) :
    U t = L * w * I₀ * sin (w * (t + 2 * π / w / 4)) ∧ Ic t = C * w * U₀ * sin (w * (t + 2 * π / w / 4)) := by
  have e : w * (t + 2 * π / w / 4) = w * t + π / 2 := by field_simp; ring
  rw [e, sin_add_pi_div_two]
  constructor
  · have := (h1 t).unique (((odvod_sin w t).const_mul I₀).const_mul L); linarith
  · have := (h2 t).unique (((odvod_sin w t).const_mul U₀).const_mul C); linarith
example := zamik 1 1 1 1 1 (by norm_num) _ _ (fun t => ((odvod_sin 1 t).const_mul 1).const_mul 1)
  (fun t => ((odvod_sin 1 t).const_mul 1).const_mul 1) 0

/-! ## Preveri se -/

/-- Kviz 1: iz Uₑ = 230 V je vrh √2-krat višji, zato ni 230 V.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz1-vrh
besedilo: »$230\,\mathrm{V}$ je efektivna vrednost, ne vrh. Vrh je $\sqrt{2}$-krat višji.« -/
theorem kviz1_vrh (U₀ : ℝ) (h : 230 = U₀ / √2) : U₀ = √2 * 230 ∧ U₀ ≠ 230 := by
  obtain ⟨e, -, -⟩ := vticnica_U0 U₀ h
  have := k2.1
  exact ⟨e, by rw [e]; intro h; linarith⟩
example := kviz1_vrh (230 * √2) (by have := k2.1; field_simp)
/-- Kviz 1: 50 nihajev na sekundo da nihajni čas 1/50 s = 20 ms, ne 50 ms.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz1-cas
besedilo: »Nihajni čas je $\dfrac{1}{50}\,\mathrm{s} = 20\,\mathrm{ms}$.« -/
theorem kviz1_cas (t₀ : ℝ) (h : 50 * t₀ = 1) : t₀ = 1 / 50 ∧ t₀ = 20 * ms ∧ t₀ ≠ 50 * ms := by
  have e : t₀ = 1 / 50 := by linarith
  rw [e]; norm_num [ms]
example := kviz1_cas 0.02 (by norm_num)
/-- Kviz 1: 460 V dobiš iz Uₑ = U₀/2; iz pravilne zveze Uₑ = U₀/√2 ne.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz1-460
besedilo: »Tako dobiš, če misliš, da je efektivna vrednost polovica temenske. Deliti je treba s $\sqrt{2}$, ne z $2$.« -/
theorem kviz1_460 (U₀ : ℝ) : (230 = U₀ / 2 ↔ U₀ = 460) ∧ (230 = U₀ / √2 → U₀ ≠ 460) := by
  refine ⟨by constructor <;> intro h <;> linarith, fun h h1 => ?_⟩
  have := abs_lt.1 (vticnica_U0 U₀ h).2.1; linarith [this.2]
example := (kviz1_460 (230 * √2)).2 (by have := k2.1; field_simp)
/-- Kviz 1: √2·230 V ≈ 325 V in t₀ = 1/50 s = 20 ms.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz1-izid
besedilo: »$U_0 = \sqrt{2}\cdot 230\,\mathrm{V} \approx 325\,\mathrm{V}$ in $t_0 = \dfrac{1}{\nu} = 20\,\mathrm{ms}$.« -/
theorem kviz1_izid (U₀ t₀ : ℝ) (h : 230 = U₀ / √2) (h1 : 50 * t₀ = 1) :
    U₀ = √2 * 230 ∧ |U₀ - 325| < 0.5 ∧ t₀ = 1 / 50 ∧ t₀ = 20 * ms :=
  ⟨(vticnica_U0 U₀ h).1, (vticnica_U0 U₀ h).2.1, (kviz1_cas t₀ h1).1, (kviz1_cas t₀ h1).2.1⟩
example := kviz1_izid (230 * √2) 0.02 (by have := k2.1; field_simp) (by norm_num)

/-- Kviz 2: U/P = 230/2000 ≈ 0,1 je napačno delo; iz P̄ = UₑIₑ sledi Iₑ = P̄/Uₑ.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz2-obrnjeno
besedilo: »To je $\dfrac{U}{P}$, deljenje v napačni smeri. Iz $\bar P = U_{\mathrm{ef}} I_{\mathrm{ef}}$ sledi $I_{\mathrm{ef}} = \dfrac{\bar P}{U_{\mathrm{ef}}}$.« -/
theorem kviz2_obrnjeno (P Ue Ie : ℝ) (hU : Ue ≠ 0) (h : P = Ue * Ie) :
    Ie = P / Ue ∧ |230 / 2000 - (0.1 : ℝ)| < 0.05 ∧ (230 / 2000 : ℝ) ≠ 2000 / 230 :=
  ⟨by rw [h]; field_simp, by rw [abs_lt]; norm_num, by norm_num⟩
example := kviz2_obrnjeno 2000 230 (2000 / 230) (by norm_num) (by norm_num)
/-- Kviz 2: 12 A je (na amper) temenski tok √2·2000/230, efektivni 2000/230 je manjši.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz2-temenski
besedilo: »To je temenski tok, ne efektivni.« -/
theorem kviz2_temenski (Ie : ℝ) (h : 2000 = 230 * Ie) : |√2 * Ie - 12| < 0.5 ∧ Ie < 11.5 := by
  obtain ⟨a, b⟩ := k2
  have e : Ie = 2000 / 230 := by linarith
  subst e; exact ⟨by rw [abs_lt]; constructor <;> linarith, by norm_num⟩
example := kviz2_temenski (2000 / 230) (by norm_num)
/-- Kviz 2: 460 000 je produkt moči in napetosti, tok pa je količnik.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz2-produkt
besedilo: »Moč in napetost si pomnožil, a tok dobiš z deljenjem moči z napetostjo.« -/
theorem kviz2_produkt (Ie : ℝ) (h : 2000 = 230 * Ie) : (2000 * 230 : ℝ) = 460000 ∧ Ie = 2000 / 230 ∧ Ie ≠ 2000 * 230 := by
  have e : Ie = 2000 / 230 := by linarith
  rw [e]; norm_num
example := kviz2_produkt (2000 / 230) (by norm_num)
/-- Kviz 2: Iₑ = 2000/230 ≈ 8,7 A, približno 9 A.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz2-izid
besedilo: »$I_{\mathrm{ef}} = \dfrac{2000\,\mathrm{W}}{230\,\mathrm{V}} \approx 8{,}7\,\mathrm{A}$, torej približno $9\,\mathrm{A}$.« -/
theorem kviz2_izid (Ie : ℝ) (h : 2000 = 230 * Ie) : Ie = 2000 / 230 ∧ |Ie - 8.7| < 0.05 ∧ |Ie - 9| < 0.5 := by
  have e : Ie = 2000 / 230 := by linarith
  rw [e]; refine ⟨rfl, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num
example := kviz2_izid (2000 / 230) (by norm_num)

/-- Kviz 3: ob izpraznitvi je tok največji, vsa energija je v tuljavi (LI²/2).
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz3-energija
besedilo: »Energija se ne izgubi: v trenutku izpraznitve je vsa v magnetnem polju tuljave.« -/
theorem kviz3_energija (L C : ℝ) (q I I' : ℝ → ℝ) (hL : 0 < L) (hC : 0 < C) (h : NihajniKrog L C q I I') (t : ℝ)
    (hq : q t = 0) : (∀ s, |I s| ≤ |I t|) ∧ ∀ s, L * I t ^ 2 / 2 = q s ^ 2 / (2 * C) + L * I s ^ 2 / 2 :=
  have a := napaka_prazen L C q I I' hL hC h t hq
  ⟨a.1, fun s => (a.2 s).symm⟩
example := kviz3_energija 1 1 _ _ _ (by norm_num) (by norm_num) krog_zgled (π / 2) (by simp)

/-- Kviz 4: večji C pomeni daljši nihajni čas in nižjo frekvenco; višjo frekvenco da natanko manjši C.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz4-smer
besedilo: »Večji $C$ pomeni počasnejše praznjenje in nižjo frekvenco. Za višjo frekvenco mora biti $C$ manjši.« -/
theorem kviz4_smer (L C C' : ℝ) (hL : 0 < L) (hC : 0 < C) (hC' : 0 < C') :
    (C < C' → T0 L C < T0 L C' ∧ nu0 L C' < nu0 L C) ∧ (nu0 L C < nu0 L C' ↔ C' < C) := by
  refine ⟨fun h => ⟨?_, nu0_mono hL hC h⟩, fun h => ?_, nu0_mono hL hC'⟩
  · have hp := pi_pos
    have : √(L * C) < √(L * C') := Real.sqrt_lt_sqrt (by positivity) (by gcongr)
    unfold T0; gcongr
  · by_contra hh
    rcases (not_lt.1 hh).lt_or_eq with h1 | h1
    · linarith [nu0_mono hL hC h1]
    · rw [h1] at h; exact lt_irrefl _ h
example := (kviz4_smer 1 1 2 (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num)
/-- Kviz 4: polovični C poveča frekvenco za faktor √2 ≈ 1,41, kar ni 2.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz4-polovica
besedilo: »Pozabljen koren: polovični $C$ poveča frekvenco le za faktor $\sqrt{2} \approx 1{,}41$.« -/
theorem kviz4_polovica (L C : ℝ) (hL : 0 < L) (hC : 0 < C) :
    nu0 L (C / 2) = √2 * nu0 L C ∧ |√2 - 1.41| < 0.005 ∧ nu0 L (C / 2) ≠ 2 * nu0 L C := by
  have hp := pi_pos
  obtain ⟨a, b⟩ := k2
  have h0 : 0 < nu0 L C := by unfold nu0; positivity
  have e : nu0 L (C / 2) = √2 * nu0 L C := by
    unfold nu0; rw [show L * (C / 2) = L * C / 2 by ring, Real.sqrt_div (by positivity)]; field_simp
  refine ⟨e, by rw [abs_lt]; constructor <;> linarith, fun h => ?_⟩
  rw [e] at h; nlinarith
example := kviz4_polovica 1 1 (by norm_num) (by norm_num)
/-- Kviz 4: štirikratni C frekvenco zniža (faktor je pravi, smer napačna); ν₀·√C je pri isti tuljavi stalno.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz4-napacna-smer
besedilo: »Pravi faktor, napačna smer. Frekvenca je obratno sorazmerna s $\sqrt{C}$.« -/
theorem kviz4_napacna_smer (L C : ℝ) (hL : 0 < L) (hC : 0 < C) :
    nu0 L (4 * C) < nu0 L C ∧ nu0 L (C / 4) = 2 * nu0 L C ∧ nu0 L C * √C = 1 / (2 * π * √L) := by
  have hp := pi_pos
  have h0 : 0 < nu0 L C := by unfold nu0; positivity
  have h1 := (T0_stiri L (C / 4)).2
  rw [show 4 * (C / 4) = C by ring] at h1
  refine ⟨by rw [(T0_stiri L C).2]; linarith, by linarith, ?_⟩
  unfold nu0; rw [Real.sqrt_mul hL.le]; field_simp
example := kviz4_napacna_smer 1 1 (by norm_num) (by norm_num)
/-- Kviz 4: frekvenca se podvoji natanko tedaj, ko se √C razpolovi, to je natanko ko je C četrtina.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz4-izid
besedilo: »Da se $\nu_0$ podvoji, se mora $\sqrt{C}$ razpoloviti, torej $C$ zmanjšati na četrtino.« -/
theorem kviz4_izid (L C C' : ℝ) (hL : 0 < L) (hC : 0 < C) (hC' : 0 < C') :
    (nu0 L C' = 2 * nu0 L C ↔ √C' = √C / 2) ∧ (√C' = √C / 2 ↔ C' = C / 4) := by
  have hp := pi_pos
  have a : 0 < √C := by positivity
  have b : 0 < √C' := by positivity
  have c : 0 < √L := by positivity
  refine ⟨?_, ?_⟩
  · unfold nu0; rw [Real.sqrt_mul hL.le, Real.sqrt_mul hL.le]
    constructor <;> intro h <;> field_simp at h ⊢ <;> linarith
  · rw [← pow_left_inj₀ b.le (by positivity) two_ne_zero, div_pow, Real.sq_sqrt hC.le, Real.sq_sqrt hC'.le]; norm_num
example := kviz4_izid 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 5: napetost 12 sin ωt je v vsakem trenutku največ 12 V, povprečno moč pa ima manjša stalna napetost 12/√2.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz5-vrh
besedilo: »Pri izmenični napetosti je $12\,\mathrm{V}$ le v vrhu, večino časa je napetost manjša. Primerjati moraš efektivni vrednosti.« -/
theorem kviz5_vrh (w : ℝ) (hw : 0 < w) :
    IsGreatest (Set.range fun t => 12 * sin (w * t)) 12 ∧ (∀ t, sin (w * t) ≠ 1 → 12 * sin (w * t) < 12) ∧
      12 / √2 < 12 := by
  refine ⟨vrh_sin _ _ (by norm_num) hw, fun t h => ?_, (sedemdeset_odstotkov 12 (by norm_num)).1⟩
  have := lt_of_le_of_ne (sin_le_one (w * t)) h; linarith
example := (kviz5_vrh 1 (by norm_num)).2.1 0 (by simp)
/-- Kviz 5: povprečna napetost je nič, moč U²/R pa ni nikoli negativna, pri U ≠ 0 in v povprečju je pozitivna.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz5-povprecje
besedilo: »Povprečna napetost je res nič, a moč je sorazmerna z $U^2$ in ni nikoli negativna.« -/
theorem kviz5_povprecje (R U₀ w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hU : 0 < U₀) (hw : 0 < w) (h : Upornik R U₀ w U I) :
    povp U (2 * π / w) = 0 ∧ (∀ t, U t * I t = 1 / R * U t ^ 2) ∧ (∀ t, 0 ≤ U t * I t ∧ (U t ≠ 0 → 0 < U t * I t)) ∧
      0 < povp (fun t => U t * I t) (2 * π / w) := by
  obtain ⟨a, b, c, -, d⟩ := zakaj_greje R U₀ w U I hR hU hw h
  exact ⟨c, fun t => by rw [a]; ring, fun t => by rw [a]; exact ⟨div_nonneg (b t).1 hR.le, fun ht => div_pos ((b t).2 ht) hR⟩, d⟩
example := ((kviz5_povprecje 2 6 1 _ _ (by norm_num) (by norm_num) (by norm_num) upor_zgled).2.2.1 (π / 2)).2
  (by rw [one_mul, sin_pi_div_two]; norm_num)
/-- Kviz 5: vrh 12 V da Uₑ = 12/√2 ≈ 8,5 V; povprečna moč je polovica moči 12²/R pri enosmernih 12 V.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz5-izid
besedilo: »Izmenična napetost s temensko vrednostjo $12\,\mathrm{V}$ ima $U_{\mathrm{ef}} \approx 8{,}5\,\mathrm{V}$. Moč je sorazmerna s kvadratom napetosti, zato je pri izmenični napetosti povprečna moč polovica moči pri enosmernih $12\,\mathrm{V}$.« -/
theorem kviz5_izid (R w : ℝ) (U I : ℝ → ℝ) (hR : 0 < R) (hw : 0 < w) (h : Upornik R 12 w U I) :
    |12 / √2 - 8.5| < 0.05 ∧ (12 / √2) ^ 2 / R = povp (fun t => U t * I t) (2 * π / w) ∧
      povp (fun t => U t * I t) (2 * π / w) = 12 ^ 2 / R / 2 := by
  obtain ⟨a, b⟩ := k2
  refine ⟨by rw [deli_k2, abs_lt]; constructor <;> linarith,
    (efektivna_napetost R 12 w _ U I hR (by norm_num) hw h (by positivity)).2 rfl, by rw [moc_povp hR hw h]; ring⟩
example := kviz5_izid 2 1 (fun t => 12 * sin (1 * t)) (fun t => 6 * sin (1 * t)) (by norm_num) (by norm_num)
  ⟨fun _ => rfl, fun t => by ring⟩

/-- Kviz 6: brez 2π dobiš 1/√(LC) = 100 kHz, kar ni lastna frekvenca.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz6-brez-2pi
besedilo: »Pozabil si na $2\pi$: $\nu_0 = \dfrac{1}{2\pi\sqrt{LC}}$.« -/
theorem kviz6_brez_2pi : 1 / √((2.0 * mH) * (50 / 10 ^ 9)) = 100 * 1000 ∧
    nu0 (2.0 * mH) (50 / 10 ^ 9) = 1 / (2 * π * √((2.0 * mH) * (50 / 10 ^ 9))) ∧
    nu0 (2.0 * mH) (50 / 10 ^ 9) ≠ 100 * 1000 := by
  obtain ⟨a, b⟩ := pim
  refine ⟨by rw [koren_lc]; norm_num, by unfold nu0; rfl, ?_⟩
  unfold nu0; rw [koren_lc]; intro h
  rw [div_eq_iff (by positivity)] at h; linarith
/-- Kviz 6: 0,0628 je nihajni čas v milisekundah, frekvenca je njegova obratna vrednost.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz6-cas
besedilo: »To je nihajni čas $t_0$ v milisekundah. Frekvenca je njegova obratna vrednost.« -/
theorem kviz6_cas : |T0 (2.0 * mH) (50 / 10 ^ 9) / ms - 0.0628| < 0.00005 ∧
    nu0 (2.0 * mH) (50 / 10 ^ 9) = 1 / T0 (2.0 * mH) (50 / 10 ^ 9) := by
  obtain ⟨a, b⟩ := pim
  refine ⟨?_, T0_nu0 _ _⟩
  unfold T0; rw [koren_lc]; norm_num [ms]; rw [abs_lt]; constructor <;> linarith
/-- Kviz 6: LC = 1,0·10⁻¹⁰ s², ν₀ = 1/(2π·10⁻⁵) ≈ 1,59·10⁴ Hz = 15,9 kHz.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz6-izid
besedilo: »$LC = 2{,}0\cdot10^{-3}\,\mathrm{H} \cdot 5{,}0\cdot10^{-8}\,\mathrm{F} = 1{,}0\cdot10^{-10}\,\mathrm{s^2}$, $\nu_0 = \dfrac{1}{2\pi \cdot 1{,}0\cdot10^{-5}\,\mathrm{s}} \approx 1{,}59\cdot10^{4}\,\mathrm{Hz} = 15{,}9\,\mathrm{kHz}$.« -/
theorem kviz6_izid : (2.0 * 10 ^ (-3 : ℤ) * (5.0 * 10 ^ (-8 : ℤ)) : ℝ) = 1.0 * 10 ^ (-10 : ℤ) ∧
    nu0 (2.0 * mH) (50 / 10 ^ 9) = 1 / (2 * π * (1 / 10 ^ 5)) ∧
    |nu0 (2.0 * mH) (50 / 10 ^ 9) - 1.59 * 10 ^ 4| < 0.005 * 10 ^ 4 ∧ (1.59 * 10 ^ 4 : ℝ) = 15.9 * 1000 := by
  obtain ⟨a, b⟩ := pim
  have e : nu0 (2.0 * mH) (50 / 10 ^ 9) = 1 / (2 * π * (1 / 10 ^ 5)) := by unfold nu0; rw [koren_lc]
  refine ⟨by norm_num, e, ?_, by norm_num⟩
  have hD : 0 < 2 * π * (1 / 10 ^ 5) := by positivity
  rw [e, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hD, div_lt_iff₀ hD]
  constructor <;> linarith

/-- Kviz 7: 5 A je efektivni tok, temenski je √2-krat večji.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz7-efektivni
besedilo: »To je efektivni tok. Temenski tok je $\sqrt{2}$-krat večji.« -/
theorem kviz7_efektivni (Ie I₀ : ℝ) (h : 1150 = 230 * Ie) (h1 : Ie = I₀ / √2) : Ie = 5 ∧ I₀ = √2 * Ie := by
  have := k2.1
  exact ⟨by linarith, by rw [h1]; field_simp⟩
example := kviz7_efektivni 5 (5 * √2) (by norm_num) (by have := k2.1; field_simp)
/-- Kviz 7: 3,54 dobiš iz 5/√2; pravi temenski tok √2·Iₑ je večji od efektivnega.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz7-deljenje
besedilo: »Efektivni tok si delil s $\sqrt{2}$. Temenski tok je večji od efektivnega: $I_0 = \sqrt{2}\, I_{\mathrm{ef}}$.« -/
theorem kviz7_deljenje (Ie I₀ : ℝ) (h : 1150 = 230 * Ie) (h1 : Ie = I₀ / √2) :
    |Ie / √2 - 3.54| < 0.005 ∧ I₀ = √2 * Ie ∧ Ie < I₀ ∧ I₀ ≠ Ie / √2 := by
  obtain ⟨a, b⟩ := k2
  obtain ⟨e, e1⟩ := kviz7_efektivni Ie I₀ h h1
  rw [e1, e, deli_k2]
  exact ⟨by rw [abs_lt]; constructor <;> linarith, rfl, by linarith, fun h => by linarith⟩
example := kviz7_deljenje 5 (5 * √2) (by norm_num) (by have := k2.1; field_simp)
/-- Kviz 7: 1150/230 = 5,0 A, √2·5,0 ≈ 7,07 A.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz7-izid
besedilo: »$I_{\mathrm{ef}} = \dfrac{\bar P}{U_{\mathrm{ef}}} = \dfrac{1150\,\mathrm{W}}{230\,\mathrm{V}} = 5{,}0\,\mathrm{A}$, $I_0 = \sqrt{2} \cdot 5{,}0\,\mathrm{A} \approx 7{,}07\,\mathrm{A}$.« -/
theorem kviz7_izid (Ie I₀ : ℝ) (h : 1150 = 230 * Ie) (h1 : Ie = I₀ / √2) :
    Ie = 1150 / 230 ∧ Ie = 5.0 ∧ I₀ = √2 * 5.0 ∧ |I₀ - 7.07| < 0.005 := by
  obtain ⟨a, b⟩ := k2
  obtain ⟨e, e1⟩ := kviz7_efektivni Ie I₀ h h1
  rw [e1, e]
  refine ⟨by norm_num, by norm_num, by norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := kviz7_izid 5 (5 * √2) (by norm_num) (by have := k2.1; field_simp)

/-- Kviz 8: s frekvenco 50 namesto ω dobiš 5 V; prava krožna frekvenca je 2π·50.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz8-frekvenca
besedilo: »Za $\omega$ si vzel frekvenco. Krožna frekvenca je $\omega = 2\pi\nu$.« -/
theorem kviz8_frekvenca : 100 * (20 * cm2) * 0.50 * 50 = 5 ∧ (100 * (20 * cm2) * 0.50 * (2 * π * 50) ≠ 5) := by
  have := pim.1
  refine ⟨by norm_num [cm2], fun h => ?_⟩
  norm_num [cm2] at h; linarith
/-- Kviz 8: s 3000 namesto 3000/60 = 50 obratov na sekundo dobiš 1885 V.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz8-minuta
besedilo: »$3000$ obratov je na minuto, ne na sekundo: $\nu = 50\,\mathrm{Hz}$.« -/
theorem kviz8_minuta : (3000 / 60 : ℝ) = 50 ∧ |100 * (20 * cm2) * 0.50 * (2 * π * 3000) - 1885| < 0.5 := by
  obtain ⟨a, b⟩ := pim
  refine ⟨by norm_num, ?_⟩
  norm_num [cm2]; rw [abs_lt]; constructor <;> linarith
/-- Kviz 8: ν = 50 Hz, ω ≈ 314 s⁻¹, S = 0,0020 m², temenska napetost ≈ 31,4 V (z 314 in natančno).
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz8-izid
besedilo: »$\nu = \dfrac{3000}{60\,\mathrm{s}} = 50\,\mathrm{Hz}$, $\omega \approx 314\,\mathrm{s^{-1}}$, $S = 0{,}0020\,\mathrm{m^2}$. Nato $U_0 = NSB\omega = 100 \cdot 0{,}0020 \cdot 0{,}50 \cdot 314\,\mathrm{V} \approx 31{,}4\,\mathrm{V}$.« -/
theorem kviz8_izid (U : ℝ → ℝ) (h : Generator 100 (20 * cm2) 0.50 (2 * π * (3000 / 60)) U) :
    (3000 / 60 : ℝ) = 50 ∧ |2 * π * (3000 / 60) - 314| < 0.5 ∧ 20 * cm2 = 0.0020 ∧
      IsGreatest (Set.range U) (100 * (20 * cm2) * 0.50 * (2 * π * (3000 / 60))) ∧
      |100 * (20 * cm2) * 0.50 * (2 * π * (3000 / 60)) - 31.4| < 0.05 ∧
      |100 * 0.0020 * 0.50 * 314 - (31.4 : ℝ)| < 0.05 := by
  obtain ⟨a, b⟩ := pim
  refine ⟨by norm_num, ?_, by norm_num [cm2], ?_, ?_, by rw [abs_lt]; norm_num⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [show U = _ from funext (gen_U h)]
    exact vrh_sin _ _ (by unfold cm2; positivity) (by positivity)
  · norm_num [cm2]; rw [abs_lt]; constructor <;> linarith
example := kviz8_izid _ (gen_obstaja _ _ _ _)

/-- Kviz 9: pri Φ = LI se ob podvojitvi toka podvoji pretok, razmerje ostane L.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz9-razmerje
besedilo: »Induktivnost je lastnost tuljave. Pretok se podvoji skupaj s tokom, razmerje $\dfrac{\Phi}{I}$ ostane enako.« -/
theorem kviz9_razmerje (L I : ℝ) (hI : I ≠ 0) :
    L * (2 * I) = 2 * (L * I) ∧ L * (2 * I) / (2 * I) = L * I / I ∧ L * I / I = L := by
  refine ⟨by ring, ?_, ?_⟩ <;> field_simp
example := kviz9_razmerje 1 1 (by norm_num)
/-- Kviz 9: energija k-krat večjega toka je k²-krat večja, pri podvojenem ne dvakrat.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz9-kvadrat
besedilo: »Energija je sorazmerna s kvadratom toka: $W_{\mathrm{m}} = \dfrac{LI^2}{2}$.« -/
theorem kviz9_kvadrat (L I : ℝ) (hL : 0 < L) (hI : 0 < I) :
    (∀ k, L * (k * I) ^ 2 / 2 = k ^ 2 * (L * I ^ 2 / 2)) ∧ L * (2 * I) ^ 2 / 2 ≠ 2 * (L * I ^ 2 / 2) := by
  have : 0 < L * I ^ 2 := by positivity
  exact ⟨fun k => by ring, fun h => by nlinarith⟩
example := kviz9_kvadrat 1 1 (by norm_num) (by norm_num)
/-- Kviz 9: večji tok ne zmanjša L: pretok zraste v istem razmerju.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz9-vecji-tok
besedilo: »$L = \dfrac{\Phi}{I}$ ne pomeni, da večji tok zmanjša $L$: z večjim tokom zraste tudi pretok.« -/
theorem kviz9_vecji_tok (L I₁ I₂ : ℝ) (hL : 0 < L) (h1 : 0 < I₁) (h2 : I₁ < I₂) :
    L * I₁ < L * I₂ ∧ L * I₂ / I₂ = L * I₁ / I₁ := by
  have : 0 < I₂ := h1.trans h2
  exact ⟨by gcongr, by field_simp⟩
example := kviz9_vecji_tok 1 1 2 (by norm_num) (by norm_num) (by norm_num)
/-- Kviz 9: Φ/I je stalno, energija pri dvakratnem toku je 2² = 4-krat večja.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz9-izid
besedilo: »Pretok je sorazmeren s tokom, zato je $L = \dfrac{\Phi}{I}$ stalna. Energija $W_{\mathrm{m}} = \dfrac{LI^2}{2}$ pri dvakrat večjem toku zraste $2^2 = 4$-krat.« -/
theorem kviz9_izid (L : ℝ) (Φ : ℝ → ℝ) (h : ∀ I, Φ I = L * I) :
    (∀ I, I ≠ 0 → Φ I / I = L) ∧ (∀ I, L * (2 * I) ^ 2 / 2 = 2 ^ 2 * (L * I ^ 2 / 2)) ∧ (2 ^ 2 : ℝ) = 4 :=
  ⟨fun I hI => (induktivnost L Φ h I hI).symm, fun I => by ring, by norm_num⟩
example := (kviz9_izid 1 (fun I => 1 * I) (fun _ => rfl)).1 2 (by norm_num)

/-- Kviz 10: 0,3 dobiš, če toka ne kvadriraš; prava vrednost LI²/2 je drugačna.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz10-kvadrat
besedilo: »Tok moraš kvadrirati: $W_{\mathrm{m}} = \dfrac{LI^2}{2}$.« -/
theorem kviz10_kvadrat : (0.20 * 3.0 / 2 : ℝ) = 0.3 ∧ (0.20 * 3.0 ^ 2 / 2 : ℝ) ≠ 0.3 := by constructor <;> norm_num
/-- Kviz 10: 1,8 je LI² brez deljenja z 2, prava vrednost je polovica.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz10-polovica
besedilo: »Pozabil si deliti z $2$.« -/
theorem kviz10_polovica : (0.20 * 3.0 ^ 2 : ℝ) = 1.8 ∧ (0.20 * 3.0 ^ 2 / 2 : ℝ) = 1.8 / 2 ∧ (0.20 * 3.0 ^ 2 / 2 : ℝ) ≠ 1.8 := by
  norm_num
/-- Kviz 10: energija (delo pri vklopu do 3,0 A) je 0,20·3,0²/2 = 0,90 J.
trditev: FIZ-SS-3/izmenicni-tok-in-nihajni-krog#kviz10-izid
besedilo: »$W_{\mathrm{m}} = \dfrac{LI^2}{2} = \dfrac{0{,}20\,\mathrm{H} \cdot (3{,}0\,\mathrm{A})^2}{2} = 0{,}90\,\mathrm{J}$.« -/
theorem kviz10_izid : (∫ t in (0 : ℝ)..1, 0.20 * 3.0 * (3.0 * t)) = 0.20 * 3.0 ^ 2 / 2 ∧
    (0.20 * 3.0 ^ 2 / 2 : ℝ) = 0.90 :=
  ⟨(obrazci_6 0.20 3.0 (0.20 * 3.0) 1 (0.20 * 3.0) (by norm_num) (by norm_num) (by norm_num) rfl (by norm_num)).2.1,
    by norm_num⟩

end Evklid.Lekcije.FIZ_SS_3.IzmenicniTokInNihajniKrog
