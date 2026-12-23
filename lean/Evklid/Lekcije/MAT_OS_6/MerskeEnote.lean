/-
vir: content/lessons/MAT-OS-6/merske-enote.md
sha256: 2b312e8e3cdd4278cb1a549a18377195ac7fb63b154095683eb549e4a861915f
Model: vsaka enota je realno število, večkratnik osnovne enote svoje količine; količina je število · enota (»65 cm« je
65 * cm), pretvorba je enakost takih zmnožkov. Dolžina: cm = 1, mm = cm/10, dm = 10 cm, m = 10 dm, km = 1000 m. Masa:
g = 1, dag = 10 g, kg = 100 dag, t = 1000 kg. Prostornina: ml = cm³, cl = 10 ml, dl = 10 cl, l = 10 dl, hl = 100 l. Čas:
s = 1, min = 60 s, h = 60 min, dan = 24 h (`minuta`, `ura`, `dan`). Faktorji stopnic so definicije iz tabel in lestev lekcije,
vse druge pretvorbe (tudi 1 l = 1 dm³) so izreki.
Ker je cm = 1, enakost sama ne loči cm, cm² in cm³ (niti različnih količin); zveza litra s kubičnim decimetrom je zato
dokazana tudi za poljubno dolžino c centimetra: 1000 · c³ = (10 · c)³. V korakih rešenih primerov, kjer pretvarjamo, je dokazano
tudi, da je število eno samo (↔). Decimalni zapis s celim delom c in števkami d₁, d₂, … za vejico je `dec c [d₁, d₂, …]`;
premik vejice v desno za n mest prestavi prvih n števk za vejico v celi del (`premik_vejice`).
Ni v Leanu: zgodbe (struna, bend, boben, recept), simulacija in risba stopnic; notne vrednosti kot analogija (dokazan je le takt s 4 četrtinkami ali 8 osminkami); navodila
(»najprej se vprašaj, ali greš v večjo enoto«); vprašanja in možnosti kviza. Količine različnih vrst Lean ne ločuje po tipu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.MerskeEnote

/-- Centimeter (osnovna enota dolžine). -/
noncomputable def cm : ℝ := 1
/-- Milimeter: 1 cm = 10 mm. -/
noncomputable def mm : ℝ := cm / 10
/-- Decimeter: 10 cm. -/
noncomputable def dm : ℝ := 10 * cm
/-- Meter: 10 dm. -/
noncomputable def m : ℝ := 10 * dm
/-- Kilometer: 1000 m. -/
noncomputable def km : ℝ := 1000 * m
/-- Gram (osnovna enota mase). -/
noncomputable def g : ℝ := 1
/-- Dekagram: 10 g. -/
noncomputable def dag : ℝ := 10 * g
/-- Kilogram: 100 dag. -/
noncomputable def kg : ℝ := 100 * dag
/-- Tona: 1000 kg. -/
noncomputable def t : ℝ := 1000 * kg
/-- Mililiter: kubični centimeter. -/
noncomputable def ml : ℝ := cm ^ 3
/-- Centiliter: 10 ml. -/
noncomputable def cl : ℝ := 10 * ml
/-- Deciliter: 10 cl. -/
noncomputable def dl : ℝ := 10 * cl
/-- Liter: 10 dl. -/
noncomputable def l : ℝ := 10 * dl
/-- Hektoliter: 100 l. -/
noncomputable def hl : ℝ := 100 * l
/-- Sekunda (osnovna enota časa). -/
noncomputable def s : ℝ := 1
/-- Minuta: 60 s. -/
noncomputable def minuta : ℝ := 60 * s
/-- Ura: 60 min. -/
noncomputable def ura : ℝ := 60 * minuta
/-- Dan: 24 h. -/
noncomputable def dan : ℝ := 24 * ura

/-- Vrednost števk d₁, d₂, … za vejico: d₁/10 + d₂/100 + … -/
noncomputable def decDel : List ℕ → ℝ
  | [] => 0
  | d :: l => (d + decDel l) / 10

/-- Decimalno število s celim delom c in števkami l za vejico. -/
noncomputable def dec (c : ℕ) (l : List ℕ) : ℝ := c + decDel l

/-- Števke l, pripisane celemu številu c. -/
def pripisi (c : ℕ) (l : List ℕ) : ℕ := l.foldl (fun a d => 10 * a + d) c

attribute [local simp] mm cm dm m km g dag kg t ml cl dl l hl s minuta ura dan

/-! ## Splošno pravilo -/

/-- Povzetek in Pravilo: naj bo večja enota A = k · B (B ≠ 0, k > 1). V manjšo enoto množimo, v večjo delimo s k; število pri
manjši enoti je večje (x > 0).
trditev: MAT-OS-6/merske-enote#pravilo
besedilo: »V manjšo enoto **množimo**, v večjo **delimo**. Manjša enota pomeni večje število.« -/
theorem pravilo {A B k : ℝ} (hB : B ≠ 0) (hk : 1 < k) (hA : A = k * B) (x y : ℝ) :
    (x * A = y * B ↔ y = x * k) ∧ (x * A = y * B ↔ x = y / k) ∧ (0 < x → x * A = y * B → x < y) := by
  have hk0 : k ≠ 0 := by linarith
  have h1 : x * A = y * B ↔ y = x * k := by
    rw [hA, ← mul_assoc, mul_left_inj' hB, eq_comm]
  refine ⟨h1, ?_, fun hx he => ?_⟩
  · rw [h1, eq_div_iff hk0, eq_comm]
  · rw [h1.mp he]; nlinarith

example := (pravilo (A := m) (B := cm) (k := 100) (by norm_num) (by norm_num) (by norm_num) 0.65 65).2.2 (by norm_num)
  (by norm_num)

/-- Pravilo, navzdol: v manjšo enoto (A = k · B) število pomnožiš s faktorjem k in je zato večje.
trditev: MAT-OS-6/merske-enote#navzdol
besedilo: »**navzdol**, v manjšo enoto: število **pomnožiš** s faktorji stopnic, zato je večje;« -/
theorem navzdol {A B k x : ℝ} (hk : 1 < k) (hA : A = k * B) (hx : 0 < x) : x * A = (x * k) * B ∧ x < x * k :=
  ⟨by rw [hA]; ring, by nlinarith⟩

example := navzdol (A := m) (B := cm) (k := 100) (x := 0.65) (by norm_num) (by norm_num) (by norm_num)

/-- Pravilo, navzgor: v večjo enoto (A = k · B) število deliš s faktorjem k in je zato manjše.
trditev: MAT-OS-6/merske-enote#navzgor
besedilo: »**navzgor**, v večjo enoto: število **deliš** s faktorji stopnic, zato je manjše.« -/
theorem navzgor {A B k x : ℝ} (hk : 1 < k) (hA : A = k * B) (hx : 0 < x) : x * B = (x / k) * A ∧ x / k < x := by
  have hk0 : k ≠ 0 := by linarith
  exact ⟨by rw [hA]; field_simp, div_lt_self hx hk⟩

example := navzgor (A := m) (B := cm) (k := 100) (x := 65) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: pretvarjanje spremeni zapis (število in enoto), količina ostane enaka: x · A = (x · k) · B za A = k · B.
trditev: MAT-OS-6/merske-enote#kolicina-ostane
besedilo: »Pretvarjanje spremeni zapis (število in enoto), količina ostane enaka.« -/
theorem kolicina_ostane {A B k : ℝ} (hA : A = k * B) (x : ℝ) : x * A = (x * k) * B := by rw [hA]; ring

example := kolicina_ostane (A := m) (B := cm) (k := 100) (by norm_num) 0.65

/-- Premik vejice: pri množenju z 10ⁿ gre n števk p izza vejice v celi del (n mest desno), pri deljenju z 10ⁿ obratno (n mest
levo); števke in njihov vrstni red so isti. Prazna mesta zapolnijo ničle, ki vrednosti ne spremenijo. Lekcija rabi n = 1, 2, 3.
trditev: MAT-OS-6/merske-enote#premik-vejice
besedilo: »Takrat se premakne le decimalna vejica: za eno, dve ali tri mesta.« -/
theorem premik_vejice (c : ℕ) (p l : List ℕ) :
    dec c (p ++ l) * 10 ^ p.length = dec (pripisi c p) l ∧ dec (pripisi c p) l / 10 ^ p.length = dec c (p ++ l) ∧
      pripisi (pripisi c p) l = pripisi c (p ++ l) ∧ ∀ k, dec c (l ++ List.replicate k 0) = dec c l := by
  have h1 : ∀ (p : List ℕ) (c : ℕ), dec c (p ++ l) * 10 ^ p.length = dec (pripisi c p) l := by
    intro p
    induction p with
    | nil => intro c; simp [pripisi]
    | cons d p ih =>
      intro c
      have h := ih (10 * c + d)
      simp only [pripisi, List.foldl_cons, List.length_cons, List.cons_append, dec, decDel] at h ⊢
      rw [← h]
      push_cast
      ring
  refine ⟨h1 p c, ?_, by simp [pripisi], fun k => ?_⟩
  · rw [← h1 p c, mul_div_cancel_right₀ _ (by positivity)]
  · have h0 : decDel (List.replicate k 0) = 0 := by
      induction k with
      | zero => simp [decDel]
      | succ k ih => simp [List.replicate_succ, decDel, ih]
    have h : decDel (l ++ List.replicate k 0) = decDel l := by
      clear h1
      induction l with
      | nil => simpa [decDel] using h0
      | cons d l ih => simp only [List.cons_append, decDel, ih]
    rw [dec, dec, h]

/-! ## Razlaga -/

/-- Zakaj se tega učimo: 650 mm = 65 cm in 210 s = 3 min 30 s = 3,5 min; pri večji enoti (cm > mm, min > s) je število manjše
(65 < 650, 3,5 < 210).
trditev: MAT-OS-6/merske-enote#ista-kolicina
besedilo: »**ista količina je zapisana z različnima enotama.** Struna je ena sama, pesem traja enako dolgo. Spremenila sta se le število in enota ob njem. Pri večji enoti (centimeter, minuta) je število manjše, pri manjši enoti (milimeter, sekunda) večje.« -/
theorem ista_kolicina :
    650 * mm = 65 * cm ∧ (65 : ℝ) < 650 ∧ mm < cm ∧ 210 * s = 3 * minuta + 30 * s ∧ 210 * s = 3.5 * minuta ∧
      (3.5 : ℝ) < 210 ∧ s < minuta := by norm_num

/-- Lestev: meter je 10 decimetrov, decimeter 10 centimetrov.
trditev: MAT-OS-6/merske-enote#meter-na-dele
besedilo: »En meter razrežeš na $10$ decimetrov, en decimeter na $10$ centimetrov. Na vsaki stopnici navzdol je kosov več, vsak kos pa manjši.« -/
theorem meter_na_dele : 1 * m = 10 * dm ∧ 1 * dm = 10 * cm ∧ cm < dm ∧ dm < m := by norm_num

/-- Tabela: struna je 0,65 m = 65 cm = 650 mm (isti zapis trikrat).
trditev: MAT-OS-6/merske-enote#tabela-struna
besedilo: »| struna | $0{,}65$ | $65$ | $650$ |« -/
theorem tabela_struna : 0.65 * m = 65 * cm ∧ 65 * cm = 650 * mm := by norm_num

/-- Razlaga (premisli): 10 · 10 · 10 = 1000, zato je x m = 1000 x mm in 0,65 m = 650 mm; vsota 10 + 10 + 10 = 30 ni pravi
faktor.
trditev: MAT-OS-6/merske-enote#meter-milimeter
besedilo: »S $1000$, ker je $10 \cdot 10 \cdot 10 = 1000$. Zato je $0{,}65\,\text{m} = 650\,\text{mm}$. Faktorje stopnic med seboj množiš; če bi jih seštel ($10 + 10 + 10 = 30$), bi dobil napačen rezultat.« -/
theorem meter_milimeter (x y : ℝ) :
    10 * 10 * 10 = 1000 ∧ (x * m = y * mm ↔ y = x * 1000) ∧ 0.65 * m = 650 * mm ∧ 10 + 10 + 10 = 30 ∧
      1 * m ≠ 30 * mm := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, by norm_num⟩
  simp only [m, dm, mm, cm]
  constructor <;> intro hx <;> linarith

/-- Iz tabel: 1 kg = 100 dag = 1000 g, 1 dag = 10 g; 1 l = 10 dl = 1000 ml; 1 l = 1 dm³, 1 ml = 1 cm³. Zadnje
za poljubno dolžino c centimetra: če je 1 ml = c³, je 1 l = 10 · 10 · 10 ml = (10 · c)³.
trditev: MAT-OS-6/merske-enote#iz-tabel
besedilo: »Iz tabel razbereš, da je $1\,\text{kg} = 100\,\text{dag} = 1000\,\text{g}$ in $1\,\text{l} = 10\,\text{dl} = 1000\,\text{ml}$. Dekagram je torej $10$ gramov, kilogram pa je $100$ dekagramov. Liter je toliko kot kubični decimeter ($1\,\text{l} = 1\,\text{dm}^3$), mililiter toliko kot kubični centimeter ($1\,\text{ml} = 1\,\text{cm}^3$).« -/
theorem iz_tabel :
    1 * kg = 100 * dag ∧ 100 * dag = 1000 * g ∧ 1 * l = 10 * dl ∧ 10 * dl = 1000 * ml ∧ 1 * dag = 10 * g ∧
      1 * l = 1 * dm ^ 3 ∧ 1 * ml = 1 * cm ^ 3 ∧ ∀ c : ℝ, 10 * (10 * (10 * c ^ 3)) = (10 * c) ^ 3 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun c => by ring⟩

/-- Čas: pol ure je 30 minut, četrt ure 15 minut.
trditev: MAT-OS-6/merske-enote#pol-ure
besedilo: »Pol ure je $30$ minut, četrt ure $15$ minut. Pri času torej ne štejemo po deset, kot pri metrih in gramih.« -/
theorem pol_ure : ura / 2 = 30 * minuta ∧ ura / 4 = 15 * minuta := by norm_num

/-- Razlaga (premisli): 1,5 min = 1 min 30 s = 90 s in ne 1 min 50 s; pol minute je 30 s.
trditev: MAT-OS-6/merske-enote#poldruga-minuta
besedilo: »$1{,}5$ minute je ena minuta in še pol minute. Minuta ima $60$ sekund, ne $100$, zato je pol minute $30\,\text{s}$. Torej $1{,}5\,\text{min} = 1\,\text{min}\,30\,\text{s} = 90\,\text{s}$.« -/
theorem poldruga_minuta :
    1.5 * minuta = 1 * minuta + minuta / 2 ∧ 1 * minuta = 60 * s ∧ minuta / 2 = 30 * s ∧
      1.5 * minuta = 1 * minuta + 30 * s ∧ 1 * minuta + 30 * s = 90 * s ∧ 1.5 * minuta ≠ 1 * minuta + 50 * s := by
  norm_num

/-- Simulacija: 1,5 h je natanko 90 min in ne 150.
trditev: MAT-OS-6/merske-enote#ura-in-pol
besedilo: »Opazuj, da dobiš $90\,\text{min}$ in ne $150$.« -/
theorem ura_in_pol (x : ℝ) : (1.5 * ura = x * minuta ↔ x = 90) ∧ 1.5 * ura ≠ 150 * minuta := by
  refine ⟨?_, by norm_num⟩
  simp only [ura, minuta, s]
  constructor <;> intro hx <;> linarith

/-! ## Rešeni primeri -/

/-- Primer 1, formula: 1 m = 100 cm, 1 cm = 10 mm.
trditev: MAT-OS-6/merske-enote#primer-1-formula
besedilo: »Navzgor delimo, navzdol množimo: $1\,\text{m} = 100\,\text{cm}$, $1\,\text{cm} = 10\,\text{mm}$.« -/
theorem primer1_formula (x : ℝ) :
    1 * m = 100 * cm ∧ 1 * cm = 10 * mm ∧ x * cm = (x / 100) * m ∧ x * cm = (x * 10) * mm := by
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> simp only [m, dm, mm, cm] <;> ring

/-- Primer 1, korak 1: 65 cm = x m natanko pri x = 65 : 100 = 0,65; vejica se izza števk 6 in 5 premakne pred njiju (dve
mesti levo, `premik_vejice` s p = [6, 5]).
trditev: MAT-OS-6/merske-enote#primer-1-metri
besedilo: »Iz $\text{cm}$ v $\text{m}$ gremo dve stopnici navzgor, v večjo enoto, zato delimo s $100$: $65 : 100 = 0{,}65$. Vejica se premakne za dve mesti levo.« -/
theorem primer1_metri (x : ℝ) :
    (65 * cm = x * m ↔ x = 65 / 100) ∧ (65 : ℝ) / 100 = 0.65 ∧ 10 * 10 = 100 ∧
      pripisi 0 [6, 5] = 65 ∧ [6, 5].length = 2 ∧ (65 : ℝ) = dec (pripisi 0 [6, 5]) [] ∧
      dec (pripisi 0 [6, 5]) [] / 10 ^ 2 = dec 0 [6, 5] ∧ dec 0 [6, 5] = 0.65 := by
  refine ⟨?_, by norm_num, by norm_num, rfl, rfl, by norm_num [pripisi, dec, decDel], (premik_vejice 0 [6, 5] []).2.1,
    by norm_num [dec, decDel]⟩
  simp only [m, dm, cm]
  constructor <;> intro hx <;> linarith

/-- Primer 1, korak 2: 65 cm = x mm natanko pri x = 65 · 10 = 650.
trditev: MAT-OS-6/merske-enote#primer-1-milimetri
besedilo: »Iz $\text{cm}$ v $\text{mm}$ gremo eno stopnico navzdol, zato množimo z $10$: $65 \cdot 10 = 650$.« -/
theorem primer1_milimetri (x : ℝ) : (65 * cm = x * mm ↔ x = 65 * 10) ∧ (65 : ℝ) * 10 = 650 := by
  refine ⟨?_, by norm_num⟩
  simp only [mm, cm]
  constructor <;> intro hx <;> linarith

/-- Primer 1, korak 3: največja enota ima najmanjše število: 0,65 < 65 < 650, m > cm > mm.
trditev: MAT-OS-6/merske-enote#primer-1-smiselnost
besedilo: »Preverimo smiselnost: največja enota ($\text{m}$) ima najmanjše število. ✓« -/
theorem primer1_smiselnost : (0.65 : ℝ) < 65 ∧ (65 : ℝ) < 650 ∧ cm < m ∧ mm < cm := by norm_num

/-- Primer 1, odgovor: 65 cm = 0,65 m = 650 mm.
trditev: MAT-OS-6/merske-enote#primer-1-odgovor
besedilo: »Odgovor: struna je dolga $0{,}65\,\text{m}$ oziroma $650\,\text{mm}$.« -/
theorem primer1_odgovor : 65 * cm = 0.65 * m ∧ 65 * cm = 650 * mm := by norm_num

/-- Primer 2, formula: 1 kg = 100 dag = 1000 g.
trditev: MAT-OS-6/merske-enote#primer-2-formula
besedilo: »$1\,\text{kg} = 100\,\text{dag} = 1000\,\text{g}$« -/
theorem primer2_formula : 1 * kg = 100 * dag ∧ 100 * dag = 1000 * g := by norm_num

/-- Primer 2, korak 1: 2,4 kg = x dag natanko pri x = 2,4 · 100 = 240; vejica gre dve mesti desno, prazno mesto za 4 zapolni
ničla (2,4 = 2,40).
trditev: MAT-OS-6/merske-enote#primer-2-dekagrami
besedilo: »Iz $\text{kg}$ v $\text{dag}$ gremo navzdol s faktorjem $100$, zato množimo: $2{,}4 \cdot 100 = 240$. Vejica gre dve mesti desno; prazno mesto zapolnimo z ničlo.« -/
theorem primer2_dekagrami (x : ℝ) :
    (2.4 * kg = x * dag ↔ x = 2.4 * 100) ∧ (2.4 : ℝ) * 100 = 240 ∧ (2.4 : ℝ) = dec 2 [4] ∧ dec 2 [4] = dec 2 [4, 0] ∧
      [4, 0].length = 2 ∧ dec 2 [4, 0] * 10 ^ 2 = dec (pripisi 2 [4, 0]) [] ∧ pripisi 2 [4, 0] = 240 := by
  refine ⟨?_, by norm_num, by norm_num [dec, decDel], by norm_num [dec, decDel], rfl, (premik_vejice 2 [4, 0] []).1, rfl⟩
  simp only [kg, dag, g]
  constructor <;> intro hx <;> linarith

/-- Primer 2, korak 2: faktor 100 · 10 = 1000, 2,4 kg = x g natanko pri x = 2,4 · 1000 = 2400.
trditev: MAT-OS-6/merske-enote#primer-2-grami
besedilo: »Iz $\text{kg}$ v $\text{g}$ je faktor $100 \cdot 10 = 1000$: $2{,}4 \cdot 1000 = 2400$.« -/
theorem primer2_grami (x : ℝ) :
    100 * 10 = 1000 ∧ (2.4 * kg = x * g ↔ x = 2.4 * 1000) ∧ (2.4 : ℝ) * 1000 = 2400 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  simp only [kg, dag, g]
  constructor <;> intro hx <;> linarith

/-- Primer 2, odgovor: 2,4 kg = 240 dag = 2400 g.
trditev: MAT-OS-6/merske-enote#primer-2-odgovor
besedilo: »Odgovor: kitara ima maso $240\,\text{dag}$ oziroma $2400\,\text{g}$.« -/
theorem primer2_odgovor : 2.4 * kg = 240 * dag ∧ 2.4 * kg = 2400 * g := by norm_num

/-- Primer 3, formula: n pesmi dolžine tp (tp ≠ 0) zapolni koncert dolžine tk natanko tedaj, ko je n = tk : tp; količnik je
enak v vsaki skupni enoti e ≠ 0.
trditev: MAT-OS-6/merske-enote#primer-3-formula
besedilo: »Oba časa v isto enoto (sekunde), nato $n = t_{\text{koncert}} : t_{\text{pesem}}$.« -/
theorem primer3_formula {tp e : ℝ} (hp : tp ≠ 0) (he : e ≠ 0) (n tk : ℝ) :
    (n * (tp * e) = tk * e ↔ n = tk / tp) ∧ (tk * e) / (tp * e) = tk / tp := by
  refine ⟨?_, mul_div_mul_right tk tp he⟩
  rw [eq_div_iff hp, ← mul_assoc, mul_left_inj' he]

example := primer3_formula (tp := 210) (e := 1) (by norm_num) (by norm_num) 30 6300

/-- Primer 3, korak 1: 1 h 45 min = 60 + 45 = 105 min.
trditev: MAT-OS-6/merske-enote#primer-3-minute
besedilo: »Koncert v minutah: $1\,\text{h} = 60\,\text{min}$, zato $60 + 45 = 105$ minut.« -/
theorem primer3_minute (x : ℝ) :
    1 * ura = 60 * minuta ∧ 60 + 45 = 105 ∧ 1 * ura + 45 * minuta = 105 * minuta ∧
      (1 * ura + 45 * minuta = x * minuta ↔ x = 105) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  simp only [ura, minuta, s]
  constructor <;> intro hx <;> linarith

/-- Primer 3, korak 2: 105 · 60 = 6300 s.
trditev: MAT-OS-6/merske-enote#primer-3-koncert
besedilo: »Koncert v sekundah: minuta ima $60\,\text{s}$, zato $105 \cdot 60 = 6300$ sekund.« -/
theorem primer3_koncert (x : ℝ) :
    1 * minuta = 60 * s ∧ 105 * 60 = 6300 ∧ 1 * ura + 45 * minuta = 6300 * s ∧ (105 * minuta = x * s ↔ x = 6300) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  simp only [minuta, s]
  constructor <;> intro hx <;> linarith

/-- Primer 3, korak 3: 3 · 60 + 30 = 210 s.
trditev: MAT-OS-6/merske-enote#primer-3-pesem
besedilo: »Pesem v sekundah: $3 \cdot 60 + 30 = 210$ sekund.« -/
theorem primer3_pesem (x : ℝ) :
    3 * 60 + 30 = 210 ∧ 3 * minuta + 30 * s = 210 * s ∧ (3 * minuta + 30 * s = x * s ↔ x = 210) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  simp only [minuta, s]
  constructor <;> intro hx <;> linarith

/-- Primer 3, korak 4: 6300 : 210 = 30.
trditev: MAT-OS-6/merske-enote#primer-3-deljenje
besedilo: »Časa sta v isti enoti, zato ju delimo: $6300 : 210 = 30$.« -/
theorem primer3_deljenje :
    6300 / 210 = 30 ∧ 6300 % 210 = 0 ∧ (1 * ura + 45 * minuta) / (3 * minuta + 30 * s) = 30 := by norm_num

/-- Primer 3, korak 5: 30 · 3,5 = 105 minut.
trditev: MAT-OS-6/merske-enote#primer-3-preizkus
besedilo: »Preverimo: $30$ pesmi po $3{,}5$ minute je $30 \cdot 3{,}5 = 105$ minut. ✓« -/
theorem primer3_preizkus :
    (30 : ℝ) * 3.5 = 105 ∧ 3.5 * minuta = 3 * minuta + 30 * s ∧ 30 * (3.5 * minuta) = 105 * minuta := by norm_num

/-- Primer 3, odgovor: n pesmi gre v čas koncerta natanko tedaj, ko je n ≤ 30.
trditev: MAT-OS-6/merske-enote#primer-3-odgovor
besedilo: »Odgovor: bend lahko zaigra $30$ pesmi.« -/
theorem primer3_odgovor (n : ℕ) : (n : ℝ) * (3 * minuta + 30 * s) ≤ 1 * ura + 45 * minuta ↔ n ≤ 30 := by
  rw [← Nat.cast_le (α := ℝ)]
  simp only [ura, minuta, s, Nat.cast_ofNat]
  constructor <;> intro hx <;> linarith

/-- Primer 4, formula: V = 8 · 150 ml, 1 l = 1000 ml.
trditev: MAT-OS-6/merske-enote#primer-4-formula
besedilo: »$V = 8 \cdot 150\,\text{ml}$, nato $1\,\text{l} = 1000\,\text{ml}$.« -/
theorem primer4_formula : ∑ _i : Fin 8, 150 * ml = 8 * (150 * ml) ∧ 1 * l = 1000 * ml := by norm_num

/-- Primer 4, korak 1: 8 · 150 = 1200.
trditev: MAT-OS-6/merske-enote#primer-4-skupaj
besedilo: »Skupaj: $8 \cdot 150 = 1200$, torej $1200\,\text{ml}$.« -/
theorem primer4_skupaj : 8 * 150 = 1200 ∧ 8 * (150 * ml) = 1200 * ml := by norm_num

/-- Primer 4, rešitev: 1200 ml = x l natanko pri x = 1200 : 1000 = 1,2; 1,2 < 1200, ker je liter večji od mililitra; vejica
gre tri mesta levo (1200, → 1,200 = 1,2).
trditev: MAT-OS-6/merske-enote#primer-4-litri
besedilo: »$1200 : 1000 = 1{,}2$, torej porabiš $1{,}2\,\text{l}$ vode. Vejica se premakne za tri mesta levo. Število je manjše od $1200$, ker je liter večja enota od mililitra.« -/
theorem primer4_litri (x : ℝ) :
    (1200 * ml = x * l ↔ x = 1200 / 1000) ∧ (1200 : ℝ) / 1000 = 1.2 ∧ (1.2 : ℝ) < 1200 ∧ ml < l ∧
      pripisi 1 [2, 0, 0] = 1200 ∧ [2, 0, 0].length = 3 ∧ (1200 : ℝ) = dec (pripisi 1 [2, 0, 0]) [] ∧
      dec (pripisi 1 [2, 0, 0]) [] / 10 ^ 3 = dec 1 [2, 0, 0] ∧ dec 1 [2, 0, 0] = dec 1 [2] ∧ dec 1 [2] = 1.2 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, rfl, rfl, by norm_num [pripisi, dec, decDel],
    (premik_vejice 1 [2, 0, 0] []).2.1, by norm_num [dec, decDel], by norm_num [dec, decDel]⟩
  simp only [l, dl, cl, ml, cm]
  constructor <;> intro hx <;> linarith

/-! ## Pogoste napake -/

/-- Pogoste napake: 6500 m je 6,5 km (več kilometrov), 65 cm pa ne 6500 m; pravilno 65 cm = (65 : 100) m.
trditev: MAT-OS-6/merske-enote#napaka-smer
besedilo: »Struna bi bila dolga več kilometrov. Faktor je pravi, smer pa ne.« -/
theorem napaka_smer : 65 * cm ≠ 6500 * m ∧ 6500 * m = 6.5 * km ∧ (65 : ℝ) * 100 = 6500 ∧ 65 * cm = (65 / 100) * m := by
  norm_num

/-- Pogoste napake: med m in mm so tri stopnice po 10, faktor 1000 in ne 100.
trditev: MAT-OS-6/merske-enote#napaka-stopnice
besedilo: »Do milimetrov so tri stopnice po $10$, kar da $1000$.« -/
theorem napaka_stopnice : 1 * m = (10 * 10 * 10) * mm ∧ 10 * 10 * 10 = 1000 ∧ 1 * m ≠ 100 * mm := by norm_num

/-- Pogoste napake: kg → dag ima faktor 100, ker je 1 kg = 1000 g in 1 dag = 10 g; 2,4 kg = 240 dag, ne 24 dag.
trditev: MAT-OS-6/merske-enote#napaka-dekagram
besedilo: »Iz tabele pa razbereš, da je korak $\text{kg} \to \text{dag}$ s faktorjem $100$ ($1\,\text{kg} = 1000\,\text{g}$, en dekagram pa je $10\,\text{g}$), zato je $2{,}4\,\text{kg} = 240\,\text{dag}$.« -/
theorem napaka_dekagram :
    1 * kg = 100 * dag ∧ 1 * kg = 1000 * g ∧ 1 * dag = 10 * g ∧ 1000 / 10 = 100 ∧ 2.4 * kg = 240 * dag ∧
      2.4 * kg ≠ 24 * dag := by norm_num

/-- Pogoste napake: 1 h 30 min = 1,5 h (ne 1,30 h), 3 min 45 s = 3 · 60 + 45 = 225 s (ne 345 s).
trditev: MAT-OS-6/merske-enote#napaka-cas
besedilo: »Ura ima $60$ minut in minuta $60$ sekund, ne $100$. Pravilno: $1\,\text{h}\,30\,\text{min} = 1{,}5\,\text{h}$ in $3 \cdot 60 + 45 = 225$ sekund.« -/
theorem napaka_cas :
    1 * ura = 60 * minuta ∧ 1 * minuta = 60 * s ∧ 1 * ura + 30 * minuta = 1.5 * ura ∧
      1 * ura + 30 * minuta ≠ 1.30 * ura ∧ 3 * 60 + 45 = 225 ∧ 3 * minuta + 45 * s = 225 * s ∧
      3 * minuta + 45 * s ≠ 345 * s := by norm_num

/-- Pogoste napake: 2 m + 50 cm = 200 cm + 50 cm = 250 cm; 52 ni prav ne v metrih ne v centimetrih.
trditev: MAT-OS-6/merske-enote#napaka-sestevanje
besedilo: »Metrov in centimetrov ne moreš kar sešteti. Najprej obe količini v isto enoto: $200\,\text{cm} + 50\,\text{cm} = 250\,\text{cm}$.« -/
theorem napaka_sestevanje :
    2 * m + 50 * cm = 200 * cm + 50 * cm ∧ 200 * cm + 50 * cm = 250 * cm ∧ 2 * m + 50 * cm ≠ 52 * cm ∧
      2 * m + 50 * cm ≠ 52 * m := by norm_num

/-! ## Povzetek -/

/-- Povzetek, dolžina: 1 km = 1000 m, 1 m = 10 dm = 100 cm = 1000 mm.
trditev: MAT-OS-6/merske-enote#povzetek-dolzina
besedilo: »Dolžina: $1\,\text{km} = 1000\,\text{m}$, $1\,\text{m} = 10\,\text{dm} = 100\,\text{cm} = 1000\,\text{mm}$.« -/
theorem povzetek_dolzina :
    1 * km = 1000 * m ∧ 1 * m = 10 * dm ∧ 10 * dm = 100 * cm ∧ 100 * cm = 1000 * mm := by norm_num

/-- Povzetek, masa: 1 t = 1000 kg, 1 kg = 100 dag = 1000 g.
trditev: MAT-OS-6/merske-enote#povzetek-masa
besedilo: »Masa: $1\,\text{t} = 1000\,\text{kg}$, $1\,\text{kg} = 100\,\text{dag} = 1000\,\text{g}$.« -/
theorem povzetek_masa : 1 * t = 1000 * kg ∧ 1 * kg = 100 * dag ∧ 100 * dag = 1000 * g := by norm_num

/-- Povzetek, prostornina: 1 hl = 100 l, 1 l = 10 dl = 1000 ml, 1 l = 1 dm³ (zadnje tudi za
poljubno dolžino c centimetra, 1 ml = c³).
trditev: MAT-OS-6/merske-enote#povzetek-prostornina
besedilo: »Prostornina: $1\,\text{hl} = 100\,\text{l}$, $1\,\text{l} = 10\,\text{dl} = 1000\,\text{ml}$; $1\,\text{l} = 1\,\text{dm}^3$.« -/
theorem povzetek_prostornina :
    1 * hl = 100 * l ∧ 1 * l = 10 * dl ∧ 10 * dl = 1000 * ml ∧ 1 * l = 1 * dm ^ 3 ∧
      ∀ c : ℝ, 1000 * c ^ 3 = (10 * c) ^ 3 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun c => by ring⟩

/-- Povzetek, čas: 1 dan = 24 h, 1 h = 60 min, 1 min = 60 s, 1,5 h = 90 min.
trditev: MAT-OS-6/merske-enote#povzetek-cas
besedilo: »Čas: $1\,\text{dan} = 24\,\text{h}$, $1\,\text{h} = 60\,\text{min}$, $1\,\text{min} = 60\,\text{s}$. Tu vejica ne pomaga: $1{,}5\,\text{h} = 90\,\text{min}$.« -/
theorem povzetek_cas :
    1 * dan = 24 * ura ∧ 1 * ura = 60 * minuta ∧ 1 * minuta = 60 * s ∧ 1.5 * ura = 90 * minuta := by norm_num

/-! ## Drugače -/

/-- Z analogijo: takt celinke zapolnijo 4 četrtinke ali 8 osmink.
trditev: MAT-OS-6/merske-enote#note
besedilo: »Takt, ki traja eno celinko, lahko zapolniš s $4$ četrtinkami ali z $8$ osminkami. Krajše note pomenijo več not, takt pa je še vedno enako dolg.« -/
theorem note (x : ℕ) : ((x : ℝ) * (1 / 4) = 1 ↔ x = 4) ∧ ((x : ℝ) * (1 / 8) = 1 ↔ x = 8) := by
  rw [← Nat.cast_inj (R := ℝ) (m := x) (n := 4), ← Nat.cast_inj (R := ℝ) (m := x) (n := 8)]
  push_cast
  refine ⟨⟨fun hx => by linarith, fun hx => by linarith⟩, ⟨fun hx => by linarith, fun hx => by linarith⟩⟩

/-- Kuhinja: 1 kg = 1000 g, 0,5 kg = 500 g, pol od 1000 g.
trditev: MAT-OS-6/merske-enote#kuhinja
besedilo: »Ker je $1\,\text{kg} = 1000\,\text{g}$, je $0{,}5\,\text{kg} = 500\,\text{g}$, pol od tisoč gramov.« -/
theorem kuhinja : 1 * kg = 1000 * g ∧ 0.5 * kg = 500 * g ∧ 500 * g = 1000 * g / 2 := by norm_num

/-- Pijača: 1 l = 10 dl, 1,5 l = 15 dl, 15 dl − 2 dl = 13 dl.
trditev: MAT-OS-6/merske-enote#pijaca
besedilo: »V steklenici je $1{,}5\,\text{l}$ soka. Ker je $1\,\text{l} = 10\,\text{dl}$, je v njej $15\,\text{dl}$. Ko natočiš kozarec z $2\,\text{dl}$, ostane $13\,\text{dl}$.« -/
theorem pijaca : 1 * l = 10 * dl ∧ 1.5 * l = 15 * dl ∧ 1.5 * l - 2 * dl = 13 * dl := by norm_num

/-- Pot v šolo: 1 km = 1000 m, 1,2 km = 1200 m = 3 · 400 m.
trditev: MAT-OS-6/merske-enote#pot-v-solo
besedilo: »Do šole je $1{,}2\,\text{km}$. Ker je $1\,\text{km} = 1000\,\text{m}$, je to $1200\,\text{m}$, natanko trije krogi na atletski stezi s $400\,\text{m}$.« -/
theorem pot_v_solo : 1 * km = 1000 * m ∧ 1.2 * km = 1200 * m ∧ 1.2 * km = 3 * (400 * m) := by norm_num

/-- Tekma: 90 min = 60 min + 30 min = 1 h 30 min; ob 16:00 začeta se konča ob 17:30.
trditev: MAT-OS-6/merske-enote#tekma
besedilo: »Ker je $90\,\text{min} = 60\,\text{min} + 30\,\text{min} = 1\,\text{h}\,30\,\text{min}$, se tekma, ki se začne ob $16{:}00$, brez odmora konča ob $17{:}30$.« -/
theorem tekma :
    90 * minuta = 60 * minuta + 30 * minuta ∧ 60 * minuta + 30 * minuta = 1 * ura + 30 * minuta ∧
      16 * ura + 90 * minuta = 17 * ura + 30 * minuta := by norm_num

/-- Z analogijo: cena v centih je stokrat večje število, vrednost je ista (1 € = 100 centov, cent c).
trditev: MAT-OS-6/merske-enote#centi
besedilo: »Če ceno zapišeš v centih, je število stokrat večje, denarja pa ni nič več.« -/
theorem centi {evro c : ℝ} (hc : c ≠ 0) (he : evro = 100 * c) (x y : ℝ) : x * evro = y * c ↔ y = 100 * x := by
  rw [he, ← mul_assoc, mul_left_inj' hc]
  constructor <;> intro hx <;> linarith

example := centi (evro := 1) (c := 0.01) (by norm_num) (by norm_num) 2.5 250

/-! ## Preveri se -/

/-- Kviz 1: 1,5 m = 150 cm.
trditev: MAT-OS-6/merske-enote#kviz-kabel-pretvori
besedilo: »Števili lahko primerjaš le pri isti enoti. Pretvori: $1{,}5\,\text{m} = 150\,\text{cm}$.« -/
theorem kviz_kabel_pretvori : 1.5 * m = 150 * cm := by norm_num

/-- Kviz 1: 1,5 m = 1,5 · 100 cm = 150 cm.
trditev: MAT-OS-6/merske-enote#kviz-kabel
besedilo: »$1{,}5\,\text{m} = 1{,}5 \cdot 100\,\text{cm} = 150\,\text{cm}$. Pretvarjanje spremeni zapis, dolžina pa ostane ista.« -/
theorem kviz_kabel : 1.5 * m = 1.5 * 100 * cm ∧ 1.5 * 100 * cm = 150 * cm := by norm_num

/-- Kviz 2: B 3 · 60 + 10 = 190 s, A 200 s, C 3,5 · 60 = 210 s; vrstni red B, A, C.
trditev: MAT-OS-6/merske-enote#kviz-posnetki
besedilo: »B: $3 \cdot 60 + 10 = 190\,\text{s}$, A: $200\,\text{s}$, C: $3{,}5 \cdot 60 = 210\,\text{s}$. Torej B, A, C.« -/
theorem kviz_posnetki :
    3 * 60 + 10 = 190 ∧ 3 * minuta + 10 * s = 190 * s ∧ (3.5 : ℝ) * 60 = 210 ∧ 3.5 * minuta = 210 * s ∧
      3 * minuta + 10 * s < 200 * s ∧ 200 * s < 3.5 * minuta := by norm_num

/-- Kviz 3: 100 velja za centimetre, do milimetrov pa so tri stopnice po 10, torej 1000.
trditev: MAT-OS-6/merske-enote#kviz-centimetri
besedilo: »To velja za centimetre. Do milimetrov so tri stopnice po $10$, torej $1000$.« -/
theorem kviz_centimetri : 1 * m = 100 * cm ∧ 1 * m = (10 * 10 * 10) * mm ∧ 1 * m = 1000 * mm := by norm_num

/-- Kviz 3: 1 m = 1000 mm, število milimetrov je 1000-krat večje od števila metrov; 0,65 m = 650 mm.
trditev: MAT-OS-6/merske-enote#kviz-milimetri
besedilo: »$1\,\text{m} = 1000\,\text{mm}$, zato je število milimetrov $1000$-krat večje od števila metrov, na primer $0{,}65\,\text{m} = 650\,\text{mm}$.« -/
theorem kviz_milimetri (x y : ℝ) :
    1 * m = 1000 * mm ∧ (x * m = y * mm ↔ y = 1000 * x) ∧ 0.65 * m = 650 * mm := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  simp only [m, dm, mm, cm]
  constructor <;> intro hx <;> linarith

/-- Kviz 4: 1 dag = 10 g, med kg in dag pa je faktor 100 (32 dag je premalo).
trditev: MAT-OS-6/merske-enote#kviz-faktor-dag
besedilo: »Pomnožil si z $10$, ker je $1\,\text{dag} = 10\,\text{g}$. Med $\text{kg}$ in $\text{dag}$ pa je faktor $100$.« -/
theorem kviz_faktor_dag : 1 * dag = 10 * g ∧ 1 * kg = 100 * dag ∧ 3.2 * kg ≠ 32 * dag := by norm_num

/-- Kviz 4: 3200 je število gramov; dekagram je desetkrat večji od grama.
trditev: MAT-OS-6/merske-enote#kviz-grami
besedilo: »To je število gramov. Dekagram je desetkrat večji od grama, zato je dekagramov manj.« -/
theorem kviz_grami : 3.2 * kg = 3200 * g ∧ dag = 10 * g ∧ (320 : ℝ) < 3200 ∧ 3.2 * kg = 320 * dag := by norm_num

/-- Kviz 4: 1 kg = 100 dag, 3,2 · 100 = 320, 3,2 kg = x dag natanko pri x = 320.
trditev: MAT-OS-6/merske-enote#kviz-boben
besedilo: »$1\,\text{kg} = 100\,\text{dag}$, zato $3{,}2 \cdot 100 = 320$; boben ima maso $320\,\text{dag}$.« -/
theorem kviz_boben (x : ℝ) :
    1 * kg = 100 * dag ∧ (3.2 : ℝ) * 100 = 320 ∧ (3.2 * kg = x * dag ↔ x = 320) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  simp only [kg, dag, g]
  constructor <;> intro hx <;> linarith

/-- Kviz 5: 2700 s = x min natanko pri x = 2700 : 60 = 45.
trditev: MAT-OS-6/merske-enote#kviz-album
besedilo: »Iz $\text{s}$ v $\text{min}$ gremo navzgor, zato delimo s $60$: $2700 : 60 = 45$. Album traja $45$ minut.« -/
theorem kviz_album (x : ℝ) :
    (2700 * s = x * minuta ↔ x = 2700 / 60) ∧ (2700 : ℝ) / 60 = 45 ∧ 2700 * s = 45 * minuta := by
  refine ⟨?_, by norm_num, by norm_num⟩
  simp only [minuta, s]
  constructor <;> intro hx <;> linarith

end Evklid.Lekcije.MAT_OS_6.MerskeEnote
