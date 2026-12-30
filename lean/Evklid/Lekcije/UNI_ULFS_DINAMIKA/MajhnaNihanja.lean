/-
vir: content/lessons/UNI-ULFS-DINAMIKA/majhna-nihanja.md
sha256: 44356419432e6c76c5dc9334122ec6e5cb6d0a91c986659b12bbbdf97cad9964
Model: `Niha c x` pomeni x'' = −c x za vsak t, `Crpalki` sta gibalni enačbi dveh mas s povezovalno vzmetjo, `Gibanje M K F q` je M q'' + K q = F po komponentah,
`Oblika M K c a` pomeni a ≠ 0 in K a = c M a (c = ω²). Kota nihal sta majhna: enačbe so linearizirane, napaka linearizacije je ocenjena posebej.
Matrike so realne n × n, M simetrična in pozitivno definitna, K simetrična. Rešitve gibalnih enačb so dokazane kot edine pri danih začetnih pogojih.
`Ray` je Rayleighov kvocient. Enote so izpuščene; približki imajo mejo polovice zadnjega mesta.
Ni v Leanu: risbe in interaktivna skica; popravek nihajnega časa θ₀²/16 pri velikih odmikih; izpeljava M q'' + K q = 0 iz splošnih Lagrangeevih enačb;
odvisnost nihajnega časa od amplitude pri V = cq⁴; uporaba v stroki, meje modela, vprašanja in ponujeni odgovori kviza.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFS_DINAMIKA.MajhnaNihanja

open Real Filter Topology Set Matrix

/-- Harmonično nihanje: x'' = −c x za vsak t. -/
def Niha (c : ℝ) (x : ℝ → ℝ) : Prop := ∃ v : ℝ → ℝ, ∀ t, HasDerivAt x (v t) t ∧ HasDerivAt v (-c * x t) t

/-- Gibanje dveh črpalk po Newtonovih enačbah iz lekcije: m x_A'' = −k x_A − k_v(x_A − x_B), m x_B'' = −k x_B − k_v(x_B − x_A). -/
def Crpalki (m k kv : ℝ) (xA xB : ℝ → ℝ) : Prop := ∃ vA vB aA aB : ℝ → ℝ, ∀ t, HasDerivAt xA (vA t) t ∧ HasDerivAt xB (vB t) t ∧ HasDerivAt vA (aA t) t ∧ HasDerivAt vB (aB t) t ∧ m * aA t = -k * xA t - kv * (xA t - xB t) ∧ m * aB t = -k * xB t - kv * (xB t - xA t)

/-- Gibanje sistema M q'' + K q = F(t) z n koordinatami. -/
def Gibanje {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (F q : ℝ → Fin n → ℝ) : Prop := ∃ v w : ℝ → Fin n → ℝ, ∀ t, HasDerivAt q (v t) t ∧ HasDerivAt v (w t) t ∧ M *ᵥ w t + K *ᵥ q t = F t

/-- Oblika a ≠ 0 z lastno vrednostjo c = ω²: K a = c M a. -/
def Oblika {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (c : ℝ) (a : Fin n → ℝ) : Prop := a ≠ 0 ∧ K *ᵥ a = c • M *ᵥ a

/-! ## Pomožni izreki -/
/-- pomozno -/ theorem lk (a x : ℝ) : HasDerivAt (fun t => a * t) a x := by simpa using (hasDerivAt_id x).const_mul a
/-- pomozno -/ theorem dc (w p x : ℝ) : HasDerivAt (fun t => cos (w * t + p)) (-(w * sin (w * x + p))) x := by simpa [mul_comm] using ((lk w x).add_const p).cos
/-- pomozno -/ theorem di (w p x : ℝ) : HasDerivAt (fun t => sin (w * t + p)) (w * cos (w * x + p)) x := by simpa [mul_comm] using ((lk w x).add_const p).sin
/-- pomozno -/ theorem dc0 (w x : ℝ) : HasDerivAt (fun t => cos (w * t)) (-(w * sin (w * x))) x := by simpa using dc w 0 x
/-- pomozno -/ theorem di0 (w x : ℝ) : HasDerivAt (fun t => sin (w * t)) (w * cos (w * x)) x := by simpa using di w 0 x
/-- pomozno -/ theorem nicla {c : ℝ} (hc : 0 < c) {z v : ℝ → ℝ} (h : ∀ t, HasDerivAt z (v t) t ∧ HasDerivAt v (-c * z t) t) (h0 : z 0 = 0) (h1 : v 0 = 0) (t : ℝ) : z t = 0 ∧ v t = 0 := by
  (have d : ∀ t, HasDerivAt (fun t => v t ^ 2 + c * z t ^ 2) 0 t := fun t => by refine (((h t).2.fun_pow 2).fun_add (((h t).1.fun_pow 2).const_mul c)).congr_deriv ?_; push_cast; ring); have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0
  ((simp only [h0, h1] at this; have a : c * z t ^ 2 = 0 := by nlinarith [sq_nonneg (v t), mul_nonneg hc.le (sq_nonneg (z t))]); have b : v t ^ 2 = 0 := by nlinarith); exact ⟨by simpa [hc.ne'] using a, by simpa using b⟩
/-- pomozno -/ theorem nihE {ω : ℝ} (hω : 0 < ω) {x v : ℝ → ℝ} (h : ∀ t, HasDerivAt x (v t) t ∧ HasDerivAt v (-ω ^ 2 * x t) t) (t : ℝ) : x t = x 0 * cos (ω * t) + v 0 / ω * sin (ω * t) := by
  have := (nicla (c := ω ^ 2) (by positivity) (z := fun t => x t - (x 0 * cos (ω * t) + v 0 / ω * sin (ω * t))) (v := fun t => v t - (x 0 * -(ω * sin (ω * t)) + v 0 / ω * (ω * cos (ω * t))))
    (fun t => ⟨(h t).1.fun_sub (((dc0 ω t).const_mul _).fun_add ((di0 ω t).const_mul _)), ((h t).2.fun_sub ((((di0 ω t).const_mul ω).fun_neg.const_mul _).fun_add (((dc0 ω t).const_mul ω).const_mul _))).congr_deriv (by ring)⟩)
    (by simp) (by simp; field_simp; ring) t).1
  linarith
/-- pomozno -/ theorem crV {m k kv : ℝ} (hm : 0 < m) {xA xB : ℝ → ℝ} (h : Crpalki m k kv xA xB) : ∃ vA vB : ℝ → ℝ, (∀ t, HasDerivAt xA (vA t) t) ∧ (∀ t, HasDerivAt xB (vB t) t) ∧ (∀ t, HasDerivAt (fun t => xA t + xB t) (vA t + vB t) t ∧ HasDerivAt (fun t => vA t + vB t) (-(k / m) * (xA t + xB t)) t) ∧
    ∀ t, HasDerivAt (fun t => xA t - xB t) (vA t - vB t) t ∧ HasDerivAt (fun t => vA t - vB t) (-((k + 2 * kv) / m) * (xA t - xB t)) t := by
  obtain ⟨vA, vB, aA, aB, h⟩ := h; refine ⟨vA, vB, fun t => (h t).1, fun t => (h t).2.1, fun t => ⟨(h t).1.fun_add (h t).2.1, ((h t).2.2.1.fun_add (h t).2.2.2.1).congr_deriv ?_⟩, fun t => ⟨(h t).1.fun_sub (h t).2.1, ((h t).2.2.1.fun_sub (h t).2.2.2.1).congr_deriv ?_⟩⟩
  (obtain ⟨_, _, _, _, e, f⟩ := h t; field_simp; linarith); (obtain ⟨_, _, _, _, e, f⟩ := h t; field_simp; linarith)
/-- pomozno -/ theorem crF {m k kv : ℝ} (hm : 0 < m) (hk : 0 < k) (hv : 0 ≤ kv) {xA xB : ℝ → ℝ} (h : Crpalki m k kv xA xB) (h1 : deriv xA 0 = 0) (h2 : deriv xB 0 = 0) (t : ℝ) : xA t = (xA 0 + xB 0) / 2 * cos (√(k / m) * t) + (xA 0 - xB 0) / 2 * cos (√((k + 2 * kv) / m) * t) ∧
    xB t = (xA 0 + xB 0) / 2 * cos (√(k / m) * t) - (xA 0 - xB 0) / 2 * cos (√((k + 2 * kv) / m) * t) := by
  (obtain ⟨vA, vB, a, b, p, q⟩ := crV hm h; rw [(a 0).deriv] at h1; rw [(b 0).deriv] at h2; have c1 : 0 < k / m := by positivity); have c2 : 0 < (k + 2 * kv) / m := by positivity
  (have e1 := nihE (Real.sqrt_pos.mpr c1) (x := fun t => xA t + xB t) (v := fun t => vA t + vB t) (by rw [Real.sq_sqrt c1.le]; exact p) t); have e2 := nihE (Real.sqrt_pos.mpr c2) (x := fun t => xA t - xB t) (v := fun t => vA t - vB t) (by rw [Real.sq_sqrt c2.le]; exact q) t
  simp only [h1, h2, add_zero, sub_zero, zero_div, zero_mul] at e1 e2; constructor <;> linarith
/-- pomozno -/ theorem crO {m k kv : ℝ} (hm : 0 < m) (hk : 0 < k) (hv : 0 ≤ kv) (a b : ℝ) : Crpalki m k kv (fun t => a * cos (√(k / m) * t) + b * cos (√((k + 2 * kv) / m) * t)) (fun t => a * cos (√(k / m) * t) - b * cos (√((k + 2 * kv) / m) * t)) := by
  (have e1 : √(k / m) ^ 2 = k / m := Real.sq_sqrt (by positivity)); have e2 : √((k + 2 * kv) / m) ^ 2 = (k + 2 * kv) / m := Real.sq_sqrt (by positivity)
  generalize √(k / m) = w at e1
  generalize √((k + 2 * kv) / m) = u at e2
  (have f1 : m * w ^ 2 = k := by rw [e1]; field_simp); have f2 : m * u ^ 2 = k + 2 * kv := by rw [e2]; field_simp
  refine ⟨_, _, _, _, fun t => ⟨((dc0 w t).const_mul a).fun_add ((dc0 u t).const_mul b), ((dc0 w t).const_mul a).fun_sub ((dc0 u t).const_mul b), (((di0 w t).const_mul w).fun_neg.const_mul a).fun_add (((di0 u t).const_mul u).fun_neg.const_mul b),
    (((di0 w t).const_mul w).fun_neg.const_mul a).fun_sub (((di0 u t).const_mul u).fun_neg.const_mul b), ?_, ?_⟩⟩
  (linear_combination (-(a * cos (w * t))) * f1 - b * cos (u * t) * f2); (linear_combination (-(a * cos (w * t))) * f1 + b * cos (u * t) * f2)

/-! ## Črpalki: trije začetki -/
/-- Sila na A je −∂V/∂x_A za V = ½k x_A² + ½k_v(x_A − x_B)² + ½k x_B².
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#newton-a
besedilo: »$$m\ddot x_A = -kx_A - k_v(x_A - x_B)$$« -/
theorem newton_a (m k kv a xB xA : ℝ) (h : HasDerivAt (fun x => 1 / 2 * k * x ^ 2 + 1 / 2 * kv * (x - xB) ^ 2 + 1 / 2 * k * xB ^ 2) (-(m * a)) xA) : m * a = -k * xA - kv * (xA - xB) := by
  have d := ((((hasDerivAt_id' xA).fun_pow 2).const_mul (1 / 2 * k)).fun_add ((((hasDerivAt_id' xA).sub_const xB).fun_pow 2).const_mul (1 / 2 * kv))).add_const (1 / 2 * k * xB ^ 2); have := h.unique d; push_cast at this; linarith
example := newton_a 1 0 0 0 0 0 (by simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ))
/-- Sila na B je −∂V/∂x_B za isti V; sila cevi na B je nasprotna sili na A.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#newton-b
besedilo: »$$m\ddot x_B = -kx_B - k_v(x_B - x_A)$$« -/
theorem newton_b (m k kv b xA xB : ℝ) (h : HasDerivAt (fun x => 1 / 2 * k * xA ^ 2 + 1 / 2 * kv * (xA - x) ^ 2 + 1 / 2 * k * x ^ 2) (-(m * b)) xB) : m * b = -k * xB - kv * (xB - xA) ∧ -kv * (xB - xA) = -(-kv * (xA - xB)) := by
  have d := (((((hasDerivAt_id' xB).const_sub xA).fun_pow 2).const_mul (1 / 2 * kv)).const_add (1 / 2 * k * xA ^ 2)).fun_add (((hasDerivAt_id' xB).fun_pow 2).const_mul (1 / 2 * k)); have := h.unique d; push_cast at this; constructor <;> linarith
example := newton_b 1 0 0 0 0 0 (by simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ))
/-- pomozno -/ theorem w50 : √(1000000 / 400 : ℝ) = 50 ∧ √((1000000 + 2 * 105000) / 400 : ℝ) = 55 := by
  constructor; (rw [show (1000000 / 400 : ℝ) = 50 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)); (rw [show ((1000000 + 2 * 105000) / 400 : ℝ) = 55 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num))
/-- Začetek obe enako (c, c) brez hitrosti: x_A = x_B = c cos ω₁t ves čas, cev se ne deformira; ω₁ = √(k/m) = 50.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#obe-enako
besedilo: »Kot bi je ne bilo: $m\ddot x_A = -kx_A$. Obe nihata sočasno s krožno frekvenco $\omega_1 = \sqrt{k/m} = 50\,\mathrm{s^{-1}}$.« -/
theorem obe_enako (m k kv c : ℝ) (hm : 0 < m) (hk : 0 < k) (hv : 0 ≤ kv) (xA xB : ℝ → ℝ) (h : Crpalki m k kv xA xB) (h1 : deriv xA 0 = 0) (h2 : deriv xB 0 = 0) (h3 : xA 0 = c) (h4 : xB 0 = c) :
    (∀ t, xA t = c * cos (√(k / m) * t) ∧ xB t = xA t) ∧ (∀ xA a : ℝ, m * a = -k * xA - kv * (xA - xA) ↔ m * a = -k * xA) ∧ √(1000000 / 400 : ℝ) = 50 := by
  ((refine ⟨fun t => ?_, fun _ _ => by rw [sub_self, mul_zero, sub_zero], w50.1⟩); have := crF hm hk hv h h1 h2 t); rw [h3, h4] at this; constructor <;> linarith [this.1, this.2]
/-- pomozno -/ theorem crD {m k kv : ℝ} (a b : ℝ) : deriv (fun t => a * cos (√(k / m) * t) + b * cos (√((k + 2 * kv) / m) * t)) 0 = 0 ∧ deriv (fun t => a * cos (√(k / m) * t) - b * cos (√((k + 2 * kv) / m) * t)) 0 = 0 := by
  constructor; (rw [(((dc0 _ 0).const_mul a).fun_add ((dc0 _ 0).const_mul b)).deriv]; simp); (rw [(((dc0 _ 0).const_mul a).fun_sub ((dc0 _ 0).const_mul b)).deriv]; simp)
example := obe_enako 400 1000000 105000 1 (by norm_num) (by norm_num) (by norm_num) _ _ (crO (by norm_num) (by norm_num) (by norm_num) 1 0) ((crD 1 0).1) ((crD 1 0).2) (by simp) (by simp)
/-- Začetek obe nasprotno (c, −c) brez hitrosti: x_B = −x_A ves čas, x_A = c cos ω₂t, ω₂ = √((k + 2k_v)/m) = 55.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#obe-nasprotno
besedilo: »Cev se deformira za dvojni odmik, zato je $m\ddot x_A = -(k + 2k_v)x_A$. Obe nihata s $\omega_2 = \sqrt{(k + 2k_v)/m} = 55\,\mathrm{s^{-1}}$, ves čas v nasprotnih smereh.« -/
theorem obe_nasprotno (m k kv c : ℝ) (hm : 0 < m) (hk : 0 < k) (hv : 0 ≤ kv) (xA xB : ℝ → ℝ) (h : Crpalki m k kv xA xB) (h1 : deriv xA 0 = 0) (h2 : deriv xB 0 = 0) (h3 : xA 0 = c) (h4 : xB 0 = -c) :
    (∀ t, xA t = c * cos (√((k + 2 * kv) / m) * t) ∧ xB t = -xA t) ∧ (∀ xA a : ℝ, m * a = -k * xA - kv * (xA - -xA) ↔ m * a = -(k + 2 * kv) * xA) ∧ √((1000000 + 2 * 105000) / 400 : ℝ) = 55 := by
  ((refine ⟨fun t => ?_, fun _ _ => ⟨fun h => by linarith, fun h => by linarith⟩, w50.2⟩); have := crF hm hk hv h h1 h2 t); rw [h3, h4] at this; constructor <;> linarith [this.1, this.2]
example := obe_nasprotno 400 1000000 105000 1 (by norm_num) (by norm_num) (by norm_num) _ _ (crO (by norm_num) (by norm_num) (by norm_num) 0 1) ((crD 0 1).1) ((crD 0 1).2) (by simp) (by simp)
/-- Linearnost: vsota rešitev je rešitev, (x₀, 0) = (x₀/2, x₀/2) + (x₀/2, −x₀/2).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#samo-a
besedilo: »**Samo A, $x_A = x_0$, $x_B = 0$.** To je natanko polovica prvega začetka in polovica drugega. Enačbi sta linearni, zato se rešitvi seštejeta:« -/
theorem samo_a (m k kv x₀ : ℝ) (xA xB yA yB : ℝ → ℝ) (h : Crpalki m k kv xA xB) (g : Crpalki m k kv yA yB) : Crpalki m k kv (fun t => xA t + yA t) (fun t => xB t + yB t) ∧ (x₀, (0 : ℝ)) = (x₀ / 2, x₀ / 2) + (x₀ / 2, -(x₀ / 2)) := by
  (obtain ⟨vA, vB, aA, aB, h⟩ := h; obtain ⟨uA, uB, bA, bB, g⟩ := g; refine ⟨⟨fun t => vA t + uA t, fun t => vB t + uB t, fun t => aA t + bA t, fun t => aB t + bB t, fun t => ?_⟩, by ext <;> simp⟩); obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h t
  obtain ⟨g1, g2, g3, g4, g5, g6⟩ := g t; exact ⟨h1.fun_add g1, h2.fun_add g2, h3.fun_add g3, h4.fun_add g4, by linarith, by linarith⟩
example := samo_a 1 1 1 1 _ _ _ _ (crO one_pos one_pos zero_le_one 1 0) (crO one_pos one_pos zero_le_one 0 1)
/-- pomozno -/ theorem sa {m k kv x₀ : ℝ} (hm : 0 < m) (hk : 0 < k) (hv : 0 ≤ kv) {xA xB : ℝ → ℝ} (h : Crpalki m k kv xA xB) (h1 : deriv xA 0 = 0) (h2 : deriv xB 0 = 0) (h3 : xA 0 = x₀) (h4 : xB 0 = 0) (t : ℝ) :
    xA t = x₀ / 2 * (cos (√(k / m) * t) + cos (√((k + 2 * kv) / m) * t)) ∧ xB t = x₀ / 2 * (cos (√(k / m) * t) - cos (√((k + 2 * kv) / m) * t)) := by
  have := crF hm hk hv h h1 h2 t; rw [h3, h4] at this; constructor <;> linarith [this.1, this.2]
/-- Samo A odmaknjena za x₀, brez hitrosti: edini možni odmik črpalke A.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#odmik-a
besedilo: »$$x_A = \frac{x_0}{2}\left(\cos\omega_1t + \cos\omega_2t\right)$$« -/
theorem odmik_a (m k kv x₀ : ℝ) (hm : 0 < m) (hk : 0 < k) (hv : 0 ≤ kv) (xA xB : ℝ → ℝ) (h : Crpalki m k kv xA xB) (h1 : deriv xA 0 = 0) (h2 : deriv xB 0 = 0) (h3 : xA 0 = x₀) (h4 : xB 0 = 0) (t : ℝ) :
    xA t = x₀ / 2 * (cos (√(k / m) * t) + cos (√((k + 2 * kv) / m) * t)) := (sa hm hk hv h h1 h2 h3 h4 t).1
example := odmik_a 400 1000000 105000 1 (by norm_num) (by norm_num) (by norm_num) _ _ (crO (by norm_num) (by norm_num) (by norm_num) (1 / 2) (1 / 2)) ((crD _ _).1) ((crD _ _).2) (by norm_num) (by norm_num) 1
/-- Odmik črpalke B ob istem začetku.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#odmik-b
besedilo: »$$x_B = \frac{x_0}{2}\left(\cos\omega_1t - \cos\omega_2t\right)$$« -/
theorem odmik_b (m k kv x₀ : ℝ) (hm : 0 < m) (hk : 0 < k) (hv : 0 ≤ kv) (xA xB : ℝ → ℝ) (h : Crpalki m k kv xA xB) (h1 : deriv xA 0 = 0) (h2 : deriv xB 0 = 0) (h3 : xA 0 = x₀) (h4 : xB 0 = 0) (t : ℝ) :
    xB t = x₀ / 2 * (cos (√(k / m) * t) - cos (√((k + 2 * kv) / m) * t)) := (sa hm hk hv h h1 h2 h3 h4 t).2
example := odmik_b 400 1000000 105000 1 (by norm_num) (by norm_num) (by norm_num) _ _ (crO (by norm_num) (by norm_num) (by norm_num) (1 / 2) (1 / 2)) ((crD _ _).1) ((crD _ _).2) (by norm_num) (by norm_num) 1
/-- Vsota kosinusov kot produkt počasnega in hitrega faktorja.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#produkt
besedilo: »Po formuli za vsoto kosinusov je $x_A = x_0\cos\frac{(\omega_2 - \omega_1)t}{2}\cos\frac{(\omega_1 + \omega_2)t}{2}$« -/
theorem produkt (x₀ ω₁ ω₂ t : ℝ) : x₀ / 2 * (cos (ω₁ * t) + cos (ω₂ * t)) = x₀ * cos ((ω₂ - ω₁) * t / 2) * cos ((ω₁ + ω₂) * t / 2) := by
  rw [Real.cos_add_cos, show (ω₁ * t + ω₂ * t) / 2 = (ω₁ + ω₂) * t / 2 by ring, ← Real.cos_neg ((ω₁ * t - ω₂ * t) / 2), show -((ω₁ * t - ω₂ * t) / 2) = (ω₂ - ω₁) * t / 2 by ring]; ring
/-- pomozno -/ theorem prvaN {d : ℝ} (hd : 0 < d) : IsLeast {t : ℝ | 0 < t ∧ cos (d * t / 2) = 0} (π / d) := by
  ((refine ⟨⟨by positivity, by rw [mul_div_cancel₀ _ hd.ne', Real.cos_pi_div_two]⟩, fun t ht => ?_⟩); rw [div_le_iff₀ hd]); by_contra hc; have a : 0 < d * t := mul_pos hd ht.1; exact (Real.cos_pos_of_mem_Ioo ⟨by linarith [pi_pos], by linarith⟩).ne' ht.2
/-- Počasni faktor cos((ω₂ − ω₁)t/2) je prvič nič ob t_p = π/(ω₂ − ω₁); za ω₁ = 50, ω₂ = 55 je to π/5 ≈ 0,63.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#cas-selitve
besedilo: »t_p = \frac{\pi}{\omega_2 - \omega_1}« -/
theorem cas_selitve (ω₁ ω₂ : ℝ) (h : ω₁ < ω₂) : IsLeast {t : ℝ | 0 < t ∧ cos ((ω₂ - ω₁) * t / 2) = 0} (π / (ω₂ - ω₁)) ∧ π / (55 - 50) = π / 5 ∧ |π / 5 - 0.63| < 0.005 := by
  have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; exact ⟨prvaN (by linarith), by norm_num, by rw [abs_lt]; constructor <;> linarith⟩
example := cas_selitve 50 55 (by norm_num)

/-! ## Od poljubnega sistema do vzmeti -/
/-- pomozno -/ theorem en1 {m : ℝ} {V V' q v w : ℝ → ℝ} (hV : ∀ x, HasDerivAt V (V' x) x) (hq : ∀ t, HasDerivAt q (v t) t) (hv : ∀ t, HasDerivAt v (w t) t) (e : ∀ t, m * w t = -V' (q t)) (t : ℝ) : 1 / 2 * m * v t ^ 2 + V (q t) = 1 / 2 * m * v 0 ^ 2 + V (q 0) := by
  have d : ∀ t, HasDerivAt (fun t => 1 / 2 * m * v t ^ 2 + V (q t)) 0 t := fun t => by refine ((((hv t).fun_pow 2).const_mul (1 / 2 * m)).fun_add ((hV (q t)).comp t (hq t))).congr_deriv ?_; push_cast; linear_combination (v t) * e t
  exact is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0
/-- Zadosten pogoj za stabilnost pri gibanju m q'' = −V'(q): če ima V v q₀ strogi (lokalni) minimum, za vsak ε > 0 obstaja δ > 0, da začetni odmik in hitrost, manjša od δ, dasta odmike pod ε za vse čase t ≥ 0. Poleg tega je V'(q₀) = 0.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#stabilna-lega
besedilo: »**Definicija.** Konservativen sistem ima **ravnovesno lego** $q_0$, kjer je $V'(q_0) = 0$. Lega je **stabilna**, če majhna motnja povzroči le majhne odmike; za to zadošča, da ima potencialna energija $V$ tam strogi minimum.« -/
theorem stabilna (m q₀ r : ℝ) (hm : 0 < m) (hr : 0 < r) (V V' : ℝ → ℝ) (hV : ∀ x, HasDerivAt V (V' x) x) (hmin : ∀ x, x ≠ q₀ → |x - q₀| < r → V q₀ < V x) : V' q₀ = 0 ∧ ∀ ε > 0, ∃ δ > 0, ∀ q v w : ℝ → ℝ,
    (∀ t, HasDerivAt q (v t) t) → (∀ t, HasDerivAt v (w t) t) → (∀ t, m * w t = -V' (q t)) → |q 0 - q₀| < δ → |v 0| < δ → ∀ t ≥ 0, |q t - q₀| < ε := by
  constructor
  · refine IsLocalMin.hasDerivAt_eq_zero (f := V) ?_ (hV q₀); filter_upwards [Metric.ball_mem_nhds q₀ hr] with x hx; rcases eq_or_ne x q₀ with h | h
    (rw [h]); (exact (hmin x h (by rwa [← Real.dist_eq])).le)
  · (intro ε hε; obtain ⟨e, e0, e1, e2⟩ : ∃ e, 0 < e ∧ e ≤ ε ∧ e < r := ⟨min ε (r / 2), by positivity, min_le_left _ _, (min_le_right _ _).trans_lt (by linarith)⟩); have a1 := hmin (q₀ + e) (by linarith) (by rw [add_sub_cancel_left, abs_of_pos e0]; exact e2)
    (have a2 := hmin (q₀ - e) (by linarith) (by rw [sub_sub_cancel_left, abs_neg, abs_of_pos e0]; exact e2)); obtain ⟨c, c0, c1, c2⟩ : ∃ c, 0 < c ∧ V q₀ + c ≤ V (q₀ + e) ∧ V q₀ + c ≤ V (q₀ - e) :=
      ⟨min (V (q₀ + e) - V q₀) (V (q₀ - e) - V q₀), lt_min (by linarith) (by linarith), by linarith [min_le_left (V (q₀ + e) - V q₀) (V (q₀ - e) - V q₀)], by linarith [min_le_right (V (q₀ + e) - V q₀) (V (q₀ - e) - V q₀)]⟩
    (obtain ⟨d, d0, hd⟩ := Metric.continuousAt_iff.mp (hV q₀).continuousAt (c / 2) (by positivity)); obtain ⟨u, u0, hu⟩ : ∃ u, 0 < u ∧ 1 / 2 * m * u ^ 2 ≤ c / 2 := ⟨√(c / m), Real.sqrt_pos.mpr (by positivity), by rw [Real.sq_sqrt (by positivity)]; exact le_of_eq (by field_simp)⟩
    (refine ⟨min (min d u) e, by positivity, fun q v w hq hv E h1 h2 t ht => ?_⟩); have b1 := hd (x := q 0) (by rw [Real.dist_eq]; exact h1.trans_le ((min_le_left _ _).trans (min_le_left _ _)))
    rw [Real.dist_eq, abs_lt] at b1; have b2 : v 0 ^ 2 < u ^ 2 := sq_lt_sq' (by linarith [neg_abs_le (v 0), h2.trans_le ((min_le_left _ _).trans (min_le_right _ _))]) (by linarith [le_abs_self (v 0), h2.trans_le ((min_le_left _ _).trans (min_le_right _ _))])
    have b3 : ∀ t, V (q t) < V q₀ + c := fun t => by
      ((have := en1 hV hq hv E t; have : 0 ≤ 1 / 2 * m * v t ^ 2 := by positivity); have : 1 / 2 * m * v 0 ^ 2 < 1 / 2 * m * u ^ 2 := mul_lt_mul_of_pos_left b2 (by positivity)); linarith [b1.2]
    (by_contra hc; have hc : e ≤ |q t - q₀| := e1.trans (not_lt.mp hc)); have cq : ContinuousOn (fun t => |q t - q₀|) (Icc 0 t) := fun x _ => (((hq x).continuousAt.sub continuousAt_const).abs).continuousWithinAt
    obtain ⟨s, _, hs⟩ := intermediate_value_Icc ht cq ⟨(h1.trans_le (min_le_right _ _)).le, hc⟩; have := b3 s; rcases (abs_eq e0.le).mp hs with h | h
    (rw [show q s = q₀ + e by linarith] at this; linarith); (rw [show q s = q₀ - e by linarith] at this; linarith)
example := stabilna 1 0 1 one_pos one_pos (fun x => x ^ 2) (fun x => 2 * x) (fun x => by simpa using hasDerivAt_pow 2 x) (fun x hx _ => by have := sq_pos_of_ne_zero hx; simpa using this)
/-- Taylorjev razvoj v ravnovesju (V'(q₀) = 0): V(q₀ + u) = V(q₀) + ½V''(q₀)u² + ostanek, ostanek/u² → 0.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#taylor
besedilo: »Razvijemo $V$ v Taylorjevo vrsto. Konstanta ne vpliva na gibanje, linearni člen je v ravnovesju nič, zato je prvi pomemben člen praviloma kvadratni:« -/
theorem taylor (V V' : ℝ → ℝ) (q₀ k : ℝ) (hV : ∀ x, HasDerivAt V (V' x) x) (h0 : V' q₀ = 0) (h2 : HasDerivAt V' k q₀) : (fun u => V (q₀ + u) - (V q₀ + V' q₀ * u + 1 / 2 * k * u ^ 2)) =o[𝓝 0] (fun u => u ^ 2) ∧ ∀ u, V q₀ + V' q₀ * u + 1 / 2 * k * u ^ 2 = V q₀ + 1 / 2 * k * u ^ 2 := by
  (refine ⟨?_, fun u => by rw [h0, zero_mul, add_zero]⟩); rw [Asymptotics.isLittleO_iff]
  intro c hc; have := hasDerivAt_iff_isLittleO_nhds_zero.mp h2; rw [Asymptotics.isLittleO_iff] at this; obtain ⟨d, d0, hd⟩ := Metric.eventually_nhds_iff.mp (this hc); filter_upwards [Metric.ball_mem_nhds 0 d0] with u hu
  have D : ∀ x, HasDerivAt (fun u => V (q₀ + u) - (V q₀ + V' q₀ * u + 1 / 2 * k * u ^ 2)) (V' (q₀ + x) - V' q₀ - x * k) x := fun x => by
    have a := (hV (q₀ + x)).comp_const_add q₀ x; refine (a.fun_sub (((lk (V' q₀) x).const_add (V q₀)).fun_add (((hasDerivAt_id' x).fun_pow 2).const_mul (1 / 2 * k)))).congr_deriv ?_; push_cast; ring
  (have hu' : |u| < d := by simpa using hu); have M := (convex_uIcc (0 : ℝ) u).norm_image_sub_le_of_norm_hasDerivWithin_le (C := c * |u|) (fun x _ => (D x).hasDerivWithinAt) (fun x hx => by
    (have hx' : |x| ≤ |u| := by simpa using Set.abs_sub_left_of_mem_uIcc hx); have := hd (y := x) (by simpa using hx'.trans_lt hu')
    rw [smul_eq_mul] at this; exact this.trans (mul_le_mul_of_nonneg_left (by simpa using hx') hc.le)) left_mem_uIcc right_mem_uIcc
  simp only [add_zero, mul_zero, sub_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, sub_self] at M; rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_pow]; rw [Real.norm_eq_abs, Real.norm_eq_abs] at M; linarith
example := taylor (fun x => x ^ 2) (fun x => 2 * x) 0 2 (fun x => by simpa using hasDerivAt_pow 2 x) (by simp) (lk 2 0)
/-- Iz ohranitve energije ½m_e u'² + ½V''u² sledi (kjer u' ≠ 0) enačba harmoničnega oscilatorja m_e u'' = −V'' u.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#kineticna-energija
besedilo: »Kinetična energija ima obliko $T = \frac{1}{2}m_e\dot u^2$, kjer efektivno maso $m_e$ vzamemo v ravnovesni legi. Če je $V''(q_0) > 0$, je to harmonični oscilator s frekvenco« -/
theorem kineticna (me k u u' u'' : ℝ) (h : me * u' * u'' + k * u * u' = 0) (h0 : u' ≠ 0) (hm : 0 < me) (hk : 0 < k) : me * u'' = -k * u ∧ u'' = -(√(k / me)) ^ 2 * u := by
  ((have e : me * u'' = -k * u := mul_left_cancel₀ h0 (by linarith)); refine ⟨e, ?_⟩); rw [Real.sq_sqrt (by positivity)]; field_simp; linarith
example := kineticna 1 1 1 1 (-1) (by norm_num) one_ne_zero one_pos one_pos
/-- Frekvenca majhnih nihanj: enačba m_e u'' = −V'' u (V'' > 0) ima natanko rešitve u(0) cos ωt + u'(0)/ω sin ωt z ω = √(V''/m_e).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#frekvenca
besedilo: »$$\omega = \sqrt{\frac{V''(q_0)}{m_e}}.$$« -/
theorem frekvenca (me k : ℝ) (hm : 0 < me) (hk : 0 < k) (u : ℝ → ℝ) (ω : ℝ) (hω : ω = √(k / me)) : (∃ v w : ℝ → ℝ, ∀ t, HasDerivAt u (v t) t ∧ HasDerivAt v (w t) t ∧ me * w t = -k * u t) ↔ ∃ A B : ℝ, ∀ t, u t = A * cos (ω * t) + B * sin (ω * t) := by
  ((have w0 : 0 < ω := by rw [hω]; exact Real.sqrt_pos.mpr (by positivity)); have w2 : ω ^ 2 = k / me := by rw [hω, Real.sq_sqrt (by positivity)]); constructor
  · (rintro ⟨v, w, h⟩; refine ⟨u 0, v 0 / ω, nihE w0 (v := v) fun t => ⟨(h t).1, (h t).2.1.congr_deriv ?_⟩⟩); rw [neg_mul, w2]; field_simp; linarith [(h t).2.2]
  · (rintro ⟨A, B, h⟩; rw [show u = fun t => A * cos (ω * t) + B * sin (ω * t) from funext h]); refine ⟨_, _, fun t => ⟨((dc0 ω t).const_mul A).fun_add ((di0 ω t).const_mul B), ((((di0 ω t).const_mul ω).fun_neg.const_mul A).fun_add (((dc0 ω t).const_mul ω).const_mul B)), ?_⟩⟩
    (have e : me * ω ^ 2 = k := by rw [w2]; field_simp); linear_combination (-(A * cos (ω * t) + B * sin (ω * t))) * e
example := frekvenca 1 1 one_pos one_pos cos _ rfl
/-- Nihalo: V = mgl(1 − cos θ) ima v 0 odvod nič in drugi odvod mgl; z m_e = ml² je √(mgl/(ml²)) = √(g/l).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#nihalo
besedilo: »Pri nihalu z maso $m$ in dolžino $l$ je $V = mgl(1 - \cos\theta)$, torej $V''(0) = mgl$. Ker je $m_e = ml^2$, dobimo znani $\omega = \sqrt{g/l}$.« -/
theorem nihalo (m g l : ℝ) (hm : 0 < m) (hl : 0 < l) : deriv (fun θ => m * g * l * (1 - cos θ)) 0 = 0 ∧ deriv (deriv fun θ => m * g * l * (1 - cos θ)) 0 = m * g * l ∧ √(m * g * l / (m * l ^ 2)) = √(g / l) := by
  have h : deriv (fun θ => m * g * l * (1 - cos θ)) = fun θ => m * g * l * sin θ := funext fun x => by rw [(((Real.hasDerivAt_cos x).const_sub 1).const_mul (m * g * l)).deriv, neg_neg]
  refine ⟨by rw [h]; simp, by rw [h, ((Real.hasDerivAt_sin 0).const_mul (m * g * l)).deriv, Real.cos_zero, mul_one], by congr 1; field_simp⟩
example := nihalo 1 9.81 1 one_pos one_pos
/-- Pri amplitudi 20° je θ₀ ≈ 0,349 rad in θ₀²/16 < 0,8 %.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#amplituda-20
besedilo: »Pri amplitudi $20^\circ = 0{,}349\,\mathrm{rad}$ je to manj kot $0{,}8\,\%$.« -/
theorem amplituda20 : |20 * π / 180 - 0.349| < 0.0005 ∧ (20 * π / 180) ^ 2 / 16 < 0.008 := by have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; exact ⟨by rw [abs_lt]; constructor <;> linarith, by nlinarith⟩

/-! ## Matrike: lastni načini -/
/-- pomozno -/ theorem dpI {n : ℕ} {q v : ℝ → Fin n → ℝ} {t : ℝ} (h : HasDerivAt q (v t) t) (b : Fin n → ℝ) : HasDerivAt (fun t => b ⬝ᵥ q t) (b ⬝ᵥ v t) t := by unfold dotProduct; exact HasDerivAt.fun_sum fun i _ => ((hasDerivAt_pi.mp h) i).const_mul _
/-- pomozno -/ theorem dpp {n : ℕ} {p q u v : ℝ → Fin n → ℝ} {t : ℝ} (h : HasDerivAt p (u t) t) (g : HasDerivAt q (v t) t) : HasDerivAt (fun t => p t ⬝ᵥ q t) (u t ⬝ᵥ q t + p t ⬝ᵥ v t) t := by
  unfold dotProduct; rw [← Finset.sum_add_distrib]; exact HasDerivAt.fun_sum fun i _ => ((hasDerivAt_pi.mp h) i).fun_mul ((hasDerivAt_pi.mp g) i)
/-- pomozno -/ theorem dmv {n : ℕ} {q v : ℝ → Fin n → ℝ} {t : ℝ} (h : HasDerivAt q (v t) t) (K : Matrix (Fin n) (Fin n) ℝ) : HasDerivAt (fun t => K *ᵥ q t) (K *ᵥ v t) t := hasDerivAt_pi.mpr fun i => dpI h (K i)
/-- pomozno -/ theorem sim {n : ℕ} {K : Matrix (Fin n) (Fin n) ℝ} (hK : Kᵀ = K) (x y : Fin n → ℝ) : x ⬝ᵥ K *ᵥ y = y ⬝ᵥ K *ᵥ x := by rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hK, dotProduct_comm]
/-- Energiji T = ½ q'ᵀMq' in V = ½ qᵀKq (M, K simetrični): vzdolž vsake rešitve gibalne enačbe je vsota T + V stalna.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#energiji
besedilo: »$$T = \tfrac{1}{2}\dot{\mathbf q}^{\mathsf T}\mathbf M\dot{\mathbf q}, \qquad V = \tfrac{1}{2}\mathbf q^{\mathsf T}\mathbf K\mathbf q.$$« -/
theorem energiji {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hM : Mᵀ = M) (hK : Kᵀ = K) (q v w : ℝ → Fin n → ℝ) (h : ∀ t, HasDerivAt q (v t) t ∧ HasDerivAt v (w t) t ∧ M *ᵥ w t + K *ᵥ q t = 0) (T V : ℝ → ℝ)
    (hT : ∀ t, T t = 1 / 2 * (v t ⬝ᵥ M *ᵥ v t)) (hV : ∀ t, V t = 1 / 2 * (q t ⬝ᵥ K *ᵥ q t)) (t : ℝ) : T t + V t = T 0 + V 0 := by
  have d : ∀ t, HasDerivAt (fun t => T t + V t) 0 t := fun t => by
    (obtain ⟨h1, h2, h3⟩ := h t; have a := (dpp (v := fun t => M *ᵥ w t) h2 (dmv h2 M)).const_mul (1 / 2)); have b := (dpp (v := fun t => K *ᵥ v t) h1 (dmv h1 K)).const_mul (1 / 2)
    (rw [show (fun t => T t + V t) = fun t => 1 / 2 * (v t ⬝ᵥ M *ᵥ v t) + 1 / 2 * (q t ⬝ᵥ K *ᵥ q t) from funext fun t => by rw [hT, hV]]); refine (a.fun_add b).congr_deriv ?_
    (rw [sim hM (w t) (v t), sim hK (q t) (v t)]; have : v t ⬝ᵥ (M *ᵥ w t + K *ᵥ q t) = 0 := by rw [h3, dotProduct_zero]); rw [dotProduct_add] at this; linarith
  exact is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0
example := energiji (n := 1) 1 1 (by simp) (by simp) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun t => ⟨hasDerivAt_const _ _, hasDerivAt_const _ _, by simp⟩) _ _ (fun _ => rfl) fun _ => rfl
/-- Diagonalna masna matrika s pozitivnimi masami je simetrična in pozitivno definitna: aᵀMa > 0 za vsak a ≠ 0.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#masna-definitna
besedilo: »$\mathbf M$ je pozitivno definitna: $\mathbf a^{\mathsf T}\mathbf M\mathbf a > 0$ za vsak realen $\mathbf a \neq \mathbf 0$, saj ima vsako gibanje pozitivno kinetično energijo. Gibalne enačbe so« -/
theorem masna {n : ℕ} (m : Fin n → ℝ) (hm : ∀ i, 0 < m i) : (diagonal m)ᵀ = diagonal m ∧ ∀ a : Fin n → ℝ, a ≠ 0 → 0 < a ⬝ᵥ diagonal m *ᵥ a := by
  ((refine ⟨diagonal_transpose m, fun a ha => ?_⟩); obtain ⟨i, hi⟩ := Function.ne_iff.mp ha); simp only [dotProduct, mulVec_diagonal]; refine Finset.sum_pos' (fun j _ => ?_) ⟨i, Finset.mem_univ _, ?_⟩
  (have := mul_nonneg (hm j).le (sq_nonneg (a j)); nlinarith); (have := mul_pos (hm i) (sq_pos_of_ne_zero hi); nlinarith)
example := (masna (n := 1) 1 fun _ => one_pos).2 1 one_ne_zero
/-- Sile iz potencialne energije: odvod V = ½ qᵀKq v smeri h je hᵀKq, zato ima M q'' = −∇V obliko M q'' + K q = 0.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#gibalne-enacbe
besedilo: »\mathbf M\ddot{\mathbf q} + \mathbf K\mathbf q = \mathbf 0« -/
theorem gibalne {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hK : Kᵀ = K) (q w g : Fin n → ℝ) (hg : ∀ h : Fin n → ℝ, HasDerivAt (fun e : ℝ => 1 / 2 * ((q + e • h) ⬝ᵥ K *ᵥ (q + e • h))) (h ⬝ᵥ g) 0) : g = K *ᵥ q ∧ (M *ᵥ w = -g ↔ M *ᵥ w + K *ᵥ q = 0) := by
  have e : g = K *ᵥ q := by
    (refine dotProduct_eq _ _ fun h => ?_); have l : HasDerivAt (fun e : ℝ => q + e • h) h 0 := by simpa using ((hasDerivAt_id (0 : ℝ)).smul_const h).const_add q
    ((have := ((dpp (u := fun _ => h) (v := fun _ => K *ᵥ h) l (dmv (v := fun _ => h) l K)).const_mul (1 / 2)).unique (hg h)); simp only [zero_smul, add_zero] at this); rw [sim hK q h] at this; rw [dotProduct_comm g, dotProduct_comm _ h]; linarith
  exact ⟨e, by rw [e, eq_neg_iff_add_eq_zero]⟩
example := gibalne (n := 1) 1 0 (by simp) 0 0 0 (fun h => by simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ))
/-- Črpalki, prva vrstica: M = diag(m, m).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#matrika-m
besedilo: »$$\mathbf M = \begin{pmatrix} m & 0 \\ 0 & m \end{pmatrix}$$« -/
theorem crp_M (m a b : ℝ) : (!![m, 0; 0, m]) *ᵥ ![a, b] = ![m * a, m * b] ∧ 1 / 2 * (![a, b] ⬝ᵥ (!![m, 0; 0, m]) *ᵥ ![a, b]) = 1 / 2 * m * a ^ 2 + 1 / 2 * m * b ^ 2 := by
  constructor; (ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]); (simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]; ring)
/-- Črpalki: M q'' + K q = 0 s to matriko K sta natanko Newtonovi enačbi.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#matrika-k
besedilo: »$$\mathbf K = \begin{pmatrix} k + k_v & -k_v \\ -k_v & k + k_v \end{pmatrix}$$« -/
theorem crp_K (m k kv xA xB a b : ℝ) : (!![m, 0; 0, m]) *ᵥ ![a, b] + (!![k + kv, -kv; -kv, k + kv]) *ᵥ ![xA, xB] = 0 ↔ m * a = -k * xA - kv * (xA - xB) ∧ m * b = -k * xB - kv * (xB - xA) := by
  rw [funext_iff, Fin.forall_fin_two]; simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_two, Pi.add_apply, Pi.zero_apply]; simp; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
/-- pomozno -/ theorem cosV {n : ℕ} (a : Fin n → ℝ) (ω φ t : ℝ) : HasDerivAt (fun t => cos (ω * t + φ) • a) (-(ω * sin (ω * t + φ)) • a) t ∧ HasDerivAt (fun t => -(ω * sin (ω * t + φ)) • a) (-ω ^ 2 • cos (ω * t + φ) • a) t := by
  refine ⟨(dc ω φ t).smul_const a, ((((di ω φ t).const_mul ω).fun_neg).smul_const a).congr_deriv ?_⟩; rw [smul_smul]; congr 1; ring
/-- Nastavek q = a cos(ωt + φ) da q'' = −ω² q.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#nastavek
besedilo: »Nastavek dvakrat odvajamo, $\ddot{\mathbf q} = -\omega^2\mathbf q$, in vstavimo v gibalno enačbo:« -/
theorem nastavek {n : ℕ} (a : Fin n → ℝ) (ω φ : ℝ) (q : ℝ → Fin n → ℝ) (hq : q = fun t => cos (ω * t + φ) • a) (t : ℝ) : deriv (deriv q) t = -ω ^ 2 • q t := by
  (have h : deriv q = fun t => -(ω * sin (ω * t + φ)) • a := by rw [hq]; exact funext fun t => (cosV a ω φ t).1.deriv); rw [h, (cosV a ω φ t).2.deriv, hq]
example := nastavek (n := 1) 1 2 0 _ rfl 1
/-- pomozno -/ theorem mvs {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (c : ℝ) (a : Fin n → ℝ) : (K - c • M) *ᵥ a = K *ᵥ a - c • M *ᵥ a := by rw [Matrix.sub_mulVec, Matrix.smul_mulVec]
/-- Nihanje a cos(ωt + φ), ω ≠ 0, reši M q'' + K q = 0 natanko tedaj, ko je (K − ω²M) a = 0.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#lastna-enacba
besedilo: »$$(\mathbf K - \omega^2\mathbf M)\,\mathbf a = \mathbf 0.$$« -/
theorem lastna {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (a : Fin n → ℝ) (ω φ : ℝ) (hω : ω ≠ 0) : Gibanje M K (fun _ => 0) (fun t => cos (ω * t + φ) • a) ↔ (K - ω ^ 2 • M) *ᵥ a = 0 := by
  rw [mvs]; constructor
  · rintro ⟨v, w, h⟩; obtain ⟨_, _, h3⟩ := h (-φ / ω); have ev : v = fun t => -(ω * sin (ω * t + φ)) • a := funext fun t => (h t).1.unique (cosV a ω φ t).1
    (have ew : w (-φ / ω) = -ω ^ 2 • cos (ω * (-φ / ω) + φ) • a := by have := (h (-φ / ω)).2.1; rw [ev] at this; exact this.unique (cosV a ω φ _).2); rw [ew, show ω * (-φ / ω) + φ = 0 by field_simp; ring, Real.cos_zero, one_smul, Matrix.mulVec_smul, neg_smul] at h3
    (beta_reduce at h3; rw [show ω * (-φ / ω) + φ = 0 by field_simp; ring, Real.cos_zero, one_smul] at h3); rw [← h3]; abel
  · (intro h; refine ⟨_, _, fun t => ⟨(cosV a ω φ t).1, (cosV a ω φ t).2, ?_⟩⟩); beta_reduce
    rw [Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_smul, sub_eq_zero.mp h, smul_smul, smul_smul, ← add_smul]; rw [show -ω ^ 2 * cos (ω * t + φ) + cos (ω * t + φ) * ω ^ 2 = 0 by ring, zero_smul]
example := lastna (n := 1) 1 1 1 1 0 one_ne_zero
/-- Neničelna oblika obstaja natanko tedaj, ko je det(K − ω²M) = 0.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#frekvencna-enacba
besedilo: »\det(\mathbf K - \omega^2\mathbf M) = 0« -/
theorem frekvencna {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (ω : ℝ) : (∃ a, Oblika M K (ω ^ 2) a) ↔ (K - ω ^ 2 • M).det = 0 := by rw [← Matrix.exists_mulVec_eq_zero_iff]; simp only [Oblika, mvs, sub_eq_zero]
/-- det(K − λM) je pri obrnljivi M (torej tudi pri pozitivno definitni) polinom v λ natanko stopnje n.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#stopnja-polinoma
besedilo: »polinom stopnje $n$ za $\lambda = \omega^2$« -/
theorem stopnja {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hM : M.det ≠ 0) : ∃ p : Polynomial ℝ, p.natDegree = n ∧ ∀ c : ℝ, p.eval c = (K - c • M).det := by
  refine ⟨Polynomial.C ((-1) ^ n * M.det) * (M⁻¹ * K).charpoly, ?_, fun c => ?_⟩
  · rw [Polynomial.natDegree_C_mul (mul_ne_zero (by simp) hM), Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin]
  · rw [Polynomial.eval_mul, Polynomial.eval_C, Matrix.eval_charpoly]; have e : K - c • M = -(M * (Matrix.scalar (Fin n) c - M⁻¹ * K)) := by
      rw [Matrix.mul_sub, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hM), Matrix.one_mul, neg_sub]; congr 1; ext i j; simp [Matrix.scalar_apply, mul_comm]
    rw [e, Matrix.det_neg, Matrix.det_mul, Fintype.card_fin]; ring
example := stopnja (n := 1) 1 0 (by simp)
/-- pomozno -/ theorem cre {n : ℕ} {K : Matrix (Fin n) (Fin n) ℝ} (hK : Kᵀ = K) (a : Fin n → ℂ) : star a ⬝ᵥ (K.map Complex.ofReal) *ᵥ a = (((fun i => (a i).re) ⬝ᵥ K *ᵥ (fun i => (a i).re) + (fun i => (a i).im) ⬝ᵥ K *ᵥ (fun i => (a i).im) : ℝ) : ℂ) := by
  (have s := sim hK (fun i => (a i).re) (fun i => (a i).im)); apply Complex.ext
  · simp only [Complex.ofReal_re, dotProduct, Matrix.mulVec, Matrix.map_apply, Complex.re_sum, Pi.star_apply, Complex.mul_re, Complex.im_sum, Complex.mul_im, Complex.ofReal_im, Complex.star_def, Complex.conj_re, Complex.conj_im, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by simp only [zero_mul, sub_zero, add_zero]; ring
  · simp only [dotProduct, Matrix.mulVec] at s; simp only [Complex.ofReal_im, dotProduct, Matrix.mulVec, Matrix.map_apply, Complex.im_sum, Pi.star_apply, Complex.mul_re, Complex.re_sum, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.star_def, Complex.conj_re, Complex.conj_im,
      zero_mul, sub_zero, add_zero, Finset.sum_add_distrib, neg_mul, Finset.sum_neg_distrib]
    linarith
/-- pomozno -/ theorem mpos {n : ℕ} {M : Matrix (Fin n) (Fin n) ℝ} (hM : Mᵀ = M) (hp : ∀ a : Fin n → ℝ, a ≠ 0 → 0 < a ⬝ᵥ M *ᵥ a) {a : Fin n → ℂ} (ha : a ≠ 0) : ∃ r > (0 : ℝ), star a ⬝ᵥ (M.map Complex.ofReal) *ᵥ a = r := by
  have p : ∀ x : Fin n → ℝ, 0 ≤ x ⬝ᵥ M *ᵥ x := fun x => by
    by_cases h : x = 0; (rw [h, zero_dotProduct]); (exact (hp x h).le)
  refine ⟨_, ?_, cre hM a⟩; by_cases h : (fun i => (a i).re) = 0
  ((have : (fun i => (a i).im) ≠ 0 := fun g => ha (funext fun i => Complex.ext (congrFun h i) (congrFun g i))); exact add_pos_of_nonneg_of_pos (p _) (hp _ this)); (exact add_pos_of_pos_of_nonneg (hp _ h) (p _))
/-- Množenje K a = λ M a z a* (λ in a morda kompleksna) da λ · a*Ma = a*Ka.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#dokaz-1-zacetek
besedilo: »Naj bo $\mathbf K\mathbf a = \lambda\mathbf M\mathbf a$, kjer sta $\lambda$ in $\mathbf a$ morda kompleksna. Pomnožimo z leve z $\mathbf a^*$ (konjugirano in transponirano)« -/
theorem dokaz1a {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (c : ℂ) (a : Fin n → ℂ) (h : (K.map Complex.ofReal) *ᵥ a = c • (M.map Complex.ofReal) *ᵥ a) : star a ⬝ᵥ (K.map Complex.ofReal) *ᵥ a = c * (star a ⬝ᵥ (M.map Complex.ofReal) *ᵥ a) := by rw [h, dotProduct_smul, smul_eq_mul]
example := dokaz1a (n := 1) 1 1 1 1 (by simp)
/-- Lastna vrednost kot kvocient a*Ka/a*Ma.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#kvocient
besedilo: »$$\lambda = \frac{\mathbf a^*\mathbf K\mathbf a}{\mathbf a^*\mathbf M\mathbf a}.$$« -/
theorem dokaz1b {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hM : Mᵀ = M) (hp : ∀ a : Fin n → ℝ, a ≠ 0 → 0 < a ⬝ᵥ M *ᵥ a) (c : ℂ) (a : Fin n → ℂ) (ha : a ≠ 0)
    (h : (K.map Complex.ofReal) *ᵥ a = c • (M.map Complex.ofReal) *ᵥ a) : c = (star a ⬝ᵥ (K.map Complex.ofReal) *ᵥ a) / (star a ⬝ᵥ (M.map Complex.ofReal) *ᵥ a) := by
  obtain ⟨r, r0, e⟩ := mpos hM hp ha; rw [dokaz1a M K c a h, mul_div_cancel_right₀]; rw [e]; exact_mod_cast r0.ne'
/-- pomozno -/ theorem e1p : ∀ a : Fin 1 → ℝ, a ≠ 0 → 0 < a ⬝ᵥ (1 : Matrix (Fin 1) (Fin 1) ℝ) *ᵥ a := fun a h => by (have : a 0 ≠ 0 := fun e => h (funext fun i => by rw [Subsingleton.elim i 0, e]; rfl)); simp only [one_mulVec, dotProduct, Fin.sum_univ_one]; exact mul_self_pos.mpr this
example := dokaz1b (n := 1) 1 1 (by simp) e1p 1 1 one_ne_zero (by simp)
/-- pomozno -/ theorem real1 {n : ℕ} {M K : Matrix (Fin n) (Fin n) ℝ} (hM : Mᵀ = M) (hK : Kᵀ = K) (hp : ∀ a : Fin n → ℝ, a ≠ 0 → 0 < a ⬝ᵥ M *ᵥ a) {c : ℂ} {a : Fin n → ℂ} (ha : a ≠ 0) (h : (K.map Complex.ofReal) *ᵥ a = c • (M.map Complex.ofReal) *ᵥ a) : c.im = 0 ∧ ∃ b, Oblika M K c.re b := by
  (obtain ⟨r, r0, e⟩ := mpos hM hp ha; have k := dokaz1b M K hM hp c a ha h; rw [e, cre hK, ← Complex.ofReal_div] at k; have ci : c.im = 0 := by rw [k, Complex.ofReal_im]); have cc : c = (c.re : ℂ) := Complex.ext rfl (by rw [ci, Complex.ofReal_im])
  (refine ⟨ci, ?_⟩; have hh := fun i => congrFun h i); rw [cc] at hh
  (have h1 : K *ᵥ (fun i => (a i).re) = c.re • M *ᵥ (fun i => (a i).re) := funext fun i => by have := congrArg Complex.re (hh i); simpa [Matrix.mulVec, dotProduct, Complex.mul_re] using this); have h2 : K *ᵥ (fun i => (a i).im) = c.re • M *ᵥ (fun i => (a i).im) := funext fun i => by
    have := congrArg Complex.im (hh i); simpa [Matrix.mulVec, dotProduct, Complex.mul_im] using this
  (by_cases g : (fun i => (a i).re) = 0); (exact ⟨_, fun g' => ha (funext fun i => Complex.ext (congrFun g i) (congrFun g' i)), h2⟩); (exact ⟨_, g, h1⟩)
/-- pomozno -/ theorem nn {n : ℕ} {M K : Matrix (Fin n) (Fin n) ℝ} (hp : ∀ a : Fin n → ℝ, a ≠ 0 → 0 < a ⬝ᵥ M *ᵥ a) (h0 : ∀ a : Fin n → ℝ, 0 ≤ a ⬝ᵥ K *ᵥ a) {c : ℝ} {a : Fin n → ℝ} (h : Oblika M K c a) : 0 ≤ c := by
  have := h0 a; rw [h.2, dotProduct_smul, smul_eq_mul] at this; exact nonneg_of_mul_nonneg_left this (hp a h.1)
/-- Izrek, točka 1: M simetrična in pozitivno definitna, K simetrična. Vsaka (tudi kompleksna) lastna vrednost je realna; če je aᵀKa ≥ 0 za vsak realen a, je tudi nenegativna.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#izrek-realne
besedilo: »vse lastne vrednosti $\lambda$ so realne; če je $\mathbf a^{\mathsf T}\mathbf K\mathbf a \ge 0$ za vsak realen $\mathbf a$, so tudi nenegativne;« -/
theorem izrek1 {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hM : Mᵀ = M) (hK : Kᵀ = K) (hp : ∀ a : Fin n → ℝ, a ≠ 0 → 0 < a ⬝ᵥ M *ᵥ a) (c : ℂ) (a : Fin n → ℂ) (ha : a ≠ 0)
    (h : (K.map Complex.ofReal) *ᵥ a = c • (M.map Complex.ofReal) *ᵥ a) : c.im = 0 ∧ ((∀ a : Fin n → ℝ, 0 ≤ a ⬝ᵥ K *ᵥ a) → 0 ≤ c.re) := by
  obtain ⟨h1, b, h2⟩ := real1 hM hK hp ha h; exact ⟨h1, fun h0 => nn hp h0 h2⟩
example := (izrek1 (n := 1) 1 1 (by simp) (by simp) e1p 1 1 one_ne_zero (by simp)).2 fun a => by simp only [one_mulVec, dotProduct, Fin.sum_univ_one]; exact mul_self_nonneg _
/-- Dokaz točke 1: a*Ka in a*Ma sta realna, a*Ma > 0; zato je λ realna in obstaja realna oblika.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#dokaz-1-realni
besedilo: »Pri realnih simetričnih matrikah sta števec in imenovalec realna, imenovalec je pozitiven. Zato je $\lambda$ realna in smemo izbrati realen $\mathbf a$.« -/
theorem dokaz1c {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hM : Mᵀ = M) (hK : Kᵀ = K) (hp : ∀ a : Fin n → ℝ, a ≠ 0 → 0 < a ⬝ᵥ M *ᵥ a) (c : ℂ) (a : Fin n → ℂ) (ha : a ≠ 0)
    (h : (K.map Complex.ofReal) *ᵥ a = c • (M.map Complex.ofReal) *ᵥ a) : (star a ⬝ᵥ (K.map Complex.ofReal) *ᵥ a).im = 0 ∧ (star a ⬝ᵥ (M.map Complex.ofReal) *ᵥ a).im = 0 ∧ 0 < (star a ⬝ᵥ (M.map Complex.ofReal) *ᵥ a).re ∧
    c.im = 0 ∧ ∃ b : Fin n → ℝ, b ≠ 0 ∧ K *ᵥ b = c.re • M *ᵥ b := by
  obtain ⟨r, r0, e⟩ := mpos hM hp ha; obtain ⟨h1, h2⟩ := real1 hM hK hp ha h; exact ⟨by rw [cre hK, Complex.ofReal_im], by rw [e, Complex.ofReal_im], by rw [e, Complex.ofReal_re]; exact r0, h1, h2⟩
example := dokaz1c (n := 1) 1 1 (by simp) (by simp) e1p 1 1 one_ne_zero (by simp)
/-- pomozno -/ theorem ort {n : ℕ} {M K : Matrix (Fin n) (Fin n) ℝ} (hM : Mᵀ = M) (hK : Kᵀ = K) {cr cs : ℝ} {ar as : Fin n → ℝ} (h1 : K *ᵥ ar = cr • M *ᵥ ar) (h2 : K *ᵥ as = cs • M *ᵥ as) : (cr - cs) * (ar ⬝ᵥ M *ᵥ as) = 0 := by
  have a := congrArg (as ⬝ᵥ ·) h1; have b := congrArg (ar ⬝ᵥ ·) h2; simp only [dotProduct_smul, smul_eq_mul] at a b; rw [sim hK as ar, sim hM as ar] at a; linarith
/-- Izrek, točka 2: obliki z različnima lastnima vrednostma sta ortogonalni glede na maso.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#izrek-ortogonalnost
besedilo: »\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s = 0« -/
theorem izrek2 {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hM : Mᵀ = M) (hK : Kᵀ = K) (cr cs : ℝ) (ar as : Fin n → ℝ) (h1 : Oblika M K cr ar) (h2 : Oblika M K cs as) (h : cr ≠ cs) : ar ⬝ᵥ M *ᵥ as = 0 := (mul_eq_zero.mp (ort hM hK h1.2 h2.2)).resolve_left (sub_ne_zero.mpr h)
/-- pomozno -/ theorem dgo (i : Fin 2) : Oblika 1 (diagonal ![(1 : ℝ), 2]) ((![1, 2] : Fin 2 → ℝ) i) (Pi.single i 1) := by (refine ⟨fun h => by simpa using congrFun h i, ?_⟩); ext j; rw [mulVec_diagonal, one_mulVec, Pi.smul_apply, smul_eq_mul]; fin_cases i <;> fin_cases j <;> simp
example := izrek2 (n := 2) 1 (diagonal fun i => (![1, 2] : Fin 2 → ℝ) i) (by simp) (by simp) 1 2 (Pi.single 0 1) (Pi.single 1 1) (dgo 0) (dgo 1) (by norm_num)
/-- Dokaz točke 2: leva stran obeh produktov je enaka, odštejemo.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#dokaz-2
besedilo: »Zaradi simetrije sta levi strani enaki, prav tako $\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r = \mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s$. Odštejemo in ostane $(\lambda_r - \lambda_s)\,\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_s = 0$. Ker je $\lambda_r \neq \lambda_s$, je drugi faktor nič.« -/
theorem dokaz2 {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hM : Mᵀ = M) (hK : Kᵀ = K) (cr cs : ℝ) (ar as : Fin n → ℝ) (h1 : K *ᵥ ar = cr • M *ᵥ ar) (h2 : K *ᵥ as = cs • M *ᵥ as) :
    as ⬝ᵥ K *ᵥ ar = ar ⬝ᵥ K *ᵥ as ∧ as ⬝ᵥ M *ᵥ ar = ar ⬝ᵥ M *ᵥ as ∧ (cr - cs) * (ar ⬝ᵥ M *ᵥ as) = 0 ∧ (cr ≠ cs → ar ⬝ᵥ M *ᵥ as = 0) :=
  ⟨sim hK _ _, sim hM _ _, ort hM hK h1 h2, fun h => (mul_eq_zero.mp (ort hM hK h1 h2)).resolve_left (sub_ne_zero.mpr h)⟩
example := (dokaz2 (n := 2) 1 (diagonal fun i => (![1, 2] : Fin 2 → ℝ) i) (by simp) (by simp) 1 2 (Pi.single 0 1) (Pi.single 1 1) ((dgo 0).2) ((dgo 1).2)).2.2.2 (by norm_num)
/-- pomozno -/ theorem chol {n : ℕ} {M : Matrix (Fin n) (Fin n) ℝ} (hM : Mᵀ = M) (hp : ∀ a : Fin n → ℝ, a ≠ 0 → 0 < a ⬝ᵥ M *ᵥ a) : ∃ L : Matrix (Fin n) (Fin n) ℝ, (∀ i j, i < j → L i j = 0) ∧ IsUnit L.det ∧ M = L * Lᵀ := by
  (have P : M.PosDef := Matrix.PosDef.of_dotProduct_mulVec_pos (by rw [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial]; exact hM) fun x hx => by simpa using hp x hx); have D : (LDL.diag P).PosDef := by
    rw [LDL.diag_eq_lowerInv_conj]; exact P.mul_mul_conjTranspose_same (Matrix.vecMul_injective_of_isUnit (isUnit_of_invertible _))
  (have d0 : ∀ i, 0 < LDL.diagEntries P i := fun i => by simpa [LDL.diag] using D.diag_pos (i := i)); have hL : M = LDL.lower P * diagonal (fun i => √(LDL.diagEntries P i)) * (LDL.lower P * diagonal (fun i => √(LDL.diagEntries P i)))ᵀ := by
    conv_lhs => rw [← LDL.lower_conj_diag P]
    rw [Matrix.transpose_mul, diagonal_transpose, Matrix.conjTranspose_eq_transpose_of_trivial, Matrix.mul_assoc, Matrix.mul_assoc, ← Matrix.mul_assoc (diagonal _) (diagonal _), diagonal_mul_diagonal]; simp only [Real.mul_self_sqrt (d0 _).le]; rfl
  refine ⟨_, fun i j hij => ?_, ?_, hL⟩
  (rw [Matrix.mul_diagonal, LDL.isLowerTriangular_lower P (by simpa using hij), zero_mul]); ((have h := congrArg Matrix.det hL; rw [Matrix.det_mul, Matrix.det_transpose] at h; refine isUnit_iff_ne_zero.mpr fun e => P.det_pos.ne' ?_); rw [h, e, zero_mul])
/-- Dokaz točke 3: M = LLᵀ (Cholesky, L spodnje trikotna in obrnljiva); z b = Lᵀa je K a = λ M a isto kot L⁻¹KL⁻ᵀ b = λ b s simetrično matriko; ta ima ortonormirano bazo lastnih vektorjev, od tod n linearno neodvisnih, glede na maso ortonormiranih oblik.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#dokaz-3
besedilo: »$\mathbf M$ razcepimo po Choleskem, $\mathbf M = \mathbf L\mathbf L^{\mathsf T}$. S spremenljivko $\mathbf b = \mathbf L^{\mathsf T}\mathbf a$ dobimo običajen problem $\mathbf L^{-1}\mathbf K\mathbf L^{-\mathsf T}\mathbf b = \lambda\mathbf b$ s simetrično matriko, ta pa ima ortogonalno bazo lastnih vektorjev« -/
theorem dokaz3 {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hM : Mᵀ = M) (hK : Kᵀ = K) (hp : ∀ a : Fin n → ℝ, a ≠ 0 → 0 < a ⬝ᵥ M *ᵥ a) : ∃ L : Matrix (Fin n) (Fin n) ℝ, (∀ i j, i < j → L i j = 0) ∧ IsUnit L.det ∧ M = L * Lᵀ ∧ (L⁻¹ * K * (L⁻¹)ᵀ)ᵀ = L⁻¹ * K * (L⁻¹)ᵀ ∧
    (∀ (c : ℝ) (a b : Fin n → ℝ), b = Lᵀ *ᵥ a → (K *ᵥ a = c • M *ᵥ a ↔ (L⁻¹ * K * (L⁻¹)ᵀ) *ᵥ b = c • b)) ∧
    ∃ (c : Fin n → ℝ) (a : Fin n → Fin n → ℝ), LinearIndependent ℝ a ∧ (∀ r, Oblika M K (c r) (a r)) ∧ ∀ r s, a r ⬝ᵥ M *ᵥ a s = if r = s then 1 else 0 := by
  (obtain ⟨L, h1, h2, h3⟩ := chol hM hp; have sS : (L⁻¹ * K * (L⁻¹)ᵀ)ᵀ = L⁻¹ * K * (L⁻¹)ᵀ := by rw [Matrix.transpose_mul, Matrix.transpose_mul, hK, Matrix.transpose_transpose, Matrix.mul_assoc]); have hT : IsUnit Lᵀ.det := by rwa [Matrix.det_transpose]
  have k : ∀ (c : ℝ) (a b : Fin n → ℝ), b = Lᵀ *ᵥ a → (K *ᵥ a = c • M *ᵥ a ↔ (L⁻¹ * K * (L⁻¹)ᵀ) *ᵥ b = c • b) := fun c a b hb => by
    (have e : (L⁻¹ * K * (L⁻¹)ᵀ) *ᵥ b = L⁻¹ *ᵥ (K *ᵥ a) := by rw [hb, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, Matrix.mul_assoc, ← Matrix.transpose_mul, Matrix.mul_nonsing_inv _ h2, Matrix.transpose_one, Matrix.mul_one]); have e2 : c • b = L⁻¹ *ᵥ (c • M *ᵥ a) := by
      rw [Matrix.mulVec_smul, Matrix.mulVec_mulVec, h3, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ h2, Matrix.one_mul, hb]
    rw [e, e2]; exact ⟨fun h => by rw [h], fun h => by have := congrArg (L *ᵥ ·) h; simpa only [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv_cancel_left _ _ h2, Matrix.mulVec_smul, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv _ h2, Matrix.one_mul] using this⟩
  refine ⟨L, h1, h2, h3, sS, k, ?_⟩; have H : (L⁻¹ * K * (L⁻¹)ᵀ).IsHermitian := by rw [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial]; exact sS
  have bb : ∀ r, Lᵀ *ᵥ ((Lᵀ)⁻¹ *ᵥ ⇑(H.eigenvectorBasis r)) = ⇑(H.eigenvectorBasis r) := fun r => by rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hT, Matrix.one_mulVec]
  have on : ∀ r s, ((Lᵀ)⁻¹ *ᵥ ⇑(H.eigenvectorBasis r)) ⬝ᵥ M *ᵥ ((Lᵀ)⁻¹ *ᵥ ⇑(H.eigenvectorBasis s)) = if r = s then 1 else 0 := fun r s => by
    rw [h3, ← Matrix.mulVec_mulVec, bb s, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, bb r]; have := orthonormal_iff_ite.mp H.eigenvectorBasis.orthonormal r s; rw [← this, EuclideanSpace.inner_eq_star_dotProduct, star_trivial, dotProduct_comm]
  refine ⟨H.eigenvalues, fun r => (Lᵀ)⁻¹ *ᵥ ⇑(H.eigenvectorBasis r), ?_, fun r => ⟨fun h => ?_, ?_⟩, on⟩
  · (rw [Fintype.linearIndependent_iff]; intro g hg s; have := congrArg (fun x => x ⬝ᵥ M *ᵥ ((Lᵀ)⁻¹ *ᵥ ⇑(H.eigenvectorBasis s))) hg); simp only [sum_dotProduct, smul_dotProduct, on, smul_eq_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, zero_dotProduct, ite_true] at this
    exact this
  (have := on r r; beta_reduce at h; rw [h] at this; simp at this); (rw [k _ _ _ (bb r).symm]; exact H.mulVec_eigenvectorBasis r)
example := dokaz3 (n := 1) 1 1 (by simp) (by simp) e1p
/-- pomozno -/ theorem proj {n : ℕ} {M : Matrix (Fin n) (Fin n) ℝ} {ι : Type*} [Fintype ι] (a : ι → Fin n → ℝ) (h0 : ∀ r, a r ⬝ᵥ M *ᵥ a r ≠ 0) (ho : ∀ r s, r ≠ s → a s ⬝ᵥ M *ᵥ a r = 0) (g : ι → ℝ) (q : Fin n → ℝ) (hq : q = ∑ r, g r • a r) (s : ι) : g s = (a s ⬝ᵥ M *ᵥ q) / (a s ⬝ᵥ M *ᵥ a s) := by
  classical
  rw [eq_div_iff (h0 s), hq, Matrix.mulVec_sum, dotProduct_sum]; rw [Finset.sum_eq_single s (fun r _ hr => by rw [Matrix.mulVec_smul, dotProduct_smul, ho r s hr, smul_zero]) (fun h => absurd (Finset.mem_univ s) h), Matrix.mulVec_smul, dotProduct_smul, smul_eq_mul]
/-- Poljubno gibanje razstavimo: n oblik, paroma ortogonalnih glede na maso (a_rᵀMa_r ≠ 0), da q = Σ η_r a_r z natanko določenimi η_r = a_rᵀMq/(a_rᵀMa_r).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#razstavljanje
besedilo: »Zapišemo $\mathbf q(t) = \sum_r \eta_r(t)\,\mathbf a_r$« -/
theorem razstavi {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) (a : Fin n → Fin n → ℝ) (h0 : ∀ r, a r ⬝ᵥ M *ᵥ a r ≠ 0) (ho : ∀ r s, r ≠ s → a s ⬝ᵥ M *ᵥ a r = 0) (q : Fin n → ℝ) (g : Fin n → ℝ) : q = ∑ r, g r • a r ↔ ∀ r, g r = (a r ⬝ᵥ M *ᵥ q) / (a r ⬝ᵥ M *ᵥ a r) := by
  (have li : LinearIndependent ℝ a := by rw [Fintype.linearIndependent_iff]; intro g hg s; rw [proj a h0 ho g 0 hg.symm s, Matrix.mulVec_zero, dotProduct_zero, zero_div]); refine ⟨fun h => proj a h0 ho g q h, fun h => ?_⟩
  (have sp := li.span_eq_top_of_card_eq_finrank' (by simp)); have : q ∈ Submodule.span ℝ (Set.range a) := by rw [sp]; trivial
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp this; have := proj a h0 ho c q hc.symm; rw [show g = c from funext fun r => by rw [h, this], hc]
example := razstavi (n := 1) 1 (fun _ => 1) (fun _ => (e1p 1 one_ne_zero).ne') (fun r s h => absurd (Subsingleton.elim r s) h) 1 1
/-- pomozno -/ theorem nor {n : ℕ} {M K : Matrix (Fin n) (Fin n) ℝ} (hM : Mᵀ = M) (hK : Kᵀ = K) {c : ℝ} {a : Fin n → ℝ} (h : K *ᵥ a = c • M *ᵥ a) {q : ℝ → Fin n → ℝ} (hq : Gibanje M K (fun _ => 0) q) (d : ℝ) : Niha c (fun t => a ⬝ᵥ M *ᵥ q t / d) := by
  obtain ⟨v, w, g⟩ := hq; refine ⟨fun t => a ⬝ᵥ M *ᵥ v t / d, fun t => ⟨?_, ?_⟩⟩
  · exact (dpI (v := fun t => M *ᵥ v t) (dmv (g t).1 M) a).div_const d
  · (refine ((dpI (v := fun t => M *ᵥ w t) (dmv (g t).2.1 M) a).div_const d).congr_deriv ?_); have := congrArg (a ⬝ᵥ ·) (g t).2.2
    simp only [dotProduct_add, dotProduct_zero] at this; rw [show a ⬝ᵥ M *ᵥ w t = -(a ⬝ᵥ K *ᵥ q t) by linarith, sim hK, h, dotProduct_smul, smul_eq_mul, sim hM]; ring
/-- Normalna koordinata η_s = a_sᵀMq/(a_sᵀMa_s) vsakega gibanja sistema zadošča η_s'' + ω_s² η_s = 0, neodvisno od drugih.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#normalna-koordinata
besedilo: »$$\ddot\eta_s + \omega_s^2\eta_s = 0.$$« -/
theorem normalna {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hM : Mᵀ = M) (hK : Kᵀ = K) (ω : ℝ) (a : Fin n → ℝ) (h : Oblika M K (ω ^ 2) a) (q : ℝ → Fin n → ℝ) (hq : Gibanje M K (fun _ => 0) q) (η : ℝ → ℝ)
    (hη : ∀ t, η t = (a ⬝ᵥ M *ᵥ q t) / (a ⬝ᵥ M *ᵥ a)) (t : ℝ) : deriv (deriv η) t + ω ^ 2 * η t = 0 := by
  (obtain ⟨v, g⟩ := nor hM hK h.2 hq (a ⬝ᵥ M *ᵥ a); rw [← show η = fun t => (a ⬝ᵥ M *ᵥ q t) / (a ⬝ᵥ M *ᵥ a) from funext hη] at g); rw [show deriv η = v from funext fun t => (g t).1.deriv, (g t).2.deriv]; ring
/-- pomozno -/ theorem o1 : Oblika (n := 1) 1 1 (1 ^ 2) 1 ∧ Gibanje (n := 1) 1 1 (fun _ => 0) (fun t => cos (1 * t + 0) • 1) := ⟨⟨one_ne_zero, by simp⟩, (lastna 1 1 1 1 0 one_ne_zero).mpr (by simp)⟩
example := normalna (n := 1) 1 1 (by simp) (by simp) 1 1 o1.1 _ o1.2 _ (fun _ => rfl) 0
/-- Začetna vrednost normalne koordinate je projekcija; pri q(0) = Σ η_r(0) a_r z obliki, ortogonalnimi glede na maso.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#zacetne-vrednosti
besedilo: »$$\eta_s(0) = \frac{\mathbf a_s^{\mathsf T}\mathbf M\,\mathbf q(0)}{\mathbf a_s^{\mathsf T}\mathbf M\,\mathbf a_s},$$« -/
theorem zacetne {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) (a : Fin n → Fin n → ℝ) (h0 : ∀ r, a r ⬝ᵥ M *ᵥ a r ≠ 0) (ho : ∀ r s, r ≠ s → a s ⬝ᵥ M *ᵥ a r = 0) (η : Fin n → ℝ → ℝ) (q : ℝ → Fin n → ℝ)
    (hq : q 0 = ∑ r, η r 0 • a r) (s : Fin n) : η s 0 = (a s ⬝ᵥ M *ᵥ q 0) / (a s ⬝ᵥ M *ᵥ a s) := proj a h0 ho (fun r => η r 0) (q 0) hq s
example := zacetne (n := 1) 1 (fun _ => 1) (fun _ => (e1p 1 one_ne_zero).ne') (fun r s h => absurd (Subsingleton.elim r s) h) (fun _ _ => 1) (fun _ => 1) (by simp) 0
/-- Pri ω_s = 0 je η'' = 0 in edina rešitev η(0) + η'(0) t.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#frekvenca-nic
besedilo: »Če je $\omega_s = 0$, enačba da $\eta_s = \eta_s(0) + \dot\eta_s(0)\,t$« -/
theorem frekvenca_nic (η v : ℝ → ℝ) (h : ∀ t, HasDerivAt η (v t) t ∧ HasDerivAt v (-(0 : ℝ) ^ 2 * η t) t) (t : ℝ) : η t = η 0 + deriv η 0 * t := by
  (have c : ∀ t, v t = v 0 := fun t => is_const_of_deriv_eq_zero (fun t => (h t).2.differentiableAt) (fun t => by rw [(h t).2.deriv]; ring) t 0); have d : ∀ t, HasDerivAt (fun t => η t - v 0 * t) 0 t := fun t => ((h t).1.fun_sub (lk (v 0) t)).congr_deriv (by rw [c]; ring)
  (have := is_const_of_deriv_eq_zero (fun t => (d t).differentiableAt) (fun t => (d t).deriv) t 0); rw [(h 0).1.deriv]; simp only [mul_zero, sub_zero] at this; linarith
example := frekvenca_nic (fun t => 1 + 2 * t) (fun _ => 2) (fun t => ⟨(lk 2 t).const_add 1, (hasDerivAt_const t 2).congr_deriv (by ring)⟩) 1
/-- Masi 2 in 1: obliki (1; 1) in (1; −1) nista ortogonalni glede na maso, k (1; 1) sodi natanko (1; x) z x = −2.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#premisli-obliki
besedilo: »Tu pa je $2 \cdot 1 \cdot 1 + 1 \cdot 1 \cdot (-1) = 1$, kar ni nič. Pri prvi obliki $1 : 1$ mora biti druga $1 : (-2)$« -/
theorem premisli_obliki : (2 * 1 * 1 + 1 * 1 * (-1) : ℝ) = 1 ∧ (![1, 1] ⬝ᵥ (!![2, 0; 0, 1]) *ᵥ ![1, -1] : ℝ) = 1 ∧ ∀ x : ℝ, ![1, 1] ⬝ᵥ (!![2, 0; 0, 1]) *ᵥ ![1, x] = 0 ↔ x = -2 := by
  ((refine ⟨by norm_num, by simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]; norm_num, fun x => ?_⟩); simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]); constructor <;> intro h <;> linarith

/-! ## Primer 1: sklopljeni nihali -/
/-- pomozno -/ theorem sqm {x a b : ℝ} (_ : 0 ≤ a) (h2 : 0 < b) (h3 : a ^ 2 < x) (h4 : x < b ^ 2) : a < √x ∧ √x < b := ⟨Real.lt_sqrt_of_sq_lt h3, (Real.sqrt_lt' h2).mpr h4⟩
/-- pomozno -/ theorem abn {x a e : ℝ} (h1 : a - e < x) (h2 : x < a + e) : |x - a| < e := by rw [abs_lt]; constructor <;> linarith
/-- Navora na nihali pri majhnih kotih sta −∂V/∂θ za V = ½mgl(θ₁² + θ₂²) + ½kh²(θ₁ − θ₂)²; to so enačbe črpalk z ml², mgl in kh². Pri začetku (θ₀, 0) brez hitrosti počasni faktor ob t_p = π/(ω₂ − ω₁) prvič pade na nič.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer1-enacba
besedilo: »$ml^2\ddot\theta_1 = -mgl\,\theta_1 - kh^2(\theta_1 - \theta_2)$ in simetrično za $\theta_2$; $\quad t_p = \dfrac{\pi}{\omega_2 - \omega_1}$« -/
theorem nihali_enacba (m g l h k : ℝ) (hm : 0 < m) (hg : 0 < g) (hl : 0 < l) (hh : 0 < h) (hk : 0 < k) : (∀ θ₂ θ₁ a : ℝ, HasDerivAt (fun θ => 1 / 2 * (m * g * l) * (θ ^ 2 + θ₂ ^ 2) + 1 / 2 * (k * h ^ 2) * (θ - θ₂) ^ 2) (-(m * l ^ 2 * a)) θ₁ →
      m * l ^ 2 * a = -m * g * l * θ₁ - k * h ^ 2 * (θ₁ - θ₂)) ∧
    ∀ (θ₁ θ₂ : ℝ → ℝ) (θ₀ ω₁ ω₂ : ℝ), Crpalki (m * l ^ 2) (m * g * l) (k * h ^ 2) θ₁ θ₂ → deriv θ₁ 0 = 0 → deriv θ₂ 0 = 0 → θ₁ 0 = θ₀ → θ₂ 0 = 0 → ω₁ = √(m * g * l / (m * l ^ 2)) → ω₂ = √((m * g * l + 2 * (k * h ^ 2)) / (m * l ^ 2)) →
      (∀ t, θ₁ t = θ₀ * cos ((ω₂ - ω₁) * t / 2) * cos ((ω₁ + ω₂) * t / 2)) ∧ IsLeast {t : ℝ | 0 < t ∧ cos ((ω₂ - ω₁) * t / 2) = 0} (π / (ω₂ - ω₁)) := by
  constructor
  · intro θ₂ θ₁ a H; have d := ((((hasDerivAt_id' θ₁).fun_pow 2).add_const (θ₂ ^ 2)).const_mul (1 / 2 * (m * g * l))).fun_add ((((hasDerivAt_id' θ₁).sub_const θ₂).fun_pow 2).const_mul (1 / 2 * (k * h ^ 2))); have := H.unique d; push_cast at this; linarith
  · intro θ₁ θ₂ θ₀ ω₁ ω₂ H h1 h2 h3 h4 e1 e2; have c : ω₁ < ω₂ := by
      ((rw [e1, e2]; refine Real.sqrt_lt_sqrt (by positivity) (div_lt_div_of_pos_right ?_ (by positivity))); have : 0 < k * h ^ 2 := by positivity); linarith
    exact ⟨fun t => by rw [(sa (by positivity) (by positivity) (by positivity) H h1 h2 h3 h4 t).1, ← e1, ← e2, produkt], prvaN (by linarith)⟩
example := (nihali_enacba 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos).2 _ _ 1 _ _ (crO (by norm_num) (by norm_num) (by norm_num) (1 / 2) (1 / 2)) (crD _ _).1 (crD _ _).2 (by norm_num) (by norm_num) rfl rfl
example := (nihali_enacba 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos).1 0 0 0 (by
  have := ((((hasDerivAt_id' (0 : ℝ)).fun_pow 2).add_const ((0 : ℝ) ^ 2)).const_mul (1 / 2 * (1 * 1 * 1))).fun_add ((((hasDerivAt_id' (0 : ℝ)).sub_const 0).fun_pow 2).const_mul (1 / 2 * (1 * 1 ^ 2))); exact this.congr_deriv (by norm_num))
/-- pomozno -/ theorem n1 : 3.50178 < √12.2625 ∧ √12.2625 < 3.50179 := sqm (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem n2 : 3.77657 < √14.2625 ∧ √14.2625 < 3.77658 := sqm (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Sočasno nihanje: ω₁² = mgl/(ml²) = g/l.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer1-w1
besedilo: »$\omega_1^2 = g/l = 9{,}81/0{,}80 = 12{,}2625$, torej $\omega_1 \approx 3{,}502\,\mathrm{s^{-1}}$.« -/
theorem nihali_w1 : (0.5 * 9.81 * 0.8 / (0.5 * 0.8 ^ 2) : ℝ) = 9.81 / 0.8 ∧ (9.81 / 0.8 : ℝ) = 12.2625 ∧ |√12.2625 - 3.502| < 0.0005 := ⟨by norm_num, by norm_num, abn (by linarith [n1.1]) (by linarith [n1.2])⟩
/-- Nasprotno nihanje.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer1-w2
besedilo: »$\omega_2^2 = \dfrac{g}{l} + \dfrac{2kh^2}{ml^2}$. Dodatek je $\dfrac{2 \cdot 2{,}0 \cdot 0{,}16}{0{,}50 \cdot 0{,}64} = 2{,}0$, zato je $\omega_2 = \sqrt{14{,}2625} \approx 3{,}777\,\mathrm{s^{-1}}$.« -/
theorem nihali_w2 : (∀ m g l h k : ℝ, 0 < m → 0 < l → (m * g * l + 2 * (k * h ^ 2)) / (m * l ^ 2) = g / l + 2 * k * h ^ 2 / (m * l ^ 2)) ∧ (2 * 2.0 * 0.16 / (0.5 * 0.64) : ℝ) = 2 ∧ (0.4 ^ 2 : ℝ) = 0.16 ∧ (0.8 ^ 2 : ℝ) = 0.64 ∧ (12.2625 + 2 : ℝ) = 14.2625 ∧ |√14.2625 - 3.777| < 0.0005 :=
  ⟨fun m g l h k hm hl => by field_simp, by norm_num, by norm_num, by norm_num, by norm_num, abn (by linarith [n2.1]) (by linarith [n2.2])⟩
example := nihali_w2.1 1 1 1 1 1 one_pos one_pos
/-- Čas selitve, z zaokroženo in nezaokroženo razliko.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer1-cas
besedilo: »Razlika je $0{,}2748\,\mathrm{s^{-1}}$ in $t_p = \pi/0{,}2748 \approx 11{,}4\,\mathrm{s}$.« -/
theorem nihali_cas : |√14.2625 - √12.2625 - 0.2748| < 0.00005 ∧ |π / 0.2748 - 11.4| < 0.05 ∧ |π / (√14.2625 - √12.2625) - 11.4| < 0.05 := by
  have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; obtain ⟨c1, c2⟩ := n1; obtain ⟨d1, d2⟩ := n2; have p : 0 < √14.2625 - √12.2625 := by linarith
  refine ⟨abn (by linarith) (by linarith), abn (by rw [lt_div_iff₀ (by norm_num)]; linarith) (by rw [div_lt_iff₀ (by norm_num)]; linarith), abn (by rw [lt_div_iff₀ p]; linarith) (by rw [div_lt_iff₀ p]; linarith)⟩

/-! ## Primer 2: dušilnik nihanja -/
/-- Vrtljaji na minuto in lastna frekvenca ventilatorja brez dušilnika: √(k₁/m₁) = 100 = Ω.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer2-podatki
besedilo: »Vrti se s krožno frekvenco $\Omega = 100\,\mathrm{s^{-1}}$ ($955$ vrtljajev na minuto)« -/
theorem ventilator_podatki : |100 * 60 / (2 * π) - 955| < 0.5 ∧ √(2400000 / 240) = 100 := by
  (have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; refine ⟨abn (by rw [lt_div_iff₀ (by positivity)]; linarith) (by rw [div_lt_iff₀ (by positivity)]; linarith), ?_⟩); rw [show (2400000 / 240 : ℝ) = 100 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
/-- Vsiljeno nihanje a cos Ωt reši M q'' + K q = F cos Ωt natanko tedaj, ko je (K − Ω²M) a = F.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer2-formula
besedilo: »(\mathbf K - \Omega^2\mathbf M)\,\mathbf a = \mathbf F$« -/
theorem vsiljeno {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (a F : Fin n → ℝ) (Ω : ℝ) : Gibanje M K (fun t => cos (Ω * t) • F) (fun t => cos (Ω * t) • a) ↔ (K - Ω ^ 2 • M) *ᵥ a = F := by
  (have hc := fun t => cosV a Ω 0 t); simp only [add_zero] at hc
  (have e : ∀ t, M *ᵥ (-Ω ^ 2 • cos (Ω * t) • a) + K *ᵥ (cos (Ω * t) • a) = cos (Ω * t) • ((K - Ω ^ 2 • M) *ᵥ a) := fun t => by rw [mvs, Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_smul, smul_sub, smul_comm (cos (Ω * t)) (Ω ^ 2), neg_smul]; abel); constructor
  · (rintro ⟨v, w, h⟩; have ev : v = fun t => -(Ω * sin (Ω * t)) • a := funext fun t => (h t).1.unique (hc t).1); have ew : w 0 = -Ω ^ 2 • cos (Ω * 0) • a := by have := (h 0).2.1; rw [ev] at this; exact this.unique (hc 0).2
    have := (h 0).2.2; rw [ew] at this; have := (e 0).symm.trans this; simpa using this
  · intro h; exact ⟨_, _, fun t => ⟨(hc t).1, (hc t).2, by rw [e, h]⟩⟩
/-- Togostna matrika iz energije V = ½k₁x₁² + ½k₂(x₁ − x₂)² (v MN/m).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer2-matrika
besedilo: »Zato je $K_{11} = k_1 + k_2 = 2{,}60\,\mathrm{MN/m}$, $K_{12} = -0{,}20\,\mathrm{MN/m}$ in $K_{22} = 0{,}20\,\mathrm{MN/m}$.« -/
theorem ventilator_K (x₁ x₂ : ℝ) : 1 / 2 * (![x₁, x₂] ⬝ᵥ (!![2.4 + 0.2, -0.2; -0.2, 0.2]) *ᵥ ![x₁, x₂]) = 1 / 2 * 2.4 * x₁ ^ 2 + 1 / 2 * 0.2 * (x₁ - x₂) ^ 2 ∧ (2.4 + 0.2 : ℝ) = 2.6 := by refine ⟨by simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]; ring, by norm_num⟩
/-- Brezrazsežna neznanka z = ω²/Ω²; m₁Ω² in m₂Ω² v MN/m.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer2-z
besedilo: »Zaradi lepših števil uvedemo $z = \omega^2/\Omega^2$. V enotah $\mathrm{MN/m}$ je $m_1\Omega^2 = 2{,}40$ in $m_2\Omega^2 = 0{,}20$.« -/
theorem ventilator_z : (240 * 100 ^ 2 : ℝ) = 2.40 * 10 ^ 6 ∧ (20 * 100 ^ 2 : ℝ) = 0.20 * 10 ^ 6 ∧ ∀ ω z : ℝ, z = ω ^ 2 / 100 ^ 2 → 240 * ω ^ 2 = 2.40 * 10 ^ 6 * z ∧ 20 * ω ^ 2 = 0.20 * 10 ^ 6 * z := by refine ⟨by norm_num, by norm_num, fun ω z h => by rw [h]; constructor <;> ring⟩
example := ventilator_z.2.2 100 1 (by norm_num)
/-- Frekvenčna enačba kot determinanta, ureditev in rešitvi.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer2-enacba
besedilo: »(a) Frekvenčna enačba: $(2{,}6 - 2{,}4z)(0{,}2 - 0{,}2z) - 0{,}2^2 = 0$. Uredimo jo v $z^2 - \frac{25}{12}z + 1 = 0$ z rešitvama $z_1 = \frac{3}{4}$ in $z_2 = \frac{4}{3}$.« -/
theorem ventilator_enacba (z : ℝ) : (!![2.6 - 2.4 * z, -0.2; -0.2, 0.2 - 0.2 * z]).det = (2.6 - 2.4 * z) * (0.2 - 0.2 * z) - 0.2 ^ 2 ∧ ((2.6 - 2.4 * z) * (0.2 - 0.2 * z) - 0.2 ^ 2 = 0 ↔ z ^ 2 - 25 / 12 * z + 1 = 0) ∧ (z ^ 2 - 25 / 12 * z + 1 = 0 ↔ z = 3 / 4 ∨ z = 4 / 3) := by
  (refine ⟨by rw [Matrix.det_fin_two_of]; ring, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩); rw [show z ^ 2 - 25 / 12 * z + 1 = (z - 3 / 4) * (z - 4 / 3) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]
/-- Lastni frekvenci: iz z = ω²/100² in ω > 0 je ω = 100√z.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer2-frekvenci
besedilo: »Lastni frekvenci: $\omega_1 = 100\sqrt{0{,}75} \approx 86{,}6\,\mathrm{s^{-1}}$ in $\omega_2 = 100\sqrt{4/3} \approx 115{,}5\,\mathrm{s^{-1}}$.« -/
theorem ventilator_frekvenci : (∀ ω z : ℝ, 0 < ω → z = ω ^ 2 / 100 ^ 2 → ω = 100 * √z) ∧ |100 * √0.75 - 86.6| < 0.05 ∧ |100 * √(4 / 3) - 115.5| < 0.05 := by
  (have a := sqm (x := 0.75) (a := 0.866) (b := 0.8661) (by norm_num) (by norm_num) (by norm_num) (by norm_num)); have b := sqm (x := 4 / 3) (a := 1.1547) (b := 1.1548) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (refine ⟨fun ω z h e => ?_, abn (by linarith [a.1]) (by linarith [a.2]), abn (by linarith [b.1]) (by linarith [b.2])⟩); rw [e, ← div_pow, Real.sqrt_sq (by positivity)]; ring
example := ventilator_frekvenci.1 100 1 (by norm_num) (by norm_num)
/-- pomozno -/ theorem d2 (p q r s a b x y : ℝ) : ![a, b] ⬝ᵥ (!![p, q; r, s]) *ᵥ ![x, y] = a * (p * x + q * y) + b * (r * x + s * y) := by simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
/-- pomozno -/ theorem m2 (p q r s x y u v : ℝ) : (!![p, q; r, s]) *ᵥ ![x, y] = ![u, v] ↔ p * x + q * y = u ∧ r * x + s * y = v := by rw [funext_iff, Fin.forall_fin_two]; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
/-- Obliki iz druge vrstice; obe zadostita tudi prvi vrstici in sta ortogonalni glede na maso.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer2-obliki
besedilo: »Obliki iz druge vrstice, $(0{,}2 - 0{,}2z)a_2 = 0{,}2a_1$: pri $z_1$ je $a_2 = 4a_1$, pri $z_2$ je $a_2 = -3a_1$. Preizkus: $240 \cdot 1 \cdot 1 + 20 \cdot 4 \cdot (-3) = 0$.« -/
theorem ventilator_obliki (a₁ a₂ : ℝ) : ((0.2 - 0.2 * (3 / 4)) * a₂ = 0.2 * a₁ ↔ a₂ = 4 * a₁) ∧ ((0.2 - 0.2 * (4 / 3)) * a₂ = 0.2 * a₁ ↔ a₂ = -3 * a₁) ∧ (2.6 - 2.4 * (3 / 4)) * a₁ - 0.2 * (4 * a₁) = 0 ∧ (2.6 - 2.4 * (4 / 3)) * a₁ - 0.2 * (-3 * a₁) = 0 ∧
    ![1, 4] ⬝ᵥ (!![240, 0; 0, 20]) *ᵥ ![1, -3] = (240 * 1 * 1 + 20 * 4 * -3 : ℝ) ∧ (240 * 1 * 1 + 20 * 4 * -3 : ℝ) = 0 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; ring⟩, ⟨fun h => by linarith, fun h => by rw [h]; ring⟩, by ring, by ring, by rw [d2]; norm_num, by norm_num⟩
/-- Amplitudi ustaljenega nihanja: sistem (K − Ω²M) a = (500, 0) v N/m ima natanko rešitev a₁ = 0, a₂ = −0,0025 m.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer2-amplitudi
besedilo: »(b) Ustaljeno nihanje ima frekvenco sile, zato vstavimo $\mathbf q = \mathbf a\cos\Omega t$ in dobimo $(\mathbf K - \Omega^2\mathbf M)\,\mathbf a = \mathbf F$. Pri $z = 1$ je druga vrstica $-0{,}2a_1 + 0 \cdot a_2 = 0$, zato je $a_1 = 0$. Prva vrstica da $-k_2a_2 = F_0$, torej $a_2 = -500/200\,000 = -0{,}0025$ (v metrih).« -/
theorem ventilator_amplitudi (a₁ a₂ : ℝ) : (!![2600000, -200000; -200000, 200000] - (100 : ℝ) ^ 2 • !![240, 0; 0, 20]) *ᵥ ![a₁, a₂] = ![500, 0] ↔ a₁ = 0 ∧ a₂ = -0.0025 := by
  (rw [show (!![2600000, -200000; -200000, 200000] - (100 : ℝ) ^ 2 • !![240, 0; 0, 20] : Matrix (Fin 2) (Fin 2) ℝ) = !![200000, -200000; -200000, 0] by ext i j; fin_cases i <;> fin_cases j <;> norm_num, m2]); constructor
  (rintro ⟨h1, h2⟩; constructor <;> linarith); (rintro ⟨h1, h2⟩; rw [h1, h2]; norm_num)

/-! ## Primer 3: kompresor -/
/-- Potencialna energija iz odmikov y + xφ pri x = −1 in x = 1.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer3-formula
besedilo: »odmik točke pri $x$: $y + x\varphi$; $\quad V = \frac{1}{2}k_L(y - \varphi)^2 + \frac{1}{2}k_D(y + \varphi)^2$ ($x$ v metrih)« -/
theorem kompresor_V (kL kD y φ : ℝ) (u : ℝ → ℝ) (hu : ∀ x, u x = y + x * φ) : 1 / 2 * kL * u (-1) ^ 2 + 1 / 2 * kD * u 1 ^ 2 = 1 / 2 * kL * (y - φ) ^ 2 + 1 / 2 * kD * (y + φ) ^ 2 := by rw [hu, hu]; ring
example := kompresor_V 224 416 1 1 _ fun _ => rfl
/-- Elementi matrike K.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer3-matrika
besedilo: »Kvadrata v $V$ razpišemo in preberemo, v enotah $\mathrm{kN}$ in $\mathrm{m}$: $K_{11} = 224 + 416 = 640$« -/
theorem kompresor_K (y φ : ℝ) : 1 / 2 * 224 * (y - φ) ^ 2 + 1 / 2 * 416 * (y + φ) ^ 2 = 1 / 2 * (![y, φ] ⬝ᵥ (!![640, 192; 192, 640]) *ᵥ ![y, φ]) ∧ (224 + 416 : ℝ) = 640 ∧ (416 - 224 : ℝ) = 192 := by refine ⟨by rw [d2]; ring, by norm_num, by norm_num⟩
/-- Frekvenčna enačba.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer3-enacba
besedilo: »(b) Z maso v tonah in $\lambda = \omega^2$ je frekvenčna enačba $(640 - \lambda)(640 - 0{,}64\lambda) - 192^2 = 0$. Uredimo in delimo z $0{,}64$: $\lambda^2 - 1640\lambda + 582\,400 = 0$.« -/
theorem kompresor_enacba (l : ℝ) : (!![640 - l, 192; 192, 640 - 0.64 * l]).det = (640 - l) * (640 - 0.64 * l) - 192 ^ 2 ∧ ((640 - l) * (640 - 0.64 * l) - 192 ^ 2 = 0 ↔ l ^ 2 - 1640 * l + 582400 = 0) := by refine ⟨by rw [Matrix.det_fin_two_of]; ring, ⟨fun h => by linarith, fun h => by linarith⟩⟩
/-- Rešitvi.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer3-lastni-vrednosti
besedilo: »Diskriminanta je $1640^2 - 4 \cdot 582\,400 = 360\,000$, zato je $\lambda = (1640 \pm 600)/2$, torej $520$ in $1120$ (v $\mathrm{s^{-2}}$).« -/
theorem kompresor_lambda (l : ℝ) : (1640 ^ 2 - 4 * 582400 : ℝ) = 360000 ∧ √360000 = 600 ∧ (l ^ 2 - 1640 * l + 582400 = 0 ↔ l = (1640 - 600) / 2 ∨ l = (1640 + 600) / 2) ∧ ((1640 - 600) / 2 : ℝ) = 520 ∧ ((1640 + 600) / 2 : ℝ) = 1120 := by
  (refine ⟨by norm_num, by rw [show (360000 : ℝ) = 600 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num), ?_, by norm_num, by norm_num⟩); rw [show l ^ 2 - 1640 * l + 582400 = (l - (1640 - 600) / 2) * (l - (1640 + 600) / 2) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]
/-- Lastni frekvenci.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer3-frekvenci
besedilo: »Frekvenci: $\omega_1 = \sqrt{520} \approx 22{,}8\,\mathrm{s^{-1}}$ in $\omega_2 = \sqrt{1120} \approx 33{,}5\,\mathrm{s^{-1}}$.« -/
theorem kompresor_frekvenci : |√520 - 22.8| < 0.05 ∧ |√1120 - 33.5| < 0.05 := by
  (have a := sqm (x := 520) (a := 22.8) (b := 22.81) (by norm_num) (by norm_num) (by norm_num) (by norm_num)); have b := sqm (x := 1120) (a := 33.46) (b := 33.47) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨abn (by linarith [a.1]) (by linarith [a.2]), abn (by linarith [b.1]) (by linarith [b.2])⟩
/-- Obliki iz prve vrstice; zadostita tudi drugi.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer3-obliki
besedilo: »Obliki iz prve vrstice, $(640 - \lambda)y + 192\varphi = 0$: pri $\lambda_1$ je $y = -1{,}6\varphi$, pri $\lambda_2$ je $y = 0{,}4\varphi$ ($y$ v metrih).« -/
theorem kompresor_obliki (y φ : ℝ) : ((640 - 520) * y + 192 * φ = 0 ↔ y = -1.6 * φ) ∧ ((640 - 1120) * y + 192 * φ = 0 ↔ y = 0.4 * φ) ∧ 192 * (-1.6 * φ) + (640 - 0.64 * 520) * φ = 0 ∧ 192 * (0.4 * φ) + (640 - 0.64 * 1120) * φ = 0 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; ring⟩, ⟨fun h => by linarith, fun h => by rw [h]; ring⟩, by ring, by ring⟩
/-- Vozlišči in preizkus ortogonalnosti (M = diag(1000, 640), obliki (−1,6; 1) in (0,4; 1)).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer3-vozlisci
besedilo: »Miruje točka z $y + x\varphi = 0$. Vozlišči sta $x_1 = 1{,}6\,\mathrm{m}$ (desno od desne vzmeti) in $x_2 = -0{,}4\,\mathrm{m}$. Preizkus ortogonalnosti: $1000 \cdot (-1{,}6) \cdot 0{,}4 + 640 = 0$.« -/
theorem kompresor_vozlisci (φ x : ℝ) (hφ : φ ≠ 0) : (-1.6 * φ + x * φ = 0 ↔ x = 1.6) ∧ (0.4 * φ + x * φ = 0 ↔ x = -0.4) ∧ ![-1.6, 1] ⬝ᵥ (!![1000, 0; 0, 640]) *ᵥ ![0.4, 1] = (1000 * -1.6 * 0.4 + 640 : ℝ) ∧ (1000 * -1.6 * 0.4 + 640 : ℝ) = 0 := by
  (refine ⟨?_, ?_, by rw [d2]; norm_num, by norm_num⟩); (rw [← add_mul, mul_eq_zero_iff_right hφ]; constructor <;> intro h <;> linarith); (rw [← add_mul, mul_eq_zero_iff_right hφ]; constructor <;> intro h <;> linarith)
example := kompresor_vozlisci 1 1 one_ne_zero

/-! ## Primer 4: turbina in generator -/
/-- Navora na rotorja sta −∂V/∂θ za V = ½k_t(θ₁ − θ₂)².
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer4-formula
besedilo: »$J_1\ddot\theta_1 = -k_t(\theta_1 - \theta_2)$, $\quad J_2\ddot\theta_2 = -k_t(\theta_2 - \theta_1)$« -/
theorem gred_enacbi (J₁ J₂ kt θ₁ θ₂ a b : ℝ) (h1 : HasDerivAt (fun θ => 1 / 2 * kt * (θ - θ₂) ^ 2) (-(J₁ * a)) θ₁) (h2 : HasDerivAt (fun θ => 1 / 2 * kt * (θ₁ - θ) ^ 2) (-(J₂ * b)) θ₂) : J₁ * a = -kt * (θ₁ - θ₂) ∧ J₂ * b = -kt * (θ₂ - θ₁) := by
  have e1 := h1.unique ((((hasDerivAt_id' θ₁).sub_const θ₂).fun_pow 2).const_mul (1 / 2 * kt)); have e2 := h2.unique ((((hasDerivAt_id' θ₂).const_sub θ₁).fun_pow 2).const_mul (1 / 2 * kt)); push_cast at e1 e2; constructor <;> linarith
example := gred_enacbi 1 1 0 0 0 0 0 (by simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ)) (by simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ))
/-- det K = 0 in (1; 1) je oblika z lastno vrednostjo 0 (poljubna masna matrika).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer4-det
besedilo: »Vsi elementi matrike $\mathbf K$ imajo velikost $k_t$, zunaj diagonale so negativni. Determinanta $\mathbf K$ je nič, zato pričakujemo $\omega_1 = 0$: gred se zasuče kot celota, $(1; 1)$.« -/
theorem gred_det (kt : ℝ) (M : Matrix (Fin 2) (Fin 2) ℝ) : (!![kt, -kt; -kt, kt]).det = 0 ∧ Oblika M (!![kt, -kt; -kt, kt]) (0 ^ 2) ![1, 1] := by
  ((refine ⟨by rw [Matrix.det_fin_two_of]; ring, fun h => by simpa using congrFun h 0, ?_⟩); rw [show ((0 : ℝ) ^ 2 • M *ᵥ ![1, 1]) = ![0, 0] by rw [zero_pow two_ne_zero, zero_smul]; ext i; fin_cases i <;> rfl, m2]); constructor <;> ring
/-- Poenostavitev frekvenčne enačbe.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer4-enacba
besedilo: »Frekvenčna enačba $(k_t - J_1\lambda)(k_t - J_2\lambda) - k_t^2 = 0$ se poenostavi v $\lambda\left[J_1J_2\lambda - k_t(J_1 + J_2)\right] = 0$.« -/
theorem gred_enacba (kt J₁ J₂ l : ℝ) : (!![kt - J₁ * l, -kt; -kt, kt - J₂ * l]).det = (kt - J₁ * l) * (kt - J₂ * l) - kt ^ 2 ∧ (kt - J₁ * l) * (kt - J₂ * l) - kt ^ 2 = l * (J₁ * J₂ * l - kt * (J₁ + J₂)) := by refine ⟨by rw [Matrix.det_fin_two_of]; ring, by ring⟩
/-- Torzijsko nihanje: neničelna lastna vrednost, frekvenca, oblika iz ortogonalnosti z (1; 1) in vozlišče na tretjini gredi (linearen potek zasuka od θ₁ pri x = 0 do θ₂ pri x = L).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#primer4-odgovor
besedilo: »$\omega_2^2 = k_t\left(\frac{1}{J_1} + \frac{1}{J_2}\right) = \frac{2{,}0 \cdot 10^6}{200} = 10^4\,\mathrm{s^{-2}}$, torej $\omega_2 = 100\,\mathrm{s^{-1}}$ oziroma $15{,}9\,\mathrm{Hz}$. Ortogonalnost z obliko $(1; 1)$ zahteva $600\theta_1 + 300\theta_2 = 0$, zato je $\theta_1 : \theta_2 = 1 : (-2)$. Zasuk se vzdolž enakomerne gredi spreminja linearno, zato je vozlišče na tretjini gredi od turbine: bliže rotorju z večjim vztrajnostnim momentom.« -/
theorem gred_odgovor (l θ₁ θ₂ L x : ℝ) (hl : l ≠ 0) (hθ : θ₁ ≠ 0) (hL : 0 < L) : (l * (600 * 300 * l - 2000000 * (600 + 300)) = 0 ↔ l = 2000000 * (1 / 600 + 1 / 300)) ∧ (2000000 * (1 / 600 + 1 / 300) : ℝ) = 2.0 * 10 ^ 6 / 200 ∧ (2.0 * 10 ^ 6 / 200 : ℝ) = 10 ^ 4 ∧ √(10 ^ 4) = 100 ∧ |100 / (2 * π) - 15.9| < 0.05 ∧
    (![1, 1] ⬝ᵥ (!![600, 0; 0, 300]) *ᵥ ![θ₁, θ₂] = 600 * θ₁ + 300 * θ₂) ∧ (600 * θ₁ + 300 * θ₂ = 0 ↔ θ₂ = -2 * θ₁) ∧ (θ₂ = -2 * θ₁ → (θ₁ + (θ₂ - θ₁) * (x / L) = 0 ↔ x = L / 3)) := by
  have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; refine ⟨?_, by norm_num, by norm_num, by rw [show (10 ^ 4 : ℝ) = 100 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num), abn (by rw [lt_div_iff₀ (by positivity)]; linarith) (by rw [div_lt_iff₀ (by positivity)]; linarith), by rw [d2]; ring,
    ⟨fun h => by linarith, fun h => by rw [h]; ring⟩, fun h => ?_⟩
  · rw [mul_eq_zero_iff_left hl]; constructor <;> intro h <;> linarith
  · (rw [h, show θ₁ + (-2 * θ₁ - θ₁) * (x / L) = θ₁ * (1 - 3 * (x / L)) by ring, mul_eq_zero_iff_left hθ, sub_eq_zero]); constructor
    (intro e; field_simp at e; linarith); (intro e; rw [e]; field_simp)
example := gred_odgovor 1 1 (-2) 1 1 one_ne_zero one_ne_zero one_pos

/-! ## Pogoste napake -/
/-- Obliki iz Primera 2 brez masne matrike nista pravokotni; pri M = c · 1 pa sta pogoja z maso in brez nje enakovredna.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#napaka-brez-mase
besedilo: »v Primeru 2 je $1 \cdot 1 + 4 \cdot (-3) = -11$« -/
theorem napaka_brez_mase : (![1, 4] ⬝ᵥ ![1, -3] : ℝ) = 1 * 1 + 4 * -3 ∧ (1 * 1 + 4 * -3 : ℝ) = -11 ∧ ∀ (n : ℕ) (c : ℝ) (a b : Fin n → ℝ), c ≠ 0 → (a ⬝ᵥ (c • (1 : Matrix (Fin n) (Fin n) ℝ)) *ᵥ b = 0 ↔ a ⬝ᵥ b = 0) := by
  (refine ⟨by simp [dotProduct, Fin.sum_univ_two], by norm_num, fun n c a b hc => ?_⟩); rw [Matrix.smul_mulVec, Matrix.one_mulVec, dotProduct_smul, smul_eq_mul, mul_eq_zero_iff_left hc]
example := napaka_brez_mase.2.2 1 1 1 1 one_ne_zero
/-- Pri diagonalni M (m₁ ≠ 0) je (1; 0) oblika za kak ω² natanko tedaj, ko je K₂₁ = 0.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#napaka-ena-masa
besedilo: »Oblika $(1; 0)$ ustreza enačbi $(\mathbf K - \omega^2\mathbf M)\mathbf a = \mathbf 0$ pri diagonalni matriki $\mathbf M$ samo, če je $K_{21} = 0$, torej če masi nista sklopljeni.« -/
theorem napaka_ena_masa (m₁ m₂ p q r s : ℝ) (h : m₁ ≠ 0) : (∃ c, Oblika (!![m₁, 0; 0, m₂]) (!![p, q; r, s]) c ![1, 0]) ↔ r = 0 := by
  (have e : ∀ c : ℝ, (c • (!![m₁, 0; 0, m₂]) *ᵥ ![1, 0]) = ![c * m₁, 0] := fun c => by rw [(m2 m₁ 0 0 m₂ 1 0 m₁ 0).mpr ⟨by ring, by ring⟩]; ext i; fin_cases i <;> simp); constructor
  · rintro ⟨c, _, h2⟩; rw [e, m2] at h2; linarith [h2.2]
  · (intro hr; refine ⟨p / m₁, fun h => by simpa using congrFun h 0, ?_⟩); rw [e, m2, hr, div_mul_cancel₀ _ h]
    constructor <;> ring
example := napaka_ena_masa 1 1 2 (-1) (-1) 2 one_ne_zero

/-! ## Naloga 1: žerjav -/
/-- Navpično ravnovesje bremena in kavlja da sili S₂ = m₂g in S₁ = (m₁ + m₂)g; naklona vrvi (sinusa kotov) sta x₁/l₁ in (x₂ − x₁)/l₂.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga1-sili
besedilo: »zgornja nosi $S_1 = (m_1 + m_2)g$, spodnja $S_2 = m_2g$. Naklona sta $x_1/l_1$ in $(x_2 - x_1)/l_2$.« -/
theorem zerjav_sili (m₁ m₂ g S₁ S₂ l₁ l₂ x₁ x₂ α β : ℝ) (h1 : 0 < l₁) (h2 : 0 < l₂) (hα : x₁ = l₁ * sin α) (hβ : x₂ = x₁ + l₂ * sin β) : (S₂ - m₂ * g = 0 ∧ S₁ - S₂ - m₁ * g = 0 ↔ S₁ = (m₁ + m₂) * g ∧ S₂ = m₂ * g) ∧ sin α = x₁ / l₁ ∧ sin β = (x₂ - x₁) / l₂ := by
  refine ⟨⟨fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩, fun ⟨a, b⟩ => ⟨by linarith, by linarith⟩⟩, by rw [hα]; field_simp, by rw [hβ]; field_simp; ring⟩
example := zerjav_sili 200 600 9.81 0 0 5 3 0 0 0 0 (by norm_num) (by norm_num) (by simp) (by simp)
/-- Gibalni enačbi: rezultanti sta −∂V/∂x₁ in −∂V/∂x₂ za V = ½(m₁ + m₂)g x₁²/l₁ + ½m₂g (x₂ − x₁)²/l₂ (kvadratni približek težne energije).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga1-enacbi
besedilo: »Vodoravni sili dasta $m_1\ddot x_1 = -(m_1 + m_2)g\dfrac{x_1}{l_1} + m_2g\dfrac{x_2 - x_1}{l_2}$ in $m_2\ddot x_2 = -m_2g\dfrac{x_2 - x_1}{l_2}$.« -/
theorem zerjav_enacbi (m₁ m₂ g l₁ l₂ x₁ x₂ a₁ a₂ : ℝ) (h1 : HasDerivAt (fun x => 1 / 2 * ((m₁ + m₂) * g / l₁) * x ^ 2 + 1 / 2 * (m₂ * g / l₂) * (x₂ - x) ^ 2) (-(m₁ * a₁)) x₁) (h2 : HasDerivAt (fun x => 1 / 2 * ((m₁ + m₂) * g / l₁) * x₁ ^ 2 + 1 / 2 * (m₂ * g / l₂) * (x - x₁) ^ 2) (-(m₂ * a₂)) x₂) :
    m₁ * a₁ = -(m₁ + m₂) * g * (x₁ / l₁) + m₂ * g * ((x₂ - x₁) / l₂) ∧ m₂ * a₂ = -m₂ * g * ((x₂ - x₁) / l₂) := by
  have e1 := h1.unique ((((hasDerivAt_id' x₁).fun_pow 2).const_mul (1 / 2 * ((m₁ + m₂) * g / l₁))).fun_add ((((hasDerivAt_id' x₁).const_sub x₂).fun_pow 2).const_mul (1 / 2 * (m₂ * g / l₂))))
  have e2 := h2.unique ((((hasDerivAt_id' x₂).sub_const x₁).fun_pow 2).const_mul (1 / 2 * (m₂ * g / l₂)) |>.const_add (1 / 2 * ((m₁ + m₂) * g / l₁) * x₁ ^ 2)); push_cast at e1 e2; constructor; (linear_combination -e1); (linear_combination -e2)
example := zerjav_enacbi 1 1 0 1 1 0 0 0 0 (by simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ)) (by simpa using hasDerivAt_const (0 : ℝ) (0 : ℝ))
/-- Nastavek x_i cos ωt (pospeška −ω²x_i) v gibalnih enačbah s podatki naloge in u = ω²l₂/g.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga1-sistem
besedilo: »(b) Vstavimo nastavek in označimo $u = \omega^2l_2/g$. Ker je $(m_1 + m_2)/m_1 = 4$, $m_2/m_1 = 3$ in $l_2/l_1 = 0{,}6$, dobimo sistem $(4 \cdot 0{,}6 + 3 - u)x_1 - 3x_2 = 0$ in $-x_1 + (1 - u)x_2 = 0$.« -/
theorem zerjav_sistem (g w u x₁ x₂ : ℝ) (hg : 0 < g) (hu : u = w * 3 / g) : ((200 + 600) / 200 : ℝ) = 4 ∧ (600 / 200 : ℝ) = 3 ∧ (3 / 5 : ℝ) = 0.6 ∧
    (200 * (-w * x₁) = -(200 + 600) * g * (x₁ / 5) + 600 * g * ((x₂ - x₁) / 3) ↔ (4 * 0.6 + 3 - u) * x₁ - 3 * x₂ = 0) ∧ (600 * (-w * x₂) = -600 * g * ((x₂ - x₁) / 3) ↔ -x₁ + (1 - u) * x₂ = 0) := by
  (have e : w = u * g / 3 := by rw [hu]; field_simp); refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_⟩
  · rw [e, ← sub_eq_zero, show 200 * (-(u * g / 3) * x₁) - (-(200 + 600) * g * (x₁ / 5) + 600 * g * ((x₂ - x₁) / 3)) = 200 * g / 3 * ((4 * 0.6 + 3 - u) * x₁ - 3 * x₂) by ring, mul_eq_zero_iff_left (by positivity)]
  · rw [e, ← sub_eq_zero, show 600 * (-(u * g / 3) * x₂) - -600 * g * ((x₂ - x₁) / 3) = 200 * g * (-x₁ + (1 - u) * x₂) by ring, mul_eq_zero_iff_left (by positivity)]
example := zerjav_sistem 9.81 1 (1 * 3 / 9.81) 1 1 (by norm_num) rfl
/-- Frekvenčna enačba in rešitvi.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga1-enacba
besedilo: »Frekvenčna enačba je $(5{,}4 - u)(1 - u) - 3 = 0$, torej $u^2 - 6{,}4u + 2{,}4 = 0$ z rešitvama $u_1 = 0{,}4$ in $u_2 = 6$.« -/
theorem zerjav_enacba (u : ℝ) : (!![4 * 0.6 + 3 - u, -3; -1, 1 - u]).det = (5.4 - u) * (1 - u) - 3 ∧ ((5.4 - u) * (1 - u) - 3 = 0 ↔ u ^ 2 - 6.4 * u + 2.4 = 0) ∧ (u ^ 2 - 6.4 * u + 2.4 = 0 ↔ u = 0.4 ∨ u = 6) := by
  (refine ⟨by rw [Matrix.det_fin_two_of]; ring, ⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩); rw [show u ^ 2 - 6.4 * u + 2.4 = (u - 0.4) * (u - 6) by ring, mul_eq_zero, sub_eq_zero, sub_eq_zero]
/-- Kvadrata lastnih frekvenc.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga1-kvadrata
besedilo: »Iz $\omega^2 = ug/l_2$: $\omega_1^2 = 0{,}4 \cdot 9{,}81/3{,}0 = 1{,}308$ in $\omega_2^2 = 6 \cdot 9{,}81/3{,}0 = 19{,}62$ (v $\mathrm{s^{-2}}$).« -/
theorem zerjav_kvadrata : (∀ g l u w : ℝ, g ≠ 0 → l ≠ 0 → (u = w * l / g ↔ w = u * g / l)) ∧ (0.4 * 9.81 / 3.0 : ℝ) = 1.308 ∧ (6 * 9.81 / 3.0 : ℝ) = 19.62 := by (refine ⟨fun g l u w hg hl => ?_, by norm_num, by norm_num⟩); rw [eq_div_iff hg, eq_div_iff hl]; exact eq_comm
example := zerjav_kvadrata.1 1 1 1 1 one_ne_zero one_ne_zero
/-- pomozno -/ theorem casi : 5.49 < 2 * π / √1.308 ∧ 2 * π / √1.308 < 5.4945 ∧ 1.418 < 2 * π / √19.62 ∧ 2 * π / √19.62 < 1.419 := by
  (have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; have c := sqm (x := 1.308) (a := 1.14367) (b := 1.14368) (by norm_num) (by norm_num) (by norm_num) (by norm_num)); have d := sqm (x := 19.62) (a := 4.4294) (b := 4.4295) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, ?_, ?_, ?_⟩; (rw [lt_div_iff₀ (by linarith [c.1])]; linarith [c.2]); (rw [div_lt_iff₀ (by linarith [c.1])]; linarith [c.1]); (rw [lt_div_iff₀ (by linarith [d.1])]; linarith [d.2]); (rw [div_lt_iff₀ (by linarith [d.1])]; linarith [d.1])
/-- Nihajna časa.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga1-casa
besedilo: »Nihajna časa: $t_1 = 2\pi/\sqrt{1{,}308} \approx 5{,}49\,\mathrm{s}$ in $t_2 = 2\pi/\sqrt{19{,}62} \approx 1{,}42\,\mathrm{s}$.« -/
theorem zerjav_casa : |2 * π / √1.308 - 5.49| < 0.005 ∧ |2 * π / √19.62 - 1.42| < 0.005 := by obtain ⟨a, b, c, d⟩ := casi; exact ⟨abn (by linarith) (by linarith), abn (by linarith) (by linarith)⟩
/-- Obliki in preizkus ortogonalnosti glede na maso.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga1-obliki
besedilo: »Obliki iz $x_1 = (1 - u)x_2$: $(0{,}6; 1)$ in $(-5; 1)$. Preizkus: $200 \cdot 0{,}6 \cdot (-5) + 600 \cdot 1 \cdot 1 = 0$.« -/
theorem zerjav_obliki (u x₁ x₂ : ℝ) : (-x₁ + (1 - u) * x₂ = 0 ↔ x₁ = (1 - u) * x₂) ∧ ((1 - 0.4) * 1 : ℝ) = 0.6 ∧ ((1 - 6) * 1 : ℝ) = -5 ∧ (4 * 0.6 + 3 - 0.4) * 0.6 - 3 * 1 = (0 : ℝ) ∧ (4 * 0.6 + 3 - 6) * -5 - 3 * 1 = (0 : ℝ) ∧
    ![0.6, 1] ⬝ᵥ (!![200, 0; 0, 600]) *ᵥ ![-5, 1] = (200 * 0.6 * -5 + 600 * 1 * 1 : ℝ) ∧ (200 * 0.6 * -5 + 600 * 1 * 1 : ℝ) = 0 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, by norm_num, by norm_num, by rw [d2]; norm_num, by norm_num⟩
/-- Ocena z enim nihalom 8 m: približno 5,67 s, med 3 % in 3,5 % preveč glede na 2π/√1,308.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga1-ocena
besedilo: »Eno nihalo da $2\pi\sqrt{8{,}0/9{,}81} \approx 5{,}67\,\mathrm{s}$, približno $3\,\%$ preveč.« -/
theorem zerjav_ocena : |2 * π * √(8.0 / 9.81) - 5.67| < 0.005 ∧ 0.03 < 2 * π * √(8.0 / 9.81) / (2 * π / √1.308) - 1 ∧ 2 * π * √(8.0 / 9.81) / (2 * π / √1.308) - 1 < 0.035 := by
  (have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; have c := sqm (x := 8.0 / 9.81) (a := 0.90304) (b := 0.90306) (by norm_num) (by norm_num) (by norm_num) (by norm_num)); have d := sqm (x := 1.308) (a := 1.14367) (b := 1.14368) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (have e : 2 * π * √(8.0 / 9.81) / (2 * π / √1.308) = √(8.0 / 9.81) * √1.308 := by (have : √1.308 ≠ 0 := by linarith [d.1]); field_simp); rw [e]
  generalize √(8.0 / 9.81) = x at c
  generalize √1.308 = y at d
  obtain ⟨c1, c2⟩ := c; obtain ⟨d1, d2⟩ := d; refine ⟨abn (by nlinarith) (by nlinarith), by nlinarith, by nlinarith⟩

/-! ## Naloga 2: tri korita -/
/-- Gibanje treh korit: m x₁'' = −2k x₁ + k x₂, m x₂'' = k x₁ − 2k x₂ + k x₃, m x₃'' = k x₂ − 2k x₃, s hitrostmi v₁, v₂, v₃. -/
def Korita (m k : ℝ) (x₁ x₂ x₃ v₁ v₂ v₃ : ℝ → ℝ) : Prop := ∃ w₁ w₂ w₃ : ℝ → ℝ, ∀ t, (HasDerivAt x₁ (v₁ t) t ∧ HasDerivAt x₂ (v₂ t) t ∧ HasDerivAt x₃ (v₃ t) t) ∧ (HasDerivAt v₁ (w₁ t) t ∧ HasDerivAt v₂ (w₂ t) t ∧ HasDerivAt v₃ (w₃ t) t) ∧
  m * w₁ t = -2 * k * x₁ t + k * x₂ t ∧ m * w₂ t = k * x₁ t - 2 * k * x₂ t + k * x₃ t ∧ m * w₃ t = k * x₂ t - 2 * k * x₃ t
/-- pomozno -/ theorem kdet (p : ℝ) : (!![p, -1, 0; -1, p, -1; 0, -1, p]).det = p * (p ^ 2 - 2) := by rw [Matrix.det_fin_three]; simp; ring
/-- Matrika K − ω²M = k · (tridiagonalna z 2 − μ); determinanta je k³(2 − μ)[(2 − μ)² − 2].
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga2-enacba
besedilo: »(a) Matrika $\mathbf K$ ima na diagonali $2k$, ob njej $-k$, v vogalih $0$. Z $\mu = m\omega^2/k$ je frekvenčna enačba $(2 - \mu)\left[(2 - \mu)^2 - 2\right] = 0$.« -/
theorem korita_enacba (m k w μ : ℝ) (hk : k ≠ 0) (hμ : μ = m * w / k) : (!![2 * k, -k, 0; -k, 2 * k, -k; 0, -k, 2 * k] - w • !![m, 0, 0; 0, m, 0; 0, 0, m] : Matrix (Fin 3) (Fin 3) ℝ).det = 0 ↔ (2 - μ) * ((2 - μ) ^ 2 - 2) = 0 := by
  (have e : m * w = μ * k := by rw [hμ]; field_simp); rw [show (!![2 * k, -k, 0; -k, 2 * k, -k; 0, -k, 2 * k] - w • !![m, 0, 0; 0, m, 0; 0, 0, m] : Matrix (Fin 3) (Fin 3) ℝ) = k • !![2 - μ, -1, 0; -1, 2 - μ, -1; 0, -1, 2 - μ] by
    ext i j; fin_cases i <;> fin_cases j <;> simp <;> linarith, Matrix.det_smul, kdet, mul_eq_zero_iff_left (pow_ne_zero _ hk)]
example := korita_enacba 50 20000 1 (50 * 1 / 20000) (by norm_num) rfl
/-- pomozno -/ theorem s2 : 1.41421 < √2 ∧ √2 < 1.41422 ∧ √2 ^ 2 = 2 := by (have := sqm (x := 2) (a := 1.41421) (b := 1.41422) (by norm_num) (by norm_num) (by norm_num) (by norm_num)); exact ⟨this.1, this.2, Real.sq_sqrt (by norm_num)⟩
/-- pomozno -/ theorem s3 : |√(400 * (2 - √2)) - 15.307| < 0.001 ∧ |√(400 * 2) - 28.284| < 0.001 ∧ |√(400 * (2 + √2)) - 36.955| < 0.001 := by
  (obtain ⟨a, b, _⟩ := s2; have c := sqm (x := 400 * (2 - √2)) (a := 15.3065) (b := 15.3075) (by norm_num) (by norm_num) (by linarith) (by linarith)); have d := sqm (x := 400 * 2) (a := 28.2835) (b := 28.2845) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (have e := sqm (x := 400 * (2 + √2)) (a := 36.9545) (b := 36.9555) (by norm_num) (by norm_num) (by linarith) (by linarith)); exact ⟨abn (by linarith [c.1]) (by linarith [c.2]), abn (by linarith [d.1]) (by linarith [d.2]), abn (by linarith [e.1]) (by linarith [e.2])⟩
/-- Rešitve frekvenčne enačbe in lastne frekvence ω = √(400 μ).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga2-frekvence
besedilo: »Rešitve so $\mu = 2 - \sqrt{2}$, $\mu = 2$ in $\mu = 2 + \sqrt{2}$. Ker je $k/m = 400\,\mathrm{s^{-2}}$, so frekvence $\omega_1 \approx 15{,}3\,\mathrm{s^{-1}}$, $\omega_2 \approx 28{,}3\,\mathrm{s^{-1}}$ in $\omega_3 \approx 37{,}0\,\mathrm{s^{-1}}$.« -/
theorem korita_frekvence (μ : ℝ) : ((2 - μ) * ((2 - μ) ^ 2 - 2) = 0 ↔ μ = 2 - √2 ∨ μ = 2 ∨ μ = 2 + √2) ∧ (20000 / 50 : ℝ) = 400 ∧ |√(400 * (2 - √2)) - 15.3| < 0.05 ∧ |√(400 * 2) - 28.3| < 0.05 ∧ |√(400 * (2 + √2)) - 37.0| < 0.05 := by
  obtain ⟨a, b, c⟩ := s3; rw [abs_lt] at a b c; refine ⟨?_, by norm_num, abn (by linarith [a.1]) (by linarith [a.2]), abn (by linarith [b.1]) (by linarith [b.2]), abn (by linarith [c.1]) (by linarith [c.2])⟩
  rw [show (2 - μ) * ((2 - μ) ^ 2 - 2) = -((μ - (2 - √2)) * ((μ - 2) * (μ - (2 + √2)))) by linear_combination (2 - μ) * s2.2.2, neg_eq_zero, mul_eq_zero, mul_eq_zero, sub_eq_zero, sub_eq_zero, sub_eq_zero]
/-- Oblike iz prve in tretje vrstice; vse tri zadostijo tudi srednji vrstici −a₁ + (2 − μ)a₂ − a₃ = 0.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga2-oblike
besedilo: »Prva vrstica, $(2 - \mu)a_1 = a_2$, in tretja, $(2 - \mu)a_3 = a_2$, dasta oblike $(1; \sqrt{2}; 1)$, $(1; 0; -1)$ in $(1; -\sqrt{2}; 1)$.« -/
theorem korita_oblike (a₁ a₂ a₃ : ℝ) : (((2 - (2 - √2)) * a₁ = a₂ ∧ (2 - (2 - √2)) * a₃ = a₂ ∧ -a₁ + (2 - (2 - √2)) * a₂ - a₃ = 0) ↔ a₂ = √2 * a₁ ∧ a₃ = a₁) ∧ (((2 - 2) * a₁ = a₂ ∧ (2 - 2) * a₃ = a₂ ∧ -a₁ + (2 - 2) * a₂ - a₃ = 0) ↔ a₂ = 0 ∧ a₃ = -a₁) ∧
    (((2 - (2 + √2)) * a₁ = a₂ ∧ (2 - (2 + √2)) * a₃ = a₂ ∧ -a₁ + (2 - (2 + √2)) * a₂ - a₃ = 0) ↔ a₂ = -√2 * a₁ ∧ a₃ = a₁) := by
  obtain ⟨a, _, q⟩ := s2; have p : √2 ≠ 0 := by linarith
  refine ⟨⟨fun ⟨h1, h2, _⟩ => ⟨by linarith, mul_left_cancel₀ p (by linarith)⟩, fun ⟨h1, h2⟩ => ⟨by rw [h1]; ring, by rw [h1, h2]; ring, by rw [h1, h2]; linear_combination a₁ * q⟩⟩, ⟨fun ⟨h1, h2, h3⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ⟨by rw [h1]; ring, by rw [h1]; ring, by rw [h1, h2]; ring⟩⟩,
    ⟨fun ⟨h1, h2, _⟩ => ⟨by linarith, mul_left_cancel₀ p (by linarith)⟩, fun ⟨h1, h2⟩ => ⟨by rw [h1]; ring, by rw [h1, h2]; ring, by rw [h1, h2]; linear_combination a₁ * q⟩⟩⟩
/-- Projekcija začetnih hitrosti (v₀, 0, 0) na oblike pri M = m · 1.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga2-projekcija
besedilo: »Pri projekciji so imenovalci $\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_r$ po vrsti $4m$, $2m$, $4m$, števec je vsakič $mv_0$. Sledi $\dot\eta_1(0) = v_0/4$, $\dot\eta_2(0) = v_0/2$, $\dot\eta_3(0) = v_0/4$.« -/
theorem korita_projekcija (m v₀ : ℝ) (hm : 0 < m) (P : (Fin 3 → ℝ) → (Fin 3 → ℝ) → ℝ) (hP : ∀ a b, P a b = a ⬝ᵥ (m • (1 : Matrix (Fin 3) (Fin 3) ℝ)) *ᵥ b) :
    (P ![1, √2, 1] ![1, √2, 1] = 4 * m ∧ P ![1, 0, -1] ![1, 0, -1] = 2 * m ∧ P ![1, -√2, 1] ![1, -√2, 1] = 4 * m) ∧ (P ![1, √2, 1] ![v₀, 0, 0] = m * v₀ ∧ P ![1, 0, -1] ![v₀, 0, 0] = m * v₀ ∧ P ![1, -√2, 1] ![v₀, 0, 0] = m * v₀) ∧
    m * v₀ / (4 * m) = v₀ / 4 ∧ m * v₀ / (2 * m) = v₀ / 2 := by
  (have q := s2.2.2; have e : ∀ a b c d e f : ℝ, P ![a, b, c] ![d, e, f] = m * (a * d + b * e + c * f) := fun a b c d e f => by rw [hP, Matrix.smul_mulVec, Matrix.one_mulVec, dotProduct_smul, smul_eq_mul]; simp [dotProduct, Fin.sum_univ_three]); simp only [e]
  refine ⟨⟨by linear_combination m * q, by ring, by linear_combination m * q⟩, ⟨by ring, by ring, by ring⟩, by field_simp, by field_simp⟩
example := korita_projekcija 50 0.4 (by norm_num) _ fun _ _ => rfl
/-- Normalna koordinata z η(0) = 0 je η'(0)/ω · sin ωt.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga2-normalna
besedilo: »Vsaka normalna koordinata je $\eta_r = \dfrac{\dot\eta_r(0)}{\omega_r}\sin\omega_rt$. Za srednje korito je« -/
theorem korita_normalna (ω : ℝ) (hω : 0 < ω) (η v : ℝ → ℝ) (h : ∀ t, HasDerivAt η (v t) t ∧ HasDerivAt v (-ω ^ 2 * η t) t) (h0 : η 0 = 0) (t : ℝ) : η t = deriv η 0 / ω * sin (ω * t) := by rw [nihE hω h t, h0, (h 0).1.deriv]; ring
example := korita_normalna 1 one_pos sin cos (fun t => ⟨Real.hasDerivAt_sin t, (Real.hasDerivAt_cos t).congr_deriv (by ring)⟩) Real.sin_zero 1
/-- Odmik srednjega korita pri začetku x = 0, hitrosti (v₀, 0, 0): edina rešitev (ω₁² = (2 − √2)k/m, ω₃² = (2 + √2)k/m).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga2-x2
besedilo: »$$x_2 = \frac{\sqrt{2}\,v_0}{4}\left(\frac{\sin\omega_1t}{\omega_1} - \frac{\sin\omega_3t}{\omega_3}\right).$$« -/
theorem korita_x2 (m k v₀ ω₁ ω₃ : ℝ) (hm : 0 < m) (h1 : 0 < ω₁) (h3 : 0 < ω₃) (e1 : m * ω₁ ^ 2 = (2 - √2) * k) (e3 : m * ω₃ ^ 2 = (2 + √2) * k) (x₁ x₂ x₃ v₁ v₂ v₃ : ℝ → ℝ) (h : Korita m k x₁ x₂ x₃ v₁ v₂ v₃) (hx : x₁ 0 = 0 ∧ x₂ 0 = 0 ∧ x₃ 0 = 0)
    (hv : v₁ 0 = v₀ ∧ v₂ 0 = 0 ∧ v₃ 0 = 0) (t : ℝ) : x₂ t = √2 * v₀ / 4 * (sin (ω₁ * t) / ω₁ - sin (ω₃ * t) / ω₃) := by
  obtain ⟨w₁, w₂, w₃, h⟩ := h; have q := s2.2.2; have a := nihE h1 (x := fun t => (x₁ t + √2 * x₂ t) + x₃ t) (v := fun t => (v₁ t + √2 * v₂ t) + v₃ t) (fun t => by
    obtain ⟨⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩, c1, c2, c3⟩ := h t; refine ⟨(a1.fun_add (a2.const_mul _)).fun_add a3, ((b1.fun_add (b2.const_mul _)).fun_add b3).congr_deriv (mul_left_cancel₀ hm.ne' ?_)⟩; linear_combination c1 + √2 * c2 + c3 + (x₁ t + √2 * x₂ t + x₃ t) * e1 - k * x₂ t * q) t
  have b := nihE h3 (x := fun t => (x₁ t - √2 * x₂ t) + x₃ t) (v := fun t => (v₁ t - √2 * v₂ t) + v₃ t) (fun t => by
    obtain ⟨⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩, c1, c2, c3⟩ := h t; refine ⟨(a1.fun_sub (a2.const_mul _)).fun_add a3, ((b1.fun_sub (b2.const_mul _)).fun_add b3).congr_deriv (mul_left_cancel₀ hm.ne' ?_)⟩; linear_combination c1 - √2 * c2 + c3 + (x₁ t - √2 * x₂ t + x₃ t) * e3 - k * x₂ t * q) t
  obtain ⟨x1, x2, x3⟩ := hx; obtain ⟨y1, y2, y3⟩ := hv; simp only [x1, x2, x3, y1, y2, y3, mul_zero, add_zero, sub_zero, zero_mul, zero_add] at a b; have c : √2 * (2 * √2 * x₂ t) = √2 * (v₀ / ω₁ * sin (ω₁ * t) - v₀ / ω₃ * sin (ω₃ * t)) := by rw [← a, ← b]; ring
  (rw [show √2 * (2 * √2 * x₂ t) = 4 * x₂ t by linear_combination 2 * x₂ t * q] at c); linear_combination c / 4
/-- pomozno -/ theorem kor0 : Korita 1 1 (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0) (fun _ => 0) := by (have h := fun t : ℝ => hasDerivAt_const t (0 : ℝ)); exact ⟨_, _, _, fun t => ⟨⟨h t, h t, h t⟩, ⟨h t, h t, h t⟩, by norm_num, by norm_num, by norm_num⟩⟩
example := korita_x2 1 1 0 (√(2 - √2)) (√(2 + √2)) one_pos (Real.sqrt_pos.mpr (by linarith [s2.2.1])) (by positivity) (by rw [Real.sq_sqrt (by linarith [s2.2.1])]; ring) (by rw [Real.sq_sqrt (by positivity)]; ring) _ _ _ _ _ _ kor0 ⟨rfl, rfl, rfl⟩ ⟨rfl, rfl, rfl⟩ 1
/-- Amplitudi srednjega korita, z zaokroženimi vrednostmi in nezaokroženo (v metrih).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga2-amplitudi
besedilo: »Faktor pred oklepajem je $0{,}1414\,\mathrm{m/s}$, zato sta amplitudi $0{,}1414/15{,}31 \approx 0{,}00924$ in $0{,}1414/36{,}96 \approx 0{,}00383$ (v metrih). Torej $x_2 \approx 9{,}24\,\mathrm{mm}\,\sin\omega_1t$ $-\ 3{,}83\,\mathrm{mm}\,\sin\omega_3t$.« -/
theorem korita_amplitudi : |√2 * 0.40 / 4 - 0.1414| < 0.00005 ∧ |(0.1414 / 15.31 : ℝ) - 0.00924| < 0.000005 ∧ |(0.1414 / 36.96 : ℝ) - 0.00383| < 0.000005 ∧ |√2 * 0.40 / 4 / √(400 * (2 - √2)) - 0.00924| < 0.000005 ∧
    |√2 * 0.40 / 4 / √(400 * (2 + √2)) - 0.00383| < 0.000005 := by
  (obtain ⟨a, b, _⟩ := s2; obtain ⟨c, _, d⟩ := s3; rw [abs_lt] at c d; have c0 : 0 < √(400 * (2 - √2)) := by linarith [c.1]); have d0 : 0 < √(400 * (2 + √2)) := by linarith [d.1]
  refine ⟨abn (by linarith) (by linarith), abn (by norm_num) (by norm_num), abn (by norm_num) (by norm_num), abn (by rw [lt_div_iff₀ c0]; linarith [c.2]) (by rw [div_lt_iff₀ c0]; linarith [c.1]), abn (by rw [lt_div_iff₀ d0]; linarith [d.2]) (by rw [div_lt_iff₀ d0]; linarith [d.1])⟩
/-- Energija udarca in delež načinov ½(a_rᵀMa_r)η_r'(0)².
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga2-energija
besedilo: »(c) Vsa energija je $\frac{1}{2} \cdot 50 \cdot 0{,}40^2 = 4{,}0\,\mathrm{J}$. Načinu pripada $\frac{1}{2}\left(\mathbf a_r^{\mathsf T}\mathbf M\mathbf a_r\right)\dot\eta_r(0)^2$, kar da $1{,}0$; $2{,}0$ in $1{,}0\,\mathrm{J}$. Vsota se ujema.« -/
theorem korita_energija : (1 / 2 * 50 * 0.40 ^ 2 : ℝ) = 4.0 ∧ (1 / 2 * (4 * 50) * (0.40 / 4) ^ 2 : ℝ) = 1.0 ∧ (1 / 2 * (2 * 50) * (0.40 / 2) ^ 2 : ℝ) = 2.0 ∧ (1.0 + 2.0 + 1.0 : ℝ) = 4.0 := by norm_num

/-! ## Naloga 3 -/
/-- Enakosti iz dokaza ortogonalnosti.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga3-dokaz
besedilo: »Dokaz: iz $\mathbf K\mathbf a_r = \lambda_r\mathbf M\mathbf a_r$ in $\mathbf K\mathbf a_s = \lambda_s\mathbf M\mathbf a_s$ zaradi simetrije sledi $\lambda_r\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r = \mathbf a_s^{\mathsf T}\mathbf K\mathbf a_r = \lambda_s\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r$. Pri $\lambda_r \neq \lambda_s$ je zato $\mathbf a_s^{\mathsf T}\mathbf M\mathbf a_r = 0$.« -/
theorem naloga3_dokaz {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (hM : Mᵀ = M) (hK : Kᵀ = K) (cr cs : ℝ) (ar as : Fin n → ℝ) (h1 : K *ᵥ ar = cr • M *ᵥ ar) (h2 : K *ᵥ as = cs • M *ᵥ as) : cr * (as ⬝ᵥ M *ᵥ ar) = as ⬝ᵥ K *ᵥ ar ∧ as ⬝ᵥ K *ᵥ ar = cs * (as ⬝ᵥ M *ᵥ ar) ∧ (cr ≠ cs → as ⬝ᵥ M *ᵥ ar = 0) := by
  (refine ⟨by rw [h1, dotProduct_smul, smul_eq_mul], by rw [sim hK, h2, dotProduct_smul, smul_eq_mul, sim hM], fun h => ?_⟩); rw [sim hM]; exact (mul_eq_zero.mp (ort hM hK h1 h2)).resolve_left (sub_ne_zero.mpr h)
example := (naloga3_dokaz (n := 1) 1 0 (by simp) (by simp) 0 1 1 0 (by simp) (by simp)).2.2 zero_ne_one
/-- Izmerjeni obliki sta združljivi z masama 2 in 1.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga3-zdruzljivost
besedilo: »b) Združljivost: $2 \cdot 1 \cdot 1 + 1 \cdot 1 \cdot (-2) = 0$. Obliki sta ortogonalni glede na maso.« -/
theorem naloga3_zdruzljivost : ![1, 1] ⬝ᵥ (!![2, 0; 0, 1]) *ᵥ ![1, -2] = (2 * 1 * 1 + 1 * 1 * -2 : ℝ) ∧ (2 * 1 * 1 + 1 * 1 * -2 : ℝ) = 0 := by exact ⟨by rw [d2]; norm_num, by norm_num⟩
/-- Zahtevi K a = ω² M a za obe obliki.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga3-zahtevi
besedilo: »Prva oblika zahteva $\mathbf K(1; 1)^{\mathsf T} = 100\,(2; 1)^{\mathsf T} = (200; 100)^{\mathsf T}$, druga $\mathbf K(1; -2)^{\mathsf T} = 400\,(2; -2)^{\mathsf T} = (800; -800)^{\mathsf T}$.« -/
theorem naloga3_zahtevi (K : Matrix (Fin 2) (Fin 2) ℝ) : (K *ᵥ ![1, 1] = (100 : ℝ) • (!![2, 0; 0, 1]) *ᵥ ![1, 1] ↔ K *ᵥ ![1, 1] = ![200, 100]) ∧ (K *ᵥ ![1, -2] = (400 : ℝ) • (!![2, 0; 0, 1]) *ᵥ ![1, -2] ↔ K *ᵥ ![1, -2] = ![800, -800]) := by
  rw [(m2 2 0 0 1 1 1 2 1).mpr ⟨by norm_num, by norm_num⟩, (m2 2 0 0 1 1 (-2) 2 (-2)).mpr ⟨by norm_num, by norm_num⟩]
  (rw [show ((100 : ℝ) • ![2, 1] : Fin 2 → ℝ) = ![200, 100] by ext i; fin_cases i <;> norm_num, show ((400 : ℝ) • ![2, -2] : Fin 2 → ℝ) = ![800, -800] by ext i; fin_cases i <;> norm_num]); exact ⟨Iff.rfl, Iff.rfl⟩
/-- Zahtevi določata K enolično.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga3-matrika
besedilo: »Prva vrstica: $K_{11} + K_{12} = 200$ in $K_{11} - 2K_{12} = 800$, torej $K_{12} = -200$ in $K_{11} = 400$. Druga vrstica: $K_{21} + K_{22} = 100$ in $K_{21} - 2K_{22} = -800$, torej $K_{22} = 300$ in $K_{21} = -200$ (vse v $\mathrm{N/m}$).« -/
theorem naloga3_matrika (p q r s : ℝ) : ((!![p, q; r, s]) *ᵥ ![1, 1] = ![200, 100] ∧ (!![p, q; r, s]) *ᵥ ![1, -2] = ![800, -800] ↔ (p + q = 200 ∧ p - 2 * q = 800) ∧ r + s = 100 ∧ r - 2 * s = -800) ∧
    ((p + q = 200 ∧ p - 2 * q = 800) ∧ r + s = 100 ∧ r - 2 * s = -800 ↔ (q = -200 ∧ p = 400) ∧ s = 300 ∧ r = -200) := by
  rw [m2, m2]; constructor
  · constructor
    (rintro ⟨⟨a, b⟩, c, d⟩; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩); (rintro ⟨⟨a, b⟩, c, d⟩; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩)
  · constructor
    (rintro ⟨⟨a, b⟩, c, d⟩; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩); (rintro ⟨⟨a, b⟩, c, d⟩; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩)
/-- pomozno -/ theorem d4 (c x : ℝ) : HasDerivAt (fun x => c * x ^ 4) (4 * c * x ^ 3) x ∧ HasDerivAt (fun x => 4 * c * x ^ 3) (12 * c * x ^ 2) x := ⟨((hasDerivAt_pow 4 x).const_mul c).congr_deriv (by push_cast; ring), ((hasDerivAt_pow 3 x).const_mul (4 * c)).congr_deriv (by push_cast; ring)⟩
/-- V = cq⁴, c > 0: V''(0) = 0, a je v 0 strogi minimum in lega je stabilna (za vsak ε obstaja δ), torej trditev iz naloge ne drži.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#naloga3-stabilna
besedilo: »Pri $V = cq^4$ s $c > 0$ je v $q_0 = 0$ drugi odvod nič, a ima $V$ tam strogi minimum, zato je lega stabilna.« -/
theorem naloga3_stabilna (c m : ℝ) (hc : 0 < c) (hm : 0 < m) : deriv (deriv fun x => c * x ^ 4) 0 = 0 ∧ (∀ x : ℝ, x ≠ 0 → c * 0 ^ 4 < c * x ^ 4) ∧ ∀ ε > 0, ∃ δ > 0, ∀ q v w : ℝ → ℝ,
    (∀ t, HasDerivAt q (v t) t) → (∀ t, HasDerivAt v (w t) t) → (∀ t, m * w t = -(4 * c * q t ^ 3)) → |q 0| < δ → |v 0| < δ → ∀ t ≥ 0, |q t| < ε := by
  (have p : ∀ x : ℝ, x ≠ 0 → c * 0 ^ 4 < c * x ^ 4 := fun x hx => by rw [show c * 0 ^ 4 = (0 : ℝ) by ring]; positivity); refine ⟨?_, p, ?_⟩
  · rw [show deriv (fun x => c * x ^ 4) = fun x => 4 * c * x ^ 3 from funext fun x => (d4 c x).1.deriv, (d4 c 0).2.deriv]; ring
  · (have := (stabilna m 0 1 hm one_pos (fun x => c * x ^ 4) (fun x => 4 * c * x ^ 3) (fun x => (d4 c x).1) (fun x hx _ => p x hx)).2); simpa only [sub_zero] using this
example := naloga3_stabilna 1 1 one_pos one_pos

/-! ## Drugače in kviz -/
/-- Prvi korak: iz ugibanja (1; 1) dobimo odklona 5 in 8, oblika (0,625; 1).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#korak-1
besedilo: »Ugibamo $(1; 1)$. Odklona sta $5 \cdot 800/800 = 5$ in $5 + 3 = 8$. Nova oblika je $(0{,}625; 1)$.« -/
theorem korak1 : (5 * (200 * 1 + 600 * 1) / 800 : ℝ) = 5 * 800 / 800 ∧ (5 * 800 / 800 : ℝ) = 5 ∧ (5 + 3 * 1 : ℝ) = 8 ∧ (5 / 8 : ℝ) = 0.625 := by norm_num
/-- Zaporedje oblik (x_n; 1), x_(n+1) = p/(p + 3) s p = 5(200 x_n + 600)/800, gre iz vsakega začetka x₀ > 0 proti 0,6 (napaka se vsakič zmanjša vsaj 13-krat); oblika (0,6; 1) se poustvari z istim faktorjem 7,5.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#korak-ustali
besedilo: »Oblika se ustali pri $(0{,}6; 1)$. Lastni način je torej oblika, ki jo lastne vztrajnostne sile natanko poustvarijo.« -/
theorem korak_ustali (x : ℕ → ℝ) (h0 : 0 < x 0) (h : ∀ n, x (n + 1) = 5 * (200 * x n + 600 * 1) / 800 / (5 * (200 * x n + 600 * 1) / 800 + 3 * 1)) : Filter.Tendsto x Filter.atTop (nhds 0.6) ∧ (5 * (200 * 0.6 + 600 * 1) / 800 : ℝ) = 7.5 * 0.6 ∧ (5 * (200 * 0.6 + 600 * 1) / 800 + 3 * 1 : ℝ) = 7.5 * 1 := by
  have p : ∀ n, 0 < x n := fun n => by
    induction n with
    | zero => exact h0
    | succ n i => rw [h]; positivity
  have e : ∀ n, |x n - 0.6| ≤ |x 0 - 0.6| * (1 / 13) ^ n := fun n => by
    induction n with
    | zero => simp
    | succ n i =>
      (have q := p n; have r : x (n + 1) - 0.6 = (x n - 0.6) * (2 / (5 * x n + 27)) := by rw [h]; field_simp; ring); have s : 2 / (5 * x n + 27) ≤ 1 / 13 := by rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith
      (rw [r, abs_mul, abs_of_pos (show 0 < 2 / (5 * x n + 27) by positivity), pow_succ, ← mul_assoc]); exact mul_le_mul i s (by positivity) (by positivity)
  (refine ⟨?_, by norm_num, by norm_num⟩); have t := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 13 : ℝ)) (by norm_num) (by norm_num)).const_mul |x 0 - 0.6|
  rw [mul_zero] at t; exact tendsto_iff_norm_sub_tendsto_zero.mpr (squeeze_zero (fun n => norm_nonneg _) e t)
example := korak_ustali (fun _ => 0.6) (by norm_num) fun _ => by norm_num
/-- Rayleighov kvocient R(a) = aᵀKa/(aᵀMa). -/
noncomputable def Ray {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (a : Fin n → ℝ) : ℝ := (a ⬝ᵥ K *ᵥ a) / (a ⬝ᵥ M *ᵥ a)
/-- Za pravo obliko (K a = ω² M a, aᵀMa ≠ 0) je R(a) = ω².
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#rayleigh
besedilo: »$$R(\mathbf a) = \frac{\mathbf a^{\mathsf T}\mathbf K\mathbf a}{\mathbf a^{\mathsf T}\mathbf M\mathbf a}.$$« -/
theorem rayleigh {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (a : Fin n → ℝ) (h : a ⬝ᵥ M *ᵥ a ≠ 0) (c : ℝ) (ha : K *ᵥ a = c • M *ᵥ a) : Ray M K a = (a ⬝ᵥ K *ᵥ a) / (a ⬝ᵥ M *ᵥ a) ∧ Ray M K a = c := by refine ⟨rfl, ?_⟩; unfold Ray; rw [ha, dotProduct_smul, smul_eq_mul, mul_div_cancel_right₀ _ h]
example := rayleigh (n := 1) 1 1 1 ((e1p 1 one_ne_zero).ne') 1 (by simp)
/-- Za a = Σ c_r a_r z normiranimi, glede na maso ortogonalnimi oblikami je R uteženo povprečje kvadratov frekvenc, zato je najmanjši ω² spodnja meja za R (ugibana oblika da zgornjo mejo).
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#rayleigh-povprecje
besedilo: »Zaradi ortogonalnosti je $R = \sum_r c_r^2\omega_r^2/\sum_r c_r^2$, torej uteženo povprečje kvadratov lastnih frekvenc. Zato vsaka ugibana oblika da zgornjo mejo za $\omega_1^2$, enakost velja pri pravi obliki.« -/
theorem rayleigh_povprecje {n : ℕ} (M K : Matrix (Fin n) (Fin n) ℝ) (a : Fin n → Fin n → ℝ) (w c : Fin n → ℝ) (ha : ∀ r, K *ᵥ a r = w r • M *ᵥ a r) (ho : ∀ r s, a r ⬝ᵥ M *ᵥ a s = if r = s then 1 else 0) (hc : c ≠ 0) (i : Fin n) (hi : ∀ r, w i ≤ w r) :
    Ray M K (∑ r, c r • a r) = (∑ r, c r ^ 2 * w r) / ∑ r, c r ^ 2 ∧ w i ≤ Ray M K (∑ r, c r • a r) ∧ Ray M K (a i) = w i := by
  have eM : (∑ r, c r • a r) ⬝ᵥ M *ᵥ (∑ r, c r • a r) = ∑ r, c r ^ 2 := by
    simp only [Matrix.mulVec_sum, Matrix.mulVec_smul, sum_dotProduct, dotProduct_sum, smul_dotProduct, dotProduct_smul, ho, smul_eq_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]; exact Finset.sum_congr rfl fun r _ => (sq _).symm
  have eK : (∑ r, c r • a r) ⬝ᵥ K *ᵥ (∑ r, c r • a r) = ∑ r, c r ^ 2 * w r := by
    simp only [Matrix.mulVec_sum, Matrix.mulVec_smul, sum_dotProduct, dotProduct_sum, smul_dotProduct, dotProduct_smul, ha, ho, smul_eq_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]; exact Finset.sum_congr rfl fun r _ => by ring
  (obtain ⟨j, hj⟩ := Function.ne_iff.mp hc; have p : 0 < ∑ r, c r ^ 2 := Finset.sum_pos' (fun r _ => sq_nonneg _) ⟨j, Finset.mem_univ _, sq_pos_of_ne_zero hj⟩); have e : Ray M K (∑ r, c r • a r) = (∑ r, c r ^ 2 * w r) / ∑ r, c r ^ 2 := by unfold Ray; rw [eM, eK]
  ((refine ⟨e, ?_, (rayleigh M K (a i) (by rw [ho]; simp) (w i) (ha i)).2⟩); rw [e, le_div_iff₀ p, Finset.mul_sum]); exact Finset.sum_le_sum fun r _ => by have := mul_le_mul_of_nonneg_left (hi r) (sq_nonneg (c r)); linarith
example := rayleigh_povprecje (n := 1) 1 1 (fun _ => 1) (fun _ => 1) (fun _ => 1) (fun _ => by simp) (fun r s => by rw [Subsingleton.elim r s]; simp [dotProduct]) (fun h => by simpa using congrFun h 0) 0 fun _ => le_rfl
/-- Ventilator: R(1; 3) = 3,2 · 10⁶/420 ≈ 7619, √R ≈ 87,3 namesto 100√(3/4) ≈ 86,6; napaka frekvence je pod odstotkom. Prava oblika je (1; 4), odstopanje R(1; x) − ω₁² pa je sorazmerno z (x − 4)², torej drugega reda.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#rayleigh-ventilator
besedilo: »Pri ventilatorju iz Primera 2 je prava oblika prvega načina $(1; 4)$. Če ugibamo $(1; 3)$, je $R = 3{,}2 \cdot 10^6/420 \approx 7619\,\mathrm{s^{-2}}$ in $\omega \approx 87{,}3\,\mathrm{s^{-1}}$ namesto $86{,}6\,\mathrm{s^{-1}}$. Razmerje odmikov je zgrešeno za četrtino, frekvenca za manj kot odstotek, ker je napaka $R$ drugega reda v napaki oblike.« -/
theorem rayleigh_ventilator : Ray (!![240, 0; 0, 20]) (!![2600000, -200000; -200000, 200000]) ![1, 3] = 3.2 * 10 ^ 6 / 420 ∧ |(3.2 * 10 ^ 6 / 420 : ℝ) - 7619| < 0.5 ∧ |√(3.2 * 10 ^ 6 / 420) - 87.3| < 0.05 ∧ |100 * √(3 / 4) - 86.6| < 0.05 ∧
    √(3.2 * 10 ^ 6 / 420) < 1.01 * (100 * √(3 / 4)) ∧ (3 / 4 : ℝ) = 1 - 1 / 4 ∧ (!![2600000, -200000; -200000, 200000]) *ᵥ ![(1 : ℝ), 4] = (100 * √(3 / 4)) ^ 2 • (!![(240 : ℝ), 0; 0, 20]) *ᵥ ![(1 : ℝ), 4] ∧
    ∀ x : ℝ, Ray (!![240, 0; 0, 20]) (!![2600000, -200000; -200000, 200000]) ![1, x] - (100 * √(3 / 4)) ^ 2 = 50000 / (240 + 20 * x ^ 2) * (x - 4) ^ 2 := by
  (have a := sqm (x := 3.2 * 10 ^ 6 / 420) (a := 87.28) (b := 87.29) (by norm_num) (by norm_num) (by norm_num) (by norm_num)); have b := sqm (x := 3 / 4) (a := 0.866) (b := 0.8661) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c : (100 * √(3 / 4)) ^ 2 = (7500 : ℝ) := by rw [mul_pow, Real.sq_sqrt (by norm_num)]; norm_num
  refine ⟨by unfold Ray; rw [d2, d2]; norm_num, abn (by norm_num) (by norm_num), abn (by linarith [a.1]) (by linarith [a.2]), abn (by linarith [b.1]) (by linarith [b.2]), by linarith [a.2, b.1], by norm_num, ?_, fun x => ?_⟩
  · rw [c, (m2 240 0 0 20 1 4 240 80).mpr ⟨by norm_num, by norm_num⟩, show ((7500 : ℝ) • ![240, 80] : Fin 2 → ℝ) = ![1800000, 600000] by ext i; fin_cases i <;> norm_num, m2]; norm_num
  · (have : 240 + 20 * x ^ 2 ≠ 0 := by positivity); unfold Ray; rw [c, d2, d2, show 1 * (240 * 1 + 0 * x) + x * (0 * 1 + 20 * x) = 240 + 20 * x ^ 2 by ring]; field_simp; ring
/-- Ob prvem zastoju t = 4 s je počasni faktor prvič nič, kar da ω₂ = 3 + π/4.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#kviz-visja
besedilo: »Ob prvem zastoju je $(\omega_2 - \omega_1)t = \pi$. Zato je $\omega_2 = 3{,}00 + \pi/4 \approx 3{,}79\,\mathrm{s^{-1}}$.« -/
theorem kviz_visja (ω₂ : ℝ) (h : 3 < ω₂) : (IsLeast {t : ℝ | 0 < t ∧ cos ((ω₂ - 3) * t / 2) = 0} 4 ↔ (ω₂ - 3) * 4 = π) ∧ ((ω₂ - 3) * 4 = π ↔ ω₂ = 3 + π / 4) ∧ |3 + π / 4 - 3.79| < 0.005 := by
  (have a := Real.pi_gt_d6; have b := Real.pi_lt_d6; have k := prvaN (d := ω₂ - 3) (by linarith)); refine ⟨?_, ⟨fun h => by linarith, fun h => by rw [h]; ring⟩, abn (by linarith) (by linarith)⟩
  (rw [mul_comm (ω₂ - 3) 4, ← eq_div_iff (by linarith)]); exact ⟨fun h => h.unique k, fun h => by rw [h]; exact k⟩
example := kviz_visja 4 (by norm_num)
/-- Pri x_A > x_B je sila cevi na A negativna.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#kviz-sila-cevi
besedilo: »Če je $x_A > x_B$, cev vleče A nazaj, v negativno smer; predznak je pravilen.« -/
theorem kviz_sila (kv xA xB : ℝ) (h : 0 < kv) (hx : xB < xA) : -kv * (xA - xB) < 0 := by nlinarith [mul_pos h (sub_pos.mpr hx)]
example := kviz_sila 1 1 0 one_pos one_pos
/-- Pravilna enačba za B da simetrično matriko K; z napačnim predznakom (−k_v(x_A − x_B) pri B) je matrika simetrična le, če je k_v = 0.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#kviz-pravilno
besedilo: »Pravilno je $m\ddot x_B = -kx_B - k_v(x_B - x_A)$. Znak napake je tudi nesimetrična matrika $\mathbf K$.« -/
theorem kviz_pravilno (k kv xA xB : ℝ) : ((!![k + kv, -kv; -kv, k + kv]) *ᵥ ![xA, xB] = ![-(-k * xA - kv * (xA - xB)), -(-k * xB - kv * (xB - xA))]) ∧ (!![k + kv, -kv; -kv, k + kv])ᵀ = !![k + kv, -kv; -kv, k + kv] ∧
    ((!![k + kv, -kv; kv, k - kv]) *ᵥ ![xA, xB] = ![-(-k * xA - kv * (xA - xB)), -(-k * xB - kv * (xA - xB))]) ∧ ((!![k + kv, -kv; kv, k - kv])ᵀ = !![k + kv, -kv; kv, k - kv] ↔ kv = 0) := by
  refine ⟨(m2 _ _ _ _ _ _ _ _).mpr ⟨by ring, by ring⟩, by ext i j; fin_cases i <;> fin_cases j <;> rfl, (m2 _ _ _ _ _ _ _ _).mpr ⟨by ring, by ring⟩, ⟨fun h => ?_, fun h => ?_⟩⟩
  (have := congrFun (congrFun h 0) 1; simp at this; linarith); (rw [h]; ext i j; fin_cases i <;> fin_cases j <;> simp)
/-- Kvadrati frekvenc štirih gibanj: brez sten (K = k(1, −1; −1, 1)) obliki (1; 1), (1; −1) z 0 in 2k/m, s stenama (K = k(2, −1; −1, 2)) pa k/m in 3k/m.
trditev: UNI-ULFS-DINAMIKA/majhna-nihanja#kviz-razvrstitev
besedilo: »Kvadrati frekvenc so $0$, $k/m$, $2k/m$ in $3k/m$. Pri nasprotnem nihanju se srednja vzmet deformira za dvojni odmik.« -/
theorem kviz_razvrstitev (m k : ℝ) (hm : 0 < m) (hk : 0 < k) : (Oblika (!![m, 0; 0, m]) (!![k, -k; -k, k]) 0 ![1, 1] ∧ Oblika (!![m, 0; 0, m]) (!![2 * k, -k; -k, 2 * k]) (k / m) ![1, 1] ∧ Oblika (!![m, 0; 0, m]) (!![k, -k; -k, k]) (2 * k / m) ![1, -1] ∧
    Oblika (!![m, 0; 0, m]) (!![2 * k, -k; -k, 2 * k]) (3 * k / m) ![1, -1]) ∧ 0 < k / m ∧ k / m < 2 * k / m ∧ 2 * k / m < 3 * k / m ∧ ∀ x : ℝ, x - -x = 2 * x := by
  have o : ∀ (p q c x : ℝ), p + q * x = c * m → q + p * x = c * m * x → Oblika (!![m, 0; 0, m]) (!![p, q; q, p]) c ![1, x] := fun p q c x h1 h2 => by
    ((refine ⟨fun h => by simpa using congrFun h 0, ?_⟩); rw [(m2 m 0 0 m 1 x m (m * x)).mpr ⟨by ring, by ring⟩, show (c • ![m, m * x] : Fin 2 → ℝ) = ![c * m, c * m * x] by ext i; fin_cases i <;> simp; ring, m2]); exact ⟨by linarith, by linarith⟩
  refine ⟨⟨o _ _ _ _ (by ring) (by ring), o _ _ _ _ (by field_simp; ring) (by field_simp; ring), o _ _ _ _ (by field_simp; ring) (by field_simp; ring), o _ _ _ _ (by field_simp; ring) (by field_simp; ring)⟩, by positivity, div_lt_div_of_pos_right (by linarith) hm, div_lt_div_of_pos_right (by linarith) hm, fun x => by ring⟩
example := kviz_razvrstitev 1 1 one_pos one_pos

end Evklid.Lekcije.UNI_ULFS_DINAMIKA.MajhnaNihanja
