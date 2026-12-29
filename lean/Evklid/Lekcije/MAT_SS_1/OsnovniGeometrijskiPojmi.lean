/-
vir: content/lessons/MAT-SS-1/osnovni-geometrijski-pojmi.md
sha256: 57028a2e3512dd2aab9afdf93930b285c00435eb4c827933c3737d9a68862642
Model: točke so v evklidskem prostoru `P` (`NormedAddTorsor` nad realnim prostorom s skalarnim produktom `V`);
premica je afin podprostor z `finrank` smeri 1 (`line[ℝ, A, B]` je premica skozi A in B); »vzporedni« je
Mathlibov `∥` (ista smer, zato zajema tudi »sovpadata«, kot lekcija pravi pri prehodnosti); »p ⊥ q« pomeni, da
sta smeri pravokotni (`Submodule.IsOrtho`). Trditve »v ravnini« imajo `finrank ℝ V = 2`. Koti `∠` so neorientirani
in v radianih; enote so st = 2π/360 (stopinja), mi = st/60 (minuta), se = mi/60 (sekunda), kot 37°42' je
37·st + 42·mi. V starejših izrekih (`primer1` z θ·π/180, `primer2`, `naloga1`, kvizi) so stopinje števila v ℝ
(x° y' = x + y/60). Pravokotna projekcija je `EuclideanGeometry.orthogonalProjection`, »na isti/drugi strani p« je
`WSameSide`/`WOppSide`. Koti ob prečnici: vzporedni premici p, q in prečnica skozi P ∈ p, Q ∈ q; točka B na q je v isti
smeri kot A na p (B − Q = r(A − P), r > 0), kar je vzporednost z izbiro iste strani prečnice. Obrat pravil (`obrat`,
Naloga 2 a) je v ℂ s prečnico na osi x (izbira koordinatnega sistema), vzporednost pa je `∥` premic. Ostri kot med
premicama je manjši od kota med smerema in njegovega sokota. Formula za projekcijo je dokazana brez koordinat
(`projekcija_formula`) in v koordinatah (p je os x). Enoti cm in m sta izpuščeni.
Ni v Leanu: zgodba (palačinka, rešetka, pica, baklava, kuhinja), risbe in simulacija »Koti ob premicah«;
definicije in poimenovanja (osnovni pojmi, poltrak, daljica, nosilka, kot kot del ravnine, kraka, vrh, vrste
kotov v tabelah, tudi »ostri < 90°«, sovršni/sokoti/istoležni/izmenični kot kot imena, »prečnica«, »osem kotov je največ
dveh velikosti«) kot opis; »izmerimo samo dolžino daljice«, senca palice; »|AB| cos φ« (kotne funkcije še niso snov);
mnemotehnika K pred S, Postopek, točkovanje, razlaga »zakaj« v kvizih (dokazani so pravilni odgovori in
da so napačni odgovori res napačni); trditev »Evklid je zapisal aksiom« (zgodovina). Razlika med kotoma pri
nevzporednih žicah (premisli 2) je opis.
Lean: √ negativnega je 0; vsi √ imajo pozitivne podatke.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.OsnovniGeometrijskiPojmi

open Real EuclideanGeometry InnerProductGeometry Module
open scoped Affine

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-! ## 1. Točka, premica, ravnina -/

/-- Razlaga 1 in Povzetek: skozi dve različni točki A, B gre natanko ena premica: `line[ℝ, A, B]` vsebuje A in
B, je premica (smer dimenzije 1), in vsaka premica skozi A in B je enaka njej.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#premica-skozi-dve-tocki
besedilo: »skozi dve različni točki gre natanko ena premica« -/
theorem premica_skozi_dve_tocki {A B : P} (h : A ≠ B) :
    A ∈ line[ℝ, A, B] ∧ B ∈ line[ℝ, A, B] ∧ finrank ℝ (line[ℝ, A, B]).direction = 1 ∧
      ∀ l : AffineSubspace ℝ P, finrank ℝ l.direction = 1 → A ∈ l → B ∈ l → l = line[ℝ, A, B] := by
  have hd : (line[ℝ, A, B]).direction = ℝ ∙ (A -ᵥ B) := by rw [direction_affineSpan, vectorSpan_pair]
  have h1 : finrank ℝ (line[ℝ, A, B]).direction = 1 := by
    rw [hd]; exact finrank_span_singleton (vsub_ne_zero.mpr h)
  refine ⟨left_mem_affineSpan_pair ℝ A B, right_mem_affineSpan_pair ℝ A B, h1, ?_⟩
  intro l hl hA hB
  have hle : line[ℝ, A, B] ≤ l := affineSpan_pair_le_of_mem_of_mem hA hB
  have : Module.Finite ℝ l.direction := Module.finite_of_finrank_eq_succ hl
  have hdir : (line[ℝ, A, B]).direction = l.direction :=
    Submodule.eq_of_le_of_finrank_eq (AffineSubspace.direction_le hle) (by rw [h1, hl])
  exact (AffineSubspace.eq_of_direction_eq_of_nonempty_of_le hdir
    ⟨A, left_mem_affineSpan_pair ℝ A B⟩ hle).symm

example := premica_skozi_dve_tocki (zero_ne_one (α := ℂ))

/-- Razlaga 1: dve različni premici imata največ eno skupno točko.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#najvec-ena-skupna-tocka
besedilo: »dve različni premici imata največ eno skupno točko« -/
theorem najvec_ena_skupna_tocka {l m : AffineSubspace ℝ P} (hl : finrank ℝ l.direction = 1)
    (hm : finrank ℝ m.direction = 1) (hlm : l ≠ m) {A B : P} (hAl : A ∈ l) (hAm : A ∈ m) (hBl : B ∈ l)
    (hBm : B ∈ m) : A = B := by
  by_contra h
  have h1 := (premica_skozi_dve_tocki h).2.2.2 l hl hAl hBl
  have h2 := (premica_skozi_dve_tocki h).2.2.2 m hm hAm hBm
  exact hlm (h1.trans h2.symm)

/-! ## 3. Medsebojna lega premic, aksiom o vzporednici, pravokotnost -/

/-- Pomožna trditev: premica (smer dimenzije 1) ni prazna in ima dve različni točki.
pomozno – orodje za lego premic -/
theorem premica_dve_tocki {p : AffineSubspace ℝ P} (hp : finrank ℝ p.direction = 1) :
    p ≠ ⊥ ∧ ∃ A B, A ≠ B ∧ A ∈ p ∧ B ∈ p := by
  have hb : p ≠ ⊥ := by
    rintro rfl; rw [AffineSubspace.direction_bot, finrank_bot] at hp; exact zero_ne_one hp
  obtain ⟨A, hA⟩ := (AffineSubspace.nonempty_iff_ne_bot p).mpr hb
  have : Nontrivial p.direction := Module.nontrivial_of_finrank_pos (R := ℝ) (by omega)
  obtain ⟨⟨v, hv⟩, hv0⟩ := exists_ne (0 : p.direction); have hv0' : v ≠ 0 := fun h => hv0 (Subtype.ext h)
  refine ⟨hb, A, v +ᵥ A, ?_, hA, AffineSubspace.vadd_mem_of_mem_direction hv hA⟩
  intro h
  exact hv0' (vadd_right_cancel A (by rw [zero_vadd]; exact h.symm))

/-- Pomožna trditev: premica gre skozi točki 0 in 1 (os x v ℂ), točka i ni na njej, zato sta os x in os y različni.
pomozno – orodje: konkretni premici za izpolnljivost -/
theorem osi_razlicni : Complex.I ∉ line[ℝ, (0 : ℂ), 1] ∧ line[ℝ, (0 : ℂ), 1] ≠ line[ℝ, (0 : ℂ), Complex.I] := by
  have h : Complex.I ∉ line[ℝ, (0 : ℂ), 1] := by
    intro hI
    rw [← vsub_vadd Complex.I 0, AffineSubspace.vadd_mem_iff_mem_direction _ (left_mem_affineSpan_pair ℝ _ _),
      direction_affineSpan, vectorSpan_pair, Submodule.mem_span_singleton] at hI
    obtain ⟨r, hr⟩ := hI
    have := congrArg Complex.im hr
    simp at this
  exact ⟨h, fun he => h (he ▸ right_mem_affineSpan_pair ℝ _ _)⟩

example := najvec_ena_skupna_tocka (l := line[ℝ, (0 : ℂ), 1]) (m := line[ℝ, (0 : ℂ), Complex.I]) (A := 0) (B := 0)
  ((premica_skozi_dve_tocki zero_ne_one).2.2.1) ((premica_skozi_dve_tocki (Ne.symm Complex.I_ne_zero)).2.2.1)
  osi_razlicni.2 (left_mem_affineSpan_pair ℝ _ _) (left_mem_affineSpan_pair ℝ _ _)
  (left_mem_affineSpan_pair ℝ _ _) (left_mem_affineSpan_pair ℝ _ _)

/-- Razlaga 3: premici sovpadata natanko tedaj, ko imata vse točke skupne; za to zadostujeta že dve različni skupni
točki.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#sovpadata
besedilo: »**sovpadata**, $p = q$: imata vse točke skupne (je ista premica).« -/
theorem sovpadata {p q : AffineSubspace ℝ P} (hp : finrank ℝ p.direction = 1) (hq : finrank ℝ q.direction = 1) :
    (p = q ↔ ∀ X, X ∈ p ↔ X ∈ q) ∧ (p = q ↔ ∃ A B, A ≠ B ∧ (A ∈ p ∧ A ∈ q) ∧ (B ∈ p ∧ B ∈ q)) := by
  refine ⟨SetLike.ext_iff, ⟨?_, ?_⟩⟩
  · rintro rfl
    obtain ⟨-, A, B, h, hA, hB⟩ := premica_dve_tocki hp; exact ⟨A, B, h, ⟨hA, hA⟩, hB, hB⟩
  · rintro ⟨A, B, h, ⟨hA, hA'⟩, hB, hB'⟩
    by_contra hpq; exact h (najvec_ena_skupna_tocka hp hq hpq hA hA' hB hB')

example := sovpadata (p := line[ℝ, (0 : ℂ), 1]) (q := line[ℝ, (0 : ℂ), Complex.I])
  ((premica_skozi_dve_tocki zero_ne_one).2.2.1) ((premica_skozi_dve_tocki (Ne.symm Complex.I_ne_zero)).2.2.1)

/-- Razlaga 3 in Povzetek: v ravnini imata premici p in q natanko eno skupno točko (se sekata), nobene (sta
vzporedni) ali pa sovpadata; brez skupnih točk sta natanko tedaj, ko sta vzporedni in različni.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#lega-premic
besedilo: »Premici v ravnini se sekata, sta **vzporedni** ($p \parallel q$) ali sovpadata.« -/
theorem lega_premic [FiniteDimensional ℝ V] (hV : finrank ℝ V = 2) {p q : AffineSubspace ℝ P}
    (hp : finrank ℝ p.direction = 1) (hq : finrank ℝ q.direction = 1) :
    ((∃! T, T ∈ p ∧ T ∈ q) ∨ (p : Set P) ∩ q = ∅ ∨ p = q) ∧
      ((p : Set P) ∩ q = ∅ ↔ p ∥ q ∧ p ≠ q) := by
  have hpb := (premica_dve_tocki hp).1; have hqb := (premica_dve_tocki hq).1
  have hpn := (AffineSubspace.nonempty_iff_ne_bot p).mpr hpb
  have hqn := (AffineSubspace.nonempty_iff_ne_bot q).mpr hqb
  have hpar : p ∥ q ↔ p.direction = q.direction := by
    rw [AffineSubspace.parallel_iff_direction_eq_and_eq_bot_iff_eq_bot]
    exact ⟨fun h => h.1, fun h => ⟨h, fun h' => absurd h' hpb, fun h' => absurd h' hqb⟩⟩
  have hsek : p.direction ≠ q.direction → ((p : Set P) ∩ q).Nonempty := by
    intro hne; apply AffineSubspace.inter_nonempty_of_nonempty_of_sup_direction_eq_top hpn hqn
    have hlt : p.direction < p.direction ⊔ q.direction := by
      refine lt_of_le_of_ne le_sup_left fun he => hne ?_
      have hle : q.direction ≤ p.direction := by rw [he]; exact le_sup_right
      exact (Submodule.eq_of_le_of_finrank_eq hle (by omega)).symm
    have h1 := Submodule.finrank_lt_finrank_of_lt hlt
    have h2 := Submodule.finrank_le (p.direction ⊔ q.direction); exact Submodule.eq_top_of_finrank_eq (by omega)
  refine ⟨?_, ?_, ?_⟩
  · by_cases hpq : p = q
    · exact Or.inr (Or.inr hpq)
    · rcases Set.eq_empty_or_nonempty ((p : Set P) ∩ q) with h | ⟨T, hT⟩
      · exact Or.inr (Or.inl h)
      · exact Or.inl ⟨T, hT, fun X hX => najvec_ena_skupna_tocka hp hq hpq hX.1 hX.2 hT.1 hT.2⟩
  · intro h
    refine ⟨?_, ?_⟩
    · rw [hpar]; by_contra hne
      have := hsek hne; rw [h] at this; exact Set.not_nonempty_empty this
    · rintro rfl
      rw [Set.inter_self] at h; rw [h] at hpn; exact Set.not_nonempty_empty hpn
  · rintro ⟨h, hne⟩
    by_contra hn; exact hne (AffineSubspace.ext_of_direction_eq (hpar.mp h) (Set.nonempty_iff_ne_empty.mpr hn))

example := lega_premic Complex.finrank_real_complex (p := line[ℝ, (0 : ℂ), 1]) (q := line[ℝ, (0 : ℂ), Complex.I])
  ((premica_skozi_dve_tocki zero_ne_one).2.2.1) ((premica_skozi_dve_tocki (Ne.symm Complex.I_ne_zero)).2.2.1)

/-- Razlaga 3 in Povzetek (aksiom o vzporednici): skozi točko T, ki ne leži na premici l, poteka natanko ena
vzporednica k l, to je `mk' T l.direction`; ta z l nima skupnih točk.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#aksiom-vzporednica
besedilo: »skozi točko, ki ne leži na dani premici, poteka natanko ena vzporednica k tej premici« -/
theorem aksiom_vzporednica (l : AffineSubspace ℝ P) (hl : (l : Set P).Nonempty) {T : P} (hT : T ∉ l) :
    (AffineSubspace.mk' T l.direction ∥ l ∧ T ∈ AffineSubspace.mk' T l.direction ∧
      (AffineSubspace.mk' T l.direction : Set P) ∩ l = ∅) ∧
      ∀ s : AffineSubspace ℝ P, s ∥ l → T ∈ s → s = AffineSubspace.mk' T l.direction := by
  refine ⟨⟨?_, AffineSubspace.self_mem_mk' T _, ?_⟩, ?_⟩
  · rw [AffineSubspace.parallel_iff_direction_eq_and_eq_bot_iff_eq_bot, AffineSubspace.direction_mk']
    refine ⟨rfl, ?_⟩
    constructor
    · intro h
      have := AffineSubspace.self_mem_mk' T l.direction
      rw [h] at this
      exact absurd this (AffineSubspace.notMem_bot ℝ V T)
    · intro h
      obtain ⟨X, hX⟩ := hl
      rw [h] at hX
      exact absurd hX (AffineSubspace.notMem_bot ℝ V X)
  · ext X
    simp only [Set.mem_inter_iff, SetLike.mem_coe, Set.mem_empty_iff_false, iff_false, not_and]
    intro hX hXl
    rw [AffineSubspace.mem_mk'] at hX
    apply hT
    have : T -ᵥ X ∈ l.direction := by
      rw [← neg_vsub_eq_vsub_rev]; exact l.direction.neg_mem hX
    rw [← vsub_vadd T X]
    exact AffineSubspace.vadd_mem_of_mem_direction this hXl
  · intro s hs hTs
    rw [← hs.direction_eq]
    exact (AffineSubspace.mk'_eq hTs).symm

example := aksiom_vzporednica (line[ℝ, (0 : ℂ), 1]) ⟨0, left_mem_affineSpan_pair ℝ _ _⟩ osi_razlicni.1

/-- Razlaga 3: vzporednost je zamenljiva (p ∥ q ⇒ q ∥ p).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#vzporednost-zamenljiva
besedilo: »Vzporednost je zamenljiva: če je $p \parallel q$, je tudi $q \parallel p$.« -/
theorem vzporednost_zamenljiva {p q : AffineSubspace ℝ P} (h : p ∥ q) : q ∥ p := h.symm

/-- Pomožna trditev: os x in njena vzporednica skozi i v ℂ.
pomozno – orodje: konkretni vzporednici za izpolnljivost -/
theorem os_vzporednica : AffineSubspace.mk' Complex.I (line[ℝ, (0 : ℂ), 1]).direction ∥ line[ℝ, (0 : ℂ), 1] :=
  (aksiom_vzporednica (line[ℝ, (0 : ℂ), 1]) ⟨0, left_mem_affineSpan_pair ℝ _ _⟩ osi_razlicni.1).1.1

example := vzporednost_zamenljiva os_vzporednica

/-- Razlaga 3: če sta p in q vzporedni s tretjo premico r, sta vzporedni med seboj (ali sovpadata; Mathlibov
`∥` zajema oboje).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#vzporednost-prehodna
besedilo: »Če sta premici $p$ in $q$ vzporedni s tretjo premico $r$, sta vzporedni tudi med seboj (ali pa sovpadata).« -/
theorem vzporednost_prehodna {p q r : AffineSubspace ℝ P} (hp : p ∥ r) (hq : q ∥ r) : p ∥ q :=
  hp.trans hq.symm

example := vzporednost_prehodna os_vzporednica (AffineSubspace.Parallel.refl _)

/-- Pomožna trditev: v ravnini je smer premice p, pravokotne na premico r, natanko pravokotni komplement smeri r.
pomozno – orodje: smer pravokotnice je pravokotni komplement -/
theorem smer_pravokotnice [FiniteDimensional ℝ V] (hV : finrank ℝ V = 2) {p r : AffineSubspace ℝ P}
    (hp : finrank ℝ p.direction = 1) (hr : finrank ℝ r.direction = 1) (h : p.direction ⟂ r.direction) :
    p.direction = r.directionᗮ := by
  have hle : p.direction ≤ r.directionᗮ := Submodule.isOrtho_iff_le.mp h
  have hc := Submodule.finrank_add_finrank_orthogonal r.direction
  exact Submodule.eq_of_le_of_finrank_eq hle (by omega)

/-- Razlaga 3, premisli 1: v ravnini sta premici p in q, ki sta obe pravokotni na r, vzporedni (ali sovpadata).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#pravokotnici-na-isto-vzporedni
besedilo: »Sta vzporedni (ali sovpadata).« -/
theorem pravokotnici_na_isto_vzporedni [FiniteDimensional ℝ V] (hV : finrank ℝ V = 2)
    {p q r : AffineSubspace ℝ P} (hp : finrank ℝ p.direction = 1) (hq : finrank ℝ q.direction = 1)
    (hr : finrank ℝ r.direction = 1) (hpr : p.direction ⟂ r.direction) (hqr : q.direction ⟂ r.direction) :
    p ∥ q := by
  rw [AffineSubspace.parallel_iff_direction_eq_and_eq_bot_iff_eq_bot,
    smer_pravokotnice hV hp hr hpr, smer_pravokotnice hV hq hr hqr]
  refine ⟨rfl, ?_⟩
  have hne : ∀ s : AffineSubspace ℝ P, finrank ℝ s.direction = 1 → s ≠ ⊥ := by
    intro s hs hb
    rw [hb, AffineSubspace.direction_bot, finrank_bot] at hs
    exact zero_ne_one hs
  exact ⟨fun h => absurd h (hne p hp), fun h => absurd h (hne q hq)⟩

/-- Razlaga 3: skozi vsako točko T ravnine poteka natanko ena pravokotnica na premico r:
`mk' T r.directionᗮ` je premica skozi T, pravokotna na r, in vsaka premica skozi T, pravokotna na r, je ta.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#ena-pravokotnica
besedilo: »skozi vsako točko poteka natanko ena pravokotnica na dano premico« -/
theorem ena_pravokotnica [FiniteDimensional ℝ V] (hV : finrank ℝ V = 2) {r : AffineSubspace ℝ P}
    (hr : finrank ℝ r.direction = 1) (T : P) :
    (finrank ℝ (AffineSubspace.mk' T r.directionᗮ).direction = 1 ∧ T ∈ AffineSubspace.mk' T r.directionᗮ ∧
      (AffineSubspace.mk' T r.directionᗮ).direction ⟂ r.direction) ∧
      ∀ p : AffineSubspace ℝ P, finrank ℝ p.direction = 1 → T ∈ p → p.direction ⟂ r.direction →
        p = AffineSubspace.mk' T r.directionᗮ := by
  have hc := Submodule.finrank_add_finrank_orthogonal r.direction
  refine ⟨⟨?_, AffineSubspace.self_mem_mk' T _, ?_⟩, ?_⟩
  · rw [AffineSubspace.direction_mk']; omega
  · rw [AffineSubspace.direction_mk']; exact (Submodule.isOrtho_orthogonal_left r.direction)
  · intro p hp hT hpr
    rw [← smer_pravokotnice hV hp hr hpr]
    exact (AffineSubspace.mk'_eq hT).symm

example := ena_pravokotnica Complex.finrank_real_complex (r := line[ℝ, (0 : ℂ), 1])
  ((premica_skozi_dve_tocki zero_ne_one).2.2.1) Complex.I
example := pravokotnici_na_isto_vzporedni Complex.finrank_real_complex (r := line[ℝ, (0 : ℂ), 1])
  ((ena_pravokotnica Complex.finrank_real_complex (premica_skozi_dve_tocki zero_ne_one).2.2.1 (0 : ℂ)).1.1)
  ((ena_pravokotnica Complex.finrank_real_complex (premica_skozi_dve_tocki zero_ne_one).2.2.1 (1 : ℂ)).1.1)
  ((premica_skozi_dve_tocki zero_ne_one).2.2.1)
  ((ena_pravokotnica Complex.finrank_real_complex (premica_skozi_dve_tocki zero_ne_one).2.2.1 (0 : ℂ)).1.2.2)
  ((ena_pravokotnica Complex.finrank_real_complex (premica_skozi_dve_tocki zero_ne_one).2.2.1 (1 : ℂ)).1.2.2)

/-- Razlaga 3: v ravnini se pravokotni premici vedno sekata (natanko ena skupna točka).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#pravokotni-se-sekata
besedilo: »Pravokotni premici sta poseben primer sekajočih se premic.« -/
theorem pravokotni_se_sekata [FiniteDimensional ℝ V] (hV : finrank ℝ V = 2) {p q : AffineSubspace ℝ P}
    (hp : finrank ℝ p.direction = 1) (hq : finrank ℝ q.direction = 1) (h : p.direction ⟂ q.direction) :
    ∃! T, T ∈ p ∧ T ∈ q := by
  have hne : p.direction ≠ q.direction := by
    intro he; rw [he, Submodule.isOrtho_self] at h; rw [h, finrank_bot] at hq; exact zero_ne_one hq
  obtain ⟨h1, h2⟩ := lega_premic hV hp hq
  rcases h1 with h1 | h1 | h1
  · exact h1
  · exact absurd (h2.mp h1).1.direction_eq hne
  · exact absurd (congrArg _ h1) hne

example := pravokotni_se_sekata Complex.finrank_real_complex (q := line[ℝ, (0 : ℂ), 1])
  ((ena_pravokotnica Complex.finrank_real_complex (premica_skozi_dve_tocki zero_ne_one).2.2.1 (1 : ℂ)).1.1)
  ((premica_skozi_dve_tocki zero_ne_one).2.2.1)
  ((ena_pravokotnica Complex.finrank_real_complex (premica_skozi_dve_tocki zero_ne_one).2.2.1 (1 : ℂ)).1.2.2)

/-- Naloga 2 c): premica r, pravokotna na p, je pravokotna tudi na vsako vzporednico q premice p.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#pravokotna-na-vzporednico
besedilo: »Istoležna kota sta enaka, zato tudi pri $q$ meri kot med $r$ in $q$ $90^\circ$, torej $r \perp q$.« -/
theorem pravokotna_na_vzporednico {p q r : AffineSubspace ℝ P} (hrp : r.direction ⟂ p.direction) (hpq : p ∥ q) :
    r.direction ⟂ q.direction := by
  rw [← hpq.direction_eq]; exact hrp

example := pravokotna_na_vzporednico (r := AffineSubspace.mk' (0 : ℂ)
  (AffineSubspace.mk' Complex.I (line[ℝ, (0 : ℂ), 1]).direction).directionᗮ)
  (by rw [AffineSubspace.direction_mk']; exact Submodule.isOrtho_orthogonal_left _) os_vzporednica

/-! ## 4. Razdalja točke od premice, pravokotna projekcija -/

/-- Pomožna trditev: pravokotna projekcija točke z na os x v ℂ je njena abscisa.
pomozno – orodje: konkretna projekcija za izpolnljivost -/
theorem proj_os (z : ℂ) : (orthogonalProjection (line[ℝ, (0 : ℂ), 1]) z : ℂ) = (z.re : ℂ) ∧
    dist z (orthogonalProjection (line[ℝ, (0 : ℂ), 1]) z) = |z.im| ∧ (z.re : ℂ) ∈ line[ℝ, (0 : ℂ), 1] := by
  have hm : ∀ x : ℝ, (x : ℂ) ∈ line[ℝ, (0 : ℂ), 1] := by
    intro x; have := AffineMap.lineMap_mem_affineSpan_pair x (0 : ℂ) 1
    rwa [show AffineMap.lineMap (0 : ℂ) 1 x = (x : ℂ) by simp [AffineMap.lineMap_apply]] at this
  have h : (orthogonalProjection (line[ℝ, (0 : ℂ), 1]) z : ℂ) = (z.re : ℂ) := by
    rw [coe_orthogonalProjection_eq_iff_mem]; refine ⟨hm _, ?_⟩
    rw [direction_affineSpan, vectorSpan_pair, Submodule.mem_orthogonal_singleton_iff_inner_right]
    simp [Complex.inner]
  refine ⟨h, ?_, hm _⟩; rw [h, Complex.dist_eq_re_im]; simp [Real.sqrt_sq_eq_abs]

/-- Razlaga 4 in Ustno vprašanje 1: pravokotna projekcija T' točke T na premico (podprostor) s je najbližja
točka: za vsak X ∈ s je |TX|² = |TT'|² + |T'X|², zato |TT'| ≤ |TX|, in za X ≠ T' strogo.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#projekcija-najkrajsa
besedilo: »Za vsako drugo točko $X$ na $p$ je daljica $TX$ hipotenuza pravokotnega trikotnika $TT'X$, zato je daljša od katete $TT'$.« -/
theorem projekcija_najkrajsa (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection]
    (T : P) {X : P} (hX : X ∈ s) :
    dist X T ^ 2 = dist T (orthogonalProjection s T) ^ 2 + dist X (orthogonalProjection s T) ^ 2 ∧
      dist T (orthogonalProjection s T) ≤ dist T X ∧
      (X ≠ orthogonalProjection s T → dist T (orthogonalProjection s T) < dist T X) := by
  have h := dist_sq_eq_dist_orthogonalProjection_sq_add_dist_orthogonalProjection_sq T hX
  have hp : dist X T ^ 2 = dist T (orthogonalProjection s T) ^ 2 + dist X (orthogonalProjection s T) ^ 2 := by
    nlinarith [h]
  refine ⟨hp, ?_, ?_⟩
  · rw [dist_comm T X]
    nlinarith [dist_nonneg (x := T) (y := (orthogonalProjection s T : P)), dist_nonneg (x := X) (y := T),
      sq_nonneg (dist X (orthogonalProjection s T))]
  · intro hne
    have hpos : 0 < dist X (orthogonalProjection s T) := dist_pos.mpr hne
    rw [dist_comm T X]
    nlinarith [dist_nonneg (x := T) (y := (orthogonalProjection s T : P)), dist_nonneg (x := X) (y := T)]

example := ((projekcija_najkrajsa (line[ℝ, (0 : ℂ), 1]) Complex.I (right_mem_affineSpan_pair ℝ (0 : ℂ) 1)).2.2)
  (by rw [(proj_os Complex.I).1]; simp)

/-- Razlaga 4: vse točke premice q ∥ p so od p enako oddaljene (razdalja med vzporednicama): za X, Y ∈ q je
|X X'| = |Y Y'|, kjer sta X', Y' pravokotni projekciji na p.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#vzporednici-enako-oddaljeni
besedilo: »Vsaka točka premice $q \parallel p$ je od $p$ enako oddaljena« -/
theorem vzporednici_enako_oddaljeni (p q : AffineSubspace ℝ P) [Nonempty p] [p.direction.HasOrthogonalProjection]
    (hpq : q ∥ p) {X Y : P} (hX : X ∈ q) (hY : Y ∈ q) :
    dist X (orthogonalProjection p X) = dist Y (orthogonalProjection p Y) := by
  have hw : Y -ᵥ X ∈ p.direction := by
    rw [← hpq.direction_eq]; exact AffineSubspace.vsub_mem_direction hY hX
  have hY' : Y = ((⟨Y -ᵥ X, hw⟩ : p.direction) : V) +ᵥ X := (vsub_vadd Y X).symm
  rw [hY', EuclideanGeometry.orthogonalProjection_vadd, AffineSubspace.coe_vadd, dist_vadd_cancel_left]

example := vzporednici_enako_oddaljeni _ _ os_vzporednica (AffineSubspace.self_mem_mk' _ _)
  (AffineSubspace.self_mem_mk' _ _)

/-- Pomožna trditev: |AB|² = ‖(A − A') − (B − B')‖² + |A'B'|², kjer sta A', B' pravokotni projekciji na s.
pomozno – orodje: Pitagorov izrek za razcep daljice -/
theorem razcep_daljice (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection] (A B : P) :
    dist A B ^ 2 = ‖(A -ᵥ (orthogonalProjection s A : P)) - (B -ᵥ (orthogonalProjection s B : P))‖ ^ 2 +
      dist (orthogonalProjection s A : P) (orthogonalProjection s B) ^ 2 := by
  have ha := vsub_orthogonalProjection_mem_direction_orthogonal s A
  have hb := vsub_orthogonalProjection_mem_direction_orthogonal s B
  have hw := AffineSubspace.vsub_mem_direction (orthogonalProjection_mem (s := s) A) (orthogonalProjection_mem B)
  have h0 := Submodule.inner_left_of_mem_orthogonal hw (Submodule.sub_mem _ ha hb)
  have he : A -ᵥ B = ((A -ᵥ (orthogonalProjection s A : P)) - (B -ᵥ (orthogonalProjection s B : P))) +
      ((orthogonalProjection s A : P) -ᵥ (orthogonalProjection s B : P)) := by
    rw [← vsub_add_vsub_cancel A (orthogonalProjection s A : P) B,
      ← vsub_sub_vsub_cancel_right (orthogonalProjection s A : P) (orthogonalProjection s B : P) B,
      ← neg_vsub_eq_vsub_rev B (orthogonalProjection s B : P)]
    abel
  rw [dist_eq_norm_vsub V A B, he, norm_add_sq_real, h0, dist_eq_norm_vsub V (orthogonalProjection s A : P)]
  ring

/-- Pomožna trditev: če sta A − a in ±(B − b) (a, b na s) enako usmerjena, sta taki tudi A − A' in ±(B − B').
pomozno – orodje: projekcija na pravokotno smer -/
theorem ista_smer (s : AffineSubspace ℝ P) [Nonempty s] [s.direction.HasOrthogonalProjection] {A B : P} :
    (s.WSameSide A B →
      SameRay ℝ (A -ᵥ (orthogonalProjection s A : P)) (B -ᵥ (orthogonalProjection s B : P))) ∧
    (s.WOppSide A B →
      SameRay ℝ (A -ᵥ (orthogonalProjection s A : P)) (-(B -ᵥ (orthogonalProjection s B : P)))) := by
  let L : V →ₗ[ℝ] V := LinearMap.id - s.direction.starProjection.toLinearMap
  have hL : ∀ X : P, ∀ p ∈ s, L (X -ᵥ p) = X -ᵥ (orthogonalProjection s X : P) := by
    intro X p hp; have h1 := vsub_orthogonalProjection_mem_direction_orthogonal s X
    have h2 := AffineSubspace.vsub_mem_direction (orthogonalProjection_mem (s := s) X) hp
    have h3 : s.direction.starProjection (X -ᵥ p) = (orthogonalProjection s X : P) -ᵥ p :=
      Submodule.eq_starProjection_of_mem_orthogonal' h2 h1 (by rw [add_comm, vsub_add_vsub_cancel])
    change (X -ᵥ p) - s.direction.starProjection (X -ᵥ p) = _
    rw [h3, vsub_sub_vsub_cancel_right]
  constructor
  · rintro ⟨p₁, h₁, p₂, h₂, h⟩
    have := h.map L
    rwa [hL A p₁ h₁, hL B p₂ h₂] at this
  · rintro ⟨p₁, h₁, p₂, h₂, h⟩
    have := h.map L
    rwa [hL A p₁ h₁, ← neg_vsub_eq_vsub_rev B p₂, map_neg, hL B p₂ h₂] at this

/-- Razlaga 4, Povzetek in Primer 5 (geometrijsko): A in B sta na isti strani premice p (`WSameSide`), A', B' sta njuni pravokotni
projekciji. Potem je |A'B'|² = |AB|² − (|BB'| − |AA'|)² (citat pogoja iste strani ne ponovi, v lekciji stoji ob obrazcu).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#projekcija-formula
besedilo: »|A'B'|^2 = |AB|^2 - (|BB'| - |AA'|)^2« -/
theorem projekcija_formula (p : AffineSubspace ℝ P) [Nonempty p] [p.direction.HasOrthogonalProjection] {A B : P}
    (h : p.WSameSide A B) :
    dist (orthogonalProjection p A : P) (orthogonalProjection p B) ^ 2 =
      dist A B ^ 2 - (dist B (orthogonalProjection p B) - dist A (orthogonalProjection p A)) ^ 2 := by
  have h1 := razcep_daljice p A B
  rw [((ista_smer p).1 h).norm_sub, sq_abs, ← dist_eq_norm_vsub V A, ← dist_eq_norm_vsub V B] at h1
  rw [h1]; ring

/-- Pomožna trditev: točke na isti in na nasprotni strani osi x v ℂ.
pomozno – orodje: konkretne točke za izpolnljivost -/
theorem os_strani (a b h k : ℝ) (hh : 0 ≤ h) (hk : 0 ≤ k) :
    (line[ℝ, (0 : ℂ), 1]).WSameSide ⟨a, h⟩ ⟨b, k⟩ ∧ (line[ℝ, (0 : ℂ), 1]).WOppSide ⟨a, h⟩ ⟨b, -k⟩ := by
  have hr : SameRay ℝ ((h : ℂ) * Complex.I) ((k : ℂ) * Complex.I) := by
    have := ((SameRay.refl (R := ℝ) Complex.I).nonneg_smul_left hh).nonneg_smul_right hk
    simpa [Complex.real_smul] using this
  refine ⟨⟨(a : ℂ), (proj_os ⟨a, 0⟩).2.2, (b : ℂ), (proj_os ⟨b, 0⟩).2.2, ?_⟩,
    ⟨(a : ℂ), (proj_os ⟨a, 0⟩).2.2, (b : ℂ), (proj_os ⟨b, 0⟩).2.2, ?_⟩⟩
  · convert hr using 1 <;> apply Complex.ext <;> simp
  · convert hr using 1 <;> apply Complex.ext <;> simp

example := projekcija_formula (line[ℝ, (0 : ℂ), 1]) ((os_strani 1 5 1 4 (by norm_num) (by norm_num)).1)

/-- Razlaga 4 (geometrijsko): če ležita krajišči na različnih straneh premice, je |A'B'|² = |AB|² − (|BB'| + |AA'|)².
pomozno – ista trditev kot `projekcija_razlicni_strani`, brez koordinat -/
theorem projekcija_formula_nasproti (p : AffineSubspace ℝ P) [Nonempty p] [p.direction.HasOrthogonalProjection]
    {A B : P} (h : p.WOppSide A B) :
    dist (orthogonalProjection p A : P) (orthogonalProjection p B) ^ 2 =
      dist A B ^ 2 - (dist B (orthogonalProjection p B) + dist A (orthogonalProjection p A)) ^ 2 := by
  have h1 := razcep_daljice p A B
  rw [sub_eq_add_neg, ((ista_smer p).2 h).norm_add, norm_neg, ← dist_eq_norm_vsub V A,
    ← dist_eq_norm_vsub V B] at h1
  rw [h1]; ring

/-- Razlaga 4: daljica AB se projicira v eno samo točko natanko tedaj, ko je AB ⊥ p.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#projekcija-pravokotne
besedilo: »Če je $AB \perp p$, se daljica projicira v eno samo točko.« -/
theorem projekcija_pravokotne (p : AffineSubspace ℝ P) [Nonempty p] [p.direction.HasOrthogonalProjection] (A B : P) :
    (orthogonalProjection p A : P) = orthogonalProjection p B ↔ A -ᵥ B ∈ p.directionᗮ := by
  rw [← orthogonalProjection_eq_orthogonalProjection_iff_vsub_mem]; exact Subtype.ext_iff.symm

example := projekcija_pravokotne (line[ℝ, (0 : ℂ), 1]) Complex.I 0

/-- Razlaga 4: projekcija ni nikoli daljša od daljice; enako dolga je natanko pri AB ∥ p, sicer je krajša.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#projekcija-krajsa
besedilo: »Sicer je projekcija krajša od daljice.« -/
theorem projekcija_krajsa (p : AffineSubspace ℝ P) [Nonempty p] [p.direction.HasOrthogonalProjection] (A B : P) :
    (dist (orthogonalProjection p A : P) (orthogonalProjection p B) = dist A B ↔ A -ᵥ B ∈ p.direction) ∧
      (A -ᵥ B ∉ p.direction → dist (orthogonalProjection p A : P) (orthogonalProjection p B) < dist A B) := by
  have h1 := razcep_daljice p A B; have d1 := dist_nonneg (x := A) (y := B)
  have d2 := dist_nonneg (x := (orthogonalProjection p A : P)) (y := (orthogonalProjection p B : P))
  have key : dist (orthogonalProjection p A : P) (orthogonalProjection p B) = dist A B ↔ A -ᵥ B ∈ p.direction := by
    constructor
    · intro h
      rw [h] at h1
      have h0 : (A -ᵥ (orthogonalProjection p A : P)) - (B -ᵥ (orthogonalProjection p B : P)) = 0 := by
        rw [← norm_eq_zero, ← sq_eq_zero_iff]; linarith
      have hw := AffineSubspace.vsub_mem_direction (orthogonalProjection_mem (s := p) A) (orthogonalProjection_mem B)
      rw [← vsub_add_vsub_cancel A (orthogonalProjection p A : P) B, sub_eq_zero.mp h0,
        ← neg_vsub_eq_vsub_rev (orthogonalProjection p B : P) B, neg_add_eq_sub, vsub_sub_vsub_cancel_right]
      exact hw
    · intro h
      have hAB : A = (A -ᵥ B) +ᵥ B := (vsub_vadd A B).symm
      have h2 : (orthogonalProjection p A : P) = (A -ᵥ B) +ᵥ (orthogonalProjection p B : P) := by
        rw [coe_orthogonalProjection_eq_iff_mem]
        refine ⟨AffineSubspace.vadd_mem_of_mem_direction h (orthogonalProjection_mem B), ?_⟩
        have : A -ᵥ ((A -ᵥ B) +ᵥ (orthogonalProjection p B : P)) = B -ᵥ (orthogonalProjection p B : P) := by
          conv_lhs => rw [hAB]
          rw [vadd_vsub, vadd_vsub_vadd_cancel_left]
        rw [this]; exact vsub_orthogonalProjection_mem_direction_orthogonal p B
      rw [h2, dist_eq_norm_vsub V, vadd_vsub, ← dist_eq_norm_vsub V]
  refine ⟨key, fun h => lt_of_le_of_ne ?_ (mt key.mp h)⟩
  nlinarith [sq_nonneg ‖(A -ᵥ (orthogonalProjection p A : P)) - (B -ᵥ (orthogonalProjection p B : P))‖]

example := ((projekcija_krajsa (line[ℝ, (0 : ℂ), 1]) Complex.I 0).2) (by
  rw [← AffineSubspace.vadd_mem_iff_mem_direction _ (left_mem_affineSpan_pair ℝ (0 : ℂ) 1), vsub_vadd]
  exact osi_razlicni.1)

/-- Razlaga 4 in Povzetek (formula za projekcijo, koordinatni model): p je os x, A = (a, h₁), B = (b, h₂) na isti
strani p (h₁, h₂ ≥ 0), A' = (a, 0), B' = (b, 0). Trikotnik ABC s C = (b, h₁) ima |AC| = |A'B'| = |b − a| in
|BC| = |BB'| − |AA'|, zato |A'B'|² = |AB|² − (|BB'| − |AA'|)², kjer je |AB|² = (b − a)² + (h₂ − h₁)². V tem
koordinatnem modelu je to skoraj le algebrska identiteta; geometrijska vsebina (projekcija na premico) je
`projekcija_najkrajsa`.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#projekcija-ista-stran
besedilo: »projekcija ($A$, $B$ na isti strani $p$): $|A'B'|^2 = |AB|^2 - (|BB'| - |AA'|)^2$« -/
theorem projekcija_ista_stran (a b h₁ h₂ : ℝ) (h₁0 : 0 ≤ h₁) (h₂0 : 0 ≤ h₂) :
    |b - a| ^ 2 = ((b - a) ^ 2 + (h₂ - h₁) ^ 2) - (|h₂| - |h₁|) ^ 2 := by
  rw [abs_of_nonneg h₁0, abs_of_nonneg h₂0, sq_abs]; ring

example := projekcija_ista_stran 1 5 1 4 (by norm_num) (by norm_num)

/-- Razlaga 4: če ležita krajišči na različnih straneh premice (h₁ ≥ 0 ≥ h₂), razdalji v oklepaju seštejemo:
|A'B'|² = |AB|² − (|BB'| + |AA'|)².
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#projekcija-razlicni-strani
besedilo: »Če ležita krajišči na različnih straneh premice, razdalji v oklepaju seštejemo.« -/
theorem projekcija_razlicni_strani (a b h₁ h₂ : ℝ) (h₁0 : 0 ≤ h₁) (h₂0 : h₂ ≤ 0) :
    |b - a| ^ 2 = ((b - a) ^ 2 + (h₂ - h₁) ^ 2) - (|h₂| + |h₁|) ^ 2 := by
  rw [abs_of_nonneg h₁0, abs_of_nonpos h₂0, sq_abs]; ring

example := projekcija_razlicni_strani 1 5 1 (-4) (by norm_num) (by norm_num)

/-- Razlaga 4: če je AB ∥ p (h₁ = h₂), je projekcija enako dolga kot daljica: |A'B'| = |AB|.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#projekcija-vzporedne
besedilo: »Če je $AB \parallel p$, je projekcija enako dolga kot daljica: $|A'B'| = |AB|$.« -/
theorem projekcija_vzporedne (a b h : ℝ) : |b - a| = √((b - a) ^ 2 + (h - h) ^ 2) := by
  rw [sub_self, zero_pow two_ne_zero, add_zero, Real.sqrt_sq_eq_abs]

/-- Razlaga 4, slika: |AB| = 5, |AA'| = 1, |BB'| = 4 ⇒ |A'B'|² = 25 − 9 = 16 in |A'B'| = 4.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#slika-projekcija
besedilo: »Na sliki je $|AB| = 5$, $|AA'| = 1$ in $|BB'| = 4$, zato je $|A'B'|^2 = 25 - 9 = 16$ in $|A'B'| = 4$.« -/
theorem slika_projekcija : (5 : ℝ) ^ 2 - (4 - 1) ^ 2 = 25 - 9 ∧ (25 : ℝ) - 9 = 16 ∧ √(16 : ℝ) = 4 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## 5. Simetrala daljice, razpolovišče -/

/-- Razlaga 5 in Povzetek: simetrala daljice AB (`AffineSubspace.perpBisector A B`) gre skozi razpolovišče, njena smer je
pravokotna na AB, in njene točke so natanko točke, enako oddaljene od A in B.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#simetrala-daljice
besedilo: »**Simetrala daljice** je premica, ki je pravokotna na daljico in gre skozi njeno razpolovišče. Vse njene točke so enako oddaljene od obeh krajišč.« -/
theorem simetrala_daljice (A B : P) :
    midpoint ℝ A B ∈ AffineSubspace.perpBisector A B ∧
      (AffineSubspace.perpBisector A B).direction = (ℝ ∙ (B -ᵥ A))ᗮ ∧
      ∀ X : P, X ∈ AffineSubspace.perpBisector A B ↔ dist X A = dist X B :=
  ⟨AffineSubspace.midpoint_mem_perpBisector A B, AffineSubspace.direction_perpBisector A B,
    fun _ => AffineSubspace.mem_perpBisector_iff_dist_eq⟩

/-- Razlaga 2: razpolovišče daljice AB je enako oddaljeno od obeh krajišč (|AM| = |MB| = |AB|/2).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#razpolovisce
besedilo: »**Razpolovišče** daljice je točka na njej, ki je enako oddaljena od obeh krajišč.« -/
theorem razpolovisce (A B : P) :
    dist A (midpoint ℝ A B) = dist (midpoint ℝ A B) B ∧ dist A (midpoint ℝ A B) = dist A B / 2 := by
  refine ⟨by rw [dist_left_midpoint, dist_midpoint_right], ?_⟩
  rw [dist_left_midpoint]; simp; ring

/-! ## 7. Stopinje, minute, sekunde (stopinje kot števila: x° y' = x + y/60) -/

/-- Kotna stopinja v radianih: polni kot je 360°. -/
noncomputable def st : ℝ := 2 * π / 360

/-- Kotna minuta: šestdesetina stopinje. -/
noncomputable def mi : ℝ := st / 60

/-- Kotna sekunda: šestdesetina minute. -/
noncomputable def se : ℝ := mi / 60

/-- Pomožna trditev: 180° = π, 1° = 60', 1' = 60'', 1° > 0.
pomozno – orodje: enačbe med enotami za nadaljnje račune -/
theorem enote : 180 * st = π ∧ st = 60 * mi ∧ mi = 60 * se ∧ 0 < st := by
  unfold se mi st; refine ⟨by ring, by ring, by ring, by positivity⟩

/-- Povzetek: 1° = 60' in 1' = 60'' (stopinja je 360-ti del polnega kota 2π); zato je x° = (60x)' in y' = (60y)''.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#enote-povzetek
besedilo: »Veljata $1^\circ = 60'$ in $1' = 60''$.« -/
theorem enote_povzetek : (st = 60 * mi ∧ mi = 60 * se) ∧ 360 * st = 2 * π ∧
    ∀ x : ℝ, x * st = (60 * x) * mi ∧ x * mi = (60 * x) * se := by
  obtain ⟨h1, h2, h3, -⟩ := enote; exact ⟨⟨h2, h3⟩, by linarith, fun x => ⟨by rw [h2]; ring, by rw [h3]; ring⟩⟩

/-- Ponovitev in Razlaga 7: 1° = 60', 1' = 60'', zato ima stopinja 3600 sekund.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#enote-ponovitev
besedilo: »$1^\circ = 60'$, $1' = 60''$« -/
theorem enote_ponovitev : st = 60 * mi ∧ mi = 60 * se ∧ st = 3600 * se := by
  obtain ⟨-, h2, h3, -⟩ := enote; exact ⟨h2, h3, by rw [h2, h3]; ring⟩

/-- Pogoste napake: ker ima stopinja 60 minut, je 42' = (42/60)° = 0,7°, torej 37°42' = 37,7° in ne 37,42°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#minute-napaka
besedilo: »Če zapišeš $37^\circ 42' = 37{,}42^\circ$, narediš napako, saj ima stopinja $60$ minut. Pravilno: $42' = \dfrac{42}{60}^\circ = 0{,}7^\circ$, torej $37^\circ 42' = 37{,}7^\circ$.« -/
theorem minute_napaka : 37 * st + 42 * mi ≠ 37.42 * st ∧ st = 60 * mi ∧ 42 * mi = (42 / 60) * st ∧
    (42 / 60) * st = 0.7 * st ∧ 37 * st + 42 * mi = 37.7 * st := by
  obtain ⟨-, h2, -, h0⟩ := enote; refine ⟨?_, h2, by linarith, by norm_num, by linarith⟩
  intro h; norm_num at h; linarith

/-- Ponovitev (pazi na): x° y' = (x + y/60)°, zato 37°42' = 37,7°; 42' ni 0,42°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#minute-pazi
besedilo: »Minute niso decimalke: $37^\circ 42' = 37{,}7^\circ$.« -/
theorem minute_pazi : (∀ x y : ℝ, x * st + y * mi = (x + y / 60) * st) ∧ 37 * st + 42 * mi = 37.7 * st ∧
    42 * mi ≠ 0.42 * st := by
  obtain ⟨-, h2, -, h0⟩ := enote; refine ⟨fun x y => by rw [h2]; ring, by linarith, ?_⟩
  intro h; norm_num at h; linarith

/-- Razlaga 7 in Pogoste napake: 37°42' = 37 + 42/60 = 37,7°, ker je 42 : 60 = 0,7, in ne 37,42°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#minute-niso-decimalke
besedilo: »kot $37^\circ 42'$ je $37^\circ$ in še $42$ minut, torej $37{,}7^\circ$ (ker je $42 : 60 = 0{,}7$), ne $37{,}42^\circ$« -/
theorem minute_niso_decimalke : (42 : ℝ) / 60 = 7 / 10 ∧ (37 : ℝ) + 42 / 60 = 377 / 10 ∧
    (37 : ℝ) + 42 / 60 ≠ 3742 / 100 := by norm_num

/-- Razlaga 7: 1 h 30 min = 1,5 h, ne 1,3 h.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#ura
besedilo: »Tako kot $1\,\text{h}\,30\,\text{min}$ ni $1{,}3\,\text{h}$« -/
theorem ura : (1 : ℝ) + 30 / 60 = 3 / 2 ∧ (1 : ℝ) + 30 / 60 ≠ 13 / 10 := by norm_num

/-- Razlaga 7: 48°35' + 27°40' = 75°75' = 76°15'.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#sestevanje-minut
besedilo: »$48^\circ 35' + 27^\circ 40' = 75^\circ 75' = 76^\circ 15'$« -/
theorem sestevanje_minut : ((48 : ℝ) + 35 / 60) + (27 + 40 / 60) = 75 + 75 / 60 ∧
    (75 : ℝ) + 75 / 60 = 76 + 15 / 60 := by norm_num

/-- Razlaga 7: 90° = 89°60' in 180° = 179°60' (izposoja stopinje).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#izposoja
besedilo: »Pri odštevanju si po potrebi »izposodimo« stopinjo: $90^\circ = 89^\circ 60'$.« -/
theorem izposoja : (90 : ℝ) = 89 + 60 / 60 ∧ (180 : ℝ) = 179 + 60 / 60 := by norm_num

/-! ## 8. Pari kotov (geometrijsko, radiani) -/

/-- Pomožno: v ℂ okoli 0 so 1, e^{iθ}, −1, −e^{iθ} štiri točke dveh premic, ki se sekata (∠ = π) s kotom θ.
pomozno – orodje: konkretne točke v ℂ za primer izpolnljivosti -/
theorem kompleksni_primer (θ : ℝ) (h0 : 0 < θ) (hπ : θ < π) :
    ∠ (1 : ℂ) 0 (-1) = π ∧ ∠ (Complex.exp (θ * Complex.I)) 0 (-Complex.exp (θ * Complex.I)) = π ∧
      ∠ (1 : ℂ) 0 (Complex.exp (θ * Complex.I)) = θ := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub, sub_zero]
  refine ⟨angle_self_neg_of_ne_zero one_ne_zero, angle_self_neg_of_ne_zero (Complex.exp_ne_zero _), ?_⟩
  rw [InnerProductGeometry.angle_comm, Complex.angle_exp_one, toIocMod_eq_self _ |>.mpr ⟨by linarith, by linarith⟩, abs_of_pos h0]

/-- Točka na enotski krožnici v ℂ pri kotu x°. -/
noncomputable def naKrogu (x : ℝ) : ℂ := Complex.exp ((x * st : ℝ) * Complex.I)

/-- Pomožna trditev: točke 1, naKrogu x, −1, −naKrogu x so na dveh premicah skozi 0 s kotom x° (0 < x < 180).
pomozno – orodje: konkretne točke za izpolnljivost -/
theorem kot_na_krogu (x : ℝ) (h0 : 0 < x) (h1 : x < 180) :
    ∠ (1 : ℂ) 0 (-1) = π ∧ ∠ (naKrogu x) 0 (-naKrogu x) = π ∧ ∠ (1 : ℂ) 0 (naKrogu x) = x * st := by
  obtain ⟨e1, -, -, e0⟩ := enote; exact kompleksni_primer (x * st) (by positivity) (by nlinarith)

/-- Pomožna trditev: `kot_na_krogu` za 50°.
pomozno – priča izpolnljivosti -/
theorem k50 : ∠ (1 : ℂ) 0 (-1) = π ∧ ∠ (naKrogu 50) 0 (-naKrogu 50) = π ∧ ∠ (1 : ℂ) 0 (naKrogu 50) = 50 * st :=
  kot_na_krogu 50 (by norm_num) (by norm_num)

/-- Pomožna trditev: `kot_na_krogu` za 54°.
pomozno – priča izpolnljivosti -/
theorem k54 : ∠ (1 : ℂ) 0 (-1) = π ∧ ∠ (naKrogu 54) 0 (-naKrogu 54) = π ∧ ∠ (1 : ℂ) 0 (naKrogu 54) = 54 * st :=
  kot_na_krogu 54 (by norm_num) (by norm_num)

/-- Pomožna trditev: `kot_na_krogu` za 110°.
pomozno – priča izpolnljivosti -/
theorem k110 : ∠ (1 : ℂ) 0 (-1) = π ∧ ∠ (naKrogu 110) 0 (-naKrogu 110) = π ∧ ∠ (1 : ℂ) 0 (naKrogu 110) = 110 * st :=
  kot_na_krogu 110 (by norm_num) (by norm_num)

/-- Razlaga 8 (sokota): če je ∠AVC iztegnjeni kot (V leži med A in C), je ∠BVA + ∠BVC = π (180°).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#sokota
besedilo: »**Sokota** (sosednja kota na premici) imata skupen krak, druga dva kraka pa tvorita premico. Njuna vsota je $180^\circ$.« -/
theorem sokota {A B C V : P} (h : ∠ A V C = π) : ∠ B V A + ∠ B V C = π :=
  EuclideanGeometry.angle_add_angle_eq_pi_of_angle_eq_pi B h

example := sokota (B := Complex.I) ((kompleksni_primer (π / 2) (by positivity) (by linarith [pi_pos])).1)

/-- Razlaga 8, Ustno vprašanje 2, Bolj natančno (sovršna kota): ob presečišču V premic AC in BD (∠AVC = ∠BVD = π)
sta sovršna kota enaka: ∠AVB = ∠CVD.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#sovrsna
besedilo: »**Sovršna kota** nastaneta ob presečišču dveh premic in ležita nasproti. Sta *enaka*.« -/
theorem sovrsna {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) : ∠ A V B = ∠ C V D :=
  EuclideanGeometry.angle_eq_angle_of_angle_eq_pi_of_angle_eq_pi hAC hBD

/-- Razlaga 8, Primer 1 in Ustno vprašanje 2 v enem: premici AC in BD se sekata v V; če je ∠AVB = α, sta dva
kota enaka α (∠AVB, ∠CVD), druga dva pa π − α (∠BVC, ∠DVA).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#stirje-koti
besedilo: »Če se dve premici sekata in je en kot $\alpha$, sta dva kota enaka $\alpha$, druga dva pa $180^\circ - \alpha$.« -/
theorem stirje_koti {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) :
    ∠ C V D = ∠ A V B ∧ ∠ B V C = π - ∠ A V B ∧ ∠ D V A = π - ∠ A V B := by
  have h1 := sovrsna hAC hBD
  have h2 := sokota (B := B) hAC
  have hCA : ∠ C V A = π := by rw [EuclideanGeometry.angle_comm]; exact hAC
  have h3 := sovrsna hBD hCA
  refine ⟨h1.symm, ?_, ?_⟩
  · rw [EuclideanGeometry.angle_comm B V A] at h2; linarith
  · rw [EuclideanGeometry.angle_comm B V A] at h2; rw [EuclideanGeometry.angle_comm D V A]
    linarith [EuclideanGeometry.angle_comm A V D]

example := sovrsna k54.1 k54.2.1
example := stirje_koti k54.1 k54.2.1

/-- Povzetek (sokota): kraka VA in VC tvorita premico (∠AVC = 180°), zato je α + β = 180° za vsak skupni krak VB.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#sokota-povzetek
besedilo: »**Sokota:** $\alpha + \beta = 180^\circ$.« -/
theorem sokota_povzetek {A B C V : P} (h : ∠ A V C = 180 * st) : ∠ A V B + ∠ B V C = 180 * st := by
  rw [enote.1] at h ⊢; rw [EuclideanGeometry.angle_comm A V B]; exact sokota h

example := sokota_povzetek (B := naKrogu 54) (k54.1.trans enote.1.symm)

/-- Ponovitev: ob presečišču V premic AC in BD sta sovršna kota enaka, sokota imata vsoto 180°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#sovrsna-sokota-ponovitev
besedilo: »sovršna kota sta enaka; sokota: $\alpha + \beta = 180^\circ$« -/
theorem sovrsna_sokota {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) :
    (∠ A V B = ∠ C V D ∧ ∠ B V C = ∠ D V A) ∧ ∠ A V B + ∠ B V C = 180 * st := by
  obtain ⟨h1, h2, h3⟩ := stirje_koti hAC hBD
  rw [enote.1]; exact ⟨⟨h1.symm, h2.trans h3.symm⟩, by rw [h2]; ring⟩

example := sovrsna_sokota k54.1 k54.2.1

/-- Razlaga 8, Povzetek in Ponovitev (komplementarna kota): krak VB, ki leži znotraj pravega kota AVC (B med A in C),
ga razdeli na kota α in β z vsoto 90°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#komplementarna
besedilo: »$\alpha + \beta = 90^\circ$« -/
theorem komplementarna {A B C V : P} (h : ∠ A V C = 90 * st) (hB : Sbtw ℝ A B C) :
    ∠ A V B + ∠ B V C = 90 * st := by
  rw [EuclideanGeometry.angle_add_angle_eq_of_sbtw hB, h]

/-- Pomožna trditev: ∠(1, 0, i) = 90° v ℂ.
pomozno – orodje: konkretni pravi kot -/
theorem pravi_kot_i : ∠ (1 : ℂ) 0 Complex.I = 90 * st := by
  rw [show 90 * st = π / 2 by linarith [enote.1], EuclideanGeometry.angle,
    ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [Complex.inner]

example := komplementarna pravi_kot_i (sbtw_midpoint_of_ne ℝ (x := (1 : ℂ)) (y := Complex.I)
  (fun h => by simpa using congrArg Complex.re h))

/-- Primer 1 (formula): sovršni kot je enak, sokot je β = 180° − α.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer1-formula
besedilo: »Sovršna kota sta enaka. Sokota imata vsoto $180^\circ$: $\beta = 180^\circ - \alpha$.« -/
theorem primer1_formula {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) :
    ∠ C V D = ∠ A V B ∧ ∠ A V B + ∠ B V C = 180 * st ∧ ∠ B V C = 180 * st - ∠ A V B := by
  obtain ⟨h1, h2, -⟩ := stirje_koti hAC hBD; rw [enote.1]; exact ⟨h1, by rw [h2]; ring, h2⟩

example := primer1_formula k54.1 k54.2.1

/-- Primer 1, 1. korak: sovršni kot kota α = 54° je γ = α = 54°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer1-korak1
besedilo: »Sovršni kot kota $\alpha$ je enak: $\gamma = \alpha = 54^\circ$.« -/
theorem primer1_korak1 {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) (hα : ∠ A V B = 54 * st) :
    ∠ C V D = ∠ A V B ∧ ∠ C V D = 54 * st :=
  ⟨(stirje_koti hAC hBD).1, (stirje_koti hAC hBD).1.trans hα⟩

/-- Primer 1, 2. korak: sokot kota α = 54° je β = 180° − 54° = 126°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer1-korak2
besedilo: »Sokot kota $\alpha$: $\beta = 180^\circ - 54^\circ = 126^\circ$.« -/
theorem primer1_korak2 {A B C V : P} (hAC : ∠ A V C = π) (hα : ∠ A V B = 54 * st) :
    ∠ B V C = 180 * st - 54 * st ∧ 180 * st - 54 * st = 126 * st := by
  have h := sokota (B := B) hAC; rw [EuclideanGeometry.angle_comm B V A, hα] at h
  exact ⟨by linarith [enote.1], by ring⟩

/-- Primer 1, 3. korak: četrti kot je sovršen kotu β, zato δ = β = 126°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer1-korak3
besedilo: »Četrti kot je sovršen kotu $\beta$: $\delta = \beta = 126^\circ$.« -/
theorem primer1_korak3 {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) (hα : ∠ A V B = 54 * st) :
    ∠ D V A = ∠ B V C ∧ ∠ D V A = 126 * st := by
  have h := (sovrsna_sokota hAC hBD).1.2; have h2 := primer1_korak2 hAC hα
  exact ⟨h.symm, by rw [← h, h2.1, h2.2]⟩

/-- Primer 1, 4. korak: vsi štirje koti okoli presečišča skupaj merijo 54° + 126° + 54° + 126° = 360°, polni kot (2π).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer1-korak4
besedilo: »Preizkus: $54^\circ + 126^\circ + 54^\circ + 126^\circ = 360^\circ$, kar je polni kot okoli točke.« -/
theorem primer1_korak4 {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) (hα : ∠ A V B = 54 * st) :
    ∠ A V B + ∠ B V C + ∠ C V D + ∠ D V A = 54 * st + 126 * st + 54 * st + 126 * st ∧
      54 * st + 126 * st + 54 * st + 126 * st = 360 * st ∧ 360 * st = 2 * π := by
  have h2 := primer1_korak2 hAC hα
  rw [(primer1_korak1 hAC hBD hα).2, (primer1_korak3 hAC hBD hα).2, h2.1, h2.2, hα]
  exact ⟨rfl, by ring, by linarith [enote.1]⟩

example := primer1_korak1 k54.1 k54.2.1 k54.2.2
example := primer1_korak2 k54.1 k54.2.2
example := primer1_korak3 k54.1 k54.2.1 k54.2.2
example := primer1_korak4 k54.1 k54.2.1 k54.2.2

/-- Primer 1 (geometrijsko): premici AC in BD se sekata v V, ∠AVB = 54°. Potem je sovršni kot ∠CVD = 54°, sokot
∠BVC = 180° − 54° = 126°, četrti kot ∠DVA = 126° in vsota vseh štirih je 360°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer1
besedilo: »Odgovor: ostali trije kosi imajo pri konici kote $54^\circ$, $126^\circ$ in $126^\circ$.« -/
theorem primer1 {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) (hα : ∠ A V B = 54 * π / 180) :
    ∠ C V D = 54 * π / 180 ∧ ∠ B V C = 126 * π / 180 ∧ ∠ D V A = 126 * π / 180 ∧
      ∠ A V B + ∠ B V C + ∠ C V D + ∠ D V A = 360 * π / 180 := by
  obtain ⟨h1, h2, h3⟩ := stirje_koti hAC hBD
  rw [hα] at h1 h2 h3
  refine ⟨h1, ?_, ?_, ?_⟩
  · rw [h2]; ring
  · rw [h3]; ring
  · rw [hα, h1, h2, h3]; ring

example :=
  have h := kompleksni_primer (54 * π / 180) (by positivity) (by linarith [pi_pos])
  primer1 h.1 h.2.1 h.2.2

/-- Primer 1 v stopinjah: γ = α = 54°, β = 180° − 54° = 126°, δ = β = 126°, preizkus 54 + 126 + 54 + 126 = 360.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer1-stopinje
besedilo: »$\beta = 180^\circ - 54^\circ = 126^\circ$. 3. Četrti kot je sovršen kotu $\beta$: $\delta = \beta = 126^\circ$. 4. Preizkus: $54^\circ + 126^\circ + 54^\circ + 126^\circ = 360^\circ$« -/
theorem primer1_stopinje : (180 : ℝ) - 54 = 126 ∧ (54 : ℝ) + 126 + 54 + 126 = 360 := by norm_num

/-- Primer 2 (formula): kot β dopolni α do 90° natanko pri β = 90° − α, γ je sokot natanko pri γ = 180° − α; 1° = 60'.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer2-formula
besedilo: »$\beta = 90^\circ - \alpha$ in $\gamma = 180^\circ - \alpha$, pri čemer $1^\circ = 60'$.« -/
theorem primer2_formula (α β γ : ℝ) : (α + β = 90 * st ↔ β = 90 * st - α) ∧
    (α + γ = 180 * st ↔ γ = 180 * st - α) ∧ st = 60 * mi :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, enote.2.1⟩

/-- Primer 2, 1. korak: pravi kot (π/2) je 90° = 89°60'.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer2-korak1
besedilo: »Pravi kot zapišemo v minutah: $90^\circ = 89^\circ 60'$.« -/
theorem primer2_korak1 : π / 2 = 90 * st ∧ 90 * st = 89 * st + 60 * mi := by
  obtain ⟨h1, h2, -, -⟩ := enote; exact ⟨by linarith, by linarith⟩

/-- Primer 2, 2. korak: komplementarni kot kota 37°42' je natanko β = 89°60' − 37°42' = 52°18'.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer2-korak2
besedilo: »$\beta = 89^\circ 60' - 37^\circ 42' = 52^\circ 18'$.« -/
theorem primer2_korak2 (β : ℝ) :
    ((37 * st + 42 * mi) + β = 90 * st ↔ β = (89 * st + 60 * mi) - (37 * st + 42 * mi)) ∧
      (89 * st + 60 * mi) - (37 * st + 42 * mi) = 52 * st + 18 * mi := by
  have h2 := enote.2.1; exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, by ring⟩

/-- Primer 2, 3. korak: iztegnjeni kot (π) je 180° = 179°60'.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer2-korak3
besedilo: »Iztegnjeni kot: $180^\circ = 179^\circ 60'$.« -/
theorem primer2_korak3 : π = 180 * st ∧ 180 * st = 179 * st + 60 * mi := by
  obtain ⟨h1, h2, -, -⟩ := enote; exact ⟨by linarith, by linarith⟩

/-- Primer 2, 4. korak: sokot kota 37°42' je natanko γ = 179°60' − 37°42' = 142°18'.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer2-korak4
besedilo: »$\gamma = 179^\circ 60' - 37^\circ 42' = 142^\circ 18'$.« -/
theorem primer2_korak4 (γ : ℝ) :
    ((37 * st + 42 * mi) + γ = 180 * st ↔ γ = (179 * st + 60 * mi) - (37 * st + 42 * mi)) ∧
      (179 * st + 60 * mi) - (37 * st + 42 * mi) = 142 * st + 18 * mi := by
  have h2 := enote.2.1; exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, by ring⟩

/-- Primer 2, 5. korak: preizkus 37°42' + 52°18' = 89°60' = 90° in 37°42' + 142°18' = 179°60' = 180°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer2-korak5
besedilo: »Preizkus: $37^\circ 42' + 52^\circ 18' = 89^\circ 60' = 90^\circ$ in $37^\circ 42' + 142^\circ 18' = 179^\circ 60' = 180^\circ$.« -/
theorem primer2_korak5 : (37 * st + 42 * mi) + (52 * st + 18 * mi) = 89 * st + 60 * mi ∧
    89 * st + 60 * mi = 90 * st ∧ (37 * st + 42 * mi) + (142 * st + 18 * mi) = 179 * st + 60 * mi ∧
    179 * st + 60 * mi = 180 * st := by
  have h2 := enote.2.1; exact ⟨by ring, by linarith, by ring, by linarith⟩

/-- Primer 2: α = 37°42'; komplementarni kot β = 89°60' − 37°42' = 52°18', sokot γ = 179°60' − 37°42' = 142°18',
preizkus 37°42' + 52°18' = 89°60' = 90° in 37°42' + 142°18' = 179°60' = 180°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer2
besedilo: »Odgovor: komplementarni kot meri $52^\circ 18'$, sokot pa $142^\circ 18'$.« -/
theorem primer2 :
    (90 : ℝ) - (37 + 42 / 60) = (89 + 60 / 60) - (37 + 42 / 60) ∧
    (89 + 60 / 60 : ℝ) - (37 + 42 / 60) = 52 + 18 / 60 ∧
    (180 : ℝ) - (37 + 42 / 60) = (179 + 60 / 60) - (37 + 42 / 60) ∧
    (179 + 60 / 60 : ℝ) - (37 + 42 / 60) = 142 + 18 / 60 ∧
    (37 + 42 / 60 : ℝ) + (52 + 18 / 60) = 89 + 60 / 60 ∧ (89 + 60 / 60 : ℝ) = 90 ∧
    (37 + 42 / 60 : ℝ) + (142 + 18 / 60) = 179 + 60 / 60 ∧ (179 + 60 / 60 : ℝ) = 180 := by
  norm_num

/-! ## 9. Koti ob prečnici vzporednic -/

/-- Razlaga 9 in Povzetek (istoležna kota): p ∋ P, A in q ∋ Q, B vzporedni (B − Q = r(A − P), r > 0), prečnica
skozi P in Q, X na prečnici onkraj P (X − P = s(P − Q), s > 0). Potem je istoležni kot ∠XPA = ∠PQB.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#istolezna
besedilo: »**istoležna**: na isti strani prečnice, oba nad ali oba pod svojo premico; pri $p \parallel q$ sta enaka« -/
theorem istolezna {A B P₀ Q X : P} {r s : ℝ} (hr : 0 < r) (hs : 0 < s) (hB : B -ᵥ Q = r • (A -ᵥ P₀))
    (hX : X -ᵥ P₀ = s • (P₀ -ᵥ Q)) : ∠ X P₀ A = ∠ P₀ Q B := by
  simp only [EuclideanGeometry.angle, hB, hX]
  rw [angle_smul_left_of_pos _ _ hs, angle_smul_right_of_pos _ _ hr]

example := istolezna (A := (1 : ℂ)) (P₀ := 0) (Q := -Complex.I) (B := 1 - Complex.I) (X := Complex.I) (r := 1)
  (s := 1) one_pos one_pos (by simp) (by simp)

/-- Razlaga 9 (izmenična kota): pri istih vzporednicah je B' na q na drugi strani prečnice
(B' − Q = −r(A − P), r > 0); izmenična kota med vzporednicama sta enaka: ∠APQ = ∠B'QP.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#izmenicna
besedilo: »**izmenična**: oba med vzporednicama (ali oba zunaj), na nasprotnih straneh prečnice; pri $p \parallel q$ sta enaka« -/
theorem izmenicna {A B' P₀ Q : P} {r : ℝ} (hr : 0 < r) (hB : B' -ᵥ Q = -(r • (A -ᵥ P₀))) :
    ∠ A P₀ Q = ∠ B' Q P₀ := by
  simp only [EuclideanGeometry.angle, hB]
  rw [← neg_vsub_eq_vsub_rev Q P₀, angle_neg_neg, angle_smul_left_of_pos _ _ hr]

example := izmenicna (A := (1 : ℂ)) (P₀ := 0) (Q := -Complex.I) (B' := -1 - Complex.I) (r := 1) one_pos (by simp)

/-- Razlaga 9 in Povzetek (notranja kota na isti strani prečnice): ∠APQ + ∠BQP = π (180°).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#notranja
besedilo: »**notranja na isti strani prečnice**: med vzporednicama, na isti strani prečnice; pri $p \parallel q$ je njuna vsota $180^\circ$« -/
theorem notranja {A B P₀ Q : P} {r : ℝ} (hr : 0 < r) (hB : B -ᵥ Q = r • (A -ᵥ P₀)) :
    ∠ A P₀ Q + ∠ B Q P₀ = π := by
  simp only [EuclideanGeometry.angle, hB]
  rw [← neg_vsub_eq_vsub_rev Q P₀, angle_smul_left_of_pos _ _ hr, angle_neg_right]
  ring

example := notranja (A := (1 : ℂ)) (P₀ := 0) (Q := -Complex.I) (B := 1 - Complex.I) (r := 1) one_pos (by simp)

/-- Razlaga 9: pri t ⊥ p so vsi koti pravi: če je ∠APQ = π/2, je tudi notranji kot ∠BQP = π/2.
pomozno – lekcija trdi »pri t ⊥ p so vsi pravi«, izrek pa le, da je notranji kot pri q pravi -/
theorem pravokotna_precnica {A B P₀ Q : P} {r : ℝ} (hr : 0 < r) (hB : B -ᵥ Q = r • (A -ᵥ P₀))
    (h : ∠ A P₀ Q = π / 2) : ∠ B Q P₀ = π / 2 := by
  have := notranja hr hB; linarith
/-- Predpostavke trditve `pravokotna_precnica` se dajo izpolniti: P = 0, A = i, Q = 1, B = 1 + i v ℂ, r = 1. -/
example : (1 + Complex.I) -ᵥ (1 : ℂ) = (1 : ℝ) • (Complex.I -ᵥ (0 : ℂ)) ∧ ∠ Complex.I (0 : ℂ) 1 = π / 2 := by
  refine ⟨by simp, ?_⟩
  rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
  simp [Complex.inner]

/-- Pomožna trditev: za t > 0 in Im z > 0 je kot med pozitivnim krakom osi x in z enak arg z.
pomozno – orodje za obrat pravil o kotih ob prečnici -/
theorem kot_arg (t : ℝ) (ht : 0 < t) (z : ℂ) (hz : 0 < z.im) : InnerProductGeometry.angle (t : ℂ) z = z.arg := by
  have h0 : z ≠ 0 := by rintro rfl; simp at hz
  rw [show (t : ℂ) = t • (1 : ℂ) by simp, InnerProductGeometry.angle_smul_left_of_pos _ _ ht,
    Complex.angle_one_left h0, abs_of_nonneg (Complex.arg_nonneg_iff.mpr hz.le)]

/-- Pomožna trditev: premici skozi p, A in skozi q, B (p, q na osi x, A in B nad njo) sta vzporedni natanko tedaj,
ko sta argumenta A − p in B − q enaka.
pomozno – orodje za obrat pravil o kotih ob prečnici -/
theorem vzporedni_arg (p q : ℝ) (A B : ℂ) (hA : 0 < A.im) (hB : 0 < B.im) :
    line[ℝ, (p : ℂ), A] ∥ line[ℝ, (q : ℂ), B] ↔ (A - p).arg = (B - q).arg := by
  have hA' : 0 < (A - p).im := by simpa using hA
  have hB' : 0 < (B - q).im := by simpa using hB
  have hA0 : A - p ≠ 0 := by intro h; rw [h] at hA'; simp at hA'
  have hB0 : B - q ≠ 0 := by intro h; rw [h] at hB'; simp at hB'
  rw [AffineSubspace.affineSpan_pair_parallel_iff_vectorSpan_eq, vectorSpan_pair_rev, vectorSpan_pair_rev,
    vsub_eq_sub, vsub_eq_sub]
  constructor
  · intro h
    have hm : B - q ∈ ℝ ∙ (A - p) := by rw [h]; exact Submodule.mem_span_singleton_self _
    obtain ⟨r, hr⟩ := Submodule.mem_span_singleton.mp hm; have hi := congrArg Complex.im hr
    rw [Complex.smul_im, smul_eq_mul] at hi
    have hr0 : 0 < r := by
      by_contra hn; nlinarith [mul_nonneg (neg_nonneg.mpr (not_lt.mp hn)) hA'.le]
    rw [← hr, Complex.real_smul, Complex.arg_real_mul _ hr0]
  · intro h
    rw [Complex.arg_eq_arg_iff hA0 hB0] at h
    have hu : IsUnit (‖B - q‖ / ‖A - p‖ : ℝ) :=
      (div_ne_zero (norm_ne_zero_iff.mpr hB0) (norm_ne_zero_iff.mpr hA0)).isUnit
    rw [← Submodule.span_singleton_smul_eq hu (A - p), Complex.real_smul]
    push_cast; rw [h]

/-- Razlaga 9 (obrat pravil, z vzporednostjo premic): prečnica t je os x, seka premici p = PA in q = QB v točkah
P = p in Q = q (q < p), X = x je na prečnici onkraj P, A in B sta nad prečnico, B' je na premici q pod njo. Premici sta
vzporedni natanko tedaj, ko sta istoležna kota enaka, natanko tedaj, ko sta izmenična kota enaka, in natanko tedaj, ko
imata notranja kota na isti strani vsoto 180°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#obrat
besedilo: »Velja tudi **obrat**: če sta istoležna ali izmenična kota enaka (ali kota na isti strani prečnice suplementarna), sta premici vzporedni.« -/
theorem obrat {p q x k : ℝ} {A B B' : ℂ} (hqp : q < p) (hpx : p < x) (hA : 0 < A.im) (hB : 0 < B.im) (hk : 0 < k)
    (hB' : B' - q = -(k • (B - q))) :
    (line[ℝ, (p : ℂ), A] ∥ line[ℝ, (q : ℂ), B] ↔ ∠ (x : ℂ) p A = ∠ (p : ℂ) q B) ∧
      (line[ℝ, (p : ℂ), A] ∥ line[ℝ, (q : ℂ), B] ↔ ∠ A p q = ∠ B' q p) ∧
      (line[ℝ, (p : ℂ), A] ∥ line[ℝ, (q : ℂ), B] ↔ ∠ A p q + ∠ B q p = 180 * st) := by
  have hA' : 0 < (A - p).im := by simpa using hA
  have h2 : 0 < (B - q).im := by simpa using hB
  have e1 : ∠ (x : ℂ) p A = (A - p).arg := by
    rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, ← Complex.ofReal_sub, kot_arg _ (by linarith) _ hA']
  have e2 : ∠ (p : ℂ) q B = (B - q).arg := by
    rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, ← Complex.ofReal_sub, kot_arg _ (by linarith) _ h2]
  have e3 : ∠ A p q = π - (A - p).arg := by
    rw [EuclideanGeometry.angle_comm, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub,
      show (q : ℂ) - p = -((p - q : ℝ) : ℂ) by push_cast; ring, InnerProductGeometry.angle_neg_left,
      kot_arg _ (by linarith) _ hA']
  have e4 : ∠ B' q p = π - (B - q).arg := by
    rw [EuclideanGeometry.angle_comm, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, hB',
      InnerProductGeometry.angle_neg_right, InnerProductGeometry.angle_smul_right_of_pos _ _ hk,
      ← Complex.ofReal_sub, kot_arg _ (by linarith) _ h2]
  rw [vzporedni_arg p q A B hA hB, e1, e2, e3, e4, EuclideanGeometry.angle_comm B, e2, enote.1]
  exact ⟨Iff.rfl, ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

example := obrat (p := 1) (q := 0) (x := 2) (k := 1) (A := 1 + Complex.I) (B := Complex.I) (B' := -Complex.I)
  (by norm_num) (by norm_num) (by simp) (by simp) one_pos (by simp)

/-- Primer 3 (formula): p ∥ q (B − Q = r(A − P), r > 0), A' je na p na drugi strani prečnice (A' − P = −s(A − P), s > 0):
notranja kota na isti strani imata vsoto 180°, izmenična kota sta enaka.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer3-formula
besedilo: »Notranja kota na isti strani prečnice vzporednic: $\alpha + \beta = 180^\circ$. Izmenična kota vzporednic sta enaka.« -/
theorem primer3_formula {A A' B P₀ Q : P} {r s : ℝ} (hr : 0 < r) (hs : 0 < s) (hB : B -ᵥ Q = r • (A -ᵥ P₀))
    (hA' : A' -ᵥ P₀ = -(s • (A -ᵥ P₀))) :
    ∠ A P₀ Q + ∠ B Q P₀ = 180 * st ∧ ∠ A' P₀ Q = ∠ B Q P₀ := by
  have h1 := notranja hr hB; refine ⟨h1.trans enote.1.symm, ?_⟩
  have h2 : ∠ A' P₀ Q = π - ∠ A P₀ Q := by
    simp only [EuclideanGeometry.angle, hA']
    rw [InnerProductGeometry.angle_neg_left, InnerProductGeometry.angle_smul_left_of_pos _ _ hs]
  rw [h2]; linarith

example := primer3_formula (A := (1 : ℂ)) (P₀ := 0) (Q := -Complex.I) (B := 1 - Complex.I) (A' := -1) (r := 1)
  (s := 1) one_pos one_pos (by simp) (by simp)

/-- Podatki Primera 3: p ∥ q, prečnica PQ; α = ∠APQ pri p in β = ∠BQP pri q sta notranja kota na isti strani,
A' je na p na drugi strani prečnice (γ = ∠A'PQ je izmenični kot kota β), α je za 40° večji od β. -/
def Primer3 (A A' B P₀ Q : P) : Prop :=
  (∃ r : ℝ, 0 < r ∧ B -ᵥ Q = r • (A -ᵥ P₀)) ∧ (∃ s : ℝ, 0 < s ∧ A' -ᵥ P₀ = -(s • (A -ᵥ P₀))) ∧
    ∠ A P₀ Q = ∠ B Q P₀ + 40 * st

/-- Pomožna trditev: podatke `Primer3` (notranja kota z razliko 40°) izpolnijo P = 0, A = 1, A' = −1, Q na krožnici pri 110°, B = Q + 1.
pomozno – priča izpolnljivosti -/
theorem primer3_obstaja : Primer3 (1 : ℂ) (-1) (naKrogu 110 + 1) 0 (naKrogu 110) := by
  refine ⟨⟨1, one_pos, by simp⟩, ⟨1, one_pos, by simp⟩, ?_⟩
  have h := notranja (A := (1 : ℂ)) (P₀ := 0) (Q := naKrogu 110) (B := naKrogu 110 + 1) one_pos (by simp)
  have h2 := k110.2.2; linarith [enote.1]

/-- Primer 3, 1. korak: iz vzporednosti sledi α + β = 180°, iz besedila α − β = 40°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer3-korak1
besedilo: »Iz vzporednosti sledi $\alpha + \beta = 180^\circ$. Iz besedila je $\alpha - \beta = 40^\circ$. To je sistem dveh linearnih enačb.« -/
theorem primer3_korak1 {A A' B P₀ Q : P} (h : Primer3 A A' B P₀ Q) :
    ∠ A P₀ Q + ∠ B Q P₀ = 180 * st ∧ ∠ A P₀ Q - ∠ B Q P₀ = 40 * st := by
  obtain ⟨⟨r, hr, hB⟩, -, h40⟩ := h; exact ⟨(notranja hr hB).trans enote.1.symm, by linarith⟩

/-- Primer 3, 2. korak: seštejemo, 2α = 220°, torej α = 110°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer3-korak2
besedilo: »Enačbi seštejemo: $2\alpha = 220^\circ$, torej $\alpha = 110^\circ$.« -/
theorem primer3_korak2 {A A' B P₀ Q : P} (h : Primer3 A A' B P₀ Q) :
    2 * ∠ A P₀ Q = 220 * st ∧ ∠ A P₀ Q = 110 * st := by
  obtain ⟨h1, h2⟩ := primer3_korak1 h; exact ⟨by linarith, by linarith⟩

/-- Primer 3, 3. korak: β = 180° − 110° = 70°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer3-korak3
besedilo: »$\beta = 180^\circ - 110^\circ = 70^\circ$.« -/
theorem primer3_korak3 {A A' B P₀ Q : P} (h : Primer3 A A' B P₀ Q) :
    ∠ B Q P₀ = 180 * st - 110 * st ∧ 180 * st - 110 * st = 70 * st := by
  have h1 := (primer3_korak1 h).1; rw [(primer3_korak2 h).2] at h1; exact ⟨by linarith, by ring⟩

/-- Primer 3, 4. korak: izmenična kota sta enaka, zato γ = β = 70°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer3-korak4
besedilo: »Izmenična kota sta enaka, zato je $\gamma = \beta = 70^\circ$.« -/
theorem primer3_korak4 {A A' B P₀ Q : P} (h : Primer3 A A' B P₀ Q) :
    ∠ A' P₀ Q = ∠ B Q P₀ ∧ ∠ A' P₀ Q = 70 * st := by
  obtain ⟨h1, h2⟩ := primer3_korak3 h; obtain ⟨⟨r, hr, hB⟩, ⟨s, hs, hA'⟩, -⟩ := h
  have h3 := (primer3_formula hr hs hB hA').2; exact ⟨h3, by rw [h3, h1, h2]⟩

/-- Primer 3, odgovor: α = 110°, β = 70°, γ = 70°; ob rezu t so pri P (med p in t) sami koti 70° in 110°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer3-odgovor
besedilo: »Odgovor: $\alpha = 110^\circ$, $\beta = 70^\circ$ in $\gamma = 70^\circ$. Kosi ob rezu $t$ imajo kota $70^\circ$ in $110^\circ$.« -/
theorem primer3_odgovor {A A' B P₀ Q X : P} (h : Primer3 A A' B P₀ Q) (hX : ∠ Q P₀ X = π) :
    (∠ A P₀ Q = 110 * st ∧ ∠ B Q P₀ = 70 * st ∧ ∠ A' P₀ Q = 70 * st) ∧
      ∠ X P₀ A = 70 * st ∧ ∠ X P₀ A' = 110 * st := by
  have h1 := (primer3_korak2 h).2; have h2 := (primer3_korak4 h).2; have h4 := sokota (B := A) hX
  have h5 := sokota (B := A') hX; rw [EuclideanGeometry.angle_comm X P₀ A, EuclideanGeometry.angle_comm X P₀ A']
  have h180 := enote.1
  exact ⟨⟨h1, by rw [(primer3_korak3 h).1, (primer3_korak3 h).2], h2⟩, by linarith, by linarith⟩

example := primer3_korak1 primer3_obstaja
example := primer3_korak2 primer3_obstaja
example := primer3_korak3 primer3_obstaja
example := primer3_korak4 primer3_obstaja
example := primer3_odgovor primer3_obstaja k110.2.1

/-- Primer 3: α + β = 180° (notranja kota) in α − β = 40° natanko tedaj, ko α = 110°, β = 70°; po korakih:
seštejemo, 2α = 220°, α = 110°, β = 180° − 110° = 70°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer3
besedilo: »Enačbi seštejemo: $2\alpha = 220^\circ$, torej $\alpha = 110^\circ$. 3. $\beta = 180^\circ - 110^\circ = 70^\circ$.« -/
theorem primer3 (α β : ℝ) : (α + β = 180 ∧ α - β = 40) ↔ (α = 110 ∧ β = 70) := by
  constructor
  · rintro ⟨h1, h2⟩
    have h3 : 2 * α = 220 := by linarith
    have hα : α = 110 := by linarith
    have hβ : β = 180 - 110 := by linarith
    exact ⟨hα, by rw [hβ]; norm_num⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Primer 3, korak 4 in preizkus: γ = β = 70° (izmenična), 110 + 70 = 180, 110 − 70 = 40.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer3-preizkus
besedilo: »Preizkus: $110^\circ + 70^\circ = 180^\circ$ in $110^\circ - 70^\circ = 40^\circ$.« -/
theorem primer3_preizkus : (110 : ℝ) + 70 = 180 ∧ (110 : ℝ) - 70 = 40 := by norm_num

/-- Primer 4 (formula): A' in A sta na žici p na različnih straneh noža (∠A'PA = 180°), X je na nožu, kot 3x = ∠XPA je
trikratnik sokota x = ∠XPA'; na drugi žici q ∥ p je istoležni kot ∠PQB = ∠XPA.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer4-formula
besedilo: »Sokota: $x + 3x = 180^\circ$. Istoležna kota ob vzporednicah sta enaka.« -/
theorem primer4_formula {A A' B P₀ Q X : P} {r s : ℝ} (hp : ∠ A' P₀ A = π) (h3 : ∠ X P₀ A = 3 * ∠ X P₀ A')
    (hr : 0 < r) (hs : 0 < s) (hB : B -ᵥ Q = r • (A -ᵥ P₀)) (hX : X -ᵥ P₀ = s • (P₀ -ᵥ Q)) :
    ∠ X P₀ A' + 3 * ∠ X P₀ A' = 180 * st ∧ ∠ X P₀ A = ∠ P₀ Q B := by
  have h := sokota (B := X) hp; exact ⟨by rw [← h3, h, enote.1], istolezna hr hs hB hX⟩

/-- Pomožna trditev: sokota x in 3x imata točke P = 0, A = 1, A' = −1, X na krožnici pri 135°, Q = −X, B = Q + 1.
pomozno – priča izpolnljivosti -/
theorem primer4_obstaja : ∠ (-1 : ℂ) 0 1 = π ∧ ∠ (naKrogu 135) 0 1 = 3 * ∠ (naKrogu 135) 0 (-1) := by
  have h := kot_na_krogu 135 (by norm_num) (by norm_num); have h2 := sokota (B := naKrogu 135) h.1
  have h3 := h.2.2; rw [EuclideanGeometry.angle_comm] at h3
  refine ⟨by rw [EuclideanGeometry.angle_comm]; exact h.1, by linarith [enote.1]⟩

example := primer4_formula (Q := -naKrogu 135) (B := -naKrogu 135 + 1) primer4_obstaja.1 primer4_obstaja.2 one_pos
  one_pos (by simp) (by simp)

/-- Primer 4, 1. korak: sokota merita skupaj 180°, zato x + 3x = 180°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer4-korak1
besedilo: »Sokota skupaj merita $180^\circ$, zato velja enačba $x + 3x = 180^\circ$.« -/
theorem primer4_korak1 {A A' P₀ X : P} (hp : ∠ A' P₀ A = π) (h3 : ∠ X P₀ A = 3 * ∠ X P₀ A') :
    ∠ X P₀ A' + ∠ X P₀ A = 180 * st ∧ ∠ X P₀ A' + 3 * ∠ X P₀ A' = 180 * st := by
  have h := sokota (B := X) hp; exact ⟨h.trans enote.1.symm, by rw [← h3, h, enote.1]⟩

example := primer4_korak1 primer4_obstaja.1 primer4_obstaja.2

/-- Primer 4, 2. korak: enačba x + 3x = 180° je enakovredna 4x = 180° (in ta x = 45°).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer4-korak2
besedilo: »Člene združimo: $4x = 180^\circ$.« -/
theorem primer4_korak2 (x : ℝ) : (x + 3 * x = 180 * st ↔ 4 * x = 180 * st) ∧ (4 * x = 180 * st ↔ x = 45 * st) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Primer 4 (premisli): sokota x in 3x: x + 3x = 180° ⇔ 4x = 180° ⇔ x = 45°; 3x = 135°, preizkus 45 + 135 = 180,
istoležni kot je 135°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer4
besedilo: »$x = 180^\circ : 4 = 45^\circ$« -/
theorem primer4 (x : ℝ) : x + 3 * x = 180 ↔ x = 45 := by
  constructor
  · intro h
    have h4 : 4 * x = 180 := by linarith
    linarith
  · rintro rfl; norm_num

/-- Primer 4, vrednosti: 3·45 = 135 in 45 + 135 = 180.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer4-vrednosti
besedilo: »$3x = 135^\circ$. Preizkus: $45^\circ + 135^\circ = 180^\circ$.« -/
theorem primer4_vrednosti : (3 : ℝ) * 45 = 135 ∧ (45 : ℝ) + 135 = 180 := by norm_num

/-- Primer 5, 2. korak: tla so os x, vrhova drogov A = (a, 3) in B = (b, 8). Vodoravnica skozi A seka drog BB' (abscisa
b, višina od 0 do 8) natanko v točki C = (b, 3), kateta BC meri 8 − 3 = 5.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer5-kateta
besedilo: »Vzporednica s tlemi skozi $A$ odreže na višjem drogu kateto $8\,\text{m} - 3\,\text{m} = 5\,\text{m}$.« -/
theorem primer5_kateta (a b : ℝ) (C : ℂ) :
    ((C.im = (⟨a, 3⟩ : ℂ).im ∧ C.re = (⟨b, 8⟩ : ℂ).re ∧ C.im ∈ Set.Icc (0 : ℝ) 8) ↔ C = ⟨b, 3⟩) ∧
      dist (⟨b, 8⟩ : ℂ) ⟨b, 3⟩ = 8 - 3 ∧ (8 : ℝ) - 3 = 5 := by
  refine ⟨⟨fun h => Complex.ext h.2.1 h.1, ?_⟩, ?_, by norm_num⟩
  · rintro rfl; norm_num
  · rw [Complex.dist_eq_re_im]; norm_num

/-- Primer 5: drogova 3 m in 8 m, žica 13 m: kateta 8 − 3 = 5, |A'B'|² = 13² − 5² = 169 − 25 = 144, |A'B'| = 12 m;
po formuli `projekcija_ista_stran` je to edina pozitivna rešitev.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#primer5
besedilo: »Pitagorov izrek: $|A'B'|^2 = 13^2 - 5^2 = 169 - 25 = 144$, zato $|A'B'| = 12\,\text{m}$.« -/
theorem primer5 (d : ℝ) (hd : 0 < d) (h : d ^ 2 = 13 ^ 2 - (8 - 3) ^ 2) : d = 12 := by
  have h1 : (13 : ℝ) ^ 2 - (8 - 3) ^ 2 = 13 ^ 2 - 5 ^ 2 := by norm_num
  have h2 : (13 : ℝ) ^ 2 - 5 ^ 2 = 169 - 25 := by norm_num
  have h3 : (169 : ℝ) - 25 = 144 := by norm_num
  rw [h1, h2, h3] at h
  nlinarith [sq_nonneg (d - 12), sq_nonneg (d + 12)]

example := primer5 12 (by norm_num) (by norm_num)

/-- Drugače: Na sliki: kot 1 = 65°, sokot 180° − 65° = 115°, notranja kota 2 in 5: 115 + 65 = 180.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#na-sliki
besedilo: »Kota $2$ in $5$ sta notranja na isti strani prečnice: $115^\circ + 65^\circ = 180^\circ$.« -/
theorem na_sliki : (180 : ℝ) - 65 = 115 ∧ (115 : ℝ) + 65 = 180 := by norm_num

/-- Iz vsakdanjega življenja (kuhinjska ura): ob štirih 4·30° = 120°, ob treh 3·30° = 90°, ob šestih 6·30° = 180°
(urna mesta so po 360°/12 = 30°).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#ura-kazalca
besedilo: »Ob štirih kazalca oklepata $4 \cdot 30^\circ = 120^\circ$« -/
theorem ura_kazalca : (360 : ℝ) / 12 = 30 ∧ (4 : ℝ) * 30 = 120 ∧ (3 : ℝ) * 30 = 90 ∧ (6 : ℝ) * 30 = 180 := by
  norm_num

/-! ## Za maturo -/

/-- Štirje koti po vrsti ob presečišču V premic AC in BD. -/
noncomputable def koti (A B C D V : P) : Fin 4 → ℝ := ![∠ A V B, ∠ B V C, ∠ C V D, ∠ D V A]

/-- Pomožna trditev: če imata dva različna kota ob presečišču vsoto 129°20', sta sovršna, meri vsak 64°40' in druga dva
115°20'.
pomozno – orodje za korake Naloge 1 -/
theorem naloga1_osnova {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) {i j : Fin 4} (hij : i ≠ j)
    (h : koti A B C D V i + koti A B C D V j = 129 * st + 20 * mi) :
    j = i + 2 ∧ koti A B C D V i = 64 * st + 40 * mi ∧ koti A B C D V j = 64 * st + 40 * mi ∧
      koti A B C D V (i + 1) = 115 * st + 20 * mi ∧ koti A B C D V (i + 3) = 115 * st + 20 * mi := by
  obtain ⟨h1, h2, h3⟩ := stirje_koti hAC hBD
  have hk : koti A B C D V = ![∠ A V B, π - ∠ A V B, ∠ A V B, π - ∠ A V B] := by unfold koti; rw [h1, h2, h3]
  rw [hk] at h ⊢; obtain ⟨e1, e2, -, e0⟩ := enote; generalize ∠ A V B = α at h ⊢
  fin_cases i <;> fin_cases j <;> simp at hij h ⊢ <;>
    first
    | (exfalso; linarith)
    | exact ⟨by linarith, by linarith⟩

/-- Naloga 1, 1. korak: vsota 129°20' ni 180°, zato izbrana kota nista sosednja (sosednja sta k in k + 1, vsota 180°),
ampak sovršna (k in k + 2) in enaka.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga1-sovrsna
besedilo: »Dana vsota $129^\circ 20'$ ni $180^\circ$, zato izbrana kota nista sosednja: sta sovršna in zato enaka.« -/
theorem naloga1_sovrsna {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) {i j : Fin 4} (hij : i ≠ j)
    (h : koti A B C D V i + koti A B C D V j = 129 * st + 20 * mi) :
    129 * st + 20 * mi ≠ 180 * st ∧ (∀ k, koti A B C D V k + koti A B C D V (k + 1) = 180 * st) ∧
      j ≠ i + 1 ∧ i ≠ j + 1 ∧ j = i + 2 ∧ koti A B C D V i = koti A B C D V j := by
  obtain ⟨h1, h2, h3, -, -⟩ := naloga1_osnova hAC hBD hij h; obtain ⟨e1, e2, -, e0⟩ := enote
  refine ⟨fun h => by linarith, ?_, ?_, ?_, h1, h2.trans h3.symm⟩
  · obtain ⟨g1, g2, g3⟩ := stirje_koti hAC hBD
    have hk : koti A B C D V = ![∠ A V B, π - ∠ A V B, ∠ A V B, π - ∠ A V B] := by unfold koti; rw [g1, g2, g3]
    intro k; rw [hk, e1]; fin_cases k <;> simp
  · rw [h1]; fin_cases i <;> decide
  · rw [h1]; fin_cases i <;> decide

/-- Naloga 1, 2. korak: vsak od izbranih kotov meri 129°20' : 2 = 128°80' : 2 = 64°40'.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga1-polovica
besedilo: »Vsak od njiju meri $129^\circ 20' : 2 = 128^\circ 80' : 2 = 64^\circ 40'$.« -/
theorem naloga1_polovica {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) {i j : Fin 4} (hij : i ≠ j)
    (h : koti A B C D V i + koti A B C D V j = 129 * st + 20 * mi) :
    (koti A B C D V i = (129 * st + 20 * mi) / 2 ∧ koti A B C D V j = (129 * st + 20 * mi) / 2) ∧
      (129 * st + 20 * mi) / 2 = (128 * st + 80 * mi) / 2 ∧ (128 * st + 80 * mi) / 2 = 64 * st + 40 * mi := by
  obtain ⟨-, h2, h3, -, -⟩ := naloga1_osnova hAC hBD hij h; have e2 := enote.2.1
  exact ⟨⟨by linarith, by linarith⟩, by linarith, by ring⟩

/-- Naloga 1, 3. korak: preostala kota (soseda izbranega) merita 179°60' − 64°40' = 115°20'.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga1-sokota
besedilo: »Preostala kota sta sokota kota $64^\circ 40'$: $179^\circ 60' - 64^\circ 40' = 115^\circ 20'$.« -/
theorem naloga1_sokota {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) {i j : Fin 4} (hij : i ≠ j)
    (h : koti A B C D V i + koti A B C D V j = 129 * st + 20 * mi) :
    (koti A B C D V (i + 1) = (179 * st + 60 * mi) - (64 * st + 40 * mi) ∧
      koti A B C D V (i + 3) = (179 * st + 60 * mi) - (64 * st + 40 * mi)) ∧
      (179 * st + 60 * mi) - (64 * st + 40 * mi) = 115 * st + 20 * mi := by
  obtain ⟨-, -, -, h4, h5⟩ := naloga1_osnova hAC hBD hij h; exact ⟨⟨by linarith, by linarith⟩, by ring⟩

/-- Naloga 1, 4. korak: 64°40' + 115°20' = 179°60' = 180°, vsota vseh štirih kotov ob presečišču je 2 · 180° = 360°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga1-vsota
besedilo: »Preizkus: $64^\circ 40' + 115^\circ 20' = 179^\circ 60' = 180^\circ$, zato je vsota vseh štirih kotov $2 \cdot 180^\circ = 360^\circ$.« -/
theorem naloga1_vsota {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) :
    (64 * st + 40 * mi) + (115 * st + 20 * mi) = 179 * st + 60 * mi ∧ 179 * st + 60 * mi = 180 * st ∧
      ∑ k, koti A B C D V k = 2 * (180 * st) ∧ 2 * (180 * st) = 360 * st := by
  obtain ⟨g1, g2, g3⟩ := stirje_koti hAC hBD; obtain ⟨e1, e2, -, -⟩ := enote
  refine ⟨by ring, by linarith, ?_, by ring⟩
  simp only [Fin.sum_univ_four, koti]; simp [g1, g2, g3]; linarith

/-- Pomožna trditev: premici v ℂ s kotom 64°40' (= (64 + 40/60)°) imata kota 0 in 2 z vsoto 129°20'.
pomozno – priča izpolnljivosti -/
theorem naloga1_obstaja : let e := naKrogu (64 + 40 / 60)
    (∠ (1 : ℂ) 0 (-1) = π ∧ ∠ e 0 (-e) = π) ∧
      koti 1 e (-1) (-e) 0 0 + koti 1 e (-1) (-e) 0 2 = 129 * st + 20 * mi := by
  intro e; have h := kot_na_krogu (64 + 40 / 60) (by norm_num) (by norm_num)
  have h1 := (stirje_koti h.1 h.2.1).1; refine ⟨⟨h.1, h.2.1⟩, ?_⟩; simp only [koti]
  change ∠ (1 : ℂ) 0 e + ∠ (-1 : ℂ) 0 (-e) = _
  rw [h1, h.2.2]; linarith [enote.2.1]

example := naloga1_sovrsna naloga1_obstaja.1.1 naloga1_obstaja.1.2 (by decide) naloga1_obstaja.2
example := naloga1_polovica naloga1_obstaja.1.1 naloga1_obstaja.1.2 (by decide) naloga1_obstaja.2
example := naloga1_sokota naloga1_obstaja.1.1 naloga1_obstaja.1.2 (by decide) naloga1_obstaja.2
example := naloga1_vsota naloga1_obstaja.1.1 naloga1_obstaja.1.2

/-- Naloga 1: vsota 129°20' ni 180° (kota nista sokota, zato sta sovršna); vsak meri 129°20' : 2 = 128°80' : 2 =
64°40'; sokot 179°60' − 64°40' = 115°20'; preizkus 64°40' + 115°20' = 179°60' = 180° in 2·180° = 360°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga1
besedilo: »Vsak od njiju meri $129^\circ 20' : 2 = 128^\circ 80' : 2 = 64^\circ 40'$. 3. Preostala kota sta sokota kota $64^\circ 40'$: $179^\circ 60' - 64^\circ 40' = 115^\circ 20'$. 4. Preizkus: $64^\circ 40' + 115^\circ 20' = 179^\circ 60' = 180^\circ$, zato je vsota vseh štirih kotov $2 \cdot 180^\circ = 360^\circ$.« -/
theorem naloga1 :
    (129 + 20 / 60 : ℝ) ≠ 180 ∧
    (129 + 20 / 60 : ℝ) / 2 = (128 + 80 / 60) / 2 ∧ (128 + 80 / 60 : ℝ) / 2 = 64 + 40 / 60 ∧
    (179 + 60 / 60 : ℝ) - (64 + 40 / 60) = 115 + 20 / 60 ∧
    (64 + 40 / 60 : ℝ) + (115 + 20 / 60) = 179 + 60 / 60 ∧ (179 + 60 / 60 : ℝ) = 180 ∧ (2 : ℝ) * 180 = 360 := by
  norm_num

/-- Naloga 1 (vse rešitve): če sta dva kota ob presečišču enaka (sovršna) z vsoto 129°20', in sta druga dva
njuna sokota, so koti natanko 64°40', 115°20', 64°40', 115°20'.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga1-iff
besedilo: »Odgovor: koti merijo $64^\circ 40'$, $115^\circ 20'$, $64^\circ 40'$ in $115^\circ 20'$.« -/
theorem naloga1_iff (a b c d : ℝ) :
    (a = c ∧ a + c = 129 + 20 / 60 ∧ a + b = 180 ∧ c + d = 180) ↔
      (a = 64 + 40 / 60 ∧ b = 115 + 20 / 60 ∧ c = 64 + 40 / 60 ∧ d = 115 + 20 / 60) := by
  constructor
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨by linarith, by linarith, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩; norm_num

/-- `RACUN`: (129 + 20/60)/2 = 64 + 40/60, 180 − (64 + 40/60) = 115 + 20/60, 2(64 + 40/60) + 2(115 + 20/60) = 360.
pomozno – ponovi račun iz bloka RACUN; vidni račun Naloge 1 pokriva naloga1 -/
theorem racun_naloga1 : (129 + 20 / 60 : ℝ) / 2 = 64 + 40 / 60 ∧ (180 : ℝ) - (64 + 40 / 60) = 115 + 20 / 60 ∧
    2 * (64 + 40 / 60 : ℝ) + 2 * (115 + 20 / 60) = 360 := by norm_num

/-- Naloga 2 a), 1. korak: prečnica t je os x, istoležna kota pri P = p in Q = q merita 2y + 10° in 4y − 30°. Premici
PA in QB sta vzporedni natanko tedaj, ko je 2y + 10 = 4y − 30.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga2a-obrat
besedilo: »Premici sta po obratu pravila o istoležnih kotih vzporedni natanko tedaj, ko sta istoležna kota enaka: $2y + 10^\circ = 4y - 30^\circ$.« -/
theorem naloga2a_obrat {p q x y : ℝ} {A B : ℂ} (hqp : q < p) (hpx : p < x) (hA : 0 < A.im) (hB : 0 < B.im)
    (hα : ∠ (x : ℂ) p A = (2 * y + 10) * st) (hβ : ∠ (p : ℂ) q B = (4 * y - 30) * st) :
    line[ℝ, (p : ℂ), A] ∥ line[ℝ, (q : ℂ), B] ↔ 2 * y + 10 = 4 * y - 30 := by
  rw [(obrat hqp hpx hA hB (B' := (q : ℂ) - (B - q)) one_pos (by simp)).1, hα, hβ,
    mul_left_inj' enote.2.2.2.ne']

/-- Naloga 2 a), 2. korak: če sta premici vzporedni, je 2y = 40°, y = 20° in oba kota merita 2·20° + 10° = 4·20° − 30° = 50°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga2a-kota
besedilo: »$2y = 40^\circ$, torej $y = 20^\circ$. Oba kota merita $2 \cdot 20^\circ + 10^\circ = 4 \cdot 20^\circ - 30^\circ = 50^\circ$.« -/
theorem naloga2a_kota {p q x y : ℝ} {A B : ℂ} (hqp : q < p) (hpx : p < x) (hA : 0 < A.im) (hB : 0 < B.im)
    (hα : ∠ (x : ℂ) p A = (2 * y + 10) * st) (hβ : ∠ (p : ℂ) q B = (4 * y - 30) * st)
    (h : line[ℝ, (p : ℂ), A] ∥ line[ℝ, (q : ℂ), B]) :
    2 * y = 40 ∧ y = 20 ∧ ∠ (x : ℂ) p A = (2 * 20 + 10) * st ∧ ∠ (p : ℂ) q B = (4 * 20 - 30) * st ∧
      (2 * 20 + 10 : ℝ) = 4 * 20 - 30 ∧ (4 * 20 - 30 : ℝ) = 50 := by
  have h1 := (naloga2a_obrat hqp hpx hA hB hα hβ).mp h; have hy : y = 20 := by linarith
  subst hy; exact ⟨by norm_num, rfl, hα, hβ, by norm_num, by norm_num⟩

/-- Pomožna trditev: enaka istoležna kota 50° (y = 20) imajo točke P = 1, Q = 0, X = 2, B na krožnici pri 50°, A = 1 + B.
pomozno – priča izpolnljivosti -/
theorem naloga2a_obstaja : 0 < (1 + naKrogu 50).im ∧ 0 < (naKrogu 50).im ∧
    ∠ ((2 : ℝ) : ℂ) (1 : ℝ) (1 + naKrogu 50) = (2 * 20 + 10) * st ∧
    ∠ ((1 : ℝ) : ℂ) (0 : ℝ) (naKrogu 50) = (4 * 20 - 30) * st := by
  have h := k50.2.2; obtain ⟨e1, -, -, e0⟩ := enote
  have hi : 0 < (naKrogu 50).im := by
    unfold naKrogu; rw [Complex.exp_ofReal_mul_I_im]
    exact Real.sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  refine ⟨by simpa using hi, hi, ?_, ?_⟩
  · rw [show (2 * 20 + 10 : ℝ) = 50 by norm_num, ← h]
    simp only [EuclideanGeometry.angle, vsub_eq_sub]
    congr 1 <;> push_cast <;> ring
  · rw [show (4 * 20 - 30 : ℝ) = 50 by norm_num, ← h]; push_cast; rfl

example := naloga2a_obrat (by norm_num) (by norm_num) naloga2a_obstaja.1 naloga2a_obstaja.2.1
  naloga2a_obstaja.2.2.1 naloga2a_obstaja.2.2.2
example := naloga2a_kota (by norm_num) (by norm_num) naloga2a_obstaja.1 naloga2a_obstaja.2.1
  naloga2a_obstaja.2.2.1 naloga2a_obstaja.2.2.2
  ((naloga2a_obrat (by norm_num) (by norm_num) naloga2a_obstaja.1 naloga2a_obstaja.2.1
    naloga2a_obstaja.2.2.1 naloga2a_obstaja.2.2.2).mpr (by norm_num))

/-- Naloga 2 a) in `RACUN`: 2y + 10 = 4y − 30 ⇔ 2y = 40 ⇔ y = 20; oba kota merita 2·20 + 10 = 4·20 − 30 = 50.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga2a
besedilo: »$2y + 10^\circ = 4y - 30^\circ$. 2. a) $2y = 40^\circ$, torej $y = 20^\circ$.« -/
theorem naloga2a (y : ℝ) : 2 * y + 10 = 4 * y - 30 ↔ y = 20 := by
  constructor
  · intro h
    have h2 : 2 * y = 40 := by linarith
    linarith
  · rintro rfl; norm_num

/-- Naloga 2 b): ob presečišču V premic t (AC) in q (BD) je dani kot 50°; preostala kota sta njuna sokota,
180° − 50° = 130°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga2b-sokota
besedilo: »Preostala kota sta njuna sokota: $180^\circ - 50^\circ = 130^\circ$.« -/
theorem naloga2b_sokota {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) (hα : ∠ A V B = 50 * st) :
    ∠ B V C = 180 * st - 50 * st ∧ ∠ D V A = 180 * st - 50 * st ∧ 180 * st - 50 * st = 130 * st := by
  obtain ⟨-, h2, h3⟩ := stirje_koti hAC hBD; rw [enote.1, h2, h3, hα]; exact ⟨rfl, rfl, by linarith [enote.1]⟩

example := naloga2b_sokota k50.1 k50.2.1 k50.2.2

/-- Naloga 2 c): p je os x, presečišče je 0; R je na premici r ⊥ p (R.re = 0), T na premici t, ki s p oklepa 50°.
Ostri kot med r in t (manjši od ∠R0T in njegovega sokota) je 90° − 50° = 40°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga2c-kot
besedilo: »Premica $r$ s premico $p$ oklepa pravi kot, premica $t$ pa s $p$ oklepa $50^\circ$. Ostri kot med $r$ in $t$ ta kot dopolni do pravega kota: $90^\circ - 50^\circ = 40^\circ$.« -/
theorem naloga2c_kot {R T : ℂ} (hR : R.re = 0) (hR0 : R ≠ 0) (hT : ∠ (1 : ℂ) 0 T = 50 * st) :
    ∠ (1 : ℂ) 0 R = 90 * st ∧ min (∠ R 0 T) (180 * st - ∠ R 0 T) = 90 * st - 50 * st ∧
      90 * st - 50 * st = 40 * st := by
  obtain ⟨e1, -, -, e0⟩ := enote
  have hT0 : T ≠ 0 := by
    rintro rfl; rw [EuclideanGeometry.angle, vsub_self, InnerProductGeometry.angle_zero_right] at hT
    linarith
  have hRim : R.im ≠ 0 := fun h => hR0 (Complex.ext hR h)
  have hRn : ‖R‖ = |R.im| := by
    rw [Complex.norm_eq_sqrt_sq_add_sq, hR]; simp [Real.sqrt_sq_eq_abs]
  have hc1 : T.re / ‖T‖ = Real.cos (50 * st) := by
    rw [← hT, EuclideanGeometry.angle, InnerProductGeometry.cos_angle]; simp [Complex.inner]
  have hc2 : Real.cos (∠ R 0 T) = (R.im / |R.im|) * (T.im / ‖T‖) := by
    rw [EuclideanGeometry.angle, InnerProductGeometry.cos_angle]; simp [Complex.inner, hR, hRn]; ring
  have hTn : 0 < ‖T‖ := norm_pos_iff.mpr hT0
  have hsq : (T.im / ‖T‖) ^ 2 = Real.cos (40 * st) ^ 2 := by
    have h1 : (T.re / ‖T‖) ^ 2 + (T.im / ‖T‖) ^ 2 = 1 := by
      rw [div_pow, div_pow, ← add_div, Complex.sq_norm, Complex.normSq_apply, ← sq, ← sq]
      exact div_self (by
        have := Complex.normSq_pos.mpr hT0; rw [Complex.normSq_apply, ← sq, ← sq] at this; exact this.ne')
    rw [hc1] at h1
    have h2 : Real.cos (40 * st) = Real.sin (50 * st) := by
      rw [show 40 * st = π / 2 - 50 * st by linarith, Real.cos_pi_div_two_sub]
    rw [h2]; nlinarith [Real.sin_sq_add_cos_sq (50 * st)]
  have hs : (R.im / |R.im|) ^ 2 = 1 := by
    rw [div_pow, sq_abs]; exact div_self (pow_ne_zero 2 hRim)
  have h3 : Real.cos (∠ R 0 T) ^ 2 = Real.cos (40 * st) ^ 2 := by rw [hc2, mul_pow, hs, one_mul, hsq]
  have hin : ∀ {a b : ℝ}, a ∈ Set.Icc 0 π → b ∈ Set.Icc 0 π → Real.cos a = Real.cos b → a = b :=
    fun ha hb h => Real.injOn_cos ha hb h
  have hang : ∠ R 0 T ∈ Set.Icc 0 π := ⟨EuclideanGeometry.angle_nonneg _ _ _, EuclideanGeometry.angle_le_pi _ _ _⟩
  refine ⟨?_, ?_, by ring⟩
  · rw [show 90 * st = π / 2 by linarith, EuclideanGeometry.angle,
      ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [Complex.inner, hR]
  · rcases sq_eq_sq_iff_eq_or_eq_neg.mp h3 with h | h
    · rw [hin hang ⟨by positivity, by linarith⟩ h, min_eq_left (by linarith)]; ring
    · rw [← Real.cos_pi_sub] at h
      rw [hin hang ⟨by linarith, by linarith⟩ h, min_eq_right (by linarith)]; linarith

example := naloga2c_kot Complex.I_re Complex.I_ne_zero k50.2.2

/-- Ustno vprašanje 2: α = ∠AVB in γ = ∠CVD sta sovršna, β = ∠BVC ima z vsakim skupen krak; α + β = 180°, γ + β = 180°, zato α = γ.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#ustno2-dokaz
besedilo: »Naj bosta $\alpha$ in $\gamma$ sovršna kota in $\beta$ kot, ki ima z vsakim od njiju skupen krak. Kota $\alpha$ in $\beta$ sta sokota, zato je $\alpha + \beta = 180^\circ$. Tudi $\gamma$ in $\beta$ sta sokota, zato je $\gamma + \beta = 180^\circ$. Ko enačbi odštejemo, dobimo $\alpha = \gamma$.« -/
theorem ustno2_dokaz {A B C D V : P} (hAC : ∠ A V C = π) (hBD : ∠ B V D = π) :
    ∠ A V B + ∠ B V C = 180 * st ∧ ∠ C V D + ∠ B V C = 180 * st ∧ ∠ A V B = ∠ C V D := by
  have h1 := sokota (B := B) hAC; have h2 := sokota (B := C) hBD; rw [EuclideanGeometry.angle_comm B V A] at h1
  rw [EuclideanGeometry.angle_comm C V B] at h2; rw [enote.1]; exact ⟨h1, by linarith, by linarith⟩

/-- Bolj natančno: koti α, β, γ, δ po vrsti ob presečišču; α in γ sta sokota kota β, iztegnjeni kot meri 180°, zato α = γ
(in β = δ).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#bolj-natancno
besedilo: »Naj se premici sekata in naj bodo koti po vrsti $\alpha, \beta, \gamma, \delta$. Ker je $\alpha$ sokot kota $\beta$, je $\alpha + \beta = 180^\circ$. Ker je $\gamma$ sokot kota $\beta$, je $\gamma + \beta = 180^\circ$. Odštejemo: $\alpha = \gamma$. Enakost torej sledi že iz tega, da iztegnjeni kot meri $180^\circ$.« -/
theorem bolj_natancno {A B C D V : P} (hAC : ∠ A V C = 180 * st) (hBD : ∠ B V D = 180 * st) {α β γ δ : ℝ}
    (hα : ∠ A V B = α) (hβ : ∠ B V C = β) (hγ : ∠ C V D = γ) (hδ : ∠ D V A = δ) :
    α + β = 180 * st ∧ γ + β = 180 * st ∧ α = γ ∧ β = δ := by
  rw [enote.1] at hAC hBD; obtain ⟨h1, h2, h3⟩ := ustno2_dokaz hAC hBD; subst hα hβ hγ hδ
  exact ⟨h1, h2, h3, (sovrsna_sokota hAC hBD).1.2⟩

example := ustno2_dokaz k54.1 k54.2.1
example := bolj_natancno (k54.1.trans enote.1.symm) (k54.2.1.trans enote.1.symm) rfl rfl rfl rfl

/-- Naloga 2 b), c) in `RACUN`: 2·20 + 10 = 50, 4·20 − 30 = 50, sokot 180 − 50 = 130, ostri kot med r in t je
90 − 50 = 40 (r ⊥ q glej `pravokotna_na_vzporednico`).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#naloga2-vrednosti
besedilo: »ob presečišču $t$ in $q$ so koti $50^\circ$, $130^\circ$, $50^\circ$ in $130^\circ$; ostri kot med $r$ in $t$ meri $40^\circ$« -/
theorem naloga2_vrednosti : (2 : ℝ) * 20 + 10 = 50 ∧ (4 : ℝ) * 20 - 30 = 50 ∧ (180 : ℝ) - 50 = 130 ∧
    (90 : ℝ) - 50 = 40 := by norm_num

/-! ## Preveri se in `RACUN` -/

/-- Pogoj za štiri kote okoli presečišča po vrsti: sosednja sta sokota, nasprotna sta enaka. -/
def mozenZapis (a b c d : ℝ) : Prop := a + b = 180 ∧ b + c = 180 ∧ c + d = 180 ∧ d + a = 180 ∧ a = c ∧ b = d

/-- Preveri se 1: mogoč je le zapis 40°, 140°, 40°, 140°; drugi trije niso mogoči.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#kviz1
besedilo: »Nasprotna (sovršna) kota sta enaka, sosednja (sokota) imata vsoto $180^\circ$: $40^\circ + 140^\circ = 180^\circ$.« -/
theorem kviz1 : mozenZapis 40 140 40 140 ∧ ¬ mozenZapis 40 140 140 40 ∧ ¬ mozenZapis 40 50 40 50 ∧
    ¬ mozenZapis 40 140 60 120 := by
  unfold mozenZapis; norm_num

/-- Preveri se 2: 25°50' = 25 + 50/60 ≈ 25,8° (na desetinko: |25 + 50/60 − 25,8| < 0,05); ni 25,5° in ni 26° na
desetinko natančno.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#kviz2
besedilo: »$50' = \dfrac{50}{60}^\circ \approx 0{,}83^\circ$, torej je $25^\circ 50' \approx 25{,}8^\circ$.« -/
theorem kviz2 : |(25 + 50 / 60 : ℝ) - 258 / 10| < 5 / 100 ∧ ¬ |(25 + 50 / 60 : ℝ) - 255 / 10| < 5 / 100 ∧
    ¬ |(25 + 50 / 60 : ℝ) - 26| < 5 / 100 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

/-- Preveri se 3: α + β = 180 in γ + β = 180 ⇒ α = 180 − β = γ.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#kviz3
besedilo: »Če je $\alpha + \beta = 180^\circ$ in $\gamma + \beta = 180^\circ$, je $\alpha = 180^\circ - \beta = \gamma$.« -/
theorem kviz3 (α β γ : ℝ) (h1 : α + β = 180) (h2 : γ + β = 180) : α = 180 - β ∧ 180 - β = γ :=
  ⟨by linarith, by linarith⟩

example := kviz3 40 140 40 (by norm_num) (by norm_num)

/-- Preveri se 4: x + y = 90 in x − y = 20 ⇔ x = 55, y = 35 (večji kot je 55°).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#kviz4
besedilo: »Seštejemo: $2x = 110^\circ$, $x = 55^\circ$, $y = 35^\circ$.« -/
theorem kviz4 (x y : ℝ) : (x + y = 90 ∧ x - y = 20) ↔ (x = 55 ∧ y = 35) := by
  constructor
  · rintro ⟨h1, h2⟩
    have h3 : 2 * x = 110 := by linarith
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl, rfl⟩; norm_num

/-- `RACUN`: x + (x − 20) = 90 ⇔ x = 55.
pomozno – račun iz bloka RACUN -/
theorem racun_kviz4 (x : ℝ) : x + (x - 20) = 90 ↔ x = 55 := by
  constructor
  · intro h; linarith
  · rintro rfl; norm_num

/-- Preveri se 5: notranja kota na isti strani prečnice vzporednic: 180° − 72° = 108°.
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#kviz5
besedilo: »$180^\circ - 72^\circ = 108^\circ$« -/
theorem kviz5 : (180 : ℝ) - 72 = 108 := by norm_num

/-- Preveri se 5 (napačna odgovora): 72° + 72° ≠ 180° in 72° + 18° = 90° ≠ 180°; vsoto 180° da le 108°.
pomozno – kviz – napačni odgovori; povratna informacija teh enakosti ne pove -/
theorem kviz5_napacni (x : ℝ) : ((72 : ℝ) + x = 180 ↔ x = 108) ∧ (72 : ℝ) + 72 ≠ 180 ∧ (72 : ℝ) + 18 = 90 ∧
    (72 : ℝ) + 18 ≠ 180 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 6 in `RACUN`: |A'B'|² = 10² − (9 − 1)² = 100 − 64 = 36, |A'B'| = 6 cm (napačni odgovori 8, 10, 0 so
druge vrednosti: √(10² − 10²) = 0).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#kviz6
besedilo: »$|A'B'|^2 = 100 - 64 = 36$, zato $|A'B'| = 6\,\text{cm}$« -/
theorem kviz6 : (10 : ℝ) ^ 2 - (9 - 1) ^ 2 = 100 - 64 ∧ (100 : ℝ) - 64 = 36 ∧
    √((10 : ℝ) ^ 2 - (9 - 1) ^ 2) = 6 ∧ √((10 : ℝ) ^ 2 - (1 + 9) ^ 2) = 0 := by
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩
  · rw [show (10 : ℝ) ^ 2 - (9 - 1) ^ 2 = 6 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · norm_num

/-- Preveri se 6 (napačna pot 0): krajišči A in B na isti strani p, |AB| = 10, |AA'| = 1, |BB'| = 9 dajo |A'B'| = 6; vsota
1 + 9 = 10 in √(10² − 10²) = 0 velja za krajišče C na drugi strani premice (|AC| = 10, |CC'| = 9).
trditev: MAT-SS-1/osnovni-geometrijski-pojmi#kviz6-nic
besedilo: »Razdalji si seštel ($1 + 9 = 10$) in dobil $\sqrt{10^2 - 10^2} = 0$. Seštejemo le, kadar sta krajišči na različnih straneh premice.« -/
theorem kviz6_nic (p : AffineSubspace ℝ P) [Nonempty p] [p.direction.HasOrthogonalProjection] {A B C : P}
    (hAB : p.WSameSide A B) (hAC : p.WOppSide A C) (h1 : dist A B = 10) (h2 : dist A C = 10)
    (hA : dist A (orthogonalProjection p A) = 1) (hB : dist B (orthogonalProjection p B) = 9)
    (hC : dist C (orthogonalProjection p C) = 9) :
    dist (orthogonalProjection p A : P) (orthogonalProjection p B) = 6 ∧
      dist (orthogonalProjection p A : P) (orthogonalProjection p C) = √(10 ^ 2 - 10 ^ 2) ∧
      (1 : ℝ) + 9 = 10 ∧ √((10 : ℝ) ^ 2 - 10 ^ 2) = 0 := by
  have g1 := projekcija_formula p hAB; have g2 := projekcija_formula_nasproti p hAC; rw [h1, hA, hB] at g1
  rw [h2, hA, hC] at g2; have h0 : √((10 : ℝ) ^ 2 - 10 ^ 2) = 0 := by rw [sub_self, Real.sqrt_zero]
  have d := dist_nonneg (x := (orthogonalProjection p A : P)) (y := (orthogonalProjection p B : P))
  refine ⟨by nlinarith, ?_, by norm_num, h0⟩
  rw [h0]; exact pow_eq_zero_iff two_ne_zero |>.mp (by rw [g2]; norm_num)

example := kviz6_nic (line[ℝ, (0 : ℂ), 1]) (A := ⟨0, 1⟩) (B := ⟨6, 9⟩) (C := ⟨0, -9⟩)
  ((os_strani 0 6 1 9 (by norm_num) (by norm_num)).1) ((os_strani 0 0 1 9 (by norm_num) (by norm_num)).2)
  (by rw [Complex.dist_eq_re_im, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]; norm_num)
  (by rw [Complex.dist_eq_re_im, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]; norm_num)
  (by rw [(proj_os _).2.1]; norm_num) (by rw [(proj_os _).2.1]; norm_num) (by rw [(proj_os _).2.1]; norm_num)

/-- `RACUN`: √(5² − (4 − 1)²) = 4 in √(13² − (8 − 3)²) = 12.
pomozno – račun iz bloka RACUN -/
theorem racun_projekcije : √((5 : ℝ) ^ 2 - (4 - 1) ^ 2) = 4 ∧ √((13 : ℝ) ^ 2 - (8 - 3) ^ 2) = 12 := by
  constructor
  · rw [show (5 : ℝ) ^ 2 - (4 - 1) ^ 2 = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (13 : ℝ) ^ 2 - (8 - 3) ^ 2 = 12 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

end Evklid.Lekcije.MAT_SS_1.OsnovniGeometrijskiPojmi
