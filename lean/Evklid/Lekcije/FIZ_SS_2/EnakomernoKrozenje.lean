/-
vir: content/lessons/FIZ-SS-2/enakomerno-krozenje.md
sha256: 3c4fea690914f54b783f4ce3524e069a11517f18c82b64a28c12b01a2ac982d2
Model: ravnina kroženja so kompleksna števila (središče S = 0, desno = 1, navzgor = I). Enakomerno kroženje je lega
`lega r ω t` = r·e^{iωt} s stalno kotno hitrostjo ω (ω < 0: v smeri urinih kazalcev), obhodni čas t₀ = 2π/|ω|. Hitrost `hit` in
pospešek `pos` sta odvoda lege in hitrosti (`odvod_lege`, `odvod_hitrosti`), velikost je ‖·‖. Zakona v predpostavkah: 2. Newtonov
zakon F = m·a in 1. Newtonov zakon (brez sile je pospešek 0). `ob r t₀` = 2πr/t₀ je obodna hitrost, `rad v r` = v²/r pospešek.
Količine so realna števila v osnovnih enotah SI (ali v zapisanih enotah s faktorji 1000, 3600), enote so izpuščene.
»≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: da je tir ISS, Zemlje ali Fobosa res krožnica in kdo daje centripetalno silo (izkustvo), občutek v ovinku,
izmerjeni podatki, ime »centripetalni«, vzroki z besedami (»vsak razlog prinese en faktor v«), risbe, simulacija,
besedila nalog, nasvet o enotah.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.FIZ_SS_2.EnakomernoKrozenje

open Complex Real

/-- Lega telesa, ki enakomerno kroži s polmerom r in kotno hitrostjo ω. -/
noncomputable def lega (r ω t : ℝ) : ℂ := r * cexp (ω * t * I)
/-- Hitrost pri enakomernem kroženju. -/
noncomputable def hit (r ω t : ℝ) : ℂ := ω * I * lega r ω t
/-- Pospešek pri enakomernem kroženju. -/
noncomputable def pos (r ω t : ℝ) : ℂ := -(ω ^ 2 * lega r ω t)
/-- Obodna hitrost: obseg, deljen z obhodnim časom. -/
noncomputable def ob (r t₀ : ℝ) : ℝ := 2 * π * r / t₀
/-- Velikost centripetalnega pospeška. -/
noncomputable def rad (v r : ℝ) : ℝ := v ^ 2 / r

/-! ## Pomožno -/

/-- pomozno -/
theorem odvod_lege (r ω t : ℝ) : HasDerivAt (lega r ω) (hit r ω t) t := by
  have h : HasDerivAt (fun t : ℝ => (ω * t * I : ℂ)) (ω * I) t := by
    have := ((Complex.ofRealCLM.hasDerivAt (x := t)).const_mul (ω : ℂ)).mul_const I
    simpa using this
  refine (h.cexp.const_mul (r : ℂ)).congr_deriv ?_
  unfold hit lega; ring

/-- pomozno -/
theorem odvod_hitrosti (r ω t : ℝ) : HasDerivAt (hit r ω) (pos r ω t) t := by
  refine ((odvod_lege r ω t).const_mul (ω * I : ℂ)).congr_deriv ?_
  unfold hit pos
  linear_combination (ω ^ 2 * lega r ω t : ℂ) * I_sq

/-- pomozno -/
theorem norma_lege {r : ℝ} (hr : 0 ≤ r) (ω t : ℝ) : ‖lega r ω t‖ = r := by
  rw [lega, norm_mul, show (ω * t * I : ℂ) = ((ω * t : ℝ) : ℂ) * I by push_cast; ring, Complex.norm_exp_ofReal_mul_I,
    mul_one, Complex.norm_real, Real.norm_of_nonneg hr]

/-- pomozno -/
theorem norma_hitrosti {r : ℝ} (hr : 0 ≤ r) (ω t : ℝ) : ‖hit r ω t‖ = |ω| * r := by
  rw [hit, norm_mul, norma_lege hr, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs]

/-- pomozno -/
theorem norma_pospeska {r : ℝ} (hr : 0 ≤ r) (ω t : ℝ) : ‖pos r ω t‖ = ω ^ 2 * r := by
  rw [pos, norm_neg, norm_mul, norma_lege hr, norm_pow, Complex.norm_real, Real.norm_eq_abs, sq_abs]

/-- pomozno -/
theorem rad_ob {r t₀ : ℝ} (hr : 0 < r) : rad (ob r t₀) r = 4 * π ^ 2 * r / t₀ ^ 2 := by
  unfold rad ob
  field_simp
  ring

/-- Hitrost in pospešek pri obhodnem času t₀ (|ω|·t₀ = 2π).
pomozno -/
theorem velikosti {r ω t₀ : ℝ} (hr : 0 < r) (ht : 0 < t₀) (hω : |ω| * t₀ = 2 * π) (t : ℝ) :
    ‖hit r ω t‖ = ob r t₀ ∧ ‖pos r ω t‖ = rad (ob r t₀) r := by
  have e : |ω| = 2 * π / t₀ := by rw [eq_div_iff ht.ne', hω]
  refine ⟨by rw [norma_hitrosti hr.le, e, ob]; ring, ?_⟩
  rw [norma_pospeska hr.le, rad_ob hr, ← sq_abs, e]; ring

/-- pomozno -/
theorem omega_zgled {t₀ : ℝ} (ht : 0 < t₀) : |2 * π / t₀| * t₀ = 2 * π := by
  have := Real.pi_pos
  rw [abs_of_pos (by positivity)]; field_simp

/-- pomozno -/
theorem pi_meji : 3.1415 < π ∧ π < 3.1416 ∧ 9.869 < π ^ 2 ∧ π ^ 2 < 9.87 := by
  have h1 := Real.pi_gt_d4
  have h2 := Real.pi_lt_d4
  refine ⟨h1, h2, ?_, ?_⟩ <;> nlinarith

/-- pomozno -/
theorem koren_meja {x : ℝ} (b d : ℝ) (hd : 0 < d) (hb : 0 ≤ b - d) (h1 : (b - d) ^ 2 < x) (h2 : x < (b + d) ^ 2) :
    |√x - b| < d := by
  have h3 := (Real.lt_sqrt hb).2 h1
  have h4 := (Real.sqrt_lt' (by linarith : 0 < b + d)).2 h2
  rw [abs_lt]; constructor <;> linarith

/-- Hitrost je pravokotna na polmer in na pospešek.
pomozno -/
theorem pravokotno (r ω t : ℝ) : inner ℝ (hit r ω t) (lega r ω t) = 0 ∧ inner ℝ (hit r ω t) (pos r ω t) = 0 := by
  have a : inner ℝ (hit r ω t) (lega r ω t) = 0 := by
    rw [Complex.inner, hit]; simp; ring
  refine ⟨a, ?_⟩
  rw [pos, show (ω : ℂ) ^ 2 * lega r ω t = (ω ^ 2) • lega r ω t by rw [Complex.real_smul]; push_cast; ring, inner_neg_right,
    real_inner_smul_right, a, mul_zero, neg_zero]

/-- Pospešek je pozitiven večkratnik smeri od telesa proti središču 0.
pomozno -/
theorem proti_srediscu {ω : ℝ} (hω : ω ≠ 0) (r t : ℝ) : pos r ω t = (ω ^ 2) • (0 - lega r ω t) ∧ 0 < ω ^ 2 := by
  refine ⟨?_, by positivity⟩
  rw [pos, Complex.real_smul]; push_cast; ring

/-- Zasuk lege in hitrosti po času h.
pomozno -/
theorem zasuk (r ω t h : ℝ) : lega r ω (t + h) = cexp ((ω * h : ℝ) * I) * lega r ω t ∧
    hit r ω (t + h) = cexp ((ω * h : ℝ) * I) * hit r ω t := by
  have a : lega r ω (t + h) = cexp ((ω * h : ℝ) * I) * lega r ω t := by
    unfold lega
    rw [mul_left_comm, ← Complex.exp_add]
    congr 2; push_cast; ring
  exact ⟨a, by rw [hit, a, hit]; ring⟩

/-- Brez sile (pospešek 0) je gibanje premo in enakomerno.
pomozno -/
theorem premo {x w : ℝ → ℂ} (hx : ∀ t, HasDerivAt x (w t) t) (hw : ∀ t, HasDerivAt w 0 t) (t : ℝ) :
    w t = w 0 ∧ x t = x 0 + t * w 0 := by
  have a : ∀ t, w t = w 0 := fun t =>
    is_const_of_deriv_eq_zero (fun t => (hw t).differentiableAt) (fun t => (hw t).deriv) t 0
  refine ⟨a t, ?_⟩
  have hd : ∀ s : ℝ, HasDerivAt (fun s : ℝ => x s - s * w 0) 0 s := fun s => by
    have h1 : HasDerivAt (fun s : ℝ => (s : ℂ) * w 0) (1 * w 0) s := by
      simpa using (Complex.ofRealCLM.hasDerivAt (x := s)).mul_const (w 0)
    refine ((hx s).sub h1).congr_deriv ?_
    rw [a s]; ring
  have := is_const_of_deriv_eq_zero (fun s => (hd s).differentiableAt) (fun s => (hd s).deriv) t 0
  simp only [Complex.ofReal_zero, zero_mul, sub_zero] at this
  rw [← this]; ring

/-- Premo gibanje kot zgled.
pomozno -/
theorem premo_zgled (a b : ℂ) (t : ℝ) : HasDerivAt (fun t : ℝ => a + t * b) b t := by
  simpa using ((Complex.ofRealCLM.hasDerivAt (x := t)).mul_const b).const_add a

/-! ## Uvod -/

/-- Uvod: ISS, 93 minut, 6790 km.
trditev: FIZ-SS-2/enakomerno-krozenje#uvod
besedilo: »Izračun, ki ga boš znal narediti čez nekaj minut, da skoraj $7{,}7\,\mathrm{km}$ v sekundi. To je več kot $27\,000\,\mathrm{km/h}$, torej več kot dvestokrat hitreje od avta na avtocesti.« -/
theorem uvod : ob 6790 (93 * 60) < 7.7 ∧ |ob 6790 (93 * 60) - 7.7| < 0.1 ∧ 27000 < ob 6790 (93 * 60) * 3600 ∧
    200 * 130 < ob 6790 (93 * 60) * 3600 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  unfold ob
  rw [abs_lt]
  refine ⟨?_, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

/-! ## Razlagi 1 in 2 -/

/-- Razlaga 1: N obhodov v času t = N·t₀; število obhodov na sekundo N/t je 1/t₀.
trditev: FIZ-SS-2/enakomerno-krozenje#frekvenca
besedilo: »Število obhodov v eni sekundi je **frekvenca** $\nu = \dfrac{1}{t_0}$« -/
theorem frekvenca {N t t₀ : ℝ} (hN : 0 < N) (h : t = N * t₀) : N / t = 1 / t₀ := by
  rw [h, div_mul_eq_div_div, div_self hN.ne']

example := frekvenca (N := 3) (t := 12) (t₀ := 4) (by norm_num) (by norm_num)

/-- Preveri: obrat v 4 s.
trditev: FIZ-SS-2/enakomerno-krozenje#vrtiljak
besedilo: »($\nu = 0{,}25\,\mathrm{s^{-1}}$)« -/
theorem vrtiljak : (1 / 4 : ℝ) = 0.25 := by norm_num

/-- Razlaga 2: velikost odvoda lege je obseg, deljen z obhodnim časom; po t₀ je telo spet na istem mestu.
trditev: FIZ-SS-2/enakomerno-krozenje#obodna
besedilo: »$$v = \frac{2\pi r}{t_0}$$« -/
theorem obodna {r ω t₀ : ℝ} (hr : 0 < r) (ht : 0 < t₀) (hω : |ω| * t₀ = 2 * π) (t : ℝ) :
    HasDerivAt (lega r ω) (hit r ω t) t ∧ ‖hit r ω t‖ = 2 * π * r / t₀ ∧ lega r ω (t + t₀) = lega r ω t := by
  refine ⟨odvod_lege r ω t, (velikosti hr ht hω t).1, ?_⟩
  rw [(zasuk r ω t t₀).1]
  rcases abs_choice ω with h | h <;> rw [h] at hω
  · rw [hω, show ((2 * π : ℝ) : ℂ) * I = 2 * π * I by push_cast; ring, Complex.exp_two_pi_mul_I, one_mul]
  · rw [show ω * t₀ = -(2 * π) by linarith, show ((-(2 * π) : ℝ) : ℂ) * I = -(2 * π * I) by push_cast; ring, Complex.exp_neg,
      Complex.exp_two_pi_mul_I, inv_one, one_mul]

example := obodna (r := 1) (ω := 2 * π / 4) (t₀ := 4) (by norm_num) (by norm_num) (omega_zgled (by norm_num)) 0

/-- Razlaga 2: ISS.
trditev: FIZ-SS-2/enakomerno-krozenje#iss-hitrost
besedilo: »Za ISS je $t_0 = 93\,\mathrm{min} = 5580\,\mathrm{s}$ in $r = 6{,}79 \cdot 10^6\,\mathrm{m}$, zato je $v \approx 7650\,\mathrm{m/s}$.« -/
theorem iss_hitrost : (93 * 60 : ℝ) = 5580 ∧ (6790 * 1000 : ℝ) = 6.79 * 10 ^ 6 ∧ |ob (6.79 * 10 ^ 6) 5580 - 7650| < 5 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  refine ⟨by norm_num, by norm_num, ?_⟩
  unfold ob; rw [abs_lt]; constructor <;> linarith

/-- Preveri: isti obhodni čas, dvakratni polmer.
trditev: FIZ-SS-2/enakomerno-krozenje#otroka
besedilo: »(Prvi, dvakrat: v enakem času prepotuje dvakrat daljšo pot.)« -/
theorem otroka (r t₀ : ℝ) : ob (2 * r) t₀ = 2 * ob r t₀ ∧ 2 * π * (2 * r) = 2 * (2 * π * r) := by
  unfold ob; constructor <;> ring

/-! ## Razlaga 3: smer hitrosti -/

/-- Razlaga 3: hitrost je pravokotna na polmer, velikost je stalna, po pol obhoda (|ω|h = π) pa kaže ravno nasprotno.
trditev: FIZ-SS-2/enakomerno-krozenje#tangenta
besedilo: »V vsaki točki kaže po **tangenti** na krožnico, to je pravokotno na polmer. Ko se telo premika po krožnici, se ta smer ves čas obrača. Velikost $v$ ostaja enaka, vektor $\vec v$ pa ne.« -/
theorem tangenta {r ω h : ℝ} (hr : 0 < r) (hω : |ω| * h = π) (t t' : ℝ) :
    inner ℝ (hit r ω t) (lega r ω t) = 0 ∧ ‖hit r ω t‖ = ‖hit r ω t'‖ ∧ hit r ω (t + h) = -hit r ω t ∧
      hit r ω (t + h) ≠ hit r ω t := by
  have e : hit r ω (t + h) = -hit r ω t := by
    rw [(zasuk r ω t h).2]
    rcases abs_choice ω with h | h <;> rw [h] at hω
    · rw [hω, Complex.exp_pi_mul_I]; ring
    · rw [show ω * _ = -π by linarith, show ((-π : ℝ) : ℂ) * I = -(π * I) by push_cast; ring, Complex.exp_neg,
        Complex.exp_pi_mul_I]; norm_num
  refine ⟨(pravokotno r ω t).1, by rw [norma_hitrosti hr.le, norma_hitrosti hr.le], e, fun h0 => ?_⟩
  have h1 : hit r ω t = 0 := self_eq_neg.1 (h0.symm.trans e)
  have h2 := norma_hitrosti hr.le ω t
  rw [h1, norm_zero] at h2
  have : |ω| = 0 := by
    rcases mul_eq_zero.1 h2.symm with h | h
    · exact h
    · exact absurd h hr.ne'
  rw [this, zero_mul] at hω
  exact Real.pi_ne_zero hω.symm

example := tangenta (r := 1) (ω := 1) (h := π) (by norm_num) (by norm_num) 0 1

/-- Premisli: ob pretrganju je kamen severno (r·I) in ima hitrost v proti vzhodu; brez sile (pospešek 0) gre premo v tej smeri,
njegova severna koordinata ostane r.
trditev: FIZ-SS-2/enakomerno-krozenje#vrvica
besedilo: »Proti vzhodu, po tangenti. Ko vrvica ne vleče več, na kamen v vodoravni smeri ne deluje nobena sila. Po 1. Newtonovem zakonu zato nadaljuje premo, v smeri hitrosti, ki jo je imel v tistem trenutku.« -/
theorem vrvica {x w : ℝ → ℂ} {r v : ℝ} (hx : ∀ t, HasDerivAt x (w t) t) (hw : ∀ t, HasDerivAt w 0 t) (h0 : x 0 = r * I)
    (h1 : w 0 = v) (t : ℝ) : x t = r * I + t * v ∧ (x t).re = t * v ∧ (x t).im = r ∧ w t = v := by
  have a := premo hx hw t
  have e : x t = r * I + t * v := by rw [a.2, h0, h1]
  refine ⟨e, by rw [e]; simp, by rw [e]; simp, by rw [a.1, h1]⟩

example := vrvica (x := fun t : ℝ => (1 : ℝ) * I + t * ((2 : ℝ) : ℂ)) (w := fun _ => ((2 : ℝ) : ℂ)) (r := 1) (v := 2)
  (fun t => premo_zgled _ _ t) (fun t => hasDerivAt_const t _) (by simp) rfl 3

/-! ## Razlaga 4: smer pospeška -/

/-- Razlaga 4: pospešek je odvod vektorja hitrosti in ni nič, čeprav je velikost hitrosti stalna.
trditev: FIZ-SS-2/enakomerno-krozenje#pospesek-smer
besedilo: »**4. Pospešek brez spremembe velikosti.** Pospešek pove, kako hitro se spreminja vektor hitrosti, ne le njegova velikost. Pri kroženju se spreminja smer, zato ima telo pospešek.« -/
theorem pospesek_smer {r ω : ℝ} (hr : 0 < r) (hω : ω ≠ 0) (t t' : ℝ) :
    HasDerivAt (hit r ω) (pos r ω t) t ∧ ‖hit r ω t‖ = ‖hit r ω t'‖ ∧ pos r ω t ≠ 0 := by
  refine ⟨odvod_hitrosti r ω t, by rw [norma_hitrosti hr.le, norma_hitrosti hr.le], fun h => ?_⟩
  have := norma_pospeska hr.le ω t
  rw [h, norm_zero] at this
  have : 0 < ω ^ 2 * r := by positivity
  linarith

example := pospesek_smer (r := 1) (ω := 1) (by norm_num) (by norm_num) 0 1

/-- Kroženje v smeri urinih kazalcev (−w, w > 0): od vrha A = rI, četrt obhoda (w·h = π/2) do B = r.
pomozno -/
theorem vrh {r w h t : ℝ} (hA : lega r (-w) t = r * I) (hh : w * h = π / 2) :
    hit r (-w) t = (w * r : ℝ) ∧ lega r (-w) (t + h) = r ∧ hit r (-w) (t + h) = -((w * r : ℝ) * I) := by
  have e : cexp (((-w * h : ℝ) : ℂ) * I) = -I := by
    rw [show -w * h = -(π / 2) by linarith, show ((-(π / 2) : ℝ) : ℂ) * I = -(π / 2 * I) by push_cast; ring,
      Complex.exp_neg, Complex.exp_pi_div_two_mul_I, Complex.inv_I]
  have b : hit r (-w) t = (w * r : ℝ) := by
    rw [hit, hA]; push_cast; linear_combination (-w * r : ℂ) * I_sq
  refine ⟨b, ?_, ?_⟩
  · rw [(zasuk r (-w) t h).1, hA, e]; linear_combination (-r : ℂ) * I_sq
  · rw [(zasuk r (-w) t h).2, b, e]; ring

/-- Razlaga 4: v A (na vrhu) je hitrost pozitivna vodoravno v desno, četrt obhoda kasneje v B enako dolga navzdol.
trditev: FIZ-SS-2/enakomerno-krozenje#a-in-b
besedilo: »Na vrhu, v točki $A$, kaže hitrost $\vec v_1$ vodoravno v desno. Četrt obhoda kasneje, v točki $B$, kaže enako dolga hitrost $\vec v_2$ navpično navzdol.« -/
theorem a_in_b {r w h t : ℝ} (hr : 0 < r) (hw : 0 < w) (hA : lega r (-w) t = r * I) (hh : w * h = π / 2) :
    lega r (-w) (t + h) = r ∧ hit r (-w) t = (w * r : ℝ) ∧ hit r (-w) (t + h) = -((w * r : ℝ) * I) ∧ 0 < w * r ∧
      ‖hit r (-w) t‖ = ‖hit r (-w) (t + h)‖ := by
  have a := vrh hA hh
  exact ⟨a.2.1, a.1, a.2.2, by positivity, by rw [norma_hitrosti hr.le, norma_hitrosti hr.le]⟩

/-- Čas, ko je telo na vrhu.
pomozno -/
theorem na_vrhu : lega 1 (-1) (-(π / 2)) = (1 : ℝ) * I := by
  rw [lega, show (((-1 : ℝ) : ℂ) * ((-(π / 2) : ℝ) : ℂ) * I) = π / 2 * I by push_cast; ring, Complex.exp_pi_div_two_mul_I]

example := a_in_b (r := 1) (w := 1) (h := π / 2) (t := -(π / 2)) (by norm_num) (by norm_num) na_vrhu (by ring)

/-- Sprememba hitrosti med t − h in t + h kaže iz lege M ob času t proti središču, dokler lok ni cel krog (0 < |ω|h < π).
pomozno -/
theorem dv {r ω h : ℝ} (t : ℝ) : hit r ω (t + h) - hit r ω (t - h) = (2 * ω * Real.sin (ω * h)) • (0 - lega r ω t) := by
  have a := (zasuk r ω t h).2
  have b := (zasuk r ω t (-h)).2
  rw [← sub_eq_add_neg] at b
  rw [a, b, Complex.exp_mul_I, Complex.exp_mul_I, Complex.real_smul, hit, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
    ← Complex.ofReal_cos, ← Complex.ofReal_sin, show ω * -h = -(ω * h) by ring, Real.cos_neg, Real.sin_neg]
  push_cast
  linear_combination (2 * ω * Complex.sin (ω * h) * lega r ω t : ℂ) * I_sq

/-- Razlaga 4: splošno za vsak košček krožnice s sredino M (0 < |ω|h < π) je Δv pozitiven večkratnik smeri od M proti S = 0;
za lok od A do B (četrt obhoda) je Δv navzdol in v levo.
trditev: FIZ-SS-2/enakomerno-krozenje#sprememba
besedilo: »Sprememba hitrosti $\Delta \vec v$ je puščica od konca $\vec v_1$ do konca $\vec v_2$: kaže navzdol in v levo. Na sredini loka $AB$, v točki $M$, je to ravno smer proti $S$. Na kateremkoli koščku krožnice dobimo isto: sprememba hitrosti kaže s sredine loka proti središču.« -/
theorem sprememba {r ω h : ℝ} (hh : 0 < h) (h1 : 0 < |ω| * h) (h2 : |ω| * h < π) (t : ℝ) :
    (∃ c : ℝ, 0 < c ∧ hit r ω (t + h) - hit r ω (t - h) = c • (0 - lega r ω t)) ∧
      ∀ w k s : ℝ, 0 < r → 0 < w → lega r (-w) s = r * I → w * k = π / 2 →
        (hit r (-w) (s + k) - hit r (-w) s).re < 0 ∧ (hit r (-w) (s + k) - hit r (-w) s).im < 0 := by
  refine ⟨⟨2 * ω * Real.sin (ω * h), ?_, dv t⟩, fun w k s hr hw hA hk => ?_⟩
  · have hs := Real.sin_pos_of_pos_of_lt_pi h1 h2
    have hω : 0 < |ω| := pos_of_mul_pos_left h1 hh.le
    have : ω * Real.sin (ω * h) = |ω| * Real.sin (|ω| * h) := by
      rcases abs_choice ω with e | e <;> rw [e]
      rw [neg_mul, neg_mul, Real.sin_neg, mul_neg, neg_neg]
    rw [mul_assoc, this]; positivity
  · have a := vrh hA hk
    have hp : 0 < w * r := by positivity
    rw [a.1, a.2.2]
    constructor <;> simp <;> positivity

example := (sprememba (r := 1) (ω := 1) (h := 1) (by norm_num) (by norm_num) (by norm_num; linarith [Real.pi_gt_three]) 0).2 1
  (π / 2) (-(π / 2)) (by norm_num) (by norm_num) (by simpa using na_vrhu) (by ring)

/-- Preveri: pospešek kaže od telesa proti središču 0.
trditev: FIZ-SS-2/enakomerno-krozenje#proti-zemlji
besedilo: »(Proti središču Zemlje, torej navpično navzdol.)« -/
theorem proti_zemlji {ω : ℝ} (hω : ω ≠ 0) (r t : ℝ) : ∃ c : ℝ, 0 < c ∧ pos r ω t = c • (0 - lega r ω t) :=
  ⟨ω ^ 2, (proti_srediscu hω r t).2, (proti_srediscu hω r t).1⟩

example := proti_zemlji (ω := 1) (by norm_num) 1 0

/-! ## Razlaga 5: velikost pospeška -/

/-- Razlaga 5: velikost odvoda hitrosti je v²/r, v je velikost hitrosti.
trditev: FIZ-SS-2/enakomerno-krozenje#velikost
besedilo: »$$a_r = \frac{v^2}{r}$$« -/
theorem velikost {r : ℝ} (hr : 0 < r) (ω t : ℝ) : ‖pos r ω t‖ = ‖hit r ω t‖ ^ 2 / r := by
  rw [norma_pospeska hr.le, norma_hitrosti hr.le, mul_pow, sq_abs]; field_simp

example := velikost (r := 1) (by norm_num) 1 0

/-- Razlaga 5: pri 2v je Δv za enak zasuk φ (|e^{iφ} − 1|·v) dvakrat daljši in čas zasuka φr/v polovičen, količnik 4-krat večji;
pri istem v in večjem r je v²/r manjši.
trditev: FIZ-SS-2/enakomerno-krozenje#stirikrat
besedilo: »S številkami: pri dvakratni hitrosti je $\Delta v$ za enak zasuk dvakrat daljši in nastane v pol krajšem času, zato je pospešek $2 \cdot 2 = 4$-krat večji. Večji polmer pomeni bolj položno krožnico: smer se obrača počasneje, zato je $a_r$ manjši.« -/
theorem stirikrat {v r r' φ : ℝ} (hv : 0 < v) (hr : 0 < r) (hrr : r < r') :
    ‖cexp (φ * I) - 1‖ * (2 * v) = 2 * (‖cexp (φ * I) - 1‖ * v) ∧ φ * r / (2 * v) = φ * r / v / 2 ∧
      rad (2 * v) r = 4 * rad v r ∧ (2 * 2 : ℝ) = 4 ∧ rad v r' < rad v r := by
  unfold rad
  exact ⟨by ring, by field_simp, by ring, by norm_num, div_lt_div_of_pos_left (by positivity) hr hrr⟩

example := stirikrat (v := 1) (r := 1) (r' := 2) (φ := 1) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5: ISS, 7650 m/s in 6790 km.
trditev: FIZ-SS-2/enakomerno-krozenje#iss-pospesek
besedilo: »Za ISS to da $a_r \approx 8{,}6\,\mathrm{m/s^2}$« -/
theorem iss_pospesek : |rad 7650 (6.79 * 10 ^ 6) - 8.6| < 0.05 := by unfold rad; rw [abs_lt]; norm_num

/-- pomozno -/
theorem vrstica {r T v a dv da : ℝ} (hr : 0 < r) (h1 : |ob r T - v| < dv) (h2 : |4 * π ^ 2 * r / T ^ 2 - a| < da) :
    |ob r T - v| < dv ∧ |rad (ob r T) r - a| < da := ⟨h1, by rw [rad_ob hr]; exact h2⟩

/-- Tabela, ISS (hitrost v km/s, pospešek v m/s²).
trditev: FIZ-SS-2/enakomerno-krozenje#tabela-iss
besedilo: »| ISS ($93\,\mathrm{min}$) | $6790\,\mathrm{km}$ | $7{,}65\,\mathrm{km/s}$ | $8{,}6\,\mathrm{m/s^2}$ |« -/
theorem tabela_iss : |ob (6790 * 1000) (93 * 60) - 7.65 * 1000| < 0.005 * 1000 ∧
    |rad (ob (6790 * 1000) (93 * 60)) (6790 * 1000) - 8.6| < 0.05 := by
  obtain ⟨h1, h2, h3, h4⟩ := pi_meji
  refine vrstica (by norm_num) ?_ ?_ <;> rw [abs_lt] <;> try unfold ob
  all_goals constructor <;> linarith

/-- Tabela, TV satelit.
trditev: FIZ-SS-2/enakomerno-krozenje#tabela-tv
besedilo: »| TV satelit ($\approx 24\,\mathrm{h}$) | $42\,200\,\mathrm{km}$ | $3{,}1\,\mathrm{km/s}$ | $0{,}22\,\mathrm{m/s^2}$ |« -/
theorem tabela_tv : |ob (42200 * 1000) (24 * 3600) - 3.1 * 1000| < 0.05 * 1000 ∧
    |rad (ob (42200 * 1000) (24 * 3600)) (42200 * 1000) - 0.22| < 0.005 := by
  obtain ⟨h1, h2, h3, h4⟩ := pi_meji
  refine vrstica (by norm_num) ?_ ?_ <;> rw [abs_lt] <;> try unfold ob
  all_goals constructor <;> linarith

/-- Tabela, Luna.
trditev: FIZ-SS-2/enakomerno-krozenje#tabela-luna
besedilo: »| Luna ($27{,}3$ dneva) | $384\,000\,\mathrm{km}$ | $1{,}0\,\mathrm{km/s}$ | $0{,}0027\,\mathrm{m/s^2}$ |« -/
theorem tabela_luna : |ob (384000 * 1000) (27.3 * 86400) - 1.0 * 1000| < 0.05 * 1000 ∧
    |rad (ob (384000 * 1000) (27.3 * 86400)) (384000 * 1000) - 0.0027| < 0.00005 := by
  obtain ⟨h1, h2, h3, h4⟩ := pi_meji
  refine vrstica (by norm_num) ?_ ?_ <;> rw [abs_lt] <;> try unfold ob
  all_goals constructor <;> linarith

/-- Tabela, Zemlja okoli Sonca.
trditev: FIZ-SS-2/enakomerno-krozenje#tabela-zemlja
besedilo: »| Zemlja okoli Sonca ($365$ dni) | $1{,}5 \cdot 10^{8}\,\mathrm{km}$ | $29{,}9\,\mathrm{km/s}$ | $0{,}0060\,\mathrm{m/s^2}$ |« -/
theorem tabela_zemlja : |ob (1.5 * 10 ^ 8 * 1000) (365 * 86400) - 29.9 * 1000| < 0.05 * 1000 ∧
    |rad (ob (1.5 * 10 ^ 8 * 1000) (365 * 86400)) (1.5 * 10 ^ 8 * 1000) - 0.0060| < 0.00005 := by
  obtain ⟨h1, h2, h3, h4⟩ := pi_meji
  refine vrstica (by norm_num) ?_ ?_ <;> rw [abs_lt] <;> try unfold ob
  all_goals constructor <;> linarith

/-- Preveri: dvakratna hitrost pri istem polmeru.
trditev: FIZ-SS-2/enakomerno-krozenje#podvojis
besedilo: »(Štirikrat, ker je $v$ na kvadrat.)« -/
theorem podvojis (v r : ℝ) : rad (2 * v) r = 4 * rad v r := by unfold rad; ring

/-- Razlaga 5, graf za r = 6800 km; razmerje je štiri pri vsakem polmeru.
trditev: FIZ-SS-2/enakomerno-krozenje#graf
besedilo: »Točka pri $8\,\mathrm{km/s}$ leži pri $9{,}41\,\mathrm{m/s^2}$, točka pri $4\,\mathrm{km/s}$ pri $2{,}35\,\mathrm{m/s^2}$: štirikrat nižje.« -/
theorem graf : |rad 8000 (6.8 * 10 ^ 6) - 9.41| < 0.005 ∧ |rad 4000 (6.8 * 10 ^ 6) - 2.35| < 0.005 ∧
    ∀ r, rad 4000 r = rad 8000 r / 4 := by
  refine ⟨by unfold rad; rw [abs_lt]; norm_num, by unfold rad; rw [abs_lt]; norm_num, fun r => by unfold rad; ring⟩

/-- Premisli: primerjava Zemlje (29,9 km/s; 0,0060 m/s²) in ISS (7,65 km/s; 8,6 m/s²).
trditev: FIZ-SS-2/enakomerno-krozenje#zemlja-iss
besedilo: »Zemlja leti okoli Sonca skoraj štirikrat hitreje kot ISS okoli Zemlje, pa ima skoraj $1500$-krat manjši pospešek.« -/
theorem zemlja_iss : (29.9 / 7.65 : ℝ) < 4 ∧ |(29.9 / 7.65 : ℝ) - 4| < 0.1 ∧ (8.6 / 0.0060 : ℝ) < 1500 ∧
    |(8.6 / 0.0060 : ℝ) - 1500| < 100 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, by norm_num, by rw [abs_lt]; norm_num⟩

/-- Premisli: razmerje kvadratov hitrosti in polmerov; pospešek Zemlje je zato manjši.
trditev: FIZ-SS-2/enakomerno-krozenje#zemlja-iss-zakaj
besedilo: »Kvadrat hitrosti je pri Zemlji okoli $15$-krat večji, polmer pa okoli $22\,000$-krat večji. V $a_r = \dfrac{v^2}{r}$ deljenje z velikim $r$ močno prevlada nad večjim $v^2$.« -/
theorem zemlja_iss_zakaj : |((29.9 / 7.65) ^ 2 : ℝ) - 15| < 0.5 ∧ |(1.5 * 10 ^ 8 / 6790 : ℝ) - 22000| < 500 ∧
    (∀ v r x q : ℝ, rad (x * v) (q * r) = x ^ 2 / q * rad v r) ∧ (15 / 22000 : ℝ) < 1 / 1000 := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, fun v r x q => ?_, by norm_num⟩
  unfold rad; rw [mul_pow, mul_div_mul_comm]

/-! ## Razlaga 6: sila -/

/-- Razlaga 6: 2. Newtonov zakon F = m·a: rezultanta kaže proti središču 0.
trditev: FIZ-SS-2/enakomerno-krozenje#sila-smer
besedilo: »Po 2. Newtonovem zakonu pospešek zahteva silo. Za kroženje mora rezultanta sil kazati proti središču« -/
theorem sila_smer {m ω : ℝ} (hm : 0 < m) (hω : ω ≠ 0) (r t : ℝ) (F : ℂ) (hF : F = m • pos r ω t) :
    ∃ c : ℝ, 0 < c ∧ F = c • (0 - lega r ω t) := by
  have a := proti_srediscu hω r t
  exact ⟨m * ω ^ 2, mul_pos hm a.2, by rw [hF, a.1, smul_smul]⟩

example := sila_smer (m := 1) (ω := 1) (by norm_num) (by norm_num) 1 0 _ rfl

/-- Razlaga 6: velikost sile iz 2. Newtonovega zakona.
trditev: FIZ-SS-2/enakomerno-krozenje#sila
besedilo: »$$F_r = m\,a_r = \frac{m v^2}{r}$$« -/
theorem sila {m r : ℝ} (hm : 0 < m) (hr : 0 < r) (ω t : ℝ) (F : ℂ) (hF : F = m • pos r ω t) :
    ‖F‖ = m * ‖pos r ω t‖ ∧ ‖F‖ = m * ‖hit r ω t‖ ^ 2 / r := by
  have a : ‖F‖ = m * ‖pos r ω t‖ := by rw [hF, norm_smul, Real.norm_of_nonneg hm.le]
  exact ⟨a, by rw [a, velikost hr]; ring⟩

example := sila (m := 1) (r := 1) (by norm_num) (by norm_num) 1 0 _ rfl

/-- Razlaga 6, simulacija: r = 1 m, obhodni čas z 2 s na 1 s.
trditev: FIZ-SS-2/enakomerno-krozenje#simulacija
besedilo: »Opazi, da se $a_r$ poveča štirikrat.« -/
theorem simulacija : rad (ob 1 1) 1 = 4 * rad (ob 1 2) 1 ∧ ∀ r t₀ : ℝ, rad (ob r (t₀ / 2)) r = 4 * rad (ob r t₀) r := by
  have a : ∀ r t₀ : ℝ, rad (ob r (t₀ / 2)) r = 4 * rad (ob r t₀) r := fun r t₀ => by
    unfold rad ob; rw [div_div_eq_mul_div]; ring
  refine ⟨?_, a⟩
  have := a 1 2
  norm_num at this ⊢
  exact this

/-! ## Primer 1 -/

/-- Primer 1, obrazec.
trditev: FIZ-SS-2/enakomerno-krozenje#p1-obrazec
besedilo: »$v = \dfrac{2\pi r}{t_0}$« -/
theorem p1_obrazec {r ω t₀ : ℝ} (hr : 0 < r) (ht : 0 < t₀) (hω : |ω| * t₀ = 2 * π) (t : ℝ) :
    ‖hit r ω t‖ = 2 * π * r / t₀ := (velikosti hr ht hω t).1

example := p1_obrazec (r := 1) (ω := 2 * π / 4) (t₀ := 4) (by norm_num) (by norm_num) (omega_zgled (by norm_num)) 0

/-- Primer 1: 365 dni v sekundah.
trditev: FIZ-SS-2/enakomerno-krozenje#p1-cas
besedilo: »$t_0 = 365 \cdot 24 \cdot 3600\,\mathrm{s} = 31\,536\,000\,\mathrm{s} \approx 3{,}15 \cdot 10^7\,\mathrm{s}$.« -/
theorem p1_cas : (365 * 24 * 3600 : ℝ) = 31536000 ∧ |(31536000 : ℝ) - 3.15 * 10 ^ 7| < 0.005 * 10 ^ 7 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 1: obseg tira.
trditev: FIZ-SS-2/enakomerno-krozenje#p1-obseg
besedilo: »Obseg tira: $2\pi r = 2\pi \cdot 1{,}5 \cdot 10^{11}\,\mathrm{m} \approx 9{,}42 \cdot 10^{11}\,\mathrm{m}$.« -/
theorem p1_obseg : |2 * π * (1.5 * 10 ^ 11) - 9.42 * 10 ^ 11| < 0.005 * 10 ^ 11 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  rw [abs_lt]; constructor <;> linarith

/-- Primer 1: hitrost iz zaokroženih in iz natančnih vrednosti.
trditev: FIZ-SS-2/enakomerno-krozenje#p1-hitrost
besedilo: »Delimo pot s časom: $v = \dfrac{9{,}42 \cdot 10^{11}\,\mathrm{m}}{3{,}15 \cdot 10^7\,\mathrm{s}} \approx 2{,}99 \cdot 10^4\,\mathrm{m/s}$.« -/
theorem p1_hitrost : |(9.42 * 10 ^ 11 / (3.15 * 10 ^ 7) : ℝ) - 2.99 * 10 ^ 4| < 0.005 * 10 ^ 4 ∧
    |ob (1.5 * 10 ^ 11) (365 * 24 * 3600) - 2.99 * 10 ^ 4| < 0.005 * 10 ^ 4 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  unfold ob; rw [abs_lt]; constructor <;> linarith

/-- Primer 1: odgovor; avto s 130 km/h prevozi enako pot v 14 minutah (na minute).
trditev: FIZ-SS-2/enakomerno-krozenje#p1-odgovor
besedilo: »Zemlja leti okoli Sonca s hitrostjo približno $30\,\mathrm{km/s}$. V eni sekundi prepotuje toliko kot avto po avtocesti v približno $14$ minutah.« -/
theorem p1_odgovor : |ob (1.5 * 10 ^ 11) (365 * 24 * 3600) / 1000 - 30| < 0.5 ∧
    |ob (1.5 * 10 ^ 11) (365 * 24 * 3600) / 1000 / 130 * 60 - 14| < 0.5 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  unfold ob
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

/-! ## Primer 2 -/

/-- Primer 2, obrazec.
trditev: FIZ-SS-2/enakomerno-krozenje#p2-obrazec
besedilo: »$a_r = \dfrac{v^2}{r}$« -/
theorem p2_obrazec {r : ℝ} (hr : 0 < r) (ω t : ℝ) (v a : ℝ) (hv : v = ‖hit r ω t‖) (ha : a = ‖pos r ω t‖) : a = v ^ 2 / r := by
  rw [ha, hv]; exact velikost hr ω t

example := p2_obrazec (r := 1) (by norm_num) 1 0 _ _ rfl rfl

/-- Primer 2: enote.
trditev: FIZ-SS-2/enakomerno-krozenje#p2-enote
besedilo: »$v = 7650\,\mathrm{m/s}$, $r = 6{,}79 \cdot 10^6\,\mathrm{m}$.« -/
theorem p2_enote : (7.65 * 1000 : ℝ) = 7650 ∧ (6790 * 1000 : ℝ) = 6.79 * 10 ^ 6 := by norm_num

/-- Primer 2: 7650² = 58 522 500, zaokroženo 5,85·10⁷.
trditev: FIZ-SS-2/enakomerno-krozenje#p2-kvadrat
besedilo: »Kvadrat hitrosti: $v^2 = (7650\,\mathrm{m/s})^2 \approx 5{,}85 \cdot 10^7\,\mathrm{m^2/s^2}$.« -/
theorem p2_kvadrat : (7650 ^ 2 : ℝ) = 58522500 ∧ |(7650 ^ 2 : ℝ) - 5.85 * 10 ^ 7| < 0.005 * 10 ^ 7 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 2: pospešek.
trditev: FIZ-SS-2/enakomerno-krozenje#p2-pospesek
besedilo: »Delimo s polmerom: $a_r = \dfrac{5{,}85 \cdot 10^7\,\mathrm{m^2/s^2}}{6{,}79 \cdot 10^6\,\mathrm{m}} \approx 8{,}6\,\mathrm{m/s^2}$.« -/
theorem p2_pospesek : |(5.85 * 10 ^ 7 / (6.79 * 10 ^ 6) : ℝ) - 8.6| < 0.05 ∧ |rad 7650 (6.79 * 10 ^ 6) - 8.6| < 0.05 :=
  ⟨by rw [abs_lt]; norm_num, iss_pospesek⟩

/-- Primer 2: odgovor.
trditev: FIZ-SS-2/enakomerno-krozenje#p2-odgovor
besedilo: »pospešek postaje je približno $8{,}6\,\mathrm{m/s^2}$, kar je skoraj toliko kot pospešek kamna, ki prosto pada blizu tal ($9{,}8\,\mathrm{m/s^2}$)« -/
theorem p2_odgovor : |rad 7650 (6.79 * 10 ^ 6) - 8.6| < 0.05 ∧ rad 7650 (6.79 * 10 ^ 6) < 9.8 ∧
    0.85 * 9.8 < rad 7650 (6.79 * 10 ^ 6) := ⟨iss_pospesek, by unfold rad; norm_num, by unfold rad; norm_num⟩

/-! ## Primer 3 -/

/-- Primer 3, obrazci (r, v, t₀ > 0): iz a = v²/r, v = 2πr/t₀ in F = m·a.
trditev: FIZ-SS-2/enakomerno-krozenje#p3-obrazci
besedilo: »Iz $a_r = \dfrac{v^2}{r}$ sledi $v = \sqrt{a_r\, r}$; nato $t_0 = \dfrac{2\pi r}{v}$ in $F_r = m\,a_r$.« -/
theorem p3_obrazci {a v r t₀ m F : ℝ} (hr : 0 < r) (hv : 0 < v) (ht : 0 < t₀) (h1 : a = rad v r) (h2 : v = ob r t₀)
    (h3 : F = m * a) : v = √(a * r) ∧ t₀ = 2 * π * r / v ∧ F = m * a := by
  refine ⟨?_, ?_, h3⟩
  · rw [h1, rad, div_mul_cancel₀ _ hr.ne', Real.sqrt_sq hv.le]
  · rw [eq_div_iff hv.ne', h2, ob]; field_simp

example := p3_obrazci (r := 1) (t₀ := 1) (m := 1) (by norm_num) (by unfold ob; positivity) (by norm_num) rfl rfl rfl

/-- Primer 3: kvadrat hitrosti.
trditev: FIZ-SS-2/enakomerno-krozenje#p3-kvadrat
besedilo: »$v^2 = a_r\, r = 29{,}4\,\mathrm{m/s^2} \cdot 8{,}0\,\mathrm{m} = 235{,}2\,\mathrm{m^2/s^2}$.« -/
theorem p3_kvadrat (v : ℝ) (h : 29.4 = rad v 8.0) : v ^ 2 = 29.4 * 8.0 ∧ v ^ 2 = 235.2 := by
  unfold rad at h
  rw [eq_div_iff (by norm_num)] at h
  exact ⟨h.symm, by rw [← h]; norm_num⟩

example := p3_kvadrat (√235.2) (by unfold rad; rw [Real.sq_sqrt] <;> norm_num)

/-- Primer 3: hitrost v m/s in km/h.
trditev: FIZ-SS-2/enakomerno-krozenje#p3-hitrost
besedilo: »Korenimo: $v = \sqrt{235{,}2}\,\mathrm{m/s} \approx 15{,}3\,\mathrm{m/s}$, to je okoli $55\,\mathrm{km/h}$.« -/
theorem p3_hitrost (v : ℝ) (hv : 0 ≤ v) (h : 29.4 = rad v 8.0) :
    v = √235.2 ∧ |v - 15.3| < 0.05 ∧ |v * 3.6 - 55| < 0.5 := by
  have e : v = √235.2 := by rw [← (p3_kvadrat v h).2, Real.sqrt_sq hv]
  have b := koren_meja (x := 235.2) 15.3 0.05 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← e] at b
  refine ⟨e, b, ?_⟩
  rw [abs_lt] at *; constructor <;> linarith [b.1, b.2]

example := p3_hitrost (√235.2) (by positivity) (by unfold rad; rw [Real.sq_sqrt] <;> norm_num)

/-- Primer 3: obhodni čas.
trditev: FIZ-SS-2/enakomerno-krozenje#p3-cas
besedilo: »$2\pi r \approx 50{,}3\,\mathrm{m}$, zato $t_0 = \dfrac{50{,}3\,\mathrm{m}}{15{,}3\,\mathrm{m/s}} \approx 3{,}3\,\mathrm{s}$.« -/
theorem p3_cas : |2 * π * 8.0 - 50.3| < 0.05 ∧ |(50.3 / 15.3 : ℝ) - 3.3| < 0.05 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  constructor
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; norm_num

/-- Primer 3: obrati v minuti, z zaokroženim in z natančnim obhodnim časom.
trditev: FIZ-SS-2/enakomerno-krozenje#p3-obrati
besedilo: »Obrati v minuti: $\dfrac{60\,\mathrm{s}}{3{,}3\,\mathrm{s}} \approx 18$.« -/
theorem p3_obrati (v t₀ : ℝ) (hv : 0 < v) (h : 29.4 = rad v 8.0) (ht : t₀ = 2 * π * 8.0 / v) :
    |(60 / 3.3 : ℝ) - 18| < 0.5 ∧ |60 / t₀ - 18| < 0.5 := by
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  have b := (p3_hitrost v hv.le h).2.1
  rw [abs_lt] at b
  have hp : 0 < 2 * π * 8.0 := by positivity
  rw [ht, div_div_eq_mul_div, abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; linarith [b.1]
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; linarith [b.2]

example := p3_obrati (√235.2) _ (by positivity) (by unfold rad; rw [Real.sq_sqrt] <;> norm_num) rfl

/-- Primer 3: sila na astronavta.
trditev: FIZ-SS-2/enakomerno-krozenje#p3-sila
besedilo: »$F_r = m\,a_r = 80\,\mathrm{kg} \cdot 29{,}4\,\mathrm{m/s^2} \approx 2350\,\mathrm{N}$« -/
theorem p3_sila : (80 * 29.4 : ℝ) = 2352 ∧ |(80 * 29.4 : ℝ) - 2350| < 5 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 3: odgovor.
trditev: FIZ-SS-2/enakomerno-krozenje#p3-odgovor
besedilo: »kabina mora krožiti s hitrostjo približno $15\,\mathrm{m/s}$, ročica pa narediti okoli $18$ obratov na minuto.« -/
theorem p3_odgovor (v t₀ : ℝ) (hv : 0 < v) (h : 29.4 = rad v 8.0) (ht : t₀ = 2 * π * 8.0 / v) :
    |v - 15| < 0.5 ∧ |60 / t₀ - 18| < 0.5 := by
  have b := (p3_hitrost v hv.le h).2.1
  refine ⟨?_, (p3_obrati v t₀ hv h ht).2⟩
  rw [abs_lt] at *; constructor <;> linarith [b.1, b.2]

example := p3_odgovor (√235.2) _ (by positivity) (by unfold rad; rw [Real.sq_sqrt] <;> norm_num) rfl

/-- Primer 3: vsota pravokotnih 3g (vodoravno) in 1g (navpično) po velikosti.
trditev: FIZ-SS-2/enakomerno-krozenje#p3-obcutek
besedilo: »Pospešek $3 \cdot 9{,}8\,\mathrm{m/s^2}$ zapišemo kot $3\,g$, kjer je $g = 9{,}8\,\mathrm{m/s^2}$. Astronavt hkrati čuti še svojo težo, to je $1\,g$ navpično navzdol. Obe smeri sta pravokotni, zato je skupni občutek po Pitagorovem izreku $\sqrt{3^2 + 1^2}\,g \approx 3{,}2\,g$.« -/
theorem p3_obcutek {g : ℝ} (hg : 0 ≤ g) : (3 * 9.8 : ℝ) = 29.4 ∧ ‖(3 * g : ℂ) - g * I‖ = √(3 ^ 2 + 1 ^ 2) * g ∧
    |√(3 ^ 2 + 1 ^ 2) - 3.2| < 0.05 := by
  refine ⟨by norm_num, ?_, koren_meja _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  rw [← Real.sqrt_sq hg, ← Real.sqrt_mul (by norm_num), Complex.norm_def, Real.sqrt_sq hg]
  congr 1
  simp [Complex.normSq_apply]; ring

example := p3_obcutek (g := 9.8) (by norm_num)

/-! ## Primer 4 -/

/-- Primer 4, obrazca.
trditev: FIZ-SS-2/enakomerno-krozenje#p4-obrazca
besedilo: »$v = \dfrac{2\pi r}{t_0}$, nato $a_r = \dfrac{v^2}{r}$« -/
theorem p4_obrazca {r ω t₀ : ℝ} (hr : 0 < r) (ht : 0 < t₀) (hω : |ω| * t₀ = 2 * π) (t : ℝ) :
    ‖hit r ω t‖ = 2 * π * r / t₀ ∧ ‖pos r ω t‖ = ‖hit r ω t‖ ^ 2 / r :=
  ⟨(velikosti hr ht hω t).1, velikost hr ω t⟩

example := p4_obrazca (r := 1) (ω := 2 * π / 4) (t₀ := 4) (by norm_num) (by norm_num) (omega_zgled (by norm_num)) 0

/-- Primer 4: enote.
trditev: FIZ-SS-2/enakomerno-krozenje#p4-enote
besedilo: »Pretvorimo enote: $r = 9{,}38 \cdot 10^6\,\mathrm{m}$, $t_0 = 7{,}65 \cdot 3600\,\mathrm{s} = 27\,540\,\mathrm{s}$.« -/
theorem p4_enote : (9380 * 1000 : ℝ) = 9.38 * 10 ^ 6 ∧ (7.65 * 3600 : ℝ) = 27540 := by norm_num

/-- Primer 4: obseg tira.
trditev: FIZ-SS-2/enakomerno-krozenje#p4-obseg
besedilo: »Obseg tira: $2\pi r \approx 5{,}89 \cdot 10^7\,\mathrm{m}$.« -/
theorem p4_obseg : |2 * π * (9.38 * 10 ^ 6) - 5.89 * 10 ^ 7| < 0.005 * 10 ^ 7 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  rw [abs_lt]; constructor <;> linarith

/-- Primer 4: izida iz zaokroženih in iz natančnih vrednosti.
trditev: FIZ-SS-2/enakomerno-krozenje#p4-izid
besedilo: »$v = \dfrac{5{,}89 \cdot 10^7\,\mathrm{m}}{27\,540\,\mathrm{s}} \approx 2140\,\mathrm{m/s}$ in $a_r = \dfrac{(2140\,\mathrm{m/s})^2}{9{,}38 \cdot 10^6\,\mathrm{m}} \approx 0{,}49\,\mathrm{m/s^2}$.« -/
theorem p4_izid : |(5.89 * 10 ^ 7 / 27540 : ℝ) - 2140| < 5 ∧ |(2140 ^ 2 / (9.38 * 10 ^ 6) : ℝ) - 0.49| < 0.005 ∧
    |ob (9.38 * 10 ^ 6) 27540 - 2140| < 5 ∧ |rad (ob (9.38 * 10 ^ 6) 27540) (9.38 * 10 ^ 6) - 0.49| < 0.005 := by
  obtain ⟨h1, h2, h3, h4⟩ := pi_meji
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, vrstica (by norm_num) ?_ ?_⟩ <;> rw [abs_lt] <;> try unfold ob
  all_goals constructor <;> linarith

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: velikost hitrosti je stalna, pospešek pa velikosti v²/r > 0.
trditev: FIZ-SS-2/enakomerno-krozenje#napaka-ni-pospeska
besedilo: »Stalna je le velikost hitrosti. Smer se ves čas spreminja, in tudi to je sprememba hitrosti. Zato ima vsako kroženje pospešek $a_r = \dfrac{v^2}{r}$.« -/
theorem napaka_ni_pospeska {r ω : ℝ} (hr : 0 < r) (hω : ω ≠ 0) (t t' : ℝ) :
    ‖hit r ω t‖ = ‖hit r ω t'‖ ∧ HasDerivAt (hit r ω) (pos r ω t) t ∧ ‖pos r ω t‖ = ‖hit r ω t‖ ^ 2 / r ∧ 0 < ‖pos r ω t‖ :=
  ⟨(pospesek_smer hr hω t t').2.1, odvod_hitrosti r ω t, velikost hr ω t, norm_pos_iff.2 (pospesek_smer hr hω t t').2.2⟩

example := napaka_ni_pospeska (r := 1) (ω := 1) (by norm_num) (by norm_num) 0 1

/-- Pogoste napake: smer pospeška in sile F = m·a.
trditev: FIZ-SS-2/enakomerno-krozenje#napaka-navzven
besedilo: »Pospešek in rezultanta sil kažeta proti središču.« -/
theorem napaka_navzven {m ω : ℝ} (hm : 0 < m) (hω : ω ≠ 0) (r t : ℝ) :
    (∃ c : ℝ, 0 < c ∧ pos r ω t = c • (0 - lega r ω t)) ∧ ∃ c : ℝ, 0 < c ∧ m • pos r ω t = c • (0 - lega r ω t) :=
  ⟨proti_zemlji hω r t, sila_smer hm hω r t _ rfl⟩

example := napaka_navzven (m := 1) (ω := 1) (by norm_num) (by norm_num) 1 0

/-- Pogoste napake: po pretrganju ob času s se telo giblje premo s hitrostjo, ki jo je imelo, pravokotno na polmer.
trditev: FIZ-SS-2/enakomerno-krozenje#napaka-radialno
besedilo: »Odleti po tangenti, v smeri hitrosti v tistem trenutku, ker nanj ne deluje več nobena vodoravna sila.« -/
theorem napaka_radialno {x w : ℝ → ℂ} {r ω s : ℝ} (hx : ∀ t, HasDerivAt x (w t) t) (hw : ∀ t, HasDerivAt w 0 t)
    (h0 : x 0 = lega r ω s) (h1 : w 0 = hit r ω s) (t : ℝ) :
    x t = lega r ω s + t * hit r ω s ∧ inner ℝ (hit r ω s) (lega r ω s) = 0 :=
  ⟨by rw [(premo hx hw t).2, h0, h1], (pravokotno r ω s).1⟩

example := napaka_radialno (x := fun t : ℝ => lega 1 1 0 + t * hit 1 1 0) (w := fun _ => hit 1 1 0) (r := 1) (ω := 1) (s := 0)
  (fun t => premo_zgled _ _ t) (fun t => hasDerivAt_const t _) (by simp) rfl 3

/-- Pogoste napake: 2v da 4a in ne 2a (v ≠ 0, r > 0).
trditev: FIZ-SS-2/enakomerno-krozenje#napaka-podvojena
besedilo: »V $a_r = \dfrac{v^2}{r}$ je hitrost na kvadrat: dvakrat večja hitrost pomeni štirikrat večji pospešek.« -/
theorem napaka_podvojena {v r : ℝ} (hv : v ≠ 0) (hr : 0 < r) : rad (2 * v) r = 4 * rad v r ∧ rad (2 * v) r ≠ 2 * rad v r := by
  have a : 0 < rad v r := by unfold rad; positivity
  exact ⟨podvojis v r, by rw [podvojis]; intro h; linarith⟩

example := napaka_podvojena (v := 1) (r := 1) (by norm_num) (by norm_num)

/-- Povzetek: lok v času Δ je dolg r·|ω|Δ, ne glede na začetek; frekvenca N/t = 1/t₀.
trditev: FIZ-SS-2/enakomerno-krozenje#povzetek-krozenje
besedilo: »Enakomerno kroženje: v enakih časih enako dolgi loki. Obhodni čas $t_0$, frekvenca $\nu = \dfrac{1}{t_0}$.« -/
theorem povzetek_krozenje {r ω t₀ : ℝ} (hr : 0 < r) (ht : 0 < t₀) (hω : |ω| * t₀ = 2 * π) :
    (∀ s Δ : ℝ, ∫ t in s..(s + Δ), ‖hit r ω t‖ = |ω| * r * Δ) ∧ (∀ s : ℝ, ∫ t in s..(s + t₀), ‖hit r ω t‖ = 2 * π * r) ∧
      ∀ N : ℝ, 0 < N → N / (N * t₀) = 1 / t₀ := by
  have a : ∀ s Δ : ℝ, ∫ t in s..(s + Δ), ‖hit r ω t‖ = |ω| * r * Δ := fun s Δ => by
    simp only [norma_hitrosti hr.le, intervalIntegral.integral_const, smul_eq_mul]; ring
  have _ := ht
  refine ⟨a, fun s => ?_, fun N hN => frekvenca hN rfl⟩
  rw [a]; linear_combination r * hω

example := (povzetek_krozenje (r := 1) (ω := 2 * π / 4) (t₀ := 4) (by norm_num) (by norm_num) (omega_zgled (by norm_num))).2.2 3
  (by norm_num)

/-- Povzetek: obodna hitrost, tangenta in obračanje smeri (hitrost ima neničelni odvod).
trditev: FIZ-SS-2/enakomerno-krozenje#povzetek-hitrost
besedilo: »Obodna hitrost: $v = \dfrac{2\pi r}{t_0}$; kaže po tangenti, njena smer se ves čas spreminja.« -/
theorem povzetek_hitrost {r ω t₀ : ℝ} (hr : 0 < r) (ht : 0 < t₀) (hω : |ω| * t₀ = 2 * π) (t : ℝ) :
    ‖hit r ω t‖ = 2 * π * r / t₀ ∧ inner ℝ (hit r ω t) (lega r ω t) = 0 ∧ HasDerivAt (hit r ω) (pos r ω t) t ∧ pos r ω t ≠ 0 := by
  have h0 : ω ≠ 0 := by
    rintro rfl
    rw [abs_zero, zero_mul] at hω
    linarith [Real.pi_pos]
  exact ⟨(velikosti hr ht hω t).1, (pravokotno r ω t).1, odvod_hitrosti r ω t, (pospesek_smer hr h0 t t).2.2⟩

example := povzetek_hitrost (r := 1) (ω := 2 * π / 4) (t₀ := 4) (by norm_num) (by norm_num) (omega_zgled (by norm_num)) 0

/-- Povzetek: smer in velikost pospeška.
trditev: FIZ-SS-2/enakomerno-krozenje#povzetek-pospesek
besedilo: »Centripetalni (radialni) pospešek kaže proti središču: $a_r = \dfrac{v^2}{r}$.« -/
theorem povzetek_pospesek {r ω : ℝ} (hr : 0 < r) (hω : ω ≠ 0) (t : ℝ) :
    (∃ c : ℝ, 0 < c ∧ pos r ω t = c • (0 - lega r ω t)) ∧ ‖pos r ω t‖ = ‖hit r ω t‖ ^ 2 / r :=
  ⟨proti_zemlji hω r t, velikost hr ω t⟩

example := povzetek_pospesek (r := 1) (ω := 1) (by norm_num) (by norm_num) 0

/-- Povzetek: rezultanta sil.
trditev: FIZ-SS-2/enakomerno-krozenje#povzetek-sila
besedilo: »Za kroženje je potrebna rezultanta sil proti središču, $F_r = \dfrac{m v^2}{r}$« -/
theorem povzetek_sila {m r ω : ℝ} (hm : 0 < m) (hr : 0 < r) (hω : ω ≠ 0) (t : ℝ) (F : ℂ) (hF : F = m • pos r ω t) :
    (∃ c : ℝ, 0 < c ∧ F = c • (0 - lega r ω t)) ∧ ‖F‖ = m * ‖hit r ω t‖ ^ 2 / r :=
  ⟨sila_smer hm hω r t F hF, (sila hm hr ω t F hF).2⟩

example := povzetek_sila (m := 1) (r := 1) (ω := 1) (by norm_num) (by norm_num) (by norm_num) 0 _ rfl

/-- Povzetek: brez sile je pot premica po tangenti.
trditev: FIZ-SS-2/enakomerno-krozenje#povzetek-brez-sile
besedilo: »Brez te sile telo nadaljuje premo po tangenti.« -/
theorem povzetek_brez_sile {x w : ℝ → ℂ} {r ω s : ℝ} (hx : ∀ t, HasDerivAt x (w t) t) (hw : ∀ t, HasDerivAt w 0 t)
    (h0 : x 0 = lega r ω s) (h1 : w 0 = hit r ω s) (t : ℝ) :
    x t - lega r ω s = t • hit r ω s ∧ inner ℝ (x t - lega r ω s) (lega r ω s) = 0 := by
  have a : x t - lega r ω s = t • hit r ω s := by
    rw [(napaka_radialno hx hw h0 h1 t).1, Complex.real_smul]; ring
  exact ⟨a, by rw [a, real_inner_smul_left, (pravokotno r ω s).1, mul_zero]⟩

example := povzetek_brez_sile (x := fun t : ℝ => lega 1 1 0 + t * hit 1 1 0) (w := fun _ => hit 1 1 0) (r := 1) (ω := 1) (s := 0)
  (fun t => premo_zgled _ _ t) (fun t => hasDerivAt_const t _) (by simp) rfl 3

/-! ## Drugače -/

/-- Velikost hitrosti se spreminja po odvodu |w|² = 2⟨w, a⟩.
pomozno -/
theorem odvod_kvadrata {w : ℝ → ℂ} {a : ℂ} {t : ℝ} (h : HasDerivAt w a t) :
    HasDerivAt (fun t => ‖w t‖ ^ 2) (2 * inner ℝ (w t) a) t := h.norm_sq

/-- Drugače, na sliki: hitrost pravokotna na polmer, pospešek na polmeru proti središču, med seboj pravokotna; zato je odvod
kvadrata velikosti hitrosti 0.
trditev: FIZ-SS-2/enakomerno-krozenje#slika
besedilo: »Puščica $\vec v$ je vedno pravokotna na polmer, puščica $\vec a_r$ pa vedno leži na polmeru in kaže v središče. Obe puščici sta ves čas pravokotni druga na drugo. Zato pospešek hitrosti ne poveča in ne zmanjša, ampak jo le obrača.« -/
theorem slika {ω : ℝ} (hω : ω ≠ 0) (r t : ℝ) : inner ℝ (hit r ω t) (lega r ω t) = 0 ∧
    (∃ c : ℝ, 0 < c ∧ pos r ω t = c • (0 - lega r ω t)) ∧ inner ℝ (hit r ω t) (pos r ω t) = 0 ∧
      HasDerivAt (fun t => ‖hit r ω t‖ ^ 2) 0 t := by
  have a := pravokotno r ω t
  refine ⟨a.1, proti_zemlji hω r t, a.2, ?_⟩
  have := odvod_kvadrata (odvod_hitrosti r ω t)
  rwa [a.2, mul_zero] at this

example := slika (ω := 1) (by norm_num) 1 0

/-- Drugače, natančno: kotna hitrost.
trditev: FIZ-SS-2/enakomerno-krozenje#kotna
besedilo: »**Kotna hitrost.** Polmer, ki kaže na telo, se v času $t_0$ zavrti za poln kot $2\pi$. **Kotna hitrost** je $\omega = \dfrac{2\pi}{t_0}$, enota $\mathrm{rad/s}$, kar je isto kot $\mathrm{s^{-1}}$. Ker je $v = \dfrac{2\pi r}{t_0}$, velja $v = \omega r$.« -/
theorem kotna {r ω t₀ : ℝ} (hr : 0 < r) (ht : 0 < t₀) (hω : 0 < ω) (h : ω * t₀ = 2 * π) (t : ℝ) :
    ω = 2 * π / t₀ ∧ ob r t₀ = ω * r ∧ ‖hit r ω t‖ = ω * r := by
  have e : ω = 2 * π / t₀ := by rw [eq_div_iff ht.ne', h]
  exact ⟨e, by rw [ob, e]; ring, by rw [norma_hitrosti hr.le, abs_of_pos hω]⟩

example := kotna (r := 1) (ω := 2 * π) (t₀ := 1) (by norm_num) (by norm_num) (by positivity) (by ring) 0

/-- Drugače, natančno: v času Δ je lok dolg v·Δ; lega in hitrost se zavrtita za isti kot φ = ωΔ.
trditev: FIZ-SS-2/enakomerno-krozenje#isti-kot
besedilo: »V kratkem času $\Delta t$ telo prepotuje lok dolžine $v\,\Delta t$, polmer pa se zavrti za majhen kot $\varphi$. Za isti kot se zavrti tudi vektor hitrosti.« -/
theorem isti_kot {r : ℝ} (hr : 0 < r) (ω t Δ : ℝ) : ∫ s in t..(t + Δ), ‖hit r ω s‖ = ‖hit r ω t‖ * Δ ∧
    lega r ω (t + Δ) = cexp ((ω * Δ : ℝ) * I) * lega r ω t ∧ hit r ω (t + Δ) = cexp ((ω * Δ : ℝ) * I) * hit r ω t := by
  refine ⟨?_, zasuk r ω t Δ⟩
  simp only [norma_hitrosti hr.le, intervalIntegral.integral_const, smul_eq_mul]; ring

example := isti_kot (r := 1) (by norm_num) 1 0 1

/-- Drugače, natančno: podobnost da Δv/v = tetiva/r (natančno, tetiva namesto loka); količnik |Δv|/Δt gre k v²/r.
trditev: FIZ-SS-2/enakomerno-krozenje#podobna
besedilo: »Za zelo kratek $\Delta t$ sledi $a_r = \dfrac{\Delta v}{\Delta t} = \dfrac{v^2}{r}$.« -/
theorem podobna {r ω : ℝ} (hr : 0 < r) (hω : ω ≠ 0) (t : ℝ) :
    (∀ Δ, ‖hit r ω (t + Δ) - hit r ω t‖ / ‖hit r ω t‖ = ‖lega r ω (t + Δ) - lega r ω t‖ / r) ∧
      Filter.Tendsto (fun Δ : ℝ => ‖Δ⁻¹ • (hit r ω (t + Δ) - hit r ω t)‖) (nhdsWithin 0 {0}ᶜ) (nhds (‖hit r ω t‖ ^ 2 / r)) := by
  refine ⟨fun Δ => ?_, ?_⟩
  · have e : hit r ω (t + Δ) - hit r ω t = ω * I * (lega r ω (t + Δ) - lega r ω t) := by unfold hit; ring
    have hp : 0 < |ω| := abs_pos.2 hω
    rw [e, norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, norma_hitrosti hr.le]
    field_simp
  · rw [← velikost hr]
    exact ((hasDerivAt_iff_tendsto_slope_zero.1 (odvod_hitrosti r ω t))).norm

example := podobna (r := 1) (ω := 1) (by norm_num) (by norm_num) 0

/-- Drugače, natančno: druge oblike; pri istem t₀ je a sorazmeren z r, pri istem v z 1/r.
trditev: FIZ-SS-2/enakomerno-krozenje#druge-oblike
besedilo: »**Druge oblike.** Z $v = \omega r$ dobimo $a_r = \omega^2 r = \dfrac{4\pi^2 r}{t_0^2}$. Ali $a_r$ s polmerom raste ali pada, je odvisno od tega, kaj ostane enako. Pri enakem obhodnem času (na primer točke na isti vrteči se plošči) velja $a_r \propto r$. Pri enaki obodni hitrosti velja $a_r \propto \dfrac{1}{r}$.« -/
theorem druge_oblike {r t₀ ω v : ℝ} (hr : 0 < r) (hω : ω = 2 * π / t₀) (hv : v = ω * r) :
    rad v r = ω ^ 2 * r ∧ rad v r = 4 * π ^ 2 * r / t₀ ^ 2 ∧ (∀ c, 0 < c → rad (ob (c * r) t₀) (c * r) = c * rad (ob r t₀) r) ∧
      ∀ c, 0 < c → rad v (c * r) = rad v r / c := by
  have a : rad v r = ω ^ 2 * r := by unfold rad; rw [hv]; field_simp
  refine ⟨a, by rw [a, hω]; ring, fun c hc => ?_, fun c hc => ?_⟩
  · rw [rad_ob hr, rad_ob (mul_pos hc hr)]; ring
  · unfold rad; field_simp

example := (druge_oblike (r := 1) (t₀ := 1) (by norm_num) rfl rfl).2.2.1 2 (by norm_num)
example := (druge_oblike (r := 1) (t₀ := 1) (by norm_num) rfl rfl).2.2.2 2 (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: pospešek v smeri hitrosti (a = c·w, c > 0, w ≠ 0) poveča velikost hitrosti (odvod |w|² je pozitiven); pri
kroženju je v P (na vrhu, v smeri urinih kazalcev) hitrost v desno, velikost pa stalna.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz1-b
besedilo: »Puščica $B$ kaže po tangenti: to je smer hitrosti. Pospešek v smeri hitrosti bi telo pospeševal, pri enakomernem kroženju pa se velikost hitrosti ne spreminja.« -/
theorem kviz1_b {x : ℝ → ℂ} {c s : ℝ} (hc : 0 < c) (hs : x s ≠ 0) (h : HasDerivAt x (c • x s) s) {r w t : ℝ} (hr : 0 < r)
    (hw : 0 < w) (hP : lega r (-w) t = r * I) :
    (∃ d, 0 < d ∧ HasDerivAt (fun t => ‖x t‖ ^ 2) d s) ∧ hit r (-w) t = (w * r : ℝ) ∧ 0 < w * r ∧
      ∀ t', ‖hit r (-w) t'‖ = ‖hit r (-w) t‖ := by
  refine ⟨⟨_, ?_, odvod_kvadrata h⟩, ?_, by positivity, fun t' => by rw [norma_hitrosti hr.le, norma_hitrosti hr.le]⟩
  · rw [real_inner_smul_right, real_inner_self_eq_norm_sq]
    have := norm_pos_iff.2 hs
    positivity
  · exact (vrh (h := π / 2 / w) hP (by field_simp)).1

example := kviz1_b (x := fun t : ℝ => (1 : ℂ) + t * ((1 : ℝ) • (1 : ℂ))) (c := 1) (s := 0) (r := 1) (w := 1) (t := -(π / 2))
  (by norm_num) (by simp) ((premo_zgled 1 ((1 : ℝ) • (1 : ℂ)) 0).congr_deriv (by simp)) (by norm_num) (by norm_num) na_vrhu

/-- Preveri se 1: komponenta pospeška v smeri hitrosti je 0.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz1-d
besedilo: »Pospešek nima dela v smeri hitrosti, zato ni nagnjen naprej. Pri enakomernem kroženju je pravokoten na hitrost.« -/
theorem kviz1_d (r ω t : ℝ) : inner ℝ (hit r ω t) (pos r ω t) = 0 := (pravokotno r ω t).2

/-- Preveri se 1: v P = rI hitrost v desno, pospešek navzdol proti S.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz1
besedilo: »Hitrost kaže po tangenti ($B$), centripetalni pospešek pa vedno po polmeru proti središču $S$, torej navzdol ($C$).« -/
theorem kviz1 {r w t : ℝ} (hr : 0 < r) (hw : 0 < w) (hP : lega r (-w) t = r * I) :
    hit r (-w) t = (w * r : ℝ) ∧ pos r (-w) t = -((w ^ 2 * r : ℝ) * I) ∧ 0 < w * r ∧ 0 < w ^ 2 * r := by
  refine ⟨(vrh (h := π / 2 / w) hP (by field_simp)).1, ?_, by positivity, by positivity⟩
  rw [pos, hP]; push_cast; ring

example := kviz1 (r := 1) (w := 1) (t := -(π / 2)) (by norm_num) (by norm_num) na_vrhu

/-- Preveri se 2: velikost stalna, vektor pa se po pol obhoda obrne.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz2-stalna
besedilo: »Stalna je le velikost hitrosti. Sprememba smeri je tudi sprememba vektorja hitrosti.« -/
theorem kviz2_stalna {r ω h : ℝ} (hr : 0 < r) (hω : |ω| * h = π) (t : ℝ) :
    (∀ t', ‖hit r ω t'‖ = ‖hit r ω t‖) ∧ hit r ω (t + h) ≠ hit r ω t :=
  ⟨fun t' => (tangenta hr hω t' t).2.1, (tangenta hr hω t t).2.2.2⟩

example := kviz2_stalna (r := 1) (ω := 1) (h := π) (by norm_num) (by norm_num) 0

/-- Preveri se 2: pospešek je odvod vektorja hitrosti, velik v²/r, usmerjen proti središču.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz2
besedilo: »Pospešek opisuje spremembo vektorja hitrosti. Pri kroženju se spreminja smer, zato je pospešek $a_r = \dfrac{v^2}{r}$ usmerjen proti središču Zemlje.« -/
theorem kviz2 {r ω : ℝ} (hr : 0 < r) (hω : ω ≠ 0) (t : ℝ) : HasDerivAt (hit r ω) (pos r ω t) t ∧
    ‖pos r ω t‖ = ‖hit r ω t‖ ^ 2 / r ∧ ∃ c : ℝ, 0 < c ∧ pos r ω t = c • (0 - lega r ω t) :=
  ⟨odvod_hitrosti r ω t, velikost hr ω t, proti_zemlji hω r t⟩

example := kviz2 (r := 1) (ω := 1) (by norm_num) (by norm_num) 0

/-- Preveri se 3, napačen račun r/t₀ = 1,5·10²; prava hitrost je 2π-krat večja.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz3-polmer
besedilo: »Polmer si delil s časom. V enem obhodu Luna prepotuje cel obseg $2\pi r$, ne le $r$.« -/
theorem kviz3_polmer : |(4 * 10 ^ 8 / (30 * 86400) : ℝ) - 1.5 * 10 ^ 2| < 0.05 * 10 ^ 2 ∧
    ob (4 * 10 ^ 8) (30 * 86400) = 2 * π * (4 * 10 ^ 8 / (30 * 86400)) := by
  refine ⟨by rw [abs_lt]; norm_num, by unfold ob; ring⟩

/-- Preveri se 3, napačen račun πr/t₀ = 5·10²; pravi je dvakrat večji.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz3-pol
besedilo: »Uporabil si pol obsega $\pi r$. En obhod je cel obseg $2\pi r$.« -/
theorem kviz3_pol : |π * (4 * 10 ^ 8) / (30 * 86400) - 5 * 10 ^ 2| < 0.5 * 10 ^ 2 ∧
    ob (4 * 10 ^ 8) (30 * 86400) = 2 * (π * (4 * 10 ^ 8) / (30 * 86400)) := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by unfold ob; ring⟩

/-- Preveri se 3: 1 km/s je 1000 m/s.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz3-km
besedilo: »To je hitrost v $\mathrm{km/s}$. Odgovor vpiši v $\mathrm{m/s}$.« -/
theorem kviz3_km : |ob (4 * 10 ^ 5) (30 * 86400) - 1| < 0.5 ∧
    ob (4 * 10 ^ 8) (30 * 86400) = 1000 * ob (4 * 10 ^ 5) (30 * 86400) := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  refine ⟨by unfold ob; rw [abs_lt]; constructor <;> linarith, by unfold ob; ring⟩

/-- Preveri se 3: ocena hitrosti Lune (1000 na stotice), 970 m/s in 1,02 km/s z natančnejšima podatkoma.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz3
besedilo: »$v = \dfrac{2\pi r}{t_0} \approx \dfrac{2{,}5 \cdot 10^9\,\mathrm{m}}{2{,}6 \cdot 10^6\,\mathrm{s}} \approx 1000\,\mathrm{m/s}$. Račun s temi podatki da okoli $970\,\mathrm{m/s}$; z natančnima podatkoma iz tabele ($27{,}3$ dneva, $384\,000\,\mathrm{km}$) dobiš $1{,}02\,\mathrm{km/s}$.« -/
theorem kviz3 : |2 * π * (4 * 10 ^ 8) - 2.5 * 10 ^ 9| < 0.05 * 10 ^ 9 ∧ |(30 * 86400 : ℝ) - 2.6 * 10 ^ 6| < 0.05 * 10 ^ 6 ∧
    |(2.5 * 10 ^ 9 / (2.6 * 10 ^ 6) : ℝ) - 1000| < 50 ∧ |ob (4 * 10 ^ 8) (30 * 86400) - 970| < 5 ∧
    |ob 384000 (27.3 * 86400) - 1.02| < 0.005 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  unfold ob
  refine ⟨?_, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Preveri se 4, napačen račun πr/v = 45 min.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz4-pol
besedilo: »Uporabil si pot $\pi r$, to je pol obsega. En obhod je cel obseg $2\pi r$.« -/
theorem kviz4_pol : |π * (6.7 * 10 ^ 6) / 7800 / 60 - 45| < 0.5 ∧
    2 * π * (6.7 * 10 ^ 6) / 7800 = 2 * (π * (6.7 * 10 ^ 6) / 7800) := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by ring⟩

/-- Preveri se 4: 5400 s je 90 minut.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz4-sekunde
besedilo: »To je obhodni čas v sekundah. Deli s $60$, da dobiš minute.« -/
theorem kviz4_sekunde : |2 * π * (6.7 * 10 ^ 6) / 7800 - 5.4 * 10 ^ 3| < 0.05 * 10 ^ 3 ∧ (5.4 * 10 ^ 3 / 60 : ℝ) = 90 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by norm_num⟩

/-- Preveri se 4, napačen račun s polmerom v km in hitrostjo v m/s.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz4-km
besedilo: »Dobil si $5{,}4$ – premalo za sekunde in za minute. Polmer si vstavil v kilometrih, hitrost pa v metrih na sekundo. Najprej vse pretvori v metre in sekunde.« -/
theorem kviz4_km : |2 * π * 6700 / 7800 - 5.4| < 0.05 ∧ 2 * π * (6.7 * 10 ^ 6) / 7800 = 1000 * (2 * π * 6700 / 7800) := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by ring⟩

/-- Preveri se 4, isti napačen račun, deljen s 60.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz4-min
besedilo: »To je $5{,}4\,\mathrm{s}$, pretvorjenih v minute. Polmer si vstavil v kilometrih, hitrost pa v metrih na sekundo. Najprej vse pretvori v metre in sekunde.« -/
theorem kviz4_min : |2 * π * 6700 / 7800 - 5.4| < 0.05 ∧ (5.4 / 60 : ℝ) = 0.09 ∧ |2 * π * 6700 / 7800 / 60 - 0.09| < 0.005 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  refine ⟨?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Preveri se 4: obhodni čas iz v = 2πr/t₀.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz4
besedilo: »$t_0 = \dfrac{2\pi r}{v} = \dfrac{2\pi \cdot 6{,}7 \cdot 10^6\,\mathrm{m}}{7800\,\mathrm{m/s}} \approx 5400\,\mathrm{s} = 90\,\mathrm{min}$.« -/
theorem kviz4 (t₀ : ℝ) (ht : 0 < t₀) (h : 7800 = ob (6.7 * 10 ^ 6) t₀) :
    t₀ = 2 * π * (6.7 * 10 ^ 6) / 7800 ∧ |t₀ - 5400| < 50 ∧ (5400 / 60 : ℝ) = 90 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  unfold ob at h
  rw [eq_div_iff ht.ne'] at h
  have e : t₀ = 2 * π * (6.7 * 10 ^ 6) / 7800 := by rw [eq_div_iff (by norm_num)]; linarith
  refine ⟨e, ?_, by norm_num⟩
  rw [e, abs_lt]; constructor <;> linarith

example := kviz4 (2 * π * (6.7 * 10 ^ 6) / 7800) (by positivity) (by unfold ob; field_simp)

/-- Preveri se 5: isti t₀, večji polmer: daljša pot, večja hitrost, drugačen (večji) pospešek.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz5-enak
besedilo: »Pri enakem obhodnem času na večjem polmeru telo prepotuje daljšo pot, zato je hitrejše in pospešek se spremeni.« -/
theorem kviz5_enak {r r' t₀ : ℝ} (hr : 0 < r) (hrr : r < r') (ht : 0 < t₀) :
    2 * π * r < 2 * π * r' ∧ ob r t₀ < ob r' t₀ ∧ rad (ob r t₀) r < rad (ob r' t₀) r' := by
  have hp := Real.pi_pos
  have a : 2 * π * r < 2 * π * r' := mul_lt_mul_of_pos_left hrr (by positivity)
  refine ⟨a, div_lt_div_of_pos_right a ht, ?_⟩
  rw [rad_ob hr, rad_ob (hr.trans hrr)]
  exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hrr (by positivity)) (by positivity)

example := kviz5_enak (r := 1) (r' := 2) (t₀ := 1) (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 5: samo večji r (ista hitrost) bi dal polovico, hitrost pa se pri istem t₀ podvoji.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz5-manjsi
besedilo: »V $a_r = \dfrac{v^2}{r}$ si upošteval le večji $r$. Hitrost pa se pri enakem $t_0$ tudi podvoji.« -/
theorem kviz5_manjsi (v r t₀ : ℝ) : rad v (2 * r) = rad v r / 2 ∧ ob (2 * r) t₀ = 2 * ob r t₀ :=
  ⟨by unfold rad; rw [mul_comm, div_div], (otroka r t₀).1⟩

/-- Preveri se 5: samo kvadrat hitrosti bi dal 4, z 2r v imenovalcu je faktor 2.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz5-stirikrat
besedilo: »Hitrost se res podvoji in je na kvadrat, a pozabil si, da se podvoji tudi $r$ v imenovalcu.« -/
theorem kviz5_stirikrat (v r : ℝ) : rad (2 * v) r = 4 * rad v r ∧ rad (2 * v) (2 * r) = 2 * rad v r := by
  refine ⟨podvojis v r, ?_⟩
  unfold rad
  rw [show (2 * v) ^ 2 = 2 * (2 * v ^ 2) by ring, mul_div_mul_left _ _ two_ne_zero, mul_div_assoc]

/-- Preveri se 5: K₂ na 2r, K₁ na r, isti t₀.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz5
besedilo: »Kabini imata enak obhodni čas, zato je $K_2$ dvakrat hitrejša. Kvadrat hitrosti je štirikrat večji, polmer pa dvakrat: $a_r$ je $\dfrac{4}{2} = 2$-krat večji. Isto pove $a_r = \dfrac{4\pi^2 r}{t_0^2}$.« -/
theorem kviz5 {r : ℝ} (hr : 0 < r) (t₀ : ℝ) : ob (2 * r) t₀ = 2 * ob r t₀ ∧ ob (2 * r) t₀ ^ 2 = 4 * ob r t₀ ^ 2 ∧ (4 / 2 : ℝ) = 2 ∧
    rad (ob (2 * r) t₀) (2 * r) = 2 * rad (ob r t₀) r ∧ rad (ob r t₀) r = 4 * π ^ 2 * r / t₀ ^ 2 := by
  have a := (otroka r t₀).1
  exact ⟨a, by rw [a]; ring, by norm_num, by rw [a]; exact (kviz5_stirikrat _ _).2, rad_ob hr⟩

example := kviz5 (r := 1) (by norm_num) 1

/-- Preveri se 6: kamen v P = rI s hitrostjo v desno gre brez sile vodoravno v desno (višina ostane r).
trditev: FIZ-SS-2/enakomerno-krozenje#kviz6
besedilo: »V točki $P$ kaže hitrost po tangenti, v desno. Po 1. Newtonovem zakonu kamen brez vodoravne sile nadaljuje premo v tej smeri, po puščici $B$.« -/
theorem kviz6 {x w : ℝ → ℂ} {r k s : ℝ} (hr : 0 < r) (hk : 0 < k) (hP : lega r (-k) s = r * I) (hx : ∀ t, HasDerivAt x (w t) t)
    (hw : ∀ t, HasDerivAt w 0 t) (h0 : x 0 = lega r (-k) s) (h1 : w 0 = hit r (-k) s) (t : ℝ) :
    hit r (-k) s = (k * r : ℝ) ∧ 0 < k * r ∧ x t = r * I + t * (k * r : ℝ) ∧ (x t).im = r := by
  have a := (kviz1 hr hk hP).1
  have b := vrvica (r := r) (v := k * r) hx hw (h0.trans hP) (h1.trans a) t
  exact ⟨a, by positivity, b.1, b.2.2.1⟩

example := kviz6 (x := fun t : ℝ => lega 1 (-1) (-(π / 2)) + t * hit 1 (-1) (-(π / 2))) (w := fun _ => hit 1 (-1) (-(π / 2)))
  (r := 1) (k := 1) (s := -(π / 2)) (by norm_num) (by norm_num) na_vrhu (fun t => premo_zgled _ _ t)
  (fun t => hasDerivAt_const t _) (by simp) rfl 3

/-- Preveri se 7: pospeški in vrstni red; v/r je povsod 2.
trditev: FIZ-SS-2/enakomerno-krozenje#kviz7
besedilo: »Po $a_r = \dfrac{v^2}{r}$: $\dfrac{16}{2} = 8$, $\dfrac{4}{1} = 4$, $\dfrac{2{,}25}{0{,}75} = 3$ in $\dfrac{1}{0{,}5} = 2$ (vse v $\mathrm{m/s^2}$). Razmerje $\dfrac{v}{r}$ je pri vseh štirih enako, a hitrost šteje na kvadrat.« -/
theorem kviz7 : rad 4 2 = 16 / 2 ∧ rad 4 2 = 8 ∧ rad 2 1 = 4 ∧ rad 1.5 0.75 = 2.25 / 0.75 ∧ rad 1.5 0.75 = 3 ∧
    rad 1 0.5 = 1 / 0.5 ∧ rad 1 0.5 = 2 ∧ rad 1 0.5 < rad 1.5 0.75 ∧ rad 1.5 0.75 < rad 2 1 ∧ rad 2 1 < rad 4 2 ∧
    (4 / 2 : ℝ) = 2 ∧ (2 / 1 : ℝ) = 2 ∧ (1.5 / 0.75 : ℝ) = 2 ∧ (1 / 0.5 : ℝ) = 2 := by norm_num [rad]

end Evklid.Lekcije.FIZ_SS_2.EnakomernoKrozenje
