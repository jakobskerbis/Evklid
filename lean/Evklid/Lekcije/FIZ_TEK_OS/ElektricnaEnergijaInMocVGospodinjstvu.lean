/-
vir: content/lessons/FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu.md
sha256: 277c1dcbaabe6c97b6553a8357858c55aac024d02011964bcc15eb70cf85273c
Model: naprava v omrežju je `Porabnik P U I R`: P = U·I (moč) in Ohmov zakon U = R·I, vse količine so pozitivne. Pri zaporedni
vezavi (`Zaporedno`) teče skozi oba upora isti tok, napetosti se seštejeta; pri vzporedni je napetost ista, tokovi se
seštejejo (Kirchhoffov zakon). Iz napisa (U, P) je upor `upor U P` = U²/P, pri drugi napetosti je upor stalen. Količine so
realna števila v V, A, Ω, W; čas je v urah, energija `vWh P t` v vatnih urah in `vkWh P t` = P·t/1000 v kilovatnih urah,
1 Wh = 3600 J, denar v evrih. »≈«, »približno« in »skoraj« so dokazani z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: podatki o napravah, cenah in napetosti v omrežju, meritve z ampermetrom, da zakona veljata za resnične naprave, varovalka
kot naprava, zgodbe in opisi (stanje pripravljenosti, termostat, »največ naredijo naprave, ki grejejo«), graf in simulacija.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.ElektricnaEnergijaInMocVGospodinjstvu

/-- Naprava z močjo P na napetosti U, skozi katero teče tok I, z uporom R. -/
structure Porabnik (P U I R : ℝ) : Prop where
  moc : P = U * I
  ohm : U = R * I
  tok : 0 < I
  up : 0 < R

/-- Zaporedno vezana upora na napetosti U: isti tok I, delni napetosti U₁ in U₂. -/
structure Zaporedno (U I R₁ R₂ U₁ U₂ : ℝ) : Prop where
  ohm₁ : U₁ = R₁ * I
  ohm₂ : U₂ = R₂ * I
  vsota : U = U₁ + U₂

/-- Upor naprave z napisom (U, P). -/
noncomputable def upor (U P : ℝ) : ℝ := U ^ 2 / P

/-- Energija v Wh: moč v W, čas v h. -/
def vWh (P t : ℝ) : ℝ := P * t

/-- Energija v kWh: moč v W, čas v h. -/
noncomputable def vkWh (P t : ℝ) : ℝ := P * t / 1000

/-- Vatna ura v joulih: moč 1 W deluje 3600 s. -/
def wh : ℝ := 1 * 3600

/-- pomozno -/
theorem Porabnik.kvadrat {P U I R : ℝ} (h : Porabnik P U I R) : P = U ^ 2 / R ∧ P = I ^ 2 * R := by
  have := h.up.ne'
  refine ⟨?_, by rw [h.moc, h.ohm]; ring⟩
  rw [h.moc, h.ohm]; field_simp

/-- pomozno -/
theorem Porabnik.nap {P U I R : ℝ} (h : Porabnik P U I R) : 0 < U ∧ 0 < P ∧ I = P / U ∧ R = U ^ 2 / P := by
  have hU : 0 < U := by rw [h.ohm]; exact mul_pos h.up h.tok
  have hP : 0 < P := by rw [h.moc]; exact mul_pos hU h.tok
  refine ⟨hU, hP, by rw [eq_div_iff hU.ne', h.moc]; ring, ?_⟩
  rw [eq_div_iff hP.ne', h.kvadrat.1]; have := h.up.ne'; field_simp

/-- pomozno -/
theorem Zaporedno.tok {U I R₁ R₂ U₁ U₂ : ℝ} (h : Zaporedno U I R₁ R₂ U₁ U₂) (h₁ : 0 < R₁) (h₂ : 0 < R₂) :
    I = U / (R₁ + R₂) ∧ U * I = U ^ 2 / (R₁ + R₂) := by
  have h0 : R₁ + R₂ ≠ 0 := by positivity
  have : I = U / (R₁ + R₂) := by rw [eq_div_iff h0, h.vsota, h.ohm₁, h.ohm₂]; ring
  exact ⟨this, by rw [this]; ring⟩

/-- Zaporedna vezava dveh grelcev z močema P₁ in P₂ pri napetosti U: večji upor, manjši napetosti, manjša moč.
pomozno -/
theorem Zaporedno.manj {U I P₁ P₂ U₁ U₂ : ℝ} (hU : 0 < U) (h₁ : 0 < P₁) (h₂ : 0 < P₂)
    (h : Zaporedno U I (upor U P₁) (upor U P₂) U₁ U₂) :
    U₁ < U ∧ U₂ < U ∧ upor U P₁ < upor U P₁ + upor U P₂ ∧ upor U P₂ < upor U P₁ + upor U P₂ ∧ U * I < P₁ ∧ U * I < P₂ := by
  have r₁ : 0 < upor U P₁ := by unfold upor; positivity
  have r₂ : 0 < upor U P₂ := by unfold upor; positivity
  obtain ⟨hI, hP⟩ := h.tok r₁ r₂
  have hI0 : 0 < I := by rw [hI]; positivity
  have a₁ : 0 < U₁ := by rw [h.ohm₁]; positivity
  have a₂ : 0 < U₂ := by rw [h.ohm₂]; positivity
  have hv := h.vsota
  have hU2 : 0 < U ^ 2 := by positivity
  refine ⟨by linarith, by linarith, by linarith, by linarith, ?_, ?_⟩
  · calc U * I = U ^ 2 / (upor U P₁ + upor U P₂) := hP
      _ < U ^ 2 / upor U P₁ := div_lt_div_of_pos_left hU2 r₁ (by linarith)
      _ = P₁ := by unfold upor; field_simp
  · calc U * I = U ^ 2 / (upor U P₁ + upor U P₂) := hP
      _ < U ^ 2 / upor U P₂ := div_lt_div_of_pos_left hU2 r₂ (by linarith)
      _ = P₂ := by unfold upor; field_simp

/-- Dva grelca 1000 W pri 230 V, zaporedno.
pomozno -/
theorem dva_ista : Zaporedno 230 (500 / 230) (upor 230 1000) (upor 230 1000) 115 115 := by
  constructor <;> norm_num [upor]

/-- Grelca 1000 W in 500 W pri 230 V, zaporedno.
pomozno -/
theorem dva_razlicna : Zaporedno 230 (230 / 158.7) (upor 230 1000) (upor 230 500) (230 / 3) (2 * 230 / 3) := by
  constructor <;> norm_num [upor]

/-- Radiator 2300 W.
pomozno -/
theorem radiator : Porabnik 2300 230 10 23 := by constructor <;> norm_num

/-! ## Moč, tok in napetost -/

/-- Tabela: LED žarnica.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#tabela-led
besedilo: »| LED žarnica | $0{,}04$ | $9{,}2$ | $230$ |« -/
theorem tabela_led : (9.2 : ℝ) / 0.04 = 230 := by norm_num

/-- Tabela: hladilnik.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#tabela-hladilnik
besedilo: »| hladilnik | $0{,}5$ | $115$ | $230$ |« -/
theorem tabela_hladilnik : (115 : ℝ) / 0.5 = 230 := by norm_num

/-- Tabela: sušilnik.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#tabela-susilnik
besedilo: »| sušilnik | $5$ | $1150$ | $230$ |« -/
theorem tabela_susilnik : (1150 : ℝ) / 5 = 230 := by norm_num

/-- Tabela: radiator.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#tabela-radiator
besedilo: »| radiator | $10$ | $2300$ | $230$ |« -/
theorem tabela_radiator : (2300 : ℝ) / 10 = 230 := by norm_num

/-- Količnik P : I je v vseh vrsticah 230 V, zato je P = 230·I; splošno je P/I = U natanko pri P = U·I.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#kolicnik-je-napetost
besedilo: »Zadnji stolpec je vedno $230$, toliko kot napetost. Moč je torej napetost, pomnožena s tokom:« -/
theorem kolicnik_je_napetost : (∀ x ∈ [((9.2 : ℝ), (0.04 : ℝ)), (115, 0.5), (1150, 5), (2300, 10)], x.1 / x.2 = 230 ∧ x.1 = 230 * x.2) ∧
    ∀ P U I : ℝ, 0 < I → (P / I = U ↔ P = U * I) :=
  ⟨by norm_num, fun P U I h => div_eq_iff h.ne'⟩

example := kolicnik_je_napetost.1 (115, 0.5) (by simp)
example := kolicnik_je_napetost.2 115 230 0.5 (by norm_num)

/-- P = U·I iz definicij: moč je energija na čas (P·t = W), napetost energija na naboj (W = U·Q), tok naboj na čas (Q = I·t).
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#moc-je-napetost-krat-tok
besedilo: »$$P = U \cdot I$$« -/
theorem moc_je_napetost_krat_tok (P U I W Q t : ℝ) (ht : 0 < t) (hP : P * t = W) (hU : W = U * Q) (hI : Q = I * t) :
    P = U * I := by
  have : P * t = U * I * t := by rw [hP, hU, hI]; ring
  exact mul_right_cancel₀ ht.ne' this

example := moc_je_napetost_krat_tok 2300 230 10 4600 20 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pri isti napetosti ima naprava večjo moč natanko tedaj, ko skoznjo teče večji tok.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#vecja-moc-vecji-tok
besedilo: »Ena napetost za vse naprave pomeni: večja moč, večji tok.« -/
theorem vecja_moc_vecji_tok (P₁ P₂ U I₁ I₂ R₁ R₂ : ℝ) (h₁ : Porabnik P₁ U I₁ R₁) (h₂ : Porabnik P₂ U I₂ R₂) :
    P₁ < P₂ ↔ I₁ < I₂ := by
  rw [h₁.moc, h₂.moc]; exact mul_lt_mul_iff_right₀ h₁.nap.1

example := vecja_moc_vecji_tok 115 2300 230 0.5 10 460 23 (by constructor <;> norm_num) radiator

/-- Mikrovalovna pečica.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#mikrovalovka
besedilo: »$I = \dfrac{690\,\mathrm{W}}{230\,\mathrm{V}} = 3\,\mathrm{A}$. Moč je trikrat $230$, zato je tok $3\,\mathrm{A}$.« -/
theorem mikrovalovka : (∀ I : ℝ, 690 = 230 * I ↔ I = 690 / 230) ∧ (690 : ℝ) / 230 = 3 ∧ (690 : ℝ) = 3 * 230 := by
  refine ⟨fun I => ?_, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith

/-! ## Koliko energije -/

/-- Tabela energije: 1000 W, 1 h.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#energija-1
besedilo: »| $1000\,\mathrm{W}$ | $1\,\mathrm{h}$ | $1000\,\mathrm{Wh}$ |« -/
theorem energija_1 : vWh 1000 1 = 1000 := by norm_num [vWh]

/-- Tabela energije: 100 W, 10 h.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#energija-2
besedilo: »| $100\,\mathrm{W}$ | $10\,\mathrm{h}$ | $1000\,\mathrm{Wh}$ |« -/
theorem energija_2 : vWh 100 10 = 1000 := by norm_num [vWh]

/-- Tabela energije: 2000 W, 0,5 h.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#energija-3
besedilo: »| $2000\,\mathrm{W}$ | $0{,}5\,\mathrm{h}$ | $1000\,\mathrm{Wh}$ |« -/
theorem energija_3 : vWh 2000 0.5 = 1000 := by norm_num [vWh]

/-- Tabela energije: 10 W, 100 h.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#energija-4
besedilo: »| $10\,\mathrm{W}$ | $100\,\mathrm{h}$ | $1000\,\mathrm{Wh}$ |« -/
theorem energija_4 : vWh 10 100 = 1000 := by norm_num [vWh]

/-- Energija iz moči in časa: P = W/t natanko pri W = P·t.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#energija
besedilo: »$$W = P \cdot t$$« -/
theorem energija (W P t : ℝ) (ht : 0 < t) : W = P * t ↔ P = W / t := by
  rw [eq_div_iff ht.ne']; exact eq_comm

example := energija 1000 100 10 (by norm_num)

/-- kWh: P v kW krat t v h je energija v kWh; 1 kWh = 1000 Wh = 3,6 MJ; vsaka vrstica tabele je 1 kWh.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#kilovatna-ura
besedilo: »Če $P$ vstaviš v kW in $t$ v urah, dobiš energijo v **kilovatnih urah** (kWh), $1\,\mathrm{kWh} = 1000\,\mathrm{Wh}$. Vsaka vrstica tabele je natanko $1\,\mathrm{kWh} = 3{,}6\,\mathrm{MJ}$« -/
theorem kilovatna_ura : (∀ p t : ℝ, vkWh (1000 * p) t = p * t) ∧ (∀ t, vkWh 1000 t * 1000 = vWh 1000 t) ∧ vWh 1000 1 = 1000 ∧
    vkWh 1000 1 = 1 ∧ vkWh 100 10 = 1 ∧ vkWh 2000 0.5 = 1 ∧ vkWh 10 100 = 1 ∧ 1000 * wh = 3.6 * 10 ^ 6 := by
  refine ⟨fun p t => by unfold vkWh; ring, fun t => by unfold vkWh vWh; ring, ?_⟩
  norm_num [vkWh, vWh, wh]

/-- Strošek: cena c na kWh pomeni C/W = c, kar je natanko C = W·c.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#strosek
besedilo: »$$C = W \cdot c$$« -/
theorem strosek (C W c : ℝ) (hW : 0 < W) : C = W * c ↔ C / W = c := by
  rw [div_eq_iff hW.ne', mul_comm c]

example := strosek 60 300 0.2 (by norm_num)

/-! ## Moč in upor -/

/-- Iz P = U·I z Ohmovim zakonom I = U/R sledi P = U²/R.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#moc-in-upor
besedilo: »$$P = \frac{U^2}{R}$$« -/
theorem moc_in_upor (P U I R : ℝ) (hP : P = U * I) (hI : I = U / R) : P = U ^ 2 / R := by
  rw [hP, hI]; ring

example := moc_in_upor 2300 230 10 23 (by norm_num) (by norm_num)

/-- Ista napetost: večja moč pri manjšem uporu; radiator 23 Ω, LED žarnica 9,2 W 5750 Ω; P = I²·R.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#manjsi-upor-vecja-moc
besedilo: »Pri isti napetosti ima večjo moč porabnik z **manjšim** uporom. Radiator $2300\,\mathrm{W}$ ima $R = \dfrac{230^2}{2300} = 23\,\Omega$, LED žarnica pa več tisoč ohmov. Z $U = R \cdot I$ pa dobiš še $P = I^2 R$.« -/
theorem manjsi_upor_vecja_moc : (∀ P₁ P₂ U I₁ I₂ R₁ R₂ : ℝ, Porabnik P₁ U I₁ R₁ → Porabnik P₂ U I₂ R₂ → (P₁ < P₂ ↔ R₂ < R₁)) ∧
    upor 230 2300 = 230 ^ 2 / 2300 ∧ (230 ^ 2 / 2300 : ℝ) = 23 ∧ upor 230 9.2 = 5750 ∧
    ∀ P U I R : ℝ, Porabnik P U I R → P = I ^ 2 * R := by
  refine ⟨fun P₁ P₂ U I₁ I₂ R₁ R₂ h₁ h₂ => ?_, rfl, by norm_num, by norm_num [upor], fun P U I R h => h.kvadrat.2⟩
  have hU : 0 < U ^ 2 := by have := h₁.nap.1; positivity
  rw [h₁.kvadrat.1, h₂.kvadrat.1, div_lt_div_iff_of_pos_left hU h₁.up h₂.up]

example := manjsi_upor_vecja_moc.1 115 2300 230 0.5 10 460 23 (by constructor <;> norm_num) radiator
example := manjsi_upor_vecja_moc.2.2.2.2 2300 230 10 23 radiator

/-- Dva grelca 1000 W zaporedno na 230 V: skupaj 500 W, vsak 115 V in 250 W, skupni upor je dvojni.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#dva-grelca
besedilo: »Samo $500\,\mathrm{W}$, ne $2000\,\mathrm{W}$. Zaporedno se upora seštejeta, zato je skupni upor dvakrat večji. Pri isti napetosti je po $P = \dfrac{U^2}{R}$ moč polovična. Vsak grelec dobi le $115\,\mathrm{V}$ in ima $250\,\mathrm{W}$.« -/
theorem dva_grelca (I U₁ U₂ : ℝ) (h : Zaporedno 230 I (upor 230 1000) (upor 230 1000) U₁ U₂) :
    230 * I = 500 ∧ (500 : ℝ) ≠ 2000 ∧ upor 230 1000 + upor 230 1000 = 2 * upor 230 1000 ∧ 230 * I = 1000 / 2 ∧
    U₁ = 115 ∧ U₂ = 115 ∧ U₁ * I = 250 ∧ U₂ * I = 250 := by
  have hI : I = 500 / 230 := by rw [(h.tok (by norm_num [upor]) (by norm_num [upor])).1]; norm_num [upor]
  have h1 := h.ohm₁
  have h2 := h.ohm₂
  rw [h1, h2, hI]; norm_num [upor]

example := dva_grelca _ _ _ dva_ista

/-- Vzporedno: napetost je skupna, tokovi in moči se seštejejo; pri 16 A je moč največ 3680 W.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#hisna-napeljava
besedilo: »Vtičnice so vezane **vzporedno**, zato ima vsaka naprava $230\,\mathrm{V}$, tokovi pa se seštevajo« -/
theorem hisna_napeljava (P₁ P₂ I₁ I₂ R₁ R₂ I : ℝ) (h₁ : Porabnik P₁ 230 I₁ R₁) (h₂ : Porabnik P₂ 230 I₂ R₂) (hI : I = I₁ + I₂) :
    230 * I = P₁ + P₂ ∧ I = 230 / R₁ + 230 / R₂ := by
  have e₁ := h₁.ohm
  have e₂ := h₂.ohm
  have u₁ := h₁.up.ne'
  have u₂ := h₂.up.ne'
  refine ⟨by rw [h₁.moc, h₂.moc, hI]; ring, ?_⟩
  rw [hI, show I₁ = 230 / R₁ by rw [eq_div_iff u₁]; linarith, show I₂ = 230 / R₂ by rw [eq_div_iff u₂]; linarith]

example := hisna_napeljava 2300 115 10 0.5 23 460 10.5 radiator (by constructor <;> norm_num) (by norm_num)

/-- Varovalka 16 A: tok je v mejah natanko tedaj, ko moč ne preseže 230·16 = 3680 W.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#varovalka
besedilo: »Na tak tokokrog lahko hkrati priključiš največ $230\,\mathrm{V} \cdot 16\,\mathrm{A} = 3680\,\mathrm{W}$.« -/
theorem varovalka : (∀ I : ℝ, I ≤ 16 ↔ 230 * I ≤ 230 * 16) ∧ (230 * 16 : ℝ) = 3680 :=
  ⟨fun I => by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Število ur v letu s 365 dnevi.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#ure-v-letu
besedilo: »$365 \cdot 24 = 8760$ ur v letu.« -/
theorem ure_v_letu : 365 * 24 = 8760 := by norm_num

/-! ## Primer 1 -/

/-- Primer 1, obrazca: energija v kWh pri ceni c na kWh.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer1-obrazca
besedilo: »$W = P \cdot t$, $C = W \cdot c$« -/
theorem primer1_obrazca (W P t C c : ℝ) (ht : 0 < t) (hP : 0 < P) :
    (P = W / t ∧ C / W = c) ↔ (W = P * t ∧ C = W * c) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hW : W = P * t := ((energija W P t ht).2 h1)
    exact ⟨hW, (strosek C W c (by rw [hW]; positivity)).2 h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨(energija W P t ht).1 h1, (strosek C W c (by rw [h1]; positivity)).1 h2⟩

example := primer1_obrazca 300 2 150 60 0.2 (by norm_num) (by norm_num)

/-- Primer 1, korak 1.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer1-kw
besedilo: »Moč v kW, da dobimo kWh: $P = 2\,\mathrm{kW}$.« -/
theorem primer1_kw : (2000 : ℝ) = 2 * 1000 ∧ ∀ t, vkWh 2000 t = 2 * t := by
  refine ⟨by norm_num, fun t => by unfold vkWh; ring⟩

/-- Primer 1, korak 2.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer1-cas
besedilo: »Čas: $t = 5 \cdot 30 = 150\,\mathrm{h}$.« -/
theorem primer1_cas : 5 * 30 = 150 := by norm_num

/-- Primer 1, korak 3.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer1-energija
besedilo: »Energija: $W = 2\,\mathrm{kW} \cdot 150\,\mathrm{h} = 300\,\mathrm{kWh}$.« -/
theorem primer1_energija : vkWh 2000 (5 * 30) = 2 * 150 ∧ (2 * 150 : ℝ) = 300 := by norm_num [vkWh]

/-- Primer 1, korak 4.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer1-strosek
besedilo: »Strošek: $C = 300 \cdot 0{,}20 = 60$ €.« -/
theorem primer1_strosek : vkWh 2000 (5 * 30) * 0.20 = 300 * 0.20 ∧ (300 * 0.20 : ℝ) = 60 := by norm_num [vkWh]

/-- Primer 1, korak 5: polnilnik.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer1-polnilnik
besedilo: »Polnilnik dela $2 \cdot 30 = 60\,\mathrm{h}$: $W_p = 0{,}01\,\mathrm{kW} \cdot 60\,\mathrm{h} = 0{,}6\,\mathrm{kWh}$, kar stane $0{,}12$ €.« -/
theorem primer1_polnilnik : (2 * 30 : ℝ) = 60 ∧ vkWh 10 (2 * 30) = 0.01 * 60 ∧ (0.01 * 60 : ℝ) = 0.6 ∧
    vkWh 10 (2 * 30) * 0.20 = 0.12 := by norm_num [vkWh]

/-- Primer 1, odgovor: 60 € in 12 centov, razmerje je 500.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer1-odgovor
besedilo: »radiator stane $60$ € na mesec, polnilnik $12$ centov, kar je $500$-krat manj.« -/
theorem primer1_odgovor : vkWh 2000 (5 * 30) * 0.20 = 60 ∧ vkWh 10 (2 * 30) * 0.20 = 12 / 100 ∧
    vkWh 2000 (5 * 30) * 0.20 = 500 * (vkWh 10 (2 * 30) * 0.20) := by norm_num [vkWh]

/-! ## Primer 2 -/

/-- Primer 2, obrazci: moč iz toka in napetosti, energija, strošek; skupaj C = U·I·t·c.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer2-obrazci
besedilo: »$P = U \cdot I$, $W = P \cdot t$, $C = W \cdot c$« -/
theorem primer2_obrazci (P U I R W t C c : ℝ) (h : Porabnik P U I R) (ht : 0 < t) (hW : P = W / t) (hc : C / W = c) :
    P = U * I ∧ W = P * t ∧ C = W * c ∧ C = U * I * t * c := by
  obtain ⟨h1, h2⟩ := (primer1_obrazca W P t C c ht h.nap.2.1).1 ⟨hW, hc⟩
  exact ⟨h.moc, h1, h2, by rw [h2, h1, h.moc]⟩

example := primer2_obrazci 2300 230 10 23 4600 2 920 0.2 radiator (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer2-moc
besedilo: »Moč: $P = 230\,\mathrm{V} \cdot 1{,}5\,\mathrm{A} = 345\,\mathrm{W} = 0{,}345\,\mathrm{kW}$.« -/
theorem primer2_moc : (230 * 1.5 : ℝ) = 345 ∧ (345 : ℝ) = 0.345 * 1000 := by norm_num

/-- Primer 2, korak 2.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer2-cas
besedilo: »Čas: $t = 8 \cdot 20 = 160\,\mathrm{h}$.« -/
theorem primer2_cas : 8 * 20 = 160 := by norm_num

/-- Primer 2, korak 3.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer2-energija
besedilo: »Energija: $W = 0{,}345\,\mathrm{kW} \cdot 160\,\mathrm{h} = 55{,}2\,\mathrm{kWh}$.« -/
theorem primer2_energija : vkWh (230 * 1.5) (8 * 20) = 0.345 * 160 ∧ (0.345 * 160 : ℝ) = 55.2 := by norm_num [vkWh]

/-- Primer 2, korak 4.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer2-strosek
besedilo: »Strošek: $C = 55{,}2 \cdot 0{,}20 = 11{,}04$ €.« -/
theorem primer2_strosek : vkWh (230 * 1.5) (8 * 20) * 0.20 = 55.2 * 0.20 ∧ (55.2 * 0.20 : ℝ) = 11.04 := by norm_num [vkWh]

/-- Primer 2, odgovor; 11 € je zaokroženo na cel evro.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer2-odgovor
besedilo: »kabel ima moč $345\,\mathrm{W}$, ogrevanje žleba stane približno $11$ €.« -/
theorem primer2_odgovor : (230 * 1.5 : ℝ) = 345 ∧ |vkWh (230 * 1.5) (8 * 20) * 0.20 - 11| < 0.5 := by norm_num [vkWh, abs_lt]

/-! ## Primer 3 -/

/-- Primer 3, obrazca: moč iz energije in tok iz moči.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer3-obrazca
besedilo: »$P = \dfrac{W}{t}$, $I = \dfrac{P}{U}$« -/
theorem primer3_obrazca (W P t U I : ℝ) (ht : 0 < t) (hU : 0 < U) : (W = P * t ∧ P = U * I) ↔ (P = W / t ∧ I = P / U) := by
  rw [energija W P t ht, eq_div_iff hU.ne', mul_comm I, @eq_comm _ P (U * I)]

example := primer3_obrazca 4800 200 24 230 (200 / 230) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: moč, ki v 24 h porabi 4,8 kWh, je ena sama.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer3-moc
besedilo: »Moč je energija na čas: $P = \dfrac{4{,}8\,\mathrm{kWh}}{24\,\mathrm{h}} = 0{,}2\,\mathrm{kW} = 200\,\mathrm{W}$.« -/
theorem primer3_moc : (∀ p : ℝ, vkWh (1000 * p) 24 = 4.8 ↔ p = 4.8 / 24) ∧ (4.8 / 24 : ℝ) = 0.2 ∧ (0.2 * 1000 : ℝ) = 200 := by
  refine ⟨fun p => ?_, by norm_num, by norm_num⟩
  unfold vkWh; constructor <;> intro h <;> linarith

/-- Primer 3, korak 2.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer3-tok
besedilo: »Tok iz $P = U \cdot I$: $I = \dfrac{200\,\mathrm{W}}{230\,\mathrm{V}} \approx 0{,}87\,\mathrm{A}$.« -/
theorem primer3_tok : (∀ I : ℝ, 200 = 230 * I ↔ I = 200 / 230) ∧ |(200 : ℝ) / 230 - 0.87| < 0.005 := by
  refine ⟨fun I => ?_, by norm_num [abs_lt]⟩
  constructor <;> intro h <;> linarith

/-- Primer 3, odgovor.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer3-odgovor
besedilo: »razvlažilnik ima moč $200\,\mathrm{W}$, skozenj teče približno $0{,}87\,\mathrm{A}$.« -/
theorem primer3_odgovor (P I : ℝ) (hW : vkWh P 24 = 4.8) (hP : P = 230 * I) : P = 200 ∧ |I - 0.87| < 0.005 := by
  unfold vkWh at hW
  have h1 : P = 200 := by linarith
  have h2 : I = 200 / 230 := by linarith
  exact ⟨h1, by rw [h2]; norm_num [abs_lt]⟩

example := primer3_odgovor 200 (200 / 230) (by norm_num [vkWh]) (by norm_num)

/-! ## Primer 4 -/

/-- Primer 4, obrazca: upor iz napisa, nato moč istega upora pri napetosti U'.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer4-obrazca
besedilo: »$R = \dfrac{U^2}{P}$, $P' = \dfrac{U'^2}{R}$« -/
theorem primer4_obrazca (P U I R P' U' I' : ℝ) (h : Porabnik P U I R) (h' : Porabnik P' U' I' R) :
    R = U ^ 2 / P ∧ P' = U' ^ 2 / R := ⟨h.nap.2.2.2, h'.kvadrat.1⟩

example := primer4_obrazca 2300 230 10 23 575 115 5 radiator (by constructor <;> norm_num)

/-- Primer 4, korak 1.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer4-upor
besedilo: »Upor ostane enak, zato ga izračunamo iz napisa: $R = \dfrac{230^2}{2000} = 26{,}45\,\Omega$.« -/
theorem primer4_upor : upor 230 2000 = 230 ^ 2 / 2000 ∧ (230 ^ 2 / 2000 : ℝ) = 26.45 := by norm_num [upor]

/-- Primer 4, rešitev: 1620 W; napetost pade za 10 %, moč za 19 %; splošno je razmerje moči kvadrat razmerja napetosti.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#primer4-resitev
besedilo: »$P' = \dfrac{207^2}{26{,}45} = 1620\,\mathrm{W}$. Napetost je padla za $10\,\%$, moč pa za $19\,\%$, ker je moč odvisna od kvadrata napetosti.« -/
theorem primer4_resitev : (207 : ℝ) ^ 2 / 26.45 = 1620 ∧ (207 : ℝ) = 230 * (1 - 10 / 100) ∧ (1620 : ℝ) = 2000 * (1 - 19 / 100) ∧
    ∀ P U I R P' U' I' : ℝ, Porabnik P U I R → Porabnik P' U' I' R → P' / P = (U' / U) ^ 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun P U I R P' U' I' h h' => ?_⟩
  have := h.nap.1.ne'
  have := h.up.ne'
  rw [h.kvadrat.1, h'.kvadrat.1]; field_simp

example := primer4_resitev.2.2.2 2300 230 10 23 575 115 5 radiator (by constructor <;> norm_num)

/-! ## Pogoste napake -/

/-- Hladilnik 115 W: v eni uri 115 Wh, v vsaki sekundi 115 J.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#napaka-moc-energija
besedilo: »Vat je že energija na sekundo. Hladilnik ima moč $115\,\mathrm{W}$; v eni uri porabi $115\,\mathrm{Wh}$.« -/
theorem napaka_moc_energija : vWh 115 1 = 115 ∧ vWh 115 (1 / 3600) * wh = 115 ∧ vWh 1 (1 / 3600) * wh = 1 := by norm_num [vWh, wh]

/-- 2000·150 = 300 000 je v Wh; v kWh je 1000-krat manj.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#napaka-vati
besedilo: »Kdor računa $2000 \cdot 150$ in napiše $300\,000\,\mathrm{kWh}$, ima $1000$-krat preveč. Pred množenjem pretvori W v kW, ali pa dobljene Wh deli s $1000$.« -/
theorem napaka_vati : vWh 2000 150 = 300000 ∧ vkWh 2000 150 = 300 ∧ (300000 : ℝ) = 1000 * vkWh 2000 150 ∧
    ∀ P t, vkWh P t = vWh P t / 1000 := by
  refine ⟨by norm_num [vWh], by norm_num [vkWh], by norm_num [vkWh], fun P t => rfl⟩

/-- 1 h 30 min je 1,5 h in ne 1,3 h.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#napaka-minute
besedilo: »$1\,\mathrm{h}\ 30\,\mathrm{min}$ ni $1{,}3\,\mathrm{h}$, ampak $1{,}5\,\mathrm{h}$. Minute deli s $60$.« -/
theorem napaka_minute : (1 + 30 / 60 : ℝ) = 1.5 ∧ (1 + 30 / 60 : ℝ) ≠ 1.3 := by norm_num

/-- Zaporedna grelca z napisoma (U, P₁) in (U, P₂) na napetosti U: vsak dobi manj kot U, upor zraste, moč je manjša od vsake napisne.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#napaka-zaporedna
besedilo: »Zaporedno vsak grelec dobi manjšo napetost, skupni upor zraste in moč pade, ne naraste.« -/
theorem napaka_zaporedna (U I P₁ P₂ U₁ U₂ : ℝ) (hU : 0 < U) (h₁ : 0 < P₁) (h₂ : 0 < P₂)
    (h : Zaporedno U I (upor U P₁) (upor U P₂) U₁ U₂) :
    U₁ < U ∧ U₂ < U ∧ upor U P₁ < upor U P₁ + upor U P₂ ∧ upor U P₂ < upor U P₁ + upor U P₂ ∧ U * I < P₁ ∧ U * I < P₂ :=
  h.manj hU h₁ h₂

example := napaka_zaporedna _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) dva_razlicna

/-- 5 W vse leto: 43,8 kWh, skoraj 44.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#napaka-pripravljenost
besedilo: »Naprava v stanju pripravljenosti s $5\,\mathrm{W}$ v letu porabi skoraj $44\,\mathrm{kWh}$.« -/
theorem napaka_pripravljenost : vkWh 5 (365 * 24) = 43.8 ∧ (43.5 : ℝ) ≤ vkWh 5 (365 * 24) ∧ vkWh 5 (365 * 24) < 44 := by
  norm_num [vkWh]

/-! ## Povzetek -/

/-- Povzetek: tri oblike moči.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#povzetek-moc
besedilo: »Moč električne naprave: $P = U \cdot I$; z Ohmovim zakonom tudi $P = \dfrac{U^2}{R} = I^2 R$.« -/
theorem povzetek_moc (P U I R : ℝ) (hR : 0 < R) (hP : P = U * I) (ohm : U = R * I) : P = U ^ 2 / R ∧ U ^ 2 / R = I ^ 2 * R := by
  have := hR.ne'
  constructor
  · rw [hP, ohm]; field_simp
  · rw [ohm]; field_simp

example := povzetek_moc 2300 230 10 23 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: energija, kW·h = kWh, 1 kWh = 3,6 MJ.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#povzetek-energija
besedilo: »Energija: $W = P \cdot t$; s $P$ v kW in $t$ v h dobiš kWh; $1\,\mathrm{kWh} = 3{,}6\,\mathrm{MJ}$.« -/
theorem povzetek_energija : (∀ W P t : ℝ, 0 < t → (W = P * t ↔ P = W / t)) ∧ (∀ p t, vkWh (1000 * p) t = p * t) ∧
    1000 * wh = 3.6 * 10 ^ 6 := ⟨energija, kilovatna_ura.1, kilovatna_ura.2.2.2.2.2.2.2⟩

example := povzetek_energija.1 1000 100 10 (by norm_num)

/-- Povzetek: strošek je energija v kWh krat cena za kWh; za napravo z močjo P v W je to P·t/1000·c.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#povzetek-strosek
besedilo: »Strošek: $C = W \cdot c$ (energija v kWh krat cena za kWh).« -/
theorem povzetek_strosek (C P t c : ℝ) (hP : 0 < P) (ht : 0 < t) :
    (C / vkWh P t = c ↔ C = vkWh P t * c) ∧ vkWh P t * c = P * t / 1000 * c :=
  ⟨(strosek C (vkWh P t) c (by unfold vkWh; positivity)).symm, rfl⟩

example := povzetek_strosek 60 2000 150 0.2 (by norm_num) (by norm_num)

/-- Povzetek: varovalka 16 A pri 230 V; pri vzporednih napravah se tokovi (in moči) seštejejo.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#povzetek-varovalka
besedilo: »Doma so naprave vzporedno na $230\,\mathrm{V}$; tokovi se seštevajo, varovalka $16\,\mathrm{A}$ dopušča največ $3680\,\mathrm{W}$.« -/
theorem povzetek_varovalka (P₁ P₂ I₁ I₂ R₁ R₂ I : ℝ) (h₁ : Porabnik P₁ 230 I₁ R₁) (h₂ : Porabnik P₂ 230 I₂ R₂) (hI : I = I₁ + I₂) :
    I = P₁ / 230 + P₂ / 230 ∧ (I ≤ 16 ↔ P₁ + P₂ ≤ 3680) := by
  have e₁ := h₁.moc
  have e₂ := h₂.moc
  exact ⟨by rw [hI, e₁, e₂]; ring, by constructor <;> intro h <;> linarith⟩

example := povzetek_varovalka 2300 115 10 0.5 23 460 10.5 radiator (by constructor <;> norm_num) (by norm_num)

/-- Povzetek: manjši upor, večja moč; zaporedna vezava grelcev da manjšo moč kot vsak sam.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#povzetek-upor
besedilo: »Pri isti napetosti ima večjo moč porabnik z manjšim uporom; zaporedna vezava grelcev moč zmanjša.« -/
theorem povzetek_upor : (∀ U R₁ R₂ : ℝ, 0 < U → 0 < R₁ → 0 < R₂ → (U ^ 2 / R₁ < U ^ 2 / R₂ ↔ R₂ < R₁)) ∧
    ∀ U I P₁ P₂ U₁ U₂ : ℝ, 0 < U → 0 < P₁ → 0 < P₂ → Zaporedno U I (upor U P₁) (upor U P₂) U₁ U₂ → U * I < P₁ ∧ U * I < P₂ :=
  ⟨fun U R₁ R₂ hU h₁ h₂ => div_lt_div_iff_of_pos_left (by positivity) h₁ h₂, fun U I P₁ P₂ U₁ U₂ hU h₁ h₂ h => (h.manj hU h₁ h₂).2.2.2.2⟩

example := povzetek_upor.1 230 460 23 (by norm_num) (by norm_num) (by norm_num)
example := povzetek_upor.2 _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) dva_razlicna

/-- Povzetek: hladilnik 115 W ves dan porabi več kot radiator 2000 W tri minute.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#povzetek-cas
besedilo: »Strošek je odvisen od moči in časa: majhna moč ves dan lahko stane več kot velika moč nekaj minut.« -/
theorem povzetek_cas (c : ℝ) (hc : 0 < c) : (115 : ℝ) < 2000 ∧ vkWh 2000 (3 / 60) * c < vkWh 115 24 * c := by
  refine ⟨by norm_num, mul_lt_mul_of_pos_right (by norm_num [vkWh]) hc⟩

example := povzetek_cas 0.2 (by norm_num)

/-! ## S številkami in zgodba -/

/-- Sušilnik, korak 1.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#susilnik-kw
besedilo: »Moč v kW: $1150\,\mathrm{W} = 1{,}15\,\mathrm{kW}$.« -/
theorem susilnik_kw : (1150 : ℝ) = 1.15 * 1000 := by norm_num

/-- Sušilnik, korak 2.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#susilnik-cas
besedilo: »Čas v urah: $12\,\mathrm{min} = 0{,}2\,\mathrm{h}$, v mesecu $0{,}2 \cdot 30 = 6\,\mathrm{h}$.« -/
theorem susilnik_cas : (12 / 60 : ℝ) = 0.2 ∧ (0.2 * 30 : ℝ) = 6 := by norm_num

/-- Sušilnik, korak 3.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#susilnik-energija
besedilo: »Energija: $W = 1{,}15 \cdot 6 = 6{,}9\,\mathrm{kWh}$.« -/
theorem susilnik_energija : vkWh 1150 (12 / 60 * 30) = 1.15 * 6 ∧ (1.15 * 6 : ℝ) = 6.9 := by norm_num [vkWh]

/-- Sušilnik, korak 4.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#susilnik-strosek
besedilo: »Strošek: $C = 6{,}9 \cdot 0{,}20 = 1{,}38$ €.« -/
theorem susilnik_strosek : vkWh 1150 (12 / 60 * 30) * 0.20 = 6.9 * 0.20 ∧ (6.9 * 0.20 : ℝ) = 1.38 := by norm_num [vkWh]

/-- Sušilnik, korak 5: 12 min na dan stane manj kot radiator iz Primera 1 (5 ur na dan).
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#susilnik-smiselnost
besedilo: »naprava z veliko močjo, a kratkim časom, stane manj kot radiator, ki dela ure.« -/
theorem susilnik_smiselnost : vkWh 1150 (12 / 60 * 30) * 0.20 < vkWh 2000 (5 * 30) * 0.20 := by norm_num [vkWh]

/-- Tok iz moči; sušilnik 5 A.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#susilnik-tok
besedilo: »Če moraš iz moči dobiti tok, dodaš korak $I = \dfrac{P}{U}$: sušilnik ima $\dfrac{1150}{230} = 5\,\mathrm{A}$.« -/
theorem susilnik_tok : (∀ P U I : ℝ, 0 < U → (P = U * I ↔ I = P / U)) ∧ (1150 / 230 : ℝ) = 5 := by
  refine ⟨fun P U I hU => ?_, by norm_num⟩
  rw [eq_div_iff hU.ne', mul_comm I]; exact eq_comm

example := susilnik_tok.1 1150 230 5 (by norm_num)

/-- Zgodba: 2 kW ves čas v 12 h bi dal 24 kWh, več kot 18 kWh s števca; zato je delal manj kot 12 h.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#termostat
besedilo: »Pomnožila je $2\,\mathrm{kW}$ z $12\,\mathrm{h}$ in dobila $24\,\mathrm{kWh}$. Več, kot je pokazal števec!« -/
theorem termostat : vkWh 2000 12 = 2 * 12 ∧ (2 * 12 : ℝ) = 24 ∧ (18 : ℝ) < 24 ∧ ∀ t, vkWh 2000 t ≤ 18 → t < 12 := by
  refine ⟨by norm_num [vkWh], by norm_num, by norm_num, fun t h => ?_⟩
  unfold vkWh at h; linarith

example := termostat.2.2.2 9 (by norm_num [vkWh])

/-! ## Preveri se -/

/-- Razvrstitev moči.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#razvrstitev
besedilo: »Iz $P = U \cdot I$: hladilnik $230 \cdot 0{,}5 = 115\,\mathrm{W}$, sušilnik $230 \cdot 5 = 1150\,\mathrm{W}$. Radiator ima $2\,\mathrm{kW} = 2000\,\mathrm{W}$« -/
theorem razvrstitev : (230 * 0.5 : ℝ) = 115 ∧ (230 * 5 : ℝ) = 1150 ∧ (2 * 1000 : ℝ) = 2000 ∧ (10 : ℝ) < 115 ∧ (115 : ℝ) < 1150 ∧
    (1150 : ℝ) < 2000 := by norm_num

/-- Varovalka: 4300 W preseže 3680 W; tok je pribl. 18,7 A.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#varovalka-izklopi
besedilo: »Skupna moč je $4300\,\mathrm{W}$, varovalka dopušča največ $230 \cdot 16 = 3680\,\mathrm{W}$.« -/
theorem varovalka_izklopi : (2300 + 2000 : ℝ) = 4300 ∧ (230 * 16 : ℝ) = 3680 ∧ (3680 : ℝ) < 4300 ∧
    ∀ I : ℝ, 230 * I = 4300 → 16 < I ∧ |I - 18.7| < 0.05 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun I h => ?_⟩
  rw [show I = 4300 / 230 by linarith]; norm_num [abs_lt]

example := varovalka_izklopi.2.2.2 (4300 / 230) (by norm_num)

/-- 7300 je v vatnih urah.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#polnilnik-7300
besedilo: »To so vatne ure. Za kWh deli s $1000$.« -/
theorem polnilnik_7300 : vWh 10 (2 * 365) = 7300 ∧ vkWh 10 (2 * 365) = 7300 / 1000 := by norm_num [vWh, vkWh]

/-- 0,02 kWh je poraba enega dne.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#polnilnik-002
besedilo: »To je poraba enega dne. Pomnoži še s $365$.« -/
theorem polnilnik_002 : vkWh 10 2 = 0.02 ∧ vkWh 10 (2 * 365) = 0.02 * 365 := by norm_num [vkWh]

/-- Polnilnik v letu: 7,3 kWh, pri 0,20 €/kWh 1,46 €, okoli 1,5 €.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#polnilnik
besedilo: »$W = 0{,}01\,\mathrm{kW} \cdot 2\,\mathrm{h} \cdot 365 = 7{,}3\,\mathrm{kWh}$ na leto, kar stane okoli $1{,}5$ €.« -/
theorem polnilnik : vkWh 10 (2 * 365) = 0.01 * 2 * 365 ∧ (0.01 * 2 * 365 : ℝ) = 7.3 ∧ |vkWh 10 (2 * 365) * 0.20 - 1.5| < 0.05 := by
  norm_num [vkWh, abs_lt]

/-- 2 je moč v kW.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#graf-2
besedilo: »To je moč v kW. Vprašanje sprašuje po vatih: $2\,\mathrm{kW} = 2000\,\mathrm{W}$.« -/
theorem graf_2 : (8 / 4 : ℝ) = 2 ∧ (2 * 1000 : ℝ) = 2000 := by norm_num

/-- 32 je zmnožek energije in časa, moč je količnik.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#graf-32
besedilo: »Energijo si pomnožil s časom. Moč je energija, deljena s časom.« -/
theorem graf_32 : (8 * 4 : ℝ) = 32 ∧ (∀ p : ℝ, vkWh (1000 * p) 4 = 8 ↔ p = 8 / 4) ∧ (32 : ℝ) ≠ 8 / 4 := by
  refine ⟨by norm_num, fun p => ?_, by norm_num⟩
  unfold vkWh; constructor <;> intro h <;> linarith

/-- 0,5 je obrnjeni količnik t/W.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#graf-05
besedilo: »Čas si delil z energijo. Moč je $\dfrac{W}{t}$, ne $\dfrac{t}{W}$.« -/
theorem graf_05 : (4 / 8 : ℝ) = 0.5 ∧ (8 / 4 : ℝ) ≠ 4 / 8 := by norm_num

/-- Moč radiatorja z grafa.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#graf
besedilo: »$P = \dfrac{8\,\mathrm{kWh}}{4\,\mathrm{h}} = 2\,\mathrm{kW} = 2000\,\mathrm{W}$.« -/
theorem graf : (∀ P : ℝ, vkWh P 4 = 8 ↔ P = 2000) ∧ (8 / 4 : ℝ) = 2 ∧ (2 * 1000 : ℝ) = 2000 := by
  refine ⟨fun P => ?_, by norm_num, by norm_num⟩
  unfold vkWh; constructor <;> intro h <;> linarith

/-- Vzporedno sta moči pri 230 V napisni in se seštejeta v 1500 W; zaporedno je moč manjša.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#grelca-1500
besedilo: »Moči bi se seštele le, če bi bil vsak grelec na $230\,\mathrm{V}$, torej vzporedno.« -/
theorem grelca_1500 : (∀ I I₁ I₂ : ℝ, 230 * I₁ = 1000 → 230 * I₂ = 500 → I = I₁ + I₂ → 230 * I = 1500) ∧
    ∀ I U₁ U₂ : ℝ, Zaporedno 230 I (upor 230 1000) (upor 230 500) U₁ U₂ → 230 * I < 1500 := by
  refine ⟨fun I I₁ I₂ h₁ h₂ h => by rw [h]; linarith, fun I U₁ U₂ h => ?_⟩
  linarith [(h.manj (by norm_num) (by norm_num) (by norm_num)).2.2.2.2.1]

example := grelca_1500.1 (1500 / 230) (1000 / 230) (500 / 230) (by norm_num) (by norm_num) (by norm_num)
example := grelca_1500.2 _ _ _ dva_razlicna

/-- Zaporedno je upor večji od upora šibkejšega grelca, moč manjša od 500 W.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#grelca-500
besedilo: »Zaporedno je skupni upor večji od njegovega, zato je skupna moč manjša od $500\,\mathrm{W}$.« -/
theorem grelca_500 (I U₁ U₂ : ℝ) (h : Zaporedno 230 I (upor 230 1000) (upor 230 500) U₁ U₂) :
    upor 230 500 < upor 230 1000 + upor 230 500 ∧ 230 * I < 500 :=
  ⟨(h.manj (by norm_num) (by norm_num) (by norm_num)).2.2.2.1, (h.manj (by norm_num) (by norm_num) (by norm_num)).2.2.2.2.2⟩

example := grelca_500 _ _ _ dva_razlicna

/-- 375 W bi dobil z razdelitvijo napetosti na pol; ta velja le pri enakih uporih; šibkejši grelec ima dvojni upor in dvojno napetost.
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#grelca-375
besedilo: »Napetost se razdeli na pol le pri enakih grelcih. Grelec $500\,\mathrm{W}$ ima dvakrat večji upor, zato dobi dvakrat večjo napetost.« -/
theorem grelca_375 : (115 ^ 2 / upor 230 1000 + 115 ^ 2 / upor 230 500 = 375) ∧
    (∀ U I R₁ R₂ U₁ U₂ : ℝ, 0 < I → Zaporedno U I R₁ R₂ U₁ U₂ → (U₁ = U₂ ↔ R₁ = R₂)) ∧ upor 230 500 = 2 * upor 230 1000 ∧
    ∀ I U₁ U₂ : ℝ, Zaporedno 230 I (upor 230 1000) (upor 230 500) U₁ U₂ → U₂ = 2 * U₁ := by
  have e : upor 230 500 = 2 * upor 230 1000 := by norm_num [upor]
  refine ⟨by norm_num [upor], fun U I R₁ R₂ U₁ U₂ hI h => ?_, e, fun I U₁ U₂ h => by rw [h.ohm₁, h.ohm₂, e]; ring⟩
  rw [h.ohm₁, h.ohm₂]; exact mul_left_inj' hI.ne'

example := grelca_375.2.1 _ _ _ _ _ _ (by norm_num) dva_razlicna
example := grelca_375.2.2.2 _ _ _ dva_razlicna

/-- Upora 52,9 in 105,8, skupaj 158,7; skupna moč 333 W (zaokroženo na cel vat).
trditev: FIZ-TEK-OS/elektricna-energija-in-moc-v-gospodinjstvu#grelca
besedilo: »Upora grelcev sta $\dfrac{230^2}{1000} = 52{,}9\,\Omega$ in $\dfrac{230^2}{500} = 105{,}8\,\Omega$, zaporedno $158{,}7\,\Omega$. $P = \dfrac{230^2}{158{,}7} \approx 333\,\mathrm{W}$.« -/
theorem grelca : (230 ^ 2 / 1000 : ℝ) = 52.9 ∧ (230 ^ 2 / 500 : ℝ) = 105.8 ∧ (52.9 + 105.8 : ℝ) = 158.7 ∧
    |(230 ^ 2 / 158.7 : ℝ) - 333| < 0.5 ∧
    ∀ I U₁ U₂ : ℝ, Zaporedno 230 I (upor 230 1000) (upor 230 500) U₁ U₂ → 230 * I = 230 ^ 2 / 158.7 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num [abs_lt], fun I U₁ U₂ h => ?_⟩
  rw [(h.tok (by norm_num [upor]) (by norm_num [upor])).2]; norm_num [upor]

example := grelca.2.2.2.2 _ _ _ dva_razlicna

end Evklid.Lekcije.FIZ_TEK_OS.ElektricnaEnergijaInMocVGospodinjstvu
