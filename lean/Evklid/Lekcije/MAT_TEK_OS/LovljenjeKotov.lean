/-
vir: content/lessons/MAT-TEK-OS/lovljenje-kotov.md
sha256: 87fa93ece7bcb4ee5a5d7fc846af3d02faaf9c1be35320e72cdd52be3268f437
Model: ravnina je ℂ, `kot A V B` je velikost kota ∠AVB v stopinjah (Mathlibov neusmerjeni kot, krat 180/π, med 0 in 180);
stopinje so števila. Vzporednici p in q sta vodoravni, »desno od A« je smer A + 1. `Med A V B C`: poltrak VB je med krakoma VA
in VC (B − V je nenegativna kombinacija A − V in C − V). Podaljšek stranice BC čez C je D = C + r(C − B), r > 0; točka D na
stranici AC je D = A + r(C − A), 0 < r < 1; trapez ima C − D = k(B − A), k > 0. `smer x` je točka enotske krožnice pri x
stopinjah, `pravilni n k` je k-to oglišče pravilnega n-kotnika (vrtenje za 360/n). Konveksni mnogokotnik P₀, …, P_{n−1}
je `Konveksen` (vsaka trojica oglišč je naštetih strogo nasprotno smeri urinega kazalca); od tega izreki uporabijo le pogoj
`Pahljaca`: diagonale iz P₀ ležijo znotraj kotov in ga razrežejo na n − 2 trikotnikov (`konveksen_pahljaca`: velja v vsakem
konveksnem mnogokotniku); `vsotaNotranjih` sešteje njegove notranje kote, `vsotaZunanjih` njihove sokote.
Ni v Leanu: zgodbe (črtovje, ksilofon, godba, interval, melodija), risbe in simulaciji; recept in nasveti (vzporednice »na
oko«, navodilo »izračunaj y, nato n« v Primeru 4); vsota notranjih
kotov nekonveksnega mnogokotnika (udrti koti); vsota kotov n trikotnikov okoli točke v notranjosti (dokazan je račun);
tekmovalni izziv z zvezdo (zahtevno, še ni dokazano); besedilo naloge 3 in oznaka x; vprašanja in ponujeni odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.LovljenjeKotov

open Real

/-- Kot med vektorjema u in v v stopinjah. -/
noncomputable def kotV (u v : ℂ) : ℝ := InnerProductGeometry.angle u v * 180 / π

/-- Velikost kota ∠AVB v stopinjah (vrh je V). -/
noncomputable def kot (A V B : ℂ) : ℝ := EuclideanGeometry.angle A V B * 180 / π

/-- Poltrak VB je med krakoma VA in VC. -/
def Med (A V B C : ℂ) : Prop := ∃ s t : ℝ, 0 ≤ s ∧ 0 ≤ t ∧ B - V = s • (A - V) + t • (C - V)

/-- Točka na enotski krožnici s središčem 0 pri kotu x stopinj. -/
noncomputable def smer (x : ℝ) : ℂ := Complex.exp ((x * π / 180 : ℝ) * Complex.I)

/-- k-to oglišče pravilnega n-kotnika s središčem 0. -/
noncomputable def pravilni (n k : ℕ) : ℂ := smer (360 / n * k)

/-! ## Orodja -/

/-- Kot je kot med krakoma.
pomozno -/
theorem kot_eq (A V B : ℂ) : kot A V B = kotV (A - V) (B - V) := by
  rw [kot, kotV, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub]

/-- Vrstni red krakov ni pomemben.
pomozno -/
theorem kot_comm (A V B : ℂ) : kot A V B = kot B V A := by
  rw [kot, kot, EuclideanGeometry.angle_comm]

/-- Kot je med 0 in 180.
pomozno -/
theorem kotV_meje (u v : ℂ) : 0 ≤ kotV u v ∧ kotV u v ≤ 180 := by
  have hp := Real.pi_pos
  have h0 := InnerProductGeometry.angle_nonneg u v
  have h1 := InnerProductGeometry.angle_le_pi u v
  rw [kotV]
  exact ⟨by positivity, by rw [div_le_iff₀ hp]; nlinarith⟩

/-- Nasprotna smer enega kraka da sokot.
pomozno -/
theorem kotV_neg_left (u v : ℂ) : kotV (-u) v = 180 - kotV u v := by
  have hp := Real.pi_pos.ne'
  rw [kotV, kotV, InnerProductGeometry.angle_neg_left]; field_simp

/-- Nasprotna smer drugega kraka da sokot.
pomozno -/
theorem kotV_neg_right (u v : ℂ) : kotV u (-v) = 180 - kotV u v := by
  have hp := Real.pi_pos.ne'
  rw [kotV, kotV, InnerProductGeometry.angle_neg_right]; field_simp

/-- Dolžina drugega kraka ne vpliva na kot.
pomozno -/
theorem kotV_smul_right (u v : ℂ) {r : ℝ} (hr : 0 < r) : kotV u (r • v) = kotV u v := by
  rw [kotV, kotV, InnerProductGeometry.angle_smul_right_of_pos _ _ hr]

/-- Dolžina prvega kraka ne vpliva na kot.
pomozno -/
theorem kotV_smul_left (u v : ℂ) {r : ℝ} (hr : 0 < r) : kotV (r • u) v = kotV u v := by
  rw [kotV, kotV, InnerProductGeometry.angle_smul_left_of_pos _ _ hr]

/-- Poltrak med krakoma razdeli kot na vsoto dveh kotov.
pomozno -/
theorem kot_vsota (A V B C : ℂ) (hB : B ≠ V) (h : Med A V B C) : kot A V C = kot A V B + kot B V C := by
  obtain ⟨s, t, hs, ht, hst⟩ := h
  have hy : B - V ≠ 0 := sub_ne_zero.mpr hB
  have hm : B - V ∈ Submodule.span NNReal {A - V, C - V} := by
    rw [Submodule.mem_span_pair]
    exact ⟨⟨s, hs⟩, ⟨t, ht⟩, hst.symm⟩
  have ha := InnerProductGeometry.angle_eq_angle_add_add_angle_add_of_mem_span hy hm
  rw [kot_eq, kot_eq, kot_eq, kotV, kotV, kotV, ha]; ring

/-- Vsota kotov trikotnika je 180°.
pomozno -/
theorem vsota3 (A B C : ℂ) (h : B ≠ A) : kot A B C + kot B C A + kot C A B = 180 := by
  have hp := Real.pi_pos.ne'
  have := EuclideanGeometry.angle_add_angle_add_angle_eq_pi C h
  rw [kot, kot, kot, ← add_div, ← add_div, ← add_mul, ← add_mul, this]; field_simp

/-- Enakokraki trikotnik: kota nasproti enakih stranic |VA| = |VB| sta enaka.
pomozno -/
theorem enakokrak (V A B : ℂ) (h : dist V A = dist V B) : kot V A B = kot V B A := by
  rw [kot, kot, EuclideanGeometry.angle_eq_angle_of_dist_eq h]

/-- Kot med smerema x in y stopinj je |x − y|, če je −180 < x − y ≤ 180.
pomozno -/
theorem kotV_smer {x y : ℝ} (h0 : -180 < x - y) (h1 : x - y ≤ 180) : kotV (smer x) (smer y) = |x - y| := by
  have hp := Real.pi_pos
  have e : smer x / smer y = Complex.cos (((x - y) * π / 180 : ℝ) : ℂ) +
      Complex.sin (((x - y) * π / 180 : ℝ) : ℂ) * Complex.I := by
    rw [smer, smer, ← Complex.exp_sub, ← Complex.exp_mul_I]
    congr 1; push_cast; ring
  have ha : (smer x / smer y).arg = (x - y) * π / 180 := by
    rw [e, Complex.arg_cos_add_sin_mul_I]
    constructor
    · rw [lt_div_iff₀ (by norm_num)]; nlinarith
    · rw [div_le_iff₀ (by norm_num)]; nlinarith
  have hx : smer x ≠ 0 := Complex.exp_ne_zero _
  have hy : smer y ≠ 0 := Complex.exp_ne_zero _
  rw [kotV, Complex.angle_eq_abs_arg hx hy, ha, abs_div, abs_mul,
    abs_of_pos hp, abs_of_pos (by norm_num : (0 : ℝ) < 180)]
  field_simp

/-- `smer 0` je 1.
pomozno -/
theorem smer_0 : smer 0 = 1 := by simp [smer]

/-- Točka krožnice ni središče.
pomozno -/
theorem smer_ne (x : ℝ) : smer x ≠ 0 := Complex.exp_ne_zero _

/-- Realni in imaginarni del točke `smer x`.
pomozno -/
theorem smer_re_im (x : ℝ) : (smer x).re = Real.cos (x * π / 180) ∧ (smer x).im = Real.sin (x * π / 180) := by
  rw [smer]; exact ⟨Complex.exp_ofReal_mul_I_re _, Complex.exp_ofReal_mul_I_im _⟩

/-- Vse točke `smer x` so od središča oddaljene 1 (polmer).
pomozno -/
theorem dist_smer (x : ℝ) : dist 0 (smer x) = 1 := by
  rw [dist_zero_left, smer, Complex.norm_exp_ofReal_mul_I]

/-- Kot 1–0–smer x meri x (0 ≤ x < 180).
pomozno -/
theorem kot_1_smer {x : ℝ} (h0 : 0 ≤ x) (h1 : x < 180) : kot 1 0 (smer x) = x := by
  rw [kot_eq, sub_zero, sub_zero, ← smer_0, kotV_smer (by linarith) (by linarith), zero_sub, abs_neg, abs_of_nonneg h0]

/-! ## Razlaga: znak za naglas -/

/-- Ovinek med vzporednicama. Konica T leži pod črto p skozi A in nad črto q skozi B; kota s črtama (desno od A pod
črto, desno od B nad črto) sta α in β, α + β < 180. Pomožna vzporednica skozi T (poltrak v levo, T − 1) razdeli kot pri konici na
dela α in β, zato je ∠ATB = α + β.
trditev: MAT-TEK-OS/lovljenje-kotov#ovinek
besedilo: »kot pri konici je vsota kotov, ki ju kraka oklepata z vzporednicama na strani konice.« -/
theorem ovinek (A B T : ℂ) (α β : ℝ) (hA : T.im < A.im) (hB : B.im < T.im) (h1 : kot (A + 1) A T = α)
    (h2 : kot (B + 1) B T = β) (h : α + β < 180) :
    kot A T (T - 1) = α ∧ kot (T - 1) T B = β ∧ kot A T B = α + β := by
  have e1 : kot A T (T - 1) = α := by
    rw [← h1, kot_comm A, kot_eq, kot_eq, show T - 1 - T = -(A + 1 - A) by ring, show A - T = -(T - A) by ring,
      kotV_neg_left, kotV_neg_right]; ring
  have e2 : kot (T - 1) T B = β := by
    rw [← h2, kot_eq, kot_eq, show T - 1 - T = -(B + 1 - B) by ring, show B - T = -(T - B) by ring,
      kotV_neg_left, kotV_neg_right]; ring
  have e1' : kot A T (T + 1) = 180 - α := by
    rw [← e1, kot_eq, kot_eq, show T + 1 - T = -(T - 1 - T) by ring, kotV_neg_right]
  have e2' : kot (T + 1) T B = 180 - β := by
    rw [← e2, kot_eq, kot_eq, show T + 1 - T = -(T - 1 - T) by ring, kotV_neg_left]
  refine ⟨e1, e2, ?_⟩
  have ha : 0 < A.im - T.im := by linarith
  have hb : 0 < T.im - B.im := by linarith
  -- D = vodoravna lega presečišča daljice AB s črto r glede na T
  rcases lt_trichotomy ((T.im - B.im) * (A.re - T.re) + (A.im - T.im) * (B.re - T.re)) 0 with hD | hD | hD
  · rw [kot_vsota A T (T - 1) B (by simp) ?_, e1, e2]
    set D := (T.im - B.im) * (A.re - T.re) + (A.im - T.im) * (B.re - T.re) with hDdef
    refine ⟨(T.im - B.im) / (-D), (A.im - T.im) / (-D), by apply div_nonneg <;> linarith,
      by apply div_nonneg <;> linarith, ?_⟩
    have hD' : -D ≠ 0 := by linarith
    apply Complex.ext
    · simp only [Complex.sub_re, Complex.add_re, Complex.smul_re, Complex.one_re, smul_eq_mul]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff hD', hDdef]; ring
    · simp only [Complex.sub_im, Complex.add_im, Complex.smul_im, Complex.one_im, smul_eq_mul]
      field_simp
      ring
  · exfalso
    have hr : 0 < (T.im - B.im) / (A.im - T.im) := div_pos hb ha
    have e : B - T = -(((T.im - B.im) / (A.im - T.im)) • (A - T)) := by
      apply Complex.ext
      · simp only [Complex.sub_re, Complex.neg_re, Complex.smul_re, smul_eq_mul]
        field_simp
        linarith
      · simp only [Complex.sub_im, Complex.neg_im, Complex.smul_im, smul_eq_mul]
        field_simp
        ring
    have e3 : kot (T - 1) T B = 180 - kot A T (T - 1) := by
      rw [kot_comm A, kot_eq, kot_eq, e, kotV_neg_right, kotV_smul_right _ _ hr]
    rw [e1, e2] at e3
    linarith
  · exfalso
    set D := (T.im - B.im) * (A.re - T.re) + (A.im - T.im) * (B.re - T.re) with hDdef
    have hm : Med A T (T + 1) B := by
      refine ⟨(T.im - B.im) / D, (A.im - T.im) / D, by positivity, by positivity, ?_⟩
      apply Complex.ext
      · simp only [Complex.sub_re, Complex.add_re, Complex.smul_re, Complex.one_re, smul_eq_mul]
        field_simp
        rw [hDdef]; ring
      · simp only [Complex.sub_im, Complex.add_im, Complex.smul_im, Complex.one_im, smul_eq_mul]
        field_simp
        ring
    have e3 := kot_vsota A T (T + 1) B (by simp) hm
    have e4 : kot A T B ≤ 180 := by rw [kot_eq]; exact (kotV_meje _ _).2
    rw [e1', e2'] at e3
    linarith

/-- Zgled: T = 0, A = smer 145, B = −smer 48 dasta kota 35° in 48°.
pomozno -/
theorem naglas_zgled : (0 : ℂ).im < (smer 145).im ∧ (-smer 48).im < (0 : ℂ).im ∧
    kot (smer 145 + 1) (smer 145) 0 = 35 ∧ kot (-smer 48 + 1) (-smer 48) 0 = 48 := by
  have hp := Real.pi_pos
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [(smer_re_im _).2, Complex.zero_im]
    exact Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  · rw [Complex.neg_im, (smer_re_im _).2, Complex.zero_im, neg_lt_zero]
    exact Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  · rw [kot_eq, add_sub_cancel_left, zero_sub, kotV_neg_right, ← smer_0, kotV_smer (by norm_num) (by norm_num)]
    norm_num
  · rw [kot_eq, add_sub_cancel_left, zero_sub, neg_neg, ← smer_0, kotV_smer (by norm_num) (by norm_num)]
    norm_num

example := ovinek (smer 145) (-smer 48) 0 35 48 naglas_zgled.1 naglas_zgled.2.1 naglas_zgled.2.2.1 naglas_zgled.2.2.2
  (by norm_num)

/-- Rešen primer (znak za naglas): dela 35° in 48° (med TA in r ter r in TB), kot pri konici 83°.
trditev: MAT-TEK-OS/lovljenje-kotov#naglas
besedilo: »Kot pri konici je vsota delov: $35^\circ + 48^\circ = 83^\circ$.« -/
theorem naglas (A B T : ℂ) (hA : T.im < A.im) (hB : B.im < T.im) (h1 : kot (A + 1) A T = 35)
    (h2 : kot (B + 1) B T = 48) :
    kot A T (T - 1) = 35 ∧ kot (T - 1) T B = 48 ∧ kot A T B = 35 + 48 ∧ (35 : ℝ) + 48 = 83 := by
  obtain ⟨a, b, c⟩ := ovinek A B T 35 48 hA hB h1 h2 (by norm_num)
  exact ⟨a, b, c, by norm_num⟩

example := naglas (smer 145) (-smer 48) 0 naglas_zgled.1 naglas_zgled.2.1 naglas_zgled.2.2.1 naglas_zgled.2.2.2

/-- Pogoste napake: kot pri konici je 83° in ne 97° = 180° − (35° + 48°) ali 13° = 48° − 35°.
trditev: MAT-TEK-OS/lovljenje-kotov#napaka-ovinek
besedilo: »Kot pri konici znaka »>« ni $180^\circ - (35^\circ + 48^\circ) = 97^\circ$ in ne razlika $48^\circ - 35^\circ = 13^\circ$. Tu ni trikotnika. S pomožno vzporednico se vidi, da je kot vsota: $83^\circ$.« -/
theorem napaka_ovinek (A B T : ℂ) (hA : T.im < A.im) (hB : B.im < T.im) (h1 : kot (A + 1) A T = 35)
    (h2 : kot (B + 1) B T = 48) :
    kot A T B = kot A T (T - 1) + kot (T - 1) T B ∧ kot A T B = 83 ∧ (180 : ℝ) - (35 + 48) = 97 ∧ kot A T B ≠ 97 ∧
      (48 : ℝ) - 35 = 13 ∧ kot A T B ≠ 13 := by
  obtain ⟨a, b, c, d⟩ := naglas A B T hA hB h1 h2
  rw [c, a, b]; norm_num

example := napaka_ovinek (smer 145) (-smer 48) 0 naglas_zgled.1 naglas_zgled.2.1 naglas_zgled.2.2.1 naglas_zgled.2.2.2

/-- Preveri se 3: kot pri konici je α + β; če se α poveča za 10°, β pa ostane, je novi kot (A', B', T') za 10° večji.
trditev: MAT-TEK-OS/lovljenje-kotov#kviz-3
besedilo: »Kot pri konici je $\alpha + \beta$. Če se $\alpha$ poveča za $10^\circ$, se za toliko poveča tudi vsota.« -/
theorem kviz3 (A A' B T : ℂ) (α β : ℝ) (hA : T.im < A.im) (hA' : T.im < A'.im) (hB : B.im < T.im)
    (h1 : kot (A + 1) A T = α) (h1' : kot (A' + 1) A' T = α + 10) (h2 : kot (B + 1) B T = β) (h : α + 10 + β < 180) :
    kot A T B = α + β ∧ kot A' T B = kot A T B + 10 := by
  have e1 := (ovinek A B T α β hA hB h1 h2 (by linarith)).2.2
  have e2 := (ovinek A' B T (α + 10) β hA' hB h1' h2 h).2.2
  exact ⟨e1, by rw [e1, e2]; ring⟩

example := kviz3 (smer 145) (smer 135) (-smer 48) 0 35 48 naglas_zgled.1
  (by
    have hp := Real.pi_pos
    rw [(smer_re_im _).2, Complex.zero_im]
    exact Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith))
  naglas_zgled.2.1 naglas_zgled.2.2.1
  (by
    rw [kot_eq, add_sub_cancel_left, zero_sub, kotV_neg_right, ← smer_0, kotV_smer (by norm_num) (by norm_num)]
    norm_num)
  naglas_zgled.2.2.2 (by norm_num)

/-! ## Posplošitev 1: koti z vzporednimi kraki -/

/-- Kota z vzporednimi kraki (kraka drugega sta r·u in s·v, r, s ≠ 0): če sta oba ostra ali oba topa, sta enaka; če je eden
oster in drugi top, je njuna vsota 180°.
trditev: MAT-TEK-OS/lovljenje-kotov#vzporedni-kraki
besedilo: »Kota z vzporednimi kraki sta skladna, če sta oba ostra ali oba topa. Če je en oster in drugi top, sta suplementarna: skupaj dasta $180^\circ$.« -/
theorem vzporedni_kraki (u v : ℂ) (r s : ℝ) (hr : r ≠ 0) (hs : s ≠ 0) :
    ((kotV u v < 90 ∧ kotV (r • u) (s • v) < 90) ∨ (90 < kotV u v ∧ 90 < kotV (r • u) (s • v)) →
        kotV (r • u) (s • v) = kotV u v) ∧
      ((kotV u v < 90 ∧ 90 < kotV (r • u) (s • v)) ∨ (90 < kotV u v ∧ kotV (r • u) (s • v) < 90) →
        kotV u v + kotV (r • u) (s • v) = 180) := by
  have key : kotV (r • u) (s • v) = kotV u v ∨ kotV (r • u) (s • v) = 180 - kotV u v := by
    rcases lt_or_gt_of_ne hr with h | h <;> rcases lt_or_gt_of_ne hs with h' | h'
    · left
      rw [show r • u = -((-r) • u) by simp, show s • v = -((-s) • v) by simp, kotV_neg_left, kotV_neg_right,
        kotV_smul_left _ _ (by linarith), kotV_smul_right _ _ (by linarith)]; ring
    · right
      rw [show r • u = -((-r) • u) by simp, kotV_neg_left, kotV_smul_left _ _ (by linarith), kotV_smul_right _ _ h']
    · right
      rw [show s • v = -((-s) • v) by simp, kotV_neg_right, kotV_smul_left _ _ h, kotV_smul_right _ _ (by linarith)]
    · left
      rw [kotV_smul_left _ _ h, kotV_smul_right _ _ h']
  constructor
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩) <;> rcases key with k | k <;> linarith
  · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩) <;> rcases key with k | k <;> linarith

example := (vzporedni_kraki (smer 35) (smer 0) 1 1 (by norm_num) (by norm_num)).1 (by
  left
  rw [one_smul, one_smul, kotV_smer (by norm_num) (by norm_num)]; norm_num)
example := (vzporedni_kraki (smer 35) (smer 0) (-1) 1 (by norm_num) (by norm_num)).2 (by
  left
  rw [one_smul, neg_one_smul, kotV_neg_left, kotV_smer (by norm_num) (by norm_num)]; norm_num)

/-- Prečka v smeri u seka črto v smeri v pod 35°: štirje koti ob presečišču so 35°, 145°, 35°, 145°.
trditev: MAT-TEK-OS/lovljenje-kotov#stirje-koti
besedilo: »Če prečka seka črtovje pod $35^\circ$, sta na vsaki črti dva kota po $35^\circ$ in dva po $145^\circ$.« -/
theorem stirje_koti (u v : ℂ) (h : kotV u v = 35) :
    kotV u v = 35 ∧ kotV u (-v) = 145 ∧ kotV (-u) (-v) = 35 ∧ kotV (-u) v = 145 := by
  rw [kotV_neg_right, kotV_neg_right, kotV_neg_left, h]; norm_num

example := stirje_koti (smer 35) (smer 0) (by rw [kotV_smer (by norm_num) (by norm_num)]; norm_num)

/-! ## Posplošitev 2: enakokraki trikotnik in zunanji kot -/

/-- Enakokraki trikotnik z vrhom A in kotom γ pri A: kota ob osnovnici sta (180 − γ)/2.
pomozno -/
theorem ob_osnovnici (A B C : ℂ) (γ : ℝ) (hAB : A ≠ B) (h : dist A B = dist A C) (hA : kot B A C = γ) :
    kot A B C = (180 - γ) / 2 ∧ kot A C B = (180 - γ) / 2 := by
  have h1 := enakokrak A B C h
  have h2 := vsota3 A B C hAB.symm
  rw [kot_comm B C A, kot_comm C A B, hA] at h2
  constructor <;> linarith

/-- Trikotnik z vrhom 0 in krakoma do 1 in `smer x` je enakokrak s kotom x pri vrhu.
pomozno -/
theorem zgled_enakokrak (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 180) :
    (0 : ℂ) ≠ 1 ∧ dist (0 : ℂ) 1 = dist 0 (smer x) ∧ kot 1 0 (smer x) = x :=
  ⟨zero_ne_one, by rw [dist_smer, ← smer_0, dist_smer], kot_1_smer h0 h1⟩

/-- Zgled s kotom 40° pri vrhu.
pomozno -/
theorem zgled_40 : (0 : ℂ) ≠ 1 ∧ dist (0 : ℂ) 1 = dist 0 (smer 40) ∧ kot 1 0 (smer 40) = 40 :=
  zgled_enakokrak 40 (by norm_num) (by norm_num)

/-- Zgled s kotom 50° pri vrhu.
pomozno -/
theorem zgled_50 : (0 : ℂ) ≠ 1 ∧ dist (0 : ℂ) 1 = dist 0 (smer 50) ∧ kot 1 0 (smer 50) = 50 :=
  zgled_enakokrak 50 (by norm_num) (by norm_num)

/-- |AB| = |AC|, kot pri A 40°: kota pri B in C sta enaka, skupaj 140°, vsak 70°.
trditev: MAT-TEK-OS/lovljenje-kotov#enakokrak-40
besedilo: »Kota pri B in C sta enaka, ker ležita nasproti enakih stranic. Skupaj merita $180^\circ - 40^\circ = 140^\circ$, vsak torej $70^\circ$.« -/
theorem enakokrak_40 (A B C : ℂ) (hAB : A ≠ B) (h : dist A B = dist A C) (hA : kot B A C = 40) :
    kot A B C = kot A C B ∧ kot A B C + kot A C B = 180 - 40 ∧ (180 : ℝ) - 40 = 140 ∧ kot A B C = 70 ∧
      kot A C B = 70 := by
  obtain ⟨h1, h2⟩ := ob_osnovnici A B C 40 hAB h hA
  rw [h1, h2]; norm_num

example := enakokrak_40 0 1 (smer 40) zgled_40.1
  zgled_40.2.1 zgled_40.2.2

/-- Splošno: enaki stranici dasta enaka kota ob osnovnici in obratno (v obratu trikotnik ni izrojen: kot pri A ni 180°).
trditev: MAT-TEK-OS/lovljenje-kotov#enakokrak-obrat
besedilo: »v enakokrakem trikotniku sta enaka kota **ob osnovnici**, nasproti enakih krakov. Velja tudi obratno: enaka kota pomenita enaki stranici.« -/
theorem enakokrak_obrat (A B C : ℂ) (h : kot B A C ≠ 180) : dist A B = dist A C ↔ kot A B C = kot A C B := by
  have hp := Real.pi_pos.ne'
  constructor
  · exact enakokrak A B C
  · intro e
    refine EuclideanGeometry.dist_eq_of_angle_eq_angle_of_angle_ne_pi ?_ ?_
    · rw [kot, kot] at e
      field_simp at e
      exact e
    · intro e2
      apply h
      rw [kot, e2]; field_simp

example := enakokrak_obrat 0 1 (smer 40) (by
  rw [zgled_40.2.2]; norm_num)

/-- Zunanji kot pri C (D na podaljšku BC čez C, D = C + r(C − B), r > 0) je sokot notranjega in vsota kotov pri A in B.
pomozno -/
theorem zunanji (A B C : ℂ) (r : ℝ) (hr : 0 < r) (hAB : A ≠ B) :
    kot A C (C + r • (C - B)) = 180 - kot A C B ∧ kot A C (C + r • (C - B)) = kot B A C + kot A B C := by
  have e : kot A C (C + r • (C - B)) = 180 - kot A C B := by
    rw [kot_eq, kot_eq, add_sub_cancel_left, kotV_smul_right _ _ hr, show C - B = -(B - C) by ring, kotV_neg_right]
  refine ⟨e, ?_⟩
  have h := vsota3 A B C hAB.symm
  rw [kot_comm B C A, kot_comm C A B] at h
  linarith

/-- Zunanji kot pri C v trikotniku s koti 40°, 70°, 70° meri 180° − 70° = 110° = 40° + 70°; splošno je zunanji kot vsota
nesosednjih notranjih kotov.
trditev: MAT-TEK-OS/lovljenje-kotov#zunanji-kot
besedilo: »Zunanji kot pri C meri $180^\circ - 70^\circ = 110^\circ$, kar je ravno $40^\circ + 70^\circ$. Tako je vedno: **zunanji kot trikotnika je vsota obeh notranjih kotov, ki nista ob njem.**« -/
theorem zunanji_kot (A B C : ℂ) (r : ℝ) (hr : 0 < r) (hAB : A ≠ B) :
    kot A C (C + r • (C - B)) = kot B A C + kot A B C ∧
      (dist A B = dist A C → kot B A C = 40 → kot A C (C + r • (C - B)) = 180 - 70 ∧ (180 : ℝ) - 70 = 110 ∧
        (110 : ℝ) = 40 + 70 ∧ kot A B C = 70) := by
  obtain ⟨h1, h2⟩ := zunanji A B C r hr hAB
  refine ⟨h2, fun h h40 => ?_⟩
  obtain ⟨h3, h4⟩ := ob_osnovnici A B C 40 hAB h h40
  rw [h1, h3, h4]; norm_num

example := (zunanji_kot 0 1 (smer 40) 1 (by norm_num) zero_ne_one).2
  zgled_40.2.1 zgled_40.2.2

/-- Povzetek: zunanji kot trikotnika.
trditev: MAT-TEK-OS/lovljenje-kotov#povzetek-zunanji
besedilo: »Zunanji kot trikotnika je vsota obeh nesosednjih notranjih kotov.« -/
theorem povzetek_zunanji (A B C : ℂ) (r : ℝ) (hr : 0 < r) (hAB : A ≠ B) :
    kot A C (C + r • (C - B)) = kot B A C + kot A B C := (zunanji A B C r hr hAB).2

example := povzetek_zunanji 0 1 (smer 40) 1 (by norm_num) zero_ne_one

/-- Bolj natančno: E = C + (A − B) je na vzporednici z AB skozi C. Poltrak CE razdeli zunanji kot ∠ACD na ∠ACE = α (kot pri A) in
∠ECD = β (kot pri B); zunanji kot je α + β, sokot notranjega γ, zato α + β + γ = 180°.
trditev: MAT-TEK-OS/lovljenje-kotov#zakaj-zunanji
besedilo: »V trikotniku ABC podaljšamo BC čez C in skozi C narišemo vzporednico z AB. Ta razdeli zunanji kot pri C na dva dela: prvi je enak kotu pri A (prečnica AC), drugi kotu pri B (prečnica BC). Zunanji kot je zato $\alpha + \beta$. Ker je zunanji kot sokot notranjega $\gamma$, sledi še $\alpha + \beta + \gamma = 180^\circ$.« -/
theorem zakaj_zunanji (A B C : ℂ) (r α β γ : ℝ) (hr : 0 < r) (hAB : A ≠ B) (hα : kot B A C = α) (hβ : kot A B C = β)
    (hγ : kot A C B = γ) :
    kot A C (C + r • (C - B)) = kot A C (C + (A - B)) + kot (C + (A - B)) C (C + r • (C - B)) ∧
      kot A C (C + (A - B)) = α ∧ kot (C + (A - B)) C (C + r • (C - B)) = β ∧
      kot A C (C + r • (C - B)) = α + β ∧ kot A C (C + r • (C - B)) = 180 - γ ∧ α + β + γ = 180 := by
  have e1 : kot A C (C + (A - B)) = α := by
    rw [← hα, kot_comm B, kot_eq, kot_eq, add_sub_cancel_left, show A - C = -(C - A) by ring,
      show A - B = -(B - A) by ring, kotV_neg_left, kotV_neg_right]; ring
  have e2 : kot (C + (A - B)) C (C + r • (C - B)) = β := by
    rw [← hβ, kot_eq, kot_eq, add_sub_cancel_left, add_sub_cancel_left, kotV_smul_right _ _ hr]
  have e3 : kot A C (C + r • (C - B)) = kot A C (C + (A - B)) + kot (C + (A - B)) C (C + r • (C - B)) := by
    refine kot_vsota _ _ _ _ (by simpa [sub_eq_zero] using hAB) ⟨1, r⁻¹, by norm_num, by positivity, ?_⟩
    rw [add_sub_cancel_left, add_sub_cancel_left, smul_smul, inv_mul_cancel₀ hr.ne', one_smul, one_smul]; ring
  have e4 : kot A C (C + r • (C - B)) = 180 - γ := by
    rw [← hγ, kot_eq, kot_eq, add_sub_cancel_left, kotV_smul_right _ _ hr, show C - B = -(B - C) by ring, kotV_neg_right]
  refine ⟨e3, e1, e2, by rw [e3, e1, e2], e4, ?_⟩
  rw [e3, e1, e2] at e4
  linarith

example := zakaj_zunanji 0 1 (smer 40) 1 _ _ _ (by norm_num) zero_ne_one rfl rfl rfl

/-! ## Posplošitev 3: vsote kotov v likih -/

/-- Mnogokotnik P₀, …, P_{k+2} (n = k + 3 oglišč): diagonale iz P₀ ležijo znotraj kotov pri P₀ in pri P₂, …, P_{k+1}, zato
razrežejo lik na n − 2 = k + 1 trikotnikov. -/
def Pahljaca (P : ℕ → ℂ) (k : ℕ) : Prop :=
  (∀ i < k + 2, P (i + 1) ≠ P 0) ∧ (∀ i < k, Med (P (i + 1)) (P (i + 2)) (P 0) (P (i + 3))) ∧
    ∀ i < k, Med (P 1) (P 0) (P (i + 2)) (P (i + 3))

/-- Oglišča P₀, …, P_{k+2} so v strogo konveksni legi, naštetih nasprotno smeri urinega kazalca. -/
def Konveksen (P : ℕ → ℂ) (k : ℕ) : Prop := ∀ a b c : ℕ, a < b → b < c → c < k + 3 →
  0 < ((P b).re - (P a).re) * ((P c).im - (P a).im) - ((P b).im - (P a).im) * ((P c).re - (P a).re)

/-- Vsota notranjih kotov mnogokotnika P₀, …, P_{k+2}: koti pri P₀, P₁, P₂ … P_{k+1} in P_{k+2}. -/
noncomputable def vsotaNotranjih (P : ℕ → ℂ) (k : ℕ) : ℝ :=
  kot (P 1) (P 0) (P (k + 2)) + kot (P 0) (P 1) (P 2) +
    ∑ i ∈ Finset.range k, kot (P (i + 1)) (P (i + 2)) (P (i + 3)) + kot (P (k + 1)) (P (k + 2)) (P 0)

/-- Vsota zunanjih kotov (sokotov notranjih). -/
noncomputable def vsotaZunanjih (P : ℕ → ℂ) (k : ℕ) : ℝ :=
  (180 - kot (P 1) (P 0) (P (k + 2))) + (180 - kot (P 0) (P 1) (P 2)) +
    ∑ i ∈ Finset.range k, (180 - kot (P (i + 1)) (P (i + 2)) (P (i + 3))) +
    (180 - kot (P (k + 1)) (P (k + 2)) (P 0))

/-- Vsota notranjih kotov je (k + 1) · 180: indukcija po številu trikotnikov.
pomozno -/
theorem vsota_pahljace (P : ℕ → ℂ) (k : ℕ) (h : Pahljaca P k) : vsotaNotranjih P k = (k + 1) * 180 := by
  induction k with
  | zero =>
    have h1 := vsota3 (P 0) (P 1) (P 2) (h.1 0 (by norm_num))
    rw [kot_comm (P 2)] at h1
    simp only [vsotaNotranjih, Finset.range_zero, Finset.sum_empty, zero_add, Nat.cast_zero, one_mul]
    linarith
  | succ k ih =>
    obtain ⟨h1, h2, h3⟩ := h
    have ih' := ih ⟨fun i hi => h1 i (by omega), fun i hi => h2 i (by omega), fun i hi => h3 i (by omega)⟩
    have e1 := kot_vsota _ _ _ _ (h1 (k + 1) (by omega)) (h3 k (by omega))
    have e2 := kot_vsota _ _ _ _ (h1 (k + 1) (by omega)).symm (h2 k (by omega))
    have e3 := vsota3 (P 0) (P (k + 2)) (P (k + 3)) (h1 (k + 1) (by omega))
    rw [kot_comm (P (k + 3)) (P 0)] at e3
    simp only [vsotaNotranjih] at ih' ⊢
    rw [Finset.sum_range_succ, show k + 1 + 2 = k + 3 from rfl, show k + 1 + 1 = k + 2 from rfl, e1, e2]
    push_cast
    linarith

/-- Kriterij za `Med` s križnimi produkti (oba smisla vrtenja).
pomozno -/
theorem med_kriz (A V B C : ℂ)
    (h : let a := A - V; let b := B - V; let c := C - V
      (0 < a.re * c.im - a.im * c.re ∧ 0 ≤ b.re * c.im - b.im * c.re ∧ 0 ≤ a.re * b.im - a.im * b.re) ∨
        (a.re * c.im - a.im * c.re < 0 ∧ b.re * c.im - b.im * c.re ≤ 0 ∧ a.re * b.im - a.im * b.re ≤ 0)) :
    Med A V B C := by
  simp only at h
  set a := A - V
  set b := B - V
  set c := C - V
  have hd : a.re * c.im - a.im * c.re ≠ 0 := by rcases h with h | h <;> [exact h.1.ne'; exact h.1.ne]
  refine ⟨(b.re * c.im - b.im * c.re) / (a.re * c.im - a.im * c.re),
    (a.re * b.im - a.im * b.re) / (a.re * c.im - a.im * c.re), ?_, ?_, ?_⟩
  · rcases h with h | h
    · exact div_nonneg h.2.1 h.1.le
    · exact div_nonneg_of_nonpos h.2.1 h.1.le
  · rcases h with h | h
    · exact div_nonneg h.2.2 h.1.le
    · exact div_nonneg_of_nonpos h.2.2 h.1.le
  · change b = _ • a + _ • c
    apply Complex.ext
    · simp only [Complex.add_re, Complex.smul_re, smul_eq_mul]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff hd]; ring
    · simp only [Complex.add_im, Complex.smul_im, smul_eq_mul]
      rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff hd]; ring

/-- Vsak konveksni mnogokotnik izpolnjuje pogoj `Pahljaca`.
pomozno -/
theorem konveksen_pahljaca (P : ℕ → ℂ) (k : ℕ) (h : Konveksen P k) : Pahljaca P k := by
  refine ⟨fun i hi e => ?_, fun i hi => ?_, fun i hi => ?_⟩
  · rcases Nat.lt_or_ge (i + 1) (k + 2) with h1 | h1
    · have := h 0 (i + 1) (i + 2) (by omega) (by omega) (by omega); rw [e] at this; linarith
    · have := h 0 1 (i + 1) (by omega) (by omega) (by omega); rw [e] at this; linarith
  · apply med_kriz
    have h1 := h (i + 1) (i + 2) (i + 3) (by omega) (by omega) (by omega)
    have h2 := h 0 (i + 2) (i + 3) (by omega) (by omega) (by omega)
    have h3 := h 0 (i + 1) (i + 2) (by omega) (by omega) (by omega)
    simp only [Complex.sub_re, Complex.sub_im]
    right; refine ⟨?_, ?_, ?_⟩ <;> nlinarith
  · apply med_kriz
    have h1 := h 0 1 (i + 3) (by omega) (by omega) (by omega)
    have h2 := h 0 (i + 2) (i + 3) (by omega) (by omega) (by omega)
    simp only [Complex.sub_re, Complex.sub_im]
    left; refine ⟨by linarith, by linarith, ?_⟩
    rcases Nat.eq_zero_or_pos i with rfl | hi0
    · simp only [Nat.zero_add]
      have := h 0 1 2 (by omega) (by omega) (by omega); linarith
    · have := h 0 1 (i + 2) (by omega) (by omega) (by omega); linarith

/-- Zgled petkotnika: (0,0), (1,0), (2,1), (1,2), (0,1). -/
def pet : ℕ → ℂ := fun i => [⟨0, 0⟩, ⟨1, 0⟩, ⟨2, 1⟩, ⟨1, 2⟩, ⟨0, 1⟩].getD i 0

/-- Zgled osemkotnika: (0,0), (2,0), (3,1), (3,3), (2,4), (0,4), (−1,3), (−1,1). -/
def osem : ℕ → ℂ := fun i =>
  [⟨0, 0⟩, ⟨2, 0⟩, ⟨3, 1⟩, ⟨3, 3⟩, ⟨2, 4⟩, ⟨0, 4⟩, ⟨-1, 3⟩, ⟨-1, 1⟩].getD i 0

/-- Zgled petkotnika izpolnjuje pogoj.
pomozno -/
theorem pet_ok : Pahljaca pet 2 := by
  refine ⟨?_, ?_, ?_⟩ <;> intro i hi <;> interval_cases i <;>
    first
    | (apply med_kriz; norm_num [pet])
    | (simp only [pet]; norm_num [Complex.ext_iff])

/-- Zgled osemkotnika izpolnjuje pogoj.
pomozno -/
theorem osem_ok : Pahljaca osem 5 := by
  refine ⟨?_, ?_, ?_⟩ <;> intro i hi <;> interval_cases i <;>
    first
    | (apply med_kriz; norm_num [osem])
    | (simp only [osem]; norm_num [Complex.ext_iff])

/-- Zgled petkotnika je konveksen.
pomozno -/
theorem pet_konveksen : Konveksen pet 2 := by
  intro a b c h1 h2 h3
  interval_cases c <;> interval_cases b <;> interval_cases a <;> norm_num [pet]

example := konveksen_pahljaca pet 2 pet_konveksen

/-- Petkotnik: diagonali iz P₀ ga razrežeta na 3 trikotnike, njihovi koti sestavijo notranje kote; vsota je 3 · 180° = 540°.
trditev: MAT-TEK-OS/lovljenje-kotov#petkotnik
besedilo: »Obe diagonali iz enega oglišča razrežeta petkotnik na $3$ trikotnike, katerih koti skupaj sestavijo notranje kote petkotnika. Vsota je $3 \cdot 180^\circ = 540^\circ$.« -/
theorem petkotnik (P : ℕ → ℂ) (h : Pahljaca P 2) :
    vsotaNotranjih P 2 = (kot (P 0) (P 1) (P 2) + kot (P 1) (P 2) (P 0) + kot (P 2) (P 0) (P 1)) +
        (kot (P 0) (P 2) (P 3) + kot (P 2) (P 3) (P 0) + kot (P 3) (P 0) (P 2)) +
        (kot (P 0) (P 3) (P 4) + kot (P 3) (P 4) (P 0) + kot (P 4) (P 0) (P 3)) ∧
      vsotaNotranjih P 2 = 3 * 180 ∧ (3 : ℝ) * 180 = 540 := by
  have h0 := vsota_pahljace P 2 h
  refine ⟨?_, by rw [h0]; norm_num, by norm_num⟩
  rw [h0, vsota3 _ _ _ (h.1 0 (by norm_num)), vsota3 _ _ _ (h.1 1 (by norm_num)), vsota3 _ _ _ (h.1 2 (by norm_num))]
  norm_num

example := petkotnik pet pet_ok

/-- Diagonale iz P₀ razrežejo n-kotnik (n ≥ 3) na n − 2 trikotnikov P₀PᵢPᵢ₊₁, katerih koti skupaj sestavijo notranje kote; vsota
notranjih kotov je zato (n − 2) · 180°.
trditev: MAT-TEK-OS/lovljenje-kotov#vsota-notranjih
besedilo: »Trikotnikov je $n - 2$, zato je vsota notranjih kotov« -/
theorem vsota_n (n : ℕ) (hn : 3 ≤ n) (P : ℕ → ℂ) (h : Pahljaca P (n - 3)) :
    vsotaNotranjih P (n - 3) = ∑ i ∈ Finset.range (n - 2),
        (kot (P 0) (P (i + 1)) (P (i + 2)) + kot (P (i + 1)) (P (i + 2)) (P 0) + kot (P (i + 2)) (P 0) (P (i + 1))) ∧
      vsotaNotranjih P (n - 3) = (n - 2) * 180 := by
  have e : vsotaNotranjih P (n - 3) = (n - 2) * 180 := by
    rw [vsota_pahljace P _ h, Nat.cast_sub hn]; push_cast; ring
  refine ⟨?_, e⟩
  rw [e, Finset.sum_congr rfl fun i hi => vsota3 (P 0) (P (i + 1)) (P (i + 2))
    (h.1 i (by have := Finset.mem_range.mp hi; omega)), Finset.sum_const, Finset.card_range, nsmul_eq_mul,
    Nat.cast_sub (by omega)]
  norm_num

example := vsota_n 5 (by norm_num) pet pet_ok

/-- Iz enega oglišča (0) gre n − 3 diagonal: do vseh oglišč razen do sebe (0) in do sosedov (1 in n − 1).
trditev: MAT-TEK-OS/lovljenje-kotov#stevilo-diagonal
besedilo: »Pri $n$-kotniku gre iz enega oglišča $n - 3$ diagonal (ne do sebe in ne do sosedov).« -/
theorem stevilo_diagonal (n : ℕ) (hn : 3 ≤ n) :
    ((Finset.range n).filter fun j => j ≠ 0 ∧ j ≠ 1 ∧ j ≠ n - 1).card = n - 3 := by
  have : ((Finset.range n).filter fun j => j ≠ 0 ∧ j ≠ 1 ∧ j ≠ n - 1) = Finset.Ico 2 (n - 1) := by
    ext j
    simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]
    omega
  rw [this, Nat.card_Ico]; omega

example := stevilo_diagonal 8 (by norm_num)

/-- Povzetek: vsota notranjih je (n − 2) · 180°, vsota zunanjih 360° (n = k + 3).
trditev: MAT-TEK-OS/lovljenje-kotov#povzetek-vsote
besedilo: »Vsota notranjih kotov $n$-kotnika je $(n - 2) \cdot 180^\circ$; zunanji koti konveksnega lika dajo $360^\circ$.« -/
theorem povzetek_vsote (n : ℕ) (hn : 3 ≤ n) (P : ℕ → ℂ) (h : Pahljaca P (n - 3)) :
    vsotaNotranjih P (n - 3) = (n - 2) * 180 ∧ vsotaZunanjih P (n - 3) = 360 := by
  have h1 := (vsota_n n hn P h).2
  refine ⟨h1, ?_⟩
  have h2 : vsotaZunanjih P (n - 3) = n * 180 - vsotaNotranjih P (n - 3) := by
    rw [vsotaZunanjih, vsotaNotranjih, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul,
      Nat.cast_sub hn]
    push_cast
    ring
  rw [h2, h1]; ring

example := povzetek_vsote 8 (by norm_num) osem osem_ok

/-- Zunanji koti konveksnega lika dajo skupaj 360°.
trditev: MAT-TEK-OS/lovljenje-kotov#zunanji-360
besedilo: »Zunanji koti (vsak je sokot notranjega) dajo pri vsakem konveksnem liku skupaj $360^\circ$« -/
theorem zunanji_360 (n : ℕ) (hn : 3 ≤ n) (P : ℕ → ℂ) (h : Pahljaca P (n - 3)) : vsotaZunanjih P (n - 3) = 360 :=
  (povzetek_vsote n hn P h).2

example := zunanji_360 5 (by norm_num) pet pet_ok

/-- Vsak konveksni n-kotnik (n ≥ 3): vsota notranjih kotov je (n − 2) · 180°, vsota zunanjih 360°.
trditev: MAT-TEK-OS/lovljenje-kotov#konveksni-koti
besedilo: »zunanji koti konveksnega lika dajo $360^\circ$« -/
theorem konveksni_koti (n : ℕ) (hn : 3 ≤ n) (P : ℕ → ℂ) (h : Konveksen P (n - 3)) :
    vsotaNotranjih P (n - 3) = (n - 2) * 180 ∧ vsotaZunanjih P (n - 3) = 360 :=
  povzetek_vsote n hn P (konveksen_pahljaca P _ h)

example := konveksni_koti 5 (by norm_num) pet pet_konveksen

/-- Premisli (notranja točka): 5 · 180° − 360° = 540° je vsota notranjih kotov petkotnika; splošno n · 180° − 360° = (n − 2) · 180°.
trditev: MAT-TEK-OS/lovljenje-kotov#notranja-tocka
besedilo: »$5 \cdot 180^\circ - 360^\circ = 540^\circ$, enako kot prej. Splošno $n \cdot 180^\circ - 360^\circ = (n-2) \cdot 180^\circ$.« -/
theorem notranja_tocka (P : ℕ → ℂ) (h : Pahljaca P 2) :
    (5 : ℝ) * 180 - 360 = 540 ∧ vsotaNotranjih P 2 = 540 ∧ ∀ n : ℝ, n * 180 - 360 = (n - 2) * 180 := by
  refine ⟨by norm_num, by rw [(petkotnik P h).2.1]; norm_num, fun n => by ring⟩

example := notranja_tocka pet pet_ok

/-- Osemkotnik: (8 − 2) · 180° = 1080°, ne 8 · 180° = 1440°.
trditev: MAT-TEK-OS/lovljenje-kotov#napaka-osemkotnik
besedilo: »Kdor misli, da ima $n$-kotnik $n$ trikotnikov, dobi za osemkotnik $1440^\circ$. Iz enega oglišča je trikotnikov le $n - 2$, zato je vsota $(8 - 2) \cdot 180^\circ = 1080^\circ$.« -/
theorem napaka_osemkotnik (P : ℕ → ℂ) (h : Pahljaca P 5) :
    (8 : ℝ) * 180 = 1440 ∧ vsotaNotranjih P 5 = (8 - 2) * 180 ∧ ((8 : ℝ) - 2) * 180 = 1080 ∧
      vsotaNotranjih P 5 ≠ 1440 := by
  have h1 := (vsota_n 8 (by norm_num) P h).2
  norm_num at h1 ⊢
  rw [h1]; norm_num

example := napaka_osemkotnik osem osem_ok

/-- Preveri se 5: iz oglišča osemkotnika gre 5 diagonal, trikotnikov je 6 = 8 − 2, vsota je 1080°.
trditev: MAT-TEK-OS/lovljenje-kotov#kviz-5
besedilo: »Iz enega oglišča gre $5$ diagonal, ki osemkotnik razrežejo na $6$ trikotnikov: $(8 - 2) \cdot 180^\circ = 1080^\circ$.« -/
theorem kviz5 (P : ℕ → ℂ) (h : Pahljaca P 5) :
    ((Finset.range 8).filter fun j => j ≠ 0 ∧ j ≠ 1 ∧ j ≠ 7).card = 5 ∧
      vsotaNotranjih P 5 = ∑ i ∈ Finset.range 6,
        (kot (P 0) (P (i + 1)) (P (i + 2)) + kot (P (i + 1)) (P (i + 2)) (P 0) + kot (P (i + 2)) (P 0) (P (i + 1))) ∧
      vsotaNotranjih P 5 = (8 - 2) * 180 ∧ ((8 : ℝ) - 2) * 180 = 1080 := by
  obtain ⟨-, h1, h2, -⟩ := napaka_osemkotnik P h
  refine ⟨by decide, ?_, h1, h2⟩
  rw [Finset.sum_congr rfl fun i hi => vsota3 (P 0) (P (i + 1)) (P (i + 2))
    (h.1 i (by have := Finset.mem_range.mp hi; omega)), h1, Finset.sum_const, Finset.card_range]
  norm_num

example := kviz5 osem osem_ok

/-! ## Pravilni n-kotnik -/

/-- Trikotnik iz središča in točk krožnice pri x in x + θ (0 < θ < 180): kot ob središču θ, kota ob osnovnici (180 − θ)/2.
pomozno -/
theorem srediscni (x θ : ℝ) (h0 : 0 < θ) (h1 : θ < 180) :
    kot (smer x) 0 (smer (x + θ)) = θ ∧ kot 0 (smer x) (smer (x + θ)) = (180 - θ) / 2 ∧
      kot 0 (smer (x + θ)) (smer x) = (180 - θ) / 2 := by
  have e : kot (smer x) 0 (smer (x + θ)) = θ := by
    rw [kot_eq, sub_zero, sub_zero, kotV_smer (by linarith) (by linarith), show x - (x + θ) = -θ by ring, abs_neg,
      abs_of_pos h0]
  exact ⟨e, ob_osnovnici 0 _ _ θ (smer_ne x).symm (by rw [dist_smer, dist_smer]) e⟩

/-- Kot pri srednji od treh zaporednih točk krožnice (korak θ, 0 < θ < 180) je vsota dveh kotov ob osnovnici, 180 − θ.
pomozno -/
theorem obodni (x θ : ℝ) (h0 : 0 < θ) (h1 : θ < 180) :
    kot (smer x) (smer (x + θ)) (smer (x + θ + θ)) =
        kot (smer x) (smer (x + θ)) 0 + kot 0 (smer (x + θ)) (smer (x + θ + θ)) ∧
      kot (smer x) (smer (x + θ)) (smer (x + θ + θ)) = 180 - θ := by
  have hp := Real.pi_pos
  have hc : Real.cos (θ * π / 180) < 1 := by
    have h2 : θ * π / 180 < π := by rw [div_lt_iff₀ (by norm_num)]; nlinarith
    have := Real.cos_lt_cos_of_nonneg_of_le_pi le_rfl h2.le (by positivity : 0 < θ * π / 180)
    rwa [Real.cos_zero] at this
  have hm : Med (smer x) (smer (x + θ)) 0 (smer (x + θ + θ)) := by
    refine ⟨1 / (2 - 2 * Real.cos (θ * π / 180)), 1 / (2 - 2 * Real.cos (θ * π / 180)), ?_, ?_, ?_⟩
    · apply div_nonneg <;> linarith
    · apply div_nonneg <;> linarith
    have hne : (2 - 2 * Real.cos (θ * π / 180)) ≠ 0 := by linarith
    have a1 : x * π / 180 = (x + θ) * π / 180 - θ * π / 180 := by ring
    have a2 : (x + θ + θ) * π / 180 = (x + θ) * π / 180 + θ * π / 180 := by ring
    apply Complex.ext
    · simp only [Complex.add_re, Complex.sub_re, Complex.smul_re, smul_eq_mul, Complex.zero_re, (smer_re_im _).1]
      rw [a1, a2, Real.cos_sub, Real.cos_add]
      field_simp
      ring
    · simp only [Complex.add_im, Complex.sub_im, Complex.smul_im, smul_eq_mul, Complex.zero_im, (smer_re_im _).2]
      rw [a1, a2, Real.sin_sub, Real.sin_add]
      field_simp
      ring
  have e := kot_vsota _ _ _ _ (smer_ne (x + θ)).symm hm
  refine ⟨e, ?_⟩
  rw [e, kot_comm (smer x), (srediscni x θ h0 h1).2.2, (srediscni (x + θ) θ h0 h1).2.1]; ring

/-- Zaporedna oglišča pravilnega n-kotnika se razlikujejo za kot 360/n.
pomozno -/
theorem pravilni_succ (n k : ℕ) : pravilni n (k + 1) = smer (360 / n * k + 360 / n) := by
  rw [pravilni]; congr 1; push_cast; ring

/-- 0 < 360/n < 180 za n ≥ 3.
pomozno -/
theorem korak_meje (n : ℕ) (hn : 3 ≤ n) : (0 : ℝ) < 360 / n ∧ (360 : ℝ) / n < 180 := by
  have h : (3 : ℝ) ≤ n := by exact_mod_cast hn
  exact ⟨by positivity, by rw [div_lt_iff₀ (by linarith)]; linarith⟩

/-- Notranji kot pravilnega n-kotnika (n ≥ 3) pri vsakem oglišču je 180 − 360/n.
pomozno -/
theorem notranji_pravilni (n k : ℕ) (hn : 3 ≤ n) :
    kot (pravilni n k) (pravilni n (k + 1)) (pravilni n (k + 2)) = 180 - 360 / n := by
  obtain ⟨h0, h1⟩ := korak_meje n hn
  have := (obodni (360 / n * k) (360 / n) h0 h1).2
  rw [← this, pravilni_succ, pravilni]
  congr 1
  rw [pravilni]; congr 1; push_cast; ring

/-- Notranji kot pravilnega n-kotnika meri (n − 2) · 180°/n pri vsakem oglišču.
trditev: MAT-TEK-OS/lovljenje-kotov#notranji-kot-pravilnega
besedilo: »$\alpha = \dfrac{(n-2) \cdot 180^\circ}{n}$« -/
theorem notranji_kot_pravilnega (n k : ℕ) (hn : 3 ≤ n) :
    kot (pravilni n k) (pravilni n (k + 1)) (pravilni n (k + 2)) = (n - 2) * 180 / n := by
  have h : (n : ℝ) ≠ 0 := by positivity
  rw [notranji_pravilni n k hn]; field_simp; ring

example := notranji_kot_pravilnega 12 0 (by norm_num)

/-- Vrstica tabele za n = 3 (enakostranični trikotnik): vsota 180°, notranji 60°, zunanji 120°.
trditev: MAT-TEK-OS/lovljenje-kotov#tabela-3
besedilo: »$3$ | $180^\circ$ | $60^\circ$ | $120^\circ$« -/
theorem tabela_3 (k : ℕ) :
    ∑ i ∈ Finset.range 3, kot (pravilni 3 i) (pravilni 3 (i + 1)) (pravilni 3 (i + 2)) = 180 ∧
      kot (pravilni 3 k) (pravilni 3 (k + 1)) (pravilni 3 (k + 2)) = 60 ∧
      180 - kot (pravilni 3 k) (pravilni 3 (k + 1)) (pravilni 3 (k + 2)) = 120 := by
  simp only [notranji_pravilni 3 _ (by norm_num), Finset.sum_const, Finset.card_range]; norm_num

/-- Vrstica tabele za n = 4 (kvadrat): vsota 360°, notranji 90°, zunanji 90°.
trditev: MAT-TEK-OS/lovljenje-kotov#tabela-4
besedilo: »$4$ | $360^\circ$ | $90^\circ$ | $90^\circ$« -/
theorem tabela_4 (k : ℕ) :
    ∑ i ∈ Finset.range 4, kot (pravilni 4 i) (pravilni 4 (i + 1)) (pravilni 4 (i + 2)) = 360 ∧
      kot (pravilni 4 k) (pravilni 4 (k + 1)) (pravilni 4 (k + 2)) = 90 ∧
      180 - kot (pravilni 4 k) (pravilni 4 (k + 1)) (pravilni 4 (k + 2)) = 90 := by
  simp only [notranji_pravilni 4 _ (by norm_num), Finset.sum_const, Finset.card_range]; norm_num

/-- Vrstica tabele za n = 5 (pravilni petkotnik): vsota 540°, notranji 108°, zunanji 72°.
trditev: MAT-TEK-OS/lovljenje-kotov#tabela-5
besedilo: »$5$ | $540^\circ$ | $108^\circ$ | $72^\circ$« -/
theorem tabela_5 (k : ℕ) :
    ∑ i ∈ Finset.range 5, kot (pravilni 5 i) (pravilni 5 (i + 1)) (pravilni 5 (i + 2)) = 540 ∧
      kot (pravilni 5 k) (pravilni 5 (k + 1)) (pravilni 5 (k + 2)) = 108 ∧
      180 - kot (pravilni 5 k) (pravilni 5 (k + 1)) (pravilni 5 (k + 2)) = 72 := by
  simp only [notranji_pravilni 5 _ (by norm_num), Finset.sum_const, Finset.card_range]; norm_num

/-- Vrstica tabele za n = 6 (pravilni šestkotnik): vsota 720°, notranji 120°, zunanji 60°.
trditev: MAT-TEK-OS/lovljenje-kotov#tabela-6
besedilo: »$6$ | $720^\circ$ | $120^\circ$ | $60^\circ$« -/
theorem tabela_6 (k : ℕ) :
    ∑ i ∈ Finset.range 6, kot (pravilni 6 i) (pravilni 6 (i + 1)) (pravilni 6 (i + 2)) = 720 ∧
      kot (pravilni 6 k) (pravilni 6 (k + 1)) (pravilni 6 (k + 2)) = 120 ∧
      180 - kot (pravilni 6 k) (pravilni 6 (k + 1)) (pravilni 6 (k + 2)) = 60 := by
  simp only [notranji_pravilni 6 _ (by norm_num), Finset.sum_const, Finset.card_range]; norm_num

/-- Pogoste napake: 360°/n je zunanji kot; pri petkotniku 72°, notranji 180° − 72° = 108°.
trditev: MAT-TEK-OS/lovljenje-kotov#napaka-zunanji
besedilo: »$\dfrac{360^\circ}{n}$ je zunanji kot pravilnega $n$-kotnika. Za petkotnik je to $72^\circ$, notranji kot pa $180^\circ - 72^\circ = 108^\circ$.« -/
theorem napaka_zunanji (n k : ℕ) (hn : 3 ≤ n) :
    180 - kot (pravilni n k) (pravilni n (k + 1)) (pravilni n (k + 2)) = 360 / n ∧ (360 : ℝ) / 5 = 72 ∧
      kot (pravilni 5 k) (pravilni 5 (k + 1)) (pravilni 5 (k + 2)) = 180 - 72 ∧ (180 : ℝ) - 72 = 108 := by
  rw [notranji_pravilni n k hn, notranji_pravilni 5 k (by norm_num)]
  refine ⟨by ring, ?_, ?_, ?_⟩ <;> norm_num

example := napaka_zunanji 5 0 (by norm_num)

/-- Pravilni šestkotnik: zunanji kot (obrat na vogalu) je 360° : 6 = 60°.
trditev: MAT-TEK-OS/lovljenje-kotov#obrat-sestkotnik
besedilo: »Pri pravilnem šestkotniku je vsak obrat $360^\circ : 6 = 60^\circ$.« -/
theorem obrat_sestkotnik (k : ℕ) :
    180 - kot (pravilni 6 k) (pravilni 6 (k + 1)) (pravilni 6 (k + 2)) = 360 / 6 ∧ (360 : ℝ) / 6 = 60 := by
  rw [notranji_pravilni 6 k (by norm_num)]; norm_num

/-- Preveri se 2: notranji koti za n = 3, 4, 5, 6 so 60°, 90°, 108°, 120°; z n naraščajo, so manjši od 180° in se mu
približujejo.
trditev: MAT-TEK-OS/lovljenje-kotov#kviz-2
besedilo: »Notranji koti so $60^\circ$, $90^\circ$, $108^\circ$ in $120^\circ$: z več oglišči se notranji kot veča in se približuje $180^\circ$.« -/
theorem kviz2 :
    (kot (pravilni 3 0) (pravilni 3 1) (pravilni 3 2) = 60 ∧ kot (pravilni 4 0) (pravilni 4 1) (pravilni 4 2) = 90 ∧
      kot (pravilni 5 0) (pravilni 5 1) (pravilni 5 2) = 108 ∧
      kot (pravilni 6 0) (pravilni 6 1) (pravilni 6 2) = 120) ∧
    (∀ n m : ℕ, 3 ≤ n → n < m → kot (pravilni n 0) (pravilni n 1) (pravilni n 2) <
      kot (pravilni m 0) (pravilni m 1) (pravilni m 2)) ∧
    Filter.Tendsto (fun n : ℕ => kot (pravilni n 0) (pravilni n 1) (pravilni n 2)) Filter.atTop (nhds 180) := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_, ?_⟩
  · rw [notranji_pravilni 3 0 (by norm_num)]; norm_num
  · rw [notranji_pravilni 4 0 (by norm_num)]; norm_num
  · rw [notranji_pravilni 5 0 (by norm_num)]; norm_num
  · rw [notranji_pravilni 6 0 (by norm_num)]; norm_num
  · intro n m hn hm
    rw [notranji_pravilni n 0 hn, notranji_pravilni m 0 (by omega)]
    have h1 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
    have h2 : (n : ℝ) < m := by exact_mod_cast hm
    have := div_lt_div_of_pos_left (by norm_num : (0 : ℝ) < 360) h1 h2
    linarith
  · have h : Filter.Tendsto (fun n : ℕ => (180 : ℝ) - 360 / n) Filter.atTop (nhds (180 - 0)) :=
      tendsto_const_nhds.sub (tendsto_const_div_atTop_nhds_zero_nat 360)
    rw [sub_zero] at h
    refine h.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop 3] with n hn
    exact (notranji_pravilni n 0 hn).symm

example := kviz2.2.1 5 6 (by norm_num) (by norm_num)

/-! ## Primer 1: pravilni dvanajstkotnik -/

/-- Korak 1: vsota vseh 12 notranjih kotov je (12 − 2) · 180° = 1800°.
trditev: MAT-TEK-OS/lovljenje-kotov#dvanajstkotnik-vsota
besedilo: »Vsota notranjih kotov: $(12 - 2) \cdot 180^\circ = 1800^\circ$.« -/
theorem dvanajst_vsota :
    ∑ k ∈ Finset.range 12, kot (pravilni 12 k) (pravilni 12 (k + 1)) (pravilni 12 (k + 2)) = (12 - 2) * 180 ∧
      ((12 : ℝ) - 2) * 180 = 1800 := by
  simp only [notranji_pravilni 12 _ (by norm_num), Finset.sum_const, Finset.card_range]; norm_num

/-- Korak 2: vsi koti so enaki, vsak 1800° : 12 = 150°.
trditev: MAT-TEK-OS/lovljenje-kotov#dvanajstkotnik-kot
besedilo: »Vsi koti so enaki: $\alpha = 1800^\circ : 12 = 150^\circ$.« -/
theorem dvanajst_kot (k : ℕ) :
    kot (pravilni 12 k) (pravilni 12 (k + 1)) (pravilni 12 (k + 2)) = 1800 / 12 ∧ (1800 : ℝ) / 12 = 150 := by
  rw [notranji_pravilni 12 k (by norm_num)]; norm_num

/-- Korak 3: 12 središčnih kotov sestavi poln kot, vsak meri 360° : 12 = 30°.
trditev: MAT-TEK-OS/lovljenje-kotov#dvanajstkotnik-sredisce
besedilo: »središče S krožnice povežemo z dvema sosednjima ogliščema. Dvanajst takih kotov ob S sestavi poln kot, zato vsak meri $360^\circ : 12 = 30^\circ$.« -/
theorem dvanajst_sredisce (k : ℕ) :
    ∑ i ∈ Finset.range 12, kot (pravilni 12 i) 0 (pravilni 12 (i + 1)) = 360 ∧
      kot (pravilni 12 k) 0 (pravilni 12 (k + 1)) = 360 / 12 ∧ (360 : ℝ) / 12 = 30 := by
  have h : ∀ i : ℕ, kot (pravilni 12 i) 0 (pravilni 12 (i + 1)) = 360 / 12 := by
    intro i
    obtain ⟨h0, h1⟩ := korak_meje 12 (by norm_num)
    have := (srediscni (360 / (12 : ℕ) * i) _ h0 h1).1
    rw [pravilni_succ, pravilni, this]; norm_num
  simp only [h, Finset.sum_const, Finset.card_range]; norm_num

/-- Korak 4: trikotnik iz središča in sosednjih oglišč je enakokrak (polmera), kota ob osnovnici sta (180° − 30°) : 2 = 75°.
trditev: MAT-TEK-OS/lovljenje-kotov#dvanajstkotnik-osnovnica
besedilo: »Trikotnik iz S in dveh sosednjih oglišč je enakokrak, ker sta stranici iz S polmera. Kota ob osnovnici merita vsak $(180^\circ - 30^\circ) : 2 = 75^\circ$.« -/
theorem dvanajst_osnovnica (k : ℕ) :
    dist 0 (pravilni 12 k) = dist 0 (pravilni 12 (k + 1)) ∧
      kot 0 (pravilni 12 k) (pravilni 12 (k + 1)) = (180 - 30) / 2 ∧
      kot 0 (pravilni 12 (k + 1)) (pravilni 12 k) = (180 - 30) / 2 ∧ ((180 : ℝ) - 30) / 2 = 75 := by
  obtain ⟨h0, h1⟩ := korak_meje 12 (by norm_num)
  obtain ⟨-, h2, h3⟩ := srediscni (360 / (12 : ℕ) * k) _ h0 h1
  rw [pravilni_succ, pravilni, h2, h3, dist_smer, dist_smer]; norm_num

/-- Korak 5: ob oglišču se stikata dva taka kota, α = 2 · 75° = 150°.
trditev: MAT-TEK-OS/lovljenje-kotov#dvanajstkotnik-skupaj
besedilo: »Ob vsakem oglišču se stikata dva taka kota: $\alpha = 2 \cdot 75^\circ = 150^\circ$.« -/
theorem dvanajst_skupaj (k : ℕ) :
    kot (pravilni 12 k) (pravilni 12 (k + 1)) (pravilni 12 (k + 2)) =
        kot (pravilni 12 k) (pravilni 12 (k + 1)) 0 + kot 0 (pravilni 12 (k + 1)) (pravilni 12 (k + 2)) ∧
      kot (pravilni 12 k) (pravilni 12 (k + 1)) (pravilni 12 (k + 2)) = 2 * 75 ∧ (2 : ℝ) * 75 = 150 := by
  have h1 := (dvanajst_osnovnica k).2.2.1
  have h2 := (dvanajst_osnovnica (k + 1)).2.1
  have h3 := (dvanajst_kot k).1
  rw [kot_comm _ _ 0, h1, show k + 2 = k + 1 + 1 from rfl, h2, show k + 1 + 1 = k + 2 from rfl, h3]; norm_num

/-! ## Primer 2: trapez, C − D = k(B − A), k > 0 -/

/-- Kota ob kraku trapeza sta suplementarna; v enakokrakem trikotniku sta kota ob osnovnici enaka.
trditev: MAT-TEK-OS/lovljenje-kotov#trapez-pravilo
besedilo: »kota ob kraku trapeza: $\angle DAB + \angle ADC = 180^\circ$; v enakokrakem trikotniku sta kota ob osnovnici enaka« -/
theorem trapez_pravilo (A B C D : ℂ) (k : ℝ) (hk : 0 < k) (h : C - D = k • (B - A)) :
    kot D A B + kot A D C = 180 ∧ (dist D A = dist D C → kot D A C = kot D C A) := by
  refine ⟨?_, enakokrak D A C⟩
  rw [kot_eq, kot_eq, h, kotV_smul_right _ _ hk, show A - D = -(D - A) by ring, kotV_neg_left]; ring

/-- Vsi koti trapeza z |DA| = |DC| in kotom 70° pri A.
pomozno -/
theorem trapez_vse (A B C D : ℂ) (k : ℝ) (hk : 0 < k) (h : C - D = k • (B - A)) (hAD : A ≠ D)
    (hd : dist D A = dist D C) (h70 : kot D A B = 70) :
    kot A D C = 110 ∧ kot D A C = 35 ∧ kot A C D = 35 ∧ kot C A B = 35 := by
  have h1 : kot A D C = 110 := by linarith [(trapez_pravilo A B C D k hk h).1]
  obtain ⟨h2, h3⟩ := ob_osnovnici D A C 110 hAD.symm hd h1
  have h3' : kot A C D = 35 := by rw [kot_comm, h3]; norm_num
  refine ⟨h1, by rw [h2]; norm_num, h3', ?_⟩
  rw [← h3', kot_eq, kot_eq, show A - C = -(C - A) by ring, show D - C = -(C - D) by ring, h, kotV_neg_left,
    kotV_neg_right, kotV_smul_right _ _ hk]; ring

/-- Zgled trapeza: A = 0, B = 2, D = smer 70, C = D + 1.
pomozno -/
theorem trapez_zgled : smer 70 + 1 - smer 70 = (1 / 2 : ℝ) • ((2 : ℂ) - 0) ∧ (0 : ℂ) ≠ smer 70 ∧
    dist (smer 70) 0 = dist (smer 70) (smer 70 + 1) ∧ kot (smer 70) 0 2 = 70 := by
  refine ⟨?_, (smer_ne _).symm, ?_, ?_⟩
  · rw [add_sub_cancel_left, sub_zero, Complex.real_smul]; push_cast; norm_num
  · rw [dist_comm, dist_smer, dist_self_add_right, norm_one]
  · have h := kot_1_smer (x := 70) (by norm_num) (by norm_num)
    rw [kot_eq, sub_zero, sub_zero] at h
    rw [kot_comm, kot_eq, sub_zero, sub_zero, show (2 : ℂ) = (2 : ℝ) • 1 by simp, kotV_smul_left _ _ (by norm_num), h]

example := (trapez_pravilo 0 2 (smer 70 + 1) (smer 70) (1 / 2) (by norm_num) trapez_zgled.1).2 trapez_zgled.2.2.1

/-- Korak 1: ∠ADC = 180° − 70° = 110°.
trditev: MAT-TEK-OS/lovljenje-kotov#trapez-1
besedilo: »Krak AD seka vzporednici AB in CD, zato sta kota pri A in D suplementarna: $\angle ADC = 180^\circ - 70^\circ = 110^\circ$.« -/
theorem trapez_1 (A B C D : ℂ) (k : ℝ) (hk : 0 < k) (h : C - D = k • (B - A)) (h70 : kot D A B = 70) :
    kot D A B + kot A D C = 180 ∧ kot A D C = 180 - 70 ∧ (180 : ℝ) - 70 = 110 := by
  have h1 := (trapez_pravilo A B C D k hk h).1
  exact ⟨h1, by linarith, by norm_num⟩

example := trapez_1 0 2 (smer 70 + 1) (smer 70) (1 / 2) (by norm_num) trapez_zgled.1 trapez_zgled.2.2.2

/-- Korak 2: |AD| = |DC|, zato ∠DAC = ∠ACD.
trditev: MAT-TEK-OS/lovljenje-kotov#trapez-2
besedilo: »Trikotnik ACD je enakokrak z vrhom D, ker je $|AD| = |DC|$. Kota ob osnovnici AC sta enaka: $\angle DAC = \angle ACD$.« -/
theorem trapez_2 (A C D : ℂ) (hd : dist A D = dist D C) : kot D A C = kot A C D := by
  rw [kot_comm A C D]; exact enakokrak D A C (by rw [dist_comm]; exact hd)

example := trapez_2 0 (smer 70 + 1) (smer 70) (by rw [dist_comm]; exact trapez_zgled.2.2.1)

/-- Korak 3: kota skupaj merita 180° − 110° = 70°, vsak 35°.
trditev: MAT-TEK-OS/lovljenje-kotov#trapez-3
besedilo: »Skupaj merita $180^\circ - 110^\circ = 70^\circ$, vsak torej $35^\circ$. Tako je $\angle ACD = 35^\circ$.« -/
theorem trapez_3 (A B C D : ℂ) (k : ℝ) (hk : 0 < k) (h : C - D = k • (B - A)) (hAD : A ≠ D)
    (hd : dist D A = dist D C) (h70 : kot D A B = 70) :
    kot D A C + kot A C D = 180 - 110 ∧ (180 : ℝ) - 110 = 70 ∧ kot D A C = 35 ∧ kot A C D = 35 := by
  obtain ⟨-, h2, h3, -⟩ := trapez_vse A B C D k hk h hAD hd h70
  rw [h2, h3]; norm_num

example := trapez_3 0 2 (smer 70 + 1) (smer 70) (1 / 2) (by norm_num) trapez_zgled.1 trapez_zgled.2.1
  trapez_zgled.2.2.1 trapez_zgled.2.2.2

/-- Korak 4: kota ob diagonali AC sta enaka, ∠CAB = ∠ACD = 35°.
trditev: MAT-TEK-OS/lovljenje-kotov#trapez-4
besedilo: »Diagonala AC seka vzporednici AB in CD. Kota CAB in ACD sta zato enaka (ležita na različnih straneh diagonale): $\angle CAB = 35^\circ$.« -/
theorem trapez_4 (A B C D : ℂ) (k : ℝ) (hk : 0 < k) (h : C - D = k • (B - A)) (hAD : A ≠ D)
    (hd : dist D A = dist D C) (h70 : kot D A B = 70) : kot C A B = kot A C D ∧ kot C A B = 35 := by
  obtain ⟨-, -, h3, h4⟩ := trapez_vse A B C D k hk h hAD hd h70
  exact ⟨by rw [h3, h4], h4⟩

example := trapez_4 0 2 (smer 70 + 1) (smer 70) (1 / 2) (by norm_num) trapez_zgled.1 trapez_zgled.2.1
  trapez_zgled.2.2.1 trapez_zgled.2.2.2

/-- Korak 5: ∠DAC + ∠CAB = 35° + 35° = 70° je kot pri A.
trditev: MAT-TEK-OS/lovljenje-kotov#trapez-5
besedilo: »Preizkus: $\angle DAC + \angle CAB = 35^\circ + 35^\circ = 70^\circ$, kar je ravno kot pri A.« -/
theorem trapez_5 (A B C D : ℂ) (k : ℝ) (hk : 0 < k) (h : C - D = k • (B - A)) (hAD : A ≠ D)
    (hd : dist D A = dist D C) (h70 : kot D A B = 70) :
    kot D A C + kot C A B = 35 + 35 ∧ (35 : ℝ) + 35 = 70 ∧ kot D A C + kot C A B = kot D A B := by
  obtain ⟨-, h2, -, h4⟩ := trapez_vse A B C D k hk h hAD hd h70
  rw [h2, h4, h70]; norm_num

example := trapez_5 0 2 (smer 70 + 1) (smer 70) (1 / 2) (by norm_num) trapez_zgled.1 trapez_zgled.2.1
  trapez_zgled.2.2.1 trapez_zgled.2.2.2

/-- Odgovor: ∠ACD = 35°, ∠CAB = 35°, ∠ADC = 110°; AC razpolavlja kot pri A.
trditev: MAT-TEK-OS/lovljenje-kotov#trapez-odgovor
besedilo: »Odgovor: $\angle ACD = 35^\circ$, $\angle CAB = 35^\circ$, $\angle ADC = 110^\circ$; diagonala AC razpolavlja kot pri A.« -/
theorem trapez_odgovor (A B C D : ℂ) (k : ℝ) (hk : 0 < k) (h : C - D = k • (B - A)) (hAD : A ≠ D)
    (hd : dist D A = dist D C) (h70 : kot D A B = 70) :
    kot A C D = 35 ∧ kot C A B = 35 ∧ kot A D C = 110 ∧ kot D A C = kot C A B ∧
      kot D A C + kot C A B = kot D A B := by
  obtain ⟨h1, h2, h3, h4⟩ := trapez_vse A B C D k hk h hAD hd h70
  rw [h1, h2, h3, h4, h70]; norm_num

example := trapez_odgovor 0 2 (smer 70 + 1) (smer 70) (1 / 2) (by norm_num) trapez_zgled.1 trapez_zgled.2.1
  trapez_zgled.2.2.1 trapez_zgled.2.2.2

/-! ## Primer 3: |AB| = |AC|, D = A + r(C − A) na stranici AC, |AD| = |DB| = |BC| -/

/-- Pravila, s katerimi rešimo Primer 3: enaka kota ob osnovnici, zunanji kot (podaljšek čez C), vsota kotov 180°.
trditev: MAT-TEK-OS/lovljenje-kotov#pravila-trikotnika
besedilo: »enakokraki trikotnik: enaka kota ob osnovnici; zunanji kot trikotnika $=$ vsota nesosednjih notranjih; vsota kotov v trikotniku $180^\circ$« -/
theorem pravila_trikotnika (A B C : ℂ) (r : ℝ) (hr : 0 < r) (hAB : A ≠ B) :
    (dist A B = dist A C → kot A B C = kot A C B) ∧ kot A C (C + r • (C - B)) = kot B A C + kot A B C ∧
      kot B A C + kot A B C + kot A C B = 180 := by
  refine ⟨enakokrak A B C, (zunanji A B C r hr hAB).2, ?_⟩
  linarith [(zunanji A B C r hr hAB).1, (zunanji A B C r hr hAB).2]

example := (pravila_trikotnika 0 1 (smer 40) 1 (by norm_num) zero_ne_one).1
  zgled_40.2.1

/-- Koti trikotnika z |AB| = |AC|, |AD| = |DB| = |BC|, izraženi s kotom pri A.
pomozno -/
theorem tri_vse (A B C D : ℂ) (r : ℝ) (h0 : 0 < r) (h1 : r < 1) (hD : D = A + r • (C - A)) (hAB : A ≠ B)
    (hk : dist A B = dist A C) (ha : dist A D = dist D B) (hb : dist D B = dist B C) :
    kot A B D = kot B A C ∧ kot B D C = kot B A C + kot B A C ∧ kot B C A = 2 * kot B A C ∧
      kot A B C = 2 * kot B A C ∧ kot D B C = 180 - 4 * kot B A C ∧ kot B C D = kot B D C := by
  have eA : kot B A D = kot B A C := by rw [kot_eq, kot_eq, hD, add_sub_cancel_left, kotV_smul_right _ _ h0]
  have e1 : kot D A B = kot D B A := enakokrak D A B (by rw [dist_comm D A]; exact ha)
  have e1' : kot A B D = kot B A C := by rw [kot_comm A B D, ← e1, kot_comm D A B, eA]
  have e2 : kot B D C = 180 - kot B D A := by
    rw [kot_eq, kot_eq, show C - D = (1 - r) • (C - A) by rw [hD, sub_smul, one_smul]; ring,
      show A - D = -(r • (C - A)) by rw [hD]; ring, kotV_smul_right _ _ (by linarith), kotV_neg_right,
      kotV_smul_right _ _ h0]; ring
  have e3 := vsota3 A B D hAB.symm
  rw [e1', kot_comm D A B, eA] at e3
  have e4 : kot B D C = kot B A C + kot B A C := by linarith
  have e5 : kot B C D = kot B D C := enakokrak B C D (by rw [dist_comm B D]; exact hb.symm)
  have e6 : kot B C D = kot B C A := by
    rw [kot_eq, kot_eq, show D - C = (1 - r) • (A - C) by rw [hD, sub_smul, one_smul, smul_sub, smul_sub]; ring,
      kotV_smul_right _ _ (by linarith)]
  have e7 := enakokrak A B C hk
  have hDB : D ≠ B := by
    intro h
    rw [h, dist_self] at ha
    exact hAB (dist_eq_zero.mp ha)
  have e8 := vsota3 D B C hDB.symm
  rw [e5, kot_comm C D B, e4] at e8
  refine ⟨e1', e4, by linarith, ?_, by linarith, e5⟩
  rw [e7, kot_comm A C B]; linarith

/-- c = (1 + √5)/4 (kosinus 36°).
pomozno -/
noncomputable def c36 : ℝ := (1 + √5) / 4

/-- Oglišče B konkretnega trikotnika (A = 0, D = 1, C = 2c).
pomozno -/
noncomputable def B36 : ℂ := ⟨2 * c36 ^ 2, 2 * c36 * √(1 - c36 ^ 2)⟩

/-- Točke 0, B36, 2·c36 in 1 izpolnijo vse pogoje `tri_vse`.
pomozno -/
theorem tri_zgled : 0 < 1 / (2 * c36) ∧ 1 / (2 * c36) < 1 ∧
    (1 : ℂ) = 0 + (1 / (2 * c36)) • (((2 * c36 : ℝ) : ℂ) - 0) ∧ (0 : ℂ) ≠ B36 ∧
    dist 0 B36 = dist (0 : ℂ) ((2 * c36 : ℝ) : ℂ) ∧ dist (0 : ℂ) 1 = dist 1 B36 ∧
    dist 1 B36 = dist B36 ((2 * c36 : ℝ) : ℂ) := by
  have h5 : √(5 : ℝ) ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have h2 : (2 : ℝ) < √5 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h3 : √(5 : ℝ) < 3 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have c1 : 1 / 2 < c36 := by rw [c36]; linarith
  have c2 : c36 < 1 := by rw [c36]; linarith
  have c3 : 4 * c36 ^ 2 = 2 * c36 + 1 := by rw [c36]; nlinarith
  have hs : √(1 - c36 ^ 2) ^ 2 = 1 - c36 ^ 2 := Real.sq_sqrt (by nlinarith)
  have d1 : dist (0 : ℂ) B36 = 2 * c36 := by
    rw [Complex.dist_eq_re_im, Real.sqrt_eq_iff_eq_sq (by positivity) (by linarith)]
    simp only [B36, Complex.zero_re, Complex.zero_im]
    linear_combination 4 * c36 ^ 2 * hs
  have d2 : dist (0 : ℂ) ((2 * c36 : ℝ) : ℂ) = 2 * c36 := by
    rw [dist_zero_left, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
  have d3 : dist (1 : ℂ) B36 = 1 := by
    rw [Complex.dist_eq_re_im, Real.sqrt_eq_one]
    simp only [B36, Complex.one_re, Complex.one_im]
    linear_combination 4 * c36 ^ 2 * hs
  have d4 : dist B36 ((2 * c36 : ℝ) : ℂ) = 1 := by
    rw [Complex.dist_eq_re_im, Real.sqrt_eq_one]
    simp only [B36, Complex.ofReal_re, Complex.ofReal_im]
    linear_combination 4 * c36 ^ 2 * hs + (1 - 2 * c36) * c3
  refine ⟨by positivity, by rw [div_lt_one (by linarith)]; linarith, ?_, ?_, by rw [d1, d2],
    by rw [d3, dist_zero_left, norm_one], by rw [d3, d4]⟩
  · rw [zero_add, sub_zero, Complex.real_smul, ← Complex.ofReal_mul, one_div_mul_cancel (by linarith), Complex.ofReal_one]
  · intro h
    rw [← h, dist_self] at d1
    linarith

/-- Korak 2: |AD| = |DB|, zato ∠ABD = ∠BAD = x.
trditev: MAT-TEK-OS/lovljenje-kotov#tri-2
besedilo: »Trikotnik ABD je enakokrak, ker je $|AD| = |DB|$. Enaka sta kota nasproti enakih stranic, torej pri A in B: $\angle ABD = x$.« -/
theorem tri_2 (A B C D : ℂ) (r x : ℝ) (h0 : 0 < r) (hD : D = A + r • (C - A)) (ha : dist A D = dist D B)
    (hx : kot B A C = x) : kot B A D = kot A B D ∧ kot A B D = x := by
  have eA : kot B A D = kot B A C := by rw [kot_eq, kot_eq, hD, add_sub_cancel_left, kotV_smul_right _ _ h0]
  have e1 : kot D A B = kot D B A := enakokrak D A B (by rw [dist_comm D A]; exact ha)
  rw [kot_comm A B D, ← e1, kot_comm D A B, eA]
  exact ⟨rfl, hx⟩

example := tri_2 0 B36 ((2 * c36 : ℝ) : ℂ) 1 (1 / (2 * c36)) _ tri_zgled.1 tri_zgled.2.2.1 tri_zgled.2.2.2.2.2.1 rfl

/-- Korak 3: zunanji kot trikotnika ABD pri D je ∠BDC = x + x = 2x.
trditev: MAT-TEK-OS/lovljenje-kotov#tri-3
besedilo: »Kot BDC je zunanji kot trikotnika ABD pri D: $\angle BDC = x + x = 2x$.« -/
theorem tri_3 (A B C D : ℂ) (r x : ℝ) (h0 : 0 < r) (h1 : r < 1) (hD : D = A + r • (C - A)) (hAB : A ≠ B)
    (hk : dist A B = dist A C) (ha : dist A D = dist D B) (hb : dist D B = dist B C) (hx : kot B A C = x) :
    kot B D C = kot B A D + kot A B D ∧ kot B D C = x + x ∧ x + x = 2 * x := by
  obtain ⟨e1, e2, -⟩ := tri_vse A B C D r h0 h1 hD hAB hk ha hb
  obtain ⟨e3, e4⟩ := tri_2 A B C D r x h0 hD ha hx
  rw [e3, e4, e2, hx]
  exact ⟨rfl, rfl, by ring⟩

example := tri_3 0 B36 ((2 * c36 : ℝ) : ℂ) 1 (1 / (2 * c36)) _ tri_zgled.1 tri_zgled.2.1 tri_zgled.2.2.1
  tri_zgled.2.2.2.1 tri_zgled.2.2.2.2.1 tri_zgled.2.2.2.2.2.1 tri_zgled.2.2.2.2.2.2 rfl

/-- Korak 4: |DB| = |BC|, zato je kot pri C (∠BCD = ∠BCA) enak kotu pri D, 2x.
trditev: MAT-TEK-OS/lovljenje-kotov#tri-4
besedilo: »Trikotnik BCD je enakokrak, ker je $|DB| = |BC|$. Enaka sta kota pri D in C: $\angle BCA = 2x$.« -/
theorem tri_4 (A B C D : ℂ) (r x : ℝ) (h0 : 0 < r) (h1 : r < 1) (hD : D = A + r • (C - A)) (hAB : A ≠ B)
    (hk : dist A B = dist A C) (ha : dist A D = dist D B) (hb : dist D B = dist B C) (hx : kot B A C = x) :
    kot B C D = kot B D C ∧ kot B C A = 2 * x := by
  obtain ⟨-, -, e3, -, -, e6⟩ := tri_vse A B C D r h0 h1 hD hAB hk ha hb
  exact ⟨e6, by rw [e3, hx]⟩

example := tri_4 0 B36 ((2 * c36 : ℝ) : ℂ) 1 (1 / (2 * c36)) _ tri_zgled.1 tri_zgled.2.1 tri_zgled.2.2.1
  tri_zgled.2.2.2.1 tri_zgled.2.2.2.2.1 tri_zgled.2.2.2.2.2.1 tri_zgled.2.2.2.2.2.2 rfl

/-- Korak 5: |AB| = |AC|, zato je tudi ∠ABC = 2x.
trditev: MAT-TEK-OS/lovljenje-kotov#tri-5
besedilo: »Trikotnik ABC je enakokrak, ker je $|AB| = |AC|$: tudi $\angle ABC = 2x$.« -/
theorem tri_5 (A B C D : ℂ) (r x : ℝ) (h0 : 0 < r) (h1 : r < 1) (hD : D = A + r • (C - A)) (hAB : A ≠ B)
    (hk : dist A B = dist A C) (ha : dist A D = dist D B) (hb : dist D B = dist B C) (hx : kot B A C = x) :
    kot A B C = kot A C B ∧ kot A B C = 2 * x := by
  obtain ⟨-, -, -, e4, -⟩ := tri_vse A B C D r h0 h1 hD hAB hk ha hb
  exact ⟨enakokrak A B C hk, by rw [e4, hx]⟩

example := tri_5 0 B36 ((2 * c36 : ℝ) : ℂ) 1 (1 / (2 * c36)) _ tri_zgled.1 tri_zgled.2.1 tri_zgled.2.2.1
  tri_zgled.2.2.2.1 tri_zgled.2.2.2.2.1 tri_zgled.2.2.2.2.2.1 tri_zgled.2.2.2.2.2.2 rfl

/-- Korak 6: x + 2x + 2x = 180°, torej 5x = 180° in x = 36°.
trditev: MAT-TEK-OS/lovljenje-kotov#tri-6
besedilo: »Vsota kotov v trikotniku ABC: $x + 2x + 2x = 180^\circ$, torej $5x = 180^\circ$ in $x = 36^\circ$.« -/
theorem tri_6 (A B C D : ℂ) (r x : ℝ) (h0 : 0 < r) (h1 : r < 1) (hD : D = A + r • (C - A)) (hAB : A ≠ B)
    (hk : dist A B = dist A C) (ha : dist A D = dist D B) (hb : dist D B = dist B C) (hx : kot B A C = x) :
    x + 2 * x + 2 * x = 180 ∧ 5 * x = 180 ∧ x = 36 := by
  have e1 := (tri_5 A B C D r x h0 h1 hD hAB hk ha hb hx).2
  have e2 := (tri_4 A B C D r x h0 h1 hD hAB hk ha hb hx).2
  have e3 := vsota3 A B C hAB.symm
  rw [e1, e2, kot_comm C A B, hx] at e3
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := tri_6 0 B36 ((2 * c36 : ℝ) : ℂ) 1 (1 / (2 * c36)) _ tri_zgled.1 tri_zgled.2.1 tri_zgled.2.2.1
  tri_zgled.2.2.2.1 tri_zgled.2.2.2.2.1 tri_zgled.2.2.2.2.2.1 tri_zgled.2.2.2.2.2.2 rfl

/-- Korak 7 (in odgovor, kot pri A je 36°): ∠ABC = 72° = ∠ABD + ∠DBC, oba dela po 36°; koti trikotnika BCD 36°, 72°, 72°.
trditev: MAT-TEK-OS/lovljenje-kotov#tri-7
besedilo: »Preizkus: $\angle ABC = 72^\circ$, od tega $\angle ABD = 36^\circ$ in $\angle DBC = 36^\circ$. V trikotniku BCD: $36^\circ + 72^\circ + 72^\circ = 180^\circ$.« -/
theorem tri_7 (A B C D : ℂ) (r : ℝ) (h0 : 0 < r) (h1 : r < 1) (hD : D = A + r • (C - A)) (hAB : A ≠ B)
    (hk : dist A B = dist A C) (ha : dist A D = dist D B) (hb : dist D B = dist B C) :
    kot B A C = 36 ∧ kot A B C = 72 ∧ kot A B D = 36 ∧ kot D B C = 36 ∧ kot A B C = kot A B D + kot D B C ∧
      kot B C D = 72 ∧ kot B D C = 72 ∧ kot D B C + kot B C D + kot B D C = 36 + 72 + 72 ∧
      (36 : ℝ) + 72 + 72 = 180 := by
  have hx := (tri_6 A B C D r _ h0 h1 hD hAB hk ha hb rfl).2.2
  obtain ⟨e1, e2, -, e4, e5, e6⟩ := tri_vse A B C D r h0 h1 hD hAB hk ha hb
  rw [e6, e1, e2, e4, e5, hx]; norm_num

example := tri_7 0 B36 ((2 * c36 : ℝ) : ℂ) 1 (1 / (2 * c36)) tri_zgled.1 tri_zgled.2.1 tri_zgled.2.2.1
  tri_zgled.2.2.2.1 tri_zgled.2.2.2.2.1 tri_zgled.2.2.2.2.2.1 tri_zgled.2.2.2.2.2.2

/-- Pogoste napake: pri |AD| = |DB| sta enaka kota pri A in B (trikotnik ABD).
trditev: MAT-TEK-OS/lovljenje-kotov#napaka-enaka-kota
besedilo: »Enaka sta kota nasproti enakih stranic, torej pri A in B.« -/
theorem napaka_enaka_kota (A B D : ℂ) (h : dist A D = dist D B) : kot D A B = kot D B A :=
  enakokrak D A B (by rw [dist_comm D A]; exact h)

example := napaka_enaka_kota 0 B36 1 tri_zgled.2.2.2.2.2.1

/-! ## Primer 4: obratno vprašanje -/

/-- Notranji in zunanji kot pravilnega n-kotnika: vsota 180°, zunanji 360°/n.
trditev: MAT-TEK-OS/lovljenje-kotov#zunanji-pravilnega
besedilo: »notranji kot $+$ zunanji kot $= 180^\circ$; zunanji kot pravilnega $n$-kotnika $= \dfrac{360^\circ}{n}$« -/
theorem zunanji_pravilnega (n k : ℕ) (hn : 3 ≤ n) (z : ℝ)
    (hz : z = kot (pravilni n k) (pravilni n (k + 1))
      (pravilni n (k + 1) + (1 : ℝ) • (pravilni n (k + 1) - pravilni n (k + 2)))) :
    kot (pravilni n k) (pravilni n (k + 1)) (pravilni n (k + 2)) + z = 180 ∧ z = 360 / n := by
  have e : z = 180 - kot (pravilni n k) (pravilni n (k + 1)) (pravilni n (k + 2)) := by
    rw [hz, kot_eq, kot_eq, add_sub_cancel_left, one_smul,
      show pravilni n (k + 1) - pravilni n (k + 2) = -(pravilni n (k + 2) - pravilni n (k + 1)) by ring, kotV_neg_right]
  refine ⟨by rw [e]; ring, ?_⟩
  rw [e, notranji_pravilni n k hn]; ring

example := zunanji_pravilnega 9 0 (by norm_num) _ rfl

/-- Korak 2: notranji kot y + 100° in zunanji y sta sokota.
trditev: MAT-TEK-OS/lovljenje-kotov#oder-enacba
besedilo: »Notranji in zunanji kot sta sokota: $(y + 100^\circ) + y = 180^\circ$.« -/
theorem oder_enacba (n k : ℕ) (y : ℝ) (hy : y = 180 - kot (pravilni n k) (pravilni n (k + 1)) (pravilni n (k + 2)))
    (h : kot (pravilni n k) (pravilni n (k + 1)) (pravilni n (k + 2)) = y + 100) : (y + 100) + y = 180 := by
  rw [← h, hy]; ring

example := oder_enacba 9 0 40 (by rw [notranji_pravilni 9 0 (by norm_num)]; norm_num)
  (by rw [notranji_pravilni 9 0 (by norm_num)]; norm_num)

/-- Odgovor: enačba da y = 40°; notranji kot pravilnega n-kotnika je za 100° večji od zunanjega natanko pri n = 9; preizkus
7 · 180°/9 = 140° = 40° + 100°.
trditev: MAT-TEK-OS/lovljenje-kotov#oder-odgovor
besedilo: »$2y = 80^\circ$, torej $y = 40^\circ$ in $n = 360^\circ : 40^\circ = 9$. Preizkus: notranji kot je $\dfrac{7 \cdot 180^\circ}{9} = 140^\circ$, kar je res $40^\circ + 100^\circ$. Oder je pravilni devetkotnik.« -/
theorem oder_odgovor (n k : ℕ) (hn : 3 ≤ n) (y : ℝ) :
    ((y + 100) + y = 180 ↔ 2 * y = 80) ∧ (2 * y = 80 ↔ y = 40) ∧ (360 : ℝ) / 40 = 9 ∧
      (kot (pravilni n k) (pravilni n (k + 1)) (pravilni n (k + 2)) =
          (180 - kot (pravilni n k) (pravilni n (k + 1)) (pravilni n (k + 2))) + 100 ↔ n = 9) ∧
      kot (pravilni 9 k) (pravilni 9 (k + 1)) (pravilni 9 (k + 2)) = 7 * 180 / 9 ∧ (7 : ℝ) * 180 / 9 = 140 ∧
      (140 : ℝ) = 40 + 100 := by
  refine ⟨?_, ?_, by norm_num, ?_, ?_, by norm_num, by norm_num⟩
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · rw [notranji_pravilni n k hn]
    have h0 : (n : ℝ) ≠ 0 := by positivity
    constructor
    · intro h
      have h1 : (360 : ℝ) / n = 40 := by linarith
      rw [div_eq_iff h0] at h1
      have h2 : (n : ℝ) = 9 := by linarith
      exact_mod_cast h2
    · rintro rfl; norm_num
  · rw [notranji_pravilni 9 k (by norm_num)]; norm_num

example := oder_odgovor 9 0 (by norm_num) 40

/-! ## Preveri se 4 -/

/-- Enakokraki trikotnik s kotom 50° ob vrhu A: kota ob osnovnici sta (180° − 50°) : 2 = 65°.
trditev: MAT-TEK-OS/lovljenje-kotov#kviz-4
besedilo: »Kota ob osnovnici sta enaka: $(180^\circ - 50^\circ) : 2 = 65^\circ$.« -/
theorem kviz4 (A B C : ℂ) (hAB : A ≠ B) (h : dist A B = dist A C) (hA : kot B A C = 50) :
    kot A B C = kot A C B ∧ kot A B C = (180 - 50) / 2 ∧ ((180 : ℝ) - 50) / 2 = 65 := by
  obtain ⟨h1, h2⟩ := ob_osnovnici A B C 50 hAB h hA
  rw [h1, h2]; norm_num

example := kviz4 0 1 (smer 50) zgled_50.1
  zgled_50.2.1 zgled_50.2.2

end Evklid.Lekcije.MAT_TEK_OS.LovljenjeKotov
