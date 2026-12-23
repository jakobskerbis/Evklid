/-
vir: content/lessons/FIZ-TEK-OS/delo-energija-in-izkoristek.md
sha256: d9ef074d349336e6590f9fa7af7ba10f1ef396f494d9f51b5a1bb29e92fd7973
Model: ohranitev energije: vložena energija je vsota koristne in izgub (`Naprava kor izg vl`), koristna in izgube so pozitivne
(da ima vsaka resnična naprava izgube, je izkustvena predpostavka). Izkoristek `eta kor vl` = kor/vl. Moč je energija na čas, delo stalne sile v
smeri poti je `delo F s` = F·s, pri dvigu je sila nasprotna teži m·g, kinetična energija je delo stalne sile iz mirovanja (2. Newtonov zakon
F = m·a, v = a·t, s = a·t²/2). Količine so realna števila v J, W, s, m, N, kg; 1 min = 60 s, 1 h = 3600 s, 1 kWh = 1000 W · 3600 s;
delež 5 % je 0,05. »≈«, »približno« in »skoraj« so dokazani z mejami, ki ustrezajo zapisanim mestom; g = 10 N/kg.
Ni v Leanu: podatki o napravah (moči, izkoristki elektrarne, avta, kolesarja), da izgube v resnici nastanejo in da je to večinoma toplota,
definicije pojmov, energijska nalepka, cena vožnje z električnim avtom, risbe, simulacija kot orodje, nasveti.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.DeloEnergijaInIzkoristek

/-- Energijska bilanca naprave: vloženo je koristno in izgube. -/
structure Naprava (kor izg vl : ℝ) : Prop where
  bilanca : vl = kor + izg
  koristno : 0 < kor
  izgube : 0 < izg

/-- Izkoristek: koristno, deljeno z vloženim. -/
noncomputable def eta (kor vl : ℝ) : ℝ := kor / vl

/-- Delo stalne sile v smeri poti. -/
def delo (F s : ℝ) : ℝ := F * s

/-- Kilovatna ura v joulih. -/
def kWh : ℝ := 1000 * 3600

/-- pomozno -/
theorem Naprava.eta_meje {kor izg vl : ℝ} (h : Naprava kor izg vl) : 0 < vl ∧ 0 < eta kor vl ∧ eta kor vl < 1 := by
  have h1 := h.koristno
  have h2 := h.izgube
  have hv : 0 < vl := by rw [h.bilanca]; positivity
  exact ⟨hv, div_pos h1 hv, (div_lt_one hv).2 (by rw [h.bilanca]; linarith)⟩

/-- Delo stalne sile F = m·a, ki telo iz mirovanja pospeši do hitrosti v = a·t na poti s = a·t²/2.
pomozno -/
theorem delo_kin {m a t v s F : ℝ} (hF : F = m * a) (hv : v = a * t) (hs : s = a * t ^ 2 / 2) :
    delo F s = m * v ^ 2 / 2 := by
  rw [delo, hF, hv, hs]; ring

/-- E-skiro.
pomozno -/
theorem skiro_n : Naprava 13.5 4.5 18 := by constructor <;> norm_num

/-! ## Izkoristek -/

/-- Uvod: pri izkoristku četrtine gre od 100 evrov 75 v toploto.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#avto-evri
besedilo: »od $100$ evrov, ki jih pustiš na bencinski črpalki, jih okoli $75$ odide v toploto« -/
theorem avto_evri (kor izg : ℝ) (h : Naprava kor izg 100) (e : eta kor 100 = 1 / 4) : izg = 75 := by
  have hb := h.bilanca
  unfold eta at e
  linarith

example := avto_evri 25 75 (by constructor <;> norm_num) (by norm_num [eta])

/-- Obe žarnici dasta 3 J svetlobe, klasična prejme 60/9 ≈ 6,7-krat toliko energije (skoraj sedemkrat).
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#skoraj-sedemkrat
besedilo: »Obe dasta enako svetlobe, a klasična za to prejme skoraj sedemkrat več energije iz omrežja« -/
theorem skoraj_sedemkrat : (60 : ℝ) - 57 = 3 ∧ (9 : ℝ) - 6 = 3 ∧ (6.5 : ℝ) < 60 / 9 ∧ (60 : ℝ) / 9 < 7 := by norm_num

/-- Tabela: klasična žarnica.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#tabela-klasicna
besedilo: »| klasična | $60\,\mathrm{J}$ | $3\,\mathrm{J}$ | $57\,\mathrm{J}$ |« -/
theorem tabela_klasicna : Naprava 3 57 60 ∧ ∀ x : ℝ, 60 = 3 + x ↔ x = 57 :=
  ⟨by constructor <;> norm_num, fun x => by constructor <;> intro h <;> linarith⟩

/-- Tabela: LED.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#tabela-led
besedilo: »| LED | $9\,\mathrm{J}$ | $3\,\mathrm{J}$ | $6\,\mathrm{J}$ |« -/
theorem tabela_led : Naprava 3 6 9 ∧ ∀ x : ℝ, 9 = 3 + x ↔ x = 6 :=
  ⟨by constructor <;> norm_num, fun x => by constructor <;> intro h <;> linarith⟩

/-- V vsaki vrstici je vsota svetlobe in toplote enaka prejeti energiji.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#vsota-v-vrstici
besedilo: »v vsaki vrstici je vsota svetlobe in toplote enaka prejeti energiji« -/
theorem vsota_v_vrstici : (3 : ℝ) + 57 = 60 ∧ (3 : ℝ) + 6 = 9 := by norm_num

/-- Izkoristka žarnic: 5 % in približno 33 %.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#izkoristek-zarnic
besedilo: »Pri klasični žarnici je to $3$ od $60$, torej $5\,\%$. Pri LED $3$ od $9$, približno $33\,\%$.« -/
theorem izkoristek_zarnic : eta 3 60 = 5 / 100 ∧ |eta 3 9 - 33 / 100| < 0.005 := by norm_num [eta, abs_lt]

/-- Izkoristek nad 1 bi pomenil več oddane kot prejete energije; pri izgubah je vedno manjši od 1.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#izkoristek-pod-sto
besedilo: »Izkoristek nad $100\,\%$ bi pomenil, da naprava odda več energije, kot je prejme. Energija pa ne nastane iz nič, lahko se le pretvori. Koristna energija je vedno le del vložene, zato je izkoristek vedno manjši od $100\,\%$.« -/
theorem izkoristek_pod_sto : (∀ kor vl : ℝ, 0 < vl → (1 < eta kor vl ↔ vl < kor)) ∧
    ∀ kor izg vl : ℝ, Naprava kor izg vl → kor < vl ∧ eta kor vl < 1 := by
  refine ⟨fun kor vl h => one_lt_div h, fun kor izg vl h => ⟨?_, h.eta_meje.2.2⟩⟩
  have := h.izgube
  linarith [h.bilanca]

example := izkoristek_pod_sto.1 120 100 (by norm_num)
example := izkoristek_pod_sto.2 _ _ _ skiro_n

/-! ## Moč in kilovatna ura -/

/-- Pri 60 W je energija premo sorazmerna s časom: v vsaki sekundi 60 J.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#energija-od-casa
besedilo: »En vat pomeni en joule v vsaki sekundi. Koliko energije gre skozi žarnico, je odvisno od tega, kako dolgo sveti:« -/
theorem energija_od_casa (P W t : ℝ) (ht : 0 < t) (h : P = W / t) : W = P * t ∧ (P = 1 → t = 1 → W = 1) := by
  have hW : W = P * t := by rw [h]; field_simp
  exact ⟨hW, fun h1 h2 => by rw [hW, h1, h2]; norm_num⟩

example := energija_od_casa 60 120 2 (by norm_num) (by norm_num)
example := (energija_od_casa 1 1 1 (by norm_num) (by norm_num)).2 rfl rfl

/-- Tabela: 1 min.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#tabela-minuta
besedilo: »| $1\,\mathrm{min}$ | $3600\,\mathrm{J}$ |« -/
theorem tabela_minuta : (60 : ℝ) * (1 * 60) = 3600 := by norm_num

/-- Tabela: 1 h.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#tabela-ura
besedilo: »| $1\,\mathrm{h}$ | $216\,000\,\mathrm{J}$ |« -/
theorem tabela_ura : (60 : ℝ) * (1 * 3600) = 216000 := by norm_num

/-- Kilovatna ura v joulih.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#kilovatna-ura
besedilo: »Kilovatna ura je energija, ki jo naprava z močjo $1000\,\mathrm{W}$ porabi v eni uri: $1\,\mathrm{kWh} = 1000\,\mathrm{W} \cdot 3600\,\mathrm{s} = 3\,600\,000\,\mathrm{J}$« -/
theorem kilovatna_ura : kWh = 1000 * 3600 ∧ kWh = 3600000 := by norm_num [kWh]

/-! ## Veriga pretvorb -/

/-- Veriga, elektrarna: od 100 J ostane 40 J.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#veriga-elektrarna
besedilo: »| elektrarna | $40\,\%$ | $40\,\mathrm{J}$ |« -/
theorem veriga_elektrarna : (100 : ℝ) * (40 / 100) = 40 := by norm_num

/-- Veriga, daljnovod: od 40 J ostane 36 J.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#veriga-daljnovod
besedilo: »| daljnovod | $90\,\%$ | $36\,\mathrm{J}$ |« -/
theorem veriga_daljnovod : (40 : ℝ) * (90 / 100) = 36 := by norm_num

/-- Izkoristki se množijo; skupni je pod najslabšim členom (splošno pri izkoristkih med 0 in 1); 0,288 in 28,8 J od 100 J.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#veriga-skupaj
besedilo: »Pod najslabšim členom. Vsak naslednji člen vzame del tistega, kar je ostalo, zato se izkoristki množijo: $0{,}4 \cdot 0{,}9 \cdot 0{,}8 = 0{,}288$, kar je $28{,}8\,\%$. Od $100\,\mathrm{J}$ premoga pride do gibanja $28{,}8\,\mathrm{J}$.« -/
theorem veriga_skupaj : (0.4 * 0.9 * 0.8 : ℝ) = 0.288 ∧ (0.288 : ℝ) = 28.8 / 100 ∧ (100 * 0.4 * 0.9 * 0.8 : ℝ) = 28.8 ∧
    ∀ a b c : ℝ, 0 < a → a < 1 → 0 < b → b < 1 → 0 < c → c < 1 → a * b * c < min a (min b c) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun a b c a0 a1 b0 b1 c0 c1 => ?_⟩
  have hab : 0 < a * b := mul_pos a0 b0
  have hab1 : a * b < a := by nlinarith
  have hab2 : a * b < b := by nlinarith
  have h1 : a * b * c < a * b := by nlinarith
  have h2 : a * b * c < c := by nlinarith
  exact lt_min (by linarith) (lt_min (by linarith) h2)

example := veriga_skupaj.2.2.2 0.4 0.9 0.8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Delo in energija -/

/-- Voziček: 20 N na poti 10 m; delo stalne sile je integral sile po poti.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#vozicek
besedilo: »Ko potisneš nakupovalni voziček s silo $20\,\mathrm{N}$ po poti $10\,\mathrm{m}$, opraviš delo $200\,\mathrm{J}$.« -/
theorem vozicek : delo 20 10 = 200 ∧ ∫ _x in (0 : ℝ)..10, (20 : ℝ) = 200 := by
  refine ⟨by norm_num [delo], ?_⟩
  rw [intervalIntegral.integral_const]; norm_num

/-- Kinetična energija raste s kvadratom hitrosti: pri k-kratni hitrosti je k²-kratna.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#kvadrat-hitrosti
besedilo: »Ko se telo giblje, ima **kinetično energijo**, ki raste s kvadratom hitrosti« -/
theorem kvadrat_hitrosti (m v k : ℝ) : m * (k * v) ^ 2 / 2 = k ^ 2 * (m * v ^ 2 / 2) := by ring

/-- Dvigalo: čas dviga je m·g·h/(η·P); pri 80 % 15 s, pri 40 % 30 s; pri polovičnem izkoristku je čas vedno dvojen, koristna moč polovična.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#polovicni-izkoristek
besedilo: »dvig pri polovičnem izkoristku traja dvakrat dlje« -/
theorem polovicni_izkoristek : (500 * 10 * 12 / (0.8 * 5000) : ℝ) = 15 ∧ (500 * 10 * 12 / (0.4 * 5000) : ℝ) = 30 ∧
    ∀ A P e t t' : ℝ, 0 < P → 0 < e → e * P * t = A → e / 2 * P * t' = A → t' = 2 * t ∧ e / 2 * P = e * P / 2 := by
  refine ⟨by norm_num, by norm_num, fun A P e t t' hP he h h' => ⟨?_, by ring⟩⟩
  have h0 : e * P ≠ 0 := by positivity
  exact mul_left_cancel₀ h0 (by linarith)

example := polovicni_izkoristek.2.2 60000 5000 0.8 15 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Potencialna energija je delo sile, nasprotne teži m·g, na višini h.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#potencialna
besedilo: »$$W_p = m g h$$« -/
theorem potencialna (m g h F Wp : ℝ) (hF : F - m * g = 0) (hW : Wp = delo F h) : Wp = m * g * h := by
  rw [hW, delo, show F = m * g by linarith]

example := potencialna 50 10 2 500 1000 (by norm_num) (by norm_num [delo])

/-- Kinetična energija je delo stalne sile (2. Newtonov zakon F = m·a), ki telo iz mirovanja pospeši do hitrosti v.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#kineticna
besedilo: »$$W_k = \frac{m v^2}{2}$$« -/
theorem kineticna (m a t v s F Wk : ℝ) (hF : F = m * a) (hv : v = a * t) (hs : s = a * t ^ 2 / 2) (hW : Wk = delo F s) :
    Wk = m * v ^ 2 / 2 := by rw [hW, delo_kin hF hv hs]

example := kineticna 50 2 3 6 9 100 900 (by norm_num) (by norm_num) (by norm_num) (by norm_num [delo])

/-- Pri enakomernem gibanju s = v·t je delo na čas enako sili krat hitrost.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#moc-sila-hitrost
besedilo: »Moč je energija ali delo v času $t$; pri enakomernem gibanju je tudi sila krat hitrost, ker je $\dfrac{F \cdot s}{t} = F \cdot v$« -/
theorem moc_sila_hitrost (F s v t : ℝ) (ht : 0 < t) (hs : s = v * t) : delo F s / t = F * s / t ∧ F * s / t = F * v := by
  refine ⟨rfl, ?_⟩
  rw [hs]; field_simp

example := moc_sila_hitrost 20 10 2 5 (by norm_num) (by norm_num)

/-- Moč je stalna hitrost pretvarjanja: P = W/t natanko pri W = P·t.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#moc
besedilo: »$$P = \frac{W}{t}$$« -/
theorem moc (P W t : ℝ) (ht : 0 < t) : P = W / t ↔ W = P * t := by rw [eq_div_iff ht.ne']; exact eq_comm

example := moc 2000 360000 180 (by norm_num)

/-- Razmerje energij je enako razmerju moči (isti čas).
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#izkoristek
besedilo: »$$\eta = \frac{W_\mathrm{kor}}{W_\mathrm{vl}} = \frac{P_\mathrm{kor}}{P_\mathrm{vl}}$$« -/
theorem izkoristek (Wk Wv Pk Pv t : ℝ) (ht : 0 < t) (hv : 0 < Wv) (hPk : Pk = Wk / t) (hPv : Pv = Wv / t) :
    eta Wk Wv = Wk / Wv ∧ Wk / Wv = Pk / Pv := by
  refine ⟨rfl, ?_⟩
  rw [hPk, hPv]; field_simp

example := izkoristek 60000 100000 3000 5000 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Veriga treh naprav: izhod vsake je vhod naslednje, skupni izkoristek je zmnožek.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#veriga-izkoristek
besedilo: »Pri verigi naprav: $\eta = \eta_1 \cdot \eta_2 \cdot \eta_3$.« -/
theorem veriga_izkoristek (E₀ E₁ E₂ E₃ : ℝ) (h₀ : 0 < E₀) (h₁ : 0 < E₁) (h₂ : 0 < E₂) :
    eta E₃ E₀ = eta E₁ E₀ * eta E₂ E₁ * eta E₃ E₂ := by
  unfold eta; field_simp

example := veriga_izkoristek 100 40 36 28.8 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, obrazec.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer1-obrazec
besedilo: »$W = P \cdot t$; $1\,\mathrm{kWh} = 3\,600\,000\,\mathrm{J}$« -/
theorem primer1_obrazec : (∀ P W t : ℝ, 0 < t → P = W / t → W = P * t) ∧ kWh = 3600000 :=
  ⟨fun P W t ht h => (moc P W t ht).1 h, by norm_num [kWh]⟩

example := primer1_obrazec.1 2000 360000 180 (by norm_num) (by norm_num)

/-- Primer 1, korak 1.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer1-energija
besedilo: »Energija: $W = 2000 \cdot 180 = 360\,000\,\mathrm{J}$.« -/
theorem primer1_energija : (∀ W : ℝ, 2000 = W / (3 * 60) ↔ W = 2000 * 180) ∧ (2000 * 180 : ℝ) = 360000 := by
  refine ⟨fun W => ?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Primer 1, korak 2.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer1-kwh
besedilo: »V kilovatnih urah, ker je cena na kWh: $\dfrac{360\,000}{3\,600\,000} = 0{,}1\,\mathrm{kWh}$.« -/
theorem primer1_kwh : (360000 : ℝ) / 3600000 = 0.1 ∧ (360000 : ℝ) = 0.1 * kWh := by norm_num [kWh]

/-- Primer 1, korak 3.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer1-cena
besedilo: »Cena: $0{,}1 \cdot 0{,}20 = 0{,}02$ evra.« -/
theorem primer1_cena : 360000 / kWh * 0.20 = 0.1 * 0.20 ∧ (0.1 * 0.20 : ℝ) = 0.02 := by norm_num [kWh]

/-- Primer 1, odgovor.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer1-odgovor
besedilo: »kuhalnik prejme $360\,\mathrm{kJ}$ oziroma $0{,}1\,\mathrm{kWh}$, kar stane $2$ centa.« -/
theorem primer1_odgovor : (2000 * (3 * 60) : ℝ) = 360 * 1000 ∧ 2000 * (3 * 60) = 0.1 * kWh ∧
    2000 * (3 * 60) / kWh * 0.20 = 2 / 100 := by norm_num [kWh]

/-! ## Primer 2 -/

/-- Primer 2, obrazec: koristna moč dviga in izkoristek; to je isto kot razmerje dela in vložene energije.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer2-obrazec
besedilo: »$P_\mathrm{kor} = \dfrac{m g h}{t}$, nato $\eta = \dfrac{P_\mathrm{kor}}{P_\mathrm{vl}}$« -/
theorem primer2_obrazec (m g h t Pk Pv : ℝ) (ht : 0 < t) (hPv : 0 < Pv) (hP : Pk * t = delo (m * g) h) :
    Pk = m * g * h / t ∧ eta (delo (m * g) h) (Pv * t) = Pk / Pv := by
  refine ⟨by rw [eq_div_iff ht.ne', hP, delo], ?_⟩
  rw [← hP, eta]; field_simp

example := primer2_obrazec 500 10 12 20 3000 5000 (by norm_num) (by norm_num) (by norm_num [delo])

/-- Primer 2, korak 1.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer2-delo
besedilo: »Koristno delo je dvig blaga: $A = 500 \cdot 10 \cdot 12 = 60\,000\,\mathrm{J}$.« -/
theorem primer2_delo : delo (500 * 10) 12 = 500 * 10 * 12 ∧ (500 * 10 * 12 : ℝ) = 60000 := by norm_num [delo]

/-- Primer 2, korak 2.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer2-moc
besedilo: »Koristna moč, ker je delo opravljeno v $20\,\mathrm{s}$: $P_\mathrm{kor} = \dfrac{60\,000}{20} = 3000\,\mathrm{W}$.« -/
theorem primer2_moc : delo (500 * 10) 12 / 20 = 60000 / 20 ∧ (60000 / 20 : ℝ) = 3000 := by norm_num [delo]

/-- Primer 2, korak 3.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer2-izkoristek
besedilo: »Izkoristek: $\eta = \dfrac{3000}{5000} = 0{,}6$.« -/
theorem primer2_izkoristek : eta (delo (500 * 10) 12 / 20) 5000 = 3000 / 5000 ∧ (3000 / 5000 : ℝ) = 0.6 := by norm_num [delo, eta]

/-- Primer 2, odgovor: 60 %, izgube so 2000 W.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer2-odgovor
besedilo: »izkoristek dvigala je $60\,\%$; $2000\,\mathrm{W}$ se izgublja« -/
theorem primer2_odgovor : eta (delo (500 * 10) 12) (5000 * 20) = 60 / 100 ∧
    ∀ izg : ℝ, 5000 = delo (500 * 10) 12 / 20 + izg ↔ izg = 2000 := by
  refine ⟨by norm_num [delo, eta], fun izg => ?_⟩
  unfold delo; constructor <;> intro h <;> linarith

/-! ## Primer 3 -/

/-- Primer 3, obrazec: enaka koristna moč obeh žarnic pomeni η₁P₁ = η₂P₂.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer3-obrazec
besedilo: »Enaka svetloba: $\eta_1 P_1 = \eta_2 P_2$; energija $W = P \cdot t$« -/
theorem primer3_obrazec (P₁ P₂ S₁ S₂ W t : ℝ) (h₁ : 0 < P₁) (h₂ : 0 < P₂) (ht : 0 < t) (hW : P₂ = W / t) :
    (S₁ = S₂ ↔ eta S₁ P₁ * P₁ = eta S₂ P₂ * P₂) ∧ W = P₂ * t := by
  refine ⟨?_, (moc P₂ W t ht).1 hW⟩
  rw [eta, eta, div_mul_cancel₀ _ h₁.ne', div_mul_cancel₀ _ h₂.ne']

example := primer3_obrazec 60 10 3 3 20 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer3-svetloba
besedilo: »Moč svetlobe klasične žarnice: $0{,}05 \cdot 60 = 3\,\mathrm{W}$.« -/
theorem primer3_svetloba : (∀ S : ℝ, eta S 60 = 0.05 ↔ S = 0.05 * 60) ∧ (0.05 * 60 : ℝ) = 3 :=
  ⟨fun S => div_eq_iff (by norm_num), by norm_num⟩

/-- Primer 3, korak 2.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer3-led
besedilo: »LED mora dati enako svetlobe, zato $P_2 = \dfrac{3}{0{,}30} = 10\,\mathrm{W}$.« -/
theorem primer3_led : (∀ P : ℝ, 0.05 * 60 = 0.30 * P ↔ P = 3 / 0.30) ∧ (3 / 0.30 : ℝ) = 10 := by
  refine ⟨fun P => ?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Primer 3, korak 3.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer3-razlika
besedilo: »Razlika moči je $60 - 10 = 50\,\mathrm{W}$. Na leto žarnica sveti $4 \cdot 365 = 1460\,\mathrm{h}$.« -/
theorem primer3_razlika : (60 - 10 : ℝ) = 50 ∧ 4 * 365 = 1460 := by norm_num

/-- Primer 3, korak 4.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer3-prihranek
besedilo: »Prihranjena energija: $50 \cdot 1460 = 73\,000\,\mathrm{Wh}$, kar je $73\,\mathrm{kWh}$.« -/
theorem primer3_prihranek : (60 * 1460 - 10 * 1460 : ℝ) = 50 * 1460 ∧ (50 * 1460 : ℝ) = 73000 ∧ (73000 / 1000 : ℝ) = 73 := by norm_num

/-- Primer 3, korak 5.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer3-evri
besedilo: »Prihranek: $73 \cdot 0{,}20 = 14{,}6$ evra.« -/
theorem primer3_evri : (73 * 0.20 : ℝ) = 14.6 := by norm_num

/-- Primer 3, odgovor iz pogojev naloge.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer3-odgovor
besedilo: »LED ima moč $10\,\mathrm{W}$; z zamenjavo prihraniš $14{,}60$ evra na leto.« -/
theorem primer3_odgovor (P : ℝ) (h : 0.05 * 60 = 0.30 * P) : P = 10 ∧ (60 - P) * (4 * 365) / 1000 * 0.20 = 14.60 := by
  have : P = 10 := by linarith
  rw [this]; norm_num

example := primer3_odgovor 10 (by norm_num)

/-! ## Primer 4 -/

/-- Primer 4, obrazca: 20 % potencialne energije gre v toploto, ostane 0,8·m·g·h kinetične.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer4-obrazca
besedilo: »$W_k = 0{,}8 \cdot m g h$ in $W_k = \dfrac{m v^2}{2}$« -/
theorem primer4_obrazca (m g h v Q Wk : ℝ) (hQ : Q = 0.2 * (m * g * h)) (hE : m * g * h = Wk + Q) (hk : Wk = m * v ^ 2 / 2) :
    Wk = 0.8 * (m * g * h) ∧ 0.8 * (m * g * h) = m * v ^ 2 / 2 := by
  constructor <;> linarith

example := primer4_obrazca 1 10 1 4 2 8 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 1.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer4-potencialna
besedilo: »Potencialna energija na vrhu: $W_p = 50 \cdot 10 \cdot 2 = 1000\,\mathrm{J}$.« -/
theorem primer4_potencialna : delo (50 * 10) 2 = 50 * 10 * 2 ∧ (50 * 10 * 2 : ℝ) = 1000 := by norm_num [delo]

/-- Primer 4, korak 2.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer4-kineticna
besedilo: »V kinetično se pretvori $80\,\%$: $W_k = 0{,}8 \cdot 1000 = 800\,\mathrm{J}$.« -/
theorem primer4_kineticna : (1 - 20 / 100 : ℝ) = 80 / 100 ∧ (1000 - 20 / 100 * 1000 : ℝ) = 0.8 * 1000 ∧ (0.8 * 1000 : ℝ) = 800 := by norm_num

/-- pomozno -/
theorem koren_mej {v a : ℝ} (hv : 0 ≤ v) (h : v ^ 2 = a) (p q : ℝ) (hq : 0 ≤ q) (h1 : p ^ 2 < a) (h2 : a < q ^ 2) : p < v ∧ v < q :=
  ⟨lt_of_pow_lt_pow_left₀ 2 hv (by rw [h]; exact h1), lt_of_pow_lt_pow_left₀ 2 hq (by rw [h]; exact h2)⟩

/-- Primer 4, rešitev: v² = 32, v ≈ 5,7; brez trenja √40 ≈ 6,3.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#primer4-resitev
besedilo: »$v^2 = \dfrac{2 \cdot 800}{50} = 32\,\mathrm{m^2/s^2}$, zato $v \approx 5{,}7\,\mathrm{m/s}$. Brez trenja bi bila $v = \sqrt{40} \approx 6{,}3\,\mathrm{m/s}$.« -/
theorem primer4_resitev : (∀ v : ℝ, 50 * v ^ 2 / 2 = 800 ↔ v ^ 2 = 2 * 800 / 50) ∧ (2 * 800 / 50 : ℝ) = 32 ∧
    (∀ v : ℝ, 0 ≤ v → v ^ 2 = 32 → |v - 5.7| < 0.05) ∧
    (∀ v : ℝ, 0 ≤ v → (50 * v ^ 2 / 2 = 50 * 10 * 2 ↔ v = √40)) ∧ |√40 - 6.3| < 0.05 := by
  refine ⟨fun v => ?_, by norm_num, fun v hv h => ?_, fun v hv => ?_, ?_⟩
  · constructor <;> intro h <;> linarith
  · have := koren_mej hv h 5.65 5.75 (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor <;> linarith
  · rw [eq_comm (a := v), Real.sqrt_eq_iff_mul_self_eq (by norm_num) hv]
    constructor <;> intro h <;> nlinarith
  · have := koren_mej (Real.sqrt_nonneg 40) (Real.sq_sqrt (by norm_num)) 6.25 6.35 (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor <;> linarith

example := primer4_resitev.2.2.1 (√32) (Real.sqrt_nonneg _) (Real.sq_sqrt (by norm_num))
example := primer4_resitev.2.2.2.1 (√40) (Real.sqrt_nonneg _)

/-! ## Pogoste napake -/

/-- Račun je odvisen od moči in časa: močnejša naprava lahko porabi manj.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#napaka-moc-energija
besedilo: »Račun je odvisen od moči in časa: $W = P \cdot t$« -/
theorem napaka_moc_energija : (∀ P W t : ℝ, 0 < t → (P = W / t ↔ W = P * t)) ∧
    ∀ p P T : ℝ, 0 < p → 0 < P → 0 < T → ∃ t, 0 < t ∧ P * T < p * t := by
  refine ⟨moc, fun p P T hp hP hT => ⟨P * T / p + 1, by positivity, ?_⟩⟩
  rw [mul_add, mul_div_cancel₀ _ hp.ne']; linarith

example := napaka_moc_energija.1 2000 360000 180 (by norm_num)
example := napaka_moc_energija.2 10 2000 180 (by norm_num) (by norm_num) (by norm_num)

/-- Obrnjeni izkoristek je nad 1, pravi pod 1; pri 13,5 od 18 je obrnjeni približno 133 %.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#napaka-obrnjen
besedilo: »Kdor deli vloženo s koristno, dobi število nad $1$, na primer $133\,\%$. Izkoristek je vedno koristno deljeno z vloženim in je manjši od $100\,\%$; večji rezultat je opozorilo, da je deljenje obrnjeno.« -/
theorem napaka_obrnjen : (∀ kor izg vl : ℝ, Naprava kor izg vl → 1 < eta vl kor ∧ eta kor vl < 1) ∧ |eta 18 13.5 - 133 / 100| < 0.005 := by
  refine ⟨fun kor izg vl h => ⟨(one_lt_div h.koristno).2 ?_, h.eta_meje.2.2⟩, by norm_num [eta, abs_lt]⟩
  have := h.izgube
  linarith [h.bilanca]

example := napaka_obrnjen.1 _ _ _ skiro_n

/-- Povprečje 70 % ni skupni izkoristek 28,8 %.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#napaka-povprecje
besedilo: »Pri verigi $40\,\%$, $90\,\%$, $80\,\%$ povprečje $70\,\%$ ni pravilno. Vsak člen dobi le tisto, kar je ostalo od prejšnjega, zato se izkoristki množijo.« -/
theorem napaka_povprecje : (40 + 90 + 80 : ℝ) / 3 = 70 ∧ (100 * (40 / 100) * (90 / 100) * (80 / 100) : ℝ) = 28.8 ∧ (28.8 : ℝ) ≠ 70 := by norm_num

/-- Enak izkoristek in enak dvig: delo in prejeta energija sta enaka, močnejši motor potrebuje manj časa.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#napaka-motor
besedilo: »Pri enakem izkoristku opravita šibkejši in močnejši motor enako delo in prejmeta enako energije; močnejši je le hitrejši« -/
theorem napaka_motor (A e W₁ W₂ P₁ P₂ t₁ t₂ : ℝ) (he : 0 < e) (h₁ : 0 < W₁) (h₂ : 0 < W₂) (e₁ : eta A W₁ = e) (e₂ : eta A W₂ = e)
    (hP : 0 < P₁) (hPP : P₁ < P₂) (w₁ : W₁ = P₁ * t₁) (w₂ : W₂ = P₂ * t₂) : W₁ = W₂ ∧ t₂ < t₁ := by
  unfold eta at e₁ e₂
  rw [div_eq_iff h₁.ne'] at e₁
  rw [div_eq_iff h₂.ne'] at e₂
  have hW : W₁ = W₂ := mul_left_cancel₀ he.ne' (by linarith)
  have hP2 : 0 < P₂ := by linarith
  refine ⟨hW, ?_⟩
  have t1 : t₁ = W₁ / P₁ := by rw [eq_div_iff hP.ne', w₁]; ring
  have t2 : t₂ = W₁ / P₂ := by rw [eq_div_iff hP2.ne', hW, w₂]; ring
  rw [t1, t2]; exact div_lt_div_of_pos_left h₁ hP hPP

example := napaka_motor 60000 0.6 100000 100000 5000 10000 20 10 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [eta]) (by norm_num [eta]) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 1 kWh ni 1000 J, ampak 3 600 000 J.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#napaka-kwh
besedilo: »Kilo pomeni $1000$ vatov, ura pa še $3600$ sekund. Popravek: $1\,\mathrm{kWh} = 3\,600\,000\,\mathrm{J}$.« -/
theorem napaka_kwh : kWh = 1000 * 3600 ∧ kWh = 3600000 ∧ kWh ≠ 1000 := by norm_num [kWh]

/-! ## Povzetek -/

/-- Povzetek: izkoristek iz energij in moči, vedno pod 1.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#povzetek-izkoristek
besedilo: »Izkoristek: $\eta = \dfrac{W_\mathrm{kor}}{W_\mathrm{vl}} = \dfrac{P_\mathrm{kor}}{P_\mathrm{vl}}$, vedno pod $100\,\%$.« -/
theorem povzetek_izkoristek (Wk Wi Wv Pk Pv t : ℝ) (h : Naprava Wk Wi Wv) (ht : 0 < t) (hPk : Pk = Wk / t) (hPv : Pv = Wv / t) :
    eta Wk Wv = Wk / Wv ∧ Wk / Wv = Pk / Pv ∧ eta Wk Wv < 1 :=
  ⟨rfl, (izkoristek Wk Wv Pk Pv t ht h.eta_meje.1 hPk hPv).2, h.eta_meje.2.2⟩

example := povzetek_izkoristek 13.5 4.5 18 6.75 9 2 skiro_n (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: moč, pri enakomernem gibanju F·v; vat je joule na sekundo.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#povzetek-moc
besedilo: »Moč je energija na sekundo: $P = \dfrac{W}{t}$, pri enakomernem gibanju $P = F \cdot v$; vat je joule na sekundo.« -/
theorem povzetek_moc (F s v t W P : ℝ) (ht : 0 < t) (hs : s = v * t) (hW : W = delo F s) (hP : W = P * t) :
    P = W / t ∧ P = F * v ∧ (W = 1 → t = 1 → P = 1) := by
  have h1 : P = W / t := (moc P W t ht).2 hP
  refine ⟨h1, ?_, fun a b => by rw [h1, a, b]; norm_num⟩
  rw [h1, hW]; exact (moc_sila_hitrost F s v t ht hs).2

example := povzetek_moc 20 10 2 5 200 40 (by norm_num) (by norm_num) (by norm_num [delo]) (by norm_num)
example := (povzetek_moc 1 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num [delo]) (by norm_num)).2.2 rfl rfl

/-- Povzetek: delo pri dvigu je m·g·h, delo pri pospeševanju iz mirovanja je m·v²/2.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#povzetek-delo
besedilo: »Delo $A = F \cdot s$; dvig da potencialno energijo $m g h$, gibanje kinetično $\dfrac{m v^2}{2}$.« -/
theorem povzetek_delo (m g h F a t v s F' : ℝ) (hF : F - m * g = 0) (hF' : F' = m * a) (hv : v = a * t) (hs : s = a * t ^ 2 / 2) :
    delo F' s = F' * s ∧ delo F h = m * g * h ∧ delo F' s = m * v ^ 2 / 2 :=
  ⟨rfl, potencialna m g h F _ hF rfl, delo_kin hF' hv hs⟩

example := povzetek_delo 50 10 2 500 2 3 6 9 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: 1 kWh = 3,6 MJ.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#povzetek-kwh
besedilo: »$1\,\mathrm{kWh} = 3{,}6\,\mathrm{MJ}$« -/
theorem povzetek_kwh : 1 * kWh = 3.6 * 10 ^ 6 := by norm_num [kWh]

/-- Povzetek: veriga poljubne dolžine: energija po vseh napravah je začetna krat zmnožek izkoristkov.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#povzetek-veriga
besedilo: »Pri verigi naprav se izkoristki množijo.« -/
theorem povzetek_veriga (E : ℝ) (l : List ℝ) : l.foldl (fun x e => x * e) E = E * l.prod := by
  induction l generalizing E with
  | nil => simp
  | cons a l ih => rw [List.foldl_cons, ih, List.prod_cons]; ring

/-! ## Analogija -/

/-- Menjalnica: 95 od 100, provizija 5, izkoristek 95 %.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#menjalnica
besedilo: »Daš $100$ evrov (vložena energija), dobiš tujo valuto v vrednosti $95$ evrov (koristna energija), $5$ evrov obdrži menjalnica kot provizijo (izgube). »Izkoristek« menjalnice je $95\,\%$« -/
theorem menjalnica : Naprava 95 5 100 ∧ eta 95 100 = 95 / 100 := ⟨by constructor <;> norm_num, by norm_num [eta]⟩

/-- Zapravljanje s hitrostjo p (evrov na uro), manjšo od P, lahko pri dovolj dolgem času da več.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#zapravljanje
besedilo: »Kdor zapravlja počasi, a dolgo, lahko porabi več od nekoga, ki zapravi hitro, a le za kratek čas.« -/
theorem zapravljanje (p P T : ℝ) (hp : 0 < p) (hP : p < P) (hT : 0 < T) : ∃ t, T < t ∧ P * T < p * t := by
  refine ⟨P * T / p + 1, ?_, ?_⟩
  · have : T ≤ P * T / p := by rw [le_div_iff₀ hp]; nlinarith
    linarith
  · rw [mul_add, mul_div_cancel₀ _ hp.ne']; linarith

example := zapravljanje 10 2000 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- 1500 W: 1500 J v vsaki sekundi, v uri 1,5 kWh, ne 1500 J.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#sesalnik
besedilo: »$1500\,\mathrm{W}$ pomeni $1500\,\mathrm{J}$ v vsaki sekundi, v uri torej $1{,}5\,\mathrm{kWh}$.« -/
theorem sesalnik : (1500 * 1 : ℝ) = 1500 ∧ 1500 * 3600 = 1.5 * kWh ∧ (1500 * 3600 : ℝ) ≠ 1500 := by norm_num [kWh]

/-- Obrnjeno deljenje da 133 %; izkoristek ne more biti nad 100 %.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#skiro-133
besedilo: »Deljenje je obrnjeno: delil si prejeto s koristnim. Izkoristek ne more biti nad $100\,\%$.« -/
theorem skiro_133 : |eta 18 13.5 - 133 / 100| < 0.005 ∧ ∀ kor izg vl : ℝ, Naprava kor izg vl → ¬ 1 < eta kor vl :=
  ⟨by norm_num [eta, abs_lt], fun _ _ _ h => not_lt.2 h.eta_meje.2.2.le⟩

example := skiro_133.2 _ _ _ skiro_n

/-- 25 % je delež izgub.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#skiro-25
besedilo: »To je delež izgub (toplote), ne koristnega dela.« -/
theorem skiro_25 : eta 4.5 18 = 25 / 100 ∧ eta 13.5 18 ≠ 25 / 100 := by norm_num [eta]

/-- Izkoristek e-skiroja.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#skiro
besedilo: »$\eta = \dfrac{13{,}5\,\mathrm{kJ}}{18\,\mathrm{kJ}} = 0{,}75 = 75\,\%$.« -/
theorem skiro : eta 13.5 18 = 13.5 / 18 ∧ (13.5 / 18 : ℝ) = 0.75 ∧ (0.75 : ℝ) = 75 / 100 := by norm_num [eta]

/-- Energije v Wh: 20, 45, 100, 150; po moči je LED (9 W) pred polnilnikom in sesalnik (1500 W) pred kuhalnikom.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#razvrstitev
besedilo: »Energije so $20$, $45$, $100$ in $150\,\mathrm{Wh}$. Po moči bi bil vrstni red drugačen« -/
theorem razvrstitev : (10 * 2 : ℝ) = 20 ∧ (9 * 5 : ℝ) = 45 ∧ (2000 * (3 / 60) : ℝ) = 100 ∧ (1500 * (6 / 60) : ℝ) = 150 ∧
    (20 : ℝ) < 45 ∧ (45 : ℝ) < 100 ∧ (100 : ℝ) < 150 ∧ (9 : ℝ) < 10 ∧ (1500 : ℝ) < 2000 := by norm_num

/-- 61,7 je povprečje treh izkoristkov, ne skupni izkoristek.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#celica-617
besedilo: »To je povprečje izkoristkov. Vsak člen dobi le ostanek prejšnjega, zato jih zmnožiš.« -/
theorem celica_617 : |((20 + 90 + 75 : ℝ) / 3) - 61.7| < 0.05 ∧ (100 * (0.2 * 0.9 * 0.75) : ℝ) = 13.5 := by norm_num [abs_lt]

/-- 185 je vsota izkoristkov, nad 100.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#celica-185
besedilo: »Izkoristkov ne seštevamo; vsota nad $100\,\%$ je nemogoča.« -/
theorem celica_185 : (20 + 90 + 75 : ℝ) = 185 ∧ (100 : ℝ) < 185 ∧ ∀ kor izg vl : ℝ, Naprava kor izg vl → eta kor vl ≠ 185 / 100 :=
  ⟨by norm_num, by norm_num, fun _ _ _ h e => by have := h.eta_meje.2.2; rw [e] at this; norm_num at this⟩

example := celica_185.2.2 _ _ _ skiro_n

/-- Sončna celica, baterija, motor.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#celica
besedilo: »$\eta = 0{,}2 \cdot 0{,}9 \cdot 0{,}75 = 0{,}135 = 13{,}5\,\%$.« -/
theorem celica : (0.2 * 0.9 * 0.75 : ℝ) = 0.135 ∧ (0.135 : ℝ) = 13.5 / 100 := by norm_num

/-- Enako delo in izkoristek: vložena energija je enaka pri vsaki moči.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#motor-enako
besedilo: »Delo za dvig je enako, izkoristek tudi, zato je tudi vložena energija enaka. Močnejši motor jo le hitreje prejme.« -/
theorem motor_enako (A e W₁ W₂ P₁ P₂ t₁ t₂ : ℝ) (he : 0 < e) (h₁ : 0 < W₁) (h₂ : 0 < W₂) (e₁ : eta A W₁ = e) (e₂ : eta A W₂ = e)
    (hP : 0 < P₁) (hPP : P₁ < P₂) (w₁ : W₁ = P₁ * t₁) (w₂ : W₂ = P₂ * t₂) : W₁ = W₂ ∧ t₂ < t₁ :=
  napaka_motor A e W₁ W₂ P₁ P₂ t₁ t₂ he h₁ h₂ e₁ e₂ hP hPP w₁ w₂

example := motor_enako 60000 0.6 100000 100000 5000 10000 20 10 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [eta]) (by norm_num [eta]) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Dvakratna moč pri enakem delu in izkoristku: enaka vložena energija, polovični čas.
trditev: FIZ-TEK-OS/delo-energija-in-izkoristek#motor
besedilo: »Pri enakem delu in izkoristku je vložena energija enaka; dvakrat večja moč pomeni pol krajši čas.« -/
theorem motor (A e W₁ W₂ P t₁ t₂ : ℝ) (he : 0 < e) (h₁ : 0 < W₁) (h₂ : 0 < W₂) (e₁ : eta A W₁ = e) (e₂ : eta A W₂ = e)
    (hP : 0 < P) (w₁ : W₁ = P * t₁) (w₂ : W₂ = 2 * P * t₂) : W₁ = W₂ ∧ t₂ = t₁ / 2 := by
  unfold eta at e₁ e₂
  rw [div_eq_iff h₁.ne'] at e₁
  rw [div_eq_iff h₂.ne'] at e₂
  have hW : W₁ = W₂ := mul_left_cancel₀ he.ne' (by linarith)
  exact ⟨hW, mul_left_cancel₀ hP.ne' (by linarith)⟩

example := motor 60000 0.6 100000 100000 5000 20 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num [eta]) (by norm_num [eta])
  (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_TEK_OS.DeloEnergijaInIzkoristek
