/-
vir: content/lessons/FIZ-OS-9/upor-in-ohmov-zakon.md
sha256: 76138c5cc3b90c9d706352a6465e56950f196e8ed99f8d15feedbb2a227196cb
Model: ohmski upornik z uporom R > 0: `Ohm R U I` pomeni U = R·I (tok premo sorazmeren z napetostjo, stalni količnik R). Iz tega so
izpeljane oblike zakona, sorazmerja, graf I(U) in vsi primeri. Zaporedna vezava: skozi upornika teče isti tok, napetosti se
seštejeta. Obrazec za upor žice je izpeljan iz snovne oblike zakona (električno polje je ζ krat gostota toka). Količine so realna
števila v V, A, Ω, enote so izpuščene, razen kjer trditev govori o enoti ohm; mA je faktor 1/1000. »≈« je dokazan z mejami na
zapisana mesta.
Ni v Leanu: merjenje in vezava merilnikov, segrevanje nitke, dioda, snovi in njihova temperatura, hitrost elektronov in primerjava z
vodo (opis), običajne vrednosti uporov, da žarnica pri manjšem toku sveti šibkeje, simulacija, risba, navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.UporInOhmovZakon

/-- Ohmski upornik z uporom R pri napetosti U in toku I. -/
structure Ohm (R U I : ℝ) : Prop where
  upor : 0 < R
  zakon : U = R * I

/-- Miliamper v amperih. -/
noncomputable def mA (x : ℝ) : ℝ := x / 1000

/-- pomozno -/
theorem Ohm.tok {R U I : ℝ} (h : Ohm R U I) : I = U / R := by
  rw [eq_div_iff h.upor.ne', mul_comm]; exact h.zakon.symm

/-- pomozno -/
theorem Ohm.kolicnik {R U I : ℝ} (h : Ohm R U I) (hI : I ≠ 0) : R = U / I := by
  rw [eq_div_iff hI]; exact h.zakon.symm

/-! ## Razlaga -/

/-- Tabela meritev: v vseh vrsticah je tok U/20.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#tabela
besedilo: »| 0 | 0 | | 2 | 0,1 | | 4 | 0,2 | | 6 | 0,3 | | 8 | 0,4 |« -/
theorem tabela : ∀ p ∈ ([(0, 0), (2, 0.1), (4, 0.2), (6, 0.3), (8, 0.4)] : List (ℝ × ℝ)), Ohm 20 p.1 p.2 := by
  intro p hp
  refine ⟨by norm_num, ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl <;> norm_num

example := tabela (4, 0.2) (by simp)

/-- Razlaga 1: podvojena napetost da podvojen tok, k-kratna k-krat večjega; graf je premica skozi izhodišče.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#sorazmernost
besedilo: »Ko napetost podvojimo, se podvoji tudi tok. **Tok je premo sorazmeren z napetostjo.** Graf $I(U)$ je premica skozi izhodišče.« -/
theorem sorazmernost (R U I U' I' : ℝ) (h : Ohm R U I) (h' : Ohm R U' I') :
    (U' = 2 * U → I' = 2 * I) ∧ (∀ k, U' = k * U → I' = k * I) ∧ I = 1 / R * U ∧ (U = 0 → I = 0) := by
  have key : ∀ k, U' = k * U → I' = k * I := fun k e => by rw [h'.tok, h.tok, e]; ring
  exact ⟨key 2, key, by rw [h.tok]; ring, fun e => by rw [h.tok, e, zero_div]⟩

example := (sorazmernost 20 2 0.1 4 0.2 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩).1 (by norm_num)

/-- Premisli: pri 10 V teče 0,5 A; vsaka 2 V prineseta 0,1 A, 10 V petkrat toliko.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#deset-voltov
besedilo: »$0{,}5\,\text{A}$. Vsaka $2\,\text{V}$ prineseta $0{,}1\,\text{A}$, torej $10\,\text{V}$ prinese petkrat toliko kot $2\,\text{V}$.« -/
theorem deset_voltov (R I : ℝ) (h₀ : Ohm R 2 0.1) (h : Ohm R 10 I) :
    I = 0.5 ∧ (∀ U J J', Ohm R U J → Ohm R (U + 2) J' → J' - J = 0.1) ∧ I = 5 * 0.1 := by
  have hR : R = 20 := by have := h₀.zakon; linarith
  subst hR
  have := h.zakon
  refine ⟨by linarith, fun U J J' a b => ?_, by linarith⟩
  have := a.zakon; have := b.zakon; linarith

example := deset_voltov 20 0.5 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩

/-- Razlaga 2: količnik U/I je pri uporniku za vsak tok (≠ 0) enak; 2/0,1 = 20.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#stalni-kolicnik
besedilo: »Količnik $\dfrac{U}{I}$ je pri tem uporniku vedno enak: $\dfrac{2\,\text{V}}{0{,}1\,\text{A}} = 20\,\dfrac{\text{V}}{\text{A}}$« -/
theorem stalni_kolicnik (R U I : ℝ) (h₀ : Ohm R 2 0.1) (h : Ohm R U I) (hI : I ≠ 0) : U / I = 2 / 0.1 ∧ (2 / 0.1 : ℝ) = 20 := by
  rw [← h.kolicnik hI, ← h₀.kolicnik (by norm_num)]
  exact ⟨rfl, by have := h₀.zakon; linarith⟩

example := stalni_kolicnik 20 4 0.2 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ (by norm_num)

/-- Razlaga 2: upor je količnik napetosti in toka (I ≠ 0).
trditev: FIZ-OS-9/upor-in-ohmov-zakon#upor
besedilo: »$$R = \frac{U}{I}$$« -/
theorem upor (R U I : ℝ) (h : Ohm R U I) (hI : I ≠ 0) : R = U / I := h.kolicnik hI

example := upor 20 4 0.2 ⟨by norm_num, by norm_num⟩ (by norm_num)

/-- Enota ohm je volt na amper; upor je 1 natanko tedaj, ko pri napetosti 1 teče tok 1.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#ohm
besedilo: »Enota je **ohm** ($\Omega$): $1\,\Omega = \dfrac{1\,\text{V}}{1\,\text{A}}$. Upornik ima upor $1\,\Omega$, če pri napetosti $1\,\text{V}$ skozenj teče tok $1\,\text{A}$.« -/
theorem ohm (V A Om R I : ℝ) (hA : A ≠ 0) (h1 : 1 * V = 1 * Om * (1 * A)) (h : Ohm R 1 I) :
    1 * Om = 1 * V / (1 * A) ∧ (R = 1 ↔ I = 1) := by
  refine ⟨by rw [h1]; field_simp, ?_⟩
  have e := h.zakon
  constructor
  · rintro rfl; linarith
  · rintro rfl; linarith

example := ohm 1 1 1 1 1 (by norm_num) (by norm_num) ⟨by norm_num, by norm_num⟩

/-- Razlaga 3: tri enakovredne oblike zakona (R ≠ 0, I ≠ 0).
trditev: FIZ-OS-9/upor-in-ohmov-zakon#tri-oblike
besedilo: »$$I = \frac{U}{R} \qquad U = R \cdot I \qquad R = \frac{U}{I}$$« -/
theorem tri_oblike (R U I : ℝ) (hR : R ≠ 0) (hI : I ≠ 0) : (I = U / R ↔ U = R * I) ∧ (U = R * I ↔ R = U / I) := by
  rw [eq_div_iff hR, eq_div_iff hI, mul_comm I R]
  exact ⟨eq_comm, eq_comm⟩

example := tri_oblike 20 4 0.2 (by norm_num) (by norm_num)

/-- Razlaga 4: pri isti napetosti U > 0 teče skozi večji upor manjši tok; strmina 1/R grafa I(U) je manjša.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#vecji-upor
besedilo: »**4. Večji upor, manjši tok.** Pri isti napetosti skozi večji upor teče manjši tok. Na grafu $I(U)$ je premica za večji upor bolj položna.« -/
theorem vecji_upor (R R' U I I' : ℝ) (hU : 0 < U) (h : Ohm R U I) (h' : Ohm R' U I') (hR : R < R') :
    I' < I ∧ 1 / R' < 1 / R ∧ I = 1 / R * U ∧ I' = 1 / R' * U := by
  refine ⟨?_, one_div_lt_one_div_of_lt h.upor hR, by rw [h.tok]; ring, by rw [h'.tok]; ring⟩
  rw [h.tok, h'.tok]; exact div_lt_div_of_pos_left hU h.upor hR

example := vecji_upor 10 20 6 0.6 0.3 (by norm_num) ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ (by norm_num)

/-- Premisli: skozi 10 Ω teče štirikrat večji tok kot skozi 40 Ω pri isti napetosti.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#stirikrat
besedilo: »Skozi $10\,\Omega$, in sicer štirikrat večji: upor je štirikrat manjši, $I = \dfrac{U}{R}$ pa je obratno sorazmeren z uporom.« -/
theorem stirikrat (U I I' : ℝ) (h : Ohm 10 U I) (h' : Ohm 40 U I') :
    I = 4 * I' ∧ (10 : ℝ) = 40 / 4 ∧ ∀ R k J J', 0 < k → Ohm R U J → Ohm (R * k) U J' → J' = J / k := by
  refine ⟨by have := h.zakon; have := h'.zakon; linarith, by norm_num, fun R k J J' hk a b => ?_⟩
  rw [a.tok, b.tok, div_div]

example := (stirikrat 40 4 1 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩).2.2 10 4 4 1 (by norm_num)
  ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩

/-- Upor žice ζ·l/S: daljša žica ima večji upor, debelejša (večji presek) manjšega.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#zica
besedilo: »Daljša žica ima večji upor, debelejša manjšega.« -/
theorem zica (ζ l l' S S' : ℝ) (hζ : 0 < ζ) (hl : 0 < l) (hS : 0 < S) (h : l < l') (h' : S < S') :
    ζ * l / S < ζ * l' / S ∧ ζ * l / S' < ζ * l / S :=
  ⟨div_lt_div_of_pos_right (mul_lt_mul_of_pos_left h hζ) hS, div_lt_div_of_pos_left (mul_pos hζ hl) hS h'⟩

example := zica 1 1 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primeri -/

/-- Obrazec primera 1.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p1-obrazec
besedilo: »Ohmov zakon v obliki z $I$ na levi: $I = \dfrac{U}{R}$« -/
theorem p1_obrazec (R U I : ℝ) (h : Ohm R U I) : I = U / R := h.tok

example := p1_obrazec 30 4.5 0.15 ⟨by norm_num, by norm_num⟩

/-- Primer 1: tok pri 30 Ω in 4,5 V.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p1-tok
besedilo: »Vstavimo podatke: $I = \dfrac{4{,}5\,\text{V}}{30\,\Omega} = 0{,}15\,\text{A}$.« -/
theorem p1_tok (I : ℝ) (h : Ohm 30 4.5 I) : I = 4.5 / 30 ∧ (4.5 / 30 : ℝ) = 0.15 := ⟨h.tok, by norm_num⟩

example := p1_tok 0.15 ⟨by norm_num, by norm_num⟩

/-- Primer 1, odgovor v A in mA.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p1-odgovor
besedilo: »teče tok $0{,}15\,\text{A}$ ($150\,\text{mA}$).« -/
theorem p1_odgovor (I : ℝ) (h : Ohm 30 4.5 I) : I = 0.15 ∧ I = mA 150 := by
  have := h.zakon
  unfold mA
  constructor <;> linarith

example := p1_odgovor 0.15 ⟨by norm_num, by norm_num⟩

/-- Obrazec primera 2.
besedilo-kratko: osamljena enačba lekcije
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p2-obrazec
besedilo: »$U = R \cdot I$« -/
theorem p2_obrazec (R U I : ℝ) (hR : 0 < R) (h : I = U / R) : U = R * I := by rw [h]; field_simp

example := p2_obrazec 46 230 5 (by norm_num) (by norm_num)

/-- Primer 2: napetost na grelcu.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p2-napetost
besedilo: »$U = 46\,\Omega \cdot 5\,\text{A} = 230\,\text{V}$.« -/
theorem p2_napetost (U : ℝ) (h : Ohm 46 U 5) : U = 46 * 5 ∧ (46 * 5 : ℝ) = 230 := ⟨h.zakon, by norm_num⟩

example := p2_napetost 230 ⟨by norm_num, by norm_num⟩

/-- Obrazec primera 3: upor iz prve meritve, tok pri drugi napetosti in istem uporu.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p3-obrazec
besedilo: »$R = \dfrac{U_1}{I_1}$, nato $I_2 = \dfrac{U_2}{R}$« -/
theorem p3_obrazec (R U₁ I₁ U₂ I₂ : ℝ) (h₁ : Ohm R U₁ I₁) (h₂ : Ohm R U₂ I₂) (hI : I₁ ≠ 0) : R = U₁ / I₁ ∧ I₂ = U₂ / R :=
  ⟨h₁.kolicnik hI, h₂.tok⟩

example := p3_obrazec 24 6 0.25 3 0.125 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ (by norm_num)

/-- Primer 3: 250 mA = 0,25 A.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p3-pretvorba
besedilo: »Pretvorimo enote: $250\,\text{mA} = 0{,}25\,\text{A}$ (delimo s $1000$).« -/
theorem p3_pretvorba : mA 250 = 250 / 1000 ∧ mA 250 = 0.25 := by unfold mA; norm_num

/-- Primer 3: upor žarnice.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p3-upor
besedilo: »$R = \dfrac{U_1}{I_1} = \dfrac{6\,\text{V}}{0{,}25\,\text{A}} = 24\,\Omega$.« -/
theorem p3_upor (R : ℝ) (h : Ohm R 6 (mA 250)) : R = 6 / 0.25 ∧ (6 / 0.25 : ℝ) = 24 := by
  rw [p3_pretvorba.2] at h
  exact ⟨h.kolicnik (by norm_num), by norm_num⟩

example := p3_upor 24 ⟨by norm_num, by unfold mA; norm_num⟩

/-- Primer 3: tok pri 3 V.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p3-tok
besedilo: »Pri $3\,\text{V}$: $I_2 = \dfrac{3\,\text{V}}{24\,\Omega} = 0{,}125\,\text{A}$.« -/
theorem p3_tok (R I : ℝ) (h : Ohm R 6 (mA 250)) (h₂ : Ohm R 3 I) : I = 3 / 24 ∧ (3 / 24 : ℝ) = 0.125 := by
  obtain ⟨e, e'⟩ := p3_upor R h
  exact ⟨by rw [h₂.tok, e, e'], by norm_num⟩

example := p3_tok 24 0.125 ⟨by norm_num, by unfold mA; norm_num⟩ ⟨by norm_num, by norm_num⟩

/-- Primer 3: pol manjša napetost da pol manjši tok (pri vsakem uporu).
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p3-polovica
besedilo: »Napetost smo prepolovili, tok se je prepolovil, kar se ujema s premim sorazmerjem.« -/
theorem p3_polovica (R U I I' : ℝ) (h : Ohm R U I) (h' : Ohm R (U / 2) I') : I' = I / 2 ∧ (6 / 2 : ℝ) = 3 := by
  rw [h.tok, h'.tok]; exact ⟨by ring, by norm_num⟩

example := p3_polovica 24 6 0.25 0.125 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩

/-- Primer 3, odgovor.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p3-odgovor
besedilo: »upor žarnice je $24\,\Omega$; pri $3\,\text{V}$ skoznjo teče tok $0{,}125\,\text{A}$ ($125\,\text{mA}$).« -/
theorem p3_odgovor (R I : ℝ) (h : Ohm R 6 (mA 250)) (h₂ : Ohm R 3 I) : R = 24 ∧ I = 0.125 ∧ I = mA 125 := by
  obtain ⟨e, e'⟩ := p3_upor R h
  obtain ⟨f, f'⟩ := p3_tok R I h h₂
  exact ⟨by rw [e, e'], by rw [f, f'], by rw [f]; unfold mA; norm_num⟩

example := p3_odgovor 24 0.125 ⟨by norm_num, by unfold mA; norm_num⟩ ⟨by norm_num, by norm_num⟩

/-- Primer 4: oblika z neznanim uporom (I ≠ 0) je rešitev enačbe U = R·I.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p4-oblika
besedilo: »Neznanka je upor, zato vzamemo obliko $R = \dfrac{U}{I}$.« -/
theorem p4_oblika (R U I : ℝ) (hI : I ≠ 0) : U = R * I ↔ R = U / I := by rw [eq_div_iff hI, eq_comm]

example := p4_oblika 24 6 0.25 (by norm_num)

/-- Primer 4: upor je 5/1,2 = 4,1666…, na eno decimalko 4,2.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#p4
besedilo: »$R \approx 4{,}2\,\Omega$ (natančneje $4{,}166\ldots\,\Omega$, zaokroženo na eno decimalko $4{,}2\,\Omega$).« -/
theorem p4 (R : ℝ) (h : Ohm R 5 1.2) : |R - 4.2| < 0.05 ∧ R = 4 + 1 / 6 ∧ 4.166 < R ∧ R < 4.167 := by
  have e : R = 4 + 1 / 6 := by rw [h.kolicnik (by norm_num)]; norm_num
  rw [e]
  refine ⟨by rw [abs_lt]; norm_num, rfl, by norm_num, by norm_num⟩

example := p4 (5 / 1.2) ⟨by norm_num, by norm_num⟩

/-! ## Pogoste napake in povzetek -/

/-- Napaka z mA: število miliamperov namesto amperov (250 namesto 0,25) da tisočkrat premajhen upor.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#n-miliamperi
besedilo: »Če vstaviš $250$ namesto $0{,}25\,\text{A}$, dobiš upor, ki je $1000$-krat premajhen.« -/
theorem n_miliamperi (R U x : ℝ) (h : Ohm R U (mA x)) (hx : x ≠ 0) : U / x = R / 1000 ∧ mA 250 = 0.25 := by
  refine ⟨?_, p3_pretvorba.2⟩
  rw [h.zakon]; unfold mA; field_simp

example := n_miliamperi 24 6 250 ⟨by norm_num, by unfold mA; norm_num⟩ (by norm_num)

/-- Napaka I = R·U: velja le pri R = 1 ali U = 0, v splošnem ne.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#n-oblika
besedilo: »$I = R \cdot U$ ne velja.« -/
theorem n_oblika (R U I : ℝ) (h : Ohm R U I) (hU : U ≠ 0) (hR : R ≠ 1) : I ≠ R * U := by
  intro e
  have h1 := h.zakon
  rw [e, ← mul_assoc] at h1
  have h2 : (R * R - 1) * U = 0 := by linarith
  have h3 := (mul_eq_zero.1 h2).resolve_right hU
  have h4 : (R - 1) * (R + 1) = 0 := by linarith
  rcases mul_eq_zero.1 h4 with h5 | h5
  · exact hR (by linarith)
  · have := h.upor; linarith

example := n_oblika 20 4 0.2 ⟨by norm_num, by norm_num⟩ (by norm_num) (by norm_num)

/-- Upor ni odvisen od napetosti: pri istem uporniku in večji napetosti je tok večji, količnik U/I pa enak.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#n-napetost
besedilo: »Pri navadnem uporniku ne: če povečaš napetost, se poveča tok, upor ostane enak.« -/
theorem n_napetost (R U I U' I' : ℝ) (h : Ohm R U I) (h' : Ohm R U' I') (hU : 0 < U) (e : U < U') :
    I < I' ∧ U' / I' = U / I := by
  have hI : I ≠ 0 := by rw [h.tok]; exact (div_pos hU h.upor).ne'
  have hI' : I' ≠ 0 := by rw [h'.tok]; exact (div_pos (hU.trans e) h'.upor).ne'
  exact ⟨by rw [h.tok, h'.tok]; exact div_lt_div_of_pos_right e h.upor, by rw [← h.kolicnik hI, ← h'.kolicnik hI']⟩

example := n_napetost 20 2 0.1 4 0.2 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ (by norm_num) (by norm_num)

/-- Povzetek: vse tri oblike za upornik (I ≠ 0).
trditev: FIZ-OS-9/upor-in-ohmov-zakon#povzetek
besedilo: »Ohmov zakon: $I = \dfrac{U}{R}$, oziroma $U = R \cdot I$ in $R = \dfrac{U}{I}$.« -/
theorem povzetek (R U I : ℝ) (h : Ohm R U I) (hI : I ≠ 0) : I = U / R ∧ U = R * I ∧ R = U / I := ⟨h.tok, h.zakon, h.kolicnik hI⟩

example := povzetek 20 4 0.2 ⟨by norm_num, by norm_num⟩ (by norm_num)

/-- Povzetek: pri stalnem uporu je I(U) premica skozi izhodišče: točka (U, I) ustreza zakonu natanko tedaj, ko je I = U/R.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#povzetek-graf
besedilo: »Pri stalnem uporu je tok premo sorazmeren z napetostjo; graf $I(U)$ je premica skozi izhodišče.« -/
theorem povzetek_graf (R : ℝ) (hR : 0 < R) : {p : ℝ × ℝ | Ohm R p.1 p.2} = {p | p.2 = 1 / R * p.1} ∧ Ohm R 0 0 := by
  refine ⟨Set.ext fun p => ⟨fun h => ?_, fun h => ⟨hR, ?_⟩⟩, hR, by ring⟩
  · change p.2 = 1 / R * p.1
    rw [Ohm.tok h]; ring
  · have h : p.2 = 1 / R * p.1 := h
    rw [h]; field_simp

example := povzetek_graf 20 (by norm_num)

/-- Povzetek: pri isti napetosti U > 0 večji upor pomeni manjši tok.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#povzetek-upor
besedilo: »Pri isti napetosti večji upor pomeni manjši tok.« -/
theorem povzetek_upor (R R' U I I' : ℝ) (hU : 0 < U) (h : Ohm R U I) (h' : Ohm R' U I') : R < R' ↔ I' < I := by
  rw [h.tok, h'.tok, div_lt_div_iff_of_pos_left hU h'.upor h.upor]

example := povzetek_upor 10 20 6 0.6 0.3 (by norm_num) ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩

/-! ## Drugače -/

/-- Dvakrat močnejši »pritisk« (napetost) da dvakrat večji tok, večji upor pri isti napetosti U > 0 manjšega.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#voda
besedilo: »Natanko to pove $I = \dfrac{U}{R}$.« -/
theorem voda (R R' U I I₂ I' : ℝ) (hU : 0 < U) (h : Ohm R U I) (h₂ : Ohm R (2 * U) I₂) (h' : Ohm R' U I') (hR : R < R') :
    I = U / R ∧ I₂ = 2 * I ∧ I' < I :=
  ⟨h.tok, by rw [h.tok, h₂.tok]; ring, (vecji_upor R R' U I I' hU h h' hR).1⟩

example := voda 10 20 6 0.6 1.2 0.3 (by norm_num) ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩
  (by norm_num)

/-- Strmina 1/R grafa I(U) je večja natanko pri manjšem uporu.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#strmina
besedilo: »strmejša premica pomeni manjši upor.« -/
theorem strmina (R R' : ℝ) (h : 0 < R) (h' : 0 < R') : 1 / R < 1 / R' ↔ R' < R := one_div_lt_one_div h h'

example := strmina 20 10 (by norm_num) (by norm_num)

/-- Upor žice: polje E = ζ·j, napetost U = E·l, tok I = j·S (S > 0, j ≠ 0) dajo U/I = ζ·l/S.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#upor-zice
besedilo: »Upor žice: $R = \zeta \dfrac{l}{S}$« -/
theorem upor_zice (ζ l S E j U I : ℝ) (hS : 0 < S) (hj : j ≠ 0) (h : E = ζ * j) (hU : U = E * l) (hI : I = j * S) :
    U / I = ζ * (l / S) := by rw [hU, hI, h]; field_simp

example := upor_zice 2 3 1 2 1 6 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: 480 je produkt 12 · 40; pravi tok je U/R in ni 480.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k1-produkt
besedilo: »To je $U \cdot R$. Tok dobiš z deljenjem: $I = \dfrac{U}{R}$.« -/
theorem k1_produkt (I : ℝ) (h : Ohm 40 12 I) : (12 * 40 : ℝ) = 480 ∧ I ≠ 480 ∧ I = 12 / 40 := by
  have e := h.tok
  rw [e]; norm_num

example := k1_produkt 0.3 ⟨by norm_num, by norm_num⟩

/-- Kviz 1: 3,3 je R/U = 40/12, ne U/R.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k1-obrnjeno
besedilo: »To je $\dfrac{R}{U}$, deljenje v obratni smeri. Napetost je zgoraj: $I = \dfrac{U}{R}$.« -/
theorem k1_obrnjeno (I : ℝ) (h : Ohm 40 12 I) : |(40 / 12 : ℝ) - 3.3| < 0.05 ∧ I = 12 / 40 ∧ I ≠ 40 / 12 := by
  have e := h.tok
  rw [e]; exact ⟨by rw [abs_lt]; norm_num, rfl, by norm_num⟩

example := k1_obrnjeno 0.3 ⟨by norm_num, by norm_num⟩

/-- Kviz 1: tok pri 12 V in 40 Ω.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k1
besedilo: »$I = \dfrac{U}{R} = \dfrac{12\,\text{V}}{40\,\Omega} = 0{,}3\,\text{A}$.« -/
theorem k1 (I : ℝ) (h : Ohm 40 12 I) : I = 12 / 40 ∧ (12 / 40 : ℝ) = 0.3 := ⟨h.tok, by norm_num⟩

example := k1 0.3 ⟨by norm_num, by norm_num⟩

/-- Kviz 2: pri dvakratnem uporu in isti napetosti je tok pol manjši.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k2-polovica
besedilo: »Tok se razpolovi, če podvojimo upor. Tu se je spremenila napetost.« -/
theorem k2_polovica (R U I I' : ℝ) (h : Ohm R U I) (h' : Ohm (2 * R) U I') : I' = I / 2 := by
  rw [h.tok, h'.tok, div_div, mul_comm]

example := k2_polovica 10 6 0.6 0.3 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩

/-- Kviz 2: pri stalnem uporu obstaja en sam sorazmernostni faktor med napetostjo in tokom.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k2
besedilo: »Pri stalnem uporu je tok premo sorazmeren z napetostjo.« -/
theorem k2 (R : ℝ) (hR : 0 < R) : ∃ k : ℝ, 0 < k ∧ ∀ U I, Ohm R U I ↔ I = k * U := by
  refine ⟨1 / R, by positivity, fun U I => ⟨fun h => by rw [h.tok]; ring, fun h => ⟨hR, ?_⟩⟩⟩
  rw [h]; field_simp

example := k2 20 (by norm_num)

/-- Kviz 3: 5/20 = 0,25 dobiš, če 20 mA vstaviš kot 20 A; pravi tok je 0,02 A.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k3-miliamperi
besedilo: »Tako dobiš, če mA vstaviš kot amper ($20$ namesto $0{,}02$). Najprej pretvori v A.« -/
theorem k3_miliamperi (R : ℝ) (h : Ohm R 5 (mA 20)) : (5 / 20 : ℝ) = 0.25 ∧ mA 20 = 0.02 ∧ R ≠ 0.25 := by
  have h1 : mA 20 = 0.02 := by unfold mA; norm_num
  have := h.zakon
  rw [h1] at this
  exact ⟨by norm_num, h1, fun e => by rw [e] at this; norm_num at this⟩

example := k3_miliamperi 250 ⟨by norm_num, by unfold mA; norm_num⟩

/-- Kviz 3: 100 je produkt 5 · 20; upor je količnik U/I.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k3-produkt
besedilo: »To je $5 \cdot 20$. Upor je količnik $\dfrac{U}{I}$, ne produkt.« -/
theorem k3_produkt (R : ℝ) (h : Ohm R 5 (mA 20)) : (5 * 20 : ℝ) = 100 ∧ R = 5 / mA 20 ∧ R ≠ 100 := by
  have e := h.kolicnik (by unfold mA; norm_num)
  refine ⟨by norm_num, e, ?_⟩
  rw [e]; unfold mA; norm_num

example := k3_produkt 250 ⟨by norm_num, by unfold mA; norm_num⟩

/-- Kviz 3: upor pri 5 V in 20 mA; brez pretvorbe bi dobil 0,25.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k3
besedilo: »$20\,\text{mA} = 0{,}02\,\text{A}$, $R = \dfrac{5\,\text{V}}{0{,}02\,\text{A}} = 250\,\Omega$. Odgovor $0{,}25\,\Omega$ dobiš, če pozabiš pretvoriti mA v A.« -/
theorem k3 (R : ℝ) (h : Ohm R 5 (mA 20)) : mA 20 = 0.02 ∧ R = 5 / 0.02 ∧ (5 / 0.02 : ℝ) = 250 ∧ (5 / 20 : ℝ) = 0.25 := by
  have h1 : mA 20 = 0.02 := by unfold mA; norm_num
  rw [h1] at h
  exact ⟨h1, h.kolicnik (by norm_num), by norm_num, by norm_num⟩

example := k3 250 ⟨by norm_num, by unfold mA; norm_num⟩

/-- Kviz 4: za tok I je potrebna napetost R·I, za vsak dodatni amper R voltov več.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k4
besedilo: »$1\,\Omega = \dfrac{1\,\text{V}}{1\,\text{A}}$: upor $R$ pove, koliko voltov potrebuješ za vsak amper toka.« -/
theorem k4 (R U I U' : ℝ) (h : Ohm R U I) (h' : Ohm R U' (I + 1)) : U' - U = R ∧ (Ohm 1 1 1 ∧ (1 : ℝ) = 1 / 1) := by
  have := h.zakon; have := h'.zakon
  exact ⟨by linarith, ⟨by norm_num, by norm_num⟩, by norm_num⟩

example := k4 20 2 0.1 22 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩

/-- Kviz 5: zaporedno (isti tok I₂, napetosti se seštejeta v U > 0) je skupni upor R₁ + R₂, tok je v obeh enak in manjši kot pri eni
sami žarnici.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k5-tok
besedilo: »Tok se ne porabi: v zaporednem krogu je povsod enak. Manjši je v celem krogu.« -/
theorem k5_tok (R₁ R₂ U I U₁ U₂ I₂ : ℝ) (hU : 0 < U) (h : Ohm R₁ U I) (h₁ : Ohm R₁ U₁ I₂) (h₂ : Ohm R₂ U₂ I₂) (hs : U = U₁ + U₂) :
    Ohm (R₁ + R₂) U I₂ ∧ I₂ < I := by
  have hz : Ohm (R₁ + R₂) U I₂ := ⟨add_pos h₁.upor h₂.upor, by rw [hs, h₁.zakon, h₂.zakon]; ring⟩
  exact ⟨hz, (vecji_upor R₁ (R₁ + R₂) U I I₂ hU h hz (by linarith [h₂.upor])).1⟩

example := k5_tok 10 20 6 0.6 2 4 0.2 (by norm_num) ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩
  (by norm_num)

/-- Kviz 5: napetost U baterije se razdeli; pri enakih žarnicah dobi vsaka polovico, tok je pol manjši kot prej.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k5-napetost
besedilo: »Napetost baterije ostane enaka. Razdeli se med žarnici, tok pa se zmanjša zaradi večjega skupnega upora.« -/
theorem k5_napetost (R U I U₁ U₂ I₂ : ℝ) (h : Ohm R U I) (h₁ : Ohm R U₁ I₂) (h₂ : Ohm R U₂ I₂) (hs : U = U₁ + U₂) :
    U₁ = U / 2 ∧ U₂ = U / 2 ∧ I₂ = I / 2 ∧ R < R + R := by
  have e₁ := h₁.zakon
  have e₂ := h₂.zakon
  refine ⟨by linarith, by linarith, ?_, by linarith [h.upor]⟩
  rw [h.tok, h₁.tok, hs, e₂, ← e₁]; ring

example := k5_napetost 10 6 0.6 3 3 0.3 ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩ (by norm_num)

/-- Kviz 5: pri isti napetosti U > 0 je tok skozi večji skupni upor R + r manjši.
trditev: FIZ-OS-9/upor-in-ohmov-zakon#k5
besedilo: »Večji skupni upor pri isti napetosti pomeni manjši tok ($I = \dfrac{U}{R}$« -/
theorem k5 (R r U I I' : ℝ) (hU : 0 < U) (hr : 0 < r) (h : Ohm R U I) (h' : Ohm (R + r) U I') : I' < I ∧ I = U / R ∧ I' = U / (R + r) :=
  ⟨(vecji_upor R (R + r) U I I' hU h h' (by linarith)).1, h.tok, h'.tok⟩

example := k5 10 20 6 0.6 0.2 (by norm_num) (by norm_num) ⟨by norm_num, by norm_num⟩ ⟨by norm_num, by norm_num⟩

end Evklid.Lekcije.FIZ_OS_9.UporInOhmovZakon
