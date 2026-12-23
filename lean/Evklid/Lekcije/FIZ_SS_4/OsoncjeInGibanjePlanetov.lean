/-
vir: content/lessons/FIZ-SS-4/osoncje-in-gibanje-planetov.md
sha256: aa4f4611bd5dd66f7ef08576cc6820a29b41fcbbb7ebda7e7f19c0d4197dbf25
Model: količine so realna števila v osnovnih enotah SI (km = 1000 m, ura = 3600 s), razdalje planetov tudi v a.e. in časi v letih
(tam sta to enoti razdalje in obhodnega časa Zemlje). `Krozenje G M m r v T`: telo z maso m kroži po krožnici s polmerom r okoli
mase M; gravitacijska sila (Newtonov zakon) je centripetalna sila, obseg krožnice prevozi v času T. Iz tega je izpeljan tretji
Keplerjev zakon za krožnice; za elipse (velika polos a namesto r) je privzet kot T²/a³ = K z istim K za vsa telesa okoli istega
osrednjega telesa. Drugi zakon je izpeljan iz 2. Newtonovega zakona za poljubno silo proti Soncu v izhodišču (`Centralno`);
ploščina, ki jo opiše daljica, je integral ½(x·v_y − y·v_x). Najbližja in najbolj oddaljena točka sta na veliki osi, hitrost je tam
pravokotna na daljico. Kubni koren je potenca z eksponentom 1/3. »≈«, »približno«, »okoli« so meje napake polovice zadnjega zapisanega mesta.
Ni v Leanu: da so tiri elipse (1. Keplerjev zakon iz gravitacije), tretji zakon za elipse iz gravitacije, časovno povprečje razdalje na elipsi,
opis Osončja, meteoroidi, meteorji, kometi, letni časi, merjeni podatki (mase, razdalje, hitrosti Zemlje, dejanska višina
35 790 km), pomanjšani model Sonca, drsalka, simulacije, risbe in zgodbe.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_SS_4.OsoncjeInGibanjePlanetov

open Real

/-- kilometer -/
noncomputable def km : ℝ := 1000
/-- ura -/
noncomputable def ura : ℝ := 3600
/-- gravitacijska konstanta -/
noncomputable def G₀ : ℝ := 6.67 / 10 ^ 11
/-- masa Sonca -/
noncomputable def Ms : ℝ := 1.99 * 10 ^ 30
/-- masa Zemlje -/
noncomputable def Mz : ℝ := 5.97 * 10 ^ 24
/-- polmer Zemlje -/
noncomputable def Rz : ℝ := 6370 * km
/-- astronomska enota -/
noncomputable def ae : ℝ := 1.5 * 10 ^ 11

/-- Kroženje telesa z maso m okoli mase M: polmer r, hitrost v, obhodni čas T. -/
structure Krozenje (G M m r v T : ℝ) : Prop where
  hG : 0 < G
  hM : 0 < M
  hm : 0 < m
  hr : 0 < r
  hv : 0 < v
  hT : 0 < T
  sila : G * m * M / r ^ 2 = m * v ^ 2 / r
  obhod : v * T = 2 * π * r

/-- Gibanje pod vplivom sile proti izhodišču (Soncu): pospešek je −k(t)·(x, y). -/
structure Centralno (x y vx vy k : ℝ → ℝ) : Prop where
  dx : ∀ t, HasDerivAt x (vx t) t
  dy : ∀ t, HasDerivAt y (vy t) t
  dvx : ∀ t, HasDerivAt vx (-k t * x t) t
  dvy : ∀ t, HasDerivAt vy (-k t * y t) t

/-- Ploščina, ki jo med časoma s in t opiše daljica od izhodišča do telesa. -/
noncomputable def ploscina (x y vx vy : ℝ → ℝ) (s t : ℝ) : ℝ := ∫ τ in s..t, (x τ * vy τ - y τ * vx τ) / 2

/-- Hitrost, obhodni čas in tretji zakon za kroženje.
pomozno -/
theorem krog {G M m r v T : ℝ} (K : Krozenje G M m r v T) :
    v ^ 2 = G * M / r ∧ v = √(G * M / r) ∧ T = 2 * π * r / v ∧ T ^ 2 / r ^ 3 = 4 * π ^ 2 / (G * M) := by
  obtain ⟨hG, hM, hm, hr, hv, hT, s, o⟩ := K
  have e : v ^ 2 = G * M / r := by
    field_simp at s ⊢; linarith
  have t : T = 2 * π * r / v := by rw [eq_div_iff hv.ne']; linarith
  refine ⟨e, by rw [← e, sqrt_sq hv.le], t, ?_⟩
  rw [t, div_pow, e]; field_simp; ring

/-- Kroženje obstaja pri vsakem polmeru r > 0.
pomozno -/
theorem krog_je (G M m r : ℝ) (hG : 0 < G) (hM : 0 < M) (hm : 0 < m) (hr : 0 < r) :
    Krozenje G M m r (√(G * M / r)) (2 * π * r / √(G * M / r)) := by
  have hv : 0 < √(G * M / r) := sqrt_pos.mpr (by positivity)
  refine ⟨hG, hM, hm, hr, hv, by positivity, ?_, by field_simp⟩
  rw [sq_sqrt (by positivity)]; field_simp

/-- Telesi okoli istega osrednjega telesa imata enak količnik T²/r³.
pomozno -/
theorem kepler {G M m₁ m₂ r₁ r₂ v₁ v₂ T₁ T₂ : ℝ} (K₁ : Krozenje G M m₁ r₁ v₁ T₁) (K₂ : Krozenje G M m₂ r₂ v₂ T₂) :
    T₁ ^ 2 / r₁ ^ 3 = T₂ ^ 2 / r₂ ^ 3 := by rw [(krog K₁).2.2.2, (krog K₂).2.2.2]

/-- Kubni koren.
pomozno -/
theorem kubni (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : a ^ 3 = b ↔ a = b ^ (1 / 3 : ℝ) := by
  have e : (1 / 3 : ℝ) = ((3 : ℕ) : ℝ)⁻¹ := by norm_num
  rw [e]; constructor
  · rintro rfl; exact (pow_rpow_inv_natCast ha (by norm_num)).symm
  · rintro rfl; exact rpow_inv_natCast_pow hb (by norm_num)

/-- Meji iz kubov.
pomozno -/
theorem kub (r lo hi : ℝ) (hr : 0 ≤ r) (hh : 0 ≤ hi) (a : lo ^ 3 < r ^ 3) (b : r ^ 3 < hi ^ 3) : lo < r ∧ r < hi :=
  ⟨lt_of_pow_lt_pow_left₀ 3 hr a, lt_of_pow_lt_pow_left₀ 3 hh b⟩

/-- Potenca z eksponentom 2/3 na tretjo je kvadrat.
pomozno -/
theorem dve_tretjini (q : ℝ) (hq : 0 ≤ q) : (q ^ (2 / 3 : ℝ)) ^ 3 = q ^ 2 := by
  rw [← rpow_natCast, ← rpow_mul hq, ← rpow_natCast]; norm_num

/-- Meji za koren.
pomozno -/
theorem koren (a lo hi : ℝ) (h₀ : 0 ≤ lo) (h₁ : lo ^ 2 < a) (h₂ : a < hi ^ 2) (h₃ : 0 < hi) : lo < √a ∧ √a < hi :=
  ⟨(lt_sqrt h₀).mpr h₁, (sqrt_lt' h₃).mpr h₂⟩

/-- Meji za 4π².
pomozno -/
theorem pi4 : 39.4783 < 4 * π ^ 2 ∧ 4 * π ^ 2 < 39.4785 := by
  have a := pi_gt_d6
  have b := pi_lt_d6
  constructor <;> nlinarith

/-- Vrtilna količina na enoto mase je pri centralni sili stalna.
pomozno -/
theorem vrtilna {x y vx vy k : ℝ → ℝ} (C : Centralno x y vx vy k) (s t : ℝ) :
    x s * vy s - y s * vx s = x t * vy t - y t * vx t := by
  have hd : ∀ t, HasDerivAt (fun t => x t * vy t - y t * vx t) 0 t := fun t =>
    (((C.dx t).fun_mul (C.dvy t)).fun_sub ((C.dy t).fun_mul (C.dvx t))).congr_deriv (by ring)
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) s t

/-- Faktor nekrožnega tira: razdalja od središča je 1/nG. -/
noncomputable def nG (t : ℝ) : ℝ := 1 + cos t / 2
/-- Kot nekrožnega tira; odvod je (8/9)·nG². -/
noncomputable def nK (t : ℝ) : ℝ := t + 8 / 9 * sin t + 1 / 9 * (sin t * cos t)
/-- Hitrost nekrožnega tira, prva komponenta. -/
noncomputable def nVx (t : ℝ) : ℝ := sin t / 2 / nG t ^ 2 * cos (nK t) - 8 / 9 * nG t * sin (nK t)
/-- Hitrost nekrožnega tira, druga komponenta. -/
noncomputable def nVy (t : ℝ) : ℝ := sin t / 2 / nG t ^ 2 * sin (nK t) + 8 / 9 * nG t * cos (nK t)

/-- Nekrožno centralno gibanje: pri t = 0 je razdalja od središča 2/3 in hitrost 4/3, pri t = π pa 2 in 4/9.
pomozno -/
theorem centralno_nekrozno : Centralno (fun t => cos (nK t) / nG t) (fun t => sin (nK t) / nG t) nVx nVy
    (fun t => (8 / 9) ^ 2 * nG t ^ 4 - cos t / 2 / nG t - sin t ^ 2 / 2 / nG t ^ 2) := by
  have g0 : ∀ t, nG t ≠ 0 := fun t => ne_of_gt (by unfold nG; linarith [neg_one_le_cos t])
  have dg : ∀ t, HasDerivAt nG (-(sin t / 2)) t := fun t =>
    (((hasDerivAt_cos t).div_const 2).const_add 1).congr_deriv (by ring)
  have dk : ∀ t, HasDerivAt nK (8 / 9 * nG t ^ 2) t := fun t =>
    (((hasDerivAt_id' t).fun_add ((hasDerivAt_sin t).const_mul (8 / 9))).fun_add
      (((hasDerivAt_sin t).fun_mul (hasDerivAt_cos t)).const_mul (1 / 9))).congr_deriv (by
        unfold nG; linear_combination -(1 / 9) * sin_sq_add_cos_sq t)
  have dC := fun t => (hasDerivAt_cos _).comp t (dk t)
  have dS := fun t => (hasDerivAt_sin _).comp t (dk t)
  have dq := fun t => ((hasDerivAt_sin t).div_const 2).fun_div ((dg t).fun_pow 2) (pow_ne_zero 2 (g0 t))
  refine ⟨fun t => ((dC t).fun_div (dg t) (g0 t)).congr_deriv ?_, fun t => ((dS t).fun_div (dg t) (g0 t)).congr_deriv ?_,
    fun t => (((dq t).fun_mul (dC t)).fun_sub (((dg t).const_mul (8 / 9)).fun_mul (dS t))).congr_deriv ?_,
    fun t => (((dq t).fun_mul (dS t)).fun_add (((dg t).const_mul (8 / 9)).fun_mul (dC t))).congr_deriv ?_⟩ <;>
  · have := g0 t
    simp only [Function.comp, nVx, nVy]
    field_simp
    ring

/-- V točkah na veliki osi (razdalji r₁, r₂, hitrosti pravokotni na daljico) je r₁·v₁ = r₂·v₂; bližje je hitreje.
pomozno -/
theorem apsidi {x y vx vy k : ℝ → ℝ} (C : Centralno x y vx vy k) (t₁ t₂ r₁ r₂ v₁ v₂ : ℝ) (p₁ : x t₁ = r₁ ∧ y t₁ = 0)
    (h₁ : vx t₁ = 0 ∧ vy t₁ = v₁) (p₂ : x t₂ = -r₂ ∧ y t₂ = 0) (h₂ : vx t₂ = 0 ∧ vy t₂ = -v₂) : r₁ * v₁ = r₂ * v₂ := by
  have h := vrtilna C t₁ t₂
  rw [p₁.1, p₁.2, h₁.1, h₁.2, p₂.1, p₂.2, h₂.1, h₂.2] at h
  linarith

/-- Iz r₁·v₁ = r₂·v₂ in r₁ < r₂ sledi v₁ > v₂.
pomozno -/
theorem hitreje (r₁ r₂ v₁ v₂ : ℝ) (hr : 0 < r₁) (hv : 0 < v₂) (e : r₁ * v₁ = r₂ * v₂) (h : r₁ < r₂) : v₂ < v₁ := by
  by_contra c
  have a := mul_le_mul_of_nonneg_left (not_lt.mp c) hr.le
  have b := mul_lt_mul_of_pos_right h hv
  linarith

/-- Pri r₁·v₁ = r₂·v₂ (r₁, v₂ > 0) je bližja točka natanko tista z večjo hitrostjo.
pomozno -/
theorem blizje (r₁ r₂ v₁ v₂ : ℝ) (h₁ : 0 < r₁) (k₂ : 0 < v₂) (e : r₁ * v₁ = r₂ * v₂) :
    r₁ < r₂ ↔ v₂ < v₁ :=
  ⟨hitreje r₁ r₂ v₁ v₂ h₁ k₂ e, hitreje v₂ v₁ r₂ r₁ k₂ h₁ (by linarith)⟩

/-! ## Razlaga -/

/-- Centripetalna sila: pri enakomernem kroženju s kotno hitrostjo w > 0 po krožnici s polmerom r je pospešek usmerjen proti
središču, sila (2. Newtonov zakon) je −(m·v²/r)·(enotski vektor od središča), kjer je v = r·w velikost hitrosti.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#centripetalna
besedilo: »Sila proti središču je **centripetalna sila** $F_\mathrm{c} = \dfrac{m v^2}{r}$. Hitrost kamna je stalna, tir je krožnica« -/
theorem centripetalna (m r w : ℝ) (hr : 0 < r) (hw : 0 < w) (t : ℝ) :
    HasDerivAt (fun t => r * cos (w * t)) (-(r * w) * sin (w * t)) t ∧
    HasDerivAt (fun t => r * sin (w * t)) (r * w * cos (w * t)) t ∧
    √((-(r * w) * sin (w * t)) ^ 2 + (r * w * cos (w * t)) ^ 2) = r * w ∧
    ∃ ax ay, HasDerivAt (fun t => -(r * w) * sin (w * t)) ax t ∧ HasDerivAt (fun t => r * w * cos (w * t)) ay t ∧
      m * ax = -(m * (r * w) ^ 2 / r) * cos (w * t) ∧ m * ay = -(m * (r * w) ^ 2 / r) * sin (w * t) ∧
      √((m * ax) ^ 2 + (m * ay) ^ 2) = |m * (r * w) ^ 2 / r| := by
  have dw : HasDerivAt (fun t => w * t) w t := ((hasDerivAt_id' t).const_mul w).congr_deriv (mul_one w)
  have dc : HasDerivAt (fun t => cos (w * t)) (-sin (w * t) * w) t := (hasDerivAt_cos _).comp t dw
  have ds : HasDerivAt (fun t => sin (w * t)) (cos (w * t) * w) t := (hasDerivAt_sin _).comp t dw
  have p := sin_sq_add_cos_sq (w * t)
  refine ⟨(dc.const_mul r).congr_deriv (by ring), (ds.const_mul r).congr_deriv (by ring), ?_,
    -(r * w) * (cos (w * t) * w), r * w * (-sin (w * t) * w), ds.const_mul _, dc.const_mul _, by field_simp, by field_simp, ?_⟩
  · rw [show (-(r * w) * sin (w * t)) ^ 2 + (r * w * cos (w * t)) ^ 2 = (r * w) ^ 2 by linear_combination (r * w) ^ 2 * p,
      sqrt_sq (by positivity)]
  · have e₁ : m * (-(r * w) * (cos (w * t) * w)) = -(m * (r * w) ^ 2 / r) * cos (w * t) := by field_simp
    have e₂ : m * (r * w * (-sin (w * t) * w)) = -(m * (r * w) ^ 2 / r) * sin (w * t) := by field_simp
    rw [e₁, e₂, ← sqrt_sq_eq_abs]; congr 1
    linear_combination (m * (r * w) ^ 2 / r) ^ 2 * p

example := centripetalna 0.1 0.5 2 (by norm_num) (by norm_num) 1

/-- Elipsa z veliko polosjo a, malo polosjo b in goriščem (c, 0): razdalja točke tira od gorišča je a − c·cos φ, najmanjša a − c,
največja a + c; povprečje najmanjše in največje je a (to pomeni »povprečna razdalja«).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#velika-polos
besedilo: »Polovica najdaljšega premera elipse je **velika polos** $a$. Za planet je to povprečje najmanjše in največje razdalje od Sonca« -/
theorem velika_polos (a b c : ℝ) (hc : 0 ≤ c) (hca : c < a) (hb : b ^ 2 = a ^ 2 - c ^ 2) :
    (∀ φ, √((a * cos φ - c) ^ 2 + (b * sin φ) ^ 2) = a - c * cos φ) ∧ (∀ φ, a - c ≤ a - c * cos φ ∧ a - c * cos φ ≤ a + c) ∧
    ((a - c) + (a + c)) / 2 = a ∧ ((a - c) + (a + c)) = 2 * a := by
  refine ⟨fun φ => ?_, fun φ => ?_, by ring, by ring⟩
  · have h : 0 ≤ a - c * cos φ := by nlinarith [cos_le_one φ]
    rw [show (a * cos φ - c) ^ 2 + (b * sin φ) ^ 2 = (a - c * cos φ) ^ 2 by
      rw [mul_pow, hb]; linear_combination (a ^ 2 - c ^ 2) * sin_sq_add_cos_sq φ, sqrt_sq h]
  · constructor <;> nlinarith [cos_le_one φ, neg_one_le_cos φ]

example := velika_polos 5 4 3 (by norm_num) (by norm_num) (by norm_num)

/-- Drugi zakon: v enako dolgih časih d opiše daljica enaki ploščini, ne glede na začetek; od točk na veliki osi (razdalji r₁, r₂)
je hitrost večja natanko v tisti, ki je bližje Soncu.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#enake-ploscine
besedilo: »**4. Drugi zakon: enake ploščine.** Daljica od Sonca do planeta v enakih časih opiše enake ploščine. Blizu Sonca je ta daljica kratka. Da opiše enako ploščino, mora planet v istem času prepotovati daljši lok, torej se giblje hitreje.« -/
theorem enake_ploscine (x y vx vy k : ℝ → ℝ) (C : Centralno x y vx vy k) (t₁ t₂ r₁ r₂ v₁ v₂ : ℝ) (p₁ : x t₁ = r₁ ∧ y t₁ = 0)
    (h₁ : vx t₁ = 0 ∧ vy t₁ = v₁) (p₂ : x t₂ = -r₂ ∧ y t₂ = 0) (h₂ : vx t₂ = 0 ∧ vy t₂ = -v₂) (hr₁ : 0 < r₁)
    (hv₂ : 0 < v₂) :
    (∀ s t d, ploscina x y vx vy s (s + d) = ploscina x y vx vy t (t + d)) ∧ (r₁ < r₂ ↔ v₂ < v₁) := by
  refine ⟨fun s t d => ?_, blizje r₁ r₂ v₁ v₂ hr₁ hv₂ (apsidi C t₁ t₂ r₁ r₂ v₁ v₂ p₁ h₁ p₂ h₂)⟩
  have e : (fun τ => (x τ * vy τ - y τ * vx τ) / 2) = fun _ => (x 0 * vy 0 - y 0 * vx 0) / 2 := by
    funext τ; rw [vrtilna C τ 0]
  unfold ploscina
  rw [e]; simp

example := enake_ploscine _ _ _ _ _ centralno_nekrozno 0 π (2 / 3) 2 (4 / 3) (4 / 9) (by norm_num [nG, nK, nVx, nVy])
  (by norm_num [nG, nK, nVx, nVy]) (by norm_num [nG, nK, nVx, nVy]) (by norm_num [nG, nK, nVx, nVy])
  (by norm_num) (by norm_num)

/-- Zemlja: iz enakih ploščin (r₁·v₁ = r₂·v₂) ter razdalj 147,1 in 152,1 milijona km in hitrosti 30,3 km/s sledi hitrost v odsončju.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#odsoncje
besedilo: »V začetku julija je v **odsončju** in potuje z $29{,}3\,\mathrm{km/s}$.« -/
theorem odsoncje (v : ℝ) (e : 147.1 * 30.3 = 152.1 * v) : |v - 29.3| < 0.05 ∧ (147.1 : ℝ) < 152.1 ∧ v < 30.3 := by
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by norm_num, by linarith⟩

example := odsoncje (147.1 * 30.3 / 152.1) (by norm_num)

/-- Komet: v prisončju (r₁) je hitrejši kot v odsončju (r₂ > r₁); za isto ploščino r·s/2 potrebuje blizu daljši lok s.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#komet
besedilo: »Hiter je blizu Sonca, kjer je daljica Sonce–komet kratka in mora za enako ploščino prepotovati dolg lok. Daleč zunaj je počasen« -/
theorem komet (r₁ r₂ v₁ v₂ s₁ s₂ : ℝ) (h₁ : 0 < r₁) (h : r₁ < r₂) (hv : 0 < v₂) (hs : 0 < s₂) (zakon : r₁ * v₁ = r₂ * v₂)
    (ploscini : r₁ * s₁ / 2 = r₂ * s₂ / 2) : v₂ < v₁ ∧ s₂ < s₁ :=
  ⟨hitreje r₁ r₂ v₁ v₂ h₁ hv zakon h, hitreje r₁ r₂ s₁ s₂ h₁ hs (by linarith) h⟩

example := komet 1 60 60 1 60 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Tabela planetov: količnik T²/a³ na dve decimalki.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#tabela-planeti
besedilo: »| Merkur | 0,387 | 0,241 | 1,00 | | Zemlja | 1 | 1 | 1 | | Mars | 1,524 | 1,88 | 1,00 | | Jupiter | 5,20 | 11,86 | 1,00 | | Neptun | 30,1 | 165 | 1,00 |« -/
theorem tabela_planeti : ∀ p ∈ ([(0.387, 0.241), (1, 1), (1.524, 1.88), (5.20, 11.86), (30.1, 165)] : List (ℝ × ℝ)),
    |p.2 ^ 2 / p.1 ^ 3 - 1.00| < 0.005 := by
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl <;> norm_num [abs_lt]

example := tabela_planeti (1, 1) (by simp)

/-- Tretji zakon: za telesi okoli istega osrednjega telesa je T²/r³ enak (krožnica); dlje pomeni daljše leto, a T/r ni stalen:
Jupiter je 5,2-krat dlje, njegovo leto skoraj 12-krat daljše.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#tretji-zakon
besedilo: »Dlje ko je planet, daljše je njegovo leto, a ne sorazmerno. Jupiter je $5{,}2$-krat dlje od Zemlje, njegovo leto pa je skoraj $12$-krat daljše. Stalen je šele količnik $T^2/a^3$. To je **tretji Keplerjev zakon**: za vsa telesa, ki krožijo okoli istega osrednjega telesa, je količnik $T^2/a^3$ enak.« -/
theorem tretji_zakon (G M m₁ m₂ r₁ r₂ v₁ v₂ T₁ T₂ : ℝ) (K₁ : Krozenje G M m₁ r₁ v₁ T₁) (K₂ : Krozenje G M m₂ r₂ v₂ T₂) :
    T₁ ^ 2 / r₁ ^ 3 = T₂ ^ 2 / r₂ ^ 3 ∧ (r₁ < r₂ → T₁ < T₂ ∧ T₁ / r₁ < T₂ / r₂) ∧ (5.2 : ℝ) / 1 = 5.2 ∧
    |11.86 / 1 - (12 : ℝ)| < 0.5 ∧ (11.86 : ℝ) < 12 := by
  have e := kepler K₁ K₂
  have a := K₁.hr
  have b := K₂.hr
  have c := K₁.hT
  have d := K₂.hT
  refine ⟨e, fun h => ?_, by norm_num, by norm_num [abs_lt], by norm_num⟩
  have q : T₁ / r₁ < T₂ / r₂ := by
    apply lt_of_pow_lt_pow_left₀ 2 (by positivity)
    have e₁ : (T₁ / r₁) ^ 2 = T₁ ^ 2 / r₁ ^ 3 * r₁ := by field_simp
    have e₂ : (T₂ / r₂) ^ 2 = T₁ ^ 2 / r₁ ^ 3 * r₂ := by rw [e]; field_simp
    rw [e₁, e₂]; exact mul_lt_mul_of_pos_left h (by positivity)
  refine ⟨?_, q⟩
  calc T₁ = T₁ / r₁ * r₁ := by field_simp
    _ < T₂ / r₂ * r₂ := mul_lt_mul q h.le a (by positivity)
    _ = T₂ := by field_simp

example := (tretji_zakon 1 1 1 1 1 4 _ _ _ _ (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 1 1 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num))).2.1 (by norm_num)

/-- Premisli: v letih in a.e. (T²/a³ kot pri Zemlji, 1²/1³) je pri a = 4 obhodni čas T > 0 enak 8.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#stirikrat
besedilo: »$8$ let. V letih in a.e. je $T^2 = a^3$, torej $T^2 = 4^3 = 64$ in $T = 8$ let. Štirikrat dlje pomeni osemkrat daljše leto.« -/
theorem stirikrat (T : ℝ) (hT : 0 < T) (zakon : T ^ 2 / 4 ^ 3 = 1 ^ 2 / 1 ^ 3) : T ^ 2 = 4 ^ 3 ∧ (4 : ℝ) ^ 3 = 64 ∧ T = 8 := by
  have e : T ^ 2 = 64 := by norm_num at zakon; linarith
  refine ⟨by rw [e]; norm_num, by norm_num, ?_⟩
  nlinarith

example := stirikrat 8 (by norm_num) (by norm_num)

/-- Gravitacija kot centripetalna sila: masa m ≠ 0 se pokrajša.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#krajsanje
besedilo: »Pri kroženju gravitacija prevzame vlogo vrvice: je centripetalna sila. Ko izenačimo $\dfrac{G m M}{r^2} = \dfrac{m v^2}{r}$, se masa planeta $m$ pokrajša« -/
theorem krajsanje (G m M r v : ℝ) (hm : m ≠ 0) (hr : r ≠ 0) : G * m * M / r ^ 2 = m * v ^ 2 / r ↔ G * M / r = v ^ 2 := by
  constructor <;> intro h <;> field_simp at h ⊢ <;> linarith

example := krajsanje 1 2 3 4 5 (by norm_num) (by norm_num)

/-- Hitrost kroženja.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#hitrost-krozenja
besedilo: »$$v = \sqrt{\frac{G M}{r}}$$« -/
theorem hitrost_krozenja (G M m r v T : ℝ) (K : Krozenje G M m r v T) : v = √(G * M / r) := (krog K).2.1

example := hitrost_krozenja _ _ _ _ _ _ (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Bližji planet kroži hitreje; vstavimo v = 2πr/T in kvadriramo.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#vstavimo
besedilo: »Bližji planet kroži hitreje. Vstavimo še $v = \dfrac{2\pi r}{T}$ (obseg krožnice, deljen z obhodnim časom) in kvadriramo: $\dfrac{4\pi^2 r^2}{T^2} = \dfrac{G M}{r}$. Ko preuredimo, dobimo tretji Keplerjev zakon s konstanto:« -/
theorem vstavimo (G M m m' r r' v v' T T' : ℝ) (K : Krozenje G M m r v T) (K' : Krozenje G M m' r' v' T') :
    (r < r' → v' < v) ∧ v = 2 * π * r / T ∧ 4 * π ^ 2 * r ^ 2 / T ^ 2 = G * M / r ∧ T ^ 2 / r ^ 3 = 4 * π ^ 2 / (G * M) := by
  have hT := K.hT
  have a := K.hr
  have e : v = 2 * π * r / T := by rw [eq_div_iff hT.ne']; exact K.obhod
  refine ⟨fun h => ?_, e, ?_, (krog K).2.2.2⟩
  · rw [(krog K).2.1, (krog K').2.1]
    exact sqrt_lt_sqrt (by have := mul_pos K.hG K.hM; have := K'.hr; positivity)
      (div_lt_div_of_pos_left (mul_pos K.hG K.hM) a h)
  · rw [← (krog K).1, e]; ring

example := (vstavimo 1 1 1 1 1 4 _ _ _ _ (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 1 1 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num))).1 (by norm_num)

/-- Tretji Keplerjev zakon s konstanto (krožnica).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#kepler-konstanta
besedilo: »$$\frac{T^2}{r^3} = \frac{4\pi^2}{G M}$$« -/
theorem kepler_konstanta (G M m r v T : ℝ) (K : Krozenje G M m r v T) : T ^ 2 / r ^ 3 = 4 * π ^ 2 / (G * M) := (krog K).2.2.2

example := kepler_konstanta _ _ _ _ _ _ (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Količnik je odvisen le od M: enak za telesi z različnima masama m₁, m₂ okoli M in drugačen okoli M′ ≠ M; pri istem r je tudi T isti.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#le-masa
besedilo: »Na desni je le masa osrednjega telesa $M$. Zato imajo vsi planeti okoli Sonca en količnik, vsi sateliti okoli Zemlje pa drugega. Masa planeta ali satelita na obhodni čas ne vpliva.« -/
theorem le_masa (G M M' m₁ m₂ m₃ r₁ r₂ r₃ v₁ v₂ v₃ T₁ T₂ T₃ : ℝ) (K₁ : Krozenje G M m₁ r₁ v₁ T₁) (K₂ : Krozenje G M m₂ r₂ v₂ T₂)
    (K₃ : Krozenje G M' m₃ r₃ v₃ T₃) (h : M ≠ M') : T₁ ^ 2 / r₁ ^ 3 = T₂ ^ 2 / r₂ ^ 3 ∧ T₁ ^ 2 / r₁ ^ 3 ≠ T₃ ^ 2 / r₃ ^ 3 ∧
    (r₁ = r₂ → T₁ = T₂) := by
  refine ⟨kepler K₁ K₂, ?_, fun e => ?_⟩
  · rw [(krog K₁).2.2.2, (krog K₃).2.2.2]
    intro e
    have a := mul_pos K₁.hG K₁.hM
    have b := mul_pos K₃.hG K₃.hM
    rw [div_eq_div_iff a.ne' b.ne'] at e
    exact h (mul_left_cancel₀ K₁.hG.ne' (mul_left_cancel₀ (by positivity : 4 * π ^ 2 ≠ 0) e)).symm
  · subst e
    rw [(krog K₁).2.2.1, (krog K₂).2.2.1, (krog K₁).2.1, (krog K₂).2.1]

example := (le_masa 1 1 2 1 5 1 1 1 1 _ _ _ _ _ _ (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 1 5 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 2 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num)).2.2 rfl

/-! ## Primer 1: leto na Marsu -/

/-- Primer 1, obrazec: krožna tira Marsa in Zemlje okoli Sonca.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#mars-obrazec
besedilo: »Tretji Keplerjev zakon za dve telesi okoli Sonca: $\dfrac{T_\mathrm{M}^2}{a_\mathrm{M}^3} = \dfrac{T_\mathrm{Z}^2}{a_\mathrm{Z}^3}$« -/
theorem mars_obrazec (G M mm mz am az vm vz Tm Tz : ℝ) (Km : Krozenje G M mm am vm Tm) (Kz : Krozenje G M mz az vz Tz) :
    Tm ^ 2 / am ^ 3 = Tz ^ 2 / az ^ 3 := kepler Km Kz

example := mars_obrazec _ _ _ _ _ _ _ _ _ _ (krog_je 1 1 1 1.52 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Primer 1, 1. korak.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#mars-1
besedilo: »Za Zemljo je $T_\mathrm{Z} = 1$ leto in $a_\mathrm{Z} = 1\,\mathrm{a.e.}$, zato je desna stran enaka $1$. V letih in a.e. velja kar $T_\mathrm{M}^2 = a_\mathrm{M}^3$.« -/
theorem mars_1 (Tm am Tz az : ℝ) (ha : 0 < am) (hT : Tz = 1) (hz : az = 1) (zakon : Tm ^ 2 / am ^ 3 = Tz ^ 2 / az ^ 3) :
    Tz ^ 2 / az ^ 3 = 1 ∧ Tm ^ 2 = am ^ 3 := by
  have e : Tz ^ 2 / az ^ 3 = 1 := by rw [hT, hz]; norm_num
  refine ⟨e, ?_⟩
  rw [e, div_eq_one_iff_eq (by positivity)] at zakon
  exact zakon

example := mars_1 8 4 1 1 (by norm_num) rfl rfl (by norm_num)

/-- Primer 1, 2. korak: zaokroženo na tri decimalke (natančno 3,511808).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#mars-2
besedilo: »$a_\mathrm{M}^3 = 1{,}52^3 \approx 3{,}512$.« -/
theorem mars_2 : |(1.52 : ℝ) ^ 3 - 3.512| < 0.0005 := by norm_num [abs_lt]

/-- Primer 1, 3. korak: koren zaokrožene in nezaokrožene vrednosti, zaokroženo na tri decimalke.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#mars-3
besedilo: »Iščemo $T$, ne $T^2$, zato korenimo: $T_\mathrm{M} = \sqrt{3{,}512} \approx 1{,}874$ leta.« -/
theorem mars_3 (T : ℝ) (hT : 0 < T) (zakon : T ^ 2 = 1.52 ^ 3) : |√3.512 - 1.874| < 0.0005 ∧ T = √(1.52 ^ 3) ∧
    |T - 1.874| < 0.0005 := by
  have e : T = √(1.52 ^ 3) := by rw [← zakon, sqrt_sq hT.le]
  have k := koren 3.512 1.8740 1.8741 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have l := koren (1.52 ^ 3) 1.8739 1.8741 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← e] at l
  refine ⟨?_, e, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2, l.1, l.2]

example := mars_3 (√(1.52 ^ 3)) (sqrt_pos.mpr (by norm_num)) (sq_sqrt (by norm_num))

/-- Primer 1, 4. korak.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#mars-4
besedilo: »V dnevih: $1{,}874 \cdot 365{,}25 \approx 684$ dni.« -/
theorem mars_4 : |1.874 * 365.25 - (684 : ℝ)| < 0.5 := by norm_num [abs_lt]

/-- Primer 1, odgovor: iz a = 1,52 in iz natančnejšega a = 1,524 (T′).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#mars-5
besedilo: »Odgovor: leto na Marsu traja približno $1{,}87$ zemeljskega leta oziroma $684$ dni. Z natančnejšim podatkom $a_\mathrm{M} = 1{,}524\,\mathrm{a.e.}$ dobiš izmerjenih $687$ dni.« -/
theorem mars_5 (T T' : ℝ) (hT : 0 < T) (zakon : T ^ 2 = 1.52 ^ 3) (hT' : 0 < T') (zakon' : T' ^ 2 = 1.524 ^ 3) :
    |T - 1.87| < 0.005 ∧ |T * 365.25 - 684| < 0.5 ∧ |T' * 365.25 - 687| < 0.5 := by
  have l := koren (1.52 ^ 3) 1.8739 1.87399 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k := koren (1.524 ^ 3) 1.8813 1.8815 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← zakon, sqrt_sq hT.le] at l
  rw [← zakon', sqrt_sq hT'.le] at k
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2, l.1, l.2]

example := mars_5 (√(1.52 ^ 3)) (√(1.524 ^ 3)) (sqrt_pos.mpr (by norm_num)) (sq_sqrt (by norm_num)) (sqrt_pos.mpr (by norm_num))
  (sq_sqrt (by norm_num))

/-! ## Primer 2: hitrost Zemlje -/

/-- Primer 2, obrazec.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#zemlja-obrazec
besedilo: »Gravitacija je centripetalna sila: $\dfrac{G m M}{r^2} = \dfrac{m v^2}{r}$, zato $v = \sqrt{\dfrac{G M}{r}}$« -/
theorem zemlja_obrazec (G m M r v : ℝ) (hm : 0 < m) (hr : 0 < r) (hv : 0 < v) (sila : G * m * M / r ^ 2 = m * v ^ 2 / r) :
    v = √(G * M / r) := by
  rw [(krajsanje G m M r v hm.ne' hr.ne').mp sila, sqrt_sq hv.le]

example := zemlja_obrazec 1 2 4 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, 1. korak: zaokroženo na štiri mesta (natančno 1,32733).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#zemlja-1
besedilo: »Števec: $G M = 6{,}67\cdot10^{-11} \cdot 1{,}99\cdot10^{30} \approx 1{,}327\cdot10^{20}\,\mathrm{m^3/s^2}$.« -/
theorem zemlja_1 : G₀ * Ms = 6.67 / 10 ^ 11 * (1.99 * 10 ^ 30) ∧ |G₀ * Ms - 1.327 * 10 ^ 20| < 0.0005 * 10 ^ 20 := by
  norm_num [km, ura, G₀, Ms, Mz, Rz, ae, abs_lt]

/-- Primer 2, 2. korak: zaokroženo na tri mesta.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#zemlja-2
besedilo: »Delimo z razdaljo: $\dfrac{G M}{r} = \dfrac{1{,}327\cdot10^{20}}{1{,}50\cdot10^{11}} \approx 8{,}85\cdot10^{8}\,\mathrm{m^2/s^2}$.« -/
theorem zemlja_2 : |1.327 * 10 ^ 20 / (1.5 * 10 ^ 11) - (8.85 * 10 ^ 8 : ℝ)| < 0.005 * 10 ^ 8 ∧
    |G₀ * Ms / ae - 8.85 * 10 ^ 8| < 0.005 * 10 ^ 8 := by norm_num [km, ura, G₀, Ms, Mz, Rz, ae, abs_lt]

/-- Primer 2, 3. korak: zaokroženo na tri mesta; tudi iz nezaokroženih podatkov.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#zemlja-3
besedilo: »Korenimo: $v = \sqrt{8{,}85\cdot10^{8}} \approx 2{,}97\cdot10^{4}\,\mathrm{m/s}$.« -/
theorem zemlja_3 : |√(8.85 * 10 ^ 8) - (2.97 * 10 ^ 4 : ℝ)| < 0.005 * 10 ^ 4 ∧
    |√(G₀ * Ms / ae) - 2.97 * 10 ^ 4| < 0.005 * 10 ^ 4 := by
  have k := koren (8.85 * 10 ^ 8) 29740 29749 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have l := koren (G₀ * Ms / ae) 29740 29749 (by norm_num) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num)
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2, l.1, l.2]

/-- Primer 2, 4. korak: obseg krožnice, deljen z letom.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#zemlja-4
besedilo: »obseg tira $2\pi r$, deljen z letom ($3{,}156\cdot10^{7}\,\mathrm{s}$), da $2{,}99\cdot10^{4}\,\mathrm{m/s}$« -/
theorem zemlja_4 : |2 * π * ae / (3.156 * 10 ^ 7) - 2.99 * 10 ^ 4| < 0.005 * 10 ^ 4 ∧
    |365.25 * 24 * ura - 3.156 * 10 ^ 7| < 0.0005 * 10 ^ 7 := by
  have a := pi_gt_d6
  have b := pi_lt_d6
  constructor
  · rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]
    norm_num [km, ura, G₀, Ms, Mz, Rz, ae]; constructor <;> linarith
  · norm_num [km, ura, G₀, Ms, Mz, Rz, ae, abs_lt]

/-- Primer 2, odgovor iz podatkov naloge.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#zemlja-5
besedilo: »Odgovor: Zemlja potuje okoli Sonca s približno $30\,\mathrm{km/s}$, to je več kot $100\,000\,\mathrm{km/h}$.« -/
theorem zemlja_5 (m v : ℝ) (hm : 0 < m) (hv : 0 < v) (sila : G₀ * m * Ms / ae ^ 2 = m * v ^ 2 / ae) :
    |v - 30 * km| < 0.5 * km ∧ 100000 * (km / ura) < v := by
  have e := zemlja_obrazec G₀ m Ms ae v hm (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) hv sila
  have l := koren (G₀ * Ms / ae) 29740 29749 (by norm_num) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num)
  rw [← e] at l
  rw [abs_lt]
  norm_num [km, ura, G₀, Ms, Mz, Rz, ae]
  refine ⟨⟨?_, ?_⟩, ?_⟩ <;> linarith [l.1, l.2]

example := zemlja_5 1 (√(G₀ * Ms / ae)) (by norm_num) (sqrt_pos.mpr (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]))
  (krog_je G₀ Ms 1 ae (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae])).sila

/-! ## Primer 3: televizijski satelit -/

/-- Primer 3, obrazec: r³ iz obhodnega časa; višina je razdalja od središča brez polmera Zemlje.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#satelit-obrazec
besedilo: »$\dfrac{T^2}{r^3} = \dfrac{4\pi^2}{G M_\mathrm{Z}}$, zato $r^3 = \dfrac{G M_\mathrm{Z} T^2}{4\pi^2}$; višina $h = r - R_\mathrm{Z}$« -/
theorem satelit_obrazec (G M m r v T R h : ℝ) (K : Krozenje G M m r v T) (visina : r = R + h) :
    T ^ 2 / r ^ 3 = 4 * π ^ 2 / (G * M) ∧ r ^ 3 = G * M * T ^ 2 / (4 * π ^ 2) ∧ h = r - R := by
  have a := K.hG
  have b := K.hM
  have c := K.hr
  have e := (krog K).2.2.2
  refine ⟨e, ?_, by linarith⟩
  rw [div_eq_div_iff (by positivity) (by positivity)] at e
  rw [eq_div_iff (by positivity)]; linarith

example := satelit_obrazec _ _ _ 4 _ _ 1 3 (krog_je 1 1 1 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- Kub polmera tira pri obhodnem času 24 h.
pomozno -/
theorem r3 : 7.5295 * 10 ^ 22 < G₀ * Mz * (24 * ura) ^ 2 / (4 * π ^ 2) ∧
    G₀ * Mz * (24 * ura) ^ 2 / (4 * π ^ 2) < 7.5296 * 10 ^ 22 := by
  have p := pi4
  rw [lt_div_iff₀ (by linarith [p.1]), div_lt_iff₀ (by linarith [p.1])]
  norm_num [km, ura, G₀, Ms, Mz, Rz, ae]
  constructor <;> linarith [p.1, p.2]

/-- Primer 3, 1. korak: zaokroženo na štiri mesta.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#satelit-1
besedilo: »$G M_\mathrm{Z} \approx 3{,}982\cdot10^{14}\,\mathrm{m^3/s^2}$.« -/
theorem satelit_1 : |G₀ * Mz - 3.982 * 10 ^ 14| < 0.0005 * 10 ^ 14 := by norm_num [km, ura, G₀, Ms, Mz, Rz, ae, abs_lt]

/-- Primer 3, 2. korak: zaokroženo na štiri mesta.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#satelit-2
besedilo: »$T^2 = 86\,400^2 \approx 7{,}465\cdot10^{9}\,\mathrm{s^2}$.« -/
theorem satelit_2 : 24 * ura = 86400 ∧ |(24 * ura) ^ 2 - 7.465 * 10 ^ 9| < 0.0005 * 10 ^ 9 := by norm_num [km, ura, G₀, Ms, Mz, Rz, ae, abs_lt]

/-- Primer 3, 3. korak: zaokroženo na štiri oziroma tri mesta.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#satelit-3
besedilo: »V imenovalcu je $4\pi^2 \approx 39{,}48$, zato $r^3 = \dfrac{3{,}982\cdot10^{14} \cdot 7{,}465\cdot10^{9}}{39{,}48} \approx 7{,}53\cdot10^{22}\,\mathrm{m^3}$.« -/
theorem satelit_3 : |4 * π ^ 2 - 39.48| < 0.005 ∧
    |3.982 * 10 ^ 14 * (7.465 * 10 ^ 9) / 39.48 - (7.53 * 10 ^ 22 : ℝ)| < 0.005 * 10 ^ 22 ∧
    |G₀ * Mz * (24 * ura) ^ 2 / (4 * π ^ 2) - 7.53 * 10 ^ 22| < 0.005 * 10 ^ 22 := by
  have p := pi4
  have q := r3
  refine ⟨?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [p.1, p.2, q.1, q.2]

/-- Primer 3, 4. korak: kubni koren, zaokrožen na štiri mesta.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#satelit-4
besedilo: »Kubni koren: $r = \sqrt[3]{7{,}53\cdot10^{22}} \approx 4{,}223\cdot10^{7}\,\mathrm{m}$, torej $42\,230\,\mathrm{km}$« -/
theorem satelit_4 : |(7.53 * 10 ^ 22 : ℝ) ^ (1 / 3 : ℝ) - 4.223 * 10 ^ 7| < 0.0005 * 10 ^ 7 ∧ 4.223 * 10 ^ 7 = 42230 * km := by
  have h₀ : (0 : ℝ) ≤ (7.53 * 10 ^ 22 : ℝ) ^ (1 / 3 : ℝ) := by positivity
  have e := (kubni _ (7.53 * 10 ^ 22) h₀ (by norm_num)).mpr rfl
  have k := kub _ 42225001 42234999 h₀ (by norm_num) (by rw [e]; norm_num) (by rw [e]; norm_num)
  refine ⟨?_, by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]⟩
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

/-- Primer 3, 5. korak.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#satelit-5
besedilo: »Odštejemo polmer Zemlje: $h = 42\,230 - 6370 = 35\,860\,\mathrm{km}$.« -/
theorem satelit_5 : 42230 * km - Rz = 35860 * km := by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]

/-- Primer 3, odgovor iz podatkov naloge: obhodni čas 24 h.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#satelit-6
besedilo: »satelit mora krožiti približno $36\,000\,\mathrm{km}$ nad ekvatorjem« -/
theorem satelit_6 (m r v h : ℝ) (K : Krozenje G₀ Mz m r v (24 * ura)) (visina : r = Rz + h) :
    |h - 36000 * km| < 500 * km ∧ |h - 35860 * km| < 5 * km := by
  have e := (satelit_obrazec _ _ _ _ _ _ _ _ K visina).2.1
  have q := r3
  rw [← e] at q
  have k := kub r 42226000 42228000 K.hr.le (by norm_num) (by linarith [q.1]) (by linarith [q.2])
  rw [visina] at k
  simp only [abs_lt]
  norm_num [km, ura, G₀, Ms, Mz, Rz, ae] at k ⊢
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [k.1, k.2]

/-- Za vsak obhodni čas T > 0 obstaja krožni tir.
pomozno -/
theorem tir_je (G M m T : ℝ) (hG : 0 < G) (hM : 0 < M) (hm : 0 < m) (hT : 0 < T) :
    Krozenje G M m ((G * M * T ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ)) (2 * π * (G * M * T ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) / T) T := by
  have p : 0 < G * M * T ^ 2 / (4 * π ^ 2) := by positivity
  have hr : 0 < (G * M * T ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) := rpow_pos_of_pos p _
  have e := (kubni _ _ hr.le p.le).mpr rfl
  generalize (G * M * T ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) = r at hr e
  refine ⟨hG, hM, hm, hr, by positivity, hT, ?_, by field_simp⟩
  field_simp at e ⊢
  linarith

example := satelit_6 1 _ _ ((G₀ * Mz * (24 * ura) ^ 2 / (4 * π ^ 2)) ^ (1 / 3 : ℝ) - Rz)
  (tir_je G₀ Mz 1 (24 * ura) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae])) (by ring)

/-! ## Primer 4: sateliti GPS -/

/-- Primer 4, obrazec.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#gps-obrazec
besedilo: »Oba krožita okoli Zemlje: $\dfrac{T_\mathrm{GPS}^2}{r_\mathrm{GPS}^3} = \dfrac{T^2}{r^3}$, zato $r_\mathrm{GPS} = r \cdot \left(\dfrac{T_\mathrm{GPS}}{T}\right)^{2/3}$« -/
theorem gps_obrazec (G M m₁ m₂ r₁ r v₁ v T₁ T : ℝ) (K₁ : Krozenje G M m₁ r₁ v₁ T₁) (K : Krozenje G M m₂ r v T) :
    T₁ ^ 2 / r₁ ^ 3 = T ^ 2 / r ^ 3 ∧ r₁ = r * (T₁ / T) ^ (2 / 3 : ℝ) := by
  have e := kepler K₁ K
  have a := K₁.hr
  have b := K.hr
  have c := K₁.hT
  have d := K.hT
  refine ⟨e, ?_⟩
  have q : 0 ≤ T₁ / T := by positivity
  refine (pow_left_inj₀ a.le (by positivity) (by norm_num : (3 : ℕ) ≠ 0)).mp ?_
  rw [mul_pow, dve_tretjini _ q, div_pow]
  rw [div_eq_div_iff (by positivity) (by positivity)] at e
  field_simp
  linarith

example := gps_obrazec _ _ _ _ _ _ _ _ _ _ (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 1 1 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Primer 4, 1. korak.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#gps-1
besedilo: »Razmerje časov: $\dfrac{12\,\mathrm{h}}{24\,\mathrm{h}} = 0{,}5$. Ure se pokrajšajo, zato pretvarjanje v sekunde ni potrebno.« -/
theorem gps_1 : 12 * ura / (24 * ura) = 0.5 ∧ ∀ e : ℝ, e ≠ 0 → 12 * e / (24 * e) = 0.5 := by
  refine ⟨by norm_num [km, ura, G₀, Ms, Mz, Rz, ae], fun e he => ?_⟩
  rw [mul_div_mul_right _ _ he]; norm_num

example := gps_1.2 60 (by norm_num)

/-- Meji za 0,5^(2/3).
pomozno -/
theorem pol23 : 0.6299 < (0.5 : ℝ) ^ (2 / 3 : ℝ) ∧ (0.5 : ℝ) ^ (2 / 3 : ℝ) < 0.63 := by
  have e := dve_tretjini 0.5 (by norm_num)
  exact kub _ _ _ (by positivity) (by norm_num) (by rw [e]; norm_num) (by rw [e]; norm_num)

/-- Primer 4, 2. korak: zaokroženo na tri decimalke.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#gps-2
besedilo: »$(0{,}5)^{2/3} \approx 0{,}630$.« -/
theorem gps_2 : |(0.5 : ℝ) ^ (2 / 3 : ℝ) - 0.630| < 0.0005 := by
  rw [abs_lt]; constructor <;> linarith [pol23.1, pol23.2]

/-- Primer 4, izid iz podatkov: T_GPS = 12 h, r = 42 230 km pri 24 h; polmer 26 600 km, višina 20 200 km.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#gps-3
besedilo: »$r_\mathrm{GPS} \approx 26\,600\,\mathrm{km}$ in $h_\mathrm{GPS} \approx 26\,600\,\mathrm{km} - 6370\,\mathrm{km} \approx 20\,200\,\mathrm{km}$, točno toliko, kot piše v uvodu.« -/
theorem gps_3 (r₁ : ℝ) (h₁ : 0 < r₁) (zakon : (12 * ura) ^ 2 / r₁ ^ 3 = (24 * ura) ^ 2 / (42230 * km) ^ 3) :
    |42230 * km * 0.63 - 26600 * km| < 50 * km ∧ |r₁ - 26600 * km| < 50 * km ∧
    |26600 * km - Rz - 20200 * km| < 50 * km ∧ |r₁ - Rz - 20200 * km| < 50 * km := by
  have e : r₁ ^ 3 = (42230 * km) ^ 3 / 4 := by
    rw [div_eq_div_iff (by positivity) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae])] at zakon
    norm_num [km, ura, G₀, Ms, Mz, Rz, ae] at zakon ⊢; linarith
  have k := kub r₁ 26602000 26605000 h₁.le (by norm_num) (by rw [e]; norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by rw [e]; norm_num [km, ura, G₀, Ms, Mz, Rz, ae])
  simp only [abs_lt]
  norm_num [km, ura, G₀, Ms, Mz, Rz, ae]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [k.1, k.2]

example := gps_3 (42230 * km * (0.5 : ℝ) ^ (2 / 3 : ℝ)) (mul_pos (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by positivity)) (by
  rw [mul_pow (42230 * km), dve_tretjini 0.5 (by norm_num)]; norm_num [km, ura, G₀, Ms, Mz, Rz, ae])

/-! ## Pogoste napake -/

/-- Napaka 1: razlika med 152,1 in 147,1 milijona km je okoli 3 % razdalje.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#sprememba-razdalje
besedilo: »razdalja se čez leto spremeni le za okoli $3\,\%$« -/
theorem sprememba_razdalje : |(152.1 - 147.1) / 147.1 - (0.03 : ℝ)| < 0.005 ∧ |(152.1 - 147.1) / 152.1 - (0.03 : ℝ)| < 0.005 := by
  norm_num [abs_lt]

/-- Napaka 2: gorišče (c, 0), 0 < c < a; konca velike osi sta na razdaljah a − c in a + c; po zakonu ploščin (r·v stalno) je
hitrost na daljnem koncu manjša.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#gorisce
besedilo: »Sonce je v gorišču, zato je planet na eni strani tira bližje, na drugi dlje, in tam tudi počasnejši.« -/
theorem gorisce (a c v₁ v₂ : ℝ) (hc : 0 < c) (hca : c < a) (hv : 0 < v₂) (zakon : |a - c| * v₁ = |-a - c| * v₂) :
    |a - c| < |-a - c| ∧ v₂ < v₁ := by
  have e₁ : |a - c| = a - c := abs_of_pos (by linarith)
  have e₂ : |-a - c| = a + c := by rw [abs_of_neg (by linarith)]; ring
  rw [e₁, e₂] at zakon ⊢
  exact ⟨by linarith, hitreje _ _ v₁ v₂ (by linarith) hv zakon (by linarith)⟩

example := gorisce 2 1 3 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [abs_of_pos, abs_of_neg])

/-- Napaka 3: pri istem količniku T²/a³ da dvakratna razdalja √8-krat daljši čas.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#dvakrat-dlje
besedilo: »Pri planetih velja $T^2 \propto a^3$: dvakrat dlje pomeni $\sqrt{8} \approx 2{,}8$-krat daljše leto« -/
theorem dvakrat_dlje (T₁ T₂ a : ℝ) (h₁ : 0 < T₁) (h₂ : 0 < T₂) (ha : 0 < a) (zakon : T₁ ^ 2 / a ^ 3 = T₂ ^ 2 / (2 * a) ^ 3) :
    T₂ = √8 * T₁ ∧ |√8 - 2.8| < 0.05 ∧ T₂ ≠ 2 * T₁ := by
  have k := koren 8 2.82 2.83 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have e : T₂ ^ 2 = 8 * T₁ ^ 2 := by field_simp at zakon; linarith
  have f : T₂ = √8 * T₁ := by rw [← sqrt_sq h₂.le, e, sqrt_mul (by norm_num), sqrt_sq h₁.le]
  refine ⟨f, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], ?_⟩
  rw [f]; intro h
  have := mul_right_cancel₀ h₁.ne' h
  linarith [k.1]

example := dvakrat_dlje 1 (√8) 1 (by norm_num) (sqrt_pos.mpr (by norm_num)) (by norm_num) (by rw [sq_sqrt (by norm_num)]; norm_num)

/-- Napaka 4: večja masa satelita, večja sila, a isti pospešek G·M/r², ista hitrost in isti obhodni čas.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#tezji-satelit
besedilo: »Nanj res deluje večja gravitacijska sila, a ima tudi večjo maso; $m$ se pokrajša. Obhodni čas določata le masa osrednjega telesa in razdalja.« -/
theorem tezji_satelit (G M m₁ m₂ r v₁ v₂ T₁ T₂ : ℝ) (K₁ : Krozenje G M m₁ r v₁ T₁) (K₂ : Krozenje G M m₂ r v₂ T₂)
    (h : m₁ < m₂) : G * m₁ * M / r ^ 2 < G * m₂ * M / r ^ 2 ∧ G * m₁ * M / r ^ 2 / m₁ = G * m₂ * M / r ^ 2 / m₂ ∧ T₁ = T₂ ∧
    T₁ = 2 * π * r / √(G * M / r) := by
  have a := K₁.hG
  have b := K₁.hM
  have c := K₁.hr
  have d := K₁.hm
  have e := K₂.hm
  have t₁ : T₁ = 2 * π * r / √(G * M / r) := by rw [(krog K₁).2.2.1, ← (krog K₁).2.1]
  have t₂ : T₂ = 2 * π * r / √(G * M / r) := by rw [(krog K₂).2.2.1, ← (krog K₂).2.1]
  refine ⟨?_, by field_simp, by rw [t₁, t₂], t₁⟩
  exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left h a) b) (by positivity)

example := tezji_satelit 1 1 1 5 1 _ _ _ _ (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 1 5 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- Napaka 5: T²/r³ = 4π²/(G·M) je pri istem M isti, pri Soncu in Zemlji različna; T² = r³ (v letih in a.e.) za satelit ne velja:
v enotah, kjer je količnik za Sonce 1, ima okoli Zemlje vrednost M_S/M_Z ≠ 1.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#ista-konstanta
besedilo: »**»Ista konstanta za vse.«** Količnik $T^2/a^3$ je enak le za telesa okoli istega osrednjega telesa. Za satelite okoli Zemlje velja konstanta z maso Zemlje; »$T^2 = a^3$ v letih in a.e.« zanje ne velja.« -/
theorem ista_konstanta (m₁ m₂ m₃ r₁ r₂ r₃ v₁ v₂ v₃ T₁ T₂ T₃ : ℝ) (K₁ : Krozenje G₀ Mz m₁ r₁ v₁ T₁) (K₂ : Krozenje G₀ Mz m₂ r₂ v₂ T₂)
    (S : Krozenje G₀ Ms m₃ r₃ v₃ T₃) : T₁ ^ 2 / r₁ ^ 3 = T₂ ^ 2 / r₂ ^ 3 ∧ T₁ ^ 2 / r₁ ^ 3 = 4 * π ^ 2 / (G₀ * Mz) ∧
    T₁ ^ 2 / r₁ ^ 3 / (T₃ ^ 2 / r₃ ^ 3) = Ms / Mz ∧ Ms / Mz ≠ 1 := by
  refine ⟨kepler K₁ K₂, (krog K₁).2.2.2, ?_, by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]⟩
  rw [(krog K₁).2.2.2, (krog S).2.2.2]
  have a := K₁.hG
  have b := K₁.hM
  have c := S.hM
  have := pi_pos
  field_simp

example := ista_konstanta 1 5 1 1 2 1 _ _ _ _ _ _
  (krog_je G₀ Mz 1 1 (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num) (by norm_num))
  (krog_je G₀ Mz 5 2 (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num) (by norm_num))
  (krog_je G₀ Ms 1 1 (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num) (by norm_num))

/-! ## Povzetek -/

/-- Povzetek: drugi zakon (ploščine) in večja hitrost na bližnjem koncu velike osi, r₁·v₁ = r₂·v₂.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#povzetek-drugi
besedilo: »2. Keplerjev zakon: daljica Sonce–planet v enakih časih opiše enake ploščine; blizu Sonca je planet hitrejši.« -/
theorem povzetek_drugi (x y vx vy k : ℝ → ℝ) (C : Centralno x y vx vy k) (t₁ t₂ r₁ r₂ v₁ v₂ : ℝ) (p₁ : x t₁ = r₁ ∧ y t₁ = 0)
    (h₁ : vx t₁ = 0 ∧ vy t₁ = v₁) (p₂ : x t₂ = -r₂ ∧ y t₂ = 0) (h₂ : vx t₂ = 0 ∧ vy t₂ = -v₂) (hr₁ : 0 < r₁)
    (hv₂ : 0 < v₂) : (∀ s t d, ploscina x y vx vy s (s + d) = ploscina x y vx vy t (t + d)) ∧
    r₁ * v₁ = r₂ * v₂ ∧ (r₁ < r₂ ↔ v₂ < v₁) := by
  have h := enake_ploscine x y vx vy k C t₁ t₂ r₁ r₂ v₁ v₂ p₁ h₁ p₂ h₂ hr₁ hv₂
  exact ⟨h.1, apsidi C t₁ t₂ r₁ r₂ v₁ v₂ p₁ h₁ p₂ h₂, h.2⟩

example := povzetek_drugi _ _ _ _ _ centralno_nekrozno 0 π (2 / 3) 2 (4 / 3) (4 / 9) (by norm_num [nG, nK, nVx, nVy])
  (by norm_num [nG, nK, nVx, nVy]) (by norm_num [nG, nK, nVx, nVy]) (by norm_num [nG, nK, nVx, nVy])
  (by norm_num) (by norm_num)

/-- Povzetek: tretji zakon; v enotah, kjer ima Zemlja (r = az, T = Tz) čas 1 in razdaljo 1, je T² = a³.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#povzetek-tretji
besedilo: »3. Keplerjev zakon: $\dfrac{T^2}{a^3} = \dfrac{4\pi^2}{G M}$ je enak za vsa telesa okoli istega osrednjega telesa; za planete v letih in a.e. velja $T^2 = a^3$.« -/
theorem povzetek_tretji (G M m mz r az v vz T Tz : ℝ) (K : Krozenje G M m r v T) (Z : Krozenje G M mz az vz Tz) :
    T ^ 2 / r ^ 3 = 4 * π ^ 2 / (G * M) ∧ T ^ 2 / r ^ 3 = Tz ^ 2 / az ^ 3 ∧ (T / Tz) ^ 2 = (r / az) ^ 3 := by
  have e := kepler K Z
  have a := K.hr
  have b := Z.hr
  have c := Z.hT
  refine ⟨(krog K).2.2.2, e, ?_⟩
  rw [div_pow, div_pow, div_eq_div_iff (by positivity) (by positivity)]
  rw [div_eq_div_iff (by positivity) (by positivity)] at e
  linarith

example := povzetek_tretji _ _ _ _ _ _ _ _ _ _ (krog_je 1 1 1 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Povzetek: hitrost in obhodni čas sta pri istem r za masi m₁ in m₂ enaka.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#povzetek-gravitacija
besedilo: »Gravitacija $F_\mathrm{g} = \dfrac{G m M}{r^2}$ je centripetalna sila: $v = \sqrt{\dfrac{G M}{r}}$; masa krožečega telesa ne vpliva ne na hitrost ne na obhodni čas.« -/
theorem povzetek_gravitacija (G M m₁ m₂ r v₁ v₂ T₁ T₂ : ℝ) (K₁ : Krozenje G M m₁ r v₁ T₁) (K₂ : Krozenje G M m₂ r v₂ T₂) :
    G * m₁ * M / r ^ 2 = m₁ * v₁ ^ 2 / r ∧ v₁ = √(G * M / r) ∧ v₁ = v₂ ∧ T₁ = T₂ := by
  have e : v₁ = v₂ := by rw [(krog K₁).2.1, (krog K₂).2.1]
  exact ⟨K₁.sila, (krog K₁).2.1, e, by rw [(krog K₁).2.2.1, (krog K₂).2.2.1, e]⟩

example := povzetek_gravitacija 1 1 1 5 1 _ _ _ _ (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 1 5 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Sateliti Zemlje: višji tir je počasnejši, T raste hitreje kot r; podatki tabele (km, h: ISS, GPS, TV, Luna) dajo na 1,5 %
enake količnike T²/r³.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#tabela-sateliti
besedilo: »Višji tir je daljši, satelit pa se na njem giblje počasneje. Zato obhodni čas raste hitreje kot razdalja. Za vse štiri je količnik $T^2/r^3$ približno enak, ker vse drži ista Zemlja.« -/
theorem tabela_sateliti (G M m₁ m₂ r₁ r₂ v₁ v₂ T₁ T₂ : ℝ) (K₁ : Krozenje G M m₁ r₁ v₁ T₁) (K₂ : Krozenje G M m₂ r₂ v₂ T₂)
    (h : r₁ < r₂) : 2 * π * r₁ < 2 * π * r₂ ∧ v₂ < v₁ ∧ T₁ / r₁ < T₂ / r₂ ∧ T₁ ^ 2 / r₁ ^ 3 = T₂ ^ 2 / r₂ ^ 3 ∧
    ∀ p ∈ ([(6770, 92 / 60), (26600, 12), (42200, 24), (384000, 27.3 * 24)] : List (ℝ × ℝ)),
      |p.2 ^ 2 / p.1 ^ 3 / (24 ^ 2 / 42200 ^ 3) - 1| < 0.015 := by
  refine ⟨mul_lt_mul_of_pos_left h (by positivity), (vstavimo _ _ _ _ _ _ _ _ _ _ K₁ K₂).1 h,
    ((tretji_zakon _ _ _ _ _ _ _ _ _ _ K₁ K₂).2.1 h).2, kepler K₁ K₂, ?_⟩
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl <;> norm_num [abs_lt]

example := (tabela_sateliti 1 1 1 1 1 4 _ _ _ _ (krog_je 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 1 1 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num)).2.2.2.2 (26600, 12) (by simp)

/-! ## Preveri se -/

/-- Kviz 1: gorišče (c, 0) elipse s polosjo a (0 < c < a) je od koncev velike osi različno oddaljeno; pri krožnici (c = 0) ne.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#kviz-gorisce
besedilo: »Pri elipsi je Sonce v enem od gorišč, zato je planet enkrat bližje, drugič dlje.« -/
theorem kviz_gorisce (a c : ℝ) (hc : 0 < c) (hca : c < a) : |a - c| < |-a - c| ∧ |a - 0| = |-a - 0| := by
  refine ⟨?_, by simp⟩
  rw [abs_of_pos (by linarith), abs_of_neg (by linarith)]; linarith

example := kviz_gorisce 2 1 (by norm_num) (by norm_num)

/-- Kviz 3: pri isti ploščini r·s/2 v enakem času d ustreza krajši daljici daljši lok s in večja hitrost s/d.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#kviz-ploscine
besedilo: »Drugi Keplerjev zakon: blizu Sonca je daljica Sonce–Zemlja krajša, zato mora Zemlja v enakem času prepotovati daljši lok.« -/
theorem kviz_ploscine (r₁ r₂ s₁ s₂ d : ℝ) (h₁ : 0 < r₁) (h : r₁ < r₂) (hs : 0 < s₂) (hd : 0 < d)
    (ploscini : r₁ * s₁ / 2 = r₂ * s₂ / 2) : s₂ < s₁ ∧ s₂ / d < s₁ / d := by
  have e := hitreje r₁ r₂ s₁ s₂ h₁ hs (by linarith) h
  exact ⟨e, div_lt_div_of_pos_right e hd⟩

example := kviz_ploscine 147.1 152.1 152.1 147.1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4: masi 500 kg in 5000 kg na istem tiru.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#kviz-sila
besedilo: »Nanj deluje res desetkrat večja sila, a ima tudi desetkrat večjo maso. Pospešek je enak.« -/
theorem kviz_sila (G M r : ℝ) : G * 5000 * M / r ^ 2 = 10 * (G * 500 * M / r ^ 2) ∧ (5000 : ℝ) = 10 * 500 ∧
    G * 5000 * M / r ^ 2 / 5000 = G * 500 * M / r ^ 2 / 500 := by
  refine ⟨by ring, by norm_num, by ring⟩

/-- Kviz 4: večja sila in večja masa se pri pospešku F/m natanko izničita.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#kviz-pospesek
besedilo: »nanj deluje tudi večja sila. Oba učinka se natanko izničita.« -/
theorem kviz_pospesek (G M m₁ m₂ r : ℝ) (hG : 0 < G) (hM : 0 < M) (hr : 0 < r) (h₁ : 0 < m₁) (h : m₁ < m₂) :
    G * m₁ * M / r ^ 2 < G * m₂ * M / r ^ 2 ∧ G * m₁ * M / r ^ 2 / m₁ = G * m₂ * M / r ^ 2 / m₂ := by
  have h₂ : 0 < m₂ := h₁.trans h
  exact ⟨div_lt_div_of_pos_right (mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left h hG) hM) (by positivity), by field_simp⟩

example := kviz_pospesek 1 1 500 5000 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4, izid: satelita na istem tiru (500 kg, 5000 kg).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#kviz-satelita
besedilo: »V $\dfrac{T^2}{r^3} = \dfrac{4\pi^2}{G M}$ nastopa le masa Zemlje $M$; masa satelita se pokrajša.« -/
theorem kviz_satelita (G M r v₁ v₂ T₁ T₂ : ℝ) (K₁ : Krozenje G M 500 r v₁ T₁) (K₂ : Krozenje G M 5000 r v₂ T₂) :
    T₁ ^ 2 / r ^ 3 = 4 * π ^ 2 / (G * M) ∧ T₂ ^ 2 / r ^ 3 = 4 * π ^ 2 / (G * M) ∧ T₁ = T₂ :=
  ⟨(krog K₁).2.2.2, (krog K₂).2.2.2, (povzetek_gravitacija _ _ _ _ _ _ _ _ _ K₁ K₂).2.2.2⟩

example := kviz_satelita _ _ _ _ _ _ _ (krog_je 1 1 500 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (krog_je 1 1 5000 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Kviz 5: sorazmerni čas T = a = 5,2 (≈ 5) ne izpolni T² = a³; T = a (v letih in a.e.) ga izpolni le pri a = 1.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#jupiter-5
besedilo: »To bi veljalo, če bi bil obhodni čas sorazmeren z razdaljo. Velja $T^2 = a^3$.« -/
theorem jupiter_5 : |(5.2 : ℝ) - 5| < 0.5 ∧ (5.2 : ℝ) ^ 2 ≠ 5.2 ^ 3 ∧ ∀ a : ℝ, 0 < a → a ≠ 1 → a ^ 2 ≠ a ^ 3 := by
  refine ⟨by norm_num [abs_lt], by norm_num, fun a h0 h1 h => h1 ?_⟩
  have h2 : a ^ 2 * a = a ^ 2 * 1 := by linarith [pow_succ a 2]
  exact mul_left_cancel₀ (by positivity) h2

example := jupiter_5.2.2 5.2 (by norm_num) (by norm_num)

/-- Kviz 5: a² = 27,04 ≈ 27 ne izpolni T² = a³.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#jupiter-27
besedilo: »To je $a^2$. Zakon je $T^2 = a^3$, ne $T = a^2$.« -/
theorem jupiter_27 (T : ℝ) (zakon : T ^ 2 = 5.2 ^ 3) : |(5.2 : ℝ) ^ 2 - 27| < 0.5 ∧ T ≠ 5.2 ^ 2 := by
  refine ⟨by norm_num [abs_lt], ?_⟩
  rintro rfl; norm_num at zakon

example := jupiter_27 (√(5.2 ^ 3)) (sq_sqrt (by norm_num))

/-- Kviz 5: a³ = 140,608 ≈ 140 je T² in ne T.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#jupiter-140
besedilo: »To je $a^3$, torej $T^2$. Pozabil si koreniti.« -/
theorem jupiter_140 (T : ℝ) (zakon : T ^ 2 = 5.2 ^ 3) : |(5.2 : ℝ) ^ 3 - 140| < 5 ∧ T ≠ 5.2 ^ 3 := by
  refine ⟨by norm_num [abs_lt], ?_⟩
  rintro rfl; norm_num at zakon

example := jupiter_140 (√(5.2 ^ 3)) (sq_sqrt (by norm_num))

/-- Kviz 5, izid: 5,2³ = 140,608 (v lekciji zaokroženo na 140,6).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#jupiter
besedilo: »$T = \sqrt{5{,}2^3} \approx \sqrt{140{,}6} \approx 11{,}9$ leta, torej okoli $12$ let.« -/
theorem jupiter (T : ℝ) (hT : 0 < T) (zakon : T ^ 2 = 5.2 ^ 3) : T = √(5.2 ^ 3) ∧ |(5.2 : ℝ) ^ 3 - 140.6| < 0.05 ∧
    |√140.6 - 11.9| < 0.05 ∧ |T - 11.9| < 0.05 ∧ |T - 12| < 0.5 := by
  have k := koren 140.6 11.857 11.858 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have l := koren (5.2 ^ 3) 11.857 11.859 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have e : T = √(5.2 ^ 3) := by rw [← zakon, sqrt_sq hT.le]
  rw [← e] at l
  refine ⟨e, by norm_num [abs_lt], ?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2, l.1, l.2]

example := jupiter (√(5.2 ^ 3)) (sqrt_pos.mpr (by norm_num)) (sq_sqrt (by norm_num))

/-- Kviz 6: ∛8 = 2, vendar 2³ ≠ T² = 64.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#asteroid-2
besedilo: »To je kubni koren iz $T = 8$. Koreniti moraš $T^2 = 64$.« -/
theorem asteroid_2 : (8 : ℝ) ^ (1 / 3 : ℝ) = 2 ∧ (8 : ℝ) ^ 2 = 64 ∧ (2 : ℝ) ^ 3 ≠ 8 ^ 2 :=
  ⟨((kubni 2 8 (by norm_num) (by norm_num)).mp (by norm_num)).symm, by norm_num, by norm_num⟩

/-- Kviz 6: za a³ = T² s T = 8 (in za vsak T > 1) je a manjši od T.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#asteroid-8
besedilo: »Iz $a^3 = T^2$ sledi manjša vrednost.« -/
theorem asteroid_8 (a T : ℝ) (hT : 1 < T) (zakon : a ^ 3 = T ^ 2) : a < T := by
  apply lt_of_pow_lt_pow_left₀ 3 (by linarith)
  rw [zakon]
  have : 0 < T ^ 2 := by positivity
  nlinarith

example := asteroid_8 4 8 (by norm_num) (by norm_num)

/-- Kviz 6: √(8³) ≈ 22,6 (vlogi zamenjani) ne izpolni a³ = 64.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#asteroid-226
besedilo: »To je $\sqrt{8^3}$: zamenjal si vlogi $T$ in $a$.« -/
theorem asteroid_226 : |√(8 ^ 3) - (22.6 : ℝ)| < 0.05 ∧ √(8 ^ 3 : ℝ) ^ 2 = 8 ^ 3 ∧ √(8 ^ 3 : ℝ) ^ 3 ≠ 8 ^ 2 := by
  have k := koren (8 ^ 3) 22.62 22.63 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [abs_lt]; constructor <;> linarith [k.1, k.2], sq_sqrt (by norm_num), fun h => ?_⟩
  have := pow_lt_pow_left₀ k.1 (by norm_num) (n := 3) (by norm_num)
  rw [h] at this; norm_num at this

/-- Kviz 6, izid: a ≥ 0 iz a³ = T² pri T = 8; med a Marsa (1,524) in Jupitra (5,20).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#asteroid
besedilo: »$a^3 = T^2 = 64$, zato $a = \sqrt[3]{64} = 4\,\mathrm{a.e.}$ Asteroid kroži med tiroma Marsa in Jupitra.« -/
theorem asteroid (a : ℝ) (ha : 0 ≤ a) (zakon : a ^ 3 = 8 ^ 2) : a ^ 3 = 64 ∧ a = 64 ^ (1 / 3 : ℝ) ∧ a = 4 ∧ 1.524 < a ∧
    a < 5.2 := by
  have e : a ^ 3 = 64 := by rw [zakon]; norm_num
  have f := (kubni a 64 ha (by norm_num)).mp e
  have g := (kubni 4 64 (by norm_num) (by norm_num)).mp (by norm_num)
  have i : a = 4 := by rw [f, ← g]
  refine ⟨e, f, i, ?_, ?_⟩ <;> rw [i] <;> norm_num

example := asteroid 4 (by norm_num) (by norm_num)

/-- Kviz 7: 29,5^(3/2) = √(29,5³) ≈ 160; pravi a = T^(2/3).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#saturn-160
besedilo: »Eksponenta si zamenjal. Iz $a^3 = T^2$ sledi $a = T^{2/3}$, ne $T^{3/2}$.« -/
theorem saturn_160 (a T : ℝ) (ha : 0 ≤ a) (hT : 0 ≤ T) (zakon : a ^ 3 = T ^ 2) : a = T ^ (2 / 3 : ℝ) ∧
    |(29.5 : ℝ) ^ (3 / 2 : ℝ) - 160| < 0.5 ∧ (T = 29.5 → a ≠ T ^ (3 / 2 : ℝ)) := by
  have q : ((29.5 : ℝ) ^ (3 / 2 : ℝ)) ^ 2 = 29.5 ^ 3 := by
    rw [← rpow_natCast, ← rpow_mul (by norm_num), ← rpow_natCast]; norm_num
  have p : 0 ≤ (29.5 : ℝ) ^ (3 / 2 : ℝ) := by positivity
  have l : 160 < (29.5 : ℝ) ^ (3 / 2 : ℝ) := lt_of_pow_lt_pow_left₀ 2 p (by rw [q]; norm_num)
  have u : (29.5 : ℝ) ^ (3 / 2 : ℝ) < 160.3 := lt_of_pow_lt_pow_left₀ 2 (by norm_num) (by rw [q]; norm_num)
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, fun h e => ?_⟩
  · have r : (T ^ (2 / 3 : ℝ)) ^ 3 = a ^ 3 := by rw [dve_tretjini T hT, zakon]
    exact ((pow_left_inj₀ ha (rpow_nonneg hT _) (by norm_num)).mp r.symm)
  · have := asteroid_8 a T (by rw [h]; norm_num) zakon
    rw [e, h] at this; linarith

example := (saturn_160 (29.5 ^ (2 / 3 : ℝ)) 29.5 (by positivity) (by norm_num) (dve_tretjini _ (by norm_num))).2.2 rfl

/-- Kviz 7: √29,5 ≈ 5,43; pravi a je kubni koren iz T².
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#saturn-543
besedilo: »Iz obhodnega časa si izračunal kvadratni koren. Velja $a^3 = T^2$, torej $a = \sqrt[3]{T^2}$.« -/
theorem saturn_543 (a : ℝ) (ha : 0 ≤ a) (zakon : a ^ 3 = 29.5 ^ 2) : |√29.5 - 5.43| < 0.005 ∧ a = (29.5 ^ 2) ^ (1 / 3 : ℝ) ∧
    a ≠ √29.5 := by
  have k := koren 29.5 5.431 5.432 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [abs_lt]; constructor <;> linarith [k.1, k.2], (kubni a _ ha (by norm_num)).mp zakon, ?_⟩
  rintro rfl
  have := pow_lt_pow_left₀ k.2 (by positivity) (n := 3) (by norm_num)
  rw [zakon] at this; norm_num at this

example := saturn_543 ((29.5 ^ 2) ^ (1 / 3 : ℝ)) (by positivity) ((kubni _ _ (by positivity) (by norm_num)).mpr rfl)

/-- Kviz 7, izid: 29,5² = 870,25 (v lekciji zaokroženo na 870).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#saturn
besedilo: »$a = \sqrt[3]{T^2} = \sqrt[3]{29{,}5^2} \approx \sqrt[3]{870} \approx 9{,}55\,\mathrm{a.e.}$« -/
theorem saturn (a : ℝ) (ha : 0 ≤ a) (zakon : a ^ 3 = 29.5 ^ 2) : a = (29.5 ^ 2) ^ (1 / 3 : ℝ) ∧ |(29.5 : ℝ) ^ 2 - 870| < 0.5 ∧
    |(870 : ℝ) ^ (1 / 3 : ℝ) - 9.55| < 0.005 ∧ |a - 9.55| < 0.005 := by
  have k := kub a 9.547 9.548 ha (by norm_num) (by rw [zakon]; norm_num) (by rw [zakon]; norm_num)
  have h₀ : (0 : ℝ) ≤ (870 : ℝ) ^ (1 / 3 : ℝ) := by positivity
  have e := (kubni _ (870 : ℝ) h₀ (by norm_num)).mpr rfl
  have l := kub _ 9.5455 9.547 h₀ (by norm_num) (by rw [e]; norm_num) (by rw [e]; norm_num)
  refine ⟨(kubni a _ ha (by norm_num)).mp zakon, by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;>
    linarith [k.1, k.2, l.1, l.2]

example := saturn ((29.5 ^ 2) ^ (1 / 3 : ℝ)) (by positivity) ((kubni _ _ (by positivity) (by norm_num)).mpr rfl)

/-- Meji za √(G·M_Z/r) pri r = R_Z + 400 km.
pomozno -/
theorem iss : 7669 < √(G₀ * Mz / (Rz + 400 * km)) ∧ √(G₀ * Mz / (Rz + 400 * km)) < 7670 :=
  koren _ 7669 7670 (by norm_num) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num)

/-- Kviz 8: z r = h = 400 km dobiš približno 31,6 km/s; pravi r = R_Z + h.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#iss-316
besedilo: »Za $r$ si vzel samo višino. Gravitacijski zakon meri razdaljo od središča Zemlje: $r = R_\mathrm{Z} + h$.« -/
theorem iss_316 (r v m T h : ℝ) (hh : h = 400 * km) (hr : r = Rz + h) (K : Krozenje G₀ Mz m r v T) :
    |√(G₀ * Mz / (400 * km)) - 31.6 * km| < 0.05 * km ∧ v = √(G₀ * Mz / (Rz + h)) ∧ v ≠ √(G₀ * Mz / (400 * km)) := by
  have k := koren (G₀ * Mz / (400 * km)) 31551 31552 (by norm_num) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num)
  have e : v = √(G₀ * Mz / (Rz + h)) := by rw [(krog K).2.1, hr]
  refine ⟨?_, e, fun f => ?_⟩
  · rw [abs_lt]; norm_num [km, ura, G₀, Ms, Mz, Rz, ae] at k ⊢; constructor <;> linarith [k.1, k.2]
  · have := iss.2
    rw [← hh, ← e, f] at this; linarith [k.1]

example := iss_316 (Rz + 400 * km) _ 1 _ _ rfl rfl
  (krog_je G₀ Mz 1 (Rz + 400 * km) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]))

/-- Kviz 8: z r = R_Z dobiš približno 7,91 km/s; k polmeru je treba prišteti višino.
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#iss-791
besedilo: »Za $r$ si vzel samo polmer Zemlje. Prišteti moraš še višino $400\,\mathrm{km}$.« -/
theorem iss_791 (v m T : ℝ) (K : Krozenje G₀ Mz m (Rz + 400 * km) v T) : |√(G₀ * Mz / Rz) - 7.91 * km| < 0.005 * km ∧
    v ≠ √(G₀ * Mz / Rz) := by
  have k := koren (G₀ * Mz / Rz) 7906 7907 (by norm_num) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num)
  refine ⟨?_, fun f => ?_⟩
  · rw [abs_lt]; norm_num [km, ura, G₀, Ms, Mz, Rz, ae] at k ⊢; constructor <;> linarith [k.1, k.2]
  · have := iss.2
    rw [← (krog K).2.1, f] at this; linarith [k.1]

example := iss_791 _ 1 _
  (krog_je G₀ Mz 1 (Rz + 400 * km) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]))

/-- Kviz 8, izid iz podatkov naloge (natančneje 7669 m/s).
trditev: FIZ-SS-4/osoncje-in-gibanje-planetov#iss-izid
besedilo: »$r = 6370\,\mathrm{km} + 400\,\mathrm{km} = 6{,}77\cdot10^{6}\,\mathrm{m}$, $v = \sqrt{\dfrac{G M}{r}} = \sqrt{\dfrac{6{,}67\cdot10^{-11} \cdot 5{,}97\cdot10^{24}}{6{,}77\cdot10^{6}}}\,\mathrm{m/s} \approx 7670\,\mathrm{m/s} = 7{,}67\,\mathrm{km/s}$.« -/
theorem iss_izid (r v m T : ℝ) (hr : r = Rz + 400 * km) (K : Krozenje G₀ Mz m r v T) : r = 6.77 * 10 ^ 6 ∧
    v = √(G₀ * Mz / r) ∧ v = √(6.67 / 10 ^ 11 * (5.97 * 10 ^ 24) / (6.77 * 10 ^ 6)) ∧ |v - 7670| < 5 ∧ 7670 = 7.67 * km := by
  have e : r = 6.77 * 10 ^ 6 := by rw [hr]; norm_num [km, ura, G₀, Ms, Mz, Rz, ae]
  have f := (krog K).2.1
  have k := iss
  rw [← hr, ← f] at k
  refine ⟨e, f, by rw [f, e]; rfl, ?_, by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]⟩
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example := iss_izid (Rz + 400 * km) _ 1 _ rfl
  (krog_je G₀ Mz 1 (Rz + 400 * km) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]) (by norm_num) (by norm_num [km, ura, G₀, Ms, Mz, Rz, ae]))

end Evklid.Lekcije.FIZ_SS_4.OsoncjeInGibanjePlanetov
