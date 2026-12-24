/-
vir: content/lessons/FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila.md
sha256: e09302a0ebe3681707cc22577230cb69b565128872257e60c0d9d8b74274d9b9
Model: vektorji so trojice realnih števil v desnosučnem pravokotnem sistemu, `⨯₃` je vektorski, `⬝ᵥ` skalarni produkt, `velikost u` = √(u·u).
Količine so realna števila v osnovnih enotah SI. Magnetna sila je `sila q v B` = q·(v × B) (Lorentzova sila, tu definicija). `Gibanje` pove,
da je hitrost odvod lege, pospešek odvod hitrosti in da je m·a enako magnetni sili (2. Newtonov zakon, druge sile ne delujejo), polje je
homogeno. `Krozi q B m r v t` (q > 0 je velikost naboja) pove, da pri v ⊥ B magnetna sila qvB daje silo proti središču m·v²/r, obseg pa je 2πr = v·t.
Pravilo desne roke je v Leanu orientacija vektorskega produkta. Zaokroženi rezultati so dokazani z mejami na zapisana mesta.
Ni v Leanu: goli zapis definicije vektorja sile, enota tesla, polje ravnega vodnika kot zakon (uporabljeno je kot predpostavka), vrednosti
konstant, zgodovina, polarni sij, ciklotron, risbi, simulacija, da ioni res zadenejo detektor po polkrogu, vrstni red in napačni korak v kvizu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_SS.MagnetnoPoljeInLorentzovaSila

open Real Matrix

/-- Magnetna sila na naboj `q` s hitrostjo `v` v polju `B`. -/
def sila (q : ℝ) (v B : Fin 3 → ℝ) : Fin 3 → ℝ := q • (v ⨯₃ B)

/-- Velikost vektorja. -/
noncomputable def velikost (u : Fin 3 → ℝ) : ℝ := √(u ⬝ᵥ u)

/-- Gibanje delca z nabojem `q` in maso `m` samo pod vplivom magnetne sile: lega `x`, hitrost `v`, pospešek `a`. -/
def Gibanje (q m : ℝ) (B : Fin 3 → ℝ) (x v a : ℝ → Fin 3 → ℝ) : Prop :=
  (∀ t i, HasDerivAt (fun t => x t i) (v t i) t) ∧ (∀ t i, HasDerivAt (fun t => v t i) (a t i) t) ∧
    ∀ t, m • a t = sila q (v t) B

/-- Kroženje pravokotno na polje: magnetna sila je sila proti središču, v času `t` delec opiše obseg kroga. -/
def Krozi (q B m r v t : ℝ) : Prop :=
  0 < q ∧ 0 < B ∧ 0 < m ∧ 0 < r ∧ 0 < v ∧ 0 < t ∧ q * v * B = m * v ^ 2 / r ∧ v * t = 2 * π * r

/-- Komponente magnetne sile.
pomozno -/
theorem sila_komponente (q : ℝ) (v B : Fin 3 → ℝ) : sila q v B 0 = q * (v 1 * B 2 - v 2 * B 1) ∧
    sila q v B 1 = q * (v 2 * B 0 - v 0 * B 2) ∧ sila q v B 2 = q * (v 0 * B 1 - v 1 * B 0) := by
  simp [sila, cross_apply]

/-- Skalarni produkt po komponentah.
pomozno -/
theorem skalarni (u w : Fin 3 → ℝ) : u ⬝ᵥ w = u 0 * w 0 + u 1 * w 1 + u 2 * w 2 := by
  simp [dotProduct, Fin.sum_univ_three]

/-- Sila je pravokotna na hitrost in na polje.
pomozno -/
theorem pravokotna (q : ℝ) (v B : Fin 3 → ℝ) : sila q v B ⬝ᵥ v = 0 ∧ sila q v B ⬝ᵥ B = 0 := by
  obtain ⟨h0, h1, h2⟩ := sila_komponente q v B
  rw [skalarni, skalarni, h0, h1, h2]
  constructor <;> ring

/-- Kvadrat velikosti je skalarni produkt s seboj.
pomozno -/
theorem velikost_sq (u : Fin 3 → ℝ) : velikost u ^ 2 = u ⬝ᵥ u := by
  refine Real.sq_sqrt ?_
  rw [skalarni]; nlinarith [mul_self_nonneg (u 0), mul_self_nonneg (u 1), mul_self_nonneg (u 2)]

/-- Velikost magnetne sile; kot α med v in B je določen s skalarnim produktom.
pomozno -/
theorem sila_velikost {q α : ℝ} {v B : Fin 3 → ℝ} (h0 : 0 ≤ α) (hp : α ≤ π)
    (hα : v ⬝ᵥ B = velikost v * velikost B * cos α) : velikost (sila q v B) = |q| * velikost v * velikost B * sin α := by
  have hs : 0 ≤ sin α := sin_nonneg_of_nonneg_of_le_pi h0 hp
  have hv : 0 ≤ velikost v := Real.sqrt_nonneg _
  have hB : 0 ≤ velikost B := Real.sqrt_nonneg _
  have e : sila q v B ⬝ᵥ sila q v B = (|q| * velikost v * velikost B * sin α) ^ 2 := by
    have e1 : sila q v B ⬝ᵥ sila q v B = q ^ 2 * ((v ⬝ᵥ v) * (B ⬝ᵥ B) - (v ⬝ᵥ B) ^ 2) := by
      obtain ⟨h0, h1, h2⟩ := sila_komponente q v B
      rw [skalarni (sila q v B), h0, h1, h2, skalarni, skalarni, skalarni]
      ring
    rw [e1, hα, ← velikost_sq, ← velikost_sq, mul_pow]
    linear_combination -(q ^ 2 * velikost v ^ 2 * velikost B ^ 2) * sin_sq_add_cos_sq α -
      velikost v ^ 2 * velikost B ^ 2 * sin α ^ 2 * sq_abs q
  rw [velikost, e, Real.sqrt_sq (by positivity)]

/-- Priča za kot 90°: v = (1, 0, 0), B = (0, 0, 1).
pomozno -/
theorem kot_prica : (![1, 0, 0] : Fin 3 → ℝ) ⬝ᵥ ![0, 0, 1] = velikost ![1, 0, 0] * velikost ![0, 0, 1] * cos (π / 2) := by
  simp

/-! ## Lorentzova sila -/

/-- Na mirujoč naboj in na naboj, ki leti vzdolž silnic, ni sile; če sila ni nič, hitrost ni vzporedna s poljem; sila je pravokotna na B in na v.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#sila-sele-pri-sekanju
besedilo: »Mirujoč naboj v polju magneta ne čuti ničesar. Naboj, ki leti vzporedno s silnicami, prav tako ne. Sila se pojavi šele, ko naboj silnice seka, in kaže **pravokotno** na silnice in na hitrost hkrati.« -/
theorem sila_sele_pri_sekanju (q : ℝ) (B : Fin 3 → ℝ) : sila q 0 B = 0 ∧ (∀ k : ℝ, sila q (k • B) B = 0) ∧
    (∀ v, sila q v B ≠ 0 → v ≠ 0 ∧ ∀ k : ℝ, v ≠ k • B) ∧ ∀ v, sila q v B ⬝ᵥ B = 0 ∧ sila q v B ⬝ᵥ v = 0 := by
  have h1 : ∀ k : ℝ, sila q (k • B) B = 0 := fun k => by simp [sila]
  have h0 : sila q 0 B = 0 := by simp [sila]
  refine ⟨h0, h1, fun v hv => ⟨?_, ?_⟩, fun v => ⟨(pravokotna q v B).2, (pravokotna q v B).1⟩⟩
  · rintro rfl; exact hv h0
  · rintro k rfl; exact hv (h1 k)

example := (sila_sele_pri_sekanju 1 (![0, 0, 1])).2.2.1 (![1, 0, 0]) (fun h => by
  have h1 := congrFun h 1
  rw [(sila_komponente _ _ _).2.1] at h1
  norm_num at h1)

/-- Velikost vektorja q·v × B; α ∈ [0, π] je kot med vektorjema, naboj q je lahko tudi negativen.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#velikost-sile
besedilo: »$$F = |q| v B \sin\alpha$$« -/
theorem velikost_sile (q α : ℝ) (v B : Fin 3 → ℝ) (h0 : 0 ≤ α) (hp : α ≤ π)
    (hα : v ⬝ᵥ B = velikost v * velikost B * cos α) : velikost (sila q v B) = |q| * velikost v * velikost B * sin α :=
  sila_velikost h0 hp hα

example := velikost_sile (-1) (π / 2) (![1, 0, 0]) (![0, 0, 1]) (by positivity) (by linarith [Real.pi_pos]) kot_prica

/-- Sila na nasproten naboj je nasprotni vektor.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#negativen-naboj
besedilo: »Na negativen naboj, na primer elektron, kaže sila ravno nasprotno.« -/
theorem negativen_naboj (q : ℝ) (v B : Fin 3 → ℝ) : sila (-q) v B = -sila q v B := by simp [sila]

/-- Mirujoč naboj: električna sila qE v polju E ≠ 0 deluje, magnetna je nič.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#tabela-mirujoc
besedilo: »| mirujoč naboj | deluje | ne deluje |« -/
theorem tabela_mirujoc (q : ℝ) (E B : Fin 3 → ℝ) (hq : q ≠ 0) (hE : E ≠ 0) : q • E ≠ 0 ∧ sila q 0 B = 0 :=
  ⟨smul_ne_zero hq hE, by simp [sila]⟩

example := tabela_mirujoc 1 (![1, 0, 0]) 0 one_ne_zero (fun h => by simpa using congrFun h 0)

/-- Električna sila je večkratnik polja, magnetna je pravokotna na hitrost in polje.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#tabela-smer
besedilo: »| smer | vzdolž $\vec E$ | pravokotno na $\vec v$ in $\vec B$ |« -/
theorem tabela_smer (q : ℝ) (E v B : Fin 3 → ℝ) : (∃ k : ℝ, q • E = k • E) ∧ sila q v B ⬝ᵥ v = 0 ∧ sila q v B ⬝ᵥ B = 0 :=
  ⟨⟨q, rfl⟩, pravokotna q v B⟩

/-- Pri gibanju pod magnetno silo je v·v stalen.
pomozno -/
theorem hitrost_stalna {q m : ℝ} {B : Fin 3 → ℝ} {x v a : ℝ → Fin 3 → ℝ} (hm : 0 < m) (h : Gibanje q m B x v a) (t t' : ℝ) :
    v t ⬝ᵥ v t = v t' ⬝ᵥ v t' := by
  obtain ⟨-, hv, hF⟩ := h
  have hd : ∀ t, HasDerivAt (fun t => v t ⬝ᵥ v t) 0 t := fun t => by
    have e : ∀ t, v t ⬝ᵥ v t = v t 0 * v t 0 + v t 1 * v t 1 + v t 2 * v t 2 := fun t => skalarni _ _
    simp only [e]
    refine ((((hv t 0).mul (hv t 0)).add ((hv t 1).mul (hv t 1))).add ((hv t 2).mul (hv t 2))).congr_deriv ?_
    have hp := (pravokotna q (v t) B).1
    rw [← hF t, smul_dotProduct, skalarni, smul_eq_mul] at hp
    have := (mul_eq_zero.mp hp).resolve_left hm.ne'
    linarith
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t t'

/-- Priča: vijačnica s polmerom 1 v polju (0, 0, 1), q = m = 1.
pomozno -/
theorem gibanje_prica : Gibanje 1 1 ![0, 0, 1] (fun t => ![sin t, cos t, t]) (fun t => ![cos t, -sin t, 1])
    (fun t => ![-sin t, -cos t, 0]) := by
  refine ⟨fun t i => ?_, fun t i => ?_, fun t => ?_⟩
  · fin_cases i
    · exact hasDerivAt_sin t
    · exact hasDerivAt_cos t
    · exact hasDerivAt_id t
  · fin_cases i
    · exact hasDerivAt_cos t
    · exact (hasDerivAt_sin t).neg
    · exact hasDerivAt_const t 1
  · obtain ⟨h0, h1, h2⟩ := sila_komponente 1 ![cos t, -sin t, 1] ![0, 0, 1]
    ext i
    fin_cases i
    · simp only [Fin.zero_eta]; rw [h0]; simp
    · simp only [Fin.mk_one]; rw [h1]; simp
    · simp only [Fin.reduceFinMk]; rw [h2]; simp

/-- Moč magnetne sile F·v je v vsakem trenutku nič, kinetična energija in velikost hitrosti sta stalni.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#magnetna-ne-opravi-dela
besedilo: »Sila je ves čas pravokotna na hitrost, zato ne opravlja dela in kinetična energija se ne spremeni. Polje spreminja le **smer** hitrosti, njena velikost ostane enaka.« -/
theorem magnetna_ne_opravi_dela (q m : ℝ) (B : Fin 3 → ℝ) (x v a : ℝ → Fin 3 → ℝ) (hm : 0 < m) (h : Gibanje q m B x v a)
    (t t' : ℝ) : (m • a t) ⬝ᵥ v t = 0 ∧ 1 / 2 * m * velikost (v t) ^ 2 = 1 / 2 * m * velikost (v t') ^ 2 ∧
      velikost (v t) = velikost (v t') := by
  have e := hitrost_stalna hm h t t'
  refine ⟨by rw [h.2.2 t]; exact (pravokotna _ _ _).1, by rw [velikost_sq, velikost_sq, e], by rw [velikost, velikost, e]⟩

example := magnetna_ne_opravi_dela 1 1 _ _ _ _ one_pos gibanje_prica 0 1

/-! ## Kroženje -/

/-- Gibanje v polju vzdolž osi z: hitrost vzdolž polja je stalna, pravokotna komponenta ima stalno velikost u in tir je v pravokotni smeri krožnica s polmerom mu/(|q|B).
pomozno -/
theorem tir {q m b u : ℝ} {x v a : ℝ → Fin 3 → ℝ} (hq : q ≠ 0) (hm : 0 < m) (hb : 0 < b)
    (h : Gibanje q m ![0, 0, b] x v a) (hu : u ^ 2 = v 0 0 ^ 2 + v 0 1 ^ 2) :
    (∀ t, v t 2 = v 0 2) ∧ (∀ t, v t 0 ^ 2 + v t 1 ^ 2 = u ^ 2) ∧
      ∃ c d : ℝ, ∀ t, (x t 0 - c) ^ 2 + (x t 1 - d) ^ 2 = (m * u / (|q| * b)) ^ 2 := by
  have hs := fun t => hitrost_stalna hm h t 0
  obtain ⟨hx, hv, hF⟩ := h
  have ha : ∀ t, m * a t 0 = q * b * v t 1 ∧ m * a t 1 = -(q * b * v t 0) ∧ m * a t 2 = 0 := fun t => by
    obtain ⟨h0, h1, h2⟩ := sila_komponente q (v t) ![0, 0, b]
    rw [← hF t] at h0 h1 h2
    simp at h0 h1 h2
    refine ⟨by linarith, by linarith, ?_⟩
    rcases h2 with h2 | h2
    · exact absurd h2 hm.ne'
    · rw [h2, mul_zero]
  have konst : ∀ f : ℝ → ℝ, (∀ t, HasDerivAt f 0 t) → ∀ t, f t = f 0 := fun f hf t =>
    is_const_of_deriv_eq_zero (fun t => (hf t).differentiableAt) (fun t => (hf t).deriv) t 0
  have hqb : q * b ≠ 0 := mul_ne_zero hq hb.ne'
  have hz : ∀ t, v t 2 = v 0 2 := konst (fun t => v t 2) fun t =>
    (hv t 2).congr_deriv ((mul_eq_zero.mp (ha t).2.2).resolve_left hm.ne')
  have h1 := konst (fun t => q * b * x t 0 + m * v t 1) fun t =>
    (((hx t 0).const_mul (q * b)).add ((hv t 1).const_mul m)).congr_deriv (by rw [(ha t).2.1]; ring)
  have h2 := konst (fun t => q * b * x t 1 - m * v t 0) fun t =>
    (((hx t 1).const_mul (q * b)).sub ((hv t 0).const_mul m)).congr_deriv (by rw [(ha t).1]; ring)
  have hp : ∀ t, v t 0 ^ 2 + v t 1 ^ 2 = u ^ 2 := fun t => by
    have := hs t
    rw [skalarni, skalarni, hz t] at this
    rw [hu]; linarith
  refine ⟨hz, hp, (q * b * x 0 0 + m * v 0 1) / (q * b), (q * b * x 0 1 - m * v 0 0) / (q * b), fun t => ?_⟩
  have e1 : x t 0 - (q * b * x 0 0 + m * v 0 1) / (q * b) = -(m * v t 1 / (q * b)) := by
    have := h1 t
    field_simp
    linarith
  have e2 : x t 1 - (q * b * x 0 1 - m * v 0 0) / (q * b) = m * v t 0 / (q * b) := by
    have := h2 t
    field_simp
    linarith
  rw [e1, e2, div_pow, neg_sq, div_pow, div_pow, ← add_div]
  congr 1
  · rw [mul_pow m u, ← hp t]; ring
  · rw [mul_pow, mul_pow, sq_abs]

/-- Polje je vzdolž osi z, začetna hitrost pravokotna nanj; delec ostane v ravnini, na krožnici, z nespremenjeno velikostjo hitrosti.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#enakomerno-krozenje
besedilo: »Če $\vec v \perp \vec B$, se naboj enakomerno giblje po krožnici.« -/
theorem enakomerno_krozenje (q m b : ℝ) (x v a : ℝ → Fin 3 → ℝ) (hq : q ≠ 0) (hm : 0 < m) (hb : 0 < b)
    (h : Gibanje q m ![0, 0, b] x v a) (hp : v 0 ⬝ᵥ ![0, 0, b] = 0) :
    (∀ t, v t 2 = 0) ∧ (∀ t, velikost (v t) = velikost (v 0)) ∧
      ∃ c d : ℝ, ∀ t, (x t 0 - c) ^ 2 + (x t 1 - d) ^ 2 = (m * velikost (v 0) / (|q| * b)) ^ 2 := by
  have h0 : v 0 2 = 0 := by
    rw [skalarni] at hp
    simpa [hb.ne'] using hp
  obtain ⟨h1, -, h3⟩ := tir (u := velikost (v 0)) hq hm hb h (by rw [velikost_sq, skalarni, h0]; ring)
  exact ⟨fun t => by rw [h1 t, h0], fun t => (magnetna_ne_opravi_dela q m _ x v a hm h t 0).2.2, h3⟩

/-- Priča: enakomerno kroženje v ravnini.
pomozno -/
theorem krozenje_prica : Gibanje 1 1 ![0, 0, 1] (fun t => ![sin t, cos t, 0]) (fun t => ![cos t, -sin t, 0])
    (fun t => ![-sin t, -cos t, 0]) := by
  refine ⟨fun t i => ?_, fun t i => ?_, fun t => ?_⟩
  · fin_cases i
    · exact hasDerivAt_sin t
    · exact hasDerivAt_cos t
    · exact hasDerivAt_const t 0
  · fin_cases i
    · exact hasDerivAt_cos t
    · exact (hasDerivAt_sin t).neg
    · exact hasDerivAt_const t 0
  · obtain ⟨h0, h1, h2⟩ := sila_komponente 1 ![cos t, -sin t, 0] ![0, 0, 1]
    ext i
    fin_cases i
    · simp only [Fin.zero_eta]; rw [h0]; simp
    · simp only [Fin.mk_one]; rw [h1]; simp
    · simp only [Fin.reduceFinMk]; rw [h2]; simp

example := enakomerno_krozenje 1 1 1 _ _ _ one_ne_zero one_pos one_pos krozenje_prica (by simp)

/-- Velikost magnetne sile pri kotu 90° je enaka sili proti središču m·v²/r.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#enacba-krozenja
besedilo: »zato velja enačba $|q| v B = \dfrac{m v^2}{r}$.« -/
theorem enacba_krozenja (q v B m r F : ℝ) (hF : F = |q| * v * B * sin (π / 2)) (hr : F = m * (v ^ 2 / r)) :
    |q| * v * B = m * v ^ 2 / r := by
  rw [sin_pi_div_two, mul_one] at hF
  rw [← hF, hr]; ring

example := enacba_krozenja (-1) 1 1 1 1 1 (by simp) (by norm_num)

/-- Iz qvB = mv²/r je polmer natanko določen (q je velikost naboja).
pomozno -/
theorem polmer_q (q v B m r : ℝ) (hq : 0 < q) (hv : 0 < v) (hB : 0 < B) (hr : 0 < r) :
    q * v * B = m * v ^ 2 / r ↔ r = m * v / (q * B) := by
  rw [eq_div_iff hr.ne', eq_div_iff (by positivity)]
  constructor
  · intro h; exact mul_left_cancel₀ hv.ne' (by linarith)
  · intro h; linear_combination v * h

/-- Iz |q|vB = mv²/r je polmer natanko določen, tudi pri negativnem naboju.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#polmer
besedilo: »$$r = \frac{m v}{|q| B}$$« -/
theorem polmer (q v B m r : ℝ) (hq : q ≠ 0) (hv : 0 < v) (hB : 0 < B) (hr : 0 < r) :
    |q| * v * B = m * v ^ 2 / r ↔ r = m * v / (|q| * B) := polmer_q |q| v B m r (abs_pos.2 hq) hv hB hr

example := polmer (-1) 1 1 1 1 (by norm_num) one_pos one_pos one_pos

/-- Polmer kroženja.
pomozno -/
theorem krozi_r {q B m r v t : ℝ} (h : Krozi q B m r v t) : r = m * v / (q * B) :=
  (polmer_q q v B m r h.1 h.2.2.2.2.1 h.2.1 h.2.2.2.1).mp h.2.2.2.2.2.2.1

/-- Obhodni čas kroženja.
pomozno -/
theorem krozi_t {q B m r v t : ℝ} (h : Krozi q B m r v t) : t = 2 * π * m / (q * B) := by
  have e := krozi_r h
  obtain ⟨hq, hB, hm, hr, hv, ht, -, h⟩ := h
  rw [e] at h
  refine mul_left_cancel₀ hv.ne' (h.trans ?_)
  ring

/-- Kroženje obstaja pri vsaki hitrosti.
pomozno -/
theorem krozi_obstaja {q B m v : ℝ} (hq : 0 < q) (hB : 0 < B) (hm : 0 < m) (hv : 0 < v) :
    Krozi q B m (m * v / (q * B)) v (2 * π * m / (q * B)) :=
  ⟨hq, hB, hm, by positivity, hv, by positivity, (polmer_q q v B m _ hq hv hB (by positivity)).mpr rfl, by ring⟩

/-- V obhodnem času delec s hitrostjo v opiše obseg.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#obhodni-cas-iz-polmera
besedilo: »Obhodni čas je $t_0 = \dfrac{2\pi r}{v}$« -/
theorem obhodni_cas_iz_polmera (v t r : ℝ) (hv : 0 < v) : v * t = 2 * π * r ↔ t = 2 * π * r / v := by
  rw [eq_div_iff hv.ne', mul_comm]

example := obhodni_cas_iz_polmera 1 (2 * π) 1 one_pos

/-- Obhodni čas iz |q|vB = mv²/r in v·t₀ = 2πr; hitrost se okrajša.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#obhodni-cas
besedilo: »$$t_0 = \frac{2\pi m}{|q| B}$$« -/
theorem obhodni_cas (q B m r v t : ℝ) (h : Krozi |q| B m r v t) : t = 2 * π * m / (|q| * B) := krozi_t h

example := obhodni_cas (-1) 1 1 _ 1 _ (krozi_obstaja (by norm_num) one_pos one_pos one_pos)

/-- Isti delec v istem polju pri dveh hitrostih: r je 1/(qB)-krat mv, obhodna časa sta enaka, večja hitrost da večji krog.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#polmer-cas-odvisnost
besedilo: »Polmer je sorazmeren z gibalno količino $mv$, obhodni čas pa od hitrosti sploh ni odvisen. Hitrejši delec opiše večji krog v enakem času.« -/
theorem polmer_cas_odvisnost (q B m r r' v v' t t' : ℝ) (h : Krozi q B m r v t) (h' : Krozi q B m r' v' t') :
    r = 1 / (q * B) * (m * v) ∧ t = t' ∧ (v < v' → r < r') := by
  refine ⟨by rw [krozi_r h]; ring, by rw [krozi_t h, krozi_t h'], fun hv => ?_⟩
  rw [krozi_r h, krozi_r h']
  obtain ⟨hq, hB, hm, -⟩ := h
  exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hv hm) (by positivity)

example := (polmer_cas_odvisnost 1 1 1 _ _ 1 2 _ _ (krozi_obstaja one_pos one_pos one_pos one_pos)
  (krozi_obstaja one_pos one_pos one_pos two_pos)).2.2 one_lt_two

/-- Dvakrat večja hitrost da dvakrat večji polmer (tudi pri protonu z 2·10⁶ m/s).
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#dvojna-hitrost
besedilo: »nato hitrost podvoji. Opazuj izpisani polmer tira: podvoji se.« -/
theorem dvojna_hitrost (q B m r r' v t t' : ℝ) (h : Krozi q B m r v t) (h' : Krozi q B m r' (2 * v) t') : r' = 2 * r := by
  rw [krozi_r h, krozi_r h']; ring

example := dvojna_hitrost 1 1 1 _ _ 1 _ _ (krozi_obstaja one_pos one_pos one_pos one_pos) (krozi_obstaja one_pos one_pos one_pos (by norm_num))

/-- Delec alfa (naboj 2e, masa 4m) in proton (e, m) z enako hitrostjo v istem polju.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#delec-alfa
besedilo: »Delec alfa. Masa je štirikrat večja, naboj pa le dvakrat, zato je $r = \frac{mv}{qB}$ dvakrat večji kot pri protonu.« -/
theorem delec_alfa (q B m r r' v t t' : ℝ) (h : Krozi q B m r v t) (h' : Krozi (2 * q) B (4 * m) r' v t') :
    r' = 4 * m * v / (2 * q * B) ∧ r' = 2 * r := by
  refine ⟨krozi_r h', ?_⟩
  rw [krozi_r h, krozi_r h']
  obtain ⟨hq, hB, -⟩ := h
  field_simp; ring

example := delec_alfa 1 1 1 _ _ 1 _ _ (krozi_obstaja one_pos one_pos one_pos one_pos)
  (krozi_obstaja (by norm_num) one_pos (by norm_num) one_pos)

/-! ## Vijačnica, izbiralnik, vodnik -/

/-- Polje vzdolž osi z, hitrost s poljem na začetku oklepa kot α: komponenta v·cos α vzdolž polja ostane nespremenjena (z teče enakomerno), pravokotno na polje pa delec kroži s hitrostjo v·sin α po krožnici s polmerom m·v·sin α/(|q|B).
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#vijacnica
besedilo: »Komponenta $v_\perp = v\sin\alpha$ povzroča kroženje. Komponenta $v_\parallel = v\cos\alpha$ ostane nespremenjena, ker vzdolž $\vec B$ ni sile. Tir je vijačnica s polmerom $r = \frac{m v_\perp}{|q|B}$.« -/
theorem vijacnica (q m b α : ℝ) (x v a : ℝ → Fin 3 → ℝ) (hq : q ≠ 0) (hm : 0 < m) (hb : 0 < b)
    (h : Gibanje q m ![0, 0, b] x v a) (hα : v 0 ⬝ᵥ ![0, 0, b] = velikost (v 0) * b * cos α) :
    (∀ t, v t 2 = velikost (v 0) * cos α) ∧ (∀ t, x t 2 = x 0 2 + velikost (v 0) * cos α * t) ∧
      (∀ t, v t 0 ^ 2 + v t 1 ^ 2 = (velikost (v 0) * sin α) ^ 2) ∧
      ∃ c d : ℝ, ∀ t, (x t 0 - c) ^ 2 + (x t 1 - d) ^ 2 = (m * (velikost (v 0) * sin α) / (|q| * b)) ^ 2 := by
  have h0 : v 0 2 = velikost (v 0) * cos α := by
    have e : v 0 ⬝ᵥ ![0, 0, b] = v 0 2 * b := by rw [skalarni]; simp
    rw [e] at hα
    exact mul_right_cancel₀ hb.ne' (by linarith)
  have hu : (velikost (v 0) * sin α) ^ 2 = v 0 0 ^ 2 + v 0 1 ^ 2 := by
    have e := velikost_sq (v 0)
    rw [skalarni, h0] at e
    linear_combination e + velikost (v 0) ^ 2 * sin_sq_add_cos_sq α
  obtain ⟨h1, h2, h3⟩ := tir hq hm hb h hu
  refine ⟨fun t => by rw [h1 t, h0], fun t => ?_, h2, h3⟩
  have hd : ∀ t, HasDerivAt (fun t => x t 2 - velikost (v 0) * cos α * t) 0 t := fun t => by
    refine ((h.1 t 2).sub ((hasDerivAt_id t).const_mul (velikost (v 0) * cos α))).congr_deriv ?_
    rw [h1 t, h0]; ring
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [mul_zero, sub_zero] at this
  linarith

/-- Priča: vijačnica s kotom 45° (velikost hitrosti √2).
pomozno -/
theorem vijacnica_prica : (![cos 0, -sin 0, 1] : Fin 3 → ℝ) ⬝ᵥ ![0, 0, 1] = velikost ![cos 0, -sin 0, 1] * 1 * cos (π / 4) := by
  have e : velikost ![cos 0, -sin 0, 1] = √2 := by rw [velikost, skalarni]; norm_num
  rw [e, skalarni, cos_pi_div_four]
  have : √2 * √2 = (2 : ℝ) := Real.mul_self_sqrt (by norm_num)
  simp; linarith

example := vijacnica 1 1 1 (π / 4) _ _ _ one_ne_zero one_pos one_pos gibanje_prica vijacnica_prica

/-- Korak h je razdalja vzdolž silnic (os z) v enem obhodu t₀, komponenta hitrosti vzdolž njih je stalno w.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#korak
besedilo: »$$h = v_\parallel\, t_0$$« -/
theorem korak (z : ℝ → ℝ) (w t t0 h : ℝ) (hz : ∀ t, HasDerivAt z w t) (hh : h = z (t + t0) - z t) : h = w * t0 := by
  have hd : ∀ t, HasDerivAt (fun t => z t - w * t) 0 t := fun t =>
    ((hz t).sub ((hasDerivAt_id t).const_mul w)).congr_deriv (by ring)
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) (t + t0) t
  rw [hh]; linarith

example := korak (fun t => t * 2) 2 0 3 6 (fun t => by simpa using (hasDerivAt_id t).mul_const (2 : ℝ)) (by norm_num)

/-- Enakost električne in magnetne sile velja natanko pri eni hitrosti.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#izbiralnik
besedilo: »Sili sta enako veliki samo pri eni hitrosti: iz enačbe $qE = qvB$ sledi $v = \frac{E}{B}$.« -/
theorem izbiralnik (q E B v : ℝ) (hq : 0 < q) (hB : 0 < B) : q * E = q * v * B ↔ v = E / B := by
  rw [eq_div_iff hB.ne', mul_assoc, mul_right_inj' hq.ne', eq_comm]

example := izbiralnik 1 1 1 1 one_pos one_pos

/-- V žici dolžine l in preseka S je N = n·S·l nosilcev z nabojem q in hitrostjo v vzdolž žice, tok je I = n·S·q·v; vsota enakih sil na nosilce je sila na žico.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#sila-na-vodnik
besedilo: »$$F = I l B \sin\alpha$$« -/
theorem sila_na_vodnik (N : ℕ) (n S l q v B α I F : ℝ) (hN : (N : ℝ) = n * S * l) (hI : I = n * S * q * v)
    (hF : F = ∑ _i : Fin N, q * v * B * sin α) : F = I * l * B * sin α := by
  rw [hF, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, hN, hI]; ring

example := sila_na_vodnik 2 2 1 1 1 1 1 1 2 _ (by norm_num) (by norm_num) rfl

/-- Polje ravnega vodnika vzdolž osi z s tokom `I` v točki `d` (merjeno od vodnika, pravokotno nanj): velikost μ₀I/(2πr), smer v krogu okoli vodnika. -/
noncomputable def poljeVodnika (μ I : ℝ) (d : Fin 3 → ℝ) : Fin 3 → ℝ := (μ * I / (2 * π * (d ⬝ᵥ d))) • (![0, 0, 1] ⨯₃ d)

/-- Vodnika vzdolž osi z sta na razdalji d (prvi v x = 0, drugi v x = d), tokova sta pozitivna (ista smer), sila na dolžino l je I·l·(ẑ × B). Velikost polja prvega na razdalji d je μ₀I/(2πd); sila na drugega kaže proti prvemu (−x), na prvega proti drugemu (+x).
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#vodnika-se-privlacita
besedilo: »pri tokovih v isto smer sila na vsakega kaže proti drugemu, zato se vodnika privlačita. Na tej sili je bila dolgo zgrajena definicija ampera.« -/
theorem vodnika_se_privlacita (μ I₁ I₂ l d : ℝ) (hμ : 0 < μ) (h1 : 0 < I₁) (h2 : 0 < I₂) (hl : 0 < l) (hd : 0 < d) :
    poljeVodnika μ I₁ ![d, 0, 0] = ![0, μ * I₁ / (2 * π * d), 0] ∧
      ∃ k > 0, (I₂ * l) • (![0, 0, 1] ⨯₃ poljeVodnika μ I₁ ![d, 0, 0]) = ![-k, 0, 0] ∧
        (I₁ * l) • (![0, 0, 1] ⨯₃ poljeVodnika μ I₂ ![-d, 0, 0]) = ![k, 0, 0] := by
  have hp := Real.pi_pos
  have e : ∀ I c : ℝ, c ≠ 0 → poljeVodnika μ I ![c, 0, 0] = ![0, μ * I / (2 * π * c), 0] := fun I c hc => by
    unfold poljeVodnika
    rw [skalarni]
    ext i
    fin_cases i <;> simp [cross_apply]
    field_simp
  refine ⟨e I₁ d hd.ne', μ * I₁ * I₂ * l / (2 * π * d), by positivity, ?_, ?_⟩
  · rw [e I₁ d hd.ne']
    ext i
    fin_cases i <;> simp [cross_apply]
    ring
  · rw [e I₂ (-d) (neg_ne_zero.mpr hd.ne')]
    ext i
    fin_cases i <;> simp [cross_apply]
    field_simp

example := vodnika_se_privlacita 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos

/-! ## Primer 1 -/

/-- Primer 1: tehtnica je v ravnovesju pred prstanom (tok I, teža ploščice Mg) in z njim (tok I + ΔI); žica je pravokotna na polje.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer1-obrazec
besedilo: »Sila na vodnik $F = \Delta I\, l B$, ravnovesje $F = m g$« -/
theorem primer1_obrazec (I dI l B M m g : ℝ) (h1 : I * l * B * sin (π / 2) = M * g)
    (h2 : (I + dI) * l * B * sin (π / 2) = (M + m) * g) : dI * l * B = m * g := by
  rw [sin_pi_div_two, mul_one] at h1 h2; linarith

example := primer1_obrazec 1 1 1 1 1 1 1 (by simp) (by simp)

/-- Primer 1: povečanje za 25 mA v amperih (1 mA = 0,001 A).
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer1-povecanje-toka
besedilo: »štejemo samo povečanje toka: $\Delta I = 0{,}025\,\mathrm{A}$.« -/
theorem primer1_povecanje_toka : (25 * 0.001 : ℝ) = 0.025 := by norm_num

/-- Primer 1: sila na 4,0 m žice, pravokotno na polje.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer1-sila
besedilo: »Sila: $F = 0{,}025 \cdot 4{,}0 \cdot 0{,}50\,\mathrm{N} = 0{,}050\,\mathrm{N}$.« -/
theorem primer1_sila (F : ℝ) (h : F = 0.025 * 4.0 * 0.50 * sin (π / 2)) : F = 0.025 * 4.0 * 0.50 ∧ F = 0.050 := by
  rw [h, sin_pi_div_two]; norm_num

example := primer1_sila _ rfl

/-- Primer 1: masa iz F = mg v kg in v g (1 kg = 1000 g), na tri veljavna mesta.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer1-masa
besedilo: »Masa: $m = \frac{F}{g} = \frac{0{,}050\,\mathrm{N}}{9{,}81\,\mathrm{m/s^2}} \approx 5{,}10 \cdot 10^{-3}\,\mathrm{kg} = 5{,}10\,\mathrm{g}$.« -/
theorem primer1_masa (F m : ℝ) (h : F = m * 9.81) (hF : F = 0.050) :
    m = F / 9.81 ∧ m = 0.050 / 9.81 ∧ |m - 5.10 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) ∧ |m * 1000 - 5.10| < 0.005 := by
  have e : m = F / 9.81 := by rw [h]; norm_num
  refine ⟨e, by rw [e, hF], ?_, ?_⟩ <;> rw [e, hF] <;> norm_num [abs_lt]

example := primer1_masa 0.050 (0.050 / 9.81) (by norm_num) rfl

/-- Primer 1: cena zaokrožene mase po 60 € za gram.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer1-vrednost
besedilo: »Vrednost: $5{,}10 \cdot 60 = 306$ €.« -/
theorem primer1_vrednost : (5.10 * 60 : ℝ) = 306 := by norm_num

/-- Primer 1: neposredno iz podatkov naloge, masa v g na dve decimalki in vrednost na cel evro.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer1-odgovor
besedilo: »prstan ima maso $5{,}10\,\mathrm{g}$ in je vreden približno $306$ €.« -/
theorem primer1_odgovor (m : ℝ) (h : 0.025 * 4.0 * 0.50 = m * 9.81) : |m * 1000 - 5.10| < 0.005 ∧ |m * 1000 * 60 - 306| < 0.5 := by
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

example := primer1_odgovor (0.050 / 9.81) (by norm_num)

/-! ## Primer 2 -/

/-- Primer 2: delo električnega polja je kinetična energija elektrona, nato magnetna sila daje silo proti središču; edini pozitivni hitrost in polmer.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer2-obrazec
besedilo: »$e U = \frac{1}{2} m_e v^2$, nato $r = \frac{m_e v}{e B}$« -/
theorem primer2_obrazec (q U m v r B : ℝ) (hq : 0 < q) (hm : 0 < m) (hv : 0 < v) (hB : 0 < B) (hr : 0 < r)
    (hE : q * U = 1 / 2 * m * v ^ 2) (hF : q * v * B = m * v ^ 2 / r) : v = √(2 * q * U / m) ∧ r = m * v / (q * B) := by
  refine ⟨?_, (polmer_q q v B m r hq hv hB hr).mp hF⟩
  have : 2 * q * U / m = v ^ 2 := by rw [div_eq_iff hm.ne']; linarith
  rw [this, Real.sqrt_sq hv.le]

example := primer2_obrazec 1 0.5 1 1 1 1 one_pos one_pos one_pos one_pos one_pos (by norm_num) (by norm_num)

/-- Meji za hitrost elektrona.
pomozno -/
theorem elektron_hitrost : (2.652 * 10 ^ 7 : ℝ) < √(2 * (1.602 * 10 ^ (-19 : ℤ)) * 2000 / (9.109 * 10 ^ (-31 : ℤ))) ∧
    √(2 * (1.602 * 10 ^ (-19 : ℤ)) * 2000 / (9.109 * 10 ^ (-31 : ℤ))) < (2.653 * 10 ^ 7 : ℝ) :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Primer 2: hitrost iz eU = mv²/2, na tri veljavna mesta.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer2-hitrost
besedilo: »Hitrost dobimo iz energije, ker delo opravi le električno polje: $v = \sqrt{\frac{2eU}{m_e}} \approx 2{,}65 \cdot 10^7\,\mathrm{m/s}$.« -/
theorem primer2_hitrost (v : ℝ) (hv : 0 < v)
    (h : 1.602 * 10 ^ (-19 : ℤ) * 2000 = 1 / 2 * (9.109 * 10 ^ (-31 : ℤ)) * v ^ 2) :
    v = √(2 * (1.602 * 10 ^ (-19 : ℤ)) * 2000 / (9.109 * 10 ^ (-31 : ℤ))) ∧ |v - 2.65 * 10 ^ 7| < 0.005 * 10 ^ 7 := by
  have e : v = √(2 * (1.602 * 10 ^ (-19 : ℤ)) * 2000 / (9.109 * 10 ^ (-31 : ℤ))) := by
    have : 2 * (1.602 * 10 ^ (-19 : ℤ)) * 2000 / (9.109 * 10 ^ (-31 : ℤ)) = v ^ 2 := by
      rw [div_eq_iff (by positivity)]; linarith
    rw [this, Real.sqrt_sq hv.le]
  obtain ⟨h1, h2⟩ := elektron_hitrost
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

/-- Priča za hitrost elektrona.
pomozno -/
theorem elektron_prica : 1.602 * 10 ^ (-19 : ℤ) * 2000 =
    1 / 2 * (9.109 * 10 ^ (-31 : ℤ)) * √(2 * (1.602 * 10 ^ (-19 : ℤ)) * 2000 / (9.109 * 10 ^ (-31 : ℤ))) ^ 2 := by
  rw [Real.sq_sqrt (by positivity)]; field_simp

example := primer2_hitrost _ (lt_trans (by norm_num) elektron_hitrost.1) elektron_prica

/-- Primer 2: polmer z zaokroženo hitrostjo, v m na tri decimalke.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer2-polmer
besedilo: »Magnetna sila je sila proti središču: $r = \frac{m_e v}{e B} = \frac{9{,}109 \cdot 10^{-31} \cdot 2{,}65 \cdot 10^{7}}{1{,}602 \cdot 10^{-19} \cdot 0{,}0020}\,\mathrm{m} \approx 0{,}075\,\mathrm{m}$.« -/
theorem primer2_polmer (r : ℝ) (hr : 0 < r)
    (h : 1.602 * 10 ^ (-19 : ℤ) * (2.65 * 10 ^ 7) * 0.0020 = 9.109 * 10 ^ (-31 : ℤ) * (2.65 * 10 ^ 7) ^ 2 / r) :
    r = 9.109 * 10 ^ (-31 : ℤ) * (2.65 * 10 ^ 7) / (1.602 * 10 ^ (-19 : ℤ) * 0.0020) ∧ |r - 0.075| < 0.0005 := by
  have e := (polmer_q _ _ _ _ r (by positivity) (by positivity) (by norm_num) hr).mp h
  refine ⟨e, ?_⟩
  rw [e]; norm_num [abs_lt]

example := primer2_polmer (9.109 * 10 ^ (-31 : ℤ) * (2.65 * 10 ^ 7) / (1.602 * 10 ^ (-19 : ℤ) * 0.0020)) (by positivity)
  ((polmer_q _ _ _ _ _ (by positivity) (by positivity) (by norm_num) (by positivity)).mpr rfl)

/-- Primer 2: polmer v cm (na eno decimalko) z nezaokroženo hitrostjo iz napetosti 2,0 kV.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer2-odgovor
besedilo: »elektron kroži po krožnici s polmerom približno $7{,}5\,\mathrm{cm}$.« -/
theorem primer2_odgovor (v r : ℝ) (hv : 0 < v) (hE : 1.602 * 10 ^ (-19 : ℤ) * 2000 = 1 / 2 * (9.109 * 10 ^ (-31 : ℤ)) * v ^ 2)
    (h : r = 9.109 * 10 ^ (-31 : ℤ) * v / (1.602 * 10 ^ (-19 : ℤ) * 0.0020)) : |100 * r - 7.5| < 0.05 := by
  have e := (primer2_hitrost v hv hE).1
  obtain ⟨h1, h2⟩ := elektron_hitrost
  rw [← e] at h1 h2
  rw [h, abs_lt]
  norm_num at h1 h2 ⊢
  constructor <;> linarith

example := primer2_odgovor _ _ (lt_trans (by norm_num) elektron_hitrost.1) elektron_prica rfl

/-! ## Primer 3 -/

/-- Primer 3: izbiralnik prepusti ion, pri katerem sta sili enaki; polkrog se konča za premer d = 2r od vhoda.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer3-obrazec
besedilo: »$v = \frac{E}{B_1}$, sled je za premer od vhoda: $d = 2r = \frac{2 m v}{e B_2}$« -/
theorem primer3_obrazec (q E B₁ B₂ m v r d : ℝ) (hq : 0 < q) (hv : 0 < v) (h1 : 0 < B₁) (h2 : 0 < B₂) (hr : 0 < r)
    (hE : q * E = q * v * B₁) (hF : q * v * B₂ = m * v ^ 2 / r) (hd : d = 2 * r) :
    v = E / B₁ ∧ d = 2 * r ∧ 2 * r = 2 * m * v / (q * B₂) := by
  refine ⟨(izbiralnik q E B₁ v hq h1).mp hE, hd, ?_⟩
  rw [(polmer_q q v B₂ m r hq hv h2 hr).mp hF]; ring

example := primer3_obrazec 1 1 1 1 1 1 1 2 one_pos one_pos one_pos one_pos one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3: hitrost ionov, ki jih izbiralnik prepusti; naboj in masa ne vplivata.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer3-hitrost
besedilo: »$v = \frac{E}{B_1} = \frac{2{,}0 \cdot 10^4}{0{,}20}\,\mathrm{m/s} = 1{,}0 \cdot 10^5\,\mathrm{m/s}$. Hitrost je enaka za oba iona.« -/
theorem primer3_hitrost (q v : ℝ) (hq : 0 < q) (h : q * (2.0 * 10 ^ 4) = q * v * 0.20) :
    v = 2.0 * 10 ^ 4 / 0.20 ∧ v = 1.0 * 10 ^ 5 := by
  have e := (izbiralnik q _ _ v hq (by norm_num)).mp h
  exact ⟨e, by rw [e]; norm_num⟩

example := primer3_hitrost 1 100000 one_pos (by norm_num)

/-- Razdalja od vhoda do sledi iona z maso `A` atomskih enot v polju 0,50 T pri hitrosti 1,0·10⁵ m/s. -/
noncomputable def sled (A : ℝ) : ℝ :=
  2 * (A * (1.661 * 10 ^ (-27 : ℤ))) * (1.0 * 10 ^ 5) / (1.602 * 10 ^ (-19 : ℤ) * 0.50)

/-- Primer 3: premer polkroga iona zlata (197 u) v m na tri decimalke.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer3-zlato
besedilo: »Zlato: $d_\mathrm{Au} = \frac{2 \cdot 197 \cdot 1{,}661 \cdot 10^{-27} \cdot 1{,}0 \cdot 10^5}{1{,}602 \cdot 10^{-19} \cdot 0{,}50}\,\mathrm{m} \approx 0{,}817\,\mathrm{m}$.« -/
theorem primer3_zlato : sled 197 = 2 * 197 * 1.661 * 10 ^ (-27 : ℤ) * 1.0 * 10 ^ 5 / (1.602 * 10 ^ (-19 : ℤ) * 0.50) ∧
    |sled 197 - 0.817| < 0.0005 := by
  constructor <;> norm_num [sled, abs_lt]

/-- Primer 3: premer je sorazmeren z maso, zato je razlika premerov premer za razliko mas; 197 u − 184 u = 13 u.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer3-razlika
besedilo: »Ker je $d$ sorazmeren z maso, je razlika $\Delta d = \frac{2\,\Delta m\, v}{e B_2}$ z $\Delta m = 13\,\mathrm{u}$.« -/
theorem primer3_razlika (v q B u : ℝ) : (∀ k m : ℝ, 2 * (k * m) * v / (q * B) = k * (2 * m * v / (q * B))) ∧
    (∀ m m' : ℝ, 2 * m * v / (q * B) - 2 * m' * v / (q * B) = 2 * (m - m') * v / (q * B)) ∧ 197 * u - 184 * u = 13 * u :=
  ⟨fun k m => by ring, fun m m' => by ring, by ring⟩

/-- Primer 3: razdalja med sledema v m na tri decimalke.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer3-razlika-racun
besedilo: »$\Delta d = \frac{2 \cdot 13 \cdot 1{,}661 \cdot 10^{-27} \cdot 1{,}0 \cdot 10^5}{1{,}602 \cdot 10^{-19} \cdot 0{,}50}\,\mathrm{m} \approx 0{,}054\,\mathrm{m}$.« -/
theorem primer3_razlika_racun :
    sled 197 - sled 184 = 2 * 13 * 1.661 * 10 ^ (-27 : ℤ) * 1.0 * 10 ^ 5 / (1.602 * 10 ^ (-19 : ℤ) * 0.50) ∧
      |sled 197 - sled 184 - 0.054| < 0.0005 := by
  constructor <;> norm_num [sled, abs_lt]

/-- Primer 3: razdalje v cm na eno decimalko.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer3-odgovor
besedilo: »sledi sta približno $5{,}4\,\mathrm{cm}$ narazen (zlato pri $81{,}7\,\mathrm{cm}$, volfram pri $76{,}3\,\mathrm{cm}$).« -/
theorem primer3_odgovor : |100 * (sled 197 - sled 184) - 5.4| < 0.05 ∧ |100 * sled 197 - 81.7| < 0.05 ∧
    |100 * sled 184 - 76.3| < 0.05 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [sled, abs_lt]

/-! ## Primer 4 -/

/-- Primer 4: kroži le pravokotna komponenta p hitrosti (sila q·p·B je sila proti središču), v obhodnem času proton napreduje za h s stalno komponento w vzdolž polja.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer4-obrazec
besedilo: »$r = \frac{m_p v_\perp}{e B}$, $t_0 = \frac{2\pi m_p}{e B}$, $h = v_\parallel t_0$« -/
theorem primer4_obrazec (q B m r p w t h : ℝ) (hk : Krozi q B m r p t) (z : ℝ → ℝ) (hz : ∀ t, HasDerivAt z w t)
    (hh : h = z t - z 0) : r = m * p / (q * B) ∧ t = 2 * π * m / (q * B) ∧ h = w * t :=
  ⟨krozi_r hk, krozi_t hk, korak z w 0 t h hz (by rw [zero_add]; exact hh)⟩

example := primer4_obrazec 1 1 1 _ 1 2 _ _ (krozi_obstaja one_pos one_pos one_pos one_pos) (fun t => t * 2)
  (fun t => by simpa using (hasDerivAt_id t).mul_const (2 : ℝ)) rfl

/-- Meji za √3.
pomozno -/
theorem koren3 : (1.732 : ℝ) < √3 ∧ √3 < 1.7321 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Primer 4: 30° = π/6; komponenta vzdolž polja na tri veljavna mesta.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer4-komponenti
besedilo: »Razstavimo hitrost: $v_\perp = v \sin 30^\circ = 5{,}0 \cdot 10^5\,\mathrm{m/s}$ in $v_\parallel = v \cos 30^\circ \approx 8{,}66 \cdot 10^5\,\mathrm{m/s}$.« -/
theorem primer4_komponenti : 1.0 * 10 ^ 6 * sin (π / 6) = 5.0 * 10 ^ 5 ∧
    |1.0 * 10 ^ 6 * cos (π / 6) - 8.66 * 10 ^ 5| < 0.005 * 10 ^ 5 := by
  obtain ⟨h1, h2⟩ := koren3
  rw [sin_pi_div_six, cos_pi_div_six]
  refine ⟨by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- Primer 4: polmer vijačnice v m na tri decimalke.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer4-polmer
besedilo: »Kroženje povzroča le $v_\perp$: $r = \frac{1{,}673 \cdot 10^{-27} \cdot 5{,}0 \cdot 10^{5}}{1{,}602 \cdot 10^{-19} \cdot 0{,}10}\,\mathrm{m} \approx 0{,}052\,\mathrm{m}$.« -/
theorem primer4_polmer (r t : ℝ)
    (h : Krozi (1.602 * 10 ^ (-19 : ℤ)) 0.10 (1.673 * 10 ^ (-27 : ℤ)) r (1.0 * 10 ^ 6 * sin (π / 6)) t) :
    r = 1.673 * 10 ^ (-27 : ℤ) * (5.0 * 10 ^ 5) / (1.602 * 10 ^ (-19 : ℤ) * 0.10) ∧ |r - 0.052| < 0.0005 := by
  have e := krozi_r h
  rw [primer4_komponenti.1] at e
  refine ⟨e, ?_⟩
  rw [e]; norm_num [abs_lt]

example := primer4_polmer _ _ (krozi_obstaja (by positivity) (by norm_num) (by positivity) (by rw [primer4_komponenti.1]; norm_num))

/-- Primer 4: obhodni čas na tri veljavna mesta, korak iz zaokroženih vrednosti in neposredno iz podatkov naloge, polmer in korak v cm.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#primer4-korak
besedilo: »$t_0 = \frac{2\pi \cdot 1{,}673 \cdot 10^{-27}}{1{,}602 \cdot 10^{-19} \cdot 0{,}10}\,\mathrm{s} \approx 6{,}56 \cdot 10^{-7}\,\mathrm{s}$, nato $h = v_\parallel t_0 = 8{,}66 \cdot 10^5 \cdot 6{,}56 \cdot 10^{-7}\,\mathrm{m} \approx 0{,}57\,\mathrm{m}$. Vijačnica ima polmer $5{,}2\,\mathrm{cm}$ in korak $57\,\mathrm{cm}$.« -/
theorem primer4_korak (r t : ℝ)
    (h : Krozi (1.602 * 10 ^ (-19 : ℤ)) 0.10 (1.673 * 10 ^ (-27 : ℤ)) r (1.0 * 10 ^ 6 * sin (π / 6)) t) :
    t = 2 * π * (1.673 * 10 ^ (-27 : ℤ)) / (1.602 * 10 ^ (-19 : ℤ) * 0.10) ∧
      |t - 6.56 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) ∧ |8.66 * 10 ^ 5 * (6.56 * 10 ^ (-7 : ℤ)) - (0.57 : ℝ)| < 0.005 ∧
      |1.0 * 10 ^ 6 * cos (π / 6) * t - 0.57| < 0.005 ∧ |100 * r - 5.2| < 0.05 ∧
      |100 * (1.0 * 10 ^ 6 * cos (π / 6) * t) - 57| < 0.5 := by
  have e := krozi_t h
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  have t1 : 6.561 * 10 ^ (-7 : ℤ) < t := by rw [e]; norm_num at p1 ⊢; linarith
  have t2 : t < 6.562 * 10 ^ (-7 : ℤ) := by rw [e]; norm_num at p2 ⊢; linarith
  obtain ⟨c1, c2⟩ := abs_lt.mp primer4_komponenti.2
  have w1 : 8.655 * 10 ^ 5 < 1.0 * 10 ^ 6 * cos (π / 6) := by linarith
  have w2 : 1.0 * 10 ^ 6 * cos (π / 6) < 8.665 * 10 ^ 5 := by linarith
  have k1 : 8.655 * 10 ^ 5 * (6.561 * 10 ^ (-7 : ℤ)) < 1.0 * 10 ^ 6 * cos (π / 6) * t :=
    mul_lt_mul w1 t1.le (by positivity) (by linarith)
  have k2 : 1.0 * 10 ^ 6 * cos (π / 6) * t < 8.665 * 10 ^ 5 * (6.562 * 10 ^ (-7 : ℤ)) :=
    mul_lt_mul w2 t2.le (lt_trans (by positivity) t1) (by positivity)
  norm_num at k1 k2 t1 t2
  refine ⟨e, ?_, by norm_num [abs_lt], ?_, ?_, ?_⟩
  · norm_num [abs_lt]; constructor <;> linarith
  · norm_num [abs_lt]; constructor <;> linarith
  · rw [(primer4_polmer r t h).1]; norm_num [abs_lt]
  · norm_num [abs_lt]; constructor <;> linarith

example := primer4_korak _ _ (krozi_obstaja (by positivity) (by norm_num) (by positivity) (by rw [primer4_komponenti.1]; norm_num))

/-! ## Pogoste napake in povzetek -/

/-- Večja hitrost: večji polmer, enak obhodni čas.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#napaka-hitrejsi
besedilo: »Večja hitrost pomeni večji krog, obhodni čas $t_0 = \frac{2\pi m}{|q|B}$ pa ostane enak.« -/
theorem napaka_hitrejsi (q B m r r' v v' t t' : ℝ) (h : Krozi |q| B m r v t) (h' : Krozi |q| B m r' v' t') (hv : v < v') :
    r < r' ∧ t = 2 * π * m / (|q| * B) ∧ t' = t :=
  ⟨(polmer_cas_odvisnost |q| B m r r' v v' t t' h h').2.2 hv, krozi_t h, (polmer_cas_odvisnost |q| B m r r' v v' t t' h h').2.1.symm⟩

example := napaka_hitrejsi (-1) 1 1 _ _ 1 2 _ _ (krozi_obstaja (by norm_num) one_pos one_pos one_pos)
  (krozi_obstaja (by norm_num) one_pos one_pos two_pos) one_lt_two

/-- Hitrost s silnicami oklepa kot α: projekcija na smer polja je v·cos α in ne prispeva k sili, pravokotni del ima velikost v·sin α in da vso silo.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#napaka-komponenta
besedilo: »Pri poševnem vstopu v polmer vstaviš $v_\perp = v\sin\alpha$, kjer je $\alpha$ kot do silnic. Kosinus da komponento vzdolž polja, ki kroženju ne prispeva ničesar.« -/
theorem napaka_komponenta (q α : ℝ) (v B : Fin 3 → ℝ) (hB : 0 < velikost B) (h0 : 0 ≤ α) (hp : α ≤ π)
    (hα : v ⬝ᵥ B = velikost v * velikost B * cos α) :
    v ⬝ᵥ B / velikost B = velikost v * cos α ∧ sila q (((v ⬝ᵥ B) / (B ⬝ᵥ B)) • B) B = 0 ∧
      velikost (v - ((v ⬝ᵥ B) / (B ⬝ᵥ B)) • B) = velikost v * sin α ∧
      sila q (v - ((v ⬝ᵥ B) / (B ⬝ᵥ B)) • B) B = sila q v B := by
  have hBB : B ⬝ᵥ B ≠ 0 := by rw [← velikost_sq]; positivity
  refine ⟨by rw [hα]; field_simp, by simp [sila], ?_, by simp [sila]⟩
  have hs : 0 ≤ sin α := sin_nonneg_of_nonneg_of_le_pi h0 hp
  have hv : 0 ≤ velikost v := Real.sqrt_nonneg _
  have e : ∀ c : ℝ, (v - c • B) ⬝ᵥ (v - c • B) = v ⬝ᵥ v - 2 * c * (v ⬝ᵥ B) + c ^ 2 * (B ⬝ᵥ B) := fun c => by
    simp only [skalarni, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
  have e2 : (v - ((v ⬝ᵥ B) / (B ⬝ᵥ B)) • B) ⬝ᵥ (v - ((v ⬝ᵥ B) / (B ⬝ᵥ B)) • B) = (velikost v * sin α) ^ 2 := by
    rw [e, hα, ← velikost_sq v, ← velikost_sq B]
    field_simp
    linear_combination -(velikost v ^ 2) * sin_sq_add_cos_sq α
  rw [velikost, e2, Real.sqrt_sq (by positivity)]

example := napaka_komponenta 1 (π / 2) (![1, 0, 0]) (![0, 0, 1]) (by simp [velikost]) (by positivity) (by linarith [Real.pi_pos]) kot_prica

/-- Velikost in pravokotnost vektorja q·v × B; naboj q je lahko tudi negativen, α je kot med v in B.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#povzetek-sila
besedilo: »velikost $F = |q|vB\sin\alpha$; je pravokotna na $\vec v$ in $\vec B$.« -/
theorem povzetek_sila (q α : ℝ) (v B : Fin 3 → ℝ) (h0 : 0 ≤ α) (hp : α ≤ π)
    (hα : v ⬝ᵥ B = velikost v * velikost B * cos α) :
    velikost (sila q v B) = |q| * velikost v * velikost B * sin α ∧ sila q v B ⬝ᵥ v = 0 ∧ sila q v B ⬝ᵥ B = 0 :=
  ⟨velikost_sile q α v B h0 hp hα, pravokotna q v B⟩

example := povzetek_sila (-1) (π / 2) (![1, 0, 0]) (![0, 0, 1]) (by positivity) (by linarith [Real.pi_pos]) kot_prica

/-- Gibanje samo pod magnetno silo: moč sile je nič, velikost hitrosti stalna.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#povzetek-delo
besedilo: »Magnetna sila ne opravi dela: velikost hitrosti se ne spremeni.« -/
theorem povzetek_delo (q m : ℝ) (B : Fin 3 → ℝ) (x v a : ℝ → Fin 3 → ℝ) (hm : 0 < m) (h : Gibanje q m B x v a) :
    ∀ t, sila q (v t) B ⬝ᵥ v t = 0 ∧ velikost (v t) = velikost (v 0) := fun t =>
  ⟨(pravokotna _ _ _).1, (magnetna_ne_opravi_dela q m B x v a hm h t 0).2.2⟩

example := povzetek_delo 1 1 _ _ _ _ one_pos gibanje_prica

/-- Kroženje pravokotno na polje; pri drugi hitrosti istega delca je obhodni čas enak.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#povzetek-krozenje
besedilo: »Pri $\vec v \perp \vec B$ naboj kroži: $r = \frac{mv}{|q|B}$, $t_0 = \frac{2\pi m}{|q|B}$ (neodvisen od hitrosti).« -/
theorem povzetek_krozenje (q B m r v t : ℝ) (h : Krozi |q| B m r v t) : r = m * v / (|q| * B) ∧ t = 2 * π * m / (|q| * B) ∧
    ∀ r' v' t' : ℝ, Krozi |q| B m r' v' t' → t' = t :=
  ⟨krozi_r h, krozi_t h, fun _ _ _ h' => by rw [krozi_t h, krozi_t h']⟩

example := (povzetek_krozenje (-1) 1 1 _ 1 _ (krozi_obstaja (by norm_num) one_pos one_pos one_pos)).2.2 _ 2 _
  (krozi_obstaja (by norm_num) one_pos one_pos two_pos)

/-- Poševni vstop: kroži komponenta v·sin α, vzdolž polja se delec giblje s stalno komponento v·cos α.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#povzetek-vijacnica
besedilo: »Poševno: vijačnica, $r = \frac{m v\sin\alpha}{|q|B}$, korak $h = v\cos\alpha \cdot t_0$.« -/
theorem povzetek_vijacnica (q B m r v α t h : ℝ) (hk : Krozi |q| B m r (v * sin α) t) (z : ℝ → ℝ)
    (hz : ∀ t, HasDerivAt z (v * cos α) t) (hh : h = z t - z 0) : r = m * v * sin α / (|q| * B) ∧ h = v * cos α * t := by
  obtain ⟨h1, -, h3⟩ := primer4_obrazec |q| B m r _ _ t h hk z hz hh
  exact ⟨by rw [h1]; ring, h3⟩

example := povzetek_vijacnica (-1) 1 1 _ 1 (π / 4) _ _ (krozi_obstaja (by norm_num) one_pos one_pos (by rw [sin_pi_div_four]; positivity))
  (fun t => t * (1 * cos (π / 4))) (fun t => by simpa using (hasDerivAt_id t).mul_const (1 * cos (π / 4))) rfl

/-- Izbiralnik prepusti le hitrost E/B; pri isti hitrosti, naboju in polju je polmer sorazmeren z maso.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#povzetek-izbiralnik
besedilo: »Izbiralnik hitrosti: $v = \frac{E}{B}$; masni spektrometer loči ione po $r \propto m$.« -/
theorem povzetek_izbiralnik (q E B v : ℝ) (hq : 0 < q) (hB : 0 < B) : (q * E = q * v * B ↔ v = E / B) ∧
    ∀ B₂ m m' r r' t t' : ℝ, Krozi q B₂ m r v t → Krozi q B₂ m' r' v t' → r / r' = m / m' := by
  refine ⟨izbiralnik q E B v hq hB, fun B₂ m m' r r' t t' h h' => ?_⟩
  rw [krozi_r h, krozi_r h']
  obtain ⟨-, h2, -, -, hv, -⟩ := h
  field_simp

example := (povzetek_izbiralnik 1 1 1 1 one_pos one_pos).2 1 1 2 _ _ _ _ (krozi_obstaja one_pos one_pos one_pos one_pos)
  (krozi_obstaja one_pos one_pos two_pos one_pos)

/-- Vsota sil na N = nSl nosilcev naboja v žici, tok je I = nSqv.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#povzetek-vodnik
besedilo: »Sila na vodnik $F = IlB\sin\alpha$« -/
theorem povzetek_vodnik (N : ℕ) (n S l q v B α I : ℝ) (hN : (N : ℝ) = n * S * l) (hI : I = n * S * q * v) :
    ∑ _i : Fin N, q * v * B * sin α = I * l * B * sin α := sila_na_vodnik N n S l q v B α I _ hN hI rfl

example := povzetek_vodnik 2 2 1 1 1 1 1 1 2 (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Električna sila eE in magnetna evB₁ sta enaki natanko pri tej hitrosti.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#zgodba-izbiralnik
besedilo: »Skozi režo pride samo ion, pri katerem sta potega enaka, torej ion s hitrostjo $v = \frac{E}{B_1}$.« -/
theorem zgodba_izbiralnik (q E B₁ v : ℝ) (hq : 0 < q) (hB : 0 < B₁) : q * E = q * v * B₁ ↔ v = E / B₁ :=
  izbiralnik q E B₁ v hq hB

example := zgodba_izbiralnik 1 1 1 1 one_pos one_pos

/-- Iona z enakim nabojem in hitrostjo: sili sta enaki, težji ima večji polmer.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#zgodba-polkrog
besedilo: »Sila je pri obeh enaka, $evB_2$, ker imata enak naboj in enako hitrost. Zlato je težje, zato se spremembi smeri bolj upira in opiše širši polkrog. Volfram zavije ostreje.« -/
theorem zgodba_polkrog (q B₂ m m' r r' v v' t t' : ℝ) (hv : v = v') (h : Krozi q B₂ m r v t) (h' : Krozi q B₂ m' r' v' t')
    (hm : m' < m) : q * v * B₂ = q * v' * B₂ ∧ r' < r := by
  subst hv
  refine ⟨rfl, ?_⟩
  rw [krozi_r h, krozi_r h']
  obtain ⟨hq, hB, -, -, hv, -⟩ := h
  exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_right hm hv) (by positivity)

example := zgodba_polkrog 1 1 197 184 _ _ 1 1 _ _ rfl (krozi_obstaja one_pos one_pos (by norm_num) one_pos)
  (krozi_obstaja one_pos one_pos (by norm_num) one_pos) (by norm_num)

/-- Proton pravokotno na polje (sin 90° = 1).
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#proton-sila
besedilo: »Sila: $F = e v B = 1{,}602 \cdot 10^{-19} \cdot 2{,}0 \cdot 10^{6} \cdot 0{,}50\,\mathrm{N} = 1{,}602 \cdot 10^{-13}\,\mathrm{N}$.« -/
theorem proton_sila (F : ℝ) (h : F = 1.602 * 10 ^ (-19 : ℤ) * (2.0 * 10 ^ 6) * 0.50 * sin (π / 2)) :
    F = 1.602 * 10 ^ (-19 : ℤ) * (2.0 * 10 ^ 6) * 0.50 ∧ F = 1.602 * 10 ^ (-13 : ℤ) := by
  rw [h, sin_pi_div_two]; norm_num

example := proton_sila _ rfl

/-- Polmer v m na štiri decimalke in v cm na eno.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#proton-polmer
besedilo: »Polmer: $r = \frac{m_p v}{eB} = \frac{1{,}673 \cdot 10^{-27} \cdot 2{,}0 \cdot 10^{6}}{1{,}602 \cdot 10^{-19} \cdot 0{,}50}\,\mathrm{m} \approx 0{,}0418\,\mathrm{m}$, torej $4{,}2\,\mathrm{cm}$.« -/
theorem proton_polmer (r t : ℝ) (h : Krozi (1.602 * 10 ^ (-19 : ℤ)) 0.50 (1.673 * 10 ^ (-27 : ℤ)) r (2.0 * 10 ^ 6) t) :
    r = 1.673 * 10 ^ (-27 : ℤ) * (2.0 * 10 ^ 6) / (1.602 * 10 ^ (-19 : ℤ) * 0.50) ∧ |r - 0.0418| < 0.00005 ∧
      |100 * r - 4.2| < 0.05 := by
  have e := krozi_r h
  refine ⟨e, ?_, ?_⟩ <;> rw [e] <;> norm_num [abs_lt]

example := proton_polmer _ _ (krozi_obstaja (by positivity) (by norm_num) (by positivity) (by norm_num))

/-- Obhodni čas z zaokroženim polmerom, na tri veljavna mesta.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#proton-cas
besedilo: »Obhodni čas: $t_0 = \frac{2\pi r}{v} = \frac{2\pi \cdot 0{,}0418}{2{,}0 \cdot 10^{6}}\,\mathrm{s} \approx 1{,}31 \cdot 10^{-7}\,\mathrm{s}$.« -/
theorem proton_cas (t : ℝ) (h : 2.0 * 10 ^ 6 * t = 2 * π * 0.0418) :
    t = 2 * π * 0.0418 / (2.0 * 10 ^ 6) ∧ |t - 1.31 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) := by
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  refine ⟨by rw [eq_div_iff (by norm_num)]; linarith, ?_⟩
  norm_num [abs_lt] at h ⊢
  constructor <;> linarith

example := proton_cas (2 * π * 0.0418 / (2.0 * 10 ^ 6)) (by field_simp)

/-- Hitrost 4,0·10⁶ m/s je dvakratnik prejšnje: sila in polmer se podvojita, polmer je 8,4 cm (na eno decimalko).
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#proton-dvojna
besedilo: »Podvojimo hitrost na $4{,}0 \cdot 10^6\,\mathrm{m/s}$: sila se podvoji, polmer se podvoji na $8{,}4\,\mathrm{cm}$.« -/
theorem proton_dvojna (r r' t t' : ℝ) (h : Krozi (1.602 * 10 ^ (-19 : ℤ)) 0.50 (1.673 * 10 ^ (-27 : ℤ)) r (2.0 * 10 ^ 6) t)
    (h' : Krozi (1.602 * 10 ^ (-19 : ℤ)) 0.50 (1.673 * 10 ^ (-27 : ℤ)) r' (4.0 * 10 ^ 6) t') :
    (4.0 * 10 ^ 6 : ℝ) = 2 * (2.0 * 10 ^ 6) ∧
      1.602 * 10 ^ (-19 : ℤ) * (4.0 * 10 ^ 6) * 0.50 = (2 : ℝ) * (1.602 * 10 ^ (-19 : ℤ) * (2.0 * 10 ^ 6) * 0.50) ∧
      r' = 2 * r ∧ |100 * r' - 8.4| < 0.05 := by
  have e : r' = 2 * r := by rw [krozi_r h, krozi_r h']; norm_num
  refine ⟨by norm_num, by norm_num, e, ?_⟩
  rw [e, krozi_r h]; norm_num [abs_lt]

example := proton_dvojna _ _ _ _ (krozi_obstaja (by positivity) (by norm_num) (by positivity) (by norm_num))
  (krozi_obstaja (by positivity) (by norm_num) (by positivity) (by norm_num))

/-- Pri dvojni hitrosti je obseg dvojen, obhodni čas pa enak, 1,31·10⁻⁷ s na tri veljavna mesta.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#proton-isti-cas
besedilo: »Obhodni čas: obseg je dvakrat daljši, hitrost dvakrat večja, zato ostane $1{,}31 \cdot 10^{-7}\,\mathrm{s}$.« -/
theorem proton_isti_cas (r r' t t' : ℝ) (h : Krozi (1.602 * 10 ^ (-19 : ℤ)) 0.50 (1.673 * 10 ^ (-27 : ℤ)) r (2.0 * 10 ^ 6) t)
    (h' : Krozi (1.602 * 10 ^ (-19 : ℤ)) 0.50 (1.673 * 10 ^ (-27 : ℤ)) r' (4.0 * 10 ^ 6) t') :
    2 * π * r' = 2 * (2 * π * r) ∧ t' = t ∧ |t' - 1.31 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) := by
  have p1 := Real.pi_gt_d6
  have p2 := Real.pi_lt_d6
  refine ⟨by rw [(proton_dvojna r r' t t' h h').2.2.1]; ring, by rw [krozi_t h, krozi_t h'], ?_⟩
  rw [krozi_t h']
  norm_num [abs_lt]
  constructor <;> linarith

example := proton_isti_cas _ _ _ _ (krozi_obstaja (by positivity) (by norm_num) (by positivity) (by norm_num))
  (krozi_obstaja (by positivity) (by norm_num) (by positivity) (by norm_num))

/-! ## Preveri se -/

/-- Magnetna sila je pravokotna na hitrost.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-hitrost
besedilo: »To velja: Lorentzova sila je vektorski produkt, zato je pravokotna na $\vec v$.« -/
theorem kviz_hitrost (q : ℝ) (v B : Fin 3 → ℝ) : sila q v B = q • (v ⨯₃ B) ∧ sila q v B ⬝ᵥ v = 0 :=
  ⟨rfl, (pravokotna q v B).1⟩

/-- Če bi magnetna sila kazala vzdolž silnic (večkratnik B), bi bila nič.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-silnice
besedilo: »magnetna sila nikoli ne kaže vzdolž silnic« -/
theorem kviz_silnice (q k : ℝ) (v B : Fin 3 → ℝ) (h : sila q v B = k • B) : sila q v B = 0 := by
  have h1 := (pravokotna q v B).2
  have h2 : sila q v B ⬝ᵥ sila q v B = 0 := by
    conv_lhs => rw [h, dotProduct_smul, ← h, h1]
    simp
  exact dotProduct_self_eq_zero.mp h2

example := kviz_silnice 1 0 0 (![0, 0, 1]) (by simp [sila])

/-- Obhodni čas iste vrste delca pri dveh hitrostih; hitrejši opiše večji krog.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-obhodni-cas
besedilo: »$t_0 = \frac{2\pi m}{|q|B}$ ne vsebuje $v$. Hitrejši delec opiše večji krog v enakem času.« -/
theorem kviz_obhodni_cas (q B m r r' v v' t t' : ℝ) (h : Krozi |q| B m r v t) (h' : Krozi |q| B m r' v' t') :
    t = 2 * π * m / (|q| * B) ∧ t' = t ∧ (v < v' → r < r') :=
  ⟨krozi_t h, by rw [krozi_t h, krozi_t h'], (polmer_cas_odvisnost |q| B m r r' v v' t t' h h').2.2⟩

example := (kviz_obhodni_cas (-1) 1 1 _ _ 1 2 _ _ (krozi_obstaja (by norm_num) one_pos one_pos one_pos)
  (krozi_obstaja (by norm_num) one_pos one_pos two_pos)).2.2 one_lt_two

/-- Gibanje v homogenem magnetnem polju: sila pravokotna na hitrost, kinetična energija ves čas enaka.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-energija
besedilo: »Magnetna sila je ves čas pravokotna na hitrost, zato ne opravi dela in kinetična energija ostane enaka.« -/
theorem kviz_energija (q m : ℝ) (B : Fin 3 → ℝ) (x v a : ℝ → Fin 3 → ℝ) (hm : 0 < m) (h : Gibanje q m B x v a) (t : ℝ) :
    sila q (v t) B ⬝ᵥ v t = 0 ∧ 1 / 2 * m * velikost (v t) ^ 2 = 1 / 2 * m * velikost (v 0) ^ 2 :=
  ⟨(pravokotna _ _ _).1, (magnetna_ne_opravi_dela q m B x v a hm h t 0).2.1⟩

example := kviz_energija 1 1 _ _ _ _ one_pos gibanje_prica 1

/-- Hitrost v desno (os x), polje v zaslon (−z): sila je q·v·b v smeri navzgor (os y).
pomozno -/
theorem v_zaslon (q s b : ℝ) : sila q ![s, 0, 0] ![0, 0, -b] = ![0, q * s * b, 0] := by
  obtain ⟨h0, h1, h2⟩ := sila_komponente q ![s, 0, 0] ![0, 0, -b]
  ext i
  fin_cases i
  · simp only [Fin.zero_eta]; rw [h0]; simp
  · simp only [Fin.mk_one]; rw [h1]; simp; ring
  · simp only [Fin.reduceFinMk]; rw [h2]; simp

/-- Hitrost v desno (+x), polje v zaslon (−z), navzgor je +y: na pozitiven naboj kaže sila navzgor, sila navzdol pomeni negativen naboj.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-predznak
besedilo: »Za pozitiven naboj desna roka (prsti v desno, pokrčeni v zaslon) da silo navzgor. Tir gre navzdol, torej je naboj nasprotnega predznaka.« -/
theorem kviz_predznak (q s b : ℝ) (hs : 0 < s) (hb : 0 < b) :
    (0 < q → 0 < sila q ![s, 0, 0] ![0, 0, -b] 1) ∧ (sila q ![s, 0, 0] ![0, 0, -b] 1 < 0 → q < 0) := by
  rw [v_zaslon]
  have h : 0 < s * b := by positivity
  simp only [cons_val_one, cons_val_zero, mul_assoc]
  exact ⟨fun hq => mul_pos hq h, fun hq => by
    by_contra hc
    linarith [mul_nonneg (not_lt.mp hc) h.le]⟩

example := (kviz_predznak (-1) 1 1 one_pos one_pos).2 (by rw [v_zaslon]; simp)

/-- Naboj 0: sila je nič, zato se hitrost ne spreminja (gibanje je premo in enakomerno).
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-nevtralen
besedilo: »Na nevtralen delec magnetno polje ne deluje, zato bi letel naravnost.« -/
theorem kviz_nevtralen (m : ℝ) (B : Fin 3 → ℝ) (x v a : ℝ → Fin 3 → ℝ) (hm : 0 < m) (h : Gibanje 0 m B x v a) :
    (∀ u, sila 0 u B = 0) ∧ ∀ t, v t = v 0 := by
  have h0 : ∀ u, sila 0 u B = 0 := fun u => by simp [sila]
  refine ⟨h0, fun t => funext fun i => ?_⟩
  have ha : ∀ t, a t = 0 := fun t => (smul_eq_zero.mp ((h.2.2 t).trans (h0 _))).resolve_left hm.ne'
  have hd : ∀ t, HasDerivAt (fun t => v t i) 0 t := fun t => (h.2.1 t i).congr_deriv (by rw [ha t]; rfl)
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0

example := kviz_nevtralen 1 (![0, 0, 1]) (fun t => ![t, 0, 0]) (fun _ => ![1, 0, 0]) (fun _ => 0) one_pos
  ⟨fun t i => by fin_cases i <;> simp [hasDerivAt_id', hasDerivAt_const], fun t _ => hasDerivAt_const t _, fun _ => by simp [sila]⟩

/-- Ista postavitev: sila na pozitiven naboj ima smer +y; tir zavija navzdol (sila ima smer −y) natanko pri negativnem naboju.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-negativen
besedilo: »Sila na pozitiven naboj bi kazala navzgor. Tir zavija navzdol, zato je naboj negativen« -/
theorem kviz_negativen (q s b : ℝ) (hs : 0 < s) (hb : 0 < b) :
    (0 < q → 0 < sila q ![s, 0, 0] ![0, 0, -b] 1) ∧ (sila q ![s, 0, 0] ![0, 0, -b] 1 < 0 ↔ q < 0) := by
  refine ⟨(kviz_predznak q s b hs hb).1, (kviz_predznak q s b hs hb).2, fun hq => ?_⟩
  rw [v_zaslon]
  simp only [cons_val_one, cons_val_zero, mul_assoc]
  exact mul_neg_of_neg_of_pos hq (by positivity)

example := kviz_negativen (-1) 1 1 one_pos one_pos

/-- Iz izmerjene razdalje d (premer kroga) in znane hitrosti sledi masa iona.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-masa
besedilo: »Masa sledi iz $d = 2r = \frac{2mv}{eB_2}$.« -/
theorem kviz_masa (q B₂ m r v t d : ℝ) (h : Krozi q B₂ m r v t) (hd : d = 2 * r) :
    d = 2 * m * v / (q * B₂) ∧ m = q * B₂ * d / (2 * v) := by
  have e : d = 2 * m * v / (q * B₂) := by rw [hd, krozi_r h]; ring
  refine ⟨e, ?_⟩
  rw [e]
  obtain ⟨hq, hB, -, -, hv, -⟩ := h
  field_simp

example := kviz_masa 1 1 1 _ 1 _ _ (krozi_obstaja one_pos one_pos one_pos one_pos) rfl

/-- S tokom 50 namesto 0,050 A dobimo 6116 g (na celo število), prava masa pa je tisočkrat manjša.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-miliamperi
besedilo: »Miliamperov nisi pretvoril v ampere: $50\,\mathrm{mA} = 0{,}050\,\mathrm{A}$.« -/
theorem kviz_miliamperi : (50 * 0.001 : ℝ) = 0.050 ∧ |(50 * 3.0 * 0.40 / 9.81 : ℝ) * 1000 - 6116| < 0.5 ∧
    (50 * 3.0 * 0.40 / 9.81 : ℝ) = 1000 * (0.050 * 3.0 * 0.40 / 9.81) := by
  refine ⟨by norm_num, by norm_num [abs_lt], by norm_num⟩

/-- 0,06 je sila v N; masa iz F = mg je druga.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-njutni
besedilo: »To je sila v newtonih. Maso dobiš z $m = \frac{F}{g}$ in jo pretvoriš v grame.« -/
theorem kviz_njutni (F m : ℝ) (hF : F = 0.050 * 3.0 * 0.40) (h : F = m * 9.81) : F = 0.06 ∧ m = F / 9.81 ∧ 1000 * m ≠ 0.06 := by
  have e : F = 0.06 := by rw [hF]; norm_num
  refine ⟨e, by rw [h]; norm_num, ?_⟩
  intro hc; rw [e] at h; linarith

example := kviz_njutni 0.06 (0.06 / 9.81) (by norm_num) (by norm_num)

/-- 0,060 kg = 60 g; pravilna masa je F/g, torej 9,81-krat manjša.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-kilogrami
besedilo: »Silo $0{,}060\,\mathrm{N}$ si zapisal kot $0{,}060\,\mathrm{kg}$. Deliti moraš še z $g$.« -/
theorem kviz_kilogrami (m : ℝ) (h : 0.060 = m * 9.81) : (0.060 * 1000 : ℝ) = 60 ∧ m = 0.060 / 9.81 ∧ 1000 * m ≠ 60 := by
  refine ⟨by norm_num, by linarith, ?_⟩
  intro hc; linarith

example := kviz_kilogrami (0.060 / 9.81) (by norm_num)

/-- Masa žafrana iz ravnovesja ΔI·l·B = mg, v kg in g na dve veljavni mesti.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-zafran
besedilo: »$F = \Delta I\, l B = 0{,}050 \cdot 3{,}0 \cdot 0{,}40\,\mathrm{N} = 0{,}060\,\mathrm{N}$, $m = \frac{F}{g} \approx 6{,}1 \cdot 10^{-3}\,\mathrm{kg} = 6{,}1\,\mathrm{g}$.« -/
theorem kviz_zafran (F m : ℝ) (hF : F = 0.050 * 3.0 * 0.40) (h : F = m * 9.81) :
    F = 0.060 ∧ m = F / 9.81 ∧ |m - 6.1 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) ∧ |1000 * m - 6.1| < 0.05 := by
  have e : F = 0.060 := by rw [hF]; norm_num
  have e2 : m = 0.060 / 9.81 := by rw [e] at h; linarith
  refine ⟨e, by rw [e2, e], ?_, ?_⟩ <;> rw [e2] <;> norm_num [abs_lt]

example := kviz_zafran 0.06 (0.06 / 9.81) (by norm_num) (by norm_num)

/-- Magnetna sila ima moč nič, velikost hitrosti je v vseh trenutkih enaka.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-korak1
besedilo: »magnetna sila ne opravi dela, zato je velikost hitrosti stalna.« -/
theorem kviz_korak1 (q m : ℝ) (B : Fin 3 → ℝ) (x v a : ℝ → Fin 3 → ℝ) (hm : 0 < m) (h : Gibanje q m B x v a) (t t' : ℝ) :
    (m • a t) ⬝ᵥ v t = 0 ∧ velikost (v t) = velikost (v t') :=
  ⟨(magnetna_ne_opravi_dela q m B x v a hm h t t').1, (magnetna_ne_opravi_dela q m B x v a hm h t t').2.2⟩

example := kviz_korak1 1 1 _ _ _ _ one_pos gibanje_prica 0 1

/-- Iz e·p·B = m·p²/r (p je pravokotna komponenta hitrosti) sledi polmer iz koraka 3.
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-korak3
besedilo: »magnetna sila $e v_\perp B$ je sila proti središču, iz tega sledi ta polmer.« -/
theorem kviz_korak3 (q p B m r : ℝ) (hq : 0 < q) (hp : 0 < p) (hB : 0 < B) (hr : 0 < r) (h : q * p * B = m * p ^ 2 / r) :
    r = m * p / (q * B) := (polmer_q q p B m r hq hp hB hr).mp h

example := kviz_korak3 1 1 1 1 1 one_pos one_pos one_pos one_pos (by norm_num)

/-- Elektron s 4,0·10⁶ m/s pod kotom 30° v polju 1,0 mT: pravokotna komponenta je 2,0·10⁶ m/s, komponenta s kosinusom je vzdolž polja (in ni enaka), polmer je 1,1 cm (na eno decimalko).
trditev: FIZ-TEK-SS/magnetno-polje-in-lorentzova-sila#kviz-polmer
besedilo: »pravokotna komponenta $v_\perp = v\sin 30^\circ = 2{,}0 \cdot 10^6\,\mathrm{m/s}$. S kosinusom bi dijak dobil komponento vzdolž polja. Pravilni polmer je $1{,}1\,\mathrm{cm}$.« -/
theorem kviz_polmer (r t : ℝ) (v B : Fin 3 → ℝ) (hv : velikost v = 4.0 * 10 ^ 6) (hB : 0 < velikost B)
    (hα : v ⬝ᵥ B = velikost v * velikost B * cos (π / 6))
    (h : Krozi (1.602 * 10 ^ (-19 : ℤ)) (1.0 * 10 ^ (-3 : ℤ)) (9.109 * 10 ^ (-31 : ℤ)) r (4.0 * 10 ^ 6 * sin (π / 6)) t) :
    velikost (v - ((v ⬝ᵥ B) / (B ⬝ᵥ B)) • B) = 4.0 * 10 ^ 6 * sin (π / 6) ∧ 4.0 * 10 ^ 6 * sin (π / 6) = 2.0 * 10 ^ 6 ∧
      v ⬝ᵥ B / velikost B = 4.0 * 10 ^ 6 * cos (π / 6) ∧ cos (π / 6) ≠ sin (π / 6) ∧ |100 * r - 1.1| < 0.05 := by
  have hn := napaka_komponenta 1 (π / 6) v B hB (by positivity) (by linarith [Real.pi_pos]) hα
  rw [hv] at hn
  have hs : 4.0 * 10 ^ 6 * sin (π / 6) = 2.0 * 10 ^ 6 := by rw [sin_pi_div_six]; norm_num
  refine ⟨hn.2.2.1, hs, hn.1, ?_, ?_⟩
  · rw [sin_pi_div_six, cos_pi_div_six]
    have := koren3.1
    intro hc; linarith
  · rw [krozi_r h, hs]; norm_num [abs_lt]

/-- Priča za kot 30°: v = 4,0·10⁶·(1/2, 0, √3/2), B = (0, 0, 1).
pomozno -/
theorem kot30_prica : velikost ![2000000, 0, 2000000 * √3] = 4.0 * 10 ^ 6 ∧ velikost ![0, 0, 1] = 1 := by
  constructor
  · have h4 : (4.0 * 10 ^ 6 : ℝ) = 4000000 := by norm_num
    rw [h4, velikost, Real.sqrt_eq_iff_eq_sq (by rw [skalarni]; simp; positivity) (by norm_num), skalarni]
    have : √3 * √3 = (3 : ℝ) := Real.mul_self_sqrt (by norm_num)
    simp only [cons_val_zero, cons_val_one, cons_val]
    linear_combination 2000000 ^ 2 * this
  · simp [velikost]

example := kviz_polmer _ _ (![2000000, 0, 2000000 * √3]) (![0, 0, 1]) kot30_prica.1 (by rw [kot30_prica.2]; norm_num)
  (by rw [kot30_prica.1, kot30_prica.2, skalarni, cos_pi_div_six]; norm_num; ring)
  (krozi_obstaja (by positivity) (by positivity) (by positivity) (by rw [sin_pi_div_six]; norm_num))

end Evklid.Lekcije.FIZ_TEK_SS.MagnetnoPoljeInLorentzovaSila
