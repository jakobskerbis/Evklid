/-
vir: content/lessons/MAT-OS-6/osnovni-geometrijski-pojmi.md
sha256: 0cbd94f22d01a9dd8c32c5da4e0eb816d7aec1ab15221ef15711329038871e37
Model: točke so v evklidskem prostoru `P` (»v ravnini«: `finrank ℝ V = 2`), v zgledih in pri štetju premic skozi točko je
ravnina ℂ. Premica je afin podprostor razsežnosti 1 (`Premica`). Vzporedni premici sta kot v lekciji premici brez skupne
točke (`Vzporedni`); `vzporedni_iff` pove, da je to v ravnini za različni premici isto kot enaka smer,
`povsod_enako` pa, da je isto kot povsod enaka razdalja. Pravokotni premici
(`Pravokotni`) se sekata in imata pravokotni smeri. Poltrak AB so točke A + t(B − A), t ≥ 0. »C leži na daljici AB« je
`Wbtw ℝ A C B`, |AB| je `dist A B`, razpolovišče je `midpoint`. Razdalja točke od premice je `Metric.infDist` (najkrajša
razdalja do točk premice); dokazano je, da je to dolžina pravokotne daljice. Daljice, ki jih določajo točke na premici, so
dvoelementne podmnožice množice točk. Ravnilo je številska premica (oznaka je število). Enote (cm) so izpuščene.
Ni v Leanu: zgodbi (Luka, prijatelji v kuhinji), risbe; opisi pojmov točka, ravnina, premica, »neomejeno«, tabela o začetku,
koncu in merljivosti; oznake in zapis; risanje z geotrikotnikom (Postopek B) in merjenje kot navodilo; poimenovanje daljic in
poltrakov v Primeru 1 razen štetja in različnosti; vrstica »Neznano dolžino označimo« (oznaka, ne trditev); besedilo nalog
(Postopek A, Miha v »Preveri se«) in ponujeni odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.OsnovniGeometrijskiPojmi

open Module
open scoped Affine

variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Premica: afin podprostor razsežnosti 1. -/
def Premica (p : AffineSubspace ℝ P) : Prop := finrank ℝ p.direction = 1

/-- Vzporedni premici (v ravnini): nimata skupne točke. -/
def Vzporedni (p q : AffineSubspace ℝ P) : Prop := ∀ X, X ∈ p → X ∉ q

/-- Pravokotni premici: se sekata, njuni smeri sta pravokotni. -/
def Pravokotni (p q : AffineSubspace ℝ P) : Prop := p.direction ⟂ q.direction ∧ ∃ X, X ∈ p ∧ X ∈ q

/-- Poltrak AB: začne se v A in gre skozi B naprej. -/
def poltrak (A B : P) : Set P := {X | ∃ t : ℝ, 0 ≤ t ∧ X = t • (B -ᵥ A) +ᵥ A}

/-! ## Pomožno: vodoravne premice in navpična premica v ℂ (za zglede) -/

/-- Vodoravna premica na višini h. -/
noncomputable def vod (h : ℝ) : AffineSubspace ℝ ℂ := AffineSubspace.mk' (h * Complex.I) (ℝ ∙ (1 : ℂ))

/-- Navpična premica skozi točko x na realni osi. -/
noncomputable def nav (x : ℝ) : AffineSubspace ℝ ℂ := AffineSubspace.mk' (x : ℂ) (ℝ ∙ Complex.I)

/-- Točke premice `vod h` so točke z višino h.
pomozno -/
theorem mem_vod (h : ℝ) (X : ℂ) : X ∈ vod h ↔ X.im = h := by
  rw [vod, AffineSubspace.mem_mk', Submodule.mem_span_singleton]
  constructor
  · rintro ⟨r, hr⟩
    have := congrArg Complex.im hr
    simp at this
    linarith
  · intro hX
    refine ⟨X.re, ?_⟩
    apply Complex.ext <;> simp [hX]

/-- Točke premice `nav x`.
pomozno -/
theorem mem_nav (x : ℝ) (X : ℂ) : X ∈ nav x ↔ X.re = x := by
  rw [nav, AffineSubspace.mem_mk', Submodule.mem_span_singleton]
  constructor
  · rintro ⟨r, hr⟩
    have := congrArg Complex.re hr
    simp at this
    linarith
  · intro hX
    refine ⟨X.im, ?_⟩
    apply Complex.ext <;> simp [hX]

/-- `vod h` je premica.
pomozno -/
theorem premica_vod (h : ℝ) : Premica (vod h) := by
  rw [Premica, vod, AffineSubspace.direction_mk']; exact finrank_span_singleton one_ne_zero

/-- `nav x` je premica.
pomozno -/
theorem premica_nav (x : ℝ) : Premica (nav x) := by
  rw [Premica, nav, AffineSubspace.direction_mk']; exact finrank_span_singleton Complex.I_ne_zero

/-- Vodoravni premici na različnih višinah sta vzporedni.
pomozno -/
theorem vzporedni_vod {g h : ℝ} (hgh : g ≠ h) : Vzporedni (vod g) (vod h) := by
  intro X h1 h2
  rw [mem_vod] at h1 h2
  exact hgh (h1.symm.trans h2)

/-- Navpični premici skozi različni točki sta vzporedni.
pomozno -/
theorem vzporedni_nav {g h : ℝ} (hgh : g ≠ h) : Vzporedni (nav g) (nav h) := by
  intro X h1 h2
  rw [mem_nav] at h1 h2
  exact hgh (h1.symm.trans h2)

/-- Navpična in vodoravna premica sta pravokotni.
pomozno -/
theorem pravokotni_nav_vod (x h : ℝ) : Pravokotni (nav x) (vod h) := by
  refine ⟨?_, ⟨x, h⟩, by rw [mem_nav], by rw [mem_vod]⟩
  rw [nav, vod, AffineSubspace.direction_mk', AffineSubspace.direction_mk', Submodule.isOrtho_span]
  rintro u hu v hv
  rw [Set.mem_singleton_iff] at hu hv
  subst hu hv
  simp [Complex.inner]

/-! ## 2. in 6. Premice in točke -/

/-- Skozi različni točki A, B gre natanko ena premica.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#skozi-dve-tocki
besedilo: »skozi dve različni točki gre **natanko ena** premica« -/
theorem skozi_dve_tocki {A B : P} (h : A ≠ B) : ∃! p : AffineSubspace ℝ P, Premica p ∧ A ∈ p ∧ B ∈ p := by
  have h1 : finrank ℝ (line[ℝ, A, B]).direction = 1 := by
    rw [direction_affineSpan, vectorSpan_pair]; exact finrank_span_singleton (vsub_ne_zero.mpr h)
  refine ⟨line[ℝ, A, B], ⟨h1, left_mem_affineSpan_pair ℝ A B, right_mem_affineSpan_pair ℝ A B⟩, ?_⟩
  rintro l ⟨hl, hA, hB⟩
  have hle : line[ℝ, A, B] ≤ l := affineSpan_pair_le_of_mem_of_mem hA hB
  have : Module.Finite ℝ l.direction := Module.finite_of_finrank_eq_succ hl
  have hdir : (line[ℝ, A, B]).direction = l.direction :=
    Submodule.eq_of_le_of_finrank_eq (AffineSubspace.direction_le hle) (by rw [h1, hl])
  exact (AffineSubspace.eq_of_direction_eq_of_nonempty_of_le hdir
    ⟨A, left_mem_affineSpan_pair ℝ A B⟩ hle).symm

example := skozi_dve_tocki (A := (0 : ℂ)) (B := 1) zero_ne_one

/-- Skozi točko T ravnine gre neskončno mnogo premic.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#skozi-eno-tocko
besedilo: »skozi eno točko jih gre **neskončno mnogo**« -/
theorem skozi_eno_tocko (T : ℂ) : {p : AffineSubspace ℝ ℂ | Premica p ∧ T ∈ p}.Infinite := by
  have hne : ∀ t : ℝ, (1 + t * Complex.I : ℂ) ≠ 0 := by
    intro t h
    have := congrArg Complex.re h
    simp at this
  refine Set.infinite_of_injective_forall_mem
    (f := fun t : ℝ => AffineSubspace.mk' T (ℝ ∙ (1 + t * Complex.I : ℂ))) ?_ ?_
  · intro s t hst
    have hd := congrArg AffineSubspace.direction hst
    simp only [AffineSubspace.direction_mk'] at hd
    have hm : (1 + s * Complex.I : ℂ) ∈ (ℝ ∙ (1 + t * Complex.I : ℂ)) :=
      hd ▸ Submodule.mem_span_singleton_self _
    obtain ⟨r, hr⟩ := Submodule.mem_span_singleton.mp hm
    have h1 := congrArg Complex.re hr
    have h2 := congrArg Complex.im hr
    simp at h1 h2
    rw [h1, one_mul] at h2
    exact h2.symm
  · intro t
    refine ⟨?_, AffineSubspace.self_mem_mk' _ _⟩
    rw [Premica, AffineSubspace.direction_mk']
    exact finrank_span_singleton (hne t)

/-- Preveri se 1: skozi različni točki natanko ena premica (premica AB), skozi eno točko neskončno mnogo.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#preveri-premice
besedilo: »Skozi dve različni točki gre natanko ena premica, premica $AB$. Skozi eno točko jih gre neskončno mnogo.« -/
theorem preveri_premice {A B : ℂ} (h : A ≠ B) (T : ℂ) :
    (∀ p : AffineSubspace ℝ ℂ, Premica p ∧ A ∈ p ∧ B ∈ p ↔ p = line[ℝ, A, B]) ∧
      {p : AffineSubspace ℝ ℂ | Premica p ∧ T ∈ p}.Infinite := by
  refine ⟨fun p => ?_, skozi_eno_tocko T⟩
  have h1 : Premica (line[ℝ, A, B]) := by
    rw [Premica, direction_affineSpan, vectorSpan_pair]; exact finrank_span_singleton (vsub_ne_zero.mpr h)
  have h2 : Premica (line[ℝ, A, B]) ∧ A ∈ line[ℝ, A, B] ∧ B ∈ line[ℝ, A, B] :=
    ⟨h1, left_mem_affineSpan_pair ℝ A B, right_mem_affineSpan_pair ℝ A B⟩
  exact ⟨fun hp => (skozi_dve_tocki h).unique hp h2, fun hp => hp ▸ h2⟩

example := preveri_premice (A := 0) (B := 1) zero_ne_one 0

/-- Dve različni premici imata največ eno skupno točko.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#najvec-ena-skupna
besedilo: »Dve različni premici imata največ eno skupno točko.« -/
theorem najvec_ena_skupna {p q : AffineSubspace ℝ P} (hp : Premica p) (hq : Premica q) (hpq : p ≠ q) {X Y : P}
    (hX : X ∈ p ∧ X ∈ q) (hY : Y ∈ p ∧ Y ∈ q) : X = Y := by
  by_contra h
  exact hpq ((skozi_dve_tocki h).unique ⟨hp, hX.1, hY.1⟩ ⟨hq, hX.2, hY.2⟩)

/-- Navpična in vodoravna premica sta različni.
pomozno -/
theorem nav_ne_vod (x h : ℝ) : nav x ≠ vod h := by
  intro e
  have h1 : (⟨x, h + 1⟩ : ℂ) ∈ nav x := by rw [mem_nav]
  rw [e, mem_vod] at h1
  simp at h1

example := najvec_ena_skupna (premica_nav 2) (premica_vod 3) (nav_ne_vod 2 3) (X := ⟨2, 3⟩) (Y := ⟨2, 3⟩)
  ⟨(mem_nav _ _).mpr rfl, (mem_vod _ _).mpr rfl⟩ ⟨(mem_nav _ _).mpr rfl, (mem_vod _ _).mpr rfl⟩

/-- Premici, ki bi imeli dve skupni točki, sta ena in ista premica.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#dve-skupni-tocki
besedilo: »Če bi imeli premici dve skupni točki, bi obe šli skozi isti dve točki in bi bili ena in ista premica.« -/
theorem dve_skupni_tocki {p q : AffineSubspace ℝ P} (hp : Premica p) (hq : Premica q) {X Y : P} (h : X ≠ Y)
    (hX : X ∈ p ∧ X ∈ q) (hY : Y ∈ p ∧ Y ∈ q) : p = q :=
  (skozi_dve_tocki h).unique ⟨hp, hX.1, hY.1⟩ ⟨hq, hX.2, hY.2⟩

example := dve_skupni_tocki (premica_vod 0) (premica_vod 0) (X := 0) (Y := 1) zero_ne_one
  ⟨(mem_vod _ _).mpr rfl, (mem_vod _ _).mpr rfl⟩ ⟨(mem_vod _ _).mpr rfl, (mem_vod _ _).mpr rfl⟩

/-- Za različni premici velja natanko ena možnost: natanko ena skupna točka ali nobena (v poljubni razsežnosti).
pomozno -/
theorem sekata_ali_brez_skupne {p q : AffineSubspace ℝ P} (hp : Premica p) (hq : Premica q) (hpq : p ≠ q) :
    ((∃! X, X ∈ p ∧ X ∈ q) ∧ ¬ Vzporedni p q) ∨ (Vzporedni p q ∧ ¬ ∃! X, X ∈ p ∧ X ∈ q) := by
  by_cases h : ∃ X, X ∈ p ∧ X ∈ q
  · obtain ⟨X, hX⟩ := h
    exact Or.inl ⟨⟨X, hX, fun Y hY => najvec_ena_skupna hp hq hpq hY hX⟩, fun hv => hv X hX.1 hX.2⟩
  · refine Or.inr ⟨fun X h1 h2 => h ⟨X, h1, h2⟩, fun ⟨X, hX, _⟩ => h ⟨X, hX⟩⟩

/-! ## 7. in 8. Vzporednici in pravokotnici -/

/-- Premica ima vsaj eno točko.
pomozno -/
theorem premica_neprazna {p : AffineSubspace ℝ P} (hp : Premica p) : ∃ X, X ∈ p := by
  rcases p.eq_bot_or_nonempty with h | h
  · rw [Premica, h, AffineSubspace.direction_bot, finrank_bot] at hp
    exact absurd hp zero_ne_one
  · exact h

/-- V ravnini se premici z različnima smerema sekata.
pomozno -/
theorem razlicni_smeri (hV : finrank ℝ V = 2) {p q : AffineSubspace ℝ P} (hp : Premica p) (hq : Premica q)
    (h : p.direction ≠ q.direction) : ∃ X, X ∈ p ∧ X ∈ q := by
  have : FiniteDimensional ℝ V := Module.finite_of_finrank_eq_succ hV
  rw [Premica] at hp hq
  have hinf : finrank ℝ (p.direction ⊓ q.direction : Submodule ℝ V) = 0 := by
    by_contra h0
    have hle := Submodule.finrank_mono (inf_le_left : p.direction ⊓ q.direction ≤ p.direction)
    have h1 : p.direction ⊓ q.direction = p.direction :=
      Submodule.eq_of_le_of_finrank_eq inf_le_left (by omega)
    have h2 : p.direction ⊓ q.direction = q.direction :=
      Submodule.eq_of_le_of_finrank_eq inf_le_right (by rw [h1]; omega)
    exact h (h1.symm.trans h2)
  have hs := Submodule.finrank_sup_add_finrank_inf_eq p.direction q.direction
  have htop : p.direction ⊔ q.direction = ⊤ := Submodule.eq_top_of_finrank_eq (by omega)
  obtain ⟨X, h1, h2⟩ := AffineSubspace.inter_nonempty_of_nonempty_of_sup_direction_eq_top
    (premica_neprazna hp) (premica_neprazna hq) htop
  exact ⟨X, h1, h2⟩

/-- V ravnini imata premici brez skupne točke isto smer.
pomozno -/
theorem smer_vzporednih (hV : finrank ℝ V = 2) {p q : AffineSubspace ℝ P} (hp : Premica p) (hq : Premica q)
    (h : Vzporedni p q) : p.direction = q.direction := by
  by_contra hd
  obtain ⟨X, h1, h2⟩ := razlicni_smeri hV hp hq hd
  exact h X h1 h2

/-- V ravnini velja za različni premici natanko ena možnost: natanko ena skupna točka (sekata se) ali nobena in ista smer
(vzporedni). V prostoru to ne velja (mimobežnici).
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#sekata-ali-vzporedni
besedilo: »Dve različni premici se sekata v eni točki ali pa sta vzporedni ($p \parallel q$, brez skupne točke).« -/
theorem sekata_ali_vzporedni (hV : finrank ℝ V = 2) {p q : AffineSubspace ℝ P} (hp : Premica p) (hq : Premica q)
    (hpq : p ≠ q) : ((∃! X, X ∈ p ∧ X ∈ q) ∧ ¬ Vzporedni p q) ∨
      (Vzporedni p q ∧ p.direction = q.direction ∧ ¬ ∃! X, X ∈ p ∧ X ∈ q) :=
  (sekata_ali_brez_skupne hp hq hpq).imp id fun h => ⟨h.1, smer_vzporednih hV hp hq h.1, h.2⟩

example := sekata_ali_vzporedni Complex.finrank_real_complex (premica_nav 2) (premica_vod 3) (nav_ne_vod 2 3)

/-- Različni premici z isto smerjo nimata skupne točke.
pomozno -/
theorem vzporedni_iz_smeri {p q : AffineSubspace ℝ P} (hpq : p ≠ q) (h : p.direction = q.direction) :
    Vzporedni p q := by
  intro X h1 h2
  exact hpq (AffineSubspace.ext_of_direction_eq h ⟨X, h1, h2⟩)

/-- Povezava s pojmom »enaka smer«: različni premici v ravnini sta brez skupne točke natanko tedaj, ko imata isto smer.
pomozno -/
theorem vzporedni_iff (hV : finrank ℝ V = 2) {p q : AffineSubspace ℝ P} (hp : Premica p) (hq : Premica q)
    (hpq : p ≠ q) : Vzporedni p q ↔ p.direction = q.direction :=
  ⟨smer_vzporednih hV hp hq, vzporedni_iz_smeri hpq⟩

/-- Skozi T zunaj premice p gre natanko ena vzporednica.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#ena-vzporednica
besedilo: »skozi točko $T$, ki ne leži na premici $p$, gre **natanko ena** vzporednica s $p$« -/
theorem ena_vzporednica (hV : finrank ℝ V = 2) {p : AffineSubspace ℝ P} (hp : Premica p) {T : P} (hT : T ∉ p) :
    ∃! q : AffineSubspace ℝ P, Premica q ∧ T ∈ q ∧ Vzporedni q p := by
  refine ⟨AffineSubspace.mk' T p.direction, ⟨?_, AffineSubspace.self_mem_mk' _ _, ?_⟩, ?_⟩
  · rw [Premica, AffineSubspace.direction_mk']; exact hp
  · refine vzporedni_iz_smeri (fun h => hT (h ▸ AffineSubspace.self_mem_mk' _ _)) ?_
    rw [AffineSubspace.direction_mk']
  · rintro q ⟨hq, hTq, hv⟩
    rw [← smer_vzporednih hV hq hp hv]
    exact (AffineSubspace.mk'_eq hTq).symm

/-- Točka i ne leži na realni osi.
pomozno -/
theorem I_ni_na_osi : Complex.I ∉ vod 0 := by rw [mem_vod]; simp

example := ena_vzporednica Complex.finrank_real_complex (premica_vod 0) I_ni_na_osi

/-- Vzporednost je prehodna (a ≠ c, v ravnini).
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#vzporednost-prehodna
besedilo: »če je $a \parallel b$ in $b \parallel c$ (premici $a$ in $c$ sta različni), je tudi $a \parallel c$« -/
theorem vzporednost_prehodna (hV : finrank ℝ V = 2) {a b c : AffineSubspace ℝ P} (ha : Premica a) (hb : Premica b)
    (hc : Premica c) (hac : a ≠ c) (h1 : Vzporedni a b) (h2 : Vzporedni b c) : Vzporedni a c :=
  vzporedni_iz_smeri hac ((smer_vzporednih hV ha hb h1).trans (smer_vzporednih hV hb hc h2))

/-- Vodoravni premici na različnih višinah sta različni.
pomozno -/
theorem vod_ne {g h : ℝ} (hgh : g ≠ h) : vod g ≠ vod h := by
  intro e
  have h1 : (⟨0, g⟩ : ℂ) ∈ vod g := by rw [mem_vod]
  rw [e, mem_vod] at h1
  exact hgh h1

example := vzporednost_prehodna Complex.finrank_real_complex (premica_vod 0) (premica_vod 1) (premica_vod 2)
  (vod_ne (by norm_num)) (vzporedni_vod (by norm_num)) (vzporedni_vod (by norm_num))

/-- Če sta smeri premic pravokotni, sta različni.
pomozno -/
theorem smeri_razlicni {p q : AffineSubspace ℝ P} (hp : Premica p) (h : p.direction ⟂ q.direction) :
    p.direction ≠ q.direction := by
  intro e
  rw [← e, Submodule.isOrtho_self] at h
  rw [Premica, h, finrank_bot] at hp
  exact zero_ne_one hp

/-- Skozi vsako točko T (na premici p ali zunaj nje) gre natanko ena pravokotnica na p.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#ena-pravokotnica
besedilo: »Skozi dano točko gre **natanko ena** pravokotnica na dano premico (točka je na premici ali zunaj nje).« -/
theorem ena_pravokotnica (hV : finrank ℝ V = 2) {p : AffineSubspace ℝ P} (hp : Premica p) (T : P) :
    ∃! q : AffineSubspace ℝ P, Premica q ∧ T ∈ q ∧ Pravokotni q p := by
  have : FiniteDimensional ℝ V := Module.finite_of_finrank_eq_succ hV
  have hc := Submodule.finrank_add_finrank_orthogonal p.direction
  have hp' : finrank ℝ p.direction = 1 := hp
  have hq : Premica (AffineSubspace.mk' T p.directionᗮ) := by
    rw [Premica, AffineSubspace.direction_mk']; omega
  have ho : (AffineSubspace.mk' T p.directionᗮ).direction ⟂ p.direction := by
    rw [AffineSubspace.direction_mk']; exact Submodule.isOrtho_orthogonal_left _
  refine ⟨AffineSubspace.mk' T p.directionᗮ, ⟨hq, AffineSubspace.self_mem_mk' _ _, ho,
    razlicni_smeri hV hq hp (smeri_razlicni hq ho)⟩, ?_⟩
  rintro q ⟨hq1, hTq, ho1, _⟩
  have hd : q.direction = p.directionᗮ :=
    Submodule.eq_of_le_of_finrank_eq (Submodule.isOrtho_iff_le.mp ho1) (by rw [Premica] at hq1; omega)
  rw [← hd]
  exact (AffineSubspace.mk'_eq hTq).symm

example := ena_pravokotnica Complex.finrank_real_complex (premica_vod 0) Complex.I

/-- Povzetek: skozi točko zunaj premice gre natanko ena vzporednica in natanko ena pravokotnica.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#povzetek-ena
besedilo: »Skozi točko zunaj premice gre natanko ena vzporednica in natanko ena pravokotnica.« -/
theorem povzetek_ena (hV : finrank ℝ V = 2) {p : AffineSubspace ℝ P} (hp : Premica p) {T : P} (hT : T ∉ p) :
    (∃! q : AffineSubspace ℝ P, Premica q ∧ T ∈ q ∧ Vzporedni q p) ∧
      ∃! q : AffineSubspace ℝ P, Premica q ∧ T ∈ q ∧ Pravokotni q p :=
  ⟨ena_vzporednica hV hp hT, ena_pravokotnica hV hp T⟩

example := povzetek_ena Complex.finrank_real_complex (premica_vod 0) I_ni_na_osi

/-- Premica c, pravokotna na a, je pravokotna tudi na vzporednico b (v ravnini; c seka tudi b).
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#pravokotna-na-obe
besedilo: »Če sta premici vzporedni in je tretja pravokotna na eno izmed njiju, je pravokotna tudi na drugo: iz $a \parallel b$ in $c \perp a$ sledi $c \perp b$.« -/
theorem pravokotna_na_obe (hV : finrank ℝ V = 2) {a b c : AffineSubspace ℝ P} (ha : Premica a) (hb : Premica b)
    (hc : Premica c) (hab : Vzporedni a b) (hca : Pravokotni c a) : Pravokotni c b := by
  have ho : c.direction ⟂ b.direction := smer_vzporednih hV ha hb hab ▸ hca.1
  exact ⟨ho, razlicni_smeri hV hc hb (smeri_razlicni hc ho)⟩

example := pravokotna_na_obe Complex.finrank_real_complex (premica_vod 0) (premica_vod 4) (premica_nav 1)
  (vzporedni_vod (by norm_num)) (pravokotni_nav_vod 1 0)

/-- Povzetek: a ∥ b in c ⊥ a ⇒ c ⊥ b; pravokotni premici se sekata.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#povzetek-pravokotna
besedilo: »Če je $a \parallel b$ in $c \perp a$, je $c \perp b$.« -/
theorem povzetek_pravokotna (hV : finrank ℝ V = 2) {a b c : AffineSubspace ℝ P} (ha : Premica a) (hb : Premica b)
    (hc : Premica c) (hab : Vzporedni a b) (hca : Pravokotni c a) : Pravokotni c b ∧ ∃ X, X ∈ c ∧ X ∈ b :=
  ⟨pravokotna_na_obe hV ha hb hc hab hca, (pravokotna_na_obe hV ha hb hc hab hca).2⟩

example := povzetek_pravokotna Complex.finrank_real_complex (premica_vod 0) (premica_vod 4) (premica_nav 1)
  (vzporedni_vod (by norm_num)) (pravokotni_nav_vod 1 0)

/-- Preveri se (police): iz p ∥ q in o ⊥ p sledi o ⊥ q.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#preveri-police
besedilo: »Iz $p \parallel q$ in $o \perp p$ sledi $o \perp q$.« -/
theorem preveri_police (hV : finrank ℝ V = 2) {p q o : AffineSubspace ℝ P} (hp : Premica p) (hq : Premica q)
    (ho : Premica o) (hpq : Vzporedni p q) (hop : Pravokotni o p) : Pravokotni o q :=
  pravokotna_na_obe hV hp hq ho hpq hop

example := preveri_police Complex.finrank_real_complex (premica_vod 0) (premica_vod 4) (premica_nav 1)
  (vzporedni_vod (by norm_num)) (pravokotni_nav_vod 1 0)

/-! ## 9. Razdalje -/

/-- Pravokotna daljica TN (N ∈ p) je najkrajša pot od T do p, njena dolžina je razdalja točke od premice.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#razdalja-od-premice
besedilo: »**Razdalja točke od premice** je dolžina pravokotne daljice od točke do premice, to je najkrajša pot do nje.« -/
theorem razdalja_od_premice {p : AffineSubspace ℝ P} {T N : P} (hN : N ∈ p)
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

/-- Razdalja točke hi od realne osi je pravokotna daljica do 0.
pomozno -/
theorem zgled_pravokotna (h : ℝ) : ∀ v ∈ (vod 0).direction, inner ℝ ((h * Complex.I : ℂ) -ᵥ 0) v = 0 := by
  intro v hv
  rw [vod, AffineSubspace.direction_mk', Submodule.mem_span_singleton] at hv
  obtain ⟨r, rfl⟩ := hv
  simp [Complex.inner]

example := razdalja_od_premice (p := vod 0) (T := ((4 : ℝ) * Complex.I : ℂ)) (N := 0) ((mem_vod _ _).mpr rfl)
  (zgled_pravokotna 4)

/-- Vzporednici sta povsod enako narazen: vse točke premice q so od p enako oddaljene.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#enako-narazen
besedilo: »Vzporednici sta povsod enako narazen.« -/
theorem enako_narazen (hV : finrank ℝ V = 2) {p q : AffineSubspace ℝ P} (hp : Premica p) (hq : Premica q)
    (hpq : Vzporedni p q) {X Y : P} (hX : X ∈ q) (hY : Y ∈ q) : Metric.infDist X p = Metric.infDist Y p := by
  have key : ∀ {X Y : P}, X ∈ q → Y ∈ q → Metric.infDist X p ≤ Metric.infDist Y p := by
    intro X Y hX hY
    have hw : X -ᵥ Y ∈ p.direction := by
      rw [smer_vzporednih hV hp hq hpq]; exact AffineSubspace.vsub_mem_direction hX hY
    refine (Metric.le_infDist (premica_neprazna hp)).mpr fun {Z} hZ => ?_
    have hZ' : (X -ᵥ Y) +ᵥ Z ∈ p := AffineSubspace.vadd_mem_of_mem_direction hw hZ
    calc Metric.infDist X p ≤ dist X ((X -ᵥ Y) +ᵥ Z) := Metric.infDist_le_dist_of_mem hZ'
      _ = dist ((X -ᵥ Y) +ᵥ Y) ((X -ᵥ Y) +ᵥ Z) := by rw [vsub_vadd]
      _ = dist Y Z := dist_vadd_cancel_left _ _ _
  exact le_antisymm (key hX hY) (key hY hX)

example := enako_narazen Complex.finrank_real_complex (premica_vod 0) (premica_vod 4) (vzporedni_vod (by norm_num))
  (X := ⟨0, 4⟩) (Y := ⟨7, 4⟩) ((mem_vod _ _).mpr rfl) ((mem_vod _ _).mpr rfl)

/-- Pogosta napaka: različni premici v ravnini sta vzporedni natanko tedaj, ko je razdalja med njima povsod enaka (vse točke premice q
so od p enako oddaljene), sicer nista.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#povsod-enako
besedilo: »Če je povsod enaka, sta vzporedni, sicer ne.« -/
theorem povsod_enako (hV : finrank ℝ V = 2) {p q : AffineSubspace ℝ P} (hp : Premica p) (hq : Premica q)
    (hpq : p ≠ q) : Vzporedni p q ↔ ∀ X ∈ q, ∀ Y ∈ q, Metric.infDist X p = Metric.infDist Y p := by
  refine ⟨fun h X hX Y hY => enako_narazen hV hp hq h hX hY, fun h X hXp hXq => hpq ?_⟩
  have : FiniteDimensional ℝ V := Module.finite_of_finrank_eq_succ hV
  have : FiniteDimensional ℝ p.direction := inferInstance
  have hc : IsClosed (p : Set P) := AffineSubspace.isClosed_of_finiteDimensional p
  have hle : q ≤ p := fun Y hY => by
    have h1 := h Y hY X hXq
    rw [Metric.infDist_zero_of_mem hXp] at h1
    exact (hc.mem_iff_infDist_zero ⟨X, hXp⟩).mpr h1
  have hd : q.direction = p.direction :=
    Submodule.eq_of_le_of_finrank_eq (AffineSubspace.direction_le hle) (by rw [Premica] at hp hq; rw [hp, hq])
  exact (AffineSubspace.eq_of_direction_eq_of_nonempty_of_le hd ⟨X, hXq⟩ hle).symm

example := povsod_enako Complex.finrank_real_complex (premica_nav 2) (premica_vod 3) (nav_ne_vod 2 3)

/-! ## 4. Poltrak -/

/-- Za različni točki sta poltraka AB in BA različna.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#poltraka-razlicna
besedilo: »poltrak $AB$ in poltrak $BA$ sta različna, ker se začneta v različnih točkah« -/
theorem poltraka_razlicna {A B : P} (h : A ≠ B) : poltrak A B ≠ poltrak B A := by
  intro e
  have hm : (2 : ℝ) • (B -ᵥ A) +ᵥ A ∈ poltrak A B := ⟨2, by norm_num, rfl⟩
  rw [e] at hm
  obtain ⟨t, ht, hX⟩ := hm
  have h1 := congrArg (· -ᵥ A) hX
  simp only [vadd_vsub, vadd_vsub_assoc] at h1
  have h2 : (1 + t) • (B -ᵥ A) = 0 := by
    have h3 : t • (A -ᵥ B) = -(t • (B -ᵥ A)) := by rw [← smul_neg, neg_vsub_eq_vsub_rev]
    rw [h3] at h1
    have h4 : (1 + t) • (B -ᵥ A) = (2 : ℝ) • (B -ᵥ A) - (-(t • (B -ᵥ A)) + (B -ᵥ A)) := by module
    rw [h4, h1, sub_self]
  rcases smul_eq_zero.mp h2 with h3 | h3
  · linarith
  · exact h (vsub_eq_zero_iff_eq.mp h3).symm

example := poltraka_razlicna (A := (0 : ℂ)) (B := 1) zero_ne_one

/-- Primer 1 c): če je B strogo med A in C, sta poltraka BA in BC nasprotna: različna sta, skupna točka je samo B, skupaj
sestavljata premico AC.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-1-poltraka
besedilo: »Nista enaka: začneta se v isti točki, a tečeta v nasprotnih smereh (nasprotna poltraka).« -/
theorem primer1_poltraka {A B C : P} (h : Sbtw ℝ A B C) :
    poltrak B A ≠ poltrak B C ∧ poltrak B A ∩ poltrak B C = {B} ∧
      poltrak B A ∪ poltrak B C = (line[ℝ, A, C] : Set P) := by
  obtain ⟨⟨r, ⟨hr0, hr1⟩, hB⟩, hBA, hBC⟩ := h
  have hAC : A ≠ C := by
    rintro rfl
    rw [AffineMap.lineMap_same, AffineMap.const_apply] at hB
    exact hBA hB.symm
  have hu : C -ᵥ A ≠ 0 := vsub_ne_zero.mpr hAC.symm
  have hBe : B = r • (C -ᵥ A) +ᵥ A := by rw [← hB, AffineMap.lineMap_apply]
  have h0 : 0 < r := lt_of_le_of_ne hr0 fun e => hBA (by rw [hBe, ← e, zero_smul, zero_vadd])
  have h1 : r < 1 := lt_of_le_of_ne hr1 fun e => hBC (by rw [hBe, e, one_smul, vsub_vadd])
  have eA : A -ᵥ B = (-r) • (C -ᵥ A) := by
    rw [← neg_vsub_eq_vsub_rev, hBe, vadd_vsub, neg_smul]
  have eC : C -ᵥ B = (1 - r) • (C -ᵥ A) := by
    rw [← vsub_add_vsub_cancel C A B, eA]; module
  have hray1 : ∀ X, X ∈ poltrak B A ↔ ∃ s : ℝ, s ≤ r ∧ X = s • (C -ᵥ A) +ᵥ A := by
    intro X
    constructor
    · rintro ⟨t, ht, rfl⟩
      refine ⟨r - t * r, by nlinarith, ?_⟩
      nth_rewrite 2 [hBe]
      rw [eA, vadd_vadd]
      congr 1; module
    · rintro ⟨s, hs, rfl⟩
      refine ⟨(r - s) / r, div_nonneg (by linarith) hr0, ?_⟩
      nth_rewrite 2 [hBe]
      rw [eA, vadd_vadd, smul_smul, ← add_smul]
      congr 2; field_simp; ring
  have hray2 : ∀ X, X ∈ poltrak B C ↔ ∃ s : ℝ, r ≤ s ∧ X = s • (C -ᵥ A) +ᵥ A := by
    intro X
    constructor
    · rintro ⟨t, ht, rfl⟩
      refine ⟨r + t * (1 - r), by nlinarith, ?_⟩
      nth_rewrite 2 [hBe]
      rw [eC, vadd_vadd]
      congr 1; module
    · rintro ⟨s, hs, rfl⟩
      have h1r : 1 - r ≠ 0 := by linarith
      refine ⟨(s - r) / (1 - r), div_nonneg (by linarith) (by linarith), ?_⟩
      nth_rewrite 2 [hBe]
      rw [eC, vadd_vadd, smul_smul, ← add_smul]
      congr 2; field_simp; ring
  have hinj : ∀ s t : ℝ, s • (C -ᵥ A) +ᵥ A = t • (C -ᵥ A) +ᵥ A → s = t := by
    intro s t hst
    exact smul_left_injective ℝ hu (vadd_right_cancel A hst)
  have hinter : poltrak B A ∩ poltrak B C = {B} := by
    ext X
    rw [Set.mem_inter_iff, hray1, hray2, Set.mem_singleton_iff]
    constructor
    · rintro ⟨⟨s, hs, hXs⟩, t, ht, hXt⟩
      have := hinj s t (hXs.symm.trans hXt)
      rw [hXs, hBe, show s = r by linarith]
    · rintro rfl
      exact ⟨⟨r, le_rfl, hBe⟩, r, le_rfl, hBe⟩
  refine ⟨?_, hinter, ?_⟩
  · intro e
    have hA : A ∈ poltrak B A := (hray1 A).mpr ⟨0, hr0, by rw [zero_smul, zero_vadd]⟩
    have hA' : A ∈ poltrak B A ∩ poltrak B C := ⟨hA, e ▸ hA⟩
    rw [hinter] at hA'
    exact hBA hA'.symm
  · ext X
    rw [Set.mem_union, hray1, hray2, SetLike.mem_coe, mem_affineSpan_pair_iff_exists_lineMap_eq]
    constructor
    · rintro (⟨s, _, rfl⟩ | ⟨s, _, rfl⟩) <;> exact ⟨s, by rw [AffineMap.lineMap_apply]⟩
    · rintro ⟨s, rfl⟩
      rcases le_total s r with hs | hs
      · exact Or.inl ⟨s, hs, by rw [AffineMap.lineMap_apply]⟩
      · exact Or.inr ⟨s, hs, by rw [AffineMap.lineMap_apply]⟩

/-- Realno število med dvema.
pomozno -/
theorem med_realna {a b c : ℝ} (h1 : a ≤ b) (h2 : b ≤ c) : Wbtw ℝ a b c := by
  rw [← mem_segment_iff_wbtw, segment_eq_Icc (h1.trans h2)]; exact ⟨h1, h2⟩

example := primer1_poltraka (A := (0 : ℝ)) (B := 1) (C := 2)
  ⟨med_realna (by norm_num) (by norm_num), by norm_num, by norm_num⟩

/-! ## 5. Daljica -/

/-- Daljici AB in BA sta ista množica točk, zato je |AB| = |BA|.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#ista-daljica
besedilo: »Daljica $AB$ in daljica $BA$ sta ista daljica, zato je $|AB| = |BA|$.« -/
theorem ista_daljica (A B : P) : {X | Wbtw ℝ A X B} = {X | Wbtw ℝ B X A} ∧ dist A B = dist B A :=
  ⟨Set.ext fun _ => wbtw_comm, dist_comm A B⟩

/-- Merjenje z ravnilom: če je A pri 0 in B pri b ≥ 0, je |AB| = b; pri oznaki 4,5 je |AB| = 4,5.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#merjenje
besedilo: »Pri merjenju krajišče $A$ poravnaj z oznako $0$ na ravnilu in preberi oznako pri $B$. Dolžino zapišemo z enoto: $|AB| = 4{,}5\,\text{cm}$.« -/
theorem merjenje : (∀ b : ℝ, 0 ≤ b → dist 0 b = b) ∧ dist (0 : ℝ) 4.5 = 4.5 := by
  have h : ∀ b : ℝ, 0 ≤ b → dist 0 b = b := fun b hb => by
    rw [Real.dist_eq, zero_sub, abs_neg, abs_of_nonneg hb]
  exact ⟨h, h _ (by norm_num)⟩

example := merjenje.1 4.5 (by norm_num)

/-- Merjenje od oznake a: |AB| = b − a (a ≤ b); od 1 do 7,5 je 7,5 − 1 = 6,5, ne 7,5.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#napacno-merjenje
besedilo: »Pravilno: krajišče $A$ postavi na oznako $0$, dolžino preberi pri $B$. Če začneš pri $1$, odštej: $7{,}5 - 1 = 6{,}5$.« -/
theorem napacno_merjenje : (∀ b : ℝ, 0 ≤ b → dist 0 b = b) ∧ (∀ a b : ℝ, a ≤ b → dist a b = b - a) ∧
    dist (1 : ℝ) 7.5 = 7.5 - 1 ∧ (7.5 : ℝ) - 1 = 6.5 := by
  have h : ∀ a b : ℝ, a ≤ b → dist a b = b - a := fun a b hab => by
    rw [dist_comm, Real.dist_eq, abs_of_nonneg (by linarith)]
  exact ⟨merjenje.1, h, h _ _ (by norm_num), by norm_num⟩

example := napacno_merjenje.2.1 1 7.5 (by norm_num)

/-- Preveri se (Miha): od oznake 1 do 7,5 je 6,5.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#preveri-miha
besedilo: »Če začneš pri $1\,\text{cm}$, ta centimeter odšteješ: $|AB| = 6{,}5\,\text{cm}$.« -/
theorem preveri_miha : dist (1 : ℝ) 7.5 = 7.5 - 1 ∧ dist (1 : ℝ) 7.5 = 6.5 ∧ dist (1 : ℝ) 7.5 ≠ 7.5 := by
  have h := napacno_merjenje.2.2.1
  rw [h]
  norm_num

/-- Točka C na daljici AB razdeli dolžino: |AB| = |AC| + |CB|; to velja natanko za točke daljice.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#vsota-delov
besedilo: »Če točka $C$ leži na daljici $AB$ (med $A$ in $B$), je $|AB| = |AC| + |CB|$.« -/
theorem vsota_delov {A B C : P} : Wbtw ℝ A C B ↔ dist A B = dist A C + dist C B := by
  rw [← dist_add_dist_eq_iff]; exact eq_comm

/-- Oznake: za točko C na daljici AB velja |AB| = |AC| + |CB|, zato |CB| = |AB| − |AC|.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#vsota-delov-oznake
besedilo: »$|AB| = |AC| + |CB|$« -/
theorem vsota_delov_oznake {A B C : P} (h : Wbtw ℝ A C B) :
    dist A B = dist A C + dist C B ∧ dist C B = dist A B - dist A C := by
  have := vsota_delov.mp h
  exact ⟨this, by linarith⟩

example := vsota_delov_oznake (med_realna (a := 0) (b := 6) (c := 15) (by norm_num) (by norm_num))

/-- Povzetek o daljici: |AB| = |BA|; za C na AB je |AB| = |AC| + |CB|.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#povzetek-daljica
besedilo: »njena dolžina je $|AB| = |BA|$. Če $C$ leži na daljici $AB$, je $|AB| = |AC| + |CB|$.« -/
theorem povzetek_daljica (A B : P) :
    dist A B = dist B A ∧ ∀ C, Wbtw ℝ A C B → dist A B = dist A C + dist C B :=
  ⟨dist_comm A B, fun _ h => vsota_delov.mp h⟩

example := (povzetek_daljica (0 : ℝ) 15).2 6 (med_realna (by norm_num) (by norm_num))

/-- Razpolovišče je edina točka na daljici, enako oddaljena od krajišč; |AM| = |MB| = |AB|/2.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#razpolovisce
besedilo: »**Razpolovišče** daljice $AB$ je točka $M$ na daljici, ki je enako oddaljena od obeh krajišč: $|AM| = |MB| = \dfrac{|AB|}{2}$. Daljico razdeli na dve enaki polovici.« -/
theorem razpolovisce (A B M : P) :
    ((Wbtw ℝ A M B ∧ dist A M = dist M B) ↔ M = midpoint ℝ A B) ∧
      (Wbtw ℝ A M B ∧ dist A M = dist M B → dist A M = dist A B / 2 ∧ dist M B = dist A B / 2) := by
  have h2 : Wbtw ℝ A M B ∧ dist A M = dist M B → dist A M = dist A B / 2 ∧ dist M B = dist A B / 2 := by
    rintro ⟨h, he⟩
    have := vsota_delov.mp h
    constructor <;> linarith
  refine ⟨⟨fun h => eq_midpoint_of_dist_eq_half (h2 h).1 (h2 h).2, ?_⟩, h2⟩
  rintro rfl
  refine ⟨wbtw_midpoint ℝ A B, ?_⟩
  rw [dist_left_midpoint, dist_midpoint_right]

example := (razpolovisce (0 : ℝ) 9 4.5).2
  ⟨med_realna (by norm_num) (by norm_num), by rw [Real.dist_eq, Real.dist_eq]; norm_num⟩

/-- Povzetek: |AM| = |MB| = |AB|/2.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#povzetek-razpolovisce
besedilo: »Razpolovišče $M$ daljice $AB$: $|AM| = |MB| = \dfrac{|AB|}{2}$.« -/
theorem povzetek_razpolovisce (A B : P) :
    dist A (midpoint ℝ A B) = dist (midpoint ℝ A B) B ∧ dist (midpoint ℝ A B) B = dist A B / 2 := by
  have h := (razpolovisce A B (midpoint ℝ A B)).1.mpr rfl
  exact ⟨h.2, ((razpolovisce A B _).2 h).2⟩

/-! ## Štetje daljic -/

/-- Točke na premici. -/
inductive Tocka | A | B | C | D | E
  deriving DecidableEq

open Tocka in
/-- Tri točke določajo tri daljice AB, BC, AC, dve točki eno; tretja točka doda dve.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#tri-tocke
besedilo: »Dve točki določata eno daljico. Tri točke $A$, $B$, $C$ določajo tri: $AB$, $BC$ in $AC$. Tretja točka je dodala dve novi daljici, toliko, kolikor točk je že bilo.« -/
theorem tri_tocke : (Finset.powersetCard 2 {A, B}).card = 1 ∧
    Finset.powersetCard 2 {A, B, C} = {{A, B}, {B, C}, {A, C}} ∧ (Finset.powersetCard 2 {A, B, C}).card = 1 + 2 ∧
    ∀ (S : Finset ℕ) (t : ℕ), t ∉ S →
      (Finset.powersetCard 2 (insert t S)).card = (Finset.powersetCard 2 S).card + S.card := by
  refine ⟨by decide, by decide, by decide, fun S t ht => ?_⟩
  rw [Finset.card_powersetCard, Finset.card_powersetCard, Finset.card_insert_of_notMem ht,
    Nat.choose_succ_succ' _ 1, Nat.choose_one_right, add_comm]

example := tri_tocke.2.2.2 {0, 1} 2 (by decide)

open Tocka in
/-- Štiri točke določajo 3 + 3 = 6 daljic; D se poveže s tremi prejšnjimi.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#stiri-tocke
besedilo: »Šest. Točka $D$ se poveže s tremi prejšnjimi, zato k trem daljicam dodamo tri: $3 + 3 = 6$. To so $AB$, $AC$, $AD$, $BC$, $BD$ in $CD$.« -/
theorem stiri_tocke : Finset.powersetCard 2 {A, B, C, D} = {{A, B}, {A, C}, {A, D}, {B, C}, {B, D}, {C, D}} ∧
    ((Finset.powersetCard 2 {A, B, C, D}).filter (D ∈ ·)).card = 3 ∧
    (Finset.powersetCard 2 {A, B, C}).card = 3 ∧ (Finset.powersetCard 2 {A, B, C, D}).card = 3 + 3 ∧ 3 + 3 = 6 := by
  decide

open Tocka in
/-- Primer 1 b): vse daljice s krajišči A, B, C so AB, BC, AC, torej tri.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-1-daljice
besedilo: »b) Vsak par točk določa eno daljico: daljica $AB$, daljica $BC$ in daljica $AC$. Skupaj so tri.« -/
theorem primer1_daljice : Finset.powersetCard 2 {A, B, C} = {{A, B}, {B, C}, {A, C}} ∧
    (Finset.powersetCard 2 {A, B, C}).card = 3 := by decide

open Tocka in
/-- Pet točk: štiri daljice iz A, še tri nove iz B, dve iz C, ena iz D, skupaj 10.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#pet-tock
besedilo: »Iz $A$ gredo štiri daljice, iz $B$ še tri nove, iz $C$ dve, iz $D$ ena: $4 + 3 + 2 + 1 = 10$.« -/
theorem pet_tock : let S := Finset.powersetCard 2 {A, B, C, D, E}
    (S.filter (A ∈ ·)).card = 4 ∧ (S.filter fun d => B ∈ d ∧ A ∉ d).card = 3 ∧
      (S.filter fun d => C ∈ d ∧ A ∉ d ∧ B ∉ d).card = 2 ∧
      (S.filter fun d => D ∈ d ∧ A ∉ d ∧ B ∉ d ∧ C ∉ d).card = 1 ∧ S.card = 4 + 3 + 2 + 1 ∧ 4 + 3 + 2 + 1 = 10 := by
  decide

/-! ## Primer 2: trak testa -/

/-- Podatki Primera 2: |AB| = 15, C na AB, |AC| = 2/5 od |AB|, M razpolovišče CB. -/
def Testo (A B C M : P) : Prop :=
  Wbtw ℝ A C B ∧ dist A B = 15 ∧ dist A C = 2 / 5 * dist A B ∧ M = midpoint ℝ C B

/-- Taka postavitev obstaja: A = 0, B = 15, C = 6, M = 10,5.
pomozno -/
theorem testo_obstaja : Testo (0 : ℝ) 15 6 10.5 := by
  refine ⟨med_realna (by norm_num) (by norm_num), ?_, ?_, ?_⟩
  · rw [Real.dist_eq]; norm_num
  · rw [Real.dist_eq, Real.dist_eq]; norm_num
  · rw [midpoint_eq_smul_add, invOf_eq_inv, smul_eq_mul]; norm_num

/-- Vse razdalje pri podatkih `Testo` (skupni račun za korake spodaj).
pomozno -/
theorem testo_vse {A B C M : P} (h : Testo A B C M) :
    dist A C = 6 ∧ dist C B = 9 ∧ dist C M = 4.5 ∧ dist M B = 4.5 ∧ dist A M = 10.5 := by
  obtain ⟨hC, hAB, hAC, rfl⟩ := h
  have h1 := vsota_delov.mp hC
  have h2 := povzetek_razpolovisce C B
  have h3 : dist A C = 6 := by rw [hAC, hAB]; norm_num
  have h4 : dist C B = 9 := by linarith
  have h5 := dist_triangle A C (midpoint ℝ C B)
  have h6 := dist_triangle A (midpoint ℝ C B) B
  exact ⟨h3, h4, by linarith [h2.1, h2.2], by linarith [h2.2], by apply le_antisymm <;> linarith [h2.1, h2.2]⟩

/-- Primer 2, formula: 2/5 od |AB| je (|AB| : 5)·2; vsota delov; |CM| = |CB|/2.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-2-formula
besedilo: »Del celote: $\dfrac{2}{5}$ od $|AB|$ je $(|AB| : 5) \cdot 2$. Če $C$ leži na daljici $AB$: $|AB| = |AC| + |CB|$. Razpolovišče $M$ daljice $CB$: $|CM| = \dfrac{|CB|}{2}$.« -/
theorem primer2_formula {A B C : P} (h : Wbtw ℝ A C B) :
    2 / 5 * dist A B = dist A B / 5 * 2 ∧ dist A B = dist A C + dist C B ∧
      dist C (midpoint ℝ C B) = dist C B / 2 :=
  ⟨by ring, vsota_delov.mp h, (povzetek_razpolovisce C B).1.trans (povzetek_razpolovisce C B).2⟩

example := primer2_formula (med_realna (a := 0) (b := 6) (c := 15) (by norm_num) (by norm_num))

/-- Primer 2, korak 1.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-2-korak-1
besedilo: »Ena petina daljice $AB$ je $15 : 5 = 3\,\text{cm}$, zato je $|AC| = 2 \cdot 3\,\text{cm} = 6\,\text{cm}$.« -/
theorem primer2_korak1 {A B C M : P} (h : Testo A B C M) :
    dist A B / 5 = 15 / 5 ∧ (15 : ℝ) / 5 = 3 ∧ dist A C = 2 * 3 ∧ (2 : ℝ) * 3 = 6 := by
  rw [h.2.1, (testo_vse h).1]; norm_num

example := primer2_korak1 testo_obstaja

/-- Primer 2, korak 2.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-2-korak-2
besedilo: »Točka $C$ leži na daljici $AB$, zato je $|CB| = |AB| - |AC| = 15\,\text{cm} - 6\,\text{cm} = 9\,\text{cm}$.« -/
theorem primer2_korak2 {A B C M : P} (h : Testo A B C M) :
    dist C B = dist A B - dist A C ∧ dist A B - dist A C = 15 - 6 ∧ (15 : ℝ) - 6 = 9 := by
  rw [h.2.1, (testo_vse h).1, (testo_vse h).2.1]; norm_num

example := primer2_korak2 testo_obstaja

/-- Primer 2, korak 3.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-2-korak-3
besedilo: »Točka $M$ razpolovi daljico $CB$: $|CM| = 9\,\text{cm} : 2 = 4{,}5\,\text{cm}$.« -/
theorem primer2_korak3 {A B C M : P} (h : Testo A B C M) :
    dist C M = dist M B ∧ dist C M = 9 / 2 ∧ (9 : ℝ) / 2 = 4.5 := by
  obtain ⟨-, -, h1, h2, -⟩ := testo_vse h
  rw [h1, h2]; norm_num

example := primer2_korak3 testo_obstaja

/-- Primer 2, korak 4.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-2-korak-4
besedilo: »Točka $M$ leži na daljici $CB$, zato $|AM| = |AC| + |CM| = 6\,\text{cm} + 4{,}5\,\text{cm} = 10{,}5\,\text{cm}$.« -/
theorem primer2_korak4 {A B C M : P} (h : Testo A B C M) :
    Wbtw ℝ C M B ∧ dist A M = dist A C + dist C M ∧ dist A C + dist C M = 6 + 4.5 ∧ (6 : ℝ) + 4.5 = 10.5 := by
  obtain ⟨h1, -, h2, -, h3⟩ := testo_vse h
  refine ⟨h.2.2.2 ▸ wbtw_midpoint ℝ C B, ?_, ?_, ?_⟩
  · rw [h1, h2, h3]; norm_num
  · rw [h1, h2]
  · norm_num

example := primer2_korak4 testo_obstaja

/-- Primer 2, korak 5: preizkus.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-2-korak-5
besedilo: »Preverimo: $|AB| - |MB| = 15\,\text{cm} - 4{,}5\,\text{cm} = 10{,}5\,\text{cm}$. Ujema se.« -/
theorem primer2_korak5 {A B C M : P} (h : Testo A B C M) :
    dist A B - dist M B = 15 - 4.5 ∧ (15 : ℝ) - 4.5 = 10.5 ∧ dist A M = dist A B - dist M B := by
  obtain ⟨-, -, -, h1, h2⟩ := testo_vse h
  rw [h.2.1, h1, h2]; norm_num

example := primer2_korak5 testo_obstaja

/-- Primer 2, odgovor.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-2-odgovor
besedilo: »Odgovor: $|AC| = 6\,\text{cm}$, $|CB| = 9\,\text{cm}$, $|CM| = 4{,}5\,\text{cm}$, $|AM| = 10{,}5\,\text{cm}$.« -/
theorem primer2_odgovor {A B C M : P} (h : Testo A B C M) :
    dist A C = 6 ∧ dist C B = 9 ∧ dist C M = 4.5 ∧ dist A M = 10.5 := by
  obtain ⟨h1, h2, h3, -, h4⟩ := testo_vse h
  exact ⟨h1, h2, h3, h4⟩

example := primer2_odgovor testo_obstaja

/-! ## Primer 3: ploščice -/

/-- Podatki Primera 3: premice a, b, c, d v ravnini, a ∥ b, c ⊥ a, d ∥ c, razdalja med a in b je 4, T ∈ a. -/
def Ploscice (a b c d : AffineSubspace ℝ P) (T : P) : Prop :=
  (Premica a ∧ Premica b ∧ Premica c ∧ Premica d) ∧ Vzporedni a b ∧ Pravokotni c a ∧ Vzporedni d c ∧
    (∃ X ∈ a, Metric.infDist X b = 4) ∧ T ∈ a

/-- Taka postavitev obstaja: a, b vodoravni na višini 4 in 0, c, d navpični.
pomozno -/
theorem ploscice_obstajajo : Ploscice (vod 4) (vod 0) (nav 0) (nav 3) (⟨7, 4⟩ : ℂ) := by
  refine ⟨⟨premica_vod _, premica_vod _, premica_nav _, premica_nav _⟩, vzporedni_vod (by norm_num),
    pravokotni_nav_vod _ _, vzporedni_nav (by norm_num), ⟨((4 : ℝ) * Complex.I : ℂ), ?_, ?_⟩, (mem_vod _ _).mpr rfl⟩
  · rw [mem_vod]; simp
  · rw [(razdalja_od_premice (p := vod 0) (N := 0) ((mem_vod _ _).mpr rfl) (zgled_pravokotna 4)).1]
    simp

/-- Primer 3, formula: a ∥ b, c ⊥ a ⇒ c ⊥ b; d ∥ c, c ⊥ a ⇒ d ⊥ a; razdalja med vzporednicama je povsod enaka.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-3-formula
besedilo: »Če je $a \parallel b$ in $c \perp a$, je $c \perp b$. Če je $d \parallel c$ in $c \perp a$, je $d \perp a$. Razdalja med vzporednicama je povsod enaka.« -/
theorem primer3_formula (hV : finrank ℝ V = 2) {a b c d : AffineSubspace ℝ P} {T : P} (h : Ploscice a b c d T) :
    Pravokotni c b ∧ Pravokotni d a ∧ ∀ X ∈ a, ∀ Y ∈ a, Metric.infDist X b = Metric.infDist Y b := by
  obtain ⟨⟨ha, hb, hc, hd⟩, hab, hca, hdc, -, -⟩ := h
  have hba : Vzporedni b a := fun X h1 h2 => hab X h2 h1
  have ho : d.direction ⟂ a.direction := (smer_vzporednih hV hd hc hdc).symm ▸ hca.1
  exact ⟨pravokotna_na_obe hV ha hb hc hab hca, ⟨ho, razlicni_smeri hV hd ha (smeri_razlicni hd ho)⟩,
    fun X hX Y hY => enako_narazen hV hb ha hba hX hY⟩

example := primer3_formula Complex.finrank_real_complex ploscice_obstajajo

/-- Primer 3 a).
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-3-a
besedilo: »Ker je $b$ vzporedna z $a$, $c$ seka tudi $b$ pod pravim kotom, torej $c \perp b$.« -/
theorem primer3_a (hV : finrank ℝ V = 2) {a b c d : AffineSubspace ℝ P} {T : P} (h : Ploscice a b c d T) :
    Pravokotni c b := (primer3_formula hV h).1

example := primer3_a Complex.finrank_real_complex ploscice_obstajajo

/-- Primer 3 b).
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-3-b
besedilo: »b) Premica $d$ je vzporedna s $c$, torej ima isto smer. Ker $c$ seka $a$ in $b$ pod pravim kotom, ju tako seka tudi $d$: $d \perp a$ in $d \perp b$.« -/
theorem primer3_b (hV : finrank ℝ V = 2) {a b c d : AffineSubspace ℝ P} {T : P} (h : Ploscice a b c d T) :
    d.direction = c.direction ∧ Pravokotni d a ∧ Pravokotni d b := by
  have h1 := (primer3_formula hV h).2.1
  obtain ⟨⟨ha, hb, hc, hd⟩, hab, -, hdc, -, -⟩ := h
  exact ⟨smer_vzporednih hV hd hc hdc, h1, pravokotna_na_obe hV ha hb hd hab h1⟩

example := primer3_b Complex.finrank_real_complex ploscice_obstajajo

/-- Primer 3 c).
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-3-c
besedilo: »c) Točka $T$ leži na $a$, razdalja med vzporednicama pa je povsod enaka, zato je razdalja $T$ od $b$ enaka $4\,\text{cm}$.« -/
theorem primer3_c (hV : finrank ℝ V = 2) {a b c d : AffineSubspace ℝ P} {T : P} (h : Ploscice a b c d T) :
    (∀ X ∈ a, Metric.infDist X b = 4) ∧ Metric.infDist T b = 4 := by
  have h1 := (primer3_formula hV h).2.2
  obtain ⟨-, -, -, -, ⟨X, hX, hX4⟩, hT⟩ := h
  exact ⟨fun Y hY => (h1 Y hY X hX).trans hX4, (h1 T hT X hX).trans hX4⟩

example := primer3_c Complex.finrank_real_complex ploscice_obstajajo

/-- Primer 3, odgovor.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-3-odgovor
besedilo: »Odgovor: $c \perp b$, $d \perp a$, $d \perp b$ in razdalja $T$ od $b$ je $4\,\text{cm}$.« -/
theorem primer3_odgovor (hV : finrank ℝ V = 2) {a b c d : AffineSubspace ℝ P} {T : P} (h : Ploscice a b c d T) :
    Pravokotni c b ∧ Pravokotni d a ∧ Pravokotni d b ∧ Metric.infDist T b = 4 :=
  ⟨primer3_a hV h, (primer3_b hV h).2.1, (primer3_b hV h).2.2, (primer3_c hV h).2⟩

example := primer3_odgovor Complex.finrank_real_complex ploscice_obstajajo

/-! ## Primer 4: valjar -/

/-- Podatki Primera 4: A, C, D, B so na daljici v tem vrstnem redu, |AB| = 42, |AC| = |DB| = 8, M je razpolovišče CD. -/
def Valjar (A B C D M : P) : Prop :=
  Wbtw ℝ A C D ∧ Wbtw ℝ A D B ∧ dist A B = 42 ∧ dist A C = 8 ∧ dist D B = 8 ∧ M = midpoint ℝ C D

/-- Taka postavitev obstaja: 0, 42, 8, 34, 21.
pomozno -/
theorem valjar_obstaja : Valjar (0 : ℝ) 42 8 34 21 := by
  refine ⟨med_realna (by norm_num) (by norm_num), med_realna (by norm_num) (by norm_num), ?_, ?_, ?_, ?_⟩
  · rw [Real.dist_eq]; norm_num
  · rw [Real.dist_eq]; norm_num
  · rw [Real.dist_eq]; norm_num
  · rw [midpoint_eq_smul_add, invOf_eq_inv, smul_eq_mul]; norm_num

/-- Primer 4, formula: za točke A, C, D, B v tem vrstnem redu je |AB| = |AC| + |CD| + |DB|, razpolovišče M daljice CD ima
|CM| = |CD|/2.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-4-formula
besedilo: »$|AB| = |AC| + |CD| + |DB|$ in $|CM| = \dfrac{|CD|}{2}$« -/
theorem primer4_formula {A B C D : P} (h1 : Wbtw ℝ A C D) (h2 : Wbtw ℝ A D B) :
    dist A B = dist A C + dist C D + dist D B ∧ dist C (midpoint ℝ C D) = dist C D / 2 :=
  ⟨by rw [vsota_delov.mp h2, vsota_delov.mp h1],
    (povzetek_razpolovisce C D).1.trans (povzetek_razpolovisce C D).2⟩

example := primer4_formula valjar_obstaja.1 valjar_obstaja.2.1

/-- Primer 4, korak 1.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-4-korak-1
besedilo: »Od celega valjarja odštejemo oba ročaja: $|CD| = 42\,\text{cm} - 8\,\text{cm} - 8\,\text{cm} = 26\,\text{cm}$.« -/
theorem primer4_korak1 {A B C D M : P} (h : Valjar A B C D M) :
    dist C D = dist A B - dist A C - dist D B ∧ dist C D = 42 - 8 - 8 ∧ (42 : ℝ) - 8 - 8 = 26 := by
  obtain ⟨h1, h2, h3, h4, h5, -⟩ := h
  have := (primer4_formula h1 h2).1
  exact ⟨by linarith, by linarith, by norm_num⟩

example := primer4_korak1 valjar_obstaja

/-- Primer 4, korak 2: |AM| = |AC| + |CM|.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-4-korak-2
besedilo: »Točka $M$ razpolovi daljico $CD$. Izračunaj $|CM|$, nato še $|AM| = |AC| + |CM|$.« -/
theorem primer4_korak2 {A B C D M : P} (h : Valjar A B C D M) :
    dist C M = dist M D ∧ dist A M = dist A C + dist C M := by
  obtain ⟨h1, -, -, -, -, rfl⟩ := h
  have h2 := povzetek_razpolovisce C D
  have h3 := vsota_delov.mp h1
  have h4 := dist_triangle A C (midpoint ℝ C D)
  have h5 := dist_triangle A (midpoint ℝ C D) D
  exact ⟨h2.1, by apply le_antisymm <;> linarith [h2.1, h2.2]⟩

example := primer4_korak2 valjar_obstaja

/-- Če sta dela AC in DB na koncih daljice enako dolga, je razpolovišče daljice CD tudi razpolovišče daljice AB.
pomozno -/
theorem rocaja {A B C D : P} (h1 : Wbtw ℝ A C D) (h2 : Wbtw ℝ A D B) (h : dist A C = dist D B) :
    midpoint ℝ C D = midpoint ℝ A B := by
  have k1 := h1.dist_add_dist
  have k2 := h2.dist_add_dist
  have m1 : dist C (midpoint ℝ C D) = dist C D / 2 := by
    rw [dist_left_midpoint, Real.norm_of_nonneg (by norm_num)]; ring
  have m2 : dist (midpoint ℝ C D) D = dist C D / 2 := by
    rw [dist_midpoint_right, Real.norm_of_nonneg (by norm_num)]; ring
  have t1 := dist_triangle A C (midpoint ℝ C D)
  have t2 := dist_triangle (midpoint ℝ C D) D B
  have t3 := dist_triangle A (midpoint ℝ C D) B
  exact eq_midpoint_of_dist_eq_half (by linarith) (by linarith)

example := rocaja valjar_obstaja.1 valjar_obstaja.2.1 (valjar_obstaja.2.2.2.1.trans valjar_obstaja.2.2.2.2.1.symm)

/-- Primer 4, rezultat: |CM| = 13, |AM| = 21 = 42 : 2, M je tudi razpolovišče valjarja AB; zadnji člen
pove, da to velja za poljuben valjar z enakima ročajema (`rocaja`).
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#primer-4-odgovor
besedilo: »$|CM| = 26\,\text{cm} : 2 = 13\,\text{cm}$ in $|AM| = 8\,\text{cm} + 13\,\text{cm} = 21\,\text{cm}$. To je ravno $42\,\text{cm} : 2$: ker sta ročaja enaka, je sredina valjarja hkrati sredina srednjega dela.« -/
theorem primer4_odgovor {A B C D M : P} (h : Valjar A B C D M) :
    (dist C M = 26 / 2 ∧ (26 : ℝ) / 2 = 13) ∧ (dist A M = 8 + 13 ∧ (8 : ℝ) + 13 = 21) ∧ (21 : ℝ) = 42 / 2 ∧
      M = midpoint ℝ A B ∧
      ∀ A B C D : P, Wbtw ℝ A C D → Wbtw ℝ A D B → dist A C = dist D B → midpoint ℝ C D = midpoint ℝ A B := by
  have k1 := primer4_korak1 h
  have k2 := primer4_korak2 h
  obtain ⟨h1, h2, h3, h4, h5, hM⟩ := h
  have k3 := povzetek_razpolovisce C D
  rw [← hM] at k3
  have hC : dist C M = 13 := by linarith [k3.1, k3.2, k1.2.1]
  have hA : dist A M = 21 := by linarith [k2.2]
  have hB : dist M B = 21 := by
    have t1 := dist_triangle M D B
    have t2 := dist_triangle A M B
    apply le_antisymm <;> linarith [k2.1]
  refine ⟨⟨by rw [hC]; norm_num, by norm_num⟩, ⟨by rw [hA]; norm_num, by norm_num⟩, by norm_num, ?_,
    fun _ _ _ _ => rocaja⟩
  exact eq_midpoint_of_dist_eq_half (by rw [hA, h3]; norm_num) (by rw [hB, h3]; norm_num)

example := primer4_odgovor valjar_obstaja

/-! ## Postopek A -/

/-- Podatki Postopka A: T na daljici AB, |AB| = 24, TB je za 6 daljša od AT. -/
def Deli (A B T : P) : Prop := Wbtw ℝ A T B ∧ dist A B = 24 ∧ dist T B = dist A T + 6

/-- Taka postavitev obstaja: 0, 24, 9.
pomozno -/
theorem deli_obstajajo : Deli (0 : ℝ) 24 9 := by
  refine ⟨med_realna (by norm_num) (by norm_num), ?_, ?_⟩
  · rw [Real.dist_eq]; norm_num
  · rw [Real.dist_eq, Real.dist_eq]; norm_num

/-- Postopek A, korak 2: |AT| = x ⇒ |TB| = x + 6.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#postopek-a-2
besedilo: »Potem je $|TB| = x + 6$ (v centimetrih).« -/
theorem postopekA_2 {A B T : P} (h : Deli A B T) {x : ℝ} (hx : dist A T = x) : dist T B = x + 6 := by
  rw [h.2.2, hx]

example := postopekA_2 deli_obstajajo rfl

/-- Postopek A, korak 3: enačba za x.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#postopek-a-3
besedilo: »Ker $T$ leži na daljici $AB$, je $|AT| + |TB| = |AB|$, torej $x + x + 6 = 24$.« -/
theorem postopekA_3 {A B T : P} (h : Deli A B T) {x : ℝ} (hx : dist A T = x) :
    dist A T + dist T B = dist A B ∧ x + x + 6 = 24 := by
  have h1 := vsota_delov.mp h.1
  have h2 := postopekA_2 h hx
  exact ⟨h1.symm, by linarith [h.2.1]⟩

example := postopekA_3 deli_obstajajo rfl

/-- Postopek A, korak 4: enačba ima edino rešitev x = 9.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#postopek-a-4
besedilo: »Dvakrat $x$ je $2 \cdot x$, zato $2 \cdot x + 6 = 24$. S sklepanjem: $2 \cdot x = 24 - 6 = 18$ in $x = 18 : 2 = 9$.« -/
theorem postopekA_4 (x : ℝ) : (x + x + 6 = 24 ↔ 2 * x + 6 = 24) ∧ (2 * x + 6 = 24 ↔ 2 * x = 24 - 6) ∧
    (24 : ℝ) - 6 = 18 ∧ (2 * x = 18 ↔ x = 18 / 2) ∧ (18 : ℝ) / 2 = 9 := by
  refine ⟨?_, ?_, by norm_num, ?_, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Postopek A, korak 5: pogoja (|AB| = 24, |TB| = |AT| + 6) veljata natanko pri |AT| = 9, |TB| = 15.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#postopek-a-5
besedilo: »$|AT| = 9\,\text{cm}$ in $|TB| = 9 + 6 = 15\,\text{cm}$.« -/
theorem postopekA_5 {A B T : P} (h : Wbtw ℝ A T B) :
    (Deli A B T ↔ dist A T = 9 ∧ dist T B = 9 + 6) ∧ (9 : ℝ) + 6 = 15 := by
  have h1 := vsota_delov.mp h
  refine ⟨⟨fun hd => ?_, fun hd => ⟨h, ?_, ?_⟩⟩, by norm_num⟩
  · have h2 := hd.2.1
    have h3 := hd.2.2
    constructor <;> linarith
  · linarith [hd.1, hd.2]
  · linarith [hd.1, hd.2]

example := postopekA_5 deli_obstajajo.1

/-- Postopek A, korak 6: preizkus.
trditev: MAT-OS-6/osnovni-geometrijski-pojmi#postopek-a-6
besedilo: »Preverimo: $9 + 15 = 24$ in $15 - 9 = 6$. Res.« -/
theorem postopekA_6 : (9 : ℝ) + 15 = 24 ∧ (15 : ℝ) - 9 = 6 := by norm_num

end Evklid.Lekcije.MAT_OS_6.OsnovniGeometrijskiPojmi
