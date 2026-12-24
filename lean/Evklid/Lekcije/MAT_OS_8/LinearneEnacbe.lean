/-
vir: content/lessons/MAT-OS-8/linearne-enacbe.md
sha256: 295b982456ca37f0e77e628fa7ce07c3e2abfa5432effec60735433e8d8220c7
Ni v Leanu: zgodbe (pot do koče, vozovnice, taksi, Mina in dedek) kot modeli: dokazana je enačba, ki jo
lekcija zapiše, in njena rešitev; tehtnica in simulacija kot slike (da je tehtnica v ravnovesju le pri pravi
rešitvi, je enolična rešitev ↔); opredelitev linearne enačbe in rešitve ter imena korakov (ekvivalentno
preoblikovanje, preizkus, »prenos čez enačaj«) kot definicije oz. besedilo; postopek v petih korakih in
nasveti (»lažje je najprej odšteti«, »v rešitvah vedno povemo«) kot navodila; Premisli o Neži nima konkretne
enačbe, zato je »ni gotovo« dokazano s primerom enačbe, ki ga v lekciji ni; Preveri se 1 in 2 (ime koraka, vrstni red
korakov, »ni oklepajev«) kot besedilo, dokazana je veriga rešitve iz razlage odgovora in preizkus. Vse trditve so v ℝ.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.LinearneEnacbe

/-! ## Zakaj se tega učimo in Razlaga 1–2: 3x + 6 = 30 -/

/-- Zakaj se tega učimo: obe situaciji (6 km z gondolo in 3 etape do 30 km; 3 vozovnice in 6 € do 30 €)
opiše ista enačba: 6 + 3x = 30 je ista kot 3x + 6 = 30.
trditev: MAT-OS-8/linearne-enacbe#ista-enacba
besedilo: »Ko pa neznano število označiš z $x$, obe opiše **ista enačba**: $$3x + 6 = 30$$« -/
theorem ista_enacba (x : ℝ) : 6 + 3 * x = 30 ↔ 3 * x + 6 = 30 := by
  rw [add_comm]

/-- Zakaj se tega učimo: vsaka enačba ax + b = cx + d z a ≠ c ima natanko eno rešitev, (d − b)/(a − c); enačba
2(x − 3) − 4 = 5x + 2(1 − x) je take oblike (leva stran je 2x − 10, desna 3x + 2) in ima natanko rešitev (2 + 10)/(2 − 3) = −12.
trditev: MAT-OS-8/linearne-enacbe#isti-postopek
besedilo: »Z istim postopkom rešiš tudi enačbe, pri katerih ugibanje ne pomaga več, na primer $2(x - 3) - 4 = 5x + 2(1 - x)$.« -/
theorem isti_postopek :
    (∀ a b c d x : ℝ, a ≠ c → (a * x + b = c * x + d ↔ x = (d - b) / (a - c))) ∧
      (∀ x : ℝ, 2 * (x - 3) - 4 = 2 * x + (-10) ∧ 5 * x + 2 * (1 - x) = 3 * x + 2) ∧
      ((2 : ℝ) - (-10)) / (2 - 3) = -12 ∧
      ∀ x : ℝ, 2 * (x - 3) - 4 = 5 * x + 2 * (1 - x) ↔ x = (2 - (-10)) / (2 - 3) := by
  refine ⟨fun a b c d x h => ?_, fun x => ⟨by ring, by ring⟩, by norm_num, fun x => ?_⟩
  · rw [eq_div_iff (sub_ne_zero.2 h)]; constructor <;> intro e <;> linarith
  · norm_num; constructor <;> intro e <;> linarith
/-- Predpostavka trditve `isti_postopek` se da izpolniti (2x − 10 = 3x + 2). -/
example := isti_postopek.1 2 (-10) 3 2 (-12) (by norm_num)

/-- Razlaga 2 (tehtnica): 3x + 6 = 30 ⇔ (odvzamemo 6) 3x = 24 ⇔ (delimo s 3) x = 8 (edina rešitev;
Razlaga 3: rešitev je 8).
trditev: MAT-OS-8/linearne-enacbe#tehtnica
besedilo: »Na tehtnici z obeh skled odvzamemo $6$ uteži in ostane $3x = 24$. Nato vsebino obeh skled razdelimo na $3$ enake dele: $x = 8$.« -/
theorem tehtnica (x : ℝ) : 3 * x + 6 = 30 ↔ x = 8 := by
  calc 3 * x + 6 = 30 ↔ 3 * x = 24 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 8 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Razlaga 3: število 8 spremeni enačbo 3x + 6 = 30 v resnično enakost 3 · 8 + 6 = 30, nobeno drugo število pa ne.
trditev: MAT-OS-8/linearne-enacbe#resitev-je-8
besedilo: »njena rešitev je $8$« -/
theorem resitev_je_8 : (3 : ℝ) * 8 + 6 = 30 ∧ ∀ x : ℝ, x ≠ 8 → 3 * x + 6 ≠ 30 :=
  ⟨by norm_num, fun x hx h => hx ((tehtnica x).1 h)⟩
/-- Predpostavka trditve `resitev_je_8` se da izpolniti (x = 4). -/
example := resitev_je_8.2 4 (by norm_num)

/-- Razlaga 1: delimo celo stran: (3x + 6) : 3 = x + 2.
trditev: MAT-OS-8/linearne-enacbe#deli-celo-stran
besedilo: »Ko delimo stran enačbe, delimo **celo** stran: $(3x + 6) : 3 = x + 2$.« -/
theorem deli_celo_stran (x : ℝ) : (3 * x + 6) / 3 = x + 2 := by ring

/-- Razlaga 1 (premisli): s 3 delimo celo levo in celo desno stran: 3x + 6 = 30 ⇔ x + 2 = 10 ⇔ x = 8;
preizkus 3 · 8 + 6 = 30.
trditev: MAT-OS-8/linearne-enacbe#premisli-jan
besedilo: »$x + 2 = 10$, torej $x = 8$. Preizkus: $3 \cdot 8 + 6 = 30$.« -/
theorem premisli_jan (x : ℝ) : (3 * x + 6 = 30 ↔ x + 2 = 10) ∧ (x + 2 = 10 ↔ x = 8) ∧
    (3 : ℝ) * 8 + 6 = 30 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    by norm_num⟩

/-- Razlaga 1 in Pogoste napake 1: Janova bližnjica (deli samo 3x) da x + 6 = 10, torej x = 4, a preizkus
3 · 4 + 6 = 18 ≠ 30; enačba x + 6 = 10 ni ekvivalentna 3x + 6 = 30 (pri x = 8 prva ne velja).
trditev: MAT-OS-8/linearne-enacbe#jan-napaka
besedilo: »Preverimo: $3 \cdot 4 + 6 = 18$, desna stran pa je $30$. Rešitev ni prava.« -/
theorem jan_napaka :
    (∀ x : ℝ, x + 6 = 10 ↔ x = 4) ∧ (3 : ℝ) * 4 + 6 = 18 ∧ (18 : ℝ) ≠ 30 ∧
      ¬ (∀ x : ℝ, 3 * x + 6 = 30 → x + 6 = 10) := by
  refine ⟨fun x => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num, ?_⟩
  intro h
  have := h 8 (by norm_num)
  norm_num at this

/-! ## Razlaga 2 in Bolj natančno: ekvivalentna preoblikovanja -/

/-- Razlaga 2 in Bolj natančno: prištevanje istega števila (ali člena) c na obeh straneh je ekvivalentno
preoblikovanje: A = B ⇔ A + c = B + c (razveljavimo ga z odštevanjem c).
trditev: MAT-OS-8/linearne-enacbe#pristej
besedilo: »Rešitev pri tem ne izgubimo, ker gre vsak korak tudi **nazaj**. Prištevanje $c$ razveljavimo z odštevanjem $c$« -/
theorem pristej (A B c : ℝ) : A = B ↔ A + c = B + c := (add_left_inj c).symm

/-- Razlaga 2: odštevanje istega števila na obeh straneh: A = B ⇔ A − c = B − c.
trditev: MAT-OS-8/linearne-enacbe#odstej
besedilo: »na obeh straneh prištejemo ali odštejemo isto število ali isti člen z $x$« -/
theorem odstej (A B c : ℝ) : A = B ↔ A - c = B - c := (sub_left_inj).symm

/-- Bolj natančno: iz A = B sledi A + c = B + c in A · c = B · c (za vsak c).
trditev: MAT-OS-8/linearne-enacbe#enako-na-obeh
besedilo: »iz $A = B$ sledi $A + c = B + c$. Enako velja za množenje: iz $A = B$ sledi $A \cdot c = B \cdot c$.« -/
theorem enako_na_obeh (A B c : ℝ) (h : A = B) : A + c = B + c ∧ A * c = B * c := by
  rw [h]; exact ⟨rfl, rfl⟩

/-- Predpostavka `enako_na_obeh` se da izpolniti (A = B = 1). -/
example := enako_na_obeh (2 + 3) 5 4 (by norm_num)

/-- Razlaga 2, Povzetek in Bolj natančno: množenje obeh strani s c ≠ 0 je ekvivalentno preoblikovanje:
A = B ⇔ A · c = B · c (razveljavimo ga z deljenjem s c).
trditev: MAT-OS-8/linearne-enacbe#pomnozi
besedilo: »množenje s $c \ne 0$ pa z deljenjem s $c$. Zato imata enačbi pred korakom in po njem iste rešitve.« -/
theorem pomnozi (A B c : ℝ) (hc : c ≠ 0) : A = B ↔ A * c = B * c := (mul_left_inj' hc).symm
/-- Predpostavke trditve `pomnozi` se dajo izpolniti. -/
example := pomnozi (2 + 3) 5 4 (by norm_num)

/-- Razlaga 2 in Povzetek: deljenje obeh strani s c ≠ 0 je ekvivalentno preoblikovanje: A = B ⇔ A/c = B/c.
trditev: MAT-OS-8/linearne-enacbe#deli
besedilo: »obe strani pomnožimo ali delimo z istim številom, ki ni $0$« -/
theorem deli (A B c : ℝ) (hc : c ≠ 0) : A = B ↔ A / c = B / c := (div_left_inj₀ hc).symm

/-- Predpostavka `pomnozi` in `deli` se da izpolniti (c = 3). -/
example := deli (3 * 8 + 6) 30 3 (by norm_num)

/-- Bolj natančno: množenje z 0 vsako enačbo spremeni v 0 = 0 in ga ne moremo razveljaviti: A · 0 = B · 0
velja za vse A, B, tudi za A = 3 ≠ 7 = B.
trditev: MAT-OS-8/linearne-enacbe#mnozenje-z-nic
besedilo: »množenje z $0$ bi vsako enačbo spremenilo v $0 = 0$ in tega koraka ne moremo razveljaviti.« -/
theorem mnozenje_z_nic : (∀ A B : ℝ, A * 0 = B * 0) ∧ (3 : ℝ) * 0 = 7 * 0 ∧ (3 : ℝ) ≠ 7 := by
  refine ⟨fun A B => by simp, by norm_num, by norm_num⟩

/-! ## Razlaga 4: »prenesi čez enačaj« -/

/-- Razlaga 4 in Pogoste napake 3: x + 4 = 9 ⇔ (odštejemo 4 na obeh straneh) x = 9 − 4 ⇔ x = 5;
x = 9 + 4 = 13 ni rešitev.
trditev: MAT-OS-8/linearne-enacbe#prenos
besedilo: »Iz $x + 4 = 9$ ne sledi $x = 9 + 4$. »Prenos« je v resnici odštevanje $4$ na obeh straneh: $x = 9 - 4 = 5$.« -/
theorem prenos (x : ℝ) : (x + 4 = 9 ↔ x = 9 - 4) ∧ (9 : ℝ) - 4 = 5 ∧ (9 + 4 : ℝ) + 4 ≠ 9 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-- Razlaga 4: »prenos« je odštevanje 4 na obeh straneh: x + 4 = 9 ⇔ x + 4 − 4 = 9 − 4 ⇔ x = 9 − 4, in 9 − 4 = 5.
trditev: MAT-OS-8/linearne-enacbe#prenos-odstevanje
besedilo: »Iz $x + 4 = 9$ tako dobiš $x = 9 - 4 = 5$. To je le kratek zapis odštevanja $4$ na obeh straneh.« -/
theorem prenos_odstevanje (x : ℝ) : (x + 4 = 9 ↔ x + 4 - 4 = 9 - 4) ∧ (x + 4 - 4 = 9 - 4 ↔ x = 9 - 4) ∧
    (9 : ℝ) - 4 = 5 := by
  refine ⟨(sub_left_inj).symm, by rw [add_sub_cancel_right], by norm_num⟩

/-! ## Razlaga 6: preizkus -/

/-- Razlaga 6, Premisli o Neži: preizkus v vmesni enačbi ne zadošča. V enačbi 2(x − 1) = 5 naredimo v prvem koraku napako
2x − 1 = 5: vmesno enačbo reši natanko x = 3, prvotne pa 3 ne reši (edina rešitev je 7/2).
trditev: MAT-OS-8/linearne-enacbe#neza
besedilo: »Ni gotovo. Če se je zmotila že v prvem koraku, je vmesna enačba napačna in $x = 3$ reši le njo.« -/
theorem neza : ∃ prvotna vmesna : ℝ → Prop, (∀ x, vmesna x ↔ x = 3) ∧ ¬ prvotna 3 ∧
    (∀ x, prvotna x ↔ 2 * (x - 1) = 5) ∧ (∀ x, vmesna x ↔ 2 * x - 1 = 5) ∧ ∀ x, prvotna x ↔ x = 7 / 2 := by
  refine ⟨fun x => 2 * (x - 1) = 5, fun x => 2 * x - 1 = 5, fun x => ?_, by norm_num, fun x => Iff.rfl,
    fun x => Iff.rfl, fun x => ?_⟩ <;> constructor <;> intro h <;> linarith

/-! ## Razlaga 7: ko x izgine -/

/-- Razlaga 7 in Povzetek: ko se členi z x odštejejo (ax + b = ax + d ⇔ b = d), resnična enakost b = d
pomeni, da je vsako število rešitev, neresnična b ≠ d pa, da rešitve ni.
trditev: MAT-OS-8/linearne-enacbe#x-izgine
besedilo: »Če $x$ izgine: resnična enakost pomeni neskončno mnogo rešitev, neresnična pomeni, da rešitve ni.« -/
theorem x_izgine (a b d : ℝ) :
    (∀ x : ℝ, a * x + b = a * x + d ↔ b = d) ∧ (b = d → ∀ x : ℝ, a * x + b = a * x + d) ∧
      (b ≠ d → ∀ x : ℝ, a * x + b ≠ a * x + d) := by
  refine ⟨fun x => add_right_inj (a * x), fun h x => by rw [h], fun h x hx => h ?_⟩
  exact (add_right_inj (a * x)).mp hx
/-- Predpostavke trditve `x_izgine` se dajo izpolniti. -/
example : (2 : ℝ) * 3 + 5 = 2 * 3 + 5 ∧ (2 : ℝ) * 3 + 3 ≠ 2 * 3 + 7 :=
  ⟨(x_izgine 2 5 5).2.1 (by norm_num) 3, (x_izgine 2 3 7).2.2 (by norm_num) 3⟩

/-- Razlaga 7: ko v ax + b = ax + d odštejemo ax, ostane b = d; če je ta enakost resnična (npr. 5 = 5), je množica rešitev
ves ℝ, torej neskončna.
trditev: MAT-OS-8/linearne-enacbe#resnicna-enakost
besedilo: »Ostane resnična enakost, na primer $5 = 5$: vsako število je rešitev, enačba ima **neskončno mnogo rešitev**.« -/
theorem resnicna_enakost : (∀ a b d : ℝ, b = d → {x : ℝ | a * x + b = a * x + d} = Set.univ ∧
    {x : ℝ | a * x + b = a * x + d}.Infinite) ∧ ∀ a b d x : ℝ, a * x + b = a * x + d ↔ b = d := by
  refine ⟨fun a b d hbd => ?_, fun a b d x => add_right_inj (a * x)⟩
  have h : {x : ℝ | a * x + b = a * x + d} = Set.univ :=
    Set.eq_univ_of_forall fun x => (add_right_inj (a * x)).2 hbd
  exact ⟨h, h ▸ Set.infinite_univ⟩
/-- Predpostavka trditve `resnicna_enakost` se da izpolniti (2x + (2 + 3) = 2x + 5). -/
example := resnicna_enakost.1 2 (2 + 3) 5 (by norm_num)

/-- Razlaga 7: če ostane neresnična enakost (ax + b = ax + d z b ≠ d, npr. 3 = 7), je množica rešitev prazna.
trditev: MAT-OS-8/linearne-enacbe#neresnicna-enakost
besedilo: »Ostane neresnična enakost, na primer $3 = 7$: enačba **nima rešitve**.« -/
theorem neresnicna_enakost : (∀ a b d : ℝ, b ≠ d → {x : ℝ | a * x + b = a * x + d} = ∅) ∧ (3 : ℝ) ≠ 7 ∧
    ∀ a : ℝ, {x : ℝ | a * x + 3 = a * x + 7} = ∅ := by
  have h : ∀ a b d : ℝ, b ≠ d → {x : ℝ | a * x + b = a * x + d} = ∅ := fun a b d hb =>
    Set.eq_empty_iff_forall_notMem.2 fun x hx => hb ((add_right_inj (a * x)).1 hx)
  exact ⟨h, by norm_num, fun a => h a 3 7 (by norm_num)⟩
/-- Predpostavka trditve `neresnicna_enakost` se da izpolniti (4 ≠ 9). -/
example := neresnicna_enakost.1 2 4 9 (by norm_num)

/-- Razlaga 7, primera: 5 = 5 je resnična (neskončno mnogo rešitev), 3 = 7 ni (ni rešitve).
pomozno – izrek le preveri, da 5 = 5 drži in 3 = 7 ne; stavka v Razlagi 7 trdita še o rešitvah (to je x_izgine) -/
theorem x_izgine_primera : (5 : ℝ) = 5 ∧ (3 : ℝ) ≠ 7 := by norm_num

/-! ## Primer 1: vožnja s taksijem -/

/-- Primer 1: 3x + 5 = 20 ⇔ (odštejemo 5) 3x = 20 − 5 ⇔ 3x = 15 ⇔ (delimo s 3) x = 15 : 3 ⇔ x = 5.
trditev: MAT-OS-8/linearne-enacbe#primer1
besedilo: »Odgovor: vožnja je bila dolga $5\,\text{km}$.« -/
theorem primer1 (x : ℝ) : 3 * x + 5 = 20 ↔ x = 5 := by
  calc 3 * x + 5 = 20 ↔ 3 * x = 20 - 5 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 3 * x = 15 := by norm_num
    _ ↔ x = 15 / 3 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 5 := by norm_num

/-- Primer 1, korak 1: 3x + 5 = 20 ⇔ 3x = 20 − 5 in 20 − 5 = 15.
trditev: MAT-OS-8/linearne-enacbe#primer1-korak1
besedilo: »Na obeh straneh odštejemo $5$, da ostane člen z $x$ sam: $3x = 20 - 5 = 15$.« -/
theorem primer1_korak1 (x : ℝ) : (3 * x + 5 = 20 ↔ 3 * x = 20 - 5) ∧ (20 : ℝ) - 5 = 15 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 1, korak 2: 3x = 15 ⇔ x = 15 : 3 in 15 : 3 = 5.
trditev: MAT-OS-8/linearne-enacbe#primer1-korak2
besedilo: »Obe strani delimo s $3$: $x = 15 : 3 = 5$.« -/
theorem primer1_korak2 (x : ℝ) : (3 * x = 15 ↔ x = 15 / 3) ∧ (15 : ℝ) / 3 = 5 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 1, korak 3, in Preveri se 1 (Mojčin preizkus): levo 3 · 5 + 5 = 20, desno 20.
trditev: MAT-OS-8/linearne-enacbe#primer1-preizkus
besedilo: »Preizkus v prvotni enačbi: levo $3 \cdot 5 + 5 = 20$, desno $20$.« -/
theorem primer1_preizkus : (3 : ℝ) * 5 + 5 = 20 := by norm_num

/-! ## Primer 2: neznanka na obeh straneh -/

/-- Primer 2: 5x − 7 = 2x + 8 ⇔ (−2x) 3x − 7 = 8 ⇔ (+7) 3x = 15 ⇔ (: 3) x = 5.
trditev: MAT-OS-8/linearne-enacbe#primer2
besedilo: »Odgovor: rešitev je $x = 5$.« -/
theorem primer2 (x : ℝ) : 5 * x - 7 = 2 * x + 8 ↔ x = 5 := by
  calc 5 * x - 7 = 2 * x + 8 ↔ 3 * x - 7 = 8 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 3 * x = 15 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 5 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 2, korak 1: na obeh straneh odštejemo 2x: 5x − 7 = 2x + 8 ⇔ 5x − 7 − 2x = 2x + 8 − 2x ⇔ 3x − 7 = 8.
trditev: MAT-OS-8/linearne-enacbe#primer2-korak1
besedilo: »Na obeh straneh odštejemo $2x$, da so členi z $x$ le na levi: $3x - 7 = 8$.« -/
theorem primer2_korak1 (x : ℝ) : (5 * x - 7 = 2 * x + 8 ↔ 5 * x - 7 - 2 * x = 2 * x + 8 - 2 * x) ∧
    (5 * x - 7 - 2 * x = 2 * x + 8 - 2 * x ↔ 3 * x - 7 = 8) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 2, korak 2: na obeh straneh prištejemo 7: 3x − 7 = 8 ⇔ 3x − 7 + 7 = 8 + 7 ⇔ 3x = 15.
trditev: MAT-OS-8/linearne-enacbe#primer2-korak2
besedilo: »Na obeh straneh prištejemo $7$, da je število le na desni: $3x = 15$.« -/
theorem primer2_korak2 (x : ℝ) : (3 * x - 7 = 8 ↔ 3 * x - 7 + 7 = 8 + 7) ∧ (3 * x - 7 + 7 = 8 + 7 ↔ 3 * x = 15) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 2, korak 3: obe strani delimo s 3: 3x = 15 ⇔ 3x/3 = 15/3 ⇔ x = 5.
trditev: MAT-OS-8/linearne-enacbe#primer2-korak3
besedilo: »Obe strani delimo s $3$: $x = 5$.« -/
theorem primer2_korak3 (x : ℝ) : (3 * x = 15 ↔ 3 * x / 3 = 15 / 3) ∧ (3 * x / 3 = 15 / 3 ↔ x = 5) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 2, preizkus: levo 5 · 5 − 7 = 18, desno 2 · 5 + 8 = 18.
trditev: MAT-OS-8/linearne-enacbe#primer2-preizkus
besedilo: »Preizkus: levo $5 \cdot 5 - 7 = 18$, desno $2 \cdot 5 + 8 = 18$.« -/
theorem primer2_preizkus : (5 : ℝ) * 5 - 7 = 18 ∧ (2 : ℝ) * 5 + 8 = 18 := by norm_num

/-! ## Primer 3: kdaj imata izraza enako vrednost -/

/-- Primer 3, nastavek: izraza L(x) = 2(x − 3) − 4 in D(x) = 5x + 2(1 − x) imata enako vrednost natanko za rešitve
enačbe L(x) = D(x); ta množica je {−12}.
trditev: MAT-OS-8/linearne-enacbe#primer3-nastavek
besedilo: »Izraza izenačimo: $2(x - 3) - 4 = 5x + 2(1 - x)$.« -/
theorem primer3_nastavek (L D : ℝ → ℝ) (hL : ∀ x, L x = 2 * (x - 3) - 4) (hD : ∀ x, D x = 5 * x + 2 * (1 - x)) :
    (∀ x, L x = D x ↔ 2 * (x - 3) - 4 = 5 * x + 2 * (1 - x)) ∧ {x | L x = D x} = {-12} := by
  refine ⟨fun x => by rw [hL, hD], Set.ext fun x => ?_⟩
  simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, hL, hD]
  constructor <;> intro h <;> linarith
/-- Predpostavki trditve `primer3_nastavek` se dasta izpolniti (izraza iz lekcije). -/
example := primer3_nastavek (fun x => 2 * (x - 3) - 4) (fun x => 5 * x + 2 * (1 - x)) (fun _ => rfl) (fun _ => rfl)

/-- Primer 3, korak 1 (in Pogoste napake 2): odprava oklepajev: 2(x − 3) − 4 = 2x − 6 − 4 in
5x + 2(1 − x) = 5x + 2 − 2x.
trditev: MAT-OS-8/linearne-enacbe#primer3-oklepaji
besedilo: »Odpravimo oklepaje, vsak člen pomnožimo: $2x - 6 - 4 = 5x + 2 - 2x$.« -/
theorem primer3_oklepaji (x : ℝ) :
    2 * (x - 3) - 4 = 2 * x - 6 - 4 ∧ 5 * x + 2 * (1 - x) = 5 * x + 2 - 2 * x := by
  constructor <;> ring

/-- Primer 3: 2(x − 3) − 4 = 5x + 2(1 − x) ⇔ 2x − 6 − 4 = 5x + 2 − 2x ⇔ 2x − 10 = 3x + 2 ⇔ (−3x)
−x − 10 = 2 ⇔ (+10) −x = 12 ⇔ (· (−1)) x = −12.
trditev: MAT-OS-8/linearne-enacbe#primer3
besedilo: »izraza imata enako vrednost pri $x = -12$« -/
theorem primer3 (x : ℝ) : 2 * (x - 3) - 4 = 5 * x + 2 * (1 - x) ↔ x = -12 := by
  calc 2 * (x - 3) - 4 = 5 * x + 2 * (1 - x) ↔ 2 * x - 6 - 4 = 5 * x + 2 - 2 * x := by
        constructor <;> intro h <;> linarith
    _ ↔ 2 * x - 10 = 3 * x + 2 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ -x - 10 = 2 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ -x = 12 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = -12 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 3, korak 2: podobni členi na vsaki strani: 2x − 6 − 4 = 2x − 10 in 5x + 2 − 2x = 3x + 2.
trditev: MAT-OS-8/linearne-enacbe#primer3-korak2
besedilo: »Na vsaki strani združimo podobne člene: $2x - 10 = 3x + 2$.« -/
theorem primer3_korak2 (x : ℝ) : 2 * x - 6 - 4 = 2 * x - 10 ∧ 5 * x + 2 - 2 * x = 3 * x + 2 ∧
    (2 * x - 6 - 4 = 5 * x + 2 - 2 * x ↔ 2 * x - 10 = 3 * x + 2) := by
  refine ⟨by ring, by ring, ?_⟩; constructor <;> intro h <;> linarith

/-- Primer 3, korak 3: na obeh straneh odštejemo 3x: 2x − 10 = 3x + 2 ⇔ −x − 10 = 2.
trditev: MAT-OS-8/linearne-enacbe#primer3-korak3
besedilo: »Na obeh straneh odštejemo $3x$: $-x - 10 = 2$.« -/
theorem primer3_korak3 (x : ℝ) : (2 * x - 10 = 3 * x + 2 ↔ 2 * x - 10 - 3 * x = 3 * x + 2 - 3 * x) ∧
    (2 * x - 10 - 3 * x = 3 * x + 2 - 3 * x ↔ -x - 10 = 2) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 3, korak 4: na obeh straneh prištejemo 10: −x − 10 = 2 ⇔ −x = 12.
trditev: MAT-OS-8/linearne-enacbe#primer3-korak4
besedilo: »Na obeh straneh prištejemo $10$: $-x = 12$.« -/
theorem primer3_korak4 (x : ℝ) : (-x - 10 = 2 ↔ -x - 10 + 10 = 2 + 10) ∧ (-x - 10 + 10 = 2 + 10 ↔ -x = 12) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 3, korak 5: obe strani pomnožimo z −1: −x = 12 ⇔ (−x) · (−1) = 12 · (−1) ⇔ x = −12.
trditev: MAT-OS-8/linearne-enacbe#primer3-korak5
besedilo: »Obe strani pomnožimo z $-1$, da se znebimo minusa: $x = -12$.« -/
theorem primer3_korak5 (x : ℝ) : (-x = 12 ↔ -x * (-1) = 12 * (-1)) ∧ (-x * (-1) = 12 * (-1) ↔ x = -12) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 3, preizkus: levo 2 · (−12 − 3) − 4 = 2 · (−15) − 4 = −34; desno 5 · (−12) + 2 · (1 − (−12)) =
5 · (−12) + 2 · 13 = −60 + 26 = −34 (oba izraza sta tedaj −34).
trditev: MAT-OS-8/linearne-enacbe#primer3-preizkus
besedilo: »Levo: $2 \cdot (-15) - 4 = -34$. Desno: $5 \cdot (-12) + 2 \cdot 13 = -60 + 26 = -34$.« -/
theorem primer3_preizkus :
    (2 : ℝ) * (-12 - 3) - 4 = -34 ∧ (5 : ℝ) * (-12) + 2 * (1 - (-12)) = -34 := by
  constructor
  · calc (2 : ℝ) * (-12 - 3) - 4 = 2 * (-15) - 4 := by norm_num
      _ = -34 := by norm_num
  · calc (5 : ℝ) * (-12) + 2 * (1 - (-12)) = 5 * (-12) + 2 * 13 := by norm_num
      _ = -60 + 26 := by norm_num
      _ = -34 := by norm_num

/-- Pogoste napake 4: −x = 12 ⇔ x = −12; x = 12 ni rešitev.
trditev: MAT-OS-8/linearne-enacbe#napaka-minus
besedilo: »Rešitev je $x = -12$, ne $x = 12$.« -/
theorem napaka_minus (x : ℝ) : (-x = 12 ↔ x = -12) ∧ -(12 : ℝ) ≠ 12 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Pogoste napake 2: 2(x − 3) = 2x − 6 in ni 2x − 3 (za noben x).
trditev: MAT-OS-8/linearne-enacbe#napaka-oklepaj
besedilo: »$2(x - 3)$ je $2x - 6$, ne $2x - 3$.« -/
theorem napaka_oklepaj (x : ℝ) : 2 * (x - 3) = 2 * x - 6 ∧ 2 * (x - 3) ≠ 2 * x - 3 := by
  refine ⟨by ring, fun h => by linarith⟩

/-- Pogoste napake 1: lažje je najprej odšteti 6 in nato deliti: 3x = 24, x = 8 (24 : 3 = 8).
trditev: MAT-OS-8/linearne-enacbe#napaka-deli
besedilo: »Lažje je najprej odšteti $6$ in šele nato deliti: $3x = 24$, $x = 8$.« -/
theorem napaka_deli (x : ℝ) : (3 * x + 6 = 30 ↔ 3 * x = 24) ∧ (3 * x = 24 ↔ x = 24 / 3) ∧
    (24 : ℝ) / 3 = 8 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    by norm_num⟩

/-! ## Primer 4 – zdaj ti -/

/-- Primer 4: 4(x + 2) = 2x + 20 ⇔ 4x + 8 = 2x + 20 ⇔ (−2x, −8) 2x = 12 ⇔ x = 12 : 2 ⇔ x = 6.
trditev: MAT-OS-8/linearne-enacbe#primer4
besedilo: »$x = 12 : 2 = 6$.« -/
theorem primer4 (x : ℝ) : 4 * (x + 2) = 2 * x + 20 ↔ x = 6 := by
  calc 4 * (x + 2) = 2 * x + 20 ↔ 4 * x + 8 = 2 * x + 20 := by
        constructor <;> intro h <;> linarith
    _ ↔ 2 * x = 12 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 12 / 2 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 6 := by norm_num

/-- Primer 4, korak 1: 4(x + 2) = 4x + 8, zato je enačba 4x + 8 = 2x + 20.
trditev: MAT-OS-8/linearne-enacbe#primer4-korak1
besedilo: »Odpravimo oklepaj: $4x + 8 = 2x + 20$.« -/
theorem primer4_korak1 (x : ℝ) : 4 * (x + 2) = 4 * x + 8 ∧ (4 * (x + 2) = 2 * x + 20 ↔ 4 * x + 8 = 2 * x + 20) := by
  refine ⟨by ring, ?_⟩; constructor <;> intro h <;> linarith

/-- Primer 4, korak 2: na obeh straneh odštejemo 2x in 8: 4x + 8 = 2x + 20 ⇔ 2x = 12.
trditev: MAT-OS-8/linearne-enacbe#primer4-korak2
besedilo: »Na obeh straneh odštejemo $2x$ in $8$: $2x = 12$.« -/
theorem primer4_korak2 (x : ℝ) : (4 * x + 8 = 2 * x + 20 ↔ 4 * x + 8 - 2 * x - 8 = 2 * x + 20 - 2 * x - 8) ∧
    (4 * x + 8 - 2 * x - 8 = 2 * x + 20 - 2 * x - 8 ↔ 2 * x = 12) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 4, preizkus: levo 4 · (6 + 2) = 32, desno 2 · 6 + 20 = 32.
trditev: MAT-OS-8/linearne-enacbe#primer4-preizkus
besedilo: »Preizkus: levo $4 \cdot (6 + 2) = 32$, desno $2 \cdot 6 + 20 = 32$.« -/
theorem primer4_preizkus : (4 : ℝ) * (6 + 2) = 32 ∧ (2 : ℝ) * 6 + 20 = 32 := by norm_num

/-! ## Drugače: Kot zgodba -/

/-- Kot zgodba: 2x + 5 = x + 9 ⇔ (vzamemo nahrbtnik) x + 5 = 9 ⇔ (vzamemo 5 uteži) x = 4.
trditev: MAT-OS-8/linearne-enacbe#zgodba
besedilo: »V jeziku enačb je to $2x + 5 = x + 9$, nato $x + 5 = 9$ in nazadnje $x = 4$.« -/
theorem zgodba (x : ℝ) : 2 * x + 5 = x + 9 ↔ x = 4 := by
  calc 2 * x + 5 = x + 9 ↔ x + 5 = 9 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 4 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Kot zgodba, preizkus: levo 2 · 4 + 5 = 13, desno 4 + 9 = 13.
trditev: MAT-OS-8/linearne-enacbe#zgodba-preizkus
besedilo: »Za preizkus je Mina vse vrnila nazaj: levo $2 \cdot 4 + 5 = 13$, desno $4 + 9 = 13$.« -/
theorem zgodba_preizkus : (2 : ℝ) * 4 + 5 = 13 ∧ (4 : ℝ) + 9 = 13 := by norm_num

/-- Kot zgodba: če uteži vzamemo le z ene sklede, ravnovesje ni ohranjeno: x + 5 = 9 in x = 9 nista hkrati
mogoči (pri x = 4 je 4 ≠ 9).
trditev: MAT-OS-8/linearne-enacbe#zgodba-ena-skleda
besedilo: »Če bi uteži vzela le z ene sklede, bi se tehtnica nagnila.« -/
theorem zgodba_ena_skleda (x : ℝ) (h : x + 5 = 9) : x ≠ 9 := by
  intro hx; rw [hx] at h; norm_num at h

/-- Predpostavka `zgodba_ena_skleda` se da izpolniti (x = 4). -/
example := zgodba_ena_skleda 4 (by norm_num)

/-! ## Drugače: Korak za korakom s številkami -/

/-- Korak za korakom, koraki 1–4: x/2 + 3 = x/4 + 5 ⇔ (· 4) 4 · (x/2) + 4 · 3 = 4 · (x/4) + 4 · 5 ⇔
2x + 12 = x + 20 ⇔ (−x) x + 12 = 20 ⇔ (−12) x = 8.
trditev: MAT-OS-8/linearne-enacbe#korak-za-korakom
besedilo: »| 4 | Odštejemo $12$ na obeh straneh | $x = 8$ |« -/
theorem korak_za_korakom (x : ℝ) : x / 2 + 3 = x / 4 + 5 ↔ x = 8 := by
  calc x / 2 + 3 = x / 4 + 5 ↔ 4 * (x / 2) + 4 * 3 = 4 * (x / 4) + 4 * 5 :=
        ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 2 * x + 12 = x + 20 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x + 12 = 20 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 8 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Korak za korakom, korak 1: obe strani pomnožimo s 4 (pomnožiti moramo vsak člen).
trditev: MAT-OS-8/linearne-enacbe#korak1
besedilo: »| 1 | Odpravimo ulomke: obe strani pomnožimo s $4$ (skupni imenovalec) | $4 \cdot \dfrac{x}{2} + 4 \cdot 3 = 4 \cdot \dfrac{x}{4} + 4 \cdot 5$ |« -/
theorem korak1 (x : ℝ) : x / 2 + 3 = x / 4 + 5 ↔ 4 * (x / 2) + 4 * 3 = 4 * (x / 4) + 4 * 5 := by
  rw [← mul_add, ← mul_add]; exact (mul_right_inj' (by norm_num)).symm

/-- Korak za korakom, korak 2: 4 · x/2 + 4 · 3 = 2x + 12 in 4 · x/4 + 4 · 5 = x + 20.
trditev: MAT-OS-8/linearne-enacbe#korak2
besedilo: »| 2 | Izračunamo | $2x + 12 = x + 20$ |« -/
theorem korak2 (x : ℝ) : 4 * (x / 2) + 4 * 3 = 2 * x + 12 ∧ 4 * (x / 4) + 4 * 5 = x + 20 ∧
    (4 * (x / 2) + 4 * 3 = 4 * (x / 4) + 4 * 5 ↔ 2 * x + 12 = x + 20) := by
  have h1 : 4 * (x / 2) + 4 * 3 = 2 * x + 12 := by ring
  have h2 : 4 * (x / 4) + 4 * 5 = x + 20 := by ring
  exact ⟨h1, h2, by rw [h1, h2]⟩

/-- Korak za korakom, korak 3: na obeh straneh odštejemo x: 2x + 12 = x + 20 ⇔ x + 12 = 20.
trditev: MAT-OS-8/linearne-enacbe#korak3
besedilo: »| 3 | Odštejemo $x$ na obeh straneh | $x + 12 = 20$ |« -/
theorem korak3 (x : ℝ) : (2 * x + 12 = x + 20 ↔ 2 * x + 12 - x = x + 20 - x) ∧
    (2 * x + 12 - x = x + 20 - x ↔ x + 12 = 20) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Korak za korakom, korak 5: leva stran x/2 + 3 pri x = 8 je 8/2 + 3 = 4 + 3 = 7.
trditev: MAT-OS-8/linearne-enacbe#korak5-leva
besedilo: »| 5 | Preizkus, leva stran | $\dfrac{8}{2} + 3 = 4 + 3 = 7$ |« -/
theorem korak5_leva : (fun x : ℝ => x / 2 + 3) 8 = 8 / 2 + 3 ∧ (8 : ℝ) / 2 + 3 = 4 + 3 ∧ (4 : ℝ) + 3 = 7 := by norm_num

/-- Korak za korakom, korak 6: desna stran x/4 + 5 pri x = 8 je 8/4 + 5 = 2 + 5 = 7.
trditev: MAT-OS-8/linearne-enacbe#korak6-desna
besedilo: »| 6 | Preizkus, desna stran | $\dfrac{8}{4} + 5 = 2 + 5 = 7$ |« -/
theorem korak6_desna : (fun x : ℝ => x / 4 + 5) 8 = 8 / 4 + 5 ∧ (8 : ℝ) / 4 + 5 = 2 + 5 ∧ (2 : ℝ) + 5 = 7 := by norm_num

/-- Korak za korakom, sklep: pri x = 8 sta obe strani 7, zato je 8 rešitev (in edina).
trditev: MAT-OS-8/linearne-enacbe#obe-strani-7
besedilo: »Obe strani sta $7$, zato je $x = 8$ rešitev.« -/
theorem obe_strani_7 : ((8 : ℝ) / 2 + 3 = 7 ∧ (8 : ℝ) / 4 + 5 = 7) ∧ {x : ℝ | x / 2 + 3 = x / 4 + 5} = {8} :=
  ⟨by norm_num, Set.ext fun x => korak_za_korakom x⟩

/-- Korak za korakom, koraka 5–6 (preizkus): 8/2 + 3 = 4 + 3 = 7 in 8/4 + 5 = 2 + 5 = 7.
trditev: MAT-OS-8/linearne-enacbe#korak-za-korakom-preizkus
besedilo: »| 5 | Preizkus, leva stran | $\dfrac{8}{2} + 3 = 4 + 3 = 7$ | | 6 | Preizkus, desna stran | $\dfrac{8}{4} + 5 = 2 + 5 = 7$ |« -/
theorem korak_za_korakom_preizkus : (8 : ℝ) / 2 + 3 = 7 ∧ (8 : ℝ) / 4 + 5 = 7 := by
  constructor
  · calc (8 : ℝ) / 2 + 3 = 4 + 3 := by norm_num
      _ = 7 := by norm_num
  · calc (8 : ℝ) / 4 + 5 = 2 + 5 := by norm_num
      _ = 7 := by norm_num

/-! ## Drugače: Bolj natančno: splošna enačba -/

/-- Bolj natančno: za a ≠ 0 je ax + b = c ⇔ (−b) ax = c − b ⇔ (: a) x = (c − b)/a.
trditev: MAT-OS-8/linearne-enacbe#splosna
besedilo: »Splošna enačba $ax + b = c$ za $a \ne 0$: odštejemo $b$ in dobimo $ax = c - b$, nato delimo z $a$: $$x = \frac{c - b}{a}$$« -/
theorem splosna (a b c x : ℝ) (ha : a ≠ 0) : a * x + b = c ↔ x = (c - b) / a := by
  calc a * x + b = c ↔ a * x = c - b := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = (c - b) / a := by
      rw [eq_div_iff ha, mul_comm]

/-- Predpostavka `splosna` se da izpolniti (a = 3). -/
example := splosna 3 6 30 8 (by norm_num)

/-- Bolj natančno, koraka splošne enačbe pri a ≠ 0: ax + b = c ⇔ ax = c − b in ax = c − b ⇔ ax/a = (c − b)/a, ax/a = x.
trditev: MAT-OS-8/linearne-enacbe#splosna-koraka
besedilo: »Splošna enačba $ax + b = c$ za $a \ne 0$: odštejemo $b$ in dobimo $ax = c - b$, nato delimo z $a$:« -/
theorem splosna_koraka (a b c x : ℝ) (ha : a ≠ 0) : (a * x + b = c ↔ a * x = c - b) ∧
    (a * x = c - b ↔ a * x / a = (c - b) / a) ∧ a * x / a = x :=
  ⟨eq_sub_iff_add_eq.symm, (div_left_inj₀ ha).symm, mul_div_cancel_left₀ x ha⟩
/-- Predpostavka trditve `splosna_koraka` se da izpolniti (3x + 6 = 30, x = 8). -/
example := splosna_koraka 3 6 30 8 (by norm_num)

/-- Bolj natančno, obrazec: za a ≠ 0 ima ax + b = c natanko eno rešitev, x = (c − b)/a.
trditev: MAT-OS-8/linearne-enacbe#splosna-obrazec
besedilo: »$$x = \frac{c - b}{a}$$« -/
theorem splosna_obrazec (a b c : ℝ) (ha : a ≠ 0) : {x : ℝ | a * x + b = c} = {(c - b) / a} :=
  Set.ext fun x => splosna a b c x ha
/-- Predpostavka trditve `splosna_obrazec` se da izpolniti (3x + 6 = 30). -/
example := splosna_obrazec 3 6 30 (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: podobna člena 5x in 2x se združita: 5x − 2x = (5 − 2)x = 3x za vsak x.
trditev: MAT-OS-8/linearne-enacbe#preveri1-podobni
besedilo: »na primer $5x - 2x = 3x$« -/
theorem preveri1_podobni (x : ℝ) : 5 * x - 2 * x = (5 - 2) * x ∧ 5 * x - 2 * x = 3 * x := ⟨by ring, by ring⟩

/-- Preveri se 2: 2(x + 1) + x = 14 ⇔ 2x + 2 + x = 14 ⇔ 3x + 2 = 14 ⇔ 3x = 12 ⇔ x = 4.
trditev: MAT-OS-8/linearne-enacbe#preveri2
besedilo: »$2x + 2 + x = 14$, $3x + 2 = 14$, $3x = 12$, $x = 4$.« -/
theorem preveri2 (x : ℝ) : 2 * (x + 1) + x = 14 ↔ x = 4 := by
  calc 2 * (x + 1) + x = 14 ↔ 2 * x + 2 + x = 14 := by constructor <;> intro h <;> linarith
    _ ↔ 3 * x + 2 = 14 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ 3 * x = 12 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 4 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Preveri se 2, preizkus: 2 · (4 + 1) + 4 = 14.
trditev: MAT-OS-8/linearne-enacbe#preveri2-preizkus
besedilo: »Preizkus: $2 \cdot (4 + 1) + 4 = 14$.« -/
theorem preveri2_preizkus : (2 : ℝ) * (4 + 1) + 4 = 14 := by norm_num

/-- Preveri se 3: 2x + 4 = 2x + 9 ⇔ (−2x) 4 = 9, kar ne drži: enačba nima rešitve (tudi x = 0 ni rešitev).
trditev: MAT-OS-8/linearne-enacbe#preveri3
besedilo: »Po odštevanju $2x$ ostane $4 = 9$. Ta enakost ne drži za noben $x$, zato enačba nima rešitve.« -/
theorem preveri3 (x : ℝ) : (2 * x + 4 = 2 * x + 9 ↔ (4 : ℝ) = 9) ∧ 2 * x + 4 ≠ 2 * x + 9 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, fun h => by linarith⟩

/-- Preveri se 3, napačni odgovor x = 0: ko x izgine, sklep x = 0 ni upravičen: enačbe 2x + 4 = 2x + 9 število 0 ne reši,
pri resnični enakosti pa je rešitev vsako število, ne le 0.
trditev: MAT-OS-8/linearne-enacbe#preveri3-ne-nic
besedilo: »Ko $x$ izgine, ne smeš sklepati, da je $x = 0$.« -/
theorem preveri3_ne_nic : (2 : ℝ) * 0 + 4 ≠ 2 * 0 + 9 ∧ ∀ a b d : ℝ,
    ¬ ∀ x : ℝ, a * x + b = a * x + d ↔ x = 0 := by
  refine ⟨by norm_num, fun a b d h => ?_⟩
  have h0 := (h 0).2 rfl
  have h1 := (h 1).1 (by linarith)
  norm_num at h1

/-- Preveri se 3, napačni odgovor »neskončno mnogo«: 4 = 9 ni resnično; neskončno mnogo rešitev ima enačba, pri kateri ostane
4 = 4, npr. 2x + 4 = 2x + 4.
trditev: MAT-OS-8/linearne-enacbe#preveri3-ne-neskoncno
besedilo: »$4 = 9$ ni resnično. Neskončno mnogo rešitev bi bilo pri enakosti, kot je $4 = 4$.« -/
theorem preveri3_ne_neskoncno : (4 : ℝ) ≠ 9 ∧ {x : ℝ | 2 * x + 4 = 2 * x + 9} = ∅ ∧
    {x : ℝ | 2 * x + 4 = 2 * x + 4}.Infinite :=
  ⟨by norm_num, neresnicna_enakost.1 2 4 9 (by norm_num), (resnicna_enakost.1 2 4 4 rfl).2⟩

/-- Preveri se 4: 4x − 9 = 11 ⇔ (+9) 4x = 20 ⇔ (: 4) x = 5.
trditev: MAT-OS-8/linearne-enacbe#preveri4
besedilo: »Na obeh straneh prištejemo $9$: $4x = 20$, nato delimo s $4$: $x = 5$.« -/
theorem preveri4 (x : ℝ) : 4 * x - 9 = 11 ↔ x = 5 := by
  calc 4 * x - 9 = 11 ↔ 4 * x = 20 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 5 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Preveri se 4: preizkus 4 · 5 − 9 = 11; napačni odgovori 1/2, 20, −5 niso rešitve (−5 dobiš, če obema
številoma daš napačen predznak: 4x = −11 − 9 = −20, x = −20 : 4 = −5).
trditev: MAT-OS-8/linearne-enacbe#preveri4-preizkus
besedilo: »Preizkus: $4 \cdot 5 - 9 = 11$.« -/
theorem preveri4_preizkus :
    (4 : ℝ) * 5 - 9 = 11 ∧ (4 : ℝ) * (1 / 2) - 9 ≠ 11 ∧ (4 : ℝ) * 20 - 9 ≠ 11 ∧ (4 : ℝ) * (-5) - 9 ≠ 11 ∧
      (-11 : ℝ) - 9 = -20 ∧ (-20 : ℝ) / 4 = -5 := by
  norm_num

/-- Preveri se 4, napačni odgovor 1/2: če 9 odštejemo le na desni, dobimo 4x = 11 − 9 = 2, torej x = 1/2, ki enačbe
4x − 9 = 11 ne reši; pravilno prištejemo 9 na obeh straneh.
trditev: MAT-OS-8/linearne-enacbe#preveri4-pol
besedilo: »$9$ si odštel namesto prištel: $4x = 11 - 9 = 2$. Na obeh straneh moraš prišteti $9$.« -/
theorem preveri4_pol : (∀ x : ℝ, 4 * x = 11 - 9 ↔ x = 1 / 2) ∧ (11 : ℝ) - 9 = 2 ∧ (4 : ℝ) * (1 / 2) - 9 ≠ 11 ∧
    ∀ x : ℝ, 4 * x - 9 = 11 ↔ 4 * x = 11 + 9 := by
  refine ⟨fun x => ?_, by norm_num, by norm_num, fun x => ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Preveri se 4, napačni odgovor −5: 4x = −11 − 9 = −20 da x = −5, kar enačbe 4x − 9 = 11 ne reši; pravilno prištejemo 9
na obeh straneh: 4x = 11 + 9.
trditev: MAT-OS-8/linearne-enacbe#preveri4-minus5
besedilo: »Obema številoma si dal napačen predznak: $4x = -11 - 9 = -20$. Na obeh straneh moraš prišteti $9$.« -/
theorem preveri4_minus5 : (∀ x : ℝ, 4 * x = -11 - 9 ↔ x = -5) ∧ (-11 : ℝ) - 9 = -20 ∧ (4 : ℝ) * (-5) - 9 ≠ 11 ∧
    ∀ x : ℝ, 4 * x - 9 = 11 ↔ 4 * x = 11 + 9 := by
  refine ⟨fun x => ?_, by norm_num, by norm_num, fun x => ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Preveri se 5: 2(x − 3) = x + 4 ⇔ 2x − 6 = x + 4 ⇔ (−x) x − 6 = 4 ⇔ (+6) x = 10.
trditev: MAT-OS-8/linearne-enacbe#preveri5
besedilo: »$2x - 6 = x + 4$; odštejemo $x$: $x - 6 = 4$; prištejemo $6$: $x = 10$.« -/
theorem preveri5 (x : ℝ) : 2 * (x - 3) = x + 4 ↔ x = 10 := by
  calc 2 * (x - 3) = x + 4 ↔ 2 * x - 6 = x + 4 := by constructor <;> intro h <;> linarith
    _ ↔ x - 6 = 4 := ⟨fun h => by linarith, fun h => by linarith⟩
    _ ↔ x = 10 := ⟨fun h => by linarith, fun h => by linarith⟩

/-- Preveri se 5: preizkus 2 · (10 − 3) = 14 in 10 + 4 = 14; napačni odgovori 7, −2, 10/3 niso rešitve.
trditev: MAT-OS-8/linearne-enacbe#preveri5-preizkus
besedilo: »Preizkus: $2 \cdot (10 - 3) = 14$ in $10 + 4 = 14$.« -/
theorem preveri5_preizkus :
    (2 : ℝ) * (10 - 3) = 14 ∧ (10 : ℝ) + 4 = 14 ∧ (2 : ℝ) * (7 - 3) ≠ 7 + 4 ∧
      (2 : ℝ) * (-2 - 3) ≠ -2 + 4 ∧ (2 : ℝ) * (10 / 3 - 3) ≠ 10 / 3 + 4 := by
  norm_num

/-- Preveri se 5, napačni odgovor 7: iz 2x − 3 = x + 4 dobimo x = 7, ki enačbe 2(x − 3) = x + 4 ne reši; pravilno je
2(x − 3) = 2x − 6.
trditev: MAT-OS-8/linearne-enacbe#preveri5-oklepaj
besedilo: »Oklepaja nisi zmnožil do konca: $2x - 3 = x + 4$. Pravilno je $2x - 6$.« -/
theorem preveri5_oklepaj : (∀ x : ℝ, 2 * x - 3 = x + 4 ↔ x = 7) ∧ (2 : ℝ) * (7 - 3) ≠ 7 + 4 ∧
    ∀ x : ℝ, 2 * (x - 3) = 2 * x - 6 := by
  refine ⟨fun x => ?_, by norm_num, fun x => by ring⟩; constructor <;> intro h <;> linarith

/-- Preveri se 5, napačni odgovor −2: iz x − 6 = 4 brez spremembe predznaka nastane x = 4 − 6 = −2, ki ni rešitev; pravilno
prištejemo 6 na obeh straneh: x = 4 + 6.
trditev: MAT-OS-8/linearne-enacbe#preveri5-predznak
besedilo: »$6$ si prenesel brez spremembe predznaka: $x = 4 - 6$. Na obeh straneh moraš prišteti $6$.« -/
theorem preveri5_predznak : (4 : ℝ) - 6 = -2 ∧ (2 : ℝ) * (-2 - 3) ≠ -2 + 4 ∧
    ∀ x : ℝ, (2 * (x - 3) = x + 4 ↔ x - 6 = 4) ∧ (x - 6 = 4 ↔ x = 4 + 6) := by
  refine ⟨by norm_num, by norm_num, fun x => ⟨?_, ?_⟩⟩ <;> constructor <;> intro h <;> linarith

/-- Preveri se 5, napačni odgovor 10/3: 2x + x = 10 da x = 10/3, ki ni rešitev; pravilno na obeh straneh odštejemo x:
2x − x = 10.
trditev: MAT-OS-8/linearne-enacbe#preveri5-clen-x
besedilo: »Člen $x$ si prenesel z napačnim predznakom: $2x + x = 10$. Na obeh straneh moraš odšteti $x$.« -/
theorem preveri5_clen_x : (∀ x : ℝ, 2 * x + x = 10 ↔ x = 10 / 3) ∧ (2 : ℝ) * (10 / 3 - 3) ≠ 10 / 3 + 4 ∧
    ∀ x : ℝ, 2 * (x - 3) = x + 4 ↔ 2 * x - x = 10 := by
  refine ⟨fun x => ?_, by norm_num, fun x => ?_⟩ <;> constructor <;> intro h <;> linarith

end Evklid.Lekcije.MAT_OS_8.LinearneEnacbe
