/-
vir: content/lessons/MAT-SS-4/uporaba-odvoda.md
sha256: 88aca6b7c327ae5a85b1ca961280f2f8044d7348ce5ff46a92c6a4b23b594ddb
Model: odvod v točki je HasDerivAt oziroma deriv; tangenta v a je premica y = kx + n skozi (a, f(a)) s k = f'(a)
(Tangenta f a k n), normala je množica točk premice skozi (a, f(a)), pravokotne na smer (1, f'(a)) (NormalaTocke);
kot med premicama je manjši od kotov med smernima vektorjema (1, k₁) in (1, k₂) (kotPremic, v radianih; 90° = π/2),
kot med krivuljama je kot med tangentama (kotKrivulj). »Zamenja predznak« je strogo (< 0 na eni, > 0 na drugi strani),
»predznaka ne zamenja« pomeni isti strogi predznak na obeh straneh. Plašč valja je razvit v pravokotnik 2πr × h. Enote
(€, cm, dm, L) so izpuščene; »≐«/»≈« je odstopanje pod pol enote zadnjega navedenega mesta.
Ni v Leanu: zgodba o peku in slika grafa (risba, številska premica); simulacija; analogije (pohodnik, temperatura);
risanje grafa v Nalogi 2 c); definiciji presečnega kota in stacionarne točke; postopek reševanja ekstremalnih problemov
(navodila); besedila nalog, vprašanja in ponujeni odgovori; točkovanje. Povzetek »Ekstrem je tam le, če f' zamenja
predznak«: dokazano je, da menjava predznaka da ekstrem in da ga pri istem strogem predznaku na obeh straneh ni; da bi vsak
ekstrem imel menjavo, za poljubno odvedljivo funkcijo ne velja (f' lahko ob točki niha) in ni dokazano.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.UporabaOdvoda

open Real Filter Topology Set

/-! ## Pravila (Razlaga: naraščanje, padanje, ekstremi) -/

/-- Razlaga »Naraščanje in padanje«: f' > 0 na (notranjosti) intervala ⇒ f tam narašča.
trditev: MAT-SS-4/uporaba-odvoda#narasca
besedilo: »$f'(x) > 0$ na intervalu: funkcija tam **narašča**,« -/
theorem narasca {f f' : ℝ → ℝ} {D : Set ℝ} (hd : ∀ x, HasDerivAt f (f' x) x) (hD : Convex ℝ D)
    (hp : ∀ x ∈ interior D, 0 < f' x) : StrictMonoOn f D :=
  strictMonoOn_of_deriv_pos hD (fun x _ => (hd x).continuousAt.continuousWithinAt)
    fun x hx => by rw [(hd x).deriv]; exact hp x hx

/-- Razlaga »Naraščanje in padanje«: f' < 0 na (notranjosti) intervala ⇒ f tam pada.
trditev: MAT-SS-4/uporaba-odvoda#pada
besedilo: »$f'(x) < 0$ na intervalu: funkcija tam **pada**.« -/
theorem pada {f f' : ℝ → ℝ} {D : Set ℝ} (hd : ∀ x, HasDerivAt f (f' x) x) (hD : Convex ℝ D)
    (hn : ∀ x ∈ interior D, f' x < 0) : StrictAntiOn f D :=
  strictAntiOn_of_deriv_neg hD (fun x _ => (hd x).continuousAt.continuousWithinAt)
    fun x hx => by rw [(hd x).deriv]; exact hn x hx

/-- Predpostavke trditev `narasca` in `pada` so izpolnljive (f = x oziroma f = −x na ℝ). -/
example : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x) ((fun _ => (1:ℝ)) x) x) ∧ Convex ℝ (univ : Set ℝ) ∧
    (∀ x ∈ interior (univ : Set ℝ), (0:ℝ) < (fun _ => (1:ℝ)) x) :=
  ⟨fun x => hasDerivAt_id' x, convex_univ, fun _ _ => one_pos⟩

/-- Predpostavke trditve `pada` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  pada (f := fun x : ℝ => -x) (f' := fun _ => (-1:ℝ)) (D := Set.univ) (fun x => (hasDerivAt_id' x).neg) convex_univ
    (fun _ _ => by norm_num)

/-- Predpostavke trditve `narasca` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x) ((fun _ => (1:ℝ)) x) x) ∧ Convex ℝ (univ : Set ℝ) ∧ (∀ x ∈ interior (univ : Set ℝ), (0:ℝ) < (fun _ => (1:ℝ)) x) :=
    ⟨fun x => hasDerivAt_id' x, convex_univ, fun _ _ => one_pos⟩
  narasca (hd := w.1) (hD := w.2.1) (hp := w.2.2)

example : (∀ x : ℝ, HasDerivAt (fun x : ℝ => -x) ((fun _ => (-1:ℝ)) x) x) ∧ Convex ℝ (univ : Set ℝ) ∧
    (∀ x ∈ interior (univ : Set ℝ), (fun _ => (-1:ℝ)) x < 0) :=
  ⟨fun x => (hasDerivAt_id' x).neg, convex_univ, fun _ _ => by norm_num⟩

/-- Razlaga »Ekstremi«: če odvod v b zamenja predznak iz + v −, ima f v b lokalni maksimum.
trditev: MAT-SS-4/uporaba-odvoda#lokalni-maksimum
besedilo: »Če odvod v njej spremeni predznak iz $+$ v $-$, ima funkcija tam **lokalni maksimum**« -/
theorem lokalni_maksimum {f f' : ℝ → ℝ} {a b c : ℝ} (hd : ∀ x, HasDerivAt f (f' x) x) (hab : a < b)
    (hbc : b < c) (h₀ : ∀ x ∈ Ioo a b, 0 ≤ f' x) (h₁ : ∀ x ∈ Ioo b c, f' x ≤ 0) : IsLocalMax f b :=
  isLocalMax_of_deriv_Ioo hab hbc (hd b).continuousAt
    (fun x _ => (hd x).differentiableAt.differentiableWithinAt)
    (fun x _ => (hd x).differentiableAt.differentiableWithinAt)
    (fun x hx => by rw [(hd x).deriv]; exact h₀ x hx) (fun x hx => by rw [(hd x).deriv]; exact h₁ x hx)

/-- Razlaga »Ekstremi«: če odvod v b zamenja predznak iz − v +, ima f v b lokalni minimum.
trditev: MAT-SS-4/uporaba-odvoda#lokalni-minimum
besedilo: »če iz $-$ v $+$, **lokalni minimum**.« -/
theorem lokalni_minimum {f f' : ℝ → ℝ} {a b c : ℝ} (hd : ∀ x, HasDerivAt f (f' x) x) (hab : a < b)
    (hbc : b < c) (h₀ : ∀ x ∈ Ioo a b, f' x ≤ 0) (h₁ : ∀ x ∈ Ioo b c, 0 ≤ f' x) : IsLocalMin f b :=
  isLocalMin_of_deriv_Ioo hab hbc (hd b).continuousAt
    (fun x _ => (hd x).differentiableAt.differentiableWithinAt)
    (fun x _ => (hd x).differentiableAt.differentiableWithinAt)
    (fun x hx => by rw [(hd x).deriv]; exact h₀ x hx) (fun x hx => by rw [(hd x).deriv]; exact h₁ x hx)

/-- Predpostavke trditev `lokalni_maksimum` in `lokalni_minimum` so izpolnljive (f = −x², f = x² v 0). -/
example : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) ((fun x => 2 * x) x) x) ∧ (-1:ℝ) < 0 ∧ (0:ℝ) < 1 ∧
    (∀ x ∈ Ioo (-1:ℝ) 0, (fun x => 2 * x) x ≤ 0) ∧ (∀ x ∈ Ioo (0:ℝ) 1, 0 ≤ (fun x => 2 * x) x) :=
  ⟨fun x => (hasDerivAt_pow 2 x).congr_deriv (by norm_num), by norm_num, by norm_num,
    fun x hx => by simp only; linarith [hx.2], fun x hx => by simp only; linarith [hx.1]⟩

/-- Predpostavke trditve `lokalni_minimum` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) ((fun x => 2 * x) x) x) ∧ (-1:ℝ) < 0 ∧ (0:ℝ) < 1 ∧ (∀ x ∈ Ioo (-1:ℝ) 0, (fun x => 2 * x) x ≤ 0) ∧ (∀ x ∈ Ioo (0:ℝ) 1, 0 ≤ (fun x => 2 * x) x) :=
    ⟨fun x => (hasDerivAt_pow 2 x).congr_deriv (by norm_num), by norm_num, by norm_num,
      fun x hx => by simp only; linarith [hx.2], fun x hx => by simp only; linarith [hx.1]⟩
  lokalni_minimum (hd := w.1) (hab := w.2.1) (hbc := w.2.2.1) (h₀ := w.2.2.2.1) (h₁ := w.2.2.2.2)

/-- Predpostavke trditve `lokalni_maksimum` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  lokalni_maksimum (f := fun x : ℝ => -x ^ 2) (f' := fun x => -(2 * x)) (a := -1) (b := 0) (c := 1)
    (fun x => ((hasDerivAt_pow 2 x).neg).congr_deriv (by norm_num)) (by norm_num) (by norm_num)
    (fun x hx => by linarith [hx.2]) (fun x hx => by linarith [hx.1])

example : (∀ x : ℝ, HasDerivAt (fun x : ℝ => -x ^ 2) ((fun x => -(2 * x)) x) x) ∧ (-1:ℝ) < 0 ∧ (0:ℝ) < 1 ∧
    (∀ x ∈ Ioo (-1:ℝ) 0, 0 ≤ (fun x => -(2 * x)) x) ∧ (∀ x ∈ Ioo (0:ℝ) 1, (fun x => -(2 * x)) x ≤ 0) :=
  ⟨fun x => ((hasDerivAt_pow 2 x).neg).congr_deriv (by norm_num), by norm_num, by norm_num,
    fun x hx => by simp only; linarith [hx.2], fun x hx => by simp only; linarith [hx.1]⟩

/-! ## Pojmi: menjava predznaka, tangenta, normala, kot med krivuljama -/

/-- g v x₀ zamenja predznak iz − v +. -/
def MinusPlus (g : ℝ → ℝ) (x₀ : ℝ) : Prop :=
  ∃ δ > 0, (∀ x ∈ Ioo (x₀ - δ) x₀, g x < 0) ∧ ∀ x ∈ Ioo x₀ (x₀ + δ), 0 < g x

/-- g v x₀ zamenja predznak iz + v −. -/
def PlusMinus (g : ℝ → ℝ) (x₀ : ℝ) : Prop :=
  ∃ δ > 0, (∀ x ∈ Ioo (x₀ - δ) x₀, 0 < g x) ∧ ∀ x ∈ Ioo x₀ (x₀ + δ), g x < 0

/-- g ima levo in desno od x₀ isti (strogi) predznak: + na obeh straneh ali − na obeh straneh. -/
def IstiPredznak (g : ℝ → ℝ) (x₀ : ℝ) : Prop :=
  ∃ δ > 0, ((∀ x ∈ Ioo (x₀ - δ) x₀, 0 < g x) ∧ ∀ x ∈ Ioo x₀ (x₀ + δ), 0 < g x) ∨
    ((∀ x ∈ Ioo (x₀ - δ) x₀, g x < 0) ∧ ∀ x ∈ Ioo x₀ (x₀ + δ), g x < 0)

/-- Premica y = kx + n je tangenta na graf f v točki (a, f(a)): k = f'(a) in premica gre skozi (a, f(a)). -/
def Tangenta (f : ℝ → ℝ) (a k n : ℝ) : Prop := HasDerivAt f k a ∧ k * a + n = f a

/-- Točke normale na graf f v (a, f(a)): (x − a, y − f(a)) je pravokoten na smer tangente (1, f'(a)). -/
def NormalaTocke (f : ℝ → ℝ) (a : ℝ) : Set (ℝ × ℝ) := {P | (P.1 - a) * 1 + (P.2 - f a) * deriv f a = 0}

/-- Smerni vektor premice s smernim koeficientom k. -/
noncomputable def smer (k : ℝ) : EuclideanSpace ℝ (Fin 2) := !₂[1, k]

/-- Kot med premicama s smernima koeficientoma k₁, k₂: manjši od kotov med smernima vektorjema. -/
noncomputable def kotPremic (k₁ k₂ : ℝ) : ℝ :=
  min (InnerProductGeometry.angle (smer k₁) (smer k₂)) (π - InnerProductGeometry.angle (smer k₁) (smer k₂))

/-- Kot med grafoma f in g v presečišču z absciso x₀: kot med tangentama. -/
noncomputable def kotKrivulj (f g : ℝ → ℝ) (x₀ : ℝ) : ℝ := kotPremic (deriv f x₀) (deriv g x₀)

/-! Funkcije primerov: R (rogljički), T1 (Primer 1), T2 (Primer 2), D3 (Primer 3), V4 (Primer 4), N1 in N2 (nalogi 1 in 2). -/
abbrev R : ℝ → ℝ := fun x => 500 * x - 200 * x ^ 2
abbrev T1 : ℝ → ℝ := fun x => x ^ 3 - 3 * x
abbrev T2 : ℝ → ℝ := fun x => x ^ 3 - 3 * x ^ 2 - 9 * x + 2
abbrev D3 : ℝ → ℝ := fun c => (c - 20) * (600 - 10 * c)
abbrev V4 : ℝ → ℝ := fun x => x * (30 - 2 * x) ^ 2
abbrev N1 : ℝ → ℝ := fun x => x ^ 2 - 4 * x + 5
abbrev N2 : ℝ → ℝ := fun x => x ^ 3 - 6 * x ^ 2 + 9 * x

/-- Pomožno: odvod kot funkcija.
pomozno -/
theorem dv {f f' : ℝ → ℝ} (h : ∀ x, HasDerivAt f (f' x) x) : deriv f = f' := funext fun x => (h x).deriv

/-- Pomožno: menjava predznaka iz + v − da lokalni maksimum.
pomozno -/
theorem maks_iz {f f' : ℝ → ℝ} {a : ℝ} (hd : ∀ x, HasDerivAt f (f' x) x) (h : PlusMinus f' a) : IsLocalMax f a := by
  obtain ⟨δ, hδ, l, r⟩ := h; exact lokalni_maksimum hd (a := a - δ) (c := a + δ) (by linarith) (by linarith) (fun x hx => (l x hx).le)
    fun x hx => (r x hx).le

/-- Pomožno: menjava predznaka iz − v + da lokalni minimum.
pomozno -/
theorem min_iz {f f' : ℝ → ℝ} {a : ℝ} (hd : ∀ x, HasDerivAt f (f' x) x) (h : MinusPlus f' a) : IsLocalMin f a := by
  obtain ⟨δ, hδ, l, r⟩ := h; exact lokalni_minimum hd (a := a - δ) (c := a + δ) (by linarith) (by linarith) (fun x hx => (l x hx).le)
    fun x hx => (r x hx).le

/-- Tangenta na vrhu (Razlaga, Premisli): če f' v a zamenja predznak iz + v −, je f'(a) = 0; pri rogljičkih je R' > 0 levo od 1,25,
R' < 0 desno in R'(1,25) = 0, zato je tangenta vodoravna premica.
trditev: MAT-SS-4/uporaba-odvoda#premisli-vrh
besedilo: »Enak je $0$. Levo od vrha so smerni koeficienti pozitivni, desno negativni. Ko se predznak zamenja, gre koeficient skozi $0$, tangenta je vodoravna.« -/
theorem premisli_vrh : (∀ (f f' : ℝ → ℝ) (a : ℝ), (∀ x, HasDerivAt f (f' x) x) → PlusMinus f' a → f' a = 0) ∧
    (∀ x : ℝ, x < 1.25 → 0 < deriv R x) ∧ (∀ x : ℝ, 1.25 < x → deriv R x < 0) ∧ Tangenta R 1.25 0 (R 1.25) := by
  have d : ∀ x : ℝ, HasDerivAt R (500 - 400 * x) x := fun x =>
    (((hasDerivAt_id' x).const_mul 500).sub ((hasDerivAt_pow 2 x).const_mul 200)).congr_deriv (by push_cast; ring)
  refine ⟨fun f f' a hd h => (maks_iz hd h).hasDerivAt_eq_zero (hd a), fun x hx => ?_, fun x hx => ?_,
    (d 1.25).congr_deriv (by norm_num), by ring⟩ <;> rw [(d x).deriv] <;> linarith
example := premisli_vrh.1 (fun x => -x ^ 2) (fun x => -(2 * x)) 0 (fun x => ((hasDerivAt_pow 2 x).neg).congr_deriv (by norm_num))
  ⟨1, one_pos, fun x hx => by linarith [hx.2], fun x hx => by linarith [hx.1]⟩

/-- Pomožno: če je f levo in desno od a strogo pod oziroma nad f(a), v a ni ekstrema.
pomozno -/
theorem ni_ekstrema {f : ℝ → ℝ} {a δ : ℝ} (hδ : 0 < δ) (l : ∀ x ∈ Ioo (a - δ) a, f x < f a)
    (r : ∀ x ∈ Ioo a (a + δ), f a < f x) : ¬ IsLocalExtr f a := by
  have n : Ioo (a - δ) (a + δ) ∈ 𝓝 a := Ioo_mem_nhds (by linarith) (by linarith); rintro (h | h)
  · obtain ⟨x, ⟨hx, hb⟩, hs⟩ := (((h.filter_mono (nhdsWithin_le_nhds (s := Iio a))).and
      (nhdsWithin_le_nhds n)).and self_mem_nhdsWithin).exists
    exact absurd (l x ⟨hb.1, hs⟩) (not_lt.mpr hx)
  · obtain ⟨x, ⟨hx, hb⟩, hs⟩ := (((h.filter_mono (nhdsWithin_le_nhds (s := Ioi a))).and
      (nhdsWithin_le_nhds n)).and self_mem_nhdsWithin).exists
    exact absurd (r x ⟨hs, hb.2⟩) (not_lt.mpr hx)

/-- Pomožno: če ima f' levo in desno od a isti strogi predznak, v a ni ekstrema.
pomozno -/
theorem isti_ni {f f' : ℝ → ℝ} {a : ℝ} (hd : ∀ x, HasDerivAt f (f' x) x) (h : IstiPredznak f' a) : ¬ IsLocalExtr f a := by
  have key : ∀ (g g' : ℝ → ℝ) (δ : ℝ), 0 < δ → (∀ x, HasDerivAt g (g' x) x) → (∀ x ∈ Ioo (a - δ) a, 0 < g' x) →
      (∀ x ∈ Ioo a (a + δ), 0 < g' x) → ¬ IsLocalExtr g a := fun g g' δ hδ hg l r => by
    have m := narasca hg (convex_Icc (a - δ) a) (by rwa [interior_Icc]); have n := narasca hg (convex_Icc a (a + δ)) (by rwa [interior_Icc])
    exact ni_ekstrema hδ (fun x hx => m ⟨hx.1.le, hx.2.le⟩ ⟨by linarith, le_rfl⟩ hx.2)
      fun x hx => n ⟨le_rfl, by linarith⟩ ⟨hx.1.le, hx.2.le⟩ hx.1
  obtain ⟨δ, hδ, ⟨l, r⟩ | ⟨l, r⟩⟩ := h
  · exact key f f' δ hδ hd l r
  · intro e
    refine key (fun x => -f x) (fun x => -f' x) δ hδ (fun x => (hd x).neg) (fun x hx => neg_pos.mpr (l x hx))
      (fun x hx => neg_pos.mpr (r x hx)) ?_
    exact e.elim (fun h => .inr h.neg) (fun h => .inl h.neg)

/-- Pomožno: odvodi x², −x² in x³ ter predznaki okrog 0.
pomozno -/
theorem kv : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) ((fun x => 2 * x) x) x) ∧
    (∀ x : ℝ, HasDerivAt (fun x : ℝ => -x ^ 2) ((fun x => -(2 * x)) x) x) ∧
    (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 3) ((fun x => 3 * x ^ 2) x) x) ∧ MinusPlus (fun x : ℝ => 2 * x) 0 ∧
    PlusMinus (fun x : ℝ => -(2 * x)) 0 ∧ IstiPredznak (fun x : ℝ => 3 * x ^ 2) 0 := by
  refine ⟨fun x => (hasDerivAt_pow 2 x).congr_deriv (by norm_num), fun x => ((hasDerivAt_pow 2 x).neg).congr_deriv (by norm_num),
    fun x => (hasDerivAt_pow 3 x).congr_deriv (by norm_num), ⟨1, one_pos, fun x hx => ?_, fun x hx => ?_⟩,
    ⟨1, one_pos, fun x hx => ?_, fun x hx => ?_⟩, 1, one_pos, .inl ⟨fun x hx => ?_, fun x hx => ?_⟩⟩ <;> beta_reduce
  · linarith [hx.2]
  · linarith [hx.1]
  · linarith [hx.2]
  · linarith [hx.1]
  · have : x ≠ 0 := hx.2.ne
    positivity
  · have : x ≠ 0 := hx.1.ne'
    positivity

/-- Pomožno: predznaka odvodov 2x in −(2x) na (0, ∞) oziroma [0, ∞).
pomozno -/
theorem kv_p : (∀ x ∈ interior (Ici (0:ℝ)), 0 < (fun x : ℝ => 2 * x) x) ∧ ∀ x ∈ interior (Iic (0:ℝ)), (fun x : ℝ => 2 * x) x < 0 := by
  rw [interior_Ici, interior_Iic]; exact ⟨fun x (hx : 0 < x) => by beta_reduce; linarith, fun x (hx : x < 0) => by beta_reduce; linarith⟩

/-! ## Uvod in razlaga: rogljički -/

/-- Uvod: pri 1 € in 300 kosih ter pri 1,50 € in 200 kosih je prihodek enak, 300 €.
trditev: MAT-SS-4/uporaba-odvoda#uvod
besedilo: »Presenečenje: pri obeh cenah zasluži natanko enako, $300\,€$ na dan.« -/
theorem uvod : (1:ℝ) * 300 = 300 ∧ (1.5:ℝ) * 200 = 300 := by norm_num

/-- Tabela namesto formule: prodanih je 300 − 200(x − 1) = 500 − 200x kosov, prihodek
R(x) = x(500 − 200x) = 500x − 200x².
trditev: MAT-SS-4/uporaba-odvoda#kosi-in-prihodek
besedilo: »zato je prodanih $300 - 200(x - 1) = 500 - 200x$ kosov.« -/
theorem kosi_in_prihodek (x : ℝ) :
    300 - 200 * (x - 1) = 500 - 200 * x ∧ x * (500 - 200 * x) = 500 * x - 200 * x ^ 2 := by
  constructor <;> ring

/-- Tabela: R(1) = 300, R(1,1) = 308, R(1,2) = 312, R(1,25) = 312,5, R(1,3) = 312, R(1,4) = 308,
R(1,5) = 300 (s kosi 300, 280, 260, 250, 240, 220, 200).
trditev: MAT-SS-4/uporaba-odvoda#tabela
besedilo: »| $1{,}00$ | $300$ | $300{,}00$ | | $1{,}10$ | $280$ | $308{,}00$ | | $1{,}20$ | $260$ | $312{,}00$ | | $1{,}25$ | $250$ | $312{,}50$ | | $1{,}30$ | $240$ | $312{,}00$ | | $1{,}40$ | $220$ | $308{,}00$ | | $1{,}50$ | $200$ | $300{,}00$ |« -/
theorem tabela :
    (500:ℝ) - 200 * 1 = 300 ∧ (1:ℝ) * 300 = 300 ∧ (500:ℝ) - 200 * 1.1 = 280 ∧ (1.1:ℝ) * 280 = 308 ∧
    (500:ℝ) - 200 * 1.2 = 260 ∧ (1.2:ℝ) * 260 = 312 ∧ (500:ℝ) - 200 * 1.25 = 250 ∧
    (1.25:ℝ) * 250 = 312.5 ∧ (500:ℝ) - 200 * 1.3 = 240 ∧ (1.3:ℝ) * 240 = 312 ∧
    (500:ℝ) - 200 * 1.4 = 220 ∧ (1.4:ℝ) * 220 = 308 ∧ (500:ℝ) - 200 * 1.5 = 200 ∧
    (1.5:ℝ) * 200 = 300 := by norm_num

/-- Tabela: vrh je pri 1,25 €: R(x) ≤ R(1,25) = 312,5 za vsak x.
trditev: MAT-SS-4/uporaba-odvoda#vrh
besedilo: »Vrh je pri $1{,}25\,€$.« -/
theorem vrh (x : ℝ) : 500 * x - 200 * x ^ 2 ≤ 500 * 1.25 - 200 * 1.25 ^ 2 := by
  nlinarith [sq_nonneg (x - 1.25)]

/-- Tangenta: R'(x) = 500 − 400x, R'(1) = 100, tangenta y = 300 + 100(x − 1) = 100x + 200.
trditev: MAT-SS-4/uporaba-odvoda#rogljicki-tangenta
besedilo: »Tangenta tam je $y = 300 + 100(x - 1)$ oziroma $y = 100x + 200$.« -/
theorem rogljicki_tangenta (x : ℝ) :
    HasDerivAt (fun x : ℝ => 500 * x - 200 * x ^ 2) (500 - 400 * x) x ∧ (500:ℝ) - 400 * 1 = 100 ∧
    300 + 100 * (x - 1) = 100 * x + 200 := by
  refine ⟨?_, by norm_num, by ring⟩
  exact (((hasDerivAt_id' x).const_mul 500).sub ((hasDerivAt_pow 2 x).const_mul 200)).congr_deriv
    (by push_cast; ring)

/-- Številska premica: R narašča na [1; 1,25] (R' > 0) in pada na [1,25; 1,5] (R' < 0).
trditev: MAT-SS-4/uporaba-odvoda#rogljicki-monotonost
besedilo: »Prihodek najprej raste, potem pada. Vrh je pri $1{,}25\,€$.« -/
theorem rogljicki_monotonost :
    StrictMonoOn (fun x : ℝ => 500 * x - 200 * x ^ 2) (Icc 1 1.25) ∧
    StrictAntiOn (fun x : ℝ => 500 * x - 200 * x ^ 2) (Icc 1.25 1.5) := by
  have hd := fun x => (rogljicki_tangenta x).1
  refine ⟨narasca hd (convex_Icc _ _) fun x hx => ?_, pada hd (convex_Icc _ _) fun x hx => ?_⟩
  · rw [interior_Icc] at hx; linarith [hx.2]
  · rw [interior_Icc] at hx; linarith [hx.1]

/-- Tangenta (Razlaga, Primer 1, Povzetek, Ponovitev): premica y = kx + n je tangenta v (a, f(a)) natanko tedaj, ko je za vsak x kx + n = f(a) + f'(a)(x − a).
trditev: MAT-SS-4/uporaba-odvoda#tangenta-enacba
besedilo: »$y = f(a) + f'(a)(x - a)$« -/
theorem tangenta_enacba {f : ℝ → ℝ} {a k n : ℝ} (hd : DifferentiableAt ℝ f a) : Tangenta f a k n ↔ ∀ x, k * x + n = f a + deriv f a * (x - a) := by
  constructor
  · rintro ⟨h, e⟩ x; rw [h.deriv]; linarith
  · intro h
    have h0 := h a; have h1 := h (a + 1); have e : k = deriv f a := by linarith
    exact ⟨e ▸ hd.hasDerivAt, by linarith⟩
example := tangenta_enacba (f := fun x : ℝ => x ^ 2) (a := 1) (k := 2) (n := -1) (kv.1 1).differentiableAt

/-- Normala: pri k_t ≠ 0 je produkt k_t · (−1/k_t) = −1, normala je pravokotna na tangento.
trditev: MAT-SS-4/uporaba-odvoda#normala
besedilo: »Produkt smernih koeficientov pravokotnih premic je $-1$, zato ima normala pri $k_t = f'(a) \ne 0$ smerni koeficient $k_n = -\frac{1}{k_t}$« -/
theorem normala (k : ℝ) (hk : k ≠ 0) : k * (-1 / k) = -1 := by field_simp

/-- Predpostavke trditve `normala` se dajo izpolniti. -/
example : (1:ℝ) ≠ 0 := one_ne_zero

/-- Predpostavke trditve `normala` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1:ℝ) ≠ 0 := one_ne_zero
  normala (hk := w)

/-- Normala: pri f'(a) ≠ 0 je točka (x, y) na normali natanko tedaj, ko je y = f(a) − (x − a)/f'(a).
trditev: MAT-SS-4/uporaba-odvoda#normala-premica
besedilo: »$$y = f(a) - \frac{1}{f'(a)}\,(x - a)$$« -/
theorem normala_premica {f : ℝ → ℝ} {a : ℝ} (h : deriv f a ≠ 0) (x y : ℝ) : (x, y) ∈ NormalaTocke f a ↔ y = f a - 1 / deriv f a * (x - a) := by
  show (x - a) * 1 + (y - f a) * deriv f a = 0 ↔ _
  field_simp
  constructor <;> intro e <;> linarith

/-- Pomožno: odvod x² v 1 je 2, v 0 je 0.
pomozno -/
theorem kv_1 : deriv (fun x : ℝ => x ^ 2) 1 = 2 ∧ deriv (fun x : ℝ => x ^ 2) 0 = 0 := by rw [dv kv.1]; norm_num
example := normala_premica (f := fun x : ℝ => x ^ 2) (a := 1) (by rw [kv_1.1]; norm_num) 0 0

/-- Normala: pri f'(a) = 0 je normala natanko navpična premica x = a.
trditev: MAT-SS-4/uporaba-odvoda#normala-navpicna-razlaga
besedilo: »Pri $f'(a) = 0$ je normala navpična premica $x = a$.« -/
theorem normala_navpicna_razlaga {f : ℝ → ℝ} {a : ℝ} (h : deriv f a = 0) : NormalaTocke f a = {P | P.1 = a} := by
  ext ⟨x, y⟩
  show (x - a) * 1 + (y - f a) * deriv f a = 0 ↔ x = a
  rw [h]; constructor <;> intro e <;> linarith
example := normala_navpicna_razlaga (f := fun x : ℝ => x ^ 2) (a := 0) kv_1.2

/-- Povzetek: premica y = kx + n je pri f'(a) ≠ 0 normala natanko tedaj, ko gre skozi (a, f(a)) in ima k = −1/f'(a).
trditev: MAT-SS-4/uporaba-odvoda#normala-koeficient
besedilo: »$k_n = -\frac{1}{f'(a)}$« -/
theorem normala_koeficient {f : ℝ → ℝ} {a : ℝ} (h : deriv f a ≠ 0) (k n : ℝ) :
    (∀ x, (x, k * x + n) ∈ NormalaTocke f a) ↔ k = -(1 / deriv f a) ∧ k * a + n = f a := by
  simp only [normala_premica h]
  constructor
  · intro e
    have h0 := e a; have h1 := e (a + 1); exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl, e⟩ x; linarith
example := normala_koeficient (f := fun x : ℝ => x ^ 2) (a := 1) (by rw [kv_1.1]; norm_num) 0 0

/-- Povzetek: pri f'(a) = 0 leži na normali vsaka točka (a, y) in nobena druga.
trditev: MAT-SS-4/uporaba-odvoda#povzetek-normala-navpicna
besedilo: »Pri $f'(a) = 0$ je normala $x = a$.« -/
theorem povzetek_normala_navpicna {f : ℝ → ℝ} {a : ℝ} (h : deriv f a = 0) (x y : ℝ) :
    (x, y) ∈ NormalaTocke f a ↔ x = a := by rw [normala_navpicna_razlaga h]; rfl
example := povzetek_normala_navpicna (f := fun x : ℝ => x ^ 2) (a := 0) kv_1.2 0 0

/-- Normala (Razlaga, Ponovitev): pri k = f'(a) ≠ 0 premica y = f(a) − (x − a)/f'(a) gre skozi (a, f(a)),
ima smerni koeficient −1/k in je pravokotna na tangento y = f(a) + k(x − a) (skalarni produkt
smernih vektorjev (1, k) in (1, −1/k) je 0).
trditev: MAT-SS-4/uporaba-odvoda#normala-enacba
besedilo: »Normala gre skozi isto točko in je pravokotna na tangento, zato je pri $f'(a) \ne 0$ produkt njunih smernih koeficientov $-1$ in normala je $y = f(a) - \frac{1}{f'(a)}(x - a)$.« -/
theorem normala_enacba (fa k a : ℝ) (hk : k ≠ 0) :
    fa - (a - a) / k = fa ∧ (∀ x, fa - (x - a) / k = fa + (-1 / k) * (x - a)) ∧
    (1:ℝ) * 1 + k * (-1 / k) = 0 := by
  refine ⟨by simp, fun x => by ring, by field_simp; ring⟩

/-- Predpostavke trditve `normala_enacba` se dajo izpolniti. -/
example : (1:ℝ) ≠ 0 := one_ne_zero

/-- Predpostavke trditve `normala_enacba` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1:ℝ) ≠ 0 := one_ne_zero
  normala_enacba (hk := w)

/-- Normala pri f'(a) = 0: tangenta y = f(a) je vodoravna (smer (1, 0)), navpična premica x = a skozi
(a, f(a)) (smer (0, 1)) je nanjo pravokotna.
trditev: MAT-SS-4/uporaba-odvoda#normala-navpicna
besedilo: »Pri $f'(a) = 0$ je tangenta vodoravna, normala pa navpična premica $x = a$.« -/
theorem normala_navpicna (fa a x : ℝ) :
    fa + 0 * (x - a) = fa ∧ (1:ℝ) * 0 + 0 * 1 = 0 := by constructor <;> ring

/-- Presečni kot: če sta α₁, α₂ smerna kota tangent (tan αᵢ = kᵢ, cos αᵢ ≠ 0), je
tan(α₂ − α₁) = (k₂ − k₁)/(1 + k₁k₂); pri k₁k₂ = −1 je cos(α₂ − α₁) = 0 (pravi kot).
trditev: MAT-SS-4/uporaba-odvoda#presecni-kot
besedilo: »Če je $1 + k_1 k_2 \ne 0$, zanj velja $\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$, kjer je $0^\circ \le \varphi < 90^\circ$. Grafa se sekata pravokotno, ko je $k_1 k_2 = -1$, saj sta tedaj tangenti pravokotni.« -/
theorem presecni_kot (α₁ α₂ k₁ k₂ : ℝ) (h₁ : cos α₁ ≠ 0) (h₂ : cos α₂ ≠ 0) (t₁ : tan α₁ = k₁)
    (t₂ : tan α₂ = k₂) :
    tan (α₂ - α₁) = (k₂ - k₁) / (1 + k₁ * k₂) ∧ (k₁ * k₂ = -1 → cos (α₂ - α₁) = 0) := by
  rw [Real.tan_eq_sin_div_cos] at t₁ t₂
  have s₁ : sin α₁ = k₁ * cos α₁ := by rw [← t₁]; field_simp
  have s₂ : sin α₂ = k₂ * cos α₂ := by rw [← t₂]; field_simp
  have hs : sin (α₂ - α₁) = cos α₁ * cos α₂ * (k₂ - k₁) := by rw [sin_sub, s₁, s₂]; ring
  have hc : cos (α₂ - α₁) = cos α₁ * cos α₂ * (1 + k₁ * k₂) := by rw [cos_sub, s₁, s₂]; ring
  refine ⟨?_, fun h => by rw [hc, h]; ring⟩
  rw [Real.tan_eq_sin_div_cos, hs, hc]
  have : cos α₁ * cos α₂ ≠ 0 := mul_ne_zero h₁ h₂
  rw [mul_div_mul_left _ _ this]

/-- Predpostavke trditve `presecni_kot` se dajo izpolniti (α₁ = α₂ = 0, k₁ = k₂ = 0). -/
example : cos (0:ℝ) ≠ 0 ∧ tan (0:ℝ) = 0 := by simp

/-- Pomožno: skalarni produkt in dolžina smernih vektorjev.
pomozno -/
theorem smer_racun (k₁ k₂ : ℝ) : inner ℝ (smer k₁) (smer k₂) = 1 + k₁ * k₂ ∧ ‖smer k₁‖ = √(1 + k₁ ^ 2) := by
  constructor
  · simp [smer, PiLp.inner_apply, Fin.sum_univ_two]; ring
  · simp [smer, EuclideanSpace.norm_eq, Fin.sum_univ_two]

/-- Pomožno: kosinus kota med premicama je |1 + k₁k₂|/(√(1 + k₁²) √(1 + k₂²)).
pomozno -/
theorem kot_arccos (k₁ k₂ : ℝ) : kotPremic k₁ k₂ = arccos (|1 + k₁ * k₂| / (√(1 + k₁ ^ 2) * √(1 + k₂ ^ 2))) := by
  have hc := InnerProductGeometry.cos_angle (smer k₁) (smer k₂); rw [(smer_racun k₁ k₂).1, (smer_racun k₁ k₂).2, (smer_racun k₂ k₁).2] at hc
  have h0 := InnerProductGeometry.angle_nonneg (smer k₁) (smer k₂); have h1 := InnerProductGeometry.angle_le_pi (smer k₁) (smer k₂)
  have hp : 0 < √(1 + k₁ ^ 2) * √(1 + k₂ ^ 2) := by positivity
  rw [← abs_of_pos hp, ← abs_div, ← hc]
  unfold kotPremic
  rcases le_total (InnerProductGeometry.angle (smer k₁) (smer k₂)) (π / 2) with h | h
  · rw [abs_of_nonneg (cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) h), arccos_cos h0 h1, min_eq_left (by linarith)]
  · rw [abs_of_nonpos (cos_nonpos_of_pi_div_two_le_of_le h (by linarith)), ← cos_pi_sub,
      arccos_cos (by linarith) (by linarith), min_eq_right (by linarith)]

/-- Presečni kot: pri 1 + k₁k₂ ≠ 0 je tan φ = |(k₂ − k₁)/(1 + k₁k₂)| za kot φ med premicama (tangentama).
trditev: MAT-SS-4/uporaba-odvoda#presecni-kot-formula
besedilo: »$\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$« -/
theorem presecni_kot_formula (k₁ k₂ : ℝ) (h : 1 + k₁ * k₂ ≠ 0) : tan (kotPremic k₁ k₂) = |(k₂ - k₁) / (1 + k₁ * k₂)| := by
  have hp : 0 < √(1 + k₁ ^ 2) * √(1 + k₂ ^ 2) := by positivity
  have hs : (√(1 + k₁ ^ 2) * √(1 + k₂ ^ 2)) ^ 2 = (1 + k₁ ^ 2) * (1 + k₂ ^ 2) := by
    rw [mul_pow, sq_sqrt (by positivity), sq_sqrt (by positivity)]
  rw [kot_arccos, Real.tan_arccos]
  generalize √(1 + k₁ ^ 2) * √(1 + k₂ ^ 2) = A at hp hs ⊢
  have e : 1 - (|1 + k₁ * k₂| / A) ^ 2 = ((k₂ - k₁) / A) ^ 2 := by
    rw [div_pow, div_pow, sq_abs]; field_simp; rw [hs]; ring
  have hd : 0 < |1 + k₁ * k₂| := abs_pos.mpr h; rw [e, sqrt_sq_eq_abs, abs_div, abs_div, abs_of_pos hp]
  field_simp
example := presecni_kot_formula 2 (-2) (by norm_num)

/-- Presečni kot: 0° ≤ φ ≤ 90°; φ < 90° natanko pri 1 + k₁k₂ ≠ 0; pri k₁k₂ = −1 je 1 + k₁k₂ = 0 in φ = 90° (in samo tedaj); φ = 0° natanko pri k₁ = k₂.
trditev: MAT-SS-4/uporaba-odvoda#presecni-kot-meje
besedilo: »kjer je $1 + k_1 k_2 \ne 0$ in $0^\circ \le \varphi < 90^\circ$. Pri $k_1 k_2 = -1$ je imenovalec $1 + k_1 k_2 = 0$, zato formula ne velja: tangenti sta pravokotni in krivulji se sekata **pravokotno** ($\varphi = 90^\circ$). Pri $k_1 = k_2$ se dotikata ($\varphi = 0^\circ$).« -/
theorem presecni_kot_meje (k₁ k₂ : ℝ) : 0 ≤ kotPremic k₁ k₂ ∧ (kotPremic k₁ k₂ < π / 2 ↔ 1 + k₁ * k₂ ≠ 0) ∧
    (k₁ * k₂ = -1 ↔ 1 + k₁ * k₂ = 0) ∧ (kotPremic k₁ k₂ = π / 2 ↔ k₁ * k₂ = -1) ∧ (kotPremic k₁ k₂ = 0 ↔ k₁ = k₂) := by
  have hp : 0 < √(1 + k₁ ^ 2) * √(1 + k₂ ^ 2) := by positivity
  have e : k₁ * k₂ = -1 ↔ 1 + k₁ * k₂ = 0 := by constructor <;> intro h <;> linarith
  rw [kot_arccos]
  refine ⟨arccos_nonneg _, ?_, e, ?_, ?_⟩
  · rw [arccos_lt_pi_div_two, div_pos_iff_of_pos_right hp, abs_pos]
  · rw [arccos_eq_pi_div_two, div_eq_zero_iff, abs_eq_zero, e]; exact or_iff_left hp.ne'
  · rw [arccos_eq_zero, one_le_div hp, ← sqrt_mul (by positivity), ← sqrt_sq_eq_abs, sqrt_le_sqrt_iff (by positivity)]
    constructor
    · intro h
      have : (k₁ - k₂) ^ 2 = 0 := le_antisymm (by nlinarith) (sq_nonneg _); linarith [pow_eq_zero_iff (two_ne_zero) |>.mp this]
    · rintro rfl; nlinarith

/-- Povzetek: tangenti s k₁k₂ = −1 (in samo take) sta pravokotni (skalarni produkt smeri je 0); imenovalec v formuli je tedaj 0.
trditev: MAT-SS-4/uporaba-odvoda#povzetek-pravokotni
besedilo: »Pri $k_1 k_2 = -1$ sta tangenti pravokotni (formula ne velja).« -/
theorem povzetek_pravokotni (k₁ k₂ : ℝ) : (inner ℝ (smer k₁) (smer k₂) = 0 ↔ k₁ * k₂ = -1) ∧ (k₁ * k₂ = -1 ↔ 1 + k₁ * k₂ = 0) := by
  rw [(smer_racun k₁ k₂).1]
  constructor <;> constructor <;> intro h <;> linarith

/-- Premisli: za f(x) = x³ je f'(0) = 0.
trditev: MAT-SS-4/uporaba-odvoda#kub-stacionarna
besedilo: »Funkcija $f(x) = x^3$ ima $f'(0) = 0$.« -/
theorem kub_stacionarna : HasDerivAt (fun x : ℝ => x ^ 3) 0 0 := (kv.2.2.1 0).congr_deriv (by norm_num)

/-- Premisli: f'(x) = 3x² je povsod zunaj 0 pozitiven, predznaka v 0 ne zamenja, f ves čas narašča in v 0 nima ekstrema.
trditev: MAT-SS-4/uporaba-odvoda#kub-brez-ekstrema
besedilo: »Nima. $f'(x) = 3x^2$ je levo in desno od $0$ pozitiven, predznak se ne zamenja. Funkcija ves čas narašča« -/
theorem kub_brez_ekstrema : ¬ IsLocalExtr (fun x : ℝ => x ^ 3) 0 ∧ (∀ x : ℝ, deriv (fun x : ℝ => x ^ 3) x = 3 * x ^ 2) ∧
    (∀ x : ℝ, 0 < deriv (fun x : ℝ => x ^ 3) x ↔ x ≠ 0) ∧ IstiPredznak (deriv (fun x : ℝ => x ^ 3)) 0 ∧ StrictMono (fun x : ℝ => x ^ 3) := by
  rw [dv kv.2.2.1]; exact ⟨isti_ni kv.2.2.1 kv.2.2.2.2.2, fun _ => rfl,
    fun x => ⟨by rintro h rfl; norm_num at h, fun h => by positivity⟩, kv.2.2.2.2.2, Odd.strictMono_pow (by decide)⟩

/-! ## Povzetek, Ponovitev in Ustno vprašanje 2: naraščanje in ekstremi -/

/-- Povzetek: f' > 0 na notranjosti D ⇒ f tam narašča, g' < 0 ⇒ g pada.
trditev: MAT-SS-4/uporaba-odvoda#povzetek-monotonost
besedilo: »$f' > 0$ na intervalu: $f$ narašča; $f' < 0$: $f$ pada.« -/
theorem povzetek_monotonost {f g : ℝ → ℝ} {D : Set ℝ} (hf : Continuous f) (hg : Continuous g) (hD : Convex ℝ D)
    (hp : ∀ x ∈ interior D, 0 < deriv f x) (hn : ∀ x ∈ interior D, deriv g x < 0) : StrictMonoOn f D ∧ StrictAntiOn g D :=
  ⟨strictMonoOn_of_deriv_pos hD hf.continuousOn hp, strictAntiOn_of_deriv_neg hD hg.continuousOn hn⟩
example := povzetek_monotonost (f := fun x : ℝ => x ^ 2) (g := fun x : ℝ => -x ^ 2) (by fun_prop) (by fun_prop)
  (convex_Ici 0) (by rw [dv kv.1]; exact kv_p.1) (by rw [dv kv.2.1]; exact fun x hx => neg_neg_of_pos (kv_p.1 x hx))

/-- Ponovitev: f' > 0 na D ⇒ f na D narašča, f' < 0 na E ⇒ f na E pada.
trditev: MAT-SS-4/uporaba-odvoda#ponovitev-monotonost
besedilo: »$f' > 0$: narašča, $f' < 0$: pada« -/
theorem ponovitev_monotonost {f f' : ℝ → ℝ} {D E : Set ℝ} (hd : ∀ x, HasDerivAt f (f' x) x) (hD : Convex ℝ D)
    (hE : Convex ℝ E) (hp : ∀ x ∈ interior D, 0 < f' x) (hn : ∀ x ∈ interior E, f' x < 0) :
    StrictMonoOn f D ∧ StrictAntiOn f E := ⟨narasca hd hD hp, pada hd hE hn⟩
example := ponovitev_monotonost kv.1 (convex_Ici 0) (convex_Iic 0) kv_p.1 kv_p.2

/-- Ponovitev: če je f'(a) = 0 in f' v a zamenja predznak, je v a lokalni ekstrem; pogoj f'(a) = 0 tu sledi iz ekstrema.
trditev: MAT-SS-4/uporaba-odvoda#ponovitev-ekstrem
besedilo: »ekstrem: $f'(a) = 0$ in $f'$ zamenja predznak« -/
theorem ponovitev_ekstrem {f f' : ℝ → ℝ} {a : ℝ} (hd : ∀ x, HasDerivAt f (f' x) x)
    (hs : MinusPlus f' a ∨ PlusMinus f' a) : IsLocalExtr f a ∧ f' a = 0 := by
  have e : IsLocalExtr f a := hs.elim (fun h => .inl (min_iz hd h)) (fun h => .inr (maks_iz hd h))
  exact ⟨e, IsLocalExtr.hasDerivAt_eq_zero e (hd a)⟩
example := ponovitev_ekstrem kv.1 (.inl kv.2.2.2.1)

/-- Pazi na: x³ ima f'(0) = 0, a v 0 ni ekstrema, ker f' predznaka ne zamenja; pri x² ga f' = 2x zamenja in ekstrem je.
trditev: MAT-SS-4/uporaba-odvoda#pazi-ni-ekstrem
besedilo: »$f'(a) = 0$ še ni ekstrem ($x^3$ pri $0$); preveri menjavo predznaka.« -/
theorem pazi_ni_ekstrem : deriv (fun x : ℝ => x ^ 3) 0 = 0 ∧ ¬ IsLocalExtr (fun x : ℝ => x ^ 3) 0 ∧
    IstiPredznak (deriv (fun x : ℝ => x ^ 3)) 0 ∧ MinusPlus (deriv (fun x : ℝ => x ^ 2)) 0 ∧ IsLocalExtr (fun x : ℝ => x ^ 2) 0 := by
  rw [dv kv.1]; exact ⟨kub_stacionarna.deriv, kub_brez_ekstrema.1, kub_brez_ekstrema.2.2.2.1, kv.2.2.2.1, .inl (min_iz kv.1 kv.2.2.2.1)⟩

/-- Ustno 2: f' v a iz + v − ⇒ lokalni maksimum, v b iz − v + ⇒ lokalni minimum, v c enak predznak na obeh straneh ⇒ ni ekstrema; pri f'(d) = 0 je tangenta v d vodoravna (y = f(d)); x³: f'(0) = 0, f' = 3x² > 0 drugod, ves čas narašča.
trditev: MAT-SS-4/uporaba-odvoda#ustno2
besedilo: »Stacionarna točka je točka $a$, v kateri je $f'(a) = 0$; tangenta je tam vodoravna. Funkcija ima v njej lokalni maksimum, če odvod v njej zamenja predznak iz $+$ v $-$, in lokalni minimum, če ga zamenja iz $-$ v $+$. Če odvod predznaka ne zamenja, ekstrema ni. Primer je $f(x) = x^3$ v točki $0$: $f'(0) = 0$, a $f'(x) = 3x^2$ je na obeh straneh pozitiven, zato funkcija ves čas narašča.« -/
theorem ustno2 {f f' : ℝ → ℝ} {a b c d : ℝ} (hd : ∀ x, HasDerivAt f (f' x) x) (h₁ : PlusMinus f' a)
    (h₂ : MinusPlus f' b) (h₃ : IstiPredznak f' c) (h₄ : f' d = 0) : IsLocalMax f a ∧ IsLocalMin f b ∧ ¬ IsLocalExtr f c ∧ Tangenta f d 0 (f d) ∧
    deriv (fun x : ℝ => x ^ 3) 0 = 0 ∧ (∀ x : ℝ, deriv (fun x : ℝ => x ^ 3) x = 3 * x ^ 2) ∧
    (∀ x : ℝ, 0 < deriv (fun x : ℝ => x ^ 3) x ↔ x ≠ 0) ∧ StrictMono (fun x : ℝ => x ^ 3) ∧ ¬ IsLocalExtr (fun x : ℝ => x ^ 3) 0 :=
  have k := kub_brez_ekstrema
  ⟨maks_iz hd h₁, min_iz hd h₂, isti_ni hd h₃, ⟨h₄ ▸ hd d, by ring⟩, kub_stacionarna.deriv, k.2.1, k.2.2.1, k.2.2.2.2, k.1⟩

/-- Pomožno: x⁵/5 − x³/3 ima odvod x⁴ − x² = x²(x² − 1) z ničlami −1 (+ v −), 0 (− na obeh straneh) in 1 (− v +).
pomozno -/
theorem p5 : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 5 / 5 - x ^ 3 / 3) ((fun x => x ^ 2 * (x ^ 2 - 1)) x) x) ∧
    PlusMinus (fun x : ℝ => x ^ 2 * (x ^ 2 - 1)) (-1) ∧ MinusPlus (fun x : ℝ => x ^ 2 * (x ^ 2 - 1)) 1 ∧
    IstiPredznak (fun x : ℝ => x ^ 2 * (x ^ 2 - 1)) 0 := by
  have q : ∀ x : ℝ, x ≠ 0 → 0 < x ^ 2 := fun x h => by positivity
  refine ⟨fun x => (((hasDerivAt_pow 5 x).div_const 5).sub ((hasDerivAt_pow 3 x).div_const 3)).congr_deriv
      (by push_cast; ring), ⟨1, one_pos, fun x hx => ?_, fun x hx => ?_⟩, ⟨1, one_pos, fun x hx => ?_, fun x hx => ?_⟩,
      1, one_pos, .inr ⟨fun x hx => ?_, fun x hx => ?_⟩⟩
  · exact mul_pos (q x (by linarith [hx.2])) (by nlinarith [hx.1, hx.2])
  · exact mul_neg_of_pos_of_neg (q x (by linarith [hx.2])) (by nlinarith [hx.1, hx.2])
  · exact mul_neg_of_pos_of_neg (q x (by linarith [hx.1])) (by nlinarith [hx.1, hx.2])
  · exact mul_pos (q x (by linarith [hx.1])) (by nlinarith [hx.1, hx.2])
  · exact mul_neg_of_pos_of_neg (q x hx.2.ne) (by nlinarith [hx.1, hx.2])
  · exact mul_neg_of_pos_of_neg (q x hx.1.ne') (by nlinarith [hx.1, hx.2])
example := ustno2 (d := 0) p5.1 p5.2.1 p5.2.2.1 p5.2.2.2 (by norm_num)

/-- Premisli (x³): f'(0) = 0, a f'(x) = 3x² ≥ 0, f ves čas narašča in v 0 nima ekstrema.
trditev: MAT-SS-4/uporaba-odvoda#kub-terasa
besedilo: »Pri $f(x) = x^3$ je $f'(0) = 0$, ekstrema pa ni, ker odvod ne zamenja predznaka.« -/
theorem kub_terasa :
    deriv (fun x : ℝ => x ^ 3) 0 = 0 ∧ StrictMono (fun x : ℝ => x ^ 3) ∧
    ¬ IsLocalMax (fun x : ℝ => x ^ 3) 0 ∧ ¬ IsLocalMin (fun x : ℝ => x ^ 3) 0 := by
  have hm : StrictMono (fun x : ℝ => x ^ 3) := Odd.strictMono_pow (by decide)
  refine ⟨by simp, hm, fun h => ?_, fun h => ?_⟩
  · obtain ⟨x, hx, hx0⟩ := (h.filter_mono (nhdsWithin_le_nhds (s := Ioi 0))).and
      self_mem_nhdsWithin |>.exists
    exact absurd (hm (show (0:ℝ) < x from hx0)) (not_lt.mpr hx)
  · obtain ⟨x, hx, hx0⟩ := (h.filter_mono (nhdsWithin_le_nhds (s := Iio 0))).and
      self_mem_nhdsWithin |>.exists
    exact absurd (hm (show x < (0:ℝ) from hx0)) (not_lt.mpr hx)

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: f(2) = 8 − 6 = 2.
trditev: MAT-SS-4/uporaba-odvoda#primer1-dotikalisce
besedilo: »Ordinata dotikališča: $f(2) = 8 - 6 = 2$, točka je $(2, 2)$.« -/
theorem primer1_dotikalisce : T1 2 = 8 - 6 ∧ (8:ℝ) - 6 = 2 := by norm_num [T1]

/-- Primer 1: f(2) = 8 − 6 = 2, f'(x) = 3x² − 3, f'(2) = 12 − 3 = 9, tangenta y = 2 + 9(x − 2) = 9x − 16.
trditev: MAT-SS-4/uporaba-odvoda#primer1
besedilo: »Odgovor: tangenta ima enačbo $y = 9x - 16$.« -/
theorem primer1 (x : ℝ) :
    (2:ℝ) ^ 3 - 3 * 2 = 8 - 6 ∧ (8:ℝ) - 6 = 2 ∧
    HasDerivAt (fun x : ℝ => x ^ 3 - 3 * x) (3 * x ^ 2 - 3) x ∧
    (3:ℝ) * 2 ^ 2 - 3 = 12 - 3 ∧ (12:ℝ) - 3 = 9 ∧ 2 + 9 * (x - 2) = 9 * x - 16 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, by norm_num, by ring⟩
  exact ((hasDerivAt_pow 3 x).sub ((hasDerivAt_id' x).const_mul 3)).congr_deriv (by push_cast; ring)

/-- Primer 1, korak 2: f'(x) = 3x² − 3 za vsak x.
trditev: MAT-SS-4/uporaba-odvoda#primer1-odvod
besedilo: »Odvajamo: $f'(x) = 3x^2 - 3$« -/
theorem primer1_odvod (x : ℝ) : deriv T1 x = 3 * x ^ 2 - 3 := (primer1 x).2.2.1.deriv

/-- Primer 1, korak 3: f'(2) = 12 − 3 = 9.
trditev: MAT-SS-4/uporaba-odvoda#primer1-koeficient
besedilo: »Smerni koeficient: $f'(2) = 12 - 3 = 9$.« -/
theorem primer1_koeficient : deriv T1 2 = 12 - 3 ∧ (12:ℝ) - 3 = 9 := by rw [primer1_odvod]; norm_num

/-- Primer 1, korak 4: y = 2 + 9(x − 2) = 9x − 16 je tangenta v a = 2 (in edina: k = 9, n = −16).
trditev: MAT-SS-4/uporaba-odvoda#primer1-tangenta
besedilo: »Vstavimo: $y = 2 + 9(x - 2) = 9x - 16$.« -/
theorem primer1_tangenta : (∀ x : ℝ, 2 + 9 * (x - 2) = 9 * x - 16) ∧ ∀ k n : ℝ, Tangenta T1 2 k n ↔ k = 9 ∧ n = -16 := by
  have h : HasDerivAt T1 9 2 := (primer1 2).2.2.1.congr_deriv (by norm_num)
  refine ⟨fun x => by ring, fun k n => ⟨fun ⟨a, b⟩ => ?_, ?_⟩⟩
  · have e := a.unique h
    subst e; norm_num [T1] at b; exact ⟨rfl, by linarith⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨h, by norm_num [T1]⟩

/-- Primer 2, obrazec: f' > 0 na D ⇒ narašča, f' < 0 na E ⇒ pada, menjava predznaka f' v a ⇒ ekstrem.
trditev: MAT-SS-4/uporaba-odvoda#formula2
besedilo: »$f'(x) > 0$: narašča, $f'(x) < 0$: pada; ekstrem, kjer $f'$ zamenja predznak« -/
theorem formula2 {f f' : ℝ → ℝ} {D E : Set ℝ} {a : ℝ} (hd : ∀ x, HasDerivAt f (f' x) x) (hD : Convex ℝ D)
    (hE : Convex ℝ E) (hp : ∀ x ∈ interior D, 0 < f' x) (hn : ∀ x ∈ interior E, f' x < 0)
    (hs : MinusPlus f' a ∨ PlusMinus f' a) : StrictMonoOn f D ∧ StrictAntiOn f E ∧ IsLocalExtr f a :=
  ⟨narasca hd hD hp, pada hd hE hn, (ponovitev_ekstrem hd hs).1⟩
example := formula2 kv.1 (convex_Ici 0) (convex_Iic 0) kv_p.1 kv_p.2 (.inl kv.2.2.2.1)

/-- Primer 2, korak 1: f'(x) = 3x² − 6x − 9 = 3(x + 1)(x − 3).
trditev: MAT-SS-4/uporaba-odvoda#primer2-odvod
besedilo: »$f'(x) = 3x^2 - 6x - 9 = 3(x + 1)(x - 3)$« -/
theorem primer2_odvod (x : ℝ) :
    HasDerivAt (fun x : ℝ => x ^ 3 - 3 * x ^ 2 - 9 * x + 2) (3 * x ^ 2 - 6 * x - 9) x ∧
    3 * x ^ 2 - 6 * x - 9 = 3 * (x + 1) * (x - 3) := by
  refine ⟨?_, by ring⟩
  exact ((((hasDerivAt_pow 3 x).sub ((hasDerivAt_pow 2 x).const_mul 3)).sub
    ((hasDerivAt_id' x).const_mul 9)).add_const 2).congr_deriv (by push_cast; ring)

/-- Primer 2, korak 2: stacionarni točki sta natanko −1 in 3.
trditev: MAT-SS-4/uporaba-odvoda#primer2-stacionarni
besedilo: »Stacionarni točki sta $x_1 = -1$ in $x_2 = 3$, ker je tam eden od faktorjev enak $0$.« -/
theorem primer2_stacionarni (x : ℝ) : 3 * (x + 1) * (x - 3) = 0 ↔ x = -1 ∨ x = 3 := by
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · rcases mul_eq_zero.mp h with h | h
      · norm_num at h
      · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- Primer 2, korak 3: testne točke f'(−2) = 15, f'(0) = −9, f'(4) = 15; f narašča na (−∞, −1) in
(3, ∞), pada na (−1, 3).
trditev: MAT-SS-4/uporaba-odvoda#primer2-monotonost
besedilo: »Odgovor: $f$ narašča na $(-\infty, -1)$ in $(3, \infty)$, pada na $(-1, 3)$« -/
theorem primer2_monotonost :
    (3:ℝ) * (-2) ^ 2 - 6 * (-2) - 9 = 15 ∧ (3:ℝ) * 0 ^ 2 - 6 * 0 - 9 = -9 ∧
    (3:ℝ) * 4 ^ 2 - 6 * 4 - 9 = 15 ∧
    StrictMonoOn (fun x : ℝ => x ^ 3 - 3 * x ^ 2 - 9 * x + 2) (Iio (-1)) ∧
    StrictAntiOn (fun x : ℝ => x ^ 3 - 3 * x ^ 2 - 9 * x + 2) (Ioo (-1) 3) ∧
    StrictMonoOn (fun x : ℝ => x ^ 3 - 3 * x ^ 2 - 9 * x + 2) (Ioi 3) := by
  have hd := fun x => (primer2_odvod x).1
  refine ⟨by norm_num, by norm_num, by norm_num, narasca hd (convex_Iio _) fun x hx => ?_,
    pada hd (convex_Ioo _ _) fun x hx => ?_, narasca hd (convex_Ioi _) fun x hx => ?_⟩
  · rw [interior_Iio] at hx; have : x < -1 := hx; nlinarith
  · rw [interior_Ioo] at hx; nlinarith [hx.1, hx.2]
  · rw [interior_Ioi] at hx; have : 3 < x := hx; nlinarith

/-- Primer 2, tabela: f'(−2) = 15 > 0, na (−∞, −1) f narašča.
trditev: MAT-SS-4/uporaba-odvoda#primer2-vrstica1
besedilo: »| $(-\infty, -1)$ | $15 > 0$ | narašča |« -/
theorem primer2_vrstica1 : deriv T2 (-2) = 15 ∧ (15:ℝ) > 0 ∧ StrictMonoOn T2 (Iio (-1)) := by
  rw [dv fun x => (primer2_odvod x).1]; exact ⟨by norm_num, by norm_num, primer2_monotonost.2.2.2.1⟩

/-- Primer 2, tabela: f'(0) = −9 < 0, na (−1, 3) f pada.
trditev: MAT-SS-4/uporaba-odvoda#primer2-vrstica2
besedilo: »| $(-1, 3)$ | $-9 < 0$ | pada |« -/
theorem primer2_vrstica2 : deriv T2 0 = -9 ∧ (-9:ℝ) < 0 ∧ StrictAntiOn T2 (Ioo (-1) 3) := by
  rw [dv fun x => (primer2_odvod x).1]; exact ⟨by norm_num, by norm_num, primer2_monotonost.2.2.2.2.1⟩

/-- Primer 2, tabela: f'(4) = 15 > 0, na (3, ∞) f narašča.
trditev: MAT-SS-4/uporaba-odvoda#primer2-vrstica3
besedilo: »| $(3, \infty)$ | $15 > 0$ | narašča |« -/
theorem primer2_vrstica3 : deriv T2 4 = 15 ∧ (15:ℝ) > 0 ∧ StrictMonoOn T2 (Ioi 3) := by
  rw [dv fun x => (primer2_odvod x).1]; exact ⟨by norm_num, by norm_num, primer2_monotonost.2.2.2.2.2⟩

/-- Primer 2, korak 4: v −1 gre f' iz + v −, lokalni maksimum f(−1) = −1 − 3 + 9 + 2 = 7.
trditev: MAT-SS-4/uporaba-odvoda#primer2-maksimum
besedilo: »Pri $-1$ se predznak zamenja iz $+$ v $-$: lokalni maksimum $f(-1) = -1 - 3 + 9 + 2 = 7$.« -/
theorem primer2_maksimum : PlusMinus (deriv T2) (-1) ∧ IsLocalMax T2 (-1) ∧ T2 (-1) = -1 - 3 + 9 + 2 ∧ (-1:ℝ) - 3 + 9 + 2 = 7 := by
  have h : PlusMinus (fun x : ℝ => 3 * x ^ 2 - 6 * x - 9) (-1) :=
    ⟨1, one_pos, fun x hx => by nlinarith [hx.1, hx.2], fun x hx => by nlinarith [hx.1, hx.2]⟩
  rw [dv fun x => (primer2_odvod x).1]
  exact ⟨h, maks_iz (fun x => (primer2_odvod x).1) h, by norm_num, by norm_num⟩

/-- Primer 2, korak 5: v 3 gre f' iz − v +, lokalni minimum f(3) = 27 − 27 − 27 + 2 = −25.
trditev: MAT-SS-4/uporaba-odvoda#primer2-minimum
besedilo: »Pri $3$ se zamenja iz $-$ v $+$: lokalni minimum $f(3) = 27 - 27 - 27 + 2 = -25$.« -/
theorem primer2_minimum : MinusPlus (deriv T2) 3 ∧ IsLocalMin T2 3 ∧ T2 3 = 27 - 27 - 27 + 2 ∧ (27:ℝ) - 27 - 27 + 2 = -25 := by
  have h : MinusPlus (fun x : ℝ => 3 * x ^ 2 - 6 * x - 9) 3 :=
    ⟨1, one_pos, fun x hx => by nlinarith [hx.1, hx.2], fun x hx => by nlinarith [hx.1, hx.2]⟩
  rw [dv fun x => (primer2_odvod x).1]
  exact ⟨h, min_iz (fun x => (primer2_odvod x).1) h, by norm_num, by norm_num⟩

/-- Primer 2, koraka 4–5: v −1 se predznak f' zamenja iz + v −, lokalni maksimum
f(−1) = −1 − 3 + 9 + 2 = 7; v 3 iz − v +, lokalni minimum f(3) = 27 − 27 − 27 + 2 = −25.
trditev: MAT-SS-4/uporaba-odvoda#primer2-ekstrema
besedilo: »lokalni maksimum je $T_1(-1, 7)$, lokalni minimum $T_2(3, -25)$.« -/
theorem primer2_ekstrema :
    IsLocalMax (fun x : ℝ => x ^ 3 - 3 * x ^ 2 - 9 * x + 2) (-1) ∧
    (-1:ℝ) ^ 3 - 3 * (-1) ^ 2 - 9 * (-1) + 2 = -1 - 3 + 9 + 2 ∧ (-1:ℝ) - 3 + 9 + 2 = 7 ∧
    IsLocalMin (fun x : ℝ => x ^ 3 - 3 * x ^ 2 - 9 * x + 2) 3 ∧
    (3:ℝ) ^ 3 - 3 * 3 ^ 2 - 9 * 3 + 2 = 27 - 27 - 27 + 2 ∧ (27:ℝ) - 27 - 27 + 2 = -25 := by
  have hd := fun x => (primer2_odvod x).1
  refine ⟨lokalni_maksimum hd (show (-2:ℝ) < -1 by norm_num) (show (-1:ℝ) < 0 by norm_num) ?_ ?_,
    by norm_num, by norm_num,
    lokalni_minimum hd (show (2:ℝ) < 3 by norm_num) (show (3:ℝ) < 4 by norm_num) ?_ ?_,
    by norm_num, by norm_num⟩
  · intro x hx; nlinarith [hx.1, hx.2]
  · intro x hx; nlinarith [hx.1, hx.2]
  · intro x hx; nlinarith [hx.1, hx.2]
  · intro x hx; nlinarith [hx.1, hx.2]

/-- Primer 3, koraka 1–2: D(c) = (c − 20)(600 − 10c) = −10c² + 800c − 12000; smiselne cene
c ≥ 20 in 600 − 10c ≥ 0, torej 20 ≤ c ≤ 60.
trditev: MAT-SS-4/uporaba-odvoda#primer3-funkcija
besedilo: »$D(c) = (c - 20)(600 - 10c) = -10c^2 + 800c - 12000$« -/
theorem primer3_funkcija (c : ℝ) :
    (c - 20) * (600 - 10 * c) = -10 * c ^ 2 + 800 * c - 12000 ∧
    (20 ≤ c ∧ 0 ≤ 600 - 10 * c ↔ 20 ≤ c ∧ c ≤ 60) := by
  refine ⟨by ring, ⟨fun ⟨h1, h2⟩ => ⟨h1, by linarith⟩, fun ⟨h1, h2⟩ => ⟨h1, by linarith⟩⟩⟩

/-- Primer 3, koraki 3–4: D'(c) = −20c + 800, D'(c) = 0 ⇔ c = 40; D'(30) = 200 > 0, D'(50) = −200 < 0.
trditev: MAT-SS-4/uporaba-odvoda#primer3-odvod
besedilo: »Predznak: $D'(30) = 200 > 0$, $D'(50) = -200 < 0$, zato je pri $40$ maksimum.« -/
theorem primer3_odvod (c : ℝ) :
    HasDerivAt (fun c : ℝ => -10 * c ^ 2 + 800 * c - 12000) (-20 * c + 800) c ∧
    (-20 * c + 800 = 0 ↔ c = 40) ∧ (-20:ℝ) * 30 + 800 = 200 ∧ (-20:ℝ) * 50 + 800 = -200 := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by subst h; norm_num⟩, by norm_num, by norm_num⟩
  exact ((((hasDerivAt_pow 2 c).const_mul (-10)).add ((hasDerivAt_id' c).const_mul 800)).sub_const
    12000).congr_deriv (by push_cast; ring)

/-- Pomožno: odvod dobička D(c) = (c − 20)(600 − 10c) je −20c + 800.
pomozno -/
theorem d3_odvod : deriv D3 = fun c => -20 * c + 800 := by
  have e : D3 = fun c => -10 * c ^ 2 + 800 * c - 12000 := funext fun c => (primer3_funkcija c).1
  rw [e]; exact dv fun c => (primer3_odvod c).1

/-- Primer 3, obrazec: dobiček je prihodek c(600 − 10c) minus nabava 20(600 − 10c), torej (c − 20)(600 − 10c); D'(c) = 0 ima natanko eno rešitev, c = 40.
trditev: MAT-SS-4/uporaba-odvoda#primer3-obrazec
besedilo: »$D(c) = (c - 20)(600 - 10c)$, nato $D'(c) = 0$« -/
theorem primer3_obrazec (c : ℝ) : c * (600 - 10 * c) - 20 * (600 - 10 * c) = (c - 20) * (600 - 10 * c) ∧
    D3 c = (c - 20) * (600 - 10 * c) ∧ (deriv D3 c = 0 ↔ c = 40) := by
  rw [d3_odvod]; exact ⟨by ring, rfl, (primer3_odvod c).2.1⟩

/-- Primer 3, korak 2: dobiček na kos je negativen natanko pri c < 20; 600 − 10c ≥ 0 ⇔ c ≤ 60; smiselno je 20 ≤ c ≤ 60.
trditev: MAT-SS-4/uporaba-odvoda#primer3-interval
besedilo: »Smiselne cene: $c \ge 20$ (sicer izguba na kos) in $600 - 10c \ge 0$, torej $c \le 60$.« -/
theorem primer3_interval (c : ℝ) : (c - 20 < 0 ↔ ¬ c ≥ 20) ∧ (600 - 10 * c ≥ 0 ↔ c ≤ 60) ∧ (c ≥ 20 ∧ 600 - 10 * c ≥ 0 ↔ c ∈ Icc (20:ℝ) 60) := by
  refine ⟨by rw [ge_iff_le, not_le, sub_neg], by constructor <;> intro h <;> linarith, ?_⟩
  exact ⟨fun h => ⟨h.1, by linarith [h.2]⟩, fun h => ⟨h.1, by linarith [h.2]⟩⟩

/-- Primer 3, korak 3: D'(c) = −20c + 800, ničla le pri c = 40.
trditev: MAT-SS-4/uporaba-odvoda#primer3-stacionarna
besedilo: »Odvod: $D'(c) = -20c + 800$; $D'(c) = 0$ pri $c = 40$.« -/
theorem primer3_stacionarna (c : ℝ) : deriv D3 c = -20 * c + 800 ∧ (deriv D3 c = 0 ↔ c = 40) := by
  rw [d3_odvod]; exact ⟨rfl, (primer3_odvod c).2.1⟩

/-- Primer 3, korak 5: na robovih je D(20) = D(60) = 0, manj kot D(40).
trditev: MAT-SS-4/uporaba-odvoda#primer3-robova
besedilo: »Na robovih je $D(20) = 0$ in $D(60) = 0$, kar je manj.« -/
theorem primer3_robova : D3 20 = 0 ∧ D3 60 = 0 ∧ D3 20 < D3 40 ∧ D3 60 < D3 40 := by norm_num [D3]

/-- Primer 3, korak 6: pri c = 40 proda 600 − 400 = 200 kosov, D(40) = 20 · 200 = 4000.
trditev: MAT-SS-4/uporaba-odvoda#primer3-vrednost
besedilo: »Pri $c = 40$ proda $600 - 400 = 200$ kosov, $D(40) = 20 \cdot 200 = 4000$.« -/
theorem primer3_vrednost : (fun c : ℝ => 600 - 10 * c) 40 = 600 - 400 ∧ (600:ℝ) - 400 = 200 ∧ D3 40 = 20 * 200 ∧
    (20:ℝ) * 200 = 4000 := by norm_num [D3]

/-- Primer 3, koraki 5–7: D(20) = 0, D(60) = 0; pri c = 40 proda 600 − 400 = 200 kosov in
D(40) = 20 · 200 = 4000; to je največji dobiček na [20, 60].
trditev: MAT-SS-4/uporaba-odvoda#primer3-maksimum
besedilo: »Odgovor: največji dobiček, $4000\,€$ na teden, doseže pri ceni $40\,€$.« -/
theorem primer3_maksimum :
    ((20:ℝ) - 20) * (600 - 10 * 20) = 0 ∧ ((60:ℝ) - 20) * (600 - 10 * 60) = 0 ∧
    (600:ℝ) - 10 * 40 = 600 - 400 ∧ (600:ℝ) - 400 = 200 ∧ ((40:ℝ) - 20) * 200 = 20 * 200 ∧
    (20:ℝ) * 200 = 4000 ∧ IsMaxOn (fun c : ℝ => (c - 20) * (600 - 10 * c)) (Icc 20 60) 40 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  intro c _
  show (c - 20) * (600 - 10 * c) ≤ (40 - 20) * (600 - 10 * 40)
  nlinarith [sq_nonneg (c - 40)]

/-- Primer 4, obrazec: prostornina kvadra (30 − 2x) × (30 − 2x) × x je x(30 − 2x)²; višina in stranica dna sta pozitivni natanko pri 0 < x < 15.
trditev: MAT-SS-4/uporaba-odvoda#primer4-obrazec
besedilo: »$V(x) = x\,(30 - 2x)^2$, $\ 0 < x < 15$« -/
theorem primer4_obrazec (x : ℝ) : (30 - 2 * x) * (30 - 2 * x) * x = V4 x ∧ (0 < x ∧ 0 < 30 - 2 * x ↔ 0 < x ∧ x < 15) := by
  refine ⟨by ring, ?_⟩
  constructor <;> rintro ⟨a, b⟩ <;> exact ⟨a, by linarith⟩

/-- Primer 4, korak 1: po izrezu dveh kvadratov s stranico x ostane od 30 stranica dna 30 − 2x; dno × višina je V(x).
trditev: MAT-SS-4/uporaba-odvoda#primer4-prostornina
besedilo: »Dno je kvadrat s stranico $30 - 2x$, višina je $x$, zato $V(x) = x(30 - 2x)^2$.« -/
theorem primer4_prostornina (x a : ℝ) : (x + a + x = 30 ↔ a = 30 - 2 * x) ∧ (30 - 2 * x) ^ 2 * x = V4 x := by
  refine ⟨?_, by ring⟩
  constructor <;> intro h <;> linarith

/-- Primer 4, koraka 1–2: V(x) = x(30 − 2x)², V'(x) = (30 − 2x)² + x · 2(30 − 2x) · (−2)
= (30 − 2x)² − 4x(30 − 2x) = (30 − 2x)(30 − 6x).
trditev: MAT-SS-4/uporaba-odvoda#primer4-odvod
besedilo: »Torej $V'(x) = (30 - 2x)^2 - 4x(30 - 2x)$; izpostavimo $(30 - 2x)$ in dobimo $V'(x) = (30 - 2x)(30 - 6x)$.« -/
theorem primer4_odvod (x : ℝ) :
    HasDerivAt (fun x : ℝ => x * (30 - 2 * x) ^ 2) ((30 - 2 * x) ^ 2 + x * (2 * (30 - 2 * x) * (-2))) x ∧
    (30 - 2 * x) ^ 2 + x * (2 * (30 - 2 * x) * (-2)) = (30 - 2 * x) ^ 2 - 4 * x * (30 - 2 * x) ∧
    (30 - 2 * x) ^ 2 - 4 * x * (30 - 2 * x) = (30 - 2 * x) * (30 - 6 * x) := by
  refine ⟨?_, by ring, by ring⟩
  have hin : HasDerivAt (fun x : ℝ => 30 - 2 * x) (-2) x :=
    ((hasDerivAt_id' x).const_mul 2).const_sub 30 |>.congr_deriv (by ring)
  exact ((hasDerivAt_id' x).mul (hin.pow 2)).congr_deriv (by simp only [Pi.pow_apply]; push_cast; ring)

/-- Primer 4, korak 2: odvod notranje funkcije 30 − 2x je −2, V'(x) = (30 − 2x)² + x · 2(30 − 2x) · (−2).
trditev: MAT-SS-4/uporaba-odvoda#primer4-produkt
besedilo: »Po pravilu za produkt: $V'(x) = (30 - 2x)^2 + x \cdot 2(30 - 2x) \cdot (-2)$, kjer je $(-2)$ odvod notranje funkcije po verižnem pravilu.« -/
theorem primer4_produkt (x : ℝ) : HasDerivAt (fun x : ℝ => 30 - 2 * x) (-2) x ∧ deriv V4 x = (30 - 2 * x) ^ 2 + x * (2 * (30 - 2 * x)) * (-2) := by
  refine ⟨((hasDerivAt_id' x).const_mul 2).const_sub 30 |>.congr_deriv (by ring), ?_⟩
  rw [(primer4_odvod x).1.deriv]; ring

/-- Primer 4, korak 3: znotraj (0, 15) je V'(x) = 0 le pri x = 5.
trditev: MAT-SS-4/uporaba-odvoda#primer4-stacionarna
besedilo: »Znotraj intervala je $V'(x) = 0$ le pri $x = 5$; $x = 15$ je rob, kjer škatle ni.« -/
theorem primer4_stacionarna (x : ℝ) (hx : x ∈ Ioo (0:ℝ) 15) :
    (30 - 2 * x) * (30 - 6 * x) = 0 ↔ x = 5 := by
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · linarith [hx.2]
    · linarith
  · rintro rfl; norm_num

/-- Predpostavke trditve `primer4_stacionarna` se dajo izpolniti. -/
example : (5:ℝ) ∈ Ioo (0:ℝ) 15 := by norm_num

/-- Predpostavke trditve `primer4_stacionarna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (5:ℝ) ∈ Ioo (0:ℝ) 15 := by norm_num
  primer4_stacionarna (hx := w)

/-- Primer 4, Premisli: V'(4) > 0, V'(6) < 0, torej maksimum; V(5) = 5 · 20² = 2000 cm³ (2 litra), največja
prostornina na (0, 15).
trditev: MAT-SS-4/uporaba-odvoda#primer4-maksimum
besedilo: »Za $x = 4$ sta oba faktorja pozitivna, $V' > 0$; za $x = 6$ je $30 - 6x < 0$, $V' < 0$. Predznak gre iz $+$ v $-$, torej maksimum. $V(5) = 5 \cdot 20^2 = 2000\,\mathrm{cm^3}$, to sta $2$ litra.« -/
theorem primer4_maksimum :
    (0:ℝ) < (30 - 2 * 4) * (30 - 6 * 4) ∧ (30 - 2 * 6) * (30 - 6 * 6) < (0:ℝ) ∧
    (5:ℝ) * (30 - 2 * 5) ^ 2 = 5 * 20 ^ 2 ∧ (5:ℝ) * 20 ^ 2 = 2000 ∧
    IsMaxOn (fun x : ℝ => x * (30 - 2 * x) ^ 2) (Ioo 0 15) 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  intro x hx
  have hx' : x ∈ Ioo (0:ℝ) 15 := hx
  show x * (30 - 2 * x) ^ 2 ≤ 5 * (30 - 2 * 5) ^ 2
  nlinarith [mul_nonneg (sq_nonneg (x - 5)) (show (0:ℝ) ≤ 20 - x by linarith [hx'.2])]

/-- Primer 5, korak 1: f' = 2x, g' = −2x, k₁ = f'(1) = 2, k₂ = g'(1) = −2.
trditev: MAT-SS-4/uporaba-odvoda#primer5-koeficienta
besedilo: »$f'(x) = 2x$ in $g'(x) = -2x$, zato $k_1 = f'(1) = 2$ in $k_2 = g'(1) = -2$.« -/
theorem primer5_koeficienta : (∀ x : ℝ, deriv (fun x : ℝ => x ^ 2) x = 2 * x) ∧
    (∀ x : ℝ, deriv (fun x : ℝ => 2 - x ^ 2) x = -2 * x) ∧ deriv (fun x : ℝ => x ^ 2) 1 = 2 ∧ deriv (fun x : ℝ => 2 - x ^ 2) 1 = -2 := by
  have g : ∀ x : ℝ, HasDerivAt (fun x : ℝ => 2 - x ^ 2) ((fun x => -2 * x) x) x := fun x =>
    ((hasDerivAt_pow 2 x).const_sub 2).congr_deriv (by push_cast; ring)
  rw [dv kv.1, dv g]; exact ⟨fun _ => rfl, fun _ => rfl, by norm_num, by norm_num⟩

/-- Primer 5, korak 2: k_n = −1/2; (x, y) je na normali na x² v (1, 1) natanko pri y = 1 − (x − 1)/2 = −x/2 + 3/2.
trditev: MAT-SS-4/uporaba-odvoda#primer5-normala
besedilo: »(a) $k_n = -\frac{1}{2}$, $y = 1 - \frac{1}{2}(x - 1) = -\frac{1}{2}x + \frac{3}{2}$.« -/
theorem primer5_normala (x y : ℝ) : -1 / deriv (fun x : ℝ => x ^ 2) 1 = -1 / 2 ∧
    ((x, y) ∈ NormalaTocke (fun x : ℝ => x ^ 2) 1 ↔ y = 1 - 1 / 2 * (x - 1)) ∧ 1 - 1 / 2 * (x - 1) = -(1 / 2) * x + 3 / 2 := by
  refine ⟨by rw [kv_1.1], ?_, by ring⟩
  rw [normala_premica (by rw [kv_1.1]; norm_num), kv_1.1]; norm_num

/-- Primer 5: f'(1) = 2, g'(1) = −2, T(1, 1) leži na obeh parabolah; normala k_n = −1/2,
y = 1 − 1/2 (x − 1) = −x/2 + 3/2; tan φ = |(−2 − 2)/(1 + 2 · (−2))| = 4/3.
trditev: MAT-SS-4/uporaba-odvoda#primer5
besedilo: »$\tan\varphi = \left|\frac{-2 - 2}{1 + 2 \cdot (-2)}\right| = \frac{4}{3}$« -/
theorem primer5 (x : ℝ) :
    HasDerivAt (fun x : ℝ => x ^ 2) 2 1 ∧ HasDerivAt (fun x : ℝ => 2 - x ^ 2) (-2) 1 ∧
    (1:ℝ) ^ 2 = 1 ∧ (2:ℝ) - 1 ^ 2 = 1 ∧ -(1:ℝ) / 2 = -1 / 2 ∧
    1 - 1 / 2 * (x - 1) = -x / 2 + 3 / 2 ∧ |((-2:ℝ) - 2) / (1 + 2 * (-2))| = 4 / 3 := by
  refine ⟨(hasDerivAt_pow 2 (1:ℝ)).congr_deriv (by norm_num),
    ((hasDerivAt_pow 2 (1:ℝ)).const_sub 2).congr_deriv (by norm_num), by norm_num, by norm_num,
    by norm_num, by ring, ?_⟩
  rw [show ((-2:ℝ) - 2) / (1 + 2 * (-2)) = 4 / 3 by norm_num, abs_of_pos (by norm_num)]

/-- Pomožno: x − x³/3 ≤ arctan x ≤ x − x³/3 + x⁵/5 za x ≥ 0.
pomozno -/
theorem arctan_meje {x : ℝ} (hx : 0 ≤ x) : x - x ^ 3 / 3 ≤ arctan x ∧ arctan x ≤ x - x ^ 3 / 3 + x ^ 5 / 5 := by
  have a : ∀ x : ℝ, HasDerivAt (fun x => arctan x - (x - x ^ 3 / 3)) (x ^ 4 / (1 + x ^ 2)) x := fun x =>
    ((hasDerivAt_arctan x).sub ((hasDerivAt_id' x).sub ((hasDerivAt_pow 3 x).div_const 3))).congr_deriv
      (by have : 1 + x ^ 2 ≠ 0 := by positivity
          push_cast; field_simp; ring)
  have b : ∀ x : ℝ, HasDerivAt (fun x => x - x ^ 3 / 3 + x ^ 5 / 5 - arctan x) (x ^ 6 / (1 + x ^ 2)) x := fun x =>
    ((((hasDerivAt_id' x).sub ((hasDerivAt_pow 3 x).div_const 3)).add ((hasDerivAt_pow 5 x).div_const 5)).sub
      (hasDerivAt_arctan x)).congr_deriv
      (by have : 1 + x ^ 2 ≠ 0 := by positivity
          push_cast; field_simp; ring)
  have ma := monotone_of_deriv_nonneg (fun x => (a x).differentiableAt) (fun x => by rw [(a x).deriv]; positivity) hx
  have mb := monotone_of_deriv_nonneg (fun x => (b x).differentiableAt) (fun x => by rw [(b x).deriv]; positivity) hx
  norm_num at ma mb
  exact ⟨by linarith, by linarith⟩

/-- Primer 5, odgovor: normala je y = −x/2 + 3/2; kot φ med parabolama v T(1, 1) ima tan φ = 4/3 in v stopinjah meri 53,13° (na dve decimalki) oziroma 53° 8' (na minuto).
trditev: MAT-SS-4/uporaba-odvoda#primer5-odgovor
besedilo: »Odgovor: normala je $y = -\frac{1}{2}x + \frac{3}{2}$, paraboli se sekata pod kotom $\varphi \approx 53{,}13^\circ$ ($53^\circ 8'$).« -/
theorem primer5_odgovor : (∀ x y : ℝ, (x, y) ∈ NormalaTocke (fun x : ℝ => x ^ 2) 1 ↔ y = -(1 / 2) * x + 3 / 2) ∧
    tan (kotKrivulj (fun x : ℝ => x ^ 2) (fun x : ℝ => 2 - x ^ 2) 1) = 4 / 3 ∧
    |kotKrivulj (fun x : ℝ => x ^ 2) (fun x : ℝ => 2 - x ^ 2) 1 * (180 / π) - 53.13| < 0.005 ∧
    |kotKrivulj (fun x : ℝ => x ^ 2) (fun x : ℝ => 2 - x ^ 2) 1 * (180 / π) - (53 + 8 / 60)| < 1 / 120 := by
  unfold kotKrivulj
  rw [primer5_koeficienta.2.2.1, primer5_koeficienta.2.2.2]; have t : tan (kotPremic 2 (-2)) = 4 / 3 := by
    rw [presecni_kot_formula 2 (-2) (by norm_num), show ((-2:ℝ) - 2) / (1 + 2 * -2) = 4 / 3 by norm_num, abs_of_pos (by norm_num)]
  obtain ⟨m0, m1, -⟩ := presecni_kot_meje 2 (-2); have e : kotPremic 2 (-2) = π / 4 + arctan (1 / 7) := by
    rw [← arctan_tan (by linarith [pi_pos]) (m1.2 (by norm_num)), t, ← arctan_one, arctan_add (by norm_num)]; norm_num
  have hp := pi_pos; have p1 := pi_gt_d6; have p2 := pi_lt_d6; obtain ⟨a, b⟩ := arctan_meje (show (0:ℝ) ≤ 1 / 7 by norm_num); norm_num at a b
  have s : kotPremic 2 (-2) * (180 / π) = 45 + 180 * arctan (1 / 7) / π := by rw [e]; field_simp; ring
  have l : 8.127 < 180 * arctan (1 / 7) / π := by rw [lt_div_iff₀ hp]; norm_num; linarith
  have u : 180 * arctan (1 / 7) / π < 8.132 := by rw [div_lt_iff₀ hp]; norm_num; linarith
  refine ⟨fun x y => by rw [← (primer5_normala x y).2.2]; exact (primer5_normala x y).2.1, t, ?_, ?_⟩ <;>
    rw [s, abs_lt] <;> constructor <;> linarith

/-- Pogoste napake 2 (na funkciji Primera 1, a = 2): y = f(2) + f'(x)(x − 2) ni premica (ni oblike kx + n), z vstavljenim številom f'(2) = 9 pa je premica in tangenta.
trditev: MAT-SS-4/uporaba-odvoda#napaka-funkcija
besedilo: »Kdor zapiše $y = f(a) + f'(x)(x - a)$, dobi krivuljo, ne premice. Smerni koeficient je *število* $f'(a)$: najprej odvajaj, nato vstavi $a$.« -/
theorem napaka_funkcija : (¬ ∃ k n : ℝ, ∀ x, T1 2 + deriv T1 x * (x - 2) = k * x + n) ∧
    (∀ x, T1 2 + deriv T1 2 * (x - 2) = 9 * x + (-16)) ∧ Tangenta T1 2 9 (-16) := by
  refine ⟨?_, fun x => ?_, (primer1_tangenta.2 _ _).2 ⟨rfl, rfl⟩⟩
  · rintro ⟨k, n, h⟩; have a := h 0; have b := h 1; have c := h 2; have d := h 3
    simp only [primer1_odvod] at a b c d; norm_num [T1] at a b c d; linarith
  · rw [primer1_koeficient.1, primer1_dotikalisce.1]; ring

/-- Pogoste napake 4: pri ceni 40 je dobiček D(40) = 4000 (ne 40), D'(40) pa je 0.
trditev: MAT-SS-4/uporaba-odvoda#napaka-abscisa
besedilo: »Ko najdeš ceno $c = 40$, jo vstavi v *funkcijo* $D$, ne v $D'$, ki tam da $0$.« -/
theorem napaka_abscisa : D3 40 = 4000 ∧ D3 40 ≠ 40 ∧ deriv D3 40 = 0 := by
  rw [(primer3_stacionarna 40).2.2 rfl]; norm_num [D3]

/-- Pogoste napake 3: prihodek je pri 1,40 € pozitiven (308 €), pa vseeno pada: R'(1,4) = −60 < 0.
trditev: MAT-SS-4/uporaba-odvoda#napaka-pozitivna
besedilo: »Prihodek je pri $1{,}40\,€$ pozitiven, pa vseeno pada.« -/
theorem napaka_pozitivna : (0:ℝ) < 500 * 1.4 - 200 * 1.4 ^ 2 ∧ (500:ℝ) - 400 * 1.4 = -60 := by
  norm_num

/-! ## Za maturo -/

/-- Naloga 1, korak 1: tangenta y = kx + n v točki z absciso a je vzporedna s premico y = 2x − 1 (navpična razdalja med njima je stalna) natanko tedaj, ko je f'(a) = 2.
trditev: MAT-SS-4/uporaba-odvoda#matura1-pogoj
besedilo: »Vzporedni premici imata enaka smerna koeficienta, zato mora veljati $f'(x) = 2$.« -/
theorem matura1_pogoj {a k n : ℝ} (h : Tangenta N1 a k n) : (∃ c, ∀ x : ℝ, (k * x + n) - (2 * x - 1) = c) ↔ deriv N1 a = 2 := by
  rw [h.1.deriv]
  constructor
  · rintro ⟨c, e⟩; linarith [e 0, e 1]
  · rintro rfl; exact ⟨n + 1, fun x => by ring⟩

/-- Naloga 1: f'(x) = 2x − 4, 2x − 4 = 2 ⇔ x = 3, f(3) = 9 − 12 + 5 = 2, tangenta y = 2 + 2(x − 3) = 2x − 4.
trditev: MAT-SS-4/uporaba-odvoda#matura1
besedilo: »Odgovor: tangenta v točki $T(3, 2)$ je vzporedna z dano premico, njena enačba je $y = 2x - 4$.« -/
theorem matura1 (x : ℝ) :
    HasDerivAt (fun x : ℝ => x ^ 2 - 4 * x + 5) (2 * x - 4) x ∧ (2 * x - 4 = 2 ↔ x = 3) ∧
    (3:ℝ) ^ 2 - 4 * 3 + 5 = 9 - 12 + 5 ∧ (9:ℝ) - 12 + 5 = 2 ∧ 2 + 2 * (x - 3) = 2 * x - 4 := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by subst h; norm_num⟩, by norm_num, by norm_num, by ring⟩
  exact (((hasDerivAt_pow 2 x).sub ((hasDerivAt_id' x).const_mul 4)).add_const 5).congr_deriv
    (by push_cast; ring)

/-- Predpostavke trditve `matura1_pogoj` se dajo izpolniti (a = 3, y = 2x − 4). -/
example := matura1_pogoj (a := 3) (k := 2) (n := -4) ⟨(matura1 3).1.congr_deriv (by norm_num), by norm_num [N1]⟩

/-- Naloga 1, korak 2: f'(x) = 2x − 4 = 2 ⇔ x = 3, f(3) = 9 − 12 + 5 = 2.
trditev: MAT-SS-4/uporaba-odvoda#matura1-tocka
besedilo: »$f'(x) = 2x - 4$, iz $2x - 4 = 2$ sledi $x = 3$. Ordinata: $f(3) = 9 - 12 + 5 = 2$, dotikališče je $T(3, 2)$.« -/
theorem matura1_tocka (x : ℝ) : deriv N1 x = 2 * x - 4 ∧ (2 * x - 4 = 2 ↔ x = 3) ∧ (deriv N1 x = 2 ↔ x = 3) ∧
    N1 3 = 9 - 12 + 5 ∧ (9:ℝ) - 12 + 5 = 2 := by
  rw [(matura1 x).1.deriv]; exact ⟨rfl, (matura1 x).2.1, (matura1 x).2.1, by norm_num [N1], by norm_num⟩

/-- Naloga 1, korak 3: y = 2 + 2(x − 3) = 2x − 4 je tangenta v x = 3.
trditev: MAT-SS-4/uporaba-odvoda#matura1-tangenta
besedilo: »Tangenta: $y = 2 + 2(x - 3) = 2x - 4$.« -/
theorem matura1_tangenta : (∀ x : ℝ, 2 + 2 * (x - 3) = 2 * x - 4) ∧ Tangenta N1 3 2 (-4) :=
  ⟨fun x => by ring, (matura1 3).1.congr_deriv (by norm_num), by norm_num [N1]⟩

/-- Naloga 2 a): f(x) = x(x² − 6x + 9) = x(x − 3)², ničli sta 0 in 3.
trditev: MAT-SS-4/uporaba-odvoda#matura2a
besedilo: »a) Ničli sta $x_1 = 0$ (enostavna) in $x_2 = 3$« -/
theorem matura2a (x : ℝ) :
    x ^ 3 - 6 * x ^ 2 + 9 * x = x * (x ^ 2 - 6 * x + 9) ∧ x * (x ^ 2 - 6 * x + 9) = x * (x - 3) ^ 2 ∧
    (x * (x - 3) ^ 2 = 0 ↔ x = 0 ∨ x = 3) := by
  refine ⟨by ring, by ring, ⟨fun h => ?_, ?_⟩⟩
  · rcases mul_eq_zero.mp h with h | h
    · left; exact h
    · right; have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- Naloga 2 a), korak 1: razcep x³ − 6x² + 9x = x(x² − 6x + 9) = x(x − 3)² za vsak x.
trditev: MAT-SS-4/uporaba-odvoda#matura2-razcep
besedilo: »a) $f(x) = x(x^2 - 6x + 9) = x(x - 3)^2$.« -/
theorem matura2_razcep (x : ℝ) : N2 x = x * (x ^ 2 - 6 * x + 9) ∧ x * (x ^ 2 - 6 * x + 9) = x * (x - 3) ^ 2 :=
  ⟨(matura2a x).1, (matura2a x).2.1⟩

/-- Naloga 2 b): f'(x) = 3x² − 12x + 9 = 3(x − 1)(x − 3), stacionarni točki 1 in 3; f'(0) = 9, f'(2) = −3,
f'(4) = 9; f' < 0 natanko na (1, 3).
trditev: MAT-SS-4/uporaba-odvoda#matura2b-odvod
besedilo: »b) $f'(x) = 3x^2 - 12x + 9 = 3(x - 1)(x - 3)$, stacionarni točki sta $x = 1$ in $x = 3$.« -/
theorem matura2b_odvod (x : ℝ) :
    HasDerivAt (fun x : ℝ => x ^ 3 - 6 * x ^ 2 + 9 * x) (3 * x ^ 2 - 12 * x + 9) x ∧
    3 * x ^ 2 - 12 * x + 9 = 3 * (x - 1) * (x - 3) ∧
    (3 * x ^ 2 - 12 * x + 9 = 0 ↔ x = 1 ∨ x = 3) ∧ (3 * x ^ 2 - 12 * x + 9 < 0 ↔ 1 < x ∧ x < 3) ∧
    (3:ℝ) * 0 ^ 2 - 12 * 0 + 9 = 9 ∧ (3:ℝ) * 2 ^ 2 - 12 * 2 + 9 = -3 ∧ (3:ℝ) * 4 ^ 2 - 12 * 4 + 9 = 9 := by
  refine ⟨?_, by ring, ⟨fun h => ?_, ?_⟩, ⟨fun h => ?_, fun h => by nlinarith [h.1, h.2]⟩,
    by norm_num, by norm_num, by norm_num⟩
  · exact (((hasDerivAt_pow 3 x).sub ((hasDerivAt_pow 2 x).const_mul 6)).add
      ((hasDerivAt_id' x).const_mul 9)).congr_deriv (by push_cast; ring)
  · have : (x - 1) * (x - 3) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num
  · by_contra hc
    rcases not_and_or.mp hc with h1 | h1
    · nlinarith [not_lt.mp h1]
    · nlinarith [not_lt.mp h1]

/-- Naloga 2 b): f narašča na (−∞, 1) in (3, ∞), pada na (1, 3); lokalni maksimum f(1) = 1 − 6 + 9 = 4,
lokalni minimum f(3) = 0.
trditev: MAT-SS-4/uporaba-odvoda#matura2b-ekstremi
besedilo: »$f$ narašča na $(-\infty, 1)$ in $(3, \infty)$, pada na $(1, 3)$; lokalni maksimum je $T_1(1, 4)$, lokalni minimum $T_2(3, 0)$.« -/
theorem matura2b_ekstremi :
    StrictMonoOn (fun x : ℝ => x ^ 3 - 6 * x ^ 2 + 9 * x) (Iio 1) ∧
    StrictAntiOn (fun x : ℝ => x ^ 3 - 6 * x ^ 2 + 9 * x) (Ioo 1 3) ∧
    StrictMonoOn (fun x : ℝ => x ^ 3 - 6 * x ^ 2 + 9 * x) (Ioi 3) ∧
    IsLocalMax (fun x : ℝ => x ^ 3 - 6 * x ^ 2 + 9 * x) 1 ∧ (1:ℝ) ^ 3 - 6 * 1 ^ 2 + 9 * 1 = 1 - 6 + 9 ∧
    (1:ℝ) - 6 + 9 = 4 ∧ IsLocalMin (fun x : ℝ => x ^ 3 - 6 * x ^ 2 + 9 * x) 3 ∧
    (3:ℝ) ^ 3 - 6 * 3 ^ 2 + 9 * 3 = 0 := by
  have hd := fun x => (matura2b_odvod x).1
  refine ⟨narasca hd (convex_Iio _) fun x hx => ?_, pada hd (convex_Ioo _ _) fun x hx => ?_,
    narasca hd (convex_Ioi _) fun x hx => ?_,
    lokalni_maksimum hd (show (0:ℝ) < 1 by norm_num) (show (1:ℝ) < 2 by norm_num) ?_ ?_, by norm_num,
    by norm_num, lokalni_minimum hd (show (2:ℝ) < 3 by norm_num) (show (3:ℝ) < 4 by norm_num) ?_ ?_,
    by norm_num⟩
  · rw [interior_Iio] at hx; have : x < 1 := hx; nlinarith
  · rw [interior_Ioo] at hx; nlinarith [hx.1, hx.2]
  · rw [interior_Ioi] at hx; have : 3 < x := hx; nlinarith
  all_goals intro x hx; nlinarith [hx.1, hx.2]

/-- Naloga 2 b), korak 4: f'(0) = 9 > 0, f'(2) = −3 < 0, f'(4) = 9 > 0; f narašča na (−∞, 1) in (3, ∞), pada na (1, 3).
trditev: MAT-SS-4/uporaba-odvoda#matura2-predznak
besedilo: »b) Predznak odvoda: $f'(0) = 9 > 0$, $f'(2) = -3 < 0$, $f'(4) = 9 > 0$. Funkcija narašča na $(-\infty, 1)$ in na $(3, \infty)$, pada na $(1, 3)$.« -/
theorem matura2_predznak : deriv N2 0 = 9 ∧ (9:ℝ) > 0 ∧ deriv N2 2 = -3 ∧ (-3:ℝ) < 0 ∧ deriv N2 4 = 9 ∧
    StrictMonoOn N2 (Iio 1) ∧ StrictMonoOn N2 (Ioi 3) ∧ StrictAntiOn N2 (Ioo 1 3) := by
  have m := matura2b_ekstremi; rw [dv fun x => (matura2b_odvod x).1]
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, m.1, m.2.2.1, m.2.1⟩

/-- Naloga 2 b), korak 5: v 1 gre f' iz + v −, lokalni maksimum f(1) = 1 − 6 + 9 = 4; v 3 iz − v +, lokalni minimum f(3) = 0.
trditev: MAT-SS-4/uporaba-odvoda#matura2-ekstrema
besedilo: »b) V $x = 1$ se predznak $f'$ zamenja iz $+$ v $-$: lokalni maksimum $f(1) = 1 - 6 + 9 = 4$. V $x = 3$ se zamenja iz $-$ v $+$: lokalni minimum $f(3) = 0$.« -/
theorem matura2_ekstrema : PlusMinus (deriv N2) 1 ∧ IsLocalMax N2 1 ∧ N2 1 = 1 - 6 + 9 ∧ (1:ℝ) - 6 + 9 = 4 ∧
    MinusPlus (deriv N2) 3 ∧ IsLocalMin N2 3 ∧ N2 3 = 0 := by
  have m := matura2b_ekstremi; rw [dv fun x => (matura2b_odvod x).1]
  exact ⟨⟨1, one_pos, fun x hx => by nlinarith [hx.1, hx.2], fun x hx => by nlinarith [hx.1, hx.2]⟩, m.2.2.2.1,
    by norm_num [N2], by norm_num, ⟨1, one_pos, fun x hx => by nlinarith [hx.1, hx.2], fun x hx => by nlinarith [hx.1, hx.2]⟩,
    m.2.2.2.2.2.2.1, by norm_num [N2]⟩

/-- Naloga 2 c), oporne točke (RACUN): f(−1) = −16 in f(4) = 4.
trditev: MAT-SS-4/uporaba-odvoda#matura2c
besedilo: »Za oporo: $f(-1) = -16$ in $f(4) = 4$.« -/
theorem matura2c :
    (-1:ℝ) ^ 3 - 6 * (-1) ^ 2 + 9 * (-1) = -16 ∧ (4:ℝ) ^ 3 - 6 * 4 ^ 2 + 9 * 4 = 4 := by norm_num

/-- Naloga 3 a), korak 1: prostornina 2 dm³ da πr²h = 2 ⇔ h = 2/(πr²) (r > 0).
trditev: MAT-SS-4/uporaba-odvoda#matura3-visina-izraz
besedilo: »$\pi r^2 h = 2$ in $h = \dfrac{2}{\pi r^2}$.« -/
theorem matura3_visina_izraz (r h : ℝ) (hr : 0 < r) : π * r ^ 2 * h = 2 ↔ h = 2 / (π * r ^ 2) := by
  rw [eq_div_iff (by positivity : π * r ^ 2 ≠ 0), mul_comm]
example := matura3_visina_izraz 1 1 one_pos

/-- Naloga 3 a), korak 2: ploščina kroga s polmerom r je πr², razvitega plašča (pravokotnik 2πr × h) 2πrh; stroški 0,6 · dno + 0,3 · plašč so 0,6 · πr² + 0,3 · 2πrh.
trditev: MAT-SS-4/uporaba-odvoda#matura3-stroski
besedilo: »a) Ploščina dna je $\pi r^2$, ploščina plašča $2\pi r h$. Stroški so $C = 0{,}6 \cdot \pi r^2 + 0{,}3 \cdot 2\pi r h$.« -/
theorem matura3_stroski (r h : ℝ) (hr : 0 < r) (hh : 0 < h) :
    (MeasureTheory.volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r)).toReal = π * r ^ 2 ∧
    (MeasureTheory.volume (Icc 0 (2 * π * r) ×ˢ Icc 0 h)).toReal = 2 * π * r * h ∧
    0.6 * (MeasureTheory.volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r)).toReal +
      0.3 * (MeasureTheory.volume (Icc 0 (2 * π * r) ×ˢ Icc 0 h)).toReal = 0.6 * (π * r ^ 2) + 0.3 * (2 * π * r * h) := by
  have a : (MeasureTheory.volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r)).toReal = π * r ^ 2 := by
    rw [EuclideanSpace.volume_ball_fin_two]
    simp [ENNReal.toReal_mul, ENNReal.toReal_ofReal hr.le, pi_pos.le, mul_comm]
  have b : (MeasureTheory.volume (Icc 0 (2 * π * r) ×ˢ Icc 0 h)).toReal = 2 * π * r * h := by
    rw [MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, Real.volume_Icc, Real.volume_Icc,
      ENNReal.toReal_mul, ENNReal.toReal_ofReal (by rw [sub_zero]; positivity), ENNReal.toReal_ofReal (by linarith)]
    ring
  exact ⟨a, b, by rw [a, b]⟩
example := matura3_stroski 1 1 one_pos one_pos

/-- Naloga 3 a): iz πr²h = 2 sledi h = 2/(πr²); stroški C = 0,6 · πr² + 0,3 · 2πrh, z vstavljenim h
0,3 · 2πr · 2/(πr²) = 1,2/r, torej C(r) = 0,6πr² + 1,2/r (r > 0).
trditev: MAT-SS-4/uporaba-odvoda#matura3a
besedilo: »a) Vstavimo $h$: $0{,}3 \cdot 2\pi r \cdot \dfrac{2}{\pi r^2} = \dfrac{1{,}2}{r}$, torej $C(r) = 0{,}6\pi r^2 + \dfrac{1{,}2}{r}$.« -/
theorem matura3a (r h : ℝ) (hr : 0 < r) :
    (π * r ^ 2 * h = 2 ↔ h = 2 / (π * r ^ 2)) ∧ 0.3 * (2 * π * r) * (2 / (π * r ^ 2)) = 1.2 / r ∧
    0.6 * (π * r ^ 2) + 0.3 * (2 * π * r) * (2 / (π * r ^ 2)) = 0.6 * π * r ^ 2 + 1.2 / r := by
  have hp : 0 < π * r ^ 2 := by positivity
  refine ⟨⟨fun e => by field_simp; linarith, fun e => by rw [e]; field_simp⟩, ?_, ?_⟩
  · field_simp; ring
  · field_simp; ring

/-- Predpostavke trditve `matura3a` se dajo izpolniti. -/
example : (0:ℝ) < 1 := one_pos

/-- Predpostavke trditve `matura3a` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 1 := one_pos
  matura3a (hr := w)

/-- Naloga 3 b): C'(r) = 1,2πr − 1,2/r² (r > 0).
trditev: MAT-SS-4/uporaba-odvoda#matura3b-odvod
besedilo: »b) $C'(r) = 1{,}2\pi r - \dfrac{1{,}2}{r^2}$.« -/
theorem matura3b_odvod (r : ℝ) (hr : 0 < r) :
    HasDerivAt (fun r : ℝ => 0.6 * π * r ^ 2 + 1.2 / r) (1.2 * π * r - 1.2 / r ^ 2) r := by
  have h1 := (hasDerivAt_pow 2 r).const_mul (0.6 * π)
  have h2 := (hasDerivAt_const r (1.2:ℝ)).div (hasDerivAt_id' r) hr.ne'
  exact (h1.add h2).congr_deriv (by field_simp; ring)

/-- Predpostavke trditve `matura3b_odvod` se dajo izpolniti. -/
example : (0:ℝ) < 1 := one_pos

/-- Predpostavke trditve `matura3b_odvod` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 1 := one_pos
  matura3b_odvod (hr := w)

/-- Naloga 3 b): C'(r) = 0 ⇔ 1,2πr³ = 1,2 ⇔ r³ = 1/π (r > 0).
trditev: MAT-SS-4/uporaba-odvoda#matura3b-stacionarna
besedilo: »b) $C'(r) = 0$ da $1{,}2\pi r^3 = 1{,}2$, torej $r^3 = \dfrac{1}{\pi}$« -/
theorem matura3b_stacionarna (r : ℝ) (hr : 0 < r) :
    (1.2 * π * r - 1.2 / r ^ 2 = 0 ↔ 1.2 * π * r ^ 3 = 1.2) ∧ (1.2 * π * r ^ 3 = 1.2 ↔ r ^ 3 = 1 / π) := by
  have hp := pi_pos
  constructor
  · constructor
    · intro h; field_simp at h; nlinarith
    · intro h; field_simp; nlinarith
  · constructor
    · intro h; field_simp; nlinarith
    · intro h; field_simp at h; nlinarith

/-- Predpostavke trditve `matura3b_stacionarna` se dajo izpolniti. -/
example : (0:ℝ) < 1 := one_pos

/-- Predpostavke trditve `matura3b_stacionarna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 1 := one_pos
  matura3b_stacionarna (hr := w)

/-- Naloga 3 b): r₀ = ∛(1/π) obstaja (r₀ > 0, πr₀³ = 1).
trditev: MAT-SS-4/uporaba-odvoda#matura3b-r0
besedilo: »torej $r^3 = \dfrac{1}{\pi}$ in $r = \sqrt[3]{\dfrac{1}{\pi}} \doteq 0{,}68278\,\mathrm{dm}$.« -/
theorem matura3b_r0 : 0 < (1 / π) ^ ((1:ℝ) / 3) ∧ π * ((1 / π) ^ ((1:ℝ) / 3)) ^ 3 = 1 := by
  have hp := pi_pos
  refine ⟨by positivity, ?_⟩
  rw [← rpow_natCast, ← rpow_mul (by positivity)]
  norm_num

/-- Naloga 3 b): pri r₀ (πr₀³ = 1) so stroški najmanjši na (0, ∞): za manjši r je C' < 0, za večji C' > 0,
C(r) ≥ C(r₀) za vsak r > 0.
trditev: MAT-SS-4/uporaba-odvoda#matura3b-minimum
besedilo: »b) Za manjši $r$ je $\pi r^3 < 1$ in $C'(r) < 0$, za večji $r$ je $C'(r) > 0$: stroški najprej padajo, nato naraščajo, zato je to minimum. Ker gredo stroški pri $r \to 0$ in pri $r \to \infty$ čez vse meje, je to tudi najmanjša vrednost na $(0, \infty)$.« -/
theorem matura3b_minimum (r₀ : ℝ) (h0 : 0 < r₀) (hπ : π * r₀ ^ 3 = 1) :
    (∀ r, 0 < r → r < r₀ → 1.2 * π * r - 1.2 / r ^ 2 < 0) ∧
    (∀ r, r₀ < r → 0 < 1.2 * π * r - 1.2 / r ^ 2) ∧
    IsMinOn (fun r : ℝ => 0.6 * π * r ^ 2 + 1.2 / r) (Ioi 0) r₀ := by
  have hp := pi_pos
  have key : ∀ r, 0 < r → 1.2 * π * r - 1.2 / r ^ 2 = 1.2 * (π * r ^ 3 - π * r₀ ^ 3) / r ^ 2 := by
    intro r hr; rw [hπ]; field_simp
  refine ⟨fun r hr hlt => ?_, fun r hlt => ?_, fun r hr => ?_⟩
  · rw [key r hr]
    have : r ^ 3 < r₀ ^ 3 := by gcongr
    apply div_neg_of_neg_of_pos _ (by positivity)
    nlinarith
  · have hr : 0 < r := h0.trans hlt
    rw [key r hr]
    have : r₀ ^ 3 < r ^ 3 := by gcongr
    apply div_pos _ (by positivity)
    nlinarith
  · have hr' : 0 < r := hr
    show 0.6 * π * r₀ ^ 2 + 1.2 / r₀ ≤ 0.6 * π * r ^ 2 + 1.2 / r
    have e1 : 0.6 * π * r₀ ^ 2 + 1.2 / r₀ = 1.8 * π * r₀ ^ 2 := by
      field_simp; nlinarith
    rw [e1, ← sub_nonneg]
    have : 0.6 * π * r ^ 2 + 1.2 / r - 1.8 * π * r₀ ^ 2 =
        0.6 * π * (r - r₀) ^ 2 * (r + 2 * r₀) / r := by
      field_simp; nlinarith
    rw [this]; positivity

/-- Predpostavke trditve `matura3b_minimum` so izpolnljive (r₀ = ∛(1/π)). Trditev: `matura3_stevila`. -/
example : ∃ r₀ : ℝ, 0 < r₀ ∧ π * r₀ ^ 3 = 1 := ⟨_, matura3b_r0⟩

/-- Predpostavke trditve `matura3b_minimum` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ r₀ : ℝ, 0 < r₀ ∧ π * r₀ ^ 3 = 1 := ⟨_, matura3b_r0⟩
  (fun _ => trivial) (matura3b_minimum (r₀ := w.choose) (h0 := w.choose_spec.1) (hπ := w.choose_spec.2))

/-- Naloga 3 b), c): r₀ ≐ 0,68278 dm (na milimeter 0,683 dm ≐ 6,8 cm); višina h = 2/(πr₀²) = 2r₀ ≐ 1,3656 dm
(13,7 cm); stroški 0,6πr₀² ≐ 0,8788, 1,2/r₀ ≐ 1,7575, C(r₀) ≐ 2,6363 ≐ 2,64 €.
trditev: MAT-SS-4/uporaba-odvoda#matura3-stevila
besedilo: »Odgovor: stroški so najmanjši pri polmeru dna $6{,}8\,\mathrm{cm}$ in višini $13{,}7\,\mathrm{cm}$ in znašajo približno $2{,}64\,€$ na posodo« -/
theorem matura3_stevila (r₀ : ℝ) (h0 : 0 < r₀) (hπ : π * r₀ ^ 3 = 1) :
    (0.682775 < r₀ ∧ r₀ < 0.682785) ∧ 2 / (π * r₀ ^ 2) = 2 * r₀ ∧
    (1.36555 < 2 * r₀ ∧ 2 * r₀ < 1.36565) ∧
    (0.87875 < 0.6 * π * r₀ ^ 2 ∧ 0.6 * π * r₀ ^ 2 < 0.87885) ∧
    (1.75745 < 1.2 / r₀ ∧ 1.2 / r₀ < 1.75755) ∧
    (2.63625 < 0.6 * π * r₀ ^ 2 + 1.2 / r₀ ∧ 0.6 * π * r₀ ^ 2 + 1.2 / r₀ < 2.63635) := by
  have p1 := pi_gt_d6
  have p2 := pi_lt_d6
  have hlo : 0.682775 < r₀ := by
    by_contra h; rw [not_lt] at h
    have : r₀ ^ 3 ≤ 0.682775 ^ 3 := by gcongr
    nlinarith
  have hhi : r₀ < 0.682785 := by
    by_contra h; rw [not_lt] at h
    have : 0.682785 ^ 3 ≤ r₀ ^ 3 := by gcongr
    nlinarith
  have hpr : π * r₀ ^ 2 = 1 / r₀ := by field_simp; linarith
  have e6 : 0.6 * π * r₀ ^ 2 = 0.6 / r₀ := by rw [mul_assoc, hpr]; ring
  refine ⟨⟨hlo, hhi⟩, by rw [hpr]; field_simp, ⟨by linarith, by linarith⟩, ?_, ?_, ?_⟩
  · rw [e6]; constructor
    · rw [lt_div_iff₀ h0]; nlinarith
    · rw [div_lt_iff₀ h0]; nlinarith
  · constructor
    · rw [lt_div_iff₀ h0]; nlinarith
    · rw [div_lt_iff₀ h0]; nlinarith
  · rw [e6, ← add_div]; constructor
    · rw [lt_div_iff₀ h0]; nlinarith
    · rw [div_lt_iff₀ h0]; nlinarith

/-- Predpostavke trditve `matura3_stevila` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ r₀ : ℝ, 0 < r₀ ∧ π * r₀ ^ 3 = 1 := ⟨_, matura3b_r0⟩
  (fun _ => trivial) (matura3_stevila (r₀ := w.choose) (h0 := w.choose_spec.1) (hπ := w.choose_spec.2))

/-- Naloga 3 c), korak 8: za zaokroženi r = 0,68278 je 2/(πr²) ≐ 1,3656 dm ≐ 13,7 cm (tudi za natančni r₀).
trditev: MAT-SS-4/uporaba-odvoda#matura3-visina
besedilo: »c) $h = \dfrac{2}{\pi r^2} \doteq \dfrac{2}{\pi \cdot 0{,}68278^2} \doteq 1{,}3656\,\mathrm{dm} \doteq 13{,}7\,\mathrm{cm}$.« -/
theorem matura3_visina (r₀ : ℝ) (h0 : 0 < r₀) (hπ : π * r₀ ^ 3 = 1) :
    |2 / (π * r₀ ^ 2) - 1.3656| < 0.00005 ∧ |2 / (π * r₀ ^ 2) - 2 / (π * 0.68278 ^ 2)| < 0.00005 ∧
    |2 / (π * 0.68278 ^ 2) - 1.3656| < 0.00005 ∧ |10 * (2 / (π * r₀ ^ 2)) - 13.7| < 0.05 := by
  obtain ⟨⟨a, b⟩, e, ⟨c, d⟩, -⟩ := matura3_stevila r₀ h0 hπ; have p1 := pi_gt_d6; have p2 := pi_lt_d6; have hp : 0 < π * 0.68278 ^ 2 := by positivity
  have l : 1.36558 < 2 / (π * 0.68278 ^ 2) := by rw [lt_div_iff₀ hp]; norm_num; linarith
  have u : 2 / (π * 0.68278 ^ 2) < 1.36559 := by rw [div_lt_iff₀ hp]; norm_num; linarith
  rw [e]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Naloga 3 c), korak 9: C(0,68278) = 0,6π · 0,68278² + 1,2/0,68278 ≐ 2,6363, približno 2,64.
trditev: MAT-SS-4/uporaba-odvoda#matura3-znesek
besedilo: »c) $C(0{,}68278) \doteq 2{,}6363$, torej približno $2{,}64\,€$.« -/
theorem matura3_znesek : |0.6 * π * 0.68278 ^ 2 + 1.2 / 0.68278 - 2.6363| < 0.00005 ∧ |0.6 * π * 0.68278 ^ 2 + 1.2 / 0.68278 - 2.64| < 0.005 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  constructor <;> rw [abs_lt] <;> constructor <;> norm_num <;> linarith

/-- Naloga 3 c): pri πr³ = 1 je h = 2/(πr²) = 2r³/r² = 2r, višina je enaka premeru dna.
trditev: MAT-SS-4/uporaba-odvoda#matura3c-premer
besedilo: »c) Če je $\pi r^3 = 1$, je $h = \dfrac{2}{\pi r^2} = \dfrac{2r^3}{r^2} = 2r$: višina je enaka premeru dna.« -/
theorem matura3c_premer (r : ℝ) (hr : 0 < r) (hπ : π * r ^ 3 = 1) :
    2 / (π * r ^ 2) = 2 * r ^ 3 / r ^ 2 ∧ 2 * r ^ 3 / r ^ 2 = 2 * r := by
  have hp := pi_pos
  constructor
  · field_simp; nlinarith
  · field_simp

/-- Predpostavke trditve `matura3c_premer` se dajo izpolniti. -/
example : ∃ r : ℝ, 0 < r ∧ π * r ^ 3 = 1 := ⟨_, matura3b_r0⟩

/-! ## Preveri se -/

/-- Predpostavke trditve `matura3c_premer` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ r : ℝ, 0 < r ∧ π * r ^ 3 = 1 := ⟨_, matura3b_r0⟩
  (fun _ => trivial) (matura3c_premer (r := w.choose) (hr := w.choose_spec.1) (hπ := w.choose_spec.2))

/-- Predpostavke trditve `matura3_visina` se dajo izpolniti (r₀ = ∛(1/π)). -/
example := matura3_visina _ matura3b_r0.1 matura3b_r0.2

/-- Preveri se 1: če je R'(3) = −40 (< 0), je pri ceni malo nad 3 prihodek manjši od R(3), malo pod 3 pa večji.
trditev: MAT-SS-4/uporaba-odvoda#kviz1
besedilo: »$R'(3) < 0$ pomeni, da $R$ pri $3\,€$ pada: vsaka majhna podražitev zmanjša prihodek« -/
theorem kviz1 {R : ℝ → ℝ} (h : HasDerivAt R (-40) 3) : ∃ δ > 0, (∀ x ∈ Ioo (3:ℝ) (3 + δ), R x < R 3) ∧ ∀ x ∈ Ioo (3 - δ) 3, R 3 < R x := by
  have ev := (hasDerivAt_iff_tendsto_slope.mp h).eventually (gt_mem_nhds (show (-40:ℝ) < 0 by norm_num))
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at ev; obtain ⟨δ, hδ, hb⟩ := ev
  refine ⟨δ, hδ, fun x hx => ?_, fun x hx => ?_⟩
  · have s := hb (show dist x 3 < δ by rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hx.1, hx.2]) hx.1.ne'
    rw [slope_def_field, div_neg_iff] at s
    rcases s with s | s <;> linarith [hx.1, s.1, s.2]
  · have s := hb (show dist x 3 < δ by rw [Real.dist_eq, abs_lt]; constructor <;> linarith [hx.1, hx.2]) hx.2.ne
    rw [slope_def_field, div_neg_iff] at s
    rcases s with s | s <;> linarith [hx.2, s.1, s.2]
example := kviz1 (R := fun x => -40 * x) (((hasDerivAt_id' (3:ℝ)).const_mul (-40)).congr_deriv (by norm_num))

/-- Preveri se 2 (napačni vrstni red 0, −1, 2): po vrednostih f je f(0) = 0 < f(−1) = 1 < f(2) = 4, nakloni f'(x) = 2x pa tako niso urejeni, ker je f'(−1) < f'(0).
trditev: MAT-SS-4/uporaba-odvoda#kviz2-vrednosti
besedilo: »Tako razvrstiš vrednosti $f(x)$ ($0$, $1$, $4$). Naklon tangente pa je $f'(x) = 2x$.« -/
theorem kviz2_vrednosti : (fun x : ℝ => x ^ 2) 0 = 0 ∧ (fun x : ℝ => x ^ 2) (-1) = 1 ∧ (fun x : ℝ => x ^ 2) 2 = 4 ∧
    (∀ x : ℝ, deriv (fun x : ℝ => x ^ 2) x = 2 * x) ∧ deriv (fun x : ℝ => x ^ 2) (-1) < deriv (fun x : ℝ => x ^ 2) 0 := by
  rw [dv kv.1]; norm_num

/-- Preveri se 2: pri f(x) = x² so smerni koeficienti tangent v −1, 0, 2 enaki −2, 0, 4 (vrstni red
−1, 0, 2).
trditev: MAT-SS-4/uporaba-odvoda#kviz2
besedilo: »$f'(x) = 2x$ da koeficiente $-2$, $0$ in $4$.« -/
theorem kviz2 : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x) ∧
    (2:ℝ) * (-1) = -2 ∧ (2:ℝ) * 0 = 0 ∧ (2:ℝ) * 2 = 4 ∧ (-2:ℝ) < 0 ∧ (0:ℝ) < 4 :=
  ⟨fun x => by simpa using hasDerivAt_pow 2 x, by norm_num⟩

/-- Preveri se 3: R'(x) = 0 le v x = 1,25; R'(x) < 0 natanko pri x > 1,25.
trditev: MAT-SS-4/uporaba-odvoda#kviz3-odvod
besedilo: »Odvod $0$ velja le v točki vrha, ne na intervalu. Za $x > 1{,}25$ je $R'(x) < 0$.« -/
theorem kviz3_odvod (x : ℝ) : (deriv R x = 0 ↔ x = 1.25) ∧ (deriv R x < 0 ↔ x > 1.25) := by
  rw [dv fun x => (rogljicki_tangenta x).1]
  constructor <;> constructor <;> intro h <;> linarith

/-- Preveri se 3: desno od 1,25 je R' < 0, R(1,40) = 1,40 · 220 = 308 < 312,50.
trditev: MAT-SS-4/uporaba-odvoda#kviz3
besedilo: »Desno od maksimuma je $R' < 0$, prihodek pada: $R(1{,}40) = 1{,}40 \cdot 220 = 308\,€$.« -/
theorem kviz3 :
    (∀ x : ℝ, 1.25 < x → 500 - 400 * x < 0) ∧ (1.4:ℝ) * 220 = 308 ∧ (308:ℝ) < 312.5 ∧
    StrictAntiOn (fun x : ℝ => 500 * x - 200 * x ^ 2) (Ici 1.25) := by
  refine ⟨fun x hx => by linarith, by norm_num, by norm_num, ?_⟩
  refine pada (fun x => (rogljicki_tangenta x).1) (convex_Ici _) fun x hx => ?_
  rw [interior_Ici] at hx; have : (1.25:ℝ) < x := hx; linarith

/-- Predpostavke trditve `kviz3` se dajo izpolniti (x = 1,4). -/
example := kviz3.1 1.4 (by norm_num)

/-- Preveri se 4: f(x) = x² − 2x, f(3) = 3, f'(3) = 4, tangenta y = 3 + 4(x − 3) = 4x − 9, n = −9.
trditev: MAT-SS-4/uporaba-odvoda#kviz4
besedilo: »$f(3) = 3$, $f'(x) = 2x - 2$, $f'(3) = 4$; $y = 3 + 4(x - 3) = 4x - 9$.« -/
theorem kviz4 (x : ℝ) :
    (3:ℝ) ^ 2 - 2 * 3 = 3 ∧ HasDerivAt (fun x : ℝ => x ^ 2 - 2 * x) 4 3 ∧
    3 + 4 * (x - 3) = 4 * x - 9 := by
  refine ⟨by norm_num, ?_, by ring⟩
  exact ((hasDerivAt_pow 2 (3:ℝ)).sub ((hasDerivAt_id' (3:ℝ)).const_mul 2)).congr_deriv (by norm_num)

/-- Preveri se 4 (−6): f(3) = 3, f'(3) = 4; z naklonom 3 dobiš 3 + 3(x − 3) = 3x − 6, kar ni tangenta; tangenta ima k = 4, n = −9.
trditev: MAT-SS-4/uporaba-odvoda#kviz4-naklon
besedilo: »Za smerni koeficient je vzeta vrednost $f(3) = 3$ namesto $f'(3) = 4$, tako dobiš $y = 3x - 6$.« -/
theorem kviz4_naklon : (fun x : ℝ => x ^ 2 - 2 * x) 3 = 3 ∧ deriv (fun x : ℝ => x ^ 2 - 2 * x) 3 = 4 ∧
    (∀ x : ℝ, 3 + 3 * (x - 3) = 3 * x - 6) ∧ ¬ Tangenta (fun x : ℝ => x ^ 2 - 2 * x) 3 3 (-6) ∧ Tangenta (fun x : ℝ => x ^ 2 - 2 * x) 3 4 (-9) := by
  have h := (kviz4 0).2.1; exact ⟨by norm_num, h.deriv, fun x => by ring, fun t => absurd (t.1.unique h) (by norm_num), h, by norm_num⟩

/-- Preveri se 4 (3): f(3) = 3; y = f(3) + k(x − 3) ima začetno vrednost n = 3 − 4 · 3 = −9 in ne 3.
trditev: MAT-SS-4/uporaba-odvoda#kviz4-zacetna
besedilo: »Za začetno vrednost $n$ je vzet $f(3)$, premik $(x - 3)$ pa izpuščen.« -/
theorem kviz4_zacetna : (fun x : ℝ => x ^ 2 - 2 * x) 3 = 3 ∧ (∀ n : ℝ, Tangenta (fun x : ℝ => x ^ 2 - 2 * x) 3 4 n ↔ n = -9) ∧ (3:ℝ) ≠ -9 :=
  ⟨by norm_num, fun n => ⟨fun h => by have := h.2; norm_num at this; linarith, fun h => h ▸ kviz4_naklon.2.2.2.2⟩, by norm_num⟩

/-- Preveri se 5: D(x) = −2x² + 120x − 1000, D'(x) = −4x + 120 = 0 ⇔ x = 30,
D(30) = −1800 + 3600 − 1000 = 800 je največji dobiček.
trditev: MAT-SS-4/uporaba-odvoda#kviz5
besedilo: »$D'(x) = -4x + 120 = 0$ da $x = 30$; $D(30) = -1800 + 3600 - 1000 = 800$, predznak $D'$ gre iz $+$ v $-$.« -/
theorem kviz5 (x : ℝ) :
    HasDerivAt (fun x : ℝ => -2 * x ^ 2 + 120 * x - 1000) (-4 * x + 120) x ∧
    (-4 * x + 120 = 0 ↔ x = 30) ∧ (-2:ℝ) * 30 ^ 2 + 120 * 30 - 1000 = -1800 + 3600 - 1000 ∧
    (-1800:ℝ) + 3600 - 1000 = 800 ∧ -2 * x ^ 2 + 120 * x - 1000 ≤ 800 := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by subst h; norm_num⟩, by norm_num, by norm_num,
    by nlinarith [sq_nonneg (x - 30)]⟩
  exact ((((hasDerivAt_pow 2 x).const_mul (-2)).add ((hasDerivAt_id' x).const_mul 120)).sub_const
    1000).congr_deriv (by push_cast; ring)

/-- Preveri se 5 (30): dobiček je največji natanko pri x = 30 izdelkih, dobiček D(30) = 800 pa ni 30.
trditev: MAT-SS-4/uporaba-odvoda#kviz5-izdelki
besedilo: »$30$ je število izdelkov, pri katerem je dobiček največji, ne dobiček.« -/
theorem kviz5_izdelki : (∀ x₀ : ℝ, IsMaxOn (fun x : ℝ => -2 * x ^ 2 + 120 * x - 1000) univ x₀ ↔ x₀ = 30) ∧
    (-2:ℝ) * 30 ^ 2 + 120 * 30 - 1000 ≠ 30 := by
  refine ⟨fun x₀ => ⟨fun h => ?_, ?_⟩, by norm_num⟩
  · have h1 : (-2:ℝ) * 30 ^ 2 + 120 * 30 - 1000 ≤ -2 * x₀ ^ 2 + 120 * x₀ - 1000 := h (mem_univ (30:ℝ))
    linarith [pow_eq_zero_iff two_ne_zero |>.mp (le_antisymm (by nlinarith : (x₀ - 30) ^ 2 ≤ 0) (sq_nonneg _))]
  · rintro rfl x -; show -2 * x ^ 2 + 120 * x - 1000 ≤ (-2:ℝ) * 30 ^ 2 + 120 * 30 - 1000; nlinarith [sq_nonneg (x - 30)]

/-- Preveri se 5 (0): D'(30) = 0, D(30) = 800.
trditev: MAT-SS-4/uporaba-odvoda#kviz5-odvod
besedilo: »To je $D'(30)$. Vrednost dobička dobiš, ko $30$ vstaviš v $D$, ne v $D'$.« -/
theorem kviz5_odvod : deriv (fun x : ℝ => -2 * x ^ 2 + 120 * x - 1000) 30 = 0 ∧ (-2:ℝ) * 30 ^ 2 + 120 * 30 - 1000 = 800 :=
  ⟨by rw [(kviz5 30).1.deriv]; norm_num, by norm_num⟩

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/

/-- Predpostavke trditve `presecni_kot` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : cos (0:ℝ) ≠ 0 ∧ tan (0:ℝ) = 0 := by simp
  presecni_kot (h₁ := w.1) (h₂ := w.1) (t₁ := w.2) (t₂ := w.2)

end Evklid.Lekcije.MAT_SS_4.UporabaOdvoda
