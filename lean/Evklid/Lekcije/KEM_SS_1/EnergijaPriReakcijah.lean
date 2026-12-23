/-
vir: content/lessons/KEM-SS-1/energija-pri-reakcijah.md
sha256: c8dffb60d2f934b8179e6e4ed09214202c0451437d35fdbc0ef02fdcfa2eda91
Model: količine so realna števila v enotah lekcije (n v mol, m v g, M v g/mol, energije v kJ); enote so izpuščene.
Snov je element tipa `Snov` (z agregatnim stanjem) s sestavo `sestava : Snov → El → ℕ`; stran enačbe je seznam parov
(koeficient, snov), `Urejena` pomeni enako število atomov vsakega elementa na obeh straneh. `h s` je entalpija 1 mol snovi s,
`dH h r p` = H(produkti) − H(reaktanti) za množine iz koeficientov. Standardna tvorbena entalpija `tv h s` je entalpija snovi,
zmanjšana za entalpijo elementov v standardnem stanju, iz katerih nastane 1 mol snovi. `toplota n ν ΔH` = n/ν · |ΔH|.
Naravni zakon v predpostavkah: ohranitev energije (H(reaktanti) = H(produkti) + oddana toplota q; q < 0 pomeni sprejeto).
Vrednosti ΔH, tvorbenih entalpij, energij vezi in molskih mas so podatki lekcije.
Ni v Leanu: katere reakcije so eksotermne ali endotermne v naravi, aktivacijska energija, vžig, katalizator in simulacija
(izkustvena dejstva in opisi); definiciji entalpije in ΔH ter standardnih pogojev same po sebi; da je ΔH pri stalnem tlaku enak
izmenjani toploti (definicija entalpije); besedilo nalog in podatki (tudi vrstica z ΔH = +26 kJ, ki vsebuje vprašanje); uvod o
bateriji in Primer 4 kot zgodba (račun je dokazan); risbi; da je ujemanje ocene iz energij vezi »lepo« (dokazana je razlika 2 kJ).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_1.EnergijaPriReakcijah

/-- Elementi, ki nastopajo v enačbah lekcije. -/
inductive El | H | C | N | O
  deriving DecidableEq

instance : Fintype El := ⟨{.H, .C, .N, .O}, by intro x; cases x <;> decide⟩

/-- Snovi iz enačb lekcije, z agregatnim stanjem. -/
inductive Snov | H2g | O2g | N2g | grafit | H2Og | H2Ol | CH4g | CO2g | glukoza | NH3g | etanol

/-- Število atomov elementa v enem delcu snovi. -/
def sestava : Snov → El → ℕ
  | .H2g, .H => 2
  | .O2g, .O => 2
  | .N2g, .N => 2
  | .grafit, .C => 1
  | .H2Og, .H => 2
  | .H2Og, .O => 1
  | .H2Ol, .H => 2
  | .H2Ol, .O => 1
  | .CH4g, .C => 1
  | .CH4g, .H => 4
  | .CO2g, .C => 1
  | .CO2g, .O => 2
  | .glukoza, .C => 6
  | .glukoza, .H => 12
  | .glukoza, .O => 6
  | .NH3g, .N => 1
  | .NH3g, .H => 3
  | .etanol, .C => 2
  | .etanol, .H => 6
  | .etanol, .O => 1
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
  | .C => h .grafit

/-- Standardna tvorbena entalpija: entalpija 1 mol snovi minus entalpija elementov, iz katerih nastane. -/
noncomputable def tv (h : Snov → ℝ) (s : Snov) : ℝ := h s - ∑ e, (sestava s e : ℝ) * naAtom h e

/-- Toplota, ki jo reakcija odda ali sprejme, za množino n snovi s koeficientom ν. -/
noncomputable def toplota (n ν d : ℝ) : ℝ := n / ν * |d|

/-- Vse množine v enačbi pomnožene s k (reakcija poteče »k-krat«). -/
noncomputable def krat (k : ℝ) (l : List (ℝ × Snov)) : List (ℝ × Snov) := l.map fun p => (k * p.1, p.2)

/-- Vsota po elementih, razpisana.
pomozno -/
theorem vsota_el (f : El → ℝ) : ∑ e, f e = f .H + f .C + f .N + f .O := by
  change ∑ e ∈ ({.H, .C, .N, .O} : Finset El), f e = _
  rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_insert (by decide),
    Finset.sum_singleton]
  ring

/-- Tvorbena entalpija, razpisana po elementih.
pomozno -/
theorem tv_razpis (h : Snov → ℝ) (s : Snov) : tv h s = h s - (sestava s .H * (h .H2g / 2) +
    sestava s .C * h .grafit + sestava s .N * (h .N2g / 2) + sestava s .O * (h .O2g / 2)) := by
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

/-- Entalpije za zglede: elementi 0, spojine tvorbene entalpije iz lekcije (vodna para −242, NH₃ −46). -/
noncomputable def zgled : Snov → ℝ
  | .H2Og => -242
  | .H2Ol => -285.8
  | .CH4g => -74.8
  | .CO2g => -393.5
  | .glukoza => -1273.3
  | .NH3g => -46
  | .etanol => -277
  | _ => 0

/-- V entalpijah `zgled` so elementi 0, zato so tvorbene entalpije kar vrednosti `zgled`.
pomozno -/
theorem zgled_tv (s : Snov) : tv zgled s = zgled s := by
  rw [tv_razpis]
  norm_num [zgled]

/-- Zgled z zaokroženo vrednostjo za tekočo vodo (−572 kJ za 2 mol). -/
noncomputable def zgled2 : Snov → ℝ
  | .H2Og => -242
  | .H2Ol => -286
  | _ => 0

/-! ## Razlaga: predznak ΔH -/

/-- Razlaga 4: iz ohranitve energije H_R = H_P + q (q je toplota, ki jo sistem odda okolici) sledi: reakcija odda toploto natanko
tedaj, ko imajo produkti manj entalpije, natanko tedaj, ko je ΔH < 0; toploto sprejme natanko tedaj, ko je ΔH > 0.
trditev: KEM-SS-1/energija-pri-reakcijah#predznak
besedilo: »Pri eksotermni reakciji imajo produkti manj entalpije kot reaktanti, razlika je šla v okolico. Zato je $\Delta H < 0$. Pri endotermni reakciji imajo produkti več entalpije, zato je $\Delta H > 0$. Predznak torej opisuje sistem: minus pomeni, da je sistem energijo izgubil.« -/
theorem predznak (HR HP q : ℝ) (energija : HR = HP + q) :
    (0 < q ↔ HP < HR) ∧ (0 < q ↔ HP - HR < 0) ∧ (q < 0 ↔ HR < HP) ∧ (q < 0 ↔ 0 < HP - HR) ∧
      q = -(HP - HR) := by
  subst energija
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · constructor <;> intro <;> linarith
  · constructor <;> intro <;> linarith
  · constructor <;> intro <;> linarith
  · constructor <;> intro <;> linarith
  · ring

example := predznak 10 4 6 (by norm_num)

/-- Razlaga 4, preveri: ΔH = +178 kJ, zato je H(produkti) za 178 kJ višje od H(reaktanti).
trditev: KEM-SS-1/energija-pri-reakcijah#apnenec
besedilo: »*Odgovor: višje, ker je $\Delta H$ pozitiven.*« -/
theorem apnenec (HR HP : ℝ) (h : HP - HR = 178) : HR < HP ∧ HP = HR + 178 := by
  constructor <;> linarith

example := apnenec 0 178 (by norm_num)

/-! ## Razlaga: termokemijska enačba in toplota -/

/-- Razlaga 5: če je ΔH enačbe 2 H₂ + O₂ → 2 H₂O(g) enak −484 kJ, odda 2 mol H₂ z 1 mol O₂ 484 kJ, dvakratne množine pa
dvakrat toliko, 968 kJ (oddana toplota je −ΔH).
trditev: KEM-SS-1/energija-pri-reakcijah#dvakrat-toliko
besedilo: »Ta vrednost velja za **množine, ki jih kažejo koeficienti**: ko $2\,\mathrm{mol}$ vodika zgorita z $1\,\mathrm{mol}$ kisika, se sprosti $484\,\mathrm{kJ}$. Če zgori dvakrat toliko, se sprosti dvakrat toliko toplote.« -/
theorem dvakrat_toliko (h : Snov → ℝ) (d : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] = -484) :
    -dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] = 484 ∧
      -dH h [(2 * 2, .H2g), (2 * 1, .O2g)] [(2 * 2, .H2Og)] = 2 * 484 := by
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at d ⊢
  constructor <;> linarith

example := dvakrat_toliko zgled (by norm_num [dH, vsota, zgled])

/-- Razlaga 5: obrazec za toploto. Če reakcija r → p poteče k-krat in ima snov v enačbi koeficient ν > 0, se je pretvori
n = k·ν; sprememba entalpije je potem po velikosti Q = (n/ν)·|ΔH|.
trditev: KEM-SS-1/energija-pri-reakcijah#toplota
besedilo: »$$Q = \frac{n}{\nu} \cdot |\Delta H|$$« -/
theorem toplota_za_mnozino (h : Snov → ℝ) (r p : List (ℝ × Snov)) (k ν n : ℝ) (hk : 0 ≤ k) (hν : 0 < ν)
    (hn : n = k * ν) : |dH h (krat k r) (krat k p)| = n / ν * |dH h r p| := by
  rw [dH, vsota_krat, vsota_krat, ← mul_sub, abs_mul, abs_of_nonneg hk, hn, mul_div_cancel_right₀ _ hν.ne', dH]

example := toplota_za_mnozino zgled [(2, .H2g), (1, .O2g)] [(2, .H2Og)] 2 2 4 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5, preveri: 4 mol H₂ z 2 mol O₂ odda 4/2 · 484 = 968 kJ.
trditev: KEM-SS-1/energija-pri-reakcijah#stirje-moli
besedilo: »*Odgovor: $Q = \frac{4}{2} \cdot 484\,\mathrm{kJ} = 968\,\mathrm{kJ}$.*« -/
theorem stirje_moli (h : Snov → ℝ) (d : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] = -484) :
    -dH h [(4, .H2g), (2, .O2g)] [(4, .H2Og)] = 4 / 2 * 484 ∧ toplota 4 2 (-484) = 4 / 2 * 484 ∧
      (4 : ℝ) / 2 * 484 = 968 := by
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at d ⊢
  refine ⟨by linarith, ?_, by norm_num⟩
  rw [toplota, abs_neg, abs_of_pos (by norm_num)]

example := stirje_moli zgled (by norm_num [dH, vsota, zgled])

/-- Razlaga 5 (postaja): pri nastanku tekoče vode se sprosti več kot pri pari natanko za toploto utekočinjenja 2 mol pare.
trditev: KEM-SS-1/energija-pri-reakcijah#tekoca-voda-vec
besedilo: »Za nastanek **tekoče** vode iz vodika in kisika je $\Delta H = -572\,\mathrm{kJ}$ (več kot pri pari, ker se sprosti še toplota utekočinjenja).« -/
theorem tekoca_voda_vec (h : Snov → ℝ) (dl : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = -572)
    (dg : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] = -484) :
    -dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] =
      -dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] + -dH h [(2, .H2Og)] [(2, .H2Ol)] ∧
      0 < -dH h [(2, .H2Og)] [(2, .H2Ol)] := by
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at dl dg ⊢
  constructor <;> linarith

example := tekoca_voda_vec zgled2 (by norm_num [dH, vsota, zgled2]) (by norm_num [dH, vsota, zgled2])

/-- Povzetek: obratna reakcija ima nasprotni ΔH (za vsako reakcijo).
trditev: KEM-SS-1/energija-pri-reakcijah#obratna-splosno
besedilo: »Obratna reakcija ima nasprotni predznak $\Delta H$.« -/
theorem obratna_splosno (h : Snov → ℝ) (r p : List (ℝ × Snov)) : dH h p r = -dH h r p := by
  rw [dH, dH, neg_sub]

/-- Razlaga 5: elektroliza ima ΔH = +572 kJ; krog »razkroj, nato gorenje« ima skupaj ΔH = 0. Če bi razkroj potreboval le
a < 572 kJ, bi krog oddal 572 − a > 0 iz nič.
trditev: KEM-SS-1/energija-pri-reakcijah#obratna-voda
besedilo: »$\Delta H = +572\,\mathrm{kJ}$. Obratna reakcija ima enako velik $\Delta H$ z nasprotnim predznakom. Če bi razkroj vode potreboval manj energije, kot se je sprosti pri njenem nastanku, bi s krogom »razkroj, nato gorenje« dobivali energijo iz nič.« -/
theorem obratna_voda (h : Snov → ℝ) (d : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = -572) :
    dH h [(2, .H2Ol)] [(2, .H2g), (1, .O2g)] = 572 ∧
      (∀ r p, |dH h p r| = |dH h r p| ∧ dH h p r = -dH h r p ∧ dH h r p + dH h p r = 0) ∧
      ∀ a : ℝ, a < 572 → 0 < -dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] - a := by
  refine ⟨by rw [obratna_splosno, d]; norm_num, fun r p => ?_, fun a ha => by rw [d]; linarith⟩
  rw [obratna_splosno h r p, abs_neg]
  exact ⟨rfl, rfl, by ring⟩

example := obratna_voda zgled2 (by norm_num [dH, vsota, zgled2])

/-! ## Razlaga: tvorbena entalpija -/

/-- Razlaga 7: 1 mol vode iz H₂ in O₂ je urejen le s koeficientoma 1 in 1/2; ΔH te enačbe je tvorbena entalpija vode.
trditev: KEM-SS-1/energija-pri-reakcijah#polovicni-koeficient
besedilo: »Polovični koeficient je tu pravilen: produkt mora biti natanko $1\,\mathrm{mol}$, reaktanti pa samo elementi v standardnem stanju.« -/
theorem polovicni_koeficient (a b : ℝ) (h : Snov → ℝ) :
    (Urejena [(a, .H2g), (b, .O2g)] [(1, .H2Ol)] ↔ a = 1 ∧ b = 1 / 2) ∧
      dH h [(1, .H2g), (1 / 2, .O2g)] [(1, .H2Ol)] = tv h .H2Ol := by
  constructor
  · constructor
    · intro u
      have u1 := u .H
      have u2 := u .O
      norm_num [vsota, sestava] at u1 u2
      constructor <;> linarith
    · rintro ⟨rfl, rfl⟩ e
      cases e <;> norm_num [vsota, sestava]
  · rw [tv_razpis]
    norm_num [dH, vsota, sestava]
    ring

/-- Razlaga 7: elementi v standardnem stanju imajo tvorbeno entalpijo 0; iz O₂ nastane O₂, sprememba je 0.
trditev: KEM-SS-1/energija-pri-reakcijah#element-nic
besedilo: »Za **element v standardnem stanju** je $\Delta H_\mathrm{tv}^\circ = 0$: iz $\mathrm{O_2(g)}$ nastane $\mathrm{O_2(g)}$, nič se ne spremeni.« -/
theorem element_nic (h : Snov → ℝ) :
    tv h .O2g = 0 ∧ tv h .H2g = 0 ∧ tv h .N2g = 0 ∧ tv h .grafit = 0 ∧ dH h [(1, .O2g)] [(1, .O2g)] = 0 := by
  refine ⟨?_, ?_, ?_, ?_, by simp [dH]⟩ <;> rw [tv_razpis] <;> norm_num [sestava] <;> ring

/-- Razlaga 7: ΔH za 2 H₂ + O₂ → 2 H₂O(l) je dvakratnik tvorbene entalpije vode, −571,6, zaokroženo na cele −572.
trditev: KEM-SS-1/energija-pri-reakcijah#dvakratnik
besedilo: »Njena reakcijska entalpija je dvakratnik tvorbene: $2 \cdot (-285{,}8) = -571{,}6$, torej $-571{,}6\,\mathrm{kJ}$, zaokroženo $-572\,\mathrm{kJ}$ kot zgoraj.« -/
theorem dvakratnik (h : Snov → ℝ) (v : tv h .H2Ol = -285.8) :
    dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = 2 * tv h .H2Ol ∧
      dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = -571.6 ∧ |(-571.6 : ℝ) - (-572)| < 0.5 := by
  have e : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = 2 * tv h .H2Ol := by
    rw [tv_razpis]
    norm_num [dH, vsota, sestava]
    ring
  refine ⟨e, by rw [e, v]; norm_num, by norm_num [abs_of_pos]⟩

example := dvakratnik zgled (by rw [zgled_tv]; rfl)

/-- Razlaga 7: za vsako urejeno enačbo je reakcijska entalpija vsota ν·ΔH_tv produktov minus vsota ν·ΔH_tv reaktantov
(prispevek elementov se zaradi ohranitve atomov odšteje).
trditev: KEM-SS-1/energija-pri-reakcijah#iz-tabele
besedilo: »$$\begin{aligned} \Delta H_\mathrm{r}^\circ = {} & \sum \nu\,\Delta H_\mathrm{tv}^\circ(\text{produkti}) \\ & - \sum \nu\,\Delta H_\mathrm{tv}^\circ(\text{reaktanti}) \end{aligned}$$« -/
theorem iz_tabele (h : Snov → ℝ) (r p : List (ℝ × Snov)) (u : Urejena r p) :
    dH h r p = vsota p (tv h) - vsota r (tv h) := by
  rw [vsota_tv, vsota_tv, Finset.sum_congr rfl fun e _ => congrArg (· * naAtom h e) (u e), dH]
  ring

/-! ## Primera 1 in 2 -/

/-- Primer 1, formula: iz m = n·M in n = k·ν (reakcija poteče k-krat) sta n = m/M in Q = |k·ΔH| = (n/ν)·|ΔH|.
trditev: KEM-SS-1/energija-pri-reakcijah#formula-masa
besedilo: »$n = \dfrac{m}{M}$, nato $Q = \dfrac{n}{\nu} \cdot |\Delta H|$« -/
theorem formula_masa (m M n ν k d : ℝ) (hM : 0 < M) (hν : 0 < ν) (hk : 0 ≤ k) (hm : m = n * M) (hn : n = k * ν) :
    n = m / M ∧ |k * d| = n / ν * |d| ∧ |k * d| = m / M / ν * |d| := by
  have e : m / M = n := by rw [hm, mul_div_cancel_right₀ _ hM.ne']
  have e2 : n / ν = k := by rw [hn, mul_div_cancel_right₀ _ hν.ne']
  rw [e, e2, abs_mul, abs_of_nonneg hk]
  exact ⟨rfl, rfl, rfl⟩

example := formula_masa 40 80 0.5 1 0.5 26 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, 2. korak: 40 g pri 80 g/mol je natanko 0,5 mol.
trditev: KEM-SS-1/energija-pri-reakcijah#obloga-mnozina
besedilo: »Množina: $n = \dfrac{40\,\mathrm{g}}{80\,\mathrm{g/mol}} = 0{,}5\,\mathrm{mol}$.« -/
theorem obloga_mnozina (n : ℝ) : (40 : ℝ) = n * 80 ↔ n = 40 / 80 ∧ n = 0.5 := by
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨h, -⟩
    linarith

/-- Primer 1, 3. korak: 40 g NH₄NO₃ (M = 80, ν = 1, ΔH = +26) sprejme 0,5/1 · 26 = 13 kJ.
trditev: KEM-SS-1/energija-pri-reakcijah#obloga-toplota
besedilo: »Toplota: $Q = \dfrac{0{,}5}{1} \cdot 26\,\mathrm{kJ} = 13\,\mathrm{kJ}$.« -/
theorem obloga_toplota : toplota (40 / 80) 1 26 = 0.5 / 1 * 26 ∧ toplota (40 / 80) 1 26 = 13 := by
  norm_num [toplota]

/-- Primer 2, 1. korak: 1 kg = 1000 g vodika (M = 2,0) je natanko 500 mol.
trditev: KEM-SS-1/energija-pri-reakcijah#gorivo-mnozina
besedilo: »$n(\mathrm{H_2}) = \dfrac{1000\,\mathrm{g}}{2{,}0\,\mathrm{g/mol}} = 500\,\mathrm{mol}$.« -/
theorem gorivo_mnozina (n : ℝ) : (1000 : ℝ) = n * 2.0 ↔ n = 1000 / 2.0 ∧ n = 500 := by
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, h⟩
    linarith

/-- Primer 2, 2. korak: pri koeficientu 2 se 500 mol vodika porabi natanko tedaj, ko reakcija poteče 500/2 = 250-krat.
trditev: KEM-SS-1/energija-pri-reakcijah#gorivo-krat
besedilo: »Vodik ima v enačbi koeficient $2$, zato reakcija poteče $\dfrac{500}{2} = 250$-krat.« -/
theorem gorivo_krat (k : ℝ) : k * 2 = 500 ↔ k = 500 / 2 ∧ k = 250 := by
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, h⟩
    linarith

/-- Primer 2, 3. korak: 500 mol H₂ s 250 mol O₂ odda 250 · 484 = 121 000 kJ.
trditev: KEM-SS-1/energija-pri-reakcijah#gorivo-toplota
besedilo: »$Q = 250 \cdot 484\,\mathrm{kJ} = 121\,000\,\mathrm{kJ}$.« -/
theorem gorivo_toplota (h : Snov → ℝ) (d : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] = -484) :
    -dH h [(500, .H2g), (250, .O2g)] [(500, .H2Og)] = 250 * 484 ∧ (250 : ℝ) * 484 = 121000 ∧
      toplota (1000 / 2.0) 2 (-484) = 121000 := by
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at d ⊢
  refine ⟨by linarith, by norm_num, ?_⟩
  rw [toplota, abs_neg, abs_of_pos (by norm_num)]
  norm_num

example := gorivo_toplota zgled (by norm_num [dH, vsota, zgled])

/-! ## Primera 3 in 4 -/

/-- Primer 3, formula: obrnjena reakcija ima −ΔH; za maso m = n·M snovi s koeficientom ν (n = k·ν) je Q = (m/M)/ν·|ΔH|.
trditev: KEM-SS-1/energija-pri-reakcijah#formula-obrnjena
besedilo: »Obrnjena enačba ima nasprotni predznak $\Delta H$, nato $n = \dfrac{m}{M}$ in $Q = \dfrac{n}{\nu} \cdot |\Delta H|$« -/
theorem formula_obrnjena (h : Snov → ℝ) (r p : List (ℝ × Snov)) (m M n ν k : ℝ) (hM : 0 < M) (hν : 0 < ν)
    (hk : 0 ≤ k) (hm : m = n * M) (hn : n = k * ν) :
    dH h p r = -dH h r p ∧ n = m / M ∧ |dH h (krat k p) (krat k r)| = n / ν * |dH h r p| := by
  refine ⟨obratna_splosno h r p, by rw [hm, mul_div_cancel_right₀ _ hM.ne'], ?_⟩
  rw [toplota_za_mnozino h p r k ν n hk hν hn, obratna_splosno h r p, abs_neg]

example := formula_obrnjena zgled2 [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] 840 32 26.25 1 26.25 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 1. korak: elektroliza je obrat nastanka vode, zato ima ΔH = +572 > 0 (endotermna).
trditev: KEM-SS-1/energija-pri-reakcijah#elektroliza
besedilo: »Elektroliza je obratna reakcija: $\mathrm{2\,H_2O(l) \rightarrow 2\,H_2(g) + O_2(g)}$, zato je $\Delta H = +572\,\mathrm{kJ}$. Reakcija je endotermna« -/
theorem elektroliza (h : Snov → ℝ) (d : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = -572) :
    dH h [(2, .H2Ol)] [(2, .H2g), (1, .O2g)] = 572 ∧ 0 < dH h [(2, .H2Ol)] [(2, .H2g), (1, .O2g)] := by
  rw [obratna_splosno, d]
  norm_num

example := elektroliza zgled2 (by norm_num [dH, vsota, zgled2])

/-- Primer 3, 2. korak: 840 g kisika (M = 32) je natanko 26,25 mol.
trditev: KEM-SS-1/energija-pri-reakcijah#kisik-mnozina
besedilo: »Množina kisika: $n(\mathrm{O_2}) = \dfrac{840\,\mathrm{g}}{32\,\mathrm{g/mol}} = 26{,}25\,\mathrm{mol}$.« -/
theorem kisik_mnozina (n : ℝ) : (840 : ℝ) = n * 32 ↔ n = 840 / 32 ∧ n = 26.25 := by
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, h⟩
    linarith

/-- Primer 3, 3. korak: za 26,25 mol O₂ (koeficient 1, 52,5 mol vode) je treba 26,25 · 572 = 15 015 kJ.
trditev: KEM-SS-1/energija-pri-reakcijah#kisik-energija
besedilo: »Kisik ima v tej enačbi koeficient $1$: $Q = 26{,}25 \cdot 572\,\mathrm{kJ} = 15\,015\,\mathrm{kJ}$.« -/
theorem kisik_energija (h : Snov → ℝ) (d : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = -572) :
    dH h [(52.5, .H2Ol)] [(52.5, .H2g), (26.25, .O2g)] = 26.25 * 572 ∧ (26.25 : ℝ) * 572 = 15015 ∧
      toplota (840 / 32) 1 572 = 15015 := by
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at d ⊢
  exact ⟨by linarith, by norm_num, by norm_num [toplota]⟩

example := kisik_energija zgled2 (by norm_num [dH, vsota, zgled2])

/-- Primer 4, 1. korak: obrat obrazca za Q (ν > 0, ΔH ≠ 0).
trditev: KEM-SS-1/energija-pri-reakcijah#izrazi-mnozino
besedilo: »Iz $Q = \dfrac{n}{\nu} \cdot |\Delta H|$ izrazimo množino: $n = \dfrac{\nu \cdot Q}{|\Delta H|}$.« -/
theorem izrazi_mnozino (Q n ν d : ℝ) (hν : 0 < ν) (hd : d ≠ 0) : Q = n / ν * |d| ↔ n = ν * Q / |d| := by
  have := abs_pos.mpr hd
  constructor
  · rintro rfl
    field_simp
  · rintro rfl
    field_simp

example := izrazi_mnozino 55 (2 * 55 / 484) 2 (-484) (by norm_num) (by norm_num)

/-- Primer 4, formula: iz Q = n/ν·|ΔH| in n = m/M sledita n = ν·Q/|ΔH| in m = n·M.
trditev: KEM-SS-1/energija-pri-reakcijah#formula-masa-iz-toplote
besedilo: »$n = \dfrac{\nu \cdot Q}{|\Delta H|}$, nato $m = n \cdot M$« -/
theorem formula_masa_iz_toplote (Q m M n ν d : ℝ) (hν : 0 < ν) (hd : d ≠ 0) (hM : 0 < M) (hn : n = m / M)
    (hQ : Q = n / ν * |d|) : n = ν * Q / |d| ∧ m = n * M ∧ m = ν * Q / |d| * M := by
  have e := (izrazi_mnozino Q n ν d hν hd).1 hQ
  have e2 : m = n * M := by rw [hn, div_mul_cancel₀ _ hM.ne']
  exact ⟨e, e2, by rw [← e]; exact e2⟩

example := formula_masa_iz_toplote (242 : ℝ) 2 2 1 2 (-484) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [abs_of_pos])

/-- Primer 4: iz 55 = n/2·484 in m = n·2,0 sledi n = 2·55/484 ≈ 0,227 in m ≈ 0,45 < 0,5 g.
trditev: KEM-SS-1/energija-pri-reakcijah#baterija
besedilo: »$n = \dfrac{2 \cdot 55}{484}\,\mathrm{mol} \approx 0{,}227\,\mathrm{mol}$ in $m = 0{,}227\,\mathrm{mol} \cdot 2{,}0\,\mathrm{g/mol} \approx 0{,}45\,\mathrm{g}$« -/
theorem baterija (n m : ℝ) (hQ : 55 = toplota n 2 (-484)) (hm : m = n * 2.0) :
    n = 2 * 55 / 484 ∧ |n - 0.227| < 0.0005 ∧ |m - 0.45| < 0.005 ∧ |(0.227 : ℝ) * 2.0 - 0.45| < 0.005 ∧ m < 0.5 := by
  have e := (izrazi_mnozino 55 n 2 (-484) (by norm_num) (by norm_num)).1 hQ
  rw [abs_neg, abs_of_pos (by norm_num)] at e
  subst hm
  rw [e]
  refine ⟨rfl, ?_, ?_, ?_, by norm_num⟩ <;> rw [abs_lt] <;> norm_num

example := baterija (2 * 55 / 484) (2 * 55 / 484 * 2.0) (by norm_num [toplota, abs_of_pos]) rfl

/-! ## Primer 5: gorenje metana -/

/-- Enačba gorenja metana je urejena.
pomozno -/
theorem metan_urejena : Urejena [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Ol)] := by
  intro e
  cases e <;> norm_num [vsota, sestava]

/-- Primer 5, 1. korak: prispevek vode in vsota produktov.
trditev: KEM-SS-1/energija-pri-reakcijah#metan-produkti
besedilo: »Produkti, vsak s svojim koeficientom. Voda: $2 \cdot (-285{,}8) = -571{,}6$. Skupaj s $\mathrm{CO_2}$: $-393{,}5 - 571{,}6 = -965{,}1$, torej $-965{,}1\,\mathrm{kJ}$.« -/
theorem metan_produkti (h : Snov → ℝ) (c : tv h .CO2g = -393.5) (v : tv h .H2Ol = -285.8) :
    2 * tv h .H2Ol = -571.6 ∧ vsota [(1, .CO2g), (2, .H2Ol)] (tv h) = -393.5 - 571.6 ∧
      vsota [(1, .CO2g), (2, .H2Ol)] (tv h) = -965.1 := by
  norm_num [vsota, c, v]

example := metan_produkti zgled (by rw [zgled_tv]; rfl) (by rw [zgled_tv]; rfl)

/-- Primer 5, 2. korak: vsota reaktantov; kisik prispeva 0, ker je element.
trditev: KEM-SS-1/energija-pri-reakcijah#metan-reaktanti
besedilo: »Reaktanti: $1 \cdot (-74{,}8) + 2 \cdot 0 = -74{,}8$, torej $-74{,}8\,\mathrm{kJ}$. Kisik je element, zato prispeva nič.« -/
theorem metan_reaktanti (h : Snov → ℝ) (m : tv h .CH4g = -74.8) :
    tv h .O2g = 0 ∧ vsota [(1, .CH4g), (2, .O2g)] (tv h) = 1 * (-74.8) + 2 * 0 ∧
      vsota [(1, .CH4g), (2, .O2g)] (tv h) = -74.8 := by
  have o := (element_nic h).1
  norm_num [vsota, m, o]

example := metan_reaktanti zgled (by rw [zgled_tv]; rfl)

/-- Primer 5, 3. korak: reakcijska entalpija gorenja metana je −965,1 − (−74,8) = −890,3 kJ.
trditev: KEM-SS-1/energija-pri-reakcijah#metan-razlika
besedilo: »Razlika: $-965{,}1 - (-74{,}8) = -890{,}3$, torej $\Delta H_\mathrm{r}^\circ = -890{,}3\,\mathrm{kJ}$. Pazi na dvojni minus: odšteti negativno število pomeni prišteti.« -/
theorem metan_razlika (h : Snov → ℝ) (m : tv h .CH4g = -74.8) (c : tv h .CO2g = -393.5)
    (v : tv h .H2Ol = -285.8) :
    dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Ol)] = -965.1 - (-74.8) ∧
      dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Ol)] = -890.3 ∧ ∀ a b : ℝ, a - (-b) = a + b := by
  rw [iz_tabele h _ _ metan_urejena, (metan_produkti h c v).2.2, (metan_reaktanti h m).2.2]
  exact ⟨rfl, by norm_num, fun a b => by ring⟩

example := metan_razlika zgled (by rw [zgled_tv]; rfl) (by rw [zgled_tv]; rfl) (by rw [zgled_tv]; rfl)

/-- Primer 5, odgovor: ΔH = −890,3 < 0 (eksotermna), sprosti se 890,3 ≈ 890 kJ na mol metana.
trditev: KEM-SS-1/energija-pri-reakcijah#metan-odgovor
besedilo: »Odgovor: $\Delta H_\mathrm{r}^\circ = -890{,}3\,\mathrm{kJ}$. Reakcija je eksotermna; pri gorenju $1\,\mathrm{mol}$ metana se sprosti okoli $890\,\mathrm{kJ}$.« -/
theorem metan_odgovor (h : Snov → ℝ) (m : tv h .CH4g = -74.8) (c : tv h .CO2g = -393.5)
    (v : tv h .H2Ol = -285.8) :
    dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Ol)] = -890.3 ∧
      dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Ol)] < 0 ∧
      |-dH h [(1, .CH4g), (2, .O2g)] [(1, .CO2g), (2, .H2Ol)] - 890| < 0.5 := by
  rw [(metan_razlika h m c v).2.1]
  refine ⟨rfl, by norm_num, ?_⟩
  rw [abs_lt]
  norm_num

example := metan_odgovor zgled (by rw [zgled_tv]; rfl) (by rw [zgled_tv]; rfl) (by rw [zgled_tv]; rfl)

/-! ## Pogoste napake, povzetek, bolj natančno -/

/-- Pogosta napaka: sistem izgubi energijo (H_P < H_R) natanko tedaj, ko je ΔH < 0.
trditev: KEM-SS-1/energija-pri-reakcijah#minus
besedilo: »Sistem je energijo izgubil, zato je pri eksotermni reakciji $\Delta H < 0$. Minus pomeni »odšlo iz sistema«.« -/
theorem minus (HR HP q : ℝ) (energija : HR = HP + q) (hq : 0 < q) :
    HP < HR ∧ HP - HR < 0 ∧ ¬0 < HP - HR ∧ HP - HR = -q := by
  subst energija
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := minus 10 4 6 (by norm_num) (by norm_num)

/-- Pogosta napaka: kdor vzame 484 kJ za vsak mol vodika, dobi pri vsaki množini n > 0 dvakrat preveč.
trditev: KEM-SS-1/energija-pri-reakcijah#dvakrat-prevec
besedilo: »$\Delta H = -484\,\mathrm{kJ}$ velja za $2\,\mathrm{mol}$ vodika, kot kaže koeficient. Kdor vzame $484\,\mathrm{kJ}$ za vsak mol vodika, dobi dvakrat preveč toplote. Vedno upoštevaj $\dfrac{n}{\nu}$.« -/
theorem dvakrat_prevec (n : ℝ) (hn : 0 < n) :
    toplota 2 2 (-484) = 484 ∧ n * 484 = 2 * toplota n 2 (-484) ∧ n * 484 ≠ toplota n 2 (-484) := by
  have e : toplota n 2 (-484) = n / 2 * 484 := by rw [toplota, abs_neg, abs_of_pos (by norm_num)]
  refine ⟨by norm_num [toplota, abs_of_pos], by rw [e]; ring, ?_⟩
  rw [e]
  intro h
  linarith

example := dvakrat_prevec 1 (by norm_num)

/-- Povzetek: q je toplota, ki jo sistem odda okolici s toplotno kapaciteto C > 0 (C·ΔT = q). Oddana toplota, segrevanje
okolice in ΔH < 0 so enakovredni; prav tako sprejeta toplota, ohlajanje okolice in ΔH > 0.
trditev: KEM-SS-1/energija-pri-reakcijah#ekso-endo
besedilo: »Eksotermna reakcija toploto odda, okolica se segreje, $\Delta H < 0$. Endotermna toploto sprejme, okolica se ohladi, $\Delta H > 0$.« -/
theorem ekso_endo (HR HP q C dT : ℝ) (energija : HR = HP + q) (hC : 0 < C) (okolica : C * dT = q) :
    ((0 < q ↔ HP - HR < 0) ∧ (0 < dT ↔ HP - HR < 0)) ∧ ((q < 0 ↔ 0 < HP - HR) ∧ (dT < 0 ↔ 0 < HP - HR)) := by
  subst okolica
  have e : HP - HR = -(C * dT) := by rw [energija]; ring
  rw [e, neg_lt_zero, neg_pos, mul_pos_iff_of_pos_left hC, mul_neg_iff]
  refine ⟨⟨Iff.rfl, Iff.rfl⟩, Iff.rfl, ?_⟩
  constructor
  · intro h
    exact Or.inl ⟨hC, h⟩
  · rintro (h | h)
    · exact h.2
    · linarith [h.1]

example := ekso_endo 10 4 6 3 2 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: če je toplota premo sorazmerna z množino in pri množini iz koeficienta ν > 0 znaša |ΔH|, je pri množini n enaka
(n/ν)·|ΔH|.
trditev: KEM-SS-1/energija-pri-reakcijah#sorazmerna-toplota
besedilo: »$\Delta H$ v termokemijski enačbi velja za množine, ki jih kažejo koeficienti. Toplota za množino $n$: $Q = \dfrac{n}{\nu} \cdot |\Delta H|$.« -/
theorem sorazmerna_toplota (Q : ℝ → ℝ) (ν d : ℝ) (hν : 0 < ν) (sorazmerje : ∀ k n, Q (k * n) = k * Q n)
    (hd : Q ν = |d|) (n : ℝ) : Q n = n / ν * |d| := by
  rw [← hd, ← sorazmerje, div_mul_cancel₀ _ hν.ne']

example := sorazmerna_toplota (fun n => n * 242) 2 (-484) (by norm_num) (fun k n => by ring) (by norm_num [abs_of_pos]) 4

/-- Bolj natančno: iz ΔH = −572 (tekoča) in −484 (para) sledi, da se pri utekočinjenju 2 mol pare sprosti 88 kJ.
trditev: KEM-SS-1/energija-pri-reakcijah#utekocinjenje
besedilo: »Za nastanek **tekoče** vode je $\Delta H = -572\,\mathrm{kJ}$, za nastanek **vodne pare** $-484\,\mathrm{kJ}$. Razlika $88\,\mathrm{kJ}$ je toplota, ki se sprosti, ko se $2\,\mathrm{mol}$ pare utekočinita.« -/
theorem utekocinjenje (h : Snov → ℝ) (dl : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Ol)] = -572)
    (dg : dH h [(2, .H2g), (1, .O2g)] [(2, .H2Og)] = -484) : -dH h [(2, .H2Og)] [(2, .H2Ol)] = 88 := by
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at dl dg ⊢
  linarith

example := utekocinjenje zgled2 (by norm_num [dH, vsota, zgled2]) (by norm_num [dH, vsota, zgled2])

/-- Bolj natančno: 2 mol H₂ in 1 mol O₂ imata vezi za 2·436 + 498 = 1370 kJ, 2 mol H₂O (v vsaki molekuli dve vezi O–H) pa
2·2·463 = 1852 kJ; ocena ΔH je −482 kJ, od izmerjene −484 kJ se razlikuje za 2 kJ.
trditev: KEM-SS-1/energija-pri-reakcijah#energije-vezi
besedilo: »Iz povprečnih energij vezi ($\mathrm{H{-}H}$ $436\,\mathrm{kJ/mol}$, $\mathrm{O{=}O}$ $498\,\mathrm{kJ/mol}$, $\mathrm{O{-}H}$ $463\,\mathrm{kJ/mol}$) oceniš $\Delta H \approx 1370\,\mathrm{kJ} - 1852\,\mathrm{kJ} = -482\,\mathrm{kJ}$, kar se lepo ujema z izmerjeno vrednostjo za paro.« -/
theorem energije_vezi (HH OO OH : ℝ) (h1 : HH = 436) (h2 : OO = 498) (h3 : OH = 463) :
    2 * HH + 1 * OO = 1370 ∧ 2 * (2 * OH) = 1852 ∧ (2 * HH + 1 * OO) - 2 * (2 * OH) = -482 ∧
      |((2 * HH + 1 * OO) - 2 * (2 * OH)) - (-484)| = 2 := by
  subst h1 h2 h3
  norm_num

example := energije_vezi 436 498 463 rfl rfl rfl

/-! ## Preveri se -/

/-- Kviz 2: 1000 g metana (M = 16) je 62,5 mol, 62,5 · 890 = 55 625 kJ, zaokroženo na tisočice 56 000 kJ.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-metan
besedilo: »$n = \dfrac{1000\,\mathrm{g}}{16\,\mathrm{g/mol}} \approx 62{,}5\,\mathrm{mol}$, $Q \approx 62{,}5 \cdot 890\,\mathrm{kJ} \approx 56\,000\,\mathrm{kJ}$.« -/
theorem kviz_metan : (1000 : ℝ) / 16 = 62.5 ∧ toplota (1000 / 16) 1 (-890) = 62.5 * 890 ∧
    |toplota (1000 / 16) 1 (-890) - 56000| < 500 := by
  have e : toplota (1000 / 16) 1 (-890) = 62.5 * 890 := by
    rw [toplota, abs_neg, abs_of_pos (by norm_num)]
    norm_num
  refine ⟨by norm_num, e, ?_⟩
  rw [e, abs_lt]
  norm_num

/-- Kviz 3: ΔH = +26 > 0 (podatek Primera 1) pomeni, da sistem toploto sprejme iz okolice (oddana toplota q je negativna).
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-obloga
besedilo: »Raztapljanje amonijevega nitrata je endotermno ($\Delta H > 0$). Toplota teče iz vode in kože v sistem« -/
theorem kviz_obloga (HR HP q : ℝ) (energija : HR = HP + q) (d : HP - HR = 26) : 0 < HP - HR ∧ q < 0 := by
  constructor <;> linarith

example := kviz_obloga 0 26 (-26) (by norm_num) (by norm_num)

/-- Kviz 4: sprosti se 121 kJ natanko tedaj, ko zgori n = 2·121/484 = 0,5 mol vodika.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-vodik
besedilo: »$n = \dfrac{\nu \cdot Q}{|\Delta H|} = \dfrac{2 \cdot 121}{484}\,\mathrm{mol} = 0{,}5\,\mathrm{mol}$.« -/
theorem kviz_vodik (n : ℝ) : 121 = toplota n 2 (-484) ↔ n = 2 * 121 / 484 ∧ n = 0.5 := by
  rw [toplota, izrazi_mnozino 121 n 2 (-484) (by norm_num) (by norm_num), abs_neg, abs_of_pos (by norm_num)]
  constructor
  · rintro rfl
    norm_num
  · rintro ⟨h, -⟩
    exact h

/-- Kviz 5: 130 kJ odda CaO natanko tedaj, ko ga reagira 130/65 = 2 mol; to je 2 · 56 = 112 g.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-konzerva
besedilo: »$n = \dfrac{130}{65}\,\mathrm{mol} = 2\,\mathrm{mol}$, $m = 2\,\mathrm{mol} \cdot 56\,\mathrm{g/mol} = 112\,\mathrm{g}$.« -/
theorem kviz_konzerva (n m : ℝ) :
    (130 = toplota n 1 (-65) ∧ m = n * 56) ↔ (n = 130 / 65 ∧ n = 2 ∧ m = 2 * 56 ∧ m = 112) := by
  rw [toplota, abs_neg, abs_of_pos (by norm_num)]
  constructor
  · rintro ⟨h, rfl⟩
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨-, h, -, h'⟩
    constructor <;> linarith

/-- Kviz 6, napačen odgovor 48840 je 22 · 2220 (masa namesto množine), kar ni prava toplota.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-propan-masa
besedilo: »Entalpije ne množiš z maso. $\Delta H$ velja za množino iz enačbe, zato najprej izračunaj $n = \dfrac{m}{M}$.« -/
theorem kviz_propan_masa : (22 : ℝ) * |(-2220 : ℝ)| = 48840 ∧ toplota (22 / 44) 1 (-2220) ≠ 48840 := by
  norm_num [toplota, abs_of_pos]

/-- Kviz 6, napačen odgovor 4440 nastane z obratno množino M/m = 44/22; prava je m/M = 22/44.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-propan-obratno
besedilo: »Množino si izračunal obratno. Velja $n = \dfrac{m}{M} = \dfrac{22}{44}\,\mathrm{mol}$, ne $\dfrac{M}{m}$.« -/
theorem kviz_propan_obratno : toplota (44 / 22) 1 (-2220) = 4440 ∧ toplota (22 / 44) 1 (-2220) ≠ 4440 ∧
    ∀ n : ℝ, 22 = n * 44 ↔ n = 22 / 44 := by
  refine ⟨by norm_num [toplota, abs_of_pos], by norm_num [toplota, abs_of_pos], fun n => ?_⟩
  constructor <;> intro h <;> linarith

/-- Kviz 6: 22 g propana (M = 44) je 0,50 mol, sprosti se 1110 kJ.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-propan
besedilo: »$n = \dfrac{22\,\mathrm{g}}{44\,\mathrm{g/mol}} = 0{,}50\,\mathrm{mol}$, $Q = \dfrac{n}{\nu} \cdot |\Delta H| = \dfrac{0{,}50}{1} \cdot 2220\,\mathrm{kJ} = 1110\,\mathrm{kJ}$.« -/
theorem kviz_propan : (22 : ℝ) / 44 = 0.50 ∧ toplota (22 / 44) 1 (-2220) = 0.50 / 1 * 2220 ∧
    toplota (22 / 44) 1 (-2220) = 1110 := by
  norm_num [toplota, abs_of_pos]

/-- Kviz 7, napačen odgovor 36,8 je 0,40 · 92 brez deljenja s koeficientom 2.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-amoniak-koeficient
besedilo: »Pozabil si deliti s koeficientom: $\Delta H$ velja za $2\,\mathrm{mol}$ amoniaka.« -/
theorem kviz_amoniak_koeficient : (6.8 : ℝ) / 17 * 92 = 36.8 ∧ toplota (6.8 / 17) 2 92 ≠ 36.8 ∧
    (36.8 : ℝ) = 2 * toplota (6.8 / 17) 2 92 := by
  norm_num [toplota, abs_of_pos]

/-- Kviz 7, napačen odgovor −18,4: razpad je obrat sinteze, ΔH = +92 in dovedena toplota je pozitivna.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-amoniak-predznak
besedilo: »Pri razpadu toploto dovajamo; obratna reakcija ima $\Delta H = +92\,\mathrm{kJ}$, zato je dovedena toplota pozitivna.« -/
theorem kviz_amoniak_predznak (h : Snov → ℝ) (d : dH h [(1, .N2g), (3, .H2g)] [(2, .NH3g)] = -92) :
    dH h [(2, .NH3g)] [(1, .N2g), (3, .H2g)] = 92 ∧
      0 < dH h [(0.4, .NH3g)] [(0.2, .N2g), (0.6, .H2g)] ∧ dH h [(0.4, .NH3g)] [(0.2, .N2g), (0.6, .H2g)] ≠ -18.4 := by
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at d ⊢
  refine ⟨by linarith, by linarith, fun q => by linarith⟩

example := kviz_amoniak_predznak zgled (by norm_num [dH, vsota, zgled])

/-- Kviz 7: 6,8 g amoniaka je 0,40 mol; za razpad (ΔH = +92 za 2 mol) je treba 0,40/2 · 92 = 18,4 kJ.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-amoniak
besedilo: »Razpad je obratna reakcija z $\Delta H = +92\,\mathrm{kJ}$ za $2\,\mathrm{mol}$ $\mathrm{NH_3}$. $n = \dfrac{6{,}8\,\mathrm{g}}{17\,\mathrm{g/mol}} = 0{,}40\,\mathrm{mol}$, $Q = \dfrac{0{,}40}{2} \cdot 92\,\mathrm{kJ} = 18{,}4\,\mathrm{kJ}$.« -/
theorem kviz_amoniak (h : Snov → ℝ) (d : dH h [(1, .N2g), (3, .H2g)] [(2, .NH3g)] = -92) :
    dH h [(2, .NH3g)] [(1, .N2g), (3, .H2g)] = 92 ∧ (6.8 : ℝ) / 17 = 0.40 ∧
      dH h [(6.8 / 17, .NH3g)] [(6.8 / 17 / 2, .N2g), (3 * (6.8 / 17 / 2), .H2g)] = 0.40 / 2 * 92 ∧
      (0.40 : ℝ) / 2 * 92 = 18.4 := by
  simp only [dH, vsota, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at d ⊢
  refine ⟨by linarith, by norm_num, by linarith, by norm_num⟩

example := kviz_amoniak zgled (by norm_num [dH, vsota, zgled])

/-- Kviz 8: 1 mol etanola iz grafita, H₂ in O₂ je urejen samo s koeficienti 2, 3 in 1/2.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-etanol
besedilo: »Tvorbena reakcija: $1\,\mathrm{mol}$ spojine nastane iz elementov v standardnem stanju, ogljika kot grafita $\mathrm{C(s)}$, vodika $\mathrm{H_2(g)}$ in kisika $\mathrm{O_2(g)}$. Polovični koeficient je zato dovoljen.« -/
theorem kviz_etanol (a b c : ℝ) :
    Urejena [(a, .grafit), (b, .H2g), (c, .O2g)] [(1, .etanol)] ↔ a = 2 ∧ b = 3 ∧ c = 1 / 2 := by
  constructor
  · intro u
    have u1 := u .H
    have u2 := u .O
    have u3 := u .C
    norm_num [vsota, sestava] at u1 u2 u3
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩ e
    cases e <;> norm_num [vsota, sestava]

/-- Enačba fotosinteze je urejena.
pomozno -/
theorem fotosinteza_urejena : Urejena [(6, .CO2g), (6, .H2Ol)] [(1, .glukoza), (6, .O2g)] := by
  intro e
  cases e <;> norm_num [vsota, sestava]

/-- Kviz 9: reakcijska entalpija fotosinteze iz tvorbenih entalpij je +2802,5 kJ > 0 (endotermna).
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-fotosinteza
besedilo: »Reaktanti: $6 \cdot (-393{,}5) + 6 \cdot (-285{,}8) = -4075{,}8$, torej $-4075{,}8\,\mathrm{kJ}$. Produkti: $-1273{,}3\,\mathrm{kJ}$, kisik prispeva $0$. $\Delta H_\mathrm{r}^\circ = -1273{,}3 - (-4075{,}8) = 2802{,}5$, torej $+2802{,}5\,\mathrm{kJ}$. Fotosinteza je endotermna« -/
theorem kviz_fotosinteza (h : Snov → ℝ) (c : tv h .CO2g = -393.5) (v : tv h .H2Ol = -285.8)
    (g : tv h .glukoza = -1273.3) :
    vsota [(6, .CO2g), (6, .H2Ol)] (tv h) = 6 * (-393.5) + 6 * (-285.8) ∧
      vsota [(6, .CO2g), (6, .H2Ol)] (tv h) = -4075.8 ∧ tv h .O2g = 0 ∧
      vsota [(1, .glukoza), (6, .O2g)] (tv h) = -1273.3 ∧
      dH h [(6, .CO2g), (6, .H2Ol)] [(1, .glukoza), (6, .O2g)] = -1273.3 - (-4075.8) ∧
      dH h [(6, .CO2g), (6, .H2Ol)] [(1, .glukoza), (6, .O2g)] = 2802.5 ∧
      0 < dH h [(6, .CO2g), (6, .H2Ol)] [(1, .glukoza), (6, .O2g)] := by
  have o := (element_nic h).1
  rw [iz_tabele h _ _ fotosinteza_urejena]
  norm_num [vsota, c, v, g, o]

example := kviz_fotosinteza zgled (by rw [zgled_tv]; rfl) (by rw [zgled_tv]; rfl) (by rw [zgled_tv]; rfl)

/-- Kviz 9, napačen odgovor −594: brez koeficientov 6 pri CO₂ in H₂O dobiš −1273,3 − (−393,5 − 285,8) = −594.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-foto-koeficienti
besedilo: »Pozabil si koeficiente. Ogljikov dioksid in voda imata v enačbi koeficient $6$.« -/
theorem kviz_foto_koeficienti : (-1273.3 : ℝ) - (-393.5 + -285.8) = -594 ∧ (-594 : ℝ) ≠ 2802.5 := by
  norm_num

/-- Kviz 9, napačen odgovor −5349,1: vsota produktov in reaktantov namesto razlike.
trditev: KEM-SS-1/energija-pri-reakcijah#kviz-foto-sestel
besedilo: »Vsoti reaktantov nisi odštel, ampak si jo prištel.« -/
theorem kviz_foto_sestel : (-1273.3 : ℝ) + (6 * (-393.5) + 6 * (-285.8)) = -5349.1 ∧ (-5349.1 : ℝ) ≠ 2802.5 := by
  norm_num

end Evklid.Lekcije.KEM_SS_1.EnergijaPriReakcijah
