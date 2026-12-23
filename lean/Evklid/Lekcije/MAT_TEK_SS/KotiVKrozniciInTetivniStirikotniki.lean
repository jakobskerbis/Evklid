/-
vir: content/lessons/MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki.md
sha256: f314a0c966b503a0c76ac8e0222841300e9eb55968c3abd57732d4fe748d6f4b
Model: ravnina je ℂ, `kot A V B` je velikost kota ∠AVB v stopinjah (Mathlibov neusmerjeni kot, krat 180/π). Krožnica je
`Sphere ℂ` s polmerom r > 0; `T s x` je njena točka v smeri x stopinj od središča (vsaka točka krožnice je take oblike,
`vsaka_tocka`). Lok od A = T s a do B = T s b v pozitivni smeri (a < b) ima središčni kot b − a; »P na drugem loku« je
b < p < a + 360, »R na loku AB« je a < r < b. Tetivni štirikotnik ABCD z oglišči v tem vrstnem redu je a < b < c < d < a + 360
(obhod v pozitivni smeri; negativni obhod je njegova zrcalna slika in ima iste kote). `stran A B X` je dvakratna predznačena
ploščina trikotnika ABX: C in D sta na isti strani premice AB, ko je `stran A B C * stran A B D > 0`, na različnih, ko je
produkt negativen. »A, B, C, D so na isti krožnici« je `Cospherical`. Nožišče višine in višinska točka sta podani s formulo
(`noz`, `vis`), da sta res to, povesta `noz_je`, `vis_je`.
Ni v Leanu: zgodba o napravi CT in detektorju, risbe, simulacija, analogija z nogometašem (primerjava kotov znotraj in zunaj
kroga); besedila nalog in vprašanj kviza ter koraki, ki so del vprašanja (Lukova koraka 1 in 2, razvrščanje); strategija in
navodila; približevanje točke P oglišču A kot gibanje (dokazan je končni kot med tangento in tetivo); dokaz izreka po primerih lege središča (izrek je dokazan za vsako lego naenkrat).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.KotiVKrozniciInTetivniStirikotniki

open Real EuclideanGeometry

/-! ## Orodja -/

/-- Velikost kota ∠AVB v stopinjah (vrh je V). -/
noncomputable def kot (A V B : ℂ) : ℝ := ∠ A V B * 180 / π

/-- Točka na enotski krožnici v smeri x stopinj. -/
noncomputable def e (x : ℝ) : ℂ := Complex.exp ((x * π / 180 : ℝ) * Complex.I)

/-- Točka krožnice s v smeri x stopinj od središča. -/
noncomputable def T (s : Sphere ℂ) (x : ℝ) : ℂ := s.center + s.radius • e x

/-- Dvakratna predznačena ploščina trikotnika ABX. -/
def stran (A B X : ℂ) : ℝ := (B - A).re * (X - A).im - (B - A).im * (X - A).re

/-- kot je simetričen.
pomozno -/
theorem kot_comm (A V B : ℂ) : kot A V B = kot B V A := by rw [kot, kot, EuclideanGeometry.angle_comm]

/-- kot v stopinjah in radianih.
pomozno -/
theorem kot_iff (A V B : ℂ) (x : ℝ) : kot A V B = x ↔ ∠ A V B = x * π / 180 := by
  rw [kot, div_eq_iff Real.pi_ne_zero, eq_div_iff (by norm_num)]

/-- Polni obrat.
pomozno -/
theorem T_360 (s : Sphere ℂ) (x : ℝ) : T s (x + 360) = T s x := by
  have h : e (x + 360) = e x := by
    rw [e, e, show ((((x + 360) * π / 180 : ℝ) : ℂ)) * Complex.I = ((x * π / 180 : ℝ) : ℂ) * Complex.I + 2 * π * Complex.I by
      push_cast; ring, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
  rw [T, T, h]

/-- Norma e x je 1.
pomozno -/
theorem norm_e (x : ℝ) : ‖e x‖ = 1 := Complex.norm_exp_ofReal_mul_I _

/-- T s x je na krožnici.
pomozno -/
theorem T_mem (s : Sphere ℂ) (hr : 0 < s.radius) (x : ℝ) : T s x ∈ s := by
  rw [mem_sphere, dist_eq_norm, T, add_sub_cancel_left, norm_smul, norm_e, Real.norm_of_nonneg hr.le, mul_one]

/-- Vsaka točka krožnice je T s x za neki x med a in a + 360.
pomozno -/
theorem vsaka_tocka (s : Sphere ℂ) (P : ℂ) (hP : P ∈ s) (a : ℝ) :
    ∃ x, a ≤ x ∧ x < a + 360 ∧ P = T s x := by
  have hn : ‖P - s.center‖ = s.radius := by rw [← dist_eq_norm]; exact hP
  have h1 : P = T s (Complex.arg (P - s.center) * 180 / π) := by
    have h := Complex.norm_mul_exp_arg_mul_I (P - s.center)
    rw [T, e, show Complex.arg (P - s.center) * 180 / π * π / 180 = Complex.arg (P - s.center) by field_simp,
      Complex.real_smul, ← hn, h]
    ring
  have hz : ∀ n : ℤ, ∀ y, T s (y + n * 360) = T s y := by
    intro n y
    induction n using Int.induction_on with
    | zero => simp
    | succ n ih =>
      rw [← ih, ← T_360 s (y + ((n : ℤ) : ℝ) * 360)]; congr 1; push_cast; ring
    | pred n ih =>
      rw [← ih, ← T_360 s (y + ((-(n : ℤ) - 1 : ℤ) : ℝ) * 360)]; congr 1; push_cast; ring
  set y := Complex.arg (P - s.center) * 180 / π
  refine ⟨toIcoMod (by norm_num : (0 : ℝ) < 360) a y, (toIcoMod_mem_Ico _ _ _).1, (toIcoMod_mem_Ico _ _ _).2, ?_⟩
  rw [toIcoMod, zsmul_eq_mul, sub_eq_add_neg, ← neg_mul, ← Int.cast_neg, hz, h1]

/-- Kot med smerema x in y (razlika največ 180) je |x − y|.
pomozno -/
theorem kot_e (x y : ℝ) (h : |x - y| ≤ 180) : InnerProductGeometry.angle (e x) (e y) = |x - y| * π / 180 := by
  have hp := Real.pi_pos
  have key : ∀ x y : ℝ, y ≤ x → x - y ≤ 180 → InnerProductGeometry.angle (e x) (e y) = (x - y) * π / 180 := by
    intro x y h0 h1
    have ha : 0 ≤ (x - y) * π / 180 := by
      have : 0 ≤ x - y := by linarith
      positivity
    have hb : (x - y) * π / 180 ≤ π := by rw [div_le_iff₀ (by norm_num)]; nlinarith
    have hq : e x / e y = Complex.cos (((x - y) * π / 180 : ℝ)) + Complex.sin (((x - y) * π / 180 : ℝ)) * Complex.I := by
      rw [e, e, ← Complex.exp_sub, ← Complex.exp_mul_I]; congr 1; push_cast; ring
    rw [Complex.angle_eq_abs_arg (x := e x) (y := e y) (Complex.exp_ne_zero _) (Complex.exp_ne_zero _), hq,
      Complex.arg_cos_add_sin_mul_I ⟨by linarith, hb⟩, abs_of_nonneg ha]
  rcases le_total y x with h0 | h0
  · rw [abs_of_nonneg (by linarith)] at h ⊢; exact key x y h0 h
  · rw [abs_of_nonpos (by linarith)] at h ⊢
    rw [InnerProductGeometry.angle_comm, key y x h0 (by linarith)]; ring

/-- Tetiva: e a − e p = 2 sin((p − a)/2) · e((a + p)/2 − 90).
pomozno -/
theorem tetiva (a p : ℝ) : e a - e p = (2 * Real.sin ((p - a) / 2 * π / 180)) • e ((a + p) / 2 - 90) := by
  have h1 : e a = e ((a + p) / 2) * Complex.exp (-(((p - a) / 2 * π / 180 : ℝ) * Complex.I)) := by
    rw [e, e, ← Complex.exp_add]; congr 1; push_cast; ring
  have h2 : e p = e ((a + p) / 2) * Complex.exp (((p - a) / 2 * π / 180 : ℝ) * Complex.I) := by
    rw [e, e, ← Complex.exp_add]; congr 1; push_cast; ring
  have h3 : e ((a + p) / 2 - 90) = e ((a + p) / 2) * (-Complex.I) := by
    rw [e, e, show (((((a + p) / 2 - 90) * π / 180 : ℝ) : ℂ)) * Complex.I =
      (((a + p) / 2 * π / 180 : ℝ) : ℂ) * Complex.I + -(π / 2 * Complex.I) by push_cast; ring, Complex.exp_add,
      Complex.exp_neg, Complex.exp_pi_div_two_mul_I, Complex.inv_I]
  rw [h3, h1, h2, Complex.real_smul]
  generalize ((p - a) / 2 * π / 180 : ℝ) = d
  rw [← neg_mul, ← Complex.ofReal_neg, Complex.exp_mul_I, Complex.exp_mul_I]
  push_cast
  rw [Complex.cos_neg, Complex.sin_neg]
  ring

/-- Smer od P = T s p proti A = T s a (a < p < a + 360) je smer (a + p)/2 − 90.
pomozno -/
theorem krak (s : Sphere ℂ) (hr : 0 < s.radius) (a p : ℝ) (h1 : a < p) (h2 : p < a + 360) :
    ∃ c : ℝ, 0 < c ∧ T s a - T s p = c • e ((a + p) / 2 - 90) := by
  have hp := Real.pi_pos
  refine ⟨s.radius * (2 * Real.sin ((p - a) / 2 * π / 180)), ?_, ?_⟩
  · have : 0 < Real.sin ((p - a) / 2 * π / 180) := by
      apply Real.sin_pos_of_pos_of_lt_pi
      · have : 0 < p - a := by linarith
        positivity
      · rw [div_lt_iff₀ (by norm_num)]; nlinarith
    positivity
  · rw [mul_smul, ← tetiva, T, T, smul_sub]; abel

/-- Obodni kot: P na loku od B do A (b < p < a + 360) vidi lok AB s središčnim kotom b − a pod kotom (b − a)/2.
pomozno -/
theorem obodni (s : Sphere ℂ) (hr : 0 < s.radius) (a b p : ℝ) (h1 : a < b) (h2 : b < p) (h3 : p < a + 360) :
    kot (T s a) (T s p) (T s b) = (b - a) / 2 := by
  obtain ⟨c, hc, e1⟩ := krak s hr a p (by linarith) h3
  obtain ⟨d, hd, e2⟩ := krak s hr b p h2 (by linarith)
  have hab : |(a + p) / 2 - 90 - ((b + p) / 2 - 90)| = (b - a) / 2 := by
    rw [abs_of_neg (by linarith)]; ring
  rw [kot_iff, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, e1, e2,
    InnerProductGeometry.angle_smul_left_of_pos _ _ hc, InnerProductGeometry.angle_smul_right_of_pos _ _ hd,
    kot_e _ _ (by rw [hab]; linarith), hab]

/-- Obodni kot s točke R na loku AB: 180 − (b − a)/2.
pomozno -/
theorem obodni' (s : Sphere ℂ) (hr : 0 < s.radius) (a b p : ℝ) (h1 : a < p) (h2 : p < b) (h3 : b < a + 360) :
    kot (T s a) (T s p) (T s b) = 180 - (b - a) / 2 := by
  have h := obodni s hr b (a + 360) (p + 360) h3 (by linarith) (by linarith)
  rw [T_360, T_360] at h
  rw [kot_comm, h]; ring

/-- Središčni kot nad lokom AB, 0 ≤ b − a ≤ 180.
pomozno -/
theorem sredisci (s : Sphere ℂ) (hr : 0 < s.radius) (a b : ℝ) (h1 : a ≤ b) (h2 : b - a ≤ 180) :
    kot (T s a) s.center (T s b) = b - a := by
  have hab : |a - b| = b - a := by rw [abs_of_nonpos (by linarith)]; ring
  rw [kot_iff, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, T, T, add_sub_cancel_left, add_sub_cancel_left,
    InnerProductGeometry.angle_smul_left_of_pos _ _ hr, InnerProductGeometry.angle_smul_right_of_pos _ _ hr,
    kot_e _ _ (by rw [hab]; linarith), hab]

/-- Koti tetivnega štirikotnika ABCD.
pomozno -/
theorem koti (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) :
    kot (T s d) (T s a) (T s b) = (d - b) / 2 ∧ kot (T s a) (T s b) (T s c) = 180 - (c - a) / 2 ∧
      kot (T s b) (T s c) (T s d) = 180 - (d - b) / 2 ∧ kot (T s c) (T s d) (T s a) = (c - a) / 2 := by
  refine ⟨?_, obodni' s hr a c b h1 h2 (by linarith), obodni' s hr b d c h2 h3 (by linarith), ?_⟩
  · have := obodni s hr b d (a + 360) (by linarith) h4 (by linarith)
    rwa [T_360, kot_comm] at this
  · rw [kot_comm]; exact obodni s hr a c d (by linarith) h3 h4

/-- Enotska krožnica s središčem 0.
pomozno -/
noncomputable def k₁ : Sphere ℂ := ⟨0, 1⟩

/-- Polmer je pozitiven.
pomozno -/
theorem k₁_r : 0 < k₁.radius := one_pos

/-! ## Obodni in središčni kot -/

/-- Razlaga, prvi primer (za vsak ω): A = T s a, P = T s (a + 180) nasproti A, B = T s b, ω = b − a med 0 in 180. Trikotnik OPB je
enakokrak, ∠AOB = ∠OPB + ∠OBP; pri ω = 80° sta ∠OPB in ∠APB enaka 40°.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#en-primer
besedilo: »Ker sta $OP$ in $OB$ polmera, je trikotnik $OPB$ enakokrak. Kota ob osnovnici sta enaka: $\angle OPB = \angle OBP$. Točke $P$, $O$, $A$ ležijo na premici, zato je $\angle AOB$ zunanji kot trikotnika $OPB$. Zunanji kot je enak vsoti notranjih nesosednjih kotov, torej je dvakrat večji od $\angle OPB$. Ker je $\angle AOB = 80^\circ$, je $\angle OPB = 40^\circ$. Točka $O$ leži na kraku $PA$, zato je tudi $\angle APB = 40^\circ$.« -/
theorem en_primer (s : Sphere ℂ) (hr : 0 < s.radius) (a b : ℝ) (h1 : a < b) (h2 : b < a + 180) :
    dist s.center (T s (a + 180)) = dist s.center (T s b) ∧
    kot s.center (T s (a + 180)) (T s b) = kot s.center (T s b) (T s (a + 180)) ∧
    s.center = midpoint ℝ (T s (a + 180)) (T s a) ∧
    kot (T s a) s.center (T s b) = kot s.center (T s (a + 180)) (T s b) + kot s.center (T s b) (T s (a + 180)) ∧
    kot (T s a) s.center (T s b) = 2 * kot s.center (T s (a + 180)) (T s b) ∧
    kot (T s a) (T s (a + 180)) (T s b) = kot s.center (T s (a + 180)) (T s b) ∧
    (kot (T s a) s.center (T s b) = 80 →
      kot s.center (T s (a + 180)) (T s b) = 40 ∧ kot (T s a) (T s (a + 180)) (T s b) = 40) := by
  have d1 : dist s.center (T s (a + 180)) = s.radius := by rw [dist_comm]; exact T_mem s hr _
  have d2 : dist s.center (T s b) = s.radius := by rw [dist_comm]; exact T_mem s hr _
  have he : e (a + 180) = -e a := by
    rw [e, e, show ((((a + 180) * π / 180 : ℝ) : ℂ)) * Complex.I = ((a * π / 180 : ℝ) : ℂ) * Complex.I + π * Complex.I by
      push_cast; ring, Complex.exp_add, Complex.exp_pi_mul_I, mul_neg_one]
  have hm : s.center = midpoint ℝ (T s (a + 180)) (T s a) := by
    rw [midpoint_eq_smul_add, T, T, he, invOf_eq_inv]; module
  have hOP : s.center - T s (a + 180) = (1 / 2 : ℝ) • (T s a - T s (a + 180)) := by
    rw [T, T, he]; module
  have k1 : kot (T s a) (T s (a + 180)) (T s b) = kot s.center (T s (a + 180)) (T s b) := by
    rw [kot, kot]; congr 2
    rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, hOP,
      InnerProductGeometry.angle_smul_left_of_pos _ _ (by norm_num)]
  have k2 := obodni s hr a b (a + 180) h1 h2 (by linarith)
  have k3 := sredisci s hr a b h1.le (by linarith)
  have k4 : kot s.center (T s (a + 180)) (T s b) = kot s.center (T s b) (T s (a + 180)) := by
    rw [kot, kot]; congr 2
    have hn : ‖s.center - T s (a + 180)‖ = ‖s.center - T s b‖ := by rw [← dist_eq_norm, ← dist_eq_norm, d1, d2]
    have h := InnerProductGeometry.angle_sub_eq_angle_sub_rev_of_norm_eq hn
    rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub]
    rwa [sub_sub_sub_cancel_left, sub_sub_sub_cancel_left] at h
  refine ⟨d1.trans d2.symm, k4, hm, ?_, ?_, k1, fun h80 => ?_⟩
  · rw [← k4, ← k1, k2, k3]; ring
  · rw [← k1, k2, k3]; ring
  · rw [k3] at h80; rw [← k1, k2, h80]; norm_num

example := en_primer k₁ k₁_r 0 80 (by norm_num) (by norm_num)

/-- Izrek o obodnem kotu: ω je središčni kot loka AB, ki ne vsebuje P (ω = ∠AOB, če je ω ≤ 180°), φ = ∠APB. Velja za vsako lego
središča.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#izrek
besedilo: »$$\varphi = \frac{\omega}{2}$$« -/
theorem izrek (s : Sphere ℂ) (hr : 0 < s.radius) (a b p : ℝ) (h1 : a < b) (h2 : b < p) (h3 : p < a + 360) :
    kot (T s a) (T s p) (T s b) = (b - a) / 2 ∧ (b - a ≤ 180 → kot (T s a) s.center (T s b) = b - a ∧
      kot (T s a) (T s p) (T s b) = kot (T s a) s.center (T s b) / 2) := by
  refine ⟨obodni s hr a b p h1 h2 h3, fun h => ?_⟩
  rw [obodni s hr a b p h1 h2 h3, sredisci s hr a b h1.le h]
  exact ⟨rfl, rfl⟩

example := (izrek k₁ k₁_r 0 80 200 (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-- Posledica 1: vsi obodni koti nad istim lokom so enaki.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#isti-lok
besedilo: »1. Vsi obodni koti nad istim lokom so enaki.« -/
theorem isti_lok (s : Sphere ℂ) (hr : 0 < s.radius) (a b p q : ℝ) (h1 : a < b) (h2 : b < p) (h3 : p < a + 360)
    (h4 : b < q) (h5 : q < a + 360) : kot (T s a) (T s p) (T s b) = kot (T s a) (T s q) (T s b) := by
  rw [obodni s hr a b p h1 h2 h3, obodni s hr a b q h1 h4 h5]

example := isti_lok k₁ k₁_r 0 80 200 300 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Talesov izrek: AB je premer, P je na krožnici (izrojeni primer P = A ali P = B je zajet po dogovoru Mathliba, da je kot z
ničelnim vektorjem 90°).
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#tales
besedilo: »2. **Talesov izrek:** če je $AB$ premer, je $\omega = 180^\circ$, zato je obodni kot $90^\circ$.« -/
theorem tales (s : Sphere ℂ) (hr : 0 < s.radius) (A B P : ℂ) (h : s.IsDiameter A B) (hP : P ∈ s) :
    kot A s.center B = 180 ∧ kot A P B = 90 := by
  constructor
  · rw [kot_iff, (Sphere.angle_center_eq_pi_iff_isDiameter (h.left_mem) (h.right_mem) hr.ne').2 h]; ring
  · rw [kot_iff, (Sphere.angle_eq_pi_div_two_iff_mem_sphere_of_isDiameter h).2 hP]; ring

example := tales k₁ k₁_r 1 (-1) Complex.I ⟨by simp [mem_sphere, k₁], by simp [k₁]⟩ (by simp [mem_sphere, k₁])

/-- Posledica 3: R na manjšem loku AB (a < r < b, ω = b − a < 180): kot stoji nad večjim lokom (središčni kot 360 − ω) in
je 180 − φ; pri ω = 80 je φ = 40 in ∠ARB = 140.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#manjsi-lok
besedilo: »3. Točka $R$ na manjšem loku vidi tetivo pod kotom $180^\circ - \varphi$. Ta kot stoji namreč nad večjim lokom, katerega središčni kot je $360^\circ - \omega$, polovica tega pa je $180^\circ - \varphi$. Za Majin tir: $180^\circ - 40^\circ = 140^\circ$.« -/
theorem manjsi_lok (s : Sphere ℂ) (hr : 0 < s.radius) (a b r p : ℝ) (h1 : a < r) (h2 : r < b) (h3 : b - a < 180)
    (h4 : b < p) (h5 : p < a + 360) :
    kot (T s a) (T s r) (T s b) = 180 - kot (T s a) (T s p) (T s b) ∧
    kot (T s a) (T s r) (T s b) = (360 - kot (T s a) s.center (T s b)) / 2 ∧
    (kot (T s a) s.center (T s b) = 80 → kot (T s a) (T s r) (T s b) = 180 - 40) ∧ (180 : ℝ) - 40 = 140 := by
  rw [obodni' s hr a b r h1 h2 (by linarith), obodni s hr a b p (by linarith) h4 h5,
    sredisci s hr a b (by linarith) h3.le]
  exact ⟨rfl, by ring, fun h => by rw [h]; norm_num, by norm_num⟩

example := manjsi_lok k₁ k₁_r 0 80 30 200 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Obrat Talesovega izreka: če D in E vidita AB pod pravim kotom, ležita na krožnici s premerom AB.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#tales-obrat
besedilo: »Dva prava kota nad isto daljico dasta krožnico, ki ima to daljico za premer« -/
theorem tales_obrat (A B D E : ℂ) (hD : kot A D B = 90) (hE : kot A E B = 90) :
    (Sphere.ofDiameter A B).IsDiameter A B ∧ D ∈ Sphere.ofDiameter A B ∧ E ∈ Sphere.ofDiameter A B ∧
    Cospherical ({A, B, D, E} : Set ℂ) := by
  have hs : ∀ N : ℂ, kot A N B = 90 → N ∈ Sphere.ofDiameter A B := by
    intro N hN
    rw [← Sphere.angle_eq_pi_div_two_iff_mem_sphere_ofDiameter, (kot_iff _ _ _ _).1 hN]; ring
  have hdi := Sphere.isDiameter_ofDiameter A B
  refine ⟨hdi, hs _ hD, hs _ hE, (Sphere.ofDiameter A B).center, (Sphere.ofDiameter A B).radius, fun q hq => ?_⟩
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq
  rcases hq with rfl | rfl | rfl | rfl
  · exact hdi.left_mem
  · exact hdi.right_mem
  · exact hs _ hD
  · exact hs _ hE

example := tales_obrat 1 (-1) Complex.I (-Complex.I)
  ((tales k₁ k₁_r 1 (-1) Complex.I ⟨by simp [mem_sphere, k₁], by simp [k₁]⟩ (by simp [mem_sphere, k₁])).2)
  ((tales k₁ k₁_r 1 (-1) (-Complex.I) ⟨by simp [mem_sphere, k₁], by simp [k₁]⟩ (by simp [mem_sphere, k₁])).2)

/-- Kot med tangento in tetivo: A = T s a, B = T s b, tangenta v A ima smer a + 90 (pravokotna na polmer), točka na njej je
A + k·e(a + 90), k > 0, na isti strani kot lok AB; P je na drugem loku (z druge strani tetive).
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#tangenta-tetiva
besedilo: »Kot med tangento v $A$ in tetivo $AB$ je zato enak obodnemu kotu nad tetivo $AB$ z druge strani.« -/
theorem tangenta_tetiva (s : Sphere ℂ) (hr : 0 < s.radius) (a b p k : ℝ) (h1 : a < b) (h2 : b < p) (h3 : p < a + 360) (hk : 0 < k) :
    inner ℝ (k • e (a + 90)) (T s a - s.center) = 0 ∧
    kot (T s a + k • e (a + 90)) (T s a) (T s b) = kot (T s a) (T s p) (T s b) := by
  constructor
  · have : e (a + 90) = Complex.I * e a := by
      rw [e, e, show ((((a + 90) * π / 180 : ℝ) : ℂ)) * Complex.I = ((a * π / 180 : ℝ) : ℂ) * Complex.I + π / 2 * Complex.I by
        push_cast; ring, Complex.exp_add, Complex.exp_pi_div_two_mul_I, mul_comm]
    rw [T, add_sub_cancel_left, real_inner_smul_left, real_inner_smul_right, this, Complex.inner]
    simp; right; right; ring
  · obtain ⟨c, hc, e2⟩ := krak s hr b (a + 360) (by linarith) (by linarith)
    rw [T_360] at e2
    have hv : |a + 90 - ((b + (a + 360)) / 2 - 90)| = (b - a) / 2 := by
      rw [abs_of_neg (by linarith)]; ring
    rw [obodni s hr a b p h1 h2 h3, kot_iff, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, add_sub_cancel_left, e2,
      InnerProductGeometry.angle_smul_left_of_pos _ _ hk, InnerProductGeometry.angle_smul_right_of_pos _ _ hc,
      kot_e _ _ (by rw [hv]; linarith), hv]

example := tangenta_tetiva k₁ k₁_r 0 80 200 1 (by norm_num) (by norm_num) (by norm_num) one_pos

/-- Premisli: nad lokom 80° je obodni kot za vsako lego P 40° in kot med tangento v A in tetivo AB prav tako 40°.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#tangenta-stirideset
besedilo: »Ko $P$ doseže $A$, kot med tangento in tetivo $AB$ meri prav tako $40^\circ$.« -/
theorem tangenta_stirideset (s : Sphere ℂ) (hr : 0 < s.radius) (a k : ℝ) (hk : 0 < k) :
    (∀ p, a + 80 < p → p < a + 360 → kot (T s a) (T s p) (T s (a + 80)) = 40) ∧
    inner ℝ (k • e (a + 90)) (T s a - s.center) = 0 ∧ kot (T s a + k • e (a + 90)) (T s a) (T s (a + 80)) = 40 := by
  have h : ∀ p, a + 80 < p → p < a + 360 → kot (T s a) (T s p) (T s (a + 80)) = 40 := fun p h1 h2 => by
    rw [obodni s hr a (a + 80) p (by linarith) h1 h2]; ring
  have h2 := tangenta_tetiva s hr a (a + 80) (a + 200) k (by linarith) (by linarith) (by linarith) hk
  exact ⟨h, h2.1, h2.2.trans (h _ (by linarith) (by linarith))⟩

example := tangenta_stirideset k₁ k₁_r 0 1 one_pos

/-! ## Tetivni štirikotnik -/

/-- Vsota nasprotnih kotov α (pri A) in γ (pri C) tetivnega štirikotnika.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#nasprotna-ac
besedilo: »$$\alpha + \gamma = 180^\circ$$« -/
theorem nasprotna_ac (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) : kot (T s d) (T s a) (T s b) + kot (T s b) (T s c) (T s d) = 180 := by
  obtain ⟨e1, e2, e3, e4⟩ := koti s hr a b c d h1 h2 h3 h4
  rw [e1, e3]; ring

example := nasprotna_ac k₁ k₁_r 0 90 180 270 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vsota nasprotnih kotov β (pri B) in δ (pri D).
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#nasprotna-bd
besedilo: »in enako $\beta + \delta = 180^\circ$.« -/
theorem nasprotna_bd (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) : kot (T s a) (T s b) (T s c) + kot (T s c) (T s d) (T s a) = 180 := by
  obtain ⟨e1, e2, e3, e4⟩ := koti s hr a b c d h1 h2 h3 h4
  rw [e2, e4]; ring

example := nasprotna_bd k₁ k₁_r 0 90 180 270 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogoji tetivnosti -/

/-- Skalarni produkt v koordinatah.
pomozno -/
def dt (u v : ℂ) : ℝ := u.re * v.re + u.im * v.im

/-- Determinanta v koordinatah.
pomozno -/
def dd (u v : ℂ) : ℝ := u.re * v.im - u.im * v.re

/-- Kosinus in sinus kota s skalarnim produktom in determinanto.
pomozno -/
theorem cos_sin (u v : ℂ) : Real.cos (InnerProductGeometry.angle u v) * (‖u‖ * ‖v‖) = dt u v ∧
    Real.sin (InnerProductGeometry.angle u v) * (‖u‖ * ‖v‖) = |dd u v| := by
  have hi : ∀ x y : ℂ, inner ℝ x y = dt x y := by
    intro x y
    rw [Complex.inner, Complex.mul_re, Complex.conj_re, Complex.conj_im, dt]; ring
  constructor
  · rw [InnerProductGeometry.cos_angle_mul_norm_mul_norm, hi]
  · rw [InnerProductGeometry.sin_angle_mul_norm_mul_norm, hi, hi, hi, ← Real.sqrt_sq_eq_abs]
    congr 1; simp only [dt, dd]; ring

/-- Pri dd ≠ 0 je kot strogo med 0 in π, vektorja nista 0.
pomozno -/
theorem strogo {u v : ℂ} (h : dd u v ≠ 0) : 0 < ‖u‖ * ‖v‖ ∧ 0 < Real.sin (InnerProductGeometry.angle u v) ∧
    0 < InnerProductGeometry.angle u v ∧ InnerProductGeometry.angle u v < π := by
  have hu : u ≠ 0 := by rintro rfl; simp [dd] at h
  have hv : v ≠ 0 := by rintro rfl; simp [dd] at h
  have hn : 0 < ‖u‖ * ‖v‖ := mul_pos (norm_pos_iff.2 hu) (norm_pos_iff.2 hv)
  have hs : 0 < Real.sin (InnerProductGeometry.angle u v) := by
    have h1 := (cos_sin u v).2
    have h2 : 0 < |dd u v| := abs_pos.2 h
    rw [← h1] at h2
    exact pos_of_mul_pos_left h2 hn.le
  refine ⟨hn, hs, lt_of_le_of_ne (InnerProductGeometry.angle_nonneg _ _) ?_,
    lt_of_le_of_ne (InnerProductGeometry.angle_le_pi _ _) ?_⟩
  · intro h0; rw [← h0, Real.sin_zero] at hs; exact lt_irrefl _ hs
  · intro h0; rw [h0, Real.sin_pi] at hs; exact lt_irrefl _ hs

/-- Enaka kota ↔ enaka kotangensa.
pomozno -/
theorem enak_iff {u v x y : ℂ} (h : dd u v ≠ 0) (h' : dd x y ≠ 0) :
    InnerProductGeometry.angle u v = InnerProductGeometry.angle x y ↔ dt u v * |dd x y| = dt x y * |dd u v| := by
  obtain ⟨n1, s1, a1, b1⟩ := strogo h
  obtain ⟨n2, s2, a2, b2⟩ := strogo h'
  rw [← (cos_sin u v).1, ← (cos_sin u v).2, ← (cos_sin x y).1, ← (cos_sin x y).2]
  set α := InnerProductGeometry.angle u v
  set β := InnerProductGeometry.angle x y
  constructor
  · intro h0; rw [h0]; ring
  · intro h0
    have h1 : Real.sin (β - α) = 0 := by
      rw [Real.sin_sub]
      have : (Real.sin β * Real.cos α - Real.cos β * Real.sin α) * ((‖u‖ * ‖v‖) * (‖x‖ * ‖y‖)) = 0 := by
        linear_combination h0
      exact (mul_eq_zero.1 this).resolve_right (mul_pos n1 n2).ne'
    rw [Real.sin_eq_zero_iff_of_lt_of_lt (by linarith) (by linarith)] at h1
    linarith

/-- Kota z vsoto π ↔ nasprotna kotangensa.
pomozno -/
theorem dop_iff {u v x y : ℂ} (h : dd u v ≠ 0) (h' : dd x y ≠ 0) :
    InnerProductGeometry.angle u v + InnerProductGeometry.angle x y = π ↔ dt u v * |dd x y| + dt x y * |dd u v| = 0 := by
  obtain ⟨n1, s1, a1, b1⟩ := strogo h
  obtain ⟨n2, s2, a2, b2⟩ := strogo h'
  rw [← (cos_sin u v).1, ← (cos_sin u v).2, ← (cos_sin x y).1, ← (cos_sin x y).2]
  set α := InnerProductGeometry.angle u v
  set β := InnerProductGeometry.angle x y
  constructor
  · intro h0
    rw [show β = π - α by linarith, Real.cos_pi_sub, Real.sin_pi_sub]; ring
  · intro h0
    have h1 : Real.sin (α + β - π) = 0 := by
      rw [Real.sin_sub_pi, Real.sin_add]
      have : (Real.sin α * Real.cos β + Real.cos α * Real.sin β) * ((‖u‖ * ‖v‖) * (‖x‖ * ‖y‖)) = 0 := by
        linear_combination h0
      rw [(mul_eq_zero.1 this).resolve_right (mul_pos n1 n2).ne', neg_zero]
    rw [Real.sin_eq_zero_iff_of_lt_of_lt (by linarith) (by linarith)] at h1
    linarith

/-- Kvadrat razdalje v koordinatah.
pomozno -/
theorem kv (z w : ℂ) : dist z w ^ 2 = (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 := by
  rw [Complex.dist_eq_re_im, Real.sq_sqrt (by positivity)]

/-- A, B, X, Y so na isti krožnici ↔ X in Y imata nad AB isti predznačeni kotangens (X, Y nista na premici AB).
pomozno -/
theorem krog_iff (A B X Y : ℂ) (hX : dd (A - X) (B - X) ≠ 0) (hY : dd (A - Y) (B - Y) ≠ 0) :
    Cospherical ({A, B, X, Y} : Set ℂ) ↔
      dt (A - X) (B - X) * dd (A - Y) (B - Y) = dt (A - Y) (B - Y) * dd (A - X) (B - X) := by
  constructor
  · rintro ⟨o, r, h⟩
    have a1 := kv A o
    have b1 := kv B o
    have x1 := kv X o
    have y1 := kv Y o
    rw [h _ (by simp)] at a1 b1 x1 y1
    have hN : (B.re - A.re) ^ 2 + (B.im - A.im) ^ 2 ≠ 0 := by
      intro h0
      apply hX
      have e1 : B.re - A.re = 0 := by nlinarith [sq_nonneg (B.re - A.re), sq_nonneg (B.im - A.im)]
      have e2 : B.im - A.im = 0 := by nlinarith [sq_nonneg (B.re - A.re), sq_nonneg (B.im - A.im)]
      simp only [dd, Complex.sub_re, Complex.sub_im]
      linear_combination (A.im - X.im) * (-e1) + (A.re - X.re) * e2
    set k := 2 * ((o.im - (A.im + B.im) / 2) * (B.re - A.re) - (o.re - (A.re + B.re) / 2) * (B.im - A.im)) /
      ((B.re - A.re) ^ 2 + (B.im - A.im) ^ 2) with hk
    have hk' : k * ((B.re - A.re) ^ 2 + (B.im - A.im) ^ 2) =
        2 * ((o.im - (A.im + B.im) / 2) * (B.re - A.re) - (o.re - (A.re + B.re) / 2) * (B.im - A.im)) := by
      rw [hk]; field_simp
    have hp : (o.re - (A.re + B.re) / 2) * (B.re - A.re) + (o.im - (A.im + B.im) / 2) * (B.im - A.im) = 0 := by
      linear_combination (1 / 2) * (b1 - a1)
    have o1 : o.re - (A.re + B.re) / 2 = -(k / 2) * (B.im - A.im) := by
      apply mul_left_cancel₀ hN
      linear_combination (B.re - A.re) * hp + (1 / 2) * (B.im - A.im) * hk'
    have o2 : o.im - (A.im + B.im) / 2 = (k / 2) * (B.re - A.re) := by
      apply mul_left_cancel₀ hN
      linear_combination (B.im - A.im) * hp - (1 / 2) * (B.re - A.re) * hk'
    have key : ∀ Z : ℂ, r ^ 2 = (Z.re - o.re) ^ 2 + (Z.im - o.im) ^ 2 → dt (A - Z) (B - Z) = k * dd (A - Z) (B - Z) := by
      intro Z hZ
      simp only [dt, dd, Complex.sub_re, Complex.sub_im]
      have o1' : o.re = (A.re + B.re) / 2 - (k / 2) * (B.im - A.im) := by linarith
      have o2' : o.im = (A.im + B.im) / 2 + (k / 2) * (B.re - A.re) := by linarith
      rw [o1', o2'] at hZ a1
      linear_combination a1 - hZ
    rw [key X x1, key Y y1]; ring
  · intro h
    set k := dt (A - X) (B - X) / dd (A - X) (B - X) with hk
    have kX : dt (A - X) (B - X) = k * dd (A - X) (B - X) := by rw [hk, div_mul_cancel₀ _ hX]
    have kY : dt (A - Y) (B - Y) = k * dd (A - Y) (B - Y) := by
      rw [hk, div_mul_eq_mul_div, eq_div_iff hX, h]
    set o : ℂ := ⟨(A.re + B.re) / 2 - (k / 2) * (B.im - A.im), (A.im + B.im) / 2 + (k / 2) * (B.re - A.re)⟩ with ho
    simp only [dt, dd, Complex.sub_re, Complex.sub_im] at kX kY
    refine ⟨o, dist A o, fun p hp => ?_⟩
    rw [← pow_left_inj₀ dist_nonneg dist_nonneg two_ne_zero, kv, kv, ho]
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hp
    rcases hp with rfl | rfl | rfl | rfl
    · rfl
    · ring
    · linear_combination kX
    · linear_combination kY

/-- `stran` je determinanta krakov kota nad AB.
pomozno -/
theorem stran_dd (A B X : ℂ) : dd (A - X) (B - X) = stran A B X := by
  simp only [dd, stran, Complex.sub_re, Complex.sub_im]; ring

/-- Pogoj 3 (natanko tedaj): C in D na isti strani premice AB; A, B, C, D so na isti krožnici ↔ ∠ACB = ∠ADB.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#pogoj3
besedilo: »3. Stranica se iz drugih dveh oglišč vidi pod enakim kotom, na primer $\angle ACB = \angle ADB$, pri čemer $C$ in $D$ ležita na isti strani premice $AB$.« -/
theorem pogoj3 (A B C D : ℂ) (h : 0 < stran A B C * stran A B D) :
    Cospherical ({A, B, C, D} : Set ℂ) ↔ kot A C B = kot A D B := by
  have hC : dd (A - C) (B - C) ≠ 0 := by rw [stran_dd]; rintro h0; rw [h0] at h; simp at h
  have hD : dd (A - D) (B - D) ≠ 0 := by rw [stran_dd]; rintro h0; rw [h0] at h; simp at h
  have h1 : kot A C B = kot A D B ↔ ∠ A C B = ∠ A D B := by
    rw [kot_iff, kot]
    have := Real.pi_ne_zero
    constructor <;> intro h <;> rw [h] <;> field_simp
  rw [h1, EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub,
    enak_iff hC hD, krog_iff A B C D hC hD, stran_dd, stran_dd]
  rcases pos_and_pos_or_neg_and_neg_of_mul_pos h with ⟨h2, h3⟩ | ⟨h2, h3⟩
  · rw [abs_of_pos h2, abs_of_pos h3]
  · rw [abs_of_neg h2, abs_of_neg h3]
    constructor <;> intro h4 <;> linarith

example := pogoj3 0 1 ⟨1, 1⟩ ⟨0, 1⟩ (by norm_num [stran])

/-- Pogoj 1 (natanko tedaj): B in D na različnih straneh diagonale AC (kot v konveksnem štirikotniku ABCD).
pomozno -/
theorem pogoj1' (A B C D : ℂ) (h : stran A C B * stran A C D < 0) :
    Cospherical ({A, C, B, D} : Set ℂ) ↔ kot A B C + kot A D C = 180 := by
  have hB : dd (A - B) (C - B) ≠ 0 := by rw [stran_dd]; rintro h0; rw [h0] at h; simp at h
  have hD : dd (A - D) (C - D) ≠ 0 := by rw [stran_dd]; rintro h0; rw [h0] at h; simp at h
  have h1 : kot A B C + kot A D C = 180 ↔ ∠ A B C + ∠ A D C = π := by
    rw [kot, kot, ← add_div, ← add_mul, div_eq_iff Real.pi_ne_zero]
    constructor <;> intro h <;> linarith
  rw [h1, EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub,
    dop_iff hB hD, krog_iff A C B D hB hD, stran_dd, stran_dd]
  rcases mul_neg_iff.1 h with ⟨h2, h3⟩ | ⟨h2, h3⟩
  · rw [abs_of_pos h2, abs_of_neg h3]
    constructor <;> intro h4 <;> linarith
  · rw [abs_of_neg h2, abs_of_pos h3]
    constructor <;> intro h4 <;> linarith

/-- Pogoj 1 (natanko tedaj): v konveksnem štirikotniku ABCD ležita A in C na različnih straneh diagonale BD, B in D na različnih
straneh AC. Štirikotnik je tetiven ↔ α + γ = 180° ↔ β + δ = 180°.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#pogoj1
besedilo: »Konveksen štirikotnik $ABCD$ je tetiven natanko tedaj, ko velja katerikoli od teh pogojev (v tetivnem štirikotniku zato veljajo vsi trije):« -/
theorem pogoj1 (A B C D E : ℂ) (h : stran A C B * stran A C D < 0) (h' : stran B D A * stran B D C < 0)
    (hs : 0 < stran A B C * stran A B D) (hE : Sbtw ℝ B C E) :
    (Cospherical ({A, B, C, D} : Set ℂ) ↔ kot B A D + kot B C D = 180) ∧
    (Cospherical ({A, B, C, D} : Set ℂ) ↔ kot A B C + kot A D C = 180) ∧
    (Cospherical ({A, B, C, D} : Set ℂ) ↔ kot D C E = kot B A D) ∧
    (Cospherical ({A, B, C, D} : Set ℂ) ↔ kot A C B = kot A D B) := by
  have e1 : ({B, D, A, C} : Set ℂ) = {A, B, C, D} := by ext x; simp; tauto
  have e2 : ({A, C, B, D} : Set ℂ) = {A, B, C, D} := by ext x; simp; tauto
  have p1 := pogoj1' B A D C h'
  have p2 := pogoj1' A B C D h
  rw [e1] at p1
  rw [e2] at p2
  have hz : kot B C D + kot D C E = 180 := by
    have h1 := EuclideanGeometry.angle_add_angle_eq_pi_of_angle_eq_pi D hE.angle₁₂₃_eq_pi
    rw [kot_comm B C D, kot, kot, ← add_div, ← add_mul, h1]
    field_simp
  refine ⟨p1, p2, p1.trans ?_, pogoj3 A B C D hs⟩
  constructor <;> intro h1 <;> linarith

example := pogoj1 0 1 ⟨1, 1⟩ ⟨0, 1⟩ ⟨1, 2⟩ (by norm_num [stran]) (by norm_num [stran]) (by norm_num [stran])
  ⟨⟨1 / 2, by norm_num, by rw [AffineMap.lineMap_apply]; apply Complex.ext <;> norm_num⟩,
    by intro h; have := congrArg Complex.im h; norm_num at this,
    by intro h; have := congrArg Complex.im h; norm_num at this⟩

/-- Premisli: v pravokotniku (paralelogram s pravim kotom pri A) sta α = γ = 90° in vsota 180°; v rombu sta α in γ enaka, vsota
180° pa velja natanko pri α = 90°, torej (romb s pravim kotom) pri kvadratu.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#pravokotnik-romb
besedilo: »Pri pravokotniku je $\alpha + \gamma = 90^\circ + 90^\circ = 180^\circ$. Pri rombu sta nasprotna kota enaka, $\alpha = \gamma$. Vsota $180^\circ$ bi pomenila $\alpha = 90^\circ$, torej kvadrat.« -/
theorem pravokotnik_romb (A B C D : ℂ) (h : C - B = D - A) :
    (kot D A B = 90 → kot B C D = 90 ∧ kot D A B + kot B C D = 90 + 90 ∧ (90 : ℝ) + 90 = 180) ∧
    (dist A B = dist A D → kot D A B = kot B C D ∧ (kot D A B + kot B C D = 180 ↔ kot D A B = 90)) := by
  have e : kot D A B = kot B C D := by
    rw [kot, kot]; congr 2
    have h1 : B - C = -(D - A) := by rw [← h]; ring
    have h2 : D - C = -(B - A) := by linear_combination -h
    rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, h1, h2,
      InnerProductGeometry.angle_neg_neg]
  rw [← e]
  exact ⟨fun h1 => ⟨h1, by rw [h1], by norm_num⟩, fun _ => ⟨rfl, by constructor <;> intro h1 <;> linarith⟩⟩

/-- Pravi kot iz skalarnega produkta 0.
pomozno -/
theorem pravi {A V B : ℂ} (h : dt (A - V) (B - V) = 0) : kot A V B = 90 := by
  have h1 : inner ℝ (A - V) (B - V) = 0 := by
    rw [Complex.inner, Complex.mul_re, Complex.conj_re, Complex.conj_im]
    simp only [dt] at h; linear_combination h
  rw [kot_iff, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub,
    InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _ |>.1 h1]
  ring

example := (pravokotnik_romb 0 1 ⟨1, 1⟩ ⟨0, 1⟩ (by apply Complex.ext <;> norm_num)).1 (pravi (by norm_num [dt]))
example := (pravokotnik_romb 0 1 ⟨1, 1⟩ ⟨0, 1⟩ (by apply Complex.ext <;> norm_num)).2
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)

/-! ## Primer 1 -/

/-- φ na večjem loku, 180 − φ na manjšem (ω = ∠AOB = b − a < 180).
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer1-pravilo
besedilo: »$\varphi = \dfrac{\omega}{2}$; na drugem loku $180^\circ - \varphi$« -/
theorem primer1_pravilo (s : Sphere ℂ) (hr : 0 < s.radius) (a b p r : ℝ) (h1 : a < r) (h2 : r < b) (h3 : b - a < 180)
    (h4 : b < p) (h5 : p < a + 360) :
    kot (T s a) (T s p) (T s b) = kot (T s a) s.center (T s b) / 2 ∧
      kot (T s a) (T s r) (T s b) = 180 - kot (T s a) (T s p) (T s b) :=
  ⟨((izrek s hr a b p (by linarith) h4 h5).2 h3.le).2, (manjsi_lok s hr a b r p h1 h2 h3 h4 h5).1⟩

example := primer1_pravilo k₁ k₁_r 0 110 200 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: ∠AOB = 110°, P na večjem loku.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer1-p
besedilo: »1. Iz lege $P$ je to obodni kot nad manjšim lokom: $\varphi = \frac{110^\circ}{2} = 55^\circ$.« -/
theorem primer1_p (s : Sphere ℂ) (hr : 0 < s.radius) (a b p : ℝ) (h1 : a < b) (h3 : b - a < 180)
    (h4 : b < p) (h5 : p < a + 360) (h : kot (T s a) s.center (T s b) = 110) :
    kot (T s a) (T s p) (T s b) = 110 / 2 ∧ (110 : ℝ) / 2 = 55 := by
  rw [((izrek s hr a b p h1 h4 h5).2 h3.le).2, h]
  exact ⟨rfl, by norm_num⟩

example := primer1_p k₁ k₁_r 0 110 200 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [sredisci k₁ k₁_r 0 110 (by norm_num) (by norm_num)]; norm_num)

/-- Primer 1, korak 2: oglišča A, R, B, P si sledijo po krožnici, P in R sta nasprotni.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer1-r
besedilo: »2. Štirikotnik $APBR$ je tetiven, $P$ in $R$ sta nasprotni oglišči, zato $\angle ARB = 180^\circ - 55^\circ = 125^\circ$.« -/
theorem primer1_r (s : Sphere ℂ) (hr : 0 < s.radius) (a b p r : ℝ) (h1 : a < r) (h2 : r < b) (h3 : b - a < 180)
    (h4 : b < p) (h5 : p < a + 360) (h : kot (T s a) s.center (T s b) = 110) :
    kot (T s a) (T s r) (T s b) = 180 - 55 ∧ (180 : ℝ) - 55 = 125 := by
  rw [(manjsi_lok s hr a b r p h1 h2 h3 h4 h5).1, (primer1_p s hr a b p (by linarith) h3 h4 h5 h).1]
  norm_num

example := primer1_r k₁ k₁_r 0 110 200 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [sredisci k₁ k₁_r 0 110 (by norm_num) (by norm_num)]; norm_num)

/-! ## Primer 2 -/

/-- C in D (oziroma P in Q) sta na istem loku nad tetivo AB; drugi del je vsota nasprotnih kotov štirikotnika ABPQ.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer2-pravilo
besedilo: »Obodni koti nad isto tetivo z iste strani so enaki; $\alpha + \gamma = 180^\circ$« -/
theorem primer2_pravilo (s : Sphere ℂ) (hr : 0 < s.radius) (a b p q : ℝ) (h1 : a < b) (h2 : b < p) (h3 : p < q)
    (h4 : q < a + 360) : kot (T s a) (T s p) (T s b) = kot (T s a) (T s q) (T s b) ∧
      kot (T s q) (T s a) (T s b) + kot (T s b) (T s p) (T s q) = 180 :=
  ⟨isti_lok s hr a b p q h1 h2 (by linarith) (by linarith) h4, nasprotna_ac s hr a b p q h1 h2 h3 h4⟩

example := primer2_pravilo k₁ k₁_r 0 90 180 270 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Delni koti tetivnega štirikotnika ob diagonalah.
pomozno -/
theorem delni (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) :
    kot (T s b) (T s a) (T s c) = (c - b) / 2 ∧ kot (T s c) (T s a) (T s d) = (d - c) / 2 ∧
    kot (T s a) (T s c) (T s d) = (a + 360 - d) / 2 ∧ kot (T s a) (T s b) (T s d) = (a + 360 - d) / 2 ∧
    kot (T s d) (T s b) (T s c) = (d - c) / 2 := by
  have e1 := obodni s hr b c (a + 360) h2 (by linarith) (by linarith)
  have e2 := obodni s hr c d (a + 360) h3 h4 (by linarith)
  have e3 := obodni s hr d (a + 360) (c + 360) h4 (by linarith) (by linarith)
  have e4 := obodni s hr d (a + 360) (b + 360) h4 (by linarith) (by linarith)
  have e5 := obodni s hr c d (b + 360) h3 (by linarith) (by linarith)
  simp only [T_360] at e1 e2 e3 e4 e5
  exact ⟨e1, e2, by rw [kot_comm, e3], by rw [kot_comm, e4], by rw [kot_comm, e5]⟩

/-- Loki AB, BC, CD, DA merijo 100, 70, 80, 110 stopinj.
pomozno -/
theorem podatki2 : kot (T k₁ 100) (T k₁ 0) (T k₁ 170) = 35 ∧ kot (T k₁ 170) (T k₁ 0) (T k₁ 250) = 40 ∧
    kot (T k₁ 0) (T k₁ 170) (T k₁ 250) = 55 := by
  obtain ⟨e1, e2, e3, -, -⟩ := delni k₁ k₁_r 0 100 170 250 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [e1, e2, e3]; norm_num

/-- Korak 1.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer2-bad
besedilo: »1. Diagonala $AC$ razdeli kot pri $A$: $\angle BAD = 35^\circ + 40^\circ = 75^\circ$.« -/
theorem primer2_bad (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) (k1 : kot (T s b) (T s a) (T s c) = 35) (k2 : kot (T s c) (T s a) (T s d) = 40) :
    kot (T s b) (T s a) (T s d) = kot (T s b) (T s a) (T s c) + kot (T s c) (T s a) (T s d) ∧
    kot (T s b) (T s a) (T s d) = 35 + 40 ∧ (35 : ℝ) + 40 = 75 := by
  have e0 : kot (T s b) (T s a) (T s d) = kot (T s b) (T s a) (T s c) + kot (T s c) (T s a) (T s d) := by
    obtain ⟨e1, e2, -, -, -⟩ := delni s hr a b c d h1 h2 h3 h4
    rw [kot_comm, (koti s hr a b c d h1 h2 h3 h4).1, e1, e2]; ring
  exact ⟨e0, by rw [e0, k1, k2], by norm_num⟩

example := primer2_bad k₁ k₁_r 0 100 170 250 (by norm_num) (by norm_num) (by norm_num) (by norm_num) podatki2.1 podatki2.2.1

/-- Korak 2.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer2-bcd
besedilo: »2. Kot pri $C$ je nasproten kotu pri $A$: $\angle BCD = 180^\circ - 75^\circ = 105^\circ$.« -/
theorem primer2_bcd (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) (k1 : kot (T s b) (T s a) (T s c) = 35) (k2 : kot (T s c) (T s a) (T s d) = 40) :
    kot (T s b) (T s c) (T s d) = 180 - 75 ∧ (180 : ℝ) - 75 = 105 := by
  have h := nasprotna_ac s hr a b c d h1 h2 h3 h4
  obtain ⟨-, e2, e3⟩ := primer2_bad s hr a b c d h1 h2 h3 h4 k1 k2
  rw [kot_comm, e2] at h
  exact ⟨by linarith, by norm_num⟩

example := primer2_bcd k₁ k₁_r 0 100 170 250 (by norm_num) (by norm_num) (by norm_num) (by norm_num) podatki2.1 podatki2.2.1

/-- Korak 3.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer2-abd
besedilo: »3. Kota $\angle ABD$ in $\angle ACD$ sta obodna nad tetivo $AD$, $B$ in $C$ sta na isti strani, zato $\angle ABD = 55^\circ$.« -/
theorem primer2_abd (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) (k3 : kot (T s a) (T s c) (T s d) = 55) :
    kot (T s a) (T s b) (T s d) = kot (T s a) (T s c) (T s d) ∧ kot (T s a) (T s b) (T s d) = 55 := by
  obtain ⟨-, -, e3, e4, -⟩ := delni s hr a b c d h1 h2 h3 h4
  have h : kot (T s a) (T s b) (T s d) = kot (T s a) (T s c) (T s d) := e4.trans e3.symm
  exact ⟨h, h.trans k3⟩

example := primer2_abd k₁ k₁_r 0 100 170 250 (by norm_num) (by norm_num) (by norm_num) (by norm_num) podatki2.2.2

/-- Korak 4.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer2-dbc
besedilo: »4. Kota $\angle DBC$ in $\angle DAC$ sta obodna nad tetivo $DC$, $A$ in $B$ sta na isti strani, zato $\angle DBC = 40^\circ$.« -/
theorem primer2_dbc (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) (k2 : kot (T s c) (T s a) (T s d) = 40) :
    kot (T s d) (T s b) (T s c) = kot (T s d) (T s a) (T s c) ∧ kot (T s d) (T s b) (T s c) = 40 := by
  obtain ⟨-, e2, -, -, e5⟩ := delni s hr a b c d h1 h2 h3 h4
  have h : kot (T s d) (T s b) (T s c) = kot (T s c) (T s a) (T s d) := e5.trans e2.symm
  exact ⟨by rw [h, kot_comm], h.trans k2⟩

example := primer2_dbc k₁ k₁_r 0 100 170 250 (by norm_num) (by norm_num) (by norm_num) (by norm_num) podatki2.2.1

/-- Korak 5.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer2-abc
besedilo: »5. Seštejemo: $\angle ABC = 55^\circ + 40^\circ = 95^\circ$.« -/
theorem primer2_abc (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) (k2 : kot (T s c) (T s a) (T s d) = 40) (k3 : kot (T s a) (T s c) (T s d) = 55) :
    kot (T s a) (T s b) (T s c) = kot (T s a) (T s b) (T s d) + kot (T s d) (T s b) (T s c) ∧
    kot (T s a) (T s b) (T s c) = 55 + 40 ∧ (55 : ℝ) + 40 = 95 := by
  have e0 : kot (T s a) (T s b) (T s c) = kot (T s a) (T s b) (T s d) + kot (T s d) (T s b) (T s c) := by
    obtain ⟨-, -, -, e4, e5⟩ := delni s hr a b c d h1 h2 h3 h4
    rw [(koti s hr a b c d h1 h2 h3 h4).2.1, e4, e5]; ring
  refine ⟨e0, ?_, by norm_num⟩
  rw [e0, (primer2_abd s hr a b c d h1 h2 h3 h4 k3).2, (primer2_dbc s hr a b c d h1 h2 h3 h4 k2).2]

example := primer2_abc k₁ k₁_r 0 100 170 250 (by norm_num) (by norm_num) (by norm_num) (by norm_num) podatki2.2.1 podatki2.2.2

/-- Korak 6: ∠ADC in vsota kotov trikotnika ACD.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer2-preizkus
besedilo: »6. Preizkus: $\angle ADC = 180^\circ - 95^\circ = 85^\circ$, v trikotniku $ACD$ pa $40^\circ + 55^\circ + 85^\circ = 180^\circ$.« -/
theorem primer2_preizkus (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) (k2 : kot (T s c) (T s a) (T s d) = 40) (k3 : kot (T s a) (T s c) (T s d) = 55) :
    kot (T s a) (T s d) (T s c) = 180 - 95 ∧ (180 : ℝ) - 95 = 85 ∧
    kot (T s c) (T s a) (T s d) + kot (T s a) (T s c) (T s d) + kot (T s a) (T s d) (T s c) = 40 + 55 + 85 ∧
    (40 : ℝ) + 55 + 85 = 180 := by
  have h := nasprotna_bd s hr a b c d h1 h2 h3 h4
  rw [(primer2_abc s hr a b c d h1 h2 h3 h4 k2 k3).2.1, kot_comm] at h
  have h' : kot (T s a) (T s d) (T s c) = 85 := by linarith
  rw [h', k2, k3]; norm_num

example := primer2_preizkus k₁ k₁_r 0 100 170 250 (by norm_num) (by norm_num) (by norm_num) (by norm_num) podatki2.2.1
  podatki2.2.2

/-- Odgovor primera 2.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer2-odgovor
besedilo: »7. Odgovor: $\angle ABC = 95^\circ$ in $\angle BCD = 105^\circ$.« -/
theorem primer2_odgovor (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) (k1 : kot (T s b) (T s a) (T s c) = 35) (k2 : kot (T s c) (T s a) (T s d) = 40)
    (k3 : kot (T s a) (T s c) (T s d) = 55) :
    kot (T s a) (T s b) (T s c) = 95 ∧ kot (T s b) (T s c) (T s d) = 105 := by
  rw [(primer2_abc s hr a b c d h1 h2 h3 h4 k2 k3).2.1, (primer2_bcd s hr a b c d h1 h2 h3 h4 k1 k2).1]
  norm_num

example := primer2_odgovor k₁ k₁_r 0 100 170 250 (by norm_num) (by norm_num) (by norm_num) (by norm_num) podatki2.1
  podatki2.2.1 podatki2.2.2

/-! ## Primer 3: višine -/

/-- Nožišče višine iz X na premico skozi Y in Z. -/
noncomputable def noz (X Y Z : ℂ) : ℂ := Y + (dt (X - Y) (Z - Y) / dt (Z - Y) (Z - Y)) • (Z - Y)

/-- Višinska točka trikotnika ABC. -/
noncomputable def vis (A B C : ℂ) : ℂ :=
  C + (dt (A - C) (B - C) / dd (A - C) (B - C)) • (-Complex.I * ((B - C) - (A - C)))

/-- Nožišče leži na premici YZ in XN ⊥ YZ.
pomozno -/
theorem noz_je (X Y Z : ℂ) (h : dt (Z - Y) (Z - Y) ≠ 0) :
    noz X Y Z ∈ line[ℝ, Y, Z] ∧ dt (X - noz X Y Z) (Z - Y) = 0 := by
  constructor
  · rw [noz, add_comm]; exact smul_vsub_vadd_mem_affineSpan_pair _ _ _
  · have e : dt (X - noz X Y Z) (Z - Y) =
        dt (X - Y) (Z - Y) - dt (X - Y) (Z - Y) / dt (Z - Y) (Z - Y) * dt (Z - Y) (Z - Y) := by
      rw [noz]
      generalize dt (X - Y) (Z - Y) / dt (Z - Y) (Z - Y) = q
      simp only [dt, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
        smul_eq_mul]
      ring
    rw [e, div_mul_cancel₀ _ h, sub_self]

/-- Višinska točka leži na višinah iz A in B.
pomozno -/
theorem vis_je (A B C : ℂ) (h : dd (A - C) (B - C) ≠ 0) :
    dt (vis A B C - A) (B - C) = 0 ∧ dt (vis A B C - B) (A - C) = 0 := by
  have key : dt (A - C) (B - C) / dd (A - C) (B - C) * dd (A - C) (B - C) = dt (A - C) (B - C) := div_mul_cancel₀ _ h
  rw [vis]
  generalize dt (A - C) (B - C) / dd (A - C) (B - C) = q at key ⊢
  simp only [dt, dd, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im,
    Complex.mul_re, Complex.mul_im, Complex.neg_re, Complex.neg_im, Complex.I_re, Complex.I_im, smul_eq_mul] at key ⊢
  constructor <;> linear_combination key

/-- Oster kot: skalarni produkt je pozitiven, determinanta ni 0.
pomozno -/
theorem oster {A V B : ℂ} (h0 : 0 < kot A V B) (h1 : kot A V B < 90) :
    0 < dt (A - V) (B - V) ∧ dd (A - V) (B - V) ≠ 0 := by
  have hp := Real.pi_pos
  have hk : ∠ A V B = kot A V B * π / 180 := (kot_iff A V B _).1 rfl
  rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub] at hk
  have a0 : 0 < InnerProductGeometry.angle (A - V) (B - V) := by rw [hk]; positivity
  have a1 : InnerProductGeometry.angle (A - V) (B - V) < π / 2 := by rw [hk, div_lt_iff₀ (by norm_num)]; nlinarith
  have hu : A - V ≠ 0 := by intro h; rw [h, InnerProductGeometry.angle_zero_left] at a1; exact lt_irrefl _ a1
  have hv : B - V ≠ 0 := by intro h; rw [h, InnerProductGeometry.angle_zero_right] at a1; exact lt_irrefl _ a1
  have hn : 0 < ‖A - V‖ * ‖B - V‖ := mul_pos (norm_pos_iff.2 hu) (norm_pos_iff.2 hv)
  constructor
  · rw [← (cos_sin _ _).1]
    exact mul_pos (Real.cos_pos_of_mem_Ioo ⟨by linarith, a1⟩) hn
  · rw [← abs_pos, ← (cos_sin _ _).2]
    exact mul_pos (Real.sin_pos_of_pos_of_lt_pi a0 (by linarith)) hn

/-- Vsota kotov trikotnika v stopinjah.
pomozno -/
theorem vsota (A B C : ℂ) (h : B ≠ A) : kot B A C + kot A B C + kot A C B = 180 := by
  have h1 := EuclideanGeometry.angle_add_angle_add_angle_eq_pi C h
  rw [kot_comm A C B, kot_comm B A C, kot, kot, kot, ← add_div, ← add_div, ← add_mul, ← add_mul,
    div_eq_iff Real.pi_ne_zero]
  linear_combination 180 * h1

/-- Zasuk za pravi kot ohrani kot.
pomozno -/
theorem zasuk (u v : ℂ) : InnerProductGeometry.angle (Complex.I * u) (Complex.I * v) = InnerProductGeometry.angle u v := by
  rw [InnerProductGeometry.angle, InnerProductGeometry.angle, norm_mul, norm_mul, Complex.norm_I, one_mul, one_mul,
    Complex.inner, Complex.inner]
  congr 2
  simp

/-- Ostrokoten trikotnik ABC, D in E nožišči višin iz A in B, H višinska točka: ∠CDE = ∠BAC, ∠CED = ∠ABC,
∠DHE = ∠AHB = 180° − ∠ACB.
pomozno -/
theorem visine (A B C : ℂ) (hA : 0 < kot B A C ∧ kot B A C < 90) (hB : 0 < kot A B C ∧ kot A B C < 90)
    (hC : 0 < kot A C B ∧ kot A C B < 90) :
    kot C (noz A C B) (noz B C A) = kot B A C ∧ kot C (noz B C A) (noz A C B) = kot A B C ∧
      kot (noz A C B) (vis A B C) (noz B C A) = 180 - kot A C B ∧ kot A (vis A B C) B = 180 - kot A C B := by
  obtain ⟨p1, -⟩ := oster hA.1 hA.2
  obtain ⟨p2, -⟩ := oster hB.1 hB.2
  obtain ⟨p3, d3⟩ := oster hC.1 hC.2
  obtain ⟨a, rfl⟩ : ∃ a, A = C + a := ⟨A - C, by ring⟩
  obtain ⟨b, rfl⟩ : ∃ b, B = C + b := ⟨B - C, by ring⟩
  simp only [add_sub_cancel_left, add_sub_add_left_eq_sub, sub_add_cancel_left] at p1 p2 p3 d3
  set p := dt a b with hp
  set Δ := dd a b with hΔ
  have ha : 0 < dt a a := by
    rcases (show 0 ≤ dt a a by simp only [dt]; nlinarith [sq_nonneg a.re, sq_nonneg a.im]).lt_or_eq with h | h
    · exact h
    · exfalso
      simp only [dt] at h
      have h1 : a.re = 0 := by nlinarith [sq_nonneg a.re, sq_nonneg a.im]
      have h2 : a.im = 0 := by nlinarith [sq_nonneg a.re, sq_nonneg a.im]
      rw [hp, dt, h1, h2] at p3; simp at p3
  have hb : 0 < dt b b := by
    rcases (show 0 ≤ dt b b by simp only [dt]; nlinarith [sq_nonneg b.re, sq_nonneg b.im]).lt_or_eq with h | h
    · exact h
    · exfalso
      simp only [dt] at h
      have h1 : b.re = 0 := by nlinarith [sq_nonneg b.re, sq_nonneg b.im]
      have h2 : b.im = 0 := by nlinarith [sq_nonneg b.re, sq_nonneg b.im]
      rw [hp, dt, h1, h2] at p3; simp at p3
  have hA' : 0 < dt a a - p := by
    have : dt (b - a) (-a) = dt a a - p := by simp only [hp, dt, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im]; ring
    rw [← this]; exact p1
  have hB' : 0 < dt b b - p := by
    have : dt (a - b) (-b) = dt b b - p := by simp only [hp, dt, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im]; ring
    rw [← this]; exact p2
  have hba : dt b a = p := by simp only [hp, dt]; ring
  have nD : noz (C + a) C (C + b) = C + (p / dt b b) • b := by
    rw [noz, add_sub_cancel_left, add_sub_cancel_left]
  have nE : noz (C + b) C (C + a) = C + (p / dt a a) • a := by
    rw [noz, add_sub_cancel_left, add_sub_cancel_left, hba]
  have nH : vis (C + a) (C + b) C = C + (p / Δ) • (-Complex.I * (b - a)) := by
    rw [vis, add_sub_cancel_left, add_sub_cancel_left]
  rw [nD, nE, nH]
  have hla : 0 < p / dt a a := div_pos p3 ha
  have hlb : 0 < p / dt b b := div_pos p3 hb
  have ea : p / dt a a * dt a a = p := div_mul_cancel₀ _ ha.ne'
  have eb : p / dt b b * dt b b = p := div_mul_cancel₀ _ hb.ne'
  have eΔ : p / Δ * Δ = p := div_mul_cancel₀ _ d3
  have hab : 0 < |Δ| := abs_pos.2 d3
  refine ⟨?_, ?_, ?_⟩
  · -- ∠CDE
    generalize p / dt a a = m at *
    generalize p / dt b b = l at *
    rw [kot, kot]; congr 2
    rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub,
      sub_add_cancel_left, add_sub_add_left_eq_sub, add_sub_add_left_eq_sub, sub_add_cancel_left]
    have d1 : dd (-(l • b)) (m • a - l • b) = l * m * Δ := by
      simp only [hΔ, dd, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im, Complex.smul_re, Complex.smul_im,
        smul_eq_mul]; ring
    have d2 : dd (b - a) (-a) = Δ := by
      simp only [hΔ, dd, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im]; ring
    have t1 : dt (-(l • b)) (m • a - l • b) = l * (l * dt b b - m * p) := by
      simp only [hp, dt, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im, Complex.smul_re, Complex.smul_im,
        smul_eq_mul]; ring
    have t2 : dt (b - a) (-a) = dt a a - p := by
      simp only [hp, dt, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im]; ring
    rw [enak_iff (by rw [d1]; positivity) (by rw [d2]; exact d3), d1, d2, t1, t2, abs_mul, abs_of_pos (mul_pos hlb hla), eb]
    linear_combination (-(l * |Δ|)) * ea
  · -- ∠CED
    generalize p / dt a a = m at *
    generalize p / dt b b = l at *
    rw [kot, kot]; congr 2
    rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub,
      sub_add_cancel_left, add_sub_add_left_eq_sub, add_sub_add_left_eq_sub, sub_add_cancel_left]
    have d1 : dd (-(m • a)) (l • b - m • a) = -(l * m * Δ) := by
      simp only [hΔ, dd, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im, Complex.smul_re, Complex.smul_im,
        smul_eq_mul]; ring
    have d2 : dd (a - b) (-b) = -Δ := by
      simp only [hΔ, dd, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im]; ring
    have t1 : dt (-(m • a)) (l • b - m • a) = m * (m * dt a a - l * p) := by
      simp only [hp, dt, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im, Complex.smul_re, Complex.smul_im,
        smul_eq_mul]; ring
    have t2 : dt (a - b) (-b) = dt b b - p := by
      simp only [hp, dt, Complex.sub_re, Complex.sub_im, Complex.neg_re, Complex.neg_im]; ring
    rw [enak_iff (by rw [d1]; exact neg_ne_zero.2 (by positivity)) (by rw [d2]; exact neg_ne_zero.2 d3), d1, d2, t1, t2,
      abs_neg, abs_neg, abs_mul, abs_of_pos (mul_pos hlb hla), ea]
    linear_combination (-(m * |Δ|)) * eb
  · -- ∠DHE in ∠AHB
    have hΔ2 : Δ ^ 2 = dt a a * dt b b - p ^ 2 := by simp only [hΔ, hp, dt, dd]; ring
    have vA : a - (p / Δ) • (-Complex.I * (b - a)) = (1 / Δ) • ((dt a a - p) • -(Complex.I * b)) := by
      apply Complex.ext <;>
      simp only [Complex.sub_re, Complex.sub_im, Complex.smul_re, Complex.smul_im, Complex.mul_re, Complex.mul_im,
        Complex.neg_re, Complex.neg_im, Complex.I_re, Complex.I_im, smul_eq_mul] <;> field_simp <;>
      simp only [hΔ, hp, dt, dd] <;> ring
    have vB : b - (p / Δ) • (-Complex.I * (b - a)) = (1 / Δ) • ((dt b b - p) • (Complex.I * a)) := by
      apply Complex.ext <;>
      simp only [Complex.sub_re, Complex.sub_im, Complex.smul_re, Complex.smul_im, Complex.mul_re, Complex.mul_im,
        Complex.neg_re, Complex.neg_im, Complex.I_re, Complex.I_im, smul_eq_mul] <;> field_simp <;>
      simp only [hΔ, hp, dt, dd] <;> ring
    have vD : (p / dt b b) • b - (p / Δ) • (-Complex.I * (b - a)) =
        (1 / Δ) • ((p / dt b b * (dt b b - p)) • (Complex.I * b)) := by
      have hb' := hb.ne'
      apply Complex.ext <;>
      simp only [Complex.sub_re, Complex.sub_im, Complex.smul_re, Complex.smul_im, Complex.mul_re, Complex.mul_im,
        Complex.neg_re, Complex.neg_im, Complex.I_re, Complex.I_im, smul_eq_mul] <;> field_simp <;>
      simp only [hΔ, hp, dt, dd] <;> ring
    have vE : (p / dt a a) • a - (p / Δ) • (-Complex.I * (b - a)) =
        (1 / Δ) • ((p / dt a a * (dt a a - p)) • -(Complex.I * a)) := by
      have ha' := ha.ne'
      apply Complex.ext <;>
      simp only [Complex.sub_re, Complex.sub_im, Complex.smul_re, Complex.smul_im, Complex.mul_re, Complex.mul_im,
        Complex.neg_re, Complex.neg_im, Complex.I_re, Complex.I_im, smul_eq_mul] <;> field_simp <;>
      simp only [hΔ, hp, dt, dd] <;> ring
    have h1 : (1 / Δ) ≠ 0 := one_div_ne_zero d3
    have hfin : ∀ x : ℝ, x = π - InnerProductGeometry.angle a b → x * 180 / π =
        180 - InnerProductGeometry.angle a b * 180 / π := by
      rintro x rfl
      have := Real.pi_ne_zero
      field_simp
    rw [kot, kot, kot, EuclideanGeometry.angle, EuclideanGeometry.angle, EuclideanGeometry.angle]
    simp only [vsub_eq_sub, add_sub_add_left_eq_sub, add_sub_cancel_left]
    rw [vA, vB, vD, vE, InnerProductGeometry.angle_smul_smul h1, InnerProductGeometry.angle_smul_smul h1,
      InnerProductGeometry.angle_smul_left_of_pos _ _ hA', InnerProductGeometry.angle_smul_right_of_pos _ _ hB',
      InnerProductGeometry.angle_smul_left_of_pos _ _ (mul_pos hlb hB'),
      InnerProductGeometry.angle_smul_right_of_pos _ _ (mul_pos hla hA')]
    constructor <;> apply hfin
    · rw [InnerProductGeometry.angle_neg_right, zasuk, InnerProductGeometry.angle_comm]
    · rw [InnerProductGeometry.angle_neg_left, zasuk, InnerProductGeometry.angle_comm]

/-- Korak 1: D je nožišče višine iz A na BC, E nožišče višine iz B na AC (`noz_je`); kota ADB in AEB sta prava, zato sta D in E
na krožnici s premerom AB in so A, B, D, E na isti krožnici (velja za vsak trikotnik).
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer3-krog
besedilo: »1. Kota $\angle ADB$ in $\angle AEB$ sta prava. Točki $D$ in $E$ vidita daljico $AB$ pod pravim kotom, zato ležita na krožnici s premerom $AB$. Štirikotnik $ABDE$ je tetiven.« -/
theorem primer3_krog (A B C : ℂ) (hBC : B ≠ C) (hAC : A ≠ C) :
    (noz A C B ∈ line[ℝ, C, B] ∧ noz B C A ∈ line[ℝ, C, A]) ∧
    kot A (noz A C B) B = 90 ∧ kot A (noz B C A) B = 90 ∧
    (Sphere.ofDiameter A B).IsDiameter A B ∧ noz A C B ∈ Sphere.ofDiameter A B ∧ noz B C A ∈ Sphere.ofDiameter A B ∧
    Cospherical ({A, B, noz A C B, noz B C A} : Set ℂ) := by
  have hn : ∀ X Y : ℂ, X ≠ Y → dt (X - Y) (X - Y) ≠ 0 := by
    intro X Y h h0
    apply h
    simp only [dt] at h0
    have h1 : (X - Y).re = 0 := by nlinarith [sq_nonneg (X - Y).re, sq_nonneg (X - Y).im]
    have h2 : (X - Y).im = 0 := by nlinarith [sq_nonneg (X - Y).re, sq_nonneg (X - Y).im]
    exact sub_eq_zero.1 (Complex.ext h1 h2)
  have key : ∀ X Y Z : ℂ, Z ≠ Y → dt (X - noz X Y Z) (Z - noz X Y Z) = 0 := by
    intro X Y Z h
    have h1 := (noz_je X Y Z (hn Z Y h)).2
    have h2 : Z - noz X Y Z = (1 - dt (X - Y) (Z - Y) / dt (Z - Y) (Z - Y)) • (Z - Y) := by rw [noz]; module
    rw [h2]
    simp only [dt, Complex.smul_re, Complex.smul_im, smul_eq_mul] at h1 ⊢
    linear_combination (1 - ((X - Y).re * (Z - Y).re + (X - Y).im * (Z - Y).im) / ((Z - Y).re * (Z - Y).re + (Z - Y).im * (Z - Y).im)) * h1
  have hD := pravi (key A C B hBC)
  have hE := pravi (key B C A hAC)
  rw [kot_comm] at hE
  exact ⟨⟨(noz_je A C B (hn B C hBC)).1, (noz_je B C A (hn A C hAC)).1⟩, hD, hE, tales_obrat A B _ _ hD hE⟩

example := primer3_krog 0 1 Complex.I (by intro h; have := congrArg Complex.re h; norm_num at this)
  (by intro h; have := congrArg Complex.im h; norm_num at this)

/-- Korak 3: tretji kot.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer3-acb
besedilo: »3. Tretji kot trikotnika: $\angle ACB = 180^\circ - 58^\circ - 70^\circ = 52^\circ$.« -/
theorem primer3_acb (A B C : ℂ) (hA : kot B A C = 58) (hB : kot A B C = 70) :
    kot A C B = 180 - 58 - 70 ∧ (180 : ℝ) - 58 - 70 = 52 := by
  have hne : B ≠ A := by
    rintro rfl
    have : kot B B C = 90 := by rw [kot_iff, EuclideanGeometry.angle_self_left]; ring
    linarith
  have h := vsota A B C hne
  exact ⟨by linarith, by norm_num⟩

/-- Trikotnik s koti 58°, 70°, 52° na enotski krožnici.
pomozno -/
theorem podatki3 : kot (T k₁ 104) (T k₁ 0) (T k₁ 220) = 58 ∧ kot (T k₁ 0) (T k₁ 104) (T k₁ 220) = 70 := by
  have h1 := obodni k₁ k₁_r 104 220 360 (by norm_num) (by norm_num) (by norm_num)
  have h2 := obodni' k₁ k₁_r 0 220 104 (by norm_num) (by norm_num) (by norm_num)
  have h3 := T_360 k₁ 0
  rw [zero_add] at h3
  rw [h3] at h1
  rw [h1, h2]; norm_num

example := primer3_acb _ _ _ podatki3.1 podatki3.2

/-- Trikotnik s kotoma 58° in 70° je ostrokoten, zato zanj velja `visine`.
pomozno -/
theorem visine_58_70 (A B C : ℂ) (hA : kot B A C = 58) (hB : kot A B C = 70) :
    kot C (noz A C B) (noz B C A) = kot B A C ∧ kot C (noz B C A) (noz A C B) = kot A B C ∧
      kot (noz A C B) (vis A B C) (noz B C A) = 180 - 52 ∧ kot A (vis A B C) B = 180 - 52 := by
  have hC : kot A C B = 52 := by
    have h := primer3_acb A B C hA hB
    exact h.1.trans h.2
  have h := visine A B C (by rw [hA]; norm_num) (by rw [hB]; norm_num) (by rw [hC]; norm_num)
  rwa [hC] at h

/-- Korak 2: D je nožišče višine iz A, E nožišče višine iz B.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer3-cde
besedilo: »Nasprotno oglišče je $A$, zato po pogoju 2 velja $\angle CDE = \angle BAC = 58^\circ$.« -/
theorem primer3_cde (A B C : ℂ) (hA : kot B A C = 58) (hB : kot A B C = 70) :
    kot C (noz A C B) (noz B C A) = kot B A C ∧ kot C (noz A C B) (noz B C A) = 58 :=
  ⟨(visine_58_70 A B C hA hB).1, (visine_58_70 A B C hA hB).1.trans hA⟩

example := primer3_cde _ _ _ podatki3.1 podatki3.2

/-- Pri nožiščih višin D in E sta prava kota: CD ⊥ HD, CE ⊥ HE.
pomozno -/
theorem prava_kota (A B C : ℂ) (h : dd (A - C) (B - C) ≠ 0) :
    kot C (noz A C B) (vis A B C) = 90 ∧ kot C (noz B C A) (vis A B C) = 90 := by
  have hv := vis_je A B C h
  have hb : dt (B - C) (B - C) ≠ 0 := by
    intro h0; apply h
    simp only [dt] at h0
    have h1 : (B - C).re = 0 := by nlinarith [sq_nonneg (B - C).re, sq_nonneg (B - C).im]
    have h2 : (B - C).im = 0 := by nlinarith [sq_nonneg (B - C).re, sq_nonneg (B - C).im]
    rw [dd, h1, h2]; ring
  have ha : dt (A - C) (A - C) ≠ 0 := by
    intro h0; apply h
    simp only [dt] at h0
    have h1 : (A - C).re = 0 := by nlinarith [sq_nonneg (A - C).re, sq_nonneg (A - C).im]
    have h2 : (A - C).im = 0 := by nlinarith [sq_nonneg (A - C).re, sq_nonneg (A - C).im]
    rw [dd, h1, h2]; ring
  have nD := (noz_je A C B hb).2
  have nE := (noz_je B C A ha).2
  have key : ∀ H X N V : ℂ, ∀ q : ℝ, N = C + q • V → dt (X - N) V = 0 → dt (H - X) V = 0 → dt (C - N) (H - N) = 0 := by
    intro H X N V q hN h1 h2
    have h3 : dt (H - N) V = 0 := by
      simp only [dt, Complex.sub_re, Complex.sub_im] at h1 h2 ⊢; linear_combination h1 + h2
    have h4 : C - N = (-q) • V := by rw [hN]; module
    rw [h4]
    simp only [dt, Complex.smul_re, Complex.smul_im, smul_eq_mul] at h3 ⊢
    linear_combination (-q) * h3
  exact ⟨pravi (key _ A _ (B - C) _ rfl nD hv.1), pravi (key _ B _ (A - C) _ rfl nE hv.2)⟩

/-- Korak 4: CDHE ima prava kota pri D in E (vsota 180°); ∠DHE je nasproten kotu pri C.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer3-dhe
besedilo: »4. Štirikotnik $CDHE$ ima prava kota pri $D$ in $E$, ki se seštejeta v $180^\circ$, zato je tetiven. Kot pri $H$ je nasproten kotu pri $C$: $\angle DHE = 180^\circ - 52^\circ = 128^\circ$.« -/
theorem primer3_dhe (A B C : ℂ) (hA : kot B A C = 58) (hB : kot A B C = 70) :
    kot C (noz A C B) (vis A B C) = 90 ∧ kot C (noz B C A) (vis A B C) = 90 ∧ (90 : ℝ) + 90 = 180 ∧
    Cospherical ({C, noz A C B, vis A B C, noz B C A} : Set ℂ) ∧
    kot (noz A C B) (vis A B C) (noz B C A) = 180 - 52 ∧ (180 : ℝ) - 52 = 128 := by
  have hC : kot A C B = 52 := by
    have h := primer3_acb A B C hA hB
    exact h.1.trans h.2
  have hd := (oster (A := A) (V := C) (B := B) (by rw [hC]; norm_num) (by rw [hC]; norm_num)).2
  obtain ⟨h1, h2⟩ := prava_kota A B C hd
  refine ⟨h1, h2, by norm_num, ?_, (visine_58_70 A B C hA hB).2.2.1, by norm_num⟩
  have hs : ∀ N : ℂ, kot C N (vis A B C) = 90 → N ∈ Sphere.ofDiameter C (vis A B C) := by
    intro N hN
    rw [← Sphere.angle_eq_pi_div_two_iff_mem_sphere_ofDiameter, (kot_iff _ _ _ _).1 hN]; ring
  have hdi := Sphere.isDiameter_ofDiameter C (vis A B C)
  refine ⟨(Sphere.ofDiameter C (vis A B C)).center, (Sphere.ofDiameter C (vis A B C)).radius, fun q hq => ?_⟩
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq
  rcases hq with rfl | rfl | rfl | rfl
  · exact hdi.left_mem
  · exact hs _ h1
  · exact hdi.right_mem
  · exact hs _ h2

example := primer3_dhe _ _ _ podatki3.1 podatki3.2

/-- Korak 5: sovršna kota pri H.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer3-ahb
besedilo: »5. $\angle AHB$ in $\angle DHE$ sta sovršna kota, zato $\angle AHB = 128^\circ$.« -/
theorem primer3_ahb (A B C : ℂ) (hA : kot B A C = 58) (hB : kot A B C = 70) :
    kot A (vis A B C) B = kot (noz A C B) (vis A B C) (noz B C A) ∧ kot A (vis A B C) B = 128 := by
  obtain ⟨-, -, h1, h2⟩ := visine_58_70 A B C hA hB
  exact ⟨h2.trans h1.symm, by rw [h2]; norm_num⟩

example := primer3_ahb _ _ _ podatki3.1 podatki3.2

/-- Rešitev za ∠CED in preizkus v trikotniku CDE; trikotnik CDE ima iste kote kot ABC (pri D kot pri A, pri E kot pri B, pri C
skupen).
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#primer3-ced
besedilo: »Nasprotno oglišče je $B$, zato $\angle CED = \angle ABC = 70^\circ$. Preizkus v trikotniku $CDE$: $58^\circ + 70^\circ + 52^\circ = 180^\circ$. Trikotnik $CDE$ ima iste kote kot $ABC$, le pri zamenjanih ogliščih.« -/
theorem primer3_ced (A B C : ℂ) (hA : kot B A C = 58) (hB : kot A B C = 70) :
    kot C (noz B C A) (noz A C B) = kot A B C ∧ kot C (noz B C A) (noz A C B) = 70 ∧ (58 : ℝ) + 70 + 52 = 180 ∧
    kot C (noz A C B) (noz B C A) = kot B A C ∧ kot (noz A C B) C (noz B C A) = kot A C B := by
  obtain ⟨h1, h2, -, -⟩ := visine_58_70 A B C hA hB
  refine ⟨h2, h2.trans hB, by norm_num, h1, ?_⟩
  have hC : kot A C B = 52 := by
    have h := primer3_acb A B C hA hB
    exact h.1.trans h.2
  have hne : noz B C A ≠ noz A C B := by
    intro h
    rw [h] at h1
    have : kot C (noz A C B) (noz A C B) = 90 := by rw [kot_iff, EuclideanGeometry.angle_self_right]; ring
    linarith
  have h := vsota (noz A C B) (noz B C A) C hne
  rw [kot_comm _ (noz A C B) C, kot_comm _ (noz B C A) C, h1, h2, hA, hB] at h
  linarith

example := primer3_ced _ _ _ podatki3.1 podatki3.2

/-! ## Pogoste napake in povzetek -/

/-- Prva napaka: pri ω = 140° je obodni kot (z večjega loka) 70°.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#napaka-polovica
besedilo: »Obodni kot je *polovica*: $70^\circ$.« -/
theorem napaka_polovica (s : Sphere ℂ) (hr : 0 < s.radius) (a b p : ℝ) (h1 : a < b) (h3 : b - a < 180)
    (h4 : b < p) (h5 : p < a + 360) (h : kot (T s a) s.center (T s b) = 140) :
    kot (T s a) (T s p) (T s b) = kot (T s a) s.center (T s b) / 2 ∧ kot (T s a) (T s p) (T s b) = 70 := by
  rw [((izrek s hr a b p h1 h4 h5).2 h3.le).2, h]
  exact ⟨rfl, by norm_num⟩

/-- Središčni kot 140° na enotski krožnici.
pomozno -/
theorem sred140 : kot (T k₁ 0) k₁.center (T k₁ 140) = 140 := by
  rw [sredisci k₁ k₁_r 0 140 (by norm_num) (by norm_num)]; norm_num

example := napaka_polovica k₁ k₁_r 0 140 200 (by norm_num) (by norm_num) (by norm_num) (by norm_num) sred140

/-- Tretja napaka: pri α = 80° je gotovo γ = 100°, β pa ni določen (v konkretnem tetivnem štirikotniku z α = 80° je β = 80°).
Tretji del: ob kraku AB trapeza z AD ∥ BC (pri k = 1 je to paralelogram) iz 80° res sledi 100°.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#napaka-sosednja
besedilo: »V tetivnem štirikotniku z $\alpha = 80^\circ$ ni nujno $\beta = 100^\circ$; to bi veljalo za paralelogram ali ob kraku trapeza. Gotovo je le $\gamma = 100^\circ$.« -/
theorem napaka_sosednja (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) (h : kot (T s d) (T s a) (T s b) = 80) :
    kot (T s b) (T s c) (T s d) = 100 ∧
    (kot (T k₁ 260) (T k₁ 0) (T k₁ 100) = 80 ∧ kot (T k₁ 0) (T k₁ 100) (T k₁ 200) ≠ 100) ∧
    (∀ A B C D : ℂ, ∀ k : ℝ, 0 < k → D - A = k • (C - B) → kot D A B = 80 → kot A B C = 100) := by
  have e1 := nasprotna_ac s hr a b c d h1 h2 h3 h4
  obtain ⟨f1, f2, -, -⟩ := koti k₁ k₁_r 0 100 200 260 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by linarith, ⟨by rw [f1]; norm_num, by rw [f2]; norm_num⟩, fun A B C D k hk hp h80 => ?_⟩
  have hBA : InnerProductGeometry.angle (A - B) (C - B) = π - InnerProductGeometry.angle (D - A) (B - A) := by
    rw [hp, InnerProductGeometry.angle_smul_left_of_pos _ _ hk, ← neg_sub B A, InnerProductGeometry.angle_neg_left,
      InnerProductGeometry.angle_comm]
  rw [kot_iff, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub] at h80 ⊢
  rw [hBA, h80]; ring

example := napaka_sosednja k₁ k₁_r 0 100 200 260 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [(koti k₁ k₁_r 0 100 200 260 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1]; norm_num)

/-- Četrta napaka: A, B, C, D na isti krožnici, C in D na različnih straneh premice AB.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#napaka-razlicni-strani
besedilo: »Če ležita na različnih straneh, se kota $\angle ACB$ in $\angle ADB$ seštejeta v $180^\circ$.« -/
theorem napaka_razlicni_strani (A B C D : ℂ) (h : stran A B C * stran A B D < 0) (hk : Cospherical ({A, B, C, D} : Set ℂ)) :
    kot A C B + kot A D B = 180 := (pogoj1' A C B D h).1 hk

example := napaka_razlicni_strani 1 (-1) Complex.I (-Complex.I) (by norm_num [stran])
  ⟨0, 1, by intro q hq; simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq; rcases hq with rfl | rfl | rfl | rfl <;> simp⟩

/-- Povzetek 1: ω pri središču, φ na krožnici, nad istim lokom (ω < 180° je kot ∠AOB).
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#povzetek-izrek
besedilo: »- Središčni kot $\omega$ ima vrh v središču, obodni kot $\varphi$ na krožnici; nad istim lokom velja $\varphi = \frac{\omega}{2}$.« -/
theorem povzetek_izrek (s : Sphere ℂ) (hr : 0 < s.radius) (a b p : ℝ) (h1 : a < b) (h3 : b - a < 180)
    (h4 : b < p) (h5 : p < a + 360) : T s a ∈ s ∧ T s b ∈ s ∧ T s p ∈ s ∧
    kot (T s a) (T s p) (T s b) = kot (T s a) s.center (T s b) / 2 :=
  ⟨T_mem s hr a, T_mem s hr b, T_mem s hr p, ((izrek s hr a b p h1 h4 h5).2 h3.le).2⟩

example := povzetek_izrek k₁ k₁_r 0 80 200 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek 4: tetivni štirikotnik z oglišči na krožnici s.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#povzetek-tetivni
besedilo: »- Tetivni štirikotnik ima vsa oglišča na krožnici; nasprotna kota se seštejeta v $180^\circ$.« -/
theorem povzetek_tetivni (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) : (T s a ∈ s ∧ T s b ∈ s ∧ T s c ∈ s ∧ T s d ∈ s) ∧
    kot (T s d) (T s a) (T s b) + kot (T s b) (T s c) (T s d) = 180 ∧
    kot (T s a) (T s b) (T s c) + kot (T s c) (T s d) (T s a) = 180 :=
  ⟨⟨T_mem s hr a, T_mem s hr b, T_mem s hr c, T_mem s hr d⟩, nasprotna_ac s hr a b c d h1 h2 h3 h4,
    nasprotna_bd s hr a b c d h1 h2 h3 h4⟩

example := povzetek_tetivni k₁ k₁_r 0 90 180 270 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Bolj natančno -/

/-- Dokaz pogoja 1: ABCD konveksen (B in D na različnih straneh AC), β + δ = 180°, s krožnica skozi A, B, C, premica AD jo seka še v
D' ≠ A. Tedaj je ∠AD'C = 180° − β = δ in D = D'.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#dokaz-pogoja1
besedilo: »Štirikotnik $ABCD'$ je tetiven, zato $\angle AD'C = 180^\circ - \beta = \delta$.« -/
theorem dokaz_pogoja1 (s : Sphere ℂ) (A B C D D' : ℂ) (h : stran A C B * stran A C D < 0)
    (hk : kot A B C + kot A D C = 180) (hA : A ∈ s) (hB : B ∈ s) (hC : C ∈ s) (hD' : D' ∈ s)
    (hl : D' ∈ line[ℝ, A, D]) (hne : D' ≠ A) :
    D = D' ∧ Cospherical ({A, B, C, D'} : Set ℂ) ∧ kot A D' C = 180 - kot A B C ∧ 180 - kot A B C = kot A D C := by
  have hB0 : dd (A - B) (C - B) ≠ 0 := by rw [stran_dd]; rintro h0; rw [h0] at h; simp at h
  have hD0 : dd (A - D) (C - D) ≠ 0 := by rw [stran_dd]; rintro h0; rw [h0] at h; simp at h
  have hAD : D ≠ A := by rintro rfl; simp [dd] at hD0
  -- D je na krožnici skozi A, B, C
  have hcD : dist D s.center = s.radius := by
    obtain ⟨o, r, ho⟩ := (pogoj1' A B C D h).2 hk
    have oA := kv A o
    have oB := kv B o
    have oC := kv C o
    have oD := kv D o
    rw [ho _ (by simp)] at oA oB oC oD
    have cA := kv A s.center
    have cB := kv B s.center
    have cC := kv C s.center
    rw [hA] at cA
    rw [hB] at cB
    rw [hC] at cC
    simp only [dd, Complex.sub_re, Complex.sub_im] at hB0
    set x := o.re - s.center.re with hx
    set y := o.im - s.center.im with hy
    have l1 : (B.re - A.re) * x + (B.im - A.im) * y = 0 := by
      rw [hx, hy]; linear_combination (1 / 2) * (oB - oA - cB + cA)
    have l2 : (C.re - A.re) * x + (C.im - A.im) * y = 0 := by
      rw [hx, hy]; linear_combination (1 / 2) * (oC - oA - cC + cA)
    have x0 : x = 0 := by
      refine (mul_eq_zero.1 (?_ : ((A.re - B.re) * (C.im - B.im) - (A.im - B.im) * (C.re - B.re)) * x = 0)).resolve_left hB0
      linear_combination (B.im - A.im) * l2 - (C.im - A.im) * l1
    have y0 : y = 0 := by
      refine (mul_eq_zero.1 (?_ : ((A.re - B.re) * (C.im - B.im) - (A.im - B.im) * (C.re - B.re)) * y = 0)).resolve_left hB0
      linear_combination (C.re - A.re) * l1 - (B.re - A.re) * l2
    have eo : o = s.center := Complex.ext (sub_eq_zero.1 x0) (sub_eq_zero.1 y0)
    rw [← eo, ho D (by simp), ← ho A (by simp), eo]; exact hA
  -- D in D' sta drugo presečišče premice skozi A
  have hDD : D = D' := by
    have hv : D' = (D' - A) +ᵥ A := by rw [vadd_eq_add, sub_add_cancel]
    rw [hv, vadd_left_mem_affineSpan_pair] at hl
    obtain ⟨t, ht⟩ := hl
    rw [vsub_eq_sub] at ht
    have eD' : D' = A + t • (D - A) := by rw [ht]; ring
    have t0 : t ≠ 0 := by rintro rfl; apply hne; rw [eD']; simp
    have c1 : dist A s.center ^ 2 = s.radius ^ 2 := by rw [mem_sphere.1 hA]
    have c2 : dist D s.center ^ 2 = s.radius ^ 2 := by rw [hcD]
    have c3 : dist D' s.center ^ 2 = s.radius ^ 2 := by rw [mem_sphere.1 hD']
    have hN : (D.re - A.re) ^ 2 + (D.im - A.im) ^ 2 ≠ 0 := by
      rw [← kv]; exact pow_ne_zero 2 (dist_ne_zero.2 hAD)
    rw [eD'] at c3
    rw [kv] at c1 c2 c3
    simp only [Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im, Complex.sub_re, Complex.sub_im,
      smul_eq_mul] at c3
    have h1 : t * (t - 1) * ((D.re - A.re) ^ 2 + (D.im - A.im) ^ 2) = 0 := by
      linear_combination c3 - (1 - t) * c1 - t * c2
    have h2 : t = 1 := by
      have := (mul_eq_zero.1 ((mul_eq_zero.1 h1).resolve_right hN)).resolve_left t0
      linarith
    rw [eD', h2, one_smul]; ring
  subst hDD
  refine ⟨rfl, ⟨s.center, s.radius, fun q hq => ?_⟩, by linarith, by linarith⟩
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hq
  rcases hq with rfl | rfl | rfl | rfl
  · exact hA
  · exact hB
  · exact hC
  · exact hD'

example := dokaz_pogoja1 k₁ 1 Complex.I (-1) (-Complex.I) (-Complex.I) (by norm_num [stran])
  (by rw [pravi (A := 1) (V := Complex.I) (B := -1) (by norm_num [dt]),
    pravi (A := 1) (V := -Complex.I) (B := -1) (by norm_num [dt])]; norm_num)
  (by simp [mem_sphere, k₁]) (by simp [mem_sphere, k₁]) (by simp [mem_sphere, k₁]) (by simp [mem_sphere, k₁])
  (right_mem_affineSpan_pair ℝ _ _)
  (by intro h; have := congrArg Complex.re h; norm_num at this)

/-! ## Preveri se -/

/-- Kviz 1, pravokotnik: paralelogram s pravim kotom pri A ima vse kote prave, nasprotna se seštejeta v 180°.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#kviz-pravokotnik
besedilo: »~ Vsi koti so pravi, $90^\circ + 90^\circ = 180^\circ$.« -/
theorem kviz_pravokotnik (A B C D : ℂ) (h : C - B = D - A) (hA : kot D A B = 90) :
    kot A B C = 90 ∧ kot B C D = 90 ∧ kot C D A = 90 ∧ kot D A B + kot B C D = 180 ∧ (90 : ℝ) + 90 = 180 := by
  have hC := ((pravokotnik_romb A B C D h).1 hA).1
  have h90 := (kot_iff _ _ _ _).1 hA
  rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub] at h90
  have hB : kot A B C = 90 := by
    rw [kot_iff, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, h, ← neg_sub B A, InnerProductGeometry.angle_neg_left,
      InnerProductGeometry.angle_comm, h90]; ring
  have hD : kot C D A = 90 := by
    have e1 : C - D = B - A := by linear_combination h
    rw [kot_iff, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, e1, ← neg_sub D A, InnerProductGeometry.angle_neg_right,
      InnerProductGeometry.angle_comm, h90]; ring
  exact ⟨hB, hC, hD, by rw [hA, hC]; norm_num, by norm_num⟩

example := kviz_pravokotnik 0 1 ⟨1, 1⟩ ⟨0, 1⟩ (by apply Complex.ext <;> norm_num) (pravi (by norm_num [dt]))

/-- Kviz 1: romb s kotom 60° (α = 60°, zato γ = 60°) ima vsoto nasprotnih kotov 120° ≠ 180°.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#kviz-romb
besedilo: »Romb s kotom $60^\circ$ ima nasprotna kota $60^\circ$ in $60^\circ$, vsota je $120^\circ$, zato ni tetiven.« -/
theorem kviz_romb (A B C D : ℂ) (h : C - B = D - A) (hA : kot D A B = 60) :
    kot B C D = 60 ∧ kot D A B + kot B C D = 120 ∧ ¬ Cospherical ({A, B, C, D} : Set ℂ) := by
  have e : kot B C D = 60 := by
    rw [← hA, kot, kot]; congr 2
    have h1 : B - C = -(D - A) := by rw [← h]; ring
    have h2 : D - C = -(B - A) := by linear_combination -h
    rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, h1, h2,
      InnerProductGeometry.angle_neg_neg]
  refine ⟨e, by rw [hA, e]; norm_num, ?_⟩
  have hd := (oster (A := D) (V := A) (B := B) (by rw [hA]; norm_num) (by rw [hA]; norm_num)).2
  have eC : C = B + D - A := by linear_combination h
  have s1 : stran B D A = -dd (D - A) (B - A) := by
    simp only [stran, dd, Complex.sub_re, Complex.sub_im]; ring
  have s2 : stran B D C = dd (D - A) (B - A) := by
    rw [eC]; simp only [stran, dd, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im]; ring
  have hp := pogoj1' B A D C (by
    rw [s1, s2]
    have : 0 < dd (D - A) (B - A) ^ 2 := by positivity
    linarith)
  have e1 : ({B, D, A, C} : Set ℂ) = {A, B, C, D} := by ext x; simp; tauto
  rw [e1] at hp
  rw [hp, kot_comm B A D, hA, e]; norm_num

example := kviz_romb 0 (e 60) (e 0 + e 60) (e 0) (by ring) (by
  rw [kot_iff, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, sub_zero, sub_zero,
    kot_e 0 60 (by rw [abs_le]; constructor <;> norm_num)]
  norm_num)

/-- Zrcaljenje čez os y ohrani kot med vektorjema.
pomozno -/
theorem zrcalni_kot (u v : ℂ) :
    InnerProductGeometry.angle (-(starRingEnd ℂ) u) (-(starRingEnd ℂ) v) = InnerProductGeometry.angle u v := by
  rw [InnerProductGeometry.angle_neg_neg]
  exact Complex.conjLIE.toLinearIsometry.angle_map u v

/-- Enakokraki trapez z oglišči A(−p; 0), B(p; 0), C(q; h), D(−q; h) (os y je njegova simetrala) leži na krožnici.
pomozno -/
theorem trapez_krog (p q h : ℝ) (hh : h ≠ 0) :
    Cospherical ({⟨-p, 0⟩, ⟨p, 0⟩, ⟨q, h⟩, ⟨-q, h⟩} : Set ℂ) := by
  refine ⟨⟨0, (q ^ 2 + h ^ 2 - p ^ 2) / (2 * h)⟩, √(p ^ 2 + ((q ^ 2 + h ^ 2 - p ^ 2) / (2 * h)) ^ 2), fun x hx => ?_⟩
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
  rcases hx with rfl | rfl | rfl | rfl <;> rw [Complex.dist_eq_re_im] <;> congr 1 <;> simp only <;> field_simp <;> ring

/-- Kviz 1, enakokraki trapez A(−p; 0), B(p; 0), C(q; h), D(−q; h), p, q > 0, h ≠ 0 (p = q je pravokotnik): kota ob isti
osnovnici sta enaka, ob kraku AD (in BC) je vsota 180°, zato tudi vsota nasprotnih; oglišča so na isti krožnici.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#enakokraki-trapez
besedilo: »~ Kota ob isti osnovnici sta enaka, kota ob kraku pa se seštejeta v $180^\circ$. Zato je tudi vsota nasprotnih kotov $180^\circ$: trapez je tetiven.« -/
theorem enakokraki_trapez (p q h : ℝ) (hp : 0 < p) (hq : 0 < q) (hh : h ≠ 0) (A B C D : ℂ) (hA : A = ⟨-p, 0⟩) (hB : B = ⟨p, 0⟩)
    (hC : C = ⟨q, h⟩) (hD : D = ⟨-q, h⟩) :
    dist A D = dist B C ∧ kot D A B = kot A B C ∧ kot B C D = kot C D A ∧
    kot D A B + kot C D A = 180 ∧ kot A B C + kot B C D = 180 ∧
    kot D A B + kot B C D = 180 ∧ kot A B C + kot C D A = 180 ∧ Cospherical ({A, B, C, D} : Set ℂ) := by
  have h1 : kot D A B = kot A B C := by
    rw [kot_comm A B C, kot, kot, EuclideanGeometry.angle, EuclideanGeometry.angle, ← zrcalni_kot (C -ᵥ B)]
    subst hA hB hC hD; congr 3 <;> apply Complex.ext <;> simp; ring
  have h2 : kot B C D = kot C D A := by
    rw [kot_comm C D A, kot, kot, EuclideanGeometry.angle, EuclideanGeometry.angle, ← zrcalni_kot (A -ᵥ D)]
    subst hA hB hC hD; congr 3 <;> apply Complex.ext <;> simp; ring
  have h3 : kot D A B + kot C D A = 180 := by
    have e1 : C - D = (q / p) • (B - A) := by
      subst hA hB hC hD; apply Complex.ext <;> simp; field_simp
    have e2 : InnerProductGeometry.angle (C - D) (A - D) = π - InnerProductGeometry.angle (D - A) (B - A) := by
      rw [e1, InnerProductGeometry.angle_smul_left_of_pos _ _ (by positivity), ← neg_sub D A,
        InnerProductGeometry.angle_neg_right, InnerProductGeometry.angle_comm]
    rw [kot, kot, EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, e2]
    have := Real.pi_ne_zero
    field_simp; ring
  refine ⟨?_, h1, h2, h3, by rw [← h1, h2]; exact h3, by rw [h2]; exact h3, by rw [← h1]; exact h3, ?_⟩
  · subst hA hB hC hD; rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; congr 1; simp only; ring
  · subst hA hB hC hD; exact trapez_krog p q h hh

example := enakokraki_trapez 2 1 1 (by norm_num) (by norm_num) (by norm_num) _ _ _ _ rfl rfl rfl rfl

/-- Kviz 2: ∠AOB = 140°, P na večjem loku.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#kviz-140
besedilo: »> $\varphi = \frac{140^\circ}{2} = 70^\circ$.« -/
theorem kviz_140 (s : Sphere ℂ) (hr : 0 < s.radius) (a b p : ℝ) (h1 : a < b) (h3 : b - a < 180)
    (h4 : b < p) (h5 : p < a + 360) (h : kot (T s a) s.center (T s b) = 140) :
    kot (T s a) (T s p) (T s b) = 140 / 2 ∧ (140 : ℝ) / 2 = 70 := by
  rw [((izrek s hr a b p h1 h4 h5).2 h3.le).2, h]
  exact ⟨rfl, by norm_num⟩

example := kviz_140 k₁ k₁_r 0 140 200 (by norm_num) (by norm_num) (by norm_num) (by norm_num) sred140

/-- Kviz 4: vsota kotov tetivnega (konveksnega) štirikotnika je 360°, Lukovi koti pa dajo 350°.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#kviz-luka-preizkus
besedilo: »~ Preizkus pokaže napako: $80^\circ + 70^\circ + 100^\circ + 100^\circ = 350^\circ$, ne $360^\circ$.« -/
theorem kviz_luka_preizkus (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) :
    kot (T s d) (T s a) (T s b) + kot (T s a) (T s b) (T s c) + kot (T s b) (T s c) (T s d) +
      kot (T s c) (T s d) (T s a) = 360 ∧ (80 : ℝ) + 70 + 100 + 100 = 350 ∧ (350 : ℝ) ≠ 360 := by
  have e1 := nasprotna_ac s hr a b c d h1 h2 h3 h4
  have e2 := nasprotna_bd s hr a b c d h1 h2 h3 h4
  exact ⟨by linarith, by norm_num, by norm_num⟩

example := kviz_luka_preizkus k₁ k₁_r 0 90 180 270 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4, pravilno: ∠B = 70°, D je nasproten B.
trditev: MAT-TEK-SS/koti-v-kroznici-in-tetivni-stirikotniki#kviz-luka
besedilo: »> $A$ in $D$ sta sosednja kota. Nasproten kotu $D$ je kot $B$, zato $\angle D = 180^\circ - 70^\circ = 110^\circ$.« -/
theorem kviz_luka (s : Sphere ℂ) (hr : 0 < s.radius) (a b c d : ℝ) (h1 : a < b) (h2 : b < c) (h3 : c < d)
    (h4 : d < a + 360) (h : kot (T s a) (T s b) (T s c) = 70) :
    kot (T s c) (T s d) (T s a) = 180 - 70 ∧ (180 : ℝ) - 70 = 110 := by
  have e2 := nasprotna_bd s hr a b c d h1 h2 h3 h4
  exact ⟨by linarith, by norm_num⟩

example := kviz_luka k₁ k₁_r 0 100 220 260 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [(koti k₁ k₁_r 0 100 220 260 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.1]; norm_num)

end Evklid.Lekcije.MAT_TEK_SS.KotiVKrozniciInTetivniStirikotniki
