/-
vir: content/lessons/UNI-UMFS-MEH1/notranje-sile-v-nosilcih.md
sha256: ee0eedeab418324d62f394aed9d43f230d59ade18e35c26fa8ce291f9f4fa9fa
Model: nosilec je seznam navpičnih točkovnih sil (lega, sila; navzgor pozitivno, reakcije vključene) in zvezna obremenitev q(s) navzdol. Prerez na legi x pusti levi del [0, x]: `T` je prečna
sila tik levo ob x, `Td` tik desno, `M` upogibni moment (∑ F_i (x − x_i) − ∫ q(s)(x − s) ds); da ju določa ravnotežje levega dela, je dokazano (`moment-vsota`), prav tako isti rezultat z desne
strani (`dve-strani`). Ravnotežje celote (`Ravn`: vsota sil in momentov je nič) je naravni zakon; reakcije, poteki, skoki, prelomi in vrhovi so izpeljani iz njega. Osna sila `N` je ravnotežje
vodoravnih sil levega dela. Konzola se meri od prostega konca kot v lekciji. Enote so N, m (v prvi in tretji izpitni nalogi kN, m); »≈« so meje na zapisana mesta.
Ni v Leanu: raztegnjena in stisnjena vlakna (predznak M je dogovor), zunanji točkovni moment in njegov skok v M, risbe diagramov, fizikalne primerjave, teža v kilogramih, besedila nalog,
navodila, ponujeni odgovori kviza. Splošni izreki o odvodih so dokazani za zvezno q in poljubno mnogo točkovnih sil, stopničaste obremenitve pa so izračunane neposredno.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_UMFS_MEH1.NotranjeSileVNosilcih

open Real Set MeasureTheory Filter Topology

/-! ## Prerez in ravnotežje levega dela -/

/-- Prečna sila tik levo ob x: sile levo od reza (navzgor pozitivne) manj zvezna obremenitev levega dela. -/
noncomputable def T (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (x : ℝ) : ℝ := (F.map fun p => if p.1 < x then p.2 else 0).sum - ∫ s in (0 : ℝ)..x, q s
/-- Prečna sila tik desno ob x (sila v x je že na levem delu). -/
noncomputable def Td (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (x : ℝ) : ℝ := (F.map fun p => if p.1 ≤ x then p.2 else 0).sum - ∫ s in (0 : ℝ)..x, q s
/-- Upogibni moment v prerezu x. -/
noncomputable def M (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (x : ℝ) : ℝ := (F.map fun p => if p.1 < x then p.2 * (x - p.1) else 0).sum - ∫ s in (0 : ℝ)..x, q s * (x - s)
/-- Ravnotežje celega nosilca [0, L]: vsota navpičnih sil in vsota momentov okoli desnega konca sta nič. -/
def Ravn (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (L : ℝ) : Prop := Td F q L = 0 ∧ M F q L = 0
/-- Osna sila iz ravnotežja vodoravnih sil levega dela (seznam lega, sila; v smeri x pozitivno). -/
noncomputable def N (H : List (ℝ × ℝ)) (x : ℝ) : ℝ := -(H.map fun p => if p.1 < x then p.2 else 0).sum
/-- Brez zvezne obremenitve. -/
def nic : ℝ → ℝ := fun _ => 0

/-- pomozno -/
theorem mom_i {q : ℝ → ℝ} {a b : ℝ} (hq : IntervalIntegrable q volume a b) (z : ℝ) : IntervalIntegrable (fun s => q s * (z - s)) volume a b := hq.mul_continuousOn (by fun_prop)
/-- pomozno -/
theorem mom_z {q : ℝ → ℝ} {a b : ℝ} (hq : IntervalIntegrable q volume a b) (x z : ℝ) : (∫ s in a..b, q s * (z - s)) = (∫ s in a..b, q s * (x - s)) + (z - x) * ∫ s in a..b, q s := by
  rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_add (mom_i hq x) (hq.const_mul _)]
  congr 1; funext s; ring
/-- pomozno -/
theorem vs_z (F : List (ℝ × ℝ)) (x z : ℝ) : (F.map fun p => if p.1 < x then p.2 * (z - p.1) else 0).sum = (F.map fun p => if p.1 < x then p.2 * (x - p.1) else 0).sum + (z - x) * (F.map fun p => if p.1 < x then p.2 else 0).sum := by
  induction F with
  | nil => simp
  | cons p F h => simp only [List.map_cons, List.sum_cons, h]; split_ifs <;> ring
/-- T in M sta natanko tisti notranji veličini, ki uravnotežita levi del: vsota momentov (vključno z notranjo silo t in momentom m v prerezu) je nič okoli vsake točke z.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#moment-vsota
besedilo: »$$M(x) = \sum F_i \, (x - x_i)$$« -/
theorem moment_vsota (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (x t m : ℝ) (hq : IntervalIntegrable q volume 0 x) :
    ((∀ z, (F.map fun p => if p.1 < x then p.2 * (z - p.1) else 0).sum - (∫ s in (0 : ℝ)..x, q s * (z - s)) - t * (z - x) - m = 0) ↔ t = T F q x ∧ m = M F q x) ∧
    M F nic x = ((F.filter fun p => p.1 < x).map fun p => p.2 * (x - p.1)).sum := by
  constructor
  · constructor
    · intro h
      have a := h x; have b := h (x + 1)
      rw [vs_z F x, mom_z hq x] at b
      have e : m = M F q x := by rw [M]; linarith
      exact ⟨by rw [T]; linarith, e⟩
    · rintro ⟨rfl, rfl⟩ z
      rw [vs_z F x, mom_z hq x, T, M]; ring
  · simp only [M, nic, zero_mul, intervalIntegral.integral_zero, sub_zero]
    induction F with
    | nil => simp
    | cons p F h => by_cases k : p.1 < x <;> simp [k, h]
example := moment_vsota [(0, 1)] nic 2 1 2 (continuous_const.intervalIntegrable _ _)
/-- Brez zvezne obremenitve je T vsota sil navzgor manj vsota sil navzdol na levem delu.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#precna-vsota
besedilo: »$$T(x) = \sum F_{\uparrow} - \sum F_{\downarrow}$$« -/
theorem precna_vsota (F : List (ℝ × ℝ)) (x : ℝ) : T F nic x = ((F.filter fun p => p.1 < x).map fun p => max p.2 0).sum - ((F.filter fun p => p.1 < x).map fun p => max (-p.2) 0).sum := by
  simp only [T, nic, intervalIntegral.integral_zero, sub_zero]
  induction F with
  | nil => simp
  | cons p F h =>
    by_cases k : p.1 < x
    · have : p.2 = max p.2 0 - max (-p.2) 0 := by rcases le_total 0 p.2 with g | g <;> simp [g]
      simp only [List.map_cons, List.sum_cons, h, k, ite_true, decide_true, List.filter_cons_of_pos]; linarith
    · simp [k, h]
/-- Predznak T po dogovoru: sile navzgor na levem delu so večje od sil navzdol.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#dogovor-t
besedilo: »$T > 0$, ko je vsota sil na levem delu navzgor« -/
theorem dogovor_t (F : List (ℝ × ℝ)) (x : ℝ) : 0 < T F nic x ↔ ((F.filter fun p => p.1 < x).map fun p => max (-p.2) 0).sum < ((F.filter fun p => p.1 < x).map fun p => max p.2 0).sum := by
  rw [precna_vsota, sub_pos]
/-- pomozno -/
theorem cela (F : List (ℝ × ℝ)) (L x : ℝ) (h : ∀ p ∈ F, p.1 ≤ L) : (F.map fun p => if p.1 ≤ L then p.2 else 0).sum = (F.map fun p => if p.1 < x then p.2 else 0).sum + (F.map fun p => if p.1 < x then 0 else p.2).sum ∧
    (F.map fun p => if p.1 < L then p.2 * (L - p.1) else 0).sum = (F.map fun p => if p.1 < x then p.2 * (x - p.1) else 0).sum - (F.map fun p => if p.1 < x then 0 else p.2 * (p.1 - x)).sum + (L - x) * (F.map fun p => if p.1 ≤ L then p.2 else 0).sum := by
  induction F with
  | nil => simp
  | cons p F g =>
    have k := g fun r hr => h r (List.mem_cons_of_mem _ hr)
    have l : p.1 ≤ L := h p List.mem_cons_self
    simp only [List.map_cons, List.sum_cons, k.2, l, ite_true]
    refine ⟨by rw [k.1]; split_ifs <;> ring, ?_⟩
    rcases l.lt_or_eq with e | e
    · simp only [e, ite_true]; split_ifs <;> ring
    · simp only [e, lt_self_iff_false, ite_false]; split_ifs <;> ring
/-- Vsota navpičnih sil z obeh strani reza je v ravnotežju vedno nič; moment lahko zato računamo tudi z desnega dela.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#dve-strani
besedilo: »Če pri $T$ seštevaš sile levo in desno od reza, dobiš vedno nič, ker je cel nosilec v ravnotežju.« -/
theorem dve_strani (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (x L : ℝ) (h : ∀ p ∈ F, p.1 ≤ L) (hq : ∀ a b, IntervalIntegrable q volume a b) (r : Ravn F q L) :
    T F q x + ((F.map fun p => if p.1 < x then 0 else p.2).sum - ∫ s in x..L, q s) = 0 ∧ M F q x = (F.map fun p => if p.1 < x then 0 else p.2 * (p.1 - x)).sum - ∫ s in x..L, q s * (s - x) := by
  have a := cela F L x h
  have r1 := r.1; have r2 := r.2
  rw [Td, ← intervalIntegral.integral_add_adjacent_intervals (hq 0 x) (hq x L)] at r1
  rw [M, mom_z (hq 0 L) x, ← intervalIntegral.integral_add_adjacent_intervals (hq 0 x) (hq x L), ← intervalIntegral.integral_add_adjacent_intervals (mom_i (hq 0 x) x) (mom_i (hq x L) x), a.2] at r2
  have n : (∫ s in x..L, q s * (s - x)) = -∫ s in x..L, q s * (x - s) := by rw [← intervalIntegral.integral_neg]; congr 1; funext s; ring
  have w := congrArg (fun y => (L - x) * y) r1
  simp only [mul_zero] at w
  exact ⟨by rw [T]; rw [a.1] at r1; linarith, by rw [M, n]; linarith⟩
example := dve_strani [(0, 1), (1, -2), (2, 1)] nic 1 2 (by norm_num) (fun _ _ => continuous_const.intervalIntegrable _ _) (by norm_num [Ravn, Td, M, nic])

/-! ## Zveze med q, T in M -/

/-- pomozno -/
theorem vs_l (F : List (ℝ × ℝ)) (x : ℝ) : HasDerivWithinAt (fun y => (F.map fun p => if p.1 < y then p.2 * (y - p.1) else 0).sum) (F.map fun p => if p.1 < x then p.2 else 0).sum (Iic x) x := by
  induction F with
  | nil => simpa using hasDerivWithinAt_const x (Iic x) (0 : ℝ)
  | cons p F h =>
    simp only [List.map_cons, List.sum_cons]
    refine HasDerivWithinAt.fun_add ?_ h
    by_cases k : p.1 < x
    · simp only [k, ite_true]
      have d : HasDerivAt (fun y => p.2 * (y - p.1)) p.2 x := by simpa using ((hasDerivAt_id' x).sub_const p.1).const_mul p.2
      refine (d.congr_of_eventuallyEq ?_).hasDerivWithinAt
      filter_upwards [Ioi_mem_nhds k] with y hy using ite_eq_left hy
    · simp only [k, ite_false]
      exact (hasDerivWithinAt_const x (Iic x) (0 : ℝ)).congr (fun y hy => ite_eq_right (not_lt.2 (le_trans hy (not_lt.1 k)))) (ite_eq_right k)
/-- pomozno -/
theorem vs_d (F : List (ℝ × ℝ)) (x : ℝ) : HasDerivWithinAt (fun y => (F.map fun p => if p.1 < y then p.2 * (y - p.1) else 0).sum) (F.map fun p => if p.1 ≤ x then p.2 else 0).sum (Ici x) x := by
  induction F with
  | nil => simpa using hasDerivWithinAt_const x (Ici x) (0 : ℝ)
  | cons p F h =>
    simp only [List.map_cons, List.sum_cons]
    refine HasDerivWithinAt.fun_add ?_ h
    by_cases k : p.1 ≤ x
    · simp only [k, ite_true]
      have d : HasDerivAt (fun y => p.2 * (y - p.1)) p.2 x := by simpa using ((hasDerivAt_id' x).sub_const p.1).const_mul p.2
      have e : ∀ y, x ≤ y → (if p.1 < y then p.2 * (y - p.1) else 0) = p.2 * (y - p.1) := fun y hy => by
        rcases (k.trans hy).lt_or_eq with g | g
        · exact ite_eq_left g
        · simp [g]
      exact d.hasDerivWithinAt.congr (fun y hy => e y hy) (e x le_rfl)
    · simp only [k, ite_false]
      refine ((hasDerivAt_const x (0 : ℝ)).congr_of_eventuallyEq ?_).hasDerivWithinAt
      filter_upwards [Iio_mem_nhds (not_le.1 k)] with y hy using ite_eq_right (not_lt.2 (le_of_lt hy))
/-- Odvod momenta zvezne obremenitve je njena vsota.
pomozno -/
theorem dmom {q : ℝ → ℝ} (hq : Continuous q) (x : ℝ) : HasDerivAt (fun y => ∫ s in (0 : ℝ)..y, q s * (y - s)) (∫ s in (0 : ℝ)..x, q s) x := by
  have e : (fun y => ∫ s in (0 : ℝ)..y, q s * (y - s)) = fun y => y * (∫ s in (0 : ℝ)..y, q s) - ∫ s in (0 : ℝ)..y, q s * s := by
    funext y
    rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_sub ((hq.const_mul y).intervalIntegrable _ _) ((by fun_prop : Continuous fun s => q s * s).intervalIntegrable _ _)]
    congr 1; funext s; ring
  rw [e]
  exact (((hasDerivAt_id' x).mul (hq.integral_hasStrictDerivAt 0 x).hasDerivAt).sub ((by fun_prop : Continuous fun s => q s * s).integral_hasStrictDerivAt 0 x).hasDerivAt).congr_deriv (by ring)
/-- Točkovna sila G v prerezu x naredi skok T za G; naklon diagrama M tik levo je T, tik desno T + G (prelom), M pa je v x zvezen, torej brez skoka.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#prelom
besedilo: »Točkovna sila $F$ spremeni $T$ skokovito za $F$. Ker je $T$ naklon diagrama $M$, se v tej točki skokovito spremeni naklon: nastane prelom. Sama vrednost $M$ se ne more spremeniti, ker ima sila $F$ glede na prerez tik ob sebi ročico nič.« -/
theorem prelom (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (hq : Continuous q) (x : ℝ) : HasDerivWithinAt (M F q) (T F q x) (Iic x) x ∧ HasDerivWithinAt (M F q) (Td F q x) (Ici x) x ∧
    Td F q x - T F q x = (F.map fun p => if p.1 = x then p.2 else 0).sum ∧ ContinuousAt (M F q) x ∧ ∀ G, M ((x, G) :: F) q x = M F q x ∧ T ((x, G) :: F) q x = T F q x ∧ Td ((x, G) :: F) q x = Td F q x + G := by
  have l := (vs_l F x).sub (dmom hq x).hasDerivWithinAt
  have d := (vs_d F x).sub (dmom hq x).hasDerivWithinAt
  refine ⟨l, d, ?_, ?_, fun G => ⟨by simp [M], by simp [T], by simp [Td]; ring⟩⟩
  · rw [T, Td, sub_sub_sub_cancel_right]
    induction F with
    | nil => simp
    | cons p F h =>
      simp only [List.map_cons, List.sum_cons, ← h ((vs_l F x).sub (dmom hq x).hasDerivWithinAt) ((vs_d F x).sub (dmom hq x).hasDerivWithinAt)]
      rcases lt_trichotomy p.1 x with g | g | g
      · simp [g, g.le, g.ne]
      · simp [g]; ring
      · simp [g.ne', not_le.2 g, not_lt.2 g.le]
  · have c := l.continuousWithinAt.union d.continuousWithinAt
    rw [Iic_union_Ici, continuousWithinAt_univ] at c
    exact c
example := prelom [(0, 1), (1, -2), (2, 1)] nic continuous_const 1
/-- pomozno -/
theorem prosto (F : List (ℝ × ℝ)) (x : ℝ) (h : ∀ p ∈ F, p.1 ≠ x) : ∀ᶠ y in 𝓝 x, (∀ p ∈ F, p.1 ≠ y) ∧ (F.map fun p => if p.1 < y then p.2 else 0).sum = (F.map fun p => if p.1 < x then p.2 else 0).sum := by
  induction F with
  | nil => simp
  | cons p F g =>
    have k := g fun r hr => h r (List.mem_cons_of_mem _ hr)
    rcases lt_or_gt_of_ne (h p List.mem_cons_self) with l | l
    · filter_upwards [k, Ioi_mem_nhds l] with y a b
      have b' : p.1 < y := b
      exact ⟨by simpa [b'.ne] using a.1, by simp only [List.map_cons, List.sum_cons, a.2, l, b', ite_true]⟩
    · filter_upwards [k, Iio_mem_nhds l] with y a b
      have b' : y < p.1 := b
      exact ⟨by simpa [b'.ne'] using a.1, by simp only [List.map_cons, List.sum_cons, a.2, not_lt.2 l.le, not_lt.2 b'.le, ite_false]⟩
/-- Povsod, kjer ni točkovne sile, je dT/dx = −q in dM/dx = T.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#zvezi
besedilo: »$$\frac{\mathrm{d}T}{\mathrm{d}x} = -q, \qquad \frac{\mathrm{d}M}{\mathrm{d}x} = T$$« -/
theorem zvezi (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (hq : Continuous q) (x : ℝ) (h : ∀ p ∈ F, p.1 ≠ x) : HasDerivAt (T F q) (-q x) x ∧ HasDerivAt (M F q) (T F q x) x := by
  constructor
  · have a : HasDerivAt (fun y => (F.map fun p => if p.1 < y then p.2 else 0).sum) 0 x := (hasDerivAt_const x _).congr_of_eventuallyEq ((prosto F x h).mono fun y hy => hy.2)
    exact (a.sub (hq.integral_hasStrictDerivAt 0 x).hasDerivAt).congr_deriv (zero_sub _)
  · have p := prelom F q hq x
    have e : Td F q x = T F q x := by
      have : (F.map fun p => if p.1 = x then p.2 else 0).sum = 0 := List.sum_eq_zero fun y hy => by
        obtain ⟨r, hr, rfl⟩ := List.mem_map.1 hy; exact ite_eq_right (h r hr)
      linarith [p.2.2.1]
    have d := p.2.1; rw [e] at d
    have u := p.1.union d
    rwa [Iic_union_Ici, hasDerivWithinAt_univ] at u
example := zvezi [(0, 1), (1, -2), (2, 1)] nic continuous_const (1 / 2) (by norm_num)
/-- Ista zveza za prečno silo (izpit, povzetek, izpeljava).
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#zveza-t
besedilo: »$\dfrac{\mathrm{d}T}{\mathrm{d}x} = -q$« -/
theorem zveza_t (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (hq : Continuous q) (x : ℝ) (h : ∀ p ∈ F, p.1 ≠ x) : deriv (T F q) x = -q x ∧ deriv (M F q) x = T F q x :=
  ⟨(zvezi F q hq x h).1.deriv, (zvezi F q hq x h).2.deriv⟩
example := zveza_t [(0, 1), (1, -2), (2, 1)] nic continuous_const (1 / 2) (by norm_num)
/-- pomozno -/
theorem kos_v (F : List (ℝ × ℝ)) (a x : ℝ) (h : ∀ p ∈ F, p.1 ≤ a ∨ x ≤ p.1) (hx : a < x) : (F.map fun p => if p.1 < x then p.2 else 0).sum = (F.map fun p => if p.1 ≤ a then p.2 else 0).sum ∧
    (F.map fun p => if p.1 < x then p.2 * (x - p.1) else 0).sum = (F.map fun p => if p.1 < a then p.2 * (a - p.1) else 0).sum + (F.map fun p => if p.1 ≤ a then p.2 else 0).sum * (x - a) := by
  induction F with
  | nil => simp
  | cons p F g =>
    have k := g fun r hr => h r (List.mem_cons_of_mem _ hr)
    simp only [List.map_cons, List.sum_cons, k.1, k.2]
    rcases h p List.mem_cons_self with l | l
    · rcases l.lt_or_eq with e | e
      · simp only [e, l, l.trans_lt hx, ite_true]; exact ⟨trivial, by ring⟩
      · simp only [e, hx, le_refl, lt_self_iff_false, ite_true, ite_false]; exact ⟨trivial, by ring⟩
    · simp only [not_lt.2 l, not_le.2 (hx.trans_le l), not_lt.2 (hx.trans_le l).le, ite_false]; refine ⟨?_, ?_⟩ <;> first | trivial | ring
/-- Ravnotežje kosa [a, x] brez točkovnih sil v notranjosti: navpično in okoli desnega prereza; pri stalni q je člen obremenitve q d · d/2.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kos
besedilo: »Momentno ravnotežje okoli desnega prereza: $M + T\,\mathrm{d}x - q\,\mathrm{d}x \cdot \dfrac{\mathrm{d}x}{2} - (M + \mathrm{d}M) = 0$« -/
theorem kos (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (hq : ∀ a b, IntervalIntegrable q volume a b) (a d : ℝ) (hd : 0 < d) (h : ∀ p ∈ F, p.1 ≤ a ∨ a + d ≤ p.1) :
    Td F q a - (∫ s in a..a + d, q s) - T F q (a + d) = 0 ∧ M F q a + Td F q a * d - (∫ s in a..a + d, q s * (a + d - s)) - M F q (a + d) = 0 ∧
    ∀ c, (∀ s, q s = c) → M F q a + Td F q a * d - c * d * (d / 2) - M F q (a + d) = 0 := by
  have k := kos_v F a (a + d) h (by linarith)
  have m : M F q a + Td F q a * d - (∫ s in a..a + d, q s * (a + d - s)) - M F q (a + d) = 0 := by
    rw [M, M, Td, k.2, ← intervalIntegral.integral_add_adjacent_intervals (mom_i (hq 0 a) _) (mom_i (hq a (a + d)) _), mom_z (hq 0 a) a (a + d)]; ring
  refine ⟨by rw [T, Td, k.1, ← intervalIntegral.integral_add_adjacent_intervals (hq 0 a) (hq a (a + d))]; ring, m, fun c hc => ?_⟩
  have i : (∫ s in a..a + d, q s * (a + d - s)) = c * d * (d / 2) := by
    simp only [hc]
    rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (by simp) (by simp), integral_id, intervalIntegral.integral_const, smul_eq_mul]; ring
  rw [i] at m; exact m
example := kos [(0, 1), (1, -2), (2, 1)] nic (fun _ _ => continuous_const.intervalIntegrable _ _) 0 1 (by norm_num) (by norm_num)
/-- Izpeljava odvodov iz ravnotežja kosov: funkciji, ki uravnotežita vsak kos, imata odvoda −q in T.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#izpeljava
besedilo: »Izrežimo kratek kos nosilca dolžine $\mathrm{d}x$ brez točkovnih sil. Levo delujeta $T$ in $M$, desno $T + \mathrm{d}T$ in $M + \mathrm{d}M$, vmes obremenitev $q\,\mathrm{d}x$ navzdol. Navpično ravnotežje da $T - q\,\mathrm{d}x - (T + \mathrm{d}T) = 0$, torej $\mathrm{d}T/\mathrm{d}x = -q$. Momentno ravnotežje okoli desnega konca da $M + T\,\mathrm{d}x - q\,\mathrm{d}x \cdot \mathrm{d}x/2 - (M + \mathrm{d}M) = 0$. Člen z $(\mathrm{d}x)^2$ zanemarimo in dobimo $\mathrm{d}M/\mathrm{d}x = T$.« -/
theorem izpeljava (t m q : ℝ → ℝ) (hq : Continuous q) (h : ∀ x d, t x - (∫ s in x..x + d, q s) - t (x + d) = 0 ∧ m x + t x * d - (∫ s in x..x + d, q s * (x + d - s)) - m (x + d) = 0) (x : ℝ) :
    HasDerivAt t (-q x) x ∧ HasDerivAt m (t x) x ∧ HasDerivAt (deriv m) (-q x) x := by
  have a : t = fun y => t 0 - ∫ s in (0 : ℝ)..y, q s := funext fun y => by have := (h 0 y).1; simp only [zero_add] at this; linarith
  have b : m = fun y => m 0 + t 0 * y - ∫ s in (0 : ℝ)..y, q s * (y - s) := funext fun y => by have := (h 0 y).2; simp only [zero_add] at this; linarith
  have da : HasDerivAt t (-q x) x := by rw [a]; exact ((hq.integral_hasStrictDerivAt 0 x).hasDerivAt.const_sub (t 0))
  have db : ∀ y, HasDerivAt m (t y) y := fun y => by
    rw [b, congrFun a y]
    exact ((((hasDerivAt_id' y).const_mul (t 0)).const_add (m 0)).sub (dmom hq y)).congr_deriv (by simp)
  exact ⟨da, db x, by rwa [show deriv m = t from funext fun y => (db y).deriv]⟩
example := izpeljava (fun _ => 1) (fun x => x) nic continuous_const (by intro x d; simp [nic]) 2
/-- Drugi odvod momenta je −q (kjer ni točkovne sile).
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#drugi-odvod
besedilo: »$\dfrac{\mathrm{d}M}{\mathrm{d}x} = T$. Od tod še $\dfrac{\mathrm{d}^2 M}{\mathrm{d}x^2} = -q$« -/
theorem drugi_odvod (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (hq : Continuous q) (x : ℝ) (h : ∀ p ∈ F, p.1 ≠ x) : HasDerivAt (M F q) (T F q x) x ∧ HasDerivAt (deriv (M F q)) (-q x) x :=
  ⟨(zvezi F q hq x h).2, (zvezi F q hq x h).1.congr_of_eventuallyEq ((prosto F x h).mono fun y hy => (zvezi F q hq y hy.1).2.deriv)⟩
example := drugi_odvod [(0, 1), (1, -2), (2, 1)] nic continuous_const (1 / 2) (by norm_num)
/-- pomozno -/
theorem raste {F : List (ℝ × ℝ)} {q : ℝ → ℝ} (hq : Continuous q) {a b : ℝ} (hab : a ≤ b) : ((∀ x ∈ Ico a b, 0 ≤ Td F q x) → M F q a ≤ M F q b) ∧ ((∀ x ∈ Ico a b, Td F q x ≤ 0) → M F q b ≤ M F q a) := by
  have c : Continuous (M F q) := continuous_iff_continuousAt.2 fun x => (prelom F q hq x).2.2.2.1
  constructor <;> intro h
  · have := image_le_of_deriv_right_le_deriv_boundary (f := fun x => -M F q x) (f' := fun x => -Td F q x) (B := fun _ => -M F q a) (B' := fun _ => 0) (a := a) (b := b) c.neg.continuousOn
      (fun x _ => (prelom F q hq x).2.1.neg) le_rfl continuousOn_const (fun x _ => hasDerivWithinAt_const _ _ _) (fun x hx => by linarith [h x hx]) (right_mem_Icc.2 hab)
    linarith
  · exact image_le_of_deriv_right_le_deriv_boundary (f := M F q) (f' := Td F q) (B := fun _ => M F q a) (B' := fun _ => 0) (a := a) (b := b) c.continuousOn
      (fun x _ => (prelom F q hq x).2.1) le_rfl continuousOn_const (fun x _ => hasDerivWithinAt_const _ _ _) (fun x hx => h x hx) (right_mem_Icc.2 hab)
/-- M je največji tam, kjer T preide iz pozitivnih v negativne vrednosti (tudi s skokom); lokalni ekstrem brez točkovne sile zahteva T = 0.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#ekstrem
besedilo: »Ekstrem funkcije $M(x)$ je tam, kjer je njen odvod nič, odvod pa je $T$. Če $T$ preide iz pozitivne v negativno vrednost, $M$ najprej narašča in nato pada: to je maksimum.« -/
theorem ekstrem (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (hq : Continuous q) (L c : ℝ) (hc : c ∈ Icc 0 L) (h : ∀ x ∈ Ico 0 c, 0 ≤ Td F q x) (h' : ∀ x ∈ Ico c L, Td F q x ≤ 0) :
    IsGreatest (M F q '' Icc 0 L) (M F q c) ∧ ∀ x, (∀ p ∈ F, p.1 ≠ x) → IsLocalExtr (M F q) x → T F q x = 0 := by
  refine ⟨⟨⟨c, hc, rfl⟩, ?_⟩, fun x k e => e.hasDerivAt_eq_zero (zvezi F q hq x k).2⟩
  rintro _ ⟨x, hx, rfl⟩
  rcases le_total x c with k | k
  · exact (raste hq k).1 fun y hy => h y ⟨hx.1.trans hy.1, hy.2⟩
  · exact (raste hq k).2 fun y hy => h' y ⟨hy.1, hy.2.trans_le hx.2⟩
example := ekstrem [(0, 1), (1, -2), (2, 1)] nic continuous_const 2 1 (by norm_num) (fun x hx => by simp [Td, nic, hx.1, not_le.2 hx.2, show ¬ (2 : ℝ) ≤ x by linarith [hx.2]])
  (fun x hx => by simp [Td, nic, hx.1, not_le.2 hx.2, show (0 : ℝ) ≤ x by linarith [hx.1]])
/-- Pravila za risanje: brez obremenitve je T stalna in M linearen, točkovna sila da skok in prelom, vrh M je tam, kjer T preide iz + v − (prehod iz − v + da minimum).
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#posledice
besedilo: »Posledice za risanje: kjer je $q = 0$, je $T$ stalna in $M$ linearen; točkovna sila naredi skok v $T$ in prelom v $M$; največji $M$ je tam, kjer $T$ preide iz pozitivne v negativno vrednost.« -/
theorem posledice (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (hq : Continuous q) (L : ℝ) : (∀ a b, (∀ s ∈ Icc a b, q s = 0) → (∀ p ∈ F, p.1 ≤ a ∨ b ≤ p.1) → ∀ x ∈ Ioc a b, T F q x = Td F q a ∧ M F q x = M F q a + Td F q a * (x - a)) ∧
    (∀ x, Td F q x - T F q x = (F.map fun p => if p.1 = x then p.2 else 0).sum ∧ HasDerivWithinAt (M F q) (T F q x) (Iic x) x ∧ HasDerivWithinAt (M F q) (Td F q x) (Ici x) x ∧ ContinuousAt (M F q) x) ∧
    ∀ c ∈ Icc 0 L, ((∀ x ∈ Ico 0 c, 0 ≤ Td F q x) → (∀ x ∈ Ico c L, Td F q x ≤ 0) → IsGreatest (M F q '' Icc 0 L) (M F q c)) ∧
      ((∀ x ∈ Ico 0 c, Td F q x ≤ 0) → (∀ x ∈ Ico c L, 0 ≤ Td F q x) → IsLeast (M F q '' Icc 0 L) (M F q c)) := by
  refine ⟨fun a b z h x hx => ?_, fun x => ⟨(prelom F q hq x).2.2.1, (prelom F q hq x).1, (prelom F q hq x).2.1, (prelom F q hq x).2.2.2.1⟩, fun c hc => ⟨fun h h' => (ekstrem F q hq L c hc h h').1, fun h h' => ⟨⟨c, hc, rfl⟩, ?_⟩⟩⟩
  on_goal 2 =>
    rintro _ ⟨x, hx, rfl⟩
    rcases le_total x c with k | k
    · exact (raste hq k).2 fun y hy => h y ⟨hx.1.trans hy.1, hy.2⟩
    · exact (raste hq k).1 fun y hy => h' y ⟨hy.1, hy.2.trans_le hx.2⟩
  have k := kos F q (fun _ _ => hq.intervalIntegrable _ _) a (x - a) (by linarith [hx.1]) fun p hp => (h p hp).imp id fun e => by linarith [hx.2]
  have i1 : (∫ s in a..x, q s) = 0 := by
    rw [intervalIntegral.integral_congr (g := fun _ => 0) fun s hs => ?_, intervalIntegral.integral_zero]
    rw [uIcc_of_le hx.1.le] at hs; exact z s ⟨hs.1, hs.2.trans hx.2⟩
  have i2 : (∫ s in a..x, q s * (x - s)) = 0 := by
    rw [intervalIntegral.integral_congr (g := fun _ => 0) fun s hs => ?_, intervalIntegral.integral_zero]
    rw [uIcc_of_le hx.1.le] at hs; simp only [z s ⟨hs.1, hs.2.trans hx.2⟩, zero_mul]
  simp only [add_sub_cancel, i1, i2] at k
  exact ⟨by linarith [k.1], by linarith [k.2.1]⟩
example := (posledice [(0, 1), (1, -2), (2, 1)] nic continuous_const 2).1 0 1 (fun _ _ => rfl) (by norm_num) (1 / 2) (by norm_num)
/-- Stalna q: T je linearna, M kvadratna funkcija na vsakem odseku brez točkovnih sil; točkovna sila da skok T in prelom M.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#povzetek-odseki
besedilo: »točkovna sila naredi skok v $T$ in prelom v $M$; zvezna obremenitev da linearen $T$ in paraboličen $M$.« -/
theorem povzetek_odseki (F : List (ℝ × ℝ)) (c a b : ℝ) (h : ∀ p ∈ F, p.1 ≤ a ∨ b ≤ p.1) : (∀ x ∈ Ioc a b, T F (fun _ => c) x = Td F (fun _ => c) a - c * (x - a) ∧ M F (fun _ => c) x = M F (fun _ => c) a + Td F (fun _ => c) a * (x - a) - c / 2 * (x - a) ^ 2) ∧
    ∀ x G, Td ((x, G) :: F) (fun _ => c) x - T ((x, G) :: F) (fun _ => c) x = Td F (fun _ => c) x - T F (fun _ => c) x + G ∧ M ((x, G) :: F) (fun _ => c) x = M F (fun _ => c) x := by
  constructor
  · intro x hx
    have k := kos F (fun _ => c) (fun _ _ => continuous_const.intervalIntegrable _ _) a (x - a) (by linarith [hx.1]) fun p hp => (h p hp).imp id fun e => by linarith [hx.2]
    have k1 := k.1; have k2 := k.2.2 c fun _ => rfl
    simp only [add_sub_cancel, intervalIntegral.integral_const, smul_eq_mul] at k1 k2
    exact ⟨by linarith, by linarith⟩
  · intro x G
    have p := (prelom F (fun _ => c) continuous_const x).2.2.2.2 G
    exact ⟨by rw [p.2.1, p.2.2]; ring, p.1⟩
example := povzetek_odseki [(0, 1), (1, -2), (2, 1)] 3 0 1 (by norm_num)
/-- Skok v diagramu M pod točkovno silo je napaka: sila spremeni T, vrednost M v istem prerezu pa ne.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#napaka-skok
besedilo: »Točkovna sila naredi skok v $T$, v $M$ pa le prelom (oster vrh).« -/
theorem napaka_skok (F : List (ℝ × ℝ)) (q : ℝ → ℝ) (hq : Continuous q) (x G : ℝ) (hG : G ≠ 0) (h : ∀ p ∈ F, p.1 ≠ x) : Td ((x, G) :: F) q x ≠ T ((x, G) :: F) q x ∧ ContinuousAt (M ((x, G) :: F) q) x ∧ ¬ DifferentiableAt ℝ (M ((x, G) :: F) q) x := by
  have p := prelom ((x, G) :: F) q hq x
  have z : (F.map fun p => if p.1 = x then p.2 else 0).sum = 0 := List.sum_eq_zero fun y hy => by
    obtain ⟨r, hr, rfl⟩ := List.mem_map.1 hy; exact ite_eq_right (h r hr)
  have s : Td ((x, G) :: F) q x - T ((x, G) :: F) q x = G := by rw [p.2.2.1]; simp [z]
  have n : Td ((x, G) :: F) q x ≠ T ((x, G) :: F) q x := fun e => hG (by rw [← s, e, sub_self])
  refine ⟨n, p.2.2.2.1, fun d => n ?_⟩
  exact ((uniqueDiffWithinAt_Ici x).eq_deriv _ p.2.1 d.hasDerivAt.hasDerivWithinAt).trans ((uniqueDiffWithinAt_Iic x).eq_deriv _ d.hasDerivAt.hasDerivWithinAt p.1)
example := napaka_skok [(0, 1), (2, 1)] nic continuous_const 1 (-2) (by norm_num) (by norm_num)

/-! ## Prostoležeči nosilec s točkovno silo -/

/-- Prostoležeči nosilec dolžine L z reakcijama A, B in silo G navzdol na legi a. -/
def nos (A B G a L : ℝ) : List (ℝ × ℝ) := [(0, A), (a, -G), (L, B)]
/-- Ravnotežje določi reakciji.
pomozno -/
theorem nos_r (A B G a L : ℝ) (ha : 0 < a) (hL : a < L) : Ravn (nos A B G a L) nic L ↔ A = G * (L - a) / L ∧ B = G * a / L := by
  have l := ha.trans hL
  simp only [Ravn, Td, M, nos, nic, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, l, l.le, hL, hL.le, le_refl, lt_self_iff_false, ite_true, ite_false, zero_mul, intervalIntegral.integral_zero, eq_div_iff l.ne']
  constructor
  · rintro ⟨h1, h2⟩; have : B = G - A := by linarith
    subst this; constructor <;> linarith
  · rintro ⟨h1, h2⟩; exact ⟨mul_right_cancel₀ l.ne' (by linarith), by linarith⟩
/-- Potek T in M levo in desno od sile.
pomozno -/
theorem nos_t (A B G a L : ℝ) (ha : 0 < a) (hL : a < L) : (∀ x ∈ Icc 0 a, M (nos A B G a L) nic x = A * x) ∧ (∀ x ∈ Icc a L, M (nos A B G a L) nic x = A * x - G * (x - a)) ∧ (∀ x ∈ Ioc 0 a, T (nos A B G a L) nic x = A) ∧
    (∀ x ∈ Ioc a L, T (nos A B G a L) nic x = A - G) ∧ Td (nos A B G a L) nic 0 = A ∧ Td (nos A B G a L) nic a = A - G := by
  have l := ha.trans hL
  refine ⟨fun x hx => ?_, fun x hx => ?_, fun x hx => ?_, fun x hx => ?_, ?_, ?_⟩
  · rcases hx.1.eq_or_lt with e | e
    · rw [← e]; simp [M, nos, nic, not_lt.2 ha.le, not_lt.2 l.le]
    · simp [M, nos, nic, e, not_lt.2 hx.2, not_lt.2 (hx.2.trans hL.le)]
  · rcases hx.1.eq_or_lt with e | e
    · rw [← e]; simp [M, nos, nic, ha, not_lt.2 hL.le]
    · simp [M, nos, nic, e, ha.trans e, not_lt.2 hx.2]; ring
  · simp [T, nos, nic, hx.1, not_lt.2 hx.2, not_lt.2 (hx.2.trans hL.le)]
  · simp [T, nos, nic, hx.1, ha.trans hx.1, not_lt.2 hx.2]; ring
  · simp [Td, nos, nic, not_le.2 ha, not_le.2 l]
  · simp [Td, nos, nic, ha.le, not_le.2 hL]; ring
/-- Največji moment je pod silo in je G a (L − a)/L.
pomozno -/
theorem nos_max (A B G a L : ℝ) (ha : 0 < a) (hL : a < L) (hG : 0 ≤ G) (r : Ravn (nos A B G a L) nic L) : IsGreatest (M (nos A B G a L) nic '' Icc 0 L) (G * a * (L - a) / L) ∧ M (nos A B G a L) nic a = G * a * (L - a) / L := by
  have l := ha.trans hL
  obtain ⟨rA, rB⟩ := (nos_r A B G a L ha hL).1 r
  have t := nos_t A B G a L ha hL
  have m : M (nos A B G a L) nic a = G * a * (L - a) / L := by rw [t.1 a ⟨ha.le, le_rfl⟩, rA]; ring
  refine ⟨⟨⟨a, ⟨ha.le, hL.le⟩, m⟩, ?_⟩, m⟩
  rintro _ ⟨x, hx, rfl⟩
  rw [le_div_iff₀ l]
  have e : A * L = G * (L - a) := by rw [rA]; field_simp
  rcases le_total x a with k | k
  · rw [t.1 x ⟨hx.1, k⟩, show A * x * L = A * L * x by ring, e]
    nlinarith [mul_nonneg (mul_nonneg hG (sub_nonneg.2 hL.le)) (sub_nonneg.2 k)]
  · rw [t.2.1 x ⟨k, hx.2⟩, show (A * x - G * (x - a)) * L = A * L * x - G * (x - a) * L by ring, e]
    nlinarith [mul_nonneg (mul_nonneg hG ha.le) (sub_nonneg.2 k)]
/-- pomozno -/
theorem nos_p {G a L : ℝ} (ha : 0 < a) (hL : a < L) : Ravn (nos (G * (L - a) / L) (G * a / L) G a L) nic L := (nos_r _ _ G a L ha hL).2 ⟨rfl, rfl⟩
/-- pomozno -/
theorem brad : Ravn (nos 450 150 600 0.5 2) nic 2 := (nos_r _ _ _ _ _ (by norm_num) (by norm_num)).2 (by norm_num)
/-- Prostoležeči nosilec s silo navzdol ima povsod med podporama M > 0.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#predznak-m
besedilo: »Pri nosilih s pacientom je tako, zato je tam $M > 0$.« -/
theorem predznak_m (A B G a L x : ℝ) (ha : 0 < a) (hL : a < L) (hG : 0 < G) (r : Ravn (nos A B G a L) nic L) (hx : x ∈ Ioo 0 L) : 0 < M (nos A B G a L) nic x := by
  have l := ha.trans hL
  obtain ⟨rA, rB⟩ := (nos_r A B G a L ha hL).1 r
  have t := nos_t A B G a L ha hL
  have d : 0 < L - a := sub_pos.2 hL
  rcases le_total x a with k | k
  · rw [t.1 x ⟨hx.1.le, k⟩, rA]; have := hx.1; positivity
  · rw [t.2.1 x ⟨k, hx.2.le⟩, rA, show G * (L - a) / L * x - G * (x - a) = G * a * (L - x) / L by field_simp; ring]
    have : 0 < L - x := sub_pos.2 hx.2
    positivity
example := predznak_m 450 150 600 0.5 2 1 (by norm_num) (by norm_num) (by norm_num) brad (by norm_num)
/-- Bradlja: ravnotežje velja natanko za reakciji 450 in 150; pogoj momentov okoli B.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#reakciji
besedilo: »Iz ravnotežja celega droga dobimo reakciji $450\,\text{N}$ v $A$ in $150\,\text{N}$ v $B$ (momenti okoli $B$: $A \cdot 2 = 600 \cdot 1{,}5$)« -/
theorem reakciji (A B : ℝ) : (Ravn (nos A B 600 0.5 2) nic 2 ↔ A = 450 ∧ B = 150) ∧ (Ravn (nos A B 600 0.5 2) nic 2 → A * 2 = 600 * 1.5) := by
  have h : Ravn (nos A B 600 0.5 2) nic 2 ↔ A = 450 ∧ B = 150 := by rw [nos_r _ _ _ _ _ (by norm_num) (by norm_num)]; norm_num
  exact ⟨h, fun r => by rw [(h.1 r).1]; norm_num⟩
example := (reakciji 450 150).2 brad
/-- pomozno -/
theorem brad_t : (∀ x ∈ Icc (0 : ℝ) 0.5, M (nos 450 150 600 0.5 2) nic x = 450 * x) ∧ (∀ x ∈ Icc (0.5 : ℝ) 2, M (nos 450 150 600 0.5 2) nic x = 450 * x - 600 * (x - 0.5)) ∧ (∀ x ∈ Ioc (0 : ℝ) 0.5, T (nos 450 150 600 0.5 2) nic x = 450) ∧
    (∀ x ∈ Ioc (0.5 : ℝ) 2, T (nos 450 150 600 0.5 2) nic x = 450 - 600) ∧ Td (nos 450 150 600 0.5 2) nic 0 = 450 ∧ Td (nos 450 150 600 0.5 2) nic 0.5 = 450 - 600 := nos_t 450 150 600 0.5 2 (by norm_num) (by norm_num)
/-- Vrstica tabele pri sili: vrednosti tik levo in tik desno ter moment.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#tabela-sila
besedilo: »| 0,5 | 450 / −150 | 225 |« -/
theorem tabela_sila : T (nos 450 150 600 0.5 2) nic 0.5 = 450 ∧ Td (nos 450 150 600 0.5 2) nic 0.5 = -150 ∧ M (nos 450 150 600 0.5 2) nic 0.5 = 225 := by
  rw [brad_t.2.2.1 _ (by norm_num), brad_t.2.2.2.2.2, brad_t.1 _ (by norm_num)]; norm_num
/-- Ostale vrstice tabele.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#tabela-ostalo
besedilo: »| 1,0 | −150 | 150 |« -/
theorem tabela_ostalo : T (nos 450 150 600 0.5 2) nic 1 = -150 ∧ M (nos 450 150 600 0.5 2) nic 1 = 150 ∧ T (nos 450 150 600 0.5 2) nic 1.5 = -150 ∧ M (nos 450 150 600 0.5 2) nic 1.5 = 75 ∧ T (nos 450 150 600 0.5 2) nic 2 = -150 ∧ M (nos 450 150 600 0.5 2) nic 2 = 0 ∧
    Td (nos 450 150 600 0.5 2) nic 0 = 450 ∧ M (nos 450 150 600 0.5 2) nic 0 = 0 := by
  rw [brad_t.2.2.2.1 1 (by norm_num), brad_t.2.2.2.1 1.5 (by norm_num), brad_t.2.2.2.1 2 (by norm_num), brad_t.2.1 1 (by norm_num), brad_t.2.1 1.5 (by norm_num), brad_t.2.1 2 (by norm_num), brad_t.1 0 (by norm_num), brad_t.2.2.2.2.1]; norm_num
/-- Vrednosti pri x = 0,5 sta levi in desni limiti T.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#limiti
besedilo: »Pri $x = 0{,}5\,\text{m}$ sta zapisani vrednosti tik levo in tik desno od sile.« -/
theorem limiti : Tendsto (T (nos 450 150 600 0.5 2) nic) (𝓝[<] 0.5) (𝓝 450) ∧ Tendsto (T (nos 450 150 600 0.5 2) nic) (𝓝[>] 0.5) (𝓝 (-150)) := by
  constructor
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [Ioo_mem_nhdsLT (show (0 : ℝ) < 0.5 by norm_num)] with x hx using (brad_t.2.2.1 x ⟨hx.1, hx.2.le⟩).symm
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [Ioo_mem_nhdsGT (show (0.5 : ℝ) < 2 by norm_num)] with x hx
    rw [brad_t.2.2.2.1 x ⟨hx.1, hx.2.le⟩]; norm_num
/-- Diagram T je stopnica.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#stopnica
besedilo: »**Diagram $T$** je stopnica: od $A$ do bremena je ravna črta na višini $+450$, pod silo pade za točno $600$ na $-150$ in tako ostane do $B$.« -/
theorem stopnica : (∀ x ∈ Ioc (0 : ℝ) 0.5, T (nos 450 150 600 0.5 2) nic x = 450) ∧ (∀ x ∈ Ioc (0.5 : ℝ) 2, T (nos 450 150 600 0.5 2) nic x = -150) ∧ T (nos 450 150 600 0.5 2) nic 0.5 - Td (nos 450 150 600 0.5 2) nic 0.5 = 600 :=
  ⟨brad_t.2.2.1, fun x hx => by rw [brad_t.2.2.2.1 x hx]; norm_num, by rw [tabela_sila.1, tabela_sila.2.1]; norm_num⟩
example := stopnica.1 0.2 (by norm_num)
/-- Diagram M: dve daljici z vrhom 225 pod silo, brez skoka.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#dve-daljici
besedilo: »**Diagram $M$** sestavljata dve daljici: od $0$ v $A$ se dvigne do vrha $225\,\text{N·m}$ pod silo, nato enakomerno pade na $0$ v $B$. Pod silo ima oster vrh, ne skoka.« -/
theorem dve_daljici : (∀ x ∈ Icc (0 : ℝ) 0.5, M (nos 450 150 600 0.5 2) nic x = 450 * x) ∧ (∀ x ∈ Icc (0.5 : ℝ) 2, M (nos 450 150 600 0.5 2) nic x = 150 * (2 - x)) ∧ IsGreatest (M (nos 450 150 600 0.5 2) nic '' Icc 0 2) 225 ∧
    M (nos 450 150 600 0.5 2) nic 0.5 = 225 ∧ ContinuousAt (M (nos 450 150 600 0.5 2) nic) 0.5 := by
  refine ⟨brad_t.1, fun x hx => by rw [brad_t.2.1 x hx]; ring, ?_, tabela_sila.2.2, (prelom _ _ continuous_const _).2.2.2.1⟩
  have := (nos_max 450 150 600 0.5 2 (by norm_num) (by norm_num) (by norm_num) brad).1
  norm_num at this ⊢; exact this
example := dve_daljici.2.1 1 (by norm_num)
/-- Naklon diagrama M je prečna sila, na vsaki strani posebej.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#naklon
besedilo: »Iz stolpca $T$. Levo od sile je $T = 450\,\text{N}$ in $M$ zraste za $450\,\text{N·m}$ na meter ($225$ na $0{,}5\,\text{m}$). Desno je $T = -150\,\text{N}$ in $M$ pada za $150\,\text{N·m}$ na meter. Naklon diagrama $M$ je kar prečna sila.« -/
theorem naklon : (∀ x ∈ Ioo (0 : ℝ) 0.5, HasDerivAt (M (nos 450 150 600 0.5 2) nic) 450 x) ∧ (225 / 0.5 : ℝ) = 450 ∧ (∀ x ∈ Ioo (0.5 : ℝ) 2, HasDerivAt (M (nos 450 150 600 0.5 2) nic) (-150) x) := by
  refine ⟨fun x hx => ?_, by norm_num, fun x hx => ?_⟩
  · have := (zvezi (nos 450 150 600 0.5 2) nic continuous_const x (by simp only [nos, List.forall_mem_cons]; exact ⟨hx.1.ne, hx.2.ne', by linarith [hx.2], by simp⟩)).2
    rwa [stopnica.1 x ⟨hx.1, hx.2.le⟩] at this
  · have := (zvezi (nos 450 150 600 0.5 2) nic continuous_const x (by simp only [nos, List.forall_mem_cons]; exact ⟨by linarith [hx.1], hx.1.ne, hx.2.ne', by simp⟩)).2
    rwa [stopnica.2.1 x ⟨hx.1, hx.2.le⟩] at this
example := naklon.2.2 1 (by norm_num)

/-! ## Primer 1 -/

/-- Sila na sredini: reakciji in največji moment.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#sredina
besedilo: »$A_y = B_y = \dfrac{F}{2}$, $\quad M_{\max} = A_y \cdot \dfrac{L}{2} = \dfrac{F L}{4}$« -/
theorem sredina (A B G L : ℝ) (hL : 0 < L) (hG : 0 ≤ G) (r : Ravn (nos A B G (L / 2) L) nic L) : A = G / 2 ∧ B = G / 2 ∧ IsGreatest (M (nos A B G (L / 2) L) nic '' Icc 0 L) (A * (L / 2)) ∧ A * (L / 2) = G * L / 4 ∧ M (nos A B G (L / 2) L) nic (L / 2) = G * L / 4 := by
  obtain ⟨a, b⟩ := (nos_r A B G (L / 2) L (by positivity) (by linarith)).1 r
  have m := nos_max A B G (L / 2) L (by positivity) (by linarith) hG r
  have a' : A = G / 2 := by rw [a]; field_simp; ring
  have e : G * (L / 2) * (L - L / 2) / L = G * L / 4 := by field_simp; ring
  rw [e] at m
  have f : A * (L / 2) = G * L / 4 := by rw [a']; ring
  exact ⟨a', by rw [b]; field_simp, by rw [f]; exact m.1, f, m.2⟩
/-- pomozno -/
theorem p1 : Ravn (nos 400 400 800 1 2) nic 2 := (nos_r _ _ _ _ _ (by norm_num) (by norm_num)).2 (by norm_num)
example := sredina 400 400 800 2 (by norm_num) (by norm_num) (by rw [div_self two_ne_zero]; exact p1)
/-- 1. Reakciji.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p1-reakciji
besedilo: »Breme je na sredini, zato je zaradi simetrije $A_y = B_y = \dfrac{800\,\text{N}}{2} = 400\,\text{N}$.« -/
theorem p1_reakciji (A B : ℝ) : (Ravn (nos A B 800 1 2) nic 2 ↔ A = 800 / 2 ∧ B = 800 / 2) ∧ (800 / 2 : ℝ) = 400 := by rw [nos_r _ _ _ _ _ (by norm_num) (by norm_num)]; norm_num
/-- 2. Prečna sila na obeh polovicah.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p1-precna
besedilo: »Levo od sredine je na levem delu le $A_y$, torej $T = 400\,\text{N}$; desno se doda sila navzdol: $T = 400 - 800 = -400\,\text{N}$.« -/
theorem p1_precna : (∀ x ∈ Ioc (0 : ℝ) 1, T (nos 400 400 800 1 2) nic x = 400) ∧ (∀ x ∈ Ioc (1 : ℝ) 2, T (nos 400 400 800 1 2) nic x = 400 - 800) ∧ (400 - 800 : ℝ) = -400 := by
  have t := nos_t 400 400 800 1 2 (by norm_num) (by norm_num)
  exact ⟨t.2.2.1, t.2.2.2.1, by norm_num⟩
example := p1_precna.1 0.5 (by norm_num)
/-- 4. Največji moment.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p1-moment
besedilo: »$M_{\max} = 400\,\text{N} \cdot 1\,\text{m} = 400\,\text{N·m}$.« -/
theorem p1_moment : IsGreatest (M (nos 400 400 800 1 2) nic '' Icc 0 2) (400 * 1) ∧ (400 * 1 : ℝ) = 400 := by
  have m := (nos_max 400 400 800 1 2 (by norm_num) (by norm_num) (by norm_num) p1).1
  norm_num at m ⊢; exact m
/-- 5. Odgovor.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p1-odgovor
besedilo: »Odgovor: prečna sila je $\pm 400\,\text{N}$, največji upogibni moment $400\,\text{N·m}$ deluje na sredini droga.« -/
theorem p1_odgovor (A B : ℝ) (r : Ravn (nos A B 800 1 2) nic 2) : (∀ x ∈ Ioc (0 : ℝ) 2, |T (nos A B 800 1 2) nic x| = 400) ∧ IsGreatest (M (nos A B 800 1 2) nic '' Icc 0 2) 400 ∧ M (nos A B 800 1 2) nic 1 = 400 := by
  obtain ⟨rfl, rfl⟩ : A = 400 ∧ B = 400 := by have := (p1_reakciji A B).1.1 r; norm_num at this; exact this
  refine ⟨fun x hx => ?_, by have := p1_moment.1; rwa [mul_one] at this, by rw [(nos_t 400 400 800 1 2 (by norm_num) (by norm_num)).1 1 (by norm_num)]; norm_num⟩
  rcases le_or_gt x 1 with k | k
  · rw [p1_precna.1 x ⟨hx.1, k⟩]; norm_num
  · rw [p1_precna.2.1 x ⟨k, hx.2⟩]; norm_num
example := p1_odgovor 400 400 p1

/-! ## Stalna zvezna obremenitev -/

/-- pomozno -/
theorem ic (c x : ℝ) : (∫ s in (0 : ℝ)..x, (fun _ => c) s) = c * x ∧ (∫ s in (0 : ℝ)..x, (fun _ => c) s * (x - s)) = c * x ^ 2 / 2 := by
  refine ⟨by simp; ring, ?_⟩
  simp only
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (by simp) (by simp), integral_id, intervalIntegral.integral_const, smul_eq_mul]; ring
/-- Konzola od prostega konca (x = 0): sila G navzdol na koncu in stalna q. -/
def konz (G : ℝ) : List (ℝ × ℝ) := [(0, -G)]
/-- Konzola s silo na prostem koncu in enakomerno težo.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#konzola-potek
besedilo: »Os $x$ teče od prostega konca: $T(x) = -F - q x$, $\quad M(x) = -F x - \dfrac{q x^2}{2}$« -/
theorem konzola_potek (G c x : ℝ) (hx : 0 < x) : T (konz G) (fun _ => c) x = -G - c * x ∧ M (konz G) (fun _ => c) x = -G * x - c * x ^ 2 / 2 := by
  rw [T, M, (ic c x).1, (ic c x).2]; simp [konz, hx]
example := konzola_potek 15 20 0.5 (by norm_num)
/-- pomozno -/
theorem konz_m (G c x : ℝ) (hx : 0 ≤ x) : M (konz G) (fun _ => c) x = -G * x - c * x ^ 2 / 2 := by
  rcases hx.eq_or_lt with e | e
  · rw [← e]; simp [M, konz]
  · exact (konzola_potek G c x e).2
/-- pomozno -/
theorem konz_max (G c L : ℝ) (hG : 0 ≤ G) (hc : 0 ≤ c) (hL : 0 ≤ L) : IsGreatest ((fun x => |M (konz G) (fun _ => c) x|) '' Icc 0 L) (G * L + c * L ^ 2 / 2) ∧ |M (konz G) (fun _ => c) L| = G * L + c * L ^ 2 / 2 := by
  have e : ∀ x, 0 ≤ x → |M (konz G) (fun _ => c) x| = G * x + c * x ^ 2 / 2 := fun x hx => by
    rw [konz_m G c x hx, show -G * x - c * x ^ 2 / 2 = -(G * x + c * x ^ 2 / 2) by ring, abs_neg, abs_of_nonneg (by positivity)]
  refine ⟨⟨⟨L, ⟨hL, le_rfl⟩, e L hL⟩, ?_⟩, e L hL⟩
  rintro _ ⟨x, hx, rfl⟩
  simp only [e x hx.1]
  have h1 := hx.1; have h2 := hx.2
  gcongr
/-- Konzola s silo na koncu: |M| je sila krat ročica, pod silo nič, največji v vpetju; |T| je povsod enaka sili.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#konzola-vpetje
besedilo: »V vpetju. Moment v prerezu je sila krat ročica do prereza. Pod silo je ročica nič, v vpetju pa je najdaljša, enaka dolžini konzole. Zato je v vpetju $|M|$ največji; $|T|$ je vzdolž vse konzole enaka sili.« -/
theorem konzola_vpetje (G L : ℝ) (hG : 0 ≤ G) (hL : 0 ≤ L) : (∀ x ∈ Icc 0 L, |M (konz G) nic x| = G * x) ∧ M (konz G) nic 0 = 0 ∧ IsGreatest ((fun x => |M (konz G) nic x|) '' Icc 0 L) (G * L) ∧ |M (konz G) nic L| = G * L ∧ ∀ x ∈ Ioc 0 L, |T (konz G) nic x| = G := by
  have m := fun y (hy : 0 ≤ y) => konz_max G 0 y hG le_rfl hy
  simp only [zero_mul, zero_div, add_zero] at m
  refine ⟨fun x hx => (m x hx.1).2, by simp [M, konz, nic], (m L hL).1, (m L hL).2, fun x hx => ?_⟩
  rw [show nic = fun _ => (0 : ℝ) from rfl, (konzola_potek G 0 x hx.1).1, zero_mul, sub_zero, abs_neg, abs_of_nonneg hG]
example := konzola_vpetje 50 0.6 (by norm_num) (by norm_num)
/-- Napaka »pod bremenom«: tam je moment nič, v vpetju pa največji in različen od nič.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#napaka-konzola
besedilo: »Pod silo je ročica do prereza nič, zato je tam $M = 0$. Največji $|M|$ je v vpetju.« -/
theorem napaka_konzola (G L : ℝ) (hG : 0 < G) (hL : 0 < L) : M (konz G) nic 0 = 0 ∧ IsGreatest ((fun x => |M (konz G) nic x|) '' Icc 0 L) |M (konz G) nic L| ∧ 0 < |M (konz G) nic L| ∧ ∀ x ∈ Ico 0 L, |M (konz G) nic x| < |M (konz G) nic L| := by
  have k := konzola_vpetje G L hG.le hL.le
  refine ⟨k.2.1, by rw [k.2.2.2.1]; exact k.2.2.1, by rw [k.2.2.2.1]; positivity, fun x hx => ?_⟩
  rw [k.1 x ⟨hx.1, hx.2.le⟩, k.2.2.2.1]; exact mul_lt_mul_of_pos_left hx.2 hG
example := napaka_konzola 50 0.6 (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- 2. Prečna sila v vpetju.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p2-t-vpetje
besedilo: »V vpetju: $T = -15 - 20 \cdot 0{,}5 = -25\,\text{N}$.« -/
theorem p2_t_vpetje : T (konz 15) (fun _ => 20) 0.5 = -15 - 20 * 0.5 ∧ (-15 - 20 * 0.5 : ℝ) = -25 := ⟨(konzola_potek 15 20 0.5 (by norm_num)).1, by norm_num⟩
/-- 3. Moment v vpetju.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p2-m-vpetje
besedilo: »V vpetju: $M = -15 \cdot 0{,}5 - 20 \cdot 0{,}5^2 / 2 = -10\,\text{N·m}$.« -/
theorem p2_m_vpetje : M (konz 15) (fun _ => 20) 0.5 = -15 * 0.5 - 20 * 0.5 ^ 2 / 2 ∧ (-15 * 0.5 - 20 * 0.5 ^ 2 / 2 : ℝ) = -10 := ⟨(konzola_potek 15 20 0.5 (by norm_num)).2, by norm_num⟩
/-- 4. Na sredini.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p2-sredina
besedilo: »Na sredini: $T = -15 - 20 \cdot 0{,}25 = -20\,\text{N}$ in $M = -15 \cdot 0{,}25 - 20 \cdot 0{,}25^2 / 2 = -4{,}375\,\text{N·m}$.« -/
theorem p2_sredina : T (konz 15) (fun _ => 20) 0.25 = -15 - 20 * 0.25 ∧ (-15 - 20 * 0.25 : ℝ) = -20 ∧ M (konz 15) (fun _ => 20) 0.25 = -15 * 0.25 - 20 * 0.25 ^ 2 / 2 ∧ (-15 * 0.25 - 20 * 0.25 ^ 2 / 2 : ℝ) = -4.375 :=
  ⟨(konzola_potek 15 20 0.25 (by norm_num)).1, by norm_num, (konzola_potek 15 20 0.25 (by norm_num)).2, by norm_num⟩
/-- 6. Odgovor; moment na sredini je manj kot polovica momenta v vpetju.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p2-odgovor
besedilo: »v vpetju je $|T| = 25\,\text{N}$ in $|M| = 10\,\text{N·m}$; na sredini $|T| = 20\,\text{N}$ in $|M| \approx 4{,}4\,\text{N·m}$. Moment na sredini je manj kot polovica momenta v vpetju,« -/
theorem p2_odgovor : |T (konz 15) (fun _ => 20) 0.5| = 25 ∧ |M (konz 15) (fun _ => 20) 0.5| = 10 ∧ |T (konz 15) (fun _ => 20) 0.25| = 20 ∧ |(|M (konz 15) (fun _ => 20) 0.25|) - 4.4| < 0.05 ∧ |M (konz 15) (fun _ => 20) 0.25| < |M (konz 15) (fun _ => 20) 0.5| / 2 := by
  rw [p2_t_vpetje.1, p2_m_vpetje.1, p2_sredina.1, p2_sredina.2.2.1]
  norm_num [abs_of_neg, abs_of_pos]

/-! ## Primer 3: enakomerna obremenitev -/

/-- Prostoležeči nosilec brez točkovnih bremen. -/
def pro (A B L : ℝ) : List (ℝ × ℝ) := [(0, A), (L, B)]
/-- pomozno -/
theorem pro_t (A B c L x : ℝ) (h : x ∈ Icc 0 L) : (0 < x → T (pro A B L) (fun _ => c) x = A - c * x) ∧ M (pro A B L) (fun _ => c) x = A * x - c * x ^ 2 / 2 := by
  rw [T, M, (ic c x).1, (ic c x).2]
  rcases h.1.eq_or_lt with e | e
  · rw [← e]; simp [pro, not_lt.2 (e ▸ h.2)]
  · simp [pro, e, not_lt.2 h.2]
/-- pomozno -/
theorem pro_r (A B c L : ℝ) (hL : 0 < L) : Ravn (pro A B L) (fun _ => c) L ↔ A = c * L / 2 ∧ B = c * L / 2 := by
  rw [Ravn, Td, (ic c L).1, (pro_t A B c L L ⟨hL.le, le_rfl⟩).2]
  simp only [pro, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, hL.le, le_refl, ite_true]
  constructor
  · rintro ⟨h1, h2⟩
    have : A = c * L / 2 := mul_right_cancel₀ hL.ne' (by linarith)
    exact ⟨this, by linarith⟩
  · rintro ⟨rfl, rfl⟩; constructor <;> ring
/-- pomozno -/
theorem pro_max (A B c L : ℝ) (hL : 0 < L) (hc : 0 ≤ c) (r : Ravn (pro A B L) (fun _ => c) L) : IsGreatest (M (pro A B L) (fun _ => c) '' Icc 0 L) (c * L ^ 2 / 8) ∧ M (pro A B L) (fun _ => c) (L / 2) = c * L ^ 2 / 8 := by
  obtain ⟨rfl, rfl⟩ := (pro_r A B c L hL).1 r
  have m : M (pro (c * L / 2) (c * L / 2) L) (fun _ => c) (L / 2) = c * L ^ 2 / 8 := by rw [(pro_t _ _ c L (L / 2) ⟨by positivity, by linarith⟩).2]; ring
  refine ⟨⟨⟨L / 2, ⟨by positivity, by linarith⟩, m⟩, ?_⟩, m⟩
  rintro _ ⟨x, hx, rfl⟩
  rw [(pro_t _ _ c L x hx).2]; nlinarith [mul_nonneg hc (sq_nonneg (x - L / 2))]
/-- pomozno -/
theorem pro_p (c L : ℝ) (hL : 0 < L) : Ravn (pro (c * L / 2) (c * L / 2) L) (fun _ => c) L := (pro_r _ _ c L hL).2 ⟨rfl, rfl⟩
/-- Največji moment in iz njega dopustna obremenitev.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p3-formula
besedilo: »$M_{\max} = \dfrac{q L^2}{8}$, torej $q_{\max} = \dfrac{8 M_{\mathrm{dop}}}{L^2}$« -/
theorem p3_formula (A B c L D : ℝ) (hL : 0 < L) (hc : 0 ≤ c) (r : Ravn (pro A B L) (fun _ => c) L) : IsGreatest (M (pro A B L) (fun _ => c) '' Icc 0 L) (c * L ^ 2 / 8) ∧ ((∀ x ∈ Icc 0 L, M (pro A B L) (fun _ => c) x ≤ D) ↔ c ≤ 8 * D / L ^ 2) := by
  have m := (pro_max A B c L hL hc r).1
  refine ⟨m, ?_⟩
  rw [le_div_iff₀ (by positivity)]
  constructor
  · intro h; obtain ⟨x, hx, e⟩ := m.1; linarith [h x hx]
  · intro h x hx; linarith [m.2 ⟨x, hx, rfl⟩]
example := p3_formula _ _ 600 2 300 (by norm_num) (by norm_num) (pro_p 600 2 (by norm_num))
/-- 1. Reakciji in vrh parabole na sredini, kjer je T = 0.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p3-reakciji
besedilo: »Reakciji sta $\dfrac{qL}{2}$. Na sredini je $T = \dfrac{qL}{2} - q\dfrac{L}{2} = 0$, zato je tam vrh parabole.« -/
theorem p3_reakciji (A B c L : ℝ) (hL : 0 < L) (hc : 0 ≤ c) (r : Ravn (pro A B L) (fun _ => c) L) : A = c * L / 2 ∧ B = c * L / 2 ∧ T (pro A B L) (fun _ => c) (L / 2) = c * L / 2 - c * (L / 2) ∧ c * L / 2 - c * (L / 2) = 0 ∧ IsGreatest (M (pro A B L) (fun _ => c) '' Icc 0 L) (M (pro A B L) (fun _ => c) (L / 2)) := by
  have m := pro_max A B c L hL hc r
  obtain ⟨rfl, rfl⟩ := (pro_r A B c L hL).1 r
  exact ⟨rfl, rfl, (pro_t _ _ c L (L / 2) ⟨by positivity, by linarith⟩).1 (by positivity), by ring, by rw [m.2]; exact m.1⟩
example := p3_reakciji _ _ 600 2 (by norm_num) (by norm_num) (pro_p 600 2 (by norm_num))
/-- 2. Moment na sredini iz reakcije in polovice bremena.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p3-moment
besedilo: »Moment na sredini: reakcija krat $\dfrac{L}{2}$ minus polovica bremena krat $\dfrac{L}{4}$, kar da $\dfrac{qL^2}{4} - \dfrac{qL^2}{8} = \dfrac{qL^2}{8}$.« -/
theorem p3_moment (A B c L : ℝ) (hL : 0 < L) (r : Ravn (pro A B L) (fun _ => c) L) : M (pro A B L) (fun _ => c) (L / 2) = A * (L / 2) - c * L / 2 * (L / 4) ∧ A * (L / 2) - c * L / 2 * (L / 4) = c * L ^ 2 / 4 - c * L ^ 2 / 8 ∧ c * L ^ 2 / 4 - c * L ^ 2 / 8 = c * L ^ 2 / 8 := by
  obtain ⟨rfl, rfl⟩ := (pro_r A B c L hL).1 r
  exact ⟨by rw [(pro_t _ _ c L (L / 2) ⟨by positivity, by linarith⟩).2]; ring, by ring, by ring⟩
example := p3_moment _ _ 600 2 (by norm_num) (pro_p 600 2 (by norm_num))
/-- 3. Največja dovoljena obremenitev.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p3-dopustna
besedilo: »Obrnemo zvezo: $q_{\max} = \dfrac{8 \cdot 300}{2^2} = 600\,\text{N/m}$.« -/
theorem p3_dopustna : IsGreatest {c : ℝ | 0 ≤ c ∧ ∀ x ∈ Icc (0 : ℝ) 2, M (pro (c * 2 / 2) (c * 2 / 2) 2) (fun _ => c) x ≤ 300} (8 * 300 / 2 ^ 2) ∧ (8 * 300 / 2 ^ 2 : ℝ) = 600 := by
  refine ⟨⟨⟨by norm_num, ?_⟩, fun c hc => ?_⟩, by norm_num⟩
  · exact (p3_formula _ _ (8 * 300 / 2 ^ 2) 2 300 (by norm_num) (by norm_num) (pro_p _ 2 (by norm_num))).2.2 le_rfl
  · exact (p3_formula _ _ c 2 300 (by norm_num) hc.1 (pro_p c 2 (by norm_num))).2.1 hc.2
/-- 4. Skupna sila.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p3-skupna
besedilo: »Skupna sila: $F = 600 \cdot 2 = 1200\,\text{N}$.« -/
theorem p3_skupna : (∫ _ in (0 : ℝ)..2, (600 : ℝ)) = 600 * 2 ∧ (600 * 2 : ℝ) = 1200 := by norm_num
/-- 5. Odgovor.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p3-odgovor
besedilo: »drog sme nositi največ $600\,\text{N/m}$, skupaj $1200\,\text{N}$« -/
theorem p3_odgovor (c : ℝ) (hc : 0 ≤ c) : ((∀ x ∈ Icc (0 : ℝ) 2, M (pro (c * 2 / 2) (c * 2 / 2) 2) (fun _ => c) x ≤ 300) ↔ c ≤ 600) ∧ (c ≤ 600 ↔ c * 2 ≤ 1200) := by
  refine ⟨?_, by constructor <;> intro h <;> linarith⟩
  rw [(p3_formula _ _ c 2 300 (by norm_num) hc (pro_p c 2 (by norm_num))).2]; norm_num
example := p3_odgovor 600 (by norm_num)

/-! ## Primer 4: poševna sila -/

/-- Vodoravne sile: podpora A z reakcijo R in vodoravna komponenta H na sredini; v B vodoravne reakcije ni. -/
def vod (R H a : ℝ) : List (ℝ × ℝ) := [(0, R), (a, H)]
/-- Vodoravno ravnotežje določi reakcijo v A, osna sila je H levo od bremena in nič desno.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#osna
besedilo: »vodoravna komponenta ne vpliva na $M$, napne pa del nosilca do nepomične podpore.« -/
theorem osna (R G t A B a L : ℝ) (ha : 0 < a) (hL : a < L) (h : N (vod R (G * cos t) a) L = 0) (r : Ravn (nos A B (G * sin t) a L) nic L) : R = -(G * cos t) ∧ (∀ x ∈ Ioc 0 a, N (vod R (G * cos t) a) x = G * cos t) ∧ (∀ x ∈ Ioc a L, N (vod R (G * cos t) a) x = 0) ∧
    M (nos A B (G * sin t) a L) nic a = G * sin t * a * (L - a) / L := by
  have e : R = -(G * cos t) := by simp [N, vod, hL, ha.trans hL] at h; linarith
  refine ⟨e, fun x hx => ?_, fun x hx => ?_, ?_⟩
  · simp [N, vod, hx.1, not_lt.2 hx.2, e]
  · simp [N, vod, hx.1, ha.trans hx.1, e]
  · rw [(nos_t A B _ a L ha hL).1 a ⟨ha.le, le_rfl⟩, ((nos_r A B _ a L ha hL).1 r).1]; ring
example := osna (-(500 * cos 0)) 500 0 _ _ 0.6 1.2 (by norm_num) (by norm_num) (by norm_num [N, vod]) (nos_p (by norm_num) (by norm_num))
/-- Komponenti sile (kot z vodoravnico) in moment navpične komponente na sredini.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p4-formula
besedilo: »$F_x = F\cos\alpha$, $\quad F_y = F\sin\alpha$, $\quad M_{\max} = \dfrac{F_y L}{4}$« -/
theorem p4_formula (Gx Gy G t A B L : ℝ) (hG : 0 < G) (ht : t ∈ Icc 0 (π / 2)) (hL : 0 < L) (hx : cos t = Gx / G) (hy : sin t = Gy / G) (r : Ravn (nos A B Gy (L / 2) L) nic L) : Gx = G * cos t ∧ Gy = G * sin t ∧ IsGreatest (M (nos A B Gy (L / 2) L) nic '' Icc 0 L) (Gy * L / 4) := by
  have y : Gy = G * sin t := by rw [hy]; field_simp
  refine ⟨by rw [hx]; field_simp, y, ?_⟩
  have s := sredina A B Gy L hL (by rw [y]; exact mul_nonneg hG.le (sin_nonneg_of_nonneg_of_le_pi ht.1 (by linarith [ht.2, pi_pos]))) r
  rw [← s.2.2.2.1]; exact s.2.2.1
example := p4_formula 500 0 500 0 _ _ 1.2 (by norm_num) ⟨le_rfl, by positivity⟩ (by norm_num) (by norm_num) (by norm_num) (nos_p (by norm_num) (by norm_num))
/-- pomozno -/
theorem k3 : 1.732 < √3 ∧ √3 < 1.7321 := ⟨lt_sqrt_of_sq_lt (by norm_num), (sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- 1. Komponenti (30° = π/6).
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p4-komponenti
besedilo: »Komponenti: $F_x = 500 \cdot \cos 30° \approx 433\,\text{N}$ proti $B$, $F_y = 500 \cdot \sin 30° = 250\,\text{N}$ navzdol.« -/
theorem p4_komponenti : |500 * cos (π / 6) - 433| < 0.5 ∧ 500 * sin (π / 6) = 250 := by
  rw [cos_pi_div_six, sin_pi_div_six]
  exact ⟨by rw [abs_lt]; constructor <;> linarith [k3.1, k3.2], by norm_num⟩
/-- 2. Vodoravna reakcija v A kaže stran od B.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p4-reakcija
besedilo: »Vodoravno komponento lahko prevzame le $A$: $A_x = 433\,\text{N}$ v smeri stran od $B$.« -/
theorem p4_reakcija (R : ℝ) (h : N (vod R (500 * cos (π / 6)) 0.6) 1.2 = 0) : R < 0 ∧ |(|R|) - 433| < 0.5 := by
  have e : R = -(500 * cos (π / 6)) := by norm_num [N, vod] at h; rw [cos_pi_div_six]; linarith
  have k := abs_lt.1 p4_komponenti.1
  have n : R < 0 := by linarith
  exact ⟨n, by rw [abs_of_neg n, e, neg_neg]; exact p4_komponenti.1⟩
example := p4_reakcija (-(500 * cos (π / 6))) (by norm_num [N, vod])
/-- 3. Osna sila: nateg levo, nič desno.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p4-osna
besedilo: »Na levi polovici rez »vleče« levi kos proti desni: $N = 433\,\text{N}$ (nateg). Desno od sile ni vodoravnih sil, zato $N = 0$.« -/
theorem p4_osna (R : ℝ) (h : N (vod R (500 * cos (π / 6)) 0.6) 1.2 = 0) : (∀ x ∈ Ioc (0 : ℝ) 0.6, 0 < N (vod R (500 * cos (π / 6)) 0.6) x ∧ |N (vod R (500 * cos (π / 6)) 0.6) x - 433| < 0.5) ∧ ∀ x ∈ Ioc (0.6 : ℝ) 1.2, N (vod R (500 * cos (π / 6)) 0.6) x = 0 := by
  have o := osna R 500 (π / 6) _ _ 0.6 1.2 (by norm_num) (by norm_num) h (nos_p (by norm_num) (by norm_num))
  have k := abs_lt.1 p4_komponenti.1
  exact ⟨fun x hx => by rw [o.2.1 x hx]; exact ⟨by linarith, p4_komponenti.1⟩, o.2.2.1⟩
example := p4_osna (-(500 * cos (π / 6))) (by norm_num [N, vod])
/-- 4. Navpični reakciji.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p4-navpicni
besedilo: »Navpično: $A_y = B_y = 125\,\text{N}$« -/
theorem p4_navpicni (A B : ℝ) : Ravn (nos A B (500 * sin (π / 6)) 0.6 1.2) nic 1.2 ↔ A = 125 ∧ B = 125 := by
  rw [p4_komponenti.2, nos_r _ _ _ _ _ (by norm_num) (by norm_num)]; norm_num
/-- Skok T in največji moment na sredini.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#p4-moment
besedilo: »Na sredini, kjer $T$ skoči s $+125$ na $-125\,\text{N}$: $M_{\max} = 125\,\text{N} \cdot 0{,}6\,\text{m} = 75\,\text{N·m}$. Vodoravna komponenta na $M$ ne vpliva, ker deluje vzdolž osi.« -/
theorem p4_moment (A B : ℝ) (r : Ravn (nos A B (500 * sin (π / 6)) 0.6 1.2) nic 1.2) : T (nos A B 250 0.6 1.2) nic 0.6 = 125 ∧ Td (nos A B 250 0.6 1.2) nic 0.6 = -125 ∧ IsGreatest (M (nos A B 250 0.6 1.2) nic '' Icc 0 1.2) (125 * 0.6) ∧ M (nos A B 250 0.6 1.2) nic 0.6 = 125 * 0.6 ∧ (125 * 0.6 : ℝ) = 75 := by
  obtain ⟨rfl, rfl⟩ := (p4_navpicni A B).1 r
  rw [p4_komponenti.2] at r
  have t := nos_t 125 125 250 0.6 1.2 (by norm_num) (by norm_num)
  have m := nos_max 125 125 250 0.6 1.2 (by norm_num) (by norm_num) (by norm_num) r
  rw [show (250 * 0.6 * (1.2 - 0.6) / 1.2 : ℝ) = 125 * 0.6 by norm_num] at m
  exact ⟨t.2.2.1 _ (by norm_num), by rw [t.2.2.2.2.2]; norm_num, m.1, m.2, by norm_num⟩
example := p4_moment 125 125 ((p4_navpicni 125 125).2 ⟨rfl, rfl⟩)

/-! ## Pogoste napake in povzetek -/

/-- Napačna računa q L · L/2 in (q L/2)(L/2) dasta qL²/2 oziroma qL²/4; pravilna vrednost je qL²/8, v rez šteje le obremenitev levega dela z ročico x/2.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#napaka-zvezna
besedilo: »Kdor vzame $qL$ z ročico $L/2$ ne glede na lego reza, dobi pri prostoležečem nosilcu $qL^2/2$ ali $qL^2/4$ namesto $qL^2/8$. V rez šteje le del $q$ na izbrani strani, z ročico do središča tega dela.« -/
theorem napaka_zvezna (c L m : ℝ) (hL : 0 < L) (hc : 0 < c) (h : IsGreatest (M (pro (c * L / 2) (c * L / 2) L) (fun _ => c) '' Icc 0 L) m) : c * L * (L / 2) = c * L ^ 2 / 2 ∧ c * L / 2 * (L / 2) = c * L ^ 2 / 4 ∧ m = c * L ^ 2 / 8 ∧ m ≠ c * L ^ 2 / 2 ∧ m ≠ c * L ^ 2 / 4 ∧
    ∀ x, (∫ s in (0 : ℝ)..x, c * (x - s)) = c * x * (x / 2) := by
  have e := h.unique (pro_max _ _ c L hL hc.le (pro_p c L hL)).1
  have p : 0 < c * L ^ 2 := by positivity
  exact ⟨by ring, by ring, e, fun g => by linarith, fun g => by linarith, fun x => by rw [show (∫ s in (0 : ℝ)..x, c * (x - s)) = c * x ^ 2 / 2 from (ic c x).2]; ring⟩
example := napaka_zvezna 400 3 _ (by norm_num) (by norm_num) (pro_max _ _ 400 3 (by norm_num) (by norm_num) (pro_p 400 3 (by norm_num))).1
/-- Tri osnovne vrednosti.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#povzetek-vrednosti
besedilo: »Prostoležeči nosilec: sila na sredini $M_{\max} = FL/4$, enakomerna obremenitev $M_{\max} = qL^2/8$; konzola s silo na koncu $|M_{\max}| = FL$.« -/
theorem povzetek_vrednosti (G c L : ℝ) (hL : 0 < L) (hG : 0 ≤ G) (hc : 0 ≤ c) : (∀ A B, Ravn (nos A B G (L / 2) L) nic L → IsGreatest (M (nos A B G (L / 2) L) nic '' Icc 0 L) (G * L / 4)) ∧
    (∀ A B, Ravn (pro A B L) (fun _ => c) L → IsGreatest (M (pro A B L) (fun _ => c) '' Icc 0 L) (c * L ^ 2 / 8)) ∧ IsGreatest ((fun x => |M (konz G) nic x|) '' Icc 0 L) (G * L) :=
  ⟨fun A B r => by have := sredina A B G L hL hG r; rw [← this.2.2.2.1]; exact this.2.2.1, fun A B r => (pro_max A B c L hL hc r).1, (konzola_vpetje G L hG hL.le).2.2.1⟩
example := (povzetek_vrednosti 800 600 2 (by norm_num) (by norm_num) (by norm_num)).2.1 _ _ (pro_p 600 2 (by norm_num))
/-- Iste vrednosti kot momenti v prerezu na sredini oziroma v vpetju.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#izpit-vrednosti
besedilo: »vrednosti $M_{\max} = \dfrac{FL}{4}$, $\dfrac{qL^2}{8}$ in $|M_{\max}| = FL$ z izpeljavo.« -/
theorem izpit_vrednosti (A B A' B' G c L : ℝ) (hL : 0 < L) (hG : 0 ≤ G) (hc : 0 ≤ c) (r : Ravn (nos A B G (L / 2) L) nic L) (r' : Ravn (pro A' B' L) (fun _ => c) L) : M (nos A B G (L / 2) L) nic (L / 2) = G * L / 4 ∧ M (pro A' B' L) (fun _ => c) (L / 2) = c * L ^ 2 / 8 ∧ |M (konz G) nic L| = G * L :=
  ⟨(sredina A B G L hL hG r).2.2.2.2, (pro_max A' B' c L hL hc r').2, (konzola_vpetje G L hG hL.le).2.2.2.1⟩
example := izpit_vrednosti _ _ _ _ 800 600 2 (by norm_num) (by norm_num) (by norm_num) (nos_p (by norm_num) (by norm_num)) (pro_p 600 2 (by norm_num))

/-! ## Naloga 1: nosilec s previsom -/

/-- Obremenitev, stalna na odseku, integrirana po njem.
pomozno -/
theorem ods {q : ℝ → ℝ} {c a b : ℝ} (h : a ≤ b) (k : ∀ s ∈ Ioo a b, q s = c) : IntervalIntegrable q volume a b ∧ (∫ s in a..b, q s) = c * (b - a) ∧ ∀ z, (∫ s in a..b, q s * (z - s)) = c * ((z - a) ^ 2 - (z - b) ^ 2) / 2 := by
  have e : EqOn (fun _ => c) q (Ioo a b) := fun s hs => (k s hs).symm
  refine ⟨?_, ?_, fun z => ?_⟩
  · have i : IntervalIntegrable (fun _ : ℝ => c) volume a b := continuous_const.intervalIntegrable _ _
    rw [intervalIntegrable_iff_integrableOn_Ioo_of_le h] at i ⊢
    exact i.congr_fun e measurableSet_Ioo
  · rw [← intervalIntegral.integral_congr_Ioo_of_le h e, intervalIntegral.integral_const, smul_eq_mul]; ring
  · have g : EqOn (fun s => c * (z - s)) (fun s => q s * (z - s)) (Ioo a b) := fun s hs => by simp only [k s hs]
    rw [← intervalIntegral.integral_congr_Ioo_of_le h g, intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (by simp) (by simp), integral_id, intervalIntegral.integral_const, smul_eq_mul]; ring
/-- pomozno -/
theorem dva {q : ℝ → ℝ} {c d a x : ℝ} (h : 0 ≤ a) (h' : a ≤ x) (k : ∀ s ∈ Ioo 0 a, q s = c) (k' : ∀ s ∈ Ioo a x, q s = d) : (∫ s in (0 : ℝ)..x, q s) = c * a + d * (x - a) ∧ (∫ s in (0 : ℝ)..x, q s * (x - s)) = c * (x ^ 2 - (x - a) ^ 2) / 2 + d * (x - a) ^ 2 / 2 := by
  have p := ods h k; have r := ods h' k'
  exact ⟨by rw [← intervalIntegral.integral_add_adjacent_intervals p.1 r.1, p.2.1, r.2.1]; ring,
    by rw [← intervalIntegral.integral_add_adjacent_intervals (mom_i p.1 x) (mom_i r.1 x), p.2.2, r.2.2]; ring⟩
/-- Sile: reakcija A v 0, reakcija B v 4, sila 4 kN navzdol v 5. -/
def f1 (A B : ℝ) : List (ℝ × ℝ) := [(0, A), (4, B), (5, -4)]
/-- Obremenitev 6 kN/m med podporama, na previsu nič. -/
noncomputable def q1 (s : ℝ) : ℝ := if s < 4 then 6 else 0
/-- pomozno -/
theorem n1_l (A B : ℝ) {x : ℝ} (hx : x ∈ Ioc 0 4) : T (f1 A B) q1 x = A - 6 * x ∧ M (f1 A B) q1 x = A * x - 3 * x ^ 2 := by
  have o := ods (q := q1) (c := 6) hx.1.le fun s hs => ite_eq_left (hs.2.trans_le hx.2)
  rw [T, M, o.2.1, o.2.2]
  simp only [f1, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, hx.1, not_lt.2 hx.2, show ¬ (5 : ℝ) < x by linarith [hx.2], ite_true, ite_false]
  constructor <;> ring
/-- pomozno -/
theorem n1_d (A B : ℝ) {x : ℝ} (hx : x ∈ Ioc 4 5) : T (f1 A B) q1 x = A + B - 24 ∧ M (f1 A B) q1 x = A * x + B * (x - 4) - 24 * (x - 2) ∧ (∫ s in (0 : ℝ)..x, q1 s) = 24 := by
  have o := dva (q := q1) (c := 6) (d := 0) (a := 4) (by norm_num) hx.1.le (fun s hs => ite_eq_left hs.2) (fun s hs => ite_eq_right (not_lt.2 hs.1.le))
  rw [T, M, o.1, o.2]
  simp only [f1, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, hx.1, (by norm_num : (0 : ℝ) < 4).trans hx.1, not_lt.2 hx.2, ite_true, ite_false]
  refine ⟨by ring, by ring, by ring⟩
/-- Ravnotežje je natanko pri A = 11, B = 17.
pomozno -/
theorem n1_r (A B : ℝ) : Ravn (f1 A B) q1 5 ↔ A = 11 ∧ B = 17 := by
  have d := n1_d A B (x := 5) (by norm_num)
  rw [Ravn, Td, d.2.2, d.2.1]
  norm_num [f1]
  constructor
  · rintro ⟨a, b⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num
/-- 1. Momenti okoli A.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n1-by
besedilo: »Momenti okoli $A$: $B_y \cdot 4 = 6 \cdot 4 \cdot 2 + 4 \cdot 5 = 68\,\text{kN·m}$, torej $B_y = 17\,\text{kN}$.« -/
theorem n1_by (A B : ℝ) (r : Ravn (f1 A B) q1 5) : B * 4 = 6 * 4 * 2 + 4 * 5 ∧ (6 * 4 * 2 + 4 * 5 : ℝ) = 68 ∧ B = 17 := by
  obtain ⟨-, rfl⟩ := (n1_r A B).1 r; norm_num
example := n1_by 11 17 ((n1_r 11 17).2 ⟨rfl, rfl⟩)
/-- 2. Navpično ravnotežje.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n1-ay
besedilo: »Navpično ravnotežje: $A_y = 6 \cdot 4 + 4 - 17 = 11\,\text{kN}$« -/
theorem n1_ay (A B : ℝ) (r : Ravn (f1 A B) q1 5) : A = 6 * 4 + 4 - B ∧ B = 17 ∧ (6 * 4 + 4 - 17 : ℝ) = 11 ∧ A = 11 := by
  obtain ⟨rfl, rfl⟩ := (n1_r A B).1 r; norm_num
example := n1_ay 11 17 ((n1_r 11 17).2 ⟨rfl, rfl⟩)
/-- 3. Polje AB.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n1-polje-ab
besedilo: »Polje $AB$ ($0 < x < 4\,\text{m}$), levi del: $T(x) = 11 - 6x$ in $M(x) = 11x - 3x^2$ (v kN in kN·m, $x$ v m).« -/
theorem n1_polje_ab (A B x : ℝ) (r : Ravn (f1 A B) q1 5) (hx : x ∈ Ioo 0 4) : T (f1 A B) q1 x = 11 - 6 * x ∧ M (f1 A B) q1 x = 11 * x - 3 * x ^ 2 := by
  obtain ⟨rfl, rfl⟩ := (n1_r A B).1 r; exact n1_l 11 17 ⟨hx.1, hx.2.le⟩
example := n1_polje_ab 11 17 1 ((n1_r 11 17).2 ⟨rfl, rfl⟩) (by norm_num)
/-- 4. Polje BC.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n1-polje-bc
besedilo: »Polje $BC$ ($4 < x < 5\,\text{m}$), desni del, na katerem je le $F$: $T = 4\,\text{kN}$ in $M(x) = -4\,(5 - x)$.« -/
theorem n1_polje_bc (A B x : ℝ) (r : Ravn (f1 A B) q1 5) (hx : x ∈ Ioo 4 5) : T (f1 A B) q1 x = 4 ∧ M (f1 A B) q1 x = -4 * (5 - x) := by
  obtain ⟨rfl, rfl⟩ := (n1_r A B).1 r
  have d := n1_d 11 17 ⟨hx.1, hx.2.le⟩
  exact ⟨by rw [d.1]; norm_num, by rw [d.2.1]; ring⟩
example := n1_polje_bc 11 17 4.5 ((n1_r 11 17).2 ⟨rfl, rfl⟩) (by norm_num)
/-- pomozno -/
theorem n1_b : T (f1 11 17) q1 4 = -13 ∧ Td (f1 11 17) q1 4 = 4 ∧ M (f1 11 17) q1 4 = -4 := by
  have o := ods (q := q1) (c := 6) (a := 0) (b := 4) (by norm_num) fun s hs => ite_eq_left hs.2
  have l := n1_l 11 17 (x := 4) (by norm_num)
  exact ⟨by rw [l.1]; norm_num, by rw [Td, o.2.1]; norm_num [f1], by rw [l.2]; norm_num⟩
/-- 5. Preveritev v B: skok T in moment z obeh strani.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n1-preveritev
besedilo: »Preveritev v $B$: tik levo je $T = 11 - 6 \cdot 4 = -13\,\text{kN}$, skok za $B_y$ da $-13 + 17 = 4\,\text{kN}$. Moment z leve: $M(4) = 11 \cdot 4 - 3 \cdot 4^2 = -4\,\text{kN·m}$, z desne $-4 \cdot 1 = -4\,\text{kN·m}$. Ujema se.« -/
theorem n1_preveritev : T (f1 11 17) q1 4 = 11 - 6 * 4 ∧ (11 - 6 * 4 : ℝ) = -13 ∧ Td (f1 11 17) q1 4 = -13 + 17 ∧ (-13 + 17 : ℝ) = 4 ∧ M (f1 11 17) q1 4 = 11 * 4 - 3 * 4 ^ 2 ∧ (11 * 4 - 3 * 4 ^ 2 : ℝ) = -4 ∧ Tendsto (M (f1 11 17) q1) (𝓝[>] 4) (𝓝 (-4 * 1)) ∧ (-4 * 1 : ℝ) = -4 := by
  refine ⟨by rw [n1_b.1]; norm_num, by norm_num, by rw [n1_b.2.1]; norm_num, by norm_num, by rw [n1_b.2.2]; norm_num, by norm_num, ?_, by norm_num⟩
  have c : Tendsto (fun x : ℝ => -4 * (5 - x)) (𝓝[>] 4) (𝓝 (-4 * (5 - 4))) := ((by fun_prop : Continuous fun x : ℝ => -4 * (5 - x)).tendsto 4).mono_left nhdsWithin_le_nhds
  rw [show (5 - 4 : ℝ) = 1 by norm_num] at c
  refine c.congr' ?_
  filter_upwards [Ioo_mem_nhdsGT (show (4 : ℝ) < 5 by norm_num)] with x hx using (n1_polje_bc 11 17 x ((n1_r 11 17).2 ⟨rfl, rfl⟩) hx).2.symm
/-- pomozno -/
theorem n1_m : (∀ x ∈ Icc (0 : ℝ) 4, M (f1 11 17) q1 x = 11 * x - 3 * x ^ 2) ∧ ∀ x ∈ Icc (4 : ℝ) 5, M (f1 11 17) q1 x = -4 * (5 - x) := by
  refine ⟨fun x hx => ?_, fun x hx => ?_⟩
  · rcases hx.1.eq_or_lt with e | e
    · rw [← e]; norm_num [M, f1]
    · exact (n1_l 11 17 ⟨e, hx.2⟩).2
  · rcases hx.1.eq_or_lt with e | e
    · rw [← e, n1_b.2.2]; norm_num
    · rw [(n1_d 11 17 ⟨e, hx.2⟩).2.1]; ring
/-- 6. Ničla T in največji pozitivni moment na celem nosilcu.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n1-najvecji
besedilo: »Na polju $AB$ je $T = 0$ pri $x = \dfrac{11}{6} \approx 1{,}83\,\text{m}$. Tam je $M_{\max} = \dfrac{11^2}{2 \cdot 6} = \dfrac{121}{12} \approx 10{,}08\,\text{kN·m}$.« -/
theorem n1_najvecji : (∀ x ∈ Ioo (0 : ℝ) 4, T (f1 11 17) q1 x = 0 ↔ x = 11 / 6) ∧ |11 / 6 - (1.83 : ℝ)| < 0.005 ∧ M (f1 11 17) q1 (11 / 6) = 11 ^ 2 / (2 * 6) ∧ IsGreatest (M (f1 11 17) q1 '' Icc 0 5) (11 ^ 2 / (2 * 6)) ∧ (11 ^ 2 / (2 * 6) : ℝ) = 121 / 12 ∧ |121 / 12 - (10.08 : ℝ)| < 0.005 := by
  have m : M (f1 11 17) q1 (11 / 6) = 11 ^ 2 / (2 * 6) := by rw [n1_m.1 _ (by norm_num)]; norm_num
  refine ⟨fun x hx => ?_, by norm_num [abs_lt], m, ⟨⟨11 / 6, by norm_num, m⟩, ?_⟩, by norm_num, by norm_num [abs_lt]⟩
  · rw [(n1_l 11 17 ⟨hx.1, hx.2.le⟩).1]; constructor <;> intro h <;> linarith
  · rintro _ ⟨x, hx, rfl⟩
    rcases le_total x 4 with k | k
    · rw [n1_m.1 x ⟨hx.1, k⟩]; nlinarith [sq_nonneg (x - 11 / 6)]
    · rw [n1_m.2 x ⟨k, hx.2⟩]; linarith [hx.2]
example := n1_najvecji.1 1 (by norm_num)
/-- 7. Največji negativni moment je nad podporo B.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n1-najmanjsi
besedilo: »Največji negativni moment je nad podporo $B$, kjer $T$ skoči z $-13$ na $+4\,\text{kN}$: $M_B = -4\,\text{kN·m}$ (raztegnjena so zgornja vlakna).« -/
theorem n1_najmanjsi : T (f1 11 17) q1 4 = -13 ∧ Td (f1 11 17) q1 4 = 4 ∧ M (f1 11 17) q1 4 = -4 ∧ IsLeast (M (f1 11 17) q1 '' Icc 0 5) (-4) := by
  refine ⟨n1_b.1, n1_b.2.1, n1_b.2.2, ⟨4, by norm_num, n1_b.2.2⟩, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  rcases le_total x 4 with k | k
  · rw [n1_m.1 x ⟨hx.1, k⟩]; nlinarith [mul_nonneg hx.1 (sub_nonneg.2 k)]
  · rw [n1_m.2 x ⟨k, hx.2⟩]; linarith
/-- 8. Ničli momenta med podporama.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n1-nicla
besedilo: »$M = 0$: $11x - 3x^2 = 0$ da $x = \dfrac{11}{3} \approx 3{,}67\,\text{m}$ (poleg $x = 0$).« -/
theorem n1_nicla : {x ∈ Icc (0 : ℝ) 4 | M (f1 11 17) q1 x = 0} = {0, 11 / 3} ∧ |11 / 3 - (3.67 : ℝ)| < 0.005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  ext x
  simp only [Set.mem_ofPred_eq, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hx, h⟩
    rw [n1_m.1 x hx, show 11 * x - 3 * x ^ 2 = x * (11 - 3 * x) by ring, mul_eq_zero] at h
    exact h.imp id fun h => by linarith
  · rintro (rfl | rfl)
    · exact ⟨by norm_num, by rw [n1_m.1 _ (by norm_num)]; norm_num⟩
    · exact ⟨by norm_num, by rw [n1_m.1 _ (by norm_num)]; norm_num⟩
/-- 9. Odgovor.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n1-odgovor
besedilo: »Odgovor: $A_y = 11\,\text{kN}$, $B_y = 17\,\text{kN}$; $M_{\max} \approx 10{,}08\,\text{kN·m}$ pri $x \approx 1{,}83\,\text{m}$, $M_B = -4\,\text{kN·m}$ nad podporo $B$; moment zamenja predznak pri $x \approx 3{,}67\,\text{m}$. Diagram $T$ je premica od $+11$ do $-13\,\text{kN}$, nato stalnih $+4\,\text{kN}$; diagram $M$ je parabola na $AB$ in daljica na previsu.« -/
theorem n1_odgovor (A B : ℝ) (r : Ravn (f1 A B) q1 5) : A = 11 ∧ B = 17 ∧ IsGreatest (M (f1 A B) q1 '' Icc 0 5) (121 / 12) ∧ |121 / 12 - (10.08 : ℝ)| < 0.005 ∧ M (f1 A B) q1 (11 / 6) = 121 / 12 ∧ M (f1 A B) q1 4 = -4 ∧ (∀ x ∈ Ioo (0 : ℝ) (11 / 3), 0 < M (f1 A B) q1 x) ∧ (∀ x ∈ Ioo (11 / 3 : ℝ) 5, M (f1 A B) q1 x < 0) ∧
    Td (f1 A B) q1 0 = 11 ∧ T (f1 A B) q1 4 = -13 ∧
    (∀ x ∈ Ioo (0 : ℝ) 4, T (f1 A B) q1 x = 11 - 6 * x ∧ M (f1 A B) q1 x = 11 * x - 3 * x ^ 2) ∧ ∀ x ∈ Ioo (4 : ℝ) 5, T (f1 A B) q1 x = 4 ∧ M (f1 A B) q1 x = -4 * (5 - x) := by
  have r' := r
  obtain ⟨rfl, rfl⟩ := (n1_r A B).1 r
  have m := n1_najvecji
  rw [m.2.2.2.2.1] at m
  refine ⟨rfl, rfl, m.2.2.2.1, m.2.2.2.2.2, m.2.2.1, n1_b.2.2, fun x hx => ?_, fun x hx => ?_, by norm_num [Td, f1], n1_b.1, fun x hx => n1_polje_ab _ _ x r' hx, fun x hx => n1_polje_bc _ _ x r' hx⟩
  · rw [n1_m.1 x ⟨hx.1.le, by linarith [hx.2]⟩, show 11 * x - 3 * x ^ 2 = x * (11 - 3 * x) by ring]
    exact mul_pos hx.1 (by linarith [hx.2])
  · rcases le_total x 4 with k | k
    · rw [n1_m.1 x ⟨by linarith [hx.1], k⟩, show 11 * x - 3 * x ^ 2 = -(x * (3 * x - 11)) by ring, neg_lt_zero]
      exact mul_pos (by linarith [hx.1]) (by linarith [hx.1])
    · rw [n1_m.2 x ⟨k, hx.2.le⟩]; linarith [hx.2]
example := n1_odgovor 11 17 ((n1_r 11 17).2 ⟨rfl, rfl⟩)

/-! ## Naloga 3: sile iz diagrama T -/

/-- Neznane sile: reakciji A, B in sila G navzdol v x = 2. -/
def f3 (A G B : ℝ) : List (ℝ × ℝ) := [(0, A), (2, -G), (6, B)]
/-- Neznana stalna obremenitev c od x = 2 naprej. -/
noncomputable def q3 (c s : ℝ) : ℝ := if s < 2 then 0 else c
/-- pomozno -/
theorem n3_l (A G B c : ℝ) {x : ℝ} (hx : x ∈ Ioc 0 2) : T (f3 A G B) (q3 c) x = A ∧ M (f3 A G B) (q3 c) x = A * x := by
  have o := ods (q := q3 c) (c := 0) hx.1.le fun s hs => ite_eq_left (hs.2.trans_le hx.2)
  rw [T, M, o.2.1, o.2.2]
  simp only [f3, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, hx.1, not_lt.2 hx.2, show ¬ (6 : ℝ) < x by linarith [hx.2], ite_true, ite_false]
  constructor <;> ring
/-- pomozno -/
theorem n3_d (A G B c : ℝ) {x : ℝ} (hx : x ∈ Ioc 2 6) : T (f3 A G B) (q3 c) x = A - G - c * (x - 2) ∧ M (f3 A G B) (q3 c) x = A * x - G * (x - 2) - c * (x - 2) ^ 2 / 2 ∧ (∫ s in (0 : ℝ)..x, q3 c s) = c * (x - 2) := by
  have o := dva (q := q3 c) (c := 0) (d := c) (a := 2) (by norm_num) hx.1.le (fun s hs => ite_eq_left hs.2) (fun s hs => ite_eq_right (not_lt.2 hs.1.le))
  rw [T, M, o.1, o.2]
  simp only [f3, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, hx.1, (by norm_num : (0 : ℝ) < 2).trans hx.1, not_lt.2 hx.2, ite_true, ite_false]
  refine ⟨by ring, by ring, by ring⟩
/-- Podatki naloge (vrednosti T) skupaj z navpičnim ravnotežjem. -/
def Dia (A G B c : ℝ) : Prop := (∀ x ∈ Ioc (0 : ℝ) 2, T (f3 A G B) (q3 c) x = 8) ∧ Td (f3 A G B) (q3 c) 2 = 2 ∧ T (f3 A G B) (q3 c) 6 = -10 ∧ Td (f3 A G B) (q3 c) 6 = 0
/-- Diagram T določi vse sile.
pomozno -/
theorem n3_dia (A G B c : ℝ) : Dia A G B c ↔ A = 8 ∧ G = 6 ∧ B = 10 ∧ c = 3 := by
  have o := ods (q := q3 c) (c := 0) (a := 0) (b := 2) (by norm_num) fun s hs => ite_eq_left hs.2
  have d := n3_d A G B c (x := 6) (by norm_num)
  have e : Td (f3 A G B) (q3 c) 2 = A - G := by rw [Td, o.2.1]; norm_num [f3]; ring
  have g : Td (f3 A G B) (q3 c) 6 = A - G + B - c * 4 := by rw [Td, d.2.2]; norm_num [f3]; ring
  rw [Dia, e, g, d.1]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    have a := h1 1 (by norm_num); rw [(n3_l A G B c (by norm_num)).1] at a
    refine ⟨a, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl, rfl⟩
    exact ⟨fun x hx => (n3_l _ _ _ _ hx).1, by norm_num, by norm_num, by norm_num⟩
/-- pomozno -/
theorem n3 : Dia 8 6 10 3 := (n3_dia _ _ _ _).2 ⟨rfl, rfl, rfl, rfl⟩
/-- 1. Reakciji.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n3-reakciji
besedilo: »V $A$ diagram začne pri $8\,\text{kN}$: $A_y = 8\,\text{kN}$ navzgor. V $B$ se mora $T$ vrniti na nič: $B_y = 10\,\text{kN}$ navzgor.« -/
theorem n3_reakciji (A G B c : ℝ) (h : Dia A G B c) : Td (f3 A G B) (q3 c) 0 = 8 ∧ A = 8 ∧ T (f3 A G B) (q3 c) 6 + B = 0 ∧ B = 10 := by
  have t := h.2.2.1
  obtain ⟨rfl, rfl, rfl, rfl⟩ := (n3_dia _ _ _ _).1 h
  exact ⟨by norm_num [Td, f3], rfl, by rw [t]; norm_num, rfl⟩
example := n3_reakciji 8 6 10 3 n3
/-- 2. Skok pri x = 2.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n3-skok
besedilo: »Skok pri $x = 2\,\text{m}$: $8 - 2 = 6\,\text{kN}$, torej točkovna sila $F = 6\,\text{kN}$ navzdol.« -/
theorem n3_skok (A G B c : ℝ) (h : Dia A G B c) : T (f3 A G B) (q3 c) 2 - Td (f3 A G B) (q3 c) 2 = 8 - 2 ∧ (8 - 2 : ℝ) = 6 ∧ G = 6 := by
  exact ⟨by rw [h.1 2 (by norm_num), h.2.1], by norm_num, ((n3_dia _ _ _ _).1 h).2.1⟩
example := n3_skok 8 6 10 3 n3
/-- 3. Obremenitev iz naklona T.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n3-obremenitev
besedilo: »Med $2$ in $6\,\text{m}$ pade $T$ za $2 - (-10) = 12\,\text{kN}$ na $4\,\text{m}$. Iz $\dfrac{\mathrm{d}T}{\mathrm{d}x} = -q$ sledi $q = \dfrac{12}{4} = 3\,\text{kN/m}$.« -/
theorem n3_obremenitev (A G B c : ℝ) (h : Dia A G B c) : Td (f3 A G B) (q3 c) 2 - T (f3 A G B) (q3 c) 6 = 12 ∧ (2 - (-10) : ℝ) = 12 ∧ (∀ x ∈ Ioo (2 : ℝ) 6, HasDerivAt (T (f3 A G B) (q3 c)) (-c) x) ∧ c = 12 / 4 ∧ (12 / 4 : ℝ) = 3 := by
  refine ⟨by rw [h.2.1, h.2.2.1]; norm_num, by norm_num, fun x hx => ?_, by rw [((n3_dia _ _ _ _).1 h).2.2.2]; norm_num, by norm_num⟩
  have d : HasDerivAt (fun x => A - G - c * (x - 2)) (-c) x := by simpa using (((hasDerivAt_id' x).sub_const 2).const_mul c).const_sub (A - G)
  refine d.congr_of_eventuallyEq ?_
  filter_upwards [Ioo_mem_nhds hx.1 hx.2] with y hy using (n3_d A G B c ⟨hy.1, hy.2.le⟩).1
example := n3_obremenitev 8 6 10 3 n3
/-- 4. Ravnotežje sil in momentov.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n3-ravnotezje
besedilo: »Ravnotežje sil: $8 + 10 = 18\,\text{kN}$ navzgor in $6 + 3 \cdot 4 = 18\,\text{kN}$ navzdol. Momenti okoli $A$: $6 \cdot 2 + 12 \cdot 4 = 60\,\text{kN·m}$ in $10 \cdot 6 = 60\,\text{kN·m}$. Ujema se.« -/
theorem n3_ravnotezje (A G B c : ℝ) (h : Dia A G B c) : Ravn (f3 A G B) (q3 c) 6 ∧ A + B = 18 ∧ G + c * 4 = 18 ∧ G * 2 + c * 4 * 4 = 60 ∧ B * 6 = 60 := by
  have g := h.2.2.2
  obtain ⟨rfl, rfl, rfl, rfl⟩ := (n3_dia _ _ _ _).1 h
  refine ⟨⟨g, ?_⟩, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [(n3_d _ _ _ _ (by norm_num)).2.1]; norm_num
example := n3_ravnotezje 8 6 10 3 n3
/-- 5. Moment pod silo je ploščina pod diagramom T.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n3-ploscina
besedilo: »$M$ je ploščina pod diagramom $T$. Do sile: $M(2) = 8 \cdot 2 = 16\,\text{kN·m}$.« -/
theorem n3_ploscina : M (f3 8 6 10) (q3 3) 2 = 8 * 2 ∧ (∫ x in (0 : ℝ)..2, T (f3 8 6 10) (q3 3) x) = 8 * 2 ∧ (8 * 2 : ℝ) = 16 := by
  refine ⟨(n3_l _ _ _ _ (by norm_num)).2, ?_, by norm_num⟩
  rw [(ods (c := 8) (by norm_num) fun s hs => (n3_l 8 6 10 3 ⟨hs.1, hs.2.le⟩).1).2.1]; norm_num
/-- 6. Potek T desno od sile in njegova ničla.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n3-nicla
besedilo: »Desno od sile je $T(x) = 2 - 3\,(x - 2)$. Ničla: $x = 2 + \dfrac{2}{3} \approx 2{,}67\,\text{m}$.« -/
theorem n3_nicla (x : ℝ) (hx : x ∈ Ioc 2 6) : T (f3 8 6 10) (q3 3) x = 2 - 3 * (x - 2) ∧ (T (f3 8 6 10) (q3 3) x = 0 ↔ x = 2 + 2 / 3) ∧ |2 + 2 / 3 - (2.67 : ℝ)| < 0.005 := by
  have e : T (f3 8 6 10) (q3 3) x = 2 - 3 * (x - 2) := by rw [(n3_d _ _ _ _ hx).1]; norm_num
  exact ⟨e, by rw [e]; constructor <;> intro h <;> linarith, by norm_num [abs_lt]⟩
example := n3_nicla 3 (by norm_num)
/-- pomozno -/
theorem n3_int {a b : ℝ} (h : a ≤ b) (ha : 2 ≤ a) (hb : b ≤ 6) : (∫ x in a..b, T (f3 8 6 10) (q3 3) x) = 8 * (b - a) - 3 * (b ^ 2 - a ^ 2) / 2 := by
  have g : EqOn (fun x => 8 - 3 * x) (T (f3 8 6 10) (q3 3)) (Ioo a b) := fun x hx => by
    change 8 - 3 * x = _; rw [(n3_nicla x ⟨ha.trans_lt hx.1, hx.2.le.trans hb⟩).1]; ring
  rw [← intervalIntegral.integral_congr_Ioo_of_le h g, intervalIntegral.integral_sub (by simp) ((by fun_prop : Continuous fun x : ℝ => 3 * x).intervalIntegrable _ _), intervalIntegral.integral_const_mul, integral_id, intervalIntegral.integral_const, smul_eq_mul]; ring
/-- 7. Prirastek M do ničle je ploščina trikotnika; tam je največji moment.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n3-najvecji
besedilo: »Do ničle se $M$ poveča za ploščino trikotnika $\dfrac{1}{2} \cdot 2 \cdot \dfrac{2}{3} = \dfrac{2}{3}\,\text{kN·m}$: $M_{\max} = 16 + \dfrac{2}{3} \approx 16{,}67\,\text{kN·m}$.« -/
theorem n3_najvecji : (∫ x in (2 : ℝ)..(2 + 2 / 3), T (f3 8 6 10) (q3 3) x) = 1 / 2 * 2 * (2 / 3) ∧ (1 / 2 * 2 * (2 / 3) : ℝ) = 2 / 3 ∧ M (f3 8 6 10) (q3 3) (2 + 2 / 3) = 16 + 2 / 3 ∧ IsGreatest (M (f3 8 6 10) (q3 3) '' Icc 0 6) (16 + 2 / 3) ∧ |16 + 2 / 3 - (16.67 : ℝ)| < 0.005 := by
  have m : M (f3 8 6 10) (q3 3) (2 + 2 / 3) = 16 + 2 / 3 := by rw [(n3_d _ _ _ _ (by norm_num)).2.1]; norm_num
  refine ⟨by rw [n3_int (by norm_num) le_rfl (by norm_num)]; norm_num, by norm_num, m, ⟨⟨2 + 2 / 3, by norm_num, m⟩, ?_⟩, by norm_num [abs_lt]⟩
  rintro _ ⟨x, hx, rfl⟩
  rcases hx.1.eq_or_lt with e | e
  · rw [← e]; norm_num [M, f3]
  rcases le_or_gt x 2 with k | k
  · rw [(n3_l _ _ _ _ ⟨e, k⟩).2]; linarith
  · rw [(n3_d _ _ _ _ ⟨k, hx.2⟩).2.1]; nlinarith [sq_nonneg (x - 8 / 3)]
/-- 8. Preveritev v B.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n3-preveritev
besedilo: »Preveritev v $B$: od ničle do $B$ je ploščina $-\dfrac{1}{2} \cdot 10 \cdot \dfrac{10}{3} = -\dfrac{50}{3}\,\text{kN·m}$, torej $M(6) = \dfrac{50}{3} - \dfrac{50}{3} = 0$, kot mora biti v členkasti podpori.« -/
theorem n3_preveritev : (∫ x in (2 + 2 / 3 : ℝ)..6, T (f3 8 6 10) (q3 3) x) = -(1 / 2) * 10 * (10 / 3) ∧ (-(1 / 2) * 10 * (10 / 3) : ℝ) = -(50 / 3) ∧ M (f3 8 6 10) (q3 3) 6 = 50 / 3 - 50 / 3 ∧ (50 / 3 - 50 / 3 : ℝ) = 0 := by
  refine ⟨by rw [n3_int (by norm_num) (by norm_num) le_rfl]; norm_num, by norm_num, ?_, by norm_num⟩
  rw [(n3_d _ _ _ _ (by norm_num)).2.1]; norm_num
/-- 9. Odgovor: največji moment ni pod točkovno silo.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#n3-odgovor
besedilo: »Odgovor: $A_y = 8\,\text{kN}$, $B_y = 10\,\text{kN}$, sila $6\,\text{kN}$ pri $x = 2\,\text{m}$ in $q = 3\,\text{kN/m}$ med $2$ in $6\,\text{m}$; $M_{\max} \approx 16{,}67\,\text{kN·m}$ pri $x \approx 2{,}67\,\text{m}$, ne pod točkovno silo.« -/
theorem n3_odgovor (A G B c : ℝ) (h : Dia A G B c) : A = 8 ∧ B = 10 ∧ G = 6 ∧ c = 3 ∧ IsGreatest (M (f3 A G B) (q3 c) '' Icc 0 6) (M (f3 A G B) (q3 c) (2 + 2 / 3)) ∧ |M (f3 A G B) (q3 c) (2 + 2 / 3) - 16.67| < 0.005 ∧ |2 + 2 / 3 - (2.67 : ℝ)| < 0.005 ∧ M (f3 A G B) (q3 c) 2 < M (f3 A G B) (q3 c) (2 + 2 / 3) := by
  obtain ⟨rfl, rfl, rfl, rfl⟩ := (n3_dia _ _ _ _).1 h
  have m := n3_najvecji
  rw [m.2.2.1, n3_ploscina.1]
  exact ⟨rfl, rfl, rfl, rfl, m.2.2.2.1, m.2.2.2.2, by norm_num [abs_lt], by norm_num⟩
example := n3_odgovor 8 6 10 3 n3

/-! ## Uporaba v stroki in preveri se -/

/-- Gred med ležajema.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#gred
besedilo: »Pri sili $4\,\text{kN}$ na sredini med ležajema, razmaknjenima $0{,}3\,\text{m}$, je to $M_{\max} = \dfrac{4000 \cdot 0{,}3}{4} = 300\,\text{N·m}$.« -/
theorem gred (A B : ℝ) (r : Ravn (nos A B 4000 (0.3 / 2) 0.3) nic 0.3) : IsGreatest (M (nos A B 4000 (0.3 / 2) 0.3) nic '' Icc 0 0.3) (4000 * 0.3 / 4) ∧ (4000 * 0.3 / 4 : ℝ) = 300 := by
  have s := sredina A B 4000 0.3 (by norm_num) (by norm_num) r
  exact ⟨by rw [← s.2.2.2.1]; exact s.2.2.1, by norm_num⟩
example := gred _ _ (nos_p (by norm_num) (by norm_num))
/-- Roka robota kot konzola.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#roka
besedilo: »Roka, ki drži breme $500\,\text{N}$ na ročici $1{,}2\,\text{m}$, je konzola z momentom $500 \cdot 1{,}2 = 600\,\text{N·m}$ v vpetju.« -/
theorem roka : IsGreatest ((fun x => |M (konz 500) nic x|) '' Icc 0 1.2) (500 * 1.2) ∧ |M (konz 500) nic 1.2| = 500 * 1.2 ∧ (500 * 1.2 : ℝ) = 600 :=
  ⟨(konzola_vpetje 500 1.2 (by norm_num) (by norm_num)).2.2.1, (konzola_vpetje 500 1.2 (by norm_num) (by norm_num)).2.2.2.1, by norm_num⟩
/-- Sila na legi a: največji moment je G a b/L in je največji natanko pri a = b.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#lega-sile
besedilo: »Največji moment je $F a b / L$, kar je največ pri $a = b$.« -/
theorem lega_sile (A B G a b : ℝ) (ha : 0 < a) (hb : 0 < b) (hG : 0 < G) (r : Ravn (nos A B G a (a + b)) nic (a + b)) : IsGreatest (M (nos A B G a (a + b)) nic '' Icc 0 (a + b)) (G * a * b / (a + b)) ∧ G * a * b / (a + b) ≤ G * (a + b) / 4 ∧ (G * a * b / (a + b) = G * (a + b) / 4 ↔ a = b) := by
  have m := (nos_max A B G a (a + b) ha (by linarith) hG.le r).1
  rw [add_sub_cancel_left] at m
  have p : 0 < a + b := by positivity
  have e : G * (a + b) / 4 - G * a * b / (a + b) = G * (a - b) ^ 2 / (4 * (a + b)) := by field_simp; ring
  have n : 0 ≤ G * (a - b) ^ 2 / (4 * (a + b)) := by positivity
  refine ⟨m, by linarith, fun h => ?_, fun h => ?_⟩
  · rw [h, sub_self, eq_comm, div_eq_zero_iff, or_iff_left (by positivity), mul_eq_zero, or_iff_right hG.ne', sq_eq_zero_iff, sub_eq_zero] at e; exact e
  · have z : G * (a - b) ^ 2 / (4 * (a + b)) = 0 := by rw [h, sub_self]; norm_num
    linarith
example := lega_sile _ _ 600 0.5 1.5 (by norm_num) (by norm_num) (by norm_num) (nos_p (by norm_num) (by norm_num))
/-- Mostni žerjav: med vsemi legami bremena na nosilcu dolžine L da največji moment sredina.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#zerjav
besedilo: »Največji moment nastane, ko je breme na sredini razpona« -/
theorem zerjav (G L : ℝ) (hG : 0 < G) (hL : 0 < L) : IsGreatest ((fun a => M (nos (G * (L - a) / L) (G * a / L) G a L) nic a) '' Ioo 0 L) (M (nos (G * (L - L / 2) / L) (G * (L / 2) / L) G (L / 2) L) nic (L / 2)) := by
  have e : ∀ a ∈ Ioo 0 L, M (nos (G * (L - a) / L) (G * a / L) G a L) nic a = G * a * (L - a) / L := fun a h => (nos_max _ _ G a L h.1 h.2 hG.le (nos_p h.1 h.2)).2
  have s : L / 2 ∈ Ioo 0 L := ⟨by positivity, by linarith⟩
  refine ⟨⟨_, s, rfl⟩, ?_⟩
  rintro _ ⟨a, ha, rfl⟩
  simp only
  rw [e a ha, e _ s]
  exact div_le_div_of_nonneg_right (by nlinarith [mul_nonneg hG.le (sq_nonneg (a - L / 2))]) hL.le
example := zerjav 800 2 (by norm_num) (by norm_num)
/-- Kviz 2: porazdelitev bremena moment zmanjša.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz2-porazdelitev
besedilo: »$qL^2/8 = FL/8$ je manj kot $FL/4$« -/
theorem kviz2_porazdelitev (A B A' B' c L m n : ℝ) (hL : 0 < L) (hc : 0 < c) (r : Ravn (pro A B L) (fun _ => c) L) (r' : Ravn (nos A' B' (c * L) (L / 2) L) nic L) (hm : IsGreatest (M (pro A B L) (fun _ => c) '' Icc 0 L) m) (hn : IsGreatest (M (nos A' B' (c * L) (L / 2) L) nic '' Icc 0 L) n) :
    m = c * L ^ 2 / 8 ∧ m = c * L * L / 8 ∧ n = c * L * L / 4 ∧ m < n := by
  have a := hm.unique (pro_max A B c L hL hc.le r).1
  have s := sredina A' B' (c * L) L hL (by positivity) r'
  have b := hn.unique s.2.2.1; rw [s.2.2.2.1] at b
  have p : 0 < c * L * L := by positivity
  have a' : m = c * L * L / 8 := by rw [a]; ring
  exact ⟨a, a', b, by linarith⟩
example := kviz2_porazdelitev _ _ _ _ 400 3 _ _ (by norm_num) (by norm_num) (pro_p 400 3 (by norm_num)) (nos_p (by norm_num) (by norm_num)) (And.left (pro_max _ _ 400 3 (by norm_num) (by norm_num) (pro_p 400 3 (by norm_num)))) (And.left (nos_max _ _ (400 * 3) (3 / 2) 3 (by norm_num) (by norm_num) (by norm_num) (nos_p (by norm_num) (by norm_num))))
/-- Kviz 2: vrstni red in razpolovitev.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz2
besedilo: »(a) $FL$, (b) $FL/4$, (c) $FL/8$. Razporeditev bremena po dolžini prepolovi moment glede na silo na sredini.« -/
theorem kviz2 (A B A' B' G L : ℝ) (hL : 0 < L) (hG : 0 < G) (r : Ravn (nos A B G (L / 2) L) nic L) (r' : Ravn (pro A' B' L) (fun _ => G / L) L) : IsGreatest ((fun x => |M (konz G) nic x|) '' Icc 0 L) (G * L) ∧ IsGreatest (M (nos A B G (L / 2) L) nic '' Icc 0 L) (G * L / 4) ∧
    IsGreatest (M (pro A' B' L) (fun _ => G / L) '' Icc 0 L) (G * L / 8) ∧ G * L / 8 = G * L / 4 / 2 ∧ G * L / 4 < G * L ∧ G * L / 8 < G * L / 4 := by
  have p : 0 < G * L := by positivity
  have s := sredina A B G L hL hG.le r
  have m := (pro_max A' B' (G / L) L hL (by positivity) r').1
  rw [show G / L * L ^ 2 / 8 = G * L / 8 by field_simp] at m
  exact ⟨(konzola_vpetje G L hG.le hL.le).2.2.1, by rw [← s.2.2.2.1]; exact s.2.2.1, m, by ring, by linarith, by linarith⟩
example := kviz2 _ _ _ _ 600 2 (by norm_num) (by norm_num) (nos_p (by norm_num) (by norm_num)) (pro_p (600 / 2) 2 (by norm_num))
/-- Kviz 3: vrednost G a b/L; premik sile s sredine proti podpori moment zmanjša.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz3
besedilo: »Pri sili na razdalji $a$ od leve in $b$ od desne podpore je $M_{\max} = \dfrac{F a b}{L}$. Produkt $a b$ je največji pri $a = b = L/2$, zato premik proti podpori moment zmanjša.« -/
theorem kviz3 (A B A' B' G a b L : ℝ) (hL : a + b = L) (ha : 0 < a) (hab : a < b) (hG : 0 < G) (r : Ravn (nos A B G a L) nic L) (r' : Ravn (nos A' B' G (L / 2) L) nic L) : IsGreatest (M (nos A B G a L) nic '' Icc 0 L) (G * a * b / L) ∧ IsGreatest (M (nos A' B' G (L / 2) L) nic '' Icc 0 L) (G * L / 4) ∧ G * a * b / L < G * L / 4 ∧ a * b < L / 2 * (L / 2) := by
  subst hL
  have p : 0 < a + b := by linarith
  have l := lega_sile A B G a b ha (ha.trans hab) hG r
  have s := sredina A' B' G (a + b) p hG.le r'
  exact ⟨l.1, by rw [← s.2.2.2.1]; exact s.2.2.1, lt_of_le_of_ne l.2.1 fun h => hab.ne (l.2.2.1 h), by nlinarith [mul_pos (sub_pos.2 hab) (sub_pos.2 hab)]⟩
example := kviz3 _ _ _ _ 600 0.5 1.5 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (nos_p (by norm_num) (by norm_num)) (nos_p (by norm_num) (by norm_num))
/-- pomozno -/
theorem k4 {m : ℝ} (h : IsGreatest ((fun x => |M (konz 50) nic x|) '' Icc 0 0.6) m) : m = 30 := by
  rw [h.unique (konzola_vpetje 50 0.6 (by norm_num) (by norm_num)).2.2.1]; norm_num
/-- pomozno -/
theorem k4p : IsGreatest ((fun x => |M (konz 50) nic x|) '' Icc 0 0.6) (50 * 0.6) := (konzola_vpetje 50 0.6 (by norm_num) (by norm_num)).2.2.1
/-- Kviz 4: G L/2 da 15, kar ni moment v vpetju.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz4-pol
besedilo: »To je $F L/2$, kot da bi bila ročica pol konzole. Pri točkovni sili na koncu je ročica do vpetja cela dolžina.« -/
theorem kviz4_pol (m : ℝ) (h : IsGreatest ((fun x => |M (konz 50) nic x|) '' Icc 0 0.6) m) : (50 * 0.6 / 2 : ℝ) = 15 ∧ m ≠ 15 ∧ m = 50 * 0.6 := by rw [k4 h]; norm_num
example := kviz4_pol _ k4p
/-- Kviz 4: G L/4 da 7,5, kar je vrednost za prostoležeči nosilec.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz4-cetrt
besedilo: »To je $FL/4$, formula za prostoležeči nosilec s silo na sredini, ne za konzolo.« -/
theorem kviz4_cetrt (m n A B : ℝ) (h : IsGreatest ((fun x => |M (konz 50) nic x|) '' Icc 0 0.6) m) (r : Ravn (nos A B 50 (0.6 / 2) 0.6) nic 0.6) (hn : IsGreatest (M (nos A B 50 (0.6 / 2) 0.6) nic '' Icc 0 0.6) n) : (50 * 0.6 / 4 : ℝ) = 7.5 ∧ n = 7.5 ∧ m ≠ 7.5 := by
  have s := sredina A B 50 0.6 (by norm_num) (by norm_num) r
  rw [k4 h, hn.unique s.2.2.1, s.2.2.2.1]; norm_num
example := kviz4_cetrt _ _ _ _ k4p (nos_p (by norm_num) (by norm_num)) (And.left (nos_max _ _ 50 (0.6 / 2) 0.6 (by norm_num) (by norm_num) (by norm_num) (nos_p (by norm_num) (by norm_num))))
/-- Kviz 4: G/L da 83,3.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz4-kolicnik
besedilo: »To je $F/L$. Moment je sila *krat* ročica.« -/
theorem kviz4_kolicnik (m : ℝ) (h : IsGreatest ((fun x => |M (konz 50) nic x|) '' Icc 0 0.6) m) : |50 / 0.6 - (83.3 : ℝ)| < 0.05 ∧ m ≠ 50 / 0.6 ∧ m = 50 * 0.6 := by rw [k4 h]; norm_num [abs_lt]
example := kviz4_kolicnik _ k4p
/-- Kviz 4, odgovor.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz4
besedilo: »$|M| = F L = 50\,\text{N} \cdot 0{,}6\,\text{m} = 30\,\text{N·m}$.« -/
theorem kviz4 : |M (konz 50) nic 0.6| = 50 * 0.6 ∧ (50 * 0.6 : ℝ) = 30 := ⟨(konzola_vpetje 50 0.6 (by norm_num) (by norm_num)).2.2.2.1, by norm_num⟩
/-- pomozno -/
theorem k5 {A B m : ℝ} (r : Ravn (pro A B 3) (fun _ => 400) 3) (h : IsGreatest (M (pro A B 3) (fun _ => 400) '' Icc 0 3) m) : m = 450 ∧ A = 600 := by
  rw [h.unique (pro_max A B 400 3 (by norm_num) (by norm_num) r).1, ((pro_r A B 400 3 (by norm_num)).1 r).1]; norm_num
/-- pomozno -/
theorem k5p : Ravn (pro (400 * 3 / 2) (400 * 3 / 2) 3) (fun _ => 400) 3 := pro_p 400 3 (by norm_num)
/-- pomozno -/
theorem k5m : IsGreatest (M (pro (400 * 3 / 2) (400 * 3 / 2) 3) (fun _ => 400) '' Icc 0 3) (400 * 3 ^ 2 / 8) := (pro_max _ _ 400 3 (by norm_num) (by norm_num) k5p).1
/-- Kviz 5: celo breme z ročico L/2 brez reakcije da 1800.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz5-breme
besedilo: »To je $qL^2/2$: vzel si celo breme $qL$ z ročico $L/2$ in pozabil na reakcijo.« -/
theorem kviz5_breme (A B m : ℝ) (r : Ravn (pro A B 3) (fun _ => 400) 3) (h : IsGreatest (M (pro A B 3) (fun _ => 400) '' Icc 0 3) m) : (400 * 3 * (3 / 2) : ℝ) = 400 * 3 ^ 2 / 2 ∧ (400 * 3 ^ 2 / 2 : ℝ) = 1800 ∧ m ≠ 1800 := by rw [(k5 r h).1]; norm_num
example := kviz5_breme _ _ _ k5p k5m
/-- Kviz 5: samo reakcija z ročico L/2 da 900; odšteti je treba moment bremena levo od sredine.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz5-reakcija
besedilo: »To je $qL^2/4$: upošteval si le reakcijo $qL/2$ z ročico $L/2$ in pozabil odšteti moment bremena levo od sredine.« -/
theorem kviz5_reakcija (A B m : ℝ) (r : Ravn (pro A B 3) (fun _ => 400) 3) (h : IsGreatest (M (pro A B 3) (fun _ => 400) '' Icc 0 3) m) : A * (3 / 2) = 400 * 3 ^ 2 / 4 ∧ (400 * 3 ^ 2 / 4 : ℝ) = 900 ∧ m ≠ 900 ∧ m = 900 - 400 * (3 / 2) * (3 / 4) := by rw [(k5 r h).1, (k5 r h).2]; norm_num
example := kviz5_reakcija _ _ _ k5p k5m
/-- Kviz 5: 600 je reakcija.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz5-sila
besedilo: »To je reakcija $qL/2$ v newtonih, ne moment.« -/
theorem kviz5_sila (A B m : ℝ) (r : Ravn (pro A B 3) (fun _ => 400) 3) (h : IsGreatest (M (pro A B 3) (fun _ => 400) '' Icc 0 3) m) : A = 400 * 3 / 2 ∧ (400 * 3 / 2 : ℝ) = 600 ∧ m ≠ 600 := by rw [(k5 r h).1, (k5 r h).2]; norm_num
example := kviz5_sila _ _ _ k5p k5m
/-- Kviz 5, odgovor.
trditev: UNI-UMFS-MEH1/notranje-sile-v-nosilcih#kviz5
besedilo: »$M_{\max} = \dfrac{qL^2}{8} = \dfrac{400 \cdot 3^2}{8} = 450\,\text{N·m}$, na sredini, kjer je $T = 0$.« -/
theorem kviz5 (A B : ℝ) (r : Ravn (pro A B 3) (fun _ => 400) 3) : IsGreatest (M (pro A B 3) (fun _ => 400) '' Icc 0 3) (400 * 3 ^ 2 / 8) ∧ (400 * 3 ^ 2 / 8 : ℝ) = 450 ∧ M (pro A B 3) (fun _ => 400) (3 / 2) = 450 ∧ T (pro A B 3) (fun _ => 400) (3 / 2) = 0 := by
  have m := pro_max A B 400 3 (by norm_num) (by norm_num) r
  have t := p3_reakciji A B 400 3 (by norm_num) (by norm_num) r
  exact ⟨m.1, by norm_num, by rw [m.2]; norm_num, by rw [t.2.2.1]; norm_num⟩
example := kviz5 _ _ k5p

end Evklid.Lekcije.UNI_UMFS_MEH1.NotranjeSileVNosilcih
