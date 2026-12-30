/-
vir: content/lessons/FIZ-SS-4/fotoefekt-in-foton.md
sha256: 3ca8a450a34296dcffc8c09d20703f18406ec4213def5aa88a72e2dd09a32dd5
Model: količine so realna števila v osnovnih enotah SI ali v eV in nm, kjer piše; konstante `h0`, `c0`, `eV`, `e0` so vrednosti iz lekcije. Foton ima energijo hν (privzeto), za
svetlobo velja c = λν. En elektron dobi energijo enega samega fotona (privzeto); energijska bilanca je W_f = A_i + K + izguba, K ≥ 0, izguba ≥ 0. `Kin W A` je množica kinetičnih
energij K, ki jih ta bilanca dovoli: fotoefekt je mogoč natanko tedaj, ko ni prazna, največja kinetična energija je njen največji element. Jakost je moč P, število fotonov v
sekundi je P/W_f, delež izbitih elektronov na foton je stalen (η). Zaokrožene vrednosti so dokazane z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: da ima svetloba res fotone in da elektroni izletijo takoj (poskusi), izmerjena izstopna dela, valovni opis in njegova napoved, zgradba fotocelice, nasičenje toka pri
večanju napetosti, energija vezi v DNK, segrevanje v pečici, barve svetlobe, zgodovina (Einstein, Millikan), risbe, simulacija.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_SS_4.FotoefektInFoton

/-! ## Osnove -/

/-- Planckova konstanta (J s). -/
noncomputable def h0 : ℝ := 6.63 * 10 ^ (-34 : ℤ)
/-- Hitrost svetlobe (m/s). -/
noncomputable def c0 : ℝ := 3.00 * 10 ^ 8
/-- Elektronvolt v joulih. -/
noncomputable def eV : ℝ := 1.60 * 10 ^ (-19 : ℤ)
/-- Osnovni naboj (A s). -/
noncomputable def e0 : ℝ := 1.60 * 10 ^ (-19 : ℤ)
/-- Nanometer v metrih. -/
noncomputable def nm : ℝ := 10 ^ (-9 : ℤ)
/-- Energija fotona z valovno dolžino l (v m) v joulih. -/
noncomputable def Wf (l : ℝ) : ℝ := h0 * c0 / l
/-- Možne kinetične energije elektrona, ki dobi en foton z energijo W, pri izstopnem delu A. -/
def Kin (W A : ℝ) : Set ℝ := {K | 0 ≤ K ∧ ∃ izguba : ℝ, 0 ≤ izguba ∧ W = A + K + izguba}

/-- pomozno -/
theorem v_kin (W A K : ℝ) : K ∈ Kin W A ↔ 0 ≤ K ∧ K ≤ W - A := by
  constructor
  · rintro ⟨h, i, hi, e⟩; exact ⟨h, by linarith⟩
  · rintro ⟨h, h'⟩; exact ⟨h, W - A - K, by linarith, by ring⟩

/-- Premajhna energija fotona: noben elektron ne izleti.
pomozno -/
theorem kin_prazna (W A : ℝ) (h : W < A) : Kin W A = ∅ := by
  ext K; rw [v_kin]
  constructor
  · rintro ⟨a, b⟩; exact absurd (a.trans b) (by linarith)
  · intro h; exact absurd h (Set.notMem_empty K)

/-- Največja kinetična energija.
pomozno -/
theorem kin_najvec (W A : ℝ) (h : A ≤ W) : IsGreatest (Kin W A) (W - A) :=
  ⟨(v_kin W A _).2 ⟨by linarith, le_rfl⟩, fun K hK => ((v_kin W A K).1 hK).2⟩

/-- pomozno -/
theorem hc_poz : 0 < h0 * c0 := by unfold h0 c0; positivity

/-- Daljša valovna dolžina pomeni manjšo energijo fotona.
pomozno -/
theorem pada (H l l' : ℝ) (hH : 0 < H) (hl : 0 < l) (h : l < l') : H / l' < H / l := by gcongr

/-! ## Uvod in razlaga -/

/-- Uvod: 800 W je 160-krat 5 W.
trditev: FIZ-SS-4/fotoefekt-in-foton#stosestdeset
besedilo: »Kako zmore $160$-krat šibkejši izvor« -/
theorem stosestdeset : (800 : ℝ) = 160 * 5 := by norm_num

/-- Razlaga: potrojena frekvenca da potrojeno energijo; iz W = hν, c = λν dobimo W = h·c/λ z ν = c/λ.
trditev: FIZ-SS-4/fotoefekt-in-foton#potrojitev
besedilo: »energija fotona se potroji. Za svetlobo velja še $c = \lambda\nu$, kjer je $c = 3{,}00\cdot10^{8}\,\mathrm{m/s}$. Ko v $W_f = h\nu$ vstavimo $\nu = \dfrac{c}{\lambda}$,« -/
theorem potrojitev (h c l nu : ℝ) (hl : 0 < l) (hc : c = l * nu) : h * (3 * nu) = 3 * (h * nu) ∧ nu = c / l ∧ h * nu = h * (c / l) := by
  have e : nu = c / l := by rw [hc]; field_simp
  exact ⟨by ring, e, by rw [← e]⟩

example := potrojitev 1 1 1 1 one_pos (by norm_num)

/-- Razlaga: iz W = hν in c = λν sledi W = hc/λ.
trditev: FIZ-SS-4/fotoefekt-in-foton#energija-valovna
besedilo: »$$W_f = \frac{hc}{\lambda}$$« -/
theorem energija_valovna (h c l nu W : ℝ) (hl : 0 < l) (hc : c = l * nu) (hW : W = h * nu) : W = h * c / l := by
  rw [hW, hc]; field_simp

example := energija_valovna 1 1 1 1 1 one_pos (by norm_num) (by norm_num)

/-- Razlaga: daljša valovna dolžina pomeni manjšo energijo.
trditev: FIZ-SS-4/fotoefekt-in-foton#daljsa-manjsa
besedilo: »Daljša valovna dolžina pomeni manjšo energijo fotona.« -/
theorem daljsa_manjsa (h c l l' : ℝ) (hh : 0 < h) (hc : 0 < c) (hl : 0 < l) (hl' : l < l') : h * c / l' < h * c / l :=
  pada _ _ _ (by positivity) hl hl'

example := daljsa_manjsa 1 1 1 2 one_pos one_pos one_pos (by norm_num)

/-- Razlaga: delo e₀U pri napetosti U = 1 V je 1,60·10⁻¹⁹ J.
trditev: FIZ-SS-4/fotoefekt-in-foton#elektronvolt
besedilo: »$$1\,\mathrm{eV} = 1{,}60\cdot10^{-19}\,\mathrm{J}$$« -/
theorem elektronvolt (U : ℝ) (hU : U = 1) : e0 * U = 1.60 * 10 ^ (-19 : ℤ) := by rw [hU, mul_one, e0]

example := elektronvolt 1 rfl

/-- Tabela: mikrovalovi z 12 cm (na eno veljavno mesto).
trditev: FIZ-SS-4/fotoefekt-in-foton#tabela-mikrovalovi
besedilo: »| mikrovalovi v pečici | $12\,\mathrm{cm}$ | $0{,}00001$ |« -/
theorem tabela_mikrovalovi : |Wf 0.12 / eV - 0.00001| < 0.000001 := by rw [abs_lt]; unfold Wf h0 c0 eV; norm_num

/-- Tabela: infrardeča svetloba 1000 nm (na desetinko).
trditev: FIZ-SS-4/fotoefekt-in-foton#tabela-infrardeca
besedilo: »| infrardeča svetloba | $1000\,\mathrm{nm}$ | $\approx 1{,}2$ |« -/
theorem tabela_infrardeca : |Wf (1000 * nm) / eV - 1.2| < 0.05 := by rw [abs_lt]; unfold Wf h0 c0 eV nm; norm_num

/-- Tabela: rdeča lučka 650 nm (na desetinko).
trditev: FIZ-SS-4/fotoefekt-in-foton#tabela-rdeca
besedilo: »| rdeča lučka na štedilniku | $650\,\mathrm{nm}$ | $\approx 1{,}9$ |« -/
theorem tabela_rdeca : |Wf (650 * nm) / eV - 1.9| < 0.05 := by rw [abs_lt]; unfold Wf h0 c0 eV nm; norm_num

/-- Tabela: modra lučka 450 nm (na desetinko).
trditev: FIZ-SS-4/fotoefekt-in-foton#tabela-modra
besedilo: »| modra lučka na kuhalniku vode | $450\,\mathrm{nm}$ | $\approx 2{,}8$ |« -/
theorem tabela_modra : |Wf (450 * nm) / eV - 2.8| < 0.05 := by rw [abs_lt]; unfold Wf h0 c0 eV nm; norm_num

/-- Tabela: UV-svetilka 254 nm (na desetinko).
trditev: FIZ-SS-4/fotoefekt-in-foton#tabela-uv
besedilo: »| UV-svetilka za razkuževanje | $254\,\mathrm{nm}$ | $\approx 4{,}9$ |« -/
theorem tabela_uv : |Wf (254 * nm) / eV - 4.9| < 0.05 := by rw [abs_lt]; unfold Wf h0 c0 eV nm; norm_num

/-- Razlaga: zeleni foton (530 nm) ima manj energije od modrega (450 nm).
trditev: FIZ-SS-4/fotoefekt-in-foton#zelena-manj
besedilo: »Odgovor: manj, ker ima daljšo valovno dolžino.« -/
theorem zelena_manj : 450 * nm < 530 * nm ∧ Wf (530 * nm) < Wf (450 * nm) := by
  have n : 0 < nm := by unfold nm; positivity
  have a : 450 * nm < 530 * nm := by linarith
  exact ⟨a, pada _ _ _ hc_poz (by linarith) a⟩

/-- Razlaga: med natrijem, cinkom in bakrom ima natrij najmanjše izstopno delo.
trditev: FIZ-SS-4/fotoefekt-in-foton#iz-natrija
besedilo: »iz natrija, ker ima najmanjše izstopno delo.« -/
theorem iz_natrija : IsLeast ({2.28, 4.3, 4.7} : Set ℝ) 2.28 := by
  refine ⟨by simp, ?_⟩
  rintro x (rfl | rfl | rfl) <;> norm_num

/-- Razlaga: pri W_f < A_i noben od n fotonov ne izbije elektrona, naj bo n kakršen koli; pri W_f > A_i je izstop mogoč, s kinetično energijo.
trditev: FIZ-SS-4/fotoefekt-in-foton#pogoj-izstopa
besedilo: »Če je $W_f < A_i$, elektron ne izleti, pa naj bo fotonov še toliko. Če je $W_f > A_i$, elektron izleti.« -/
theorem pogoj_izstopa (W A : ℝ) : (W < A → ∀ n : ℕ, (⋃ _ : Fin n, Kin W A) = ∅) ∧ (A < W → ∃ K ∈ Kin W A, 0 < K) := by
  refine ⟨fun h n => ?_, fun h => ⟨W - A, (kin_najvec W A h.le).1, by linarith⟩⟩
  rw [kin_prazna W A h]; simp

example := (pogoj_izstopa 1 2).1 (by norm_num) 1000
example := (pogoj_izstopa 2 1).2 (by norm_num)

/-- Razlaga: iz energijske bilance je hν − A_i največja kinetična energija izbitih elektronov.
trditev: FIZ-SS-4/fotoefekt-in-foton#einsteinova-enacba
besedilo: »$$W_k = h\nu - A_i$$« -/
theorem einsteinova_enacba (h nu A Wk : ℝ) (hA : A ≤ h * nu) : IsGreatest (Kin (h * nu) A) Wk ↔ Wk = h * nu - A := by
  constructor
  · intro g; exact g.unique (kin_najvec _ _ hA)
  · rintro rfl; exact kin_najvec _ _ hA

example := einsteinova_enacba 1 2 1 1 (by norm_num)

/-- Razlaga: W_k je največja vrednost; elektron z izgubo energije v kovini ima manj.
trditev: FIZ-SS-4/fotoefekt-in-foton#najvecja-energija
besedilo: »$W_k$ je *največja* kinetična energija izbitih elektronov; elektroni iz globljih plasti kovine del energije izgubijo že na poti do površine.« -/
theorem najvecja_energija (W A K izguba : ℝ) (hK : 0 ≤ K) (hi : 0 < izguba) (h : W = A + K + izguba) : IsGreatest (Kin W A) (W - A) ∧ K < W - A :=
  ⟨kin_najvec W A (by linarith), by linarith⟩

example := najvecja_energija 3 1 1 1 (by norm_num) one_pos (by norm_num)

/-- Razlaga: hν − A = 0 natanko pri ν = A/h; pod to frekvenco noben elektron ne izleti.
trditev: FIZ-SS-4/fotoefekt-in-foton#mejna-frekvenca
besedilo: »Frekvenco, pri kateri je $W_k = 0$, imenujemo **mejna frekvenca** $\nu_m = \dfrac{A_i}{h}$. Pod njo fotoefekta ni.« -/
theorem mejna_frekvenca (h nu A : ℝ) (hh : 0 < h) : (h * nu - A = 0 ↔ nu = A / h) ∧ (nu < A / h → Kin (h * nu) A = ∅) := by
  refine ⟨by rw [eq_div_iff hh.ne', sub_eq_zero, mul_comm], fun l => kin_prazna _ _ ?_⟩
  rwa [lt_div_iff₀ hh, mul_comm] at l

example := (mejna_frekvenca 1 1 2 one_pos).2 (by norm_num)

/-- Razlaga (premisli): na natriju rdeča svetloba elektronov ne izbije, modra jih, z največ 2,8 − 2,28 = 0,52 eV, približno 0,5 eV (na desetinko).
trditev: FIZ-SS-4/fotoefekt-in-foton#natrij
besedilo: »Rdeča elektronov ne izbije, ker je $1{,}9\,\mathrm{eV}$ manj od izstopnega dela $2{,}28\,\mathrm{eV}$. Modra jih izbije; največja kinetična energija je približno $2{,}8\,\mathrm{eV} - 2{,}28\,\mathrm{eV} \approx 0{,}5\,\mathrm{eV}$.« -/
theorem natrij : (1.9 : ℝ) < 2.28 ∧ Kin 1.9 2.28 = ∅ ∧ IsGreatest (Kin 2.8 2.28) (2.8 - 2.28) ∧ |(2.8 - 2.28 : ℝ) - 0.5| < 0.05 :=
  ⟨by norm_num, kin_prazna _ _ (by norm_num), kin_najvec _ _ (by norm_num), by rw [abs_lt]; norm_num⟩

/-- Razlaga: večje izstopno delo da manjši W_k. Pri večji moči P' je fotonov v sekundi (P/W) in izbitih elektronov (η na foton) več, energija fotona in največja kinetična energija
pa sta isti; pod mejo ne izleti nobeden.
trditev: FIZ-SS-4/fotoefekt-in-foton#jakost
besedilo: »$W_k$ se zmanjša, ker za izstop porabimo več energije. Kaj pa pomeni močnejša svetloba? Več fotonov v sekundi, vsak z enako energijo kot prej. Zato močnejša svetloba izbije **več** elektronov, ne pa hitrejših. Pod mejno frekvenco tudi najmočnejša svetloba ne izbije nobenega.« -/
theorem jakost (W A A' P P' eta : ℝ) (hW : 0 < W) (heta : 0 < eta) (hA : A < A') (hP : P < P') :
    W - A' < W - A ∧ P / W < P' / W ∧ eta * (P / W) < eta * (P' / W) ∧ (P / W) * W = P ∧ (P' / W) * W = P' ∧
    (A ≤ W → IsGreatest (Kin W A) (W - A)) ∧ (W < A → ∀ n : ℕ, (⋃ _ : Fin n, Kin W A) = ∅) := by
  have a : P / W < P' / W := by gcongr
  exact ⟨by linarith, a, by gcongr, by field_simp, by field_simp, kin_najvec W A, (pogoj_izstopa W A).1⟩

example := (jakost 2 1 2 1 2 1 (by norm_num) one_pos (by norm_num) (by norm_num)).2.2.2.2.2.1 (by norm_num)
example := (jakost 1 2 3 1 2 1 (by norm_num) one_pos (by norm_num) (by norm_num)).2.2.2.2.2.2 (by norm_num) 5

/-- Razlaga (premisli): foton UV-svetilke 4,9 eV (na desetinko), mikrovalovni pri 2,45 GHz 0,00001 eV (na eno veljavno mesto).
trditev: FIZ-SS-4/fotoefekt-in-foton#uganka
besedilo: »Foton UV-svetilke ima okoli $4{,}9\,\mathrm{eV}$, mikrovalovni le okoli $0{,}00001\,\mathrm{eV}$« -/
theorem uganka : |Wf (254 * nm) / eV - 4.9| < 0.05 ∧ |h0 * (2.45 * 10 ^ 9) / eV - 0.00001| < 0.000001 :=
  ⟨tabela_uv, by rw [abs_lt]; unfold h0 eV; norm_num⟩

/-- Razlaga: nasičeni tok I = e₀·η·(P/W) je sorazmeren z močjo svetlobe; pri dvojni moči je dvojen.
trditev: FIZ-SS-4/fotoefekt-in-foton#nasiceni-tok
besedilo: »Ta je sorazmeren s številom fotonov, torej z jakostjo svetlobe. Dvakrat močnejša svetloba da dvakrat večji nasičeni tok.« -/
theorem nasiceni_tok (I : ℝ → ℝ) (e eta W : ℝ) (hI : ∀ P, I P = e * (eta * (P / W))) (P n : ℝ) : I (n * P) = n * I P ∧ I (2 * P) = 2 * I P := by
  constructor <;> rw [hI, hI] <;> ring

example := nasiceni_tok (fun P => 1 * (1 * (P / 1))) 1 1 1 (fun _ => rfl) 1 2

/-- Razlaga: do anode pri nasprotni napetosti U pride le elektron s K > e₀U. Najmanjša napetost, pri kateri ne pride nobeden, je natanko tista, za katero je e₀U_z = W_k.
trditev: FIZ-SS-4/fotoefekt-in-foton#zaporna-napetost
besedilo: »$$e_0 U_z = W_k$$« -/
theorem zaporna_napetost (W A e Uz : ℝ) (he : 0 < e) (hA : A ≤ W) : IsLeast {U | ∀ K ∈ Kin W A, ¬ e * U < K} Uz ↔ e * Uz = W - A := by
  have g := kin_najvec W A hA
  have l : IsLeast {U | ∀ K ∈ Kin W A, ¬ e * U < K} ((W - A) / e) := by
    constructor
    · intro K hK
      have := g.2 hK
      rw [mul_div_cancel₀ _ he.ne']; linarith
    · intro U hU
      have := hU _ g.1
      rw [div_le_iff₀ he]; linarith
  constructor
  · intro h; rw [h.unique l]; field_simp
  · intro h
    have : Uz = (W - A) / e := by rw [← h]; field_simp
    rw [this]; exact l

example := zaporna_napetost 2 1 1 1 one_pos (by norm_num)

/-- Razlaga: U_z = (hν − A)/e₀ (v njej ni jakosti); pri W_k = 1,5 eV je U_z natanko 1,5 V.
trditev: FIZ-SS-4/fotoefekt-in-foton#zaporna-vrednost
besedilo: »Zaporna napetost je odvisna od frekvence svetlobe in od kovine katode, od jakosti pa ne. Če je $W_k = 1{,}5\,\mathrm{eV}$, je $U_z = 1{,}5\,\mathrm{V}$.« -/
theorem zaporna_vrednost (h nu A U : ℝ) : (e0 * U = h * nu - A ↔ U = (h * nu - A) / e0) ∧ (e0 * U = 1.5 * eV ↔ U = 1.5) := by
  have p : 0 < e0 := by unfold e0; positivity
  have e : eV = e0 := rfl
  refine ⟨by rw [eq_div_iff p.ne', mul_comm], ?_⟩
  rw [e, mul_comm]; exact mul_left_inj' p.ne'

/-! ## Primer 1: UV-svetilka -/

/-- Primer 1: obrazec iz W = hν in c = λν.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer1-obrazec
besedilo: »$W_f = \dfrac{hc}{\lambda}$« -/
theorem primer1_obrazec (h c l nu W : ℝ) (hl : 0 < l) (hc : c = l * nu) : W = h * nu ↔ W = h * c / l := by
  have : h * c / l = h * nu := by rw [hc]; field_simp
  rw [this]

example := primer1_obrazec 1 1 1 1 1 one_pos (by norm_num)

/-- Primer 1, korak 1: pretvorba v metre.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer1-metri
besedilo: »$254\,\mathrm{nm} = 2{,}54\cdot10^{-7}\,\mathrm{m}$.« -/
theorem primer1_metri : 254 * nm = 2.54 * 10 ^ (-7 : ℤ) := by unfold nm; norm_num

/-- Primer 1, korak 2: zmnožek hc (na tri mesta).
trditev: FIZ-SS-4/fotoefekt-in-foton#primer1-hc
besedilo: »Zmnožek $hc = 6{,}63\cdot10^{-34} \cdot 3{,}00\cdot10^{8} \approx 1{,}99\cdot10^{-25}$, v enotah $\mathrm{J\,m}$.« -/
theorem primer1_hc : h0 * c0 = 6.63 * 10 ^ (-34 : ℤ) * (3.00 * 10 ^ 8) ∧ |h0 * c0 - 1.99 * 10 ^ (-25 : ℤ)| < 0.005 * 10 ^ (-25 : ℤ) := by
  rw [abs_lt]; unfold h0 c0; norm_num

/-- Primer 1, korak 3: energija v J (na tri mesta), z zaokroženim in z natančnim zmnožkom.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer1-jouli
besedilo: »Delimo z valovno dolžino: $W_f = \dfrac{1{,}99\cdot10^{-25}\,\mathrm{J\,m}}{2{,}54\cdot10^{-7}\,\mathrm{m}} \approx 7{,}83\cdot10^{-19}\,\mathrm{J}$.« -/
theorem primer1_jouli : |1.99 * 10 ^ (-25 : ℤ) / (2.54 * 10 ^ (-7 : ℤ)) - 7.83 * 10 ^ (-19 : ℤ)| < (0.005 * 10 ^ (-19 : ℤ) : ℝ) ∧
    |Wf (254 * nm) - 7.83 * 10 ^ (-19 : ℤ)| < 0.005 * 10 ^ (-19 : ℤ) := by
  simp only [abs_lt]; unfold Wf h0 c0 nm; norm_num

/-- Primer 1, korak 4: energija v eV (na stotinko), iz zaokrožene in iz nezaokrožene energije.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer1-elektronvolti
besedilo: »V elektronvoltih, ker so ti priročnejši: $\dfrac{7{,}83\cdot10^{-19}\,\mathrm{J}}{1{,}60\cdot10^{-19}\,\mathrm{J/eV}} \approx 4{,}89\,\mathrm{eV}$.« -/
theorem primer1_elektronvolti : |7.83 * 10 ^ (-19 : ℤ) / eV - 4.89| < 0.005 ∧ |Wf (254 * nm) / eV - 4.89| < 0.005 := by
  simp only [abs_lt]; unfold Wf h0 c0 nm eV; norm_num

/-- Primer 1, odgovor.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer1-odgovor
besedilo: »en foton ima energijo $7{,}83\cdot10^{-19}\,\mathrm{J}$ oziroma $4{,}89\,\mathrm{eV}$.« -/
theorem primer1_odgovor : |Wf (254 * nm) - 7.83 * 10 ^ (-19 : ℤ)| < 0.005 * 10 ^ (-19 : ℤ) ∧ |Wf (254 * nm) / eV - 4.89| < 0.005 :=
  ⟨primer1_jouli.2, primer1_elektronvolti.2⟩

/-! ## Primer 2: mikrovalovka -/

/-- Primer 2: N fotonov z energijo hν ima skupaj energijo Pt natanko pri N = Pt/W_f.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer2-obrazca
besedilo: »$W_f = h\nu$, $\quad N = \dfrac{P\,t}{W_f}$« -/
theorem primer2_obrazca (h nu W P t N : ℝ) (hW : W = h * nu) (h0 : 0 < h * nu) : N * W = P * t ↔ N = P * t / W := by
  rw [eq_div_iff (by rw [hW]; exact h0.ne')]

example := primer2_obrazca 1 1 1 1 1 1 (by norm_num) (by norm_num)

/-- Primer 2, korak 1: predpona giga je 10⁹.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer2-frekvenca
besedilo: »$2{,}45\,\mathrm{GHz} = 2{,}45\cdot10^{9}\,\mathrm{Hz}$.« -/
theorem primer2_frekvenca (G : ℝ) (hG : G = 10 ^ 9) : 2.45 * G = 2.45 * 10 ^ 9 ∧ 2.45 * G = 2450000000 := by rw [hG]; norm_num

example := primer2_frekvenca _ rfl

/-- Primer 2, korak 2: energija fotona v J (na tri mesta).
trditev: FIZ-SS-4/fotoefekt-in-foton#primer2-jouli
besedilo: »Energija fotona: $W_f = 6{,}63\cdot10^{-34} \cdot 2{,}45\cdot10^{9} \approx 1{,}62\cdot10^{-24}$, torej $1{,}62\cdot10^{-24}\,\mathrm{J}$.« -/
theorem primer2_jouli : h0 * (2.45 * 10 ^ 9) = 6.63 * 10 ^ (-34 : ℤ) * (2.45 * 10 ^ 9) ∧
    |h0 * (2.45 * 10 ^ 9) - 1.62 * 10 ^ (-24 : ℤ)| < 0.005 * 10 ^ (-24 : ℤ) := by
  rw [abs_lt]; unfold h0; norm_num

/-- Primer 2, korak 3: z zaokroženo energijo 1,62·10⁻²⁴ J dobimo 1,01·10⁻⁵ eV (na tri mesta; brez vmesnega zaokroževanja je 1,015·10⁻⁵), torej okoli 0,00001 eV.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer2-elektronvolti
besedilo: »V elektronvoltih: $\dfrac{1{,}62\cdot10^{-24}}{1{,}60\cdot10^{-19}} \approx 1{,}01\cdot10^{-5}$, torej okoli $0{,}00001\,\mathrm{eV}$.« -/
theorem primer2_elektronvolti : |1.62 * 10 ^ (-24 : ℤ) / eV - 1.01 * 10 ^ (-5 : ℤ)| < 0.005 * 10 ^ (-5 : ℤ) ∧
    |h0 * (2.45 * 10 ^ 9) / eV - 1.015 * 10 ^ (-5 : ℤ)| < 0.0005 * 10 ^ (-5 : ℤ) ∧ |h0 * (2.45 * 10 ^ 9) / eV - 0.00001| < 0.000001 := by
  simp only [abs_lt]; unfold h0 eV; norm_num

/-- Primer 2, korak 4: energija 800 W · 1 s = 800 J; z zaokroženo energijo fotona je N = 4,94·10²⁶ (na tri mesta).
trditev: FIZ-SS-4/fotoefekt-in-foton#primer2-stevilo
besedilo: »V eni sekundi pečica izseva $800\,\mathrm{J}$ energije, zato je fotonov $N = \dfrac{800}{1{,}62\cdot10^{-24}} \approx 4{,}94\cdot10^{26}$.« -/
theorem primer2_stevilo : (800 * 1 : ℝ) = 800 ∧ |(800 : ℝ) / (1.62 * 10 ^ (-24 : ℤ)) - 4.94 * 10 ^ 26| < 0.005 * 10 ^ 26 := by
  rw [abs_lt]; norm_num

/-- Primer 2, korak 5: 4,5 eV je več kot 400 000-krat toliko kot energija fotona (zaokrožena in nezaokrožena); ker foton deluje sam, elektron ne izleti.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer2-premalo
besedilo: »$0{,}00001\,\mathrm{eV}$ je več kot $400\,000$-krat premalo.« -/
theorem primer2_premalo : (400000 * 0.00001 : ℝ) < 4.5 ∧ 400000 * (h0 * (2.45 * 10 ^ 9)) < 4.5 * eV ∧ Kin (h0 * (2.45 * 10 ^ 9)) (4.5 * eV) = ∅ := by
  refine ⟨by norm_num, by unfold h0 eV; norm_num, kin_prazna _ _ (by unfold h0 eV; norm_num)⟩

/-- Primer 2, odgovor: energija fotona (na tri mesta), število fotonov brez vmesnega zaokroževanja (na dve mesti); nobeden od njih ne izbije elektrona.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer2-odgovor
besedilo: »foton ima $1{,}62\cdot10^{-24}\,\mathrm{J}$, pečica jih izseva okoli $4{,}9\cdot10^{26}$ v sekundi, a nobeden ne izbije elektrona iz stene.« -/
theorem primer2_odgovor : |h0 * (2.45 * 10 ^ 9) - 1.62 * 10 ^ (-24 : ℤ)| < 0.005 * 10 ^ (-24 : ℤ) ∧
    |800 / (h0 * (2.45 * 10 ^ 9)) - 4.9 * 10 ^ 26| < 0.05 * 10 ^ 26 ∧ ∀ n : ℕ, (⋃ _ : Fin n, Kin (h0 * (2.45 * 10 ^ 9)) (4.5 * eV)) = ∅ := by
  refine ⟨primer2_jouli.2, by rw [abs_lt]; unfold h0; norm_num, fun n => ?_⟩
  rw [primer2_premalo.2.2]; simp

/-! ## Primer 3: cinkov pladenj -/

/-- Primer 3: hc/λ = A natanko pri λ = hc/A; pri krajši valovni dolžini je največja kinetična energija W_f − A.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer3-obrazec
besedilo: »Na meji je $W_f = A_i$, zato $\lambda_m = \dfrac{hc}{A_i}$; nad mejo $W_k = W_f - A_i$« -/
theorem primer3_obrazec (H l A : ℝ) (hl : 0 < l) (hA : 0 < A) : (H / l = A ↔ l = H / A) ∧
    (l < H / A → IsGreatest (Kin (H / l) A) (H / l - A)) := by
  refine ⟨by rw [div_eq_iff hl.ne', eq_div_iff hA.ne', mul_comm A l]; exact eq_comm, fun h => kin_najvec _ _ ?_⟩
  rw [lt_div_iff₀ hA] at h
  rw [le_div_iff₀ hl, mul_comm]; exact h.le

example := (primer3_obrazec 2 1 1 one_pos one_pos).2 (by norm_num)

/-- Primer 3, korak 1: izstopno delo v joulih, natanko.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer3-jouli
besedilo: »Izstopno delo v joulih: $A_i = 4{,}3 \cdot 1{,}60\cdot10^{-19} = 6{,}88\cdot10^{-19}$, torej $6{,}88\cdot10^{-19}\,\mathrm{J}$.« -/
theorem primer3_jouli : 4.3 * eV = 4.3 * (1.60 * 10 ^ (-19 : ℤ)) ∧ 4.3 * eV = 6.88 * 10 ^ (-19 : ℤ) := by unfold eV; norm_num

/-- Primer 3, korak 2: mejna valovna dolžina 289 nm (na celo), z zaokroženim in z natančnim hc.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer3-meja
besedilo: »Mejna valovna dolžina: $\lambda_m = \dfrac{1{,}99\cdot10^{-25}}{6{,}88\cdot10^{-19}} \approx 2{,}89\cdot10^{-7}$, torej $289\,\mathrm{nm}$.« -/
theorem primer3_meja : |1.99 * 10 ^ (-25 : ℤ) / (6.88 * 10 ^ (-19 : ℤ)) - 2.89 * 10 ^ (-7 : ℤ)| < (0.005 * 10 ^ (-7 : ℤ) : ℝ) ∧
    2.89 * 10 ^ (-7 : ℤ) = 289 * nm ∧ |h0 * c0 / (4.3 * eV) - 289 * nm| < 0.5 * nm := by
  simp only [abs_lt]; unfold h0 c0 eV nm; norm_num

/-- Primer 3, korak 3: vsaka valovna dolžina med 400 in 700 nm je daljša od mejne, zato na cinku ne izbije elektrona; valovna dolžina pod mejno (tudi pod 289 nm) ga lahko.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer3-vidna
besedilo: »Vsa vidna svetloba ($400$ do $700\,\mathrm{nm}$) ima daljšo valovno dolžino, zato na cinku fotoefekta ne povzroči. Potrebna je UV-svetloba.« -/
theorem primer3_vidna (l : ℝ) : (400 * nm ≤ l → l ≤ 700 * nm → 289 * nm < l ∧ Kin (Wf l) (4.3 * eV) = ∅) ∧
    (0 < l → (Kin (Wf l) (4.3 * eV)).Nonempty → l < 400 * nm) := by
  have n : 0 < nm := by unfold nm; positivity
  have k : ∀ l, 400 * nm ≤ l → Wf l < 4.3 * eV := fun l h => by
    have a : Wf l ≤ Wf (400 * nm) := by
      have := hc_poz; unfold Wf; gcongr
    have b : Wf (400 * nm) < 4.3 * eV := by unfold Wf h0 c0 nm eV; norm_num
    exact a.trans_lt b
  refine ⟨fun h _ => ⟨by linarith, kin_prazna _ _ (k l h)⟩, fun _ hn => ?_⟩
  by_contra h
  rw [kin_prazna _ _ (k l (not_lt.1 h))] at hn
  exact Set.not_nonempty_empty hn

example := (primer3_vidna (500 * nm)).1 (by unfold nm; norm_num) (by unfold nm; norm_num)
example := (primer3_vidna (250 * nm)).2 (by unfold nm; norm_num) ⟨0, (v_kin _ _ _).2 ⟨le_rfl, by unfold Wf h0 c0 eV nm; norm_num⟩⟩

/-- Primer 3, korak 4: 254 nm je pod mejo, zato svetilka elektrone izbija.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer3-svetilka
besedilo: »svetilka ima $254\,\mathrm{nm}$, kar je manj od $289\,\mathrm{nm}$, torej elektrone izbija.« -/
theorem primer3_svetilka : (254 : ℝ) < 289 ∧ 254 * nm < h0 * c0 / (4.3 * eV) ∧ ∃ K ∈ Kin (Wf (254 * nm)) (4.3 * eV), 0 < K :=
  ⟨by norm_num, by unfold h0 c0 eV nm; norm_num, (pogoj_izstopa _ _).2 (by unfold Wf h0 c0 eV nm; norm_num)⟩

/-- Primer 3 (premisli): 4,89 − 4,3 = 0,59 natanko; v joulih 9,4·10⁻²⁰ (na dve mesti); mejna valovna dolžina 289 nm (na celo). Z nezaokroženo energijo fotona je W_k prav tako
0,59 eV na stotinko.
trditev: FIZ-SS-4/fotoefekt-in-foton#primer3-kineticna
besedilo: »$W_k = 4{,}89\,\mathrm{eV} - 4{,}3\,\mathrm{eV} = 0{,}59\,\mathrm{eV}$, kar je $0{,}59 \cdot 1{,}60\cdot10^{-19}\,\mathrm{J} \approx 9{,}4\cdot10^{-20}\,\mathrm{J}$. Odgovor: mejna valovna dolžina je $289\,\mathrm{nm}$, izbiti elektroni imajo največ $0{,}59\,\mathrm{eV}$ kinetične energije.« -/
theorem primer3_kineticna : (4.89 - 4.3 : ℝ) = 0.59 ∧ IsGreatest (Kin 4.89 4.3) 0.59 ∧ |0.59 * eV - 9.4 * 10 ^ (-20 : ℤ)| < 0.05 * 10 ^ (-20 : ℤ) ∧
    |h0 * c0 / (4.3 * eV) - 289 * nm| < 0.5 * nm ∧ |Wf (254 * nm) / eV - 4.3 - 0.59| < 0.005 := by
  refine ⟨by norm_num, ?_, by rw [abs_lt]; unfold eV; norm_num, primer3_meja.2.2, by rw [abs_lt]; unfold Wf h0 c0 eV nm; norm_num⟩
  have := kin_najvec 4.89 4.3 (by norm_num)
  rwa [show (4.89 - 4.3 : ℝ) = 0.59 by norm_num] at this

/-! ## Pogoste napake -/

/-- Pogosta napaka: večja moč pomeni več fotonov z isto energijo W in več izbitih elektronov, največja kinetična energija je ista.
trditev: FIZ-SS-4/fotoefekt-in-foton#napaka-jakost
besedilo: »Večja jakost pomeni le več fotonov, vsak ima enako energijo. Več fotonov izbije več elektronov, $W_k$ pa ostane enaka.« -/
theorem napaka_jakost (W A P P' eta : ℝ) (hW : 0 < W) (hA : A ≤ W) (heta : 0 < eta) (hP : P < P') :
    P / W < P' / W ∧ (P' / W) * W = P' ∧ eta * (P / W) < eta * (P' / W) ∧ IsGreatest (Kin W A) (W - A) := by
  have a : P / W < P' / W := by gcongr
  exact ⟨a, by field_simp, by gcongr, kin_najvec W A hA⟩

example := napaka_jakost 2 1 1 2 1 (by norm_num) (by norm_num) one_pos (by norm_num)

/-- Pogosta napaka: pri hν < A ne izbije elektrona noben od n fotonov, ne glede na moč P in čas t (n je poljubno število fotonov, ki prispe).
trditev: FIZ-SS-4/fotoefekt-in-foton#napaka-cas
besedilo: »Elektron dobi energijo samo od enega fotona. Če je $h\nu < A_i$, ne pomaga ne čas ne jakost.« -/
theorem napaka_cas (h nu A : ℝ) (l : h * nu < A) (P t : ℝ) : (⋃ _ : Fin ⌊P * t / (h * nu)⌋₊, Kin (h * nu) A) = ∅ ∧
    ∀ n : ℕ, (⋃ _ : Fin n, Kin (h * nu) A) = ∅ := ⟨(pogoj_izstopa _ A).1 l _, (pogoj_izstopa _ A).1 l⟩

example := napaka_cas 1 1 2 (by norm_num) 1000 3600

/-- Pogosta napaka: hc/λ pada z λ; rdeča (650 nm) ima manj energije kot modra (450 nm), mikrovalovi (12 cm) več kot stotisočkrat manj od rdeče.
trditev: FIZ-SS-4/fotoefekt-in-foton#napaka-valovna
besedilo: »$W_f = \dfrac{hc}{\lambda}$, zato ima rdeča svetloba šibkejše fotone kot modra, mikrovalovi pa še veliko šibkejše.« -/
theorem napaka_valovna : (∀ l l' : ℝ, 0 < l → l < l' → Wf l' < Wf l) ∧ Wf (650 * nm) < Wf (450 * nm) ∧ 100000 * Wf 0.12 < Wf (650 * nm) := by
  refine ⟨fun l l' h h' => pada _ _ _ hc_poz h h', ?_, ?_⟩ <;> unfold Wf h0 c0 nm <;> norm_num

example := napaka_valovna.1 1 2 one_pos (by norm_num)

/-- Pogosta napaka: hν + A je pri A > 0 preveč (tega ne doseže noben elektron); pravilno je hν − A, ker se energija A porabi.
trditev: FIZ-SS-4/fotoefekt-in-foton#napaka-predznak
besedilo: »Kdor zapiše $W_k = h\nu + A_i$, pozabi, da elektron izstopno delo *porabi*.« -/
theorem napaka_predznak (h nu A : ℝ) (hA : 0 < A) (l : A ≤ h * nu) : h * nu + A ∉ Kin (h * nu) A ∧ IsGreatest (Kin (h * nu) A) (h * nu - A) := by
  refine ⟨fun hK => ?_, kin_najvec _ _ l⟩
  have := ((v_kin _ _ _).1 hK).2; linarith

example := napaka_predznak 1 2 1 one_pos (by norm_num)

/-- Pogosta napaka: hν − A je največja vrednost, vsaka manjša nenegativna energija je tudi mogoča.
trditev: FIZ-SS-4/fotoefekt-in-foton#napaka-vsi
besedilo: »**»Vsi elektroni imajo energijo $h\nu - A_i$.«** To je *največja* kinetična energija. Mnogi elektroni izletijo počasneje.« -/
theorem napaka_vsi (h nu A : ℝ) (l : A < h * nu) : IsGreatest (Kin (h * nu) A) (h * nu - A) ∧ ∀ K, 0 ≤ K → K < h * nu - A → K ∈ Kin (h * nu) A :=
  ⟨kin_najvec _ _ l.le, fun _ a b => (v_kin _ _ _).2 ⟨a, b.le⟩⟩

example := (napaka_vsi 1 2 1 (by norm_num)).2 0 le_rfl (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: hν = hc/λ (iz c = λν).
trditev: FIZ-SS-4/fotoefekt-in-foton#povzetek-foton
besedilo: »$W_f = h\nu = \dfrac{hc}{\lambda}$« -/
theorem povzetek_foton (h c l nu W : ℝ) (hl : 0 < l) (hc : c = l * nu) (hW : W = h * nu) : W = h * nu ∧ h * nu = h * c / l :=
  ⟨hW, by rw [hc]; field_simp⟩

example := povzetek_foton 1 1 1 1 1 one_pos (by norm_num) (by norm_num)

/-- Povzetek: na krajiščih vidnega območja 700 in 400 nm je energija fotona 1,8 in 3,1 eV (na desetinko), vmes je med njima.
trditev: FIZ-SS-4/fotoefekt-in-foton#povzetek-vidni
besedilo: »$1\,\mathrm{eV} = 1{,}60\cdot10^{-19}\,\mathrm{J}$; vidni fotoni imajo od približno $1{,}8$ do $3{,}1\,\mathrm{eV}$.« -/
theorem povzetek_vidni : e0 * 1 = 1.60 * 10 ^ (-19 : ℤ) ∧ |Wf (700 * nm) / eV - 1.8| < 0.05 ∧ |Wf (400 * nm) / eV - 3.1| < 0.05 ∧
    ∀ l, 400 * nm ≤ l → l ≤ 700 * nm → Wf (700 * nm) ≤ Wf l ∧ Wf l ≤ Wf (400 * nm) := by
  have n : 0 < nm := by unfold nm; positivity
  have := hc_poz
  refine ⟨elektronvolt 1 rfl, by rw [abs_lt]; unfold Wf h0 c0 eV nm; norm_num, by rw [abs_lt]; unfold Wf h0 c0 eV nm; norm_num, fun l a b => ?_⟩
  have hl : 0 < l := by linarith
  unfold Wf; constructor <;> gcongr

example := povzetek_vidni.2.2.2 (500 * nm) (by unfold nm; norm_num) (by unfold nm; norm_num)

/-- Povzetek: W_k = hν − A je največja kinetična energija.
trditev: FIZ-SS-4/fotoefekt-in-foton#povzetek-najvecja
besedilo: »$W_k = h\nu - A_i$ je največja kinetična energija.« -/
theorem povzetek_najvecja (h nu A : ℝ) (l : A ≤ h * nu) : IsGreatest (Kin (h * nu) A) (h * nu - A) := kin_najvec _ _ l

example := povzetek_najvecja 1 2 1 (by norm_num)

/-- Povzetek: mejna frekvenca A/h, mejna valovna dolžina hc/A; pri nižji frekvenci oziroma daljši valovni dolžini fotoefekta ni.
trditev: FIZ-SS-4/fotoefekt-in-foton#povzetek-meja
besedilo: »Mejna frekvenca $\nu_m = A_i/h$, mejna valovna dolžina $\lambda_m = hc/A_i$; pod mejo ni fotoefekta.« -/
theorem povzetek_meja (h c A nu l : ℝ) (hh : 0 < h) (hA : 0 < A) (hl : 0 < l) (hc : c = l * nu) :
    (h * nu = A ↔ nu = A / h) ∧ (h * nu = A ↔ l = h * c / A) ∧ (nu < A / h → Kin (h * nu) A = ∅) ∧ (h * c / A < l → Kin (h * nu) A = ∅) := by
  have e : h * nu = h * c / l := by rw [hc]; field_simp
  refine ⟨by rw [eq_div_iff hh.ne', mul_comm], ?_, (mejna_frekvenca h nu A hh).2, fun g => kin_prazna _ _ ?_⟩
  · rw [e, div_eq_iff hl.ne', eq_div_iff hA.ne', mul_comm A l]; exact eq_comm
  · rw [e, div_lt_iff₀ hl]; rw [div_lt_iff₀ hA] at g; linarith

example := (povzetek_meja 1 1 2 1 1 one_pos (by norm_num) one_pos (by norm_num)).2.2.1 (by norm_num)
example := (povzetek_meja 1 1 2 1 1 one_pos (by norm_num) one_pos (by norm_num)).2.2.2 (by norm_num)

/-- Povzetek: število izbitih elektronov η P/W raste z močjo P, največja kinetična energija pa le s frekvenco.
trditev: FIZ-SS-4/fotoefekt-in-foton#povzetek-jakost
besedilo: »Jakost svetlobe določa število izbitih elektronov, frekvenca pa njihovo energijo.« -/
theorem povzetek_jakost (h nu nu' A P P' eta : ℝ) (hh : 0 < h) (hnu : 0 < nu) (heta : 0 < eta) (hP : P < P') (hnu' : nu < nu') (l : A ≤ h * nu) :
    eta * (P / (h * nu)) < eta * (P' / (h * nu)) ∧ IsGreatest (Kin (h * nu) A) (h * nu - A) ∧ h * nu - A < h * nu' - A := by
  have a : h * nu < h * nu' := by gcongr
  exact ⟨by gcongr, kin_najvec _ _ l, by linarith⟩

example := povzetek_jakost 1 2 3 1 1 2 1 one_pos (by norm_num) one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: nasičeni tok je sorazmeren z močjo P; zaporna napetost je (W − A)/e in moči ne vsebuje: ista je pri vsaki moči.
trditev: FIZ-SS-4/fotoefekt-in-foton#povzetek-fotocelica
besedilo: »nasičeni tok je sorazmeren z jakostjo, zaporna napetost $e_0 U_z = W_k$ pa od nje ni odvisna.« -/
theorem povzetek_fotocelica (I : ℝ → ℝ) (e eta W A Uz : ℝ) (he : 0 < e) (hA : A ≤ W) (hI : ∀ P, I P = e * (eta * (P / W))) :
    (∀ P n, I (n * P) = n * I P) ∧ (IsLeast {U | ∀ K ∈ Kin W A, ¬ e * U < K} Uz ↔ e * Uz = W - A) :=
  ⟨fun P n => (nasiceni_tok I e eta W hI P n).1, zaporna_napetost W A e Uz he hA⟩

example := povzetek_fotocelica (fun P => 1 * (1 * (P / 2))) 1 1 2 1 1 one_pos (by norm_num) (fun _ => rfl)

/-! ## Bolj natančno -/

/-- Bolj natančno: zaporna napetost 0,59 V ustreza natanko W_k = 0,59 eV.
trditev: FIZ-SS-4/fotoefekt-in-foton#zaporna-cink
besedilo: »Takrat velja $e_0 U_z = W_k$, kjer je $e_0 = 1{,}60\cdot10^{-19}\,\mathrm{As}$ osnovni naboj. Zaporna napetost $0{,}59\,\mathrm{V}$ torej pomeni $W_k = 0{,}59\,\mathrm{eV}$.« -/
theorem zaporna_cink (Wk : ℝ) (h : e0 * 0.59 = Wk) : Wk = 0.59 * eV := by rw [← h]; unfold e0 eV; ring

example := zaporna_cink _ rfl

/-- Bolj natančno: W_k(ν) = hν − A je premica z naklonom h, ki ni odvisen od A, in seka os ν natanko pri ν = A/h.
trditev: FIZ-SS-4/fotoefekt-in-foton#graf-premica
besedilo: »Graf $W_k(\nu)$ je premica. Njen naklon je $h$ za vse kovine enak, presečišče z osjo $\nu$ pa je mejna frekvenca $\nu_m$ posamezne kovine.« -/
theorem graf_premica (h : ℝ) (hh : 0 < h) (A : ℝ) : (∀ x y : ℝ, x ≠ y → ((h * y - A) - (h * x - A)) / (y - x) = h) ∧ ∀ nu : ℝ, h * nu - A = 0 ↔ nu = A / h := by
  refine ⟨fun x y n => ?_, fun nu => (mejna_frekvenca h nu A hh).1⟩
  rw [div_eq_iff (sub_ne_zero.2 n.symm)]; ring

example := (graf_premica 1 one_pos 1).1 0 1 (by norm_num)

/-- Bolj natančno: hc je 1240 eV nm (na desetice); napaka obrazca 1240/λ je pri vsaki valovni dolžini manjša od 0,3 %.
trditev: FIZ-SS-4/fotoefekt-in-foton#hitri-racun
besedilo: »Za hitro računanje v eV si zapomni $hc \approx 1240\,\mathrm{eV\,nm}$. Tako je $W_f \approx \dfrac{1240\,\mathrm{eV\,nm}}{\lambda}$, če je $\lambda$ v nanometrih.« -/
theorem hitri_racun : |h0 * c0 / (eV * nm) - 1240| < 5 ∧ ∀ x : ℝ, 0 < x → |Wf (x * nm) / eV - 1240 / x| < 0.003 * (1240 / x) := by
  have a : h0 * c0 / (eV * nm) = 1243.125 := by unfold h0 c0 eV nm; norm_num
  refine ⟨by rw [a, abs_lt]; norm_num, fun x hx => ?_⟩
  have n : 0 < nm := by unfold nm; positivity
  have e : 0 < eV := by unfold eV; positivity
  have b : Wf (x * nm) / eV = h0 * c0 / (eV * nm) * (1 / x) := by unfold Wf; field_simp
  have p : 0 < 1 / x := by positivity
  rw [b, a, show 1240 / x = 1240 * (1 / x) by ring]
  generalize 1 / x = y at *
  rw [abs_lt]; constructor <;> linarith

example := hitri_racun.2 254 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: daljša valovna dolžina pomeni manjšo energijo.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-obratno
besedilo: »$W_f = \dfrac{hc}{\lambda}$, daljša valovna dolžina pomeni manjšo energijo.« -/
theorem kviz_obratno (h c l l' : ℝ) (hh : 0 < h) (hc : 0 < c) (hl : 0 < l) (hl' : l < l') : h * c / l' < h * c / l := daljsa_manjsa h c l l' hh hc hl hl'

example := kviz_obratno 1 1 1 2 one_pos one_pos one_pos (by norm_num)

/-- Kviz 1: krajša valovna dolžina pomeni pri istem c večjo frekvenco in večjo energijo hν.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-modra
besedilo: »Modra svetloba ima krajšo valovno dolžino in večjo frekvenco kot rdeča, zato je $W_f = h\nu$ večja.« -/
theorem kviz_modra (h c l l' nu nu' : ℝ) (hh : 0 < h) (hc : 0 < c) (hl : 0 < l) (hl' : l < l') (h1 : c = l * nu) (h2 : c = l' * nu') :
    nu' < nu ∧ h * nu' < h * nu := by
  have a : nu = c / l := by rw [h1]; field_simp
  have hl2 : 0 < l' := hl.trans hl'
  have b : nu' = c / l' := by rw [h2]; field_simp
  have : nu' < nu := by rw [a, b]; gcongr
  exact ⟨this, by gcongr⟩

example := kviz_modra 1 1 1 2 1 (1 / 2) one_pos one_pos one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 2: 0,36 (na stotinko) dobiš iz 450/1240, pravilno je 2,76 (na stotinko; tu iz zaokroženega hc kot v razlagi).
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-obrnjen-ulomek
besedilo: »To dobiš, če ulomek obrneš in računaš $\dfrac{\lambda}{hc}$. Valovna dolžina je v imenovalcu.« -/
theorem kviz_obrnjen_ulomek : |(450 / 1240 : ℝ) - 0.36| < 0.005 ∧ |Wf (450 * nm) / eV - 2.76| < 0.005 := by
  simp only [abs_lt]; unfold Wf h0 c0 eV nm; norm_num

/-- Kviz 2: 4,42·10⁻¹⁹ J (na tri mesta) je po deljenju z 1,60·10⁻¹⁹ J/eV 2,76 eV (na stotinko).
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-jouli
besedilo: »To je energija v joulih, ne v eV. Deli še z $1{,}60\cdot10^{-19}\,\mathrm{J/eV}$.« -/
theorem kviz_jouli : |Wf (450 * nm) - 4.42 * 10 ^ (-19 : ℤ)| < 0.005 * 10 ^ (-19 : ℤ) ∧ |4.42 * 10 ^ (-19 : ℤ) / eV - 2.76| < 0.005 := by
  simp only [abs_lt]; unfold Wf h0 c0 eV nm; norm_num

/-- Kviz 2: energija modrega fotona na tri mesta.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-modra-lucka
besedilo: »$W_f = \dfrac{hc}{\lambda} = \dfrac{1{,}99\cdot10^{-25}\,\mathrm{J\,m}}{4{,}50\cdot10^{-7}\,\mathrm{m}} \approx 4{,}42\cdot10^{-19}\,\mathrm{J} \approx 2{,}76\,\mathrm{eV}$.« -/
theorem kviz_modra_lucka : 450 * nm = 4.50 * 10 ^ (-7 : ℤ) ∧ |1.99 * 10 ^ (-25 : ℤ) / (4.50 * 10 ^ (-7 : ℤ)) - 4.42 * 10 ^ (-19 : ℤ)| < (0.005 * 10 ^ (-19 : ℤ) : ℝ) ∧
    |1.99 * 10 ^ (-25 : ℤ) / (4.50 * 10 ^ (-7 : ℤ)) / eV - 2.76| < 0.005 := by
  simp only [abs_lt]; unfold eV nm; norm_num

/-- Kviz 3: korak 1, energija fotona z 254 nm (na stotinko).
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-korak1
besedilo: »Korak 1 je pravilen: to je energija fotona z $254\,\mathrm{nm}$ iz primera 1.« -/
theorem kviz_korak1 : |Wf (254 * nm) / eV - 4.89| < 0.005 := primer1_elektronvolti.2

/-- Kviz 3: dvojna moč da dvakrat več fotonov in izbitih elektronov z isto energijo 4,89 eV; na natriju je W_k = 2,61 eV, ne 7,50 eV.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-dvakrat
besedilo: »Dvakrat močnejša svetloba ima dvakrat več fotonov, vsak še vedno $4{,}89\,\mathrm{eV}$. Pravilno je $W_k = 4{,}89\,\mathrm{eV} - 2{,}28\,\mathrm{eV} = 2{,}61\,\mathrm{eV}$; izbitih elektronov je le dvakrat več.« -/
theorem kviz_dvakrat (P eta : ℝ) : 2 * P / 4.89 = 2 * (P / 4.89) ∧ eta * (2 * P / 4.89) = 2 * (eta * (P / 4.89)) ∧ (4.89 - 2.28 : ℝ) = 2.61 ∧
    IsGreatest (Kin 4.89 2.28) 2.61 ∧ (9.78 - 2.28 : ℝ) ≠ 2.61 := by
  have := kin_najvec 4.89 2.28 (by norm_num)
  rw [show (4.89 - 2.28 : ℝ) = 2.61 by norm_num] at this
  have a : 2 * P / 4.89 = 2 * (P / 4.89) := mul_div_assoc _ _ _
  exact ⟨a, by rw [a]; exact mul_left_comm _ _ _, by norm_num, this, by norm_num⟩

/-- Kviz 4: večje izstopno delo pusti manj energije.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-baker
besedilo: »Večje izstopno delo pomeni, da elektron za izstop porabi več energije, zato mu je ostane manj.« -/
theorem kviz_baker (W A A' : ℝ) (h : A < A') : W - A' < W - A := by linarith

example := kviz_baker 1 0 1 one_pos

/-- Kviz 4: pri isti energiji fotona je W_k = W_f − A različen za različni kovini.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-kovina
besedilo: »Energija fotona je res enaka, a $W_k = W_f - A_i$ je odvisna tudi od kovine.« -/
theorem kviz_kovina (W A A' : ℝ) (h : A ≤ W) (h' : A' ≤ W) (n : A ≠ A') :
    IsGreatest (Kin W A) (W - A) ∧ IsGreatest (Kin W A') (W - A') ∧ W - A ≠ W - A' :=
  ⟨kin_najvec W A h, kin_najvec W A' h', fun e => n (by linarith)⟩

example := kviz_kovina 4.89 4.3 4.7 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4: 4,89 eV je več od 4,3 in 4,7 eV, zato v obeh primerih elektroni izletijo.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-izbija
besedilo: »Izbija, kadar je $W_f > A_i$; tu je $4{,}89\,\mathrm{eV}$ več od obeh izstopnih del.« -/
theorem kviz_izbija : (4.3 : ℝ) < 4.89 ∧ (4.7 : ℝ) < 4.89 ∧ (∃ K ∈ Kin 4.89 4.3, 0 < K) ∧ ∃ K ∈ Kin 4.89 4.7, 0 < K :=
  ⟨by norm_num, by norm_num, (pogoj_izstopa _ _).2 (by norm_num), (pogoj_izstopa _ _).2 (by norm_num)⟩

/-- Kviz 4: cink 0,59 eV, baker 0,19 eV.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-cink-baker
besedilo: »Cink: $4{,}89 - 4{,}3 = 0{,}59\,\mathrm{eV}$; baker: $4{,}89 - 4{,}7 = 0{,}19\,\mathrm{eV}$. Manjše izstopno delo pusti več energije.« -/
theorem kviz_cink_baker : (4.89 - 4.3 : ℝ) = 0.59 ∧ (4.89 - 4.7 : ℝ) = 0.19 ∧ (0.19 : ℝ) < 0.59 ∧ ∀ W A A' : ℝ, A < A' → W - A' < W - A :=
  ⟨by norm_num, by norm_num, by norm_num, kviz_baker⟩

example := kviz_cink_baker.2.2.2 1 0 1 one_pos

/-- Kviz 5: foton z 940 nm ima 1,3 eV (na desetinko), premalo za 2,0 eV; več fotonov ne pomaga.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-daljinec-jakost
besedilo: »Jakost doda le fotone. Vsak foton ima samo okoli $1{,}3\,\mathrm{eV}$, kar je premalo.« -/
theorem kviz_daljinec_jakost : |Wf (940 * nm) / eV - 1.3| < 0.05 ∧ Wf (940 * nm) < 2.0 * eV ∧ ∀ n : ℕ, (⋃ _ : Fin n, Kin (Wf (940 * nm)) (2.0 * eV)) = ∅ := by
  have a : Wf (940 * nm) < 2.0 * eV := by unfold Wf h0 c0 eV nm; norm_num
  exact ⟨by rw [abs_lt]; unfold Wf h0 c0 eV nm; norm_num, a, (pogoj_izstopa _ _).1 a⟩

/-- Kviz 5: izstop je mogoč natanko tedaj, ko ima en foton vsaj 2,0 eV.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-daljinec-prag
besedilo: »Za izbitje elektrona mora en foton imeti vsaj $2{,}0\,\mathrm{eV}$.« -/
theorem kviz_daljinec_prag (W : ℝ) : (Kin W 2.0).Nonempty ↔ 2.0 ≤ W := by
  constructor
  · rintro ⟨K, hK⟩
    have := (v_kin _ _ _).1 hK; linarith [this.1, this.2]
  · intro h; exact ⟨_, (kin_najvec W 2.0 h).1⟩

/-- Kviz 5: s hc = 1240 eV nm: 1,3 eV (na desetinko) je manj od 2,0 eV; fotoefekta ni pri nobenem številu fotonov.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-daljinec
besedilo: »$W_f \approx \dfrac{1240\,\mathrm{eV\,nm}}{940\,\mathrm{nm}} \approx 1{,}3\,\mathrm{eV} < 2{,}0\,\mathrm{eV}$. Fotoefekta ni pri nobeni jakosti.« -/
theorem kviz_daljinec : |(1240 / 940 : ℝ) - 1.3| < 0.05 ∧ (1240 / 940 : ℝ) < 2.0 ∧ ∀ n : ℕ, (⋃ _ : Fin n, Kin (1240 / 940) 2.0) = ∅ :=
  ⟨by rw [abs_lt]; norm_num, by norm_num, (pogoj_izstopa _ _).1 (by norm_num)⟩

/-- Kviz 6: 4 je energija fotona 1240/310, W_k je za izstopno delo manjši.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-kalij-foton
besedilo: »To je energija fotona. Del je porabi elektron za izstop: odšteti moraš izstopno delo.« -/
theorem kviz_kalij_foton : (1240 / 310 : ℝ) = 4 ∧ IsGreatest (Kin (1240 / 310) 2.3) (1240 / 310 - 2.3) ∧ (1240 / 310 - 2.3 : ℝ) ≠ 4 :=
  ⟨by norm_num, kin_najvec _ _ (by norm_num), by norm_num⟩

/-- Kviz 6: 6,3 je vsota 4,0 + 2,3; toliko nima noben elektron, največ je 1,7.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-kalij-vsota
besedilo: »Izstopno delo si prištel. Elektron ga porabi, zato ga odštejemo.« -/
theorem kviz_kalij_vsota : (4.0 + 2.3 : ℝ) = 6.3 ∧ (6.3 : ℝ) ∉ Kin 4.0 2.3 ∧ IsGreatest (Kin 4.0 2.3) (4.0 - 2.3) := by
  refine ⟨by norm_num, fun h => ?_, kin_najvec _ _ (by norm_num)⟩
  have := ((v_kin _ _ _).1 h).2; norm_num at this

/-- Kviz 6: natanko 4,0 eV in 1,7 eV.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-kalij
besedilo: »$W_f = \dfrac{1240\,\mathrm{eV\,nm}}{310\,\mathrm{nm}} = 4{,}0\,\mathrm{eV}$, $W_k = W_f - A_i = 4{,}0\,\mathrm{eV} - 2{,}3\,\mathrm{eV} = 1{,}7\,\mathrm{eV}$.« -/
theorem kviz_kalij : (1240 / 310 : ℝ) = 4.0 ∧ (4.0 - 2.3 : ℝ) = 1.7 ∧ IsGreatest (Kin (1240 / 310) 2.3) 1.7 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  have := kin_najvec (1240 / 310) 2.3 (by norm_num)
  rwa [show (1240 / 310 - 2.3 : ℝ) = 1.7 by norm_num] at this

/-- Kviz 7: obrnjeni ulomek 2,48/1240 je 0,002; pravilno hc/A sledi iz hc/λ = A.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-meja-obrnjen
besedilo: »Ulomek si obrnil: $\lambda_m = \dfrac{hc}{A_i}$.« -/
theorem kviz_meja_obrnjen (l : ℝ) (hl : 0 < l) : (2.48 / 1240 : ℝ) = 0.002 ∧ (1240 / l = 2.48 ↔ l = 1240 / 2.48) :=
  ⟨by norm_num, (primer3_obrazec 1240 l 2.48 hl (by norm_num)).1⟩

example := kviz_meja_obrnjen 1 one_pos

/-- Kviz 7: meja je natanko 500 nm; svetloba z daljšo valovno dolžino elektronov ne izbije.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-meja
besedilo: »$\lambda_m = \dfrac{hc}{A_i} = \dfrac{1240\,\mathrm{eV\,nm}}{2{,}48\,\mathrm{eV}} = 500\,\mathrm{nm}$. Svetloba z daljšo valovno dolžino (rumena, rdeča) elektronov ne izbije.« -/
theorem kviz_meja : (1240 / 2.48 : ℝ) = 500 ∧ ∀ l : ℝ, 500 < l → Kin (1240 / l) 2.48 = ∅ := by
  refine ⟨by norm_num, fun l h => kin_prazna _ _ ?_⟩
  rw [div_lt_iff₀ (by linarith)]; linarith

example := kviz_meja.2 600 (by norm_num)

/-- Kviz 8: pri dvojni moči je dvakrat več fotonov z isto energijo, zato ostaneta W_k in z njim zaporna napetost enaka.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-oba
besedilo: »Jakost doda fotone, ne energije posameznemu fotonu. Zaporna napetost meri $W_k$, ta pa ostane enaka.« -/
theorem kviz_oba (P W A e Uz : ℝ) (hW : 0 < W) (he : 0 < e) (hA : A ≤ W) : 2 * P / W = 2 * (P / W) ∧ (2 * P / W) * W = 2 * P ∧
    IsGreatest (Kin W A) (W - A) ∧ (IsLeast {U | ∀ K ∈ Kin W A, ¬ e * U < K} Uz ↔ e * Uz = W - A) :=
  ⟨by ring, by field_simp, kin_najvec W A hA, zaporna_napetost W A e Uz he hA⟩

example := kviz_oba 1 2 1 1 1 (by norm_num) one_pos (by norm_num)

/-- Kviz 8: dvojno število fotonov da dvojno število izbitih elektronov in dvojni nasičeni tok; W_k = hν − A in U_z = W_k/e₀ ne vsebujeta moči.
trditev: FIZ-SS-4/fotoefekt-in-foton#kviz-dvojna-jakost
besedilo: »Dvakrat več fotonov izbije dvakrat več elektronov, zato je nasičeni tok dvakrat večji. Vsak foton ima enako energijo kot prej, zato sta $W_k = h\nu - A_i$ in $U_z = W_k/e_0$ enaki.« -/
theorem kviz_dvojna_jakost (I : ℝ → ℝ) (e eta h nu A P Uz : ℝ) (he : 0 < e) (hA : A ≤ h * nu) (hI : ∀ P, I P = e * (eta * (P / (h * nu)))) :
    eta * (2 * P / (h * nu)) = 2 * (eta * (P / (h * nu))) ∧ I (2 * P) = 2 * I P ∧ IsGreatest (Kin (h * nu) A) (h * nu - A) ∧
    (IsLeast {U | ∀ K ∈ Kin (h * nu) A, ¬ e * U < K} Uz ↔ Uz = (h * nu - A) / e) := by
  refine ⟨by ring, (nasiceni_tok I e eta _ hI P 1).2, kin_najvec _ _ hA, ?_⟩
  rw [zaporna_napetost _ A e Uz he hA, eq_div_iff he.ne', mul_comm]

example := kviz_dvojna_jakost (fun P => 1 * (1 * (P / (1 * 2)))) 1 1 1 2 1 1 1 one_pos (by norm_num) (fun _ => rfl)

end Evklid.Lekcije.FIZ_SS_4.FotoefektInFoton
