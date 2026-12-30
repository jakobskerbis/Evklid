/-
vir: content/lessons/FIZ-OS-9/prosti-pad.md
sha256: 5b3418e1058f9694b280edc1af7532c1b92b163f9b05a4a4461fa391915737e7
Model: padec je gibanje po navpičnici (os navzdol): `Pad x v a m g`: hitrost v je odvod prepotovane poti x, pospešek a je
odvod hitrosti, velja 2. Newtonov zakon, edina sila je teža m·g (m·a = m·g, m > 0), v(0) = 0 in x(0) = 0. Vse o prostem padu
(a = g, v = gt, h = gt²/2, neodvisnost od mase) je iz tega izpeljano. Čas je t ≥ 0, kjer iz poti računamo čas. Količine so
realna števila v osnovnih enotah SI (m, s, kg), enote so izpuščene; pretvorbe enot so faktorji (`cm`, `kmh`). »≈« je
dokazan z mejami na zapisana mesta, »okoli 0,4 s« na 0,05 s.
Ni v Leanu: izmerjene vrednosti g (Zemlja, ekvator, poli, Luna, Mars), dogovor, katero vrednost vzamemo, upor zraka in končna
hitrost padalca, poskusa z ravnilom in na Luni, primerjava z avtom, ograja in čelade, simulacija, risbe, navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.ProstiPad

/-- Prosti pad telesa z maso m pri težnem pospešku g: 2. Newtonov zakon, edina sila je teža, spust iz mirovanja. -/
structure Pad (x v a : ℝ → ℝ) (m g : ℝ) : Prop where
  masa : 0 < m
  hitrost : ∀ t, HasDerivAt x (v t) t
  pospesek : ∀ t, HasDerivAt v (a t) t
  newton : ∀ t, m * a t = m * g
  mirovanje : v 0 = 0
  start : x 0 = 0

/-- Centimeter v metrih. -/
noncomputable def cm (x : ℝ) : ℝ := x / 100
/-- Hitrost x km/h v m/s. -/
noncomputable def kmh (x : ℝ) : ℝ := x * 1000 / 3600

/-- pomozno -/
theorem dolocena {f g f' : ℝ → ℝ} (hf : ∀ t, HasDerivAt f (f' t) t) (hg : ∀ t, HasDerivAt g (f' t) t)
    (h0 : f 0 = g 0) (t : ℝ) : f t = g t := by
  have hd : ∀ t, HasDerivAt (fun x => f x - g x) 0 t := fun t => by
    have h := (hf t).sub (hg t)
    rw [sub_self] at h
    exact h
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [h0, sub_self] at this
  linarith

/-- pomozno -/
theorem odvod_v (g t : ℝ) : HasDerivAt (fun t => g * t) g t := by
  simpa using (hasDerivAt_id t).const_mul g

/-- pomozno -/
theorem odvod_x (g t : ℝ) : HasDerivAt (fun t => 1 / 2 * g * t ^ 2) (g * t) t :=
  ((hasDerivAt_pow 2 t).const_mul (1 / 2 * g)).congr_deriv (by push_cast; ring)

/-- Tak padec obstaja za vsako maso in vsak g.
pomozno -/
theorem zgled (g : ℝ) (m : ℝ := 2) (hm : 0 < m := by norm_num) :
    Pad (fun t => 1 / 2 * g * t ^ 2) (fun t => g * t) (fun _ => g) m g :=
  ⟨hm, odvod_x g, odvod_v g, fun _ => rfl, by ring, by ring⟩

/-- pomozno -/
theorem Pad.a_t {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) : a t = g :=
  mul_left_cancel₀ h.masa.ne' (h.newton t)

/-- pomozno -/
theorem Pad.v_t {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) : v t = g * t :=
  dolocena (f' := a) (g := fun t => g * t) h.pospesek (fun t => by rw [h.a_t]; exact odvod_v g t)
    (by rw [h.mirovanje]; ring) t

/-- pomozno -/
theorem Pad.x_t {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) : x t = 1 / 2 * g * t ^ 2 :=
  dolocena (f' := v) (g := fun t => 1 / 2 * g * t ^ 2) h.hitrost (fun t => by rw [h.v_t]; exact odvod_x g t)
    (by rw [h.start]; ring) t

/-- pomozno -/
theorem koren {t c : ℝ} (ht : 0 ≤ t) (hc : 0 ≤ c) (h : t ^ 2 = c ^ 2) : t = c :=
  (pow_left_inj₀ ht hc two_ne_zero).1 h

/-- pomozno -/
theorem Pad.kvadrat {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (hg : 0 < g) (t y : ℝ) :
    x t = y ↔ t ^ 2 = 2 * y / g := by
  rw [h.x_t, eq_div_iff hg.ne']
  constructor <;> intro e <;> linarith

/-- pomozno -/
theorem meja {v x b d : ℝ} (hv : 0 ≤ v) (h : v ^ 2 = x) (hb : 0 ≤ b - d) (hd : 0 < d) (h1 : (b - d) ^ 2 < x)
    (h2 : x < (b + d) ^ 2) : |v - b| < d := by
  rw [abs_lt]
  have h3 := lt_of_pow_lt_pow_left₀ 2 hv (by rw [h]; exact h1 : (b - d) ^ 2 < v ^ 2)
  have h4 := lt_of_pow_lt_pow_left₀ 2 (by linarith) (by rw [h]; exact h2 : v ^ 2 < (b + d) ^ 2)
  constructor <;> linarith

/-! ## Razlaga -/

/-- Razlaga 2: pri g = 9,8 se hitrost v vsaki sekundi poveča za 9,8; g v teži m·g je pospešek padca; N/kg = m/s².
trditev: FIZ-OS-9/prosti-pad#vsako-sekundo
besedilo: »Vsako sekundo se hitrost padajočega telesa poveča za približno $9{,}8\,\mathrm{\frac{m}{s}}$. To je isti $g$ kot v $F_g = m \cdot g$, saj je $1\,\mathrm{\frac{N}{kg}} = 1\,\mathrm{\frac{m}{s^2}}$.« -/
theorem vsako_sekundo {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 9.8) (kg met s N : ℝ) (hkg : 0 < kg)
    (hN : N = kg * met / s ^ 2) : (∀ t, v (t + 1) - v t = 9.8) ∧ (∀ t, a t = 9.8) ∧ 1 * (N / kg) = 1 * (met / s ^ 2) := by
  refine ⟨fun t => by rw [h.v_t, h.v_t]; ring, h.a_t, ?_⟩
  rw [hN]; field_simp

example := vsako_sekundo (zgled 9.8) 1 1 1 1 (by norm_num) (by norm_num)

/-- Razlaga 2: v pol sekunde se hitrost poveča za 4,9.
trditev: FIZ-OS-9/prosti-pad#pol-sekunde
besedilo: »*(Za $4{,}9\,\mathrm{\frac{m}{s}}$.)*« -/
theorem pol_sekunde {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 9.8) (t : ℝ) : v (t + 0.5) - v t = 4.9 := by
  rw [h.v_t, h.v_t]; ring

example := pol_sekunde (zgled 9.8) 1

/-- Premisli: vedri z masama 10m in m: teža je desetkrat večja, pospešek (sila deljena z maso) enak, v istem času sta na isti
višini, tla dosežeta hkrati.
trditev: FIZ-OS-9/prosti-pad#vedri
besedilo: »Padeta hkrati. Na polno vedro deluje desetkrat večja teža, a ima tudi desetkrat večjo maso, zato je po $a = F/m$ pospešek obeh enak.« -/
theorem vedri {x v a x' v' a' : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (h' : Pad x' v' a' (10 * m) g) :
    10 * m * g = 10 * (m * g) ∧ (∀ t, a t = m * g / m ∧ a' t = 10 * m * g / (10 * m) ∧ a' t = a t) ∧
    ∀ t y, x t = y ↔ x' t = y := by
  have hm := h.masa.ne'
  refine ⟨by ring, fun t => ⟨?_, ?_, by rw [h.a_t, h'.a_t]⟩, fun t y => by rw [h.x_t, h'.x_t]⟩
  · rw [h.a_t]; field_simp
  · rw [h'.a_t]; field_simp

example := vedri (zgled 10 2) (zgled 10 (10 * 2))

/-- Razlaga 3: pospešek je g za vsako maso; pri dvakratni masi je sila dvakratna, količnik sile in mase pa enak.
trditev: FIZ-OS-9/prosti-pad#enako-padajo
besedilo: »**3. Vsa telesa padajo enako.** Brez upora zraka težko in lahko telo padata z enakim pospeškom $g$. Dvakrat težje telo Zemlja res vleče z dvakrat večjo silo. A dvakrat večjo maso je tudi dvakrat težje pospešiti, zato je pospešek po $a = F/m$ enak.« -/
theorem enako_padajo {x v a x' v' a' : ℝ → ℝ} {m m' g : ℝ} (h : Pad x v a m g) (h' : Pad x' v' a' m' g) :
    (∀ t, a t = g ∧ a' t = g) ∧ (m' = 2 * m → m' * g = 2 * (m * g) ∧ m' * g / m' = m * g / m) := by
  refine ⟨fun t => ⟨h.a_t t, h'.a_t t⟩, fun e => ⟨by rw [e]; ring, ?_⟩⟩
  have := h.masa.ne'
  have := h'.masa.ne'
  field_simp

example := (enako_padajo (zgled 10 2) (zgled 10 4)).2 (by norm_num)

/-- Razlaga 3: opeka in žebelj imata po 1 s enako hitrost 9,8.
trditev: FIZ-OS-9/prosti-pad#opeka-in-zebelj
besedilo: »*(Nobeden, oba imata $9{,}8\,\mathrm{\frac{m}{s}}$.)*« -/
theorem opeka_in_zebelj {x v a x' v' a' : ℝ → ℝ} {m m' : ℝ} (h : Pad x v a m 9.8) (h' : Pad x' v' a' m' 9.8) :
    v 1 = 9.8 ∧ v' 1 = 9.8 := by
  rw [h.v_t, h'.v_t]; norm_num

example := opeka_in_zebelj (zgled 9.8 2) (zgled 9.8 0.01)

/-- Razlaga 4: hitrost po času t.
besedilo-kratko: osamljena enačba lekcije
trditev: FIZ-OS-9/prosti-pad#hitrost
besedilo: »$$v = g\,t$$« -/
theorem hitrost {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) : v t = g * t := h.v_t t

example := hitrost (zgled 9.8) 3

/-- Razlaga 5: hitrost raste (g > 0) od 0 do gt; povprečna hitrost (pot, deljena s časom) je gt/2, pot je gt/2 · t.
trditev: FIZ-OS-9/prosti-pad#povprecna
besedilo: »Hitrost enakomerno raste od $0$ do $g\,t$. Povprečna hitrost je zato polovica končne, $\dfrac{g\,t}{2}$. Pot je povprečna hitrost krat čas, $h = \dfrac{g\,t}{2} \cdot t$« -/
theorem povprecna {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (hg : 0 < g) (t : ℝ) (ht : 0 < t) :
    v 0 = 0 ∧ v t = g * t ∧ StrictMono v ∧ x t / t = v t / 2 ∧ x t / t = g * t / 2 ∧ x t = g * t / 2 * t := by
  refine ⟨h.mirovanje, h.v_t t, fun p q hpq => ?_, ?_, ?_, by rw [h.x_t]; ring⟩
  · rw [h.v_t, h.v_t]; exact mul_lt_mul_of_pos_left hpq hg
  · rw [h.x_t, h.v_t]; field_simp
  · rw [h.x_t]; field_simp

example := povprecna (zgled 9.8) (by norm_num) 2 (by norm_num)

/-- Razlaga 5: pot po času t.
trditev: FIZ-OS-9/prosti-pad#pot
besedilo: »$$h = \frac{1}{2}\,g\,t^2$$« -/
theorem pot {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) : x t = 1 / 2 * g * t ^ 2 := h.x_t t

example := pot (zgled 9.8) 2

/-- Premisli: v dveh sekundah 20 m (več kot 10); v drugi sekundi je ves čas hitrejši kot prej in preleti več kot v prvi.
trditev: FIZ-OS-9/prosti-pad#dve-sekundi
besedilo: »Več, $20\,\mathrm{m}$: $h = \frac{1}{2} \cdot 10 \cdot 2^2 = 20\,\mathrm{m}$. V drugi sekundi je kamen že hitrejši, zato preleti daljšo pot kot v prvi.« -/
theorem dve_sekundi {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) :
    x 2 = 1 / 2 * 10 * 2 ^ 2 ∧ x 2 = 20 ∧ (10 : ℝ) < 20 ∧ (∀ p q, p ≤ 1 → 1 < q → v p < v q) ∧ x 1 - x 0 < x 2 - x 1 := by
  simp only [h.x_t, h.v_t]
  refine ⟨trivial, by norm_num, by norm_num, fun p q hp hq => by linarith, by norm_num⟩

example := (dve_sekundi (zgled 10)).2.2.2.1 0 2 (by norm_num) (by norm_num)

/-- Tabela: hitrost in pot po 0, 1, 2, 3, 4 s pri g = 10.
trditev: FIZ-OS-9/prosti-pad#tabela
besedilo: »| 0 | 0 | 0 | | 1 | 10 | 5 | | 2 | 20 | 20 | | 3 | 30 | 45 | | 4 | 40 | 80 |« -/
theorem tabela {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) :
    (v 0 = 0 ∧ x 0 = 0) ∧ (v 1 = 10 ∧ x 1 = 5) ∧ (v 2 = 20 ∧ x 2 = 20) ∧ (v 3 = 30 ∧ x 3 = 45) ∧ (v 4 = 40 ∧ x 4 = 80) := by
  simp only [h.x_t, h.v_t]; norm_num

example := tabela (zgled 10)

/-- Prirastek hitrosti v enakih časih je enak, pot pa je pri k-kratnem času k²-krat, pri dvakratnem štirikrat večja.
trditev: FIZ-OS-9/prosti-pad#s-kvadratom
besedilo: »Hitrost raste enakomerno, pot pa s **kvadratom** časa: dvakrat daljši čas pomeni štirikrat daljšo pot.« -/
theorem s_kvadratom {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) :
    (∀ t d, v (t + d) - v t = g * d) ∧ (∀ k t, x (k * t) = k ^ 2 * x t) ∧ ∀ t, x (2 * t) = 4 * x t := by
  simp only [h.x_t, h.v_t]
  exact ⟨fun t d => by ring, fun k t => by ring, fun t => by ring⟩

example := s_kvadratom (zgled 9.8)

/-- Pot v 5 s pri g = 10.
trditev: FIZ-OS-9/prosti-pad#pet-sekund
besedilo: »*(Pade $125\,\mathrm{m}$.)*« -/
theorem pet_sekund {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) : x 5 = 125 := by rw [h.x_t]; norm_num

example := pet_sekund (zgled 10)

/-- Razlaga 6: obrazca veljata za vsak g, torej tudi za Luno (1,6) in Mars (3,7).
trditev: FIZ-OS-9/prosti-pad#druga-telesa
besedilo: »Formuli ostaneta enaki, spremeni se le $g$.« -/
theorem druga_telesa {x v a : ℝ → ℝ} {m : ℝ} :
    (∀ g, Pad x v a m g → ∀ t, v t = g * t ∧ x t = 1 / 2 * g * t ^ 2) ∧
    (Pad x v a m 1.6 → ∀ t, v t = 1.6 * t ∧ x t = 1 / 2 * 1.6 * t ^ 2) ∧
    (Pad x v a m 3.7 → ∀ t, v t = 3.7 * t ∧ x t = 1 / 2 * 3.7 * t ^ 2) :=
  ⟨fun _ h t => ⟨h.v_t t, h.x_t t⟩, fun h t => ⟨h.v_t t, h.x_t t⟩, fun h t => ⟨h.v_t t, h.x_t t⟩⟩

example := druga_telesa.2.1 (zgled 1.6) 1

/-- Simulacija: z višine 20 m pade telo na Zemlji (g = 9,8) v približno 2 s, na Luni (g = 1,6) v 5 s.
trditev: FIZ-OS-9/prosti-pad#zemlja-luna
besedilo: »na Zemlji pada približno $2\,\mathrm{s}$, na Luni približno $5\,\mathrm{s}$, ker je tam $g$ manjši.« -/
theorem zemlja_luna {x v a x' v' a' : ℝ → ℝ} {m m' : ℝ} (h : Pad x v a m 9.8) (h' : Pad x' v' a' m' 1.6) (t t' : ℝ)
    (ht : 0 ≤ t) (ht' : 0 ≤ t') (e : x t = 20) (e' : x' t' = 20) :
    |t - 2| < 0.05 ∧ t' = 5 ∧ ∀ y g₁ g₂ : ℝ, 0 < y → 0 < g₁ → g₁ < g₂ → √(2 * y / g₂) < √(2 * y / g₁) := by
  rw [h.kvadrat (by norm_num)] at e
  rw [h'.kvadrat (by norm_num)] at e'
  refine ⟨meja ht e (by norm_num) (by norm_num) (by norm_num) (by norm_num), koren ht' (by norm_num) (by rw [e']; norm_num),
    fun y g₁ g₂ hy h1 h2 => ?_⟩
  exact Real.sqrt_lt_sqrt (by have := h1.trans h2; positivity) (div_lt_div_of_pos_left (by linarith) h1 h2)

example := zemlja_luna (zgled 9.8) (zgled 1.6) (√(40 / 9.8)) 5 (Real.sqrt_nonneg _) (by norm_num)
  (by rw [Real.sq_sqrt (by norm_num)]; norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Obrazec: hitrost iz mirovanja; obrnjeno t = v/g (g ≠ 0).
trditev: FIZ-OS-9/prosti-pad#p1-obrazec
besedilo: »Hitrost pri prostem padu iz mirovanja: $v = g\,t$« -/
theorem p1_obrazec {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (hg : g ≠ 0) (t w : ℝ) :
    v t = g * t ∧ (v t = w ↔ t = w / g) := by
  rw [h.v_t, eq_div_iff hg]
  exact ⟨rfl, by rw [mul_comm]⟩

example := p1_obrazec (zgled 9.8) (by norm_num) 1.5 14.7

/-- Primer 1, korak 1: ker je začetna hitrost 0, je v = gt (pri začetni hitrosti v₀ bi bilo v₀ + gt).
trditev: FIZ-OS-9/prosti-pad#p1-mirovanje
besedilo: »Opeka začne iz mirovanja, zato velja $v = g\,t$.« -/
theorem p1_mirovanje (v : ℝ → ℝ) (g : ℝ) (hv : ∀ t, HasDerivAt v g t) :
    (v 0 = 0 ↔ ∀ t, v t = g * t) ∧ ∀ t, v t = v 0 + g * t := by
  have e : ∀ t, v t = v 0 + g * t := dolocena (g := fun t => v 0 + g * t) hv
    (fun t => (odvod_v g t).const_add (v 0)) (by ring)
  exact ⟨⟨fun h0 t => by rw [e, h0]; ring, fun h => by rw [h]; ring⟩, e⟩

example := p1_mirovanje (fun t => 9.8 * t) 9.8 (odvod_v 9.8)

/-- Primer 1, korak 2.
trditev: FIZ-OS-9/prosti-pad#p1-hitrost
besedilo: »Vstavimo: $v = 9{,}8 \cdot 1{,}5 = 14{,}7\,\mathrm{\frac{m}{s}}$.« -/
theorem p1_hitrost {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 9.8) : v 1.5 = 9.8 * 1.5 ∧ (9.8 : ℝ) * 1.5 = 14.7 :=
  ⟨h.v_t _, by norm_num⟩

example := p1_hitrost (zgled 9.8)

/-- Primer 1, korak 3: 9,8 v prvi sekundi in polovica tega v naslednji polovici sekunde, skupaj 14,7.
trditev: FIZ-OS-9/prosti-pad#p1-smiselnost
besedilo: »v eni sekundi dobi $9{,}8\,\mathrm{\frac{m}{s}}$, v pol sekunde še polovico tega, $4{,}9\,\mathrm{\frac{m}{s}}$.« -/
theorem p1_smiselnost {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 9.8) :
    v 1 - v 0 = 9.8 ∧ v 1.5 - v 1 = 9.8 / 2 ∧ (9.8 : ℝ) / 2 = 4.9 ∧ v 1.5 = 9.8 + 4.9 := by
  simp only [h.v_t]; norm_num

example := p1_smiselnost (zgled 9.8)

/-! ## Primer 2 -/

/-- Obrazec: pot iz mirovanja.
trditev: FIZ-OS-9/prosti-pad#p2-obrazec
besedilo: »Pot pri prostem padu iz mirovanja: $h = \dfrac{1}{2}\,g\,t^2$« -/
theorem p2_obrazec {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) : x t = 1 / 2 * g * t ^ 2 ∧ x t = v t / 2 * t :=
  ⟨h.x_t t, by rw [h.x_t, h.v_t]; ring⟩

example := p2_obrazec (zgled 9.8) 2

/-- Primer 2, korak 1: pot je določena s časom.
trditev: FIZ-OS-9/prosti-pad#p2-izbira
besedilo: »uporabimo $h = \dfrac{1}{2}\,g\,t^2$.« -/
theorem p2_izbira {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 9.8) (t y : ℝ) (ht : t = 2) :
    x t = y ↔ y = 1 / 2 * 9.8 * 2 ^ 2 := by rw [h.x_t, ht, eq_comm]

example := p2_izbira (zgled 9.8) 2 19.6 rfl

/-- Primer 2, korak 2: kvadrat časa je 4; kvadrat produkta gt bi dal drug izid.
trditev: FIZ-OS-9/prosti-pad#p2-kvadrat
besedilo: »Najprej kvadriramo čas (ne produkta $g\,t$): $t^2 = 2^2 = 4\,\mathrm{s^2}$.« -/
theorem p2_kvadrat {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 9.8) (t : ℝ) (ht : t = 2) :
    t ^ 2 = 2 ^ 2 ∧ (2 : ℝ) ^ 2 = 4 ∧ x t = 1 / 2 * 9.8 * t ^ 2 ∧ x t ≠ 1 / 2 * (9.8 * t) ^ 2 := by
  rw [h.x_t, ht]; norm_num

example := p2_kvadrat (zgled 9.8) 2 rfl

/-- Primer 2, korak 3.
trditev: FIZ-OS-9/prosti-pad#p2-globina
besedilo: »Vstavimo: $h = \dfrac{1}{2} \cdot 9{,}8 \cdot 4 = 19{,}6\,\mathrm{m}$.« -/
theorem p2_globina {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 9.8) :
    x 2 = 1 / 2 * 9.8 * 4 ∧ (1 / 2 * 9.8 * 4 : ℝ) = 19.6 := by rw [h.x_t]; norm_num

example := p2_globina (zgled 9.8)

/-- Primer 2, korak 4: končna hitrost, povprečna hitrost in pot.
trditev: FIZ-OS-9/prosti-pad#p2-preizkus
besedilo: »končna hitrost je $19{,}6\,\mathrm{\frac{m}{s}}$, povprečna $9{,}8\,\mathrm{\frac{m}{s}}$, pot pa $9{,}8 \cdot 2 = 19{,}6\,\mathrm{m}$. ✓« -/
theorem p2_preizkus {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 9.8) :
    v 2 = 19.6 ∧ x 2 / 2 = 9.8 ∧ (v 0 + v 2) / 2 = 9.8 ∧ x 2 = 9.8 * 2 ∧ (9.8 : ℝ) * 2 = 19.6 := by
  simp only [h.x_t, h.v_t]; norm_num

example := p2_preizkus (zgled 9.8)

/-! ## Primer 3 -/

/-- Obrazec za čas (h ≥ 0, g > 0, t ≥ 0) in nato hitrost ob tleh.
trditev: FIZ-OS-9/prosti-pad#p3-obrazec
besedilo: »Iz $h = \dfrac{1}{2}\,g\,t^2$ izrazimo čas: $t = \sqrt{\dfrac{2h}{g}}$, nato $v = g\,t$« -/
theorem p3_obrazec {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (hg : 0 < g) (t y : ℝ) (ht : 0 ≤ t) (hy : 0 ≤ y) :
    (x t = 1 / 2 * g * t ^ 2) ∧ (x t = y ↔ t = √(2 * y / g)) ∧ v t = g * t := by
  refine ⟨h.x_t t, ?_, h.v_t t⟩
  rw [h.kvadrat hg, eq_comm (a := t), Real.sqrt_eq_iff_eq_sq (by positivity) ht, eq_comm]

example := p3_obrazec (zgled 10) (by norm_num) 2 20 (by norm_num) (by norm_num)

/-- Primer 3, korak 2: enačba, pomnožena z 2 in deljena z g, je enakovredna t² = 2h/g; pri h = 20, g = 10 je t² = 4.
trditev: FIZ-OS-9/prosti-pad#p3-cas-iz-poti
besedilo: »**Čas iz poti.** Enačbo $h = \dfrac{1}{2}\,g\,t^2$ pomnožimo z $2$ in delimo z $g$:« -/
theorem p3_cas_iz_poti (g y t : ℝ) (hg : g ≠ 0) :
    (y = 1 / 2 * g * t ^ 2 ↔ t ^ 2 = 2 * y / g) ∧
    (y = 20 → g = 10 → 2 * y / g = 2 * 20 / 10 ∧ (2 * 20 / 10 : ℝ) = 4) := by
  refine ⟨?_, fun h1 h2 => by rw [h1, h2]; norm_num⟩
  rw [eq_div_iff hg]
  constructor <;> intro e <;> linarith

example := (p3_cas_iz_poti 10 20 2 (by norm_num)).2 rfl rfl

/-- Primer 3: kvadrat časa padca z 20 m pri g = 10.
trditev: FIZ-OS-9/prosti-pad#p3-kvadrat-casa
besedilo: »t^2 = \frac{2h}{g} = \frac{2 \cdot 20}{10} = 4\,\mathrm{s^2}« -/
theorem p3_kvadrat_casa {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) (t : ℝ) :
    x t = 20 ↔ t ^ 2 = 4 := by
  rw [h.kvadrat (by norm_num)]; norm_num

example := p3_kvadrat_casa (zgled 10) 2

/-- Primer 3, korak 3: čas je koren.
trditev: FIZ-OS-9/prosti-pad#p3-koren
besedilo: »**Koren.** Iščemo $t$, ne $t^2$: $t = \sqrt{4} = 2\,\mathrm{s}$.« -/
theorem p3_koren {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) (t : ℝ) (ht : 0 ≤ t) (e : x t = 20) :
    t = √4 ∧ √(4 : ℝ) = 2 ∧ t ≠ t ^ 2 := by
  rw [h.kvadrat (by norm_num)] at e
  have h2 : t = 2 := koren ht (by norm_num) (by rw [e]; norm_num)
  have h4 : √(4 : ℝ) = 2 := by rw [Real.sqrt_eq_iff_eq_sq] <;> norm_num
  exact ⟨by rw [h4, h2], h4, by rw [h2]; norm_num⟩

example := p3_koren (zgled 10) 2 (by norm_num) (by norm_num)

/-- Primer 3, korak 4: hitrost ob tleh.
trditev: FIZ-OS-9/prosti-pad#p3-hitrost
besedilo: »**Hitrost.** $v = g\,t = 10 \cdot 2 = 20\,\mathrm{\frac{m}{s}}$.« -/
theorem p3_hitrost {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) (t : ℝ) (ht : 0 ≤ t) (e : x t = 20) :
    v t = 10 * t ∧ v t = 10 * 2 ∧ (10 : ℝ) * 2 = 20 := by
  rw [h.kvadrat (by norm_num)] at e
  have h2 : t = 2 := koren ht (by norm_num) (by rw [e]; norm_num)
  exact ⟨h.v_t t, by rw [h.v_t, h2], by norm_num⟩

example := p3_hitrost (zgled 10) 2 (by norm_num) (by norm_num)

/-- Primer 3, korak 5: preizkus z vstavljanjem časa.
trditev: FIZ-OS-9/prosti-pad#p3-preizkus
besedilo: »$\dfrac{1}{2} \cdot 10 \cdot 2^2 = 20\,\mathrm{m}$, kar je res višina odra.« -/
theorem p3_preizkus {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) : x 2 = 1 / 2 * 10 * 2 ^ 2 ∧ (1 / 2 * 10 * 2 ^ 2 : ℝ) = 20 :=
  ⟨h.x_t 2, by norm_num⟩

example := p3_preizkus (zgled 10)

/-- Primer 3, korak 6: 20 m/s je 72 km/h.
trditev: FIZ-OS-9/prosti-pad#p3-kmh
besedilo: »$20\,\mathrm{\frac{m}{s}} = 72\,\mathrm{\frac{km}{h}}$, saj je $20 \cdot 3{,}6 = 72$« -/
theorem p3_kmh : (20 : ℝ) = kmh 72 ∧ (20 : ℝ) * 3.6 = 72 ∧ ∀ w : ℝ, w = kmh (w * 3.6) := by
  unfold kmh
  refine ⟨by norm_num, by norm_num, fun w => by ring⟩

/-- Odgovor primera 3: padec traja 2 s, hitrost ob tleh je 20.
trditev: FIZ-OS-9/prosti-pad#p3-odgovor
besedilo: »sodelavec ima le $2\,\mathrm{s}$ časa, libela pa zadene tla s hitrostjo $20\,\mathrm{\frac{m}{s}}$.« -/
theorem p3_odgovor {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) (t : ℝ) (ht : 0 ≤ t) (e : x t = 20) :
    t = 2 ∧ v t = 20 := by
  rw [h.kvadrat (by norm_num)] at e
  have h2 : t = 2 := koren ht (by norm_num) (by rw [e]; norm_num)
  exact ⟨h2, by rw [h.v_t, h2]; norm_num⟩

example := p3_odgovor (zgled 10) 2 (by norm_num) (by norm_num)

/-! ## Primer 4 -/

/-- Čas kot koren (h ≥ 0, g > 0, t ≥ 0).
trditev: FIZ-OS-9/prosti-pad#p4-obrazec
besedilo: »$t = \sqrt{\dfrac{2h}{g}}$« -/
theorem p4_obrazec {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (hg : 0 < g) (t y : ℝ) (ht : 0 ≤ t) (hy : 0 ≤ y)
    (e : x t = y) : t = √(2 * y / g) := (p3_obrazec h hg t y ht hy).2.1.1 e

example := p4_obrazec (zgled 10) (by norm_num) 2 20 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: 20 cm = 0,2 m.
trditev: FIZ-OS-9/prosti-pad#p4-pretvorba
besedilo: »Višino pretvorimo v metre, ker je $g$ v $\mathrm{\frac{m}{s^2}}$: $h = 0{,}2\,\mathrm{m}$.« -/
theorem p4_pretvorba : cm 20 = 0.2 := by unfold cm; norm_num

/-- Primer 4, korak 2: kvadrat časa.
trditev: FIZ-OS-9/prosti-pad#p4-kvadrat
besedilo: »Izračunamo kvadrat časa: $t^2 = \dfrac{2 \cdot 0{,}2}{10} = 0{,}04\,\mathrm{s^2}$.« -/
theorem p4_kvadrat {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) (t : ℝ) (e : x t = cm 20) :
    t ^ 2 = 2 * 0.2 / 10 ∧ (2 * 0.2 / 10 : ℝ) = 0.04 := by
  rw [h.kvadrat (by norm_num), p4_pretvorba] at e
  exact ⟨e, by norm_num⟩

example := p4_kvadrat (zgled 10) 0.2 (by unfold cm; norm_num)

/-- Primer 4: reakcijski čas pri g = 10 je 0,2 s, pri g = 9,8 na tri decimalke 0,202 s.
trditev: FIZ-OS-9/prosti-pad#p4-cas
besedilo: »$t = 0{,}2\,\mathrm{s}$, ker je $0{,}2 \cdot 0{,}2 = 0{,}04$. Tvoj reakcijski čas je približno dve desetinki sekunde (z $g = 9{,}8\,\mathrm{\frac{m}{s^2}}$ dobiš $0{,}202\,\mathrm{s}$).« -/
theorem p4_cas {x v a x' v' a' : ℝ → ℝ} {m m' : ℝ} (h : Pad x v a m 10) (h' : Pad x' v' a' m' 9.8) (t t' : ℝ)
    (ht : 0 ≤ t) (ht' : 0 ≤ t') (e : x t = cm 20) (e' : x' t' = cm 20) :
    t ^ 2 = 0.04 ∧ t = 0.2 ∧ (0.2 : ℝ) * 0.2 = 0.04 ∧ |t' - 0.202| < 0.0005 := by
  rw [h.kvadrat (by norm_num), p4_pretvorba] at e
  rw [h'.kvadrat (by norm_num), p4_pretvorba] at e'
  exact ⟨by rw [e]; norm_num, koren ht (by norm_num) (by rw [e]; norm_num), by norm_num,
    meja ht' e' (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := p4_cas (zgled 10) (zgled 9.8) 0.2 (√(0.4 / 9.8)) (by norm_num) (Real.sqrt_nonneg _) (by unfold cm; norm_num)
  (by rw [Real.sq_sqrt (by norm_num)]; unfold cm; norm_num)

/-! ## Pogoste napake -/

/-- Napaka »težje pade prej«: telesi s poljubnima masama imata isti pospešek g ter ob vsakem času isto hitrost in pot.
trditev: FIZ-OS-9/prosti-pad#n-tezje
besedilo: »zato je pospešek obeh $g$. Masa v $v = g\,t$ in $h = \frac{1}{2}\,g\,t^2$ sploh ne nastopa.« -/
theorem n_tezje {x v a x' v' a' : ℝ → ℝ} {m m' g : ℝ} (h : Pad x v a m g) (h' : Pad x' v' a' m' g) (t : ℝ) :
    a t = g ∧ a' t = g ∧ v t = v' t ∧ x t = x' t := by
  rw [h.a_t, h'.a_t, h.v_t, h'.v_t, h.x_t, h'.x_t]; simp

example := n_tezje (zgled 10 1) (zgled 10 5) 2

/-- Napaka »pot je sorazmerna s časom«: pri stalni hitrosti bi bilo 15 m, pri padcu je v trikratnem času pot devetkratna, 45 m.
trditev: FIZ-OS-9/prosti-pad#n-sorazmerna
besedilo: »»V $1\,\mathrm{s}$ pade $5\,\mathrm{m}$, v $3\,\mathrm{s}$ torej $15\,\mathrm{m}$.« To bi veljalo pri stalni hitrosti, pri padu pa hitrost raste. Pot gre s $t^2$: v $3\,\mathrm{s}$ pade $9$-krat toliko, $45\,\mathrm{m}$. Pozor tudi pri kvadriranju: $3^2 = 3 \cdot 3 = 9$, ne $3 \cdot 2 = 6$« -/
theorem n_sorazmerna {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) :
    x 1 = 5 ∧ (∀ c : ℝ, c * 1 = 5 → c * 3 = 15) ∧ (∀ t, x (3 * t) = 9 * x t) ∧ x 3 = 9 * x 1 ∧ x 3 = 45 ∧ x 3 ≠ 15 ∧
    StrictMono v ∧ (3 : ℝ) ^ 2 = 3 * 3 ∧ (3 : ℝ) * 3 = 9 ∧ (3 : ℝ) ^ 2 ≠ 3 * 2 := by
  simp only [h.x_t]
  refine ⟨by norm_num, fun c hc => by linarith, fun t => by ring, by norm_num, by norm_num, by norm_num, fun p q hpq => ?_,
    by norm_num, by norm_num, by norm_num⟩
  rw [h.v_t, h.v_t]; linarith

example := (n_sorazmerna (zgled 10)).2.1 5 (by norm_num)

/-- Napaka brez polovice: gt² je končna hitrost krat čas in dvakratna pot.
trditev: FIZ-OS-9/prosti-pad#n-polovica
besedilo: »Kdor računa $h = g\,t^2$, vzame končno hitrost namesto povprečne in dobi dvakrat predolgo pot.« -/
theorem n_polovica {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) : g * t ^ 2 = v t * t ∧ g * t ^ 2 = 2 * x t := by
  rw [h.v_t, h.x_t]; constructor <;> ring

example := n_polovica (zgled 9.8) 2

/-- Napaka brez korena: iz t² = 16 je t = 4 (t ≥ 0), 16 ni čas.
trditev: FIZ-OS-9/prosti-pad#n-koren
besedilo: »Rezultat $16\,\mathrm{s^2}$ še ni čas: koreniti moraš, $t = 4\,\mathrm{s}$.« -/
theorem n_koren (t : ℝ) (ht : 0 ≤ t) (h : t ^ 2 = 16) : t = √16 ∧ t = 4 ∧ t ≠ 16 := by
  have h4 : t = 4 := koren ht (by norm_num) (by rw [h]; norm_num)
  exact ⟨by rw [← h, Real.sqrt_sq ht], h4, by rw [h4]; norm_num⟩

example := n_koren 4 (by norm_num) (by norm_num)

/-- Napaka »g je hitrost«: 80 m pri stalni hitrosti 10 m/s bi trajalo 8 s, padec z 80 m pri g = 10 pa traja 4 s; hitrost v
vsaki sekundi zraste za g.
trditev: FIZ-OS-9/prosti-pad#n-pospesek
besedilo: »»Telo pada s hitrostjo $10\,\mathrm{\frac{m}{s}}$, zato $80\,\mathrm{m}$ preleti v $8\,\mathrm{s}$.« Narobe: $g$ ni hitrost, ampak pove, za koliko hitrost zraste vsako sekundo.« -/
theorem n_pospesek {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) (t : ℝ) (ht : 0 ≤ t) (e : x t = 80) :
    (∀ s : ℝ, 10 * s = 80 ↔ s = 8) ∧ t = 4 ∧ t ≠ 8 ∧ ∀ s, v (s + 1) - v s = 10 := by
  rw [h.kvadrat (by norm_num)] at e
  have h4 : t = 4 := koren ht (by norm_num) (by rw [e]; norm_num)
  refine ⟨fun s => ⟨fun q => by linarith, fun q => by rw [q]; norm_num⟩, h4, by rw [h4]; norm_num, fun s => ?_⟩
  rw [h.v_t, h.v_t]; ring

example := n_pospesek (zgled 10) 4 (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: hitrost, pot in čas (g > 0, t ≥ 0).
trditev: FIZ-OS-9/prosti-pad#povzetek
besedilo: »Hitrost: $v = g\,t$. Pot: $h = \frac{1}{2}\,g\,t^2$. Čas iz višine: $t = \sqrt{2h/g}$.« -/
theorem povzetek {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (hg : 0 < g) (t : ℝ) (ht : 0 ≤ t) :
    v t = g * t ∧ x t = 1 / 2 * g * t ^ 2 ∧ t = √(2 * x t / g) := by
  refine ⟨h.v_t t, h.x_t t, ?_⟩
  rw [← (h.kvadrat hg t (x t)).1 rfl, Real.sqrt_sq ht]

example := povzetek (zgled 9.8) (by norm_num) 2 (by norm_num)

/-- Povzetek: pospešek je enak ne glede na maso.
trditev: FIZ-OS-9/prosti-pad#povzetek-masa
besedilo: »Vsa telesa padajo z enakim pospeškom, ne glede na maso.« -/
theorem povzetek_masa {x v a x' v' a' : ℝ → ℝ} {m m' g : ℝ} (h : Pad x v a m g) (h' : Pad x' v' a' m' g) (t s : ℝ) :
    a t = a' s := by rw [h.a_t, h'.a_t]

example := povzetek_masa (zgled 10 1) (zgled 10 5) 2 3

/-! ## Drugače -/

/-- Na sliki: lege opeke vsako sekundo pri g = 10.
trditev: FIZ-OS-9/prosti-pad#slika
besedilo: »$0\,\mathrm{m}$ → $5\,\mathrm{m}$ → $20\,\mathrm{m}$ → $45\,\mathrm{m}$ → $80\,\mathrm{m}$« -/
theorem slika {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) :
    [x 0, x 1, x 2, x 3, x 4] = [0, 5, 20, 45, 80] := by
  simp only [h.x_t]; norm_num

example := slika (zgled 10)

/-- Na sliki: razmiki 5, 15, 25, 35; vsak je za 10 daljši od prejšnjega in hitrost vsako sekundo zraste za 10. Na Luni (1,6) so
vsi razmiki manjši in v istem razmerju (faktor 0,16).
trditev: FIZ-OS-9/prosti-pad#razmiki
besedilo: »Razmiki med zaporednimi slikami so $5$, $15$, $25$, $35\,\mathrm{m}$. Vsak je za $10\,\mathrm{m}$ daljši od prejšnjega, ker je opeka vsako sekundo za $10\,\mathrm{\frac{m}{s}}$ hitrejša. Na Luni bi bile vse slike bližje skupaj, oblika vzorca pa bi ostala enaka.« -/
theorem razmiki {x v a x' v' a' : ℝ → ℝ} {m m' : ℝ} (h : Pad x v a m 10) (h' : Pad x' v' a' m' 1.6) :
    [x 1 - x 0, x 2 - x 1, x 3 - x 2, x 4 - x 3] = [5, 15, 25, 35] ∧
    (∀ t, (x (t + 2) - x (t + 1)) - (x (t + 1) - x t) = 10 ∧ v (t + 1) - v t = 10) ∧
    (∀ t, 0 ≤ t → x' (t + 1) - x' t < x (t + 1) - x t) ∧ ∀ t, x' t = 0.16 * x t := by
  simp only [h.x_t, h'.x_t, h.v_t]
  refine ⟨by norm_num, fun t => ⟨by ring, by ring⟩, fun t ht => by nlinarith, fun t => by ring⟩

example := (razmiki (zgled 10) (zgled 1.6)).2.2.1 1 (by norm_num)

/-- Na sliki: graf hitrosti je premica skozi izhodišče, ploščina pod njo od 0 do t je pot in je enaka ploščini trikotnika.
trditev: FIZ-OS-9/prosti-pad#ploscina
besedilo: »Dobiš **premico skozi izhodišče**, ki se vzpne do $g\,t$. Pot je ploščina pod to premico: trikotnik z osnovnico $t$ in višino $g\,t$, torej $\frac{1}{2}\,t \cdot g\,t = \frac{1}{2}\,g\,t^2$.« -/
theorem ploscina {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) :
    v 0 = 0 ∧ (∀ u, v u = g * u) ∧ ∫ u in (0 : ℝ)..t, v u = x t ∧ x t = 1 / 2 * t * (g * t) ∧
    1 / 2 * t * (g * t) = 1 / 2 * g * t ^ 2 := by
  have hv : v = fun u => g * u := funext h.v_t
  have e : ∫ u in (0 : ℝ)..t, v u = x t - x 0 :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => h.hitrost u)
      (by rw [hv]; exact (by fun_prop : Continuous fun u : ℝ => g * u).intervalIntegrable _ _)
  rw [h.start, sub_zero] at e
  exact ⟨h.mirovanje, h.v_t, e, by rw [h.x_t]; ring, by ring⟩

example := ploscina (zgled 9.8) 2

/-- Bolj natančno: pospešek je sprememba hitrosti, deljena s časom, med poljubnima trenutkoma.
trditev: FIZ-OS-9/prosti-pad#bn-pospesek
besedilo: »$$a = \frac{\Delta v}{\Delta t}$$« -/
theorem bn_pospesek {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t t₁ t₂ : ℝ) (ht : t₁ ≠ t₂) :
    a t = (v t₂ - v t₁) / (t₂ - t₁) := by
  have := sub_ne_zero.mpr ht.symm
  rw [h.a_t, h.v_t, h.v_t]; field_simp

example := bn_pospesek (zgled 9.8) 1 1 3 (by norm_num)

/-- Bolj natančno: pospešek je stalen, sprememba hitrosti od spusta je v, zato g = v/t (t ≠ 0) in v = gt.
trditev: FIZ-OS-9/prosti-pad#bn-g
besedilo: »Pri prostem padu je $a = g$ stalen. Če telo spustimo ($v_0 = 0$), je po času $t$ sprememba hitrosti kar $v$, zato $g = \dfrac{v}{t}$ oziroma $v = g\,t$.« -/
theorem bn_g {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) (ht : t ≠ 0) :
    a t = g ∧ v t - v 0 = v t ∧ g = v t / t ∧ v t = g * t := by
  refine ⟨h.a_t t, by rw [h.mirovanje, sub_zero], by rw [h.v_t]; field_simp, h.v_t t⟩

example := bn_g (zgled 9.8) 2 (by norm_num)

/-- Bolj natančno: iz 2. Newtonovega zakona F = ma in teže F = mg (m ≠ 0) sledi a = F/m = mg/m = g.
trditev: FIZ-OS-9/prosti-pad#bn-masa
besedilo: »Po drugem Newtonovem zakonu je $a = F/m$, teža pa je $F_g = m\,g$. Zato« -/
theorem bn_masa (F m g a : ℝ) (hm : m ≠ 0) (h2 : F = m * a) (hF : F = m * g) :
    a = F / m ∧ a = m * g / m ∧ m * g / m = g := by
  refine ⟨by rw [h2]; field_simp, by rw [← hF, h2]; field_simp, by field_simp⟩

example := bn_masa 20 2 10 10 (by norm_num) (by norm_num) (by norm_num)

/-- Masa se pokrajša.
trditev: FIZ-OS-9/prosti-pad#bn-pokrajsa
besedilo: »$$a = \frac{m\,g}{m} = g$$« -/
theorem bn_pokrajsa {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) : a t = m * g / m ∧ m * g / m = g := by
  have := h.masa.ne'
  rw [h.a_t]; constructor <;> field_simp

example := bn_pokrajsa (zgled 9.8) 1

/-- Bolj natančno: ko je upor nasproten in enak teži, je rezultanta nič in pospešek nič.
trditev: FIZ-OS-9/prosti-pad#bn-upor
besedilo: »Takrat je rezultanta nič, telo ne pospešuje več« -/
theorem bn_upor (m g R a : ℝ) (hm : m ≠ 0) (h2 : m * a = m * g - R) : R = m * g ↔ (m * g - R = 0 ∧ a = 0) := by
  constructor
  · intro h
    rw [h, sub_self] at h2
    exact ⟨by rw [h, sub_self], (mul_eq_zero.1 h2).resolve_left hm⟩
  · rintro ⟨h, _⟩; linarith

example := bn_upor 80 10 800 0 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: zaporedje 0, 5, 20, 45 so poti 5t² (ne hitrosti).
trditev: FIZ-OS-9/prosti-pad#k1-poti
besedilo: »To so poti v metrih ($h = 5\,t^2$), ne hitrosti.« -/
theorem k1_poti {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) :
    [x 0, x 1, x 2, x 3] = [0, 5, 20, 45] ∧ (∀ t, x t = 5 * t ^ 2) ∧ [v 0, v 1, v 2, v 3] ≠ [0, 5, 20, 45] := by
  simp only [h.x_t, h.v_t]
  exact ⟨by norm_num, fun t => by ring, by norm_num⟩

example := k1_poti (zgled 10)

/-- Kviz 1: s kvadratom časa bi dobil 0, 10, 40, 90; hitrost raste enakomerno.
trditev: FIZ-OS-9/prosti-pad#k1-kvadrat
besedilo: »Kvadriral si čas tudi pri hitrosti. Kvadrat nastopa le pri poti, hitrost $v = g\,t$ raste enakomerno.« -/
theorem k1_kvadrat {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) :
    (([0, 1, 2, 3] : List ℝ).map fun t => 10 * t ^ 2) = [0, 10, 40, 90] ∧ [v 0, v 1, v 2, v 3] ≠ [0, 10, 40, 90] ∧
    (∀ t, v t = 10 * t) ∧ (∀ t d, v (t + d) - v t = 10 * d) ∧ ∀ t, x t = 1 / 2 * 10 * t ^ 2 := by
  refine ⟨by norm_num, by simp only [h.v_t]; norm_num, h.v_t, fun t d => by rw [h.v_t, h.v_t]; ring, h.x_t⟩

example := k1_kvadrat (zgled 10)

/-- Kviz 1: pravilno zaporedje hitrosti.
trditev: FIZ-OS-9/prosti-pad#k1
besedilo: »Hitrost je $v = g\,t$: vsako sekundo zraste za $10\,\mathrm{\frac{m}{s}}$, zato $0$, $10$, $20$, $30\,\mathrm{\frac{m}{s}}$.« -/
theorem k1 {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) :
    (∀ t, v t = 10 * t ∧ v (t + 1) - v t = 10) ∧ [v 0, v 1, v 2, v 3] = [0, 10, 20, 30] := by
  simp only [h.v_t]
  exact ⟨fun t => ⟨trivial, by ring⟩, by norm_num⟩

example := k1 (zgled 10)

/-- Kviz 2: kladivo (1 kg) in žebelj (5 g): sila na kladivo je večja, pospešek F/m enak.
trditev: FIZ-OS-9/prosti-pad#k2-sila
besedilo: »Sila na kladivo je res večja, a ima kladivo tudi večjo maso, ki jo je treba pospešiti. Pospešek $a = F/m$ je za oba enak.« -/
theorem k2_sila {x v a x' v' a' : ℝ → ℝ} {g : ℝ} (h : Pad x v a 1 g) (h' : Pad x' v' a' (5 / 1000) g) (hg : 0 < g) (t : ℝ) :
    5 / 1000 * g < 1 * g ∧ a t = 1 * g / 1 ∧ a' t = 5 / 1000 * g / (5 / 1000) ∧ a t = a' t := by
  rw [h.a_t, h'.a_t]
  refine ⟨by linarith, by ring, by ring, rfl⟩

example := k2_sila (zgled 9.8 1) (zgled 9.8 (5 / 1000)) (by norm_num) 1

/-- Kviz 2: kladivo je 200-krat težje; pospeška sta enaka, sili nista.
trditev: FIZ-OS-9/prosti-pad#k2-teza
besedilo: »Teži nista enaki: kladivo je $200$-krat težje od žeblja. Enaka sta pospeška, ne sili.« -/
theorem k2_teza {x v a x' v' a' : ℝ → ℝ} {g : ℝ} (h : Pad x v a 1 g) (h' : Pad x' v' a' (5 / 1000) g) (hg : 0 < g) (t : ℝ) :
    1 * g = 200 * (5 / 1000 * g) ∧ a t = a' t ∧ 1 * g ≠ 5 / 1000 * g := by
  rw [h.a_t, h'.a_t]
  exact ⟨by ring, rfl, by intro e; linarith⟩

example := k2_teza (zgled 9.8 1) (zgled 9.8 (5 / 1000)) (by norm_num) 1

/-- Kviz 2: pospešek je g za vsako maso.
trditev: FIZ-OS-9/prosti-pad#k2
besedilo: »Po $a = F/m$ in $F_g = m\,g$ je $a = g$ za vsako telo.« -/
theorem k2 (F m g a : ℝ) (hm : 0 < m) (h2 : a = F / m) (hF : F = m * g) : a = g := by
  rw [h2, hF]; field_simp

example := k2 10 1 10 10 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3: v 0,1 s pade telo 5 cm.
trditev: FIZ-OS-9/prosti-pad#k3-prekratko
besedilo: »Prekratko: v $0{,}1\,\mathrm{s}$ telo pade le $5\,\mathrm{cm}$.« -/
theorem k3_prekratko {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) : x 0.1 = cm 5 := by
  rw [h.x_t]; unfold cm; norm_num

example := k3_prekratko (zgled 10)

/-- Kviz 3: 5 : 10 = 0,5 ni čas padca; pravilno je t² = 2h/g.
trditev: FIZ-OS-9/prosti-pad#k3-deljenje
besedilo: »Višino si delil z $g$ ($5 : 10$), kot da bi bil $g$ hitrost. Pravilno je $t^2 = \frac{2h}{g}$.« -/
theorem k3_deljenje {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) (t : ℝ) (e : x t = 5) :
    (5 / 10 : ℝ) = 0.5 ∧ t ≠ 5 / 10 ∧ t ^ 2 = 2 * 5 / 10 := by
  rw [h.kvadrat (by norm_num)] at e
  refine ⟨by norm_num, ?_, e⟩
  rintro rfl
  norm_num at e

example := k3_deljenje (zgled 10) 1 (by norm_num)

/-- Kviz 3: v 5 s bi padel 125 m.
trditev: FIZ-OS-9/prosti-pad#k3-pet
besedilo: »V $5\,\mathrm{s}$ bi padel kar $125\,\mathrm{m}$.« -/
theorem k3_pet {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) : x 5 = 125 ∧ x 5 ≠ 5 := by rw [h.x_t]; norm_num

example := k3_pet (zgled 10)

/-- Kviz 3: čas padca s 5 m.
trditev: FIZ-OS-9/prosti-pad#k3
besedilo: »$t^2 = \dfrac{2h}{g} = \dfrac{2 \cdot 5}{10} = 1\,\mathrm{s^2}$, torej $t \approx 1\,\mathrm{s}$. Tabela pove isto: v prvi sekundi telo pade $5\,\mathrm{m}$.« -/
theorem k3 {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) (t : ℝ) (ht : 0 ≤ t) (e : x t = 5) :
    t ^ 2 = 2 * 5 / 10 ∧ (2 * 5 / 10 : ℝ) = 1 ∧ t = 1 ∧ x 1 = 5 := by
  rw [h.kvadrat (by norm_num)] at e
  exact ⟨e, by norm_num, koren ht (by norm_num) (by rw [e]; norm_num), by rw [h.x_t]; norm_num⟩

example := k3 (zgled 10) 1 (by norm_num) (by norm_num)

/-- Kviz 4: napačno 15 · 10 = 150; čas je v/g = 1,5.
trditev: FIZ-OS-9/prosti-pad#k4-mnozenje
besedilo: »Hitrost si pomnožil z $g$. Iz $v = g\,t$ dobiš čas z deljenjem: $t = v/g$.« -/
theorem k4_mnozenje {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (hg : g ≠ 0) (t : ℝ) :
    t = v t / g ∧ (15 * 10 : ℝ) = 150 ∧ (15 * 10 : ℝ) ≠ 15 / 10 := by
  refine ⟨by rw [h.v_t]; field_simp, by norm_num, by norm_num⟩

example := k4_mnozenje (zgled 10) (by norm_num) 1.5

/-- Kviz 4: 10 : 15 ≈ 0,67 je g/v, ne v/g.
trditev: FIZ-OS-9/prosti-pad#k4-vrstni-red
besedilo: »Delil si v napačnem vrstnem redu ($10 : 15$). Čas je $t = v/g$, ne $g/v$.« -/
theorem k4_vrstni_red {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) (t : ℝ) (e : v t = 15) :
    |(10 / 15 : ℝ) - 0.67| < 0.005 ∧ t = v t / 10 ∧ t ≠ 10 / v t := by
  have ht : t = 15 / 10 := by rw [h.v_t] at e; linarith
  rw [e, ht]
  refine ⟨by rw [abs_lt]; norm_num, rfl, by norm_num⟩

example := k4_vrstni_red (zgled 10) 1.5 (by norm_num)

/-- Kviz 4: s polovico g bi dobil 3 s; polovica nastopa v poti, v hitrosti ne.
trditev: FIZ-OS-9/prosti-pad#k4-polovica
besedilo: »Uporabil si polovico $g$, kot pri poti. Faktor $\frac{1}{2}$ nastopa le v $h = \frac{1}{2}\,g\,t^2$, hitrost je $v = g\,t$.« -/
theorem k4_polovica {x v a : ℝ → ℝ} {m g : ℝ} (h : Pad x v a m g) (t : ℝ) :
    (15 / (1 / 2 * 10) : ℝ) = 3 ∧ (3 : ℝ) ≠ 15 / 10 ∧ x t = 1 / 2 * g * t ^ 2 ∧ v t = g * t :=
  ⟨by norm_num, by norm_num, h.x_t t, h.v_t t⟩

example := k4_polovica (zgled 10) 1.5

/-- Kviz 4: čas iz hitrosti ob tleh.
trditev: FIZ-OS-9/prosti-pad#k4
besedilo: »Iz $v = g\,t$ sledi $t = \dfrac{v}{g} = \dfrac{15}{10} = 1{,}5\,\mathrm{s}$.« -/
theorem k4 {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 10) (t : ℝ) (e : v t = 15) :
    t = v t / 10 ∧ t = 15 / 10 ∧ (15 / 10 : ℝ) = 1.5 := by
  have ht : t = 15 / 10 := by rw [h.v_t] at e; linarith
  exact ⟨by rw [e, ht], ht, by norm_num⟩

example := k4 (zgled 10) 1.5 (by norm_num)

/-- Kviz 5: 0,8 : 1,6 = 0,5; pravilno je t² = 2h/g, nato koren.
trditev: FIZ-OS-9/prosti-pad#k5-deljenje
besedilo: »Višino si delil z $g$ ($0{,}8 : 1{,}6$). Pravilno je $t^2 = \frac{2h}{g}$, nato še koren.« -/
theorem k5_deljenje {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 1.6) (t : ℝ) (ht : 0 ≤ t) (e : x t = 0.8) :
    (0.8 / 1.6 : ℝ) = 0.5 ∧ t ≠ 0.8 / 1.6 ∧ t ^ 2 = 2 * 0.8 / 1.6 ∧ t = √(2 * 0.8 / 1.6) := by
  rw [h.kvadrat (by norm_num)] at e
  refine ⟨by norm_num, ?_, e, by rw [← e, Real.sqrt_sq ht]⟩
  rintro rfl
  norm_num at e

example := k5_deljenje (zgled 1.6) 1 (by norm_num) (by norm_num)

/-- Kviz 5: brez polovice iz 0,8 = 1,6 t² dobiš t² = 0,5 in t ≈ 0,71, kar ni pravi čas.
trditev: FIZ-OS-9/prosti-pad#k5-polovica
besedilo: »Pozabil si faktor $\frac{1}{2}$: iz $0{,}8 = 1{,}6\,t^2$ dobiš $t^2 = 0{,}5\,\mathrm{s^2}$. Pravilno je $h = \frac{1}{2}\,g\,t^2$.« -/
theorem k5_polovica {x v a : ℝ → ℝ} {m : ℝ} (h : Pad x v a m 1.6) (t : ℝ) (ht : 0 ≤ t) (e : 0.8 = 1.6 * t ^ 2) :
    t ^ 2 = 0.5 ∧ |t - 0.71| < 0.005 ∧ x t ≠ 0.8 ∧ ∀ s, x s = 1 / 2 * 1.6 * s ^ 2 := by
  have e' : t ^ 2 = 0.5 := by linarith
  refine ⟨e', meja ht e' (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_, h.x_t⟩
  rw [h.x_t, e']; norm_num

example := k5_polovica (zgled 1.6) (√0.5) (Real.sqrt_nonneg _) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-- Kviz 5: čas padca na Luni je 1 s, na Zemlji (g = 9,8) okoli 0,4 s, pri g = 10 natanko 0,4 s.
trditev: FIZ-OS-9/prosti-pad#k5
besedilo: »$t^2 = \dfrac{2h}{g} = \dfrac{2 \cdot 0{,}8}{1{,}6} = 1\,\mathrm{s^2}$, torej $t = 1\,\mathrm{s}$. Na Zemlji bi ključ padal le okoli $0{,}4\,\mathrm{s}$.« -/
theorem k5 {x v a x' v' a' y w b : ℝ → ℝ} {m m' m₂ : ℝ} (h : Pad x v a m 1.6) (h' : Pad x' v' a' m' 9.8)
    (h₂ : Pad y w b m₂ 10) (t t' t₂ : ℝ) (ht : 0 ≤ t) (ht' : 0 ≤ t') (ht₂ : 0 ≤ t₂) (e : x t = 0.8) (e' : x' t' = 0.8)
    (e₂ : y t₂ = 0.8) :
    t ^ 2 = 2 * 0.8 / 1.6 ∧ (2 * 0.8 / 1.6 : ℝ) = 1 ∧ t = 1 ∧ |t' - 0.4| < 0.05 ∧ t₂ = 0.4 := by
  rw [h.kvadrat (by norm_num)] at e
  rw [h'.kvadrat (by norm_num)] at e'
  rw [h₂.kvadrat (by norm_num)] at e₂
  exact ⟨e, by norm_num, koren ht (by norm_num) (by rw [e]; norm_num),
    meja ht' e' (by norm_num) (by norm_num) (by norm_num) (by norm_num), koren ht₂ (by norm_num) (by rw [e₂]; norm_num)⟩

example := k5 (zgled 1.6) (zgled 9.8) (zgled 10) 1 (√(1.6 / 9.8)) 0.4 (by norm_num) (Real.sqrt_nonneg _) (by norm_num)
  (by norm_num) (by rw [Real.sq_sqrt (by norm_num)]; norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_OS_9.ProstiPad
