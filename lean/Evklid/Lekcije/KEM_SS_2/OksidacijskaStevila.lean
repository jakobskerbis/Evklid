/-
vir: content/lessons/KEM-SS-2/oksidacijska-stevila.md
sha256: ebc46eb9c05e944b4f3aedb081c2a76c0d5289aa7cdb8536bb0fca8e38b41661
Model: snov ali ion je seznam parov (število atomov v formuli, oksidacijsko število atoma); `vsota` je vsota oksidacijskih
števil. Oksidacijska števila so racionalna (pri tiosulfatu je iskano povprečje). Pravilo »vsota je 0 v spojini in enaka naboju
v ionu« ter znana števila (O −2, H +1, K +1, Mg +2, Cl⁻ −1 …) so predpostavke nalog; rešitev je dokazana kot ↔.
Definicija iz lekcije je `os`: atom dobi za vsak vezni par (red vezi = število parov) −1, če je bolj elektronegativen od
partnerja, +1, če je manj, in 0 pri enakem atomu; vrstni red elektronegativnosti (Li < H < C < O < F) je iz lekcije.
Velja za nevtralne molekule brez formalnih nabojev. Rimska številka v Stockovem imenu je oksidacijsko število kovine,
grška predpona pa indeks v formuli.
Ni v Leanu: kje v vesolju so snovi, opis reaktorja in raketnih goriv, zgodba o posadki; elektronegativnosti same (podatek);
da so števila −1 pri F, +1 pri kovinah 1. skupine ipd. pravila za vse spojine (pravila 2–4 so dogovor); pravila poimenovanja
(končnica -id, opuščanje predpon); da perklorat rad sprejema elektrone; vprašanja nalog in razdelek s simboli.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_2.OksidacijskaStevila

/-- Vsota oksidacijskih števil: Σ (število atomov · oksidacijsko število). -/
def vsota (l : List (ℕ × ℚ)) : ℚ := (l.map fun p => (p.1 : ℚ) * p.2).sum

/-- Elementi, urejeni po elektronegativnosti: Li < H < C < O < F. -/
inductive El | Li | H | C | O | F
  deriving DecidableEq

/-- Mesto v vrstnem redu elektronegativnosti. -/
def El.en : El → ℕ
  | .Li => 0
  | .H => 1
  | .C => 2
  | .O => 3
  | .F => 4

/-- Delež atoma a pri enem veznem paru s partnerjem b: par dodelimo bolj elektronegativnemu. -/
def par (a b : El) : ℤ := if b.en < a.en then -1 else if a.en < b.en then 1 else 0

/-- Oksidacijsko število atoma a s seznamom (partner, red vezi). -/
def os (a : El) (vezi : List (El × ℕ)) : ℤ := (vezi.map fun p => (p.2 : ℤ) * par a p.1).sum

/-- Kar pri veznem paru en atom izgubi, drugi dobi (zato je vsota v nevtralni molekuli 0).
pomozno -/
theorem par_nasprotno (a b : El) : par a b + par b a = 0 := by
  cases a <;> cases b <;> decide

/-- Atomi v reakciji goriva. -/
inductive At | H | N | O
  deriving DecidableEq

/-- Število atomov elementa e na eni strani enačbe: seznam (koeficient, formula). -/
def atomi (stran : List (ℕ × List (At × ℕ))) (e : At) : ℕ :=
  (stran.map fun p => p.1 * ((p.2.filter fun q => q.1 = e).map Prod.snd).sum).sum

/-! ## Ioni in molekule -/

/-- 2 H₂O → 2 H₂ + O₂: na obeh straneh je enako atomov vsakega elementa.
trditev: KEM-SS-2/oksidacijska-stevila#elektroliza-vode
besedilo: »$2\,\mathrm{H_2O} \rightarrow 2\,\mathrm{H_2} + \mathrm{O_2}$« -/
theorem elektroliza_vode : ∀ e, atomi [(2, [(.H, 2), (.O, 1)])] e = atomi [(2, [(.H, 2)]), (1, [(.O, 2)])] e := by
  intro e; cases e <;> decide

/-- Iz 0,84 kg kisika: M(H₂O) = 18, M(O₂) = 32 (H 1, O 16), 2 mol vode na 1 mol kisika; vode je 0,945 kg (gostota 1 kg/L).
trditev: KEM-SS-2/oksidacijska-stevila#liter-vode
besedilo: »Za enega astronavta je to skoraj liter vode na dan« -/
theorem liter_vode (nV nO mV : ℝ) (hO : nV = 2 * nO) (h : nO * (2 * 16) = 840) (hm : mV = nV * (2 * 1 + 16) / 1000) :
    mV = 0.945 ∧ 0.9 < mV ∧ mV < 1 := by
  have : mV = 0.945 := by rw [hm, hO]; linarith
  rw [this]; norm_num

example := liter_vode 52.5 26.25 0.945 (by norm_num) (by norm_num) (by norm_num)

/-- NaCl: (+1) + (−1) = 0.
trditev: KEM-SS-2/oksidacijska-stevila#nacl
besedilo: »| $\mathrm{NaCl}$ | $\mathrm{Na^+}$ | $\mathrm{Cl^-}$ | $(+1) + (-1) = 0$ |« -/
theorem nacl : vsota [(1, 1), (1, -1)] = 0 := by norm_num [vsota]

/-- MgO: (+2) + (−2) = 0.
trditev: KEM-SS-2/oksidacijska-stevila#mgo
besedilo: »| $\mathrm{MgO}$ | $\mathrm{Mg^{2+}}$ | $\mathrm{O^{2-}}$ | $(+2) + (-2) = 0$ |« -/
theorem mgo : vsota [(1, 2), (1, -2)] = 0 := by norm_num [vsota]

/-- Fe₂O₃: 2·3 + 3·(−2) = 0.
trditev: KEM-SS-2/oksidacijska-stevila#fe2o3
besedilo: »| $\mathrm{Fe_2O_3}$ | $2 \cdot \mathrm{Fe^{3+}}$ | $3 \cdot \mathrm{O^{2-}}$ | $2 \cdot 3 + 3 \cdot (-2) = 0$ |« -/
theorem fe2o3 : vsota [(2, 3), (3, -2)] = 2 * 3 + 3 * (-2) ∧ vsota [(2, 3), (3, -2)] = 0 := by norm_num [vsota]

/-- Voda: kisik prevzame oba vezna para (−2), vsak vodik izgubi svojega (+1).
trditev: KEM-SS-2/oksidacijska-stevila#voda-naboj
besedilo: »Potem bi imel kisik dva elektrona več kot nevtralni atom, torej naboj $-2$, vsak vodik pa bi ostal brez svojega elektrona, torej $+1$.« -/
theorem voda_naboj : os .O [(.H, 1), (.H, 1)] = -2 ∧ os .H [(.O, 1)] = 1 := by decide

/-- H₂O: +1, −2, vsota 0.
trditev: KEM-SS-2/oksidacijska-stevila#mol-voda
besedilo: »H $+1$, O $-2$ | $0$ |« -/
theorem mol_voda : os .H [(.O, 1)] = 1 ∧ os .O [(.H, 1), (.H, 1)] = -2 ∧ vsota [(2, 1), (1, -2)] = 0 :=
  ⟨by decide, by decide, by norm_num [vsota]⟩

/-- CO₂ (O=C=O): +4, −2, vsota 0.
trditev: KEM-SS-2/oksidacijska-stevila#mol-co2
besedilo: »C $+4$, O $-2$ | $0$ |« -/
theorem mol_co2 : os .C [(.O, 2), (.O, 2)] = 4 ∧ os .O [(.C, 2)] = -2 ∧ vsota [(1, 4), (2, -2)] = 0 :=
  ⟨by decide, by decide, by norm_num [vsota]⟩

/-- CH₄: −4, +1, vsota 0.
trditev: KEM-SS-2/oksidacijska-stevila#mol-ch4
besedilo: »C $-4$, H $+1$ | $0$ |« -/
theorem mol_ch4 : os .C [(.H, 1), (.H, 1), (.H, 1), (.H, 1)] = -4 ∧ os .H [(.C, 1)] = 1 ∧ vsota [(1, -4), (4, 1)] = 0 :=
  ⟨by decide, by decide, by norm_num [vsota]⟩

/-- O₂ in H₂: pri enakih atomih je oksidacijsko število 0.
trditev: KEM-SS-2/oksidacijska-stevila#mol-element
besedilo: »V $\mathrm{O_2}$ si enaka atoma delita para enakomerno, zato ne dobi nobeden nič: oksidacijsko število je $0$.« -/
theorem mol_element : os .O [(.O, 2)] = 0 ∧ os .H [(.H, 1)] = 0 ∧ vsota [(2, 0)] = 0 :=
  ⟨by decide, by decide, by norm_num [vsota]⟩

/-- CO: iz x + (−2) = 0 sledi +2, med −4 in +4.
trditev: KEM-SS-2/oksidacijska-stevila#co
besedilo: »$+2$. Kisik ima $-2$, vsota v nevtralni molekuli mora biti $0$, zato ogljik $+2$. To je med $-4$ v metanu in $+4$ v ogljikovem dioksidu.« -/
theorem co (x : ℚ) : (vsota [(1, x), (1, -2)] = 0 ↔ x = 2) ∧ (-4 : ℚ) < 2 ∧ (2 : ℚ) < 4 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> intro h <;> linarith

/-- Ogljik s štirimi vezmi na H, C ali O ima lahko natanko vsa cela števila od −4 do +4.
trditev: KEM-SS-2/oksidacijska-stevila#ogljik-vsa
besedilo: »Ogljik lahko zavzame vsa števila od $-4$ do $+4$« -/
theorem ogljik_vsa (z : ℤ) : (∃ a b c d : El, a ∈ [El.H, .C, .O] ∧ b ∈ [El.H, .C, .O] ∧ c ∈ [El.H, .C, .O] ∧ d ∈ [El.H, .C, .O] ∧
    os .C [(a, 1), (b, 1), (c, 1), (d, 1)] = z) ↔ -4 ≤ z ∧ z ≤ 4 := by
  constructor
  · rintro ⟨a, b, c, d, -, -, -, -, rfl⟩
    cases a <;> cases b <;> cases c <;> cases d <;> decide
  · rintro ⟨h1, h2⟩
    interval_cases z
    · exact ⟨.H, .H, .H, .H, by decide⟩
    · exact ⟨.H, .H, .H, .C, by decide⟩
    · exact ⟨.H, .H, .C, .C, by decide⟩
    · exact ⟨.H, .C, .C, .C, by decide⟩
    · exact ⟨.C, .C, .C, .C, by decide⟩
    · exact ⟨.O, .C, .C, .C, by decide⟩
    · exact ⟨.O, .O, .C, .C, by decide⟩
    · exact ⟨.O, .O, .O, .C, by decide⟩
    · exact ⟨.O, .O, .O, .O, by decide⟩

/-- Ogljik z o vezmi na kisik in h vezmi na vodik ima o − h: več kisika ga pomakne v desno (+), več vodika v levo (−).
trditev: KEM-SS-2/oksidacijska-stevila#ogljik-premica
besedilo: »Bolj ko je ogljik vezan s kisikom, bolj desno je; bolj ko je vezan z vodikom, bolj levo.« -/
theorem ogljik_premica (o h : ℕ) : os .C [(.O, o), (.H, h)] = o - h ∧
    os .C [(.O, o), (.H, h)] < os .C [(.O, o + 1), (.H, h)] ∧ os .C [(.O, o), (.H, h + 1)] < os .C [(.O, o), (.H, h)] := by
  have e : ∀ m n : ℕ, os .C [(.O, m), (.H, n)] = m - n := by
    intro m n; simp [os, par, El.en]; omega
  rw [e, e, e]; push_cast
  refine ⟨rfl, ?_, ?_⟩ <;> omega

/-- NH₄⁺: x + 4·(+1) = +1 natanko za x = −3.
trditev: KEM-SS-2/oksidacijska-stevila#amonij
besedilo: »V amonijevem ionu $\mathrm{NH_4^+}$ ima vodik $+1$, ion pa naboj $+1$. Za dušik z neznanim številom $x$ zato velja $x + 4 \cdot (+1) = +1$ (enačba), torej $x = -3$.« -/
theorem amonij (x : ℚ) : vsota [(1, x), (4, 1)] = x + 4 * 1 ∧ (vsota [(1, x), (4, 1)] = 1 ↔ x = -3) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  refine ⟨by ring, ?_⟩
  constructor <;> intro h <;> linarith

/-- H₂O₂ (H–O–O–H): par med kisikoma si delita, zato −1; O v OF₂ ima +2.
trditev: KEM-SS-2/oksidacijska-stevila#izjeme
besedilo: »sta kisika povezana med sabo; ta par si delita enakomerno, zato ima vsak kisik le $-1$. V $\mathrm{OF_2}$ je fluor bolj elektronegativen od kisika, zato ima kisik $+2$.« -/
theorem izjeme : os .O [(.H, 1), (.O, 1)] = -1 ∧ os .O [(.F, 1), (.F, 1)] = 2 ∧ os .F [(.O, 1)] = -1 ∧
    vsota [(2, 1), (2, -1)] = 0 ∧ vsota [(1, 2), (2, -1)] = 0 :=
  ⟨by decide, by decide, by decide, by norm_num [vsota], by norm_num [vsota]⟩

/-- LiH: vodik je bolj elektronegativen, ima −1, litij +1, vsota 0.
trditev: KEM-SS-2/oksidacijska-stevila#lih
besedilo: »Vezni par zato dodelimo vodiku, ki dobi en elektron več: $-1$. Litij kot kovina 1. skupine ima $+1$, vsota je $0$.« -/
theorem lih : os .H [(.Li, 1)] = -1 ∧ os .Li [(.H, 1)] = 1 ∧ vsota [(1, 1), (1, -1)] = 0 :=
  ⟨by decide, by decide, by norm_num [vsota]⟩

/-- Stockov zapis: Cl ima −1, O −2; FeCl₂ → II, FeCl₃ → III, Cu₂O → I.
trditev: KEM-SS-2/oksidacijska-stevila#stock
besedilo: »$\mathrm{FeCl_2}$ je železov(II) klorid, $\mathrm{FeCl_3}$ železov(III) klorid, $\mathrm{Cu_2O}$ bakrov(I) oksid« -/
theorem stock (x : ℚ) : (vsota [(1, x), (2, -1)] = 0 ↔ x = 2) ∧ (vsota [(1, x), (3, -1)] = 0 ↔ x = 3) ∧
    (vsota [(2, x), (1, -2)] = 0 ↔ x = 1) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- SO₃: žveplo ima +6 (VI).
trditev: KEM-SS-2/oksidacijska-stevila#zveplov-vi
besedilo: »žveplov(VI) oksid za $\mathrm{SO_3}$« -/
theorem zveplov_vi (x : ℚ) : vsota [(1, x), (3, -2)] = 0 ↔ x = 6 := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> intro h <;> linarith

/-! ## Primer 1: Fe₂O₃ -/

/-- Pogoj nevtralnosti Fe₂O₃ je enačba 2x + 3·(−2) = 0 z edino rešitvijo 3.
trditev: KEM-SS-2/oksidacijska-stevila#p1-enacba
besedilo: »Vsota oksidacijskih števil v nevtralni spojini je $0$: enačba $2x + 3 \cdot (-2) = 0$« -/
theorem p1_enacba (x : ℚ) : vsota [(2, x), (3, -2)] = 2 * x + 3 * (-2) ∧ (2 * x + 3 * (-2) = 0 ↔ x = 3) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  refine ⟨by ring, ?_⟩
  constructor <;> intro h <;> linarith

/-- Trije kisiki: −6.
trditev: KEM-SS-2/oksidacijska-stevila#p1-kisiki
besedilo: »Trije kisiki prispevajo $3 \cdot (-2) = -6$.« -/
theorem p1_kisiki : vsota [(3, -2)] = 3 * (-2) ∧ vsota [(3, -2)] = -6 := by norm_num [vsota]

/-- 2x izravna −6: 2x = 6, x = 3.
trditev: KEM-SS-2/oksidacijska-stevila#p1-zelezo
besedilo: »Dva železova atoma morata to izravnati: $2x = 6$ (enačba), zato $x = +3$.« -/
theorem p1_zelezo (x : ℚ) : (vsota [(2, x), (3, -2)] = 0 ↔ 2 * x = 6) ∧ (2 * x = 6 ↔ x = 3) := by
  rw [(p1_enacba x).1]
  constructor <;> constructor <;> intro h <;> linarith

/-- Odgovor: železo v Fe₂O₃ ima natanko +3 (III).
trditev: KEM-SS-2/oksidacijska-stevila#p1-odgovor
besedilo: »Odgovor: železo ima v $\mathrm{Fe_2O_3}$ oksidacijsko število $+3$, zato se spojina imenuje železov(III) oksid.« -/
theorem p1_odgovor (x : ℚ) : vsota [(2, x), (3, -2)] = 0 ↔ x = 3 := (p1_zelezo x).1.trans (p1_zelezo x).2

/-! ## Primer 2: ClO₄⁻ -/

/-- Pogoj za ion: x + 4·(−2) = −1.
trditev: KEM-SS-2/oksidacijska-stevila#p2-enacba
besedilo: »Vsota oksidacijskih števil v ionu je enaka naboju iona: enačba $x + 4 \cdot (-2) = -1$« -/
theorem p2_enacba (x : ℚ) : vsota [(1, x), (4, -2)] = -1 ↔ x + 4 * (-2) = -1 := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> intro h <;> linarith

/-- Štirje kisiki: −8.
trditev: KEM-SS-2/oksidacijska-stevila#p2-kisiki
besedilo: »Štirje kisiki prispevajo $4 \cdot (-2) = -8$.« -/
theorem p2_kisiki : vsota [(4, -2)] = 4 * (-2) ∧ vsota [(4, -2)] = -8 := by norm_num [vsota]

/-- x − 8 = −1, ne 0 (za nevtralno bi bilo 8).
trditev: KEM-SS-2/oksidacijska-stevila#p2-vsota
besedilo: »Vsota mora biti $-1$, ne $0$, ker gre za ion: $x - 8 = -1$ (enačba).« -/
theorem p2_vsota (x : ℚ) : (vsota [(1, x), (4, -2)] = -1 ↔ x - 8 = -1) ∧ (x - 8 = -1 → x - 8 ≠ 0) := by
  rw [p2_enacba]
  constructor
  · constructor <;> intro h <;> linarith
  · intro h; rw [h]; norm_num

example := (p2_vsota 7).2 (by norm_num)

/-- x = −1 + 8 = 7.
trditev: KEM-SS-2/oksidacijska-stevila#p2-klor
besedilo: »Klor: $x = -1 + 8 = +7$.« -/
theorem p2_klor (x : ℚ) : (x - 8 = -1 ↔ x = -1 + 8) ∧ (-1 + 8 : ℚ) = 7 := by
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Odgovor: klor ima v perkloratu natanko +7.
trditev: KEM-SS-2/oksidacijska-stevila#p2-odgovor
besedilo: »klor ima v perkloratu $+7$« -/
theorem p2_odgovor (x : ℚ) : vsota [(1, x), (4, -2)] = -1 ↔ x = 7 := by
  rw [p2_enacba]; constructor <;> intro h <;> linarith

/-! ## Primer 3: hidrazin in didušikov tetroksid -/

/-- 2 N₂H₄ + N₂O₄ → 3 N₂ + 4 H₂O: na obeh straneh je enako atomov vsakega elementa.
trditev: KEM-SS-2/oksidacijska-stevila#p3-reakcija
besedilo: »$$2\,\mathrm{N_2H_4} + \mathrm{N_2O_4} \rightarrow 3\,\mathrm{N_2} + 4\,\mathrm{H_2O}$$« -/
theorem p3_reakcija : ∀ e, atomi [(2, [(.N, 2), (.H, 4)]), (1, [(.N, 2), (.O, 4)])] e =
    atomi [(3, [(.N, 2)]), (4, [(.H, 2), (.O, 1)])] e := by
  intro e; cases e <;> decide

/-- Enačbi za hidrazin in tetroksid iz pogoja nevtralnosti.
trditev: KEM-SS-2/oksidacijska-stevila#p3-enacbi
besedilo: »$\mathrm{N_2H_4}$: enačba $2x + 4 \cdot (+1) = 0$; $\mathrm{N_2O_4}$: enačba $2x + 4 \cdot (-2) = 0$; $\mathrm{N_2}$ je element« -/
theorem p3_enacbi (x : ℚ) : (vsota [(2, x), (4, 1)] = 0 ↔ 2 * x + 4 * 1 = 0) ∧
    (vsota [(2, x), (4, -2)] = 0 ↔ 2 * x + 4 * (-2) = 0) ∧ ∀ (a : El) (n : ℕ), os a [(a, n)] = 0 := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  refine ⟨?_, ?_, fun a n => by simp [os, par]⟩ <;> constructor <;> intro h <;> linarith

/-- Hidrazin: x = −2.
trditev: KEM-SS-2/oksidacijska-stevila#p3-hidrazin
besedilo: »Hidrazin: $2x + 4 = 0$ (enačba), zato $x = -2$.« -/
theorem p3_hidrazin (x : ℚ) : (vsota [(2, x), (4, 1)] = 0 ↔ 2 * x + 4 = 0) ∧ (2 * x + 4 = 0 ↔ x = -2) := by
  rw [(p3_enacbi x).1]
  constructor <;> constructor <;> intro h <;> linarith

/-- Tetroksid: x = +4.
trditev: KEM-SS-2/oksidacijska-stevila#p3-tetroksid
besedilo: »Tetroksid: $2x - 8 = 0$ (enačba), zato $x = +4$.« -/
theorem p3_tetroksid (x : ℚ) : (vsota [(2, x), (4, -2)] = 0 ↔ 2 * x - 8 = 0) ∧ (2 * x - 8 = 0 ↔ x = 4) := by
  rw [(p3_enacbi x).2.1]
  constructor <;> constructor <;> intro h <;> linarith

/-- Oddani elektroni: število atomov · (oksidacijsko število po reakciji − pred njo). -/
def oddani (n : ℕ) (pred po : ℚ) : ℚ := n * (po - pred)

/-- V 2 N₂H₄ so 4 atomi N; vsak izgubi 0 − (−2) = 2 elektrona, skupaj 8.
trditev: KEM-SS-2/oksidacijska-stevila#p3-izgubi
besedilo: »V $2\,\mathrm{N_2H_4}$ so štirje dušikovi atomi. Vsak se dvigne z $-2$ na $0$. Višje število pomeni manj elektronov, torej vsak izgubi $2$ elektrona: skupaj $4 \cdot 2 = 8$ elektronov.« -/
theorem p3_izgubi (x : ℚ) (hx : vsota [(2, x), (4, 1)] = 0) : atomi [(2, [(.N, 2), (.H, 4)])] .N = 4 ∧
    oddani 1 x 0 = 2 ∧ oddani 4 x 0 = 4 * 2 ∧ oddani 4 x 0 = 8 := by
  have h : x = -2 := (p3_hidrazin x).2.1 ((p3_hidrazin x).1.1 hx)
  subst h
  exact ⟨by decide, by norm_num [oddani], by norm_num [oddani], by norm_num [oddani]⟩

example := p3_izgubi (-2) (by norm_num [vsota])

/-- V N₂O₄ sta 2 atoma N; vsak pridobi 4 elektrone, skupaj 8.
trditev: KEM-SS-2/oksidacijska-stevila#p3-pridobi
besedilo: »V $\mathrm{N_2O_4}$ sta dva dušikova atoma. Vsak pade s $+4$ na $0$, torej pridobi $4$ elektrone: skupaj $2 \cdot 4 = 8$ elektronov.« -/
theorem p3_pridobi (x : ℚ) (hx : vsota [(2, x), (4, -2)] = 0) : atomi [(1, [(.N, 2), (.O, 4)])] .N = 2 ∧
    -oddani 1 x 0 = 4 ∧ -oddani 2 x 0 = 2 * 4 ∧ -oddani 2 x 0 = 8 := by
  have h : x = 4 := (p3_tetroksid x).2.1 ((p3_tetroksid x).1.1 hx)
  subst h
  exact ⟨by decide, by norm_num [oddani], by norm_num [oddani], by norm_num [oddani]⟩

example := p3_pridobi 4 (by norm_num [vsota])

/-- Odgovor: −2, +4, 0; oddanih in prejetih elektronov je enako (8).
trditev: KEM-SS-2/oksidacijska-stevila#p3-odgovor
besedilo: »dušik ima v hidrazinu $-2$, v tetroksidu $+4$, v plinastem dušiku $0$. Hidrazin izgubi $8$ elektronov, tetroksid jih pridobi prav toliko.« -/
theorem p3_odgovor (x y : ℚ) (hx : vsota [(2, x), (4, 1)] = 0) (hy : vsota [(2, y), (4, -2)] = 0) :
    x = -2 ∧ y = 4 ∧ oddani 4 x 0 = 8 ∧ -oddani 2 y 0 = 8 ∧ oddani 4 x 0 + oddani 2 y 0 = 0 := by
  have h1 := p3_izgubi x hx
  have h2 := p3_pridobi y hy
  exact ⟨(p3_hidrazin x).2.1 ((p3_hidrazin x).1.1 hx), (p3_tetroksid y).2.1 ((p3_tetroksid y).1.1 hy), h1.2.2.2, h2.2.2.2,
    by linarith [h1.2.2.2, h2.2.2.2]⟩

example := p3_odgovor (-2) 4 (by norm_num [vsota]) (by norm_num [vsota])

/-! ## Primer 4: H₂SO₄ -/

/-- Pogoj nevtralnosti H₂SO₄.
trditev: KEM-SS-2/oksidacijska-stevila#p4-enacba
besedilo: »Enačba $2 \cdot (+1) + x + 4 \cdot (-2) = 0$« -/
theorem p4_enacba (x : ℚ) : vsota [(2, 1), (1, x), (4, -2)] = 0 ↔ 2 * 1 + x + 4 * (-2) = 0 := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> intro h <;> linarith

/-- Vodika: +2.
trditev: KEM-SS-2/oksidacijska-stevila#p4-vodik
besedilo: »Vodika prispevata $2 \cdot (+1) = +2$.« -/
theorem p4_vodik : vsota [(2, 1)] = 2 * 1 ∧ vsota [(2, 1)] = 2 := by norm_num [vsota]

/-- Kisiki: −8.
trditev: KEM-SS-2/oksidacijska-stevila#p4-kisik
besedilo: »Kisiki prispevajo $4 \cdot (-2) = -8$.« -/
theorem p4_kisik : vsota [(4, -2)] = 4 * (-2) ∧ vsota [(4, -2)] = -8 := by norm_num [vsota]

/-- Žveplo +6 s preizkusom.
trditev: KEM-SS-2/oksidacijska-stevila#p4-zveplo
besedilo: »$+2 + x - 8 = 0$, torej $x = +6$. Preizkus: $+2 + 6 - 8 = 0$.« -/
theorem p4_zveplo (x : ℚ) : (vsota [(2, 1), (1, x), (4, -2)] = 0 ↔ 2 + x - 8 = 0) ∧ (2 + x - 8 = 0 ↔ x = 6) ∧
    (2 + 6 - 8 : ℚ) = 0 := by
  rw [p4_enacba]
  refine ⟨?_, ?_, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-! ## Pogoste napake -/

/-- Perklorat: vsota za vse atome je −1, klor ima +7; s klorom −1 vsota ne bi bila −1.
trditev: KEM-SS-2/oksidacijska-stevila#napaka-ion
besedilo: »Naboj $-1$ je vsota za vse atome skupaj; klor ima $+7$.« -/
theorem napaka_ion : vsota [(1, 7), (4, -2)] = -1 ∧ vsota [(1, -1), (4, -2)] ≠ -1 := by norm_num [vsota]

/-- Brez indeksov: x + (−2) = 0 da 2, pravilna enačba 2x + 3·(−2) = 0 pa 3.
trditev: KEM-SS-2/oksidacijska-stevila#napaka-indeks
besedilo: »zapiše $x + (-2) = 0$ in dobi $+2$. Vsako oksidacijsko število pomnoži s številom atomov v formuli: $2x + 3 \cdot (-2) = 0$ (enačba)« -/
theorem napaka_indeks (x : ℚ) : (x + (-2) = 0 ↔ x = 2) ∧ (2 * x + 3 * (-2) = 0 ↔ x = 3) ∧ vsota [(2, 2), (3, -2)] ≠ 0 := by
  refine ⟨?_, (p1_enacba x).2, by norm_num [vsota]⟩
  constructor <;> intro h <;> linarith

/-- V O₂ je število 0.
trditev: KEM-SS-2/oksidacijska-stevila#napaka-element
besedilo: »V elementu si atomi elektrone delijo enakomerno, zato je število $0$.« -/
theorem napaka_element (a : El) (n : ℕ) : os a [(a, n)] = 0 := by simp [os, par]

/-- H₂O₂ s kisikom −2 bi dal vodiku +2, vodik z eno vezjo pa ima največ +1; pri peroksidu je kisik −1, v OF₂ +2.
trditev: KEM-SS-2/oksidacijska-stevila#napaka-peroksid
besedilo: »**Kisik vedno $-2$.** V $\mathrm{H_2O_2}$ bi potem vodik dobil $+2$, kar je nemogoče, saj ima vodik en sam elektron. Pri peroksidih ima kisik $-1$, v $\mathrm{OF_2}$ pa $+2$.« -/
theorem napaka_peroksid (x : ℚ) : (vsota [(2, x), (2, -2)] = 0 ↔ x = 2) ∧ os .H [(.O, 1)] = 1 ∧ os .O [(.H, 1), (.O, 1)] = -1 ∧
    os .O [(.F, 1), (.F, 1)] = 2 ∧ ∀ a, os .H [(a, 1)] ≤ 1 := by
  refine ⟨?_, by decide, by decide, by decide, fun a => by cases a <;> decide⟩
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> intro h <;> linarith

/-- Povzetek: ogljik −4 v CH₄ in +4 v CO₂, dušik −3 v NH₄⁺ in +4 v N₂O₄.
trditev: KEM-SS-2/oksidacijska-stevila#povzetek-razlicna
besedilo: »ogljik od $-4$ ($\mathrm{CH_4}$) do $+4$ ($\mathrm{CO_2}$), dušik od $-3$ ($\mathrm{NH_4^+}$) do $+4$ ($\mathrm{N_2O_4}$)« -/
theorem povzetek_razlicna (x : ℚ) : (vsota [(1, x), (4, 1)] = 0 ↔ x = -4) ∧ (vsota [(1, x), (2, -2)] = 0 ↔ x = 4) ∧
    (vsota [(1, x), (4, 1)] = 1 ↔ x = -3) ∧ (vsota [(2, x), (4, -2)] = 0 ↔ x = 4) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  refine ⟨?_, ?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-! ## Korak za korakom: KMnO₄ in K₂Cr₂O₇ -/

/-- K prispeva +1, štirje kisiki −8.
trditev: KEM-SS-2/oksidacijska-stevila#kmno-prispevki
besedilo: »Pomnoži z indeksi: K prispeva $+1$, kisiki $4 \cdot (-2) = -8$.« -/
theorem kmno_prispevki : vsota [(1, 1)] = 1 ∧ vsota [(4, -2)] = 4 * (-2) ∧ vsota [(4, -2)] = -8 := by norm_num [vsota]

/-- Nevtralnost KMnO₄: 1 + x − 8 = 0.
trditev: KEM-SS-2/oksidacijska-stevila#kmno-enacba
besedilo: »Snov je nevtralna, vsota je $0$: $1 + x - 8 = 0$ (enačba).« -/
theorem kmno_enacba (x : ℚ) : vsota [(1, 1), (1, x), (4, -2)] = 0 ↔ 1 + x - 8 = 0 := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> intro h <;> linarith

/-- Mangan ima natanko +7.
trditev: KEM-SS-2/oksidacijska-stevila#kmno-resitev
besedilo: »Reši: $x = 8 - 1 = 7$, mangan ima $+7$.« -/
theorem kmno_resitev (x : ℚ) : (8 - 1 : ℚ) = 7 ∧ (vsota [(1, 1), (1, x), (4, -2)] = 0 ↔ x = 7) := by
  rw [kmno_enacba]
  refine ⟨by norm_num, ?_⟩
  constructor <;> intro h <;> linarith

/-- Preizkus: 1 + 7 − 8 = 0.
trditev: KEM-SS-2/oksidacijska-stevila#kmno-preizkus
besedilo: »Preizkus: $+1 + 7 - 8 = 0$.« -/
theorem kmno_preizkus : (1 + 7 - 8 : ℚ) = 0 ∧ vsota [(1, 1), (1, 7), (4, -2)] = 0 := by norm_num [vsota]

/-- K₂Cr₂O₇: +2, −14, kroma skupaj +12, vsak +6.
trditev: KEM-SS-2/oksidacijska-stevila#dikromat
besedilo: »kalija prispevata $+2$, sedem kisikov $-14$. Dva kroma morata prispevati $+12$, torej ima vsak $+6$.« -/
theorem dikromat (x : ℚ) : vsota [(2, 1)] = 2 ∧ vsota [(7, -2)] = -14 ∧
    (vsota [(2, 1), (2, x), (7, -2)] = 0 ↔ vsota [(2, x)] = 12) ∧ (vsota [(2, x)] = 12 ↔ x = 6) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-! ## Preveri se -/

/-- H₂O₂ s kisikom −2 in vodikom +1: 2 − 4 = −2, ne 0.
trditev: KEM-SS-2/oksidacijska-stevila#k-peroksid-napaka
besedilo: »Vsota bi bila $2 - 4 = -2$, molekula pa je nevtralna.« -/
theorem k_peroksid_napaka : vsota [(2, 1), (2, -2)] = 2 - 4 ∧ vsota [(2, 1), (2, -2)] = -2 ∧ vsota [(2, 1), (2, -2)] ≠ 0 := by
  norm_num [vsota]

/-- H₂O₂: kisik (vez s H in z O) ima −1, vodik +1, vsota 0.
trditev: KEM-SS-2/oksidacijska-stevila#k-peroksid
besedilo: »Vez med kisikoma si delita enakomerno, vsak kisik prevzame le par z vodikom: $2 \cdot (+1) + 2 \cdot (-1) = 0$.« -/
theorem k_peroksid : par .O .O = 0 ∧ par .O .H = -1 ∧ os .O [(.H, 1), (.O, 1)] = -1 ∧ os .H [(.O, 1)] = 1 ∧
    vsota [(2, 1), (2, -1)] = 2 * 1 + 2 * (-1) ∧ (2 * 1 + 2 * (-1) : ℚ) = 0 :=
  ⟨by decide, by decide, by decide, by decide, by norm_num [vsota], by norm_num⟩

/-- SOₙ: žveplo ima 2n, vsak dodaten kisik ga zviša za 2.
trditev: KEM-SS-2/oksidacijska-stevila#k-kisik-dva
besedilo: »Vsak dodaten kisik zviša število za $2$.« -/
theorem k_kisik_dva (n : ℕ) (x y : ℚ) (hx : vsota [(1, x), (n, -2)] = 0) (hy : vsota [(1, y), (n + 1, -2)] = 0) :
    x = 2 * n ∧ y = x + 2 := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil] at hx hy
  push_cast at hx hy
  constructor <;> linarith

example := k_kisik_dva 2 4 6 (by norm_num [vsota]) (by norm_num [vsota])

/-- SO₂: +4, SO₃: +6.
trditev: KEM-SS-2/oksidacijska-stevila#k-so2-so3
besedilo: »V $\mathrm{SO_2}$ ima žveplo $+4$, v $\mathrm{SO_3}$ $+6$: vsak kisik doda $-2$, ki ga mora žveplo izravnati.« -/
theorem k_so2_so3 (x y : ℚ) : (vsota [(1, x), (2, -2)] = 0 ↔ x = 4) ∧ (vsota [(1, y), (3, -2)] = 0 ↔ y = 6) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> constructor <;> intro h <;> linarith

/-- MO₃ s kovino +3: 3 − 6 = −3, ne 0.
trditev: KEM-SS-2/oksidacijska-stevila#k-mo3
besedilo: »Vsota bi bila $3 - 6 = -3$, ne $0$.« -/
theorem k_mo3 : vsota [(1, 3), (3, -2)] = 3 - 6 ∧ vsota [(1, 3), (3, -2)] = -3 ∧ vsota [(1, 3), (3, -2)] ≠ 0 := by norm_num [vsota]

/-- M₃O₂ s kovino +3: 5, ne 0.
trditev: KEM-SS-2/oksidacijska-stevila#k-m3o2
besedilo: »Indeksa sta zamenjana: $3 \cdot 3 + 2 \cdot (-2) = 5$, ne $0$.« -/
theorem k_m3o2 : vsota [(3, 3), (2, -2)] = 3 * 3 + 2 * (-2) ∧ vsota [(3, 3), (2, -2)] = 5 ∧ vsota [(3, 3), (2, -2)] ≠ 0 := by
  norm_num [vsota]

/-- MO: kovina bi imela +2.
trditev: KEM-SS-2/oksidacijska-stevila#k-mo
besedilo: »V $\mathrm{MO}$ bi imela kovina $+2$, kot magnezij v $\mathrm{MgO}$.« -/
theorem k_mo (x : ℚ) : vsota [(1, x), (1, -2)] = 0 ↔ x = 2 := (co x).1

/-- M₂O₃: 2·3 + 3·(−2) = 0; vsaka formula MₐO_b s kovino +3 ima 3a = 2b, zato je a = 2k, b = 3k (najmanjša je M₂O₃).
trditev: KEM-SS-2/oksidacijska-stevila#k-m2o3
besedilo: »$2 \cdot (+3) + 3 \cdot (-2) = 0$, kot pri $\mathrm{Fe_2O_3}$ na Marsu.« -/
theorem k_m2o3 : (2 * 3 + 3 * (-2) : ℚ) = 0 ∧ ∀ a b : ℕ, vsota [(a, 3), (b, -2)] = 0 ↔ ∃ k, a = 2 * k ∧ b = 3 * k := by
  refine ⟨by norm_num, ?_⟩
  intro a b
  have e : vsota [(a, 3), (b, -2)] = 0 ↔ 3 * a = 2 * b := by
    simp only [vsota, List.map, List.sum_cons, List.sum_nil]
    constructor
    · intro h
      have : (3 * a : ℚ) = 2 * b := by linarith
      exact_mod_cast this
    · intro h
      have : (3 * a : ℚ) = 2 * b := by exact_mod_cast h
      linarith
  rw [e]
  constructor
  · intro h; exact ⟨a / 2, by omega, by omega⟩
  · rintro ⟨k, rfl, rfl⟩; ring

/-- 14 je skupni prispevek obeh klorov v Mg(ClO₄)₂, na en klor 7.
trditev: KEM-SS-2/oksidacijska-stevila#k-mg-14
besedilo: »$+14$ je skupni prispevek obeh klorov. Deliti ga moraš z $2$.« -/
theorem k_mg_14 (x : ℚ) (h : vsota [(1, 2), (2, x), (8, -2)] = 0) : vsota [(2, x)] = 14 ∧ x = 14 / 2 := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil] at h ⊢
  push_cast at h ⊢
  constructor <;> linarith

example := k_mg_14 7 (by norm_num [vsota])

/-- Mg(ClO₄)₂: 2 + 2x − 16 = 0, 2x = 14, x = 7, enako kot v ClO₄⁻.
trditev: KEM-SS-2/oksidacijska-stevila#k-mg
besedilo: »Mg $+2$, osem kisikov $-16$: $2 + 2x - 16 = 0$, $2x = 14$, $x = +7$. Enako kot v $\mathrm{ClO_4^-}$, saj gre za isti ion.« -/
theorem k_mg (x : ℚ) : vsota [(8, -2)] = -16 ∧ (vsota [(1, 2), (2, x), (8, -2)] = 0 ↔ 2 + 2 * x - 16 = 0) ∧
    (2 + 2 * x - 16 = 0 ↔ 2 * x = 14) ∧ (2 * x = 14 ↔ x = 7) ∧ (vsota [(1, x), (4, -2)] = -1 ↔ x = 7) := by
  refine ⟨by norm_num [vsota], ?_, ?_, ?_, p2_odgovor x⟩
  · simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
    constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith

/-- Cr₂O₇²⁻: z vsoto 0 namesto −2 dobiš 7, prav je 6.
trditev: KEM-SS-2/oksidacijska-stevila#k-cr-7
besedilo: »Pozabil si na naboj iona: vsota oksidacijskih števil je $-2$, ne $0$.« -/
theorem k_cr_7 (x : ℚ) : (vsota [(2, x), (7, -2)] = 0 ↔ x = 7) ∧ vsota [(2, 7), (7, -2)] ≠ -2 := by
  refine ⟨?_, by norm_num [vsota]⟩
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> intro h <;> linarith

/-- Cr₂O₇²⁻: 12 je vsota za oba kroma, vsak ima polovico.
trditev: KEM-SS-2/oksidacijska-stevila#k-cr-12
besedilo: »To je vsota za oba atoma kroma. Vsak ima polovico.« -/
theorem k_cr_12 (x : ℚ) (h : vsota [(2, x), (7, -2)] = -2) : vsota [(2, x)] = 12 ∧ x = 12 / 2 := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil] at h ⊢
  push_cast at h ⊢
  constructor <;> linarith

example := k_cr_12 6 (by norm_num [vsota])

/-- Cr₂O₇²⁻: 2x + 7·(−2) = −2, 2x = 12, x = 6.
trditev: KEM-SS-2/oksidacijska-stevila#k-cr
besedilo: »$2x + 7 \cdot (-2) = -2$, $2x = 12$, $x = +6$.« -/
theorem k_cr (x : ℚ) : (vsota [(2, x), (7, -2)] = -2 ↔ 2 * x + 7 * (-2) = -2) ∧ (2 * x + 7 * (-2) = -2 ↔ 2 * x = 12) ∧
    (2 * x = 12 ↔ x = 6) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- S₂O₃²⁻: z vsoto 0 namesto −2 dobiš 3.
trditev: KEM-SS-2/oksidacijska-stevila#k-s-3
besedilo: »Pozabil si na naboj iona: vsota oksidacijskih števil je $-2$, ne $0$.« -/
theorem k_s_3 (x : ℚ) : (vsota [(2, x), (3, -2)] = 0 ↔ x = 3) ∧ vsota [(2, 3), (3, -2)] ≠ -2 :=
  ⟨p1_odgovor x, by norm_num [vsota]⟩

/-- S₂O₃²⁻: brez indeksa (x namesto 2x) dobiš 4.
trditev: KEM-SS-2/oksidacijska-stevila#k-s-4
besedilo: »Upoštevati moraš indeks: žveplova atoma sta dva, zato $2x$.« -/
theorem k_s_4 (x : ℚ) : (vsota [(1, x), (3, -2)] = -2 ↔ x = 4) ∧ vsota [(2, 4), (3, -2)] ≠ -2 := by
  refine ⟨?_, by norm_num [vsota]⟩
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> intro h <;> linarith

/-- S₂O₃²⁻: 2x + 3·(−2) = −2, 2x = 4, x = 2.
trditev: KEM-SS-2/oksidacijska-stevila#k-s
besedilo: »$2x + 3 \cdot (-2) = -2$, $2x = 4$, $x = +2$.« -/
theorem k_s (x : ℚ) : (vsota [(2, x), (3, -2)] = -2 ↔ 2 * x + 3 * (-2) = -2) ∧ (2 * x + 3 * (-2) = -2 ↔ 2 * x = 4) ∧
    (2 * x = 4 ↔ x = 2) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- CuCl₂: x + 2·(−1) = 0 natanko za +2 (II).
trditev: KEM-SS-2/oksidacijska-stevila#k-cu
besedilo: »Baker: $x + 2 \cdot (-1) = 0$, torej $+2$ in Stockov zapis bakrov(II) klorid« -/
theorem k_cu (x : ℚ) : (vsota [(1, x), (2, -1)] = 0 ↔ x + 2 * (-1) = 0) ∧ (x + 2 * (-1) = 0 ↔ x = 2) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> constructor <;> intro h <;> linarith

end Evklid.Lekcije.KEM_SS_2.OksidacijskaStevila
