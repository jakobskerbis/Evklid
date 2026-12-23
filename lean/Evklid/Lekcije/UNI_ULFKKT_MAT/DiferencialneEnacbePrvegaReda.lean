/-
vir: content/lessons/UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda.md
sha256: 7213c13a25a92f7ffa45f166428bb65b1da661cb0be90e1fc11ab679c9e07e6e
Model: rešitev enačbe y' = f(x, y) na I je `JeResitev f I y`: za vsak x ∈ I ima y v x odvod f x (y x). Odprt interval I je
odprta povezana množica realnih števil (`IsOpen I`, `IsPreconnected I`), »na vsej osi« je I = univ. Nedoločeni integral
∫ f dx = F + C je zapisan kot odvod F' = f, množica rešitev z enakovrednostjo ↔ ∃ C. Diferenciali (dy/g(y) = f(x) dx) so
okrajšava za račun z verižnim pravilom, kot pove lekcija. Kubični koren je realen: ∛y = sign y · |y|^(1/3), y^(2/3) = ∛(y²).
Pri Picardovem izreku je M > 0 poljubna meja za |f| na R (max |f| je najmanjša taka); rešitev ima vrednosti v pravokotniku R, na krajiščih
zaprtega intervala je odvod enostranski. Enote (min, mol/L, L, kg, °C, g/L) so izpuščene. Zaokrožena števila so dokazana kot meje.
Ni v Leanu: zgodbe (radiokarbonsko datiranje, posoda, avto, bioreaktor), smerno polje in simulacija, navodila za postopek,
seznami »Naučili se bomo« in »Znati moraš«, ideja dokaza Picardovega izreka z oceno M Lⁿ|x − x₀|ⁿ⁺¹/(n+1)!, globalni obstoj pri največ linearni
rasti (izreka v tej obliki ni v Mathlibu), določanje reda reakcije z regresijo kot postopek, enota konstante hitrosti, opis »začetek raste skoraj eksponentno«; splošna trditev, da se rešitvi, kjer velja Picardov izrek, ne sekata (dokazani sta lokalna enoličnost in
razpored logističnih krivulj).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_MAT.DiferencialneEnacbePrvegaReda

open Real Set Filter Topology

/-- y je rešitev enačbe y' = f(x, y) na množici (odprtem intervalu) I. -/
def JeResitev (f : ℝ → ℝ → ℝ) (I : Set ℝ) (y : ℝ → ℝ) : Prop := ∀ x ∈ I, HasDerivAt y (f x (y x)) x

/-- Realni kubični koren. -/
noncomputable def kub (y : ℝ) : ℝ := SignType.sign y * |y| ^ (1 / 3 : ℝ)

/-! ## Orodja -/

/-- Odvod e^(kx).
pomozno -/
theorem hexp (k x : ℝ) : HasDerivAt (fun x => exp (k * x)) (k * exp (k * x)) x :=
  (((hasDerivAt_id' x).const_mul k).exp).congr_deriv (by ring)

/-- Funkcija z ničelnim odvodom na intervalu je konstantna.
pomozno -/
theorem konst_na {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {u : ℝ → ℝ}
    (hu : ∀ x ∈ I, HasDerivAt u 0 x) {a b : ℝ} (ha : a ∈ I) (hb : b ∈ I) : u a = u b :=
  hI.is_const_of_deriv_eq_zero hc (fun x hx => (hu x hx).differentiableAt.differentiableWithinAt)
    (fun x hx => (hu x hx).deriv) ha hb

/-- Splošna rešitev linearne enačbe s primitivnima funkcijama P in Q (Q' = q e^P) na I.
pomozno -/
theorem lin_I {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q P Q y : ℝ → ℝ}
    (hP : ∀ x ∈ I, HasDerivAt P (p x) x) (hQ : ∀ x ∈ I, HasDerivAt Q (q x * exp (P x)) x) :
    JeResitev (fun x v => q x - p x * v) I y ↔ ∃ C, ∀ x ∈ I, y x = exp (-P x) * (Q x + C) := by
  constructor
  · intro h
    rcases I.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · exact ⟨0, by simp⟩
    refine ⟨y a * exp (P a) - Q a, fun x hx => ?_⟩
    have hu : ∀ x ∈ I, HasDerivAt (fun x => y x * exp (P x) - Q x) 0 x := fun x hx =>
      (((h x hx).mul (hP x hx).exp).sub (hQ x hx)).congr_deriv (by ring)
    have e := konst_na hI hc hu ha hx
    rw [e, exp_neg]
    have := exp_pos (P x)
    field_simp
    ring
  · rintro ⟨C, h⟩ x hx
    have e : y =ᶠ[𝓝 x] fun x => exp (-P x) * (Q x + C) := by
      filter_upwards [hI.mem_nhds hx] with t ht using h t ht
    refine HasDerivAt.congr_of_eventuallyEq ?_ e
    refine (((hP x hx).neg.exp).mul ((hQ x hx).add_const C)).congr_deriv ?_
    have h1 : exp (-P x) * exp (P x) = 1 := by rw [← exp_add]; simp
    rw [h x hx]
    linear_combination (q x) * h1

/-- Enako na vsej osi.
pomozno -/
theorem lin_R {p q P Q y : ℝ → ℝ} (hP : ∀ x, HasDerivAt P (p x) x)
    (hQ : ∀ x, HasDerivAt Q (q x * exp (P x)) x) :
    JeResitev (fun x v => q x - p x * v) univ y ↔ ∃ C, ∀ x, y x = exp (-P x) * (Q x + C) := by
  rw [lin_I isOpen_univ isPreconnected_univ (fun x _ => hP x) (fun x _ => hQ x)]
  exact ⟨fun ⟨C, h⟩ => ⟨C, fun x => h x (mem_univ x)⟩, fun ⟨C, h⟩ => ⟨C, fun x _ => h x⟩⟩

/-- Zvezna funkcija na odprtem intervalu ima primitivno funkcijo.
pomozno -/
theorem primitivna {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p : ℝ → ℝ} (hp : ContinuousOn p I) :
    ∃ P : ℝ → ℝ, ∀ x ∈ I, HasDerivAt P (p x) x := by
  rcases I.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨0, by simp⟩
  refine ⟨fun x => ∫ t in a..x, p t, fun x hx => ?_⟩
  have hs : uIcc a x ⊆ I := hc.ordConnected.uIcc_subset ha hx
  exact intervalIntegral.integral_hasDerivAt_right (hp.mono hs).intervalIntegrable
    (hp.stronglyMeasurableAtFilter hI x hx) (hp.continuousAt (hI.mem_nhds hx))

/-- Newtonov tip: y' = −k(y − T) z začetnim pogojem.
pomozno -/
theorem newton_z (k T y₀ : ℝ) (y : ℝ → ℝ) :
    (JeResitev (fun _ v => -k * (v - T)) univ y ∧ y 0 = y₀) ↔ y = fun t => T + (y₀ - T) * exp (-k * t) := by
  have e : (fun (_ : ℝ) v => -k * (v - T)) = fun x v => (fun _ => k * T) x - (fun _ => k) x * v := by
    ext x v; ring
  have hl := lin_R (y := y) (p := fun _ => k) (q := fun _ => k * T) (P := fun x => k * x)
    (Q := fun x => T * exp (k * x)) (fun x => ((hasDerivAt_id' x).const_mul k).congr_deriv (by ring))
    (fun x => ((hexp k x).const_mul T).congr_deriv (by ring))
  rw [e, hl]
  have h1 : ∀ x, exp (-(k * x)) * exp (k * x) = 1 := fun x => by rw [← exp_add]; simp
  constructor
  · rintro ⟨⟨C, h⟩, h0⟩
    have hC : y₀ = T + C := by rw [← h0, h 0]; simp
    ext t
    rw [h t, hC, neg_mul]
    linear_combination T * h1 t
  · rintro rfl
    refine ⟨⟨y₀ - T, fun x => ?_⟩, by simp⟩
    simp only
    rw [neg_mul]
    linear_combination (-T) * h1 x

/-- Enačba y' = ky z začetnim pogojem.
pomozno -/
theorem rast_z (k y₀ : ℝ) (y : ℝ → ℝ) :
    (JeResitev (fun _ v => k * v) univ y ∧ y 0 = y₀) ↔ y = fun t => y₀ * exp (k * t) := by
  simpa using newton_z (-k) 0 y₀ y

/-- Splošna rešitev y' = ky.
pomozno -/
theorem rast_s (k : ℝ) (y : ℝ → ℝ) :
    JeResitev (fun _ v => k * v) univ y ↔ ∃ C, ∀ x, y x = C * exp (k * x) := by
  constructor
  · intro h
    exact ⟨y 0, fun x => congrFun ((rast_z k (y 0) y).1 ⟨h, rfl⟩) x⟩
  · rintro ⟨C, h⟩
    exact ((rast_z k C y).2 (funext h)).1

/-- Primerjava logaritmov z naravnimi potencami.
pomozno -/
theorem log_pot {a b : ℝ} (ha : 0 < a) {m n : ℕ} (h : a ^ m < b ^ n) : m * log a < n * log b := by
  rw [← log_pow, ← log_pow]
  exact log_lt_log (by positivity) h

/-- ln x = y ⇔ x = e^y za x > 0.
pomozno -/
theorem log_ie {x y : ℝ} (hx : 0 < x) : log x = y ↔ x = exp y :=
  ⟨fun h => by rw [← h, exp_log hx], fun h => by rw [h, log_exp]⟩

/-- |a − b| < c iz mej.
pomozno -/
theorem meja {a b c : ℝ} (h₁ : b - c < a) (h₂ : a < b + c) : |a - b| < c := abs_lt.2 ⟨by linarith, by linarith⟩

/-! ## Razlaga -/

/-- Zemljevid smerokazov: skozi (0, 1) gre natanko pot y = e^(2x), skozi (0, 0) natanko konstantna rešitev y = 0.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#smerokazi
besedilo: »(eksponentna rast, pot je $y = e^{2x}$). Iz $(0, 0)$ ostaneš na osi $x$, ker je tam naklon povsod $0$: to je konstantna rešitev $y = 0$.« -/
theorem smerokazi (y : ℝ → ℝ) :
    ((JeResitev (fun _ v => 2 * v) univ y ∧ y 0 = 1) ↔ y = fun x => exp (2 * x)) ∧
      ((JeResitev (fun _ v => 2 * v) univ y ∧ y 0 = 0) ↔ y = fun _ => 0) ∧ (2 : ℝ) * 0 = 0 := by
  refine ⟨?_, ?_, by norm_num⟩
  · rw [rast_z 2 1 y]; simp only [one_mul]
  · rw [rast_z 2 0 y]; simp only [zero_mul]

/-- y = Ce^(2x) je rešitev enačbe y' = 2y za vsak C.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#primer-resitve
besedilo: »$y = Ce^{2x}$ je rešitev enačbe $y' = 2y$« -/
theorem primer_resitve (C : ℝ) : JeResitev (fun _ v => 2 * v) univ (fun x => C * exp (2 * x)) ∧
    ∀ x, HasDerivAt (fun x => C * exp (2 * x)) (2 * C * exp (2 * x)) x :=
  ⟨(rast_s 2 _).2 ⟨C, fun _ => rfl⟩, fun x => ((hexp 2 x).const_mul C).congr_deriv (by ring)⟩

/-- Začetni problem y' = 2y, y(0) = 3.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#zacetni-problem
besedilo: »Za $y' = 2y$, $y(0) = 3$ dobimo $3 = Ce^0$, torej $C = 3$ in $y = 3e^{2x}$« -/
theorem zacetni_problem (y : ℝ → ℝ) : (∀ C : ℝ, 3 = C * exp 0 ↔ C = 3) ∧
    ((JeResitev (fun _ v => 2 * v) univ y ∧ y 0 = 3) ↔ y = fun x => 3 * exp (2 * x)) :=
  ⟨fun C => by rw [exp_zero, mul_one, eq_comm], rast_z 2 3 y⟩

/-- Konstantna rešitev ločljive enačbe.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#konstantna-resitev
besedilo: »če je $g(y_0) = 0$, je $y \equiv y_0$ rešitev (odvod konstante je $0$).« -/
theorem konstantna_resitev (f g : ℝ → ℝ) (I : Set ℝ) {y₀ : ℝ} (h : g y₀ = 0) :
    JeResitev (fun x v => f x * g v) I (fun _ => y₀) := fun x _ => by
  exact (hasDerivAt_const x y₀).congr_deriv (by simp [h])

example := konstantna_resitev (fun x => x) (fun v => v) univ (y₀ := 0) rfl

/-- Izrek o ločitvi spremenljivk.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#locitev
besedilo: »Naj bo $f$ zvezna na intervalu $I$, $g$ zvezna na intervalu $J$ in $g(y) \neq 0$ za vse $y \in J$; $F$ naj bo primitivna funkcija $f$, $G$ pa primitivna funkcija $\frac{1}{g}$. Potem je odvedljiva funkcija $y\colon I \to J$ rešitev enačbe $y' = f(x)g(y)$ natanko tedaj, ko je $G(y(x)) = F(x) + C$ za neko konstanto $C$.« -/
theorem locitev {f g F G y : ℝ → ℝ} {I J : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I)
    (hg : ∀ v ∈ J, g v ≠ 0) (hF : ∀ x ∈ I, HasDerivAt F (f x) x)
    (hG : ∀ v ∈ J, HasDerivWithinAt G (1 / g v) J v) (hy : ∀ x ∈ I, DifferentiableAt ℝ y x)
    (hJ : ∀ x ∈ I, y x ∈ J) :
    JeResitev (fun x v => f x * g v) I y ↔ ∃ C, ∀ x ∈ I, G (y x) = F x + C := by
  have hd : ∀ x ∈ I, HasDerivAt (fun x => G (y x)) (1 / g (y x) * deriv y x) x := fun x hx =>
    ((hG _ (hJ x hx)).comp x (hy x hx).hasDerivAt.hasDerivWithinAt hJ).hasDerivAt (hI.mem_nhds hx)
  constructor
  · intro h
    rcases I.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · exact ⟨0, by simp⟩
    refine ⟨G (y a) - F a, fun x hx => ?_⟩
    have hu : ∀ x ∈ I, HasDerivAt (fun x => G (y x) - F x) 0 x := fun x hx =>
      ((hd x hx).sub (hF x hx)).congr_deriv (by
        have := hg _ (hJ x hx)
        rw [(h x hx).deriv]; field_simp; ring)
    have e := konst_na hI hc hu ha hx
    linarith
  · rintro ⟨C, h⟩ x hx
    have e : (fun x => G (y x)) =ᶠ[𝓝 x] fun x => F x + C := by
      filter_upwards [hI.mem_nhds hx] with t ht using h t ht
    have e2 := (hd x hx).unique (((hF x hx).add_const C).congr_of_eventuallyEq e)
    have := hg _ (hJ x hx)
    refine (hy x hx).hasDerivAt.congr_deriv ?_
    field_simp at e2
    linarith

example := locitev (f := fun _ => 1) (g := fun _ => 1) (F := fun x => x) (G := fun x => x) (y := fun x => x)
  (I := univ) (J := univ) isOpen_univ isPreconnected_univ (fun _ _ => one_ne_zero) (fun x _ => hasDerivAt_id' x)
  (fun x _ => ((hasDerivAt_id' x).congr_deriv (by norm_num)).hasDerivWithinAt) (fun _ _ => differentiableAt_id)
  (fun _ _ => mem_univ _)

/-- Dokaz izreka o ločitvi: verižno pravilo, enakovrednost pogojev, konstanta na intervalu.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#locitev-dokaz
besedilo: »Po verižnem pravilu je $\frac{d}{dx}G(y(x)) = \frac{y'(x)}{g(y(x))}$. To je enako $f(x)$ natanko tedaj, ko je $y' = f(x)g(y)$, funkciji z enakim odvodom na intervalu pa se razlikujeta za konstanto« -/
theorem locitev_dokaz {f g G y : ℝ → ℝ} {x y' : ℝ} (hg : g (y x) ≠ 0) (hG : HasDerivAt G (1 / g (y x)) (y x))
    (hy : HasDerivAt y y' x) :
    HasDerivAt (fun x => G (y x)) (y' / g (y x)) x ∧ (y' / g (y x) = f x ↔ y' = f x * g (y x)) ∧
      ∀ (I : Set ℝ) (u v w : ℝ → ℝ), IsOpen I → IsPreconnected I → (∀ x ∈ I, HasDerivAt u (w x) x) →
        (∀ x ∈ I, HasDerivAt v (w x) x) → ∃ C, ∀ x ∈ I, u x = v x + C := by
  refine ⟨(hG.comp x hy).congr_deriv (by ring), div_eq_iff hg, fun I u v w hI hc hu hv => ?_⟩
  rcases I.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · exact ⟨0, by simp⟩
  refine ⟨u a - v a, fun x hx => ?_⟩
  have e := konst_na hI hc (u := fun x => u x - v x) (fun x hx => ((hu x hx).sub (hv x hx)).congr_deriv (sub_self _)) ha hx
  linarith

example := (locitev_dokaz (f := fun _ => 1) (g := fun _ => 1) (G := fun x => x) (y := fun x => x) (x := 0) (y' := 1)
  one_ne_zero ((hasDerivAt_id' _).congr_deriv (by norm_num)) (hasDerivAt_id' _)).2.2 univ (fun x => x) (fun x => x)
  (fun _ => 1) isOpen_univ isPreconnected_univ (fun x _ => hasDerivAt_id' x) (fun x _ => hasDerivAt_id' x)

/-- y' = xy: vse rešitve so Ke^(x²/2); K = 0 je konstantna rešitev, neničelna rešitev zadošča ln|y| = x²/2 + C.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#primer-xy
besedilo: »Primer: $y' = xy$. Konstantna rešitev je $y = 0$. Za $y \neq 0$: $\int \frac{dy}{y} = \int x\, dx$, torej $\ln|y| = \frac{x^2}{2} + C$ in $|y| = e^C e^{x^2/2}$. Ker je $\pm e^C$ poljubno neničelno število, pišemo $y = Ke^{x^2/2}$; vrednost $K = 0$ zajame še konstantno rešitev.« -/
theorem primer_xy (y : ℝ → ℝ) : (JeResitev (fun x v => x * v) univ y ↔ ∃ K, ∀ x, y x = K * exp (x ^ 2 / 2)) ∧
    JeResitev (fun x v => x * v) univ (fun _ => 0) ∧
    (∀ x C : ℝ, y x ≠ 0 → (log |y x| = x ^ 2 / 2 + C ↔ |y x| = exp C * exp (x ^ 2 / 2))) ∧
    (∀ K : ℝ, K ≠ 0 ↔ ∃ C, K = exp C ∨ K = -exp C) ∧ ∀ x : ℝ, 0 * exp (x ^ 2 / 2) = 0 := by
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => -(x ^ 2 / 2)) (-x) x := fun x =>
    (((hasDerivAt_pow 2 x).div_const 2).neg).congr_deriv (by ring)
  have hl := lin_R (y := y) (p := fun x => -x) (q := fun _ => 0) (P := fun x => -(x ^ 2 / 2)) (Q := fun _ => 0) h2
    (fun x => (hasDerivAt_const x (0 : ℝ)).congr_deriv (by ring))
  refine ⟨?_, fun x _ => by simpa using hasDerivAt_const x (0 : ℝ), ?_, ?_, fun x => by ring⟩
  · have e : (fun x v : ℝ => x * v) = fun x v => (fun _ => 0) x - (fun x => -x) x * v := by ext x v; ring
    rw [e, hl]
    simp only [neg_neg, zero_add, mul_comm]
  · intro x C h
    rw [← exp_add, add_comm C, log_ie (abs_pos.2 h)]
  · intro K
    constructor
    · intro h
      refine ⟨log |K|, ?_⟩
      rw [exp_log (abs_pos.2 h)]
      rcases abs_choice K with h1 | h1 <;> rw [h1] <;> simp
    · rintro ⟨C, rfl | rfl⟩
      · exact (exp_pos C).ne'
      · exact neg_ne_zero.2 (exp_pos C).ne'

example := (primer_xy (fun _ => 1)).2.2.1 0 0 one_ne_zero

/-- Homogena enačba y' + py = 0: rešitve so natanko Ce^(−P); integrirajoči množitelj μ = e^P ima odvod pμ.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#homogena
besedilo: »Če je $q \equiv 0$, je enačba **homogena** in ločljiva: $y_h = Ce^{-P(x)}$, kjer je $P$ primitivna funkcija $p$. Za nehomogeno enačbo uporabimo **integrirajoči množitelj** $\mu(x) = e^{P(x)}$. Ker je $\mu' = p\mu$, je po pravilu za odvod produkta« -/
theorem homogena {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p P : ℝ → ℝ} (hP : ∀ x ∈ I, HasDerivAt P (p x) x)
    (y : ℝ → ℝ) :
    ((∀ x ∈ I, HasDerivAt y (deriv y x) x ∧ deriv y x + p x * y x = 0) ↔ ∃ C, ∀ x ∈ I, y x = C * exp (-P x)) ∧
      ∀ x ∈ I, HasDerivAt (fun x => exp (P x)) (p x * exp (P x)) x := by
  refine ⟨?_, fun x hx => (hP x hx).exp.congr_deriv (by ring)⟩
  have hl := lin_I hI hc (y := y) (q := fun _ => 0) (Q := fun _ => 0) hP
    (fun x _ => (hasDerivAt_const x (0 : ℝ)).congr_deriv (by ring))
  have e : (∀ x ∈ I, HasDerivAt y (deriv y x) x ∧ deriv y x + p x * y x = 0) ↔
      JeResitev (fun x v => (fun _ => 0) x - p x * v) I y := by
    refine forall₂_congr fun x _ => ⟨fun h => h.1.congr_deriv (by linarith [h.2]), fun h => ?_⟩
    exact ⟨h.differentiableAt.hasDerivAt, by rw [h.deriv]; ring⟩
  rw [e, hl]
  simp only [zero_add, mul_comm]

example := homogena isOpen_univ isPreconnected_univ (p := fun _ => 1) (P := fun x => x) (fun x _ => hasDerivAt_id' x) (fun _ => 0)

/-- Odvod produkta (μy)' = μy' + pμy = μq.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#odvod-produkta
besedilo: »$$(\mu y)' = \mu y' + p\mu y = \mu q.$$« -/
theorem odvod_produkta {p q μ y : ℝ → ℝ} {x y' : ℝ} (hμ : HasDerivAt μ (p x * μ x) x) (hy : HasDerivAt y y' x)
    (h : y' + p x * y x = q x) :
    HasDerivAt (fun x => μ x * y x) (μ x * y' + p x * μ x * y x) x ∧ μ x * y' + p x * μ x * y x = μ x * q x :=
  ⟨(hμ.mul hy).congr_deriv (by ring), by rw [← h]; ring⟩

example := odvod_produkta (p := fun _ => 0) (q := fun _ => 0) (μ := fun _ => 1) (y := fun _ => 0) (x := 0) (y' := 0)
  ((hasDerivAt_const _ _).congr_deriv (by norm_num)) (hasDerivAt_const _ _) (by norm_num)

/-- Splošna rešitev linearne enačbe: y = e^(−P)(∫ q e^P dx + C).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#splosna-linearna
besedilo: »$$y(x) = e^{-P(x)}\left(\int q(x)\, e^{P(x)}\, dx + C\right).$$« -/
theorem splosna_linearna {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q P Q : ℝ → ℝ}
    (hP : ∀ x ∈ I, HasDerivAt P (p x) x) (hQ : ∀ x ∈ I, HasDerivAt Q (q x * exp (P x)) x) (y : ℝ → ℝ) :
    JeResitev (fun x v => q x - p x * v) I y ↔ ∃ C, ∀ x ∈ I, y x = exp (-P x) * (Q x + C) := lin_I hI hc hP hQ

example := splosna_linearna isOpen_univ isPreconnected_univ (p := fun _ => 0) (q := fun _ => 1) (P := fun _ => 0) (Q := fun x => x)
  (fun x _ => hasDerivAt_const x _) (fun x _ => (hasDerivAt_id' x).congr_deriv (by simp)) (fun x => x)

/-- Variacija konstante.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#variacija-konstante
besedilo: »Iz $y = C(x)e^{-P}$ sledi $y' = C'e^{-P} - pCe^{-P}$, torej $y' + py = C'e^{-P}$. Enačba zahteva $C'e^{-P} = q$, zato je $C'(x) = q\, e^{P}$« -/
theorem variacija_konstante {p q P C y : ℝ → ℝ} {x C' : ℝ} (hP : HasDerivAt P (p x) x) (hC : HasDerivAt C C' x)
    (hy : y = fun x => C x * exp (-P x)) :
    HasDerivAt y (C' * exp (-P x) - p x * C x * exp (-P x)) x ∧ deriv y x + p x * y x = C' * exp (-P x) ∧
      (deriv y x + p x * y x = q x ↔ C' * exp (-P x) = q x) ∧ (C' * exp (-P x) = q x ↔ C' = q x * exp (P x)) := by
  subst hy
  have h1 : HasDerivAt (fun x => C x * exp (-P x)) (C' * exp (-P x) - p x * C x * exp (-P x)) x :=
    (hC.mul hP.neg.exp).congr_deriv (by simp only [Pi.neg_apply]; ring)
  have h2 : deriv (fun x => C x * exp (-P x)) x + p x * (C x * exp (-P x)) = C' * exp (-P x) := by
    rw [h1.deriv]; ring
  refine ⟨h1, h2, by rw [h2], ?_⟩
  rw [exp_neg, ← div_eq_mul_inv, div_eq_iff (exp_pos _).ne']

example := variacija_konstante (p := fun _ => 0) (q := fun _ => 1) (P := fun _ => 0) (C := fun x => x) (x := 0) (C' := 1)
  (hasDerivAt_const _ _) (hasDerivAt_id' _) rfl

/-- Zgradba rešitve linearne enačbe ter obstoj in enoličnost začetnega problema na celem I.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#zgradba
besedilo: »Naj bosta $p$ in $q$ zvezni na intervalu $I$ in naj bo $y_p$ ena rešitev enačbe $y' + py = q$ na $I$. Potem je vsaka rešitev na $I$ oblike $y = y_p + Ce^{-P}$: **splošna rešitev nehomogene enačbe = splošna rešitev homogene + ena partikularna rešitev nehomogene**, $y = y_h + y_p$. Za $y_p$ je dobra katerakoli rešitev, ne nujno tista z danim začetnim pogojem. Za vsak $x_0 \in I$ in $y_0 \in \mathbb{R}$ ima začetni problem natanko eno rešitev, in to na celem $I$.« -/
theorem zgradba {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q P yp : ℝ → ℝ} (_hp : ContinuousOn p I)
    (hq : ContinuousOn q I) (hP : ∀ x ∈ I, HasDerivAt P (p x) x) (hyp : JeResitev (fun x v => q x - p x * v) I yp) :
    (∀ y, JeResitev (fun x v => q x - p x * v) I y ↔ ∃ C, ∀ x ∈ I, y x = yp x + C * exp (-P x)) ∧
      ∀ x₀ ∈ I, ∀ y₀ : ℝ, ∃ y, (JeResitev (fun x v => q x - p x * v) I y ∧ y x₀ = y₀) ∧
        ∀ z, JeResitev (fun x v => q x - p x * v) I z ∧ z x₀ = y₀ → EqOn z y I := by
  have hPc : ContinuousOn P I := fun x hx => (hP x hx).continuousAt.continuousWithinAt
  obtain ⟨Q, hQ⟩ := primitivna hI hc (hq.mul hPc.rexp)
  have L := fun y => lin_I hI hc (y := y) (q := q) hP hQ
  obtain ⟨D, hD⟩ := (L yp).1 hyp
  have M : ∀ y, JeResitev (fun x v => q x - p x * v) I y ↔ ∃ C, ∀ x ∈ I, y x = yp x + C * exp (-P x) := by
    intro y
    rw [L]
    constructor
    · rintro ⟨C, h⟩
      exact ⟨C - D, fun x hx => by rw [h x hx, hD x hx]; ring⟩
    · rintro ⟨C, h⟩
      exact ⟨C + D, fun x hx => by rw [h x hx, hD x hx]; ring⟩
  refine ⟨M, fun x₀ hx₀ y₀ => ?_⟩
  have h1 : exp (P x₀) * exp (-P x₀) = 1 := by rw [← exp_add]; simp
  refine ⟨fun x => yp x + (y₀ - yp x₀) * exp (P x₀) * exp (-P x), ⟨(M _).2 ⟨_, fun x _ => rfl⟩, ?_⟩, ?_⟩
  · linear_combination (y₀ - yp x₀) * h1
  · rintro z ⟨hz, h0⟩ x hx
    obtain ⟨C, hC⟩ := (M z).1 hz
    have h2 := hC x₀ hx₀
    have h3 : C = (y₀ - yp x₀) * exp (P x₀) := by rw [← h0, h2]; linear_combination (-C) * h1
    simp only [hC x hx, h3]

example := (zgradba isOpen_univ isPreconnected_univ (p := fun _ => 0) (q := fun _ => 1) (P := fun _ => 0) (yp := fun x => x)
  continuousOn_const continuousOn_const (fun x _ => hasDerivAt_const x _)
  (fun x _ => (hasDerivAt_id' x).congr_deriv (by norm_num))).2 0 (mem_univ _) 1

/-- Dokaz zgradbe: razlika reši homogeno enačbo, (ue^P)' = (u' + pu)e^P = 0, zato je ue^P konstanta in u = Ce^(−P).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#zgradba-dokaz
besedilo: »Če je $y$ rešitev, je $u = y - y_p$ rešitev homogene enačbe $u' + pu = 0$. Tedaj je $(ue^{P})' = (u' + pu)e^{P} = 0$, zato je $ue^{P}$ na intervalu konstanta in $u = Ce^{-P}$. Ker je $e^{-P(x_0)} \neq 0$, začetni pogoj določi $C$ enolično.« -/
theorem zgradba_dokaz {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) {p q P y yp : ℝ → ℝ}
    (hP : ∀ x ∈ I, HasDerivAt P (p x) x) (hy : JeResitev (fun x v => q x - p x * v) I y)
    (hyp : JeResitev (fun x v => q x - p x * v) I yp) :
    (∀ x ∈ I, HasDerivAt (fun x => y x - yp x) (-(p x * (y x - yp x))) x) ∧
      (∀ x ∈ I, HasDerivAt (fun x => (y x - yp x) * exp (P x))
        ((-(p x * (y x - yp x)) + p x * (y x - yp x)) * exp (P x)) x) ∧
      (∃ C, ∀ x ∈ I, (y x - yp x) * exp (P x) = C ∧ y x - yp x = C * exp (-P x)) ∧
      ∀ x₀ y₀ : ℝ, exp (-P x₀) ≠ 0 ∧ ∃! C, yp x₀ + C * exp (-P x₀) = y₀ := by
  have h1 : ∀ x ∈ I, HasDerivAt (fun x => y x - yp x) (-(p x * (y x - yp x))) x := fun x hx =>
    ((hy x hx).sub (hyp x hx)).congr_deriv (by ring)
  have h2 : ∀ x ∈ I, HasDerivAt (fun x => (y x - yp x) * exp (P x))
        ((-(p x * (y x - yp x)) + p x * (y x - yp x)) * exp (P x)) x := fun x hx =>
    ((h1 x hx).mul (hP x hx).exp).congr_deriv (by ring)
  refine ⟨h1, h2, ?_, fun x₀ y₀ => ⟨(exp_pos _).ne', (y₀ - yp x₀) / exp (-P x₀), ?_, ?_⟩⟩
  · rcases I.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · exact ⟨0, by simp⟩
    refine ⟨(y a - yp a) * exp (P a), fun x hx => ?_⟩
    have e := konst_na hI hc (fun x hx => (h2 x hx).congr_deriv (by ring)) ha hx
    refine ⟨e.symm, ?_⟩
    rw [e, mul_assoc, ← exp_add]; simp
  · have := (exp_pos (-P x₀)).ne'
    simp only; field_simp; ring
  · intro C hC
    rw [eq_div_iff (exp_pos _).ne']; linarith

example := zgradba_dokaz isOpen_univ isPreconnected_univ (p := fun _ => 0) (q := fun _ => 1) (P := fun _ => 0) (y := fun x => x)
  (yp := fun x => x) (fun x _ => hasDerivAt_const x _) (fun x _ => (hasDerivAt_id' x).congr_deriv (by norm_num))
  (fun x _ => (hasDerivAt_id' x).congr_deriv (by norm_num))

/-- dN/dt = kN z N(0) = N₀ ima natanko rešitev N₀e^(kt).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#rast-resitev
besedilo: »$$\frac{dN}{dt} = kN \quad\Rightarrow\quad N(t) = N_0\, e^{kt}.$$« -/
theorem rast_resitev (k N₀ : ℝ) (N : ℝ → ℝ) :
    (JeResitev (fun _ v => k * v) univ N ∧ N 0 = N₀) ↔ N = fun t => N₀ * exp (k * t) := rast_z k N₀ N

/-- Podvojitveni čas (k > 0).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#podvojitveni-cas
besedilo: »Za $k > 0$ je to **eksponentna rast** (bakterije v ugodnem okolju, obrestovanje). **Podvojitveni čas** je $t_2 = \dfrac{\ln 2}{k}$.« -/
theorem podvojitveni_cas {k N₀ : ℝ} (hk : 0 < k) (hN : 0 < N₀) :
    StrictMono (fun t => N₀ * exp (k * t)) ∧ (∀ t, N₀ * exp (k * t) = 2 * N₀ ↔ t = log 2 / k) := by
  refine ⟨fun a b h => ?_, fun t => ?_⟩
  · have : k * a < k * b := mul_lt_mul_of_pos_left h hk
    simp only; gcongr
  · rw [mul_comm 2, mul_right_inj' hN.ne', eq_div_iff hk.ne', eq_comm, ← log_ie (by norm_num), mul_comm k, eq_comm]

example := podvojitveni_cas (k := 1) (N₀ := 1) one_pos one_pos

/-- Razpolovni čas (λ > 0): N₀/2 = N₀e^(−λt) ⇔ e^(λt) = 2 ⇔ t = ln 2/λ, neodvisno od N₀.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#razpolovni-cas
besedilo: »**Razpolovni čas** je $t_{1/2} = \dfrac{\ln 2}{\lambda}$ in ni odvisen od začetne količine: iz $\frac{N_0}{2} = N_0e^{-\lambda t}$ sledi $e^{\lambda t} = 2$.« -/
theorem razpolovni_cas {l : ℝ} (hl : 0 < l) (N₀ : ℝ) (hN : 0 < N₀) (t : ℝ) :
    (N₀ / 2 = N₀ * exp (-l * t) ↔ exp (l * t) = 2) ∧ (N₀ / 2 = N₀ * exp (-l * t) ↔ t = log 2 / l) := by
  have h1 : N₀ / 2 = N₀ * exp (-l * t) ↔ exp (l * t) = 2 := by
    rw [neg_mul, exp_neg, div_eq_mul_inv, mul_right_inj' hN.ne', inv_inj, eq_comm]
  refine ⟨h1, h1.trans ?_⟩
  rw [eq_comm, ← log_ie (by norm_num), eq_div_iff hl.ne', mul_comm l, eq_comm]

example := razpolovni_cas (l := 1) one_pos 1 one_pos 0

/-- Kinetika prvega reda.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kinetika
besedilo: »$\dfrac{dc}{dt} = -kc$ in $c(t) = c_0 e^{-kt}$« -/
theorem kinetika (k c₀ : ℝ) (c : ℝ → ℝ) :
    (JeResitev (fun _ v => -k * v) univ c ∧ c 0 = c₀) ↔ c = fun t => c₀ * exp (-k * t) := rast_z (-k) c₀ c

/-- Logistična enačba: konstantni rešitvi 0 in K ter razcep na parcialne ulomke za 0 < N < K.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#logisticna-razcep
besedilo: »Je ločljiva s konstantnima rešitvama $N = 0$ in $N = K$. Za $0 < N < K$ ločimo spremenljivki in uporabimo razcep $\frac{K}{N(K - N)} = \frac{1}{N} + \frac{1}{K - N}$:« -/
theorem logisticna_razcep (r : ℝ) {K : ℝ} (hK : 0 < K) :
    (∀ c : ℝ, r ≠ 0 → (JeResitev (fun _ v => r * v * (1 - v / K)) univ (fun _ => c) ↔ c = 0 ∨ c = K)) ∧
      ∀ N : ℝ, 0 < N → N < K → K / (N * (K - N)) = 1 / N + 1 / (K - N) := by
  constructor
  · intro c hr
    have : JeResitev (fun _ v => r * v * (1 - v / K)) univ (fun _ => c) ↔ r * c * (1 - c / K) = 0 := by
      constructor
      · intro h; exact (h 0 (mem_univ _)).unique (hasDerivAt_const _ _)
      · intro h x _; simpa [h] using hasDerivAt_const x c
    rw [this, mul_eq_zero, mul_eq_zero, sub_eq_zero, eq_comm (a := (1 : ℝ)), div_eq_one_iff_eq hK.ne']
    simp [hr]
  · intro N h0 h1
    have : K - N ≠ 0 := by linarith
    field_simp
    ring

example := (logisticna_razcep 1 (K := 2) two_pos).2 1 one_pos one_lt_two
example := (logisticna_razcep 1 (K := 2) two_pos).1 0 one_ne_zero

/-- Rešitev logistične enačbe za 0 < N₀ < K.
pomozno -/
theorem logisticna_z (r : ℝ) {K N₀ : ℝ} (h0 : 0 < N₀) (h1 : N₀ < K) (N : ℝ → ℝ) :
    (JeResitev (fun _ v => r * v * (1 - v / K)) univ N ∧ N 0 = N₀) ↔
      N = fun t => K / (1 + (K / N₀ - 1) * exp (-r * t)) := by
  have hK : 0 < K := h0.trans h1
  have hA : 0 < K / N₀ - 1 := by rw [sub_pos, one_lt_div h0]; exact h1
  set A := K / N₀ - 1 with hAdef
  have hD : ∀ t, 0 < 1 + A * exp (-r * t) := fun t => by positivity
  have hdD : ∀ t, HasDerivAt (fun t => 1 + A * exp (-r * t)) (A * (-r * exp (-r * t))) t := fun t =>
    ((hexp (-r) t).const_mul A).const_add 1
  constructor
  · rintro ⟨h, hN0⟩
    have hNc : Continuous N := continuous_iff_continuousAt.2 fun x => (h x (mem_univ _)).continuousAt
    obtain ⟨P, hP⟩ := primitivna isOpen_univ isPreconnected_univ (p := fun t => r * N t / K)
      ((hNc.const_mul r).div_const K).continuousOn
    have hw : JeResitev (fun t v => (fun _ => 0) t - (fun t => r * N t / K) t * v) univ
        (fun t => N t * (1 + A * exp (-r * t)) - K) := fun t ht =>
      (((h t ht).mul (hdD t)).sub_const K).congr_deriv (by field_simp; ring)
    obtain ⟨C, hC⟩ := (lin_R (Q := fun _ => 0) (fun x => hP x (mem_univ _))
      (fun x => (hasDerivAt_const x (0 : ℝ)).congr_deriv (by ring))).1 hw
    have hC0 : C = 0 := by
      have := hC 0
      have e : N₀ * (1 + A) = K := by rw [hAdef]; field_simp; ring
      simp only [hN0, mul_zero, exp_zero, mul_one, e, sub_self, zero_add] at this
      rcases mul_eq_zero.1 this.symm with h | h
      · exact absurd h (exp_pos _).ne'
      · exact h
    ext t
    have := hC t
    rw [hC0] at this
    rw [eq_div_iff (hD t).ne']
    simp only [zero_add, mul_zero] at this
    linarith
  · rintro rfl
    refine ⟨fun t _ => ?_, ?_⟩
    · refine ((hasDerivAt_const t K).div (hdD t) (hD t).ne').congr_deriv ?_
      have := (hD t).ne'
      field_simp
      ring
    · simp only [mul_zero, exp_zero, mul_one, hAdef]
      field_simp
      ring

/-- Logistična enačba: primitivna funkcija ln(N/(K−N)), implicitna in eksplicitna oblika rešitve (0 < N₀ < K).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#logisticna-resitev
besedilo: »$$\int \frac{K\,dN}{N(K - N)} = \ln\frac{N}{K - N} = rt + C \quad\Rightarrow\quad \frac{N}{K - N} = \frac{N_0}{K - N_0}\,e^{rt} \quad\Rightarrow\quad N(t) = \frac{K}{1 + \left(\frac{K}{N_0} - 1\right)e^{-rt}}.$$« -/
theorem logisticna_resitev (r : ℝ) {K N₀ : ℝ} (h0 : 0 < N₀) (h1 : N₀ < K) :
    (∀ v ∈ Ioo 0 K, HasDerivAt (fun v => log (v / (K - v))) (K / (v * (K - v))) v) ∧
    ∀ N : ℝ → ℝ, (JeResitev (fun _ v => r * v * (1 - v / K)) univ N ∧ N 0 = N₀) →
      (∃ C, ∀ t, log (N t / (K - N t)) = r * t + C) ∧ (∀ t, N t / (K - N t) = N₀ / (K - N₀) * exp (r * t)) ∧
      ∀ t, N t = K / (1 + (K / N₀ - 1) * exp (-r * t)) := by
  constructor
  · intro v hv
    have a : v ≠ 0 := hv.1.ne'
    have b : K - v ≠ 0 := by linarith [hv.2]
    refine (((hasDerivAt_id' v).div ((hasDerivAt_id' v).const_sub K) b).log (div_ne_zero a b)).congr_deriv ?_
    simp only [Pi.div_apply]
    field_simp
    ring
  · intro N hN
    have h := (logisticna_z r h0 h1 N).1 hN
    have hK : 0 < K := h0.trans h1
    have hb : 0 < K - N₀ := by linarith
    have e : ∀ t, N t / (K - N t) = N₀ / (K - N₀) * exp (r * t) := by
      intro t
      have hE := exp_pos (r * t)
      have e1 : N t = K * N₀ * exp (r * t) / (N₀ * exp (r * t) + (K - N₀)) := by
        rw [h]; simp only [neg_mul, exp_neg]; field_simp
      have e2 : K - N t = K * (K - N₀) / (N₀ * exp (r * t) + (K - N₀)) := by
        rw [e1]; field_simp; ring
      rw [e2, e1]
      field_simp
    refine ⟨⟨log (N₀ / (K - N₀)), fun t => ?_⟩, e, fun t => congrFun h t⟩
    rw [e, log_mul (by positivity) (exp_pos _).ne', log_exp, add_comm]

example := (logisticna_resitev 1 (K := 2) (N₀ := 1) one_pos one_lt_two).2 _ ((logisticna_z 1 one_pos one_lt_two _).2 rfl)

/-- Hitrost rN(1 − N/K) ima ničli 0 in K ter največjo vrednost rK/4 natanko pri N = K/2.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#najvecja-hitrost
besedilo: »Hitrost $rN\left(1 - \frac{N}{K}\right)$ je kvadratna funkcija $N$ z ničlama $0$ in $K$, zato je največja, $\frac{rK}{4}$, pri $N = \frac{K}{2}$.« -/
theorem najvecja_hitrost {r K : ℝ} (hr : 0 < r) (hK : 0 < K) (N : ℝ) :
    (r * N * (1 - N / K) = 0 ↔ N = 0 ∨ N = K) ∧ r * N * (1 - N / K) ≤ r * K / 4 ∧
      (r * N * (1 - N / K) = r * K / 4 ↔ N = K / 2) := by
  have e : r * K / 4 - r * N * (1 - N / K) = r / K * (N - K / 2) ^ 2 := by field_simp; ring
  have h : 0 < r / K := by positivity
  refine ⟨?_, by nlinarith [mul_nonneg h.le (sq_nonneg (N - K / 2))], ?_⟩
  · rw [mul_eq_zero, mul_eq_zero, sub_eq_zero, eq_comm (a := (1 : ℝ)), div_eq_one_iff_eq hK.ne']
    simp [hr.ne']
  · constructor
    · intro h2
      have : r / K * (N - K / 2) ^ 2 = 0 := by linarith
      rcases mul_eq_zero.1 this with h3 | h3
      · exact absurd h3 h.ne'
      · linarith [pow_eq_zero_iff (two_ne_zero) |>.1 h3]
    · rintro rfl
      field_simp
      ring

example := najvecja_hitrost one_pos one_pos 1

/-- Newtonov zakon ohlajanja: rešitev in eksponentni razpad razlike do okolice.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#newton
besedilo: »**Newtonov zakon ohlajanja** $\dfrac{dT}{dt} = -k(T - T_\mathrm{o})$, kjer je $T_\mathrm{o}$ temperatura okolice, je linearen. Rešitev je $T(t) = T_\mathrm{o} + (T_0 - T_\mathrm{o})e^{-kt}$: razlika do okolice razpada eksponentno« -/
theorem newton (k To T0 : ℝ) (T : ℝ → ℝ) :
    ((JeResitev (fun _ v => -k * (v - To)) univ T ∧ T 0 = T0) ↔ T = fun t => To + (T0 - To) * exp (-k * t)) ∧
      ((JeResitev (fun _ v => -k * (v - To)) univ T ∧ T 0 = T0) → ∀ t, T t - To = (T0 - To) * exp (-k * t)) := by
  refine ⟨newton_z k To T0 T, fun h t => ?_⟩
  rw [(newton_z k To T0 T).1 h]; ring

example := (newton 1 0 1 _).2 ((newton_z 1 0 1 _).2 rfl)

/-- Pomožno: jedro Picardovega izreka (obstoj in enoličnost pri Lipschitzovem pogoju).
pomozno -/
theorem picard_jedro {f : ℝ → ℝ → ℝ} {x₀ y₀ a b L M : ℝ} (ha : 0 < a) (hb : 0 < b) (hM : 0 < M)
    (hcf : ContinuousOn (Function.uncurry f) (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b)))
    (hL : ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y₁ ∈ Icc (y₀ - b) (y₀ + b), ∀ y₂ ∈ Icc (y₀ - b) (y₀ + b),
      |f x y₁ - f x y₂| ≤ L * |y₁ - y₂|)
    (hf : ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y ∈ Icc (y₀ - b) (y₀ + b), |f x y| ≤ M) :
    0 < min a (b / M) ∧ ∃ y : ℝ → ℝ, (y x₀ = y₀ ∧ ∀ x ∈ Icc (x₀ - min a (b / M)) (x₀ + min a (b / M)),
        y x ∈ Icc (y₀ - b) (y₀ + b) ∧
        HasDerivWithinAt y (f x (y x)) (Icc (x₀ - min a (b / M)) (x₀ + min a (b / M))) x) ∧
      ∀ z : ℝ → ℝ, (z x₀ = y₀ ∧ ∀ x ∈ Icc (x₀ - min a (b / M)) (x₀ + min a (b / M)),
        z x ∈ Icc (y₀ - b) (y₀ + b) ∧
        HasDerivWithinAt z (f x (z x)) (Icc (x₀ - min a (b / M)) (x₀ + min a (b / M))) x) →
        EqOn z y (Icc (x₀ - min a (b / M)) (x₀ + min a (b / M))) := by
  have hh : 0 < min a (b / M) := lt_min ha (by positivity)
  have hha : min a (b / M) ≤ a := min_le_left _ _
  have hhb : M * min a (b / M) ≤ b := by
    calc M * min a (b / M) ≤ M * (b / M) := by gcongr; exact min_le_right _ _
      _ = b := by field_simp
  generalize min a (b / M) = h at hh hha hhb ⊢
  have hs : Icc (x₀ - h) (x₀ + h) ⊆ Icc (x₀ - a) (x₀ + a) := Icc_subset_Icc (by linarith) (by linarith)
  have hx₀ : x₀ ∈ Icc (x₀ - h) (x₀ + h) := ⟨by linarith, by linarith⟩
  have hlip : ∀ x ∈ Icc (x₀ - h) (x₀ + h), LipschitzOnWith L.toNNReal (f x) (Icc (y₀ - b) (y₀ + b)) := by
    intro x hx
    refine LipschitzOnWith.of_dist_le_mul fun u hu v hv => ?_
    rw [dist_eq, dist_eq]
    exact (hL x (hs hx) u hu v hv).trans (by gcongr; exact le_coe_toNNReal L)
  have hP : IsPicardLindelof f (tmin := x₀ - h) (tmax := x₀ + h) ⟨x₀, hx₀⟩ y₀ b.toNNReal 0 M.toNNReal L.toNNReal := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro t ht
      rw [coe_toNNReal b hb.le, closedBall_eq_Icc]; exact hlip t ht
    · intro v hv
      rw [coe_toNNReal b hb.le, closedBall_eq_Icc] at hv
      exact hcf.comp (f := fun t => (t, v)) (by fun_prop) fun t ht => ⟨hs ht, hv⟩
    · intro t ht v hv
      rw [coe_toNNReal b hb.le, closedBall_eq_Icc] at hv
      rw [coe_toNNReal M hM.le]
      exact hf t (hs ht) v hv
    · simp only [coe_toNNReal b hb.le, coe_toNNReal M hM.le, NNReal.coe_zero, add_sub_cancel_left, sub_sub_cancel,
        max_self, sub_zero]
      exact hhb
  obtain ⟨α, hα⟩ := ODE.FunSpace.exists_isFixedPt_next hP (x := y₀) (by simp)
  have hmem : ∀ t, α.compProj t ∈ Icc (y₀ - b) (y₀ + b) := fun t => by
    have := α.compProj_mem_closedBall hP.mul_max_le (t := t)
    rwa [coe_toNNReal b hb.le, closedBall_eq_Icc] at this
  have hpic : ∀ t ∈ Icc (x₀ - h) (x₀ + h), α.compProj t = ODE.picard f x₀ y₀ α.compProj t := fun t ht => by
    conv_lhs => rw [ODE.FunSpace.compProj_of_mem ht, ← hα]
    rfl
  refine ⟨hh, α.compProj, ⟨?_, fun x hx => ⟨hmem x, ?_⟩⟩, ?_⟩
  · rw [hpic x₀ hx₀]; simp [ODE.picard]
  · have := ODE.hasDerivWithinAt_picard_Icc hx₀ (u := Icc (y₀ - b) (y₀ + b)) (hcf.mono (prod_mono_left hs))
      α.continuous_compProj.continuousOn (fun t _ => hmem t) y₀ hx
    exact this.congr hpic (hpic x hx)
  · rintro z ⟨hz0, hz⟩
    have hαd : ∀ x ∈ Icc (x₀ - h) (x₀ + h), HasDerivWithinAt α.compProj (f x (α.compProj x)) (Icc (x₀ - h) (x₀ + h)) x :=
      fun x hx => (ODE.hasDerivWithinAt_picard_Icc hx₀ (u := Icc (y₀ - b) (y₀ + b)) (hcf.mono (prod_mono_left hs))
      α.continuous_compProj.continuousOn (fun t _ => hmem t) y₀ hx).congr hpic (hpic x hx)
    refine ODE_solution_unique_of_mem_Icc (v := f) (s := fun _ => Icc (y₀ - b) (y₀ + b)) (t₀ := x₀) (K := L.toNNReal)
      (fun t ht => hlip t (Ioo_subset_Icc_self ht)) ⟨by linarith, by linarith⟩
      (fun x hx => (hz x hx).2.continuousWithinAt)
      (fun t ht => (hz t (Ioo_subset_Icc_self ht)).2.hasDerivAt (Icc_mem_nhds ht.1 ht.2))
      (fun t ht => (hz t (Ioo_subset_Icc_self ht)).1) α.continuous_compProj.continuousOn
      (fun t ht => (hαd t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2)) (fun t _ => hmem t) ?_
    rw [hz0, hpic x₀ hx₀]; simp [ODE.picard]

/-- Pomožno: omejen parcialni odvod po y da Lipschitzov pogoj (Lagrangeov izrek).
pomozno -/
theorem lipschitz_iz_odvoda {f fy : ℝ → ℝ → ℝ} {x₀ y₀ a b L : ℝ}
    (hd : ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y ∈ Icc (y₀ - b) (y₀ + b), HasDerivWithinAt (f x) (fy x y) (Icc (y₀ - b) (y₀ + b)) y)
    (hL : ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y ∈ Icc (y₀ - b) (y₀ + b), |fy x y| ≤ L) :
    ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y₁ ∈ Icc (y₀ - b) (y₀ + b), ∀ y₂ ∈ Icc (y₀ - b) (y₀ + b), |f x y₁ - f x y₂| ≤ L * |y₁ - y₂| :=
  fun x hx _ h₁ _ h₂ => (convex_Icc _ _).norm_image_sub_le_of_norm_hasDerivWithin_le (hd x hx) (hL x hx) h₂ h₁

/-- Picardov izrek z Lipschitzovim pogojem, h = min(a, b/M); če je ∂f/∂y zvezna na R, je L = max|∂f/∂y| ustrezna konstanta.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#picard-natancno
besedilo: »**Picardov izrek natančneje.** Naj bo $f$ zvezna na pravokotniku $R = [x_0 - a, x_0 + a] \times [y_0 - b, y_0 + b]$ in naj zadošča **Lipschitzovemu pogoju** po $y$: obstaja $L$, da je $|f(x, y_1) - f(x, y_2)| \le L\,|y_1 - y_2|$ za vse točke iz $R$. (Zadošča, da je $\partial f/\partial y$ zvezna na $R$; tedaj je $L = \max|\partial f/\partial y|$ po Lagrangeovem izreku.) Naj bo $M = \max_R |f|$ in $h = \min(a, b/M)$. Tedaj ima začetni problem natanko eno rešitev na $[x_0 - h, x_0 + h]$.« -/
theorem picard_natancno {f : ℝ → ℝ → ℝ} {x₀ y₀ a b L M : ℝ} (ha : 0 < a) (hb : 0 < b) (hM : 0 < M)
    (hcf : ContinuousOn (Function.uncurry f) (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b)))
    (hL : ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y₁ ∈ Icc (y₀ - b) (y₀ + b), ∀ y₂ ∈ Icc (y₀ - b) (y₀ + b),
      |f x y₁ - f x y₂| ≤ L * |y₁ - y₂|)
    (hf : ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y ∈ Icc (y₀ - b) (y₀ + b), |f x y| ≤ M) :
    0 < min a (b / M) ∧ (∃ y : ℝ → ℝ, (y x₀ = y₀ ∧ ∀ x ∈ Icc (x₀ - min a (b / M)) (x₀ + min a (b / M)),
        y x ∈ Icc (y₀ - b) (y₀ + b) ∧
        HasDerivWithinAt y (f x (y x)) (Icc (x₀ - min a (b / M)) (x₀ + min a (b / M))) x) ∧
      ∀ z : ℝ → ℝ, (z x₀ = y₀ ∧ ∀ x ∈ Icc (x₀ - min a (b / M)) (x₀ + min a (b / M)),
        z x ∈ Icc (y₀ - b) (y₀ + b) ∧
        HasDerivWithinAt z (f x (z x)) (Icc (x₀ - min a (b / M)) (x₀ + min a (b / M))) x) →
        EqOn z y (Icc (x₀ - min a (b / M)) (x₀ + min a (b / M)))) ∧
      ∀ fy : ℝ → ℝ → ℝ, (∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y ∈ Icc (y₀ - b) (y₀ + b), HasDerivWithinAt (f x) (fy x y) (Icc (y₀ - b) (y₀ + b)) y) →
        ContinuousOn (Function.uncurry fy) (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b)) →
        ∃ L', IsGreatest ((fun z : ℝ × ℝ => |fy z.1 z.2|) '' (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b))) L' ∧
          ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y₁ ∈ Icc (y₀ - b) (y₀ + b), ∀ y₂ ∈ Icc (y₀ - b) (y₀ + b), |f x y₁ - f x y₂| ≤ L' * |y₁ - y₂| := by
  have h := picard_jedro ha hb hM hcf hL hf
  refine ⟨h.1, h.2, fun fy hd hc => ?_⟩
  obtain ⟨L', hL'⟩ := ((isCompact_Icc.prod isCompact_Icc).image_of_continuousOn hc.abs).exists_isGreatest
    ⟨_, (x₀, y₀), ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩, rfl⟩
  exact ⟨L', hL', lipschitz_iz_odvoda hd fun x hx y hy => hL'.2 ⟨(x, y), ⟨hx, hy⟩, rfl⟩⟩

example := picard_natancno (f := fun _ _ => 1) (x₀ := 0) (y₀ := 0) (a := 1) (b := 1) (L := 0) (M := 1) one_pos one_pos one_pos
  continuousOn_const (by simp) (by simp)
example := (picard_natancno (f := fun _ _ => 1) (x₀ := 0) (y₀ := 0) (a := 1) (b := 1) (L := 0) (M := 1) one_pos one_pos one_pos
  continuousOn_const (by simp) (by simp)).2.2 (fun _ _ => 0) (fun _ _ _ _ => hasDerivWithinAt_const _ _ _) continuousOn_const

/-- Picardov izrek z zveznim parcialnim odvodom, lokalna oblika.
pomozno -/
theorem picard_z {f fy : ℝ → ℝ → ℝ} {x₀ y₀ a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hcf : ContinuousOn (Function.uncurry f) (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b)))
    (hd : ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y ∈ Icc (y₀ - b) (y₀ + b),
      HasDerivWithinAt (f x) (fy x y) (Icc (y₀ - b) (y₀ + b)) y)
    (hcd : ContinuousOn (Function.uncurry fy) (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b))) :
    ∃ h > 0, ∃ y : ℝ → ℝ, (y x₀ = y₀ ∧ ∀ x ∈ Icc (x₀ - h) (x₀ + h), y x ∈ Icc (y₀ - b) (y₀ + b) ∧
        HasDerivWithinAt y (f x (y x)) (Icc (x₀ - h) (x₀ + h)) x) ∧
      ∀ z : ℝ → ℝ, (z x₀ = y₀ ∧ ∀ x ∈ Icc (x₀ - h) (x₀ + h), z x ∈ Icc (y₀ - b) (y₀ + b) ∧
        HasDerivWithinAt z (f x (z x)) (Icc (x₀ - h) (x₀ + h)) x) → EqOn z y (Icc (x₀ - h) (x₀ + h)) := by
  have hK : IsCompact (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b)) := isCompact_Icc.prod isCompact_Icc
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn hcf
  obtain ⟨L, hL⟩ := hK.exists_bound_of_continuousOn hcd
  have := picard_jedro (f := f) (x₀ := x₀) (y₀ := y₀) (a := a) (b := b) (L := L) (M := max M 1) ha hb (by positivity) hcf
    (fun x hx u hu v hv => (convex_Icc _ _).norm_image_sub_le_of_norm_hasDerivWithin_le (fun y hy => hd x hx y hy)
      (fun y hy => hL (x, y) ⟨hx, hy⟩) hv hu)
    (fun x hx y hy => (hM (x, y) ⟨hx, hy⟩).trans (le_max_left _ _))
  exact ⟨_, this.1, this.2⟩

/-- Izrek o obstoju in enoličnosti (Picard).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#picard
besedilo: »Naj bosta $f$ in $\dfrac{\partial f}{\partial y}$ zvezni na pravokotniku $R = [x_0 - a, x_0 + a] \times [y_0 - b, y_0 + b]$, $a, b > 0$. Potem obstaja $h > 0$, da ima začetni problem $y' = f(x, y)$, $y(x_0) = y_0$ na intervalu $[x_0 - h, x_0 + h]$ natanko eno rešitev.« -/
theorem picard {f fy : ℝ → ℝ → ℝ} {x₀ y₀ a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hcf : ContinuousOn (Function.uncurry f) (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b)))
    (hd : ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y ∈ Icc (y₀ - b) (y₀ + b),
      HasDerivWithinAt (f x) (fy x y) (Icc (y₀ - b) (y₀ + b)) y)
    (hcd : ContinuousOn (Function.uncurry fy) (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b))) :
    ∃ h > 0, ∃ y : ℝ → ℝ, (y x₀ = y₀ ∧ ∀ x ∈ Icc (x₀ - h) (x₀ + h), y x ∈ Icc (y₀ - b) (y₀ + b) ∧
        HasDerivWithinAt y (f x (y x)) (Icc (x₀ - h) (x₀ + h)) x) ∧
      ∀ z : ℝ → ℝ, (z x₀ = y₀ ∧ ∀ x ∈ Icc (x₀ - h) (x₀ + h), z x ∈ Icc (y₀ - b) (y₀ + b) ∧
        HasDerivWithinAt z (f x (z x)) (Icc (x₀ - h) (x₀ + h)) x) → EqOn z y (Icc (x₀ - h) (x₀ + h)) :=
  picard_z ha hb hcf hd hcd

example := picard (f := fun _ _ => 1) (fy := fun _ _ => 0) (x₀ := 0) (y₀ := 0) (a := 1) (b := 1) one_pos one_pos
  continuousOn_const (fun _ _ _ _ => hasDerivWithinAt_const _ _ _) continuousOn_const

/-! ### Protiprimer y' = 3∛(y²) -/

/-- (∛y)³ = y.
pomozno -/
theorem kub_kub (y : ℝ) : kub y ^ 3 = y := by
  have h : (|y| ^ (1 / 3 : ℝ)) ^ 3 = |y| := by
    rw [← rpow_natCast, ← rpow_mul (abs_nonneg y)]; norm_num
  rw [kub, mul_pow, h]
  rcases lt_trichotomy y 0 with h1 | rfl | h1
  · simp [sign_neg h1, abs_of_neg h1]; ring
  · simp
  · simp [sign_pos h1, abs_of_pos h1]

/-- ∛(t³) = t.
pomozno -/
theorem kub_od (t : ℝ) : kub (t ^ 3) = t := by
  have h := kub_kub (t ^ 3)
  exact (Odd.strictMono_pow (by decide : Odd 3)).injective h

/-- Kubični koren je zvezen.
pomozno -/
theorem kub_zv : Continuous kub := by
  have hm : StrictMono (fun t : ℝ => t ^ 3) := Odd.strictMono_pow (by decide)
  let e : ℝ ≃o ℝ := hm.orderIsoOfSurjective _ fun y => ⟨kub y, kub_kub y⟩
  have : kub = e.symm := by
    ext y
    rw [eq_comm, OrderIso.symm_apply_eq]
    exact (kub_kub y).symm
  rw [this]; exact e.symm.continuous

/-- Odvod kubičnega korena zunaj 0.
pomozno -/
theorem kub_odv {y : ℝ} (hy : y ≠ 0) : HasDerivAt kub (1 / (3 * kub y ^ 2)) y := by
  have h0 : kub y ≠ 0 := fun h => hy (by rw [← kub_kub y, h]; norm_num)
  have h := (hasDerivAt_pow 3 (kub y)).of_local_left_inverse (f := fun t : ℝ => t ^ 3) (g := kub) (a := y)
    kub_zv.continuousAt (by simpa using h0) (Eventually.of_forall kub_kub)
  refine h.congr_deriv ?_
  norm_num

/-- Odvod 3∛(y²) = 3(∛y)² je 2/∛y za y ≠ 0; v 0 ne obstaja.
pomozno -/
theorem f_odv : (∀ y : ℝ, y ≠ 0 → HasDerivAt (fun y => 3 * kub y ^ 2) (2 / kub y) y) ∧
    ¬ DifferentiableAt ℝ (fun y => 3 * kub y ^ 2) 0 := by
  constructor
  · intro y hy
    have h0 : kub y ≠ 0 := fun h => hy (by rw [← kub_kub y, h]; norm_num)
    refine (((kub_odv hy).pow 2).const_mul 3).congr_deriv ?_
    field_simp
    norm_num
    ring
  · intro h
    have h1 : HasDerivAt (fun t : ℝ => 3 * t ^ 2) 0 0 := by
      have := (hasDerivAt_pow 2 (0 : ℝ)).const_mul 3
      simpa using this
    have h2 := h.hasDerivAt
    rw [hasDerivAt_iff_tendsto_slope_zero] at h2
    have h3 : Tendsto (fun t : ℝ => t ^ 3) (𝓝[≠] 0) (𝓝[≠] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have : Tendsto (fun t : ℝ => t ^ 3) (𝓝 0) (𝓝 0) := by
          simpa using (continuous_pow 3).tendsto (0 : ℝ)
        exact this.mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with t ht using pow_ne_zero 3 ht
    have h4 := h2.comp h3
    have h5 : Tendsto (fun t : ℝ => t) (𝓝[≠] 0) (𝓝 0) := nhdsWithin_le_nhds
    have h6 := h4.mul h5
    have h7 : Tendsto (fun _ : ℝ => (3 : ℝ)) (𝓝[≠] 0) (𝓝 0) := by
      have h8 := h6.congr' (f₂ := fun _ : ℝ => (3 : ℝ)) (by
        filter_upwards [self_mem_nhdsWithin] with t ht
        have ht' : t ≠ 0 := ht
        have k0 : kub 0 = 0 := by simp [kub]
        simp only [Function.comp, zero_add, kub_od, k0, smul_eq_mul]
        field_simp
        ring)
      simp at h8
    exact absurd (tendsto_nhds_unique h7 tendsto_const_nhds) (by norm_num)

/-- ∛(y²) = (∛y)²: zapis 3∛(y²) iz lekcije.
pomozno -/
theorem kub_sq (y : ℝ) : kub (y ^ 2) = kub y ^ 2 := by
  have : (kub y ^ 2) ^ 3 = y ^ 2 := by rw [← pow_mul, mul_comm, pow_mul, kub_kub]
  rw [← this, kub_od]

/-- x³ in 0 rešita enačbo.
pomozno -/
theorem dve_resitvi : JeResitev (fun _ v => 3 * kub (v ^ 2)) univ (fun _ => 0) ∧
    JeResitev (fun _ v => 3 * kub (v ^ 2)) univ (fun x => x ^ 3) := by
  refine ⟨fun x _ => ?_, fun x _ => ?_⟩
  · exact (hasDerivAt_const x (0 : ℝ)).congr_deriv (by simp [kub])
  · refine (hasDerivAt_pow 3 x).congr_deriv ?_
    simp only [kub_sq, kub_od]; norm_num

/-- Protiprimer: y' = 3y^(2/3), y(0) = 0 ima dve rešitvi; f je zvezna, ∂f/∂y = 2/∛y pri y = 0 ne obstaja.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#protiprimer
besedilo: »$y' = 3y^{2/3}$, $y(0) = 0$ rešita $y \equiv 0$ in $y = x^3$, ker je $f = 3y^{2/3}$ sicer zvezna, $\frac{\partial f}{\partial y} = 2y^{-1/3}$ pa pri $y = 0$ ne obstaja.« -/
theorem protiprimer : (JeResitev (fun _ v => 3 * kub (v ^ 2)) univ (fun _ => 0) ∧
    JeResitev (fun _ v => 3 * kub (v ^ 2)) univ (fun x => x ^ 3) ∧ (0 : ℝ) ^ 3 = 0) ∧
    Continuous (fun v => 3 * kub (v ^ 2)) ∧ (∀ v : ℝ, v ≠ 0 → HasDerivAt (fun v => 3 * kub (v ^ 2)) (2 / kub v) v) ∧
    ¬ DifferentiableAt ℝ (fun v => 3 * kub (v ^ 2)) 0 := by
  refine ⟨⟨dve_resitvi.1, dve_resitvi.2, by norm_num⟩, ?_, ?_⟩
  · exact (kub_zv.comp (continuous_pow 2)).const_mul 3
  · simp only [kub_sq]; exact f_odv

example := protiprimer.2.2.1 1 one_ne_zero

/-! ## Primer 1: razpad snovi A -/

/-- Formula: rešitev c₀e^(−kt) in razpolovni čas (k > 0, c₀ > 0).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p1-formula
besedilo: »rešitev $c(t) = c_0 e^{-kt}$. Razpolovni čas: $t_{1/2} = \frac{\ln 2}{k}$.« -/
theorem p1_formula {k c₀ : ℝ} (hk : 0 < k) (hc : 0 < c₀) (c : ℝ → ℝ) :
    ((JeResitev (fun _ v => -k * v) univ c ∧ c 0 = c₀) ↔ c = fun t => c₀ * exp (-k * t)) ∧
      ∀ t, c₀ * exp (-k * t) = c₀ / 2 ↔ t = log 2 / k :=
  ⟨rast_z (-k) c₀ c, fun t => by rw [eq_comm]; exact (razpolovni_cas hk c₀ hc t).2⟩

example := p1_formula one_pos one_pos (fun _ => 0)

/-- Korak 1: pri pozitivni koncentraciji je c' = −kc natanko tedaj, ko je ln c = −kt + C.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p1-korak1
besedilo: »Ločimo spremenljivki: $\frac{dc}{c} = -k\, dt$, integriramo: $\ln c = -kt + C$ (koncentracija je pozitivna).« -/
theorem p1_korak1 (k : ℝ) (c : ℝ → ℝ) (hc : ∀ t, 0 < c t) (hd : Differentiable ℝ c) :
    JeResitev (fun _ v => -k * v) univ c ↔ ∃ C, ∀ t, log (c t) = -k * t + C := by
  have h := locitev (f := fun _ => -k) (g := fun v => v) (F := fun t => -k * t) (G := log) (y := c) (J := Ioi 0)
    isOpen_univ isPreconnected_univ (fun v hv => ne_of_gt hv)
    (fun x _ => ((hasDerivAt_id' x).const_mul (-k)).congr_deriv (by ring))
    (fun v hv => ((hasDerivAt_log (ne_of_gt hv)).congr_deriv (by simp)).hasDerivWithinAt)
    (fun x _ => hd x) (fun x _ => hc x)
  simpa using h

example := p1_korak1 1 (fun _ => 1) (fun _ => one_pos) (differentiable_const 1)

/-- Korak 2: C = ln c₀ in c(t) = c₀e^(−kt).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p1-korak2
besedilo: »Iz $c(0) = c_0$ sledi $C = \ln c_0$, torej $c(t) = c_0 e^{-kt}$.« -/
theorem p1_korak2 (k c₀ C : ℝ) (hc₀ : 0 < c₀) (c : ℝ → ℝ) (hc : ∀ t, 0 < c t) (h : ∀ t, log (c t) = -k * t + C)
    (h0 : c 0 = c₀) : C = log c₀ ∧ ∀ t, c t = c₀ * exp (-k * t) := by
  have hC : C = log c₀ := by rw [← h0, h 0]; ring
  refine ⟨hC, fun t => ?_⟩
  rw [(log_ie (hc t)).1 (h t), hC, exp_add, exp_log hc₀, mul_comm]

example := p1_korak2 0 1 0 one_pos (fun _ => 1) (fun _ => one_pos) (by simp) rfl

/-- Korak 3.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p1-korak3
besedilo: »Eksponent: $kt = 0{,}0250\,\mathrm{min^{-1}} \cdot 40\,\mathrm{min} = 1{,}00$« -/
theorem p1_korak3 : (0.0250 : ℝ) * 40 = 1.00 := by norm_num

/-- Korak 4: 0,80·e⁻¹ ≈ 0,80·0,3679 ≈ 0,294.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p1-korak4
besedilo: »$c(40\,\mathrm{min}) = 0{,}80\,\mathrm{mol/L} \cdot e^{-1} = 0{,}80 \cdot 0{,}3679\,\mathrm{mol/L} = 0{,}294\,\mathrm{mol/L}$.« -/
theorem p1_korak4 : 0.80 * exp (-0.0250 * 40) = 0.80 * exp (-1) ∧ |exp (-1) - 0.3679| < 0.00005 ∧
    |0.80 * exp (-1) - 0.294| < 0.0005 := by
  have h1 := exp_neg_one_gt_d9
  have h2 := exp_neg_one_lt_d9
  exact ⟨by norm_num, meja (by linarith) (by linarith), meja (by linarith) (by linarith)⟩

/-- Korak 5: razpolovni čas 27,7.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p1-korak5
besedilo: »Razpolovni čas: $t_{1/2} = \frac{\ln 2}{0{,}0250\,\mathrm{min^{-1}}} = \frac{0{,}6931}{0{,}0250}\,\mathrm{min} = 27{,}7\,\mathrm{min}$.« -/
theorem p1_korak5 : |log 2 - 0.6931| < 0.00005 ∧ |log 2 / 0.0250 - 27.7| < 0.05 := by
  have h1 := log_two_gt_d9
  have h2 := log_two_lt_d9
  have h3 : log 2 / 0.0250 = 40 * log 2 := by ring
  rw [h3]
  exact ⟨meja (by linarith) (by linarith), meja (by linarith) (by linarith)⟩

/-- Korak 6: 40 je med enim in dvema razpolovnima časoma, 0,294 je med 0,40 in 0,20.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p1-korak6
besedilo: »Preizkus: $40\,\mathrm{min}$ je med enim in dvema razpolovnima časoma, zato mora biti koncentracija med $0{,}40\,\mathrm{mol/L}$ in $0{,}20\,\mathrm{mol/L}$; $0{,}294\,\mathrm{mol/L}$ se s tem ujema.« -/
theorem p1_korak6 : log 2 / 0.0250 < 40 ∧ 40 < 2 * (log 2 / 0.0250) ∧ (0.80 : ℝ) / 2 = 0.40 ∧ (0.40 : ℝ) / 2 = 0.20 ∧
    0.20 < 0.80 * exp (-1) ∧ 0.80 * exp (-1) < 0.40 ∧ (0.20 : ℝ) < 0.294 ∧ (0.294 : ℝ) < 0.40 := by
  have h1 := log_two_gt_d9
  have h2 := log_two_lt_d9
  have h3 := exp_neg_one_gt_d9
  have h4 := exp_neg_one_lt_d9
  have h5 : log 2 / 0.0250 = 40 * log 2 := by ring
  rw [h5]
  refine ⟨by linarith, by linarith, by norm_num, by norm_num, by linarith, by linarith, by norm_num, by norm_num⟩

/-! ## Primer 2: y' = 2x(1 + y²) -/

/-- Tabelni integral 1/(1+y²).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p2-formula
besedilo: »Tabelni integral: $\int \frac{dy}{1 + y^2} = \arctan y + C$.« -/
theorem p2_formula (y : ℝ) : HasDerivAt arctan (1 / (1 + y ^ 2)) y := hasDerivAt_arctan y

/-- Korak 1.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p2-korak1
besedilo: »Desna stran je produkt $f(x) = 2x$ in $g(y) = 1 + y^2$. Ker je $1 + y^2 > 0$, konstantnih rešitev ni.« -/
theorem p2_korak1 : (∀ x y : ℝ, 2 * x * (1 + y ^ 2) = (fun x => 2 * x) x * (fun y => 1 + y ^ 2) y) ∧
    (∀ y : ℝ, 0 < 1 + y ^ 2) ∧ ¬ ∃ c : ℝ, JeResitev (fun x v => 2 * x * (1 + v ^ 2)) univ (fun _ => c) := by
  refine ⟨fun _ _ => rfl, fun y => by positivity, ?_⟩
  rintro ⟨c, h⟩
  have := (h 1 (mem_univ _)).unique (hasDerivAt_const _ _)
  nlinarith [sq_nonneg c]

/-- Koraka 2 in 3: rešitev zadošča arctan y = x² + C.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p2-korak3
besedilo: »Integriramo (levo tabelni integral, desno $\int 2x\,dx = x^2$): $\arctan y = x^2 + C$.« -/
theorem p2_korak3 {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (y : ℝ → ℝ) (hy : ∀ x ∈ I, DifferentiableAt ℝ y x) :
    (JeResitev (fun x v => 2 * x * (1 + v ^ 2)) I y ↔ ∃ C, ∀ x ∈ I, arctan (y x) = x ^ 2 + C) ∧
      ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := by
  have h2 : ∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 2) (2 * x) x := fun x =>
    (hasDerivAt_pow 2 x).congr_deriv (by norm_num)
  exact ⟨locitev (f := fun x => 2 * x) (g := fun v => 1 + v ^ 2) (J := univ) hI hc (fun v _ => by positivity) (fun x _ => h2 x)
    (fun v _ => (hasDerivAt_arctan v).hasDerivWithinAt) hy (fun _ _ => mem_univ _), h2⟩

example := p2_korak3 isOpen_univ isPreconnected_univ (fun _ => 0) (fun _ _ => differentiableAt_const _)

/-- Korak 4: C = π/4.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p2-korak4
besedilo: »Začetni pogoj: $\arctan 1 = 0 + C$, torej $C = \frac{\pi}{4}$.« -/
theorem p2_korak4 (C : ℝ) : arctan 1 = 0 + C ↔ C = π / 4 := by rw [arctan_one, zero_add, eq_comm]

/-- Korak 5: izrazimo y.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p2-korak5
besedilo: »$y = \tan\left(x^2 + \frac{\pi}{4}\right)$. To je dovoljeno, dokler je $x^2 + \frac{\pi}{4} < \frac{\pi}{2}$ (zaloga vrednosti arkus tangensa je $(-\frac{\pi}{2}, \frac{\pi}{2})$).« -/
theorem p2_korak5 (x y : ℝ) : (arctan y = x ^ 2 + π / 4 ↔ y = tan (x ^ 2 + π / 4) ∧ x ^ 2 + π / 4 < π / 2) ∧
    range arctan = Ioo (-(π / 2)) (π / 2) := by
  refine ⟨⟨fun h => ⟨by rw [← h, tan_arctan], h ▸ arctan_lt_pi_div_two y⟩, ?_⟩, range_arctan⟩
  rintro ⟨rfl, h⟩
  exact arctan_tan (by nlinarith [sq_nonneg x, pi_pos]) h

/-- Pogoj x² < π/4.
pomozno -/
theorem p2_pogoj (x : ℝ) : x ^ 2 < π / 4 ↔ |x| < √π / 2 := by
  have e : π / 4 = (√π / 2) ^ 2 := by rw [div_pow, sq_sqrt pi_pos.le]; norm_num
  rw [e, sq_lt_sq, abs_of_nonneg (by positivity : 0 ≤ √π / 2)]

/-- Korak 6: |x| < √π/2 ≈ 0,886.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p2-korak6
besedilo: »Pogoj $x^2 < \frac{\pi}{4}$ da $|x| < \frac{\sqrt{\pi}}{2} \approx 0{,}886$.« -/
theorem p2_korak6 (x : ℝ) : (x ^ 2 < π / 4 ↔ |x| < √π / 2) ∧ |√π / 2 - 0.886| < 0.0005 := by
  refine ⟨p2_pogoj x, ?_⟩
  have h1 : 1.771 < √π := by rw [lt_sqrt (by norm_num)]; linarith [pi_gt_d4]
  have h2 : √π < 1.773 := by rw [sqrt_lt' (by norm_num)]; linarith [pi_lt_d4]
  exact meja (by linarith) (by linarith)

/-- Korak 7: preizkus.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p2-korak7
besedilo: »Preizkus: $y' = \frac{2x}{\cos^2(x^2 + \pi/4)} = 2x\left(1 + \tan^2(x^2 + \tfrac{\pi}{4})\right) = 2x(1 + y^2)$, $y(0) = \tan\frac{\pi}{4} = 1$.« -/
theorem p2_korak7 {x : ℝ} (hx : |x| < √π / 2) :
    HasDerivAt (fun x => tan (x ^ 2 + π / 4)) (2 * x / cos (x ^ 2 + π / 4) ^ 2) x ∧
      2 * x / cos (x ^ 2 + π / 4) ^ 2 = 2 * x * (1 + tan (x ^ 2 + π / 4) ^ 2) ∧ tan (0 ^ 2 + π / 4) = 1 := by
  have h := (p2_pogoj x).2 hx
  have hc : cos (x ^ 2 + π / 4) ≠ 0 :=
    (cos_pos_of_mem_Ioo ⟨by nlinarith [sq_nonneg x, pi_pos], by linarith⟩).ne'
  refine ⟨?_, ?_, by simp⟩
  · refine ((hasDerivAt_tan hc).comp x ((hasDerivAt_pow 2 x).add_const (π / 4))).congr_deriv ?_
    norm_num; field_simp
  · have e := one_add_tan_sq_mul_cos_sq_eq_one hc
    generalize cos (x ^ 2 + π / 4) = c at hc e ⊢
    generalize tan (x ^ 2 + π / 4) = T at e ⊢
    rw [div_eq_iff (pow_ne_zero 2 hc)]
    linear_combination (-2 * x) * e

example := p2_korak7 (x := 0) (by simp [pi_pos])

/-- Korak 8: rešitev, največji interval in obnašanje na robu.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p2-odgovor
besedilo: »Odgovor: $y = \tan\left(x^2 + \frac{\pi}{4}\right)$ na intervalu $\left(-\frac{\sqrt{\pi}}{2}, \frac{\sqrt{\pi}}{2}\right)$; na robu intervala rešitev narašča čez vse meje.« -/
theorem p2_odgovor : (∀ (I : Set ℝ) (y : ℝ → ℝ), IsOpen I → IsPreconnected I → 0 ∈ I →
    ((JeResitev (fun x v => 2 * x * (1 + v ^ 2)) I y ∧ y 0 = 1) ↔
      I ⊆ Ioo (-(√π / 2)) (√π / 2) ∧ ∀ x ∈ I, y x = tan (x ^ 2 + π / 4))) ∧
    Tendsto (fun x => tan (x ^ 2 + π / 4)) (𝓝[<] (√π / 2)) atTop ∧
    Tendsto (fun x => tan (x ^ 2 + π / 4)) (𝓝[>] (-(√π / 2))) atTop := by
  have hr : (√π / 2) ^ 2 + π / 4 = π / 2 := by rw [div_pow, sq_sqrt pi_pos.le]; ring
  have hp : 0 < √π / 2 := by positivity
  refine ⟨fun I y hI hc h0 => ?_, ?_, ?_⟩
  · constructor
    · rintro ⟨h, hy0⟩
      obtain ⟨C, hC⟩ := (p2_korak3 hI hc y (fun x hx => (h x hx).differentiableAt)).1.1 h
      have hC4 : C = π / 4 := (p2_korak4 C).1 (by rw [← hy0, hC 0 h0]; ring)
      subst hC4
      have k := fun x hx => (p2_korak5 x (y x)).1.1 (hC x hx)
      refine ⟨fun x hx => abs_lt.1 ((p2_pogoj x).1 (by linarith [(k x hx).2])), fun x hx => (k x hx).1⟩
    · rintro ⟨hs, h⟩
      refine ⟨fun x hx => ?_, by rw [h 0 h0]; simp⟩
      have k := p2_korak7 (abs_lt.2 (hs hx))
      have e : y =ᶠ[𝓝 x] fun x => tan (x ^ 2 + π / 4) := by
        filter_upwards [hI.mem_nhds hx] with t ht using h t ht
      refine (k.1.congr_of_eventuallyEq e).congr_deriv ?_
      rw [h x hx]; exact k.2.1
  · refine tendsto_tan_pi_div_two.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)
    · have : ContinuousAt (fun x : ℝ => x ^ 2 + π / 4) (√π / 2) := by fun_prop
      have := this.tendsto
      simp only [hr] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [Ioo_mem_nhdsLT hp] with x hx
      have := (p2_pogoj x).2 (abs_lt.2 ⟨by linarith [hx.1], hx.2⟩)
      simp only [mem_Iio]; linarith
  · refine tendsto_tan_pi_div_two.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)
    · have : ContinuousAt (fun x : ℝ => x ^ 2 + π / 4) (-(√π / 2)) := by fun_prop
      have := this.tendsto
      simp only [neg_sq, hr] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [Ioo_mem_nhdsGT (neg_neg_of_pos hp)] with x hx
      have := (p2_pogoj x).2 (abs_lt.2 ⟨hx.1, by linarith [hx.2]⟩)
      simp only [mem_Iio]; linarith

example := p2_odgovor.1 {x | -1 < x ∧ x < 1} (fun _ => 0) isOpen_Ioo isPreconnected_Ioo (by constructor <;> norm_num)

/-! ## Primer 3: mešanje -/

/-- Korak 1.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak1
besedilo: »Prostornina: $V(t) = 100 + (4 - 2)t = 100 + 2t$ (v litrih, $t$ v minutah).« -/
theorem p3_korak1 (t : ℝ) : 100 + (4 - 2) * t = 100 + 2 * t := by ring

/-- Korak 2: dotok in odtok.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak2
besedilo: »Dotok soli: $0{,}2\,\mathrm{kg/L} \cdot 4\,\mathrm{L/min} = 0{,}8\,\mathrm{kg/min}$. Odtok soli: koncentracija v posodi krat pretok, $\frac{m}{100 + 2t} \cdot 2 = \frac{m}{50 + t}$.« -/
theorem p3_korak2 (m : ℝ) {t : ℝ} (ht : 0 ≤ t) : (0.2 : ℝ) * 4 = 0.8 ∧ m / (100 + 2 * t) * 2 = m / (50 + t) := by
  refine ⟨by norm_num, ?_⟩
  have : 50 + t ≠ 0 := by linarith
  have h2 : 100 + 2 * t ≠ 0 := by linarith
  field_simp; ring

example := p3_korak2 1 (t := 0) le_rfl

/-- Korak 3: linearna oblika.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak3
besedilo: »Enačba: $m' = 0{,}8 - \frac{m}{50 + t}$, torej $m' + \frac{1}{50 + t}\, m = 0{,}8$. Je linearna s $p(t) = \frac{1}{50 + t}$.« -/
theorem p3_korak3 (m' m t : ℝ) : m' = 0.8 - m / (50 + t) ↔ m' + 1 / (50 + t) * m = 0.8 := by
  rw [one_div, ← div_eq_inv_mul, eq_sub_iff_add_eq]

/-- Korak 4: integrirajoči množitelj 50 + t.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak4
besedilo: »Integrirajoči množitelj (ker je $\int \frac{dt}{50 + t} = \ln(50 + t)$): $\mu = e^{\ln(50 + t)} = 50 + t$.« -/
theorem p3_korak4 {t : ℝ} (ht : 0 ≤ t) :
    HasDerivAt (fun t => log (50 + t)) (1 / (50 + t)) t ∧ exp (log (50 + t)) = 50 + t :=
  ⟨((hasDerivAt_id' t).const_add 50).log (by linarith), exp_log (by linarith)⟩

example := p3_korak4 (t := 0) le_rfl

/-- Splošna rešitev mešanja za t > −50.
pomozno -/
theorem p3_s (m : ℝ → ℝ) : JeResitev (fun t v => 0.8 - v / (50 + t)) (Ioi (-50)) m ↔
    ∃ C, ∀ t ∈ Ioi (-50 : ℝ), (50 + t) * m t = 0.4 * (50 + t) ^ 2 + C := by
  have h0 : ∀ t ∈ Ioi (-50 : ℝ), 0 < 50 + t := fun t ht => by have : -50 < t := ht; linarith
  have h := lin_I (I := Ioi (-50 : ℝ)) isOpen_Ioi isPreconnected_Ioi (y := m) (p := fun t => 1 / (50 + t)) (q := fun _ => 0.8)
    (P := fun t => log (50 + t)) (Q := fun t => 0.4 * (50 + t) ^ 2)
    (fun t ht => ((hasDerivAt_id' t).const_add 50).log (h0 t ht).ne')
    (fun t ht => ((((hasDerivAt_id' t).const_add 50).pow 2).const_mul 0.4).congr_deriv (by
      rw [exp_log (h0 t ht)]; norm_num; ring))
  have e : (fun t v : ℝ => 0.8 - v / (50 + t)) = fun t v => (fun _ => 0.8) t - (fun t => 1 / (50 + t)) t * v := by
    ext t v; ring
  rw [e, h]
  refine exists_congr fun C => forall₂_congr fun t ht => ?_
  rw [exp_neg, exp_log (h0 t ht), ← div_eq_inv_mul, eq_div_iff (h0 t ht).ne', mul_comm]

/-- Korak 5: ((50 + t)m)' = 0,8(50 + t) in integral.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak5
besedilo: »$\big((50 + t)\, m\big)' = 0{,}8\,(50 + t)$, integriramo: $(50 + t)\, m = 0{,}4\,(50 + t)^2 + C$.« -/
theorem p3_korak5 (m : ℝ → ℝ) : (JeResitev (fun t v => 0.8 - v / (50 + t)) (Ioi (-50)) m ↔
    ∃ C, ∀ t ∈ Ioi (-50 : ℝ), (50 + t) * m t = 0.4 * (50 + t) ^ 2 + C) ∧
    (JeResitev (fun t v => 0.8 - v / (50 + t)) (Ioi (-50)) m →
      ∀ t ∈ Ioi (-50 : ℝ), HasDerivAt (fun t => (50 + t) * m t) (0.8 * (50 + t)) t) := by
  refine ⟨p3_s m, fun h t ht => ?_⟩
  have h0 : 50 + t ≠ 0 := by have : -50 < t := ht; linarith
  refine (((hasDerivAt_id' t).const_add 50).mul (h t ht)).congr_deriv ?_
  field_simp; ring

example := (p3_korak5 (fun t => 0.4 * (50 + t))).2 ((p3_s _).2 ⟨0, fun t _ => by ring⟩)

/-- Korak 6: C = −750.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak6
besedilo: »Začetni pogoj $m(0) = 5$: $50 \cdot 5 = 0{,}4 \cdot 2500 + C$, $250 = 1000 + C$, $C = -750$.« -/
theorem p3_korak6 (C : ℝ) : (50 * 5 = 0.4 * 2500 + C ↔ 250 = 1000 + C) ∧ (250 = 1000 + C ↔ C = -750) :=
  ⟨by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Rešitev začetnega problema mešanja.
pomozno -/
theorem p3_z (m : ℝ → ℝ) : (JeResitev (fun t v => 0.8 - v / (50 + t)) (Ioi (-50)) m ∧ m 0 = 5) ↔
    ∀ t ∈ Ioi (-50 : ℝ), m t = 0.4 * (50 + t) - 750 / (50 + t) := by
  have h0 : ∀ t ∈ Ioi (-50 : ℝ), 50 + t ≠ 0 := fun t ht => by have : -50 < t := ht; linarith
  have h50 : (0 : ℝ) ∈ Ioi (-50 : ℝ) := by norm_num
  rw [p3_s]
  constructor
  · rintro ⟨⟨C, h⟩, hm⟩ t ht
    have hC := h 0 h50
    rw [hm] at hC
    have e := h t ht
    have := h0 t ht
    field_simp
    linarith
  · intro h
    refine ⟨⟨-750, fun t ht => ?_⟩, by rw [h 0 h50]; norm_num⟩
    have := h0 t ht
    rw [h t ht]; field_simp; ring

/-- Korak 7: m(t) = 0,4(50 + t) − 750/(50 + t).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak7
besedilo: »Rešitev: $m(t) = 0{,}4\,(50 + t) - \frac{750}{50 + t}$.« -/
theorem p3_korak7 (m : ℝ → ℝ) : (JeResitev (fun t v => 0.8 - v / (50 + t)) (Ioi (-50)) m ∧ m 0 = 5) ↔
    ∀ t ∈ Ioi (-50 : ℝ), m t = 0.4 * (50 + t) - 750 / (50 + t) := p3_z m

example := (p3_korak7 (fun t => 0.4 * (50 + t) - 750 / (50 + t))).2 (fun _ _ => rfl)

/-- Korak 8: m(25) = 20, V = 150, γ = 0,133.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak8
besedilo: »Pri $t = 25$: $m = 0{,}4 \cdot 75 - \frac{750}{75} = 30 - 10 = 20\,\mathrm{kg}$. Prostornina je $V = 150\,\mathrm{L}$, koncentracija $\gamma = \frac{20\,\mathrm{kg}}{150\,\mathrm{L}} = 0{,}133\,\mathrm{kg/L}$.« -/
theorem p3_korak8 : (0.4 : ℝ) * (50 + 25) - 750 / (50 + 25) = 0.4 * 75 - 750 / 75 ∧ (0.4 : ℝ) * 75 - 750 / 75 = 30 - 10 ∧
    (30 : ℝ) - 10 = 20 ∧ (100 : ℝ) + 2 * 25 = 150 ∧ |(20 : ℝ) / 150 - 0.133| < 0.0005 :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, meja (by norm_num) (by norm_num)⟩

/-- Korak 9: koncentracija kot funkcija časa.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak9
besedilo: »Koncentracija kot funkcija časa (delimo z $V = 2(50 + t)$): $\gamma(t) = \frac{m(t)}{V(t)} = 0{,}2 - \frac{375}{(50 + t)^2}$ v $\mathrm{kg/L}$. Preizkus: $\gamma(0) = 0{,}2 - 0{,}15 = 0{,}05$ in $\gamma(25) = 0{,}2 - 0{,}0667 = 0{,}133$.« -/
theorem p3_korak9 : (∀ t : ℝ, 0 ≤ t → 100 + 2 * t = 2 * (50 + t) ∧
    (0.4 * (50 + t) - 750 / (50 + t)) / (100 + 2 * t) = 0.2 - 375 / (50 + t) ^ 2) ∧
    (0.2 : ℝ) - 375 / (50 + 0) ^ 2 = 0.2 - 0.15 ∧ (0.2 : ℝ) - 0.15 = 0.05 ∧ |(375 : ℝ) / (50 + 25) ^ 2 - 0.0667| < 0.00005 ∧
    |0.2 - (375 : ℝ) / (50 + 25) ^ 2 - 0.133| < 0.0005 := by
  refine ⟨fun t ht => ⟨by ring, ?_⟩, by norm_num, by norm_num, meja (by norm_num) (by norm_num), meja (by norm_num) (by norm_num)⟩
  have h1 : 50 + t ≠ 0 := by linarith
  have h2 : 100 + 2 * t ≠ 0 := by linarith
  field_simp; ring

example := p3_korak9.1 0 le_rfl

/-- Korak 12: γ strogo narašča od 0,05 proti 0,2, vrednosti 0,2 pa ne doseže.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak12
besedilo: »$\gamma$ narašča od $0{,}05\,\mathrm{kg/L}$ proti $0{,}2\,\mathrm{kg/L}$ (koncentraciji dotoka), a je ne doseže.« -/
theorem p3_korak12 : (0.2 : ℝ) - 375 / (50 + 0) ^ 2 = 0.05 ∧ StrictMonoOn (fun t : ℝ => 0.2 - 375 / (50 + t) ^ 2) (Ici 0) ∧
    Tendsto (fun t : ℝ => 0.2 - 375 / (50 + t) ^ 2) atTop (𝓝 0.2) ∧ ∀ t : ℝ, 0 ≤ t → 0.2 - 375 / (50 + t) ^ 2 < 0.2 := by
  refine ⟨by norm_num, fun s hs t ht h => ?_, ?_, fun t ht => sub_lt_self _ (by positivity)⟩
  · have hs' : 0 < 50 + s := by linarith [mem_Ici.1 hs]
    exact sub_lt_sub_left (div_lt_div_of_pos_left (by norm_num) (by positivity) (by gcongr)) _
  · have h : Tendsto (fun t : ℝ => (50 + t) ^ 2) atTop atTop :=
      (tendsto_pow_atTop two_ne_zero).comp (tendsto_atTop_add_const_left _ _ tendsto_id)
    simpa using (h.const_div_atTop 375).const_sub 0.2

example := p3_korak12.2.2.2 0 le_rfl

/-- Korak 10: γ = 0,1 pri t = √3750 − 50 ≈ 11,2.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak10
besedilo: »Pogoj $\gamma = 0{,}1$: $\frac{375}{(50 + t)^2} = 0{,}1$; $(50 + t)^2 = 3750$; $50 + t = 61{,}24$ (negativni koren odpade, ker je $50 + t > 0$), torej $t^* = 11{,}2\,\mathrm{min}$.« -/
theorem p3_korak10 {t : ℝ} (ht : 0 < 50 + t) : (0.2 - 375 / (50 + t) ^ 2 = 0.1 ↔ 375 / (50 + t) ^ 2 = 0.1) ∧
    (375 / (50 + t) ^ 2 = 0.1 ↔ (50 + t) ^ 2 = 3750) ∧ ((50 + t) ^ 2 = 3750 ↔ 50 + t = √3750) ∧ |√3750 - 61.24| < 0.005 ∧
    |(√3750 - 50) - 11.2| < 0.05 := by
  have h1 : 61.235 < √3750 := by rw [lt_sqrt (by norm_num)]; norm_num
  have h2 : √3750 < 61.245 := by rw [sqrt_lt' (by norm_num)]; norm_num
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_, ?_, meja (by linarith) (by linarith), meja (by linarith) (by linarith)⟩
  · rw [div_eq_iff (by positivity)]
    constructor <;> intro h <;> linarith
  · rw [eq_comm (b := √3750), sqrt_eq_iff_mul_self_eq (by norm_num) ht.le, sq, eq_comm]

example := p3_korak10 (t := 0) (by norm_num)

/-- Korak 11: posoda je polna pri t = 50.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p3-korak11
besedilo: »Posoda je polna, ko je $100 + 2t = 200$, torej pri $t = 50\,\mathrm{min}$. Model velja do tedaj, zato sta $t = 25\,\mathrm{min}$ in $t^* = 11{,}2\,\mathrm{min}$ v njegovem območju.« -/
theorem p3_korak11 : (∀ t : ℝ, 100 + 2 * t = 200 ↔ t = 50) ∧ (25 : ℝ) ∈ Icc (0 : ℝ) 50 ∧ (11.2 : ℝ) ∈ Icc (0 : ℝ) 50 :=
  ⟨fun t => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-! ## Primer 4: ohlajanje -/

/-- Formula: (e^(kt) T)' = e^(kt)·kTₒ natanko tedaj, ko je T' + kT = kTₒ.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p4-formula
besedilo: »Linearna enačba $T' + kT = kT_\mathrm{o}$ z integrirajočim množiteljem $\mu = e^{kt}$: $(\mu T)' = \mu\, k T_\mathrm{o}$.« -/
theorem p4_formula {k To T' t : ℝ} {T : ℝ → ℝ} (hT : HasDerivAt T T' t) :
    (HasDerivAt (fun t => exp (k * t) * T t) (exp (k * t) * (k * To)) t ↔ T' + k * T t = k * To) := by
  have h : HasDerivAt (fun t => exp (k * t) * T t) (exp (k * t) * (T' + k * T t)) t :=
    ((hexp k t).mul hT).congr_deriv (by ring)
  constructor
  · intro h2; exact mul_left_cancel₀ (exp_pos _).ne' (h.unique h2)
  · intro h2; rw [← h2]; exact h

example := p4_formula (k := 1) (To := 0) (hasDerivAt_id' (0 : ℝ))

/-- Korak 1.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p4-korak1
besedilo: »Enačbo zapišemo v obliki $T' + kT = kT_\mathrm{o}$« -/
theorem p4_korak1 (k To T T' : ℝ) : T' = -k * (T - To) ↔ T' + k * T = k * To :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Korak 2.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p4-korak2
besedilo: »Množitelj $\mu = e^{kt}$, ker je $\int k\, dt = kt$; tedaj je $(e^{kt}T)' = kT_\mathrm{o}\, e^{kt}$.« -/
theorem p4_korak2 {k To T' t : ℝ} {T : ℝ → ℝ} (hT : HasDerivAt T T' t) (h : T' + k * T t = k * To) :
    HasDerivAt (fun t => k * t) k t ∧ HasDerivAt (fun t => exp (k * t) * T t) (k * To * exp (k * t)) t :=
  ⟨((hasDerivAt_id' t).const_mul k).congr_deriv (by ring), ((p4_formula hT).2 h).congr_deriv (by ring)⟩

example := p4_korak2 (k := 1) (To := 0) (hasDerivAt_const (0 : ℝ) (0 : ℝ)) (by norm_num)

/-- Korak 3.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p4-korak3
besedilo: »Integriramo: $e^{kt}T = T_\mathrm{o}\, e^{kt} + C$, torej $T(t) = T_\mathrm{o} + Ce^{-kt}$.« -/
theorem p4_korak3 (k To : ℝ) (T : ℝ → ℝ) : (JeResitev (fun _ v => -k * (v - To)) univ T ↔
    ∃ C, ∀ t, exp (k * t) * T t = To * exp (k * t) + C) ∧
    ∀ C t : ℝ, exp (k * t) * T t = To * exp (k * t) + C ↔ T t = To + C * exp (-k * t) := by
  have e : ∀ C t : ℝ, exp (k * t) * T t = To * exp (k * t) + C ↔ T t = To + C * exp (-k * t) := by
    intro C t
    have := exp_pos (k * t)
    rw [neg_mul, exp_neg]
    field_simp
  refine ⟨?_, e⟩
  simp only [e]
  constructor
  · intro h
    exact ⟨T 0 - To, fun t => congrFun ((newton_z k To (T 0) T).1 ⟨h, rfl⟩) t⟩
  · rintro ⟨C, h⟩
    refine ((newton_z k To (To + C) T).2 (funext fun t => ?_)).1
    rw [h t]; ring

/-- Korak 4: C = 80, T(20) = 39,4.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#p4-korak4
besedilo: »Iz $T(0) = 90$ dobimo $90 = 10 + C$, torej $C = 80$. Eksponent je $kt = 0{,}05 \cdot 20 = 1$, zato $T(20) = 10 + 80\,e^{-1} = 10 + 29{,}4 = 39{,}4\,^\circ\mathrm{C}$« -/
theorem p4_korak4 : (∀ C : ℝ, 90 = 10 + C ↔ C = 80) ∧ (0.05 : ℝ) * 20 = 1 ∧
    (∀ T : ℝ → ℝ, JeResitev (fun _ v => -0.05 * (v - 10)) univ T ∧ T 0 = 90 → T 20 = 10 + 80 * exp (-1)) ∧
    |80 * exp (-1) - 29.4| < 0.05 ∧ |10 + 80 * exp (-1) - 39.4| < 0.05 := by
  have h1 := exp_neg_one_gt_d9
  have h2 := exp_neg_one_lt_d9
  refine ⟨fun C => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, fun T h => ?_,
    meja (by linarith) (by linarith), meja (by linarith) (by linarith)⟩
  rw [(newton_z 0.05 10 90 T).1 h]
  norm_num

example := p4_korak4.2.2.1 _ ((newton_z 0.05 10 90 _).2 rfl)

/-! ## Pogoste napake -/

/-- e^(x²/2) + C ni rešitev enačbe y' = xy za C ≠ 0; Ke^(x²/2) je.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#napaka-konstanta
besedilo: »$y = e^{x^2/2} + C$. To ni rešitev. Konstanto dodamo takoj po integriranju, $\ln|y| = \frac{x^2}{2} + C$, in jo pri izražanju nosimo s seboj: $y = Ke^{x^2/2}$.« -/
theorem napaka_konstanta : (∀ C : ℝ, C ≠ 0 → ¬ JeResitev (fun x v => x * v) univ (fun x => exp (x ^ 2 / 2) + C)) ∧
    ∀ K : ℝ, JeResitev (fun x v => x * v) univ (fun x => K * exp (x ^ 2 / 2)) := by
  constructor
  · intro C hC h
    have h1 : HasDerivAt (fun x : ℝ => exp (x ^ 2 / 2) + C) (1 * exp (1 ^ 2 / 2)) 1 :=
      ((((hasDerivAt_pow 2 (1 : ℝ)).div_const 2).exp).add_const C).congr_deriv (by norm_num)
    have := (h 1 (mem_univ _)).unique h1
    apply hC; linarith
  · intro K; exact (primer_xy _).1.2 ⟨K, fun _ => rfl⟩

example := napaka_konstanta.1 1 one_ne_zero

/-- y' = y(1 − y) ima konstantni rešitvi 0 in 1.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#napaka-konstantne
besedilo: »Pri $y' = y(1 - y)$ sta $y = 0$ in $y = 1$ rešitvi« -/
theorem napaka_konstantne : JeResitev (fun _ v => v * (1 - v)) univ (fun _ => 0) ∧
    JeResitev (fun _ v => v * (1 - v)) univ (fun _ => 1) :=
  ⟨fun x _ => (hasDerivAt_const x (0 : ℝ)).congr_deriv (by norm_num),
    fun x _ => (hasDerivAt_const x (1 : ℝ)).congr_deriv (by norm_num)⟩

/-- x + y ni produkt funkcije x in funkcije y.
pomozno -/
theorem ni_produkt : ¬ ∃ f g : ℝ → ℝ, ∀ x y : ℝ, x + y = f x * g y := by
  rintro ⟨f, g, h⟩
  have a := h 0 0
  have b := h 0 1
  have c := h 1 0
  have d := h 1 1
  have : (f 0 * g 0) * (f 1 * g 1) = (f 0 * g 1) * (f 1 * g 0) := by ring
  rw [← a, ← b, ← c, ← d] at this
  norm_num at this

/-- Enačba y' = x + y ni ločljiva, je pa linearna.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#napaka-nelocljiva
besedilo: »Enačba $y' = x + y$ ni ločljiva, ker $x + y$ ni produkt funkcije $x$ in funkcije $y$. Je pa linearna: $y' - y = x$.« -/
theorem napaka_nelocljiva : (¬ ∃ f g : ℝ → ℝ, ∀ x y : ℝ, x + y = f x * g y) ∧
    ∀ y' x y : ℝ, y' = x + y ↔ y' - y = x := ⟨ni_produkt, fun _ _ _ => sub_eq_iff_eq_add.symm⟩

/-- Pri y' − 3y = 1 je množitelj e^(−3x), ne e^(3x).
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#napaka-predznak
besedilo: »Pri $y' - 3y = 1$ je $p = -3$ in $\mu = e^{-3x}$, ne $e^{3x}$.« -/
theorem napaka_predznak : (∀ y' y : ℝ, y' - 3 * y = 1 ↔ y' + (-3) * y = 1) ∧
    (∀ x : ℝ, HasDerivAt (fun x => exp (-3 * x)) (-3 * exp (-3 * x)) x) ∧
    ¬ HasDerivAt (fun x => exp (3 * x)) (-3 * exp (3 * 0)) 0 := by
  refine ⟨fun _ _ => by rw [neg_mul, sub_eq_add_neg], hexp (-3), fun h => ?_⟩
  have := h.unique (hexp 3 0)
  norm_num at this

/-! ## Povzetek -/

/-- Povzetek: ločljiva enačba.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#povzetek-locljiva
besedilo: »**Ločljiva** enačba $y' = f(x)g(y)$: konstantne rešitve iz $g(y) = 0$, sicer $\int \frac{dy}{g(y)} = \int f(x)\, dx + C$.« -/
theorem povzetek_locljiva {f g F G y : ℝ → ℝ} {I J : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I)
    (hg : ∀ v ∈ J, g v ≠ 0) (hF : ∀ x ∈ I, HasDerivAt F (f x) x) (hG : ∀ v ∈ J, HasDerivWithinAt G (1 / g v) J v)
    (hy : ∀ x ∈ I, DifferentiableAt ℝ y x) (hJ : ∀ x ∈ I, y x ∈ J) :
    (∀ c, g c = 0 → JeResitev (fun x v => f x * g v) I (fun _ => c)) ∧
      (JeResitev (fun x v => f x * g v) I y ↔ ∃ C, ∀ x ∈ I, G (y x) = F x + C) :=
  ⟨fun _ h => konstantna_resitev f g I h, locitev hI hc hg hF hG hy hJ⟩

example := povzetek_locljiva (f := fun _ => 1) (g := fun v => v) (F := fun x => x) (G := log) (y := exp)
  (I := univ) (J := Ioi 0) isOpen_univ isPreconnected_univ (fun _ h => ne_of_gt h) (fun x _ => hasDerivAt_id' x)
  (fun v hv => ((hasDerivAt_log (ne_of_gt hv)).congr_deriv (by simp)).hasDerivWithinAt) (fun _ _ => differentiableAt_exp)
  (fun x _ => exp_pos x)
example := (povzetek_locljiva (f := fun _ => 1) (g := fun v => v) (F := fun x => x) (G := log) (y := exp)
  (I := univ) (J := Ioi 0) isOpen_univ isPreconnected_univ (fun _ h => ne_of_gt h) (fun x _ => hasDerivAt_id' x)
  (fun v hv => ((hasDerivAt_log (ne_of_gt hv)).congr_deriv (by simp)).hasDerivWithinAt) (fun _ _ => differentiableAt_exp)
  (fun x _ => exp_pos x)).1 0 rfl

/-- Povzetek: linearna enačba, množitelj in zgradba.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#povzetek-linearna
besedilo: »**Linearna** enačba $y' + py = q$: množitelj $\mu = e^{\int p\, dx}$, $(\mu y)' = \mu q$; zgradba $y = y_h + y_p$.« -/
theorem povzetek_linearna {I : Set ℝ} {p q P yp y : ℝ → ℝ} (hP : ∀ x ∈ I, HasDerivAt P (p x) x)
    (hyp : JeResitev (fun x v => q x - p x * v) I yp) (hy : JeResitev (fun x v => q x - p x * v) I y) :
    (∀ x ∈ I, HasDerivAt (fun x => exp (P x) * y x) (exp (P x) * q x) x) ∧
      ∃ yh : ℝ → ℝ, JeResitev (fun x v => -p x * v) I yh ∧ ∀ x ∈ I, y x = yh x + yp x := by
  refine ⟨fun x hx => (((hP x hx).exp).mul (hy x hx)).congr_deriv (by ring), fun x => y x - yp x, fun x hx =>
    ((hy x hx).sub (hyp x hx)).congr_deriv (by ring), fun x _ => by ring⟩

example := povzetek_linearna (I := univ) (p := fun _ => 0) (q := fun _ => 1) (P := fun _ => 0)
  (yp := fun x => x) (y := fun x => x) (fun x _ => hasDerivAt_const x _)
  (fun x _ => (hasDerivAt_id' x).congr_deriv (by norm_num)) (fun x _ => (hasDerivAt_id' x).congr_deriv (by norm_num))

/-- Povzetek: rast in razpad.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#povzetek-rast
besedilo: »$N' = kN$, $N = N_0 e^{kt}$; $t_{1/2} = \frac{\ln 2}{\lambda}$, $t_2 = \frac{\ln 2}{k}$« -/
theorem povzetek_rast {k l N₀ : ℝ} (hk : 0 < k) (hl : 0 < l) (hN : 0 < N₀) (N : ℝ → ℝ) :
    ((JeResitev (fun _ v => k * v) univ N ∧ N 0 = N₀) ↔ N = fun t => N₀ * exp (k * t)) ∧
      (∀ t, N₀ / 2 = N₀ * exp (-l * t) ↔ t = log 2 / l) ∧ ∀ t, N₀ * exp (k * t) = 2 * N₀ ↔ t = log 2 / k :=
  ⟨rast_z k N₀ N, fun t => (razpolovni_cas hl N₀ hN t).2, (podvojitveni_cas hk hN).2⟩

example := povzetek_rast one_pos one_pos one_pos (fun _ => 0)

/-! ## Za izpit, naloga 1: kvasovke -/

/-- Korak 1.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n1-korak1
besedilo: »Rešitev logistične enačbe: $X(t) = \frac{K}{1 + (K/X_0 - 1)e^{-rt}} = \frac{9{,}0}{1 + 8e^{-rt}}$, ker je $\frac{K}{X_0} - 1 = 8$.« -/
theorem n1_korak1 (r : ℝ) (X : ℝ → ℝ) : (9.0 : ℝ) / 1.0 - 1 = 8 ∧
    ((JeResitev (fun _ v => r * v * (1 - v / 9.0)) univ X ∧ X 0 = 1.0) ↔ X = fun t => 9.0 / (1 + 8 * exp (-r * t))) := by
  have e : (9.0 : ℝ) / 1.0 - 1 = 8 := by norm_num
  refine ⟨e, ?_⟩
  rw [logisticna_z r (by norm_num) (by norm_num) X, e]

/-- e^(−(ln 2)·t) za naravni t in splošno.
pomozno -/
theorem exp_ln {a : ℝ} (ha : 0 < a) (t : ℝ) : exp (-log 2 * t) = a⁻¹ ↔ t = log a / log 2 := by
  have h2 : 0 < log 2 := log_pos (by norm_num)
  rw [eq_comm, ← log_ie (by positivity), log_inv, eq_div_iff h2.ne']
  constructor <;> intro h <;> linarith

/-- Korak 2: r = ln 2.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n1-korak2
besedilo: »Iz $X(2) = 3{,}0$: $1 + 8e^{-2r} = 3$, $e^{-2r} = \frac{1}{4}$, torej $r = \frac{\ln 4}{2} = \ln 2 = 0{,}693\,\mathrm{h^{-1}}$.« -/
theorem n1_korak2 (r : ℝ) : (9.0 / (1 + 8 * exp (-r * 2)) = 3.0 ↔ 1 + 8 * exp (-2 * r) = 3) ∧
    (1 + 8 * exp (-2 * r) = 3 ↔ exp (-2 * r) = 1 / 4) ∧ (exp (-2 * r) = 1 / 4 ↔ r = log 4 / 2) ∧ log 4 / 2 = log 2 ∧
    |log 2 - 0.693| < 0.0005 := by
  have h4 : log 4 = 2 * log 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow]; norm_num
  have e : -r * 2 = -2 * r := by ring
  have hE := exp_pos (-2 * r)
  refine ⟨?_, ⟨fun h => by linarith, fun h => by linarith⟩, ?_, by rw [h4]; ring,
    meja (by linarith [log_two_gt_d9]) (by linarith [log_two_lt_d9])⟩
  · rw [e, div_eq_iff (by positivity)]
    constructor <;> intro h <;> linarith
  · rw [eq_comm, ← log_ie (by norm_num), one_div, log_inv]
    constructor <;> intro h <;> linarith

/-- Korak 3: 90 % nosilnosti.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n1-korak3
besedilo: »$90\,\%$ nosilnosti je $8{,}1\,\mathrm{g/L}$: $1 + 8e^{-rt} = \frac{9{,}0}{8{,}1} = \frac{10}{9}$, zato $e^{-rt} = \frac{1}{72}$.« -/
theorem n1_korak3 (E : ℝ) : (0.9 : ℝ) * 9.0 = 8.1 ∧ (9.0 : ℝ) / 8.1 = 10 / 9 ∧ (0 < E → (9.0 / (1 + 8 * E) = 8.1 ↔ 1 + 8 * E = 9.0 / 8.1)) ∧
    (1 + 8 * E = 10 / 9 ↔ E = 1 / 72) := by
  refine ⟨by norm_num, by norm_num, fun h => ?_, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [div_eq_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := (n1_korak3 1).2.2.1 one_pos

set_option exponentiation.threshold 1000 in
/-- Meje za ln 72.
pomozno -/
theorem ln72 : 327 * log 2 < 53 * log 72 ∧ 100 * log 72 < 617 * log 2 := by
  constructor
  · exact_mod_cast log_pot (a := 2) (b := 72) (m := 327) (n := 53) (by norm_num) (by norm_num)
  · exact_mod_cast log_pot (a := 72) (b := 2) (m := 100) (n := 617) (by norm_num) (by norm_num)

/-- Korak 4: t = ln 72/ln 2 ≈ 6,17.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n1-korak4
besedilo: »$t = \frac{\ln 72}{\ln 2} = \frac{4{,}277}{0{,}693}\,\mathrm{h} = 6{,}17\,\mathrm{h}$.« -/
theorem n1_korak4 : (∀ t : ℝ, exp (-log 2 * t) = 1 / 72 ↔ t = log 72 / log 2) ∧ |log 72 - 4.277| < 0.0005 ∧
    |log 72 / log 2 - 6.17| < 0.005 := by
  obtain ⟨h1, h2⟩ := ln72
  have a := log_two_gt_d9
  have b := log_two_lt_d9
  have h0 : 0 < log 2 := by linarith
  refine ⟨fun t => by rw [one_div]; exact exp_ln (by norm_num) t, meja (by linarith) (by linarith), meja ?_ ?_⟩
  · rw [lt_div_iff₀ h0]; linarith
  · rw [div_lt_iff₀ h0]; linarith

/-- Korak 5: največja hitrost pri X = 4,5.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n1-korak5
besedilo: »Hitrost $rX(1 - X/K)$ je največja pri $X = \frac{K}{2} = 4{,}5\,\mathrm{g/L}$ (teme parabole z ničlama $0$ in $K$).« -/
theorem n1_korak5 {r : ℝ} (hr : 0 < r) (X : ℝ) : r * X * (1 - X / 9.0) ≤ r * 4.5 * (1 - 4.5 / 9.0) ∧
    (r * X * (1 - X / 9.0) = r * 4.5 * (1 - 4.5 / 9.0) ↔ X = 4.5) ∧ (9.0 : ℝ) / 2 = 4.5 ∧
    (r * X * (1 - X / 9.0) = 0 ↔ X = 0 ∨ X = 9.0) := by
  obtain ⟨a, b, c⟩ := najvecja_hitrost hr (by norm_num : (0 : ℝ) < 9.0) X
  have e : r * 4.5 * (1 - 4.5 / 9.0) = r * 9.0 / 4 := by norm_num; ring
  have e2 : (9.0 : ℝ) / 2 = 4.5 := by norm_num
  rw [e]
  exact ⟨b, by rw [c, e2], e2, a⟩

example := n1_korak5 one_pos 1

/-- ln 8/ln 2 = 3.
pomozno -/
theorem ln8 : log 8 / log 2 = 3 := by
  rw [show (8 : ℝ) = 2 ^ 3 by norm_num, log_pow]
  have : log 2 ≠ 0 := (log_pos (by norm_num)).ne'
  field_simp; norm_num

/-- Korak 6: trenutek največje hitrosti.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n1-korak6
besedilo: »Trenutek: $1 + 8e^{-rt} = 2$, $e^{-rt} = \frac{1}{8}$, $t = \frac{\ln 8}{\ln 2} = 3{,}0\,\mathrm{h}$.« -/
theorem n1_korak6 (t : ℝ) : (1 + 8 * exp (-log 2 * t) = 2 ↔ exp (-log 2 * t) = 1 / 8) ∧
    (exp (-log 2 * t) = 1 / 8 ↔ t = log 8 / log 2) ∧ log 8 / log 2 = 3.0 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by rw [one_div]; exact exp_ln (by norm_num) t, by rw [ln8]; norm_num⟩

/-- Korak 7: največja hitrost 1,56.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n1-korak7
besedilo: »Največja hitrost: $\frac{rK}{4} = \frac{0{,}693 \cdot 9{,}0}{4} = 1{,}56\,\mathrm{g/(L\,h)}$.« -/
theorem n1_korak7 : |log 2 * 9.0 / 4 - 1.56| < 0.005 ∧ |(0.693 : ℝ) * 9.0 / 4 - 1.56| < 0.005 :=
  ⟨meja (by linarith [log_two_gt_d9]) (by linarith [log_two_lt_d9]), meja (by norm_num) (by norm_num)⟩

/-- Odgovor naloge 1.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n1-odgovor
besedilo: »Odgovor: $r = \ln 2 = 0{,}693\,\mathrm{h^{-1}}$; $90\,\%$ nosilnosti je doseženih po $6{,}17\,\mathrm{h}$; najhitreje raste po $3{,}0\,\mathrm{h}$, s hitrostjo $1{,}56\,\mathrm{g/(L\,h)}$.« -/
theorem n1_odgovor (X : ℝ → ℝ) (r : ℝ) (h : JeResitev (fun _ v => r * v * (1 - v / 9.0)) univ X ∧ X 0 = 1.0) (h2 : X 2 = 3.0) :
    r = log 2 ∧ |r - 0.693| < 0.0005 ∧ (∀ t, X t = 0.9 * 9.0 ↔ t = log 72 / log 2) ∧ |log 72 / log 2 - 6.17| < 0.005 ∧
      X 3 = 4.5 ∧ (∀ t, r * X t * (1 - X t / 9.0) ≤ r * X 3 * (1 - X 3 / 9.0)) ∧ |r * X 3 * (1 - X 3 / 9.0) - 1.56| < 0.005 := by
  have hX := (n1_korak1 r X).2.1 h
  obtain ⟨a1, a2, a3, a4, a5⟩ := n1_korak2 r
  have hr : r = log 2 := by
    rw [← a4]; exact a3.1 (a2.1 (a1.1 (by rw [← h2, hX])))
  subst hr
  have h0 : 0 < log 2 := log_pos (by norm_num)
  have h3 : X 3 = 4.5 := by
    have := (n1_korak6 3).2.1.2 ln8.symm
    rw [hX]; simp only [this]; norm_num
  refine ⟨rfl, a5, fun t => ?_, n1_korak4.2.2, h3, fun t => by rw [h3]; exact (n1_korak5 h0 _).1, ?_⟩
  · rw [← n1_korak4.1 t, hX]
    have := n1_korak3 (exp (-log 2 * t))
    rw [this.1]
    simp only
    rw [this.2.2.1 (exp_pos _), this.2.1, this.2.2.2]
  · rw [h3]
    have e : log 2 * 4.5 * (1 - 4.5 / 9.0) = log 2 * 9.0 / 4 := by norm_num; ring
    rw [e]; exact n1_korak7.1

example := n1_odgovor _ (log 2) ((n1_korak1 (log 2) _).2.2 rfl) (by
  have e : exp (-log 2 * 2) = (4 : ℝ)⁻¹ := (exp_ln (by norm_num) 2).2 (by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, log_pow, mul_div_assoc, div_self (log_pos (by norm_num)).ne']; norm_num)
  simp only [e]; norm_num)

/-! ## Za izpit, naloga 2 -/

/-- Korak 1: izrek z vsemi pogoji.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n2-korak1
besedilo: »Izrek: naj bosta $f$ in $\frac{\partial f}{\partial y}$ zvezni na pravokotniku $R = [x_0 - a, x_0 + a] \times [y_0 - b, y_0 + b]$; potem obstaja $h > 0$, da ima začetni problem na $[x_0 - h, x_0 + h]$ natanko eno rešitev.« -/
theorem n2_korak1 {f fy : ℝ → ℝ → ℝ} {x₀ y₀ a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hcf : ContinuousOn (Function.uncurry f) (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b)))
    (hd : ∀ x ∈ Icc (x₀ - a) (x₀ + a), ∀ y ∈ Icc (y₀ - b) (y₀ + b),
      HasDerivWithinAt (f x) (fy x y) (Icc (y₀ - b) (y₀ + b)) y)
    (hcd : ContinuousOn (Function.uncurry fy) (Icc (x₀ - a) (x₀ + a) ×ˢ Icc (y₀ - b) (y₀ + b))) :
    ∃ h > 0, ∃ y : ℝ → ℝ, (y x₀ = y₀ ∧ ∀ x ∈ Icc (x₀ - h) (x₀ + h), y x ∈ Icc (y₀ - b) (y₀ + b) ∧
        HasDerivWithinAt y (f x (y x)) (Icc (x₀ - h) (x₀ + h)) x) ∧
      ∀ z : ℝ → ℝ, (z x₀ = y₀ ∧ ∀ x ∈ Icc (x₀ - h) (x₀ + h), z x ∈ Icc (y₀ - b) (y₀ + b) ∧
        HasDerivWithinAt z (f x (z x)) (Icc (x₀ - h) (x₀ + h)) x) → EqOn z y (Icc (x₀ - h) (x₀ + h)) :=
  picard_z ha hb hcf hd hcd

example := n2_korak1 (f := fun _ _ => 1) (fy := fun _ _ => 0) (x₀ := 0) (y₀ := 0) (a := 1) (b := 1) one_pos one_pos
  continuousOn_const (fun _ _ _ _ => hasDerivWithinAt_const _ _ _) continuousOn_const

/-- Korak 2: f je zvezna na ravnini, ∂f/∂y obstaja natanko za y ≠ 0.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n2-korak2
besedilo: »Tu je $f(x, y) = 3\sqrt[3]{y^2}$ zvezna na vsej ravnini, $\frac{\partial f}{\partial y} = 2y^{-1/3}$ pa obstaja le za $y \neq 0$.« -/
theorem n2_korak2 : Continuous (fun z : ℝ × ℝ => 3 * kub (z.2 ^ 2)) ∧
    (∀ y : ℝ, y ≠ 0 → HasDerivAt (fun v => 3 * kub (v ^ 2)) (2 / kub y) y) ∧
    ∀ y : ℝ, DifferentiableAt ℝ (fun v => 3 * kub (v ^ 2)) y ↔ y ≠ 0 := by
  have h : ∀ y : ℝ, y ≠ 0 → HasDerivAt (fun v => 3 * kub (v ^ 2)) (2 / kub y) y := protiprimer.2.2.1
  refine ⟨(kub_zv.comp (continuous_snd.pow 2)).const_mul 3, h, fun y => ⟨?_, fun hy => (h y hy).differentiableAt⟩⟩
  rintro hd rfl
  exact protiprimer.2.2.2 hd

example := n2_korak2.2.1 1 one_ne_zero

/-- Korak 3 (a): vsak pravokotnik okoli (0, 0) vsebuje točke z y = 0, kjer ∂f/∂y ne obstaja.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n2-korak3
besedilo: »(a) Vsak pravokotnik okoli $(0, 0)$ vsebuje točke z $y = 0$, kjer $\frac{\partial f}{\partial y}$ ne obstaja, zato pogoji izreka niso izpolnjeni« -/
theorem n2_korak3 {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    ∃ z ∈ Icc (0 - a) (0 + a) ×ˢ Icc (0 - b) (0 + b), z.2 = 0 ∧ ¬ DifferentiableAt ℝ (fun v => 3 * kub (v ^ 2)) z.2 :=
  ⟨(0, 0), ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩, rfl, protiprimer.2.2.2⟩

example := n2_korak3 one_pos one_pos

/-- Korak 4: rešitvi 0 in x³.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n2-korak4
besedilo: »Rešitvi: $y \equiv 0$, ker je $y' = 0 = 3 \cdot 0^{2/3}$, in $y = x^3$, ker je $y' = 3x^2 = 3(x^3)^{2/3}$; obe zadoščata $y(0) = 0$.« -/
theorem n2_korak4 : JeResitev (fun _ v => 3 * kub (v ^ 2)) univ (fun _ => 0) ∧ (0 : ℝ) = 3 * kub (0 ^ 2) ∧
    JeResitev (fun _ v => 3 * kub (v ^ 2)) univ (fun x => x ^ 3) ∧
    (∀ x : ℝ, HasDerivAt (fun x : ℝ => x ^ 3) (3 * x ^ 2) x ∧ 3 * x ^ 2 = 3 * kub ((x ^ 3) ^ 2)) ∧
    (fun _ : ℝ => (0 : ℝ)) 0 = 0 ∧ (fun x : ℝ => x ^ 3) 0 = 0 := by
  refine ⟨dve_resitvi.1, by simp [kub], dve_resitvi.2, fun x => ⟨(hasDerivAt_pow 3 x).congr_deriv (by norm_num), ?_⟩, rfl, by norm_num⟩
  rw [kub_sq, kub_od]

/-- Korak 5 (b): na [0,5; 1,5]² je y > 0, f in 2y^(−1/3) sta zvezni.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n2-korak5
besedilo: »(b) Na pravokotniku $[0{,}5;\ 1{,}5] \times [0{,}5;\ 1{,}5]$ je $y > 0$, zato sta $f$ in $2y^{-1/3}$ zvezni: izrek velja.« -/
theorem n2_korak5 : (∀ z ∈ Icc (0.5 : ℝ) 1.5 ×ˢ Icc (0.5 : ℝ) 1.5, 0 < z.2) ∧
    ContinuousOn (fun z : ℝ × ℝ => 3 * kub (z.2 ^ 2)) (Icc (0.5 : ℝ) 1.5 ×ˢ Icc (0.5 : ℝ) 1.5) ∧
    ContinuousOn (fun z : ℝ × ℝ => 2 / kub z.2) (Icc (0.5 : ℝ) 1.5 ×ˢ Icc (0.5 : ℝ) 1.5) := by
  have h : ∀ z ∈ Icc (0.5 : ℝ) 1.5 ×ˢ Icc (0.5 : ℝ) 1.5, 0 < z.2 := fun z hz => by
    have := hz.2.1; norm_num at this ⊢; linarith
  refine ⟨h, n2_korak2.1.continuousOn, ?_⟩
  refine continuousOn_const.div (kub_zv.comp continuous_snd).continuousOn fun z hz h0 => ?_
  have h1 := kub_kub z.2
  rw [h0] at h1
  have := h z hz
  norm_num at h1
  linarith

example := n2_korak5.1 (1, 1) (by constructor <;> constructor <;> norm_num)

/-- Pozitivne rešitve enačbe y' = 3y^(2/3) na intervalu.
pomozno -/
theorem n2_poz {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (y : ℝ → ℝ) (hy : ∀ x ∈ I, 0 < y x)
    (hd : ∀ x ∈ I, DifferentiableAt ℝ y x) :
    JeResitev (fun _ v => 3 * kub (v ^ 2)) I y ↔ ∃ C, ∀ x ∈ I, kub (y x) = x + C := by
  have k0 : ∀ v ∈ Ioi (0 : ℝ), kub v ≠ 0 := fun v hv h => (ne_of_gt hv) (by rw [← kub_kub v, h]; norm_num)
  have := locitev (f := fun _ => 1) (g := fun v => 3 * kub (v ^ 2)) (F := fun x => x) (G := kub) (y := y) (J := Ioi 0) hI hc
    (fun v hv => by rw [kub_sq]; have := k0 v hv; positivity) (fun x _ => hasDerivAt_id' x)
    (fun v hv => by rw [kub_sq]; exact (kub_odv (ne_of_gt hv)).hasDerivWithinAt) hd hy
  simpa using this

/-- Korak 6: ∛y = x + C, iz y(1) = 1 je C = 0.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n2-korak6
besedilo: »Ločimo spremenljivki: $\int \frac{dy}{3y^{2/3}} = \int dx$, $y^{1/3} = x + C$; iz $y(1) = 1$ je $C = 0$.« -/
theorem n2_korak6 {I : Set ℝ} (hI : IsOpen I) (hc : IsPreconnected I) (y : ℝ → ℝ) (hy : ∀ x ∈ I, 0 < y x)
    (hd : ∀ x ∈ I, DifferentiableAt ℝ y x) :
    (JeResitev (fun _ v => 3 * kub (v ^ 2)) I y ↔ ∃ C, ∀ x ∈ I, kub (y x) = x + C) ∧
      ∀ C : ℝ, kub 1 = 1 + C ↔ C = 0 := by
  refine ⟨n2_poz hI hc y hy hd, fun C => ?_⟩
  have : kub 1 = 1 := by simpa using kub_od 1
  rw [this]; constructor <;> intro h <;> linarith

example := n2_korak6 isOpen_univ isPreconnected_univ (fun _ => 1) (fun _ _ => one_pos) (fun _ _ => differentiableAt_const _)

/-- Odgovor: (a) dve različni rešitvi; (b) na intervalu okoli 1, kjer je y > 0, je edina rešitev x³.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#n2-odgovor
besedilo: »Odgovor: pri (a) pogoj izreka ni izpolnjen in problem ima vsaj dve rešitvi; pri (b) je blizu $x = 1$ edina rešitev $y = x^3$.« -/
theorem n2_odgovor : (¬ DifferentiableAt ℝ (fun v => 3 * kub (v ^ 2)) 0 ∧
      ∃ y z : ℝ → ℝ, y ≠ z ∧ (JeResitev (fun _ v => 3 * kub (v ^ 2)) univ y ∧ y 0 = 0) ∧
        (JeResitev (fun _ v => 3 * kub (v ^ 2)) univ z ∧ z 0 = 0)) ∧
    ∃ h > 0, (∃ y, JeResitev (fun _ v => 3 * kub (v ^ 2)) (Ioo (1 - h) (1 + h)) y ∧ y 1 = 1 ∧
        ∀ x ∈ Ioo (1 - h) (1 + h), 0 < y x) ∧
      ∀ y : ℝ → ℝ, JeResitev (fun _ v => 3 * kub (v ^ 2)) (Ioo (1 - h) (1 + h)) y → y 1 = 1 →
        ∀ x ∈ Ioo (1 - h) (1 + h), y x = x ^ 3 := by
  refine ⟨⟨protiprimer.2.2.2, fun _ => 0, fun x => x ^ 3, fun h => ?_, ⟨dve_resitvi.1, rfl⟩, dve_resitvi.2, by norm_num⟩, 1, one_pos,
    ⟨fun x => x ^ 3, fun x _ => dve_resitvi.2 x (mem_univ _), by norm_num, fun x hx => ?_⟩, ?_⟩
  · have := congrFun h 1; norm_num at this
  · have : 0 < x := by have := hx.1; linarith
    positivity
  · intro y hy h1 x hx
    have hy0 : ∀ t ∈ Ioo (1 - 1 : ℝ) (1 + 1), HasDerivAt y (3 * kub (y t ^ 2)) t := hy
    -- monotonost: y' ≥ 0
    have hmono : MonotoneOn y (Ioo (1 - 1 : ℝ) (1 + 1)) := by
      refine monotoneOn_of_deriv_nonneg (convex_Ioo _ _) (fun t ht => (hy0 t ht).continuousAt.continuousWithinAt)
        (fun t ht => ?_) (fun t ht => ?_)
      · rw [interior_Ioo] at ht; exact (hy0 t ht).differentiableAt.differentiableWithinAt
      · rw [interior_Ioo] at ht; rw [(hy0 t ht).deriv, kub_sq]; positivity
    -- na vsakem intervalu okoli 1, kjer je y > 0, je y = x³
    have key : ∀ a ∈ Ico (0 : ℝ) 1, (∀ t ∈ Ioo a 2, 0 < y t) → ∀ t ∈ Ioo a 2, y t = t ^ 3 := by
      intro a ha hp t ht
      have hs : Ioo a 2 ⊆ Ioo (1 - 1 : ℝ) (1 + 1) := fun s hs => ⟨by linarith [hs.1, ha.1], by linarith [hs.2]⟩
      obtain ⟨C, hC⟩ := (n2_poz isOpen_Ioo isPreconnected_Ioo y hp fun s hs' => (hy0 s (hs hs')).differentiableAt).1
        (fun s hs' => hy0 s (hs hs'))
      have hC0 : C = 0 := by
        have h2 := hC 1 ⟨ha.2, by norm_num⟩
        have : kub 1 = 1 := by simpa using kub_od 1
        rw [h1, this] at h2; linarith
      rw [← kub_kub (y t), hC t ht, hC0, add_zero]
    have hpos : ∀ t ∈ Ioo (0 : ℝ) 2, 0 < y t := by
      by_contra hcon
      push Not at hcon
      obtain ⟨s, hs, hys⟩ := hcon
      have hs1 : s < 1 := by
        by_contra hle
        have := hmono (by norm_num) (by constructor <;> linarith [hs.1, hs.2]) (not_lt.1 hle)
        linarith
      -- s₀ = sup ničelne množice
      let S := {t | t ∈ Icc s 1 ∧ y t ≤ 0}
      have hSc : IsCompact S := by
        have : ContinuousOn y (Icc s 1) := fun t ht =>
          (hy0 t ⟨by linarith [ht.1, hs.1], by linarith [ht.2]⟩).continuousAt.continuousWithinAt
        exact isCompact_Icc.of_isClosed_subset (this.preimage_isClosed_of_isClosed isClosed_Icc isClosed_Iic) fun t ht => ht.1
      obtain ⟨m, hm, hmax⟩ := hSc.exists_isGreatest ⟨s, ⟨le_rfl, hs1.le⟩, hys⟩
      have hm1 : m < 1 := lt_of_le_of_ne hm.1.2 fun h => by have := hm.2; rw [h, h1] at this; linarith
      have hm0 : 0 < m := lt_of_lt_of_le hs.1 hm.1.1
      have hk := key m ⟨hm0.le, hm1⟩ fun t ht => by
        by_contra hle
        rcases le_or_gt t 1 with ht1 | ht1
        · exact absurd (hmax ⟨⟨hm.1.1.trans ht.1.le, ht1⟩, not_lt.1 hle⟩) (not_le.2 ht.1)
        · have := hmono (by norm_num) (by constructor <;> linarith [ht.1, ht.2]) ht1.le
          linarith
      have hc1 : Tendsto y (𝓝[>] m) (𝓝 (y m)) :=
        (hy0 m ⟨by linarith, by linarith⟩).continuousAt.tendsto.mono_left nhdsWithin_le_nhds
      have hc2 : Tendsto y (𝓝[>] m) (𝓝 (m ^ 3)) := by
        refine (((continuous_pow 3).tendsto m).mono_left nhdsWithin_le_nhds).congr' ?_
        filter_upwards [Ioo_mem_nhdsGT (show m < 2 by linarith)] with t ht using (hk t ht).symm
      have := tendsto_nhds_unique hc1 hc2
      have h3 : 0 < m ^ 3 := by positivity
      linarith [hm.2]
    exact key 0 ⟨le_rfl, one_pos⟩ hpos x ⟨by linarith [hx.1], by linarith [hx.2]⟩

example := n2_odgovor.2.choose_spec.2.2 (fun x => x ^ 3) (fun x _ => dve_resitvi.2 x (mem_univ _)) (by norm_num)

/-! ## Drugače -/

/-- Rešitve enačbe y' = −y so Ce^(−x) in se približujejo osi x.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#slika-razpad
besedilo: »Pri $y' = -y$ so daljice nad osjo $x$ nagnjene navzdol, pod njo navzgor, zato se vse rešitve $y = Ce^{-x}$ približujejo osi $x$, ki je sama rešitev ($C = 0$)« -/
theorem slika_razpad : (∀ y : ℝ, 0 < y → -y < 0) ∧ (∀ y : ℝ, y < 0 → 0 < -y) ∧
    (∀ y : ℝ → ℝ, JeResitev (fun _ v => -1 * v) univ y ↔ ∃ C, ∀ x, y x = C * exp (-1 * x)) ∧
    (∀ C : ℝ, Tendsto (fun x => C * exp (-x)) atTop (𝓝 0)) ∧ JeResitev (fun _ v => -v) univ (fun _ => 0) := by
  refine ⟨fun y h => by linarith, fun y h => by linarith, rast_s (-1), fun C => ?_, fun x _ => by simpa using hasDerivAt_const x (0 : ℝ)⟩
  simpa using (tendsto_exp_neg_atTop_nhds_zero).const_mul C

example := slika_razpad.1 1 one_pos
example := slika_razpad.2.1 (-1) (by norm_num)

/-- Logistična enačba: krivulje med 0 in K ostanejo med njima in naraščajo.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#slika-logisticna
besedilo: »Pri logistični enačbi ležijo med vodoravnima rešitvama $N = 0$ in $N = K$ naraščajoče krivulje« -/
theorem slika_logisticna {r K N₀ : ℝ} (hr : 0 < r) (h0 : 0 < N₀) (h1 : N₀ < K) (N : ℝ → ℝ)
    (h : JeResitev (fun _ v => r * v * (1 - v / K)) univ N ∧ N 0 = N₀) :
    (∀ t, 0 < N t ∧ N t < K) ∧ StrictMono N := by
  have hN := (logisticna_z r h0 h1 N).1 h
  have hK : 0 < K := h0.trans h1
  have hA : 0 < K / N₀ - 1 := by rw [sub_pos, one_lt_div h0]; exact h1
  have hb : ∀ t, 0 < N t ∧ N t < K := fun t => by
    have : 0 < (K / N₀ - 1) * exp (-r * t) := by positivity
    rw [hN]
    exact ⟨by positivity, div_lt_self hK (by linarith)⟩
  refine ⟨hb, strictMono_of_deriv_pos fun t => ?_⟩
  rw [(h.1 t (mem_univ _)).deriv]
  have : N t / K < 1 := (div_lt_one hK).2 (hb t).2
  exact mul_pos (mul_pos hr (hb t).1) (by linarith)

example := slika_logisticna one_pos one_pos one_lt_two _ ((logisticna_z 1 one_pos one_lt_two _).2 rfl)

/-- ln c = ln c₀ − kt je premica z naklonom −k.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#red-reakcije
besedilo: »$\ln c = \ln c_0 - kt$, točke $(t, \ln c)$ pri reakciji prvega reda ležijo na premici z naklonom $-k$« -/
theorem red_reakcije {c₀ : ℝ} (hc : 0 < c₀) (k : ℝ) (c : ℝ → ℝ) (h : JeResitev (fun _ v => -k * v) univ c ∧ c 0 = c₀) (t : ℝ) :
    log (c t) = log c₀ - k * t ∧ HasDerivAt (fun t => log (c t)) (-k) t := by
  have h1 : ∀ t, log (c t) = log c₀ - k * t := fun t => by
    rw [(rast_z (-k) c₀ c).1 h]; simp only
    rw [log_mul hc.ne' (exp_pos _).ne', log_exp]; ring
  refine ⟨h1 t, ?_⟩
  simp only [h1]
  exact (((hasDerivAt_id' t).const_mul k).const_sub (log c₀)).congr_deriv (by ring)

example := red_reakcije one_pos 1 _ ((rast_z (-1) 1 _).2 rfl) 0

/-- Izpiranje reaktorja: c = c₀e^(−t/τ), τ = V/Q = 20, po 60 ostane e^(−3) ≈ 5 %.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#izpiranje
besedilo: »Bilanca $V\frac{dc}{dt} = -Qc$ da $c = c_0e^{-t/\tau}$ s časom zadrževanja $\tau = \frac{V}{Q}$. Pri $V = 2{,}0\,\mathrm{m^3}$ in $Q = 0{,}10\,\mathrm{m^3/min}$ je $\tau = 20\,\mathrm{min}$; po $60\,\mathrm{min}$ ostane $e^{-3} \approx 5\,\%$ začetne koncentracije.« -/
theorem izpiranje {V Q : ℝ} (hV : 0 < V) (hQ : 0 < Q) (c₀ : ℝ) (c : ℝ → ℝ) :
    ((∀ t, HasDerivAt c (deriv c t) t ∧ V * deriv c t = -Q * c t) ∧ c 0 = c₀ ↔ c = fun t => c₀ * exp (-t / (V / Q))) ∧
      (2.0 : ℝ) / 0.10 = 20 ∧ -(60 : ℝ) / 20 = -3 ∧ |exp (-3) - 0.05| < 0.005 := by
  refine ⟨?_, by norm_num, by norm_num, ?_⟩
  · have e : (∀ t, HasDerivAt c (deriv c t) t ∧ V * deriv c t = -Q * c t) ↔ JeResitev (fun _ v => -(Q / V) * v) univ c := by
      constructor
      · intro h t _
        refine (h t).1.congr_deriv ?_
        have := (h t).2
        field_simp; linarith
      · intro h t
        refine ⟨(h t (mem_univ _)).differentiableAt.hasDerivAt, ?_⟩
        rw [(h t (mem_univ _)).deriv]; field_simp
    rw [e, rast_z]
    have e2 : ∀ t, -(Q / V) * t = -t / (V / Q) := fun t => by field_simp
    simp only [e2]
  · have e : exp (-3) = exp (-1) ^ 3 := by rw [← exp_nat_mul]; norm_num
    have h1 : 0.367 < exp (-1) := by linarith [exp_neg_one_gt_d9]
    have h2 : exp (-1) < 0.368 := by linarith [exp_neg_one_lt_d9]
    have h3 : (0.367 : ℝ) ^ 3 < exp (-1) ^ 3 := by gcongr
    have h4 : exp (-1) ^ 3 < (0.368 : ℝ) ^ 3 := by gcongr
    rw [e]
    norm_num at h3 h4 ⊢
    exact meja (by linarith) (by linarith)

example := izpiranje one_pos one_pos 1 (fun _ => 0)

/-- Model ohlajanja vzorca.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#vzorec-model
besedilo: »**Model:** $\frac{dT}{dt} = -k(T - 20)$, torej $T(t) = 20 + 70\, e^{-kt}$.« -/
theorem vzorec_model (k : ℝ) (T : ℝ → ℝ) :
    (JeResitev (fun _ v => -k * (v - 20)) univ T ∧ T 0 = 90) ↔ T = fun t => 20 + 70 * exp (-k * t) := by
  rw [newton_z]; norm_num

set_option exponentiation.threshold 1000 in
/-- Meje za ln(7/5) in ln 3,5.
pomozno -/
theorem ln_meje : 0.33645 < log (7 / 5) ∧ log (7 / 5) < 0.33655 ∧ 1.25275 < log 3.5 ∧ log 3.5 < 1.25285 := by
  have a := log_two_gt_d9
  have b := log_two_lt_d9
  have h1 := log_pot (a := 2) (b := 7 / 5) (m := 133) (n := 274) (by norm_num) (by norm_num)
  have h2 := log_pot (a := 7 / 5) (b := 2) (m := 103) (n := 50) (by norm_num) (by norm_num)
  have h3 := log_pot (a := 2) (b := 3.5) (m := 197) (n := 109) (by norm_num) (by norm_num)
  have h4 := log_pot (a := 3.5) (b := 2) (m := 135) (n := 244) (by norm_num) (by norm_num)
  push_cast at h1 h2 h3 h4
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- Konstanta: k = ln(7/5)/5 ≈ 0,0673.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#vzorec-konstanta
besedilo: »**Konstanta:** $70 = 20 + 70e^{-5k}$, $e^{-5k} = \frac{5}{7}$, $k = \frac{1}{5}\ln\frac{7}{5} = \frac{0{,}3365}{5} = 0{,}0673\,\mathrm{min^{-1}}$.« -/
theorem vzorec_konstanta (k : ℝ) : (70 = 20 + 70 * exp (-5 * k) ↔ exp (-5 * k) = 5 / 7) ∧
    (exp (-5 * k) = 5 / 7 ↔ k = 1 / 5 * log (7 / 5)) ∧ |log (7 / 5) - 0.3365| ≤ 0.00005 ∧ |1 / 5 * log (7 / 5) - 0.0673| < 0.00005 := by
  obtain ⟨a, b, -, -⟩ := ln_meje
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_, (meja (by linarith) (by linarith)).le, meja (by linarith) (by linarith)⟩
  rw [eq_comm, ← log_ie (by norm_num), show (5 / 7 : ℝ) = (7 / 5)⁻¹ by norm_num, log_inv]
  constructor <;> intro h <;> linarith

/-- Pogoj: t = ln 3,5/k ≈ 18,6.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#vzorec-pogoj
besedilo: »**Pogoj:** $40 = 20 + 70e^{-kt}$, $e^{-kt} = \frac{2}{7}$, $t = \frac{\ln 3{,}5}{k} = \frac{1{,}2528}{0{,}0673}\,\mathrm{min} = 18{,}6\,\mathrm{min}$.« -/
theorem vzorec_pogoj {k : ℝ} (hk : 0 < k) (t : ℝ) : (40 = 20 + 70 * exp (-k * t) ↔ exp (-k * t) = 2 / 7) ∧
    (exp (-k * t) = 2 / 7 ↔ t = log 3.5 / k) ∧ |log 3.5 - 1.2528| < 0.00005 ∧ |log 3.5 / (1 / 5 * log (7 / 5)) - 18.6| < 0.05 := by
  obtain ⟨a, b, c, d⟩ := ln_meje
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_, meja (by linarith) (by linarith), meja ?_ ?_⟩
  · rw [eq_comm, ← log_ie (by norm_num), show (2 / 7 : ℝ) = 3.5⁻¹ by norm_num, log_inv, eq_div_iff hk.ne']
    constructor <;> intro h <;> linarith
  · rw [lt_div_iff₀ (by linarith)]; linarith
  · rw [div_lt_iff₀ (by linarith)]; linarith

example := vzorec_pogoj one_pos 0

/-- Preizkus pri t = 10: 20 + 70·(5/7)² ≈ 55,7.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#vzorec-preizkus
besedilo: »**Preizkus:** pri $t = 10\,\mathrm{min}$ je $T = 20 + 70 \cdot \left(\frac{5}{7}\right)^2 = 55{,}7\,^\circ\mathrm{C}$, med $70$ in $40$.« -/
theorem vzorec_preizkus : 20 + 70 * exp (-(1 / 5 * log (7 / 5)) * 10) = 20 + 70 * (5 / 7) ^ 2 ∧
    |(20 : ℝ) + 70 * (5 / 7) ^ 2 - 55.7| < 0.05 ∧ (40 : ℝ) < 55.7 ∧ (55.7 : ℝ) < 70 := by
  refine ⟨?_, meja (by norm_num) (by norm_num), by norm_num, by norm_num⟩
  have e : -(1 / 5 * log (7 / 5)) * 10 = (2 : ℕ) * log (5 / 7) := by
    rw [show (5 / 7 : ℝ) = (7 / 5)⁻¹ by norm_num, log_inv]; push_cast; ring
  rw [e, ← log_pow, exp_log (by positivity)]

/-- Picardovi približki za y' = y, y(0) = 1. -/
noncomputable def pribl : ℕ → ℝ → ℝ
  | 0 => fun _ => 1
  | n + 1 => fun x => 1 + ∫ t in (0 : ℝ)..x, pribl n t

/-- Picardovi približki so delne vsote vrste za eˣ.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#picardovi-priblizki
besedilo: »Pri $y' = y$, $y(0) = 1$ dajo Picardovi približki ravno delne vsote vrste $1 + x + \frac{x^2}{2!} + \dots$ za $e^x$.« -/
theorem picardovi_priblizki (n : ℕ) (x : ℝ) : pribl n x = ∑ k ∈ Finset.range (n + 1), x ^ k / k.factorial ∧
    Tendsto (fun n => pribl n x) atTop (𝓝 (exp x)) := by
  have h : ∀ n x, pribl n x = ∑ k ∈ Finset.range (n + 1), x ^ k / k.factorial := by
    intro n
    induction n with
    | zero => intro x; simp [pribl]
    | succ n ih =>
      intro x
      rw [Finset.sum_range_succ']
      simp only [pribl, ih]
      rw [intervalIntegral.integral_finsetSum (fun k _ => (by fun_prop : Continuous fun t : ℝ => t ^ k / (k.factorial : ℝ)).intervalIntegrable _ _)]
      simp only [intervalIntegral.integral_div, integral_pow]
      rw [add_comm]
      simp only [pow_zero, Nat.factorial_zero, Nat.cast_one, div_one]
      congr 1
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Nat.factorial_succ]
      have : (k.factorial : ℝ) ≠ 0 := by positivity
      push_cast
      field_simp
      simp
  refine ⟨h n x, ?_⟩
  simp only [h]
  have := (NormedSpace.expSeries_div_hasSum_exp x).tendsto_sum_nat.comp (tendsto_add_atTop_nat 1)
  rw [← Real.exp_eq_exp_ℝ] at this
  exact this

/-- Primer 2 nima rešitve na vsej osi, čeprav je f zvezna na vsej ravnini.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#globalni-obstoj
besedilo: »V Primeru 2 je $f = 2x(1 + y^2)$ gladka na vsej ravnini, rešitev pa obstaja le na omejenem intervalu« -/
theorem globalni_obstoj : ContDiff ℝ ⊤ (fun z : ℝ × ℝ => 2 * z.1 * (1 + z.2 ^ 2)) ∧
    ∀ (I : Set ℝ) (y : ℝ → ℝ), IsOpen I → IsPreconnected I → 0 ∈ I → JeResitev (fun x v => 2 * x * (1 + v ^ 2)) I y → y 0 = 1 →
      I ⊆ Ioo (-(√π / 2)) (√π / 2) :=
  ⟨by fun_prop, fun I y hI hc h0 h h1 => ((p2_odgovor.1 I y hI hc h0).1 ⟨h, h1⟩).1⟩

example := globalni_obstoj.2 (Ioo (-(√π / 2)) (√π / 2)) (fun x => tan (x ^ 2 + π / 4)) isOpen_Ioo isPreconnected_Ioo
  ⟨by simp [pi_pos], by simp [pi_pos]⟩ (fun x hx => (p2_korak7 (abs_lt.2 hx)).1.congr_deriv (p2_korak7 (abs_lt.2 hx)).2.1) (by simp)

/-! ## Preveri se -/

/-- e^(3x) + 1 zadošča začetnemu pogoju, enačbi pa ne.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kviz1-napacna
besedilo: »Konstanta je prišteta namesto pomnožena; začetni pogoj velja, enačba pa ne, saj je $y' = 3e^{3x} \neq 3y$.« -/
theorem kviz1_napacna : exp (3 * 0) + 1 = 2 ∧ (∀ x : ℝ, HasDerivAt (fun x => exp (3 * x) + 1) (3 * exp (3 * x)) x) ∧
    ∀ x : ℝ, 3 * exp (3 * x) ≠ 3 * (exp (3 * x) + 1) :=
  ⟨by norm_num, fun x => (hexp 3 x).add_const 1, fun x h => by linarith⟩

/-- y' = 3y, y(0) = 2.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kviz1
besedilo: »Splošna rešitev je $y = Ce^{3x}$, iz $y(0) = C = 2$ dobimo $y = 2e^{3x}$. Funkcija $e^{3x} + 1$ sicer zadošča začetnemu pogoju, a ni rešitev enačbe: $y' = 3e^{3x} \neq 3y$.« -/
theorem kviz1 (y : ℝ → ℝ) : (JeResitev (fun _ v => 3 * v) univ y ↔ ∃ C, ∀ x, y x = C * exp (3 * x)) ∧
    ((JeResitev (fun _ v => 3 * v) univ y ∧ y 0 = 2) ↔ y = fun x => 2 * exp (3 * x)) ∧ exp (3 * 0) + 1 = 2 ∧
    ¬ JeResitev (fun _ v => 3 * v) univ (fun x => exp (3 * x) + 1) := by
  refine ⟨rast_s 3 y, rast_z 3 2 y, by norm_num, fun h => ?_⟩
  exact kviz1_napacna.2.2 0 ((kviz1_napacna.2.1 0).unique (h 0 (mem_univ _)))

/-- Razpolovni čas pri k = 0,10.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kviz2
besedilo: »$t_{1/2} = \frac{\ln 2}{k} = \frac{0{,}693}{0{,}10\,\mathrm{s^{-1}}} = 6{,}9\,\mathrm{s}$. Razpolovni čas ni odvisen od začetne koncentracije.« -/
theorem kviz2 : |log 2 - 0.693| < 0.0005 ∧ |log 2 / 0.10 - 6.9| < 0.05 ∧
    ∀ c₀ : ℝ, 0 < c₀ → ∀ t, c₀ / 2 = c₀ * exp (-0.10 * t) ↔ t = log 2 / 0.10 := by
  have h1 := log_two_gt_d9
  have h2 := log_two_lt_d9
  have h3 : log 2 / 0.10 = 10 * log 2 := by ring
  exact ⟨meja (by linarith) (by linarith), by rw [h3]; exact meja (by linarith) (by linarith),
    fun c₀ hc t => (razpolovni_cas (by norm_num) c₀ hc t).2⟩

example := kviz2.2.2 1 one_pos

/-- e^(−2 ln x) je množitelj za y' − (2/x)y = x.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kviz3-predznak
besedilo: »Napačen predznak: $e^{-2\ln x}$ bi veljal za $y' - \frac{2}{x}y = x$.« -/
theorem kviz3_predznak {x : ℝ} (hx : 0 < x) : exp (-2 * log x) = 1 / x ^ 2 ∧
    HasDerivAt (fun x => exp (-2 * log x)) (-(2 / x) * exp (-2 * log x)) x := by
  refine ⟨?_, (((hasDerivAt_log hx.ne').const_mul (-2)).exp).congr_deriv (by ring)⟩
  rw [neg_mul, exp_neg, show (2 : ℝ) * log x = (2 : ℕ) * log x by norm_num, ← log_pow, exp_log (by positivity), one_div]

example := kviz3_predznak one_pos

/-- 2 ln x je primitivna funkcija 2/x.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kviz3-primitivna
besedilo: »To je šele $P(x) = \int p\, dx$; množitelj je $e^{P(x)}$.« -/
theorem kviz3_primitivna {x : ℝ} (hx : 0 < x) : HasDerivAt (fun x => 2 * log x) (2 / x) x ∧
    HasDerivAt (fun x => exp (2 * log x)) (2 / x * exp (2 * log x)) x :=
  ⟨((hasDerivAt_log hx.ne').const_mul 2).congr_deriv (by ring),
    (((hasDerivAt_log hx.ne').const_mul 2).exp).congr_deriv (by ring)⟩

example := kviz3_primitivna one_pos

/-- Množitelj x² za y' + (2/x)y = x: (x²y)' = x³.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kviz3
besedilo: »$\mu = e^{\int \frac{2}{x}\, dx} = e^{2\ln x} = x^2$. Tedaj je $(x^2 y)' = x^3$.« -/
theorem kviz3 {x : ℝ} (hx : 0 < x) {y : ℝ → ℝ} {y' : ℝ} (hy : HasDerivAt y y' x) (h : y' + 2 / x * y x = x) :
    HasDerivAt (fun x => 2 * log x) (2 / x) x ∧ exp (2 * log x) = x ^ 2 ∧ HasDerivAt (fun x => x ^ 2 * y x) (x ^ 3) x := by
  refine ⟨(kviz3_primitivna hx).1, ?_, ?_⟩
  · rw [show (2 : ℝ) * log x = (2 : ℕ) * log x by norm_num, ← log_pow, exp_log (by positivity)]
  · refine ((hasDerivAt_pow 2 x).mul hy).congr_deriv ?_
    have : y' = x - 2 / x * y x := by linarith
    rw [this]; field_simp; ring

example := kviz3 (x := 1) one_pos (y := fun _ => 1 / 2) (y' := 0) (hasDerivAt_const _ _) (by norm_num)

/-- y' = xy je linearna in ločljiva.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kviz4-xy
besedilo: »Je linearna, a tudi ločljiva: desna stran je produkt $f(x) = x$ in $g(y) = y$.« -/
theorem kviz4_xy : (∃ p q : ℝ → ℝ, ∀ x y : ℝ, x * y = q x - p x * y) ∧ ∃ f g : ℝ → ℝ, ∀ x y : ℝ, x * y = f x * g y :=
  ⟨⟨fun x => -x, fun _ => 0, fun x y => by ring⟩, fun x => x, fun y => y, fun _ _ => rfl⟩

/-- y² ni linearna funkcija y, je pa produkt 1·y².
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kviz4-kvadrat
besedilo: »Je ločljiva ($f = 1$, $g = y^2$), a ni linearna, ker $y$ nastopa v drugi potenci.« -/
theorem kviz4_kvadrat : (∃ f g : ℝ → ℝ, ∀ x y : ℝ, y ^ 2 = f x * g y) ∧
    ¬ ∃ p q : ℝ → ℝ, ∀ x y : ℝ, y ^ 2 = q x - p x * y := by
  refine ⟨⟨fun _ => 1, fun y => y ^ 2, fun _ _ => (one_mul _).symm⟩, ?_⟩
  rintro ⟨p, q, h⟩
  have a := h 0 0
  have b := h 0 1
  have c := h 0 (-1)
  norm_num at a b c
  linarith

/-- Razvrstitev štirih enačb: linearna in/ali ločljiva.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kviz4
besedilo: »$y' = x + y$ zapišemo kot $y' - y = x$, kar je linearna enačba; desne strani ne moremo zapisati kot produkt funkcije $x$ in funkcije $y$. Enačba $y' = xy$ je linearna in ločljiva, ostali dve sta ločljivi, a nelinearni.« -/
theorem kviz4 : (∀ y' x y : ℝ, y' = x + y ↔ y' - y = x) ∧ (¬ ∃ f g : ℝ → ℝ, ∀ x y : ℝ, x + y = f x * g y) ∧
    ((∃ p q : ℝ → ℝ, ∀ x y : ℝ, x * y = q x - p x * y) ∧ ∃ f g : ℝ → ℝ, ∀ x y : ℝ, x * y = f x * g y) ∧
    ((∃ f g : ℝ → ℝ, ∀ x y : ℝ, y ^ 2 = f x * g y) ∧ ¬ ∃ p q : ℝ → ℝ, ∀ x y : ℝ, y ^ 2 = q x - p x * y) ∧
    ((∃ f g : ℝ → ℝ, ∀ x y : ℝ, y * (1 - y) = f x * g y) ∧ ¬ ∃ p q : ℝ → ℝ, ∀ x y : ℝ, y * (1 - y) = q x - p x * y) := by
  refine ⟨fun _ _ _ => sub_eq_iff_eq_add.symm, ni_produkt, kviz4_xy, kviz4_kvadrat,
    ⟨fun _ => 1, fun y => y * (1 - y), fun _ _ => (one_mul _).symm⟩, ?_⟩
  rintro ⟨p, q, h⟩
  have a := h 0 0
  have b := h 0 1
  have c := h 0 (-1)
  norm_num at a b c
  linarith

/-- Razpolovni čas ne vsebuje c₀.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#kviz5
besedilo: »Iz $c(t) = c_0 e^{-kt}$ in $c = \frac{c_0}{2}$ sledi $t_{1/2} = \frac{\ln 2}{k}$, kjer $c_0$ ne nastopa« -/
theorem kviz5 {k : ℝ} (hk : 0 < k) : ∀ c₀ : ℝ, 0 < c₀ → ∀ t, c₀ * exp (-k * t) = c₀ / 2 ↔ t = log 2 / k :=
  fun c₀ hc t => by rw [eq_comm]; exact (razpolovni_cas hk c₀ hc t).2

example := kviz5 one_pos 1 one_pos

/-- Logistična rešitev se približuje nosilnosti K.
pomozno -/
theorem logisticna_limita {r K N₀ : ℝ} (hr : 0 < r) (h0 : 0 < N₀) (h1 : N₀ < K) (N : ℝ → ℝ)
    (h : JeResitev (fun _ v => r * v * (1 - v / K)) univ N ∧ N 0 = N₀) : Filter.Tendsto N Filter.atTop (nhds K) := by
  rw [(logisticna_z r h0 h1 N).1 h]
  have l : Filter.Tendsto (fun t : ℝ => exp (-r * t)) Filter.atTop (nhds 0) :=
    tendsto_exp_atBot.comp (Filter.tendsto_id.const_mul_atTop_of_neg (neg_neg_of_pos hr))
  have := (tendsto_const_nhds (x := K)).div ((l.const_mul (K / N₀ - 1)).const_add 1) (by simp)
  rw [mul_zero, add_zero, div_one] at this
  exact this

example := logisticna_limita one_pos one_pos one_lt_two _ ((logisticna_z 1 one_pos one_lt_two _).2 rfl)

/-- Drugi odvod logistične rešitve: pod K/2 je krivulja konveksna, nad K/2 konkavna (oblika črke S).
pomozno -/
theorem logisticna_prevoj {r K : ℝ} (hr : 0 < r) {N : ℝ → ℝ} (h : JeResitev (fun _ v => r * v * (1 - v / K)) univ N) (t : ℝ)
    (h0 : 0 < N t) (h1 : N t < K) : ∃ d, HasDerivAt (fun t => r * N t * (1 - N t / K)) d t ∧ (0 < d ↔ N t < K / 2) ∧ (d < 0 ↔ K / 2 < N t) := by
  have hK : 0 < K := h0.trans h1
  have hN : HasDerivAt N (r * N t * (1 - N t / K)) t := h t (mem_univ t)
  have hp : 0 < r * N t * (1 - N t / K) := mul_pos (mul_pos hr h0) (sub_pos.2 ((div_lt_one hK).2 h1))
  have c : 0 < r * (r * N t * (1 - N t / K)) * (2 / K) := by positivity
  refine ⟨r * (r * N t * (1 - N t / K)) * (2 / K) * (K / 2 - N t), ((hN.const_mul r).mul ((hN.div_const K).const_sub 1)).congr_deriv ?_, ?_, ?_⟩
  · field_simp; ring
  · rw [mul_pos_iff_of_pos_left c, sub_pos]
  · rw [← neg_pos, ← mul_neg, mul_pos_iff_of_pos_left c, neg_pos, sub_neg]

example := logisticna_prevoj one_pos ((logisticna_z 1 one_pos one_lt_two _).2 rfl).1 0 (by norm_num) (by norm_num)

/-- Krivulja, ki začne pod K/2, ima obliko črke S: do trenutka T z N(T) = K/2 je konveksna, potem konkavna, in se približuje K.
trditev: UNI-ULFKKT-MAT/diferencialne-enacbe-prvega-reda#slika-crka-s
besedilo: »tiste, ki začnejo pod $K/2$, imajo obliko črke S.« -/
theorem slika_crka_s {r K N₀ : ℝ} (hr : 0 < r) (h0 : 0 < N₀) (h1 : N₀ < K / 2) (N : ℝ → ℝ)
    (h : JeResitev (fun _ v => r * v * (1 - v / K)) univ N ∧ N 0 = N₀) :
    Tendsto N atTop (𝓝 K) ∧ ∃ T > 0, N T = K / 2 ∧
      ∀ t, ∃ d, HasDerivAt (fun t => r * N t * (1 - N t / K)) d t ∧ (0 < d ↔ t < T) ∧ (d < 0 ↔ T < t) := by
  have hK : N₀ < K := by linarith
  have hl := logisticna_limita hr h0 hK N h
  obtain ⟨hb, hm⟩ := slika_logisticna hr h0 hK N h
  have hc : Continuous N := continuous_iff_continuousAt.2 fun t => (h.1 t (mem_univ t)).continuousAt
  obtain ⟨b, hb1, hb2⟩ := ((hl.eventually (eventually_gt_nhds (show K / 2 < K by linarith))).and (eventually_gt_atTop 0)).exists
  obtain ⟨T, hT, e⟩ := intermediate_value_Icc hb2.le hc.continuousOn (show K / 2 ∈ Icc (N 0) (N b) from ⟨by rw [h.2]; exact h1.le, hb1.le⟩)
  refine ⟨hl, T, hm.lt_iff_lt.1 (by rw [e, h.2]; exact h1), e, fun t => ?_⟩
  obtain ⟨d, hd, a1, a2⟩ := logisticna_prevoj hr h.1 t (hb t).1 (hb t).2
  exact ⟨d, hd, by rw [a1, ← e, hm.lt_iff_lt], by rw [a2, ← e, hm.lt_iff_lt]⟩

example := slika_crka_s (K := 4) one_pos one_pos (by norm_num) _ ((logisticna_z 1 one_pos (by norm_num) _).2 rfl)

end Evklid.Lekcije.UNI_ULFKKT_MAT.DiferencialneEnacbePrvegaReda
