/-
vir: content/lessons/KEM-SS-3/ogljikovodiki.md
sha256: c738b6d03e96fa189b65d086926e8d3f154dfafc39b41a5633e5705609669447
Model: ogljikovodik je graf ogljikov (vozlišča so atomi C, povezave vezi C–C); vsak ogljik ima štiri vezi, zato nosi 4 − (vezi do ogljikov) vodikov. Odprta veriga, tudi razvejana, je
drevo; dvojna oziroma trojna vez med povezanima ogljikoma doda eno oziroma dve vezi, enojni obroč je graf z enako povezavami kot ogljiki. Za enačbe je delec preslikava elementov v
število atomov, enačba je urejena, če ohranja atome. A_r(C) = 12, A_r(H) = 1; enote so izpuščene.
Ni v Leanu: poimenovanje in iskanje najdaljše verige (razen štetja mest z drugega konca), delokalizacija elektronov in dolžine vezi v benzenu, koti, reaktivnost in energije vezi,
razbarvanje bromovice, nafta, destilacija in vrelišča, učinek tople grede, uporaba, risbe, prispodobe, simulacija in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.Ogljikovodiki

/-- Kemijski elementi lekcije in naboj `q`. -/
inductive El | H | C | Br | Cl | q
  deriving DecidableEq

/-- Delec kot preslikava: število atomov vsakega elementa in naboj (`q`). -/
abbrev Snov := El → ℤ

/-- Skupno število atomov elementa oziroma skupni naboj na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Snov)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: ohranjeni so atomi vsakega elementa in naboj. -/
def Urejena (L D : List (ℤ × Snov)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Množina (mol) atomov elementa v danih množinah snovi. -/
noncomputable def mol (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa in naboj. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, mol L e = mol D e

/-- CH3CH3 -/
def CH3CH3 : Snov | .C => 2 | .H => 6 | _ => 0

/-- C2H6 -/
def C2H6 : Snov | .C => 2 | .H => 6 | _ => 0

/-- C2H4 -/
def C2H4 : Snov | .C => 2 | .H => 4 | _ => 0

/-- C2H2 -/
def C2H2 : Snov | .C => 2 | .H => 2 | _ => 0

/-- C3H6 -/
def C3H6 : Snov | .C => 3 | .H => 6 | _ => 0

/-- C3H8 -/
def C3H8 : Snov | .C => 3 | .H => 8 | _ => 0

/-- H -/
def sH : Snov | .H => 1 | _ => 0

/-- C3H4 -/
def C3H4 : Snov | .C => 3 | .H => 4 | _ => 0

/-- CH2 -/
def CH2 : Snov | .C => 1 | .H => 2 | _ => 0

/-- C6H12 -/
def C6H12 : Snov | .C => 6 | .H => 12 | _ => 0

/-- HCCH -/
def HCCH : Snov | .H => 2 | .C => 2 | _ => 0

/-- Br2 -/
def Br2 : Snov | .Br => 2 | _ => 0

/-- CHBrCHBr -/
def CHBrCHBr : Snov | .C => 2 | .H => 2 | .Br => 2 | _ => 0

/-- CHBr2CHBr2 -/
def CHBr2CHBr2 : Snov | .C => 2 | .H => 2 | .Br => 4 | _ => 0

/-- HCl -/
def HCl : Snov | .H => 1 | .Cl => 1 | _ => 0

/-- CH2CHCl -/
def CH2CHCl : Snov | .C => 2 | .H => 3 | .Cl => 1 | _ => 0

/-- C6H10 -/
def C6H10 : Snov | .C => 6 | .H => 10 | _ => 0

/-- C6H10Br2 -/
def C6H10Br2 : Snov | .C => 6 | .H => 10 | .Br => 2 | _ => 0

/-- C4H10 -/
def C4H10 : Snov | .C => 4 | .H => 10 | _ => 0

/-- C4H8 -/
def C4H8 : Snov | .C => 4 | .H => 8 | _ => 0

/-- C4H6 -/
def C4H6 : Snov | .C => 4 | .H => 6 | _ => 0

/-- CH3 -/
def CH3 : Snov | .C => 1 | .H => 3 | _ => 0

/-- CH -/
def CH : Snov | .C => 1 | .H => 1 | _ => 0

/-- CH3CH(CH3)CH3 -/
def CH3CH_CH3_CH3 : Snov | .C => 4 | .H => 10 | _ => 0

/-- CH3CH2CH2CH3 -/
def CH3CH2CH2CH3 : Snov | .C => 4 | .H => 10 | _ => 0

/-- C -/
def sC : Snov | .C => 1 | _ => 0

/-- C6H6 -/
def C6H6 : Snov | .C => 6 | .H => 6 | _ => 0

/-- C7H8 -/
def C7H8 : Snov | .C => 7 | .H => 8 | _ => 0

/-- C25H52 -/
def C25H52 : Snov | .C => 25 | .H => 52 | _ => 0

/-- CH2CHCH2CH3 -/
def CH2CHCH2CH3 : Snov | .C => 4 | .H => 8 | _ => 0

/-- HCCCH2CH3 -/
def HCCCH2CH3 : Snov | .H => 6 | .C => 4 | _ => 0

/-- C8H14 -/
def C8H14 : Snov | .C => 8 | .H => 14 | _ => 0

/-- CH3CCCH3 -/
def CH3CCCH3 : Snov | .C => 4 | .H => 6 | _ => 0

/-- CH3CBrCBrCH3 -/
def CH3CBrCBrCH3 : Snov | .C => 4 | .H => 6 | .Br => 2 | _ => 0

/-- CH3CBr2CBr2CH3 -/
def CH3CBr2CBr2CH3 : Snov | .C => 4 | .H => 6 | .Br => 4 | _ => 0

/-- Relativne atomske mase iz lekcije. -/
noncomputable def Ar : El → ℝ | .H => 1 | .C => 12 | _ => 0

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := Ar .H * f .H + Ar .C * f .C

/-- Alkan CₙH₂ₙ₊₂. -/
def alkan (n : ℤ) : Snov | .C => n | .H => 2 * n + 2 | _ => 0
/-- Alken (tudi cikloalkan) CₙH₂ₙ. -/
def alken (n : ℤ) : Snov | .C => n | .H => 2 * n | _ => 0
/-- Alkin CₙH₂ₙ₋₂. -/
def alkin (n : ℤ) : Snov | .C => n | .H => 2 * n - 2 | _ => 0

section Zgradba

variable {V : Type} [Fintype V]

/-- Vezi ogljika w, ki ostanejo za vodik: 4, manj vezi do sosednjih C, manj m dodatnih vezi, če je w eden od ogljikov u in v. -/
def prosteVezi [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (u v : V) (m : ℤ) (w : V) : ℤ :=
  4 - (G.degree w : ℤ) - if w ∈ ({u, v} : Finset V) then m else 0

/-- Število vodikov v molekuli z m dodatnimi vezmi med ogljikoma u in v. -/
def vodiki [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (u v : V) (m : ℤ) : ℤ := ∑ w, prosteVezi G u v m w

/-- Odprta veriga z m dodatnimi vezmi med povezanima ogljikoma ima 2n + 2 − 2m vodikov.
pomozno -/
theorem vodiki_drevo [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (hG : G.IsTree) {u v : V} (h : G.Adj u v) (m : ℤ) :
    vodiki G u v m = 2 * Fintype.card V + 2 - 2 * m := by
  have h1 := hG.card_edgeFinset
  have h2 := G.sum_degrees_eq_twice_card_edges
  have h3 : (∑ w, (G.degree w : ℤ)) = 2 * G.edgeFinset.card := by exact_mod_cast h2
  have h4 : (G.edgeFinset.card : ℤ) + 1 = Fintype.card V := by exact_mod_cast h1
  unfold vodiki prosteVezi
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, h3, Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, Finset.sum_const, Finset.card_pair h.ne,
    Finset.card_univ]
  simp only [nsmul_eq_mul]; push_cast; linarith

/-- Popolni graf na dveh ogljikih (etan, eten, etin) je drevo.
pomozno -/
theorem dva_ogljika : (⊤ : SimpleGraph (Fin 2)).IsTree := by
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨SimpleGraph.connected_top, ?_⟩
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]; decide

/-! ## Razlaga -/

/-- Z eno vezjo C–C ostanejo vsakemu ogljiku tri; dva CH₃ dasta C₂H₆.
trditev: KEM-SS-3/ogljikovodiki#etan
besedilo: »Če dva atoma C povežemo z enojno vezjo, ostanejo vsakemu še 3 vezi za vodik. Nastane etan $\mathrm{CH_3{-}CH_3}$ oziroma $\mathrm{C_2H_6}$« -/
theorem etan : (4 - 1 : ℤ) = 3 ∧ (∀ w : Fin 2, 4 - ((⊤ : SimpleGraph (Fin 2)).degree w : ℤ) = 3) ∧ ∀ e, CH3CH3 e = C2H6 e := by
  refine ⟨by norm_num, by decide, by intro e; cases e <;> rfl⟩

/-- Vsaka odprta (tudi razvejana) veriga n ogljikov s samimi enojnimi vezmi ima 2n + 2 vodikov.
trditev: KEM-SS-3/ogljikovodiki#alkani
besedilo: »Splošna formula alkanov je $\mathrm{C}_n\mathrm{H}_{2n+2}$ (brez obročev), kjer je $n$ število atomov C.« -/
theorem alkani (G : SimpleGraph V) [DecidableRel G.Adj] (hG : G.IsTree) : ∑ w, (4 - (G.degree w : ℤ)) = 2 * Fintype.card V + 2 := by
  have h1 := hG.card_edgeFinset
  have h3 : (∑ w, (G.degree w : ℤ)) = 2 * G.edgeFinset.card := by exact_mod_cast G.sum_degrees_eq_twice_card_edges
  have h4 : (G.edgeFinset.card : ℤ) + 1 = Fintype.card V := by exact_mod_cast h1
  rw [Finset.sum_sub_distrib, h3, Finset.sum_const, Finset.card_univ]
  simp only [nsmul_eq_mul]; push_cast; linarith

example := alkani (⊤ : SimpleGraph (Fin 2)) dva_ogljika

/-- Ena dodatna vez med sosednjima ogljikoma odprte verige: 2n vodikov, dva manj kot pri alkanu.
trditev: KEM-SS-3/ogljikovodiki#alkeni
besedilo: »Imajo 2 atoma H manj kot alkan z enakim številom C, torej $\mathrm{C}_n\mathrm{H}_{2n}$ (brez obročev).« -/
theorem alkeni [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (hG : G.IsTree) {u v : V} (h : G.Adj u v) : vodiki G u v 1 = 2 * Fintype.card V ∧ vodiki G u v 1 = vodiki G u v 0 - 2 := by
  rw [vodiki_drevo G hG h, vodiki_drevo G hG h]; constructor <;> ring

example := alkeni (⊤ : SimpleGraph (Fin 2)) dva_ogljika (u := 0) (v := 1) (by decide)

/-- Dve dodatni vezi med sosednjima ogljikoma odprte verige: 2n − 2 vodikov.
trditev: KEM-SS-3/ogljikovodiki#alkini
besedilo: »Spojine s trojno vezjo so **alkini**, s končnico **-in** in splošno formulo $\mathrm{C}_n\mathrm{H}_{2n-2}$ (brez obročev).« -/
theorem alkini [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (hG : G.IsTree) {u v : V} (h : G.Adj u v) : vodiki G u v 2 = 2 * Fintype.card V - 2 := by
  rw [vodiki_drevo G hG h]; ring

example := alkini (⊤ : SimpleGraph (Fin 2)) dva_ogljika (u := 0) (v := 1) (by decide)

/-- Splošne formule dajo pri n = 2 formule etana, etena in etina.
trditev: KEM-SS-3/ogljikovodiki#tabela-formul
besedilo: »| formula | $\mathrm{C_2H_6}$ | $\mathrm{C_2H_4}$ | $\mathrm{C_2H_2}$ |« -/
theorem tabela_formul : (∀ e, alkan 2 e = C2H6 e) ∧ (∀ e, alken 2 e = C2H4 e) ∧ ∀ e, alkin 2 e = C2H2 e := by
  refine ⟨?_, ?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-- Vodiki v odprti verigi n ogljikov z enojno, dvojno in trojno vezjo med povezanima ogljikoma u in v.
trditev: KEM-SS-3/ogljikovodiki#tabela-splosno
besedilo: »| splošno | $\mathrm{C}_n\mathrm{H}_{2n+2}$ | $\mathrm{C}_n\mathrm{H}_{2n}$ | $\mathrm{C}_n\mathrm{H}_{2n-2}$ |« -/
theorem tabela_splosno [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (hG : G.IsTree) {u v : V} (h : G.Adj u v) :
    vodiki G u v 0 = 2 * Fintype.card V + 2 ∧ vodiki G u v 1 = 2 * Fintype.card V ∧ vodiki G u v 2 = 2 * Fintype.card V - 2 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [vodiki_drevo G hG h] <;> ring

example := tabela_splosno (⊤ : SimpleGraph (Fin 2)) dva_ogljika (u := 0) (v := 1) (by decide)

/-- Vsaka dodatna vez vzame dva vodika; iz propana C₃H₈ nastaneta C₃H₆ in C₃H₄.
trditev: KEM-SS-3/ogljikovodiki#dodatna-vez
besedilo: »Propen $\mathrm{C_3H_6}$, propin $\mathrm{C_3H_4}$. Vsaka dodatna vez med ogljikoma »vzame« po en atom H vsakemu od njiju, skupaj 2 atoma H.« -/
theorem dodatna_vez [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (hG : G.IsTree) {u v : V} (h : G.Adj u v) (m : ℤ) :
    vodiki G u v (m + 1) = vodiki G u v m - 2 ∧ (∀ e, C3H6 e = C3H8 e - 2 * sH e) ∧ ∀ e, C3H4 e = C3H6 e - 2 * sH e := by
  refine ⟨by rw [vodiki_drevo G hG h, vodiki_drevo G hG h]; ring, ?_, ?_⟩ <;> (intro e; cases e <;> rfl)

example := dodatna_vez (⊤ : SimpleGraph (Fin 2)) dva_ogljika (u := 0) (v := 1) (by decide) 0

/-- Alkan z n + 1 ogljiki ima en člen CH₂ več kot alkan z n ogljiki.
trditev: KEM-SS-3/ogljikovodiki#homologna
besedilo: »Vsak naslednji alkan ima en člen $\mathrm{CH_2}$ več od prejšnjega« -/
theorem homologna (n : ℤ) : ∀ e, alkan (n + 1) e = alkan n e + CH2 e := by
  intro e; cases e <;> simp [alkan, CH2] <;> ring

/-- Enojni obroč s stranskimi verigami ima toliko vezi C–C kot ogljikov, zato 2n vodikov; cikloheksan je C₆H₁₂.
trditev: KEM-SS-3/ogljikovodiki#cikloalkan
besedilo: »njegova splošna formula $\mathrm{C}_n\mathrm{H}_{2n}$ je enaka kot pri alkenih« -/
theorem cikloalkan (G : SimpleGraph V) [DecidableRel G.Adj] (h : G.edgeFinset.card = Fintype.card V) : ∑ w, (4 - (G.degree w : ℤ)) = 2 * Fintype.card V ∧ ∀ e, alken 6 e = C6H12 e := by
  have h3 : (∑ w, (G.degree w : ℤ)) = 2 * G.edgeFinset.card := by exact_mod_cast G.sum_degrees_eq_twice_card_edges
  refine ⟨?_, by intro e; cases e <;> rfl⟩
  rw [Finset.sum_sub_distrib, h3, h, Finset.sum_const, Finset.card_univ]
  simp only [nsmul_eq_mul]; push_cast; ring

example := cikloalkan (⊤ : SimpleGraph (Fin 3)) (by decide)

/-- Vez med dvema ogljikoma zahteva vsaj dva; pri dveh sta to C₂H₄ in C₂H₂.
trditev: KEM-SS-3/ogljikovodiki#najmanjsi-alken
besedilo: »Z enim ogljikom je ni mogoče narediti, zato je najmanjši alken eten in najmanjši alkin etin.« -/
theorem najmanjsi_alken [DecidableEq V] (G : SimpleGraph V) {u v : V} (h : G.Adj u v) : 2 ≤ Fintype.card V ∧ (∀ e, alken 2 e = C2H4 e) ∧ ∀ e, alkin 2 e = C2H2 e := by
  refine ⟨?_, by intro e; cases e <;> rfl, by intro e; cases e <;> rfl⟩
  rw [← Finset.card_pair h.ne]; exact Finset.card_le_univ _

example := najmanjsi_alken (⊤ : SimpleGraph (Fin 2)) (u := 0) (v := 1) (by simp)

end Zgradba

/-- Prva stopnja adicije broma na etin.
trditev: KEM-SS-3/ogljikovodiki#brom-prva
besedilo: »$$\mathrm{HC{\equiv}CH + Br_2 \rightarrow CHBr{=}CHBr}$$« -/
theorem brom_prva : Urejena [(1, HCCH), (1, Br2)] [(1, CHBrCHBr)] := by
  (intro e; cases e <;> rfl)

/-- Druga stopnja adicije broma.
trditev: KEM-SS-3/ogljikovodiki#brom-druga
besedilo: »$$\mathrm{CHBr{=}CHBr + Br_2 \rightarrow CHBr_2{-}CHBr_2}$$« -/
theorem brom_druga : Urejena [(1, CHBrCHBr), (1, Br2)] [(1, CHBr2CHBr2)] := by
  (intro e; cases e <;> rfl)

/-- Do 1,1,2,2-tetrabromoetana porabi a molov etina 2a molov broma.
trditev: KEM-SS-3/ogljikovodiki#brom-dva-mola
besedilo: »En mol etina torej razbarva dva mola broma« -/
theorem brom_dva_mola (a b c : ℝ) : Ohranitev [(a, HCCH), (b, Br2)] [(c, CHBr2CHBr2)] ↔ b = 2 * a ∧ c = a := by
  constructor
  · intro h
    have hH := h .H
    have hC := h .C
    have hBr := h .Br
    simp [mol, HCCH, Br2, CHBr2CHBr2] at hH hC hBr
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h0, h1⟩ e
    cases e <;> simp [mol, HCCH, Br2, CHBr2CHBr2] <;> linarith

/-- Etin in HCl dasta kloroeten.
trditev: KEM-SS-3/ogljikovodiki#etin-hcl
besedilo: »Z enim molom HCl da etin kloroeten« -/
theorem etin_hcl : Urejena [(1, HCCH), (1, HCl)] [(1, CH2CHCl)] := by
  (intro e; cases e <;> rfl)

/-- Adicija broma na cikloheksen.
trditev: KEM-SS-3/ogljikovodiki#cikloheksen
besedilo: »$$\mathrm{C_6H_{10} + Br_2 \rightarrow C_6H_{10}Br_2}$$« -/
theorem cikloheksen : Urejena [(1, C6H10), (1, Br2)] [(1, C6H10Br2)] := by
  (intro e; cases e <;> rfl)

/-! ## Rešeni primeri -/

/-- Butan iz splošne formule alkanov.
trditev: KEM-SS-3/ogljikovodiki#p1-butan
besedilo: »Butan je alkan, zato ima $2 \cdot 4 + 2 = 10$ atomov H: $\mathrm{C_4H_{10}}$.« -/
theorem p1_butan : (2 * 4 + 2 : ℤ) = 10 ∧ ∀ e, alkan 4 e = C4H10 e := ⟨by norm_num, by intro e; cases e <;> rfl⟩

/-- Buten ima dva vodika manj.
trditev: KEM-SS-3/ogljikovodiki#p1-buten
besedilo: »Buten ima eno dvojno vez, torej 2 atoma H manj: $2 \cdot 4 = 8$, formula $\mathrm{C_4H_8}$.« -/
theorem p1_buten : alken 4 .H = alkan 4 .H - 2 ∧ (2 * 4 : ℤ) = 8 ∧ ∀ e, alken 4 e = C4H8 e := ⟨rfl, by norm_num, by intro e; cases e <;> rfl⟩

/-- Butin ima še dva vodika manj.
trditev: KEM-SS-3/ogljikovodiki#p1-butin
besedilo: »Butin ima trojno vez in še 2 atoma H manj: $2 \cdot 4 - 2 = 6$, formula $\mathrm{C_4H_6}$.« -/
theorem p1_butin : alkin 4 .H = alken 4 .H - 2 ∧ (2 * 4 - 2 : ℤ) = 6 ∧ ∀ e, alkin 4 e = C4H6 e := ⟨rfl, by norm_num, by intro e; cases e <;> rfl⟩

/-- Formule butana, butena in butina.
trditev: KEM-SS-3/ogljikovodiki#p1-odgovor
besedilo: »Odgovor: butan je $\mathrm{C_4H_{10}}$, buten $\mathrm{C_4H_8}$, butin $\mathrm{C_4H_6}$.« -/
theorem p1_odgovor : (∀ e, alkan 4 e = C4H10 e) ∧ (∀ e, alken 4 e = C4H8 e) ∧ ∀ e, alkin 4 e = C4H6 e := by
  refine ⟨?_, ?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-- Atomi v CH₃–CH(CH₃)–CH₃.
trditev: KEM-SS-3/ogljikovodiki#p2-atomi
besedilo: »Atomov C je $3 + 1 = 4$, atomov H je $3 + 1 + 3 + 3 = 10$, torej $\mathrm{C_4H_{10}}$.« -/
theorem p2_atomi : (3 + 1 : ℤ) = 4 ∧ (3 + 1 + 3 + 3 : ℤ) = 10 ∧ (∀ e, CH3 e + CH e + CH3 e + CH3 e = C4H10 e) := by
  refine ⟨by norm_num, by norm_num, by intro e; cases e <;> rfl⟩

/-- 2-metilpropan in butan CH₃CH₂CH₂CH₃ imata iste atome.
trditev: KEM-SS-3/ogljikovodiki#p2-izomer
besedilo: »Ima enako formulo kot butan v kartuši« -/
theorem p2_izomer : ∀ e, CH3CH_CH3_CH3 e = CH3CH2CH2CH3 e := by intro e; cases e <;> rfl

/-- Atomi v CH₃–C≡C–CH(CH₃)–CH₃.
trditev: KEM-SS-3/ogljikovodiki#p3-atomi
besedilo: »Štejemo: C je $5 + 1 = 6$, H je $3 + 3 + 1 + 3 = 10$ (C2 in C3 sta brez vodika). Formula je $\mathrm{C_6H_{10}}$.« -/
theorem p3_atomi : (5 + 1 : ℤ) = 6 ∧ (3 + 3 + 1 + 3 : ℤ) = 10 ∧ (∀ e, CH3 e + sC e + sC e + CH e + CH3 e + CH3 e = C6H10 e) := by
  refine ⟨by norm_num, by norm_num, by intro e; cases e <;> rfl⟩

/-- Splošna formula alkinov pri n = 6.
trditev: KEM-SS-3/ogljikovodiki#p3-preverba
besedilo: »Preverimo s splošno formulo alkinov: $2 \cdot 6 - 2 = 10$. Se ujema.« -/
theorem p3_preverba : (2 * 6 - 2 : ℤ) = 10 ∧ ∀ e, alkin 6 e = C6H10 e := ⟨by norm_num, by intro e; cases e <;> rfl⟩

/-- Vez med k in k + 1 v verigi n ogljikov dobi z drugega konca mesto n − k; pri n = 5, k = 2 je to 3, kar je več od 2.
trditev: KEM-SS-3/ogljikovodiki#p3-stevilcenje
besedilo: »Številčenje z desne bi dalo trojno vez na mestu 3. Z leve je številka manjša (2)« -/
theorem p3_stevilcenje : (∀ n k : ℤ, min (n + 1 - k) (n + 1 - (k + 1)) = n - k) ∧ (5 - 2 : ℤ) = 3 ∧ (2 : ℤ) < 3 := by
  refine ⟨fun n k => by omega, by norm_num, by norm_num⟩

/-- Benzen brez enega H in s skupino CH₃ je C₇H₈.
trditev: KEM-SS-3/ogljikovodiki#p4-toluen
besedilo: »C: $6 + 1 = 7$, H: $5 + 3 = 8$. Formula je $\mathrm{C_7H_8}$« -/
theorem p4_toluen : (6 + 1 : ℤ) = 7 ∧ (5 + 3 : ℤ) = 8 ∧ ∀ e, C6H6 e - sH e + CH3 e = C7H8 e := by
  refine ⟨by norm_num, by norm_num, by intro e; cases e <;> rfl⟩

/-- C₇H₈ ne ustreza ne formuli alkanov ne formuli alkenov pri n = 7.
trditev: KEM-SS-3/ogljikovodiki#p4-ni-alkan
besedilo: »Ni ne alkan ne alken« -/
theorem p4_ni_alkan : C7H8 .H ≠ alkan 7 .H ∧ C7H8 .H ≠ alken 7 .H := by decide

/-! ## Pogoste napake in povzetek -/

/-- Z drugega konca dobi dvojna vez pri pentenu mesto 5 − 3 = 2, metil pri butanu pa mesto 4 + 1 − 3 = 2.
trditev: KEM-SS-3/ogljikovodiki#napaka-stevilcenje
besedilo: »Če šteješ z drugega konca, dobiš pent-2-en in 2-metilbutan« -/
theorem napaka_stevilcenje : min (5 + 1 - 3) (5 + 1 - 4) = (2 : ℤ) ∧ (4 + 1 - 3 : ℤ) = 2 ∧ (2 : ℤ) < 3 := by decide

/-- Alkin ima štiri vodike manj kot alkan z istim n.
trditev: KEM-SS-3/ogljikovodiki#napaka-stirje
besedilo: »trojna vez, 4 atomi H manj kot alkan« -/
theorem napaka_stirje (n : ℤ) : alkin n .H = alkan n .H - 4 := by simp only [alkin, alkan]; ring

/-- Obe stopnji skupaj: etin in dva broma.
trditev: KEM-SS-3/ogljikovodiki#povzetek-stopnji
besedilo: »**Alkini** adirajo v dveh stopnjah (etin + $2\,\mathrm{Br_2}$)« -/
theorem povzetek_stopnji : Urejena [(1, HCCH), (1, Br2)] [(1, CHBrCHBr)] ∧ Urejena [(1, CHBrCHBr), (1, Br2)] [(1, CHBr2CHBr2)] ∧ Urejena [(1, HCCH), (2, Br2)] [(1, CHBr2CHBr2)] := by
  refine ⟨?_, ?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-! ## Preveri se -/

/-- Prva dodatna vez vzame dva vodika, obe skupaj štiri.
trditev: KEM-SS-3/ogljikovodiki#kviz-trojna
besedilo: »Vsaka dodatna vez med C vzame 2 atoma H, trojna vez torej 4.« -/
theorem kviz_trojna (n : ℤ) : alkan n .H - alken n .H = 2 ∧ alken n .H - alkin n .H = 2 ∧ alkan n .H - alkin n .H = 4 := by
  simp only [alkan, alken, alkin]; refine ⟨?_, ?_, ?_⟩ <;> omega

/-- Alkin ima 2n − 2 vodikov, štiri manj kot alkan.
trditev: KEM-SS-3/ogljikovodiki#kviz-alkini
besedilo: »Alkini imajo trojno vez C≡C, zato 4 atome H manj kot alkan z enakim številom C: $\mathrm{C}_n\mathrm{H}_{2n-2}$.« -/
theorem kviz_alkini (n : ℤ) : alkin n .H = 2 * n - 2 ∧ alkin n .H = alkan n .H - 4 := by
  refine ⟨rfl, ?_⟩
  simp only [alkan, alkin]; ring

/-- Dvojna vez med u in v: vsakemu od obeh ogljikov ostane za vodik ena vez manj kot pri enojni vezi.
trditev: KEM-SS-3/ogljikovodiki#kviz-ena-manj
besedilo: »Pri dvojni vezi gresta dve od njih k sosednjemu C, zato ostane za vodik ena vez manj na vsakem od obeh ogljikov.« -/
theorem kviz_ena_manj {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] {u v : V} (h : G.Adj u v)
    (w : V) (hw : w = u ∨ w = v) : u ≠ v ∧ prosteVezi G u v 1 w = prosteVezi G u v 0 w - 1 := by
  refine ⟨h.ne, ?_⟩
  simp [prosteVezi, hw]

example := kviz_ena_manj (⊤ : SimpleGraph (Fin 2)) (u := 0) (v := 1) (by decide) 0 (Or.inl rfl)

/-- Formula alkenov da 50, alkanov pa dva vodika več.
trditev: KEM-SS-3/ogljikovodiki#kviz-50
besedilo: »To je $2n$, formula alkenov. Alkani imajo na koncih verige še dva vodika: $2n + 2$.« -/
theorem kviz_50 : alken 25 .H = 50 ∧ alkan 25 .H = alken 25 .H + 2 := by decide

/-- Formula alkinov da pri n = 25 število 48.
trditev: KEM-SS-3/ogljikovodiki#kviz-48
besedilo: »To je $2n - 2$, formula alkinov« -/
theorem kviz_48 : alkin 25 .H = 2 * 25 - 2 ∧ alkin 25 .H = 48 := by decide

/-- Alkan s 25 ogljiki.
trditev: KEM-SS-3/ogljikovodiki#kviz-parafin
besedilo: »Alkani: $\mathrm{C}_n\mathrm{H}_{2n+2}$, torej $2 \cdot 25 + 2 = 52$. Formula je $\mathrm{C_{25}H_{52}}$.« -/
theorem kviz_parafin : (2 * 25 + 2 : ℤ) = 52 ∧ ∀ e, alkan 25 e = C25H52 e := ⟨by norm_num, by intro e; cases e <;> rfl⟩

/-- But-1-en je C₄H₈, dva vodika več od C₄H₆.
trditev: KEM-SS-3/ogljikovodiki#kviz-buten
besedilo: »But-1-en ima eno dvojno vez, zato je $\mathrm{C_4H_8}$. Za $\mathrm{C_4H_6}$ manjkata še 2 atoma H.« -/
theorem kviz_buten : (∀ e, CH2CHCH2CH3 e = C4H8 e) ∧ C4H6 .H = C4H8 .H - 2 := ⟨by intro e; cases e <;> rfl, rfl⟩

/-- C₄H₆ ima štiri vodike manj kot butan C₄H₁₀.
trditev: KEM-SS-3/ogljikovodiki#kviz-butan
besedilo: »Butan je nasičen, $\mathrm{C_4H_{10}}$. Formula $\mathrm{C_4H_6}$ ima 4 atome H manj« -/
theorem kviz_butan : (∀ e, alkan 4 e = C4H10 e) ∧ C4H6 .H = C4H10 .H - 4 := ⟨by intro e; cases e <;> rfl, rfl⟩

/-- C₄H₆ ustreza formuli alkinov natanko pri n = 4; but-1-in ima to formulo.
trditev: KEM-SS-3/ogljikovodiki#kviz-butin
besedilo: »$\mathrm{C_4H_6}$ ustreza $\mathrm{C}_n\mathrm{H}_{2n-2}$ za $n = 4$. Z eno večkratno vezjo je to alkin, na primer but-1-in ($\mathrm{HC{\equiv}C{-}CH_2{-}CH_3}$).« -/
theorem kviz_butin : (∀ n : ℤ, (∀ e, C4H6 e = alkin n e) ↔ n = 4) ∧ ∀ e, HCCCH2CH3 e = C4H6 e := by
  refine ⟨fun n => ⟨fun h => ?_, ?_⟩, by intro e; cases e <;> rfl⟩
  · have := h .C; simp only [C4H6, alkin] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Alkan z osmimi ogljiki ima 18 vodikov, alkin štiri manj.
trditev: KEM-SS-3/ogljikovodiki#kviz-18
besedilo: »To je alkan, $\mathrm{C}_n\mathrm{H}_{2n+2}$. Trojna vez pomeni $4$ atome H manj.« -/
theorem kviz_18 : alkan 8 .H = 18 ∧ alkin 8 .H = alkan 8 .H - 4 := by decide

/-- Alken z osmimi ogljiki ima 16 vodikov, alkin dva manj.
trditev: KEM-SS-3/ogljikovodiki#kviz-16
besedilo: »To je alken, $\mathrm{C}_n\mathrm{H}_{2n}$. Alkini imajo še $2$ atoma H manj.« -/
theorem kviz_16 : alken 8 .H = 16 ∧ alkin 8 .H = alken 8 .H - 2 := by decide

/-- Alkin z osmimi ogljiki.
trditev: KEM-SS-3/ogljikovodiki#kviz-14
besedilo: »Alkini: $\mathrm{C}_n\mathrm{H}_{2n-2}$, torej $2 \cdot 8 - 2 = 14$. Formula je $\mathrm{C_8H_{14}}$.« -/
theorem kviz_14 : (2 * 8 - 2 : ℤ) = 14 ∧ ∀ e, alkin 8 e = C8H14 e := ⟨by norm_num, by intro e; cases e <;> rfl⟩

/-- Deljenje samo z 12 da 4,67; enota CH₂ ima maso 14.
trditev: KEM-SS-3/ogljikovodiki#kviz-467
besedilo: »Molsko maso si delil le z $12$. Alken ima formulo $\mathrm{C}_n\mathrm{H}_{2n}$, vsaka enota $\mathrm{CH_2}$ tehta $14$.« -/
theorem kviz_467 :
    |(56 / 12 : ℝ) - 4.67| < 0.005 ∧ M CH2 = 14 := by
  refine ⟨?_, ?_⟩ <;> norm_num [abs_lt, M, Ar, CH2]

/-- Molska masa CₙH₂ₙ je 14n; enaka 56 je natanko pri n = 4.
trditev: KEM-SS-3/ogljikovodiki#kviz-alken-masa
besedilo: »$\mathrm{C}_n\mathrm{H}_{2n}$: $12n + 2n = 14n = 56$, $n = 4$. To je buten, $\mathrm{C_4H_8}$.« -/
theorem kviz_alken_masa (n : ℤ) : M (alken n) = 12 * n + 2 * n ∧ M (alken n) = 14 * n ∧ (M (alken n) = 56 ↔ n = 4) ∧ ∀ e, alken 4 e = C4H8 e := by
  have h : M (alken n) = 14 * n := by simp only [M, Ar, alken]; push_cast; ring
  refine ⟨by rw [h]; ring, h, ?_, by intro e; cases e <;> rfl⟩
  rw [h]
  constructor
  · intro g; have : (n : ℝ) = 4 := by linarith
    exact_mod_cast this
  · rintro rfl; norm_num

/-- En mol broma da 1,2-dibromoeten, dva mola tetrabromoetan.
trditev: KEM-SS-3/ogljikovodiki#kviz-en-mol
besedilo: »En mol broma nasiti le eno od dveh dodatnih vezi in nastane 1,2-dibromoeten. Za tetrabromoetan potrebuješ $2$ mola $\mathrm{Br_2}$.« -/
theorem kviz_en_mol : Urejena [(1, HCCH), (1, Br2)] [(1, CHBrCHBr)] ∧
    Urejena [(1, HCCH), (2, Br2)] [(1, CHBr2CHBr2)] := by
  refine ⟨?_, ?_⟩ <;> (intro e; cases e <;> rfl)

/-- But-2-in in brom v dveh stopnjah.
trditev: KEM-SS-3/ogljikovodiki#kviz-dibromobuten
besedilo: »Trojna vez sprejme dve molekuli broma v dveh stopnjah: najprej nastane 2,3-dibromobut-2-en, nato 2,2,3,3-tetrabromobutan, $\mathrm{CH_3{-}CBr_2{-}CBr_2{-}CH_3}$.« -/
theorem kviz_dibromobuten : Urejena [(1, CH3CCCH3), (1, Br2)] [(1, CH3CBrCBrCH3)] ∧
    Urejena [(1, CH3CBrCBrCH3), (1, Br2)] [(1, CH3CBr2CBr2CH3)] := by
  refine ⟨?_, ?_⟩ <;> (intro e; cases e <;> rfl)

end Evklid.Lekcije.KEM_SS_3.Ogljikovodiki
