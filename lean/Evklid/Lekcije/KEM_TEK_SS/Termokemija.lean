/-
vir: content/lessons/KEM-TEK-SS/termokemija.md
sha256: 538021f5b83a802190639ee515203e0fc11d6e3369aee09853b9d493d4cac45d
Model: količine so realna števila v enotah lekcije (n v mol, m v g, M v g/mol, energije v kJ, ΔH v kJ/mol, pri Q = m·c·ΔT v J); enote so
izpuščene. Snov je element tipa `Snov` (z agregatnim stanjem) s sestavo `sestava : Snov → El → ℕ`; stran enačbe je seznam parov
(koeficient, snov), `Urejena` pomeni enako število atomov vsakega elementa na obeh straneh. `h s` je entalpija 1 mol snovi s (veličina
stanja), `dH h r p` = H(produkti) − H(reaktanti) za množine iz koeficientov. Tvorbena entalpija `tv h s` je entalpija snovi, zmanjšana za
entalpijo elementov v osnovni obliki, iz katerih nastane. `Tabela h` pomeni, da imajo tvorbene entalpije vrednosti iz tabele lekcije; ΔH
reakcij so iz tabele izpeljane. Naravni zakon v predpostavkah: ohranitev energije (oddana toplota je −ΔH na mol reakcije). »≈« in
zaokrožene vrednosti so dokazani z mejami na zapisana mesta.
Ni v Leanu: vrednosti v tabeli, molske mase in izmerjeni podatki (izkustvo); definicije entalpije, eksotermne reakcije in standardnega
stanja same po sebi; da je ΔH pri stalnem tlaku enak izmenjani toploti; vrstici s podatki kviza o gorivih in o magneziju; razlaga delovanja
raket, reaktorja, celic in živil; simulacija, diagrama kot risbi, prispodoba s stavbo.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.KEM_TEK_SS.Termokemija

/-- Elementi, ki nastopajo v enačbah lekcije. -/
inductive El | H | C | N | O | Mg
  deriving DecidableEq

instance : Fintype El := ⟨{.H, .C, .N, .O, .Mg}, by intro x; cases x <;> decide⟩

/-- Snovi iz enačb lekcije, z agregatnim stanjem. -/
inductive Snov | H2g | O2g | N2g | Cs | Mgs | H2Og | H2Ol | H2O2l | CH4g | CO2g | COg | NH3g | N2H4l | etanol | MgOH2s

/-- Število atomov elementa v enem delcu snovi. -/
def sestava : Snov → El → ℕ
  | .H2g, .H => 2
  | .O2g, .O => 2
  | .N2g, .N => 2
  | .Cs, .C => 1
  | .Mgs, .Mg => 1
  | .H2Og, .H => 2
  | .H2Og, .O => 1
  | .H2Ol, .H => 2
  | .H2Ol, .O => 1
  | .H2O2l, .H => 2
  | .H2O2l, .O => 2
  | .CH4g, .C => 1
  | .CH4g, .H => 4
  | .CO2g, .C => 1
  | .CO2g, .O => 2
  | .COg, .C => 1
  | .COg, .O => 1
  | .NH3g, .N => 1
  | .NH3g, .H => 3
  | .N2H4l, .N => 2
  | .N2H4l, .H => 4
  | .etanol, .C => 2
  | .etanol, .H => 6
  | .etanol, .O => 1
  | .MgOH2s, .Mg => 1
  | .MgOH2s, .O => 2
  | .MgOH2s, .H => 2
  | _, _ => 0

/-- Vsota ν · f(snov) po eni strani enačbe. -/
noncomputable def vsota (l : List (ℝ × Snov)) (f : Snov → ℝ) : ℝ := (l.map fun p => p.1 * f p.2).sum

/-- Urejena enačba: enako število atomov vsakega elementa na obeh straneh. -/
def Urejena (r p : List (ℝ × Snov)) : Prop :=
  ∀ e, vsota r (fun s => (sestava s e : ℝ)) = vsota p (fun s => (sestava s e : ℝ))

/-- Reakcijska entalpija: H(produkti) − H(reaktanti) za množine iz koeficientov. -/
noncomputable def dH (h : Snov → ℝ) (r p : List (ℝ × Snov)) : ℝ := vsota p h - vsota r h

/-- Entalpija elementa v standardnem stanju na mol atomov. -/
noncomputable def naAtom (h : Snov → ℝ) : El → ℝ
  | .H => h .H2g / 2
  | .O => h .O2g / 2
  | .N => h .N2g / 2
  | .C => h .Cs
  | .Mg => h .Mgs

/-- Standardna tvorbena entalpija: entalpija 1 mol snovi minus entalpija elementov, iz katerih nastane. -/
noncomputable def tv (h : Snov → ℝ) (s : Snov) : ℝ := h s - ∑ e, (sestava s e : ℝ) * naAtom h e

/-- Toplota, ki jo reakcija odda ali sprejme, za množino n snovi s koeficientom ν. -/
noncomputable def toplota (n ν d : ℝ) : ℝ := n / ν * |d|

/-- Vse množine v enačbi pomnožene s k (reakcija poteče »k-krat«). -/
noncomputable def krat (k : ℝ) (l : List (ℝ × Snov)) : List (ℝ × Snov) := l.map fun p => (k * p.1, p.2)

/-- Vsota po elementih, razpisana.
pomozno -/
theorem vsota_el (f : El → ℝ) : ∑ e, f e = f .H + f .C + f .N + f .O + f .Mg := by
  change ∑ e ∈ ({.H, .C, .N, .O, .Mg} : Finset El), f e = _
  rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_insert (by decide), Finset.sum_singleton]
  ring

/-- Tvorbena entalpija, razpisana po elementih.
pomozno -/
theorem tv_razpis (h : Snov → ℝ) (s : Snov) : tv h s = h s - (sestava s .H * (h .H2g / 2) +
    sestava s .C * h .Cs + sestava s .N * (h .N2g / 2) + sestava s .O * (h .O2g / 2) + sestava s .Mg * h .Mgs) := by
  rw [tv, vsota_el]
  rfl

/-- Vsota pomnožene strani.
pomozno -/
theorem vsota_krat (k : ℝ) (l : List (ℝ × Snov)) (f : Snov → ℝ) : vsota (krat k l) f = k * vsota l f := by
  induction l with
  | nil => simp [vsota, krat]
  | cons a l ih =>
    simp only [vsota, krat, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]
    ring

/-- Vsota tvorbenih entalpij po strani = vsota entalpij minus prispevek elementov.
pomozno -/
theorem vsota_tv (h : Snov → ℝ) (l : List (ℝ × Snov)) :
    vsota l (tv h) = vsota l h - ∑ e, vsota l (fun s => (sestava s e : ℝ)) * naAtom h e := by
  simp only [vsota_el]
  induction l with
  | nil => simp [vsota]
  | cons a l ih =>
    simp only [vsota, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, tv, vsota_el]
    ring

/-- Tvorbene entalpije iz tabele lekcije (kJ/mol). -/
structure Tabela (h : Snov → ℝ) : Prop where
  vl : tv h .H2Ol = -285.8
  vg : tv h .H2Og = -241.8
  pe : tv h .H2O2l = -187.8
  am : tv h .NH3g = -45.9
  co2 : tv h .CO2g = -393.5
  co : tv h .COg = -110.5
  me : tv h .CH4g = -74.8
  hi : tv h .N2H4l = 50.6

/-- Entalpije za zglede: elementi 0, spojine tvorbene entalpije iz tabele. -/
noncomputable def zgled : Snov → ℝ
  | .H2Ol => -285.8
  | .H2Og => -241.8
  | .H2O2l => -187.8
  | .NH3g => -45.9
  | .CO2g => -393.5
  | .COg => -110.5
  | .CH4g => -74.8
  | .N2H4l => 50.6
  | .MgOH2s => -924.5
  | _ => 0

/-- pomozno -/
theorem tab : Tabela zgled := by
  constructor <;> rw [tv_razpis] <;> norm_num [zgled]

/-- Elementi v osnovni obliki imajo tvorbeno entalpijo 0.
pomozno -/
theorem nic (h : Snov → ℝ) : tv h .O2g = 0 ∧ tv h .H2g = 0 ∧ tv h .N2g = 0 ∧ tv h .Cs = 0 ∧ tv h .Mgs = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [tv_razpis] <;> norm_num [sestava] <;> ring

/-- Reakcijska entalpija urejene enačbe iz tvorbenih entalpij.
pomozno -/
theorem izTabele (h : Snov → ℝ) (r p : List (ℝ × Snov)) (u : Urejena r p) : dH h r p = vsota p (tv h) - vsota r (tv h) := by
  rw [vsota_tv, vsota_tv, Finset.sum_congr rfl fun e _ => congrArg (· * naAtom h e) (u e), dH]
  ring

/-- pomozno -/
theorem obrat (h : Snov → ℝ) (r p : List (ℝ × Snov)) : dH h p r = -dH h r p := by rw [dH, dH, neg_sub]

/-- pomozno -/
theorem krat_dH (h : Snov → ℝ) (k : ℝ) (r p : List (ℝ × Snov)) : dH h (krat k r) (krat k p) = k * dH h r p := by
  rw [dH, vsota_krat, vsota_krat, dH]; ring

/-- pomozno -/
theorem vsota_pp (a b : List (ℝ × Snov)) (f : Snov → ℝ) : vsota (a ++ b) f = vsota a f + vsota b f := by
  simp [vsota]

/-- Oddana ali sprejeta toplota pri množini n snovi s koeficientom ν (reakcija poteče k-krat, n = k·ν).
pomozno -/
theorem toplotaR (h : Snov → ℝ) (r p : List (ℝ × Snov)) {k ν n : ℝ} (hk : 0 ≤ k) (hν : 0 < ν) (hn : n = k * ν) :
    |dH h (krat k r) (krat k p)| = n / ν * |dH h r p| := by
  rw [krat_dH, abs_mul, abs_of_nonneg hk, hn, mul_div_cancel_right₀ _ hν.ne']

/-- Vse enačbe lekcije so urejene.
pomozno -/
theorem ur : Urejena [(2, .H2g), (1, .O2g)] [(2, .H2Og)] ∧ Urejena [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] ∧ Urejena [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] ∧ Urejena [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Ol)] ∧ Urejena [(1, .H2g), (1, .O2g)] [(1, .H2O2l)] ∧ Urejena [(1, .H2O2l)] [(1, .H2Ol), (1 / 2, .O2g)] ∧
    Urejena [(3, .N2H4l)] [(4, .NH3g), (1, .N2g)] ∧ Urejena [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)] ∧ Urejena [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)] ∧ Urejena [(1, .N2H4l), (1, .O2g)] [(1, .N2g), (2, .H2Og)] ∧ Urejena [(2, .CO2g)] [(2, .COg), (1, .O2g)] ∧ Urejena [(1, .CO2g)] [(1, .COg), (1 / 2, .O2g)] ∧
    Urejena [(1, .Mgs), (2, .H2Ol)] [(1, .MgOH2s), (1, .H2g)] := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intro e <;> cases e <;> norm_num [vsota, sestava]

/-- Reakcijske entalpije iz tabele.
pomozno -/
theorem iz {h : Snov → ℝ} (t : Tabela h) : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] = -483.6 ∧ dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = -571.6 ∧ dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] = -241.8 ∧ dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Ol)] = -285.8 ∧
    dH h [(1, .H2g), (1, .O2g)] [(1, .H2O2l)] = -187.8 ∧ dH h [(1, .H2O2l)] [(1, .H2Ol), (1 / 2, .O2g)] = -98.0 ∧ dH h [(3, .N2H4l)] [(4, .NH3g), (1, .N2g)] = -335.4 ∧ dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)] = -802.3 ∧ dH h [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)] = -164.9 ∧
    dH h [(1, .N2H4l), (1, .O2g)] [(1, .N2g), (2, .H2Og)] = -534.2 ∧ dH h [(2, .CO2g)] [(2, .COg), (1, .O2g)] = 566 ∧ dH h [(1, .CO2g)] [(1, .COg), (1 / 2, .O2g)] = 283.0 := by
  obtain ⟨u1, u2, u3, u4, u5, u6, u7, u8, u9, u10, u11, u12, -⟩ := ur
  obtain ⟨n1, n2, n3, n4, -⟩ := nic h
  obtain ⟨t1, t2, t3, t4, t5, t6, t7, t8⟩ := t
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [izTabele h _ _ (by assumption)] <;>
    norm_num [vsota, n1, n2, n3, n4, t1, t2, t3, t4, t5, t6, t7, t8]

/-! ## Razlaga 1 in 2: predznak in termokemijska enačba -/

/-- Iz ohranitve energije H_R = H_P + q (q je toplota, oddana okolici): reakcija toploto odda natanko pri ΔH < 0, sprejme natanko pri ΔH > 0.
trditev: KEM-TEK-SS/termokemija#predznak
besedilo: »Če reakcija toploto oddaja, imajo produkti manj entalpije kot reaktanti in je $\Delta H < 0$. Taka reakcija je **eksotermna**. Če toploto sprejema, je $\Delta H > 0$ in je **endotermna**.« -/
theorem predznak {HR HP q : ℝ} (energija : HR = HP + q) :
    (0 < q → HP < HR ∧ HP - HR < 0) ∧ (0 < q ↔ HP - HR < 0) ∧ (q < 0 ↔ 0 < HP - HR) := by
  refine ⟨fun h => ⟨by linarith, by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩
example := (predznak (HR := 3) (HP := 1) (q := 2) (by norm_num)).1 (by norm_num)
/-- Termokemijska enačba za vodno paro: urejena, ΔH iz tabele.
trditev: KEM-TEK-SS/termokemija#vodna-para
besedilo: »$$2\,\mathrm{H_2(g)} + \mathrm{O_2(g)} \rightarrow 2\,\mathrm{H_2O(g)} \qquad \Delta H = -483{,}6\,\mathrm{kJ/mol}$$« -/
theorem vodna_para {h : Snov → ℝ} (t : Tabela h) : Urejena [(2, .H2g), (1, .O2g)] [(2, .H2Og)] ∧ dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] = -483.6 := ⟨ur.1, (iz t).1⟩
example := vodna_para tab
/-- Pri 2 mol vodika in 1 mol kisika se sprosti 483,6 kJ, pri k-krat takih množinah k-krat toliko.
trditev: KEM-TEK-SS/termokemija#na-mol-reakcije
besedilo: »ko zreagirata $2\,\mathrm{mol}$ vodika in $1\,\mathrm{mol}$ kisika, se sprosti $483{,}6\,\mathrm{kJ}$.« -/
theorem na_mol_reakcije {h : Snov → ℝ} (t : Tabela h) : -dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] = 483.6 ∧ ∀ k, -dH h [(k * 2, .H2g), (k * 1, .O2g)] [(k * 2, .H2Og)] = k * 483.6 := by
  refine ⟨by rw [(iz t).1]; norm_num, fun k => ?_⟩
  have := krat_dH h k [(2, .H2g), (1, .O2g)] [(2, .H2Og)]
  rw [(iz t).1] at this
  simp only [krat, List.map_cons, List.map_nil] at this
  rw [this]; ring
example := na_mol_reakcije tab
/-- Pomnožena enačba (tudi še vedno urejena) ima pomnožen ΔH.
trditev: KEM-TEK-SS/termokemija#pravilo-pomnozi
besedilo: »Enačbo pomnožiš s številom, $\Delta H$ pomnožiš z istim številom.« -/
theorem pravilo_pomnozi (h : Snov → ℝ) (k : ℝ) (r p : List (ℝ × Snov)) :
    dH h (krat k r) (krat k p) = k * dH h r p ∧ (Urejena r p → Urejena (krat k r) (krat k p)) := ⟨krat_dH h k r p, fun u e => by rw [vsota_krat, vsota_krat, u e]⟩
example := (pravilo_pomnozi zgled 2 [(2, .H2g), (1, .O2g)] [(2, .H2Og)]).2 ur.1
/-- Obrnjena enačba ima nasproten ΔH.
trditev: KEM-TEK-SS/termokemija#pravilo-obrni
besedilo: »Enačbo obrneš, $\Delta H$ spremeni predznak.« -/
theorem pravilo_obrni (h : Snov → ℝ) (r p : List (ℝ × Snov)) : dH h p r = -dH h r p := obrat h r p
/-- Tekoča voda: −571,6; razlika do pare je natanko toplota, ki jo odda kondenzacija 2 mol pare.
trditev: KEM-TEK-SS/termokemija#tekoca-voda
besedilo: »Agregatno stanje šteje: za $2\,\mathrm{H_2O(l)}$ je $\Delta H = -571{,}6\,\mathrm{kJ/mol}$, ker kondenzacija pare sprosti dodatno toploto.« -/
theorem tekoca_voda {h : Snov → ℝ} (t : Tabela h) : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = -571.6 ∧ dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] + dH h [(2, .H2Og)] [(2, .H2Ol)] ∧
    dH h [(2, .H2Og)] [(2, .H2Ol)] < 0 := by
  have a := (iz t).1; have b := (iz t).2.1
  refine ⟨b, ?_, ?_⟩ <;> simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at a b ⊢ <;> linarith
example := tekoca_voda tab
/-- Premislek: razkroj 1 mol vodne pare je obrnjena in razpolovljena enačba.
trditev: KEM-TEK-SS/termokemija#razkroj-pare
besedilo: »$+241{,}8\,\mathrm{kJ/mol}$. Enačbo smo razpolovili (polovica od $483{,}6$) in obrnili (predznak plus). Razkroj vode je endotermen: toliko energije, kot jo da gorenje vodika, moraš vložiti, da vodo spet razstaviš.« -/
theorem razkroj_pare {h : Snov → ℝ} (t : Tabela h) : dH h [(1, .H2Og)] [(1, .H2g), (1 / 2, .O2g)] = 241.8 ∧ dH h [(1, .H2Og)] [(1, .H2g), (1 / 2, .O2g)] = -(1 / 2 * dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)]) ∧ 0 < dH h [(1, .H2Og)] [(1, .H2g), (1 / 2, .O2g)] ∧
    -dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] = dH h [(1, .H2Og)] [(1, .H2g), (1 / 2, .O2g)] := by
  have a := (iz t).1; have b := (iz t).2.2.1
  rw [obrat h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)], b, a]; norm_num
example := razkroj_pare tab

/-! ## Razlaga 3 in 4: tvorbene entalpije in Hessov zakon -/

/-- Za vsako urejeno enačbo: prispevek elementov se zaradi ohranitve atomov odšteje, ostane vsota po tvorbenih entalpijah.
trditev: KEM-TEK-SS/termokemija#iz-tvorbenih
besedilo: »$\Delta H = \sum \nu\,\Delta H_\mathrm{f}(\mathrm{produkti}) - \sum \nu\,\Delta H_\mathrm{f}(\mathrm{reaktanti})$« -/
theorem iz_tvorbenih (h : Snov → ℝ) (r p : List (ℝ × Snov)) (u : Urejena r p) :
    dH h r p = vsota p (tv h) - vsota r (tv h) := izTabele h r p u
example := iz_tvorbenih zgled [(2, .H2g), (1, .O2g)] [(2, .H2Og)] ur.1
/-- Hessov zakon za poljubno število korakov (stanja s 0, …, s n) kot posledica tega, da je entalpija veličina stanja.
trditev: KEM-TEK-SS/termokemija#hess-koraki
besedilo: »če reakcijo razstaviš na več korakov, je vsota njihovih reakcijskih entalpij enaka entalpiji neposredne reakcije.« -/
theorem hess_koraki (h : Snov → ℝ) (s : ℕ → List (ℝ × Snov)) (n : ℕ) :
    ∑ i ∈ Finset.range n, dH h (s i) (s (i + 1)) = dH h (s 0) (s n) := by
  unfold dH; exact Finset.sum_range_sub (fun i => vsota (s i) h) n
/-- Hessov zakon za dva koraka prek vmesnega stanja v.
trditev: KEM-TEK-SS/termokemija#hess
besedilo: »$$\Delta H = \Delta H_1 + \Delta H_2$$« -/
theorem hess (h : Snov → ℝ) (r v p : List (ℝ × Snov)) : dH h r p = dH h r v + dH h v p := by unfold dH; ring
/-- Tvorba in razpad vodikovega peroksida: urejeni enačbi, ΔH prve je tvorbena entalpija iz tabele, druge −98,0.
trditev: KEM-TEK-SS/termokemija#peroksid
besedilo: »Prvi je tvorba peroksida $\mathrm{H_2 + O_2 \rightarrow H_2O_2(l)}$, njegova $\Delta H$ je v tabeli. Drugi je razpad $\mathrm{H_2O_2(l) \rightarrow H_2O(l) + \frac{1}{2}\,O_2}$ z $\Delta H = -98{,}0\,\mathrm{kJ/mol}$:« -/
theorem peroksid {h : Snov → ℝ} (t : Tabela h) : Urejena [(1, .H2g), (1, .O2g)] [(1, .H2O2l)] ∧ dH h [(1, .H2g), (1, .O2g)] [(1, .H2O2l)] = tv h .H2O2l ∧ Urejena [(1, .H2O2l)] [(1, .H2Ol), (1 / 2, .O2g)] ∧ dH h [(1, .H2O2l)] [(1, .H2Ol), (1 / 2, .O2g)] = -98.0 := by
  obtain ⟨-, -, -, -, u5, u6, -⟩ := ur
  exact ⟨u5, by rw [(iz t).2.2.2.2.1, t.pe], u6, (iz t).2.2.2.2.2.1⟩
example := peroksid tab
/-- Vsota korakov prek peroksida je −285,8; to je ΔH neposredne poti.
trditev: KEM-TEK-SS/termokemija#pot-peroksida
besedilo: »$$\Delta H = -187{,}8 - 98{,}0 = -285{,}8\,\mathrm{kJ/mol}$$« -/
theorem pot_peroksida {h : Snov → ℝ} (t : Tabela h) : dH h [(1, .H2g), (1, .O2g)] [(1, .H2O2l)] + dH h [(1, .H2O2l)] [(1, .H2Ol), (1 / 2, .O2g)] = -187.8 - 98.0 ∧ dH h [(1, .H2g), (1, .O2g)] [(1, .H2O2l)] + dH h [(1, .H2O2l)] [(1, .H2Ol), (1 / 2, .O2g)] = -285.8 := by
  rw [(iz t).2.2.2.2.1, (iz t).2.2.2.2.2.1]; norm_num
example := pot_peroksida tab
/-- Ovinek da natanko toliko kot neposredna pot (prek peroksida in prek poljubnega vmesnega stanja v); prvi korak sprosti manj kot neposredna pot.
trditev: KEM-TEK-SS/termokemija#ovinek
besedilo: »Natanko toliko kot neposredno gorenje v tekočo vodo. Ovinek ne prinese niti kilojoula več« -/
theorem ovinek {h : Snov → ℝ} (t : Tabela h) : dH h [(1, .H2g), (1, .O2g)] [(1, .H2O2l)] + dH h [(1, .H2O2l)] [(1, .H2Ol), (1 / 2, .O2g)] = dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Ol)] ∧
    (∀ v, dH h [(1, .H2g), (1 / 2, .O2g)] v + dH h v [(1, .H2Ol)] = dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Ol)]) ∧
    -dH h [(1, .H2g), (1, .O2g)] [(1, .H2O2l)] < -dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Ol)] := by
  refine and_left_comm.1 ⟨fun v => (hess h _ v _).symm, ?_⟩
  rw [(iz t).2.2.2.2.1, (iz t).2.2.2.2.2.1, (iz t).2.2.2.1]; norm_num
example := ovinek tab
/-- Premislek: razlika med tekočo vodo in paro, 44,0 kJ/mol, je toplota kondenzacije.
trditev: KEM-TEK-SS/termokemija#kondenzacija
besedilo: »Razlika $44{,}0\,\mathrm{kJ/mol}$ se sprosti šele, ko para kondenzira.« -/
theorem kondenzacija {h : Snov → ℝ} (t : Tabela h) : -dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Ol)] - -dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] = 44.0 ∧ -dH h [(1, .H2Og)] [(1, .H2Ol)] = 44.0 := by
  have a := (iz t).2.2.2.1; have b := (iz t).2.2.1
  refine ⟨by rw [a, b]; norm_num, ?_⟩
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at a b ⊢; linarith
example := kondenzacija tab
/-- Strategija: vsota dveh enačb ima vsoto ΔH; snovi, ki so na obeh straneh enake, lahko pokrajšamo, ne da bi se ΔH spremenil.
trditev: KEM-TEK-SS/termokemija#strategija
besedilo: »(3) Enačbe seštej: vmesne snovi se pokrajšajo. (4) Enako kot z enačbami naredi z njihovimi $\Delta H$.« -/
theorem strategija (h : Snov → ℝ) (r p r' p' x : List (ℝ × Snov)) : dH h (r ++ r') (p ++ p') = dH h r p + dH h r' p' ∧
    dH h (r ++ x) (p ++ x) = dH h r p ∧ (Urejena (r ++ x) (p ++ x) ↔ Urejena r p) := by
  refine ⟨by simp only [dH, vsota_pp]; ring, by simp only [dH, vsota_pp]; ring, ?_⟩
  simp only [Urejena, vsota_pp, add_left_inj]

/-! ## Razlaga 5: kalorimetrija -/

/-- Če je toplota sorazmerna z maso in s spremembo temperature, je Q = m·c·ΔT z natanko eno konstanto c.
trditev: KEM-TEK-SS/termokemija#toplota-vode
besedilo: »$$Q = m\,c\,\Delta T$$« -/
theorem toplota_vode (Q : ℝ → ℝ → ℝ) (h1 : ∀ a m T, Q (a * m) T = a * Q m T) (h2 : ∀ a m T, Q m (a * T) = a * Q m T) :
    ∃! c, ∀ m T, Q m T = m * c * T := by
  refine ⟨Q 1 1, fun m T => ?_, fun c hc => by have := hc 1 1; linarith⟩
  have a := h1 m 1 T; have b := h2 T 1 1
  rw [mul_one] at a b; rw [a, b]; ring
example := toplota_vode (fun m T => m * T) (fun _ _ _ => by ring) (fun _ _ _ => by ring)
/-- 100 g vode, 5,0 K: 2090 J; pri množini n > 0 in ohranitvi energije (n·ΔH + Q = 0) je ΔH negativen, ko voda toploto sprejme.
trditev: KEM-TEK-SS/termokemija#toplota-zgled
besedilo: »Če se $100\,\mathrm{g}$ vode segreje za $5{,}0\,\mathrm{K}$, sprejme $Q = 100 \cdot 4{,}18 \cdot 5{,}0 = 2090\,\mathrm{J}$. Reakcija je to toploto oddala, zato ima njena entalpija nasproten predznak.« -/
theorem toplota_zgled {n d : ℝ} (hn : 0 < n) (energija : n * d + 100 * 4.18 * 5.0 = 0) : (100 * 4.18 * 5.0 : ℝ) = 2090 ∧ n * d = -2090 ∧ d < 0 := by
  have e : (100 * 4.18 * 5.0 : ℝ) = 2090 := (by norm_num)
  rw [e] at energija
  refine ⟨e, by linarith, ?_⟩
  by_contra hh; nlinarith [mul_nonneg hn.le (not_lt.1 hh)]
example := toplota_zgled (n := 1) (d := -2090) (by norm_num) (by norm_num)
/-- Reakcija množine n ima spremembo entalpije n·ΔH, voda sprejme Q; iz ohranitve energije je ΔH = −Q/n.
trditev: KEM-TEK-SS/termokemija#entalpija-iz-toplote
besedilo: »$$\Delta H = -\frac{Q}{n}$$« -/
theorem entalpija_iz_toplote {n d Q : ℝ} (hn : n ≠ 0) : n * d + Q = 0 ↔ d = -(Q / n) := by
  rw [← neg_div, eq_div_iff hn]; constructor <;> intro h <;> linarith
example := entalpija_iz_toplote (n := 1) (d := -1) (Q := 1) (by norm_num)
/-- Kalorimeter iz vode in jekla: skupna toplota je C·ΔT s C = m₁c₁ + m₂c₂; C določi umeritev z znano toploto Q₀ pri ΔT₀.
trditev: KEM-TEK-SS/termokemija#bombni-kalorimeter
besedilo: »Potem velja $Q = C_\mathrm{kal}\,\Delta T$.« -/
theorem bombni_kalorimeter (m₁ c₁ m₂ c₂ : ℝ) : ∃ C, (∀ T, m₁ * c₁ * T + m₂ * c₂ * T = C * T) ∧
    ∀ Q₀ T₀, T₀ ≠ 0 → Q₀ = m₁ * c₁ * T₀ + m₂ * c₂ * T₀ → C = Q₀ / T₀ := by
  refine ⟨m₁ * c₁ + m₂ * c₂, fun T => by ring, fun Q₀ T₀ h h' => ?_⟩
  rw [h', eq_div_iff h]; ring

/-! ## Rešeni zgledi 1 in 2 -/

/-- Primer 1: iz m = nM in n = kν (reakcija poteče k-krat) sledita množina in toplota.
trditev: KEM-TEK-SS/termokemija#motorji-obrazca
besedilo: »$n = \dfrac{m}{M}$, nato $Q = \dfrac{n}{\nu}\,|\Delta H|$« -/
theorem motorji_obrazca (h : Snov → ℝ) (r p : List (ℝ × Snov)) {m M n ν k : ℝ} (hM : M ≠ 0) (hm : m = n * M) (hk : 0 ≤ k) (hν : 0 < ν)
    (hn : n = k * ν) : n = m / M ∧ |dH h (krat k r) (krat k p)| = n / ν * |dH h r p| :=
  ⟨by rw [hm]; field_simp, toplotaR h r p hk hν hn⟩
example := motorji_obrazca zgled [(2, .H2g), (1, .O2g)] [(2, .H2Og)] (m := 4) (M := 2) (n := 2) (ν := 2) (k := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 1: 1000 g vodika je 496,0 mol (na desetinko).
trditev: KEM-TEK-SS/termokemija#motorji-mnozina
besedilo: »Množina vodika: $n = \dfrac{1000\,\mathrm{g}}{2{,}016\,\mathrm{g/mol}} \approx 496{,}0\,\mathrm{mol}$.« -/
theorem motorji_mnozina {n : ℝ} (h : 1000 = n * 2.016) : n = 1000 / 2.016 ∧ |n - 496.0| < 0.05 := by
  have : n = 1000 / 2.016 := by rw [h]; field_simp
  exact ⟨this, by rw [this, abs_lt]; norm_num⟩
example := motorji_mnozina (n := 1000 / 2.016) (by norm_num)
/-- Primer 1: reakcija poteče n/2-krat.
trditev: KEM-TEK-SS/termokemija#motorji-koeficient
besedilo: »Delimo s koeficientom, ker $\Delta H$ velja za $2\,\mathrm{mol}$ vodika: $\dfrac{n}{\nu} = \dfrac{496{,}0}{2} = 248{,}0\,\mathrm{mol}$.« -/
theorem motorji_koeficient {n k : ℝ} (h : 1000 = n * 2.016) (hk : n = k * 2) : k = n / 2 ∧ (496.0 / 2 : ℝ) = 248.0 ∧ |k - 248.0| < 0.05 := by
  have := abs_lt.1 (motorji_mnozina h).2
  exact ⟨by linarith, (by norm_num), by rw [abs_lt]; constructor <;> linarith⟩
example := motorji_koeficient (n := 1000 / 2.016) (k := 500 / 2.016) (by norm_num) (by norm_num)
/-- Primer 1: toplota iz zaokrožene in iz natančne množine.
trditev: KEM-TEK-SS/termokemija#motorji-toplota
besedilo: »$Q = 248{,}0 \cdot 483{,}6 = 119\,932{,}8$, torej $Q \approx 1{,}20 \cdot 10^5\,\mathrm{kJ}$.« -/
theorem motorji_toplota {h : Snov → ℝ} (t : Tabela h) {n k : ℝ} (hn : 1000 = n * 2.016) (hk : n = k * 2) :
    (248.0 * 483.6 : ℝ) = 119932.8 ∧ |(119932.8 : ℝ) - 1.20 * 10 ^ 5| < 0.005 * 10 ^ 5 ∧ -(k * dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)]) = k * 483.6 ∧
      |k * 483.6 - 1.20 * 10 ^ 5| < 0.005 * 10 ^ 5 := by
  have := abs_lt.1 (motorji_koeficient hn hk).2.2
  refine ⟨(by norm_num), by rw [abs_lt]; norm_num, by rw [(iz t).1]; ring, by rw [abs_lt]; constructor <;> linarith⟩
example := motorji_toplota tab (n := 1000 / 2.016) (k := 500 / 2.016) (by norm_num) (by norm_num)
/-- Primer 1, odgovor: približno 120 MJ (na cele MJ).
trditev: KEM-TEK-SS/termokemija#motorji-odgovor
besedilo: »zgorevanje kilograma vodika sprosti približno $120\,\mathrm{MJ}$ toplote.« -/
theorem motorji_odgovor {h : Snov → ℝ} (t : Tabela h) {n k : ℝ} (hn : 1000 = n * 2.016) (hk : n = k * 2) :
    |(-(k * dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)])) / 1000 - 120| < 0.5 := by
  have := abs_lt.1 (motorji_koeficient hn hk).2.2
  rw [(iz t).1, abs_lt]; constructor <;> linarith
example := motorji_odgovor tab (n := 1000 / 2.016) (k := 500 / 2.016) (by norm_num) (by norm_num)
/-- Primer 2: prispevek produktov, dušik da nič.
trditev: KEM-TEK-SS/termokemija#hidrazin-produkti
besedilo: »Produkti: $4 \cdot (-45{,}9) + 0 = -183{,}6\,\mathrm{kJ/mol}$. Dušik je element, zato prispeva nič.« -/
theorem hidrazin_produkti {h : Snov → ℝ} (t : Tabela h) : vsota [(4, .NH3g), (1, .N2g)] (tv h) = 4 * (-45.9) + 0 ∧
    vsota [(4, .NH3g), (1, .N2g)] (tv h) = -183.6 ∧ tv h .N2g = 0 := by
  have n := (nic h).2.2.1
  refine ⟨?_, ?_, n⟩ <;> norm_num [vsota, n, t.am]
example := hidrazin_produkti tab
/-- Primer 2: prispevek reaktantov.
trditev: KEM-TEK-SS/termokemija#hidrazin-reaktanti
besedilo: »Reaktanti: $3 \cdot 50{,}6 = 151{,}8\,\mathrm{kJ/mol}$.« -/
theorem hidrazin_reaktanti {h : Snov → ℝ} (t : Tabela h) : vsota [(3, .N2H4l)] (tv h) = 3 * 50.6 ∧ vsota [(3, .N2H4l)] (tv h) = 151.8 := by
  constructor <;> norm_num [vsota, t.hi]
example := hidrazin_reaktanti tab
/-- Primer 2: reakcijska entalpija urejene enačbe.
trditev: KEM-TEK-SS/termokemija#hidrazin-razlika
besedilo: »Produkti minus reaktanti: $\Delta H = -183{,}6 - 151{,}8 = -335{,}4\,\mathrm{kJ/mol}$.« -/
theorem hidrazin_razlika {h : Snov → ℝ} (t : Tabela h) : Urejena [(3, .N2H4l)] [(4, .NH3g), (1, .N2g)] ∧ dH h [(3, .N2H4l)] [(4, .NH3g), (1, .N2g)] = -183.6 - 151.8 ∧ dH h [(3, .N2H4l)] [(4, .NH3g), (1, .N2g)] = -335.4 := by
  obtain ⟨-, -, -, -, -, -, u, -⟩ := ur
  have e := (iz t).2.2.2.2.2.2.1
  exact ⟨u, by rw [e]; norm_num, e⟩
example := hidrazin_razlika tab
/-- Primer 2: na mol hidrazina (enačba, pomnožena s 1/3).
trditev: KEM-TEK-SS/termokemija#hidrazin-na-mol
besedilo: »Ta vrednost velja za $3\,\mathrm{mol}$ hidrazina: $\dfrac{-335{,}4}{3} = -111{,}8\,\mathrm{kJ}$ na mol.« -/
theorem hidrazin_na_mol {h : Snov → ℝ} (t : Tabela h) : (-335.4 / 3 : ℝ) = -111.8 ∧
    dH h [(1, .N2H4l)] [(4 / 3, .NH3g), (1 / 3, .N2g)] = -111.8 := by
  have e := (iz t).2.2.2.2.2.2.1
  refine ⟨(by norm_num), ?_⟩
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at e ⊢; linarith
example := hidrazin_na_mol tab
/-- Primer 2, odgovor: negativen ΔH, 111,8 kJ na mol; tvorbena entalpija hidrazina je pozitivna, zato tudi razpad v elemente odda toploto.
trditev: KEM-TEK-SS/termokemija#hidrazin-odgovor
besedilo: »razpad je eksotermen, $\Delta H = -335{,}4\,\mathrm{kJ/mol}$, kar je $111{,}8\,\mathrm{kJ}$ toplote na mol hidrazina. Hidrazin ima pozitivno tvorbeno entalpijo, zato že sam razpad sprosti energijo.« -/
theorem hidrazin_odgovor {h : Snov → ℝ} (t : Tabela h) : dH h [(3, .N2H4l)] [(4, .NH3g), (1, .N2g)] < 0 ∧ dH h [(3, .N2H4l)] [(4, .NH3g), (1, .N2g)] = -335.4 ∧ |dH h [(3, .N2H4l)] [(4, .NH3g), (1, .N2g)]| / 3 = 111.8 ∧ 0 < tv h .N2H4l ∧
    dH h [(1, .N2H4l)] [(1, .N2g), (2, .H2g)] < 0 := by
  have e := (iz t).2.2.2.2.2.2.1
  obtain ⟨n1, n2, n3, -⟩ := nic h
  have u : Urejena [(1, .N2H4l)] [(1, .N2g), (2, .H2g)] := by intro e; cases e <;> norm_num [vsota, sestava]
  refine ⟨by rw [e]; norm_num, e, by rw [e, abs_of_neg (by norm_num)]; norm_num, by rw [t.hi]; norm_num, ?_⟩
  rw [izTabele h _ _ u]; norm_num [vsota, n2, n3, t.hi]
example := hidrazin_odgovor tab

/-! ## Rešena zgleda 3 in 4 -/

/-- Primer 3, enačba (1): urejena, ΔH se ujema s tabelo.
trditev: KEM-TEK-SS/termokemija#sabatier-enacba-1
besedilo: »(1) $\mathrm{H_2(g)} + \frac{1}{2}\,\mathrm{O_2(g)} \rightarrow \mathrm{H_2O(g)}$, $\Delta H_1 = -241{,}8\,\mathrm{kJ/mol}$« -/
theorem sabatier_enacba_1 {h : Snov → ℝ} (t : Tabela h) : Urejena [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] ∧ dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] = -241.8 := ⟨ur.2.2.1, (iz t).2.2.1⟩
example := sabatier_enacba_1 tab
/-- Primer 3, enačba (2): urejena, ΔH se ujema s tabelo.
trditev: KEM-TEK-SS/termokemija#sabatier-enacba-2
besedilo: »(2) $\mathrm{CH_4(g)} + 2\,\mathrm{O_2(g)} \rightarrow \mathrm{CO_2(g)} + 2\,\mathrm{H_2O(g)}$, $\Delta H_2 = -802{,}3\,\mathrm{kJ/mol}$« -/
theorem sabatier_enacba_2 {h : Snov → ℝ} (t : Tabela h) : Urejena [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)] ∧ dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)] = -802.3 := by
  obtain ⟨-, -, -, -, -, -, -, u, -⟩ := ur
  exact ⟨u, (iz t).2.2.2.2.2.2.2.1⟩
example := sabatier_enacba_2 tab
/-- Primer 3: ΔH = 4 ΔH₁ − ΔH₂ za vsako izbiro entalpij; CO₂ ima koeficient 1, zato je toplota n·|ΔH|.
trditev: KEM-TEK-SS/termokemija#sabatier-obrazca
besedilo: »Hessov zakon: $\Delta H = 4\,\Delta H_1 - \Delta H_2$, nato $Q = n\,|\Delta H|$« -/
theorem sabatier_obrazca (h : Snov → ℝ) {n : ℝ} (hn : 0 ≤ n) : dH h [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)] = 4 * dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] - dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)] ∧
    |n * dH h [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)]| = n * |dH h [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)]| := by
  refine ⟨?_, by rw [abs_mul, abs_of_nonneg hn]⟩
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; ring
example := sabatier_obrazca zgled (n := 1) (by norm_num)
/-- Primer 3: obrnjena enačba (2) ima CO₂ na levi in ΔH = +802,3.
trditev: KEM-TEK-SS/termokemija#sabatier-obrat
besedilo: »Enačbo (2) zato obrnemo: $+802{,}3\,\mathrm{kJ/mol}$.« -/
theorem sabatier_obrat {h : Snov → ℝ} (t : Tabela h) : dH h [(1, .CO2g), (2, .H2Og)] [(1, .CH4g), (2, .O2g)] = 802.3 := by
  rw [obrat h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)], (iz t).2.2.2.2.2.2.2.1]; norm_num
example := sabatier_obrat tab
/-- Primer 3: enačba (1), pomnožena s 4, ima na levi 4 H₂ in ΔH = −967,2.
trditev: KEM-TEK-SS/termokemija#sabatier-krat-4
besedilo: »Na levi potrebujemo $4\,\mathrm{H_2}$, zato (1) pomnožimo s 4: $4 \cdot (-241{,}8) = -967{,}2\,\mathrm{kJ/mol}$.« -/
theorem sabatier_krat_4 {h : Snov → ℝ} (t : Tabela h) : dH h [(4, .H2g), (2, .O2g)] [(4, .H2Og)] = 4 * (-241.8) ∧ (4 * (-241.8) : ℝ) = -967.2 := by
  have e := (iz t).2.2.1
  refine ⟨?_, (by norm_num)⟩
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at e ⊢; linarith
example := sabatier_krat_4 tab
/-- Primer 3: vsota enačb je urejena; po krajšanju 2 O₂ in 2 H₂O z obeh strani ostane iskana enačba z istim ΔH.
trditev: KEM-TEK-SS/termokemija#sabatier-vsota
besedilo: »Seštejemo: $4\,\mathrm{H_2} + 2\,\mathrm{O_2} + \mathrm{CO_2} + 2\,\mathrm{H_2O} \rightarrow 4\,\mathrm{H_2O} + \mathrm{CH_4} + 2\,\mathrm{O_2}$. Kisik in dve molekuli vode se pokrajšajo, ostane iskana enačba.« -/
theorem sabatier_vsota (h : Snov → ℝ) :
    Urejena [(4, .H2g), (2, .O2g), (1, .CO2g), (2, .H2Og)] [(4, .H2Og), (1, .CH4g), (2, .O2g)] ∧
    (∀ f : Snov → ℝ, vsota [(4, .H2g), (2, .O2g), (1, .CO2g), (2, .H2Og)] f = vsota [(1, .CO2g), (4, .H2g)] f + vsota [(2, .O2g), (2, .H2Og)] f ∧
      vsota [(4, .H2Og), (1, .CH4g), (2, .O2g)] f = vsota [(1, .CH4g), (2, .H2Og)] f + vsota [(2, .O2g), (2, .H2Og)] f) ∧
    Urejena [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)] ∧ dH h [(4, .H2g), (2, .O2g), (1, .CO2g), (2, .H2Og)] [(4, .H2Og), (1, .CH4g), (2, .O2g)] = dH h [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)] := by
  obtain ⟨-, -, -, -, -, -, -, -, u, -⟩ := ur
  refine ⟨by intro e; cases e <;> norm_num [vsota, sestava], fun f => ?_, u, ?_⟩
  · simp only [vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; constructor <;> ring
  · simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; ring
/-- Primer 3: ΔH Sabatierjeve reakcije iz obeh danih enačb.
trditev: KEM-TEK-SS/termokemija#sabatier-entalpija
besedilo: »$\Delta H = -967{,}2 + 802{,}3 = -164{,}9\,\mathrm{kJ/mol}$.« -/
theorem sabatier_entalpija (h : Snov → ℝ) (h1 : dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] = -241.8) (h2 : dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)] = -802.3) :
    dH h [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)] = -967.2 + 802.3 ∧ dH h [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)] = -164.9 := by
  rw [(sabatier_obrazca h zero_le_one).1, h1, h2]; norm_num
example := sabatier_entalpija zgled ((iz tab).2.2.1) ((iz tab).2.2.2.2.2.2.2.1)
/-- Primer 3: množina CO₂ na dve decimalki; koeficient je 1.
trditev: KEM-TEK-SS/termokemija#sabatier-mnozina
besedilo: »Množina: $n(\mathrm{CO_2}) = \dfrac{1000}{44{,}01} \approx 22{,}72\,\mathrm{mol}$. Koeficient $\mathrm{CO_2}$ je 1, zato je to tudi množina reakcije.« -/
theorem sabatier_mnozina {n k : ℝ} (h : 1000 = n * 44.01) (hk : n = k * 1) : n = 1000 / 44.01 ∧ |n - 22.72| < 0.005 ∧ k = n := by
  have : n = 1000 / 44.01 := by rw [h]; field_simp
  exact ⟨this, by rw [this, abs_lt]; norm_num, by linarith⟩
example := sabatier_mnozina (n := 1000 / 44.01) (k := 1000 / 44.01) (by norm_num) (by norm_num)
/-- Primer 3: zmnožek zaokroženih vrednosti na desetinko 3746,5 (natančna množina da 3746,9).
trditev: KEM-TEK-SS/termokemija#sabatier-toplota
besedilo: »$Q = 22{,}72 \cdot 164{,}9 \approx 3746{,}5\,\mathrm{kJ}$.« -/
theorem sabatier_toplota : |22.72 * 164.9 - (3746.5 : ℝ)| < 0.05 ∧ |1000 / 44.01 * 164.9 - (3746.9 : ℝ)| < 0.05 := by
  constructor <;> rw [abs_lt] <;> norm_num
/-- Primer 3, odgovor: ΔH < 0 in 3,75 MJ za kilogram CO₂ (natančna množina).
trditev: KEM-TEK-SS/termokemija#sabatier-odgovor
besedilo: »reakcija je eksotermna, $\Delta H = -164{,}9\,\mathrm{kJ/mol}$; za kilogram $\mathrm{CO_2}$ mora hladilni sistem odvesti približno $3{,}75\,\mathrm{MJ}$.« -/
theorem sabatier_odgovor {h : Snov → ℝ} (t : Tabela h) {n : ℝ} (hn : 1000 = n * 44.01) : dH h [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)] < 0 ∧ dH h [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)] = -164.9 ∧
    |n * |dH h [(1, .CO2g), (4, .H2g)] [(1, .CH4g), (2, .H2Og)]| / 1000 - 3.75| < 0.005 := by
  have e := (iz t).2.2.2.2.2.2.2.2.1
  have k := abs_lt.1 (sabatier_mnozina hn (mul_one n).symm).2.1
  rw [e, abs_of_neg (by norm_num : (-164.9 : ℝ) < 0)]
  exact ⟨(by norm_num), rfl, by rw [abs_lt]; constructor <;> linarith⟩
example := sabatier_odgovor tab (n := 1000 / 44.01) (by norm_num)
/-- Primer 4: iz toplote kalorimetra, mase in ohranitve energije.
trditev: KEM-TEK-SS/termokemija#etanol-obrazci
besedilo: »$Q = C_\mathrm{kal}\,\Delta T$, $n = \dfrac{m}{M}$, $\Delta H = -\dfrac{Q}{n}$« -/
theorem etanol_obrazci {Q C T n m M d : ℝ} (hQ : C = Q / T) (hT : T ≠ 0) (hm : m = n * M) (hM : M ≠ 0) (hn : n ≠ 0)
    (energija : n * d + Q = 0) : Q = C * T ∧ n = m / M ∧ d = -(Q / n) :=
  ⟨by rw [hQ]; field_simp, by rw [hm]; field_simp, (entalpija_iz_toplote hn).1 energija⟩
example := etanol_obrazci (Q := 1) (C := 1) (T := 1) (n := 1) (m := 1) (M := 1) (d := -1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 4: toplota, ki jo sprejme kalorimeter.
trditev: KEM-TEK-SS/termokemija#etanol-toplota
besedilo: »Kalorimeter je sprejel $Q = 10{,}00 \cdot 2{,}970 = 29{,}70\,\mathrm{kJ}$.« -/
theorem etanol_toplota {Q : ℝ} (hQ : 10.00 = Q / 2.970) : Q = 10.00 * 2.970 ∧ Q = 29.70 := by
  rw [eq_div_iff (by norm_num)] at hQ; exact ⟨hQ.symm, by linarith⟩
example := etanol_toplota (Q := 29.7) (by norm_num)
/-- Primer 4: množina etanola na štiri veljavna mesta.
trditev: KEM-TEK-SS/termokemija#etanol-mnozina
besedilo: »Množina etanola: $n = \dfrac{1{,}000}{46{,}07} \approx 0{,}02171\,\mathrm{mol}$.« -/
theorem etanol_mnozina {n : ℝ} (h : 1.000 = n * 46.07) : n = 1.000 / 46.07 ∧ |n - 0.02171| < 0.000005 := by
  have : n = 1.000 / 46.07 := by rw [h]; field_simp
  exact ⟨this, by rw [this, abs_lt]; norm_num⟩
example := etanol_mnozina (n := 1 / 46.07) (by norm_num)
/-- Primer 4: ΔH na celo število, enako iz zaokrožene in iz natančne množine; ko kalorimeter toploto sprejme (Q > 0), je ΔH < 0.
trditev: KEM-TEK-SS/termokemija#etanol-entalpija
besedilo: »$\Delta H = -\dfrac{29{,}70\,\mathrm{kJ}}{0{,}02171\,\mathrm{mol}} \approx -1368\,\mathrm{kJ/mol}$. Predznak je minus, ker se je kalorimeter segrel: reakcija je toploto oddala.« -/
theorem etanol_entalpija {n d : ℝ} (h : 1.000 = n * 46.07) (energija : n * d + 29.70 = 0) :
    |-(29.70 / 0.02171) - (-1368 : ℝ)| < 0.5 ∧ |d - (-1368)| < 0.5 ∧ ∀ n' d' Q' : ℝ, 0 < n' → 0 < Q' → n' * d' + Q' = 0 → d' < 0 := by
  have e := (etanol_mnozina h).1
  have hd : d = -(29.70 * 46.07) := by rw [e] at energija; norm_num at energija ⊢; linarith
  refine ⟨by rw [abs_lt]; norm_num, by rw [hd, abs_lt]; norm_num, fun n' d' Q' a b c => ?_⟩
  by_contra hh; nlinarith [mul_nonneg a.le (not_lt.1 hh)]
example := (etanol_entalpija (n := 1 / 46.07) (d := -(29.70 * 46.07)) (by norm_num) (by norm_num)).2.2 1 (-1) 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: pri obratu z istim predznakom bi krog »gorenje, nato razkroj« oddal toploto; v resnici je vsota nič.
trditev: KEM-TEK-SS/termokemija#napaka-obrat
besedilo: »Kdor obrne enačbo in pusti $\Delta H$ negativen, trdi, da tudi razkroj vode sprosti toploto. To bi bil vir energije iz nič. Ob obratu vedno spremeni predznak.« -/
theorem napaka_obrat (h : Snov → ℝ) (r p : List (ℝ × Snov)) : dH h r p + dH h p r = 0 ∧
    (dH h r p < 0 → 0 < dH h p r ∧ 0 < -(dH h r p + dH h r p)) := by
  rw [obrat h r p]; exact ⟨by ring, fun k => ⟨by linarith, by linarith⟩⟩
example := (napaka_obrat zgled [(2, .H2g), (1, .O2g)] [(2, .H2Og)]).2 (by rw [(iz tab).1]; norm_num)
/-- Pogosta napaka: elementi v osnovni obliki imajo tvorbeno entalpijo 0.
trditev: KEM-TEK-SS/termokemija#napaka-elementi
besedilo: »Elementi v osnovni obliki ($\mathrm{O_2}$, $\mathrm{N_2}$) imajo $\Delta H_\mathrm{f} = 0$« -/
theorem napaka_elementi (h : Snov → ℝ) : tv h .O2g = 0 ∧ tv h .N2g = 0 := ⟨(nic h).1, (nic h).2.2.1⟩
/-- Pogosta napaka: tvorbeni entalpiji tekoče vode in pare se razlikujeta za 44,0 kJ/mol.
trditev: KEM-TEK-SS/termokemija#napaka-stanje
besedilo: »$\mathrm{H_2O(l)}$ in $\mathrm{H_2O(g)}$ se razlikujeta za $44{,}0\,\mathrm{kJ/mol}$.« -/
theorem napaka_stanje {h : Snov → ℝ} (t : Tabela h) : |tv h .H2Ol - tv h .H2Og| = 44.0 := by
  rw [t.vl, t.vg, abs_of_neg (by norm_num)]; norm_num
example := napaka_stanje tab
/-- Pogosta napaka: voda se segreje (ΔT > 0), zato je ΔH < 0; Q v J delimo s 1000, da je ΔH = −Q/(1000 n) v kJ/mol.
trditev: KEM-TEK-SS/termokemija#napaka-joule
besedilo: »Voda se segreje, torej je reakcija oddala toploto in je $\Delta H < 0$. $Q = m\,c\,\Delta T$ da rezultat v J, entalpije pa so v kJ/mol: deli s 1000.« -/
theorem napaka_joule {m c T n d : ℝ} (hm : 0 < m) (hc : 0 < c) (hT : 0 < T) (hn : 0 < n) (energija : n * (1000 * d) + m * c * T = 0) :
    d < 0 ∧ d = -(m * c * T / 1000 / n) := by
  have hq : 0 < m * c * T := by positivity
  have e : d = -(m * c * T / 1000 / n) := by field_simp; linarith
  exact ⟨by rw [e]; have : 0 < m * c * T / 1000 / n := by positivity
            linarith, e⟩
example := napaka_joule (m := 1000) (c := 1) (T := 1) (n := 1) (d := -1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Povzetek: predznak ΔH in smer toplote (ohranitev energije H_R = H_P + q).
trditev: KEM-TEK-SS/termokemija#povzetek-predznak
besedilo: »$\Delta H$ je razlika entalpij produktov in reaktantov; eksotermna reakcija ima $\Delta H < 0$, endotermna $\Delta H > 0$.« -/
theorem povzetek_predznak {HR HP q : ℝ} (energija : HR = HP + q) : HP - HR = -q ∧ (0 < q ↔ HP - HR < 0) ∧ (q < 0 ↔ 0 < HP - HR) :=
  ⟨by linarith, (predznak energija).2⟩
example := povzetek_predznak (HR := 3) (HP := 1) (q := 2) (by norm_num)
/-- Povzetek: množenje, obrat in agregatno stanje (1 mol tekoče vode ali pare).
trditev: KEM-TEK-SS/termokemija#povzetek-enacba
besedilo: »Termokemijska enačba velja za množine, kot so zapisane: pomnožena enačba pomnoži $\Delta H$, obrnjena spremeni predznak, agregatno stanje šteje.« -/
theorem povzetek_enacba {h : Snov → ℝ} (t : Tabela h) : (∀ k r p, dH h (krat k r) (krat k p) = k * dH h r p) ∧
    (∀ r p, dH h p r = -dH h r p) ∧ dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Ol)] ≠ dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] :=
  ⟨krat_dH h, obrat h, by rw [(iz t).2.2.2.1, (iz t).2.2.1]; norm_num⟩
example := povzetek_enacba tab
/-- Povzetek: toplota pri množini n snovi s koeficientom ν.
trditev: KEM-TEK-SS/termokemija#povzetek-toplota
besedilo: »Toplota pri dani množini snovi: $Q = \frac{n}{\nu}\,|\Delta H|$.« -/
theorem povzetek_toplota (h : Snov → ℝ) (r p : List (ℝ × Snov)) {k ν n : ℝ} (hk : 0 ≤ k) (hν : 0 < ν) (hn : n = k * ν) :
    |dH h (krat k r) (krat k p)| = n / ν * |dH h r p| := toplotaR h r p hk hν hn
example := povzetek_toplota zgled [(2, .H2g), (1, .O2g)] [(2, .H2Og)] (k := 1) (ν := 2) (n := 2) (by norm_num) (by norm_num) (by norm_num)
/-- Povzetek: ΔH iz tvorbenih entalpij, elementi so nič.
trditev: KEM-TEK-SS/termokemija#povzetek-tvorbene
besedilo: »$\Delta H = \sum \nu\,\Delta H_\mathrm{f}$ produktov minus reaktantov; elementi v osnovni obliki imajo nič.« -/
theorem povzetek_tvorbene (h : Snov → ℝ) (r p : List (ℝ × Snov)) (u : Urejena r p) : dH h r p = vsota p (tv h) - vsota r (tv h) ∧
    tv h .O2g = 0 ∧ tv h .H2g = 0 ∧ tv h .N2g = 0 ∧ tv h .Cs = 0 := by
  obtain ⟨a, b, c, d, -⟩ := nic h
  exact ⟨izTabele h r p u, a, b, c, d⟩
example := povzetek_tvorbene zgled [(2, .H2g), (1, .O2g)] [(2, .H2Og)] ur.1
/-- Povzetek: Hessov zakon.
trditev: KEM-TEK-SS/termokemija#povzetek-hess
besedilo: »Hessov zakon: entalpija je veličina stanja, zato je $\Delta H$ celotne reakcije vsota $\Delta H$ korakov.« -/
theorem povzetek_hess (h : Snov → ℝ) (s : ℕ → List (ℝ × Snov)) (n : ℕ) :
    dH h (s 0) (s n) = ∑ i ∈ Finset.range n, dH h (s i) (s (i + 1)) := (hess_koraki h s n).symm
/-- Povzetek: kalorimetrija z vodo ali s celotnim kalorimetrom (C_kal = Q/ΔT iz umeritve).
trditev: KEM-TEK-SS/termokemija#povzetek-kalorimetrija
besedilo: »Kalorimetrija: $Q = m\,c\,\Delta T$ ali $Q = C_\mathrm{kal}\,\Delta T$, nato $\Delta H = -\frac{Q}{n}$.« -/
theorem povzetek_kalorimetrija (Q : ℝ → ℝ → ℝ) (h1 : ∀ a m T, Q (a * m) T = a * Q m T) (h2 : ∀ a m T, Q m (a * T) = a * Q m T)
    {n d q : ℝ} (hn : n ≠ 0) (energija : n * d + q = 0) :
    (∃ c, ∀ m T, Q m T = m * c * T) ∧ (∀ m, ∃ C, ∀ T, Q m T = C * T) ∧ d = -(q / n) := by
  obtain ⟨c, hc, -⟩ := toplota_vode Q h1 h2
  exact ⟨⟨c, hc⟩, fun m => ⟨m * c, hc m⟩, (entalpija_iz_toplote hn).1 energija⟩
example := povzetek_kalorimetrija (fun m T => m * T) (fun _ _ _ => by ring) (fun _ _ _ => by ring) (n := 1) (d := -1) (q := 1) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz: entalpija je veličina stanja, vmesno stanje ne vpliva na vsoto.
trditev: KEM-TEK-SS/termokemija#kviz-pot
besedilo: »entalpija je veličina stanja, zato je pot nepomembna (Hessov zakon).« -/
theorem kviz_pot (h : Snov → ℝ) (r p v v' : List (ℝ × Snov)) : dH h r v + dH h v p = dH h r v' + dH h v' p := by unfold dH; ring
/-- Kviz: para ima 44,0 kJ/mol več entalpije kot tekočina.
trditev: KEM-TEK-SS/termokemija#kviz-para
besedilo: »Para ima več entalpije kot tekočina; razlika je $44{,}0\,\mathrm{kJ/mol}$.« -/
theorem kviz_para {h : Snov → ℝ} (t : Tabela h) : h .H2Ol < h .H2Og ∧ h .H2Og - h .H2Ol = 44.0 := by
  have := (kondenzacija t).2
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at this
  constructor <;> linarith
example := kviz_para tab
/-- Kviz: podvojena enačba ima dvakrat večji ΔH (in ne istega, razen pri ΔH = 0).
trditev: KEM-TEK-SS/termokemija#kviz-podvojena
besedilo: »Podvojena enačba opisuje dvakrat več snovi, zato je $\Delta H$ dvakrat večja.« -/
theorem kviz_podvojena (h : Snov → ℝ) (r p : List (ℝ × Snov)) : dH h (krat 2 r) (krat 2 p) = 2 * dH h r p ∧
    (dH h (krat 2 r) (krat 2 p) = dH h r p ↔ dH h r p = 0) := by
  rw [krat_dH]; exact ⟨rfl, ⟨fun k => by linarith, fun k => by linarith⟩⟩
/-- Kviz: obrnjena reakcija ima enako razliko entalpij po velikosti in nasproten predznak.
trditev: KEM-TEK-SS/termokemija#kviz-obrnjena
besedilo: »Obrnjena reakcija je pot nazaj med istima stanjema: enaka razlika entalpij, nasproten predznak.« -/
theorem kviz_obrnjena (h : Snov → ℝ) (r p : List (ℝ × Snov)) : |dH h p r| = |dH h r p| ∧ dH h p r = -dH h r p := by
  rw [obrat h r p, abs_neg]; exact ⟨rfl, rfl⟩
/-- Kviz: na mol da metan več toplote kot vodik.
trditev: KEM-TEK-SS/termokemija#kviz-na-mol
besedilo: »Na mol da metan več ($802{,}3$ proti $241{,}8\,\mathrm{kJ}$), saj zgori v več produktov.« -/
theorem kviz_na_mol {h : Snov → ℝ} (t : Tabela h) : -dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)] = 802.3 ∧ -dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] = 241.8 ∧ -dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] < -dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)] := by
  rw [(iz t).2.2.2.2.2.2.2.1, (iz t).2.2.1]; norm_num
example := kviz_na_mol tab
/-- Kviz: na gram da vodik več toplote kot metan.
trditev: KEM-TEK-SS/termokemija#kviz-ogljik
besedilo: »na gram dobiš $50{,}0\,\mathrm{kJ}$ pri metanu in $119{,}9\,\mathrm{kJ}$ pri vodiku.« -/
theorem kviz_ogljik {h : Snov → ℝ} (t : Tabela h) : |-dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)] / 16.04 - 50.0| < 0.05 ∧ |-dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] / 2.016 - 119.9| < 0.05 ∧
    -dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Og)] / 16.04 < -dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Og)] / 2.016 := by
  rw [(iz t).2.2.2.2.2.2.2.1, (iz t).2.2.1]
  exact ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, (by norm_num)⟩
example := kviz_ogljik tab
/-- Kviz: vrednosti na gram, na desetinko.
trditev: KEM-TEK-SS/termokemija#kviz-na-gram
besedilo: »Na gram: vodik $\frac{241{,}8}{2{,}016} \approx 119{,}9\,\mathrm{kJ/g}$, metan $\frac{802{,}3}{16{,}04} \approx 50{,}0\,\mathrm{kJ/g}$.« -/
theorem kviz_na_gram : |241.8 / 2.016 - (119.9 : ℝ)| < 0.05 ∧ |802.3 / 16.04 - (50.0 : ℝ)| < 0.05 := by
  constructor <;> rw [abs_lt] <;> norm_num
/-- Kviz: prispevek dušika je nič, korak 1 je pravilen.
trditev: KEM-TEK-SS/termokemija#kviz-dusik
besedilo: »Dušik je element v osnovni obliki, zato je njegova tvorbena entalpija res nič.« -/
theorem kviz_dusik {h : Snov → ℝ} (t : Tabela h) : tv h .N2g = 0 ∧ vsota [(1, .N2g), (2, .H2Og)] (tv h) = 2 * (-241.8) + 0 ∧
    (2 * (-241.8) + 0 : ℝ) = -483.6 := by
  have n := (nic h).2.2.1
  refine ⟨n, ?_, (by norm_num)⟩; norm_num [vsota, n, t.vg]
example := kviz_dusik tab
/-- Kviz: prispevek kisika je nič, korak 2 je pravilen.
trditev: KEM-TEK-SS/termokemija#kviz-kisik
besedilo: »Tudi $\mathrm{O_2}$ je element v osnovni obliki, njegov prispevek je nič.« -/
theorem kviz_kisik {h : Snov → ℝ} (t : Tabela h) : tv h .O2g = 0 ∧ vsota [(1, .N2H4l), (1, .O2g)] (tv h) = 50.6 := by
  have n := (nic h).1
  refine ⟨n, ?_⟩; norm_num [vsota, n, t.hi]
example := kviz_kisik tab
/-- Kviz: vsota produktov in reaktantov (−433,0) ni reakcijska entalpija.
trditev: KEM-TEK-SS/termokemija#kviz-sestevanje
besedilo: »Seštevanje produktov in reaktantov je napaka: sprememba je končno minus začetno.« -/
theorem kviz_sestevanje {h : Snov → ℝ} (t : Tabela h) : (-483.6 + 50.6 : ℝ) = -433.0 ∧ dH h [(1, .N2H4l), (1, .O2g)] [(1, .N2g), (2, .H2Og)] ≠ -483.6 + 50.6 ∧
    ∀ r p, dH h r p = vsota p h - vsota r h := ⟨(by norm_num), by rw [(iz t).2.2.2.2.2.2.2.2.2.1]; norm_num, fun _ _ => rfl⟩
example := kviz_sestevanje tab
/-- Kviz: pravilna reakcijska entalpija gorenja hidrazina (urejena enačba).
trditev: KEM-TEK-SS/termokemija#kviz-hidrazin
besedilo: »Pravilno je $\Delta H = -483{,}6 - 50{,}6 = -534{,}2\,\mathrm{kJ/mol}$.« -/
theorem kviz_hidrazin {h : Snov → ℝ} (t : Tabela h) : Urejena [(1, .N2H4l), (1, .O2g)] [(1, .N2g), (2, .H2Og)] ∧ dH h [(1, .N2H4l), (1, .O2g)] [(1, .N2g), (2, .H2Og)] = -483.6 - 50.6 ∧ dH h [(1, .N2H4l), (1, .O2g)] [(1, .N2g), (2, .H2Og)] = -534.2 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, u, -⟩ := ur
  have e := (iz t).2.2.2.2.2.2.2.2.2.1
  exact ⟨u, by rw [e]; norm_num, e⟩
example := kviz_hidrazin tab
/-- Kviz: raven CO₂ je pod ravnjo CO + ½ O₂, zato je ΔH pozitiven in ne −566.
trditev: KEM-TEK-SS/termokemija#kviz-mars-predznak
besedilo: »Reakcija gre iz spodnje ravni ($\mathrm{CO_2}$) navzgor, zato je endotermna in ima pozitiven predznak.« -/
theorem kviz_mars_predznak {h : Snov → ℝ} (t : Tabela h) : tv h .CO2g < tv h .COg + 1 / 2 * tv h .O2g ∧ 0 < dH h [(2, .CO2g)] [(2, .COg), (1, .O2g)] ∧ dH h [(2, .CO2g)] [(2, .COg), (1, .O2g)] ≠ -566 := by
  rw [(iz t).2.2.2.2.2.2.2.2.2.2.1, t.co2, t.co, (nic h).1]; norm_num
example := kviz_mars_predznak tab
/-- Kviz: 283 je vrednost za 1 mol CO₂, za 2 mol je dvakratnik.
trditev: KEM-TEK-SS/termokemija#kviz-mars-en-mol
besedilo: »To je razlika za 1 mol $\mathrm{CO_2}$. V enačbi sta 2 mol, zato vrednost podvoji.« -/
theorem kviz_mars_en_mol {h : Snov → ℝ} (t : Tabela h) : dH h [(1, .CO2g)] [(1, .COg), (1 / 2, .O2g)] = 283 ∧ dH h [(2, .CO2g)] [(2, .COg), (1, .O2g)] = 2 * dH h [(1, .CO2g)] [(1, .COg), (1 / 2, .O2g)] ∧ dH h [(2, .CO2g)] [(2, .COg), (1, .O2g)] ≠ 283 := by
  rw [(iz t).2.2.2.2.2.2.2.2.2.2.1, (iz t).2.2.2.2.2.2.2.2.2.2.2]; norm_num
example := kviz_mars_en_mol tab
/-- Kviz: −283 je vrednost obrnjene reakcije za 1 mol; pravi ΔH je njen −2-kratnik in pozitiven.
trditev: KEM-TEK-SS/termokemija#kviz-mars-dvojna
besedilo: »Pozabil si podvojiti in obrniti predznak: pot navzgor je endotermna.« -/
theorem kviz_mars_dvojna {h : Snov → ℝ} (t : Tabela h) : dH h [(1, .COg), (1 / 2, .O2g)] [(1, .CO2g)] = -283 ∧ dH h [(2, .CO2g)] [(2, .COg), (1, .O2g)] = -2 * dH h [(1, .COg), (1 / 2, .O2g)] [(1, .CO2g)] ∧ 0 < dH h [(1, .CO2g)] [(1, .COg), (1 / 2, .O2g)] := by
  rw [obrat h [(1, .CO2g)] [(1, .COg), (1 / 2, .O2g)], (iz t).2.2.2.2.2.2.2.2.2.2.1, (iz t).2.2.2.2.2.2.2.2.2.2.2]; norm_num
example := kviz_mars_dvojna tab
/-- Kviz: 393,5 je ΔH razkroja CO₂ do elementov, ne do CO.
trditev: KEM-TEK-SS/termokemija#kviz-mars-elementi
besedilo: »To je razlika do elementov, ne do $\mathrm{CO}$.« -/
theorem kviz_mars_elementi {h : Snov → ℝ} (t : Tabela h) : dH h [(1, .CO2g)] [(1, .Cs), (1, .O2g)] = 393.5 ∧ dH h [(1, .CO2g)] [(1, .COg), (1 / 2, .O2g)] ≠ 393.5 := by
  have u : Urejena [(1, .CO2g)] [(1, .Cs), (1, .O2g)] := by intro e; cases e <;> norm_num [vsota, sestava]
  obtain ⟨n1, -, -, n4, -⟩ := nic h
  refine ⟨?_, by rw [(iz t).2.2.2.2.2.2.2.2.2.2.2]; norm_num⟩
  rw [izTabele h _ _ u]; norm_num [vsota, n1, n4, t.co2]
example := kviz_mars_elementi tab
/-- Kviz: reakcijska entalpija iz ravni diagrama, za 1 in za 2 mol.
trditev: KEM-TEK-SS/termokemija#kviz-mars
besedilo: »Za 1 mol: $-110{,}5 - (-393{,}5) = +283{,}0\,\mathrm{kJ/mol}$. Za 2 mol $\mathrm{CO_2}$: $+566\,\mathrm{kJ/mol}$.« -/
theorem kviz_mars {h : Snov → ℝ} (t : Tabela h) : Urejena [(2, .CO2g)] [(2, .COg), (1, .O2g)] ∧ dH h [(1, .CO2g)] [(1, .COg), (1 / 2, .O2g)] = -110.5 - (-393.5) ∧ dH h [(1, .CO2g)] [(1, .COg), (1 / 2, .O2g)] = 283.0 ∧ dH h [(2, .CO2g)] [(2, .COg), (1, .O2g)] = 566 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, u, -⟩ := ur
  have e := (iz t).2.2.2.2.2.2.2.2.2.2.2
  exact ⟨u, by rw [e]; norm_num, e, (iz t).2.2.2.2.2.2.2.2.2.2.1⟩
example := kviz_mars tab
/-- pomozno -/
theorem magnezij {n m : ℝ} (h : n * (-352.9) + 250 * 4.18 * 60 / 1000 = 0) (hm : m = n * 24.31) : n = 62.7 / 352.9 ∧ m = 62.7 / 352.9 * 24.31 := by
  have : n = 62.7 / 352.9 := by rw [eq_div_iff (by norm_num)]; norm_num at h ⊢; linarith
  exact ⟨this, by rw [hm, this]⟩
/-- Kviz: 0,178 je množina magnezija, ne masa.
trditev: KEM-TEK-SS/termokemija#kviz-mnozina
besedilo: »To je množina magnezija v mol. Pomnoži še z molsko maso.« -/
theorem kviz_mnozina {n m : ℝ} (h : n * (-352.9) + 250 * 4.18 * 60 / 1000 = 0) (hm : m = n * 24.31) : |n - 0.178| < 0.0005 ∧ m = n * 24.31 ∧ m ≠ n := by
  obtain ⟨a, b⟩ := magnezij h hm
  exact ⟨by rw [a, abs_lt]; norm_num, hm, by rw [a, b]; norm_num⟩
example := kviz_mnozina (n := 62.7 / 352.9) (m := 62.7 / 352.9 * 24.31) (by norm_num) (by norm_num)
/-- Kviz: brez pretvorbe v kJ bi dobil 4319 g, tisočkrat preveč.
trditev: KEM-TEK-SS/termokemija#kviz-pretvorba
besedilo: »$Q$ je bil v J, entalpija pa v kJ/mol. Pred deljenjem pretvori $62\,700\,\mathrm{J} = 62{,}7\,\mathrm{kJ}$.« -/
theorem kviz_pretvorba {n m : ℝ} (h : n * (-352.9) + 250 * 4.18 * 60 / 1000 = 0) (hm : m = n * 24.31) : (62700 / 1000 : ℝ) = 62.7 ∧
    |62700 / 352.9 * 24.31 - (4319 : ℝ)| < 0.5 ∧ 62700 / 352.9 * 24.31 = 1000 * m := by
  obtain ⟨a, b⟩ := magnezij h hm
  exact ⟨(by norm_num), by rw [abs_lt]; norm_num, by rw [b]; norm_num⟩
example := kviz_pretvorba (n := 62.7 / 352.9) (m := 62.7 / 352.9 * 24.31) (by norm_num) (by norm_num)
/-- Kviz: enačba je urejena; toplota, množina in masa magnezija (zaokroženi koraki in natančen izid).
trditev: KEM-TEK-SS/termokemija#kviz-magnezij
besedilo: »$Q = 250 \cdot 4{,}18 \cdot 60 = 62\,700\,\mathrm{J} = 62{,}7\,\mathrm{kJ}$; $n = \frac{62{,}7}{352{,}9} \approx 0{,}1777\,\mathrm{mol}$; $m = 0{,}1777 \cdot 24{,}31 \approx 4{,}32\,\mathrm{g}$.« -/
theorem kviz_magnezij {n m : ℝ} (h : n * (-352.9) + 250 * 4.18 * 60 / 1000 = 0) (hm : m = n * 24.31) : Urejena [(1, .Mgs), (2, .H2Ol)] [(1, .MgOH2s), (1, .H2g)] ∧
    (250 * 4.18 * 60 : ℝ) = 62700 ∧ (62700 / 1000 : ℝ) = 62.7 ∧ n = 62.7 / 352.9 ∧ |n - 0.1777| < 0.00005 ∧
    |0.1777 * 24.31 - (4.32 : ℝ)| < 0.005 ∧ |m - 4.32| < 0.005 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, u⟩ := ur
  obtain ⟨a, b⟩ := magnezij h hm
  exact ⟨u, (by norm_num), (by norm_num), a, by rw [a, abs_lt]; norm_num, by rw [abs_lt]; norm_num, by rw [b, abs_lt]; norm_num⟩
example := kviz_magnezij (n := 62.7 / 352.9) (m := 62.7 / 352.9 * 24.31) (by norm_num) (by norm_num)

end Evklid.Lekcije.KEM_TEK_SS.Termokemija
