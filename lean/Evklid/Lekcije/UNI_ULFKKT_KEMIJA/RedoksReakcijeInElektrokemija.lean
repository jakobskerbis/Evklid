/-
vir: content/lessons/UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija.md
sha256: aaec2a10b044ce2a7429a0573105bedf867d9e9e2310b4ceb0062f6fbf0d504c
Model: potenciali in napetosti so realna števila v V, koncentracije v mol/L, tok v A, čas v s, naboj v C, množina v mol, masa v g, energija v J/mol; enote so izpuščene (1 C·V = 1 J, 1 A = 1 C/s).
`log₁₀` je `Real.logb 10`. Standardni potenciali, molske mase in F = 96 485 C/mol, R = 8,314 J/(mol K) so podatki lekcije. Predpostavke lekcije (naravni zakoni): električno delo zFE je
največje neekspanzijsko delo, torej ΔG = −zFE; ΔG = ΔG° + RT ln Q; v ravnotežju ΔG = 0; Gibbsove energije se pri kombiniranju polreakcij seštevajo; vsak delec sprejme z elektronov in ves
naboj se porabi za eno elektrodno reakcijo (100 % tokovni izkoristek); vsota oksidacijskih števil je enaka naboju delca. `Spontano` pomeni ΔG < 0. V Q nastopajo številske vrednosti koncentracij, trdne
snovi in topilo z aktivnostjo 1 se izpustijo. Enačbe reakcij: ohranjeni so atomi vsakega elementa in naboj. Faktor 0,0592 V je zaokrožena vrednost RT ln 10/F pri 298,15 K (dokazano z mejo pol enote
zadnjega mesta); v Nernstovi enačbi pri 25 °C ga uporabimo tako kot lekcija. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta, »=« pri zaokroženih vrednostih enako kot »≈«.
Ni v Leanu: faktor 0,0615 V pri 37 °C, da se srebrna žlica v raztopini Cu²⁺ ne raztaplja, baker v raztopini Ag⁺ pa izloča srebro, katere reakcije zares potečejo (poskusi), definicija standardnega stanja, delovanje solnega mostu in elektrode, vrednosti potencialov, prenapetost, korozija, uporaba v stroki razen izračunov, risba.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_KEMIJA.RedoksReakcijeInElektrokemija

/-- Meji za potenco z racionalnim eksponentom.
pomozno -/
theorem pot_meje (l u : ℝ) (q : ℕ) (p : ℤ) (hu : 0 < u) (hq : 0 < q) (h1 : l ^ q < (10 : ℝ) ^ p) (h2 : (10 : ℝ) ^ p < u ^ q) :
    l < (10 : ℝ) ^ ((p : ℝ) / q) ∧ (10 : ℝ) ^ ((p : ℝ) / q) < u := by
  have e : ((10 : ℝ) ^ ((p : ℝ) / q)) ^ q = (10 : ℝ) ^ p := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), div_mul_cancel₀ _ (by exact_mod_cast hq.ne'), Real.rpow_intCast]
  have hp : (0 : ℝ) < (10 : ℝ) ^ ((p : ℝ) / q) := Real.rpow_pos_of_pos (by norm_num) _
  exact ⟨lt_of_pow_lt_pow_left₀ q hp.le (by rw [e]; exact h1), lt_of_pow_lt_pow_left₀ q hu.le (by rw [e]; exact h2)⟩

/-- Spodnja meja za ln c iz cele potence števila e.
pomozno -/
theorem ln_sp (c : ℝ) (q a : ℕ) (hq : 0 < q) (h : (2.7182818286 : ℝ) ^ a < c ^ q) : (a : ℝ) / q < Real.log c := by
  have k : Real.exp 1 ^ a < c ^ q := lt_of_le_of_lt (pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le a) h
  have k2 := Real.log_lt_log (pow_pos (Real.exp_pos 1) a) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith

/-- Zgornja meja za ln c iz cele potence števila e.
pomozno -/
theorem ln_zg (c : ℝ) (q b : ℕ) (hc : 0 < c) (hq : 0 < q) (h : c ^ q < (2.7182818283 : ℝ) ^ b) : Real.log c < (b : ℝ) / q := by
  have k : c ^ q < Real.exp 1 ^ b := lt_of_lt_of_le h (pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le b)
  have k2 := Real.log_lt_log (pow_pos hc q) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [lt_div_iff₀ (by exact_mod_cast hq)]; linarith

/-- Meji za ln 10.
pomozno -/
theorem ln10 : 2.3025 < Real.log (10) ∧ Real.log (10) < 2.3035 := by
  have h1 := ln_sp (10) 119 274 (by norm_num) (by rw [show 274 = 2 * 137 from rfl, pow_mul]; norm_num)
  have h2 := ln_zg (10) 33 76 (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- pomozno -/
theorem log_pot (n : ℤ) : Real.logb 10 ((10 : ℝ) ^ n) = n := by
  rw [Real.logb, Real.log_zpow, mul_div_assoc, div_self (Real.log_pos (by norm_num)).ne', mul_one]

/-- pomozno -/
theorem log_iff {q : ℝ} (hq : 0 < q) (x : ℝ) : Real.logb 10 q = x ↔ q = (10 : ℝ) ^ x := by
  rw [Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hq, eq_comm]

/-! ## Oksidacijska števila -/

/-- Delec z atomi (število, oksidacijsko število) in nabojem ustreza pravilu 7: vsota oksidacijskih števil je enaka naboju. -/
def Pravilo (atomi : List (ℤ × ℤ)) (naboj : ℤ) : Prop := (atomi.map fun p => p.1 * p.2).sum = naboj

/-- Sulfatni ion: iz štirih O z −2 in naboja −2 sledi natanko x(S) = +6.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#sulfat
besedilo: »V $\mathrm{SO_4^{2-}}$: $x + 4 \cdot (-2) = -2$, zato je $x(\mathrm{S}) = +6$.« -/
theorem sulfat (x : ℤ) : Pravilo [(1, x), (4, -2)] (-2) ↔ x = 6 := by
  simp only [Pravilo, List.map, List.sum_cons, List.sum_nil]; omega

/-- Žveplova kislina: H +1, O −2, nevtralna molekula.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p1-h2so4
besedilo: »$\mathrm{H_2SO_4}$: $2 \cdot (+1) + x + 4 \cdot (-2) = 0$, $x = +6$ (H ima $+1$, O $-2$, molekula je nevtralna).« -/
theorem p1_h2so4 (x : ℤ) : (Pravilo [(2, 1), (1, x), (4, -2)] 0 ↔ 2 * 1 + x + 4 * (-2) = 0) ∧ (Pravilo [(2, 1), (1, x), (4, -2)] 0 ↔ x = 6) := by
  simp only [Pravilo, List.map, List.sum_cons, List.sum_nil]; omega

/-- Kalijev permanganat: K +1, O −2.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p1-kmno4
besedilo: »$\mathrm{KMnO_4}$: $+1 + x + 4 \cdot (-2) = 0$, $x = +7$ (K je alkalijska kovina, zato $+1$).« -/
theorem p1_kmno4 (x : ℤ) : (Pravilo [(1, 1), (1, x), (4, -2)] 0 ↔ 1 + x + 4 * (-2) = 0) ∧ (Pravilo [(1, 1), (1, x), (4, -2)] 0 ↔ x = 7) := by
  simp only [Pravilo, List.map, List.sum_cons, List.sum_nil]; omega

/-- Dikromatni ion: vsota je naboj −2; z vsoto 0 bi račun dal 2x = 14 in napačnih +7.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p1-cr2o7
besedilo: »$\mathrm{Cr_2O_7^{2-}}$: $2x + 7 \cdot (-2) = -2$, $2x = 12$, $x = +6$ (vsota je enaka naboju iona, $-2$, ne $0$).« -/
theorem p1_cr2o7 (x : ℤ) : (Pravilo [(2, x), (7, -2)] (-2) ↔ 2 * x = 12) ∧ (Pravilo [(2, x), (7, -2)] (-2) ↔ x = 6) ∧ (Pravilo [(2, x), (7, -2)] 0 ↔ x = 7) := by
  simp only [Pravilo, List.map, List.sum_cons, List.sum_nil]; omega

/-- Amonijev ion: H +1, naboj +1, zato je x(N) = −3 (negativno).
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p1-nh4
besedilo: »$\mathrm{NH_4^+}$: $x + 4 \cdot (+1) = +1$, $x = -3$ (dušik je bolj elektronegativen od vodika, zato je negativen).« -/
theorem p1_nh4 (x : ℤ) : (Pravilo [(1, x), (4, 1)] 1 ↔ x + 4 * 1 = 1) ∧ (Pravilo [(1, x), (4, 1)] 1 ↔ x = -3) := by
  simp only [Pravilo, List.map, List.sum_cons, List.sum_nil]; omega

/-- Vodikov peroksid: H +1, nevtralna molekula, zato je x(O) = −1.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p1-h2o2
besedilo: »$\mathrm{H_2O_2}$: $2 \cdot (+1) + 2x = 0$, $x = -1$ (peroksid).« -/
theorem p1_h2o2 (x : ℤ) : (Pravilo [(2, 1), (2, x)] 0 ↔ 2 * 1 + 2 * x = 0) ∧ (Pravilo [(2, 1), (2, x)] 0 ↔ x = -1) := by
  simp only [Pravilo, List.map, List.sum_cons, List.sum_nil]; omega

/-- Napačni račun z enim atomom žvepla da x = 4, prava enačba za Na₂S₂O₃ pa 2x = 4.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#kviz-en-atom
besedilo: »Tako dobiš, če računaš, kot da je v formuli en sam atom žvepla: $2 + x - 6 = 0$. V $\mathrm{Na_2S_2O_3}$ sta dva, zato $2x = 4$.« -/
theorem kviz_en_atom (x : ℤ) : (2 + x - 6 = 0 ↔ x = 4) ∧ (Pravilo [(2, 1), (2, x), (3, -2)] 0 ↔ 2 * x = 4) ∧ (2 * x = 4 → x ≠ 4) := by
  simp only [Pravilo, List.map, List.sum_cons, List.sum_nil]; omega

example := (kviz_en_atom 2).2.2 (by norm_num)

/-- Natrijev tiosulfat: povprečno oksidacijsko število žvepla je +2.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#kviz-tiosulfat
besedilo: »$2 \cdot (+1) + 2x + 3 \cdot (-2) = 0$, torej $2x = 4$ in $x = +2$ (povprečno oksidacijsko število obeh atomov žvepla).« -/
theorem kviz_tiosulfat (x : ℤ) : (Pravilo [(2, 1), (2, x), (3, -2)] 0 ↔ 2 * 1 + 2 * x + 3 * (-2) = 0) ∧ (Pravilo [(2, 1), (2, x), (3, -2)] 0 ↔ 2 * x = 4) ∧
    (Pravilo [(2, 1), (2, x), (3, -2)] 0 ↔ x = 2) := by
  simp only [Pravilo, List.map, List.sum_cons, List.sum_nil]; omega

/-! ## Urejanje redoks enačb -/

/-- Elementi lekcije in naboj q. -/
inductive El | H | O | S | Mn | Fe | Cu | Zn | Ag | q
  deriving DecidableEq

/-- Delec (molekula, ion, formulska enota): seznam atomov s številom, naboj pa kot postavka `q`. -/
abbrev Delec := List (El × ℤ)

/-- Skupno število atomov elementa oziroma skupni naboj (`q`) na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ :=
  (s.map fun p => p.1 * ((p.2.filter fun k => k.1 = e).map Prod.snd).sum).sum

/-- Enačba je urejena: na obeh straneh je enako atomov vsakega elementa in enak naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Elektron. -/
def el : Delec := [(.q, -1)]
/-- Voda. -/
def H2O : Delec := [(.H, 2), (.O, 1)]
/-- Vodikov ion. -/
def Hp : Delec := [(.H, 1), (.q, 1)]
/-- Hidroksidni ion. -/
def OH : Delec := [(.O, 1), (.H, 1), (.q, -1)]
/-- Permanganatni ion. -/
def MnO4 : Delec := [(.Mn, 1), (.O, 4), (.q, -1)]
/-- Atom ali enoatomni ion z nabojem z. -/
def ion (x : El) (z : ℤ) : Delec := [(x, 1), (.q, z)]

/-- pomozno -/
theorem naboj_enacbe (a b c d e f : ℤ) : skupaj [(a, MnO4), (b, Hp), (c, ion .Fe 2)] .q = -a + b + 2 * c ∧ skupaj [(d, ion .Mn 2), (e, ion .Fe 3), (f, H2O)] .q = 2 * d + 3 * e := by
  constructor <;> simp [skupaj, MnO4, Hp, ion, H2O] <;> ring

/-- V bazični raztopini: reakcija 2 MnO₄⁻ + 3 SO₃²⁻ + H₂O → 2 MnO₂ + 3 SO₄²⁻ + 2 OH⁻ ima na obeh straneh naboj −8 (in enako atomov).
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#preizkus-baz
besedilo: »Preizkus naboja: levo $-2 - 6 = -8$, desno $-6 - 2 = -8$.« -/
theorem preizkus_baz : Urejena [(2, MnO4), (3, [(.S, 1), (.O, 3), (.q, -2)]), (1, H2O)] [(2, [(.Mn, 1), (.O, 2)]), (3, [(.S, 1), (.O, 4), (.q, -2)]), (2, OH)] ∧
    skupaj [(2, MnO4), (3, [(.S, 1), (.O, 3), (.q, -2)]), (1, H2O)] .q = -2 - 6 ∧ (-2 - 6 : ℤ) = -8 ∧
    skupaj [(2, [(.Mn, 1), (.O, 2)]), (3, [(.S, 1), (.O, 4), (.q, -2)]), (2, OH)] .q = -6 - 2 ∧ (-6 - 2 : ℤ) = -8 :=
  ⟨by intro e; cases e <;> rfl, by rfl, by norm_num, by rfl, by norm_num⟩

/-- Koeficienti so z ohranitvijo atomov in naboja določeni do skupnega večkratnika: vsaka urejena enačba je k-kratnik enačbe 1, 8, 5 → 1, 5, 4.
pomozno -/
theorem permanganat (a b c d e f : ℤ) : Urejena [(a, MnO4), (b, Hp), (c, ion .Fe 2)] [(d, ion .Mn 2), (e, ion .Fe 3), (f, H2O)] ↔
    b = 8 * a ∧ c = 5 * a ∧ d = a ∧ e = 5 * a ∧ f = 4 * a := by
  constructor
  · intro h
    have h1 := h .H
    have h2 := h .O
    have h3 := h .Mn
    have h4 := h .Fe
    have h5 := h .q
    rw [(naboj_enacbe a b c d e f).1, (naboj_enacbe a b c d e f).2] at h5
    simp [skupaj, MnO4, Hp, ion, H2O] at h1 h2 h3 h4
    omega
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩ x
    cases x <;> simp [skupaj, MnO4, Hp, ion, H2O] <;> ring

/-- Preizkus naboja in atomov končne enačbe.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p2-preizkus
besedilo: »Preizkus naboja: levo $-1 + 8 + 10 = +17$, desno $+2 + 15 = +17$. Atomi: Mn $1$, Fe $5$, O $4$, H $8$ na obeh straneh.« -/
theorem p2_preizkus : skupaj [(1, MnO4), (8, Hp), (5, ion .Fe 2)] .q = -1 + 8 + 10 ∧ (-1 + 8 + 10 : ℤ) = 17 ∧
    skupaj [(1, ion .Mn 2), (5, ion .Fe 3), (4, H2O)] .q = 2 + 15 ∧ (2 + 15 : ℤ) = 17 ∧
    (∀ p ∈ [(El.Mn, (1 : ℤ)), (.Fe, 5), (.O, 4), (.H, 8)], skupaj [(1, MnO4), (8, Hp), (5, ion .Fe 2)] p.1 = p.2 ∧
      skupaj [(1, ion .Mn 2), (5, ion .Fe 3), (4, H2O)] p.1 = p.2) :=
  ⟨by rfl, by norm_num, by rfl, by norm_num, by decide⟩

example := p2_preizkus.2.2.2.2 (.O, 4) (by decide)

/-! ## Napetost, Gibbsova energija in spontanost -/

/-- Faradayeva konstanta (C/mol). -/
def F : ℝ := 96485

/-- pomozno -/
theorem F_poz : 0 < F := by unfold F; norm_num

/-- ΔG = −zFE. -/
noncomputable def dG (z E : ℝ) : ℝ := -z * F * E

/-- Napetost člena s potencialoma katode k in anode a. -/
def clen (k a : ℝ) : ℝ := k - a

/-- Celična reakcija je redukcija na katodi minus redukcija na anodi (pri istem številu elektronov z), Gibbsovi energiji se odštejeta; zato je napetost člena razlika potencialov.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#napetost-clena
besedilo: »$$E^\circ_\text{člena} = E^\circ_\text{katode} - E^\circ_\text{anode}.$$« -/
theorem napetost_clena (z E Ek Ea : ℝ) (hz : 0 < z) (h : dG z E = dG z Ek - dG z Ea) : E = Ek - Ea := by
  have p : z * F ≠ 0 := (mul_pos hz F_poz).ne'
  unfold dG at h
  exact mul_left_cancel₀ p (by linarith)

example := napetost_clena 2 1.10 0.34 (-0.76) (by norm_num) (by unfold dG; ring)

/-- Napetost proti standardni vodikovi elektrodi (potencial 0) je kar potencial para; napetost člena je razlika potencialov katode in anode.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#znam-potencial
besedilo: »$E^\circ_\text{člena} = E^\circ_\text{katode} - E^\circ_\text{anode}$« -/
theorem znam_potencial (z E Ek Ea : ℝ) (hz : 0 < z) (h : dG z E = dG z Ek - dG z Ea) : E = Ek - Ea ∧ (Ea = 0 → E = Ek) := by
  have e := napetost_clena z E Ek Ea hz h
  exact ⟨e, fun h0 => by rw [e, h0, sub_zero]⟩

example := (znam_potencial 2 0.34 0.34 0 (by norm_num) (by unfold dG; ring)).2 rfl

/-- Naboj z molov elektronov je zF; delo pri napetosti E je zFE, to je −ΔG (reverzibilno delovanje). Enako pri standardnih pogojih.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#delta-g
besedilo: »$$\Delta_\mathrm{r}G = -zFE_\text{člena}, \qquad \Delta_\mathrm{r}G^\circ = -zFE^\circ_\text{člena},$$« -/
theorem delta_g (z E E0 naboj w w0 G G0 : ℝ) (hq : naboj = z * F) (hw : w = naboj * E) (hw0 : w0 = naboj * E0) (hG : w = -G) (hG0 : w0 = -G0) :
    G = -z * F * E ∧ G0 = -z * F * E0 := by
  subst hq; constructor <;> linarith

example := delta_g 1 2 3 F (F * 2) (F * 3) (-(F * 2)) (-(F * 3)) (by ring) rfl rfl (by ring) (by ring)

/-- pomozno -/
theorem spontano {z E : ℝ} (hz : 0 < z) : dG z E < 0 ↔ 0 < E := by
  have p : 0 < z * F := mul_pos hz F_poz
  unfold dG
  constructor <;> intro h
  · by_contra g
    nlinarith [mul_nonneg p.le (sub_nonneg.2 (not_lt.1 g))]
  · nlinarith [mul_pos p h]

/-- pomozno -/
theorem k_ena {z E0 R T K : ℝ} (hz : 0 < z) (hR : 0 < R) (hT : 0 < T) (hK : 0 < K) (h : dG z E0 = -R * T * Real.log K) : 0 < E0 ↔ 1 < K := by
  rw [← spontano hz, h, ← Real.log_pos_iff hK.le]
  have p : 0 < R * T := mul_pos hR hT
  constructor <;> intro g <;> nlinarith

/-- Reakcija je spontana (ΔG < 0) natanko tedaj, ko je E > 0; pri E° > 0 (in le tedaj) je K > 1.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#spontanost
besedilo: »poteka reakcija spontano v zapisani smeri natanko tedaj, ko je $\Delta_\mathrm{r}G < 0$, torej ko je $E_\text{člena} > 0$. Znak $E^\circ$ pove smer le pri standardnih pogojih; $E^\circ > 0$ pomeni, da je konstanta ravnotežja $K > 1$« -/
theorem spontanost (z E E0 R T K : ℝ) (hz : 0 < z) (hR : 0 < R) (hT : 0 < T) (hK : 0 < K) (h : dG z E0 = -R * T * Real.log K) : (dG z E < 0 ↔ 0 < E) ∧ (0 < E0 ↔ 1 < K) :=
  ⟨spontano hz, k_ena hz hR hT hK h⟩

example := spontanost 1 1 0 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp [dG])

/-- Če enačbo pomnožimo s k, se ΔG in z povečata k-krat, E pa ostane. Pri seštevanju dveh polreakcij v tretjo se seštejejo Gibbsove energije, od tod z₃E₃ = z₁E₁ + z₂E₂.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#brez-koeficientov
besedilo: »če enačbo pomnožimo s $k$, se $\Delta_\mathrm{r}G$ in $z$ povečata $k$-krat, zato $E = -\Delta_\mathrm{r}G/(zF)$ ostane enak; $E$ je intenzivna količina. Iz istega razloga potencialov ne smemo seštevati, kadar iz dveh polreakcij sestavimo tretjo **polreakcijo**: seštejemo Gibbsovi energiji, $z_3E_3^\circ = z_1E_1^\circ + z_2E_2^\circ$« -/
theorem brez_koeficientov : (∀ z E G E' k : ℝ, 0 < z → 0 < k → G = dG z E → k * G = dG (k * z) E' → E = -G / (z * F) ∧ E' = E) ∧
    ∀ z₁ z₂ z₃ E₁ E₂ E₃ : ℝ, dG z₃ E₃ = dG z₁ E₁ + dG z₂ E₂ ↔ z₃ * E₃ = z₁ * E₁ + z₂ * E₂ := by
  have f := F_poz
  refine ⟨fun z E G E' k hz hk h h' => ⟨?_, ?_⟩, fun z₁ z₂ z₃ E₁ E₂ E₃ => ?_⟩
  · rw [h, dG]; field_simp
  · rw [h, dG, dG] at h'
    have p : k * z * F ≠ 0 := by positivity
    exact mul_left_cancel₀ p (by linarith)
  · unfold dG; constructor <;> intro h
    · exact mul_left_cancel₀ f.ne' (by linarith)
    · linear_combination (-F) * h

example := brez_koeficientov.1 1 0.80 (dG 1 0.80) 0.80 2 (by norm_num) (by norm_num) rfl (by unfold dG; ring)

/-- Napetost ni odvisna od velikosti (faktor k pri količini), večji z pa sorazmerno poveča −ΔG.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#baterija
besedilo: »Iz istega razloga $E^\circ$ ne množimo s koeficienti; z $z$ se poveča le $\Delta_\mathrm{r}G^\circ = -zFE^\circ$« -/
theorem baterija (z E k : ℝ) (hz : 0 < z) (hk : 0 < k) : dG (k * z) E = k * dG z E ∧ -dG (k * z) E / (k * z * F) = E := by
  have f := F_poz
  unfold dG
  exact ⟨by ring, by field_simp⟩

example := baterija 2 1.5 3 (by norm_num) (by norm_num)

/-- Srebro: tudi za podvojeno polreakcijo 2 Ag⁺ + 2 e⁻ → 2 Ag je potencial 0,80 V, ne 1,60 V.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#napaka-mnozenje
besedilo: »Pri $\mathrm{Ag^+ + e^- \to Ag}$ ostane $E^\circ = 0{,}80\,\mathrm{V}$, tudi če polreakcijo pomnožimo z $2$« -/
theorem napaka_mnozenje (E' : ℝ) (h : 2 * dG 1 0.80 = dG (2 * 1) E') : E' = 0.80 ∧ E' ≠ 2 * 0.80 := by
  have := (brez_koeficientov.1 1 0.80 _ E' 2 (by norm_num) (by norm_num) rfl h).2
  exact ⟨this, by rw [this]; norm_num⟩

example := napaka_mnozenje 0.80 (by unfold dG; ring)

/-- Izpeljava ΔG = −zFE iz dela, izrek o spontanosti in neodvisnost potenciala od koeficientov.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#znam-gibbs
besedilo: »zvezo $\Delta_\mathrm{r}G = -zFE$ z izpeljavo iz električnega dela, izrek o spontanosti in dokaz, zakaj $E^\circ$ ne množimo s koeficienti;« -/
theorem znam_gibbs (z E naboj w G k : ℝ) (hz : 0 < z) (hk : 0 < k) (hq : naboj = z * F) (hw : w = naboj * E) (hG : w = -G) :
    G = -z * F * E ∧ (G < 0 ↔ 0 < E) ∧ ∀ E' : ℝ, k * G = dG (k * z) E' → E' = E := by
  have e : G = dG z E := by unfold dG; rw [hq] at hw; linarith
  exact ⟨e, by rw [e]; exact spontano hz, fun E' h => (brez_koeficientov.1 z E G E' k hz hk e h).2⟩

example := (znam_gibbs 1 1 F F (-F) 2 (by norm_num) (by norm_num) (by ring) (by ring) (by ring)).2.2 1 (by unfold dG; ring)

/-- Napetost člena Ag/Zn iz obeh potencialov; vsota (0,04) in podvojeni potencial srebra dasta druge vrednosti.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#kviz-srebro-cink
besedilo: »$E^\circ = E^\circ_\text{katode} - E^\circ_\text{anode} = 0{,}80 - (-0{,}76) = 1{,}56\,\mathrm{V}$.« -/
theorem kviz_srebro_cink (E : ℝ) (h : dG 2 E = dG 2 0.80 - dG 2 (-0.76)) : E = 0.80 - (-0.76) ∧ E = 1.56 ∧ E ≠ 0.80 + (-0.76) ∧ E ≠ 2 * 0.80 - (-0.76) := by
  have e := napetost_clena 2 E 0.80 (-0.76) (by norm_num) h
  rw [e]; norm_num

example := kviz_srebro_cink 1.56 (by unfold dG; ring)

/-- Primer s permanganatom: E° = 1,51 − 0,77 = 0,74 V > 0; pri zamenjanih elektrodah bi bila napetost negativna.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p2-napetost
besedilo: »Napetost: katoda je permanganat (redukcija), anoda železo: $E^\circ = 1{,}51 - 0{,}77 = 0{,}74\,\mathrm{V} > 0$.« -/
theorem p2_napetost (E : ℝ) (h : dG 5 E = dG 5 1.51 - dG 5 0.77) : E = 1.51 - 0.77 ∧ E = 0.74 ∧ 0 < E ∧ clen 0.77 1.51 < 0 := by
  have e := napetost_clena 5 E 1.51 0.77 (by norm_num) h
  rw [e, clen]; norm_num

example := p2_napetost 0.74 (by unfold dG; ring)

/-- Odgovor: vse urejene enačbe s temi snovmi so večkratniki zapisane, pri E° = 0,74 V je ΔG° < 0.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p2-odgovor
besedilo: »$\mathrm{MnO_4^- + 8\,H^+ + 5\,Fe^{2+} \to Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$; reakcija je spontana ($E^\circ = 0{,}74\,\mathrm{V}$)« -/
theorem p2_odgovor : Urejena [(1, MnO4), (8, Hp), (5, ion .Fe 2)] [(1, ion .Mn 2), (5, ion .Fe 3), (4, H2O)] ∧
    (∀ a b c d e f : ℤ, Urejena [(a, MnO4), (b, Hp), (c, ion .Fe 2)] [(d, ion .Mn 2), (e, ion .Fe 3), (f, H2O)] ↔ b = 8 * a ∧ c = 5 * a ∧ d = a ∧ e = 5 * a ∧ f = 4 * a) ∧
    clen 1.51 0.77 = 0.74 ∧ dG 5 0.74 < 0 :=
  ⟨by intro x; cases x <;> rfl, permanganat, by norm_num [clen], (spontano (by norm_num)).2 (by norm_num)⟩

/-- Železo in cink: pri E°(Zn²⁺/Zn) = −0,76 < E°(Fe²⁺/Fe) = −0,44 je člen s cinkovo anodo in železovo katodo spontan, obratni ne; železo se s kisikom (+1,23) oksidira spontano.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#cinkanje
besedilo: »Železo se na vlažnem zraku oksidira ($E^\circ(\mathrm{Fe^{2+}/Fe}) = -0{,}44\,\mathrm{V}$, kisik pa ima $+1{,}23\,\mathrm{V}$). Pri **cinkanju** se ob poškodbi prevleke raztaplja cink ($-0{,}76\,\mathrm{V}$), železo pa ostane zaščiteno« -/
theorem cinkanje (z : ℝ) (hz : 0 < z) : dG z (clen 1.23 (-0.44)) < 0 ∧ dG z (clen (-0.44) (-0.76)) < 0 ∧ ¬ dG z (clen (-0.76) (-0.44)) < 0 := by
  rw [spontano hz, spontano hz, spontano hz]; norm_num [clen]

example := cinkanje 2 (by norm_num)

/-- Aluminij kot anoda in srebro kot katoda: napetost 2,46 V > 0, zato je oksidacija aluminija s srebrovimi ioni spontana.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#kviz-zlicka
besedilo: »Aluminij ima zelo nizek potencial ($E^\circ(\mathrm{Al^{3+}/Al}) = -1{,}66\,\mathrm{V}$) in je močan reducent, $\mathrm{Ag^+}$ ($+0{,}80\,\mathrm{V}$) pa elektrone rad sprejme« -/
theorem kviz_zlicka (z : ℝ) (hz : 0 < z) : clen 0.80 (-1.66) = 2.46 ∧ dG z (clen 0.80 (-1.66)) < 0 ∧ ¬ dG z (clen (-1.66) 0.80) < 0 := by
  rw [spontano hz, spontano hz]; norm_num [clen]

example := kviz_zlicka 3 (by norm_num)

/-! ## Nernstova enačba -/

/-- pomozno -/
theorem nernst_ {z E E0 R T Q : ℝ} (hz : 0 < z) (h : dG z E = dG z E0 + R * T * Real.log Q) : E = E0 - R * T / (z * F) * Real.log Q := by
  have f := F_poz
  have p : z * F ≠ 0 := by positivity
  unfold dG at h
  refine mul_left_cancel₀ p ?_
  have : z * F * (E0 - R * T / (z * F) * Real.log Q) = z * F * E0 - R * T * Real.log Q := by field_simp
  rw [this]; linarith

/-- RT ln 10/F pri 298,15 K na štiri decimalke.
pomozno -/
theorem faktor : |8.314 * 298.15 * Real.log 10 / F - 0.0592| < 0.00005 := by
  have k := ln10
  have a : 0.05915 < 8.314 * 298.15 * Real.log 10 / F := by rw [lt_div_iff₀ F_poz, F]; linarith [k.1]
  have b : 8.314 * 298.15 * Real.log 10 / F < 0.05925 := by rw [div_lt_iff₀ F_poz, F]; linarith [k.2]
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem prehod {z : ℝ} (hz : 0 < z) (R T Q : ℝ) : R * T / (z * F) * Real.log Q = R * T * Real.log 10 / F / z * Real.logb 10 Q := by
  have l : Real.log 10 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  have f := F_poz
  rw [Real.logb]; field_simp

/-- Nernstova enačba iz ΔG = ΔG° + RT ln Q; pri 298,15 K je faktor pred log₁₀ Q enak c/z s c = 0,0592 na štiri decimalke.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#nernst
besedilo: »$$E = E^\circ - \frac{RT}{zF}\ln Q, \qquad \text{pri } 25\,^\circ\mathrm{C}: \quad E = E^\circ - \frac{0{,}0592\,\mathrm{V}}{z}\log Q.$$« -/
theorem nernst (z E E0 R T Q : ℝ) (hz : 0 < z) (h : dG z E = dG z E0 + R * T * Real.log Q) : E = E0 - R * T / (z * F) * Real.log Q ∧
    (R = 8.314 → T = 298.15 → ∃ c : ℝ, |c - 0.0592| < 0.00005 ∧ E = E0 - c / z * Real.logb 10 Q) := by
  have e := nernst_ hz h
  exact ⟨e, fun hR hT => ⟨_, faktor, by rw [e, prehod hz, hR, hT]⟩⟩

example := (nernst 2 1.1 1.1 8.314 298.15 1 (by norm_num) (by simp)).2 rfl rfl

/-- Izpeljava: vstavimo ΔG = −zFE in delimo z −zF; faktor RT ln 10/F ≈ 0,0592.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#nernst-izpeljava
besedilo: »za reakcijsko Gibbsovo energijo velja $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$. Vstavimo $\Delta_\mathrm{r}G = -zFE$ in $\Delta_\mathrm{r}G^\circ = -zFE^\circ$ ter delimo z $-zF$. Pri $T = 298{,}15\,\mathrm{K}$ je $RT\ln 10/F = 0{,}0592\,\mathrm{V}$« -/
theorem nernst_izpeljava (z E E0 R T Q G G0 : ℝ) (hz : 0 < z) (h : G = G0 + R * T * Real.log Q) (h1 : G = -z * F * E) (h2 : G0 = -z * F * E0) :
    -z * F * E = -z * F * E0 + R * T * Real.log Q ∧ E = E0 - R * T / (z * F) * Real.log Q ∧ |8.314 * 298.15 * Real.log 10 / F - 0.0592| < 0.00005 := by
  have k : -z * F * E = -z * F * E0 + R * T * Real.log Q := by rw [← h1, ← h2, h]
  exact ⟨k, nernst_ hz k, faktor⟩

example := nernst_izpeljava 1 0 0 1 1 1 0 0 (by norm_num) (by simp) (by simp) (by simp)

/-- Naloga 2 a), prvi korak.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n2-nernst
besedilo: »a) Vstavimo $\Delta_\mathrm{r}G = -zFE$ in $\Delta_\mathrm{r}G^\circ = -zFE^\circ$: $-zFE = -zFE^\circ + RT\ln Q$. Delimo z $-zF$: $E = E^\circ - \dfrac{RT}{zF}\ln Q$.« -/
theorem n2_nernst (z E E0 R T Q G G0 : ℝ) (hz : 0 < z) (h : G = G0 + R * T * Real.log Q) (h1 : G = -z * F * E) (h2 : G0 = -z * F * E0) :
    -z * F * E = -z * F * E0 + R * T * Real.log Q ∧ E = E0 - R * T / (z * F) * Real.log Q :=
  have k := nernst_izpeljava z E E0 R T Q G G0 hz h h1 h2
  ⟨k.1, k.2.1⟩

example := n2_nernst 1 0 0 1 1 1 0 0 (by norm_num) (by simp) (by simp) (by simp)

/-- Prehod na desetiški logaritem: ln Q = ln 10 · log Q, faktor (tudi z zaokroženim 2,303) je 0,0592 na štiri decimalke.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n2-faktor
besedilo: »Z $\ln Q = \ln 10 \cdot \log Q$ in $\dfrac{RT\ln 10}{F} = \dfrac{8{,}314 \cdot 298{,}15 \cdot 2{,}303}{96\,485}\,\mathrm{V} = 0{,}0592\,\mathrm{V}$ dobimo $E = E^\circ - \dfrac{0{,}0592\,\mathrm{V}}{z}\log Q$.« -/
theorem n2_faktor (z E E0 Q : ℝ) (hz : 0 < z) (h : E = E0 - 8.314 * 298.15 / (z * F) * Real.log Q) : Real.log Q = Real.log 10 * Real.logb 10 Q ∧
    |8.314 * 298.15 * Real.log 10 / F - 0.0592| < 0.00005 ∧ |(8.314 * 298.15 * 2.303 / 96485 : ℝ) - 0.0592| < 0.00005 ∧
    E = E0 - 8.314 * 298.15 * Real.log 10 / F / z * Real.logb 10 Q := by
  refine ⟨?_, faktor, by norm_num [abs_lt], by rw [h, prehod hz]⟩
  rw [Real.logb]; field_simp [(Real.log_pos (show (1 : ℝ) < 10 by norm_num)).ne']

example := n2_faktor 2 1.1 1.1 1 (by norm_num) (by simp)

/-- pomozno -/
theorem ravn_iff {z E0 L : ℝ} (hz : 0 < z) : 0 = E0 - 0.0592 / z * L ↔ L = z * E0 / 0.0592 := by
  rw [eq_div_iff (by norm_num), eq_comm, sub_eq_zero]
  constructor <;> intro h
  · rw [h]; field_simp
  · rw [div_mul_eq_mul_div, eq_div_iff hz.ne']; linarith

/-- V ravnotežju je ΔG = 0, zato E = 0; z Q = K iz Nernstove enačbe sledi log K = zE°/0,0592.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n2-ravnotezje
besedilo: »V ravnotežju je $\Delta_\mathrm{r}G = 0$, zato $E = 0$ in $Q = K$: $0 = E^\circ - \dfrac{0{,}0592\,\mathrm{V}}{z}\log K$, torej $\log K = zE^\circ/0{,}0592\,\mathrm{V}$.« -/
theorem n2_ravnotezje (z E E0 Q K : ℝ) (hz : 0 < z) (hG : dG z E = 0) (hQ : Q = K) (h : E = E0 - 0.0592 / z * Real.logb 10 Q) :
    E = 0 ∧ 0 = E0 - 0.0592 / z * Real.logb 10 K ∧ Real.logb 10 K = z * E0 / 0.0592 := by
  have e : E = 0 := by
    unfold dG at hG
    exact (mul_eq_zero.1 hG).resolve_left (by have := mul_pos hz F_poz; intro g; linarith)
  subst hQ
  have k : 0 = E0 - 0.0592 / z * Real.logb 10 Q := by rw [← h, e]
  exact ⟨e, k, (ravn_iff hz).1 k⟩

example := n2_ravnotezje 1 0 0 1 1 (by norm_num) (by simp [dG]) rfl (by simp)

/-- Ravnotežje: natančno je ΔG° = −RT ln K; z zaokroženim faktorjem log K = zE°/0,0592.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#ravnotezje
besedilo: »V ravnotežju je $\Delta_\mathrm{r}G = 0$, torej $E = 0$ in $Q = K$, zato $\log K = zE^\circ/0{,}0592\,\mathrm{V}$ oziroma $\Delta_\mathrm{r}G^\circ = -RT\ln K$.« -/
theorem ravnotezje (z E E0 R T Q K : ℝ) (hz : 0 < z) (h : dG z E = dG z E0 + R * T * Real.log Q) (hG : dG z E = 0) (hQ : Q = K) :
    E = 0 ∧ dG z E0 = -R * T * Real.log K ∧ (E = E0 - 0.0592 / z * Real.logb 10 Q → Real.logb 10 K = z * E0 / 0.0592) := by
  have e : E = 0 := by
    have hG' := hG
    unfold dG at hG'
    exact (mul_eq_zero.1 hG').resolve_left (by have := mul_pos hz F_poz; intro g; linarith)
  subst hQ
  exact ⟨e, by linarith, fun k => (n2_ravnotezje z E E0 Q Q hz hG rfl k).2.2⟩

example := (ravnotezje 1 0 0 1 1 1 1 (by norm_num) (by simp [dG]) (by simp [dG]) rfl).2.2 (by simp)

/-- Povzetek: ΔG° = −zFE°, spontanost, Nernstova enačba (faktor 0,0592 na štiri decimalke) in log K z zaokroženim faktorjem.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#povzetek-nernst
besedilo: »$\Delta_\mathrm{r}G^\circ = -zFE^\circ$; spontano pri $E > 0$; $E = E^\circ - \tfrac{0{,}0592\,\mathrm{V}}{z}\log Q$; $\log K = zE^\circ/0{,}0592\,\mathrm{V}$.« -/
theorem povzetek_nernst (z E E0 Q K : ℝ) (hz : 0 < z) (h : dG z E = dG z E0 + 8.314 * 298.15 * Real.log Q) : dG z E0 = -z * F * E0 ∧ (dG z E < 0 ↔ 0 < E) ∧
    (∃ c : ℝ, |c - 0.0592| < 0.00005 ∧ E = E0 - c / z * Real.logb 10 Q) ∧ (0 = E0 - 0.0592 / z * Real.logb 10 K ↔ Real.logb 10 K = z * E0 / 0.0592) :=
  ⟨rfl, spontano hz, (nernst z E E0 _ _ Q hz h).2 rfl rfl, ravn_iff hz⟩

example := povzetek_nernst 1 0 0 1 1 (by norm_num) (by simp)

/-- Nernstova enačba iz zveze za ΔG in log K v ravnotežju (E = 0, Q = K).
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#znam-nernst
besedilo: »Nernstovo enačbo z izpeljavo iz $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$ in zvezo $\log K = zE^\circ/0{,}0592\,\mathrm{V}$;« -/
theorem znam_nernst (z E E0 R T Q K : ℝ) (hz : 0 < z) (h : dG z E = dG z E0 + R * T * Real.log Q) : E = E0 - R * T / (z * F) * Real.log Q ∧
    (0 = E0 - 0.0592 / z * Real.logb 10 K ↔ Real.logb 10 K = z * E0 / 0.0592) := ⟨nernst_ hz h, ravn_iff hz⟩

example := znam_nernst 1 0 0 1 1 1 1 (by norm_num) (by simp)

/-! ## Primer 3: Daniellov člen -/

/-- Nernstova enačba pri 25 °C s faktorjem lekcije. -/
noncomputable def E25 (z E0 Q : ℝ) : ℝ := E0 - 0.0592 / z * Real.logb 10 Q

/-- Obrazci za reakcijo Zn + Cu²⁺ → Zn²⁺ + Cu (z = 2 elektrona): napetost, ΔG°, Nernstova enačba s Q = [Zn²⁺]/[Cu²⁺] in log K.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p3-obrazci
besedilo: »$E^\circ = E^\circ_\text{katode} - E^\circ_\text{anode}$, $\quad \Delta_\mathrm{r}G^\circ = -zFE^\circ$, $\quad E = E^\circ - \dfrac{0{,}0592\,\mathrm{V}}{z}\log\dfrac{[\mathrm{Zn^{2+}}]}{[\mathrm{Cu^{2+}}]}$, $\quad \log K = \dfrac{zE^\circ}{0{,}0592\,\mathrm{V}}$« -/
theorem p3_obrazci (E0 Ek Ea zn cu K : ℝ) (h : dG 2 E0 = dG 2 Ek - dG 2 Ea) : E0 = Ek - Ea ∧ dG 2 E0 = -2 * F * E0 ∧
    E25 2 E0 (zn ^ 1 * 1 / (1 * cu ^ 1)) = E0 - 0.0592 / 2 * Real.logb 10 (zn / cu) ∧ (E25 2 E0 K = 0 ↔ Real.logb 10 K = 2 * E0 / 0.0592) :=
  ⟨napetost_clena 2 E0 Ek Ea (by norm_num) h, rfl, by rw [E25]; simp, by rw [eq_comm, E25]; exact ravn_iff (by norm_num)⟩

example := p3_obrazci 1.10 0.34 (-0.76) 0.010 1.0 1 (by unfold dG; ring)

/-- Standardna napetost Daniellovega člena; z bakrom kot katodo je pozitivna, obratno negativna.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p3-napetost
besedilo: »$E^\circ = 0{,}34 - (-0{,}76) = 1{,}10\,\mathrm{V}$ (baker ima višji potencial, zato je katoda).« -/
theorem p3_napetost (E : ℝ) (h : dG 2 E = dG 2 0.34 - dG 2 (-0.76)) : E = 0.34 - (-0.76) ∧ E = 1.10 ∧ (-0.76 : ℝ) < 0.34 ∧ clen (-0.76) 0.34 < 0 := by
  have e := napetost_clena 2 E 0.34 (-0.76) (by norm_num) h
  rw [e, clen]; norm_num

example := p3_napetost 1.10 (by unfold dG; ring)

/-- ΔG° pri z = 2 in E° = 1,10 V.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p3-gibbs
besedilo: »$\Delta_\mathrm{r}G^\circ = -2 \cdot 96\,485\,\mathrm{C/mol} \cdot 1{,}10\,\mathrm{V} = -2{,}12 \cdot 10^5\,\mathrm{J/mol} = -212\,\mathrm{kJ/mol}$ ($1\,\mathrm{C \cdot V} = 1\,\mathrm{J}$).« -/
theorem p3_gibbs : dG 2 1.10 = -2 * 96485 * 1.10 ∧ |dG 2 1.10 - (-2.12e5)| < 0.005e5 ∧ |dG 2 1.10 / 1000 - (-212)| < 0.5 := by norm_num [dG, F, abs_lt]

/-- pomozno -/
theorem log001 : Real.logb 10 0.010 = -2 := by rw [show (0.010 : ℝ) = 10 ^ (-2 : ℤ) by norm_num, log_pot]; norm_num

/-- Kvocient pri danih koncentracijah in njegov logaritem.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p3-kvocient
besedilo: »Kvocient: $Q = 0{,}010/1{,}0 = 0{,}010$, $\log Q = -2{,}00$ (trdnih kovin ne pišemo).« -/
theorem p3_kvocient (Q zn cu : ℝ) (h1 : zn = 0.010) (h2 : cu = 1.0) (hQ : Q = zn / cu) : Q = 0.010 ∧ Real.logb 10 Q = -2 := by
  have : Q = 0.010 := by rw [hQ, h1, h2]; norm_num
  exact ⟨this, by rw [this, log001]⟩

example := p3_kvocient 0.010 0.010 1.0 rfl rfl (by norm_num)

/-- Napetost pri danih koncentracijah.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p3-e
besedilo: »$E = 1{,}10\,\mathrm{V} - \dfrac{0{,}0592\,\mathrm{V}}{2} \cdot (-2{,}00) = 1{,}10 + 0{,}0592 = 1{,}16\,\mathrm{V}$.« -/
theorem p3_e : E25 2 1.10 (0.010 / 1.0) = 1.10 - 0.0592 / 2 * (-2) ∧ E25 2 1.10 (0.010 / 1.0) = 1.10 + 0.0592 ∧ |E25 2 1.10 (0.010 / 1.0) - 1.16| < 0.005 := by
  have k : E25 2 1.10 (0.010 / 1.0) = 1.10 - 0.0592 / 2 * (-2) := by rw [E25, show (0.010 / 1.0 : ℝ) = 0.010 by norm_num, log001]
  rw [k]; norm_num [abs_lt]

/-- Meji za 10 na 6/37.
pomozno -/
theorem p37 : 1.45 < (10 : ℝ) ^ ((6 : ℝ) / 37) ∧ (10 : ℝ) ^ ((6 : ℝ) / 37) < 1.46 := by
  have h := pot_meje (1.45) (1.46) 37 (6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  push_cast at h
  exact h

/-- pomozno -/
theorem k_ravn {z E0 K : ℝ} (hz : 0 < z) (hK : 0 < K) : E25 z E0 K = 0 ↔ K = (10 : ℝ) ^ (z * E0 / 0.0592) := by
  rw [eq_comm, E25, ravn_iff hz, log_iff hK]

/-- Konstanta ravnotežja: E = 0 pri Q = K da log K ≈ 37,2 in K ≈ 1,5·10³⁷.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p3-k
besedilo: »V ravnotežju je $E = 0$ in $Q = K$: $\log K = 2 \cdot 1{,}10/0{,}0592 = 37{,}2$, $K \approx 1{,}5 \cdot 10^{37}$.« -/
theorem p3_k (K : ℝ) (hK : 0 < K) (h : E25 2 1.10 K = 0) : Real.logb 10 K = 2 * 1.10 / 0.0592 ∧ |Real.logb 10 K - 37.2| < 0.05 ∧ |K - 1.5e37| < 0.05e37 := by
  have k := (k_ravn (by norm_num) hK).1 h
  have l := (log_iff hK _).2 k
  have e : K = (10 : ℝ) ^ (37 : ℕ) * (10 : ℝ) ^ ((6 : ℝ) / 37) := by
    rw [k, ← Real.rpow_natCast, ← Real.rpow_add (by norm_num)]; congr 1; norm_num
  refine ⟨l, by rw [l]; norm_num [abs_lt], ?_⟩
  have m := p37
  rw [e, abs_lt]; constructor <;> linarith [m.1, m.2]

/-- pomozno -/
theorem ob_k {z E0 : ℝ} (hz : 0 < z) : 0 < (10 : ℝ) ^ (z * E0 / 0.0592) ∧ E25 z E0 ((10 : ℝ) ^ (z * E0 / 0.0592)) = 0 :=
  ⟨by positivity, (k_ravn hz (by positivity)).2 rfl⟩

example := p3_k _ ((ob_k (z := 2) (E0 := 1.10) (by norm_num)).1) ((ob_k (by norm_num)).2)

/-- Meji za 10 na 14/37.
pomozno -/
theorem p14 : 2.385 < (10 : ℝ) ^ ((14 : ℝ) / 37) ∧ (10 : ℝ) ^ ((14 : ℝ) / 37) < 2.395 := by
  have h := pot_meje (2.385) (2.395) 37 (14) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  push_cast at h
  exact h

/-- pomozno -/
theorem q_iff {z E0 E Q : ℝ} (hz : 0 < z) : E25 z E0 Q = E ↔ Real.logb 10 Q = z * (E0 - E) / 0.0592 := by
  rw [E25, eq_div_iff (by norm_num)]
  constructor <;> intro h
  · rw [← h]; field_simp; ring
  · have : Real.logb 10 Q = z * (E0 - E) / 0.0592 := by rw [eq_div_iff (by norm_num)]; exact h
    rw [this]; field_simp; ring

/-- pomozno -/
theorem p3_q {Q : ℝ} (hQ : 0 < Q) (h : E25 2 1.10 Q = 1.00) : Real.logb 10 Q = 2 * (1.10 - 1.00) / 0.0592 ∧ 2.385e3 < Q ∧ Q < 2.395e3 := by
  have l := (q_iff (by norm_num)).1 h
  have k := (log_iff hQ _).1 l
  have e : Q = (10 : ℝ) ^ (3 : ℕ) * (10 : ℝ) ^ ((14 : ℝ) / 37) := by
    rw [k, ← Real.rpow_natCast, ← Real.rpow_add (by norm_num)]; congr 1; norm_num
  have m := p14
  exact ⟨l, by rw [e]; linarith [m.1], by rw [e]; linarith [m.2]⟩

/-- pomozno -/
theorem p3_ob : 0 < (10 : ℝ) ^ (2 * (1.10 - 1.00) / 0.0592 : ℝ) ∧ E25 2 1.10 ((10 : ℝ) ^ (2 * (1.10 - 1.00) / 0.0592 : ℝ)) = 1.00 :=
  ⟨by positivity, (q_iff (by norm_num)).2 ((log_iff (by positivity) _).2 rfl)⟩

/-- Obratno vprašanje: splošno log Q = z(E° − E')/0,0592, pri E' = 1,00 V je log Q ≈ 3,38 in Q ≈ 2,39·10³.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p3-obratno
besedilo: »Obratno vprašanje: iz Nernstove enačbe izrazimo $\log Q = \dfrac{z(E^\circ - E')}{0{,}0592\,\mathrm{V}} = \dfrac{2 \cdot 0{,}10}{0{,}0592} = 3{,}38$, torej $Q = 2{,}39 \cdot 10^3$.« -/
theorem p3_obratno (Q : ℝ) (hQ : 0 < Q) (h : E25 2 1.10 Q = 1.00) : (∀ z E0 E' q : ℝ, 0 < z → 0 < q → (E25 z E0 q = E' ↔ Real.logb 10 q = z * (E0 - E') / 0.0592)) ∧
    Real.logb 10 Q = 2 * 0.10 / 0.0592 ∧ |Real.logb 10 Q - 3.38| < 0.005 ∧ |Q - 2.39e3| < 0.005e3 := by
  have k := p3_q hQ h
  refine ⟨fun z E0 E' q hz _ => q_iff hz, by rw [k.1]; norm_num, by rw [k.1]; norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> linarith [k.2.1, k.2.2]

example := p3_obratno _ (p3_ob.1) (p3_ob.2)
example := (p3_obratno _ (p3_ob.1) (p3_ob.2)).1 2 1.10 1.00 1 (by norm_num) (by norm_num)

/-- Potrebna koncentracija Cu²⁺ pri nespremenjeni [Zn²⁺].
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p3-cu
besedilo: »$[\mathrm{Cu^{2+}}] = [\mathrm{Zn^{2+}}]/Q = 0{,}010/(2{,}39 \cdot 10^3)\,\mathrm{mol/L} \approx 4{,}2 \cdot 10^{-6}\,\mathrm{mol/L}$.« -/
theorem p3_cu (cu : ℝ) (hc : 0 < cu) (h : E25 2 1.10 (0.010 / cu) = 1.00) : cu = 0.010 / (0.010 / cu) ∧ |(0.010 / 2.39e3 : ℝ) - 4.2e-6| < 0.05e-6 ∧ |cu - 4.2e-6| < 0.05e-6 := by
  have k := p3_q (Q := 0.010 / cu) (by positivity) h
  have a := (lt_div_iff₀ hc).1 k.2.1
  have b := (div_lt_iff₀ hc).1 k.2.2
  refine ⟨by field_simp, by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem p3_cu_ob : 0 < 0.010 / (10 : ℝ) ^ (2 * (1.10 - 1.00) / 0.0592 : ℝ) ∧ E25 2 1.10 (0.010 / (0.010 / (10 : ℝ) ^ (2 * (1.10 - 1.00) / 0.0592 : ℝ))) = 1.00 := by
  refine ⟨by positivity, ?_⟩
  rw [div_div_cancel₀ (by norm_num)]; exact p3_ob.2

example := p3_cu _ (p3_cu_ob.1) (p3_cu_ob.2)

/-- Odgovor: vse štiri vrednosti; manj Zn²⁺ poveča napetost (splošno), z 1,16 na 1,00 V pade za 0,16 V šele pri [Cu²⁺] ≈ 4,2·10⁻⁶, ker desetkratno redčenje zniža E le za 0,0296 V.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p3-odgovor
besedilo: »$E^\circ = 1{,}10\,\mathrm{V}$, $\Delta_\mathrm{r}G^\circ \approx -212\,\mathrm{kJ/mol}$, pri danih koncentracijah $E \approx 1{,}16\,\mathrm{V}$ (manj produkta $\mathrm{Zn^{2+}}$ poveča napetost), $K \approx 1{,}5 \cdot 10^{37}$: reakcija praktično poteče do konca. Da napetost pade na $1{,}00\,\mathrm{V}$ (le za $0{,}16\,\mathrm{V}$), moramo $\mathrm{Cu^{2+}}$ razredčiti na okoli $4{,}2 \cdot 10^{-6}\,\mathrm{mol/L}$: napetost je od koncentracij odvisna le logaritemsko« -/
theorem p3_odgovor (K cu : ℝ) (hK : 0 < K) (h : E25 2 1.10 K = 0) (hc : 0 < cu) (hcu : E25 2 1.10 (0.010 / cu) = 1.00) : clen 0.34 (-0.76) = 1.10 ∧
    |dG 2 1.10 / 1000 - (-212)| < 0.5 ∧ |E25 2 1.10 (0.010 / 1.0) - 1.16| < 0.005 ∧ (∀ a b c : ℝ, 0 < a → a < b → 0 < c → E25 2 1.10 (b / c) < E25 2 1.10 (a / c)) ∧
    |K - 1.5e37| < 0.05e37 ∧ (1.16 - 1.00 : ℝ) = 0.16 ∧ |cu - 4.2e-6| < 0.05e-6 ∧
    ∀ a c : ℝ, 0 < a → 0 < c → E25 2 1.10 (a / c) - E25 2 1.10 (a / (c / 10)) = 0.0296 := by
  refine ⟨by norm_num [clen], p3_gibbs.2.2, p3_e.2.2, fun a b c ha hab hc => ?_, (p3_k K hK h).2.2, by norm_num, (p3_cu cu hc hcu).2.2, fun a c ha hc => ?_⟩
  · have : Real.logb 10 (a / c) < Real.logb 10 (b / c) := Real.logb_lt_logb (by norm_num) (by positivity) (div_lt_div_of_pos_right hab hc)
    unfold E25; linarith
  · have : Real.logb 10 (a / (c / 10)) = Real.logb 10 (a / c) + 1 := by
      rw [show a / (c / 10) = a / c * 10 by field_simp, Real.logb_mul (by positivity) (by norm_num), Real.logb_self_eq_one (by norm_num)]
    unfold E25; rw [this]; ring

example := p3_odgovor _ _ ((ob_k (z := 2) (E0 := 1.10) (by norm_num)).1) ((ob_k (by norm_num)).2) (p3_cu_ob.1) (p3_cu_ob.2)
example := (p3_odgovor _ _ ((ob_k (z := 2) (E0 := 1.10) (by norm_num)).1) ((ob_k (by norm_num)).2) (p3_cu_ob.1) (p3_cu_ob.2)).2.2.2.1 0.010 1.0 1.0 (by norm_num) (by norm_num) (by norm_num)
example := (p3_odgovor _ _ ((ob_k (z := 2) (E0 := 1.10) (by norm_num)).1) ((ob_k (by norm_num)).2) (p3_cu_ob.1) (p3_cu_ob.2)).2.2.2.2.2.2.2 0.010 1.0 (by norm_num) (by norm_num)

/-! ## Faradayev zakon in elektroliza -/

/-- Iz Q = It, n(e⁻) = Q/F, n = n(e⁻)/z in m = nM sledi m = ItM/(zF).
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#faraday
besedilo: »$$m = \frac{I\,t\,M}{z\,F}.$$« -/
theorem faraday (Q I t ne n z M m : ℝ) (h1 : Q = I * t) (h2 : ne * F = Q) (h3 : z * n = ne) (h4 : m = n * M) (hz : 0 < z) : m = I * t * M / (z * F) := by
  have f := F_poz
  rw [eq_div_iff (by positivity), h4, ← h1, ← h2, ← h3]; ring

example := faraday F F 1 1 1 1 2 2 (by ring) (by ring) (by ring) (by ring) (by norm_num)

/-- Izpeljava s stransko reakcijo: če se za snov porabi le del Q' < Q naboja, je masa manjša.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#faraday-izpeljava
besedilo: »*Izpeljava:* naboj je $Q = It$, množina elektronov $n(\mathrm{e^-}) = Q/F$, množina snovi $n = n(\mathrm{e^-})/z$ in masa $m = nM$. Če del toka porabi stranska reakcija (npr. nastanek vodika), se izloči manj.« -/
theorem faraday_izpeljava (Q I t ne n z M m : ℝ) (h1 : Q = I * t) (h2 : ne = Q / F) (h3 : n = ne / z) (h4 : m = n * M) (hz : 0 < z) (hM : 0 < M) :
    m = I * t * M / (z * F) ∧ ∀ Q' m' : ℝ, Q' < Q → m' = Q' / F / z * M → m' < m := by
  have f := F_poz
  refine ⟨by rw [h4, h3, h2, h1]; field_simp, fun Q' m' hQ hm => ?_⟩
  rw [hm, h4, h3, h2]
  exact mul_lt_mul_of_pos_right (div_lt_div_of_pos_right (div_lt_div_of_pos_right hQ f) hz) hM

example := (faraday_izpeljava F F 1 1 1 1 2 2 (by ring) (by rw [div_self F_poz.ne']) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 0 0 F_poz (by norm_num)

/-- Povzetek zakona s podano Faradayevo konstanto.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#povzetek-faraday
besedilo: »Elektroliza: $m = ItM/(zF)$, $F = 96\,485\,\mathrm{C/mol}$.« -/
theorem povzetek_faraday (I t n z M m : ℝ) (h : z * n * 96485 = I * t) (h4 : m = n * M) (hz : 0 < z) : m = I * t * M / (z * F) ∧ F = 96485 :=
  ⟨faraday (I * t) I t (z * n) n z M m rfl (by unfold F; exact h) rfl h4 hz, rfl⟩

example := povzetek_faraday 96485 1 1 1 2 2 (by norm_num) (by norm_num) (by norm_num)

/-- Obrazci primera z istimi koraki.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p4-obrazci
besedilo: »$Q = I\,t$, $\quad n(\mathrm{e^-}) = \dfrac{Q}{F}$, $\quad m = \dfrac{I\,t\,M}{z\,F}$« -/
theorem p4_obrazci (Q I t ne n z M m : ℝ) (h1 : Q = I * t) (h2 : ne * F = Q) (h3 : z * n = ne) (h4 : m = n * M) (hz : 0 < z) : Q = I * t ∧ ne = Q / F ∧ m = I * t * M / (z * F) :=
  ⟨h1, by rw [eq_div_iff F_poz.ne']; exact h2, faraday Q I t ne n z M m h1 h2 h3 h4 hz⟩

example := p4_obrazci F F 1 1 1 1 2 2 (by ring) (by ring) (by ring) (by ring) (by norm_num)

/-- Polreakcija Ag⁺ + z e⁻ → Ag je urejena natanko pri z = 1.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p4-z
besedilo: »Na katodi: $\mathrm{Ag^+ + e^- \to Ag}$, zato je $z = 1$ (vsak ion sprejme en elektron).« -/
theorem p4_z (z : ℤ) : Urejena [(1, ion .Ag 1), (z, el)] [(1, ion .Ag 0)] ↔ z = 1 := by
  constructor
  · intro h; have := h .q; simp [skupaj, ion, el] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- 20,0 minute v sekundah.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p4-cas
besedilo: »Čas v sekundah: $t = 20{,}0 \cdot 60 = 1200\,\mathrm{s}$, ker je amper coulomb na sekundo.« -/
theorem p4_cas (tmin t : ℝ) (h : tmin = 20.0) (ht : t = tmin * 60) : t = 1200 := by rw [ht, h]; norm_num

example := p4_cas 20.0 1200 rfl (by norm_num)

/-- Naboj pri 0,500 A v 20,0 minute.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p4-naboj
besedilo: »Naboj: $Q = It = 0{,}500\,\mathrm{A} \cdot 1200\,\mathrm{s} = 600\,\mathrm{C}$.« -/
theorem p4_naboj (Q I t : ℝ) (h1 : Q = I * t) (hI : I = 0.500) (ht : t = 20.0 * 60) : Q = 0.500 * 1200 ∧ Q = 600 := by rw [h1, hI, ht]; norm_num

example := p4_naboj 600 0.500 1200 (by norm_num) rfl (by norm_num)

/-- Množina elektronov, enaka množina srebra (z = 1) in masa iz podatkov naloge.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#p4-masa
besedilo: »$n(\mathrm{e^-}) = 600/96\,485 = 0{,}006\,219\,\mathrm{mol}$, in ker je $z = 1$, je to tudi $n(\mathrm{Ag})$. Masa: $m = 0{,}006\,219 \cdot 107{,}87\,\mathrm{g} \approx 0{,}671\,\mathrm{g}$ srebra.« -/
theorem p4_masa (ne nAg m : ℝ) (h2 : ne * F = 0.500 * (20.0 * 60)) (h3 : 1 * nAg = ne) (h4 : m = nAg * 107.87) : ne = 600 / 96485 ∧ |ne - 0.006219| < 0.0000005 ∧ nAg = ne ∧
    |(0.006219 * 107.87 : ℝ) - 0.671| < 0.0005 ∧ |m - 0.671| < 0.0005 := by
  have e : ne = 600 / 96485 := by unfold F at h2; rw [eq_div_iff (by norm_num), h2]; norm_num
  have a : nAg = ne := by linarith
  refine ⟨e, by rw [e]; norm_num [abs_lt], a, by norm_num [abs_lt], by rw [h4, a, e]; norm_num [abs_lt]⟩

example := p4_masa (600 / 96485) (600 / 96485) (600 / 96485 * 107.87) (by unfold F; norm_num) (by norm_num) rfl

/-- Kdor vstavi čas v minutah, dobi šestdesetkrat premajhno maso.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#napaka-minute
besedilo: »**Čas v minutah pri Faradayu.** V $m = ItM/(zF)$ je $t$ v sekundah, $I$ v amperih.« -/
theorem napaka_minute (I tmin M z : ℝ) (hI : 0 < I) (ht : 0 < tmin) (hM : 0 < M) (hz : 0 < z) :
    I * (tmin * 60) * M / (z * F) = 60 * (I * tmin * M / (z * F)) ∧ I * tmin * M / (z * F) < I * (tmin * 60) * M / (z * F) := by
  have f := F_poz
  have e : I * (tmin * 60) * M / (z * F) = 60 * (I * tmin * M / (z * F)) := by ring
  have p : 0 < I * tmin * M / (z * F) := by positivity
  exact ⟨e, by rw [e]; linarith⟩

example := napaka_minute 0.5 20 107.87 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Aluminij (z = 3, M = 26,98 g/mol, podatek periodnega sistema): 1 kg potrebuje ≈ 1,07·10⁷ C, pri 4 V je to ≈ 12 kWh.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#aluminij
besedilo: »Za $1\,\mathrm{kg}$ aluminija je potrebnih $Q = mzF/M \approx 1{,}07 \cdot 10^7\,\mathrm{C}$; pri napetosti celice okoli $4\,\mathrm{V}$ je to okoli $12\,\mathrm{kWh}$« -/
theorem aluminij (Q n : ℝ) (h : 1000 = n * 26.98) (hQ : Q = 3 * n * F) : Q = 1000 * 3 * F / 26.98 ∧ |Q - 1.07e7| < 0.005e7 ∧ |Q * 4 / 3.6e6 - 12| < 0.5 := by
  have e : n = 1000 / 26.98 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  have q : Q = 1000 * 3 * F / 26.98 := by rw [hQ, e]; ring
  exact ⟨q, by rw [q]; unfold F; norm_num [abs_lt], by rw [q]; unfold F; norm_num [abs_lt]⟩

example := aluminij (3 * (1000 / 26.98) * F) (1000 / 26.98) (by norm_num) rfl

/-- Dihalna veriga: razlika potencialov 1,14 V in dva elektrona data ≈ −220 kJ/mol.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#dihalna-veriga
besedilo: »V dihalni verigi gredo elektroni od NADH ($E^{\circ\prime} \approx -0{,}32\,\mathrm{V}$) do kisika ($E^{\circ\prime} \approx +0{,}82\,\mathrm{V}$ pri $\mathrm{pH} = 7$), kar ustreza $\Delta G^{\circ\prime} = -2F \cdot 1{,}14\,\mathrm{V} \approx -220\,\mathrm{kJ/mol}$« -/
theorem dihalna_veriga : clen 0.82 (-0.32) = 1.14 ∧ dG 2 (clen 0.82 (-0.32)) = -2 * F * 1.14 ∧ |dG 2 (clen 0.82 (-0.32)) / 1000 - (-220)| < 0.5 := by
  norm_num [clen, dG, F, abs_lt]

/-! ## Korak za korakom: pobakrenje -/

/-- Cu²⁺ + z e⁻ → Cu je urejena natanko pri z = 2.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#k-z
besedilo: »**Polreakcija na katodi:** $\mathrm{Cu^{2+} + 2\,e^- \to Cu}$, torej $z = 2$.« -/
theorem k_z (z : ℤ) : Urejena [(1, ion .Cu 2), (z, el)] [(1, ion .Cu 0)] ↔ z = 2 := by
  constructor
  · intro h; have := h .q; simp [skupaj, ion, el] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- 30,0 minute v sekundah.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#k-cas
besedilo: »**Čas v sekundah:** $t = 30{,}0 \cdot 60 = 1800\,\mathrm{s}$.« -/
theorem k_cas (tmin t : ℝ) (h : tmin = 30.0) (ht : t = tmin * 60) : t = 1800 := by rw [ht, h]; norm_num

example := k_cas 30.0 1800 rfl (by norm_num)

/-- Naboj pri 2,00 A v 30,0 minute.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#k-naboj
besedilo: »**Naboj:** $Q = It = 2{,}00\,\mathrm{A} \cdot 1800\,\mathrm{s} = 3600\,\mathrm{C}$.« -/
theorem k_naboj (Q I t : ℝ) (h1 : Q = I * t) (hI : I = 2.00) (ht : t = 30.0 * 60) : Q = 2.00 * 1800 ∧ Q = 3600 := by rw [h1, hI, ht]; norm_num

example := k_naboj 3600 2.00 1800 (by norm_num) rfl (by norm_num)

/-- pomozno -/
theorem k_ne {ne : ℝ} (h2 : ne * F = 2.00 * (30.0 * 60)) : ne = 3600 / 96485 := by unfold F at h2; rw [eq_div_iff (by norm_num), h2]; norm_num

/-- Množina elektronov iz naboja.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#k-elektroni
besedilo: »**Množina elektronov:** $n(\mathrm{e^-}) = Q/F = 3600/96\,485 = 0{,}037\,31\,\mathrm{mol}$.« -/
theorem k_elektroni (ne : ℝ) (h2 : ne * F = 2.00 * (30.0 * 60)) : ne = 3600 / 96485 ∧ |ne - 0.03731| < 0.000005 := ⟨k_ne h2, by rw [k_ne h2]; norm_num [abs_lt]⟩

example := k_elektroni (3600 / 96485) (by unfold F; norm_num)

/-- Vsak ion bakra sprejme dva elektrona.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#k-baker
besedilo: »**Množina bakra:** $n(\mathrm{Cu}) = n(\mathrm{e^-})/2 = 0{,}018\,66\,\mathrm{mol}$.« -/
theorem k_baker (ne n : ℝ) (h2 : ne * F = 2.00 * (30.0 * 60)) (h3 : 2 * n = ne) : n = ne / 2 ∧ |n - 0.01866| < 0.000005 := by
  have e : n = ne / 2 := by linarith
  exact ⟨e, by rw [e, k_ne h2]; norm_num [abs_lt]⟩

example := k_baker (3600 / 96485) (1800 / 96485) (by unfold F; norm_num) (by norm_num)

/-- Masa izločenega bakra.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#k-masa
besedilo: »**Masa:** $m = 0{,}018\,66 \cdot 63{,}55\,\mathrm{g} \approx 1{,}19\,\mathrm{g}$.« -/
theorem k_masa (ne n m : ℝ) (h2 : ne * F = 2.00 * (30.0 * 60)) (h3 : 2 * n = ne) (h4 : m = n * 63.55) : |(0.01866 * 63.55 : ℝ) - 1.19| < 0.005 ∧ |m - 1.19| < 0.005 := by
  rw [h4, (k_baker ne n h2 h3).1, k_ne h2]; norm_num [abs_lt]

example := k_masa (3600 / 96485) (1800 / 96485) (1800 / 96485 * 63.55) (by unfold F; norm_num) (by norm_num) rfl

/-- Preizkus s Faradayevo enačbo.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#k-preizkus
besedilo: »**Preizkus z enačbo:** $m = \dfrac{ItM}{zF} = \dfrac{2{,}00 \cdot 1800 \cdot 63{,}55}{2 \cdot 96\,485}\,\mathrm{g} = 1{,}19\,\mathrm{g}$.« -/
theorem k_preizkus (ne n m : ℝ) (h2 : ne * F = 2.00 * (30.0 * 60)) (h3 : 2 * n = ne) (h4 : m = n * 63.55) : m = 2.00 * 1800 * 63.55 / (2 * 96485) ∧ |m - 1.19| < 0.005 := by
  refine ⟨?_, (k_masa ne n m h2 h3 h4).2⟩
  rw [h4, (k_baker ne n h2 h3).1, k_ne h2]; norm_num

example := k_preizkus (3600 / 96485) (1800 / 96485) (1800 / 96485 * 63.55) (by unfold F; norm_num) (by norm_num) rfl

/-! ## Naloga 1: člen s permanganatom -/

/-- Kvocient reakcije MnO₄⁻ + 8 H⁺ + 5 Fe²⁺ → Mn²⁺ + 5 Fe³⁺ + 4 H₂O. -/
noncomputable def Qmn (mn fe3 mno4 h fe2 : ℝ) : ℝ := mn * fe3 ^ 5 / (mno4 * h ^ 8 * fe2 ^ 5)

/-- Reakcija z z = 5 (železo odda 5 elektronov, permanganat jih 5 sprejme) in standardna napetost.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n1-reakcija
besedilo: »Permanganat ima višji potencial, zato je katoda; reakcija (Primer 2): $\mathrm{MnO_4^- + 8\,H^+ + 5\,Fe^{2+} \to Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$, $z = 5$, $E^\circ = 1{,}51 - 0{,}77 = 0{,}74\,\mathrm{V}$.« -/
theorem n1_reakcija (z E : ℤ) (E0 : ℝ) (h : dG 5 E0 = dG 5 1.51 - dG 5 0.77) : (0.77 : ℝ) < 1.51 ∧ E0 = 1.51 - 0.77 ∧ E0 = 0.74 ∧
    Urejena [(1, MnO4), (8, Hp), (5, ion .Fe 2)] [(1, ion .Mn 2), (5, ion .Fe 3), (4, H2O)] ∧
    (Urejena [(5, ion .Fe 2)] [(5, ion .Fe 3), (z, el)] ↔ z = 5) ∧ (Urejena [(1, MnO4), (8, Hp), (E, el)] [(1, ion .Mn 2), (4, H2O)] ↔ E = 5) := by
  have k := p2_napetost E0 h
  refine ⟨by norm_num, k.1, k.2.1, by intro x; cases x <;> rfl, ⟨fun g => ?_, ?_⟩, ⟨fun g => ?_, ?_⟩⟩
  · have := g .q; simp [skupaj, ion, el] at this; omega
  · rintro rfl x; cases x <;> rfl
  · have := g .q; simp [skupaj, ion, el, MnO4, Hp, H2O] at this; omega
  · rintro rfl x; cases x <;> rfl

example := n1_reakcija 5 5 0.74 (by unfold dG; ring)

/-- Kvocient pri pH 2,00: 10²².
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n1-kvocient
besedilo: »$[\mathrm{H^+}] = 10^{-2{,}00}\,\mathrm{mol/L}$. Kvocient: $Q = \dfrac{[\mathrm{Mn^{2+}}][\mathrm{Fe^{3+}}]^5}{[\mathrm{MnO_4^-}][\mathrm{H^+}]^8[\mathrm{Fe^{2+}}]^5} = \dfrac{0{,}10 \cdot 0{,}10^5}{0{,}010 \cdot (10^{-2})^8 \cdot 0{,}010^5} = 10^{22}$.« -/
theorem n1_kvocient (h : ℝ) (hh : 0 < h) (hp : -Real.logb 10 h = 2.00) : h = 10 ^ (-2 : ℤ) ∧ Qmn 0.10 0.10 0.010 h 0.010 = 0.10 * 0.10 ^ 5 / (0.010 * (10 ^ (-2 : ℤ)) ^ 8 * 0.010 ^ 5) ∧
    Qmn 0.10 0.10 0.010 h 0.010 = 10 ^ (22 : ℤ) := by
  have e : h = 10 ^ (-2 : ℤ) := by
    rw [neg_eq_iff_eq_neg, log_iff hh, show (-2.00 : ℝ) = ((-2 : ℤ) : ℝ) by norm_num, Real.rpow_intCast] at hp; exact hp
  refine ⟨e, by rw [Qmn, e], ?_⟩
  rw [Qmn, e]; norm_num

example := n1_kvocient (10 ^ (-2 : ℤ)) (by norm_num) (by rw [log_pot]; norm_num)

/-- Napetost člena pri pH 2,00.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n1-napetost
besedilo: »$E = 0{,}74\,\mathrm{V} - \dfrac{0{,}0592\,\mathrm{V}}{5} \cdot 22 = 0{,}74 - 0{,}260 = 0{,}48\,\mathrm{V}$.« -/
theorem n1_napetost : E25 5 0.74 (10 ^ (22 : ℤ)) = 0.74 - 0.0592 / 5 * 22 ∧ |(0.0592 / 5 * 22 : ℝ) - 0.260| < 0.0005 ∧ |E25 5 0.74 (10 ^ (22 : ℤ)) - 0.48| < 0.005 := by
  have k : E25 5 0.74 (10 ^ (22 : ℤ)) = 0.74 - 0.0592 / 5 * 22 := by rw [E25, log_pot]; norm_num
  exact ⟨k, by norm_num [abs_lt], by rw [k]; norm_num [abs_lt]⟩

/-- Preizkus po polčlenih: oba potenciala po Nernstovi enačbi in njuna razlika, ki je enaka napetosti člena.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n1-polcleni
besedilo: »Preizkus po polčlenih: $E_\text{katode} = 1{,}51 - \dfrac{0{,}0592}{5}\log\dfrac{0{,}10}{0{,}010 \cdot 10^{-16}} = 1{,}51 - 0{,}201 = 1{,}309\,\mathrm{V}$, $E_\text{anode} = 0{,}77 - 0{,}0592\log\dfrac{0{,}010}{0{,}10} = 0{,}829\,\mathrm{V}$, razlika $0{,}48\,\mathrm{V}$.« -/
theorem n1_polcleni : |E25 5 1.51 (0.10 / (0.010 * (10 ^ (-2 : ℤ)) ^ 8)) - 1.309| < 0.0005 ∧ (0.10 / (0.010 * (10 ^ (-2 : ℤ)) ^ 8) : ℝ) = 0.10 / (0.010 * 10 ^ (-16 : ℤ)) ∧
    |(0.0592 / 5 * Real.logb 10 (0.10 / (0.010 * 10 ^ (-16 : ℤ)))) - 0.201| < 0.0005 ∧ |E25 1 0.77 (0.010 / 0.10) - 0.829| < 0.0005 ∧
    E25 5 1.51 (0.10 / (0.010 * (10 ^ (-2 : ℤ)) ^ 8)) - E25 1 0.77 (0.010 / 0.10) = E25 5 0.74 (10 ^ (22 : ℤ)) ∧
    |E25 5 1.51 (0.10 / (0.010 * (10 ^ (-2 : ℤ)) ^ 8)) - E25 1 0.77 (0.010 / 0.10) - 0.48| < 0.005 := by
  have q1 : (0.10 / (0.010 * (10 ^ (-2 : ℤ)) ^ 8) : ℝ) = 10 ^ (17 : ℤ) := by norm_num
  have q3 : (0.10 / (0.010 * 10 ^ (-16 : ℤ)) : ℝ) = 10 ^ (17 : ℤ) := by norm_num
  have q2 : (0.010 / 0.10 : ℝ) = 10 ^ (-1 : ℤ) := by norm_num
  rw [q3, q1, q2]
  simp only [E25, log_pot]
  norm_num [abs_lt]

/-- Konstanta ravnotežja: log K = 62,5, K ≈ 3·10⁶².
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n1-k
besedilo: »b) $\log K = \dfrac{5 \cdot 0{,}74}{0{,}0592} = 62{,}5$, $K \approx 3 \cdot 10^{62}$.« -/
theorem n1_k (K : ℝ) (hK : 0 < K) (h : E25 5 0.74 K = 0) : Real.logb 10 K = 5 * 0.74 / 0.0592 ∧ Real.logb 10 K = 62.5 ∧ |K / 10 ^ 62 - 3| < 0.5 := by
  have k := (k_ravn (by norm_num) hK).1 h
  have l := (log_iff hK _).2 k
  have e : K = (10 : ℝ) ^ (62 : ℕ) * √10 := by
    rw [k, Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_add (by norm_num)]; congr 1; norm_num
  have a : 3 < √10 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √10 < 3.5 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨l, by rw [l]; norm_num, ?_⟩
  rw [e, mul_div_cancel_left₀ _ (by positivity), abs_lt]; constructor <;> linarith

example := n1_k _ ((ob_k (z := 5) (E0 := 0.74) (by norm_num)).1) ((ob_k (by norm_num)).2)

/-- Pri pH 4,00 je [H⁺]⁸ za faktor 10¹⁶ manjši, log Q = 38 in napetost ≈ 0,29 V.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n1-ph4
besedilo: »c) Pri $\mathrm{pH} = 4{,}00$ je $[\mathrm{H^+}]^8$ za faktor $10^{16}$ manjši, zato $\log Q = 22 + 16 = 38$ in $E = 0{,}74 - \dfrac{0{,}0592}{5} \cdot 38 = 0{,}74 - 0{,}450 = 0{,}29\,\mathrm{V}$.« -/
theorem n1_ph4 : ((10 : ℝ) ^ (-2 : ℤ)) ^ 8 = 10 ^ 16 * ((10 : ℝ) ^ (-4 : ℤ)) ^ 8 ∧ Real.logb 10 (Qmn 0.10 0.10 0.010 (10 ^ (-4 : ℤ)) 0.010) = 22 + 16 ∧ (22 + 16 : ℝ) = 38 ∧
    E25 5 0.74 (Qmn 0.10 0.10 0.010 (10 ^ (-4 : ℤ)) 0.010) = 0.74 - 0.0592 / 5 * 38 ∧ |(0.0592 / 5 * 38 : ℝ) - 0.450| < 0.0005 ∧
    |E25 5 0.74 (Qmn 0.10 0.10 0.010 (10 ^ (-4 : ℤ)) 0.010) - 0.29| < 0.005 := by
  have q : Qmn 0.10 0.10 0.010 (10 ^ (-4 : ℤ)) 0.010 = 10 ^ (38 : ℤ) := by norm_num [Qmn]
  have k : E25 5 0.74 (10 ^ (38 : ℤ)) = 0.74 - 0.0592 / 5 * 38 := by rw [E25, log_pot]; norm_num
  rw [q, k, log_pot]
  refine ⟨by norm_num, by norm_num, by norm_num, rfl, by norm_num [abs_lt], by norm_num [abs_lt]⟩

/-- Odgovor: napetosti pri obeh pH in konstanta; nižji pH (večja [H⁺]) da pri istih ostalih koncentracijah vedno večjo napetost.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n1-odgovor
besedilo: »$E \approx 0{,}48\,\mathrm{V}$, $K \approx 3 \cdot 10^{62}$; pri $\mathrm{pH} = 4{,}00$ napetost pade na okoli $0{,}29\,\mathrm{V}$« -/
theorem n1_odgovor (K : ℝ) (hK : 0 < K) (h : E25 5 0.74 K = 0) : |E25 5 0.74 (Qmn 0.10 0.10 0.010 (10 ^ (-2 : ℤ)) 0.010) - 0.48| < 0.005 ∧ |K / 10 ^ 62 - 3| < 0.5 ∧
    |E25 5 0.74 (Qmn 0.10 0.10 0.010 (10 ^ (-4 : ℤ)) 0.010) - 0.29| < 0.005 ∧
    ∀ x y : ℝ, 0 < x → x < y → E25 5 0.74 (Qmn 0.10 0.10 0.010 x 0.010) < E25 5 0.74 (Qmn 0.10 0.10 0.010 y 0.010) := by
  have q : Qmn 0.10 0.10 0.010 (10 ^ (-2 : ℤ)) 0.010 = 10 ^ (22 : ℤ) := by norm_num [Qmn]
  refine ⟨by rw [q]; exact n1_napetost.2.2, (n1_k K hK h).2.2, n1_ph4.2.2.2.2.2, fun x y hx hxy => ?_⟩
  have hy : 0 < y := by linarith
  have p : x ^ 8 < y ^ 8 := pow_lt_pow_left₀ hxy hx.le (by norm_num)
  have : Qmn 0.10 0.10 0.010 y 0.010 < Qmn 0.10 0.10 0.010 x 0.010 := by
    unfold Qmn
    exact div_lt_div_of_pos_left (by norm_num) (by positivity) (mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left p (by norm_num)) (by norm_num))
  have := Real.logb_lt_logb (b := 10) (by norm_num) (by unfold Qmn; positivity) this
  unfold E25; linarith

example := (n1_odgovor _ ((ob_k (z := 5) (E0 := 0.74) (by norm_num)).1) ((ob_k (by norm_num)).2)).2.2.2 1 2 (by norm_num) (by norm_num)

/-- Potencial permanganatne polreakcije: ko se pH poveča za 1 (h → h/10), se zmanjša za 8·0,0592/5 ≈ 0,095 V.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#vpliv-ph
besedilo: »Za permanganat je $E = E^\circ - \dfrac{0{,}0592}{5}\log\dfrac{[\mathrm{Mn^{2+}}]}{[\mathrm{MnO_4^-}][\mathrm{H^+}]^8}$, torej se potencial zmanjša za $8 \cdot 0{,}0592/5 \approx 0{,}095\,\mathrm{V}$ na enoto pH« -/
theorem vpliv_ph (E0 mn mno4 h : ℝ) (h1 : 0 < mn) (h2 : 0 < mno4) (hh : 0 < h) : E25 5 E0 (mn / (mno4 * h ^ 8)) = E0 - 0.0592 / 5 * Real.logb 10 (mn / (mno4 * h ^ 8)) ∧
    -Real.logb 10 (h / 10) = -Real.logb 10 h + 1 ∧
    E25 5 E0 (mn / (mno4 * h ^ 8)) - E25 5 E0 (mn / (mno4 * (h / 10) ^ 8)) = 8 * 0.0592 / 5 ∧ |(8 * 0.0592 / 5 : ℝ) - 0.095| < 0.0005 := by
  have e : mn / (mno4 * (h / 10) ^ 8) = mn / (mno4 * h ^ 8) * 10 ^ (8 : ℤ) := by rw [div_pow]; field_simp
  have k : Real.logb 10 (mn / (mno4 * (h / 10) ^ 8)) = Real.logb 10 (mn / (mno4 * h ^ 8)) + 8 := by
    rw [e, Real.logb_mul (by positivity) (by norm_num), log_pot]; norm_num
  refine ⟨rfl, ?_, ?_, by norm_num [abs_lt]⟩
  · rw [Real.logb_div hh.ne' (by norm_num), Real.logb_self_eq_one (by norm_num)]; ring
  · unfold E25; rw [k]; ring

example := vpliv_ph 1.51 0.1 0.01 0.01 (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 2: baker(I) in kombiniranje polreakcij -/

/-- Cu²⁺ + e⁻ → Cu⁺ je razlika obeh danih polreakcij; Gibbsove energije se odštejejo, zato E° = 2·0,34 − 0,52 = 0,16 V (in ne 0,34 − 0,52).
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n2-cu
besedilo: »b) Seštevamo Gibbsove energije, ne potencialov: $\mathrm{Cu^{2+} + e^- \to Cu^+}$ dobimo kot $(\mathrm{Cu^{2+} + 2\,e^- \to Cu})$ minus $(\mathrm{Cu^+ + e^- \to Cu})$, zato $1 \cdot E^\circ = 2 \cdot 0{,}34 - 1 \cdot 0{,}52 = 0{,}16\,\mathrm{V}$.« -/
theorem n2_cu (E : ℝ) (h : dG 1 E = dG 2 0.34 - dG 1 0.52) : (∀ x, skupaj [(1, ion .Cu 2), (1, el)] x - skupaj [(1, ion .Cu 1)] x =
      (skupaj [(1, ion .Cu 2), (2, el)] x - skupaj [(1, ion .Cu 0)] x) - (skupaj [(1, ion .Cu 1), (1, el)] x - skupaj [(1, ion .Cu 0)] x)) ∧
    1 * E = 2 * 0.34 - 1 * 0.52 ∧ E = 0.16 ∧ E ≠ 0.34 - 0.52 := by
  have e : 1 * E = 2 * 0.34 - 1 * 0.52 := by
    unfold dG at h
    exact mul_left_cancel₀ F_poz.ne' (by linarith)
  have e2 : E = 0.16 := by norm_num at e ⊢; linarith
  exact ⟨by intro x; cases x <;> rfl, e, e2, by rw [e2]; norm_num⟩

example := n2_cu 0.16 (by unfold dG; ring)

/-- Disproporcionacija 2 Cu⁺ → Cu²⁺ + Cu: katoda Cu⁺/Cu, anoda Cu²⁺/Cu⁺; napetost 0,36 V > 0, zato spontana.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n2-disproporcionacija
besedilo: »c) Pri disproporcionaciji je $\mathrm{Cu^+}$ hkrati oksidant (para $\mathrm{Cu^+/Cu}$, katoda) in reducent (para $\mathrm{Cu^{2+}/Cu^+}$, anoda): $E^\circ = 0{,}52 - 0{,}16 = 0{,}36\,\mathrm{V} > 0$, $z = 1$.« -/
theorem n2_disproporcionacija (E Ea : ℝ) (ha : dG 1 Ea = dG 2 0.34 - dG 1 0.52) (h : dG 1 E = dG 1 0.52 - dG 1 Ea) : Urejena [(2, ion .Cu 1)] [(1, ion .Cu 2), (1, ion .Cu 0)] ∧
    Urejena [(1, ion .Cu 1), (1, el)] [(1, ion .Cu 0)] ∧ Urejena [(1, ion .Cu 1)] [(1, ion .Cu 2), (1, el)] ∧ E = 0.52 - 0.16 ∧ E = 0.36 ∧ 0 < E ∧ dG 1 E < 0 := by
  have e := napetost_clena 1 E 0.52 Ea one_pos h
  rw [(n2_cu Ea ha).2.2.1] at e
  have p : E = 0.36 := by rw [e]; norm_num
  exact ⟨by intro x; cases x <;> rfl, by intro x; cases x <;> rfl, by intro x; cases x <;> rfl, e, p, by rw [p]; norm_num, (spontano one_pos).2 (by rw [p]; norm_num)⟩

example := n2_disproporcionacija 0.36 0.16 (by unfold dG; ring) (by unfold dG; ring)

/-- Meji za 10 na 3/37.
pomozno -/
theorem p3 : 1.2 < (10 : ℝ) ^ ((3 : ℝ) / 37) ∧ (10 : ℝ) ^ ((3 : ℝ) / 37) < 1.21 := by
  have h := pot_meje (1.2) (1.21) 37 (3) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  push_cast at h
  exact h

/-- Konstanta ravnotežja disproporcionacije.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#n2-k
besedilo: »$\log K = 0{,}36/0{,}0592 = 6{,}08$, $K = \dfrac{[\mathrm{Cu^{2+}}]}{[\mathrm{Cu^+}]^2} \approx 1{,}2 \cdot 10^6$.« -/
theorem n2_k (K cu2 cu1 : ℝ) (h1 : 0 < cu1) (h2 : 0 < cu2) (hK : K = cu2 / cu1 ^ 2) (h : E25 1 0.36 K = 0) : Real.logb 10 K = 0.36 / 0.0592 ∧ |Real.logb 10 K - 6.08| < 0.005 ∧
    |cu2 / cu1 ^ 2 - 1.2e6| < 0.05e6 := by
  have p : 0 < K := by rw [hK]; positivity
  have k := (k_ravn one_pos p).1 h
  have l := (log_iff p _).2 k
  rw [one_mul] at l
  have e : K = (10 : ℝ) ^ (6 : ℕ) * (10 : ℝ) ^ ((3 : ℝ) / 37) := by
    rw [k, ← Real.rpow_natCast, ← Real.rpow_add (by norm_num)]; congr 1; norm_num
  have m := p3
  refine ⟨l, by rw [l]; norm_num [abs_lt], ?_⟩
  rw [← hK, e, abs_lt]; constructor <;> linarith [m.1, m.2]

example := n2_k _ ((10 : ℝ) ^ (1 * 0.36 / 0.0592 : ℝ)) 1 (by norm_num) (by positivity) (by norm_num) ((ob_k (z := 1) (E0 := 0.36) one_pos).2)

/-- Fe³⁺ + 3 e⁻ → Fe iz polreakcij Fe³⁺/Fe²⁺ in Fe²⁺/Fe: seštejejo se Gibbsove energije.
trditev: UNI-ULFKKT-KEMIJA/redoks-reakcije-in-elektrokemija#fe3-fe
besedilo: »$$E^\circ = \frac{1 \cdot 0{,}77 + 2 \cdot (-0{,}44)}{3}\,\mathrm{V} = -0{,}037\,\mathrm{V} \approx -0{,}04\,\mathrm{V}.$$« -/
theorem fe3_fe (E : ℝ) (h : dG 3 E = dG 1 0.77 + dG 2 (-0.44)) : E = (1 * 0.77 + 2 * (-0.44)) / 3 ∧ |E - (-0.037)| < 0.0005 ∧ |E - (-0.04)| < 0.005 := by
  have k := (brez_koeficientov.2 1 2 3 0.77 (-0.44) E).1 h
  have e : E = (1 * 0.77 + 2 * (-0.44)) / 3 := by rw [eq_div_iff (by norm_num)]; linarith
  exact ⟨e, by rw [e]; norm_num [abs_lt], by rw [e]; norm_num [abs_lt]⟩

example := fe3_fe ((1 * 0.77 + 2 * (-0.44)) / 3) (by unfold dG; ring)

end Evklid.Lekcije.UNI_ULFKKT_KEMIJA.RedoksReakcijeInElektrokemija
