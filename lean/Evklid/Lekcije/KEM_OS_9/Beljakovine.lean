/-
vir: content/lessons/KEM-OS-9/beljakovine.md
sha256: e58da34e78dc3ed6e30c0681e6802737345c2ee363da23aebb2ec32d12635a86
Model: veriga je seznam členov (aminokislin); peptidne vezi so pari sosednjih členov seznama. Pri vsaki vezi odide ena molekula vode,
zato velja ohranitev mase: vsota molskih mas aminokislin je molska masa verige plus 18 g/mol na vez (`Nastane`). Molske mase so v g/mol,
mase v g, energija v kJ. Za formulo glicina in trojne verige so snovi preslikave elementov v število atomov; relativna atomska masa dušika
14 ni v lekciji (lekcija poda le M glicina), H 1, C 12, O 16 so iz drugih lekcij. Masni delež je w = m/m_s, energijska vrednost e = E/m.
Ni v Leanu: iz česa so klej, strune in žima, naloge beljakovin v telesu, 20 vrst aminokislin in devet esencialnih, oblika in denaturacija,
meja 50 aminokislin med peptidom in beljakovino, dokaz z biuretnim reagentom, vrednost 17 kJ/g (podatek), zgradba hemoglobina, štiri ravni zgradbe,
simulacija, besedila nalog.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.Beljakovine

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | N | O

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .N, .O]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
def Ar : El → ℕ
  | .H => 1
  | .C => 12
  | .N => 14
  | .O => 16

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
def M (f : Snov) : ℕ := (vsi.map fun e => Ar e * f e).sum

/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Glicin H₂N–CH₂–COOH. -/
def glicin : Snov | .C => 2 | .H => 5 | .N => 1 | .O => 2

/-- Skupine v racionalni formuli verige glicinov. -/
inductive Sk
  | H2N | CH2 | CO | NH | COOH
deriving DecidableEq

/-- Atomi v skupini. -/
def Sk.atomi : Sk → Snov
  | .H2N => fun | .N => 1 | .H => 2 | _ => 0
  | .CH2 => fun | .C => 1 | .H => 2 | _ => 0
  | .CO => fun | .C => 1 | .O => 1 | _ => 0
  | .NH => fun | .N => 1 | .H => 1 | _ => 0
  | .COOH => fun | .C => 1 | .O => 2 | .H => 1 | _ => 0

/-- Pari sosednjih členov verige. -/
def pari {α : Type*} (v : List α) : List (α × α) := v.zip v.tail

/-- Število peptidnih vezi: vsak par sosednjih členov ima eno vez. -/
def vezi {α : Type*} (v : List α) : ℕ := (pari v).length

/-- Racionalna formula verige treh glicinov. -/
def triglicin : List Sk := [.H2N, .CH2, .CO, .NH, .CH2, .CO, .NH, .CH2, .COOH]

/-- Iz členov z molskimi masami `m` nastane veriga z molsko maso `M`; pri vsaki vezi odide voda (18 g/mol). -/
def Nastane (m : List ℝ) (M : ℝ) : Prop := m.sum = M + vezi m * 18

/-- Seznam `n` glicinov (molske mase). -/
noncomputable def glicini (n : ℕ) : List ℝ := List.replicate n 75

/-- Vezi je za eno manj kot členov.
pomozno -/
theorem vezi_eq {α : Type*} (v : List α) : vezi v = v.length - 1 := by
  simp [vezi, pari, List.length_zip, List.length_tail]

/-- Molska masa verige n glicinov.
pomozno -/
theorem veriga (n : ℕ) (hn : 1 ≤ n) (M : ℝ) : Nastane (glicini n) M ↔ M = n * 75 - (n - 1) * 18 := by
  rw [Nastane, vezi_eq]
  simp only [glicini, List.sum_replicate, List.length_replicate, nsmul_eq_mul, Nat.cast_sub hn, Nat.cast_one]
  constructor <;> intro h <;> linarith

/-! ## Razlaga -/

/-- Razlaga: molska masa glicina iz formule.
trditev: KEM-OS-9/beljakovine#glicin-masa
besedilo: »$M = 75\,\text{g/mol}$« -/
theorem glicin_masa : M glicin = 75 := rfl

/-- Razlaga: trojna veriga iz racionalne formule in dve molekuli vode imajo skupaj natanko atome treh glicinov.
trditev: KEM-OS-9/beljakovine#trije-glicini
besedilo: »$$\mathrm{H_2N{-}CH_2{-}CO{-}NH{-}CH_2{-}CO{-}NH{-}CH_2{-}COOH}$$« -/
theorem trije_glicini : ∀ e, (triglicin.map fun s => s.atomi e).sum + 2 * H2O e = 3 * glicin e := by
  intro e; cases e <;> rfl

/-- Razlaga: v formuli sta dve skupini CO–NH, vezi med tremi členi sta dve.
trditev: KEM-OS-9/beljakovine#dve-vezi
besedilo: »med tremi glicini sta **dve** peptidni vezi $\mathrm{{-}CO{-}NH{-}}$. Zato sta odšli dve molekuli vode ($M = 18\,\text{g/mol}$). Molska masa verige:« -/
theorem dve_vezi : (pari triglicin).count (.CO, .NH) = 2 ∧ vezi (glicini 3) = 2 ∧ M H2O = 18 := by
  refine ⟨by decide, ?_, rfl⟩
  rw [vezi_eq, glicini, List.length_replicate]

/-- Razlaga: molska masa verige treh glicinov.
trditev: KEM-OS-9/beljakovine#masa-treh
besedilo: »$$M = 3 \cdot 75 - 2 \cdot 18 = 189$$« -/
theorem masa_treh (M : ℝ) : (Nastane (glicini 3) M ↔ M = 3 * 75 - 2 * 18) ∧ (3 * 75 - 2 * 18 : ℝ) = 189 := by
  rw [veriga 3 (by norm_num)]; norm_num

/-- Razlaga: 189 in ne 225, kar je vsota brez odšle vode.
trditev: KEM-OS-9/beljakovine#ne-225
besedilo: »Veriga ima torej $189\,\text{g/mol}$, ne $225\,\text{g/mol}$.« -/
theorem ne_225 (M : ℝ) (h : Nastane (glicini 3) M) : M = 189 ∧ M ≠ 225 ∧ (glicini 3).sum = 225 := by
  rw [veriga 3 (by norm_num)] at h
  refine ⟨by rw [h]; norm_num, by rw [h]; norm_num, by norm_num [glicini, List.replicate]⟩

example := ne_225 189 ((veriga 3 (by norm_num) _).2 (by norm_num))

/-- Razlaga: v verigi z n členi je vezi (in odšlih molekul vode) n − 1.
trditev: KEM-OS-9/beljakovine#posplositev
besedilo: »med dvema sosednjima je vedno ena vez. Pri $n$ aminokislinah je vezi in molekul vode za eno manj:« -/
theorem posplositev {α : Type*} (v : List α) (hv : v ≠ []) : vezi v + 1 = v.length := by
  have := List.length_pos_iff.2 hv
  rw [vezi_eq]; omega

example := posplositev [1, 2, 3] (by decide)

/-- Premisli: ena veriga iz 100 členov ima 99 vezi, dve po 50 skupaj 98.
trditev: KEM-OS-9/beljakovine#sto-clenov
besedilo: »Pri eni verigi $99$. Prva aminokislina se veže z drugo, druga s tretjo in tako naprej do zadnje. Vezi je vedno za eno manj kot členov, tako kot sta pri treh glicinih nastali dve vezi. Pri dveh verigah $49 + 49 = 98$: vsaka veriga ima svoj začetek in konec, med obema verigama pa ni vezi.« -/
theorem sto_clenov {α : Type*} (v a b : List α) (hv : v.length = 100) (ha : a.length = 50) (hb : b.length = 50) :
    vezi v = 99 ∧ vezi a + vezi b = 49 + 49 ∧ 49 + 49 = 98 ∧ (∀ w : List α, w ≠ [] → vezi w + 1 = w.length) := by
  rw [vezi_eq, vezi_eq, vezi_eq, hv, ha, hb]
  exact ⟨rfl, rfl, rfl, posplositev⟩

example := sto_clenov (List.range 100) (List.range 50) (List.range 50) (by simp) (by simp) (by simp)

/-- Hidroliza: ko se veriga pretrga na dveh delih, se izgubi natanko ena vez in masa delov je večja za maso ene vode.
trditev: KEM-OS-9/beljakovine#hidroliza
besedilo: »se peptidne vezi trgajo, ob vsaki se veže molekula vode« -/
theorem hidroliza (a b : List ℝ) (ha : a ≠ []) (hb : b ≠ []) (M A B : ℝ) (h : Nastane (a ++ b) M) (h₁ : Nastane a A)
    (h₂ : Nastane b B) : vezi (a ++ b) = vezi a + vezi b + 1 ∧ A + B = M + 18 := by
  have pa := posplositev a ha
  have pb := posplositev b hb
  have pc := posplositev (a ++ b) (by simp [ha])
  have e : vezi (a ++ b) = vezi a + vezi b + 1 := by rw [List.length_append] at pc; omega
  refine ⟨e, ?_⟩
  simp only [Nastane, List.sum_append, e] at h h₁ h₂
  push_cast at h
  linarith

example := hidroliza [75] [75] (by simp) (by simp) 132 75 75 (by norm_num [Nastane, vezi, pari])
  (by norm_num [Nastane, vezi, pari]) (by norm_num [Nastane, vezi, pari])

/-! ## Rešeni primeri -/

/-- Primer 1, pravilo: odšlih molekul vode je toliko kot vezi, vezi pa n − 1 (masa vode je 18 na vez).
trditev: KEM-OS-9/beljakovine#p1-pravilo
besedilo: »$N = n - 1$; pri vsaki vezi odide ena molekula vode.« -/
theorem p1_pravilo (m : List ℝ) (M : ℝ) (hm : m ≠ []) (h : Nastane m M) :
    vezi m = m.length - 1 ∧ m.sum - M = (m.length - 1) * 18 := by
  have : (vezi m : ℝ) + 1 = m.length := by exact_mod_cast posplositev m hm
  rw [Nastane] at h
  exact ⟨vezi_eq m, by rw [h, ← this]; ring⟩

example := p1_pravilo [75] 75 (by simp) (by norm_num [Nastane, vezi, pari])

/-- Primer 1, korak 1: 12 členov ima 11 vezi.
trditev: KEM-OS-9/beljakovine#p1-vezi
besedilo: »Vezi so samo med sosednjima aminokislinama, zato jih je za eno manj kot členov: $N = 12 - 1 = 11$.« -/
theorem p1_vezi {α : Type*} (v : List α) (h : v.length = 12) : vezi v = 12 - 1 ∧ 12 - 1 = 11 := by
  rw [vezi_eq, h]; exact ⟨rfl, rfl⟩

example := p1_vezi (List.range 12) (by simp)

/-- Primer 1, korak 2: masa odšle vode ustreza 11 molekulam.
trditev: KEM-OS-9/beljakovine#p1-voda
besedilo: »Vsaka vez je sprostila eno molekulo vode, torej je odšlo $11$ molekul vode.« -/
theorem p1_voda (m : List ℝ) (M : ℝ) (h : m.length = 12) (hM : Nastane m M) : m.sum - M = 11 * 18 := by
  rw [Nastane, vezi_eq, h] at hM
  rw [hM]; push_cast; ring

example := p1_voda (glicini 12) 702 (by simp [glicini]) ((veriga 12 (by norm_num) _).2 (by norm_num))

/-- Primer 1, odgovor.
trditev: KEM-OS-9/beljakovine#p1-odgovor
besedilo: »Odgovor: peptid ima $11$ peptidnih vezi; pri nastanku je odšlo $11$ molekul vode.« -/
theorem p1_odgovor (m : List ℝ) (M : ℝ) (h : m.length = 12) (hM : Nastane m M) : vezi m = 11 ∧ m.sum = M + 11 * 18 := by
  have := p1_voda m M h hM
  exact ⟨by rw [vezi_eq, h], by linarith⟩

example := p1_odgovor (glicini 12) 702 (by simp [glicini]) ((veriga 12 (by norm_num) _).2 (by norm_num))

/-- Primer 2 in 4, obrazec za verigo n glicinov.
trditev: KEM-OS-9/beljakovine#p2-obrazec
besedilo: »$M = n \cdot 75\,\text{g/mol} - (n - 1) \cdot 18\,\text{g/mol}$« -/
theorem p2_obrazec (n : ℕ) (hn : 1 ≤ n) (M : ℝ) : Nastane (glicini n) M ↔ M = n * 75 - (n - 1) * 18 := veriga n hn M

example := p2_obrazec 4 (by norm_num) 246

/-- Primer 2, korak 1.
trditev: KEM-OS-9/beljakovine#p2-vsota
besedilo: »Štirje glicini skupaj: $4 \cdot 75 = 300$, torej $300\,\text{g/mol}$.« -/
theorem p2_vsota : (glicini 4).sum = 4 * 75 ∧ (4 * 75 : ℝ) = 300 := by norm_num [glicini, List.replicate]

/-- Primer 2, korak 2.
trditev: KEM-OS-9/beljakovine#p2-voda
besedilo: »Vezi so $4 - 1 = 3$, zato odidejo tri molekule vode: $3 \cdot 18 = 54$, torej $54\,\text{g/mol}$.« -/
theorem p2_voda : vezi (glicini 4) = 4 - 1 ∧ 4 - 1 = 3 ∧ (vezi (glicini 4) * 18 : ℝ) = 3 * 18 ∧ (3 * 18 : ℝ) = 54 := by
  have : vezi (glicini 4) = 3 := by rw [vezi_eq, glicini, List.length_replicate]
  rw [this]; norm_num

/-- Primer 2, korak 3: masa verige je masa glicinov brez odšle vode.
trditev: KEM-OS-9/beljakovine#p2-razlika
besedilo: »Odštejemo, ker voda ni več del verige: $300 - 54 = 246$.« -/
theorem p2_razlika (M : ℝ) (h : Nastane (glicini 4) M) : M = 300 - 54 ∧ (300 - 54 : ℝ) = 246 := by
  rw [veriga 4 (by norm_num)] at h
  constructor
  · rw [h]; norm_num
  · norm_num

example := p2_razlika 246 ((veriga 4 (by norm_num) _).2 (by norm_num))

/-- Primer 2, odgovor.
trditev: KEM-OS-9/beljakovine#p2-odgovor
besedilo: »Odgovor: veriga štirih glicinov ima molsko maso $246\,\text{g/mol}$.« -/
theorem p2_odgovor (M : ℝ) : Nastane (glicini 4) M ↔ M = 246 := by
  rw [veriga 4 (by norm_num)]; norm_num

/-- Primer 3, obrazca: iz masnega deleža w = m/m_s in energijske vrednosti e = E/m.
trditev: KEM-OS-9/beljakovine#p3-obrazec
besedilo: »$m = w \cdot m_\text{s}$, nato $E = m \cdot e$« -/
theorem p3_obrazec (m ms w E e : ℝ) (hs : ms ≠ 0) (hm : m ≠ 0) (hw : w = m / ms) (he : e = E / m) :
    m = w * ms ∧ E = m * e := by
  rw [hw, he, div_mul_cancel₀ _ hs, mul_div_cancel₀ _ hm]; exact ⟨rfl, rfl⟩

example := p3_obrazec 18 150 0.12 306 17 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: 12 % od 150 g.
trditev: KEM-OS-9/beljakovine#p3-masa
besedilo: »Najprej masa beljakovin, saj skuta ni čista beljakovina: $m = 0{,}12 \cdot 150\,\text{g} = 18\,\text{g}$.« -/
theorem p3_masa (m : ℝ) (h : m / 150 = 12 / 100) : m = 0.12 * 150 ∧ (0.12 * 150 : ℝ) = 18 := by
  constructor <;> linarith

example := p3_masa 18 (by norm_num)

/-- Primer 3, korak 2.
trditev: KEM-OS-9/beljakovine#p3-energija
besedilo: »Vsak gram da $17\,\text{kJ}$: $E = 18\,\text{g} \cdot 17\,\text{kJ/g} = 306\,\text{kJ}$.« -/
theorem p3_energija (E : ℝ) (h : E / 18 = 17) : E = 18 * 17 ∧ (18 * 17 : ℝ) = 306 := by
  constructor <;> linarith

example := p3_energija 306 (by norm_num)

/-- Primer 3, odgovor: iz obeh podatkov skupaj.
trditev: KEM-OS-9/beljakovine#p3-odgovor
besedilo: »Odgovor: iz beljakovin v skuti dobi pevka $306\,\text{kJ}$ energije.« -/
theorem p3_odgovor (m E : ℝ) (hw : m / 150 = 12 / 100) (he : E / m = 17) : E = 306 := by
  have hm : m = 18 := by linarith
  rw [hm] at he; linarith

example := p3_odgovor 18 306 (by norm_num) (by norm_num)

/-- Primer 4, korak 1.
trditev: KEM-OS-9/beljakovine#p4-poenostavitev
besedilo: »Vsak glicin prinese $75$, vsaka vez odnese $18$. Odpravimo oklepaj: $75n - 18(n - 1) = 75n - 18n + 18 = 57n + 18$.« -/
theorem p4_poenostavitev (n : ℝ) : 75 * n - 18 * (n - 1) = 75 * n - 18 * n + 18 ∧ 75 * n - 18 * n + 18 = 57 * n + 18 := by
  constructor <;> ring

/-- Primer 4, korak 2: veriga n glicinov ima maso 360 natanko takrat, ko velja enačba.
trditev: KEM-OS-9/beljakovine#p4-enacba
besedilo: »Zapišemo enačbo $57n + 18 = 360$, ker mora biti masa verige $360\,\text{g/mol}$.« -/
theorem p4_enacba (n : ℕ) (hn : 1 ≤ n) : Nastane (glicini n) 360 ↔ 57 * (n : ℝ) + 18 = 360 := by
  rw [veriga n hn]; constructor <;> intro h <;> linarith

example := p4_enacba 6 (by norm_num)

/-- Primer 4, rešitev: natanko 6 glicinov, s preizkusom.
trditev: KEM-OS-9/beljakovine#p4-resitev
besedilo: »$57n = 360 - 18 = 342$, torej $n = 342 : 57 = 6$. Preizkus: $6 \cdot 75 - 5 \cdot 18 = 450 - 90 = 360$. Veriga ima $6$ glicinov.« -/
theorem p4_resitev (n : ℕ) (hn : 1 ≤ n) : (Nastane (glicini n) 360 ↔ n = 6) ∧ (360 - 18 : ℝ) = 342 ∧ (342 / 57 : ℝ) = 6 ∧
    (6 * 75 - 5 * 18 : ℝ) = 450 - 90 ∧ (450 - 90 : ℝ) = 360 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [p4_enacba n hn]
  constructor <;> intro h
  · have : (n : ℝ) = (6 : ℕ) := by push_cast; linarith
    exact_mod_cast this
  · rw [h]; norm_num

example := p4_resitev 6 (by norm_num)

/-! ## Pogoste napake, povzetek, analogija -/

/-- Napaka: pri 12 aminokislinah ne odide 12 molekul vode.
trditev: KEM-OS-9/beljakovine#n-voda
besedilo: »A voda odide le pri vezi, vezi pa je ena manj kot členov. Pravilno: $N = n - 1$.« -/
theorem n_voda {α : Type*} (v : List α) (hv : v ≠ []) : vezi v = v.length - 1 ∧ vezi v ≠ v.length ∧ (v.length = 12 → vezi v ≠ 12) := by
  have := posplositev v hv
  refine ⟨vezi_eq v, by omega, by omega⟩

example := (n_voda (List.range 12) (by decide)).2.2 (by simp)

/-- Napaka: vsota glicinov 300 ni masa verige; odšteti je treba (n − 1) · 18.
trditev: KEM-OS-9/beljakovine#n-pozabljena
besedilo: »**Pozabljena voda.** Molsko maso verige izračuna kot vsoto aminokislin ($4 \cdot 75 = 300\,\text{g/mol}$). Atomi, ki so odšli kot voda, niso več v verigi. Od vsote odštej $(n - 1) \cdot 18\,\text{g/mol}$.« -/
theorem n_pozabljena : (4 * 75 : ℝ) = 300 ∧ ¬ Nastane (glicini 4) 300 ∧
    ∀ (n : ℕ) (M : ℝ), 1 ≤ n → Nastane (glicini n) M → M = (glicini n).sum - (n - 1) * 18 := by
  refine ⟨by norm_num, ?_, fun n M hn h => ?_⟩
  · rw [veriga 4 (by norm_num)]; norm_num
  · rw [veriga n hn] at h
    rw [h, glicini, List.sum_replicate, nsmul_eq_mul]

example := n_pozabljena.2.2 4 246 (by norm_num) ((veriga 4 (by norm_num) _).2 (by norm_num))

/-- Povzetek: število vezi in molska masa verige glicinov.
trditev: KEM-OS-9/beljakovine#povzetek
besedilo: »Pri $n$ aminokislinah nastane $n - 1$ vezi in odide $n - 1$ molekul vode; $M = 75n - 18(n-1)$ za verigo glicinov.« -/
theorem povzetek (n : ℕ) (hn : 1 ≤ n) (M : ℝ) : vezi (glicini n) = n - 1 ∧
    (Nastane (glicini n) M ↔ M = 75 * n - 18 * (n - 1)) := by
  refine ⟨by rw [vezi_eq, glicini, List.length_replicate], ?_⟩
  rw [veriga n hn, mul_comm (n : ℝ), mul_comm ((n : ℝ) - 1)]

example := povzetek 3 (by norm_num) 189

/-- Analogija: iste aminokisline v drugem vrstnem redu so drugo zaporedje, čeprav je vezi enako.
trditev: KEM-OS-9/beljakovine#zaporedje
besedilo: »Iste aminokisline v drugem zaporedju dajo drugo beljakovino.« -/
theorem zaporedje {α : Type*} (a b : α) (h : a ≠ b) : [a, b].Perm [b, a] ∧ [a, b] ≠ [b, a] ∧ vezi [a, b] = vezi [b, a] := by
  refine ⟨List.Perm.swap b a [], fun e => h (List.cons.inj e).1, rfl⟩

example := zaporedje 0 1 (by decide)

/-! ## Preveri se -/

/-- Preveri se 2: vezi je ena manj kot členov, torej ne 30.
trditev: KEM-OS-9/beljakovine#k2-trideset
besedilo: »Voda odide pri vsaki vezi, ne pri vsaki aminokislini. Vezi je ena manj kot členov.« -/
theorem k2_trideset {α : Type*} (v : List α) (h : v.length = 30) : vezi v + 1 = v.length ∧ vezi v ≠ 30 := by
  rw [vezi_eq, h]; decide

example := k2_trideset (List.range 30) (by simp)

/-- Preveri se 2: vezi so le pari zaporednih členov, zato jih ni 31.
trditev: KEM-OS-9/beljakovine#k2-enaintrideset
besedilo: »Vezi so samo med sosednjimi členi; na koncih verige ni nobene dodatne vezi.« -/
theorem k2_enaintrideset : (∀ i j, (i, j) ∈ pari (List.range 30) → j = i + 1) ∧ vezi (List.range 30) ≠ 31 := by
  have : ∀ p ∈ pari (List.range 30), p.2 = p.1 + 1 := by decide
  exact ⟨fun i j h => this (i, j) h, by decide⟩

example := k2_enaintrideset.1 0 1 (by decide)

/-- Preveri se 2: 30 : 2 = 15 so ločeni pari, v verigi pa je vezan vsak člen z naslednjim, tudi drugi s tretjim.
trditev: KEM-OS-9/beljakovine#k2-pari
besedilo: »To dobiš, če aminokisline razdeliš v ločene pare ($30 : 2$). V verigi se vsak člen veže z naslednjim, tudi drugi s tretjim.« -/
theorem k2_pari : 30 / 2 = 15 ∧ vezi (List.range 30) ≠ 15 ∧ (∀ i ∈ List.range 29, (i, i + 1) ∈ pari (List.range 30)) ∧
    (1, 2) ∈ pari (List.range 30) := by decide

example := k2_pari.2.2.1 1 (by decide)

/-- Preveri se 2, razlaga.
trditev: KEM-OS-9/beljakovine#k2-prav
besedilo: »$N = n - 1 = 30 - 1 = 29$ peptidnih vezi, zato $29$ molekul vode.« -/
theorem k2_prav {α : Type*} (v : List α) (h : v.length = 30) : vezi v = 30 - 1 ∧ 30 - 1 = 29 := by
  rw [vezi_eq, h]; exact ⟨rfl, rfl⟩

example := k2_prav (List.range 30) (by simp)

/-- Preveri se 4: vsota petih glicinov.
trditev: KEM-OS-9/beljakovine#k4-vsota
besedilo: »Pet glicinov ima skupaj res $375\,\text{g/mol}$; napaka je pozneje.« -/
theorem k4_vsota : (glicini 5).sum = 375 := by norm_num [glicini, List.replicate]

/-- Preveri se 4: račun drži, število vezi 5 pa ne.
trditev: KEM-OS-9/beljakovine#k4-racun
besedilo: »Račun $5 \cdot 18 = 90$ je pravilen, a že izhaja iz napačnega števila vezi.« -/
theorem k4_racun : (5 * 18 : ℝ) = 90 ∧ vezi (glicini 5) ≠ 5 := by
  refine ⟨by norm_num, ?_⟩
  rw [vezi_eq, glicini, List.length_replicate]; decide

/-- Preveri se 4: 285 ni pravilen rezultat, vezi so le štirje pari sosedov.
trditev: KEM-OS-9/beljakovine#k4-sosedi
besedilo: »Pri petih členih sta na koncih prosti skupini, vezi so le med sosedi.« -/
theorem k4_sosedi : pari (List.range 5) = [(0, 1), (1, 2), (2, 3), (3, 4)] ∧ ¬ Nastane (glicini 5) 285 := by
  refine ⟨by decide, ?_⟩
  rw [veriga 5 (by norm_num)]; norm_num

/-- Preveri se 4: pravilna masa verige petih glicinov.
trditev: KEM-OS-9/beljakovine#k4-prav
besedilo: »Pri $5$ glicinih so le $4$ vezi. Pravilno: $375 - 4 \cdot 18 = 375 - 72 = 303$, torej $303\,\text{g/mol}$.« -/
theorem k4_prav (M : ℝ) : vezi (glicini 5) = 4 ∧ (Nastane (glicini 5) M ↔ M = 375 - 4 * 18) ∧ (375 - 4 * 18 : ℝ) = 375 - 72 ∧
    (375 - 72 : ℝ) = 303 := by
  refine ⟨by rw [vezi_eq, glicini, List.length_replicate], ?_, by norm_num, by norm_num⟩
  rw [veriga 5 (by norm_num)]; norm_num

end Evklid.Lekcije.KEM_OS_9.Beljakovine
