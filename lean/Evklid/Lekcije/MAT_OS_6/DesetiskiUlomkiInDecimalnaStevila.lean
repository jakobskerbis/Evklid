/-
vir: content/lessons/MAT-OS-6/desetiski-ulomki-in-decimalna-stevila.md
sha256: 5b8115c7ce3bb847cfbe03750310f303c24107f84bf6e9ad9afb346af2a92a4d
Model: decimalno število s celim delom c in števkami za vejico d₁, d₂, … je `dec c [d₁, d₂, …]` = c + d₁/10 + d₂/100 + …
(racionalno število, sestavljeno iz mestne tabele), npr. 0,045 = `dec 0 [0, 4, 5]`; število decimalnih mest je dolžina
seznama, število brez vejice je `brezVejice c l`, imenovalec z n ničlami je 10ⁿ. Mešano število 2 8/100 je 2 + 8/100.
Enote (l, kg) so izpuščene.
Ni v Leanu: zgodbe (merilni vrč, recepti, Nika) kot besedilo; navodila postopkov; simulacija; lega na sliki številske
premice (dokazana sta vrstni red in sredina odseka); »blizu sredine«, »malo« (opis); vrstici simbolov z enotami;
ponujeni odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.DesetiskiUlomkiInDecimalnaStevila

/-- Vrednost decimalnega dela s števkami d₁, d₂, …: d₁/10 + d₂/100 + … -/
def dm : List ℕ → ℚ
  | [] => 0
  | d :: l => (d + dm l) / 10

/-- Decimalno število s celim delom c in števkami l za vejico. -/
def dec (c : ℕ) (l : List ℕ) : ℚ := c + dm l

/-- Število brez vejice: števke celega dela, nato števke za vejico. -/
def brezVejice (c : ℕ) (l : List ℕ) : ℕ := l.foldl (fun a d => 10 * a + d) c

/-- Decimalno število, pomnoženo z 10ⁿ (n decimalnih mest), je število brez vejice.
pomozno -/
theorem dec_krat (l : List ℕ) : ∀ c : ℕ, dec c l * 10 ^ l.length = brezVejice c l := by
  induction l with
  | nil => intro c; simp [dec, dm, brezVejice]
  | cons d l ih =>
    intro c
    have h := ih (10 * c + d)
    simp only [brezVejice, List.foldl_cons, List.length_cons, dec, dm] at h ⊢
    rw [← h]
    push_cast
    ring

/-- Decimalni del s števkami do 9 je med 0 in 1 (1 ni dosežen).
pomozno -/
theorem dm_meje (l : List ℕ) (h : ∀ d ∈ l, d ≤ 9) : 0 ≤ dm l ∧ dm l < 1 := by
  induction l with
  | nil => simp [dm]
  | cons d l ih =>
    obtain ⟨h0, h1⟩ := ih fun x hx => h x (List.mem_cons_of_mem _ hx)
    have hd : (d : ℚ) ≤ 9 := by exact_mod_cast h d List.mem_cons_self
    have hd0 : (0 : ℚ) ≤ d := Nat.cast_nonneg d
    simp only [dm]
    constructor <;> linarith

/-- Enak začetek p ohrani vrstni red preostanka.
pomozno -/
theorem dm_zacetek (p l m : List ℕ) (h : dm l < dm m) : dm (p ++ l) < dm (p ++ m) := by
  induction p with
  | nil => simpa using h
  | cons d p ih => simp only [List.cons_append, dm]; linarith

/-! ## Razlaga -/

/-- Pravilo (splošno): decimalno število z n števkami za vejico je desetiški ulomek s števcem »število brez vejice« in
imenovalcem 10ⁿ (n ničel).
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#nicle-in-mesta
besedilo: »Ničel v imenovalcu je natanko toliko, kolikor je števk za vejico.« -/
theorem nicle_in_mesta (c : ℕ) (l : List ℕ) : dec c l = (brezVejice c l : ℚ) / 10 ^ l.length := by
  rw [eq_div_iff (by positivity), dec_krat]

/-- Tabela, 1. vrstica.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#tabela-3-10
besedilo: »| $\dfrac{3}{10}$ | $0{,}3$ | 1 | 1 |« -/
theorem tabela_3_10 : (3 : ℚ) / 10 = dec 0 [3] ∧ 10 = 10 ^ 1 ∧ [3].length = 1 := by norm_num [dec, dm]

/-- Tabela, 2. vrstica.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#tabela-25-100
besedilo: »| $\dfrac{25}{100}$ | $0{,}25$ | 2 | 2 |« -/
theorem tabela_25_100 : (25 : ℚ) / 100 = dec 0 [2, 5] ∧ 100 = 10 ^ 2 ∧ [2, 5].length = 2 := by norm_num [dec, dm]

/-- Tabela, 3. vrstica.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#tabela-5-100
besedilo: »| $\dfrac{5}{100}$ | $0{,}05$ | 2 | 2 |« -/
theorem tabela_5_100 : (5 : ℚ) / 100 = dec 0 [0, 5] ∧ 100 = 10 ^ 2 ∧ [0, 5].length = 2 := by norm_num [dec, dm]

/-- Tabela, 4. vrstica.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#tabela-125-1000
besedilo: »| $\dfrac{125}{1000}$ | $0{,}125$ | 3 | 3 |« -/
theorem tabela_125_1000 : (125 : ℚ) / 1000 = dec 0 [1, 2, 5] ∧ 1000 = 10 ^ 3 ∧ [1, 2, 5].length = 3 := by
  norm_num [dec, dm]

/-- Mestna tabela: 2,375 = 2 + 3/10 + 7/100 + 5/1000.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#moka
besedilo: »Moke je torej $2 + \dfrac{3}{10} + \dfrac{7}{100} + \dfrac{5}{1000}$ kilograma.« -/
theorem moka : dec 2 [3, 7, 5] = 2 + 3 / 10 + 7 / 100 + 5 / 1000 ∧ dec 2 [3, 7, 5] = 2375 / 1000 := by
  norm_num [dec, dm]

/-- Premisli: 4/100 = 0,04; 0,4 = 4/10 je desetkrat več.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#stiri-stotinke
besedilo: »$0{,}04$. Imenovalec $100$ zahteva dve decimalni mesti. Štirica mora stati na mestu stotink, na mestu desetink pa ni ničesar, zato tja zapišemo $0$. Zapis $0{,}4$ bi pomenil $\dfrac{4}{10}$, kar je desetkrat več.« -/
theorem stiri_stotinke :
    (4 : ℚ) / 100 = dec 0 [0, 4] ∧ 100 = 10 ^ [0, 4].length ∧ dec 0 [4] = 4 / 10 ∧ dec 0 [4] = 10 * dec 0 [0, 4] := by
  norm_num [dec, dm]

/-- Nazaj v ulomek: splošno pravilo in 0,35 = 35/100, 1,5 = 15/10.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#nazaj-v-ulomek
besedilo: »Preštej decimalna mesta in zapiši imenovalec z enakim številom ničel. Števec je število brez vejice. Tako je $0{,}35 = \dfrac{35}{100}$ in $1{,}5 = \dfrac{15}{10}$.« -/
theorem nazaj_v_ulomek :
    (∀ (c : ℕ) (l : List ℕ), dec c l = (brezVejice c l : ℚ) / 10 ^ l.length) ∧
      brezVejice 0 [3, 5] = 35 ∧ dec 0 [3, 5] = 35 / 100 ∧ brezVejice 1 [5] = 15 ∧ dec 1 [5] = 15 / 10 :=
  ⟨nicle_in_mesta, by norm_num [brezVejice], by norm_num [dec, dm], by norm_num [brezVejice], by norm_num [dec, dm]⟩

/-- Mešano število: 1,5 = 1 + 5/10.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#mesano-1-5
besedilo: »Če ima število celi del, ga zapišeš tudi kot mešano število: $1{,}5 = 1\dfrac{5}{10}$, torej en liter in še pet desetink litra.« -/
theorem mesano_1_5 :
    dec 1 [5] = 1 + 5 / 10 ∧ ∀ (c : ℕ) (l : List ℕ), dec c l = c + (brezVejice 0 l : ℚ) / 10 ^ l.length := by
  refine ⟨by norm_num [dec, dm], fun c l => ?_⟩
  rw [← nicle_in_mesta]
  simp [dec]

/-- Ničle na koncu decimalnega dela vrednosti ne spremenijo (splošno: poljubno število k ničel).
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#nicle-na-koncu
besedilo: »Ničle na koncu decimalnega dela vrednosti ne spremenijo.« -/
theorem nicle_na_koncu (c : ℕ) (l : List ℕ) (k : ℕ) : dec c (l ++ List.replicate k 0) = dec c l := by
  have h0 : dm (List.replicate k 0) = 0 := by
    induction k with
    | zero => simp [dm]
    | succ k ih => simp [List.replicate_succ, dm, ih]
  have h : dm (l ++ List.replicate k 0) = dm l := by
    induction l with
    | nil => simpa [dm] using h0
    | cons d l ih => simp only [List.cons_append, dm, ih]
  rw [dec, dec, h]

/-- Ničla takoj za vejico: 0,05 je desetkrat manj kot 0,5; splošno 0,0d₁d₂… je desetina števila 0,d₁d₂….
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#nicla-za-vejico
besedilo: »Ničla takoj za vejico pa jo spremeni: $0{,}05$ je desetkrat manj kot $0{,}5$.« -/
theorem nicla_za_vejico :
    dec 0 [5] = 10 * dec 0 [0, 5] ∧ dec 0 [0, 5] ≠ dec 0 [5] ∧ ∀ l : List ℕ, dec 0 (0 :: l) = dec 0 l / 10 := by
  refine ⟨by norm_num [dec, dm], by norm_num [dec, dm], fun l => ?_⟩
  simp [dec, dm]

/-- Urejanje, 1. korak: manjši celi del pomeni manjše število (števke do 9).
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primerjaj-cele
besedilo: »Primerjaj cela dela.« -/
theorem primerjaj_cele (c c' : ℕ) (l l' : List ℕ) (h : ∀ d ∈ l, d ≤ 9) (h' : ∀ d ∈ l', d ≤ 9) (hc : c < c') :
    dec c l < dec c' l' := by
  have h1 := (dm_meje l h).2
  have h2 := (dm_meje l' h').1
  have h3 : (c : ℚ) + 1 ≤ c' := by exact_mod_cast hc
  simp only [dec]
  linarith

example := primerjaj_cele 1 2 [9, 9] [0, 1] (by decide) (by decide) (by decide)

/-- Urejanje, 2. korak: pri enakem celem delu in enakih prvih mestih p odloči prvo različno mesto d < d' (ne glede na
števke l, l' za njim; števke so do 9).
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primerjaj-po-mestih
besedilo: »Če sta enaka, primerjaj desetinke, nato stotinke, nato tisočinke.« -/
theorem primerjaj_po_mestih (c : ℕ) (p : List ℕ) (d d' : ℕ) (l l' : List ℕ) (h : ∀ x ∈ l, x ≤ 9)
    (h' : ∀ x ∈ l', x ≤ 9) (hd : d < d') : dec c (p ++ d :: l) < dec c (p ++ d' :: l') := by
  have h1 := (dm_meje l h).2
  have h2 := (dm_meje l' h').1
  have h3 : (d : ℚ) + 1 ≤ d' := by exact_mod_cast hd
  have h4 : dm (d :: l) < dm (d' :: l') := by
    simp only [dm]
    linarith
  have h5 := dm_zacetek p _ _ h4
  simp only [dec]
  linarith

example := primerjaj_po_mestih 0 [2] 0 5 [0] [0] (by decide) (by decide) (by decide)

/-- Številska premica: 0,25 je razpolovišče med 0,2 in 0,3, zato 0,25 < 0,3, čeprav ima več števk.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#premica-0-25
besedilo: »Število $0{,}25$ leži na sredini med $0{,}2$ in $0{,}3$. Zato je $0{,}25 < 0{,}3$, čeprav ima $0{,}25$ več števk.« -/
theorem premica_0_25 :
    dec 0 [2, 5] = (dec 0 [2] + dec 0 [3]) / 2 ∧ dec 0 [2, 5] < dec 0 [3] ∧ [3].length < [2, 5].length := by
  norm_num [dec, dm]

/-- Premisli (sir): 0,8 = 0,80 > 0,75, odločijo desetinke 8 > 7.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#sir
besedilo: »Dopišemo ničlo: $0{,}80$ in $0{,}75$. Odločijo že desetinke, $8 > 7$. Število števk ne pove ničesar.« -/
theorem sir :
    dec 0 [8] = dec 0 [8, 0] ∧ 8 > 7 ∧ dec 0 [8, 0] > dec 0 [7, 5] ∧ dec 0 [8] > dec 0 [7, 5] ∧
      [8].length < [7, 5].length ∧ (dec 0 [7] < dec 0 [7, 5] ∧ [7].length < [7, 5].length) := by
  norm_num [dec, dm]

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: 7/10 = 0,7.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-1-mleko
besedilo: »Imenovalec $10$ ima eno ničlo, zato ima število eno decimalno mesto: $\dfrac{7}{10} = 0{,}7$.« -/
theorem primer1_mleko : 10 = 10 ^ 1 ∧ [7].length = 1 ∧ (7 : ℚ) / 10 = dec 0 [7] := by norm_num [dec, dm]

/-- Primer 1, korak 2: 45/1000 = 0,045; števec 45 ima dve števki, zato spredaj ena ničla.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-1-sladkor
besedilo: »Imenovalec $1000$ ima tri ničle, zato potrebujemo tri decimalna mesta. Števec $45$ ima le dve števki, zato pred njim dopišemo eno ničlo: $\dfrac{45}{1000} = 0{,}045$.« -/
theorem primer1_sladkor :
    1000 = 10 ^ 3 ∧ [0, 4, 5].length = 3 ∧ (Nat.digits 10 45).length = 2 ∧ 2 + 1 = 3 ∧
      (45 : ℚ) / 1000 = dec 0 [0, 4, 5] := by
  norm_num [dec, dm]

/-- Primer 1, korak 3: 0 desetink, 4 stotinke in 5 tisočink je 45 tisočink.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-1-preizkus
besedilo: »$0{,}045$ ima $0$ desetink, $4$ stotinke in $5$ tisočink, skupaj $45$ tisočink.« -/
theorem primer1_preizkus :
    dec 0 [0, 4, 5] = 0 / 10 + 4 / 100 + 5 / 1000 ∧ (0 : ℚ) / 10 + 4 / 100 + 5 / 1000 = 45 / 1000 := by
  norm_num [dec, dm]

/-- Primer 2, korak 1: 0,35 = 35/100.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-2-sir
besedilo: »$0{,}35$ ima dve decimalni mesti, zato je imenovalec $100$. Števec je $35$, ničla pred vejico ne šteje: $0{,}35 = \dfrac{35}{100}$.« -/
theorem primer2_sir :
    [3, 5].length = 2 ∧ 10 ^ 2 = 100 ∧ brezVejice 0 [3, 5] = 35 ∧ dec 0 [3, 5] = 35 / 100 := by
  norm_num [dec, dm, brezVejice]

/-- Primer 2, korak 2: 2,08 = 208/100.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-2-juha
besedilo: »Tudi $2{,}08$ ima dve decimalni mesti, zato je imenovalec $100$. Števec je $208$: $2{,}08 = \dfrac{208}{100}$.« -/
theorem primer2_juha :
    [0, 8].length = 2 ∧ 10 ^ 2 = 100 ∧ brezVejice 2 [0, 8] = 208 ∧ dec 2 [0, 8] = 208 / 100 := by
  norm_num [dec, dm, brezVejice]

/-- Primer 2, korak 3: 2,08 = 2 + 8/100 (0 desetink, 8 stotink).
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-2-mesano
besedilo: »Celi del je $2$, za vejico pa je $8$ stotink: $2{,}08 = 2\dfrac{8}{100}$. Ničla za vejico pove, da desetink ni.« -/
theorem primer2_mesano : dec 2 [0, 8] = 2 + 8 / 100 ∧ dec 2 [0, 8] = 2 + 0 / 10 + 8 / 100 := by norm_num [dec, dm]

/-- Primer 3, korak 1: dopisane ničle ne spremenijo mas.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-3-nicle
besedilo: »Največ decimalnih mest (tri) ima $0{,}125$, zato vsem dopišemo ničle do treh mest: $0{,}300$; $0{,}125$; $0{,}200$; $0{,}250$. Potrebna masa je $0{,}240$.« -/
theorem primer3_nicle :
    dec 0 [3] = dec 0 [3, 0, 0] ∧ [1, 2, 5].length = 3 ∧ dec 0 [2] = dec 0 [2, 0, 0] ∧
      dec 0 [2, 5] = dec 0 [2, 5, 0] ∧ dec 0 [2, 4] = dec 0 [2, 4, 0] := by
  norm_num [dec, dm]

/-- Primer 3, korak 3: 0,200 < 0,250, ker je 0 < 5.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-3-stotinke
besedilo: »Med $0{,}200$ in $0{,}250$ odločijo stotinke. Ker je $0 < 5$, je lažji« -/
theorem primer3_stotinke : 0 < 5 ∧ dec 0 [2, 0, 0] < dec 0 [2, 5, 0] ∧ dec 0 [2] < dec 0 [2, 5] := by
  norm_num [dec, dm]

/-- Primer 3, korak 4: vrstni red.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-3-vrstni-red
besedilo: »Vrstni red: $0{,}125 < 0{,}2 < 0{,}25 < 0{,}3$.« -/
theorem primer3_vrstni_red :
    dec 0 [1, 2, 5] < dec 0 [2] ∧ dec 0 [2] < dec 0 [2, 5] ∧ dec 0 [2, 5] < dec 0 [3] := by norm_num [dec, dm]

/-- Primer 3, korak 5: 0,3 in 0,25 zadoščata (≥ 0,24), 0,2 in 0,125 ne.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-3-zadosca
besedilo: »Kos $0{,}300$ ima več desetink, zadošča. Kos $0{,}250$ ima enako desetink, a več stotink ($5 > 4$), zadošča. Kos $0{,}200$ ima manj stotink ($0 < 4$), kos $0{,}125$ pa manj desetink, zato ne zadoščata.« -/
theorem primer3_zadosca :
    (3 > 2 ∧ dec 0 [2, 4, 0] ≤ dec 0 [3, 0, 0]) ∧ (5 > 4 ∧ dec 0 [2, 4, 0] ≤ dec 0 [2, 5, 0]) ∧
      (0 < 4 ∧ ¬ dec 0 [2, 4, 0] ≤ dec 0 [2, 0, 0]) ∧ (1 < 2 ∧ ¬ dec 0 [2, 4, 0] ≤ dec 0 [1, 2, 5]) := by
  norm_num [dec, dm]

/-- Primer 4, korak 1: 6/100 = 0,06.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-4-ulomek
besedilo: »Imenovalec $100$ ima dve ničli: $\dfrac{6}{100} = 0{,}06$.« -/
theorem primer4_ulomek : 100 = 10 ^ 2 ∧ [0, 6].length = 2 ∧ (6 : ℚ) / 100 = dec 0 [0, 6] := by norm_num [dec, dm]

/-- Primer 4, korak 2: 0,1 = 0,10.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-4-nicla
besedilo: »Številu $0{,}1$ dopišemo ničlo, da imata obe števili dve decimalni mesti: $0{,}10$.« -/
theorem primer4_nicla : dec 0 [1] = dec 0 [1, 0] ∧ [1, 0].length = 2 ∧ [0, 6].length = 2 := by norm_num [dec, dm]

/-- Primer 4, odgovor: 0,06 < 0,1; manjka 4/100 = 0,04.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#primer-4-odgovor
besedilo: »Večje je $0{,}10$: odločijo desetinke, $1 > 0$. Velja $0{,}06 < 0{,}1$, zato kisa ni dovolj. Manjkajo še $4$ stotinke litra« -/
theorem primer4_odgovor :
    1 > 0 ∧ dec 0 [0, 6] < dec 0 [1, 0] ∧ dec 0 [0, 6] < dec 0 [1] ∧ ¬ dec 0 [1] ≤ 6 / 100 ∧
      dec 0 [1] - dec 0 [0, 6] = 4 / 100 ∧ (4 : ℚ) / 100 = dec 0 [0, 4] := by
  norm_num [dec, dm]

/-! ## Pogoste napake -/

/-- Napaka 1: 125 > 3, a 0,125 < 0,3 (1 desetinka proti 3).
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#napaka-vec-stevk
besedilo: »Števke za vejico pa niso celo število, vsaka ima svoje mesto. $0{,}3$ ima $3$ desetinke, $0{,}125$ le $1$. Popravek: dopiši ničle ($0{,}300$ in $0{,}125$) in primerjaj od leve proti desni.« -/
theorem napaka_vec_stevk :
    125 > 3 ∧ ¬ dec 0 [1, 2, 5] > dec 0 [3] ∧ dec 0 [3] = dec 0 [3, 0, 0] ∧ 1 < 3 ∧
      dec 0 [1, 2, 5] < dec 0 [3, 0, 0] := by norm_num [dec, dm]

/-- Napaka 2: 45/1000 = 0,045, ne 0,45 = 45/100.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#napaka-mesta
besedilo: »A $0{,}45$ je $\dfrac{45}{100}$. Število decimalnih mest določi imenovalec: tri ničle, tri mesta, $0{,}045$.« -/
theorem napaka_mesta :
    dec 0 [4, 5] = 45 / 100 ∧ (45 : ℚ) / 1000 ≠ dec 0 [4, 5] ∧ 1000 = 10 ^ [0, 4, 5].length ∧
      (45 : ℚ) / 1000 = dec 0 [0, 4, 5] := by norm_num [dec, dm]

/-- Napaka 3: 5/100 = 0,05; 0,5 je pet desetink, desetkrat preveč.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#napaka-nicla
besedilo: »To je pet desetink, desetkrat preveč. Petica mora stati na mestu stotink: $0{,}05$.« -/
theorem napaka_nicla :
    dec 0 [5] = 5 / 10 ∧ dec 0 [5] = 10 * (5 / 100) ∧ (5 : ℚ) / 100 = dec 0 [0, 5] := by norm_num [dec, dm]

/-- Napaka 4: 2,35 = 235/100, ne 235/1000.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#napaka-imenovalec
besedilo: »Imenovalec določijo le mesta za vejico; dve mesti dasta $\dfrac{235}{100}$.« -/
theorem napaka_imenovalec :
    [3, 5].length = 2 ∧ brezVejice 2 [3, 5] = 235 ∧ dec 2 [3, 5] = 235 / 100 ∧ dec 2 [3, 5] ≠ 235 / 1000 := by
  norm_num [dec, dm, brezVejice]

/-- Napaka 5: 0,50 = 0,5: 5 desetink = 50 stotink.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#napaka-nicla-na-koncu
besedilo: »Toda pet desetink je toliko kot petdeset stotink; ničla na koncu vrednosti ne spremeni.« -/
theorem napaka_nicla_na_koncu :
    (5 : ℚ) / 10 = 50 / 100 ∧ dec 0 [5, 0] = dec 0 [5] ∧ ∀ (c : ℕ) (l : List ℕ), dec c (l ++ [0]) = dec c l :=
  ⟨by norm_num, by norm_num [dec, dm], fun c l => nicle_na_koncu c l 1⟩

/-! ## Povzetek -/

/-- Povzetek 1 (obratna smer pravila): vsak desetiški ulomek a/10ⁿ se da zapisati z vejico, z natanko n decimalkami (števke do
9); števec a je število brez vejice.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#povzetek-zapis
besedilo: »Desetiški ulomek ima imenovalec $10$, $100$, $1000$ …; decimalno število je njegov zapis z vejico.« -/
theorem ulomek_v_dec (a n : ℕ) :
    ∃ (c : ℕ) (l : List ℕ), l.length = n ∧ (∀ d ∈ l, d ≤ 9) ∧ (a : ℚ) / 10 ^ n = dec c l ∧ brezVejice c l = a := by
  have key : ∀ n b : ℕ, b < 10 ^ n → ∃ l : List ℕ, l.length = n ∧ (∀ d ∈ l, d ≤ 9) ∧ (b : ℚ) / 10 ^ n = dm l := by
    intro n
    induction n with
    | zero => intro b hb; exact ⟨[], rfl, by simp, by simp at hb; simp [hb, dm]⟩
    | succ n ih =>
      intro b hb
      obtain ⟨l, h1, h2, h3⟩ := ih (b % 10 ^ n) (Nat.mod_lt _ (by positivity))
      refine ⟨b / 10 ^ n :: l, by simp [h1], ?_, ?_⟩
      · intro d hd
        rcases List.mem_cons.mp hd with rfl | hd
        · have : b / 10 ^ n < 10 := Nat.div_lt_of_lt_mul (by rw [pow_succ] at hb; exact hb)
          omega
        · exact h2 d hd
      · have h := Nat.div_add_mod b (10 ^ n)
        have h' : (b : ℚ) = 10 ^ n * ((b / 10 ^ n : ℕ) : ℚ) + ((b % 10 ^ n : ℕ) : ℚ) := by exact_mod_cast h.symm
        rw [dm, ← h3]
        have hp : (10 : ℚ) ^ n ≠ 0 := by positivity
        rw [pow_succ, div_eq_div_iff (by positivity) (by norm_num), h']
        field_simp
  obtain ⟨l, h1, h2, h3⟩ := key n (a % 10 ^ n) (Nat.mod_lt _ (by positivity))
  have hp : (10 : ℚ) ^ n ≠ 0 := by positivity
  have h4 : (a : ℚ) / 10 ^ n = dec (a / 10 ^ n) l := by
    have h := Nat.div_add_mod a (10 ^ n)
    have h' : (a : ℚ) = 10 ^ n * ((a / 10 ^ n : ℕ) : ℚ) + ((a % 10 ^ n : ℕ) : ℚ) := by exact_mod_cast h.symm
    rw [dec, ← h3]
    nth_rewrite 1 [h']
    field_simp
  refine ⟨a / 10 ^ n, l, h1, h2, h4, ?_⟩
  have h5 := dec_krat l (a / 10 ^ n)
  rw [← h4, h1, div_mul_cancel₀ _ hp] at h5
  exact_mod_cast h5.symm

/-- Povzetek 3: število ničel = število decimalnih mest, v obe smeri (zapis z n decimalkami je ulomek z imenovalcem 10ⁿ, ulomek
a/10ⁿ ima zapis z natanko n decimalkami); 45/1000 = 0,045.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#povzetek-nicle
besedilo: »Število ničel v imenovalcu je enako številu decimalnih mest: $\dfrac{45}{1000} = 0{,}045$.« -/
theorem povzetek_nicle :
    (∀ (c : ℕ) (l : List ℕ), dec c l = (brezVejice c l : ℚ) / 10 ^ l.length) ∧
      (∀ a n : ℕ, ∃ (c : ℕ) (l : List ℕ), l.length = n ∧ (∀ d ∈ l, d ≤ 9) ∧ (a : ℚ) / 10 ^ n = dec c l ∧
        brezVejice c l = a) ∧
      (45 : ℚ) / 1000 = dec 0 [0, 4, 5] ∧ 1000 = 10 ^ [0, 4, 5].length :=
  ⟨nicle_in_mesta, ulomek_v_dec, by norm_num [dec, dm], by norm_num⟩

/-- Povzetek 4: 2,08 = 208/100 = 2 + 8/100.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#povzetek-nazaj
besedilo: »Nazaj: števec je število brez vejice, imenovalec ima toliko ničel, kolikor je decimalnih mest: $2{,}08 = \dfrac{208}{100} = 2\dfrac{8}{100}$.« -/
theorem povzetek_nazaj :
    (∀ (c : ℕ) (l : List ℕ), dec c l = (brezVejice c l : ℚ) / 10 ^ l.length) ∧ dec 2 [0, 8] = 208 / 100 ∧
      (208 : ℚ) / 100 = 2 + 8 / 100 :=
  ⟨nicle_in_mesta, by norm_num [dec, dm], by norm_num⟩

/-- Povzetek 5: poljubno mnogo ničel na koncu vrednosti ne spremeni; ena ali več ničel takoj za vejico jo spremeni, če
decimalni del ni 0.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#povzetek-nicle-mesto
besedilo: »Ničle na koncu decimalnega dela vrednosti ne spremenijo, ničle takoj za vejico pa jo spremenijo.« -/
theorem povzetek_nicle_mesto (c : ℕ) (l : List ℕ) (h : dm l ≠ 0) :
    (∀ k, dec c (l ++ List.replicate k 0) = dec c l) ∧
      ∀ k, 0 < k → dec c (List.replicate k 0 ++ l) ≠ dec c l := by
  have h1 : ∀ k, dm (List.replicate k 0 ++ l) = dm l / 10 ^ k := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => simp only [List.replicate_succ, List.cons_append, dm, ih, pow_succ]; push_cast; field_simp; ring
  refine ⟨nicle_na_koncu c l, fun k hk e => ?_⟩
  simp only [dec, h1, add_right_inj] at e
  have h2 : (1 : ℚ) < 10 ^ k := one_lt_pow₀ (by norm_num) hk.ne'
  rw [div_eq_iff (by positivity)] at e
  have h3 : dm l * (10 ^ k - 1) = 0 := by linarith
  rcases mul_eq_zero.mp h3 with h4 | h4
  · exact h h4
  · linarith

example := (povzetek_nicle_mesto 0 [5] (by norm_num [dm])).2 2 (by norm_num)

/-- Povzetek 6: več števk ne pomeni večjega števila (0,125 ima več števk kot 0,3, a je manjše).
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#povzetek-vec-stevk
besedilo: »Več števk ne pomeni večjega števila.« -/
theorem povzetek_vec_stevk : [3].length < [1, 2, 5].length ∧ dec 0 [1, 2, 5] < dec 0 [3] := by norm_num [dec, dm]

/-! ## Drugače -/

/-- Recept A: 27/1000 = 0,027.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#recept-a
besedilo: »Spredaj zapiši še $0$ in vejico: $0{,}027$.« -/
theorem recept_a : (27 : ℚ) / 1000 = dec 0 [0, 2, 7] ∧ 1000 = 10 ^ [0, 2, 7].length := by norm_num [dec, dm]

/-- Recept B: 3,08 = 308/100 = 3 + 8/100.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#recept-b
besedilo: »Ulomek: $\dfrac{308}{100}$, kot mešano število $3\dfrac{8}{100}$.« -/
theorem recept_b : dec 3 [0, 8] = 308 / 100 ∧ dec 3 [0, 8] = 3 + 8 / 100 ∧ brezVejice 3 [0, 8] = 308 := by
  norm_num [dec, dm, brezVejice]

/-- Recept C: 0,6 > 0,58; pri 6 > 5 desetink stotinke ne odločajo (za poljubne nadaljnje števke do 9).
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#recept-c
besedilo: »Desetinke se razlikujejo, $6 > 5$, zato je $0{,}6 > 0{,}58$. Stotink sploh ni treba gledati.« -/
theorem recept_c : 6 > 5 ∧ dec 0 [6] > dec 0 [5, 8] ∧ ∀ s t : Fin 10, dec 0 [6, s] > dec 0 [5, t] :=
  ⟨by norm_num, by norm_num [dec, dm], fun s t =>
    primerjaj_po_mestih 0 [] 5 6 [t] [s] (by simp; omega) (by simp; omega) (by norm_num)⟩

/-- Zgodba: deset desetink je celota, tri desetinke so 0,3.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#zgodba-moka
besedilo: »Deset desetink je cel kilogram, tri desetinke so $0{,}3$.« -/
theorem zgodba_moka : 10 * ((1 : ℚ) / 10) = 1 ∧ 3 * ((1 : ℚ) / 10) = dec 0 [3] := by norm_num [dec, dm]

/-- Zgodba: 15/100 = 0,15 (dve ničli, dve mesti); 0,015 je 15 tisočink.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#zgodba-sladkor
besedilo: »Sto ima dve ničli, zato sta za vejico dve mesti: $0{,}15$. Ti si natehtala tisočinke, potrebuješ pa stotinke.« -/
theorem zgodba_sladkor :
    100 = 10 ^ 2 ∧ [1, 5].length = 2 ∧ (15 : ℚ) / 100 = dec 0 [1, 5] ∧ dec 0 [0, 1, 5] = 15 / 1000 := by
  norm_num [dec, dm]

/-! ## Preveri se -/

/-- Kviz 1: 4 stolpci po 10 stotink in 7 stotink = 47/100 = 0,47.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-1
besedilo: »$4$ stolpci so $40$ stotink, skupaj s $7$ kvadratki je pobarvanih $47$ stotink: $\dfrac{47}{100} = 0{,}47$.« -/
theorem kviz1 : 4 * 10 = 40 ∧ 40 + 7 = 47 ∧ (4 : ℚ) / 10 + 7 / 100 = 47 / 100 ∧ (47 : ℚ) / 100 = dec 0 [4, 7] := by
  norm_num [dec, dm]

/-- Kviz 1 (povratna informacija): stolpec je 0,1, pobarvani del je manjši od 1.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-1-stolpec
besedilo: »Cela mreža je $1$, en stolpec je le $0{,}1$, zato je pobarvani del manjši od $1$.« -/
theorem kviz1_stolpec : (10 : ℚ) / 100 = dec 0 [1] ∧ dec 0 [4, 7] < 1 := by norm_num [dec, dm]

/-- Kviz 2: 0,48 = 0,480 je med 0,4 in 0,5.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-2
besedilo: »$0{,}48 = 0{,}480$ ima $4$ desetinke in $8$ stotink, torej leži med $0{,}4$ in $0{,}5$« -/
theorem kviz2 :
    dec 0 [4, 8] = dec 0 [4, 8, 0] ∧ dec 0 [4, 8] = 4 / 10 + 8 / 100 ∧ dec 0 [4] < dec 0 [4, 8] ∧
      dec 0 [4, 8] < dec 0 [5] := by norm_num [dec, dm]

/-- Kviz 2 (povratna informacija): 48 stotink je manj kot polovica celote.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-2-stotinke
besedilo: »$48$ ni celo število, ampak $48$ stotink, kar je manj kot polovica celote.« -/
theorem kviz2_stotinke : dec 0 [4, 8] = 48 / 100 ∧ (48 : ℚ) / 100 < 1 / 2 := by norm_num [dec, dm]

/-- Kviz 3: desetinka je deset stotink, 5 desetink je 50 stotink.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-3
besedilo: »Desetinka je deset stotink, zato je $5$ desetink $50$ stotink.« -/
theorem kviz3 : (1 : ℚ) / 10 = 10 * (1 / 100) ∧ (5 : ℚ) / 10 = 50 / 100 ∧ dec 0 [5] = dec 0 [5, 0] := by
  norm_num [dec, dm]

/-- Kviz 4 (povratna informacija): 8/10 = 0,8; v 0,08 je osmica na mestu stotink.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-4-desetinke
besedilo: »$\dfrac{8}{10} = 0{,}8$ ima le eno decimalno mesto. Pri $0{,}08$ stoji osmica na mestu stotink.« -/
theorem kviz4_desetinke :
    (8 : ℚ) / 10 = dec 0 [8] ∧ [8].length = 1 ∧ dec 0 [0, 8] = 0 / 10 + 8 / 100 ∧ dec 0 [0, 8] ≠ 8 / 10 := by
  norm_num [dec, dm]

/-- Kviz 4 (povratna informacija): 8/1000 = 0,008.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-4-tisocinke
besedilo: »Tri ničle pomenijo tri decimalna mesta: $\dfrac{8}{1000} = 0{,}008$.« -/
theorem kviz4_tisocinke : 1000 = 10 ^ 3 ∧ [0, 0, 8].length = 3 ∧ (8 : ℚ) / 1000 = dec 0 [0, 0, 8] := by
  norm_num [dec, dm]

/-- Kviz 4 (povratna informacija): 80/100 = 0,80 = 0,8.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-4-osemdeset
besedilo: »$\dfrac{80}{100} = 0{,}80 = 0{,}8$. Ničlo si postavil na napačno stran osmice.« -/
theorem kviz4_osemdeset :
    (80 : ℚ) / 100 = dec 0 [8, 0] ∧ dec 0 [8, 0] = dec 0 [8] ∧ dec 0 [8, 0] ≠ dec 0 [0, 8] := by norm_num [dec, dm]

/-- Kviz 4: 0,08 = 8/100.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-4
besedilo: »$0{,}08$ ima dve decimalni mesti, zato je imenovalec $100$; števec je število brez vejice, $8$.« -/
theorem kviz4 : [0, 8].length = 2 ∧ 10 ^ 2 = 100 ∧ brezVejice 0 [0, 8] = 8 ∧ dec 0 [0, 8] = 8 / 100 := by
  norm_num [dec, dm, brezVejice]

/-- Kviz 5 (povratna informacija): 0,6 = 0,60.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-5-nicla
besedilo: »Lahko: dopišeš ničlo do enakega števila mest, $0{,}6 = 0{,}60$.« -/
theorem kviz5_nicla : dec 0 [6] = dec 0 [6, 0] ∧ [6, 0].length = [5, 5].length := by norm_num [dec, dm]

/-- Kviz 5: 0,55 < 0,60, ker 5 < 6 desetink; moke je premalo.
trditev: MAT-OS-6/desetiski-ulomki-in-decimalna-stevila#kviz-5
besedilo: »Z ničlo: $0{,}60$ in $0{,}55$. Odločijo desetinke, $5 < 6$, zato je moke premalo.« -/
theorem kviz5 : 5 < 6 ∧ dec 0 [5, 5] < dec 0 [6, 0] ∧ ¬ dec 0 [6] ≤ dec 0 [5, 5] := by norm_num [dec, dm]

end Evklid.Lekcije.MAT_OS_6.DesetiskiUlomkiInDecimalnaStevila
