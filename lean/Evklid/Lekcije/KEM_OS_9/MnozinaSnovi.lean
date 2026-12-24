/-
vir: content/lessons/KEM-OS-9/mnozina-snovi.md
sha256: be6bb6f46f0ed4ef507c6708435d43c35f2dbaee0a57dca4fdc1751e80339441
Model: formula snovi je preslikava elementov v število atomov, molska masa `M` (g/mol) je vsota relativnih atomskih mas iz lekcije
(H 1, C 12, O 16, Na 23, S 32, Cl 35,5). Vzorec je število delcev `N` (realno število) snovi s formulo `f`; masa atoma je A_r · u, kjer
je u dvanajstina mase atoma ¹²C, mol pa je izbran tako, da je N_A · u = 1 g (razlaga v »Bolj natančno«), zato je tu `u = 1/NA`. Množina je `N/NA`, NA = 6,02 · 10²³ (v 1/mol).
Mase so v g, množine v mol. Pri preverjanju enot je enota dvojica eksponentov (g, mol); množenje enot sešteje, deljenje odšteje
eksponente. Saharoza je C₁₂H₂₂O₁₁ (formule lekcija ne navaja).
Ni v Leanu: masa atoma ogljika in vrednost Avogadrove konstante (merjeni oziroma dogovorjeni), definicije množine, mola in molske mase,
zgodovina (Dalton, Ostwald, Avogadro), simulacija, prispodoba z ducatom, od kod relativne atomske mase, natančna vrednost N_A iz leta 2019,
deleža izotopov klora (tu podatek: tri četrtine in ena četrtina), besedila nalog.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.MnozinaSnovi

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O | Na | S | Cl
deriving DecidableEq

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu. -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .O, .Na, .S, .Cl]

/-- Relativne atomske mase iz lekcije. -/
noncomputable def Ar : El → ℝ
  | .H => 1
  | .C => 12
  | .O => 16
  | .Na => 23
  | .S => 32
  | .Cl => 35.5

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := (vsi.map fun e => (f e : ℝ) * Ar e).sum

/-- Število vseh atomov v enem delcu. -/
def atomov (f : Snov) : ℕ := (vsi.map f).sum

/-- Avogadrova konstanta (1/mol), kot v lekciji. -/
noncomputable def NA : ℝ := 6.02 * 10 ^ 23

/-- Dvanajstina mase atoma ogljika-12 v gramih (izbira mola: NA · u = 1). -/
noncomputable def u : ℝ := 1 / NA

/-- Masa enega delca (g): vsota mas vseh njegovih atomov. -/
noncomputable def delec (f : Snov) : ℝ := (vsi.map fun e => (f e : ℝ) * (Ar e * u)).sum

/-- Množina (mol) vzorca z `N` delci. -/
noncomputable def mnozina (N : ℝ) : ℝ := N / NA

/-- En sam atom elementa. -/
def atom (e : El) : Snov := fun x => if x = e then 1 else 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Kisik O₂. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Natrijev klorid NaCl. -/
def NaCl : Snov | .Na => 1 | .Cl => 1 | _ => 0
/-- Glukoza C₆H₁₂O₆. -/
def glukoza : Snov | .C => 6 | .H => 12 | .O => 6 | _ => 0
/-- Saharoza C₁₂H₂₂O₁₁. -/
def saharoza : Snov | .C => 12 | .H => 22 | .O => 11 | _ => 0

/-- Avogadrova konstanta je pozitivna.
pomozno -/
theorem NA_poz : 0 < NA := by norm_num [NA]

/-- Molska masa enega atoma je relativna atomska masa.
pomozno -/
theorem mAtom (e : El) : M (atom e) = Ar e := by cases e <;> norm_num [M, vsi, Ar, atom]

/-- Molska masa vode.
pomozno -/
theorem mH2O : M H2O = 18 := by norm_num [M, vsi, Ar, H2O]

/-- Molska masa kisika.
pomozno -/
theorem mO2 : M O2 = 32 := by norm_num [M, vsi, Ar, O2]

/-- Molska masa ogljikovega dioksida.
pomozno -/
theorem mCO2 : M CO2 = 44 := by norm_num [M, vsi, Ar, CO2]

/-- Molska masa natrijevega klorida.
pomozno -/
theorem mNaCl : M NaCl = 58.5 := by norm_num [M, vsi, Ar, NaCl]

/-- Molska masa glukoze.
pomozno -/
theorem mGlukoza : M glukoza = 180 := by norm_num [M, vsi, Ar, glukoza]

/-- Masa delca je molska masa krat u.
pomozno -/
theorem delec_u (f : Snov) : delec f = M f * u := by
  simp only [delec, M, vsi, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  ring

/-- Masa N_A delcev (enega mola) v gramih je številsko molska masa.
pomozno -/
theorem mol_masa (f : Snov) : NA * delec f = M f := by
  have := NA_poz.ne'
  rw [delec_u, u]
  field_simp

/-- Vzorec z N delci ima maso m natanko tedaj, ko je njegova množina m/M.
pomozno -/
theorem vzorec (f : Snov) (hf : M f ≠ 0) (N m : ℝ) : N * delec f = m ↔ mnozina N = m / M f := by
  have := NA_poz.ne'
  rw [delec_u, u, mnozina, div_eq_div_iff this hf]
  constructor <;> intro h
  · rw [← h]; field_simp
  · field_simp
    linarith

/-- Množina n pomeni n · N_A delcev.
pomozno -/
theorem delci (N n : ℝ) : mnozina N = n ↔ N = n * NA := div_eq_iff NA_poz.ne'

/-! ## Razlaga -/

/-- Razlaga 1: število atomov v 12 g ogljika je na tri mesta natančno 6,02 · 10²³.
trditev: KEM-OS-9/mnozina-snovi#atomi-v-ogljiku
besedilo: »$$N = \frac{12\,\mathrm{g}}{1{,}993 \cdot 10^{-23}\,\mathrm{g}} \approx 6{,}02 \cdot 10^{23}$$« -/
theorem atomi_v_ogljiku : |12 / (1.993 * 10 ^ (-23 : ℤ)) - 6.02 * 10 ^ 23| < (0.005 * 10 ^ 23 : ℝ) := by
  rw [abs_lt]; constructor <;> norm_num

/-- Razlaga 1: 6,02 · 10²³ je 602 000 milijard milijard.
trditev: KEM-OS-9/mnozina-snovi#milijarde
besedilo: »To je $602\,000$ milijard milijard atomov.« -/
theorem milijarde : NA = 602000 * 10 ^ 9 * 10 ^ 9 := by norm_num [NA]

/-- Razlaga 2: 16 g kisika in 12 g ogljika imata enako število atomov; atom in vzorec kisika sta 16/12-krat težja.
trditev: KEM-OS-9/mnozina-snovi#kisik-in-ogljik
besedilo: »Atom kisika je torej $\tfrac{16}{12}$-krat težji od atoma ogljika. Če vzamemo $16\,\mathrm{g}$ kisika, je tudi vzorec $\tfrac{16}{12}$-krat težji. Zato je v $16\,\mathrm{g}$ kisika natanko toliko atomov kot v $12\,\mathrm{g}$ ogljika.« -/
theorem kisik_in_ogljik (N₁ N₂ : ℝ) (h₁ : N₁ * delec (atom .O) = 16) (h₂ : N₂ * delec (atom .C) = 12) :
    delec (atom .O) = 16 / 12 * delec (atom .C) ∧ (16 : ℝ) = 16 / 12 * 12 ∧ N₁ = N₂ := by
  rw [vzorec _ (by norm_num [mAtom, Ar]), mAtom, delci] at h₁ h₂
  refine ⟨?_, by norm_num, ?_⟩
  · rw [delec_u, delec_u, mAtom, mAtom]; simp only [Ar]; ring
  · rw [h₁, h₂]; norm_num [Ar]

example := kisik_in_ogljik NA NA (by rw [mol_masa, mAtom, Ar]) (by rw [mol_masa, mAtom, Ar])

/-- Razlaga 2, premisli: enako atomov kot v 12 g ogljika je natanko v 32 g žvepla; razmerje mas atomov je 32/12.
trditev: KEM-OS-9/mnozina-snovi#zveplo
besedilo: »$32\,\mathrm{g}$. Atom žvepla je $\tfrac{32}{12}$-krat težji od atoma ogljika, zato mora biti v tem razmerju težji tudi vzorec.« -/
theorem zveplo (N m : ℝ) (h : N * delec (atom .C) = 12) :
    (N * delec (atom .S) = m ↔ m = 32) ∧ delec (atom .S) = 32 / 12 * delec (atom .C) ∧ m / 12 = 32 / 12 * (m / 32) := by
  rw [vzorec _ (by norm_num [mAtom, Ar]), mAtom, delci] at h
  have hN : N = NA := by rw [h]; norm_num [Ar]
  refine ⟨?_, ?_, by ring⟩
  · rw [hN, mol_masa, mAtom, Ar, eq_comm]
  · rw [delec_u, delec_u, mAtom, mAtom]; simp only [Ar]; ring

example := zveplo NA 32 (by rw [mol_masa, mAtom, Ar])

/-- Razlaga 3: vzorec elementa z maso A_r gramov ima natanko 6,02 · 10²³ atomov, za vsak element.
trditev: KEM-OS-9/mnozina-snovi#mol-elementa
besedilo: »Če od katerega koli elementa odtehtaš toliko gramov, kolikor kaže njegova relativna atomska masa, dobiš vedno $6{,}02 \cdot 10^{23}$ atomov.« -/
theorem mol_elementa (e : El) (N : ℝ) : N * delec (atom e) = Ar e ↔ N = 6.02 * 10 ^ 23 := by
  have h : Ar e ≠ 0 := by cases e <;> norm_num [Ar]
  rw [vzorec _ (by rwa [mAtom]), mAtom, div_self h, delci, one_mul, NA]

/-- Razlaga 3: 1 mol pomeni 6,02 · 10²³ delcev, naj bodo delci atomi ali molekule (število molekul H₂O, atomov v njih pa je trikrat toliko).
trditev: KEM-OS-9/mnozina-snovi#mol-delcev
besedilo: »$1\,\mathrm{mol}$ atomov vsebuje $6{,}02 \cdot 10^{23}$ atomov, $1\,\mathrm{mol}$ molekul pa $6{,}02 \cdot 10^{23}$ molekul.« -/
theorem mol_delcev (atomi molekule : ℝ) : (mnozina atomi = 1 ↔ atomi = 6.02 * 10 ^ 23) ∧
    (mnozina molekule = 1 ↔ molekule = 6.02 * 10 ^ 23) := by
  rw [delci, delci, one_mul, NA]; exact ⟨Iff.rfl, Iff.rfl⟩

/-- Razlaga 4: masa enega mola (N_A delcev) je pri elementu številsko enaka A_r, pri spojini vsoti indeks · A_r.
trditev: KEM-OS-9/mnozina-snovi#molska-masa
besedilo: »Pri elementih je njena številska vrednost enaka relativni atomski masi iz periodnega sistema. Pri spojinah je enaka relativni molekulski masi: seštejemo molske mase vseh atomov v formuli in upoštevamo indekse.« -/
theorem molska_masa : (∀ e, NA * delec (atom e) = Ar e) ∧
    ∀ f : Snov, NA * delec f = (vsi.map fun e => (f e : ℝ) * Ar e).sum :=
  ⟨fun e => by rw [mol_masa, mAtom], mol_masa⟩

/-- Razlaga 4: molska masa vode.
trditev: KEM-OS-9/mnozina-snovi#voda
besedilo: »$$M(\mathrm{H_2O}) = 2 \cdot 1 + 16 = 18\,\mathrm{g/mol}$$« -/
theorem voda : NA * delec H2O = 2 * 1 + 16 ∧ (2 * 1 + 16 : ℝ) = 18 := by
  rw [mol_masa, mH2O]; norm_num

/-- Tabela: masa 1 mol CO₂.
trditev: KEM-OS-9/mnozina-snovi#tabela-co2
besedilo: »| ogljikov dioksid | $\mathrm{CO_2}$ | $44\,\mathrm{g}$ |« -/
theorem tabela_co2 : NA * delec CO2 = 44 := by rw [mol_masa, mCO2]

/-- Tabela: masa 1 mol NaCl.
trditev: KEM-OS-9/mnozina-snovi#tabela-nacl
besedilo: »| natrijev klorid | $\mathrm{NaCl}$ | $58{,}5\,\mathrm{g}$ |« -/
theorem tabela_nacl : NA * delec NaCl = 58.5 := by rw [mol_masa, mNaCl]

/-- Razlaga 4: mol saharoze tehta 342 g, 19-krat toliko kot mol vode.
trditev: KEM-OS-9/mnozina-snovi#saharoza
besedilo: »mol saharoze pa tehta skoraj dvajsetkrat več (približno $342\,\mathrm{g}$)« -/
theorem saharoza_mol : NA * delec saharoza = 342 ∧ NA * delec saharoza = 19 * (NA * delec H2O) := by
  have h : M saharoza = 342 := by norm_num [M, vsi, Ar, saharoza]
  rw [mol_masa, mol_masa, h, mH2O]; norm_num

/-- Razlaga 5: 24 g ogljika je natanko 2 mol.
trditev: KEM-OS-9/mnozina-snovi#ogljik-24
besedilo: »En mol ogljika tehta $12\,\mathrm{g}$, $24\,\mathrm{g}$ je dvakrat toliko, torej $2\,\mathrm{mol}$« -/
theorem ogljik_24 (N : ℝ) : NA * delec (atom .C) = 12 ∧ (24 : ℝ) = 2 * 12 ∧
    (N * delec (atom .C) = 24 ↔ mnozina N = 2) := by
  refine ⟨by rw [mol_masa, mAtom, Ar], by norm_num, ?_⟩
  rw [vzorec _ (by norm_num [mAtom, Ar]), mAtom, Ar]; norm_num

/-- Razlaga 5: množina je masa vzorca, deljena z maso enega mola, za delce s poljubno maso μ ≠ 0.
trditev: KEM-OS-9/mnozina-snovi#mnozina-iz-mase
besedilo: »$$n = \frac{m}{M}$$« -/
theorem mnozina_iz_mase (N μ : ℝ) (hμ : μ ≠ 0) : mnozina N = N * μ / (NA * μ) := by
  rw [mnozina, mul_div_mul_right _ _ hμ]

example := mnozina_iz_mase NA 18 (by norm_num)

/-- Enota kot dvojica eksponentov (g, mol). -/
abbrev Enota := ℤ × ℤ
/-- gram -/
def gram : Enota := (1, 0)
/-- mol -/
def mol : Enota := (0, 1)

/-- Razlaga 5: g : (g/mol) = g · (mol/g) = mol.
trditev: KEM-OS-9/mnozina-snovi#enote
besedilo: »Enote se izidejo: deliti z $\mathrm{g/mol}$ pomeni množiti z $\mathrm{mol/g}$, zato $\mathrm{g} : \mathrm{g/mol} = \mathrm{mol}$« -/
theorem enote : gram - (gram - mol) = gram + (mol - gram) ∧ gram - (gram - mol) = mol := by decide

/-- Razlaga 5: iz n = m/M sledita m = n · M in M = m/n.
trditev: KEM-OS-9/mnozina-snovi#obrnjeni
besedilo: »$$m = n \cdot M \qquad M = \frac{m}{n}$$« -/
theorem obrnjeni (n m M : ℝ) (hn : n ≠ 0) (hM : M ≠ 0) (h : n = m / M) : m = n * M ∧ M = m / n := by
  have : m = n * M := by rw [h, div_mul_cancel₀ _ hM]
  exact ⟨this, by rw [this, mul_div_cancel_left₀ _ hn]⟩

example := obrnjeni 2 24 12 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5, premisli: mol vode ima 3 mol atomov, mol kisika 2 mol, čeprav je mol kisika težji; atom kisika je težji od atoma vodika.
trditev: KEM-OS-9/mnozina-snovi#vec-atomov
besedilo: »V molu vode. Molekul je v obeh enako, a vsaka molekula vode ima $3$ atome, molekula kisika pa $2$. V molu vode so torej $3\,\mathrm{mol}$ atomov, v molu kisika $2\,\mathrm{mol}$. Večja masa ne pomeni več delcev, ker so atomi kisika težji od atomov vodika.« -/
theorem vec_atomov (N₁ N₂ : ℝ) (h₁ : mnozina N₁ = 1) (h₂ : mnozina N₂ = 1) :
    N₁ = N₂ ∧ atomov H2O = 3 ∧ atomov O2 = 2 ∧ mnozina (N₁ * atomov H2O) = 3 ∧ mnozina (N₂ * atomov O2) = 2 ∧
      N₁ * delec H2O < N₂ * delec O2 ∧ delec (atom .H) < delec (atom .O) := by
  rw [delci, one_mul] at h₁ h₂
  have h0 := NA_poz
  have a : atomov H2O = 3 := rfl
  have b : atomov O2 = 2 := rfl
  subst h₁ h₂
  refine ⟨rfl, a, b, ?_, ?_, ?_, ?_⟩
  · rw [a, delci]; push_cast; ring
  · rw [b, delci]; push_cast; ring
  · rw [mol_masa, mol_masa, mH2O, mO2]; norm_num
  · rw [delec_u, delec_u, mAtom, mAtom]
    have : 0 < u := by unfold u; positivity
    simp only [Ar]; linarith

example := vec_atomov NA NA (div_self NA_poz.ne') (div_self NA_poz.ne')

/-- Razlaga 6: število delcev iz množine.
trditev: KEM-OS-9/mnozina-snovi#stevilo-delcev
besedilo: »Če poznaš množino, je število delcev $N = n \cdot N_A$« -/
theorem stevilo_delcev (N n : ℝ) (h : mnozina N = n) : N = n * NA := (delci N n).1 h

example := stevilo_delcev NA 1 (div_self NA_poz.ne')

/-! ## Rešeni primeri -/

/-- Primer 1: masa mola CO₂ je vsota molskih mas atomov z indeksi.
trditev: KEM-OS-9/mnozina-snovi#p1-pravilo
besedilo: »Molska masa spojine je vsota molskih mas vseh atomov v formuli (z upoštevanjem indeksov): $M(\mathrm{CO_2}) = M(\mathrm{C}) + 2 \cdot M(\mathrm{O})$« -/
theorem p1_pravilo : M CO2 = M (atom .C) + 2 * M (atom .O) := by
  rw [mCO2, mAtom, mAtom]; norm_num [Ar]

/-- Primer 1, korak 1: v molekuli CO₂ sta 1 atom ogljika in 2 atoma kisika, skupaj 3.
trditev: KEM-OS-9/mnozina-snovi#p1-atomi
besedilo: »Formula pove, da je v eni molekuli $1$ atom ogljika in $2$ atoma kisika.« -/
theorem p1_atomi : CO2 .C = 1 ∧ CO2 .O = 2 ∧ atomov CO2 = 1 + 2 := ⟨rfl, rfl, rfl⟩

/-- Primer 1, korak 2.
trditev: KEM-OS-9/mnozina-snovi#p1-vsota
besedilo: »Seštejemo molske mase atomov, pri čemer upoštevamo indekse: $M(\mathrm{CO_2}) = 12 + 2 \cdot 16$.« -/
theorem p1_vsota : NA * delec CO2 = 12 + 2 * 16 := by rw [mol_masa, mCO2]; norm_num

/-- Primer 1, korak 3.
trditev: KEM-OS-9/mnozina-snovi#p1-izracun
besedilo: »Izračunamo: $12 + 32 = 44$.« -/
theorem p1_izracun : (12 + 2 * 16 : ℝ) = 12 + 32 ∧ (12 + 32 : ℝ) = 44 := by norm_num

/-- Primer 1, odgovor.
trditev: KEM-OS-9/mnozina-snovi#p1-odgovor
besedilo: »Odgovor: $M(\mathrm{CO_2}) = 44\,\mathrm{g/mol}$.« -/
theorem p1_odgovor : M CO2 = 44 := mCO2

/-- Primer 2, korak 2.
trditev: KEM-OS-9/mnozina-snovi#p2-molska
besedilo: »Vodik štejemo dvakrat, ker ima indeks $2$: $M(\mathrm{H_2O}) = 2 \cdot 1 + 16 = 18\,\mathrm{g/mol}$.« -/
theorem p2_molska : H2O .H = 2 ∧ M H2O = 2 * 1 + 16 ∧ (2 * 1 + 16 : ℝ) = 18 := by
  refine ⟨rfl, ?_, ?_⟩ <;> norm_num [mH2O]

/-- Primer 2, korak 3: vzorec vode z maso 540 g ima množino 540/18 = 30.
trditev: KEM-OS-9/mnozina-snovi#p2-mnozina
besedilo: »$$n = \frac{540\,\mathrm{g}}{18\,\mathrm{g/mol}} = 30\,\mathrm{mol}$$« -/
theorem p2_mnozina (N : ℝ) (h : N * delec H2O = 540) : mnozina N = 540 / 18 ∧ (540 / 18 : ℝ) = 30 := by
  rw [vzorec _ (by norm_num [mH2O]), mH2O] at h
  exact ⟨h, by norm_num⟩

example := p2_mnozina (30 * NA) (by rw [mul_assoc, mol_masa, mH2O]; norm_num)

/-- Primer 2, korak 4: preizkus z maso 30 mol vode.
trditev: KEM-OS-9/mnozina-snovi#p2-preizkus
besedilo: »Smiselnost: en mol vode tehta $18\,\mathrm{g}$, in $30 \cdot 18 = 540$. ✓« -/
theorem p2_preizkus : NA * delec H2O = 18 ∧ 30 * NA * delec H2O = 30 * 18 ∧ (30 * 18 : ℝ) = 540 := by
  rw [mul_assoc, mol_masa, mH2O]; norm_num

/-- Primer 2, odgovor: 540 g vode je natanko 30 mol.
trditev: KEM-OS-9/mnozina-snovi#p2-odgovor
besedilo: »Odgovor: v bidonu je $30\,\mathrm{mol}$ vode.« -/
theorem p2_odgovor (N : ℝ) : N * delec H2O = 540 ↔ mnozina N = 30 := by
  rw [vzorec _ (by norm_num [mH2O]), mH2O]; norm_num

/-- Primer 3: obrazec za molsko maso glukoze in množina vzorca z maso m.
trditev: KEM-OS-9/mnozina-snovi#p3-pravilo
besedilo: »$M(\mathrm{C_6H_{12}O_6}) = 6 \cdot M(\mathrm{C}) + 12 \cdot M(\mathrm{H}) + 6 \cdot M(\mathrm{O})$ in $n = \dfrac{m}{M}$« -/
theorem p3_pravilo (N m : ℝ) (h : N * delec glukoza = m) :
    M glukoza = 6 * M (atom .C) + 12 * M (atom .H) + 6 * M (atom .O) ∧ mnozina N = m / M glukoza := by
  constructor
  · rw [mGlukoza]; simp only [mAtom, Ar]; norm_num
  · exact (vzorec _ (by norm_num [mGlukoza]) N m).1 h

example := p3_pravilo NA 180 (by rw [mol_masa, mGlukoza])

/-- Primer 3, korak 1: šest tablet po 3 g (masa je vsota šestih mas).
trditev: KEM-OS-9/mnozina-snovi#p3-masa
besedilo: »**Skupna masa.** V formulo gre masa vsega, kar je pojedel: $m = 6 \cdot 3\,\mathrm{g} = 18\,\mathrm{g}$.« -/
theorem p3_masa : (List.replicate 6 (3 : ℝ)).sum = 6 * 3 ∧ (6 * 3 : ℝ) = 18 := by
  constructor <;> norm_num [List.replicate]

/-- Primer 3, korak 2.
trditev: KEM-OS-9/mnozina-snovi#p3-molska
besedilo: »**Molska masa.** Upoštevamo vse tri indekse: $M = 6 \cdot 12 + 12 \cdot 1 + 6 \cdot 16 = 180\,\mathrm{g/mol}$.« -/
theorem p3_molska : M glukoza = 6 * 12 + 12 * 1 + 6 * 16 ∧ (6 * 12 + 12 * 1 + 6 * 16 : ℝ) = 180 := by
  norm_num [mGlukoza]

/-- Primer 3, korak 3: množina glukoze v šestih tabletah po 3 g.
trditev: KEM-OS-9/mnozina-snovi#p3-mnozina
besedilo: »$$n = \frac{18\,\mathrm{g}}{180\,\mathrm{g/mol}} = 0{,}1\,\mathrm{mol}$$« -/
theorem p3_mnozina (N : ℝ) (h : N * delec glukoza = 6 * 3) : mnozina N = 18 / 180 ∧ (18 / 180 : ℝ) = 0.1 := by
  rw [vzorec _ (by norm_num [mGlukoza]), mGlukoza] at h
  rw [h]; norm_num

example := p3_mnozina (0.1 * NA) (by rw [mul_assoc, mol_masa, mGlukoza]; norm_num)

/-- Primer 3, korak 4: pri vsaki snovi da desetina molske mase desetino mola.
trditev: KEM-OS-9/mnozina-snovi#p3-smiselnost
besedilo: »Smiselnost: masa je desetina molske mase, zato je množina desetina mola. ✓« -/
theorem p3_smiselnost : (18 : ℝ) = M glukoza / 10 ∧
    ∀ (f : Snov) (N : ℝ), M f ≠ 0 → N * delec f = M f / 10 → mnozina N = 1 / 10 := by
  refine ⟨by rw [mGlukoza]; norm_num, fun f N hf h => ?_⟩
  rw [vzorec f hf] at h
  rw [h]; field_simp

example := p3_smiselnost.2 H2O (NA / 10) (by norm_num [mH2O]) (by rw [div_mul_eq_mul_div, mol_masa])

/-- Primer 4, korak 1.
trditev: KEM-OS-9/mnozina-snovi#p4-molska
besedilo: »**Molska masa.** $M(\mathrm{NaCl}) = 23 + 35{,}5 = 58{,}5\,\mathrm{g/mol}$.« -/
theorem p4_molska : M NaCl = 23 + 35.5 ∧ (23 + 35.5 : ℝ) = 58.5 := by norm_num [mNaCl]

/-- Primer 4: 0,20 mol NaCl tehta 11,7 g, petino mase mola.
trditev: KEM-OS-9/mnozina-snovi#p4-masa
besedilo: »$m = 11{,}7\,\mathrm{g}$. Preverba: $0{,}20\,\mathrm{mol}$ je petina mola, petina od $58{,}5\,\mathrm{g}$ pa je $11{,}7\,\mathrm{g}$.« -/
theorem p4_masa (N m : ℝ) (h : mnozina N = 0.20) :
    (N * delec NaCl = m ↔ m = 11.7) ∧ (0.20 : ℝ) = 1 / 5 ∧ (1 / 5 * 58.5 : ℝ) = 11.7 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [delci] at h
  rw [h, mul_assoc, mol_masa, mNaCl, eq_comm]; norm_num

example := p4_masa (0.20 * NA) 11.7 (mul_div_cancel_right₀ _ NA_poz.ne')

/-! ## Pogoste napake in povzetek -/

/-- Napaka 1: brez indeksa dobimo 17, kar ni molska masa vode.
trditev: KEM-OS-9/mnozina-snovi#n-indeksi
besedilo: »**Pozabljeni indeksi.** Učenec pri $\mathrm{H_2O}$ sešteje $1 + 16 = 17$, ker vidi en H. Indeks $2$ pomeni dva atoma vodika v vsaki molekuli. Pravilno: $2 \cdot 1 + 16 = 18\,\mathrm{g/mol}$.« -/
theorem n_indeksi : (1 + 16 : ℝ) = 17 ∧ M H2O ≠ 17 ∧ H2O .H = 2 ∧ M H2O = 2 * 1 + 16 ∧ (2 * 1 + 16 : ℝ) = 18 := by
  refine ⟨by norm_num, ?_, rfl, ?_, by norm_num⟩ <;> norm_num [mH2O]

/-- Napaka 2: M/m in m · M nimata enote mol, m/M jo ima.
trditev: KEM-OS-9/mnozina-snovi#n-obrnjena
besedilo: »Takrat se enote ne izidejo: $\mathrm{g/mol} : \mathrm{g}$ ni $\mathrm{mol}$. Popravek: preveri enote, $\mathrm{g} : \mathrm{g/mol} = \mathrm{mol}$.« -/
theorem n_obrnjena : (gram - mol) - gram ≠ mol ∧ gram + (gram - mol) ≠ mol ∧ gram - (gram - mol) = mol := by decide

/-- Napaka 4: mola vode in NaCl imata enako delcev in različni masi.
trditev: KEM-OS-9/mnozina-snovi#n-mol-masa
besedilo: »En mol vsebuje vedno enako število delcev, masa pa je odvisna od tega, kako težki so delci: $1\,\mathrm{mol}$ vode tehta $18\,\mathrm{g}$, $1\,\mathrm{mol}$ $\mathrm{NaCl}$ pa $58{,}5\,\mathrm{g}$.« -/
theorem n_mol_masa (N₁ N₂ : ℝ) (h₁ : mnozina N₁ = 1) (h₂ : mnozina N₂ = 1) :
    N₁ = N₂ ∧ N₁ * delec H2O = 18 ∧ N₂ * delec NaCl = 58.5 := by
  rw [delci, one_mul] at h₁ h₂
  rw [h₁, h₂, mol_masa, mol_masa, mH2O, mNaCl]; exact ⟨rfl, rfl, rfl⟩

example := n_mol_masa NA NA (div_self NA_poz.ne') (div_self NA_poz.ne')

/-- Povzetek: tri oblike iste enačbe so enakovredne.
trditev: KEM-OS-9/mnozina-snovi#povzetek-oblike
besedilo: »$n = \dfrac{m}{M}$, $m = n \cdot M$, $M = \dfrac{m}{n}$.« -/
theorem povzetek_oblike (n m M : ℝ) (hn : n ≠ 0) (hM : M ≠ 0) : (n = m / M ↔ m = n * M) ∧ (m = n * M ↔ M = m / n) := by
  rw [eq_div_iff hM, eq_div_iff hn, mul_comm M n]
  exact ⟨eq_comm, eq_comm⟩

example := povzetek_oblike 2 24 12 (by norm_num) (by norm_num)

/-- Povzetek: število delcev z vrednostjo Avogadrove konstante.
trditev: KEM-OS-9/mnozina-snovi#povzetek-delci
besedilo: »Število delcev: $N = n \cdot N_A$, kjer je $N_A = 6{,}02 \cdot 10^{23}\,\mathrm{mol^{-1}}$.« -/
theorem povzetek_delci (N n : ℝ) : mnozina N = n ↔ N = n * (6.02 * 10 ^ 23) := delci N n

/-! ## Z analogijo in bolj natančno -/

/-- Analogija: 4 cm v merilu 1 : 25 000 je 1 km (1 km = 1000 · 100 cm).
trditev: KEM-OS-9/mnozina-snovi#zemljevid
besedilo: »Merilo $1 : 25\,000$ pove, da je $4\,\mathrm{cm}$ na karti $1\,\mathrm{km}$ v naravi.« -/
theorem zemljevid (d : ℝ) (h : 4 / d = 1 / 25000) : d = 1 * (1000 * 100) := by
  have : d ≠ 0 := by rintro rfl; norm_num at h
  rw [div_eq_div_iff this (by norm_num)] at h
  linarith

example := zemljevid 100000 (by norm_num)

/-- Bolj natančno: iz definicije M = m/n sledi n = m/M (za neprazen vzorec z maso).
trditev: KEM-OS-9/mnozina-snovi#iz-definicije
besedilo: »Iz tega neposredno sledi $n = \dfrac{m}{M}$.« -/
theorem iz_definicije (n m M : ℝ) (_hn : n ≠ 0) (hm : m ≠ 0) (h : M = m / n) : n = m / M := by
  rw [h, div_div_cancel₀ hm]

example := iz_definicije 2 24 12 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: če ima 6,02 · 10²³ atomov ogljika-12 maso 12 g, ima mol atomov, ki so k-krat težji od dvanajstine atoma ogljika-12, maso k g.
trditev: KEM-OS-9/mnozina-snovi#k-krat
besedilo: »Mol je izbran tako, da ima $6{,}02 \cdot 10^{23}$ atomov ogljika-12 maso $12\,\mathrm{g}$. Zato ima vsak element, katerega atom je $k$-krat težji od te dvanajstine, molsko maso $k\,\mathrm{g/mol}$.« -/
theorem k_krat (c μ k : ℝ) (hc : NA * c = 12) (hμ : μ = k * (c / 12)) : NA * μ = k := by
  rw [hμ, show NA * (k * (c / 12)) = k * (NA * c) / 12 by ring, hc]; ring

example := k_krat (12 / NA) (16 * (12 / NA / 12)) 16 (mul_div_cancel₀ _ NA_poz.ne') rfl

/-- Bolj natančno: povprečje mas klorovih izotopov z deležema tri četrtine in ena četrtina.
trditev: KEM-OS-9/mnozina-snovi#klor
besedilo: »Klor je mešanica atomov z masnim številom $35$ (približno tri četrtine) in $37$ (približno četrtina), zato je $M(\mathrm{Cl}) = 35{,}5\,\mathrm{g/mol}$ in ne celo število.« -/
theorem klor : (3 / 4 * 35 + 1 / 4 * 37 : ℝ) = 35.5 ∧ Ar .Cl = 35.5 ∧ ¬ ∃ k : ℤ, (k : ℝ) = 35.5 := by
  refine ⟨by norm_num, rfl, ?_⟩
  rintro ⟨k, hk⟩
  have h : ((2 * k : ℤ) : ℝ) = ((71 : ℤ) : ℝ) := by push_cast; linarith
  have := Int.cast_injective h
  omega

/-- Bolj natančno: mol molekul vode vsebuje 2 mol atomov vodika in 1 mol atomov kisika; njuni masi se seštejeta v maso mola.
trditev: KEM-OS-9/mnozina-snovi#mol-vode
besedilo: »$1\,\mathrm{mol}$ molekul $\mathrm{H_2O}$ vsebuje $2\,\mathrm{mol}$ atomov vodika in $1\,\mathrm{mol}$ atomov kisika, zato je $M = 2 \cdot 1 + 16 = 18\,\mathrm{g/mol}$.« -/
theorem mol_vode (N : ℝ) (h : mnozina N = 1) :
    mnozina (N * H2O .H) = 2 ∧ mnozina (N * H2O .O) = 1 ∧
      N * delec H2O = N * H2O .H * delec (atom .H) + N * H2O .O * delec (atom .O) ∧
      N * delec H2O = 2 * 1 + 16 ∧ (2 * 1 + 16 : ℝ) = 18 := by
  rw [delci, one_mul] at h
  subst h
  have a : (H2O .H : ℝ) = 2 := by norm_num [H2O]
  have b : (H2O .O : ℝ) = 1 := by norm_num [H2O]
  refine ⟨by rw [delci, a, mul_comm], by rw [delci, b, mul_comm], ?_, ?_, by norm_num⟩
  · rw [a, b, mul_right_comm, mul_right_comm NA 1, mol_masa, mol_masa, mol_masa, mH2O, mAtom, mAtom]; norm_num [Ar]
  · rw [mol_masa, mH2O]; norm_num

example := mol_vode NA (div_self NA_poz.ne')

/-! ## Preveri se -/

/-- Preveri se 1: 12 g ogljika je 1 mol atomov.
trditev: KEM-OS-9/mnozina-snovi#k1-ogljik
besedilo: »Masa je enaka molski masi ogljika, zato je to natanko $1\,\mathrm{mol}$ atomov.« -/
theorem k1_ogljik (N : ℝ) (h : N * delec (atom .C) = 12) : M (atom .C) = 12 ∧ mnozina N = 1 := by
  rw [vzorec _ (by norm_num [mAtom, Ar]), mAtom, Ar] at h
  exact ⟨by rw [mAtom, Ar], by rw [h]; norm_num⟩

example := k1_ogljik NA (by rw [mol_masa, mAtom, Ar])

/-- Preveri se 1: z napačno molsko maso 17 vzorec 18 g ne bi bil 1 mol, s pravo 18 je.
trditev: KEM-OS-9/mnozina-snovi#k1-voda
besedilo: »Kdor pozabi indeks, dobi $M = 17$ in misli, da to ni mol. Pravilno je $M = 18\,\mathrm{g/mol}$, torej $1\,\mathrm{mol}$.« -/
theorem k1_voda (N : ℝ) (h : N * delec H2O = 18) : (1 + 16 : ℝ) = 17 ∧ (18 / 17 : ℝ) ≠ 1 ∧ M H2O = 18 ∧ mnozina N = 1 := by
  rw [vzorec _ (by norm_num [mH2O]), mH2O] at h
  refine ⟨by norm_num, by norm_num, mH2O, by rw [h]; norm_num⟩

example := k1_voda NA (by rw [mol_masa, mH2O])

/-- Preveri se 1: 23 g natrija je 1 mol atomov.
trditev: KEM-OS-9/mnozina-snovi#k1-natrij
besedilo: »Masa je enaka molski masi natrija, zato je to $1\,\mathrm{mol}$ atomov.« -/
theorem k1_natrij (N : ℝ) (h : N * delec (atom .Na) = 23) : M (atom .Na) = 23 ∧ mnozina N = 1 := by
  rw [vzorec _ (by norm_num [mAtom, Ar]), mAtom, Ar] at h
  exact ⟨by rw [mAtom, Ar], by rw [h]; norm_num⟩

example := k1_natrij NA (by rw [mol_masa, mAtom, Ar])

/-- Preveri se 1: 16 g kisika je 0,5 mol molekul in 1 mol atomov.
trditev: KEM-OS-9/mnozina-snovi#k1-kisik
besedilo: »Kisik je zgrajen iz molekul $\mathrm{O_2}$ z dvema atomoma, zato je $M(\mathrm{O_2}) = 32\,\mathrm{g/mol}$ in $16\,\mathrm{g}$ je le $0{,}5\,\mathrm{mol}$ molekul. Atomov kisika je v tem vzorcu sicer $1\,\mathrm{mol}$, zato vedno povej, katere delce šteješ.« -/
theorem k1_kisik (N : ℝ) (h : N * delec O2 = 16) :
    atomov O2 = 2 ∧ M O2 = 32 ∧ mnozina N = 0.5 ∧ mnozina (N * O2 .O) = 1 := by
  rw [vzorec _ (by norm_num [mO2]), mO2] at h
  have b : (O2 .O : ℝ) = 2 := by norm_num [O2]
  refine ⟨rfl, mO2, by rw [h]; norm_num, ?_⟩
  rw [b, mnozina, mul_div_right_comm, ← mnozina, h]; norm_num

example := k1_kisik (0.5 * NA) (by rw [mul_assoc, mol_masa, mO2]; norm_num)

/-- Preveri se 2: obrnjena enačba da 2, kar ni prava množina 0,5; enota ni mol.
trditev: KEM-OS-9/mnozina-snovi#k2-obrnjena
besedilo: »To je $\dfrac{M}{m}$, obrnjena enačba. Enote: $\mathrm{g/mol} : \mathrm{g}$ ni $\mathrm{mol}$.« -/
theorem k2_obrnjena : M CO2 / 22 = 2 ∧ M CO2 / 22 ≠ 22 / M CO2 ∧ (gram - mol) - gram ≠ mol := by
  rw [mCO2]; exact ⟨by norm_num, by norm_num, by decide⟩

/-- Preveri se 2: zmnožek da 968, prava množina pa je količnik.
trditev: KEM-OS-9/mnozina-snovi#k2-zmnozek
besedilo: »To je $m \cdot M$. Množino dobiš z deljenjem mase z molsko maso.« -/
theorem k2_zmnozek (N : ℝ) (h : N * delec CO2 = 22) : 22 * M CO2 = 968 ∧ mnozina N = 22 / M CO2 ∧ mnozina N ≠ 968 := by
  rw [vzorec _ (by norm_num [mCO2])] at h
  rw [h, mCO2]; norm_num

example := k2_zmnozek (0.5 * NA) (by rw [mul_assoc, mol_masa, mCO2]; norm_num)

/-- Preveri se 2: 22 g CO₂ je 0,5 mol.
trditev: KEM-OS-9/mnozina-snovi#k2-prav
besedilo: »$n = \dfrac{m}{M} = \dfrac{22\,\mathrm{g}}{44\,\mathrm{g/mol}} = 0{,}5\,\mathrm{mol}$.« -/
theorem k2_prav (N : ℝ) (h : N * delec CO2 = 22) :
    mnozina N = 22 / M CO2 ∧ 22 / M CO2 = 22 / 44 ∧ (22 / 44 : ℝ) = 0.5 := by
  rw [vzorec _ (by norm_num [mCO2])] at h
  rw [h, mCO2]; norm_num

example := k2_prav (0.5 * NA) (by rw [mul_assoc, mol_masa, mCO2]; norm_num)

/-- Preveri se 3: pri enakem številu delcev je razmerje mas vzorcev razmerje mas delcev; mol NaCl 58,5 g, mol vode 18 g.
trditev: KEM-OS-9/mnozina-snovi#k3-masa
besedilo: »Število delcev je enako, zato o masi mola odloča masa enega delca: $58{,}5\,\mathrm{g/mol}$ proti $18\,\mathrm{g/mol}$.« -/
theorem k3_masa : (∀ N μ₁ μ₂ : ℝ, 0 < N → (N * μ₁ < N * μ₂ ↔ μ₁ < μ₂)) ∧ NA * delec NaCl = 58.5 ∧ NA * delec H2O = 18 ∧
    delec H2O < delec NaCl := by
  have a : NA * delec NaCl = 58.5 := by rw [mol_masa, mNaCl]
  have b : NA * delec H2O = 18 := by rw [mol_masa, mH2O]
  refine ⟨fun N _ _ h => mul_lt_mul_iff_right₀ h, a, b, ?_⟩
  rw [← mul_lt_mul_iff_right₀ NA_poz, a, b]; norm_num

example := k3_masa.1 NA 1 2 NA_poz

/-- Preveri se 4: količnik g : (g/mol) je mol.
trditev: KEM-OS-9/mnozina-snovi#k4-enote
besedilo: »Enačba $n = \dfrac{m}{M}$ je prava, enote se izidejo v $\mathrm{mol}$.« -/
theorem k4_enote (N μ : ℝ) (hμ : μ ≠ 0) : mnozina N = N * μ / (NA * μ) ∧ gram - (gram - mol) = mol :=
  ⟨mnozina_iz_mase N μ hμ, by decide⟩

example := k4_enote NA 18 (by norm_num)

/-- Preveri se 4: 36/17 je res približno 2,1, a 17 ni molska masa vode.
trditev: KEM-OS-9/mnozina-snovi#k4-deljenje
besedilo: »Deljenje je pravilno izvedeno; napačen je podatek, ki ga je prinesla iz 1. koraka.« -/
theorem k4_deljenje : |(36 / 17 : ℝ) - 2.1| < 0.05 ∧ (1 + 16 : ℝ) = 17 ∧ M H2O ≠ 17 := by
  refine ⟨?_, by norm_num, by norm_num [mH2O]⟩
  rw [abs_lt]; constructor <;> norm_num

/-- Preveri se 4: 36 g vode je 2 mol.
trditev: KEM-OS-9/mnozina-snovi#k4-rezultat
besedilo: »Pravi rezultat je $2\,\mathrm{mol}$, ker je $M(\mathrm{H_2O}) = 18\,\mathrm{g/mol}$.« -/
theorem k4_rezultat (N : ℝ) : M H2O = 18 ∧ (N * delec H2O = 36 ↔ mnozina N = 2) := by
  refine ⟨mH2O, ?_⟩
  rw [vzorec _ (by norm_num [mH2O]), mH2O]; norm_num

/-- Preveri se 4: pravilni račun v celoti.
trditev: KEM-OS-9/mnozina-snovi#k4-prav
besedilo: »Pozabila je indeks $2$ pri vodiku. Pravilno: $M = 2 \cdot 1 + 16 = 18\,\mathrm{g/mol}$ in $n = \dfrac{36}{18} = 2\,\mathrm{mol}$.« -/
theorem k4_prav (N : ℝ) (h : N * delec H2O = 36) :
    H2O .H = 2 ∧ M H2O = 2 * 1 + 16 ∧ (2 * 1 + 16 : ℝ) = 18 ∧ mnozina N = 36 / 18 ∧ (36 / 18 : ℝ) = 2 := by
  rw [vzorec _ (by norm_num [mH2O]), mH2O] at h
  refine ⟨rfl, by norm_num [mH2O], by norm_num, h, by norm_num⟩

example := k4_prav (2 * NA) (by rw [mul_assoc, mol_masa, mH2O]; norm_num)

/-- Preveri se 5: zmnožek 500 · 18 = 9000 ni množina, ta je količnik mase in molske mase.
trditev: KEM-OS-9/mnozina-snovi#k5-zmnozek
besedilo: »To je $m \cdot M$. Masa gre v števec, molska masa v imenovalec.« -/
theorem k5_zmnozek (N : ℝ) (h : N * delec H2O = 500) :
    500 * M H2O = 9000 ∧ mnozina N = 500 / M H2O ∧ mnozina N ≠ 9000 := by
  rw [vzorec _ (by norm_num [mH2O])] at h
  rw [h, mH2O]; norm_num

example := k5_zmnozek (500 / 18 * NA) (by rw [mul_assoc, mol_masa, mH2O]; norm_num)

/-- Preveri se 5: obrnjena enačba da 0,036.
trditev: KEM-OS-9/mnozina-snovi#k5-obrnjena
besedilo: »To je $\dfrac{M}{m}$, obrnjena enačba.« -/
theorem k5_obrnjena : M H2O / 500 = 0.036 ∧ M H2O / 500 ≠ 500 / M H2O := by rw [mH2O]; norm_num

/-- Preveri se 5: z napačno molsko maso 1 + 16 = 17 dobimo približno 29,4.
trditev: KEM-OS-9/mnozina-snovi#k5-brez-indeksa
besedilo: »To dobiš z $M = 17\,\mathrm{g/mol}$, ko pozabiš indeks pri vodiku.« -/
theorem k5_brez_indeksa : (1 + 16 : ℝ) = 17 ∧ |(500 / 17 : ℝ) - 29.4| < 0.05 ∧ (500 / 17 : ℝ) ≠ 500 / M H2O := by
  rw [mH2O, abs_lt]; norm_num

/-- Preveri se 5: 500 g vode je približno 27,8 mol.
trditev: KEM-OS-9/mnozina-snovi#k5-prav
besedilo: »$n = \dfrac{500\,\mathrm{g}}{18\,\mathrm{g/mol}} \approx 27{,}8\,\mathrm{mol}$.« -/
theorem k5_prav (N : ℝ) (h : N * delec H2O = 500) : mnozina N = 500 / 18 ∧ |mnozina N - 27.8| < 0.05 := by
  rw [vzorec _ (by norm_num [mH2O]), mH2O] at h
  rw [h, abs_lt]; norm_num

example := k5_prav (500 / 18 * NA) (by rw [mul_assoc, mol_masa, mH2O]; norm_num)

end Evklid.Lekcije.KEM_OS_9.MnozinaSnovi
