/-
vir: content/lessons/FIZ-OS-9/elektricni-tok-in-napetost.md
sha256: 8649f8506d3251285cf1d9092dc279fa956f18d7e25948d63e4afd8689254db7
Model: količine so realna števila v osnovnih enotah SI (A, s, As, V; vse 1), pretvorbe so faktorji: `mA` = 1/1000 A, `min` = 60 s,
`h` = 3600 s, `mAh` = mA·h. Tok je `tok e t` = e/t (elektrina e v času t). Krog z eno potjo: tokovi I₀, I₁, … na zaporednih mestih, med dvema mestoma se elektrina
ne kopiči in ne izgublja (ohranitev naboja). Napetost med točkama je razlika potencialov; žica je idealna (med njenima koncema 0 V), kar je v lekciji
»skoraj 0 V«. »≈« in »približno« sta dokazana z mejami.
Ni v Leanu: izmerjene vrednosti in tipične vrednosti v kuhinji, definicija ampera in volta, smer toka in gibanje elektronov, zgradba in vezava
merilnikov, velik tok skozi vzporedno vezan ampermeter in varovalka, zgodba o elektronu, varnost, simulacija, navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.ElektricniTokInNapetost

/-- Električni tok: elektrina e v času t. -/
noncomputable def tok (e t : ℝ) : ℝ := e / t
/-- Miliamper v amperih. -/
noncomputable def mA : ℝ := 1 / 1000
/-- Minuta v sekundah. -/
def min : ℝ := 60
/-- Ura v sekundah. -/
def h : ℝ := 60 * min
/-- Miliamperska ura v As. -/
noncomputable def mAh : ℝ := mA * h

local macro "enote" : tactic => `(tactic| norm_num [tok, mA, min, h, mAh])

/-- Tri oblike (t, I > 0).
pomozno -/
theorem tri_oblike {I e t : ℝ} (ht : 0 < t) (hI : 0 < I) : (I = tok e t ↔ e = I * t) ∧ (I = tok e t ↔ t = e / I) := by
  unfold tok
  refine ⟨by rw [eq_div_iff ht.ne', eq_comm], ?_⟩
  rw [eq_div_iff ht.ne', eq_div_iff hI.ne', mul_comm]

/-! ## Razlaga -/

/-- Prvi vzorec: elektrina v eni sekundi za tri naprave iz tabele; lučka ima najmanjši, kuhalnik največji tok.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#v-sekundi
besedilo: »kuhalnik $9\,\mathrm{As}$ v vsaki sekundi, pečica $5\,\mathrm{As}$, lučka le $0{,}15\,\mathrm{As}$.« -/
theorem v_sekundi : tok 90 10 = 9 ∧ tok 50 10 = 5 ∧ tok 3 20 = 0.15 ∧ tok 3 20 < tok 50 10 ∧ tok 50 10 < tok 90 10 := by enote

/-- Enota: tok I v času t = 1 je 1 A natanko pri elektrini 1 As; miliamperi.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#amper
besedilo: »$1\,\mathrm{As}$ je elektrina, ki preteče v $1\,\mathrm{s}$ pri toku $1\,\mathrm{A}$. Manjše tokove pišemo v miliamperih: $1\,\mathrm{A} = 1000\,\mathrm{mA}$« -/
theorem amper (e : ℝ) : (tok e 1 = 1 ↔ e = 1) ∧ 1 = 1000 * mA := by
  refine ⟨by simp [tok], by enote⟩

/-- Tabela: pred žarnico in za njo je tok enak (ohranitev naboja v žarnici: kar priteče, to odteče).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#premisli-mesto
besedilo: »Enako, $0{,}30\,\mathrm{A}$. Elektroni se v žarnici ne porabijo, ampak krožijo. Kolikor jih vstopi v žarnico, toliko jih izstopi.« -/
theorem premisli_mesto (I₁ I₂ I₃ : ℝ) (h₁ : I₁ = 0.30) (z : I₁ - I₂ = 0) (s : I₂ - I₃ = 0) : I₃ = 0.30 ∧ I₂ = I₁ := by
  constructor <;> linarith

example := premisli_mesto 0.3 0.3 0.3 (by norm_num) (by norm_num) (by norm_num)

/-- Krog z eno potjo in poljubno mnogo mesti: na vsakem odseku je pritok enak odtoku.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#povsod-enak
besedilo: »v krogu z eno potjo je tok povsod enak.« -/
theorem povsod_enak (n : ℕ) (I : ℕ → ℝ) (o : ∀ k < n, I k - I (k + 1) = 0) : ∀ k ≤ n, I k = I 0 := by
  intro k
  induction k with
  | zero => intro _; rfl
  | succ k ih => intro hk; linarith [ih (by omega), o k (by omega)]

example := povsod_enak 3 (fun _ => 0.3) (fun _ _ => by norm_num) 2 (by norm_num)

/-- Tretji vzorec: točke a (pol +), b in c (konca žarnice), d (pol −); žici ab in cd sta brez napetosti: na žarnici je napetost baterije.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#tabela-zarnica
besedilo: »| na koncih žarnice | sklenjeno | $4{,}5\,\mathrm{V}$ |« -/
theorem tabela_zarnica (a b c d : ℝ) (bat : a - d = 4.5) (z₁ : a - b = 0) (z₂ : c - d = 0) : b - c = 4.5 := by linarith

example := tabela_zarnica 4.5 4.5 0 0 (by norm_num) (by norm_num) (by norm_num)

/-- Tretji vzorec: odprto stikalo, skozi žarnico z uporom R teče tok 0, zato na njej ni napetosti (Ohmov zakon).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#tabela-odprto
besedilo: »| na koncih žarnice | odprto | $0\,\mathrm{V}$ |« -/
theorem tabela_odprto (R I U : ℝ) (ohm : U = R * I) (odprto : I = 0) : U = 0 := by rw [ohm, odprto, mul_zero]

example := tabela_odprto 15 0 0 (by norm_num) rfl

/-! ## Rešeni primeri -/

/-- Primer 1: grelec kuhalnika.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#kuhalnik
besedilo: »$I = \dfrac{540\,\mathrm{As}}{60\,\mathrm{s}} = 9\,\mathrm{A}$.« -/
theorem kuhalnik : tok 540 60 = 540 / 60 ∧ (540 : ℝ) / 60 = 9 := by enote

/-- Primer 1, odgovor: enako kot v tabeli kuhinjskih naprav (90 As v 10 s).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#kuhalnik-odgovor
besedilo: »skozi grelec teče tok $9\,\mathrm{A}$, kar se ujema s tabelo kuhinjskih naprav.« -/
theorem kuhalnik_odgovor : tok 540 60 = 9 ∧ tok 540 60 = tok 90 10 := by enote

/-- Primer 2: pričakovani tok je nad manjšim območjem in pod večjim.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#mesalnik-obmocje
besedilo: »$0{,}8\,\mathrm{A} = 800\,\mathrm{mA}$, kar je več kot $200\,\mathrm{mA}$. Zato izberemo območje $10\,\mathrm{A}$« -/
theorem mesalnik_obmocje : 0.8 = 800 * mA ∧ 200 * mA < 0.8 ∧ (0.8 : ℝ) < 10 := by enote

/-- Primer 2: elektrina pri toku 0,75 A v 1 min.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#mesalnik-elektrina
besedilo: »$e = 0{,}75\,\mathrm{A} \cdot 60\,\mathrm{s} = 45\,\mathrm{As}$.« -/
theorem mesalnik_elektrina (e : ℝ) : (0.75 = tok e (1 * min) ↔ e = 0.75 * 60) ∧ (0.75 : ℝ) * 60 = 45 := by
  refine ⟨?_, by norm_num⟩
  rw [(tri_oblike (by enote) (by norm_num)).1]; enote

/-- Primer 2, odgovor.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#mesalnik-odgovor
besedilo: »v eni minuti skozi motor preteče $45\,\mathrm{As}$.« -/
theorem mesalnik_odgovor (e : ℝ) (he : 0.75 = tok e (1 * min)) : e = 45 := by
  rw [(mesalnik_elektrina e).1.1 he]; norm_num

example := mesalnik_odgovor 45 (by enote)

/-- Primer 3, obrazca (I, t > 0).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#baterija-obrazca
besedilo: »$t = \dfrac{e}{I}$, nato $e = I \cdot t$ v osnovnih enotah« -/
theorem baterija_obrazca (I e t : ℝ) (ht : 0 < t) (hI : 0 < I) (k : I = tok e t) : t = e / I ∧ e = I * t :=
  ⟨(tri_oblike ht hI).2.1 k, (tri_oblike ht hI).1.1 k⟩

example := baterija_obrazca 9 540 60 (by norm_num) (by norm_num) (by enote)

/-- Primer 3, 1. korak, v obe smeri (I, t > 0).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#baterija-cas-obrazec
besedilo: »Iz $I = \dfrac{e}{t}$ izrazimo čas: $t = \dfrac{e}{I}$, ker iščemo čas, ne toka.« -/
theorem baterija_cas_obrazec (I e t : ℝ) (ht : 0 < t) (hI : 0 < I) : I = e / t ↔ t = e / I := (tri_oblike ht hI).2

example := baterija_cas_obrazec 9 540 60 (by norm_num) (by norm_num)

/-- Primer 3: čas za 220 mAh pri 4 mA.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#baterija-cas
besedilo: »Enoti se ujemata ($\mathrm{mAh}$ in $\mathrm{mA}$), zato: $t = \dfrac{220\,\mathrm{mAh}}{4\,\mathrm{mA}} = 55\,\mathrm{h}$.« -/
theorem baterija_cas : 220 * mAh / (4 * mA) = 220 / 4 * h ∧ 220 / 4 * h = 55 * h := by enote

/-- Primer 3: pretvorbi.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#baterija-pretvorbi
besedilo: »Za $\mathrm{As}$ pretvorimo: $220\,\mathrm{mA} = 0{,}22\,\mathrm{A}$ in $1\,\mathrm{h} = 3600\,\mathrm{s}$.« -/
theorem baterija_pretvorbi : 220 * mA = 0.22 ∧ 1 * h = 3600 := by enote

/-- Primer 3: elektrina v As.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#baterija-elektrina
besedilo: »$e = 0{,}22\,\mathrm{A} \cdot 3600\,\mathrm{s} = 792\,\mathrm{As}$.« -/
theorem baterija_elektrina : 220 * mAh = 0.22 * 3600 ∧ (0.22 : ℝ) * 3600 = 792 := by enote

/-- Primer 3, odgovor: tok 4 mA odda vso elektrino baterije natanko v 55 h.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#baterija-odgovor
besedilo: »tehtnica lahko tehta $55\,\mathrm{h}$; baterija pri tem požene $792\,\mathrm{As}$ elektrine.« -/
theorem baterija_odgovor (t : ℝ) (ht : 0 < t) : (4 * mA = tok (220 * mAh) t ↔ t = 55 * h) ∧ 220 * mAh = 792 := by
  refine ⟨?_, by enote⟩
  rw [(tri_oblike ht (by enote)).2, baterija_cas.1, baterija_cas.2]

example := baterija_odgovor (55 * h) (by enote)

/-- Primer 4: lučka je edini porabnik med poloma baterije (idealni žici).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#lucka-napetost
besedilo: »Lučka je edini porabnik, zato voltmeter na njej kaže enako kot na bateriji: $4{,}5\,\mathrm{V}$.« -/
theorem lucka_napetost (a b c d : ℝ) (bat : a - d = 4.5) (z₁ : a - b = 0) (z₂ : c - d = 0) : b - c = a - d ∧ b - c = 4.5 := by
  constructor <;> linarith

example := lucka_napetost 4.5 4.5 0 0 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4: pretvorbi.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#lucka-pretvorbi
besedilo: »Pretvori: $150\,\mathrm{mA} = 0{,}15\,\mathrm{A}$ in $10\,\mathrm{min} = 600\,\mathrm{s}$.« -/
theorem lucka_pretvorbi : 150 * mA = 0.15 ∧ 10 * min = 600 := by enote

/-- Primer 4: elektrina lučke pri 150 mA v 10 min; brez pretvorbe dobimo napačno število.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#lucka-elektrina
besedilo: »$e = 90\,\mathrm{As}$. Če bi pozabil pretvoriti, bi dobil $1500$, kar je napačno.« -/
theorem lucka_elektrina (e : ℝ) (k : 150 * mA = tok e (10 * min)) : e = 90 ∧ (0.15 : ℝ) * 600 = 90 ∧ (150 : ℝ) * 10 = 1500 ∧ e ≠ 1500 := by
  have a := (tri_oblike (by enote) (by enote)).1.1 k
  have b : e = 90 := by rw [a]; enote
  exact ⟨b, by norm_num, by norm_num, by rw [b]; norm_num⟩

example := lucka_elektrina 90 (by enote)

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: 30 As da 30 A le, če je čas natanko 1 s (t > 0).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#elektrina-ni-tok
besedilo: »Kdor reče, da je pri $30\,\mathrm{As}$ tok $30\,\mathrm{A}$, pozabi na čas. Tok je elektrina **v eni sekundi**: deli s časom.« -/
theorem elektrina_ni_tok (t : ℝ) (ht : 0 < t) : (tok 30 t = 30 ↔ t = 1) ∧ ∀ e, tok e t * t = e := by
  unfold tok
  refine ⟨?_, fun e => by field_simp⟩
  rw [div_eq_iff ht.ne']; constructor <;> intro k <;> linarith

example := elektrina_ni_tok 60 (by norm_num)

/-- Pogosta napaka: 150 · 10 ni število As; pri mAh se faktorja mA in h ohranita.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#brez-pretvorbe
besedilo: »$150\,\mathrm{mA}$ pomnoženo z $10\,\mathrm{min}$ ne da $\mathrm{As}$. Najprej pretvori v $\mathrm{A}$ in $\mathrm{s}$ (razen pri $\mathrm{mAh}$, kjer se enoti ujemata).« -/
theorem brez_pretvorbe : 150 * mA * (10 * min) ≠ 150 * 10 ∧ 150 * mA * (10 * min) = 0.15 * 600 ∧ ∀ x y : ℝ, x * mA * (y * h) = x * y * mAh := by
  refine ⟨by enote, by enote, fun x y => by unfold mAh; ring⟩

/-- Povzetek: definicija toka pomeni, da je I·1 s elektrina v eni sekundi (stalen tok, od u do u + 1); miliamperi.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#povzetek-tok
besedilo: »Električni tok $I$ pove, koliko elektrine preteče skozi presek vodnika v eni sekundi: $I = \dfrac{e}{t}$, enota amper ($\mathrm{A}$), $1\,\mathrm{A} = 1000\,\mathrm{mA}$.« -/
theorem povzetek_tok (I e t : ℝ) (k : I = tok e t) : I = e / t ∧ (∀ u : ℝ, I * (u + 1) - I * u = I) ∧ 1 = 1000 * mA :=
  ⟨k, fun u => by ring, by enote⟩

example := povzetek_tok 9 540 60 (by enote)

/-- Povzetek: obrnjeni obliki (I, t > 0).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#povzetek-obliki
besedilo: »$e = I \cdot t$ in $t = \dfrac{e}{I}$« -/
theorem povzetek_obliki (I e t : ℝ) (ht : 0 < t) (hI : 0 < I) (k : I = e / t) : e = I * t ∧ t = e / I :=
  ⟨(tri_oblike ht hI).1.1 k, (tri_oblike ht hI).2.1 k⟩

example := povzetek_obliki 9 540 60 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: tok pred porabnikom in za njim.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#povzetek-ne-porabi
besedilo: »V krogu z eno potjo je tok povsod enak; tok se ne porabi.« -/
theorem povzetek_ne_porabi (n : ℕ) (I : ℕ → ℝ) (o : ∀ k < n, I k - I (k + 1) = 0) (i j : ℕ) (hi : i ≤ n) (hj : j ≤ n) : I i = I j := by
  rw [povsod_enak n I o i hi, povsod_enak n I o j hj]

example := povzetek_ne_porabi 3 (fun _ => 0.3) (fun _ _ => by norm_num) 0 2 (by norm_num) (by norm_num)

/-- Povzetek: na vsaki od žic največ d voltov; napetost edinega porabnika se od napetosti U vira razlikuje za največ 2d, pri d = 0 je enaka.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#povzetek-napetost
besedilo: »Na porabniku, ki je edini v krogu, je napetost enaka napetosti vira; na kosu žice je skoraj $0\,\mathrm{V}$.« -/
theorem povzetek_napetost (a b c d U δ : ℝ) (bat : a - d = U) (z₁ : |a - b| ≤ δ) (z₂ : |c - d| ≤ δ) : |(b - c) - U| ≤ 2 * δ ∧ (δ = 0 → b - c = U) := by
  rw [abs_le] at z₁ z₂
  refine ⟨by rw [abs_le]; constructor <;> linarith, fun k => ?_⟩
  subst k; linarith

example := (povzetek_napetost 4.5 4.5 0 0 4.5 0 (by norm_num) (by norm_num) (by norm_num)).2 rfl

/-! ## Drugače -/

/-- Recept: pretvorbi.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#recept-pretvorbi
besedilo: »$150\,\mathrm{mA} = 0{,}15\,\mathrm{A}$; $2\,\mathrm{min} = 120\,\mathrm{s}$.« -/
theorem recept_pretvorbi : 150 * mA = 0.15 ∧ 2 * min = 120 := by enote

/-- Recept: tri oblike (I, t > 0).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#recept-oblike
besedilo: »iščeš tok, deli elektrino s časom; iščeš elektrino, pomnoži tok s časom; iščeš čas, deli elektrino s tokom.« -/
theorem recept_oblike (I e t : ℝ) (ht : 0 < t) (hI : 0 < I) (k : e = I * t) : I = e / t ∧ e = I * t ∧ t = e / I := by
  have a := (tri_oblike ht hI).1.2 k
  exact ⟨a, k, (tri_oblike ht hI).2.1 a⟩

example := recept_oblike 9 540 60 (by norm_num) (by norm_num) (by norm_num)

/-- Recept: elektrina pri 150 mA v 2 min.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#recept-izracun
besedilo: »**Izračunaj:** $e = 0{,}15\,\mathrm{A} \cdot 120\,\mathrm{s} = 18\,\mathrm{As}$.« -/
theorem recept_izracun : 150 * mA * (2 * min) = 0.15 * 120 ∧ (0.15 : ℝ) * 120 = 18 := by enote

/-! ## Preveri se -/

/-- Kviz 1: 30 As v 60 s ni 30 A.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#kviz-30
besedilo: »To je elektrina, ne tok. Tok je elektrina v eni sekundi, zato deli s časom.« -/
theorem kviz_30 : tok 30 (1 * min) = 30 / 60 ∧ tok 30 (1 * min) ≠ 30 := by enote

/-- Kviz 1: zmnožek je 1800.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#kviz-1800
besedilo: »To dobiš, če elektrino pomnožiš s časom. Pri toku elektrino delimo s časom.« -/
theorem kviz_1800 : (30 : ℝ) * 60 = 1800 ∧ tok 30 (1 * min) ≠ 1800 := by enote

/-- Kviz 1: pravilna rešitev.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#kviz-tok
besedilo: »$1\,\mathrm{min} = 60\,\mathrm{s}$, $I = \dfrac{30\,\mathrm{As}}{60\,\mathrm{s}} = 0{,}5\,\mathrm{A}$.« -/
theorem kviz_tok : 1 * min = 60 ∧ tok 30 (1 * min) = 30 / 60 ∧ (30 : ℝ) / 60 = 0.5 := by enote

/-- Kviz 4: zmnožek 4,8 ni čas.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#kviz-zmnozek
besedilo: »To je produkt $0{,}4 \cdot 12$. Čas dobiš z deljenjem elektrine s tokom.« -/
theorem kviz_zmnozek : (0.4 : ℝ) * 12 = 4.8 ∧ tok 12 4.8 ≠ 0.4 ∧ tok 12 (12 / 0.4) = 0.4 := by enote

/-- Kviz 4: obrnjeno deljenje da približno 0,03 in ne časa.
trditev: FIZ-OS-9/elektricni-tok-in-napetost#kviz-obrnjeno
besedilo: »Tu je deljeno v napačni smeri ($\frac{0{,}4}{12}$). Elektrina je zgoraj: $t = \dfrac{e}{I}$.« -/
theorem kviz_obrnjeno (I e t : ℝ) (ht : 0 < t) (hI : 0 < I) (k : I = tok e t) : t = e / I ∧ |(0.4 : ℝ) / 12 - 0.03| < 0.005 ∧
    (0.4 : ℝ) / 12 ≠ 12 / 0.4 :=
  ⟨(tri_oblike ht hI).2.1 k, by rw [abs_lt]; norm_num, by norm_num⟩

example := kviz_obrnjeno 0.4 12 30 (by norm_num) (by norm_num) (by enote)

/-- Kviz 4: čas, natanko eden (t > 0).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#kviz-cas
besedilo: »$t = \dfrac{e}{I} = \dfrac{12\,\mathrm{As}}{0{,}4\,\mathrm{A}} = 30\,\mathrm{s}$.« -/
theorem kviz_cas (t : ℝ) (ht : 0 < t) : (0.4 = tok 12 t ↔ t = 12 / 0.4) ∧ (12 : ℝ) / 0.4 = 30 :=
  ⟨(tri_oblike ht (by norm_num)).2, by norm_num⟩

example := kviz_cas 30 (by norm_num)

/-- Kviz 5: če je na žici napetost največ d ≥ 0, je na žarnici vsaj 4,5 − d (žica zaporedno z žarnico).
trditev: FIZ-OS-9/elektricni-tok-in-napetost#kviz-zica
besedilo: »Skoraj vseh $4{,}5\,\mathrm{V}$ je na žarnici.« -/
theorem kviz_zica (a b c d : ℝ) (bat : a - c = 4.5) (zica : |a - b| ≤ d) : |(b - c) - 4.5| ≤ d := by
  rw [abs_le] at *; constructor <;> linarith

example := kviz_zica 4.5 4.49 0 0.02 (by norm_num) (by rw [abs_le]; norm_num)

end Evklid.Lekcije.FIZ_OS_9.ElektricniTokInNapetost
