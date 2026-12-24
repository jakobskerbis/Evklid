/-
vir: content/lessons/UNI-UMFS-MEH2/primerjalne-napetosti.md
sha256: 6ea073e565515a9d694e5a30bf1c41529bb92931cf048e6b9249dbc2c507cb8d
Model: napetostno stanje v točki so tri glavne napetosti (MPa); `Urej` = razvrščene po velikosti (permutacija). Napetosti na ploskvi z enotsko normalo n sta `nsig` in `ntau2` (kvadrat
striga), največji nateg in največji strig sta največji vrednosti po vseh ploskvah. Primerjalna napetost po hipotezi je tista enoosna napetost, ki da isto odločilno količino
(največji nateg, največji strig, energija spremembe oblike `ud`): iz tega so izpeljani σ₁, `tresca` = σ₁ − σ₃ in `mises`. `ud` je celotna elastična energija minus prostorninski del.
Glavni napetosti ravninskega stanja (`Glavni`) sta ničli karakterističnega polinoma (σ_x − λ)(σ_y − λ) − τ². Gred: polarni moment je integral ∫2πρ·ρ² dρ. »≈« in »=« pri zaokroženih
vrednostih so meje na zapisana mesta za natančne vrednosti (brez zaokroževanja vmes).
Ni v Leanu: da resnične snovi ubogajo hipoteze (duktilne Tresco ali von Misesa, krhke Rankina), ujemanje z meritvami, zgodba o špagetu, oktaedrska ploskev, Mohrova in
Coulomb-Mohrova hipoteza, risba elipse in šestkotnika, besedila nalog, navodila, ponujeni odgovori kviza. Trditev »obliki veljata le, ko je ena normalna napetost 0« (vrstici 148 in 219)
ni citirana: pri von Misesu velja oblika √(σ_x² + 3τ²) tudi za σ_y = σ_x.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_UMFS_MEH2.PrimerjalneNapetosti

open Real Set

/-! ## Orodje -/

/-- Razvrstitev treh napetosti a, b, c po velikosti: x ≥ y ≥ z. -/
def Urej (a b c x y z : ℝ) : Prop := [x, y, z].Perm [a, b, c] ∧ x ≥ y ∧ y ≥ z
/-- Trescova primerjalna napetost: največja razlika med glavnimi napetostmi. -/
noncomputable def tresca (a b c : ℝ) : ℝ := max |a - b| (max |b - c| |c - a|)
/-- Von Misesova primerjalna napetost. -/
noncomputable def mises (a b c : ℝ) : ℝ := √(1 / 2 * ((a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2))
/-- Rankinova primerjalna napetost: največja glavna napetost. -/
noncomputable def rankine (a b c : ℝ) : ℝ := max a (max b c)
/-- Enotske normale ploskev v glavnih oseh. -/
def Norm : Set (ℝ × ℝ × ℝ) := {n | n.1 ^ 2 + n.2.1 ^ 2 + n.2.2 ^ 2 = 1}
/-- Normalna napetost na ploskvi z normalo n. -/
def nsig (a b c : ℝ) (n : ℝ × ℝ × ℝ) : ℝ := a * n.1 ^ 2 + b * n.2.1 ^ 2 + c * n.2.2 ^ 2
/-- Kvadrat strižne napetosti na ploskvi z normalo n: |S n|² − (n·S n)². -/
def ntau2 (a b c : ℝ) (n : ℝ × ℝ × ℝ) : ℝ := a ^ 2 * n.1 ^ 2 + b ^ 2 * n.2.1 ^ 2 + c ^ 2 * n.2.2 ^ 2 - nsig a b c n ^ 2
/-- Največji strig med vsemi ploskvami skozi točko. -/
def Najstrig (a b c m : ℝ) : Prop := IsGreatest ((fun n => √(ntau2 a b c n)) '' Norm) m
/-- Največja normalna napetost med vsemi ploskvami skozi točko. -/
def Najnateg (a b c m : ℝ) : Prop := IsGreatest (nsig a b c '' Norm) m
/-- Specifična elastična energija ½ Σ σᵢ εᵢ po Hookovem zakonu z modulom E in Poissonovim številom n. -/
noncomputable def uel (E n a b c : ℝ) : ℝ := 1 / 2 * (a * ((a - n * (b + c)) / E) + b * ((b - n * (c + a)) / E) + c * ((c - n * (a + b)) / E))
/-- Energija spremembe oblike: celotna energija minus energija enakomernega stanja s povprečno napetostjo; E = 2G(1 + n). -/
noncomputable def ud (G n a b c : ℝ) : ℝ :=
  uel (2 * G * (1 + n)) n a b c - uel (2 * G * (1 + n)) n ((a + b + c) / 3) ((a + b + c) / 3) ((a + b + c) / 3)
/-- Glavni napetosti a ≥ b ravninskega stanja (σ_x, σ_y, τ) sta natanko ničli karakterističnega polinoma. -/
def Glavni (sx sy t a b : ℝ) : Prop := a ≥ b ∧ ∀ x, (sx - x) * (sy - x) - t ^ 2 = 0 ↔ x = a ∨ x = b
/-- Dopustna napetost. -/
noncomputable def dop (Re v : ℝ) : ℝ := Re / v

/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]
/-- pomozno -/
theorem s3 : 1.73205 < √3 ∧ √3 < 1.73206 := ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- pomozno -/
theorem urej_en {a b c x y z u v w : ℝ} (h : Urej a b c x y z) (k : Urej a b c u v w) : x = u ∧ y = v ∧ z = w := by
  have : Std.Antisymm (fun a b : ℝ => a ≥ b) := ⟨fun _ _ a b => le_antisymm b a⟩
  have e : [x, y, z] = [u, v, w] := by
    refine (h.1.trans k.1.symm).eq_of_pairwise' (r := (· ≥ ·)) ?_ ?_
    · have := h.2.1; have := h.2.2; simp; exact ⟨⟨by linarith, by linarith⟩, by linarith⟩
    · have := k.2.1; have := k.2.2; simp; exact ⟨⟨by linarith, by linarith⟩, by linarith⟩
  simpa using e
/-- pomozno -/
theorem urej_iff {a b c u v w x y z : ℝ} (k : Urej a b c u v w) : Urej a b c x y z ↔ x = u ∧ y = v ∧ z = w :=
  ⟨fun h => urej_en h k, by rintro ⟨rfl, rfl, rfl⟩; exact k⟩
/-- pomozno -/
theorem tr_ur {x y z : ℝ} (h : x ≥ y) (k : y ≥ z) : tresca x y z = x - z := by
  rw [tresca, abs_of_nonneg (by linarith : (0 : ℝ) ≤ x - y), abs_of_nonneg (by linarith : (0 : ℝ) ≤ y - z), abs_of_nonpos (by linarith : z - x ≤ (0 : ℝ)), max_eq_right (b := -(z - x)) (by linarith),
    max_eq_right (by linarith)]
  ring
/-- pomozno -/
theorem tr_12 (a b c : ℝ) : tresca a b c = tresca b a c := by
  rw [tresca, tresca, abs_sub_comm b a, abs_sub_comm a c, abs_sub_comm c b]; ac_rfl
/-- pomozno -/
theorem tr_23 (a b c : ℝ) : tresca a b c = tresca a c b := by
  rw [tresca, tresca, abs_sub_comm b a, abs_sub_comm a c, abs_sub_comm c b]; ac_rfl
/-- pomozno -/
theorem mi_12 (a b c : ℝ) : mises a b c = mises b a c := by rw [mises, mises]; congr 1; ring
/-- pomozno -/
theorem mi_23 (a b c : ℝ) : mises a b c = mises a c b := by rw [mises, mises]; congr 1; ring
/-- Vsaka trojica se da razvrstiti.
pomozno -/
theorem urej_ob (a b c : ℝ) : ∃ x y z, Urej a b c x y z := by
  have p : ∀ x y z u v w : ℝ, ([x, y, z].Perm [u, v, w]) → [x, z, y].Perm [u, v, w] := fun x y z u v w h => ((List.Perm.swap _ _ _).cons x).trans h
  rcases le_total a b with h1 | h1 <;> rcases le_total b c with h2 | h2 <;> rcases le_total a c with h3 | h3
  · exact ⟨c, b, a, by simpa using (List.reverse_perm [a, b, c]), h2, h1⟩
  · exact ⟨c, b, a, by simpa using (List.reverse_perm [a, b, c]), h2, h1⟩
  · exact ⟨b, c, a, (List.perm_append_comm (l₁ := [b, c]) (l₂ := [a])), h2, h3⟩
  · exact ⟨b, a, c, List.Perm.swap _ _ _, h1, h3⟩
  · exact ⟨c, a, b, (List.perm_append_comm (l₁ := [c]) (l₂ := [a, b])), h3, h1⟩
  · exact ⟨a, c, b, p _ _ _ _ _ _ (List.Perm.refl _), h3, h2⟩
  · exact ⟨a, b, c, List.Perm.refl _, h1, h2⟩
  · exact ⟨a, b, c, List.Perm.refl _, h1, h2⟩
/-- Tresca in von Mises sta neodvisna od vrstnega reda.
pomozno -/
theorem sim {a b c x y z : ℝ} (h : [x, y, z].Perm [a, b, c]) : tresca a b c = tresca x y z ∧ mises a b c = mises x y z := by
  have g : ∀ f : ℝ → ℝ → ℝ → ℝ, (∀ a b c, f a b c = f b a c) → (∀ a b c, f a b c = f a c b) → f a b c = f x y z := by
    intro f p q
    have hx : x = a ∨ x = b ∨ x = c := by simpa using h.subset (List.mem_cons_self (a := x))
    have two : ∀ {u v r s : ℝ}, [u, v].Perm [r, s] → (u = r ∧ v = s) ∨ (u = s ∧ v = r) := by
      intro u v r s k
      have : u = r ∨ u = s := by simpa using k.subset (List.mem_cons_self (a := u))
      rcases this with rfl | rfl
      · have := (List.perm_cons _).1 k; exact Or.inl ⟨rfl, by simpa using this⟩
      · have := (List.perm_cons _).1 (k.trans (List.Perm.swap _ _ _)); exact Or.inr ⟨rfl, by simpa using this⟩
    rcases hx with rfl | rfl | rfl
    · rcases two ((List.perm_cons _).1 h) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · rfl
      · exact q _ _ _
    · rcases two ((List.perm_cons _).1 (h.trans (List.Perm.swap _ _ _))) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact p _ _ _
      · rw [p, q]
    · rcases two ((List.perm_cons _).1 (h.trans (List.perm_append_comm (l₁ := [a, b]) (l₂ := [x])))) with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · rw [q, p]
      · rw [q, p, q]
  exact ⟨g _ tr_12 tr_23, g _ mi_12 mi_23⟩
/-- pomozno -/
theorem tr_u {a b c x y z : ℝ} (h : Urej a b c x y z) : tresca a b c = x - z := by rw [(sim h.1).1, tr_ur h.2.1 h.2.2]
/-- pomozno -/
theorem mi_nn (a b c : ℝ) : 0 ≤ mises a b c := sqrt_nonneg _
/-- pomozno -/
theorem mi_sq (a b c : ℝ) : mises a b c ^ 2 = 1 / 2 * ((a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2) := sq_sqrt (by positivity)
/-- Kvadrat Tresce je kvadrat von Misesa plus (σ₁ − σ₂)(σ₂ − σ₃).
pomozno -/
theorem tm {a b c x y z : ℝ} (h : Urej a b c x y z) : tresca a b c ^ 2 = mises a b c ^ 2 + (x - y) * (y - z) ∧ 4 * mises a b c ^ 2 = 3 * tresca a b c ^ 2 + (x + z - 2 * y) ^ 2 := by
  rw [tr_u h, (sim h.1).2, mi_sq]; constructor <;> ring
/-- pomozno -/
theorem tr_nn (a b c : ℝ) : 0 ≤ tresca a b c := le_max_of_le_left (abs_nonneg _)
/-- pomozno -/
theorem mi_le (a b c : ℝ) : mises a b c ≤ tresca a b c := by
  obtain ⟨x, y, z, h⟩ := urej_ob a b c
  have := h.2.1; have := h.2.2
  exact abs_le_of_sq_le_sq' (by nlinarith [(tm h).1, mul_nonneg (sub_nonneg.2 h.2.1) (sub_nonneg.2 h.2.2)]) (tr_nn _ _ _) |>.2
/-- pomozno -/
theorem tr_le (a b c : ℝ) : tresca a b c ≤ 2 / √3 * mises a b c := by
  obtain ⟨x, y, z, h⟩ := urej_ob a b c
  have q := sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have p : 0 < √3 := by positivity
  rw [div_mul_eq_mul_div, le_div_iff₀ p]
  refine abs_le_of_sq_le_sq' ?_ (by have := mi_nn a b c; positivity) |>.2
  nlinarith [(tm h).2, sq_nonneg (x + z - 2 * y)]
/-- Največji strig je (σ₁ − σ₃)/2.
pomozno -/
theorem strig {x y z : ℝ} (h : x ≥ y) (k : y ≥ z) : Najstrig x y z ((x - z) / 2) := by
  have e : ∀ n ∈ Norm, ntau2 x y z n = ((x - z) / 2) ^ 2 - ((nsig x y z n - (x + z) / 2) ^ 2 + (x - y) * (y - z) * n.2.1 ^ 2) := by
    rintro ⟨n, m, p⟩ hn
    rw [Norm, Set.mem_ofPred_eq] at hn
    simp only [ntau2, nsig] at hn ⊢
    linear_combination -(x * z) * hn
  constructor
  · refine ⟨(√(1 / 2), 0, √(1 / 2)), ?_, ?_⟩
    · simp only [Norm, Set.mem_ofPred_eq, sq_sqrt (show (0 : ℝ) ≤ 1 / 2 by norm_num)]; norm_num
    · simp only [ntau2, nsig, sq_sqrt (show (0 : ℝ) ≤ 1 / 2 by norm_num)]
      rw [show x ^ 2 * (1 / 2) + y ^ 2 * 0 ^ 2 + z ^ 2 * (1 / 2) - (x * (1 / 2) + y * 0 ^ 2 + z * (1 / 2)) ^ 2 = ((x - z) / 2) ^ 2 by ring, sqrt_sq (by linarith)]
  · rintro _ ⟨n, hn, rfl⟩
    refine (sqrt_le_left (by linarith)).2 ?_
    rw [e n hn]
    nlinarith [sq_nonneg (nsig x y z n - (x + z) / 2), mul_nonneg (mul_nonneg (sub_nonneg.2 h) (sub_nonneg.2 k)) (sq_nonneg n.2.1)]
/-- Največji nateg je σ₁.
pomozno -/
theorem nateg {x y z : ℝ} (h : x ≥ y) (k : y ≥ z) : Najnateg x y z x := by
  refine ⟨⟨(1, 0, 0), by simp [Norm], by simp [nsig]⟩, ?_⟩
  rintro _ ⟨⟨n, m, p⟩, hn, rfl⟩
  rw [Norm, Set.mem_ofPred_eq] at hn
  simp only [nsig] at hn ⊢
  have e : x * (n ^ 2 + m ^ 2 + p ^ 2) = x := by rw [hn, mul_one]
  nlinarith [mul_nonneg (sub_nonneg.2 h) (sq_nonneg m), mul_nonneg (sub_nonneg.2 (k.trans h)) (sq_nonneg p)]
/-- pomozno -/
theorem ud_eq {G n : ℝ} (hG : G ≠ 0) (hn : 1 + n ≠ 0) (a b c : ℝ) : ud G n a b c = ((a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2) / (12 * G) := by
  have u : ∀ E x y z : ℝ, uel E n x y z = (x ^ 2 + y ^ 2 + z ^ 2 - 2 * n * (x * y + y * z + z * x)) / (2 * E) := fun E x y z => by rw [uel]; ring
  rw [ud, u, u, ← sub_div, div_eq_div_iff (mul_ne_zero two_ne_zero (mul_ne_zero (mul_ne_zero two_ne_zero hG) hn)) (mul_ne_zero (by norm_num) hG)]; ring
/-- pomozno -/
theorem gl_iff {sx sy t a b : ℝ} : Glavni sx sy t a b ↔ a = (sx + sy) / 2 + √(((sx - sy) / 2) ^ 2 + t ^ 2) ∧ b = (sx + sy) / 2 - √(((sx - sy) / 2) ^ 2 + t ^ 2) := by
  have q := sq_sqrt (show 0 ≤ ((sx - sy) / 2) ^ 2 + t ^ 2 by positivity)
  have p := sqrt_nonneg (((sx - sy) / 2) ^ 2 + t ^ 2)
  generalize √(((sx - sy) / 2) ^ 2 + t ^ 2) = R at *
  have e : ∀ x, (sx - x) * (sy - x) - t ^ 2 = 0 ↔ x = (sx + sy) / 2 + R ∨ x = (sx + sy) / 2 - R := fun x => by
    rw [show (sx - x) * (sy - x) - t ^ 2 = (x - ((sx + sy) / 2 + R)) * (x - ((sx + sy) / 2 - R)) by linear_combination q, mul_eq_zero, sub_eq_zero, sub_eq_zero]
  constructor
  · rintro ⟨h, k⟩
    have k1 := (k _).1 ((e _).2 (Or.inl rfl)); have k2 := (k _).1 ((e _).2 (Or.inr rfl))
    have k3 := (e _).1 ((k _).2 (Or.inl rfl)); have k4 := (e _).1 ((k _).2 (Or.inr rfl))
    rcases k1 with k1 | k1 <;> rcases k2 with k2 | k2 <;> rcases k3 with k3 | k3 <;> rcases k4 with k4 | k4 <;> constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; exact ⟨by linarith, e⟩
/-- Vsota in zmnožek glavnih napetosti.
pomozno -/
theorem gl_vz {sx sy t a b : ℝ} (h : Glavni sx sy t a b) : a + b = sx + sy ∧ a * b = sx * sy - t ^ 2 := by
  have q := sq_sqrt (show 0 ≤ ((sx - sy) / 2) ^ 2 + t ^ 2 by positivity)
  obtain ⟨rfl, rfl⟩ := gl_iff.1 h
  exact ⟨by ring, by linear_combination -q⟩
/-- pomozno -/
theorem gl_ob (sx sy t : ℝ) : Glavni sx sy t ((sx + sy) / 2 + √(((sx - sy) / 2) ^ 2 + t ^ 2)) ((sx + sy) / 2 - √(((sx - sy) / 2) ^ 2 + t ^ 2)) := gl_iff.2 ⟨rfl, rfl⟩
/-- Upogib in torzija: glavni napetosti imata nasprotna predznaka, ničla je vmes.
pomozno -/
theorem ut_ur {s t a b : ℝ} (h : Glavni s 0 t a b) : a ≥ 0 ∧ 0 ≥ b ∧ Urej a b 0 a 0 b := by
  have ⟨p, q⟩ := gl_vz h
  have := h.1
  have a0 : a ≥ 0 := by by_contra k; nlinarith [sq_nonneg t]
  have b0 : 0 ≥ b := by by_contra k; nlinarith [sq_nonneg t]
  exact ⟨a0, b0, (List.Perm.swap _ _ _).cons a, a0, b0⟩
/-- Upogib in torzija: obe primerjalni napetosti.
pomozno -/
theorem ut {s t a b : ℝ} (h : Glavni s 0 t a b) : mises a b 0 = √(s ^ 2 + 3 * t ^ 2) ∧ tresca a b 0 = √(s ^ 2 + 4 * t ^ 2) := by
  have ⟨p, q⟩ := gl_vz h
  have u := ut_ur h
  constructor
  · rw [mises]; congr 1; linear_combination (a + b + s) * p - 3 * q
  · rw [tr_u u.2.2, ← sqrt_sq (show 0 ≤ a - b by linarith [h.1])]; congr 1; linear_combination (a + b + s) * p - 4 * q

/-! ## Razlaga -/

/-- Korak 1, preizkus: R_e = 240 in varnost 2.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#preveri-dop
besedilo: »Odgovor: $120\,\mathrm{MPa}$.« -/
theorem preveri_dop : dop 240 2 = 120 := by norm_num [dop]
/-- Pogoj trdnosti pove isto kot: dejanski varnostni faktor R_e/σ_pr je vsaj zahtevani.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#pogoj
besedilo: »$\sigma_{\mathrm{pr}} \le \sigma_{\mathrm{dop}}$« -/
theorem pogoj (p Re v : ℝ) (hp : 0 < p) (hv : 0 < v) : p ≤ dop Re v ↔ v ≤ Re / p := by
  rw [dop, le_div_iff₀ hv, le_div_iff₀ hp, mul_comm]
example := pogoj 90 240 2 (by norm_num) (by norm_num)
/-- Enoosni nateg s ≥ 0: vse tri hipoteze dajo s, za s = 90 torej 90.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#preveri-nateg
besedilo: »Odgovor: $90\,\mathrm{MPa}$, saj je to že enoosno stanje.« -/
theorem preveri_nateg (s : ℝ) (h : 0 ≤ s) : (rankine s 0 0 = s ∧ tresca s 0 0 = s ∧ mises s 0 0 = s) ∧ tresca 90 0 0 = 90 ∧ mises 90 0 0 = 90 := by
  have a : ∀ s : ℝ, 0 ≤ s → mises s 0 0 = s := fun s h => by rw [mises, show 1 / 2 * ((s - 0) ^ 2 + (0 - 0) ^ 2 + (0 - s) ^ 2) = s ^ 2 by ring, sqrt_sq h]
  have b : ∀ s : ℝ, 0 ≤ s → tresca s 0 0 = s := fun s h => by rw [tr_ur h le_rfl, sub_zero]
  exact ⟨⟨by rw [rankine, max_self, max_eq_left h], b s h, a s h⟩, b 90 (by norm_num), a 90 (by norm_num)⟩
example := preveri_nateg 90 (by norm_num)
/-- Glavni napetosti a, b v ravnini in ničla iz tretje smeri imajo natanko eno razvrstitev; lega ničle je odvisna od predznakov.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#razvrstitev
besedilo: »$\sigma_1 \ge \sigma_2 \ge \sigma_3$« -/
theorem razvrstitev (a b : ℝ) (h : a ≥ b) : (∃! p : ℝ × ℝ × ℝ, Urej a b 0 p.1 p.2.1 p.2.2) ∧ (Urej a b 0 a b 0 ↔ 0 ≤ b) ∧ (Urej a b 0 a 0 b ↔ b ≤ 0 ∧ 0 ≤ a) ∧ (Urej a b 0 0 a b ↔ a ≤ 0) := by
  obtain ⟨x, y, z, u⟩ := urej_ob a b 0
  refine ⟨⟨(x, y, z), u, ?_⟩, ⟨fun k => k.2.2, fun k => ⟨List.Perm.refl _, h, k⟩⟩, ⟨fun k => ⟨k.2.2, k.2.1⟩, fun k => ⟨(List.Perm.swap _ _ _).cons a, k.2, k.1⟩⟩,
    ⟨fun k => k.2.1, fun k => ⟨List.perm_append_comm (l₁ := [0]) (l₂ := [a, b]), k, h⟩⟩⟩
  rintro ⟨p, q, r⟩ k
  obtain ⟨rfl, rfl, rfl⟩ := urej_en k u; rfl
example := razvrstitev 80 (-20) (by norm_num)
/-- Korak 3, preizkus.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#preveri-vrsta
besedilo: »Odgovor: $80$, $0$ in $-20\,\mathrm{MPa}$.« -/
theorem preveri_vrsta (x y z : ℝ) : Urej 80 (-20) 0 x y z ↔ x = 80 ∧ y = 0 ∧ z = -20 := urej_iff ((razvrstitev 80 (-20) (by norm_num)).2.2.1.2 (by norm_num))
/-- Rankine: enoosna napetost p ≥ 0 z istim največjim nategom po vseh ploskvah je natanko σ₁.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#rankine
besedilo: »$\sigma_{\mathrm{pr}} = \sigma_1$« -/
theorem rankine_pr (x y z p : ℝ) (h : x ≥ y) (k : y ≥ z) (hp : 0 ≤ p) : ((∃ m, Najnateg x y z m ∧ Najnateg p 0 0 m) ↔ p = x) ∧ rankine x y z = x := by
  refine ⟨⟨?_, ?_⟩, by rw [rankine, max_eq_left k, max_eq_left h]⟩
  · rintro ⟨m, a, b⟩; rw [← b.unique (nateg hp le_rfl), a.unique (nateg h k)]
  · rintro rfl; exact ⟨p, nateg h k, nateg hp le_rfl⟩
example := rankine_pr 140 40 0 140 (by norm_num) (by norm_num) (by norm_num)
/-- Čisto zvijanje τ ≥ 0: ravninsko stanje (0, 0, τ) ima glavni napetosti ±τ, z ničlo vmes.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#zvijanje
besedilo: »Pri čistem zvijanju sta glavni napetosti $\sigma_1 = \tau$ in $\sigma_3 = -\tau$.« -/
theorem zvijanje (t a b : ℝ) (ht : 0 ≤ t) : (Glavni 0 0 t a b ↔ a = t ∧ b = -t) ∧ Urej t (-t) 0 t 0 (-t) := by
  refine ⟨?_, (List.Perm.swap _ _ _).cons t, ht, by linarith⟩
  rw [gl_iff, show ((0 - 0 : ℝ) / 2) ^ 2 + t ^ 2 = t ^ 2 by ring, sqrt_sq ht]; norm_num
example := zvijanje 50 50 (-50) (by norm_num)
/-- Napetosti pri zvijanju na ploskvi z normalo pod kotom f na os.
pomozno -/
theorem zvoj (t f : ℝ) : (!![0, t; t, 0].mulVec ![cos f, sin f]) ⬝ᵥ ![cos f, sin f] = t * sin (2 * f) ∧ (!![0, t; t, 0].mulVec ![cos f, sin f]) ⬝ᵥ ![-sin f, cos f] = t * cos (2 * f) := by
  simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  rw [cos_two_mul', sin_two_mul]; constructor <;> ring
/-- pomozno -/
theorem zvoj_max (t : ℝ) (ht : 0 < t) : IsGreatest (range fun f => (!![0, t; t, 0].mulVec ![cos f, sin f]) ⬝ᵥ ![cos f, sin f]) t ∧
    (!![0, t; t, 0].mulVec ![cos (π / 4), sin (π / 4)]) ⬝ᵥ ![cos (π / 4), sin (π / 4)] = t ∧ (!![0, t; t, 0].mulVec ![cos (π / 4), sin (π / 4)]) ⬝ᵥ ![-sin (π / 4), cos (π / 4)] = 0 := by
  have e : 2 * (π / 4) = π / 2 := by ring
  have a := (zvoj t (π / 4)).1
  rw [e, sin_pi_div_two, mul_one] at a
  refine ⟨⟨⟨π / 4, a⟩, ?_⟩, a, by rw [(zvoj _ _).2, e, cos_pi_div_two, mul_zero]⟩
  rintro _ ⟨f, rfl⟩
  simp only [(zvoj t f).1]; nlinarith [sin_le_one (2 * f)]
/-- Na ploskvi z normalo pod 45° deluje največji nateg τ in nič striga.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#zvijanje-45
besedilo: »Največja natezna napetost $\sigma_1 = \tau$ pri čistem zvijanju deluje pravokotno na ploskve pod $45^\circ$« -/
theorem zvijanje_45 (t : ℝ) (ht : 0 < t) : IsGreatest (range fun f => (!![0, t; t, 0].mulVec ![cos f, sin f]) ⬝ᵥ ![cos f, sin f]) t ∧
    (!![0, t; t, 0].mulVec ![cos (π / 4), sin (π / 4)]) ⬝ᵥ ![cos (π / 4), sin (π / 4)] = t := ⟨(zvoj_max t ht).1, (zvoj_max t ht).2.1⟩
example := zvijanje_45 50 (by norm_num)
/-- Največji strig po vseh ploskvah prostorskega stanja; pri nateznem preizkusu (R, 0, 0) je R/2.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#najvecji-strig
besedilo: »$\tau_{\max} = \dfrac{\sigma_1 - \sigma_3}{2}$« -/
theorem najvecji_strig (x y z m R : ℝ) (h : x ≥ y) (k : y ≥ z) (hR : 0 ≤ R) : (Najstrig x y z m ↔ m = (x - z) / 2) ∧ (Najstrig R 0 0 m ↔ m = R / 2) := by
  have a : ∀ {x y z : ℝ}, x ≥ y → y ≥ z → (Najstrig x y z m ↔ m = (x - z) / 2) := fun h k => ⟨fun u => u.unique (strig h k), fun u => u ▸ strig h k⟩
  exact ⟨a h k, by rw [a hR le_rfl, sub_zero]⟩
example := najvecji_strig 80 0 (-20) 50 240 (by norm_num) (by norm_num) (by norm_num)
/-- Tresca: enoosna napetost p ≥ 0 z istim največjim strigom je natanko σ₁ − σ₃.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#tresca
besedilo: »$\sigma_{\mathrm{pr}} = \sigma_1 - \sigma_3$« -/
theorem tresca_pr (x y z p : ℝ) (h : x ≥ y) (k : y ≥ z) (hp : 0 ≤ p) : ((∃ m, Najstrig x y z m ∧ Najstrig p 0 0 m) ↔ p = x - z) ∧ tresca x y z = x - z := by
  refine ⟨⟨?_, ?_⟩, tr_ur h k⟩
  · rintro ⟨m, a, b⟩
    have := a.unique (strig h k); have := b.unique (strig hp le_rfl); linarith
  · rintro rfl; exact ⟨_, strig h k, by have := strig hp le_rfl; rwa [sub_zero] at this⟩
example := tresca_pr 80 0 (-20) 100 (by norm_num) (by norm_num) (by norm_num)
/-- Korak 5, preizkus.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#preveri-tresca
besedilo: »Odgovor: $\sigma_{\mathrm{pr}} = 100\,\mathrm{MPa}$.« -/
theorem preveri_tresca : tresca 80 0 (-20) = 100 := by rw [tr_ur (by norm_num) (by norm_num)]; norm_num
/-- Von Mises: enoosna napetost p ≥ 0 z isto energijo spremembe oblike je natanko koren iz obrazca.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#mises
besedilo: »$$\sigma_{\mathrm{pr}} = \sqrt{\tfrac{1}{2}\left[(\sigma_1 - \sigma_2)^2 + (\sigma_2 - \sigma_3)^2 + (\sigma_3 - \sigma_1)^2\right]}$$« -/
theorem mises_pr (G n x y z p : ℝ) (hG : 0 < G) (hn : -1 < n) (hp : 0 ≤ p) : ud G n p 0 0 = ud G n x y z ↔ p = √(1 / 2 * ((x - y) ^ 2 + (y - z) ^ 2 + (z - x) ^ 2)) := by
  rw [ud_eq hG.ne' (by linarith), ud_eq hG.ne' (by linarith), div_left_inj₀ (by positivity), eq_comm (a := p), sqrt_eq_iff_mul_self_eq (by positivity) hp]
  constructor <;> intro h <;> linarith
example := mises_pr 80000 0.3 80 0 (-20) 90 (by norm_num) (by norm_num) (by norm_num)
/-- Hidrostatično stanje je natanko tisto z ničelno primerjalno napetostjo.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#hidrostaticno
besedilo: »Hidrostatični tlak (vse tri napetosti enake) da $\sigma_{\mathrm{pr}} = 0$« -/
theorem hidrostaticno (x y z p : ℝ) : mises p p p = 0 ∧ (mises x y z = 0 ↔ x = y ∧ y = z) := by
  refine ⟨by simp [mises], ?_⟩
  rw [mises, sqrt_eq_zero (by positivity)]
  constructor
  · intro h
    have a := sq_nonneg (x - y); have b := sq_nonneg (y - z); have c := sq_nonneg (z - x)
    exact ⟨by linarith [pow_eq_zero_iff two_ne_zero |>.1 (show (x - y) ^ 2 = 0 by linarith)], by linarith [pow_eq_zero_iff two_ne_zero |>.1 (show (y - z) ^ 2 = 0 by linarith)]⟩
  · rintro ⟨rfl, rfl⟩; ring
/-- Korak 6, preizkus: enoosni nateg.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#preveri-mises
besedilo: »Odgovor: $\sqrt{\tfrac12 (\sigma^2 + \sigma^2)} = \sigma$,« -/
theorem preveri_mises (s : ℝ) (h : 0 ≤ s) : mises s 0 0 = √(1 / 2 * (s ^ 2 + s ^ 2)) ∧ √(1 / 2 * (s ^ 2 + s ^ 2)) = s :=
  ⟨by rw [mises]; congr 1; ring, by rw [show 1 / 2 * (s ^ 2 + s ^ 2) = s ^ 2 by ring, sqrt_sq h]⟩
example := preveri_mises 90 (by norm_num)
/-- Upogib in torzija: von Mises iz glavnih napetosti stanja (σ, 0, τ).
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#ut-mises
besedilo: »$\sigma_{\mathrm{pr,M}} = \sqrt{\sigma^2 + 3\tau^2}$« -/
theorem ut_mises (s t a b : ℝ) (h : Glavni s 0 t a b) : mises a b 0 = √(s ^ 2 + 3 * t ^ 2) := (ut h).1
example := ut_mises 60 40 _ _ (gl_ob _ _ _)
/-- Upogib in torzija: Tresca iz glavnih napetosti stanja (σ, 0, τ).
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#ut-tresca
besedilo: »$\sigma_{\mathrm{pr,T}} = \sqrt{\sigma^2 + 4\tau^2}$« -/
theorem ut_tresca (s t a b : ℝ) (h : Glavni s 0 t a b) : tresca a b 0 = √(s ^ 2 + 4 * t ^ 2) := (ut h).2
example := ut_tresca 60 40 _ _ (gl_ob _ _ _)
/-- pomozno -/
theorem strig_t {t : ℝ} (ht : 0 ≤ t) : tresca t 0 (-t) = 2 * t ∧ mises t 0 (-t) = √3 * t := by
  refine ⟨by rw [tr_ur ht (by linarith)]; ring, ?_⟩
  rw [mises, show 1 / 2 * ((t - 0) ^ 2 + (0 - -t) ^ 2 + (-t - t) ^ 2) = 3 * t ^ 2 by ring, sqrt_mul (by norm_num), sqrt_sq ht]
/-- pomozno -/
theorem raz : |2 / √3 - 1.155| < 0.0005 ∧ 2 / √3 = √(4 / 3) := by
  have ⟨a, b⟩ := s3
  constructor
  · have p : 0 < √3 := by linarith
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> linarith
  · rw [sqrt_div (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, sqrt_sq (by norm_num)]
/-- Čisti strig τ > 0: vrednosti, razmerje in to, da je razmerje v nobenem stanju ni večje.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#cisti-strig
besedilo: »Tresca da $2\tau$, von Mises $\sqrt{3}\,\tau \approx 1{,}73\,\tau$. Tresca je strožja, za $\dfrac{2}{\sqrt3} \approx 1{,}155$, torej za $15{,}5\,\%$. To je največja razlika med hipotezama v katerem koli stanju.« -/
theorem cisti_strig (t a b c : ℝ) (ht : 0 < t) : tresca t 0 (-t) = 2 * t ∧ mises t 0 (-t) = √3 * t ∧ |√3 - 1.73| < 0.005 ∧ tresca t 0 (-t) / mises t 0 (-t) = 2 / √3 ∧ |2 / √3 - 1.155| < 0.0005 ∧
    tresca a b c ≤ 2 / √3 * mises a b c := by
  have ⟨p, q⟩ := strig_t ht.le
  have := s3
  exact ⟨p, q, by rw [abs_lt]; constructor <;> linarith, by rw [p, q]; field_simp, raz.1, tr_le a b c⟩
example := cisti_strig 50 80 0 (-20) (by norm_num)
/-- Tabela: nateg.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#tabela-nateg
besedilo: »| nateg $\sigma$ | $\sigma$ | $\sigma$ |« -/
theorem tabela_nateg (s : ℝ) (h : 0 ≤ s) : tresca s 0 0 = s ∧ mises s 0 0 = s := (preveri_nateg s h).1.2
example := tabela_nateg 90 (by norm_num)
/-- Tabela: dvoosno stanje z enakima napetostma.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#tabela-dvoosno
besedilo: »| dvoosno $\sigma,\ \sigma$ | $\sigma$ | $\sigma$ |« -/
theorem tabela_dvoosno (s : ℝ) (h : 0 ≤ s) : tresca s s 0 = s ∧ mises s s 0 = s :=
  ⟨by rw [tr_ur le_rfl h, sub_zero], by rw [mises, show 1 / 2 * ((s - s) ^ 2 + (s - 0) ^ 2 + (0 - s) ^ 2) = s ^ 2 by ring, sqrt_sq h]⟩
example := tabela_dvoosno 90 (by norm_num)
/-- pomozno -/
theorem dvo {s : ℝ} (h : 0 ≤ s) : tresca s (s / 2) 0 = s ∧ mises s (s / 2) 0 = √3 / 2 * s := by
  refine ⟨by rw [tr_ur (by linarith) (by linarith), sub_zero], ?_⟩
  rw [mises, show 1 / 2 * ((s - s / 2) ^ 2 + (s / 2 - 0) ^ 2 + (0 - s) ^ 2) = 3 * (s / 2) ^ 2 by ring, sqrt_mul (by norm_num), sqrt_sq (by linarith)]; ring
/-- Tabela: dvoosno stanje σ, σ/2.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#tabela-pol
besedilo: »| dvoosno $\sigma,\ \sigma/2$ | $\sigma$ | $0{,}866\,\sigma$ |« -/
theorem tabela_pol (s : ℝ) (h : 0 ≤ s) : tresca s (s / 2) 0 = s ∧ mises s (s / 2) 0 = √3 / 2 * s ∧ |√3 / 2 - 0.866| < 0.0005 := by
  have := s3
  exact ⟨(dvo h).1, (dvo h).2, by rw [abs_lt]; constructor <;> linarith⟩
example := tabela_pol 45 (by norm_num)
/-- Tabela: strig.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#tabela-strig
besedilo: »| strig $\tau$ ($\tau,\ 0,\ -\tau$) | $2\tau$ | $1{,}73\,\tau$ |« -/
theorem tabela_strig (t : ℝ) (h : 0 ≤ t) : tresca t 0 (-t) = 2 * t ∧ mises t 0 (-t) = √3 * t ∧ |√3 - 1.73| < 0.005 := by
  have := s3
  exact ⟨(strig_t h).1, (strig_t h).2, by rw [abs_lt]; constructor <;> linarith⟩
example := tabela_strig 50 (by norm_num)
/-- Tresca je na varni strani: kar dovoli Tresca, dovoli tudi von Mises.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#varna-stran
besedilo: »Tresca je vedno enaka ali večja od von Misesa, zato je na varni strani« -/
theorem varna_stran (a b c d : ℝ) : mises a b c ≤ tresca a b c ∧ (tresca a b c ≤ d → mises a b c ≤ d) := ⟨mi_le a b c, fun h => (mi_le a b c).trans h⟩
example := (varna_stran 80 0 (-20) 100).2 preveri_tresca.le

/-! ## Primer 1 -/

/-- 1. Von Mises iz glavnih napetosti stanja σ = 60, τ = 40.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p1-mises
besedilo: »Von Mises: $\sigma_{\mathrm{pr,M}} = \sqrt{60^2 + 3 \cdot 40^2} \approx 91{,}65\,\mathrm{MPa}$.« -/
theorem p1_mises (a b : ℝ) (h : Glavni 60 0 40 a b) : mises a b 0 = √(60 ^ 2 + 3 * 40 ^ 2) ∧ |mises a b 0 - 91.65| < 0.005 := by
  rw [(ut h).1]; exact ⟨rfl, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
example := p1_mises _ _ (gl_ob _ _ _)
/-- 2. Tresca.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p1-tresca
besedilo: »Tresca: $\sigma_{\mathrm{pr,T}} = \sqrt{60^2 + 4 \cdot 40^2} = 100\,\mathrm{MPa}$.« -/
theorem p1_tresca (a b : ℝ) (h : Glavni 60 0 40 a b) : tresca a b 0 = √(60 ^ 2 + 4 * 40 ^ 2) ∧ tresca a b 0 = 100 := by
  rw [(ut h).2, show (60 ^ 2 + 4 * 40 ^ 2 : ℝ) = 100 ^ 2 by norm_num, sqrt_sq (by norm_num)]; exact ⟨rfl, rfl⟩
example := p1_tresca _ _ (gl_ob _ _ _)
/-- 3. in 4. Obe vrednosti sta pod 120.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p1-odgovor
besedilo: »Odgovor: $\sigma_{\mathrm{pr,M}} \approx 91{,}7\,\mathrm{MPa}$, $\sigma_{\mathrm{pr,T}} = 100\,\mathrm{MPa}$; gred zdrži po obeh hipotezah.« -/
theorem p1_odgovor (a b : ℝ) (h : Glavni 60 0 40 a b) : |mises a b 0 - 91.7| < 0.05 ∧ tresca a b 0 = 100 ∧ mises a b 0 ≤ 120 ∧ tresca a b 0 ≤ 120 := by
  have m : |mises a b 0 - 91.7| < 0.05 := by rw [(ut h).1]; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k := m
  rw [abs_lt] at k; rw [(p1_tresca a b h).2]
  exact ⟨m, rfl, by linarith, by norm_num⟩
example := p1_odgovor _ _ (gl_ob _ _ _)

/-! ## Primer 2 -/

/-- Varnostni faktor ν = R_e/σ_pr je natanko večkratnik obremenitve, pri katerem primerjalna napetost doseže R_e (po Tresci in po von Misesu).
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#varnost
besedilo: »$\sigma_{\mathrm{pr,T}} = \sigma_1 - \sigma_3$, $\quad \sigma_{\mathrm{pr,M}} = \sqrt{\tfrac{1}{2}\left[(\sigma_1 - \sigma_2)^2 + (\sigma_2 - \sigma_3)^2 + (\sigma_3 - \sigma_1)^2\right]}$, $\quad \nu = \dfrac{R_e}{\sigma_{\mathrm{pr}}}$« -/
theorem varnost (x y z v Re : ℝ) (h : x ≥ y) (k : y ≥ z) (hz : z < x) (hv : 0 ≤ v) : tresca x y z = x - z ∧ mises x y z = √(1 / 2 * ((x - y) ^ 2 + (y - z) ^ 2 + (z - x) ^ 2)) ∧
    (tresca (v * x) (v * y) (v * z) = Re ↔ v = Re / tresca x y z) ∧ (mises (v * x) (v * y) (v * z) = Re ↔ v = Re / mises x y z) := by
  have m : 0 < mises x y z := sqrt_pos.2 (by nlinarith [sq_nonneg (x - y), sq_nonneg (y - z), mul_pos (sub_pos.2 hz) (sub_pos.2 hz)])
  refine ⟨tr_ur h k, rfl, ?_, ?_⟩
  · rw [tr_ur (mul_le_mul_of_nonneg_left h hv) (mul_le_mul_of_nonneg_left k hv), tr_ur h k, eq_div_iff (by linarith)]; constructor <;> intro e <;> linarith
  · rw [show mises (v * x) (v * y) (v * z) = v * mises x y z by
      rw [mises, mises, ← sqrt_sq hv, ← sqrt_mul (sq_nonneg _), sqrt_sq hv]; congr 1; ring, eq_div_iff m.ne']
example := varnost 45 22.5 0 6 300 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem p2 : tresca 45 22.5 0 = 45 ∧ mises 45 22.5 0 = √1518.75 := ⟨by rw [tr_ur (by norm_num) (by norm_num), sub_zero], by rw [mises]; norm_num⟩
/-- pomozno -/
theorem p2m : 38.97 < mises 45 22.5 0 ∧ mises 45 22.5 0 < 38.972 := by
  rw [p2.2]; exact ⟨lt_sqrt_of_sq_lt (by norm_num), (sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- 1. Razvrstitev.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p2-vrsta
besedilo: »Razvrstitev: $\sigma_1 = 45$, $\sigma_2 = 22{,}5$, $\sigma_3 = 0\,\mathrm{MPa}$. Ničla je tu najmanjša, zato je $\sigma_3$.« -/
theorem p2_vrsta (x y z : ℝ) : (Urej 45 22.5 0 x y z ↔ x = 45 ∧ y = 22.5 ∧ z = 0) ∧ min 45 (min 22.5 0) = (0 : ℝ) := ⟨urej_iff ⟨List.Perm.refl _, by norm_num, by norm_num⟩, by norm_num⟩
/-- 2. Tresca; razlika napetosti v ravnini je premajhna.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p2-tresca
besedilo: »Tresca: $\sigma_{\mathrm{pr,T}} = 45 - 0 = 45\,\mathrm{MPa}$. Razlika $45 - 22{,}5$ bi bila napačna, ker izpusti tretjo smer.« -/
theorem p2_tresca : tresca 45 22.5 0 = 45 - 0 ∧ tresca 45 22.5 0 = 45 ∧ (45 - 22.5 : ℝ) ≠ tresca 45 22.5 0 := by rw [p2.1]; norm_num
/-- 3. Von Mises.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p2-mises
besedilo: »Von Mises: $\sigma_{\mathrm{pr,M}} = \sqrt{\tfrac{1}{2}\left[22{,}5^2 + 22{,}5^2 + 45^2\right]} \approx 38{,}97\,\mathrm{MPa}$.« -/
theorem p2_mises : mises 45 22.5 0 = √(1 / 2 * (22.5 ^ 2 + 22.5 ^ 2 + 45 ^ 2)) ∧ |mises 45 22.5 0 - 38.97| < 0.005 := by
  have ⟨a, b⟩ := p2m
  exact ⟨by rw [mises]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩
/-- 4. Varnost po Tresci.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p2-varnost-t
besedilo: »Varnost po Tresci: $\nu_{\mathrm{T}} = \dfrac{300}{45} \approx 6{,}67$.« -/
theorem p2_varnost_t : 300 / tresca 45 22.5 0 = 300 / 45 ∧ |300 / tresca 45 22.5 0 - 6.67| < 0.005 := by rw [p2.1]; norm_num [abs_lt]
/-- 5. Varnost po von Misesu.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p2-varnost-m
besedilo: »Varnost po von Misesu: $\nu_{\mathrm{M}} = \dfrac{300}{38{,}97} \approx 7{,}70$.« -/
theorem p2_varnost_m : |300 / mises 45 22.5 0 - 7.70| < 0.005 ∧ |300 / 38.97 - (7.70 : ℝ)| < 0.005 := by
  have ⟨a, b⟩ := p2m
  have p : 0 < mises 45 22.5 0 := by linarith
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> linarith
/-- 6. Odgovor; z razliko σ₁ − σ₂ bi bila varnost dvakrat prevelika.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p2-odgovor
besedilo: »Odgovor: $\nu_{\mathrm{T}} \approx 6{,}7$ in $\nu_{\mathrm{M}} \approx 7{,}7$. Sifon je z veliko rezervo varen. Kdor bi pri Tresci vzel $\sigma_1 - \sigma_2$, bi dobil dvakrat preveliko varnost.« -/
theorem p2_odgovor : |300 / tresca 45 22.5 0 - 6.7| < 0.05 ∧ |300 / mises 45 22.5 0 - 7.7| < 0.05 ∧ 300 / (45 - 22.5) = 2 * (300 / tresca 45 22.5 0) := by
  have h := p2_varnost_m.1
  rw [abs_lt] at h
  refine ⟨by rw [p2.1]; norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith, by rw [p2.1]; norm_num⟩

/-! ## Gred: odpornostna momenta -/

/-- Polarni vztrajnostni moment kroga s premerom d: integral ρ² po kolobarjih 2πρ dρ. -/
noncomputable def Ip (d : ℝ) : ℝ := ∫ r in (0 : ℝ)..d / 2, 2 * π * r * r ^ 2
/-- Polarni odpornostni moment. -/
noncomputable def Wp (d : ℝ) : ℝ := Ip d / (d / 2)
/-- Upogibni odpornostni moment; zaradi simetrije je I = I_p/2. -/
noncomputable def W (d : ℝ) : ℝ := Ip d / 2 / (d / 2)
/-- Von Misesova primerjalna napetost gredi pri upogibnem momentu M in torzijskem T (σ = M/W, τ = T/W_p). -/
noncomputable def grM (M T d : ℝ) : ℝ := √((M / W d) ^ 2 + 3 * (T / Wp d) ^ 2)
/-- Trescova primerjalna napetost gredi. -/
noncomputable def grT (M T d : ℝ) : ℝ := √((M / W d) ^ 2 + 4 * (T / Wp d) ^ 2)
/-- pomozno -/
theorem w_eq {d : ℝ} (h : 0 < d) : W d = π * d ^ 3 / 32 ∧ Wp d = π * d ^ 3 / 16 := by
  have e : Ip d = π * d ^ 4 / 32 := by
    rw [Ip, show (fun r : ℝ => 2 * π * r * r ^ 2) = fun r => 2 * π * r ^ 3 by funext r; ring, intervalIntegral.integral_const_mul, integral_pow]; push_cast; ring
  rw [W, Wp, e]; constructor <;> field_simp <;> norm_num
/-- pomozno -/
theorem w_poz {d : ℝ} (h : 0 < d) : 0 < W d ∧ Wp d = 2 * W d := by
  have := pi_pos
  rw [(w_eq h).1, (w_eq h).2]; exact ⟨by positivity, by ring⟩
/-- grM in grT sta primerjalni napetosti stanja (M/W, 0, T/W_p).
pomozno -/
theorem gred {M T d a b : ℝ} (h : Glavni (M / W d) 0 (T / Wp d) a b) : mises a b 0 = grM M T d ∧ tresca a b 0 = grT M T d := ut h
/-- pomozno -/
theorem gr_k {M T d : ℝ} (h : 0 < d) : grM M T d = √(M ^ 2 + 0.75 * T ^ 2) / W d ∧ grT M T d = √(M ^ 2 + T ^ 2) / W d := by
  have ⟨p, q⟩ := w_poz h
  have e : ∀ X : ℝ, 0 ≤ X → √X / W d = √(X / W d ^ 2) := fun X h => by rw [sqrt_div h, sqrt_sq p.le]
  constructor
  · rw [e _ (by positivity), grM, q]; congr 1; field_simp; ring
  · rw [e _ (by positivity), grT, q]; congr 1; field_simp; ring
/-- pomozno -/
theorem pi6 : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem koren3 {c d : ℝ} (hc : 0 ≤ c) (hd : 0 ≤ d) : (c ^ (3 : ℝ)⁻¹ ≤ d ↔ c ≤ d ^ 3) ∧ (d < c ^ (3 : ℝ)⁻¹ ↔ d ^ 3 < c) := by
  have a := rpow_inv_le_iff_of_pos hc hd (show (0 : ℝ) < 3 by norm_num)
  rw [show d ^ (3 : ℝ) = d ^ 3 by exact_mod_cast rpow_natCast d 3] at a
  exact ⟨a, by rw [← not_le, a, not_le]⟩

/-! ## Primer 3 -/

/-- Obrazca za odpornostna momenta iz integrala; pogoj z grM je von Misesov pogoj za glavni napetosti stanja v vlaknu.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p3-obrazci
besedilo: »$\sigma = \dfrac{M}{W}$, $W = \dfrac{\pi d^3}{32}$; $\quad \tau = \dfrac{T}{W_p}$, $W_p = \dfrac{\pi d^3}{16}$; $\quad \sqrt{\sigma^2 + 3\tau^2} \le \sigma_{\mathrm{dop}}$« -/
theorem p3_obrazci (M T d a b s : ℝ) (hd : 0 < d) (h : Glavni (M / W d) 0 (T / Wp d) a b) : W d = π * d ^ 3 / 32 ∧ Wp d = π * d ^ 3 / 16 ∧
    (mises a b 0 ≤ s ↔ √((M / W d) ^ 2 + 3 * (T / Wp d) ^ 2) ≤ s) := ⟨(w_eq hd).1, (w_eq hd).2, by rw [(ut h).1]⟩
example := p3_obrazci 5000 1000 10 _ _ 150 (by norm_num) (gl_ob _ _ _)
/-- 1. Dopustna napetost.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p3-dop
besedilo: »Dopustna napetost: $\sigma_{\mathrm{dop}} = \dfrac{300}{2} = 150\,\mathrm{MPa}$.« -/
theorem p3_dop : dop 300 2 = 300 / 2 ∧ dop 300 2 = 150 := by norm_num [dop]
/-- pomozno -/
theorem w10 : W 10 = 125 / 4 * π ∧ Wp 10 = 125 / 2 * π := by
  rw [(w_eq (by norm_num)).1, (w_eq (by norm_num)).2]; constructor <;> ring
/-- 2. Odpornostna momenta.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p3-momenta
besedilo: »Odpornostna momenta: $W \approx 98{,}17\,\mathrm{mm^3}$ in $W_p \approx 196{,}35\,\mathrm{mm^3}$ (polarni je dvakrat večji).« -/
theorem p3_momenta : |W 10 - 98.17| < 0.005 ∧ |Wp 10 - 196.35| < 0.005 ∧ Wp 10 = 2 * W 10 := by
  have ⟨a, b⟩ := pi6
  rw [w10.1, w10.2, abs_lt, abs_lt]
  exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, by ring⟩
/-- pomozno -/
theorem s10 : 50.9295 < 5000 / W 10 ∧ 5000 / W 10 < 50.9297 := by
  have ⟨a, b⟩ := pi6
  rw [w10.1, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]; constructor <;> linarith
/-- 3. Upogibna napetost.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p3-upogib
besedilo: »Upogibna napetost: $\sigma = \dfrac{5000}{98{,}17} \approx 50{,}93\,\mathrm{MPa}$.« -/
theorem p3_upogib : |5000 / W 10 - 50.93| < 0.005 ∧ |5000 / 98.17 - (50.93 : ℝ)| < 0.005 := by
  have ⟨a, b⟩ := s10
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by norm_num [abs_lt]⟩
/-- Pogoj √(σ² + kτ²) ≤ D, razrešen po τ ≥ 0.
pomozno -/
theorem razresi {s D k t : ℝ} (hD : 0 ≤ D) (hs : s ^ 2 ≤ D ^ 2) (hk : 0 < k) (ht : 0 ≤ t) : √(s ^ 2 + k * t ^ 2) ≤ D ↔ t ≤ √((D ^ 2 - s ^ 2) / k) := by
  rw [sqrt_le_left hD, le_sqrt ht (div_nonneg (by linarith) hk.le), le_div_iff₀ hk]
  constructor <;> intro h <;> linarith
/-- pomozno -/
theorem mnozica {D k W' : ℝ} {s : ℝ} (hD : 0 ≤ D) (hs : s ^ 2 ≤ D ^ 2) (hk : 0 < k) (hW : 0 < W') :
    {T | 0 ≤ T ∧ √(s ^ 2 + k * (T / W') ^ 2) ≤ D} = Icc 0 (√((D ^ 2 - s ^ 2) / k) * W') := by
  ext T
  rw [Set.mem_ofPred_eq, mem_Icc]
  exact and_congr_right fun h => by rw [razresi hD hs hk (div_nonneg h hW.le), div_le_iff₀ hW]
/-- pomozno -/
theorem s10k : 2593.81 < (5000 / W 10) ^ 2 ∧ (5000 / W 10) ^ 2 < 2593.835 := by
  have ⟨a, b⟩ := s10; constructor <;> nlinarith
/-- pomozno -/
theorem t10 : (81.4578 < √((150 ^ 2 - (5000 / W 10) ^ 2) / 3) ∧ √((150 ^ 2 - (5000 / W 10) ^ 2) / 3) < 81.4581) ∧
    70.544 < √((150 ^ 2 - (5000 / W 10) ^ 2) / 4) ∧ √((150 ^ 2 - (5000 / W 10) ^ 2) / 4) < 70.545 := by
  have ⟨a, b⟩ := s10k
  refine ⟨⟨lt_sqrt_of_sq_lt ?_, (sqrt_lt' (by norm_num)).2 ?_⟩, lt_sqrt_of_sq_lt ?_, (sqrt_lt' (by norm_num)).2 ?_⟩ <;> linarith
/-- pomozno -/
theorem wp10 : 196.3494 < Wp 10 ∧ Wp 10 < 196.3497 := by
  have ⟨a, b⟩ := pi6; rw [w10.2]; constructor <;> linarith
/-- 4. Največja strižna napetost po von Misesu; brez upogiba bi bila večja.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p3-tau
besedilo: »Iz pogoja izrazimo $\tau$: $\tau_{\max} = \sqrt{\dfrac{150^2 - 50{,}93^2}{3}} \approx 81{,}46\,\mathrm{MPa}$. Upogib že porabi del dopustne napetosti, za torzijo ostane le preostali del.« -/
theorem p3_tau : {t | 0 ≤ t ∧ √((5000 / W 10) ^ 2 + 3 * t ^ 2) ≤ 150} = Icc 0 √((150 ^ 2 - (5000 / W 10) ^ 2) / 3) ∧ |√((150 ^ 2 - (5000 / W 10) ^ 2) / 3) - 81.46| < 0.005 ∧
    √((150 ^ 2 - (5000 / W 10) ^ 2) / 3) < √((150 ^ 2 - 0 ^ 2) / 3) := by
  have ⟨a, b⟩ := s10k
  have ⟨⟨c, d⟩, _⟩ := t10
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, sqrt_lt_sqrt (by linarith) (by linarith)⟩
  have := mnozica (D := 150) (k := 3) (W' := 1) (s := 5000 / W 10) (by norm_num) (by linarith) (by norm_num) one_pos
  simpa using this
/-- 5. Največji torzijski moment po von Misesu (N mm in N m).
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p3-navor
besedilo: »Navor: $T = 81{,}46 \cdot 196{,}35 \approx 15994\,\mathrm{N\,mm}$, torej $T \approx 16{,}0\,\mathrm{N\,m}$.« -/
theorem p3_navor : ∃ Tm, {T | 0 ≤ T ∧ grM 5000 T 10 ≤ dop 300 2} = Icc 0 Tm ∧ |Tm - 15994| < 0.5 ∧ |Tm / 1000 - 16.0| < 0.05 := by
  have ⟨a, b⟩ := s10k
  have ⟨⟨c, d⟩, _⟩ := t10
  have ⟨e, f⟩ := wp10
  have l : 15993.9 < √((150 ^ 2 - (5000 / W 10) ^ 2) / 3) * Wp 10 := lt_trans (by norm_num) (mul_lt_mul'' c e (by norm_num) (by norm_num))
  have u : √((150 ^ 2 - (5000 / W 10) ^ 2) / 3) * Wp 10 < 15994.4 := lt_trans (mul_lt_mul'' d f (sqrt_nonneg _) (by linarith)) (by norm_num)
  refine ⟨_, by rw [p3_dop.2]; exact mnozica (by norm_num) (by linarith) (by norm_num) (by linarith), ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Isto po Tresci; dovoli manj kot von Mises (15994).
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#p3-tresca
besedilo: »$\tau_{\max} = \sqrt{\dfrac{150^2 - 50{,}93^2}{4}} \approx 70{,}54\,\mathrm{MPa}$, nato $T = 70{,}54 \cdot 196{,}35 \approx 13850\,\mathrm{N\,mm} \approx 13{,}9\,\mathrm{N\,m}$. Tresca dopusti manj, ker je strožja.« -/
theorem p3_tresca : |√((150 ^ 2 - (5000 / W 10) ^ 2) / 4) - 70.54| < 0.005 ∧ ∃ Tm, {T | 0 ≤ T ∧ grT 5000 T 10 ≤ dop 300 2} = Icc 0 Tm ∧ |Tm - 13850| < 5 ∧ |Tm / 1000 - 13.9| < 0.05 ∧
    |70.54 * 196.35 - (13850 : ℝ)| < 1 ∧ Tm < √((150 ^ 2 - (5000 / W 10) ^ 2) / 3) * Wp 10 := by
  have ⟨a, b⟩ := s10k
  have ⟨⟨c, d⟩, g, h⟩ := t10
  have ⟨e, f⟩ := wp10
  have l : 13851 < √((150 ^ 2 - (5000 / W 10) ^ 2) / 4) * Wp 10 := lt_trans (by norm_num) (mul_lt_mul'' g e (by norm_num) (by norm_num))
  have u : √((150 ^ 2 - (5000 / W 10) ^ 2) / 4) * Wp 10 < 13852 := by nlinarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, _, by rw [p3_dop.2]; exact mnozica (by norm_num) (by linarith) (by norm_num) (by linarith), ?_, ?_, by norm_num [abs_lt], by nlinarith⟩ <;>
    rw [abs_lt] <;> constructor <;> linarith

/-! ## Pogoste napake in povzetek -/

/-- Obe napetosti v ravnini pozitivni: Tresca je večja napetost, ne razlika; pri sifonu 45, ne 22,5.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#napaka-nicla
besedilo: »Ko sta obe glavni napetosti v ravnini pozitivni, je najmanjša $\sigma_3 = 0$. Kdor vzame $\sigma' - \sigma''$, upošteva le strig v ravnini, ne največjega, ki deluje na ploskvah zunaj nje. Pri sifonu bi to dalo $22{,}5$ namesto $45\,\mathrm{MPa}$.« -/
theorem napaka_nicla (a b : ℝ) (h : a ≥ b) (hb : 0 < b) : Urej a b 0 a b 0 ∧ tresca a b 0 = a ∧ a - b < tresca a b 0 ∧ tresca 45 22.5 0 = 45 ∧ (45 - 22.5 : ℝ) = 22.5 := by
  rw [tr_ur h hb.le, p2.1]; exact ⟨⟨List.Perm.refl _, h, hb.le⟩, by ring, by linarith, rfl, by norm_num⟩
example := napaka_nicla 45 22.5 (by norm_num) (by norm_num)
/-- Dopustna napetost v pogoju je R_e/ν: pogoj pomeni νσ_pr ≤ R_e.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#pogoj-izpit
besedilo: »pogoj trdnosti $\sigma_{\mathrm{pr}} \le \sigma_{\mathrm{dop}} = \dfrac{R_e}{\nu}$;« -/
theorem pogoj_izpit (p Re v : ℝ) (hv : 0 < v) : p ≤ dop Re v ↔ v * p ≤ Re := by rw [dop, le_div_iff₀ hv, mul_comm]
example := pogoj_izpit 90 240 2 (by norm_num)
/-- Tresca je vedno vsaj von Mises in največ 2/√3-krat (15,5 %) večja; toliko pri čistem strigu.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#povzetek-razmerje
besedilo: »Tresca $\ge$ von Mises, največ za $15{,}5\,\%$ (čisti strig).« -/
theorem povzetek_razmerje (a b c t : ℝ) (ht : 0 < t) : mises a b c ≤ tresca a b c ∧ tresca a b c ≤ 2 / √3 * mises a b c ∧ |(2 / √3 - 1) * 100 - 15.5| < 0.05 ∧
    tresca t 0 (-t) = 2 / √3 * mises t 0 (-t) := by
  have h := raz.1
  rw [abs_lt] at h
  refine ⟨mi_le _ _ _, tr_le _ _ _, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [(strig_t ht.le).1, (strig_t ht.le).2]; field_simp
example := povzetek_razmerje 80 0 (-20) 50 (by norm_num)
/-- Tresca je med von Misesom in 2/√3-kratnikom von Misesa (15,5 % več); največje razmerje je natanko tedaj, ko je srednja napetost na sredini med drugima, torej čisti strig plus enakomerno stanje.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#izpit-razmerje
besedilo: »Tresca $\ge$ von Mises, največja razlika $15{,}5\,\%$ pri čistem strigu« -/
theorem izpit_razmerje (x y z : ℝ) (h : x ≥ y) (k : y ≥ z) : mises x y z ≤ tresca x y z ∧ tresca x y z ≤ 2 / √3 * mises x y z ∧ |(2 / √3 - 1) * 100 - 15.5| < 0.05 ∧
    (tresca x y z = 2 / √3 * mises x y z ↔ ∃ p t, 0 ≤ t ∧ x = p + t ∧ y = p + 0 ∧ z = p + -t) := by
  have q := sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have p3 : 0 < √3 := by positivity
  refine ⟨mi_le _ _ _, tr_le _ _ _, (povzetek_razmerje 0 0 0 1 one_pos).2.2.1, ⟨fun e => ?_, ?_⟩⟩
  · have m := (tm ⟨List.Perm.refl _, h, k⟩).2
    rw [e, mul_pow, div_pow, q] at m
    have : x + z - 2 * y = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
    exact ⟨y, x - y, by linarith, by ring, by ring, by linarith⟩
  · rintro ⟨p, t, ht, rfl, rfl, rfl⟩
    have a := (strig_t ht).1; have b := (strig_t ht).2
    rw [tr_ur h k, show mises (p + t) (p + 0) (p + -t) = mises t 0 (-t) by rw [mises, mises]; congr 1; ring, b]
    field_simp; ring
example := izpit_razmerje 50 0 (-50) (by norm_num) (by norm_num)

/-! ## Naloga 1 -/

/-- pomozno -/
theorem kl : (210713.07 < √(120000 ^ 2 + 0.75 * 200000 ^ 2) ∧ √(120000 ^ 2 + 0.75 * 200000 ^ 2) < 210713.08) ∧ 233238.07 < √(120000 ^ 2 + 200000 ^ 2) ∧ √(120000 ^ 2 + 200000 ^ 2) < 233238.08 :=
  ⟨⟨lt_sqrt_of_sq_lt (by norm_num), (sqrt_lt' (by norm_num)).2 (by norm_num)⟩, lt_sqrt_of_sq_lt (by norm_num), (sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- 1. Dopustna napetost in momenta v N mm.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-dop
besedilo: »Dopustna napetost: $\sigma_{\mathrm{dop}} = \dfrac{360}{2{,}4} = 150\,\mathrm{MPa}$. Momenta: $M = 120000\,\mathrm{N\,mm}$, $T = 200000\,\mathrm{N\,mm}$.« -/
theorem n1_dop : dop 360 2.4 = 360 / 2.4 ∧ dop 360 2.4 = 150 ∧ (120 * 1000 : ℝ) = 120000 ∧ (200 * 1000 : ℝ) = 200000 := by norm_num [dop]
/-- 2. Primerjalni napetosti gredi kot ulomka z istim W.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-stevca
besedilo: »Za krožni prerez je $W_p = 2W$, zato $\sigma = \dfrac{M}{W}$ in $\tau = \dfrac{T}{2W}$. Von Mises: $\sigma_{\mathrm{pr,M}} = \sqrt{\dfrac{M^2}{W^2} + 3\,\dfrac{T^2}{4W^2}} = \dfrac{\sqrt{M^2 + 0{,}75\,T^2}}{W}$. Tresca: $\sigma_{\mathrm{pr,T}} = \dfrac{\sqrt{M^2 + T^2}}{W}$.« -/
theorem n1_stevca (M T d a b : ℝ) (hd : 0 < d) (h : Glavni (M / W d) 0 (T / Wp d) a b) : Wp d = 2 * W d ∧ T / Wp d = T / (2 * W d) ∧
    mises a b 0 = √(M ^ 2 / W d ^ 2 + 3 * (T ^ 2 / (4 * W d ^ 2))) ∧ mises a b 0 = √(M ^ 2 + 0.75 * T ^ 2) / W d ∧ tresca a b 0 = √(M ^ 2 + T ^ 2) / W d := by
  have p := w_poz hd
  refine ⟨p.2, by rw [p.2], ?_, by rw [(gred h).1, (gr_k hd).1], by rw [(gred h).2, (gr_k hd).2]⟩
  rw [(ut h).1, p.2]; congr 1; field_simp; ring
example := n1_stevca 120000 200000 25 _ _ (by norm_num) (gl_ob _ _ _)
/-- 3. Števec po von Misesu.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-stevec-m
besedilo: »Števec po von Misesu: $\sqrt{120000^2 + 0{,}75 \cdot 200000^2} \approx 210713\,\mathrm{N\,mm}$.« -/
theorem n1_stevec_m : |√(120000 ^ 2 + 0.75 * 200000 ^ 2) - 210713| < 0.5 := by have ⟨⟨a, b⟩, _⟩ := kl; rw [abs_lt]; constructor <;> linarith
/-- 4. Števec po Tresci.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-stevec-t
besedilo: »Števec po Tresci: $\sqrt{120000^2 + 200000^2} \approx 233238\,\mathrm{N\,mm}$.« -/
theorem n1_stevec_t : |√(120000 ^ 2 + 200000 ^ 2) - 233238| < 0.5 := by have ⟨_, a, b⟩ := kl; rw [abs_lt]; constructor <;> linarith
/-- Pogoj K/W ≤ 150 je spodnja meja za W in za premer.
pomozno -/
theorem premer {K d : ℝ} (hK : 0 ≤ K) (hd : 0 < d) : (K / W d ≤ 150 ↔ K / 150 ≤ W d) ∧ (K / W d ≤ 150 ↔ (32 * (K / 150) / π) ^ (3 : ℝ)⁻¹ ≤ d) := by
  have p := (w_poz hd).1
  have a : K / W d ≤ 150 ↔ K / 150 ≤ W d := by rw [div_le_iff₀ p, div_le_iff₀ (by norm_num), mul_comm]
  refine ⟨a, ?_⟩
  rw [a, (koren3 (by have := pi_pos; positivity) hd.le).1, (w_eq hd).1, div_le_iff₀ pi_pos]
  constructor <;> intro h <;> linarith
/-- pomozno -/
theorem meja3 {c l u : ℝ} (hl : 0 ≤ l) (hu : 0 ≤ u) (h1 : l ^ 3 * π < 32 * c) (h2 : 32 * c < u ^ 3 * π) : l < (32 * c / π) ^ (3 : ℝ)⁻¹ ∧ (32 * c / π) ^ (3 : ℝ)⁻¹ < u := by
  have p := pi_pos
  have c0 : 0 ≤ 32 * c / π := div_nonneg (by have : 0 ≤ l ^ 3 * π := by positivity
                                             linarith) p.le
  refine ⟨(koren3 c0 hl).2.2 (by rwa [lt_div_iff₀ p]), lt_of_not_ge fun h => ?_⟩
  have : u ^ 3 ≤ 32 * c / π := by
    have := pow_le_pow_left₀ hu h 3
    rwa [← rpow_natCast ((32 * c / π) ^ (3 : ℝ)⁻¹), Nat.cast_ofNat, rpow_inv_rpow c0 (by norm_num)] at this
  rw [le_div_iff₀ p] at this; linarith
/-- Najmanjša premera po obeh hipotezah.
pomozno -/
theorem dmin : (24.276 < (32 * (√(120000 ^ 2 + 0.75 * 200000 ^ 2) / 150) / π) ^ (3 : ℝ)⁻¹ ∧ (32 * (√(120000 ^ 2 + 0.75 * 200000 ^ 2) / 150) / π) ^ (3 : ℝ)⁻¹ < 24.279) ∧
    25.112 < (32 * (√(120000 ^ 2 + 200000 ^ 2) / 150) / π) ^ (3 : ℝ)⁻¹ ∧ (32 * (√(120000 ^ 2 + 200000 ^ 2) / 150) / π) ^ (3 : ℝ)⁻¹ < 25.114 := by
  have ⟨⟨a, b⟩, c, d⟩ := kl
  have ⟨e, f⟩ := pi6
  exact ⟨meja3 (by norm_num) (by norm_num) (by linarith) (by linarith), meja3 (by norm_num) (by norm_num) (by linarith) (by linarith)⟩
/-- 5. Von Mises: pogoj trdnosti je natanko W ≥ 1404,8 oziroma d ≥ 24,28.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-premer-m
besedilo: »Potrebni odpornostni moment po von Misesu: $W \ge \dfrac{210713}{150} \approx 1404{,}8\,\mathrm{mm^3}$. Iz $W = \dfrac{\pi d^3}{32}$ sledi $d \ge \sqrt[3]{\dfrac{32 \cdot 1404{,}8}{\pi}} \approx 24{,}28\,\mathrm{mm}$.« -/
theorem n1_premer_m (d : ℝ) (hd : 0 < d) : (grM 120000 200000 d ≤ 150 ↔ √(120000 ^ 2 + 0.75 * 200000 ^ 2) / 150 ≤ W d) ∧ |√(120000 ^ 2 + 0.75 * 200000 ^ 2) / 150 - 1404.8| < 0.05 ∧
    (grM 120000 200000 d ≤ 150 ↔ (32 * (√(120000 ^ 2 + 0.75 * 200000 ^ 2) / 150) / π) ^ (3 : ℝ)⁻¹ ≤ d) ∧ |(32 * (√(120000 ^ 2 + 0.75 * 200000 ^ 2) / 150) / π) ^ (3 : ℝ)⁻¹ - 24.28| < 0.005 ∧
    |(32 * 1404.8 / π) ^ (3 : ℝ)⁻¹ - 24.28| < 0.005 := by
  have ⟨⟨a, b⟩, _⟩ := kl
  have ⟨⟨e, f⟩, _⟩ := dmin
  have ⟨g, h⟩ := pi6
  have p := premer (sqrt_nonneg (120000 ^ 2 + 0.75 * 200000 ^ 2)) hd
  have m := meja3 (c := 1404.8) (l := 24.276) (u := 24.279) (by norm_num) (by norm_num) (by norm_num; linarith) (by norm_num; linarith)
  rw [(gr_k hd).1]
  refine ⟨p.1, ?_, p.2, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [m.1, m.2]
example := n1_premer_m 25 (by norm_num)
/-- 6. Tresca: W ≥ 1554,9 oziroma d ≥ 25,11.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-premer-t
besedilo: »Po Tresci: $W \ge \dfrac{233238}{150} \approx 1554{,}9\,\mathrm{mm^3}$ in $d \ge \sqrt[3]{\dfrac{32 \cdot 1554{,}9}{\pi}} \approx 25{,}11\,\mathrm{mm}$.« -/
theorem n1_premer_t (d : ℝ) (hd : 0 < d) : (grT 120000 200000 d ≤ 150 ↔ √(120000 ^ 2 + 200000 ^ 2) / 150 ≤ W d) ∧ |√(120000 ^ 2 + 200000 ^ 2) / 150 - 1554.9| < 0.05 ∧
    (grT 120000 200000 d ≤ 150 ↔ (32 * (√(120000 ^ 2 + 200000 ^ 2) / 150) / π) ^ (3 : ℝ)⁻¹ ≤ d) ∧ |(32 * (√(120000 ^ 2 + 200000 ^ 2) / 150) / π) ^ (3 : ℝ)⁻¹ - 25.11| < 0.005 ∧
    |(32 * 1554.9 / π) ^ (3 : ℝ)⁻¹ - 25.11| < 0.005 := by
  have ⟨_, a, b⟩ := kl
  have ⟨_, e, f⟩ := dmin
  have ⟨g, h⟩ := pi6
  have p := premer (sqrt_nonneg (120000 ^ 2 + 200000 ^ 2)) hd
  have m := meja3 (c := 1554.9) (l := 25.112) (u := 25.114) (by norm_num) (by norm_num) (by norm_num; linarith) (by norm_num; linarith)
  rw [(gr_k hd).2]
  refine ⟨p.1, ?_, p.2, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [m.1, m.2]
example := n1_premer_t 26 (by norm_num)
/-- 7. Najmanjši ustrezni premer med ponujenimi.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-izbira
besedilo: »Izbira: po von Misesu $d = 25\,\mathrm{mm}$ (premer $24\,\mathrm{mm}$ je premajhen), po Tresci $d = 26\,\mathrm{mm}$ (premer $25\,\mathrm{mm}$ je za malenkost premajhen).« -/
theorem n1_izbira : IsLeast {d ∈ ({24, 25, 26, 28} : Set ℝ) | grM 120000 200000 d ≤ 150} 25 ∧ ¬ grM 120000 200000 24 ≤ 150 ∧
    IsLeast {d ∈ ({24, 25, 26, 28} : Set ℝ) | grT 120000 200000 d ≤ 150} 26 ∧ ¬ grT 120000 200000 25 ≤ 150 := by
  have ⟨⟨a, b⟩, c, e⟩ := dmin
  have m24 : ¬ grM 120000 200000 24 ≤ 150 := by rw [(n1_premer_m 24 (by norm_num)).2.2.1, not_le]; linarith
  have t : ∀ d : ℝ, 0 < d → d ≤ 25 → ¬ grT 120000 200000 d ≤ 150 := fun d h k => by rw [(n1_premer_t d h).2.2.1, not_le]; linarith
  refine ⟨⟨⟨by simp, by rw [(n1_premer_m 25 (by norm_num)).2.2.1]; linarith⟩, ?_⟩, m24, ⟨⟨by simp, by rw [(n1_premer_t 26 (by norm_num)).2.2.1]; linarith⟩, ?_⟩, t 25 (by norm_num) le_rfl⟩
  · rintro d ⟨rfl | rfl | rfl | rfl, h⟩
    · exact absurd h m24
    · exact le_rfl
    · norm_num
    · norm_num
  · rintro d ⟨rfl | rfl | rfl | rfl, h⟩
    · exact absurd h (t 24 (by norm_num) (by norm_num))
    · exact absurd h (t 25 (by norm_num) le_rfl)
    · exact le_rfl
    · norm_num
/-- pomozno -/
theorem w25 : 1533.98 < W 25 ∧ W 25 < 1533.982 ∧ Wp 25 = 2 * W 25 := by
  have ⟨a, b⟩ := pi6
  refine ⟨?_, ?_, (w_poz (by norm_num)).2⟩ <;> rw [(w_eq (by norm_num)).1] <;> norm_num <;> linarith
/-- 8. Odpornostna momenta pri d = 25.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-momenta
besedilo: »Za $d = 25\,\mathrm{mm}$: $W = \dfrac{\pi \cdot 25^3}{32} \approx 1534{,}0\,\mathrm{mm^3}$ in $W_p \approx 3068{,}0\,\mathrm{mm^3}$.« -/
theorem n1_momenta : W 25 = π * 25 ^ 3 / 32 ∧ |W 25 - 1534.0| < 0.05 ∧ |Wp 25 - 3068.0| < 0.05 := by
  have ⟨a, b, c⟩ := w25
  exact ⟨(w_eq (by norm_num)).1, by rw [abs_lt]; constructor <;> linarith, by rw [c, abs_lt]; constructor <;> linarith⟩
/-- pomozno -/
theorem kvoc {K W' l u a e : ℝ} (hl : 0 < l) (h1 : l < W') (h2 : W' < u) (h3 : (a - e) * u < K) (h4 : K < (a + e) * l) (h5 : 0 ≤ a - e) (h6 : 0 ≤ a + e) : |K / W' - a| < e := by
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by linarith), div_lt_iff₀ (by linarith)]; constructor <;> nlinarith
/-- 9. Napetosti pri d = 25.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-napetosti
besedilo: »Napetosti: $\sigma = \dfrac{120000}{1534{,}0} \approx 78{,}23\,\mathrm{MPa}$, $\tau = \dfrac{200000}{3068{,}0} \approx 65{,}19\,\mathrm{MPa}$.« -/
theorem n1_napetosti : |120000 / W 25 - 78.23| < 0.005 ∧ |120000 / 1534.0 - (78.23 : ℝ)| < 0.005 ∧ |200000 / Wp 25 - 65.19| < 0.005 ∧ |200000 / 3068.0 - (65.19 : ℝ)| < 0.005 := by
  have ⟨a, b, c⟩ := w25
  exact ⟨kvoc (by norm_num) a b (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_lt],
    kvoc (l := 3067.96) (u := 3067.964) (by norm_num) (by linarith) (by linarith) (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_lt]⟩
/-- pomozno -/
theorem g25 : (137.361 < grM 120000 200000 25 ∧ grM 120000 200000 25 < 137.3645) ∧ 152.047 < grT 120000 200000 25 ∧ grT 120000 200000 25 < 152.0485 := by
  have ⟨a, b, _⟩ := w25
  have ⟨⟨c, d⟩, e, f⟩ := kl
  have p : 0 < W 25 := by linarith
  rw [(gr_k (by norm_num)).1, (gr_k (by norm_num)).2, lt_div_iff₀ p, div_lt_iff₀ p, lt_div_iff₀ p, div_lt_iff₀ p]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> nlinarith
/-- 10. Primerjalni napetosti pri d = 25.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-primerjalni
besedilo: »$\sigma_{\mathrm{pr,M}} = \sqrt{78{,}23^2 + 3 \cdot 65{,}19^2} \approx 137{,}36\,\mathrm{MPa}$, $\sigma_{\mathrm{pr,T}} = \sqrt{78{,}23^2 + 4 \cdot 65{,}19^2} \approx 152{,}05\,\mathrm{MPa}$.« -/
theorem n1_primerjalni : |grM 120000 200000 25 - 137.36| < 0.005 ∧ |grT 120000 200000 25 - 152.05| < 0.005 := by
  have ⟨⟨c, d⟩, e, f⟩ := g25
  rw [abs_lt, abs_lt]; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩
/-- 11. Varnostna faktorja pri d = 25.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-varnost
besedilo: »Varnostna faktorja: $\nu_{\mathrm{M}} = \dfrac{360}{137{,}36} \approx 2{,}62$, $\nu_{\mathrm{T}} = \dfrac{360}{152{,}05} \approx 2{,}37$.« -/
theorem n1_varnost : |360 / grM 120000 200000 25 - 2.62| < 0.005 ∧ |360 / 137.36 - (2.62 : ℝ)| < 0.005 ∧ |360 / grT 120000 200000 25 - 2.37| < 0.005 ∧ |360 / 152.05 - (2.37 : ℝ)| < 0.005 := by
  have ⟨⟨c, d⟩, e, f⟩ := g25
  exact ⟨kvoc (by norm_num) c d (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_lt], kvoc (by norm_num) e f (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_lt]⟩
/-- 12. Odgovor: pri d = 25 von Misesov faktor ustreza zahtevi 2,4, Trescov ne.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n1-odgovor
besedilo: »Gred s premerom $25\,\mathrm{mm}$ ima $\nu_{\mathrm{M}} \approx 2{,}62$ (ustreza) in $\nu_{\mathrm{T}} \approx 2{,}37$ (tik pod zahtevanim $2{,}4$).« -/
theorem n1_odgovor : |360 / grM 120000 200000 25 - 2.62| < 0.005 ∧ 2.4 ≤ 360 / grM 120000 200000 25 ∧ |360 / grT 120000 200000 25 - 2.37| < 0.005 ∧ 360 / grT 120000 200000 25 < 2.4 := by
  have ⟨a, _, b, _⟩ := n1_varnost
  have a' := a; have b' := b
  rw [abs_lt] at a' b'; exact ⟨a, by linarith, b, by linarith⟩

/-! ## Naloga 2 -/

/-- pomozno -/
theorem n2 (a b : ℝ) : Glavni 120 60 40 a b ↔ a = 140 ∧ b = 40 := by
  rw [gl_iff, show (((120 : ℝ) - 60) / 2) ^ 2 + 40 ^ 2 = 50 ^ 2 by norm_num, sqrt_sq (by norm_num)]; norm_num
/-- pomozno -/
theorem n2v : tresca 140 40 0 = 140 ∧ mises 140 40 0 = √15600 ∧ 124.899 < √15600 ∧ √15600 < 124.9 :=
  ⟨by rw [tr_ur (by norm_num) (by norm_num), sub_zero], by rw [mises]; norm_num, lt_sqrt_of_sq_lt (by norm_num), (sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- 1. Središče in polmer: povprečje glavnih napetosti in polovica njune razlike.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n2-krog
besedilo: »Glavni napetosti v ravnini (iz lekcije o ravninskem napetostnem stanju): središče $\dfrac{120 + 60}{2} = 90\,\mathrm{MPa}$, polmer $\sqrt{\left(\dfrac{120 - 60}{2}\right)^2 + 40^2} = 50\,\mathrm{MPa}$.« -/
theorem n2_krog (a b : ℝ) (h : Glavni 120 60 40 a b) : (a + b) / 2 = (120 + 60) / 2 ∧ (a + b) / 2 = 90 ∧ (a - b) / 2 = √(((120 - 60) / 2) ^ 2 + 40 ^ 2) ∧ (a - b) / 2 = 50 := by
  obtain ⟨p, q⟩ := gl_iff.1 h
  obtain ⟨rfl, rfl⟩ := (n2 a b).1 h
  exact ⟨by norm_num, by norm_num, by linarith, by norm_num⟩
example := n2_krog 140 40 ((n2 _ _).2 ⟨rfl, rfl⟩)
/-- 2. Glavni napetosti v ravnini.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n2-glavni
besedilo: »$\sigma' = 90 + 50 = 140\,\mathrm{MPa}$, $\sigma'' = 90 - 50 = 40\,\mathrm{MPa}$.« -/
theorem n2_glavni (a b : ℝ) : (Glavni 120 60 40 a b ↔ a = 90 + 50 ∧ b = 90 - 50) ∧ (Glavni 120 60 40 a b ↔ a = 140 ∧ b = 40) := by rw [n2]; norm_num
/-- 3. Razvrstitev z ničlo.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n2-vrsta
besedilo: »Tretja glavna napetost je $0$. Razvrstitev: $\sigma_1 = 140$, $\sigma_2 = 40$, $\sigma_3 = 0\,\mathrm{MPa}$.« -/
theorem n2_vrsta (a b x y z : ℝ) (h : Glavni 120 60 40 a b) : Urej a b 0 x y z ↔ x = 140 ∧ y = 40 ∧ z = 0 := by
  obtain ⟨rfl, rfl⟩ := (n2 a b).1 h
  exact urej_iff ⟨List.Perm.refl _, by norm_num, by norm_num⟩
example := n2_vrsta 140 40 140 40 0 ((n2 _ _).2 ⟨rfl, rfl⟩)
/-- 4. Tresca; razlika 100 v ravnini ni prava.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n2-tresca
besedilo: »Tresca: $\sigma_{\mathrm{pr,T}} = 140 - 0 = 140\,\mathrm{MPa}$. Razlika $140 - 40$ bi bila napačna, ker je najmanjša napetost ničla.« -/
theorem n2_tresca (a b : ℝ) (h : Glavni 120 60 40 a b) : tresca a b 0 = 140 - 0 ∧ tresca a b 0 = 140 ∧ a - b = 140 - 40 ∧ a - b ≠ tresca a b 0 := by
  obtain ⟨rfl, rfl⟩ := (n2 a b).1 h
  rw [n2v.1]; norm_num
example := n2_tresca 140 40 ((n2 _ _).2 ⟨rfl, rfl⟩)
/-- 5. Von Mises.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n2-mises
besedilo: »Von Mises: $\sigma_{\mathrm{pr,M}} = \sqrt{\tfrac{1}{2}\left[100^2 + 40^2 + 140^2\right]} \approx 124{,}90\,\mathrm{MPa}$.« -/
theorem n2_mises (a b : ℝ) (h : Glavni 120 60 40 a b) : mises a b 0 = √(1 / 2 * (100 ^ 2 + 40 ^ 2 + 140 ^ 2)) ∧ |mises a b 0 - 124.90| < 0.005 := by
  obtain ⟨rfl, rfl⟩ := (n2 a b).1 h
  have ⟨_, a, b, c⟩ := n2v
  exact ⟨by rw [mises]; norm_num, by rw [a, abs_lt]; constructor <;> linarith⟩
example := n2_mises 140 40 ((n2 _ _).2 ⟨rfl, rfl⟩)
/-- 6. Varnost jekla.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n2-varnost
besedilo: »Jeklo: $\nu_{\mathrm{T}} = \dfrac{280}{140} = 2$ in $\nu_{\mathrm{M}} = \dfrac{280}{124{,}90} \approx 2{,}24$.« -/
theorem n2_varnost (a b : ℝ) (h : Glavni 120 60 40 a b) : 280 / tresca a b 0 = 2 ∧ |280 / mises a b 0 - 2.24| < 0.005 ∧ |280 / 124.90 - (2.24 : ℝ)| < 0.005 := by
  obtain ⟨rfl, rfl⟩ := (n2 a b).1 h
  have ⟨p, a, b, c⟩ := n2v
  exact ⟨by rw [p]; norm_num, by rw [a]; exact kvoc (by norm_num) b c (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_lt]⟩
example := n2_varnost 140 40 ((n2 _ _).2 ⟨rfl, rfl⟩)
/-- 7. Varnost litine po Rankinu.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n2-litina
besedilo: »$\sigma_{\mathrm{pr}} = \sigma_1 = 140\,\mathrm{MPa}$. Varnost proti lomu: $\dfrac{250}{140} \approx 1{,}79$.« -/
theorem n2_litina (a b : ℝ) (h : Glavni 120 60 40 a b) : rankine a b 0 = a ∧ rankine a b 0 = 140 ∧ Najnateg a b 0 140 ∧ |250 / rankine a b 0 - 1.79| < 0.005 := by
  obtain ⟨rfl, rfl⟩ := (n2 a b).1 h
  have e : rankine 140 40 0 = 140 := (rankine_pr 140 40 0 0 (by norm_num) (by norm_num) le_rfl).2
  rw [e]; exact ⟨rfl, rfl, nateg (by norm_num) (by norm_num), by norm_num [abs_lt]⟩
example := n2_litina 140 40 ((n2 _ _).2 ⟨rfl, rfl⟩)

/-! ## Naloga 3 -/

/-- 1. Glavni napetosti pri upogibu s torzijo.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n3-glavni
besedilo: »Stanje je $\sigma_x = \sigma$, $\sigma_y = 0$, $\tau_{xy} = \tau$. Glavni napetosti v ravnini sta $\dfrac{\sigma}{2} \pm \sqrt{\dfrac{\sigma^2}{4} + \tau^2}$.« -/
theorem n3_glavni (s t a b : ℝ) : Glavni s 0 t a b ↔ a = s / 2 + √(s ^ 2 / 4 + t ^ 2) ∧ b = s / 2 - √(s ^ 2 / 4 + t ^ 2) := by
  rw [gl_iff, show ((s - 0) / 2) ^ 2 + t ^ 2 = s ^ 2 / 4 + t ^ 2 by ring, add_zero]
/-- 2. Predznaka in lega ničle.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n3-predznaka
besedilo: »Koren je večji od $\dfrac{|\sigma|}{2}$ (če je $\tau \ne 0$), zato je ena glavna napetost pozitivna, druga negativna. Ničla iz tretje smeri je vmes: $\sigma_2 = 0$.« -/
theorem n3_predznaka (s t a b : ℝ) (ht : t ≠ 0) (h : Glavni s 0 t a b) : |s| / 2 < √(s ^ 2 / 4 + t ^ 2) ∧ 0 < a ∧ b < 0 ∧ Urej a b 0 a 0 b := by
  have e : |s| / 2 < √(s ^ 2 / 4 + t ^ 2) := lt_sqrt_of_sq_lt (by rw [div_pow, sq_abs]; have := sq_pos_of_ne_zero ht; linarith)
  obtain ⟨p, q⟩ := (n3_glavni s t a b).1 h
  have := neg_abs_le s; have := le_abs_self s
  exact ⟨e, by linarith, by linarith, (ut_ur h).2.2⟩
example := n3_predznaka 60 40 _ _ (by norm_num) (gl_ob _ _ _)
/-- 3. Tresca.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n3-tresca
besedilo: »Tresca: $\sigma_{\mathrm{pr,T}} = \sigma_1 - \sigma_3 = 2\sqrt{\dfrac{\sigma^2}{4} + \tau^2} = \sqrt{\sigma^2 + 4\tau^2}$.« -/
theorem n3_tresca (s t a b : ℝ) (h : Glavni s 0 t a b) : tresca a b 0 = a - b ∧ a - b = 2 * √(s ^ 2 / 4 + t ^ 2) ∧ 2 * √(s ^ 2 / 4 + t ^ 2) = √(s ^ 2 + 4 * t ^ 2) := by
  have e : a - b = 2 * √(s ^ 2 / 4 + t ^ 2) := by rw [((n3_glavni s t a b).1 h).1, ((n3_glavni s t a b).1 h).2]; ring
  exact ⟨tr_u (ut_ur h).2.2, e, by rw [← e, ← tr_u (ut_ur h).2.2, (ut h).2]⟩
example := n3_tresca 60 40 _ _ (gl_ob _ _ _)
/-- 4. Von Mises pri σ₂ = 0.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n3-mises
besedilo: »Von Mises s $\sigma_2 = 0$: $\sigma_{\mathrm{pr}}^2 = \tfrac{1}{2}\left[\sigma_1^2 + \sigma_3^2 + (\sigma_3 - \sigma_1)^2\right] = \sigma_1^2 - \sigma_1\sigma_3 + \sigma_3^2 = (\sigma_1 + \sigma_3)^2 - 3\sigma_1\sigma_3$.« -/
theorem n3_mises (x z : ℝ) : mises x 0 z ^ 2 = 1 / 2 * (x ^ 2 + z ^ 2 + (z - x) ^ 2) ∧ 1 / 2 * (x ^ 2 + z ^ 2 + (z - x) ^ 2) = x ^ 2 - x * z + z ^ 2 ∧ x ^ 2 - x * z + z ^ 2 = (x + z) ^ 2 - 3 * (x * z) := by
  rw [mi_sq]; refine ⟨?_, ?_, ?_⟩ <;> ring
/-- 5. Vsota in zmnožek glavnih napetosti, od tod von Mises.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n3-vsota
besedilo: »Vsota je $\sigma_1 + \sigma_3 = \sigma$, produkt $\sigma_1\sigma_3 = \dfrac{\sigma^2}{4} - \left(\dfrac{\sigma^2}{4} + \tau^2\right) = -\tau^2$. Sledi $\sigma_{\mathrm{pr,M}} = \sqrt{\sigma^2 + 3\tau^2}$.« -/
theorem n3_vsota (s t a b : ℝ) (h : Glavni s 0 t a b) : a + b = s ∧ a * b = s ^ 2 / 4 - (s ^ 2 / 4 + t ^ 2) ∧ a * b = -t ^ 2 ∧ mises a 0 b = √(s ^ 2 + 3 * t ^ 2) := by
  have ⟨p, q⟩ := gl_vz h
  exact ⟨by linarith, by linarith, by linarith, by rw [← mi_23, (ut h).1]⟩
example := n3_vsota 60 40 _ _ (gl_ob _ _ _)
/-- pomozno -/
theorem ulomek {s t : ℝ} (h : s ≠ 0 ∨ t ≠ 0) : 0 < s ^ 2 + 3 * t ^ 2 := by
  rcases h with h | h <;> have := sq_pos_of_ne_zero h
  · nlinarith [sq_nonneg t]
  · nlinarith [sq_nonneg s]
/-- 6. Razmerje hipotez.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n3-razmerje
besedilo: »Razmerje hipotez: $\dfrac{\sigma_{\mathrm{pr,T}}}{\sigma_{\mathrm{pr,M}}} = \sqrt{\dfrac{\sigma^2 + 4\tau^2}{\sigma^2 + 3\tau^2}} = \sqrt{1 + \dfrac{\tau^2}{\sigma^2 + 3\tau^2}}$. Pri $\tau = 0$ je $1$ (čisti upogib, hipotezi se ujemata).« -/
theorem n3_razmerje (s t a b : ℝ) (h0 : s ≠ 0 ∨ t ≠ 0) (h : Glavni s 0 t a b) : tresca a b 0 / mises a b 0 = √((s ^ 2 + 4 * t ^ 2) / (s ^ 2 + 3 * t ^ 2)) ∧
    √((s ^ 2 + 4 * t ^ 2) / (s ^ 2 + 3 * t ^ 2)) = √(1 + t ^ 2 / (s ^ 2 + 3 * t ^ 2)) ∧ (tresca a b 0 / mises a b 0 = 1 ↔ t = 0) := by
  have p := ulomek h0
  have e : (s ^ 2 + 4 * t ^ 2) / (s ^ 2 + 3 * t ^ 2) = 1 + t ^ 2 / (s ^ 2 + 3 * t ^ 2) := by rw [one_add_div p.ne']; congr 1; ring
  have r : tresca a b 0 / mises a b 0 = √((s ^ 2 + 4 * t ^ 2) / (s ^ 2 + 3 * t ^ 2)) := by rw [(ut h).1, (ut h).2, sqrt_div (by positivity)]
  refine ⟨r, by rw [e], ?_⟩
  rw [r, e, sqrt_eq_one, add_eq_left, div_eq_zero_iff, or_iff_left p.ne', pow_eq_zero_iff two_ne_zero]
example := n3_razmerje 60 40 _ _ (Or.inl (by norm_num)) (gl_ob _ _ _)
/-- 7. Ulomek kot funkcija razmerja r = |τ/σ| strogo narašča, nikoli ne preseže 1/3 in to doseže natanko pri σ = 0; največje razmerje.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n3-najvecje
besedilo: »Ulomek $\dfrac{\tau^2}{\sigma^2 + 3\tau^2}$ raste, ko raste $\dfrac{\tau}{\sigma}$, in je največ $\dfrac{1}{3}$ pri $\sigma = 0$. Največje razmerje je zato $\sqrt{\dfrac{4}{3}} = \dfrac{2}{\sqrt{3}} \approx 1{,}155$.« -/
theorem n3_najvecje (s t : ℝ) (ht : t ≠ 0) : StrictMonoOn (fun r : ℝ => r ^ 2 / (1 + 3 * r ^ 2)) (Ici 0) ∧ (s = 0 ∨ t ^ 2 / (s ^ 2 + 3 * t ^ 2) = |t / s| ^ 2 / (1 + 3 * |t / s| ^ 2)) ∧
    t ^ 2 / (s ^ 2 + 3 * t ^ 2) ≤ 1 / 3 ∧ (t ^ 2 / (s ^ 2 + 3 * t ^ 2) = 1 / 3 ↔ s = 0) ∧ √(1 + 1 / 3) = √(4 / 3) ∧ √(4 / 3) = 2 / √3 ∧ |2 / √3 - 1.155| < 0.0005 := by
  have p := ulomek (s := s) (Or.inr ht)
  refine ⟨fun a ha b hb hab => ?_, ?_, ?_, ?_, by norm_num, raz.2.symm, raz.1⟩
  · rw [mem_Ici] at ha hb
    simp only
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]; nlinarith
  · rcases eq_or_ne s 0 with h | h
    · exact Or.inl h
    · right; rw [sq_abs]; field_simp
  · rw [div_le_div_iff₀ p (by norm_num)]; nlinarith [sq_nonneg s]
  · rw [div_eq_div_iff p.ne' (by norm_num)]
    exact ⟨fun h => pow_eq_zero_iff two_ne_zero |>.1 (by linarith), fun h => by rw [h]; ring⟩
example := n3_najvecje 60 40 (by norm_num)
/-- 8. Odgovor: razmerje je največje natanko pri čistem strigu, tam 15,5 %.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#n3-odgovor
besedilo: »Hipotezi se najbolj razlikujeta pri čistem strigu ($\sigma = 0$, torej samo torzija): Tresca da za $15{,}5\,\%$ večjo primerjalno napetost.« -/
theorem n3_odgovor (s t a b : ℝ) (h : Glavni s 0 t a b) : tresca a b 0 ≤ 2 / √3 * mises a b 0 ∧ (tresca a b 0 = 2 / √3 * mises a b 0 ↔ s = 0) ∧ |(2 / √3 - 1) * 100 - 15.5| < 0.05 := by
  refine ⟨tr_le _ _ _, ?_, (povzetek_razmerje 0 0 0 1 one_pos).2.2.1⟩
  have q := sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)
  have p := mi_nn a b 0
  rw [← sq_eq_sq₀ (tr_nn _ _ _) (by positivity), mul_pow, div_pow, q, (ut h).1, (ut h).2, sq_sqrt (by positivity), sq_sqrt (by positivity)]
  exact ⟨fun e => pow_eq_zero_iff two_ne_zero |>.1 (by linarith), fun e => by rw [e]; ring⟩
example := n3_odgovor 0 40 _ _ (gl_ob _ _ _)

/-! ## Na sliki -/

/-- Von Misesova meja je elipsa z osema v smereh σ′ = σ″ in σ″ = −σ′ (zasuk za 45°), daljša je vzdolž σ′ = σ″.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#elipsa
besedilo: »**Von Mises** je **elipsa**, nagnjena za $45^\circ$, z daljšo osjo vzdolž premice $\sigma' = \sigma''$.« -/
theorem elipsa (a b R : ℝ) (hR : 0 < R) : (mises a b 0 = R ↔ ((a + b) / √2) ^ 2 / (√2 * R) ^ 2 + ((b - a) / √2) ^ 2 / (√(2 / 3) * R) ^ 2 = 1) ∧ √(2 / 3) * R < √2 * R := by
  have q := sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have r := sq_sqrt (show (0 : ℝ) ≤ 2 / 3 by norm_num)
  refine ⟨?_, mul_lt_mul_of_pos_right (sqrt_lt_sqrt (by norm_num) (by norm_num)) hR⟩
  rw [← sq_eq_sq₀ (mi_nn _ _ _) hR.le, mi_sq, div_pow, div_pow, mul_pow, mul_pow, q, r,
    show (a + b) ^ 2 / 2 / (2 * R ^ 2) + (b - a) ^ 2 / 2 / (2 / 3 * R ^ 2) = 1 / 2 * ((a - b) ^ 2 + (b - 0) ^ 2 + (0 - a) ^ 2) / R ^ 2 by ring, div_eq_one_iff_eq (by positivity)]
example := elipsa 1 1 1 one_pos
/-- Hipotezi dasta mejo hkrati natanko v šestih točkah.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#sest-tock
besedilo: »Skupnih imata šest točk: $(\pm R_e;\ 0)$, $(0;\ \pm R_e)$ in $(R_e;\ R_e)$, $(-R_e;\ -R_e)$. To so enoosna stanja ter enakomerni dvoosni nateg in tlak, kjer hipotezi dasta isto.« -/
theorem sest_tock (R : ℝ) (hR : 0 < R) : {p : ℝ × ℝ | tresca p.1 p.2 0 = R ∧ mises p.1 p.2 0 = R} = {(R, 0), (-R, 0), (0, R), (0, -R), (R, R), (-R, -R)} := by
  ext ⟨a, b⟩
  simp only [Set.mem_ofPred_eq, mem_insert_iff, mem_singleton_iff, Prod.mk.injEq]
  constructor
  · rintro ⟨h, k⟩
    have m := mi_sq a b 0
    rw [k] at m
    have c : |a - b| = R ∨ |b - 0| = R ∨ |0 - a| = R := by
      rw [tresca] at h
      rcases max_choice |a - b| (max |b - 0| |0 - a|) with e | e
      · exact Or.inl (e ▸ h)
      · rw [e] at h
        rcases max_choice |b - 0| |0 - a| with f | f
        · exact Or.inr (Or.inl (f ▸ h))
        · exact Or.inr (Or.inr (f ▸ h))
    rcases c with c | c | c <;> rcases (abs_eq hR.le).1 c with c | c
    · have : (b) * (a) = 0 := by obtain rfl : a = b + R := by linarith
                                 nlinarith
      rcases mul_eq_zero.1 this with e | e <;> subst e <;> simp <;> [left; (right; right; right; left)] <;> linarith
    · have : (b) * (a) = 0 := by obtain rfl : b = a + R := by linarith
                                 nlinarith
      rcases mul_eq_zero.1 this with e | e <;> subst e <;> simp <;> [(right; left); (right; right; left)] <;> linarith
    · have : a * (a - b) = 0 := by obtain rfl : b = R := by linarith
                                   nlinarith
      rcases mul_eq_zero.1 this with e | e
      · exact Or.inr (Or.inr (Or.inl ⟨e, by linarith⟩))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by linarith, by linarith⟩))))
    · have : a * (a - b) = 0 := by obtain rfl : R = -b := by linarith
                                   nlinarith
      rcases mul_eq_zero.1 this with e | e
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨e, by linarith⟩)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨by linarith, by linarith⟩))))
    · have : b * (a - b) = 0 := by obtain rfl : R = -a := by linarith
                                   nlinarith
      rcases mul_eq_zero.1 this with e | e
      · exact Or.inr (Or.inl ⟨by linarith, e⟩)
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨by linarith, by linarith⟩))))
    · have : b * (a - b) = 0 := by obtain rfl : a = R := by linarith
                                   nlinarith
      rcases mul_eq_zero.1 this with e | e
      · exact Or.inl ⟨by linarith, e⟩
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by linarith, by linarith⟩))))
  · have m : ∀ a b : ℝ, 1 / 2 * ((a - b) ^ 2 + (b - 0) ^ 2 + (0 - a) ^ 2) = R ^ 2 → mises a b 0 = R := fun a b h => by rw [mises, h, sqrt_sq hR.le]
    have w := abs_of_pos hR
    rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> exact ⟨by simp [tresca, w, hR.le], m _ _ (by ring)⟩
example := sest_tock 240 (by norm_num)
/-- Na premici σ″ = −σ′ (čisti strig) Tresca doseže mejo pri R/2, von Mises pri R/√3 ≈ 0,577 R.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#vrzel
besedilo: »Tam šestkotnik seka pri $\sigma' = 0{,}5\,R_e$, elipsa šele pri $0{,}577\,R_e$.« -/
theorem vrzel (a R : ℝ) (ha : 0 ≤ a) : (tresca a (-a) 0 = R ↔ a = 0.5 * R) ∧ (mises a (-a) 0 = R ↔ a = 1 / √3 * R) ∧ |1 / √3 - 0.577| < 0.0005 := by
  have ⟨p, q⟩ := strig_t ha
  have ⟨u, v⟩ := s3
  have w : 0 < √3 := by linarith
  rw [tr_23, mi_23, p, q]
  refine ⟨by constructor <;> intro h <;> linarith, by rw [div_mul_eq_mul_div, one_mul, eq_div_iff w.ne', mul_comm], ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ w, div_lt_iff₀ w]; constructor <;> linarith
example := vrzel 100 200 (by norm_num)
/-- Vrstica tabele: pri 0,55 R_e je strig po Tresci čez mejo, po von Misesu pod njo.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#tocka-055
besedilo: »| $(0{,}55\,R_e;\ -0{,}55\,R_e)$ | strig | zunaj | znotraj |« -/
theorem tocka_055 (R : ℝ) (hR : 0 < R) : R < tresca (0.55 * R) (-(0.55 * R)) 0 ∧ mises (0.55 * R) (-(0.55 * R)) 0 < R := by
  have ⟨p, q⟩ := strig_t (show 0 ≤ 0.55 * R by positivity)
  have := s3
  rw [tr_23, mi_23, p, q]; constructor <;> nlinarith
example := tocka_055 240 (by norm_num)
/-- Šestkotnik (območje Tresce) leži v elipsi (območju von Misesa).
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#vsebovanost
besedilo: »Šestkotnik je povsod znotraj elipse, zato je Tresca na varni strani.« -/
theorem vsebovanost (R : ℝ) : {p : ℝ × ℝ | tresca p.1 p.2 0 ≤ R} ⊆ {p | mises p.1 p.2 0 ≤ R} := fun _ h => (mi_le _ _ _).trans h

/-! ## Bolj natančno -/

/-- Cela izpeljava obeh oblik za upogib s torzijo (τ ≠ 0).
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#od-kod
besedilo: »Pri $\sigma_x = \sigma$, $\sigma_y = 0$, $\tau_{xy} = \tau$ sta glavni napetosti v ravnini $\dfrac{\sigma}{2} \pm \sqrt{\dfrac{\sigma^2}{4} + \tau^2}$. Prva je pozitivna, druga negativna, zato je $\sigma_2 = 0$. Tresca: $\sigma_1 - \sigma_3 = 2\sqrt{\dfrac{\sigma^2}{4} + \tau^2} = \sqrt{\sigma^2 + 4\tau^2}$. Pri von Misesu s $\sigma_2 = 0$ dobimo $\sigma_{\mathrm{pr}}^2 = \sigma_1^2 - \sigma_1\sigma_3 + \sigma_3^2$. Ker je $\sigma_1 + \sigma_3 = \sigma$ in $\sigma_1\sigma_3 = -\tau^2$, sledi $\sigma_{\mathrm{pr}}^2 = \sigma^2 - 3\sigma_1\sigma_3 = \sigma^2 + 3\tau^2$.« -/
theorem od_kod (s t a b : ℝ) (ht : t ≠ 0) (h : Glavni s 0 t a b) : (a = s / 2 + √(s ^ 2 / 4 + t ^ 2) ∧ b = s / 2 - √(s ^ 2 / 4 + t ^ 2)) ∧ 0 < a ∧ b < 0 ∧ Urej a b 0 a 0 b ∧
    (a - b = 2 * √(s ^ 2 / 4 + t ^ 2) ∧ tresca a b 0 = √(s ^ 2 + 4 * t ^ 2)) ∧ mises a b 0 ^ 2 = a ^ 2 - a * b + b ^ 2 ∧ a + b = s ∧ a * b = -t ^ 2 ∧
    mises a b 0 ^ 2 = s ^ 2 - 3 * (a * b) ∧ s ^ 2 - 3 * (a * b) = s ^ 2 + 3 * t ^ 2 := by
  have p := n3_predznaka s t a b ht h
  have v := n3_vsota s t a b h
  have m : mises a b 0 ^ 2 = a ^ 2 - a * b + b ^ 2 := by rw [mi_sq]; ring
  exact ⟨(n3_glavni _ _ _ _).1 h, p.2.1, p.2.2.1, p.2.2.2, ⟨(n3_tresca s t a b h).2.1, (ut h).2⟩, m, v.1, v.2.2.1, by rw [m, ← v.1]; ring, by rw [v.2.2.1]; ring⟩
example := od_kod 60 40 _ _ (by norm_num) (gl_ob _ _ _)
/-- Energija spremembe oblike iz Hookovega zakona: celotna minus prostorninska.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#energija
besedilo: »$$u_d = \frac{(\sigma_1 - \sigma_2)^2 + (\sigma_2 - \sigma_3)^2 + (\sigma_3 - \sigma_1)^2}{12\,G}$$« -/
theorem energija (G n a b c : ℝ) (hG : 0 < G) (hn : -1 < n) : uel (2 * G * (1 + n)) n a b c - uel (2 * G * (1 + n)) n ((a + b + c) / 3) ((a + b + c) / 3) ((a + b + c) / 3) =
    ((a - b) ^ 2 + (b - c) ^ 2 + (c - a) ^ 2) / (12 * G) := ud_eq hG.ne' (by linarith) a b c
example := energija 80000 0.3 80 0 (-20) (by norm_num) (by norm_num)
/-- Enoosni nateg in izenačitev energij.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#energija-nateg
besedilo: »Pri enoosnem nategu je $u_d = \dfrac{\sigma^2}{6G}$. Von Mises trdi, da tečenje nastopi, ko $u_d$ doseže vrednost iz preizkusa. Izenačitev da natanko formulo za $\sigma_{\mathrm{pr,M}}$« -/
theorem energija_nateg (G n s a b c : ℝ) (hG : 0 < G) (hn : -1 < n) (hs : 0 ≤ s) : ud G n s 0 0 = s ^ 2 / (6 * G) ∧ (ud G n s 0 0 = ud G n a b c ↔ s = mises a b c) :=
  ⟨by rw [ud_eq hG.ne' (by linarith)]; field_simp; ring, mises_pr G n a b c s hG hn hs⟩
example := energija_nateg 80000 0.3 90 80 0 (-20) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz1
besedilo: »Rankine: $\sigma_1$; Tresca: $\sigma_1 - \sigma_3$ oz. $\sqrt{\sigma^2 + 4\tau^2}$; von Mises: $\sqrt{\sigma^2 + 3\tau^2}$ pri upogibu s torzijo.« -/
theorem kviz1 (x y z s t a b : ℝ) (h : x ≥ y) (k : y ≥ z) (g : Glavni s 0 t a b) : rankine x y z = x ∧ tresca x y z = x - z ∧ tresca a b 0 = √(s ^ 2 + 4 * t ^ 2) ∧ mises a b 0 = √(s ^ 2 + 3 * t ^ 2) :=
  ⟨(rankine_pr x y z 0 h k le_rfl).2, tr_ur h k, (ut g).2, (ut g).1⟩
example := kviz1 80 0 (-20) 60 40 _ _ (by norm_num) (by norm_num) (gl_ob _ _ _)
/-- pomozno -/
theorem k2 : mises 50 0 (-50) = √3 * 50 ∧ tresca 50 0 (-50) = 100 := ⟨(strig_t (by norm_num)).2, by rw [(strig_t (by norm_num)).1]; norm_num⟩
/-- Kviz 2: faktor 2 namesto 3 da 71.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz2-koren2
besedilo: »To je $\sqrt{2}\,\tau$. Pri von Misesu je faktor pred $\tau^2$ enak $3$, ne $2$.« -/
theorem kviz2_koren2 : |√2 * 50 - 71| < 0.5 ∧ √2 * 50 < mises 50 0 (-50) ∧ mises 50 0 (-50) ^ 2 = 3 * 50 ^ 2 := by
  have := kor 2 1.4142 0.0001 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have := s3
  rw [abs_lt] at *; rw [mi_sq, k2.1]
  exact ⟨by constructor <;> linarith, by linarith, by norm_num⟩
/-- Kviz 2: 2τ = 100 je Tresca, von Mises je manjši.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz2-tresca
besedilo: »To je rezultat po Tresci, $2\tau$. Von Mises da manj.« -/
theorem kviz2_tresca : tresca 50 0 (-50) = 2 * 50 ∧ (2 * 50 : ℝ) = 100 ∧ mises 50 0 (-50) < 100 := by
  have := s3; rw [k2.1, k2.2]; exact ⟨by norm_num, by norm_num, by linarith⟩
/-- Kviz 2, odgovor.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz2
besedilo: »$\sigma_{\mathrm{pr,M}} = \sqrt{3}\,\tau \approx 1{,}73 \cdot 50 \approx 87\,\mathrm{MPa}$.« -/
theorem kviz2 : mises 50 0 (-50) = √3 * 50 ∧ |√3 - 1.73| < 0.005 ∧ |mises 50 0 (-50) - 87| < 0.5 := by
  have := s3; rw [k2.1]; exact ⟨rfl, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩
/-- Kviz 3: strig je po velikosti največji (τ) na prečni in vzdolžni ploskvi, normalna napetost pod 45°.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz3-strig
besedilo: »Pri čisti torziji je strig največji v prečnem in vzdolžnem prerezu. Pod $45^\circ$ je največja normalna napetost.« -/
theorem kviz3_strig (t f : ℝ) (ht : 0 < t) : |(!![0, t; t, 0].mulVec ![cos f, sin f]) ⬝ᵥ ![-sin f, cos f]| ≤ t ∧ |(!![0, t; t, 0].mulVec ![cos 0, sin 0]) ⬝ᵥ ![-sin 0, cos 0]| = t ∧
    |(!![0, t; t, 0].mulVec ![cos (π / 2), sin (π / 2)]) ⬝ᵥ ![-sin (π / 2), cos (π / 2)]| = t ∧ (!![0, t; t, 0].mulVec ![cos f, sin f]) ⬝ᵥ ![cos f, sin f] ≤ t ∧
    (!![0, t; t, 0].mulVec ![cos (π / 4), sin (π / 4)]) ⬝ᵥ ![cos (π / 4), sin (π / 4)] = t := by
  refine ⟨?_, ?_, ?_, (zvoj_max t ht).1.2 ⟨f, rfl⟩, (zvoj_max t ht).2.1⟩ <;> rw [(zvoj _ _).2, abs_mul, abs_of_pos ht]
  · nlinarith [abs_cos_le_one (2 * f)]
  · simp
  · rw [show 2 * (π / 2) = π by ring, cos_pi]; simp
example := kviz3_strig 50 1 (by norm_num)
/-- Kviz 3, odgovor: na ploskvi pod 45° je normalna napetost τ (in nič striga).
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz3
besedilo: »Pri čisti torziji je $\sigma_1 = \tau$ na ploskvi pod $45^\circ$« -/
theorem kviz3 (t : ℝ) (ht : 0 < t) : (!![0, t; t, 0].mulVec ![cos (π / 4), sin (π / 4)]) ⬝ᵥ ![cos (π / 4), sin (π / 4)] = t ∧ (!![0, t; t, 0].mulVec ![cos (π / 4), sin (π / 4)]) ⬝ᵥ ![-sin (π / 4), cos (π / 4)] = 0 ∧
    (∀ a b, Glavni 0 0 t a b → a = t) := ⟨(zvoj_max t ht).2.1, (zvoj_max t ht).2.2, fun a b h => ((zvijanje t a b ht.le).1.1 h).1⟩
example := (kviz3 50 (by norm_num)).2.2 50 (-50) (((zvijanje 50 _ _ (by norm_num)).1).2 ⟨rfl, rfl⟩)
/-- Dopustni strigi pri σ = 120 in σ_dop = 150.
pomozno -/
theorem k4 {k : ℝ} (hk : 0 < k) : {t | 0 ≤ t ∧ √(120 ^ 2 + k * t ^ 2) ≤ 150} = Icc 0 √((150 ^ 2 - 120 ^ 2) / k) := by
  have := mnozica (D := 150) (k := k) (W' := 1) (s := 120) (by norm_num) (by norm_num) hk one_pos
  simpa using this
/-- pomozno -/
theorem k4t : √((150 ^ 2 - 120 ^ 2) / 4) = 45 := by rw [show ((150 ^ 2 - 120 ^ 2) / 4 : ℝ) = 45 ^ 2 by norm_num, sqrt_sq (by norm_num)]
/-- Kviz 4: neposredno odštevanje da 30, pogoj pa je s kvadrati.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz4-odstevanje
besedilo: »Napetosti si odštel neposredno. Pod korenom se seštevajo kvadrati: $\sigma^2 + 4\tau^2 \le \sigma_{\mathrm{dop}}^2$.« -/
theorem kviz4_odstevanje (s t D : ℝ) (hD : 0 ≤ D) : (√(s ^ 2 + 4 * t ^ 2) ≤ D ↔ s ^ 2 + 4 * t ^ 2 ≤ D ^ 2) ∧ (150 - 120 : ℝ) = 30 ∧ IsGreatest {t | 0 ≤ t ∧ √(120 ^ 2 + 4 * t ^ 2) ≤ 150} 45 ∧ (30 : ℝ) ≠ 45 :=
  ⟨sqrt_le_left hD, by norm_num, by rw [k4 (by norm_num), k4t]; exact isGreatest_Icc (by norm_num), by norm_num⟩
example := kviz4_odstevanje 120 45 150 (by norm_num)
/-- Kviz 4: po von Misesu bi bilo 52, Tresca dovoli manj.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz4-mises
besedilo: »Uporabil si von Misesa (faktor $3$). Tresca ima faktor $4$ in dopušča manj.« -/
theorem kviz4_mises : ∃ m, IsGreatest {t | 0 ≤ t ∧ √(120 ^ 2 + 3 * t ^ 2) ≤ 150} m ∧ |m - 52| < 0.5 ∧ 45 < m := by
  have := kor ((150 ^ 2 - 120 ^ 2) / 3) 51.96 0.01 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [abs_lt] at this
  refine ⟨_, by rw [k4 (by norm_num)]; exact isGreatest_Icc (sqrt_nonneg _), by rw [abs_lt]; constructor <;> linarith, by linarith⟩
/-- Kviz 4: linearno odštevanje da 15.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz4-linearno
besedilo: »To je $\dfrac{150 - 120}{2}$, linearno odštevanje namesto kvadratov.« -/
theorem kviz4_linearno : ((150 - 120) / 2 : ℝ) = 15 ∧ ¬ IsGreatest {t | 0 ≤ t ∧ √(120 ^ 2 + 4 * t ^ 2) ≤ 150} 15 := by
  refine ⟨by norm_num, fun h => ?_⟩
  have := h.unique (kviz4_odstevanje 0 0 0 le_rfl).2.2.1; norm_num at this
/-- Kviz 4, odgovor.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz4
besedilo: »$\tau = \sqrt{\dfrac{150^2 - 120^2}{4}} = \sqrt{\dfrac{8100}{4}} = 45\,\mathrm{MPa}$.« -/
theorem kviz4 (m : ℝ) (h : IsGreatest {t | 0 ≤ t ∧ √(120 ^ 2 + 4 * t ^ 2) ≤ 150} m) : m = √((150 ^ 2 - 120 ^ 2) / 4) ∧ √((150 ^ 2 - 120 ^ 2) / 4) = √(8100 / 4) ∧ m = 45 := by
  have := h.unique (kviz4_odstevanje 0 0 0 le_rfl).2.2.1
  exact ⟨by rw [k4t, this], by norm_num, this⟩
example := kviz4 45 (kviz4_odstevanje 0 0 0 le_rfl).2.2.1
/-- Kviz 5: tretja napetost je 0, zato bi bila Tresca 30, ne 10.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz5-tresca
besedilo: »poleg tega je $\sigma_3 = 0$, zato bi bila $30\,\mathrm{MPa}$, ne $10$.« -/
theorem kviz5_tresca (x y z : ℝ) (h : Urej 30 20 0 x y z) : z = 0 ∧ tresca 30 20 0 = 30 ∧ (30 - 20 : ℝ) = 10 ∧ (10 : ℝ) ≠ tresca 30 20 0 := by
  have e := (urej_iff ⟨List.Perm.refl _, by norm_num, by norm_num⟩).1 h
  rw [tr_ur (by norm_num) (by norm_num)]; exact ⟨e.2.2, by norm_num, by norm_num, by norm_num⟩
example := kviz5_tresca 30 20 0 ⟨List.Perm.refl _, by norm_num, by norm_num⟩
/-- Kviz 5, odgovor: Rankinova napetost je 30, pogoj loma je σ₁ = R_m.
trditev: UNI-UMFS-MEH2/primerjalne-napetosti#kviz5
besedilo: »$\sigma_{\mathrm{pr}} = \sigma_1 = 30\,\mathrm{MPa}$.« -/
theorem kviz5 : rankine 30 20 0 = 30 ∧ Najnateg 30 20 0 30 := ⟨(rankine_pr 30 20 0 0 (by norm_num) (by norm_num) le_rfl).2, nateg (by norm_num) (by norm_num)⟩

end Evklid.Lekcije.UNI_UMFS_MEH2.PrimerjalneNapetosti
