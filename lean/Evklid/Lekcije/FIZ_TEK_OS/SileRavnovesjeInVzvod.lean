/-
vir: content/lessons/FIZ-TEK-OS/sile-ravnovesje-in-vzvod.md
sha256: 51dfb832246077c1e1e0aaf57738dd7bbaaad5b27ddbcf32a8b482459eecdd5f
Model: sila v ravnini je par komponent v ℝ × ℝ, velikost `vel` je √(x² + y²), rezultanta je vsota vektorjev; `rez F₁ F₂ φ` je
velikost vsote sil F₁ in F₂ s kotom φ med njima, `st x` je x stopinj v radianih. Telo miruje, ko je vsota sil nič in vsota navorov nič
(1. Newtonov zakon in pravilo vzvoda sta predpostavki modela). Navor sile (fx, fy) v točki (x, y) okoli izhodišča je x·fy − y·fx
(`navor`); vzvod je vodoraven, sile so navpične, levo od osi je lega −r. Škripec: vrv je lahka in nima trenja, napetost je povsod F, nosi jo n kosov
vrvi (n·F = teža), dolžina vrvi je stalna. Količine so realna števila v N, m ali cm, N·m ali N·cm; enote so izpuščene. »približno« je
dokazan z mejami.
Ni v Leanu: da zakona veljata za resnična telesa, definicije pojmov, zakaj roka čuti navor, težišče in teža palice (zanemarjena), risbe,
simulacija, zgodbe, razlage napak brez trditve o količinah.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.SileRavnovesjeInVzvod

open Real

/-- Velikost sile s komponentama v. -/
noncomputable def vel (v : ℝ × ℝ) : ℝ := √(v.1 ^ 2 + v.2 ^ 2)

/-- Stopinje v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

/-- Sila velikosti F pod kotom φ. -/
noncomputable def sila (F φ : ℝ) : ℝ × ℝ := (F * cos φ, F * sin φ)

/-- Velikost rezultante sil F₁ in F₂ s kotom φ med njima. -/
noncomputable def rez (F₁ F₂ φ : ℝ) : ℝ := vel (sila F₁ 0 + sila F₂ φ)

/-- Navor sile (fx, fy) s prijemališčem (x, y) okoli izhodišča. -/
def navor (x y fx fy : ℝ) : ℝ := x * fy - y * fx

/-- pomozno -/
theorem rez_kos (F₁ F₂ φ : ℝ) : rez F₁ F₂ φ = √(F₁ ^ 2 + F₂ ^ 2 + 2 * F₁ * F₂ * cos φ) := by
  unfold rez vel sila
  congr 1
  simp only [Prod.mk_add_mk, cos_zero, sin_zero]
  linear_combination F₂ ^ 2 * sin_sq_add_cos_sq φ

/-- pomozno -/
theorem st_kot : st 0 = 0 ∧ st 90 = π / 2 ∧ st 180 = π ∧ cos (st 120) = -1 / 2 := by
  refine ⟨by unfold st; ring, by unfold st; ring, by unfold st; ring, ?_⟩
  rw [show st 120 = π - π / 3 by unfold st; ring, cos_pi_sub, cos_pi_div_three]; norm_num

/-- pomozno -/
theorem rez_0 {F₁ F₂ : ℝ} (h₁ : 0 ≤ F₁) (h₂ : 0 ≤ F₂) : rez F₁ F₂ (st 0) = F₁ + F₂ := by
  rw [rez_kos, st_kot.1, cos_zero, show F₁ ^ 2 + F₂ ^ 2 + 2 * F₁ * F₂ * 1 = (F₁ + F₂) ^ 2 by ring, sqrt_sq (by linarith)]

/-- pomozno -/
theorem rez_90 (F₁ F₂ : ℝ) : rez F₁ F₂ (st 90) = √(F₁ ^ 2 + F₂ ^ 2) := by
  rw [rez_kos, st_kot.2.1, cos_pi_div_two, mul_zero, add_zero]

/-- pomozno -/
theorem rez_180 (F₁ F₂ : ℝ) : rez F₁ F₂ (st 180) = |F₁ - F₂| := by
  rw [rez_kos, st_kot.2.2.1, cos_pi, show F₁ ^ 2 + F₂ ^ 2 + 2 * F₁ * F₂ * -1 = (F₁ - F₂) ^ 2 by ring, sqrt_sq_eq_abs]

/-- pomozno -/
theorem rez_120 {F : ℝ} (h : 0 ≤ F) : rez F F (st 120) = F := by
  rw [rez_kos, st_kot.2.2.2, show F ^ 2 + F ^ 2 + 2 * F * F * (-1 / 2) = F ^ 2 by ring, sqrt_sq h]

/-- pomozno -/
theorem rez_pada {F₁ F₂ φ ψ : ℝ} (h₁ : 0 < F₁) (h₂ : 0 < F₂) (h0 : 0 ≤ φ) (h : φ < ψ) (hπ : ψ ≤ π) : rez F₁ F₂ ψ < rez F₁ F₂ φ := by
  have hc := cos_lt_cos_of_nonneg_of_le_pi h0 hπ h
  have hp : 0 < F₁ * F₂ := mul_pos h₁ h₂
  rw [rez_kos, rez_kos]
  refine sqrt_lt_sqrt ?_ (by nlinarith)
  nlinarith [neg_one_le_cos ψ, sq_nonneg (F₁ - F₂)]

/-- pomozno -/
theorem rez_meje {F₁ F₂ : ℝ} (h₁ : 0 ≤ F₁) (h₂ : 0 ≤ F₂) (φ : ℝ) : |F₁ - F₂| ≤ rez F₁ F₂ φ ∧ rez F₁ F₂ φ ≤ F₁ + F₂ := by
  have hp : 0 ≤ F₁ * F₂ := mul_nonneg h₁ h₂
  rw [rez_kos]
  constructor
  · rw [← sqrt_sq_eq_abs]; exact sqrt_le_sqrt (by nlinarith [neg_one_le_cos φ])
  · rw [← sqrt_sq (show 0 ≤ F₁ + F₂ by linarith)]; exact sqrt_le_sqrt (by nlinarith [cos_le_one φ])

/-- Dve enaki sili T s kotom φ: rezultanta je 2T·cos(φ/2).
pomozno -/
theorem rez_enaki {T φ : ℝ} (hT : 0 ≤ T) (h0 : 0 ≤ φ) (hπ : φ ≤ π) : rez T T φ = 2 * T * cos (φ / 2) := by
  have hc : 0 ≤ cos (φ / 2) := cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) (by linarith)
  have e : cos φ = 2 * cos (φ / 2) ^ 2 - 1 := by rw [← cos_two_mul]; congr 1; ring
  rw [rez_kos, e, show T ^ 2 + T ^ 2 + 2 * T * T * (2 * cos (φ / 2) ^ 2 - 1) = (2 * T * cos (φ / 2)) ^ 2 by ring, sqrt_sq (by positivity)]

/-- pomozno -/
theorem vel_neg (v : ℝ × ℝ) : vel (-v) = vel v := by simp [vel]

/-- pomozno -/
theorem vel_30_40 : vel (30, 40) = 50 := by
  unfold vel; rw [show ((30 : ℝ) ^ 2 + 40 ^ 2) = 50 ^ 2 by norm_num, sqrt_sq (by norm_num)]

/-- Vodoravni vzvod: levo sili F₁ na razdalji r₁, desno F₂ na r₂, obe navzdol.
pomozno -/
theorem vzvod (F₁ r₁ F₂ r₂ : ℝ) : navor (-r₁) 0 0 (-F₁) + navor r₂ 0 0 (-F₂) = 0 ↔ F₁ * r₁ = F₂ * r₂ := by
  unfold navor; constructor <;> intro h <;> linarith

/-! ## Več sil -/

/-- Tabela: ista smer.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#kot-0
besedilo: »| $0^\circ$ (ista smer) | $7\,\mathrm{N}$ |« -/
theorem kot_0 : rez 3 4 (st 0) = 7 := by rw [rez_0 (by norm_num) (by norm_num)]; norm_num

/-- Tabela: pravi kot.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#kot-90
besedilo: »| $90^\circ$ | $5\,\mathrm{N}$ |« -/
theorem kot_90 : rez 3 4 (st 90) = 5 := by
  rw [rez_90, show ((3 : ℝ) ^ 2 + 4 ^ 2) = 5 ^ 2 by norm_num, sqrt_sq (by norm_num)]

/-- Tabela: nasprotni smeri.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#kot-180
besedilo: »| $180^\circ$ (nasprotni smeri) | $1\,\mathrm{N}$ |« -/
theorem kot_180 : rez 3 4 (st 180) = 1 := by rw [rez_180]; norm_num

/-- Pri večjem kotu (med 0° in 180°) je rezultanta manjša; vedno je med razliko in vsoto.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#vecji-kot
besedilo: »Večji kot je med silama, manjša je rezultanta. Vedno leži med razliko in vsoto obeh sil« -/
theorem vecji_kot (F₁ F₂ : ℝ) (h₁ : 0 < F₁) (h₂ : 0 < F₂) : (∀ φ ψ, 0 ≤ φ → φ < ψ → ψ ≤ π → rez F₁ F₂ ψ < rez F₁ F₂ φ) ∧
    ∀ φ, |F₁ - F₂| ≤ rez F₁ F₂ φ ∧ rez F₁ F₂ φ ≤ F₁ + F₂ :=
  ⟨fun _ _ h0 h hπ => rez_pada h₁ h₂ h0 h hπ, rez_meje h₁.le h₂.le⟩

example := (vecji_kot 3 4 (by norm_num) (by norm_num)).1 0 π le_rfl pi_pos le_rfl

/-- Sili v isti smeri: velikost vsote je vsota velikosti.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#ista-smer
besedilo: »$$F_R = F_1 + F_2$$« -/
theorem ista_smer (F₁ F₂ : ℝ) (h₁ : 0 ≤ F₁) (h₂ : 0 ≤ F₂) : vel ((F₁, 0) + (F₂, 0)) = F₁ + F₂ ∧ rez F₁ F₂ (st 0) = F₁ + F₂ := by
  refine ⟨?_, rez_0 h₁ h₂⟩
  simp only [vel, Prod.mk_add_mk]
  rw [show (F₁ + F₂) ^ 2 + ((0 : ℝ) + 0) ^ 2 = (F₁ + F₂) ^ 2 by ring, sqrt_sq (by linarith)]

example := ista_smer 3 4 (by norm_num) (by norm_num)

/-- Nasprotni smeri: vsota ima velikost razlike in kaže v smer večje sile.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#nasprotni-smeri
besedilo: »Pri nasprotnih smereh večjo zmanjšamo za manjšo in rezultanta kaže v smer večje.« -/
theorem nasprotni_smeri (F₁ F₂ : ℝ) (h : F₂ < F₁) : ((F₁, 0) + (-F₂, 0) : ℝ × ℝ) = (F₁ - F₂, 0) ∧ 0 < F₁ - F₂ ∧
    rez F₁ F₂ (st 180) = F₁ - F₂ := by
  refine ⟨by simp [sub_eq_add_neg], by linarith, by rw [rez_180, abs_of_pos (by linarith)]⟩

example := nasprotni_smeri 4 3 (by norm_num)

/-- Pravi kot: Pitagorov izrek za rezultanto.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#pravi-kot
besedilo: »$$F_R = \sqrt{F_1^2 + F_2^2}$$« -/
theorem pravi_kot (F₁ F₂ : ℝ) : rez F₁ F₂ (st 90) = √(F₁ ^ 2 + F₂ ^ 2) := rez_90 F₁ F₂

/-- Enaki sili: rezultanta pada od 2F (pri 0°) do 0 (pri 180°), pri 120° je F.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#enaki-sili
besedilo: »Manjša se od $2F$ do nič. Pri $120^\circ$ je paralelogram romb, ki ga diagonala razdeli na dva enakostranična trikotnika. Diagonala je zato enako dolga kot stranica: rezultanta je $F$, tako velika kot vsaka sila posebej.« -/
theorem enaki_sili (F : ℝ) (hF : 0 < F) : rez F F (st 0) = 2 * F ∧ rez F F (st 180) = 0 ∧
    (∀ φ ψ, 0 ≤ φ → φ < ψ → ψ ≤ π → rez F F ψ < rez F F φ) ∧ rez F F (st 120) = F :=
  ⟨by rw [rez_0 hF.le hF.le]; ring, by rw [rez_180]; simp, fun _ _ h0 h hπ => rez_pada hF hF h0 h hπ, rez_120 hF.le⟩

example := (enaki_sili 10 (by norm_num)).2.2.1 0 π le_rfl pi_pos le_rfl

/-- Ravnovesje: manjkajoča sila je nasprotna rezultanti znanih in enako velika.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#manjkajoca-sila
besedilo: »Če poznaš vse sile razen ene, je manjkajoča sila enako velika kot rezultanta ostalih in kaže v nasprotno smer.« -/
theorem manjkajoca_sila (l : List (ℝ × ℝ)) (F : ℝ × ℝ) (h : l.sum + F = 0) : F = -l.sum ∧ vel F = vel l.sum := by
  have : F = -l.sum := by rw [eq_neg_iff_add_eq_zero, add_comm]; exact h
  exact ⟨this, by rw [this, vel_neg]⟩

example := manjkajoca_sila [(30, 0), (0, 40)] (-30, -40) (by norm_num)

/-! ## Vzvod -/

/-- Tabela vzvoda, 1. vrstica: navora sta v ravnovesju.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#vzvod-1
besedilo: »| $2$ | $10$ | $1$ | $20$ |« -/
theorem vzvod_1 : navor (-10) 0 0 (-2) + navor 20 0 0 (-1) = 0 ∧ (2 * 10 : ℝ) = 1 * 20 := by norm_num [navor]

/-- Tabela vzvoda, 2. vrstica.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#vzvod-2
besedilo: »| $2$ | $15$ | $3$ | $10$ |« -/
theorem vzvod_2 : navor (-15) 0 0 (-2) + navor 10 0 0 (-3) = 0 ∧ (2 * 15 : ℝ) = 3 * 10 := by norm_num [navor]

/-- Tabela vzvoda, 3. vrstica.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#vzvod-3
besedilo: »| $4$ | $5$ | $1$ | $20$ |« -/
theorem vzvod_3 : navor (-5) 0 0 (-4) + navor 20 0 0 (-1) = 0 ∧ (4 * 5 : ℝ) = 1 * 20 := by norm_num [navor]

/-- Tabela vzvoda, 4. vrstica.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#vzvod-4
besedilo: »| $3$ | $12$ | $2$ | $18$ |« -/
theorem vzvod_4 : navor (-12) 0 0 (-3) + navor 18 0 0 (-2) = 0 ∧ (3 * 12 : ℝ) = 2 * 18 := by norm_num [navor]

/-- Zmnožki sile in razdalje v vseh vrsticah.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#zmnozki
besedilo: »V vrsticah dobiš $20 = 20$, $30 = 30$, $20 = 20$ in $36 = 36$ (v $\mathrm{N\,cm}$« -/
theorem zmnozki : (2 * 10 : ℝ) = 20 ∧ (1 * 20 : ℝ) = 20 ∧ (2 * 15 : ℝ) = 30 ∧ (3 * 10 : ℝ) = 30 ∧ (4 * 5 : ℝ) = 20 ∧
    (3 * 12 : ℝ) = 36 ∧ (2 * 18 : ℝ) = 36 := by norm_num

/-- Navor sile F v smeri (c, s) je F krat pravokotna razdalja premice sile od osi; pri vodoravnem ravnilu in navpični sili je ta razdalja kar
razdalja r vzdolž ravnila.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#rocica
besedilo: »Merimo jo pravokotno na smer sile: če sila na vodoravno ravnilo deluje navpično, je ročica kar razdalja vzdolž ravnila« -/
theorem rocica (F x y c s : ℝ) (hF : 0 ≤ F) (hcs : c ^ 2 + s ^ 2 = 1) : |navor x y (F * c) (F * s)| = F * |x * s - y * c| ∧
    (∀ t, |x * s - y * c| ≤ vel (x + t * c, y + t * s)) ∧ (∃ t, vel (x + t * c, y + t * s) = |x * s - y * c|) ∧
    ∀ r : ℝ, 0 ≤ r → |navor r 0 0 (-F)| = F * r := by
  have key : ∀ t, (x + t * c) ^ 2 + (y + t * s) ^ 2 = (x * s - y * c) ^ 2 + (t + (x * c + y * s)) ^ 2 := fun t => by
    linear_combination (t ^ 2 - x ^ 2 - y ^ 2) * hcs
  refine ⟨?_, fun t => ?_, ⟨-(x * c + y * s), ?_⟩, fun r hr => ?_⟩
  · rw [show navor x y (F * c) (F * s) = F * (x * s - y * c) by unfold navor; ring, abs_mul, abs_of_nonneg hF]
  · unfold vel
    simp only [key]
    rw [← sqrt_sq_eq_abs]; exact sqrt_le_sqrt (by nlinarith [sq_nonneg (t + (x * c + y * s))])
  · unfold vel
    simp only [key]
    rw [← sqrt_sq_eq_abs]; congr 1; ring
  · rw [show navor r 0 0 (-F) = -(F * r) by unfold navor; ring, abs_neg, abs_of_nonneg (by positivity)]

example := rocica 2 10 0 0 (-1) (by norm_num) (by norm_num)
example := (rocica 2 10 0 0 (-1) (by norm_num) (by norm_num)).2.2.2 10 (by norm_num)

/-- Ravnovesje vzvoda z eno silo na vsaki strani.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#pravilo-vzvoda
besedilo: »$$F_1 \cdot r_1 = F_2 \cdot r_2$$« -/
theorem pravilo_vzvoda (F₁ r₁ F₂ r₂ : ℝ) : navor (-r₁) 0 0 (-F₁) + navor r₂ 0 0 (-F₂) = 0 ↔ F₁ * r₁ = F₂ * r₂ := vzvod F₁ r₁ F₂ r₂

/-- Več sil (F, r) levo in desno: navori na vsaki strani se seštejejo; os potiska navzgor z vsoto vseh sil.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#vec-sil
besedilo: »Pri več silah na isti strani njihove navore seštej. Za mirujoče telo morata veljati oba pogoja: navori se izravnajo in rezultanta sil je nič. Zato os vzvoda potiska s silo, ki uravnoteži vse ostale.« -/
theorem vec_sil (L D : List (ℝ × ℝ)) (Fo : ℝ) :
    ((L.map fun p => navor (-p.2) 0 0 (-p.1)).sum + (D.map fun p => navor p.2 0 0 (-p.1)).sum = 0 ↔
      (L.map fun p => p.1 * p.2).sum = (D.map fun p => p.1 * p.2).sum) ∧
    (Fo + (L.map fun p => -p.1).sum + (D.map fun p => -p.1).sum = 0 ↔ Fo = (L.map Prod.fst).sum + (D.map Prod.fst).sum) := by
  have a : ∀ l : List (ℝ × ℝ), (l.map fun p => navor (-p.2) 0 0 (-p.1)).sum = (l.map fun p => p.1 * p.2).sum := fun l => by
    congr 1; refine List.map_congr_left fun p _ => ?_; unfold navor; ring
  have n : ∀ (l : List (ℝ × ℝ)) (f : ℝ × ℝ → ℝ), (l.map fun p => -f p).sum = -(l.map f).sum := fun l f => by
    induction l with
    | nil => simp
    | cons q l ih => rw [List.map_cons, List.sum_cons, ih, List.map_cons, List.sum_cons]; ring
  have b : ∀ l : List (ℝ × ℝ), (l.map fun p => navor p.2 0 0 (-p.1)).sum = -(l.map fun p => p.1 * p.2).sum := fun l => by
    rw [← n]; congr 1; refine List.map_congr_left fun p _ => ?_; unfold navor; ring
  rw [a, b, n L Prod.fst, n D Prod.fst]
  constructor <;> constructor <;> intro h <;> linarith

/-- Ročica z 20 na 80 cm je štirikrat daljša, navor iste sile štirikrat večji.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#stirikratni-navor
besedilo: »Štirikrat večji: sila je ista, ročica pa štirikrat daljša. Žan nima prav. Roka mora uravnotežiti štirikrat večji navor« -/
theorem stirikratni_navor (F : ℝ) : (80 : ℝ) = 4 * 20 ∧ navor 80 0 0 (-F) = 4 * navor 20 0 0 (-F) := by
  unfold navor; exact ⟨by norm_num, by ring⟩

/-! ## Škripci -/

/-- Gibljivi škripec visi na dveh kosih vrvi z napetostjo F, zato je F = F_g/2.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#gibljivi-skripec
besedilo: »$$F = \frac{F_g}{2}$$« -/
theorem gibljivi_skripec (F Fg : ℝ) : F + F - Fg = 0 ↔ F = Fg / 2 := by constructor <;> intro h <;> linarith

/-- Stalna dolžina vrvi pri dveh nosilnih kosih: dvig za h potegne 2h vrvi (pri 1 m: 2 m).
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#daljsa-pot
besedilo: »Ko breme dvigneš za $1\,\mathrm{m}$, se morata skrajšati oba kosa vrvi, vsak za $1\,\mathrm{m}$. Potegneš torej $2\,\mathrm{m}$ vrvi.« -/
theorem daljsa_pot (H y p p' L h : ℝ) (h₁ : (H - y) + (H - y) + p = L) (h₂ : (H - (y + h)) + (H - (y + h)) + p' = L) :
    (H - y) - (H - (y + h)) = h ∧ p' - p = 2 * h ∧ (h = 1 → p' - p = 2) := by
  refine ⟨by ring, by linarith, fun e => by linarith⟩

example := daljsa_pot 5 0 0 2 10 1 (by norm_num) (by norm_num)
example := (daljsa_pot 5 0 0 2 10 1 (by norm_num) (by norm_num)).2.2 rfl

/-- Škripčevje: n kosov vrvi z napetostjo F nosi breme in škripec.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#skripcevje
besedilo: »$$F = \frac{F_g + F_s}{n}$$« -/
theorem skripcevje (F Fg Fs : ℝ) (n : ℕ) (hn : 0 < n) : n * F - Fg - Fs = 0 ↔ F = (Fg + Fs) / n := by
  have : (0 : ℝ) < n := by exact_mod_cast hn
  rw [eq_div_iff this.ne']; constructor <;> intro h <;> linarith

example := skripcevje 200 360 40 2 (by norm_num)

/-- Pri n nosilnih kosih stalne skupne dolžine dvig za h potegne n·h vrvi.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#skripcevje-pot
besedilo: »Vrvi pri tem potegneš $n$-krat toliko, kot se dvigne breme.« -/
theorem skripcevje_pot (n : ℕ) (H y p p' L h : ℝ) (h₁ : n * (H - y) + p = L) (h₂ : n * (H - (y + h)) + p' = L) : p' - p = n * h := by linarith

example := skripcevje_pot 2 5 0 0 8 10 4 (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, obrazec: rezultanta pravokotnih sil in tretja sila za ravnovesje.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer1-obrazec
besedilo: »$F_R = \sqrt{F_1^2 + F_2^2}$; za ravnovesje je $F_3 = F_R$, v nasprotni smeri« -/
theorem primer1_obrazec (F₁ F₂ : ℝ) (G : ℝ × ℝ) (h : (F₁, 0) + (0, F₂) + G = 0) : vel ((F₁, 0) + (0, F₂)) = √(F₁ ^ 2 + F₂ ^ 2) ∧
    vel G = vel ((F₁, 0) + (0, F₂)) ∧ G = -((F₁, 0) + (0, F₂)) := by
  have e := manjkajoca_sila [(F₁, 0), (0, F₂)] G (by simpa using h)
  simp only [List.sum_cons, List.sum_nil, add_zero] at e
  exact ⟨by simp [vel], e.2, e.1⟩

example := primer1_obrazec 30 40 (-30, -40) (by norm_num)

/-- Primer 1, korak 1: pravokotnih sil ne smemo sešteti: rezultanta je manjša od vsote.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer1-pravokotni
besedilo: »Sili sta pravokotni, zato ju ne smemo kar sešteti; uporabimo Pitagorov izrek.« -/
theorem primer1_pravokotni : rez 30 40 (st 90) = √(30 ^ 2 + 40 ^ 2) ∧ rez 30 40 (st 90) < 30 + 40 := by
  refine ⟨rez_90 30 40, ?_⟩
  rw [rez_90, show ((30 : ℝ) ^ 2 + 40 ^ 2) = 50 ^ 2 by norm_num, sqrt_sq (by norm_num)]; norm_num

/-- Primer 1, korak 2.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer1-rezultanta
besedilo: »$F_R = \sqrt{30^2 + 40^2}\,\mathrm{N} = \sqrt{2500}\,\mathrm{N} = 50\,\mathrm{N}$.« -/
theorem primer1_rezultanta : rez 30 40 (st 90) = √(30 ^ 2 + 40 ^ 2) ∧ √((30 : ℝ) ^ 2 + 40 ^ 2) = √2500 ∧ √(2500 : ℝ) = 50 := by
  refine ⟨rez_90 30 40, by norm_num, ?_⟩
  rw [show (2500 : ℝ) = 50 ^ 2 by norm_num, sqrt_sq (by norm_num)]

/-- Primer 1, odgovor: rezultanta (30; 40) velikosti 50 kaže med vzhod in sever, bliže severu; tretja sila je (−30; −40), velikosti 50.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer1-odgovor
besedilo: »rezultanta je $50\,\mathrm{N}$ in kaže med vzhod in sever, bliže severu. Tretji robot mora vleči s silo $50\,\mathrm{N}$ v nasprotno smer, med jug in zahod.« -/
theorem primer1_odgovor : vel ((30, 0) + (0, 40)) = 50 ∧ (0 : ℝ) < 30 ∧ (30 : ℝ) < 40 ∧
    ∀ G : ℝ × ℝ, (30, 0) + (0, 40) + G = 0 ↔ G = (-30, -40) ∧ vel G = 50 := by
  refine ⟨by simpa using vel_30_40, by norm_num, by norm_num, fun G => ⟨fun h => ?_, ?_⟩⟩
  · have e := (primer1_obrazec 30 40 G h).2.2
    have e' : G = -(30, 40) := by simpa using e
    exact ⟨by simpa using e', by rw [e', vel_neg, vel_30_40]⟩
  · rintro ⟨rfl, -⟩; norm_num

/-! ## Primer 2 -/

/-- Primer 2, obrazca: ravnovesje navorov in ravnovesje navpičnih sil.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer2-obrazca
besedilo: »$F_1 \cdot r_1 = F_2 \cdot r_2$, nato iz ravnovesja sil $F_o = F_1 + F_2$« -/
theorem primer2_obrazca (F₁ r₁ F₂ r₂ Fo : ℝ) :
    (navor (-r₁) 0 0 (-F₁) + navor r₂ 0 0 (-F₂) = 0 ∧ Fo - F₁ - F₂ = 0) ↔ (F₁ * r₁ = F₂ * r₂ ∧ Fo = F₁ + F₂) := by
  rw [vzvod]
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩

/-- Primer 2, korak 2.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer2-navor
besedilo: »Navor telefona: $M = 1{,}6\,\mathrm{N} \cdot 0{,}8\,\mathrm{m} = 1{,}28\,\mathrm{N\,m}$.« -/
theorem primer2_navor : |navor 0.8 0 0 (-1.6)| = 1.6 * 0.8 ∧ (1.6 * 0.8 : ℝ) = 1.28 := by
  refine ⟨?_, by norm_num⟩
  unfold navor; rw [abs_of_neg (by norm_num)]; norm_num

/-- Primer 2, korak 3.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer2-mezinec
besedilo: »Mezinec mora dati enak navor: $F_2 = \dfrac{1{,}28\,\mathrm{N\,m}}{0{,}08\,\mathrm{m}} = 16\,\mathrm{N}$.« -/
theorem primer2_mezinec : (∀ F : ℝ, 1.6 * 0.8 = F * 0.08 ↔ F = 1.28 / 0.08) ∧ (1.28 / 0.08 : ℝ) = 16 :=
  ⟨fun F => by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Primer 2, korak 4.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer2-kazalec
besedilo: »Sili telefona in mezinca kažeta navzdol, kazalec pa navzgor. Za ravnovesje sil: $F_o = 1{,}6\,\mathrm{N} + 16\,\mathrm{N} = 17{,}6\,\mathrm{N}$.« -/
theorem primer2_kazalec : (∀ Fo : ℝ, Fo - 1.6 - 16 = 0 ↔ Fo = 1.6 + 16) ∧ (1.6 + 16 : ℝ) = 17.6 :=
  ⟨fun F => by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Primer 2, odgovor: rešitev obeh pogojev; pri palici 20 cm je sila mezinca 4, četrtina od 16.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer2-odgovor
besedilo: »mezinec pritiska s silo $16\,\mathrm{N}$, kazalec podpira s silo $17{,}6\,\mathrm{N}$. Pri palici, dolgi le $20\,\mathrm{cm}$, bi mezinec pritiskal s $4\,\mathrm{N}$, torej štirikrat manj.« -/
theorem primer2_odgovor (F₂ Fo G : ℝ) :
    ((navor (-0.8) 0 0 (-1.6) + navor 0.08 0 0 (-F₂) = 0 ∧ Fo - 1.6 - F₂ = 0) ↔ (F₂ = 16 ∧ Fo = 17.6)) ∧
    (navor (-0.2) 0 0 (-1.6) + navor 0.08 0 0 (-G) = 0 ↔ G = 4) ∧ (4 : ℝ) = 16 / 4 := by
  unfold navor
  refine ⟨⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => ?_⟩, ⟨fun h => by linarith, fun h => ?_⟩, by norm_num⟩
  · rw [h1, h2]; norm_num
  · rw [h]; norm_num

/-! ## Primer 3 -/

/-- Primer 3, obrazca.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer3-obrazca
besedilo: »$F = \dfrac{F_g + F_s}{n}$ in $s_v = n \cdot h$« -/
theorem primer3_obrazca (n : ℕ) (F Fg Fs H p p' L h : ℝ) (hn : 0 < n) (hF : n * F - Fg - Fs = 0)
    (h₁ : n * H + p = L) (h₂ : n * (H - h) + p' = L) : F = (Fg + Fs) / n ∧ p' - p = n * h :=
  ⟨(skripcevje F Fg Fs n hn).1 hF, by linarith⟩

example := primer3_obrazca 2 200 360 40 10 0 8 20 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, a).
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer3-sila
besedilo: »a) Vrvi nosita anteno in škripec: $F = \dfrac{360\,\mathrm{N} + 40\,\mathrm{N}}{2} = 200\,\mathrm{N}$.« -/
theorem primer3_sila : (∀ F : ℝ, 2 * F = 360 + 40 ↔ F = (360 + 40) / 2) ∧ ((360 + 40) / 2 : ℝ) = 200 :=
  ⟨fun F => by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Primer 3, b).
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer3-vrv
besedilo: »b) Vsak kos se skrajša za $4\,\mathrm{m}$: $s_v = 2 \cdot 4\,\mathrm{m} = 8\,\mathrm{m}$.« -/
theorem primer3_vrv (H p p' : ℝ) (h : 2 * H + p = 2 * (H - 4) + p') : p' - p = 2 * 4 ∧ (2 * 4 : ℝ) = 8 := ⟨by linarith, by norm_num⟩

example := primer3_vrv 10 0 8 (by norm_num)

/-- Primer 3, c): sila do 450 zadošča natanko za anteno do 860; brez škripca bi dobil 900.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#primer3-najvecja
besedilo: »Vrvi skupaj nosita $2 \cdot 450\,\mathrm{N} = 900\,\mathrm{N}$. Od tega $40\,\mathrm{N}$ odpade na gibljivi škripec, za anteno ostane $900\,\mathrm{N} - 40\,\mathrm{N} = 860\,\mathrm{N}$. Kdor pozabi na škripec, dobi napačnih $900\,\mathrm{N}$.« -/
theorem primer3_najvecja : (2 * 450 : ℝ) = 900 ∧ (900 - 40 : ℝ) = 860 ∧ (∀ G : ℝ, (G + 40) / 2 ≤ 450 ↔ G ≤ 860) ∧
    (∀ G : ℝ, G / 2 = 450 ↔ G = 900) ∧ (900 : ℝ) ≠ 860 :=
  ⟨by norm_num, by norm_num, fun G => by constructor <;> intro h <;> linarith, fun G => by constructor <;> intro h <;> linarith, by norm_num⟩

/-! ## Pogoste napake -/

/-- 30 in 40 dasta 70 le v isti smeri (kot 0°); pri pravem kotu 50, v nasprotnih smereh 10.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#napaka-sestevanje
besedilo: »»$30\,\mathrm{N}$ in $40\,\mathrm{N}$ dasta $70\,\mathrm{N}$.« To velja le, če kažeta v isto smer. Pri pravem kotu je rezultanta $50\,\mathrm{N}$, v nasprotnih smereh $10\,\mathrm{N}$.« -/
theorem napaka_sestevanje : (∀ φ, 0 ≤ φ → φ ≤ π → (rez 30 40 φ = 70 ↔ φ = 0)) ∧ rez 30 40 (st 90) = 50 ∧ rez 30 40 (st 180) = 10 := by
  have h0 : rez 30 40 0 = 70 := by have := rez_0 (F₁ := 30) (F₂ := 40) (by norm_num) (by norm_num); rw [st_kot.1] at this; rw [this]; norm_num
  refine ⟨fun φ h1 h2 => ⟨fun h => ?_, fun h => by rw [h, h0]⟩, ?_, by rw [rez_180]; norm_num [abs_of_neg]⟩
  · by_contra hn
    have := rez_pada (F₁ := 30) (F₂ := 40) (by norm_num) (by norm_num) le_rfl (lt_of_le_of_ne h1 (Ne.symm hn)) h2
    linarith
  · rw [primer1_rezultanta.1, primer1_rezultanta.2.1, primer1_rezultanta.2.2]

example := napaka_sestevanje.1 0 le_rfl pi_pos.le

/-- Vrvici z enako silo T nosita težo G: polovico vsaka le pri kotu 0° (navpično), pri večjem kotu je T večja, pri 120° je T = G.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#napaka-vrvici
besedilo: »Res je le, če vrvici visita navpično. Bolj kot sta razprti, večja je sila v vsaki. Pri kotu $120^\circ$ med njima vsaka nosi celo težo.« -/
theorem napaka_vrvici (G : ℝ) (hG : 0 < G) : (∀ T φ, 0 < T → 0 ≤ φ → φ ≤ π → rez T T φ = G → (T = G / 2 ↔ φ = 0)) ∧
    (∀ T T' φ ψ, 0 < T → 0 < T' → 0 ≤ φ → φ < ψ → ψ ≤ π → rez T T φ = G → rez T' T' ψ = G → T < T') ∧
    ∀ T, 0 < T → (rez T T (st 120) = G ↔ T = G) := by
  refine ⟨fun T φ hT h0 hπ h => ?_, fun T T' φ ψ hT hT' h0 hlt hπ h h' => ?_, fun T hT => by rw [rez_120 hT.le]⟩
  · have e : rez T T 0 = 2 * T := by have := rez_0 hT.le hT.le; rw [st_kot.1] at this; rw [this]; ring
    constructor
    · intro hh
      by_contra hn
      have := rez_pada hT hT le_rfl (lt_of_le_of_ne h0 (Ne.symm hn)) hπ
      linarith
    · intro hh; rw [hh, e] at h; linarith
  · rw [rez_enaki hT.le h0 (by linarith)] at h
    rw [rez_enaki hT'.le (by linarith) hπ] at h'
    have c := cos_lt_cos_of_nonneg_of_le_pi (x := φ / 2) (y := ψ / 2) (by linarith) (by linarith) (by linarith)
    by_contra hn
    have c0 : 0 < cos (ψ / 2) := by
      by_contra hc
      have := mul_nonneg hT'.le (neg_nonneg.2 (not_lt.1 hc))
      nlinarith
    have : T' * cos (ψ / 2) < T * cos (φ / 2) := by
      calc T' * cos (ψ / 2) ≤ T * cos (ψ / 2) := mul_le_mul_of_nonneg_right (not_lt.1 hn) c0.le
        _ < T * cos (φ / 2) := mul_lt_mul_of_pos_left c hT
    linarith

example := (napaka_vrvici 50 (by norm_num)).1 25 0 (by norm_num) le_rfl pi_pos.le (by rw [← st_kot.1, rez_0 (by norm_num) (by norm_num)]; norm_num)
example := (napaka_vrvici 50 (by norm_num)).2.1 25 50 (st 0) (st 120) (by norm_num) (by norm_num) (by rw [st_kot.1])
  (by unfold st; linarith [pi_pos]) (by unfold st; linarith [pi_pos]) (by rw [rez_0 (by norm_num) (by norm_num)]; norm_num) (rez_120 (by norm_num))
example := (napaka_vrvici 50 (by norm_num)).2.2 50 (by norm_num)

/-- Gibljivi škripec: polovična sila, dvojna pot, delo enako.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#napaka-delo
besedilo: »Gibljivi škripec razpolovi silo, a vrvi potegneš dvakrat toliko« -/
theorem napaka_delo (F Fg H p p' h : ℝ) (hF : F + F - Fg = 0) (hv : 2 * H + p = 2 * (H - h) + p') : F = Fg / 2 ∧ p' - p = 2 * h ∧ F * (p' - p) = Fg * h := by
  have a : F = Fg / 2 := by linarith
  have b : p' - p = 2 * h := by linarith
  exact ⟨a, b, by rw [a, b]; ring⟩

example := napaka_delo 300 600 5 0 2 1 (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: isti smeri vsota, nasprotni razlika (večja minus manjša), pravi kot Pitagorov izrek.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#povzetek-rezultanta
besedilo: »Isti smeri: vsota; nasprotni smeri: razlika; pravi kot: $F_R = \sqrt{F_1^2 + F_2^2}$« -/
theorem povzetek_rezultanta (F₁ F₂ : ℝ) (h₁ : 0 ≤ F₁) (h₂ : 0 ≤ F₂) : rez F₁ F₂ (st 0) = F₁ + F₂ ∧ rez F₁ F₂ (st 180) = |F₁ - F₂| ∧
    rez F₁ F₂ (st 90) = √(F₁ ^ 2 + F₂ ^ 2) := ⟨rez_0 h₁ h₂, rez_180 F₁ F₂, rez_90 F₁ F₂⟩

example := povzetek_rezultanta 3 4 (by norm_num) (by norm_num)

/-- Povzetek: enaki sili pod kotom 120°.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#povzetek-120
besedilo: »Dve enaki sili pod kotom $120^\circ$ imata rezultanto, enako vsaki od njiju.« -/
theorem povzetek_120 (F : ℝ) (h : 0 ≤ F) : rez F F (st 120) = F := rez_120 h

example := povzetek_120 10 (by norm_num)

/-- Povzetek: navor navpične sile na ročici r je F·r; pogoj vzvoda.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#povzetek-navor
besedilo: »Navor $M = F \cdot r$, ročica $r$ se meri od osi pravokotno na silo. Vzvod: $F_1 \cdot r_1 = F_2 \cdot r_2$.« -/
theorem povzetek_navor : (∀ F r : ℝ, 0 ≤ F → 0 ≤ r → |navor r 0 0 (-F)| = F * r) ∧
    ∀ F₁ r₁ F₂ r₂ : ℝ, navor (-r₁) 0 0 (-F₁) + navor r₂ 0 0 (-F₂) = 0 ↔ F₁ * r₁ = F₂ * r₂ := by
  refine ⟨fun F r hF hr => ?_, vzvod⟩
  rw [show navor r 0 0 (-F) = -(F * r) by unfold navor; ring, abs_neg, abs_of_nonneg (by positivity)]

example := povzetek_navor.1 1.6 0.8 (by norm_num) (by norm_num)

/-- Povzetek: gibljivi škripec silo razpolovi, pot podvoji.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#povzetek-gibljivi
besedilo: »Gibljivi jo razpolovi, pot vrvi pa podvoji.« -/
theorem povzetek_gibljivi (F Fg H p p' h : ℝ) (hF : F + F = Fg) (hv : 2 * H + p = 2 * (H - h) + p') : F = Fg / 2 ∧ p' - p = 2 * h :=
  ⟨by linarith, by linarith⟩

example := povzetek_gibljivi 300 600 5 0 2 1 (by norm_num) (by norm_num)

/-- Povzetek: škripčevje z n nosilnimi kosi: sila, pot vrvi; delo sile je enako delu za dvig bremena in škripca.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#povzetek-skripcevje
besedilo: »Škripčevje z $n$ nosilnimi kosi vrvi: $F = \dfrac{F_g + F_s}{n}$, potegneš $n$-krat toliko vrvi.« -/
theorem povzetek_skripcevje (n : ℕ) (F Fg Fs H p p' h : ℝ) (hn : 0 < n) (hF : n * F = Fg + Fs) (hv : n * H + p = n * (H - h) + p') :
    F = (Fg + Fs) / n ∧ p' - p = n * h ∧ F * (p' - p) = (Fg + Fs) * h := by
  have b : p' - p = n * h := by linarith
  exact ⟨(skripcevje F Fg Fs n hn).1 (by linarith), b, by rw [b, ← hF]; ring⟩

example := povzetek_skripcevje 2 200 360 40 10 0 8 4 (by norm_num) (by norm_num) (by norm_num)

/-! ## S številkami in zgodba -/

/-- Ravnilo, korak 2.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#ravnilo-levo
besedilo: »Navori na levi: $2 \cdot 12 = 24$ in $3 \cdot 4 = 12$, skupaj $36\,\mathrm{N\,cm}$.« -/
theorem ravnilo_levo : (2 * 12 : ℝ) = 24 ∧ (3 * 4 : ℝ) = 12 ∧ (24 + 12 : ℝ) = 36 := by norm_num

/-- Ravnilo, korak 3: ravnovesje navorov je enačba F·8 = 36.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#ravnilo-enacba
besedilo: »Navor na desni mora biti enak: $F \cdot 8\,\mathrm{cm} = 36\,\mathrm{N\,cm}$.« -/
theorem ravnilo_enacba (F : ℝ) : navor (-12) 0 0 (-2) + navor (-4) 0 0 (-3) + navor 8 0 0 (-F) = 0 ↔ F * 8 = 36 := by
  unfold navor; constructor <;> intro h <;> linarith

/-- Ravnilo, korak 4.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#ravnilo-resitev
besedilo: »Deli z ročico: $F = 36 : 8 = 4{,}5\,\mathrm{N}$.« -/
theorem ravnilo_resitev : (∀ F : ℝ, F * 8 = 36 ↔ F = 36 / 8) ∧ (36 / 8 : ℝ) = 4.5 :=
  ⟨fun F => by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Ravnilo, korak 5.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#ravnilo-opora
besedilo: »Preveri še ravnovesje sil: svinčnik potiska navzgor z $2 + 3 + 4{,}5 = 9{,}5\,\mathrm{N}$.« -/
theorem ravnilo_opora : (∀ Fo : ℝ, Fo - 2 - 3 - 4.5 = 0 ↔ Fo = 2 + 3 + 4.5) ∧ (2 + 3 + 4.5 : ℝ) = 9.5 :=
  ⟨fun F => by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Enota ročice ne vpliva na ravnovesje: pogoj v cm in v m je isti.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#enota-rocice
besedilo: »Pri vzvodu lahko ostaneš kar v centimetrih, saj imata obe strani isto enoto« -/
theorem enota_rocice (F₁ r₁ F₂ r₂ : ℝ) : F₁ * r₁ = F₂ * r₂ ↔ F₁ * (r₁ / 100) = F₂ * (r₂ / 100) := by
  constructor <;> intro h <;> linarith

/-- Zgodba: ročica štirikrat krajša; mezinec 16 oziroma 4, kazalec 17,6 oziroma 5,6.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#zgodba-palica
besedilo: »mezinec je prej pritiskal s $16\,\mathrm{N}$, zdaj le s $4\,\mathrm{N}$. Razliko je čutil tudi kazalec: prej je nosil $17{,}6\,\mathrm{N}$, zdaj $5{,}6\,\mathrm{N}$.« -/
theorem zgodba_palica (F₂ Fo G Go : ℝ) (h₁ : 1.6 * 80 = F₂ * 8) (h₂ : Fo = 1.6 + F₂) (h₃ : 1.6 * 20 = G * 8) (h₄ : Go = 1.6 + G) :
    F₂ = 16 ∧ G = 4 ∧ Fo = 17.6 ∧ Go = 5.6 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := zgodba_palica 16 17.6 4 5.6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Pri gibljivem škripcu je zmnožek sile in poti enak kot brez njega.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#kviz-delo
besedilo: »Sila je pol manjša, pot pa dvakrat daljša. Zmnožek sile in poti, delo, ostane enak.« -/
theorem kviz_delo (F Fg H p p' h : ℝ) (hF : F + F = Fg) (hv : 2 * H + p = 2 * (H - h) + p') : F = Fg / 2 ∧ p' - p = 2 * h ∧ F * (p' - p) = Fg * h := by
  have b : p' - p = 2 * h := by linarith
  exact ⟨by linarith, b, by rw [b, ← hF]; ring⟩

example := kviz_delo 300 600 5 0 2 1 (by norm_num) (by norm_num)

/-- Štirje nosilni kosi: sila je četrtina teže; za 4 N manjša je le pri teži 16/3 N.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#kviz-stirje
besedilo: »Sila se deli s številom nosilnih kosov vrvi: postane štirikrat manjša, ne za $4\,\mathrm{N}$ manjša.« -/
theorem kviz_stirje (F Fg : ℝ) (h : 4 * F = Fg) : F = Fg / 4 ∧ (F = Fg - 4 ↔ Fg = 16 / 3) := by
  refine ⟨by linarith, ?_⟩
  constructor <;> intro h' <;> linarith

example := kviz_stirje 100 400 (by norm_num)

/-- Gibljivi škripec: sila in dvojna dolžina vrvi.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#kviz-gibljivi
besedilo: »Gibljivi škripec nosita dva kosa vrvi, zato je $F = \dfrac{F_g}{2}$; vsak kos se skrajša za višino dviga, zato potegneš dvojno dolžino.« -/
theorem kviz_gibljivi (F Fg H y p p' h : ℝ) (hF : F + F = Fg) (h₁ : (H - y) + (H - y) + p = (H - (y + h)) + (H - (y + h)) + p') :
    F = Fg / 2 ∧ (H - y) - (H - (y + h)) = h ∧ p' - p = 2 * h := ⟨by linarith, by ring, by linarith⟩

example := kviz_gibljivi 300 600 5 0 0 2 1 (by norm_num) (by norm_num)

/-- Sili po 10 N: 0, 10, √200 ≈ 14 in 20; večji kot, manjša rezultanta.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#kviz-rezultante
besedilo: »Rezultante so $0\,\mathrm{N}$, $10\,\mathrm{N}$, približno $14\,\mathrm{N}$ ($\sqrt{10^2 + 10^2}$) in $20\,\mathrm{N}$. Večji kot pomeni manjšo rezultanto.« -/
theorem kviz_rezultante : rez 10 10 (st 180) = 0 ∧ rez 10 10 (st 120) = 10 ∧ rez 10 10 (st 90) = √(10 ^ 2 + 10 ^ 2) ∧
    |√((10 : ℝ) ^ 2 + 10 ^ 2) - 14| < 0.5 ∧ rez 10 10 (st 0) = 20 ∧ ∀ φ ψ, 0 ≤ φ → φ < ψ → ψ ≤ π → rez 10 10 ψ < rez 10 10 φ := by
  refine ⟨by rw [rez_180]; simp, rez_120 (by norm_num), rez_90 10 10, ?_, by rw [rez_0 (by norm_num) (by norm_num)]; norm_num,
    fun _ _ h0 h hπ => rez_pada (by norm_num) (by norm_num) h0 h hπ⟩
  have a : (13.5 : ℝ) < √((10 : ℝ) ^ 2 + 10 ^ 2) := by rw [lt_sqrt (by norm_num)]; norm_num
  have b : √((10 : ℝ) ^ 2 + 10 ^ 2) < 14.5 := by rw [sqrt_lt' (by norm_num)]; norm_num
  rw [abs_lt]; constructor <;> linarith

example := kviz_rezultante.2.2.2.2.2 0 π le_rfl pi_pos le_rfl

/-- Napačnih 6: seštevek sil brez ročic; navora takrat nista enaka.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#palica-6
besedilo: »Sile si seštel brez ročic. Na vzvodu štejejo navori: sila krat ročica.« -/
theorem palica_6 : (2 + 4 : ℝ) = 6 ∧ (2 * 30 + 4 * 10 : ℝ) ≠ 6 * 25 := by norm_num

/-- Napačnih 2,4: upoštevan je le navor sile 2 N.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#palica-24
besedilo: »Upošteval si samo $2\,\mathrm{N}$ na $30\,\mathrm{cm}$. Navor uteži $4\,\mathrm{N}$ moraš prišteti.« -/
theorem palica_24 : (2 * 30 / 25 : ℝ) = 2.4 ∧ (2 * 30 + 4 * 10 : ℝ) ≠ 2.4 * 25 := by norm_num

/-- Palica: 100 N·cm na vsaki strani, F = 4.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#palica
besedilo: »Navori na levi: $2 \cdot 30 + 4 \cdot 10 = 100\,\mathrm{N\,cm}$. Na desni: $F \cdot 25\,\mathrm{cm} = 100\,\mathrm{N\,cm}$, torej $F = 4\,\mathrm{N}$.« -/
theorem palica : (2 * 30 + 4 * 10 : ℝ) = 100 ∧
    ∀ F : ℝ, navor (-30) 0 0 (-2) + navor (-10) 0 0 (-4) + navor 25 0 0 (-F) = 0 ↔ F * 25 = 100 ∧ F = 4 := by
  refine ⟨by norm_num, fun F => ?_⟩
  unfold navor
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨h, -⟩; linarith

/-- Oba kosa se pri dvigu za 1 m skrajšata za 1 m, potegnemo 2 m.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#ucenec-c
besedilo: »Vsak od obeh kosov se skrajša za $1\,\mathrm{m}$, zato potegnemo $2\,\mathrm{m}$. Korak C je pravilen.« -/
theorem ucenec_c (H p p' : ℝ) (h : H + H + p = (H - 1) + (H - 1) + p') : H - (H - 1) = 1 ∧ p' - p = 2 := ⟨by ring, by linarith⟩

example := ucenec_c 5 0 2 (by norm_num)

/-- Breme 600 N in škripec 40 N na dveh kosih vrvi: 320 N; brez škripca napačnih 300 N.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#ucenec-b
besedilo: »$F = \dfrac{600\,\mathrm{N} + 40\,\mathrm{N}}{2} = 320\,\mathrm{N}$.« -/
theorem ucenec_b : (∀ F : ℝ, F + F - 600 - 40 = 0 ↔ F = (600 + 40) / 2) ∧ ((600 + 40) / 2 : ℝ) = 320 ∧ (600 / 2 : ℝ) = 300 ∧ (300 : ℝ) ≠ 320 :=
  ⟨fun F => by constructor <;> intro h <;> linarith, by norm_num, by norm_num, by norm_num⟩

/-- Napačnih 25: polovica teže velja le pri navpičnih vrvicah; pod 120° vsaka sila vleče tudi vstran.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#zaslon-25
besedilo: »Polovica teže velja le, če bi vrvici viseli navpično« -/
theorem zaslon_25 : (50 / 2 : ℝ) = 25 ∧ ∀ φ, 0 ≤ φ → φ ≤ π → (rez 25 25 φ = 50 ↔ φ = 0) := by
  have h0 : rez 25 25 0 = 50 := by have := rez_0 (F₁ := 25) (F₂ := 25) (by norm_num) (by norm_num); rw [st_kot.1] at this; rw [this]; norm_num
  refine ⟨by norm_num, fun φ h1 h2 => ⟨fun h => ?_, fun h => by rw [h, h0]⟩⟩
  by_contra hn
  have := rez_pada (F₁ := 25) (F₂ := 25) (by norm_num) (by norm_num) le_rfl (lt_of_le_of_ne h1 (Ne.symm hn)) h2
  linarith

example := zaslon_25.2 0 le_rfl pi_pos.le

/-- Zaslon 50 N na vrvicah s kotom 120°: edina sila je 50 N.
trditev: FIZ-TEK-OS/sile-ravnovesje-in-vzvod#zaslon
besedilo: »Rezultanta sil vrvic mora biti $50\,\mathrm{N}$ navzgor. Dve enaki sili pod kotom $120^\circ$ imata rezultanto, enako vsaki od njiju, zato je vsaka vrvica napeta s silo $50\,\mathrm{N}$.« -/
theorem zaslon : (∀ F : ℝ, 0 ≤ F → rez F F (st 120) = F) ∧ ∀ T : ℝ, 0 ≤ T → (rez T T (st 120) = 50 ↔ T = 50) :=
  ⟨fun _ h => rez_120 h, fun T hT => by rw [rez_120 hT]⟩

example := zaslon.1 50 (by norm_num)
example := zaslon.2 50 (by norm_num)

end Evklid.Lekcije.FIZ_TEK_OS.SileRavnovesjeInVzvod
