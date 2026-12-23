/-
vir: content/lessons/UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila.md
sha256: f97a7e7f7b916cef89628c5ee7d28b34f723410c244e4be394ae1b6986414685
Model: dobra urejenost je `LinearOrder` z `WellFoundedLT`; tip urejenosti je `Ordinal.type`, začetni odsek W_a je `Set.Iio a`,
ordinal je Mathlibov `Ordinal` (razred izomorfnih dobrih urejenosti), von Neumannov ordinal je `ZFSet.IsOrdinal` in prehod med
njima `Ordinal.toZFSet`. Kardinal je `Cardinal`, pripadajoči začetni ordinal je `Cardinal.ord`. Supremum v limitnem koraku je
zapisan z `IsLUB` slike množice {β ; β < λ}. Zaporedja realnih števil so `ℕ → ℝ`, zvezne funkcije `C(ℝ, ℝ)`, končna zaporedja
`List ℝ`; dobra urejenost na ℕ je podmnožica ℕ × ℕ, katere relacija je `IsWellOrder`.
Ni v Leanu: Hessenbergov izrek je vzet iz Mathlibove knjižnice (skica z urejenostjo na κ × κ iz razdelka »Bolj natančno« ni
formalizirana); splošna transfinitna rekurzija kot postopek in izločanje strategij; kardinali brez aksioma izbire (Lean ima izbiro);
Gentzenov izrek, Cantor-Bendixsonov postopek in druge uporabe v stroki; slike, analogije, navodila in vprašanja.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UPFAMNIT_DM1.KardinalnaInOrdinalnaStevila

open Ordinal Cardinal Order

universe u

/-! ## Dobra urejenost -/

/-- Dobra urejenost: linearna urejenost je dobro osnovana natanko tedaj, ko ima vsaka neprazna podmnožica najmanjši element.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#dobra-urejenost
besedilo: »**Definicija.** Linearna urejenost $(W, <)$ je **dobra urejenost**, če ima vsaka neprazna podmnožica $W$ najmanjši element.« -/
theorem dobra_urejenost (W : Type u) [LinearOrder W] :
    WellFoundedLT W ↔ ∀ s : Set W, s.Nonempty → ∃ m, IsLeast s m := by
  constructor
  · intro h s hs
    exact ⟨WellFoundedLT.min s hs, h.min_mem s hs, fun x hx => WellFoundedLT.min_le hx⟩
  · intro h
    refine WellFounded.wellFounded_iff_has_min.2 fun s hs => ?_
    obtain ⟨m, hm, hl⟩ := h s hs
    exact ⟨m, hm, fun x hx => not_lt.2 (hl hx)⟩
example := (dobra_urejenost ℕ).1 inferInstance {3} ⟨3, rfl⟩

/-- Naravna števila so dobro urejena.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#dobra-naravna
besedilo: »$(\mathbb N, <)$ je dobro urejena: to je načelo najmanjšega elementa« -/
theorem naravna (s : Set ℕ) (hs : s.Nonempty) : ∃ m, IsLeast s m :=
  (dobra_urejenost ℕ).1 inferInstance s hs
example := naravna {3, 5} ⟨3, by simp⟩

/-- Negativna cela števila nimajo najmanjšega, zato ℤ ni dobro urejena.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#dobra-cela
besedilo: »$(\mathbb Z, <)$ ni: podmnožica negativnih števil nima najmanjšega.« -/
theorem cela : (¬ ∃ m, IsLeast {x : ℤ | x < 0} m) ∧ ¬ WellFoundedLT ℤ := by
  have h : ¬ ∃ m, IsLeast {x : ℤ | x < 0} m := by
    rintro ⟨m, hm, hl⟩
    have h1 : m - 1 ∈ {x : ℤ | x < 0} := by
      have : m < 0 := hm
      change m - 1 < 0; omega
    have := hl h1; omega
  exact ⟨h, fun hw => h ((dobra_urejenost ℤ).1 hw _ ⟨-1, by simp⟩)⟩

/-- Interval (0, 1] nima najmanjšega elementa, zato [0, 1] ni dobro urejen.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#dobra-interval
besedilo: »$([0, 1], <)$ ni: interval $(0, 1]$ nima najmanjšega elementa.« -/
theorem interval : (¬ ∃ m, IsLeast (Set.Ioc (0:ℝ) 1) m) ∧ ¬ WellFoundedLT (Set.Icc (0:ℝ) 1) := by
  have h : ¬ ∃ m, IsLeast (Set.Ioc (0:ℝ) 1) m := by
    rintro ⟨m, ⟨h0, h1⟩, hl⟩
    have := hl (show m / 2 ∈ Set.Ioc (0:ℝ) 1 from ⟨by linarith, by linarith⟩)
    linarith
  refine ⟨h, fun hw => h ?_⟩
  obtain ⟨m, hm, hl⟩ := (dobra_urejenost (Set.Icc (0:ℝ) 1)).1 hw {x | (0:ℝ) < x} ⟨⟨1, by simp⟩, by simp⟩
  exact ⟨m, ⟨hm, m.2.2⟩, fun x hx => hl (show (⟨x, hx.1.le, hx.2⟩ : Set.Icc (0:ℝ) 1) ∈ {x : Set.Icc (0:ℝ) 1 | (0:ℝ) < x} from hx.1)⟩

/-- Najmanjši element cele urejenosti ne zadošča: [0, 1] ima najmanjši element 0, (0, 1] pa nobenega.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#dobra-napaka
besedilo: »Interval $[0, 1]$ ima najmanjši element $0$, a podmnožica $(0, 1]$ ga nima. Najmanjši element mora imeti *vsaka* neprazna podmnožica.« -/
theorem napaka_najmanjsi : IsLeast (Set.Icc (0:ℝ) 1) 0 ∧ ¬ ∃ m, IsLeast (Set.Ioc (0:ℝ) 1) m :=
  ⟨⟨by simp, fun _ h => h.1⟩, interval.1⟩

/-- Urejenost na ℕ, pri kateri je 0 za vsemi ostalimi. -/
@[expose] def zad (x y : ℕ) : Prop := x ≠ 0 ∧ (y = 0 ∨ x < y)

/-- Izomorfizem med vrsto z enim elementom na koncu in urejenostjo `zad`. -/
@[expose] def zadIzo : Sum.Lex ((· < ·) : ℕ → ℕ → Prop) (emptyRelation : Unit → Unit → Prop) ≃r zad where
  toFun := Sum.elim (fun n => n + 1) (fun _ => 0)
  invFun n := match n with
    | 0 => Sum.inr ()
    | n + 1 => Sum.inl n
  left_inv x := by rcases x with n | ⟨⟩ <;> rfl
  right_inv n := by cases n <;> rfl
  map_rel_iff' {a b} := by
    rcases a with a | a <;> rcases b with b | b <;> simp [zad, emptyRelation]

/-- Urejenost 1 < 2 < 3 < … < 0 je dobra.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#dobra-zad
besedilo: »$\mathbb N$, urejen tako, da je $0$ za vsemi ostalimi ($1 < 2 < 3 < \dots < 0$), je dobro urejen.« -/
theorem zad_dobra : IsWellOrder ℕ zad ∧ (∀ x y, 1 ≤ x → x < y → zad x y) ∧ ∀ x, 1 ≤ x → zad x 0 :=
  ⟨zadIzo.symm.toRelEmbedding.isWellOrder, fun _ _ h h' => ⟨by omega, Or.inr h'⟩, fun _ h => ⟨by omega, Or.inl rfl⟩⟩
example := zad_dobra.2.1 1 2 le_rfl (by norm_num)

/-- Tip urejenosti 1 < 2 < 3 < … < 0 je ω + 1.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#tip-zad
besedilo: »($\omega + 1 = \{0, 1, 2, \dots, \omega\}$.)« -/
theorem zad_tip : (∃ _h : IsWellOrder ℕ zad, type zad = ω + 1) ∧
    ∀ o : Ordinal.{0}, o < ω + 1 ↔ (∃ n : ℕ, o = n) ∨ o = ω := by
  refine ⟨⟨zad_dobra.1, ?_⟩, fun o => ?_⟩
  · have := zad_dobra.1
    rw [← zadIzo.ordinalType_congr, type_sum_lex, type_nat_lt, type_eq_one_of_unique]
  · rw [lt_add_one_iff, le_iff_lt_or_eq, lt_omega0]

/-- V dobri urejenosti ni neskončnega strogo padajočega zaporedja: množica členov ima najmanjši element x_k, x_{k+1} pa je manjši.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#padajoce
besedilo: »**Trditev.** V dobro urejeni množici ni neskončnega strogo padajočega zaporedja $x_0 > x_1 > x_2 > \dots$.« -/
theorem padajoce (W : Type u) [LinearOrder W] (h : ∀ s : Set W, s.Nonempty → ∃ m, IsLeast s m) :
    ¬ ∃ x : ℕ → W, ∀ n, x (n + 1) < x n := by
  rintro ⟨x, hx⟩
  obtain ⟨m, ⟨k, rfl⟩, hl⟩ := h (Set.range x) ⟨x 0, 0, rfl⟩
  exact (hx k).not_ge (hl ⟨k + 1, rfl⟩)
example := padajoce ℕ naravna

/-- Dokazni korak: neprazna množica členov ima najmanjši element x_k in če zaporedje pada, je x_{k+1} < x_k protislovje.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#padajoce-dokaz
besedilo: »*Dokaz.* Množica $\{x_0, x_1, \dots\}$ je neprazna, zato ima najmanjši element $x_k$. Toda $x_{k+1} < x_k$, protislovje. $\square$« -/
theorem padajoce_dokaz (W : Type u) [LinearOrder W] [WellFoundedLT W] (x : ℕ → W) :
    (Set.range x).Nonempty ∧ ∃ k, IsLeast (Set.range x) (x k) ∧ ¬ x (k + 1) < x k := by
  have h : (Set.range x).Nonempty := ⟨x 0, 0, rfl⟩
  obtain ⟨m, ⟨k, rfl⟩, hl⟩ := (dobra_urejenost W).1 inferInstance _ h
  exact ⟨h, k, ⟨⟨k, rfl⟩, hl⟩, (hl ⟨k + 1, rfl⟩).not_gt⟩

/-- Velja tudi obrat: linearna urejenost brez neskončnega strogo padajočega zaporedja je dobra.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#padajoce-obrat
besedilo: »Velja tudi obrat (za dokaz potrebujemo šibko obliko aksioma izbire)« -/
theorem padajoce_obrat (W : Type u) [LinearOrder W] (h : ¬ ∃ x : ℕ → W, ∀ n, x (n + 1) < x n) :
    WellFoundedLT W := by
  exact wellFounded_iff_isEmpty_descending_chain.2 ⟨fun x => h ⟨x.1, x.2⟩⟩
example := padajoce_obrat ℕ (padajoce ℕ naravna)

/-- Dobra urejenost in odsotnost neskončnega padajočega zaporedja sta ekvivalentni.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#padajoce-ekv
besedilo: »dobra urejenost: vsaka neprazna podmnožica ima najmanjši element; ekvivalentno: ni neskončnega padajočega zaporedja« -/
theorem padajoce_ekv (W : Type u) [LinearOrder W] :
    (∀ s : Set W, s.Nonempty → ∃ m, IsLeast s m) ↔ ¬ ∃ x : ℕ → W, ∀ n, x (n + 1) < x n :=
  ⟨padajoce W, fun h => (dobra_urejenost W).1 (padajoce_obrat W h)⟩
example := (padajoce_ekv ℕ).1 naravna

/-- Dobra urejenost: linearna urejenost z najmanjšimi elementi; padajočih zaporedij ni.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#povzetek-dobra
besedilo: »Dobra urejenost: linearna, vsaka neprazna podmnožica ima najmanjši element; ni neskončnih padajočih zaporedij.« -/
theorem povzetek_dobra (W : Type u) [LinearOrder W] [WellFoundedLT W] :
    (∀ s : Set W, s.Nonempty → ∃ m, IsLeast s m) ∧ ¬ ∃ x : ℕ → W, ∀ n, x (n + 1) < x n :=
  ⟨(dobra_urejenost W).1 inferInstance, padajoce W ((dobra_urejenost W).1 inferInstance)⟩
example := (povzetek_dobra ℕ).1 {3} ⟨3, rfl⟩

/-- Padajoče zaporedje ordinalov (tudi pod ω·2) je končno.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#padajoce-ordinali
besedilo: »Padajoče zaporedje ordinalov je končno (ni neskončnih padajočih zaporedij v dobri urejenosti).« -/
theorem padajoce_ordinali : (¬ ∃ x : ℕ → Ordinal.{u}, ∀ n, x (n + 1) < x n) ∧
    ¬ ∃ x : ℕ → Set.Iio (ω * 2 : Ordinal.{u}), ∀ n, x (n + 1) < x n :=
  ⟨padajoce _ ((dobra_urejenost _).1 inferInstance), padajoce _ ((dobra_urejenost _).1 inferInstance)⟩

/-- Ordinalov pod ω·2 je neskončno, padajoče zaporedje pa je vedno končno.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#padajoce-pod
besedilo: »Ordinalov pod $\omega \cdot 2$ je res neskončno, a padajoče zaporedje v dobri urejenosti je vedno končno.« -/
theorem padajoce_pod : (Set.Iio (ω * 2 : Ordinal.{u})).Infinite ∧
    ¬ ∃ x : ℕ → Set.Iio (ω * 2 : Ordinal.{u}), ∀ n, x (n + 1) < x n := by
  refine ⟨?_, padajoce_ordinali.2⟩
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => (n : Ordinal.{u})) (fun a b h => by simpa using h) fun n => ?_
  have h : ω ≤ (ω * 2 : Ordinal.{u}) := le_mul_left _ (by simp)
  exact (natCast_lt_omega0 n).trans_le h

/-- ℕ z obratno urejenostjo ni dobro urejena: 0, 1, 2, … je v njej strogo padajoče zaporedje, cela množica nima najmanjšega.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer1-a
besedilo: »(a) Zaporedje $0, 1, 2, \dots$ je v tej urejenosti strogo padajoče in neskončno, zato to ni dobra urejenost. (Celotna množica nima najmanjšega elementa.)« -/
theorem obratna : (∀ n : ℕ, OrderDual.toDual (n + 1) < OrderDual.toDual n) ∧ ¬ WellFoundedLT ℕᵒᵈ ∧
    ¬ ∃ m, IsLeast (Set.univ : Set ℕᵒᵈ) m := by
  have h : ¬ ∃ m, IsLeast (Set.univ : Set ℕᵒᵈ) m := by
    rintro ⟨m, -, hl⟩
    have := hl (Set.mem_univ (OrderDual.toDual (OrderDual.ofDual m + 1)))
    have h2 : OrderDual.ofDual m + 1 ≤ OrderDual.ofDual m := this
    omega
  exact ⟨fun n => OrderDual.toDual_lt_toDual.2 (Nat.lt_succ_self n), fun hw => h ((dobra_urejenost _).1 hw _ ⟨OrderDual.toDual 0, trivial⟩), h⟩

/-- Množica {1 − 1/n ; n ≥ 1} ∪ {1}. -/
@[expose] def M : Set ℝ := {x | ∃ n : ℕ, 1 ≤ n ∧ x = 1 - 1 / n} ∪ {1}
/-- Preslikava vrste ω + 1 v množico M. -/
@[expose] noncomputable def vM : ℕ ⊕ₗ Unit → M := fun x => match ofLex x with
  | Sum.inl n => ⟨1 - 1 / ((n + 1 : ℕ) : ℝ), Or.inl ⟨n + 1, by omega, rfl⟩⟩
  | Sum.inr _ => ⟨1, Or.inr rfl⟩

/-- Preslikava vM je strogo naraščajoča.
pomozno -/
theorem vM_mono : StrictMono vM := by
  intro a b h
  induction a using Lex.rec with | _ a
  induction b using Lex.rec with | _ b
  have h' : Sum.Lex (· < ·) (· < ·) a b := h
  rcases a with a | a <;> rcases b with b | b
  · have h1 : a < b := by simpa using h'
    change (1 - 1 / ((a + 1 : ℕ) : ℝ)) < 1 - 1 / ((b + 1 : ℕ) : ℝ)
    have : 1 / ((b + 1 : ℕ) : ℝ) < 1 / ((a + 1 : ℕ) : ℝ) :=
      one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.succ_lt_succ h1)
    linarith
  · change (1 - 1 / ((a + 1 : ℕ) : ℝ)) < 1
    have : 0 < 1 / ((a + 1 : ℕ) : ℝ) := by positivity
    linarith
  · simp at h'
  · simp at h'
/-- Preslikava vM je surjektivna.
pomozno -/
theorem vM_surj : Function.Surjective vM := by
  rintro ⟨x, ⟨n, hn, rfl⟩ | rfl⟩
  · refine ⟨toLex (Sum.inl (n - 1)), Subtype.ext ?_⟩
    change 1 - 1 / ((n - 1 + 1 : ℕ) : ℝ) = _
    rw [Nat.sub_add_cancel hn]
  · exact ⟨toLex (Sum.inr ()), rfl⟩

/-- Množica M je dobro urejena in 1 je njen največji element.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#preveri-m
besedilo: »Je $\{1 - \frac{1}{n} ;\ n \ge 1\} \cup \{1\}$ z običajno urejenostjo dobro urejena? (Da: vsaka neprazna podmnožica ima najmanjši element, $1$ je na koncu.)« -/
theorem m_dobra : WellFoundedLT M ∧ IsGreatest M 1 := by
  refine ⟨(vM_mono.orderIsoOfSurjective _ vM_surj).symm.toRelIsoLT.toRelEmbedding.wellFounded wellFounded_lt, Or.inr rfl, ?_⟩
  rintro x (⟨n, hn, rfl⟩ | rfl)
  · have : 0 ≤ 1 / (n : ℝ) := by positivity
    linarith
  · exact le_rfl

/-- Tip urejenosti M je ω + 1.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer1-b
besedilo: »(b) Elementi $0 < \frac12 < \frac23 < \dots$ tvorijo kopijo $\omega$, $1$ je večji od vseh. Neprazna podmnožica, ki vsebuje kak $1 - \frac1n$, ima najmanjšega med njimi; podmnožica $\{1\}$ ima $1$. Tip je $\omega + 1$.« -/
theorem m_tip : ∃ _h : WellFoundedLT M, type ((· < ·) : M → M → Prop) = ω + 1 := by
  refine ⟨m_dobra.1, ?_⟩
  have := m_dobra.1
  rw [← (vM_mono.orderIsoOfSurjective _ vM_surj).toRelIsoLT.ordinalType_congr]
  change type (Sum.Lex ((· < ·) : ℕ → ℕ → Prop) ((· < ·) : Unit → Unit → Prop)) = _
  rw [type_sum_lex, type_nat_lt, type_eq_one_of_unique]

/-- Leksikografska urejenost na ℕ × ℕ je dobra, tipa ω·ω; najmanjši element ima najmanjšo prvo in pri njej najmanjšo drugo komponento.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer1-c
besedilo: »(c) Za fiksen $a$ so pari $(a, 0) < (a, 1) < \dots$ kopija $\omega$; kopije si sledijo po $a = 0, 1, 2, \dots$, torej $\omega$-krat. Najmanjši element neprazne $S$: vzamemo najmanjši $a$, ki nastopa v $S$, in med pari s tem $a$ najmanjši $b$. Tip je $\omega \cdot \omega$.« -/
theorem leks : WellFoundedLT (ℕ ×ₗ ℕ) ∧ type (Prod.Lex ((· < ·) : ℕ → ℕ → Prop) ((· < ·) : ℕ → ℕ → Prop)) = ω * ω ∧
    (∀ a b c d : ℕ, toLex (a, b) < toLex (c, d) ↔ a < c ∨ a = c ∧ b < d) ∧
    ∀ (s : Set (ℕ ×ₗ ℕ)) (a b : ℕ), IsLeast {x | ∃ y, toLex (x, y) ∈ s} a → IsLeast {y | toLex (a, y) ∈ s} b →
      IsLeast s (toLex (a, b)) := by
  refine ⟨inferInstance, by rw [type_prod_lex, type_nat_lt], fun a b c d => by simp [Prod.Lex.toLex_lt_toLex], ?_⟩
  intro s a b ha hb
  refine ⟨hb.1, fun x hx => ?_⟩
  induction x using Lex.rec with | _ x
  obtain ⟨x, y⟩ := x
  have h1 : a ≤ x := ha.2 ⟨y, hx⟩
  rcases h1.lt_or_eq with h | rfl
  · exact Prod.Lex.toLex_le_toLex.2 (Or.inl h)
  · exact Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, hb.2 hx⟩)
example := leks.2.2.2 {toLex (2, 3)} 2 3 ⟨⟨3, rfl⟩, by rintro x ⟨y, h⟩; simp at h; omega⟩
  ⟨rfl, by intro y h; simp at h; omega⟩

/-- Vsako padajoče zaporedje paketov je končno, čeprav ima (1, 0) pred sabo vse pakete (0, b).
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer1-odgovor
besedilo: »Odgovor: (a) ni dobra urejenost; (b) je, tipa $\omega + 1$; (c) je, tipa $\omega \cdot \omega$. Pri (c) potrošnik nikoli ne »zamenja« ene enote prve dobrine za poljubno veliko druge, zato je vsako padajoče zaporedje paketov končno, čeprav ima paket $(1, 0)$ pred sabo neskončno mnogo paketov $(0, b)$.« -/
theorem paketi : (¬ WellFoundedLT ℕᵒᵈ) ∧ (∃ _h : WellFoundedLT M, type ((· < ·) : M → M → Prop) = ω + 1) ∧
    WellFoundedLT (ℕ ×ₗ ℕ) ∧ type (Prod.Lex ((· < ·) : ℕ → ℕ → Prop) ((· < ·) : ℕ → ℕ → Prop)) = ω * ω ∧
    (¬ ∃ x : ℕ → ℕ ×ₗ ℕ, ∀ n, x (n + 1) < x n) ∧ (∀ b : ℕ, toLex (0, b) < toLex (1, 0)) ∧
    (Set.Iio (toLex ((1, 0) : ℕ × ℕ))).Infinite := by
  have h : ∀ b : ℕ, toLex (0, b) < toLex (1, 0) := fun b => by simp [Prod.Lex.toLex_lt_toLex]
  refine ⟨obratna.2.1, m_tip, leks.1, leks.2.1, padajoce _ ((dobra_urejenost _).1 leks.1), h, ?_⟩
  exact Set.infinite_of_injective_forall_mem (f := fun b : ℕ => toLex (0, b)) (fun a b h => by simpa using h) h

/-! ## Izomorfizem in lema -/

/-- Med linearnima urejenostma je bijekcija, ki ohranja <, izomorfizem; dobri urejenosti sta izomorfni natanko tedaj, ko imata isti tip.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#izomorfnost
besedilo: »Linearni urejenosti $(A, <)$ in $(B, \prec)$ sta **izomorfni**, če obstaja bijekcija $f\colon A \to B$, da iz $x < y$ sledi $f(x) \prec f(y)$. Izomorfne urejenosti imajo isti **tip urejenosti**.« -/
theorem izomorfnost (A B : Type u) [LinearOrder A] [LinearOrder B] :
    ((∃ f : A → B, Function.Bijective f ∧ ∀ x y, x < y → f x < f y) ↔ Nonempty (A ≃o B)) ∧
    ∀ [WellFoundedLT A] [WellFoundedLT B],
      type ((· < ·) : A → A → Prop) = type ((· < ·) : B → B → Prop) ↔ Nonempty (A ≃o B) := by
  refine ⟨⟨fun ⟨f, hb, hm⟩ => ⟨StrictMono.orderIsoOfSurjective f (fun x y => hm x y) hb.2⟩,
    fun ⟨e⟩ => ⟨e, e.bijective, fun _ _ h => e.strictMono h⟩⟩, ?_⟩
  intro _ _
  rw [type_eq]
  exact ⟨fun ⟨e⟩ => ⟨OrderIso.ofRelIsoLT e⟩, fun ⟨e⟩ => ⟨e.toRelIsoLT⟩⟩

/-- Lema o strogo naraščajoči preslikavi, z dokazom prek najmanjšega elementa množice {x ; f(x) < x}.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#lema
besedilo: »**Lema.** Če je $(W, <)$ dobro urejena in $f\colon W \to W$ strogo naraščajoča, je $f(x) \ge x$ za vsak $x \in W$.« -/
theorem lema (W : Type u) [LinearOrder W] [WellFoundedLT W] (f : W → W) (hf : StrictMono f) (x : W) : x ≤ f x := by
  by_contra hx
  obtain ⟨x₀, h0, hl⟩ := (dobra_urejenost W).1 inferInstance {x | f x < x} ⟨x, not_le.1 hx⟩
  have h1 : f (f x₀) < f x₀ := hf h0
  exact (hl h1).not_gt h0
example := lema ℕ (fun n => n + 1) (fun _ _ h => by simpa using h) 3

/-- Dokazni korak: če je f(x) < x, je tudi y = f(x) v množici S in je manjši, zato S nima najmanjšega elementa.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#lema-dokaz
besedilo: »*Dokaz.* Recimo, da množica $S = \{x \in W ;\ f(x) < x\}$ ni prazna. Naj bo $x_0$ njen najmanjši element in $y = f(x_0) < x_0$. Ker $f$ strogo narašča, je $f(y) < f(x_0) = y$, torej je $y \in S$ in $y < x_0$. To je v nasprotju z izbiro $x_0$. $\square$« -/
theorem lema_dokaz (W : Type u) [LinearOrder W] [WellFoundedLT W] (f : W → W) (hf : StrictMono f) :
    (∀ x₀ ∈ {x | f x < x}, f x₀ ∈ {x | f x < x} ∧ f x₀ < x₀) ∧ (¬ ∃ x₀, IsLeast {x | f x < x} x₀) ∧ {x | f x < x} = ∅ := by
  have h : ∀ x₀ ∈ {x | f x < x}, f x₀ ∈ {x | f x < x} ∧ f x₀ < x₀ := fun x₀ h => ⟨hf h, h⟩
  refine ⟨h, fun ⟨x₀, h0, hl⟩ => (hl (h x₀ h0).1).not_gt (h x₀ h0).2, ?_⟩
  exact Set.eq_empty_of_forall_notMem fun x hx => (lema W f hf x).not_gt hx
example := lema_dokaz ℕ (fun n => n + 1) (fun _ _ h => by simpa using h)

/-- Dobro urejena množica ni izomorfna nobenemu svojemu začetnemu odseku.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#odsek
besedilo: »Dobro urejena množica ni izomorfna nobenemu svojemu **začetnemu odseku** $W_a = \{x ;\ x < a\}$: izomorfizem $f\colon W \to W_a$ bi dal $f(a) < a$.« -/
theorem odsek (W : Type u) [LinearOrder W] [WellFoundedLT W] (a : W) : IsEmpty (W ≃o Set.Iio a) := by
  refine ⟨fun f => ?_⟩
  have h1 := lema W (fun x => (f x : W)) (fun x y h => f.strictMono h) a
  exact (f a).2.not_ge h1

/-- Izomorfizem med dobrima urejenostma je en sam: f(x) ≥ g(x) in simetrično g(x) ≥ f(x).
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#enolicnost
besedilo: »Izomorfizem med dvema dobro urejenima množicama je en sam: za izomorfizma $f, g$ je $g^{-1} \circ f$ strogo naraščajoča, zato $f(x) \ge g(x)$; simetrično $g(x) \ge f(x)$.« -/
theorem enolicnost (A B : Type u) [LinearOrder A] [LinearOrder B] [WellFoundedLT A] (f g : A ≃o B) :
    StrictMono (fun x => g.symm (f x)) ∧ (∀ x, g x ≤ f x) ∧ (∀ x, f x ≤ g x) ∧ f = g := by
  have key : ∀ f g : A ≃o B, ∀ x, g x ≤ f x := fun f g x => by
    have := lema A (fun x => g.symm (f x)) (fun x y h => g.symm.strictMono (f.strictMono h)) x
    simpa using g.monotone this
  exact ⟨fun x y h => g.symm.strictMono (f.strictMono h), key f g, key g f, OrderIso.ext (funext fun x => le_antisymm (key g f x) (key f g x))⟩

/-- Primerljivost: za dobri urejenosti velja natanko ena od treh možnosti.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primerljivost
besedilo: »(**Primerljivost**) Za dve dobro urejeni množici velja natanko ena od možnosti: sta izomorfni, prva je izomorfna začetnemu odseku druge ali obratno.« -/
theorem primerljivost (A B : Type u) [LinearOrder A] [LinearOrder B] [WellFoundedLT A] [WellFoundedLT B] :
    (Nonempty (A ≃o B) ∧ (¬ ∃ b : B, Nonempty (A ≃o Set.Iio b)) ∧ ¬ ∃ a : A, Nonempty (B ≃o Set.Iio a)) ∨
    ((¬ Nonempty (A ≃o B)) ∧ (∃ b : B, Nonempty (A ≃o Set.Iio b)) ∧ ¬ ∃ a : A, Nonempty (B ≃o Set.Iio a)) ∨
    ((¬ Nonempty (A ≃o B)) ∧ (¬ ∃ b : B, Nonempty (A ≃o Set.Iio b)) ∧ ∃ a : A, Nonempty (B ≃o Set.Iio a)) := by
  have key : ∀ (X Y : Type u) [LinearOrder X] [LinearOrder Y] [WellFoundedLT X] [WellFoundedLT Y],
      (∃ b : Y, Nonempty (X ≃o Set.Iio b)) ↔ type ((· < ·) : X → X → Prop) < type ((· < ·) : Y → Y → Prop) := by
    intro X Y _ _ _ _
    constructor
    · rintro ⟨b, ⟨e⟩⟩
      rw [e.toRelIsoLT.ordinalType_congr]
      exact typein_lt_type (· < ·) b
    · intro h
      obtain ⟨b, hb⟩ := typein_surj (· < ·) h
      exact ⟨b, ((izomorfnost X (Set.Iio b)).2).1 hb.symm⟩
  have h2 := @(izomorfnost A B).2 _ _
  rw [key A B, key B A, ← h2]
  rcases lt_trichotomy (type ((· < ·) : A → A → Prop)) (type ((· < ·) : B → B → Prop)) with h | h | h
  · exact Or.inr (Or.inl ⟨h.ne, h, h.not_gt⟩)
  · exact Or.inl ⟨h, h.not_lt, h.symm.not_lt⟩
  · exact Or.inr (Or.inr ⟨h.ne', h.not_gt, h⟩)

/-- Vse tri posledice leme skupaj.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#posledice
besedilo: »Strogo naraščajoča $f\colon W \to W$ izpolni $f(x) \ge x$; zato dobra urejenost ni izomorfna začetnemu odseku in izomorfizem je enoličen; dobre urejenosti so primerljive.« -/
theorem posledice (W B : Type u) [LinearOrder W] [LinearOrder B] [WellFoundedLT W] [WellFoundedLT B] :
    (∀ f : W → W, StrictMono f → ∀ x, x ≤ f x) ∧ (∀ a : W, IsEmpty (W ≃o Set.Iio a)) ∧ (∀ f g : W ≃o B, f = g) ∧
    (Nonempty (W ≃o B) ∨ (∃ b : B, Nonempty (W ≃o Set.Iio b)) ∨ ∃ a : W, Nonempty (B ≃o Set.Iio a)) := by
  refine ⟨lema W, odsek W, fun f g => (enolicnost W B f g).2.2.2, ?_⟩
  rcases primerljivost W B with h | h | h
  · exact Or.inl h.1
  · exact Or.inr (Or.inl h.2.1)
  · exact Or.inr (Or.inr h.2.2)
example := (posledice ℕ ℕ).1 (fun n => n + 1) (fun _ _ h => by simpa using h)

/-- Lema pri nalogi: s protislovjem in najmanjšim elementom množice S; hkrati je S res prazna.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga2-lema
besedilo: »Lema: $(W, <)$ dobro urejena, $f\colon W \to W$ strogo naraščajoča $\Rightarrow$ $f(x) \ge x$ za vse $x$. Dokaz s protislovjem in najmanjšim elementom množice $S = \{x ;\ f(x) < x\}$ kot v Bloku 2.« -/
theorem naloga2_lema (W : Type u) [LinearOrder W] [WellFoundedLT W] (f : W → W) (hf : StrictMono f) :
    (∀ x, x ≤ f x) ∧ {x | f x < x} = ∅ :=
  ⟨lema W f hf, Set.eq_empty_of_forall_notMem fun x hx => (lema W f hf x).not_gt hx⟩
example := naloga2_lema ℕ (fun n => n + 1) (fun _ _ h => by simpa using h)

/-- (i) Izomorfizem na začetni odsek bi dal hkrati f(a) ≥ a in f(a) < a.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga2-odsek
besedilo: »(i) Naj bo $f\colon W \to W_a$ izomorfizem. Kot preslikava $W \to W$ je strogo naraščajoča, zato $f(a) \ge a$. Toda $f(a) \in W_a$, torej $f(a) < a$. Protislovje.« -/
theorem naloga2_odsek (W : Type u) [LinearOrder W] [WellFoundedLT W] (a : W) :
    (∀ f : W ≃o Set.Iio a, StrictMono (fun x => (f x : W)) ∧ a ≤ (f a : W) ∧ (f a : W) < a) ∧ IsEmpty (W ≃o Set.Iio a) :=
  ⟨fun f => ⟨fun _ _ h => f.strictMono h, lema W (fun x => (f x : W)) (fun _ _ h => f.strictMono h) a, (f a).2⟩, odsek W a⟩

/-- (ii) Preslikava h = g⁻¹ ∘ f je strogo naraščajoča, zato h(x) ≥ x in f(x) ≥ g(x).
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga2-enolicnost
besedilo: »(ii) Naj bosta $f, g\colon A \to B$ izomorfizma. Tedaj je $h = g^{-1} \circ f\colon A \to A$ strogo naraščajoča, zato $h(x) \ge x$, torej $f(x) \ge g(x)$ (uporabi $g$, ki ohranja urejenost).« -/
theorem naloga2_enolicnost (A B : Type u) [LinearOrder A] [LinearOrder B] [WellFoundedLT A] (f g : A ≃o B) :
    StrictMono (fun x => g.symm (f x)) ∧ (∀ x, x ≤ g.symm (f x)) ∧ ∀ x, g x ≤ f x :=
  ⟨(enolicnost A B f g).1, lema A _ (enolicnost A B f g).1, (enolicnost A B f g).2.1⟩

/-- Simetrično velja g(x) ≥ f(x), zato f = g.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga2-simetrija
besedilo: »Simetrično $g(x) \ge f(x)$, zato $f = g$.« -/
theorem naloga2_simetrija (A B : Type u) [LinearOrder A] [LinearOrder B] [WellFoundedLT A] (f g : A ≃o B) :
    (∀ x, f x ≤ g x) ∧ f = g :=
  ⟨(enolicnost A B f g).2.2.1, (enolicnost A B f g).2.2.2⟩

/-- (ℕ, <) je izomorfna ℕ brez 0 z n ↦ n + 1; ta množica ni začetni odsek.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#preveri-zamik
besedilo: »(Da, z $n \mapsto n + 1$; to ni začetni odsek, zato lema ne nasprotuje.)« -/
theorem zamik : (∃ e : ℕ ≃o {n : ℕ // n ≠ 0}, ∀ n, (e n : ℕ) = n + 1) ∧ ∀ a : ℕ, {n : ℕ | n ≠ 0} ≠ Set.Iio a := by
  constructor
  · refine ⟨StrictMono.orderIsoOfSurjective (fun n => (⟨n + 1, by omega⟩ : {n : ℕ // n ≠ 0}))
      (fun a b h => Subtype.mk_lt_mk.2 (by omega)) ?_, fun n => rfl⟩
    rintro ⟨n, hn⟩
    exact ⟨n - 1, Subtype.ext (by simp; omega)⟩
  · intro a h
    have h1 : (a + 1) ∈ {n : ℕ | n ≠ 0} := by simp
    rw [h] at h1
    have : a + 1 < a := h1
    omega

/-- Na ℤ izomorfizem ni enoličen (premik in identiteta), lema pa odpove za x ↦ x − 1.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#cela-premik
besedilo: »Za $(\mathbb Z, <)$ ne velja: $x \mapsto x + 1$ in identiteta sta različna izomorfizma $\mathbb Z \to \mathbb Z$. Lema odpove, ker $x \mapsto x - 1$ strogo narašča, a $x - 1 < x$; v $\mathbb Z$ ni najmanjšega elementa, na katerem bi dokaz temeljil.« -/
theorem cela_premik : (∃ f g : ℤ ≃o ℤ, (∀ x, f x = x + 1) ∧ (∀ x, g x = x) ∧ f ≠ g) ∧ StrictMono (fun x : ℤ => x - 1) ∧
    (∀ x : ℤ, x - 1 < x) ∧ ¬ ∃ m, IsLeast (Set.univ : Set ℤ) m := by
  refine ⟨⟨OrderIso.addRight 1, OrderIso.refl ℤ, fun x => rfl, fun x => rfl, fun h => ?_⟩, fun a b h => by simpa using h,
    fun x => by omega, ?_⟩
  · have := congrArg (fun e : ℤ ≃o ℤ => e 0) h
    simp at this
  · rintro ⟨m, -, hl⟩
    have := hl (Set.mem_univ (m - 1)); omega

/-! ## Ordinali -/

/-- Von Neumannov ordinal: tranzitivna množica, ki jo ∈ dobro ureja.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#ordinal
besedilo: »**Definicija.** Množica $\alpha$ je **ordinal**, če je **tranzitivna** (iz $x \in \alpha$ sledi $x \subseteq \alpha$) in z relacijo $\in$ dobro urejena.« -/
theorem ordinal (x : ZFSet.{u}) :
    x.IsOrdinal ↔ (∀ y ∈ x, y ⊆ x) ∧ IsWellOrder _ (Subrel (· ∈ ·) (· ∈ x)) := by
  rw [ZFSet.isOrdinal_iff_isWellOrder]
  rfl
example := (ordinal (toZFSet 1)).1 (ZFSet.isOrdinal_toZFSet 1)

/-- Naslednik ordinala α je α ∪ {α}.
pomozno -/
theorem vn_naslednik (a : Ordinal.{u}) : (a + 1).toZFSet = a.toZFSet ∪ {a.toZFSet} := by
  ext x
  rw [mem_toZFSet_iff]
  constructor
  · rintro ⟨b, hb, rfl⟩
    rcases (lt_add_one_iff.1 hb).lt_or_eq with h | rfl
    · simp [h]
    · simp
  · intro h
    rcases ZFSet.mem_union.1 h with h | h
    · obtain ⟨b, hb, rfl⟩ := mem_toZFSet_iff.1 h
      exact ⟨b, hb.trans (lt_add_one a), rfl⟩
    · exact ⟨a, lt_add_one a, (ZFSet.mem_singleton.1 h).symm⟩

/-- 0 = ∅, 1 = {0}, 2 = {0, 1}, n + 1 = n ∪ {n}.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#von-neumann
besedilo: »$$0 = \emptyset, \quad 1 = \{0\}, \quad 2 = \{0, 1\}, \quad n + 1 = n \cup \{n\}$$« -/
theorem von_neumann : toZFSet.{u} 0 = ∅ ∧ toZFSet.{u} 1 = {toZFSet.{u} 0} ∧ toZFSet.{u} 2 = {toZFSet.{u} 0, toZFSet.{u} 1} ∧
    ∀ n : ℕ, toZFSet.{u} (n + 1) = toZFSet.{u} n ∪ {toZFSet.{u} n} := by
  have h1 : toZFSet.{u} 1 = {toZFSet.{u} 0} := by
    have := vn_naslednik 0
    rw [zero_add] at this
    rw [this, toZFSet_zero]; ext; simp
  refine ⟨toZFSet_zero, h1, ?_, fun n => vn_naslednik n⟩
  have h2 : (2 : Ordinal.{u}) = 1 + 1 := by norm_num
  rw [h2, vn_naslednik]
  ext x
  rw [ZFSet.mem_union, ZFSet.mem_singleton, ZFSet.mem_pair]
  conv_lhs => rw [h1, ZFSet.mem_singleton]
  rw [← h1]

/-- Elementi ω so natanko naravna števila.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#omega-mnozica
besedilo: »$$\omega = \{0, 1, 2, \dots\}$$« -/
theorem omega_mnozica (x : ZFSet.{u}) : x ∈ toZFSet ω ↔ ∃ n : ℕ, x = toZFSet n := by
  rw [mem_toZFSet_iff]
  constructor
  · rintro ⟨a, ha, rfl⟩
    obtain ⟨n, rfl⟩ := lt_omega0.1 ha
    exact ⟨n, rfl⟩
  · rintro ⟨n, rfl⟩
    exact ⟨n, natCast_lt_omega0 n, rfl⟩

/-- Limitni ordinal ni 0 in ni naslednik.
pomozno -/
theorem limitni (o : Ordinal.{u}) : IsSuccLimit o ↔ o ≠ 0 ∧ ¬ ∃ a, o = a + 1 := by
  rw [isSuccLimit_iff, isSuccPrelimit_iff_succ_ne]
  simp only [ne_eq, not_exists, succ_eq_add_one, eq_comm]
example := (limitni ω).1 isSuccLimit_omega0

/-- β < α natanko tedaj, ko β ∈ α; naslednik, limitni ordinali z najmanjšim ω, unija množice ordinalov je ordinal in supremum.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#ordinali-lastnosti
besedilo: »Za ordinala je $\beta < \alpha$ natanko tedaj, ko je $\beta \in \alpha$. **Naslednik** ordinala $\alpha$ je $\alpha + 1 = \alpha \cup \{\alpha\}$. Ordinal, ki ni $0$ in ni naslednik, je **limitni**; najmanjši je $\omega$. Za vsako množico ordinalov je njena unija spet ordinal, in sicer njen **supremum**.« -/
theorem ordinali_lastnosti : (∀ a b : Ordinal.{u}, b < a ↔ b.toZFSet ∈ a.toZFSet) ∧
    (∀ a : Ordinal.{u}, (a + 1).toZFSet = a.toZFSet ∪ {a.toZFSet}) ∧
    IsLeast {o : Ordinal.{u} | o ≠ 0 ∧ ¬ ∃ a, o = a + 1} ω ∧
    ∀ s : ZFSet.{u}, (∀ x ∈ s, x.IsOrdinal) → (ZFSet.sUnion s).IsOrdinal ∧ (∀ x ∈ s, x ⊆ ZFSet.sUnion s) ∧
      ∀ y : ZFSet.{u}, y.IsOrdinal → (∀ x ∈ s, x ⊆ y) → ZFSet.sUnion s ⊆ y := by
  refine ⟨fun a b => toZFSet_mem_toZFSet_iff.symm, vn_naslednik,
    ⟨(limitni ω).1 isSuccLimit_omega0, fun o h => omega0_le_of_isSuccLimit ((limitni o).2 h)⟩, fun s hs => ⟨?_, ?_, ?_⟩⟩
  · rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    constructor
    · intro y hy z hz
      obtain ⟨x, hx, hyx⟩ := ZFSet.mem_sUnion.1 hy
      exact ZFSet.mem_sUnion.2 ⟨x, hx, (hs x hx).isTransitive y hyx hz⟩
    · intro y hy
      obtain ⟨x, hx, hyx⟩ := ZFSet.mem_sUnion.1 hy
      exact (hs x hx).mem hyx
  · exact fun x hx y hy => ZFSet.mem_sUnion.2 ⟨x, hx, hy⟩
  · intro y _ h z hz
    obtain ⟨x, hx, hzx⟩ := ZFSet.mem_sUnion.1 hz
    exact h x hx hzx
example := ordinali_lastnosti.2.2.2 {∅} (by simp)

/-- Vsaka dobro urejena množica je izomorfna natanko enemu ordinalu (množici vseh manjših ordinalov).
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#predstavniki
besedilo: »**Izrek (o predstavnikih).** Vsaka dobro urejena množica je izomorfna natanko enemu ordinalu.« -/
theorem predstavniki (W : Type u) [LinearOrder W] [WellFoundedLT W] : ∃! o : Ordinal.{u}, Nonempty (W ≃o Set.Iio o) := by
  have key : ∀ o : Ordinal.{u}, Nonempty (W ≃o Set.Iio o) ↔ type ((· < ·) : W → W → Prop) = o := by
    intro o
    conv_rhs => rw [← type_toType o]
    rw [(izomorfnost W o.ToType).2]
    exact ⟨fun ⟨e⟩ => ⟨e.trans ToType.mk⟩, fun ⟨e⟩ => ⟨e.trans ToType.mk.symm⟩⟩
  exact ⟨_, (key _).2 rfl, fun o h => ((key o).1 h).symm⟩

/-- Povzetek: ordinal je tranzitivna množica, dobro urejena z ∈; naslednik, prvi limitni ω, predstavnik je en sam.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#povzetek-ordinal
besedilo: »Ordinal: tranzitivna množica, dobro urejena z $\in$; $\alpha + 1 = \alpha \cup \{\alpha\}$, $\omega$ prvi limitni; vsaka dobra urejenost je izomorfna natanko enemu ordinalu.« -/
theorem povzetek_ordinal (W : Type u) [LinearOrder W] [WellFoundedLT W] :
    (∀ x : ZFSet.{u}, x.IsOrdinal ↔ (∀ y ∈ x, y ⊆ x) ∧ IsWellOrder _ (Subrel (· ∈ ·) (· ∈ x))) ∧
    (∀ a : Ordinal.{u}, (a + 1).toZFSet = a.toZFSet ∪ {a.toZFSet}) ∧
    IsLeast {o : Ordinal.{u} | o ≠ 0 ∧ ¬ ∃ a, o = a + 1} ω ∧ ∃! o : Ordinal.{u}, Nonempty (W ≃o Set.Iio o) :=
  ⟨ordinal, vn_naslednik, ordinali_lastnosti.2.2.1, predstavniki W⟩
example := ((povzetek_ordinal ℕ).1 (toZFSet 1)).1 (ZFSet.isOrdinal_toZFSet 1)

/-! ## Transfinitna indukcija -/

/-- Transfinitna indukcija.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#indukcija
besedilo: »**Izrek (transfinitna indukcija).** Naj bo $P$ lastnost ordinalov. Če za vsak ordinal $\alpha$ velja: iz $P(\beta)$ za vse $\beta < \alpha$ sledi $P(\alpha)$, potem $P$ velja za vse ordinale.« -/
theorem indukcija (P : Ordinal.{u} → Prop) (h : ∀ a, (∀ b < a, P b) → P a) (a : Ordinal.{u}) : P a := by
  by_contra ha
  obtain ⟨m, hm, hl⟩ := (dobra_urejenost Ordinal.{u}).1 inferInstance {b | ¬ P b} ⟨a, ha⟩
  exact hm (h m fun b hb => by_contra fun hn => (hl hn).not_gt hb)
example := indukcija (fun a => 0 ≤ a) (fun _ _ => zero_le) ω

/-- Dokazni korak: če P ne velja za γ, obstaja najmanjši α ≤ γ brez P, za vse manjše pa P velja; po predpostavki je to protislovje.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#indukcija-dokaz
besedilo: »*Dokaz.* Če $P$ ne bi veljala za neki $\gamma$, bi bila množica $\{\beta \le \gamma ;\ \neg P(\beta)\}$ neprazna podmnožica dobro urejene $\gamma + 1$ in bi imela najmanjši element $\alpha$. Za vse $\beta < \alpha$ velja $P(\beta)$, po predpostavki torej $P(\alpha)$, protislovje. $\square$« -/
theorem indukcija_dokaz (P : Ordinal.{u} → Prop) (γ : Ordinal.{u}) (hγ : ¬ P γ) :
    ∃ a, IsLeast {b | b ≤ γ ∧ ¬ P b} a ∧ (∀ b < a, P b) ∧ ¬ ∀ a, (∀ b < a, P b) → P a := by
  obtain ⟨m, hm, hl⟩ := (dobra_urejenost Ordinal.{u}).1 inferInstance {b | b ≤ γ ∧ ¬ P b} ⟨γ, le_rfl, hγ⟩
  have h : ∀ b < m, P b := fun b hb => by_contra fun hn => (hl ⟨hb.le.trans hm.1, hn⟩).not_gt hb
  exact ⟨m, ⟨hm, hl⟩, h, fun H => hm.2 (H m h)⟩
example := indukcija_dokaz (fun a => a = 0) 1 (by simp)

/-- Indukcija s tremi primeri: začetni korak, naslednik in limitni korak.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#indukcija-trije
besedilo: »**limitni korak:** če je $\lambda$ limitni in $P(\beta)$ velja za vse $\beta < \lambda$, velja $P(\lambda)$.« -/
theorem indukcija_trije (P : Ordinal.{u} → Prop) (h0 : P 0) (hs : ∀ a, P a → P (a + 1))
    (hl : ∀ l, (l ≠ 0 ∧ ¬ ∃ a, l = a + 1) → (∀ b < l, P b) → P l) (a : Ordinal.{u}) : P a :=
  indukcija P (fun a ih => by
    by_cases h : a = 0
    · exact h ▸ h0
    · by_cases h2 : ∃ b, a = b + 1
      · obtain ⟨b, rfl⟩ := h2
        exact hs b (ih b (lt_add_one b))
      · exact hl a ⟨h, h2⟩ ih) a
example := indukcija_trije (fun a => 0 ≤ a) le_rfl (fun _ _ => zero_le) (fun _ _ _ => zero_le) ω

/-- Vsako naravno število razen 0 je naslednik.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naravna-naslednik
besedilo: »(Vsako naravno število razen $0$ je naslednik.)« -/
theorem naravna_naslednik (n : ℕ) (h : n ≠ 0) : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
example := naravna_naslednik 3 (by norm_num)

/-- Brez limitnega koraka: lastnost »biti končen« prestane začetni korak in naslednika, velja le za končne ordinale, ne pa za ω in ω + 1.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#napaka-limitni
besedilo: »**Indukcija brez limitnega koraka.** Začetni korak in korak naslednika dokažeta trditev le za končne ordinale; brez limitnega koraka ne dosežemo niti $\omega$ (in s tem ne $\omega + 1$).« -/
theorem napaka_limitni : ∃ P : Ordinal.{u} → Prop, P 0 ∧ (∀ a, P a → P (a + 1)) ∧ (∀ a, P a ↔ ∃ n : ℕ, a = n) ∧
    ¬ P ω ∧ ¬ P (ω + 1) := by
  refine ⟨fun a => a < ω, omega0_pos, fun a h => isSuccLimit_omega0.succ_lt h, fun a => lt_omega0, lt_irrefl _, ?_⟩
  exact not_lt.2 (lt_add_one ω).le

/-! ## Ordinalna aritmetika -/

/-- Vsota je tip vrste, v kateri kopiji prve sledi kopija druge; produkt je tip leksikografske ureditve, najprej po drugem faktorju.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#vsota-produkt
besedilo: »**Vsota** $\alpha + \beta$ je tip urejenosti, ko za kopijo $\alpha$ postavimo kopijo $\beta$. **Produkt** $\alpha \cdot \beta$ je tip, ko $\beta$-krat zapored postavimo kopijo $\alpha$ (leksikografsko na $\beta \times \alpha$, najprej po $\beta$). Rekurzivno:« -/
theorem vsota_produkt (A B : Type u) (r : A → A → Prop) (s : B → B → Prop) [IsWellOrder A r] [IsWellOrder B s] :
    type r + type s = type (Sum.Lex r s) ∧ type r * type s = type (Prod.Lex s r) :=
  ⟨(type_sum_lex r s).symm, (type_prod_lex r s).symm⟩

/-- Rekurzivna pravila za vsoto; v limitnem koraku supremum.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#vsota-rekurzija
besedilo: »$\alpha + 0 = \alpha$, $\alpha + (\beta + 1) = (\alpha + \beta) + 1$, za limitni $\lambda$: $\alpha + \lambda = \sup_{\beta < \lambda}(\alpha + \beta)$« -/
theorem vsota_rekurzija (a : Ordinal.{u}) : a + 0 = a ∧ (∀ b, a + (b + 1) = (a + b) + 1) ∧
    ∀ l, IsSuccLimit l → IsLUB ((fun b => a + b) '' Set.Iio l) (a + l) :=
  ⟨add_zero a, fun b => (add_assoc a b 1).symm, fun _ h => (isNormal_add_right a).isLUB_image_Iio_of_isSuccLimit h⟩
example := (vsota_rekurzija 1).2.2 ω isSuccLimit_omega0

/-- Limitni korak za produkt.
pomozno -/
theorem produkt_limita (a l : Ordinal.{u}) (h : IsSuccLimit l) : IsLUB ((fun b => a * b) '' Set.Iio l) (a * l) := by
  rcases eq_or_ne a 0 with rfl | ha
  · constructor
    · rintro _ ⟨b, -, rfl⟩; simp
    · intro x _; simp
  · exact (isNormal_mul_right (pos_iff_ne_zero.2 ha)).isLUB_image_Iio_of_isSuccLimit h
example := produkt_limita 2 ω isSuccLimit_omega0

/-- Rekurzivna pravila za vsoto in produkt.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#aritmetika-rekurzija
besedilo: »$\alpha + 0 = \alpha$, $\alpha + (\beta + 1) = (\alpha + \beta) + 1$, za limitni $\lambda$: $\alpha + \lambda = \sup_{\beta < \lambda} (\alpha + \beta)$; $\alpha \cdot 0 = 0$, $\alpha \cdot (\beta + 1) = \alpha \cdot \beta + \alpha$, za limitni $\lambda$: $\alpha \cdot \lambda = \sup_{\beta < \lambda} \alpha \cdot \beta$« -/
theorem aritmetika_rekurzija (a : Ordinal.{u}) : (a + 0 = a ∧ (∀ b, a + (b + 1) = (a + b) + 1) ∧
    ∀ l, IsSuccLimit l → IsLUB ((fun b => a + b) '' Set.Iio l) (a + l)) ∧
    a * 0 = 0 ∧ (∀ b, a * (b + 1) = a * b + a) ∧ ∀ l, IsSuccLimit l → IsLUB ((fun b => a * b) '' Set.Iio l) (a * l) :=
  ⟨vsota_rekurzija a, mul_zero a, fun b => mul_add_one a b, produkt_limita a⟩
example := (aritmetika_rekurzija 2).2.2.2 ω isSuccLimit_omega0

/-- Pravila, uporabljena pri računanju.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer2-pravila
besedilo: »$\alpha \cdot (\beta + 1) = \alpha \cdot \beta + \alpha$; za limitni $\lambda$ je $\alpha + \lambda = \sup_{\beta < \lambda}(\alpha + \beta)$; asociativnost vsote« -/
theorem primer2_pravila (a b c : Ordinal.{u}) : a * (b + 1) = a * b + a ∧
    (∀ l, IsSuccLimit l → IsLUB ((fun b => a + b) '' Set.Iio l) (a + l)) ∧ a + b + c = a + (b + c) :=
  ⟨mul_add_one a b, (vsota_rekurzija a).2.2, add_assoc a b c⟩
example := (primer2_pravila 1 2 3).2.1 ω isSuccLimit_omega0

/-- 2·ω = ω.
pomozno -/
theorem dva_omega : (2 : Ordinal.{u}) * ω = ω := by exact_mod_cast natCast_mul_omega0 (n := 2) (by norm_num)
/-- ω·2 = ω + ω.
pomozno -/
theorem omega_dva : (ω : Ordinal.{u}) * 2 = ω + ω := by rw [← one_add_one_eq_two, mul_add_one, mul_one]
/-- ω < ω·2.
pomozno -/
theorem omega_lt : (ω : Ordinal.{u}) < ω * 2 := by rw [omega_dva]; simp

/-- Operaciji sta asociativni in nekomutativni; 1 + ω = ω, 2·ω = ω, ω + 1 in ω·2 = ω + ω sta večja od ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#nekomutativnost
besedilo: »Operaciji sta asociativni, nista pa komutativni. Ordinalni enačbi $1 + \omega = \omega$ in $2 \cdot \omega = \omega$ veljata, ordinala $\omega + 1$ in $\omega \cdot 2 = \omega + \omega$ pa sta večja od $\omega$.« -/
theorem nekomutativnost : (∀ a b c : Ordinal.{u}, a + b + c = a + (b + c) ∧ a * b * c = a * (b * c)) ∧
    (1 + ω : Ordinal.{u}) ≠ ω + 1 ∧ (2 * ω : Ordinal.{u}) ≠ ω * 2 ∧
    (1 + ω : Ordinal.{u}) = ω ∧ (2 * ω : Ordinal.{u}) = ω ∧ (ω : Ordinal.{u}) < ω + 1 ∧ (ω : Ordinal.{u}) < ω * 2 ∧
    (ω * 2 : Ordinal.{u}) = ω + ω := by
  refine ⟨fun a b c => ⟨add_assoc a b c, mul_assoc a b c⟩, ?_, ?_, one_add_omega0, dva_omega, lt_add_one ω, omega_lt, omega_dva⟩
  · rw [one_add_omega0]; exact (lt_add_one ω).ne
  · rw [dva_omega]; exact omega_lt.ne

/-- 1 + ω je vrsta brez največjega elementa, izomorfna ω; ω + 1 ima največji element, zato ni izomorfna ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#vrsta-spredaj
besedilo: »Pri $1 + \omega$ en element postavimo *pred* vrsto $0, 1, 2, \dots$; dobimo spet vrsto brez zadnjega elementa, izomorfno $\omega$ (zamik $n \mapsto n + 1$). Pri $\omega + 1$ ga postavimo *za* vse; ta urejenost ima največji element, $\omega$ pa ga nima, zato nista izomorfni.« -/
theorem vrsta_spredaj : Nonempty ((Unit ⊕ₗ ℕ) ≃o ℕ) ∧ (¬ ∃ m : ℕ, IsGreatest Set.univ m) ∧
    IsGreatest (Set.univ : Set (ℕ ⊕ₗ Unit)) (toLex (Sum.inr ())) ∧ IsEmpty (ℕ ≃o (ℕ ⊕ₗ Unit)) := by
  have h2 : ¬ ∃ m : ℕ, IsGreatest Set.univ m := fun ⟨m, _, hm⟩ => by have := hm (Set.mem_univ (m + 1)); omega
  have h3 : IsGreatest (Set.univ : Set (ℕ ⊕ₗ Unit)) (toLex (Sum.inr ())) := by
    refine ⟨trivial, fun x _ => ?_⟩
    induction x using Lex.rec with | _ x
    rcases x with x | x
    · exact Sum.Lex.toLex_le_toLex.2 (Sum.Lex.sep _ _)
    · exact le_rfl
  refine ⟨?_, h2, h3, ⟨fun e => h2 ⟨e.symm (toLex (Sum.inr ())), trivial, fun x _ => ?_⟩⟩⟩
  · refine (izomorfnost (Unit ⊕ₗ ℕ) ℕ).2.1 ?_
    change type (Sum.Lex ((· < ·) : Unit → Unit → Prop) ((· < ·) : ℕ → ℕ → Prop)) = _
    rw [type_sum_lex, type_nat_lt, type_eq_one_of_unique, one_add_omega0]
  · exact e.le_symm_apply.2 (h3.2 trivial)

/-- 1 + ω je supremum števil 1 + n in je enak ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer2-ena
besedilo: »$1 + \omega = \sup_{n < \omega} (1 + n) = \sup\{1, 2, 3, \dots\} = \omega$.« -/
theorem primer2_ena : IsLUB ((fun b => (1 : Ordinal.{u}) + b) '' Set.Iio ω) (1 + ω) ∧ (1 + ω : Ordinal.{u}) = ω :=
  ⟨(vsota_rekurzija 1).2.2 ω isSuccLimit_omega0, one_add_omega0⟩
/-- ω + 1 je naslednik ω, večji od ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer2-dva
besedilo: »$\omega + 1$ je naslednik $\omega$, večji od $\omega$.« -/
theorem primer2_dva : succ (ω : Ordinal.{u}) = ω + 1 ∧ (ω : Ordinal.{u}) < ω + 1 := ⟨succ_eq_add_one ω, lt_add_one ω⟩
/-- 2·ω je supremum števil 2·n in je enak ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer2-tri
besedilo: »$2 \cdot \omega = \sup_{n} (2 \cdot n) = \omega$: $\omega$ kopij para je spet ena sama vrsta brez konca.« -/
theorem primer2_tri : IsLUB ((fun b => (2 : Ordinal.{u}) * b) '' Set.Iio ω) (2 * ω) ∧ (2 * ω : Ordinal.{u}) = ω :=
  ⟨produkt_limita 2 ω isSuccLimit_omega0, dva_omega⟩
/-- ω·2 = ω·1 + ω = ω + ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer2-stiri
besedilo: »$\omega \cdot 2 = \omega \cdot 1 + \omega = \omega + \omega$: dve vrsti zapored.« -/
theorem primer2_stiri : (ω * 2 : Ordinal.{u}) = ω * 1 + ω ∧ (ω * 1 + ω : Ordinal.{u}) = ω + ω := by
  rw [mul_one]; exact ⟨omega_dva, rfl⟩
/-- (ω + 1)·2 = ω·2 + 1 po asociativnosti in 1 + ω = ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer2-pet
besedilo: »$(\omega + 1) \cdot 2 = (\omega + 1) + (\omega + 1) = \omega + (1 + \omega) + 1 = \omega + \omega + 1 = \omega \cdot 2 + 1$ (asociativnost in korak 1).« -/
theorem primer2_pet : ((ω + 1) * 2 : Ordinal.{u}) = (ω + 1) + (ω + 1) ∧ ((ω + 1) + (ω + 1) : Ordinal.{u}) = ω + (1 + ω) + 1 ∧
    (ω + (1 + ω) + 1 : Ordinal.{u}) = ω + ω + 1 ∧ (ω + ω + 1 : Ordinal.{u}) = ω * 2 + 1 := by
  refine ⟨by rw [← one_add_one_eq_two, mul_add_one, mul_one], by simp only [add_assoc], by rw [one_add_omega0], by rw [omega_dva]⟩
/-- Kardinalno so vsi ti ordinali števno neskončni.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer2-sest
besedilo: »Kardinalno imajo vsi ti ordinali moč $\aleph_0$: $1 + \aleph_0 = \aleph_0 + 1 = 2 \cdot \aleph_0 = \aleph_0 \cdot 2 = \aleph_0$.« -/
theorem primer2_sest : (1 + ω : Ordinal.{u}).card = ℵ₀ ∧ (ω + 1 : Ordinal.{u}).card = ℵ₀ ∧ (2 * ω : Ordinal.{u}).card = ℵ₀ ∧
    (ω * 2 : Ordinal.{u}).card = ℵ₀ ∧ ((ω + 1) * 2 : Ordinal.{u}).card = ℵ₀ ∧
    (1 + ℵ₀ : Cardinal.{u}) = ℵ₀ ∧ (ℵ₀ + 1 : Cardinal.{u}) = ℵ₀ ∧ (2 * ℵ₀ : Cardinal.{u}) = ℵ₀ ∧ (ℵ₀ * 2 : Cardinal.{u}) = ℵ₀ := by
  have h : (1 + ℵ₀ : Cardinal.{u}) = ℵ₀ := by rw [add_comm]; simp
  refine ⟨?_, ?_, ?_, ?_, ?_, h, ?_⟩ <;> simp [card_add, card_mul]
/-- Odgovor pri računanju z ordinali.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer2-odgovor
besedilo: »Odgovor: $1 + \omega = \omega$, $\omega + 1 > \omega$, $2 \cdot \omega = \omega$, $\omega \cdot 2 = \omega + \omega$, $(\omega + 1) \cdot 2 = \omega \cdot 2 + 1$; vsi so števni.« -/
theorem primer2_odgovor : (1 + ω : Ordinal.{u}) = ω ∧ (ω + 1 : Ordinal.{u}) > ω ∧ (2 * ω : Ordinal.{u}) = ω ∧
    (ω * 2 : Ordinal.{u}) = ω + ω ∧ ((ω + 1) * 2 : Ordinal.{u}) = ω * 2 + 1 ∧
    (ω + 1 : Ordinal.{u}).card ≤ ℵ₀ ∧ (ω * 2 : Ordinal.{u}).card ≤ ℵ₀ ∧ ((ω + 1) * 2 : Ordinal.{u}).card ≤ ℵ₀ :=
  ⟨one_add_omega0, lt_add_one ω, dva_omega, omega_dva, primer2_pet.1.trans (primer2_pet.2.1.trans
    (primer2_pet.2.2.1.trans primer2_pet.2.2.2)), primer2_sest.2.1.le, primer2_sest.2.2.2.1.le, primer2_sest.2.2.2.2.1.le⟩

/-- Napačna je enakost ω·2 = 2·ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#napaka-produkt
besedilo: »**»$\omega \cdot 2$ in $2 \cdot \omega$ sta enaka.«** $2 \cdot \omega = \omega$ (neskončno parov), $\omega \cdot 2 = \omega + \omega$ (dve vrsti). Produkt $\alpha \cdot \beta$ pomeni $\beta$ kopij $\alpha$.« -/
theorem napaka_produkt : (2 * ω : Ordinal.{u}) = ω ∧ (ω * 2 : Ordinal.{u}) = ω + ω ∧ (ω * 2 : Ordinal.{u}) ≠ 2 * ω :=
  ⟨dva_omega, omega_dva, nekomutativnost.2.2.1.symm⟩
/-- Povzetek ordinalne aritmetike.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#povzetek-aritmetika
besedilo: »Ordinalna vsota in produkt: asociativni, nekomutativni; $1 + \omega = \omega < \omega + 1$, $2 \cdot \omega = \omega < \omega \cdot 2$.« -/
theorem povzetek_aritmetika : (∀ a b c : Ordinal.{u}, a + b + c = a + (b + c) ∧ a * b * c = a * (b * c)) ∧
    (1 + ω : Ordinal.{u}) = ω ∧ (ω : Ordinal.{u}) < ω + 1 ∧ (2 * ω : Ordinal.{u}) = ω ∧ (ω : Ordinal.{u}) < ω * 2 :=
  ⟨nekomutativnost.1, one_add_omega0, lt_add_one ω, dva_omega, omega_lt⟩

/-- 0 + α = α: začetni korak.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer4-ena
besedilo: »Začetni korak: $0 + 0 = 0$ po prvem pravilu.« -/
theorem primer4_ena : (0 + 0 : Ordinal.{u}) = 0 := (vsota_rekurzija 0).1
/-- 0 + α = α: korak naslednika.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer4-dva
besedilo: »Naslednik: če je $0 + \alpha = \alpha$, je $0 + (\alpha + 1) = (0 + \alpha) + 1 = \alpha + 1$.« -/
theorem primer4_dva (a : Ordinal.{u}) (h : 0 + a = a) : 0 + (a + 1) = (0 + a) + 1 ∧ (0 + a) + 1 = a + 1 :=
  ⟨(vsota_rekurzija 0).2.1 a, by rw [h]⟩
example := primer4_dva 0 primer4_ena
/-- 0 + α = α: limitni korak in sklep po transfinitni indukciji.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer4-tri
besedilo: »Naj bo $\lambda$ limitni in $0 + \beta = \beta$ za vse $\beta < \lambda$. Tedaj je $0 + \lambda = \sup_{\beta < \lambda} (0 + \beta) = \sup_{\beta < \lambda} \beta = \lambda$, ker je limitni ordinal unija (supremum) vseh manjših. Po transfinitni indukciji trditev velja za vse $\alpha$. Opazi: pravilo $\alpha + 0 = \alpha$ je definicija, $0 + \alpha = \alpha$ pa izrek, ker vsota ni komutativna.« -/
theorem primer4_tri : (∀ l : Ordinal.{u}, IsSuccLimit l → (∀ b < l, 0 + b = b) →
      IsLUB ((fun b => 0 + b) '' Set.Iio l) (0 + l) ∧ (fun b => 0 + b) '' Set.Iio l = Set.Iio l ∧
      IsLUB (Set.Iio l) l ∧ 0 + l = l) ∧ (∀ a : Ordinal.{u}, 0 + a = a) ∧
    ∃ a b : Ordinal.{u}, a + b ≠ b + a := by
  have h : ∀ l : Ordinal.{u}, IsSuccLimit l → (∀ b < l, 0 + b = b) →
      IsLUB ((fun b => 0 + b) '' Set.Iio l) (0 + l) ∧ (fun b => 0 + b) '' Set.Iio l = Set.Iio l ∧
      IsLUB (Set.Iio l) l ∧ 0 + l = l := by
    intro l hl hb
    have h1 := (vsota_rekurzija 0).2.2 l hl
    have h2 : (fun b => 0 + b) '' Set.Iio l = Set.Iio l := by
      rw [Set.image_congr (g := id) (fun b hb' => hb b hb'), Set.image_id]
    exact ⟨h1, h2, hl.isLUB_Iio, (h2 ▸ h1).unique hl.isLUB_Iio⟩
  exact ⟨h, indukcija_trije _ primer4_ena (fun a ha => (primer4_dva a ha).1.trans (primer4_dva a ha).2)
    (fun l hl hb => (h l ((limitni l).2 hl) hb).2.2.2), 1, ω, nekomutativnost.2.1⟩
example := primer4_tri.1 ω isSuccLimit_omega0 (fun b _ => zero_add b)

/-- 2·(ω + 3) = 2·ω + 2·3 = ω + 6 po levi distributivnosti.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga1-a
besedilo: »(a) Ordinalni enačbi računamo po pravilih. Leva distributivnost $\alpha \cdot (\beta + \gamma) = \alpha \cdot \beta + \alpha \cdot \gamma$ velja: $2 \cdot (\omega + 3) = 2 \cdot \omega + 2 \cdot 3 = \omega + 6$.« -/
theorem naloga1_a : (∀ a b c : Ordinal.{u}, a * (b + c) = a * b + a * c) ∧ (2 * (ω + 3) : Ordinal.{u}) = 2 * ω + 2 * 3 ∧
    (2 * ω + 2 * 3 : Ordinal.{u}) = ω + 6 := by
  refine ⟨mul_add, mul_add _ _ _, ?_⟩
  have h : (2 * 3 : Ordinal.{u}) = 6 := by norm_num
  rw [dva_omega, h]
/-- 3 + ω = ω.
pomozno -/
theorem tri_omega : (3 + ω : Ordinal.{u}) = ω := by exact_mod_cast natCast_add_omega0 3
/-- (ω + 3)·2 = ω·2 + 3, kar ni ω·2 + 3·2 = ω·2 + 6.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga1-b
besedilo: »$(\omega + 3) \cdot 2 = (\omega + 3) + (\omega + 3) = \omega + (3 + \omega) + 3 = \omega + \omega + 3 = \omega \cdot 2 + 3$, ker je $3 + \omega = \omega$. Desna distributivnost ne velja: $\omega \cdot 2 + 3 \cdot 2 = \omega \cdot 2 + 6$ je drug ordinal.« -/
theorem naloga1_b : ((ω + 3) * 2 : Ordinal.{u}) = (ω + 3) + (ω + 3) ∧ ((ω + 3) + (ω + 3) : Ordinal.{u}) = ω + (3 + ω) + 3 ∧
    (ω + (3 + ω) + 3 : Ordinal.{u}) = ω + ω + 3 ∧ (ω + ω + 3 : Ordinal.{u}) = ω * 2 + 3 ∧ (3 + ω : Ordinal.{u}) = ω ∧
    (ω * 2 + 3 * 2 : Ordinal.{u}) = ω * 2 + 6 ∧ (ω * 2 + 6 : Ordinal.{u}) ≠ (ω + 3) * 2 := by
  have e1 : ((ω + 3) * 2 : Ordinal.{u}) = (ω + 3) + (ω + 3) := by
    have := mul_add_one (ω + 3 : Ordinal.{u}) 1
    rwa [mul_one, one_add_one_eq_two] at this
  have e2 : ((ω + 3) + (ω + 3) : Ordinal.{u}) = ω + (3 + ω) + 3 := by simp only [add_assoc]
  have e3 : (ω + (3 + ω) + 3 : Ordinal.{u}) = ω + ω + 3 := by rw [tri_omega]
  have h : (3 * 2 : Ordinal.{u}) = 6 := by norm_num
  refine ⟨e1, e2, e3, by rw [omega_dva], tri_omega, by rw [h], ?_⟩
  rw [e1, e2, e3, ← omega_dva]
  intro H
  have := add_left_cancel H
  have h6 : ((6 : ℕ) : Ordinal.{u}) = ((3 : ℕ) : Ordinal.{u}) := by exact_mod_cast this
  exact absurd (Nat.cast_injective h6) (by norm_num)

/-- 2 + ω = ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#kviz-dva
besedilo: »to je $2 + \omega = \omega$.« -/
theorem kviz_dva : (2 + ω : Ordinal.{u}) = ω := by exact_mod_cast natCast_add_omega0 2
/-- 3 + ω = ω, ω + 3 pa je večji.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#kviz-tri
besedilo: »$3 + \omega = \omega$: trije krogi na začetku se izgubijo v neskončni vrsti; tu pa so za njo.« -/
theorem kviz_tri : (3 + ω : Ordinal.{u}) = ω ∧ (ω : Ordinal.{u}) < ω + 3 := ⟨tri_omega, by simp⟩
/-- Ordinal ω + 3 ima moč ℵ₀ in je različen od 3 + ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#kviz-krogi
besedilo: »Najprej $\omega$ krogov, nato še $3$: ordinal $\omega + 3$; kardinalno je krogov $\aleph_0$.« -/
theorem kviz_krogi : (ω + 3 : Ordinal.{u}).card = ℵ₀ ∧ (ω + 3 : Ordinal.{u}) ≠ 3 + ω := by
  refine ⟨?_, by rw [tri_omega]; exact kviz_tri.2.ne'⟩
  simp [card_add]
/-- ω in ω·2 sta limitna in števna.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#kviz-limitna
besedilo: »$\omega$ in $\omega \cdot 2$ sta limitna in števna.« -/
theorem kviz_limitna : IsSuccLimit (ω : Ordinal.{u}) ∧ IsSuccLimit (ω * 2 : Ordinal.{u}) ∧ (ω : Ordinal.{u}).card = ℵ₀ ∧
    (ω * 2 : Ordinal.{u}).card = ℵ₀ :=
  ⟨isSuccLimit_omega0, by rw [omega_dva]; exact isSuccLimit_add _ isSuccLimit_omega0, card_omega0, primer2_sest.2.2.2.1⟩

/-! ## Kardinali -/

/-- Kardinal je začetni ordinal; za vsako množico A je natanko en tak ordinal ekvipotenten A.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#kardinal
besedilo: »**Definicija.** **Kardinalno število** (kardinal) je ordinal, ki ni ekvipotenten nobenemu manjšemu ordinalu (**začetni ordinal**). Za dobro uredljivo množico $A$ je $\lvert A \rvert$ edini kardinal, ekvipotenten $A$.« -/
theorem kardinal (A : Type u) :
    (∀ o : Ordinal.{u}, (∃ c : Cardinal.{u}, c.ord = o) ↔ ∀ b < o, b.card ≠ o.card) ∧
    ∃! o : Ordinal.{u}, (∀ b < o, b.card ≠ o.card) ∧ o.card = #A := by
  constructor
  · intro o
    constructor
    · rintro ⟨c, rfl⟩ b hb
      rw [card_ord]; exact (lt_ord.1 hb).ne
    · intro h
      exact ⟨o.card, (ord_card_le o).eq_of_not_lt fun hlt => h _ hlt (card_ord _)⟩
  · refine ⟨(#A).ord, ⟨fun b hb => ?_, card_ord _⟩, fun o ⟨h1, h2⟩ => ?_⟩
    · rw [card_ord]; exact (lt_ord.1 hb).ne
    · have h : (#A).ord ≤ o := ord_le.2 h2.ge
      exact (h.eq_of_not_lt fun hlt => h1 _ hlt (by rw [card_ord, h2])).symm
example := ((kardinal ℕ).1 ω).1 ⟨ℵ₀, ord_aleph0⟩ 3 (natCast_lt_omega0 3)

/-- Končni kardinali so naravna števila, prvi neskončni je ω = ℵ₀, ℵ₁ je najmanjši neštevni ordinal.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#alefi
besedilo: »Končni kardinali so $0, 1, 2, \dots$, prvi neskončni je $\aleph_0 = \omega$, naslednji $\aleph_1$ (najmanjši neštevni ordinal) in tako naprej.« -/
theorem alefi : (∀ n : ℕ, (n : Cardinal.{u}).ord = n) ∧ (ℵ₀ : Cardinal.{u}).ord = ω ∧
    (∀ c : Cardinal.{u}, c < ℵ₀ ↔ ∃ n : ℕ, c = n) ∧ IsLeast {o : Ordinal.{u} | ℵ₀ < o.card} (ℵ₁ : Cardinal.{u}).ord := by
  refine ⟨ord_natCast, ord_aleph0, fun c => lt_aleph0, ?_, fun o ho => ord_le.2 (aleph_one_le_iff.2 ho)⟩
  change ℵ₀ < (ℵ₁ : Cardinal.{u}).ord.card
  rw [card_ord]; exact aleph_one_le_iff.1 le_rfl

/-- Vsota, produkt in potenca kardinalov so moči disjunktne unije, produkta in množice funkcij.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#operacije
besedilo: »$\kappa + \lambda = \lvert A \sqcup B \rvert$ (disjunktna unija), $\kappa \cdot \lambda = \lvert A \times B \rvert$, $\kappa^\lambda = \lvert A^B \rvert$ (vse funkcije $B \to A$)« -/
theorem operacije (A B : Type u) : #A + #B = #(A ⊕ B) ∧ #A * #B = #(A × B) ∧ #A ^ #B = #(B → A) := by simp

/-- Neodvisnost od izbire množic, pravila aritmetike in Cantorjev izrek.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#pravila
besedilo: »Definicije niso odvisne od izbire $A$ in $B$. Veljajo pravila iz končne aritmetike: komutativnost, asociativnost, distributivnost in pravila za potence, npr. $\kappa^{\lambda + \mu} = \kappa^\lambda \cdot \kappa^\mu$ in $(\kappa^\lambda)^\mu = \kappa^{\lambda \cdot \mu}$. Cantorjev izrek da $2^\kappa > \kappa$.« -/
theorem pravila : (∀ A A' B B' : Type u, #A = #A' → #B = #B' →
      #(A ⊕ B) = #(A' ⊕ B') ∧ #(A × B) = #(A' × B') ∧ #(B → A) = #(B' → A')) ∧
    (∀ k l m : Cardinal.{u}, k + l = l + k ∧ k * l = l * k ∧ k + l + m = k + (l + m) ∧ k * l * m = k * (l * m) ∧
      k * (l + m) = k * l + k * m ∧ k ^ (l + m) = k ^ l * k ^ m ∧ (k ^ l) ^ m = k ^ (l * m)) ∧
    ∀ k : Cardinal.{u}, k < 2 ^ k := by
  refine ⟨fun A A' B B' h1 h2 => ?_, fun k l m => ⟨add_comm _ _, mul_comm _ _, add_assoc _ _ _, mul_assoc _ _ _, mul_add _ _ _,
    power_add _ _ _, power_mul.symm⟩, cantor⟩
  rw [← (operacije A B).1, ← (operacije A B).2.1, ← (operacije A B).2.2, h1, h2]
  exact operacije A' B'
example := pravila.1 ℕ ℤ ℕ ℚ (by simp) (by simp)

/-- Hessenbergov izrek (dokazan v knjižnici Mathlib).
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#hessenberg
besedilo: »**Izrek (Hessenberg).** Za vsak neskončen kardinal $\kappa$ je $\kappa \cdot \kappa = \kappa$.« -/
theorem hessenberg (k : Cardinal.{u}) (h : ℵ₀ ≤ k) : k * k = k := mul_eq_self h
example := hessenberg ℵ₀ le_rfl

/-- Cantorjeva preslikava parov, ki šteje po diagonalah. -/
@[expose] def par (p : ℕ × ℕ) : ℕ := ∑ i ∈ Finset.range (p.1 + p.2 + 1), i + p.2

/-- Cantorjeva preslikava je bijektivna, na diagonali se vrednost poveča za 1; zato je ℵ₀·ℵ₀ = ℵ₀.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#cantor-pari
besedilo: »Za $\kappa = \aleph_0$ to pokaže Cantorjeva preslikava parov $\mathbb N \times \mathbb N \to \mathbb N$, ki šteje po diagonalah.« -/
theorem cantor_pari : Function.Bijective par ∧ (∀ m n, par (m, n + 1) = par (m + 1, n) + 1) ∧
    (∀ n, par (n + 1, 0) = par (0, n) + 1) ∧ ℵ₀ * ℵ₀ = ℵ₀ := by
  have h1 : ∀ m n, par (m, n + 1) = par (m + 1, n) + 1 := fun m n => by
    simp only [par, show m + (n + 1) + 1 = m + 1 + n + 1 by ring]; ring
  have h2 : ∀ n, par (n + 1, 0) = par (0, n) + 1 := fun n => by
    simp only [par, Nat.add_zero, Nat.zero_add]
    rw [Finset.sum_range_succ]; ring
  refine ⟨⟨?_, ?_⟩, h1, h2, aleph0_mul_aleph0⟩
  · have key : ∀ a b c d : ℕ, a + b < c + d → par (a, b) < par (c, d) := by
      intro a b c d h
      have h3 : ∑ i ∈ Finset.range (a + b + 1 + 1), i ≤ ∑ i ∈ Finset.range (c + d + 1), i :=
        Finset.sum_le_sum_of_subset (Finset.range_subset_range.2 (by omega))
      rw [Finset.sum_range_succ] at h3
      simp only [par]; omega
    rintro ⟨a, b⟩ ⟨c, d⟩ h
    rcases lt_trichotomy (a + b) (c + d) with h3 | h3 | h3
    · exact absurd h (key _ _ _ _ h3).ne
    · simp only [par, h3] at h
      have : b = d := by omega
      exact Prod.ext (by simp; omega) this
    · exact absurd h (key _ _ _ _ h3).ne'
  · intro k
    induction k with
    | zero => exact ⟨(0, 0), by simp [par]⟩
    | succ k ih =>
      obtain ⟨⟨m, n⟩, rfl⟩ := ih
      cases m with
      | zero => exact ⟨(n + 1, 0), h2 n⟩
      | succ m => exact ⟨(m, n + 1), h1 m n⟩

/-- Vsota in produkt neničelnih kardinalov, od katerih je vsaj eden neskončen, sta enaka večjemu.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#posledica-max
besedilo: »**Posledica.** Če sta $\kappa, \lambda$ neničelna in vsaj eden neskončen, je $\kappa + \lambda = \kappa \cdot \lambda = \max(\kappa, \lambda)$.« -/
theorem posledica_max (k l : Cardinal.{u}) (hk : k ≠ 0) (hl : l ≠ 0) (h : ℵ₀ ≤ k ∨ ℵ₀ ≤ l) :
    k + l = k * l ∧ k * l = max k l := by
  rcases h with h | h
  · rw [add_eq_max h, mul_eq_max_of_aleph0_le_left h hl]; exact ⟨rfl, rfl⟩
  · rw [add_eq_max' h, mul_eq_max_of_aleph0_le_right hk h]; exact ⟨rfl, rfl⟩
example := posledica_max ℵ₀ 1 aleph0_ne_zero one_ne_zero (Or.inl le_rfl)

/-- Veriga neenakosti iz dokaza; prva ocena je κ ≤ κ + λ ≤ κ + κ = 2κ ≤ κκ = κ.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#posledica-dokaz
besedilo: »*Dokaz* (za $\kappa \ge \lambda$, $\kappa$ neskončen): $\kappa \le \kappa + \lambda \le \kappa + \kappa = 2 \cdot \kappa \le \kappa \cdot \kappa = \kappa$ in $\kappa \le \kappa \cdot \lambda \le \kappa \cdot \kappa = \kappa$. Cantor-Schröder-Bernstein da enakosti. $\square$« -/
theorem posledica_dokaz (k l : Cardinal.{u}) (h : ℵ₀ ≤ k) (hl : l ≠ 0) (hkl : l ≤ k) :
    (k ≤ k + l ∧ k + l ≤ k + k ∧ k + k = 2 * k ∧ 2 * k ≤ k * k ∧ k * k = k) ∧ (k ≤ k * l ∧ k * l ≤ k * k) ∧
    k + l = k ∧ k * l = k := by
  have e := hessenberg k h
  have h1 : k ≤ k + l := self_le_add_right k l
  have h2 : k + l ≤ k + k := by gcongr
  have h3 : k + k = 2 * k := (two_mul k).symm
  have h4 : 2 * k ≤ k * k := by
    gcongr
    exact (natCast_le_aleph0 (n := 2)).trans h
  have h5 : k ≤ k * l := by
    calc k = k * 1 := (mul_one k).symm
      _ ≤ k * l := by gcongr; exact Cardinal.one_le_iff_ne_zero.2 hl
  have h6 : k * l ≤ k * k := by gcongr
  exact ⟨⟨h1, h2, h3, h4, e⟩, ⟨h5, h6⟩, le_antisymm (h2.trans (h3.le.trans (h4.trans e.le))) h1, le_antisymm (h6.trans e.le) h5⟩
example := posledica_dokaz ℵ₀ 1 le_rfl one_ne_zero one_le_aleph0

/-- Kardinalno je ℵ₀ + 1 = ℵ₀, ordinalno pa ω + 1 ≠ ω.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#dve-vsoti
besedilo: »Pozor: kardinalno $\aleph_0 + 1 = \aleph_0$, ordinalno pa $\omega + 1 \ne \omega$. Ista oznaka $+$ pomeni dve različni operaciji.« -/
theorem dve_vsoti : (ℵ₀ + 1 : Cardinal.{u}) = ℵ₀ ∧ (ω + 1 : Ordinal.{u}) ≠ ω := ⟨by simp, (lt_add_one ω).ne'⟩
/-- Ordinalna in kardinalna vsota nista isto.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#napaka-vsoti
besedilo: »**»Ordinalna in kardinalna vsota sta isto.«** Kardinalno je $1 + \aleph_0 = \aleph_0 + 1 = \aleph_0$; ordinalno je $1 + \omega = \omega$, $\omega + 1$ pa je večji ordinal. Pri ordinalih je vrstni red pomemben.« -/
theorem napaka_vsoti : (1 + ℵ₀ : Cardinal.{u}) = ℵ₀ + 1 ∧ (ℵ₀ + 1 : Cardinal.{u}) = ℵ₀ ∧ (1 + ω : Ordinal.{u}) = ω ∧
    (ω : Ordinal.{u}) < ω + 1 := ⟨add_comm _ _, dve_vsoti.1, one_add_omega0, lt_add_one ω⟩
/-- Neskončno krat neskončno ni več, potenciranje pa da več.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#napaka-krat
besedilo: »**»Neskončno krat neskončno je več.«** Za neskončen kardinal je $\kappa \cdot \kappa = \kappa$; večjo moč da šele potenciranje, $2^\kappa > \kappa$.« -/
theorem napaka_krat (k : Cardinal.{u}) (h : ℵ₀ ≤ k) : k * k = k ∧ k < 2 ^ k := ⟨hessenberg k h, cantor k⟩
example := napaka_krat ℵ₀ le_rfl
/-- Povzetek o kardinalih.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#povzetek-kardinal
besedilo: »Kardinal: začetni ordinal; $\kappa + \lambda$, $\kappa \cdot \lambda$, $\kappa^\lambda$ prek disjunktne unije, produkta in funkcij; za neskončne $\kappa + \lambda = \kappa \cdot \lambda = \max(\kappa, \lambda)$, $2^\kappa > \kappa$.« -/
theorem povzetek_kardinal (A B : Type u) [Infinite A] [Nonempty B] :
    ((∀ b < (#A).ord, b.card ≠ #A) ∧ (#A).ord.card = #A) ∧
    (#A + #B = #(A ⊕ B) ∧ #A * #B = #(A × B) ∧ #A ^ #B = #(B → A)) ∧
    #A + #B = #A * #B ∧ #A * #B = max #A #B ∧ #A < 2 ^ #A :=
  ⟨⟨fun _ hb => (lt_ord.1 hb).ne, card_ord _⟩, operacije A B,
    (posledica_max _ _ (mk_ne_zero A) (mk_ne_zero B) (Or.inl (aleph0_le_mk A))).1,
    (posledica_max _ _ (mk_ne_zero A) (mk_ne_zero B) (Or.inl (aleph0_le_mk A))).2, cantor _⟩
example := (povzetek_kardinal ℕ ℕ).1.1 3 (by simp)

/-- Pravila, uporabljena pri štetju cenovnih poti.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer3-pravila
besedilo: »$(\kappa^\lambda)^\mu = \kappa^{\lambda \cdot \mu}$; za neskončen $\kappa$ je $\kappa \cdot \kappa = \kappa$; Cantor: $2^\kappa > \kappa$« -/
theorem primer3_pravila (k l m : Cardinal.{u}) : (k ^ l) ^ m = k ^ (l * m) ∧ (ℵ₀ ≤ k → k * k = k) ∧ k < 2 ^ k :=
  ⟨power_mul.symm, hessenberg k, cantor k⟩
example := (primer3_pravila ℵ₀ 1 1).2.1 le_rfl

/-- Moč ℝ je 2^ℵ₀.
pomozno -/
theorem moc_r : #ℝ = 2 ^ ℵ₀ := mk_real
/-- (2^ℵ₀)^ℵ₀ = 2^ℵ₀.
pomozno -/
theorem potenca_c : ((2 : Cardinal.{0}) ^ ℵ₀) ^ ℵ₀ = 2 ^ ℵ₀ := by rw [← power_mul, aleph0_mul_aleph0]

/-- Cenovnih poti (zaporedij realnih števil) je 2^ℵ₀.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer3-ena
besedilo: »(a) $\lvert \mathbb R^{\mathbb N} \rvert = (2^{\aleph_0})^{\aleph_0} = 2^{\aleph_0 \cdot \aleph_0} = 2^{\aleph_0}$, ker je $\aleph_0 \cdot \aleph_0 = \aleph_0$.« -/
theorem primer3_ena : #(ℕ → ℝ) = (2 ^ ℵ₀) ^ ℵ₀ ∧ ((2 : Cardinal.{0}) ^ ℵ₀) ^ ℵ₀ = 2 ^ (ℵ₀ * ℵ₀) ∧
    (2 : Cardinal.{0}) ^ (ℵ₀ * ℵ₀) = 2 ^ ℵ₀ ∧ ℵ₀ * ℵ₀ = ℵ₀ :=
  ⟨by rw [← moc_r, ← mk_nat, power_def], power_mul.symm, by rw [aleph0_mul_aleph0], aleph0_mul_aleph0⟩

/-- Spodnja meja: konstantnih funkcij je 2^ℵ₀ in vse so zvezne.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer3-dva
besedilo: »(b) Spodnja meja: konstantne funkcije so $2^{\aleph_0}$, torej $\lvert C(\mathbb R) \rvert \ge 2^{\aleph_0}$.« -/
theorem primer3_dva : #(Set.range (ContinuousMap.const ℝ : ℝ → C(ℝ, ℝ))) = 2 ^ ℵ₀ ∧ 2 ^ ℵ₀ ≤ #C(ℝ, ℝ) := by
  have h : Function.Injective (ContinuousMap.const ℝ : ℝ → C(ℝ, ℝ)) := fun a b h => by
    simpa using congrArg (fun f : C(ℝ, ℝ) => f 0) h
  exact ⟨by rw [mk_range_eq _ h, moc_r], by rw [← moc_r]; exact mk_le_of_injective h⟩

/-- Zgornja meja: zožitev na ℚ je injektivna, ker je ℚ gosta.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer3-tri
besedilo: »Zgornja meja: preslikava $D \mapsto D|_{\mathbb Q}$ je injektivna, ker se zvezni funkciji, ki se ujemata na gosti $\mathbb Q$, ujemata povsod (limita zaporedja racionalnih števil). Zato $\lvert C(\mathbb R) \rvert \le \lvert \mathbb R^{\mathbb Q} \rvert = (2^{\aleph_0})^{\aleph_0} = 2^{\aleph_0}$.« -/
theorem primer3_tri : Function.Injective (fun (D : C(ℝ, ℝ)) (q : ℚ) => D q) ∧ #C(ℝ, ℝ) ≤ #(ℚ → ℝ) ∧
    #(ℚ → ℝ) = (2 ^ ℵ₀) ^ ℵ₀ ∧ ((2 : Cardinal.{0}) ^ ℵ₀) ^ ℵ₀ = 2 ^ ℵ₀ := by
  have h : Function.Injective (fun (D : C(ℝ, ℝ)) (q : ℚ) => D q) := fun f g h =>
    DFunLike.coe_injective (Rat.denseRange_cast.equalizer f.continuous g.continuous h)
  refine ⟨h, mk_le_of_injective h, ?_, potenca_c⟩
  rw [← power_def, moc_r, mk_eq_aleph0 ℚ]

/-- Zveznih funkcij je 2^ℵ₀.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer3-stiri
besedilo: »Po Cantor-Schröder-Bernsteinu je $\lvert C(\mathbb R) \rvert = 2^{\aleph_0}$.« -/
theorem primer3_stiri : #C(ℝ, ℝ) = 2 ^ ℵ₀ :=
  le_antisymm (primer3_tri.2.1.trans (primer3_tri.2.2.1.trans primer3_tri.2.2.2).le) primer3_dva.2

/-- Vseh funkcij ℝ → ℝ je 2^(2^ℵ₀).
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer3-pet
besedilo: »(c) $\lvert \mathbb R^{\mathbb R} \rvert = (2^{\aleph_0})^{2^{\aleph_0}} = 2^{\aleph_0 \cdot 2^{\aleph_0}} = 2^{2^{\aleph_0}}$, ker je $\aleph_0 \cdot 2^{\aleph_0} = 2^{\aleph_0}$ (Posledica Hessenbergovega izreka).« -/
theorem primer3_pet : #(ℝ → ℝ) = (2 ^ ℵ₀) ^ ((2 : Cardinal.{0}) ^ ℵ₀) ∧
    ((2 : Cardinal.{0}) ^ ℵ₀) ^ ((2 : Cardinal.{0}) ^ ℵ₀) = 2 ^ (ℵ₀ * 2 ^ ℵ₀) ∧
    (2 : Cardinal.{0}) ^ (ℵ₀ * 2 ^ ℵ₀) = 2 ^ ((2 : Cardinal.{0}) ^ ℵ₀) ∧ ℵ₀ * 2 ^ ℵ₀ = (2 : Cardinal.{0}) ^ ℵ₀ := by
  have h : ℵ₀ * 2 ^ ℵ₀ = (2 : Cardinal.{0}) ^ ℵ₀ := aleph0_mul_continuum
  exact ⟨by rw [← power_def, moc_r], power_mul.symm, by rw [h], h⟩

/-- Po Cantorju je 2^(2^ℵ₀) > 2^ℵ₀.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer3-sest
besedilo: »Po Cantorju je $2^{2^{\aleph_0}} > 2^{\aleph_0}$.« -/
theorem primer3_sest : (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ ℵ₀) > 2 ^ ℵ₀ := cantor _

/-- Odgovor: poti in zveznih funkcij je toliko kot realnih števil, vseh funkcij je več.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#primer3-odgovor
besedilo: »Odgovor: cenovnih poti je toliko kot realnih števil, $2^{\aleph_0}$, prav toliko je zveznih funkcij povpraševanja; vseh funkcij $\mathbb R \to \mathbb R$ je več, $2^{2^{\aleph_0}}$.« -/
theorem primer3_odgovor : #(ℕ → ℝ) = #ℝ ∧ #ℝ = 2 ^ ℵ₀ ∧ #C(ℝ, ℝ) = #ℝ ∧ #(ℝ → ℝ) = 2 ^ ((2 : Cardinal.{0}) ^ ℵ₀) ∧
    #ℝ < #(ℝ → ℝ) := by
  have h5 : #(ℝ → ℝ) = 2 ^ ((2 : Cardinal.{0}) ^ ℵ₀) := primer3_pet.1.trans (primer3_pet.2.1.trans primer3_pet.2.2.1)
  exact ⟨by rw [primer3_ena.{0}.1, potenca_c, moc_r], moc_r, by rw [primer3_stiri, moc_r], h5, by rw [h5, moc_r]; exact primer3_sest⟩

/-- Zaporedij dolžine n je 2^ℵ₀ za n ≥ 1 in 1 za n = 0.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga1-dolzina
besedilo: »(b) Množica zaporedij dolžine $n$ je $\mathbb R^n$ z močjo $(2^{\aleph_0})^n = 2^{\aleph_0 \cdot n} = 2^{\aleph_0}$ za $n \ge 1$ (in $1$ za $n = 0$).« -/
theorem naloga1_dolzina (n : ℕ) : #(Fin n → ℝ) = (2 ^ ℵ₀) ^ (n : Cardinal.{0}) ∧
    ((2 : Cardinal.{0}) ^ ℵ₀) ^ (n : Cardinal.{0}) = 2 ^ (ℵ₀ * n) ∧
    (1 ≤ n → (2 : Cardinal.{0}) ^ (ℵ₀ * n) = 2 ^ ℵ₀) ∧ #(Fin 0 → ℝ) = 1 := by
  refine ⟨by rw [← power_def, moc_r, mk_fin], power_mul.symm, fun h => ?_, by simp⟩
  rw [aleph0_mul_nat (by omega)]
example := (naloga1_dolzina 2).2.2.1 (by norm_num)

/-- Končnih zaporedij realnih števil je 2^ℵ₀.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga1-unija
besedilo: »Unija po $n \in \mathbb N$: moč je največ $\aleph_0 \cdot 2^{\aleph_0} = 2^{\aleph_0}$ in vsaj $\lvert \mathbb R^1 \rvert = 2^{\aleph_0}$, torej $2^{\aleph_0}$.« -/
theorem naloga1_unija : #(Σ n : ℕ, (Fin n → ℝ)) ≤ ℵ₀ * 2 ^ ℵ₀ ∧ ℵ₀ * 2 ^ ℵ₀ = (2 : Cardinal.{0}) ^ ℵ₀ ∧ #(Fin 1 → ℝ) = 2 ^ ℵ₀ ∧
    #(Fin 1 → ℝ) ≤ #(Σ n : ℕ, (Fin n → ℝ)) ∧ #(Σ n : ℕ, (Fin n → ℝ)) = 2 ^ ℵ₀ ∧ #(List ℝ) = 2 ^ ℵ₀ := by
  have h1 : ℵ₀ * 2 ^ ℵ₀ = (2 : Cardinal.{0}) ^ ℵ₀ := aleph0_mul_continuum
  have h2 : #(Fin 1 → ℝ) = 2 ^ ℵ₀ := (naloga1_dolzina 1).1.trans ((naloga1_dolzina 1).2.1.trans ((naloga1_dolzina 1).2.2.1 le_rfl))
  have h3 : #(List ℝ) = 2 ^ ℵ₀ := (mk_list_eq_mk ℝ).trans moc_r
  have h4 : #(Σ n : ℕ, (Fin n → ℝ)) = 2 ^ ℵ₀ := (mk_congr List.equivSigmaTuple).symm.trans h3
  exact ⟨by rw [h1, h4], h1, h2, by rw [h2, h4], h4, h3⟩

/-- Množica dobrih urejenosti na ℕ kot podmnožic ℕ × ℕ. -/
@[expose] def DU : Set (Set (ℕ × ℕ)) := {s | IsWellOrder ℕ (fun x y => (x, y) ∈ s)}

/-- Zgornja meja: dobrih urejenosti na ℕ je največ toliko kot podmnožic ℕ × ℕ.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga1-zgornja
besedilo: »(c) Zgornja meja: vsaka urejenost je podmnožica $\mathbb N \times \mathbb N$, teh je $2^{\aleph_0 \cdot \aleph_0} = 2^{\aleph_0}$.« -/
theorem naloga1_zgornja : #DU ≤ #(Set (ℕ × ℕ)) ∧ #(Set (ℕ × ℕ)) = 2 ^ (ℵ₀ * ℵ₀) ∧ (2 : Cardinal.{0}) ^ (ℵ₀ * ℵ₀) = 2 ^ ℵ₀ :=
  ⟨mk_set_le DU, by rw [mk_set, ← mk_nat, (operacije ℕ ℕ).2.1], by rw [aleph0_mul_aleph0]⟩

/-- Zamenjava 2k in 2k + 1 natanko za k ∈ S. -/
@[expose] noncomputable def zam (S : Set ℕ) (n : ℕ) : ℕ :=
  open Classical in if n / 2 ∈ S then (if n % 2 = 0 then n + 1 else n - 1) else n

/-- Zamenjava je sama sebi inverzna.
pomozno -/
theorem zam_zam (S : Set ℕ) (n : ℕ) : zam S (zam S n) = n := by
  unfold zam
  by_cases h : n / 2 ∈ S
  · by_cases h2 : n % 2 = 0
    · have h3 : (n + 1) / 2 = n / 2 := by omega
      have h4 : (n + 1) % 2 ≠ 0 := by omega
      simp [h, h2, h3, h4]
    · have h3 : (n - 1) / 2 = n / 2 := by omega
      have h4 : (n - 1) % 2 = 0 := by omega
      simp [h, h2, h3, h4]; omega
  · simp [h]

/-- Permutacija, ki zamenja 2k in 2k + 1 natanko za k ∈ S. -/
@[expose] noncomputable def zamP (S : Set ℕ) : Equiv.Perm ℕ := ⟨zam S, zam S, zam_zam S, zam_zam S⟩

/-- Urejenost, ki jo da permutacija: x ≺ y, če je π(x) < π(y). -/
@[expose] def urej (p : Equiv.Perm ℕ) : Set (ℕ × ℕ) := {x | p x.1 < p x.2}

/-- Spodnja meja: permutacije dajo različne dobre urejenosti tipa ω, permutacij pa je 2^ℵ₀.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga1-spodnja
besedilo: »Spodnja meja: vsaki permutaciji $\pi$ množice $\mathbb N$ priredimo dobro urejenost »$x \prec y$, če je $\pi(x) < \pi(y)$« (tipa $\omega$); različne permutacije dajo različne urejenosti. Permutacij je $2^{\aleph_0}$: vsaki podmnožici $S \subseteq \mathbb N$ priredimo permutacijo, ki zamenja $2k$ in $2k + 1$ natanko za $k \in S$, in te so različne.« -/
theorem naloga1_spodnja : (∀ p : Equiv.Perm ℕ, ∃ _h : IsWellOrder ℕ (fun x y => (x, y) ∈ urej p),
      type (fun x y => (x, y) ∈ urej p) = ω) ∧ Function.Injective urej ∧
    (∀ S : Set ℕ, ∀ k, (k ∈ S → zamP S (2 * k) = 2 * k + 1 ∧ zamP S (2 * k + 1) = 2 * k) ∧
      (k ∉ S → zamP S (2 * k) = 2 * k ∧ zamP S (2 * k + 1) = 2 * k + 1)) ∧
    Function.Injective zamP ∧ #(Equiv.Perm ℕ) = 2 ^ ℵ₀ ∧ 2 ^ ℵ₀ ≤ #DU := by
  have h1 : ∀ p : Equiv.Perm ℕ, ∃ _h : IsWellOrder ℕ (fun x y => (x, y) ∈ urej p),
      type (fun x y => (x, y) ∈ urej p) = ω := by
    intro p
    let e : (fun x y => (x, y) ∈ urej p) ≃r ((· < ·) : ℕ → ℕ → Prop) := ⟨p, Iff.rfl⟩
    have h := e.toRelEmbedding.isWellOrder
    exact ⟨h, by rw [e.ordinalType_congr, type_nat_lt]⟩
  have h2 : Function.Injective urej := by
    intro p q h
    have h3 : ∀ x y, p x < p y ↔ q x < q y := fun x y => by
      have : (x, y) ∈ urej p ↔ (x, y) ∈ urej q := by rw [h]
      exact this
    have hm : StrictMono (p.symm.trans q) := fun a b hab => by
      have := (h3 (p.symm a) (p.symm b)).1 (by simpa using hab)
      simpa using this
    have h4 := (enolicnost ℕ ℕ (hm.orderIsoOfSurjective _ (p.symm.trans q).surjective) (OrderIso.refl ℕ)).2.2.2
    ext x
    have h5 := congrArg (fun e : ℕ ≃o ℕ => e (p x)) h4
    have h6 : q (p.symm (p x)) = p x := h5
    rw [p.symm_apply_apply] at h6
    exact h6.symm
  have h3 : ∀ S : Set ℕ, ∀ k, (k ∈ S → zamP S (2 * k) = 2 * k + 1 ∧ zamP S (2 * k + 1) = 2 * k) ∧
      (k ∉ S → zamP S (2 * k) = 2 * k ∧ zamP S (2 * k + 1) = 2 * k + 1) := by
    intro S k
    have e1 : 2 * k / 2 = k := by omega
    have e2 : (2 * k + 1) / 2 = k := by omega
    have e3 : (2 * k + 1) % 2 ≠ 0 := by omega
    refine ⟨fun h => ⟨?_, ?_⟩, fun h => ⟨?_, ?_⟩⟩ <;> change zam S _ = _
    · simp [zam, e1, h]
    · simp [zam, e2, h]
    · simp [zam, e1, h]
    · simp [zam, e2, h]
  have h4 : Function.Injective zamP := by
    intro S T h
    ext k
    have key : ∀ S : Set ℕ, k ∈ S ↔ zamP S (2 * k) = 2 * k + 1 := fun S => by
      constructor
      · exact fun hk => ((h3 S k).1 hk).1
      · intro hk
        by_contra hn
        have := ((h3 S k).2 hn).1
        omega
    rw [key S, key T, h]
  have h5 : #(Equiv.Perm ℕ) = 2 ^ ℵ₀ := by rw [mk_perm_eq_two_power, mk_nat]
  refine ⟨h1, h2, h3, h4, h5, ?_⟩
  rw [← h5]
  exact mk_le_of_injective (f := fun p => (⟨urej p, (h1 p).1⟩ : DU)) fun p q h => h2 (congrArg Subtype.val h)
example := (naloga1_spodnja.2.2.1 {3} 3).1 rfl

/-- Odgovor naloge: ordinala, končna zaporedja in dobre urejenosti na ℕ.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#naloga1-odgovor
besedilo: »Odgovor (ordinalni enačbi): (a) $2 \cdot (\omega + 3) = \omega + 6$, $(\omega + 3) \cdot 2 = \omega \cdot 2 + 3$; (b) $2^{\aleph_0}$; (c) $2^{\aleph_0}$.« -/
theorem naloga1_odgovor : (2 * (ω + 3) : Ordinal.{u}) = ω + 6 ∧ ((ω + 3) * 2 : Ordinal.{u}) = ω * 2 + 3 ∧
    #(List ℝ) = 2 ^ ℵ₀ ∧ #DU = 2 ^ ℵ₀ :=
  ⟨naloga1_a.2.1.trans naloga1_a.2.2, naloga1_b.1.trans (naloga1_b.2.1.trans (naloga1_b.2.2.1.trans naloga1_b.2.2.2.1)),
    naloga1_unija.2.2.2.2.2, le_antisymm (naloga1_zgornja.1.trans (naloga1_zgornja.2.1.trans naloga1_zgornja.2.2).le)
      naloga1_spodnja.2.2.2.2.2⟩

/-- Produkt z 0 je 0, vsota z 0 pa ostane 2^ℵ₀.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#kviz-nic
besedilo: »Produkt z $0$ je $0$, vsota pa res $2^{\aleph_0}$.« -/
theorem kviz_nic : (2 ^ ℵ₀ * 0 : Cardinal.{u}) = 0 ∧ (2 ^ ℵ₀ + 0 : Cardinal.{u}) = 2 ^ ℵ₀ := ⟨mul_zero _, add_zero _⟩
/-- 2 + ℵ₀ = 2·ℵ₀ = ℵ₀, kar je manj od 2^ℵ₀.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#kviz-dva-alef
besedilo: »$2 + \aleph_0 = 2 \cdot \aleph_0 = \aleph_0$; potenca $2^{\aleph_0}$ ni produkt.« -/
theorem kviz_dva_alef : (2 + ℵ₀ : Cardinal.{u}) = 2 * ℵ₀ ∧ (2 * ℵ₀ : Cardinal.{u}) = ℵ₀ ∧ (2 * ℵ₀ : Cardinal.{u}) ≠ 2 ^ ℵ₀ := by
  have h : (2 * ℵ₀ : Cardinal.{u}) = ℵ₀ := by simp
  exact ⟨by rw [h, add_comm]; simp, h, by rw [h]; exact (cantor ℵ₀).ne⟩
/-- Vsota in produkt sta maksimum; max(2^ℵ₀, ℵ₀) = 2^ℵ₀.
trditev: UNI-UPFAMNIT-DM1/kardinalna-in-ordinalna-stevila#kviz-max
besedilo: »Za neničelna kardinala, od katerih je vsaj eden neskončen, sta vsota in produkt enaka večjemu: $\max(2^{\aleph_0}, \aleph_0) = 2^{\aleph_0}$.« -/
theorem kviz_max : (∀ k l : Cardinal.{u}, k ≠ 0 → l ≠ 0 → (ℵ₀ ≤ k ∨ ℵ₀ ≤ l) → k + l = max k l ∧ k * l = max k l) ∧
    max (2 ^ ℵ₀ : Cardinal.{u}) ℵ₀ = 2 ^ ℵ₀ :=
  ⟨fun k l hk hl h => ⟨(posledica_max k l hk hl h).1.trans (posledica_max k l hk hl h).2, (posledica_max k l hk hl h).2⟩,
    max_eq_left (cantor ℵ₀).le⟩
example := kviz_max.1 ℵ₀ 1 aleph0_ne_zero one_ne_zero (Or.inl le_rfl)

end Evklid.Lekcije.UNI_UPFAMNIT_DM1.KardinalnaInOrdinalnaStevila
