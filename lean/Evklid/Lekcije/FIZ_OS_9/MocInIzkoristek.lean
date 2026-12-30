/-
vir: content/lessons/FIZ-OS-9/moc-in-izkoristek.md
sha256: c35b04bd32140137b0c9b61365909e0b0dde3201923aa519b854f57f60ea6feb
Model: količine so realna števila v osnovnih enotah SI (J, s, W, kg, m, N), enote so izpuščene. `moc A t` = A/t, `dvig m g h` = m·g·h je
delo pri dviganju; da je to delo sile pri enakomernem dvigu, je izpeljano iz 2. Newtonovega zakona (`delo_dviga`). `Naprava Ad Ak Q η`:
dovedena energija Ad se razdeli na koristno delo Ak in toploto Q ≥ 0 (ohranitev energije), η = Ak/Ad. Odstotek je `odst x` = x/100.
Pretvorbe so faktorji: min = 60 (sekund), h = 3600, kW = 1000 (vatov), MW = 10⁶, kJ = 1000.
Ni v Leanu: definicija moči in vata, izmerjeni podatki (izkoristek mišic 20 % do 25 %, 1 J dela srca na utrip), da se del energije v resnici
vedno pretvori v toploto (izkustveno dejstvo, tu predpostavka Q > 0), zgodbe, simulacija kot naprava, primerjava z LED žarnico, spreminjanje moči med tekom,
navodila o enotah in presoja smiselnosti.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.MocInIzkoristek

/-- Moč: delo A v času t. -/
noncomputable def moc (A t : ℝ) : ℝ := A / t
/-- Delo pri dviganju mase m za višino h. -/
def dvig (m g h : ℝ) : ℝ := m * g * h
/-- Odstotek. -/
noncomputable def odst (x : ℝ) : ℝ := x / 100
/-- Minuta v sekundah. -/
def min : ℝ := 60
/-- Ura v sekundah. -/
def ura : ℝ := 60 * min
/-- Kilovat v vatih. -/
def kW : ℝ := 1000
/-- Megavat v vatih. -/
def MW : ℝ := 1000 * kW
/-- Kilojoule v joulih. -/
def kJ : ℝ := 1000

/-- Naprava: dovedena energija = koristno delo + toplota (ohranitev energije), izkoristek η. -/
structure Naprava (Ad Ak Q η : ℝ) : Prop where
  ohranitev : Ad = Ak + Q
  toplota : 0 ≤ Q
  dovedeno : 0 < Ad
  izk : η = Ak / Ad

/-- Koristno delo, dovedena energija in toplota iz izkoristka.
pomozno -/
theorem Naprava.iz {Ad Ak Q η : ℝ} (h : Naprava Ad Ak Q η) (hη : η ≠ 0) : Ad = Ak / η ∧ Ak = η * Ad ∧ Q = (1 - η) * Ad := by
  have h0 := h.dovedeno.ne'
  have e : Ak = η * Ad := by rw [h.izk]; field_simp
  refine ⟨by rw [e]; field_simp, e, ?_⟩
  have := h.ohranitev
  linear_combination -this - e

/-- Tri oblike povezave med močjo, delom in časom.
pomozno -/
theorem tri_oblike {P A t : ℝ} (ht : 0 < t) (hP : 0 < P) : (P = moc A t ↔ A = P * t) ∧ (P = moc A t ↔ t = A / P) := by
  unfold moc
  refine ⟨by rw [eq_div_iff ht.ne', eq_comm], ?_⟩
  rw [eq_div_iff ht.ne', eq_div_iff hP.ne', mul_comm]

/-- Delo stalne sile F pri enakomernem dvigu (pospešek a = 0, 2. Newtonov zakon F − mg = ma) za višino h je mgh.
pomozno -/
theorem delo_dviga (F m g a h : ℝ) (ha : a = 0) (hN : F - m * g = m * a) : F * h = dvig m g h := by
  have : F = m * g := by rw [ha] at hN; linarith
  rw [this, dvig]

/-! ## Razlaga -/

/-- Uvod in 1: Luka (50 kg) se enakomerno povzpne za 3 m s silo F; delo sledi iz 2. Newtonovega zakona.
trditev: FIZ-OS-9/moc-in-izkoristek#lukovo-delo
besedilo: »opravi delo $A = m g h = 50 \cdot 10 \cdot 3 = 1500\,\text{J}$« -/
theorem lukovo_delo (F a : ℝ) (ha : a = 0) (hN : F - 50 * 10 = 50 * a) :
    F * 3 = dvig 50 10 3 ∧ dvig 50 10 3 = 50 * 10 * 3 ∧ (50 : ℝ) * 10 * 3 = 1500 :=
  ⟨delo_dviga F 50 10 a 3 ha hN, rfl, by norm_num⟩

example := lukovo_delo 500 0 (by norm_num) (by norm_num)

/-- Tabela, prva vrstica: delo v eni sekundi pred poškodbo.
trditev: FIZ-OS-9/moc-in-izkoristek#tabela-prej
besedilo: »| prej | $1500\,\text{J}$ | $2{,}5\,\text{s}$ | $600\,\text{J}$ |« -/
theorem tabela_prej : dvig 50 10 3 = 1500 ∧ moc (dvig 50 10 3) 2.5 = 600 := by norm_num [dvig, moc]

/-- Tabela, druga vrstica: danes.
trditev: FIZ-OS-9/moc-in-izkoristek#tabela-danes
besedilo: »| danes | $1500\,\text{J}$ | $4\,\text{s}$ | $375\,\text{J}$ |« -/
theorem tabela_danes : dvig 50 10 3 = 1500 ∧ moc (dvig 50 10 3) 4 = 375 := by norm_num [dvig, moc]

/-- 1. Razmerje moči pri istem delu.
trditev: FIZ-OS-9/moc-in-izkoristek#luka-delez
besedilo: »Delo je enako, delo v eni sekundi pa ne. Danes Luka v vsaki sekundi opravi le $\frac{375}{600} = 0{,}625 = 62{,}5\,\%$ toliko dela kot pred poškodbo.« -/
theorem luka_delez : moc (dvig 50 10 3) 4 ≠ moc (dvig 50 10 3) 2.5 ∧ moc (dvig 50 10 3) 4 / moc (dvig 50 10 3) 2.5 = 375 / 600 ∧
    (375 : ℝ) / 600 = 0.625 ∧ 0.625 = odst 62.5 := by norm_num [dvig, moc, odst]

/-- 3. Lukovi moči in večji enoti; z minutami namesto sekundami dobimo pri času t > 0 (v sekundah) 60-krat preveliko število.
trditev: FIZ-OS-9/moc-in-izkoristek#luka-moc
besedilo: »Luka je imel pred poškodbo moč $600\,\mathrm{W}$, danes $375\,\mathrm{W}$. Večji enoti: $1\,\mathrm{kW} = 1000\,\mathrm{W}$ in $1\,\mathrm{MW} = 1\,000\,000\,\mathrm{W}$. Čas mora biti v sekundah, sicer rezultat ni v vatih.« -/
theorem luka_moc : moc (dvig 50 10 3) 2.5 = 600 ∧ moc (dvig 50 10 3) 4 = 375 ∧ 1 * kW = 1000 ∧ 1 * MW = 1000000 ∧
    ∀ A t : ℝ, 0 < A → 0 < t → moc A (t / min) = 60 * moc A t ∧ moc A (t / min) ≠ moc A t := by
  refine ⟨by norm_num [dvig, moc], by norm_num [dvig, moc], by norm_num [kW], by norm_num [MW, kW], fun A t hA ht => ?_⟩
  have h : moc A (t / min) = 60 * moc A t := by unfold moc min; field_simp
  have : 0 < moc A t := by unfold moc; positivity
  exact ⟨h, by rw [h]; linarith⟩

example := luka_moc.2.2.2.2 1500 4 (by norm_num) (by norm_num)

/-- 4. Obrnjeni obliki (t > 0, P > 0); v vsaki sekundi (od u do u + 1) se pri stalni moči opravi delo P.
trditev: FIZ-OS-9/moc-in-izkoristek#tri-oblike
besedilo: »**4. Še dve obliki.** Iz $P = \dfrac{A}{t}$ sledi $A = P \cdot t$ (koliko dela opravimo z znano močjo v danem času) in $t = \dfrac{A}{P}$ (koliko časa potrebujemo). Ker se pri delu spremeni energija, moč pove tudi, koliko energije se v eni sekundi pretvori.« -/
theorem tri_oblike_moci (P A t : ℝ) (ht : 0 < t) (hP : 0 < P) :
    (P = A / t ↔ A = P * t) ∧ (P = A / t ↔ t = A / P) ∧ ∀ u : ℝ, P * (u + 1) - P * u = P :=
  ⟨(tri_oblike ht hP).1, (tri_oblike ht hP).2, fun u => by ring⟩

example := tri_oblike_moci 375 1500 4 (by norm_num) (by norm_num)

/-- Premisli: Luka (50 kg) z nahrbtnikom 10 kg v istem času 4 s.
trditev: FIZ-OS-9/moc-in-izkoristek#nahrbtnik
besedilo: »Večja. Dviga $60\,\text{kg}$, zato opravi $A = 60 \cdot 10 \cdot 3 = 1800\,\text{J}$ v istem času. Moč je $\frac{1800\,\text{J}}{4\,\text{s}} = 450\,\mathrm{W}$ namesto $375\,\mathrm{W}$.« -/
theorem nahrbtnik : (50 : ℝ) + 10 = 60 ∧ dvig (50 + 10) 10 3 = 60 * 10 * 3 ∧ (60 : ℝ) * 10 * 3 = 1800 ∧
    moc (dvig (50 + 10) 10 3) 4 = 1800 / 4 ∧ (1800 : ℝ) / 4 = 450 ∧ moc (dvig 50 10 3) 4 = 375 ∧
    moc (dvig 50 10 3) 4 < moc (dvig (50 + 10) 10 3) 4 := by norm_num [dvig, moc]

/-- 5. Tok energije pri mišicah: 100 J se razdeli na 20 J dela in toploto.
trditev: FIZ-OS-9/moc-in-izkoristek#tok-energije
besedilo: »**energija iz hrane $100\,\text{J}$ → mišice → koristno delo $20\,\text{J}$ + toplota $80\,\text{J}$**« -/
theorem tok_energije (Q η : ℝ) (h : Naprava 100 20 Q η) : Q = 80 ∧ (100 : ℝ) = 20 + 80 := by
  have := h.ohranitev
  exact ⟨by linarith, by norm_num⟩

example := tok_energije 80 0.2 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- 5. Izkoristek mišic; brez enote: v poljubni enoti energije e ≠ 0 je isti.
trditev: FIZ-OS-9/moc-in-izkoristek#izkoristek-misic
besedilo: »Za mišice je $\eta = \frac{20}{100} = 0{,}2 = 20\,\%$« -/
theorem izkoristek_misic (Q η : ℝ) (h : Naprava 100 20 Q η) : η = 20 / 100 ∧ (20 : ℝ) / 100 = 0.2 ∧ 0.2 = odst 20 ∧
    ∀ e : ℝ, e ≠ 0 → 20 * e / (100 * e) = η := by
  refine ⟨h.izk, by norm_num, by norm_num [odst], fun e he => ?_⟩
  rw [h.izk]; field_simp

example := (izkoristek_misic 80 0.2 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩).2.2.2 1000 (by norm_num)

/-- 6. Iz ohranitve energije: Ak ≤ Ad in η ≤ 1; s toploto Q > 0 je η < 1 = 100 %; v istem času t > 0 je η razmerje moči.
trditev: FIZ-OS-9/moc-in-izkoristek#najvec-ena
besedilo: »**6. Izkoristek nikoli ne preseže 1.** Koristnega dela ne more biti več, kot je bilo dovedene energije, ker energija ne nastane iz nič. Pri resničnih napravah se del energije vedno pretvori v toploto (trenje, segrevanje žic), zato je $\eta$ manjši od $1$ (manjši od $100\,\%$). Enako razmerje velja za moči: $\eta = \dfrac{P_\text{koristna}}{P_\text{dovedena}}$.« -/
theorem najvec_ena (Ad Ak Q η t : ℝ) (h : Naprava Ad Ak Q η) (ht : 0 < t) : Ak ≤ Ad ∧ η ≤ 1 ∧ (0 < Q → η < 1 ∧ η < odst 100) ∧
    η = moc Ak t / moc Ad t := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨by linarith, by rw [h4, div_le_one h3]; linarith, fun hQ => ?_, by rw [h4]; unfold moc; field_simp⟩
  have : η < 1 := by rw [h4, div_lt_one h3]; linarith
  exact ⟨this, by unfold odst; linarith⟩

example := (najvec_ena 100 20 80 0.2 5 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩ (by norm_num)).2.2.1 (by norm_num)

/-- Premisli: isto delo Ak > 0 v krajšem času t₁ < t₂ pomeni večjo moč; pri η = 20 % je toplota štirikratnik dela, zato je tudi toplote na sekundo več.
trditev: FIZ-OS-9/moc-in-izkoristek#segrevanje
besedilo: »Delo je enako, a ga opraviš v krajšem času, zato je moč večja. Pri izkoristku približno $20\,\%$ se v toploto spremeni štirikrat toliko energije, kot je opravljenega dela. Pri večji moči zato v vsaki sekundi nastane več toplote« -/
theorem segrevanje (Ad Ak Q t₁ t₂ : ℝ) (h : Naprava Ad Ak Q (odst 20)) (h₁ : 0 < t₁) (h₂ : t₁ < t₂) :
    moc Ak t₂ < moc Ak t₁ ∧ Q = 4 * Ak ∧ moc Q t₂ < moc Q t₁ := by
  obtain ⟨e1, e2, e3⟩ := h.iz (by norm_num [odst])
  have h3 := h.dovedeno
  unfold odst at e2 e3
  have hA : 0 < Ak := by linarith
  have hQ : Q = 4 * Ak := by linarith
  exact ⟨div_lt_div_of_pos_left hA h₁ h₂, hQ, div_lt_div_of_pos_left (by linarith) h₁ h₂⟩

example := segrevanje 100 20 80 5 20 ⟨by norm_num, by norm_num, by norm_num, by norm_num [odst]⟩ (by norm_num) (by norm_num)

/-- Simulacija dvigala: isto koristno delo Ak > 0 in ista moč motorja P > 0, izkoristek 60 % oziroma 30 %; Ad = P·t.
trditev: FIZ-OS-9/moc-in-izkoristek#dvigalo-simulacija
besedilo: »koristno delo ostane enako, rdeči pas izgub se razširi, dvig pa traja dvakrat dlje« -/
theorem dvigalo_simulacija (Ak P t₁ t₂ Q₁ Q₂ : ℝ) (hA : 0 < Ak) (hP : 0 < P) (h₁ : Naprava (P * t₁) Ak Q₁ (odst 60))
    (h₂ : Naprava (P * t₂) Ak Q₂ (odst 30)) : Q₁ < Q₂ ∧ t₂ = 2 * t₁ := by
  have a := h₁.iz (by norm_num [odst])
  have b := h₂.iz (by norm_num [odst])
  unfold odst at a b
  have e : P * t₂ = P * (2 * t₁) := by linarith [a.2.1, b.2.1]
  exact ⟨by linarith [h₁.ohranitev, h₂.ohranitev, a.2.1, b.2.1], mul_left_cancel₀ hP.ne' e⟩

example := dvigalo_simulacija 6 1 10 20 4 14 (by norm_num) (by norm_num)
  ⟨by norm_num, by norm_num, by norm_num, by norm_num [odst]⟩ ⟨by norm_num, by norm_num, by norm_num, by norm_num [odst]⟩

/-! ## Rešeni primeri -/

/-- Primer 1: 72 utripov po 1 J.
trditev: FIZ-OS-9/moc-in-izkoristek#srce-delo
besedilo: »Delo v eni minuti: $A = 72 \cdot 1\,\text{J} = 72\,\text{J}$.« -/
theorem srce_delo : ∑ _u : Fin 72, (1 : ℝ) = 72 * 1 ∧ (72 : ℝ) * 1 = 72 := by simp

/-- Primer 1: 72 utripov po 1 J v eni minuti.
trditev: FIZ-OS-9/moc-in-izkoristek#srce-moc
besedilo: »$P = \dfrac{72\,\text{J}}{60\,\text{s}} = 1{,}2\,\mathrm{W}$.« -/
theorem srce_moc : moc (∑ _u : Fin 72, (1 : ℝ)) (1 * min) = 72 / 60 ∧ (72 : ℝ) / 60 = 1.2 := by
  refine ⟨?_, by norm_num⟩
  rw [srce_delo.1, srce_delo.2, one_mul]; rfl

/-- Primer 2: obrnjena oblika (t ≠ 0).
trditev: FIZ-OS-9/moc-in-izkoristek#marija-oblika
besedilo: »Iščemo delo, zato iz $P = \dfrac{A}{t}$ vzamemo obliko $A = P \cdot t$.« -/
theorem marija_oblika (P A t : ℝ) (ht : t ≠ 0) (h : P = A / t) : A = P * t := by rw [h]; field_simp

example := marija_oblika 150 27000 180 (by norm_num) (by norm_num)

/-- Primer 2: čas.
trditev: FIZ-OS-9/moc-in-izkoristek#marija-cas
besedilo: »Čas pretvorimo: $t = 3 \cdot 60\,\text{s} = 180\,\text{s}$.« -/
theorem marija_cas : 3 * min = 3 * 60 ∧ (3 : ℝ) * 60 = 180 := by norm_num [min]

/-- Primer 2: moč 150 W ves čas 3 min; delo je tisto, ki da to moč.
trditev: FIZ-OS-9/moc-in-izkoristek#marija-delo
besedilo: »$A = 150\,\mathrm{W} \cdot 180\,\text{s} = 27\,000\,\text{J}$.« -/
theorem marija_delo (A : ℝ) : (moc A (3 * min) = 150 ↔ A = 150 * 180) ∧ (150 : ℝ) * 180 = 27000 := by
  constructor
  · unfold moc min; rw [div_eq_iff (by norm_num)]; norm_num
  · norm_num

/-- Primer 2: delo v eni sekundi in v 180 sekundah.
trditev: FIZ-OS-9/moc-in-izkoristek#marija-smiselnost
besedilo: »Smiselnost: v vsaki sekundi $150\,\text{J}$, v $180$ sekundah $180$-krat toliko.« -/
theorem marija_smiselnost : (150 : ℝ) * 1 = 150 ∧ ∑ _i : Fin 180, (150 : ℝ) * 1 = 180 * 150 ∧ (180 : ℝ) * 150 = 150 * 180 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]; norm_num

/-- Primer 2: odgovor v kilojoulih.
trditev: FIZ-OS-9/moc-in-izkoristek#marija-odgovor
besedilo: »Odgovor: gospa Marija opravi $27\,000\,\text{J}$ ($27\,\text{kJ}$) dela.« -/
theorem marija_odgovor (A : ℝ) (h : moc A (3 * min) = 150) : A = 27000 ∧ A = 27 * kJ := by
  have := (marija_delo A).1.1 h
  exact ⟨by linarith, by unfold kJ; linarith⟩

example := marija_odgovor 27000 (by norm_num [moc, min])

/-- Primer 3: obrnjena formula izkoristka (koristno delo in dovedena energija nista 0).
trditev: FIZ-OS-9/moc-in-izkoristek#obrnjen-izkoristek
besedilo: »$\eta = \dfrac{A_\text{koristno}}{A_\text{dovedeno}}$, torej $A_\text{dovedeno} = \dfrac{A_\text{koristno}}{\eta}$« -/
theorem obrnjen_izkoristek (η Ak Ad : ℝ) (hk : Ak ≠ 0) (hd : Ad ≠ 0) (h : η = Ak / Ad) : Ad = Ak / η := by
  rw [h]; field_simp

example := obrnjen_izkoristek 0.2 27000 135000 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 1. korak: obrat velja v obe smeri (η, Ad ≠ 0).
trditev: FIZ-OS-9/moc-in-izkoristek#iscemo-imenovalec
besedilo: »Iščemo imenovalec, zato enačbo obrnemo: $A_\text{dovedeno} = \dfrac{A_\text{koristno}}{\eta}$.« -/
theorem iscemo_imenovalec (η Ak Ad : ℝ) (hη : η ≠ 0) (hd : Ad ≠ 0) : η = Ak / Ad ↔ Ad = Ak / η := by
  rw [eq_div_iff hd, eq_div_iff hη, mul_comm]

example := iscemo_imenovalec 0.2 27000 135000 (by norm_num) (by norm_num)

/-- Primer 3, 2. korak: dovedena energija gospe Marije.
trditev: FIZ-OS-9/moc-in-izkoristek#marija-dovedeno
besedilo: »$A_\text{dovedeno} = \dfrac{27\,000\,\text{J}}{0{,}2} = 135\,000\,\text{J}$.« -/
theorem marija_dovedeno (Ad Q : ℝ) (h : Naprava Ad 27000 Q (odst 20)) : Ad = 27000 / 0.2 ∧ (27000 : ℝ) / 0.2 = 135000 := by
  have := (h.iz (by norm_num [odst])).1
  exact ⟨by rw [this]; norm_num [odst], by norm_num⟩

/-- Zgled naprave za gospo Marijo.
pomozno -/
theorem marija_zgled : Naprava 135000 27000 108000 (odst 20) := ⟨by norm_num, by norm_num, by norm_num, by norm_num [odst]⟩

example := marija_dovedeno 135000 108000 marija_zgled

/-- Primer 3, 3. korak: dovedene energije je vedno vsaj toliko kot koristnega dela.
trditev: FIZ-OS-9/moc-in-izkoristek#marija-vecja
besedilo: »Smiselnost: dovedena energija mora biti večja od koristnega dela, in $135\,000 > 27\,000$.« -/
theorem marija_vecja (Ad Ak Q η : ℝ) (h : Naprava Ad Ak Q η) (hQ : 0 < Q) : Ak < Ad ∧ (27000 : ℝ) < 135000 := by
  have := h.ohranitev
  exact ⟨by linarith, by norm_num⟩

example := marija_vecja 135000 27000 108000 _ marija_zgled (by norm_num)

/-- Primer 3, 4. korak.
trditev: FIZ-OS-9/moc-in-izkoristek#marija-toplota
besedilo: »Toplota je preostanek: $135\,000\,\text{J} - 27\,000\,\text{J} = 108\,000\,\text{J}$.« -/
theorem marija_toplota (Ad Q : ℝ) (h : Naprava Ad 27000 Q (odst 20)) : Q = 135000 - 27000 ∧ (135000 : ℝ) - 27000 = 108000 := by
  have h1 := marija_dovedeno Ad Q h
  have := h.ohranitev
  exact ⟨by linarith [h1.1, h1.2], by norm_num⟩

example := marija_toplota 135000 108000 marija_zgled

/-- Primer 3, odgovor v kilojoulih.
trditev: FIZ-OS-9/moc-in-izkoristek#marija-odgovor-kj
besedilo: »telo porabi $135\,\text{kJ}$ energije iz hrane, od tega se $108\,\text{kJ}$ spremeni v toploto« -/
theorem marija_odgovor_kj (Ad Q : ℝ) (h : Naprava Ad 27000 Q (odst 20)) : Ad = 135 * kJ ∧ Q = 108 * kJ := by
  have h1 := marija_dovedeno Ad Q h
  have h2 := marija_toplota Ad Q h
  unfold kJ
  exact ⟨by linarith [h1.1, h1.2], by linarith [h2.1, h2.2]⟩

example := marija_odgovor_kj 135000 108000 marija_zgled

/-- Primer 4, obrazci skupaj: η = mgh/(t·P dovedena) (t, P ≠ 0), kjer je dovedena energija P·t.
trditev: FIZ-OS-9/moc-in-izkoristek#dvigalo-obrazci
besedilo: »$A = m g h$, $P_\text{koristna} = \dfrac{A}{t}$, $\eta = \dfrac{P_\text{koristna}}{P_\text{dovedena}}$« -/
theorem dvigalo_obrazci (m g h t P A Pk Q η : ℝ) (ht : 0 < t) (hA : A = dvig m g h) (hk : Pk * t = A)
    (hn : Naprava (P * t) A Q η) : A = m * g * h ∧ Pk = A / t ∧ η = Pk / P := by
  have hP : P ≠ 0 := by rintro rfl; have := hn.dovedeno; simp at this
  have := ht.ne'
  refine ⟨hA, by rw [← hk]; field_simp, by rw [hn.izk, ← hk]; field_simp⟩

example := dvigalo_obrazci 300 10 12 20 3000 36000 1800 24000 0.6 (by norm_num) (by norm_num [dvig]) (by norm_num)
  ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 4: koristno delo.
trditev: FIZ-OS-9/moc-in-izkoristek#dvigalo-delo
besedilo: »Koristno delo je dviganje: $A = 300 \cdot 10 \cdot 12 = 36\,000\,\text{J}$.« -/
theorem dvigalo_delo : dvig 300 10 12 = 300 * 10 * 12 ∧ (300 : ℝ) * 10 * 12 = 36000 := ⟨rfl, by norm_num⟩

/-- Primer 4: koristna moč.
trditev: FIZ-OS-9/moc-in-izkoristek#dvigalo-moc
besedilo: »Koristna moč: $P_\text{koristna} = \dfrac{36\,000\,\text{J}}{20\,\text{s}} = 1800\,\mathrm{W}$.« -/
theorem dvigalo_moc : moc (dvig 300 10 12) 20 = 36000 / 20 ∧ (36000 : ℝ) / 20 = 1800 := by norm_num [moc, dvig]

/-- Primer 4: motor dobiva 3 kW, torej v 20 s energijo 3 kW · 20 s; preostanek moči je toplota na sekundo.
trditev: FIZ-OS-9/moc-in-izkoristek#dvigalo-izkoristek
besedilo: »$P_\text{dovedena} = 3000\,\mathrm{W}$, zato $\eta = \dfrac{1800\,\mathrm{W}}{3000\,\mathrm{W}} = 0{,}6 = 60\,\%$. Preostalih $1200\,\mathrm{W}$ se spremeni v toploto.« -/
theorem dvigalo_izkoristek (Q η : ℝ) (h : Naprava (3 * kW * 20) (dvig 300 10 12) Q η) :
    3 * kW = 3000 ∧ η = 1800 / 3000 ∧ (1800 : ℝ) / 3000 = 0.6 ∧ 0.6 = odst 60 ∧ moc Q 20 = 1200 := by
  have h1 := h.ohranitev
  have h2 := h.izk
  norm_num [dvig, kW] at h1 h2
  refine ⟨by norm_num [kW], by rw [h2]; norm_num, by norm_num, by norm_num [odst], ?_⟩
  unfold moc; linarith

example := dvigalo_izkoristek 24000 0.6 ⟨by norm_num [dvig, kW], by norm_num, by norm_num [kW], by norm_num [dvig, kW]⟩

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: delo, deljeno z minutami, da 60-krat preveliko število; minuta in ura v sekundah.
trditev: FIZ-OS-9/moc-in-izkoristek#cas-ni-v-sekundah
besedilo: »Kdor delo deli s $3$ (minute) namesto s $180\,\text{s}$, dobi moč v »joulih na minuto«, ne v vatih. $1\,\text{min} = 60\,\text{s}$, $1\,\text{h} = 3600\,\text{s}$.« -/
theorem cas_ni_v_sekundah : 3 * min = 180 ∧ (27000 : ℝ) / 3 = 60 * moc 27000 (3 * min) ∧ (27000 : ℝ) / 3 ≠ moc 27000 (3 * min) ∧
    1 * min = 60 ∧ 1 * ura = 3600 := by norm_num [moc, min, ura]

/-- Pogosta napaka: isto delo A > 0, krajši čas da večjo moč.
trditev: FIZ-OS-9/moc-in-izkoristek#hitreje
besedilo: »Luka pri hitrem in počasnem teku opravi enako delo. Krajši čas poveča moč, ne dela.« -/
theorem hitreje (m g h t₁ t₂ : ℝ) (hA : 0 < dvig m g h) (h₁ : 0 < t₁) (h₂ : t₁ < t₂) :
    moc (dvig m g h) t₁ * t₁ = moc (dvig m g h) t₂ * t₂ ∧ moc (dvig m g h) t₂ < moc (dvig m g h) t₁ := by
  have h3 : t₂ ≠ 0 := by linarith
  have := h₁.ne'
  exact ⟨by unfold moc; field_simp, div_lt_div_of_pos_left hA h₁ h₂⟩

example := hitreje 50 10 3 2.5 4 (by norm_num [dvig]) (by norm_num) (by norm_num)

/-- Kilovatna ura je energija: moč 1 kW, pomnožena s časom 1 h.
trditev: FIZ-OS-9/moc-in-izkoristek#kilovatna-ura
besedilo: »Kilovatna ura ($\mathrm{kWh}$) na računu za elektriko je energija: $1\,\mathrm{kWh} = 1000\,\mathrm{W} \cdot 3600\,\text{s} = 3\,600\,000\,\text{J}$.« -/
theorem kilovatna_ura (A : ℝ) : (moc A (1 * ura) = 1 * kW ↔ A = 1 * kW * ura) ∧ kW * ura = 1000 * 3600 ∧
    (1000 : ℝ) * 3600 = 3600000 := by
  refine ⟨?_, by norm_num [kW, ura, min], by norm_num⟩
  unfold moc; rw [div_eq_iff (by norm_num [ura, min])]; ring_nf

/-- Pogosta napaka: če je Ak > 0 in Q > 0, je obrnjeno razmerje Ad/Ak nad 1 = 100 %, pravo pa pod 1.
trditev: FIZ-OS-9/moc-in-izkoristek#obrnjen
besedilo: »Koristno delimo z dovedenim. Izkoristek nad $100\,\%$ je znak, da si števec in imenovalec zamenjal.« -/
theorem obrnjen (Ad Ak Q η : ℝ) (h : Naprava Ad Ak Q η) (hk : 0 < Ak) (hQ : 0 < Q) : odst 100 < Ad / Ak ∧ Ak / Ad < odst 100 := by
  have h1 := h.ohranitev
  have h2 := h.dovedeno
  have e : odst 100 = 1 := by norm_num [odst]
  rw [e, lt_div_iff₀ hk, div_lt_one h2]
  constructor <;> linarith

example := obrnjen 60000 12000 48000 0.2 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩ (by norm_num) (by norm_num)

/-- Pogosta napaka: brez g = 10 sta delo in moč desetkrat premajhna.
trditev: FIZ-OS-9/moc-in-izkoristek#masa-namesto-teze
besedilo: »Pri dviganju je delo $m g h$. Kdor pozabi $g$, dobi desetkrat premajhno delo in moč.« -/
theorem masa_namesto_teze (m h t : ℝ) : dvig m 10 h = m * 10 * h ∧ m * h = dvig m 10 h / 10 ∧ moc (m * h) t = moc (dvig m 10 h) t / 10 := by
  unfold dvig moc; exact ⟨rfl, by ring, by ring⟩

/-- Povzetek: tri oblike.
trditev: FIZ-OS-9/moc-in-izkoristek#povzetek-oblike
besedilo: »$P = \dfrac{A}{t}$; obrnjeno $A = P \cdot t$ in $t = \dfrac{A}{P}$« -/
theorem povzetek_oblike (P A t : ℝ) (ht : 0 < t) (hP : 0 < P) (h : P = A / t) : A = P * t ∧ t = A / P :=
  ⟨(tri_oblike ht hP).1.1 h, (tri_oblike ht hP).2.1 h⟩

example := povzetek_oblike 600 1500 2.5 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: delo A > 0.
trditev: FIZ-OS-9/moc-in-izkoristek#povzetek-krajsi-cas
besedilo: »Enako delo v krajšem času pomeni večjo moč.« -/
theorem povzetek_krajsi_cas (A t₁ t₂ : ℝ) (hA : 0 < A) (h₁ : 0 < t₁) (h₂ : t₁ < t₂) : moc A t₂ < moc A t₁ :=
  div_lt_div_of_pos_left hA h₁ h₂

example := povzetek_krajsi_cas 1500 2.5 4 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: izkoristek iz energij in iz moči (isti čas t > 0), brez enote (e ≠ 0), z izgubami Q > 0 manjši od 1.
trditev: FIZ-OS-9/moc-in-izkoristek#povzetek-izkoristek
besedilo: »Izkoristek: $\eta = \dfrac{A_\text{koristno}}{A_\text{dovedeno}} = \dfrac{P_\text{koristna}}{P_\text{dovedena}}$, brez enote; pri resničnih napravah manjši od $1$ ($100\,\%$).« -/
theorem povzetek_izkoristek (Ad Ak Q η t e : ℝ) (h : Naprava Ad Ak Q η) (ht : 0 < t) (he : e ≠ 0) (hQ : 0 < Q) :
    η = Ak / Ad ∧ Ak / Ad = moc Ak t / moc Ad t ∧ Ak * e / (Ad * e) = η ∧ η < 1 ∧ 1 = odst 100 := by
  have h1 := najvec_ena Ad Ak Q η t h ht
  exact ⟨h.izk, by rw [← h.izk]; exact h1.2.2.2, by rw [h.izk]; field_simp, (h1.2.2.1 hQ).1, by norm_num [odst]⟩

example := povzetek_izkoristek 100 20 80 0.2 5 1000 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩ (by norm_num) (by norm_num)
  (by norm_num)

/-! ## Drugače -/

/-- Analogija: enota moči; delo x J v času y s je x/y enot J/s, tako kot x m v y s da x/y enot m/s.
trditev: FIZ-OS-9/moc-in-izkoristek#enota-analogija
besedilo: »| $\frac{\text{m}}{\text{s}}$ | $\frac{\text{J}}{\text{s}} = \mathrm{W}$ |« -/
theorem enota_analogija (x y m J s W : ℝ) (hW : W * s = J) (hs : s ≠ 0) : x * m / (y * s) = x / y * (m / s) ∧
    x * J / (y * s) = x / y * (J / s) ∧ J / s = W := by
  refine ⟨by rw [mul_div_mul_comm], by rw [mul_div_mul_comm], by rw [← hW]; field_simp⟩

example := enota_analogija 1500 4 1 1 1 1 (by norm_num) (by norm_num)

/-- Analogija: enako delo, krajši čas pred poškodbo.
trditev: FIZ-OS-9/moc-in-izkoristek#analogija-luka
besedilo: »Enako Luka pred poškodbo in danes opravi isto delo, a pred poškodbo z večjo močjo.« -/
theorem analogija_luka : moc (dvig 50 10 3) 2.5 * 2.5 = moc (dvig 50 10 3) 4 * 4 ∧ moc (dvig 50 10 3) 4 < moc (dvig 50 10 3) 2.5 := by
  norm_num [dvig, moc]

/-- Zalivalka: 10 L se razdeli na 6 L koristno in izgubo; koristnega ne more biti več kot natočenega.
trditev: FIZ-OS-9/moc-in-izkoristek#zalivalka
besedilo: »Vanjo natočiš $10\,\text{L}$ vode (dovedeno), do rož pride $6\,\text{L}$ (koristno), ostalo izteče skozi luknjo (toplota). Izkoristek zalivalke je $\frac{6}{10} = 60\,\%$. Več kot natočiš, ne more priteči do rož.« -/
theorem zalivalka (Q η : ℝ) (h : Naprava 10 6 Q η) : Q = 4 ∧ η = 6 / 10 ∧ (6 : ℝ) / 10 = odst 60 ∧
    ∀ x y η' : ℝ, Naprava 10 x y η' → x ≤ 10 := by
  have := h.ohranitev
  refine ⟨by linarith, h.izk, by norm_num [odst], fun x y η' h' => ?_⟩
  linarith [h'.ohranitev, h'.toplota]

example := (zalivalka 4 0.6 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩).2.2.2 6 4 0.6 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Bolj natančno: joule je N·m, vat je joule na sekundo (enote kot faktorji).
trditev: FIZ-OS-9/moc-in-izkoristek#vat-nm
besedilo: »$$1\,\mathrm{W} = 1\,\frac{\mathrm{J}}{\mathrm{s}} = 1\,\frac{\mathrm{N \cdot m}}{\mathrm{s}}.$$« -/
theorem vat_nm (N m s J W : ℝ) (hs : s ≠ 0) (hJ : J = N * m) (hW : W * s = J) : 1 * W = 1 * (J / s) ∧ 1 * (J / s) = 1 * (N * m / s) := by
  constructor
  · rw [← hW]; field_simp
  · rw [hJ]

example := vat_nm 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: stalna sila F na poti s = vt (t ≠ 0).
trditev: FIZ-OS-9/moc-in-izkoristek#sila-krat-hitrost
besedilo: »$$P = \frac{A}{t} = \frac{F \cdot s}{t} = F \cdot v.$$« -/
theorem sila_krat_hitrost (F s v t A : ℝ) (ht : t ≠ 0) (hv : s = v * t) (hA : A = F * s) :
    moc A t = A / t ∧ A / t = F * s / t ∧ F * s / t = F * v := by
  refine ⟨rfl, by rw [hA], by rw [hv]; field_simp⟩

example := sila_krat_hitrost 500 3 1.2 2.5 1500 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: ista moč, večja sila pomeni manjšo hitrost.
trditev: FIZ-OS-9/moc-in-izkoristek#klanec
besedilo: »avto z isto močjo motorja po strmem klancu vozi počasneje: za večjo silo ostane manjša hitrost.« -/
theorem klanec (P F₁ F₂ v₁ v₂ : ℝ) (hF : 0 < F₁) (h : F₁ < F₂) (hP : 0 < P) (h₁ : P = F₁ * v₁) (h₂ : P = F₂ * v₂) : v₂ < v₁ := by
  have e1 : v₁ = P / F₁ := by rw [h₁]; field_simp
  have h0 : F₂ ≠ 0 := by linarith
  have e2 : v₂ = P / F₂ := by rw [h₂]; field_simp
  rw [e1, e2]; exact div_lt_div_of_pos_left hP hF h

example := klanec 12 2 3 6 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: η = 1 natanko tedaj, ko ni izgub; z izgubami in koristnim delom je 0 < η < 1.
trditev: FIZ-OS-9/moc-in-izkoristek#med-nic-in-ena
besedilo: »Izkoristek $\eta = 1$ bi pomenil napravo brez izgub; takšne ni, zato je pri resničnih napravah $0 < \eta < 1$.« -/
theorem med_nic_in_ena (Ad Ak Q η : ℝ) (h : Naprava Ad Ak Q η) : (η = 1 ↔ Q = 0) ∧ (0 < Ak → 0 < Q → 0 < η ∧ η < 1) := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  rw [h4]
  refine ⟨?_, fun a b => ⟨div_pos a h3, by rw [div_lt_one h3]; linarith⟩⟩
  rw [div_eq_one_iff_eq h3.ne']
  constructor <;> intro h <;> linarith

example := (med_nic_in_ena 100 20 80 0.2 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩).2 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: moč 1 kW v času 1 h.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-kwh
besedilo: »Kilovatna ura je moč, pomnožena s časom, torej energija: $1\,\mathrm{kWh} = 3\,600\,000\,\text{J}$.« -/
theorem kviz_kwh (A : ℝ) : moc A ura = 1 * kW ↔ A = 3600000 := by
  unfold moc; rw [div_eq_iff (by norm_num [ura, min])]; norm_num [ura, min, kW]

/-- Kviz 2: z minutami dobi planinec 6000, pravilno je s 3600 s.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-minute
besedilo: »Čas si vzel v minutah ($60$). Za vate mora biti v sekundah: $3600\,\text{s}$.« -/
theorem kviz_minute : dvig 60 10 600 / 60 = 6000 ∧ 60 * min = 3600 ∧ moc (dvig 60 10 600) (60 * min) ≠ 6000 := by
  norm_num [dvig, moc, min]

/-- Kviz 2: brez g dobi 10 W.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-brez-g
besedilo: »Pozabil si $g$: delo je $m g h$, ne $m h$.« -/
theorem kviz_brez_g : moc (60 * 600) ura = 10 ∧ dvig 60 10 600 ≠ 60 * 600 ∧ moc (dvig 60 10 600) ura ≠ 10 := by
  norm_num [dvig, moc, ura, min]

/-- Kviz 2: čas, deljen z delom, je 0,01.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-obrnjeno
besedilo: »Delil si čas z delom. Moč je delo, deljeno s časom.« -/
theorem kviz_obrnjeno : ura / dvig 60 10 600 = 0.01 ∧ moc (dvig 60 10 600) ura ≠ 0.01 := by norm_num [dvig, moc, ura, min]

/-- Kviz 2: pravilna rešitev.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-planinec
besedilo: »$A = 60 \cdot 10 \cdot 600 = 360\,000\,\text{J}$, $t = 3600\,\text{s}$, $P = \dfrac{360\,000\,\text{J}}{3600\,\text{s}} = 100\,\mathrm{W}$.« -/
theorem kviz_planinec : dvig 60 10 600 = 60 * 10 * 600 ∧ (60 : ℝ) * 10 * 600 = 360000 ∧ 1 * ura = 3600 ∧
    moc (dvig 60 10 600) (1 * ura) = 360000 / 3600 ∧ (360000 : ℝ) / 3600 = 100 := by norm_num [dvig, moc, ura, min]

/-- Kviz 3: isto telo, ista višina, krajši čas.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-luka
besedilo: »Čas je krajši, zato je $P = \dfrac{A}{t}$ večja.« -/
theorem kviz_luka (m g h t₁ t₂ : ℝ) (hm : 0 < m) (hg : 0 < g) (hh : 0 < h) (h₁ : 0 < t₁) (h₂ : t₁ < t₂) :
    dvig m g h / t₂ < dvig m g h / t₁ := div_lt_div_of_pos_left (by unfold dvig; positivity) h₁ h₂

example := kviz_luka 50 10 3 2.5 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4: Ninin čas.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-nina-cas
besedilo: »$2\,\text{min}$ je res $120\,\text{s}$; pretvorba je pravilna.« -/
theorem kviz_nina_cas : 2 * min = 120 := by norm_num [min]

/-- Kviz 4: Ninino delo pri stalni moči 100 W.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-nina-delo
besedilo: »$A = P \cdot t$ je pravilna oblika in $100 \cdot 120 = 12\,000$.« -/
theorem kviz_nina_delo (P A t : ℝ) (ht : t ≠ 0) (h : P = moc A t) : A = P * t ∧ (100 : ℝ) * 120 = 12000 :=
  ⟨by rw [h]; unfold moc; field_simp, by norm_num⟩

example := kviz_nina_delo 100 12000 120 (by norm_num) (by norm_num [moc])

/-- Kviz 4: iz ohranitve energije.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-nad-100
besedilo: »Izkoristek nad $100\,\%$ ni mogoč: telo ne more opraviti več dela, kot dobi energije.« -/
theorem kviz_nad_100 (Ad Ak Q η : ℝ) (h : Naprava Ad Ak Q η) : ¬ odst 100 < η ∧ ¬ Ad < Ak := by
  have := najvec_ena Ad Ak Q η 1 h (by norm_num)
  have e : odst 100 = 1 := by norm_num [odst]
  rw [e]; exact ⟨not_lt.2 this.2.1, not_lt.2 this.1⟩

example := kviz_nad_100 60000 12000 48000 0.2 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Kviz 4: Nina, 100 W, 2 min, 60 000 J hrane; Nikovih 500 % ni prav.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-nina
besedilo: »V števcu mora biti koristno delo, v imenovalcu dovedena energija: $\eta = \dfrac{12\,000\,\text{J}}{60\,000\,\text{J}} = 0{,}2 = 20\,\%$.« -/
theorem kviz_nina (Q η : ℝ) (h : Naprava 60000 (100 * (2 * min)) Q η) : η = 12000 / 60000 ∧ (12000 : ℝ) / 60000 = 0.2 ∧
    0.2 = odst 20 ∧ η ≠ odst 500 := by
  have e := h.izk
  norm_num [min] at e
  refine ⟨by rw [e]; norm_num, by norm_num, by norm_num [odst], by rw [e]; norm_num [odst]⟩

example := kviz_nina 48000 0.2 ⟨by norm_num [min], by norm_num, by norm_num, by norm_num [min]⟩

/-- Kviz 5: brez g je delo 240 J in čas 3 s.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-dedek-masa
besedilo: »Računal si z maso namesto s težo: delo je $m g h = 2400\,\text{J}$, ne $240\,\text{J}$.« -/
theorem kviz_dedek_masa : dvig 80 10 3 = 2400 ∧ (80 : ℝ) * 3 = 240 ∧ (240 : ℝ) / 80 = 3 ∧ dvig 80 10 3 ≠ 240 := by norm_num [dvig]

/-- Kviz 5: moč, deljena z delom, zaokroženo na 0,03; čas je A/P (P, t > 0).
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-dedek-obrnjeno
besedilo: »Delil si moč z delom. Čas je $t = \dfrac{A}{P}$.« -/
theorem kviz_dedek_obrnjeno (P A t : ℝ) (ht : 0 < t) (hP : 0 < P) (h : P = moc A t) : t = A / P ∧
    |80 / dvig 80 10 3 - 0.03| < 0.005 ∧ dvig 80 10 3 / 80 ≠ 80 / dvig 80 10 3 := by
  refine ⟨(tri_oblike ht hP).2.1 h, by rw [abs_lt]; norm_num [dvig], by norm_num [dvig]⟩

example := kviz_dedek_obrnjeno 80 2400 30 (by norm_num) (by norm_num) (by norm_num [moc])

/-- Kviz 5: zmnožek dela in moči je 192 000, čas je A/P.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-dedek-zmnozek
besedilo: »Pomnožil si delo in moč. Iz $P = \dfrac{A}{t}$ sledi $t = \dfrac{A}{P}$.« -/
theorem kviz_dedek_zmnozek (P A t : ℝ) (ht : 0 < t) (hP : 0 < P) (h : P = A / t) : t = A / P ∧
    dvig 80 10 3 * 80 = 192000 ∧ dvig 80 10 3 / 80 ≠ 192000 :=
  ⟨(tri_oblike ht hP).2.1 h, by norm_num [dvig], by norm_num [dvig]⟩

example := kviz_dedek_zmnozek 80 2400 30 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 5: moč dedka (80 kg, 3 m) je največ 80 W natanko tedaj, ko vzpon traja vsaj 30 s; pri daljšem času je manjša.
trditev: FIZ-OS-9/moc-in-izkoristek#kviz-dedek
besedilo: »$A = 80 \cdot 10 \cdot 3 = 2400\,\text{J}$, $t = \dfrac{A}{P} = \dfrac{2400\,\text{J}}{80\,\mathrm{W}} = 30\,\text{s}$. Če gre počasneje, je njegova moč manjša od $80\,\mathrm{W}$.« -/
theorem kviz_dedek (t : ℝ) (ht : 0 < t) : dvig 80 10 3 = 80 * 10 * 3 ∧ (80 : ℝ) * 10 * 3 = 2400 ∧ (2400 : ℝ) / 80 = 30 ∧
    (moc (dvig 80 10 3) t = 80 ↔ t = 2400 / 80) ∧ (moc (dvig 80 10 3) t ≤ 80 ↔ 30 ≤ t) ∧ (30 < t → moc (dvig 80 10 3) t < 80) := by
  have e : dvig 80 10 3 = 2400 := by norm_num [dvig]
  rw [e]; unfold moc
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_, fun h => ?_⟩
  · rw [div_eq_iff ht.ne']; constructor <;> intro h <;> linarith
  · rw [div_le_iff₀ ht]; constructor <;> intro h <;> linarith
  · rw [div_lt_iff₀ ht]; linarith

example := (kviz_dedek 40 (by norm_num)).2.2.2.2.2 (by norm_num)

end Evklid.Lekcije.FIZ_OS_9.MocInIzkoristek
