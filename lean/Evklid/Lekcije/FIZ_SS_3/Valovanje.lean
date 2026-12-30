/-
vir: content/lessons/FIZ-SS-3/valovanje.md
sha256: 3c9fe068c5ac8df4a1cadfe7458a39e376c1afed9d7cbf092bba47f337af2064
Model: količine so realna števila v osnovnih enotah SI (m, s, Hz, m/s); cm, mm in MHz so faktorji `cm`, `mm`, `MHz`.
Vrh, ki ga izvir odda ob času s, se giblje enakomerno s hitrostjo c: njegova lega ob času t je `vrh c s t` = c(t − s).
`Val c lam nu t0`: izvir naredi nu nihajev na sekundo (nu·t0 = 1), lam je razdalja med vrhovoma, oddanima v razmiku
enega nihajnega časa; iz tega so izpeljani vsi obrazci za hitrost in valovno dolžino. Sinusno valovanje `har y0 nu c s t`
je nihanje y0·sin(2π·nu·t) z zamudo s/c na razdalji s od izvira. Interferenca je vsota dveh takih valov z enakim taktom;
ojačitev pomeni, da vala v točki ves čas nihata enako, oslabitev, da je vsota ves čas 0. Pri ≈ so dokazane meje na zapisana mesta.
Ni v Leanu: da hitrost določa sredstvo in frekvenco izvir (izkustveno; v izrekih je to pogoj »isti c« ali »isti nu«),
prečno in vzdolžno nihanje, zgoščine, višina človeka in potovanje sunka do stopal, meja ločljivosti ultrazvoka, da se
energija drugod v prostoru res pojavi, hitrosti v tkivih (podatki), usmerjanje snopa, zgodba o Youngu, analogija s stadionom, risbe, simulacija.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.Valovanje

open Real

/-! ## Osnove -/

/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 0.01
/-- Milimeter v metrih. -/
noncomputable def mm : ℝ := 0.001
/-- Predpona mega: megaherc v hercih. -/
noncomputable def MHz : ℝ := 1000000

/-- Lega vrha ob času t, če ga je izvir (v izhodišču) oddal ob času s in potuje s hitrostjo c. -/
noncomputable def vrh (c s t : ℝ) : ℝ := c * (t - s)

/-- Valovanje s hitrostjo c, valovno dolžino lam (razmik zaporednih vrhov), frekvenco nu in nihajnim časom t0. -/
structure Val (c lam nu t0 : ℝ) : Prop where
  c_poz : 0 < c
  nu_poz : 0 < nu
  nihaj : nu * t0 = 1
  razmik : ∀ s t, vrh c s t - vrh c (s + t0) t = lam

section
variable {c lam nu t0 : ℝ}

/-- pomozno -/
theorem Val.t0_enako (h : Val c lam nu t0) : t0 = 1 / nu := by
  have := h.nu_poz; rw [eq_div_iff this.ne']; linarith [h.nihaj]
/-- pomozno -/
theorem Val.t0_poz (h : Val c lam nu t0) : 0 < t0 := by
  have := h.nu_poz; rw [h.t0_enako]; positivity
/-- V enem nihajnem času se val premakne za eno valovno dolžino.
pomozno -/
theorem Val.premik (h : Val c lam nu t0) : c * t0 = lam := by
  rw [← h.razmik 0 0, vrh, vrh]; ring
/-- pomozno -/
theorem Val.lam_enako (h : Val c lam nu t0) : lam = c / nu := by
  rw [← h.premik, h.t0_enako]; ring
/-- pomozno -/
theorem Val.c_enako (h : Val c lam nu t0) : c = lam * nu := by
  have := h.nu_poz; rw [h.lam_enako]; field_simp
end

/-- Pri vsaki hitrosti in frekvenci tako valovanje obstaja.
pomozno -/
theorem obstaja (c nu : ℝ) (hc : 0 < c) (hn : 0 < nu) : Val c (c / nu) nu (1 / nu) :=
  ⟨hc, hn, by field_simp, fun s t => by rw [vrh, vrh]; ring⟩

/-- Odmik delca na razdalji s od izvira pri sinusnem valovanju. -/
noncomputable def har (y0 nu c s t : ℝ) : ℝ := y0 * sin (2 * π * nu * (t - s / c))
/-- Hitrost nihanja istega delca. -/
noncomputable def harV (y0 nu c s t : ℝ) : ℝ := y0 * (2 * π * nu) * cos (2 * π * nu * (t - s / c))

/-- `harV` je časovni odvod odmika.
pomozno -/
theorem har_odvod (y0 nu c s t : ℝ) : HasDerivAt (fun t => har y0 nu c s t) (harV y0 nu c s t) t := by
  have := ((((hasDerivAt_id' t).sub_const (s / c)).const_mul (2 * π * nu)).sin).const_mul y0
  exact this.congr_deriv (by rw [harV]; ring)

/-- Fazni zamik med točkama je 2π·Δs/λ.
pomozno -/
theorem faza (nu c s s' t : ℝ) (hc : c ≠ 0) (hn : nu ≠ 0) : 2 * π * nu * (t - s' / c) =
    2 * π * nu * (t - s / c) - (s' - s) / (c / nu) * (2 * π) := by
  field_simp; ring

/-- Vala iz istega takta v točki ves čas nihata enako natanko tedaj, ko je razlika poti celoštevilski večkratnik λ.
pomozno -/
theorem enako_int (y0 nu c s s' : ℝ) (hy : y0 ≠ 0) (hc : 0 < c) (hn : 0 < nu) :
    (∀ t, har y0 nu c s' t = har y0 nu c s t) ↔ ∃ n : ℤ, s' - s = n * (c / nu) := by
  have hl : 0 < c / nu := by positivity
  constructor
  · intro h
    have h1 := h (s / c + 1 / (4 * nu))
    rw [har, har, faza nu c s s' _ hc.ne' hn.ne',
      show 2 * π * nu * (s / c + 1 / (4 * nu) - s / c) = π / 2 by field_simp; ring,
      sin_pi_div_two_sub, sin_pi_div_two] at h1
    obtain ⟨n, hk⟩ := (cos_eq_one_iff _).1 (mul_left_cancel₀ hy h1)
    exact ⟨n, by rw [← div_eq_iff hl.ne']; exact (mul_right_cancel₀ (by positivity) hk).symm⟩
  · rintro ⟨n, hk⟩ t
    rw [har, har, faza nu c s s' _ hc.ne' hn.ne', hk, mul_div_cancel_right₀ _ hl.ne', sin_sub_int_mul_two_pi]

/-- Vsota valov je v točki ves čas nič natanko tedaj, ko je razlika poti (n + 1/2)λ.
pomozno -/
theorem nasprotno_int (y0 nu c s s' : ℝ) (hy : y0 ≠ 0) (hc : 0 < c) (hn : 0 < nu) :
    (∀ t, har y0 nu c s t + har y0 nu c s' t = 0) ↔ ∃ n : ℤ, s' - s = (n + 1 / 2) * (c / nu) := by
  have hl : 0 < c / nu := by positivity
  constructor
  · intro h
    have h1 := h (s / c + 1 / (4 * nu))
    rw [har, har, faza nu c s s' _ hc.ne' hn.ne',
      show 2 * π * nu * (s / c + 1 / (4 * nu) - s / c) = π / 2 by field_simp; ring,
      sin_pi_div_two_sub, sin_pi_div_two, ← mul_add] at h1
    have h2 : cos ((s' - s) / (c / nu) * (2 * π) - π) = 1 := by
      rw [cos_sub_pi]; have := (mul_eq_zero.1 h1).resolve_left hy; linarith
    obtain ⟨n, hk⟩ := (cos_eq_one_iff _).1 h2
    refine ⟨n, ?_⟩
    rw [← div_eq_iff hl.ne']
    exact mul_right_cancel₀ (b := 2 * π) (by positivity) (by linarith)
  · rintro ⟨n, hk⟩ t
    rw [har, har, faza nu c s s' _ hc.ne' hn.ne', hk, mul_div_cancel_right₀ _ hl.ne',
      show ∀ x : ℝ, x - ((n : ℝ) + 1 / 2) * (2 * π) = x - n * (2 * π) - π by intro x; ring, sin_sub_pi,
      sin_sub_int_mul_two_pi]
    ring

/-- Ojačitev in oslabitev pri nenegativni razliki poti.
pomozno -/
theorem interferenca (y0 nu c s s' : ℝ) (hy : y0 ≠ 0) (hc : 0 < c) (hn : 0 < nu) (hs : s ≤ s') :
    ((∀ t, har y0 nu c s' t = har y0 nu c s t) ↔ ∃ N : ℕ, s' - s = N * (c / nu)) ∧
      ((∀ t, har y0 nu c s t + har y0 nu c s' t = 0) ↔ ∃ N : ℕ, s' - s = (N + 1 / 2) * (c / nu)) := by
  have hl : 0 < c / nu := by positivity
  rw [enako_int y0 nu c s s' hy hc hn, nasprotno_int y0 nu c s s' hy hc hn]
  constructor <;> constructor
  · rintro ⟨n, h⟩
    have : (0 : ℝ) ≤ n := by
      by_contra hh; push Not at hh; nlinarith
    obtain ⟨N, rfl⟩ := Int.eq_ofNat_of_zero_le (by exact_mod_cast this : 0 ≤ n)
    exact ⟨N, by simpa using h⟩
  · rintro ⟨N, h⟩; exact ⟨N, by simpa using h⟩
  · rintro ⟨n, h⟩
    have h0 : (-1 : ℝ) < n := by
      by_contra hh; push Not at hh; nlinarith
    have h1 : (-1 : ℤ) < n := by exact_mod_cast h0
    obtain ⟨N, rfl⟩ := Int.eq_ofNat_of_zero_le (by omega : 0 ≤ n)
    exact ⟨N, by simpa using h⟩
  · rintro ⟨N, h⟩; exact ⟨N, by simpa using h⟩

/-! ## Razlaga -/

/-- Razlaga 1: palica udari 4-krat na sekundo, vrhova sta 5 cm narazen: med udarcema mine 0,25 s, vrh se v tem času
premakne za 5 cm, hitrost je 20 cm/s.
trditev: FIZ-SS-3/valovanje#kad
besedilo: »Med dvema udarcema mine četrt sekunde, $0{,}25\,\mathrm{s}$. V tem času se prejšnji vrh odmakne ravno toliko, da je za njim prostor za novega, torej $5\,\mathrm{cm}$. Hitrost vrhov je zato $\dfrac{5\,\mathrm{cm}}{0{,}25\,\mathrm{s}} = 20\,\mathrm{cm/s}$.« -/
theorem kad (c t0 : ℝ) (h : Val c (5 * cm) 4 t0) :
    t0 = 1 / 4 ∧ t0 = 0.25 ∧ c * t0 = 5 * cm ∧ c = 5 * cm / 0.25 ∧ 5 * cm / 0.25 = 20 * cm := by
  have h1 := h.t0_enako
  have h2 := h.c_enako
  exact ⟨h1, by rw [h1]; norm_num, h.premik, by rw [h2]; ring, by ring⟩

/-- pomozno -/
theorem kad_val : Val (20 * cm) (5 * cm) 4 0.25 := by
  have := obstaja (20 * cm) 4 (by norm_num [cm]) (by norm_num)
  norm_num [cm] at this ⊢; exact this

example := kad (20 * cm) 0.25 kad_val

/-- Razlaga 3: najmanjša razdalja med delcema z enakim odmikom in enako hitrostjo nihanja (velikost in smer) je c/ν, to
je razmik sosednjih vrhov.
trditev: FIZ-SS-3/valovanje#enako-stanje
besedilo: »Enako dobro je razdalja med katerima koli sosednjima delcema, ki sta v istem stanju nihanja: imata enak odmik in se gibljeta v isto smer.« -/
theorem enako_stanje (y0 nu c s t lam t0 : ℝ) (hy : y0 ≠ 0) (h : Val c lam nu t0) :
    IsLeast {d | 0 < d ∧ har y0 nu c (s + d) t = har y0 nu c s t ∧ harV y0 nu c (s + d) t = harV y0 nu c s t} lam := by
  have hc := h.c_poz; have hn := h.nu_poz
  rw [h.lam_enako]
  have hl : 0 < c / nu := by positivity
  have hp := pi_pos
  constructor
  · refine ⟨hl, ?_, ?_⟩
    · rw [har, har, faza nu c s (s + c / nu) t hc.ne' hn.ne', add_sub_cancel_left, div_self hl.ne', one_mul, sin_sub_two_pi]
    · rw [harV, harV, faza nu c s (s + c / nu) t hc.ne' hn.ne', add_sub_cancel_left, div_self hl.ne', one_mul, cos_sub_two_pi]
  · rintro d ⟨hd, h1, h2⟩
    have e1 := mul_left_cancel₀ hy h1
    have e2 := mul_left_cancel₀ (by positivity : y0 * (2 * π * nu) ≠ 0) h2
    rw [faza nu c s (s + d) t hc.ne' hn.ne', add_sub_cancel_left] at e1 e2
    have e3 : cos (d / (c / nu) * (2 * π)) = 1 := by
      generalize 2 * π * nu * (t - s / c) = x at e1 e2
      generalize d / (c / nu) * (2 * π) = y at e1 e2 ⊢
      have := cos_sub x (x - y)
      rw [sub_sub_cancel, e1, e2] at this
      rw [this]; linarith [sin_sq_add_cos_sq x]
    obtain ⟨n, hk⟩ := (cos_eq_one_iff _).1 e3
    have hk' : (n : ℝ) = d / (c / nu) := mul_right_cancel₀ (by positivity) hk
    have h0 : (0 : ℝ) < n := by rw [hk']; positivity
    have h1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.cast_pos.1 h0
    rw [hk', le_div_iff₀ hl] at h1; linarith

example := enako_stanje 1 4 (20 * cm) 0 0 _ _ (by norm_num) kad_val

/-- Razlaga 3: nihajni čas je obratna vrednost frekvence; pri 4 Hz 0,25 s.
trditev: FIZ-SS-3/valovanje#nihajni-cas
besedilo: »**Nihajni čas** $t_0 = \dfrac{1}{\nu}$ je čas enega nihaja, v kadi $0{,}25\,\mathrm{s}$.« -/
theorem nihajni_cas (c lam nu t0 : ℝ) (h : Val c lam nu t0) : t0 = 1 / nu ∧ (nu = 4 → t0 = 0.25) :=
  ⟨h.t0_enako, fun e => by rw [h.t0_enako, e]; norm_num⟩

example := (nihajni_cas _ _ _ _ kad_val).2 rfl

/-- Razlaga 4: v enem nihajnem času se vsak vrh premakne natanko za valovno dolžino.
trditev: FIZ-SS-3/valovanje#premik-za-lambda
besedilo: »v enem nihajnem času se val premakne natanko za eno valovno dolžino.« -/
theorem premik_za_lambda (c lam nu t0 s t : ℝ) (h : Val c lam nu t0) : vrh c s (t + t0) - vrh c s t = lam := by
  rw [← h.premik, vrh, vrh]; ring

example := premik_za_lambda _ _ _ _ 0 1 kad_val

/-- Razlaga 4: hitrost valovanja iz valovne dolžine in nihajnega časa.
trditev: FIZ-SS-3/valovanje#hitrost-iz-nihajnega-casa
besedilo: »$$c = \frac{\lambda}{t_0}$$« -/
theorem hitrost_iz_nihajnega_casa (c lam nu t0 : ℝ) (h : Val c lam nu t0) : c = lam / t0 := by
  rw [eq_div_iff h.t0_poz.ne', h.premik]

example := hitrost_iz_nihajnega_casa _ _ _ _ kad_val

/-- Razlaga 4: hitrost valovanja je valovna dolžina krat frekvenca.
trditev: FIZ-SS-3/valovanje#hitrost-iz-frekvence
besedilo: »$$c = \lambda \nu$$« -/
theorem hitrost_iz_frekvence (c lam nu t0 : ℝ) (h : Val c lam nu t0) : c = lam * nu := h.c_enako

example := hitrost_iz_frekvence _ _ _ _ kad_val

/-- Razlaga 4: obe obliki dasta za kad isto hitrost 20 cm/s.
trditev: FIZ-SS-3/valovanje#preizkus-kad
besedilo: »Preizkus na kadi: $5\,\mathrm{cm} \cdot 4\,\mathrm{Hz} = 20\,\mathrm{cm/s}$, enako kot zgoraj.« -/
theorem preizkus_kad : 5 * cm * 4 = 20 * cm ∧ 5 * cm * 4 = 5 * cm / 0.25 := ⟨by ring, by ring⟩

/-- Razlaga (premisli): v isti vodi (c = 20 cm/s) pri 8 udarcih na sekundo je razmik 2,5 cm, pol prejšnjega.
trditev: FIZ-SS-3/valovanje#dvojna-frekvenca-kad
besedilo: »Razmik se prepolovi: $\lambda = \dfrac{20\,\mathrm{cm/s}}{8\,\mathrm{Hz}} = 2{,}5\,\mathrm{cm}$.« -/
theorem dvojna_frekvenca_kad (lam t0 : ℝ) (h : Val (20 * cm) lam 8 t0) :
    lam = 20 * cm / 8 ∧ lam = 2.5 * cm ∧ lam = 5 * cm / 2 := by
  rw [h.lam_enako]; norm_num [cm]

example := dvojna_frekvenca_kad _ _ (obstaja (20 * cm) 8 (by norm_num [cm]) (by norm_num))

/-- Razlaga 5: pri dani hitrosti in frekvenci je valovna dolžina enolično c/ν.
trditev: FIZ-SS-3/valovanje#valovna-dolzina
besedilo: »Valovna dolžina se jima prilagodi, $\lambda = \dfrac{c}{\nu}$.« -/
theorem valovna_dolzina (c lam nu t0 : ℝ) (h : Val c lam nu t0) : lam = c / nu := h.lam_enako

example := valovna_dolzina _ _ _ _ kad_val

/-- Razlaga 6: enaka vala: če ves čas nihata enako, je vsota dvakrat večja (največji odmik 2y₀); vrh y₀ na dolini −y₀ da 0.
trditev: FIZ-SS-3/valovanje#vrh-na-vrhu
besedilo: »Pri dveh enakih valovih da vrh na vrhu dvakrat višji vrh, to je **ojačitev**. Vrh na dolini da odmik nič, to je **oslabitev**.« -/
theorem vrh_na_vrhu (y0 nu c s s' : ℝ) (h : ∀ t, har y0 nu c s' t = har y0 nu c s t) :
    (∀ t, har y0 nu c s t + har y0 nu c s' t = 2 * har y0 nu c s t) ∧ y0 + y0 = 2 * y0 ∧ y0 + -y0 = 0 :=
  ⟨fun t => by rw [h t]; ring, by ring, by ring⟩

example := vrh_na_vrhu 1 1 1 0 0 (fun _ => rfl)

/-- Razlaga 6 (tabela): pri razliki poti 0, λ, 2λ in vsakem Nλ vala nihata enako: ojačitev.
trditev: FIZ-SS-3/valovanje#tabela-ojacitev
besedilo: »| $0$, $\lambda$, $2\lambda$, … | vrh in vrh | ojačitev |« -/
theorem tabela_ojacitev (y0 nu c s : ℝ) (hc : 0 < c) (hn : 0 < nu) (N : ℕ) (t : ℝ) :
    har y0 nu c (s + N * (c / nu)) t = har y0 nu c s t ∧
      har y0 nu c s t + har y0 nu c (s + N * (c / nu)) t = 2 * har y0 nu c s t := by
  have hl : 0 < c / nu := by positivity
  have e : har y0 nu c (s + N * (c / nu)) t = har y0 nu c s t := by
    rw [har, har, faza nu c s _ t hc.ne' hn.ne', add_sub_cancel_left, mul_div_cancel_right₀ _ hl.ne', sin_sub_nat_mul_two_pi]
  exact ⟨e, by rw [e]; ring⟩

example := tabela_ojacitev 1 4 (20 * cm) 0 (by norm_num [cm]) (by norm_num) 2 0

/-- Razlaga 6 (tabela): pri razliki poti λ/2, 3λ/2 in vsakem (N + 1/2)λ sta odmika nasprotna: oslabitev.
trditev: FIZ-SS-3/valovanje#tabela-oslabitev
besedilo: »| $\frac{1}{2}\lambda$, $\frac{3}{2}\lambda$, … | vrh in dolina | oslabitev |« -/
theorem tabela_oslabitev (y0 nu c s : ℝ) (hc : 0 < c) (hn : 0 < nu) (N : ℕ) (t : ℝ) :
    har y0 nu c (s + (N + 1 / 2) * (c / nu)) t = -har y0 nu c s t ∧
      har y0 nu c s t + har y0 nu c (s + (N + 1 / 2) * (c / nu)) t = 0 := by
  have hl : 0 < c / nu := by positivity
  have e : har y0 nu c (s + (N + 1 / 2) * (c / nu)) t = -har y0 nu c s t := by
    rw [har, har, faza nu c s _ t hc.ne' hn.ne', add_sub_cancel_left, mul_div_cancel_right₀ _ hl.ne',
      show ∀ x : ℝ, x - ((N : ℝ) + 1 / 2) * (2 * π) = x - N * (2 * π) - π by intro x; ring, sin_sub_pi,
      sin_sub_nat_mul_two_pi]
    ring
  exact ⟨e, by rw [e]; ring⟩

example := tabela_oslabitev 1 4 (20 * cm) 0 (by norm_num [cm]) (by norm_num) 1 0

/-- Razlaga 6 (premisli): dvakratna amplituda da štirikratno energijo k·x₀²/2.
trditev: FIZ-SS-3/valovanje#stirikratna-energija
besedilo: »Kjer je ojačitev, je amplituda dvakratna, energija pa štirikratna, ker je sorazmerna s kvadratom amplitude (kot pri nihalu, $W = \frac{1}{2} k x_0^2$)« -/
theorem stirikratna_energija (k x0 : ℝ) : 1 / 2 * k * (2 * x0) ^ 2 = 4 * (1 / 2 * k * x0 ^ 2) := by ring

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: za ν > 0 je zveza c = λν enakovredna λ = c/ν.
trditev: FIZ-SS-3/valovanje#obrazec-lambda
besedilo: »$\lambda = \dfrac{c}{\nu}$« -/
theorem obrazec_lambda (c lam nu : ℝ) (hn : 0 < nu) : c = lam * nu ↔ lam = c / nu := by
  rw [eq_div_iff hn.ne', eq_comm]

example := obrazec_lambda 5 4 1.25 (by norm_num)

/-- Primer 1, korak 1: megaherc je milijon hercev.
trditev: FIZ-SS-3/valovanje#pretvorba-mega
besedilo: »Predpono pretvorimo, ker mega pomeni milijon: $3\,\mathrm{MHz} = 3 \cdot 10^{6}\,\mathrm{Hz}$.« -/
theorem pretvorba_mega : 3 * MHz = 3 * 10 ^ 6 := by norm_num [MHz]

/-- Primer 1, korak 2: ultrazvok 3 MHz pri 1540 m/s.
trditev: FIZ-SS-3/valovanje#trebuh-valovna-dolzina
besedilo: »$\lambda = \dfrac{1540\,\mathrm{m/s}}{3 \cdot 10^{6}\,\mathrm{Hz}} \approx 5{,}1 \cdot 10^{-4}\,\mathrm{m}$.« -/
theorem trebuh_valovna_dolzina (lam t0 : ℝ) (h : Val 1540 lam (3 * MHz) t0) :
    lam = 1540 / (3 * 10 ^ 6) ∧ |lam - 5.1 * 10 ^ (-4 : ℤ)| < 0.05 * 10 ^ (-4 : ℤ) := by
  rw [h.lam_enako, abs_lt]; norm_num [MHz]

/-- pomozno -/
theorem mega_poz (x : ℝ) (h : 0 < x) : 0 < x * MHz := by unfold MHz; positivity

example := trebuh_valovna_dolzina _ _ (obstaja 1540 (3 * MHz) (by norm_num) (mega_poz _ (by norm_num)))

/-- Primer 1, korak 3: v milimetrih približno 0,51 mm, torej okoli pol milimetra.
trditev: FIZ-SS-3/valovanje#trebuh-milimetri
besedilo: »V milimetrih, ki si jih lažje predstavljamo: $\lambda \approx 0{,}51\,\mathrm{mm}$.« -/
theorem trebuh_milimetri (lam t0 : ℝ) (h : Val 1540 lam (3 * MHz) t0) :
    |lam / mm - 0.51| < 0.005 ∧ |lam / mm - 0.5| < 0.05 := by
  rw [h.lam_enako, abs_lt, abs_lt]; norm_num [MHz, mm]

example := trebuh_milimetri _ _ (obstaja 1540 (3 * MHz) (by norm_num) (mega_poz _ (by norm_num)))

/-- Primer 2: n nihajev v času t (n·t₀ = t) da frekvenco n/t; hitrost je λν; vrh prepotuje dolžino l v času l/c.
trditev: FIZ-SS-3/valovanje#vrv-obrazci
besedilo: »$\nu = \dfrac{\text{število nihajev}}{t}$, $c = \lambda \nu$, $t_1 = \dfrac{l}{c}$« -/
theorem vrv_obrazci (c lam nu t0 n t l t1 : ℝ) (h : Val c lam nu t0) (ht : 0 < t) (hn : n * t0 = t)
    (hl : vrh c 0 t1 = l) : nu = n / t ∧ c = lam * nu ∧ t1 = l / c := by
  have hc := h.c_poz; have h0 := h.t0_poz
  refine ⟨?_, h.c_enako, ?_⟩
  · rw [eq_div_iff ht.ne', ← hn]; linear_combination n * h.nihaj
  · rw [eq_div_iff hc.ne', ← hl, vrh]; ring

/-- Vrv: ν = 2, λ = 1,5, c = 3.
pomozno -/
theorem vrv_val : Val 3 1.5 2 0.5 := by
  have := obstaja 3 2 (by norm_num) (by norm_num); norm_num at this ⊢; exact this

example := vrv_obrazci 3 1.5 2 0.5 12 6 9 3 vrv_val (by norm_num) (by norm_num) (by norm_num [vrh])

/-- Primer 2, korak 1: 12 nihajev v 6 s je 2 Hz.
trditev: FIZ-SS-3/valovanje#vrv-frekvenca
besedilo: »Vsak zamah je en nihaj roke, zato $\nu = \dfrac{12}{6\,\mathrm{s}} = 2\,\mathrm{Hz}$.« -/
theorem vrv_frekvenca (c lam nu t0 : ℝ) (h : Val c lam nu t0) (hn : 12 * t0 = 6) : nu = 12 / 6 ∧ nu = 2 := by
  have := h.nihaj
  have e : t0 = 1 / 2 := by linarith
  rw [e] at this; constructor <;> linarith

example := vrv_frekvenca _ _ _ _ vrv_val (by norm_num)

/-- Primer 2, korak 2: valovna dolžina 1,5 m in 2 Hz dasta 3 m/s.
trditev: FIZ-SS-3/valovanje#vrv-hitrost
besedilo: »$c = 1{,}5\,\mathrm{m} \cdot 2\,\mathrm{Hz} = 3\,\mathrm{m/s}$.« -/
theorem vrv_hitrost (c t0 : ℝ) (h : Val c 1.5 2 t0) : c = 1.5 * 2 ∧ c = 3 := by
  rw [h.c_enako]; norm_num

example := vrv_hitrost _ _ vrv_val

/-- Primer 2, korak 3: vrh s hitrostjo 3 m/s prepotuje 9 m v 3 s.
trditev: FIZ-SS-3/valovanje#vrv-cas
besedilo: »Vrh potuje enakomerno, zato $t_1 = \dfrac{9\,\mathrm{m}}{3\,\mathrm{m/s}} = 3\,\mathrm{s}$.« -/
theorem vrv_cas (t1 : ℝ) : vrh 3 0 t1 = 9 ↔ t1 = 9 / 3 ∧ t1 = 3 := by
  rw [vrh]; constructor
  · intro h; constructor <;> linarith
  · rintro ⟨-, h⟩; rw [h]; norm_num

/-- Primer 3: vala z enakim taktom iz oddajnikov na razdaljah s₁ ≤ s₂ se v točki ojačita natanko pri Δs = Nλ, oslabita
(vsota je ves čas 0) natanko pri Δs = (N + 1/2)λ, N = 0, 1, 2, …
trditev: FIZ-SS-3/valovanje#pogoja-interference
besedilo: »Ojačitev, če je $\Delta s = N\lambda$; oslabitev, če je $\Delta s = \left(N + \tfrac{1}{2}\right)\lambda$ ($N = 0, 1, 2, \ldots$).« -/
theorem pogoja_interference (y0 nu c lam t0 s1 s2 : ℝ) (hy : y0 ≠ 0) (h : Val c lam nu t0) (hs : s1 ≤ s2) :
    ((∀ t, har y0 nu c s2 t = har y0 nu c s1 t) ↔ ∃ N : ℕ, s2 - s1 = N * lam) ∧
      ((∀ t, har y0 nu c s1 t + har y0 nu c s2 t = 0) ↔ ∃ N : ℕ, s2 - s1 = (N + 1 / 2) * lam) := by
  rw [h.lam_enako]; exact interferenca y0 nu c s1 s2 hy h.c_poz h.nu_poz hs

example := pogoja_interference 1 4 (20 * cm) _ _ 0 1 (by norm_num) kad_val (by norm_num)

/-- Primer 3, korak 1: valovna dolžina ultrazvoka 2 MHz je natanko 0,77 mm.
trditev: FIZ-SS-3/valovanje#sonda-valovna-dolzina
besedilo: »Najprej valovna dolžina, ker razliko poti merimo z njo: $\lambda = \dfrac{1540\,\mathrm{m/s}}{2 \cdot 10^{6}\,\mathrm{Hz}} = 7{,}7 \cdot 10^{-4}\,\mathrm{m} = 0{,}77\,\mathrm{mm}$.« -/
theorem sonda_valovna_dolzina (lam t0 : ℝ) (h : Val 1540 lam (2 * MHz) t0) :
    lam = 1540 / (2 * 10 ^ 6) ∧ lam = 7.7 * 10 ^ (-4 : ℤ) ∧ lam = 0.77 * mm := by
  rw [h.lam_enako]; norm_num [MHz, mm]

example := sonda_valovna_dolzina _ _ (obstaja 1540 (2 * MHz) (by norm_num) (mega_poz _ (by norm_num)))

/-- Primer 3, korak 2: razlika poti.
trditev: FIZ-SS-3/valovanje#sonda-razlika-poti
besedilo: »Razlika poti: $\Delta s = 31{,}155\,\mathrm{mm} - 30{,}000\,\mathrm{mm} = 1{,}155\,\mathrm{mm}$.« -/
theorem sonda_razlika_poti : 31.155 * mm - 30 * mm = 1.155 * mm := by norm_num [mm]

/-- Primer 3, korak 3: razlika poti v valovnih dolžinah.
trditev: FIZ-SS-3/valovanje#sonda-razmerje
besedilo: »Koliko valovnih dolžin je to: $\dfrac{1{,}155\,\mathrm{mm}}{0{,}77\,\mathrm{mm}} = 1{,}5$.« -/
theorem sonda_razmerje : 1.155 * mm / (0.77 * mm) = 1.5 := by norm_num [mm]

/-- Primer 3, korak 5: v točki T je vsota obeh valov ves čas nič: oslabitev.
trditev: FIZ-SS-3/valovanje#sonda-odgovor
besedilo: »v točki T se valova oslabita« -/
theorem sonda_odgovor (y0 t : ℝ) :
    har y0 (2 * MHz) 1540 (30 * mm) t + har y0 (2 * MHz) 1540 (31.155 * mm) t = 0 := by
  have := (tabela_oslabitev y0 (2 * MHz) 1540 (30 * mm) (by norm_num) (mega_poz _ (by norm_num)) 1 t).2
  rwa [show 30 * mm + (((1 : ℕ) : ℝ) + 1 / 2) * (1540 / (2 * MHz)) = 31.155 * mm by norm_num [mm, MHz]] at this

/-- Primer 4: n utripov v času t da frekvenco n/t, valovna dolžina je c/ν.
trditev: FIZ-SS-3/valovanje#pulz-obrazca
besedilo: »$\nu = \dfrac{\text{število utripov}}{t}$, $\lambda = \dfrac{c}{\nu}$« -/
theorem pulz_obrazca (c lam nu t0 n t : ℝ) (h : Val c lam nu t0) (ht : 0 < t) (hn : n * t0 = t) :
    nu = n / t ∧ lam = c / nu := by
  refine ⟨?_, h.lam_enako⟩
  rw [eq_div_iff ht.ne', ← hn]; linear_combination n * h.nihaj

/-- Pulzni val: ν = 1,25, c = 5, λ = 4.
pomozno -/
theorem pulz_val : Val 5 4 1.25 0.8 := by
  have := obstaja 5 1.25 (by norm_num) (by norm_num); norm_num at this ⊢; exact this

example := pulz_obrazca _ _ _ _ 75 60 pulz_val (by norm_num) (by norm_num)

/-- Primer 4, korak 1: 75 utripov v 60 s je 1,25 Hz.
trditev: FIZ-SS-3/valovanje#pulz-frekvenca
besedilo: »Frekvenca: $\nu = \dfrac{75}{60\,\mathrm{s}} = 1{,}25\,\mathrm{Hz}$.« -/
theorem pulz_frekvenca (c lam nu t0 : ℝ) (h : Val c lam nu t0) (hn : 75 * t0 = 60) :
    nu = 75 / 60 ∧ nu = 1.25 := by
  rw [(pulz_obrazca c lam nu t0 75 60 h (by norm_num) hn).1]; norm_num

example := pulz_frekvenca _ _ _ _ pulz_val (by norm_num)

/-- Primer 4, korak 2: neznanka λ iz hitrosti in frekvence (ν > 0).
trditev: FIZ-SS-3/valovanje#pulz-neznanka
besedilo: »Neznanka je valovna dolžina, zato vzamemo $\lambda = \dfrac{c}{\nu}$.« -/
theorem pulz_neznanka (c lam nu : ℝ) (hn : 0 < nu) : c = lam * nu ↔ lam = c / nu := by
  rw [eq_div_iff hn.ne', eq_comm]

example := pulz_neznanka 5 4 1.25 (by norm_num)

/-- Primer 4 (premisli): razmik med sunkoma je 4 m.
trditev: FIZ-SS-3/valovanje#pulz-valovna-dolzina
besedilo: »$\lambda = \dfrac{5\,\mathrm{m/s}}{1{,}25\,\mathrm{Hz}} = 4\,\mathrm{m}$« -/
theorem pulz_valovna_dolzina (lam t0 : ℝ) (h : Val 5 lam 1.25 t0) : lam = 5 / 1.25 ∧ lam = 4 := by
  rw [h.lam_enako]; norm_num

example := pulz_valovna_dolzina _ _ pulz_val

/-! ## Pogoste napake, povzetek -/

/-- Pogosta napaka: pri isti hitrosti ima višja frekvenca krajšo valovno dolžino.
trditev: FIZ-SS-3/valovanje#visja-frekvenca-krajsa
besedilo: »Pri višji frekvenci se skrajša valovna dolžina, $\lambda = \dfrac{c}{\nu}$, hitrost pa ostane.« -/
theorem visja_frekvenca_krajsa (c lam lam' nu nu' t0 t0' : ℝ) (h : Val c lam nu t0) (h' : Val c lam' nu' t0')
    (hn : nu < nu') : lam' = c / nu' ∧ lam' < lam := by
  have hc := h.c_poz; have := h.nu_poz
  refine ⟨h'.lam_enako, ?_⟩
  rw [h.lam_enako, h'.lam_enako]; gcongr

example := visja_frekvenca_krajsa _ _ _ _ _ _ _ (obstaja 1 1 one_pos one_pos) (obstaja 1 2 one_pos two_pos) (by norm_num)

/-- Pogosta napaka: najbližja dolina je od vrha oddaljena za pol valovne dolžine.
trditev: FIZ-SS-3/valovanje#vrh-dolina
besedilo: »To je le pol valovne dolžine. Meri od vrha do sosednjega vrha.« -/
theorem vrh_dolina (y0 nu c lam t0 s t : ℝ) (h : Val c lam nu t0) (h0 : y0 ≠ 0) (hy : har y0 nu c s t = y0) :
    IsLeast {d | 0 < d ∧ har y0 nu c (s + d) t = -y0} (lam / 2) := by
  have hc := h.c_poz; have hn := h.nu_poz
  have hl : 0 < c / nu := by positivity
  have hp := pi_pos
  rw [h.lam_enako]
  refine ⟨⟨by positivity, ?_⟩, ?_⟩
  · have := (tabela_oslabitev y0 nu c s hc hn 0 t).1
    rw [hy] at this; rw [← this]; congr 1; push_cast; ring
  · rintro d ⟨hd, h1⟩
    have e1 : sin (2 * π * nu * (t - s / c)) = 1 := mul_left_cancel₀ h0 (by rw [mul_one]; exact hy)
    have e2 : sin (2 * π * nu * (t - (s + d) / c)) = -1 := mul_left_cancel₀ h0 (by rw [mul_neg_one]; exact h1)
    rw [faza nu c s (s + d) t hc.ne' hn.ne', add_sub_cancel_left] at e2
    have e3 : cos (d / (c / nu) * (2 * π) - π) = 1 := by
      generalize 2 * π * nu * (t - s / c) = x at e1 e2
      have hx : cos x = 0 := by nlinarith [sin_sq_add_cos_sq x]
      rw [sin_sub, e1, hx] at e2
      rw [cos_sub_pi]; linarith
    obtain ⟨n, hk⟩ := (cos_eq_one_iff _).1 e3
    have hk' : (n : ℝ) + 1 / 2 = d / (c / nu) := mul_right_cancel₀ (b := 2 * π) (by positivity) (by linarith)
    have hq : 0 < d / (c / nu) := by positivity
    have h2 : (-1 : ℤ) < n := by exact_mod_cast (by linarith : (-1 : ℝ) < n)
    have h3 : (0 : ℝ) ≤ n := by exact_mod_cast (by omega : (0 : ℤ) ≤ n)
    have h4 : 1 / 2 ≤ d / (c / nu) := by linarith
    rw [le_div_iff₀ hl] at h4; linarith

/-- pomozno -/
theorem vrh_kad : har 1 4 (20 * cm) 0 (1 / 16) = 1 := by
  rw [har, show 2 * π * 4 * (1 / 16 - 0 / (20 * cm)) = π / 2 by ring]; simp

example := vrh_dolina 1 4 (20 * cm) _ _ 0 (1 / 16) kad_val one_ne_zero vrh_kad

/-- Povzetek: frekvenca in nihajni čas.
trditev: FIZ-SS-3/valovanje#povzetek-nihajni-cas
besedilo: »$t_0 = \dfrac{1}{\nu}$.« -/
theorem povzetek_nihajni_cas (c lam nu t0 : ℝ) (h : Val c lam nu t0) : t0 = 1 / nu := h.t0_enako

example := povzetek_nihajni_cas _ _ _ _ kad_val

/-- Povzetek: obe obliki hitrosti valovanja.
trditev: FIZ-SS-3/valovanje#povzetek-hitrost
besedilo: »Hitrost valovanja: $c = \dfrac{\lambda}{t_0} = \lambda \nu$« -/
theorem povzetek_hitrost (c lam nu t0 : ℝ) (h : Val c lam nu t0) : c = lam / t0 ∧ lam / t0 = lam * nu := by
  have := hitrost_iz_nihajnega_casa _ _ _ _ h
  exact ⟨this, by rw [← this]; exact h.c_enako⟩

example := povzetek_hitrost _ _ _ _ kad_val

/-- Povzetek: Nλ ojačitev, (N + 1/2)λ oslabitev.
trditev: FIZ-SS-3/valovanje#povzetek-interferenca
besedilo: »Razlika poti $N\lambda$ da ojačitev, $\left(N + \frac{1}{2}\right)\lambda$ oslabitev.« -/
theorem povzetek_interferenca (y0 nu c lam t0 s t : ℝ) (h : Val c lam nu t0) (N : ℕ) :
    har y0 nu c s t + har y0 nu c (s + N * lam) t = 2 * har y0 nu c s t ∧
      har y0 nu c s t + har y0 nu c (s + (N + 1 / 2) * lam) t = 0 := by
  rw [h.lam_enako]
  exact ⟨(tabela_ojacitev y0 nu c s h.c_poz h.nu_poz N t).2, (tabela_oslabitev y0 nu c s h.c_poz h.nu_poz N t).2⟩

example := povzetek_interferenca 1 4 (20 * cm) _ _ 0 0 kad_val 1

/-! ## Drugače -/

/-- Analogija: vsako sekundo pripeljeta dva vagona po 20 m: hitrost vlaka je 40 m/s.
trditev: FIZ-SS-3/valovanje#vlak
besedilo: »Če mimo tebe vsako sekundo pripeljeta dva vagona, dolga po $20\,\mathrm{m}$, vlak pelje s hitrostjo $40\,\mathrm{m/s}$.« -/
theorem vlak (c t0 : ℝ) (h : Val c 20 2 t0) : c = 40 := by rw [h.c_enako]; norm_num

example := vlak 40 0.5 (by have := obstaja 40 2 (by norm_num) (by norm_num); norm_num at this ⊢; exact this)

/-- Bolj natančno: motnja, ki jo izvir odda ob času s, doseže delec na razdalji x ob času s + x/c.
trditev: FIZ-SS-3/valovanje#zamuda
besedilo: »Delec na razdalji $x$ od izvira ponavlja nihanje izvira, le z zamudo $\dfrac{x}{c}$« -/
theorem zamuda (c s t x : ℝ) (hc : 0 < c) : vrh c s t = x ↔ t = s + x / c := by
  rw [vrh]; constructor
  · intro h; rw [← h]; field_simp; ring
  · intro h; rw [h]; field_simp; ring

example := zamuda 340 0 1 340 (by norm_num)

/-- Bolj natančno: izvir niha kot y₀ sin(ωt), ω = 2πν; z zamudo x/c dobimo y₀ sin(ωt − 2πx/λ).
trditev: FIZ-SS-3/valovanje#enacba-valovanja
besedilo: »$$y = y_0 \sin\left(\omega t - \frac{2\pi x}{\lambda}\right)$$« -/
theorem enacba_valovanja (y0 w c lam nu t0 x t : ℝ) (h : Val c lam nu t0) (hw : w = 2 * π * nu) :
    y0 * sin (w * (t - x / c)) = y0 * sin (w * t - 2 * π * x / lam) := by
  have hc := h.c_poz; have hn := h.nu_poz
  congr 2; rw [hw, h.lam_enako]; field_simp

example := enacba_valovanja 1 _ _ _ _ _ 1 1 kad_val rfl

/-- Bolj natančno: delca v razdalji λ imata v oklepaju razliko 2π in nihata enako.
trditev: FIZ-SS-3/valovanje#razlika-dva-pi
besedilo: »Delca, ki sta narazen za $\lambda$, imata v oklepaju razliko $2\pi$, zato nihata povsem enako.« -/
theorem razlika_dva_pi (y0 w lam x t : ℝ) (hl : lam ≠ 0) :
    (w * t - 2 * π * x / lam) - (w * t - 2 * π * (x + lam) / lam) = 2 * π ∧
      y0 * sin (w * t - 2 * π * (x + lam) / lam) = y0 * sin (w * t - 2 * π * x / lam) := by
  have e : w * t - 2 * π * (x + lam) / lam = w * t - 2 * π * x / lam - 2 * π := by field_simp; ring
  exact ⟨by rw [e]; ring, by rw [e, sin_sub_two_pi]⟩

example := razlika_dva_pi 1 1 1 1 1 one_ne_zero

/-- Odvoda potujočega vala g(t − x/c) po času in po kraju.
pomozno -/
theorem odvoda (g g1 g2 : ℝ → ℝ) (c : ℝ) (h1 : ∀ s, HasDerivAt g (g1 s) s) (h2 : ∀ s, HasDerivAt g1 (g2 s) s) (x t : ℝ) :
    HasDerivAt (fun t => g (t - x / c)) (g1 (t - x / c)) t ∧ HasDerivAt (fun t => g1 (t - x / c)) (g2 (t - x / c)) t ∧
      HasDerivAt (fun x => g (t - x / c)) (-(1 / c) * g1 (t - x / c)) x ∧
      HasDerivAt (fun x => -(1 / c) * g1 (t - x / c)) (1 / c ^ 2 * g2 (t - x / c)) x := by
  have d1 : HasDerivAt (fun t => t - x / c) 1 t := (hasDerivAt_id' t).sub_const _
  have d2 : HasDerivAt (fun x => t - x / c) (-(1 / c)) x := by
    simpa using ((hasDerivAt_id' x).div_const c).const_sub t
  refine ⟨((h1 _).comp t d1).congr_deriv (by ring), ((h2 _).comp t d1).congr_deriv (by ring),
    ((h1 _).comp x d2).congr_deriv (by ring), (((h2 _).comp x d2).const_mul _).congr_deriv (by ring)⟩

/-- Bolj natančno: napeta vrv. Za kos vrvi velja 2. Newtonov zakon μ·(pospešek) = F·(ukrivljenost) (majhni odmiki); val
g(t − x/c), ki ni povsem brez pospeška, ga izpolni le pri c = √(F/μ). Večja sila da večjo hitrost, težja vrv manjšo.
trditev: FIZ-SS-3/valovanje#napeta-vrv
besedilo: »Na napeti vrvi velja $c = \sqrt{\dfrac{F}{\mu}}$, kjer je $F$ sila, s katero je vrv napeta, in $\mu$ masa enega metra vrvi. Bolj napeta vrv hitreje vrne delce nazaj, težja jih vrača počasneje.« -/
theorem napeta_vrv (F F' mu mu' c : ℝ) (g g1 g2 : ℝ → ℝ) (hF : 0 < F) (hm : 0 < mu) (hc : 0 < c)
    (h1 : ∀ s, HasDerivAt g (g1 s) s) (h2 : ∀ s, HasDerivAt g1 (g2 s) s)
    (newton : ∀ x t, mu * deriv (fun t => deriv (fun t => g (t - x / c)) t) t =
      F * deriv (fun x => deriv (fun x => g (t - x / c)) x) x)
    (hg : ∃ s, g2 s ≠ 0) (hF' : F < F') (hm' : mu < mu') :
    c = √(F / mu) ∧ √(F / mu) < √(F' / mu) ∧ √(F / mu') < √(F / mu) := by
  refine ⟨?_, Real.sqrt_lt_sqrt (by positivity) (by gcongr), Real.sqrt_lt_sqrt
    (by have := hm.trans hm'; positivity) (by gcongr)⟩
  obtain ⟨s, hs⟩ := hg
  have e := newton 0 s
  have o := odvoda g g1 g2 c h1 h2
  rw [show (fun t => deriv (fun t => g (t - 0 / c)) t) = fun t => g1 (t - 0 / c) from funext fun t => (o 0 t).1.deriv,
    show (fun x => deriv (fun x => g (s - x / c)) x) = fun x => -(1 / c) * g1 (s - x / c) from
      funext fun x => (o x s).2.2.1.deriv, (o 0 s).2.1.deriv, (o 0 s).2.2.2.deriv] at e
  simp only [zero_div, sub_zero] at e
  have e2 : F / mu = c ^ 2 := by
    rw [div_eq_iff hm.ne']
    refine mul_right_cancel₀ hs ?_
    field_simp at e; linear_combination (-(g2 s)) * e
  rw [e2, Real.sqrt_sq hc.le]

example := napeta_vrv 1 2 1 2 1 sin cos (fun s => -sin s) one_pos one_pos one_pos (fun s => hasDerivAt_sin s)
  (fun s => hasDerivAt_cos s) (fun x t => by
    have o := odvoda sin cos (fun s => -sin s) 1 (fun s => hasDerivAt_sin s) (fun s => hasDerivAt_cos s)
    rw [show (fun t => deriv (fun t => sin (t - x / 1)) t) = fun t => cos (t - x / 1) from funext fun t => (o x t).1.deriv,
      show (fun x => deriv (fun x => sin (t - x / 1)) x) = fun x => -(1 / 1) * cos (t - x / 1) from
      funext fun x => (o x t).2.2.1.deriv, (o x t).2.1.deriv, (o x t).2.2.2.deriv]
    norm_num)
  ⟨π / 2, by simp⟩ (by norm_num) (by norm_num)

/-- Bolj natančno: pri oslabitvi z različnima amplitudama a in b ostane nihanje z amplitudo |a − b|.
trditev: FIZ-SS-3/valovanje#razlicni-amplitudi
besedilo: »Če imata vala različni amplitudi, oslabitev ni popolna: ostane razlika amplitud.« -/
theorem razlicni_amplitudi (a b x : ℝ) (h : a ≠ b) : a * sin x + b * sin (x - π) = (a - b) * sin x ∧ a - b ≠ 0 :=
  ⟨by rw [sin_sub_pi]; ring, sub_ne_zero.2 h⟩

example := razlicni_amplitudi 2 1 1 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: od doline do najbližje naslednje doline je natanko valovna dolžina, enako od vrha do vrha.
trditev: FIZ-SS-3/valovanje#doline
besedilo: »Med dolinama je enako daleč kot med vrhovoma, zato je tudi to valovna dolžina.« -/
theorem doline (y0 nu c lam t0 s t e : ℝ) (h : Val c lam nu t0) (h0 : y0 ≠ 0) (he : e = 1 ∨ e = -1)
    (hy : har y0 nu c s t = e * y0) : IsLeast {d | 0 < d ∧ har y0 nu c (s + d) t = e * y0} lam := by
  have hm := enako_stanje y0 nu c s t lam t0 h0 h
  have hv : ∀ u, har y0 nu c u t = e * y0 → harV y0 nu c u t = 0 := by
    intro u hu
    have e1 : sin (2 * π * nu * (t - u / c)) = e := mul_left_cancel₀ h0 (by rw [mul_comm y0 e]; exact hu)
    have e2 : cos (2 * π * nu * (t - u / c)) = 0 := by
      have := sin_sq_add_cos_sq (2 * π * nu * (t - u / c))
      rw [e1] at this
      rcases he with rfl | rfl <;> nlinarith
    rw [harV, e2, mul_zero]
  refine ⟨⟨hm.1.1, by rw [hm.1.2.1, hy]⟩, ?_⟩
  rintro d ⟨hd, h1⟩
  exact hm.2 ⟨hd, by rw [h1, hy], by rw [hv _ h1, hv _ hy]⟩

example := doline 1 4 (20 * cm) _ _ 0 (1 / 16) 1 kad_val one_ne_zero (Or.inl rfl) (by rw [vrh_kad, one_mul])

/-- Kviz 1: od vrha do najbližje doline je le pol valovne dolžine.
trditev: FIZ-SS-3/valovanje#kviz-vrh-dolina
besedilo: »Od vrha do sosednje doline je le pol valovne dolžine.« -/
theorem kviz_vrh_dolina (y0 nu c lam t0 s t : ℝ) (h : Val c lam nu t0) (h0 : y0 ≠ 0) (hy : har y0 nu c s t = y0) :
    IsLeast {d | 0 < d ∧ har y0 nu c (s + d) t = -y0} (lam / 2) := vrh_dolina _ _ _ _ _ _ _ h h0 hy

example := kviz_vrh_dolina 1 4 (20 * cm) _ _ 0 (1 / 16) kad_val one_ne_zero vrh_kad

/-- Kviz 2: brez predpone mega dobiš 385 m, kar je milijonkrat preveč.
trditev: FIZ-SS-3/valovanje#scitnica-brez-mega
besedilo: »Tako dobiš, če pozabiš predpono mega in deliš s $4$ namesto s $4 \cdot 10^{6}$.« -/
theorem scitnica_brez_mega (lam t0 : ℝ) (h : Val 1540 lam (4 * MHz) t0) :
    1540 / 4 = (385 : ℝ) ∧ lam ≠ 385 ∧ 4 * MHz = 4 * 10 ^ 6 := by
  rw [h.lam_enako]; norm_num [MHz]

example := scitnica_brez_mega _ _ (obstaja 1540 (4 * MHz) (by norm_num) (mega_poz _ (by norm_num)))

/-- Kviz 2: produkt hitrosti in frekvence je približno 6,2·10⁹, valovna dolžina pa je količnik.
trditev: FIZ-SS-3/valovanje#scitnica-produkt
besedilo: »Hitrost si pomnožil s frekvenco. Valovna dolžina je količnik: $\lambda = \dfrac{c}{\nu}$.« -/
theorem scitnica_produkt (lam t0 : ℝ) (h : Val 1540 lam (4 * MHz) t0) :
    |1540 * (4 * MHz) - 6.2 * 10 ^ 9| < 0.05 * 10 ^ 9 ∧ lam = 1540 / (4 * MHz) ∧ lam ≠ 1540 * (4 * MHz) := by
  refine ⟨by rw [abs_lt]; norm_num [MHz], h.lam_enako, by rw [h.lam_enako]; norm_num [MHz]⟩

example := scitnica_produkt _ _ (obstaja 1540 (4 * MHz) (by norm_num) (mega_poz _ (by norm_num)))

/-- Kviz 2: 4 MHz pri 1540 m/s da natanko 0,385 mm.
trditev: FIZ-SS-3/valovanje#scitnica
besedilo: »$\lambda = \dfrac{1540\,\mathrm{m/s}}{4 \cdot 10^{6}\,\mathrm{Hz}} = 3{,}85 \cdot 10^{-4}\,\mathrm{m} = 0{,}385\,\mathrm{mm}$.« -/
theorem scitnica (lam t0 : ℝ) (h : Val 1540 lam (4 * MHz) t0) :
    lam = 1540 / (4 * 10 ^ 6) ∧ lam = 3.85 * 10 ^ (-4 : ℤ) ∧ lam = 0.385 * mm := by
  rw [h.lam_enako]; norm_num [MHz, mm]

example := scitnica _ _ (obstaja 1540 (4 * MHz) (by norm_num) (mega_poz _ (by norm_num)))

/-- Kviz 3: pri isti hitrosti in večji frekvenci je valovna dolžina manjša.
trditev: FIZ-SS-3/valovanje#kviz-vecja-frekvenca
besedilo: »Pri isti hitrosti in večji frekvenci je $\lambda = \dfrac{c}{\nu}$ manjša, ne večja.« -/
theorem kviz_vecja_frekvenca (c lam lam' nu nu' t0 t0' : ℝ) (h : Val c lam nu t0) (h' : Val c lam' nu' t0')
    (hn : nu < nu') : lam' = c / nu' ∧ lam' < lam := visja_frekvenca_krajsa _ _ _ _ _ _ _ h h' hn

example := kviz_vecja_frekvenca _ _ _ _ _ _ _ (obstaja 1 1 one_pos one_pos) (obstaja 1 2 one_pos two_pos) (by norm_num)

/-- Kviz 3: dvojna frekvenca pri isti hitrosti razpolovi valovno dolžino.
trditev: FIZ-SS-3/valovanje#kviz-pol-manjsa
besedilo: »Frekvenca se podvoji, hitrost ostane, zato je $\lambda = \dfrac{c}{\nu}$ pol manjša.« -/
theorem kviz_pol_manjsa (c lam lam' nu t0 t0' : ℝ) (h : Val c lam nu t0) (h' : Val c lam' (2 * nu) t0') :
    lam' = lam / 2 := by
  rw [h.lam_enako, h'.lam_enako]; ring

example := kviz_pol_manjsa _ _ _ _ _ _ (obstaja 1 1 one_pos one_pos) (obstaja 1 (2 * 1) one_pos (by norm_num))

/-- Kviz 4: pri isti frekvenci je λ sorazmerna s c; pri 2 MHz iz 0,77 mm (tkivo) na 2 mm (kost, 4000 m/s).
trditev: FIZ-SS-3/valovanje#kost
besedilo: »Pri isti frekvenci je $\lambda = \dfrac{c}{\nu}$ sorazmerna s hitrostjo, zato se podaljša: iz $0{,}77\,\mathrm{mm}$ na $2\,\mathrm{mm}$.« -/
theorem kost (c c' lam lam' nu t0 t0' : ℝ) (h : Val c lam nu t0) (h' : Val c' lam' nu t0') :
    lam' / lam = c' / c ∧ (c < c' → lam < lam') ∧
      (nu = 2 * MHz → c = 1540 → c' = 4000 → lam = 0.77 * mm ∧ lam' = 2 * mm) := by
  have hc := h.c_poz; have hn := h.nu_poz
  rw [h.lam_enako, h'.lam_enako]
  refine ⟨by field_simp, fun e => by gcongr, ?_⟩
  rintro rfl rfl rfl; norm_num [MHz, mm]

example := (kost _ _ _ _ _ _ _ (obstaja 1540 (2 * MHz) (by norm_num) (mega_poz _ (by norm_num)))
  (obstaja 4000 (2 * MHz) (by norm_num) (mega_poz _ (by norm_num)))).2.2 rfl rfl rfl

/-- Kviz 6: količnik 1,2/0,5 = 2,4 ni hitrost; prava je λν = 0,6.
trditev: FIZ-SS-3/valovanje#ribic-deljenje
besedilo: »Valovno dolžino si delil s frekvenco. Velja $c = \lambda \nu$.« -/
theorem ribic_deljenje (c t0 : ℝ) (h : Val c 1.2 0.5 t0) : 1.2 / 0.5 = (2.4 : ℝ) ∧ c = 1.2 * 0.5 ∧ c ≠ 2.4 := by
  rw [h.c_enako]; norm_num

/-- pomozno -/
theorem ribic_val : Val 0.6 1.2 0.5 2 := by
  have := obstaja 0.6 0.5 (by norm_num) (by norm_num); norm_num at this ⊢; exact this

example := ribic_deljenje _ _ ribic_val

/-- Kviz 6: produkt s številom vrhov 1,2 · 15 = 18 ni hitrost; frekvenca je 15/30 = 0,5.
trditev: FIZ-SS-3/valovanje#ribic-stevilo-vrhov
besedilo: »Valovno dolžino si pomnožil s številom vrhov, ne s frekvenco. Frekvenca je število vrhov v eni sekundi.« -/
theorem ribic_stevilo_vrhov (c nu t0 : ℝ) (h : Val c 1.2 nu t0) (hn : 15 * t0 = 30) :
    1.2 * 15 = (18 : ℝ) ∧ nu = 15 / 30 ∧ c ≠ 18 := by
  have e := (pulz_obrazca _ _ _ _ 15 30 h (by norm_num) hn).1
  refine ⟨by norm_num, e, ?_⟩
  rw [h.c_enako, e]; norm_num

example := ribic_stevilo_vrhov _ _ _ ribic_val (by norm_num)

/-- Kviz 6: 15 vrhov v 30 s, razmik 1,2 m: 0,5 Hz in 0,6 m/s.
trditev: FIZ-SS-3/valovanje#ribic
besedilo: »$\nu = \dfrac{15}{30\,\mathrm{s}} = 0{,}5\,\mathrm{Hz}$, $c = \lambda \nu = 1{,}2\,\mathrm{m} \cdot 0{,}5\,\mathrm{Hz} = 0{,}6\,\mathrm{m/s}$.« -/
theorem ribic (c nu t0 : ℝ) (h : Val c 1.2 nu t0) (hn : 15 * t0 = 30) :
    nu = 15 / 30 ∧ nu = 0.5 ∧ c = 1.2 * 0.5 ∧ c = 0.6 := by
  have e := (pulz_obrazca _ _ _ _ 15 30 h (by norm_num) hn).1
  rw [h.c_enako, e]; norm_num

example := ribic _ _ _ ribic_val (by norm_num)

/-- Kviz 7: pri celi valovni dolžini 0,77 mm je ojačitev, ne oslabitev.
trditev: FIZ-SS-3/valovanje#sonda-cela-dolzina
besedilo: »To je cela valovna dolžina; razlika poti $\lambda$ da ojačitev. Za oslabitev je potrebna polovica.« -/
theorem sonda_cela_dolzina (y0 s t : ℝ) : 1540 / (2 * MHz) = 0.77 * mm ∧
    har y0 (2 * MHz) 1540 s t + har y0 (2 * MHz) 1540 (s + 0.77 * mm) t = 2 * har y0 (2 * MHz) 1540 s t := by
  have e : 1540 / (2 * MHz) = 0.77 * mm := by norm_num [MHz, mm]
  have := (tabela_ojacitev y0 (2 * MHz) 1540 s (by norm_num) (mega_poz _ (by norm_num)) 1 t).2
  rw [e, Nat.cast_one, one_mul] at this
  exact ⟨e, this⟩

/-- Kviz 7: 0,000385 m je 0,385 mm.
trditev: FIZ-SS-3/valovanje#sonda-metri
besedilo: »To je rezultat v metrih. Pretvori ga v milimetre.« -/
theorem sonda_metri : (0.000385 : ℝ) = 0.385 * mm := by norm_num [mm]

/-- Kviz 7: valovna dolžina 0,77 mm; najmanjša razlika poti z oslabitvijo je λ/2 = 0,385 mm.
trditev: FIZ-SS-3/valovanje#prva-oslabitev
besedilo: »$\lambda = \dfrac{c}{\nu} = \dfrac{1540\,\mathrm{m/s}}{2 \cdot 10^{6}\,\mathrm{Hz}} = 0{,}77\,\mathrm{mm}$. Prva oslabitev je pri razliki poti $\dfrac{\lambda}{2} = 0{,}385\,\mathrm{mm}$.« -/
theorem prva_oslabitev (y0 lam t0 s : ℝ) (hy : y0 ≠ 0) (h : Val 1540 lam (2 * MHz) t0) :
    lam = 1540 / (2 * 10 ^ 6) ∧ lam = 0.77 * mm ∧ lam / 2 = 0.385 * mm ∧
      IsLeast {d | 0 ≤ d ∧ ∀ t, har y0 (2 * MHz) 1540 s t + har y0 (2 * MHz) 1540 (s + d) t = 0} (lam / 2) := by
  have e := h.lam_enako
  have hl : 0 < lam := by rw [e]; have := h.nu_poz; positivity
  refine ⟨by rw [e]; norm_num [MHz], by rw [e]; norm_num [MHz, mm], by rw [e]; norm_num [MHz, mm], ⟨by positivity, ?_⟩, ?_⟩
  · refine (pogoja_interference y0 _ _ _ _ s (s + lam / 2) hy h (by linarith)).2.2 ⟨0, by push_cast; ring⟩
  · rintro d ⟨hd, hv⟩
    obtain ⟨N, hN⟩ := (pogoja_interference y0 _ _ _ _ s (s + d) hy h (by linarith)).2.1 hv
    have : (0 : ℝ) ≤ N * lam := by positivity
    linarith

example := prva_oslabitev 1 _ _ 0 (by norm_num) (obstaja 1540 (2 * MHz) (by norm_num) (mega_poz _ (by norm_num)))

end Evklid.Lekcije.FIZ_SS_3.Valovanje
