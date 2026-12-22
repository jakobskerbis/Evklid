/-
vir: content/lessons/MAT-OS-6/prikazi-podatkov.md
sha256: 1a35783a0b2492820fa14a9885a385de8e23f4ebcce456aaebb158af5d216381
Model: opazovani podatki so seznam, število dni ene kategorije je `List.count`. Stolpčni prikaz z merilom m in osjo, ki se
začne pri c, nariše vrednost v kot stolpec višine (v − c) / m (`stolpec c m v`); običajni prikaz ima c = 0 (`visina v m`).
Povezava vrhov med zaporednima točkama je daljica z naklonom `slope`. Meritve po dnevih, mesecih in vrstah so funkcije
`Fin n → ℤ` oziroma `Fin n → ℕ` v vrstnem redu iz lekcije. Enote (dnevi, ptice, °C, mm, cm, kvadratki) so izpuščene.
Ni v Leanu: risbe in simulacija kot program, navodila za risanje in branje (naslov, oznake osi, enota, peterčki), opis
črtičnega prikaza, »povezava ima smisel le pri kategorijah po času« (dogovor o pomenu prikaza), zgodbe (napoved, vodostaj),
»skoraj enaka« kot občutek (dokazana je razlika 2), vprašanja in ponujeni odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.PrikaziPodatkov

open Finset

/-- Vreme enega dne: sončno, oblačno, deževno. -/
inductive Vreme | S | O | D deriving DecidableEq

instance : Fintype Vreme := ⟨{.S, .O, .D}, fun x => by cases x <;> decide⟩

open Vreme in
/-- Vremenarjev zapis dvajsetih dni iz uganke. -/
def zapis : List Vreme := [S, D, S, O, S, S, D, O, S, D, O, S, S, O, D, S, O, D, S, O]

/-- Višina stolpca za vrednost v pri merilu m, če se navpična os začne pri c. -/
def stolpec (c m v : ℚ) : ℚ := (v - c) / m

/-- Višina stolpca v kvadratkih: vrednost, deljena z merilom (os od 0). -/
def visina (v m : ℚ) : ℚ := v / m

/-- Primer 1: sinice, vrabci, ščinkavci, kosi. -/
def ptice : Fin 4 → ℕ := ![12, 9, 6, 3]

/-- Primer 2: deževni dnevi marca, aprila, maja, junija. -/
def dezevni : Fin 4 → ℕ := ![8, 12, 14, 10]

/-- Primer 3: jutranje temperature od ponedeljka do sobote. -/
def jutra : Fin 6 → ℤ := ![4, 7, 9, 9, 6, 2]

/-- Kviz 4: padavine januarja, februarja, marca, aprila (po koledarju). -/
def padavine : Fin 4 → ℕ := ![60, 45, 80, 95]

/-- Pomožno: število dni vseh vrst vremena skupaj je dolžina zapisa.
pomozno -/
theorem vsota_kategorij (l : List Vreme) : l.count .S + l.count .O + l.count .D = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih => cases a <;> simp <;> omega

/-! ## Razlaga -/

/-- Rešitev uganke: v zapisu je 9 sončnih dni, več kot oblačnih in več kot deževnih.
trditev: MAT-OS-6/prikazi-podatkov#uganka
besedilo: »Rešitev uganke: največ je bilo sončnih dni, $9$.« -/
theorem uganka : zapis.count .S = 9 ∧ ∀ v, v ≠ .S → zapis.count v < zapis.count .S := by decide

example := uganka.2 Vreme.O (by decide)

/-- Preglednica: 9 sončnih, 6 oblačnih, 5 deževnih dni, skupaj 20, toliko je dolg zapis.
trditev: MAT-OS-6/prikazi-podatkov#skupaj-dvajset
besedilo: »Vrstica »Skupaj« je preizkus: $9 + 6 + 5 = 20$, toliko dni je vremenar opazoval.« -/
theorem skupaj_dvajset : zapis.count .S = 9 ∧ zapis.count .O = 6 ∧ zapis.count .D = 5 ∧ 9 + 6 + 5 = 20 ∧
    zapis.length = 20 := by decide

/-- Razlaga (premisli): vsak dan ima natanko eno vreme, zato je vsota kategorij vedno število dni; vsota 19 pomeni, da
je preštetih 19 od 20 dni, torej eden manj.
trditev: MAT-OS-6/prikazi-podatkov#izpuscen-dan
besedilo: »Da je en dan izpustil. Vsak dan ima natanko eno vreme, zato mora biti vsota enaka številu dni, $20$.« -/
theorem izpuscen_dan : (∀ l : List Vreme, l.count .S + l.count .O + l.count .D = l.length) ∧
    zapis.count .S + zapis.count .O + zapis.count .D = 20 ∧ 20 - 19 = 1 :=
  ⟨vsota_kategorij, by decide, by decide⟩

/-- Razlaga: dvakrat višji stolpec je dvakrat večje število natanko tedaj, ko se os začne pri 0 (merilo m > 0).
trditev: MAT-OS-6/prikazi-podatkov#os-od-nic
besedilo: »Samo če se os začne pri $0$, je dvakrat višji stolpec res dvakrat večje število.« -/
theorem os_od_nic (c m : ℚ) (hm : 0 < m) :
    (∀ a b, c < a → c < b → stolpec c m b = 2 * stolpec c m a → b = 2 * a) ↔ c = 0 := by
  have key (a b : ℚ) : stolpec c m b = 2 * stolpec c m a ↔ b - c = 2 * (a - c) := by
    unfold stolpec; field_simp
  constructor
  · intro h
    have := h (c + 1) (c + 2) (by linarith) (by linarith) ((key _ _).mpr (by ring))
    linarith
  · rintro rfl a b _ _ h
    have := (key a b).mp h
    linarith

example := os_od_nic 46 1 (by norm_num)

/-- Razlaga (merilo): stolpec visok h kvadratkov prikazuje vrednost v natanko tedaj, ko je h = v : m.
trditev: MAT-OS-6/prikazi-podatkov#visina
besedilo: »$$\text{višina} = \text{vrednost} : \text{merilo}$$« -/
theorem visina_iz_vrednosti (h v m : ℚ) (hm : m ≠ 0) : h * m = v ↔ h = v / m := (eq_div_iff hm).symm

example := visina_iz_vrednosti 4 8 2 (by norm_num)

/-- Razlaga (merilo): iz višine dobimo vrednost z množenjem.
trditev: MAT-OS-6/prikazi-podatkov#vrednost
besedilo: »$$\text{vrednost} = \text{višina} \cdot \text{merilo}$$« -/
theorem vrednost_iz_visine (v m : ℚ) (hm : m ≠ 0) : v = visina v m * m := by
  unfold visina; field_simp

example := vrednost_iz_visine 8 2 (by norm_num)

/-- Razlaga: povezava se med časoma a < b dviga, spušča ali je vodoravna natanko tedaj, ko vrednost naraste, pade ali
ostane enaka; med torkom (2) in sredo (3), ko je obakrat 15, je naklon 0.
trditev: MAT-OS-6/prikazi-podatkov#povezava
besedilo: »Povezava pokaže potek: kjer se dviga, vrednosti **naraščajo**, kjer se spušča, **padajo**, vodoravna pomeni, da so **enake**. Med torkom in sredo je vodoravna, ker je bilo oba dneva $15\,^\circ\text{C}$.« -/
theorem povezava (f : ℚ → ℚ) (a b : ℚ) (hab : a < b) :
    (0 < slope f a b ↔ f a < f b) ∧ (slope f a b < 0 ↔ f b < f a) ∧ (slope f a b = 0 ↔ f a = f b) ∧
      (∀ g : ℚ → ℚ, g 2 = 15 → g 3 = 15 → slope g 2 3 = 0) := by
  have h : 0 < b - a := sub_pos.mpr hab
  refine ⟨?_, ?_, ?_, fun g h2 h3 => by simp [slope_def_field, h2, h3]⟩
  · rw [slope_def_field, div_pos_iff_of_pos_right h, sub_pos]
  · rw [slope_def_field, div_neg_iff]
    constructor
    · rintro (⟨_, h1⟩ | ⟨h1, _⟩) <;> linarith
    · intro h1; exact Or.inr ⟨by linarith, h⟩
  · rw [slope_def_field, div_eq_zero_iff]
    constructor
    · rintro (h1 | h1) <;> linarith
    · intro h1; left; linarith

example := (povezava (fun x => x) 1 2 (by norm_num)).2.2.2 (fun _ => 15) rfl rfl

/-- Razlaga (simulacija): če eno število povečaš za 1, zraste samo njegov stolpec (`stolpec 0 1`: os od 0, ena oznaka
pomeni 1), in sicer za eno oznako.
trditev: MAT-OS-6/prikazi-podatkov#poveca-za-ena
besedilo: »zraste samo stolpec te kategorije, za natanko eno oznako na osi, ostali stolpci pa ostanejo enaki.« -/
theorem poveca_za_ena {n : ℕ} (x : Fin n → ℕ) (i : Fin n) :
    let y := Function.update x i (x i + 1)
    y i = x i + 1 ∧ stolpec 0 1 (y i) = stolpec 0 1 (x i) + 1 ∧ ∀ j, j ≠ i → stolpec 0 1 (y j) = stolpec 0 1 (x j) :=
  ⟨by simp, by simp [stolpec], fun j hj => by simp [hj]⟩

example := (poveca_za_ena ptice 1).2.2 0 (by decide)

/-! ## Primer 1 -/

/-- Primer 1, korak 1.
trditev: MAT-OS-6/prikazi-podatkov#ptice-skupaj
besedilo: »Skupaj seštejemo vse vrstice: $12 + 9 + 6 + 3 = 30$ ptic.« -/
theorem ptice_skupaj : ∑ i, ptice i = 12 + 9 + 6 + 3 ∧ 12 + 9 + 6 + 3 = 30 := by decide

/-- Primer 1, korak 2: 12 − 3 = 9 (sinice so vrednost 0, kosi vrednost 3).
trditev: MAT-OS-6/prikazi-podatkov#ptice-razlika
besedilo: »Razlika pove »za koliko«: $12 - 3 = 9$.« -/
theorem ptice_razlika : ptice 0 - ptice 3 = 12 - 3 ∧ 12 - 3 = 9 ∧ ptice 0 = ptice 3 + 9 := by decide

/-- Primer 1, korak 3.
trditev: MAT-OS-6/prikazi-podatkov#ptice-kolicnik
besedilo: »Količnik pove »kolikokrat«: $12 : 3 = 4$.« -/
theorem ptice_kolicnik : (ptice 0 : ℚ) / ptice 3 = 12 / 3 ∧ (12 : ℚ) / 3 = 4 ∧ ptice 0 = 4 * ptice 3 := by
  refine ⟨by simp [ptice], by norm_num, by decide⟩

/-- Primer 1, odgovor.
trditev: MAT-OS-6/prikazi-podatkov#ptice-odgovor
besedilo: »Odgovor: videli so $30$ ptic; sinic je bilo za $9$ več kot kosov, to je $4$-krat toliko.« -/
theorem ptice_odgovor : ∑ i, ptice i = 30 ∧ ptice 0 = ptice 3 + 9 ∧ ptice 0 = 4 * ptice 3 := by decide

/-! ## Primer 2 -/

/-- Primer 2 (pravilo) pri merilu 2 dneva na kvadratek: h kvadratkov prikazuje v dni natanko tedaj, ko je h = v : 2.
trditev: MAT-OS-6/prikazi-podatkov#primer-2-pravilo
besedilo: »$\text{višina} = \text{vrednost} : \text{merilo}$« -/
theorem primer2_pravilo (h v : ℚ) : h * 2 = v ↔ h = visina v 2 := visina_iz_vrednosti h v 2 (by norm_num)

/-- Primer 2, marec.
trditev: MAT-OS-6/prikazi-podatkov#marec
besedilo: »Marec: $8 : 2 = 4$ kvadratki.« -/
theorem marec : visina (dezevni 0) 2 = 8 / 2 ∧ (8 : ℚ) / 2 = 4 := by norm_num [visina, dezevni]

/-- Primer 2, april.
trditev: MAT-OS-6/prikazi-podatkov#april
besedilo: »April: $12 : 2 = 6$ kvadratkov.« -/
theorem april : visina (dezevni 1) 2 = 12 / 2 ∧ (12 : ℚ) / 2 = 6 := by norm_num [visina, dezevni]

/-- Primer 2, maj.
trditev: MAT-OS-6/prikazi-podatkov#maj
besedilo: »Maj: $14 : 2 = 7$ kvadratkov.« -/
theorem maj : visina (dezevni 2) 2 = 14 / 2 ∧ (14 : ℚ) / 2 = 7 := by norm_num [visina, dezevni]

/-- Primer 2, junij.
trditev: MAT-OS-6/prikazi-podatkov#junij
besedilo: »Junij: $10 : 2 = 5$ kvadratkov.« -/
theorem junij : visina (dezevni 3) 2 = 10 / 2 ∧ (10 : ℚ) / 2 = 5 := by norm_num [visina, dezevni]

/-- Primer 2, preizkus: maj (2) ima največ dni in najvišji stolpec, vsota je 44.
trditev: MAT-OS-6/prikazi-podatkov#dezevni-preizkus
besedilo: »Preizkus: najvišji stolpec je majski, kar ustreza največjemu številu dni. Skupaj: $8 + 12 + 14 + 10 = 44$ dni.« -/
theorem dezevni_preizkus : (∀ i, i ≠ 2 → dezevni i < dezevni 2) ∧
    (∀ i, i ≠ 2 → visina (dezevni i) 2 < visina (dezevni 2) 2) ∧
    ∑ i, dezevni i = 8 + 12 + 14 + 10 ∧ 8 + 12 + 14 + 10 = 44 := by
  have h : ∀ i, i ≠ 2 → dezevni i < dezevni 2 := by decide
  refine ⟨h, fun i hi => ?_, by decide, by decide⟩
  have : (dezevni i : ℚ) < dezevni 2 := by exact_mod_cast h i hi
  unfold visina; linarith

example := dezevni_preizkus.2.1 0 (by decide)

/-- Primer 2, odgovor.
trditev: MAT-OS-6/prikazi-podatkov#dezevni-odgovor
besedilo: »Odgovor: stolpci so visoki $4$, $6$, $7$ in $5$ kvadratkov; deževnih dni je bilo $44$.« -/
theorem dezevni_odgovor : (fun i => visina (dezevni i) 2) = ![4, 6, 7, 5] ∧ ∑ i, dezevni i = 44 := by
  refine ⟨?_, by decide⟩
  ext i; fin_cases i <;> norm_num [visina, dezevni]

/-! ## Primer 3 -/

/-- Primer 3, korak 1: največja vrednost 9 je v sredo (2) in četrtek (3), najmanjša 2 v soboto (5).
trditev: MAT-OS-6/prikazi-podatkov#jutra-najvisja-najnizja
besedilo: »Najvišji piki sta pri $9\,^\circ\text{C}$ (sreda in četrtek), najnižja pri $2\,^\circ\text{C}$ (sobota).« -/
theorem jutra_najvisja_najnizja : (∀ i, jutra i ≤ 9) ∧ (∀ i, jutra i = 9 ↔ i = 2 ∨ i = 3) ∧
    (∀ i, 2 ≤ jutra i) ∧ ∀ i, jutra i = 2 ↔ i = 5 := by decide

/-- Primer 3, korak 2: razpon.
trditev: MAT-OS-6/prikazi-podatkov#jutra-razpon
besedilo: »Razpon: $9 - 2 = 7\,^\circ\text{C}$.« -/
theorem jutra_razpon : jutra 2 - jutra 5 = 9 - 2 ∧ (9 : ℤ) - 2 = 7 ∧ (∀ i j, jutra i - jutra j ≤ 7) := by decide

/-- Primer 3, korak 3: spremembe po dnevih.
trditev: MAT-OS-6/prikazi-podatkov#jutra-spremembe
besedilo: »Spremembe po dnevih: od ponedeljka do srede temperatura narašča ($7 - 4 = 3$, $9 - 7 = 2$), od srede do četrtka je enaka, nato pada: od četrtka do petka za $9 - 6 = 3$, od petka do sobote za $6 - 2 = 4$.« -/
theorem jutra_spremembe : jutra 0 < jutra 1 ∧ jutra 1 < jutra 2 ∧ jutra 1 - jutra 0 = 7 - 4 ∧ (7 : ℤ) - 4 = 3 ∧
    jutra 2 - jutra 1 = 9 - 7 ∧ (9 : ℤ) - 7 = 2 ∧ jutra 2 = jutra 3 ∧ jutra 4 < jutra 3 ∧ jutra 5 < jutra 4 ∧
    jutra 3 - jutra 4 = 9 - 6 ∧ (9 : ℤ) - 6 = 3 ∧ jutra 4 - jutra 5 = 6 - 2 ∧ (6 : ℤ) - 2 = 4 := by decide

/-- Primer 3, korak 4: padec med zaporednima dnevoma je največ 4, natanko 4 le od petka (4) do sobote (5); tam je naklon
povezave najmanjši (najbolj strm padec).
trditev: MAT-OS-6/prikazi-podatkov#jutra-padec
besedilo: »Največji padec je za $4\,^\circ\text{C}$, od petka do sobote. Tam se povezava spušča najbolj strmo.« -/
theorem jutra_padec : (∀ i : Fin 5, jutra i.castSucc - jutra i.succ ≤ 4) ∧
    (∀ i : Fin 5, jutra i.castSucc - jutra i.succ = 4 ↔ i = 4) ∧
    ∀ i : Fin 5, i ≠ 4 → jutra 5 - jutra 4 < jutra i.succ - jutra i.castSucc := by decide

example := jutra_padec.2.2 0 (by decide)

/-- Primer 3, odgovor.
trditev: MAT-OS-6/prikazi-podatkov#jutra-odgovor
besedilo: »Odgovor: najtoplejše in najhladnejše jutro se razlikujeta za $7\,^\circ\text{C}$; najbolj je temperatura padla od petka do sobote, za $4\,^\circ\text{C}$.« -/
theorem jutra_odgovor : (∃ i j, (∀ k, jutra k ≤ jutra i) ∧ (∀ k, jutra j ≤ jutra k) ∧ jutra i - jutra j = 7) ∧
    jutra 4 - jutra 5 = 4 ∧ ∀ i : Fin 5, jutra i.castSucc - jutra i.succ ≤ 4 := by decide

/-! ## Primer 4 -/

/-- Primer 4 (pravilo) pri merilu 5 ptic na kvadratek: stolpec za v ptic je visok h kvadratkov natanko tedaj, ko je
v = h · 5.
trditev: MAT-OS-6/prikazi-podatkov#primer-4-pravilo
besedilo: »$\text{vrednost} = \text{višina} \cdot \text{merilo}$« -/
theorem primer4_pravilo (h v : ℚ) : visina v 5 = h ↔ v = h * 5 := by
  unfold visina; exact div_eq_iff (by norm_num)

/-- Primer 4, korak 1: stolpec, visok 7 kvadratkov, pri merilu 5 pomeni 35 ptic.
trditev: MAT-OS-6/prikazi-podatkov#sinice
besedilo: »Sinice: $7 \cdot 5 = 35$ ptic.« -/
theorem sinice (s : ℚ) : visina s 5 = 7 ↔ s = 7 * 5 ∧ (7 : ℚ) * 5 = 35 := by
  unfold visina; constructor
  · intro h; constructor <;> linarith
  · rintro ⟨rfl, -⟩; norm_num

/-- Primer 4, korak 2: 7 − 3 = 4.
trditev: MAT-OS-6/prikazi-podatkov#kosi-visina
besedilo: »Stolpec za kose je visok $7 - 3 = 4$ kvadratke.« -/
theorem kosi_visina (k : ℚ) : k + 3 = 7 ↔ k = 7 - 3 ∧ (7 : ℚ) - 3 = 4 := by
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨rfl, -⟩; norm_num

/-- Primer 4, rešitev: s sinic in k kosov, stolpca visoka 7 in 7 − 3 kvadratke, merilo 5; razlika v številu je razlika
višin krat merilo, 15, in ne 3.
trditev: MAT-OS-6/prikazi-podatkov#kosi-resitev
besedilo: »Kosov je $4 \cdot 5 = 20$, sinic je za $35 - 20 = 15$ več. Krajše: razlika $3$ kvadratkov pomeni $3 \cdot 5 = 15$ ptic. Odgovor $3$ dobiš, če pozabiš na merilo.« -/
theorem kosi_resitev (s k : ℚ) (hs : visina s 5 = 7) (hk : visina k 5 = visina s 5 - 3) :
    k = 4 * 5 ∧ (4 : ℚ) * 5 = 20 ∧ s - k = 35 - 20 ∧ (35 : ℚ) - 20 = 15 ∧
      s - k = (visina s 5 - visina k 5) * 5 ∧ visina s 5 - visina k 5 = 3 ∧ (3 : ℚ) * 5 = 15 ∧ s - k ≠ 3 := by
  rw [hs] at hk
  have h1 : s = 35 := by unfold visina at hs; linarith
  have h2 : k = 20 := by unfold visina at hk; linarith
  subst h1 h2
  norm_num [visina]

example := kosi_resitev 35 20 (by norm_num [visina]) (by norm_num [visina])

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 6 kvadratkov pri merilu 5 pomeni 30 ptic, ne 6.
trditev: MAT-OS-6/prikazi-podatkov#odcitek-brez-merila
besedilo: »Pravilno: višino pomnožimo z merilom, $6 \cdot 5 = 30$ ptic.« -/
theorem odcitek_brez_merila (v : ℚ) (h : visina v 5 = 6) : v = 6 * 5 ∧ (6 : ℚ) * 5 = 30 ∧ v ≠ 6 := by
  have h1 : v = 30 := by unfold visina at h; linarith
  subst h1; norm_num

example := odcitek_brez_merila 30 (by norm_num [visina])

/-- Pogoste napake 2: pri osi od 46 višina ni sorazmerna z vrednostjo (ni števila k z višina = k · vrednost za 48 in 50),
pri osi od 0 je.
trditev: MAT-OS-6/prikazi-podatkov#ni-sorazmerna
besedilo: »Učenec pri številih $48$ in $50$ začne os pri $46$, da bi se razlika bolje videla. Takrat višina stolpca ni več sorazmerna z vrednostjo« -/
theorem ni_sorazmerna : (¬ ∃ k : ℚ, stolpec 46 1 48 = k * 48 ∧ stolpec 46 1 50 = k * 50) ∧
    ∀ m : ℚ, ∃ k : ℚ, ∀ v, stolpec 0 m v = k * v := by
  refine ⟨?_, fun m => ⟨1 / m, fun v => by unfold stolpec; ring⟩⟩
  rintro ⟨k, h1, h2⟩
  norm_num [stolpec] at h1 h2
  linarith

/-- Pogoste napake 3: v 0, 5, 10, 20, 25 razmiki niso enaki, v 0, 5, 10, 15, 20, 25 so vsi 5.
trditev: MAT-OS-6/prikazi-podatkov#oznake-na-osi
besedilo: »Ob osi piše $0, 5, 10, 20, 25$. Enak razmik pa mora pomeniti enako število, sicer višine lažejo. Pravilno: $0, 5, 10, 15, 20, 25$.« -/
theorem oznake_na_osi : (¬ ∃ d : ℤ, ∀ i : Fin 4, (![0, 5, 10, 20, 25] : Fin 5 → ℤ) i.succ -
      (![0, 5, 10, 20, 25] : Fin 5 → ℤ) i.castSucc = d) ∧
    ∀ i : Fin 5, (![0, 5, 10, 15, 20, 25] : Fin 6 → ℤ) i.succ - (![0, 5, 10, 15, 20, 25] : Fin 6 → ℤ) i.castSucc = 5 := by
  refine ⟨?_, by decide⟩
  rintro ⟨d, h⟩
  have h0 := h 0
  have h2 := h 2
  simp at h0 h2
  omega

/-! ## Povzetek in drugače -/

/-- Povzetek: obe pravili za merilo sta enakovredni (merilo ni 0).
trditev: MAT-OS-6/prikazi-podatkov#povzetek-merilo
besedilo: »Merilo: $\text{višina} = \text{vrednost} : \text{merilo}$ in $\text{vrednost} = \text{višina} \cdot \text{merilo}$.« -/
theorem povzetek_merilo (h v m : ℚ) (hm : m ≠ 0) : (h = visina v m ↔ h = v / m) ∧ (h = visina v m ↔ v = h * m) := by
  refine ⟨Iff.rfl, ?_⟩
  unfold visina
  rw [eq_div_iff hm, eq_comm]

example := povzetek_merilo 4 8 2 (by norm_num)

/-- Na sliki: razlika je 2; pri osi od 46 sta stolpca visoka 4 in 2, eden je videti dvakrat višji, čeprav 50 ni 2 · 48.
trditev: MAT-OS-6/prikazi-podatkov#dva-stolpca
besedilo: »Levo vidiš resnico: stolpca sta skoraj enaka, saj se števili razlikujeta le za $2$. Desno je stolpec za $50$ visok $50 - 46 = 4$ enote, stolpec za $48$ pa $48 - 46 = 2$ enoti. Desni stolpec je videti dvakrat višji« -/
theorem dva_stolpca : stolpec 0 1 50 - stolpec 0 1 48 = 2 ∧ stolpec 46 1 50 = 50 - 46 ∧ (50 : ℚ) - 46 = 4 ∧
    stolpec 46 1 48 = 48 - 46 ∧ (48 : ℚ) - 46 = 2 ∧ stolpec 46 1 50 = 2 * stolpec 46 1 48 ∧ (50 : ℚ) ≠ 2 * 48 := by
  norm_num [stolpec]

/-- Rast fižola 2, 5, 9, 14: prirastki 3, 4, 5 se večajo, zato je naklon povezave vsak teden večji.
trditev: MAT-OS-6/prikazi-podatkov#fizol
besedilo: »Tedenski prirastki so $3$, $4$ in $5$ centimetrov, zato se povezava vsak teden dviga bolj strmo: rastlina raste vedno hitreje.« -/
theorem fizol : (5 : ℤ) - 2 = 3 ∧ (9 : ℤ) - 5 = 4 ∧ (14 : ℤ) - 9 = 5 ∧
    ∀ f : ℚ → ℚ, f 0 = 2 → f 1 = 5 → f 2 = 9 → f 3 = 14 → slope f 0 1 < slope f 1 2 ∧ slope f 1 2 < slope f 2 3 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun f h0 h1 h2 h3 => ?_⟩
  norm_num [slope_def_field, h0, h1, h2, h3]

example := fizol.2.2.2 (fun x => x ^ 2 / 2 + 5 * x / 2 + 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: ista trditev o osi od 0 (merilo m > 0).
trditev: MAT-OS-6/prikazi-podatkov#kviz-os
besedilo: »Samo če se os začne pri $0$, je dvakrat višji stolpec res dvakrat večje število.« -/
theorem kviz_os (c m : ℚ) (hm : 0 < m) (hc : c ≠ 0) :
    ∃ a b, c < a ∧ c < b ∧ stolpec c m b = 2 * stolpec c m a ∧ b ≠ 2 * a := by
  by_contra h
  push Not at h
  exact hc ((os_od_nic c m hm).mp fun a b ha hb e => h a b ha hb e)

example := kviz_os 46 1 (by norm_num) (by norm_num)

/-- Kviz 2: višina 6, merilo 5, vrednost 30.
trditev: MAT-OS-6/prikazi-podatkov#kviz-vrednost
besedilo: »$\text{vrednost} = \text{višina} \cdot \text{merilo} = 6 \cdot 5 = 30$ dni.« -/
theorem kviz_vrednost (v : ℚ) (h : visina v 5 = 6) : v = visina v 5 * 5 ∧ visina v 5 * 5 = 6 * 5 ∧ (6 : ℚ) * 5 = 30 := by
  refine ⟨vrednost_iz_visine v 5 (by norm_num), by rw [h], by norm_num⟩

example := kviz_vrednost 30 (by norm_num [visina])

/-- Kviz 2, napaka: 6 kvadratkov po 5 dni je zmnožek 6 · 5 in ne vsota 6 + 5 = 11.
trditev: MAT-OS-6/prikazi-podatkov#kviz-sestel
besedilo: »Višino in merilo si seštel. Vsak kvadratek pomeni $5$ dni, zato množimo.« -/
theorem kviz_sestel : 6 + 5 = 11 ∧ ∑ _k : Fin 6, 5 = 6 * 5 ∧ 6 * 5 ≠ 11 := by decide

/-- Kviz 3, korak (1) je pravilen.
trditev: MAT-OS-6/prikazi-podatkov#kviz-korak-1
besedilo: »Korak (1) je pravilen: višino $8$ si pomnožil z merilom $2$.« -/
theorem kviz_korak1 (s : ℚ) (h : visina s 2 = 8) : s = 8 * 2 ∧ (8 : ℚ) * 2 = 16 := by
  unfold visina at h; constructor <;> linarith

example := kviz_korak1 16 (by norm_num [visina])

/-- Kviz 3, korak (3): račun je prav, a kosov ni 3 (stolpec 3 pri merilu 2).
trditev: MAT-OS-6/prikazi-podatkov#kviz-korak-3
besedilo: »Odštevanje $16 - 3 = 13$ je izračunano prav, le da je $3$ napačno število iz koraka (2).« -/
theorem kviz_korak3 (k : ℚ) (h : visina k 2 = 3) : (16 : ℚ) - 3 = 13 ∧ k ≠ 3 := by
  refine ⟨by norm_num, ?_⟩
  rintro rfl
  norm_num [visina] at h

example := kviz_korak3 6 (by norm_num [visina])

/-- Kviz 3: rezultat 13 ni pravilen, kosov je 6.
trditev: MAT-OS-6/prikazi-podatkov#kviz-ni-trinajst
besedilo: »Rezultat $13$ ni pravilen: kosov ni $3$, ampak $6$.« -/
theorem kviz_ni_trinajst (s k : ℚ) (hs : visina s 2 = 8) (hk : visina k 2 = 3) : s - k ≠ 13 ∧ k ≠ 3 ∧ k = 6 := by
  have h1 : s = 16 := by unfold visina at hs; linarith
  have h2 : k = 6 := by unfold visina at hk; linarith
  subst h1 h2; norm_num

example := kviz_ni_trinajst 16 6 (by norm_num [visina]) (by norm_num [visina])

/-- Kviz 3, razlaga: kosov je 6, razlika 10.
trditev: MAT-OS-6/prikazi-podatkov#kviz-korak-2
besedilo: »V koraku (2) je pozabljeno merilo: kosov je $3 \cdot 2 = 6$, razlika pa $16 - 6 = 10$.« -/
theorem kviz_korak2 (s k : ℚ) (hs : visina s 2 = 8) (hk : visina k 2 = 3) :
    k = 3 * 2 ∧ (3 : ℚ) * 2 = 6 ∧ s - k = 16 - 6 ∧ (16 : ℚ) - 6 = 10 := by
  have h1 : s = 16 := by unfold visina at hs; linarith
  have h2 : k = 6 := by unfold visina at hk; linarith
  subst h1 h2; norm_num

example := kviz_korak2 16 6 (by norm_num [visina]) (by norm_num [visina])

/-- Kviz 4 (meseci 0–3 so januar–april): po velikosti padajo april, marec, januar, februar; po koledarju padavine niti ves čas ne
padajo niti ves čas ne naraščajo.
trditev: MAT-OS-6/prikazi-podatkov#kviz-padavine
besedilo: »Višine so april $95\,\text{mm}$, marec $80\,\text{mm}$, januar $60\,\text{mm}$, februar $45\,\text{mm}$. Vrstni red na osi (po koledarju) ni vrstni red po velikosti.« -/
theorem kviz_padavine : (padavine 3 = 95 ∧ padavine 2 = 80 ∧ padavine 0 = 60 ∧ padavine 1 = 45) ∧
    (padavine 3 > padavine 2 ∧ padavine 2 > padavine 0 ∧ padavine 0 > padavine 1) ∧
    ¬ (∀ i j, i < j → padavine i > padavine j) ∧ ¬ ∀ i j, i < j → padavine i < padavine j := by decide

/-- Kviz 5: dvakrat višji je le stolpec (os od 46), števili se razlikujeta za 2.
trditev: MAT-OS-6/prikazi-podatkov#kviz-le-stolpec
besedilo: »Dvakrat višji je le stolpec, ker se os ne začne pri $0$. Števili $48$ in $50$ se razlikujeta le za $2$.« -/
theorem kviz_le_stolpec : stolpec 46 1 50 = 2 * stolpec 46 1 48 ∧ (50 : ℚ) ≠ 2 * 48 ∧
    stolpec 0 1 50 ≠ 2 * stolpec 0 1 48 ∧ (50 : ℚ) - 48 = 2 := by norm_num [stolpec]

/-- Kviz 5, razlaga.
trditev: MAT-OS-6/prikazi-podatkov#kviz-zavajajoc
besedilo: »$50 - 48 = 2$. Ker se os začne pri $46$, sta stolpca visoka $2$ in $4$ enote, zato je drugi videti dvakrat višji.« -/
theorem kviz_zavajajoc : (50 : ℚ) - 48 = 2 ∧ stolpec 46 1 48 = 2 ∧ stolpec 46 1 50 = 4 ∧
    stolpec 46 1 50 = 2 * stolpec 46 1 48 := by norm_num [stolpec]

end Evklid.Lekcije.MAT_OS_6.PrikaziPodatkov
