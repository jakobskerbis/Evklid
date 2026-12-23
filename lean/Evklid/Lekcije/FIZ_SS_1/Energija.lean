/-
vir: content/lessons/FIZ-SS-1/energija.md
sha256: 59493ef0eb63b22f32ba9058eb0e67ed4abd99dfa3b31f887a3cc140faa051da
Model: `Wk m v` = m·v²/2, `Wp m g h` = m·g·h, `Wpr k x` = k·x²/2. Da so to res opravljena dela, je izpeljano iz
2. Newtonovega zakona. Splošno gibanje je `Gibanje`: s(t) je lega vzdolž poti poljubne oblike, H(s) višina te točke, k
prožnostni koeficient vzmeti z ravnovesno lego c, D(t) druga sila vzdolž poti (trenje, upor); zakon gibanja je
m·a = −m·g·H′(s) − k·(s − c) + D (podlaga deluje pravokotno na gibanje in dela ne opravi). Mehanska energija je `Wm`. Delo
sile D je funkcija A z odvodom D·v (moč). V nalogah je ohranitev mehanske energije (dokazana kot `ohranitev`) predpostavka:
energija v stanju 1 = energija v stanju 2. Količine so realna števila v osnovnih enotah SI, enote so izpuščene;
`kmh x` je hitrost x km/h v m/s. g = 9,8. »≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: enakosti enot (1 J = 1 N·m = 1 kg·m²/s²), izmere slapov in drugi izmerjeni podatki, da se skupna energija
ohranja in da se zaradi trenja segrejejo sneg, zrak in voda (izkustveni zakon in opis), hitrost toče 9 m/s, zgodba o kapljici,
simulacija, risbe, postopek reševanja nalog.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.Energija

/-- Kinetična energija. -/
noncomputable def Wk (m v : ℝ) : ℝ := m * v ^ 2 / 2
/-- Potencialna energija na višini h nad ničelno ravnjo. -/
def Wp (m g h : ℝ) : ℝ := m * g * h
/-- Prožnostna energija vzmeti pri raztezku ali skrčku x. -/
noncomputable def Wpr (k x : ℝ) : ℝ := k * x ^ 2 / 2
/-- Hitrost x km/h v m/s. -/
noncomputable def kmh (x : ℝ) : ℝ := x * 1000 / 3600

/-- Gibanje vzdolž poti: v je odvod lege s, a odvod hitrosti, H′ odvod višine po legi, velja 2. Newtonov zakon. -/
structure Gibanje (s v a H H' D : ℝ → ℝ) (m g k c : ℝ) : Prop where
  hitrost : ∀ t, HasDerivAt s (v t) t
  pospesek : ∀ t, HasDerivAt v (a t) t
  visina : ∀ x, HasDerivAt H (H' x) x
  newton : ∀ t, m * a t = -(m * g * H' (s t)) - k * (s t - c) + D t

/-- Mehanska energija ob času t. -/
noncomputable def Wm (s v H : ℝ → ℝ) (m g k c t : ℝ) : ℝ := Wk m (v t) + Wp m g (H (s t)) + Wpr k (s t - c)

/-- Odvod mehanske energije je moč sile D.
pomozno -/
theorem Gibanje.odvod {s v a H H' D : ℝ → ℝ} {m g k c : ℝ} (h : Gibanje s v a H H' D m g k c) (t : ℝ) :
    HasDerivAt (Wm s v H m g k c) (D t * v t) t := by
  have h1 := (((h.pospesek t).pow 2).const_mul m).div_const 2
  have h2 := (((h.visina (s t)).comp t (h.hitrost t))).const_mul (m * g)
  have h3 := ((((h.hitrost t).sub_const c).pow 2).const_mul k).div_const 2
  refine ((h1.add h2).add h3).congr_deriv ?_
  push_cast
  linear_combination v t * h.newton t

/-- pomozno -/
theorem enak_odvod {f g f' : ℝ → ℝ} (hf : ∀ t, HasDerivAt f (f' t) t) (hg : ∀ t, HasDerivAt g (f' t) t) (p q : ℝ) :
    f q - f p = g q - g p := by
  have hd : ∀ t, HasDerivAt (fun x => f x - g x) 0 t := fun t => by
    have h := (hf t).sub (hg t)
    rw [sub_self] at h
    exact h
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) p q
  linarith

/-- Priča: navpično padanje mase 1 kg pri g = 10 z višine 20 in s stalno silo upora D navzgor.
pomozno -/
theorem prica (D : ℝ) : Gibanje (fun t => -(10 - D) * t ^ 2 / 2) (fun t => -(10 - D) * t) (fun _ => -(10 - D))
    (fun x => 20 + x) (fun _ => 1) (fun _ => D) 1 10 0 0 := by
  refine ⟨fun t => ?_, fun t => ?_, fun x => ?_, fun t => by ring⟩
  · exact (((hasDerivAt_pow 2 t).const_mul (-(10 - D))).div_const 2).congr_deriv (by push_cast; ring)
  · simpa using (hasDerivAt_id t).const_mul (-(10 - D))
  · simpa using (hasDerivAt_id x).const_add 20

/-- pomozno -/
theorem meja {v x b d : ℝ} (hv : 0 ≤ v) (h : v ^ 2 = x) (hb : 0 ≤ b - d) (hd : 0 < d) (h1 : (b - d) ^ 2 < x)
    (h2 : x < (b + d) ^ 2) : |v - b| < d := by
  rw [abs_lt]
  have h3 := lt_of_pow_lt_pow_left₀ 2 hv (by rw [h]; exact h1 : (b - d) ^ 2 < v ^ 2)
  have h4 := lt_of_pow_lt_pow_left₀ 2 (by linarith) (by rw [h]; exact h2 : v ^ 2 < (b + d) ^ 2)
  constructor <;> linarith

/-- Telo iz mirovanja pade ali zdrsne za h (m > 0): ohranitev je enakovredna v² = 2gh.
pomozno -/
theorem spust {m : ℝ} (hm : 0 < m) (g h₁ h₂ v : ℝ) :
    Wk m 0 + Wp m g h₁ = Wk m v + Wp m g h₂ ↔ v ^ 2 = 2 * g * (h₁ - h₂) := by
  unfold Wk Wp
  constructor
  · intro h
    have : m * (v ^ 2 - 2 * g * (h₁ - h₂)) = 0 := by linarith
    linarith [(mul_eq_zero.1 this).resolve_left hm.ne']
  · intro h; rw [h]; ring

/-! ## Zakaj se tega učimo -/

/-- Uvod: iz mirovanja (ob času t₁) brez trenja (D = 0, k = 0) po pobočju poljubne oblike H: hitrost je odvisna le od razlike
višin.
trditev: FIZ-SS-1/energija#oblika-pobocja
besedilo: »Če poznaš višino, s katere se spustijo sani, lahko izračunaš njihovo hitrost na dnu, ne da bi poznal obliko pobočja.« -/
theorem oblika_pobocja (s v a H H' : ℝ → ℝ) (m g t₁ t₂ : ℝ) (hm : 0 < m) (h : Gibanje s v a H H' (fun _ => 0) m g 0 0)
    (h0 : v t₁ = 0) : |v t₂| = √(2 * g * (H (s t₁) - H (s t₂))) := by
  have e := enak_odvod (f := Wm s v H m g 0 0) (g := fun _ => 0) (f' := fun _ => 0)
    (fun t => by simpa using h.odvod t) (fun t => hasDerivAt_const t 0) t₁ t₂
  rw [Wm, Wm, h0, Wpr, Wpr] at e
  rw [← (spust hm g (H (s t₁)) (H (s t₂)) (v t₂)).1 (by linarith), Real.sqrt_sq_eq_abs]

example := oblika_pobocja _ _ _ _ _ 1 10 0 1 (by norm_num) (prica 0) (by norm_num)

/-! ## Točka 2: kinetična energija -/

/-- 2. Stalna sila F = ma (2. Newtonov zakon) pospeši telo iz mirovanja; njeno delo na opravljeni poti je mv²/2.
trditev: FIZ-SS-1/energija#kineticna
besedilo: »$$W_k = \frac{mv^2}{2}$$« -/
theorem kineticna (x v : ℝ → ℝ) (m a F t : ℝ) (hx : ∀ u, HasDerivAt x (v u) u) (hv : ∀ u, HasDerivAt v a u)
    (h0 : v 0 = 0) (hF : F = m * a) : F * (x t - x 0) = Wk m (v t) ∧ Wk m (v t) = m * v t ^ 2 / 2 := by
  have e := enak_odvod (f := fun u => F * x u) (g := fun u => Wk m (v u)) (f' := fun u => F * v u)
    (fun u => (hx u).const_mul F)
    (fun u => (((hv u).pow 2).const_mul m |>.div_const 2).congr_deriv (by rw [hF]; push_cast; ring)) 0 t
  simp only [h0] at e
  refine ⟨?_, rfl⟩
  have : Wk m 0 = 0 := by simp [Wk]
  linarith

example := kineticna (fun u => 3 * u ^ 2 / 2) (fun u => 3 * u) 2 3 6 4
  (fun u => (((hasDerivAt_pow 2 u).const_mul 3).div_const 2).congr_deriv (by push_cast; ring))
  (fun u => by simpa using (hasDerivAt_id u).const_mul (3 : ℝ)) (by norm_num) (by norm_num)

/-- 2. Izpeljava: iz v² = 2as (a ≠ 0) je s = v²/(2a) in A = Fs = mv²/2; iz v₂² − v₁² = 2as je A = razlika energij.
trditev: FIZ-SS-1/energija#izpeljava
besedilo: »Iz enakomerno pospešenega gibanja poznaš $v^2 = 2as$, torej $s = \dfrac{v^2}{2a}$. Sila opravi delo $A = Fs = ma \cdot \dfrac{v^2}{2a} = \dfrac{mv^2}{2}$, in to delo telo nosi s seboj kot kinetično energijo. Če se telo že giblje s hitrostjo $v_1$, enak račun z $v_2^2 - v_1^2 = 2as$ da $A = W_{k2} - W_{k1}$: delo rezultante je enako spremembi kinetične energije.« -/
theorem izpeljava (m a F s v v₁ v₂ s' : ℝ) (ha : a ≠ 0) (hF : F = m * a) (h : v ^ 2 = 2 * a * s)
    (h' : v₂ ^ 2 - v₁ ^ 2 = 2 * a * s') : s = v ^ 2 / (2 * a) ∧ F * s = m * a * (v ^ 2 / (2 * a)) ∧
      m * a * (v ^ 2 / (2 * a)) = m * v ^ 2 / 2 ∧ F * s' = Wk m v₂ - Wk m v₁ := by
  have hs : s = v ^ 2 / (2 * a) := by rw [h]; field_simp
  refine ⟨hs, by rw [hF, ← hs], by field_simp, ?_⟩
  unfold Wk; rw [hF]; linear_combination (-m / 2) * h'

example := izpeljava 2 3 6 6 6 1 5 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 2. Dvojna hitrost, splošno c-kratna.
trditev: FIZ-SS-1/energija#dvojna-hitrost
besedilo: »Pri dvakrat večji hitrosti je kinetična energija štirikrat večja.« -/
theorem dvojna_hitrost (m v : ℝ) : Wk m (2 * v) = 4 * Wk m v ∧ ∀ c, Wk m (c * v) = c ^ 2 * Wk m v := by
  unfold Wk; exact ⟨by ring, fun c => by ring⟩

/-! ## Točka 3: potencialna energija -/

/-- 3. Enakomerno dviganje (a = 0) s silo F proti teži: 2. Newtonov zakon da F = mg, delo na višini h je mgh.
trditev: FIZ-SS-1/energija#potencialna
besedilo: »$$W_p = mgh$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem potencialna (F m g a h : ℝ) (ha : a = 0) (hN : F - m * g = m * a) : F * h = Wp m g h ∧ Wp m g h = m * g * h := by
  have : F = m * g := by rw [ha] at hN; linarith
  exact ⟨by rw [this, Wp], rfl⟩

example := potencialna 20 2 10 0 3 (by norm_num) (by norm_num)

/-- 3. Premik ničelne ravni za c ne spremeni razlike potencialnih energij.
trditev: FIZ-SS-1/energija#nicelna-raven
besedilo: »Ker štejejo le **spremembe** potencialne energije, je vseeno, kje je ničla« -/
theorem nicelna_raven (m g h₁ h₂ c : ℝ) : Wp m g (h₂ - c) - Wp m g (h₁ - c) = Wp m g h₂ - Wp m g h₁ := by
  unfold Wp; ring

/-- Premisli: ničla na vrhu ali na tleh; hitrost ob tleh je v obeh primerih ista (v² = 2gh).
trditev: FIZ-SS-1/energija#nicla-na-vrhu
besedilo: »Ne. Z ničlo na vrhu ima kamen na začetku $W_p = 0$, na tleh pa negativno $W_p = -mgh$. V obeh primerih se potencialna energija zmanjša za $mgh$, in ravno ta se pretvori v kinetično.« -/
theorem nicla_na_vrhu (m g h : ℝ) (hm : 0 < m) (hg : 0 < g) (hh : 0 < h) :
    Wp m g 0 = 0 ∧ Wp m g (-h) = -(m * g * h) ∧ Wp m g (-h) < 0 ∧ Wp m g 0 - Wp m g (-h) = m * g * h ∧
      Wp m g h - Wp m g 0 = m * g * h ∧
      ∀ v, (Wk m 0 + Wp m g 0 = Wk m v + Wp m g (-h) ↔ Wk m 0 + Wp m g h = Wk m v + Wp m g 0) := by
  have : 0 < m * g * h := by positivity
  refine ⟨by simp [Wp], by unfold Wp; ring, by unfold Wp; linarith, by unfold Wp; ring, by unfold Wp; ring, fun v => ?_⟩
  rw [spust hm, spust hm]; ring_nf

example := nicla_na_vrhu 2 9.8 5 (by norm_num) (by norm_num) (by norm_num)

/-! ## Točka 4: prožnostna energija -/

/-- 4. Delo sile ku pri raztezanju od 0 do x.
trditev: FIZ-SS-1/energija#proznostna
besedilo: »$$W_{pr} = \frac{kx^2}{2}$$« -/
theorem proznostna (k x : ℝ) : ∫ u in (0 : ℝ)..x, k * u = Wpr k x ∧ Wpr k x = k * x ^ 2 / 2 := by
  rw [intervalIntegral.integral_const_mul, integral_id]
  exact ⟨by unfold Wpr; ring, rfl⟩

/-- 4. Ploščina pod grafom F = ku je ploščina trikotnika z osnovnico x in višino kx.
trditev: FIZ-SS-1/energija#trikotnik
besedilo: »Sila vzmeti ni stalna: iz lekcije o prožnosti veš, da raste z raztezkom, $F = kx$. Delo je zato ploščina pod grafom sile, to pa je trikotnik z osnovnico $x$ in višino $kx$.« -/
theorem trikotnik (k x : ℝ) (hk : 0 < k) : StrictMono (fun u => k * u) ∧
    ∫ u in (0 : ℝ)..x, k * u = x * (k * x) / 2 := by
  refine ⟨fun a b h => by dsimp only; nlinarith, ?_⟩
  rw [(proznostna k x).1, Wpr]; ring

example := trikotnik 200 0.1 (by norm_num)

/-- 4. Vzmet 200 N/m, raztezek 0,10 m; dvakratni raztezek splošno.
trditev: FIZ-SS-1/energija#vzmet-200
besedilo: »Za vzmet s $k = 200\,\mathrm{N/m}$, raztegnjeno (ali stisnjeno) za $0{,}10\,\mathrm{m}$, je sila na koncu $20\,\mathrm{N}$ in ploščina $\dfrac{0{,}10 \cdot 20}{2} = 1{,}0\,\mathrm{J}$. Spet nastopa kvadrat: pri dvakrat večjem raztezku sta dvakrat daljša osnovnica in dvakrat višja višina, energija je štirikrat večja.« -/
theorem vzmet_200 : (200 : ℝ) * 0.1 = 20 ∧ (0.1 * 20 / 2 : ℝ) = 1 ∧ Wpr 200 0.1 = 1 ∧ Wpr 200 (-0.1) = 1 ∧
    ∀ k x : ℝ, (2 * x) * (k * (2 * x)) / 2 = 4 * (x * (k * x) / 2) ∧ k * (2 * x) = 2 * (k * x) ∧
      Wpr k (2 * x) = 4 * Wpr k x := by
  refine ⟨by norm_num, by norm_num, by norm_num [Wpr], by norm_num [Wpr], fun k x => ⟨by ring, by ring, ?_⟩⟩
  unfold Wpr; ring

/-! ## Točka 5: veja (0,10 kg z višine 20 m, g = 9,8) -/

/-- Tabela, 1. vrstica: veja na 20 m miruje.
trditev: FIZ-SS-1/energija#veja-20
besedilo: »| $20\,\mathrm{m}$ | $0$ | $19{,}6\,\mathrm{J}$ | $0$ |« -/
theorem veja_20 : Wp 0.1 9.8 20 = 19.6 ∧ Wk 0.1 0 = 0 := by norm_num [Wp, Wk]

/-- Tabela, 2. vrstica: hitrost na 15 m iz ohranitve energije.
trditev: FIZ-SS-1/energija#veja-15
besedilo: »| $15\,\mathrm{m}$ | $9{,}9\,\mathrm{m/s}$ | $14{,}7\,\mathrm{J}$ | $4{,}9\,\mathrm{J}$ |« -/
theorem veja_15 (v : ℝ) (hv : 0 ≤ v) (h : Wk 0.1 0 + Wp 0.1 9.8 20 = Wk 0.1 v + Wp 0.1 9.8 15) :
    |v - 9.9| < 0.05 ∧ Wp 0.1 9.8 15 = 14.7 ∧ Wk 0.1 v = 4.9 := by
  have e := (spust (by norm_num) _ _ _ _).1 h
  refine ⟨meja hv e (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [Wp], ?_⟩
  rw [Wk, e]; norm_num

example := veja_15 (√98) (by positivity) ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))

/-- Tabela, 3. vrstica: hitrost na 5 m.
trditev: FIZ-SS-1/energija#veja-5
besedilo: »| $5\,\mathrm{m}$ | $17{,}1\,\mathrm{m/s}$ | $4{,}9\,\mathrm{J}$ | $14{,}7\,\mathrm{J}$ |« -/
theorem veja_5 (v : ℝ) (hv : 0 ≤ v) (h : Wk 0.1 0 + Wp 0.1 9.8 20 = Wk 0.1 v + Wp 0.1 9.8 5) :
    |v - 17.1| < 0.05 ∧ Wp 0.1 9.8 5 = 4.9 ∧ Wk 0.1 v = 14.7 := by
  have e := (spust (by norm_num) _ _ _ _).1 h
  refine ⟨meja hv e (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [Wp], ?_⟩
  rw [Wk, e]; norm_num

example := veja_5 (√294) (by positivity) ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))

/-- Tabela, 4. vrstica: hitrost tik nad tlemi.
trditev: FIZ-SS-1/energija#veja-0
besedilo: »| $0$ | $19{,}8\,\mathrm{m/s}$ | $0$ | $19{,}6\,\mathrm{J}$ |« -/
theorem veja_0 (v : ℝ) (hv : 0 ≤ v) (h : Wk 0.1 0 + Wp 0.1 9.8 20 = Wk 0.1 v + Wp 0.1 9.8 0) :
    |v - 19.8| < 0.05 ∧ Wp 0.1 9.8 0 = 0 ∧ Wk 0.1 v = 19.6 := by
  have e := (spust (by norm_num) _ _ _ _).1 h
  refine ⟨meja hv e (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [Wp], ?_⟩
  rw [Wk, e]; norm_num

example := veja_0 (√392) (by positivity) ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))

/-- 5. Vsote v vrsticah tabele (z vrednostmi iz tabele); med poljubnima stanjema z isto vsoto je izguba Wₚ enaka pridobitvi Wₖ.
trditev: FIZ-SS-1/energija#vsota-veja
besedilo: »Vsota je vedno $19{,}6\,\mathrm{J}$. Kolikor potencialne energije veja izgubi, toliko kinetične pridobi.« -/
theorem vsota_veja : (19.6 + 0 : ℝ) = 19.6 ∧ (14.7 + 4.9 : ℝ) = 19.6 ∧ (4.9 + 14.7 : ℝ) = 19.6 ∧ (0 + 19.6 : ℝ) = 19.6 ∧
    ∀ h₁ h₂ v₁ v₂ : ℝ, Wk 0.1 v₁ + Wp 0.1 9.8 h₁ = 19.6 → Wk 0.1 v₂ + Wp 0.1 9.8 h₂ = 19.6 →
      Wp 0.1 9.8 h₁ - Wp 0.1 9.8 h₂ = Wk 0.1 v₂ - Wk 0.1 v₁ :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun h₁ h₂ v₁ v₂ a b => by linarith⟩

example := vsota_veja.2.2.2.2 20 0 0 (√392) (by norm_num [Wk, Wp])
  (by rw [Wk, Real.sq_sqrt (by norm_num)]; norm_num [Wp])

/-- Premisli: enaki energiji natanko na 10 m, vsaka 9,8 J.
trditev: FIZ-SS-1/energija#polovica
besedilo: »Na $10\,\mathrm{m}$, na polovici višine. Tam mora imeti vsaka polovico vsote, $9{,}8\,\mathrm{J}$. Ker je $W_p = mgh$ sorazmerna z višino, ima polovico začetne vrednosti na polovici začetne višine.« -/
theorem polovica (v h : ℝ) (hE : Wk 0.1 0 + Wp 0.1 9.8 20 = Wk 0.1 v + Wp 0.1 9.8 h) :
    (Wk 0.1 v = Wp 0.1 9.8 h ↔ h = 10) ∧ Wp 0.1 9.8 10 = 9.8 ∧ (10 : ℝ) = 20 / 2 ∧
      ∀ m g h₀ : ℝ, Wp m g (h₀ / 2) = Wp m g h₀ / 2 := by
  refine ⟨?_, by norm_num [Wp], by norm_num, fun m g h₀ => by unfold Wp; ring⟩
  unfold Wk Wp at *
  constructor <;> intro e
  · linarith
  · subst e; linarith

example := polovica (√196) 10 ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))

/-- 5. Graf: na 15 m so energije 14,7 in 4,9 J; vsota je na vsaki višini 19,6 J.
trditev: FIZ-SS-1/energija#graf-veja
besedilo: »Opazi, da se točka $W_k$ dvigne natanko toliko, kolikor se točka $W_p$ spusti, vsota pa ostane na črtkani črti pri $19{,}6\,\mathrm{J}$.« -/
theorem graf_veja (h₁ h₂ v₁ v₂ : ℝ) (a : Wk 0.1 0 + Wp 0.1 9.8 20 = Wk 0.1 v₁ + Wp 0.1 9.8 h₁)
    (b : Wk 0.1 0 + Wp 0.1 9.8 20 = Wk 0.1 v₂ + Wp 0.1 9.8 h₂) :
    Wk 0.1 v₂ - Wk 0.1 v₁ = Wp 0.1 9.8 h₁ - Wp 0.1 9.8 h₂ ∧ Wk 0.1 v₁ + Wp 0.1 9.8 h₁ = 19.6 := by
  rw [veja_20.1, veja_20.2] at a b
  exact ⟨by linarith, by linarith⟩

example := graf_veja 20 0 0 (√392) rfl ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))

/-! ## Točki 6 in 7: ohranitev -/

/-- 6. Padanje v težnem polju (v′ = −g, D = 0): prirastek Wₖ je delo teže mg(h₁ − h₂) = Wₚ₁ − Wₚ₂, vsota je v obeh trenutkih
enaka.
trditev: FIZ-SS-1/energija#zakaj-stalna
besedilo: »Ko telo pade z višine $h_1$ na $h_2$, teža opravi delo $mg(h_1 - h_2)$, saj kaže v smeri premika. Po točki 2 se za toliko poveča kinetična energija: $W_{k2} - W_{k1} = mgh_1 - mgh_2 = W_{p1} - W_{p2}$. Kolikor $W_k$ pridobi, toliko $W_p$ izgubi; preuredimo in dobimo $W_{k1} + W_{p1} = W_{k2} + W_{p2}$.« -/
theorem zakaj_stalna (y v : ℝ → ℝ) (m g t₁ t₂ : ℝ) (hy : ∀ t, HasDerivAt y (v t) t) (hv : ∀ t, HasDerivAt v (-g) t) :
    Wk m (v t₂) - Wk m (v t₁) = m * g * (y t₁ - y t₂) ∧ Wk m (v t₂) - Wk m (v t₁) = Wp m g (y t₁) - Wp m g (y t₂) ∧
      Wk m (v t₁) + Wp m g (y t₁) = Wk m (v t₂) + Wp m g (y t₂) := by
  have e := enak_odvod (f := fun t => Wk m (v t)) (g := fun t => -(m * g) * y t) (f' := fun t => -(m * g) * v t)
    (fun u => (((hv u).pow 2).const_mul m |>.div_const 2).congr_deriv (by push_cast; ring))
    (fun u => (hy u).const_mul _) t₁ t₂
  unfold Wp
  exact ⟨by linarith, by linarith, by linarith⟩

example := zakaj_stalna (fun t => -10 * t ^ 2 / 2) (fun t => -10 * t) 1 10 0 1
  (fun t => (((hasDerivAt_pow 2 t).const_mul (-10)).div_const 2).congr_deriv (by push_cast; ring))
  (fun t => by simpa using (hasDerivAt_id t).const_mul (-10 : ℝ))

/-- 6. Brez trenja in upora (D = 0) je mehanska energija konstanta: teža, vzmet, pot poljubne oblike.
trditev: FIZ-SS-1/energija#ohranitev
besedilo: »$$W_k + W_p + W_{pr} = \text{konst.}$$« -/
theorem ohranitev (s v a H H' : ℝ → ℝ) (m g k c : ℝ) (h : Gibanje s v a H H' (fun _ => 0) m g k c) :
    ∃ W, ∀ t, Wk m (v t) + Wp m g (H (s t)) + Wpr k (s t - c) = W := by
  refine ⟨Wm s v H m g k c 0, fun t => ?_⟩
  have e := enak_odvod (f := Wm s v H m g k c) (g := fun _ => 0) (f' := fun _ => 0)
    (fun t => by simpa using h.odvod t) (fun t => hasDerivAt_const t 0) 0 t
  rw [Wm] at e; linarith

example := ohranitev _ _ _ _ _ 1 10 0 0 (prica 0)

/-- 6. Enačba za začetno in končno stanje (poljubna trenutka t₁ in t₂).
trditev: FIZ-SS-1/energija#dve-stanji
besedilo: »$$W_{k1} + W_{p1} + W_{pr1} = W_{k2} + W_{p2} + W_{pr2}$$« -/
theorem dve_stanji (s v a H H' : ℝ → ℝ) (m g k c t₁ t₂ : ℝ) (h : Gibanje s v a H H' (fun _ => 0) m g k c) :
    Wk m (v t₁) + Wp m g (H (s t₁)) + Wpr k (s t₁ - c) = Wk m (v t₂) + Wp m g (H (s t₂)) + Wpr k (s t₂ - c) := by
  obtain ⟨W, hW⟩ := ohranitev s v a H H' m g k c h
  rw [hW, hW]

example := dve_stanji _ _ _ _ _ 1 10 0 0 0 1 (prica 0)

/-- 7. Druga sila D (trenje, upor) opravi delo A (odvod dela je moč D·v); to je sprememba mehanske energije.
trditev: FIZ-SS-1/energija#delo-trenja
besedilo: »$$A_{tr} = W_2 - W_1$$« -/
theorem delo_trenja (s v a H H' D A : ℝ → ℝ) (m g k c t₁ t₂ : ℝ) (h : Gibanje s v a H H' D m g k c)
    (hA : ∀ t, HasDerivAt A (D t * v t) t) :
    A t₂ - A t₁ = Wm s v H m g k c t₂ - Wm s v H m g k c t₁ := enak_odvod hA h.odvod t₁ t₂

/-- pomozno -/
theorem prica_delo (t : ℝ) : HasDerivAt (fun t : ℝ => -12 * t ^ 2) ((fun _ => 4) t * (fun t : ℝ => -(10 - 4) * t) t) t :=
  ((hasDerivAt_pow 2 t).const_mul (-12)).congr_deriv (by push_cast; ring)

example := delo_trenja _ _ _ _ _ _ _ 1 10 0 0 0 1 (prica 4) prica_delo

/-- 7. Dokler trenje ali upor D nasprotuje gibanju (D·v < 0), mehanska energija strogo pada.
trditev: FIZ-SS-1/energija#trenje-zmanjsuje
besedilo: »Če deluje trenje ali zračni upor, se mehanska energija zmanjšuje.« -/
theorem trenje_zmanjsuje (s v a H H' D : ℝ → ℝ) (m g k c t₁ t₂ : ℝ) (h : Gibanje s v a H H' D m g k c)
    (hn : ∀ t ∈ Set.Ioo t₁ t₂, D t * v t < 0) : StrictAntiOn (Wm s v H m g k c) (Set.Icc t₁ t₂) :=
  strictAntiOn_of_deriv_neg (convex_Icc _ _) (fun t _ => (h.odvod t).continuousAt.continuousWithinAt)
    (fun t ht => by rw [interior_Icc] at ht; rw [(h.odvod t).deriv]; exact hn t ht)

example := trenje_zmanjsuje _ _ _ _ _ _ 1 10 0 0 0 1 (prica 4) (fun t ht => by have := ht.1; linarith)

/-- 7. Sani: 40 kg, 10 m, na dnu 8 m/s; brez trenja 14 m/s.
trditev: FIZ-SS-1/energija#sani
besedilo: »Na vrhu mirujejo, $W_1 = 40 \cdot 9{,}8 \cdot 10 = 3920\,\mathrm{J}$, na dnu $W_2 = \dfrac{40 \cdot 8{,}0^2}{2} = 1280\,\mathrm{J}$. Trenje je opravilo delo $A_{tr} = 1280\,\mathrm{J} - 3920\,\mathrm{J} = -2640\,\mathrm{J}$; negativno je, ker sila trenja nasprotuje gibanju. Brez trenja bi sani imele $14\,\mathrm{m/s}$.« -/
theorem sani : Wk 40 0 + Wp 40 9.8 10 = 40 * 9.8 * 10 ∧ (40 * 9.8 * 10 : ℝ) = 3920 ∧ Wk 40 8 + Wp 40 9.8 0 = 1280 ∧
    (1280 - 3920 : ℝ) = -2640 ∧ (-2640 : ℝ) < 0 ∧
    ∀ v, 0 ≤ v → (Wk 40 0 + Wp 40 9.8 10 = Wk 40 v + Wp 40 9.8 0 ↔ v = 14) := by
  refine ⟨by norm_num [Wk, Wp], by norm_num, by norm_num [Wk, Wp], by norm_num, by norm_num, fun v hv => ?_⟩
  rw [spust (by norm_num)]
  constructor
  · intro h; nlinarith
  · rintro rfl; norm_num

example := sani.2.2.2.2.2 14 (by norm_num)

/-! ## Primer 1: avtomobil -/

/-- Primer 1, obrazec s hitrostjo v km/h, deljeno s 3,6.
trditev: FIZ-SS-1/energija#p1-obrazec
besedilo: »$W_k = \dfrac{mv^2}{2}$ (hitrost mora biti v $\mathrm{m/s}$: $\mathrm{km/h}$ delimo s $3{,}6$)« -/
theorem p1_obrazec (m u : ℝ) : kmh u = u / 3.6 ∧ Wk m (kmh u) = m * (u / 3.6) ^ 2 / 2 := by
  have : kmh u = u / 3.6 := by rw [kmh]; ring
  exact ⟨this, by rw [this, Wk]⟩

/-- Primer 1, 1. korak.
trditev: FIZ-SS-1/energija#p1-1
besedilo: »$72\,\mathrm{km/h} = 72 : 3{,}6 = 20\,\mathrm{m/s}$« -/
theorem p1_1 : kmh 72 = 72 / 3.6 ∧ (72 / 3.6 : ℝ) = 20 := by norm_num [kmh]

/-- Primer 1, 2. korak.
trditev: FIZ-SS-1/energija#p1-2
besedilo: »**Vstavimo:** $W_k = \dfrac{mv^2}{2} = \dfrac{1000 \cdot 20^2}{2} = \dfrac{1000 \cdot 400}{2} = 200\,000\,\mathrm{J} = 200\,\mathrm{kJ}$.« -/
theorem p1_2 : Wk 1000 (kmh 72) = 1000 * 20 ^ 2 / 2 ∧ (1000 * 20 ^ 2 / 2 : ℝ) = 1000 * 400 / 2 ∧
    (1000 * 400 / 2 : ℝ) = 200000 ∧ (200000 : ℝ) = 200 * 1000 := by norm_num [kmh, Wk]

/-- Primer 1, 3. korak.
trditev: FIZ-SS-1/energija#p1-3
besedilo: »**Dvojna hitrost:** $v = 40\,\mathrm{m/s}$, $W_k = \dfrac{1000 \cdot 1600}{2} = 800\,000\,\mathrm{J} = 800\,\mathrm{kJ}$.« -/
theorem p1_3 : 2 * kmh 72 = 40 ∧ Wk 1000 (2 * kmh 72) = 1000 * 1600 / 2 ∧ (1000 * 1600 / 2 : ℝ) = 800000 ∧
    (800000 : ℝ) = 800 * 1000 := by norm_num [kmh, Wk]

/-- Primer 1, 4. korak.
trditev: FIZ-SS-1/energija#p1-4
besedilo: »$800 : 200 = 4$, torej je energija res štirikrat večja.« -/
theorem p1_4 : (800 / 200 : ℝ) = 4 ∧ Wk 1000 (2 * kmh 72) = 4 * Wk 1000 (kmh 72) := by norm_num [kmh, Wk]

/-! ## Primer 2: kamen -/

/-- Primer 2, obrazec: ohranitev pri padcu iz mirovanja do tal.
trditev: FIZ-SS-1/energija#p2-obrazec
besedilo: »Ohranitev mehanske energije: $W_{p1} = W_{k2}$, torej $mgh = \dfrac{mv^2}{2}$« -/
theorem p2_obrazec (m g h v : ℝ) (hE : Wk m 0 + Wp m g h = Wk m v + Wp m g 0) :
    Wp m g h = Wk m v ∧ m * g * h = m * v ^ 2 / 2 := by
  unfold Wk Wp at *; exact ⟨by linarith, by linarith⟩

example := p2_obrazec 2 10 5 10 (by norm_num [Wk, Wp])

/-- Primer 2, 2. korak.
trditev: FIZ-SS-1/energija#p2-2
besedilo: »**Energija v stanju 1:** $W_{k1} = 0$ (miruje), $W_{p1} = mgh$.« -/
theorem p2_2 (m g h : ℝ) : Wk m 0 = 0 ∧ Wp m g h = m * g * h := ⟨by simp [Wk], rfl⟩

/-- Primer 2, 3. korak.
trditev: FIZ-SS-1/energija#p2-3
besedilo: »**Energija v stanju 2:** $W_{p2} = 0$ (višina je $0$), $W_{k2} = \dfrac{mv^2}{2}$.« -/
theorem p2_3 (m g v : ℝ) : Wp m g 0 = 0 ∧ Wk m v = m * v ^ 2 / 2 := ⟨by simp [Wp], rfl⟩

/-- Primer 2, 4. korak: ohranitev je za vsako maso m > 0 enakovredna isti enačbi brez mase.
trditev: FIZ-SS-1/energija#p2-4
besedilo: »**Ohranitev:** $mgh = \dfrac{mv^2}{2}$. Maso lahko krajšamo, zato hitrost ni odvisna od mase kamna.« -/
theorem p2_4 (m g h v : ℝ) (hm : 0 < m) : (Wk m 0 + Wp m g h = Wk m v + Wp m g 0 ↔ m * g * h = m * v ^ 2 / 2) ∧
    (m * g * h = m * v ^ 2 / 2 ↔ g * h = v ^ 2 / 2) := by
  refine ⟨by unfold Wk Wp; constructor <;> intro <;> linarith, ⟨fun e => ?_, fun e => by linear_combination m * e⟩⟩
  exact mul_left_cancel₀ hm.ne' (by linarith)

example := p2_4 2 10 5 10 (by norm_num)

/-- Primer 2, 5. korak: hitrost kamna mase m pri padcu za 5 m.
trditev: FIZ-SS-1/energija#p2-5
besedilo: »**Izrazimo hitrost:** $v^2 = 2gh = 2 \cdot 9{,}8 \cdot 5{,}0 = 98\,\mathrm{m^2/s^2}$, torej $v = \sqrt{98} \approx 9{,}9\,\mathrm{m/s}$.« -/
theorem p2_5 (m v : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (hE : Wk m 0 + Wp m 9.8 5 = Wk m v + Wp m 9.8 0) :
    v ^ 2 = 2 * 9.8 * 5 ∧ (2 * 9.8 * 5 : ℝ) = 98 ∧ v = √98 ∧ |v - 9.9| < 0.05 := by
  have e := (spust hm _ _ _ _).1 hE
  have e' : v ^ 2 = 98 := by rw [e]; norm_num
  exact ⟨by rw [e]; norm_num, by norm_num, by rw [← e', Real.sqrt_sq hv],
    meja hv e' (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := p2_5 3 (√98) (by norm_num) (by positivity)
  ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))

/-- Primer 2, 6. korak: veja (0,10 kg, z 20 na 15 m) in kamen mase m (s 5 m do tal) imata enako hitrost.
trditev: FIZ-SS-1/energija#p2-6
besedilo: »tudi veja je od $20$ do $15\,\mathrm{m}$ padla $5\,\mathrm{m}$ in imela $9{,}9\,\mathrm{m/s}$. Mase kamna ne poznamo in je ne potrebujemo; hitrost je enaka kot pri veji z maso $0{,}10\,\mathrm{kg}$: masa res ne vpliva.« -/
theorem p2_6 (m v w : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (hw : 0 ≤ w) (hE : Wk m 0 + Wp m 9.8 5 = Wk m v + Wp m 9.8 0)
    (hW : Wk 0.1 0 + Wp 0.1 9.8 20 = Wk 0.1 w + Wp 0.1 9.8 15) : (20 - 15 : ℝ) = 5 ∧ |w - 9.9| < 0.05 ∧ v = w := by
  have e := (spust hm _ _ _ _).1 hE
  have f := (spust (by norm_num) _ _ _ _).1 hW
  exact ⟨by norm_num, (veja_15 w hw hW).1, (sq_eq_sq₀ hv hw).1 (by rw [e, f]; norm_num)⟩

example := p2_6 3 (√98) (√98) (by norm_num) (by positivity) (by positivity)
  ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))
  ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))

/-! ## Primer 3: vzmet -/

/-- Primer 3, obrazci: (a) od stisnjene vzmeti do odhoda, (b) od vznožja do najvišje točke (v = 0).
trditev: FIZ-SS-1/energija#p3-obrazec
besedilo: »Ohranitev mehanske energije: $W_{pr} = \dfrac{kx^2}{2}$, $\dfrac{kx^2}{2} = \dfrac{mv^2}{2}$ (a) in $\dfrac{mv^2}{2} = mgh$ (b)« -/
theorem p3_obrazec (k x m v g h : ℝ) (hA : Wk m 0 + Wpr k x = Wk m v + Wpr k 0)
    (hB : Wk m v + Wp m g 0 = Wk m 0 + Wp m g h) : Wpr k x = k * x ^ 2 / 2 ∧ k * x ^ 2 / 2 = m * v ^ 2 / 2 ∧
      m * v ^ 2 / 2 = m * g * h := by
  unfold Wk Wp Wpr at *; exact ⟨rfl, by linarith, by linarith⟩

example := p3_obrazec 4 1 1 2 10 0.2 (by norm_num [Wk, Wpr]) (by norm_num [Wk, Wp])

/-- Primer 3, 1. korak.
trditev: FIZ-SS-1/energija#p3-1
besedilo: »**Začetna energija (stisnjena vzmet):** $W_{pr} = \dfrac{kx^2}{2} = \dfrac{200 \cdot 0{,}10^2}{2} = \dfrac{200 \cdot 0{,}01}{2} = 1{,}0\,\mathrm{J}$.« -/
theorem p3_1 : Wpr 200 0.1 = 200 * 0.1 ^ 2 / 2 ∧ (200 * 0.1 ^ 2 / 2 : ℝ) = 200 * 0.01 / 2 ∧ (200 * 0.01 / 2 : ℝ) = 1 :=
  ⟨rfl, by norm_num, by norm_num⟩

/-- Primer 3, 2. korak.
trditev: FIZ-SS-1/energija#p3-2
besedilo: »**a) Vsa prožnostna energija se pretvori v kinetično:** $\dfrac{mv^2}{2} = 1{,}0\,\mathrm{J}$.« -/
theorem p3_2 (v : ℝ) (hA : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v + Wpr 200 0) : 0.05 * v ^ 2 / 2 = 1 := by
  unfold Wk Wpr at hA; linarith

/-- pomozno -/
theorem p3_prica : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 (√40) + Wpr 200 0 := by
  rw [Wk, Wk, Real.sq_sqrt (by norm_num)]; norm_num [Wpr]

example := p3_2 (√40) p3_prica

/-- Primer 3, 3. korak.
trditev: FIZ-SS-1/energija#p3-3
besedilo: »$v^2 = \dfrac{2 \cdot 1{,}0}{0{,}050} = 40\,\mathrm{m^2/s^2}$, zato $v = \sqrt{40} \approx 6{,}3\,\mathrm{m/s}$.« -/
theorem p3_3 (v : ℝ) (hv : 0 ≤ v) (hA : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v + Wpr 200 0) :
    v ^ 2 = 2 * 1 / 0.05 ∧ (2 * 1 / 0.05 : ℝ) = 40 ∧ v = √40 ∧ |v - 6.3| < 0.05 := by
  have e : v ^ 2 = 40 := by linarith [p3_2 v hA]
  exact ⟨by rw [e]; norm_num, by norm_num, by rw [← e, Real.sqrt_sq hv],
    meja hv e (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := p3_3 (√40) (by positivity) p3_prica

/-- Primer 3, 4. korak: iz obeh ohranitev.
trditev: FIZ-SS-1/energija#p3-4
besedilo: »**b) Na vrhu se telo za trenutek ustavi,** vsa kinetična energija je postala potencialna: $mgh = 1{,}0\,\mathrm{J}$.« -/
theorem p3_4 (v h : ℝ) (hA : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v + Wpr 200 0)
    (hB : Wk 0.05 v + Wp 0.05 9.8 0 = Wk 0.05 0 + Wp 0.05 9.8 h) : 0.05 * 9.8 * h = 1 := by
  unfold Wk Wp Wpr at *; linarith

/-- pomozno -/
theorem p3_prica' : Wk 0.05 (√40) + Wp 0.05 9.8 0 = Wk 0.05 0 + Wp 0.05 9.8 (1 / 0.49) := by
  rw [Wk, Real.sq_sqrt (by norm_num)]; norm_num [Wk, Wp]

example := p3_4 (√40) (1 / 0.49) p3_prica p3_prica'

/-- Primer 3, 5. korak.
trditev: FIZ-SS-1/energija#p3-5
besedilo: »$h = \dfrac{1{,}0}{0{,}050 \cdot 9{,}8} = \dfrac{1{,}0}{0{,}49} \approx 2{,}0\,\mathrm{m}$.« -/
theorem p3_5 (v h : ℝ) (hA : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v + Wpr 200 0)
    (hB : Wk 0.05 v + Wp 0.05 9.8 0 = Wk 0.05 0 + Wp 0.05 9.8 h) :
    h = 1 / (0.05 * 9.8) ∧ (1 / (0.05 * 9.8) : ℝ) = 1 / 0.49 ∧ |h - 2| < 0.05 := by
  have e : h = 1 / (0.05 * 9.8) := by rw [eq_div_iff (by norm_num)]; linarith [p3_4 v h hA hB]
  exact ⟨e, by norm_num, by rw [e, abs_lt]; norm_num⟩

example := p3_5 (√40) (1 / 0.49) p3_prica p3_prica'

/-- Primer 3, 6. korak: skupna energija v začetnem stanju, po odhodu in na vrhu.
trditev: FIZ-SS-1/energija#p3-6
besedilo: »skupna energija ves čas $1{,}0\,\mathrm{J}$, spremenila se je le njena oblika: prožnostna, kinetična, potencialna.« -/
theorem p3_6 (v h : ℝ) (hA : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v + Wpr 200 0)
    (hB : Wk 0.05 v + Wp 0.05 9.8 0 = Wk 0.05 0 + Wp 0.05 9.8 h) :
    Wpr 200 0.1 = 1 ∧ Wk 0.05 v = 1 ∧ Wp 0.05 9.8 h = 1 :=
  ⟨by norm_num [Wpr], p3_2 v hA, p3_4 v h hA hB⟩

example := p3_6 (√40) (1 / 0.49) p3_prica p3_prica'

/-! ## Primer 4: Peričnik -/

/-- Primer 4, obrazec (m > 0, v ≥ 0).
trditev: FIZ-SS-1/energija#p4-obrazec
besedilo: »$mgh = \dfrac{mv^2}{2}$, torej $v = \sqrt{2gh}$« -/
theorem p4_obrazec (m g h v : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (e : m * g * h = m * v ^ 2 / 2) : v = √(2 * g * h) := by
  have : v ^ 2 = 2 * g * h := by
    have := ((p2_4 m g h v hm).2).1 e
    linarith
  rw [← this, Real.sqrt_sq hv]

example := p4_obrazec 2 10 5 10 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 1. korak: za vsako kapljo (vsako maso m > 0) velja ista enačba v² = 2gh.
trditev: FIZ-SS-1/energija#p4-1
besedilo: »potencialna energija vode na vrhu se do dna pretvori v kinetično; masa se pokrajša, zato velja za vsako kapljo enako.« -/
theorem p4_1 (g h v : ℝ) (m : ℝ) (hm : 0 < m) :
    (Wk m 0 + Wp m g h = Wk m v + Wp m g 0 ↔ Wp m g h = Wk m v) ∧ (Wp m g h = Wk m v ↔ v ^ 2 = 2 * g * h) := by
  have e := spust hm g h 0 v
  rw [sub_zero] at e
  have f : Wk m 0 + Wp m g h = Wk m v + Wp m g 0 ↔ Wp m g h = Wk m v := by
    rw [(p2_2 m g h).1, (p2_3 m g v).1, zero_add, add_zero]
  exact ⟨f, by rw [← f, e]⟩

example := p4_1 10 5 10 2 (by norm_num)

/-- Primer 4, 2. korak: zgornji slap, 15 m.
trditev: FIZ-SS-1/energija#p4-2
besedilo: »**Zgornji slap:** $v_2^2 = 2gh_2 = 2 \cdot 9{,}8 \cdot 15 = 294\,\mathrm{m^2/s^2}$, zato $v_2 = \sqrt{294} \approx 17{,}1\,\mathrm{m/s}$.« -/
theorem p4_2 (m v : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (hE : Wk m 0 + Wp m 9.8 15 = Wk m v + Wp m 9.8 0) :
    v ^ 2 = 2 * 9.8 * 15 ∧ (2 * 9.8 * 15 : ℝ) = 294 ∧ v = √294 ∧ |v - 17.1| < 0.05 := by
  have e := (spust hm _ _ _ _).1 hE
  have e' : v ^ 2 = 294 := by rw [e]; norm_num
  exact ⟨by rw [e]; norm_num, by norm_num, by rw [← e', Real.sqrt_sq hv],
    meja hv e' (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := p4_2 1 (√294) (by norm_num) (by positivity)
  ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))

/-- Primer 4, 3. korak: spodnji slap, 49 m.
trditev: FIZ-SS-1/energija#p4-3
besedilo: »**Spodnji slap:** $v_1^2 = 2gh_1 = 2 \cdot 9{,}8 \cdot 49 = 960{,}4\,\mathrm{m^2/s^2}$.« -/
theorem p4_3 (m v : ℝ) (hm : 0 < m) (hE : Wk m 0 + Wp m 9.8 49 = Wk m v + Wp m 9.8 0) :
    v ^ 2 = 2 * 9.8 * 49 ∧ (2 * 9.8 * 49 : ℝ) = 960.4 := by
  have e := (spust hm _ _ _ _).1 hE
  exact ⟨by rw [e]; norm_num, by norm_num⟩

example := p4_3 1 (√960.4) (by norm_num) ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))

/-- Primer 4, odgovor: v₁ na dnu spodnjega in v₂ na dnu zgornjega slapa; razmerje hitrosti ≈ 1,8, razmerje energij enake mase
in višin ≈ 3,3.
trditev: FIZ-SS-1/energija#p4-4
besedilo: »$v_1 = \sqrt{960{,}4} \approx 31{,}0\,\mathrm{m/s}$. Razmerje $31{,}0 : 17{,}1 \approx 1{,}8$: voda ni trikrat hitrejša, ampak le približno $1{,}8$-krat. Približno $3{,}3$-krat večja sta višina in **energija** vsakega kilograma vode, hitrost pa raste s korenom višine ($\sqrt{3{,}3} \approx 1{,}8$). Nika se moti.« -/
theorem p4_4 (v₁ v₂ : ℝ) (h₁ : v₁ = √(2 * 9.8 * 49)) (h₂ : v₂ = √(2 * 9.8 * 15)) :
    v₁ = √960.4 ∧ |v₁ - 31.0| < 0.05 ∧ |(31.0 / 17.1 : ℝ) - 1.8| < 0.05 ∧ |v₁ / v₂ - 1.8| < 0.05 ∧ v₁ / v₂ ≠ 3 ∧
      |(49 / 15 : ℝ) - 3.3| < 0.05 ∧ (∀ m g : ℝ, m ≠ 0 → g ≠ 0 → Wp m g 49 / Wp m g 15 = 49 / 15) ∧
      v₁ / v₂ = √(49 / 15) ∧ |√3.3 - 1.8| < 0.05 := by
  have r : v₁ / v₂ = √(49 / 15) := by rw [h₁, h₂, ← Real.sqrt_div' _ (by norm_num)]; norm_num
  have r' : |v₁ / v₂ - 1.8| < 0.05 := by
    rw [r]; exact meja (by positivity) (Real.sq_sqrt (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [h₁]; norm_num, ?_, by rw [abs_lt]; norm_num, r', fun e => ?_, by rw [abs_lt]; norm_num,
    fun m g hm hg => ?_, r, ?_⟩
  · rw [h₁]; exact meja (by positivity) (Real.sq_sqrt (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  · rw [e, abs_lt] at r'; norm_num at r'
  · unfold Wp; field_simp
  · exact meja (by positivity) (Real.sq_sqrt (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := p4_4 _ _ rfl rfl
example := (p4_4 _ _ rfl rfl).2.2.2.2.2.2.1 1 9.8 (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Napaka 1: energija raste sorazmerno z višino, hitrost s korenom; h → 2h da faktor √2 (za vsako višino h > 0).
trditev: FIZ-SS-1/energija#n-trikrat
besedilo: »Z višino sorazmerno raste energija, hitrost pa le s korenom višine: $v = \sqrt{2gh}$. Pri dvakrat večji višini je hitrost le $\sqrt{2} \approx 1{,}41$-krat večja. Na grafu spodaj je točka A na višini $15\,\mathrm{m}$ ($17{,}1\,\mathrm{m/s}$), točka B na dvakrat večji višini $30\,\mathrm{m}$ ($24{,}2\,\mathrm{m/s}$). V aplikaciji premikaj drsnik višine: B je vedno dvakrat višje od A, razmerje hitrosti pa ostane $1{,}41$.« -/
theorem n_trikrat : (∀ m g h c : ℝ, Wp m g (c * h) = c * Wp m g h) ∧
    (∀ g h c : ℝ, 0 ≤ c → √(2 * g * (c * h)) = √c * √(2 * g * h)) ∧
    (∀ g h : ℝ, 0 < g → 0 < h → √(2 * g * (2 * h)) / √(2 * g * h) = √2) ∧ |√2 - 1.41| < 0.005 ∧
    |√(2 * 9.8 * 15) - 17.1| < 0.05 ∧ |√(2 * 9.8 * 30) - 24.2| < 0.05 := by
  have e : ∀ g h c : ℝ, 0 ≤ c → √(2 * g * (c * h)) = √c * √(2 * g * h) := fun g h c hc => by
    rw [← Real.sqrt_mul hc]; congr 1; ring
  refine ⟨fun m g h c => by unfold Wp; ring, e, fun g h hg hh => ?_, ?_, ?_, ?_⟩
  · rw [e g h 2 (by norm_num)]; field_simp
  all_goals
    exact meja (by positivity) (Real.sq_sqrt (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := n_trikrat.2.1 9.8 15 2 (by norm_num)
example := n_trikrat.2.2.1 9.8 15 (by norm_num) (by norm_num)

/-- Napaka 2: m = 2, v = 3: pravilno 9, mv = 6, mv² = 18.
trditev: FIZ-SS-1/energija#n-kvadrat
besedilo: »Za $m = 2\,\mathrm{kg}$ in $v = 3\,\mathrm{m/s}$ je $W_k = 9\,\mathrm{J}$. Kdor računa $mv$, dobi $6\,\mathrm{kg\,m/s}$: to je gibalna količina, ne energija. Kdor pozabi na $2$ in računa $mv^2$, dobi $18\,\mathrm{J}$.« -/
theorem n_kvadrat : Wk 2 3 = 9 ∧ (2 * 3 : ℝ) = 6 ∧ (2 * 3 ^ 2 : ℝ) = 18 ∧ Wk 2 3 ≠ 6 ∧ Wk 2 3 ≠ 18 := by norm_num [Wk]

/-- Napaka 3: vzmet dolga 15 cm, stisnjena na 10 cm (v metrih); energija s pravim skrčkom ni enaka energiji z dolžino.
trditev: FIZ-SS-1/energija#n-raztezek
besedilo: »Vzmet je dolga $15\,\mathrm{cm}$ in jo stisneš na $10\,\mathrm{cm}$; v formulo spada $x = 0{,}05\,\mathrm{m}$, ne $0{,}15\,\mathrm{m}$ ali $0{,}10\,\mathrm{m}$.« -/
theorem n_raztezek : |(10 / 100 - 15 / 100 : ℝ)| = 0.05 ∧
    ∀ k : ℝ, 0 < k → Wpr k 0.05 ≠ Wpr k 0.15 ∧ Wpr k 0.05 ≠ Wpr k 0.10 := by
  refine ⟨by rw [abs_of_neg] <;> norm_num, fun k hk => ?_⟩
  unfold Wpr
  constructor <;> intro e <;> linarith

example := n_raztezek.2 200 (by norm_num)

/-- Napaka 5: težji kamen (m₂ > m₁) ima z iste višine večjo energijo in isto hitrost.
trditev: FIZ-SS-1/energija#n-tezji
besedilo: »Težji kamen ima res več potencialne energije, a tudi več mase, ki jo mora pospešiti. V $mgh = \dfrac{mv^2}{2}$ se masa pokrajša. Brez upora zraka težji in lažji kamen padeta z enako hitrostjo.« -/
theorem n_tezji (m₁ m₂ g h v₁ v₂ : ℝ) (hm : 0 < m₁) (h12 : m₁ < m₂) (hg : 0 < g) (hh : 0 < h) (hv₁ : 0 ≤ v₁) (hv₂ : 0 ≤ v₂)
    (e₁ : m₁ * g * h = m₁ * v₁ ^ 2 / 2) (e₂ : m₂ * g * h = m₂ * v₂ ^ 2 / 2) : Wp m₁ g h < Wp m₂ g h ∧ v₁ = v₂ := by
  refine ⟨by unfold Wp; have := mul_pos hg hh; nlinarith, ?_⟩
  rw [p4_obrazec m₁ g h v₁ hm hv₁ e₁, p4_obrazec m₂ g h v₂ (hm.trans h12) hv₂ e₂]

example := n_tezji 2 3 10 5 10 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: rezultanta R(t) = m·a(t) (2. Newtonov zakon), njeno delo A ima odvod R·v.
trditev: FIZ-SS-1/energija#pov-rezultanta
besedilo: »Delo rezultante je enako spremembi kinetične energije.« -/
theorem pov_rezultanta (v a R A : ℝ → ℝ) (m t₁ t₂ : ℝ) (hv : ∀ t, HasDerivAt v (a t) t) (hR : ∀ t, R t = m * a t)
    (hA : ∀ t, HasDerivAt A (R t * v t) t) : A t₂ - A t₁ = Wk m (v t₂) - Wk m (v t₁) :=
  enak_odvod (g := fun t => Wk m (v t)) hA
    (fun u => (((hv u).pow 2).const_mul m |>.div_const 2).congr_deriv (by rw [hR]; push_cast; ring)) t₁ t₂

example := pov_rezultanta (fun t => 3 * t) (fun _ => 3) (fun _ => 6) (fun t => 9 * t ^ 2) 2 0 1
  (fun t => by simpa using (hasDerivAt_id t).const_mul (3 : ℝ)) (fun _ => by norm_num)
  (fun t => ((hasDerivAt_pow 2 t).const_mul 9).congr_deriv (by push_cast; ring))

/-- Povzetek: kinetična energija je delo stalne sile, ki telo iz mirovanja pospeši do hitrosti v.
trditev: FIZ-SS-1/energija#pov-kineticna
besedilo: »Kinetična energija: $W_k = \dfrac{mv^2}{2}$.« -/
theorem pov_kineticna (m a F s v : ℝ) (hF : F = m * a) (h : v ^ 2 = 2 * a * s) : F * s = Wk m v := by
  unfold Wk; rw [hF, h]; ring

example := pov_kineticna 2 3 6 6 6 (by norm_num) (by norm_num)

/-- Povzetek: potencialna energija je delo sile mg na višini h; velja za višino od poljubne ničelne ravni c.
trditev: FIZ-SS-1/energija#pov-potencialna
besedilo: »Potencialna (težna) energija: $W_p = mgh$, višino merimo od izbrane ničelne ravni.« -/
theorem pov_potencialna (F m g a c y : ℝ) (ha : a = 0) (hN : F - m * g = m * a) : F * (y - c) = Wp m g (y - c) :=
  (potencialna F m g a (y - c) ha hN).1

example := pov_potencialna 20 2 10 0 1 4 (by norm_num) (by norm_num)

/-- Povzetek: prožnostna energija je delo sile vzmeti ku pri raztezanju do x.
trditev: FIZ-SS-1/energija#pov-proznostna
besedilo: »Prožnostna energija: $W_{pr} = \dfrac{kx^2}{2}$.« -/
theorem pov_proznostna (k x : ℝ) : Wpr k x = ∫ u in (0 : ℝ)..x, k * u := (proznostna k x).1.symm

/-- Povzetek: brez drugih sil ohranitev; če sila D v vsem času med t₁ < t₂ nasprotuje gibanju (D·v < 0), je njeno delo A enako
W₂ − W₁ in negativno.
trditev: FIZ-SS-1/energija#pov-ohranitev
besedilo: »Brez trenja in upora se mehanska energija ohranja: $W_k + W_p + W_{pr} = \text{konst.}$ Delo trenja je enako spremembi mehanske energije, $A_{tr} = W_2 - W_1 < 0$« -/
theorem pov_ohranitev (s v a H H' D A : ℝ → ℝ) (m g k c t₁ t₂ : ℝ) (h : Gibanje s v a H H' D m g k c)
    (hA : ∀ t, HasDerivAt A (D t * v t) t) (h12 : t₁ < t₂) :
    ((∀ t, D t = 0) → Wm s v H m g k c t₁ = Wm s v H m g k c t₂) ∧
    A t₂ - A t₁ = Wm s v H m g k c t₂ - Wm s v H m g k c t₁ ∧
    ((∀ t ∈ Set.Ioo t₁ t₂, D t * v t < 0) → Wm s v H m g k c t₂ - Wm s v H m g k c t₁ < 0) := by
  refine ⟨fun h0 => ?_, delo_trenja s v a H H' D A m g k c t₁ t₂ h hA, fun hn => ?_⟩
  · have e := enak_odvod (f := Wm s v H m g k c) (g := fun _ => 0) (f' := fun _ => 0)
      (fun t => by simpa [h0 t] using h.odvod t) (fun t => hasDerivAt_const t 0) t₁ t₂
    linarith
  · have hs := trenje_zmanjsuje s v a H H' D m g k c t₁ t₂ h hn
    linarith [hs (Set.left_mem_Icc.2 h12.le) (Set.right_mem_Icc.2 h12.le) h12]

example := (pov_ohranitev _ _ _ _ _ _ _ 1 10 0 0 0 1 (prica 4) prica_delo (by norm_num)).2.2
  (fun t ht => by have := ht.1; linarith)
example := (pov_ohranitev _ _ _ _ _ _ (fun _ => 0) 1 10 0 0 0 1 (prica 0)
  (fun t => by simpa using hasDerivAt_const t (0 : ℝ)) (by norm_num)).1 (fun _ => rfl)

/-! ## Korak za korakom s številkami (m = 0,050 kg, k = 200 N/m) -/

/-- Tabela: stisk 0,10 m, telo miruje.
trditev: FIZ-SS-1/energija#t-stisk
besedilo: »| stisk $0{,}10\,\mathrm{m}$, miruje | $1{,}0\,\mathrm{J}$ | $0$ | $0$ |« -/
theorem t_stisk : Wpr 200 0.1 = 1 ∧ Wk 0.05 0 = 0 ∧ Wp 0.05 9.8 0 = 0 := by norm_num [Wpr, Wk, Wp]

/-- Tabela: stisk 0,05 m; kinetična energija iz ohranitve.
trditev: FIZ-SS-1/energija#t-polovica
besedilo: »| stisk še $0{,}05\,\mathrm{m}$ | $0{,}25\,\mathrm{J}$ | $0{,}75\,\mathrm{J}$ | $0$ |« -/
theorem t_polovica (v : ℝ) (h : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v + Wpr 200 0.05) :
    Wpr 200 0.05 = 0.25 ∧ Wk 0.05 v = 0.75 := by
  have a : Wpr 200 0.05 = 0.25 := by norm_num [Wpr]
  rw [a, t_stisk.1, t_stisk.2.1] at h
  exact ⟨a, by linarith⟩

/-- pomozno -/
theorem t_prica : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 (√30) + Wpr 200 0.05 := by
  rw [Wk, Wk, Real.sq_sqrt (by norm_num)]; norm_num [Wpr]

example := t_polovica (√30) t_prica

/-- Tabela: telo zapusti vzmet (raztezek 0).
trditev: FIZ-SS-1/energija#t-odhod
besedilo: »| zapusti vzmet | $0$ | $1{,}0\,\mathrm{J}$ | $0$ |« -/
theorem t_odhod (v : ℝ) (h : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v + Wpr 200 0) : Wpr 200 0 = 0 ∧ Wk 0.05 v = 1 :=
  ⟨by norm_num [Wpr], p3_2 v h⟩

example := t_odhod (√40) p3_prica

/-- Tabela: na klancu, h = 1,0 m.
trditev: FIZ-SS-1/energija#t-klanec
besedilo: »| na klancu, $h = 1{,}0\,\mathrm{m}$ | $0$ | $0{,}51\,\mathrm{J}$ | $0{,}49\,\mathrm{J}$ |« -/
theorem t_klanec (v : ℝ) (h : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v + Wp 0.05 9.8 1) :
    Wk 0.05 v = 0.51 ∧ Wp 0.05 9.8 1 = 0.49 := by
  have a : Wp 0.05 9.8 1 = 0.49 := by norm_num [Wp]
  rw [a, t_stisk.1, t_stisk.2.1] at h
  exact ⟨by linarith, a⟩

/-- pomozno -/
theorem k_prica : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 (√20.4) + Wp 0.05 9.8 1 := by
  rw [Wk, Wk, Real.sq_sqrt (by norm_num)]; norm_num [Wpr, Wp]

example := t_klanec (√20.4) k_prica

/-- Tabela: vrh; telo se ustavi na višini h ≈ 2,0 m z Wₚ = 1,0 J.
trditev: FIZ-SS-1/energija#t-vrh
besedilo: »| vrh, $h = 2{,}0\,\mathrm{m}$ | $0$ | $0$ | $1{,}0\,\mathrm{J}$ |« -/
theorem t_vrh (h : ℝ) (e : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 0 + Wp 0.05 9.8 h) :
    |h - 2| < 0.05 ∧ Wk 0.05 0 = 0 ∧ Wp 0.05 9.8 h = 1 := by
  rw [t_stisk.1, t_stisk.2.1] at e
  refine ⟨?_, t_stisk.2.1, by linarith⟩
  unfold Wp at e; rw [abs_lt]; constructor <;> linarith

example := t_vrh (1 / 0.49) (by norm_num [Wk, Wp, Wpr])

/-- Vsota Wₚᵣ + Wₖ + Wₚ v vseh petih vrsticah: v₁ pri stisku 0,05 m, v₂ ob odhodu, v₃ na višini 1 m, h vrh (hitrosti in
višina iz ohranitve od predhodnega stanja, kot v tabeli).
trditev: FIZ-SS-1/energija#t-vsota
besedilo: »V vsaki vrstici je vsota vseh treh energij $1{,}0\,\mathrm{J}$.« -/
theorem t_vsota (v₁ v₂ v₃ h : ℝ) (h₁ : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v₁ + Wpr 200 0.05)
    (h₂ : Wk 0.05 v₁ + Wpr 200 0.05 = Wk 0.05 v₂ + Wpr 200 0) (h₃ : Wk 0.05 v₂ + Wp 0.05 9.8 0 = Wk 0.05 v₃ + Wp 0.05 9.8 1)
    (h₄ : Wk 0.05 v₃ + Wp 0.05 9.8 1 = Wk 0.05 0 + Wp 0.05 9.8 h) :
    Wpr 200 0.1 + Wk 0.05 0 + Wp 0.05 9.8 0 = 1 ∧ Wpr 200 0.05 + Wk 0.05 v₁ + Wp 0.05 9.8 0 = 1 ∧
      Wpr 200 0 + Wk 0.05 v₂ + Wp 0.05 9.8 0 = 1 ∧ Wpr 200 0 + Wk 0.05 v₃ + Wp 0.05 9.8 1 = 1 ∧
      Wpr 200 0 + Wk 0.05 0 + Wp 0.05 9.8 h = 1 := by
  obtain ⟨a, b, c⟩ := t_stisk
  have d : Wpr 200 0 = 0 := by norm_num [Wpr]
  refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩

example := t_vsota (√30) (√40) (√20.4) (1 / 0.49) t_prica (t_prica.symm.trans p3_prica)
  (by rw [Wk, Wk, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]; norm_num [Wp])
  (by rw [Wk, Real.sq_sqrt (by norm_num)]; norm_num [Wk, Wp])

/-- Števila: polovični stisk ima četrtino energije.
trditev: FIZ-SS-1/energija#s-cetrtina
besedilo: »Ko se vzmet sprosti do polovice, ima le še četrtino energije, $\dfrac{200 \cdot 0{,}05^2}{2} = 0{,}25\,\mathrm{J}$« -/
theorem s_cetrtina : (∀ k x : ℝ, Wpr k (x / 2) = Wpr k x / 4) ∧ (0.05 : ℝ) = 0.1 / 2 ∧ Wpr 200 0.05 = 200 * 0.05 ^ 2 / 2 ∧
    (200 * 0.05 ^ 2 / 2 : ℝ) = 0.25 :=
  ⟨fun k x => by unfold Wpr; ring, by norm_num, rfl, by norm_num⟩

/-- Števila: hitrost pri polovičnem stisku.
trditev: FIZ-SS-1/energija#s-hitrost
besedilo: »Zato ima telo že takrat $0{,}75\,\mathrm{J}$ kinetične energije in hitrost $v = \sqrt{\dfrac{2 \cdot 0{,}75}{0{,}050}} \approx 5{,}5\,\mathrm{m/s}$, skoraj toliko kot končnih $6{,}3\,\mathrm{m/s}$.« -/
theorem s_hitrost (v : ℝ) (hv : 0 ≤ v) (h : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v + Wpr 200 0.05) :
    Wk 0.05 v = 0.75 ∧ v = √(2 * 0.75 / 0.05) ∧ |v - 5.5| < 0.05 ∧ v < √40 := by
  have a := (t_polovica v h).2
  have e : v ^ 2 = 2 * 0.75 / 0.05 := by
    have := a
    unfold Wk at this; rw [eq_div_iff (by norm_num)]; linarith
  refine ⟨a, by rw [← e, Real.sqrt_sq hv], meja hv e (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  rw [Real.lt_sqrt hv, e]; norm_num

example := s_hitrost (√30) (by positivity) t_prica

/-- Števila: hitrost na višini 1,0 m (polovica od 2,0 m) ni polovica od 6,3.
trditev: FIZ-SS-1/energija#s-klanec
besedilo: »Na polovici višine klanca je hitrost $v = \sqrt{\dfrac{2 \cdot 0{,}51}{0{,}050}} \approx 4{,}5\,\mathrm{m/s}$, ne polovica od $6{,}3\,\mathrm{m/s}$.« -/
theorem s_klanec (v : ℝ) (hv : 0 ≤ v) (h : Wk 0.05 0 + Wpr 200 0.1 = Wk 0.05 v + Wp 0.05 9.8 1) :
    v = √(2 * 0.51 / 0.05) ∧ |v - 4.5| < 0.05 ∧ v ≠ 6.3 / 2 := by
  have e : v ^ 2 = 2 * 0.51 / 0.05 := by
    have := (t_klanec v h).1
    unfold Wk at this; rw [eq_div_iff (by norm_num)]; linarith
  have b : |v - 4.5| < 0.05 := meja hv e (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [← e, Real.sqrt_sq hv], b, fun c => ?_⟩
  rw [c, abs_lt] at b; norm_num at b

example := s_klanec (√20.4) (by positivity) k_prica

/-- Zgodba: hitrost po padcu z 20 m brez upora je med 19,7 in 20.
trditev: FIZ-SS-1/energija#zgodba-slap
besedilo: »Brez upora bi imela na dnu $20$-metrskega slapa skoraj $20\,\mathrm{m/s}$« -/
theorem zgodba_slap (m v : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (hE : Wk m 0 + Wp m 9.8 20 = Wk m v + Wp m 9.8 0) :
    19.7 < v ∧ v < 20 := by
  have e := (spust hm _ _ _ _).1 hE
  have := abs_lt.1 (meja (b := 19.8) (d := 0.05) hv e (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  constructor <;> linarith [this.1, this.2]

example := zgodba_slap 1 (√392) (by norm_num) (by positivity)
  ((spust (by norm_num) _ _ _ _).2 (by rw [Real.sq_sqrt] <;> norm_num))

/-! ## Preveri se -/

/-- Orodje: višina iz ohranitve pri hitrosti 36 km/h (m > 0).
pomozno -/
theorem k1_visina (m h : ℝ) (hm : 0 < m) (hE : Wk m 0 + Wp m 9.8 h = Wk m (kmh 36) + Wp m 9.8 0) : h = 100 / 19.6 := by
  have e := (spust hm _ _ _ _).1 hE
  norm_num [kmh] at e; linarith

/-- pomozno -/
theorem k1_prica : Wk 1 0 + Wp 1 9.8 (100 / 19.6) = Wk 1 (kmh 36) + Wp 1 9.8 0 := by norm_num [Wk, Wp, kmh]

/-- Kviz 1: brez pretvorbe dobimo 36²/19,6 ≈ 66.
trditev: FIZ-SS-1/energija#k1-pretvorba
besedilo: »Hitrosti nisi pretvoril v $\mathrm{m/s}$: $36\,\mathrm{km/h} = 10\,\mathrm{m/s}$.« -/
theorem k1_pretvorba (m h : ℝ) (hm : 0 < m) (hE : Wk m 0 + Wp m 9.8 h = Wk m (kmh 36) + Wp m 9.8 0) :
    kmh 36 = 10 ∧ |(36 ^ 2 / (2 * 9.8) : ℝ) - 66| < 0.5 ∧ h ≠ 36 ^ 2 / (2 * 9.8) := by
  rw [k1_visina m h hm hE, abs_lt]; norm_num [kmh]

example := k1_pretvorba 1 _ (by norm_num) k1_prica

/-- Kviz 1: brez faktorja 2 dobimo 100/9,8 ≈ 10,2; pravilni obrat (m, g > 0).
trditev: FIZ-SS-1/energija#k1-dva
besedilo: »Pozabil si na $2$: iz $mgh = \dfrac{mv^2}{2}$ sledi $h = \dfrac{v^2}{2g}$, ne $\dfrac{v^2}{g}$.« -/
theorem k1_dva : |(10 ^ 2 / 9.8 : ℝ) - 10.2| < 0.05 ∧ (∀ m g h v : ℝ, 0 < m → 0 < g → m * g * h = m * v ^ 2 / 2 →
    h = v ^ 2 / (2 * g)) ∧ ∀ g v : ℝ, 0 < g → v ≠ 0 → v ^ 2 / (2 * g) ≠ v ^ 2 / g := by
  refine ⟨by rw [abs_lt]; norm_num, fun m g h v hm hg e => ?_, fun g v hg hv e => ?_⟩
  · rw [eq_div_iff (by positivity)]; linarith [((p2_4 m g h v hm).2).1 e]
  · have : 0 < v ^ 2 / g := by positivity
    have f : v ^ 2 / (2 * g) = v ^ 2 / g / 2 := by field_simp
    linarith

example := k1_dva.2.1 2 10 5 10 (by norm_num) (by norm_num) (by norm_num)
example := k1_dva.2.2 9.8 10 (by norm_num) (by norm_num)

/-- Kviz 1: brez kvadrata dobimo 10/19,6 ≈ 0,51.
trditev: FIZ-SS-1/energija#k1-kvadrat
besedilo: »Hitrosti nisi kvadriral: $h = \dfrac{v^2}{2g}$.« -/
theorem k1_kvadrat (m h : ℝ) (hm : 0 < m) (hE : Wk m 0 + Wp m 9.8 h = Wk m (kmh 36) + Wp m 9.8 0) :
    |(10 / (2 * 9.8) : ℝ) - 0.51| < 0.005 ∧ h = kmh 36 ^ 2 / (2 * 9.8) ∧ h ≠ 10 / (2 * 9.8) := by
  rw [k1_visina m h hm hE, abs_lt]; norm_num [kmh]

example := k1_kvadrat 1 _ (by norm_num) k1_prica

/-- Kviz 1, odgovor; višina je za vsako maso ista.
trditev: FIZ-SS-1/energija#k1
besedilo: »$36\,\mathrm{km/h} = 36 : 3{,}6 = 10\,\mathrm{m/s}$. Iz $mgh = \dfrac{mv^2}{2}$ je $h = \dfrac{v^2}{2g} = \dfrac{100}{19{,}6} \approx 5{,}1\,\mathrm{m}$. Masa se pokrajša, zato je ne potrebujemo.« -/
theorem k1 (m h : ℝ) (hm : 0 < m) (hE : Wk m 0 + Wp m 9.8 h = Wk m (kmh 36) + Wp m 9.8 0) :
    kmh 36 = 36 / 3.6 ∧ (36 / 3.6 : ℝ) = 10 ∧ h = 10 ^ 2 / (2 * 9.8) ∧ (10 ^ 2 / (2 * 9.8) : ℝ) = 100 / 19.6 ∧
      |h - 5.1| < 0.05 := by
  rw [k1_visina m h hm hE, abs_lt]; norm_num [kmh]

example := k1 1 _ (by norm_num) k1_prica

/-- Kviz 2: račun 100 · 0,04 = 4, pravi izraz pa je deljen z 2.
trditev: FIZ-SS-1/energija#k2-deljenje
besedilo: »Račun $100 \cdot 0{,}04$ je res $4$, a formula je napačna: manjka deljenje z $2$.« -/
theorem k2_deljenje : (0.2 ^ 2 : ℝ) = 0.04 ∧ (100 * 0.04 : ℝ) = 4 ∧ Wpr 100 0.2 = 100 * 0.04 / 2 ∧ Wpr 100 0.2 ≠ 4 := by
  norm_num [Wpr]

/-- Kviz 2: s centimetri bi dobila 40 000.
trditev: FIZ-SS-1/energija#k2-centimetri
besedilo: »S centimetri bi po svoji formuli dobila $100 \cdot 20^2 = 40\,000\,\mathrm{J}$.« -/
theorem k2_centimetri : (0.2 * 100 : ℝ) = 20 ∧ (100 * 20 ^ 2 : ℝ) = 40000 := by norm_num

/-- Kviz 2: energija je sorazmerna s kvadratom stiska in s koeficientom.
trditev: FIZ-SS-1/energija#k2-kvadrat
besedilo: »energija narašča s kvadratom stiska, s $k$ pa sorazmerno.« -/
theorem k2_kvadrat (k x c : ℝ) : Wpr k (c * x) = c ^ 2 * Wpr k x ∧ Wpr (c * k) x = c * Wpr k x := by
  unfold Wpr; exact ⟨by ring, by ring⟩

/-- Kviz 2, odgovor; delo je ploščina trikotnika.
trditev: FIZ-SS-1/energija#k2
besedilo: »$W_{pr} = \dfrac{kx^2}{2} = \dfrac{100 \cdot 0{,}04}{2} = 2\,\mathrm{J}$. Polovica izhaja iz tega, da sila vzmeti med stiskanjem narašča od $0$ do $kx$: delo je ploščina trikotnika.« -/
theorem k2 : Wpr 100 0.2 = 100 * 0.04 / 2 ∧ (100 * 0.04 / 2 : ℝ) = 2 ∧ (∀ k : ℝ, k * 0 = 0) ∧
    ∀ k x : ℝ, ∫ u in (0 : ℝ)..x, k * u = x * (k * x) / 2 := by
  refine ⟨by norm_num [Wpr], by norm_num, mul_zero, fun k x => ?_⟩
  rw [(proznostna k x).1, Wpr]; ring

/-- Kviz 3 (30 in 50 J v A, 60 J potencialne v B): kinetična energija v B je manjša od 50.
trditev: FIZ-SS-1/energija#k3-50
besedilo: »Kinetična energija se ni ohranila sama: kamen se je dvignil, zato je del kinetične postal potencialna.« -/
theorem k3_50 (KB : ℝ) (h : (30 : ℝ) + 50 = 60 + KB) : (30 : ℝ) < 60 ∧ KB < 50 ∧ 50 - KB = 60 - 30 := by
  refine ⟨by norm_num, by linarith, by linarith⟩

example := k3_50 20 (by norm_num)

/-- Kviz 3: 30 je le sprememba potencialne energije.
trditev: FIZ-SS-1/energija#k3-30
besedilo: »To je le sprememba potencialne energije, $60 - 30$. Kinetična energija v B je vsota v A minus potencialna v B.« -/
theorem k3_30 (KB : ℝ) (h : (30 : ℝ) + 50 = 60 + KB) : (60 - 30 : ℝ) = 30 ∧ KB = 30 + 50 - 60 ∧ KB ≠ 30 := by
  have : KB = 20 := by linarith
  rw [this]; norm_num

example := k3_30 20 (by norm_num)

/-- Kviz 3: 140 je vsota vseh treh stolpcev, skupna energija pa je v obeh točkah 80.
trditev: FIZ-SS-1/energija#k3-140
besedilo: »Skupna energija je v vsaki točki enaka, $80\,\mathrm{J}$.« -/
theorem k3_140 (KB : ℝ) (h : (30 : ℝ) + 50 = 60 + KB) : (30 + 50 : ℝ) = 80 ∧ 60 + KB = 80 ∧ (30 + 50 + 60 : ℝ) = 140 := by
  refine ⟨by norm_num, by linarith, by norm_num⟩

example := k3_140 20 (by norm_num)

/-- Kviz 3, odgovor.
trditev: FIZ-SS-1/energija#k3
besedilo: »Skupna energija v A je $30\,\mathrm{J} + 50\,\mathrm{J} = 80\,\mathrm{J}$ in se ohranja. V B je $W_k = 80\,\mathrm{J} - 60\,\mathrm{J} = 20\,\mathrm{J}$.« -/
theorem k3 (KB : ℝ) : (30 + 50 : ℝ) = 80 ∧ ((30 : ℝ) + 50 = 60 + KB ↔ KB = 80 - 60) ∧ (80 - 60 : ℝ) = 20 :=
  ⟨by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Kviz 4: skala, kepa, kamen, kamenček; kamenček ima najmanjšo maso in največjo energijo.
trditev: FIZ-SS-1/energija#k4
besedilo: »Energije so $2\,\mathrm{J}$; $4{,}5\,\mathrm{J}$; $9\,\mathrm{J}$ in $16\,\mathrm{J}$. Najlažji kamenček ima največ energije, ker hitrost nastopa v kvadratu, masa pa le linearno.« -/
theorem k4 : Wk 4 1 = 2 ∧ Wk 1 3 = 4.5 ∧ Wk 2 3 = 9 ∧ Wk 0.5 8 = 16 ∧ (2 : ℝ) < 4.5 ∧ (4.5 : ℝ) < 9 ∧ (9 : ℝ) < 16 ∧
    (0.5 : ℝ) < 1 ∧ ∀ m v c : ℝ, Wk m (c * v) = c ^ 2 * Wk m v ∧ Wk (c * m) v = c * Wk m v := by
  refine ⟨by norm_num [Wk], by norm_num [Wk], by norm_num [Wk], by norm_num [Wk], by norm_num, by norm_num, by norm_num,
    by norm_num, fun m v c => ?_⟩
  unfold Wk; exact ⟨by ring, by ring⟩

/-- Kviz 5: hitrost ni odvisna od mase.
trditev: FIZ-SS-1/energija#k5-masa
besedilo: »Brez trenja se masa v $mgh = \dfrac{mv^2}{2}$ pokrajša: vse sani bi imele enako hitrost.« -/
theorem k5_masa (m₁ m₂ g h v₁ v₂ : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hv₁ : 0 ≤ v₁) (hv₂ : 0 ≤ v₂)
    (e₁ : m₁ * g * h = m₁ * v₁ ^ 2 / 2) (e₂ : m₂ * g * h = m₂ * v₂ ^ 2 / 2) : v₁ = v₂ := by
  rw [p4_obrazec m₁ g h v₁ hm₁ hv₁ e₁, p4_obrazec m₂ g h v₂ hm₂ hv₂ e₂]

example := k5_masa 40 60 10 5 10 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 6: s c-kratno višino je energija c-kratna, hitrost √c-kratna; s 1000 m je √(2gh) = 140.
trditev: FIZ-SS-1/energija#k6-koren
besedilo: »Z višino sorazmerno raste energija; hitrost brez upora bi rasla s korenom višine.« -/
theorem k6_koren : (∀ m g h c : ℝ, Wp m g (c * h) = c * Wp m g h) ∧
    (∀ g h c : ℝ, 0 ≤ c → √(2 * g * (c * h)) = √c * √(2 * g * h)) ∧ √(2 * 9.8 * 1000) = 140 := by
  refine ⟨n_trikrat.1, n_trikrat.2.1, ?_⟩
  rw [show (2 * 9.8 * 1000 : ℝ) = 140 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

example := k6_koren.2.1 9.8 15 2 (by norm_num)

/-- Kviz 6: delež kinetične energije zrna poljubne mase pri 9 m/s v primerjavi s 140 m/s.
trditev: FIZ-SS-1/energija#k6-delez
besedilo: »Pri $9\,\mathrm{m/s}$ ima toča le $(9/140)^2 \approx 0{,}004$, torej okoli $0{,}4\,\%$ kinetične energije, ki bi jo imela brez upora.« -/
theorem k6_delez (m : ℝ) (hm : 0 < m) : Wk m 9 / Wk m 140 = (9 / 140) ^ 2 ∧ |((9 / 140) ^ 2 : ℝ) - 0.004| < 0.0005 ∧
    |((9 / 140) ^ 2 * 100 : ℝ) - 0.4| < 0.05 := by
  refine ⟨by unfold Wk; field_simp, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num⟩

example := k6_delez 0.0005 (by norm_num)

end Evklid.Lekcije.FIZ_SS_1.Energija
