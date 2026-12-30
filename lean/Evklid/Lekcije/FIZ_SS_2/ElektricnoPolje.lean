/-
vir: content/lessons/FIZ-SS-2/elektricno-polje.md
sha256: 1c55299e87b649585dee33d1009d03be58f116382ce6e9996083a71e69a53f82
Model: količine so realna števila v osnovnih enotah SI (As, N, V, m, F, J), enote so izpuščene; polje v prostoru je vektor
iz evklidskega prostora ℝ³. Zakoni in definicije so predpostavke: Coulombov zakon `Coulomb` (F = e·q/(4πε₀r²)), sila v polju
F = q·E, delo A = ⟨F, s⟩ oziroma ∫F dx, napetost U = A/e. Ploščni kondenzator je struktura `Plosci`: E·S = e/ε₀ (silnice,
enakomerno po ploščini S), U = E·d, e = C·U. ε₀ = 8,85·10⁻¹² (`eps0`), v računih s točkastim nabojem 1/(4πε₀) ≈ 9,0·10⁹ kot v
lekciji (`k9`). »≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: da resnična polja in naboji ubogajo te zakone (izkustvo), definicije enot (volt, farad) in smer silnic od + do −,
gostota silnic kot risba, ukrivljenost silnic na robu plošč, preboj zraka in ravnanje ob nevihti, blisk, delovanje baterije
(njena napetost je v izrekih stalna), analogije s planinsko in vetrovno karto, simulacije, risbe, besedila nalog.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.FIZ_SS_2.ElektricnoPolje

open Real

/-- Influenčna konstanta. -/
noncomputable def eps0 : ℝ := 8.85 * 10 ^ (-12 : ℤ)
/-- Zaokrožena vrednost 1/(4πε₀) iz lekcije. -/
noncomputable def k9 : ℝ := 9.0 * 10 ^ 9
/-- Jakost polja točkastega naboja e na razdalji r. -/
noncomputable def Et (ε e r : ℝ) : ℝ := e / (4 * π * ε * r ^ 2)
/-- Jakost polja točkastega naboja z znano konstanto k = 1/(4πε₀). -/
noncomputable def Ek (k e r : ℝ) : ℝ := k * e / r ^ 2
/-- Coulombov zakon za silo naboja e na poskusni naboj q. -/
def Coulomb (ε e q r F : ℝ) : Prop := F = e * q / (4 * π * ε * r ^ 2)
/-- Prostor. -/
abbrev Prostor := EuclideanSpace ℝ (Fin 3)
/-- Delo sile F vzdolž premika s. -/
noncomputable def delo (F s : Prostor) : ℝ := inner ℝ F s

/-- Ploščni kondenzator. -/
structure Plosci (ε S d E U e C : ℝ) : Prop where
  silnice : E * S = e / ε
  napetost : U = E * d
  kapaciteta : e = C * U

/-! ## Pomožno -/

/-- pomozno -/
theorem Et_Ek (ε e r : ℝ) : Et ε e r = Ek (1 / (4 * π * ε)) e r := by
  unfold Et Ek; rw [one_div, ← div_eq_inv_mul, div_div]

/-- Jakost pri c-kratni razdalji.
pomozno -/
theorem Ek_krat (k e r c : ℝ) : Ek k e (c * r) = Ek k e r / c ^ 2 := by
  unfold Ek; rw [mul_pow, div_div, mul_comm (r ^ 2)]

/-- pomozno -/
theorem Et_krat (ε e r c : ℝ) : Et ε e (c * r) = Et ε e r / c ^ 2 := by
  rw [Et_Ek, Et_Ek, Ek_krat]

/-- Kondenzator iz ploščine in razmika.
pomozno -/
theorem plosci_iff {ε S d E U e C : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0) :
    Plosci ε S d E U e C ↔ E = U / d ∧ C = ε * S / d ∧ e = C * U := by
  constructor
  · rintro ⟨a, b, c⟩
    have hE : E = U / d := by rw [b]; field_simp
    refine ⟨hE, ?_, c⟩
    rw [eq_div_iff hε.ne'] at a
    refine mul_right_cancel₀ hU ?_
    rw [← c, ← a, hE]; ring
  · rintro ⟨a, b, c⟩
    refine ⟨?_, ?_, c⟩
    · rw [a, c, b]; field_simp
    · rw [a]; field_simp

/-- Kondenzator iz obloženih plošč: 0,5 m², 9 V.
pomozno -/
theorem folija (d : ℝ) (hd : 0 < d) : Plosci eps0 0.5 d (9 / d) 9 (eps0 * 0.5 / d * 9) (eps0 * 0.5 / d) :=
  (plosci_iff (by norm_num [eps0]) (by norm_num) hd (by norm_num)).2 ⟨rfl, rfl, rfl⟩

/-! ## Razlaga 1: količnik F/e -/

/-- Tabela: 2 nAs in 0,1 mN.
trditev: FIZ-SS-2/elektricno-polje#tabela-2
besedilo: »| 2 | 0,1 | $5 \cdot 10^4$ |« -/
theorem tabela_2 : (0.1 * 10 ^ (-3 : ℤ) / (2 * 10 ^ (-9 : ℤ)) : ℝ) = 5 * 10 ^ 4 := by norm_num

/-- Tabela: 4 nAs in 0,2 mN.
trditev: FIZ-SS-2/elektricno-polje#tabela-4
besedilo: »| 4 | 0,2 | $5 \cdot 10^4$ |« -/
theorem tabela_4 : (0.2 * 10 ^ (-3 : ℤ) / (4 * 10 ^ (-9 : ℤ)) : ℝ) = 5 * 10 ^ 4 := by norm_num

/-- Tabela: 8 nAs in 0,4 mN.
trditev: FIZ-SS-2/elektricno-polje#tabela-8
besedilo: »| 8 | 0,4 | $5 \cdot 10^4$ |« -/
theorem tabela_8 : (0.4 * 10 ^ (-3 : ℤ) / (8 * 10 ^ (-9 : ℤ)) : ℝ) = 5 * 10 ^ 4 := by norm_num

/-- Razlaga 1: pri istem viru in isti točki (Coulombov zakon) večji poskusni naboj q₂ > q₁ > 0 čuti večjo silo, količnik pa je
enak.
trditev: FIZ-SS-2/elektricno-polje#kolicnik
besedilo: »Sila res raste. Količnik $F/e$ pa ostane enak. Ta količnik je lastnost **točke**, ne poskusnega naboja.« -/
theorem kolicnik {ε e r q₁ q₂ F₁ F₂ : ℝ} (hε : 0 < ε) (he : 0 < e) (hr : 0 < r) (h1 : 0 < q₁) (h2 : q₁ < q₂)
    (c1 : Coulomb ε e q₁ r F₁) (c2 : Coulomb ε e q₂ r F₂) : F₁ < F₂ ∧ F₁ / q₁ = F₂ / q₂ ∧ F₁ / q₁ = Et ε e r := by
  have h3 : 0 < q₂ := h1.trans h2
  have hp := Real.pi_pos
  unfold Coulomb at c1 c2
  subst c1 c2
  refine ⟨?_, ?_, ?_⟩
  · exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left h2 he) (by positivity)
  · field_simp
  · unfold Et; field_simp

example := kolicnik (ε := 1) (e := 1) (r := 1) (q₁ := 1) (q₂ := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) rfl rfl

/-! ## Razlaga 2: jakost polja -/

/-- Razlaga 2: E = F/e je natanko tista vrednost, za katero je sila F = eE.
trditev: FIZ-SS-2/elektricno-polje#jakost
besedilo: »$$E = \frac{F}{e}$$« -/
theorem jakost {e : ℝ} (he : e ≠ 0) (E F : ℝ) : E = F / e ↔ F = e * E := by
  rw [eq_div_iff he, mul_comm, eq_comm]

example := jakost (e := 2) (by norm_num) 3 6

/-- Razlaga 2: v točki s poljem E je sila na naboj q enaka q·E; za q > 0 kaže v smer E, za q < 0 nasprotno. Iz sile F₁ na en
naboj e₁ > 0 dobimo silo na vsakega.
trditev: FIZ-SS-2/elektricno-polje#smer-sile
besedilo: »Njena smer je smer sile na **pozitivni** naboj; na negativni naboj deluje sila v nasprotno smer. Ko poznaš $E$, dobiš silo na kateri koli naboj brez nove meritve: $F = eE$.« -/
theorem smer_sile (E : Prostor) (F : ℝ → Prostor) (hF : ∀ q, F q = q • E) :
    (∀ q, 0 < q → SameRay ℝ (F q) E) ∧ (∀ q, q < 0 → SameRay ℝ (F q) (-E)) ∧
      ∀ e₁ q, e₁ ≠ 0 → F q = q • (e₁⁻¹ • F e₁) := by
  refine ⟨fun q hq => ?_, fun q hq => ?_, fun e₁ q he => ?_⟩
  · rw [hF]; exact SameRay.sameRay_pos_smul_left E hq
  · rw [hF, show q • E = (-q) • (-E) by simp]
    exact SameRay.sameRay_pos_smul_left (-E) (by linarith)
  · rw [hF e₁, smul_smul e₁⁻¹, inv_mul_cancel₀ he, one_smul, hF]

example := (smer_sile (EuclideanSpace.single 0 1) (fun q => q • EuclideanSpace.single 0 1) (fun _ => rfl)).1 1 (by norm_num)
example := (smer_sile (EuclideanSpace.single 0 1) (fun q => q • EuclideanSpace.single 0 1) (fun _ => rfl)).2.1 (-1) (by norm_num)
example := (smer_sile (EuclideanSpace.single 0 1) (fun q => q • EuclideanSpace.single 0 1) (fun _ => rfl)).2.2 1 2 (by norm_num)

/-! ## Razlaga 3: točkasti naboj -/

/-- Razlaga 3: Coulombova sila, deljena s poskusnim nabojem q.
trditev: FIZ-SS-2/elektricno-polje#tockasti
besedilo: »$$E = \frac{e}{4\pi\varepsilon_0 r^2}$$« -/
theorem tockasti {ε e q r F E : ℝ} (hq : q ≠ 0) (h : Coulomb ε e q r F) (hE : E = F / q) :
    E = e / (4 * π * ε * r ^ 2) := by
  unfold Coulomb at h
  rw [hE, h, div_right_comm, mul_div_cancel_right₀ _ hq]

example := tockasti (ε := 1) (e := 1) (q := 2) (r := 1) (by norm_num) rfl rfl

/-- pomozno -/
theorem k_meji : 8.985 * 10 ^ 9 < 1 / (4 * π * eps0) ∧ 1 / (4 * π * eps0) < 8.995 * 10 ^ 9 := by
  have h1 := Real.pi_gt_d4
  have h2 := Real.pi_lt_d4
  have hp := Real.pi_pos
  have h0 : 0 < 4 * π * eps0 := by unfold eps0; positivity
  rw [lt_div_iff₀ h0, div_lt_iff₀ h0]
  unfold eps0
  constructor <;> norm_num <;> linarith

/-- Razlaga 3: vrednost konstante in padanje s kvadratom razdalje (c-krat dlje, c²-krat manj).
trditev: FIZ-SS-2/elektricno-polje#konstanta
besedilo: »Kot v Coulombovem zakonu velja $\dfrac{1}{4\pi\varepsilon_0} \approx 9{,}0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$. Jakost pada s kvadratom razdalje.« -/
theorem konstanta : |1 / (4 * π * eps0) - k9| < 0.05 * 10 ^ 9 ∧ ∀ ε e r c, Et ε e (c * r) = Et ε e r / c ^ 2 := by
  refine ⟨?_, Et_krat⟩
  have := k_meji
  rw [abs_lt, show k9 = 9 * 10 ^ 9 by norm_num [k9]]; constructor <;> linarith [this.1, this.2]

/-- Premisli: 1 nAs, jakost na 1 cm je 90 kN/As, na 3 cm 10 kN/As.
trditev: FIZ-SS-2/elektricno-polje#trikrat-dlje
besedilo: »$10\,\mathrm{kN/As}$. Razdalja je trikrat večja, jakost pa pade s kvadratom, torej $9$-krat: $90 : 9 = 10$.« -/
theorem trikrat_dlje : Ek k9 (1 * 10 ^ (-9 : ℤ)) 0.01 = 90 * 1000 ∧ Ek k9 (1 * 10 ^ (-9 : ℤ)) 0.03 = 10 * 1000 ∧
    (∀ k e r, Ek k e (3 * r) = Ek k e r / 9) ∧ (90 / 9 : ℝ) = 10 := by
  refine ⟨by norm_num [Ek, k9], by norm_num [Ek, k9], fun k e r => ?_, by norm_num⟩
  rw [Ek_krat]; norm_num

/-- Razlaga 3, graf: dvakrat dlje četrtina, vrednosti pri 1, 2, 4 in 8 cm.
trditev: FIZ-SS-2/elektricno-polje#cetrtina
besedilo: »Opazi, da je jakost v B vedno natanko četrtina jakosti v A: pri $1\,\mathrm{cm}$ je $90\,\mathrm{kN/As}$ proti $22{,}5\,\mathrm{kN/As}$, pri $4\,\mathrm{cm}$ pa $5{,}6\,\mathrm{kN/As}$ proti $1{,}4\,\mathrm{kN/As}$.« -/
theorem cetrtina : (∀ k e r, Ek k e (2 * r) = Ek k e r / 4) ∧ Ek k9 (1 * 10 ^ (-9 : ℤ)) 0.01 = 90 * 1000 ∧
    Ek k9 (1 * 10 ^ (-9 : ℤ)) 0.02 = 22.5 * 1000 ∧ |Ek k9 (1 * 10 ^ (-9 : ℤ)) 0.04 / 1000 - 5.6| < 0.05 ∧
    |Ek k9 (1 * 10 ^ (-9 : ℤ)) 0.08 / 1000 - 1.4| < 0.05 := by
  refine ⟨fun k e r => ?_, by norm_num [Ek, k9], by norm_num [Ek, k9], by rw [abs_lt]; norm_num [Ek, k9],
    by rw [abs_lt]; norm_num [Ek, k9]⟩
  rw [Ek_krat]; norm_num

/-! ## Razlaga 4: silnice -/

/-- Razlaga 4: krogla s polmerom 2r ima 4-krat večjo površino, zato je pri N silnicah gostota N/(4πr²) (in z njo jakost,
sorazmerna z gostoto) 4-krat manjša; na krogu je razmik med m silnicami 2πr/m le 2-krat večji.
trditev: FIZ-SS-2/elektricno-polje#silnice
besedilo: »Krogla s polmerom $2r$ ima štirikrat večjo površino kot krogla s polmerom $r$, saj površina raste s kvadratom polmera. Na ravninski sliki so puščice na krogu $2r$ le dvakrat bolj narazen. V prostoru pa se razmaknejo v dveh smereh, zato je na kvadratni meter štirikrat manj silnic in polje je štirikrat šibkejše.« -/
theorem silnice (r N m c : ℝ) : 4 * π * (2 * r) ^ 2 = 4 * (4 * π * r ^ 2) ∧ 2 * π * (2 * r) / m = 2 * (2 * π * r / m) ∧
    N / (4 * π * (2 * r) ^ 2) = N / (4 * π * r ^ 2) / 4 ∧
    c * (N / (4 * π * (2 * r) ^ 2)) = c * (N / (4 * π * r ^ 2)) / 4 := by
  have e : 4 * π * (2 * r) ^ 2 = 4 * π * r ^ 2 * 4 := by ring
  refine ⟨by ring, by ring, ?_, ?_⟩
  · rw [e, ← div_div]
  · rw [e, ← div_div, mul_div_assoc]

/-! ## Razlagi 5 in 6: napetost in homogeno polje -/

/-- Razlaga 5: napetost je delo na enoto naboja, torej A = U·e.
trditev: FIZ-SS-2/elektricno-polje#napetost
besedilo: »$$U = \frac{A_e}{e}$$« -/
theorem napetost {e : ℝ} (he : e ≠ 0) (A U : ℝ) : U = A / e ↔ A = U * e := by
  rw [eq_div_iff he, eq_comm]

example := napetost (e := 2) (by norm_num) 6 3

/-- Razlaga 6: stalna sila F = eE na poti d.
trditev: FIZ-SS-2/elektricno-polje#delo-homogeno
besedilo: »Zato je delo $A_e = F d = eEd$. Delimo z $e$:« -/
theorem delo_homogeno {e E d F A : ℝ} (hF : F = e * E) (hA : A = ∫ _x in (0 : ℝ)..d, F) : A = F * d ∧ A = e * E * d := by
  have : A = F * d := by rw [hA, intervalIntegral.integral_const, smul_eq_mul]; ring
  exact ⟨this, by rw [this, hF]⟩

example := delo_homogeno (e := 1) (E := 2) (d := 3) rfl rfl

/-- Razlaga 6: U = A/e z A = ∫eE dx.
trditev: FIZ-SS-2/elektricno-polje#u-ed
besedilo-kratko: ves obrazec U = Ed je v svoji vrstici
besedilo: »$$U = E d$$« -/
theorem u_ed {e E d U : ℝ} (he : e ≠ 0) (hU : U = (∫ _x in (0 : ℝ)..d, e * E) / e) : U = E * d := by
  rw [hU, (delo_homogeno rfl rfl).2]; field_simp

example := u_ed (e := 1) (E := 2) (d := 3) (by norm_num) rfl

/-- Razlaga 6: obrnjena zveza (d > 0).
trditev: FIZ-SS-2/elektricno-polje#e-ud
besedilo: »Od tod $E = \dfrac{U}{d}$« -/
theorem e_ud {d : ℝ} (hd : 0 < d) (U E : ℝ) : U = E * d ↔ E = U / d := by rw [eq_div_iff hd.ne', eq_comm]

example := e_ud (d := 2) (by norm_num) 6 3

/-- Razlaga 6: v homogenem polju točke z enako napetostjo proti P (delo na enoto naboja ⟨E, P − X⟩ je enako); premik po takšni ploskvi je
pravokoten na polje, delo je 0.
trditev: FIZ-SS-2/elektricno-polje#ekvipotencialna
besedilo: »Če naboj premikaš po ekvipotencialni ploskvi, polje ne opravi dela« -/
theorem ekvipotencialna (E P X Y : Prostor) (q : ℝ) (h : delo E (P - X) = delo E (P - Y)) :
    delo (q • E) (Y - X) = 0 ∧ inner ℝ E (Y - X) = 0 := by
  have e : inner ℝ E (Y - X) = 0 := by
    unfold delo at h
    rw [show Y - X = (P - X) - (P - Y) by abel, inner_sub_right, h, sub_self]
  exact ⟨by rw [delo, real_inner_smul_left, e, mul_zero], e⟩

example := ekvipotencialna (EuclideanSpace.single 0 1) 0 0 (EuclideanSpace.single 1 1) 1 (by simp [delo, EuclideanSpace.inner_single_left])

/-- Premisli: razmik s 4 mm na 2 mm pri 12 V; splošno se pri stalni napetosti in pol manjšem razmiku jakost podvoji.
trditev: FIZ-SS-2/elektricno-polje#primaknjeni
besedilo: »Jakost se podvoji, s $3000\,\mathrm{V/m}$ na $6000\,\mathrm{V/m}$. Baterija drži $12\,\mathrm{V}$, ta pa zdaj pade na pol krajši razdalji.« -/
theorem primaknjeni : (12 / 0.004 : ℝ) = 3000 ∧ (12 / 0.002 : ℝ) = 6000 ∧ ∀ U d : ℝ, U / (d / 2) = 2 * (U / d) := by
  refine ⟨by norm_num, by norm_num, fun U d => ?_⟩
  rw [div_div_eq_mul_div]; ring

/-- Razlaga 6, graf: napetost med ploščama pada kot U(1 − x/d), strmina je −U/d; 12 V na 4 mm oziroma 2 mm.
trditev: FIZ-SS-2/elektricno-polje#strmina
besedilo: »jakost skoči s $3{,}00\,\mathrm{kV/m}$ na $6{,}00\,\mathrm{kV/m}$, črta postane dvakrat bolj strma.« -/
theorem strmina : (12 / 0.004 : ℝ) = 3.00 * 1000 ∧ (12 / 0.002 : ℝ) = 6.00 * 1000 ∧ (1 / 0.001 : ℝ) = 1 * 1000 ∧
    ∀ U d x : ℝ, HasDerivAt (fun x => U * (1 - x / d)) (-(U / d)) x := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun U d x => ?_⟩
  have := (((hasDerivAt_id x).div_const d).const_sub 1).const_mul U
  refine this.congr_deriv ?_
  ring

/-! ## Razlaga 7: kondenzator -/

/-- Razlaga 7: meritve 3 V, 6 V, 9 V in 6, 12, 18 nAs; splošno pri stalnem razmerju e/U = C dvakratna napetost da dvakratni naboj.
trditev: FIZ-SS-2/elektricno-polje#razmerje
besedilo: »Pri dvakrat večji napetosti sprejme dvakrat več naboja, kot v razdelku 1 sila. Stalno ostane razmerje, ki mu rečemo **kapaciteta**:« -/
theorem razmerje : (6 / 3 : ℝ) = 2 ∧ (12 / 6 : ℝ) = 2 ∧ (18 / 9 : ℝ) = 2 ∧
    ∀ C U e e' : ℝ, 0 < U → e / U = C → e' / (2 * U) = C → e' = 2 * e := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun C U e e' hU h1 h2 => ?_⟩
  rw [div_eq_iff hU.ne'] at h1
  rw [div_eq_iff (by positivity)] at h2
  rw [h1, h2]; ring

example := razmerje.2.2.2 2 3 6 12 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 7: C = e/U pomeni e = CU.
trditev: FIZ-SS-2/elektricno-polje#kapaciteta
besedilo: »$$C = \frac{e}{U}$$« -/
theorem kapaciteta {U : ℝ} (hU : U ≠ 0) (C e : ℝ) : C = e / U ↔ e = C * U := by rw [eq_div_iff hU, eq_comm]

example := kapaciteta (U := 3) (by norm_num) 2 6

/-- Razlaga 7: jakost, pomnožena s površino krogle, ni odvisna od r ≠ 0.
trditev: FIZ-SS-2/elektricno-polje#pretok
besedilo: »jakost, pomnožena s površino krogle, je $E \cdot 4\pi r^2 = e/\varepsilon_0$, ne glede na $r$« -/
theorem pretok {ε r : ℝ} (hε : 0 < ε) (hr : r ≠ 0) (e : ℝ) : Et ε e r * (4 * π * r ^ 2) = e / ε := by
  have := Real.pi_pos
  unfold Et; field_simp

example := pretok (ε := 1) (r := 2) (by norm_num) (by norm_num) 1

/-- Razlaga 7: e/ε₀ silnic enakomerno po ploščini S.
trditev: FIZ-SS-2/elektricno-polje#jakost-plosce
besedilo: »$$E = \frac{e}{\varepsilon_0 S}$$« -/
theorem jakost_plosce {ε S E e : ℝ} (hS : 0 < S) (h : E * S = e / ε) : E = e / (ε * S) := by
  rw [← div_div, eq_div_iff hS.ne', h]

example := jakost_plosce (ε := 1) (S := 2) (E := 3) (e := 6) (by norm_num) (by norm_num)

/-- Razlaga 7: napetost med ploščama.
trditev: FIZ-SS-2/elektricno-polje#napetost-plosc
besedilo: »Napetost je $U = Ed = \dfrac{e\,d}{\varepsilon_0 S}$« -/
theorem napetost_plosc {ε S d E U e C : ℝ} (hS : 0 < S) (h : Plosci ε S d E U e C) :
    U = E * d ∧ U = e * d / (ε * S) := by
  refine ⟨h.napetost, ?_⟩
  rw [h.napetost, jakost_plosce hS h.silnice]; ring

example := napetost_plosc (by norm_num) (folija 1 (by norm_num))

/-- Razlaga 7: kapaciteta ploščnega kondenzatorja (U ≠ 0, naboj se okrajša).
trditev: FIZ-SS-2/elektricno-polje#kapaciteta-plosc
besedilo: »$$C = \frac{\varepsilon_0 S}{d}$$« -/
theorem kapaciteta_plosc {ε S d E U e C : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Plosci ε S d E U e C) : C = ε * S / d := ((plosci_iff hε hS hd hU).1 h).2.1

example := kapaciteta_plosc (by norm_num [eps0]) (by norm_num) (by norm_num) (by norm_num) (folija 1 (by norm_num))

/-- Razlaga 7: isti naboj e > 0 na večji plošči da manjše polje in napetost, pri isti napetosti U > 0 gre na večjo ploščo več
naboja; isti naboj da pri večjem razmiku večjo napetost in manjšo kapaciteto.
trditev: FIZ-SS-2/elektricno-polje#odvisnost
besedilo: »na večji plošči se isti naboj bolj razredči, polje in napetost sta manjša, zato pri isti napetosti plošča sprejme več naboja. Pri večjem razmiku isti naboj da večjo napetost $U = Ed$, kapaciteta je manjša.« -/
theorem odvisnost {ε d e U S S' : ℝ} (hε : 0 < ε) (hd : 0 < d) (he : 0 < e) (hU : 0 < U) (hS : 0 < S) (hSS : S < S') :
    e / (ε * S') < e / (ε * S) ∧ e * d / (ε * S') < e * d / (ε * S) ∧ ε * S / d * U < ε * S' / d * U ∧
      ∀ d', d < d' → e * d / (ε * S) < e * d' / (ε * S) ∧ ε * S / d' < ε * S / d := by
  have h1 : ε * S < ε * S' := mul_lt_mul_of_pos_left hSS hε
  have h0 : 0 < ε * S := by positivity
  refine ⟨div_lt_div_of_pos_left he h0 h1, div_lt_div_of_pos_left (by positivity) h0 h1,
    mul_lt_mul_of_pos_right (div_lt_div_of_pos_right h1 hd) hU, fun d' hdd => ⟨?_, div_lt_div_of_pos_left h0 hd hdd⟩⟩
  exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hdd he) h0

example := (odvisnost (ε := 1) (d := 1) (e := 1) (U := 1) (S := 1) (S' := 2) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)).2.2.2 2 (by norm_num)

/-- Razlaga 7: delo polnjenja je ploščina pod grafom U(q) = q/C od 0 do e = CU; U(q) enakomerno raste od 0 do U.
trditev: FIZ-SS-2/elektricno-polje#energija
besedilo: »Med polnjenjem napetost enakomerno raste od $0$ do $U$, povprečno je $U/2$. Delo za prenos naboja $e$ je zato $W = e \cdot \tfrac{U}{2} = \tfrac12 CU^2$, kar je ploščina trikotnika pod grafom $U(e)$« -/
theorem energija {C U e W : ℝ} (hC : 0 < C) (he : e = C * U) (hW : W = ∫ q in (0 : ℝ)..e, q / C) :
    0 / C = 0 ∧ e / C = U ∧ (0 + U) / 2 = U / 2 ∧ W = e * (U / 2) ∧ W = 1 / 2 * C * U ^ 2 := by
  have e1 : W = e ^ 2 / 2 / C := by rw [hW, intervalIntegral.integral_div, integral_id]; ring
  have e2 : W = 1 / 2 * C * U ^ 2 := by rw [e1, he]; field_simp
  refine ⟨zero_div _, by rw [he]; field_simp, by ring, ?_, e2⟩
  rw [e2, he]; ring

example := energija (C := 2) (U := 3) (by norm_num) rfl rfl

/-- Razlaga 7: 100 μF pri 300 V.
trditev: FIZ-SS-2/elektricno-polje#bliskavica
besedilo: »Tako hrani $\tfrac12 \cdot 10^{-4}\,\mathrm{F} \cdot (300\,\mathrm{V})^2 = 4{,}5\,\mathrm{J}$« -/
theorem bliskavica {W : ℝ} (hW : W = ∫ q in (0 : ℝ)..(10 ^ (-4 : ℤ) * 300), q / 10 ^ (-4 : ℤ)) :
    (100 * 10 ^ (-6 : ℤ) : ℝ) = 10 ^ (-4 : ℤ) ∧ W = 1 / 2 * 10 ^ (-4 : ℤ) * 300 ^ 2 ∧ W = 4.5 := by
  have := (energija (by positivity) rfl hW).2.2.2.2
  exact ⟨by norm_num, this, by rw [this]; norm_num⟩

example := bliskavica rfl

/-! ## Primer 1 -/

/-- Primer 1, obrazca: jakost iz sile na e, nato sila na e₀ v istem polju.
trditev: FIZ-SS-2/elektricno-polje#p1-obrazca
besedilo: »$E = \dfrac{F}{e}$, nato $F_0 = e_0 E$« -/
theorem p1_obrazca {e e₀ F F₀ E : ℝ} (he : e ≠ 0) (h : F = e * E) (h0 : F₀ = e₀ * E) : E = F / e ∧ F₀ = e₀ * (F / e) := by
  have := (jakost he E F).2 h
  exact ⟨this, by rw [h0, this]⟩

example := p1_obrazca (e := 2) (e₀ := 3) (E := 1) (by norm_num) rfl rfl

/-- Primer 1: jakost.
trditev: FIZ-SS-2/elektricno-polje#p1-jakost
besedilo: »$E = \dfrac{1{,}2 \cdot 10^{-3}\,\mathrm{N}}{4 \cdot 10^{-9}\,\mathrm{As}} = 3 \cdot 10^5\,\mathrm{N/As}$.« -/
theorem p1_jakost (E : ℝ) (h : 1.2 * 10 ^ (-3 : ℤ) = 4 * 10 ^ (-9 : ℤ) * E) :
    E = 1.2 * 10 ^ (-3 : ℤ) / (4 * 10 ^ (-9 : ℤ)) ∧ E = 3 * 10 ^ 5 := by
  have e := (jakost (by norm_num) _ _).2 h
  exact ⟨e, by rw [e]; norm_num⟩

example := p1_jakost (3 * 10 ^ 5) (by norm_num)

/-- Primer 1: velikost sile na elektron v istem polju.
trditev: FIZ-SS-2/elektricno-polje#p1-elektron
besedilo: »$F_0 = 1{,}6 \cdot 10^{-19}\,\mathrm{As} \cdot 3 \cdot 10^5\,\mathrm{N/As} = 4{,}8 \cdot 10^{-14}\,\mathrm{N}$.« -/
theorem p1_elektron (E F₀ : ℝ) (h : 1.2 * 10 ^ (-3 : ℤ) = 4 * 10 ^ (-9 : ℤ) * E) (h0 : F₀ = 1.6 * 10 ^ (-19 : ℤ) * E) :
    F₀ = 1.6 * 10 ^ (-19 : ℤ) * (3 * 10 ^ 5) ∧ F₀ = 4.8 * 10 ^ (-14 : ℤ) := by
  rw [(p1_jakost E h).2] at h0
  exact ⟨h0, by rw [h0]; norm_num⟩

example := p1_elektron (3 * 10 ^ 5) (4.8 * 10 ^ (-14 : ℤ)) (by norm_num) (by norm_num)

/-- Primer 1: na negativen naboj −e₀ (e₀ > 0) deluje sila v nasprotno smer polja.
trditev: FIZ-SS-2/elektricno-polje#p1-smer
besedilo: »Elektron je negativen, zato sila nanj kaže nasprotno od smeri polja.« -/
theorem p1_smer {e₀ : ℝ} (h : 0 < e₀) (E : Prostor) : SameRay ℝ ((-e₀) • E) (-E) :=
  (smer_sile E (fun q => q • E) (fun _ => rfl)).2.1 (-e₀) (by linarith)

example := p1_smer (e₀ := 1) (by norm_num) (EuclideanSpace.single 0 1)

/-- Primer 1: odgovor kot vektorja: |E| = 3·10⁵, sila na elektron −e₀E ima velikost 4,8·10⁻¹⁴ in nasprotno smer.
trditev: FIZ-SS-2/elektricno-polje#p1-odgovor
besedilo: »jakost polja je $3 \cdot 10^5\,\mathrm{N/As}$; na elektron bi delovala sila $4{,}8 \cdot 10^{-14}\,\mathrm{N}$ v nasprotni smeri polja.« -/
theorem p1_odgovor (E : Prostor) (h : ‖(4 * 10 ^ (-9 : ℤ) : ℝ) • E‖ = 1.2 * 10 ^ (-3 : ℤ)) :
    ‖E‖ = 3 * 10 ^ 5 ∧ ‖(-(1.6 * 10 ^ (-19 : ℤ)) : ℝ) • E‖ = 4.8 * 10 ^ (-14 : ℤ) ∧
      SameRay ℝ ((-(1.6 * 10 ^ (-19 : ℤ)) : ℝ) • E) (-E) := by
  rw [norm_smul, Real.norm_of_nonneg (by norm_num)] at h
  have e := (p1_jakost ‖E‖ h.symm).2
  refine ⟨e, ?_, p1_smer (by norm_num) E⟩
  rw [neg_smul, norm_neg, norm_smul, Real.norm_of_nonneg (by norm_num), e]; norm_num

example := p1_odgovor (EuclideanSpace.single 0 (3 * 10 ^ 5))
  (by rw [norm_smul, PiLp.norm_single]; norm_num)

/-! ## Primer 2 -/

/-- Primer 2: homogeno polje, 1,5 km.
trditev: FIZ-SS-2/elektricno-polje#p2-jakost
besedilo: »jakost dobimo kot napetost na meter: $E = \dfrac{3 \cdot 10^7\,\mathrm{V}}{1500\,\mathrm{m}} = 2 \cdot 10^4\,\mathrm{V/m}$.« -/
theorem p2_jakost (E : ℝ) : 3 * 10 ^ 7 = E * 1500 ↔ E = 2 * 10 ^ 4 := by constructor <;> intro h <;> linarith

/-- Primer 2: razmerje s prebojno jakostjo.
trditev: FIZ-SS-2/elektricno-polje#p2-razmerje
besedilo: »Primerjamo s prebojno jakostjo: $\dfrac{3 \cdot 10^6}{2 \cdot 10^4} = 150$.« -/
theorem p2_razmerje : (3 * 10 ^ 6 / (2 * 10 ^ 4) : ℝ) = 150 := by norm_num

/-- Primer 2: povprečno polje.
trditev: FIZ-SS-2/elektricno-polje#p2-presibko
besedilo: »Povprečno polje je torej $150$-krat prešibko za preboj.« -/
theorem p2_presibko (E : ℝ) (h : 3 * 10 ^ 7 = E * 1500) : 3 * 10 ^ 6 = 150 * E := by
  rw [(p2_jakost E).1 h]; norm_num

example := p2_presibko (2 * 10 ^ 4) (by norm_num)

/-- Primer 2: odgovor.
trditev: FIZ-SS-2/elektricno-polje#p2-odgovor
besedilo: »jakost polja je $2 \cdot 10^4\,\mathrm{V/m}$, kar je $150$-krat manj od prebojne.« -/
theorem p2_odgovor (E : ℝ) (h : 3 * 10 ^ 7 = E * 1500) : E = 2 * 10 ^ 4 ∧ E = 3 * 10 ^ 6 / 150 := by
  have := (p2_jakost E).1 h
  exact ⟨this, by rw [this]; norm_num⟩

example := p2_odgovor (2 * 10 ^ 4) (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3, obrazci.
trditev: FIZ-SS-2/elektricno-polje#p3-obrazci
besedilo: »$C = \dfrac{\varepsilon_0 S}{d}$, izraženo $d = \dfrac{\varepsilon_0 S}{C}$; nato $e = C U$ in $E = \dfrac{U}{d}$« -/
theorem p3_obrazci {ε S d E U e C : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0) (h : Plosci ε S d E U e C) :
    C = ε * S / d ∧ d = ε * S / C ∧ e = C * U ∧ E = U / d := by
  obtain ⟨a, b, c⟩ := (plosci_iff hε hS hd hU).1 h
  refine ⟨b, ?_, c, a⟩
  rw [b]; field_simp

example := p3_obrazci (by norm_num [eps0]) (by norm_num) (by norm_num) (by norm_num) (folija 1 (by norm_num))

/-- Primer 3: obrnjena enačba za kapaciteto.
trditev: FIZ-SS-2/elektricno-polje#p3-obrni
besedilo: »enačbo za kapaciteto obrnemo: $d = \dfrac{\varepsilon_0 S}{C}$.« -/
theorem p3_obrni {C d : ℝ} (hC : 0 < C) (hd : 0 < d) (ε S : ℝ) : C = ε * S / d ↔ d = ε * S / C := by
  rw [eq_div_iff hd.ne', eq_div_iff hC.ne', mul_comm]

example := p3_obrni (C := 1) (d := 2) (by norm_num) (by norm_num) 1 2

/-- Primer 3: razmik za 1 nF.
trditev: FIZ-SS-2/elektricno-polje#p3-razmik
besedilo: »$d = \dfrac{8{,}85 \cdot 10^{-12} \cdot 0{,}5}{1 \cdot 10^{-9}}\,\mathrm{m} \approx 4{,}4 \cdot 10^{-3}\,\mathrm{m}$, torej približno $4{,}4\,\mathrm{mm}$.« -/
theorem p3_razmik {d : ℝ} (hd : 0 < d) (h : 1 * 10 ^ (-9 : ℤ) = eps0 * 0.5 / d) :
    d = 8.85 * 10 ^ (-12 : ℤ) * 0.5 / (1 * 10 ^ (-9 : ℤ)) ∧ |d - 4.4 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) ∧
      |1000 * d - 4.4| < 0.05 := by
  have e : d = 8.85 * 10 ^ (-12 : ℤ) * 0.5 / (1 * 10 ^ (-9 : ℤ)) := (p3_obrni (by norm_num) hd _ _).1 h
  refine ⟨e, ?_, ?_⟩ <;> rw [e, abs_lt] <;> norm_num

example := p3_razmik (d := 0.004425) (by norm_num) (by norm_num [eps0])

/-- Primer 3: naboj.
trditev: FIZ-SS-2/elektricno-polje#p3-naboj
besedilo: »Naboj sledi iz definicije kapacitete: $e = 1 \cdot 10^{-9}\,\mathrm{F} \cdot 9\,\mathrm{V} = 9 \cdot 10^{-9}\,\mathrm{As}$.« -/
theorem p3_naboj {S d E e : ℝ} (h : Plosci eps0 S d E 9 e (1 * 10 ^ (-9 : ℤ))) :
    e = 1 * 10 ^ (-9 : ℤ) * 9 ∧ e = 9 * 10 ^ (-9 : ℤ) :=
  ⟨h.kapaciteta, by rw [h.kapaciteta]; norm_num⟩

/-- Kondenzator iz obloženih plošč pri razmiku 4,425 mm.
pomozno -/
theorem folija1 : Plosci eps0 0.5 0.004425 (9 / 0.004425) 9 (9 * 10 ^ (-9 : ℤ)) (1 * 10 ^ (-9 : ℤ)) := by
  constructor <;> norm_num [eps0]

example := p3_naboj folija1

/-- Primer 3: polje pred spremembo, iz zaokroženega in iz natančnega razmika.
trditev: FIZ-SS-2/elektricno-polje#p3-polje
besedilo: »Polje pred spremembo: $E = \dfrac{9\,\mathrm{V}}{4{,}4 \cdot 10^{-3}\,\mathrm{m}} \approx 2 \cdot 10^3\,\mathrm{V/m}$.« -/
theorem p3_polje : |(9 / (4.4 * 10 ^ (-3 : ℤ)) : ℝ) - 2 * 10 ^ 3| < 0.5 * 10 ^ 3 ∧
    |(9 / 0.004425 : ℝ) - 2 * 10 ^ 3| < 0.5 * 10 ^ 3 := by constructor <;> rw [abs_lt] <;> norm_num

/-- Primer 3: razmik d → d/2 pri 9 V; iz 1 nF nastane 2 nF.
trditev: FIZ-SS-2/elektricno-polje#p3-pol
besedilo: »Pri pol krajšem razmiku se kapaciteta podvoji na $2\,\mathrm{nF}$, napetost pa ostane $9\,\mathrm{V}$, ker jo drži baterija. Zato $e = 2 \cdot 10^{-9}\,\mathrm{F} \cdot 9\,\mathrm{V} = 18 \cdot 10^{-9}\,\mathrm{As}$, baterija dovede še $9\,\mathrm{nAs}$.« -/
theorem p3_pol {S d E e E' e' C' : ℝ} (hS : 0 < S) (hd : 0 < d) (h : Plosci eps0 S d E 9 e (1 * 10 ^ (-9 : ℤ)))
    (h' : Plosci eps0 S (d / 2) E' 9 e' C') :
    C' = 2 * 10 ^ (-9 : ℤ) ∧ e' = 18 * 10 ^ (-9 : ℤ) ∧ e' - e = 9 * 10 ^ (-9 : ℤ) := by
  have h0 : (0 : ℝ) < eps0 := by norm_num [eps0]
  have a := kapaciteta_plosc h0 hS hd (by norm_num) h
  have b := kapaciteta_plosc h0 hS (half_pos hd) (by norm_num) h'
  have c : C' = 2 * 10 ^ (-9 : ℤ) := by
    rw [b, div_div_eq_mul_div, mul_comm (eps0 * S) 2, mul_div_assoc, ← a]; norm_num
  have f : e' = 18 * 10 ^ (-9 : ℤ) := by rw [h'.kapaciteta, c]; norm_num
  exact ⟨c, f, by rw [f, (p3_naboj h).2]; norm_num⟩

/-- Isti kondenzator s pol krajšim razmikom.
pomozno -/
theorem folija2 : Plosci eps0 0.5 (0.004425 / 2) (18 / 0.004425) 9 (18 * 10 ^ (-9 : ℤ)) (2 * 10 ^ (-9 : ℤ)) := by
  constructor <;> norm_num [eps0]

example := p3_pol (by norm_num) (by norm_num) folija1 folija2

/-- Primer 3: jakost po spremembi.
trditev: FIZ-SS-2/elektricno-polje#p3-jakost
besedilo: »Ista napetost na pol krajši razdalji: jakost se podvoji na približno $4 \cdot 10^3\,\mathrm{V/m}$.« -/
theorem p3_jakost : (∀ U d : ℝ, U / (d / 2) = 2 * (U / d)) ∧ |(9 / (0.004425 / 2) : ℝ) - 4 * 10 ^ 3| < 0.5 * 10 ^ 3 :=
  ⟨primaknjeni.2.2, by rw [abs_lt]; norm_num⟩

/-- Primer 3: odgovor.
trditev: FIZ-SS-2/elektricno-polje#p3-odgovor
besedilo: »razmik je približno $4{,}4\,\mathrm{mm}$, naboj na vsaki oblogi $9\,\mathrm{nAs}$ (nasprotnih predznakov). Pri pol krajšem razmiku se naboj in jakost podvojita.« -/
theorem p3_odgovor {d E e E' e' C' : ℝ} (hd : 0 < d) (h : Plosci eps0 0.5 d E 9 e (1 * 10 ^ (-9 : ℤ)))
    (h' : Plosci eps0 0.5 (d / 2) E' 9 e' C') :
    |1000 * d - 4.4| < 0.05 ∧ e = 9 * 10 ^ (-9 : ℤ) ∧ e' = 2 * e ∧ E' = 2 * E := by
  have h0 : (0 : ℝ) < eps0 := by norm_num [eps0]
  have a := p3_pol (by norm_num) hd h h'
  refine ⟨(p3_razmik hd (kapaciteta_plosc h0 (by norm_num) hd (by norm_num) h)).2.2, (p3_naboj h).2, ?_, ?_⟩
  · rw [a.2.1, (p3_naboj h).2]; norm_num
  · rw [((plosci_iff h0 (by norm_num) hd (by norm_num)).1 h).1,
      ((plosci_iff h0 (by norm_num) (half_pos hd) (by norm_num)).1 h').1, primaknjeni.2.2]

example := p3_odgovor (by norm_num) folija1 folija2

/-! ## Primer 4 -/

/-- Primer 4, obrazec: razdalja iz jakosti (e, E, ε₀ > 0).
trditev: FIZ-SS-2/elektricno-polje#p4-obrazec
besedilo: »$E = \dfrac{e}{4\pi\varepsilon_0 r^2}$, izraženo $r = \sqrt{\dfrac{e}{4\pi\varepsilon_0 E}}$« -/
theorem p4_obrazec {ε e E r : ℝ} (hε : 0 < ε) (he : 0 < e) (hE : 0 < E) (hr : 0 < r) :
    E = e / (4 * π * ε * r ^ 2) ↔ r = √(e / (4 * π * ε * E)) := by
  have := Real.pi_pos
  rw [eq_comm (a := r), Real.sqrt_eq_iff_mul_self_eq (by positivity) hr.le, eq_div_iff (by positivity),
    div_eq_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := p4_obrazec (ε := 1) (e := 1) (E := 1) (r := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4: izražen r².
trditev: FIZ-SS-2/elektricno-polje#p4-kvadrat
besedilo: »Neznanka je razdalja, zato enačbo pomnožimo z $r^2$ in delimo z $E$: $r^2 = \dfrac{e}{4\pi\varepsilon_0 E}$.« -/
theorem p4_kvadrat {ε e E r : ℝ} (hε : 0 < ε) (hE : 0 < E) (hr : 0 < r) :
    E = e / (4 * π * ε * r ^ 2) ↔ r ^ 2 = e / (4 * π * ε * E) := by
  have := Real.pi_pos
  rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := p4_kvadrat (ε := 1) (e := 1) (E := 1) (r := 1) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4: razdalja od 8 nAs, kjer je jakost 800 N/As.
trditev: FIZ-SS-2/elektricno-polje#p4-izid
besedilo: »$r^2 = \dfrac{9{,}0 \cdot 10^9 \cdot 8 \cdot 10^{-9}}{800}\,\mathrm{m^2} = 0{,}09\,\mathrm{m^2}$, zato $r = 0{,}3\,\mathrm{m} = 30\,\mathrm{cm}$.« -/
theorem p4_izid (r : ℝ) (hr : 0 < r) (h : 800 = Ek k9 (8 * 10 ^ (-9 : ℤ)) r) :
    r ^ 2 = 9.0 * 10 ^ 9 * (8 * 10 ^ (-9 : ℤ)) / 800 ∧ r ^ 2 = 0.09 ∧ r = 0.3 ∧ 100 * r = 30 := by
  unfold Ek k9 at h
  rw [eq_div_iff (by positivity)] at h
  norm_num at h
  have e : r ^ 2 = 0.09 := by linarith
  have f : r = 0.3 := by
    refine (pow_left_inj₀ hr.le (by norm_num) (two_ne_zero)).1 ?_
    rw [e]; norm_num
  exact ⟨by rw [e]; norm_num, e, f, by rw [f]; norm_num⟩

example := p4_izid 0.3 (by norm_num) (by norm_num [Ek, k9])

/-! ## Pogoste napake -/

/-- Pogoste napake: c-krat večji poskusni naboj čuti c-krat večjo silo, količnik ostane.
trditev: FIZ-SS-2/elektricno-polje#napaka-naboj
besedilo: »Toda v $E = F/e$ se sila poveča natanko tolikokrat kot naboj, zato količnik ostane.« -/
theorem napaka_naboj {ε e q r F F' c : ℝ} (hc : c ≠ 0) (h : Coulomb ε e q r F) (h' : Coulomb ε e (c * q) r F') :
    F' = c * F ∧ F' / (c * q) = F / q := by
  unfold Coulomb at h h'
  have a : F' = c * F := by rw [h, h']; ring
  exact ⟨a, by rw [a, mul_div_mul_left _ _ hc]⟩

example := napaka_naboj (ε := 1) (e := 1) (q := 1) (r := 1) (c := 2) (by norm_num) rfl rfl

/-- Pogoste napake: dvakrat dlje je štirikrat (in ne dvakrat) šibkejše, ko naboj ni 0.
trditev: FIZ-SS-2/elektricno-polje#napaka-kvadrat
besedilo: »Pri točkastem naboju je $r$ v imenovalcu na kvadrat, zato je polje dvakrat dlje štirikrat šibkejše.« -/
theorem napaka_kvadrat {ε e r : ℝ} (hε : 0 < ε) (he : e ≠ 0) (hr : 0 < r) :
    Et ε e (2 * r) = Et ε e r / 4 ∧ Et ε e (2 * r) ≠ Et ε e r / 2 := by
  have a : Et ε e (2 * r) = Et ε e r / 4 := by rw [Et_krat]; norm_num
  have := Real.pi_pos
  have b : Et ε e r ≠ 0 := by unfold Et; positivity
  refine ⟨a, fun h => b ?_⟩
  linarith

example := napaka_kvadrat (ε := 1) (e := 1) (r := 1) (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake: ista napetost U > 0 na daljši razdalji da šibkejše polje; E = U/d.
trditev: FIZ-SS-2/elektricno-polje#napaka-ud
besedilo: »ista napetost na daljši razdalji da šibkejše polje, kot ista višinska razlika na daljši poti blažji klanec. Pravilno je $E = U/d$« -/
theorem napaka_ud {U d d' E E' : ℝ} (hU : 0 < U) (hd : 0 < d) (hdd : d < d') (h : U = E * d) (h' : U = E' * d') :
    E' < E ∧ E = U / d ∧ E' = U / d' := by
  have a := (e_ud hd U E).1 h
  have b := (e_ud (hd.trans hdd) U E').1 h'
  exact ⟨by rw [a, b]; exact div_lt_div_of_pos_left hU hd hdd, a, b⟩

example := napaka_ud (U := 2) (d := 1) (d' := 2) (E := 2) (E' := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Pogoste napake: kapaciteta istih plošč je pri vseh napetostih U, U' ≠ 0 enaka; e in U se povečata enakokrat.
trditev: FIZ-SS-2/elektricno-polje#napaka-kapaciteta
besedilo: »Naboj in napetost se povečata enakokrat, zato $C = e/U$ ostane enak. Kapaciteto spremeniš le z drugačno ploščino ali razmikom plošč.« -/
theorem napaka_kapaciteta {ε S d E U e C E' U' e' C' : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0) (hU' : U' ≠ 0)
    (h : Plosci ε S d E U e C) (h' : Plosci ε S d E' U' e' C') :
    C = C' ∧ e' / e = U' / U ∧ C = ε * S / d := by
  have a := kapaciteta_plosc hε hS hd hU h
  have b := kapaciteta_plosc hε hS hd hU' h'
  have hC : C ≠ 0 := by rw [a]; positivity
  refine ⟨by rw [a, b], ?_, a⟩
  rw [h.kapaciteta, h'.kapaciteta, b, ← a, mul_div_mul_left _ _ hC]

example := napaka_kapaciteta (ε := 1) (S := 1) (d := 1) (E := 1) (U := 1) (e := 1) (C := 1) (E' := 2) (U' := 2) (e' := 2)
  (C' := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by constructor <;> norm_num)
  (by constructor <;> norm_num)

/-! ## Povzetek -/

/-- Povzetek: jakost je sila na enoto naboja, za pozitivni naboj v smeri sile, enaka za vse poskusne naboje.
trditev: FIZ-SS-2/elektricno-polje#povzetek-jakost
besedilo: »Smer je smer sile na pozitivni naboj. Ni odvisna od poskusnega naboja.« -/
theorem povzetek_jakost (E : Prostor) (F : ℝ → Prostor) (hF : ∀ q, F q = q • E) :
    (∀ q, 0 < q → SameRay ℝ (F q) E) ∧ ∀ q, q ≠ 0 → q⁻¹ • F q = E := by
  refine ⟨(smer_sile E F hF).1, fun q hq => ?_⟩
  rw [hF, smul_smul, inv_mul_cancel₀ hq, one_smul]

example := (povzetek_jakost (EuclideanSpace.single 0 1) (fun q => q • EuclideanSpace.single 0 1) (fun _ => rfl)).2 1 (by norm_num)
example := (povzetek_jakost (EuclideanSpace.single 0 1) (fun q => q • EuclideanSpace.single 0 1) (fun _ => rfl)).1 1 (by norm_num)

/-- Povzetek: točkasti naboj.
trditev: FIZ-SS-2/elektricno-polje#povzetek-tockasti
besedilo: »Točkasti naboj: $E = \dfrac{e}{4\pi\varepsilon_0 r^2}$; dvakrat dlje je polje štirikrat šibkejše.« -/
theorem povzetek_tockasti {ε e q r F : ℝ} (hq : q ≠ 0) (h : Coulomb ε e q r F) :
    F / q = e / (4 * π * ε * r ^ 2) ∧ Et ε e (2 * r) = Et ε e r / 4 :=
  ⟨tockasti hq h rfl, by rw [Et_krat]; norm_num⟩

example := povzetek_tockasti (ε := 1) (e := 1) (q := 2) (r := 1) (by norm_num) rfl

/-- Povzetek: napetost kot delo na enoto naboja v homogenem polju E vzdolž premika s; ni odvisna od naboja.
trditev: FIZ-SS-2/elektricno-polje#povzetek-napetost
besedilo: »Napetost med dvema točkama je delo električne sile na enoto naboja: $U = \dfrac{A_e}{e}$« -/
theorem povzetek_napetost (E s : Prostor) {e : ℝ} (he : e ≠ 0) : delo (e • E) s / e = delo E s := by
  rw [delo, delo, real_inner_smul_left, mul_div_cancel_left₀ _ he]

example := povzetek_napetost (EuclideanSpace.single 0 2) (EuclideanSpace.single 0 3) (e := 1) (by norm_num)

/-- Povzetek: U = Ed in pravokotnost ekvipotencialnih ploskev (premik med točkama z enako napetostjo proti P).
trditev: FIZ-SS-2/elektricno-polje#povzetek-homogeno
besedilo: »Homogeno polje med ploščama: $U = E d$. Ekvipotencialne ploskve so pravokotne na silnice.« -/
theorem povzetek_homogeno {e E d U : ℝ} (he : e ≠ 0) (hU : U = (∫ _x in (0 : ℝ)..d, e * E) / e) (Ev P X Y : Prostor)
    (h : delo Ev (P - X) = delo Ev (P - Y)) : U = E * d ∧ inner ℝ Ev (Y - X) = 0 :=
  ⟨u_ed he hU, (ekvipotencialna Ev P X Y 1 h).2⟩

example := povzetek_homogeno (e := 1) (E := 2) (d := 3) (by norm_num) rfl (EuclideanSpace.single 0 1) 0 0 (EuclideanSpace.single 1 1)
  (by simp [delo, EuclideanSpace.inner_single_left])

/-- Povzetek: kapaciteta ploščnega kondenzatorja z ε₀ iz lekcije, enaka za vsako napetost U ≠ 0.
trditev: FIZ-SS-2/elektricno-polje#povzetek-kapaciteta
besedilo: »Kapaciteta $C = \dfrac{e}{U}$, enota $\mathrm{F}$; ploščni kondenzator $C = \dfrac{\varepsilon_0 S}{d}$, $\varepsilon_0 = 8{,}85 \cdot 10^{-12}\,\mathrm{As/(V\,m)}$. Kapaciteta ni odvisna od napetosti.« -/
theorem povzetek_kapaciteta {S d : ℝ} (hS : 0 < S) (hd : 0 < d) (E U e C : ℝ) (hU : U ≠ 0) (h : Plosci eps0 S d E U e C) :
    C = e / U ∧ C = 8.85 * 10 ^ (-12 : ℤ) * S / d :=
  ⟨(kapaciteta hU C e).2 h.kapaciteta, kapaciteta_plosc (by norm_num [eps0]) hS hd hU h⟩

example := povzetek_kapaciteta (by norm_num) (by norm_num) _ _ _ _ (by norm_num) folija1

/-! ## Drugače -/

/-- Zgodba: plastnice 12, 9, 6, 3, 0 V so v homogenem polju (napetost proti negativni plošči E·(d − x)) enako razmaknjene,
vsakih 1,5 cm; E = 200 V/m.
trditev: FIZ-SS-2/elektricno-polje#plusek-karta
besedilo: »Med ploščama so enako razmaknjene, ker je polje homogeno. Jakost je povsod $E = \dfrac{12\,\mathrm{V}}{0{,}06\,\mathrm{m}} = 200\,\mathrm{V/m}$.« -/
theorem plusek_karta (E : ℝ) (h : 12 = E * 0.06) : E = 12 / 0.06 ∧ E = 200 ∧
    ∀ x U, U = E * (0.06 - x) → (x = 0 ↔ U = 12) ∧ (x = 0.015 ↔ U = 9) ∧ (x = 0.03 ↔ U = 6) ∧ (x = 0.045 ↔ U = 3) ∧
      (x = 0.06 ↔ U = 0) := by
  have e : E = 200 := by linarith
  refine ⟨by rw [e]; norm_num, e, fun x U hU => ?_⟩
  rw [hU, e]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

example := (plusek_karta 200 (by norm_num)).2.2 0 12 (by norm_num)

/-- Zgodba: delo polja od plošče do plošče, A = eU.
trditev: FIZ-SS-2/elektricno-polje#plusek-delo
besedilo: »Pri tem polje opravi delo $A_e = 1 \cdot 10^{-9}\,\mathrm{As} \cdot 12\,\mathrm{V} = 1{,}2 \cdot 10^{-8}\,\mathrm{J}$.« -/
theorem plusek_delo (A : ℝ) (h : 12 = A / (1 * 10 ^ (-9 : ℤ))) :
    A = 1 * 10 ^ (-9 : ℤ) * 12 ∧ A = 1.2 * 10 ^ (-8 : ℤ) := by
  have e := (napetost (by norm_num) A 12).1 h
  exact ⟨by rw [e]; norm_num, by rw [e]; norm_num⟩

example := plusek_delo (1.2 * 10 ^ (-8 : ℤ)) (by norm_num)

/-- Zgodba: dvakratni naboj → dvakratna sila in delo, jakost F/e in napetost A/e isti.
trditev: FIZ-SS-2/elektricno-polje#dvojcek
besedilo: »Nanj deluje dvakrat večja sila in polje opravi dvakrat več dela. Karta pa je zanj čisto enaka: ista jakost $200\,\mathrm{V/m}$, ista napetost $12\,\mathrm{V}$.« -/
theorem dvojcek {e E d : ℝ} (he : e ≠ 0) (hE : E = 200) (hU : E * d = 12) :
    2 * e * E = 2 * (e * E) ∧ 2 * e * E * d = 2 * (e * E * d) ∧ e * E / e = 200 ∧ 2 * e * E / (2 * e) = 200 ∧
      e * E * d / e = 12 ∧ 2 * e * E * d / (2 * e) = 12 := by
  refine ⟨by ring, by ring, ?_, ?_, ?_, ?_⟩
  · rw [mul_div_cancel_left₀ _ he, hE]
  · rw [mul_div_cancel_left₀ _ (mul_ne_zero two_ne_zero he), hE]
  · rw [mul_assoc, mul_div_cancel_left₀ _ he, hU]
  · rw [mul_assoc (2 * e), mul_div_cancel_left₀ _ (mul_ne_zero two_ne_zero he), hU]

example := dvojcek (e := 1) (E := 200) (d := 0.06) (by norm_num) rfl (by norm_num)

/-- Korak za korakom: jakost pri 100 V in 2 mm.
trditev: FIZ-SS-2/elektricno-polje#korak-jakost
besedilo: »Jakost polja: $E = \dfrac{100\,\mathrm{V}}{0{,}002\,\mathrm{m}} = 5 \cdot 10^4\,\mathrm{V/m}$.« -/
theorem korak_jakost (E : ℝ) : 100 = E * 0.002 ↔ E = 100 / 0.002 ∧ E = 5 * 10 ^ 4 := by
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨-, h⟩; rw [h]; norm_num

/-- Korak za korakom: kapaciteta.
trditev: FIZ-SS-2/elektricno-polje#korak-kapaciteta
besedilo: »Kapaciteta: $C = \dfrac{8{,}85 \cdot 10^{-12} \cdot 0{,}01}{0{,}002}\,\mathrm{F} = 4{,}425 \cdot 10^{-11}\,\mathrm{F}$, to je približno $44\,\mathrm{pF}$.« -/
theorem korak_kapaciteta {E e C : ℝ} (h : Plosci eps0 0.01 0.002 E 100 e C) :
    C = 8.85 * 10 ^ (-12 : ℤ) * 0.01 / 0.002 ∧ C = 4.425 * 10 ^ (-11 : ℤ) ∧ |C / 10 ^ (-12 : ℤ) - 44| < 0.5 := by
  have a := kapaciteta_plosc (by norm_num [eps0]) (by norm_num) (by norm_num) (by norm_num) h
  have b : C = 4.425 * 10 ^ (-11 : ℤ) := by rw [a]; norm_num [eps0]
  exact ⟨a, b, by rw [b, abs_lt]; norm_num⟩

/-- Ploščni kondenzator 0,01 m², 2 mm, 100 V.
pomozno -/
theorem korak : Plosci eps0 0.01 0.002 50000 100 (4.425 * 10 ^ (-9 : ℤ)) (4.425 * 10 ^ (-11 : ℤ)) := by
  constructor <;> norm_num [eps0]

example := korak_kapaciteta korak

/-- Korak za korakom: naboj.
trditev: FIZ-SS-2/elektricno-polje#korak-naboj
besedilo: »Naboj na plošči: $e = 4{,}425 \cdot 10^{-11}\,\mathrm{F} \cdot 100\,\mathrm{V} \approx 4{,}4 \cdot 10^{-9}\,\mathrm{As}$.« -/
theorem korak_naboj {E e C : ℝ} (h : Plosci eps0 0.01 0.002 E 100 e C) :
    e = 4.425 * 10 ^ (-11 : ℤ) * 100 ∧ |e - 4.4 * 10 ^ (-9 : ℤ)| < 0.05 * 10 ^ (-9 : ℤ) := by
  have b : e = 4.425 * 10 ^ (-11 : ℤ) * 100 := by rw [h.kapaciteta, (korak_kapaciteta h).2.1]
  exact ⟨b, by rw [b, abs_lt]; norm_num⟩

example := korak_naboj korak

/-- Korak za korakom: sila na 1 nAs v polju E(x) = 5·10⁴ na vsakem mestu x.
trditev: FIZ-SS-2/elektricno-polje#korak-sila
besedilo: »Sila na poskusni naboj $1\,\mathrm{nAs}$ med ploščama: $F = 1 \cdot 10^{-9}\,\mathrm{As} \cdot 5 \cdot 10^4\,\mathrm{V/m} = 5 \cdot 10^{-5}\,\mathrm{N}$, povsod enaka, ker je polje homogeno.« -/
theorem korak_sila (E F : ℝ → ℝ) (hE : ∀ x, E x = 5 * 10 ^ 4) (hF : ∀ x, F x = 1 * 10 ^ (-9 : ℤ) * E x) :
    ∀ x, F x = 5 * 10 ^ (-5 : ℤ) := fun x => by rw [hF, hE]; norm_num

example := korak_sila (fun _ => 5 * 10 ^ 4) (fun _ => 1 * 10 ^ (-9 : ℤ) * (5 * 10 ^ 4)) (fun _ => rfl) (fun _ => rfl)

/-- Korak za korakom: razmik 2d pri isti napetosti U ≠ 0.
trditev: FIZ-SS-2/elektricno-polje#korak-preizkus
besedilo: »Preizkus: če razmik podvojiš pri isti napetosti, se jakost, kapaciteta in naboj razpolovijo.« -/
theorem korak_preizkus {ε S d E U e C E' e' C' : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Plosci ε S d E U e C) (h' : Plosci ε S (2 * d) E' U e' C') : E' = E / 2 ∧ C' = C / 2 ∧ e' = e / 2 := by
  obtain ⟨a, b, c⟩ := (plosci_iff hε hS hd hU).1 h
  obtain ⟨a', b', c'⟩ := (plosci_iff hε hS (by positivity) hU).1 h'
  have f : C' = C / 2 := by rw [b, b']; field_simp
  refine ⟨by rw [a, a']; field_simp, f, by rw [c, c', f]; ring⟩

example := korak_preizkus (ε := 1) (S := 1) (d := 1) (E := 2) (U := 2) (e := 2) (C := 1) (E' := 1) (e' := 1) (C' := 1 / 2)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by constructor <;> norm_num) (by constructor <;> norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: sila eE raste z nabojem, pri e = 0 je 0.
trditev: FIZ-SS-2/elektricno-polje#kviz1-sila
besedilo: »Sila je odvisna od naboja telesa, $F = eE$. Na telo brez naboja ($e = 0$) sila $eE$ ne deluje.« -/
theorem kviz1_sila {E : ℝ} (hE : 0 < E) (e : ℝ) : 0 * E = 0 ∧ (e * E = 0 ↔ e = 0) ∧ ∀ e', e < e' → e * E < e' * E :=
  ⟨zero_mul _, by rw [mul_eq_zero, or_iff_left hE.ne'], fun _ h => mul_lt_mul_of_pos_right h hE⟩

example := (kviz1_sila (E := 2 * 10 ^ 4) (by norm_num) 1).2.2 2 (by norm_num)

/-- Preveri se 1: v istem polju E > 0 je napetost Ed odvisna od razdalje, jakost je U/d.
trditev: FIZ-SS-2/elektricno-polje#kviz1-napetost
besedilo: »Napetost je med dvema točkama in je odvisna še od razdalje, $U = Ed$. Jakost je napetost na meter.« -/
theorem kviz1_napetost {E d d' : ℝ} (hE : 0 < E) (hd : 0 < d) (h : d < d') : E * d < E * d' ∧ E * d / d = E :=
  ⟨mul_lt_mul_of_pos_left h hE, mul_div_cancel_right₀ _ hd.ne'⟩

example := kviz1_napetost (E := 1) (d := 1) (d' := 2) (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 1: iz sile F₁ na e₁ sledi sila na vsak naboj e v isti točki (Coulombov zakon za vir Q).
trditev: FIZ-SS-2/elektricno-polje#kviz1
besedilo: »Jakost polja je sila na enoto naboja, $E = F/e$. Je lastnost točke: kateri koli naboj $e$ bi tam čutil silo $eE$.« -/
theorem kviz1 {ε Q r e₁ F₁ E : ℝ} (he : e₁ ≠ 0) (h1 : Coulomb ε Q e₁ r F₁) (hE : E = F₁ / e₁) (e F : ℝ)
    (h : Coulomb ε Q e r F) : F = e * E := by
  rw [tockasti he h1 hE]; unfold Coulomb at h; rw [h]; ring

example := kviz1 (ε := 1) (Q := 1) (r := 1) (e₁ := 1) (by norm_num) rfl rfl 2 _ rfl

/-- Preveri se 2: kapacitete v enotah ε₀S/d; vrstni red 2S/d, 4S/(3d), S/d, S/(2d).
trditev: FIZ-SS-2/elektricno-polje#kviz2
besedilo: »$C = \dfrac{\varepsilon_0 S}{d}$, zato primerjaš količnik ploščine in razmika: $2$; $1{,}33$; $1$ in $0{,}5$ (v enotah $\varepsilon_0 S/d$). Večja ploščina kapaciteto poveča, večji razmik jo zmanjša.« -/
theorem kviz2 {ε S d : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) :
    ε * (2 * S) / d = 2 * (ε * S / d) ∧ ε * (4 * S) / (3 * d) = 4 / 3 * (ε * S / d) ∧ |(4 / 3 : ℝ) - 1.33| < 0.005 ∧
      ε * S / (2 * d) = 0.5 * (ε * S / d) ∧ ε * S / (2 * d) < ε * S / d ∧ ε * S / d < ε * (4 * S) / (3 * d) ∧
      ε * (4 * S) / (3 * d) < ε * (2 * S) / d ∧
      (∀ S', S < S' → ε * S / d < ε * S' / d) ∧ ∀ d', d < d' → ε * S / d' < ε * S / d := by
  have hp : 0 < ε * S / d := by positivity
  have a : ε * (2 * S) / d = 2 * (ε * S / d) := by ring
  have b : ε * (4 * S) / (3 * d) = 4 / 3 * (ε * S / d) := by field_simp
  have c : ε * S / (2 * d) = 0.5 * (ε * S / d) := by field_simp; norm_num
  refine ⟨a, b, by rw [abs_lt]; norm_num, c, by rw [c]; linarith, by rw [b]; linarith, by rw [a, b]; linarith,
    fun S' h => div_lt_div_of_pos_right (mul_lt_mul_of_pos_left h hε) hd,
    fun d' h => div_lt_div_of_pos_left (by positivity) hd h⟩

example := (kviz2 (ε := 1) (S := 1) (d := 1) (by norm_num) (by norm_num) (by norm_num)).2.2.2.2.2.2.2.1 2 (by norm_num)
example := (kviz2 (ε := 1) (S := 1) (d := 1) (by norm_num) (by norm_num) (by norm_num)).2.2.2.2.2.2.2.2 2 (by norm_num)

/-- Preveri se 3: z napačnim E = U·d bi se jakost podvojila; pravilno U/(2d) je polovica.
trditev: FIZ-SS-2/elektricno-polje#kviz3-napacno
besedilo: »Pravilno je $E = U/d$: ista napetost na daljši razdalji da šibkejše polje.« -/
theorem kviz3_napacno {U d : ℝ} (hU : 0 < U) (hd : 0 < d) : U * (2 * d) = 2 * (U * d) ∧ U / (2 * d) < U / d := by
  refine ⟨by ring, div_lt_div_of_pos_left hU hd (by linarith)⟩

example := kviz3_napacno (U := 12) (d := 1) (by norm_num) (by norm_num)

/-- Preveri se 3: pri isti napetosti U ≠ 0 je jakost pri različnih razmikih različna.
trditev: FIZ-SS-2/elektricno-polje#kviz3-baterija
besedilo: »Baterija drži stalno napetost, ne jakosti polja. Jakost je napetost na meter razmika.« -/
theorem kviz3_baterija {U d d' : ℝ} (hU : U ≠ 0) (hd : 0 < d) (hd' : 0 < d') : U / d = U / d' ↔ d = d' := by
  rw [div_eq_div_iff hd.ne' hd'.ne']
  exact ⟨fun h => (mul_left_cancel₀ hU h).symm, fun h => by rw [h]⟩

example := kviz3_baterija (U := 12) (d := 1) (d' := 2) (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 3: razmik d → 2d pri isti napetosti.
trditev: FIZ-SS-2/elektricno-polje#kviz3
besedilo: »Napetost ostane, razmik se podvoji, zato se $E = U/d$ razpolovi. Hkrati se razpolovita kapaciteta in naboj na ploščah.« -/
theorem kviz3 {ε S d E U e C E' e' C' : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Plosci ε S d E U e C) (h' : Plosci ε S (2 * d) E' U e' C') :
    U / (2 * d) = U / d / 2 ∧ E' = E / 2 ∧ C' = C / 2 ∧ e' = e / 2 :=
  ⟨by rw [mul_comm, div_div], korak_preizkus hε hS hd hU h h'⟩

example := kviz3 (ε := 1) (S := 1) (d := 1) (E := 2) (U := 2) (e := 2) (C := 1) (E' := 1) (e' := 1) (C' := 1 / 2)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by constructor <;> norm_num) (by constructor <;> norm_num)

/-- Preveri se 4, napačen račun z r = 3.
trditev: FIZ-SS-2/elektricno-polje#kviz4-cm
besedilo: »Razdaljo si vstavil v centimetrih ($3$ namesto $0{,}03\,\mathrm{m}$), zato si dobil $2\,\mathrm{N/As}$.« -/
theorem kviz4_cm : Ek k9 (2 * 10 ^ (-9 : ℤ)) 3 = 2 ∧ (2 / 1000 : ℝ) = 0.002 ∧ (0.03 : ℝ) = 3 / 100 ∧
    Ek k9 (2 * 10 ^ (-9 : ℤ)) 3 ≠ Ek k9 (2 * 10 ^ (-9 : ℤ)) 0.03 := by norm_num [Ek, k9]

/-- Preveri se 4, napačen račun brez kvadrata.
trditev: FIZ-SS-2/elektricno-polje#kviz4-kvadrat
besedilo: »Manjka kvadrat razdalje: deliti moraš z $r^2$, ne z $r$. Tako dobiš $600\,\mathrm{N/As}$.« -/
theorem kviz4_kvadrat : k9 * (2 * 10 ^ (-9 : ℤ)) / 0.03 = 600 ∧ (600 / 1000 : ℝ) = 0.6 ∧
    k9 * (2 * 10 ^ (-9 : ℤ)) / 0.03 ≠ Ek k9 (2 * 10 ^ (-9 : ℤ)) 0.03 := by norm_num [Ek, k9]

/-- Preveri se 4: 20 000 N/As je 20 kN/As.
trditev: FIZ-SS-2/elektricno-polje#kviz4-enota
besedilo: »To je pravilna jakost v $\mathrm{N/As}$; pretvori še v $\mathrm{kN/As}$.« -/
theorem kviz4_enota : Ek k9 (2 * 10 ^ (-9 : ℤ)) 0.03 = 20000 ∧ (20000 / 1000 : ℝ) = 20 := by norm_num [Ek, k9]

/-- Preveri se 4: 2 nAs na 3 cm.
trditev: FIZ-SS-2/elektricno-polje#kviz4
besedilo: »$E = \dfrac{9{,}0 \cdot 10^9 \cdot 2 \cdot 10^{-9}}{0{,}03^2}\,\mathrm{N/As}$, to je $\dfrac{18}{9 \cdot 10^{-4}}\,\mathrm{N/As} = 2 \cdot 10^4\,\mathrm{N/As} = 20\,\mathrm{kN/As}$.« -/
theorem kviz4 : Ek k9 (2 * 10 ^ (-9 : ℤ)) 0.03 = 9.0 * 10 ^ 9 * (2 * 10 ^ (-9 : ℤ)) / 0.03 ^ 2 ∧
    Ek k9 (2 * 10 ^ (-9 : ℤ)) 0.03 = 18 / (9 * 10 ^ (-4 : ℤ)) ∧ Ek k9 (2 * 10 ^ (-9 : ℤ)) 0.03 = 2 * 10 ^ 4 ∧
    Ek k9 (2 * 10 ^ (-9 : ℤ)) 0.03 = 20 * 1000 := by norm_num [Ek, k9]

/-- Preveri se 5, napačen račun U/e = 2.
trditev: FIZ-SS-2/elektricno-polje#kviz5-obrnjeno
besedilo: »To je $U/e$, obrnjeno razmerje. Kapaciteta je $C = e/U$: naboj deliš z napetostjo.« -/
theorem kviz5_obrnjeno : (12 / 6 : ℝ) = 2 ∧ (6 / 12 : ℝ) = 0.5 ∧ ∀ e U : ℝ, U / e = (e / U)⁻¹ :=
  ⟨by norm_num, by norm_num, fun e U => (inv_div e U).symm⟩

/-- Preveri se 5: 6 je naboj pri 12 V (na premici e = 0,5·U), kapaciteta je 6/12.
trditev: FIZ-SS-2/elektricno-polje#kviz5-naboj
besedilo: »To je naboj pri $12\,\mathrm{V}$, ne kapaciteta. Deliti ga moraš še z napetostjo.« -/
theorem kviz5_naboj : (0.5 * 12 : ℝ) = 6 ∧ (6 / 12 : ℝ) = 0.5 ∧ (6 : ℝ) ≠ 0.5 := by norm_num

/-- Preveri se 5: točke grafa (4; 2), (8; 4), (12; 6) in premica e = CU skozi izhodišče.
trditev: FIZ-SS-2/elektricno-polje#kviz5
besedilo: »Pri $12\,\mathrm{V}$ je naboj $6\,\mu\mathrm{As}$, zato $C = \dfrac{6\,\mu\mathrm{As}}{12\,\mathrm{V}} = 0{,}5\,\mu\mathrm{F}$. Količnik je pri vsaki točki enak, zato je graf premica skozi izhodišče.« -/
theorem kviz5 : (6 * 10 ^ (-6 : ℤ) / 12 : ℝ) = 0.5 * 10 ^ (-6 : ℤ) ∧ (2 / 4 : ℝ) = 0.5 ∧ (4 / 8 : ℝ) = 0.5 ∧
    (6 / 12 : ℝ) = 0.5 ∧ ∀ U e : ℝ, U ≠ 0 → (e / U = 0.5 ↔ e = 0.5 * U) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun U e hU => div_eq_iff hU⟩

example := kviz5.2.2.2.2 4 2 (by norm_num)

/-- Preveri se 6: pri isti ploščini in razmiku ter pol manjši napetosti ostane C, naboj se razpolovi.
trditev: FIZ-SS-2/elektricno-polje#kviz6-napetost
besedilo: »Kapaciteta ni odvisna od napetosti; določata jo ploščina in razmik plošč. Pri pol manjši napetosti se razpolovi le naboj.« -/
theorem kviz6_napetost {ε S d E U e C E' e' C' : ℝ} (hε : 0 < ε) (hS : 0 < S) (hd : 0 < d) (hU : U ≠ 0)
    (h : Plosci ε S d E U e C) (h' : Plosci ε S d E' (U / 2) e' C') : C' = C ∧ C = ε * S / d ∧ e' = e / 2 := by
  have a := napaka_kapaciteta hε hS hd hU (div_ne_zero hU two_ne_zero) h h'
  exact ⟨a.1.symm, a.2.2, by rw [h'.kapaciteta, h.kapaciteta, a.1]; ring⟩

example := kviz6_napetost (ε := 1) (S := 1) (d := 1) (E := 2) (U := 2) (e := 2) (C := 1) (E' := 1) (e' := 1) (C' := 1)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by constructor <;> norm_num) (by constructor <;> norm_num)

/-- Preveri se 6, napačen račun C/U = 6,7·10⁻⁷.
trditev: FIZ-SS-2/elektricno-polje#kviz6-cu
besedilo: »To je $C/U$. Iz $C = e/U$ sledi $e = CU$, torej množiš.« -/
theorem kviz6_cu : |(100 * 10 ^ (-6 : ℤ) / 150 : ℝ) - 6.7 * 10 ^ (-7 : ℤ)| < 0.05 * 10 ^ (-7 : ℤ) ∧
    (∀ C e U : ℝ, U ≠ 0 → (C = e / U ↔ e = C * U)) ∧ (100 * 10 ^ (-6 : ℤ) / 150 : ℝ) ≠ 100 * 10 ^ (-6 : ℤ) * 150 :=
  ⟨by rw [abs_lt]; norm_num, fun C e _ hU => kapaciteta hU C e, by norm_num⟩

example := kviz6_cu.2.1 2 6 3 (by norm_num)

/-- Preveri se 6, napačen račun U/C = 1,5·10⁶.
trditev: FIZ-SS-2/elektricno-polje#kviz6-uc
besedilo: »To je $U/C$, obrnjeno razmerje.« -/
theorem kviz6_uc : (150 / (100 * 10 ^ (-6 : ℤ)) : ℝ) = 1.5 * 10 ^ 6 ∧
    (150 / (100 * 10 ^ (-6 : ℤ)) : ℝ) ≠ 100 * 10 ^ (-6 : ℤ) * 150 := by norm_num

/-- Preveri se 6: naboj pri 150 V in primerjava s 300 V.
trditev: FIZ-SS-2/elektricno-polje#kviz6
besedilo: »Naboj je $e = CU = 100 \cdot 10^{-6}\,\mathrm{F} \cdot 150\,\mathrm{V} = 1{,}5 \cdot 10^{-2}\,\mathrm{As}$, pol manj kot pri $300\,\mathrm{V}$.« -/
theorem kviz6 (e : ℝ) (h : 100 * 10 ^ (-6 : ℤ) = e / 150) : e = 100 * 10 ^ (-6 : ℤ) * 150 ∧ e = 1.5 * 10 ^ (-2 : ℤ) ∧
    e = 100 * 10 ^ (-6 : ℤ) * 300 / 2 := by
  have a := (kapaciteta (by norm_num) _ _).1 h
  exact ⟨a, by rw [a]; norm_num, by rw [a]; norm_num⟩

example := kviz6 (1.5 * 10 ^ (-2 : ℤ)) (by norm_num)

end Evklid.Lekcije.FIZ_SS_2.ElektricnoPolje
