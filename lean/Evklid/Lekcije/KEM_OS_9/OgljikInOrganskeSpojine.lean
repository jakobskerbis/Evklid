/-
vir: content/lessons/KEM-OS-9/ogljik-in-organske-spojine.md
sha256: 631dc10b9b006f4cf25a066f82b9cf9b0d0f688b52b5b2e3e8f9db361eb457ca
Model: molekula je ogrodje iz oštevilčenih atomov C (od 0) s seznamom vezi med njimi (enojna, dvojna, trojna = 1, 2, 3 skupni pari). Vsak C ima štiri
vezi, vsak H eno, zato je na atomu C toliko H, kolikor vezi manjka do 4; veljavno ogrodje (`Molekula`) nikjer ne preseže 4. Racionalna formula je
seznam števil H po skupinah, molekulska par (število C, število H). Dve ogrodji imata isto zgradbo, če ju prevede preštevilčenje atomov.
Atom tvori toliko vezi, kolikor elektronov mu manjka do okteta (pravilo lekcije). Izobutan ima številke 0, 1, 2 v vrsti in 3 v oklepaju. Molske mase C 12 in H 1 g/mol, mase v g, množine v mol.
Ni v Leanu: zakaj ima ogljik štiri valenčne elektrone, število znanih spojin, kaj uvrščamo med organske snovi, tetraedrski kot 109,5° in
prostorska oblika, različne lastnosti butana in izobutana, zgodovina (Wöhler), simulacija, risbe, besedila nalog.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option maxRecDepth 20000

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.OgljikInOrganskeSpojine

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

/-- Etan. -/
def etan : List Vez := [(0, 1, 1)]
/-- Eten. -/
def eten : List Vez := [(0, 1, 2)]
/-- Etin. -/
def etin : List Vez := [(0, 1, 3)]
/-- Propan. -/
def propan : List Vez := [(0, 1, 1), (1, 2, 1)]
/-- Propen: C₁=C₂–C₃. -/
def propen : List Vez := [(0, 1, 2), (1, 2, 1)]
/-- Butan. -/
def butan : List Vez := [(0, 1, 1), (1, 2, 1), (2, 3, 1)]
/-- Izobutan: tretji sosed visi s srednjega atoma. -/
def izobutan : List Vez := [(0, 1, 1), (1, 2, 1), (1, 3, 1)]
/-- Nerazvejan heksan. -/
def heksan : List Vez := [(0, 1, 1), (1, 2, 1), (2, 3, 1), (3, 4, 1), (4, 5, 1)]

/-- Molska masa ogljikovodika z `x` atomi C in `y` atomi H (g/mol). -/
noncomputable def M (x y : ℕ) : ℝ := x * 12 + y * 1

/-! ## Razlaga -/

/-- Razlaga 1: štirje C v vrsti z enojnimi vezmi nosijo 10 atomov H.
trditev: KEM-OS-9/ogljik-in-organske-spojine#prestejemo
besedilo: »Preštejemo: $4$ atomi C in $10$ atomov H. To je natanko $\mathrm{C_4H_{10}}$« -/
theorem prestejemo : Molekula 4 butan ∧ (skupine 4 butan).length = 4 ∧ vodiki 4 butan = 10 := by decide

/-- Razlaga 1: vsak C ima štiri vezi; krajna po 1 + 3, srednja po 2 + 2.
trditev: KEM-OS-9/ogljik-in-organske-spojine#stiri-vezi
besedilo: »**vsak atom C ima natanko štiri vezi**, vsak atom H pa eno. Krajna atoma C imata po eno vez do ogljika in tri do vodika, srednja dva po dve do ogljika in dve do vodika.« -/
theorem stiri_vezi : (∀ i < 4, stopnja butan i + naC butan i = 4) ∧ (∀ i ∈ [0, 3], stopnja butan i = 1 ∧ naC butan i = 3) ∧
    ∀ i ∈ [1, 2], stopnja butan i = 2 ∧ naC butan i = 2 := by decide

example := stiri_vezi.1 0 (by decide)

/-- Razlaga 2: kisiku s 6 valenčnimi elektroni do osmih manjkata dva.
trditev: KEM-OS-9/ogljik-in-organske-spojine#kisik
besedilo: »Kisik jih ima $6$ in mu do osmih manjkata dva, zato tvori $2$ vezi.« -/
theorem kisik (n : ℕ) : 6 + n = 8 ↔ n = 2 := by omega

/-- Premisli: vsak alkan z enim C več ima dva H več; pri petih C jih je 12.
trditev: KEM-OS-9/ogljik-in-organske-spojine#pentan
besedilo: »$12$. Vsak nov atom C v sredini verige prinese $2$ atoma H. Butan ima $10$, zato pentan $\mathrm{C_5H_{12}}$ dva več.« -/
theorem pentan (n : ℕ) (v w b p : List Vez) (hv : Alkan n v) (hw : Alkan (n + 1) w) (hb : Alkan 4 b) (hp : Alkan 5 p) :
    vodiki (n + 1) w = vodiki n v + 2 ∧ vodiki 4 b = 10 ∧ vodiki 5 p = 12 ∧ 12 = 10 + 2 := by
  rw [alkan_H _ _ hv, alkan_H _ _ hw, alkan_H _ _ hb, alkan_H _ _ hp]; omega

example := pentan 3 propan butan butan (butan ++ [(3, 4, 1)]) (by decide) (by decide) (by decide) (by decide)

/-- Razlaga 4, tabela: enojna vez.
trditev: KEM-OS-9/ogljik-in-organske-spojine#enojna
besedilo: »| enojna | $\mathrm{C{-}C}$ | $1$ | etan $\mathrm{C_2H_6}$ |« -/
theorem enojna : Molekula 2 etan ∧ pari etan = 1 ∧ vodiki 2 etan = 6 := by decide

/-- Razlaga 4, tabela: dvojna vez.
trditev: KEM-OS-9/ogljik-in-organske-spojine#dvojna
besedilo: »| dvojna | $\mathrm{C{=}C}$ | $2$ | eten $\mathrm{C_2H_4}$ |« -/
theorem dvojna : Molekula 2 eten ∧ pari eten = 2 ∧ vodiki 2 eten = 4 := by decide

/-- Razlaga 4, tabela: trojna vez.
trditev: KEM-OS-9/ogljik-in-organske-spojine#trojna
besedilo: »| trojna | $\mathrm{C{\equiv}C}$ | $3$ | etin $\mathrm{C_2H_2}$ |« -/
theorem trojna : Molekula 2 etin ∧ pari etin = 3 ∧ vodiki 2 etin = 2 := by decide

/-- Vsaka vez zasede na obeh svojih atomih toliko vezi, kolikor je njen red.
pomozno -/
theorem vez_zasede (v : List Vez) (t : Vez) (ht : t ∈ v) : t.2.2 ≤ stopnja v t.1 ∧ t.2.2 ≤ stopnja v t.2.1 := by
  induction v with
  | nil => simp at ht
  | cons s v ih =>
    simp only [stopnja, List.map_cons, List.sum_cons] at ih ⊢
    rcases List.mem_cons.1 ht with rfl | h
    · simp only [ite_true]; omega
    · have := ih h; omega

/-- Razlaga 4: dvojna vez zasede dve, trojna tri od štirih vezi, zato je H na takem atomu manj kot pri enojni; v vsakem ogrodju
nosi atom C ob dvojni vezi največ 2, ob trojni največ 1 atom H.
trditev: KEM-OS-9/ogljik-in-organske-spojine#manj-vodika
besedilo: »Dvojna vez šteje kot **dve** od štirih vezi ogljika, trojna kot **tri**. Na vsak tak atom C se zato veže manj vodika.« -/
theorem manj_vodika : (∀ i < 2, stopnja eten i = 2 ∧ stopnja etin i = 3 ∧ naC eten i < naC etan i ∧ naC etin i < naC eten i) ∧
    ∀ v : List Vez, ∀ t ∈ v, (t.2.2 = 2 → naC v t.1 ≤ 2 ∧ naC v t.2.1 ≤ 2) ∧ (t.2.2 = 3 → naC v t.1 ≤ 1 ∧ naC v t.2.1 ≤ 1) := by
  refine ⟨by decide, fun v t ht => ?_⟩
  have := vez_zasede v t ht
  simp only [naC]
  constructor <;> intro h <;> omega

example := manj_vodika.1 0 (by decide)
example := (manj_vodika.2 propen (0, 1, 2) (by decide)).1 rfl

/-- Premisli: eten ima 2 + 2, etan 3 + 3 atomov H.
trditev: KEM-OS-9/ogljik-in-organske-spojine#eten-etan
besedilo: »Pri etenu porabi dvojna vez dve od štirih vezi vsakega C, zato ostaneta za vodik le še dve vezi na atom: $2 + 2 = 4$ atomi H. Pri etanu ima vsak C tri proste vezi: $3 + 3 = 6$.« -/
theorem eten_etan : (∀ i < 2, stopnja eten i = 2 ∧ naC eten i = 2 ∧ naC etan i = 3) ∧ vodiki 2 eten = 2 + 2 ∧ 2 + 2 = 4 ∧
    vodiki 2 etan = 3 + 3 ∧ 3 + 3 = 6 := by decide

example := eten_etan.1 0 (by decide)

/-- Razlaga 5, tabela: racionalna formula butana našteje skupine po vrsti.
trditev: KEM-OS-9/ogljik-in-organske-spojine#racionalna
besedilo: »| racionalna | $\mathrm{CH_3{-}CH_2{-}CH_2{-}CH_3}$ | katere skupine si sledijo |« -/
theorem racionalna : skupine 4 butan = [3, 2, 2, 3] := by decide

/-- Razlaga 5: različni molekuli imata lahko enako molekulsko formulo.
trditev: KEM-OS-9/ogljik-in-organske-spojine#iste-formule
besedilo: »Zato ima lahko več različnih molekul enako molekulsko formulo.« -/
theorem iste_formule : ∃ v w, Molekula 4 v ∧ Molekula 4 w ∧ vodiki 4 v = vodiki 4 w ∧ ¬ IstaZgradba 4 v w :=
  ⟨butan, izobutan, by decide⟩

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p1-ogljik
besedilo: »Preštejemo atome C: $x = 3$.« -/
theorem p1_ogljik : Molekula 3 propan ∧ (skupine 3 propan).length = 3 := by decide

/-- Primer 1, korak 2.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p1-vodik
besedilo: »Atome H štejemo po ogljikih, da nobenega ne izpustimo: $3 + 2 + 3 = 8$, torej $y = 8$.« -/
theorem p1_vodik : skupine 3 propan = [3, 2, 3] ∧ 3 + 2 + 3 = 8 ∧ vodiki 3 propan = 8 := by decide

/-- Primer 1, korak 3.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p1-formula
besedilo: »Molekulska formula je $\mathrm{C_3H_8}$.« -/
theorem p1_formula : ((skupine 3 propan).length, vodiki 3 propan) = (3, 8) := by decide

/-- Primer 1, korak 4: krajna C imata po tri H, srednji dva.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p1-racionalna
besedilo: »Krajna ogljika nosita po tri H, srednji dva, zato je racionalna formula $\mathrm{CH_3{-}CH_2{-}CH_3}$.« -/
theorem p1_racionalna : naC propan 0 = 3 ∧ naC propan 2 = 3 ∧ naC propan 1 = 2 ∧ skupine 3 propan = [3, 2, 3] := by decide

/-- Primer 1, odgovor; vsak alkan s tremi C ima 8 atomov H.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p1-odgovor
besedilo: »Odgovor: propan ima molekulsko formulo $\mathrm{C_3H_8}$ in racionalno $\mathrm{CH_3{-}CH_2{-}CH_3}$.« -/
theorem p1_odgovor : (∀ v, Alkan 3 v → vodiki 3 v = 8) ∧ Alkan 3 propan ∧ skupine 3 propan = [3, 2, 3] :=
  ⟨fun v h => alkan_H 3 v h, by decide⟩

example := p1_odgovor.1 propan (by decide)

/-- Primer 2, pravilo: H na atomu C je 4 minus število vezi do sosednjih C, v vsaki veljavni molekuli; dvojna vez šteje 2.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p2-pravilo
besedilo: »Ogljik ima $4$ vezi. Število H na posameznem C $= 4 -$ (število vezi do sosednjih atomov C), pri čemer dvojna vez šteje $2$.« -/
theorem p2_pravilo (n : ℕ) (v : List Vez) (h : Molekula n v) : (∀ i < n, naC v i + stopnja v i = 4 ∧ (naC v i : ℤ) = 4 - stopnja v i) ∧
    ∀ i j, i ≠ j → stopnja [(i, j, 2)] i = 2 ∧ stopnja [(i, j, 2)] j = 2 := by
  refine ⟨fun i hi => ?_, fun i j hij => ?_⟩
  · have := h.2.2.2 i hi
    simp only [naC]; omega
  · simp [stopnja, hij, hij.symm]

example := (p2_pravilo 3 propen (by decide)).1 0 (by decide)
example := (p2_pravilo 3 propen (by decide)).2 0 1 (by decide)

/-- Primer 2, korak 1.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p2-c1
besedilo: »$\mathrm{C_1}$ ima dvojno vez, ki šteje $2$: $4 - 2 = 2$, torej nosi $2$ H.« -/
theorem p2_c1 : stopnja propen 0 = 2 ∧ 4 - 2 = 2 ∧ naC propen 0 = 2 := by decide

/-- Primer 2, korak 2.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p2-c2
besedilo: »$\mathrm{C_2}$ ima dvojno in enojno vez, skupaj $2 + 1 = 3$: $4 - 3 = 1$, torej nosi $1$ H.« -/
theorem p2_c2 : stopnja propen 1 = 2 + 1 ∧ 2 + 1 = 3 ∧ 4 - 3 = 1 ∧ naC propen 1 = 1 := by decide

/-- Primer 2, korak 3.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p2-c3
besedilo: »$\mathrm{C_3}$ ima le enojno vez: $4 - 1 = 3$, torej nosi $3$ H.« -/
theorem p2_c3 : stopnja propen 2 = 1 ∧ 4 - 1 = 3 ∧ naC propen 2 = 3 := by decide

/-- Primer 2, korak 4.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p2-vsota
besedilo: »Seštejemo vodike: $2 + 1 + 3 = 6$.« -/
theorem p2_vsota : vodiki 3 propen = 2 + 1 + 3 ∧ 2 + 1 + 3 = 6 := by decide

/-- Primer 2, odgovor.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p2-odgovor
besedilo: »racionalna formula je $\mathrm{CH_2{=}CH{-}CH_3}$, molekulska $\mathrm{C_3H_6}$« -/
theorem p2_odgovor : Molekula 3 propen ∧ skupine 3 propen = [2, 1, 3] ∧ ((skupine 3 propen).length, vodiki 3 propen) = (3, 6) := by
  decide

/-- Primer 3, obrazca: iz m = n · M sledi n = m/M, kjer je M = 12x + y (za vsaj en atom C).
trditev: KEM-OS-9/ogljik-in-organske-spojine#p3-obrazec
besedilo: »Iz racionalne formule najprej molekulska, nato $M = x \cdot M(\mathrm{C}) + y \cdot M(\mathrm{H})$ in $n = \dfrac{m}{M}$.« -/
theorem p3_obrazec (x y : ℕ) (hx : 1 ≤ x) (n m : ℝ) : M x y = x * M 1 0 + y * M 0 1 ∧ (m = n * M x y ↔ n = m / M x y) := by
  have h : M x y ≠ 0 := by
    have : (1 : ℝ) ≤ x := by exact_mod_cast hx
    unfold M; positivity
  refine ⟨by simp [M], by rw [eq_div_iff h, eq_comm]⟩

example := p3_obrazec 4 10 (by norm_num) 1 58

/-- Primer 3, korak 1.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p3-atomi
besedilo: »Iz racionalne formule preštejemo atome. Ogljikov je $4$, vodikov $3 + 2 + 2 + 3 = 10$. Molekulska formula je $\mathrm{C_4H_{10}}$.« -/
theorem p3_atomi : (skupine 4 butan).length = 4 ∧ skupine 4 butan = [3, 2, 2, 3] ∧ 3 + 2 + 2 + 3 = 10 ∧ vodiki 4 butan = 10 := by decide

/-- Primer 3, korak 2.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p3-molska
besedilo: »Molska masa, z upoštevanjem indeksov: $4 \cdot 12 + 10 \cdot 1 = 58$, torej $M = 58\,\mathrm{g/mol}$.« -/
theorem p3_molska : M 4 (vodiki 4 butan) = 4 * 12 + 10 * 1 ∧ (4 * 12 + 10 * 1 : ℝ) = 58 := by
  rw [show vodiki 4 butan = 10 by decide]; norm_num [M]

/-- Primer 3, korak 3: 230 g butana.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p3-mnozina
besedilo: »Množina: $n = \dfrac{230\,\mathrm{g}}{58\,\mathrm{g/mol}} \approx 3{,}97\,\mathrm{mol}$.« -/
theorem p3_mnozina (n : ℝ) (h : 230 = n * M 4 (vodiki 4 butan)) : n = 230 / 58 ∧ |n - 3.97| < 0.005 := by
  rw [p3_molska.1, p3_molska.2] at h
  have : n = 230 / 58 := by linarith
  refine ⟨this, ?_⟩
  rw [this, abs_lt]; constructor <;> norm_num

example := p3_mnozina (230 / 58) (by rw [p3_molska.1]; norm_num)

/-- Primer 3, odgovor.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p3-odgovor
besedilo: »Odgovor: v kartuši je približno $3{,}97\,\mathrm{mol}$ butana.« -/
theorem p3_odgovor (n : ℝ) (h : 230 = n * M 4 (vodiki 4 butan)) : |n - 3.97| < 0.005 := (p3_mnozina n h).2

example := p3_odgovor (230 / 58) (by rw [p3_molska.1]; norm_num)

/-- Primer 4, korak 1.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p4-srednji
besedilo: »Molekula je razvejana: srednji C ima tri sosednje atome C, zato zanj ostane $4 - 3 = 1$ vez za vodik.« -/
theorem p4_srednji : Molekula 4 izobutan ∧ stopnja izobutan 1 = 3 ∧ 4 - 3 = 1 ∧ naC izobutan 1 = 1 := by decide

/-- Primer 4, korak 2.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p4-ogljik
besedilo: »Ogljikovih atomov je $4$: trije v glavni vrsti in eden v oklepaju.« -/
theorem p4_ogljik : (skupine 4 izobutan).length = 3 + 1 ∧ 3 + 1 = 4 := by decide

/-- Primer 4, rešitev: enaka formula, druga zgradba; C₄H₁₀ zato ne določi plina.
trditev: KEM-OS-9/ogljik-in-organske-spojine#p4-resitev
besedilo: »Vodikov je $3 + 1 + 3 + 3 = 10$, molekulska formula je $\mathrm{C_4H_{10}}$, enaka kot pri butanu. Vendar je zemljevid drugačen: veriga je razvejana.« -/
theorem p4_resitev : skupine 4 izobutan = [3, 1, 3, 3] ∧ 3 + 1 + 3 + 3 = 10 ∧ vodiki 4 izobutan = 10 ∧ vodiki 4 butan = 10 ∧
    stopnja izobutan 1 = 3 ∧ (∀ i < 4, stopnja butan i ≤ 2) ∧ ¬ IstaZgradba 4 butan izobutan := by decide

example := p4_resitev.2.2.2.2.2.1 0 (by decide)

/-! ## Pogoste napake, povzetek, analogija -/

/-- Napaka 1: v vsaki veljavni molekuli dopolnimo vezi do sosedov z vodiki do 4; CH₂ na koncu in CH₃ v sredini enojne verige tega ne izpolnita.
trditev: KEM-OS-9/ogljik-in-organske-spojine#n-tri-ali-pet
besedilo: »**Ogljik s tremi ali petimi vezmi.** Učenec zapiše $\mathrm{CH_2}$ na konec verige ali $\mathrm{CH_3}$ v sredino in dobi napačno število vodikov. Ogljik ima vedno $4$ vezi. Pri vsakem C preštej vezi do sosedov in dodaj toliko H, da jih je skupaj $4$.« -/
theorem n_tri_ali_pet : (∀ n v, Molekula n v → ∀ i < n, stopnja v i + naC v i = 4) ∧ stopnja butan 0 + 2 = 3 ∧ stopnja butan 1 + 3 = 5 := by
  refine ⟨fun n v h i hi => ?_, by decide, by decide⟩
  have := ((p2_pravilo n v h).1 i hi).1; omega

example := n_tri_ali_pet.1 4 butan (by decide) 0 (by decide)

/-- Napaka 2: če dvojno vez štejemo enkrat, dobimo C₂H₆ namesto C₂H₄; več kot je skupnih parov, manj je vodika.
trditev: KEM-OS-9/ogljik-in-organske-spojine#n-dvojna
besedilo: »**Dvojna vez šteje kot ena.** Kdor dvojno vez šteje enkrat, eten zapiše kot $\mathrm{C_2H_6}$. Dvojna vez zasede dve od štirih vezi ogljika, trojna tri, zato je vodikov manj.« -/
theorem n_dvojna : vodiki 2 [(0, 1, 1)] = 6 ∧ vodiki 2 eten = 4 ∧ stopnja eten 0 = 2 ∧ stopnja etin 0 = 3 ∧
    ∀ n v w, Molekula n v → Molekula n w → pari v < pari w → vodiki n w < vodiki n v := by
  refine ⟨by decide, by decide, by decide, by decide, fun n v w hv hw h => ?_⟩
  have := stetje n v hv
  have := stetje n w hw
  omega

example := n_dvojna.2.2.2.2 2 etan eten (by decide) (by decide) (by decide)

/-- Napaka 4: butan in izobutan imata isto molekulsko formulo in različno zgradbo; racionalni formuli se razlikujeta.
trditev: KEM-OS-9/ogljik-in-organske-spojine#n-formula
besedilo: »**»Molekulska formula pove, kakšna je molekula.«** $\mathrm{C_4H_{10}}$ pove le, koliko je atomov, ne kako so povezani. Butan in izobutan imata isto molekulsko formulo, a različno zgradbo. Zgradbo pokaže šele racionalna ali strukturna formula.« -/
theorem n_formula : vodiki 4 butan = 10 ∧ vodiki 4 izobutan = 10 ∧ ¬ IstaZgradba 4 butan izobutan ∧
    ¬ (skupine 4 butan).Perm (skupine 4 izobutan) := by decide

/-- Povzetek: dvojna vez šteje kot 2, trojna kot 3 (pri obeh atomih).
trditev: KEM-OS-9/ogljik-in-organske-spojine#povzetek-vezi
besedilo: »Med atomoma C je lahko enojna, dvojna ali trojna vez; dvojna šteje kot $2$ vezi, trojna kot $3$.« -/
theorem povzetek_vezi (i j : ℕ) (h : i ≠ j) : (stopnja [(i, j, 1)] i = 1 ∧ stopnja [(i, j, 1)] j = 1) ∧
    (stopnja [(i, j, 2)] i = 2 ∧ stopnja [(i, j, 2)] j = 2) ∧ stopnja [(i, j, 3)] i = 3 ∧ stopnja [(i, j, 3)] j = 3 := by
  simp [stopnja, h, h.symm]

example := povzetek_vezi 0 1 (by decide)

/-- Povzetek: molekulska in racionalna formula butana.
trditev: KEM-OS-9/ogljik-in-organske-spojine#povzetek-formule
besedilo: »Molekulska formula ($\mathrm{C_4H_{10}}$) pove število atomov, racionalna ($\mathrm{CH_3{-}CH_2{-}CH_2{-}CH_3}$) zaporedje skupin, strukturna vse vezi.« -/
theorem povzetek_formule : ((skupine 4 butan).length, vodiki 4 butan) = (4, 10) ∧ skupine 4 butan = [3, 2, 2, 3] := by decide

/-- Povzetek: enaka formula, različni molekuli.
trditev: KEM-OS-9/ogljik-in-organske-spojine#povzetek-enaka
besedilo: »Enako molekulsko formulo imajo lahko različne molekule.« -/
theorem povzetek_enaka : ∃ v w, Molekula 4 v ∧ Molekula 4 w ∧ vodiki 4 v = vodiki 4 w ∧ ¬ IstaZgradba 4 v w := iste_formule

/-- Analogija: krajni atom ima enega soseda in tri H, srednji dva soseda in dva H.
trditev: KEM-OS-9/ogljik-in-organske-spojine#roke-butan
besedilo: »Krajni porabi eno roko za soseda, preostale tri primejo vodiki. Srednji porabi dve roki za sosede, dve ostaneta za vodika.« -/
theorem roke_butan : (∀ i ∈ [0, 3], stopnja butan i = 1 ∧ naC butan i = 3) ∧ ∀ i ∈ [1, 2], stopnja butan i = 2 ∧ naC butan i = 2 := by decide

example := roke_butan.1 0 (by decide)

/-- Analogija: pri dvojni vezi (brez drugih sosedov) ostaneta dve roki, pri trojni ena.
trditev: KEM-OS-9/ogljik-in-organske-spojine#roke-dvojna
besedilo: »Dvojna vez pomeni, da se soseda držita z **dvema** rokama hkrati. Takemu ogljiku ostaneta le še dve roki za vodik. Pri trojni vezi ostane samo ena.« -/
theorem roke_dvojna : ∀ i < 2, naC eten i = 2 ∧ naC etin i = 1 := by decide

example := roke_dvojna 0 (by decide)

/-! ## Preveri se -/

/-- Preveri se 1: metan, en C in štirje H.
trditev: KEM-OS-9/ogljik-in-organske-spojine#k1-metan
besedilo: »ogljikovodik: en C, štirje H« -/
theorem k1_metan : Molekula 1 [] ∧ skupine 1 [] = [4] := by decide

/-- Preveri se 2: po 2 H na vsak C da 12, krajna pa imata po 3.
trditev: KEM-OS-9/ogljik-in-organske-spojine#k2-dvanajst
besedilo: »To dobiš, če vsakemu C pripišeš po $2$ H, kot da bi bili vsi v sredini verige. Krajna C imata po $3$ H.« -/
theorem k2_dvanajst : 6 * 2 = 12 ∧ vodiki 6 heksan ≠ 12 ∧ naC heksan 0 = 3 ∧ naC heksan 5 = 3 := by decide

/-- Preveri se 2: 24 bi pomenilo štiri H na vsakem C, del vezi pa gre sosedom.
trditev: KEM-OS-9/ogljik-in-organske-spojine#k2-stiriindvajset
besedilo: »To je $4 \cdot 6$: kot da bi vse štiri vezi vsakega C šle na vodik. Del vezi porabijo sosednji atomi C.« -/
theorem k2_stiriindvajset : 4 * 6 = 24 ∧ vodiki 6 heksan ≠ 24 ∧ (∀ i < 6, 1 ≤ stopnja heksan i) ∧ 24 = vodiki 6 heksan + 2 * pari heksan := by
  decide

example := k2_stiriindvajset.2.2.1 0 (by decide)

/-- Preveri se 2: 18 bi pomenilo tri H na vsakem C, srednji štirje pa imajo po dva.
trditev: KEM-OS-9/ogljik-in-organske-spojine#k2-osemnajst
besedilo: »To je $3 \cdot 6$, po tri H na vsak C. Tri imata le krajna atoma, srednji štirje imajo po dva.« -/
theorem k2_osemnajst : 3 * 6 = 18 ∧ vodiki 6 heksan ≠ 18 ∧ (∀ i < 6, naC heksan i = 3 ↔ i = 0 ∨ i = 5) ∧ ∀ i ∈ [1, 2, 3, 4], naC heksan i = 2 := by
  decide

example := k2_osemnajst.2.2.1 0 (by decide)

/-- Preveri se 2: heksan.
trditev: KEM-OS-9/ogljik-in-organske-spojine#k2-prav
besedilo: »Krajna atoma C imata po $3$ H, štirje srednji po $2$: $3 + 2 + 2 + 2 + 2 + 3 = 14$. Formula je $\mathrm{C_6H_{14}}$ (heksan).« -/
theorem k2_prav : Alkan 6 heksan ∧ skupine 6 heksan = [3, 2, 2, 2, 2, 3] ∧ 3 + 2 + 2 + 2 + 2 + 3 = 14 ∧ vodiki 6 heksan = 14 := by decide

/-- Preveri se 4: dvojna vez porabi 2 od 4 vezi.
trditev: KEM-OS-9/ogljik-in-organske-spojine#k4-korak2
besedilo: »Ta korak je pravilen: dvojna vez porabi $2$ od $4$ vezi, ostaneta $2$.« -/
theorem k4_korak2 : ∀ i < 2, stopnja eten i = 2 ∧ 4 - 2 = 2 ∧ naC eten i = 2 := by decide

example := k4_korak2 0 (by decide)

/-- Preveri se 4: na vsak C dva H; s tremi bi imel pet vezi.
trditev: KEM-OS-9/ogljik-in-organske-spojine#k4-prav
besedilo: »Ker vsakemu C ostaneta $2$ vezi, nanj pripnemo $2$ H, ne $3$. Pravilna formula je $\mathrm{C_2H_4}$; s tremi H bi ogljik imel pet vezi.« -/
theorem k4_prav : (∀ i < 2, naC eten i = 2 ∧ stopnja eten i + 3 = 5) ∧ vodiki 2 eten = 4 := by decide

example := k4_prav.1 0 (by decide)

/-- Preveri se 5: enaka molekulska formula dopušča različno povezane atome.
trditev: KEM-OS-9/ogljik-in-organske-spojine#k5-enaka
besedilo: »Enaka molekulska formula pove le število atomov. Atomi so lahko povezani različno.« -/
theorem k5_enaka : ∃ v w, Molekula 4 v ∧ Molekula 4 w ∧ vodiki 4 v = vodiki 4 w ∧ ¬ IstaZgradba 4 v w := iste_formule

/-- Preveri se 5: razvejanost ne spremeni števila H (vsak alkan z n atomi C jih ima enako).
trditev: KEM-OS-9/ogljik-in-organske-spojine#k5-razvejanost
besedilo: »Razvejanost ne doda atomov; ob istem številu C in H se spremeni le razporeditev.« -/
theorem k5_razvejanost (n : ℕ) (v w : List Vez) (hv : Alkan n v) (hw : Alkan n w) : vodiki n v = vodiki n w := by
  rw [alkan_H n v hv, alkan_H n w hw]

example := k5_razvejanost 4 butan izobutan (by decide) (by decide)

/-- Preveri se 5: v butanu nima noben C več kot dveh sosedov, v izobutanu ima eden tri.
trditev: KEM-OS-9/ogljik-in-organske-spojine#k5-prav
besedilo: »Butan ima nerazvejano verigo, izobutan razvejano.« -/
theorem k5_prav : (∀ i < 4, stopnja butan i ≤ 2) ∧ ∃ i < 4, stopnja izobutan i = 3 := by decide

example := k5_prav.1 0 (by decide)

end Evklid.Lekcije.KEM_OS_9.OgljikInOrganskeSpojine
