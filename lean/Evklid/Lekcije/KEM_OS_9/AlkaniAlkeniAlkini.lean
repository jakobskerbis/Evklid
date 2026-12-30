/-
vir: content/lessons/KEM-OS-9/alkani-alkeni-alkini.md
sha256: 484645e2522edd05a2f2da93e836c5500ca4c10c1852f16ca137e55faf08aeda
Model: molekula je povezano ogrodje iz oštevilčenih atomov C (od 0) s seznamom vezi med njimi (enojna, dvojna, trojna = 1, 2, 3 skupni pari). Vsak C ima
štiri vezi, vsak H eno, zato je na atomu C toliko H, kolikor vezi manjka do 4. Alkan ima same enojne vezi in nobenega obroča (n − 1 vezi), `Vrsta 2`
(alken) eno dvojno, `Vrsta 3` (alkin) eno trojno, druge enojne; veriga je lahko tudi razvejana. Trditve o formulah veljajo za vse take molekule.
Dve ogrodji imata isto zgradbo, če ju prevede preštevilčenje atomov; izomera imata enako formulo in različno zgradbo. Številka v imenu je manjša od
leg večkratne vezi, šteto z obeh koncev verige. Najdaljša veriga je najdaljša pot po različnih sosednjih atomih C. Molske mase C 12 in H 1 g/mol.
Ni v Leanu: vrelišča (merjeni podatki) in njihova odvisnost od dolžine ter razvejanosti, agregatna stanja, topnost, gostota, gorenje, bromovica,
reaktivnost, eten in zorenje, koreni in končnice imen (dogovor), pravilo 2,2-dimetil- (dogovor), zgodba, simulacija, besedila nalog.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option maxRecDepth 40000

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.AlkaniAlkeniAlkini

/-- Vez med dvema atomoma C: številki atomov (manjša, večja) in red vezi (1 enojna, 2 dvojna, 3 trojna). -/
abbrev Vez := ℕ × ℕ × ℕ

/-- Število vezi atoma C s številko `i` do sosednjih atomov C (dvojna šteje 2, trojna 3). -/
def stopnja (v : List Vez) (i : ℕ) : ℕ :=
  (v.map fun t => (if t.1 = i then t.2.2 else 0) + (if t.2.1 = i then t.2.2 else 0)).sum

/-- Število atomov H na atomu C s številko `i`: kolikor manjka do štirih vezi. -/
def naC (v : List Vez) (i : ℕ) : ℕ := 4 - stopnja v i

/-- Število vseh atomov H v molekuli z `n` atomi C. -/
def vodiki (n : ℕ) (v : List Vez) : ℕ := ∑ i ∈ Finset.range n, naC v i

/-- Racionalna formula: število H v skupinah po vrsti atomov C. -/
def skupine (n : ℕ) (v : List Vez) : List ℕ := (List.range n).map (naC v)

/-- Število vseh skupnih parov med atomi C. -/
def pari (v : List Vez) : ℕ := (v.map fun t => t.2.2).sum

/-- Ogrodje z `n` atomi C (številke 0 … n − 1) je veljavna povezana molekula: vsak naslednji atom je vezan na kakega prejšnjega,
med dvema atomoma je največ ena (enojna, dvojna ali trojna) vez in noben C nima več kot štirih vezi. -/
abbrev Molekula (n : ℕ) (v : List Vez) : Prop :=
  (∀ t ∈ v, t.1 < t.2.1 ∧ t.2.1 < n ∧ 1 ≤ t.2.2 ∧ t.2.2 ≤ 3) ∧ (v.map fun t => (t.1, t.2.1)).Nodup ∧
    (∀ j < n, 0 < j → ∃ t ∈ v, t.2.1 = j) ∧ ∀ i < n, stopnja v i ≤ 4

/-- Red vezi med atomoma `i` in `j` (0, če nista vezana). -/
def red (v : List Vez) (i j : ℕ) : ℕ :=
  (v.map fun t => if (t.1 = i ∧ t.2.1 = j) ∨ (t.1 = j ∧ t.2.1 = i) then t.2.2 else 0).sum

/-- Ogrodji imata isto zgradbo: preštevilčenje atomov eno prevede v drugo. -/
abbrev IstaZgradba (n : ℕ) (v w : List Vez) : Prop :=
  ∃ π : Equiv.Perm (Fin n), ∀ i j : Fin n, red v i j = red w (π i) (π j)

/-- Vsaka vez se šteje pri obeh svojih atomih.
pomozno -/
theorem vsota_stopenj (n : ℕ) (v : List Vez) (h : ∀ t ∈ v, t.1 < n ∧ t.2.1 < n) :
    ∑ i ∈ Finset.range n, stopnja v i = 2 * pari v := by
  induction v with
  | nil => simp [stopnja, pari]
  | cons t v ih =>
    have ht := h t (by simp)
    have ih' := ih fun s hs => h s (by simp [hs])
    have e : ∀ i, stopnja (t :: v) i = ((if t.1 = i then t.2.2 else 0) + (if t.2.1 = i then t.2.2 else 0)) + stopnja v i := by
      intro i; simp [stopnja]
    simp only [e, Finset.sum_add_distrib, Finset.sum_ite_eq, Finset.mem_range, ht.1, ht.2, ih', ite_true]
    simp only [pari, List.map_cons, List.sum_cons]; ring

/-- Vsak atom C ima natanko štiri vezi, zato je H skupaj 4n brez dvakratnika parov med atomi C.
pomozno -/
theorem stetje (n : ℕ) (v : List Vez) (h : Molekula n v) : vodiki n v + 2 * pari v = 4 * n := by
  rw [← vsota_stopenj n v fun t ht => ⟨(h.1 t ht).1.trans (h.1 t ht).2.1, (h.1 t ht).2.1⟩, vodiki, ← Finset.sum_add_distrib]
  rw [Finset.sum_congr rfl (g := fun _ => 4)]
  · simp [mul_comm]
  · intro i hi
    have := h.2.2.2 i (Finset.mem_range.1 hi)
    simp only [naC]; omega

/-- Alkan z `n` atomi C: povezano ogrodje brez obročev (n − 1 vezi), vse vezi so enojne; veriga je lahko razvejana. -/
abbrev Alkan (n : ℕ) (v : List Vez) : Prop := Molekula n v ∧ (∀ t ∈ v, t.2.2 = 1) ∧ v.length + 1 = n

/-- Pri samih enojnih vezeh je parov toliko kot vezi.
pomozno -/
theorem pari_enojne (v : List Vez) (h : ∀ t ∈ v, t.2.2 = 1) : pari v = v.length := by
  induction v with
  | nil => rfl
  | cons t v ih =>
    have := ih fun s hs => h s (by simp [hs])
    simp only [pari, List.map_cons, List.sum_cons, List.length_cons] at this ⊢
    rw [this, h t (by simp)]; ring

/-- Alkan z n atomi C ima 2n + 2 atomov H.
pomozno -/
theorem alkan_H (n : ℕ) (v : List Vez) (h : Alkan n v) : vodiki n v = 2 * n + 2 := by
  have a := stetje n v h.1
  rw [pari_enojne v h.2.1] at a
  have := h.2.2; omega

/-- Ogljikovodik z `n ≥ 2` atomi C, eno vezjo reda `k` in samimi enojnimi drugimi vezmi, brez obročev (k = 2 alken, k = 3 alkin). -/
abbrev Vrsta (k n : ℕ) (v : List Vez) : Prop :=
  Molekula n v ∧ 2 ≤ n ∧ (v.map fun t => t.2.2).Perm (k :: List.replicate (n - 2) 1)

/-- Vse molekule z lastnostjo `P` in `n` atomi C imajo natanko `h` atomov H; taka molekula obstaja. -/
def Imajo (P : List Vez → Prop) (n h : ℕ) : Prop := (∃ v, P v) ∧ ∀ v, P v → vodiki n v = h

/-- Nerazvejana veriga z `n` atomi C, prva vez ima red `k`, druge so enojne. -/
def veriga (n k : ℕ) : List Vez := (List.range (n - 1)).map fun i => (i, i + 1, if i = 0 then k else 1)

/-- Butan. -/
def butan : List Vez := [(0, 1, 1), (1, 2, 1), (2, 3, 1)]
/-- 2-metilpropan (izobutan). -/
def metilpropan : List Vez := [(0, 1, 1), (1, 2, 1), (1, 3, 1)]
/-- CH₂=CH–CH₂–CH₃. -/
def but1en : List Vez := [(0, 1, 2), (1, 2, 1), (2, 3, 1)]
/-- CH₃–CH=CH–CH₃. -/
def but2en : List Vez := [(0, 1, 1), (1, 2, 2), (2, 3, 1)]
/-- Pentan. -/
def pentan : List Vez := [(0, 1, 1), (1, 2, 1), (2, 3, 1), (3, 4, 1)]
/-- 2-metilbutan. -/
def metilbutan : List Vez := [(0, 1, 1), (1, 2, 1), (2, 3, 1), (1, 4, 1)]
/-- 2,2-dimetilpropan. -/
def dimetilpropan : List Vez := [(0, 1, 1), (1, 2, 1), (1, 3, 1), (1, 4, 1)]
/-- CH≡C–CH₂–CH₂–CH₃. -/
def pent1in : List Vez := [(0, 1, 3), (1, 2, 1), (2, 3, 1), (3, 4, 1)]

/-- Številka večkratne vezi v nerazvejani verigi: šteto s tistega konca, ki je bližje. -/
def stevilka (v : List Vez) : ℕ :=
  min (v.findIdx fun t => 2 ≤ t.2.2) (v.reverse.findIdx fun t => 2 ≤ t.2.2) + 1

/-- Vse poti iz `k + 1` različnih zaporedno vezanih atomov C. -/
def poti (n : ℕ) (v : List Vez) : ℕ → List (List ℕ)
  | 0 => (List.range n).map fun i => [i]
  | k + 1 => (poti n v k).flatMap fun p =>
      ((List.range n).filter fun j => j ∉ p ∧ red v j (p.headD 0) ≠ 0).map fun j => j :: p

/-- Najdaljša veriga ima `k + 1` atomov C. -/
abbrev Najdaljsa (n : ℕ) (v : List Vez) (k : ℕ) : Prop := poti n v k ≠ [] ∧ poti n v (k + 1) = []

/-- Izomera: enaka formula, različna zgradba. -/
abbrev Izomera (n : ℕ) (v w : List Vez) : Prop :=
  Molekula n v ∧ Molekula n w ∧ vodiki n v = vodiki n w ∧ ¬ IstaZgradba n v w

/-- Ogljikovodik z eno vezjo reda k ima 2n + 4 − 2k atomov H.
pomozno -/
theorem vrsta_H (k n : ℕ) (v : List Vez) (h : Vrsta k n v) : vodiki n v + 2 * k = 2 * n + 4 := by
  have a := stetje n v h.1
  have b : pari v = k + (n - 2) := by
    rw [pari, h.2.2.sum_eq]; simp
  have := h.2.1
  omega

/-- Povezana molekula z n atomi C ima vsaj n − 1 skupnih parov med njimi.
pomozno -/
theorem pari_vsaj (n : ℕ) (v : List Vez) (h : Molekula n v) : v.length ≤ pari v ∧ n ≤ pari v + 1 := by
  have a : ∀ w : List Vez, (∀ t ∈ w, 1 ≤ t.2.2) → w.length ≤ pari w := by
    intro w
    induction w with
    | nil => simp
    | cons t w ih =>
      intro hw
      have h1 := hw t (by simp)
      have h2 := ih fun s hs => hw s (by simp [hs])
      simp only [pari, List.map_cons, List.sum_cons, List.length_cons] at h2 ⊢
      omega
  have b := a v fun t ht => (h.1 t ht).2.2.1
  have c : (Finset.Ico 1 n).card ≤ (v.map fun t => t.2.1).toFinset.card := by
    apply Finset.card_le_card
    intro j hj
    rw [Finset.mem_Ico] at hj
    obtain ⟨t, ht, e⟩ := h.2.2.1 j hj.2 (by omega)
    simp only [List.mem_toFinset, List.mem_map]
    exact ⟨t, ht, e⟩
  have d := (v.map fun t => t.2.1).toFinset_card_le
  rw [Nat.card_Ico] at c
  rw [List.length_map] at d
  exact ⟨b, by omega⟩

/-- Alkan ima največ vodika med vsemi ogljikovodiki z n atomi C.
pomozno -/
theorem najvec (n : ℕ) (v : List Vez) (h : Molekula n v) : vodiki n v ≤ 2 * n + 2 := by
  have := stetje n v h
  have := (pari_vsaj n v h).2
  omega

/-- Formula alkana z zgledom molekule.
pomozno -/
theorem im_alkan (n : ℕ) (v : List Vez) (hv : Alkan n v) : Imajo (Alkan n) n (2 * n + 2) :=
  ⟨⟨v, hv⟩, fun w hw => alkan_H n w hw⟩

/-- Formula alkena z zgledom molekule.
pomozno -/
theorem im_alken (n : ℕ) (v : List Vez) (hv : Vrsta 2 n v) : Imajo (Vrsta 2 n) n (2 * n) :=
  ⟨⟨v, hv⟩, fun w hw => by have := vrsta_H 2 n w hw; omega⟩

/-- Formula alkina z zgledom molekule.
pomozno -/
theorem im_alkin (n : ℕ) (v : List Vez) (hv : Vrsta 3 n v) : Imajo (Vrsta 3 n) n (2 * n - 2) :=
  ⟨⟨v, hv⟩, fun w hw => by have := vrsta_H 3 n w hw; omega⟩

/-- Pogoj »brez obročev« je potreben: tri atome C v obroču (same enojne vezi) obda 6 in ne 8 atomov H.
pomozno -/
theorem obroc : Molekula 3 [(0, 1, 1), (1, 2, 1), (0, 2, 1)] ∧ vodiki 3 [(0, 1, 1), (1, 2, 1), (0, 2, 1)] = 6 := by decide

/-! ## Razlaga -/

/-- Razlaga 1, tabela: metan.
trditev: KEM-OS-9/alkani-alkeni-alkini#metan
besedilo: »$1$ | metan | $\mathrm{CH_4}$« -/
theorem metan : Imajo (Alkan 1) 1 4 := im_alkan 1 [] (by decide)

/-- Razlaga 1, tabela: etan.
trditev: KEM-OS-9/alkani-alkeni-alkini#etan
besedilo: »$2$ | etan | $\mathrm{C_2H_6}$« -/
theorem etan : Imajo (Alkan 2) 2 6 := im_alkan 2 (veriga 2 1) (by decide)

/-- Razlaga 1, tabela: propan.
trditev: KEM-OS-9/alkani-alkeni-alkini#propan
besedilo: »$3$ | propan | $\mathrm{C_3H_8}$« -/
theorem propan : Imajo (Alkan 3) 3 8 := im_alkan 3 (veriga 3 1) (by decide)

/-- Razlaga 1, tabela: butan.
trditev: KEM-OS-9/alkani-alkeni-alkini#butan
besedilo: »$4$ | butan | $\mathrm{C_4H_{10}}$« -/
theorem butan_formula : Imajo (Alkan 4) 4 10 := im_alkan 4 butan (by decide)

/-- Razlaga 1, tabela: pentan.
trditev: KEM-OS-9/alkani-alkeni-alkini#pentan
besedilo: »$5$ | pentan | $\mathrm{C_5H_{12}}$« -/
theorem pentan_formula : Imajo (Alkan 5) 5 12 := im_alkan 5 pentan (by decide)

/-- Razlaga 2: naslednji alkan ima en C in dva H več; H je za 2 več od dvakratnika števila C.
trditev: KEM-OS-9/alkani-alkeni-alkini#homologna
besedilo: »Vsak naslednji alkan ima en C in dva H več, torej skupino $\mathrm{CH_2}$ več. Takemu nizu rečemo **homologna vrsta**. Število vodikov je vedno za $2$ večje od dvakratnika števila ogljikov« -/
theorem homologna (n : ℕ) (v w : List Vez) (hv : Alkan n v) (hw : Alkan (n + 1) w) :
    vodiki (n + 1) w = vodiki n v + 2 ∧ vodiki n v = 2 * n + 2 := by
  rw [alkan_H _ _ hv, alkan_H _ _ hw]; omega

example := homologna 3 (veriga 3 1) butan (by decide) (by decide)

/-- Razlaga 2: splošna formula alkanov, tudi razvejanih.
trditev: KEM-OS-9/alkani-alkeni-alkini#alkani
besedilo: »$$\mathrm{C}_n\mathrm{H}_{2n+2}$$« -/
theorem alkani (n : ℕ) (v : List Vez) (h : Alkan n v) : vodiki n v = 2 * n + 2 := alkan_H n v h

example := alkani 4 metilpropan (by decide)

/-- Razlaga 2: noben ogljikovodik z n atomi C nima več H kot alkan.
trditev: KEM-OS-9/alkani-alkeni-alkini#nasiceni
besedilo: »Ker nosi vsak C toliko vodikov, kolikor jih sploh lahko, so alkani **nasičeni** ogljikovodiki.« -/
theorem nasiceni (n : ℕ) (v w : List Vez) (hv : Alkan n v) (hw : Molekula n w) : vodiki n w ≤ vodiki n v := by
  rw [alkan_H n v hv]; exact najvec n w hw

example := nasiceni 4 butan but1en (by decide) (by decide)

/-- Razlaga 3, tabela: dva atoma C.
trditev: KEM-OS-9/alkani-alkeni-alkini#tabela-2
besedilo: »| $2$ | etan $\mathrm{C_2H_6}$ | eten $\mathrm{C_2H_4}$ | etin $\mathrm{C_2H_2}$ |« -/
theorem tabela_2 : Imajo (Alkan 2) 2 6 ∧ Imajo (Vrsta 2 2) 2 4 ∧ Imajo (Vrsta 3 2) 2 2 :=
  ⟨etan, im_alken 2 (veriga 2 2) (by decide), im_alkin 2 (veriga 2 3) (by decide)⟩

/-- Razlaga 3, tabela: trije atomi C.
trditev: KEM-OS-9/alkani-alkeni-alkini#tabela-3
besedilo: »| $3$ | propan $\mathrm{C_3H_8}$ | propen $\mathrm{C_3H_6}$ | propin $\mathrm{C_3H_4}$ |« -/
theorem tabela_3 : Imajo (Alkan 3) 3 8 ∧ Imajo (Vrsta 2 3) 3 6 ∧ Imajo (Vrsta 3 3) 3 4 :=
  ⟨propan, im_alken 3 (veriga 3 2) (by decide), im_alkin 3 (veriga 3 3) (by decide)⟩

/-- Razlaga 3, tabela: štirje atomi C.
trditev: KEM-OS-9/alkani-alkeni-alkini#tabela-4
besedilo: »| $4$ | butan $\mathrm{C_4H_{10}}$ | buten $\mathrm{C_4H_8}$ | butin $\mathrm{C_4H_6}$ |« -/
theorem tabela_4 : Imajo (Alkan 4) 4 10 ∧ Imajo (Vrsta 2 4) 4 8 ∧ Imajo (Vrsta 3 4) 4 6 :=
  ⟨butan_formula, im_alken 4 (veriga 4 2) (by decide), im_alkin 4 (veriga 4 3) (by decide)⟩

/-- Razlaga 3: alkeni imajo 2n, alkini 2n − 2 atomov H; oboji manj kot alkan z enako C.
trditev: KEM-OS-9/alkani-alkeni-alkini#alkeni-alkini
besedilo: »Ogljikovodikom brez obročev z eno dvojno vezjo rečemo **alkeni**, končnica je **-en**, splošna formula $\mathrm{C}_n\mathrm{H}_{2n}$. Tistim s trojno vezjo $\mathrm{C{\equiv}C}$ rečemo **alkini**, končnica je **-in**, formula $\mathrm{C}_n\mathrm{H}_{2n-2}$. Oboji so **nenasičeni**: na atome C bi se lahko vezalo še več vodika.« -/
theorem alkeni_alkini (n : ℕ) (v w a : List Vez) (hv : Vrsta 2 n v) (hw : Vrsta 3 n w) (ha : Alkan n a) :
    vodiki n v = 2 * n ∧ vodiki n w = 2 * n - 2 ∧ vodiki n v < vodiki n a ∧ vodiki n w < vodiki n a := by
  have := vrsta_H 2 n v hv
  have := vrsta_H 3 n w hw
  rw [alkan_H n a ha]; omega

example := alkeni_alkini 4 but1en (veriga 4 3) butan (by decide) (by decide) (by decide)

/-- Premisli: heksen in pentin.
trditev: KEM-OS-9/alkani-alkeni-alkini#heksen-pentin
besedilo: »Alken: $n = 6$, $2n = 12$, torej $\mathrm{C_6H_{12}}$ (heksen). Alkin: $n = 5$, $2n - 2 = 8$, torej $\mathrm{C_5H_8}$ (pentin).« -/
theorem heksen_pentin : 2 * 6 = 12 ∧ Imajo (Vrsta 2 6) 6 12 ∧ 2 * 5 - 2 = 8 ∧ Imajo (Vrsta 3 5) 5 8 :=
  ⟨rfl, im_alken 6 (veriga 6 2) (by decide), rfl, im_alkin 5 pent1in (by decide)⟩

/-- Razlaga 4: dvojna vez pri prvem atomu C.
trditev: KEM-OS-9/alkani-alkeni-alkini#but-1-en
besedilo: »$\mathrm{CH_2{=}CH{-}CH_2{-}CH_3}$ je but-1-en,« -/
theorem but_1_en : Vrsta 2 4 but1en ∧ skupine 4 but1en = [2, 1, 2, 3] ∧ stevilka but1en = 1 := by decide

/-- Razlaga 4: dvojna vez med drugim in tretjim atomom C.
trditev: KEM-OS-9/alkani-alkeni-alkini#but-2-en
besedilo: »$\mathrm{CH_3{-}CH{=}CH{-}CH_3}$ je but-2-en.« -/
theorem but_2_en : Vrsta 2 4 but2en ∧ skupine 4 but2en = [3, 1, 1, 3] ∧ stevilka but2en = 2 := by decide

/-- Red vezi je neodvisen od vrstnega reda v seznamu.
pomozno -/
theorem red_perm {v w : List Vez} (h : v.Perm w) (i j : ℕ) : red v i j = red w i j := (h.map _).sum_eq

/-- Razlaga 5: iz 4 C in 10 H sta natanko dve povezani molekuli, z atomi C v vrsti ali z enim na sredini verige treh.
trditev: KEM-OS-9/alkani-alkeni-alkini#dve-molekuli
besedilo: »Iz $4$ atomov C in $10$ atomov H lahko sestaviš **dve** molekuli. Pri prvi so vsi C v vrsti. Pri drugi je en C pripet na sredino verige treh« -/
theorem dve_molekuli : (vodiki 4 butan = 10 ∧ vodiki 4 metilpropan = 10 ∧ Izomera 4 butan metilpropan) ∧
    ∀ v, Molekula 4 v → vodiki 4 v = 10 → IstaZgradba 4 v butan ∨ IstaZgradba 4 v metilpropan := by
  refine ⟨by decide, fun v hv h10 => ?_⟩
  have hp : pari v = 3 := by have := stetje 4 v hv; omega
  have hl := (pari_vsaj 4 v hv).1
  obtain ⟨⟨a₁, b₁, r₁⟩, m₁, e₁⟩ := hv.2.2.1 1 (by norm_num) (by norm_num)
  obtain ⟨⟨a₂, b₂, r₂⟩, m₂, e₂⟩ := hv.2.2.1 2 (by norm_num) (by norm_num)
  obtain ⟨⟨a₃, b₃, r₃⟩, m₃, e₃⟩ := hv.2.2.1 3 (by norm_num) (by norm_num)
  simp only at e₁ e₂ e₃
  subst e₁ e₂ e₃
  have g₁ := hv.1 _ m₁
  have g₂ := hv.1 _ m₂
  have g₃ := hv.1 _ m₃
  simp only at g₁ g₂ g₃
  have sub : List.Subperm [(a₁, 1, r₁), (a₂, 2, r₂), (a₃, 3, r₃)] v := by
    apply List.subperm_of_subset
    · simp
    · intro t ht
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
      rcases ht with rfl | rfl | rfl <;> assumption
  have perm := sub.perm_of_length_le (by simp only [List.length_cons, List.length_nil]; omega)
  have hs : r₁ + r₂ + r₃ = 3 := by
    have e : pari [(a₁, 1, r₁), (a₂, 2, r₂), (a₃, 3, r₃)] = pari v := (perm.map _).sum_eq
    simp only [pari, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at e hp
    omega
  obtain ⟨rfl, rfl, rfl⟩ : r₁ = 1 ∧ r₂ = 1 ∧ r₃ = 1 := by omega
  obtain rfl : a₁ = 0 := by omega
  have key : ∀ a < 2, ∀ b < 3, IstaZgradba 4 [(0, 1, 1), (a, 2, 1), (b, 3, 1)] butan ∨
      IstaZgradba 4 [(0, 1, 1), (a, 2, 1), (b, 3, 1)] metilpropan := by decide
  rcases key a₂ g₂.1 a₃ g₃.1 with ⟨π, h⟩ | ⟨π, h⟩
  · exact Or.inl ⟨π, fun i j => by rw [← red_perm perm]; exact h i j⟩
  · exact Or.inr ⟨π, fun i j => by rw [← red_perm perm]; exact h i j⟩

example := dve_molekuli.2 butan (by decide) (by decide)

/-- Razlaga 5: but-1-en in but-2-en imata enako formulo in ogrodje, različno le lego dvojne vezi.
trditev: KEM-OS-9/alkani-alkeni-alkini#butena
besedilo: »Tudi but-1-en in but-2-en sta izomera, ker se razlikujeta le po legi dvojne vezi.« -/
theorem butena : Izomera 4 but1en but2en ∧ vodiki 4 but1en = 8 ∧ but1en.map (fun t => (t.1, t.2.1)) = but2en.map (fun t => (t.1, t.2.1)) := by
  decide

/-- Premisli: CH₃ na krajnem C butana da nerazvejan pentan s petimi C v vrsti.
trditev: KEM-OS-9/alkani-alkeni-alkini#metil-na-koncu
besedilo: »Ker skupina $\mathrm{CH_3}$ na krajnem C samo podaljša verigo. Najdaljša veriga ima zdaj $5$ atomov C v vrsti, molekula je nerazvejan pentan. Metilna skupina na krajnem atomu C zato v imenu nikoli ne nastopa.« -/
theorem metil_na_koncu : (∀ i ∈ [0, 3], Molekula 5 (butan ++ [(i, 4, 1)]) ∧ IstaZgradba 5 (butan ++ [(i, 4, 1)]) pentan ∧
    Najdaljsa 5 (butan ++ [(i, 4, 1)]) 4) ∧ ∀ i < 5, stopnja pentan i ≤ 2 := by decide

example := metil_na_koncu.1 0 (by decide)

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1.
trditev: KEM-OS-9/alkani-alkeni-alkini#p1-vodik
besedilo: »Število vodikov: $2 \cdot 4 + 2 = 10$.« -/
theorem p1_vodik (v : List Vez) (h : Alkan 4 v) : vodiki 4 v = 2 * 4 + 2 ∧ 2 * 4 + 2 = 10 := ⟨alkan_H 4 v h, rfl⟩

example := p1_vodik butan (by decide)

/-- Primer 1, korak 2.
trditev: KEM-OS-9/alkani-alkeni-alkini#p1-formula
besedilo: »Molekulska formula je $\mathrm{C_4H_{10}}$.« -/
theorem p1_formula : Imajo (Alkan 4) 4 10 := butan_formula

/-- Primer 1, odgovor.
trditev: KEM-OS-9/alkani-alkeni-alkini#p1-odgovor
besedilo: »$\mathrm{C_4H_{10}}$.« -/
theorem p1_odgovor : Alkan 4 butan ∧ vodiki 4 butan = 10 := by decide

/-- Primer 2, korak 1: štirje atomi C, vsi v najdaljši verigi.
trditev: KEM-OS-9/alkani-alkeni-alkini#p2-veriga
besedilo: »V verigi so $4$ atomi C, zato koren but-.« -/
theorem p2_veriga : (skupine 4 but2en).length = 4 ∧ Najdaljsa 4 but2en 3 := by decide

/-- Primer 2, korak 2: ena dvojna vez.
trditev: KEM-OS-9/alkani-alkeni-alkini#p2-dvojna
besedilo: »Ena dvojna vez pomeni alken, končnica -en.« -/
theorem p2_dvojna : (but2en.map fun t => t.2.2).count 2 = 1 ∧ Vrsta 2 4 but2en := by decide

/-- Primer 2, korak 3: z obeh koncev je dvojna vez med drugim in tretjim atomom.
trditev: KEM-OS-9/alkani-alkeni-alkini#p2-stevilka
besedilo: »Številčimo z leve: dvojna vez je med C2 in C3. Z desne je prav tako med C2 in C3, zato je številka $2$.« -/
theorem p2_stevilka : (but2en.findIdx fun t => 2 ≤ t.2.2) + 1 = 2 ∧ (but2en.reverse.findIdx fun t => 2 ≤ t.2.2) + 1 = 2 ∧
    stevilka but2en = 2 := by decide

/-- Primer 2, korak 4.
trditev: KEM-OS-9/alkani-alkeni-alkini#p2-vodik
besedilo: »Vodikov je $3 + 1 + 1 + 3 = 8$, kar se ujema z $2 \cdot 4 = 8$.« -/
theorem p2_vodik : skupine 4 but2en = [3, 1, 1, 3] ∧ 3 + 1 + 1 + 3 = 8 ∧ vodiki 4 but2en = 8 ∧ 2 * 4 = 8 := by decide

/-- Primer 2, odgovor.
trditev: KEM-OS-9/alkani-alkeni-alkini#p2-odgovor
besedilo: »Odgovor: spojina je but-2-en, $\mathrm{C_4H_8}$.« -/
theorem p2_odgovor : stevilka but2en = 2 ∧ Vrsta 2 4 but2en ∧ vodiki 4 but2en = 8 := by decide

/-- Primer 3, obrazec: molska masa alkana je 14n + 2.
trditev: KEM-OS-9/alkani-alkeni-alkini#p3-obrazec
besedilo: »Formula alkana $\mathrm{C}_n\mathrm{H}_{2n+2}$, zato $M = 12n + 1 \cdot (2n + 2) = 14n + 2$ (v $\mathrm{g/mol}$).« -/
theorem p3_obrazec (n : ℕ) (v : List Vez) (h : Alkan n v) :
    vodiki n v = 2 * n + 2 ∧ 12 * n + 1 * vodiki n v = 12 * n + 1 * (2 * n + 2) ∧ 12 * n + 1 * (2 * n + 2) = 14 * n + 2 := by
  rw [alkan_H n v h]; omega

example := p3_obrazec 3 (veriga 3 1) (by decide)

/-- Primer 3, korak 1: prispevka ogljikov in vodikov.
trditev: KEM-OS-9/alkani-alkeni-alkini#p3-prispevka
besedilo: »Molsko maso zapišemo z $n$: $n$ ogljikov prispeva $12n$, $2n + 2$ vodikov pa $2n + 2$. Skupaj $14n + 2$.« -/
theorem p3_prispevka (n : ℕ) (v : List Vez) (h : Alkan n v) :
    ∑ _i ∈ Finset.range n, 12 = 12 * n ∧ vodiki n v * 1 = 2 * n + 2 ∧ 12 * n + (2 * n + 2) = 14 * n + 2 := by
  rw [alkan_H n v h]; simp [mul_comm]; omega

example := p3_prispevka 3 (veriga 3 1) (by decide)

/-- Primer 3, korak 2.
trditev: KEM-OS-9/alkani-alkeni-alkini#p3-enacba
besedilo: »Izenačimo z danim: $14n + 2 = 44$, torej $14n = 42$.« -/
theorem p3_enacba (n : ℕ) (v : List Vez) (h : Alkan n v) :
    (12 * n + 1 * vodiki n v = 44 ↔ 14 * n + 2 = 44) ∧ (14 * n + 2 = 44 ↔ 14 * n = 42) := by
  rw [alkan_H n v h]; omega

example := p3_enacba 3 (veriga 3 1) (by decide)

/-- Primer 3, korak 3.
trditev: KEM-OS-9/alkani-alkeni-alkini#p3-deljenje
besedilo: »Delimo: $n = 42 : 14 = 3$.« -/
theorem p3_deljenje (n : ℕ) : 14 * n = 42 ↔ n = 42 / 14 ∧ 42 / 14 = 3 := by omega

/-- Primer 3, korak 4.
trditev: KEM-OS-9/alkani-alkeni-alkini#p3-preizkus
besedilo: »Formula: $\mathrm{C_3H_8}$. Preverimo: $3 \cdot 12 + 8 \cdot 1 = 44$.« -/
theorem p3_preizkus : Imajo (Alkan 3) 3 8 ∧ 3 * 12 + 8 * 1 = 44 := ⟨propan, rfl⟩

/-- Primer 3, odgovor: alkan z molsko maso 44 je natanko C₃H₈.
trditev: KEM-OS-9/alkani-alkeni-alkini#p3-odgovor
besedilo: »Odgovor: v jeklenki je propan, $\mathrm{C_3H_8}$.« -/
theorem p3_odgovor (n : ℕ) (v : List Vez) (h : Alkan n v) : 12 * n + 1 * vodiki n v = 44 ↔ n = 3 ∧ vodiki n v = 8 := by
  rw [alkan_H n v h]; omega

example := p3_odgovor 3 (veriga 3 1) (by decide)

/-- Primer 4, molekula A.
trditev: KEM-OS-9/alkani-alkeni-alkini#p4-a
besedilo: »najdaljša veriga ima $5$ atomov C, razvejitev ni.« -/
theorem p4_a : skupine 5 pentan = [3, 2, 2, 2, 3] ∧ vodiki 5 pentan = 12 ∧ Najdaljsa 5 pentan 4 ∧ ∀ i < 5, stopnja pentan i ≤ 2 := by decide

example := p4_a.2.2.2 0 (by decide)

/-- Primer 4, molekula B: štirje C v najdaljši verigi, CH₃ na drugem od bližjega konca (z drugega bi bil tretji).
trditev: KEM-OS-9/alkani-alkeni-alkini#p4-b
besedilo: »najdaljša veriga ima $4$ atome C (butan). Skupina $\mathrm{CH_3}$ visi na C2, če štejemo z bližjega konca.« -/
theorem p4_b : vodiki 5 metilbutan = 12 ∧ Najdaljsa 5 metilbutan 3 ∧ red metilbutan 1 4 = 1 ∧ naC metilbutan 4 = 3 ∧
    IstaZgradba 5 metilbutan (butan ++ [(2, 4, 1)]) ∧ min 2 (4 + 1 - 2) = 2 := by decide

/-- Primer 4, molekula C: trije C v najdaljši verigi, na srednjem še dve skupini CH₃.
trditev: KEM-OS-9/alkani-alkeni-alkini#p4-c
besedilo: »Najdaljša veriga ima $3$ atome C (propan), na C2 visita dve skupini $\mathrm{CH_3}$« -/
theorem p4_c : vodiki 5 dimetilpropan = 12 ∧ Najdaljsa 5 dimetilpropan 2 ∧ red dimetilpropan 1 3 = 1 ∧ red dimetilpropan 1 4 = 1 ∧
    naC dimetilpropan 3 = 3 ∧ naC dimetilpropan 4 = 3 ∧ naC dimetilpropan 1 = 0 := by decide

/-! ## Pogoste napake, povzetek, korak za korakom -/

/-- Napaka 1: alkanska formula da za alken preveč; pravilna števila vodikov po vrstah vezi.
trditev: KEM-OS-9/alkani-alkeni-alkini#n-formula
besedilo: »**Napačna splošna formula.** Učenec za alken uporabi $\mathrm{C}_n\mathrm{H}_{2n+2}$ in dobi preveč vodikov. Najprej ugotovi vrsto vezi: alkan $2n + 2$, alken $2n$, alkin $2n - 2$.« -/
theorem n_formula (n : ℕ) (v w a : List Vez) (hv : Vrsta 2 n v) (hw : Vrsta 3 n w) (ha : Alkan n a) :
    vodiki n v < 2 * n + 2 ∧ vodiki n a = 2 * n + 2 ∧ vodiki n v = 2 * n ∧ vodiki n w = 2 * n - 2 := by
  obtain ⟨h₁, h₂, _, _⟩ := alkeni_alkini n v w a hv hw ha
  exact ⟨by omega, alkan_H n a ha, h₁, h₂⟩

example := n_formula 4 but1en (veriga 4 3) butan (by decide) (by decide) (by decide)

/-- Napaka 2: z enega konca je dvojna vez prva, z drugega tretja; velja manjša številka.
trditev: KEM-OS-9/alkani-alkeni-alkini#n-stevilcenje
besedilo: »**Številčenje z napačnega konca.** $\mathrm{CH_2{=}CH{-}CH_2{-}CH_3}$ ni but-3-en. Štejemo s konca, ki je bližje dvojni vezi, zato je but-1-en.« -/
theorem n_stevilcenje : (but1en.findIdx fun t => 2 ≤ t.2.2) + 1 = 1 ∧ (but1en.reverse.findIdx fun t => 2 ≤ t.2.2) + 1 = 3 ∧
    stevilka but1en = 1 := by decide

/-- Napaka 3: »1-metilbutan« je pentan (veriga petih), »2-etilpropan« je 2-metilbutan (veriga štirih, ne treh).
trditev: KEM-OS-9/alkani-alkeni-alkini#n-najdaljsa
besedilo: »**Najdaljša veriga ni izbrana.** Ime »1-metilbutan« ali »2-etilpropan« nastane, ko izbereš krajšo verigo. Pred imenovanjem vedno poišči najdaljšo verigo, tudi če na risbi zavije.« -/
theorem n_najdaljsa : IstaZgradba 5 (butan ++ [(0, 4, 1)]) pentan ∧ Najdaljsa 5 (butan ++ [(0, 4, 1)]) 4 ∧
    IstaZgradba 5 [(0, 1, 1), (1, 2, 1), (1, 3, 1), (3, 4, 1)] metilbutan ∧
    Najdaljsa 5 [(0, 1, 1), (1, 2, 1), (1, 3, 1), (3, 4, 1)] 3 := by decide

/-- Napaka 4: preštevilčena (drugače narisana) ista molekula ni izomer, ker ima isto zgradbo.
trditev: KEM-OS-9/alkani-alkeni-alkini#n-izomer
besedilo: »Obratno pa ista molekula, narisana z zavito verigo, ni nov izomer.« -/
theorem n_izomer (n : ℕ) (v w : List Vez) (h : IstaZgradba n v w) : ¬ Izomera n v w := fun k => k.2.2.2 h

example := n_izomer 4 butan [(0, 1, 1), (0, 2, 1), (2, 3, 1)] (by decide)

/-- Napaka 5: vsak C v alkenu (in vsaki molekuli) ima štiri vezi; H pa je manj, kot jih lahko nosi alkan.
trditev: KEM-OS-9/alkani-alkeni-alkini#n-nenasicen
besedilo: »Vsak C ima tudi v alkenu natanko $4$ vezi. Nenasičen pomeni, da bi se po odprtju dvojne ali trojne vezi lahko vezalo še več vodika.« -/
theorem n_nenasicen (n : ℕ) (v a : List Vez) (h : Vrsta 2 n v) (ha : Alkan n a) :
    (∀ i < n, stopnja v i + naC v i = 4) ∧ vodiki n v < vodiki n a := by
  refine ⟨fun i hi => ?_, ?_⟩
  · have := h.1.2.2.2 i hi
    simp only [naC]; omega
  · have := vrsta_H 2 n v h
    rw [alkan_H n a ha]; omega

example := n_nenasicen 4 but1en butan (by decide) (by decide)

/-- Povzetek: alkani.
trditev: KEM-OS-9/alkani-alkeni-alkini#povzetek-alkani
besedilo: »Alkani so brez obročev in imajo samo enojne vezi, $\mathrm{C}_n\mathrm{H}_{2n+2}$, končnica -an; so nasičeni.« -/
theorem povzetek_alkani (n : ℕ) (v w : List Vez) (h : Alkan n v) (hw : Molekula n w) :
    (∀ t ∈ v, t.2.2 = 1) ∧ vodiki n v = 2 * n + 2 ∧ vodiki n w ≤ vodiki n v := ⟨h.2.1, alkan_H n v h, nasiceni n v w h hw⟩

example := povzetek_alkani 4 butan but1en (by decide) (by decide)

/-- Povzetek: alkeni in alkini; brez obročev pomeni n − 1 vezi med n atomi C.
trditev: KEM-OS-9/alkani-alkeni-alkini#povzetek-alkeni
besedilo: »Alkeni imajo eno dvojno vez, $\mathrm{C}_n\mathrm{H}_{2n}$, končnica -en; alkini eno trojno vez, $\mathrm{C}_n\mathrm{H}_{2n-2}$, končnica -in; oboji so brez obročev in nenasičeni.« -/
theorem povzetek_alkeni (n : ℕ) (v w a : List Vez) (hv : Vrsta 2 n v) (hw : Vrsta 3 n w) (ha : Alkan n a) :
    vodiki n v = 2 * n ∧ vodiki n w = 2 * n - 2 ∧ (v.length + 1 = n ∧ w.length + 1 = n) ∧
      vodiki n v < vodiki n a ∧ vodiki n w < vodiki n a := by
  obtain ⟨h1, h2, h3, h4⟩ := alkeni_alkini n v w a hv hw ha
  have hn := hv.2.1
  have lv := hv.2.2.length_eq
  have lw := hw.2.2.length_eq
  simp only [List.length_map, List.length_cons, List.length_replicate] at lv lw
  exact ⟨h1, h2, ⟨by omega, by omega⟩, h3, h4⟩

example := povzetek_alkeni 4 but1en (veriga 4 3) butan (by decide) (by decide) (by decide)

/-- Povzetek: številki v imenih butenov.
trditev: KEM-OS-9/alkani-alkeni-alkini#povzetek-polozaj
besedilo: »Položaj večkratne vezi označimo s številko; štejemo z bližjega konca (but-1-en, but-2-en).« -/
theorem povzetek_polozaj : stevilka but1en = 1 ∧ stevilka but2en = 2 ∧ stevilka but1en = stevilka [(0, 1, 1), (1, 2, 1), (2, 3, 2)] := by decide

/-- Korak za korakom, tabela: pet atomov C.
trditev: KEM-OS-9/alkani-alkeni-alkini#tabela-5
besedilo: »| $5$ | $\mathrm{C_5H_{12}}$ | $\mathrm{C_5H_{10}}$ | $\mathrm{C_5H_8}$ |« -/
theorem tabela_5 : Imajo (Alkan 5) 5 12 ∧ Imajo (Vrsta 2 5) 5 10 ∧ Imajo (Vrsta 3 5) 5 8 :=
  ⟨pentan_formula, im_alken 5 (veriga 5 2) (by decide), im_alkin 5 (veriga 5 3) (by decide)⟩

/-- Korak za korakom, tabela: šest atomov C.
trditev: KEM-OS-9/alkani-alkeni-alkini#tabela-6
besedilo: »| $6$ | $\mathrm{C_6H_{14}}$ | $\mathrm{C_6H_{12}}$ | $\mathrm{C_6H_{10}}$ |« -/
theorem tabela_6 : Imajo (Alkan 6) 6 14 ∧ Imajo (Vrsta 2 6) 6 12 ∧ Imajo (Vrsta 3 6) 6 10 :=
  ⟨im_alkan 6 (veriga 6 1) (by decide), im_alken 6 (veriga 6 2) (by decide), im_alkin 6 (veriga 6 3) (by decide)⟩

/-- Korak za korakom, tabela: osem atomov C.
trditev: KEM-OS-9/alkani-alkeni-alkini#tabela-8
besedilo: »| $8$ | $\mathrm{C_8H_{18}}$ | $\mathrm{C_8H_{16}}$ | $\mathrm{C_8H_{14}}$ |« -/
theorem tabela_8 : Imajo (Alkan 8) 8 18 ∧ Imajo (Vrsta 2 8) 8 16 ∧ Imajo (Vrsta 3 8) 8 14 :=
  ⟨im_alkan 8 (veriga 8 1) (by decide), im_alken 8 (veriga 8 2) (by decide), im_alkin 8 (veriga 8 3) (by decide)⟩

/-- Korak za korakom: v povezani molekuli brez obročev (n − 1 vezi) vsaka dvojna vez vzame 2, vsaka trojna 4 vodike.
trditev: KEM-OS-9/alkani-alkeni-alkini#vzame-vodika
besedilo: »Vsaka dvojna vez vzame $2$ vodika, trojna $4$« -/
theorem vzame_vodika (n d t : ℕ) (v : List Vez) (hv : Molekula n v) (hl : v.length + 1 = n)
    (hr : (v.map fun s => s.2.2).Perm (List.replicate d 2 ++ List.replicate t 3 ++ List.replicate (n - 1 - d - t) 1))
    (hdt : d + t ≤ n - 1) : vodiki n v + 2 * d + 4 * t = 2 * n + 2 := by
  have a := stetje n v hv
  have b : pari v = 2 * d + 3 * t + (n - 1 - d - t) := by
    rw [pari, hr.sum_eq]; simp [mul_comm]; omega
  omega

example := vzame_vodika 4 2 0 [(0, 1, 2), (1, 2, 1), (2, 3, 2)] (by decide) (by decide) (by decide) (by decide)

/-- Korak za korakom 1.
trditev: KEM-OS-9/alkani-alkeni-alkini#pentin-veriga
besedilo: »Preštej atome C v najdaljši verigi: $5$, koren pent-.« -/
theorem pentin_veriga : Najdaljsa 5 pent1in 4 := by decide

/-- Korak za korakom 2.
trditev: KEM-OS-9/alkani-alkeni-alkini#pentin-trojna
besedilo: »Vrsta vezi: trojna, končnica -in.« -/
theorem pentin_trojna : Vrsta 3 5 pent1in := by decide

/-- Korak za korakom 3.
trditev: KEM-OS-9/alkani-alkeni-alkini#pentin-stevilka
besedilo: »Oštevilči z bližjega konca: trojna vez se začne pri C1.« -/
theorem pentin_stevilka : (pent1in.findIdx fun t => 2 ≤ t.2.2) + 1 = 1 ∧ (pent1in.reverse.findIdx fun t => 2 ≤ t.2.2) + 1 = 4 ∧
    stevilka pent1in = 1 := by decide

/-- Korak za korakom 5.
trditev: KEM-OS-9/alkani-alkeni-alkini#pentin-vodik
besedilo: »Preveri vodike: $1 + 0 + 2 + 2 + 3 = 8$ in $2 \cdot 5 - 2 = 8$. Formula $\mathrm{C_5H_8}$ se ujema.« -/
theorem pentin_vodik : skupine 5 pent1in = [1, 0, 2, 2, 3] ∧ 1 + 0 + 2 + 2 + 3 = 8 ∧ 2 * 5 - 2 = 8 ∧ vodiki 5 pent1in = 8 := by decide

/-- Zgodba: buten ima dva vodika manj kot butan.
trditev: KEM-OS-9/alkani-alkeni-alkini#zgodba-buten
besedilo: »Ima dva vodika manj kot Butan.« -/
theorem zgodba_buten (v a : List Vez) (hv : Vrsta 2 4 v) (ha : Alkan 4 a) : vodiki 4 v + 2 = vodiki 4 a := by
  have := vrsta_H 2 4 v hv
  rw [alkan_H 4 a ha]; omega

example := zgodba_buten but1en butan (by decide) (by decide)

/-- Zgodba: butin ima še dva manj kot buten.
trditev: KEM-OS-9/alkani-alkeni-alkini#zgodba-butin
besedilo: »Vodikov ima še dva manj.« -/
theorem zgodba_butin (v w : List Vez) (hv : Vrsta 2 4 v) (hw : Vrsta 3 4 w) : vodiki 4 w + 2 = vodiki 4 v := by
  have := vrsta_H 2 4 v hv
  have := vrsta_H 3 4 w hw
  omega

example := zgodba_butin but1en (veriga 4 3) (by decide) (by decide)

/-- Zgodba: 2-metilpropan ima toliko C in H kot butan.
trditev: KEM-OS-9/alkani-alkeni-alkini#zgodba-metilpropan
besedilo: »ima prav toliko ogljikov in vodikov kot Butan« -/
theorem zgodba_metilpropan : (skupine 4 metilpropan).length = (skupine 4 butan).length ∧ vodiki 4 metilpropan = vodiki 4 butan := by decide

/-! ## Preveri se -/

/-- Preveri se 1: alkani imajo največ vodika.
trditev: KEM-OS-9/alkani-alkeni-alkini#k1-alkani
besedilo: »Alkani imajo samo enojne vezi in največ vodika, zato so nasičeni.« -/
theorem k1_alkani (n : ℕ) (v w : List Vez) (hv : Alkan n v) (hw : Molekula n w) :
    (∀ t ∈ v, t.2.2 = 1) ∧ vodiki n w ≤ vodiki n v := ⟨hv.2.1, nasiceni n v w hv hw⟩

example := k1_alkani 4 butan but1en (by decide) (by decide)

/-- Preveri se 1: 2n je formula alkenov, trojna vez vzame še dva.
trditev: KEM-OS-9/alkani-alkeni-alkini#k1-alkini
besedilo: »$\mathrm{C}_n\mathrm{H}_{2n}$ je formula alkenov. Trojna vez vzame še dva vodika: $\mathrm{C}_n\mathrm{H}_{2n-2}$.« -/
theorem k1_alkini (n : ℕ) (v w : List Vez) (hv : Vrsta 2 n v) (hw : Vrsta 3 n w) :
    vodiki n v = 2 * n ∧ vodiki n w + 2 = vodiki n v ∧ vodiki n w = 2 * n - 2 := by
  have := vrsta_H 2 n v hv
  have := vrsta_H 3 n w hw
  omega

example := k1_alkini 4 but1en (veriga 4 3) (by decide) (by decide)

/-- Preveri se 2: 14 ima alkan, trojna vez vzame štiri.
trditev: KEM-OS-9/alkani-alkeni-alkini#k2-alkan
besedilo: »To je $2n + 2$, formula alkana. Trojna vez zmanjša število vodikov za $4$.« -/
theorem k2_alkan (a w : List Vez) (ha : Alkan 6 a) (hw : Vrsta 3 6 w) : 2 * 6 + 2 = 14 ∧ vodiki 6 a = 14 ∧ vodiki 6 w + 4 = vodiki 6 a := by
  have := vrsta_H 3 6 w hw
  rw [alkan_H 6 a ha]; omega

example := k2_alkan (veriga 6 1) (veriga 6 3) (by decide) (by decide)

/-- Preveri se 2: 12 ima alken, alkin dva manj.
trditev: KEM-OS-9/alkani-alkeni-alkini#k2-alken
besedilo: »To je $2n$, formula alkena z dvojno vezjo. Pri trojni vezi sta vodika še dva manj.« -/
theorem k2_alken (v w : List Vez) (hv : Vrsta 2 6 v) (hw : Vrsta 3 6 w) : 2 * 6 = 12 ∧ vodiki 6 v = 12 ∧ vodiki 6 w + 2 = vodiki 6 v := by
  have := vrsta_H 2 6 v hv
  have := vrsta_H 3 6 w hw
  omega

example := k2_alken (veriga 6 2) (veriga 6 3) (by decide) (by decide)

/-- Preveri se 2: H ni toliko kot C.
trditev: KEM-OS-9/alkani-alkeni-alkini#k2-sest
besedilo: »Število vodikov ni enako številu ogljikov. Uporabi $2n - 2$.« -/
theorem k2_sest (w : List Vez) (hw : Vrsta 3 6 w) : vodiki 6 w ≠ 6 ∧ vodiki 6 w = 2 * 6 - 2 := by
  have := vrsta_H 3 6 w hw
  omega

example := k2_sest (veriga 6 3) (by decide)

/-- Preveri se 2: heksin.
trditev: KEM-OS-9/alkani-alkeni-alkini#k2-prav
besedilo: »Alkin: $\mathrm{C}_n\mathrm{H}_{2n-2}$, $2 \cdot 6 - 2 = 10$, formula je $\mathrm{C_6H_{10}}$ (heksin).« -/
theorem k2_prav : (∀ n w, Vrsta 3 n w → vodiki n w = 2 * n - 2) ∧ 2 * 6 - 2 = 10 ∧ Imajo (Vrsta 3 6) 6 10 :=
  ⟨fun n w hw => by have := vrsta_H 3 n w hw; omega, rfl, tabela_6.2.2⟩

example := k2_prav.1 6 (veriga 6 3) (by decide)

/-- Preveri se 3: manjša številka je s konca, ki je bližje dvojni vezi.
trditev: KEM-OS-9/alkani-alkeni-alkini#k3-najmanjsa
besedilo: »Številka mora biti čim manjša, zato štejemo s konca, ki je bližje dvojni vezi.« -/
theorem k3_najmanjsa (v : List Vez) : stevilka v ≤ (v.findIdx fun t => 2 ≤ t.2.2) + 1 ∧
    stevilka v ≤ (v.reverse.findIdx fun t => 2 ≤ t.2.2) + 1 ∧
    (stevilka v = (v.findIdx fun t => 2 ≤ t.2.2) + 1 ∨ stevilka v = (v.reverse.findIdx fun t => 2 ≤ t.2.2) + 1) := by
  unfold stevilka; omega

/-- Preveri se 3: z leve je dvojna vez prva.
trditev: KEM-OS-9/alkani-alkeni-alkini#k3-prav
besedilo: »Z leve se dvojna vez začne pri C1, zato je ime but-1-en.« -/
theorem k3_prav : (but1en.findIdx fun t => 2 ≤ t.2.2) + 1 = 1 ∧ stevilka but1en = 1 := by decide

/-- Preveri se 4: enaka formula, različna zgradba.
trditev: KEM-OS-9/alkani-alkeni-alkini#k4-izomera
besedilo: »Enaka formula pomeni le enako število atomov.« -/
theorem k4_izomera : Izomera 5 pentan dimetilpropan ∧ vodiki 5 pentan = 12 := by decide

end Evklid.Lekcije.KEM_OS_9.AlkaniAlkeniAlkini
