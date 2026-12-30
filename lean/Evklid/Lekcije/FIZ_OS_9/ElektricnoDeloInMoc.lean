/-
vir: content/lessons/FIZ-OS-9/elektricno-delo-in-moc.md
sha256: 0a6e220ebc8c1c237aafce34d6e0577e2ce9f25f951a5db90f5d2a83ea869f96
Model: količine so realna števila v osnovnih enotah SI (W, J, s, V, A, As); W = J = s = V = 1. Pretvorbe so faktorji: `kW` = 1000 W,
`min` = 60 s, `h` = 3600 s, `kWh` = kW·h, zato je npr. 0,042 kW · 3 h = 0,126 kWh enakost v joulih. `Porabnik U I P A t`: v času t > 0 gre skozi
porabnik elektrina e = I·t, delo na enoto elektrine je U = A/e (A = U·e), moč je P = A/t; obrazca P = U·I in A = U·I·t sta iz tega izpeljana.
Moč porabnika je stalna. `strosek A c` je cena c za kWh krat delo v kWh, v evrih. »≈« in »približno« sta dokazana z mejami na zapisana mesta.
Ni v Leanu: podatki o napravah in cenah, vat, joule in kilovatna ura kot dogovori, da napetost in tok ostaneta enaka pri daljšem delovanju (predpostavka),
da žarnici svetita enako močno (predpostavka naloge), kam gre energija v grelniku in žarnici (izkušnja), življenjska doba LED žarnice, prispodobi
z vodo in kozarcem, zgodbe, simulacija, navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.ElektricnoDeloInMoc

/-- Kilovat v vatih. -/
def kW : ℝ := 1000
/-- Minuta v sekundah. -/
def min : ℝ := 60
/-- Ura v sekundah. -/
def h : ℝ := 60 * min
/-- Kilovatna ura v joulih: moč 1 kW v času 1 h. -/
def kWh : ℝ := kW * h
/-- Vatna ura v joulih. -/
def Wh : ℝ := 1 * h
/-- Strošek dela A (v J) pri ceni c evrov za kWh. -/
noncomputable def strosek (A c : ℝ) : ℝ := A / kWh * c

/-- Porabnik na napetosti U s tokom I: elektrina e = I·t, delo A = U·e, moč P = A/t. -/
structure Porabnik (U I P A t : ℝ) : Prop where
  cas : 0 < t
  delo : ∃ e, e = I * t ∧ A = U * e
  moc : P = A / t

local macro "enote" : tactic => `(tactic| norm_num [kW, min, h, kWh, Wh, strosek])

/-- Izpeljani obrazci.
pomozno -/
theorem Porabnik.vse {U I P A t : ℝ} (p : Porabnik U I P A t) : P = U * I ∧ A = P * t ∧ A = U * I * t := by
  obtain ⟨ht, ⟨e, he, hA⟩, hP⟩ := p
  have h3 : A = U * I * t := by rw [hA, he]; ring
  have h1 : P = U * I := by rw [hP, h3]; field_simp
  exact ⟨h1, by rw [h1, h3], h3⟩

/-- Za vsako napetost, tok in čas t > 0 tak porabnik obstaja.
pomozno -/
theorem zgled (U I t : ℝ) (ht : 0 < t) : Porabnik U I (U * I) (U * I * t) t :=
  ⟨ht, ⟨I * t, rfl, by ring⟩, by field_simp⟩

/-! ## Razlaga -/

/-- 1. Moč 42 W: v vsaki sekundi (od u do u + 1) je delo 42 J.
trditev: FIZ-OS-9/elektricno-delo-in-moc#oznaka
besedilo: »Oznaka $42\,\mathrm{W}$ pove, da žarnica vsako sekundo pretvori $42\,\mathrm{J}$ električne energije v svetlobo in toploto« -/
theorem oznaka (A : ℝ → ℝ) (hA : ∀ t, A t = 42 * t) : ∀ u, A (u + 1) - A u = 42 := by
  intro u; rw [hA, hA]; ring

example := oznaka (fun t => 42 * t) (fun _ => rfl)

/-- 1. Trije uri v sekundah.
trditev: FIZ-OS-9/elektricno-delo-in-moc#en-vecer
besedilo: »En večer traja $3\,\mathrm{h}$, to je $3 \cdot 3600\,\mathrm{s} = 10\,800\,\mathrm{s}$« -/
theorem en_vecer : 3 * h = 3 * 3600 ∧ (3 : ℝ) * 3600 = 10800 := by enote

/-- 1. Delo halogenke (42 W, 3 h) v joulih.
trditev: FIZ-OS-9/elektricno-delo-in-moc#vecer-joule
besedilo: »$$A = 42\,\mathrm{W} \cdot 10\,800\,\mathrm{s} = 453\,600\,\mathrm{J}$$« -/
theorem vecer_joule (U I A : ℝ) (p : Porabnik U I 42 A (3 * h)) : A = 42 * 10800 ∧ (42 : ℝ) * 10800 = 453600 := by
  refine ⟨?_, by norm_num⟩
  rw [p.vse.2.1]; enote

example := vecer_joule 42 1 453600 ⟨by enote, ⟨10800, by enote, by enote⟩, by enote⟩

/-- 1. Moč v kilovatih.
trditev: FIZ-OS-9/elektricno-delo-in-moc#moc-v-kw
besedilo: »Moč zapišemo v kilovatih, $42\,\mathrm{W} = 0{,}042\,\mathrm{kW}$« -/
theorem moc_v_kw : (42 : ℝ) = 0.042 * kW := by enote

/-- 1. Isto delo v kilovatnih urah.
trditev: FIZ-OS-9/elektricno-delo-in-moc#vecer-kwh
besedilo: »$$A = 0{,}042\,\mathrm{kW} \cdot 3\,\mathrm{h} = 0{,}126\,\mathrm{kWh}$$« -/
theorem vecer_kwh : 0.042 * kW * (3 * h) = 0.126 * kWh ∧ 0.126 * kWh = 453600 := by enote

/-- 1. Strošek enega večera na desetinko centa.
trditev: FIZ-OS-9/elektricno-delo-in-moc#vecer-strosek
besedilo: »En večer tako stane $0{,}126 \cdot 0{,}20\,\text{€} \approx 0{,}025\,\text{€}$, to je dva in pol centa« -/
theorem vecer_strosek : strosek (0.126 * kWh) 0.20 = 0.126 * 0.20 ∧ |(0.126 : ℝ) * 0.20 - 0.025| < 0.0005 := by
  refine ⟨by enote, by rw [abs_lt]; norm_num⟩

/-- Premisli: isti porabnik (ista U in I) 6 h namesto 3 h: ista moč, dvojno delo in strošek pri vsaki ceni c.
trditev: FIZ-OS-9/elektricno-delo-in-moc#sest-ur
besedilo: »Moč ostane $42\,\mathrm{W}$, saj žarnica vsako sekundo pretvori enako energije. Delo se podvoji na $0{,}252\,\mathrm{kWh}$, ker sveti dvakrat dlje. Podvoji se tudi strošek.« -/
theorem sest_ur (U I P A₁ A₂ c : ℝ) (p : Porabnik U I 42 A₁ (3 * h)) (q : Porabnik U I P A₂ (6 * h)) :
    P = 42 ∧ A₂ = 2 * A₁ ∧ A₂ = 0.252 * kWh ∧ strosek A₂ c = 2 * strosek A₁ c := by
  have a := p.vse; have b := q.vse
  have e : P = 42 := by rw [b.1, a.1]
  have e2 : A₂ = 2 * A₁ := by rw [b.2.2, a.2.2]; ring
  refine ⟨e, e2, ?_, by rw [e2]; unfold strosek; ring⟩
  rw [b.2.1, e]; enote

example := sest_ur 42 1 42 453600 907200 0.2 ⟨by enote, ⟨10800, by enote, by enote⟩, by enote⟩
  ⟨by enote, ⟨21600, by enote, by enote⟩, by enote⟩

/-- 2. Obrazec: iz moči P = A/t v času t > 0.
trditev: FIZ-OS-9/elektricno-delo-in-moc#delo-pt
besedilo: »$$A = P \cdot t$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem delo_pt (P A t : ℝ) (ht : 0 < t) : P = A / t ↔ A = P * t := by rw [eq_div_iff ht.ne', eq_comm]

example := delo_pt 42 453600 10800 (by norm_num)

/-- 2. Usklajene enote: x W in y s dasta x·y J.
trditev: FIZ-OS-9/elektricno-delo-in-moc#w-krat-s
besedilo: »moč v $\mathrm{W}$ in čas v $\mathrm{s}$ dasta delo v $\mathrm{J}$, saj je $1\,\mathrm{J} = 1\,\mathrm{W} \cdot 1\,\mathrm{s}$;« -/
theorem w_krat_s (W s J x y : ℝ) (hJ : J = W * s) : x * W * (y * s) = x * y * J ∧ 1 * J = 1 * W * (1 * s) := by
  rw [hJ]; constructor <;> ring

example := w_krat_s 1 1 1 42 10800 (by norm_num)

/-- 2. x kW in y h dasta x·y kWh.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kw-krat-h
besedilo: »moč v $\mathrm{kW}$ in čas v $\mathrm{h}$ dasta delo v $\mathrm{kWh}$.« -/
theorem kw_krat_h (x y : ℝ) : x * kW * (y * h) = x * y * kWh := by unfold kWh; ring

/-- 2. Kilovatna ura v joulih.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kwh-v-joulih
besedilo: »$$1\,\mathrm{kWh} = 1000\,\mathrm{W} \cdot 3600\,\mathrm{s} = 3\,600\,000\,\mathrm{J}$$« -/
theorem kwh_v_joulih : 1 * kWh = 1000 * 3600 ∧ (1000 : ℝ) * 3600 = 3600000 := by enote

/-- 3. Delo je x kWh, cena c za kWh.
trditev: FIZ-OS-9/elektricno-delo-in-moc#strosek
besedilo: »$$\text{strošek} = \text{delo v kWh} \cdot \text{cena na kWh}$$« -/
theorem strosek_kwh (x c : ℝ) : strosek (x * kWh) c = x * c := by
  have : kWh ≠ 0 := by enote
  unfold strosek; field_simp

/-- 4. Moč je produkt napetosti in toka: izpeljano iz A = U·e, e = I·t in P = A/t; večja napetost ali tok (pri pozitivnem drugem) da večjo moč.
trditev: FIZ-OS-9/elektricno-delo-in-moc#moc-ui
besedilo: »Večja napetost in večji tok pomenita, da se vsako sekundo pretvori več energije. Moč je njun produkt« -/
theorem moc_ui (U I P A t U' I' P' A' : ℝ) (p : Porabnik U I P A t) (q : Porabnik U' I' P' A' t) (hU : 0 < U) (hI : 0 < I)
    (h₁ : U < U') (h₂ : I < I') : P = U * I ∧ P < P' := by
  refine ⟨p.vse.1, ?_⟩
  rw [p.vse.1, q.vse.1]; exact mul_lt_mul'' h₁ h₂ hU.le hI.le

example := moc_ui 1 2 2 2 1 3 4 12 12 ⟨by norm_num, ⟨2, by norm_num, by norm_num⟩, by norm_num⟩
  ⟨by norm_num, ⟨4, by norm_num, by norm_num⟩, by norm_num⟩ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 4. Obrazec: izpeljan iz dela na enoto elektrine (A = U·e), e = I·t in P = A/t.
trditev: FIZ-OS-9/elektricno-delo-in-moc#p-ui
besedilo: »$$P = U \cdot I$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem p_ui (U I P A t e : ℝ) (ht : 0 < t) (he : e = I * t) (hA : A = U * e) (hP : P = A / t) : P = U * I :=
  Porabnik.vse ⟨ht, ⟨e, he, hA⟩, hP⟩ |>.1

example := p_ui 230 10 2300 23000 10 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 4. Delo iz napetosti, toka in časa.
trditev: FIZ-OS-9/elektricno-delo-in-moc#delo-uit
besedilo: »Ker je $A = P \cdot t$, velja tudi $A = U \cdot I \cdot t$« -/
theorem delo_uit (U I P A t : ℝ) (p : Porabnik U I P A t) : A = P * t ∧ A = U * I * t := p.vse.2

example := delo_uit 230 10 2300 23000 10 ⟨by norm_num, ⟨100, by norm_num, by norm_num⟩, by norm_num⟩

/-- 4. Tok Majine halogenke na 230 V, na stotinko.
trditev: FIZ-OS-9/elektricno-delo-in-moc#halogenka-tok
besedilo: »Za Majino halogenko na omrežni napetosti $230\,\mathrm{V}$ je tok $I = \dfrac{P}{U} = \dfrac{42\,\mathrm{W}}{230\,\mathrm{V}} \approx 0{,}18\,\mathrm{A}$.« -/
theorem halogenka_tok (I A t : ℝ) (p : Porabnik 230 I 42 A t) : I = 42 / 230 ∧ |I - 0.18| < 0.005 := by
  have e : I = 42 / 230 := by have := p.vse.1; linarith
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩

example := halogenka_tok (42 / 230) 42 1 ⟨by norm_num, ⟨42 / 230, by norm_num, by norm_num⟩, by norm_num⟩

/-- Tabela: polnilnik.
trditev: FIZ-OS-9/elektricno-delo-in-moc#tabela-polnilnik
besedilo: »| polnilnik telefona | $10\,\mathrm{W}$ | $3\,\mathrm{h}$ | $0{,}03\,\mathrm{kWh}$ |« -/
theorem tabela_polnilnik : 10 * (3 * h) = 0.03 * kWh := by enote

/-- Tabela: sušilnik.
trditev: FIZ-OS-9/elektricno-delo-in-moc#tabela-susilnik
besedilo: »| sušilnik za lase | $1800\,\mathrm{W}$ | $15\,\text{min}$ | $0{,}45\,\mathrm{kWh}$ |« -/
theorem tabela_susilnik : 1800 * (15 * min) = 0.45 * kWh := by enote

/-- Tabela: televizor.
trditev: FIZ-OS-9/elektricno-delo-in-moc#tabela-televizor
besedilo: »| televizor | $100\,\mathrm{W}$ | $3\,\mathrm{h}$ | $0{,}3\,\mathrm{kWh}$ |« -/
theorem tabela_televizor : 100 * (3 * h) = 0.3 * kWh := by enote

/-- Premisli: LED 10 W ves dan in sušilnik 2000 W 5 minut.
trditev: FIZ-OS-9/elektricno-delo-in-moc#led-in-susilnik
besedilo: »LED žarnica: $0{,}01\,\mathrm{kW} \cdot 24\,\mathrm{h} = 0{,}24\,\mathrm{kWh}$. Sušilnik: $2\,\mathrm{kW} \cdot \dfrac{5}{60}\,\mathrm{h} \approx 0{,}17\,\mathrm{kWh}$. Več porabi šibka žarnica, ker dela veliko dlje.« -/
theorem led_in_susilnik : 10 * (24 * h) = 0.01 * kW * (24 * h) ∧ 0.01 * kW * (24 * h) = 0.24 * kWh ∧
    2000 * (5 * min) = 2 * kW * (5 / 60 * h) ∧ |2000 * (5 * min) / kWh - 0.17| < 0.005 ∧ 2000 * (5 * min) < 10 * (24 * h) ∧
    5 * min < 24 * h := by
  refine ⟨by enote, by enote, by enote, by rw [abs_lt]; enote, by enote, by enote⟩

/-! ## Rešeni primeri -/

/-- Primer 1, 1. korak: moč iz napetosti in toka.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer1-obrazec
besedilo: »Poznamo napetost in tok, iščemo moč, zato uporabimo $P = U \cdot I$.« -/
theorem primer1_obrazec (U I P A t : ℝ) (p : Porabnik U I P A t) : P = U * I := p.vse.1

example := primer1_obrazec 230 0.1 23 230 10 ⟨by norm_num, ⟨1, by norm_num, by norm_num⟩, by norm_num⟩

/-- Primer 1: žarnica, 230 V in 0,1 A.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer1
besedilo: »Vstavimo: $P = 230\,\mathrm{V} \cdot 0{,}1\,\mathrm{A} = 23\,\mathrm{W}$.« -/
theorem primer1 (P A t : ℝ) (p : Porabnik 230 0.1 P A t) : P = 230 * 0.1 ∧ (230 : ℝ) * 0.1 = 23 := ⟨p.vse.1, by norm_num⟩

example := primer1 23 230 10 ⟨by norm_num, ⟨1, by norm_num, by norm_num⟩, by norm_num⟩

/-- Primer 1, odgovor.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer1-odgovor
besedilo: »**Odgovor:** moč žarnice je $23\,\mathrm{W}$.« -/
theorem primer1_odgovor (P A t : ℝ) (p : Porabnik 230 0.1 P A t) : P = 23 := by rw [p.vse.1]; norm_num

example := primer1_odgovor 23 230 10 ⟨by norm_num, ⟨1, by norm_num, by norm_num⟩, by norm_num⟩

/-- Primer 2, obrazci (U ≠ 0); delo v kWh je zmnožek moči v kW in časa v h, strošek je delo v kWh krat cena.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer2-obrazci
besedilo: »a) Iz $P = U \cdot I$ sledi $I = \dfrac{P}{U}$. b) $A = P \cdot t$ (moč v $\mathrm{kW}$, čas v $\mathrm{h}$), strošek = $A$ $\cdot$ cena na $\mathrm{kWh}$« -/
theorem primer2_obrazci (U I P A t c : ℝ) (hU : U ≠ 0) (p : Porabnik U I P A t) : I = P / U ∧ A = P * t ∧
    A / kWh = P / kW * (t / h) ∧ strosek A c = A / kWh * c := by
  refine ⟨by rw [p.vse.1]; field_simp, p.vse.2.1, ?_, rfl⟩
  rw [p.vse.2.1, kWh, mul_div_mul_comm]

example := primer2_obrazci 230 0.1 23 230 10 0.2 (by norm_num) ⟨by norm_num, ⟨1, by norm_num, by norm_num⟩, by norm_num⟩

/-- Primer 2 a: tok iz moči (U ≠ 0), v obe smeri.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer2-tok-obrazec
besedilo: »Iz $P = U \cdot I$ izrazimo tok, ker je to neznanka: $I = \dfrac{P}{U}$.« -/
theorem primer2_tok_obrazec (U I P : ℝ) (hU : U ≠ 0) : P = U * I ↔ I = P / U := by
  rw [eq_div_iff hU, eq_comm, mul_comm]

example := primer2_tok_obrazec 230 0.1 23 (by norm_num)

/-- Primer 2 a: kuhalnik 1500 W na 230 V.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer2-tok
besedilo: »$I = \dfrac{1500\,\mathrm{W}}{230\,\mathrm{V}} \approx 6{,}5\,\mathrm{A}$.« -/
theorem primer2_tok (I A t : ℝ) (p : Porabnik 230 I 1500 A t) : I = 1500 / 230 ∧ |I - 6.5| < 0.05 := by
  have e : I = 1500 / 230 := by have := p.vse.1; linarith
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩

example := primer2_tok (1500 / 230) 1500 1 ⟨by norm_num, ⟨1500 / 230, by norm_num, by norm_num⟩, by norm_num⟩

/-- Primer 2 b: skupni čas 30 dni po 40 min.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer2-cas
besedilo: »Skupni čas: $30 \cdot 40\,\text{min} = 1200\,\text{min}$. To je $\dfrac{1200}{60}\,\mathrm{h} = 20\,\mathrm{h}$, ker ima ura $60$ minut.« -/
theorem primer2_cas : ∑ _d : Fin 30, 40 * min = 30 * (40 * min) ∧ 30 * (40 * min) = 1200 * min ∧ 1200 * min = 1200 / 60 * h ∧
    1200 / 60 * h = 20 * h ∧ 1 * h = 60 * min := by enote

/-- Primer 2 b: moč v kilovatih.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer2-kw
besedilo: »Moč v kilovatih, da bo delo v $\mathrm{kWh}$: $1500\,\mathrm{W} = 1{,}5\,\mathrm{kW}$.« -/
theorem primer2_kw : (1500 : ℝ) = 1.5 * kW := by enote

/-- Primer 2 b: delo v 30 dneh po 40 min.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer2-delo
besedilo: »$A = P \cdot t = 1{,}5\,\mathrm{kW} \cdot 20\,\mathrm{h} = 30\,\mathrm{kWh}$.« -/
theorem primer2_delo (U I A : ℝ) (p : Porabnik U I 1500 A (30 * (40 * min))) : A = 1500 * (30 * (40 * min)) ∧
    A = 1.5 * kW * (20 * h) ∧ 1.5 * kW * (20 * h) = 30 * kWh := by
  refine ⟨p.vse.2.1, ?_, by enote⟩
  rw [p.vse.2.1]; enote

/-- Kuhalnik 1500 W, skupaj 20 ur.
pomozno -/
theorem kuhalnik : Porabnik 230 (1500 / 230) 1500 (30 * kWh) (30 * (40 * min)) :=
  ⟨by enote, ⟨1500 / 230 * 72000, by enote, by enote⟩, by enote⟩

example := primer2_delo 230 (1500 / 230) (30 * kWh) kuhalnik

/-- Primer 2 b: strošek.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer2-strosek
besedilo: »Pri ceni $0{,}20\,\text{€}/\mathrm{kWh}$ je strošek $30 \cdot 0{,}20 = 6{,}00\,\text{€}$.« -/
theorem primer2_strosek (U I A : ℝ) (p : Porabnik U I 1500 A (30 * (40 * min))) : strosek A 0.20 = 30 * 0.20 ∧ (30 : ℝ) * 0.20 = 6 := by
  have := primer2_delo U I A p
  rw [this.2.1, this.2.2, strosek_kwh]; norm_num

example := primer2_strosek 230 (1500 / 230) (30 * kWh) kuhalnik

/-- Primer 2, odgovor.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer2-odgovor
besedilo: »**Odgovor:** a) skozi kuhalnik teče približno $6{,}5\,\mathrm{A}$; b) v $30$ dneh porabi $30\,\mathrm{kWh}$, kar stane $6{,}00\,\text{€}$.« -/
theorem primer2_odgovor (I A : ℝ) (p : Porabnik 230 I 1500 A (30 * (40 * min))) : |I - 6.5| < 0.05 ∧ A = 30 * kWh ∧ strosek A 0.20 = 6 := by
  have a := primer2_delo 230 I A p
  have b := primer2_strosek 230 I A p
  exact ⟨(primer2_tok I A _ p).2, a.2.1.trans a.2.2, b.1.trans b.2⟩

example := primer2_odgovor (1500 / 230) (30 * kWh) kuhalnik

/-- Primer 3, 1. korak.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer3-razlika
besedilo: »LED žarnica je dražja za $4{,}50\,\text{€} - 1{,}50\,\text{€} = 3{,}00\,\text{€}$. Toliko mora prihraniti pri elektriki.« -/
theorem primer3_razlika : (4.50 : ℝ) - 1.50 = 3 := by norm_num

/-- Primer 3, 2. korak; prihranek dela je razlika moči krat čas za vsak t.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer3-moc
besedilo: »Njena moč je manjša za $42\,\mathrm{W} - 6\,\mathrm{W} = 36\,\mathrm{W}$, to je $0{,}036\,\mathrm{kW}$. Računamo kar z razliko, ker nas zanima samo prihranek.« -/
theorem primer3_moc : (42 : ℝ) - 6 = 36 ∧ (36 : ℝ) = 0.036 * kW ∧ ∀ t : ℝ, 42 * t - 6 * t = 36 * t := by
  refine ⟨by norm_num, by enote, fun t => by ring⟩

/-- Primer 3, 3. korak: razlika dnevnih del obeh žarnic.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer3-energija
besedilo: »Prihranek energije na dan: $0{,}036\,\mathrm{kW} \cdot 3\,\mathrm{h} = 0{,}108\,\mathrm{kWh}$.« -/
theorem primer3_energija : 42 * (3 * h) - 6 * (3 * h) = 0.036 * kW * (3 * h) ∧ 0.036 * kW * (3 * h) = 0.108 * kWh := by enote

/-- Primer 3, 4. korak: razlika dnevnih stroškov.
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer3-denar
besedilo: »Prihranek denarja na dan: $0{,}108 \cdot 0{,}20\,\text{€} = 0{,}0216\,\text{€}$.« -/
theorem primer3_denar : strosek (42 * (3 * h)) 0.20 - strosek (6 * (3 * h)) 0.20 = 0.108 * 0.20 ∧ (0.108 : ℝ) * 0.20 = 0.0216 := by enote

/-- Primer 3: nakup in elektrika za n dni; LED žarnica je cenejša ali enaka natanko od 139. dne naprej, to je manj kot pol leta (365/2 dni).
trditev: FIZ-OS-9/elektricno-delo-in-moc#primer3-dnevi
besedilo: »$n = 3{,}00 : 0{,}0216 \approx 139$ dni, torej manj kot pol leta. LED žarnica zdrži več let, zato ima prodajalec prav: po približno $139$ dneh Maja z njo začne varčevati.« -/
theorem primer3_dnevi : |(3.00 : ℝ) / 0.0216 - 139| < 0.5 ∧ (139 : ℝ) < 365 / 2 ∧
    ∀ n : ℕ, 4.50 + n * strosek (6 * (3 * h)) 0.20 ≤ 1.50 + n * strosek (42 * (3 * h)) 0.20 ↔ 139 ≤ n := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num, fun n => ?_⟩
  have a : strosek (6 * (3 * h)) 0.20 = 0.0036 := by enote
  have b : strosek (42 * (3 * h)) 0.20 = 0.0252 := by enote
  rw [a, b]
  constructor
  · intro k
    by_contra k'
    have : (n : ℝ) ≤ 138 := by exact_mod_cast (by omega : n ≤ 138)
    linarith
  · intro k
    have : (139 : ℝ) ≤ n := by exact_mod_cast k
    linarith

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: vatna ura je tisočina kilovatne ure; 200 W · 3 h je 600 Wh = 0,6 kWh in ne 600 kWh.
trditev: FIZ-OS-9/elektricno-delo-in-moc#vati-krat-ure
besedilo: »Produkt $\mathrm{W} \cdot \mathrm{h}$ je vatna ura, ki je $1000$-krat manjša od $\mathrm{kWh}$. Pred množenjem z urami moč deli s $1000$: $0{,}2\,\mathrm{kW} \cdot 3\,\mathrm{h} = 0{,}6\,\mathrm{kWh}$.« -/
theorem vati_krat_ure : 1000 * Wh = kWh ∧ 200 * (3 * h) = 600 * Wh ∧ (200 : ℝ) / 1000 = 0.2 ∧ 200 * (3 * h) = 0.2 * kW * (3 * h) ∧
    0.2 * kW * (3 * h) = 0.6 * kWh ∧ 200 * (3 * h) ≠ 600 * kWh := by enote

/-- Pogosta napaka: minute delimo s 60.
trditev: FIZ-OS-9/elektricno-delo-in-moc#minute
besedilo: »Ura ima $60$ minut, zato minute deli s $60$: $45\,\text{min} = 0{,}75\,\mathrm{h}$; $20\,\text{min} \approx 0{,}33\,\mathrm{h}$.« -/
theorem minute : 1 * h = 60 * min ∧ (∀ x : ℝ, x * min = x / 60 * h) ∧ 45 * min = 0.75 * h ∧ |20 * min / h - 0.33| < 0.005 ∧
    45 * min ≠ 0.45 * h ∧ 20 * min ≠ 0.2 * h := by
  refine ⟨by enote, fun x => by unfold h min; ring, by enote, by rw [abs_lt]; enote, by enote, by enote⟩

/-- Pogosta napaka: isti porabnik (ista U, I > 0) v daljšem času: moč ista, delo in strošek (cena c > 0) večja.
trditev: FIZ-OS-9/elektricno-delo-in-moc#daljsi-cas
besedilo: »Moč $P = U \cdot I$ ne vsebuje časa: pove, koliko energije se pretvori v vsaki sekundi. Daljši čas poveča **delo** $A = P \cdot t$ in s tem strošek, moč pa ostane enaka.« -/
theorem daljsi_cas (U I P₁ P₂ A₁ A₂ t₁ t₂ c : ℝ) (p : Porabnik U I P₁ A₁ t₁) (q : Porabnik U I P₂ A₂ t₂) (hU : 0 < U) (hI : 0 < I)
    (hc : 0 < c) (ht : t₁ < t₂) : P₁ = U * I ∧ P₂ = P₁ ∧ A₁ = P₁ * t₁ ∧ A₁ < A₂ ∧ strosek A₁ c < strosek A₂ c := by
  have a := p.vse; have b := q.vse
  have hA : A₁ < A₂ := by rw [a.2.2, b.2.2]; exact mul_lt_mul_of_pos_left ht (by positivity)
  have hk : 0 < kWh := by enote
  exact ⟨a.1, by rw [a.1, b.1], a.2.1, hA, mul_lt_mul_of_pos_right (div_lt_div_of_pos_right hA hk) hc⟩

example := daljsi_cas 42 1 42 42 42 84 1 2 0.2 ⟨by norm_num, ⟨1, by norm_num, by norm_num⟩, by norm_num⟩
  ⟨by norm_num, ⟨2, by norm_num, by norm_num⟩, by norm_num⟩ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pogosta napaka: zgled žarnice 10 W ves dan in sušilnika 2000 W pet minut.
trditev: FIZ-OS-9/elektricno-delo-in-moc#sibka-zarnica
besedilo: »Šibka žarnica, ki sveti ves dan, lahko porabi več kot sušilnik, ki dela pet minut.« -/
theorem sibka_zarnica : (10 : ℝ) < 2000 ∧ 2000 * (5 * min) < 10 * (24 * h) := by enote

/-- Povzetek: moč.
trditev: FIZ-OS-9/elektricno-delo-in-moc#povzetek-moc
besedilo: »Električna moč pove, kako hitro se električna energija pretvarja: $P = U \cdot I$, enota $\mathrm{W}$.« -/
theorem povzetek_moc (U I P A t : ℝ) (p : Porabnik U I P A t) : P = A / t ∧ P = U * I := ⟨p.moc, p.vse.1⟩

example := povzetek_moc 230 10 2300 23000 10 ⟨by norm_num, ⟨100, by norm_num, by norm_num⟩, by norm_num⟩

/-- Povzetek: delo.
trditev: FIZ-OS-9/elektricno-delo-in-moc#povzetek-delo
besedilo: »Električno delo: $A = P \cdot t = U \cdot I \cdot t$« -/
theorem povzetek_delo (U I P A t : ℝ) (p : Porabnik U I P A t) : A = P * t ∧ P * t = U * I * t := by
  have := p.vse
  exact ⟨this.2.1, by rw [this.1]⟩

example := povzetek_delo 230 10 2300 23000 10 ⟨by norm_num, ⟨100, by norm_num, by norm_num⟩, by norm_num⟩

/-- Povzetek: delo A v času 1 h da moč 1 kW natanko tedaj, ko je 3 600 000 J.
trditev: FIZ-OS-9/elektricno-delo-in-moc#povzetek-kwh
besedilo: »$1\,\mathrm{kWh} = 3\,600\,000\,\mathrm{J}$; to je delo moči $1\,\mathrm{kW}$ v eni uri.« -/
theorem povzetek_kwh (A : ℝ) : 1 * kWh = 3600000 ∧ (A / (1 * h) = 1 * kW ↔ A = 1 * kWh) := by
  refine ⟨by enote, ?_⟩
  rw [div_eq_iff (by enote)]; unfold kWh; ring_nf

/-- Povzetek: enote.
trditev: FIZ-OS-9/elektricno-delo-in-moc#povzetek-enote
besedilo: »$\mathrm{W}$ in $\mathrm{s}$ dasta $\mathrm{J}$; $\mathrm{kW}$ in $\mathrm{h}$ dasta $\mathrm{kWh}$; minute deli s $60$« -/
theorem povzetek_enote (x y : ℝ) : x * kW * (y * h) = x * y * kWh ∧ y * min = y / 60 * h := by
  unfold kWh h min; constructor <;> ring

/-- Povzetek: pri vsaki večji moči P₂ > P₁ > 0 in času t₂ > 0 šibki aparat z dovolj dolgim časom t₁ porabi več.
trditev: FIZ-OS-9/elektricno-delo-in-moc#povzetek-racun
besedilo: »šibek aparat, ki dela dolgo, lahko porabi več kot močan, ki dela kratko.« -/
theorem povzetek_racun (P₁ P₂ t₂ : ℝ) (h₁ : 0 < P₁) (h₂ : P₁ < P₂) (ht : 0 < t₂) : ∃ t₁, t₂ < t₁ ∧ P₂ * t₂ < P₁ * t₁ := by
  have h0 : t₂ < P₂ * t₂ / P₁ := by rw [lt_div_iff₀ h₁]; nlinarith
  refine ⟨P₂ * t₂ / P₁ + 1, by linarith, ?_⟩
  have : P₁ * (P₂ * t₂ / P₁ + 1) = P₂ * t₂ + P₁ := by field_simp
  linarith

example := povzetek_racun 10 2000 300 (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Taksimeter: znesek raste s tarifo k > 0 na minuto; daljša vožnja, večji znesek, razlika na minuto ostane k.
trditev: FIZ-OS-9/elektricno-delo-in-moc#taksimeter
besedilo: »Daljša vožnja pri isti tarifi pomeni večji znesek, tarifa pa ostane enaka« -/
theorem taksimeter (k t₁ t₂ : ℝ) (hk : 0 < k) (ht : t₁ < t₂) : k * t₁ < k * t₂ ∧ ∀ t : ℝ, k * (t + 1) - k * t = k :=
  ⟨mul_lt_mul_of_pos_left ht hk, fun t => by ring⟩

example := taksimeter 1 5 10 (by norm_num) (by norm_num)

/-- Iz vsakdanjega življenja: televizor v pripravljenosti, 1 W, 20 h na dan, 365 dni.
trditev: FIZ-OS-9/elektricno-delo-in-moc#pripravljenost
besedilo: »Če je tako $20\,\mathrm{h}$ na dan, v enem letu porabi $0{,}001\,\mathrm{kW} \cdot 20\,\mathrm{h} \cdot 365 = 7{,}3\,\mathrm{kWh}$. To stane približno $1{,}46\,\text{€}$. Malo za eno napravo, a doma jih je v pripravljenosti pogosto deset ali več.« -/
theorem pripravljenost : 1 * (20 * h) * 365 = 0.001 * kW * (20 * h) * 365 ∧ 0.001 * kW * (20 * h) * 365 = 7.3 * kWh ∧
    strosek (7.3 * kWh) 0.20 = 1.46 := by enote

/-- Recept: moč televizorja.
trditev: FIZ-OS-9/elektricno-delo-in-moc#recept-kw
besedilo: »| Moč v kW | $120 : 1000$ | $0{,}12\,\mathrm{kW}$ |« -/
theorem recept_kw : (120 : ℝ) / 1000 = 0.12 ∧ (120 : ℝ) = 0.12 * kW := by enote

/-- Recept: dnevno delo.
trditev: FIZ-OS-9/elektricno-delo-in-moc#recept-dan
besedilo: »| Dnevno delo | $0{,}12 \cdot 4$ | $0{,}48\,\mathrm{kWh}$ |« -/
theorem recept_dan : (0.12 : ℝ) * 4 = 0.48 ∧ 120 * (4 * h) = 0.48 * kWh := by enote

/-- Recept: delo v 30 dneh.
trditev: FIZ-OS-9/elektricno-delo-in-moc#recept-mesec
besedilo: »| Delo v 30 dneh | $0{,}48 \cdot 30$ | $14{,}4\,\mathrm{kWh}$ |« -/
theorem recept_mesec : (0.48 : ℝ) * 30 = 14.4 ∧ ∑ _d : Fin 30, 120 * (4 * h) = 14.4 * kWh := by enote

/-- Recept: strošek.
trditev: FIZ-OS-9/elektricno-delo-in-moc#recept-strosek
besedilo: »| Strošek | $14{,}4 \cdot 0{,}20$ | $2{,}88\,\text{€}$ |« -/
theorem recept_strosek : (14.4 : ℝ) * 0.20 = 2.88 ∧ strosek (∑ _d : Fin 30, 120 * (4 * h)) 0.20 = 2.88 := by enote

/-- Bolj natančno: iz U = A/e (e ≠ 0) je A = U·e, z e = I·t pa A = U·I·t.
trditev: FIZ-OS-9/elektricno-delo-in-moc#izpeljava-dela
besedilo: »Napetost na porabniku pove, koliko električnega dela se v njem opravi za vsak $1\,\mathrm{As}$ elektrine, ki gre skozenj: $U = \dfrac{A}{e}$. Iz tega je delo $A = U \cdot e$. Iz lekcije o toku veš, da je elektrina $e = I \cdot t$« -/
theorem izpeljava_dela (U I A t e : ℝ) (he : e ≠ 0) (hU : U = A / e) (h1 : e = I * t) : A = U * e ∧ A = U * (I * t) := by
  have : A = U * e := by rw [hU]; field_simp
  exact ⟨this, by rw [← h1]; exact this⟩

example := izpeljava_dela 230 2 4600 10 20 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: delo.
trditev: FIZ-OS-9/elektricno-delo-in-moc#bolj-delo
besedilo: »$$A = U \cdot I \cdot t$$« -/
theorem bolj_delo (U I A t e : ℝ) (he : e ≠ 0) (hU : U = A / e) (h1 : e = I * t) : A = U * I * t := by
  rw [(izpeljava_dela U I A t e he hU h1).2]; ring

example := bolj_delo 230 2 4600 10 20 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: moč.
trditev: FIZ-OS-9/elektricno-delo-in-moc#bolj-moc
besedilo: »$$P = \frac{A}{t} = U \cdot I$$« -/
theorem bolj_moc (U I P A t e : ℝ) (he : e ≠ 0) (hU : U = A / e) (h1 : e = I * t) (hP : P = A / t) : P = A / t ∧ A / t = U * I := by
  have ht : t ≠ 0 := by rintro rfl; simp at h1; exact he h1
  exact ⟨hP, by rw [bolj_delo U I A t e he hU h1]; field_simp⟩

example := bolj_moc 230 2 460 4600 10 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: enote kot faktorji; V = J/As in A = As/s data V·A = J/s = W (As, s ≠ 0).
trditev: FIZ-OS-9/elektricno-delo-in-moc#bolj-enote
besedilo: »Enote se ujemajo: $1\,\mathrm{V} = 1\,\mathrm{J/As}$ in $1\,\mathrm{A} = 1\,\mathrm{As/s}$, zato je $1\,\mathrm{V} \cdot 1\,\mathrm{A} = 1\,\mathrm{J/s} = 1\,\mathrm{W}$.« -/
theorem bolj_enote (V A J As s W : ℝ) (h0 : As ≠ 0) (hV : V = J / As) (hA : A = As / s) (hW : W = J / s) : V * A = J / s ∧ J / s = W :=
  ⟨by rw [hV, hA]; field_simp, hW.symm⟩

example := bolj_enote 1 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: za enako svetlobo (svetlobna moč S > 0) ima LED s 6 W večji izkoristek kot halogenka z 42 W, sedemkrat.
trditev: FIZ-OS-9/elektricno-delo-in-moc#led-izkoristek
besedilo: »LED žarnica ima veliko večji izkoristek: v svetlobo pretvori večji delež dela kot halogenka.« -/
theorem led_izkoristek (S η₁ η₂ : ℝ) (hS : 0 < S) (h₁ : η₁ = S / 42) (h₂ : η₂ = S / 6) : η₁ < η₂ ∧ η₂ = 7 * η₁ := by
  rw [h₁, h₂]; constructor <;> linarith

example := led_izkoristek 3 (1 / 14) (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: 1 W · 1 s = 1 J; kilovatna ura je 3 600 000 J.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-ws
besedilo: »je enaka $1\,\mathrm{J}$. Je enota za delo.« -/
theorem kviz_ws (W s J : ℝ) (hW : W = J / s) (hs : s ≠ 0) : 1 * W * (1 * s) = 1 * J ∧ 1 * kWh = 3600000 :=
  ⟨by rw [hW]; field_simp, by enote⟩

example := kviz_ws 1 1 1 (by norm_num) (by norm_num)

/-- Kviz 2: 2 kW · 45 brez pretvorbe da 90, kar ni prav.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-pecica-minute
besedilo: »Tu so minute vstavljene kot ure. Najprej pretvori: $45\,\text{min} = \dfrac{45}{60}\,\mathrm{h}$.« -/
theorem kviz_pecica_minute : 45 * min = 45 / 60 * h ∧ 2 * kW * (45 * h) = 90 * kWh ∧ 2 * kW * (45 * min) ≠ 90 * kWh := by enote

/-- Kviz 2: 0,45 h da 0,9 kWh, kar ni prav.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-pecica-decimalke
besedilo: »Tu je $45\,\text{min}$ zapisano kot $0{,}45\,\mathrm{h}$. Ura ima $60$ minut, ne $100$.« -/
theorem kviz_pecica_decimalke : 2 * kW * (0.45 * h) = 0.9 * kWh ∧ 45 * min ≠ 0.45 * h ∧ 2 * kW * (45 * min) ≠ 0.9 * kWh ∧
    1 * h = 60 * min ∧ 1 * h ≠ 100 * min := by enote

/-- Kviz 2: 0,75 je čas v urah.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-pecica-cas
besedilo: »To je samo čas v urah. Pomnožiti ga moraš še z močjo.« -/
theorem kviz_pecica_cas : 45 * min / h = 0.75 ∧ 2 * kW * (45 * min) ≠ 0.75 * kWh := by enote

/-- Kviz 2: pečica, 2 kW in 45 min.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-pecica
besedilo: »$45\,\text{min} = 0{,}75\,\mathrm{h}$, zato je $A = 2\,\mathrm{kW} \cdot 0{,}75\,\mathrm{h} = 1{,}5\,\mathrm{kWh}$.« -/
theorem kviz_pecica : 45 * min = 0.75 * h ∧ 2 * kW * (45 * min) = 2 * kW * (0.75 * h) ∧ 2 * kW * (0.75 * h) = 1.5 * kWh := by enote

/-- Kviz 3: isti U in I, dvakrat daljši čas: ista moč.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-grelnik-moc
besedilo: »Delo se res podvoji, moč pa ne. Grelnik ne dela »močneje«, samo dlje.« -/
theorem kviz_grelnik_moc (U I P₁ P₂ A₁ A₂ t : ℝ) (p : Porabnik U I P₁ A₁ t) (q : Porabnik U I P₂ A₂ (2 * t)) : A₂ = 2 * A₁ ∧ P₂ = P₁ := by
  have a := p.vse; have b := q.vse
  exact ⟨by rw [a.2.2, b.2.2]; ring, by rw [a.1, b.1]⟩

/-- Zgled grelnika: 1000 V·A, 1 h in 2 h.
pomozno -/
theorem grelnik (t : ℝ) (ht : 0 < t) : Porabnik 100 10 1000 (1000 * t) t := by
  have := zgled 100 10 t ht
  norm_num at this ⊢; exact this

example := kviz_grelnik_moc 100 10 1000 1000 (1000 * 3600) (1000 * (2 * 3600)) 3600 (grelnik _ (by norm_num)) (grelnik _ (by norm_num))

/-- Kviz 3: delo pri enaki moči P in dvakratnem času.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-grelnik-delo
besedilo: »Delo je $A = P \cdot t$. Pri enaki moči dvakrat daljši čas pomeni dvakrat več dela.« -/
theorem kviz_grelnik_delo (U I U' I' P A₁ A₂ t : ℝ) (p : Porabnik U I P A₁ t) (q : Porabnik U' I' P A₂ (2 * t)) : A₁ = P * t ∧ A₂ = 2 * A₁ := by
  have a := p.vse; have b := q.vse
  exact ⟨a.2.1, by rw [a.2.1, b.2.1]; ring⟩

example := kviz_grelnik_delo 100 10 100 10 1000 (1000 * 3600) (1000 * (2 * 3600)) 3600 (grelnik _ (by norm_num)) (grelnik _ (by norm_num))

/-- Kviz 3: isti U in I; delo je sorazmerno s časom (k-kratni čas, k > 0), pri k = 2 se delo in strošek podvojita.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-grelnik
besedilo: »Moč je odvisna od napetosti in toka, ki se nista spremenila. Delo $A = P \cdot t$ je sorazmerno s časom, zato se podvoji, z njim pa tudi strošek.« -/
theorem kviz_grelnik (U I P₁ P₂ A₁ A₂ t k c : ℝ) (p : Porabnik U I P₁ A₁ t) (q : Porabnik U I P₂ A₂ (k * t)) :
    P₂ = P₁ ∧ A₂ = k * A₁ ∧ strosek A₂ c = k * strosek A₁ c ∧ (k = 2 → A₂ = 2 * A₁ ∧ strosek A₂ c = 2 * strosek A₁ c) := by
  have a := p.vse; have b := q.vse
  have e : A₂ = k * A₁ := by rw [a.2.2, b.2.2]; ring
  have f : strosek A₂ c = k * strosek A₁ c := by rw [e]; unfold strosek; ring
  exact ⟨by rw [a.1, b.1], e, f, fun hk => ⟨by rw [e, hk], by rw [f, hk]⟩⟩

example := (kviz_grelnik 100 10 1000 1000 (1000 * 3600) (1000 * (2 * 3600)) 3600 2 0.2 (grelnik _ (by norm_num))
  (grelnik _ (by norm_num))).2.2.2 rfl

/-- Kviz 4, korak (1).
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-tim-kw
besedilo: »Pretvorba je pravilna: $1500\,\mathrm{W} : 1000 = 1{,}5\,\mathrm{kW}$.« -/
theorem kviz_tim_kw : (1500 : ℝ) / 1000 = 1.5 ∧ (1500 : ℝ) = 1.5 * kW := by enote

/-- Kviz 4, korak (3): množenje je prav, delo pa ne.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-tim-mnozenje
besedilo: »Množenje je pravilno izvedeno. Napačen je čas, ki ga je Tim vstavil.« -/
theorem kviz_tim_mnozenje : (1.5 : ℝ) * 0.2 = 0.3 ∧ 20 * min ≠ 0.2 * h ∧ 1500 * (20 * min) ≠ 0.3 * kWh := by enote

/-- Kviz 4: 20 minut ni 0,2 h.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-tim-minute
besedilo: »$20\,\text{min}$ ni $0{,}2\,\mathrm{h}$, saj ima ura $60$ minut.« -/
theorem kviz_tim_minute : 20 * min ≠ 0.2 * h ∧ 1 * h = 60 * min := by enote

/-- Kviz 4: pravilni račun.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-tim
besedilo: »$20\,\text{min} = \dfrac{20}{60}\,\mathrm{h} \approx 0{,}33\,\mathrm{h}$. Pravilno je $A = 1{,}5\,\mathrm{kW} \cdot \dfrac{1}{3}\,\mathrm{h} = 0{,}5\,\mathrm{kWh}$, strošek pa $0{,}10\,\text{€}$.« -/
theorem kviz_tim : 20 * min = 20 / 60 * h ∧ |(20 : ℝ) / 60 - 0.33| < 0.005 ∧ 1500 * (20 * min) = 1.5 * kW * (1 / 3 * h) ∧
    1.5 * kW * (1 / 3 * h) = 0.5 * kWh ∧ strosek (1500 * (20 * min)) 0.20 = 0.10 := by
  refine ⟨by enote, by rw [abs_lt]; norm_num, by enote, by enote, by enote⟩

/-- Kviz 5: 600 kWh na dan bi dalo 3600 €, prav pa je 0,6 kWh.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-racunalnik-vati
besedilo: »Moč je ostala v vatih. $200\,\mathrm{W} \cdot 3\,\mathrm{h}$ je $600\,\mathrm{Wh}$, to je $0{,}6\,\mathrm{kWh}$, ne $600\,\mathrm{kWh}$.« -/
theorem kviz_racunalnik_vati : 200 * (3 * h) = 600 * Wh ∧ 600 * Wh = 0.6 * kWh ∧ 600 * Wh ≠ 600 * kWh ∧
    30 * strosek (600 * kWh) 0.20 = 3600 := by enote

/-- Kviz 5: strošek enega dne.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-racunalnik-dan
besedilo: »To je strošek enega dne. Pomnožiti ga moraš še s $30$ dnevi.« -/
theorem kviz_racunalnik_dan : strosek (200 * (3 * h)) 0.20 = 0.12 ∧ 30 * strosek (200 * (3 * h)) 0.20 ≠ 0.12 := by enote

/-- Kviz 5: 18 kWh je poraba, strošek je 18 krat cena.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-racunalnik-poraba
besedilo: »$18\,\mathrm{kWh}$ je poraba, ne strošek. Pomnožiti jo moraš še s ceno.« -/
theorem kviz_racunalnik_poraba : 30 * (200 * (3 * h)) = 18 * kWh ∧ strosek (18 * kWh) 0.20 = 18 * 0.20 ∧
    strosek (18 * kWh) 0.20 ≠ 18 := by enote

/-- Kviz 5: pravilna rešitev.
trditev: FIZ-OS-9/elektricno-delo-in-moc#kviz-racunalnik
besedilo: »$0{,}2\,\mathrm{kW} \cdot 3\,\mathrm{h} = 0{,}6\,\mathrm{kWh}$ na dan, v $30$ dneh $18\,\mathrm{kWh}$, kar stane $18 \cdot 0{,}20\,\text{€} = 3{,}60\,\text{€}$.« -/
theorem kviz_racunalnik : 200 * (3 * h) = 0.2 * kW * (3 * h) ∧ 0.2 * kW * (3 * h) = 0.6 * kWh ∧ ∑ _d : Fin 30, 0.6 * kWh = 18 * kWh ∧
    strosek (18 * kWh) 0.20 = 18 * 0.20 ∧ (18 : ℝ) * 0.20 = 3.60 := by enote

end Evklid.Lekcije.FIZ_OS_9.ElektricnoDeloInMoc
