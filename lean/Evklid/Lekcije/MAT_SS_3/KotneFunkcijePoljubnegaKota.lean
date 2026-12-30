/-
vir: content/lessons/MAT-SS-3/kotne-funkcije-poljubnega-kota.md
sha256: 202f3602863a804c1316ca00a68e16e6cb5777050325f8516fefd9e8e879144a
Model: koti so v radianih, `st a` je a° v radianih (a·π/180), `vSt b` je b rad v stopinjah. Mathlib definira sin in cos
analitično; `pot_po_kroznici` dokaže, da točka (cos t, sin t) začne v (1, 0), teče po enotski krožnici v nasprotni smeri
urinega kazalca in do t = α prehodi lok dolžine |α|, kar je definicija iz poglavja »Bolj natančno«. Gibljivi krak kota α je
poltrak iz izhodišča skozi to točko, dolžina loka je integral hitrosti. Kvadranti so odprti intervali kotov med osema.
»tan α ni definiran« pomeni, da nobeno število t ne reši t·cos α = sin α (v Leanu je x/0 = 0). Enote (cm, mm) so izpuščene.
Ni v Leanu: slike, simulacija »Enotska krožnica«, besedilo o sencah, ventilu in vrvici (dokazani so računi v njih);
»abeceda« za pomnjenje; delovanje kalkulatorja (DEG/RAD) kot opis (dokazano je sin 30 ≈ −0,988 za 30 rad in sin 30° = 0,5);
točkovanje; navodila iz Postopka v Ponovitvi; besedila nalog, vprašanja in ponujeni odgovori. »≈ a« na k decimalk je a − ½·10⁻ᵏ < vrednost < a + ½·10⁻ᵏ.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.KotneFunkcijePoljubnegaKota

open Real

/-! ## Pomožne trditve -/

/-- Pomožna trditev: 1,7320 < √3 < 1,7321.
pomozno -/
theorem koren3 : (1.7320 : ℝ) < √3 ∧ √3 < 1.7321 := by
  constructor
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Pomožna trditev: (√3)² = 3.
pomozno -/
theorem kv3 : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)

/-- Pomožna trditev: sin 270° = −1 in cos 270° = 0.
pomozno -/
theorem kot270 : sin (3 * π / 2) = -1 ∧ cos (3 * π / 2) = 0 := by
  rw [show 3 * π / 2 = π / 2 + π by ring, sin_add_pi, cos_add_pi, sin_pi_div_two, cos_pi_div_two]
  norm_num

/-- Kot a° v radianih: a·π/180. -/
noncomputable def st (a : ℝ) : ℝ := a * (π / 180)

/-- Kot b radianov v stopinjah: b·180/π. -/
noncomputable def vSt (b : ℝ) : ℝ := b * (180 / π)

/-- Gibljivi krak kota α: poltrak iz izhodišča skozi (cos α, sin α). -/
def krak (α : ℝ) : Set (ℝ × ℝ) := {p | ∃ s : ℝ, 0 ≤ s ∧ p = (s * cos α, s * sin α)}

/-- Krožnica s središčem v izhodišču in polmerom r (enotska pri r = 1). -/
def kroznica (r : ℝ) : Set (ℝ × ℝ) := {p | p.1 ^ 2 + p.2 ^ 2 = r ^ 2}

/-- Dolžina loka krožnice s polmerom r od kota 0 do α: integral hitrosti točke (r cos t, r sin t). -/
noncomputable def lok (r α : ℝ) : ℝ :=
  ∫ t in (0 : ℝ)..α, √(deriv (fun s => r * cos s) t ^ 2 + deriv (fun s => r * sin s) t ^ 2)

/-- Pripadajoči ostri kot za 0 ≤ α < 2π (Ustno vprašanje 3): α, π − α, α − π oziroma 2π − α po kvadrantih. -/
noncomputable def ostri (α : ℝ) : ℝ :=
  if α < π / 2 then α else if α < π then π - α else if α < 3 * π / 2 then α - π else 2 * π - α

/-- Gibljivi krak kota α seka krožnico s polmerom r > 0 natanko v točki (r cos α, r sin α).
pomozno -/
theorem presek (α r : ℝ) (hr : 0 < r) : krak α ∩ kroznica r = {(r * cos α, r * sin α)} := by
  have e := sin_sq_add_cos_sq α
  ext p; constructor
  · rintro ⟨⟨s, hs, rfl⟩, h⟩
    have h' : (s * cos α) ^ 2 + (s * sin α) ^ 2 = r ^ 2 := h
    have : s ^ 2 = r ^ 2 := by rw [← h', ← mul_one (s ^ 2), ← e]; ring
    rw [(sq_eq_sq₀ hs hr.le).1 this]; rfl
  · rintro rfl
    refine ⟨⟨r, hr.le, rfl⟩, ?_⟩
    change (r * cos α) ^ 2 + (r * sin α) ^ 2 = r ^ 2
    rw [← mul_one (r ^ 2), ← e]; ring

/-- Dolžina loka na krožnici s polmerom r ≥ 0 od kota 0 do α je rα.
pomozno -/
theorem lok_je (r α : ℝ) (hr : 0 ≤ r) : lok r α = r * α := by
  have h : ∀ t : ℝ, √(deriv (fun s => r * cos s) t ^ 2 + deriv (fun s => r * sin s) t ^ 2) = r := fun t => by
    rw [((hasDerivAt_cos t).const_mul r).deriv, ((hasDerivAt_sin t).const_mul r).deriv,
      show (r * -sin t) ^ 2 + (r * cos t) ^ 2 = r ^ 2 * (sin t ^ 2 + cos t ^ 2) by ring, sin_sq_add_cos_sq, mul_one,
      Real.sqrt_sq hr]
  simp only [lok, h, intervalIntegral.integral_const, smul_eq_mul]; ring

/-- Število sin α/cos α (rešitev t enačbe t·cos α = sin α) obstaja natanko tedaj, ko cos α ≠ 0.
pomozno -/
theorem tan_obstaja (α : ℝ) : (∃ t : ℝ, t * cos α = sin α) ↔ cos α ≠ 0 := by
  constructor
  · rintro ⟨t, ht⟩ h
    have := sin_sq_add_cos_sq α
    rw [h, mul_zero] at ht; rw [h, ← ht] at this; norm_num at this
  · intro h; exact ⟨sin α / cos α, div_mul_cancel₀ _ h⟩

/-- Pripadajoči ostri kot po kvadrantih.
pomozno -/
theorem ostri_je (α : ℝ) : (α < π / 2 → ostri α = α) ∧ (π / 2 ≤ α → α < π → ostri α = π - α) ∧
    (π ≤ α → α < 3 * π / 2 → ostri α = α - π) ∧ (3 * π / 2 ≤ α → ostri α = 2 * π - α) := by
  have hp := pi_pos
  refine ⟨fun h => ?_, fun h h' => ?_, fun h h' => ?_, fun h => ?_⟩ <;> unfold ostri <;> split_ifs <;>
    first | rfl | (exfalso; linarith)

/-- Za 0 ≤ α < 2π so absolutne vrednosti sin α, cos α, tan α enake vrednostim pri pripadajočem ostrem kotu
(pri cos α = 0 tangens ni definiran; v Leanu je tam 0 = 0).
pomozno -/
theorem ostri_abs (α : ℝ) (h0 : 0 ≤ α) (h1 : α < 2 * π) :
    |sin α| = sin (ostri α) ∧ |cos α| = cos (ostri α) ∧ |tan α| = tan (ostri α) := by
  have hp := pi_pos
  have k : ∃ β, ostri α = β ∧ 0 ≤ β ∧ β ≤ π / 2 ∧ |sin α| = |sin β| ∧ |cos α| = |cos β| := by
    have o := ostri_je α
    rcases lt_or_ge α (π / 2) with a | a
    · exact ⟨_, o.1 a, h0, a.le, rfl, rfl⟩
    rcases lt_or_ge α π with b | b
    · exact ⟨_, o.2.1 a b, by linarith, by linarith, by rw [sin_pi_sub], by rw [cos_pi_sub, abs_neg]⟩
    rcases lt_or_ge α (3 * π / 2) with c | c
    · exact ⟨_, o.2.2.1 b c, by linarith, by linarith, by rw [sin_sub_pi, abs_neg], by rw [cos_sub_pi, abs_neg]⟩
    · exact ⟨_, o.2.2.2 c, by linarith, by linarith, by rw [sin_two_pi_sub, abs_neg], by rw [cos_two_pi_sub]⟩
  obtain ⟨β, hβ, b0, b1, hs, hc⟩ := k
  have s := abs_of_nonneg (sin_nonneg_of_nonneg_of_le_pi b0 (by linarith))
  have c := abs_of_nonneg (cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith : -(π / 2) ≤ β) b1)
  rw [hβ]
  exact ⟨hs.trans s, hc.trans c, by rw [tan_eq_sin_div_cos, tan_eq_sin_div_cos, abs_div, hs, hc, s, c]⟩

/-! ## Zakaj se tega učimo -/

/-- Pikica na krožnici s polmerom 1 cm je pri zasuku 30° na višini sin 30° = 1/2 = 0,5 cm nad središčem.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#zakaj-30
besedilo: »Pri zasuku $30^\circ$ je $0{,}5\,\text{cm}$ nad središčem, ker je $\sin 30^\circ = \frac12$.« -/
theorem zakaj_30 (p : ℝ × ℝ) (hp : p ∈ krak (st 30) ∩ kroznica 1) :
    p.2 = 0.5 ∧ sin (st 30) = 1 / 2 := by
  have s : sin (st 30) = 1 / 2 := by rw [st, show 30 * (π / 180) = π / 6 by ring, sin_pi_div_six]
  rw [presek _ 1 one_pos] at hp
  rw [Set.mem_singleton_iff.1 hp]
  exact ⟨by rw [s]; norm_num, s⟩
/-- Predpostavka trditve `zakaj_30` se da izpolniti (točka (cos 30°, sin 30°)). -/
example := zakaj_30 (1 * cos (st 30), 1 * sin (st 30)) (by rw [presek _ 1 one_pos]; rfl)

/-! ## Razlaga -/

/-- Razlaga 2, Povzetek in Ustno vprašanje 1: gibljivi krak kota α seka enotsko krožnico natanko v točki T(cos α, sin α)
(x² + y² = 1) in tan α = sin α/cos α za cos α ≠ 0 (da je vsaka točka enotske krožnice oblike (cos α, sin α), je
izrek `tocka_je_kot`).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#enotska-kroznica
besedilo: »Gibljivi krak seka krožnico v točki $T(\cos\alpha, \sin\alpha)$. $$\tan\alpha = \frac{\sin\alpha}{\cos\alpha},\quad \cos\alpha \neq 0$$« -/
theorem enotska_kroznica (α : ℝ) : cos α ^ 2 + sin α ^ 2 = 1 ∧ tan α = sin α / cos α ∧
    krak α ∩ kroznica 1 = {(cos α, sin α)} :=
  ⟨by rw [add_comm]; exact sin_sq_add_cos_sq α, tan_eq_sin_div_cos α, by rw [presek _ 1 one_pos, one_mul, one_mul]⟩

/-- Razlaga 2: vsaka točka (x, y) z x² + y² = 1 je T(cos α, sin α) za neki kot α.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#tocka-je-kot
besedilo: »Gibljivi krak kota $\alpha$ jo seka v točki $T(x, y)$. Definiramo: $$\cos\alpha = x, \qquad \sin\alpha = y$$« -/
theorem tocka_je_kot (x y : ℝ) (h : x ^ 2 + y ^ 2 = 1) : ∃ α : ℝ, cos α = x ∧ sin α = y := by
  have hx1 : -1 ≤ x := by nlinarith [sq_nonneg y, sq_nonneg (x + 1)]
  have hx2 : x ≤ 1 := by nlinarith [sq_nonneg y, sq_nonneg (x - 1)]
  have hs : √(1 - x ^ 2) = |y| := by rw [show 1 - x ^ 2 = y ^ 2 by linarith, Real.sqrt_sq_eq_abs]
  rcases le_or_gt 0 y with hy | hy
  · exact ⟨arccos x, cos_arccos hx1 hx2, by rw [sin_arccos, hs, abs_of_nonneg hy]⟩
  · exact ⟨-arccos x, by rw [cos_neg, cos_arccos hx1 hx2], by rw [sin_neg, sin_arccos, hs, abs_of_neg hy]; ring⟩

/-- Predpostavka izreka `tocka_je_kot` se da izpolniti (točka (0, 1)). -/
example : (0:ℝ) ^ 2 + 1 ^ 2 = 1 := by norm_num
/-- Predpostavke trditve `tocka_je_kot` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ^ 2 + 1 ^ 2 = 1 := by norm_num
  tocka_je_kot (h := w)

/-- Razlaga 2: točka (x, y) je presečišče gibljivega kraka kota α z enotsko krožnico natanko tedaj, ko je cos α = x in
sin α = y.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#definicija
besedilo: »$$\cos\alpha = x, \qquad \sin\alpha = y$$« -/
theorem definicija (α x y : ℝ) : (x, y) ∈ krak α ∩ kroznica 1 ↔ cos α = x ∧ sin α = y := by
  rw [presek _ 1 one_pos, Set.mem_singleton_iff, Prod.mk.injEq, one_mul, one_mul, eq_comm, @eq_comm _ y]

/-- Razlaga 2: če gibljivi krak seka enotsko krožnico v (x, y) in je x ≠ 0, je tan α = y/x = sin α/cos α.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#tangens
besedilo: »$$\tan\alpha = \frac{y}{x} = \frac{\sin\alpha}{\cos\alpha}, \quad x \neq 0$$« -/
theorem tangens (α x y : ℝ) (h : (x, y) ∈ krak α ∩ kroznica 1) (hx : x ≠ 0) :
    tan α = y / x ∧ y / x = sin α / cos α ∧ cos α ≠ 0 := by
  obtain ⟨rfl, rfl⟩ := (definicija α x y).1 h
  exact ⟨tan_eq_sin_div_cos α, rfl, hx⟩
/-- Predpostavki trditve `tangens` se dasta izpolniti (α = 0, točka (1, 0)). -/
example := tangens 0 1 0 ((definicija 0 1 0).2 ⟨cos_zero, sin_zero⟩) one_ne_zero

/-- Razlaga 2 in Ustno vprašanje 1: za ostri kot pravokotnega trikotnika (pravi kot pri p₂) je
cos = priležna/hipotenuza in sin = nasprotna/hipotenuza, torej se nova definicija ujema s staro.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#trikotnik
besedilo: »Za ostre kote se to ujema s staro definicijo: iz točke $T$ spustimo pravokotnico na os $x$ in dobimo pravokotni trikotnik s hipotenuzo $1$. Priležna kateta je $x$, nasprotna kateta je $y$.« -/
theorem trikotnik {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {p₁ p₂ p₃ : P} (h : EuclideanGeometry.angle p₁ p₂ p₃ = π / 2) (hn : p₁ ≠ p₂)
    (_hn' : p₃ ≠ p₂) :
    cos (EuclideanGeometry.angle p₂ p₃ p₁) = dist p₃ p₂ / dist p₁ p₃ ∧
    sin (EuclideanGeometry.angle p₂ p₃ p₁) = dist p₁ p₂ / dist p₁ p₃ :=
  ⟨EuclideanGeometry.cos_angle_of_angle_eq_pi_div_two h,
    EuclideanGeometry.sin_angle_of_angle_eq_pi_div_two h (Or.inl hn)⟩

/-- Pogoja izreka `trikotnik` se dajo izpolniti: v ravnini ℂ imajo točke 1, 0, i pravi kot pri 0. -/
example : EuclideanGeometry.angle (1:ℂ) 0 Complex.I = π / 2 ∧ (1:ℂ) ≠ 0 ∧ Complex.I ≠ 0 := by
  refine ⟨?_, one_ne_zero, Complex.I_ne_zero⟩
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [Complex.inner]
/-- Predpostavke trditve `trikotnik` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : EuclideanGeometry.angle (1:ℂ) 0 Complex.I = π / 2 ∧ (1:ℂ) ≠ 0 ∧ Complex.I ≠ 0 := by
    refine ⟨?_, one_ne_zero, Complex.I_ne_zero⟩
    rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [Complex.inner]
  trikotnik (h := w.1) (hn := w.2.1) (_hn' := w.2.2)

/-- Razlaga 3 (posebni koti): cos 0° = 1, sin 0° = 0; cos 90° = 0, sin 90° = 1; cos 180° = −1, sin 180° = 0;
cos 270° = 0, sin 270° = −1 (pri 90° in 270° je x = 0, zato tangens tam ni definiran).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#posebni-koti
besedilo: »| $0^\circ$ | $(1, 0)$ | $1$ | $0$ | | $90^\circ$ | $(0, 1)$ | $0$ | $1$ | | $180^\circ$ | $(-1, 0)$ | $-1$ | $0$ | | $270^\circ$ | $(0, -1)$ | $0$ | $-1$ |« -/
theorem posebni_koti : cos 0 = 1 ∧ sin 0 = 0 ∧ cos (π / 2) = 0 ∧ sin (π / 2) = 1 ∧ cos π = -1 ∧ sin π = 0 ∧
    cos (3 * π / 2) = 0 ∧ sin (3 * π / 2) = -1 :=
  ⟨cos_zero, sin_zero, cos_pi_div_two, sin_pi_div_two, cos_pi, sin_pi, kot270.2, kot270.1⟩

/-- Razlaga 3: pri 90° in 270° je abscisa x = cos α = 0, zato količnik sin α/cos α ne obstaja (nobeno število t ne reši
t·cos α = sin α) in tan α ni definiran.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#tangens-ni-definiran
besedilo: »Pri $90^\circ$ in $270^\circ$ je $x = 0$, zato $\tan\alpha$ tam **ni definiran**.« -/
theorem tangens_ni_definiran : (cos (st 90) = 0 ∧ ¬ ∃ t : ℝ, t * cos (st 90) = sin (st 90)) ∧
    cos (st 270) = 0 ∧ ¬ ∃ t : ℝ, t * cos (st 270) = sin (st 270) := by
  have a : cos (st 90) = 0 := by rw [st, show 90 * (π / 180) = π / 2 by ring, cos_pi_div_two]
  have b : cos (st 270) = 0 := by rw [st, show 270 * (π / 180) = 3 * π / 2 by ring, kot270.2]
  exact ⟨⟨a, fun h => (tan_obstaja _).1 h a⟩, b, fun h => (tan_obstaja _).1 h b⟩

/-- Razlaga 3, Premisli: cos 120° < 0 in sin 120° > 0.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#premisli-120
besedilo: »Zato je $\cos 120^\circ < 0$ in $\sin 120^\circ > 0$.« -/
theorem premisli_120 : cos (2 * π / 3) < 0 ∧ 0 < sin (2 * π / 3) := by
  have hp := pi_pos
  exact ⟨cos_neg_of_pi_div_two_lt_of_lt (by linarith) (by linarith),
    sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)⟩

/-- Razlaga 3, Premisli: kot 120° je med 90° in 180°, krak je torej v II. kvadrantu (x < 0, y > 0).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#kot-120-lega
besedilo: »Kot $\alpha = 120^\circ$ je med $90^\circ$ in $180^\circ$.« -/
theorem kot_120_lega : st 90 < st 120 ∧ st 120 < st 180 ∧ cos (st 120) < 0 ∧ 0 < sin (st 120) := by
  have hp := pi_pos
  have e : st 120 = 2 * π / 3 := by unfold st; ring
  exact ⟨by unfold st; linarith, by unfold st; linarith, by rw [e]; exact premisli_120.1, by rw [e]; exact premisli_120.2⟩

/-- Razlaga 4 (predznaki po kvadrantih), I. kvadrant: sin > 0, cos > 0, tan > 0.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#kvadrant1
besedilo: »| I. $0^\circ$–$90^\circ$ | $+$ | $+$ | $+$ |« -/
theorem kvadrant1 (α : ℝ) (h0 : 0 < α) (h1 : α < π / 2) : 0 < sin α ∧ 0 < cos α ∧ 0 < tan α := by
  have hp := pi_pos
  have hs := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hc := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  exact ⟨hs, hc, by rw [tan_eq_sin_div_cos]; positivity⟩

/-- Razlaga 4, II. kvadrant: sin > 0, cos < 0, tan < 0.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#kvadrant2
besedilo: »| II. $90^\circ$–$180^\circ$ | $+$ | $-$ | $-$ |« -/
theorem kvadrant2 (α : ℝ) (h0 : π / 2 < α) (h1 : α < π) : 0 < sin α ∧ cos α < 0 ∧ tan α < 0 := by
  have hp := pi_pos
  have hs := sin_pos_of_pos_of_lt_pi (by linarith) h1
  have hc := cos_neg_of_pi_div_two_lt_of_lt h0 (by linarith)
  exact ⟨hs, hc, by rw [tan_eq_sin_div_cos]; exact div_neg_of_pos_of_neg hs hc⟩
/-- Predpostavki trditve `kvadrant2` se dajo izpolniti (α = 3π/4). -/
example : π / 2 < 3 * π / 4 ∧ 3 * π / 4 < π := ⟨by linarith [pi_pos], by linarith [pi_pos]⟩
/-- Predpostavke trditve `kvadrant2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : π / 2 < 3 * π / 4 ∧ 3 * π / 4 < π := ⟨by linarith [pi_pos], by linarith [pi_pos]⟩
  kvadrant2 (h0 := w.1) (h1 := w.2)

/-- Razlaga 4, III. kvadrant: sin < 0, cos < 0, tan > 0.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#kvadrant3
besedilo: »| III. $180^\circ$–$270^\circ$ | $-$ | $-$ | $+$ |« -/
theorem kvadrant3 (α : ℝ) (h0 : π < α) (h1 : α < 3 * π / 2) : sin α < 0 ∧ cos α < 0 ∧ 0 < tan α := by
  have hp := pi_pos
  have hs := sin_neg_of_neg_of_neg_pi_lt (x := α - 2 * π) (by linarith) (by linarith)
  rw [sin_sub_two_pi] at hs
  have hc := cos_neg_of_pi_div_two_lt_of_lt (x := α) (by linarith) (by linarith)
  exact ⟨hs, hc, by rw [tan_eq_sin_div_cos]; exact div_pos_of_neg_of_neg hs hc⟩
/-- Predpostavki trditve `kvadrant3` se dajo izpolniti (α = 5π/4). -/
example : π < 5 * π / 4 ∧ 5 * π / 4 < 3 * π / 2 := ⟨by linarith [pi_pos], by linarith [pi_pos]⟩
/-- Predpostavke trditve `kvadrant3` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : π < 5 * π / 4 ∧ 5 * π / 4 < 3 * π / 2 := ⟨by linarith [pi_pos], by linarith [pi_pos]⟩
  kvadrant3 (h0 := w.1) (h1 := w.2)

/-- Razlaga 4, IV. kvadrant: sin < 0, cos > 0, tan < 0.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#kvadrant4
besedilo: »| IV. $270^\circ$–$360^\circ$ | $-$ | $+$ | $-$ |« -/
theorem kvadrant4 (α : ℝ) (h0 : 3 * π / 2 < α) (h1 : α < 2 * π) : sin α < 0 ∧ 0 < cos α ∧ tan α < 0 := by
  have hp := pi_pos
  have hs := sin_neg_of_neg_of_neg_pi_lt (x := α - 2 * π) (by linarith) (by linarith)
  rw [sin_sub_two_pi] at hs
  have hc := cos_pos_of_mem_Ioo (x := α - 2 * π) ⟨by linarith, by linarith⟩
  rw [cos_sub_two_pi] at hc
  exact ⟨hs, hc, by rw [tan_eq_sin_div_cos]; exact div_neg_of_neg_of_pos hs hc⟩

/-- Pogoji izrekov `kvadrant1` … `kvadrant4` se dajo izpolniti (koti 30°, 120°, 210°, 300°). -/
example : (0 < π / 6 ∧ π / 6 < π / 2) ∧ (π / 2 < 2 * π / 3 ∧ 2 * π / 3 < π) ∧
    (π < 7 * π / 6 ∧ 7 * π / 6 < 3 * π / 2) ∧ (3 * π / 2 < 5 * π / 3 ∧ 5 * π / 3 < 2 * π) := by
  have hp := pi_pos
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> linarith

/-- Razlaga 5 in Ustno vprašanje 3 (pripadajoči ostri kot): II. kvadrant sin(180° − α) = sin α,
cos(180° − α) = −cos α; III. kvadrant sin(180° + α) = −sin α, cos(180° + α) = −cos α; IV. kvadrant
sin(360° − α) = −sin α, cos(360° − α) = cos α.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#pripadajoci
besedilo: »Pripadajoči ostri kot je ostri kot med gibljivim krakom in osjo $x$: v II. kvadrantu je $180^\circ - \alpha$, v III. kvadrantu $\alpha - 180^\circ$ in v IV. kvadrantu $360^\circ - \alpha$. Absolutno vrednost kotne funkcije dobimo iz pripadajočega ostrega kota, predznak pa iz kvadranta.« -/
theorem pripadajoci (α : ℝ) : sin (π - α) = sin α ∧ cos (π - α) = -cos α ∧
    sin (π + α) = -sin α ∧ cos (π + α) = -cos α ∧ sin (2 * π - α) = -sin α ∧ cos (2 * π - α) = cos α := by
  refine ⟨sin_pi_sub α, cos_pi_sub α, ?_, ?_, sin_two_pi_sub α, cos_two_pi_sub α⟩
  · rw [add_comm, sin_add_pi]
  · rw [add_comm, cos_add_pi]

/-- Razlaga 5, uganka in Zakaj se tega učimo: sin 30° = 1/2 (pikica 0,5 cm nad središčem),
sin 150° = sin 30° = 1/2, cos 150° = −cos 30° = −√3/2, sin 210° = −sin 30° = −1/2 (0,5 cm pod središčem).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#kot150-210
besedilo: »Zato je $\sin 150^\circ = \sin 30^\circ = \frac12$ in $\cos 150^\circ = -\cos 30^\circ = -\frac{\sqrt3}{2}$. Velja splošno: **absolutno vrednost** dobiš iz pripadajočega ostrega kota, **predznak** pa iz kvadranta. Tako rešiš tudi uganko s pikico: pri $150^\circ$ je $0{,}5\,\text{cm}$ nad središčem, pri $210^\circ$ pa $0{,}5\,\text{cm}$ pod njim, ker je $\sin 210^\circ = -\sin 30^\circ = -\frac12$.« -/
theorem kot150_210 : sin (π / 6) = 1 / 2 ∧ sin (5 * π / 6) = 1 / 2 ∧ cos (5 * π / 6) = -(√3 / 2) ∧
    sin (7 * π / 6) = -(1 / 2) := by
  refine ⟨sin_pi_div_six, ?_, ?_, ?_⟩
  · rw [show 5 * π / 6 = π - π / 6 by ring, sin_pi_sub, sin_pi_div_six]
  · rw [show 5 * π / 6 = π - π / 6 by ring, cos_pi_sub, cos_pi_div_six]
  · rw [show 7 * π / 6 = π + π / 6 by ring, (pripadajoci _).2.2.1, sin_pi_div_six]

/-- Razlaga 5: 150° je za 30° oddaljen od 180° (pripadajoči ostri kot 30°); točka za 150° je zrcalna slika točke za 30° čez
os y, zato je sin 150° = sin 30° = 1/2 in cos 150° = −cos 30° = −√3/2; splošno (0 ≤ α < 2π) dobimo absolutno vrednost iz ostrega kota.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#kot-150
besedilo: »Kot $150^\circ$ je za $30^\circ$ oddaljen od negativnega poltraka osi $x$. Ta ostri kot med gibljivim krakom in osjo $x$ imenujemo **pripadajoči ostri kot**. Točka za $150^\circ$ je zrcalna slika točke za $30^\circ$ čez os $y$. Zato je $\sin 150^\circ = \sin 30^\circ = \frac12$ in $\cos 150^\circ = -\cos 30^\circ = -\frac{\sqrt3}{2}$. Velja splošno: **absolutno vrednost** dobiš iz pripadajočega ostrega kota« -/
theorem kot_150 : (180 - 150 : ℝ) = 30 ∧ ostri (st 150) = st 30 ∧
    (cos (st 150), sin (st 150)) = (-cos (st 30), sin (st 30)) ∧ sin (st 30) = 1 / 2 ∧ -cos (st 30) = -(√3 / 2) ∧
    ∀ α : ℝ, 0 ≤ α → α < 2 * π → |sin α| = sin (ostri α) ∧ |cos α| = cos (ostri α) := by
  have hp := pi_pos
  have e : st 150 = π - st 30 := by unfold st; ring
  have e' : st 30 = π / 6 := by unfold st; ring
  refine ⟨by norm_num, ?_, by rw [e, cos_pi_sub, sin_pi_sub], by rw [e', sin_pi_div_six], by rw [e', cos_pi_div_six],
    fun α h0 h1 => ⟨(ostri_abs α h0 h1).1, (ostri_abs α h0 h1).2.1⟩⟩
  rw [(ostri_je _).2.1 (by unfold st; linarith) (by unfold st; linarith), e]; ring
/-- Predpostavki trditve `kot_150` se dasta izpolniti (α = 4 radiane, III. kvadrant). -/
example := kot_150.2.2.2.2.2 4 (by norm_num) (by linarith [pi_gt_three])

/-- Razlaga 5, uganka: pikica na krožnici s polmerom 1 cm je pri 150° na višini 0,5 cm, pri 210° na višini −0,5 cm;
sin 210° = −sin 30° = −1/2.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#uganka
besedilo: »Tako rešiš tudi uganko s pikico: pri $150^\circ$ je $0{,}5\,\text{cm}$ nad središčem, pri $210^\circ$ pa $0{,}5\,\text{cm}$ pod njim, ker je $\sin 210^\circ = -\sin 30^\circ = -\frac12$.« -/
theorem uganka : (∀ p ∈ krak (st 150) ∩ kroznica 1, p.2 = 0.5) ∧ (∀ p ∈ krak (st 210) ∩ kroznica 1, p.2 = -0.5) ∧
    sin (st 210) = -sin (st 30) ∧ -sin (st 30) = -(1 / 2) := by
  have a : sin (st 150) = 1 / 2 := by rw [st, show 150 * (π / 180) = 5 * π / 6 by ring, kot150_210.2.1]
  have b : sin (st 210) = -(1 / 2) := by rw [st, show 210 * (π / 180) = 7 * π / 6 by ring, kot150_210.2.2.2]
  have c : sin (st 30) = 1 / 2 := kot_150.2.2.2.1
  refine ⟨fun p hp => ?_, fun p hp => ?_, by rw [b, c], by rw [c]⟩ <;> rw [presek _ 1 one_pos] at hp <;>
    rw [Set.mem_singleton_iff.1 hp]
  · rw [a]; norm_num
  · rw [b]; norm_num
/-- Predpostavki trditve `uganka` se dasta izpolniti (točki na kraku). -/
example := And.intro (uganka.1 (1 * cos (st 150), 1 * sin (st 150)) (by rw [presek _ 1 one_pos]; rfl))
  (uganka.2.1 (1 * cos (st 210), 1 * sin (st 210)) (by rw [presek _ 1 one_pos]; rfl))

/-- Razlaga 6: točka (x, y) je od izhodišča oddaljena 1 natanko tedaj, ko je x² + y² = 1 (Pitagorov izrek).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#pitagora
besedilo: »**6. Osnovna zveza.** Točka $T(x, y)$ leži na krožnici s polmerom $1$, zato po Pitagorovem izreku velja $x^2 + y^2 = 1$:« -/
theorem pitagora (x y : ℝ) : dist !₂[x, y] !₂[0, 0] = 1 ↔ x ^ 2 + y ^ 2 = 1 := by
  rw [EuclideanSpace.dist_eq, Real.sqrt_eq_one]; simp [Fin.sum_univ_two, Real.dist_eq, sq_abs]

/-- Razlaga 6, Povzetek in Ponovitev: za vsak kot je sin²α + cos²α = 1 (točka (cos α, sin α) je na enotski krožnici).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#osnovna-zveza-obrazec
besedilo: »$\sin^2\alpha + \cos^2\alpha = 1$« -/
theorem osnovna_zveza_obrazec (α : ℝ) : (cos α, sin α) ∈ kroznica 1 ∧ sin α ^ 2 + cos α ^ 2 = 1 :=
  ⟨by change cos α ^ 2 + sin α ^ 2 = 1 ^ 2; rw [add_comm, sin_sq_add_cos_sq, one_pow], sin_sq_add_cos_sq α⟩

/-- Razlaga 6, Povzetek in Ustno vprašanje 2: sin²α + cos²α = 1, zato −1 ≤ sin α ≤ 1 in −1 ≤ cos α ≤ 1.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#osnovna-zveza
besedilo: »$$\sin^2\alpha + \cos^2\alpha = 1$$ Od tod sledi tudi, da sta sinus in kosinus vedno med $-1$ in $1$.« -/
theorem osnovna_zveza (α : ℝ) : sin α ^ 2 + cos α ^ 2 = 1 ∧ -1 ≤ sin α ∧ sin α ≤ 1 ∧ -1 ≤ cos α ∧
    cos α ≤ 1 :=
  ⟨sin_sq_add_cos_sq α, neg_one_le_sin α, sin_le_one α, neg_one_le_cos α, cos_le_one α⟩

/-- Razlaga 7, Povzetek in Bolj natančno: sin(α + 2kπ) = sin α in cos(α + 2kπ) = cos α za vsak celi k.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#periodicnost
besedilo: »$$\sin(\alpha + 2k\pi) = \sin\alpha, \quad \cos(\alpha + 2k\pi) = \cos\alpha.$$« -/
theorem periodicnost (α : ℝ) (k : ℤ) : sin (α + 2 * k * π) = sin α ∧ cos (α + 2 * k * π) = cos α := by
  rw [show 2 * (k : ℝ) * π = k * (2 * π) by ring]
  exact ⟨sin_add_int_mul_two_pi α k, cos_add_int_mul_two_pi α k⟩

/-- Bolj natančno (simetrija čez os x): sin(−α) = −sin α in cos(−α) = cos α.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#simetrija-x
besedilo: »Iz simetrije krožnice čez os $x$ sledi $\sin(-\alpha) = -\sin\alpha$ in $\cos(-\alpha) = \cos\alpha$.« -/
theorem simetrija_x (α : ℝ) : sin (-α) = -sin α ∧ cos (-α) = cos α := ⟨sin_neg α, cos_neg α⟩

/-- Razlaga 7: sin 390° = sin 30° in cos(−60°) = cos 300°, ker je −60° + 360° = 300°; Iz vsakdanjega
življenja: kot 400° dá isto lego kot 40°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#koti-nad-360
besedilo: »Tako je $\sin 390^\circ = \sin 30^\circ$ in $\cos(-60^\circ) = \cos 300^\circ$, ker je $-60^\circ + 360^\circ = 300^\circ$.« -/
theorem koti_nad_360 : sin (13 * π / 6) = sin (π / 6) ∧ cos (-(π / 3)) = cos (5 * π / 3) ∧
    -(π / 3) + 2 * π = 5 * π / 3 ∧ sin (20 * π / 9) = sin (2 * π / 9) ∧ cos (20 * π / 9) = cos (2 * π / 9) := by
  have a := periodicnost (π / 6) 1
  have b := periodicnost (-(π / 3)) 1
  have c := periodicnost (2 * π / 9) 1
  push_cast at a b c
  refine ⟨?_, ?_, by ring, ?_, ?_⟩
  · rw [← a.1]; congr 1; ring
  · rw [← b.2]; congr 1; ring
  · rw [← c.1]; congr 1; ring
  · rw [← c.2]; congr 1; ring

/-- Bolj natančno: točka (cos t, sin t) začne v (1, 0), ostane na enotski krožnici, se giblje v nasprotni smeri urinega kazalca
(x·y′ − y·x′ = 1 > 0) in do t = α prehodi lok dolžine |α|; zato je cos α abscisa in sin α ordinata tako dobljene točke.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#pot-po-kroznici
besedilo: »Vsakemu realnemu številu $\alpha$ (kotu v radianih) priredimo točko $T$ na enotski krožnici, do katere pridemo, če iz točke $(1, 0)$ prehodimo lok dolžine $|\alpha|$, pri pozitivnem $\alpha$ v nasprotni smeri urinega kazalca. Potem je $\cos\alpha$ abscisa in $\sin\alpha$ ordinata točke $T$.« -/
theorem pot_po_kroznici (α : ℝ) : (cos 0, sin 0) = ((1, 0) : ℝ × ℝ) ∧ (∀ t, (cos t, sin t) ∈ kroznica 1) ∧
    (∀ t, HasDerivAt cos (-sin t) t ∧ HasDerivAt sin (cos t) t ∧ cos t * cos t - sin t * -sin t = 1) ∧
    |lok 1 α| = |α| := by
  refine ⟨by rw [cos_zero, sin_zero], fun t => (osnovna_zveza_obrazec t).1,
    fun t => ⟨hasDerivAt_cos t, hasDerivAt_sin t, by linarith [sin_sq_add_cos_sq t]⟩, by rw [lok_je _ _ zero_le_one, one_mul]⟩

/-- Razlaga 8: na krožnici s polmerom r > 0 je lok pri središčnem kotu α dolg r natanko za α = 1 (radian); obseg enotske
krožnice (lok pri polnem kotu) je 2π.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#radian-lok
besedilo: »**Radian** (rad) je središčni kot, ki mu pripada lok, dolg kot polmer. Obseg enotske krožnice je $2\pi$, zato je polni kot $2\pi$ radianov« -/
theorem radian_lok : (∀ r α : ℝ, 0 < r → (lok r α = r ↔ α = 1)) ∧ lok 1 (st 360) = 2 * π ∧ st 360 = 2 * π := by
  have e : st 360 = 2 * π := by unfold st; ring
  refine ⟨fun r α hr => ?_, by rw [lok_je _ _ zero_le_one, e, one_mul], e⟩
  rw [lok_je _ _ hr.le, mul_eq_left₀ hr.ne']
/-- Predpostavka trditve `radian_lok` se da izpolniti (r = 2, α = 1). -/
example := radian_lok.1 2 1 two_pos

/-- Razlaga 8: 360° = 2π rad in 180° = π rad.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#polni-kot
besedilo: »$$360^\circ = 2\pi\,\text{rad}, \qquad 180^\circ = \pi\,\text{rad}$$« -/
theorem polni_kot : st 360 = 2 * π ∧ st 180 = π := ⟨by unfold st; ring, by unfold st; ring⟩

/-- Razlaga 8 in Povzetek: 360° = 2π rad, 180° = π rad, 1 rad = 180°/π ≈ 57,3°; tabela 30° = π/6, 45° = π/4,
60° = π/3, 90° = π/2 (pretvorba α·π/180); sin(π/2) = 1.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#radian
besedilo: »$$360^\circ = 2\pi\,\text{rad}, \qquad 180^\circ = \pi\,\text{rad}$$ En radian je $\frac{180^\circ}{\pi} \approx 57{,}3^\circ$. Pogoste kote si zapomni: | stopinje | radiani | |---|---| | $30^\circ$ | $\frac{\pi}{6}$ | | $45^\circ$ | $\frac{\pi}{4}$ | | $60^\circ$ | $\frac{\pi}{3}$ | | $90^\circ$ | $\frac{\pi}{2}$ | Ko je kot podan v radianih, enoto rad navadno izpustimo: $\sin\frac{\pi}{2} = 1$.« -/
theorem radian : 360 * (π / 180) = 2 * π ∧ 180 * (π / 180) = π ∧ (57.25 : ℝ) < 180 / π ∧ 180 / π < 57.35 ∧
    30 * (π / 180) = π / 6 ∧ 45 * (π / 180) = π / 4 ∧ 60 * (π / 180) = π / 3 ∧ 90 * (π / 180) = π / 2 ∧
    sin (π / 2) = 1 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have hp := pi_pos
  refine ⟨by ring, by ring, ?_, ?_, by ring, by ring, by ring, by ring, sin_pi_div_two⟩
  · rw [lt_div_iff₀ hp]; linarith
  · rw [div_lt_iff₀ hp]; linarith

/-- Razlaga 8: sin(π/2) = 1, kjer je π/2 kot v radianih (90°).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#sin-pi-pol
besedilo: »Ko je kot podan v radianih, enoto rad navadno izpustimo: $\sin\frac{\pi}{2} = 1$« -/
theorem sin_pi_pol : sin (π / 2) = 1 ∧ st 90 = π / 2 := ⟨sin_pi_div_two, by unfold st; ring⟩

/-- Razlaga 8, Premisli: kot 3 rad je v II. kvadrantu (π/2 ≈ 1,57 < 3 < π ≈ 3,14) in meri ≈ 171,9°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#kot3
besedilo: »V II. kvadrantu. Velja $\frac{\pi}{2} \approx 1{,}57 < 3 < \pi \approx 3{,}14$, torej je kot nekaj manjši od iztegnjenega ($3\,\text{rad} \approx 171{,}9^\circ$).« -/
theorem kot3 : π / 2 < 3 ∧ 3 < π ∧ (1.565 : ℝ) < π / 2 ∧ π / 2 < 1.575 ∧ (3.135 : ℝ) < π ∧ π < 3.145 ∧
    (171.85 : ℝ) < 3 * (180 / π) ∧ 3 * (180 / π) < 171.95 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have hp := pi_pos
  refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith, by linarith, ?_, ?_⟩
  · rw [mul_div_assoc', lt_div_iff₀ hp]; linarith
  · rw [mul_div_assoc', div_lt_iff₀ hp]; linarith

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: 180° je π rad; b je kot a° v radianih, b = a·π/180, natanko tedaj, ko je a = b·180/π.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#pretvorba
besedilo: »$\pi\,\text{rad} = 180^\circ$, torej $\alpha_{\text{rad}} = \alpha^\circ \cdot \dfrac{\pi}{180^\circ}$ in $\beta^\circ = \beta_{\text{rad}} \cdot \dfrac{180^\circ}{\pi}$« -/
theorem pretvorba : st 180 = π ∧ (∀ a, st a = a * (π / 180)) ∧ (∀ b, vSt b = b * (180 / π)) ∧
    ∀ a b : ℝ, st a = b ↔ a = vSt b := by
  have hp := pi_pos.ne'
  refine ⟨polni_kot.2, fun _ => rfl, fun _ => rfl, fun a b => ?_⟩
  unfold st vSt
  exact ⟨fun h => by rw [← h]; field_simp, fun h => by rw [h]; field_simp⟩

/-- Primer 1: 150° · π/180° = 5π/6 (150/180 = 5/6) in 5π/4 · 180°/π = 5·45° = 225°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer1
besedilo: »Stopinje v radiane: $150^\circ \cdot \frac{\pi}{180^\circ} = \frac{5\pi}{6}$, ker se $\frac{150}{180}$ okrajša v $\frac56$. 2. Radiane v stopinje: $\frac{5\pi}{4} \cdot \frac{180^\circ}{\pi} = 5 \cdot 45^\circ = 225^\circ$, ker se $\pi$ pokrajša.« -/
theorem primer1 : 150 * (π / 180) = 5 * π / 6 ∧ (150 : ℝ) / 180 = 5 / 6 ∧
    5 * π / 4 * (180 / π) = 5 * 45 ∧ (5 : ℝ) * 45 = 225 := by
  have hp := pi_pos.ne'
  refine ⟨by ring, by norm_num, by field_simp; ring, by norm_num⟩

/-- Primer 1, korak 1: 150° je 150·π/180 = 5π/6 rad (150/180 = 5/6).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer1-k1
besedilo: »Stopinje v radiane: $150^\circ \cdot \frac{\pi}{180^\circ} = \frac{5\pi}{6}$, ker se $\frac{150}{180}$ okrajša v $\frac56$.« -/
theorem primer1_k1 : st 150 = 150 * (π / 180) ∧ 150 * (π / 180) = 5 * π / 6 ∧ (150 / 180 : ℝ) = 5 / 6 :=
  ⟨rfl, by ring, by norm_num⟩

/-- Primer 1, korak 2: 5π/4 rad je 5π/4·180/π = 5·45 = 225°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer1-k2
besedilo: »Radiane v stopinje: $\frac{5\pi}{4} \cdot \frac{180^\circ}{\pi} = 5 \cdot 45^\circ = 225^\circ$, ker se $\pi$ pokrajša.« -/
theorem primer1_k2 : vSt (5 * π / 4) = 5 * π / 4 * (180 / π) ∧ 5 * π / 4 * (180 / π) = 5 * 45 ∧ (5 * 45 : ℝ) = 225 :=
  ⟨rfl, primer1.2.2.1, by norm_num⟩

/-- Primer 1, odgovor: 150° = 5π/6 rad in 5π/4 rad = 225°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer1-odgovor
besedilo: »Odgovor: $150^\circ = \frac{5\pi}{6}$ in $\frac{5\pi}{4} = 225^\circ$.« -/
theorem primer1_odgovor : st 150 = 5 * π / 6 ∧ vSt (5 * π / 4) = 225 :=
  ⟨by rw [primer1_k1.1, primer1_k1.2.1], by rw [primer1_k2.1, primer1_k2.2.1, primer1_k2.2.2]⟩

/-- Primer 2, obrazec: za 0 ≤ α < 2π so absolutne vrednosti kotnih funkcij vrednosti pri pripadajočem ostrem kotu, predznak
sinusa in kosinusa določi kvadrant (nad/pod osjo x, desno/levo od osi y), tan α = sin α/cos α (cos α ≠ 0).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer2-obrazec
besedilo: »Absolutna vrednost iz pripadajočega ostrega kota, predznak iz kvadranta; $\tan\alpha = \dfrac{\sin\alpha}{\cos\alpha}$« -/
theorem primer2_obrazec (α : ℝ) (h0 : 0 ≤ α) (h1 : α < 2 * π) :
    (|sin α| = sin (ostri α) ∧ |cos α| = cos (ostri α) ∧ (cos α ≠ 0 → |tan α| = tan (ostri α))) ∧
    (0 < α → α < π → 0 < sin α) ∧ (π < α → sin α < 0) ∧ ((α < π / 2 ∨ 3 * π / 2 < α) → 0 < cos α) ∧
    (π / 2 < α → α < 3 * π / 2 → cos α < 0) ∧ (cos α ≠ 0 → tan α * cos α = sin α) := by
  have hp := pi_pos
  refine ⟨⟨(ostri_abs α h0 h1).1, (ostri_abs α h0 h1).2.1, fun _ => (ostri_abs α h0 h1).2.2⟩, sin_pos_of_pos_of_lt_pi, fun h => ?_, ?_, fun h h' => ?_, tan_mul_cos⟩
  · have := sin_neg_of_neg_of_neg_pi_lt (x := α - 2 * π) (by linarith) (by linarith)
    rwa [sin_sub_two_pi] at this
  · rintro (h | h)
    · exact cos_pos_of_mem_Ioo ⟨by linarith, h⟩
    · exact (kvadrant4 α h h1).2.1
  · exact cos_neg_of_pi_div_two_lt_of_lt h (by linarith)
/-- Predpostavke trditve `primer2_obrazec` se dajo izpolniti (α = 1 in α = 4 v radianih). -/
example := And.intro ((primer2_obrazec 1 one_pos.le (by linarith [pi_gt_three])).2.1 one_pos (by linarith [pi_gt_three]))
  ((primer2_obrazec 4 (by norm_num) (by linarith [pi_gt_three])).2.2.1 pi_lt_four)

/-- Primer 2: 4π/3 = 240° (III. kvadrant, pripadajoči ostri kot 240° − 180° = 60°);
sin 240° = −sin 60° = −√3/2, cos 240° = −cos 60° = −1/2, tan 240° = (−√3/2)/(−1/2) = √3 > 0.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer2
besedilo: »Pretvorimo v stopinje, da kot laže narišemo: $\frac{4\pi}{3} = 240^\circ$. 2. Kot je med $180^\circ$ in $270^\circ$, torej v III. kvadrantu, kjer sta sinus in kosinus negativna. 3. Pripadajoči ostri kot je $240^\circ - 180^\circ = 60^\circ$, ker merimo odmik od negativnega poltraka osi $x$. 4. $\sin 240^\circ = -\sin 60^\circ = -\frac{\sqrt3}{2}$ in $\cos 240^\circ = -\cos 60^\circ = -\frac12$. 5. $\tan 240^\circ = \dfrac{-\sqrt3/2}{-1/2} = \sqrt3$, kar je pozitivno, kot mora biti v III. kvadrantu.« -/
theorem primer2 : 4 * π / 3 * (180 / π) = 240 ∧ π < 4 * π / 3 ∧ 4 * π / 3 < 3 * π / 2 ∧
    (240 : ℝ) - 180 = 60 ∧
    sin (4 * π / 3) = -sin (π / 3) ∧ -sin (π / 3) = -(√3 / 2) ∧
    cos (4 * π / 3) = -cos (π / 3) ∧ -cos (π / 3) = -(1 / 2) ∧
    tan (4 * π / 3) = (-(√3 / 2)) / (-(1 / 2)) ∧ (-(√3 / 2)) / (-(1 / 2)) = √3 ∧ 0 < tan (4 * π / 3) := by
  have hp := pi_pos
  have hs : sin (4 * π / 3) = -sin (π / 3) := by rw [show 4 * π / 3 = π + π / 3 by ring, (pripadajoci _).2.2.1]
  have hc : cos (4 * π / 3) = -cos (π / 3) := by
    rw [show 4 * π / 3 = π + π / 3 by ring, (pripadajoci _).2.2.2.1]
  refine ⟨by field_simp; ring, by linarith, by linarith, by norm_num, hs, by rw [sin_pi_div_three], hc,
    by rw [cos_pi_div_three], by rw [tan_eq_sin_div_cos, hs, hc, sin_pi_div_three, cos_pi_div_three],
    by ring, (kvadrant3 _ (by linarith) (by linarith)).2.2⟩

/-- Primer 2, korak 1: 4π/3 rad = 240°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer2-k1
besedilo: »Pretvorimo v stopinje, da kot laže narišemo: $\frac{4\pi}{3} = 240^\circ$.« -/
theorem primer2_k1 : vSt (4 * π / 3) = 240 := primer2.1

/-- Primer 2, korak 3: pripadajoči ostri kot kota 240° (med 180° in 270°) je 240° − 180° = 60°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer2-k3
besedilo: »Pripadajoči ostri kot je $240^\circ - 180^\circ = 60^\circ$, ker merimo odmik od negativnega poltraka osi $x$.« -/
theorem primer2_k3 : st 180 < st 240 ∧ st 240 < st 270 ∧ ostri (st 240) = st 240 - st 180 ∧ st 240 - st 180 = st 60 ∧
    (240 - 180 : ℝ) = 60 := by
  have hp := pi_pos
  refine ⟨by unfold st; linarith, by unfold st; linarith, ?_, by unfold st; ring, by norm_num⟩
  rw [(ostri_je _).2.2.1 (by unfold st; linarith) (by unfold st; linarith), polni_kot.2]

/-- Primer 2, korak 4: sin 240° = −sin 60° = −√3/2 in cos 240° = −cos 60° = −1/2.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer2-k4
besedilo: »$\sin 240^\circ = -\sin 60^\circ = -\frac{\sqrt3}{2}$ in $\cos 240^\circ = -\cos 60^\circ = -\frac12$.« -/
theorem primer2_k4 : sin (st 240) = -sin (st 60) ∧ -sin (st 60) = -(√3 / 2) ∧ cos (st 240) = -cos (st 60) ∧
    -cos (st 60) = -(1 / 2) := by
  rw [show st 240 = 4 * π / 3 by unfold st; ring, show st 60 = π / 3 by unfold st; ring]
  exact ⟨primer2.2.2.2.2.1, primer2.2.2.2.2.2.1, primer2.2.2.2.2.2.2.1, primer2.2.2.2.2.2.2.2.1⟩

/-- Primer 2, korak 5: tan 240° = (−√3/2)/(−1/2) = √3 > 0, kot pri vsakem kotu v III. kvadrantu.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer2-k5
besedilo: »$\tan 240^\circ = \dfrac{-\sqrt3/2}{-1/2} = \sqrt3$, kar je pozitivno, kot mora biti v III. kvadrantu.« -/
theorem primer2_k5 : tan (st 240) = (-(√3 / 2)) / (-(1 / 2)) ∧ (-(√3 / 2)) / (-(1 / 2)) = √3 ∧ 0 < √3 ∧
    ∀ α : ℝ, π < α → α < 3 * π / 2 → 0 < tan α := by
  rw [show st 240 = 4 * π / 3 by unfold st; ring]
  exact ⟨primer2.2.2.2.2.2.2.2.2.1, primer2.2.2.2.2.2.2.2.2.2.1, by positivity, fun α h h' => (kvadrant3 α h h').2.2⟩
/-- Predpostavki trditve `primer2_k5` se dasta izpolniti (α = 4). -/
example := primer2_k5.2.2.2 4 pi_lt_four (by linarith [pi_gt_three])

/-- Primer 2, odgovor: sin(4π/3) = −√3/2, cos(4π/3) = −1/2, tan(4π/3) = √3.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer2-odgovor
besedilo: »Odgovor: $\sin\frac{4\pi}{3} = -\frac{\sqrt3}{2}$, $\cos\frac{4\pi}{3} = -\frac12$ in $\tan\frac{4\pi}{3} = \sqrt3$.« -/
theorem primer2_odgovor : sin (4 * π / 3) = -(√3 / 2) ∧ cos (4 * π / 3) = -(1 / 2) ∧ tan (4 * π / 3) = √3 := by
  have p := primer2.2.2.2.2
  exact ⟨p.1.trans p.2.1, p.2.2.1.trans p.2.2.2.1, p.2.2.2.2.1.trans p.2.2.2.2.2.1⟩

/-- Primer 3, obrazec: krak kota φ seka krožnico s polmerom r > 0 v (x, y) natanko za x = r cos φ, y = r sin φ; če je središče h₀
nad spodnjim robom (premica y = −h₀) in točka ni pod njim, je njena višina h = h₀ + y.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer3-obrazec
besedilo: »Točka na krožnici s polmerom $r$: $x = r\cos\varphi$, $y = r\sin\varphi$; višina $h = h_0 + y$« -/
theorem primer3_obrazec (r φ x y h₀ : ℝ) (hr : 0 < r) :
    ((x, y) ∈ krak φ ∩ kroznica r ↔ x = r * cos φ ∧ y = r * sin φ) ∧ (-h₀ ≤ y → |y - -h₀| = h₀ + y) := by
  rw [presek _ r hr, Set.mem_singleton_iff, Prod.mk.injEq]
  exact ⟨Iff.rfl, fun h => by rw [abs_of_nonneg (by linarith)]; ring⟩
/-- Predpostavki trditve `primer3_obrazec` se dasta izpolniti (r = 12, h₀ = 40, y = −6). -/
example := (primer3_obrazec 12 (7 * π / 6) 0 (-6) 40 (by norm_num)).2 (by norm_num)

/-- Primer 3, korak 2: 7π/6 rad = 210°, III. kvadrant (180° do 270°), pripadajoči ostri kot 30°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer3-k2
besedilo: »Kot pretvorimo: $\frac{7\pi}{6} = 210^\circ$, kar je III. kvadrant s pripadajočim ostrim kotom $30^\circ$.« -/
theorem primer3_k2 : vSt (7 * π / 6) = 210 ∧ (st 180 < 7 * π / 6 ∧ 7 * π / 6 < st 270) ∧ ostri (7 * π / 6) = st 30 := by
  have hp := pi_pos
  refine ⟨by unfold vSt; field_simp; norm_num, ⟨by unfold st; linarith, by unfold st; linarith⟩, ?_⟩
  rw [(ostri_je _).2.2.1 (by linarith) (by linarith)]; unfold st; ring

/-- Primer 3: 7π/6 = 210° (III. kvadrant, ostri kot 30°), sin 210° = −1/2, cos 210° = −√3/2;
y = 12·(−1/2) = −6 mm, h = 40 − 6 = 34 mm, x = 12·(−√3/2) = −6√3 ≈ −10,4 mm.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer3
besedilo: »Kot pretvorimo: $\frac{7\pi}{6} = 210^\circ$, kar je III. kvadrant s pripadajočim ostrim kotom $30^\circ$. 3. $\sin 210^\circ = -\frac12$ in $\cos 210^\circ = -\frac{\sqrt3}{2}$, ker sta v III. kvadrantu obe negativni. 4. $y = 12\,\text{mm} \cdot \left(-\frac12\right) = -6\,\text{mm}$: pikica je $6\,\text{mm}$ pod središčem. 5. $h = 40\,\text{mm} - 6\,\text{mm} = 34\,\text{mm}$, ker višino merimo od spodnjega roba. 6. $x = 12\,\text{mm} \cdot \left(-\frac{\sqrt3}{2}\right) = -6\sqrt3\,\text{mm} \approx -10{,}4\,\text{mm}$, kar pomeni levo od središča.« -/
theorem primer3 : 7 * π / 6 * (180 / π) = 210 ∧ (210 : ℝ) - 180 = 30 ∧
    sin (7 * π / 6) = -(1 / 2) ∧ cos (7 * π / 6) = -(√3 / 2) ∧
    12 * sin (7 * π / 6) = -6 ∧ 40 + 12 * sin (7 * π / 6) = 34 ∧
    12 * cos (7 * π / 6) = -6 * √3 ∧ (-10.45 : ℝ) < -6 * √3 ∧ -6 * √3 < -10.35 := by
  have hp := pi_pos
  have h3 := koren3
  have hs : sin (7 * π / 6) = -(1 / 2) := kot150_210.2.2.2
  have hc : cos (7 * π / 6) = -(√3 / 2) := by
    rw [show 7 * π / 6 = π + π / 6 by ring, (pripadajoci _).2.2.2.1, cos_pi_div_six]
  refine ⟨by field_simp; ring, by norm_num, hs, hc, by rw [hs]; norm_num, by rw [hs]; norm_num,
    by rw [hc]; ring, by linarith, by linarith⟩

/-- Primer 3, korak 3: sin 210° = −1/2 in cos 210° = −√3/2, oba negativna.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer3-k3
besedilo: »$\sin 210^\circ = -\frac12$ in $\cos 210^\circ = -\frac{\sqrt3}{2}$, ker sta v III. kvadrantu obe negativni.« -/
theorem primer3_k3 : sin (st 210) = -(1 / 2) ∧ cos (st 210) = -(√3 / 2) ∧ sin (st 210) < 0 ∧ cos (st 210) < 0 := by
  have hp := pi_pos
  rw [show st 210 = 7 * π / 6 by unfold st; ring]
  have k := kvadrant3 (7 * π / 6) (by linarith) (by linarith)
  exact ⟨primer3.2.2.1, primer3.2.2.2.1, k.1, k.2.1⟩

/-- Primer 3, korak 4: pikica (presečišče kraka kota 7π/6 s krožnico polmera 12) ima ordinato 12·(−1/2) = −6, torej je 6 mm pod
središčem.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer3-k4
besedilo: »$y = 12\,\text{mm} \cdot \left(-\frac12\right) = -6\,\text{mm}$: pikica je $6\,\text{mm}$ pod središčem.« -/
theorem primer3_k4 (x y : ℝ) (h : (x, y) ∈ krak (7 * π / 6) ∩ kroznica 12) : y = 12 * -(1 / 2) ∧ (12 * -(1 / 2) : ℝ) = -6 := by
  have := ((primer3_obrazec 12 (7 * π / 6) x y 40 (by norm_num)).1.1 h).2
  exact ⟨by rw [this, primer3.2.2.1], by norm_num⟩
/-- Predpostavka trditve `primer3_k4` se da izpolniti (točka kroženja). -/
example := primer3_k4 (12 * cos (7 * π / 6)) (12 * sin (7 * π / 6)) (by rw [presek _ 12 (by norm_num)]; rfl)

/-- Primer 3, korak 5: višina pikice nad spodnjim robom (premica y = −40) je 40 − 6 = 34 mm.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer3-k5
besedilo: »$h = 40\,\text{mm} - 6\,\text{mm} = 34\,\text{mm}$, ker višino merimo od spodnjega roba.« -/
theorem primer3_k5 (x y : ℝ) (h : (x, y) ∈ krak (7 * π / 6) ∩ kroznica 12) : |y - -40| = 40 - 6 ∧ (40 - 6 : ℝ) = 34 := by
  rw [(primer3_k4 x y h).1]; norm_num
/-- Predpostavka trditve `primer3_k5` se da izpolniti (točka kroženja). -/
example := primer3_k5 (12 * cos (7 * π / 6)) (12 * sin (7 * π / 6)) (by rw [presek _ 12 (by norm_num)]; rfl)

/-- Primer 3, korak 6: abscisa pikice je 12·(−√3/2) = −6√3 ≈ −10,4 mm < 0, torej levo od središča.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer3-k6
besedilo: »$x = 12\,\text{mm} \cdot \left(-\frac{\sqrt3}{2}\right) = -6\sqrt3\,\text{mm} \approx -10{,}4\,\text{mm}$, kar pomeni levo od središča.« -/
theorem primer3_k6 (x y : ℝ) (h : (x, y) ∈ krak (7 * π / 6) ∩ kroznica 12) : x = 12 * -(√3 / 2) ∧
    12 * -(√3 / 2) = -6 * √3 ∧ |-6 * √3 - -10.4| < 0.05 ∧ x < 0 := by
  have e := ((primer3_obrazec 12 (7 * π / 6) x y 40 (by norm_num)).1.1 h).1
  rw [primer3.2.2.2.1] at e
  have k := koren3
  exact ⟨e, by ring, by rw [abs_lt]; constructor <;> linarith, by rw [e]; linarith⟩
/-- Predpostavka trditve `primer3_k6` se da izpolniti (točka kroženja). -/
example := primer3_k6 (12 * cos (7 * π / 6)) (12 * sin (7 * π / 6)) (by rw [presek _ 12 (by norm_num)]; rfl)

/-- Primer 4, korak 1: iz sin α = 3/5 in osnovne zveze sledi cos²α = 1 − 9/25 = 16/25.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer4-k1
besedilo: »Iz osnovne zveze: $\cos^2\alpha = 1 - \frac{9}{25} = \frac{16}{25}$.« -/
theorem primer4_k1 (α : ℝ) (hs : sin α = 3 / 5) : cos α ^ 2 = 1 - 9 / 25 ∧ (1 - 9 / 25 : ℝ) = 16 / 25 :=
  ⟨by have := sin_sq_add_cos_sq α; rw [hs] at this; linarith, by norm_num⟩
/-- Predpostavka trditve `primer4_k1` se da izpolniti (α = arcsin(3/5)). -/
example := primer4_k1 (arcsin (3 / 5)) (sin_arcsin (by norm_num) (by norm_num))

/-- Primer 4, korak 2: cos²α = 16/25 natanko tedaj, ko je cos α = 4/5 ali cos α = −4/5; pri sin α = 3/5 nastopita obe možnosti.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer4-k2
besedilo: »Zato je $\cos\alpha = \frac45$ ali $\cos\alpha = -\frac45$; korenjenje da dve možnosti.« -/
theorem primer4_k2 : (∀ α : ℝ, cos α ^ 2 = 16 / 25 ↔ cos α = 4 / 5 ∨ cos α = -(4 / 5)) ∧
    (∃ α, sin α = 3 / 5 ∧ cos α = 4 / 5) ∧ ∃ α, sin α = 3 / 5 ∧ cos α = -(4 / 5) := by
  refine ⟨fun α => ?_, ?_, ?_⟩
  · rw [show (16 / 25 : ℝ) = (4 / 5) ^ 2 by norm_num, sq_eq_sq_iff_eq_or_eq_neg]
  · obtain ⟨α, h, h'⟩ := tocka_je_kot (4 / 5) (3 / 5) (by norm_num); exact ⟨α, h', h⟩
  · obtain ⟨α, h, h'⟩ := tocka_je_kot (-(4 / 5)) (3 / 5) (by norm_num); exact ⟨α, h', h⟩

/-- Primer 4: iz sin α = 3/5 sledi cos²α = 1 − 9/25 = 16/25, torej cos α = 4/5 ali cos α = −4/5 (obe možnosti
korenjenja, kot enakovrednost); v II. kvadrantu je cos α = −4/5 in tan α = (3/5)/(−4/5) = −3/4.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#primer4
besedilo: »V II. kvadrantu je kosinus negativen, zato $\cos\alpha = -\frac45$. Potem je $\tan\alpha = \dfrac{3/5}{-4/5} = -\frac34$.« -/
theorem primer4 (α : ℝ) (hs : sin α = 3 / 5) (h0 : π / 2 < α) (h1 : α < π) :
    cos α ^ 2 = 1 - 9 / 25 ∧ (1 : ℝ) - 9 / 25 = 16 / 25 ∧
    (∀ c : ℝ, c ^ 2 = 16 / 25 ↔ c = 4 / 5 ∨ c = -4 / 5) ∧
    cos α = -4 / 5 ∧ tan α = (3 / 5) / (-4 / 5) ∧ (3 / 5 : ℝ) / (-4 / 5) = -3 / 4 := by
  have hk : cos α ^ 2 = 1 - 9 / 25 := by have := sin_sq_add_cos_sq α; rw [hs] at this; linarith
  have hn := (kvadrant2 α h0 h1).2.1
  have hc : cos α = -4 / 5 := by nlinarith
  refine ⟨hk, by norm_num, fun c => ⟨fun h => ?_, fun h => ?_⟩, hc, by rw [tan_eq_sin_div_cos, hs, hc],
    by norm_num⟩
  · have : (c - 4 / 5) * (c + 4 / 5) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h' | h'
    · left; linarith
    · right; linarith
  · rcases h with rfl | rfl <;> norm_num

/-- Pogoji izreka `primer4` se dajo izpolniti: α = 180° − arcsin(3/5). -/
example : sin (π - arcsin (3 / 5)) = 3 / 5 ∧ π / 2 < π - arcsin (3 / 5) ∧ π - arcsin (3 / 5) < π := by
  have h1 : 0 < arcsin (3 / 5 : ℝ) := arcsin_pos.mpr (by norm_num)
  have h2 : arcsin (3 / 5 : ℝ) < π / 2 := arcsin_lt_pi_div_two.mpr (by norm_num)
  exact ⟨by rw [sin_pi_sub, sin_arcsin (by norm_num) (by norm_num)], by linarith, by linarith⟩
/-- Predpostavke trditve `primer4` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : sin (π - arcsin (3 / 5)) = 3 / 5 ∧ π / 2 < π - arcsin (3 / 5) ∧ π - arcsin (3 / 5) < π := by
    have h1 : 0 < arcsin (3 / 5 : ℝ) := arcsin_pos.mpr (by norm_num)
    have h2 : arcsin (3 / 5 : ℝ) < π / 2 := arcsin_lt_pi_div_two.mpr (by norm_num)
    exact ⟨by rw [sin_pi_sub, sin_arcsin (by norm_num) (by norm_num)], by linarith, by linarith⟩
  primer4 (hs := w.1) (h0 := w.2.1) (h1 := w.2.2)

/-! ## Pogoste napake -/

/-- Pogoste napake: ostri kot 60° dá le absolutno vrednost |cos 120°| = cos 60° = 1/2; točka za 120° je levo od osi y (x < 0), zato
je cos 120° = −1/2.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#napaka-predznak
besedilo: »Pripadajoči ostri kot da le absolutno vrednost. Točka za $120^\circ$ leži levo od osi $y$, zato je $\cos 120^\circ = -\frac12$.« -/
theorem napaka_predznak : ostri (st 120) = st 60 ∧ |cos (st 120)| = cos (st 60) ∧ cos (st 60) = 1 / 2 ∧ cos (st 120) < 0 ∧
    cos (st 120) = -(1 / 2) := by
  have hp := pi_pos
  have o : ostri (st 120) = st 60 := by
    rw [(ostri_je _).2.1 (by unfold st; linarith) (by unfold st; linarith)]; unfold st; ring
  have c : cos (st 60) = 1 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, cos_pi_div_three]
  have a := (ostri_abs (st 120) (by unfold st; positivity) (by unfold st; linarith)).2.1
  rw [o] at a
  exact ⟨o, a, c, kot_120_lega.2.2.1, by linarith [abs_of_neg kot_120_lega.2.2.1]⟩

/-- Pogoste napake in Preveri se 2: cos 120° = −1/2 = −0,5, ne cos 60° = 1/2.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#cos120
besedilo: »Predznak je iz kvadranta: $\cos 120^\circ = -\frac12$, ne $\frac12$.« -/
theorem cos120 : cos (2 * π / 3) = -(1 / 2) ∧ cos (2 * π / 3) ≠ cos (π / 3) ∧ -(1 / 2 : ℝ) = -0.5 := by
  have e : cos (2 * π / 3) = -(1 / 2) := by
    rw [show 2 * π / 3 = π - π / 3 by ring, cos_pi_sub, cos_pi_div_three]
  refine ⟨e, by rw [e, cos_pi_div_three]; norm_num, by norm_num⟩

/-- Pogoste napake in Preveri se 4: kot 2 rad je v II. kvadrantu (π/2 < 2 < π) in meri ≈ 114,6°, kar je več
od 100° = 5π/9 rad.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#kot2
besedilo: »Kot $2$ je približno $114{,}6^\circ$, torej v II. kvadrantu. Primerjaj s $\frac{\pi}{2} \approx 1{,}57$ in $\pi \approx 3{,}14$.« -/
theorem kot2 : π / 2 < 2 ∧ 2 < π ∧ (114.55 : ℝ) < 2 * (180 / π) ∧ 2 * (180 / π) < 114.65 ∧
    100 * (π / 180) < 2 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have hp := pi_pos
  refine ⟨by linarith, by linarith, ?_, ?_, by linarith⟩
  · rw [mul_div_assoc', lt_div_iff₀ hp]; linarith
  · rw [mul_div_assoc', div_lt_iff₀ hp]; linarith

/-- Pogoste napake in Preveri se 5 (kalkulator v načinu RAD): sinus 30 radianov je ≈ −0,988 (negativen),
sin 30° = 0,5.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#sin30rad
besedilo: »Kalkulator v napačnem načinu.** »$\sin 30 = -0{,}988$, torej je sinus $30^\circ$ negativen.« Kalkulator je bil nastavljen na radiane (RAD) in je izračunal sinus $30$ radianov.« -/
theorem sin30rad : (-0.9885 : ℝ) < sin 30 ∧ sin 30 < -0.9875 ∧ sin (30 * (π / 180)) = 0.5 := by
  set x : ℝ := 30 - 19 * π / 2 with hx
  have e : sin 30 = - cos x := by
    have : (30:ℝ) = (x + π / 2 + π) + (4:ℕ) * (2 * π) := by rw [hx]; push_cast; ring
    rw [this, sin_add_nat_mul_two_pi, sin_add_pi, sin_add_pi_div_two]
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have x1 : 0.15486 < x := by rw [hx]; linarith
  have x2 : x < 0.15488 := by rw [hx]; linarith
  have hb := cos_bound (x := x) (by rw [abs_le]; constructor <;> linarith)
  rw [abs_of_pos (by linarith : (0:ℝ) < x)] at hb
  rw [abs_le] at hb
  have q1 : x ^ 2 < 0.15488 ^ 2 := by nlinarith
  have q2 : 0.15486 ^ 2 < x ^ 2 := by nlinarith
  have q4 : x ^ 4 < 0.0006 := by nlinarith
  refine ⟨by rw [e]; nlinarith, by rw [e]; nlinarith, ?_⟩
  rw [show 30 * (π / 180) = π / 6 by ring, sin_pi_div_six]; norm_num

/-- Pogoste napake: pri 90° je x = cos 90° = 0; nobeno število ni količnik sin 90°/cos 90°, zato tan 90° ni definiran.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#napaka-tan90
besedilo: »Pri $90^\circ$ je $x = \cos 90^\circ = 0$, z ničlo pa ne delimo. Zato $\tan 90^\circ$ ni definiran.« -/
theorem napaka_tan90 : (∀ x y : ℝ, (x, y) ∈ krak (st 90) ∩ kroznica 1 → x = cos (st 90)) ∧ cos (st 90) = 0 ∧
    ¬ ∃ t : ℝ, t * cos (st 90) = sin (st 90) :=
  ⟨fun x y h => ((definicija _ x y).1 h).1.symm, tangens_ni_definiran.1⟩
/-- Predpostavka trditve `napaka_tan90` se da izpolniti (točka (cos 90°, sin 90°)). -/
example := napaka_tan90.1 _ _ ((definicija (st 90) _ _).2 ⟨rfl, rfl⟩)

/-! ## Povzetek in Ponovitev -/

/-- Povzetek: za cos α ≠ 0 je tan α = sin α/cos α edino število t s t·cos α = sin α.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#povzetek-tangens
besedilo: »$$\tan\alpha = \frac{\sin\alpha}{\cos\alpha},\quad \cos\alpha \neq 0$$« -/
theorem povzetek_tangens (α : ℝ) (h : cos α ≠ 0) : tan α = sin α / cos α ∧ ∀ t : ℝ, t * cos α = sin α ↔ t = tan α :=
  ⟨tan_eq_sin_div_cos α, fun t => by rw [tan_eq_sin_div_cos, eq_div_iff h]⟩
/-- Predpostavka trditve `povzetek_tangens` se da izpolniti (α = π/3). -/
example := povzetek_tangens (π / 3) (by rw [cos_pi_div_three]; norm_num)

/-- Povzetek: za vsak kot je −1 ≤ sin α ≤ 1 in −1 ≤ cos α ≤ 1 (meji sta doseženi).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#povzetek-meje
besedilo: »Zato $-1 \le \sin\alpha \le 1$ in $-1 \le \cos\alpha \le 1$.« -/
theorem povzetek_meje : (∀ α : ℝ, (-1 ≤ sin α ∧ sin α ≤ 1) ∧ -1 ≤ cos α ∧ cos α ≤ 1) ∧
    Set.range sin = Set.Icc (-1) 1 ∧ Set.range cos = Set.Icc (-1) 1 :=
  ⟨fun α => ⟨⟨neg_one_le_sin α, sin_le_one α⟩, neg_one_le_cos α, cos_le_one α⟩, range_sin, range_cos⟩

/-- Povzetek: π rad = 180° in 1 rad = 180°/π ≈ 57,3°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#povzetek-radian
besedilo: »$$\pi\,\text{rad} = 180^\circ,\quad 1\,\text{rad} \approx 57{,}3^\circ$$« -/
theorem povzetek_radian : vSt π = 180 ∧ |vSt 1 - 57.3| < 0.05 := by
  have hp := pi_pos.ne'
  refine ⟨by unfold vSt; field_simp, ?_⟩
  rw [vSt, one_mul, abs_lt]; constructor <;> linarith [radian.2.2.1, radian.2.2.2.1]

/-- Ponovitev: tan α = sin α/cos α za cos α ≠ 0; pri cos α = 0 tak količnik ne obstaja.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#ponovitev-tangens
besedilo: »$\tan\alpha = \frac{\sin\alpha}{\cos\alpha}$ za $\cos\alpha \ne 0$ (na pamet)« -/
theorem ponovitev_tangens (α : ℝ) : ((∃ t : ℝ, t * cos α = sin α) ↔ cos α ≠ 0) ∧ (cos α ≠ 0 → tan α * cos α = sin α) :=
  ⟨tan_obstaja α, tan_mul_cos⟩
/-- Predpostavka trditve `ponovitev_tangens` se da izpolniti (α = 0). -/
example := (ponovitev_tangens 0).2 (by rw [cos_zero]; exact one_ne_zero)

/-- Ponovitev: 180° = π rad in kot, ki je v radianih 1, meri približno 57,3°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#ponovitev-radian
besedilo: »$\pi\,\text{rad} = 180^\circ$, $1\,\text{rad} \approx 57{,}3^\circ$ (na pamet)« -/
theorem ponovitev_radian : st 180 = π ∧ ∀ a : ℝ, st a = 1 → |a - 57.3| < 0.05 :=
  ⟨polni_kot.2, fun a h => by rw [(pretvorba.2.2.2 a 1).1 h]; exact povzetek_radian.2⟩
/-- Predpostavka trditve `ponovitev_radian` se da izpolniti (a = 180/π). -/
example := ponovitev_radian.2 (vSt 1) ((pretvorba.2.2.2 _ _).2 rfl)

/-- Ponovitev, Postopek 1: 7π/6 rad = 210°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#ponovitev-210
besedilo: »Kot v radianih pretvori v stopinje: $\frac{7\pi}{6} = 210^\circ$.« -/
theorem ponovitev_210 : vSt (7 * π / 6) = 210 := primer3_k2.1

/-! ## Za maturo -/

/-- Naloga 1: sin(7π/4) = −√2/2 (315°, IV. kvadrant), cos(3π/4) = −√2/2 (135°, II. kvadrant), produkt 2/4 = 1/2;
8π/3 = 2π + 2π/3, tan(8π/3) = tan(2π/3) = −√3; izraz 1/2 − (−√3) = 1/2 + √3.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura1
besedilo: »Kot $\frac{7\pi}{4} = 315^\circ$ leži v IV. kvadrantu s pripadajočim ostrim kotom $45^\circ$, zato je $\sin\frac{7\pi}{4} = -\frac{\sqrt2}{2}$. Kot $\frac{3\pi}{4} = 135^\circ$ leži v II. kvadrantu s pripadajočim ostrim kotom $45^\circ$, zato je $\cos\frac{3\pi}{4} = -\frac{\sqrt2}{2}$. 2. Produkt: $\left(-\frac{\sqrt2}{2}\right) \cdot \left(-\frac{\sqrt2}{2}\right) = \frac{2}{4} = \frac12$. 3. Velja $\frac{8\pi}{3} = 2\pi + \frac{2\pi}{3}$, zato je $\tan\frac{8\pi}{3} = \tan\frac{2\pi}{3} = \tan 120^\circ$. Kot $120^\circ$ leži v II. kvadrantu s pripadajočim ostrim kotom $60^\circ$, kjer je tangens negativen: $\tan\frac{8\pi}{3} = -\sqrt3$. 4. Izraz: $\frac12 - \left(-\sqrt3\right) = \frac12 + \sqrt3$.« -/
theorem matura1 : sin (7 * π / 4) = -(√2 / 2) ∧ cos (3 * π / 4) = -(√2 / 2) ∧
    (-(√2 / 2)) * (-(√2 / 2)) = 2 / 4 ∧ (2 : ℝ) / 4 = 1 / 2 ∧ 8 * π / 3 = 2 * π + 2 * π / 3 ∧
    tan (8 * π / 3) = tan (2 * π / 3) ∧ tan (2 * π / 3) = -√3 ∧
    sin (7 * π / 4) * cos (3 * π / 4) - tan (8 * π / 3) = 1 / 2 - (-√3) ∧ 1 / 2 - (-√3) = 1 / 2 + √3 := by
  have hs : sin (7 * π / 4) = -(√2 / 2) := by
    rw [show 7 * π / 4 = 2 * π - π / 4 by ring, sin_two_pi_sub, sin_pi_div_four]
  have hc : cos (3 * π / 4) = -(√2 / 2) := by
    rw [show 3 * π / 4 = π - π / 4 by ring, cos_pi_sub, cos_pi_div_four]
  have hp : (-(√2 / 2)) * (-(√2 / 2)) = 2 / 4 := by
    rw [neg_mul_neg, ← sq, div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  have ht : tan (8 * π / 3) = tan (2 * π / 3) := by
    rw [tan_eq_sin_div_cos, tan_eq_sin_div_cos, show 8 * π / 3 = 2 * π / 3 + 2 * (1 : ℤ) * π by push_cast; ring,
      (periodicnost _ 1).1, (periodicnost _ 1).2]
  have ht2 : tan (2 * π / 3) = -√3 := by
    rw [tan_eq_sin_div_cos, cos120.1, show 2 * π / 3 = π - π / 3 by ring, sin_pi_sub, sin_pi_div_three]; ring
  refine ⟨hs, hc, hp, by norm_num, by ring, ht, ht2, by rw [hs, hc, hp, ht, ht2]; norm_num, by ring⟩

/-- Naloga 1, korak 1: 7π/4 = 315° je v IV. kvadrantu z ostrim kotom 45°, sin(7π/4) = −√2/2; 3π/4 = 135° je v II. kvadrantu z ostrim
kotom 45°, cos(3π/4) = −√2/2.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura1-k1
besedilo: »Kot $\frac{7\pi}{4} = 315^\circ$ leži v IV. kvadrantu s pripadajočim ostrim kotom $45^\circ$, zato je $\sin\frac{7\pi}{4} = -\frac{\sqrt2}{2}$. Kot $\frac{3\pi}{4} = 135^\circ$ leži v II. kvadrantu s pripadajočim ostrim kotom $45^\circ$, zato je $\cos\frac{3\pi}{4} = -\frac{\sqrt2}{2}$.« -/
theorem matura1_k1 : (st 315 = 7 * π / 4 ∧ (st 270 < 7 * π / 4 ∧ 7 * π / 4 < st 360) ∧ ostri (7 * π / 4) = st 45 ∧
      sin (7 * π / 4) = -(√2 / 2)) ∧
    st 135 = 3 * π / 4 ∧ (st 90 < 3 * π / 4 ∧ 3 * π / 4 < st 180) ∧ ostri (3 * π / 4) = st 45 ∧
      cos (3 * π / 4) = -(√2 / 2) := by
  have hp := pi_pos
  refine ⟨⟨by unfold st; ring, ⟨by unfold st; linarith, by unfold st; linarith⟩, ?_, matura1.1⟩, by unfold st; ring,
    ⟨by unfold st; linarith, by unfold st; linarith⟩, ?_, matura1.2.1⟩
  · rw [(ostri_je _).2.2.2 (by linarith)]; unfold st; ring
  · rw [(ostri_je _).2.1 (by linarith) (by linarith)]; unfold st; ring

/-- Naloga 1, korak 2: (−√2/2)·(−√2/2) = 2/4 = 1/2; to je sin(7π/4)·cos(3π/4).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura1-k2
besedilo: »Produkt: $\left(-\frac{\sqrt2}{2}\right) \cdot \left(-\frac{\sqrt2}{2}\right) = \frac{2}{4} = \frac12$.« -/
theorem matura1_k2 : sin (7 * π / 4) * cos (3 * π / 4) = -(√2 / 2) * -(√2 / 2) ∧ -(√2 / 2) * -(√2 / 2) = 2 / 4 ∧
    (2 / 4 : ℝ) = 1 / 2 := ⟨by rw [matura1.1, matura1.2.1], matura1.2.2.1, by norm_num⟩

/-- Naloga 1, korak 3: 8π/3 = 2π + 2π/3, zato tan(8π/3) = tan(2π/3) = tan 120°; 120° je v II. kvadrantu z ostrim kotom 60°, kjer je
tangens negativen: −√3.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura1-k3
besedilo: »Velja $\frac{8\pi}{3} = 2\pi + \frac{2\pi}{3}$, zato je $\tan\frac{8\pi}{3} = \tan\frac{2\pi}{3} = \tan 120^\circ$. Kot $120^\circ$ leži v II. kvadrantu s pripadajočim ostrim kotom $60^\circ$, kjer je tangens negativen: $\tan\frac{8\pi}{3} = -\sqrt3$.« -/
theorem matura1_k3 : 8 * π / 3 = 2 * π + 2 * π / 3 ∧ tan (8 * π / 3) = tan (2 * π / 3) ∧ 2 * π / 3 = st 120 ∧
    (st 90 < st 120 ∧ st 120 < st 180) ∧ ostri (st 120) = st 60 ∧ tan (st 120) < 0 ∧ tan (8 * π / 3) = -√3 := by
  have hp := pi_pos
  have e : 2 * π / 3 = st 120 := by unfold st; ring
  have m := matura1.2.2.2.2
  refine ⟨m.1, m.2.1, e, ⟨kot_120_lega.1, kot_120_lega.2.1⟩, napaka_predznak.1, ?_, m.2.1.trans m.2.2.1⟩
  rw [← e]; exact (kvadrant2 _ (by linarith) (by linarith)).2.2

/-- Naloga 1, korak 4: vrednost izraza je 1/2 − (−√3) = 1/2 + √3.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura1-k4
besedilo: »Izraz: $\frac12 - \left(-\sqrt3\right) = \frac12 + \sqrt3$.« -/
theorem matura1_k4 : sin (7 * π / 4) * cos (3 * π / 4) - tan (8 * π / 3) = 1 / 2 - -√3 ∧ 1 / 2 - -√3 = 1 / 2 + √3 :=
  matura1.2.2.2.2.2.2.2

/-- Naloga 2 a), RACUN `resi`: točka (−5/13, y) leži na enotski krožnici natanko za y = −12/13 ali y = 12/13
(y² = 1 − 25/169 = 144/169); pod osjo x je y = −12/13.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura2a
besedilo: »a) Točka $T$ leži na enotski krožnici, zato je $\left(-\frac{5}{13}\right)^2 + y^2 = 1$ in $y^2 = 1 - \frac{25}{169} = \frac{144}{169}$. 2. a) Točka $T$ leži pod osjo $x$, zato je $y < 0$ in $y = -\frac{12}{13}$.« -/
theorem matura2a (y : ℝ) : ((-5 / 13 : ℝ) ^ 2 + y ^ 2 = 1 ↔ y = -12 / 13 ∨ y = 12 / 13) ∧
    ((-5 / 13 : ℝ) ^ 2 + y ^ 2 = 1 → y ^ 2 = 1 - 25 / 169 ∧ (1 : ℝ) - 25 / 169 = 144 / 169) ∧
    ((-5 / 13 : ℝ) ^ 2 + y ^ 2 = 1 → y < 0 → y = -12 / 13) := by
  have key : (-5 / 13 : ℝ) ^ 2 + y ^ 2 = 1 ↔ y = -12 / 13 ∨ y = 12 / 13 := by
    constructor
    · intro h
      have : (y + 12 / 13) * (y - 12 / 13) = 0 := by nlinarith
      rcases mul_eq_zero.mp this with h' | h'
      · left; linarith
      · right; linarith
    · rintro (rfl | rfl) <;> norm_num
  refine ⟨key, fun h => ⟨by linarith, by norm_num⟩, fun h hy => ?_⟩
  rcases key.mp h with h' | h'
  · exact h'
  · rw [h'] at hy; norm_num at hy
/-- Predpostavki trditve `matura2a` se dasta izpolniti (y = −12/13). -/
example := (matura2a (-12 / 13)).2.2 (by norm_num) (by norm_num)

/-- Naloga 2 a): točka (−5/13, y) leži na enotski krožnici natanko tedaj, ko je (−5/13)² + y² = 1, to je y² = 1 − 25/169 = 144/169.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura2-k1
besedilo: »a) Točka $T$ leži na enotski krožnici, zato je $\left(-\frac{5}{13}\right)^2 + y^2 = 1$ in $y^2 = 1 - \frac{25}{169} = \frac{144}{169}$.« -/
theorem matura2_k1 (y : ℝ) : (((-5 / 13, y) : ℝ × ℝ) ∈ kroznica 1 ↔ (-5 / 13 : ℝ) ^ 2 + y ^ 2 = 1) ∧
    ((-5 / 13 : ℝ) ^ 2 + y ^ 2 = 1 ↔ y ^ 2 = 1 - 25 / 169) ∧ (1 - 25 / 169 : ℝ) = 144 / 169 := by
  refine ⟨?_, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩
  change (-5 / 13 : ℝ) ^ 2 + y ^ 2 = 1 ^ 2 ↔ _
  rw [one_pow]

/-- Naloga 2 a)–c): kot α ∈ [0, 2π) s cos α = −5/13 in sin α = −12/13 leži v III. kvadrantu
(π < α < 3π/2), tan α = (−12/13)/(−5/13) = 12/5; točka S(−5/13, 12/13) je zrcalna slika T čez os x,
β = 2π − α leži v (π/2, π) ⊂ [0, 2π), sin β = 12/13, cos β = −5/13, in β je edini tak kot v [0, 2π).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura2
besedilo: »b) Obe koordinati točke $T$ sta negativni, zato kot $\alpha$ leži v III. kvadrantu. 4. b) $\tan\alpha = \dfrac{\sin\alpha}{\cos\alpha} = \dfrac{-12/13}{-5/13} = \dfrac{12}{5}$, kar je pozitivno, kot mora biti v III. kvadrantu. 5. c) Zrcaljenje čez os $x$ ohrani koordinato $x$ in spremeni predznak koordinate $y$: $S\left(-\frac{5}{13}, \frac{12}{13}\right)$. 6. c) Krak kota $\beta$ je zrcalna slika kraka kota $\alpha$ čez os $x$, zato je $\beta = -\alpha + 2\pi = 2\pi - \alpha$. Ker je $\pi < \alpha < \frac{3\pi}{2}$, je $\frac{\pi}{2} < \beta < \pi$, torej $\beta$ res leži v $[0, 2\pi)$. 7. c) Iz koordinat točke $S$: $\sin\beta = \frac{12}{13}$ in $\cos\beta = -\frac{5}{13}$.« -/
theorem matura2 (α : ℝ) (h0 : 0 ≤ α) (h1 : α < 2 * π) (hc : cos α = -5 / 13) (hs : sin α = -12 / 13) :
    π < α ∧ α < 3 * π / 2 ∧ tan α = (-12 / 13) / (-5 / 13) ∧ (-12 / 13 : ℝ) / (-5 / 13) = 12 / 5 ∧
    π / 2 < 2 * π - α ∧ 2 * π - α < π ∧ sin (2 * π - α) = 12 / 13 ∧ cos (2 * π - α) = -5 / 13 ∧
    ∀ β : ℝ, 0 ≤ β → β < 2 * π → sin β = 12 / 13 → cos β = -5 / 13 → β = 2 * π - α := by
  have hp := pi_pos
  have a1 : π < α := by
    by_contra h; push Not at h
    have := sin_nonneg_of_nonneg_of_le_pi h0 h; linarith
  have a2 : α < 3 * π / 2 := by
    by_contra h; push Not at h
    have := cos_nonneg_of_neg_pi_div_two_le_of_le (x := α - 2 * π) (by linarith) (by linarith)
    rw [cos_sub_two_pi] at this; linarith
  have sb : sin (2 * π - α) = 12 / 13 := by rw [sin_two_pi_sub, hs]; norm_num
  have cb : cos (2 * π - α) = -5 / 13 := by rw [cos_two_pi_sub, hc]
  refine ⟨a1, a2, by rw [tan_eq_sin_div_cos, hs, hc], by norm_num, by linarith, by linarith, sb, cb, ?_⟩
  intro β hb0 hb1 hsb hcb
  have h1' : cos (β - (2 * π - α)) = 1 := by
    rw [cos_sub, hsb, hcb, sb, cb]; norm_num
  obtain ⟨n, hn⟩ := (cos_eq_one_iff _).mp h1'
  have n1 : (n : ℝ) < 1 := by
    by_contra h; push Not at h
    have : 2 * π ≤ (n : ℝ) * (2 * π) := by nlinarith
    linarith
  have n2 : (-1 : ℝ) < n := by
    by_contra h; push Not at h
    have : (n : ℝ) * (2 * π) ≤ -(2 * π) := by nlinarith
    linarith
  have : n = 0 := by
    have a : n < 1 := by exact_mod_cast n1
    have b : -1 < n := by exact_mod_cast n2
    omega
  rw [this] at hn; simp at hn; linarith

/-- Pogoji izreka `matura2` se dajo izpolniti: α = 2π − arccos(−5/13) (kot iz bloka RACUN), za katerega je
cos α = −5/13 in sin α = −12/13; RACUN: sin(2π − (2π − arccos(−5/13))) = 12/13.
pomozno -/
theorem matura2_kot : 0 ≤ 2 * π - arccos (-5 / 13) ∧ 2 * π - arccos (-5 / 13) < 2 * π ∧
    cos (2 * π - arccos (-5 / 13)) = -5 / 13 ∧ sin (2 * π - arccos (-5 / 13)) = -12 / 13 ∧
    sin (2 * π - (2 * π - arccos (-5 / 13))) = 12 / 13 := by
  have hp := pi_pos
  have q : √(1 - (-5 / 13 : ℝ) ^ 2) = 12 / 13 := by
    rw [show (1 - (-5 / 13 : ℝ) ^ 2) = (12 / 13) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have a1 := arccos_le_pi (-5 / 13 : ℝ)
  have a2 : 0 < arccos (-5 / 13 : ℝ) := arccos_pos.mpr (by norm_num)
  refine ⟨by linarith, by linarith, by rw [cos_two_pi_sub, cos_arccos (by norm_num) (by norm_num)],
    by rw [sin_two_pi_sub, sin_arccos, q]; norm_num, by rw [sub_sub_cancel, sin_arccos, q]⟩

/-- Pogoji izreka `matura2` se dajo izpolniti (kot iz `matura2_kot`). -/
example : ∃ α : ℝ, 0 ≤ α ∧ α < 2 * π ∧ cos α = -5 / 13 ∧ sin α = -12 / 13 :=
  ⟨_, matura2_kot.1, matura2_kot.2.1, matura2_kot.2.2.1, matura2_kot.2.2.2.1⟩

/-- Naloga 2 a): če krak kota α seka enotsko krožnico v (−5/13, y) z y < 0, je y = −12/13, cos α = −5/13 in sin α = −12/13.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura2-k2
besedilo: »a) Točka $T$ leži pod osjo $x$, zato je $y < 0$ in $y = -\frac{12}{13}$. Torej je $\cos\alpha = -\frac{5}{13}$ in $\sin\alpha = -\frac{12}{13}$.« -/
theorem matura2_k2 (α y : ℝ) (hT : (-5 / 13, y) ∈ krak α ∩ kroznica 1) (hy : y < 0) :
    y = -12 / 13 ∧ cos α = -5 / 13 ∧ sin α = -12 / 13 := by
  have d := (definicija α _ y).1 hT
  have e := (matura2a y).2.2 ((matura2_k1 y).1.1 hT.2) hy
  exact ⟨e, d.1, d.2.trans e⟩
/-- Predpostavki trditve `matura2_k2` se dasta izpolniti (kot iz `matura2_kot`). -/
example := matura2_k2 _ (-12 / 13) ((definicija _ _ _).2 ⟨matura2_kot.2.2.1, matura2_kot.2.2.2.1⟩) (by norm_num)

/-- Naloga 2 b): tan α = sin α/cos α = (−12/13)/(−5/13) = 12/5 > 0.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura2-k4
besedilo: »b) $\tan\alpha = \dfrac{\sin\alpha}{\cos\alpha} = \dfrac{-12/13}{-5/13} = \dfrac{12}{5}$, kar je pozitivno, kot mora biti v III. kvadrantu.« -/
theorem matura2_k4 (α : ℝ) (hc : cos α = -5 / 13) (hs : sin α = -12 / 13) : tan α = sin α / cos α ∧
    sin α / cos α = (-12 / 13) / (-5 / 13) ∧ (-12 / 13 : ℝ) / (-5 / 13) = 12 / 5 ∧ 0 < tan α := by
  refine ⟨tan_eq_sin_div_cos α, by rw [hs, hc], by norm_num, by rw [tan_eq_sin_div_cos, hs, hc]; norm_num⟩
/-- Predpostavki trditve `matura2_k4` se dasta izpolniti (kot iz `matura2_kot`). -/
example := matura2_k4 _ matura2_kot.2.2.1 matura2_kot.2.2.2.1

/-- Naloga 2 c): zrcalna slika kraka kota α čez os x je krak kota β = −α + 2π = 2π − α; iz π < α < 3π/2 sledi π/2 < β < π, in
β je edini kot v [0, 2π) s tem krakom.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura2-k6
besedilo: »c) Krak kota $\beta$ je zrcalna slika kraka kota $\alpha$ čez os $x$, zato je $\beta = -\alpha + 2\pi = 2\pi - \alpha$. Ker je $\pi < \alpha < \frac{3\pi}{2}$, je $\frac{\pi}{2} < \beta < \pi$, torej $\beta$ res leži v $[0, 2\pi)$.« -/
theorem matura2_k6 (α : ℝ) (h0 : 0 ≤ α) (h1 : α < 2 * π) (hc : cos α = -5 / 13) (hs : sin α = -12 / 13) :
    (fun p : ℝ × ℝ => (p.1, -p.2)) '' krak α = krak (-α + 2 * π) ∧ -α + 2 * π = 2 * π - α ∧ (π < α ∧ α < 3 * π / 2) ∧
    (π / 2 < 2 * π - α ∧ 2 * π - α < π) ∧
    ∀ β : ℝ, 0 ≤ β → β < 2 * π → (fun p : ℝ × ℝ => (p.1, -p.2)) '' krak α = krak β → β = 2 * π - α := by
  have m := matura2 α h0 h1 hc hs
  have e : ∀ β, cos β = cos α → sin β = -sin α → (fun p : ℝ × ℝ => (p.1, -p.2)) '' krak α = krak β := fun β c s => by
    ext p; constructor
    · rintro ⟨_, ⟨t, ht, rfl⟩, rfl⟩; exact ⟨t, ht, by rw [c, s, mul_neg]⟩
    · rintro ⟨t, ht, rfl⟩; exact ⟨_, ⟨t, ht, rfl⟩, by rw [c, s, mul_neg]⟩
  refine ⟨e _ (by rw [cos_add_two_pi, cos_neg]) (by rw [sin_add_two_pi, sin_neg]), by ring, ⟨m.1, m.2.1⟩,
    ⟨m.2.2.2.2.1, m.2.2.2.2.2.1⟩, fun β b0 b1 h => ?_⟩
  have : (cos α, -sin α) ∈ krak β ∩ kroznica 1 := by
    refine ⟨?_, by change cos α ^ 2 + (-sin α) ^ 2 = 1 ^ 2; rw [neg_sq, add_comm, sin_sq_add_cos_sq, one_pow]⟩
    rw [← h]; exact ⟨(cos α, sin α), ⟨1, zero_le_one, by rw [one_mul, one_mul]⟩, rfl⟩
  have d := (definicija _ _ _).1 this
  exact m.2.2.2.2.2.2.2.2 β b0 b1 (by rw [d.2, hs]; norm_num) (by rw [d.1, hc])
/-- Predpostavke trditve `matura2_k6` se dajo izpolniti (kot iz `matura2_kot`, β = arccos(−5/13)). -/
example := (matura2_k6 _ matura2_kot.1 matura2_kot.2.1 matura2_kot.2.2.1 matura2_kot.2.2.2.1).2.2.2.2 (arccos (-5 / 13))
  (arccos_nonneg _) (by linarith [arccos_le_pi (-5 / 13 : ℝ), pi_pos])
  ((matura2_k6 _ matura2_kot.1 matura2_kot.2.1 matura2_kot.2.2.1 matura2_kot.2.2.2.1).1.trans (by congr 1; ring))

/-- Naloga 2 c): če krak kota β seka enotsko krožnico v S(−5/13, 12/13), je sin β = 12/13 in cos β = −5/13.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura2-k7
besedilo: »c) Iz koordinat točke $S$: $\sin\beta = \frac{12}{13}$ in $\cos\beta = -\frac{5}{13}$.« -/
theorem matura2_k7 (β : ℝ) (hS : (-5 / 13, 12 / 13) ∈ krak β ∩ kroznica 1) : sin β = 12 / 13 ∧ cos β = -5 / 13 :=
  ((definicija β _ _).1 hS).symm
/-- Predpostavka trditve `matura2_k7` se da izpolniti (β = 2π − α). -/
example := matura2_k7 (2 * π - (2 * π - arccos (-5 / 13))) ((definicija _ _ _).2
  ⟨by rw [cos_two_pi_sub, matura2_kot.2.2.1], matura2_kot.2.2.2.2⟩)

/-- Naloga 2, odgovor: iz podatkov (α, β ∈ [0, 2π), krak α seka enotsko krožnico v T(−5/13, y), y < 0, krak β v zrcalni točki
S(−5/13, −y)) sledi y = −12/13, vrednosti pri α, III. kvadrant, tan α = 12/5, S(−5/13, 12/13), β = 2π − α in vrednosti pri β.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#matura2-odgovor
besedilo: »Odgovor: a) $y = -\frac{12}{13}$, $\cos\alpha = -\frac{5}{13}$, $\sin\alpha = -\frac{12}{13}$; b) III. kvadrant, $\tan\alpha = \frac{12}{5}$; c) $S\left(-\frac{5}{13}, \frac{12}{13}\right)$, $\beta = 2\pi - \alpha$, $\sin\beta = \frac{12}{13}$, $\cos\beta = -\frac{5}{13}$.« -/
theorem matura2_odgovor (α β y : ℝ) (h0 : 0 ≤ α) (h1 : α < 2 * π) (hT : (-5 / 13, y) ∈ krak α ∩ kroznica 1) (hy : y < 0)
    (b0 : 0 ≤ β) (b1 : β < 2 * π) (hS : (-5 / 13, -y) ∈ krak β ∩ kroznica 1) :
    (y = -12 / 13 ∧ cos α = -5 / 13 ∧ sin α = -12 / 13) ∧ ((π < α ∧ α < 3 * π / 2) ∧ tan α = 12 / 5) ∧
    -y = 12 / 13 ∧ β = 2 * π - α ∧ sin β = 12 / 13 ∧ cos β = -5 / 13 := by
  have a := matura2_k2 α y hT hy
  have m := matura2 α h0 h1 a.2.1 a.2.2
  have ey : -y = 12 / 13 := by rw [a.1]; norm_num
  rw [ey] at hS
  have b := matura2_k7 β hS
  exact ⟨a, ⟨⟨m.1, m.2.1⟩, m.2.2.1.trans m.2.2.2.1⟩, ey, m.2.2.2.2.2.2.2.2 β b0 b1 b.1 b.2, b⟩
/-- Predpostavke trditve `matura2_odgovor` se dajo izpolniti (α iz `matura2_kot`, β = arccos(−5/13)). -/
example := matura2_odgovor (2 * π - arccos (-5 / 13)) (2 * π - (2 * π - arccos (-5 / 13))) (-12 / 13) matura2_kot.1
  matura2_kot.2.1 ((definicija _ _ _).2 ⟨matura2_kot.2.2.1, matura2_kot.2.2.2.1⟩) (by norm_num)
  (by linarith [matura2_kot.2.1]) (by linarith [arccos_le_pi (-5 / 13 : ℝ), pi_pos])
  ((definicija _ _ _).2 ⟨by rw [cos_two_pi_sub, matura2_kot.2.2.1], by rw [matura2_kot.2.2.2.2]; norm_num⟩)

/-- Ustno vprašanje 1: krak kota α seka enotsko krožnico natanko v eni točki T(x, y), cos α je njena abscisa, sin α ordinata;
količnik tan α = sin α/cos α obstaja le pri cos α ≠ 0.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#ustno1
besedilo: »njegov gibljivi krak seka enotsko krožnico v točki $T(x, y)$. Kosinus kota je abscisa te točke, $\cos\alpha = x$, sinus pa njena ordinata, $\sin\alpha = y$. Tangens je količnik $\tan\alpha = \frac{\sin\alpha}{\cos\alpha}$ in je definiran le, kadar je $\cos\alpha \neq 0$.« -/
theorem ustno1 (α : ℝ) : krak α ∩ kroznica 1 = {(cos α, sin α)} ∧
    (∀ x y : ℝ, (x, y) ∈ krak α ∩ kroznica 1 ↔ cos α = x ∧ sin α = y) ∧ tan α = sin α / cos α ∧
    ((∃ t : ℝ, t * cos α = sin α) ↔ cos α ≠ 0) :=
  ⟨by rw [presek _ 1 one_pos, one_mul, one_mul], definicija α, tan_eq_sin_div_cos α, tan_obstaja α⟩

/-- Ustno vprašanje 2: T(cos α, sin α) je od izhodišča oddaljena 1, kvadrat razdalje točke (x, y) je x² + y², zato cos²α + sin²α = 1;
kvadrata sta nenegativna in največ 1, torej sta sin α in cos α med −1 in 1.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#ustno2
besedilo: »Gibljivi krak kota $\alpha$ seka enotsko krožnico v točki $T(\cos\alpha, \sin\alpha)$. Razdalja točke $T$ od izhodišča je enaka polmeru $1$. Po Pitagorovem izreku je kvadrat te razdalje enak $x^2 + y^2$, zato velja $\cos^2\alpha + \sin^2\alpha = 1$. Oba kvadrata sta nenegativna, zato nobeden ni večji od $1$, torej sta sinus in kosinus vedno med $-1$ in $1$.« -/
theorem ustno2 (α : ℝ) : krak α ∩ kroznica 1 = {(cos α, sin α)} ∧ dist !₂[cos α, sin α] !₂[0, 0] = 1 ∧
    (∀ x y : ℝ, dist !₂[x, y] !₂[0, 0] ^ 2 = x ^ 2 + y ^ 2) ∧ cos α ^ 2 + sin α ^ 2 = 1 ∧
    (0 ≤ cos α ^ 2 ∧ 0 ≤ sin α ^ 2) ∧ (cos α ^ 2 ≤ 1 ∧ sin α ^ 2 ≤ 1) ∧ (-1 ≤ sin α ∧ sin α ≤ 1) ∧ -1 ≤ cos α ∧ cos α ≤ 1 := by
  have e : cos α ^ 2 + sin α ^ 2 = 1 := by rw [add_comm]; exact sin_sq_add_cos_sq α
  refine ⟨(ustno1 α).1, (pitagora _ _).2 e, fun x y => ?_, e, ⟨sq_nonneg _, sq_nonneg _⟩,
    ⟨by linarith [sq_nonneg (sin α)], by linarith [sq_nonneg (cos α)]⟩, (povzetek_meje.1 α).1, (povzetek_meje.1 α).2⟩
  rw [EuclideanSpace.dist_eq, Real.sq_sqrt (by positivity)]; simp [Fin.sum_univ_two, Real.dist_eq, sq_abs]

/-- Ustno vprašanje 3: cos 225° = −cos 45° = −√2/2 (III. kvadrant, ostri kot 45°).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#cos225
besedilo: »Na primer kot $225^\circ$ leži v III. kvadrantu s pripadajočim ostrim kotom $45^\circ$, zato je $\cos 225^\circ = -\cos 45^\circ = -\frac{\sqrt2}{2}$.« -/
theorem cos225 : cos (5 * π / 4) = -cos (π / 4) ∧ -cos (π / 4) = -(√2 / 2) ∧ st 225 = 5 * π / 4 ∧
    (π < 5 * π / 4 ∧ 5 * π / 4 < 3 * π / 2) ∧ ostri (5 * π / 4) = π / 4 := by
  have hp := pi_pos
  refine ⟨by rw [show 5 * π / 4 = π + π / 4 by ring, (pripadajoci _).2.2.2.1], by rw [cos_pi_div_four], by unfold st; ring,
    ⟨by linarith, by linarith⟩, by rw [(ostri_je _).2.2.1 (by linarith) (by linarith)]; ring⟩

/-! ## Drugače -/

/-- Drugače, korak za korakom (tabela): (cos, sin) za 30°, 150°, 210°, 330° je (√3/2, 1/2), (−√3/2, 1/2),
(−√3/2, −1/2), (√3/2, −1/2); preverba za 150°: (−√3/2)² + (1/2)² = 3/4 + 1/4 = 1.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#tabela-30
besedilo: »| $30^\circ$ | I. | $30^\circ$ | $(\frac{\sqrt3}{2}, \frac12)$ | | $150^\circ$ | II. | $30^\circ$ | $(-\frac{\sqrt3}{2}, \frac12)$ | | $210^\circ$ | III. | $30^\circ$ | $(-\frac{\sqrt3}{2}, -\frac12)$ | | $330^\circ$ | IV. | $30^\circ$ | $(\frac{\sqrt3}{2}, -\frac12)$ |« -/
theorem tabela_30 :
    (cos (π / 6) = √3 / 2 ∧ sin (π / 6) = 1 / 2) ∧
    (cos (5 * π / 6) = -(√3 / 2) ∧ sin (5 * π / 6) = 1 / 2) ∧
    (cos (7 * π / 6) = -(√3 / 2) ∧ sin (7 * π / 6) = -(1 / 2)) ∧
    (cos (11 * π / 6) = √3 / 2 ∧ sin (11 * π / 6) = -(1 / 2)) ∧
    (-(√3 / 2)) ^ 2 + (1 / 2 : ℝ) ^ 2 = 3 / 4 + 1 / 4 ∧ (3 : ℝ) / 4 + 1 / 4 = 1 := by
  refine ⟨⟨cos_pi_div_six, sin_pi_div_six⟩, ⟨kot150_210.2.2.1, kot150_210.2.1⟩,
    ⟨primer3.2.2.2.1, primer3.2.2.1⟩, ⟨?_, ?_⟩, ?_, by norm_num⟩
  · rw [show 11 * π / 6 = 2 * π - π / 6 by ring, cos_two_pi_sub, cos_pi_div_six]
  · rw [show 11 * π / 6 = 2 * π - π / 6 by ring, sin_two_pi_sub, sin_pi_div_six]
  · rw [neg_sq, div_pow, kv3]; norm_num

/-- Drugače, korak za korakom: štiri točke A(√3/2, 1/2), B(−√3/2, 1/2), C(−√3/2, −1/2), D(√3/2, −1/2)
so oglišča pravokotnika: AB in DC sta enaka vektorja (paralelogram), AB ⟂ BC (pravi kot pri B).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#tabela-pravokotnik
besedilo: »Vidiš vzorec: vse štiri točke so oglišča pravokotnika, ki je vrisan v krožnico.« -/
theorem tabela_pravokotnik :
    let A : ℝ × ℝ := (√3 / 2, 1 / 2)
    let B : ℝ × ℝ := (-(√3 / 2), 1 / 2)
    let C : ℝ × ℝ := (-(√3 / 2), -(1 / 2))
    let D : ℝ × ℝ := (√3 / 2, -(1 / 2))
    B - A = C - D ∧ (B - A).1 * (C - B).1 + (B - A).2 * (C - B).2 = 0 ∧ B - A ≠ 0 ∧ C - B ≠ 0 := by
  intro A B C D
  have h3 : 0 < √3 := by positivity
  refine ⟨?_, ?_, ?_, ?_⟩
  · ext
    · simp only [A, B, C, D, Prod.fst_sub]
    · simp only [A, B, C, D, Prod.snd_sub]; ring
  · simp only [A, B, C, Prod.fst_sub, Prod.snd_sub]; ring
  · intro h; have := congrArg Prod.fst h; simp only [A, B, Prod.fst_sub, Prod.fst_zero] at this; linarith
  · intro h; have := congrArg Prod.snd h; simp only [B, C, Prod.snd_sub, Prod.snd_zero] at this; linarith

/-- Drugače, iz vsakdanjega življenja: po obodu zložiš malo več kot šest vrvic, 2π ≈ 6,28.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#sest-vrvic
besedilo: »Po obodu zložiš malo več kot šest takih vrvic ($2\pi \approx 6{,}28$), da prideš okoli.« -/
theorem sest_vrvic : (6 : ℝ) < 2 * π ∧ (6.275 : ℝ) < 2 * π ∧ 2 * π < 6.285 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by linarith, by linarith, by linarith⟩

/-- Bolj natančno: na krožnici s polmerom r je lok pri kotu α (v radianih) dolg l = rα; pri kotu a° nastopi faktor π/180.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#dolzina-loka
besedilo: »Radian je naravna enota: na krožnici s polmerom $r$ je dolžina loka pri središčnem kotu $\alpha$ (v radianih) preprosto $l = r\alpha$, brez faktorja $\frac{\pi}{180}$.« -/
theorem dolzina_loka (r α : ℝ) (hr : 0 < r) (hα : 0 ≤ α) : lok r α = r * α ∧ 0 ≤ lok r α ∧
    ∀ a : ℝ, lok r (st a) = r * a * (π / 180) :=
  ⟨lok_je r α hr.le, by rw [lok_je r α hr.le]; positivity, fun a => by rw [lok_je r _ hr.le, st]; ring⟩
/-- Predpostavki trditve `dolzina_loka` se dasta izpolniti (r = 2, α = 3). -/
example := dolzina_loka 2 3 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: sinus je lahko negativen (sin 270° = −1), pri 90° je kosinus (imenovalec) enak 0, sinus (števec) pa ne, in en
radian ni ena stopinja (180/π ≠ 1).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#preveri1
besedilo: »Pri $90^\circ$ je nič kosinus, ki je v imenovalcu, ne sinus v števcu.« -/
theorem preveri1 : sin (3 * π / 2) < 0 ∧ cos (π / 2) = 0 ∧ sin (π / 2) ≠ 0 ∧ 180 / π ≠ 1 := by
  refine ⟨by rw [kot270.1]; norm_num, cos_pi_div_two, by rw [sin_pi_div_two]; exact one_ne_zero, ?_⟩
  have := radian.2.2.1; intro h; rw [h] at this; norm_num at this

/-- Preveri se 2: napačni odgovor −0,87 je −sin 60° = −√3/2 ≈ −0,87.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#preveri2
besedilo: »Predznak je pravilen, absolutna vrednost pa je $\sin 60^\circ = \frac{\sqrt3}{2} \approx 0{,}87$, ne $\cos 60^\circ$.« -/
theorem preveri2 : -sin (π / 3) = -(√3 / 2) ∧ (-0.875 : ℝ) < -(√3 / 2) ∧ -(√3 / 2) < -0.865 := by
  have h3 := koren3
  refine ⟨by rw [sin_pi_div_three], by linarith, by linarith⟩

/-- Preveri se 2: pripadajoči ostri kot kota 120° je 60°, cos 60° = 1/2, v II. kvadrantu je kosinus negativen, zato cos 120° = −1/2.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#preveri2-razlaga
besedilo: »Pripadajoči ostri kot je $60^\circ$, $\cos 60^\circ = \frac12$, v II. kvadrantu je kosinus negativen: $\cos 120^\circ = -\frac12$.« -/
theorem preveri2_razlaga : ostri (st 120) = st 60 ∧ cos (st 60) = 1 / 2 ∧ (∀ α, π / 2 < α → α < π → cos α < 0) ∧
    cos (st 120) = -(1 / 2) :=
  ⟨napaka_predznak.1, napaka_predznak.2.2.1, fun α h h' => (kvadrant2 α h h').2.1, napaka_predznak.2.2.2.2⟩
/-- Predpostavki trditve `preveri2_razlaga` se dasta izpolniti (α = 2). -/
example := preveri2_razlaga.2.2.1 2 (by linarith [pi_lt_four]) (by linarith [pi_gt_three])

/-- Preveri se 3 (Luka): 300° je v IV. kvadrantu (270° < 300° < 360°), ostri kot 360° − 300° = 60°, napaka je
v koraku 3: sin 300° = −sin 60° = −√3/2 < 0.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#preveri3
besedilo: »V IV. kvadrantu je $y < 0$, zato $\sin 300^\circ = -\sin 60^\circ = -\frac{\sqrt3}{2}$.« -/
theorem preveri3 : 3 * π / 2 < 5 * π / 3 ∧ 5 * π / 3 < 2 * π ∧ 2 * π - 5 * π / 3 = π / 3 ∧
    sin (5 * π / 3) = -sin (π / 3) ∧ -sin (π / 3) = -(√3 / 2) ∧ sin (5 * π / 3) ≠ √3 / 2 := by
  have hp := pi_pos
  have e : sin (5 * π / 3) = -sin (π / 3) := by
    rw [show 5 * π / 3 = 2 * π - π / 3 by ring, sin_two_pi_sub]
  have h3 : 0 < √3 := by positivity
  refine ⟨by linarith, by linarith, by ring, e, by rw [sin_pi_div_three], ?_⟩
  rw [e, sin_pi_div_three]; intro h; linarith

/-- Preveri se 4: 2 rad = 2·180°/π ≈ 114,6°, kar je več kot 100°.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#preveri4
besedilo: »$2\,\text{rad} = 2 \cdot \frac{180^\circ}{\pi} \approx 114{,}6^\circ$, kar je več kot $100^\circ$.« -/
theorem preveri4 : vSt 2 = 2 * (180 / π) ∧ |vSt 2 - 114.6| < 0.05 ∧ 100 < vSt 2 ∧ st 100 < 2 := by
  have k := kot2.2.2
  refine ⟨rfl, by rw [vSt, abs_lt]; constructor <;> linarith [k.1, k.2.1], by unfold vSt; linarith [k.1], k.2.2⟩

/-- Preveri se 4, napačna pot: enoti se dasta pretvarjati, π rad = 180° (vsak kot v radianih ima natanko eno mero v stopinjah).
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#preveri4-enoti
besedilo: »Enoti lahko pretvoriš: $\pi\,\text{rad} = 180^\circ$.« -/
theorem preveri4_enoti : vSt π = 180 ∧ ∀ b : ℝ, ∃! a : ℝ, st a = b :=
  ⟨povzetek_radian.1, fun b => ⟨vSt b, (pretvorba.2.2.2 _ _).2 rfl, fun _ h => (pretvorba.2.2.2 _ _).1 h⟩⟩

/-- Preveri se 5, napačna pot: 30° je v I. kvadrantu, kjer je sinus pozitiven; sin 30° = 1/2.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#preveri5-stopinje
besedilo: »Kot $30^\circ$ je v I. kvadrantu, kjer je sinus pozitiven: $\sin 30^\circ = \frac12$.« -/
theorem preveri5_stopinje : (0 < st 30 ∧ st 30 < st 90) ∧ (∀ α, 0 < α → α < π / 2 → 0 < sin α) ∧ sin (st 30) = 1 / 2 := by
  have hp := pi_pos
  exact ⟨⟨by unfold st; positivity, by unfold st; linarith⟩, fun α h h' => (kvadrant1 α h h').1, kot_150.2.2.2.1⟩
/-- Predpostavki trditve `preveri5_stopinje` se dasta izpolniti (α = 1). -/
example := preveri5_stopinje.2.1 1 one_pos (by linarith [pi_gt_three])

/-- Preveri se 5, napačna pot: v stopinjah je sin 30° = 0,5, rezultat −0,988 pa ni sin 30°, ampak (približno) sinus 30 radianov.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#preveri5-deg
besedilo: »V načinu DEG bi dobil prav $\sin 30^\circ = 0{,}5$. Napačen rezultat da ravno drugi način.« -/
theorem preveri5_deg : sin (st 30) = 0.5 ∧ sin (st 30) ≠ -0.988 ∧ |sin 30 - -0.988| < 0.0005 := by
  have s : sin (st 30) = 0.5 := by rw [kot_150.2.2.2.1]; norm_num
  exact ⟨s, by rw [s]; norm_num, by rw [abs_lt]; constructor <;> linarith [sin30rad.1, sin30rad.2.1]⟩

/-- Preveri se 5: sinus 30 radianov je ≈ −0,988; v radianih je 30° = π/6.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#preveri5
besedilo: »V načinu RAD kalkulator število $30$ razume kot $30\,\text{rad}$, in $\sin 30 \approx -0{,}988$. Preklopi na DEG ali kot pretvori v radiane: $30^\circ = \frac{\pi}{6}$.« -/
theorem preveri5 : |sin 30 - -0.988| < 0.0005 ∧ st 30 = π / 6 := ⟨preveri5_deg.2.2, by unfold st; ring⟩

/-- Preveri se 6: pripadajoči ostri kot kota 225° je 225° − 180° = 45°, tan 225° = tan 45° = 1 (III. kvadrant, tangens pozitiven), ne −1.
trditev: MAT-SS-3/kotne-funkcije-poljubnega-kota#preveri6
besedilo: »Pripadajoči ostri kot je $225^\circ - 180^\circ = 45^\circ$ in $\tan 45^\circ = 1$. V III. kvadrantu je tangens pozitiven, zato $\tan 225^\circ = 1$.« -/
theorem preveri6 : tan (5 * π / 4) = 1 ∧ tan (5 * π / 4) ≠ -1 ∧ (225 - 180 : ℝ) = 45 ∧ ostri (st 225) = st 45 ∧
    tan (st 45) = 1 := by
  have e : tan (5 * π / 4) = 1 := by
    rw [tan_eq_sin_div_cos, show 5 * π / 4 = π + π / 4 by ring, (pripadajoci _).2.2.1,
      (pripadajoci _).2.2.2.1, neg_div_neg_eq, ← tan_eq_sin_div_cos, tan_pi_div_four]
  have q : st 45 = π / 4 := by unfold st; ring
  exact ⟨e, by rw [e]; norm_num, by norm_num, by rw [cos225.2.2.1, cos225.2.2.2.2, q], by rw [q, tan_pi_div_four]⟩
/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Predpostavke trditve `kvadrant1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 < π / 6 ∧ π / 6 < π / 2) ∧ (π / 2 < 2 * π / 3 ∧ 2 * π / 3 < π) ∧ (π < 7 * π / 6 ∧ 7 * π / 6 < 3 * π / 2) ∧ (3 * π / 2 < 5 * π / 3 ∧ 5 * π / 3 < 2 * π) := by
    have hp := pi_pos
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> linarith
  kvadrant1 (h0 := w.1.1) (h1 := w.1.2)
/-- Predpostavke trditve `kvadrant4` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 < π / 6 ∧ π / 6 < π / 2) ∧ (π / 2 < 2 * π / 3 ∧ 2 * π / 3 < π) ∧ (π < 7 * π / 6 ∧ 7 * π / 6 < 3 * π / 2) ∧ (3 * π / 2 < 5 * π / 3 ∧ 5 * π / 3 < 2 * π) := by
    have hp := pi_pos
    refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> linarith
  kvadrant4 (h0 := w.2.2.2.1) (h1 := w.2.2.2.2)
/-- Predpostavke trditve `matura2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  matura2 (h0 := matura2_kot.1) (h1 := matura2_kot.2.1) (hc := matura2_kot.2.2.1) (hs := matura2_kot.2.2.2.1)

end Evklid.Lekcije.MAT_SS_3.KotneFunkcijePoljubnegaKota
