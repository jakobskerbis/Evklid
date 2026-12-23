/-
vir: content/lessons/FIZ-SS-1/merske-napake.md
sha256: 5eb0967ac249ea529e28ada3097f4591e2a99853f106b59b7a3408e3d05884b9
Model: meritve so seznam realnih števil v isti enoti (cm, kg, ml …, enota je zapisana v opisu izreka), `sr l` je povprečje (vsota
deljena s številom meritev). `Odstop l p d` pove, da je d največje odstopanje meritev l od p (nobeno ni večje, eno je enako d);
`AbsNapaka l r d` je absolutna napaka po pravilu lekcije: večje od največjega odstopanja od povprečja in razdelka r. `rel d x` = d/x
je relativna napaka, odstotek je `pr x` = x/100. `Zaokr e x y`: y je večkratnik koraka e (0,1 za desetinke), ki se od x
razlikuje za največ e/2; »eno veljavno mesto« pri napaki med 0,1 in 1 pomeni korak 0,1. »≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: da prava vrednost leži v pasu (»najverjetneje«), da je povprečje najboljša ocena, vzroki napak in izmerjeni podatki,
priporočila učbenikov o številu mest, zakaj je smiseln le delež pri pravi ničli, primerjava pasu pri več meritvah,
simulacija, risbe in navodila za aplikacijo, analogija s tarčo (razen deležev 2/4 in 2/10), medicinska priporočila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.MerskeNapake

set_option linter.unnecessarySeqFocus false

/-- Povprečje seznama meritev. -/
noncomputable def sr (l : List ℝ) : ℝ := l.sum / l.length

/-- d je največje odstopanje meritev l od vrednosti p. -/
def Odstop (l : List ℝ) (p d : ℝ) : Prop := (∀ x ∈ l, |x - p| ≤ d) ∧ ∃ x ∈ l, |x - p| = d

/-- Absolutna napaka d: večje od največjega odstopanja od povprečja in najmanjšega razdelka r. -/
def AbsNapaka (l : List ℝ) (r d : ℝ) : Prop := ∃ q, Odstop l (sr l) q ∧ d = max q r

/-- Relativna napaka. -/
noncomputable def rel (d x : ℝ) : ℝ := d / x

/-- Odstotek kot delež. -/
noncomputable def pr (x : ℝ) : ℝ := x / 100

/-- y je x, zaokrožen na večkratnik koraka e. -/
def Zaokr (e x y : ℝ) : Prop := (∃ n : ℤ, y = n * e) ∧ |x - y| ≤ e / 2

/-- Pet meritev višine v cm. -/
def visine : List ℝ := [172.3, 172.8, 172.5, 172.1, 172.6]

/-- Največje odstopanje je eno samo število.
pomozno -/
theorem odstop_enolicno {l : List ℝ} {p d e : ℝ} (h : Odstop l p d) (k : Odstop l p e) : d = e := by
  obtain ⟨h1, x, hx, h2⟩ := h
  obtain ⟨k1, y, hy, k2⟩ := k
  exact le_antisymm (h2 ▸ k1 x hx) (k2 ▸ h1 y hy)

/-- pomozno -/
theorem visine_sr : sr visine = 172.46 := by norm_num [sr, visine]

/-- pomozno -/
theorem visine_odstop : Odstop visine 172.46 0.36 := by
  refine ⟨?_, 172.1, by simp [visine], by norm_num [abs_of_neg]⟩
  simp only [visine, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq, abs_le]
  norm_num

/-- Ena sama meritev x: absolutna napaka je razdelek r (r ≥ 0).
pomozno -/
theorem ena_meritev {x r d : ℝ} (hr : 0 ≤ r) : AbsNapaka [x] r d ↔ d = r := by
  have h : Odstop [x] (sr [x]) 0 := by simp [Odstop, sr]
  constructor
  · rintro ⟨q, hq, rfl⟩
    rw [odstop_enolicno hq h, max_eq_right hr]
  · rintro rfl
    exact ⟨0, h, (max_eq_right hr).symm⟩

/-! ## Uvod in razlaga -/

/-- Uvod: absolutna napaka 50 g je desetkrat manjša od 500 g, v deležu pa je pri mami (0,5 od 80 kg) dvakrat manjša kot pri
dojenčku (0,05 od 4 kg); 1,25 % na desetinko 1,3 %, 0,625 % na desetinko 0,6 %.
trditev: FIZ-SS-1/merske-napake#uvod
besedilo: »napaka **v deležu** dvakrat manjša. Dojenček ima $4\,\text{kg}$, zato je $50\,\text{g}$ kar približno $1{,}3\,\%$ njegove mase. Mama ima $80\,\text{kg}$, pol kilograma je le približno $0{,}6\,\%$ njene mase.« -/
theorem uvod : rel 0.5 80 = rel 0.05 4 / 2 ∧ (0.05 : ℝ) = 50 / 1000 ∧ |rel 0.05 4 - pr 1.3| ≤ pr 0.05 ∧
    |rel 0.5 80 - pr 0.6| < pr 0.05 := by
  simp only [rel, pr, abs_le, abs_lt]; norm_num

/-- Povprečje petih višin je 172,46, tik levo od meritve 172,5; povprečje je vsota, deljena s številom.
trditev: FIZ-SS-1/merske-napake#krozec
besedilo: »Sredino označuje prazen krožec z napisom »x̄ = 172,46«, tik levo od pike $172{,}5$: to je **povprečje** $\bar{x}$, vsota vseh meritev, deljena z njihovim številom $n$.« -/
theorem krozec : sr visine = 172.46 ∧ (172.46 : ℝ) < 172.5 ∧ (∀ x ∈ visine, x < 172.46 ∨ 172.5 ≤ x) ∧
    ∀ l : List ℝ, sr l = l.sum / l.length := by
  refine ⟨visine_sr, by norm_num, ?_, fun _ => rfl⟩
  norm_num [visine]

example := krozec.2.2.1 172.1 (by simp [visine])

/-- Pas od p − d do p + d, kjer je d največje odstopanje, zajame vse meritve; noben ožji (simetričen) pas jih ne.
trditev: FIZ-SS-1/merske-napake#pas
besedilo: »Odebeljeni sivi pas zajame vse pike. Od povprečja sega na vsako stran toliko, kolikor znaša največje odstopanje kake meritve od povprečja.« -/
theorem pas (l : List ℝ) (p d : ℝ) (h : Odstop l p d) :
    (∀ x ∈ l, p - d ≤ x ∧ x ≤ p + d) ∧ ∀ e < d, ¬ ∀ x ∈ l, p - e ≤ x ∧ x ≤ p + e := by
  obtain ⟨h1, y, hy, h2⟩ := h
  refine ⟨fun x hx => ?_, fun e he k => ?_⟩
  · have := abs_le.1 (h1 x hx); exact ⟨by linarith, by linarith⟩
  · have := k y hy
    have : |y - p| ≤ e := abs_le.2 ⟨by linarith, by linarith⟩
    linarith

example := (pas visine 172.46 0.36 visine_odstop).1 172.1 (by simp [visine])

/-- Povprečno odstopanje petih višin je 0,208 (na desetinko 0,2), največje 0,36 (na desetinko 0,4).
trditev: FIZ-SS-1/merske-napake#ozji-pas
besedilo: »pas je ožji (tu $0{,}2\,\text{cm}$ namesto $0{,}4\,\text{cm}$)« -/
theorem ozji_pas : |sr (visine.map fun x => |x - 172.46|) - 0.2| < 0.05 ∧ |(0.36 : ℝ) - 0.4| < 0.05 ∧
    sr (visine.map fun x => |x - 172.46|) < 0.36 := by
  have e : sr (visine.map fun x => |x - 172.46|) = 0.208 := by
    norm_num [sr, visine, abs_of_neg, abs_of_pos]
  rw [e]; simp only [abs_lt]; norm_num

/-- Pet meritev s peto p: premik pete za 0,5 premakne povprečje za petino, 0,1.
trditev: FIZ-SS-1/merske-napake#petina
besedilo: »Če jo premakneš za $0{,}5\,\text{cm}$ (na $173{,}1\,\text{cm}$), se povprečje premakne le za petino tega, za $0{,}1\,\text{cm}$.« -/
theorem petina (p q : ℝ) : (172.6 + 0.5 : ℝ) = 173.1 ∧ sr [172.3, 172.8, 172.5, 172.1, 173.1] - sr visine = 0.1 ∧
    sr [172.3, 172.8, 172.5, 172.1, q] - sr [172.3, 172.8, 172.5, 172.1, p] = (q - p) / 5 := by
  refine ⟨by norm_num, by norm_num [sr, visine], ?_⟩
  simp only [sr, List.sum_cons, List.sum_nil, List.length_cons, List.length_nil]; push_cast; ring

/-- Peta meritev 173,4: povprečje 172,62, napaka 0,78, več kot 2 · 0,36.
trditev: FIZ-SS-1/merske-napake#slaba-meritev
besedilo: »pri $173{,}4\,\text{cm}$ je napaka $0{,}78\,\text{cm}$, več kot dvakrat večja.« -/
theorem slaba_meritev : sr [172.3, 172.8, 172.5, 172.1, 173.4] = 172.62 ∧
    Odstop [172.3, 172.8, 172.5, 172.1, 173.4] 172.62 0.78 ∧ (2 * 0.36 : ℝ) < 0.78 := by
  refine ⟨by norm_num [sr], ⟨?_, 173.4, by simp, by norm_num⟩, by norm_num⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq, abs_le]
  norm_num

/-- Pravilo: d ≥ razdelek r in d ≥ vsako odstopanje; pri n + 1 enakih meritvah (tudi pri eni) je d = r.
trditev: FIZ-SS-1/merske-napake#pravilo
besedilo: »absolutna napaka je največje odstopanje od povprečja, a **nikoli manjša od najmanjšega razdelka** merila.« -/
theorem pravilo (l : List ℝ) (r d x s : ℝ) (n : ℕ) (hs : 0 ≤ s) (h : AbsNapaka l r d) :
    r ≤ d ∧ (∀ y ∈ l, |y - sr l| ≤ d) ∧ AbsNapaka (List.replicate (n + 1) x) s s := by
  obtain ⟨q, hq, rfl⟩ := h
  refine ⟨le_max_right _ _, fun y hy => (hq.1 y hy).trans (le_max_left _ _), 0, ?_, (max_eq_right hs).symm⟩
  have e : sr (List.replicate (n + 1) x) = x := by
    have : ((n : ℝ) + 1) ≠ 0 := by positivity
    simp only [sr, List.sum_replicate, List.length_replicate, nsmul_eq_mul]; push_cast
    rw [mul_div_cancel_left₀ _ this]
  rw [e]
  exact ⟨fun y hy => by rw [List.eq_of_mem_replicate hy]; simp, x, by simp, by simp⟩

example := (pravilo [172.1] 0.1 0.1 5 0.1 2 (by norm_num) ((ena_meritev (by norm_num)).2 rfl)).2.1 172.1 (by simp)

/-- Sistematična napaka c ≠ 0 (tehtnica: 0,3) premakne vse meritve in povprečje za c, odstopanja od povprečja pa pusti enaka.
trditev: FIZ-SS-1/merske-napake#sistematicna
besedilo: »premakne vse meritve v isto smer, zato je povprečje ne odpravi« -/
theorem sistematicna (l : List ℝ) (hl : l ≠ []) (c d : ℝ) (hc : c ≠ 0) :
    sr (l.map (· + c)) = sr l + c ∧ sr (l.map (· + c)) ≠ sr l ∧ (Odstop l (sr l) d → Odstop (l.map (· + c)) (sr (l.map (· + c))) d) := by
  have hn : (l.length : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (fun h => hl (List.length_eq_zero_iff.1 h))
  have e : sr (l.map (· + c)) = sr l + c := by
    have : (l.map (· + c)).sum = l.sum + l.length * c := by
      clear hl hn
      induction l with
      | nil => simp
      | cons a l ih => simp only [List.map_cons, List.sum_cons, List.length_cons, ih]; push_cast; ring
    rw [sr, sr, this, List.length_map, add_div, mul_div_cancel_left₀ _ hn]
  refine ⟨e, by rw [e]; simpa using hc, fun h => ?_⟩
  rw [e]
  obtain ⟨h1, y, hy, h2⟩ := h
  refine ⟨fun x hx => ?_, y + c, List.mem_map.2 ⟨y, hy, rfl⟩, by rw [add_sub_add_right_eq_sub, h2]⟩
  obtain ⟨z, hz, rfl⟩ := List.mem_map.1 hx
  rw [add_sub_add_right_eq_sub]; exact h1 z hz

example := (sistematicna visine (by simp [visine]) 0.3 0.36 (by norm_num)).2.2 (by rw [visine_sr]; exact visine_odstop)

/-- Zapis: povprečje 172,46 in največje odstopanje 0,36, oboje zaokroženo na desetinke; 0,4 je večkratnik desetinke z eno števko.
trditev: FIZ-SS-1/merske-napake#zapis
besedilo: »$$h = (172{,}5 \pm 0{,}4)\,\text{cm}$$« -/
theorem zapis : sr visine = 172.46 ∧ Odstop visine (sr visine) 0.36 ∧ Zaokr 0.1 0.36 0.4 ∧ Zaokr 0.1 172.46 172.5 := by
  refine ⟨visine_sr, by rw [visine_sr]; exact visine_odstop, ⟨⟨4, by norm_num⟩, ?_⟩, ⟨⟨1725, by norm_num⟩, ?_⟩⟩ <;>
    rw [abs_le] <;> norm_num

/-- 0,36 → 0,4 je edina možna zaokrožitev na desetinke; prva neničelna števka števila 0,36 je pri desetinkah (0,1 ≤ 0,36 < 1).
trditev: FIZ-SS-1/merske-napake#eno-mesto
besedilo: »Absolutno napako zaokrožimo na **eno veljavno mesto**, torej obdržimo le prvo neničelno števko (npr. $0{,}36 \to 0{,}4$)« -/
theorem eno_mesto : (∀ y, Zaokr 0.1 0.36 y ↔ y = 0.4) ∧ (0.1 : ℝ) ≤ 0.36 ∧ (0.36 : ℝ) < 1 := by
  refine ⟨fun y => ⟨?_, ?_⟩, by norm_num, by norm_num⟩
  · rintro ⟨⟨n, rfl⟩, h⟩
    rw [abs_le] at h
    have h1 : (3 : ℝ) < n := by linarith [h.1, h.2]
    have h2 : (n : ℝ) < 5 := by linarith [h.1, h.2]
    have h3 : (3 : ℤ) < n := by exact_mod_cast h1
    have h4 : n < (5 : ℤ) := by exact_mod_cast h2
    have : n = 4 := by omega
    subst this; norm_num
  · rintro rfl; exact zapis.2.2.1

/-- 172,46 → 172,5 je edina zaokrožitev na desetinke, isto mesto kot pri napaki 0,4.
trditev: FIZ-SS-1/merske-napake#isto-mesto
besedilo: »Povprečje zaokrožimo na **isto decimalno mesto** kot napako ($172{,}46 \to 172{,}5$).« -/
theorem isto_mesto (y : ℝ) : Zaokr 0.1 172.46 y ↔ y = 172.5 := by
  constructor
  · rintro ⟨⟨n, rfl⟩, h⟩
    rw [abs_le] at h
    have h1 : (1724 : ℝ) < n := by linarith [h.1, h.2]
    have h2 : (n : ℝ) < 1726 := by linarith [h.1, h.2]
    have h3 : (1724 : ℤ) < n := by exact_mod_cast h1
    have h4 : n < (1726 : ℤ) := by exact_mod_cast h2
    have : n = 1725 := by omega
    subst this; norm_num
  · rintro rfl; exact zapis.2.2.2

/-- Relativna napaka: δ·x̄ = Δx natanko določa δ (x̄ ≠ 0); sprememba enote (faktor k ≠ 0) je ne spremeni.
trditev: FIZ-SS-1/merske-napake#relativna
besedilo: »$$\delta = \frac{\Delta x}{\bar{x}}$$« -/
theorem relativna (d x δ k : ℝ) (hx : x ≠ 0) (hk : k ≠ 0) : (δ * x = d ↔ δ = rel d x) ∧ rel (k * d) (k * x) = rel d x :=
  ⟨(eq_div_iff hx).symm, mul_div_mul_left d x hk⟩

example := relativna 0.4 172.5 (0.4 / 172.5) 0.01 (by norm_num) (by norm_num)

/-- Tabela, dojenček: 1,25 %, na desetinko 1,3 % (polovica navzgor).
trditev: FIZ-SS-1/merske-napake#tabela-dojencek
besedilo: »| dojenček na tehtnici | $0{,}05\,\text{kg}$ | $4\,\text{kg}$ | $1{,}3\,\%$ |« -/
theorem tabela_dojencek : rel 0.05 4 = pr 1.25 ∧ |pr 1.25 - pr 1.3| ≤ pr 0.05 := by
  simp only [rel, pr, abs_le]; norm_num

/-- Tabela, mama.
trditev: FIZ-SS-1/merske-napake#tabela-mama
besedilo: »| mama na tehtnici | $0{,}5\,\text{kg}$ | $80\,\text{kg}$ | $0{,}6\,\%$ |« -/
theorem tabela_mama : |rel 0.5 80 - pr 0.6| < pr 0.05 := by simp only [rel, pr, abs_lt]; norm_num

/-- Tabela, obseg glave.
trditev: FIZ-SS-1/merske-napake#tabela-glava
besedilo: »| obseg glave dojenčka | $0{,}1\,\text{cm}$ | $35\,\text{cm}$ | $0{,}3\,\%$ |« -/
theorem tabela_glava : |rel 0.1 35 - pr 0.3| < pr 0.05 := by simp only [rel, pr, abs_lt]; norm_num

/-- Ista absolutna napaka d > 0 da pri večji količini manjšo relativno; med tremi meritvami jo ima najmanjšo obseg glave.
trditev: FIZ-SS-1/merske-napake#ista-tehtnica
besedilo: »ista tehtnica da pri večji masi manjšo relativno napako. Merilni trak meri dolžino, tehtnici pa maso, a meritve vseeno lahko primerjamo: najmanjšo relativno napako ima merjenje obsega glave.« -/
theorem ista_tehtnica (d x y : ℝ) (hd : 0 < d) (hx : 0 < x) (hxy : x < y) :
    rel d y < rel d x ∧ rel 0.1 35 < rel 0.5 80 ∧ rel 0.1 35 < rel 0.05 4 :=
  ⟨div_lt_div_of_pos_left hd hx hxy, by norm_num [rel], by norm_num [rel]⟩

example := ista_tehtnica 0.05 4 8 (by norm_num) (by norm_num) (by norm_num)

/-- Celzij: 0,1 pri 37 je 0,27 % (na desetinko 0,3 %), pri 0,5 pa 20 %.
trditev: FIZ-SS-1/merske-napake#celzij
besedilo: »Napaka $0{,}1\,^\circ\text{C}$ bi bila pri $37\,^\circ\text{C}$ »$0{,}3\,\%$«, pri $0{,}5\,^\circ\text{C}$ pa kar »$20\,\%$«« -/
theorem celzij : |rel 0.1 37 - pr 0.3| < pr 0.05 ∧ rel 0.1 0.5 = pr 20 := by
  simp only [rel, pr, abs_lt]; norm_num

/-- Pasova (37,2 ± 0,1) in (37,4 ± 0,1) imata skupno natanko točko 37,3.
trditev: FIZ-SS-1/merske-napake#pasova
besedilo: »pasova od $37{,}1$ do $37{,}3$ in od $37{,}3$ do $37{,}5$ se le dotakneta.« -/
theorem pasova : (37.2 - 0.1 : ℝ) = 37.1 ∧ (37.2 + 0.1 : ℝ) = 37.3 ∧ (37.4 - 0.1 : ℝ) = 37.3 ∧ (37.4 + 0.1 : ℝ) = 37.5 ∧
    Set.Icc (37.1 : ℝ) 37.3 ∩ Set.Icc 37.3 37.5 = {37.3} := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  exact Set.Icc_inter_Icc_eq_singleton (by norm_num) (by norm_num)

/-- Isto ravnilo (1 mm) pri prstu dolžine x mm in stegnenici y mm > x.
trditev: FIZ-SS-1/merske-napake#stegnenica
besedilo: »Pri stegnenici. Absolutna napaka je pri obeh $1\,\text{mm}$, stegnenica pa je mnogo daljša. Isti milimeter je pri dolgi kosti manjši delež.« -/
theorem stegnenica (x y : ℝ) (hx : 0 < x) (hxy : x < y) : rel 1 y < rel 1 x := div_lt_div_of_pos_left one_pos hx hxy

example := stegnenica 70 450 (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, pravilo: pri eni meritvi x je napaka razdelek r ≥ 0, relativna pa r/x.
trditev: FIZ-SS-1/merske-napake#p1-obrazec
besedilo: »Pri eni meritvi je $\Delta m$ najmanjši razdelek; $\delta = \dfrac{\Delta m}{m}$« -/
theorem p1_obrazec (x r d : ℝ) (hr : 0 ≤ r) (h : AbsNapaka [x] r d) : d = r ∧ rel d x = r / x := by
  have e := (ena_meritev hr).1 h
  exact ⟨e, by rw [e, rel]⟩

example := p1_obrazec 63.8 0.1 0.1 (by norm_num) ((ena_meritev (by norm_num)).2 rfl)

/-- Primer 1, korak 1.
trditev: FIZ-SS-1/merske-napake#p1-napaka
besedilo: »Meritev je ena sama, zato je absolutna napaka kar razdelek: $\Delta m = 0{,}1\,\text{kg}$.« -/
theorem p1_napaka (d : ℝ) : AbsNapaka [63.8] 0.1 d ↔ d = 0.1 := ena_meritev (by norm_num)

/-- Primer 1, korak 2: povprečje ene meritve je meritev sama.
trditev: FIZ-SS-1/merske-napake#p1-zapis
besedilo: »Zapis: $m = (63{,}8 \pm 0{,}1)\,\text{kg}$.« -/
theorem p1_zapis : sr [63.8] = 63.8 ∧ AbsNapaka [63.8] 0.1 0.1 := ⟨by norm_num [sr], (p1_napaka _).2 rfl⟩

/-- Primer 1, korak 3.
trditev: FIZ-SS-1/merske-napake#p1-relativna
besedilo: »Relativna napaka: $\delta = \dfrac{0{,}1\,\text{kg}}{63{,}8\,\text{kg}} \approx 0{,}0016 \approx 0{,}16\,\%$.« -/
theorem p1_relativna : rel 0.1 63.8 = 0.1 / 63.8 ∧ |(0.1 / 63.8 : ℝ) - 0.0016| < 0.00005 ∧ (0.0016 : ℝ) = pr 0.16 ∧
    |rel 0.1 63.8 - pr 0.16| < pr 0.005 := by
  simp only [rel, pr, abs_lt]; norm_num

/-- Primer 1, odgovor.
trditev: FIZ-SS-1/merske-napake#p1-odgovor
besedilo: »$m = (63{,}8 \pm 0{,}1)\,\text{kg}$, relativna napaka je približno $0{,}16\,\%$.« -/
theorem p1_odgovor (d : ℝ) (h : AbsNapaka [63.8] 0.1 d) : d = 0.1 ∧ |rel d 63.8 - pr 0.16| < pr 0.005 := by
  have e := (p1_napaka d).1 h
  subst e; exact ⟨rfl, p1_relativna.2.2.2⟩

example := p1_odgovor 0.1 p1_zapis.2

/-! ## Primer 2 -/

/-- Primer 2, pravila za pet meritev; največje odstopanje je eno samo število in ni manjše od nobenega odstopanja.
trditev: FIZ-SS-1/merske-napake#p2-obrazec
besedilo: »$\bar{h} = \dfrac{h_1 + h_2 + \dots + h_5}{5}$, $\Delta h$ = največje odstopanje od $\bar{h}$, $\delta = \dfrac{\Delta h}{\bar{h}}$« -/
theorem p2_obrazec (h₁ h₂ h₃ h₄ h₅ d e : ℝ) (hd : Odstop [h₁, h₂, h₃, h₄, h₅] (sr [h₁, h₂, h₃, h₄, h₅]) d)
    (he : Odstop [h₁, h₂, h₃, h₄, h₅] (sr [h₁, h₂, h₃, h₄, h₅]) e) :
    sr [h₁, h₂, h₃, h₄, h₅] = (h₁ + h₂ + h₃ + h₄ + h₅) / 5 ∧ d = e ∧ |h₁ - sr [h₁, h₂, h₃, h₄, h₅]| ≤ d ∧
      rel d (sr [h₁, h₂, h₃, h₄, h₅]) = d / sr [h₁, h₂, h₃, h₄, h₅] := by
  refine ⟨?_, odstop_enolicno hd he, hd.1 _ (by simp), rfl⟩
  simp only [sr, List.sum_cons, List.sum_nil, List.length_cons, List.length_nil]; push_cast; ring

/-- pomozno -/
theorem visine_odstop' : Odstop [172.3, 172.8, 172.5, 172.1, 172.6] (sr [172.3, 172.8, 172.5, 172.1, 172.6]) 0.36 := by
  have := visine_odstop
  rw [← visine_sr] at this
  exact this

example := p2_obrazec 172.3 172.8 172.5 172.1 172.6 0.36 0.36 visine_odstop' visine_odstop'

/-- Primer 2, korak 1.
trditev: FIZ-SS-1/merske-napake#p2-povprecje
besedilo: »Vsota meritev je $862{,}3\,\text{cm}$, zato je $\bar{h} = \dfrac{862{,}3\,\text{cm}}{5} = 172{,}46\,\text{cm}$.« -/
theorem p2_povprecje : visine.sum = 862.3 ∧ sr visine = 862.3 / 5 ∧ (862.3 / 5 : ℝ) = 172.46 := by norm_num [sr, visine]

/-- Primer 2, korak 2.
trditev: FIZ-SS-1/merske-napake#p2-odstopanje
besedilo: »Najbolj odstopata skrajni meritvi: $172{,}46 - 172{,}1 = 0{,}36$ in $172{,}8 - 172{,}46 = 0{,}34$. Večje odstopanje je $0{,}36\,\text{cm}$.« -/
theorem p2_odstopanje : (172.46 - 172.1 : ℝ) = 0.36 ∧ (172.8 - 172.46 : ℝ) = 0.34 ∧ (∀ x ∈ visine, 172.1 ≤ x ∧ x ≤ 172.8) ∧
    ∀ d, Odstop visine (sr visine) d ↔ d = 0.36 := by
  refine ⟨by norm_num, by norm_num, by norm_num [visine], fun d => ?_⟩
  rw [visine_sr]
  exact ⟨fun h => odstop_enolicno h visine_odstop, by rintro rfl; exact visine_odstop⟩

example := p2_odstopanje.2.2.1 172.5 (by simp [visine])

/-- Primer 2, korak 3.
trditev: FIZ-SS-1/merske-napake#p2-zaokrozi
besedilo: »Napako zaokrožimo na eno veljavno mesto: $\Delta h = 0{,}4\,\text{cm}$. Povprečje zato zaokrožimo na desetinke: $\bar{h} = 172{,}5\,\text{cm}$.« -/
theorem p2_zaokrozi : (∀ y, Zaokr 0.1 0.36 y ↔ y = 0.4) ∧ ∀ y, Zaokr 0.1 172.46 y ↔ y = 172.5 := ⟨eno_mesto.1, isto_mesto⟩

/-- Primer 2, korak 4.
trditev: FIZ-SS-1/merske-napake#p2-relativna
besedilo: »Relativna napaka: $\delta = \dfrac{0{,}4\,\text{cm}}{172{,}5\,\text{cm}} \approx 0{,}0023 \approx 0{,}2\,\%$.« -/
theorem p2_relativna : rel 0.4 172.5 = 0.4 / 172.5 ∧ |(0.4 / 172.5 : ℝ) - 0.0023| < 0.00005 ∧ |(0.0023 : ℝ) - pr 0.2| < pr 0.05 ∧
    |rel 0.4 172.5 - pr 0.2| < pr 0.05 := by
  simp only [rel, pr, abs_lt]; norm_num

/-- Primer 2, odgovor: iz meritev do zapisa z zaokroženima H in D.
trditev: FIZ-SS-1/merske-napake#p2-odgovor
besedilo: »fant je visok $h = (172{,}5 \pm 0{,}4)\,\text{cm}$, relativna napaka je okrog $0{,}2\,\%$.« -/
theorem p2_odgovor (q H D : ℝ) (hq : Odstop visine (sr visine) q) (hD : Zaokr 0.1 q D) (hH : Zaokr 0.1 (sr visine) H) :
    H = 172.5 ∧ D = 0.4 ∧ |rel D H - pr 0.2| < pr 0.05 := by
  rw [(p2_odstopanje.2.2.2 q).1 hq] at hD
  rw [visine_sr] at hH
  have e1 := (isto_mesto H).1 hH
  have e2 := (eno_mesto.1 D).1 hD
  subst e1 e2; exact ⟨rfl, rfl, p2_relativna.2.2.2⟩

example := p2_odgovor 0.36 172.5 0.4 zapis.2.1 zapis.2.2.1 (by rw [visine_sr]; exact zapis.2.2.2)

/-! ## Primer 3 -/

/-- Primer 3: preoblikovanje pri V ≠ 0 in δ ≠ 0.
trditev: FIZ-SS-1/merske-napake#p3-obrazec
besedilo: »$\delta = \dfrac{\Delta V}{V}$, preoblikovano $V_\text{min} = \dfrac{\Delta V}{\delta}$« -/
theorem p3_obrazec (dV V δ : ℝ) (hV : V ≠ 0) (hδ : δ ≠ 0) : δ = dV / V ↔ V = dV / δ := by
  rw [eq_div_iff hV, eq_div_iff hδ, mul_comm]

example := p3_obrazec 0.2 4 0.05 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: relativna napaka je točno 5 % natanko pri V = ΔV/0,05 (V > 0).
trditev: FIZ-SS-1/merske-napake#p3-obrni
besedilo: »Iščemo prostornino, pri kateri je relativna napaka točno $5\,\%$, zato enačbo obrnemo: $V_\text{min} = \dfrac{\Delta V}{\delta}$.« -/
theorem p3_obrni (dV V : ℝ) (hV : 0 < V) : rel dV V = pr 5 ↔ V = dV / 0.05 := by
  rw [rel, pr, eq_comm, p3_obrazec dV V _ hV.ne' (by norm_num)]; norm_num

example := p3_obrni 0.2 4 (by norm_num)

/-- Primer 3, korak 2: pogoj »največ 5 %« velja natanko za V ≥ 4; pri večjih odmerkih je delež manjši.
trditev: FIZ-SS-1/merske-napake#p3-najmanjsi
besedilo: »$V_\text{min} = \dfrac{0{,}2\,\text{ml}}{0{,}05} = 4\,\text{ml}$. Pri večjih odmerkih je delež napake še manjši.« -/
theorem p3_najmanjsi (V W : ℝ) (hV : 0 < V) (hW : V < W) :
    (0.2 / 0.05 : ℝ) = 4 ∧ rel 0.2 4 = pr 5 ∧ (rel 0.2 V ≤ pr 5 ↔ 4 ≤ V) ∧ rel 0.2 W < rel 0.2 V := by
  refine ⟨by norm_num, by norm_num [rel, pr], ?_, div_lt_div_of_pos_left (by norm_num) hV hW⟩
  rw [rel, pr, div_le_iff₀ hV]
  constructor <;> intro h <;> linarith

example := p3_najmanjsi 4 5 (by norm_num) (by norm_num)

/-- Primer 3, korak 3.
trditev: FIZ-SS-1/merske-napake#p3-pet-ml
besedilo: »Za $V_2 = 0{,}5\,\text{ml}$ s $5$-ml brizgo: $\delta = \dfrac{\Delta V}{V_2} = \dfrac{0{,}2\,\text{ml}}{0{,}5\,\text{ml}} = 0{,}4 = 40\,\%$, kar je osemkrat preveč.« -/
theorem p3_pet_ml : rel 0.2 0.5 = 0.2 / 0.5 ∧ (0.2 / 0.5 : ℝ) = 0.4 ∧ (0.4 : ℝ) = pr 40 ∧ pr 40 = 8 * pr 5 := by norm_num [rel, pr]

/-- Primer 3, korak 4.
trditev: FIZ-SS-1/merske-napake#p3-en-ml
besedilo: »Z $1$-ml brizgo: $\delta = \dfrac{0{,}01\,\text{ml}}{0{,}5\,\text{ml}} = 0{,}02 = 2\,\%$, kar je pod mejo, ker je razdelek dvajsetkrat manjši.« -/
theorem p3_en_ml : rel 0.01 0.5 = 0.01 / 0.5 ∧ (0.01 / 0.5 : ℝ) = 0.02 ∧ (0.02 : ℝ) = pr 2 ∧ pr 2 < pr 5 ∧ (0.01 : ℝ) = 0.2 / 20 := by
  norm_num [rel, pr]

/-- Primer 3, odgovor.
trditev: FIZ-SS-1/merske-napake#p3-odgovor
besedilo: »s $5$-ml brizgo smemo odmeriti najmanj $4\,\text{ml}$. Za $0{,}5\,\text{ml}$ ni primerna, $1$-ml brizga pa je.« -/
theorem p3_odgovor (V : ℝ) (hV : 0 < V) : (rel 0.2 V ≤ pr 5 ↔ 4 ≤ V) ∧ ¬ rel 0.2 0.5 ≤ pr 5 ∧ rel 0.01 0.5 ≤ pr 5 :=
  ⟨(p3_najmanjsi V (V + 1) hV (by linarith)).2.2.1, by norm_num [rel, pr], by norm_num [rel, pr]⟩

example := p3_odgovor 4 (by norm_num)

/-- Graf za 5-ml brizgo: strogo pada za V > 0, mejo 5 % seka natanko pri 4, pri 0,5 je 40 %.
trditev: FIZ-SS-1/merske-napake#p3-graf
besedilo: »Krivulja pada, ker isti razdelek delimo z vedno večjim odmerkom. Črtkano mejo $5\,\%$ seka pri $4\,\text{ml}$; pri $0{,}5\,\text{ml}$ je točka visoko, pri $40\,\%$.« -/
theorem p3_graf : StrictAntiOn (rel 0.2) (Set.Ioi 0) ∧ (∀ V, 0 < V → (rel 0.2 V = pr 5 ↔ V = 4)) ∧ rel 0.2 0.5 = pr 40 := by
  refine ⟨fun x hx y _ hxy => div_lt_div_of_pos_left (by norm_num) hx hxy, fun V hV => ?_, by norm_num [rel, pr]⟩
  rw [p3_obrni 0.2 V hV]; norm_num

example := p3_graf.2.1 4 (by norm_num)

/-- Premisli: največji razdelek pri 0,5 ml in meji 5 %; 0,01 mu ustreza.
trditev: FIZ-SS-1/merske-napake#p3-razdelek
besedilo: »$\Delta V = 0{,}05 \cdot 0{,}5\,\text{ml} = 0{,}025\,\text{ml}$. Vsaka brizga z razdelki po $0{,}025\,\text{ml}$ ali manj je dovolj fina, zato $1$-ml brizga z $0{,}01\,\text{ml}$ ustreza.« -/
theorem p3_razdelek (dV : ℝ) : (0.05 * 0.5 : ℝ) = 0.025 ∧ (rel dV 0.5 = pr 5 ↔ dV = 0.05 * 0.5) ∧ (rel dV 0.5 ≤ pr 5 ↔ dV ≤ 0.025) ∧
    (0.01 : ℝ) ≤ 0.025 := by
  simp only [rel, pr]
  rw [div_eq_iff (by norm_num), div_le_iff₀ (by norm_num)]
  refine ⟨by norm_num, ?_, ?_, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-! ## Primer 4 -/

/-- Primer 4: |N − N₀| ≤ ΔN je isto kot |4N − 4N₀| ≤ 4ΔN; minuta ima štiri četrtine po 15 s, relativna napaka ostane ista.
trditev: FIZ-SS-1/merske-napake#p4-obrazec
besedilo: »Minuta ima štiri četrtine: $f = 4N$ in $\Delta f = 4\,\Delta N$; $\delta = \dfrac{\Delta f}{f}$« -/
theorem p4_obrazec (N N₀ dN : ℝ) : (4 * 15 : ℝ) = 60 ∧ (|N - N₀| ≤ dN ↔ |4 * N - 4 * N₀| ≤ 4 * dN) ∧
    rel (4 * dN) (4 * N₀) = rel dN N₀ := by
  refine ⟨by norm_num, ?_, mul_div_mul_left dN N₀ (by norm_num)⟩
  rw [← mul_sub, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 4), mul_le_mul_iff_right₀ (by norm_num)]

/-- Primer 4, korak 1.
trditev: FIZ-SS-1/merske-napake#p4-utrip
besedilo: »Utrip na minuto: $f = 4 \cdot 18 = 72$ udarcev na minuto.« -/
theorem p4_utrip : 4 * 18 = 72 := by norm_num

/-- Primer 4, korak 2.
trditev: FIZ-SS-1/merske-napake#p4-negotovost
besedilo: »Izmerjeno število pomnožimo s $4$, zato se s $4$ pomnoži tudi njegova negotovost: od $17$ do $19$ udarcev postane od $68$ do $76$ na minuto, torej $\Delta f = 4 \cdot 1 = 4$ udarci na minuto.« -/
theorem p4_negotovost (N : ℝ) : (17 ≤ N ∧ N ≤ 19 ↔ 68 ≤ 4 * N ∧ 4 * N ≤ 76) ∧ (18 - 1 : ℝ) = 17 ∧ (18 + 1 : ℝ) = 19 ∧
    (72 - 4 : ℝ) = 68 ∧ (72 + 4 : ℝ) = 76 ∧ (4 * 1 : ℝ) = 4 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> exact ⟨by linarith, by linarith⟩

/-- Primer 4, rezultat.
trditev: FIZ-SS-1/merske-napake#p4-rezultat
besedilo: »$f = (72 \pm 4)$ udarcev na minuto, $\delta = \dfrac{4}{72} \approx 0{,}056 \approx 6\,\%$. Enako dobiš iz $\dfrac{1}{18}$: z množenjem s $4$ se relativna napaka ne spremeni. Če bi šteli celo minuto, bi bila napaka le en udarec od $72$, približno $1{,}4\,\%$.« -/
theorem p4_rezultat : (4 * 18 : ℝ) = 72 ∧ (4 * 1 : ℝ) = 4 ∧ rel 4 72 = 4 / 72 ∧ |(4 / 72 : ℝ) - 0.056| < 0.0005 ∧
    |rel 4 72 - pr 6| < pr 0.5 ∧ rel 4 72 = rel 1 18 ∧ |rel 1 72 - pr 1.4| < pr 0.05 := by
  simp only [rel, pr, abs_lt]; norm_num

/-! ## Pogoste napake in povzetek -/

/-- 50 g je manj kot 0,5 kg, relativna napaka dojenčka pa je večja.
trditev: FIZ-SS-1/merske-napake#napaka-absolutna
besedilo: »Absolutna napaka sama ne pove, kako dobra je meritev, ker je ne primerja z velikostjo količine. Za primerjavo uporabi relativno napako.« -/
theorem napaka_absolutna : (0.05 : ℝ) < 0.5 ∧ rel 0.5 80 < rel 0.05 4 := by norm_num [rel]

/-- Obrnjen ulomek 50, »0,02 %« namesto 2 %; pravilno je 5/250.
trditev: FIZ-SS-1/merske-napake#napaka-ulomek
besedilo: »**Obrnjen ulomek ali pozabljeni odstotki.** Pri $\Delta V = 5\,\text{ml}$ in $V = 250\,\text{ml}$ kdo izračuna $\dfrac{250}{5} = 50$ ali zapiše $0{,}02\,\%$. Pravilno je $\dfrac{5}{250} = 0{,}02 = 2\,\%$: napaka je zgoraj, za odstotke množimo s $100$.« -/
theorem napaka_ulomek : (250 / 5 : ℝ) = 50 ∧ rel 5 250 = 5 / 250 ∧ (5 / 250 : ℝ) = 0.02 ∧ (0.02 : ℝ) = pr 2 ∧ pr 0.02 ≠ rel 5 250 ∧
    rel 5 250 ≠ 50 ∧ ∀ x : ℝ, x = pr (x * 100) := by
  refine ⟨by norm_num, rfl, by norm_num, by norm_num [pr], by norm_num [rel, pr], by norm_num [rel], fun x => ?_⟩
  rw [pr]; ring

/-- Razpon M − m med največjo in najmanjšo meritvijo: napaka (odstopanje od povprečja p) je vsaj polovica razpona in ga ne presega,
če je povprečje med njima; če je p povprečje meritev in te niso vse enake, je strogo manjša. Pri petih višinah je 0,36 od 0,7.
trditev: FIZ-SS-1/merske-napake#napaka-razpon
besedilo: »napaka pa sega od povprečja le do bolj oddaljenega roba, torej manj kot cel razpon.« -/
theorem napaka_razpon (l : List ℝ) (p d m M : ℝ) (h : Odstop l p d) (hm : m ∈ l) (hM : M ∈ l) (h1 : ∀ x ∈ l, m ≤ x ∧ x ≤ M)
    (hp : m ≤ p ∧ p ≤ M) : (M - m) / 2 ≤ d ∧ d ≤ M - m ∧ (d = M - p ∨ d = p - m) ∧ (p = sr l → m < M → d < M - m) := by
  have hl : (0 : ℝ) < l.length := by exact_mod_cast List.length_pos_of_mem hm
  obtain ⟨k, y, hy, e⟩ := h
  have a := abs_le.1 (k m hm)
  have b := abs_le.1 (k M hM)
  have c := h1 y hy
  refine ⟨by linarith, ?_, ?_, fun hp' hmM => ?_⟩
  · rw [← e, abs_le]; constructor <;> linarith
  · rcases abs_cases (y - p) with ⟨q, _⟩ | ⟨q, _⟩
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  · have s1 := List.sum_lt_sum (l := l) (fun _ => m) id (fun x hx => (h1 x hx).1) ⟨M, hM, hmM⟩
    have s2 := List.sum_lt_sum (l := l) id (fun _ => M) (fun x hx => (h1 x hx).2) ⟨m, hm, hmM⟩
    simp only [List.map_const', List.sum_replicate, nsmul_eq_mul, List.map_id] at s1 s2
    have a1 : m < p := by rw [hp', sr, lt_div_iff₀ hl]; linarith
    have a2 : p < M := by rw [hp', sr, div_lt_iff₀ hl]; linarith
    rw [← e, abs_lt]; constructor <;> linarith

example := (napaka_razpon visine 172.46 0.36 172.1 172.8 visine_odstop (by simp [visine]) (by simp [visine])
  p2_odstopanje.2.2.1 (by norm_num)).2.2.2 (by norm_num [sr, visine]) (by norm_num)

/-- Povzetek: pravilo ene ali enakih meritev (n + 1 meritev z isto vrednostjo x, razdelek r ≥ 0).
trditev: FIZ-SS-1/merske-napake#povzetek-ena
besedilo: »Pri eni meritvi (ali enakih meritvah) je $\Delta x$ najmanjši razdelek merila.« -/
theorem povzetek_ena (x r d : ℝ) (n : ℕ) (hr : 0 ≤ r) : AbsNapaka (List.replicate (n + 1) x) r d ↔ d = r := by
  have h := (pravilo [0] r r x r n hr ((ena_meritev hr).2 rfl)).2.2
  constructor
  · rintro ⟨q, hq, rfl⟩
    obtain ⟨q', hq', e⟩ := h
    rw [odstop_enolicno hq hq']; exact e.symm
  · rintro rfl; exact h

example := povzetek_ena 63.8 0.1 0.1 2 (by norm_num)

/-- Povzetek: brez enote (faktor enote k ≠ 0 se pokrajša), odstotki.
trditev: FIZ-SS-1/merske-napake#povzetek-relativna
besedilo: »Relativna napaka $\delta = \dfrac{\Delta x}{\bar{x}}$ je brez enote, navadno v odstotkih« -/
theorem povzetek_relativna (d x k : ℝ) (hk : k ≠ 0) : rel (k * d) (k * x) = rel d x ∧ rel d x = pr (rel d x * 100) :=
  ⟨mul_div_mul_left d x hk, napaka_ulomek.2.2.2.2.2.2 _⟩

example := povzetek_relativna 0.4 172.5 0.01 (by norm_num)

/-- Povzetek: večja količina, ista absolutna napaka d > 0.
trditev: FIZ-SS-1/merske-napake#povzetek-vecja
besedilo: »enaka absolutna napaka pri večji količini pomeni manjšo relativno napako.« -/
theorem povzetek_vecja (d x y : ℝ) (hd : 0 < d) (hx : 0 < x) (hxy : x < y) : rel d y < rel d x :=
  div_lt_div_of_pos_left hd hx hxy

example := povzetek_vecja 0.1 4 80 (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Tarči: krog 2 cm na polmeru 4 cm in 10 cm; mama ima večjo absolutno in manjšo relativno napako.
trditev: FIZ-SS-1/merske-napake#tarci
besedilo: »Krog s polmerom $2\,\text{cm}$ je na tarči s polmerom $4\,\text{cm}$ ogromen (polovica polmera), na tarči s polmerom $10\,\text{cm}$ pa majhen (petina polmera). Tako je bilo pri dojenčku in mami: pri mami je bila napaka v gramih večja, tarča (njena masa) pa še veliko večja.« -/
theorem tarci : (2 / 4 : ℝ) = 1 / 2 ∧ (2 / 10 : ℝ) = 1 / 5 ∧ (50 : ℝ) < 500 ∧ rel 500 80000 < rel 50 4000 := by norm_num [rel]

/-- Pot 100 km = 100 000 m.
trditev: FIZ-SS-1/merske-napake#morje
besedilo: »Če voziš $100\,\text{km}$ na morje, je $10\,\text{m}$ zanemarljivo: to je le $0{,}01\,\%$ poti.« -/
theorem morje : rel 10 (100 * 1000) = pr 0.01 := by norm_num [rel, pr]

/-! ## Preveri se -/

/-- Karton (158 ± 1): 1/158 je 0,6 %, ne 1 %.
trditev: FIZ-SS-1/merske-napake#k-karton
besedilo: »Relativna napaka nima enote in bi bila tu $\dfrac{1}{158} \approx 0{,}6\,\%$. Številka z enoto cm je absolutna napaka.« -/
theorem k_karton : |rel 1 158 - pr 0.6| < pr 0.05 ∧ rel 1 158 ≠ pr 1 := by simp only [rel, pr, abs_lt]; norm_num

/-- Razvrščanje: 0,6 %, 1 %, 2 %, 4 %, naraščajoče.
trditev: FIZ-SS-1/merske-napake#k-razvrsti
besedilo: »Relativne napake: odrasli približno $0{,}6\,\%$, novorojenček $1\,\%$, tableta $2\,\%$, sirup $4\,\%$.« -/
theorem k_razvrsti : |rel 1 180 - pr 0.6| < pr 0.05 ∧ rel 0.5 50 = pr 1 ∧ rel 10 500 = pr 2 ∧ rel 0.2 5 = pr 4 ∧
    rel 1 180 < rel 0.5 50 ∧ rel 0.5 50 < rel 10 500 ∧ rel 10 500 < rel 0.2 5 := by
  simp only [rel, pr, abs_lt]; norm_num

/-- Pretvorba v metre: obe števili sta stokrat manjši, količnik je enak.
trditev: FIZ-SS-1/merske-napake#k-metri-enako
besedilo: »Absolutna napaka se v metrih res zapiše s stokrat manjšim številom, a tudi povprečje. Količnik ostane enak.« -/
theorem k_metri_enako (d x : ℝ) : (0.4 / 100 : ℝ) = 0.004 ∧ rel (d / 100) (x / 100) = rel d x :=
  ⟨by norm_num, div_div_div_cancel_right₀ (by norm_num) d x⟩

/-- 0,4 cm v metrih (1 cm = 1/100 m) je 0,004 m; število ni več 0,4.
trditev: FIZ-SS-1/merske-napake#k-metri-stevilo
besedilo: »Absolutna napaka ima enoto: $0{,}4\,\text{cm} = 0{,}004\,\text{m}$. Pri pretvorbi se spremeni tudi njeno število.« -/
theorem k_metri_stevilo : (0.4 * (1 / 100) : ℝ) = 0.004 ∧ (0.004 : ℝ) ≠ 0.4 := by norm_num

/-- Relativna napaka v metrih in centimetrih.
trditev: FIZ-SS-1/merske-napake#k-metri
besedilo: »$\delta = \dfrac{0{,}004\,\text{m}}{1{,}725\,\text{m}} = \dfrac{0{,}4\,\text{cm}}{172{,}5\,\text{cm}} \approx 0{,}2\,\%$. Relativna napaka nima enote, zato je pretvorba ne spremeni.« -/
theorem k_metri (d x k : ℝ) (hk : k ≠ 0) : (0.004 / 1.725 : ℝ) = 0.4 / 172.5 ∧ |rel 0.4 172.5 - pr 0.2| < pr 0.05 ∧
    rel (k * d) (k * x) = rel d x := ⟨by norm_num, p2_relativna.2.2.2, mul_div_mul_left d x hk⟩

example := k_metri 0.4 172.5 0.01 (by norm_num)

/-- Tri meritve roke.
pomozno -/
theorem roka : sr [61.2, 61.4, 61.9] = 61.5 ∧ Odstop [61.2, 61.4, 61.9] 61.5 0.4 := by
  refine ⟨by norm_num [sr], ?_, 61.9, by simp, by norm_num⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq, abs_le]
  norm_num

/-- Roka: 0,7 je razpon, največje odstopanje je 0,4.
trditev: FIZ-SS-1/merske-napake#k-roka-razpon
besedilo: »To je razpon med skrajnima meritvama. Napaka sega od povprečja $61{,}5\,\text{cm}$ le do najbolj oddaljene meritve.« -/
theorem k_roka_razpon : (61.9 - 61.2 : ℝ) = 0.7 ∧ sr [61.2, 61.4, 61.9] = 61.5 ∧ ¬ Odstop [61.2, 61.4, 61.9] 61.5 0.7 :=
  ⟨by norm_num, roka.1, fun h => absurd (odstop_enolicno h roka.2) (by norm_num)⟩

/-- Roka: 61,2 odstopa za 0,3, meritev 61,9 za 0,4.
trditev: FIZ-SS-1/merske-napake#k-roka-manjse
besedilo: »To je odstopanje meritve $61{,}2\,\text{cm}$. Meritev $61{,}9\,\text{cm}$ odstopa od povprečja bolj, za $0{,}4\,\text{cm}$.« -/
theorem k_roka_manjse : |(61.2 : ℝ) - 61.5| = 0.3 ∧ |(61.9 : ℝ) - 61.5| = 0.4 ∧ (0.3 : ℝ) < 0.4 := by
  norm_num [abs_of_neg]

/-- Roka: razdelek 0,1 je spodnja meja, napaka je 0,4.
trditev: FIZ-SS-1/merske-napake#k-roka-razdelek
besedilo: »To je razdelek merila, ki je le spodnja meja napake. Tu meritve odstopajo od povprečja bolj, zato je napaka večja.« -/
theorem k_roka_razdelek (d : ℝ) : (AbsNapaka [61.2, 61.4, 61.9] 0.1 d ↔ d = 0.4) ∧ (0.1 : ℝ) < 0.4 := by
  have h : Odstop [61.2, 61.4, 61.9] (sr [61.2, 61.4, 61.9]) 0.4 := by rw [roka.1]; exact roka.2
  refine ⟨⟨?_, ?_⟩, by norm_num⟩
  · rintro ⟨q, hq, rfl⟩
    rw [odstop_enolicno hq h]; norm_num
  · rintro rfl; exact ⟨0.4, h, by norm_num⟩

/-- Roka: povprečje in napaka.
trditev: FIZ-SS-1/merske-napake#k-roka
besedilo: »Povprečje je $\dfrac{61{,}2 + 61{,}4 + 61{,}9}{3}\,\text{cm} = 61{,}5\,\text{cm}$. Največje odstopanje ima $61{,}9\,\text{cm}$: $\Delta x = 0{,}4\,\text{cm}$, rezultat $(61{,}5 \pm 0{,}4)\,\text{cm}$.« -/
theorem k_roka : sr [61.2, 61.4, 61.9] = (61.2 + 61.4 + 61.9) / 3 ∧ ((61.2 + 61.4 + 61.9) / 3 : ℝ) = 61.5 ∧
    |(61.9 : ℝ) - 61.5| = 0.4 ∧ ∀ d, Odstop [61.2, 61.4, 61.9] (sr [61.2, 61.4, 61.9]) d ↔ d = 0.4 := by
  refine ⟨by norm_num [sr], by norm_num, by norm_num, fun d => ?_⟩
  rw [roka.1]
  exact ⟨fun h => odstop_enolicno h roka.2, by rintro rfl; exact roka.2⟩

/-- Brizga pri 10 %: 0,2/10 = 0,02 ni pravi odmerek.
trditev: FIZ-SS-1/merske-napake#k-brizga-odstotki
besedilo: »Odstotkov nisi pretvoril: $\dfrac{0{,}2}{10} = 0{,}02$. Pravilno je $10\,\% = 0{,}1$.« -/
theorem k_brizga_odstotki : (0.2 / 10 : ℝ) = 0.02 ∧ pr 10 = 0.1 ∧ rel 0.2 0.02 ≠ pr 10 := by norm_num [rel, pr]

/-- Brizga: obrnjen ulomek 0,5; pravilno V = ΔV/δ (V, δ ≠ 0).
trditev: FIZ-SS-1/merske-napake#k-brizga-obrnjen
besedilo: »To je obrnjen ulomek $\dfrac{0{,}1}{0{,}2}$. Odmerek je $\dfrac{\Delta V}{\delta}$.« -/
theorem k_brizga_obrnjen (dV V δ : ℝ) (hV : V ≠ 0) (hδ : δ ≠ 0) (h : δ = rel dV V) :
    (0.1 / 0.2 : ℝ) = 0.5 ∧ rel 0.2 0.5 ≠ 0.1 ∧ V = dV / δ :=
  ⟨by norm_num, by norm_num [rel], (p3_obrazec dV V δ hV hδ).1 h⟩

example := k_brizga_obrnjen 0.2 2 0.1 (by norm_num) (by norm_num) (by norm_num [rel])

/-- Brizga: krivulja seka 10 % (V > 0) natanko pri 2 ml.
trditev: FIZ-SS-1/merske-napake#k-brizga
besedilo: »Krivulja seka črto $10\,\%$ pri $2\,\text{ml}$. Račun: $V = \dfrac{\Delta V}{\delta} = \dfrac{0{,}2\,\text{ml}}{0{,}1} = 2\,\text{ml}$.« -/
theorem k_brizga (V : ℝ) (hV : 0 < V) : (rel 0.2 V = pr 10 ↔ V = 0.2 / 0.1) ∧ (0.2 / 0.1 : ℝ) = 2 := by
  refine ⟨?_, by norm_num⟩
  rw [rel, pr, eq_comm, p3_obrazec 0.2 V _ hV.ne' (by norm_num)]; norm_num

example := k_brizga 2 (by norm_num)

/-- Obseg glave: 0,27 → 0,3 in 35,733 → 35,7 sta edini zaokrožitvi na desetinke.
trditev: FIZ-SS-1/merske-napake#k-glava
besedilo: »Napaka $0{,}27 \to 0{,}3$ (eno veljavno mesto), povprečje $35{,}733 \to 35{,}7$ (isto decimalno mesto).« -/
theorem k_glava (y z : ℝ) : (Zaokr 0.1 0.27 y ↔ y = 0.3) ∧ (Zaokr 0.1 35.733 z ↔ z = 35.7) := by
  constructor
  · constructor
    · rintro ⟨⟨n, rfl⟩, h⟩
      rw [abs_le] at h
      have h1 : (2 : ℝ) < n := by linarith [h.1, h.2]
      have h2 : (n : ℝ) < 4 := by linarith [h.1, h.2]
      have h3 : (2 : ℤ) < n := by exact_mod_cast h1
      have h4 : n < (4 : ℤ) := by exact_mod_cast h2
      have : n = 3 := by omega
      subst this; norm_num
    · rintro rfl; exact ⟨⟨3, by norm_num⟩, by rw [abs_le]; norm_num⟩
  · constructor
    · rintro ⟨⟨n, rfl⟩, h⟩
      rw [abs_le] at h
      have h1 : (356 : ℝ) < n := by linarith [h.1, h.2]
      have h2 : (n : ℝ) < 358 := by linarith [h.1, h.2]
      have h3 : (356 : ℤ) < n := by exact_mod_cast h1
      have h4 : n < (358 : ℤ) := by exact_mod_cast h2
      have : n = 357 := by omega
      subst this; norm_num
    · rintro rfl; exact ⟨⟨357, by norm_num⟩, by rw [abs_le]; norm_num⟩

end Evklid.Lekcije.FIZ_SS_1.MerskeNapake
