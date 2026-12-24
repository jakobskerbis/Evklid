/-
vir: content/lessons/MAT-SS-1/enacbe-premice-in-kot-med-premicama.md
sha256: 1d4fb7a38513953dcc1b7ae438542949cdcafe8129a2e4c758070157ade1c943
Model: premica je množica točk ravnine ℝ × ℝ: `eks k n` (y = kx + n), `spl a b c` (ax + by + c = 0), `ods m n` (x/m + y/n = 1, vedno m, n ≠ 0, ker
je v Leanu x/0 = 0), `stocko k x₁ y₁` (y − y₁ = k(x − x₁)), `navp c` (x = c). Vzporedni premici sovpadata ali nimata skupne točke; pravokotni sta, če ima
vsak premik po prvi z vsakim premikom po drugi skalarni produkt 0. Naklonski kot `naklon k` je arctan k (k ≥ 0) oz. π + arctan k (k < 0); dokazano je, da je to edini
kot iz [0°, 180°) s tan α = k (α ≠ 90°) in da je pri k > 0 kot pravokotnega trikotnika s pomikom d in dvigom kd (`EuclideanGeometry.angle` v ravnini). Kot med
premicama `kotMed` je po lekciji |α₂ − α₁| oz. 180° minus to; dokazano je, da je to manjši od kotov med smerema (1, k₁), (1, k₂), z navpično smerjo (0, 1) pa |90° − α|.
Koti v stopinjah so |točna − približek| < pol enote zadnjega mesta (meje arctan iz vrste, π iz pi_gt_d20, pi_lt_d20). Enote (m, dm, cm) so izpuščene, decimalna števila so točna.
Ni v Leanu: risbe in simulacija; uporaba računala (tipka tan⁻¹, način DEG/RAD; dokazano je arctan 0,08 ≈ 0,08 v radianih in kot obrnjenega razmerja); gole
definicije oblik (y = kx + n, ax + by + c = 0) in poimenovanja; postopki, navodila, besedila nalog, vprašanja, ponujeni odgovori in točkovanje; vsota kotov v trikotniku
kot izrek (Primer 3, korak 5: dokazano je ujemanje kotov π − arctan 0,75 − arctan 0,5 = π − arctan 2); izbira topega kota pri slemenu s slike; zgodbe.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.EnacbePremiceInKotMedPremicama

open Real Finset

/-! ## Pomožno: meje za arctan in stopinje -/

/-- Pomožno: za 0 ≤ x < 1 delne vsote vrste za arctan (sodo število členov spodaj, liho zgoraj) omejujejo arctan x.
pomozno – orodje (meje arctan iz delnih vsot vrste) -/
theorem arctan_meje (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 1) (k : ℕ) : ∑ i ∈ range (2 * k), (-1) ^ i * (x ^ (2 * i + 1) / ((2 * i + 1 : ℕ) : ℝ)) ≤ arctan x ∧
    arctan x ≤ ∑ i ∈ range (2 * k + 1), (-1) ^ i * (x ^ (2 * i + 1) / ((2 * i + 1 : ℕ) : ℝ)) := by
  have hs := Real.hasSum_arctan (x := x) (by rw [Real.norm_eq_abs, abs_lt]; constructor <;> linarith); have ht := hs.tendsto_sum_nat
  simp only [mul_div_assoc] at ht; have hfa : Antitone (fun i : ℕ => x ^ (2 * i + 1) / ((2 * i + 1 : ℕ) : ℝ)) := by
    refine antitone_nat_of_succ_le (fun i => ?_)
    apply div_le_div₀ (pow_nonneg h0 _) (pow_le_pow_of_le_one h0 h1.le (by omega)) (by positivity)
    exact_mod_cast (by omega : 2 * i + 1 ≤ 2 * (i + 1) + 1)
  exact ⟨hfa.alternating_series_le_tendsto ht k, hfa.tendsto_le_alternating_series ht k⟩

/-- Predpostavki `arctan_meje` se dasta izpolniti (x = 1/2). -/
example : (0:ℝ) ≤ 1 / 2 ∧ (1:ℝ) / 2 < 1 := by norm_num

/-- Pomožno: iz L ≤ a ≤ U in mej za π sledi |a·180/π − D| < e.
pomozno – orodje (pretvorba mej v stopinje z mejami za π) -/
theorem stopinje_iz_mej {a L U D e : ℝ} (hL : L ≤ a) (hU : a ≤ U) (he0 : 0 < e) (he : e ≤ D) (h1 : (D - e) * 3.14159265358979323847 < L * 180)
    (h2 : U * 180 < (D + e) * 3.14159265358979323846) : |a * 180 / π - D| < e := by
  have hp1 := Real.pi_gt_d20; have hp2 := Real.pi_lt_d20; have hπ := Real.pi_pos; rw [abs_sub_lt_iff]; constructor
  · have : a * 180 / π < D + e := by
      rw [div_lt_iff₀ hπ]; nlinarith
    linarith
  · have : D - e < a * 180 / π := by
      rw [lt_div_iff₀ hπ]; nlinarith
    linarith

/-- Predpostavke `stopinje_iz_mej` se dajo izpolniti (a = L = U = π/4, D = 45, e = 1). -/
example : (0:ℝ) < 1 ∧ (1:ℝ) ≤ 45 ∧ (45 - 1 : ℝ) * 3.14159265358979323847 < π / 4 * 180 ∧ π / 4 * 180 < (45 + 1 : ℝ) * 3.14159265358979323846 := by
  have hp1 := Real.pi_gt_d20; have hp2 := Real.pi_lt_d20; refine ⟨by norm_num, by norm_num, by nlinarith, by nlinarith⟩

/-- Pomožno: za x > 0 je arctan(1/x) v stopinjah 90° minus arctan x v stopinjah.
pomozno – orodje (arctan(1/x) = 90° − arctan x); trditev lekcije je v izreku napaka_rad -/
theorem stop_inv (x : ℝ) (hx : 0 < x) : arctan x⁻¹ * 180 / π = 90 - arctan x * 180 / π := by
  rw [arctan_inv_of_pos hx]; have := Real.pi_pos.ne'
  field_simp; ring

/-- Predpostavka `stop_inv` se da izpolniti (x = 2). -/
example : (0:ℝ) < 2 := by norm_num

/-- Pomožno: arctan 0,75 ≈ 36,87°.
pomozno – numerična ocena (orodje za izreke r6_075, p3_preizkus) -/
theorem st_075 : |arctan 0.75 * 180 / π - 36.87| < 0.005 := by
  obtain ⟨hL, hU⟩ := arctan_meje 0.75 (by norm_num) (by norm_num) 6
  refine stopinje_iz_mej hL hU (by norm_num) (by norm_num) ?_ ?_ <;> norm_num [Finset.sum_range_succ]

/-- Pomožno: arctan 0,5 ≈ 26,57°.
pomozno – numerična ocena (orodje za p3_preizkus) -/
theorem st_05 : |arctan 0.5 * 180 / π - 26.57| < 0.005 := by
  obtain ⟨hL, hU⟩ := arctan_meje 0.5 (by norm_num) (by norm_num) 5
  refine stopinje_iz_mej hL hU (by norm_num) (by norm_num) ?_ ?_ <;> norm_num [Finset.sum_range_succ]

/-- Pomožno: arctan 0,8 ≈ 38,66°.
pomozno – numerična ocena (orodje za m2_b) -/
theorem st_08 : |arctan 0.8 * 180 / π - 38.66| < 0.005 := by
  obtain ⟨hL, hU⟩ := arctan_meje 0.8 (by norm_num) (by norm_num) 8
  refine stopinje_iz_mej hL hU (by norm_num) (by norm_num) ?_ ?_ <;> norm_num [Finset.sum_range_succ]

/-- Pomožno: arctan(1/3) ≈ 18,43°.
pomozno – numerična ocena (orodje) -/
theorem st_13 : |arctan (1 / 3) * 180 / π - 18.43| < 0.005 := by
  obtain ⟨hL, hU⟩ := arctan_meje (1 / 3) (by norm_num) (by norm_num) 4
  refine stopinje_iz_mej hL hU (by norm_num) (by norm_num) ?_ ?_ <;> norm_num [Finset.sum_range_succ]

/-- Pomožno: arctan(6/13) ≈ 24,78°.
pomozno – numerična ocena (orodje) -/
theorem st_613 : |arctan (6 / 13) * 180 / π - 24.78| < 0.005 := by
  obtain ⟨hL, hU⟩ := arctan_meje (6 / 13) (by norm_num) (by norm_num) 5
  refine stopinje_iz_mej hL hU (by norm_num) (by norm_num) ?_ ?_ <;> norm_num [Finset.sum_range_succ]

/-- Pomožno: arctan(1/8) ≈ 7,125°.
pomozno – numerična ocena (orodje za kot z obrnjenim razmerjem) -/
theorem st_18 : |arctan (1 / 8) * 180 / π - 7.13| < 0.005 := by
  obtain ⟨hL, hU⟩ := arctan_meje (1 / 8) (by norm_num) (by norm_num) 4
  refine stopinje_iz_mej hL hU (by norm_num) (by norm_num) ?_ ?_ <;> norm_num [Finset.sum_range_succ]

/-- Pomožno: pretvorba |90 − a − D| < e iz |a − (90 − D)| < e.
pomozno – orodje (preoblikovanje absolutne vrednosti) -/
theorem abs_komplement {a D e : ℝ} (h : |a - (90 - D)| < e) : |90 - a - D| < e := by rw [abs_sub_lt_iff] at h ⊢; constructor <;> linarith

/-- Predpostavka `abs_komplement` se da izpolniti (a = 30, D = 60, e = 1). -/
example : |(30:ℝ) - (90 - 60)| < 1 := by norm_num

/-! ## Premice kot množice točk -/

/-- Eksplicitna oblika: premica y = kx + n. -/
def eks (k n : ℝ) : Set (ℝ × ℝ) := {p | p.2 = k * p.1 + n}
/-- Splošna oblika: ax + by + c = 0 (premica, kadar a in b nista oba 0). -/
def spl (a b c : ℝ) : Set (ℝ × ℝ) := {p | a * p.1 + b * p.2 + c = 0}
/-- Odsekovna oblika: x/m + y/n = 1 (za m, n ≠ 0). -/
def ods (m n : ℝ) : Set (ℝ × ℝ) := {p | p.1 / m + p.2 / n = 1}
/-- Oblika s točko: y − y₁ = k(x − x₁). -/
def stocko (k x₁ y₁ : ℝ) : Set (ℝ × ℝ) := {p | p.2 - y₁ = k * (p.1 - x₁)}
/-- Navpična premica x = c. -/
def navp (c : ℝ) : Set (ℝ × ℝ) := {p | p.1 = c}
/-- Os x: točke z y = 0. -/
def osX : Set (ℝ × ℝ) := {p | p.2 = 0}
/-- Os y: točke z x = 0. -/
def osY : Set (ℝ × ℝ) := {p | p.1 = 0}
/-- Premici sta vzporedni: sovpadata ali nimata skupne točke. -/
def Vzp (p q : Set (ℝ × ℝ)) : Prop := p = q ∨ p ∩ q = ∅

/-- Premici sta pravokotni: vsak premik po prvi ima z vsakim premikom po drugi skalarni produkt 0. -/
def Prav (p q : Set (ℝ × ℝ)) : Prop := ∀ A ∈ p, ∀ B ∈ p, ∀ C ∈ q, ∀ D ∈ q,
  (B.1 - A.1) * (D.1 - C.1) + (B.2 - A.2) * (D.2 - C.2) = 0

/-- Pomožno: pripadnost točke premici v eksplicitni obliki.
pomozno – orodje (razvije definicijo) -/
theorem v_eks (k n x y : ℝ) : (x, y) ∈ eks k n ↔ y = k * x + n := Iff.rfl

/-- Pomožno: pripadnost točke premici v splošni obliki.
pomozno – orodje (razvije definicijo) -/
theorem v_spl (a b c x y : ℝ) : (x, y) ∈ spl a b c ↔ a * x + b * y + c = 0 := Iff.rfl

/-- Pomožno: pripadnost točke premici v odsekovni obliki, brez ulomkov.
pomozno – orodje (odprava ulomkov pri m, n ≠ 0) -/
theorem v_ods (m n x y : ℝ) (hm : m ≠ 0) (hn : n ≠ 0) : (x, y) ∈ ods m n ↔ n * x + m * y = m * n := by
  change x / m + y / n = 1 ↔ _
  rw [div_add_div _ _ hm hn, div_eq_one_iff_eq (mul_ne_zero hm hn), mul_comm x n]

/-- Pomožno: k in n sta s premico natanko določena.
pomozno – orodje (enoličnost eksplicitne oblike) -/
theorem eks_inj (k n k' n' : ℝ) : eks k n = eks k' n' ↔ k = k' ∧ n = n' := by
  constructor
  · intro h; have a : ((0:ℝ), n) ∈ eks k' n' := by rw [← h, v_eks]; ring
    have b : ((1:ℝ), k + n) ∈ eks k' n' := by rw [← h, v_eks]; ring
    rw [v_eks] at a b; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; rfl

/-- Pomožno: pri b ≠ 0 je ax + by + c = 0 ista premica kot y = (−a/b)x + (−c/b).
pomozno – orodje (splošna oblika v eksplicitno, kot množici točk) -/
theorem spl_eks (a b c : ℝ) (hb : b ≠ 0) : spl a b c = eks (-a / b) (-c / b) := by
  ext ⟨x, y⟩; rw [v_spl, v_eks]; constructor
  · intro h; field_simp; linarith
  · intro h; rw [h]; field_simp; ring

/-- Pomožno: navpična premica ni enaka nobeni premici y = kx + n.
pomozno – orodje (navpična premica nima eksplicitne oblike) -/
theorem navp_ne_eks (c k n : ℝ) : navp c ≠ eks k n := by
  intro h; have a : (c, k * c + n + 1) ∈ eks k n := by rw [← h]; rfl
  rw [v_eks] at a; linarith

/-- Pomožno: presečišči premice y = kx + n z osjo y in (pri k ≠ 0) z osjo x.
pomozno – orodje (presečišči kot množici) -/
theorem eks_osY (k n : ℝ) : eks k n ∩ osY = {(0, n)} := by
  ext ⟨x, y⟩; simp only [Set.mem_inter_iff, v_eks, osY, Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq]; constructor
  · rintro ⟨h, rfl⟩; exact ⟨rfl, by linarith⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨by ring, rfl⟩

/-- Pomožno: presečišči premice x/m + y/n = 1 z osema.
pomozno – orodje (odseka kot množici) -/
theorem ods_osi (m n : ℝ) (hm : m ≠ 0) (hn : n ≠ 0) : ods m n ∩ osX = {(m, 0)} ∧ ods m n ∩ osY = {(0, n)} := by
  constructor <;> ext ⟨x, y⟩ <;>
    simp only [Set.mem_inter_iff, v_ods m n _ _ hm hn, osX, osY, Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq]
  · constructor
    · rintro ⟨h, rfl⟩; exact ⟨mul_left_cancel₀ hn (by linarith), rfl⟩
    · rintro ⟨rfl, rfl⟩; exact ⟨by ring, rfl⟩
  · constructor
    · rintro ⟨h, rfl⟩; exact ⟨rfl, mul_left_cancel₀ hm (by linarith)⟩
    · rintro ⟨rfl, rfl⟩; exact ⟨by ring, rfl⟩

/-- Pomožno: premica skozi točki z x₁ ≠ x₂ ima natanko k = (y₂ − y₁)/(x₂ − x₁), n = y₁ − kx₁.
pomozno – orodje (enačbi za k in n iz dveh točk) -/
theorem skozi_tocki (k n x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) :
    ((x₁, y₁) ∈ eks k n ∧ (x₂, y₂) ∈ eks k n) ↔ (k = (y₂ - y₁) / (x₂ - x₁) ∧ n = y₁ - k * x₁) := by
  have hx : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  simp only [v_eks]; rw [eq_div_iff hx]; constructor
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩

/-- Pomožno: premici y = k₁x + n₁ in y = k₂x + n₂ sta vzporedni natanko pri k₁ = k₂.
pomozno – orodje (vzporednost s smernima koeficientoma) -/
theorem vzp_eks (k₁ n₁ k₂ n₂ : ℝ) : Vzp (eks k₁ n₁) (eks k₂ n₂) ↔ k₁ = k₂ := by
  constructor
  · rintro (h | h)
    · exact ((eks_inj _ _ _ _).mp h).1
    · by_contra hk; have hd : k₁ - k₂ ≠ 0 := sub_ne_zero.mpr hk
      have hc : (n₂ - n₁) / (k₁ - k₂) * (k₁ - k₂) = n₂ - n₁ := div_mul_cancel₀ _ hd
      have hm : ((n₂ - n₁) / (k₁ - k₂), k₁ * ((n₂ - n₁) / (k₁ - k₂)) + n₁) ∈ eks k₁ n₁ ∩ eks k₂ n₂ :=
        ⟨rfl, by rw [v_eks]; linear_combination hc⟩
      rw [h] at hm; exact hm
  · rintro rfl; rcases eq_or_ne n₁ n₂ with rfl | hn
    · exact Or.inl rfl
    · right; ext ⟨x, y⟩; simp only [Set.mem_inter_iff, v_eks, Set.mem_empty_iff_false, iff_false, not_and]; intro h1 h2; exact hn (by linarith)

/-- Pomožno: premici y = k₁x + n₁ in y = k₂x + n₂ sta pravokotni natanko pri k₁k₂ = −1.
pomozno – orodje (pravokotnost s smernima koeficientoma) -/
theorem prav_eks (k₁ n₁ k₂ n₂ : ℝ) : Prav (eks k₁ n₁) (eks k₂ n₂) ↔ k₁ * k₂ = -1 := by
  constructor
  · intro h
    have := h (0, n₁) (by rw [v_eks]; ring) (1, k₁ + n₁) (by rw [v_eks]; ring) (0, n₂) (by rw [v_eks]; ring)
      (1, k₂ + n₂) (by rw [v_eks]; ring)
    simp only at this; linarith
  · rintro h ⟨a, a'⟩ hA ⟨b, b'⟩ hB ⟨c, c'⟩ hC ⟨d, d'⟩ hD; rw [v_eks] at hA hB hC hD; simp only; rw [hA, hB, hC, hD]
    linear_combination (b - a) * (d - c) * h

/-! ## Uvod -/

/-- Zakaj se tega učimo, Razlaga 6 (hitri preizkus): cesta 12 % ima k = 12/100 = 0,12 (≈ 6,84°), klančina k = 0,6/4 = 0,15 (≈ 8,53°), ki je bolj strma (večji naklonski kot).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#uvod
besedilo: »$\tan^{-1} 0{,}12 \approx 6{,}84^\circ$; klančina v garažo ima $k = \dfrac{0{,}6}{4} = 0{,}15$ in $\alpha \approx 8{,}53^\circ$, torej je bolj strma.« -/
theorem uvod : (12:ℝ) / 100 = 0.12 ∧ (0.6:ℝ) / 4 = 0.15 ∧ arctan 0.12 < arctan 0.15 ∧
    |arctan 0.12 * 180 / π - 6.84| < 0.005 ∧ |arctan 0.15 * 180 / π - 8.53| < 0.005 := by
  refine ⟨by norm_num, by norm_num, arctan_strictMono (by norm_num), ?_, ?_⟩
  · obtain ⟨hL, hU⟩ := arctan_meje 0.12 (by norm_num) (by norm_num) 2
    refine stopinje_iz_mej hL hU (by norm_num) (by norm_num) ?_ ?_ <;> norm_num [Finset.sum_range_succ]
  · obtain ⟨hL, hU⟩ := arctan_meje 0.15 (by norm_num) (by norm_num) 2
    refine stopinje_iz_mej hL hU (by norm_num) (by norm_num) ?_ ?_ <;> norm_num [Finset.sum_range_succ]

/-! ## Razlaga 1–4: oblike enačbe premice -/

/-- Razlaga 1: k je sprememba y pri povečanju x za 1, premica y = kx + n seka os y natanko v (0, n).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#eksplicitna
besedilo: »$k$ smerni koeficient (za koliko se $y$ spremeni, ko se $x$ poveča za $1$), $n$ pa začetna vrednost: premica seka os $y$ v točki $(0, n)$« -/
theorem eksplicitna (k n : ℝ) : (∀ x y : ℝ, (x, y) ∈ eks k n → (x + 1, y + k) ∈ eks k n) ∧
    eks k n ∩ osY = {(0, n)} := ⟨fun x y h => by rw [v_eks] at h ⊢; rw [h]; ring, eks_osY k n⟩
/-- Predpostavka trditve `eksplicitna` se da izpolniti (y = −2x + 5, točka (0, 5)). -/
example := (eksplicitna (-2) 5).1 0 5 (by rw [v_eks]; norm_num)

/-- Razlaga 1, hitri preizkus: premica y = −2x + 5 seka os y natanko v točki (0, 5).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r1-tocka
besedilo: »premica $y = -2x + 5$ seka os $y$? (V točki $(0, 5)$.)« -/
theorem r1_tocka : eks (-2) 5 ∩ osY = {(0, 5)} := eks_osY (-2) 5

/-- Razlaga 1, hitri preizkus: y = −2x + 5 seka os y v (0, 5).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r1-preizkus
besedilo: »V točki $(0, 5)$.« -/
theorem r1_preizkus : (-2:ℝ) * 0 + 5 = 5 := by norm_num

/-- Razlaga 2: y = 2x + 3 ⇔ 2x − y + 3 = 0.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r2-splosna
besedilo: »Premica $y = 2x + 3$ ima splošno obliko $2x - y + 3 = 0$.« -/
theorem r2_splosna (x y : ℝ) : y = 2 * x + 3 ↔ 2 * x - y + 3 = 0 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Razlaga 2, Povzetek: pri b ≠ 0 je ax + by + c = 0 ⇔ y = kx + n s k = −a/b, n = −c/b.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#splosna-v-eksplicitno
besedilo: »Če je $b \neq 0$, dobimo $k = -\dfrac{a}{b}$ in $n = -\dfrac{c}{b}$.« -/
theorem splosna_v_eksplicitno (a b c x y : ℝ) (hb : b ≠ 0) : a * x + b * y + c = 0 ↔ y = -a / b * x + -c / b := by
  constructor
  · intro h; field_simp; linarith
  · intro h; rw [h]; field_simp; ring

/-- Predpostavka `splosna_v_eksplicitno` se da izpolniti (b = −4). -/
example := splosna_v_eksplicitno 3 (-4) 12 0 3 (by norm_num)

/-- Razlaga 2, hitri preizkus: pri 6x + 2y − 1 = 0 je k = −6/2 = −3.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r2-preizkus
besedilo: »$k = -\dfrac{6}{2} = -3$.« -/
theorem r2_preizkus (x y : ℝ) : (6 * x + 2 * y - 1 = 0 ↔ y = -3 * x + 1 / 2) ∧ -(6:ℝ) / 2 = -3 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Razlaga 2: pri b = 0 je npr. x − 4 = 0 ⇔ x = 4 (navpična premica); ta premica nima eksplicitne oblike.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#navpicna
besedilo: »Če je $b = 0$, ostane npr. $x - 4 = 0$, torej $x = 4$. To je **navpična premica** skozi vse točke z absciso $4$. Eksplicitne oblike nima« -/
theorem navpicna (x : ℝ) : (x - 4 = 0 ↔ x = 4) ∧ ¬ ∃ k n : ℝ, ∀ x y : ℝ, (x - 4 = 0 ↔ y = k * x + n) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_⟩; rintro ⟨k, n, h⟩; have h1 := (h 4 (k * 4 + n)).mpr rfl
  have h2 := (h 4 (k * 4 + n + 1)).mp h1; linarith

/-- Bolj natančno: splošna oblika zajame tudi navpično premico x = c (1·x + 0·y − c = 0).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#splosna-navpicna
besedilo: »Pri $b = 0$ je premica **navpična**, $x = \text{konst.}$« -/
theorem splosna_navpicna (c x y : ℝ) : 1 * x + 0 * y + (-c) = 0 ↔ x = c := ⟨fun h => by linarith, fun h => by rw [h]; ring⟩

/-- Razlaga 3: premica skozi (m, 0) in (0, n) (m, n ≠ 0) je ena sama, njena enačba je x/m + y/n = 1.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#odsekovna
besedilo: »$$\frac{x}{m} + \frac{y}{n} = 1$$« -/
theorem odsekovna (m n : ℝ) (hm : m ≠ 0) (hn : n ≠ 0) (k t : ℝ) : ((m, (0:ℝ)) ∈ eks k t ∧ ((0:ℝ), n) ∈ eks k t) ↔ eks k t = ods m n := by
  constructor
  · rintro ⟨h1, h2⟩; rw [v_eks] at h1 h2; have ht : t = n := by linarith
    subst ht; ext ⟨x, y⟩; rw [v_eks, v_ods m t x y hm hn]; constructor
    · intro h; rw [h]; linear_combination -x * h1
    · intro h; exact mul_left_cancel₀ hm (by linear_combination h + x * h1)
  · intro h; rw [h, v_ods m n _ _ hm hn, v_ods m n _ _ hm hn]; constructor <;> ring
/-- Predpostavki trditve `odsekovna` se dasta izpolniti (premica 2x + 3y = 6: m = 3, n = 2). -/
example := (odsekovna 3 2 (by norm_num) (by norm_num) (-2 / 3) 2).mp ⟨by rw [v_eks]; norm_num, by rw [v_eks]; norm_num⟩

/-- Razlaga 3, Pogoste napake 2: 2x + 3y = 6 seka osi pri x = 3, y = 2 in je 2x + 3y = 6 ⇔ x/3 + y/2 = 1; x/2 + y/3 = 1 ni ista premica ((3, 0) je na prvi, ne na drugi).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r3-odseki
besedilo: »Premica $2x + 3y = 6$ seka os $x$ pri $x = 3$ (vstavi $y = 0$) in os $y$ pri $y = 2$ (vstavi $x = 0$). Ti števili sta **odseka** na oseh. Če enačbo delimo s $6$, dobimo $\dfrac{x}{3} + \dfrac{y}{2} = 1$.« -/
theorem r3_odseki (x y : ℝ) : ((2:ℝ) * 3 + 3 * 0 = 6 ∧ (2:ℝ) * 0 + 3 * 2 = 6) ∧
    (2 * x + 3 * y = 6 ↔ x / 3 + y / 2 = 1) ∧ ¬ ((3:ℝ) / 2 + 0 / 3 = 1) := ⟨by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Razlaga 3, Ustno 1: premica x/m + y/n = 1 (m, n ≠ 0) seka osi v (m, 0) in (0, n).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#odsekovna-tocki
besedilo: »Odsekovna oblika $\dfrac{x}{m} + \dfrac{y}{n} = 1$ pove odseka na oseh, saj premica seka osi v točkah $(m, 0)$ in $(0, n)$.« -/
theorem odsekovna_tocki (m n : ℝ) (hm : m ≠ 0) (hn : n ≠ 0) : m / m + 0 / n = 1 ∧ 0 / m + n / n = 1 := by rw [div_self hm, div_self hn]; simp

/-- Predpostavki `odsekovna_tocki` se dasta izpolniti (m = 3, n = 2). -/
example := odsekovna_tocki 3 2 (by norm_num) (by norm_num)

/-- Razlaga 3, Ustno 1, Bolj natančno: če je premica ax + by + c = 0 v odsekovni obliki x/m + y/n = 1 (m, n ≠ 0), potem a ≠ 0, b ≠ 0 in c ≠ 0: premica skozi izhodišče (c = 0) in premica, vzporedna osi (a = 0 ali b = 0), te oblike nimata.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#odsekovna-pogoji
besedilo: »Premica skozi izhodišče in premica, vzporedna kateri od osi, te oblike nimata.« -/
theorem odsekovna_pogoji (a b c m n : ℝ) (hm : m ≠ 0) (hn : n ≠ 0)
    (h : ∀ x y : ℝ, a * x + b * y + c = 0 ↔ x / m + y / n = 1) : a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0 := by
  have e1 := (h m 0).mpr (by rw [div_self hm]; simp); have e2 := (h 0 n).mpr (by rw [div_self hn]; simp); have hc : c ≠ 0 := by
    intro hc; have := (h 0 0).mp (by rw [hc]; ring)
    simp at this
  refine ⟨fun ha => ?_, fun hb => ?_, hc⟩
  · rw [ha] at e1; exact hc (by linarith)
  · rw [hb] at e2; exact hc (by linarith)

/-- Predpostavke `odsekovna_pogoji` se dajo izpolniti (2x + 3y − 6 = 0, m = 3, n = 2). -/
example := odsekovna_pogoji 2 3 (-6) 3 2 (by norm_num) (by norm_num) (fun x y => ⟨fun h => by linarith, fun h => by linarith⟩)

/-- Razlaga 3, hitri preizkus: x/(−5) + y/4 = 1 seka osi v (−5, 0) in (0, 4).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r3-preizkus
besedilo: »V točkah $(-5, 0)$ in $(0, 4)$.« -/
theorem r3_preizkus : (-5:ℝ) / (-5) + 0 / 4 = 1 ∧ (0:ℝ) / (-5) + 4 / 4 = 1 := by norm_num

/-- Razlaga 4, Povzetek: premica y − y₁ = k(x − x₁) gre skozi T(x₁, y₁) in je y = kx + (y₁ − kx₁).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#skozi-tocko
besedilo: »Če vstaviš točko $T$ ($x = x_1$, $y = y_1$), je leva stran $0$ in desna tudi, zato premica res gre skozi $T$.« -/
theorem skozi_tocko (k x₁ y₁ x y : ℝ) : (y₁ - y₁ = k * (x₁ - x₁)) ∧
    (y - y₁ = k * (x - x₁) ↔ y = k * x + (y₁ - k * x₁)) := ⟨by ring, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Razlaga 4: y − y₁ = k(x − x₁) je premica s smernim koeficientom k skozi T(x₁, y₁), in to edina taka.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#skozi-t
besedilo: »$y - y_1 = k(x - x_1)$« -/
theorem skozi_t (k x₁ y₁ : ℝ) : stocko k x₁ y₁ = eks k (y₁ - k * x₁) ∧ ∀ n, (x₁, y₁) ∈ eks k n ↔ eks k n = stocko k x₁ y₁ := by
  have e : stocko k x₁ y₁ = eks k (y₁ - k * x₁) := by
    ext ⟨x, y⟩; change y - y₁ = k * (x - x₁) ↔ y = k * x + (y₁ - k * x₁)
    constructor <;> intro h <;> linarith
  refine ⟨e, fun n => ?_⟩; rw [e, eks_inj, v_eks]; exact ⟨fun h => ⟨rfl, by linarith⟩, fun h => by linarith [h.2]⟩

/-- Razlaga 4, hitri preizkus: skozi T(1, 4) s k = 3: y − 4 = 3(x − 1) ⇔ y = 3x + 1.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r4-preizkus
besedilo: »$y - 4 = 3(x - 1)$, torej $y = 3x + 1$.« -/
theorem r4_preizkus (x y : ℝ) : y - 4 = 3 * (x - 1) ↔ y = 3 * x + 1 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Razlaga 4 (premica skozi dve točki): pri x₁ ≠ x₂ gre premica y − y₁ = k(x − x₁) s k = (y₂ − y₁)/(x₂ − x₁) skozi obe točki.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#dve-tocki
besedilo: »Pri dveh točkah najprej izračunaš $k = \dfrac{y_2 - y_1}{x_2 - x_1}$, nato uporabiš eno od točk.« -/
theorem dve_tocki (x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) : y₁ - y₁ = (y₂ - y₁) / (x₂ - x₁) * (x₁ - x₁) ∧ y₂ - y₁ = (y₂ - y₁) / (x₂ - x₁) * (x₂ - x₁) := by
  have hd : x₂ - x₁ ≠ 0 := sub_ne_zero.mpr (Ne.symm h)
  exact ⟨by ring, by rw [div_mul_cancel₀ _ hd]⟩

/-- Predpostavka `dve_tocki` se da izpolniti (x₁ = 1, x₂ = 3). -/
example := dve_tocki 1 2 3 10 (by norm_num)

/-- Razlaga 4: pri x₁ = x₂ in y₁ ≠ y₂ nobena premica y = kx + n ne gre skozi obe točki (premica je navpična, x = x₁).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#dve-tocki-navpicna
besedilo: »Če je $x_1 = x_2$, je premica navpična: $x = x_1$.« -/
theorem dve_tocki_navpicna (x₁ y₁ x₂ y₂ : ℝ) (h : x₁ = x₂) (hy : y₁ ≠ y₂) :
    ¬ ∃ k n : ℝ, y₁ = k * x₁ + n ∧ y₂ = k * x₂ + n := by rintro ⟨k, n, h1, h2⟩; subst h; exact hy (h1.trans h2.symm)

/-- Predpostavki `dve_tocki_navpicna` se dasta izpolniti (x₁ = x₂ = 2, y₁ = 1, y₂ = 5). -/
example := dve_tocki_navpicna 2 1 2 5 rfl (by norm_num)

/-! ## Razlaga 5: vzporednost in pravokotnost -/

/-- Razlaga 5 (vzporedni): pri k₁ ≠ k₂ se premici y = k₁x + n₁, y = k₂x + n₂ sekata v natanko eni točki.
pomozno – lekcija pove le, da sta vzporedni premici enako strmi; da se pri k₁ ≠ k₂ sekata v natanko eni točki, ne pove -/
theorem nevzporedni (k₁ n₁ k₂ n₂ : ℝ) (hk : k₁ ≠ k₂) : ∃! x : ℝ, k₁ * x + n₁ = k₂ * x + n₂ := by
  have hd : k₁ - k₂ ≠ 0 := sub_ne_zero.mpr hk
  refine ⟨(n₂ - n₁) / (k₁ - k₂), ?_, fun y hy => ?_⟩
  · have hc : (n₂ - n₁) / (k₁ - k₂) * (k₁ - k₂) = n₂ - n₁ := div_mul_cancel₀ _ hd
    linear_combination hc
  · rw [eq_div_iff hd]; linear_combination hy

/-- Predpostavka `nevzporedni` se da izpolniti (k₁ = 2, k₂ = −1). -/
example : (2:ℝ) ≠ -1 := by norm_num

/-- Razlaga 5 (vzporedni): pri k₁ = k₂ in n₁ ≠ n₂ premici nimata skupne točke.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#vzporedni
besedilo: »Nenavpični premici sta vzporedni, kadar imata enaka smerna koeficienta, $k_1 = k_2$, saj sta enako strmi.« -/
theorem vzporedni (k n₁ n₂ : ℝ) (hn : n₁ ≠ n₂) : ∀ x : ℝ, k * x + n₁ ≠ k * x + n₂ := fun x h => hn (by linarith)

/-- Predpostavka `vzporedni` se da izpolniti (n₁ = 1, n₂ = −3). -/
example := vzporedni 2 1 (-3) (by norm_num)

/-- Razlaga 5 (pravokotni): smerna vektorja (1, k₁) in (1, k₂) sta pravokotna (skalarni produkt 0) natanko tedaj, ko je k₁k₂ = −1.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#pravokotni-vektorja
besedilo: »Pravokotni premici pa imata smerna koeficienta, katerih produkt je $-1$: $$k_1 \cdot k_2 = -1$$« -/
theorem pravokotni_vektorja (k₁ k₂ : ℝ) : 1 * 1 + k₁ * k₂ = 0 ↔ k₁ * k₂ = -1 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Razlaga 5: premici y = k₁x + n₁ in y = k₂x + n₂ sta pravokotni natanko tedaj, ko je k₁·k₂ = −1.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#pravokotni
besedilo: »$k_1 \cdot k_2 = -1$« -/
theorem pravokotni (k₁ n₁ k₂ n₂ : ℝ) : Prav (eks k₁ n₁) (eks k₂ n₂) ↔ k₁ * k₂ = -1 := prav_eks k₁ n₁ k₂ n₂

/-- Razlaga 5: navpična premica je pravokotna na vsako vodoravno.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#navpicna-vodoravna
besedilo: »Izjema: navpična premica $x = \text{konst.}$ je pravokotna na vsako vodoravno premico $y = n$.« -/
theorem navpicna_vodoravna (c n : ℝ) : Prav (navp c) (eks 0 n) := by
  rintro ⟨a, a'⟩ hA ⟨b, b'⟩ hB ⟨u, u'⟩ hC ⟨v, v'⟩ hD; have h1 : a = c := hA
  have h2 : b = c := hB
  rw [v_eks] at hC hD; simp only; rw [h1, h2, hC, hD]; ring

/-- Razlaga 5: y = 2x je pravokotna na y = −½x + 4 (2·(−½) = −1); navpična smer (0, 1) je pravokotna na vodoravno (1, 0).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r5-primer
besedilo: »Premica $y = 2x$ je torej pravokotna na $y = -\dfrac{1}{2}x + 4$, ker je $2 \cdot \left(-\dfrac{1}{2}\right) = -1$.« -/
theorem r5_primer : (2:ℝ) * (-(1 / 2)) = -1 ∧ (0:ℝ) * 1 + 1 * 0 = 0 := by norm_num

/-- Razlaga 5, Premisli: pravokotnica na k = 3 ima k₂ = −1/3 (3·(−1/3) = −1); pri −3 bi bil produkt −9.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r5-premisli
besedilo: »$k_2 = -\dfrac{1}{3}$, saj $3 \cdot \left(-\dfrac{1}{3}\right) = -1$. Pri $-3$ bi bil produkt $-9$« -/
theorem r5_premisli (k₂ : ℝ) : (3 * k₂ = -1 ↔ k₂ = -1 / 3) ∧ (3:ℝ) * (-3) = -9 :=
  ⟨⟨fun h => by linarith, fun h => by subst h; norm_num⟩, by norm_num⟩

/-- Ponovitev, Pogoste napake 3, Bolj natančno: pravokotnica ima k₂ = −1/k₁ (k₁ ≠ 0), ker je k₁·(−1/k₁) = −1; zasuk stopnice (1, k) za 90° je (−k, 1) s smernim koeficientom 1/(−k) = −1/k.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#pravokotnica
besedilo: »Nova premica ima torej smerni koeficient $\dfrac{1}{-k} = -\dfrac{1}{k}$, in res je $k \cdot \left(-\dfrac{1}{k}\right) = -1$.« -/
theorem pravokotnica (k : ℝ) (hk : k ≠ 0) : k * (-1 / k) = -1 ∧ 1 / (-k) = -1 / k ∧
    (1 * (-k) + k * 1 = 0) := by refine ⟨by field_simp, by rw [div_neg, neg_div], by ring⟩

/-- Predpostavka `pravokotnica` se da izpolniti (k = 2). -/
example := pravokotnica 2 (by norm_num)

/-- Pogoste napake 3: pravokotnica na k = 2 nima k = −2 ali ½ (2·(−2) = −4, 2·½ = 1), ampak −½.
pomozno – izrek preveri napako le na zgledu k = 2; lekcija navede splošen popravek k₂ = −1/k₁ -/
theorem napaka_pravokotnica : (2:ℝ) * (-2) ≠ -1 ∧ (2:ℝ) * (1 / 2) ≠ -1 ∧ (2:ℝ) * (-(1 / 2)) = -1 := by norm_num

/-! ## Razlaga 6: naklonski kot -/

/-- Naklonski kot premice s smernim koeficientom k: arctan k (k ≥ 0) oz. π + arctan k (k < 0). -/
noncomputable def naklon (k : ℝ) : ℝ := if 0 ≤ k then arctan k else π + arctan k

/-- Pomožno: pri k ≥ 0 je naklonski kot arctan k.
pomozno – orodje (naklonski kot pri k ≥ 0 po definiciji) -/
theorem naklon_nonneg {k : ℝ} (hk : 0 ≤ k) : naklon k = arctan k := by
  unfold naklon; split_ifs
  rfl

/-- Predpostavka `naklon_nonneg` se da izpolniti (k = 1). -/
example : (0:ℝ) ≤ 1 := by norm_num

/-- Pomožno: pri k < 0 je naklonski kot π + arctan k.
pomozno – orodje (naklonski kot pri k < 0 po definiciji) -/
theorem naklon_neg {k : ℝ} (hk : k < 0) : naklon k = π + arctan k := by
  unfold naklon; split_ifs with h
  · exact absurd hk (not_lt.mpr h)
  · rfl

/-- Predpostavka `naklon_neg` se da izpolniti (k = −1). -/
example : (-1:ℝ) < 0 := by norm_num

/-- Razlaga 6, Ustno 2, Povzetek: k = tan α.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#naklon-tan
besedilo: »In to razmerje je ravno smerni koeficient: $$k = \tan\alpha$$« -/
theorem naklon_tan (k : ℝ) : tan (naklon k) = k := by
  unfold naklon
  split_ifs
  · exact tan_arctan k
  · rw [add_comm, tan_add_pi, tan_arctan]

/-- Razlaga 6: 0° ≤ α < 180°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#naklon-meje
besedilo: »Kot $\alpha$, ki ga premica oklepa s pozitivnim delom osi $x$, je **naklonski kot**; velja $0^\circ \le \alpha < 180^\circ$.« -/
theorem naklon_meje (k : ℝ) : 0 ≤ naklon k ∧ naklon k < π := by
  have a1 := arctan_lt_pi_div_two k; have a2 := neg_pi_div_two_lt_arctan k; have hp := Real.pi_pos; unfold naklon
  split_ifs with h
  · exact ⟨arctan_nonneg.mpr h, by linarith⟩
  · have := arctan_lt_zero.mpr (lt_of_not_ge h)
    constructor <;> linarith

/-- Razlaga 6: pri naraščajoči premici (k > 0) je naklonski kot oster, pri padajoči (k < 0) top.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#naklon-oster-top
besedilo: »Pri naraščajoči premici je oster, pri padajoči top.« -/
theorem naklon_oster_top (k : ℝ) : (0 < k → naklon k < π / 2) ∧ (k < 0 → π / 2 < naklon k) := by
  have a1 := arctan_lt_pi_div_two k; have a2 := neg_pi_div_two_lt_arctan k; refine ⟨fun hk => ?_, fun hk => ?_⟩
  · rw [naklon_nonneg hk.le]; exact a1
  · rw [naklon_neg hk]; linarith
/-- Predpostavki trditve `naklon_oster_top` se dasta izpolniti (k = 2 in k = −2). -/
example := (naklon_oster_top 2).1 (by norm_num)
example := (naklon_oster_top (-2)).2 (by norm_num)

/-- Razlaga 6: naklonski kot je edini kot α ∈ [0, π), α ≠ π/2, s tan α = k.
pomozno – enoličnost kota s tan α = k na [0°, 180°) lekcija ne pove (orodje za definicijo naklonskega kota) -/
theorem naklon_enolicen (k α : ℝ) (h0 : 0 ≤ α) (h1 : α < π) (h2 : α ≠ π / 2) (ht : tan α = k) : α = naklon k := by
  have hp := Real.pi_pos; rcases lt_or_gt_of_ne h2 with h | h
  · have ha : arctan k = α := by rw [← ht]; exact arctan_tan (by linarith) h
    have hk : 0 ≤ k := arctan_nonneg.mp (by rw [ha]; exact h0)
    rw [naklon_nonneg hk, ha]
  · have htb : tan (α - π) = k := by rw [← tan_add_pi (α - π), sub_add_cancel, ht]
    have ha : arctan k = α - π := by rw [← htb]; exact arctan_tan (by linarith) (by linarith)
    have hk : k < 0 := arctan_lt_zero.mp (by rw [ha]; linarith)
    rw [naklon_neg hk, ha]; ring

/-- Predpostavke `naklon_enolicen` se dajo izpolniti (α = π/4, k = 1). -/
example : (0:ℝ) ≤ π / 4 ∧ π / 4 < π ∧ π / 4 ≠ π / 2 ∧ tan (π / 4) = 1 := by
  have hp := Real.pi_pos; exact ⟨by positivity, by linarith, by intro h; linarith, tan_pi_div_four⟩

/-- Pomožno: kot med smerema (1, k₁) in (1, k₂) v ravnini je |arctan k₂ − arctan k₁|.
pomozno – orodje (poveže geometrijski kot z arctan) -/
theorem kot_smeri (k₁ k₂ : ℝ) : InnerProductGeometry.angle (!₂[1, k₁] : EuclideanSpace ℝ (Fin 2)) !₂[1, k₂] = |arctan k₂ - arctan k₁| := by
  have a1 := arctan_lt_pi_div_two k₁; have a2 := neg_pi_div_two_lt_arctan k₁; have b1 := arctan_lt_pi_div_two k₂
  have b2 := neg_pi_div_two_lt_arctan k₂; have h : |arctan k₂ - arctan k₁| ≤ π := by rw [abs_le]; constructor <;> linarith
  rw [← arccos_cos (abs_nonneg _) h, cos_abs, cos_sub, cos_arctan, cos_arctan, sin_arctan, sin_arctan]; unfold InnerProductGeometry.angle; congr 1
  simp only [EuclideanSpace.norm_eq, Fin.sum_univ_two, PiLp.inner_apply]; simp; ring

/-- Pomožno: kot med navpično smerjo (0, 1) in smerjo (1, k) je 90° − arctan k.
pomozno – orodje (geometrijski kot z navpičnico) -/
theorem kot_navpicna (k : ℝ) : InnerProductGeometry.angle (!₂[0, 1] : EuclideanSpace ℝ (Fin 2)) !₂[1, k] = π / 2 - arctan k := by
  rw [arctan_eq_arcsin, ← arccos_eq_pi_div_two_sub_arcsin]; unfold InnerProductGeometry.angle; congr 1
  simp only [EuclideanSpace.norm_eq, Fin.sum_univ_two, PiLp.inner_apply]; simp

/-- Pomožno: v trikotniku A(x, y), C(x + d, y), B(x + d, y + kd) s pravim kotom pri C je kot pri A enak arctan k (k, d > 0).
pomozno – orodje (geometrijski naklonski kot v pravokotnem trikotniku) -/
theorem trikotnik (x y d k : ℝ) (hd : 0 < d) (hk : 0 < k) :
    EuclideanGeometry.angle (!₂[x + d, y] : EuclideanSpace ℝ (Fin 2)) !₂[x, y] !₂[x + d, y + k * d] = naklon k := by
  unfold EuclideanGeometry.angle; have e1 : (!₂[x + d, y] : EuclideanSpace ℝ (Fin 2)) -ᵥ !₂[x, y] = d • !₂[1, 0] := by
    ext i; fin_cases i <;> simp
  have e2 : (!₂[x + d, y + k * d] : EuclideanSpace ℝ (Fin 2)) -ᵥ !₂[x, y] = d • !₂[1, k] := by
    ext i; fin_cases i <;> simp [mul_comm]
  rw [e1, e2, InnerProductGeometry.angle_smul_left_of_pos _ _ hd, InnerProductGeometry.angle_smul_right_of_pos _ _ hd,
    kot_smeri, arctan_zero, sub_zero, abs_of_pos (arctan_pos.mpr hk), naklon_nonneg hk.le]

/-- Razlaga 6: na premici s k = 3/4 pridemo iz vsake točke za 4 v desno in 3 navzgor spet na premico.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#k-tri-cetrt
besedilo: »$k = \dfrac{3}{4}$ greš od točke na premici $4$ enote v desno in $3$ enote navzgor.« -/
theorem k_tri_cetrt (n x y : ℝ) : (x, y) ∈ eks (3 / 4) n ↔ (x + 4, y + 3) ∈ eks (3 / 4) n := by
  rw [v_eks, v_eks]; constructor <;> intro h <;> linarith

/-- Razlaga 6: v trikotniku A(0, 0), C(4t, 0), B(4t, 3t) (t > 0) je tangens kota pri A enak dvig/pomik = 3/4, za vsako velikost t.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#tangens-razmerje
besedilo: »Kateto nasproti kota $\alpha$ (dvig) delimo s kateto ob kotu $\alpha$ (pomik). To razmerje imenujemo **tangens** kota: $\tan\alpha = \dfrac{3}{4}$. Pri večjem trikotniku z enakim kotom se obe kateti povečata v istem razmerju, zato je tangens odvisen le od kota.« -/
theorem tangens_razmerje (t : ℝ) (ht : 0 < t) :
    tan (EuclideanGeometry.angle (!₂[4 * t, 0] : EuclideanSpace ℝ (Fin 2)) !₂[0, 0] !₂[4 * t, 3 * t]) = 3 / 4 ∧
    dist (!₂[4 * t, 0] : EuclideanSpace ℝ (Fin 2)) !₂[4 * t, 3 * t] / dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[4 * t, 0] = 3 / 4 := by
  constructor
  · have h := trikotnik 0 0 (4 * t) (3 / 4) (by linarith) (by norm_num)
    rw [show (0:ℝ) + 4 * t = 4 * t by ring, show (0:ℝ) + 3 / 4 * (4 * t) = 3 * t by ring] at h; rw [h, naklon_tan]
  · rw [EuclideanSpace.dist_eq, EuclideanSpace.dist_eq]; simp only [Fin.sum_univ_two, Real.dist_eq, sq_abs]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, sub_self, zero_sub, neg_sq, ne_eq, OfNat.ofNat_ne_zero,
      not_false_eq_true, zero_pow, zero_add, add_zero]
    rw [Real.sqrt_sq (by linarith), Real.sqrt_sq (by linarith)]; field_simp
/-- Predpostavka trditve `tangens_razmerje` se da izpolniti (t = 1, trikotnik s slike). -/
example := tangens_razmerje 1 (by norm_num)

/-- Razlaga 6: med koti 0° ≤ α < 180°, α ≠ 90°, je naklonski kot premice s smernim koeficientom k natanko tisti s tan α = k; pri k, d > 0 je to kot pravokotnega trikotnika s pomikom d in dvigom kd.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#k-tan
besedilo: »$$k = \tan\alpha$$« -/
theorem k_tan (k α : ℝ) (h0 : 0 ≤ α) (h1 : α < π) (h2 : α ≠ π / 2) : (k = tan α ↔ α = naklon k) ∧ (∀ x y d : ℝ, 0 < d → 0 < k →
    EuclideanGeometry.angle (!₂[x + d, y] : EuclideanSpace ℝ (Fin 2)) !₂[x, y] !₂[x + d, y + k * d] = naklon k) := by
  refine ⟨⟨fun h => naklon_enolicen k α h0 h1 h2 h.symm, fun h => by rw [h, naklon_tan]⟩, fun x y d hd hk => ?_⟩; exact trikotnik x y d k hd hk
/-- Predpostavke trditve `k_tan` se dajo izpolniti (α = 45°, k = 1, d = 2). -/
example := (k_tan 1 (π / 4) (by positivity) (by linarith [Real.pi_pos]) (by intro h; linarith [Real.pi_pos])).2 0 0 2 (by norm_num) (by norm_num)

/-- Razlaga 6, Ustno 2: tan α = dvig/pomik = (kd)/d = k (neodvisno od d ≠ 0); pri k = 3/4: 4 v desno in 3 gor; večji trikotnik (3t)/(4t) = 3/4.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#dvig-pomik
besedilo: »\dfrac{kd}{d} = k$, kar je neodvisno od izbire $d$.« -/
theorem dvig_pomik (k d t : ℝ) (hd : d ≠ 0) (ht : t ≠ 0) : (k * d) / d = k ∧ (3 / 4 : ℝ) * 4 = 3 ∧
    (3 * t) / (4 * t) = 3 / 4 := by refine ⟨by field_simp, by norm_num, ?_⟩; rw [mul_div_mul_right _ _ ht]

/-- Predpostavki `dvig_pomik` se dasta izpolniti (d = t = 1). -/
example := dvig_pomik (3 / 4) 4 2 (by norm_num) (by norm_num)

/-- Ustno 2: pri padajoči premici je tan α = −tan(180° − α).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#ustno2-top
besedilo: »$\tan\alpha = -\tan(180^\circ - \alpha)« -/
theorem ustno2_top (α : ℝ) : tan α = -tan (π - α) := by rw [tan_pi_sub, neg_neg]

/-- Razlaga 6: pri k = 1 sta kateti (pomik d in dvig d) enaki, kot pri A je 45°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#k-ena
besedilo: »Pri $k = 1$ sta dvig in pomik enaka, trikotnik je enakokrak in zato $\alpha = 45^\circ$« -/
theorem k_ena (x y d : ℝ) (hd : 0 < d) : dist (!₂[x, y] : EuclideanSpace ℝ (Fin 2)) !₂[x + d, y] =
    dist (!₂[x + d, y] : EuclideanSpace ℝ (Fin 2)) !₂[x + d, y + 1 * d] ∧
    EuclideanGeometry.angle (!₂[x + d, y] : EuclideanSpace ℝ (Fin 2)) !₂[x, y] !₂[x + d, y + 1 * d] = π / 4 := by
  constructor
  · rw [EuclideanSpace.dist_eq, EuclideanSpace.dist_eq]; simp [Fin.sum_univ_two, Real.dist_eq]
  · rw [trikotnik x y d 1 hd one_pos, naklon_nonneg zero_le_one, arctan_one]
/-- Predpostavka trditve `k_ena` se da izpolniti (d = 1). -/
example := k_ena 0 0 1 (by norm_num)

/-- Razlaga 6: α = arctan 0,75 ≈ 36,87°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r6-075
besedilo: »Tu: $\alpha = \tan^{-1} 0{,}75 \approx 36{,}87^\circ$.« -/
theorem r6_075 : naklon 0.75 = arctan 0.75 ∧ |arctan 0.75 * 180 / π - 36.87| < 0.005 := by refine ⟨naklon_nonneg (by norm_num), st_075⟩

/-- Razlaga 6 in tabela: pri k = −1 je α = 180° − 45° = 135°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r6-minus1
besedilo: »pri $k = -1$ je $\alpha = 180^\circ - 45^\circ = 135^\circ$« -/
theorem r6_minus1 : naklon (-1) = π - π / 4 ∧ (π - π / 4) * 180 / π = 135 := by
  constructor
  · rw [naklon_neg (by norm_num), arctan_neg, arctan_one]; ring
  · have := Real.pi_pos.ne'; field_simp; ring

/-- Razlaga 6, tabela: k = 0, √3/3, 1, √3 dajo α = 0°, 30°, 45°, 60°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r6-tabela
besedilo: »| $0$ | $0^\circ$ | | $\frac{\sqrt{3}}{3}$ | $30^\circ$ | | $1$ | $45^\circ$ | | $\sqrt{3}$ | $60^\circ$ |« -/
theorem r6_tabela : naklon 0 * 180 / π = 0 ∧ naklon (√3 / 3) * 180 / π = 30 ∧ naklon 1 * 180 / π = 45 ∧ naklon (√3) * 180 / π = 60 := by
  have hp := Real.pi_pos.ne'; have h3 : √3 / 3 = (√3)⁻¹ := by
    have hs : (0:ℝ) < √3 := by positivity
    field_simp; rw [Real.sq_sqrt (by norm_num)]
  have hn : (0:ℝ) ≤ √3 := Real.sqrt_nonneg 3
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [naklon_nonneg le_rfl, arctan_zero]; ring
  · rw [naklon_nonneg (by positivity), h3, arctan_inv_sqrt_three]; field_simp; ring
  · rw [naklon_nonneg (by norm_num), arctan_one]; field_simp; ring
  · rw [naklon_nonneg hn, arctan_sqrt_three]; field_simp; ring

/-! ## Razlaga 7: kot med premicama -/

/-- Pomožno: manjši od kotov |d| in 180° − |d|. -/
noncomputable def ostri (d : ℝ) : ℝ := min |d| (π - |d|)

/-- Kot med premicama s smernima koeficientoma k₁, k₂ (Razlaga 7): |α₂ − α₁|, oziroma 180° minus to, če je razlika večja od 90°. -/
noncomputable def kotMed (k₁ k₂ : ℝ) : ℝ := ostri (naklon k₂ - naklon k₁)

/-- Pomožno: ostri(u + π) = ostri(u) za −π < u < 0.
pomozno – orodje (ostri kot se pri premiku za π ne spremeni) -/
theorem ostri_add_pi (u : ℝ) (h1 : -π < u) (h2 : u < 0) : ostri (u + π) = ostri u := by
  unfold ostri; rw [abs_of_pos (by linarith : 0 < u + π), abs_of_neg h2, min_comm]; congr 1 <;> ring

/-- Predpostavki `ostri_add_pi` se dasta izpolniti (u = −π/2). -/
example : -π < -(π / 2) ∧ -(π / 2) < 0 := by have := Real.pi_pos; constructor <;> linarith

/-- Pomožno: ostri(u − π) = ostri(u) za 0 < u < π.
pomozno – orodje (ostri kot se pri premiku za −π ne spremeni) -/
theorem ostri_sub_pi (u : ℝ) (h1 : 0 < u) (h2 : u < π) : ostri (u - π) = ostri u := by
  unfold ostri; rw [abs_of_neg (by linarith : u - π < 0), abs_of_pos h1, min_comm]; congr 1 <;> ring

/-- Predpostavki `ostri_sub_pi` se dasta izpolniti (u = π/2). -/
example : (0:ℝ) < π / 2 ∧ π / 2 < π := by have := Real.pi_pos; constructor <;> linarith

/-- Pomožno: kot med premicama je enak ostri(arctan k₂ − arctan k₁).
pomozno – orodje (kot med premicama prek razlike arctan) -/
theorem kotMed_arctan (k₁ k₂ : ℝ) : kotMed k₁ k₂ = ostri (arctan k₂ - arctan k₁) := by
  have a1 := arctan_lt_pi_div_two k₁; have a2 := neg_pi_div_two_lt_arctan k₁; have b1 := arctan_lt_pi_div_two k₂
  have b2 := neg_pi_div_two_lt_arctan k₂; unfold kotMed naklon
  split_ifs with h2 h1 h1
  · rfl
  · have hn := arctan_lt_zero.mpr (lt_of_not_ge h1); have hp := arctan_nonneg.mpr h2
    rw [show arctan k₂ - (π + arctan k₁) = (arctan k₂ - arctan k₁) - π by ring]; exact ostri_sub_pi _ (by linarith) (by linarith)
  · have hn := arctan_lt_zero.mpr (lt_of_not_ge h2); have hp := arctan_nonneg.mpr h1
    rw [show π + arctan k₂ - arctan k₁ = (arctan k₂ - arctan k₁) + π by ring]; exact ostri_add_pi _ (by linarith) (by linarith)
  · congr 1; ring

/-- Pomožno: |arctan q| = arctan |q|.
pomozno – orodje (|arctan q| = arctan |q|) -/
theorem abs_arctan (q : ℝ) : |arctan q| = arctan |q| := by
  rcases le_or_gt 0 q with h | h
  · rw [abs_of_nonneg h, abs_of_nonneg (arctan_nonneg.mpr h)]
  · rw [abs_of_neg h, abs_of_neg (arctan_lt_zero.mpr h), arctan_neg]

/-- Razlaga 7, Povzetek: pri 1 + k₁k₂ ≠ 0 je kot med premicama φ = arctan |(k₂ − k₁)/(1 + k₁k₂)|, torej tan φ = |(k₂ − k₁)/(1 + k₁k₂)|.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#kot-med-premicama
besedilo: »Izračunamo ga iz smernih koeficientov: $$\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$$« -/
theorem kot_med_premicama (k₁ k₂ : ℝ) (h : 1 + k₁ * k₂ ≠ 0) : kotMed k₁ k₂ = arctan |(k₂ - k₁) / (1 + k₁ * k₂)| := by
  have a1 := arctan_lt_pi_div_two k₁; have a2 := neg_pi_div_two_lt_arctan k₁; have b1 := arctan_lt_pi_div_two k₂
  have b2 := neg_pi_div_two_lt_arctan k₂
  set q := (k₂ - k₁) / (1 + k₁ * k₂) with hq
  have c1 := arctan_lt_pi_div_two q; have c2 := neg_pi_div_two_lt_arctan q; have hqe : (k₂ + -k₁) / (1 - k₂ * -k₁) = q := by rw [hq]; ring
  have hθ : arctan k₂ - arctan k₁ = arctan k₂ + arctan (-k₁) := by rw [arctan_neg]; ring
  rw [kotMed_arctan, hθ]; unfold ostri; rcases lt_or_gt_of_ne h with hneg | hpos
  · have hm : 1 < k₂ * -k₁ := by linarith
    rcases lt_trichotomy k₂ 0 with hk | hk | hk
    · rw [arctan_add_eq_sub_pi hm hk, hqe]; have hpos' : 0 < arctan q := by
        have : arctan k₂ + arctan (-k₁) = arctan q - π := by rw [arctan_add_eq_sub_pi hm hk, hqe]
        rw [arctan_neg] at this; linarith
      have hq0 : 0 < q := arctan_pos.mp hpos'
      rw [abs_of_neg (by linarith : arctan q - π < 0), min_eq_right (by linarith), abs_of_pos hq0]; ring
    · rw [hk] at hm; simp at hm; linarith
    · rw [arctan_add_eq_add_pi hm hk, hqe]; have hneg' : arctan q < 0 := by
        have : arctan k₂ + arctan (-k₁) = arctan q + π := by rw [arctan_add_eq_add_pi hm hk, hqe]
        rw [arctan_neg] at this; linarith
      have hq0 : q < 0 := arctan_lt_zero.mp hneg'
      rw [abs_of_pos (by linarith : 0 < arctan q + π), min_eq_right (by linarith), abs_of_neg hq0, arctan_neg]
      ring
  · have hm : k₂ * -k₁ < 1 := by linarith
    rw [arctan_add hm, hqe, abs_arctan]; have := arctan_lt_pi_div_two |q|
    exact min_eq_left (by linarith)

/-- Predpostavka `kot_med_premicama` se da izpolniti (k₁ = 2, k₂ = −1: 1 + 2·(−1) = −1 ≠ 0). -/
example := kot_med_premicama 2 (-1) (by norm_num)

/-- Razlaga 7: tangens kota med premicama je |(k₂ − k₁)/(1 + k₁k₂)| (pri 1 + k₁k₂ ≠ 0), kot pa je takrat manjši od 90°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#tan-kot
besedilo: »$\tan\varphi = \left|\frac{k_2 - k_1}{1 + k_1 k_2}\right|$« -/
theorem tan_kot (k₁ k₂ : ℝ) (h : 1 + k₁ * k₂ ≠ 0) : tan (kotMed k₁ k₂) = |(k₂ - k₁) / (1 + k₁ * k₂)| ∧ 0 ≤ kotMed k₁ k₂ ∧ kotMed k₁ k₂ < π / 2 := by
  rw [kot_med_premicama k₁ k₂ h]; exact ⟨tan_arctan _, arctan_nonneg.mpr (abs_nonneg _), arctan_lt_pi_div_two _⟩
/-- Predpostavka trditve `tan_kot` se da izpolniti (y = 2x in y = −x + 1). -/
example := tan_kot 2 (-1) (by norm_num)

/-- Razlaga 7: 0° ≤ φ ≤ 90°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#kotmed-meje
besedilo: »**Kot med premicama** $\varphi$ je manjši od njiju, zato $0^\circ \le \varphi \le 90^\circ$.« -/
theorem kotMed_meje (k₁ k₂ : ℝ) : 0 ≤ kotMed k₁ k₂ ∧ kotMed k₁ k₂ ≤ π / 2 := by
  obtain ⟨p1, p2⟩ := naklon_meje k₁
  obtain ⟨q1, q2⟩ := naklon_meje k₂
  unfold kotMed ostri; have hd : |naklon k₂ - naklon k₁| < π := by rw [abs_lt]; constructor <;> linarith
  constructor
  · exact le_min (abs_nonneg _) (by linarith)
  · rcases le_total |naklon k₂ - naklon k₁| (π / 2) with h | h
    · exact (min_le_left _ _).trans h
    · exact (min_le_right _ _).trans (by linarith)

/-- Razlaga 7, Premisli: zamenjava k₁, k₂ spremeni predznak ulomka, absolutna vrednost pa ne.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#zamenjava
besedilo: »Brez nje bi zamenjava $k_1$ in $k_2$ spremenila predznak ulomka, kot pa je med premicama vedno isti.« -/
theorem zamenjava (k₁ k₂ : ℝ) : (k₁ - k₂) / (1 + k₂ * k₁) = -((k₂ - k₁) / (1 + k₁ * k₂)) ∧
    |(k₁ - k₂) / (1 + k₂ * k₁)| = |(k₂ - k₁) / (1 + k₁ * k₂)| := by
  have e : (k₁ - k₂) / (1 + k₂ * k₁) = -((k₂ - k₁) / (1 + k₁ * k₂)) := by ring
  exact ⟨e, by rw [e, abs_neg]⟩

/-- Razlaga 7 (posebni primer): vzporedni premici (k₁ = k₂) oklepata φ = 0°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#kot-vzporedni
besedilo: »vzporedni premici ($k_1 = k_2$): $\varphi = 0^\circ$« -/
theorem kot_vzporedni (k : ℝ) : kotMed k k = 0 := by unfold kotMed ostri; simp [Real.pi_pos.le]

/-- Razlaga 7 (posebni primer), Preveri se 2: pri 1 + k₁k₂ = 0 je φ = 90°, in obratno.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#kot-pravokotni
besedilo: »pravokotni premici ($1 + k_1 k_2 = 0$): ulomek ni definiran, $\varphi = 90^\circ$« -/
theorem kot_pravokotni (k₁ k₂ : ℝ) : kotMed k₁ k₂ = π / 2 ↔ 1 + k₁ * k₂ = 0 := by
  constructor
  · intro h; by_contra hne; rw [kot_med_premicama k₁ k₂ hne] at h; have := arctan_lt_pi_div_two |(k₂ - k₁) / (1 + k₁ * k₂)|
    linarith
  · intro h; have hk1 : k₁ ≠ 0 := by rintro rfl; simp at h
    have hk2 : k₂ = -k₁⁻¹ := by field_simp; linarith
    rw [kotMed_arctan, hk2, arctan_neg]; unfold ostri; rcases lt_or_gt_of_ne hk1 with hn | hp
    · rw [arctan_inv_of_neg hn]
      rw [show -(-(π / 2) - arctan k₁) - arctan k₁ = π / 2 by ring, abs_of_pos (by linarith [Real.pi_pos])]
      rw [show π - π / 2 = π / 2 by ring, min_self]
    · rw [arctan_inv_of_pos hp]
      rw [show -(π / 2 - arctan k₁) - arctan k₁ = -(π / 2) by ring, abs_neg, abs_of_pos (by linarith [Real.pi_pos])]
      rw [show π - π / 2 = π / 2 by ring, min_self]

/-- Razlaga 7: za y = 2x in y = −x + 1 je tan φ = |(−1 − 2)/(1 + 2·(−1))| = 3, φ = arctan 3 ≈ 71,57°; α₁ = arctan 2 ≈ 63,43°, α₂ = 135°, 135 − 63,43 = 71,57.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#r7-primer
besedilo: »Za $y = 2x$ in $y = -x + 1$: $\tan\varphi = \left|\dfrac{-1 - 2}{1 + 2 \cdot (-1)}\right| = 3$, zato $\varphi \approx 71{,}57^\circ$.« -/
theorem r7_primer : |((-1:ℝ) - 2) / (1 + 2 * (-1))| = 3 ∧ kotMed 2 (-1) = arctan 3 ∧
    |arctan 3 * 180 / π - 71.57| < 0.005 ∧ |arctan 2 * 180 / π - 63.43| < 0.005 ∧ naklon (-1) * 180 / π = 135 ∧ (135:ℝ) - 63.43 = 71.57 := by
  have h3 := stop_inv (1 / 3) (by norm_num); rw [show ((1:ℝ) / 3)⁻¹ = 3 by norm_num] at h3; have h2 := stop_inv (1 / 2) (by norm_num)
  rw [show ((1:ℝ) / 2)⁻¹ = 2 by norm_num] at h2; have e05 : arctan (1 / 2) = arctan 0.5 := by norm_num
  refine ⟨by norm_num, ?_, ?_, ?_, ?_, by norm_num⟩
  · rw [kot_med_premicama 2 (-1) (by norm_num)]; norm_num
  · rw [h3]; exact abs_komplement (by have := st_13; norm_num at this ⊢; exact this)
  · rw [h2, e05]; exact abs_komplement (by have := st_05; norm_num at this ⊢; exact this)
  · have := r6_minus1; rw [this.1]; exact this.2

/-- Razlaga 7: kot med navpično premico in premico s smernim koeficientom k (manjši od kotov med smerema (0, 1) in (1, k)) je |90° − α|; navpična premica ni oblike y = kx + n, zato formule ni.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#kot-navpicna
besedilo: »ena premica je navpična: formule ne moremo uporabiti; navpična premica ima naklonski kot $90^\circ$, zato je $\varphi = |90^\circ - \alpha|$« -/
theorem kot_z_navpicno (k c : ℝ) : ostri (InnerProductGeometry.angle (!₂[0, 1] : EuclideanSpace ℝ (Fin 2)) !₂[1, k]) = |π / 2 - naklon k| ∧
    ¬ ∃ k' n, navp c = eks k' n := by
  refine ⟨?_, fun ⟨k', n, h⟩ => navp_ne_eks c k' n h⟩; have a1 := arctan_lt_pi_div_two k; have a2 := neg_pi_div_two_lt_arctan k; rw [kot_navpicna]
  unfold ostri; rw [abs_of_pos (by linarith : 0 < π / 2 - arctan k)]; rcases le_or_gt 0 k with hk | hk
  · have := arctan_nonneg.mpr hk
    rw [naklon_nonneg hk, abs_of_pos (by linarith), min_eq_left (by linarith)]
  · have := arctan_lt_zero.mpr hk
    rw [naklon_neg hk, abs_of_neg (by linarith), min_eq_right (by linarith)]; ring

/-- Razlaga 7 (simulacija): premica skozi različni točki na isti navpičnici je natanko x = x₁ in nima smernega koeficienta.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#sim-navpicna
besedilo: »smerni koeficient izgine in enačba postane oblike $x = \text{konst.}$« -/
theorem sim_navpicna (x₁ y₁ y₂ a b c : ℝ) (hy : y₁ ≠ y₂) (hab : a ≠ 0 ∨ b ≠ 0) (h1 : (x₁, y₁) ∈ spl a b c)
    (h2 : (x₁, y₂) ∈ spl a b c) : spl a b c = navp x₁ ∧ ¬ ∃ k n, spl a b c = eks k n := by
  rw [v_spl] at h1 h2; have hb : b = 0 := by
    have : b * (y₁ - y₂) = 0 := by linarith
    exact (mul_eq_zero.mp this).resolve_right (sub_ne_zero.mpr hy)
  subst hb; have ha : a ≠ 0 := hab.resolve_right (by simp)
  have e : spl a 0 c = navp x₁ := by
    ext ⟨x, y⟩; rw [v_spl]; change _ ↔ x = x₁
    constructor
    · intro h; exact mul_left_cancel₀ ha (by linarith)
    · rintro rfl; linarith
  exact ⟨e, fun ⟨k, n, h⟩ => navp_ne_eks x₁ k n (e.symm.trans h)⟩
/-- Predpostavke trditve `sim_navpicna` se dajo izpolniti (x − 4 = 0, točki (4, 1) in (4, 5)). -/
example := sim_navpicna 4 1 5 1 0 (-4) (by norm_num) (by norm_num) (by rw [v_spl]; norm_num) (by rw [v_spl]; norm_num)

/-! ## Primer 1 -/

/-- Primer 1, formula: odsekovna oblika x/m + y/n = 1 (m, n ≠ 0) je premica y = kx + n s k = −n/m in istim n.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#formula-obliki
besedilo: »$y = kx + n$ in $\dfrac{x}{m} + \dfrac{y}{n} = 1$« -/
theorem formula_obliki (m n : ℝ) (hm : m ≠ 0) (hn : n ≠ 0) : ods m n = eks (-n / m) n := by
  rw [eq_comm, ← odsekovna m n hm hn]; exact ⟨by rw [v_eks, div_mul_cancel₀ _ hm]; ring, by rw [v_eks]; ring⟩
/-- Predpostavki trditve `formula_obliki` se dasta izpolniti (m = −4, n = 3). -/
example := formula_obliki (-4) 3 (by norm_num) (by norm_num)

/-- Primer 1, korak 1: 3x − 4y + 12 = 0 je y = kx + n natanko pri k = 3/4, n = 3.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p1-korak1
besedilo: »Izrazimo $y$: $4y = 3x + 12$, zato $y = \dfrac{3}{4}x + 3$. Torej $k = \dfrac{3}{4}$, $n = 3$.« -/
theorem p1_korak1 (k n : ℝ) : (∀ x y : ℝ, (x, y) ∈ spl 3 (-4) 12 ↔ 4 * y = 3 * x + 12) ∧
    spl 3 (-4) 12 = eks (3 / 4) 3 ∧ (spl 3 (-4) 12 = eks k n ↔ k = 3 / 4 ∧ n = 3) := by
  have e : spl 3 (-4) 12 = eks (3 / 4) 3 := by rw [spl_eks 3 (-4) 12 (by norm_num)]; norm_num
  refine ⟨fun x y => ?_, e, ?_⟩
  · rw [v_spl]; constructor <;> intro h <;> linarith
  · rw [e, eks_inj]; exact and_congr eq_comm eq_comm

/-- Primer 1, korak 2: premico sestavljajo natanko točke s 3x − 4y = −12.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p1-korak2
besedilo: »Za odsekovno obliko prenesemo prosti člen na desno: $3x - 4y = -12$.« -/
theorem p1_korak2 : spl 3 (-4) 12 = {p | 3 * p.1 - 4 * p.2 = -12} := by
  ext ⟨x, y⟩; rw [v_spl]; change _ ↔ 3 * x - 4 * y = -12
  constructor <;> intro h <;> linarith

/-- Primer 1, korak 3: deljenje z −12 da x/(−4) + y/3 = 1; to sta edina odseka m, n ≠ 0 te premice.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p1-korak3
besedilo: »Delimo z $-12$, da je na desni $1$: $\dfrac{x}{-4} + \dfrac{y}{3} = 1$.« -/
theorem p1_korak3 : (∀ x y : ℝ, 3 * x - 4 * y = -12 ↔ x / (-4) + y / 3 = 1) ∧
    ∀ m n : ℝ, m ≠ 0 → n ≠ 0 → (spl 3 (-4) 12 = ods m n ↔ m = -4 ∧ n = 3) := by
  refine ⟨fun x y => ⟨fun h => by linarith, fun h => by linarith⟩, fun m n hm hn => ?_⟩; rw [(p1_korak1 0 0).2.1]; constructor
  · intro h; have h1 := (odsekovna m n hm hn _ _).mpr h; rw [v_eks, v_eks] at h1; exact ⟨by linarith [h1.1], by linarith [h1.2]⟩
  · rintro ⟨rfl, rfl⟩; exact (odsekovna (-4) 3 hm hn _ _).mp ⟨by rw [v_eks]; norm_num, by rw [v_eks]; norm_num⟩
/-- Predpostavki trditve `p1_korak3` se dasta izpolniti (m = −4, n = 3). -/
example := p1_korak3.2 (-4) 3 (by norm_num) (by norm_num)

/-- Primer 1, korak 4: pri y = 0 da prvotna enačba 3x + 12 = 0, torej x = −4: premica seka os x natanko v (−4, 0).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p1-korak4
besedilo: »pri $y = 0$ iz prvotne enačbe dobimo $3x + 12 = 0$, torej $x = -4$.« -/
theorem p1_korak4 : (∀ x : ℝ, (x, 0) ∈ spl 3 (-4) 12 ↔ 3 * x + 12 = 0) ∧ spl 3 (-4) 12 ∩ osX = {(-4, 0)} := by
  refine ⟨fun x => by rw [v_spl]; norm_num, ?_⟩; rw [(p1_korak3.2 (-4) 3 (by norm_num) (by norm_num)).mpr ⟨rfl, rfl⟩]
  exact (ods_osi (-4) 3 (by norm_num) (by norm_num)).1

/-- Primer 1, koraki 1–3: 3x − 4y + 12 = 0 ⇔ 4y = 3x + 12 ⇔ y = ¾x + 3 (k = ¾, n = 3) ⇔ 3x − 4y = −12 ⇔ x/(−4) + y/3 = 1.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p1
besedilo: »Odgovor: $y = \dfrac{3}{4}x + 3$ in $\dfrac{x}{-4} + \dfrac{y}{3} = 1$« -/
theorem p1 (x y : ℝ) : (3 * x - 4 * y + 12 = 0 ↔ 4 * y = 3 * x + 12) ∧ (4 * y = 3 * x + 12 ↔ y = 3 / 4 * x + 3) ∧
    (3 * x - 4 * y + 12 = 0 ↔ 3 * x - 4 * y = -12) ∧ (3 * x - 4 * y = -12 ↔ x / (-4) + y / 3 = 1) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Primer 1, koraka 4–5, RACUN: pri y = 0: 3x + 12 = 0 ⇔ x = −4; presečišči (−4, 0) in (0, 3); Pogoste napake 1: k ni 3.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p1-preizkus
besedilo: »premica seka os $x$ v $(-4, 0)$ in os $y$ v $(0, 3)$.« -/
theorem p1_preizkus (x : ℝ) : (3 * x + 12 = 0 ↔ x = -4) ∧ (3:ℝ) * 0 - 4 * 3 + 12 = 0 ∧
    -(3:ℝ) / (-4) = 3 / 4 ∧ (3:ℝ) / 4 ≠ 3 := ⟨⟨fun h => by linarith, fun h => by subst h; norm_num⟩, by norm_num, by norm_num, by norm_num⟩

/-! ## Primer 2 -/

/-- Primer 2, formula: premica skozi točki z x₁ ≠ x₂ je y − y₁ = k(x − x₁) s k = (y₂ − y₁)/(x₂ − x₁), pravokotnica pa ima smerni koeficient k₂ s k·k₂ = −1.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#formula-p2
besedilo: »$k = \dfrac{y_2 - y_1}{x_2 - x_1}$, $y - y_1 = k(x - x_1)$, $k_1 \cdot k_2 = -1$« -/
theorem formula_p2 (x₁ y₁ x₂ y₂ k n k₂ n₂ : ℝ) (h : x₁ ≠ x₂) (h1 : (x₁, y₁) ∈ eks k n) (h2 : (x₂, y₂) ∈ eks k n) :
    k = (y₂ - y₁) / (x₂ - x₁) ∧ eks k n = stocko k x₁ y₁ ∧ (Prav (eks k n) (eks k₂ n₂) ↔ k * k₂ = -1) :=
  ⟨((skozi_tocki k n x₁ y₁ x₂ y₂ h).mp ⟨h1, h2⟩).1, ((skozi_t k x₁ y₁).2 n).mp h1, prav_eks k n k₂ n₂⟩
/-- Predpostavke trditve `formula_p2` se dajo izpolniti (A(−1, 2), B(3, 10), y = 2x + 4). -/
example := formula_p2 (-1) 2 3 10 2 4 (-(1 / 2)) (3 / 2) (by norm_num) (by rw [v_eks]; norm_num) (by rw [v_eks]; norm_num)

/-- Primer 2, korak 1: premica skozi A(−1, 2) in B(3, 10) ima k₁ = (10 − 2)/(3 − (−1)) = 8/4 = 2.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p2-korak1
besedilo: »Smerni koeficient premice $p$: $k_1 = \dfrac{10 - 2}{3 - (-1)} = \dfrac{8}{4} = 2$.« -/
theorem p2_korak1 (k n : ℝ) (hA : ((-1:ℝ), (2:ℝ)) ∈ eks k n) (hB : ((3:ℝ), (10:ℝ)) ∈ eks k n) :
    k = (10 - 2) / (3 - (-1)) ∧ ((10:ℝ) - 2) / (3 - (-1)) = 8 / 4 ∧ (8:ℝ) / 4 = 2 :=
  ⟨((skozi_tocki k n (-1) 2 3 10 (by norm_num)).mp ⟨hA, hB⟩).1, by norm_num, by norm_num⟩
/-- Predpostavki trditve `p2_korak1` se dasta izpolniti (y = 2x + 4). -/
example := p2_korak1 2 4 (by rw [v_eks]; norm_num) (by rw [v_eks]; norm_num)

/-- Primer 2, koraki 1–2, RACUN: k₁ = (10 − 2)/(3 − (−1)) = 8/4 = 2; y − 2 = 2(x + 1) ⇔ y = 2x + 4; preizkus 2·3 + 4 = 10.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p2-p
besedilo: »Skozi $A$: $y - 2 = 2(x + 1)$, torej $p\colon y = 2x + 4$. Preizkus z $B$: $2 \cdot 3 + 4 = 10$.« -/
theorem p2_p (x y : ℝ) : ((10:ℝ) - 2) / (3 - (-1)) = 8 / 4 ∧ (8:ℝ) / 4 = 2 ∧ (y - 2 = 2 * (x + 1) ↔ y = 2 * x + 4) ∧ (2:ℝ) * 3 + 4 = 10 :=
  ⟨by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 2, korak 3: premica y = k₂x + n₂ je pravokotna na p: y = 2x + 4 natanko tedaj, ko je 2k₂ = −1, torej k₂ = −1/2.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p2-korak3
besedilo: »Pravokotnica ima $k_2 = -\dfrac{1}{2}$, ker mora biti $2 \cdot k_2 = -1$.« -/
theorem p2_korak3 (k₂ n₂ : ℝ) : (Prav (eks 2 4) (eks k₂ n₂) ↔ 2 * k₂ = -1) ∧
    (Prav (eks 2 4) (eks k₂ n₂) ↔ k₂ = -(1 / 2)) := by rw [prav_eks]; exact ⟨Iff.rfl, fun h => by linarith, fun h => by subst h; norm_num⟩

/-- Primer 2, korak 4: premica skozi A s k₂ = −1/2: y − 2 = −1/2(x + 1), po množenju z 2 je to 2y − 4 = −x − 1.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p2-korak4
besedilo: »Skozi $A$: $y - 2 = -\dfrac{1}{2}(x + 1)$. Pomnožimo z $2$: $2y - 4 = -x - 1$.« -/
theorem p2_korak4 : (∀ n, ((-1:ℝ), (2:ℝ)) ∈ eks (-(1 / 2)) n ↔ eks (-(1 / 2)) n = {p | p.2 - 2 = -(1 / 2) * (p.1 + 1)}) ∧
    {p : ℝ × ℝ | p.2 - 2 = -(1 / 2) * (p.1 + 1)} = {p | 2 * p.2 - 4 = -p.1 - 1} := by
  constructor
  · intro n; have := (skozi_t (-(1 / 2)) (-1) 2).2 n
    simpa only [stocko, sub_neg_eq_add] using this
  · ext ⟨x, y⟩; simp only [Set.mem_ofPred_eq]; constructor <;> intro h <;> linarith

/-- Primer 2, koraki 3–5, RACUN: 2·k₂ = −1 ⇔ k₂ = −½; y − 2 = −½(x + 1) ⇔ 2y − 4 = −x − 1 ⇔ x + 2y − 3 = 0; preizkus −1 + 4 − 3 = 0.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p2-q
besedilo: »Vse prenesemo na levo: $x + 2y - 3 = 0$. Preizkus z $A$: $-1 + 4 - 3 = 0$.« -/
theorem p2_q (k₂ x y : ℝ) : (2 * k₂ = -1 ↔ k₂ = -(1 / 2)) ∧
    (y - 2 = -(1 / 2) * (x + 1) ↔ 2 * y - 4 = -x - 1) ∧ (2 * y - 4 = -x - 1 ↔ x + 2 * y - 3 = 0) ∧ (-1:ℝ) + 2 * 2 - 3 = 0 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 2, odgovor: p skozi A in B je y = 2x + 4; q: x + 2y − 3 = 0 je natanko množica točk T, za katere je AT ⊥ AB, torej pravokotnica na p skozi A.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p2-odgovor
besedilo: »$p\colon y = 2x + 4$, $q\colon x + 2y - 3 = 0$.« -/
theorem p2_odgovor (k n : ℝ) : (((-1:ℝ), (2:ℝ)) ∈ eks k n ∧ ((3:ℝ), (10:ℝ)) ∈ eks k n ↔ k = 2 ∧ n = 4) ∧
    spl 1 2 (-3) = {T | (T.1 - (-1)) * (3 - (-1)) + (T.2 - 2) * (10 - 2) = 0} ∧ Prav (eks 2 4) (spl 1 2 (-3)) ∧ ((-1:ℝ), (2:ℝ)) ∈ spl 1 2 (-3) := by
  refine ⟨?_, ?_, ?_, by rw [v_spl]; norm_num⟩
  · simp only [v_eks]; exact ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩
  · ext ⟨x, y⟩; rw [v_spl]; simp only [Set.mem_ofPred_eq]; constructor <;> intro h <;> linarith
  · rw [spl_eks 1 2 (-3) (by norm_num), prav_eks]; norm_num

/-! ## Primer 3 -/

/-- Primer 3, formula: tangens kota med premicama in tangens naklonskega kota.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#formula-p3
besedilo: »$\tan\varphi = \left|\dfrac{k_2 - k_1}{1 + k_1 k_2}\right|$, $k = \tan\alpha$« -/
theorem formula_p3 (k₁ k₂ : ℝ) (h : 1 + k₁ * k₂ ≠ 0) :
    tan (kotMed k₁ k₂) = |(k₂ - k₁) / (1 + k₁ * k₂)| ∧ k₁ = tan (naklon k₁) ∧ k₂ = tan (naklon k₂) :=
  ⟨(tan_kot k₁ k₂ h).1, (naklon_tan k₁).symm, (naklon_tan k₂).symm⟩
/-- Predpostavka trditve `formula_p3` se da izpolniti (strešini, k₁ = 0,75, k₂ = −0,5). -/
example := formula_p3 0.75 (-0.5) (by norm_num)

/-- Primer 3, korak 1: premica skozi O(0, 0) in S(4, 3) je natanko y = 0,75x.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p3-leva
besedilo: »Leva strešina: $k_1 = \dfrac{3}{4} = 0{,}75$ in gre skozi izhodišče, zato $y = 0{,}75x$.« -/
theorem p3_leva (k n : ℝ) : (((0:ℝ), (0:ℝ)) ∈ eks k n ∧ ((4:ℝ), (3:ℝ)) ∈ eks k n ↔ k = 0.75 ∧ n = 0) ∧
    (3:ℝ) / 4 = 0.75 ∧ ∀ x y : ℝ, (x, y) ∈ eks 0.75 0 ↔ y = 0.75 * x := by
  refine ⟨?_, by norm_num, fun x y => by rw [v_eks, add_zero]⟩; simp only [v_eks]
  exact ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩

/-- Primer 3, korak 2: premica skozi S(4, 3) in D(10, 0) ima k₂ = (0 − 3)/(10 − 4) = −0,5, je y − 3 = −0,5(x − 4) oziroma y = −0,5x + 5.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p3-desna
besedilo: »Desna strešina: $k_2 = \dfrac{0 - 3}{10 - 4} = -0{,}5$; skozi $S$: $y - 3 = -0{,}5(x - 4)$, torej $y = -0{,}5x + 5$.« -/
theorem p3_desna (k n : ℝ) : (((4:ℝ), (3:ℝ)) ∈ eks k n ∧ ((10:ℝ), (0:ℝ)) ∈ eks k n ↔ k = -0.5 ∧ n = 5) ∧
    ((0:ℝ) - 3) / (10 - 4) = -0.5 ∧ stocko (-0.5) 4 3 = eks (-0.5) 5 := by
  refine ⟨?_, by norm_num, ?_⟩
  · simp only [v_eks]; exact ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩
  · rw [(skozi_t _ _ _).1]; norm_num

/-- Primer 3, koraka 1–2, RACUN: k₁ = 3/4 = 0,75 (y = 0,75x gre skozi (0, 0) in (4, 3)); k₂ = (0 − 3)/(10 − 4) = −0,5; y − 3 = −0,5(x − 4) ⇔ y = −0,5x + 5 (gre skozi (10, 0)); premici se sekata natanko v S(4, 3).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p3-premici
besedilo: »Odgovor: strešini ležita na $y = 0{,}75x$ in $y = -0{,}5x + 5$« -/
theorem p3_premici (x y : ℝ) : (3:ℝ) / 4 = 0.75 ∧ (0.75:ℝ) * 4 = 3 ∧ ((0:ℝ) - 3) / (10 - 4) = -0.5 ∧
    (y - 3 = -0.5 * (x - 4) ↔ y = -0.5 * x + 5) ∧ (-0.5:ℝ) * 10 + 5 = 0 ∧ ((y = 0.75 * x ∧ y = -0.5 * x + 5) ↔ (x = 4 ∧ y = 3)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num,
    ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, ?_⟩⟩
  rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 3, korak 3, RACUN: tan φ = |(−0,5 − 0,75)/(1 + 0,75·(−0,5))| = 1,25/0,625 = 2, φ = arctan 2 ≈ 63,43°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p3-kot
besedilo: »$\tan\varphi = \left|\dfrac{-0{,}5 - 0{,}75}{1 + 0{,}75 \cdot (-0{,}5)}\right| = \dfrac{1{,}25}{0{,}625} = 2$, zato $\varphi \approx 63{,}43^\circ$.« -/
theorem p3_kot : |((-0.5:ℝ) - 0.75) / (1 + 0.75 * (-0.5))| = 1.25 / 0.625 ∧ (1.25:ℝ) / 0.625 = 2 ∧
    kotMed 0.75 (-0.5) = arctan 2 ∧ |arctan 2 * 180 / π - 63.43| < 0.005 := by
  refine ⟨by norm_num [abs_div], by norm_num, ?_, r7_primer.2.2.2.1⟩; rw [kot_med_premicama _ _ (by norm_num)]; norm_num

/-- Primer 3, korak 4, RACUN: pri slemenu je sokot 180° − φ ≈ 180 − 63,43 = 116,57°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p3-sleme
besedilo: »sokot, $180^\circ - 63{,}43^\circ = 116{,}57^\circ$.« -/
theorem p3_sleme : |(π - arctan 2) * 180 / π - 116.57| < 0.005 ∧ (180:ℝ) - 63.43 = 116.57 := by
  refine ⟨?_, by norm_num⟩; have e : (π - arctan 2) * 180 / π = 180 - arctan 2 * 180 / π := by
    have := Real.pi_pos.ne'; field_simp
  rw [e]; have := r7_primer.2.2.2.1
  rw [abs_sub_lt_iff] at this ⊢; constructor <;> linarith

/-- Primer 3, korak 5, RACUN: kota trikotnika ob tleh arctan 0,75 ≈ 36,87° in arctan 0,5 ≈ 26,57°; točno je π − arctan 0,75 − arctan 0,5 = π − arctan 2 (vsota kotov se ujema s sokotom), z zaokroženimi vrednostmi 180 − 36,87 − 26,57 = 116,56.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p3-preizkus
besedilo: »zato je po vsoti kotov v trikotniku kot pri slemenu $180^\circ - 36{,}87^\circ - 26{,}57^\circ = 116{,}56^\circ$« -/
theorem p3_preizkus : |arctan 0.75 * 180 / π - 36.87| < 0.005 ∧ |arctan 0.5 * 180 / π - 26.57| < 0.005 ∧
    π - arctan 0.75 - arctan 0.5 = π - arctan 2 ∧ (180:ℝ) - 36.87 - 26.57 = 116.56 := by
  refine ⟨st_075, st_05, ?_, by norm_num⟩; rw [sub_sub, arctan_add (by norm_num)]; norm_num

/-! ## Primer 4 -/

/-- Primer 4, formula: k = tan α; kot premice z navpično premico je |90° − α|.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#formula-p4
besedilo: »$k = \tan\alpha$; pri navpični premici $\varphi = |90^\circ - \alpha|$« -/
theorem formula_p4 (k : ℝ) : k = tan (naklon k) ∧
    ostri (InnerProductGeometry.angle (!₂[0, 1] : EuclideanSpace ℝ (Fin 2)) !₂[1, k]) = |π / 2 - naklon k| :=
  ⟨(naklon_tan k).symm, (kot_z_navpicno k 0).1⟩

/-- Primer 4, korak 1: stena x = 0 ni premica y = kx + n za noben k, zato smernega koeficienta za formulo ni.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p4-stena
besedilo: »Stena je navpična premica $x = 0$, zato formule s $k_1$ in $k_2$ ne moremo uporabiti.« -/
theorem p4_stena : navp 0 = osY ∧ ¬ ∃ k n, navp 0 = eks k n := ⟨rfl, fun ⟨k, n, h⟩ => navp_ne_eks 0 k n h⟩

/-- Primer 4, korak 2: opora od (0, 0) do (3, 4) leži na premici s k = 4/3 (n = 0).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p4-opora
besedilo: »Opora: $k = \dfrac{4}{3}$.« -/
theorem p4_opora (k n : ℝ) : ((0:ℝ), (0:ℝ)) ∈ eks k n ∧ ((3:ℝ), (4:ℝ)) ∈ eks k n ↔ k = 4 / 3 ∧ n = 0 := by
  simp only [v_eks]; exact ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩

/-- Primer 4, Premisli, RACUN: opora ima k = 4/3, α = arctan(4/3) ≈ 53,13°; s steno (navpična, 90°) oklepa φ = |90° − α| = arctan(3/4) ≈ 36,87° (90 − 53,13 = 36,87).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#p4
besedilo: »$\alpha = \tan^{-1} \dfrac{4}{3} \approx 53{,}13^\circ$, zato $\varphi \approx 90^\circ - 53{,}13^\circ = 36{,}87^\circ$.« -/
theorem p4 : (4:ℝ) / 3 = (4 - 0) / (3 - 0) ∧ |arctan (4 / 3) * 180 / π - 53.13| < 0.005 ∧
    ostri (π / 2 - arctan (4 / 3)) = arctan (3 / 4) ∧ |arctan (3 / 4) * 180 / π - 36.87| < 0.005 ∧ (90:ℝ) - 53.13 = 36.87 := by
  have h := stop_inv (3 / 4) (by norm_num); rw [show ((3:ℝ) / 4)⁻¹ = 4 / 3 by norm_num] at h; have e : arctan (3 / 4) = arctan 0.75 := by norm_num
  have hd : π / 2 - arctan (4 / 3) = arctan (3 / 4) := by
    rw [show (4:ℝ) / 3 = (3 / 4)⁻¹ by norm_num, arctan_inv_of_pos (by norm_num)]; ring
  refine ⟨by norm_num, ?_, ?_, by rw [e]; exact st_075, by norm_num⟩
  · rw [h, e]; exact abs_komplement (by have := st_075; norm_num at this ⊢; exact this)
  · unfold ostri; rw [hd, abs_of_pos (arctan_pos.mpr (by norm_num))]; exact min_eq_left (by linarith [arctan_lt_pi_div_two (3 / 4)])

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 3x − 4y + 12 = 0 ima k = −a/b = 3/4, ne 3; splošno je pri b ≠ 0 k = −a/b.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#napaka-minus
besedilo: »Popravek: izrazi $y$ ali uporabi $k = -\dfrac{a}{b}$; tu $k = \dfrac{3}{4}$.« -/
theorem napaka_minus (a b c k n : ℝ) (hb : b ≠ 0) : (spl a b c = eks k n → k = -a / b) ∧ (spl 3 (-4) 12 = eks k n → k = 3 / 4 ∧ k ≠ 3) := by
  constructor
  · intro h; rw [spl_eks a b c hb, eks_inj] at h; exact h.1.symm
  · intro h; have e := ((p1_korak1 k n).2.2.mp h).1; exact ⟨e, by rw [e]; norm_num⟩
/-- Predpostavke trditve `napaka_minus` se dajo izpolniti (3x − 4y + 12 = 0). -/
example := (napaka_minus 3 (-4) 12 (3 / 4) 3 (by norm_num)).2 (p1_korak1 0 0).2.1

/-- Pogoste napake 2: 2x + 3y = 6 seka osi natanko v (3, 0) in (0, 2), to je x/3 + y/2 = 1; x/2 + y/3 = 1 je druga premica.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#napaka-odseka
besedilo: »Koeficienta nista odseka. Odseka dobiš z vstavljanjem $y = 0$ in $x = 0$ ali z deljenjem z desno stranjo: $\dfrac{x}{3} + \dfrac{y}{2} = 1$.« -/
theorem napaka_odseka : spl 2 3 (-6) = ods 3 2 ∧ spl 2 3 (-6) ∩ osX = {(3, 0)} ∧ spl 2 3 (-6) ∩ osY = {(0, 2)} ∧ spl 2 3 (-6) ≠ ods 2 3 := by
  have e : spl 2 3 (-6) = ods 3 2 := by
    ext ⟨x, y⟩; rw [v_spl, v_ods 3 2 _ _ (by norm_num) (by norm_num)]; constructor <;> intro h <;> linarith
  have o := ods_osi 3 2 (by norm_num) (by norm_num); refine ⟨e, by rw [e]; exact o.1, by rw [e]; exact o.2, fun h => ?_⟩
  have : ((3:ℝ), (0:ℝ)) ∈ ods 2 3 := by rw [← h, v_spl]; norm_num
  rw [v_ods 2 3 _ _ (by norm_num) (by norm_num)] at this; norm_num at this

/-- Pogoste napake 3: na premico s k₁ ≠ 0 je pravokotna natanko premica s k₂ = −1/k₁; pri k₁ = 2 to nista niti −2 niti 1/2.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#napaka-pravokotnica
besedilo: »Popravek: vzemi obratno vrednost in spremeni predznak, $k_2 = -\dfrac{1}{k_1}$; preveri, da je $k_1 k_2 = -1$.« -/
theorem napaka_pravok (k₁ k₂ n₁ n₂ : ℝ) (h : k₁ ≠ 0) : (Prav (eks k₁ n₁) (eks k₂ n₂) ↔ k₂ = -(1 / k₁)) ∧ (k₂ = -(1 / k₁) ↔ k₁ * k₂ = -1) ∧
    ¬ Prav (eks 2 n₁) (eks (-2) n₂) ∧ ¬ Prav (eks 2 n₁) (eks (1 / 2) n₂) := by
  have e : k₂ = -(1 / k₁) ↔ k₁ * k₂ = -1 := by
    constructor
    · rintro rfl; field_simp
    · intro h1; field_simp; linarith
  refine ⟨by rw [prav_eks, e], e, ?_, ?_⟩ <;> rw [prav_eks] <;> norm_num
/-- Predpostavka trditve `napaka_pravok` se da izpolniti (k₁ = 2). -/
example := napaka_pravok 2 (-(1 / 2)) 4 0 (by norm_num)

/-- Pogoste napake 4 (RAD): arctan 0,08 v radianih je ≈ 0,08 (|arctan 0,08 − 0,08| < 0,005), v stopinjah ≈ 4,57°; obrnjeno razmerje da kot, ki prvega dopolni do 90° (arctan(1/k) = 90° − arctan k za k > 0).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#napaka-rad
besedilo: »$\tan^{-1} 0{,}08$ v načinu RAD da $0{,}08$, ne $4{,}57^\circ$. Kdor deli pomik z dvigom, dobi kot, ki pravega dopolni do $90^\circ$.« -/
theorem napaka_rad (k : ℝ) (hk : 0 < k) : |arctan 0.08 - 0.08| < 0.005 ∧ arctan k⁻¹ * 180 / π = 90 - arctan k * 180 / π := by
  refine ⟨?_, stop_inv k hk⟩; obtain ⟨hL, hU⟩ := arctan_meje 0.08 (by norm_num) (by norm_num) 1
  norm_num [Finset.sum_range_succ] at hL hU; rw [abs_sub_lt_iff]; constructor <;> linarith

/-- Predpostavka `napaka_rad` se da izpolniti (k = 0,08). -/
example := napaka_rad 0.08 (by norm_num)

/-! ## Povzetek in Ponovitev -/

/-- Povzetek, eksplicitna oblika: vsaka premica ax + by + c = 0 z b ≠ 0 (nenavpična) ima natanko en zapis y = kx + n.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#povzetek-eksplicitna
besedilo: »| eksplicitna | $y = kx + n$ |« -/
theorem povzetek_eksplicitna (a b c : ℝ) (hb : b ≠ 0) : ∃! q : ℝ × ℝ, spl a b c = eks q.1 q.2 := by
  refine ⟨(-a / b, -c / b), spl_eks a b c hb, ?_⟩; rintro ⟨k, n⟩ h; simp only at h; rw [spl_eks a b c hb, eks_inj] at h
  exact Prod.ext h.1.symm h.2.symm
/-- Predpostavka trditve `povzetek_eksplicitna` se da izpolniti (3x − 4y + 12 = 0). -/
example := povzetek_eksplicitna 3 (-4) 12 (by norm_num)

/-- Povzetek, splošna oblika: vanjo gredo premice y = kx + n in navpične premice x = d.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#povzetek-splosna
besedilo: »| splošna | $ax + by + c = 0$ |« -/
theorem povzetek_splosna (k n d : ℝ) : eks k n = spl k (-1) n ∧ navp d = spl 1 0 (-d) := by
  constructor <;> ext ⟨x, y⟩
  · rw [v_spl, v_eks]; constructor <;> intro h <;> linarith
  · rw [v_spl]; change x = d ↔ _
    constructor <;> intro h <;> linarith

/-- Povzetek, odsekovna oblika: x/m + y/n = 1 (m, n ≠ 0) je premica nx + my − mn = 0.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#povzetek-odsekovna
besedilo: »| odsekovna | $\frac{x}{m} + \frac{y}{n} = 1$ |« -/
theorem povzetek_odsekovna (m n : ℝ) (hm : m ≠ 0) (hn : n ≠ 0) : ods m n = spl n m (-(m * n)) := by
  ext ⟨x, y⟩; rw [v_spl, v_ods m n _ _ hm hn]; constructor <;> intro h <;> linarith
/-- Predpostavki trditve `povzetek_odsekovna` se dasta izpolniti (m = 3, n = 2). -/
example := povzetek_odsekovna 3 2 (by norm_num) (by norm_num)

/-- Povzetek: pri b ≠ 0 je ax + by + c = 0 enaka y = kx + n natanko pri k = −a/b in n = −c/b.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#povzetek-k-splosna
besedilo: »Iz splošne oblike pri $b \neq 0$ dobiš $k = -\frac{a}{b}$.« -/
theorem povzetek_k_splosna (a b c k n : ℝ) (hb : b ≠ 0) : spl a b c = eks k n ↔ k = -a / b ∧ n = -c / b := by
  rw [spl_eks a b c hb, eks_inj]; exact and_congr eq_comm eq_comm
/-- Predpostavka trditve `povzetek_k_splosna` se da izpolniti (6x + 2y − 1 = 0). -/
example := povzetek_k_splosna 6 2 (-1) (-3) (1 / 2) (by norm_num)

/-- Povzetek: smerni koeficienti premic y = kx + n skozi dani točki (x₁ ≠ x₂) so natanko {(y₂ − y₁)/(x₂ − x₁)}.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#povzetek-dve-tocki
besedilo: »$$k = \frac{y_2 - y_1}{x_2 - x_1}$$« -/
theorem povzetek_dve_tocki (x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) : {k : ℝ | ∃ n, (x₁, y₁) ∈ eks k n ∧ (x₂, y₂) ∈ eks k n} = {(y₂ - y₁) / (x₂ - x₁)} := by
  ext k; simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff]
  exact ⟨fun ⟨n, hn⟩ => ((skozi_tocki k n x₁ y₁ x₂ y₂ h).mp hn).1, fun hk => ⟨y₁ - k * x₁, (skozi_tocki k _ x₁ y₁ x₂ y₂ h).mpr ⟨hk, rfl⟩⟩⟩
/-- Predpostavka trditve `povzetek_dve_tocki` se da izpolniti (A(−1, 2), B(3, 10)). -/
example := povzetek_dve_tocki (-1) 2 3 10 (by norm_num)

/-- Povzetek: premici sta vzporedni (sovpadata ali nimata skupne točke) natanko tedaj, ko je k₁ = k₂.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#povzetek-vzporedni
besedilo: »**Vzporedni** premici: $k_1 = k_2$.« -/
theorem povzetek_vzporedni (k₁ n₁ k₂ n₂ : ℝ) : Vzp (eks k₁ n₁) (eks k₂ n₂) ↔ k₁ = k₂ := vzp_eks k₁ n₁ k₂ n₂

/-- Povzetek: naklonski kot α leži v [0°, 180°) in je k = tan α.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#povzetek-naklonski
besedilo: »**Naklonski kot**: $k = \tan\alpha$, $0^\circ \le \alpha < 180^\circ$.« -/
theorem povzetek_naklonski (k : ℝ) : k = tan (naklon k) ∧ 0 ≤ naklon k ∧ naklon k < π := ⟨(naklon_tan k).symm, naklon_meje k⟩

/-- Povzetek: kot med premicama je med 0° in 90°; 0° je natanko pri vzporednih, 90° natanko pri pravokotnih premicah.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#povzetek-kot
besedilo: »**Kot med premicama**, $0^\circ \le \varphi \le 90^\circ$:« -/
theorem povzetek_kot (k₁ n₁ k₂ n₂ : ℝ) : 0 ≤ kotMed k₁ k₂ ∧ kotMed k₁ k₂ ≤ π / 2 ∧
    (kotMed k₁ k₂ = 0 ↔ Vzp (eks k₁ n₁) (eks k₂ n₂)) ∧ (kotMed k₁ k₂ = π / 2 ↔ Prav (eks k₁ n₁) (eks k₂ n₂)) := by
  refine ⟨(kotMed_meje k₁ k₂).1, (kotMed_meje k₁ k₂).2, ?_, ?_⟩
  · rw [vzp_eks]; constructor
    · intro h
      by_cases h1 : 1 + k₁ * k₂ = 0
      · rw [(kot_pravokotni k₁ k₂).mpr h1] at h; linarith [Real.pi_pos]
      · rw [kot_med_premicama k₁ k₂ h1, arctan_eq_zero_iff, abs_eq_zero, div_eq_zero_iff, or_iff_left h1] at h; linarith
    · rintro rfl; exact kot_vzporedni k₁
  · rw [prav_eks, kot_pravokotni]; constructor <;> intro h <;> linarith

/-- Ponovitev: smerni koeficient iz dveh točk (x₁ ≠ x₂) je tangens naklonskega kota premice skozi točki.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#ponovitev-k
besedilo: »$k = \frac{y_2 - y_1}{x_2 - x_1} = \tan\alpha$« -/
theorem ponovitev_k (k n x₁ y₁ x₂ y₂ : ℝ) (h : x₁ ≠ x₂) (h1 : (x₁, y₁) ∈ eks k n) (h2 : (x₂, y₂) ∈ eks k n) :
    k = (y₂ - y₁) / (x₂ - x₁) ∧ (y₂ - y₁) / (x₂ - x₁) = tan (naklon k) := by
  have e := ((skozi_tocki k n x₁ y₁ x₂ y₂ h).mp ⟨h1, h2⟩).1; exact ⟨e, by rw [naklon_tan, ← e]⟩
/-- Predpostavke trditve `ponovitev_k` se dajo izpolniti (y = 2x + 4, A(−1, 2), B(3, 10)). -/
example := ponovitev_k 2 4 (-1) 2 3 10 (by norm_num) (by rw [v_eks]; norm_num) (by rw [v_eks]; norm_num)

/-- Ponovitev: y = kx + n in ax + by + c = 0 sta pri b ≠ 0 ista premica s k = −a/b (in n = −c/b).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#ponovitev-obliki
besedilo: »$y = kx + n$; $ax + by + c = 0$: $k = -\frac{a}{b}$ (na pamet)« -/
theorem ponovitev_obliki (a b c : ℝ) (hb : b ≠ 0) : spl a b c = eks (-a / b) (-c / b) := spl_eks a b c hb
/-- Predpostavka trditve `ponovitev_obliki` se da izpolniti (3x − 4y + 12 = 0). -/
example := ponovitev_obliki 3 (-4) 12 (by norm_num)

/-- Ponovitev: premica x/m + y/n = 1 (m, n ≠ 0) seka os x natanko v (m, 0) in os y natanko v (0, n).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#ponovitev-odseka
besedilo: »$\frac{x}{m} + \frac{y}{n} = 1$, $m$, $n$ odseka na oseh« -/
theorem ponovitev_odseka (m n : ℝ) (hm : m ≠ 0) (hn : n ≠ 0) : ods m n ∩ osX = {(m, 0)} ∧ ods m n ∩ osY = {(0, n)} := ods_osi m n hm hn
/-- Predpostavki trditve `ponovitev_odseka` se dasta izpolniti (m = −5, n = 4). -/
example := ponovitev_odseka (-5) 4 (by norm_num) (by norm_num)

/-- Ponovitev: vzporednost in pravokotnost premic s smernima koeficientoma.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#ponovitev-lega
besedilo: »Vzporedni $k_1 = k_2$, pravokotni $k_1 k_2 = -1$« -/
theorem ponovitev_lega (k₁ n₁ k₂ n₂ : ℝ) : (Vzp (eks k₁ n₁) (eks k₂ n₂) ↔ k₁ = k₂) ∧
    (Prav (eks k₁ n₁) (eks k₂ n₂) ↔ k₁ * k₂ = -1) := ⟨vzp_eks _ _ _ _, prav_eks _ _ _ _⟩

/-- Ponovitev, Postopek 2: vzporednice imajo k₂ = k₁, pravokotnice (pri k₁ ≠ 0) pa k₂ = −1/k₁.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#postopek-k
besedilo: »Za vzporednico ali pravokotnico vzemi $k_2 = k_1$ ali $k_2 = -\frac{1}{k_1}$.« -/
theorem postopek_k (k₁ n₁ k₂ n₂ : ℝ) (h : k₁ ≠ 0) : (Vzp (eks k₁ n₁) (eks k₂ n₂) ↔ k₂ = k₁) ∧
    (Prav (eks k₁ n₁) (eks k₂ n₂) ↔ k₂ = -(1 / k₁)) := ⟨(vzp_eks _ _ _ _).trans eq_comm, (napaka_pravok k₁ k₂ n₁ n₂ h).1⟩
/-- Predpostavka trditve `postopek_k` se da izpolniti (k₁ = 3). -/
example := postopek_k 3 1 (-(1 / 3)) 2 (by norm_num)

/-- Ponovitev, Pazi na 1: pri 3x − 4y + 12 = 0 je k = −3/(−4) = 3/4 in ne 3.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#pazi-k
besedilo: »Pri $3x - 4y + 12 = 0$ je $k = -\frac{a}{b} = \frac{3}{4}$, ne $3$.« -/
theorem pazi_k (k n : ℝ) (h : spl 3 (-4) 12 = eks k n) : k = -3 / -4 ∧ k = 3 / 4 ∧ k ≠ 3 := by
  have e := (povzetek_k_splosna 3 (-4) 12 k n (by norm_num)).mp h; have e2 := (napaka_minus 3 (-4) 12 k n (by norm_num)).2 h; exact ⟨e.1, e2.1, e2.2⟩
/-- Predpostavka trditve `pazi_k` se da izpolniti (k = 3/4, n = 3). -/
example := pazi_k (3 / 4) 3 (p1_korak1 0 0).2.1

/-- Ponovitev, Pazi na 2: deljenje enačbe 2x + 3y = 6 s 6 da x/3 + y/2 = 1 z odsekoma 3 in 2.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#pazi-odseka
besedilo: »Odseka dobiš z deljenjem z desno stranjo: $2x + 3y = 6 \to \frac{x}{3} + \frac{y}{2} = 1$.« -/
theorem pazi_odseka : (∀ x y : ℝ, 2 * x + 3 * y = 6 ↔ x / 3 + y / 2 = 1) ∧ ods 3 2 ∩ osX = {(3, 0)} ∧ ods 3 2 ∩ osY = {(0, 2)} :=
  ⟨fun x y => ⟨fun h => by linarith, fun h => by linarith⟩, ods_osi 3 2 (by norm_num) (by norm_num)⟩

/-- Ponovitev, Pazi na 3: k₁k₂ = −1 velja natanko tedaj, ko je k₁ ≠ 0 in k₂ = −1/k₁ (obratna vrednost s spremenjenim predznakom).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#pazi-pravokotnica
besedilo: »Pravokotnica: obratna vrednost s spremenjenim predznakom, $k_1 k_2 = -1$.« -/
theorem pazi_pravokotnica (k₁ k₂ : ℝ) : k₁ * k₂ = -1 ↔ k₁ ≠ 0 ∧ k₂ = -(1 / k₁) := by
  constructor
  · intro h; have h0 : k₁ ≠ 0 := by rintro rfl; simp at h
    exact ⟨h0, (napaka_pravok k₁ k₂ 0 0 h0).2.1.mpr h⟩
  · rintro ⟨h0, h⟩; exact (napaka_pravok k₁ k₂ 0 0 h0).2.1.mp h

/-! ## Za maturo -/

/-- Naloga 1, korak 1: 3x + 2y − 1 = 0 je y = −3/2 x + 1/2, vzporedne premice so natanko tiste s k = −3/2.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m1-korak1
besedilo: »Iz $3x + 2y - 1 = 0$ izrazimo $y = -\dfrac{3}{2}x + \dfrac{1}{2}$, zato je $k = -\dfrac{3}{2}$. Vzporedna premica ima enak smerni koeficient.« -/
theorem m1_korak1 (k n : ℝ) : spl 3 2 (-1) = eks (-(3 / 2)) (1 / 2) ∧ (Vzp (spl 3 2 (-1)) (eks k n) ↔ k = -(3 / 2)) := by
  have e : spl 3 2 (-1) = eks (-(3 / 2)) (1 / 2) := by rw [spl_eks 3 2 (-1) (by norm_num)]; norm_num
  exact ⟨e, by rw [e, vzp_eks]; exact eq_comm⟩

/-- Naloga 1, korak 2: vzporednica skozi T(2, 3) je natanko y = −3/2 x + 6, zapisana kot y − 3 = −3/2(x − 2).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m1-korak2
besedilo: »Skozi $T$: $y - 3 = -\dfrac{3}{2}(x - 2)$, torej $y = -\dfrac{3}{2}x + 6$.« -/
theorem m1_korak2 (k n : ℝ) : (Vzp (spl 3 2 (-1)) (eks k n) ∧ ((2:ℝ), (3:ℝ)) ∈ eks k n ↔ k = -(3 / 2) ∧ n = 6) ∧
    stocko (-(3 / 2)) 2 3 = eks (-(3 / 2)) 6 := by
  constructor
  · rw [(m1_korak1 k n).2, v_eks]; constructor
    · rintro ⟨rfl, h⟩; exact ⟨rfl, by linarith⟩
    · rintro ⟨rfl, rfl⟩; norm_num
  · rw [(skozi_t _ _ _).1]; norm_num

/-- Naloga 1, korak 3: y = −3/2 x + 6 ⇔ 3x + 2y = 12 ⇔ x/4 + y/6 = 1.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m1-korak3
besedilo: »Pomnožimo z $2$ in uredimo: $3x + 2y = 12$. Delimo z $12$: $\dfrac{x}{4} + \dfrac{y}{6} = 1$.« -/
theorem m1_korak3 : eks (-(3 / 2)) 6 = {p | 3 * p.1 + 2 * p.2 = 12} ∧ {p : ℝ × ℝ | 3 * p.1 + 2 * p.2 = 12} = ods 4 6 := by
  constructor <;> ext ⟨x, y⟩
  · rw [v_eks]; change _ ↔ 3 * x + 2 * y = 12
    constructor <;> intro h <;> linarith
  · rw [v_ods 4 6 _ _ (by norm_num) (by norm_num)]; change 3 * x + 2 * y = 12 ↔ _
    constructor <;> intro h <;> linarith

/-- Naloga 1, RACUN: 3x + 2y − 1 = 0 ⇔ y = −3/2·x + 1/2 (k = −3/2); skozi T(2, 3): y − 3 = −3/2(x − 2) ⇔ y = −3/2·x + 6 ⇔ 3x + 2y = 12 ⇔ x/4 + y/6 = 1; odseka (4, 0) in (0, 6).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m1
besedilo: »Odgovor: $\dfrac{x}{4} + \dfrac{y}{6} = 1$.« -/
theorem m1 (x y : ℝ) : (3 * x + 2 * y - 1 = 0 ↔ y = -(3 / 2) * x + 1 / 2) ∧
    (y - 3 = -(3 / 2) * (x - 2) ↔ y = -(3 / 2) * x + 6) ∧ (y = -(3 / 2) * x + 6 ↔ 3 * x + 2 * y = 12) ∧
    (3 * x + 2 * y = 12 ↔ x / 4 + y / 6 = 1) ∧ ((3:ℝ) * 4 + 2 * 0 = 12 ∧ (3:ℝ) * 0 + 2 * 6 = 12) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Naloga 2 a), premica AB: skozi A(−2, 1) in B(4, 4) gre natanko premica s k₁ = 1/2, to je x − 2y + 4 = 0.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m2-ab
besedilo: »$k_1 = \dfrac{4 - 1}{4 - (-2)} = \dfrac{1}{2}$; skozi $A$: $y - 1 = \dfrac{1}{2}(x + 2)$, torej $2y - 2 = x + 2$ in $AB\colon x - 2y + 4 = 0$.« -/
theorem m2_ab (k n : ℝ) : (((-2:ℝ), (1:ℝ)) ∈ eks k n ∧ ((4:ℝ), (4:ℝ)) ∈ eks k n ↔ eks k n = spl 1 (-2) 4) ∧
    ((4:ℝ) - 1) / (4 - (-2)) = 1 / 2 ∧ stocko (1 / 2) (-2) 1 = spl 1 (-2) 4 ∧
    ∀ x y : ℝ, (y - 1 = 1 / 2 * (x + 2) ↔ 2 * y - 2 = x + 2) ∧ (2 * y - 2 = x + 2 ↔ x - 2 * y + 4 = 0) := by
  have e : spl 1 (-2) 4 = eks (1 / 2) 2 := by rw [spl_eks 1 (-2) 4 (by norm_num)]; norm_num
  refine ⟨?_, by norm_num, by rw [e, (skozi_t _ _ _).1]; norm_num, fun x y =>
    ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩⟩
  rw [e, eks_inj, v_eks, v_eks]; exact ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩

/-- Naloga 2 a), premica AC: skozi A(−2, 1) in C(3, −3) gre natanko premica s k₂ = −4/5, to je 4x + 5y + 3 = 0.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m2-ac
besedilo: »$k_2 = \dfrac{-3 - 1}{3 - (-2)} = -\dfrac{4}{5}$; skozi $A$: $y - 1 = -\dfrac{4}{5}(x + 2)$, torej $5y - 5 = -4x - 8$ in $AC\colon 4x + 5y + 3 = 0$.« -/
theorem m2_ac (k n : ℝ) : (((-2:ℝ), (1:ℝ)) ∈ eks k n ∧ ((3:ℝ), (-3:ℝ)) ∈ eks k n ↔ eks k n = spl 4 5 3) ∧
    ((-3:ℝ) - 1) / (3 - (-2)) = -(4 / 5) ∧ stocko (-(4 / 5)) (-2) 1 = spl 4 5 3 ∧ ∀ x y : ℝ, (y - 1 = -(4 / 5) * (x + 2) ↔ 5 * y - 5 = -4 * x - 8) ∧
    (5 * y - 5 = -4 * x - 8 ↔ 4 * x + 5 * y + 3 = 0) := by
  have e : spl 4 5 3 = eks (-(4 / 5)) (-(3 / 5)) := by rw [spl_eks 4 5 3 (by norm_num)]; norm_num
  refine ⟨?_, by norm_num, by rw [e, (skozi_t _ _ _).1]; norm_num, fun x y =>
    ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩⟩
  rw [e, eks_inj, v_eks, v_eks]; exact ⟨fun ⟨h1, h2⟩ => ⟨by linarith, by linarith⟩, by rintro ⟨rfl, rfl⟩; norm_num⟩

/-- Naloga 2 a), RACUN: k₁ = (4 − 1)/(4 − (−2)) = ½; y − 1 = ½(x + 2) ⇔ 2y − 2 = x + 2 ⇔ x − 2y + 4 = 0; k₂ = (−3 − 1)/(3 − (−2)) = −4/5; y − 1 = −4/5(x + 2) ⇔ 5y − 5 = −4x − 8 ⇔ 4x + 5y + 3 = 0; B in C ležita na premicah.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m2-a
besedilo: »Odgovor: $AB\colon x - 2y + 4 = 0$, $AC\colon 4x + 5y + 3 = 0$« -/
theorem m2_a (x y : ℝ) : ((4:ℝ) - 1) / (4 - (-2)) = 1 / 2 ∧ ((-3:ℝ) - 1) / (3 - (-2)) = -4 / 5 ∧
    (y - 1 = 1 / 2 * (x + 2) ↔ 2 * y - 2 = x + 2) ∧ (2 * y - 2 = x + 2 ↔ x - 2 * y + 4 = 0) ∧
    (y - 1 = -4 / 5 * (x + 2) ↔ 5 * y - 5 = -4 * x - 8) ∧ (5 * y - 5 = -4 * x - 8 ↔ 4 * x + 5 * y + 3 = 0) ∧
    (4:ℝ) - 2 * 4 + 4 = 0 ∧ (4:ℝ) * 3 + 5 * (-3) + 3 = 0 :=
  ⟨by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-- Naloga 2 b), korak 1: pri k₂ = −0,8 < 0 je naklonski kot top; za |k₂| = 0,8 je arctan 0,8 ≈ 38,66°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m2-top
besedilo: »Ker je $k_2 = -0{,}8 < 0$, je naklonski kot top. Za $|k_2| = 0{,}8$ dobimo $\tan^{-1} 0{,}8 \approx 38{,}66^\circ$.« -/
theorem m2_top : (-0.8:ℝ) < 0 ∧ π / 2 < naklon (-0.8) ∧ naklon (-0.8) < π ∧ |(-0.8:ℝ)| = 0.8 ∧ |arctan 0.8 * 180 / π - 38.66| < 0.005 :=
  ⟨by norm_num, (naklon_oster_top (-0.8)).2 (by norm_num), (naklon_meje _).2, by norm_num [abs_of_neg], st_08⟩

/-- Naloga 2 b), RACUN: k₂ = −0,8 < 0, naklonski kot je top: arctan 0,8 ≈ 38,66°, α₂ = 180° − 38,66° ≈ 141,34°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m2-b
besedilo: »Naklonski kot premice $AC$: $\alpha_2 \approx 180^\circ - 38{,}66^\circ = 141{,}34^\circ$.« -/
theorem m2_b : (-4:ℝ) / 5 = -0.8 ∧ naklon (-0.8) = π - arctan 0.8 ∧ |arctan 0.8 * 180 / π - 38.66| < 0.005 ∧
    |(π - arctan 0.8) * 180 / π - 141.34| < 0.005 := by
  refine ⟨by norm_num, ?_, st_08, ?_⟩
  · rw [naklon_neg (by norm_num), arctan_neg]; ring
  · have e : (π - arctan 0.8) * 180 / π = 180 - arctan 0.8 * 180 / π := by
      have := Real.pi_pos.ne'; field_simp
    rw [e]; have := st_08
    rw [abs_sub_lt_iff] at this ⊢; constructor <;> linarith

/-- Naloga 2 c), RACUN: tan φ = |(−4/5 − ½)/(1 + ½·(−4/5))| = (13/10)/(3/5) = 13/6, φ = arctan(13/6) ≈ 65,22°; arctan ½ + arctan 0,8 = arctan(13/6) < 90° (26,57° + 38,66° ≈ 65,2°).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m2-c
besedilo: »$\tan\varphi = \left|\dfrac{-\frac{4}{5} - \frac{1}{2}}{1 + \frac{1}{2} \cdot \left(-\frac{4}{5}\right)}\right| = \dfrac{\frac{13}{10}}{\frac{3}{5}} = \dfrac{13}{6}$, zato $\varphi = \tan^{-1} \dfrac{13}{6} \approx 65{,}22^\circ$.« -/
theorem m2_c : |((-4:ℝ) / 5 - 1 / 2) / (1 + 1 / 2 * (-4 / 5))| = (13 / 10) / (3 / 5) ∧
    ((13:ℝ) / 10) / (3 / 5) = 13 / 6 ∧ kotMed (1 / 2) (-4 / 5) = arctan (13 / 6) ∧ |arctan (13 / 6) * 180 / π - 65.22| < 0.005 ∧
    arctan 0.5 + arctan 0.8 = arctan (13 / 6) ∧ arctan 0.5 + arctan 0.8 < π / 2 ∧
    |(arctan 0.5 * 180 / π + arctan 0.8 * 180 / π) - 65.22| < 0.005 ∧ (26.57:ℝ) + 38.66 = 65.23 := by
  have hs : arctan 0.5 + arctan 0.8 = arctan (13 / 6) := by rw [arctan_add (by norm_num)]; norm_num
  have h := stop_inv (6 / 13) (by norm_num); rw [show ((6:ℝ) / 13)⁻¹ = 13 / 6 by norm_num] at h
  have hdeg : |arctan (13 / 6) * 180 / π - 65.22| < 0.005 := by
    rw [h]; exact abs_komplement (by have := st_613; norm_num at this ⊢; exact this)
  refine ⟨by norm_num [abs_div], by norm_num, ?_, hdeg, hs, arctan_add_arctan_lt_pi_div_two (by norm_num), ?_, by norm_num⟩
  · rw [kot_med_premicama _ _ (by norm_num)]; norm_num
  · have e : arctan 0.5 * 180 / π + arctan 0.8 * 180 / π = arctan (13 / 6) * 180 / π := by
      rw [← hs]; ring
    rw [e]; exact hdeg

/-- Naloga 2 c): notranji kot BAC trikotnika A(−2, 1), B(4, 4), C(3, −3) je arctan(13/6) ≈ 65,22°, oster in enak kotu φ med premicama AB in AC; poltrak AB se dviga pod kotom ≈ 26,57°, poltrak AC spušča pod ≈ 38,66°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#m2-notranji
besedilo: »Točki $B$ in $C$ ležita desno od $A$: poltrak $AB$ se dviga pod kotom $\tan^{-1} 0{,}5 \approx 26{,}57^\circ$, poltrak $AC$ pa se spušča pod kotom $38{,}66^\circ$ glede na vodoravnico. Kot med poltrakoma je približno $26{,}57^\circ + 38{,}66^\circ \approx 65{,}2^\circ$, kar je manj kot $90^\circ$, zato je notranji kot oster in enak $\varphi$.« -/
theorem m2_notranji : EuclideanGeometry.angle (!₂[4, 4] : EuclideanSpace ℝ (Fin 2)) !₂[-2, 1] !₂[3, -3] = arctan 0.5 + arctan 0.8 ∧
    EuclideanGeometry.angle (!₂[4, 4] : EuclideanSpace ℝ (Fin 2)) !₂[-2, 1] !₂[3, -3] = kotMed (1 / 2) (-4 / 5) ∧
    EuclideanGeometry.angle (!₂[4, 4] : EuclideanSpace ℝ (Fin 2)) !₂[-2, 1] !₂[3, -3] < π / 2 ∧
    |arctan 0.5 * 180 / π - 26.57| < 0.005 ∧ |arctan 0.8 * 180 / π - 38.66| < 0.005 ∧
    |(arctan 0.5 + arctan 0.8) * 180 / π - 65.2| < 0.05 ∧ (-2:ℝ) < 4 ∧ (-2:ℝ) < 3 := by
  have h : EuclideanGeometry.angle (!₂[4, 4] : EuclideanSpace ℝ (Fin 2)) !₂[-2, 1] !₂[3, -3] =
      arctan 0.5 + arctan 0.8 := by
    unfold EuclideanGeometry.angle; have e1 : (!₂[4, 4] : EuclideanSpace ℝ (Fin 2)) -ᵥ !₂[-2, 1] = (6:ℝ) • !₂[1, 0.5] := by
      ext i; fin_cases i <;> norm_num
    have e2 : (!₂[3, -3] : EuclideanSpace ℝ (Fin 2)) -ᵥ !₂[-2, 1] = (5:ℝ) • !₂[1, -0.8] := by
      ext i; fin_cases i <;> norm_num
    have p1 : 0 < arctan 0.5 := arctan_pos.mpr (by norm_num)
    have p2 : 0 < arctan 0.8 := arctan_pos.mpr (by norm_num)
    rw [e1, e2, InnerProductGeometry.angle_smul_left_of_pos _ _ (by norm_num),
      InnerProductGeometry.angle_smul_right_of_pos _ _ (by norm_num), kot_smeri, arctan_neg,
      abs_of_neg (by linarith)]
    ring
  obtain ⟨_, _, c3, _, c5, c6, _, _⟩ := m2_c
  refine ⟨h, by rw [h, c5, c3], by rw [h]; exact c6, st_05, st_08, ?_, by norm_num, by norm_num⟩; have a := abs_lt.mp st_05; have b := abs_lt.mp st_08
  rw [add_mul, add_div, abs_lt]; constructor <;> linarith [a.1, a.2, b.1, b.2]

/-! ## Ustna vprašanja, Na sliki -/

/-- Ustno vprašanje 2: pri k > 0 je kot pri izbrani točki v pravokotnem trikotniku s pomikom d > 0 in dvigom kd naklonski kot α, tan α = kd/d = k za vsak d; pri k < 0 je α top, sokot 180° − α oster s tangensom |k|, zato tan α = −|k| = k.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#ustno2
besedilo: »Na naraščajoči premici izberemo točko in se od nje premaknemo za pomik $d > 0$ v desno; premica se pri tem dvigne za $kd$. Pomik, dvig in del premice tvorijo pravokotni trikotnik, v katerem je naklonski kot $\alpha$ ob vodoravni kateti. Tangens kota je razmerje nasprotne in priležne katete, torej $\tan\alpha = \dfrac{kd}{d} = k$, kar je neodvisno od izbire $d$. Pri padajoči premici je naklonski kot top; njegov sokot $180^\circ - \alpha$ je oster in ima tangens $|k|$, zato je $\tan\alpha = -\tan(180^\circ - \alpha) = -|k| = k$.« -/
theorem ustno2 (x y d k : ℝ) (hd : 0 < d) :
    (0 < k → tan (EuclideanGeometry.angle (!₂[x + d, y] : EuclideanSpace ℝ (Fin 2)) !₂[x, y] !₂[x + d, y + k * d]) = k * d / d ∧ k * d / d = k) ∧
    (k < 0 → π / 2 < naklon k ∧ 0 < π - naklon k ∧ π - naklon k < π / 2 ∧ tan (π - naklon k) = |k| ∧
    tan (naklon k) = -tan (π - naklon k) ∧ -tan (π - naklon k) = -|k| ∧ -|k| = k) := by
  constructor
  · intro hk; rw [trikotnik x y d k hd hk, naklon_tan, mul_div_cancel_right₀ _ hd.ne']; exact ⟨rfl, rfl⟩
  · intro hk; have h1 := (naklon_oster_top k).2 hk; have h2 := (naklon_meje k).2
    have h3 : tan (π - naklon k) = |k| := by rw [tan_pi_sub, naklon_tan, abs_of_neg hk]
    refine ⟨h1, by linarith, by linarith, h3, ustno2_top _, by rw [h3], by rw [abs_of_neg hk, neg_neg]⟩
/-- Predpostavke trditve `ustno2` se dajo izpolniti (d = 2, k = 3 in k = −3). -/
example := (ustno2 0 0 2 3 (by norm_num)).1 (by norm_num)
example := (ustno2 0 0 2 (-3) (by norm_num)).2 (by norm_num)

/-- Ustno 3: y = 2x + 1 je vzporedna y = 2x − 3 (nimata skupne točke) in pravokotna na y = −½x (2·(−½) = −1).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#ustno3
besedilo: »Premica $y = 2x + 1$ je na primer vzporedna premici $y = 2x - 3$ in pravokotna na premico $y = -\dfrac{1}{2}x$.« -/
theorem ustno3 : (∀ x : ℝ, 2 * x + 1 ≠ 2 * x - 3) ∧ (2:ℝ) * (-(1 / 2)) = -1 := ⟨fun x h => by linarith, by norm_num⟩

/-- Na sliki: ostri in topi kot med premicama se dopolnjujeta do 180°; stopnici 0,75 gor in 0,5 dol.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#na-sliki
besedilo: »Ostri in topi kot se dopolnjujeta do $180^\circ$.« -/
theorem na_sliki (k₁ k₂ x : ℝ) : (kotMed k₁ k₂ ≤ π / 2 ∧ kotMed k₁ k₂ + max |naklon k₂ - naklon k₁| (π - |naklon k₂ - naklon k₁|) = π) ∧
    (0.75 * (x + 1)) - 0.75 * x = (0.75:ℝ) ∧ (-0.5 * (x + 1) + 5) - (-0.5 * x + 5) = (-0.5:ℝ) := by
  refine ⟨⟨(kotMed_meje k₁ k₂).2, ?_⟩, by ring, by ring⟩; unfold kotMed ostri; rw [min_add_max]; ring

/-- Bolj natančno: manjši od kotov, ki ju oklepata smeri (1, k₁) in (1, k₂), je |α₂ − α₁| oziroma 180° minus to; njegov tangens je pri 1 + k₁k₂ ≠ 0 enak |(k₂ − k₁)/(1 + k₁k₂)|.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#natancno-kot
besedilo: »Kot med premicama je razlika naklonskih kotov, $\varphi = |\alpha_2 - \alpha_1|$ (oziroma $180^\circ$ minus to). Iz $\tan\alpha_1 = k_1$ in $\tan\alpha_2 = k_2$ pride formula za $\tan\varphi$« -/
theorem natancno_kot (k₁ k₂ : ℝ) (h : 1 + k₁ * k₂ ≠ 0) : ostri (InnerProductGeometry.angle (!₂[1, k₁] : EuclideanSpace ℝ (Fin 2)) !₂[1, k₂]) =
    min |naklon k₂ - naklon k₁| (π - |naklon k₂ - naklon k₁|) ∧ tan (naklon k₁) = k₁ ∧ tan (naklon k₂) = k₂ ∧
    tan (min |naklon k₂ - naklon k₁| (π - |naklon k₂ - naklon k₁|)) = |(k₂ - k₁) / (1 + k₁ * k₂)| := by
  refine ⟨?_, naklon_tan k₁, naklon_tan k₂, (tan_kot k₁ k₂ h).1⟩; have e := kotMed_arctan k₁ k₂; rw [kot_smeri]; unfold kotMed ostri at *
  rw [abs_abs]; exact e.symm
/-- Predpostavka trditve `natancno_kot` se da izpolniti (k₁ = 2, k₂ = −1). -/
example := natancno_kot 2 (-1) (by norm_num)

/-- Bolj natančno: vsaka premica (skozi različni točki A, B) ima splošno obliko; navpična x = d nima eksplicitne; navpične in vodoravne premice in premice skozi izhodišče nimajo odsekovne oblike (m, n ≠ 0).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#katera-oblika
besedilo: »Samo splošna. Eksplicitna izpusti navpične premice, odsekovna pa še premice skozi izhodišče in vodoravne premice.« -/
theorem katera_oblika : (∀ A B : ℝ × ℝ, A ≠ B → ∃ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ {P | ∃ t : ℝ, P = A + t • (B - A)} = spl a b c) ∧
    (∀ d k n : ℝ, navp d ≠ eks k n) ∧ (∀ m n : ℝ, m ≠ 0 → n ≠ 0 → (0, 0) ∉ ods m n ∧ ∀ d, ods m n ≠ navp d ∧ ods m n ≠ eks 0 d) := by
  refine ⟨?_, navp_ne_eks, fun m n hm hn => ⟨?_, fun d => ⟨fun h => ?_, fun h => ?_⟩⟩⟩
  · rintro ⟨a₁, a₂⟩ ⟨b₁, b₂⟩ hAB; have hne : b₂ - a₂ ≠ 0 ∨ a₁ - b₁ ≠ 0 := by
      by_contra hc; push Not at hc; exact hAB (Prod.ext (by simp only; linarith [hc.2]) (by simp only; linarith [hc.1]))
    refine ⟨b₂ - a₂, a₁ - b₁, -((b₂ - a₂) * a₁ + (a₁ - b₁) * a₂), hne, ?_⟩; ext ⟨x, y⟩; rw [v_spl]
    simp only [Set.mem_ofPred_eq, Prod.mk_sub_mk, Prod.smul_mk, Prod.mk_add_mk, Prod.mk.injEq, smul_eq_mul]; constructor
    · rintro ⟨t, rfl, rfl⟩; ring
    · intro h; rcases hne with h1 | h1
      · refine ⟨(y - a₂) / (b₂ - a₂), ?_, ?_⟩
        · field_simp; linear_combination h
        · field_simp; ring
      · have h1' : b₁ - a₁ ≠ 0 := fun h0 => h1 (by linarith)
        refine ⟨(x - a₁) / (b₁ - a₁), ?_, ?_⟩
        · field_simp; ring
        · field_simp; linear_combination -h
  · rw [v_ods m n _ _ hm hn]; intro h; exact mul_ne_zero hm hn (by linarith)
  · have h1 : (m, (0:ℝ)) ∈ navp d := by rw [← h, v_ods m n _ _ hm hn]; ring
    have h2 : ((0:ℝ), n) ∈ navp d := by rw [← h, v_ods m n _ _ hm hn]; ring
    exact hm (Eq.trans h1 (Eq.symm h2))
  · have h1 : (m, (0:ℝ)) ∈ eks 0 d := by rw [← h, v_ods m n _ _ hm hn]; ring
    have h2 : ((0:ℝ), n) ∈ eks 0 d := by rw [← h, v_ods m n _ _ hm hn]; ring
    rw [v_eks] at h1 h2; exact hn (by linarith)
/-- Predpostavke trditve `katera_oblika` se dajo izpolniti (A(0, 0), B(1, 2); m = 3, n = 2). -/
example := katera_oblika.1 (0, 0) (1, 2) (by simp)
example := katera_oblika.2.2 3 2 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: premica skozi A(3, 0) in B(0, 2) je x/3 + y/2 = 1; x/2 + y/3 = 1 in 3x + 2y = 1 ne gresta skozi A, x/3 − y/2 = 1 ne gre skozi B.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri-1
besedilo: »Odseka sta $m = 3$ in $n = 2$, zato $\dfrac{x}{3} + \dfrac{y}{2} = 1$.« -/
theorem preveri_1 : ((3:ℝ) / 3 + 0 / 2 = 1 ∧ (0:ℝ) / 3 + 2 / 2 = 1) ∧ (3:ℝ) / 2 + 0 / 3 ≠ 1 ∧
    (3:ℝ) * 3 + 2 * 0 ≠ 1 ∧ (0:ℝ) / 3 - 2 / 2 ≠ 1 := by norm_num

/-- Preveri se 1, 3x + 2y = 1: odseka sta 1/3 in 1/2 (obratni vrednosti koeficientov), ne 3 in 2; v x/m + y/n = 1 sta odseka imenovalca m in n.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri1-imenovalca
besedilo: »Odseka nista koeficienta, ampak imenovalca: $\dfrac{x}{m} + \dfrac{y}{n} = 1$.« -/
theorem preveri1_imenovalca (m n : ℝ) (hm : m ≠ 0) (hn : n ≠ 0) : (ods m n ∩ osX = {(m, 0)} ∧
    ods m n ∩ osY = {(0, n)}) ∧ spl 3 2 (-1) = ods (1 / 3) (1 / 2) ∧ ((3:ℝ), (0:ℝ)) ∉ spl 3 2 (-1) := by
  refine ⟨ods_osi m n hm hn, ?_, by rw [v_spl]; norm_num⟩; ext ⟨x, y⟩; rw [v_spl, v_ods _ _ _ _ (by norm_num) (by norm_num)]
  constructor <;> intro h <;> linarith
/-- Predpostavki trditve `preveri1_imenovalca` se dasta izpolniti (m = 3, n = 2). -/
example := preveri1_imenovalca 3 2 (by norm_num) (by norm_num)

/-- Preveri se 2: premici y = 2x in y = −1/2 x + 3 sta pravokotni (k₁k₂ = −1), nista vzporedni (to bi bili pri k₁ = k₂).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri2-pogoj
besedilo: »Vzporedni bi bili pri $k_1 = k_2$. Tu je $k_1 \cdot k_2 = -1$, kar je pogoj za pravokotnost.« -/
theorem preveri2_pogoj : (∀ k₁ n₁ k₂ n₂ : ℝ, Vzp (eks k₁ n₁) (eks k₂ n₂) ↔ k₁ = k₂) ∧
    ¬ Vzp (eks 2 0) (eks (-(1 / 2)) 3) ∧ (2:ℝ) * -(1 / 2) = -1 ∧ Prav (eks 2 0) (eks (-(1 / 2)) 3) := by
  refine ⟨vzp_eks, ?_, by norm_num, ?_⟩
  · rw [vzp_eks]; norm_num
  · rw [prav_eks]; norm_num

/-- Preveri se 2: pri y = 2x in y = −½x + 3 je 1 + 2·(−½) = 0, premici sta pravokotni, φ = 90°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri-2
besedilo: »$1 + 2 \cdot \left(-\dfrac{1}{2}\right) = 0$, z $0$ ne delimo. Tangens kota $90^\circ$ ne obstaja, premici pa sta pravokotni.« -/
theorem preveri_2 : (1:ℝ) + 2 * (-(1 / 2)) = 0 ∧ kotMed 2 (-(1 / 2)) = π / 2 := ⟨by norm_num, (kot_pravokotni _ _).mpr (by norm_num)⟩

/-- Preveri se 3, RACUN: k = 0,4/5 = 0,08, α = arctan 0,08 ≈ 4,57°; 90 − 4,57 = 85,43; napačni odgovori 0,08, 85,43 in 82,87 niso kot α v stopinjah.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri-3
besedilo: »$k = \dfrac{0{,}4\,\text{m}}{5\,\text{m}} = 0{,}08$, $\alpha = \tan^{-1} 0{,}08 \approx 4{,}57^\circ$.« -/
theorem preveri_3 : (0.4:ℝ) / 5 = 0.08 ∧ |arctan 0.08 * 180 / π - 4.57| < 0.005 ∧ (90:ℝ) - 4.57 = 85.43 ∧
    arctan 0.08 * 180 / π ≠ 0.08 ∧ arctan 0.08 * 180 / π ≠ 85.43 ∧ arctan 0.08 * 180 / π ≠ 82.87 := by
  have hb : |arctan 0.08 * 180 / π - 4.57| < 0.005 := by
    obtain ⟨hL, hU⟩ := arctan_meje 0.08 (by norm_num) (by norm_num) 2
    refine stopinje_iz_mej hL hU (by norm_num) (by norm_num) ?_ ?_ <;> norm_num [Finset.sum_range_succ]
  have h2 := abs_lt.mp hb; refine ⟨by norm_num, hb, by norm_num, ?_, ?_, ?_⟩ <;> intro h <;> rw [h] at h2 <;> norm_num at h2

/-- Preveri se 3, napačni odgovor 82,87: dvig 40 cm je 0,4 m, zato k = 0,4/5 = 0,08; 40/5 = 8 da arctan 8 ≈ 82,87°.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri3-cm
besedilo: »Centimetrov nisi pretvoril v metre: $\dfrac{40}{5} = 8$ ni pravi $k$.« -/
theorem preveri3_cm : (40:ℝ) / 5 = 8 ∧ (40 / 100 : ℝ) / 5 = 0.08 ∧ (8:ℝ) ≠ 0.08 ∧ |arctan 8 * 180 / π - 82.87| < 0.005 := by
  have h := stop_inv (1 / 8) (by norm_num); rw [show ((1:ℝ) / 8)⁻¹ = 8 by norm_num] at h; refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rw [h]; exact abs_komplement (by have := st_18; norm_num at this ⊢; exact this)

/-- Preveri se 4: premica ax + 2y − 6 = 0 ima (iz 2y = −ax + 6) smerni koeficient −a/2; pri a = 6 je −3, ne 3.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri4-minus
besedilo: »Pozabil si minus: iz $2y = -ax + 6$ sledi $k = -\dfrac{a}{2}$.« -/
theorem preveri4_minus (a k n : ℝ) : (∀ x y : ℝ, (x, y) ∈ spl a 2 (-6) ↔ 2 * y = -a * x + 6) ∧
    (spl a 2 (-6) = eks k n ↔ k = -a / 2 ∧ n = 3) ∧ ¬ Vzp (spl 6 2 (-6)) (eks 3 1) := by
  refine ⟨fun x y => ?_, ?_, ?_⟩
  · rw [v_spl]; constructor <;> intro h <;> linarith
  · rw [povzetek_k_splosna a 2 (-6) k n (by norm_num)]; norm_num
  · rw [spl_eks 6 2 (-6) (by norm_num), vzp_eks]; norm_num

/-- Preveri se 4, napačni odgovor −2/3: dobimo ga iz −2/a = 3 (obrnjen ulomek); premica −2/3 x + 2y − 6 = 0 ima k = 1/3 in ni vzporedna y = 3x + 1.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri4-obrnjen
besedilo: »To bi dobil, če bi bil $k = -\dfrac{2}{a}$; ulomek je obrnjen.« -/
theorem preveri4_obrnjen (a : ℝ) : (-2 / a = 3 ↔ a = -2 / 3) ∧ ¬ Vzp (spl (-2 / 3) 2 (-6)) (eks 3 1) := by
  constructor
  · constructor
    · intro h; have ha : a ≠ 0 := by rintro rfl; norm_num at h
      rw [div_eq_iff ha] at h; linarith
    · rintro rfl; norm_num
  · rw [spl_eks _ 2 (-6) (by norm_num), vzp_eks]; norm_num

/-- Preveri se 4, napačni odgovor 2/3: premica 2/3 x + 2y − 6 = 0 ima k = −1/3 in je na y = 3x + 1 pravokotna, ne vzporedna; vzporedni sta natanko pri −a/2 = 3.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri4-pravokotna
besedilo: »To je pogoj za pravokotnost ($k = -\dfrac{1}{3}$), vzporedni premici pa imata enaka $k$.« -/
theorem preveri4_pravokotna : spl (2 / 3) 2 (-6) = eks (-(1 / 3)) 3 ∧ Prav (spl (2 / 3) 2 (-6)) (eks 3 1) ∧
    ¬ Vzp (spl (2 / 3) 2 (-6)) (eks 3 1) ∧ ∀ a, Vzp (spl a 2 (-6)) (eks 3 1) ↔ a = -6 := by
  have e : spl (2 / 3) 2 (-6) = eks (-(1 / 3)) 3 := by rw [spl_eks _ 2 (-6) (by norm_num)]; norm_num
  refine ⟨e, by rw [e, prav_eks]; norm_num, by rw [e, vzp_eks]; norm_num, fun a => ?_⟩; rw [spl_eks a 2 (-6) (by norm_num), vzp_eks]
  exact ⟨fun h => by linarith, fun h => by subst h; norm_num⟩

/-- Preveri se 4, RACUN: ax + 2y − 6 = 0 ima k = −a/2; vzporedna y = 3x + 1 natanko pri −a/2 = 3 ⇔ a = −6; tedaj −6x + 2y − 6 = 0 ⇔ y = 3x + 3.
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri-4
besedilo: »$k = -\dfrac{a}{2} = 3$, torej $a = -6$. Premica je $-6x + 2y - 6 = 0$ oziroma $y = 3x + 3$.« -/
theorem preveri_4 (a x y : ℝ) : (a * x + 2 * y - 6 = 0 ↔ y = -a / 2 * x + 3) ∧ (-a / 2 = 3 ↔ a = -6) ∧ (-6 * x + 2 * y - 6 = 0 ↔ y = 3 * x + 3) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by subst h; norm_num⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Preveri se 5, RACUN: α₁ = 45° (k = 1), α₂ = 60° (k = √3), kot med letvama je 60° − 45° = 15° (ne 105°, 75° ali 60°).
trditev: MAT-SS-1/enacbe-premice-in-kot-med-premicama#preveri-5
besedilo: »$\alpha_1 = 45^\circ$ ($k = 1$), $\alpha_2 = 60^\circ$ ($k = \sqrt{3}$), zato $\varphi = 60^\circ - 45^\circ = 15^\circ$.« -/
theorem preveri_5 : arctan (√3) * 180 / π - arctan 1 * 180 / π = 15 ∧ kotMed 1 (√3) * 180 / π = 15 := by
  have hp := Real.pi_pos; have hd : arctan (√3) - arctan 1 = π / 12 := by rw [arctan_sqrt_three, arctan_one]; ring
  have hn : (0:ℝ) ≤ √3 := Real.sqrt_nonneg 3
  constructor
  · rw [arctan_sqrt_three, arctan_one]; field_simp; ring
  · rw [kotMed_arctan, hd]; unfold ostri; rw [abs_of_pos (by positivity), min_eq_left (by linarith)]; field_simp; ring

end Evklid.Lekcije.MAT_SS_1.EnacbePremiceInKotMedPremicama
