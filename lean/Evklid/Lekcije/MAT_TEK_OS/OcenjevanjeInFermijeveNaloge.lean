/-
vir: content/lessons/MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge.md
sha256: b83a4967e20e7359a2ae84eced845d512db7d4e52d8ebf5026769eb4dbca5a96
Model: vse količine so racionalna števila; cene v evrih, enote so izpuščene, pretvorbe so faktorji (masa v gramih, dolžina v
milimetrih, denar v centih). Zaokroževanje navzgor/navzdol na korak k je k·⌈x/k⌉ oziroma k·⌊x/k⌋; zaokroževanje na eno veljavno
števko je zaokroževanje na najbližji večkratnik potence 10ᵉ, kjer je 10ᵉ ≤ x < 10ᵉ⁺¹. Znanstveni zapis je x = a·10ⁿ, 1 ≤ a < 10,
n celo. »Približno« je povsod izraženo z izrecno mejo napake.
Ni v Leanu: zgodba, simulaciji, ocene iz izkušenj (masa jabolka, cena kruha, podatki o Sloveniji so predpostavke nalog),
navodila za Fermijeve naloge in izbiro enote, »napake se delno izničijo« kot izkušnja, »rezultat ne more biti natančnejši od
podatka«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.OcenjevanjeInFermijeveNaloge

/-- Zaokroževanje navzgor na večkratnik koraka k. -/
def navzgor (k x : ℚ) : ℚ := k * ⌈x / k⌉

/-- Zaokroževanje navzdol na večkratnik koraka k. -/
def navzdol (k x : ℚ) : ℚ := k * ⌊x / k⌋

/-- Cene v Tinini košarici: mleko dvakrat, kruh, sir, jabolka, kava, testenine. -/
def cene : List ℚ := [1.19, 1.19, 2.35, 4.79, 2.89, 3.49, 1.45]

/-- Cene iz tretjega vprašanja: 11 izdelkov, navzdol na pol evra zaokrožena vsota je 16,5. -/
def TinaNavzdol (l : List ℚ) : Prop := l.length = 11 ∧ (l.map (navzdol 0.5)).sum = 16.5

/-- y je pozitivno število x, zaokroženo na eno veljavno števko. -/
def EnaStevka (x y : ℚ) : Prop := ∃ e : ℤ, (10 : ℚ) ^ e ≤ x ∧ x < 10 ^ (e + 1) ∧ y = round (x / 10 ^ e) * 10 ^ e

/-- a · 10ⁿ je znanstveni zapis števila x. -/
def Znanstveni (x a : ℚ) (n : ℤ) : Prop := 1 ≤ a ∧ a < 10 ∧ x = a * 10 ^ n

/-- Enote mase v gramih, dolžine v milimetrih, denarja v centih. -/
def gram : ℚ := 1
/-- Kilogram v gramih. -/
def kilogram : ℚ := 10 ^ 3
/-- Tona v gramih. -/
def tona : ℚ := 10 ^ 6
/-- Milimeter. -/
def milimeter : ℚ := 1
/-- Meter v milimetrih. -/
def meter : ℚ := 10 ^ 3
/-- Kilometer v milimetrih. -/
def kilometer : ℚ := 10 ^ 6
/-- Cent. -/
def cent : ℚ := 1
/-- Evro v centih. -/
def evro : ℚ := 100

/-! ## Pomožne trditve -/

/-- Pomožno: zaokrožena vrednost navzdol ≤ prava ≤ navzgor.
pomozno -/
theorem meji {k : ℚ} (hk : 0 < k) (x : ℚ) : navzdol k x ≤ x ∧ x ≤ navzgor k x := by
  unfold navzdol navzgor
  constructor
  · have := Int.floor_le (x / k)
    rwa [le_div_iff₀ hk, mul_comm] at this
  · have := Int.le_ceil (x / k)
    rwa [div_le_iff₀ hk, mul_comm] at this

/-- Pomožno: enako za vsoto poljubnega seznama cen.
pomozno -/
theorem meji_vsote {k : ℚ} (hk : 0 < k) (l : List ℚ) :
    (l.map (navzdol k)).sum ≤ l.sum ∧ l.sum ≤ (l.map (navzgor k)).sum := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.map_cons, List.sum_cons]
    exact ⟨add_le_add (meji hk x).1 ih.1, add_le_add (meji hk x).2 ih.2⟩

/-- Pomožno: vsaka cena je manjša od navzdol zaokrožene za manj kot k, zato je prava vsota n cen (n ≥ 1) manjša od vsote navzdol + n·k.
pomozno -/
theorem vsota_pod {k : ℚ} (hk : 0 < k) (l : List ℚ) (hl : l ≠ []) :
    l.sum < (l.map (navzdol k)).sum + l.length * k := by
  have h1 : ∀ x : ℚ, x < navzdol k x + k := fun x => by
    have h := Int.lt_floor_add_one (x / k)
    rw [div_lt_iff₀ hk] at h
    unfold navzdol; linarith
  induction l with
  | nil => exact (hl rfl).elim
  | cons x l ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    push_cast
    rcases eq_or_ne l [] with rfl | h
    · simpa using h1 x
    · linarith [h1 x, ih h]

/-- Pomožno: deljenje s številom med 0 in 1 poveča pozitivno število.
pomozno -/
theorem deljenje_poveca {a d : ℚ} (ha : 0 < a) (h0 : 0 < d) (h1 : d < 1) : a < a / d := by
  rw [lt_div_iff₀ h0]; nlinarith

/-- Pomožno: potenca 10ⁿ iz znanstvenega zapisa omeji število.
pomozno -/
theorem red_velikosti {x a : ℚ} {n : ℤ} (h : Znanstveni x a n) : (10 : ℚ) ^ n ≤ x ∧ x < 10 ^ (n + 1) := by
  obtain ⟨h1, h2, rfl⟩ := h
  have hp : (0 : ℚ) < 10 ^ n := by positivity
  rw [zpow_add_one₀ (by norm_num)]
  constructor <;> nlinarith

/-- Pomožno: množenje z 10ᵐ poveča eksponent za m.
pomozno -/
theorem dvigalo {x a : ℚ} {n : ℤ} (h : Znanstveni x a n) (m : ℤ) : Znanstveni (x * 10 ^ m) a (n + m) := by
  obtain ⟨h1, h2, rfl⟩ := h
  exact ⟨h1, h2, by rw [zpow_add₀ (by norm_num)]; ring⟩

/-! ## Razlaga: Tinin račun -/

/-- Tina, groba ocena: vsaka cena navzgor na cel evro, vsota 21 > 20; ker je bila vsaka cena povečana, je prava vsota manjša od 21.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#cel-evro
besedilo: »Tina najprej poskusi grobo in vsako ceno zaokroži navzgor na cel evro: $2 + 2 + 3 + 5 + 3 + 4 + 2 = 21$. Dobi $21$ €, kar je več kot $20$ €. Odgovora pa še ne pozna: vsako ceno je povečala, zato je prava vsota lahko manjša.« -/
theorem cel_evro : cene.map (navzgor 1) = [2, 2, 3, 5, 3, 4, 2] ∧ (2 + 2 + 3 + 5 + 3 + 4 + 2 : ℚ) = 21 ∧ (20 : ℚ) < 21 ∧
    (∀ c ∈ cene, c < navzgor 1 c) ∧ cene.sum < 21 := by
  norm_num [cene, navzgor]

example := cel_evro.2.2.2.1 2.35 (by norm_num [cene])

/-- Tina, finejša ocena: navzgor na pol evra, vsota 18,5; vsaka cena je ≤ zaokroženi, zato je prava vsota ≤ 18,5 ≤ 20; natančno 17,35.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#pol-evra
besedilo: »Zato zaokroži bolj fino, navzgor na pol evra: $1{,}5 + 1{,}5 + 2{,}5 + 5 + 3 + 3{,}5 + 1{,}5 = 18{,}5$. Vsaka cena je manjša ali enaka svojemu zaokroženemu znesku. Prava vsota je zato največ $18{,}5$ €, in denarja je **zagotovo dovolj**. Natančna vsota je $17{,}35$ €.« -/
theorem pol_evra : cene.map (navzgor 0.5) = [1.5, 1.5, 2.5, 5, 3, 3.5, 1.5] ∧
    (1.5 + 1.5 + 2.5 + 5 + 3 + 3.5 + 1.5 : ℚ) = 18.5 ∧ (∀ c ∈ cene, c ≤ navzgor 0.5 c) ∧ cene.sum ≤ 18.5 ∧
    (18.5 : ℚ) ≤ 20 ∧ cene.sum = 17.35 := by
  refine ⟨by norm_num [cene, navzgor], by norm_num, fun c _ => (meji (by norm_num) c).2, ?_, by norm_num, ?_⟩ <;>
    norm_num [cene]

example := pol_evra.2.2.1 2.35 (by norm_num [cene])

/-- Pravilo 1: za vsak seznam cen je vsota navzgor zaokroženih zgornja, navzdol zaokroženih spodnja meja; če zgornja meja ne
preseže zneska D, ga tudi prava vsota ne.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#pravilo-meji
besedilo: »Če pri vsoti vse zaokrožiš navzgor, dobiš **zgornjo mejo**: prava vrednost ni večja od nje. Če vse zaokrožiš navzdol, dobiš **spodnjo mejo**. Pri vprašanju »ali je dovolj« potrebuješ zgornjo mejo. Če je ta pod zneskom v denarnici, si varen.« -/
theorem pravilo_meji {k : ℚ} (hk : 0 < k) (l : List ℚ) (D : ℚ) :
    l.sum ≤ (l.map (navzgor k)).sum ∧ (l.map (navzdol k)).sum ≤ l.sum ∧ ((l.map (navzgor k)).sum < D → l.sum < D) :=
  ⟨(meji_vsote hk l).2, (meji_vsote hk l).1, fun h => (meji_vsote hk l).2.trans_lt h⟩

example := (pravilo_meji (k := 1) (by norm_num) [1.19] 3).2.2 (by norm_num [navzgor])

/-- Pravilo 3: 0,49 = 49 · 10⁻² (dvomestno 49), 397 je trimestno; na eno veljavno števko sta 0,5 in 400.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#veljavne-stevke
besedilo: »Število $0{,}49$ ima dve veljavni števki, $397$ tri. Ko ju zaokrožiš na eno veljavno števko, na $0{,}5$ in $400$« -/
theorem veljavne_stevke : (0.49 : ℚ) = (49 : ℕ) * 10 ^ (-2 : ℤ) ∧ (Nat.digits 10 49).length = 2 ∧
    (Nat.digits 10 397).length = 3 ∧ EnaStevka 0.49 0.5 ∧ EnaStevka 397 400 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ⟨-1, ?_⟩, ⟨2, ?_⟩⟩ <;> norm_num [round_eq]

/-- Razlaga (premisli), orehi: ker je 0,24 < 1, je cena kilograma večja od 3,89; faktor 1 : 0,24 je približno 4 (napaka pod 0,2);
4 : 0,25 = 16; deljenje s številom med 0 in 1 poveča vsako pozitivno število.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#orehi
besedilo: »Več, ker je $0{,}24$ kg manj kot kilogram, in sicer približno 4-krat, ker je to skoraj četrt kilograma. Ocena: $4 : 0{,}25 = 16$ € za kilogram. Deljenje s številom med $0$ in $1$ rezultat poveča.« -/
theorem orehi {a d : ℚ} (ha : 0 < a) (h0 : 0 < d) (h1 : d < 1) : (0.24 : ℚ) < 1 ∧ (3.89 : ℚ) < 3.89 / 0.24 ∧
    |(3.89 / 0.24 : ℚ) / 3.89 - 4| < 0.2 ∧ |(0.24 : ℚ) - 1 / 4| ≤ 0.01 ∧ (4 / 0.25 : ℚ) = 16 ∧ a < a / d := by
  refine ⟨by norm_num, by norm_num, ?_, ?_, by norm_num, deljenje_poveca ha h0 h1⟩ <;> norm_num [abs_of_pos, abs_of_neg]

example := orehi (a := 4) (d := 0.25) (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga: red velikosti -/

/-- Znanstveni zapis: 230 000 000 = 2,3 · 10⁸ in 3500 = 3,5 · 10³; potenca 10ⁿ omeji število: 10ⁿ ≤ x < 10ⁿ⁺¹.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#znanstveni-zapis
besedilo: »Red velikosti najlepše vidiš v **znanstvenem zapisu** $a \cdot 10^n$, kjer je $1 \le a < 10$ in je $n$ celo število. Tako je $230\,000\,000 = 2{,}3 \cdot 10^8$ in $3500 = 3{,}5 \cdot 10^3$. Potenca $10^n$ pove red velikosti« -/
theorem znanstveni_zapis {x a : ℚ} {n : ℤ} (h : Znanstveni x a n) : Znanstveni 230000000 2.3 8 ∧ Znanstveni 3500 3.5 3 ∧
    (10 : ℚ) ^ n ≤ x ∧ x < 10 ^ (n + 1) := by
  refine ⟨?_, ?_, red_velikosti h⟩ <;> norm_num [Znanstveni]

example := znanstveni_zapis (x := 3500) (a := 3.5) (n := 3) (by norm_num [Znanstveni])

/-- Množenje: eksponenti se seštejejo, 10³ · 10⁵ = 10⁸.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#eksponenti
besedilo: »Pri množenju se eksponenti seštejejo: $10^3 \cdot 10^5 = 10^8$.« -/
theorem eksponenti (m n : ℤ) : (10 : ℚ) ^ m * 10 ^ n = 10 ^ (m + n) ∧ (10 : ℚ) ^ 3 * 10 ^ 5 = 10 ^ 8 :=
  ⟨(zpow_add₀ (by norm_num) m n).symm, by norm_num⟩

/-- Množenje z 10: isti a, eksponent zraste za 1.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#krat-deset
besedilo: »kako se ob množenju z $10$ decimalna vejica premakne za eno mesto, eksponent pa zraste za $1$.« -/
theorem krat_deset {x a : ℚ} {n : ℤ} (h : Znanstveni x a n) : Znanstveni (x * 10) a (n + 1) := by
  simpa using dvigalo h 1

example := krat_deset (x := 3500) (a := 3.5) (n := 3) (by norm_num [Znanstveni])

/-- Razlaga (premisli): napaki 2 in 1/2 se izničita; dve napaki 2 dasta faktor 4, rezultat je kvečjemu en red višje; napaka 10
premakne eksponent rezultata (x = u·v) natanko za 1.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#napake-verige
besedilo: »V prvem primeru se napaki izničita, ker je $2 \cdot \dfrac{1}{2} = 1$. V drugem je rezultat $4$-krat prevelik, kar je še vedno blizu pravega reda velikosti. Ena sama ocena, zgrešena za faktor $10$, pa rezultat premakne za cel red velikosti.« -/
theorem napake_verige {u v a : ℚ} {n : ℤ} (h : Znanstveni (u * v) a n) : (2 * (1 / 2) : ℚ) = 1 ∧
    (2 * u) * (1 / 2 * v) = u * v ∧ (2 * u) * (2 * v) = 4 * (u * v) ∧
    ((10 : ℚ) ^ n ≤ (2 * u) * (2 * v) ∧ (2 * u) * (2 * v) < 10 ^ (n + 2)) ∧ Znanstveni ((10 * u) * v) a (n + 1) := by
  obtain ⟨h1, h2⟩ := red_velikosti h
  have hp : (0 : ℚ) < 10 ^ n := by positivity
  have e : (10 : ℚ) ^ (n + 2) = 10 ^ (n + 1) * 10 := by rw [← zpow_add_one₀ (by norm_num)]; congr 1; ring
  refine ⟨by norm_num, by ring, by ring, ⟨by nlinarith, by rw [e]; nlinarith⟩, ?_⟩
  have := krat_deset h
  rwa [show u * v * 10 = 10 * u * v by ring] at this

example := napake_verige (u := 100) (v := 35) (a := 3.5) (n := 3) (by norm_num [Znanstveni])

/-! ## Razlaga: razumne enote -/

/-- Razumne enote: 230 t je tovor približno dvanajstih tovornjakov po 20 t (enajst jih ne zadošča, dvanajst zadošča).
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#dvanajst-tovornjakov
besedilo: »to je tovor približno dvanajstih tovornjakov, ki nosijo po $20$ t.« -/
theorem dvanajst_tovornjakov : (11 * 20 : ℚ) < 230 ∧ (230 : ℚ) ≤ 12 * 20 := by norm_num

/-- Tabela: 230 000 000 g = 230 t.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#tabela-kovanci
besedilo: »| masa kovancev | $230\,000\,000$ g | $230$ t |« -/
theorem tabela_kovanci : 230000000 * gram = 230 * tona := by norm_num [gram, tona]

/-- Tabela: 110 000 000 mm = 110 km.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#tabela-pot
besedilo: »| pot iz Ljubljane do morja | $110\,000\,000$ mm | $110$ km |« -/
theorem tabela_pot : 110000000 * milimeter = 110 * kilometer := by norm_num [milimeter, kilometer]

/-- Tabela: 2014 centov = 20,14 €.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#tabela-sir
besedilo: »| cena kilograma sira | $2014$ centov | $20{,}14$ € |« -/
theorem tabela_sir : 2014 * cent = 20.14 * evro := by norm_num [cent, evro]

/-- Pretvorbe enot.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#pretvorbe
besedilo: »$1\,\text{t} = 1000\,\text{kg}$, $1\,\text{kg} = 1000\,\text{g}$, $1\,\text{km} = 1000\,\text{m}$ in $1$ € $= 100$ centov.« -/
theorem pretvorbe : 1 * tona = 1000 * kilogram ∧ 1 * kilogram = 1000 * gram ∧ 1 * kilometer = 1000 * meter ∧
    1 * evro = 100 * cent := by
  norm_num [tona, kilogram, gram, kilometer, meter, evro, cent]

/-! ## Primer 1: cena kilograma -/

/-- Primer 1 (formula): c je cena kilograma, če kos z maso m stane c · m; to je natanko cena : masa.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#cena-kilograma
besedilo: »cena kilograma $= \dfrac{\text{cena}}{\text{masa}}$« -/
theorem cena_kilograma {masa : ℚ} (hm : 0 < masa) (cena c : ℚ) : c * masa = cena ↔ c = cena / masa :=
  (eq_div_iff hm.ne').symm

example := cena_kilograma (masa := 0.5) (by norm_num) 10 20

/-- Primer 1, korak 1.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#zaokrozimo-sir
besedilo: »Zaokrožimo: $9{,}87$ na $10$ in $0{,}49$ na $0{,}5$.« -/
theorem zaokrozimo_sir : EnaStevka 9.87 10 ∧ EnaStevka 0.49 0.5 := by
  refine ⟨⟨0, ?_⟩, ⟨-1, ?_⟩⟩ <;> norm_num [round_eq]

/-- Primer 1, korak 2: 10 : 0,5 = 20; če pol kilograma stane p, stane kilogram dvakrat toliko.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#pol-kilograma
besedilo: »$10 : 0{,}5 = 20$, saj je pol kilograma polovica, cel kilogram pa stane dvakrat toliko.« -/
theorem pol_kilograma (p c : ℚ) : (10 / 0.5 : ℚ) = 20 ∧ (0.5 : ℚ) = 1 / 2 ∧ (c * 0.5 = p ↔ c = 2 * p) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  constructor <;> intro h <;> linarith

/-- Primer 1, odgovor: natančna cena je na cent 20,14, na eno veljavno števko 20.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#primer-1
besedilo: »Odgovor: kilogram sira stane približno $20$ € (natančno $20{,}14$ €).« -/
theorem primer1 : |(9.87 / 0.49 : ℚ) - 20.14| < 0.005 ∧ EnaStevka (9.87 / 0.49) 20 := by
  refine ⟨by norm_num [abs_of_pos], 1, ?_⟩
  norm_num [round_eq]

/-! ## Primer 2: najbližji odgovor -/

/-- Primer 2, korak 1.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#zaokrozimo-izraz
besedilo: »Zaokrožimo: $19{,}8$ na $20$; $0{,}51$ na $0{,}5$ in $0{,}099$ na $0{,}1$.« -/
theorem zaokrozimo_izraz : EnaStevka 19.8 20 ∧ EnaStevka 0.51 0.5 ∧ EnaStevka 0.099 0.1 := by
  refine ⟨⟨1, ?_⟩, ⟨-1, ?_⟩, ⟨-2, ?_⟩⟩ <;> norm_num [round_eq]

/-- Primer 2, korak 2.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#stevec
besedilo: »Števec: $20 \cdot 0{,}5 = 10$.« -/
theorem stevec : (20 * 0.5 : ℚ) = 10 := by norm_num

/-- Primer 2, korak 3: deljenje z 0,1 je množenje z 10.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#deljenje-z-desetino
besedilo: »Deljenje z $0{,}1$ je množenje z $10$: $10 \cdot 10 = 100$.« -/
theorem deljenje_z_desetino (x : ℚ) : x / 0.1 = x * 10 ∧ (10 / 0.1 : ℚ) = 10 * 10 ∧ (10 * 10 : ℚ) = 100 := by
  refine ⟨by ring, by norm_num, by norm_num⟩

/-- Primer 2, korak 4: vsaka sprememba je največ 2 %, ponujeni odgovori so po faktorju 10 narazen.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#nekaj-odstotkov
besedilo: »Vsako število smo spremenili le za nekaj odstotkov, ponujeni odgovori pa so narazen za faktor $10$.« -/
theorem nekaj_odstotkov : |(20 : ℚ) - 19.8| ≤ 2 / 100 * 19.8 ∧ |(0.5 : ℚ) - 0.51| ≤ 2 / 100 * 0.51 ∧
    |(0.1 : ℚ) - 0.099| ≤ 2 / 100 * 0.099 ∧ (10 : ℚ) = 10 * 1 ∧ (100 : ℚ) = 10 * 10 ∧ (1000 : ℚ) = 10 * 100 := by
  norm_num [abs_of_pos, abs_of_neg]

/-- Primer 2, odgovor: vrednost je natančno 102; od ponujenih je 100 strogo najbližje.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#primer-2
besedilo: »Odgovor: najbližje je $100$. Natančna vrednost je $102$.« -/
theorem primer2 : (19.8 * 0.51 / 0.099 : ℚ) = 102 ∧
    ∀ y ∈ ({1, 10, 1000} : Finset ℚ), |(19.8 * 0.51 / 0.099 : ℚ) - 100| < |(19.8 * 0.51 / 0.099 : ℚ) - y| := by
  have h : (19.8 * 0.51 / 0.099 : ℚ) = 102 := by norm_num
  refine ⟨h, fun y hy => ?_⟩
  rw [h]
  simp only [Finset.mem_insert, Finset.mem_singleton] at hy
  rcases hy with rfl | rfl | rfl <;> norm_num [abs_of_pos, abs_of_neg]

example := primer2.2 10 (by simp)

/-! ## Primer 3: milijon evrov v centih -/

/-- Primer 3 (formula).
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#tona-v-gramih
besedilo: »$1\,\text{t} = 10^6\,\text{g}$« -/
theorem tona_v_gramih : 1 * tona = 10 ^ 6 * gram ∧ 1000 * kilogram = 10 ^ 6 * gram := by norm_num [tona, kilogram, gram]

/-- Primer 3, korak 1: milijon evrov je 10⁶ · 100 = 10⁸ centov.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#stevilo-kovancev
besedilo: »Število kovancev: $10^6 \cdot 100 = 10^8$, ker ima vsak evro 100 centov.« -/
theorem stevilo_kovancev : (10 ^ 6 * 100 : ℚ) = 10 ^ 8 ∧ 1000000 * evro = 10 ^ 8 * cent := by norm_num [evro, cent]

/-- Primer 3, korak 2.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#masa-v-gramih
besedilo: »Masa v gramih: $10^8 \cdot 2{,}3\,\text{g} = 2{,}3 \cdot 10^8\,\text{g}$.« -/
theorem masa_v_gramih : 10 ^ 8 * (2.3 * gram) = 2.3 * 10 ^ 8 * gram := by ring

/-- Primer 3, korak 3: pretvorba v tone.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#masa-v-tonah
besedilo: »Pretvorba: $1\,\text{t} = 1000\,\text{kg} = 10^6\,\text{g}$. Zato je $2{,}3 \cdot 10^8\,\text{g} = 2{,}3 \cdot 10^2\,\text{t} = 230\,\text{t}$.« -/
theorem masa_v_tonah : 1 * tona = 1000 * kilogram ∧ 1000 * kilogram = 10 ^ 6 * gram ∧
    2.3 * 10 ^ 8 * gram = 2.3 * 10 ^ 2 * tona ∧ 2.3 * 10 ^ 2 * tona = 230 * tona := by
  norm_num [tona, kilogram, gram]

/-- Primer 3, korak 4: 230 : 20 = 11,5 ni število tovornjakov; n tovornjakov zadošča natanko, ko je n vsaj 11,5, zaokroženo navzgor.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#tovornjaki
besedilo: »Tovornjaki: $230 : 20 = 11{,}5$. Polovice tovornjaka ni, ostanek tovora pa mora tudi nekam, zato zaokrožimo **navzgor**.« -/
theorem tovornjaki : (230 / 20 : ℚ) = 11.5 ∧ (¬ ∃ n : ℕ, (n : ℚ) = 11.5) ∧
    ∀ n : ℕ, (230 : ℚ) ≤ 20 * n ↔ ⌈(11.5 : ℚ)⌉₊ ≤ n := by
  refine ⟨by norm_num, ?_, fun n => ?_⟩
  · rintro ⟨n, hn⟩
    have h : ((2 * n : ℕ) : ℚ) = (23 : ℕ) := by push_cast; rw [hn]; norm_num
    have := Nat.cast_injective h
    omega
  · rw [Nat.ceil_le]
    constructor <;> intro h <;> linarith

/-- Primer 3, odgovor: 10⁸ kovancev po 2,3 g je 230 t; najmanjše zadostno število tovornjakov je 12.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#primer-3
besedilo: »Odgovor: kovanci tehtajo približno $230$ t, potrebujemo $12$ tovornjakov.« -/
theorem primer3 : 1000000 * 100 * (2.3 * gram) = 230 * tona ∧ IsLeast {n : ℕ | (230 : ℚ) ≤ 20 * n} 12 := by
  refine ⟨by norm_num [gram, tona], by norm_num, fun n hn => ?_⟩
  have h : (230 : ℚ) ≤ 20 * n := hn
  have h' : 230 ≤ 20 * n := by exact_mod_cast h
  omega

/-! ## Primer 4: kruh za vso Slovenijo -/

/-- Primer 4, korak 1.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#gospodinjstva
besedilo: »Gospodinjstev je $2 \cdot 10^6 : 2 = 10^6$.« -/
theorem gospodinjstva (g : ℚ) : (2 * g = 2 * 10 ^ 6 ↔ g = 2 * 10 ^ 6 / 2) ∧ (2 * 10 ^ 6 / 2 : ℚ) = 10 ^ 6 := by
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Primer 4, korak 2: en hleb na 2 dni je pol hleba na dan, po 2 € je to 1 € na dan.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#pol-hleba
besedilo: »Eno gospodinjstvo na dan kupi pol hleba po $2$ €, torej porabi $1$ € na dan.« -/
theorem pol_hleba (h : ℚ) : (2 * h = 1 ↔ h = 1 / 2) ∧ (1 / 2 * 2 : ℚ) = 1 := by
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Primer 4, odgovor: 365 · 10⁶ = 3,65 · 10⁸, na eno veljavno števko 4 · 10⁸, torej 400 milijonov.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#primer-4
besedilo: »$365 \cdot 10^6$ € $= 3{,}65 \cdot 10^8$ €, zaokroženo $4 \cdot 10^8$ €. V razumni enoti: približno $400$ milijonov evrov na leto.« -/
theorem primer4 : (2 * 10 ^ 6 / 2 * (1 / 2 * 2) * 365 : ℚ) = 365 * 10 ^ 6 ∧ (365 * 10 ^ 6 : ℚ) = 3.65 * 10 ^ 8 ∧
    EnaStevka (365 * 10 ^ 6) (4 * 10 ^ 8) ∧ (4 * 10 ^ 8 : ℚ) = 400 * 1000000 := by
  refine ⟨by norm_num, by norm_num, ⟨8, ?_⟩, by norm_num⟩
  norm_num [round_eq]

/-! ## Pogoste napake -/

/-- Pogoste napake 2: navzdol zaokrožena vsota je spodnja meja, o »dovolj« pa ne odloči: košarici 11 izdelkov po 1,5 in 11 po 1,9
imata isto spodnjo mejo 16,5, prva stane največ 20, druga več kot 20.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#napacna-meja
besedilo: »vse cene zaokrožiš navzdol, dobiš spodnjo mejo. Ta sama ne zagotovi, da je denarja dovolj, saj je prava vsota lahko večja. Za »dovolj« potrebuješ zgornjo mejo.« -/
theorem napacna_meja {k : ℚ} (hk : 0 < k) (l : List ℚ) :
    (l.map (navzdol k)).sum ≤ l.sum ∧ l.sum ≤ (l.map (navzgor k)).sum ∧
    ((List.replicate 11 1.5).map (navzdol 0.5)).sum = 16.5 ∧ ((List.replicate 11 1.9).map (navzdol 0.5)).sum = 16.5 ∧
    (List.replicate 11 (1.5 : ℚ)).sum ≤ 20 ∧ 20 < (List.replicate 11 (1.9 : ℚ)).sum := by
  refine ⟨(meji_vsote hk l).1, (meji_vsote hk l).2, ?_, ?_, ?_, ?_⟩ <;> norm_num [navzdol]

example := napacna_meja (k := 0.5) (by norm_num) cene

/-- Pogoste napake 3: 10 : 0,5 je 20 in ne 5; deljenje s številom med 0 in 1 poveča pozitivno število; deliti z 0,1 je množiti z 10.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#deljenje-ne-zmanjsa
besedilo: »Deljenje s številom med $0$ in $1$ rezultat poveča: $10 : 0{,}5 = 20$, in deliti z $0{,}1$ pomeni množiti z $10$.« -/
theorem deljenje_ne_zmanjsa {a d : ℚ} (ha : 0 < a) (h0 : 0 < d) (h1 : d < 1) : a < a / d ∧ (10 / 0.5 : ℚ) = 20 ∧
    (10 / 0.5 : ℚ) ≠ 5 ∧ ∀ x : ℚ, x / 0.1 = x * 10 :=
  ⟨deljenje_poveca ha h0 h1, by norm_num, by norm_num, fun x => by ring⟩

example := deljenje_ne_zmanjsa (a := 10) (d := 0.5) (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake 5: n kosov zadošča za potrebo q natanko, ko je n vsaj q, zaokroženo navzgor; pravilo za 4,4 da premalo (4).
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#navzgor-pri-kosih
besedilo: »$11{,}5$ tovornjaka ali $4{,}4$ plastenke ne zaokrožiš kar po pravilu. Ko mora vse priti zraven, zaokrožiš navzgor.« -/
theorem navzgor_pri_kosih (q : ℚ) : (∀ n : ℕ, q ≤ n ↔ ⌈q⌉₊ ≤ n) ∧ ⌈(11.5 : ℚ)⌉ = 12 ∧ ⌈(4.4 : ℚ)⌉ = 5 ∧
    round (4.4 : ℚ) = 4 ∧ (4 : ℚ) < 4.4 := by
  refine ⟨fun n => Nat.ceil_le.symm, ?_, ?_, ?_, ?_⟩ <;> norm_num [round_eq]

/-! ## Povzetek -/

/-- Povzetek, meji: za vsako množico cen in vsak korak zaokroževanja.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#povzetek-meji
besedilo: »Vse navzgor da zgornjo mejo, vse navzdol spodnjo.« -/
theorem povzetek_meji {k : ℚ} (hk : 0 < k) (l : List ℚ) :
    l.sum ≤ (l.map (navzgor k)).sum ∧ (l.map (navzdol k)).sum ≤ l.sum := (meji_vsote hk l).symm

example := povzetek_meji (k := 0.5) (by norm_num) cene

/-- Povzetek, red velikosti: vsako pozitivno število ima natanko en znanstveni zapis, 10ⁿ iz njega je red velikosti.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#povzetek-red
besedilo: »Red velikosti pove potenca v znanstvenem zapisu $a \cdot 10^n$, $1 \le a < 10$.« -/
theorem povzetek_red {x : ℚ} (hx : 0 < x) : ∃ a : ℚ, ∃ n : ℤ, Znanstveni x a n ∧ (10 : ℚ) ^ n ≤ x ∧ x < 10 ^ (n + 1) ∧
    ∀ (b : ℚ) (m : ℤ), Znanstveni x b m → b = a ∧ m = n := by
  have h1 : (10 : ℚ) ^ Int.log 10 x ≤ x := by exact_mod_cast Int.zpow_log_le_self (b := 10) (by norm_num) hx
  have h2 : x < (10 : ℚ) ^ (Int.log 10 x + 1) := by
    exact_mod_cast Int.lt_zpow_succ_log_self (b := 10) (by norm_num) x
  have hp : (0 : ℚ) < 10 ^ Int.log 10 x := by positivity
  refine ⟨x / 10 ^ Int.log 10 x, Int.log 10 x, ⟨?_, ?_, ?_⟩, h1, h2, fun b m hb => ?_⟩
  · rwa [le_div_iff₀ hp, one_mul]
  · rwa [div_lt_iff₀ hp, mul_comm, ← zpow_add_one₀ (by norm_num)]
  · field_simp
  · obtain ⟨h3, h4⟩ := red_velikosti hb
    have a1 := (zpow_lt_zpow_iff_right₀ (by norm_num : (1 : ℚ) < 10)).1 (h1.trans_lt h4)
    have a2 := (zpow_lt_zpow_iff_right₀ (by norm_num : (1 : ℚ) < 10)).1 (h3.trans_lt h2)
    have e : m = Int.log 10 x := by omega
    refine ⟨?_, e⟩
    rw [eq_div_iff hp.ne', ← e]
    exact hb.2.2.symm

example := povzetek_red (x := 3500) (by norm_num)

/-! ## Drugače -/

/-- Analogija s stolpnico: množenje z 10ᵐ zviša eksponent za m; 10⁶ · 365 = 10⁶ · 3,65 · 10² ima eksponent 6 + 2 = 8.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#stolpnica
besedilo: »Množenje z $10^n$ je vožnja z dvigalom za $n$ nadstropij navzgor. Ko v Fermijevi nalogi $10^6$ evrov na dan pomnožiš s $365 = 3{,}65 \cdot 10^2$ dnevi, se pelješ $6 + 2 = 8$ nadstropij visoko.« -/
theorem stolpnica {x a : ℚ} {k : ℤ} (h : Znanstveni x a k) (n : ℕ) : Znanstveni (x * 10 ^ n) a (k + n) ∧
    (365 : ℚ) = 3.65 * 10 ^ 2 ∧ (6 + 2 : ℤ) = 8 ∧ Znanstveni (10 ^ 6 * 365) 3.65 (6 + 2) := by
  refine ⟨by simpa using dvigalo h n, by norm_num, by norm_num, ?_⟩
  norm_num [Znanstveni]

example := stolpnica (x := 3500) (a := 3.5) (k := 3) (by norm_num [Znanstveni]) 2

/-- Analogija, napaka ocene: pri faktorju 2 (navzgor ali navzdol) ostane red velikosti isti ali se spremeni za 1 (oboje se zgodi:
2 → 4, 6 → 12), pri faktorju 10 se spremeni natanko za 1, pri faktorju 100 natanko za 2.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#napaka-nadstropje
besedilo: »Napaka za faktor $2$ te pusti v istem ali kvečjemu v sosednjem nadstropju. Napaka za faktor $10$ pa te vedno prestavi za celo nadstropje, napaka za faktor $100$ kar za dve.« -/
theorem napaka_nadstropje {x a : ℚ} {n : ℤ} (h : Znanstveni x a n) (b : ℚ) (m : ℤ) :
    (Znanstveni (x * 2) b m → m = n ∨ m = n + 1) ∧ (Znanstveni (x / 2) b m → m = n ∨ m = n - 1) ∧
    (Znanstveni (x * 10) b m → m = n + 1) ∧ (Znanstveni (x / 10) b m → m = n - 1) ∧
    (Znanstveni (x * 100) b m → m = n + 2) ∧ (Znanstveni (x / 100) b m → m = n - 2) ∧
    (Znanstveni 2 2 0 ∧ Znanstveni (2 * 2) 4 0) ∧ Znanstveni 6 6 0 ∧ Znanstveni (6 * 2) 1.2 1 := by
  have key : ∀ {y b : ℚ} {m : ℤ} (k l : ℤ), Znanstveni y b m → (10 : ℚ) ^ k ≤ y → y < 10 ^ l → k ≤ m ∧ m < l := by
    intro y b m k l hy h1 h2
    obtain ⟨h3, h4⟩ := red_velikosti hy
    have a1 := (zpow_lt_zpow_iff_right₀ (by norm_num : (1 : ℚ) < 10)).1 (h1.trans_lt h4)
    have a2 := (zpow_lt_zpow_iff_right₀ (by norm_num : (1 : ℚ) < 10)).1 (h3.trans_lt h2)
    omega
  obtain ⟨h1, h2⟩ := red_velikosti h
  have hp : (0 : ℚ) < 10 ^ n := by positivity
  have e : ∀ k : ℤ, (10 : ℚ) ^ (n + k) = 10 ^ n * 10 ^ k := fun k => zpow_add₀ (by norm_num) n k
  have e1 := e 1
  have e2 := e 2
  have e3 := e 3
  have f1 := e (-1)
  have f2 := e (-2)
  norm_num at e1 e2 e3 f1 f2
  rw [e1] at h2
  refine ⟨fun hy => ?_, fun hy => ?_, fun hy => ?_, fun hy => ?_, fun hy => ?_, fun hy => ?_, ?_, ?_, ?_⟩
  · have := key n (n + 2) hy (by linarith) (by rw [e2]; linarith)
    omega
  · have := key (n + -1) (n + 1) hy (by rw [f1]; linarith) (by rw [e1]; linarith)
    omega
  · have := key (n + 1) (n + 2) hy (by rw [e1]; linarith) (by rw [e2]; linarith)
    omega
  · have := key (n + -1) n hy (by rw [f1]; linarith) (by linarith)
    omega
  · have := key (n + 2) (n + 3) hy (by rw [e2]; linarith) (by rw [e3]; linarith)
    omega
  · have := key (n + -2) (n + -1) hy (by rw [f2]; linarith) (by rw [f1]; linarith)
    omega
  all_goals norm_num [Znanstveni]

example := (napaka_nadstropje (x := 6) (a := 6) (n := 0) (by norm_num [Znanstveni]) 1.2 1).1 (by norm_num [Znanstveni])

/-- Bolj natančno, meji: prava vsota je vedno med vsotama; pri Tini 15 ≤ 17,35 ≤ 18,5.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#meji-tina
besedilo: »Če vsako ceno zaokrožiš navzgor in navzdol, dobiš dve vsoti, med katerima zagotovo leži prava. Pri Tini je spodnja meja (vse navzdol na pol evra) $1 + 1 + 2 + 4{,}5 + 2{,}5 + 3 + 1 = 15$ €, zgornja $18{,}5$ €. Prava vsota $17{,}35$ € res leži vmes.« -/
theorem meji_tina {k : ℚ} (hk : 0 < k) (l : List ℚ) :
    ((l.map (navzdol k)).sum ≤ l.sum ∧ l.sum ≤ (l.map (navzgor k)).sum) ∧
    cene.map (navzdol 0.5) = [1, 1, 2, 4.5, 2.5, 3, 1] ∧ (1 + 1 + 2 + 4.5 + 2.5 + 3 + 1 : ℚ) = 15 ∧
    (cene.map (navzgor 0.5)).sum = 18.5 ∧ cene.sum = 17.35 ∧ (15 : ℚ) ≤ 17.35 ∧ (17.35 : ℚ) ≤ 18.5 := by
  refine ⟨meji_vsote hk l, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [cene, navzdol, navzgor]

example := meji_tina (k := 0.5) (by norm_num) cene

/-- Bolj natančno, relativni napaki a in b: produkt ima relativno napako a + b + a·b; od vsote se razlikuje natanko za a·b (pri
napakah do 10 % torej za največ 1 %).
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#relativne-napake
besedilo: »Pri množenju se relativne napake približno seštejejo.« -/
theorem relativne_napake (x y a b : ℚ) : (x * (1 + a)) * (y * (1 + b)) = x * y * (1 + (a + b + a * b)) ∧
    |(a + b + a * b) - (a + b)| = |a| * |b| ∧
    (|a| ≤ 10 / 100 → |b| ≤ 10 / 100 → |(a + b + a * b) - (a + b)| ≤ 1 / 100) := by
  have h : |(a + b + a * b) - (a + b)| = |a| * |b| := by rw [add_sub_cancel_left, abs_mul]
  refine ⟨by ring, h, fun ha hb => ?_⟩
  rw [h]
  calc |a| * |b| ≤ 10 / 100 * (10 / 100) := mul_le_mul ha hb (abs_nonneg _) (by norm_num)
    _ = 1 / 100 := by norm_num

example := (relativne_napake 100 35 (1 / 10) (-1 / 20)).2.2 (by norm_num [abs_of_pos]) (by norm_num [abs_of_neg])

/-- Bolj natančno, širjenje napak: trije faktorji po 20 % preveliki dajo faktor 1,2³ ≈ 1,7 (napaka pod 0,05), premajhni 0,8³ ≈ 0,5.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#sirjenje-napak
besedilo: »Če so trije faktorji vsak lahko za $20\,\%$ preveliki, je produkt lahko prevelik za faktor $1{,}2^3 \approx 1{,}7$. Če so vsi za $20\,\%$ premajhni, je produkt približno $0{,}5$-krat prava vrednost.« -/
theorem sirjenje_napak (x y z : ℚ) :
    (x + 20 / 100 * x) * (y + 20 / 100 * y) * (z + 20 / 100 * z) = 1.2 ^ 3 * (x * y * z) ∧ |(1.2 ^ 3 : ℚ) - 1.7| < 0.05 ∧
    (x - 20 / 100 * x) * (y - 20 / 100 * y) * (z - 20 / 100 * z) = 0.8 ^ 3 * (x * y * z) ∧ |(0.8 ^ 3 : ℚ) - 0.5| < 0.05 := by
  refine ⟨by ring, by norm_num [abs_of_pos], by ring, by norm_num [abs_of_pos]⟩

/-- Bolj natančno, sredina na logaritemski lestvici: ocena y za neznani x med 10 in 1000 je v obe smeri zgrešena največ za faktor 10
natanko tedaj, ko je y = 100; aritmetična sredina 505 tega nima.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#logaritemska-sredina
besedilo: »Če veš le, da je odgovor med $10$ in $1000$, najboljša ocena ni $505$, ampak $100$. Od $10$ do $100$ je faktor $10$ in od $100$ do $1000$ tudi. Tako je tvoja ocena največ za faktor $10$ zgrešena v obe smeri.« -/
theorem logaritemska_sredina (y : ℚ) : ((10 + 1000) / 2 : ℚ) = 505 ∧ (100 : ℚ) = 10 * 10 ∧ (1000 : ℚ) = 10 * 100 ∧
    ((∀ x ∈ Set.Icc (10 : ℚ) 1000, x ≤ 10 * y ∧ y ≤ 10 * x) ↔ y = 100) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  constructor
  · intro h
    have h1 := (h 1000 (by norm_num)).1
    have h2 := (h 10 (by norm_num)).2
    linarith
  · rintro rfl x ⟨h1, h2⟩
    constructor <;> linarith

example := (logaritemska_sredina 100).2.2.2.2 rfl 10 (by norm_num)

/-! ## Preveri se (razlage) -/

/-- Preveri se 2, povratna informacija: števec 0,5 · 400 = 200, deljenje z 0,098 bi ga še povečalo na več kot 2000.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#kviz-stevec
besedilo: »Izračunal si le števec $0{,}5 \cdot 400 = 200$ in pozabil deliti z $0{,}098$.« -/
theorem kviz_stevec : (0.5 * 400 : ℚ) = 200 ∧ (2000 : ℚ) < 200 / 0.098 := by norm_num

/-- Preveri se 2, razlaga: zaokroževanje na eno veljavno števko, 0,5 · 400 = 200, 200 : 0,1 = 2000; natančna vrednost je do 0,5
blizu 2107; od ponujenih je 2000 strogo najbližje.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#kviz-izraz
besedilo: »$0{,}52 \cdot 397 \approx 0{,}5 \cdot 400 = 200$, nato $200 : 0{,}1 = 2000$. Natančna vrednost je približno $2107$.« -/
theorem kviz_izraz : EnaStevka 0.52 0.5 ∧ EnaStevka 397 400 ∧ EnaStevka 0.098 0.1 ∧ (0.5 * 400 : ℚ) = 200 ∧
    (200 / 0.1 : ℚ) = 2000 ∧ |(0.52 * 397 / 0.098 : ℚ) - 2107| < 0.5 ∧
    ∀ y ∈ ({20, 200, 20000} : Finset ℚ), |(0.52 * 397 / 0.098 : ℚ) - 2000| < |(0.52 * 397 / 0.098 : ℚ) - y| := by
  refine ⟨⟨-1, ?_⟩, ⟨2, ?_⟩, ⟨-2, ?_⟩, by norm_num, by norm_num, ?_, fun y hy => ?_⟩
  · norm_num [round_eq]
  · norm_num [round_eq]
  · norm_num [round_eq]
  · norm_num [abs_of_pos, abs_of_neg]
  · simp only [Finset.mem_insert, Finset.mem_singleton] at hy
    rcases hy with rfl | rfl | rfl <;> norm_num [abs_of_pos, abs_of_neg]

example := kviz_izraz.2.2.2.2.2.2 200 (by simp)

/-- Preveri se 3 (Tina), prvi odgovor: 11 cen, navzdol na pol evra skupaj 16,5. Pri vsaki ceni manjka manj kot 0,5 (lahko 0,49),
prava vsota je od 16,5 do manj kot 22. Zato »zagotovo dovolj« (20 €) ne sledi: ena taka košarica stane več kot 20, druga manj.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#kviz-tina-spodnja
besedilo: »Navzdol zaokrožena vsota je spodnja meja. Pri vsakem izdelku lahko manjka skoraj pol evra, zato je prava vsota lahko tudi več kot $20$ €.« -/
theorem kviz_tina_spodnja : (∀ l, TinaNavzdol l → 16.5 ≤ l.sum ∧ l.sum < 22) ∧
    (∀ x, navzdol 0.5 x ≤ x ∧ x - navzdol 0.5 x < 0.5) ∧ (1.99 - navzdol 0.5 1.99 = 0.49) ∧
    (∃ l, TinaNavzdol l ∧ 20 < l.sum) ∧ (∃ l, TinaNavzdol l ∧ l.sum < 20) ∧ ¬ ∀ l, TinaNavzdol l → l.sum ≤ 20 := by
  have h20 : TinaNavzdol (List.replicate 11 1.9) ∧ 20 < (List.replicate 11 (1.9 : ℚ)).sum := by
    norm_num [TinaNavzdol, navzdol]
  refine ⟨?_, fun x => ⟨(meji (by norm_num) x).1, ?_⟩, by norm_num [navzdol], ⟨_, h20⟩,
    ⟨List.replicate 11 1.5, by norm_num [TinaNavzdol, navzdol]⟩, fun h => absurd (h _ h20.1) (not_le.2 h20.2)⟩
  · rintro l ⟨h11, h⟩
    have h1 := (meji_vsote (k := 0.5) (by norm_num) l).1
    have h2 := vsota_pod (k := 0.5) (by norm_num) l (by rintro rfl; simp at h11)
    rw [h] at h1 h2
    rw [h11] at h2
    norm_num at h2
    exact ⟨h1, by linarith⟩
  · have := vsota_pod (k := 0.5) (by norm_num) [x] (by simp)
    simp at this; linarith

example := kviz_tina_spodnja.1 (List.replicate 11 1.9) (by norm_num [TinaNavzdol, navzdol])

/-- Preveri se 3 (Tina), tretji odgovor: spodnja meja nad zneskom D pomeni, da je denarja zagotovo premalo; 16,5 je pod 20 in
»zagotovo premalo« ne sledi, saj obstaja taka košarica pod 20.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#kviz-tina-premalo
besedilo: »Za ta sklep bi morala spodnja meja preseči $20$ €. Spodnja meja $16{,}50$ € pa je manjša od $20$ €.« -/
theorem kviz_tina_premalo : (∀ l : List ℚ, 20 < (l.map (navzdol 0.5)).sum → 20 < l.sum) ∧ (16.5 : ℚ) < 20 ∧
    ¬ ∀ l, TinaNavzdol l → 20 < l.sum := by
  refine ⟨fun l h => h.trans_le (meji_vsote (by norm_num) l).1, by norm_num, fun h => ?_⟩
  obtain ⟨l, h1, h2⟩ := kviz_tina_spodnja.2.2.2.2.1
  exact absurd (h l h1) (not_lt.2 h2.le)

example := kviz_tina_premalo.1 [21] (by norm_num [navzdol])

/-- Preveri se 3 (Tina), razlaga: navzdol je spodnja meja, ki o »dovolj« ne odloči; zgornja meja (vse navzgor), ki ne preseže D,
zagotovi, da je denarja dovolj.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#kviz-tina-zgornja
besedilo: »Zaokroževanje navzdol da spodnjo mejo. Za odločitev »dovolj« Tina potrebuje zgornjo mejo, torej vse cene navzgor.« -/
theorem kviz_tina_zgornja (l : List ℚ) (D : ℚ) : (l.map (navzdol 0.5)).sum ≤ l.sum ∧
    ((l.map (navzgor 0.5)).sum ≤ D → l.sum ≤ D) ∧
    (∃ l₁ l₂, TinaNavzdol l₁ ∧ TinaNavzdol l₂ ∧ l₁.sum ≤ 20 ∧ 20 < l₂.sum) := by
  obtain ⟨l₂, h1, h2⟩ := kviz_tina_spodnja.2.2.2.1
  obtain ⟨l₁, h3, h4⟩ := kviz_tina_spodnja.2.2.2.2.1
  exact ⟨(meji_vsote (by norm_num) l).1, (meji_vsote (by norm_num) l).2.trans, l₁, l₂, h3, h1, h4.le, h2⟩

example := (kviz_tina_zgornja cene 20).2.1 (by norm_num [cene, navzgor])

/-- Preveri se 4, korak 1: 1000 € je 100 000 centov, kar je 10 000 kovancev po 10 centov.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#luka-korak-1
besedilo: »$1000$ € je $100\,000$ centov, kar je $10\,000$ kovancev po 10 centov. Korak je pravilen.« -/
theorem luka_korak1 : 1000 * evro = 100000 * cent ∧ 100000 * cent = 10000 * (10 * cent) := by norm_num [evro, cent]

/-- Preveri se 4, korak 2.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#luka-korak-2
besedilo: »$10\,000 \cdot 4 = 40\,000$, korak je pravilen.« -/
theorem luka_korak2 : (10000 * 4 : ℚ) = 40000 ∧ 10000 * (4 * gram) = 40000 * gram := by norm_num [gram]

/-- Preveri se 4, povratna informacija: 400 kg je masa 100 000 kovancev po 4 g.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#luka-stokrat
besedilo: »$400$ kg bi tehtalo $100\,000$ takih kovancev.« -/
theorem luka_stokrat (n : ℚ) : n * (4 * gram) = 400 * kilogram ↔ n = 100000 := by
  norm_num [gram, kilogram]
  constructor <;> intro h <;> linarith

/-- Preveri se 4, razlaga: 40 000 g = 40 kg; delitev s 100 namesto s 1000 da 400.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#luka-razlaga
besedilo: »$1\,\text{kg} = 1000\,\text{g}$, zato je $40\,000\,\text{g} = 40\,\text{kg}$. Luka je delil s $100$ namesto s $1000$.« -/
theorem luka_razlaga : 1 * kilogram = 1000 * gram ∧ 40000 * gram = 40 * kilogram ∧ 40000 * gram ≠ 400 * kilogram ∧
    (40000 / 100 : ℚ) = 400 ∧ (40000 / 1000 : ℚ) = 40 := by
  norm_num [gram, kilogram]

/-- Preveri se 5, povratna informacija: 6,6 : 1,5 = 4,4, po pravilu 4; štiri plastenke imajo 6 l, kar je premalo.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#sok-stiri
besedilo: »$6{,}6 : 1{,}5 = 4{,}4$ si zaokrožil po pravilu navzdol. S štirimi plastenkami ($6$ l) bi soka zmanjkalo.« -/
theorem sok_stiri : (6.6 / 1.5 : ℚ) = 4.4 ∧ round (4.4 : ℚ) = 4 ∧ (4 * 1.5 : ℚ) = 6 ∧ (6 : ℚ) < 6.6 := by
  norm_num [round_eq]

/-- Preveri se 5, razlaga: 22 · 0,3 = 6,6 l, 6,6 : 1,5 = 4,4; najmanjše zadostno število plastenk je 5.
trditev: MAT-TEK-OS/ocenjevanje-in-fermijeve-naloge#sok-pet
besedilo: »Potrebuješ $22 \cdot 0{,}3 = 6{,}6$ l, kar je $6{,}6 : 1{,}5 = 4{,}4$ plastenke. Ker mora soka biti dovolj za vse, zaokrožiš navzgor na $5$.« -/
theorem sok_pet : (22 * 0.3 : ℚ) = 6.6 ∧ (6.6 / 1.5 : ℚ) = 4.4 ∧ ⌈(4.4 : ℚ)⌉ = 5 ∧
    IsLeast {n : ℕ | (22 * 0.3 : ℚ) ≤ 1.5 * n} 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun n hn => ?_⟩
  have h : (22 * 0.3 : ℚ) ≤ 1.5 * n := hn
  have h' : (4 : ℚ) < n := by norm_num at h; linarith
  exact_mod_cast h'

end Evklid.Lekcije.MAT_TEK_OS.OcenjevanjeInFermijeveNaloge
