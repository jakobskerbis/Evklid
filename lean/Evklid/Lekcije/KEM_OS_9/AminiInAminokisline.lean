/-
vir: content/lessons/KEM-OS-9/amini-in-aminokisline.md
sha256: a5b0bf521a1dd57bbe90f8286b31672071cb1c5512d3faa2b90c41c84c703dc3
Model: molekula ali skupina je preslikava elementov v število atomov, molska masa (g/mol, realno število) je vsota atomskih mas iz lekcije.
Enačba je urejena, če ima vsak element na obeh straneh enako atomov; pri ionih se ohrani še naboj. Aminokislina je v računu
peptidne vezi zapisana na dva načina: kot `X` s skupino OH in kot `Y` z vodikom; vez nastane, ko odideta OH in H. Ravna veriga iz `n`
aminokislin ima `n - 1` vezi. Mase so v gramih, množina v mol; `m = n · M` je pomen molske mase. Približki so dokazani z mejami, ki
ustrezajo zapisanim mestom.
Ni v Leanu: imena aminov, bazičnost in obarvanje lakmusa, vonj, izhlapevanje, lepila in barvila, poskus z ananasom, encimi, število
aminokislin v beljakovinah in esencialnih, delež glicina v želatini (podatek), tališče, simulacija, analogija z vagoni. Enačbi iz
lekcije sta preverjeni kot urejeni, ne kot reakciji, ki res potečeta.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.AminiInAminokisline

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | N | O

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .N, .O]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
noncomputable def Ar : El → ℝ
  | .H => 1
  | .C => 12
  | .N => 14
  | .O => 16

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Skupna masa (g) danih množin snovi (v mol): vsota `n · M`. -/
noncomputable def masa (s : List (ℕ × Snov)) : ℝ := (s.map fun p => (p.1 : ℝ) * M p.2).sum

/-- Masa je vsota po elementih: relativna atomska masa krat število atomov.
pomozno -/
theorem masa_po_elementih (s : List (ℕ × Snov)) : masa s = (vsi.map fun e => Ar e * (atomi s e : ℝ)).sum := by
  induction s with
  | nil => simp [masa, atomi, vsi]
  | cons p s ih =>
    have h1 : masa (p :: s) = (p.1 : ℝ) * M p.2 + masa s := by simp [masa]
    have h2 : ∀ e, atomi (p :: s) e = p.1 * p.2 e + atomi s e := fun e => by simp [atomi]
    rw [h1, ih]
    simp only [h2, M, vsi, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    push_cast
    ring

/-- Če je enačba urejena, je masa na obeh straneh enaka.
pomozno -/
theorem ohranitev_mase (L D : List (ℕ × Snov)) (h : Urejena L D) : masa L = masa D := by
  rw [masa_po_elementih, masa_po_elementih]
  congr 1
  exact List.map_congr_left fun e _ => by rw [h e]

/-- Delec z nabojem: formula in naboj. -/
abbrev Delec := Snov × ℤ

/-- Skupni naboj na eni strani enačbe s koeficienti. -/
def naboj (s : List (ℕ × Delec)) : ℤ := (s.map fun p => (p.1 : ℤ) * p.2.2).sum

/-- Enačba z ioni je urejena: ohranijo se atomi vsakega elementa in naboj. -/
def UrejenaZNabojem (L D : List (ℕ × Delec)) : Prop :=
  Urejena (L.map fun p => (p.1, p.2.1)) (D.map fun p => (p.1, p.2.1)) ∧ naboj L = naboj D

/-- Vodik kot atom. -/
def vodik : Snov | .H => 1 | _ => 0
/-- Skupina –OH. -/
def OH : Snov | .O => 1 | .H => 1 | _ => 0
/-- Skupina –CH₃. -/
def CH3 : Snov | .C => 1 | .H => 3 | _ => 0
/-- Skupina –NH₂. -/
def NH2 : Snov | .N => 1 | .H => 2 | _ => 0
/-- Skupina –CH₂–. -/
def CH2 : Snov | .C => 1 | .H => 2 | _ => 0
/-- Karboksilna skupina –COOH. -/
def COOH : Snov | .C => 1 | .O => 2 | .H => 1 | _ => 0
/-- Amoniak NH₃. -/
def NH3 : Snov | .N => 1 | .H => 3 | _ => 0
/-- Metilamin CH₃NH₂. -/
def metilamin : Snov | .C => 1 | .H => 3 + 2 | .N => 1 | _ => 0
/-- Ion CH₃NH₃⁺ (atomi). -/
def metilamonij : Snov | .C => 1 | .H => 3 + 3 | .N => 1 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Glicin H₂N–CH₂–COOH, preštet po skupinah. -/
def glicin : Snov | .C => 1 + 1 | .H => 2 + 2 + 1 | .N => 1 | .O => 2
/-- Ion dvojček ⁺H₃N–CH₂–COO⁻ (atomi). -/
def dvojcek : Snov | .C => 1 + 1 | .H => 3 + 2 | .N => 1 | .O => 2
/-- Alanin H₂N–CH(CH₃)–COOH, preštet po skupinah. -/
def alanin : Snov | .C => 1 + 1 + 1 | .H => 2 + 1 + 3 + 1 | .N => 1 | .O => 2
/-- Dipeptid iz glicina in alanina C₅H₁₀N₂O₃. -/
def dipeptid : Snov | .C => 5 | .H => 10 | .N => 2 | .O => 3
/-- Dipeptid iz dveh glicinov C₄H₈N₂O₃. -/
def diglicin : Snov | .C => 4 | .H => 8 | .N => 2 | .O => 3
/-- Veriga treh glicinov C₆H₁₁N₃O₄. -/
def triglicin : Snov | .C => 6 | .H => 11 | .N => 3 | .O => 4
/-- Veriga desetih glicinov C₂₀H₃₂N₁₀O₁₁. -/
def dekaglicin : Snov | .C => 20 | .H => 32 | .N => 10 | .O => 11

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mglicin : M glicin = 75 := by norm_num [M, vsi, Ar, glicin]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem malanin : M alanin = 89 := by norm_num [M, vsi, Ar, alanin]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mdipeptid : M dipeptid = 146 := by norm_num [M, vsi, Ar, dipeptid]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2O : M H2O = 18 := by norm_num [M, vsi, Ar, H2O]

/-- Iz aminokislin `a` in `b` nastane dipeptid `d`, pri tem odide ena voda. -/
def Peptid (a b d : Snov) : Prop := Urejena [(1, a), (1, b)] [(1, d), (1, H2O)]

/-- Ravna veriga `v` iz `n` enakih aminokislin `a`: pri vsaki od `n - 1` vezi odide voda. -/
def Veriga (n : ℕ) (a v : Snov) : Prop := Urejena [(n, a)] [(1, v), (n - 1, H2O)]

/-- Zgled dipeptida.
pomozno -/
theorem dipeptid_nastanek : Peptid glicin alanin dipeptid := by intro e; cases e <;> rfl

/-- Zgled verige.
pomozno -/
theorem dekaglicin_nastanek : Veriga 10 glicin dekaglicin := by intro e; cases e <;> rfl

/-- Molska masa dipeptida iz ohranitve mase.
pomozno -/
theorem peptid_masa (a b d : Snov) (h : Peptid a b d) : M d = M a + M b - M H2O := by
  have := ohranitev_mase _ _ h
  simp only [masa, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.cast_one] at this
  linarith

/-- Molska masa verige iz ohranitve mase.
pomozno -/
theorem veriga_masa (n : ℕ) (a v : Snov) (hn : 1 ≤ n) (h : Veriga n a v) : M v = n * M a - (n - 1) * M H2O := by
  have := ohranitev_mase _ _ h
  simp only [masa, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.cast_sub hn, Nat.cast_one] at this
  linarith

/-- Zamenjava enega vodika v amoniaku z ostankom `R` da skupino NH₂ z ostankom; pri `R = CH₃` je to metilamin.
trditev: KEM-OS-9/amini-in-aminokisline#amin-iz-amoniaka
besedilo: »Če enega od njih zamenjamo z ostankom alkana (alkan brez enega vodika, na primer $\mathrm{{-}CH_3}$), dobimo **amin**« -/
theorem amin_iz_amoniaka : (∀ (R : Snov) (e : El), NH3 e + R e = (NH2 e + R e) + vodik e) ∧
    ∀ e, NH3 e + CH3 e = metilamin e + vodik e := by
  constructor
  · intro R e; cases e <;> simp [NH3, NH2, vodik] <;> ring
  · intro e; cases e <;> rfl

/-- Metilamin in voda: urejeni so atomi in naboj.
trditev: KEM-OS-9/amini-in-aminokisline#metilamin-voda
besedilo: »$$\mathrm{CH_3NH_2 + H_2O \rightleftharpoons CH_3NH_3^+ + OH^-}$$« -/
theorem metilamin_voda : UrejenaZNabojem [(1, metilamin, 0), (1, H2O, 0)] [(1, metilamonij, 1), (1, OH, -1)] := by
  refine ⟨fun e => ?_, rfl⟩
  cases e <;> rfl

/-- Alanin je glicin, v katerem je en vodik zamenjan s skupino CH₃.
trditev: KEM-OS-9/amini-in-aminokisline#alanin-iz-glicina
besedilo: »Alanin ima na srednjem ogljiku namesto enega vodika skupino $\mathrm{{-}CH_3}$« -/
theorem alanin_iz_glicina (e : El) : glicin e + CH3 e = alanin e + vodik e := by cases e <;> rfl

/-- Glicin ima dva atoma ogljika.
trditev: KEM-OS-9/amini-in-aminokisline#glicin-ogljik
besedilo: »koliko atomov ogljika ima glicin? *(Dva.)*« -/
theorem glicin_ogljik : glicin .C = 2 := rfl

/-- Pri vezavi `X–OH` in `H–Y` v `X–Y` odide natanko ena voda, za poljubna ostanka.
trditev: KEM-OS-9/amini-in-aminokisline#peptidna-vez
besedilo: »Karboksilna skupina ene aminokisline se poveže z amino skupino druge. Pri tem odide molekula vode« -/
theorem peptidna_vez (X Y : Snov) (w : ℕ) :
    Urejena [(1, fun e => X e + OH e), (1, fun e => vodik e + Y e)] [(1, fun e => X e + Y e), (w, H2O)] ↔ w = 1 := by
  constructor
  · intro h
    have := h .O
    simp [atomi, OH, vodik, H2O] at this
    omega
  · rintro rfl e
    cases e <;> simp [atomi, OH, vodik, H2O] <;> ring

/-- Tri aminokisline v verigi: odideta dve vodi (preverjeno na glicinu, veriga C₆H₁₁N₃O₄).
trditev: KEM-OS-9/amini-in-aminokisline#tri-aminokisline
besedilo: »koliko molekul vode odide, ko se tri aminokisline povežejo v verigo? *(Dve.)*« -/
theorem tri_aminokisline (w : ℕ) : (Veriga 3 glicin triglicin) ∧ (Urejena [(3, glicin)] [(1, triglicin), (w, H2O)] ↔ w = 2) := by
  have h2 : Veriga 3 glicin triglicin := by intro e; cases e <;> rfl
  refine ⟨h2, fun h => ?_, ?_⟩
  · have := h .O
    simp [atomi, glicin, triglicin, H2O] at this
    omega
  · rintro rfl; exact h2

/-- Glicin: število atomov po skupinah in molekulska formula.
trditev: KEM-OS-9/amini-in-aminokisline#glicin-formula
besedilo: »$2$ C, $5$ H (dva v $\mathrm{NH_2}$, dva v $\mathrm{CH_2}$, eden v $\mathrm{COOH}$), $1$ N in $2$ O. Molekulska formula je $\mathrm{C_2H_5NO_2}$.« -/
theorem glicin_formula : glicin .C = 2 ∧ glicin .H = 5 ∧ glicin .H = 2 + 2 + 1 ∧ glicin .N = 1 ∧ glicin .O = 2 :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Glicin, molska masa.
trditev: KEM-OS-9/amini-in-aminokisline#glicin-masa
besedilo: »$M = 2 \cdot 12 + 5 \cdot 1 + 14 + 2 \cdot 16 = 75$« -/
theorem glicin_masa : M glicin = 2 * 12 + 5 * 1 + 14 + 2 * 16 ∧ M glicin = 75 := by rw [mglicin]; norm_num

/-- Glicin, odgovor: molska masa kot vsota po vseh atomih formule.
trditev: KEM-OS-9/amini-in-aminokisline#glicin-odgovor
besedilo: »Odgovor: molska masa glicina je $75\,\text{g/mol}$.« -/
theorem glicin_odgovor : (vsi.map fun e => Ar e * glicin e).sum = 75 := mglicin

/-- Obrazec za molsko maso dipeptida, posledica ohranitve mase.
trditev: KEM-OS-9/amini-in-aminokisline#dipeptid-obrazec
besedilo: »$M_\text{d} = M_\text{glicina} + M_\text{alanina} - M_\text{vode}$« -/
theorem dipeptid_obrazec (d : Snov) (h : Peptid glicin alanin d) : M d = M glicin + M alanin - M H2O := peptid_masa _ _ _ h

example := dipeptid_obrazec dipeptid dipeptid_nastanek

/-- Alanin, molska masa.
trditev: KEM-OS-9/amini-in-aminokisline#alanin-masa
besedilo: »Molska masa alanina: $3 \cdot 12 + 7 \cdot 1 + 14 + 2 \cdot 16 = 89$, torej $89\,\text{g/mol}$.« -/
theorem alanin_masa : M alanin = 3 * 12 + 7 * 1 + 14 + 2 * 16 ∧ M alanin = 89 := by rw [malanin]; norm_num

/-- Ob nastanku peptidne vezi odide ena voda: masa dipeptida je za maso vode manjša od vsote.
trditev: KEM-OS-9/amini-in-aminokisline#dipeptid-voda
besedilo: »Ob nastanku peptidne vezi odide ena molekula vode, zato njeno maso odštejemo.« -/
theorem dipeptid_voda (w : ℕ) (d : Snov) (hO : d .O = 3) (h : Urejena [(1, glicin), (1, alanin)] [(1, d), (w, H2O)]) :
    w = 1 ∧ M glicin + M alanin - M d = M H2O := by
  have h3 := h .O
  simp [atomi, glicin, alanin, H2O, hO] at h3
  have : w = 1 := by omega
  subst this
  exact ⟨rfl, by rw [peptid_masa _ _ _ h]; ring⟩

example := dipeptid_voda 1 dipeptid rfl dipeptid_nastanek

/-- Dipeptid iz glicina in alanina, molska masa.
trditev: KEM-OS-9/amini-in-aminokisline#dipeptid-masa
besedilo: »$M_\text{d} = 75 + 89 - 18 = 146$« -/
theorem dipeptid_masa (d : Snov) (h : Peptid glicin alanin d) : M d = 75 + 89 - 18 ∧ M d = 146 := by
  rw [peptid_masa _ _ _ h, mglicin, malanin, mH2O]; norm_num

example := dipeptid_masa dipeptid dipeptid_nastanek

/-- Formula dipeptida sledi iz ohranitve atomov in da isto molsko maso.
trditev: KEM-OS-9/amini-in-aminokisline#dipeptid-preizkus
besedilo: »Preverimo s formulo dipeptida $\mathrm{C_5H_{10}N_2O_3}$: $5 \cdot 12 + 10 \cdot 1 + 2 \cdot 14 + 3 \cdot 16 = 146$.« -/
theorem dipeptid_preizkus : (∀ d, Peptid glicin alanin d → d = dipeptid) ∧
    M dipeptid = 5 * 12 + 10 * 1 + 2 * 14 + 3 * 16 ∧ M dipeptid = 146 := by
  refine ⟨fun d h => ?_, by rw [mdipeptid]; norm_num, mdipeptid⟩
  funext e
  have := h e
  cases e <;> simp [atomi, glicin, alanin, H2O] at this <;> simp [dipeptid] <;> omega

example := dipeptid_preizkus.1 dipeptid dipeptid_nastanek

/-- Dipeptid, odgovor.
trditev: KEM-OS-9/amini-in-aminokisline#dipeptid-odgovor
besedilo: »Odgovor: dipeptid ima molsko maso $146\,\text{g/mol}$.« -/
theorem dipeptid_odgovor (d : Snov) (h : Peptid glicin alanin d) : M d = 146 := (dipeptid_masa d h).2

example := dipeptid_odgovor dipeptid dipeptid_nastanek

/-- Lepilo, masa raztopine.
trditev: KEM-OS-9/amini-in-aminokisline#lepilo-masa
besedilo: »$m_\mathrm{r} = 60\,\text{g} + 140\,\text{g} = 200\,\text{g}$.« -/
theorem lepilo_masa (mr mz mv : ℝ) (h : mr = mz + mv) (h₁ : mz = 60) (h₂ : mv = 140) : mr = 60 + 140 ∧ mr = 200 := by
  rw [h, h₁, h₂]; norm_num

example := lepilo_masa 200 60 140 (by norm_num) rfl rfl

/-- Lepilo, masni delež želatine.
trditev: KEM-OS-9/amini-in-aminokisline#lepilo-delez
besedilo: »$w = \dfrac{60\,\text{g}}{200\,\text{g}} = 0{,}3$, kar je $30\,\%$.« -/
theorem lepilo_delez (w mr : ℝ) (h : mr = 60 + 140) (hw : 60 = w * mr) : w = 60 / 200 ∧ w = 0.3 ∧ w = 30 / 100 := by
  rw [h] at hw
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := lepilo_delez 0.3 200 (by norm_num) (by norm_num)

/-- Lepilo, masa glicina.
trditev: KEM-OS-9/amini-in-aminokisline#lepilo-glicin
besedilo: »Glicina je četrtina mase želatine: $m = 0{,}25 \cdot 60\,\text{g} = 15\,\text{g}$.« -/
theorem lepilo_glicin (m : ℝ) (h : m = 1 / 4 * 60) : m = 0.25 * 60 ∧ m = 15 := by rw [h]; norm_num

example := lepilo_glicin 15 (by norm_num)

/-- Lepilo, odgovor.
trditev: KEM-OS-9/amini-in-aminokisline#lepilo-odgovor
besedilo: »lepilo vsebuje $30\,\%$ želatine; v njej je okoli $15\,\text{g}$ glicina« -/
theorem lepilo_odgovor (w m : ℝ) (hw : 60 = w * (60 + 140)) (h : m = 1 / 4 * 60) : w = 30 / 100 ∧ m = 15 :=
  ⟨(lepilo_delez w _ rfl hw).2.2, (lepilo_glicin m h).2⟩

example := lepilo_odgovor 0.3 15 (by norm_num) (by norm_num)

/-- Množina iz mase in molske mase.
trditev: KEM-OS-9/amini-in-aminokisline#mnozina-obrazec
besedilo: »$n = \dfrac{m}{M}$« -/
theorem mnozina_obrazec (m n Mm : ℝ) (hM : 0 < Mm) (h : m = n * Mm) : n = m / Mm := by
  rw [h, mul_div_cancel_right₀ _ hM.ne']

example := mnozina_obrazec 15 0.2 75 (by norm_num) (by norm_num)

/-- 15 g glicina je 0,2 mol; pet takih porcij je en mol, 75 g.
trditev: KEM-OS-9/amini-in-aminokisline#glicin-mnozina
besedilo: »$n = 0{,}2\,\text{mol}$. Pet takih porcij bi dalo en mol, torej $75\,\text{g}$ glicina.« -/
theorem glicin_mnozina (n : ℝ) (h : 15 = n * M glicin) : n = 0.2 ∧ 5 * n = 1 ∧ 5 * 15 = 1 * M glicin ∧ (5 * 15 : ℝ) = 75 := by
  rw [mglicin] at *
  have : n = 0.2 := by linarith
  subst this; norm_num

example := glicin_mnozina 0.2 (by rw [mglicin]; norm_num)

/-- Napaka: vsota brez odštete vode je 164, pravilno je 146.
trditev: KEM-OS-9/amini-in-aminokisline#pozabljena-voda
besedilo: »Učenec sešteje molski masi in dobi za glicin in alanin $164\,\text{g/mol}$. Pri vsaki peptidni vezi odide ena molekula vode, zato je pravilno $146\,\text{g/mol}$.« -/
theorem pozabljena_voda (d : Snov) (h : Peptid glicin alanin d) :
    M glicin + M alanin = 164 ∧ M d = M glicin + M alanin - 1 * M H2O ∧ M d = 146 ∧ M d ≠ 164 := by
  have h1 := (dipeptid_masa d h).2
  rw [h1, mglicin, malanin, mH2O]; norm_num

example := pozabljena_voda dipeptid dipeptid_nastanek

/-- Povzetek: molska masa glicina H₂NCH₂COOH.
trditev: KEM-OS-9/amini-in-aminokisline#povzetek-glicin
besedilo: »najpreprostejša je glicin $\mathrm{H_2NCH_2COOH}$, $M = 75\,\text{g/mol}$.« -/
theorem povzetek_glicin : (∀ e, glicin e = NH2 e + CH2 e + COOH e) ∧ M glicin = 75 :=
  ⟨fun e => by cases e <;> rfl, mglicin⟩

/-- Povzetek: v verigi iz `n` aminokislin je `n - 1` vezi; razlika do vsote mas je ena voda na vsako vez.
trditev: KEM-OS-9/amini-in-aminokisline#povzetek-vezi
besedilo: »pri vsaki vezi odide molekula vode.« -/
theorem povzetek_vezi (n : ℕ) (a v : Snov) (hn : 1 ≤ n) (h : Veriga n a v) : n * M a - M v = (n - 1) * M H2O := by
  rw [veriga_masa n a v hn h]; ring

example := povzetek_vezi 10 glicin dekaglicin (by norm_num) dekaglicin_nastanek

/-- Ion dvojček: premik H⁺ znotraj molekule ohrani atome, skupni naboj ostane 0.
trditev: KEM-OS-9/amini-in-aminokisline#ion-dvojcek
besedilo: »karboksilna skupina odda $\mathrm{H^+}$ kar lastni amino skupini. Nastane molekula z obema nabojema, $\mathrm{{}^+H_3N{-}CH_2{-}COO^-}$« -/
theorem ion_dvojcek : UrejenaZNabojem [(1, glicin, 0)] [(1, dvojcek, 1 + -1)] := by
  refine ⟨fun e => ?_, rfl⟩
  cases e <;> rfl

/-- Deset glicinov: samo 750 je brez odštete vode pri devetih vezeh.
trditev: KEM-OS-9/amini-in-aminokisline#veriga-brez-vode
besedilo: »To je le $10 \cdot 75$. Pozabil si na vodo, ki odide pri vsaki od devetih peptidnih vezi.« -/
theorem veriga_brez_vode (v : Snov) (h : Veriga 10 glicin v) : 10 * M glicin = 10 * 75 ∧ (10 * 75 : ℝ) = 750 ∧
    M v = 750 - 9 * M H2O ∧ M v ≠ 750 := by
  have h1 := veriga_masa _ _ _ (by norm_num) h
  rw [mglicin, mH2O] at *
  norm_num at h1
  rw [h1]; norm_num

example := veriga_brez_vode dekaglicin dekaglicin_nastanek

/-- Deset glicinov: s prišteto vodo dobiš približno 910, pravilno je z odšteto.
trditev: KEM-OS-9/amini-in-aminokisline#veriga-pristeta-voda
besedilo: »Vodo si prištel. Pri peptidni vezi voda odide, zato jo odštejemo.« -/
theorem veriga_pristeta_voda (v : Snov) (h : Veriga 10 glicin v) :
    |10 * M glicin + 9 * M H2O - 910| < 5 ∧ M v = 10 * M glicin - 9 * M H2O ∧ M v < 10 * M glicin := by
  have h1 := veriga_masa _ _ _ (by norm_num) h
  rw [mglicin, mH2O] at *
  norm_num at h1
  rw [h1, abs_lt]; norm_num

example := veriga_pristeta_voda dekaglicin dekaglicin_nastanek

/-- Deset glicinov: 75 je molska masa ene molekule, ne verige.
trditev: KEM-OS-9/amini-in-aminokisline#veriga-ena-molekula
besedilo: »To je molska masa ene molekule glicina, ne verige.« -/
theorem veriga_ena_molekula (v : Snov) (h : Veriga 10 glicin v) : M glicin = 75 ∧ M v ≠ 75 := by
  have h1 := veriga_masa _ _ _ (by norm_num) h
  rw [mglicin, mH2O] at *
  norm_num at h1
  rw [h1]; norm_num

example := veriga_ena_molekula dekaglicin dekaglicin_nastanek

/-- Deset glicinov: 588, na desetice 590.
trditev: KEM-OS-9/amini-in-aminokisline#veriga-deset
besedilo: »$10 \cdot 75 - 9 \cdot 18 = 588$, torej približno $590\,\text{g/mol}$.« -/
theorem veriga_deset (v : Snov) (h : Veriga 10 glicin v) : M v = 10 * 75 - 9 * 18 ∧ M v = 588 ∧ |M v - 590| < 5 := by
  have h1 := veriga_masa _ _ _ (by norm_num) h
  rw [mglicin, mH2O] at h1
  norm_num at h1
  rw [h1, abs_lt]; norm_num

example := veriga_deset dekaglicin dekaglicin_nastanek

/-- Dva glicina dasta dipeptid z maso 132, ne 146.
trditev: KEM-OS-9/amini-in-aminokisline#dva-glicina
besedilo: »Dva glicina bi dala $75 + 75 - 18 = 132\,\text{g/mol}$, ne $146$.« -/
theorem dva_glicina (d : Snov) (h : Peptid glicin glicin d) : M d = 75 + 75 - 18 ∧ M d = 132 ∧ M d ≠ 146 := by
  rw [peptid_masa _ _ _ h, mglicin, mH2O]; norm_num

example := dva_glicina diglicin (by intro e; cases e <;> rfl)

/-- Druga aminokislina: brez vode dobiš 71, kar ni prava masa.
trditev: KEM-OS-9/amini-in-aminokisline#druga-brez-vode
besedilo: »Tako dobiš s $146 - 75$, če pozabiš, da je ob nastanku vezi odšla voda.« -/
theorem druga_brez_vode (a d : Snov) (h : Peptid glicin a d) (hd : M d = 146) :
    (146 - 75 : ℝ) = 71 ∧ M a = 146 - 75 + M H2O ∧ M a ≠ 71 := by
  have := peptid_masa _ _ _ h
  rw [hd, mglicin, mH2O] at this
  have h2 : M a = 89 := by linarith
  rw [h2, mH2O]; norm_num

example := druga_brez_vode alanin dipeptid dipeptid_nastanek mdipeptid

/-- Druga aminokislina ima molsko maso 89, enako kot alanin.
trditev: KEM-OS-9/amini-in-aminokisline#druga-aminokislina
besedilo: »$M = 146 + 18 - 75 = 89\,\text{g/mol}$, kar je alanin.« -/
theorem druga_aminokislina (a d : Snov) (h : Peptid glicin a d) (hd : M d = 146) :
    M a = 146 + 18 - 75 ∧ M a = 89 ∧ M a = M alanin := by
  have := peptid_masa _ _ _ h
  rw [hd, mglicin, mH2O] at this
  have h2 : M a = 89 := by linarith
  rw [h2, malanin]; norm_num

example := druga_aminokislina alanin dipeptid dipeptid_nastanek mdipeptid

end Evklid.Lekcije.KEM_OS_9.AminiInAminokisline
