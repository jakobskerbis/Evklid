/-
vir: content/lessons/MAT-OS-6/osnovne-konstrukcije.md
sha256: 53fb84f6bad0c60fa0cc2f3413026085af3e54674d9c036d16768a374f30cfb8
Model: točke so v evklidskem prostoru `P` (»v ravnini«: `finrank ℝ V = 2`; obstoj presečišč lokov je dokazan v ravnini ℂ). Lok
s središčem A in polmerom r je del krožnice, zato je presečišče lokov okrog A in B točka X z |XA| = |XB| = r (celi krožnici).
Simetrala daljice je Mathlibov `perpBisector A B`; dokazano je, da je to premica skozi razpolovišče, pravokotna na AB, in da je
enaka premici skozi presečišči lokov. `kot A V B` je velikost kota ∠AVB v stopinjah. Simetrala kota (`SimKota A V B S`):
poltrak VS je med krakoma VA in VB (S − V je nenegativna kombinacija A − V in B − V) in z njima oklepa enaka kota. Razdalja od
premice oz. kraka je `Metric.infDist`, krak je množica točk V + t(A − V), t ≥ 0. Enote (cm) so izpuščene.
Lean: kot z izrojenim krakom (točka v vrhu) je v Mathlibu 90°; vsebina trditev o pravem kotu je za točke zunaj vrha.
Ni v Leanu: zgodbe (radar, planinec kot zgodba, vetrokaz, smreke, zbiralnik); risbe in simulacija; navodila za delo s šestilom in
ravnilom, vrstni red korakov, preverjanje z merjenjem; da vsaka točka med krakoma, ki je enako oddaljena od krakov, leži na
simetrali kota (dokazana je obratna smer: točke simetrale so enako oddaljene od krakov); tabela oznak.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.OsnovneKonstrukcije

open Real Module
open scoped Affine

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Velikost kota ∠AVB v stopinjah (vrh je drugi). -/
noncomputable def kot (A O B : P) : ℝ := EuclideanGeometry.angle A O B * 180 / π

/-- Poltrak OS je med krakoma OA in OB. -/
def Med (A O B S : P) : Prop := ∃ s t : ℝ, 0 ≤ s ∧ 0 ≤ t ∧ S -ᵥ O = s • (A -ᵥ O) + t • (B -ᵥ O)

/-- Poltrak OS je simetrala kota ∠AOB: leži med krakoma in z njima oklepa enaka kota. -/
def SimKota (A O B S : P) : Prop := S ≠ O ∧ Med A O B S ∧ kot A O S = kot S O B

/-- Krak kota (poltrak) iz O skozi A. -/
def krak (O A : P) : Set P := {X | ∃ t : ℝ, 0 ≤ t ∧ X = t • (A -ᵥ O) +ᵥ O}

/-! ## Simetrala daljice -/

/-- Vsaka točka simetrale daljice je enako oddaljena od A in B, in obratno.
trditev: MAT-OS-6/osnovne-konstrukcije#tocke-simetrale
besedilo: »**Vsaka točka simetrale je enako oddaljena od $A$ in $B$.**« -/
theorem tocke_simetrale (A B X : P) : X ∈ AffineSubspace.perpBisector A B ↔ dist X A = dist X B :=
  AffineSubspace.mem_perpBisector_iff_dist_eq

/-- Simetrala daljice gre skozi razpolovišče in je pravokotna na daljico; njene točke so enako oddaljene od A in B.
trditev: MAT-OS-6/osnovne-konstrukcije#simetrala-je
besedilo: »Simetrala daljice je premica skozi razpolovišče, ki z daljico oklepa $90^\circ$. Vse njene točke so enako oddaljene od $A$ in $B$.« -/
theorem simetrala_je (A B : P) : midpoint ℝ A B ∈ AffineSubspace.perpBisector A B ∧
    (AffineSubspace.perpBisector A B).direction ⟂ (line[ℝ, A, B]).direction ∧
    (∀ X ∈ AffineSubspace.perpBisector A B, dist X A = dist X B) ∧
    ∀ X ∈ AffineSubspace.perpBisector A B, kot X (midpoint ℝ A B) B = 90 := by
  refine ⟨AffineSubspace.midpoint_mem_perpBisector A B, ?_, fun X hX => (tocke_simetrale A B X).mp hX, ?_⟩
  · rw [AffineSubspace.direction_perpBisector, direction_affineSpan, vectorSpan_pair_rev]
    exact Submodule.isOrtho_orthogonal_left _
  · intro X hX
    have h := AffineSubspace.mem_perpBisector_iff_inner_eq_zero.mp hX
    have h2 : inner ℝ (X -ᵥ midpoint ℝ A B) (B -ᵥ midpoint ℝ A B) = 0 := by
      rw [right_vsub_midpoint, inner_smul_right, h, mul_zero]
    have hp := Real.pi_pos.ne'
    rw [kot, EuclideanGeometry.angle, (InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two _ _).mp h2]
    field_simp
    norm_num

example := (simetrala_je (0 : ℂ) 2).2.2.2 (midpoint ℝ 0 2) (AffineSubspace.midpoint_mem_perpBisector _ _)

/-- Konstrukcija: premica skozi različni presečišči C, D enakih krožnic okrog A in B je simetrala daljice AB (v ravnini).
pomozno -/
theorem premica_presecisc (hV : finrank ℝ V = 2) {A B C D : P} {r : ℝ} (hAB : A ≠ B) (hCD : C ≠ D)
    (hC : dist C A = r ∧ dist C B = r) (hD : dist D A = r ∧ dist D B = r) :
    line[ℝ, C, D] = AffineSubspace.perpBisector A B := by
  have : FiniteDimensional ℝ V := Module.finite_of_finrank_eq_succ hV
  have h1 : C ∈ AffineSubspace.perpBisector A B := (tocke_simetrale A B C).mpr (hC.1.trans hC.2.symm)
  have h2 : D ∈ AffineSubspace.perpBisector A B := (tocke_simetrale A B D).mpr (hD.1.trans hD.2.symm)
  have hle : line[ℝ, C, D] ≤ AffineSubspace.perpBisector A B := affineSpan_pair_le_of_mem_of_mem h1 h2
  have f1 : finrank ℝ (line[ℝ, C, D]).direction = 1 := by
    rw [direction_affineSpan, vectorSpan_pair]; exact finrank_span_singleton (vsub_ne_zero.mpr hCD)
  have f2 : finrank ℝ (AffineSubspace.perpBisector A B).direction = 1 := by
    rw [AffineSubspace.direction_perpBisector]
    have := Submodule.finrank_add_finrank_orthogonal (ℝ ∙ (B -ᵥ A))
    have h3 : finrank ℝ (ℝ ∙ (B -ᵥ A)) = 1 := finrank_span_singleton (vsub_ne_zero.mpr hAB.symm)
    omega
  exact AffineSubspace.eq_of_direction_eq_of_nonempty_of_le
    (Submodule.eq_of_le_of_finrank_eq (AffineSubspace.direction_le hle) (by rw [f1, f2]))
    ⟨C, left_mem_affineSpan_pair ℝ C D⟩ hle

/-- Presečišče krožnic s polmerom r okrog A in B obstaja le pri r ≥ |AB|/2; pri r = |AB|/2 je to razpolovišče.
pomozno -/
theorem presecisce_nujno {A B X : P} {r : ℝ} (h : dist X A = r ∧ dist X B = r) :
    dist A B / 2 ≤ r ∧ (r = dist A B / 2 → X = midpoint ℝ A B) := by
  have h1 := dist_triangle A X B
  rw [dist_comm A X, h.1, h.2] at h1
  refine ⟨by linarith, fun hr => ?_⟩
  exact eq_midpoint_of_dist_eq_half (by rw [dist_comm, h.1, hr]) (by rw [h.2, hr])

/-- V ravnini imata krožnici s polmerom r > |AB|/2 okrog A in B dve različni presečišči.
pomozno -/
theorem presecisci {A B : ℂ} {r : ℝ} (hAB : A ≠ B) (hr : dist A B / 2 < r) :
    ∃ C D : ℂ, C ≠ D ∧ (dist C A = r ∧ dist C B = r) ∧ dist D A = r ∧ dist D B = r := by
  have hd : 0 < dist A B := dist_pos.mpr hAB
  have hu : B - A ≠ 0 := sub_ne_zero.mpr hAB.symm
  have hn : ‖B - A‖ = dist A B := by rw [dist_comm, dist_eq_norm]
  obtain ⟨k, hk0, hk⟩ : ∃ k : ℝ, 0 < k ∧ (1 / 4 + k ^ 2) * dist A B ^ 2 = r ^ 2 := by
    have hp : 0 < (r ^ 2 - (dist A B / 2) ^ 2) / dist A B ^ 2 := by
      refine div_pos ?_ (by positivity)
      have : 0 < dist A B / 2 := by positivity
      nlinarith
    refine ⟨√((r ^ 2 - (dist A B / 2) ^ 2) / dist A B ^ 2), Real.sqrt_pos.mpr hp, ?_⟩
    rw [Real.sq_sqrt hp.le]
    field_simp
    ring
  have key : ∀ x y : ℝ, x ^ 2 = 1 / 4 → y ^ 2 = k ^ 2 → ‖((x : ℂ) + y * Complex.I) * (B - A)‖ = r := by
    intro x y hx hy
    have hr0 : 0 ≤ r := by linarith
    have h0 : ‖((x : ℂ) + y * Complex.I)‖ ^ 2 = 1 / 4 + k ^ 2 := by
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_add_mul_I, hx, hy]
    rw [← Real.sqrt_sq (norm_nonneg _), norm_mul, mul_pow, h0, hn, hk, Real.sqrt_sq hr0]
  have e : ∀ x y : ℝ, dist ((A + B) / 2 + y * Complex.I * (B - A)) (A) = ‖(((1 / 2 : ℝ) : ℂ) + y * Complex.I) * (B - A)‖ ∧
      dist ((A + B) / 2 + y * Complex.I * (B - A)) (B) = ‖(((-1 / 2 : ℝ) : ℂ) + y * Complex.I) * (B - A)‖ := by
    intro x y
    constructor <;> rw [dist_eq_norm] <;> congr 1 <;> push_cast <;> ring
  refine ⟨(A + B) / 2 + (k : ℝ) * Complex.I * (B - A), (A + B) / 2 + ((-k : ℝ) : ℂ) * Complex.I * (B - A), ?_,
    ⟨?_, ?_⟩, ?_, ?_⟩
  · intro h
    have h1 : (2 * k : ℂ) * (Complex.I * (B - A)) = 0 := by
      push_cast at h
      linear_combination h
    rcases mul_eq_zero.mp h1 with h2 | h2
    · have : (2 * k : ℝ) = 0 := by exact_mod_cast h2
      linarith
    · exact mul_ne_zero Complex.I_ne_zero hu h2
  · rw [(e 0 k).1]; exact key _ _ (by norm_num) rfl
  · rw [(e 0 k).2]; exact key _ _ (by norm_num) rfl
  · rw [(e 0 (-k)).1]; exact key _ _ (by norm_num) (by ring)
  · rw [(e 0 (-k)).2]; exact key _ _ (by norm_num) (by ring)

/-- Loka okrog A in B se sekata v dveh točkah natanko pri r > |AB|/2.
pomozno -/
theorem dve_presecisci {A B : ℂ} (hAB : A ≠ B) (r : ℝ) :
    (∃ C D : ℂ, C ≠ D ∧ (dist C A = r ∧ dist C B = r) ∧ dist D A = r ∧ dist D B = r) ↔ dist A B / 2 < r := by
  refine ⟨?_, presecisci hAB⟩
  rintro ⟨C, D, hCD, hC, hD⟩
  have h1 := presecisce_nujno hC
  have h2 := presecisce_nujno hD
  refine lt_of_le_of_ne h1.1 fun h => hCD ?_
  rw [h1.2 h.symm, h2.2 h.symm]

/-- Povzetek, postopek konstrukcije: loka s polmerom r > |AB|/2 imata dve presečišči; premica skozi njiju je simetrala: gre skozi
razpolovišče in je pravokotna na AB.
trditev: MAT-OS-6/osnovne-konstrukcije#povzetek-simetrala
besedilo: »**Simetrala daljice** $AB$: loka z enakim polmerom $r > \dfrac{\lvert AB\rvert}{2}$ okrog $A$ in $B$, presečišči povežeš. Poteka skozi razpolovišče in je pravokotna na $AB$.« -/
theorem povzetek_simetrala {A B : ℂ} {r : ℝ} (hAB : A ≠ B) (hr : r > dist A B / 2) :
    ∃ C D : ℂ, C ≠ D ∧ (dist C A = r ∧ dist C B = r) ∧ (dist D A = r ∧ dist D B = r) ∧
      line[ℝ, C, D] = AffineSubspace.perpBisector A B ∧ midpoint ℝ A B ∈ line[ℝ, C, D] ∧
      (line[ℝ, C, D]).direction ⟂ (line[ℝ, A, B]).direction := by
  obtain ⟨C, D, hCD, hC, hD⟩ := presecisci hAB hr
  have h := premica_presecisc Complex.finrank_real_complex hAB hCD hC hD
  exact ⟨C, D, hCD, hC, hD, h, h ▸ (simetrala_je A B).1, h ▸ (simetrala_je A B).2.1⟩

/-- Razdalja od 0 do realnega a ≥ 0.
pomozno -/
theorem dist_0 {a : ℝ} (ha : 0 ≤ a) : dist (0 : ℂ) (a : ℂ) = a := by
  rw [dist_comm, dist_zero_right, Complex.norm_real, Real.norm_of_nonneg ha]

/-- Točki 0 in a ≠ 0 sta različni.
pomozno -/
theorem ne_0 {a : ℝ} (ha : a ≠ 0) : (0 : ℂ) ≠ (a : ℂ) := (Complex.ofReal_ne_zero.mpr ha).symm

example := povzetek_simetrala (A := 0) (B := ((6 : ℝ) : ℂ)) (r := 4) (ne_0 (by norm_num))
  (by rw [dist_0 (by norm_num)]; norm_num)

/-- Daljica 6: pri polmeru 2 se loka ne srečata, pri 3 se dotakneta v razpolovišču; dve presečišči sta natanko pri r > 3.
trditev: MAT-OS-6/osnovne-konstrukcije#premajhen-polmer
besedilo: »Loka se ne srečata. Vsak seže le $2\,\text{cm}$ od krajišča, do sredine pa je $3\,\text{cm}$. Pri polmeru natanko $3\,\text{cm}$ bi se le dotaknila v razpolovišču. Polmer mora biti večji od $3\,\text{cm}$.« -/
theorem premajhen_polmer {A B : ℂ} (h : dist A B = 6) :
    (¬ ∃ X, dist X A = 2 ∧ dist X B = 2) ∧ dist A (midpoint ℝ A B) = 3 ∧
      (∀ X, dist X A = 3 ∧ dist X B = 3 ↔ X = midpoint ℝ A B) ∧
      ∀ r, (∃ C D : ℂ, C ≠ D ∧ (dist C A = r ∧ dist C B = r) ∧ dist D A = r ∧ dist D B = r) ↔ 3 < r := by
  have hAB : A ≠ B := by rintro rfl; rw [dist_self] at h; norm_num at h
  have hm : dist A (midpoint ℝ A B) = 3 := by rw [dist_left_midpoint, h]; norm_num
  have hm' : dist (midpoint ℝ A B) B = 3 := by rw [dist_midpoint_right, h]; norm_num
  refine ⟨?_, hm, fun X => ⟨fun hX => (presecisce_nujno hX).2 (by rw [h]; norm_num), ?_⟩, fun r => ?_⟩
  · rintro ⟨X, hX⟩
    have := (presecisce_nujno hX).1
    rw [h] at this
    norm_num at this
  · rintro rfl
    exact ⟨by rw [dist_comm]; exact hm, hm'⟩
  · rw [dve_presecisci hAB, h]; norm_num

example := premajhen_polmer (A := 0) (B := ((6 : ℝ) : ℂ)) (dist_0 (by norm_num))

/-! ## Primer 1 -/

/-- Primer 1, formula: razpolovišče je |AB|/2 od krajišč; primeren polmer (dve presečišči) je natanko r > |AB|/2.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-1-formula
besedilo: »Razpolovišče: $\dfrac{\lvert AB\rvert}{2}$. Polmer šestila: $r > \dfrac{\lvert AB\rvert}{2}$.« -/
theorem primer1_formula {A B : ℂ} (hAB : A ≠ B) (r : ℝ) :
    (dist A (midpoint ℝ A B) = dist A B / 2 ∧ dist (midpoint ℝ A B) B = dist A B / 2) ∧
      ((∃ C D : ℂ, C ≠ D ∧ (dist C A = r ∧ dist C B = r) ∧ dist D A = r ∧ dist D B = r) ↔ r > dist A B / 2) := by
  refine ⟨⟨?_, ?_⟩, dve_presecisci hAB r⟩
  · rw [dist_left_midpoint, Real.norm_of_nonneg (by norm_num)]; ring
  · rw [dist_midpoint_right, Real.norm_of_nonneg (by norm_num)]; ring

example := primer1_formula (A := 0) (B := ((7 : ℝ) : ℂ)) (ne_0 (by norm_num)) 5

/-- Primer 1, korak 1.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-1-korak-1
besedilo: »Razdalja razpolovišča od krajišča: $7\,\text{cm} : 2 = 3{,}5\,\text{cm}$.« -/
theorem primer1_korak1 {A B : P} (h : dist A B = 7) :
    dist A (midpoint ℝ A B) = 7 / 2 ∧ dist (midpoint ℝ A B) B = 7 / 2 ∧ (7 : ℝ) / 2 = 3.5 := by
  rw [dist_left_midpoint, dist_midpoint_right, h]; norm_num

example := primer1_korak1 (A := (0 : ℂ)) (B := ((7 : ℝ) : ℂ)) (dist_0 (by norm_num))

/-- Primer 1, korak 2: primeren je natanko polmer nad 3,5; tak je 5.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-1-korak-2
besedilo: »Polmer mora biti večji od $3{,}5\,\text{cm}$. Izberemo na primer $r = 5\,\text{cm}$.« -/
theorem primer1_korak2 {A B : ℂ} (h : dist A B = 7) :
    (∀ r, (∃ C D : ℂ, C ≠ D ∧ (dist C A = r ∧ dist C B = r) ∧ dist D A = r ∧ dist D B = r) ↔ r > 3.5) ∧
      (5 : ℝ) > 3.5 := by
  have hAB : A ≠ B := by rintro rfl; rw [dist_self] at h; norm_num at h
  refine ⟨fun r => ?_, by norm_num⟩
  rw [(primer1_formula hAB r).2, h]
  norm_num

example := primer1_korak2 (A := 0) (B := ((7 : ℝ) : ℂ)) (dist_0 (by norm_num))

/-- Primer 1, odgovor.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-1-odgovor
besedilo: »Odgovor: razpolovišče je od $A$ oddaljeno $3{,}5\,\text{cm}$. Polmer je lahko $5\,\text{cm}$ ali kateri koli, večji od $3{,}5\,\text{cm}$.« -/
theorem primer1_odgovor {A B : ℂ} (h : dist A B = 7) : dist A (midpoint ℝ A B) = 3.5 ∧
    (∃ C D : ℂ, C ≠ D ∧ (dist C A = 5 ∧ dist C B = 5) ∧ dist D A = 5 ∧ dist D B = 5) ∧
    ∀ r > (3.5 : ℝ), ∃ C D : ℂ, C ≠ D ∧ (dist C A = r ∧ dist C B = r) ∧ dist D A = r ∧ dist D B = r :=
  ⟨(primer1_korak1 h).1.trans (by norm_num), ((primer1_korak2 h).1 5).mpr (by norm_num),
    fun r hr => ((primer1_korak2 h).1 r).mpr hr⟩

example := (primer1_odgovor (A := 0) (B := ((7 : ℝ) : ℂ)) (dist_0 (by norm_num))).2.2 4 (by norm_num)

/-! ## Pravokotnica in razdalja točke od premice; Primer 2 -/

/-- Pravokotna daljica TN (N na premici) je najkrajša pot od T do premice, njena dolžina je razdalja točke od premice.
trditev: MAT-OS-6/osnovne-konstrukcije#najkrajsa-pot
besedilo: »Najkrajša pot od točke do premice je pravokotna daljica. Njena dolžina je razdalja točke od premice.« -/
theorem najkrajsa_pot {p : AffineSubspace ℝ P} {T N : P} (hN : N ∈ p)
    (h : ∀ v ∈ p.direction, inner ℝ (T -ᵥ N) v = 0) :
    Metric.infDist T p = dist T N ∧ ∀ X ∈ p, X ≠ N → dist T N < dist T X := by
  have hpit : ∀ X ∈ p, dist T X ^ 2 = dist T N ^ 2 + dist N X ^ 2 := by
    intro X hX
    have h0 := h (N -ᵥ X) (AffineSubspace.vsub_mem_direction hN hX)
    rw [dist_eq_norm_vsub V T X, dist_eq_norm_vsub V T N, dist_eq_norm_vsub V N X, ← vsub_add_vsub_cancel T N X,
      norm_add_sq_real, h0]
    ring
  have hle : ∀ X ∈ p, dist T N ≤ dist T X := by
    intro X hX
    have := hpit X hX
    refine le_of_sq_le_sq ?_ dist_nonneg
    nlinarith [sq_nonneg (dist N X)]
  refine ⟨le_antisymm (Metric.infDist_le_dist_of_mem hN) ((Metric.le_infDist ⟨N, hN⟩).mpr fun {X} hX => hle X hX), ?_⟩
  intro X hX hne
  have h1 := hpit X hX
  have h2 : 0 < dist N X := dist_pos.mpr hne.symm
  refine lt_of_pow_lt_pow_left₀ 2 dist_nonneg ?_
  nlinarith [pow_pos h2 2]

/-- Če je |TA| = |TB|, je daljica od T do razpolovišča M daljice AB pravokotna na premico AB.
pomozno -/
theorem pravokotna_na_AB {A B T : P} (h : dist T A = dist T B) :
    ∀ v ∈ (line[ℝ, A, B]).direction, inner ℝ (T -ᵥ midpoint ℝ A B) v = 0 := by
  intro v hv
  rw [direction_affineSpan, vectorSpan_pair_rev, Submodule.mem_span_singleton] at hv
  obtain ⟨c, rfl⟩ := hv
  have := AffineSubspace.mem_perpBisector_iff_inner_eq_zero.mp ((tocke_simetrale A B T).mpr h)
  rw [inner_smul_right, this, mul_zero]

/-- Razpolovišče daljice AB je na premici AB.
pomozno -/
theorem razpolovisce_na_premici (A B : P) : midpoint ℝ A B ∈ line[ℝ, A, B] := by
  rw [midpoint]; exact AffineMap.lineMap_mem_affineSpan_pair _ _ _

example := najkrajsa_pot (razpolovisce_na_premici (0 : ℂ) 2) (pravokotna_na_AB (T := 0 + 1) (by
  rw [dist_eq_norm, dist_eq_norm]; norm_num))

/-- Točka T zunaj premice: če lok okrog T izreže A in B, leži T na simetrali daljice AB, ta je pravokotna na premico AB.
trditev: MAT-OS-6/osnovne-konstrukcije#pravokotnica-zunaj
besedilo: »Ker je $T$ enako oddaljena od $A$ in $B$, leži $T$ na tej simetrali. Simetrala je pravokotna na $AB$, torej na $p$.« -/
theorem pravokotnica_zunaj {p : AffineSubspace ℝ P} {A B T : P} {r : ℝ} (hp : p = line[ℝ, A, B])
    (hA : dist T A = r) (hB : dist T B = r) :
    T ∈ AffineSubspace.perpBisector A B ∧ (AffineSubspace.perpBisector A B).direction ⟂ p.direction :=
  ⟨(tocke_simetrale A B T).mpr (hA.trans hB.symm), hp ▸ (simetrala_je A B).2.1⟩

/-- Podatki Primera 2: p je premica skozi A in B, T je od p oddaljena 4, |TA| = |TB| = 5, loka s polmerom 5 okrog A in B se sekata v
T in T'. -/
def Reka (p : AffineSubspace ℝ P) (T T' A B : P) : Prop :=
  (A ≠ B ∧ p = line[ℝ, A, B]) ∧ Metric.infDist T p = 4 ∧ (dist T A = 5 ∧ dist T B = 5) ∧ T ≠ T' ∧
    dist T' A = 5 ∧ dist T' B = 5

/-- Razdalja v ℂ iz koordinat.
pomozno -/
theorem dist_c {z w : ℂ} {d : ℝ} (hd : 0 ≤ d) (h : (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = d ^ 2) : dist z w = d := by
  rw [Complex.dist_eq_re_im, h, Real.sqrt_sq hd]

/-- Taka postavitev obstaja: A = −3, B = 3, T = 4i, T' = −4i.
pomozno -/
theorem reka_obstaja : Reka (line[ℝ, (⟨-3, 0⟩ : ℂ), ⟨3, 0⟩]) (⟨0, 4⟩ : ℂ) ⟨0, -4⟩ ⟨-3, 0⟩ ⟨3, 0⟩ := by
  have hA : dist (⟨0, 4⟩ : ℂ) ⟨-3, 0⟩ = 5 := dist_c (by norm_num) (by norm_num)
  have hB : dist (⟨0, 4⟩ : ℂ) ⟨3, 0⟩ = 5 := dist_c (by norm_num) (by norm_num)
  refine ⟨⟨?_, rfl⟩, ?_, ⟨hA, hB⟩, ?_, dist_c (by norm_num) (by norm_num), dist_c (by norm_num) (by norm_num)⟩
  · intro h; have := congrArg Complex.re h; norm_num at this
  · rw [(najkrajsa_pot (razpolovisce_na_premici _ _) (pravokotna_na_AB (hA.trans hB.symm))).1]
    have hm : midpoint ℝ (⟨-3, 0⟩ : ℂ) ⟨3, 0⟩ = 0 := by
      rw [midpoint_eq_smul_add]
      apply Complex.ext <;> simp
    rw [hm]
    exact dist_c (by norm_num) (by norm_num)
  · intro h; have := congrArg Complex.im h; norm_num at this

example := pravokotnica_zunaj reka_obstaja.1.2 reka_obstaja.2.2.1.1 reka_obstaja.2.2.1.2

/-- Pri podatkih `Reka` je razpolovišče daljice TT' tudi razpolovišče daljice AB; do njega je od T in T' enako daleč, 4.
pomozno -/
theorem reka_vse (hV : finrank ℝ V = 2) {p : AffineSubspace ℝ P} {T T' A B : P} (h : Reka p T T' A B) :
    midpoint ℝ T T' = midpoint ℝ A B ∧ dist T (midpoint ℝ A B) = 4 ∧ dist T' (midpoint ℝ A B) = 4 ∧
      Metric.infDist T' p = 4 := by
  obtain ⟨⟨hAB, rfl⟩, h4, ⟨hA, hB⟩, hTT, hA', hB'⟩ := h
  have k := najkrajsa_pot (razpolovisce_na_premici A B) (pravokotna_na_AB (hA.trans hB.symm))
  have k' := najkrajsa_pot (razpolovisce_na_premici A B) (pravokotna_na_AB (hA'.trans hB'.symm))
  have d4 : dist T (midpoint ℝ A B) = 4 := k.1.symm.trans h4
  have : Fact (finrank ℝ V = 2) := ⟨hV⟩
  have : FiniteDimensional ℝ V := Module.finite_of_finrank_eq_succ hV
  set M := midpoint ℝ A B with hM
  have rA : AffineEquiv.pointReflection ℝ M A = B := by
    rw [hM]; exact AffineEquiv.pointReflection_midpoint_left A B
  have rB : AffineEquiv.pointReflection ℝ M B = A := by
    rw [hM]; exact AffineEquiv.pointReflection_midpoint_right A B
  set R := AffineEquiv.pointReflection ℝ M T with hR
  have hiso : ∀ X Y : P, dist (AffineEquiv.pointReflection ℝ M X) (AffineEquiv.pointReflection ℝ M Y) = dist X Y :=
    fun X Y => (AffineIsometryEquiv.pointReflection ℝ M).dist_map X Y
  have rRA : dist R A = 5 := by rw [← hB, ← hiso T B, rB]
  have rRB : dist R B = 5 := by rw [← hA, ← hiso T A, rA]
  have hRT : R ≠ T := by
    intro e
    have : T = M := ((AffineEquiv.pointReflection_fixed_iff_of_module ℝ).mp e : T = M)
    rw [this, dist_self] at d4
    norm_num at d4
  have hRT' : R = T' := (EuclideanGeometry.eq_of_dist_eq_of_dist_eq_of_finrank_eq_two hV hAB hTT hA hA' rRA hB hB'
    rRB).resolve_left hRT
  have hmid : midpoint ℝ T T' = M := by
    rw [← hRT', hR]; exact AffineEquiv.midpoint_pointReflection_right (R := ℝ) M T
  have d4' : dist T' M = 4 := by
    rw [← d4, ← hRT', hR]
    have := hiso T M
    rwa [AffineEquiv.pointReflection_self] at this
  exact ⟨hmid, d4, d4', k'.1.trans d4'⟩

/-- Primer 2, korak 3: TT' je simetrala daljice AB in pravokotna na p.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-2-korak-3
besedilo: »Premica $TT'$ je simetrala daljice $AB$, zato je pravokotna na $p$.« -/
theorem primer2_korak3 (hV : finrank ℝ V = 2) {p : AffineSubspace ℝ P} {T T' A B : P} (h : Reka p T T' A B) :
    line[ℝ, T, T'] = AffineSubspace.perpBisector A B ∧ (line[ℝ, T, T']).direction ⟂ p.direction := by
  obtain ⟨⟨hAB, rfl⟩, -, hT, hTT, hT'⟩ := h
  have h1 := premica_presecisc hV hAB hTT hT hT'
  exact ⟨h1, h1 ▸ (simetrala_je A B).2.1⟩

example := primer2_korak3 Complex.finrank_real_complex reka_obstaja

/-- Primer 2, odgovor: TT' je pravokotnica na p; T' je na drugi strani p, 4 od nje; |TT'| = 4 + 4 = 8.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-2-odgovor
besedilo: »Odgovor: pravokotnica je premica $TT'$; točka $T'$ leži na drugi strani premice $p$, $4\,\text{cm}$ od nje. Velja $\lvert TT'\rvert = 4\,\text{cm} + 4\,\text{cm} = 8\,\text{cm}$.« -/
theorem primer2_odgovor (hV : finrank ℝ V = 2) {p : AffineSubspace ℝ P} {T T' A B : P} (h : Reka p T T' A B) :
    (line[ℝ, T, T']).direction ⟂ p.direction ∧ p.SOppSide T T' ∧ Metric.infDist T' p = 4 ∧
      dist T T' = 4 + 4 ∧ (4 : ℝ) + 4 = 8 := by
  have h1 := (primer2_korak3 hV h).2
  obtain ⟨hm, d1, d2, d3⟩ := reka_vse hV h
  have hMp : midpoint ℝ T T' ∈ p := by rw [hm, h.1.2]; exact razpolovisce_na_premici A B
  have hTp : T ∉ p := fun hT => by
    have := h.2.1
    rw [Metric.infDist_zero_of_mem hT] at this
    norm_num at this
  refine ⟨h1, (sbtw_midpoint_of_ne ℝ h.2.2.2.1).sOppSide_of_notMem_of_mem hTp hMp, d3, ?_, by norm_num⟩
  have h3 := (wbtw_midpoint ℝ T T').dist_add_dist
  rw [hm, d1, dist_comm, d2] at h3
  exact h3.symm

example := primer2_odgovor Complex.finrank_real_complex reka_obstaja

/-! ## Simetrala kota -/

/-- Konstrukcija simetrale kota: A in B sta enako oddaljeni od vrha O, S je enako oddaljena od A in B in leži med krakoma. Potem je
OS simetrala kota.
pomozno -/
theorem konstrukcija_kota {A O B S : P} (hO : dist O A = dist O B) (hS : dist S A = dist S B) (hSO : S ≠ O)
    (hm : Med A O B S) : SimKota A O B S := by
  refine ⟨hSO, hm, ?_⟩
  have h : EuclideanGeometry.angle A O S = EuclideanGeometry.angle S O B := by
    rw [EuclideanGeometry.angle_comm S O B, EuclideanGeometry.angle, EuclideanGeometry.angle,
      InnerProductGeometry.angle, InnerProductGeometry.angle]
    rw [dist_comm O A, dist_comm O B, dist_eq_norm_vsub V, dist_eq_norm_vsub V] at hO
    rw [dist_eq_norm_vsub V, dist_eq_norm_vsub V, ← vsub_sub_vsub_cancel_right S A O,
      ← vsub_sub_vsub_cancel_right S B O] at hS
    have h2 := congrArg (· ^ 2) hS
    simp only [norm_sub_sq_real, hO] at h2
    have h3 : inner ℝ (A -ᵥ O) (S -ᵥ O) = inner ℝ (B -ᵥ O) (S -ᵥ O) := by
      rw [real_inner_comm, real_inner_comm _ (B -ᵥ O)]; linarith
    rw [h3, hO]
  rw [kot, kot, h]

/-- Simetrala razdeli kot α na dva dela po α/2.
pomozno -/
theorem polovica_kota {A O B S : P} (h : SimKota A O B S) :
    kot A O S = kot A O B / 2 ∧ kot S O B = kot A O B / 2 ∧ kot A O S + kot S O B = kot A O B := by
  obtain ⟨hSO, ⟨s, t, hs, ht, hst⟩, he⟩ := h
  have hm : S -ᵥ O ∈ Submodule.span NNReal {A -ᵥ O, B -ᵥ O} := by
    rw [Submodule.mem_span_pair]
    exact ⟨⟨s, hs⟩, ⟨t, ht⟩, hst.symm⟩
  have ha := InnerProductGeometry.angle_eq_angle_add_add_angle_add_of_mem_span (vsub_ne_zero.mpr hSO) hm
  have hk : kot A O B = kot A O S + kot S O B := by
    rw [kot, kot, kot, EuclideanGeometry.angle, EuclideanGeometry.angle, EuclideanGeometry.angle, ha]
    ring
  refine ⟨by linarith, by linarith, hk.symm⟩

/-- Konstrukcija (|OA| = |OB|, |SA| = |SB|, S med krakoma) da simetralo: vsak del je α/2, točke simetrale so enako oddaljene od
obeh krakov.
trditev: MAT-OS-6/osnovne-konstrukcije#simetrala-kota
besedilo: »Če je kot enak $\alpha$, je vsak od obeh delov enak $\dfrac{\alpha}{2}$. Točke simetrale so enako oddaljene od obeh krakov.« -/
theorem simetrala_kota {A O B S : P} (hO : dist O A = dist O B) (hS : dist S A = dist S B) (hSO : S ≠ O)
    (hm : Med A O B S) : (kot A O S = kot A O B / 2 ∧ kot S O B = kot A O B / 2) ∧
      ∀ X ∈ krak O S, Metric.infDist X (krak O A) = Metric.infDist X (krak O B) := by
  have hp := polovica_kota (konstrukcija_kota hO hS hSO hm)
  refine ⟨⟨hp.1, hp.2.1⟩, ?_⟩
  have key : ∀ {A B : P}, dist O A = dist O B → dist S A = dist S B → ∀ X ∈ krak O S,
      Metric.infDist X (krak O A) ≤ Metric.infDist X (krak O B) := by
    intro A B hO hS X hX
    obtain ⟨x, -, rfl⟩ := hX
    refine (Metric.le_infDist (s := krak O B) ⟨O, ⟨0, le_rfl, by rw [zero_smul, zero_vadd]⟩⟩).mpr fun {Z} hZ => ?_
    obtain ⟨t, ht, rfl⟩ := hZ
    refine (Metric.infDist_le_dist_of_mem (s := krak O A) (y := t • (A -ᵥ O) +ᵥ O) ⟨t, ht, rfl⟩).trans (le_of_eq ?_)
    rw [dist_comm O A, dist_comm O B, dist_eq_norm_vsub V, dist_eq_norm_vsub V] at hO
    rw [dist_eq_norm_vsub V, dist_eq_norm_vsub V, ← vsub_sub_vsub_cancel_right S A O,
      ← vsub_sub_vsub_cancel_right S B O] at hS
    have h2 := congrArg (· ^ 2) hS
    simp only [norm_sub_sq_real, hO] at h2
    have h3 : inner ℝ (S -ᵥ O) (A -ᵥ O) = inner ℝ (S -ᵥ O) (B -ᵥ O) := by linarith
    rw [dist_vadd_cancel_right, dist_vadd_cancel_right, dist_eq_norm, dist_eq_norm,
      ← Real.sqrt_sq (norm_nonneg (x • (S -ᵥ O) - t • (A -ᵥ O))),
      ← Real.sqrt_sq (norm_nonneg (x • (S -ᵥ O) - t • (B -ᵥ O))), norm_sub_sq_real, norm_sub_sq_real, norm_smul,
      norm_smul, norm_smul, hO, inner_smul_left, inner_smul_left, inner_smul_right, inner_smul_right, h3]
  exact fun X hX => le_antisymm (key hO hS X hX) (key hO.symm hS.symm X hX)

/-- Točka na enotski krožnici v smeri x stopinj. -/
noncomputable def smer (x : ℝ) : ℂ := ⟨Real.cos (x * π / 180), Real.sin (x * π / 180)⟩

/-- Kot med smerema 0° in x meri x stopinj (0 ≤ x ≤ 180).
pomozno -/
theorem kot_smer {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 180) : kot 1 0 (smer x) = x := by
  have hp := Real.pi_pos
  have ht0 : 0 ≤ x * π / 180 := by positivity
  have ht1 : x * π / 180 ≤ π := by rw [div_le_iff₀ (by norm_num)]; nlinarith
  have hn : ‖smer x‖ = 1 := by
    rw [Complex.norm_eq_sqrt_sq_add_sq, smer]; simp
  have hi : inner ℝ (1 : ℂ) (smer x) = Real.cos (x * π / 180) := by simp [Complex.inner, smer]
  have ha : EuclideanGeometry.angle (1 : ℂ) 0 (smer x) = x * π / 180 := by
    rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, sub_zero, sub_zero, InnerProductGeometry.angle, hi, hn,
      norm_one, mul_one, div_one, Real.arccos_cos ht0 ht1]
  rw [kot, ha]
  field_simp

/-- Zgled simetrale: za kot x (0 < x < 180) med 1 in smer x je S = 1 + smer x na simetrali.
pomozno -/
theorem simetrala_zgled {x : ℝ} (h0 : 0 < x) (h1 : x < 180) : dist (0 : ℂ) 1 = dist 0 (smer x) ∧
    dist (1 + smer x) 1 = dist (1 + smer x) (smer x) ∧ (1 + smer x ≠ 0) ∧ Med 1 0 (smer x) (1 + smer x) := by
  have hn : ‖smer x‖ = 1 := by
    rw [Complex.norm_eq_sqrt_sq_add_sq, smer]; simp
  refine ⟨?_, ?_, ?_, 1, 1, zero_le_one, zero_le_one, ?_⟩
  · rw [dist_zero_left, dist_zero_left, hn, norm_one]
  · rw [dist_eq_norm, dist_eq_norm, add_sub_cancel_left, add_sub_cancel_right, hn, norm_one]
  · intro h
    have h2 := congrArg Complex.im h
    have hs : 0 < Real.sin (x * π / 180) := by
      have hp := Real.pi_pos
      refine Real.sin_pos_of_pos_of_lt_pi (by positivity) ?_
      rw [div_lt_iff₀ (by norm_num)]; nlinarith
    simp [smer] at h2
    linarith
  · simp

/-- Zgled simetrale kot `SimKota`.
pomozno -/
theorem simkota_zgled {x : ℝ} (h0 : 0 < x) (h1 : x < 180) : SimKota 1 0 (smer x) (1 + smer x) := by
  obtain ⟨a, b, c, d⟩ := simetrala_zgled h0 h1
  exact konstrukcija_kota a b c d

example := (simetrala_kota ((simetrala_zgled (x := 80) (by norm_num) (by norm_num)).1)
  ((simetrala_zgled (x := 80) (by norm_num) (by norm_num)).2.1)
  ((simetrala_zgled (x := 80) (by norm_num) (by norm_num)).2.2.1)
  ((simetrala_zgled (x := 80) (by norm_num) (by norm_num)).2.2.2)).2 0 ⟨0, le_rfl, by simp⟩

/-! ## Primer 3: severozahod -/

/-- Podatki Primera 3: vzhod E in zahod W sta na nasprotnih straneh O (iztegnjeni kot), sever N je pravokoten, S je na simetrali kota
med severom in zahodom. -/
def Vetrokaz (O E N W S : P) : Prop := kot E O W = 180 ∧ kot E O N = 90 ∧ SimKota N O W S

/-- Kota ob iztegnjenem kotu merita skupaj 180°.
pomozno -/
theorem skupaj_180 {O E W : P} (h : kot E O W = 180) (X : P) : kot E O X + kot X O W = 180 := by
  have hp := Real.pi_pos.ne'
  have h1 : EuclideanGeometry.angle E O W = π := by
    rw [kot, div_eq_iff hp] at h; linarith
  have h2 := EuclideanGeometry.angle_add_angle_eq_pi_of_angle_eq_pi X h1
  rw [EuclideanGeometry.angle_comm X O E] at h2
  rw [kot, kot, ← add_div, ← add_mul, h2]
  field_simp

/-- Taka postavitev obstaja: E = 1, N = i, W = −1, S = −1 + i.
pomozno -/
theorem vetrokaz_obstaja : Vetrokaz (0 : ℂ) 1 Complex.I (-1) (-1 + Complex.I) := by
  have e1 : smer 180 = -1 := by
    have : (180 : ℝ) * π / 180 = π := by ring
    apply Complex.ext <;> simp [smer]
  have e2 : smer 90 = Complex.I := by
    have : (90 : ℝ) * π / 180 = π / 2 := by ring
    apply Complex.ext <;> simp [smer, this]
  refine ⟨?_, ?_, konstrukcija_kota ?_ ?_ ?_ ⟨1, 1, zero_le_one, zero_le_one, ?_⟩⟩
  · have := kot_smer (x := 180) (by norm_num) (by norm_num); rwa [e1] at this
  · have := kot_smer (x := 90) (by norm_num) (by norm_num); rwa [e2] at this
  · simp
  · simp [dist_eq_norm]
  · intro h; have := congrArg Complex.im h; simp at this
  · simp; ring

/-- Vsi koti pri podatkih `Vetrokaz`.
pomozno -/
theorem vetrokaz_vse {O E N W S : P} (h : Vetrokaz O E N W S) :
    kot N O W = 90 ∧ kot N O S = 45 ∧ kot S O W = 45 ∧ kot E O S = 135 := by
  obtain ⟨h1, h2, h3⟩ := h
  have a := skupaj_180 h1 N
  have b := skupaj_180 h1 S
  obtain ⟨c, d, -⟩ := polovica_kota h3
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- Primer 3, formula.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-3-formula
besedilo: »$90^\circ : 2 = 45^\circ$ in $180^\circ - 45^\circ = 135^\circ$« -/
theorem primer3_formula : (90 : ℝ) / 2 = 45 ∧ (180 : ℝ) - 45 = 135 := by norm_num

/-- Primer 3, korak 2.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-3-korak-2
besedilo: »Pravi kot med severom in zahodom razpolovimo s simetralo kota. Simetrala je smer severozahod; z zahodom oklepa $90^\circ : 2 = 45^\circ$.« -/
theorem primer3_korak2 {O E N W S : P} (h : Vetrokaz O E N W S) :
    kot N O W = 90 ∧ kot N O S = kot S O W ∧ kot S O W = 90 / 2 ∧ (90 : ℝ) / 2 = 45 := by
  obtain ⟨a, b, c, -⟩ := vetrokaz_vse h
  rw [a, b, c]; norm_num

example := primer3_korak2 vetrokaz_obstaja

/-- Primer 3, korak 3.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-3-korak-3
besedilo: »Zahod in vzhod sta nasprotna poltraka premice $p$, skupaj tvorita iztegnjeni kot. Zato je kot med vzhodom in severozahodom $180^\circ - 45^\circ = 135^\circ$.« -/
theorem primer3_korak3 {O E N W S : P} (h : Vetrokaz O E N W S) :
    kot E O W = 180 ∧ kot E O S = 180 - 45 ∧ (180 : ℝ) - 45 = 135 := by
  obtain ⟨-, -, -, d⟩ := vetrokaz_vse h
  rw [d, h.1]; norm_num

example := primer3_korak3 vetrokaz_obstaja

/-- Primer 3, korak 4: preizkus.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-3-korak-4
besedilo: »Preverimo drugače: od vzhoda do severa je pravi kot, od severa do severozahoda še pol pravega, $90^\circ + 45^\circ = 135^\circ$.« -/
theorem primer3_korak4 {O E N W S : P} (h : Vetrokaz O E N W S) :
    kot E O N = 90 ∧ kot N O S = 90 / 2 ∧ kot E O S = kot E O N + kot N O S ∧ (90 : ℝ) + 45 = 135 := by
  obtain ⟨-, b, -, d⟩ := vetrokaz_vse h
  rw [b, d, h.2.1]; norm_num

example := primer3_korak4 vetrokaz_obstaja

/-- Primer 3, odgovor.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-3-odgovor
besedilo: »Odgovor: smer severozahod je simetrala pravega kota med severom in zahodom. S smerjo vzhod oklepa $135^\circ$, z zahodom $45^\circ$.« -/
theorem primer3_odgovor {O E N W S : P} (h : Vetrokaz O E N W S) :
    SimKota N O W S ∧ kot N O W = 90 ∧ kot E O S = 135 ∧ kot S O W = 45 := by
  obtain ⟨a, -, c, d⟩ := vetrokaz_vse h
  exact ⟨h.2.2, a, d, c⟩

example := primer3_odgovor vetrokaz_obstaja

/-! ## Primer 4, postopka B in Preveri se -/

/-- Primer 4: simetrala kota 110° ga razdeli na dva dela po 55°.
trditev: MAT-OS-6/osnovne-konstrukcije#primer-4
besedilo: »$110^\circ : 2 = 55^\circ$. Preizkus: $55^\circ + 55^\circ = 110^\circ$.« -/
theorem primer4 {A O B S : P} (h : SimKota A O B S) (ha : kot A O B = 110) :
    (kot A O S = 110 / 2 ∧ kot S O B = 110 / 2) ∧ (110 : ℝ) / 2 = 55 ∧ (55 : ℝ) + 55 = 110 := by
  obtain ⟨h1, h2, -⟩ := polovica_kota h
  rw [h1, h2, ha]; norm_num

example := primer4 (simkota_zgled (x := 110) (by norm_num) (by norm_num)) (kot_smer (by norm_num) (by norm_num))

/-- Postopek B, korak 3.
trditev: MAT-OS-6/osnovne-konstrukcije#postopek-b-3
besedilo: »Poltrak $VS$ razdeli kot na dva dela po $50^\circ : 2 = 25^\circ$.« -/
theorem postopekB_3 {A O B S : P} (h : SimKota A O B S) (ha : kot A O B = 50) :
    kot A O S = 50 / 2 ∧ kot S O B = 50 / 2 ∧ (50 : ℝ) / 2 = 25 := by
  obtain ⟨h1, h2, -⟩ := polovica_kota h
  rw [h1, h2, ha]; norm_num

example := postopekB_3 (simkota_zgled (x := 50) (by norm_num) (by norm_num)) (kot_smer (by norm_num) (by norm_num))

/-- Postopek B, korak 4.
trditev: MAT-OS-6/osnovne-konstrukcije#postopek-b-4
besedilo: »Preveri: $25^\circ + 25^\circ = 50^\circ$.« -/
theorem postopekB_4 : (25 : ℝ) + 25 = 50 := by norm_num

/-- Preveri se: del 35° ⇒ cel kot 70°.
trditev: MAT-OS-6/osnovne-konstrukcije#preveri-70
besedilo: »Simetrala razdeli kot na dva enaka dela po $35^\circ$, zato je $\angle AVB = 2 \cdot 35^\circ = 70^\circ$.« -/
theorem preveri_70 {A O B S : P} (h : SimKota A O B S) (ha : kot A O S = 35) :
    kot S O B = 35 ∧ kot A O B = 2 * 35 ∧ (2 : ℝ) * 35 = 70 := by
  obtain ⟨h1, h2, -⟩ := polovica_kota h
  exact ⟨by linarith, by linarith, by norm_num⟩

example := preveri_70 (simkota_zgled (x := 70) (by norm_num) (by norm_num))
  ((polovica_kota (simkota_zgled (x := 70) (by norm_num) (by norm_num))).1.trans
    (by rw [kot_smer (by norm_num) (by norm_num)]; norm_num))

/-! ## Postopka A in C -/

/-- Postopek A, korak 1.
trditev: MAT-OS-6/osnovne-konstrukcije#postopek-a-1
besedilo: »Polovica: $8\,\text{cm} : 2 = 4\,\text{cm}$.« -/
theorem postopekA_1 : (8 : ℝ) / 2 = 4 := by norm_num

/-- Postopek A, korak 2: dve presečišči sta natanko pri polmeru nad 4; 5 je primeren.
trditev: MAT-OS-6/osnovne-konstrukcije#postopek-a-2
besedilo: »Polmer mora biti večji od $4\,\text{cm}$, izbereš $5\,\text{cm}$.« -/
theorem postopekA_2 {A B : ℂ} (h : dist A B = 8) :
    (∀ r, (∃ C D : ℂ, C ≠ D ∧ (dist C A = r ∧ dist C B = r) ∧ dist D A = r ∧ dist D B = r) ↔ 4 < r) ∧ (4 : ℝ) < 5 := by
  have hAB : A ≠ B := by rintro rfl; rw [dist_self] at h; norm_num at h
  refine ⟨fun r => ?_, by norm_num⟩
  rw [dve_presecisci hAB, h, postopekA_1]

example := postopekA_2 (A := 0) (B := ((8 : ℝ) : ℂ)) (dist_0 (by norm_num))

/-- Postopek A, korak 3.
trditev: MAT-OS-6/osnovne-konstrukcije#postopek-a-3
besedilo: »Razpolovišče je od $A$ in od $B$ oddaljeno $4\,\text{cm}$, skupaj $4\,\text{cm} + 4\,\text{cm} = 8\,\text{cm}$.« -/
theorem postopekA_3 {A B : P} (h : dist A B = 8) :
    dist A (midpoint ℝ A B) = 4 ∧ dist B (midpoint ℝ A B) = 4 ∧
      dist A (midpoint ℝ A B) + dist (midpoint ℝ A B) B = 4 + 4 ∧ (4 : ℝ) + 4 = 8 := by
  rw [dist_right_midpoint, dist_left_midpoint, dist_midpoint_right, h]; norm_num

example := postopekA_3 (A := (0 : ℂ)) (B := ((8 : ℝ) : ℂ)) (dist_0 (by norm_num))

/-- Če sta A in B različni točki premice p, enako oddaljeni od T na p, je T razpolovišče daljice AB.
trditev: MAT-OS-6/osnovne-konstrukcije#t-razpolovisce
besedilo: »Točka $T$ je zdaj razpolovišče daljice $AB$.« -/
theorem t_razpolovisce {A B T : P} (hT : T ∈ line[ℝ, A, B]) (h : dist T A = dist T B) : T = midpoint ℝ A B := by
  have h1 := pravokotna_na_AB h _ (AffineSubspace.vsub_mem_direction hT (razpolovisce_na_premici A B))
  exact vsub_eq_zero_iff_eq.mp (inner_self_eq_zero.mp h1)

example := t_razpolovisce (razpolovisce_na_premici (0 : ℂ) 6) (by rw [dist_midpoint_left, dist_midpoint_right])

/-- Postopek C, korak 1: krožnica s polmerom 3 okrog T na premici p izreže na p natanko dve točki, |TA| = |TB| = 3.
trditev: MAT-OS-6/osnovne-konstrukcije#postopek-c-1
besedilo: »Točka $T$ leži na $p$. Lok s polmerom $3\,\text{cm}$ izreže $A$ in $B$, kjer sta $\lvert TA\rvert = \lvert TB\rvert = 3\,\text{cm}$.« -/
theorem postopekC_1 {p : AffineSubspace ℝ P} (hp : finrank ℝ p.direction = 1) {T : P} (hT : T ∈ p) :
    ∃ A B : P, A ≠ B ∧ (dist T A = 3 ∧ dist T B = 3) ∧ ∀ X, (X ∈ p ∧ dist T X = 3) ↔ (X = A ∨ X = B) := by
  obtain ⟨⟨v, hv⟩, hv0, hspan⟩ := finrank_eq_one_iff'.mp hp
  have hv1 : v ≠ 0 := fun h => hv0 (Subtype.ext h)
  have hn : 0 < ‖v‖ := norm_pos_iff.mpr hv1
  have hd : ∀ c : ℝ, dist T (c • v +ᵥ T) = |c| * ‖v‖ := fun c => by
    rw [dist_comm, dist_eq_norm_vsub V, vadd_vsub, norm_smul, Real.norm_eq_abs]
  have h3 : |3 / ‖v‖| * ‖v‖ = 3 := by rw [abs_of_pos (by positivity)]; field_simp
  refine ⟨(3 / ‖v‖) • v +ᵥ T, (-(3 / ‖v‖)) • v +ᵥ T, ?_, ⟨by rw [hd, h3], by rw [hd, abs_neg, h3]⟩, fun X => ⟨?_, ?_⟩⟩
  · intro h
    have h1 := smul_left_injective ℝ hv1 (vadd_right_cancel T h)
    have : 0 < 3 / ‖v‖ := by positivity
    linarith
  · rintro ⟨hX, hX3⟩
    obtain ⟨c, hc⟩ := hspan ⟨X -ᵥ T, AffineSubspace.vsub_mem_direction hX hT⟩
    have hc' : c • v = X -ᵥ T := congrArg Subtype.val hc
    have hXe : X = c • v +ᵥ T := by rw [hc', vsub_vadd]
    rw [hXe, hd] at hX3
    have hc3 : |c| = 3 / ‖v‖ := by rw [eq_div_iff hn.ne']; exact hX3
    rcases (abs_eq (by positivity)).mp hc3 with h | h
    · left; rw [hXe, h]
    · right; rw [hXe, h]
  · rintro (rfl | rfl)
    · exact ⟨AffineSubspace.vadd_mem_of_mem_direction (Submodule.smul_mem _ _ hv) hT, by rw [hd, h3]⟩
    · exact ⟨AffineSubspace.vadd_mem_of_mem_direction (Submodule.smul_mem _ _ hv) hT, by rw [hd, abs_neg, h3]⟩

example := postopekC_1 (p := line[ℝ, (0 : ℂ), 1]) (by
  rw [direction_affineSpan, vectorSpan_pair]; exact finrank_span_singleton (vsub_ne_zero.mpr zero_ne_one))
  (left_mem_affineSpan_pair ℝ 0 1)

/-- Postopek C, korak 2.
trditev: MAT-OS-6/osnovne-konstrukcije#postopek-c-2
besedilo: »Daljica $AB$ je dolga $3\,\text{cm} + 3\,\text{cm} = 6\,\text{cm}$.« -/
theorem postopekC_2 {A B T : P} (hT : T ∈ line[ℝ, A, B]) (hA : dist T A = 3) (hB : dist T B = 3) :
    dist A B = 3 + 3 ∧ (3 : ℝ) + 3 = 6 := by
  have h := t_razpolovisce hT (hA.trans hB.symm)
  have h1 := (wbtw_midpoint ℝ A B).dist_add_dist
  rw [← h, dist_comm A T, hA, hB] at h1
  exact ⟨h1.symm, by norm_num⟩

/-- Razpolovišče daljice od 0 do 6 je od krajišč oddaljeno 3.
pomozno -/
theorem zgled_c : dist (midpoint ℝ (0 : ℂ) ((6 : ℝ) : ℂ)) 0 = 3 ∧ dist (midpoint ℝ (0 : ℂ) ((6 : ℝ) : ℂ)) ((6 : ℝ) : ℂ) = 3 := by
  rw [dist_midpoint_left, dist_midpoint_right, dist_0 (by norm_num)]; norm_num

example := postopekC_2 (razpolovisce_na_premici (0 : ℂ) ((6 : ℝ) : ℂ)) zgled_c.1 zgled_c.2

/-- Postopek C, korak 3: simetrala daljice AB gre skozi T in je pravokotna na p.
trditev: MAT-OS-6/osnovne-konstrukcije#postopek-c-3
besedilo: »Simetrala daljice $AB$ gre skozi razpolovišče $T$ in tvori kot $90^\circ$ s premico $p$.« -/
theorem postopekC_3 {A B T : P} (hT : T ∈ line[ℝ, A, B]) (hA : dist T A = 3) (hB : dist T B = 3) :
    T = midpoint ℝ A B ∧ T ∈ AffineSubspace.perpBisector A B ∧
      (AffineSubspace.perpBisector A B).direction ⟂ (line[ℝ, A, B]).direction ∧
      ∀ X ∈ AffineSubspace.perpBisector A B, kot X T B = 90 := by
  have h := t_razpolovisce hT (hA.trans hB.symm)
  have k := simetrala_je A B
  rw [← h] at k
  exact ⟨h, k.1, k.2.1, k.2.2.2⟩

example := postopekC_3 (razpolovisce_na_premici (0 : ℂ) ((6 : ℝ) : ℂ)) zgled_c.1 zgled_c.2

end Evklid.Lekcije.MAT_OS_6.OsnovneKonstrukcije
