/-
vir: content/lessons/KEM-OS-8/energija-pri-reakcijah.md
sha256: 406d39c640feec11484b1da10ba8d014e213c2208308081774d2632ef88e6070
Model: energije so realna števila v kJ, temperature v °C, mase v g. Reakcijo opisujeta `Et` (energija, porabljena za trganje vezi) in `En`
(energija, sproščena ob nastanku vezi); eksotermna je pri `Et < En`, endotermna pri `En < Et` (razlaga lekcije). Ohranitev energije: presežek
`En - Et` segreje raztopino s toplotno kapaciteto `C > 0`, torej `En - Et = C ΔT`; iz tega sledi pravilo z znakom `ΔT`. Pri diagramu je
energija produktov `Ep = Er - (En - Et)`. Obratna reakcija zamenja `Et` in `En`. Število vezi: v 2 HCl sta dve vezi H–Cl, v 2 NO dve vezi N–O.
Ni v Leanu: da trganje vezi energijo porabi in nastanek sprosti (naravni zakon, tu predpostavka v podatkih), vrednosti veznih energij, katere
reakcije so eksotermne, aktivacijska energija, občutek hladu, strela, kompost, blazinice, simulacija, risba.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.EnergijaPriReakcijah

/-- Eksotermna reakcija: ob nastanku vezi se sprosti več energije, kot je je šlo za trganje. -/
def Eksotermna (Et En : ℝ) : Prop := Et < En
/-- Endotermna reakcija: trganje vezi porabi več energije, kot se je sprosti ob nastanku. -/
def Endotermna (Et En : ℝ) : Prop := En < Et

/-- Energija, ki preide v okolico. -/
def sprosti (Et En : ℝ) : ℝ := En - Et
/-- Energija, ki jo reakcija vzame okolici. -/
def sprejme (Et En : ℝ) : ℝ := Et - En

/-- Vrsta reakcije iz spremembe temperature raztopine s toplotno kapaciteto `C`.
pomozno -/
theorem znak (Et En C T₁ T₂ : ℝ) (hC : 0 < C) (h : sprosti Et En = C * (T₂ - T₁)) :
    (0 < T₂ - T₁ ↔ Eksotermna Et En) ∧ (T₂ - T₁ < 0 ↔ Endotermna Et En) := by
  unfold sprosti at h
  unfold Eksotermna Endotermna
  refine ⟨⟨fun h1 => ?_, fun h1 => ?_⟩, ⟨fun h1 => ?_, fun h1 => ?_⟩⟩
  · have := mul_pos hC h1; linarith
  · by_contra h2; push Not at h2; nlinarith
  · have := mul_neg_of_pos_of_neg hC h1; linarith
  · by_contra h2; push Not at h2; nlinarith

/-- Presežek pri eksotermni reakciji je pozitiven in preide v okolico: okolica dobi natanko toliko, kolikor reakcija odda.
trditev: KEM-OS-8/energija-pri-reakcijah#eksotermna
besedilo: »Če se pri nastanku novih vezi sprosti *več* energije, kot je je bilo potrebne za trganje starih, ostane presežek. Ta preide v okolico« -/
theorem eksotermna (Et En okolica okolica' : ℝ) (h : okolica' = okolica + sprosti Et En) :
    Eksotermna Et En ↔ 0 < sprosti Et En ∧ okolica < okolica' := by
  unfold Eksotermna sprosti at *
  constructor
  · intro h1; constructor <;> linarith
  · intro h1; linarith [h1.1]

example := eksotermna 679 864 0 185 (by norm_num [sprosti])

/-- Pri endotermni reakciji manjkajoči del (pozitiven) pride iz okolice, okolica ima potem manj energije.
trditev: KEM-OS-8/energija-pri-reakcijah#endotermna
besedilo: »Če trganje vezi porabi *več* energije, kot se je sprosti ob nastanku novih, mora manjkajoči del priti iz okolice« -/
theorem endotermna (Et En okolica okolica' : ℝ) (h : okolica' = okolica + sprosti Et En) :
    Endotermna Et En ↔ 0 < sprejme Et En ∧ okolica' < okolica ∧ okolica - okolica' = sprejme Et En := by
  unfold Endotermna sprejme sprosti at *
  constructor
  · intro h1; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · intro h1; linarith [h1.1]

example := endotermna 1443 1262 181 0 (by norm_num [sprosti])

/-- Znak ΔT = T₂ - T₁ loči eksotermno in endotermno reakcijo.
trditev: KEM-OS-8/energija-pri-reakcijah#znak-temperature
besedilo: »Če je $\Delta T > 0$, se je raztopina segrela, reakcija je eksotermna. Če je $\Delta T < 0$, se je ohladila, reakcija je endotermna.« -/
theorem znak_temperature (Et En C T₁ T₂ : ℝ) (hC : 0 < C) (h : sprosti Et En = C * (T₂ - T₁)) :
    (0 < T₂ - T₁ ↔ T₁ < T₂) ∧ (0 < T₂ - T₁ ↔ Eksotermna Et En) ∧ (T₂ - T₁ < 0 ↔ T₂ < T₁) ∧
      (T₂ - T₁ < 0 ↔ Endotermna Et En) :=
  ⟨sub_pos, (znak Et En C T₁ T₂ hC h).1, sub_neg, (znak Et En C T₁ T₂ hC h).2⟩

example := znak_temperature 0 10 2 20 25 (by norm_num) (by norm_num [sprosti])

/-- Diagram: produkti so nižje od reaktantov natanko pri eksotermni reakciji; razlika je energija, ki je odšla v okolico.
trditev: KEM-OS-8/energija-pri-reakcijah#diagram
besedilo: »Pri eksotermni reakciji so nižje: energija je odšla v okolico.« -/
theorem diagram (Et En Er Ep : ℝ) (h : Ep = Er - sprosti Et En) :
    (Eksotermna Et En ↔ Ep < Er) ∧ Er - Ep = sprosti Et En := by
  unfold Eksotermna sprosti at *
  exact ⟨by constructor <;> intro _ <;> linarith, by linarith⟩

example := diagram 679 864 200 15 (by norm_num [sprosti])

/-- Primer 1, pravilo za znak ΔT.
trditev: KEM-OS-8/energija-pri-reakcijah#primer1-pravilo
besedilo: »$\Delta T = T_2 - T_1$; $\Delta T > 0$ eksotermna, $\Delta T < 0$ endotermna« -/
theorem primer1_pravilo (Et En C T₁ T₂ D : ℝ) (hC : 0 < C) (hD : D = T₂ - T₁) (h : sprosti Et En = C * D) :
    (0 < D ↔ Eksotermna Et En) ∧ (D < 0 ↔ Endotermna Et En) := by
  subst hD; exact znak Et En C T₁ T₂ hC h

example := primer1_pravilo 0 10 2 20 25 5 (by norm_num) (by norm_num) (by norm_num [sprosti])

/-- Primer 1: ΔT = 17 - 21 = -4.
trditev: KEM-OS-8/energija-pri-reakcijah#primer1-racun
besedilo: »Končno minus začetno: $\Delta T = 17\,^\circ\mathrm{C} - 21\,^\circ\mathrm{C} = -4\,^\circ\mathrm{C}$.« -/
theorem primer1_racun (T₁ T₂ : ℝ) (h1 : T₁ = 21) (h2 : T₂ = 17) : T₂ - T₁ = 17 - 21 ∧ T₂ - T₁ = -4 := by
  subst h1 h2; norm_num

example := primer1_racun 21 17 rfl rfl

/-- Primer 1: negativna sprememba pomeni ohladitev; reakcija je vzela toploto (C · 4) iz okolice.
trditev: KEM-OS-8/energija-pri-reakcijah#primer1-ohladitev
besedilo: »Sprememba je negativna, raztopina se je ohladila, ker je reakcija vzela toploto iz okolice.« -/
theorem primer1_ohladitev (Et En C : ℝ) (hC : 0 < C) (h : sprosti Et En = C * (17 - 21)) :
    (17 - 21 : ℝ) < 0 ∧ (17 : ℝ) < 21 ∧ sprejme Et En = C * 4 ∧ 0 < sprejme Et En := by
  unfold sprejme sprosti at *
  refine ⟨by norm_num, by norm_num, by linarith, by linarith⟩

example := primer1_ohladitev 8 0 2 (by norm_num) (by norm_num [sprosti])

/-- Primer 1, odgovor: reakcija je endotermna, temperatura se je znižala za 4 °C.
trditev: KEM-OS-8/energija-pri-reakcijah#primer1
besedilo: »Odgovor: reakcija je endotermna, temperatura se je znižala za $4\,^\circ\mathrm{C}$.« -/
theorem primer1 (Et En C : ℝ) (hC : 0 < C) (h : sprosti Et En = C * (17 - 21)) : Endotermna Et En ∧ (21 - 17 : ℝ) = 4 :=
  ⟨(znak Et En C 21 17 hC h).2.1 (by norm_num), by norm_num⟩

example := primer1 8 0 2 (by norm_num) (by norm_num [sprosti])

/-- Obrazec: pri `En > Et` je `E_sprosti = En - Et` pozitivna.
trditev: KEM-OS-8/energija-pri-reakcijah#primer2-obrazec
besedilo: »$E_\mathrm{sprosti} = E_\mathrm{n} - E_\mathrm{t}$, če je $E_\mathrm{n} > E_\mathrm{t}$ ($E_\mathrm{t}$ porabljena za trganje, $E_\mathrm{n}$ sproščena ob nastanku vezi)« -/
theorem primer2_obrazec (Et En : ℝ) : sprosti Et En = En - Et ∧ (Et < En ↔ 0 < sprosti Et En) := by
  unfold sprosti; exact ⟨rfl, sub_pos.symm⟩

/-- Primer 2: trganje H–H in Cl–Cl porabi 436 + 243 = 679 kJ.
trditev: KEM-OS-8/energija-pri-reakcijah#primer2-trganje
besedilo: »Trganje (obe vrsti vezi): $E_\mathrm{t} = 436\,\mathrm{kJ} + 243\,\mathrm{kJ} = 679\,\mathrm{kJ}$.« -/
theorem primer2_trganje (hh clcl Et : ℝ) (h1 : hh = 436) (h2 : clcl = 243) (h : Et = hh + clcl) : Et = 436 + 243 ∧ Et = 679 := by
  subst h1 h2 h; norm_num

example := primer2_trganje 436 243 679 rfl rfl (by norm_num)

/-- Primer 2: dve vezi H–Cl sprostita 2 · 432 = 864 kJ.
trditev: KEM-OS-8/energija-pri-reakcijah#primer2-nastanek
besedilo: »Nastanek: dve molekuli $\mathrm{HCl}$, zato $E_\mathrm{n} = 2 \cdot 432\,\mathrm{kJ} = 864\,\mathrm{kJ}$. Koeficient $2$ pove, da vez nastane dvakrat.« -/
theorem primer2_nastanek (hcl En : ℝ) (h1 : hcl = 432) (h : En = hcl + hcl) : En = 2 * hcl ∧ En = 2 * 432 ∧ En = 864 := by
  subst h1 h; norm_num

example := primer2_nastanek 432 864 rfl (by norm_num)

/-- Primer 2: sprosti se več, kot se porabi: 864 - 679 = 185 kJ.
trditev: KEM-OS-8/energija-pri-reakcijah#primer2-razlika
besedilo: »Sprosti se več, kot se porabi: $E_\mathrm{sprosti} = 864\,\mathrm{kJ} - 679\,\mathrm{kJ} = 185\,\mathrm{kJ}$.« -/
theorem primer2_razlika (Et En : ℝ) (h1 : Et = 436 + 243) (h2 : En = 2 * 432) :
    Et < En ∧ sprosti Et En = 864 - 679 ∧ sprosti Et En = 185 := by
  subst h1 h2; norm_num [sprosti]

example := primer2_razlika _ _ rfl rfl

/-- Primer 2, odgovor: v okolico gre 185 kJ, reakcija je eksotermna.
trditev: KEM-OS-8/energija-pri-reakcijah#primer2
besedilo: »Odgovor: v okolico preide $185\,\mathrm{kJ}$ energije, reakcija je eksotermna.« -/
theorem primer2 : sprosti (436 + 243) (2 * 432) = 185 ∧ Eksotermna (436 + 243) (2 * 432) := by
  norm_num [sprosti, Eksotermna]

/-- Primer 3: `E = m · 15,6` natanko tedaj, ko je `m = E / 15,6`.
trditev: KEM-OS-8/energija-pri-reakcijah#primer3-obrazec
besedilo: »$E = m \cdot 15{,}6\,\dfrac{\mathrm{kJ}}{\mathrm{g}}$, obratno $m = \dfrac{E}{15{,}6\,\mathrm{kJ/g}}$« -/
theorem primer3_obrazec (E m : ℝ) : E = m * 15.6 ↔ m = E / 15.6 := by
  rw [eq_div_iff (by norm_num)]; exact eq_comm

/-- Primer 3: 2,5 g glukoze shrani 2,5 · 15,6 = 39 kJ.
trditev: KEM-OS-8/energija-pri-reakcijah#primer3-listi
besedilo: »Energija, ki jo sprejmejo listi: $E = 2{,}5\,\mathrm{g} \cdot 15{,}6\,\mathrm{kJ/g} = 39\,\mathrm{kJ}$« -/
theorem primer3_listi (E m : ℝ) (h : E = m * 15.6) (hm : m = 2.5) : E = 2.5 * 15.6 ∧ E = 39 := by
  subst hm h; norm_num

example := primer3_listi 39 2.5 (by norm_num) rfl

/-- Primer 3: obratna reakcija (zamenjana trganje in nastanek) sprosti natanko toliko, kolikor prvotna sprejme; če je prvotna
endotermna, je obratna eksotermna.
trditev: KEM-OS-8/energija-pri-reakcijah#primer3-obratna
besedilo: »Obratna reakcija ima obraten tok energije: kar fotosinteza sprejme, dihanje sprosti. Zato dihanje sprosti $15{,}6\,\mathrm{kJ}$ na gram in je eksotermno.« -/
theorem primer3_obratna (Et En : ℝ) (h : sprejme Et En = 15.6) :
    sprosti En Et = sprejme Et En ∧ sprosti En Et = 15.6 ∧ Eksotermna En Et := by
  unfold sprosti sprejme Eksotermna at *
  exact ⟨rfl, h, by linarith⟩

example := primer3_obratna 15.6 0 (by norm_num [sprejme])

/-- Primer 3: 78 kJ da 78 / 15,6 = 5 g glukoze.
trditev: KEM-OS-8/energija-pri-reakcijah#primer3-srna
besedilo: »Masa za $78\,\mathrm{kJ}$: $m = \dfrac{78\,\mathrm{kJ}}{15{,}6\,\mathrm{kJ/g}} = 5\,\mathrm{g}$.« -/
theorem primer3_srna (m : ℝ) (h : 78 = m * 15.6) : m = 78 / 15.6 ∧ m = 5 := by
  constructor <;> linarith

example := primer3_srna 5 (by norm_num)

/-- Primer 3, odgovor: listi 39 kJ, srna 5 g, to je natanko dvakrat 2,5 g.
trditev: KEM-OS-8/energija-pri-reakcijah#primer3
besedilo: »Odgovor: listi sprejmejo $39\,\mathrm{kJ}$. Srna mora za $78\,\mathrm{kJ}$ porabiti $5\,\mathrm{g}$ glukoze, torej toliko, kot so jo čez dan naredili listi dveh takih vej.« -/
theorem primer3 (E m : ℝ) (h1 : E = 2.5 * 15.6) (h2 : 78 = m * 15.6) : E = 39 ∧ m = 5 ∧ m = 2 * 2.5 := by
  refine ⟨by rw [h1]; norm_num, ?_, ?_⟩ <;> linarith

example := primer3 39 5 (by norm_num) (by norm_num)

/-- Obrazca za obe vrsti reakcij; razliki sta nasprotni in natanko ena je pozitivna, če energiji nista enaki.
trditev: KEM-OS-8/energija-pri-reakcijah#primer4-obrazca
besedilo: »$E_\mathrm{sprosti} = E_\mathrm{n} - E_\mathrm{t}$, če je $E_\mathrm{n} > E_\mathrm{t}$; $E_\mathrm{sprejme} = E_\mathrm{t} - E_\mathrm{n}$, če je $E_\mathrm{t} > E_\mathrm{n}$« -/
theorem primer4_obrazca (Et En : ℝ) : (Et < En ↔ 0 < sprosti Et En) ∧ (En < Et ↔ 0 < sprejme Et En) ∧
    sprosti Et En = En - Et ∧ sprejme Et En = Et - En ∧ sprejme Et En = -sprosti Et En := by
  unfold sprosti sprejme
  exact ⟨sub_pos.symm, sub_pos.symm, rfl, rfl, by ring⟩

/-- Primer 4: trganje 945 + 498 = 1443 kJ.
trditev: KEM-OS-8/energija-pri-reakcijah#primer4-trganje
besedilo: »Trganje: $E_\mathrm{t} = 945\,\mathrm{kJ} + 498\,\mathrm{kJ} = 1443\,\mathrm{kJ}$.« -/
theorem primer4_trganje (nn oo Et : ℝ) (h1 : nn = 945) (h2 : oo = 498) (h : Et = nn + oo) : Et = 945 + 498 ∧ Et = 1443 := by
  subst h1 h2 h; norm_num

example := primer4_trganje 945 498 1443 rfl rfl (by norm_num)

/-- Primer 4: nastanek dveh molekul NO sprosti 2 · 631 = 1262 kJ.
trditev: KEM-OS-8/energija-pri-reakcijah#primer4-nastanek
besedilo: »Nastanek: $E_\mathrm{n} = 2 \cdot 631\,\mathrm{kJ} = 1262\,\mathrm{kJ}$.« -/
theorem primer4_nastanek (no En : ℝ) (h1 : no = 631) (h : En = no + no) : En = 2 * 631 ∧ En = 1262 := by
  subst h1 h; norm_num

example := primer4_nastanek 631 1262 rfl (by norm_num)

/-- Primer 4: Et > En, reakcija je endotermna in sprejme 1443 - 1262 = 181 kJ.
trditev: KEM-OS-8/energija-pri-reakcijah#primer4
besedilo: »Večje je $E_\mathrm{t}$, zato je reakcija endotermna: $E_\mathrm{sprejme} = 1443\,\mathrm{kJ} - 1262\,\mathrm{kJ} = 181\,\mathrm{kJ}$« -/
theorem primer4 : Endotermna (945 + 498) (2 * 631) ∧ sprejme (945 + 498) (2 * 631) = 1443 - 1262 ∧
    sprejme (945 + 498) (2 * 631) = 181 := by
  norm_num [sprejme, Endotermna]

/-- Napaka »vrstni red odštevanja«: T₁ - T₂ ima nasprotni predznak, zato zamenja obe vrsti.
trditev: KEM-OS-8/energija-pri-reakcijah#napaka-red
besedilo: »**Napačen vrstni red odštevanja.** Kdor računa $T_1 - T_2$, dobi napačen predznak in zamenja eksotermno z endotermno. Vedno: končna minus začetna temperatura.« -/
theorem napaka_red (Et En C T₁ T₂ : ℝ) (hC : 0 < C) (h : sprosti Et En = C * (T₂ - T₁)) :
    T₁ - T₂ = -(T₂ - T₁) ∧ (0 < T₁ - T₂ ↔ Endotermna Et En) ∧ (T₁ - T₂ < 0 ↔ Eksotermna Et En) := by
  obtain ⟨h1, h2⟩ := znak Et En C T₁ T₂ hC h
  refine ⟨by ring, ?_, ?_⟩
  · rw [← h2]; constructor <;> intro _ <;> linarith
  · rw [← h1]; constructor <;> intro _ <;> linarith

example := napaka_red 0 10 2 20 25 (by norm_num) (by norm_num [sprosti])

/-- Napaka »pozabljen koeficient«: brez faktorja 2 bi bil nastanek 432 < 679 in bi reakcija napačno prišla endotermna.
trditev: KEM-OS-8/energija-pri-reakcijah#napaka-koeficient
besedilo: »**Pozabljen koeficient.** Pri $2\,\mathrm{HCl}$ nastaneta dve vezi $\mathrm{H{-}Cl}$, zato energijo ene vezi pomnožiš z $2$.« -/
theorem napaka_koeficient (hcl En : ℝ) (h1 : hcl = 432) (h : En = hcl + hcl) :
    En = 2 * hcl ∧ Eksotermna (436 + 243) En ∧ Endotermna (436 + 243) hcl := by
  subst h1 h; norm_num [Eksotermna, Endotermna]

example := napaka_koeficient 432 864 rfl (by norm_num)

/-- Povzetek: vrsta reakcije iz meritve temperature.
trditev: KEM-OS-8/energija-pri-reakcijah#povzetek-meritev
besedilo: »Iz meritve: $\Delta T = T_2 - T_1$; $\Delta T > 0$ eksotermna, $\Delta T < 0$ endotermna.« -/
theorem povzetek_meritev (Et En C T₁ T₂ D : ℝ) (hC : 0 < C) (hD : D = T₂ - T₁) (h : sprosti Et En = C * D) :
    (0 < D ↔ Eksotermna Et En) ∧ (D < 0 ↔ Endotermna Et En) := primer1_pravilo Et En C T₁ T₂ D hC hD h

example := povzetek_meritev 0 10 2 20 25 5 (by norm_num) (by norm_num) (by norm_num [sprosti])

/-- Povzetek: obratna reakcija ima obraten tok energije.
trditev: KEM-OS-8/energija-pri-reakcijah#povzetek-obratna
besedilo: »Obratna reakcija ima obraten tok energije« -/
theorem povzetek_obratna (Et En : ℝ) : sprosti En Et = -sprosti Et En ∧ (Endotermna Et En ↔ Eksotermna En Et) := by
  unfold sprosti Endotermna Eksotermna; exact ⟨by ring, Iff.rfl⟩

/-- Kviz 1: če nastanek vezi sprosti več, kot trganje porabi, gre energija v okolico.
trditev: KEM-OS-8/energija-pri-reakcijah#kviz1-nastanek
besedilo: »Če nastanek sprosti več, je reakcija eksotermna.« -/
theorem kviz1_nastanek (Et En : ℝ) (h : Et < En) : Eksotermna Et En ∧ 0 < sprosti Et En := ⟨h, sub_pos.2 h⟩

example := kviz1_nastanek 679 864 (by norm_num)

/-- Kviz 1: od razlike je odvisno, ali je reakcija eksotermna ali endotermna (pri neničelni razliki natanko eno od obojega).
trditev: KEM-OS-8/energija-pri-reakcijah#kviz1
besedilo: »Od razlike je odvisno, ali je reakcija eksotermna ali endotermna.« -/
theorem kviz1 (Et En : ℝ) (h : En - Et ≠ 0) : (Eksotermna Et En ↔ 0 < En - Et) ∧ (Endotermna Et En ↔ En - Et < 0) ∧
    (Eksotermna Et En ∨ Endotermna Et En) := by
  unfold Eksotermna Endotermna
  exact ⟨sub_pos.symm, sub_neg.symm, lt_or_gt_of_ne fun h1 => h (by rw [h1]; ring)⟩

example := kviz1 679 864 (by norm_num)

/-- Kviz 2: reakcija sprejme energijo natanko tedaj, ko gre za trganje več; tu je 1370 < 1852, zato gre presežek ven.
trditev: KEM-OS-8/energija-pri-reakcijah#kviz2-sprejme
besedilo: »Sprejme, če je za trganje potrebno več energije. Tu se ob nastanku vezi sprosti več, zato gre presežek ven.« -/
theorem kviz2_sprejme (Et En : ℝ) : (0 < sprejme Et En ↔ En < Et) ∧ (1370 : ℝ) < 1852 ∧ 0 < sprosti 1370 1852 := by
  unfold sprejme sprosti; exact ⟨sub_pos, by norm_num, by norm_num⟩

/-- Kviz 2, napačni odgovor 3222: seštevek obeh energij, prava razlika je 482.
trditev: KEM-OS-8/energija-pri-reakcijah#kviz2-sestel
besedilo: »Energiji si seštel. Porabljeni del moraš od sproščenega odšteti, ker se porabi za trganje vezi.« -/
theorem kviz2_sestel : (1370 + 1852 : ℝ) = 3222 ∧ sprosti 1370 1852 = 1852 - 1370 ∧ sprosti 1370 1852 ≠ 3222 := by
  norm_num [sprosti]

/-- Kviz 2: 1852 - 1370 = 482 kJ, reakcija je eksotermna.
trditev: KEM-OS-8/energija-pri-reakcijah#kviz2
besedilo: »$1852\,\mathrm{kJ} - 1370\,\mathrm{kJ} = 482\,\mathrm{kJ}$. Sprosti se več, kot se porabi, zato je reakcija eksotermna.« -/
theorem kviz2 : sprosti 1370 1852 = 1852 - 1370 ∧ (1852 - 1370 : ℝ) = 482 ∧ Eksotermna 1370 1852 := by
  norm_num [sprosti, Eksotermna]

/-- Kviz 3: 15 < 22, zato temperatura ni narasla.
trditev: KEM-OS-8/energija-pri-reakcijah#kviz3-narasla
besedilo: »Termometer je na koncu pokazal manj kot na začetku, zato temperatura ni mogla narasti.« -/
theorem kviz3_narasla (T₁ T₂ : ℝ) (h1 : T₁ = 22) (h2 : T₂ = 15) : T₂ < T₁ ∧ ¬ T₁ < T₂ := by subst h1 h2; norm_num

example := kviz3_narasla 22 15 rfl rfl

/-- Kviz 3: sprememba temperature je v kelvinih in v °C ista (T(K) = T(°C) + 273,15), zato enota ni težava.
trditev: KEM-OS-8/energija-pri-reakcijah#kviz3-enota
besedilo: »Enota ni težava, sprememba temperature v $^\circ\mathrm{C}$ je čisto pravilna. Težava je v vrstnem redu odštevanja.« -/
theorem kviz3_enota (T₁ T₂ : ℝ) : (T₂ + 273.15) - (T₁ + 273.15) = T₂ - T₁ ∧ (22 - 15 : ℝ) = -(15 - 22) := ⟨by ring, by norm_num⟩

/-- Kviz 3: končna minus začetna je 15 - 22 = -7; negativna sprememba pomeni ohladitev in energijo iz okolice.
trditev: KEM-OS-8/energija-pri-reakcijah#kviz3
besedilo: »Vedno računaj končna minus začetna temperatura. Negativna sprememba pomeni, da se je raztopina ohladila in je reakcija vzela toploto okolici.« -/
theorem kviz3 (Et En C : ℝ) (hC : 0 < C) (h : sprosti Et En = C * (15 - 22)) : (15 - 22 : ℝ) = -7 ∧ (15 : ℝ) < 22 ∧
    0 < sprejme Et En ∧ Endotermna Et En := by
  have h1 := (znak Et En C 22 15 hC h).2.1 (by norm_num)
  exact ⟨by norm_num, by norm_num, sub_pos.2 h1, h1⟩

example := kviz3 14 0 2 (by norm_num) (by norm_num [sprosti])

end Evklid.Lekcije.KEM_OS_8.EnergijaPriReakcijah
