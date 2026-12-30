/-
vir: content/lessons/FIZ-TEK-SS/gravitacija-in-krozenje.md
sha256: 3cfcbe77204b92c9d1db354bf54230703a4b14e9fb7dd44b00424dadc5380701
Model: količine so realna števila v osnovnih enotah SI; kjer lekcija računa v km, h ali dnevih, to pove docstring. Enakomerno kroženje
je gibanje (r cos ωt, r sin ωt), hitrost in pospešek sta odvoda. `Krozi G M m r v t` pove, da telo z maso m kroži okoli telesa z maso M
na razdalji r (od središča) s hitrostjo v in obhodnim časom t: 2. Newtonov zakon z gravitacijo kot edino silo, GmM/r² = m·v²/r, in obseg
2πr = v·t. Potenca z eksponentom 2/3 je realna potenca. 2. Keplerjev zakon je izpeljan za gibanje v ravnini s pospeškom, ki je ves čas
usmerjen proti središču (ali od njega); ploščina je integral ½(x·v_y − y·v_x).
Ni v Leanu: goli zapis gravitacijskega zakona (uporabljen je kot predpostavka), vrednosti G, M, R in merjeni polmeri ter časi, 1. Keplerjev
zakon (da so tiri elipse), geostacionarni polmer 42 160 km kot merjen podatek, breztežnost, lega antene, risbe, simulaciji, vrstni red
korakov v kvizu, napačni korak naloge o Juretu (dokazano je, da ni pravilen).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_SS.GravitacijaInKrozenje

open Real

/-- Telo z maso `m` kroži okoli telesa z maso `M` po krožnici s polmerom `r`, s hitrostjo `v` in obhodnim časom `t`. -/
def Krozi (G M m r v t : ℝ) : Prop :=
  0 < G ∧ 0 < M ∧ 0 < m ∧ 0 < r ∧ 0 < v ∧ 0 < t ∧ G * m * M / r ^ 2 = m * (v ^ 2 / r) ∧ v * t = 2 * π * r

/-- Kroženje obstaja za vsak polmer.
pomozno -/
theorem krozi_obstaja {G M m r : ℝ} (hG : 0 < G) (hM : 0 < M) (hm : 0 < m) (hr : 0 < r) :
    Krozi G M m r (√(G * M / r)) (2 * π * r / √(G * M / r)) := by
  have hv : 0 < √(G * M / r) := Real.sqrt_pos.mpr (by positivity)
  refine ⟨hG, hM, hm, hr, hv, by positivity, ?_, by field_simp⟩
  rw [Real.sq_sqrt (by positivity)]
  field_simp

/-- Priča: vse količine enake 1.
pomozno -/
theorem krozi_enota : Krozi 1 1 1 1 1 (2 * π) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by positivity, by norm_num, by ring⟩

/-- Kvadrat hitrosti na krožnici.
pomozno -/
theorem krozi_v2 {G M m r v t : ℝ} (h : Krozi G M m r v t) : v ^ 2 = G * M / r := by
  obtain ⟨-, -, hm, hr, -, -, h, -⟩ := h
  field_simp at h ⊢
  linarith

/-- Hitrost na krožnici.
pomozno -/
theorem krozi_v {G M m r v t : ℝ} (h : Krozi G M m r v t) : v = √(G * M / r) := by
  rw [← krozi_v2 h, Real.sqrt_sq h.2.2.2.2.1.le]

/-- 3. Keplerjev zakon.
pomozno -/
theorem krozi_kepler {G M m r v t : ℝ} (h : Krozi G M m r v t) : r ^ 3 / t ^ 2 = G * M / (4 * π ^ 2) := by
  have h2 := krozi_v2 h
  obtain ⟨-, -, -, hr, -, ht, -, hv⟩ := h
  have hv' : v = 2 * π * r / t := by rw [eq_div_iff ht.ne', hv]
  have hp := Real.pi_pos
  rw [hv'] at h2
  field_simp at h2 ⊢
  linarith

/-- Iz x³ = y² sledi x = y^(2/3) in obratno.
pomozno -/
theorem koren23 {x y : ℝ} (hx : 0 < x) (hy : 0 < y) : x ^ 3 = y ^ 2 ↔ x = y ^ (2 / 3 : ℝ) := by
  have h3 : (y ^ (2 / 3 : ℝ)) ^ 3 = y ^ 2 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hy.le, ← Real.rpow_natCast]; norm_num
  constructor
  · intro h
    exact (pow_left_inj₀ hx.le (by positivity) (by norm_num : (3 : ℕ) ≠ 0)).mp (h.trans h3.symm)
  · rintro rfl; exact h3

/-- Meji za potenco 2/3.
pomozno -/
theorem meji23 {a b y : ℝ} (hb : 0 ≤ b) (hy : 0 < y) (h1 : a ^ 3 < y ^ 2) (h2 : y ^ 2 < b ^ 3) :
    a < y ^ (2 / 3 : ℝ) ∧ y ^ (2 / 3 : ℝ) < b := by
  have h3 := (koren23 (Real.rpow_pos_of_pos hy (2 / 3)) hy).mpr rfl
  rw [← h3] at h1 h2
  exact ⟨lt_of_pow_lt_pow_left₀ 3 (by positivity) h1, lt_of_pow_lt_pow_left₀ 3 hb h2⟩

/-- 3. Keplerjev zakon, rešen za polmer.
pomozno -/
theorem kepler_polmer {r₁ t₁ r₂ t₂ : ℝ} (h1 : 0 < r₁) (h2 : 0 < t₁) (h3 : 0 < r₂) (h4 : 0 < t₂) :
    r₁ ^ 3 / t₁ ^ 2 = r₂ ^ 3 / t₂ ^ 2 ↔ r₁ = r₂ * (t₁ / t₂) ^ (2 / 3 : ℝ) := by
  have h := koren23 (x := r₁ / r₂) (y := t₁ / t₂) (by positivity) (by positivity)
  rw [div_eq_iff h3.ne', mul_comm _ r₂] at h
  rw [← h, div_pow, div_pow, div_eq_div_iff (by positivity) (by positivity), div_eq_div_iff (by positivity) (by positivity)]
  constructor <;> intro h <;> linarith

/-! ## Kroženje -/

/-- Odvodi pri enakomernem kroženju: hitrost in pospešek iz lege.
pomozno -/
theorem krozenje_odvodi {r w : ℝ} {vx vy ax ay : ℝ → ℝ} (hvx : ∀ t, HasDerivAt (fun t => r * cos (w * t)) (vx t) t)
    (hvy : ∀ t, HasDerivAt (fun t => r * sin (w * t)) (vy t) t) (hax : ∀ t, HasDerivAt vx (ax t) t)
    (hay : ∀ t, HasDerivAt vy (ay t) t) (t : ℝ) :
    vx t = -(r * w * sin (w * t)) ∧ vy t = r * w * cos (w * t) ∧
      ax t = -(w ^ 2 * (r * cos (w * t))) ∧ ay t = -(w ^ 2 * (r * sin (w * t))) := by
  have hl : ∀ t : ℝ, HasDerivAt (fun t => w * t) w t := fun t => by simpa using (hasDerivAt_id t).const_mul w
  have e1 : vx = fun t => -(r * w * sin (w * t)) := funext fun t =>
    (hvx t).unique (((hl t).cos.const_mul r).congr_deriv (by ring))
  have e2 : vy = fun t => r * w * cos (w * t) := funext fun t =>
    (hvy t).unique (((hl t).sin.const_mul r).congr_deriv (by ring))
  subst e1 e2
  exact ⟨rfl, rfl, (hax t).unique (((hl t).sin.const_mul (r * w)).neg.congr_deriv (by ring)),
    (hay t).unique (((hl t).cos.const_mul (r * w)).congr_deriv (by ring))⟩

/-- Priča za izreke o kroženju: polmer 1, kotna hitrost 1.
pomozno -/
theorem krozenje_prica : (∀ t, HasDerivAt (fun t => 1 * cos (1 * t)) (-sin t) t) ∧
    (∀ t, HasDerivAt (fun t => 1 * sin (1 * t)) (cos t) t) ∧ (∀ t, HasDerivAt (fun t => -sin t) (-cos t) t) ∧
    (∀ t, HasDerivAt cos (-sin t) t) :=
  ⟨fun t => by simpa using hasDerivAt_cos t, fun t => by simpa using hasDerivAt_sin t,
    fun t => (hasDerivAt_sin t).neg, fun t => hasDerivAt_cos t⟩

/-- Enakomerno kroženje okoli izhodišča: pospešek je negativni večkratnik krajevnega vektorja, torej kaže proti središču, in ni nič.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#pospesek-proti-srediscu
besedilo: »Vsako kroženje ima zato pospešek proti središču, **centripetalni pospešek** $a_r$.« -/
theorem pospesek_proti_srediscu (r w : ℝ) (vx vy ax ay : ℝ → ℝ) (hr : 0 < r) (hw : w ≠ 0)
    (hvx : ∀ t, HasDerivAt (fun t => r * cos (w * t)) (vx t) t) (hvy : ∀ t, HasDerivAt (fun t => r * sin (w * t)) (vy t) t)
    (hax : ∀ t, HasDerivAt vx (ax t) t) (hay : ∀ t, HasDerivAt vy (ay t) t) :
    (∃ k > 0, ∀ t, ax t = -k * (r * cos (w * t)) ∧ ay t = -k * (r * sin (w * t))) ∧ ∀ t, ax t ^ 2 + ay t ^ 2 ≠ 0 := by
  refine ⟨⟨w ^ 2, by positivity, fun t => ?_⟩, fun t => ?_⟩ <;> obtain ⟨-, -, h1, h2⟩ := krozenje_odvodi hvx hvy hax hay t
  · exact ⟨by rw [h1]; ring, by rw [h2]; ring⟩
  · have e : ax t ^ 2 + ay t ^ 2 = (w ^ 2 * r) ^ 2 := by
      rw [h1, h2]; linear_combination (w ^ 2 * r) ^ 2 * sin_sq_add_cos_sq (w * t)
    rw [e]; positivity

example := pospesek_proti_srediscu 1 1 _ _ _ _ one_pos one_ne_zero krozenje_prica.1 krozenje_prica.2.1 krozenje_prica.2.2.1 krozenje_prica.2.2.2

/-- Velikost pospeška je v²/r.
pomozno -/
theorem velikost_pospeska {r w v a : ℝ} {vx vy ax ay : ℝ → ℝ} (hr : 0 < r)
    (hvx : ∀ t, HasDerivAt (fun t => r * cos (w * t)) (vx t) t) (hvy : ∀ t, HasDerivAt (fun t => r * sin (w * t)) (vy t) t)
    (hax : ∀ t, HasDerivAt vx (ax t) t) (hay : ∀ t, HasDerivAt vy (ay t) t) (t : ℝ)
    (hv : v = √(vx t ^ 2 + vy t ^ 2)) (ha : a = √(ax t ^ 2 + ay t ^ 2)) : v = r * |w| ∧ a = v ^ 2 / r := by
  obtain ⟨h1, h2, h3, h4⟩ := krozenje_odvodi hvx hvy hax hay t
  have hsc := sin_sq_add_cos_sq (w * t)
  have e1 : vx t ^ 2 + vy t ^ 2 = (r * |w|) ^ 2 := by
    rw [h1, h2, mul_pow r |w|, sq_abs]; linear_combination (r * w) ^ 2 * hsc
  have e2 : ax t ^ 2 + ay t ^ 2 = (w ^ 2 * r) ^ 2 := by
    rw [h3, h4]; linear_combination (w ^ 2 * r) ^ 2 * hsc
  rw [e1, Real.sqrt_sq (by positivity)] at hv
  rw [e2, Real.sqrt_sq (by positivity)] at ha
  refine ⟨hv, ?_⟩
  rw [ha, hv, mul_pow, sq_abs]; field_simp

/-- Izpeljava iz odvodov: v in a sta velikosti hitrosti in pospeška pri enakomernem kroženju s polmerom r.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#centripetalni-pospesek
besedilo: »$$a_r = \frac{v^2}{r}$$« -/
theorem centripetalni_pospesek (r w v a : ℝ) (vx vy ax ay : ℝ → ℝ) (hr : 0 < r)
    (hvx : ∀ t, HasDerivAt (fun t => r * cos (w * t)) (vx t) t) (hvy : ∀ t, HasDerivAt (fun t => r * sin (w * t)) (vy t) t)
    (hax : ∀ t, HasDerivAt vx (ax t) t) (hay : ∀ t, HasDerivAt vy (ay t) t) (t : ℝ)
    (hv : v = √(vx t ^ 2 + vy t ^ 2)) (ha : a = √(ax t ^ 2 + ay t ^ 2)) : a = v ^ 2 / r :=
  (velikost_pospeska hr hvx hvy hax hay t hv ha).2

example := centripetalni_pospesek 1 1 _ _ _ _ _ _ one_pos krozenje_prica.1 krozenje_prica.2.1 krozenje_prica.2.2.1 krozenje_prica.2.2.2 0 rfl rfl

/-- V obhodnem času telo s hitrostjo v prevozi obseg kroga.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#hitrost-obhod
besedilo: »$v = \frac{2\pi r}{t_0}$« -/
theorem hitrost_obhod (v r t : ℝ) (ht : 0 < t) : v * t = 2 * π * r ↔ v = 2 * π * r / t := (eq_div_iff ht.ne').symm

example := hitrost_obhod 1 1 (2 * π) (by positivity)

/-- Iz a = v²/r in v = 2πr/t₀.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#pospesek-obhodni-cas
besedilo: »$$a_r = \frac{4\pi^2 r}{t_0^2}$$« -/
theorem pospesek_obhodni_cas (a v r t : ℝ) (hr : 0 < r) (ht : 0 < t) (ha : a = v ^ 2 / r) (hv : v * t = 2 * π * r) :
    a = 4 * π ^ 2 * r / t ^ 2 := by
  rw [ha, (hitrost_obhod v r t ht).mp hv]; field_simp; ring

example := pospesek_obhodni_cas 1 1 1 (2 * π) one_pos (by positivity) (by norm_num) (by ring)

/-! ## Satelit na tiru -/

/-- Enačba F_g = m·a_r je enakovredna enačbi brez mase satelita.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#masa-se-pokrajsa
besedilo: »Ko $F_g$ izenačiš z $m a_r = m\frac{v^2}{r}$, se masa satelita pokrajša« -/
theorem masa_se_pokrajsa (G M m r v : ℝ) (hm : 0 < m) (hr : 0 < r) :
    G * m * M / r ^ 2 = m * (v ^ 2 / r) ↔ G * M / r = v ^ 2 := by
  field_simp

example := masa_se_pokrajsa 1 1 1 1 1 one_pos one_pos

/-- Edina pozitivna hitrost, pri kateri je gravitacija enaka m·a_r.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#krozna-hitrost
besedilo: »$$v = \sqrt{\frac{G M}{r}}$$« -/
theorem krozna_hitrost (G M m r v : ℝ) (hG : 0 < G) (hM : 0 < M) (hm : 0 < m) (hr : 0 < r) (hv : 0 < v) :
    G * m * M / r ^ 2 = m * (v ^ 2 / r) ↔ v = √(G * M / r) := by
  rw [masa_se_pokrajsa G M m r v hm hr, eq_comm, eq_comm (a := v), Real.sqrt_eq_iff_eq_sq (by positivity) hv.le, eq_comm]

example := krozna_hitrost 1 1 1 1 1 one_pos one_pos one_pos one_pos one_pos

/-- Nižji satelit je hitrejši.
pomozno -/
theorem nizji_hitrejsi {G M m m' r r' v v' t t' : ℝ} (h : Krozi G M m r v t) (h' : Krozi G M m' r' v' t') (hr : r < r') :
    v' < v := by
  rw [krozi_v h, krozi_v h']
  obtain ⟨hG, hM, -, h0, -⟩ := h
  exact Real.sqrt_lt_sqrt (by have := h0.trans hr; positivity) (div_lt_div_of_pos_left (by positivity) h0 hr)

/-- Obhodni čas je odvisen le od polmera.
pomozno -/
theorem obhodni_cas {G M m r v t : ℝ} (h : Krozi G M m r v t) : t = 2 * π * r / √(G * M / r) := by
  rw [← krozi_v h, eq_div_iff h.2.2.2.2.1.ne', mul_comm]; exact h.2.2.2.2.2.2.2

/-- Telesi z masama m in m' na isti krožnici imata enako hitrost; na manjšem polmeru je hitrost večja.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#enako-hitro
besedilo: »Vsa telesa na isti krožnici, lahka in težka, krožijo enako hitro. Nižji satelit kroži hitreje.« -/
theorem enako_hitro (G M m m' r r' v v' t t' : ℝ) (h : Krozi G M m r v t) (h' : Krozi G M m' r' v' t') :
    (r = r' → v = v') ∧ (r < r' → v' < v) :=
  ⟨fun hr => by rw [krozi_v h, krozi_v h', hr], nizji_hitrejsi h h'⟩

example := (enako_hitro 1 1 1 2 1 1 _ _ _ _ (krozi_obstaja one_pos one_pos one_pos one_pos)
  (krozi_obstaja one_pos one_pos two_pos one_pos)).1 rfl

/-! ## Tabela satelitov in 3. Keplerjev zakon -/

/-- Vrstica tabele: r v km, t₀ v h, količnik v enotah 10¹¹ km³/h² na tri decimalke.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#tabela-iss
besedilo: »| ISS | $6\,790$ | $1{,}548$ | $1{,}306$ |« -/
theorem tabela_iss : |(6790 : ℝ) ^ 3 / 1.548 ^ 2 / 10 ^ 11 - 1.306| < 0.0005 := by norm_num [abs_lt]

/-- Vrstica tabele: r v km, t₀ v h, količnik v enotah 10¹¹ km³/h² na tri decimalke.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#tabela-gps
besedilo: »| GPS | $26\,560$ | $11{,}97$ | $1{,}308$ |« -/
theorem tabela_gps : |(26560 : ℝ) ^ 3 / 11.97 ^ 2 / 10 ^ 11 - 1.308| < 0.0005 := by norm_num [abs_lt]

/-- Vrstica tabele: r v km, t₀ v h, količnik v enotah 10¹¹ km³/h² na tri decimalke.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#tabela-geostacionarni
besedilo: »| geostac. | $42\,160$ | $23{,}93$ | $1{,}309$ |« -/
theorem tabela_geostacionarni : |(42160 : ℝ) ^ 3 / 23.93 ^ 2 / 10 ^ 11 - 1.309| < 0.0005 := by norm_num [abs_lt]

/-- Vrstica tabele: r v km, t₀ v h, količnik v enotah 10¹¹ km³/h² na tri decimalke.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#tabela-luna
besedilo: »| Luna | $384\,400$ | $655{,}7$ | $1{,}321$ |« -/
theorem tabela_luna : |(384400 : ℝ) ^ 3 / 655.7 ^ 2 / 10 ^ 11 - 1.321| < 0.0005 := by norm_num [abs_lt]

/-- Največji in najmanjši polmer iz tabele se razlikujeta za faktor 57 (na celo število), količnika pa za manj kot 1,2 %; za vsa telesa, ki krožijo okoli istega telesa, je količnik enak.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#kepler-tretji
besedilo: »Polmeri se razlikujejo za faktor $57$, količnik v zadnjem stolpcu pa skoraj nič. To je **3. Keplerjev zakon**: za vsa telesa okoli istega osrednjega telesa je $r^3/t_0^2$ enak.« -/
theorem kepler_tretji : |(384400 / 6790 : ℝ) - 57| < 0.5 ∧ (1.321 / 1.306 : ℝ) < 1.012 ∧
    ∀ G M m m' r r' v v' t t' : ℝ, Krozi G M m r v t → Krozi G M m' r' v' t' → r ^ 3 / t ^ 2 = r' ^ 3 / t' ^ 2 :=
  ⟨by norm_num [abs_lt], by norm_num, fun _ _ _ _ _ _ _ _ _ _ h h' => by rw [krozi_kepler h, krozi_kepler h']⟩

example := kepler_tretji.2.2 1 1 1 1 1 1 1 1 _ _ krozi_enota krozi_enota

/-- Iz GmM/r² = m·v²/r in v·t₀ = 2πr.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#kepler-konstanta
besedilo: »$$\frac{r^3}{t_0^2} = \frac{G M}{4\pi^2}$$« -/
theorem kepler_konstanta (G M m r v t : ℝ) (h : Krozi G M m r v t) : r ^ 3 / t ^ 2 = G * M / (4 * π ^ 2) := krozi_kepler h

example := kepler_konstanta 1 1 1 1 1 _ krozi_enota

/-- Če satelit ni zanemarljivo lahek, telesi krožita okoli skupnega težišča: satelit na razdalji s = rM/(M + m) od njega. Količnik je tedaj G(M + m)/(4π²), večji kot pri zelo lahkem telesu.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#lunin-kolicnik
besedilo: »Luna ima malo večji količnik, ker ni zanemarljivo lahka v primerjavi z Zemljo.« -/
theorem lunin_kolicnik (G M m r s t : ℝ) (hG : 0 < G) (hM : 0 < M) (hm : 0 < m) (hr : 0 < r) (ht : 0 < t)
    (hs : (M + m) * s = M * r) (h : G * m * M / r ^ 2 = m * (4 * π ^ 2 * s / t ^ 2)) :
    r ^ 3 / t ^ 2 = G * (M + m) / (4 * π ^ 2) ∧ G * M / (4 * π ^ 2) < r ^ 3 / t ^ 2 := by
  have hp := Real.pi_pos
  have hs' : s = M * r / (M + m) := by rw [eq_div_iff (by positivity)]; linarith
  have e : r ^ 3 / t ^ 2 = G * (M + m) / (4 * π ^ 2) := by
    rw [hs'] at h
    field_simp at h ⊢
    linarith
  refine ⟨e, ?_⟩
  rw [e]
  exact div_lt_div_of_pos_right (by nlinarith) (by positivity)

example := lunin_kolicnik 1 1 1 1 (1 / 2) (√2 * π) one_pos one_pos one_pos one_pos (by positivity) (by norm_num) (by
  rw [mul_pow, Real.sq_sqrt (by norm_num)]; field_simp; norm_num)

/-! ## Elipsa in 2. Keplerjev zakon -/

/-- Elipsa s polosema a ≥ b: za gorišči (±c, 0), c² = a² − b², je vsota razdalj do vsake točke (a cos u, b sin u) elipse enaka 2a.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#gorisci
besedilo: »Gorišči sta točki na najdaljšem premeru elipse, za kateri je vsota razdalj do katerekoli točke elipse enaka.« -/
theorem gorisci (a b c u : ℝ) (hc : 0 ≤ c) (hb : b ^ 2 = a ^ 2 - c ^ 2) (hca : c ≤ a) :
    √((a * cos u - c) ^ 2 + (b * sin u) ^ 2) + √((a * cos u + c) ^ 2 + (b * sin u) ^ 2) = 2 * a := by
  have hsc := sin_sq_add_cos_sq u
  have h1 : |c * cos u| ≤ a := by
    rw [abs_mul, abs_of_nonneg hc]
    exact (mul_le_of_le_one_right hc (abs_cos_le_one u)).trans hca
  obtain ⟨h2, h3⟩ := abs_le.mp h1
  have e1 : (a * cos u - c) ^ 2 + (b * sin u) ^ 2 = (a - c * cos u) ^ 2 := by
    rw [mul_pow b, hb]; linear_combination (a ^ 2 - c ^ 2) * hsc
  have e2 : (a * cos u + c) ^ 2 + (b * sin u) ^ 2 = (a + c * cos u) ^ 2 := by
    rw [mul_pow b, hb]; linear_combination (a ^ 2 - c ^ 2) * hsc
  rw [e1, e2, Real.sqrt_sq (by linarith), Real.sqrt_sq (by linarith)]
  ring

example := gorisci 5 3 4 1 (by norm_num) (by norm_num) (by norm_num)

/-- Pri centralni sili je x·v_y − y·v_x stalen.
pomozno -/
theorem ploscinska_hitrost {x y vx vy k : ℝ → ℝ} (hx : ∀ t, HasDerivAt x (vx t) t) (hy : ∀ t, HasDerivAt y (vy t) t)
    (hvx : ∀ t, HasDerivAt vx (k t * x t) t) (hvy : ∀ t, HasDerivAt vy (k t * y t) t) (t t' : ℝ) :
    x t * vy t - y t * vx t = x t' * vy t' - y t' * vx t' := by
  have hd : ∀ t, HasDerivAt (fun t => x t * vy t - y t * vx t) 0 t := fun t => by
    refine (((hx t).mul (hvy t)).sub ((hy t).mul (hvx t))).congr_deriv ?_
    ring
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t t'

/-- Sonce je v izhodišču, pospešek planeta je ves čas usmerjen vzdolž zveznice (k(t)·(x, y)); ploščina, ki jo zveznica opiše v času od t do t + d, je odvisna le od d.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#kepler-drugi
besedilo: »zveznica Sonce–planet v enakih časih opiše enake ploščine.« -/
theorem kepler_drugi (x y vx vy k : ℝ → ℝ) (hx : ∀ t, HasDerivAt x (vx t) t) (hy : ∀ t, HasDerivAt y (vy t) t)
    (hvx : ∀ t, HasDerivAt vx (k t * x t) t) (hvy : ∀ t, HasDerivAt vy (k t * y t) t) (t t' d : ℝ) :
    ∫ s in t..t + d, 1 / 2 * (x s * vy s - y s * vx s) = ∫ s in t'..t' + d, 1 / 2 * (x s * vy s - y s * vx s) := by
  have h : ∀ s, 1 / 2 * (x s * vy s - y s * vx s) = 1 / 2 * (x 0 * vy 0 - y 0 * vx 0) := fun s => by
    rw [ploscinska_hitrost hx hy hvx hvy s 0]
  simp only [h, intervalIntegral.integral_const]
  simp

/-- Priča: enakomerno kroženje z enotskim polmerom.
pomozno -/
theorem kepler_prica : (∀ t, HasDerivAt (fun s => -sin s) (-1 * cos t) t) ∧ (∀ t, HasDerivAt cos (-1 * sin t) t) :=
  ⟨fun t => (hasDerivAt_sin t).neg.congr_deriv (by ring), fun t => (hasDerivAt_cos t).congr_deriv (by ring)⟩

example := kepler_drugi cos sin (fun s => -sin s) cos (fun _ => -1) (fun t => hasDerivAt_cos t) (fun t => hasDerivAt_sin t)
  kepler_prica.1 kepler_prica.2 0 1 1

/-- Trikotnika z osnovnicama v·Δt in višinama r_p, r_a imata enaki ploščini natanko pri tej zvezi.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#prisoncje-odsoncje
besedilo: »$$v_p r_p = v_a r_a$$« -/
theorem prisoncje_odsoncje (vp rp va ra dt : ℝ) (hdt : 0 < dt) :
    1 / 2 * rp * (vp * dt) = 1 / 2 * ra * (va * dt) ↔ vp * rp = va * ra := by
  constructor
  · intro h; exact mul_right_cancel₀ hdt.ne' (by linarith)
  · intro h; linear_combination dt / 2 * h

example := prisoncje_odsoncje 45 0.8 5 7.2 1 one_pos

/-- Razdalji v milijonih km, januarja v prisončju, julija v odsončju: razmerje hitrosti na tri decimalke in odstotek na eno decimalko.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#zemlja-januar
besedilo: »Januarja. $\dfrac{v_p}{v_a} = \dfrac{r_a}{r_p} = \dfrac{152{,}1}{147{,}1} \approx 1{,}034$, torej je januarja hitrejša za približno $3{,}4\,\%$« -/
theorem zemlja_januar (vp va : ℝ) (hva : 0 < va) (h : vp * 147.1 = va * 152.1) :
    vp / va = 152.1 / 147.1 ∧ |vp / va - 1.034| < 0.0005 ∧ va < vp ∧ |(vp - va) / va * 100 - 3.4| < 0.05 := by
  have e : vp = 152.1 / 147.1 * va := by linarith
  have e1 : vp / va = 152.1 / 147.1 := by rw [e, mul_div_assoc, div_self hva.ne', mul_one]
  refine ⟨e1, by rw [e1]; norm_num [abs_lt], by linarith, ?_⟩
  rw [sub_div, e1, div_self hva.ne']; norm_num [abs_lt]

example := zemlja_januar 152.1 147.1 (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1: pogoj, da lepenje (največ k·m·g) zmore potrebno silo m·a.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer1-obrazec
besedilo: »$a_r = \dfrac{v^2}{r}$, pogoj lepenja $m a_r \le k_l m g$, torej $k_l \ge \dfrac{a_r}{g}$« -/
theorem primer1_obrazec (m a v r k g : ℝ) (hm : 0 < m) (hg : 0 < g) (ha : a = v ^ 2 / r) :
    a = v ^ 2 / r ∧ (m * a ≤ k * m * g ↔ k ≥ a / g) := by
  refine ⟨ha, ?_⟩
  rw [ge_iff_le, div_le_iff₀ hg, show k * m * g = m * (k * g) by ring]
  exact mul_le_mul_iff_right₀ hm

example := primer1_obrazec 1 4.5 15 50 0.5 9.81 (by norm_num) (by norm_num) (by norm_num)

/-- Faktor pretvorbe: 1 km/h v m/s (1000 m v 3600 s). -/
noncomputable def kmh : ℝ := 1000 / 3600

/-- Primer 1: pretvorba 54 km/h v m/s.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer1-hitrost
besedilo: »Pretvorimo hitrost: $v = \dfrac{54}{3{,}6} = 15\,\mathrm{m/s}$.« -/
theorem primer1_hitrost : 54 * kmh = 54 / 3.6 ∧ 54 * kmh = 15 := by norm_num [kmh]

/-- Primer 1: centripetalni pospešek pri 54 km/h na polmeru 50 m.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer1-pospesek
besedilo: »$a_r = \dfrac{(15\,\mathrm{m/s})^2}{50\,\mathrm{m}} = 4{,}5\,\mathrm{m/s^2}$.« -/
theorem primer1_pospesek : (54 * kmh) ^ 2 / 50 = 15 ^ 2 / 50 ∧ (54 * kmh) ^ 2 / 50 = 4.5 := by norm_num [kmh]

/-- Primer 1: avtodom ne zdrsne natanko tedaj, ko je k ≥ 4,5/9,81, neodvisno od mase; meja na dve decimalki.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer1-koeficient
besedilo: »Masa se pokrajša: $k_l \ge \dfrac{4{,}5}{9{,}81} \approx 0{,}46$.« -/
theorem primer1_koeficient (m k : ℝ) (hm : 0 < m) :
    (m * ((54 * kmh) ^ 2 / 50) ≤ k * m * 9.81 ↔ k ≥ 4.5 / 9.81) ∧ |(4.5 / 9.81 : ℝ) - 0.46| < 0.005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [primer1_pospesek.2]
  exact (primer1_obrazec m 4.5 15 50 k 9.81 hm (by norm_num) (by norm_num)).2

example := primer1_koeficient 3000 0.5 (by norm_num)

/-- Primer 2: satelit na višini h nad tlemi (r je razdalja od središča, R polmer Zemlje).
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer2-obrazec
besedilo: »$r = R + h$, $v = \sqrt{\dfrac{G M}{r}}$, $t_0 = \dfrac{2\pi r}{v}$« -/
theorem primer2_obrazec (G M m R h r v t : ℝ) (hh : r - R = h) (hk : Krozi G M m r v t) :
    r = R + h ∧ v = √(G * M / r) ∧ t = 2 * π * r / v :=
  ⟨by linarith, krozi_v hk, by rw [eq_div_iff hk.2.2.2.2.1.ne', mul_comm]; exact hk.2.2.2.2.2.2.2⟩

example := primer2_obrazec 1 1 1 0.5 0.5 1 1 _ (by norm_num) krozi_enota

/-- Primer 2: polmer tira v km in v m (1 km = 1000 m).
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer2-polmer
besedilo: »Polmer tira merimo od središča Zemlje: $r = 6\,370\,\mathrm{km} + 420\,\mathrm{km} = 6\,790\,\mathrm{km} = 6{,}79 \cdot 10^6\,\mathrm{m}$.« -/
theorem primer2_polmer : (6370 + 420 : ℝ) = 6790 ∧ (6790 * 1000 : ℝ) = 6.79 * 10 ^ 6 := by norm_num

/-- Primer 2: produkt GM na štiri veljavna mesta; 10⁻¹¹ je potenca z negativnim eksponentom.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer2-gm
besedilo: »$G M = 6{,}67 \cdot 10^{-11} \cdot 5{,}97 \cdot 10^{24} \approx 3{,}982 \cdot 10^{14}\,\mathrm{m^3/s^2}$.« -/
theorem primer2_gm : |(6.67 * 10 ^ (-11 : ℤ) * (5.97 * 10 ^ 24) : ℝ) - 3.982 * 10 ^ 14| < 0.0005 * 10 ^ 14 := by
  norm_num [abs_lt]

/-- Meji za hitrost ISS.
pomozno -/
theorem iss_hitrost {v : ℝ} (hv : v = √(6.67 * 10 ^ (-11 : ℤ) * (5.97 * 10 ^ 24) / (6.79 * 10 ^ 6))) :
    7657.99 < v ∧ v < 7658 := by
  rw [hv]
  exact ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Primer 2: hitrost ISS v m/s na celo število in v km/s na dve decimalki, iz zaokroženega GM.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer2-hitrost
besedilo: »$v = \sqrt{\dfrac{3{,}982 \cdot 10^{14}}{6{,}79 \cdot 10^{6}}} \approx 7\,658\,\mathrm{m/s} \approx 7{,}66\,\mathrm{km/s}$.« -/
theorem primer2_hitrost : |√(3.982 * 10 ^ 14 / (6.79 * 10 ^ 6)) - 7658| < 0.5 ∧
    |√(3.982 * 10 ^ 14 / (6.79 * 10 ^ 6)) / 1000 - 7.66| < 0.005 := by
  have h1 : (7657.9 : ℝ) < √(3.982 * 10 ^ 14 / (6.79 * 10 ^ 6)) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(3.982 * 10 ^ 14 / (6.79 * 10 ^ 6)) < (7658.1 : ℝ) := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 2: obhodni čas v s na celo število in v min na eno decimalko.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer2-obhodni-cas
besedilo: »Obseg tira deljen s hitrostjo: $t_0 = \dfrac{2\pi \cdot 6{,}79 \cdot 10^6}{7\,658} \approx 5\,571\,\mathrm{s} \approx 92{,}9\,\mathrm{min}$.« -/
theorem primer2_obhodni_cas : |2 * π * (6.79 * 10 ^ 6) / 7658 - 5571| < 0.5 ∧
    |2 * π * (6.79 * 10 ^ 6) / 7658 / 60 - 92.9| < 0.05 := by
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 2: iz podatkov naloge (r = 6 790 km, GM) sledijo hitrost v km/s, obhodni čas v min in število obhodov na dan (24 · 3600 s).
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer2-odgovor
besedilo: »ISS leti s hitrostjo $7{,}66\,\mathrm{km/s}$ in obkroži Zemljo v $92{,}9$ minutah, kar je približno $15{,}5$ obhoda na dan.« -/
theorem primer2_odgovor (m v t : ℝ) (h : Krozi (6.67 * 10 ^ (-11 : ℤ)) (5.97 * 10 ^ 24) m (6.79 * 10 ^ 6) v t) :
    |v / 1000 - 7.66| < 0.005 ∧ |t / 60 - 92.9| < 0.05 ∧ |24 * 3600 / t - 15.5| < 0.05 := by
  obtain ⟨a, b⟩ := iss_hitrost (krozi_v h)
  have ht := h.2.2.2.2.2.1
  have he : v * t = 2 * π * (6.79 * 10 ^ 6) := h.2.2.2.2.2.2.2
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  have t1 : 5571 < t := by
    by_contra hc
    have : v * t ≤ 7658 * 5571 := mul_le_mul b.le (not_lt.mp hc) ht.le (by norm_num)
    linarith
  have t2 : t < 5571.1 := by
    by_contra hc
    have : 7657.99 * 5571.1 ≤ v * t := mul_le_mul a.le (not_lt.mp hc) (by norm_num) (by linarith)
    linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ ht, div_lt_iff₀ ht]
  constructor <;> linarith

example := primer2_odgovor 420000 _ _ (krozi_obstaja (by positivity) (by positivity) (by norm_num) (by positivity))

/-- Primer 3: 3. Keplerjev zakon za satelit in Luno, rešen za polmer tira satelita.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer3-obrazec
besedilo: »Keplerjev zakon: $\dfrac{r_g^3}{t_g^2} = \dfrac{r_L^3}{t_L^2}$, torej $r_g = r_L \left(\dfrac{t_g}{t_L}\right)^{2/3}$« -/
theorem primer3_obrazec (G M m m' rg tg rL tL v v' : ℝ) (h : Krozi G M m rg v tg) (h' : Krozi G M m' rL v' tL) :
    rg ^ 3 / tg ^ 2 = rL ^ 3 / tL ^ 2 ∧ rg = rL * (tg / tL) ^ (2 / 3 : ℝ) := by
  have e : rg ^ 3 / tg ^ 2 = rL ^ 3 / tL ^ 2 := by rw [krozi_kepler h, krozi_kepler h']
  exact ⟨e, (kepler_polmer h.2.2.2.1 h.2.2.2.2.2.1 h'.2.2.2.1 h'.2.2.2.2.2.1).mp e⟩

example := primer3_obrazec 1 1 1 1 1 _ 1 _ 1 1 krozi_enota krozi_enota

/-- Primer 3: zvezdni dan v dnevih (24 h), na štiri decimalke.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer3-cas
besedilo: »Oba časa v isti enoti: $t_g = \dfrac{23{,}93}{24}\,\mathrm{d} \approx 0{,}9971\,\mathrm{d}$.« -/
theorem primer3_cas : |(23.93 / 24 : ℝ) - 0.9971| < 0.00005 := by norm_num [abs_lt]

/-- Primer 3: razmerje obhodnih časov na pet decimalk.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer3-razmerje
besedilo: »Razmerje časov: $\dfrac{0{,}9971}{27{,}32} \approx 0{,}03650$.« -/
theorem primer3_razmerje : |(0.9971 / 27.32 : ℝ) - 0.03650| < 0.000005 := by norm_num [abs_lt]

/-- Primer 3: iz r³ = k·t² sledi r = k^(1/3)·t^(2/3); vrednost potence na štiri decimalke.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer3-potenca
besedilo: »Iz $r^3 \propto t_0^2$ sledi $r \propto t_0^{2/3}$: $0{,}03650^{2/3} \approx 0{,}1100$.« -/
theorem primer3_potenca : (∀ k r t : ℝ, 0 < k → 0 < r → 0 < t → r ^ 3 = k * t ^ 2 → r = k ^ (1 / 3 : ℝ) * t ^ (2 / 3 : ℝ)) ∧
    |(0.03650 : ℝ) ^ (2 / 3 : ℝ) - 0.1100| < 0.00005 := by
  constructor
  · intro k r t hk hr ht h
    refine (pow_left_inj₀ hr.le (by positivity) (by norm_num : (3 : ℕ) ≠ 0)).mp ?_
    have hk3 : (k ^ (1 / 3 : ℝ)) ^ 3 = k := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul hk.le]; norm_num
    rw [mul_pow, hk3, (koren23 (Real.rpow_pos_of_pos ht _) ht).mpr rfl, h]
  · obtain ⟨h1, h2⟩ := meji23 (a := 0.10996) (b := 0.11004) (y := 0.03650) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor <;> linarith

example := primer3_potenca.1 1 1 1 one_pos one_pos one_pos (by norm_num)

/-- Primer 3: polmer tira v km na stotice, iz zaokroženih vmesnih vrednosti in neposredno iz podatkov naloge.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer3-polmer
besedilo: »$r_g = 384\,400\,\mathrm{km} \cdot 0{,}1100 \approx 42\,300\,\mathrm{km}$.« -/
theorem primer3_polmer (rg : ℝ) (hr : 0 < rg) (h : rg ^ 3 / (23.93 / 24) ^ 2 = 384400 ^ 3 / 27.32 ^ 2) :
    |(384400 * 0.1100 : ℝ) - 42300| < 50 ∧ |rg - 42300| < 50 := by
  have e := (kepler_polmer hr (by norm_num) (by norm_num) (by norm_num)).mp h
  obtain ⟨h1, h2⟩ := meji23 (a := 0.10996) (b := 0.1101) (y := 23.93 / 24 / 27.32) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer3_polmer (384400 * (23.93 / 24 / 27.32) ^ (2 / 3 : ℝ)) (by positivity)
  ((kepler_polmer (by positivity) (by norm_num) (by norm_num) (by norm_num)).mpr rfl)

/-- Primer 3: višina nad tlemi v km na stotice.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer3-visina
besedilo: »Višina nad tlemi: $h = 42\,300\,\mathrm{km} - 6\,370\,\mathrm{km} \approx 35\,900\,\mathrm{km}$.« -/
theorem primer3_visina : |(42300 - 6370 : ℝ) - 35900| < 50 := by norm_num [abs_lt]

/-- Primer 4: polmer tira in višina satelita GPS iz 3. Keplerjevega zakona.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer4-obrazec
besedilo: »$r_{GPS} = r_g \left(\dfrac{t_{GPS}}{t_g}\right)^{2/3}$, $h = r_{GPS} - R$« -/
theorem primer4_obrazec (rG tG rg tg R h : ℝ) (h1 : 0 < rG) (h2 : 0 < tG) (h3 : 0 < rg) (h4 : 0 < tg)
    (hk : rG ^ 3 / tG ^ 2 = rg ^ 3 / tg ^ 2) (hh : R + h = rG) :
    rG = rg * (tG / tg) ^ (2 / 3 : ℝ) ∧ h = rG - R :=
  ⟨(kepler_polmer h1 h2 h3 h4).mp hk, by linarith⟩

example := primer4_obrazec 1 1 1 1 0.5 0.5 one_pos one_pos one_pos one_pos rfl (by norm_num)

/-- Potenca (1/2)^(2/3).
pomozno -/
theorem polovica23 : (0.6299 : ℝ) < (1 / 2) ^ (2 / 3 : ℝ) ∧ ((1 / 2 : ℝ)) ^ (2 / 3 : ℝ) < 0.63 :=
  meji23 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4: potenca razmerja obhodnih časov na tri decimalke.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer4-potenca
besedilo: »$\left(\frac{1}{2}\right)^{2/3} \approx 0{,}630$.« -/
theorem primer4_potenca : |((1 / 2 : ℝ)) ^ (2 / 3 : ℝ) - 0.630| < 0.0005 := by
  obtain ⟨h1, h2⟩ := polovica23
  rw [abs_lt]; constructor <;> linarith

/-- Primer 4: polmer tira v km na desetice, iz zaokrožene potence in neposredno iz podatkov naloge (t_GPS = t_g/2); višina.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#primer4-rezultat
besedilo: »$r_{GPS} = 42\,160\,\mathrm{km} \cdot 0{,}630 \approx 26\,560\,\mathrm{km}$, $h = 26\,560\,\mathrm{km} - 6\,370\,\mathrm{km} = 20\,190\,\mathrm{km}$« -/
theorem primer4_rezultat (rG tg : ℝ) (h1 : 0 < rG) (h2 : 0 < tg) (h : rG ^ 3 / (1 / 2 * tg) ^ 2 = 42160 ^ 3 / tg ^ 2) :
    |(42160 * 0.630 : ℝ) - 26560| < 5 ∧ |rG - 26560| < 5 ∧ (26560 - 6370 : ℝ) = 20190 := by
  have e := (kepler_polmer h1 (by positivity) (by norm_num) h2).mp h
  rw [mul_div_assoc, div_self h2.ne', mul_one] at e
  obtain ⟨h1, h2⟩ := polovica23
  refine ⟨by norm_num [abs_lt], ?_, by norm_num⟩
  rw [e, abs_lt]; constructor <;> linarith

example := primer4_rezultat (42160 * (1 / 2 * 1 / 1) ^ (2 / 3 : ℝ)) 1 (by positivity) one_pos
  ((kepler_polmer (by positivity) (by norm_num) (by norm_num) (by norm_num)).mpr (by norm_num))

/-! ## Pogoste napake -/

/-- Težni pospešek a na višini ISS iz m·a = GmM/r² s podatki lekcije (r = 6 790 km), na eno decimalko.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#iss-pospesek
besedilo: »Na višini ISS je težni pospešek okoli $8{,}6\,\mathrm{m/s^2}$.« -/
theorem iss_pospesek (m a : ℝ) (hm : 0 < m)
    (h : m * a = 6.67 * 10 ^ (-11 : ℤ) * m * (5.97 * 10 ^ 24) / (6.79 * 10 ^ 6) ^ 2) : |a - 8.6| < 0.05 := by
  have : a = 6.67 * 10 ^ (-11 : ℤ) * (5.97 * 10 ^ 24) / (6.79 * 10 ^ 6) ^ 2 := by
    refine mul_left_cancel₀ hm.ne' (h.trans ?_); ring
  rw [this]; norm_num [abs_lt]

example := iss_pospesek 1 (6.67 * 10 ^ (-11 : ℤ) * 1 * (5.97 * 10 ^ 24) / (6.79 * 10 ^ 6) ^ 2) one_pos (one_mul _)

/-- Satelita z različnima masama na istem polmeru okoli istega telesa imata enako hitrost in obhodni čas.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#masa-satelita
besedilo: »Masa satelita se pri $F_g = m a_r$ pokrajša. Hitrost in obhodni čas sta odvisna le od $r$ in mase osrednjega telesa.« -/
theorem masa_satelita (G M m m' r v v' t t' : ℝ) (h : Krozi G M m r v t) (h' : Krozi G M m' r v' t') :
    (G * m * M / r ^ 2 = m * (v ^ 2 / r) ↔ G * M / r = v ^ 2) ∧ v = v' ∧ t = t' :=
  ⟨masa_se_pokrajsa G M m r v h.2.2.1 h.2.2.2.1, by rw [krozi_v h, krozi_v h'], by rw [obhodni_cas h, obhodni_cas h']⟩

example := masa_satelita 1 1 1 2 1 _ _ _ _ (krozi_obstaja one_pos one_pos one_pos one_pos)
  (krozi_obstaja one_pos one_pos two_pos one_pos)

/-- Za satelit na višini h veljata obrazca z r = R + h; če vstavimo h, je hitrost napačna (prevelika), prav tako količnik r³/t₀².
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#visina-namesto-polmera
besedilo: »V $v = \sqrt{GM/r}$ in v 3. Keplerjev zakon gre razdalja od **središča** Zemlje, ne višina nad tlemi.« -/
theorem visina_namesto_polmera (G M m R h v t : ℝ) (hR : 0 < R) (hh : 0 < h) (hk : Krozi G M m (R + h) v t) :
    v = √(G * M / (R + h)) ∧ (R + h) ^ 3 / t ^ 2 = G * M / (4 * π ^ 2) ∧ v < √(G * M / h) ∧
      h ^ 3 / t ^ 2 < G * M / (4 * π ^ 2) := by
  refine ⟨krozi_v hk, krozi_kepler hk, ?_, ?_⟩
  · exact nizji_hitrejsi (krozi_obstaja hk.1 hk.2.1 hk.2.2.1 hh) hk (by linarith)
  · rw [← krozi_kepler hk]
    have ht := hk.2.2.2.2.2.1
    exact div_lt_div_of_pos_right (pow_lt_pow_left₀ (by linarith) hh.le (by norm_num)) (by positivity)

example := visina_namesto_polmera 1 1 1 1 1 _ _ one_pos one_pos (krozi_obstaja one_pos one_pos one_pos (by norm_num))

/-- Razmerje polmerov x pri razmerju časov y (x³ = y²) je y^(2/3); pri y = 2 to ni 2^(3/2) in ne 2², ampak 1,59 (na dve decimalki).
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#napacna-potenca
besedilo: »Iz $r^3 \propto t_0^2$ sledi $r \propto t_0^{2/3}$, ne $t_0^{3/2}$ in ne $t_0^2$. Dvakrat daljši obhodni čas pomeni le $1{,}59$-krat večji polmer.« -/
theorem napacna_potenca : (∀ x y : ℝ, 0 < x → 0 < y → x ^ 3 = y ^ 2 → x = y ^ (2 / 3 : ℝ)) ∧
    (2 : ℝ) ^ (2 / 3 : ℝ) ≠ 2 ^ (3 / 2 : ℝ) ∧ (2 : ℝ) ^ (2 / 3 : ℝ) ≠ 2 ^ 2 ∧ |(2 : ℝ) ^ (2 / 3 : ℝ) - 1.59| < 0.005 := by
  obtain ⟨h1, h2⟩ := meji23 (a := 1.587) (b := 1.588) (y := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨fun x y hx hy h => (koren23 hx hy).mp h, ?_, by linarith, by rw [abs_lt]; constructor <;> linarith⟩
  exact (Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by norm_num)).ne

example := napacna_potenca.1 1 1 one_pos one_pos (by norm_num)

/-! ## Povzetek -/

/-- Enakomerno kroženje s kotno hitrostjo w > 0 in obhodnim časom t₀ (w·t₀ = 2π): pospešek je negativni večkratnik krajevnega vektorja, velikost a je v²/r = 4π²r/t₀².
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#povzetek-krozenje
besedilo: »Pri kroženju je pospešek usmerjen proti središču: $a_r = \frac{v^2}{r} = \frac{4\pi^2 r}{t_0^2}$« -/
theorem povzetek_krozenje (r w v a t0 : ℝ) (vx vy ax ay : ℝ → ℝ) (hr : 0 < r) (hw : 0 < w) (h0 : w * t0 = 2 * π)
    (hvx : ∀ t, HasDerivAt (fun t => r * cos (w * t)) (vx t) t) (hvy : ∀ t, HasDerivAt (fun t => r * sin (w * t)) (vy t) t)
    (hax : ∀ t, HasDerivAt vx (ax t) t) (hay : ∀ t, HasDerivAt vy (ay t) t) (t : ℝ)
    (hv : v = √(vx t ^ 2 + vy t ^ 2)) (ha : a = √(ax t ^ 2 + ay t ^ 2)) :
    (∃ k > 0, ax t = -k * (r * cos (w * t)) ∧ ay t = -k * (r * sin (w * t))) ∧ a = v ^ 2 / r ∧
      v ^ 2 / r = 4 * π ^ 2 * r / t0 ^ 2 := by
  obtain ⟨⟨k, hk, h⟩, -⟩ := pospesek_proti_srediscu r w vx vy ax ay hr hw.ne' hvx hvy hax hay
  obtain ⟨h1, h2⟩ := velikost_pospeska hr hvx hvy hax hay t hv ha
  have ht : 0 < t0 := by
    by_contra hc
    have := mul_nonpos_of_nonneg_of_nonpos hw.le (not_lt.mp hc)
    linarith [Real.pi_pos]
  rw [abs_of_pos hw] at h1
  exact ⟨⟨k, hk, h t⟩, h2, pospesek_obhodni_cas _ v r t0 hr ht rfl (by rw [h1]; linear_combination r * h0)⟩

example := povzetek_krozenje 1 1 _ _ (2 * π) _ _ _ _ one_pos one_pos (one_mul _) krozenje_prica.1 krozenje_prica.2.1
  krozenje_prica.2.2.1 krozenje_prica.2.2.2 0 rfl rfl

/-- Hitrost na krožnici s polmerom r je pri vsaki masi satelita ista.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#povzetek-hitrost
besedilo: »hitrost na krožnici je $v = \sqrt{GM/r}$, neodvisna od mase satelita.« -/
theorem povzetek_hitrost (G M r : ℝ) (hG : 0 < G) (hM : 0 < M) (hr : 0 < r) (m v t : ℝ) (h : Krozi G M m r v t) :
    v = √(G * M / r) ∧ ∀ m' : ℝ, 0 < m' → ∃ t', Krozi G M m' r v t' :=
  ⟨krozi_v h, fun _ hm' => ⟨_, by rw [krozi_v h]; exact krozi_obstaja hG hM hm' hr⟩⟩

example := (povzetek_hitrost 1 1 1 one_pos one_pos one_pos 1 1 _ krozi_enota).2 2 two_pos

/-- Planet s pospeškom vzdolž zveznice s Soncem (izhodišče): enake ploščine v enakih časih; če je ob času tp v prisončju (r_p, 0) s hitrostjo (0, v_p), ob času ta pa v odsončju (−r_a, 0) s hitrostjo (0, −v_a), velja zveza za hitrosti.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#povzetek-drugi
besedilo: »2. Keplerjev zakon: enake ploščine v enakih časih; $v_p r_p = v_a r_a$.« -/
theorem povzetek_drugi (x y vx vy k : ℝ → ℝ) (hx : ∀ t, HasDerivAt x (vx t) t) (hy : ∀ t, HasDerivAt y (vy t) t)
    (hvx : ∀ t, HasDerivAt vx (k t * x t) t) (hvy : ∀ t, HasDerivAt vy (k t * y t) t) (tp ta rp ra vp va : ℝ)
    (h1 : x tp = rp ∧ y tp = 0 ∧ vx tp = 0 ∧ vy tp = vp) (h2 : x ta = -ra ∧ y ta = 0 ∧ vx ta = 0 ∧ vy ta = -va) :
    (∀ t t' d : ℝ, ∫ s in t..t + d, 1 / 2 * (x s * vy s - y s * vx s) =
      ∫ s in t'..t' + d, 1 / 2 * (x s * vy s - y s * vx s)) ∧ vp * rp = va * ra := by
  refine ⟨kepler_drugi x y vx vy k hx hy hvx hvy, ?_⟩
  have := ploscinska_hitrost hx hy hvx hvy tp ta
  rw [h1.1, h1.2.1, h1.2.2.2, h2.1, h2.2.1, h2.2.2.2] at this
  linarith

example := povzetek_drugi cos sin (fun s => -sin s) cos (fun _ => -1) (fun t => hasDerivAt_cos t) (fun t => hasDerivAt_sin t)
  kepler_prica.1 kepler_prica.2 0 π 1 1 1 1 (by simp) (by simp)

/-- 3. Keplerjev zakon: konstanta in enakost za vsa telesa okoli istega osrednjega telesa.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#povzetek-tretji
besedilo: »3. Keplerjev zakon: $r^3/t_0^2 = GM/(4\pi^2)$, enako za vsa telesa okoli istega osrednjega telesa.« -/
theorem povzetek_tretji (G M m r v t : ℝ) (h : Krozi G M m r v t) : r ^ 3 / t ^ 2 = G * M / (4 * π ^ 2) ∧
    ∀ m' r' v' t' : ℝ, Krozi G M m' r' v' t' → r' ^ 3 / t' ^ 2 = r ^ 3 / t ^ 2 :=
  ⟨krozi_kepler h, fun _ _ _ _ h' => by rw [krozi_kepler h, krozi_kepler h']⟩

example := (povzetek_tretji 1 1 1 1 1 _ krozi_enota).2 1 1 1 _ krozi_enota

/-! ## Analogija in kviz -/

/-- Sila vrvice F = m·4π²r/t₀² je pri obeh dolžinah enaka.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#daljsa-vrvica
besedilo: »Daljša vrvica pri isti sili pomeni daljši obhodni čas.« -/
theorem daljsa_vrvica (F m r r' t t' : ℝ) (hF : 0 < F) (hm : 0 < m) (ht : 0 < t) (ht' : 0 < t')
    (h : F = m * (4 * π ^ 2 * r / t ^ 2)) (h' : F = m * (4 * π ^ 2 * r' / t' ^ 2)) (hr : r < r') : t < t' := by
  have hp := Real.pi_pos
  have e : F * t ^ 2 = m * (4 * π ^ 2) * r := by rw [h]; field_simp
  have e' : F * t' ^ 2 = m * (4 * π ^ 2) * r' := by rw [h']; field_simp
  have hc : 0 < m * (4 * π ^ 2) := by positivity
  have : F * t ^ 2 < F * t' ^ 2 := by rw [e, e']; exact mul_lt_mul_of_pos_left hr hc
  exact lt_of_pow_lt_pow_left₀ 2 ht'.le (lt_of_mul_lt_mul_left this hF.le)

example := daljsa_vrvica (4 * π ^ 2) 1 1 4 1 2 (by positivity) one_pos one_pos two_pos (by ring) (by ring) (by norm_num)

/-- Zunanji satelit ima daljšo pot in manjšo hitrost; pri 4-krat večjem polmeru je obhodni čas 8-krat daljši.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#stirikrat-osemkrat
besedilo: »Zunanji tekač mora preteči daljšo pot in teče počasneje, zato krog traja nesorazmerno dlje: polmer $4$-krat, čas $8$-krat.« -/
theorem stirikrat_osemkrat (G M m m' r r' v v' t t' : ℝ) (h : Krozi G M m r v t) (h' : Krozi G M m' r' v' t') :
    (r < r' → 2 * π * r < 2 * π * r' ∧ v' < v) ∧ (r' = 4 * r → t' = 8 * t) := by
  refine ⟨fun hr => ⟨mul_lt_mul_of_pos_left hr (by positivity), nizji_hitrejsi h h' hr⟩, fun hr => ?_⟩
  have e : r' ^ 3 / t' ^ 2 = r ^ 3 / t ^ 2 := by rw [krozi_kepler h, krozi_kepler h']
  have h1 := h.2.2.2.1
  have h2 := h.2.2.2.2.2.1
  have h3 := h'.2.2.2.2.2.1
  rw [hr, div_eq_div_iff (by positivity) (by positivity)] at e
  have : t' ^ 2 = (8 * t) ^ 2 := mul_left_cancel₀ (pow_pos h1 3).ne' (by linarith)
  exact (pow_left_inj₀ h3.le (by positivity) (by norm_num)).mp this

example := (stirikrat_osemkrat 1 1 1 1 1 4 _ _ _ _ (krozi_obstaja one_pos one_pos one_pos one_pos)
  (krozi_obstaja one_pos one_pos one_pos (by norm_num))).2 (by norm_num)

/-- Višina iz obhodnega časa: tretji koren izraza GMt₀²/(4π²) je razdalja od središča Zemlje, višina nad tlemi je za R manjša.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#kviz-visina
besedilo: »$r$ je razdalja od središča Zemlje, višina pa $h = r - R$.« -/
theorem kviz_visina (G M m R h r v t : ℝ) (hk : Krozi G M m r v t) (hh : R + h = r) :
    r ^ 3 = G * M * t ^ 2 / (4 * π ^ 2) ∧ r = (G * M * t ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) ∧ h = r - R := by
  have e := krozi_kepler hk
  have ht := hk.2.2.2.2.2.1
  have e' : r ^ 3 = G * M * t ^ 2 / (4 * π ^ 2) := by
    rw [div_eq_iff (by positivity)] at e; rw [e]; ring
  refine ⟨e', ?_, by linarith⟩
  rw [← e', ← Real.rpow_natCast, ← Real.rpow_mul hk.2.2.2.1.le]; norm_num

example := kviz_visina 1 1 1 0.5 0.5 1 1 _ krozi_enota (by norm_num)

/-- Hitrost satelita z maso m na razdalji r.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#kviz-hitrost
besedilo: »Hitrost $v = \sqrt{GM/r}$ je odvisna samo od $r$; masa satelita se pokrajša.« -/
theorem kviz_hitrost (G M m m' r v v' t t' : ℝ) (h : Krozi G M m r v t) (h' : Krozi G M m' r v' t') :
    v = √(G * M / r) ∧ v' = v := ⟨krozi_v h, by rw [krozi_v h, krozi_v h']⟩

example := kviz_hitrost 1 1 1 1 1 1 1 _ _ krozi_enota krozi_enota

/-- Obhodni čas iz 3. Keplerjevega zakona, enak za poljubni masi satelitov.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#kviz-obhodni-cas
besedilo: »Obhodni čas sledi iz 3. Keplerjevega zakona in ni odvisen od mase satelita.« -/
theorem kviz_obhodni_cas (G M m m' r v v' t t' : ℝ) (h : Krozi G M m r v t) (h' : Krozi G M m' r v' t') :
    t ^ 2 = 4 * π ^ 2 * r ^ 3 / (G * M) ∧ t' = t := by
  refine ⟨?_, by rw [obhodni_cas h, obhodni_cas h']⟩
  have e := krozi_kepler h
  obtain ⟨hG, hM, -, hr, -, ht, -⟩ := h
  have hp := Real.pi_pos
  field_simp at e ⊢
  linarith

example := kviz_obhodni_cas 1 1 1 1 1 1 1 _ _ krozi_enota krozi_enota

/-- Pospešek iz 2. Newtonovega zakona m·a = GmM/r² ni odvisen od mase satelita.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#kviz-pospesek
besedilo: »$a_r = \frac{GM}{r^2}$ je enak za vse satelite na isti razdalji, tako kot je težni pospešek enak za vsa telesa.« -/
theorem kviz_pospesek (G M m a r : ℝ) (hm : 0 < m) : m * a = G * m * M / r ^ 2 ↔ a = G * M / r ^ 2 := by
  rw [show G * m * M / r ^ 2 = m * (G * M / r ^ 2) by ring]
  exact mul_right_inj' hm.ne'

example := kviz_pospesek 1 1 2 1 1 two_pos

/-- Sila je pri istem polmeru premo sorazmerna z maso satelita; pospešek v²/r, hitrost in obhodni čas so enaki.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#kviz-sila
besedilo: »$F_g = \frac{G m M}{r^2}$ je sorazmerna z maso satelita $m$. Pospešek, hitrost in obhodni čas pa so za lahke in težke satelite enaki.« -/
theorem kviz_sila (G M m m' r v v' t t' : ℝ) (h : Krozi G M m r v t) (h' : Krozi G M m' r v' t') :
    (∀ k : ℝ, G * (k * m) * M / r ^ 2 = k * (G * m * M / r ^ 2)) ∧ v ^ 2 / r = v' ^ 2 / r ∧ v = v' ∧ t = t' := by
  have hv : v = v' := by rw [krozi_v h, krozi_v h']
  exact ⟨fun k => by ring, by rw [hv], hv, by rw [obhodni_cas h, obhodni_cas h']⟩

example := kviz_sila 1 1 1 1 1 1 1 _ _ krozi_enota krozi_enota

/-- Napačni račun 45 · 7,2/0,8 = 405 ni hitrost v odsončju; ta je manjša od hitrosti v prisončju.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#komet-razmerje
besedilo: »Hitrost si pomnožil z razmerjem razdalj. Daleč od Sonca je komet počasnejši, ne hitrejši.« -/
theorem komet_razmerje (va : ℝ) (h : 45 * 0.8 = va * 7.2) : (45 * (7.2 / 0.8) : ℝ) = 405 ∧ va ≠ 405 ∧ va < 45 :=
  ⟨by norm_num, by linarith, by linarith⟩

example := komet_razmerje 5 (by norm_num)

/-- Napačni račun s korenom razmerja razdalj da 15; iz enakih ploščin sledi zveza brez korena in druga hitrost.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#komet-koren
besedilo: »Uporabil si koren razmerja razdalj. Iz enakih ploščin sledi $v_p r_p = v_a r_a$, brez korena.« -/
theorem komet_koren (va : ℝ) (h : ∀ dt > 0, 1 / 2 * 0.8 * (45 * dt) = 1 / 2 * 7.2 * (va * dt)) :
    45 * √(0.8 / 7.2) = 15 ∧ 45 * 0.8 = va * 7.2 ∧ va ≠ 15 := by
  have := h 1 one_pos
  refine ⟨?_, by linarith, by linarith⟩
  rw [show (0.8 / 7.2 : ℝ) = (1 / 3) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]; norm_num

example := komet_koren 5 (fun dt _ => by ring)

/-- V odsončju (r_a > r_p) je hitrost po 2. Keplerjevem zakonu manjša kot v prisončju.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#komet-ista
besedilo: »Hitrost se po elipsi spreminja: 2. Keplerjev zakon zahteva manjšo hitrost v odsončju.« -/
theorem komet_ista (vp va rp ra : ℝ) (hv : 0 < va) (hp : 0 < rp) (hr : rp < ra) (h : vp * rp = va * ra) : va < vp := by
  have : va * rp < vp * rp := by rw [h]; exact mul_lt_mul_of_pos_left hr hv
  exact lt_of_mul_lt_mul_right this hp.le

example := komet_ista 45 5 0.8 7.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Hitrost kometa v odsončju (razdalji v AE, hitrosti v km/s).
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#komet-hitrost
besedilo: »$v_a = \dfrac{v_p r_p}{r_a} = \dfrac{45 \cdot 0{,}8}{7{,}2} = 5\,\mathrm{km/s}$.« -/
theorem komet_hitrost (vp va rp ra : ℝ) (h1 : vp = 45) (h2 : rp = 0.8) (h3 : ra = 7.2) (h : vp * rp = va * ra) :
    va = vp * rp / ra ∧ va = 45 * 0.8 / 7.2 ∧ va = 5 := by
  subst h1 h2 h3
  refine ⟨?_, ?_, ?_⟩ <;> norm_num at h ⊢ <;> linarith

example := komet_hitrost 45 5 0.8 7.2 rfl rfl rfl (by norm_num)

/-- Na manjšem polmeru sta gravitacijska sila na isti satelit in hitrost kroženja večji.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#nizja-krozna
besedilo: »Na nižji krožnici je gravitacija močnejša. Da ostane v tiru, mora satelit krožiti hitreje: $v = \sqrt{GM/r}$.« -/
theorem nizja_krozna (G M m r r' v v' t t' : ℝ) (h : Krozi G M m r v t) (h' : Krozi G M m r' v' t') (hr : r < r') :
    G * m * M / r' ^ 2 < G * m * M / r ^ 2 ∧ v' < v ∧ v = √(G * M / r) := by
  refine ⟨?_, nizji_hitrejsi h h' hr, krozi_v h⟩
  obtain ⟨hG, hM, hm, h0, -⟩ := h
  exact div_lt_div_of_pos_left (by positivity) (by positivity) (pow_lt_pow_left₀ hr h0.le (by norm_num))

example := nizja_krozna 1 1 1 1 2 _ _ _ _ (krozi_obstaja one_pos one_pos one_pos one_pos)
  (krozi_obstaja one_pos one_pos one_pos two_pos) (by norm_num)

/-- Manjši polmer: večja hitrost in krajši obhodni čas.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#nizja-krajsi-cas
besedilo: »Iz $v = \sqrt{GM/r}$ sledi večja hitrost pri manjšem $r$, iz $r^3/t_0^2 = \text{konst.}$ pa krajši obhodni čas.« -/
theorem nizja_krajsi_cas (G M m m' r r' v v' t t' : ℝ) (h : Krozi G M m r v t) (h' : Krozi G M m' r' v' t') (hr : r < r') :
    v' < v ∧ r ^ 3 / t ^ 2 = r' ^ 3 / t' ^ 2 ∧ t < t' := by
  have e : r ^ 3 / t ^ 2 = r' ^ 3 / t' ^ 2 := by rw [krozi_kepler h, krozi_kepler h']
  refine ⟨nizji_hitrejsi h h' hr, e, ?_⟩
  have h0 := h.2.2.2.1
  have h2 := h.2.2.2.2.2.1
  have h3 := h'.2.2.2.2.2.1
  have h6 := h'.2.2.2.1
  rw [div_eq_div_iff (by positivity) (by positivity)] at e
  by_contra hc
  have h4 : r ^ 3 < r' ^ 3 := pow_lt_pow_left₀ hr h0.le (by norm_num)
  have h5 : t' ^ 2 ≤ t ^ 2 := pow_le_pow_left₀ h3.le (not_lt.mp hc) 2
  have : r ^ 3 * t' ^ 2 < r' ^ 3 * t ^ 2 := mul_lt_mul h4 h5 (by positivity) (by positivity)
  linarith

example := nizja_krajsi_cas 1 1 1 1 1 2 _ _ _ _ (krozi_obstaja one_pos one_pos one_pos one_pos)
  (krozi_obstaja one_pos one_pos one_pos two_pos) (by norm_num)

/-- Potenca 8^(2/3).
pomozno -/
theorem osem23 : (8 : ℝ) ^ (2 / 3 : ℝ) = 4 := ((koren23 (by norm_num) (by norm_num)).mp (by norm_num)).symm

/-- Vrednost potence z eksponentom 3/2 na eno decimalko.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#jure-racun
besedilo: »Račun $8^{3/2} = \sqrt{512} \approx 22{,}6$« -/
theorem jure_racun : (8 : ℝ) ^ (3 / 2 : ℝ) = √512 ∧ |(8 : ℝ) ^ (3 / 2 : ℝ) - 22.6| < 0.05 := by
  have e : (8 : ℝ) ^ (3 / 2 : ℝ) = √512 := by
    rw [Real.sqrt_eq_rpow, show (512 : ℝ) = 8 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
  have h1 : (22.6 : ℝ) < √512 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √512 < (22.64 : ℝ) := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith

/-- Iz 3. Keplerjevega zakona sledi eksponent 2/3; z obrnjeno potenco 3/2 zakon pri razmerju časov 8 ne velja.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#jure-potenca
besedilo: »Iz $r^3 \propto t_0^2$ sledi $r \propto t_0^{2/3}$, Jure pa je potenco obrnil.« -/
theorem jure_potenca (rA rB tA tB : ℝ) (h1 : 0 < rA) (h2 : 0 < rB) (h3 : 0 < tA) (h4 : 0 < tB)
    (h : rB ^ 3 / tB ^ 2 = rA ^ 3 / tA ^ 2) (ht : tB / tA = 8) :
    rB = rA * (tB / tA) ^ (2 / 3 : ℝ) ∧ rB / rA ≠ (tB / tA) ^ (3 / 2 : ℝ) := by
  have e := (kepler_polmer h2 h4 h1 h3).mp h
  refine ⟨e, ?_⟩
  rw [e, ht, osem23, mul_div_cancel_left₀ _ h1.ne']
  have := abs_lt.mp jure_racun.2
  intro hc
  rw [← hc] at this
  norm_num at this

example := jure_potenca 1 4 1 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pravilno razmerje polmerov pri 8-krat daljšem obhodnem času.
trditev: FIZ-TEK-SS/gravitacija-in-krozenje#jure-pravilno
besedilo: »Pravilno je $r_B / r_A = 8^{2/3} = 4$. Polmer tira B je $4$-krat večji: $4^3 = 64 = 8^2$.« -/
theorem jure_pravilno (rA rB tA tB : ℝ) (h1 : 0 < rA) (h2 : 0 < rB) (h3 : 0 < tA) (h4 : 0 < tB)
    (h : rB ^ 3 / tB ^ 2 = rA ^ 3 / tA ^ 2) (ht : tB / tA = 8) :
    rB / rA = 8 ^ (2 / 3 : ℝ) ∧ (8 : ℝ) ^ (2 / 3 : ℝ) = 4 ∧ rB = 4 * rA ∧ (4 : ℝ) ^ 3 = 64 ∧ (64 : ℝ) = 8 ^ 2 := by
  have e := (jure_potenca rA rB tA tB h1 h2 h3 h4 h ht).1
  rw [ht, osem23] at e
  refine ⟨?_, osem23, by linarith, by norm_num, by norm_num⟩
  rw [osem23, e, mul_div_cancel_left₀ _ h1.ne']

example := jure_pravilno 1 4 1 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_TEK_SS.GravitacijaInKrozenje
