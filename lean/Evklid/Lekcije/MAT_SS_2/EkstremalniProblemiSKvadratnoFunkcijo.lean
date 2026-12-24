/-
vir: content/lessons/MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo.md
sha256: e453b39952813b9186899852d2b4c530c9d5e48c01b1112238647498ae7aff6d
Model: enote (m, dm, €, km, h) so izpuščene. Celica na krilu satelita in kolesarja so v ravnini ℂ (trikotnik 0, 8, 6i; križišče K = 0,
vzhod = 1, sever = i, legi `kolA`, `kolB`); robovi kvadra so pari oglišč, prešteti v `vodoravni` in `navpicni`. »Maksimum« in
»minimum« sta `IsMaxOn`, `IsMinOn`; da točka leži v množici, je očitno in ni posebej zapisano. Preveri se 4: pravokotnik s stranicama x, y na katetah 1,5 in 0,9 ima oglišče na hipotenuzi natanko
tedaj, ko je preostali trikotnik podoben celemu, torej y/(1,5 − x) = 0,9/1,5 (podobnost je dokazana pri `primer2_podobnost`).
Ni v Leanu: primerjalna tabela »Doslej/Zdaj« in opis »brez zveze bi ostali dve neznanki« (opisa metode); risbe, simulacija in
drsnik (dokazane so vrednosti, simetrija in maksimum); postopek reševanja v korakih (Razlaga 6, Ponovitev, začetek Ustnega
vprašanja 1) in nasveti (skica, »odgovor z enoto«); prevod besedila v podatke (anketa »20 ljudi na evro«, dolžina ograje) je
predpostavka, izpeljava predpisov iz nje pa dokazana; trditev »model je le približek«; besedila nalog, vprašanja in ponujeni
odgovori, točkovanje, razpredelnica simbolov (iste zveze so dokazane pri nalogah).
»Skoraj trikrat več« je dokazano kot 25/9 < 3 in 25/9 > 2,7.
Pri Primeru 2 (y/(8 − x) = 6/8) je pogoj x ≠ 8 zapisan, ker je v Leanu y/0 = 0.
Približki so dokazani kot ocene napake zaokrožitve. Decimalna števila so točna racionalna števila v ℝ.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.EkstremalniProblemiSKvadratnoFunkcijo

open Set

/-! ## Splošna pravila -/

/-- Razlaga 1, Povzetek, Ponovitev: za a < 0 je q največja vrednost a(x − p)² + q (dosežena pri x = p),
za a > 0 najmanjša.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#ekstrem-v-temenu
besedilo: »V lekciji Kvadratna funkcija si iz temenske oblike $f(x) = a(x - p)^2 + q$ prebral: pri $a < 0$ je $q$ največja vrednost funkcije, pri $a > 0$ najmanjša.« -/
theorem ekstrem_v_temenu (a p q : ℝ) :
    (a < 0 → (∀ x, a * (x - p) ^ 2 + q ≤ q) ∧ a * (p - p) ^ 2 + q = q) ∧
      (0 < a → (∀ x, q ≤ a * (x - p) ^ 2 + q) ∧ a * (p - p) ^ 2 + q = q) := by
  refine ⟨fun ha => ⟨fun x => by nlinarith [sq_nonneg (x - p)], by ring⟩,
    fun ha => ⟨fun x => by nlinarith [sq_nonneg (x - p)], by ring⟩⟩

/-- Pomožno: za a ≠ 0 je a(x − p)² + q = q natanko pri x = p (ekstrem je dosežen le v temenu).
pomozno -/
theorem le_v_temenu (a p q x : ℝ) (ha : a ≠ 0) : a * (x - p) ^ 2 + q = q ↔ x = p := by
  constructor
  · intro h
    have h2 : a * (x - p) ^ 2 = 0 := by linarith
    have := (mul_eq_zero.mp h2).resolve_left ha
    linarith [pow_eq_zero_iff (n := 2) two_ne_zero |>.mp this]
  · rintro rfl; ring

/-- Predpostavka `le_v_temenu` se da izpolniti (a = 1). -/
example : (1 : ℝ) * (0 - 0) ^ 2 + 0 = 0 ↔ (0 : ℝ) = 0 := le_v_temenu 1 0 0 0 one_ne_zero

/-- Pogoste napake 4: pri a > 0 največje vrednosti na vseh realnih številih ni (za vsak M je kakšna
vrednost večja); pri a < 0 ni najmanjše.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#ni-drugega-ekstrema
besedilo: »Pri $a > 0$ je v temenu najmanjša vrednost, največje pa na vseh realnih številih sploh ni.« -/
theorem ni_drugega_ekstrema (a p q : ℝ) :
    (0 < a → ∀ M, ∃ x, M < a * (x - p) ^ 2 + q) ∧ (a < 0 → ∀ M, ∃ x, a * (x - p) ^ 2 + q < M) := by
  refine ⟨fun ha M => ?_, fun ha M => ?_⟩
  · refine ⟨p + |M - q| / a + 1, ?_⟩
    have h1 : 0 ≤ |M - q| / a := div_nonneg (abs_nonneg _) ha.le
    have h2 : a * (|M - q| / a) = |M - q| := by field_simp
    have h3 : M - q ≤ |M - q| := le_abs_self _
    rw [show p + |M - q| / a + 1 - p = |M - q| / a + 1 by ring]
    nlinarith [mul_nonneg ha.le (mul_nonneg h1 h1)]
  · refine ⟨p + |M - q| / (-a) + 1, ?_⟩
    have ha' : 0 < -a := by linarith
    have ha0 : a ≠ 0 := ha.ne
    have h1 : 0 ≤ |M - q| / (-a) := div_nonneg (abs_nonneg _) ha'.le
    have h2 : -a * (|M - q| / (-a)) = |M - q| := by field_simp
    have h3 : q - M ≤ |M - q| := by rw [abs_sub_comm]; exact le_abs_self _
    rw [show p + |M - q| / (-a) + 1 - p = |M - q| / (-a) + 1 by ring]
    nlinarith [mul_nonneg ha'.le (mul_nonneg h1 h1)]

/-- Pomožno (Razlaga 5): za x ∈ [m, n] je (x − p)² ≤ (m − p)² ali (x − p)² ≤ (n − p)².
pomozno -/
theorem kvadrat_na_intervalu (p m n x : ℝ) (hx : x ∈ Icc m n) :
    (x - p) ^ 2 ≤ (m - p) ^ 2 ∨ (x - p) ^ 2 ≤ (n - p) ^ 2 := by
  rcases le_total x p with h | h
  · left; nlinarith [mul_nonneg (sub_nonneg.2 hx.1) (by linarith [hx.1] : (0 : ℝ) ≤ 2 * p - x - m)]
  · right; nlinarith [mul_nonneg (sub_nonneg.2 hx.2) (by linarith [hx.2] : (0 : ℝ) ≤ n + x - 2 * p)]

/-- Predpostavka `kvadrat_na_intervalu` se da izpolniti (x = 0 ∈ [0, 1]). -/
example : ((0 : ℝ) - 0) ^ 2 ≤ (0 - 0) ^ 2 ∨ ((0 : ℝ) - 0) ^ 2 ≤ (1 - 0) ^ 2 :=
  kvadrat_na_intervalu 0 0 1 0 ⟨le_rfl, zero_le_one⟩

/-- Pomožno: temenska oblika splošne kvadratne funkcije, f(x) = a(x − p)² + f(p) za p = −b/(2a), a ≠ 0.
pomozno -/
theorem oblika (a b c x : ℝ) (ha : a ≠ 0) : a * x ^ 2 + b * x + c =
    a * (x - -b / (2 * a)) ^ 2 + (a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c) := by
  field_simp; ring

/-- Pomožno: za a > 0 funkcija a(x − p)² + q levo od p strogo pada in desno strogo narašča, za a < 0 obratno.
pomozno -/
theorem veji (a p q : ℝ) :
    (0 < a → StrictAntiOn (fun x => a * (x - p) ^ 2 + q) (Iic p) ∧ StrictMonoOn (fun x => a * (x - p) ^ 2 + q) (Ici p)) ∧
    (a < 0 → StrictMonoOn (fun x => a * (x - p) ^ 2 + q) (Iic p) ∧ StrictAntiOn (fun x => a * (x - p) ^ 2 + q) (Ici p)) := by
  have l : ∀ x ∈ Iic p, ∀ y ∈ Iic p, x < y → (y - p) ^ 2 < (x - p) ^ 2 := fun x hx y hy h => by
    rw [mem_Iic] at hx hy; nlinarith
  have d : ∀ x ∈ Ici p, ∀ y ∈ Ici p, x < y → (x - p) ^ 2 < (y - p) ^ 2 := fun x hx y hy h => by
    rw [mem_Ici] at hx hy; nlinarith
  refine ⟨fun ha => ⟨fun x hx y hy h => ?_, fun x hx y hy h => ?_⟩, fun ha => ⟨fun x hx y hy h => ?_, fun x hx y hy h => ?_⟩⟩
  · exact add_lt_add_left (mul_lt_mul_of_pos_left (l x hx y hy h) ha) q
  · exact add_lt_add_left (mul_lt_mul_of_pos_left (d x hx y hy h) ha) q
  · exact add_lt_add_left (mul_lt_mul_of_neg_left (l x hx y hy h) ha) q
  · exact add_lt_add_left (mul_lt_mul_of_neg_left (d x hx y hy h) ha) q

/-- Razlaga 3: za a > 0 funkcija f(x) = ax² + bx + c levo od p = −b/(2a) strogo pada, desno strogo narašča (parabola je
odprta navzgor), zato je v temenu najmanjša vrednost.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#navzgor
besedilo: »Pri $a > 0$ je parabola odprta navzgor in teme da **najmanjšo** vrednost.« -/
theorem navzgor (a b c : ℝ) (ha : 0 < a) :
    StrictAntiOn (fun x => a * x ^ 2 + b * x + c) (Iic (-b / (2 * a))) ∧
    StrictMonoOn (fun x => a * x ^ 2 + b * x + c) (Ici (-b / (2 * a))) ∧
    IsMinOn (fun x => a * x ^ 2 + b * x + c) univ (-b / (2 * a)) := by
  have e : (fun x => a * x ^ 2 + b * x + c) = fun x => a * (x - -b / (2 * a)) ^ 2 +
      (a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c) := funext fun x => oblika a b c x ha.ne'
  rw [e]
  exact ⟨((veji _ _ _).1 ha).1, ((veji _ _ _).1 ha).2, isMinOn_iff.2 fun x _ => by
    nlinarith [mul_nonneg ha.le (sq_nonneg (x - -b / (2 * a)))]⟩

/-- Povzetek: za a ≠ 0 je p prva koordinata temena, torej ax² + bx + c = a(x − p)² + q za neki q in vse x, natanko pri
p = −b/(2a).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#obrazec-p
besedilo: »$$p = -\dfrac{b}{2a}$$« -/
theorem obrazec_p (a b c p : ℝ) (ha : a ≠ 0) :
    (∃ q, ∀ x, a * x ^ 2 + b * x + c = a * (x - p) ^ 2 + q) ↔ p = -b / (2 * a) := by
  constructor
  · rintro ⟨q, h⟩
    have h0 := h 0; have h1 := h 1
    rw [eq_div_iff (mul_ne_zero two_ne_zero ha)]; linarith
  · rintro rfl; exact ⟨_, fun x => oblika a b c x ha⟩

/-- Ponovitev: teme (p, q) funkcije f(x) = ax² + bx + c (a ≠ 0) ima p = −b/(2a) in q = f(p).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#teme-p-q
besedilo: »teme: $p = -\dfrac{b}{2a}$, $q = f(p)$ (na pamet)« -/
theorem teme_p_q (a b c p q : ℝ) (ha : a ≠ 0) :
    (∀ x, a * x ^ 2 + b * x + c = a * (x - p) ^ 2 + q) ↔ p = -b / (2 * a) ∧ q = a * p ^ 2 + b * p + c := by
  constructor
  · intro h
    exact ⟨(obrazec_p a b c p ha).1 ⟨q, h⟩, by rw [h p]; ring⟩
  · rintro ⟨rfl, rfl⟩ x; exact oblika a b c x ha

/-- Ponovitev: vsako kvadratno funkcijo ax² + bx + c (a ≠ 0) lahko na natanko en način zapišemo kot a(x − p)² + q.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#temenska-oblika
besedilo: »temenska oblika $f(x) = a(x - p)^2 + q$ (na pamet)« -/
theorem temenska_oblika (a b c : ℝ) (ha : a ≠ 0) :
    ∃! T : ℝ × ℝ, ∀ x, a * x ^ 2 + b * x + c = a * (x - T.1) ^ 2 + T.2 := by
  refine ⟨(-b / (2 * a), a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c), fun x => oblika a b c x ha, fun T h => ?_⟩
  obtain ⟨h1, h2⟩ := (teme_p_q a b c _ _ ha).1 h
  exact Prod.ext h1 (by rw [h2, h1])

/-- Ponovitev: f(x) = a(x − p)² + q ima pri a < 0 v p maksimum, pri a > 0 minimum, v obeh primerih z vrednostjo q.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#predznak-a
besedilo: »$a < 0$: maksimum $q$; $a > 0$: minimum $q$ (na pamet)« -/
theorem predznak_a (a p q : ℝ) : a * (p - p) ^ 2 + q = q ∧
    (a < 0 → IsMaxOn (fun x => a * (x - p) ^ 2 + q) univ p) ∧ (0 < a → IsMinOn (fun x => a * (x - p) ^ 2 + q) univ p) := by
  obtain ⟨h1, h2⟩ := ekstrem_v_temenu a p q
  have e : a * (p - p) ^ 2 + q = q := by ring
  exact ⟨e, fun ha => isMaxOn_iff.2 fun x _ => by simpa only [e] using (h1 ha).1 x,
    fun ha => isMinOn_iff.2 fun x _ => by simpa only [e] using (h2 ha).1 x⟩

/-- Pazi na: pri a > 0 je v temenu p = −b/(2a) funkcije ax² + bx + c minimum in ne maksimum.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#pazi-minimum
besedilo: »Pri $a > 0$ je v temenu minimum, ne maksimum.« -/
theorem pazi_minimum (a b c : ℝ) (ha : 0 < a) :
    IsMinOn (fun x => a * x ^ 2 + b * x + c) univ (-b / (2 * a)) ∧
    ¬ IsMaxOn (fun x => a * x ^ 2 + b * x + c) univ (-b / (2 * a)) := by
  obtain ⟨-, h2, h3⟩ := navzgor a b c ha
  refine ⟨h3, fun h => ?_⟩
  have g : -b / (2 * a) ≤ -b / (2 * a) + 1 := by linarith
  exact absurd (isMaxOn_iff.1 h (-b / (2 * a) + 1) (mem_univ _)) (not_le.2 (h2 self_mem_Ici g (by linarith)))

/-- Razlaga 5, Povzetek, Ponovitev (pravilo za [m, n]): za f(x) = a(x − p)² + q in x ∈ [m, n] velja:
pri a ≤ 0 je min(f(m), f(n)) ≤ f(x) ≤ q, pri a ≥ 0 je q ≤ f(x) ≤ max(f(m), f(n)). Če teme leži v
intervalu, je q dosežen; največja in najmanjša vrednost sta torej med f(p), f(m), f(n).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#pravilo-mn
besedilo: »Splošno pravilo za zaprt interval $[m, n]$: izračunaj vrednost v temenu, če leži v intervalu, in v obeh krajiščih. Največja izmed njih je maksimum, najmanjša minimum.« -/
theorem pravilo_mn (a p q m n x : ℝ) (hx : x ∈ Icc m n) :
    (a ≤ 0 → min (a * (m - p) ^ 2 + q) (a * (n - p) ^ 2 + q) ≤ a * (x - p) ^ 2 + q ∧
      a * (x - p) ^ 2 + q ≤ q) ∧
    (0 ≤ a → q ≤ a * (x - p) ^ 2 + q ∧
      a * (x - p) ^ 2 + q ≤ max (a * (m - p) ^ 2 + q) (a * (n - p) ^ 2 + q)) ∧
    (p ∈ Icc m n → ∃ y ∈ Icc m n, a * (y - p) ^ 2 + q = q) := by
  refine ⟨fun ha => ⟨?_, by nlinarith [mul_nonpos_of_nonpos_of_nonneg ha (sq_nonneg (x - p))]⟩,
    fun ha => ⟨by nlinarith [mul_nonneg ha (sq_nonneg (x - p))], ?_⟩, fun hp => ⟨p, hp, by ring⟩⟩
  · rcases kvadrat_na_intervalu p m n x hx with h | h
    · exact min_le_of_left_le (by nlinarith [mul_le_mul_of_nonpos_left h ha])
    · exact min_le_of_right_le (by nlinarith [mul_le_mul_of_nonpos_left h ha])
  · rcases kvadrat_na_intervalu p m n x hx with h | h
    · exact le_max_of_le_left (by nlinarith [mul_le_mul_of_nonneg_left h ha])
    · exact le_max_of_le_right (by nlinarith [mul_le_mul_of_nonneg_left h ha])

/-- Predpostavka `pravilo_mn` se da izpolniti (x = 0 ∈ [0, 1]). -/
example : (0 : ℝ) ≤ 1 * (0 - 0) ^ 2 + 0 := ((pravilo_mn 1 0 0 0 1 0 ⟨le_rfl, zero_le_one⟩).2.1 zero_le_one).1

/-- Razlaga 5, premisli, Ustno vprašanje 3: če teme ne leži v notranjosti [m, n] (n ≤ p ali p ≤ m),
ležijo vse vrednosti f(x) = a(x − p)² + q na [m, n] med f(m) in f(n), ekstrema sta v krajiščih
(monotonost glej `krajisca_monotona`).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#krajisca
besedilo: »Če teme ni v območju, je ekstrem v krajišču.« -/
theorem krajisca (a p q m n x : ℝ) (hx : x ∈ Icc m n) (hp : n ≤ p ∨ p ≤ m) :
    min (a * (m - p) ^ 2 + q) (a * (n - p) ^ 2 + q) ≤ a * (x - p) ^ 2 + q ∧
      a * (x - p) ^ 2 + q ≤ max (a * (m - p) ^ 2 + q) (a * (n - p) ^ 2 + q) := by
  obtain ⟨hm, hn⟩ := hx
  have key : ((n - p) ^ 2 ≤ (x - p) ^ 2 ∧ (x - p) ^ 2 ≤ (m - p) ^ 2) ∨
      ((m - p) ^ 2 ≤ (x - p) ^ 2 ∧ (x - p) ^ 2 ≤ (n - p) ^ 2) := by
    rcases hp with hp | hp
    · left
      constructor
      · nlinarith [mul_nonneg (sub_nonneg.2 hn) (by linarith : (0 : ℝ) ≤ 2 * p - x - n)]
      · nlinarith [mul_nonneg (sub_nonneg.2 hm) (by linarith : (0 : ℝ) ≤ 2 * p - x - m)]
    · right
      constructor
      · nlinarith [mul_nonneg (sub_nonneg.2 hm) (by linarith : (0 : ℝ) ≤ x + m - 2 * p)]
      · nlinarith [mul_nonneg (sub_nonneg.2 hn) (by linarith : (0 : ℝ) ≤ n + x - 2 * p)]
  rcases le_total 0 a with ha | ha <;> rcases key with ⟨k1, k2⟩ | ⟨k1, k2⟩
  · exact ⟨min_le_of_right_le (by nlinarith [mul_le_mul_of_nonneg_left k1 ha]),
      le_max_of_le_left (by nlinarith [mul_le_mul_of_nonneg_left k2 ha])⟩
  · exact ⟨min_le_of_left_le (by nlinarith [mul_le_mul_of_nonneg_left k1 ha]),
      le_max_of_le_right (by nlinarith [mul_le_mul_of_nonneg_left k2 ha])⟩
  · exact ⟨min_le_of_left_le (by nlinarith [mul_le_mul_of_nonpos_left k2 ha]),
      le_max_of_le_right (by nlinarith [mul_le_mul_of_nonpos_left k1 ha])⟩
  · exact ⟨min_le_of_right_le (by nlinarith [mul_le_mul_of_nonpos_left k2 ha]),
      le_max_of_le_left (by nlinarith [mul_le_mul_of_nonpos_left k1 ha])⟩

/-- Predpostavke `krajisca` se dajo izpolniti (x = 0 ∈ [0, 1], p = 2). -/
example : min ((1 : ℝ) * (0 - 2) ^ 2 + 0) (1 * (1 - 2) ^ 2 + 0) ≤ 1 * (0 - 2) ^ 2 + 0 :=
  (krajisca 1 2 0 0 1 0 ⟨le_rfl, zero_le_one⟩ (Or.inl one_le_two)).1

/-- Ustno vprašanje 1: v p = −b/(2a) je pri a < 0 maksimum, pri a > 0 minimum funkcije f(x) = ax² + bx + c; če p ne leži
v območju [m, n], sta največja in najmanjša vrednost na [m, n] v krajiščih.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#ustno1
besedilo: »Ekstrem iščemo v temenu $p = -\frac{b}{2a}$, ki je maksimum pri $a < 0$ in minimum pri $a > 0$. Če teme ne leži v definicijskem območju, je ekstrem v krajišču območja, zato primerjamo vrednosti v krajiščih.« -/
theorem ustno1 (a b c m n : ℝ) (ha : a ≠ 0) (hmn : m ≤ n) :
    (a < 0 → IsMaxOn (fun x => a * x ^ 2 + b * x + c) univ (-b / (2 * a))) ∧
    (0 < a → IsMinOn (fun x => a * x ^ 2 + b * x + c) univ (-b / (2 * a))) ∧
    (-b / (2 * a) ∉ Icc m n →
      (IsMaxOn (fun x => a * x ^ 2 + b * x + c) (Icc m n) m ∧ IsMinOn (fun x => a * x ^ 2 + b * x + c) (Icc m n) n) ∨
      (IsMaxOn (fun x => a * x ^ 2 + b * x + c) (Icc m n) n ∧ IsMinOn (fun x => a * x ^ 2 + b * x + c) (Icc m n) m)) := by
  have e : (fun x => a * x ^ 2 + b * x + c) = fun x => a * (x - -b / (2 * a)) ^ 2 +
      (a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c) := funext fun x => oblika a b c x ha
  rw [e]
  refine ⟨(predznak_a a _ _).2.1, (predznak_a a _ _).2.2, fun hp => ?_⟩
  have M : ∀ f : ℝ → ℝ, MonotoneOn f (Icc m n) → IsMaxOn f (Icc m n) n ∧ IsMinOn f (Icc m n) m := fun f h =>
    ⟨isMaxOn_iff.2 fun x hx => h hx (right_mem_Icc.2 hmn) hx.2, isMinOn_iff.2 fun x hx => h (left_mem_Icc.2 hmn) hx hx.1⟩
  have A : ∀ f : ℝ → ℝ, AntitoneOn f (Icc m n) → IsMaxOn f (Icc m n) m ∧ IsMinOn f (Icc m n) n := fun f h =>
    ⟨isMaxOn_iff.2 fun x hx => h (left_mem_Icc.2 hmn) hx hx.1, isMinOn_iff.2 fun x hx => h hx (right_mem_Icc.2 hmn) hx.2⟩
  obtain ⟨u1, u2⟩ := veji a (-b / (2 * a)) (a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c)
  rcases lt_or_ge (-b / (2 * a)) m with h | h
  · have s : Icc m n ⊆ Ici (-b / (2 * a)) := fun x hx => h.le.trans hx.1
    rcases lt_or_gt_of_ne ha with g | g
    · exact Or.inl (A _ ((u2 g).2.mono s).antitoneOn)
    · exact Or.inr (M _ ((u1 g).2.mono s).monotoneOn)
  · have s : Icc m n ⊆ Iic (-b / (2 * a)) := fun x hx => by
      by_contra k; exact hp ⟨h, (not_le.1 k).le.trans hx.2⟩
    rcases lt_or_gt_of_ne ha with g | g
    · exact Or.inr (M _ ((u2 g).1.mono s).monotoneOn)
    · exact Or.inl (A _ ((u1 g).1.mono s).antitoneOn)

/-- Razlaga 5, premisli, Ustno vprašanje 3: če teme ne leži v notranjosti [m, n] (n ≤ p ali p ≤ m), je
f(x) = a(x − p)² + q na [m, n] monotona (naraščajoča ali padajoča).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#krajisca-monotona
besedilo: »Na zaprtem intervalu, ki ne vsebuje temena, je kvadratna funkcija monotona, saj na vsaki strani temena le narašča ali le pada.« -/
theorem krajisca_monotona (a p q m n : ℝ) (hp : n ≤ p ∨ p ≤ m) :
    MonotoneOn (fun x => a * (x - p) ^ 2 + q) (Icc m n) ∨
      AntitoneOn (fun x => a * (x - p) ^ 2 + q) (Icc m n) := by
  rcases hp with hp | hp <;> rcases le_total 0 a with ha | ha
  · right
    intro x hx y hy hxy
    show a * (y - p) ^ 2 + q ≤ a * (x - p) ^ 2 + q
    nlinarith [mul_nonneg (mul_nonneg ha (sub_nonneg.2 hxy))
      (by linarith [hx.2, hy.2] : (0 : ℝ) ≤ 2 * p - x - y)]
  · left
    intro x hx y hy hxy
    show a * (x - p) ^ 2 + q ≤ a * (y - p) ^ 2 + q
    nlinarith [mul_nonneg (mul_nonneg (neg_nonneg.2 ha) (sub_nonneg.2 hxy))
      (by linarith [hx.2, hy.2] : (0 : ℝ) ≤ 2 * p - x - y)]
  · left
    intro x hx y hy hxy
    show a * (x - p) ^ 2 + q ≤ a * (y - p) ^ 2 + q
    nlinarith [mul_nonneg (mul_nonneg ha (sub_nonneg.2 hxy))
      (by linarith [hx.1, hy.1] : (0 : ℝ) ≤ x + y - 2 * p)]
  · right
    intro x hx y hy hxy
    show a * (y - p) ^ 2 + q ≤ a * (x - p) ^ 2 + q
    nlinarith [mul_nonneg (mul_nonneg (neg_nonneg.2 ha) (sub_nonneg.2 hxy))
      (by linarith [hx.1, hy.1] : (0 : ℝ) ≤ x + y - 2 * p)]

/-- Predpostavka `krajisca_monotona` se da izpolniti ([0, 1], p = 2). -/
example : MonotoneOn (fun x : ℝ => 1 * (x - 2) ^ 2 + 0) (Icc 0 1) ∨
    AntitoneOn (fun x : ℝ => 1 * (x - 2) ^ 2 + 0) (Icc 0 1) :=
  krajisca_monotona 1 2 0 0 1 (Or.inl one_le_two)

/-- Razlaga 4, Povzetek, Ustno vprašanje 2: pri obsegu 2s sta stranici x in s − x, ploščina
x(s − x) = s²/4 − (x − s/2)² ≤ s²/4, enakost le pri x = s/2 (takrat je tudi druga stranica s/2:
kvadrat).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#kvadrat-najvecji
besedilo: »Ploščina je $P(x) = x(s - x) = -x^2 + sx$. Z dopolnjevanjem do popolnega kvadrata dobimo $P(x) = \frac{s^2}{4} - \left(x - \frac{s}{2}\right)^2$. Ker kvadrat ni negativen, je $P(x) \le \frac{s^2}{4}$, enakost pa velja le pri $x = \frac{s}{2}$. Takrat je tudi druga stranica $\frac{s}{2}$, zato je pravokotnik kvadrat.« -/
theorem kvadrat_najvecji (s x : ℝ) : x * (s - x) = -x ^ 2 + s * x ∧
    -x ^ 2 + s * x = s ^ 2 / 4 - (x - s / 2) ^ 2 ∧ x * (s - x) ≤ s ^ 2 / 4 ∧
    (x * (s - x) = s ^ 2 / 4 ↔ x = s / 2) ∧ s - s / 2 = s / 2 := by
  refine ⟨by ring, by ring, by nlinarith [sq_nonneg (x - s / 2)], ⟨fun h => ?_, fun h => ?_⟩, by ring⟩
  · have h0 : (x - s / 2) ^ 2 = 0 := by nlinarith
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 h0
    linarith
  · subst h; ring

/-- Povzetek (ograja ob steni): pri ograji dolžine L > 0 in treh stranicah x, x, L − 2x je ploščina
x(L − 2x) največja pri x = L/4 (in le tam); stranica ob steni L − 2·(L/4) = L/2 je dvakrat daljša od
drugih dveh.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#ograja-ob-steni
besedilo: »Pri ograji ob steni je pri največji ploščini stranica ob steni dvakrat daljša od vsake od drugih dveh.« -/
theorem ograja_ob_steni (L : ℝ) (_hL : 0 < L) :
    (∀ x : ℝ, x * (L - 2 * x) ≤ L / 4 * (L - 2 * (L / 4))) ∧
      (∀ x : ℝ, x * (L - 2 * x) = L / 4 * (L - 2 * (L / 4)) ↔ x = L / 4) ∧
      L - 2 * (L / 4) = 2 * (L / 4) := by
  refine ⟨fun x => by nlinarith [sq_nonneg (x - L / 4)], fun x => ?_, by ring⟩
  rw [show x * (L - 2 * x) = -2 * (x - L / 4) ^ 2 + L / 4 * (L - 2 * (L / 4)) by ring]
  exact le_v_temenu _ _ _ _ (by norm_num)

/-- Predpostavka `ograja_ob_steni` se da izpolniti (L = 40). -/
example : (40 : ℝ) - 2 * (40 / 4) = 2 * (40 / 4) := (ograja_ob_steni 40 (by norm_num)).2.2

/-- Pomožno (sončna celica, Preveri se 4): pravokotnik s stranico x na kateti a in ogliščem na hipotenuzi
pravokotnega trikotnika s katetama a, b > 0 ima ploščino b·x·(1 − x/a) ≤ ab/4 = polovica ploščine
trikotnika; največja je pri x = a/2 (druga stranica b/2).
pomozno – splošna lema za kateti a in b; lekcija in razlaga kviza jo uporabita le na konkretnih številih -/
theorem pravokotnik_v_trikotniku (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (∀ x : ℝ, b * x * (1 - x / a) ≤ a * b / 4) ∧ b * (a / 2) * (1 - a / 2 / a) = a * b / 4 ∧
      b * (1 - a / 2 / a) = b / 2 ∧ a * b / 4 = (a * b / 2) / 2 := by
  have ha0 : a ≠ 0 := ha.ne'
  refine ⟨fun x => ?_, by field_simp; ring, by field_simp; ring, by ring⟩
  have e : a * b / 4 - b * x * (1 - x / a) = b / a * (x - a / 2) ^ 2 := by field_simp; ring
  have : 0 ≤ b / a * (x - a / 2) ^ 2 := by positivity
  linarith

/-- Predpostavki `pravokotnik_v_trikotniku` se dasta izpolniti (a = 8, b = 6). -/
example : (8 : ℝ) * 6 / 4 = 8 * 6 / 2 / 2 := (pravokotnik_v_trikotniku 8 6 (by norm_num) (by norm_num)).2.2.2

/-! ## Razlaga -/

/-- Razlaga 2 (tabela): 2·18 = 36, 6·14 = 84, 10·10 = 100, 14·6 = 84, 18·2 = 36; vrednosti so simetrične
okoli x = 10: P(10 + d) = P(10 − d).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#tabela
besedilo: »vrednosti pa so simetrične okoli $x = 10$.« -/
theorem tabela : (2 : ℝ) * (20 - 2) = 36 ∧ (6 : ℝ) * (20 - 6) = 84 ∧ (10 : ℝ) * (20 - 10) = 100 ∧
    (14 : ℝ) * (20 - 14) = 84 ∧ (18 : ℝ) * (20 - 18) = 36 ∧
    ∀ d : ℝ, (10 + d) * (20 - (10 + d)) = (10 - d) * (20 - (10 - d)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun d => by ring⟩

/-- Razlaga 2: zmnožek števil x in y z zvezo x + y = 20 je P(x) = x(20 − x) = −x² + 20x.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#predpis-20
besedilo: »$$P(x) = x(20 - x) = -x^2 + 20x$$« -/
theorem predpis_20 (x y : ℝ) (h : x + y = 20) : x * y = x * (20 - x) ∧ x * (20 - x) = -x ^ 2 + 20 * x := by
  obtain rfl : y = 20 - x := by linarith
  exact ⟨rfl, by ring⟩

/-- Razlaga 3: dopolnjevanje do popolnega kvadrata, −x² + 20x = −(x² − 20x + 100) + 100, v oklepaju je kvadrat (x − 10)².
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#dopolnjevanje
besedilo: »$$-x^2 + 20x = -(x^2 - 20x + 100) + 100$$« -/
theorem dopolnjevanje (x : ℝ) : -x ^ 2 + 20 * x = -(x ^ 2 - 20 * x + 100) + 100 ∧
    x ^ 2 - 20 * x + 100 = (x - 10) ^ 2 := ⟨by ring, by ring⟩

/-- Razlaga 3: temenska oblika zmnožka P(x) = x(20 − x) je −(x − 10)² + 100.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#temenska-20
besedilo: »$$P(x) = -(x - 10)^2 + 100$$« -/
theorem temenska_20 (x : ℝ) : x * (20 - x) = -(x - 10) ^ 2 + 100 := by ring

/-- Razlaga 2–3: P(x) = x(20 − x) = −x² + 20x = −(x² − 20x + 100) + 100 = −(x − 10)² + 100; P(x) ≤ 100,
enakost le pri x = 10; p = −20/(2·(−1)) = 10 = (0 + 20)/2.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#vsota-20
besedilo: »Kvadrat $(x - 10)^2$ ni nikoli negativen, zato je $P(x) \le 100$. Enakost velja samo pri $x = 10$.« -/
theorem vsota_20 (x : ℝ) : x * (20 - x) = -x ^ 2 + 20 * x ∧
    -x ^ 2 + 20 * x = -(x ^ 2 - 20 * x + 100) + 100 ∧ -(x ^ 2 - 20 * x + 100) + 100 = -(x - 10) ^ 2 + 100 ∧
    x * (20 - x) ≤ 100 ∧ (x * (20 - x) = 100 ↔ x = 10) ∧ -(20 : ℝ) / (2 * (-1)) = 10 ∧
    ((0 : ℝ) + 20) / 2 = 10 := by
  obtain ⟨_, _, h3, h4, _⟩ := kvadrat_najvecji 20 x
  refine ⟨by ring, by ring, by ring, by norm_num at h3; linarith, ?_, by norm_num, by norm_num⟩
  have := h4
  norm_num at this
  exact this

/-- Razlaga 3: p = −20/(2·(−1)) = 10; ničli funkcije P(x) = x(20 − x) sta natanko 0 in 20, njuna sredina je 10; iz temenske
oblike sledi, da je P(10) res največja vrednost.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#teme-hitreje
besedilo: »Isti $x$ dobiš hitreje: $p = -\dfrac{b}{2a} = -\dfrac{20}{2 \cdot (-1)} = 10$, ali kot sredino ničel $0$ in $20$. Dopolnjevanje pa hkrati dokaže, da gre res za največjo vrednost.« -/
theorem teme_hitreje : -(20 : ℝ) / (2 * (-1)) = 10 ∧ {x : ℝ | x * (20 - x) = 0} = {0, 20} ∧ ((0 : ℝ) + 20) / 2 = 10 ∧
    (∀ x : ℝ, x * (20 - x) = -1 * (x - 10) ^ 2 + 100) ∧ IsMaxOn (fun x : ℝ => x * (20 - x)) univ 10 := by
  refine ⟨by norm_num, ?_, by norm_num, fun x => by ring, isMaxOn_iff.2 fun x _ => by nlinarith [sq_nonneg (x - 10)]⟩
  ext x; rw [Set.mem_ofPred_eq, mul_eq_zero, sub_eq_zero, eq_comm (a := (20 : ℝ)), mem_insert_iff, mem_singleton_iff]

/-- Razlaga 3, premisli: na vseh realnih številih zmnožek nima najmanjše vrednosti (P(30) = 30·(−10) =
−300, za vsak M je kakšna vrednost manjša); pri x ∈ [0, 20] je najmanjši zmnožek 0, v krajiščih.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#vsota-20-minimum
besedilo: »Če sta števili poljubni realni števili, ne. Pri $x = 30$ je drugo število $-10$ in zmnožek $-300$; pri večjem $x$ je še manjši, brez meje. Če pa morata biti števili nenegativni, je $x \in [0, 20]$ in najmanjši zmnožek je $0$, v krajiščih $x = 0$ in $x = 20$.« -/
theorem vsota_20_minimum : (30 : ℝ) * (20 - 30) = -300 ∧ (∀ M : ℝ, ∃ x : ℝ, x * (20 - x) < M) ∧
    (∀ x ∈ Icc (0 : ℝ) 20, 0 ≤ x * (20 - x)) ∧ (0 : ℝ) * (20 - 0) = 0 ∧ (20 : ℝ) * (20 - 20) = 0 := by
  refine ⟨by norm_num, fun M => ?_, fun x hx => mul_nonneg hx.1 (by linarith [hx.2]), by norm_num,
    by norm_num⟩
  obtain ⟨x, hx⟩ := (ni_drugega_ekstrema (-1) 10 100).2 (by norm_num) M
  exact ⟨x, by linarith [show x * (20 - x) = -1 * (x - 10) ^ 2 + 100 by ring]⟩

/-- Razlaga 4: pravokotnik z obsegom 40 m: stranici x in 20 − x (2(x + (20 − x)) = 40), največja ploščina
je pri x = 10: kvadrat 10 m × 10 m, 100 m².
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#obseg-40
besedilo: »Največja je pri $x = 10$: ograda je kvadrat $10\,\text{m} \times 10\,\text{m}$ s ploščino $100\,\text{m}^2$.« -/
theorem obseg_40 (x : ℝ) : 2 * (x + (20 - x)) = 40 ∧ x * (20 - x) ≤ 10 * (20 - 10) ∧ (20 : ℝ) - 10 = 10 := by
  refine ⟨by ring, ?_, by norm_num⟩
  nlinarith [sq_nonneg (x - 10)]

/-- Razlaga 5: na pasu širine 6 m je x ∈ (0, 6]; teme 10 ni v območju; največja ploščina je v krajišču:
P(x) ≤ P(6) = 6·14 = 84 za vse x ∈ (0, 6]. Premisli: P na (−∞, 10] narašča; pri pasu 12 m je teme v
območju (0, 12] in odgovor spet kvadrat 10 × 10.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#pas-6m
besedilo: »Graf kaže, da je na $(0, 6]$ največja ploščina v desnem krajišču: $P(6) = 6 \cdot 14 = 84$. Ograda meri $6\,\text{m} \times 14\,\text{m}$, ploščina je $84\,\text{m}^2$.« -/
theorem pas_6m : (10 : ℝ) ∉ Ioc 0 6 ∧ (∀ x ∈ Ioc (0 : ℝ) 6, x * (20 - x) ≤ 6 * (20 - 6)) ∧
    (6 : ℝ) * (20 - 6) = 6 * 14 ∧ (6 : ℝ) * 14 = 84 ∧
    StrictMonoOn (fun x : ℝ => x * (20 - x)) (Iic 10) ∧ (10 : ℝ) ∈ Ioc 0 12 ∧
    ∀ x ∈ Ioc (0 : ℝ) 12, x * (20 - x) ≤ 10 * (20 - 10) := by
  refine ⟨fun h => by norm_num at h, fun x hx => ?_, by norm_num, by norm_num, fun x hx y hy hxy => ?_,
    by norm_num, fun x _ => by nlinarith [sq_nonneg (x - 10)]⟩
  · nlinarith [mul_nonneg (sub_nonneg.2 hx.2) (by linarith [hx.2] : (0 : ℝ) ≤ 14 - x)]
  · simp only [mem_Iic] at hx hy
    show x * (20 - x) < y * (20 - y)
    nlinarith [mul_pos (sub_pos.2 hxy) (by linarith : (0 : ℝ) < 20 - x - y)]

/-- Razlaga 5: pogoja 0 < x in x ≤ 6 dasta območje (0, 6]; teme 10 ni v njem in med ogradami x × (20 − x) z x iz območja
ni kvadrata.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#obmocje-pas
besedilo: »Stranica $x$ leži čez pas, zato meri največ $6\,\text{m}$, hkrati mora biti pozitivna. Besedilo tako določi **definicijsko območje** $(0, 6]$. Teme pri $x = 10$ leži zunaj njega: kvadrata $10 \times 10$ ni mogoče postaviti.« -/
theorem obmocje_pas : {x : ℝ | 0 < x ∧ x ≤ 6} = Ioc 0 6 ∧ (10 : ℝ) ∉ Ioc 0 6 ∧ ¬ ∃ x ∈ Ioc (0 : ℝ) 6, x = 20 - x := by
  refine ⟨rfl, fun h => by norm_num at h, ?_⟩
  rintro ⟨x, hx, e⟩; linarith [hx.2]

/-- Razlaga 5, premisli: P(x) = x(20 − x) ima a = −1 in narašča levo od 10; (0, 6] leži levo od 10, zato je največja vrednost
pri x = 6; pri meji 12 je teme 10 v območju, odgovor je kvadrat 10 × 10.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#zakaj-krajisce
besedilo: »Funkcija $P$ ima $a = -1 < 0$, zato narašča povsod levo od temena $x = 10$. Ves interval $(0, 6]$ leži levo od $10$, torej je vsak večji $x$ boljši in najboljši je največji dovoljeni, $x = 6$. Pri meji $12\,\text{m}$ pa bi teme ležalo v območju in odgovor bi bil spet kvadrat $10 \times 10$.« -/
theorem zakaj_krajisce : (∀ x : ℝ, x * (20 - x) = -1 * x ^ 2 + 20 * x) ∧
    StrictMonoOn (fun x : ℝ => x * (20 - x)) (Iic 10) ∧ Ioc (0 : ℝ) 6 ⊆ Iic 10 ∧
    IsMaxOn (fun x : ℝ => x * (20 - x)) (Ioc 0 6) 6 ∧ (10 : ℝ) ∈ Ioc 0 12 ∧
    IsMaxOn (fun x : ℝ => x * (20 - x)) (Ioc 0 12) 10 ∧ (20 : ℝ) - 10 = 10 := by
  obtain ⟨-, h2, -, -, h5, h6, h7⟩ := pas_6m
  exact ⟨fun x => by ring, h5, fun x hx => hx.2.trans (by norm_num), isMaxOn_iff.2 h2, h6, isMaxOn_iff.2 h7, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: dve stranici x in stranica z ob steni porabijo 40 m ograje (2x + z = 40), zato je ploščina x(40 − 2x);
teme vsake kvadratne funkcije (a ≠ 0) je pri p = −b/(2a).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer1-obrazec
besedilo: »$P(x) = x(40 - 2x)$, kjer je $x$ stranica, pravokotna na steno; teme pri $p = -\dfrac{b}{2a}$« -/
theorem primer1_obrazec : (∀ x z : ℝ, 2 * x + z = 40 → x * z = x * (40 - 2 * x)) ∧
    ∀ a b c : ℝ, a ≠ 0 → ∀ x, a * x ^ 2 + b * x + c =
      a * (x - -b / (2 * a)) ^ 2 + (a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c) :=
  ⟨fun x z h => by rw [← h]; ring, fun a b c ha x => oblika a b c x ha⟩

/-- Primer 1: P(x) = x(40 − 2x) = −2x² + 40x; območje x > 0 in 40 − 2x > 0 ⇔ 0 < x < 20 (`RACUN`:
x(40 − 2x) > 0 ⇔ 0 < x < 20); p = −40/(2·(−2)) = 10; 40 − 2·10 = 20; P(10) = 10·20 = 200 je največja
vrednost (enakost le pri x = 10).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer1
besedilo: »Odgovor: prostor naj sega $10\,\text{m}$ od stene in $20\,\text{m}$ vzdolž nje; ploščina je $200\,\text{m}^2$.« -/
theorem primer1 (x : ℝ) : x * (40 - 2 * x) = -2 * x ^ 2 + 40 * x ∧
    ((0 < x ∧ 0 < 40 - 2 * x) ↔ 0 < x ∧ x < 20) ∧ (0 < x * (40 - 2 * x) ↔ 0 < x ∧ x < 20) ∧
    -(40 : ℝ) / (2 * (-2)) = 10 ∧ (40 : ℝ) - 2 * 10 = 20 ∧ (10 : ℝ) * (40 - 2 * 10) = 10 * 20 ∧
    (10 : ℝ) * 20 = 200 ∧ x * (40 - 2 * x) ≤ 200 ∧ (x * (40 - 2 * x) = 200 ↔ x = 10) := by
  refine ⟨by ring, by constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩, ⟨fun h => ?_, fun h => ?_⟩,
    by norm_num, by norm_num, by norm_num, by norm_num, by nlinarith [sq_nonneg (x - 10)],
    ⟨fun h => ?_, fun h => by subst h; norm_num⟩⟩
  · by_contra hc
    rw [not_and_or] at hc
    rcases hc with hc | hc
    · push Not at hc; nlinarith
    · push Not at hc; nlinarith
  · exact mul_pos h.1 (by linarith [h.2])
  · have : (x - 10) ^ 2 = 0 := by nlinarith
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 this
    linarith

/-- Primer 1, korak 2: ploščina prostora s stranicama x in 40 − 2x je −2x² + 40x.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer1-ploscina
besedilo: »Ploščina: $P(x) = x(40 - 2x) = -2x^2 + 40x$.« -/
theorem primer1_ploscina (x : ℝ) : x * (40 - 2 * x) = -2 * x ^ 2 + 40 * x := by ring

/-- Primer 1, korak 3: obe stranici x in 40 − 2x sta pozitivni natanko za 0 < x < 20.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer1-obmocje
besedilo: »Obe stranici morata biti pozitivni: $x > 0$ in $40 - 2x > 0$, torej $0 < x < 20$.« -/
theorem primer1_obmocje (x : ℝ) : 0 < x ∧ 0 < 40 - 2 * x ↔ 0 < x ∧ x < 20 := (primer1 x).2.1

/-- Primer 1, korak 4: p = −40/(2·(−2)) = 10 leži v (0, 20), a = −2 < 0; na območju je ploščina največja pri x = 10 in le tam.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer1-teme
besedilo: »Teme: $p = -\dfrac{40}{2 \cdot (-2)} = 10$. Leži v območju, $a = -2 < 0$, zato je tu maksimum.« -/
theorem primer1_teme : -(40 : ℝ) / (2 * (-2)) = 10 ∧ (10 : ℝ) ∈ Ioo 0 20 ∧ (-2 : ℝ) < 0 ∧
    IsMaxOn (fun x : ℝ => x * (40 - 2 * x)) (Ioo 0 20) 10 ∧
    ∀ x : ℝ, x * (40 - 2 * x) = 10 * (40 - 2 * 10) ↔ x = 10 := by
  refine ⟨by norm_num, by norm_num, by norm_num, isMaxOn_iff.2 fun x _ => by nlinarith [sq_nonneg (x - 10)], fun x => ?_⟩
  have := (primer1 x).2.2.2.2.2.2.2.2
  norm_num at this ⊢; exact this

/-- Primer 1, korak 5: pri x = 10 iz 2x + z = 40 dobimo stranico ob steni z = 20 in ploščino 10·20 = 200.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer1-mere
besedilo: »Stranica ob steni: $40 - 2 \cdot 10 = 20$; ploščina $P(10) = 10 \cdot 20 = 200$.« -/
theorem primer1_mere (z : ℝ) (h : 2 * 10 + z = 40) : z = 40 - 2 * 10 ∧ (40 : ℝ) - 2 * 10 = 20 ∧ 10 * z = 10 * 20 ∧
    (10 : ℝ) * 20 = 200 := ⟨by linarith, by norm_num, by linarith, by norm_num⟩

/-- Primer 2, obrazec: točka (x, y) z 0 < x < 8 leži na hipotenuzi (daljica od (8, 0) do (0, 6)) natanko tedaj, ko je
y/(8 − x) = 6/8.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer2-hipotenuza
besedilo: »podobna trikotnika: $\dfrac{y}{8 - x} = \dfrac{6}{8}$« -/
theorem primer2_hipotenuza (x y : ℝ) (h0 : 0 < x) (h8 : x < 8) :
    (x + y * Complex.I : ℂ) ∈ segment ℝ (8 : ℂ) (6 * Complex.I) ↔ y / (8 - x) = 6 / 8 := by
  rw [div_eq_iff (by linarith : (8 : ℝ) - x ≠ 0)]
  constructor
  · rintro ⟨a, b, -, -, hab, e⟩
    have e1 := congrArg Complex.re e
    have e2 := congrArg Complex.im e
    simp at e1 e2; linarith
  · intro h
    refine ⟨x / 8, y / 6, by positivity, by rw [h]; linarith, by rw [h]; ring, ?_⟩
    apply Complex.ext <;> simp

/-- Primer 2, korak 1: trikotnik desno od celice ima oglišča (x, 0), (8, 0), (x, y), pravi kot in kateti 8 − x in y; ker je
(x, y) na hipotenuzi, je podoben celi ploščici (0, 0), (8, 0), (0, 6), zato je y/(8 − x) = 6/8.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer2-podobnost
besedilo: »Desno od celice ostane pravokotni trikotnik s katetama $8 - x$ in $y$. Ima enake kote kot cela ploščica, zato ji je podoben: $\dfrac{y}{8 - x} = \dfrac{6}{8}$.« -/
theorem primer2_podobnost (x y : ℝ) (h0 : 0 < x) (h8 : x < 8)
    (h : (x + y * Complex.I : ℂ) ∈ segment ℝ (8 : ℂ) (6 * Complex.I)) :
    EuclideanGeometry.angle (8 : ℂ) (x : ℂ) (x + y * Complex.I) = Real.pi / 2 ∧
    dist (x : ℂ) 8 = 8 - x ∧ dist (x : ℂ) (x + y * Complex.I) = y ∧
    EuclideanGeometry.angle (x : ℂ) 8 (x + y * Complex.I) = EuclideanGeometry.angle (0 : ℂ) 8 (6 * Complex.I) ∧
    Similar ![(x : ℂ), 8, x + y * Complex.I] ![(0 : ℂ), 8, 6 * Complex.I] ∧ y / (8 - x) = 6 / 8 := by
  have r := (primer2_hipotenuza x y h0 h8).1 h
  have hy : y = 6 * ((8 - x) / 8) := by rw [div_eq_iff (by linarith : (8 : ℝ) - x ≠ 0)] at r; rw [r]; ring
  have hk : 0 < (8 - x) / 8 := by linarith
  have v : ∀ i, ![(x : ℂ), 8, x + y * Complex.I] i - 8 = ((8 - x) / 8 : ℝ) • (![(0 : ℂ), 8, 6 * Complex.I] i - 8) := by
    intro i; rw [hy]; fin_cases i <;> simp; ring
  refine ⟨?_, ?_, ?_, ?_, ?_, r⟩
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [Complex.inner]
  · rw [show (8 : ℂ) = ((8 : ℝ) : ℂ) by norm_num, Complex.dist_of_im_eq (by simp)]
    simp only [Complex.ofReal_re]; rw [Real.dist_eq, abs_sub_comm, abs_of_pos (by linarith)]
  · rw [dist_eq_norm, sub_add_cancel_left, norm_neg, norm_mul, Complex.norm_I, mul_one, Complex.norm_real,
      Real.norm_of_nonneg (by rw [hy]; positivity)]
  · have a := v 0; have b := v 2
    simp only [Matrix.cons_val] at a b
    rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, a, b,
      InnerProductGeometry.angle_smul_left_of_pos _ _ hk, InnerProductGeometry.angle_smul_right_of_pos _ _ hk]
  · refine similar_iff_exists_dist_eq.2 ⟨Real.toNNReal ((8 - x) / 8), by simpa using hk, fun i j => ?_⟩
    rw [← dist_sub_right _ _ (8 : ℂ), v, v, dist_smul₀, dist_sub_right, Real.norm_of_nonneg hk.le,
      Real.coe_toNNReal _ hk.le]

/-- Primer 2, koraka 1–2: iz y/(8 − x) = 6/8 (x ≠ 8) sledi y = 3/4·(8 − x) = 6 − 3/4·x.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer2-zveza
besedilo: »$y = \dfrac{3}{4}(8 - x) = 6 - \dfrac{3}{4}x$« -/
theorem primer2_zveza (x y : ℝ) (hx : x ≠ 8) :
    y / (8 - x) = 6 / 8 ↔ y = 3 / 4 * (8 - x) ∧ 3 / 4 * (8 - x) = 6 - 3 / 4 * x := by
  have h : (8 : ℝ) - x ≠ 0 := sub_ne_zero.mpr (Ne.symm hx)
  rw [div_eq_iff h]
  constructor
  · intro e; exact ⟨by linarith, by ring⟩
  · rintro ⟨e, -⟩; rw [e]; ring

/-- Predpostavka `primer2_zveza` se da izpolniti (x = 4, y = 3). -/
example : (3 : ℝ) / (8 - 4) = 6 / 8 := ((primer2_zveza 4 3 (by norm_num)).2 ⟨by norm_num, by norm_num⟩)

/-- Primer 2, koraki 3–6: P(x) = x(6 − 3x/4) = −3/4·x² + 6x; ničli 0 in 8, p = (0 + 8)/2 = 4 =
−6/(2·(−3/4)); y = 6 − 3/4·4 = 3; P(4) = 4·3 = 12 je največja vrednost; 12 je polovica ploščine
8·6/2 = 24; stranici sta polovici katet. Največja vrednost je dosežena le pri x = 4.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer2
besedilo: »Odgovor: celica naj meri $4\,\text{dm} \times 3\,\text{dm}$, njena ploščina je $12\,\text{dm}^2$. To je natanko polovica ploščice, ki ima $\dfrac{8 \cdot 6}{2} = 24\,\text{dm}^2$; stranici celice sta polovici katet.« -/
theorem primer2 (x : ℝ) : x * (6 - 3 / 4 * x) = -3 / 4 * x ^ 2 + 6 * x ∧ ((0 : ℝ) + 8) / 2 = 4 ∧
    -(6 : ℝ) / (2 * (-3 / 4)) = 4 ∧ (6 : ℝ) - 3 / 4 * 4 = 3 ∧ (4 : ℝ) * 3 = 12 ∧
    x * (6 - 3 / 4 * x) ≤ 12 ∧ (x * (6 - 3 / 4 * x) = 12 ↔ x = 4) ∧
    (8 : ℝ) * 6 / 2 = 24 ∧ (12 : ℝ) = 24 / 2 ∧ (4 : ℝ) = 8 / 2 ∧ (3 : ℝ) = 6 / 2 := by
  refine ⟨by ring, by norm_num, by norm_num, by norm_num, by norm_num, by nlinarith [sq_nonneg (x - 4)],
    ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show x * (6 - 3 / 4 * x) = -3 / 4 * (x - 4) ^ 2 + 12 by ring]
  exact le_v_temenu _ _ _ _ (by norm_num)

/-- Primer 2, korak 4: ničli ploščine P(x) = x(6 − ¾x) sta natanko 0 in 8, sredina je 4; ker je −¾ < 0, je pri x = 4 maksimum.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer2-teme
besedilo: »Ničli funkcije sta $0$ in $8$, teme leži na sredini: $p = \dfrac{0 + 8}{2} = 4$. Ker je $a = -\dfrac{3}{4} < 0$, je tam maksimum.« -/
theorem primer2_teme : {x : ℝ | x * (6 - 3 / 4 * x) = 0} = {0, 8} ∧ ((0 : ℝ) + 8) / 2 = 4 ∧ (-3 / 4 : ℝ) < 0 ∧
    IsMaxOn (fun x : ℝ => x * (6 - 3 / 4 * x)) (Ioo 0 8) 4 := by
  refine ⟨?_, by norm_num, by norm_num, isMaxOn_iff.2 fun x _ => by nlinarith [sq_nonneg (x - 4)]⟩
  ext x; rw [Set.mem_ofPred_eq, mul_eq_zero, mem_insert_iff, mem_singleton_iff]
  exact or_congr_right ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩

/-- Primer 2, korak 5: pri x = 4 iz zveze y = 6 − ¾x dobimo y = 3 in ploščino xy = 4·3 = 12.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer2-mere
besedilo: »$y = 6 - \dfrac{3}{4} \cdot 4 = 3$ in $P(4) = 4 \cdot 3 = 12$.« -/
theorem primer2_mere (x y : ℝ) (hx : x = 4) (hy : y = 6 - 3 / 4 * x) :
    y = 6 - 3 / 4 * 4 ∧ (6 : ℝ) - 3 / 4 * 4 = 3 ∧ x * y = 4 * 3 ∧ (4 : ℝ) * 3 = 12 := by
  subst hx; exact ⟨hy, by norm_num, by rw [hy]; norm_num, by norm_num⟩

/-- Primer 2 (območje): pozitivni stranici x > 0 in y = 6 − 3/4·x > 0 ⇔ 0 < x < 8.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer2-obmocje
besedilo: »Območje: $0 < x < 8$.« -/
theorem primer2_obmocje (x : ℝ) : (0 < x ∧ 0 < 6 - 3 / 4 * x) ↔ 0 < x ∧ x < 8 := by
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩

/-- Primer 3, obrazec: če vsak od n obiskovalcev plača ceno x, je prihodek x·n; pri n = N(x) je to x·N(x).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3-obrazec
besedilo: »$R(x) = x \cdot N(x)$, kjer je $N(x)$ število obiskovalcev pri ceni $x$« -/
theorem primer3_obrazec (N : ℝ → ℝ) (x : ℝ) (n : ℕ) (h : N x = n) : ∑ _i : Fin n, x = x * N x := by
  rw [h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_comm]

/-- Primer 3, koraki 1–3: N(x) = 300 − 20(x − 8) = 460 − 20x, N(8) = 300; R(x) = x(460 − 20x) = −20x² + 460x;
območje x ≥ 0 in 460 − 20x ≥ 0 ⇔ x ∈ [0, 23].
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3-model
besedilo: »$N(x) = 300 - 20(x - 8) = 460 - 20x$ ljudi. Kontrola: $N(8) = 300$. Formula velja tudi za pocenitev: pri $x < 8$ je $x - 8 < 0$, zato pride več kot $300$ ljudi. 2. Prihodek: $R(x) = x(460 - 20x) = -20x^2 + 460x$. 3. Območje: cena ni negativna in obiskovalcev ni manj kot nič: $460 - 20x \ge 0$, torej $x \in [0, 23]$.« -/
theorem primer3_model (x : ℝ) : 300 - 20 * (x - 8) = 460 - 20 * x ∧ (460 : ℝ) - 20 * 8 = 300 ∧
    (x < 8 → 300 < 460 - 20 * x) ∧ x * (460 - 20 * x) = -20 * x ^ 2 + 460 * x ∧
    ((0 ≤ x ∧ 0 ≤ 460 - 20 * x) ↔ x ∈ Icc 0 23) := by
  refine ⟨by ring, by norm_num, fun h => by linarith, by ring, ?_⟩
  rw [mem_Icc]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩

/-- Primer 3, korak 1: edina funkcija oblike N(x) = m + kx z N(8) = 300, ki se pri vsakem evru podražitve zmanjša za 20, je
N(x) = 300 − 20(x − 8) = 460 − 20x; za x < 8 je x − 8 < 0 in N(x) > 300.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3-n
besedilo: »Pri ceni $x$ evrov je vstopnica za $x - 8$ evrov dražja, zato pride $N(x) = 300 - 20(x - 8) = 460 - 20x$ ljudi. Kontrola: $N(8) = 300$. Formula velja tudi za pocenitev: pri $x < 8$ je $x - 8 < 0$, zato pride več kot $300$ ljudi.« -/
theorem primer3_n (m k : ℝ) (h8 : m + k * 8 = 300) (h : ∀ x : ℝ, m + k * (x + 1) = m + k * x - 20) (x : ℝ) :
    m + k * x = 300 - 20 * (x - 8) ∧ 300 - 20 * (x - 8) = 460 - 20 * x ∧ (460 : ℝ) - 20 * 8 = 300 ∧
    (x < 8 → x - 8 < 0 ∧ 300 < m + k * x) := by
  have hk : k = -20 := by linarith [h 0]
  have hm : m = 460 := by rw [hk] at h8; linarith
  subst hk hm
  exact ⟨by ring, by ring, by norm_num, fun g => ⟨by linarith, by linarith⟩⟩

/-- Primer 3, korak 2: prihodek R(x) = x·N(x) z N(x) = 460 − 20x je −20x² + 460x.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3-prihodek
besedilo: »Prihodek: $R(x) = x(460 - 20x) = -20x^2 + 460x$.« -/
theorem primer3_prihodek (x : ℝ) : x * (460 - 20 * x) = -20 * x ^ 2 + 460 * x := by ring

/-- Primer 3, korak 3: cena x ≥ 0 in število obiskovalcev 460 − 20x ≥ 0 dasta natanko območje [0, 23].
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3-obmocje
besedilo: »Območje: cena ni negativna in obiskovalcev ni manj kot nič: $460 - 20x \ge 0$, torej $x \in [0, 23]$.« -/
theorem primer3_obmocje : {x : ℝ | 0 ≤ x ∧ 0 ≤ 460 - 20 * x} = Icc 0 23 := by ext x; exact (primer3_model x).2.2.2.2

/-- Primer 3 a): p = −460/(2·(−20)) = 11,5 ∈ [0, 23], a = −20 < 0, na območju je prihodek največji pri 11,5; takrat pride 230
ljudi, prihodek je 11,5·230 = 2645.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3-teme
besedilo: »a) Teme: $p = -\dfrac{460}{2 \cdot (-20)} = 11{,}5$ leži v območju, $a < 0$ pomeni maksimum. Takrat pride $460 - 20 \cdot 11{,}5 = 230$ ljudi in $R(11{,}5) = 11{,}5 \cdot 230 = 2645$.« -/
theorem primer3_teme : -(460 : ℝ) / (2 * (-20)) = 11.5 ∧ (11.5 : ℝ) ∈ Icc 0 23 ∧ (-20 : ℝ) < 0 ∧
    IsMaxOn (fun x : ℝ => x * (460 - 20 * x)) (Icc 0 23) 11.5 ∧ (460 : ℝ) - 20 * 11.5 = 230 ∧
    (11.5 : ℝ) * (460 - 20 * 11.5) = 11.5 * 230 ∧ (11.5 : ℝ) * 230 = 2645 := by
  refine ⟨by norm_num, by norm_num, by norm_num, isMaxOn_iff.2 fun x _ => ?_, by norm_num, by norm_num, by norm_num⟩
  nlinarith [sq_nonneg (x - 11.5)]

/-- Primer 3 a): zdajšnji prihodek R(8) = 8·300 = 2400, pri 11,5 € pa je R(11,5) za 245 večji (R(x) = x(460 − 20x)).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3-razlika
besedilo: »a) Zdaj zaslužijo $8 \cdot 300 = 2400$ evrov, s podražitvijo bi zaslužili $245\,€$ več.« -/
theorem primer3_razlika : (8 : ℝ) * (460 - 20 * 8) = 8 * 300 ∧ (8 : ℝ) * 300 = 2400 ∧
    (11.5 : ℝ) * (460 - 20 * 11.5) - 8 * (460 - 20 * 8) = 245 := by norm_num

/-- Primer 3 a): p = −460/(2·(−20)) = 11,5 ∈ [0, 23]; N(11,5) = 230, R(11,5) = 11,5·230 = 2645 je
največji prihodek (dosežen le pri x = 11,5); zdaj 8·300 = 2400, razlika 245.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3a
besedilo: »a) Teme: $p = -\dfrac{460}{2 \cdot (-20)} = 11{,}5$ leži v območju, $a < 0$ pomeni maksimum. Takrat pride $460 - 20 \cdot 11{,}5 = 230$ ljudi in $R(11{,}5) = 11{,}5 \cdot 230 = 2645$. 5. a) Zdaj zaslužijo $8 \cdot 300 = 2400$ evrov, s podražitvijo bi zaslužili $245\,€$ več.« -/
theorem primer3a : -(460 : ℝ) / (2 * (-20)) = 11.5 ∧ (11.5 : ℝ) ∈ Icc 0 23 ∧ (460 : ℝ) - 20 * 11.5 = 230 ∧
    (11.5 : ℝ) * 230 = 2645 ∧ (∀ x : ℝ, x * (460 - 20 * x) ≤ 2645) ∧
    (∀ x : ℝ, x * (460 - 20 * x) = 2645 ↔ x = 11.5) ∧ (8 : ℝ) * 300 = 2400 ∧
    (2645 : ℝ) - 2400 = 245 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun x => by nlinarith [sq_nonneg (x - 11.5)],
    fun x => ?_, by norm_num, by norm_num⟩
  rw [show x * (460 - 20 * x) = -20 * (x - 11.5) ^ 2 + 2645 by ring]
  exact le_v_temenu _ _ _ _ (by norm_num)

/-- Primer 3 b): na [0, 10] teme 11,5 ni; R narašča levo od temena, največji prihodek je v krajišču
x = 10: N(10) = 460 − 200 = 260, R(10) = 10·260 = 2600 ≥ R(x); R(0) = 0.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3b
besedilo: »b) Novo območje je $[0, 10]$ in teme $11{,}5$ leži zunaj. Ves interval je levo od temena, kjer $R$ narašča, zato je največji prihodek v krajišču $x = 10$. 7. b) $N(10) = 460 - 200 = 260$ in $R(10) = 10 \cdot 260 = 2600$. V drugem krajišču je $R(0) = 0$, kar je manj.« -/
theorem primer3b : (11.5 : ℝ) ∉ Icc 0 10 ∧ (∀ x ∈ Icc (0 : ℝ) 10, x * (460 - 20 * x) ≤ 2600) ∧
    (460 : ℝ) - 20 * 10 = 460 - 200 ∧ (460 : ℝ) - 200 = 260 ∧ (10 : ℝ) * 260 = 2600 ∧
    (0 : ℝ) * (460 - 20 * 0) = 0 ∧ StrictMonoOn (fun x : ℝ => x * (460 - 20 * x)) (Icc 0 10) := by
  refine ⟨fun h => by norm_num at h, fun x hx => ?_, by norm_num, by norm_num, by norm_num, by norm_num,
    fun x hx y hy hxy => ?_⟩
  · nlinarith [mul_nonneg (sub_nonneg.2 hx.2) (by linarith [hx.2] : (0 : ℝ) ≤ 13 - x)]
  · show x * (460 - 20 * x) < y * (460 - 20 * y)
    nlinarith [mul_pos (sub_pos.2 hxy) (by linarith [hx.2, hy.2] : (0 : ℝ) < 460 - 20 * x - 20 * y)]

/-- Primer 3 b): 11,5 ∉ [0, 10]; R levo od temena 11,5 strogo narašča, [0, 10] leži tam, zato je R na [0, 10] največji pri x = 10.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3-krajisce
besedilo: »b) Novo območje je $[0, 10]$ in teme $11{,}5$ leži zunaj. Ves interval je levo od temena, kjer $R$ narašča, zato je največji prihodek v krajišču $x = 10$.« -/
theorem primer3_krajisce : (11.5 : ℝ) ∉ Icc 0 10 ∧ Icc (0 : ℝ) 10 ⊆ Iic 11.5 ∧
    StrictMonoOn (fun x : ℝ => x * (460 - 20 * x)) (Iic 11.5) ∧
    IsMaxOn (fun x : ℝ => x * (460 - 20 * x)) (Icc 0 10) 10 := by
  have m : StrictMonoOn (fun x : ℝ => x * (460 - 20 * x)) (Iic 11.5) := by
    have e : (fun x : ℝ => x * (460 - 20 * x)) = fun x => -20 * (x - 11.5) ^ 2 + 2645 := by funext x; ring
    rw [e]; exact ((veji _ _ _).2 (by norm_num)).1
  have s : Icc (0 : ℝ) 10 ⊆ Iic 11.5 := fun x hx => hx.2.trans (by norm_num)
  exact ⟨primer3b.1, s, m, isMaxOn_iff.2 fun x hx =>
    m.monotoneOn (s hx) (s (right_mem_Icc.2 (by norm_num))) hx.2⟩

/-- Primer 3 b): N(10) = 460 − 20·10 = 260, R(10) = 10·N(10) = 2600; v krajišču 0 je R(0) = 0 < R(10).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer3-vrednosti
besedilo: »b) $N(10) = 460 - 200 = 260$ in $R(10) = 10 \cdot 260 = 2600$. V drugem krajišču je $R(0) = 0$, kar je manj.« -/
theorem primer3_vrednosti : (460 : ℝ) - 20 * 10 = 460 - 200 ∧ (460 : ℝ) - 200 = 260 ∧
    (10 : ℝ) * (460 - 20 * 10) = 10 * 260 ∧ (10 : ℝ) * 260 = 2600 ∧ (0 : ℝ) * (460 - 20 * 0) = 0 ∧
    (0 : ℝ) * (460 - 20 * 0) < 10 * (460 - 20 * 10) := by norm_num

/-- Primer 4, obrazec: zmnožek števil z razliko 8 (y − x = 8) je x(x + 8), dopolnitev do kvadrata da (x + 4)² − 16.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer4-obrazec
besedilo: »$P(x) = x(x + 8)$; temenska oblika z dopolnjevanjem do popolnega kvadrata« -/
theorem primer4_obrazec (x y : ℝ) (h : y - x = 8) : x * y = x * (x + 8) ∧ x * (x + 8) = (x + 4) ^ 2 - 16 := by
  obtain rfl : y = x + 8 := by linarith
  exact ⟨rfl, by ring⟩

/-- Primer 4, korak 1: če je x manjše od števil z razliko 8, je večje x + 8, zmnožek pa x(x + 8) = x² + 8x.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer4-zmnozek
besedilo: »Manjše število označimo z $x$, večje je $x + 8$. Zmnožek: $P(x) = x(x + 8) = x^2 + 8x$.« -/
theorem primer4_zmnozek (x y : ℝ) (hxy : x < y) (h : |x - y| = 8) :
    y = x + 8 ∧ x * y = x * (x + 8) ∧ x * (x + 8) = x ^ 2 + 8 * x := by
  rw [abs_of_neg (by linarith)] at h
  obtain rfl : y = x + 8 := by linarith
  exact ⟨rfl, rfl, by ring⟩

/-- Primer 4, korak 2: vsako realno število x da par x, x + 8 z razliko 8; a = 1 > 0, zato P(x) = x² + 8x levo od −4 pada in
desno narašča (odprta navzgor), v temenu −4 je najmanjša vrednost.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer4-navzgor
besedilo: »Območje so vsa realna števila. Ker je $a = 1 > 0$, je parabola odprta navzgor in teme da najmanjšo vrednost.« -/
theorem primer4_navzgor : (∀ x : ℝ, x + 8 - x = 8) ∧ (0 : ℝ) < 1 ∧ StrictAntiOn (fun x : ℝ => x ^ 2 + 8 * x) (Iic (-4)) ∧
    StrictMonoOn (fun x : ℝ => x ^ 2 + 8 * x) (Ici (-4)) ∧ IsMinOn (fun x : ℝ => x ^ 2 + 8 * x) univ (-4) := by
  have h := navzgor 1 8 0 one_pos
  norm_num at h
  exact ⟨fun x => by ring, one_pos, h⟩

/-- Primer 4: P(x) = x(x + 8) = x² + 8x = (x + 4)² − 16; najmanjši zmnožek −16 pri x = −4 in le tam (števili −4 in 4).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#primer4
besedilo: »$x^2 + 8x = (x + 4)^2 - 16$, teme je $T(-4, -16)$. Števili sta $-4$ in $4$, najmanjši zmnožek je $-16$. Negativen je, ker imata števili različna predznaka.« -/
theorem primer4 (x : ℝ) : x * (x + 8) = x ^ 2 + 8 * x ∧ x ^ 2 + 8 * x = (x + 4) ^ 2 - 16 ∧
    -16 ≤ x * (x + 8) ∧ (x * (x + 8) = -16 ↔ x = -4) ∧ (-4 : ℝ) * (-4 + 8) = -16 ∧ (-4 : ℝ) + 8 = 4 := by
  refine ⟨by ring, by ring, by nlinarith [sq_nonneg (x + 4)], ?_, by norm_num, by norm_num⟩
  rw [show x * (x + 8) = 1 * (x - -4) ^ 2 + -16 by ring]
  exact le_v_temenu _ _ _ _ one_ne_zero

/-! ## Pogoste napake -/

/-- Pogoste napake 5, Preveri se 1: P(9) = 99 in P(11) = 99 sta manjša od P(10) = 100, a to ni dokaz;
dokaz je P(x) = 100 − (x − 10)² ≤ 100; ničli P sta 0 in 20.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#napaka-tabela
besedilo: »Iz $P(9) < P(10)$ in $P(11) < P(10)$ še ne sledi, da je $10$ najboljši: med števili, ki jih nisi poskusil, bi lahko bilo boljše. Dokaz da temenska oblika $P(x) = -(x - 10)^2 + 100$ ali formula za teme skupaj s predznakom $a$.« -/
theorem napaka_tabela (x : ℝ) : (9 : ℝ) * (20 - 9) = 99 ∧ (11 : ℝ) * (20 - 11) = 99 ∧
    x * (20 - x) = 100 - (x - 10) ^ 2 ∧ (x * (20 - x) = 0 ↔ x = 0 ∨ x = 20) := by
  refine ⟨by norm_num, by norm_num, by ring, ?_⟩
  rw [mul_eq_zero, sub_eq_zero, eq_comm (a := (20 : ℝ))]

/-- Pogoste napake 2: zmnožek x·y ni odvisen le od x (ni funkcije g z x·y = g(x) za vse x, y); z zvezo x + y = 20 pa je
x·y = x(20 − x).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#dve-neznanki
besedilo: »$P = x \cdot y$ ni funkcija ene spremenljivke« -/
theorem dve_neznanki : (¬ ∃ g : ℝ → ℝ, ∀ x y : ℝ, x * y = g x) ∧
    ∀ x y : ℝ, x + y = 20 → x * y = x * (20 - x) := by
  refine ⟨fun ⟨g, h⟩ => ?_, fun x y h => (predpis_20 x y h).1⟩
  have a := h 1 0; have b := h 1 1
  norm_num at a b; linarith

/-- Pogoste napake 3: pri obsegu 40 m sta stranici x in 20 − x (ne 40 − x: 2(x + (40 − x)) = 80 ≠ 40).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#napaka-zveza
besedilo: »Pri obsegu $40\,\text{m}$ stranici nista $x$ in $40 - x$, ampak $x$ in $20 - x$, ker obseg šteje vsako stranico dvakrat.« -/
theorem napaka_zveza (x : ℝ) : 2 * (x + (20 - x)) = 40 ∧ 2 * (x + (40 - x)) ≠ 40 := by
  constructor <;> norm_num

/-! ## Za maturo -/

/-- Oglišča kvadra: koordinate (spredaj/zadaj, levo/desno, spodaj/zgoraj). -/
abbrev Ogl := Bool × Bool × Bool

/-- Vodoravni robovi kvadra (dno in zgornja ploskev): pari oglišč na isti višini, ki se razlikujejo v natanko eni vodoravni
koordinati (prvo oglišče ima tam `false`). -/
def vodoravni : Finset (Ogl × Ogl) := {r | r.1.2.2 = r.2.2.2 ∧
  ((r.1.1 = false ∧ r.2.1 = true ∧ r.1.2.1 = r.2.2.1) ∨ (r.1.1 = r.2.1 ∧ r.1.2.1 = false ∧ r.2.2.1 = true))}

/-- Navpični robovi kvadra: pari oglišč, ki se razlikujejo le po višini. -/
def navpicni : Finset (Ogl × Ogl) := {r | r.1.1 = r.2.1 ∧ r.1.2.1 = r.2.2.1 ∧ r.1.2.2 = false ∧ r.2.2.2 = true}

/-- Za maturo, naloga 1 a): dno in zgornja ploskev imata 8 robov dolžine x, navpični robovi dolžine h so 4 (preštevanje robov);
skupna dolžina robov je 6 natanko tedaj, ko je 8x + 4h = 6, to pa natanko tedaj, ko je h = 1,5 − 2x.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1-robovi
besedilo: »a) Dno in zgornja ploskev imata skupaj $8$ robov dolžine $x$, navpičnih robov dolžine $h$ je $4$. Iz $8x + 4h = 6$ sledi $h = 1{,}5 - 2x$.« -/
theorem matura1_robovi (x h : ℝ) : vodoravni.card = 8 ∧ navpicni.card = 4 ∧
    (∑ _r ∈ vodoravni, x + ∑ _r ∈ navpicni, h = 6 ↔ 8 * x + 4 * h = 6) ∧ (8 * x + 4 * h = 6 ↔ h = 1.5 - 2 * x) := by
  have a : vodoravni.card = 8 := by decide
  have b : navpicni.card = 4 := by decide
  refine ⟨a, b, ?_, by constructor <;> intro e <;> linarith⟩
  rw [Finset.sum_const, Finset.sum_const, a, b, nsmul_eq_mul, nsmul_eq_mul]; norm_num

/-- Za maturo, naloga 1 a): steklo je zgornja ploskev x² in štiri stranske ploskve xh; z 8x + 4h = 6 je
S(x) = x² + 4x(1,5 − 2x) = x² + 6x − 8x² = −7x² + 6x.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1-steklo
besedilo: »a) Steklo sestavljajo zgornja ploskev $x^2$ in štiri stranske ploskve $xh$, zato $S(x) = x^2 + 4x(1{,}5 - 2x) = x^2 + 6x - 8x^2 = -7x^2 + 6x$.« -/
theorem matura1_steklo (x h : ℝ) (e : 8 * x + 4 * h = 6) :
    x ^ 2 + ∑ _i : Fin 4, x * h = x ^ 2 + 4 * x * (1.5 - 2 * x) ∧
    x ^ 2 + 4 * x * (1.5 - 2 * x) = x ^ 2 + 6 * x - 8 * x ^ 2 ∧ x ^ 2 + 6 * x - 8 * x ^ 2 = -7 * x ^ 2 + 6 * x := by
  obtain rfl : h = 1.5 - 2 * x := by linarith
  refine ⟨?_, by ring, by ring⟩
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; push_cast; ring

/-- Za maturo, naloga 1 a): pri 8x + 4h = 6 sta x in h pozitivna natanko za 0 < x < 0,75.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1-obmocje
besedilo: »a) Mora biti $x > 0$ in $h > 0$, torej $1{,}5 - 2x > 0$ oziroma $x < 0{,}75$. Model je smiseln za $0 < x < 0{,}75$.« -/
theorem matura1_obmocje (x h : ℝ) (e : 8 * x + 4 * h = 6) :
    (0 < x ∧ 0 < h ↔ 0 < x ∧ 0 < 1.5 - 2 * x) ∧ (0 < 1.5 - 2 * x ↔ x < 0.75) ∧ (0 < x ∧ 0 < h ↔ 0 < x ∧ x < 0.75) := by
  obtain rfl : h = 1.5 - 2 * x := by linarith
  have k : 0 < 1.5 - 2 * x ↔ x < 0.75 := by constructor <;> intro g <;> linarith
  exact ⟨Iff.rfl, k, and_congr_right fun _ => k⟩

/-- Za maturo, naloga 1 a): 8x + 4h = 6 ⇔ h = 1,5 − 2x; S(x) = x² + 4x(1,5 − 2x) = x² + 6x − 8x² = −7x² + 6x;
model je smiseln za x > 0 in h > 0, tj. 0 < x < 0,75 (`RACUN`: x(3/2 − 2x) > 0 ⇔ 0 < x < 3/4).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1a
besedilo: »Iz $8x + 4h = 6$ sledi $h = 1{,}5 - 2x$. 2. a) Steklo sestavljajo zgornja ploskev $x^2$ in štiri stranske ploskve $xh$, zato $S(x) = x^2 + 4x(1{,}5 - 2x) = x^2 + 6x - 8x^2 = -7x^2 + 6x$. 3. a) Mora biti $x > 0$ in $h > 0$, torej $1{,}5 - 2x > 0$ oziroma $x < 0{,}75$. Model je smiseln za $0 < x < 0{,}75$.« -/
theorem matura1a (x h : ℝ) : (8 * x + 4 * h = 6 ↔ h = 1.5 - 2 * x) ∧
    x ^ 2 + 4 * x * (1.5 - 2 * x) = x ^ 2 + 6 * x - 8 * x ^ 2 ∧ x ^ 2 + 6 * x - 8 * x ^ 2 = -7 * x ^ 2 + 6 * x ∧
    ((0 < x ∧ 0 < 1.5 - 2 * x) ↔ 0 < x ∧ x < 0.75) ∧ (0 < x * (3 / 2 - 2 * x) ↔ 0 < x ∧ x < 3 / 4) := by
  refine ⟨by constructor <;> intro e <;> linarith, by ring, by ring,
    by constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩, ⟨fun e => ?_, fun e => ?_⟩⟩
  · by_contra hc
    rw [not_and_or] at hc
    rcases hc with hc | hc
    · push Not at hc; nlinarith
    · push Not at hc; nlinarith
  · exact mul_pos e.1 (by linarith [e.2])

/-- Za maturo, naloga 1 b): a = −7 < 0, teme x = −6/(2·(−7)) = 3/7 ≈ 0,43 ∈ (0; 0,75); S(3/7) = 9/7 ≈ 1,29
je največja ploščina (dosežena le pri x = 3/7).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1b
besedilo: »b) Vodilni koeficient $-7$ je negativen, zato je v temenu maksimum. Teme: $x = -\dfrac{6}{2 \cdot (-7)} = \dfrac{3}{7} = 0{,}42857\ldots$, kar leži v območju; $x \doteq 0{,}43\,\text{m}$. 5. b) Največja ploščina: $S\left(\dfrac{3}{7}\right) = \dfrac{9}{7} = 1{,}28571\ldots$, torej $S \doteq 1{,}29\,\text{m}^2$.« -/
theorem matura1b : -(6 : ℝ) / (2 * (-7)) = 3 / 7 ∧ (3 / 7 : ℝ) ∈ Ioo 0 0.75 ∧
    |(3 / 7 : ℝ) - 0.43| < 0.005 ∧ |(3 / 7 : ℝ) - 0.42857| < 0.000005 ∧
    -7 * (3 / 7 : ℝ) ^ 2 + 6 * (3 / 7) = 9 / 7 ∧ |(9 / 7 : ℝ) - 1.29| < 0.005 ∧
    |(9 / 7 : ℝ) - 1.28571| < 0.000005 ∧ (∀ x : ℝ, -7 * x ^ 2 + 6 * x ≤ 9 / 7) ∧
    ∀ x : ℝ, -7 * x ^ 2 + 6 * x = 9 / 7 ↔ x = 3 / 7 := by
  refine ⟨by norm_num, by norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, by norm_num,
    by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, fun x => by nlinarith [sq_nonneg (x - 3 / 7)],
    fun x => ?_⟩
  rw [show -7 * x ^ 2 + 6 * x = -7 * (x - 3 / 7) ^ 2 + 9 / 7 by ring]
  exact le_v_temenu _ _ _ _ (by norm_num)

/-- Za maturo, naloga 1 c): na (0; 0,35] (levo od temena 3/7) S narašča, največja ploščina je
S(0,35) = −7·0,1225 + 2,1 = 1,2425 ≈ 1,24; višina h = 1,5 − 2·0,35 = 0,8.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1c
besedilo: »c) Interval $(0; 0{,}35]$ leži levo od temena $0{,}43$, kjer $S$ narašča, saj je parabola odprta navzdol. Največja ploščina je zato v krajišču $x = 0{,}35$: $S(0{,}35) = -7 \cdot 0{,}1225 + 2{,}1 = 1{,}2425$, torej $S \doteq 1{,}24\,\text{m}^2$. 7. c) Višina: $h = 1{,}5 - 2 \cdot 0{,}35 = 0{,}8\,\text{m}$.« -/
theorem matura1c : (0.35 : ℝ) < 3 / 7 ∧ (∀ x ∈ Ioc (0 : ℝ) 0.35, -7 * x ^ 2 + 6 * x ≤ -7 * 0.35 ^ 2 + 6 * 0.35) ∧
    -7 * (0.35 : ℝ) ^ 2 + 6 * 0.35 = -7 * 0.1225 + 2.1 ∧ -7 * (0.1225 : ℝ) + 2.1 = 1.2425 ∧
    |(1.2425 : ℝ) - 1.24| < 0.005 ∧ (1.5 : ℝ) - 2 * 0.35 = 0.8 ∧
    StrictMonoOn (fun x : ℝ => -7 * x ^ 2 + 6 * x) (Ioc 0 0.35) := by
  refine ⟨by norm_num, fun x hx => ?_, by norm_num, by norm_num, by rw [abs_lt]; norm_num, by norm_num,
    fun x hx y hy hxy => ?_⟩
  · nlinarith [mul_nonneg (sub_nonneg.2 hx.2) (by linarith [hx.2] : (0 : ℝ) ≤ 71 / 140 - x)]
  · show -7 * x ^ 2 + 6 * x < -7 * y ^ 2 + 6 * y
    nlinarith [mul_pos (sub_pos.2 hxy) (by linarith [hx.2, hy.2] : (0 : ℝ) < 6 - 7 * x - 7 * y)]

/-- Za maturo, naloga 1 b): −7 < 0, teme x = −6/(2·(−7)) = 3/7 = 0,42857… leži v (0; 0,75), zaokroženo 0,43; tam je S na območju
največja.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1-teme
besedilo: »b) Vodilni koeficient $-7$ je negativen, zato je v temenu maksimum. Teme: $x = -\dfrac{6}{2 \cdot (-7)} = \dfrac{3}{7} = 0{,}42857\ldots$, kar leži v območju; $x \doteq 0{,}43\,\text{m}$.« -/
theorem matura1_teme : (-7 : ℝ) < 0 ∧ -(6 : ℝ) / (2 * (-7)) = 3 / 7 ∧ (0.42857 : ℝ) < 3 / 7 ∧ (3 / 7 : ℝ) < 0.42858 ∧
    (3 / 7 : ℝ) ∈ Ioo 0 0.75 ∧ |(3 / 7 : ℝ) - 0.43| < 0.005 ∧
    IsMaxOn (fun x : ℝ => -7 * x ^ 2 + 6 * x) (Ioo 0 0.75) (3 / 7) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by rw [abs_lt]; norm_num,
    isMaxOn_iff.2 fun x _ => by nlinarith [sq_nonneg (x - 3 / 7)]⟩

/-- Za maturo, naloga 1 b): S(3/7) = −7·(3/7)² + 6·3/7 = 9/7 = 1,28571…, zaokroženo 1,29, je največja vrednost.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1-najvec
besedilo: »b) Največja ploščina: $S\left(\dfrac{3}{7}\right) = \dfrac{9}{7} = 1{,}28571\ldots$, torej $S \doteq 1{,}29\,\text{m}^2$.« -/
theorem matura1_najvec : -7 * (3 / 7 : ℝ) ^ 2 + 6 * (3 / 7) = 9 / 7 ∧ (1.28571 : ℝ) < 9 / 7 ∧ (9 / 7 : ℝ) < 1.28572 ∧
    |(9 / 7 : ℝ) - 1.29| < 0.005 ∧ ∀ x : ℝ, -7 * x ^ 2 + 6 * x ≤ 9 / 7 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by rw [abs_lt]; norm_num, matura1b.2.2.2.2.2.2.2.1⟩

/-- Za maturo, naloga 1 c): (0; 0,35] leži levo od temena 3/7 ≈ 0,43, kjer S strogo narašča; največja ploščina je zato v
krajišču: S(0,35) = −7·0,1225 + 2,1 = 1,2425 ≈ 1,24.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1-polica
besedilo: »c) Interval $(0; 0{,}35]$ leži levo od temena $0{,}43$, kjer $S$ narašča, saj je parabola odprta navzdol. Največja ploščina je zato v krajišču $x = 0{,}35$: $S(0{,}35) = -7 \cdot 0{,}1225 + 2{,}1 = 1{,}2425$, torej $S \doteq 1{,}24\,\text{m}^2$.« -/
theorem matura1_polica : Ioc (0 : ℝ) 0.35 ⊆ Iic (3 / 7) ∧ |(3 / 7 : ℝ) - 0.43| < 0.005 ∧
    StrictMonoOn (fun x : ℝ => -7 * x ^ 2 + 6 * x) (Iic (3 / 7)) ∧
    IsMaxOn (fun x : ℝ => -7 * x ^ 2 + 6 * x) (Ioc 0 0.35) 0.35 ∧
    -7 * (0.35 : ℝ) ^ 2 + 6 * 0.35 = -7 * 0.1225 + 2.1 ∧ -7 * (0.1225 : ℝ) + 2.1 = 1.2425 ∧
    |(1.2425 : ℝ) - 1.24| < 0.005 := by
  refine ⟨fun x hx => hx.2.trans (by norm_num), by rw [abs_lt]; norm_num, ?_, isMaxOn_iff.2 matura1c.2.1, by norm_num,
    by norm_num, by rw [abs_lt]; norm_num⟩
  have e : (fun x : ℝ => -7 * x ^ 2 + 6 * x) = fun x => -7 * (x - 3 / 7) ^ 2 + 9 / 7 := by funext x; ring
  rw [e]; exact ((veji _ _ _).2 (by norm_num)).1

/-- Za maturo, naloga 1 c): pri x = 0,35 iz 8x + 4h = 6 sledi h = 1,5 − 2·0,35 = 0,8.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1-visina
besedilo: »c) Višina: $h = 1{,}5 - 2 \cdot 0{,}35 = 0{,}8\,\text{m}$.« -/
theorem matura1_visina (h : ℝ) (e : 8 * 0.35 + 4 * h = 6) : h = 1.5 - 2 * 0.35 ∧ (1.5 : ℝ) - 2 * 0.35 = 0.8 :=
  ⟨by linarith, by norm_num⟩

/-- Za maturo, naloga 1, odgovor (8x + 4h = 6, S = x² + 4xh): mere so pozitivne natanko za 0 < x < 0,75; S je največja pri
x = 3/7 ≈ 0,43, vrednost ≈ 1,29; na polici (x ≤ 0,35) je S največ 1,2425 ≈ 1,24, dosežena pri x = 0,35 in h = 0,8.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura1-odgovor
besedilo: »model je smiseln za $0 < x < 0{,}75$; največ stekla, $1{,}29\,\text{m}^2$, ima rastlinjak z robom dna $0{,}43\,\text{m}$; na polici ima največ $1{,}24\,\text{m}^2$ stekla pri robu dna $0{,}35\,\text{m}$ in višini $0{,}8\,\text{m}$.« -/
theorem matura1_odgovor (x h : ℝ) (e : 8 * x + 4 * h = 6) : (0 < x ∧ 0 < h ↔ 0 < x ∧ x < 0.75) ∧
    x ^ 2 + 4 * x * h ≤ 9 / 7 ∧ (x ^ 2 + 4 * x * h = 9 / 7 ↔ x = 3 / 7) ∧ |(3 / 7 : ℝ) - 0.43| < 0.005 ∧
    |(9 / 7 : ℝ) - 1.29| < 0.005 ∧ (0 < x → x ≤ 0.35 → x ^ 2 + 4 * x * h ≤ 1.2425) ∧ |(1.2425 : ℝ) - 1.24| < 0.005 ∧
    (x = 0.35 → h = 0.8 ∧ x ^ 2 + 4 * x * h = 1.2425) := by
  have s : x ^ 2 + 4 * x * h = -7 * x ^ 2 + 6 * x := by
    obtain rfl : h = 1.5 - 2 * x := by linarith
    ring
  rw [s]
  refine ⟨(matura1_obmocje x h e).2.2, matura1_najvec.2.2.2.2 x, matura1b.2.2.2.2.2.2.2.2 x, matura1_teme.2.2.2.2.2.1,
    matura1_najvec.2.2.2.1, fun h0 h1 => (matura1c.2.1 x ⟨h0, h1⟩).trans (by norm_num), matura1_polica.2.2.2.2.2.2,
    fun g => ?_⟩
  subst g; exact ⟨by linarith, by norm_num⟩

/-- Lega kolesarja A ob času t (ravnina ℂ, K = 0, vzhod = 1, sever = i): začne 10 km severno in pelje proti K s 12 km/h. -/
noncomputable def kolA (t : ℝ) : ℂ := ((10 - 12 * t : ℝ) : ℂ) * Complex.I

/-- Lega kolesarja B ob času t: začne v K in pelje proti vzhodu s 16 km/h. -/
noncomputable def kolB (t : ℝ) : ℂ := ((16 * t : ℝ) : ℂ)

/-- Pomožno: kvadrat razdalje med kolesarjema in razdalja kot koren.
pomozno -/
theorem razdalja (t : ℝ) : dist (kolA t) (kolB t) ^ 2 = (10 - 12 * t) ^ 2 + (16 * t) ^ 2 ∧
    dist (kolA t) (kolB t) = Real.sqrt (400 * t ^ 2 - 240 * t + 100) := by
  have h : dist (kolA t) (kolB t) = Real.sqrt ((10 - 12 * t) ^ 2 + (16 * t) ^ 2) := by
    rw [dist_eq_norm, Complex.norm_def, Complex.normSq_apply]
    congr 1; simp [kolA, kolB]; ring
  exact ⟨by rw [h, Real.sq_sqrt (by positivity)], by rw [h]; congr 1; ring⟩

/-- Za maturo, naloga 2 a): dokler A ne pride v K, je po t urah od K oddaljen 10 − 12t, B pa 16t; med potjo je kot AKB pravi in
d² = (10 − 12t)² + (16t)².
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2-pitagora
besedilo: »a) Po $t$ urah je A od $K$ oddaljen $10 - 12t$ kilometrov, B pa $16t$ kilometrov. Cesti sta pravokotni, zato po Pitagorovem izreku $d^2 = (10 - 12t)^2 + (16t)^2$.« -/
theorem matura2_pitagora (t : ℝ) (ht : t ∈ Icc (0 : ℝ) (5 / 6)) : dist (kolA t) 0 = 10 - 12 * t ∧
    dist (kolB t) 0 = 16 * t ∧ EuclideanGeometry.angle (kolA t) 0 (kolB t) = Real.pi / 2 ∧
    dist (kolA t) (kolB t) ^ 2 = (10 - 12 * t) ^ 2 + (16 * t) ^ 2 := by
  refine ⟨?_, ?_, ?_, (razdalja t).1⟩
  · rw [dist_zero_right, kolA, norm_mul, Complex.norm_I, mul_one, Complex.norm_real,
      Real.norm_of_nonneg (by linarith [ht.2])]
  · rw [dist_zero_right, kolB, Complex.norm_real, Real.norm_of_nonneg (by linarith [ht.1])]
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [Complex.inner, kolA, kolB]

/-- Za maturo, naloga 2 a): d² = (10 − 12t)² + (16t)² = 100 − 240t + 144t² + 256t² = 400t² − 240t + 100;
A pride v K pri 10 − 12t = 0 ⇔ t = 5/6.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2a
besedilo: »$d^2 = (10 - 12t)^2 + (16t)^2$. 2. a) Razvijemo: $d^2 = 100 - 240t + 144t^2 + 256t^2 = 400t^2 - 240t + 100$. 3. a) A pride v $K$, ko je $10 - 12t = 0$, torej pri $t = \dfrac{5}{6}$.« -/
theorem matura2a (t : ℝ) : (10 - 12 * t) ^ 2 + (16 * t) ^ 2 = 100 - 240 * t + 144 * t ^ 2 + 256 * t ^ 2 ∧
    100 - 240 * t + 144 * t ^ 2 + 256 * t ^ 2 = 400 * t ^ 2 - 240 * t + 100 ∧ (10 - 12 * t = 0 ↔ t = 5 / 6) := by
  refine ⟨by ring, by ring, by constructor <;> intro h <;> linarith⟩

/-- Za maturo, naloga 2 a): d² = 100 − 240t + 144t² + 256t² = 400t² − 240t + 100 za razdaljo d med kolesarjema.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2-razvoj
besedilo: »a) Razvijemo: $d^2 = 100 - 240t + 144t^2 + 256t^2 = 400t^2 - 240t + 100$.« -/
theorem matura2_razvoj (t : ℝ) : dist (kolA t) (kolB t) ^ 2 = 100 - 240 * t + 144 * t ^ 2 + 256 * t ^ 2 ∧
    100 - 240 * t + 144 * t ^ 2 + 256 * t ^ 2 = 400 * t ^ 2 - 240 * t + 100 :=
  ⟨by rw [(razdalja t).1]; ring, by ring⟩

/-- Za maturo, naloga 2 a): A je v K natanko, ko je 10 − 12t = 0, torej pri t = 5/6; časi od začetka do takrat so [0, 5/6].
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2-interval
besedilo: »a) A pride v $K$, ko je $10 - 12t = 0$, torej pri $t = \dfrac{5}{6}$. Interval je $\left[0, \dfrac{5}{6}\right]$.« -/
theorem matura2_interval : (∀ t : ℝ, kolA t = 0 ↔ 10 - 12 * t = 0) ∧ (∀ t : ℝ, 10 - 12 * t = 0 ↔ t = 5 / 6) ∧
    {t : ℝ | 0 ≤ t ∧ 0 ≤ 10 - 12 * t} = Icc 0 (5 / 6) := by
  refine ⟨fun t => ?_, fun t => (matura2a t).2.2, ?_⟩
  · rw [kolA, mul_eq_zero, or_iff_left Complex.I_ne_zero, Complex.ofReal_eq_zero]
  · ext t; exact and_congr_right fun _ => ⟨fun h => by linarith, fun h => by linarith⟩

/-- Za maturo, naloga 2 b): d = √(d²) in koren je naraščajoč, zato je d najmanjši natanko tam, kjer je
najmanjši d² (za v ≥ 0: √u ≤ √v ⇔ u ≤ v).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#koren-narasca
besedilo: »b) Razdalja je nenegativna in $d = \sqrt{d^2}$, koren pa je naraščajoča funkcija. Zato je $d$ najmanjša natanko takrat, ko je najmanjši $d^2$.« -/
theorem koren_narasca (u v : ℝ) (hv : 0 ≤ v) : Real.sqrt u ≤ Real.sqrt v ↔ u ≤ v :=
  Real.sqrt_le_sqrt_iff hv

/-- Predpostavka `koren_narasca` se da izpolniti (v = 68). -/
example : Real.sqrt 64 ≤ Real.sqrt 68 ↔ (64 : ℝ) ≤ 68 := koren_narasca 64 68 (by norm_num)

/-- Za maturo, naloga 2 b): teme t = −(−240)/(2·400) = 0,3 ∈ [0, 5/6] (18 minut), d² = 400·0,09 − 240·0,3 + 100
= 36 − 72 + 100 = 64 je najmanjši, d = 8 km in d ≥ 8 za vse t; d = 8 le pri t = 0,3.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2b
besedilo: »b) Teme: $t = -\dfrac{-240}{2 \cdot 400} = 0{,}3$. Leži v intervalu, $a = 400 > 0$ pomeni minimum. To je po $18$ minutah. 6. b) $d^2 = 400 \cdot 0{,}09 - 240 \cdot 0{,}3 + 100 = 36 - 72 + 100 = 64$, torej $d = 8\,\text{km}$.« -/
theorem matura2b : -(-240 : ℝ) / (2 * 400) = 0.3 ∧ (0.3 : ℝ) ∈ Icc 0 (5 / 6) ∧ (0.3 : ℝ) * 60 = 18 ∧
    (400 * (0.3 : ℝ) ^ 2 - 240 * 0.3 + 100 = 400 * 0.09 - 240 * 0.3 + 100 ∧
      400 * (0.09 : ℝ) - 240 * 0.3 + 100 = 36 - 72 + 100 ∧ (36 : ℝ) - 72 + 100 = 64) ∧
    Real.sqrt 64 = 8 ∧ (∀ t : ℝ, 8 ≤ Real.sqrt (400 * t ^ 2 - 240 * t + 100)) ∧
    ∀ t : ℝ, Real.sqrt (400 * t ^ 2 - 240 * t + 100) = 8 ↔ t = 0.3 := by
  have h8 : Real.sqrt 64 = 8 := by rw [show (64 : ℝ) = 8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, h8, fun t => ?_, fun t => ?_⟩
  · rw [← h8]
    exact Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (t - 0.3)])
  · rw [← h8, Real.sqrt_inj (by nlinarith [sq_nonneg (t - 0.3)]) (by norm_num),
      show 400 * t ^ 2 - 240 * t + 100 = 400 * (t - 0.3) ^ 2 + 64 by ring]
    exact le_v_temenu _ _ _ _ (by norm_num)

/-- Za maturo, naloga 2 b): teme t = −(−240)/(2·400) = 0,3 leži v [0, 5/6], 400 > 0, zato je d² tam najmanjši; 0,3 h = 18 min.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2-teme
besedilo: »b) Teme: $t = -\dfrac{-240}{2 \cdot 400} = 0{,}3$. Leži v intervalu, $a = 400 > 0$ pomeni minimum. To je po $18$ minutah.« -/
theorem matura2_teme : -(-240 : ℝ) / (2 * 400) = 0.3 ∧ (0.3 : ℝ) ∈ Icc 0 (5 / 6) ∧ (0 : ℝ) < 400 ∧
    IsMinOn (fun t => dist (kolA t) (kolB t) ^ 2) (Icc 0 (5 / 6)) 0.3 ∧ (0.3 : ℝ) * 60 = 18 := by
  refine ⟨by norm_num, by norm_num, by norm_num, isMinOn_iff.2 fun t _ => ?_, by norm_num⟩
  rw [(razdalja t).1, (razdalja 0.3).1]; nlinarith [sq_nonneg (t - 0.3)]

/-- Za maturo, naloga 2 b): pri t = 0,3 je d² = 400·0,09 − 240·0,3 + 100 = 36 − 72 + 100 = 64 in d = 8.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2-osem
besedilo: »b) $d^2 = 400 \cdot 0{,}09 - 240 \cdot 0{,}3 + 100 = 36 - 72 + 100 = 64$, torej $d = 8\,\text{km}$.« -/
theorem matura2_osem : dist (kolA 0.3) (kolB 0.3) ^ 2 = 400 * 0.09 - 240 * 0.3 + 100 ∧
    (400 : ℝ) * 0.09 - 240 * 0.3 + 100 = 36 - 72 + 100 ∧ (36 : ℝ) - 72 + 100 = 64 ∧ dist (kolA 0.3) (kolB 0.3) = 8 := by
  refine ⟨by rw [(razdalja _).1]; norm_num, by norm_num, by norm_num, ?_⟩
  rw [(razdalja _).2, show 400 * (0.3 : ℝ) ^ 2 - 240 * 0.3 + 100 = 8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Za maturo, naloga 2 c): 400t² − 240t + 100 = 100 ⇔ 80t(5t − 3) = 0 ⇔ t = 0 ali t = 0,6 (36 minut).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2c
besedilo: »c) Iz $400t^2 - 240t + 100 = 100$ sledi $400t^2 - 240t = 0$ oziroma $80t(5t - 3) = 0$. Rešitvi sta $t = 0$ (začetek) in $t = 0{,}6$, ki leži v intervalu; to je po $36$ minutah.« -/
theorem matura2c (t : ℝ) : (400 * t ^ 2 - 240 * t + 100 = 100 ↔ 80 * t * (5 * t - 3) = 0) ∧
    (400 * t ^ 2 - 240 * t + 100 = 100 ↔ t = 0 ∨ t = 0.6) ∧ (0.6 : ℝ) ∈ Icc 0 (5 / 6) ∧ (0.6 : ℝ) * 60 = 36 := by
  have e : (400 * t ^ 2 - 240 * t + 100 = 100 ↔ 80 * t * (5 * t - 3) = 0) := by
    constructor <;> intro h <;> linarith
  refine ⟨e, ?_, by norm_num, by norm_num⟩
  rw [e]
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · left; linarith
    · right; linarith
  · rintro (h | h) <;> subst h <;> norm_num

/-- Za maturo, naloga 2 d): 12 min = 0,2 h; na [0; 0,2] (levo od temena 0,3) je d² najmanjši v krajišču:
d²(0,2) = 400·0,04 − 240·0,2 + 100 = 16 − 48 + 100 = 68 ≤ d²(t), d = √68 = 2√17.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2d
besedilo: »d) $12$ minut je $0{,}2$ ure. Interval $[0; 0{,}2]$ leži levo od temena $0{,}3$, kjer funkcija $d^2$ s pozitivnim vodilnim koeficientom pada. Najmanjša vrednost je zato v krajišču $t = 0{,}2$. 9. d) $d^2 = 400 \cdot 0{,}04 - 240 \cdot 0{,}2 + 100 = 16 - 48 + 100 = 68$, torej $d = \sqrt{68} = 2\sqrt{17}\,\text{km}$.« -/
theorem matura2d : (12 : ℝ) / 60 = 0.2 ∧ (∀ t ∈ Icc (0 : ℝ) 0.2, 68 ≤ 400 * t ^ 2 - 240 * t + 100) ∧
    (400 * (0.2 : ℝ) ^ 2 - 240 * 0.2 + 100 = 400 * 0.04 - 240 * 0.2 + 100 ∧
      400 * (0.04 : ℝ) - 240 * 0.2 + 100 = 16 - 48 + 100 ∧ (16 : ℝ) - 48 + 100 = 68) ∧
    Real.sqrt 68 = 2 * Real.sqrt 17 := by
  refine ⟨by norm_num, fun t ht => ?_, by norm_num, ?_⟩
  · nlinarith [mul_nonneg (by linarith [ht.2] : (0 : ℝ) ≤ 1 - 5 * t) (by linarith [ht.2] : (0 : ℝ) ≤ 4 - 10 * t)]
  · calc Real.sqrt 68 = Real.sqrt (2 ^ 2 * 17) := by norm_num
      _ = 2 * Real.sqrt 17 := by rw [Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]

/-- Za maturo, naloga 2 d): 12 min = 0,2 h; [0; 0,2] leži levo od temena 0,3, kjer d² = 400t² − 240t + 100 strogo pada, zato je
najmanjša vrednost v krajišču t = 0,2.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2-krajisce
besedilo: »d) $12$ minut je $0{,}2$ ure. Interval $[0; 0{,}2]$ leži levo od temena $0{,}3$, kjer funkcija $d^2$ s pozitivnim vodilnim koeficientom pada. Najmanjša vrednost je zato v krajišču $t = 0{,}2$.« -/
theorem matura2_krajisce : (12 : ℝ) / 60 = 0.2 ∧ Icc (0 : ℝ) 0.2 ⊆ Iic 0.3 ∧
    StrictAntiOn (fun t => dist (kolA t) (kolB t) ^ 2) (Iic 0.3) ∧
    IsMinOn (fun t => dist (kolA t) (kolB t) ^ 2) (Icc 0 0.2) 0.2 := by
  have s : Icc (0 : ℝ) 0.2 ⊆ Iic 0.3 := fun x hx => hx.2.trans (by norm_num)
  have m : StrictAntiOn (fun t => dist (kolA t) (kolB t) ^ 2) (Iic 0.3) := by
    have e : (fun t => dist (kolA t) (kolB t) ^ 2) = fun t => 400 * (t - 0.3) ^ 2 + 64 := by
      funext t; rw [(razdalja t).1]; ring
    rw [e]; exact ((veji _ _ _).1 (by norm_num)).1
  exact ⟨by norm_num, s, m, isMinOn_iff.2 fun x hx => m.antitoneOn (s hx) (s (right_mem_Icc.2 (by norm_num))) hx.2⟩

/-- Za maturo, naloga 2 d): pri t = 0,2 je d² = 400·0,04 − 240·0,2 + 100 = 16 − 48 + 100 = 68 in d = √68 = 2√17.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2-koren
besedilo: »d) $d^2 = 400 \cdot 0{,}04 - 240 \cdot 0{,}2 + 100 = 16 - 48 + 100 = 68$, torej $d = \sqrt{68} = 2\sqrt{17}\,\text{km}$.« -/
theorem matura2_koren : dist (kolA 0.2) (kolB 0.2) ^ 2 = 400 * 0.04 - 240 * 0.2 + 100 ∧
    (400 : ℝ) * 0.04 - 240 * 0.2 + 100 = 16 - 48 + 100 ∧ (16 : ℝ) - 48 + 100 = 68 ∧
    dist (kolA 0.2) (kolB 0.2) = Real.sqrt 68 ∧ Real.sqrt 68 = 2 * Real.sqrt 17 := by
  refine ⟨by rw [(razdalja _).1]; norm_num, by norm_num, by norm_num, ?_, matura2d.2.2.2⟩
  rw [(razdalja _).2]; norm_num

/-- Za maturo, naloga 2, odgovor (d je razdalja med kolesarjema): na [0, 5/6] je d ≥ 8, enako 8 natanko pri t = 0,3 (18 min); po
začetku je d = 10 natanko pri t = 0,6 (36 min); do t = 0,2 (12 min) je najmanjša razdalja 2√17, natanko pri t = 0,2.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#matura2-odgovor
besedilo: »najbližje sta si po $18$ minutah, $8\,\text{km}$; spet $10\,\text{km}$ narazen sta po $36$ minutah; če A zavije po $12$ minutah, je najmanjša razdalja $2\sqrt{17}\,\text{km}$, ob trenutku, ko zavije.« -/
theorem matura2_odgovor : (∀ t ∈ Icc (0 : ℝ) (5 / 6), 8 ≤ dist (kolA t) (kolB t) ∧
      (dist (kolA t) (kolB t) = 8 ↔ t = 0.3)) ∧ (0.3 : ℝ) * 60 = 18 ∧
    (∀ t : ℝ, 0 < t → (dist (kolA t) (kolB t) = 10 ↔ t = 0.6)) ∧ (0.6 : ℝ) * 60 = 36 ∧ (0.2 : ℝ) * 60 = 12 ∧
    ∀ t ∈ Icc (0 : ℝ) 0.2, 2 * Real.sqrt 17 ≤ dist (kolA t) (kolB t) ∧
      (dist (kolA t) (kolB t) = 2 * Real.sqrt 17 ↔ t = 0.2) := by
  refine ⟨fun t _ => ?_, by norm_num, fun t h => ?_, by norm_num, by norm_num, fun t ht => ?_⟩
  · rw [(razdalja t).2]; exact ⟨matura2b.2.2.2.2.2.1 t, matura2b.2.2.2.2.2.2 t⟩
  · rw [(razdalja t).2, show (10 : ℝ) = Real.sqrt 100 by
      rw [show (100 : ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)],
      Real.sqrt_inj (by nlinarith [sq_nonneg (t - 0.3)]) (by norm_num), (matura2c t).2.1]
    exact or_iff_right h.ne'
  · rw [← matura2_koren.2.2.2.2, (razdalja t).2]
    refine ⟨Real.sqrt_le_sqrt (matura2d.2.1 t ht), ?_⟩
    rw [Real.sqrt_inj (by nlinarith [sq_nonneg (t - 0.3)]) (by norm_num)]
    refine ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩
    have : (t - 0.2) * (t - 0.4) = 0 := by linarith
    rcases mul_eq_zero.1 this with g | g <;> linarith [ht.2]

/-- Ustno vprašanje 3: f(x) = −x² + 4x ima teme pri 2, na [3, 5] pada; največja vrednost je f(3) = 3,
najmanjša f(5) = −5.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#ustno3
besedilo: »Funkcija $f(x) = -x^2 + 4x$ ima na primer teme pri $x = 2$, na intervalu $[3, 5]$ pa pada. Njena največja vrednost na tem intervalu je zato $f(3) = 3$, najmanjša pa $f(5) = -5$.« -/
theorem ustno3 : -(4 : ℝ) / (2 * (-1)) = 2 ∧ StrictAntiOn (fun x : ℝ => -x ^ 2 + 4 * x) (Icc 3 5) ∧
    (∀ x ∈ Icc (3 : ℝ) 5, -5 ≤ -x ^ 2 + 4 * x ∧ -x ^ 2 + 4 * x ≤ 3) ∧ -(3 : ℝ) ^ 2 + 4 * 3 = 3 ∧
    -(5 : ℝ) ^ 2 + 4 * 5 = -5 := by
  refine ⟨by norm_num, fun x hx y hy hxy => ?_, fun x hx => ⟨?_, ?_⟩, by norm_num, by norm_num⟩
  · show -y ^ 2 + 4 * y < -x ^ 2 + 4 * x
    nlinarith [mul_pos (sub_pos.2 hxy) (by linarith [hx.1, hy.1] : (0 : ℝ) < x + y - 4)]
  · nlinarith [mul_nonneg (sub_nonneg.2 hx.2) (by linarith [hx.1] : (0 : ℝ) ≤ x + 1)]
  · nlinarith [mul_nonneg (sub_nonneg.2 hx.1) (by linarith [hx.1] : (0 : ℝ) ≤ x - 1)]

/-! ## Drugače -/

/-- Drugače: Na sliki: pravokotniki z obsegom 20: 9·1 = 9, 7·3 = 21, 5·5 = 25; P(x) = x(10 − x) ≤ 25,
P(3) = P(7) = 21 (simetrija okoli 5); kvadrat ima 25/9 < 3-krat (a več kot 2,7-krat) več prostora.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#na-sliki
besedilo: »Ograja je vedno enako dolga, prostora pa je v kvadratu skoraj trikrat več kot v ozkem traku. Vsak pravokotnik je ena točka na paraboli $P(x) = x(10 - x)$:« -/
theorem na_sliki : (2 * ((9 : ℝ) + 1) = 20 ∧ 2 * ((7 : ℝ) + 3) = 20 ∧ 2 * ((5 : ℝ) + 5) = 20) ∧
    ((9 : ℝ) * 1 = 9 ∧ (7 : ℝ) * 3 = 21 ∧ (5 : ℝ) * 5 = 25) ∧ (∀ x : ℝ, x * (10 - x) ≤ 25) ∧
    (3 : ℝ) * (10 - 3) = 7 * (10 - 7) ∧ (25 : ℝ) / 9 < 3 ∧ 2.7 < (25 : ℝ) / 9 := by
  refine ⟨by norm_num, by norm_num, fun x => by nlinarith [sq_nonneg (x - 5)], by norm_num, by norm_num,
    by norm_num⟩

/-- Drugače, Na sliki: ploščina x(10 − x) narašča do x = 5 (kvadrat 5 × 5), nato pada; pri 3 in 7 je enaka, 10 − 3 = 7 in 10 − 7 = 3
(isti pravokotnik, zasukan); parabola je simetrična: P(5 + d) = P(5 − d).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#simetrija-5
besedilo: »Točka se vzpenja, dokler pravokotnik ne postane kvadrat, nato se spušča. Opazi še, da $x = 3$ in $x = 7$ dasta enako visoko točko: pravokotnik $3 \times 7$ je isti kot $7 \times 3$, le zasukan. Zato je parabola simetrična okoli $x = 5$.« -/
theorem simetrija_5 : StrictMonoOn (fun x : ℝ => x * (10 - x)) (Iic 5) ∧ StrictAntiOn (fun x : ℝ => x * (10 - x)) (Ici 5) ∧
    (10 : ℝ) - 5 = 5 ∧ (3 : ℝ) * (10 - 3) = 7 * (10 - 7) ∧ (10 : ℝ) - 3 = 7 ∧ (10 : ℝ) - 7 = 3 ∧
    ∀ d : ℝ, (5 + d) * (10 - (5 + d)) = (5 - d) * (10 - (5 - d)) := by
  have e : (fun x : ℝ => x * (10 - x)) = fun x => -1 * (x - 5) ^ 2 + 25 := by funext x; ring
  rw [e]
  exact ⟨((veji _ _ _).2 (by norm_num)).1, ((veji _ _ _).2 (by norm_num)).2, by norm_num, by norm_num, by norm_num,
    by norm_num, fun d => by ring⟩

/-- Drugače: Iz vsakdanjega življenja (sadovnjak): (20 + x)(300 − 10x) = −10(x − 5)² + 6250; največ pri x = 5:
25 dreves po 250 jabolk, 25·250 = 6250 namesto 20·300 = 6000; 6250 je dosežen le pri x = 5.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#sadovnjak
besedilo: »Največji je pri $x = 5$: $25$ dreves po $250$ jabolk, skupaj $6250$ namesto $6000$.« -/
theorem sadovnjak (x : ℝ) : (20 + x) * (300 - 10 * x) = -10 * (x - 5) ^ 2 + 6250 ∧
    (20 + x) * (300 - 10 * x) ≤ 6250 ∧ ((20 + x) * (300 - 10 * x) = 6250 ↔ x = 5) ∧
    (20 : ℝ) + 5 = 25 ∧ (300 : ℝ) - 10 * 5 = 250 ∧ (25 : ℝ) * 250 = 6250 ∧
    (20 : ℝ) * 300 = 6000 := by
  refine ⟨by ring, by nlinarith [sq_nonneg (x - 5)], ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show (20 + x) * (300 - 10 * x) = -10 * (x - 5) ^ 2 + 6250 by ring]
  exact le_v_temenu _ _ _ _ (by norm_num)

/-- Drugače: Iz vsakdanjega življenja (vstopnice): pri ceni 0 je prihodek 0, pri ceni 23 ni obiskovalcev
(N(23) = 0); najboljša cena je vmes, 11,50 €.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#vstopnice
besedilo: »Pri ceni $0\,€$ je dvorana polna, zaslužek pa nič. Pri previsoki ceni ne pride nihče. Nekje vmes je cena z največjim prihodkom, v planetariju $11{,}50\,€$.« -/
theorem vstopnice : (0 : ℝ) * (460 - 20 * 0) = 0 ∧ (460 : ℝ) - 20 * 23 = 0 ∧
    (∀ x : ℝ, x * (460 - 20 * x) ≤ 11.5 * (460 - 20 * 11.5)) := by
  refine ⟨by norm_num, by norm_num, fun x => by nlinarith [sq_nonneg (x - 11.5)]⟩

/-! ## Preveri se -/

/-- Preveri se 1, prvi odgovor: funkcija ima lahko pri 9 in 11 manjšo vrednost kot pri 10, drugje pa vseeno večjo kot pri 10.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri1-sosedi
besedilo: »Primerjava z dvema sosedoma ne izključi, da bi bil kakšen drug $x$ še boljši.« -/
theorem preveri1_sosedi : ∃ g : ℝ → ℝ, g 9 < g 10 ∧ g 11 < g 10 ∧ ∃ x, g 10 < g x :=
  ⟨fun x => (x - 10) ^ 2 * ((x - 10) ^ 2 - 2), by norm_num, by norm_num, 12, by norm_num⟩

/-- Preveri se 1, tretji odgovor: ničli funkcije P(x) = x(20 − x) sta natanko 0 in 20 (10 ni ničla), sredina med njima je teme 10.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri1-nicli
besedilo: »Ničli sta $0$ in $20$, tam je zmnožek $0$. Teme leži na sredini med ničlama.« -/
theorem preveri1_nicli : {x : ℝ | x * (20 - x) = 0} = {0, 20} ∧ (10 : ℝ) * (20 - 10) ≠ 0 ∧ ((0 : ℝ) + 20) / 2 = 10 ∧
    IsMaxOn (fun x : ℝ => x * (20 - x)) univ 10 :=
  ⟨teme_hitreje.2.1, by norm_num, by norm_num, teme_hitreje.2.2.2.2⟩

/-- Preveri se 1, razlaga: (x − 10)² ≥ 0, zato je P(x) = x(20 − x) ≤ 100, enakost velja le pri x = 10.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri1
besedilo: »$(x - 10)^2 \ge 0$, zato je $P(x) \le 100$, enakost pa velja le pri $x = 10$.« -/
theorem preveri1 (x : ℝ) : 0 ≤ (x - 10) ^ 2 ∧ x * (20 - x) ≤ 100 ∧ (x * (20 - x) = 100 ↔ x = 10) :=
  ⟨sq_nonneg _, (vsota_20 x).2.2.2.1, (vsota_20 x).2.2.2.2.1⟩

/-- Preveri se 2, napačna pot 8 €: Z(x) = −(x − 8)² + 64 ima teme pri 8, 8 pa ni v [2, 6]; na [2, 6] je zaslužek manjši od 64.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri2-teme
besedilo: »To je teme, cena $8\,€$ pa ni dovoljena.« -/
theorem preveri2_teme : IsMaxOn (fun x : ℝ => -(x - 8) ^ 2 + 64) univ 8 ∧ (8 : ℝ) ∉ Icc 2 6 ∧
    ∀ x ∈ Icc (2 : ℝ) 6, -(x - 8) ^ 2 + 64 < 64 := by
  refine ⟨isMaxOn_iff.2 fun x _ => by nlinarith [sq_nonneg (x - 8)], fun h => by norm_num at h, fun x hx => ?_⟩
  nlinarith [hx.2]

/-- Preveri se 2, napačna pot 2 €: Z na [2, 6] strogo narašča, zato je pri 2 najmanjši in ne največji (Z(2) = 28 < Z(6) = 60).
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri2-najmanj
besedilo: »Na intervalu $[2, 6]$ zaslužek narašča, zato je pri $2\,€$ najmanjši, ne največji.« -/
theorem preveri2_najmanj : StrictMonoOn (fun x : ℝ => -(x - 8) ^ 2 + 64) (Icc 2 6) ∧
    IsMinOn (fun x : ℝ => -(x - 8) ^ 2 + 64) (Icc 2 6) 2 ∧ ¬ IsMaxOn (fun x : ℝ => -(x - 8) ^ 2 + 64) (Icc 2 6) 2 := by
  have m : StrictMonoOn (fun x : ℝ => -(x - 8) ^ 2 + 64) (Icc 2 6) := fun x _ y hy h => by
    show -(x - 8) ^ 2 + 64 < -(y - 8) ^ 2 + 64
    nlinarith [hy.2]
  have l : (2 : ℝ) ∈ Icc 2 6 := by norm_num
  have r : (6 : ℝ) ∈ Icc 2 6 := by norm_num
  exact ⟨m, isMinOn_iff.2 fun x hx => m.monotoneOn l hx hx.1,
    fun h => absurd (isMaxOn_iff.1 h 6 r) (not_le.2 (m l r (by norm_num)))⟩

/-- Preveri se 2: Z(x) = −(x − 8)² + 64 na [2, 6] narašča (levo od temena 8, ki ni dovoljen); največ je
Z(6) = 60, Z(2) = 28 je najmanj, Z(8) = 64.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri2
besedilo: »Interval $[2, 6]$ leži levo od temena, kjer parabola, odprta navzdol, narašča. Največji zaslužek je v desnem krajišču: $Z(6) = 60$.« -/
theorem preveri2 : (8 : ℝ) ∉ Icc 2 6 ∧ (∀ x ∈ Icc (2 : ℝ) 6, 28 ≤ -(x - 8) ^ 2 + 64 ∧ -(x - 8) ^ 2 + 64 ≤ 60) ∧
    -((6 : ℝ) - 8) ^ 2 + 64 = 60 ∧ -((2 : ℝ) - 8) ^ 2 + 64 = 28 ∧ -((8 : ℝ) - 8) ^ 2 + 64 = 64 := by
  refine ⟨fun h => by norm_num at h, fun x hx => ⟨?_, ?_⟩, by norm_num, by norm_num, by norm_num⟩
  · nlinarith [mul_nonneg (sub_nonneg.2 hx.1) (by linarith [hx.2] : (0 : ℝ) ≤ 14 - x)]
  · nlinarith [mul_nonneg (sub_nonneg.2 hx.2) (by linarith [hx.2] : (0 : ℝ) ≤ 10 - x)]


/-- Predpostavka v sklepu `preveri2` (x ∈ [2, 6]) se da izpolniti (x = 4). -/
example := preveri2.2.1 4 ⟨by norm_num, by norm_num⟩

/-- Preveri se 3: največjo ploščino ima kvadrat; x² = 81, x > 0 ⇔ x = 9; obseg 4·9 = 36 = 4√81. Po
`kvadrat_najvecji` (obseg 2s, največja ploščina s²/4): s²/4 = 81 pri s > 0 ⇔ s = 18, obseg 2·18 = 36;
pri s = 18 je x(18 − x) ≤ 81, enakost le pri x = 9.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri3
besedilo: »Največjo ploščino ima kvadrat: $x^2 = 81$, $x = 9\,\text{cm}$, obseg je $4 \cdot 9 = 36\,\text{cm}$.« -/
theorem preveri3 (x : ℝ) (hx : 0 < x) : (x ^ 2 = 81 ↔ x = 9) ∧ 4 * Real.sqrt 81 = 36 ∧ (4 : ℝ) * 9 = 36 ∧
    (∀ s : ℝ, 0 < s → (s ^ 2 / 4 = 81 ↔ s = 18)) ∧ 2 * (18 : ℝ) = 36 ∧
    (∀ y : ℝ, y * (18 - y) ≤ 18 ^ 2 / 4 ∧ (y * (18 - y) = 18 ^ 2 / 4 ↔ y = 18 / 2)) ∧
    (18 : ℝ) ^ 2 / 4 = 81 ∧ (18 : ℝ) / 2 = 9 := by
  refine ⟨⟨fun h => by nlinarith [sq_nonneg (x - 9), sq_nonneg (x + 9)], fun h => by subst h; norm_num⟩, ?_,
    by norm_num, fun s hs => ⟨fun h => by nlinarith [sq_nonneg (s - 18), sq_nonneg (s + 18)],
      fun h => by subst h; norm_num⟩, by norm_num,
    fun y => ⟨(kvadrat_najvecji 18 y).2.2.1, (kvadrat_najvecji 18 y).2.2.2.1⟩, by norm_num, by norm_num⟩
  rw [show (81 : ℝ) = 9 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num

/-- Predpostavka `preveri3` se da izpolniti (x = 9). -/
example : (9 : ℝ) ^ 2 = 81 ↔ (9 : ℝ) = 9 := (preveri3 9 (by norm_num)).1

/-- Preveri se 3, napačna pot 18: pri kvadratu 9 × 9 je vsota dolžine in širine 9 + 9 = 18, obseg 2·(9 + 9) = 36 ≠ 18.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri3-18
besedilo: »To je vsota dolžine in širine, $9 + 9$, torej polovica obsega. Obseg šteje vsako stranico dvakrat.« -/
theorem preveri3_18 : (9 : ℝ) + 9 = 18 ∧ (18 : ℝ) = 2 * (9 + 9) / 2 ∧ 2 * ((9 : ℝ) + 9) = 36 ∧ (36 : ℝ) ≠ 18 := by norm_num

/-- Preveri se 3, napačna pot 20,25 = 81/4: stranica kvadrata s ploščino 81 je √81 = 9 in obseg 4·√81 = 36 ≠ 81/4.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri3-2025
besedilo: »Ploščino si delil s $4$. Največjo ploščino ima kvadrat, njegova stranica je $\sqrt{81} = 9$.« -/
theorem preveri3_2025 : (81 : ℝ) / 4 = 20.25 ∧ Real.sqrt 81 = 9 ∧ (∀ x : ℝ, 0 < x → (x ^ 2 = 81 ↔ x = Real.sqrt 81)) ∧
    4 * Real.sqrt 81 ≠ 81 / 4 := by
  have r : Real.sqrt 81 = 9 := by rw [show (81 : ℝ) = 9 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  exact ⟨by norm_num, r, fun x hx => by rw [r]; exact (preveri3 x hx).1, by rw [r]; norm_num⟩

/-- Preveri se 4: kateti 1,5 m in 0,9 m: stranici 0,75 in 0,45, ploščina 0,75·0,45 = 0,3375 = 1,5·0,9/4 ≈ 0,34
je največja; cel trikotnik ima 0,675 ≈ 0,68, zmnožek katet 1,35.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri4
besedilo: »stranici sta polovici katet, $0{,}75\,\text{m}$ in $0{,}45\,\text{m}$, ploščina je $0{,}75 \cdot 0{,}45 = 0{,}3375$, približno $0{,}34\,\text{m}^2$.« -/
theorem preveri4 : (∀ x : ℝ, 0.9 * x * (1 - x / 1.5) ≤ 1.5 * 0.9 / 4) ∧ (1.5 : ℝ) / 2 = 0.75 ∧
    (0.9 : ℝ) / 2 = 0.45 ∧ (0.75 : ℝ) * 0.45 = 0.3375 ∧ (1.5 : ℝ) * 0.9 / 4 = 0.3375 ∧
    |(0.3375 : ℝ) - 0.34| < 0.005 ∧ (1.5 : ℝ) * 0.9 / 2 = 0.675 ∧ (1.5 : ℝ) * 0.9 = 1.35 := by
  refine ⟨(pravokotnik_v_trikotniku 1.5 0.9 (by norm_num) (by norm_num)).1, by norm_num, by norm_num,
    by norm_num, by norm_num, by rw [abs_lt]; norm_num, by norm_num, by norm_num⟩

/-- Preveri se 4, napačna pot 0,68: ploščina trikotnika je 1,5·0,9/2 = 0,675 (zaokroženo navzgor 0,68), največji pravokotnik
(stranici x in y na katetah, y/(1,5 − x) = 0,9/1,5) ima polovico te ploščine, doseže jo pri x = 0,75, y = 0,45.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri4-068
besedilo: »To je ploščina celega trikotnika. Največji pravokotnik pokrije le njeno polovico.« -/
theorem preveri4_068 : (1.5 : ℝ) * 0.9 / 2 = 0.675 ∧ |(0.675 : ℝ) - 0.68| ≤ 0.005 ∧
    (∀ x y : ℝ, 0 < x → x < 1.5 → y / (1.5 - x) = 0.9 / 1.5 → x * y ≤ 0.675 / 2) ∧
    (0.45 : ℝ) / (1.5 - 0.75) = 0.9 / 1.5 ∧ (0.75 : ℝ) * 0.45 = 0.675 / 2 := by
  refine ⟨by norm_num, by rw [abs_le]; norm_num, fun x y _ hx h => ?_, by norm_num, by norm_num⟩
  rw [div_eq_iff (by linarith)] at h; rw [h]; nlinarith [sq_nonneg (x - 0.75)]
/-- Pogoji trditve `preveri4_068` se dajo izpolniti (x = 1, y = 0,3). -/
example := preveri4_068.2.2.1 1 0.3 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 4, napačna pot 1,35: zmnožek katet 1,5·0,9 = 1,35 je dvakratna ploščina trikotnika, največji pravokotnik ima
ploščino 0,3375.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri4-135
besedilo: »To je zmnožek katet, dvakratna ploščina trikotnika.« -/
theorem preveri4_135 : (1.5 : ℝ) * 0.9 = 1.35 ∧ (1.35 : ℝ) = 2 * (1.5 * 0.9 / 2) ∧
    (∀ x y : ℝ, 0 < x → x < 1.5 → y / (1.5 - x) = 0.9 / 1.5 → x * y ≤ 0.3375) ∧
    (0.45 : ℝ) / (1.5 - 0.75) = 0.9 / 1.5 ∧ (0.75 : ℝ) * 0.45 = 0.3375 ∧ (0.3375 : ℝ) ≠ 1.35 :=
  ⟨by norm_num, by norm_num, fun x y h0 hx h => (preveri4_068.2.2.1 x y h0 hx h).trans (by norm_num), by norm_num, by norm_num,
    by norm_num⟩
/-- Pogoji trditve `preveri4_135` se dajo izpolniti (x = 1, y = 0,3). -/
example := preveri4_135.2.2.1 1 0.3 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 5: x² + (10 − x)² = 2x² − 20x + 100 = 2(x − 5)² + 50; najmanjša vrednost 50 pri x = 5, v
x = 0 in x = 10 je 100.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri5
besedilo: »$x^2 + (10 - x)^2 = 2x^2 - 20x + 100 = 2(x - 5)^2 + 50$, najmanjša vrednost je $50$ pri $x = 5$.« -/
theorem preveri5 (x : ℝ) : x ^ 2 + (10 - x) ^ 2 = 2 * x ^ 2 - 20 * x + 100 ∧
    2 * x ^ 2 - 20 * x + 100 = 2 * (x - 5) ^ 2 + 50 ∧ 50 ≤ x ^ 2 + (10 - x) ^ 2 ∧
    (5 : ℝ) ^ 2 + (10 - 5) ^ 2 = 50 ∧ (0 : ℝ) ^ 2 + (10 - 0) ^ 2 = 100 ∧ (10 : ℝ) ^ 2 + (10 - 10) ^ 2 = 100 := by
  refine ⟨by ring, by ring, by nlinarith [sq_nonneg (x - 5)], by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 5, napačna pot x = 0 ali 10: tam je vsota kvadratov 100, pri x = 5 pa 50, kar je najmanj med vsemi realnimi x.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri5-krajisci
besedilo: »Tam je vsota kvadratov $100$, pri $x = 5$ pa le $50$. Krajišča preverjaš, kadar teme ni v območju; tu so dovoljena vsa realna števila.« -/
theorem preveri5_krajisci : (0 : ℝ) ^ 2 + (10 - 0) ^ 2 = 100 ∧ (10 : ℝ) ^ 2 + (10 - 10) ^ 2 = 100 ∧
    (5 : ℝ) ^ 2 + (10 - 5) ^ 2 = 50 ∧ IsMinOn (fun x : ℝ => x ^ 2 + (10 - x) ^ 2) univ 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, isMinOn_iff.2 fun x _ => by nlinarith [sq_nonneg (x - 5)]⟩

/-- Preveri se 5, napačna pot »najmanjše vrednosti ni«: 2x² − 20x + 100 ima a = 2 > 0, levo od 5 pada in desno narašča, v temenu 5
je najmanjša vrednost, največje pa ni.
trditev: MAT-SS-2/ekstremalni-problemi-s-kvadratno-funkcijo#preveri5-navzgor
besedilo: »Funkcija $2x^2 - 20x + 100$ ima $a = 2 > 0$. Parabola je odprta navzgor, v temenu ima najmanjšo vrednost, največje pa nima.« -/
theorem preveri5_navzgor : (0 : ℝ) < 2 ∧ StrictAntiOn (fun x : ℝ => 2 * x ^ 2 - 20 * x + 100) (Iic 5) ∧
    StrictMonoOn (fun x : ℝ => 2 * x ^ 2 - 20 * x + 100) (Ici 5) ∧
    IsMinOn (fun x : ℝ => 2 * x ^ 2 - 20 * x + 100) univ 5 ∧ ¬ ∃ y, IsMaxOn (fun x : ℝ => 2 * x ^ 2 - 20 * x + 100) univ y := by
  have e : (fun x : ℝ => 2 * x ^ 2 - 20 * x + 100) = fun x => 2 * (x - 5) ^ 2 + 50 := by funext x; ring
  rw [e]
  refine ⟨two_pos, ((veji _ _ _).1 two_pos).1, ((veji _ _ _).1 two_pos).2, (predznak_a 2 5 50).2.2 two_pos, ?_⟩
  rintro ⟨y, h⟩
  obtain ⟨x, hx⟩ := (ni_drugega_ekstrema 2 5 50).1 two_pos (2 * (y - 5) ^ 2 + 50)
  exact absurd (isMaxOn_iff.1 h x (mem_univ x)) (not_le.2 hx)

/-! ## Primeri izpolnljivosti (izreki s predpostavkami na konkretnih vrednostih) -/

/-- Pomožno: točka (4, 3) leži na hipotenuzi ploščice.
pomozno -/
theorem hip_ok : ((4 : ℝ) + (3 : ℝ) * Complex.I : ℂ) ∈ segment ℝ (8 : ℂ) (6 * Complex.I) :=
  (primer2_hipotenuza 4 3 (by norm_num) (by norm_num)).2 (by norm_num)

example := (ekstrem_v_temenu (-1) 10 100).1 (by norm_num)
example := (ekstrem_v_temenu 1 (-4) (-16)).2 (by norm_num)
example := (ni_drugega_ekstrema 1 (-4) (-16)).1 (by norm_num) 50
example := (ni_drugega_ekstrema (-1) 10 100).2 (by norm_num) (-300)
example := navzgor 1 8 0 (by norm_num)
example := obrazec_p (-1) 20 0 10 (by norm_num)
example := teme_p_q (-1) 20 0 10 100 (by norm_num)
example := temenska_oblika (-1) 20 0 (by norm_num)
example := (predznak_a (-1) 10 100).2.1 (by norm_num)
example := pazi_minimum 1 8 0 (by norm_num)
example := (ustno1 (-1) 20 0 1 6 (by norm_num) (by norm_num)).2.2 (fun h => by norm_num at h)
example := predpis_20 6 14 (by norm_num)
example := vsota_20_minimum.2.2.1 6 (by norm_num)
example := pas_6m.2.1 4 (by norm_num)
example := primer1_obrazec.1 5 30 (by norm_num)
example := primer1_obrazec.2 (-2) 40 0 (by norm_num) 5
example := primer1_mere 20 (by norm_num)
example := primer2_hipotenuza 4 3 (by norm_num) (by norm_num)
example := primer2_podobnost 4 3 (by norm_num) (by norm_num) hip_ok
example := primer2_mere 4 3 rfl (by norm_num)
example := primer3_obrazec (fun x => 460 - 20 * x) 9 280 (by norm_num)
example := (primer3_model 5).2.2.1 (by norm_num)
example := primer3_n 460 (-20) (by norm_num) (fun x => by ring) 5
example := primer3b.2.1 9 (by norm_num)
example := primer4_obrazec 1 9 (by norm_num)
example := primer4_zmnozek 1 9 (by norm_num) (by norm_num)
example := dve_neznanki.2 6 14 (by norm_num)
example := matura1_steklo 0.5 0.5 (by norm_num)
example := matura1_obmocje 0.5 0.5 (by norm_num)
example := matura1c.2.1 0.3 (by norm_num)
example := matura1_visina 0.8 (by norm_num)
example := (matura1_odgovor 0.35 0.8 (by norm_num)).2.2.2.2.2.1 (by norm_num) (by norm_num)
example := matura2_pitagora 0.5 (by norm_num)
example := matura2d.2.1 0.1 (by norm_num)
example := matura2_odgovor.1 0.5 (by norm_num)
example := matura2_odgovor.2.2.1 0.6 (by norm_num)
example := ustno3.2.2.1 4 (by norm_num)
example := preveri2_teme.2.2 6 (by norm_num)
example := preveri3_2025.2.2.1 9 (by norm_num)

end Evklid.Lekcije.MAT_SS_2.EkstremalniProblemiSKvadratnoFunkcijo
