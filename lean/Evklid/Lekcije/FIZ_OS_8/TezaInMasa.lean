/-
vir: content/lessons/FIZ-OS-8/teza-in-masa.md
sha256: 17582615110b64929e6b8253c92f9276578645e1e5a03c69088170fcc3ae935b
Model: količine so realna števila v osnovnih enotah SI, enota je faktor (N = kg = 1, gram = kg/1000). Teža je F_g = m·g:
izhodišče je, da Zemlja vleče vsak kilogram z enako silo g (izmerjeno 9,81 N/kg, na Luni 1,62 N/kg, na Marsu 3,71 N/kg,
podatki lekcije). Silomer pokaže silo, s katero uravnovesi težo; tehtnica z dvema skledicama je v ravnovesju, kadar sta teži
na skledicah enaki; digitalna tehtnica pokaže silo, deljeno z zemeljskim g. »≈«, »približno« in »okoli« so meje napake,
»približno šestkrat« pomeni, da je razmerje 9,81/1,62 med 6 in 6,1.
Ni v Leanu: da je masa povsod enaka in da Luna privlači telesa (izkustvena dejstva, uporabljena kot podatek), izmerjene
vrednosti g (tudi na ekvatorju in polih), Newtonov gravitacijski zakon (opisan le z besedami), smer sile, simulacija,
poskusi, zgodbe, navodila in risbe.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_OS_8.TezaInMasa

/-- newton -/
noncomputable def N : ℝ := 1
/-- kilogram -/
noncomputable def kg : ℝ := 1
/-- gram -/
noncomputable def gram : ℝ := kg / 1000

/-- Težni pospešek na Zemlji. -/
noncomputable def gZ : ℝ := 9.81 * (N / kg)
/-- Težni pospešek na Luni. -/
noncomputable def gL : ℝ := 1.62 * (N / kg)
/-- Težni pospešek na Marsu. -/
noncomputable def gM : ℝ := 3.71 * (N / kg)

/-- Teža telesa z maso M ob težnem pospešku g. -/
noncomputable def teza (M g : ℝ) : ℝ := M * g

/-- Odčitek digitalne tehtnice: sila, deljena z zemeljskim g. -/
noncomputable def digitalna (F : ℝ) : ℝ := F / gZ

/-! ## Razlaga -/

/-- Uvod: litrska plastenka z maso 1 kg ima na silomeru približno 10 N (na 0,2 N).
trditev: FIZ-OS-8/teza-in-masa#plastenka
besedilo: »Litrsko plastenko vode postavi na kuhinjsko tehtnico: pokaže približno $1\,\mathrm{kg}$. Isto plastenko obesi na silomer: kazalec pokaže približno $10\,\mathrm{N}$. Ista plastenka, dve različni števili in dve različni enoti.« -/
theorem plastenka : |teza (1 * kg) gZ - 10 * N| < 0.2 * N := by norm_num [N, kg, gram, teza, gZ, abs_lt]

/-- Razlaga 2: telo miruje na vzmeti: vzmet vleče telo navzgor s silo V, telo vzmet navzdol z nasprotno enako silo O
(3. Newtonov zakon).
trditev: FIZ-OS-8/teza-in-masa#silomer
besedilo: »Telo, ki mirno visi na silomeru, vleče vzmet s prav tako veliko silo, kot ga Zemlja vleče navzdol. Zato silomer pokaže silo teže.« -/
theorem silomer (Fg V O : ℝ) (mir : V - Fg = 0) (vzajemno : O = V) : O = Fg := by linarith

example := silomer 9.81 9.81 9.81 (by norm_num) rfl

/-- Tabela: teža na Luni je približno šestkrat manjša, za vsako maso M > 0.
trditev: FIZ-OS-8/teza-in-masa#tabela-luna
besedilo: »| Na Luni | enaka kot na Zemlji | približno šestkrat manjša |« -/
theorem tabela_luna (M : ℝ) (hM : 0 < M) : 6 * teza M gL < teza M gZ ∧ teza M gZ < 6.1 * teza M gL := by
  norm_num [N, kg, gram, teza, gZ, gL]
  constructor <;> linarith

example := tabela_luna 10 (by norm_num)

/-- Premisli: dve plastenki; teža je sorazmerna z maso.
trditev: FIZ-OS-8/teza-in-masa#dve-plastenki
besedilo: »Silomer pokaže približno $20\,\mathrm{N}$, tehtnica približno $2\,\mathrm{kg}$. Obe števili se podvojita, ker Zemlja vleče vsak kilogram z enako silo. Teža je sorazmerna z maso.« -/
theorem dve_plastenki (M g k : ℝ) : |teza (2 * kg) gZ - 20 * N| < 0.4 * N ∧ 2 * (1 * kg) = 2 * kg ∧
    teza (2 * M) g = 2 * teza M g ∧ teza (k * M) g = k * teza M g := by
  refine ⟨by norm_num [N, kg, gram, teza, gZ, abs_lt], by norm_num [N, kg, gram], ?_, ?_⟩ <;> unfold teza <;> ring

/-- Razlaga 4: dvakratna masa.
trditev: FIZ-OS-8/teza-in-masa#dvakrat
besedilo: »Dvakrat večja masa ima dvakrat večjo težo.« -/
theorem dvakrat (M g : ℝ) : teza (2 * M) g = 2 * teza M g := by unfold teza; ring

/-- Razlaga 4: če vsak kilogram vleče sila g (teža mase x je premo sorazmerna z x, teža 1 kg je g), je teža mase M enaka M·g.
trditev: FIZ-OS-8/teza-in-masa#teza
besedilo: »$$F_g = m \cdot g$$« -/
theorem teza_masa (F : ℝ → ℝ) (g : ℝ) (sorazmerna : ∀ x, F x = x * F 1) (kilogram : F 1 = g) (M : ℝ) : F M = M * g := by
  rw [sorazmerna, kilogram]

example := teza_masa (fun x => x * 9.81) 9.81 (fun x => by ring) (by norm_num) 5

/-- Razlaga 4: teža 1 N ustreza masi 1/9,81 kg ≈ 0,102 kg, približno 100 g (na 2 g).
trditev: FIZ-OS-8/teza-in-masa#en-newton
besedilo: »teža $1\,\mathrm{N}$ ustreza masi približno $100\,\mathrm{g}$ (natančneje $0{,}102\,\mathrm{kg}$)« -/
theorem en_newton (M : ℝ) (h : teza M gZ = 1 * N) : |M - 0.102 * kg| < 0.0005 * kg ∧ |M - 100 * gram| < 2 * gram := by
  have e : M = 1 / 9.81 := by
    norm_num [N, kg, gram, teza, gZ] at *
    linarith
  rw [e]; norm_num [N, kg, gram, abs_lt]

example := en_newton (1 / 9.81) (by norm_num [N, kg, gram, teza, gZ])

/-- Razlaga 5: masa iz teže (g ≠ 0).
trditev: FIZ-OS-8/teza-in-masa#masa
besedilo: »$$m = \frac{F_g}{g}$$« -/
theorem masa (M Fg g : ℝ) (hg : g ≠ 0) : M = Fg / g ↔ Fg = M * g := by rw [eq_div_iff hg, eq_comm]

example := masa 5 49.05 9.81 (by norm_num)

/-- Razlaga 6: razmerje težnih pospeškov in tež iste mase M > 0.
trditev: FIZ-OS-8/teza-in-masa#luna
besedilo: »Tam je $g = 1{,}62\,\mathrm{N/kg}$, približno šestkrat manj. Isto telo ima na Luni enako maso, a približno šestkrat manjšo težo« -/
theorem luna (M : ℝ) (hM : 0 < M) : gL = 1.62 * (N / kg) ∧ |gZ / gL - 6| < 0.1 ∧ |teza M gZ / teza M gL - 6| < 0.1 := by
  have h : teza M gZ / teza M gL = gZ / gL := by unfold teza; field_simp
  rw [h]
  norm_num [N, kg, gram, gZ, gL, abs_lt]

example := luna 10 (by norm_num)

/-- Premisli: digitalna tehtnica na Luni pokaže za 1 kg moke 1,62/9,81 ≈ 0,17 kg.
trditev: FIZ-OS-8/teza-in-masa#digitalna-tehtnica
besedilo: »Digitalna tehtnica bi pokazala le približno $0{,}17\,\mathrm{kg}$, ker Luna vleče moko približno šestkrat šibkeje« -/
theorem digitalna_tehtnica : |digitalna (teza (1 * kg) gL) - 0.17 * kg| < 0.005 * kg ∧ |gZ / gL - 6| < 0.1 := by
  norm_num [N, kg, gram, digitalna, teza, gZ, gL, abs_lt]

/-- Premisli: skledici sta v ravnovesju (enaki teži) natanko pri enakih masah, zato uteži mase 1 kg uravnovesijo 1 kg moke
pri vsakem g ≠ 0.
trditev: FIZ-OS-8/teza-in-masa#skledici
besedilo: »Tehtnica z dvema skledicama bi pokazala $1\,\mathrm{kg}$: Luna enako oslabljeno vleče tudi uteži na drugi skledici, zato ostaneta v ravnovesju.« -/
theorem skledici (M U g : ℝ) (hg : g ≠ 0) : (teza M g = teza U g ↔ M = U) ∧ (teza (1 * kg) g = teza U g ↔ U = 1 * kg) := by
  unfold teza
  exact ⟨mul_left_inj' hg, by rw [mul_left_inj' hg, eq_comm]⟩

example := skledici 1 1 1.62 (by norm_num)

/-! ## Primer 1: lonec -/

/-- Primer 1, 2. korak.
trditev: FIZ-OS-8/teza-in-masa#lonec-1
besedilo: »Vstavimo: $F_g = 5\,\mathrm{kg} \cdot 9{,}81\,\mathrm{N/kg} = 49{,}05\,\mathrm{N}$. Kilogrami se pokrajšajo, ostanejo newtoni.« -/
theorem lonec_1 (x y : ℝ) : 5 * kg * (9.81 * (N / kg)) = 49.05 * N ∧ x * kg * (y * (N / kg)) = x * y * N := by
  constructor <;> norm_num [N, kg, gram]

/-- Primer 1, 3. korak: ocena se od izida razlikuje za manj kot 1 N.
trditev: FIZ-OS-8/teza-in-masa#lonec-2
besedilo: »Preverimo z oceno: $5 \cdot 10 = 50$, kar je blizu. ✓« -/
theorem lonec_2 : (5 : ℝ) * 10 = 50 ∧ |(5 : ℝ) * 9.81 - 50| < 1 := by norm_num [abs_lt]

/-- Primer 1, odgovor.
trditev: FIZ-OS-8/teza-in-masa#lonec-3
besedilo: »Odgovor: Zemlja vleče lonec s silo $49{,}05\,\mathrm{N}$, približno $49\,\mathrm{N}$.« -/
theorem lonec_3 : teza (5 * kg) gZ = 49.05 * N ∧ |teza (5 * kg) gZ - 49 * N| < 0.5 * N := by
  norm_num [N, kg, gram, teza, gZ, abs_lt]

/-! ## Primer 2: krompir -/

/-- Primer 2, 2. korak: 14,7/9,81 = 1,498… (prve tri decimalke).
trditev: FIZ-OS-8/teza-in-masa#krompir-1
besedilo: »Vstavimo: $m = \dfrac{14{,}7\,\mathrm{N}}{9{,}81\,\mathrm{N/kg}} = 1{,}498\ldots\,\mathrm{kg}$.« -/
theorem krompir_1 : 14.7 * N / (9.81 * (N / kg)) = 14.7 / 9.81 * kg ∧ (1.498 : ℝ) ≤ 14.7 / 9.81 ∧
    (14.7 : ℝ) / 9.81 < 1.499 := by norm_num [N, kg, gram]

/-- Primer 2, 3. korak.
trditev: FIZ-OS-8/teza-in-masa#krompir-2
besedilo: »Zaokrožimo na eno decimalko: $m \approx 1{,}5\,\mathrm{kg}$.« -/
theorem krompir_2 (M : ℝ) (h : M = 14.7 * N / gZ) : |M - 1.5 * kg| < 0.05 * kg := by
  rw [h]; norm_num [N, kg, gram, gZ, abs_lt]

example := krompir_2 _ rfl

/-- Primer 2, 4. korak: preizkus.
trditev: FIZ-OS-8/teza-in-masa#krompir-3
besedilo: »Preverimo v obratni smeri: $1{,}5 \cdot 9{,}81 = 14{,}715$, kar je skoraj $14{,}7$. ✓« -/
theorem krompir_3 : (1.5 : ℝ) * 9.81 = 14.715 ∧ |(14.715 : ℝ) - 14.7| < 0.05 := by norm_num [abs_lt]

/-- Primer 2, odgovor iz odčitka silomera.
trditev: FIZ-OS-8/teza-in-masa#krompir-4
besedilo: »Odgovor: masa krompirja je približno $1{,}5\,\mathrm{kg}$.« -/
theorem krompir_4 (M : ℝ) (h : teza M gZ = 14.7 * N) : |M - 1.5 * kg| < 0.05 * kg := by
  norm_num [N, kg, gram, teza, gZ, abs_lt] at *
  constructor <;> linarith

example := krompir_4 (14.7 / 9.81) (by norm_num [N, kg, gram, teza, gZ])

/-! ## Primer 3: peka na Luni -/

/-- Primer 3, obrazca: ista masa M na Luni in Zemlji (g na Luni ≠ 0).
trditev: FIZ-OS-8/teza-in-masa#moka-obrazec
besedilo: »Najprej $m = \dfrac{F_{g,\text{L}}}{g_\text{L}}$, nato $F_{g,\text{Z}} = m \cdot g_\text{Z}$; masa je na obeh telesih enaka« -/
theorem moka_obrazec (M gl gz Fl Fz : ℝ) (hg : gl ≠ 0) (hl : Fl = teza M gl) (hz : Fz = teza M gz) :
    M = Fl / gl ∧ Fz = M * gz ∧ Fz = Fl / gl * gz := by
  have : M = Fl / gl := (masa M Fl gl hg).mpr hl
  exact ⟨this, hz, by rw [← this]; exact hz⟩

example := moka_obrazec 1 1.62 9.81 1.62 9.81 (by norm_num) (by norm_num [teza]) (by norm_num [teza])

/-- Primer 3, 1. korak: deljenje z zemeljskim g bi dalo napačno maso.
trditev: FIZ-OS-8/teza-in-masa#moka-1
besedilo: »**Masa.** Na Luni moramo deliti z lunarnim $g$, ne z zemeljskim: $m = \dfrac{1{,}62\,\mathrm{N}}{1{,}62\,\mathrm{N/kg}} = 1\,\mathrm{kg}$.« -/
theorem moka_1 (M : ℝ) (h : teza M gL = 1.62 * N) : M = 1.62 * N / (1.62 * (N / kg)) ∧
    1.62 * N / (1.62 * (N / kg)) = 1 * kg ∧ M ≠ 1.62 * N / gZ := by
  have e : M = 1 := by
    norm_num [N, kg, gram, teza, gL] at *
    linarith
  rw [e]; norm_num [N, kg, gram, gZ]

example := moka_1 1 (by norm_num [N, kg, gram, teza, gL])

/-- Primer 3, izid.
trditev: FIZ-OS-8/teza-in-masa#moka-2
besedilo: »$F_{g,\text{Z}} = 1\,\mathrm{kg} \cdot 9{,}81\,\mathrm{N/kg} = 9{,}81\,\mathrm{N}$. To je približno šestkrat več kot $1{,}62\,\mathrm{N}$, ker je zemeljski $g$ približno šestkrat večji.« -/
theorem moka_2 : 1 * kg * (9.81 * (N / kg)) = 9.81 * N ∧ |9.81 * N / (1.62 * N) - 6| < 0.1 ∧ |gZ / gL - 6| < 0.1 := by
  norm_num [N, kg, gram, gZ, gL, abs_lt]

/-! ## Pogoste napake -/

/-- Napaka 1: masa 50 kg ima težo 490,5 N, približno 490 N.
trditev: FIZ-OS-8/teza-in-masa#moja-teza
besedilo: »moja masa je $50\,\mathrm{kg}$, moja teža je približno $490\,\mathrm{N}$«.« -/
theorem moja_teza : |teza (50 * kg) gZ - 490 * N| < 1 * N := by norm_num [N, kg, gram, teza, gZ, abs_lt]

/-- Napaka 2: pri isti masi M > 0 je teža na Luni manjša, a ni nič.
trditev: FIZ-OS-8/teza-in-masa#luna-napaka
besedilo: »Luna jih privlači, a šibkeje ($g = 1{,}62\,\mathrm{N/kg}$). Snovi v telesu pa je enako kot na Zemlji. Popravek: na Luni se zmanjša teža, masa ostane enaka.« -/
theorem luna_napaka (M : ℝ) (hM : 0 < M) : gL = 1.62 * (N / kg) ∧ 0 < teza M gL ∧ teza M gL < teza M gZ := by
  norm_num [N, kg, gram, teza, gL, gZ]
  constructor <;> linarith

example := luna_napaka 70 (by norm_num)

/-- Napaka 3: 3 : 9,81 ≈ 0,31 ni teža 3 kg; prava je 29,43 N.
trditev: FIZ-OS-8/teza-in-masa#deljenje
besedilo: »Narobe, ker $g$ pove, koliko newtonov pride na vsak kilogram, zato kilograme množimo z $g$. Popravek: za težo množi, $F_g = m \cdot g = 29{,}43\,\mathrm{N}$; deli le, ko iščeš maso.« -/
theorem deljenje : |(3 : ℝ) / 9.81 - 0.31| < 0.005 ∧ teza (3 * kg) gZ = 29.43 * N ∧ (3 : ℝ) / 9.81 * N ≠ teza (3 * kg) gZ := by
  norm_num [N, kg, gram, teza, gZ, abs_lt]

/-- Napaka 4: 250 · 9,81 = 2452,5 ni teža masla; prava je 2,4525 N, na dve decimalki 2,45 N.
trditev: FIZ-OS-8/teza-in-masa#grami
besedilo: »Narobe, ker $g$ pove newtone na kilogram, ne na gram. Popravek: najprej $250\,\mathrm{g} = 0{,}25\,\mathrm{kg}$, nato $F_g = 0{,}25 \cdot 9{,}81 = 2{,}4525\,\mathrm{N}$, približno $2{,}45\,\mathrm{N}$.« -/
theorem grami : (250 : ℝ) * 9.81 = 2452.5 ∧ teza (250 * gram) gZ ≠ 2452.5 * N ∧ 250 * gram = 0.25 * kg ∧
    teza (250 * gram) gZ = 0.25 * 9.81 ∧ (0.25 : ℝ) * 9.81 = 2.4525 * N ∧ |2.4525 * N - 2.45 * N| < 0.005 * N := by
  norm_num [N, kg, gram, teza, gZ, abs_lt]

/-- Napaka 5: silomer 98,1 N pomeni 10 kg, ne 98,1 kg.
trditev: FIZ-OS-8/teza-in-masa#isto-stevilo
besedilo: »Narobe, ker sta to različni količini. Popravek: $m = 98{,}1 : 9{,}81 = 10\,\mathrm{kg}$.« -/
theorem isto_stevilo (M : ℝ) (h : teza M gZ = 98.1 * N) : M = 98.1 / 9.81 ∧ M = 10 * kg ∧ M ≠ 98.1 * kg := by
  have e : M = 10 := by
    norm_num [N, kg, gram, teza, gZ] at *
    linarith
  rw [e]; norm_num [N, kg, gram]

example := isto_stevilo 10 (by norm_num [N, kg, gram, teza, gZ])

/-! ## Povzetek -/

/-- Povzetek: obe obliki obrazca sta enakovredni.
trditev: FIZ-OS-8/teza-in-masa#povzetek-obrazca
besedilo: »$F_g = m \cdot g$ in $m = \dfrac{F_g}{g}$« -/
theorem povzetek_obrazca (M Fg g : ℝ) (hg : g ≠ 0) : Fg = M * g ↔ M = Fg / g := (masa M Fg g hg).symm

example := povzetek_obrazca 5 49.05 9.81 (by norm_num)

/-- Povzetek: masa, ki ima težo 1 N, je od 100 g oddaljena manj kot 2 g; x gramov je x/1000 kg.
trditev: FIZ-OS-8/teza-in-masa#povzetek-newton
besedilo: »Teža $1\,\mathrm{N}$ ustreza masi približno $100\,\mathrm{g}$. Maso v gramih pred računom pretvori v kilograme.« -/
theorem povzetek_newton (x : ℝ) : (∀ M : ℝ, teza M gZ = 1 * N → |M - 100 * gram| < 2 * gram) ∧ x * gram = x / 1000 * kg :=
  ⟨fun M h => (en_newton M h).2, by unfold gram; ring⟩

example := (povzetek_newton 250).1 (1 / 9.81) (by norm_num [N, kg, gram, teza, gZ])

/-- Povzetek: teža iste mase M > 0 na Luni in na Zemlji.
trditev: FIZ-OS-8/teza-in-masa#povzetek-luna
besedilo: »Na Luni je $g = 1{,}62\,\mathrm{N/kg}$, zato je teža približno šestkrat manjša, masa pa ista.« -/
theorem povzetek_luna (M : ℝ) (hM : 0 < M) : gL = 1.62 * (N / kg) ∧ 6 * teza M gL < teza M gZ ∧
    teza M gZ < 6.1 * teza M gL := ⟨rfl, tabela_luna M hM⟩

example := povzetek_luna 10 (by norm_num)

/-! ## Drugače -/

/-- Na sliki: dolžina puščice je k·F_g (merilo k > 0): dvakratna masa da dvakratno puščico, na Luni je šestkrat krajša.
trditev: FIZ-OS-8/teza-in-masa#puscica
besedilo: »Če je masa vrečke dvakrat večja, narišeš puščico dvakrat daljšo. Če isto vrečko prenesemo na Luno, ostane vrečka enaka (ista masa), puščica pa postane približno šestkrat krajša.« -/
theorem puscica (k M : ℝ) (hk : 0 < k) (hM : 0 < M) : k * teza (2 * M) gZ = 2 * (k * teza M gZ) ∧
    6 * (k * teza M gL) < k * teza M gZ ∧ k * teza M gZ < 6.1 * (k * teza M gL) := by
  have h := tabela_luna M hM
  refine ⟨by unfold teza; ring, ?_, ?_⟩
  · calc 6 * (k * teza M gL) = k * (6 * teza M gL) := by ring
      _ < _ := mul_lt_mul_of_pos_left h.1 hk
  · calc k * teza M gZ < k * (6.1 * teza M gL) := mul_lt_mul_of_pos_left h.2 hk
      _ = _ := by ring

example := puscica 0.5 1 (by norm_num) (by norm_num)

/-- Na sliki, graf teže: skozi izhodišče, vrednosti pri 1 kg in 2 kg, naklon (odvod) je g; na Luni šestkrat manjši.
trditev: FIZ-OS-8/teza-in-masa#graf
besedilo: »Za Zemljo dobiš premico skozi izhodišče: pri $1\,\mathrm{kg}$ odčitaš $9{,}81\,\mathrm{N}$, pri $2\,\mathrm{kg}$ $19{,}62\,\mathrm{N}$. Za Luno je premica tudi skozi izhodišče, a narašča približno šestkrat počasneje« -/
theorem graf (x : ℝ) : teza 0 gZ = 0 ∧ teza (1 * kg) gZ = 9.81 * N ∧ teza (2 * kg) gZ = 19.62 * N ∧ teza 0 gL = 0 ∧
    deriv (fun M => teza M gZ) x = gZ ∧ deriv (fun M => teza M gL) x = gL ∧ |gZ / gL - 6| < 0.1 := by
  refine ⟨by simp [teza], by norm_num [N, kg, gram, teza, gZ], by norm_num [N, kg, gram, teza, gZ], by simp [teza], by simp [teza],
    by simp [teza], by norm_num [N, kg, gram, gZ, gL, abs_lt]⟩

/-- Vsakdanje življenje: 200 g moke pritiska s približno 2 N (na 0,05 N), 100 g čokolade s približno 1 N.
trditev: FIZ-OS-8/teza-in-masa#moka-cokolada
besedilo: »Ko moko natreseš na dlan, pritiska nanjo s silo približno $2\,\mathrm{N}$. Manjša čokolada s $100\,\mathrm{g}$ pritiska na dlan s silo okoli enega newtona.« -/
theorem moka_cokolada : |teza (200 * gram) gZ - 2 * N| < 0.05 * N ∧ |teza (100 * gram) gZ - 1 * N| < 0.05 * N := by
  norm_num [N, kg, gram, teza, gZ, abs_lt]

/-- Vsakdanje življenje: kopalniška tehtnica pokaže na Zemlji maso M > 0, na Luni šestkrat manj.
trditev: FIZ-OS-8/teza-in-masa#kopalniska
besedilo: »Na Luni bi kazala približno šestkrat manj, ker je še vedno nastavljena za Zemljo« -/
theorem kopalniska (M : ℝ) (hM : 0 < M) : digitalna (teza M gZ) = M ∧ 6 * digitalna (teza M gL) < M ∧
    M < 6.1 * digitalna (teza M gL) := by
  norm_num [N, kg, gram, digitalna, teza, gZ, gL]
  constructor <;> linarith

example := kopalniska 50 (by norm_num)

/-- Bolj natančno: telo miruje, podlaga ga drži s silo P, telo pritiska nanjo z nasprotno enako silo T (3. Newtonov zakon).
trditev: FIZ-OS-8/teza-in-masa#ozja-teza
besedilo: »Ko telo miruje, je ta sila enako velika kot sila teže $F_g$« -/
theorem ozja_teza (M g P T : ℝ) (mir : P - teza M g = 0) (vzajemno : T = P) : T = teza M g := by linarith

example := ozja_teza 5 9.81 49.05 49.05 (by norm_num [teza]) rfl

/-! ## Preveri se -/

/-- Kviz 1: na kilogram pride skoraj 10 N, zato 4 kg ne tehta 4 N.
trditev: FIZ-OS-8/teza-in-masa#lubenica-1
besedilo: »Teža v newtonih ni enaka masi v kilogramih. Vsak kilogram vleče Zemlja s skoraj $10\,\mathrm{N}$.« -/
theorem lubenica_1 (M : ℝ) (hM : 0 < M) : teza M gZ ≠ M ∧ 9.5 * N < teza (1 * kg) gZ ∧ teza (1 * kg) gZ < 10 * N := by
  refine ⟨?_, by norm_num [N, kg, gram, teza, gZ], by norm_num [N, kg, gram, teza, gZ]⟩
  norm_num [N, kg, gram, teza, gZ]
  intro h
  linarith

example := lubenica_1 4 (by norm_num)

/-- Kviz 1: 400 je stokrat 4; otrok z maso 40 kg ima približno 400 N (na 8 N).
trditev: FIZ-OS-8/teza-in-masa#lubenica-2
besedilo: »To je stokrat več od mase, približno toliko je teža otroka z maso $40\,\mathrm{kg}$. Na kilogram pride le okoli $10\,\mathrm{N}$.« -/
theorem lubenica_2 : (400 : ℝ) = 100 * 4 ∧ |teza (40 * kg) gZ - 400 * N| < 8 * N ∧ |teza (1 * kg) gZ - 10 * N| < 0.2 * N := by
  norm_num [N, kg, gram, teza, gZ, abs_lt]

/-- Kviz 1, izid; od ponujenih 4, 40 in 400 N je najbližje 40 N.
trditev: FIZ-OS-8/teza-in-masa#lubenica-3
besedilo: »Z oceno $g \approx 10\,\mathrm{N/kg}$: $4 \cdot 10 = 40\,\mathrm{N}$. Natančno je $4 \cdot 9{,}81 = 39{,}24\,\mathrm{N}$.« -/
theorem lubenica_3 : (4 : ℝ) * 10 = 40 * N ∧ teza (4 * kg) gZ = 4 * 9.81 ∧ (4 : ℝ) * 9.81 = 39.24 * N ∧
    |39.24 * N - 40 * N| < |39.24 * N - 4 * N| ∧ |39.24 * N - 40 * N| < |39.24 * N - 400 * N| := by
  norm_num [N, kg, gram, teza, gZ, abs_of_pos, abs_of_neg]

/-- Kviz 2: pri isti masi M > 0 je teža na Luni manjša.
trditev: FIZ-OS-8/teza-in-masa#riz-1
besedilo: »Luna vleče šibkeje, zato je teža tam manjša.« -/
theorem riz_1 (M : ℝ) (hM : 0 < M) : gL < gZ ∧ teza M gL < teza M gZ := by
  norm_num [N, kg, gram, teza, gZ, gL]
  linarith

example := riz_1 2 (by norm_num)

/-- Kviz 2, izid.
trditev: FIZ-OS-8/teza-in-masa#riz-2
besedilo: »Masa je povsod $2\,\mathrm{kg}$. Teža na Zemlji je $2 \cdot 9{,}81 = 19{,}62\,\mathrm{N}$, na Luni $2 \cdot 1{,}62 = 3{,}24\,\mathrm{N}$.« -/
theorem riz_2 : teza (2 * kg) gZ = 2 * 9.81 ∧ (2 : ℝ) * 9.81 = 19.62 * N ∧ teza (2 * kg) gL = 2 * 1.62 ∧
    (2 : ℝ) * 1.62 = 3.24 * N := by norm_num [N, kg, gram, teza, gZ, gL]

/-- Kviz 3: razmerje tež moke M in uteži U ≠ 0 je pri vsakem g ≠ 0 razmerje mas; ravnovesje se ne spremeni.
trditev: FIZ-OS-8/teza-in-masa#tehtnica
besedilo: »Tehtnica z dvema skledicama primerja maso moke z maso uteži. Na Luni sta obe teži šestkrat manjši, razmerje pa ostane enako, zato je odčitek enak.« -/
theorem tehtnica (M U : ℝ) (hM : 0 < M) (hU : 0 < U) : teza M gL / teza U gL = M / U ∧ teza M gZ / teza U gZ = M / U ∧
    (teza M gL = teza U gL ↔ teza M gZ = teza U gZ) ∧ |teza M gZ / teza M gL - 6| < 0.1 ∧
    |teza U gZ / teza U gL - 6| < 0.1 := by
  have hL : gL ≠ 0 := by norm_num [N, kg, gram, gL]
  have hZ : gZ ≠ 0 := by norm_num [N, kg, gram, gZ]
  refine ⟨mul_div_mul_right M U hL, mul_div_mul_right M U hZ, ?_, (luna M hM).2.2, (luna U hU).2.2⟩
  rw [(skledici M U gL hL).1, (skledici M U gZ hZ).1]

example := tehtnica 1 1 (by norm_num) (by norm_num)

/-- Kviz 4: 2,45 · 9,81 ≈ 24 ni masa masla.
trditev: FIZ-OS-8/teza-in-masa#maslo-1
besedilo: »To dobiš z množenjem $2{,}45 \cdot 9{,}81$. Ko iščeš maso, težo deliš z $g$.« -/
theorem maslo_1 : |(2.45 : ℝ) * 9.81 - 24| < 0.05 ∧ teza (2.45 * 9.81) gZ ≠ 2.45 * N ∧
    ∀ M : ℝ, teza M gZ = 2.45 * N → M = 2.45 * N / gZ := by
  refine ⟨by norm_num [abs_lt], by norm_num [N, kg, gram, teza, gZ], fun M h => ?_⟩
  rw [← h]; norm_num [N, kg, gram, teza, gZ]

example := maslo_1.2.2 (2.45 / 9.81) (by norm_num [N, kg, gram, teza, gZ])

/-- Kviz 4: 9,81 : 2,45 ≈ 4 je obratni količnik in ni masa.
trditev: FIZ-OS-8/teza-in-masa#maslo-2
besedilo: »To je $9{,}81 : 2{,}45$, deljenje v obratni smeri. Teža je zgoraj: $m = \dfrac{F_g}{g}$.« -/
theorem maslo_2 (M : ℝ) (h : teza M gZ = 2.45 * N) : |(9.81 : ℝ) / 2.45 - 4| < 0.05 ∧ M = 2.45 * N / gZ ∧
    M ≠ 9.81 / 2.45 := by
  have e := maslo_1.2.2 M h
  refine ⟨by norm_num [abs_lt], e, ?_⟩
  rw [e]; norm_num [N, kg, gram, gZ]

example := maslo_2 (2.45 / 9.81) (by norm_num [N, kg, gram, teza, gZ])

/-- Kviz 4, izid.
trditev: FIZ-OS-8/teza-in-masa#maslo-3
besedilo: »$m = \dfrac{F_g}{g} = \dfrac{2{,}45\,\mathrm{N}}{9{,}81\,\mathrm{N/kg}} \approx 0{,}25\,\mathrm{kg}$, to je $250\,\mathrm{g}$.« -/
theorem maslo_3 (M : ℝ) (h : teza M gZ = 2.45 * N) : M = 2.45 * N / (9.81 * (N / kg)) ∧
    |M - 0.25 * kg| < 0.005 * kg ∧ 0.25 * kg = 250 * gram := by
  have e : M = 2.45 * N / (9.81 * (N / kg)) := maslo_1.2.2 M h
  refine ⟨e, ?_, by norm_num [N, kg, gram]⟩
  rw [e]; norm_num [N, kg, gram, abs_lt]

example := maslo_3 (2.45 / 9.81) (by norm_num [N, kg, gram, teza, gZ])

/-- Kviz 5: 98,1 N je teža 10 kg na Zemlji, na Marsu je manjša.
trditev: FIZ-OS-8/teza-in-masa#mars-1
besedilo: »To je teža na Zemlji. Na Marsu moraš vstaviti marsovski $g$.« -/
theorem mars_1 : teza (10 * kg) gZ = 98.1 * N ∧ teza (10 * kg) gM ≠ 98.1 * N := by norm_num [N, kg, gram, teza, gZ, gM]

/-- Kviz 5: 37,1 : 9,81 ≈ 3,78 ni masa; masa iz teže na Marsu je 10 kg.
trditev: FIZ-OS-8/teza-in-masa#mars-2
besedilo: »Tu je teža na Marsu deljena z zemeljskim $g$. Masa se s krajem ne spremeni, ostane $10\,\mathrm{kg}$.« -/
theorem mars_2 : |teza (10 * kg) gM / gZ - 3.78 * kg| < 0.005 * kg ∧ teza (10 * kg) gM / gM = 10 * kg := by
  norm_num [N, kg, gram, teza, gZ, gM, abs_lt]

/-- Kviz 5: 10 : 3,71 ≈ 2,7 ni teža.
trditev: FIZ-OS-8/teza-in-masa#mars-3
besedilo: »To je $10 : 3{,}71$. Za težo maso pomnožiš z $g$, ne deliš.« -/
theorem mars_3 : |(10 : ℝ) / 3.71 - 2.7| < 0.05 ∧ teza (10 * kg) gM ≠ 10 / 3.71 := by norm_num [N, kg, gram, teza, gM, abs_lt]

/-- Kviz 5, izid.
trditev: FIZ-OS-8/teza-in-masa#mars-4
besedilo: »Masa je povsod $10\,\mathrm{kg}$. Teža na Marsu: $F_g = 10\,\mathrm{kg} \cdot 3{,}71\,\mathrm{N/kg} = 37{,}1\,\mathrm{N}$.« -/
theorem mars_4 : teza (10 * kg) gM = 10 * kg * (3.71 * (N / kg)) ∧ 10 * kg * (3.71 * (N / kg)) = 37.1 * N := by
  norm_num [N, kg, gram, teza, gM]

end Evklid.Lekcije.FIZ_OS_8.TezaInMasa
