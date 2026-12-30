/-
vir: content/lessons/UNI-UMFE-ET1/magnetni-krogi.md
sha256: cccad84c3f1ee7e18b28741f319063e94d70c6edcf18b5c839560be585cbf8fe
Model: količine so realna števila v osnovnih enotah SI, enote so izpuščene (cm², mm, mWb so potence 10). Naravni zakoni so
predpostavke: na odseku jedra (`Padec l μ_r A Φ V`) je gostota po preseku enakomerna (Φ = BA), snov linearna (B = μ₀μ_rH), magnetni
padec je V = Hl; Amperov zakon pove, da je vsota padcev po zanki enaka objetemu toku, ki je vsota tokov N ovojev (`vzb`); pretok v
nerazvejanem jedru je povsod isti, v razcepišču se ne izgublja (`Razvejan`). Jedro z režo (`Jedro`) sta dva odseka z istim presekom in
pretokom, reža ima μ_r = 1. V Nalogi 3 je zveza B–H železa dana s tabelo (`Tabela`), linearna je le reža (`JedroH`). μ₀ = 4π·10⁻⁷ (`mu0`).
Iz tega so izpeljani magnetni upor, Ohmov zakon in vsi izidi. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta za
nezaokroženo vrednost.
Ni v Leanu: da zakoni veljajo (izkustvo), nasičenje železa in meja 1,5 T (merjen podatek; dokazano je le, da so izračunane gostote pod
njo), raztros in stresani pretok, povečani presek reže (a + δ)(b + δ), histereza; Amperov zakon in ∮B·dA = 0 kot integrala (uporabljeni sta
vsoti po odsekih); enote v tabeli analogije; iterativno reševanje; produkt 4,297·10⁶·1,2·10⁻⁴ z zaokroženim uporom je 515,64 (515,7 je
nezaokrožena vrednost), količnik 417,8/0,25 z zaokroženim Θ je 1671,2 (1671,1 je nezaokrožena vrednost); risba; razlogi za zdrs noža; besedila nalog (podatki so v predpostavkah izrekov); seznam »Za izpit« kot navodilo.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_UMFE_ET1.MagnetniKrogi

open Real

/-! ## Količine in model -/

/-- Permeabilnost vakuuma. -/
noncomputable def mu0 : ℝ := 4 * π * 10 ^ (-7 : ℤ)
/-- Objeti tok (magnetna napetost): pot silnic prebode N ovojev, v vsakem je tok I. -/
noncomputable def vzb (N : ℕ) (I : ℝ) : ℝ := ∑ _k : Fin N, I
/-- Magnetni upor odseka. -/
noncomputable def Rm (l μr A : ℝ) : ℝ := l / (mu0 * μr * A)
/-- Odsek z dolžino l, permeabilnostjo μr in presekom A vodi pretok Φ: gostota B je enakomerna, B = μ₀μ_rH, padec je V = Hl. -/
def Padec (l μr A Φ V : ℝ) : Prop := ∃ B H, Φ = B * A ∧ B = mu0 * μr * H ∧ V = H * l
/-- Jedro z zračno režo δ in vzbujanjem Θ: isti pretok, isti presek, vsota padcev je Θ (Amperov zakon). -/
def Jedro (Θ l μr δ A Φ : ℝ) : Prop := ∃ V₁ V₂, Padec l μr A Φ V₁ ∧ Padec δ 1 A Φ V₂ ∧ V₁ + V₂ = Θ
/-- Razvejani krog: v razcepišču se pretok ohranja, vsota padcev po zanki skozi levi in skozi desni steber je Θ. -/
def Razvejan (Θ Rs R₁ R₂ Φs Φ₁ Φ₂ : ℝ) : Prop := Φs = Φ₁ + Φ₂ ∧ Rs * Φs + R₁ * Φ₁ = Θ ∧ Rs * Φs + R₂ * Φ₂ = Θ
/-- Jedro z režo, v katerem ima železo pri gostoti B jakost H (s krivulje), reža je zrak. -/
def JedroH (Θ l δ A B H : ℝ) : Prop := ∃ V, Padec δ 1 A (B * A) V ∧ H * l + V = Θ

/-! ## Pomožni izreki -/

/-- pomozno -/
theorem mu0_pos : 0 < mu0 := by unfold mu0; positivity
/-- pomozno -/
theorem vzb_eq (N : ℕ) (I : ℝ) : vzb N I = N * I := by simp [vzb]
/-- pomozno -/
theorem Rm_pos {l μr A : ℝ} (hl : 0 < l) (hm : 0 < μr) (hA : 0 < A) : 0 < Rm l μr A := by
  have := mu0_pos; unfold Rm; positivity
/-- pomozno -/
theorem Rm_pi (l μr A : ℝ) : Rm l μr A * π = l / (4 * 10 ^ (-7 : ℤ) * μr * A) := by
  have : Rm l μr A = l / (4 * 10 ^ (-7 : ℤ) * μr * A) / π := by rw [Rm, mu0, div_div]; congr 1; ring
  rw [this, div_mul_cancel₀ _ pi_ne_zero]
/-- pomozno -/
theorem padec_iff {l μr A Φ V : ℝ} (hm : 0 < μr) (hA : 0 < A) : Padec l μr A Φ V ↔ V = Rm l μr A * Φ := by
  have := mu0_pos
  constructor
  · rintro ⟨B, H, rfl, rfl, rfl⟩; unfold Rm; field_simp
  · rintro rfl
    exact ⟨Φ / A, Φ / A / (mu0 * μr), by field_simp, by field_simp, by unfold Rm; field_simp⟩
/-- pomozno -/
theorem padec_od {l μr A : ℝ} (hl : 0 < l) (hm : 0 < μr) (hA : 0 < A) (V : ℝ) : Padec l μr A (V / Rm l μr A) V :=
  (padec_iff hm hA).2 (by have := Rm_pos hl hm hA; field_simp)
/-- pomozno -/
theorem jedro_iff {Θ l μr δ A Φ : ℝ} (hm : 0 < μr) (hA : 0 < A) : Jedro Θ l μr δ A Φ ↔ Θ = (Rm l μr A + Rm δ 1 A) * Φ := by
  constructor
  · rintro ⟨V₁, V₂, h1, h2, rfl⟩
    rw [(padec_iff hm hA).1 h1, (padec_iff one_pos hA).1 h2]; ring
  · rintro rfl
    exact ⟨_, _, (padec_iff hm hA).2 rfl, (padec_iff one_pos hA).2 rfl, by ring⟩
/-- pomozno -/
theorem jedro_od {l μr δ A : ℝ} (hl : 0 < l) (hm : 0 < μr) (hd : 0 < δ) (hA : 0 < A) (Θ : ℝ) :
    Jedro Θ l μr δ A (Θ / (Rm l μr A + Rm δ 1 A)) :=
  (jedro_iff hm hA).2 (by have := Rm_pos hl hm hA; have := Rm_pos hd one_pos hA; field_simp)
/-- pomozno -/
theorem raz_iff {Θ Rs R₁ R₂ Φs Φ₁ Φ₂ : ℝ} (hs : 0 ≤ Rs) (h1 : 0 < R₁) (h2 : 0 < R₂) : Razvejan Θ Rs R₁ R₂ Φs Φ₁ Φ₂ ↔
    Φs = Θ / (Rs + R₁ * R₂ / (R₁ + R₂)) ∧ Φ₁ = R₁ * R₂ / (R₁ + R₂) * Φs / R₁ ∧ Φ₂ = R₁ * R₂ / (R₁ + R₂) * Φs / R₂ := by
  have h3 : 0 < Rs + R₁ * R₂ / (R₁ + R₂) := by positivity
  constructor
  · rintro ⟨a, b, c⟩
    have e : R₁ * Φ₁ = R₂ * Φ₂ := by linarith
    have f1 : Φ₁ = R₁ * R₂ / (R₁ + R₂) * Φs / R₁ := by field_simp; rw [a]; linarith
    have f2 : Φ₂ = R₁ * R₂ / (R₁ + R₂) * Φs / R₂ := by field_simp; rw [a]; linarith
    refine ⟨?_, f1, f2⟩
    have g : R₁ * Φ₁ = R₁ * R₂ / (R₁ + R₂) * Φs := by rw [f1]; field_simp
    rw [eq_div_iff h3.ne', ← b, g]; ring
  · rintro ⟨a, b, c⟩
    have g : (Rs + R₁ * R₂ / (R₁ + R₂)) * Φs = Θ := by rw [a]; field_simp
    refine ⟨by rw [b, c]; field_simp; ring, ?_, ?_⟩
    · rw [b, ← g]; field_simp
    · rw [c, ← g]; field_simp
/-- pomozno -/
theorem pi_del {x c v e : ℝ} (h : x * π = c) (h0 : 0 ≤ v - e) (hv : 0 ≤ v + e) (h1 : (v - e) * 3.141593 ≤ c) (h2 : c ≤ (v + e) * 3.141592) :
    |x - v| ≤ e := by
  have a := pi_gt_d6
  have b := pi_lt_d6
  have p := pi_pos
  rw [abs_le]; constructor
  · by_contra k; push Not at k; nlinarith [mul_lt_mul_of_pos_right (show x < v - e by linarith) p, mul_le_mul_of_nonneg_left b.le h0]
  · by_contra k; push Not at k; nlinarith [mul_lt_mul_of_pos_right (show v + e < x by linarith) p, mul_le_mul_of_nonneg_left a.le hv]

/-! ## Razlaga: vzbujanje, pretok, magnetni upor -/

/-- Točka 1: vsota tokov N ovojev je NI.
trditev: UNI-UMFE-ET1/magnetni-krogi#vzbujanje
besedilo: »$$\Theta = N I$$«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem vzbujanje (N : ℕ) (I : ℝ) : vzb N I = N * I := vzb_eq N I

/-- Točka 1, vprašanje.
trditev: UNI-UMFE-ET1/magnetni-krogi#preveri-1
besedilo: »tuljava s $400$ ovoji, po kateri teče $0{,}5\,\mathrm{A}$« -/
theorem preveri_1 : vzb 400 0.5 = 200 := by rw [vzb_eq]; norm_num

/-- Točka 2: pretok je integral gostote po preseku S s ploščino A; pri stalni gostoti je BA.
trditev: UNI-UMFE-ET1/magnetni-krogi#pretok
besedilo: »Kadar je $B$ po preseku $A$ enakomerna, je **magnetni pretok** $\Phi = B A$« -/
theorem pretok (S : Set (ℝ × ℝ)) (B A : ℝ) (hA : MeasureTheory.volume.real S = A) : ∫ _x in S, B = B * A := by
  rw [MeasureTheory.setIntegral_const, hA, smul_eq_mul, mul_comm]

example := pretok (Set.Icc 0 1 ×ˢ Set.Icc 0 2) 3 2 (by
  rw [MeasureTheory.measureReal_def, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod]; simp)

/-- Točka 2: isti pretok skozi pol manjši presek ima dvakrat večjo gostoto.
trditev: UNI-UMFE-ET1/magnetni-krogi#zozitev
besedilo: »jedro se zoži s $4\,\mathrm{cm^2}$ na $2\,\mathrm{cm^2}$. Kaj se zgodi z $B$? *(Odgovor: podvoji se, $\Phi$ ostane enak.« -/
theorem zozitev {Φ B B' : ℝ} (h : Φ = B * (4 * 10 ^ (-4 : ℤ))) (h' : Φ = B' * (2 * 10 ^ (-4 : ℤ))) : B' = 2 * B := by
  norm_num at h h'; linarith

example := zozitev (Φ := 0.0004) (B := 1) (B' := 2) (by norm_num) (by norm_num)

/-- Točka 3: iz Hl = NI, B = μH, Φ = BA sledi pretok; obrnjeni ulomek je količnik NI/Φ.
trditev: UNI-UMFE-ET1/magnetni-krogi#izpeljava
besedilo: »Amperov zakon da $H l = N I$. Ker je $B = \mu H$ in $\Phi = B A$, sledi $\Phi = \dfrac{\mu A}{l} \cdot N I$. Ulomek obrnemo in dobimo **magnetni upor**« -/
theorem izpeljava {l A μ H B Φ I : ℝ} {N : ℕ} (hl : 0 < l) (hA : 0 < A) (hm : 0 < μ) (h : H * l = vzb N I) (hB : B = μ * H) (hF : Φ = B * A) :
    Φ = μ * A / l * (N * I) ∧ (Φ ≠ 0 → N * I / Φ = l / (μ * A)) := by
  rw [vzb_eq] at h
  have hH : H = N * I / l := by rw [← h]; field_simp
  subst hB hF hH
  refine ⟨by ring, fun hn => ?_⟩
  obtain ⟨_, _⟩ := mul_ne_zero_iff.1 (show (N : ℝ) * I ≠ 0 from fun k => hn (by simp [k]))
  field_simp

example := (izpeljava (l := 2) (A := 1) (μ := 3) (H := 2) (B := 6) (Φ := 6) (I := 1) (N := 4) two_pos one_pos three_pos (by rw [vzb_eq]; norm_num)
  (by norm_num) (by norm_num)).2 (by norm_num)

/-- Točka 3: razmerje vzbujanja in pretoka na obroču je l/(μ₀μ_rA).
trditev: UNI-UMFE-ET1/magnetni-krogi#upor
besedilo: »$$R_{\mathrm{m}} = \frac{l}{\mu_0 \mu_{\mathrm{r}} A}$$« -/
theorem upor {l μr A Φ Θ : ℝ} (hm : 0 < μr) (hA : 0 < A) (hF : Φ ≠ 0) (h : Padec l μr A Φ Θ) : Θ / Φ = l / (mu0 * μr * A) := by
  rw [(padec_iff hm hA).1 h, mul_div_cancel_right₀ _ hF, Rm]

example := upor (Θ := 5) (Φ := 5 / Rm 1 2 3) two_pos three_pos (by have := Rm_pos one_pos two_pos three_pos; positivity) (padec_od one_pos two_pos three_pos 5)

/-- Točka 3: magnetni upor ima obliko upora žice l/(γA) z μ na mestu γ; je sorazmeren z dolžino, obratno s presekom in permeabilnostjo.
trditev: UNI-UMFE-ET1/magnetni-krogi#zica
besedilo: »Primerjaj z uporom žice $R = \dfrac{l}{\gamma A}$: dolžina je v števcu, presek in snovna lastnost v imenovalcu. Vlogo specifične prevodnosti $\gamma$ ima permeabilnost $\mu$.« -/
theorem zica (l μr A : ℝ) (R : ℝ → ℝ → ℝ → ℝ) (hR : ∀ l γ A, R l γ A = l / (γ * A)) : Rm l μr A = R l (mu0 * μr) A ∧
    ∀ k, k ≠ 0 → Rm (k * l) μr A = k * Rm l μr A ∧ Rm l (k * μr) A = Rm l μr A / k ∧ Rm l μr (k * A) = Rm l μr A / k := by
  refine ⟨by rw [hR, Rm], fun k hk => ⟨by unfold Rm; ring, ?_, ?_⟩⟩ <;> unfold Rm <;> rw [div_div] <;> congr 1 <;> ring

example := (zica 1 2 3 (fun l γ A => l / (γ * A)) (fun _ _ _ => rfl)).2 2 two_ne_zero

/-- Točka 4: Ohmov zakon magnetnega kroga iz Amperovega zakona.
trditev: UNI-UMFE-ET1/magnetni-krogi#ohm
besedilo: »$$\Theta = R_{\mathrm{m}} \Phi$$« -/
theorem ohm {l μr A Φ Θ : ℝ} (hm : 0 < μr) (hA : 0 < A) : Padec l μr A Φ Θ ↔ Θ = Rm l μr A * Φ := padec_iff hm hA

example := (ohm (Θ := 5) two_pos three_pos).1 (padec_od one_pos two_pos three_pos 5)

/-- Točka 4: padec na odseku.
trditev: UNI-UMFE-ET1/magnetni-krogi#padec
besedilo: »Na odseku jedra je **magnetni padec napetosti** $V_{\mathrm{m}} = R_{\mathrm{m}} \Phi = H l$« -/
theorem padec {l μr A Φ B H : ℝ} (hm : 0 < μr) (hA : 0 < A) (h1 : Φ = B * A) (h2 : B = mu0 * μr * H) : Rm l μr A * Φ = H * l :=
  ((padec_iff hm hA).1 ⟨B, H, h1, h2, rfl⟩).symm

example := padec (l := 1) (B := mu0 * 2 * 5) two_pos three_pos rfl rfl

/-- Tabela analogije: enačba električne zanke U = RI z U = Θ = NI in R = R_m ima za rešitev I pretok Φ.
trditev: UNI-UMFE-ET1/magnetni-krogi#analogija-vir
besedilo: »| napetost vira $U$ | $\Theta = N I$ | A |« -/
theorem analogija_vir {l μr A Φ I U R i : ℝ} {N : ℕ} (hl : 0 < l) (hm : 0 < μr) (hA : 0 < A) (h : Padec l μr A Φ (vzb N I)) (hU : U = N * I)
    (hR : R = Rm l μr A) (ohm : U = R * i) : i = Φ := by
  rw [padec_iff hm hA, vzb_eq, ← hU, ohm, hR] at h
  exact mul_left_cancel₀ (Rm_pos hl hm hA).ne' h

example := analogija_vir (N := 3) (I := 2) one_pos two_pos three_pos (padec_od one_pos two_pos three_pos _) rfl rfl
  (i := 6 / Rm 1 2 3) (by have := Rm_pos one_pos two_pos three_pos; field_simp; norm_num)

/-- Tabela analogije: padec RI ustreza R_mΦ, kar je Hl.
trditev: UNI-UMFE-ET1/magnetni-krogi#analogija-padec
besedilo: »| padec $R I$ | $V_{\mathrm{m}} = H l$ | A |« -/
theorem analogija_padec {l μr A Φ B H R i : ℝ} (hm : 0 < μr) (hA : 0 < A) (h1 : Φ = B * A) (h2 : B = mu0 * μr * H) (hR : R = Rm l μr A)
    (hi : i = Φ) : R * i = H * l := by rw [hR, hi, padec hm hA h1 h2]

example := analogija_padec (l := 1) (B := mu0 * 2 * 5) two_pos three_pos rfl rfl rfl rfl

/-- Točka 4, vprašanje.
trditev: UNI-UMFE-ET1/magnetni-krogi#preveri-4
besedilo: »$\Theta = 300\,\mathrm{A}$, $R_{\mathrm{m}} = 10^6\,\mathrm{A/Wb}$. Kolikšen je $\Phi$? *(Odgovor: $0{,}3\,\mathrm{mWb}$« -/
theorem preveri_4 (Φ : ℝ) : 300 = 10 ^ 6 * Φ ↔ Φ = 0.3 * 10 ^ (-3 : ℤ) := by constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-! ## Razlaga: zaporedni odseki in razvejani krog -/

/-- Točka 5: jedro z režo.
trditev: UNI-UMFE-ET1/magnetni-krogi#zaporedna
besedilo: »$$\Theta = (R_{\mathrm{Fe}} + R_\delta)\,\Phi$$« -/
theorem zaporedna {Θ l μr δ A Φ : ℝ} (hm : 0 < μr) (hA : 0 < A) (h : Jedro Θ l μr δ A Φ) : Θ = (Rm l μr A + Rm δ 1 A) * Φ :=
  (jedro_iff hm hA).1 h

example := zaporedna two_pos three_pos (jedro_od one_pos two_pos one_pos three_pos 5)

/-- Točka 5: železo dolžine l ima enak upor kot l/μ_r zraka; 100 mm z μ_r = 2000 kot 0,05 mm, reža 1 mm je dvajsetkrat toliko.
trditev: UNI-UMFE-ET1/magnetni-krogi#enakovredna
besedilo: »Pri enakem preseku sta upora v razmerju dolžin, deljenih z $\mu_{\mathrm{r}}$. Železo z dolžino $100\,\mathrm{mm}$ in $\mu_{\mathrm{r}} = 2000$ ima enak magnetni upor kot $0{,}05\,\mathrm{mm}$ zraka. Reža $1\,\mathrm{mm}$ je torej »dvajsetkrat daljša« od vsega železa.« -/
theorem enakovredna {A : ℝ} (hA : 0 < A) : (∀ l δ μr, 0 < l → 0 < δ → 0 < μr → Rm l μr A / Rm δ 1 A = l / μr / δ) ∧
    (∀ x, Rm (100 * 10 ^ (-3 : ℤ)) 2000 A = Rm x 1 A ↔ x = 0.05 * 10 ^ (-3 : ℤ)) ∧
    (1 * 10 ^ (-3 : ℤ) : ℝ) = 20 * (0.05 * 10 ^ (-3 : ℤ)) ∧ Rm (1 * 10 ^ (-3 : ℤ)) 1 A = 20 * Rm (100 * 10 ^ (-3 : ℤ)) 2000 A := by
  have m := mu0_pos
  refine ⟨fun l δ μr hl hd hm => by unfold Rm; field_simp, fun x => ?_, by norm_num, by unfold Rm; field_simp; norm_num⟩
  unfold Rm; field_simp; constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

example := (enakovredna one_pos).1 1 2 3 one_pos two_pos three_pos

/-- Premisli: delež reže v vzbujanju je R_δ/(R_Fe + R_δ).
trditev: UNI-UMFE-ET1/magnetni-krogi#delez-reze
besedilo: »Približno $95\,\%$, ker je $\dfrac{1}{1 + 0{,}05} \approx 0{,}952$. Magnetna napetost se razdeli v razmerju uporov, kot pri delilniku napetosti. Železo vzame le slabih $5\,\%$.« -/
theorem delez_reze {A Θ Φ : ℝ} (hA : 0 < A) (hT : 0 < Θ) (h : Jedro Θ (100 * 10 ^ (-3 : ℤ)) 2000 (1 * 10 ^ (-3 : ℤ)) A Φ) :
    Rm (1 * 10 ^ (-3 : ℤ)) 1 A * Φ / Θ = 1 / (1 + 0.05) ∧ |(1 / (1 + 0.05) : ℝ) - 0.952| ≤ 0.0005 ∧
      Rm (100 * 10 ^ (-3 : ℤ)) 2000 A * Φ / Θ < 0.05 := by
  have e := (jedro_iff (by norm_num) hA).1 h
  have k := (enakovredna hA).2.2.2
  have r := Rm_pos (l := 100 * 10 ^ (-3 : ℤ)) (μr := 2000) (by norm_num) (by norm_num) hA
  rw [k] at e ⊢
  generalize Rm (100 * 10 ^ (-3 : ℤ)) 2000 A = R at e r ⊢
  have p : Φ = Θ / (21 * R) := by rw [eq_div_iff (by positivity), e]; ring
  subst p
  have q : R * (Θ / (21 * R)) / Θ = 1 / 21 := by field_simp
  refine ⟨?_, by norm_num [abs_le], by rw [q]; norm_num⟩
  rw [show 20 * R * (Θ / (21 * R)) / Θ = 20 * (R * (Θ / (21 * R)) / Θ) by ring, q]; norm_num

example := delez_reze one_pos (Θ := 5) (by norm_num) (jedro_od (by norm_num) (by norm_num) (by norm_num) one_pos 5)

/-- Točka 6: v razcepišču je vsota vseh (navzven štetih) pretokov 0.
trditev: UNI-UMFE-ET1/magnetni-krogi#razcepisce
besedilo: »$$\Phi_{\mathrm{s}} = \Phi_1 + \Phi_2$$« -/
theorem razcepisce (Φs Φ₁ Φ₂ : ℝ) : ∑ k, ![-Φs, Φ₁, Φ₂] k = 0 ↔ Φs = Φ₁ + Φ₂ := by
  simp [Fin.sum_univ_three]; constructor <;> intro h <;> linarith

/-- Točka 6: stebra z istim padcem V imata skupaj upor R₁R₂/(R₁+R₂).
trditev: UNI-UMFE-ET1/magnetni-krogi#vzporedna
besedilo: »Stranska stebra imata med istima razcepiščema enak magnetni padec, zato sta vezana vzporedno. Nadomestni upor je $R_{\mathrm{p}} = \dfrac{R_1 R_2}{R_1 + R_2}$« -/
theorem vzporedna {R₁ R₂ Φ₁ Φ₂ V : ℝ} (h1 : 0 < R₁) (h2 : 0 < R₂) (a : V = R₁ * Φ₁) (b : V = R₂ * Φ₂) :
    V = R₁ * R₂ / (R₁ + R₂) * (Φ₁ + Φ₂) := by
  field_simp; linear_combination R₂ * a + R₁ * b

example := vzporedna (R₁ := 2) (R₂ := 3) (Φ₁ := 3) (Φ₂ := 2) (V := 6) two_pos three_pos (by norm_num) (by norm_num)

/-- Premisli: pretoka sta v obratnem razmerju uporov; steber z dodano režo dobi manj.
trditev: UNI-UMFE-ET1/magnetni-krogi#delitev
besedilo: »Pretok se razdeli obratno sorazmerno z magnetnima uporoma, kot tok med vzporednima upornikoma. Reža močno poveča upor desnega stebra, zato gre večina pretoka skozi levi steber brez reže.« -/
theorem delitev {Θ Rs R Rd Φs Φ₁ Φ₂ : ℝ} (hs : 0 ≤ Rs) (h1 : 0 < R) (hd : 0 < Rd) (hT : 0 < Θ) (h : Razvejan Θ Rs R (R + Rd) Φs Φ₁ Φ₂) :
    Φ₁ / Φ₂ = (R + Rd) / R ∧ Φ₂ < Φ₁ := by
  obtain ⟨a, b, c⟩ := (raz_iff hs h1 (by positivity)).1 h
  have p : 0 < Φs := by rw [a]; positivity
  have q : 0 < Φ₂ := by rw [c]; positivity
  have e : R * Φ₁ = (R + Rd) * Φ₂ := by linarith [h.2.1, h.2.2]
  exact ⟨by rw [div_eq_div_iff q.ne' h1.ne']; linarith, by nlinarith [mul_pos hd q]⟩

example := delitev (Θ := 7) (Rs := 1) (R := 1) (Rd := 1) (Φs := 21 / 5) (Φ₁ := 14 / 5) (Φ₂ := 7 / 5) (by norm_num) one_pos one_pos (by norm_num)
  (by unfold Razvejan; norm_num)

/-- Točka 6, vprašanje.
trditev: UNI-UMFE-ET1/magnetni-krogi#enaka-stebra
besedilo: »$R_1 = R_2$. Kolikšen je $R_{\mathrm{p}}$? *(Odgovor: $R_1/2$« -/
theorem enaka_stebra {R₁ R₂ : ℝ} (h : 0 < R₁) (e : R₁ = R₂) : R₁ * R₂ / (R₁ + R₂) = R₁ / 2 := by subst e; field_simp; norm_num

example := enaka_stebra two_pos rfl

/-! ## Primer 1 -/

/-- Primer 1, obrazca.
trditev: UNI-UMFE-ET1/magnetni-krogi#obrazci-1
besedilo: »$R_{\mathrm{m}} = \dfrac{l}{\mu_0 \mu_{\mathrm{r}} A}$, $\Phi = \dfrac{N I}{R_{\mathrm{m}}}$« -/
theorem obrazci_1 {l μr A Φ I : ℝ} {N : ℕ} (hl : 0 < l) (hm : 0 < μr) (hA : 0 < A) (h : Padec l μr A Φ (vzb N I)) :
    Rm l μr A = l / (mu0 * μr * A) ∧ Φ = N * I / Rm l μr A := by
  refine ⟨rfl, ?_⟩
  rw [eq_div_iff (Rm_pos hl hm hA).ne', ← vzb_eq, (padec_iff hm hA).1 h, mul_comm]

example := obrazci_1 one_pos two_pos three_pos (padec_od one_pos two_pos three_pos (vzb 3 2))

/-- pomozno -/
theorem p1 {Φ : ℝ} (h : Padec 0.3 1500 (4 * 10 ^ (-4 : ℤ)) Φ (vzb 200 0.5)) : Φ = 8 * 10 ^ (-5 : ℤ) * π := by
  have r := Rm_pi 0.3 1500 (4 * 10 ^ (-4 : ℤ))
  rw [padec_iff (by norm_num) (by norm_num), vzb_eq] at h
  norm_num at r h ⊢
  linear_combination (-1 / 1250000 : ℝ) * r * Φ - (1 / 1250000 : ℝ) * π * h
/-- pomozno -/
theorem p1_je : Padec 0.3 1500 (4 * 10 ^ (-4 : ℤ)) (vzb 200 0.5 / Rm 0.3 1500 (4 * 10 ^ (-4 : ℤ))) (vzb 200 0.5) :=
  padec_od (by norm_num) (by norm_num) (by norm_num) _
/-- pomozno -/
theorem pi_krat {x c v e : ℝ} (h : x = c * π) (hc : 0 ≤ c) (h1 : v - e ≤ c * 3.141592) (h2 : c * 3.141593 ≤ v + e) : |x - v| ≤ e := by
  have a := mul_le_mul_of_nonneg_left pi_gt_d6.le hc
  have b := mul_le_mul_of_nonneg_left pi_lt_d6.le hc
  rw [h, abs_le]; constructor <;> linarith

/-- Primer 1, korak 1 (1 cm = 10⁻² m).
trditev: UNI-UMFE-ET1/magnetni-krogi#obroc-1
besedilo: »Presek pretvorimo v osnovno enoto, ker je $1\,\mathrm{cm^2} = 10^{-4}\,\mathrm{m^2}$: $A = 4 \cdot 10^{-4}\,\mathrm{m^2}$.« -/
theorem obroc_1 : ((10 : ℝ) ^ (-2 : ℤ)) ^ 2 = 10 ^ (-4 : ℤ) ∧ 4 * ((10 : ℝ) ^ (-2 : ℤ)) ^ 2 = 4 * 10 ^ (-4 : ℤ) := by norm_num

/-- Primer 1, korak 2.
trditev: UNI-UMFE-ET1/magnetni-krogi#obroc-2
besedilo: »Magnetni upor: $R_{\mathrm{m}} = \dfrac{0{,}30}{4\pi \cdot 10^{-7} \cdot 1500 \cdot 4 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 3{,}98 \cdot 10^{5}\,\mathrm{A/Wb}$.« -/
theorem obroc_2 : Rm 0.30 1500 (4 * 10 ^ (-4 : ℤ)) = 0.30 / (4 * π * 10 ^ (-7 : ℤ) * 1500 * (4 * 10 ^ (-4 : ℤ))) ∧
    |Rm 0.30 1500 (4 * 10 ^ (-4 : ℤ)) - 3.98 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 :=
  ⟨by rw [Rm, mu0], pi_del (Rm_pi _ _ _) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 1, korak 3.
trditev: UNI-UMFE-ET1/magnetni-krogi#obroc-3
besedilo: »Vzbujanje: $\Theta = 200 \cdot 0{,}5\,\mathrm{A} = 100\,\mathrm{A}$.« -/
theorem obroc_3 : vzb 200 0.5 = 200 * 0.5 ∧ vzb 200 0.5 = 100 := by rw [vzb_eq]; norm_num

/-- Primer 1, korak 4.
trditev: UNI-UMFE-ET1/magnetni-krogi#obroc-4
besedilo: »Ohmov zakon: $\Phi = \dfrac{100\,\mathrm{A}}{3{,}98 \cdot 10^{5}\,\mathrm{A/Wb}} \approx 2{,}51 \cdot 10^{-4}\,\mathrm{Wb}$.« -/
theorem obroc_4 {Φ : ℝ} (h : Padec 0.3 1500 (4 * 10 ^ (-4 : ℤ)) Φ (vzb 200 0.5)) : Φ = 100 / Rm 0.3 1500 (4 * 10 ^ (-4 : ℤ)) ∧
    |100 / (3.98 * 10 ^ 5) - 2.51 * 10 ^ (-4 : ℤ)| ≤ (0.005 * 10 ^ (-4 : ℤ) : ℝ) ∧ |Φ - 2.51 * 10 ^ (-4 : ℤ)| ≤ 0.005 * 10 ^ (-4 : ℤ) := by
  refine ⟨?_, by norm_num [abs_le], pi_krat (p1 h) (by norm_num) (by norm_num) (by norm_num)⟩
  rw [(obrazci_1 (by norm_num) (by norm_num) (by norm_num) h).2]; norm_num

example := obroc_4 p1_je

/-- Primer 1, korak 5: gostota iz Φ = BA je pod 1,5 T.
trditev: UNI-UMFE-ET1/magnetni-krogi#obroc-5
besedilo: »Kontrola: $B = \dfrac{2{,}51 \cdot 10^{-4}\,\mathrm{Wb}}{4 \cdot 10^{-4}\,\mathrm{m^2}} \approx 0{,}63\,\mathrm{T}$« -/
theorem obroc_5 {Φ B : ℝ} (h : Padec 0.3 1500 (4 * 10 ^ (-4 : ℤ)) Φ (vzb 200 0.5)) (hB : Φ = B * (4 * 10 ^ (-4 : ℤ))) :
    B = Φ / (4 * 10 ^ (-4 : ℤ)) ∧ |2.51 * 10 ^ (-4 : ℤ) / (4 * 10 ^ (-4 : ℤ)) - 0.63| ≤ (0.005 : ℝ) ∧ |B - 0.63| ≤ 0.005 ∧ B < 1.5 := by
  have e : B = 0.2 * π := by have := p1 h; norm_num at this hB ⊢; linarith
  have b := pi_krat (v := 0.63) (e := 0.005) e (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [hB]; field_simp, by norm_num [abs_le], b, ?_⟩
  have := (abs_le.1 b).2; norm_num at this ⊢; linarith

example := obroc_5 p1_je (B := vzb 200 0.5 / Rm 0.3 1500 (4 * 10 ^ (-4 : ℤ)) / (4 * 10 ^ (-4 : ℤ))) (by field_simp)

/-- Primer 1, odgovor.
trditev: UNI-UMFE-ET1/magnetni-krogi#obroc-6
besedilo: »Odgovor: magnetni upor jedra je približno $3{,}98 \cdot 10^{5}\,\mathrm{A/Wb}$, pretok pa približno $0{,}25\,\mathrm{mWb}$.« -/
theorem obroc_6 {Φ : ℝ} (h : Padec 0.3 1500 (4 * 10 ^ (-4 : ℤ)) Φ (vzb 200 0.5)) :
    |Rm 0.3 1500 (4 * 10 ^ (-4 : ℤ)) - 3.98 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 ∧ |Φ - 0.25 * 10 ^ (-3 : ℤ)| ≤ 0.005 * 10 ^ (-3 : ℤ) :=
  ⟨pi_del (Rm_pi _ _ _) (by norm_num) (by norm_num) (by norm_num) (by norm_num), pi_krat (p1 h) (by norm_num) (by norm_num) (by norm_num)⟩

example := obroc_6 p1_je

/-! ## Primer 2 -/

/-- Primer 2, obrazci.
trditev: UNI-UMFE-ET1/magnetni-krogi#obrazci-2
besedilo: »$\Phi = B A$, $R_{\mathrm{Fe}} = \dfrac{l_{\mathrm{Fe}}}{\mu_0 \mu_{\mathrm{r}} A}$, $R_\delta = \dfrac{\delta}{\mu_0 A}$, $\Theta = (R_{\mathrm{Fe}} + R_\delta)\,\Phi$, $N = \dfrac{\Theta}{I}$« -/
theorem obrazci_2 {l μr δ A Φ B I : ℝ} {N : ℕ} (hm : 0 < μr) (hA : 0 < A) (hI : I ≠ 0) (h : Jedro (vzb N I) l μr δ A Φ) (hB : B = Φ / A) :
    Φ = B * A ∧ Rm l μr A = l / (mu0 * μr * A) ∧ Rm δ 1 A = δ / (mu0 * A) ∧ vzb N I = (Rm l μr A + Rm δ 1 A) * Φ ∧ N = vzb N I / I :=
  ⟨by rw [hB]; field_simp, rfl, by rw [Rm, mul_one], (jedro_iff hm hA).1 h, by rw [vzb_eq]; field_simp⟩

example := obrazci_2 two_pos three_pos two_ne_zero (jedro_od one_pos two_pos one_pos three_pos (vzb 3 2)) rfl

/-- Ventil: jedro 100 mm z μ_r = 2000, reža 1 mm, presek 1 cm², gostota v reži 0,5 T. -/
def Ventil (Θ Φ : ℝ) : Prop := Jedro Θ 0.1 2000 (10 ^ (-3 : ℤ)) (10 ^ (-4 : ℤ)) Φ ∧ Φ = 0.5 * 10 ^ (-4 : ℤ)
/-- pomozno -/
theorem ventil_je : Ventil ((Rm 0.1 2000 (10 ^ (-4 : ℤ)) + Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ))) * (0.5 * 10 ^ (-4 : ℤ))) (0.5 * 10 ^ (-4 : ℤ)) :=
  ⟨(jedro_iff (by norm_num) (by norm_num)).2 rfl, rfl⟩
/-- pomozno -/
theorem ventil_pi {Θ Φ : ℝ} (h : Ventil Θ Φ) : Θ * π = 1312.5 ∧ Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) * Φ * π = 1250 ∧
    Rm 0.1 2000 (10 ^ (-4 : ℤ)) * Φ * π = 62.5 := by
  obtain ⟨h, rfl⟩ := h
  have a := Rm_pi (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ))
  have b := Rm_pi 0.1 2000 (10 ^ (-4 : ℤ))
  rw [(jedro_iff (by norm_num) (by norm_num)).1 h]
  norm_num at a b ⊢
  exact ⟨by linear_combination (1 / 20000 : ℝ) * a + (1 / 20000 : ℝ) * b, by linear_combination (1 / 20000 : ℝ) * a, by linear_combination (1 / 20000 : ℝ) * b⟩

/-- Primer 2, korak 1: pretok iz gostote v reži; v železu je isti, zato je pri istem preseku tudi gostota ista.
trditev: UNI-UMFE-ET1/magnetni-krogi#ventil-1
besedilo: »Pretok: $\Phi = 0{,}5\,\mathrm{T} \cdot 10^{-4}\,\mathrm{m^2} = 5 \cdot 10^{-5}\,\mathrm{Wb}$. Odseka sta zaporedna, zato je pretok v železu enak.« -/
theorem ventil_1 {Θ Φ Φδ : ℝ} (h : Ventil Θ Φ) (hd : Φδ = 0.5 * 10 ^ (-4 : ℤ)) : Φδ = 5 * 10 ^ (-5 : ℤ) ∧ Φ = Φδ := by
  rw [hd, h.2]; norm_num

example := ventil_1 ventil_je rfl

/-- Primer 2, korak 2.
trditev: UNI-UMFE-ET1/magnetni-krogi#ventil-2
besedilo: »Upor reže ($\mu_{\mathrm{r}} = 1$): $R_\delta = \dfrac{10^{-3}}{4\pi \cdot 10^{-7} \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 7{,}958 \cdot 10^{6}\,\mathrm{A/Wb}$.« -/
theorem ventil_2 : Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) = 10 ^ (-3 : ℤ) / (4 * π * 10 ^ (-7 : ℤ) * 10 ^ (-4 : ℤ)) ∧
    |Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) - 7.958 * 10 ^ 6| ≤ 0.0005 * 10 ^ 6 :=
  ⟨by rw [Rm, mu0, mul_one], pi_del (Rm_pi _ _ _) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Primer 2, korak 3.
trditev: UNI-UMFE-ET1/magnetni-krogi#ventil-3
besedilo: »Upor železa: $R_{\mathrm{Fe}} = \dfrac{0{,}1}{4\pi \cdot 10^{-7} \cdot 2000 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 3{,}979 \cdot 10^{5}\,\mathrm{A/Wb}$, kar je dvajsetina upora reže.« -/
theorem ventil_3 : Rm 0.1 2000 (10 ^ (-4 : ℤ)) = 0.1 / (4 * π * 10 ^ (-7 : ℤ) * 2000 * 10 ^ (-4 : ℤ)) ∧
    |Rm 0.1 2000 (10 ^ (-4 : ℤ)) - 3.979 * 10 ^ 5| ≤ 0.0005 * 10 ^ 5 ∧ Rm 0.1 2000 (10 ^ (-4 : ℤ)) = Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) / 20 :=
  ⟨by rw [Rm, mu0], pi_del (Rm_pi _ _ _) (by norm_num) (by norm_num) (by norm_num) (by norm_num), by
    have := mu0_pos; unfold Rm; field_simp; norm_num⟩

/-- Primer 2, korak 4.
trditev: UNI-UMFE-ET1/magnetni-krogi#ventil-4
besedilo: »Vzbujanje: $\Theta = (3{,}979 \cdot 10^{5} + 7{,}958 \cdot 10^{6}) \cdot 5 \cdot 10^{-5}\,\mathrm{A} \approx 417{,}8\,\mathrm{A}$. Od tega reža porabi $397{,}9\,\mathrm{A}$, železo le $19{,}9\,\mathrm{A}$.« -/
theorem ventil_4 {Θ Φ : ℝ} (h : Ventil Θ Φ) : |(3.979 * 10 ^ 5 + 7.958 * 10 ^ 6) * (5 * 10 ^ (-5 : ℤ)) - 417.8| ≤ (0.05 : ℝ) ∧ |Θ - 417.8| ≤ 0.05 ∧
    |Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) * Φ - 397.9| ≤ 0.05 ∧ |Rm 0.1 2000 (10 ^ (-4 : ℤ)) * Φ - 19.9| ≤ 0.05 := by
  obtain ⟨a, b, c⟩ := ventil_pi h
  exact ⟨by norm_num [abs_le], pi_del a (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    pi_del b (by norm_num) (by norm_num) (by norm_num) (by norm_num), pi_del c (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := ventil_4 ventil_je

/-- Primer 2, korak 5: realno število ovojev n = Θ/I in navzgor zaokroženo; pri manjšem številu ovojev je vzbujanje premajhno.
trditev: UNI-UMFE-ET1/magnetni-krogi#ventil-5
besedilo: »Ovoji: $N = \dfrac{417{,}8\,\mathrm{A}}{0{,}25\,\mathrm{A}} \approx 1671{,}1$. Navzgor zaokrožimo, da gostota v reži ne pade pod zahtevano.« -/
theorem ventil_5 {Θ Φ : ℝ} (h : Ventil Θ Φ) : |417.8 / 0.25 - 1671.1| ≤ (0.1 : ℝ) ∧ |Θ / 0.25 - 1671.1| ≤ 0.05 ∧ ⌈Θ / 0.25⌉₊ = 1672 := by
  have a := (ventil_pi h).1
  have b : |Θ / 0.25 - 1671.1| ≤ 0.05 :=
    pi_del (c := 5250) (by norm_num at a ⊢; linear_combination 4 * a) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num [abs_le], b, ?_⟩
  rw [Nat.ceil_eq_iff (by norm_num)]
  rw [abs_le] at b; norm_num at b ⊢; constructor <;> linarith [b.1, b.2]

example := ventil_5 ventil_je

/-- Primer 2, odgovor: tok 0,25 A zadošča natanko pri 1672 ali več ovojih.
trditev: UNI-UMFE-ET1/magnetni-krogi#ventil-6
besedilo: »Odgovor: potrebujemo približno $418\,\mathrm{A}$ amperskih ovojev, torej tuljavo z vsaj $1672$ ovoji. Skoraj vse ovoje »porabi« milimetrska reža.« -/
theorem ventil_6 {Θ Φ : ℝ} (h : Ventil Θ Φ) : |Θ - 418| ≤ 0.5 ∧ (∀ N : ℕ, Θ ≤ vzb N 0.25 ↔ 1672 ≤ N) ∧ 0.95 * Θ < Rm (10 ^ (-3 : ℤ)) 1 (10 ^ (-4 : ℤ)) * Φ := by
  obtain ⟨a, b, -⟩ := ventil_pi h
  refine ⟨pi_del a (by norm_num) (by norm_num) (by norm_num) (by norm_num), fun N => ?_, ?_⟩
  · rw [← (ventil_5 h).2.2, Nat.ceil_le, vzb_eq, div_le_iff₀ (by norm_num)]
  · have p := pi_pos
    by_contra k; push Not at k
    have := mul_le_mul_of_nonneg_right k p.le
    norm_num at a b this; nlinarith

example := ventil_6 ventil_je

/-! ## Primera 3 in 4 -/

/-- Primer 3, obrazci.
trditev: UNI-UMFE-ET1/magnetni-krogi#obrazci-3
besedilo: »$R_{\mathrm{p}} = \dfrac{R_1 R_2}{R_1 + R_2}$, $\Phi_{\mathrm{s}} = \dfrac{N I}{R_{\mathrm{s}} + R_{\mathrm{p}}}$, $V_{\mathrm{p}} = R_{\mathrm{p}} \Phi_{\mathrm{s}}$, $\Phi_1 = \dfrac{V_{\mathrm{p}}}{R_1}$, $\Phi_2 = \dfrac{V_{\mathrm{p}}}{R_2}$« -/
theorem obrazci_3 {Rs R₁ R₂ Φs Φ₁ Φ₂ I Rp Vp : ℝ} {N : ℕ} (hs : 0 ≤ Rs) (h1 : 0 < R₁) (h2 : 0 < R₂) (h : Razvejan (vzb N I) Rs R₁ R₂ Φs Φ₁ Φ₂)
    (hp : Rp = R₁ * R₂ / (R₁ + R₂)) (hV : Vp = R₁ * Φ₁) : Φs = N * I / (Rs + Rp) ∧ Vp = Rp * Φs ∧ Φ₁ = Vp / R₁ ∧ Φ₂ = Vp / R₂ := by
  obtain ⟨a, b, c⟩ := (raz_iff hs h1 h2).1 h
  have v : Vp = Rp * Φs := by rw [hV, b, hp]; field_simp
  exact ⟨by rw [a, hp, vzb_eq], v, by rw [v, hp]; exact b, by rw [v, hp]; exact c⟩

/-- pomozno -/
theorem dusilka {Φs Φ₁ Φ₂ : ℝ} (h : Razvejan (vzb 300 2) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ Φ₂) :
    Φs = 1.2 * 10 ^ (-3 : ℤ) ∧ Φ₁ = 9 * 10 ^ (-4 : ℤ) ∧ Φ₂ = 3 * 10 ^ (-4 : ℤ) := by
  obtain ⟨a, b, c⟩ := h; rw [vzb_eq] at b c; norm_num at b c ⊢
  exact ⟨by linarith, by linarith, by linarith⟩
/-- pomozno -/
theorem dusilka_je : Razvejan (vzb 300 2) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) (1.2 * 10 ^ (-3 : ℤ)) (9 * 10 ^ (-4 : ℤ)) (3 * 10 ^ (-4 : ℤ)) := by
  unfold Razvejan; rw [vzb_eq]; norm_num

example := obrazci_3 (by norm_num) (by norm_num) (by norm_num) dusilka_je rfl rfl

/-- Primer 3, korak 1.
trditev: UNI-UMFE-ET1/magnetni-krogi#dusilka-1
besedilo: »Vzbujanje: $\Theta = 300 \cdot 2\,\mathrm{A} = 600\,\mathrm{A}$.« -/
theorem dusilka_1 : vzb 300 2 = 300 * 2 ∧ vzb 300 2 = 600 := by rw [vzb_eq]; norm_num

/-- Primer 3, korak 2: enaka padca dasta nadomestni upor 3·10⁵.
trditev: UNI-UMFE-ET1/magnetni-krogi#dusilka-2
besedilo: »Stranska stebra vežeta isti razcepišči, zato sta vzporedna: $R_{\mathrm{p}} = \dfrac{4 \cdot 10^{5} \cdot 1{,}2 \cdot 10^{6}}{4 \cdot 10^{5} + 1{,}2 \cdot 10^{6}}\,\mathrm{A/Wb} = 3 \cdot 10^{5}\,\mathrm{A/Wb}$.« -/
theorem dusilka_2 {Φ₁ Φ₂ V : ℝ} (a : V = 4 * 10 ^ 5 * Φ₁) (b : V = 1.2 * 10 ^ 6 * Φ₂) :
    V = 4 * 10 ^ 5 * (1.2 * 10 ^ 6) / (4 * 10 ^ 5 + 1.2 * 10 ^ 6) * (Φ₁ + Φ₂) ∧
      (4 * 10 ^ 5 * (1.2 * 10 ^ 6) / (4 * 10 ^ 5 + 1.2 * 10 ^ 6) : ℝ) = 3 * 10 ^ 5 :=
  ⟨vzporedna (by norm_num) (by norm_num) a b, by norm_num⟩

example := dusilka_2 (Φ₁ := 9 * 10 ^ (-4 : ℤ)) (Φ₂ := 3 * 10 ^ (-4 : ℤ)) (V := 360) (by norm_num) (by norm_num)

/-- Primer 3, korak 3: skupni upor, ki ga čuti vir.
trditev: UNI-UMFE-ET1/magnetni-krogi#dusilka-3
besedilo: »Srednji steber je z njima v zaporedju: skupni upor je $2 \cdot 10^{5} + 3 \cdot 10^{5} = 5 \cdot 10^{5}\,\mathrm{A/Wb}$.« -/
theorem dusilka_3 {Θ Φs Φ₁ Φ₂ : ℝ} (h : Razvejan Θ (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ Φ₂) :
    Θ = (2 * 10 ^ 5 + 3 * 10 ^ 5) * Φs ∧ (2 * 10 ^ 5 + 3 * 10 ^ 5 : ℝ) = 5 * 10 ^ 5 := by
  obtain ⟨a, b, c⟩ := h; norm_num at b c ⊢; linarith

example := dusilka_3 dusilka_je

/-- Primer 3, korak 4.
trditev: UNI-UMFE-ET1/magnetni-krogi#dusilka-4
besedilo: »Pretok v srednjem stebru: $\Phi_{\mathrm{s}} = \dfrac{600\,\mathrm{A}}{5 \cdot 10^{5}\,\mathrm{A/Wb}} = 1{,}2 \cdot 10^{-3}\,\mathrm{Wb}$.« -/
theorem dusilka_4 {Φs Φ₁ Φ₂ : ℝ} (h : Razvejan (vzb 300 2) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ Φ₂) :
    Φs = 600 / (5 * 10 ^ 5) ∧ Φs = 1.2 * 10 ^ (-3 : ℤ) := by rw [(dusilka h).1]; norm_num

example := dusilka_4 dusilka_je

/-- Primer 3, korak 5.
trditev: UNI-UMFE-ET1/magnetni-krogi#dusilka-5
besedilo: »Magnetni padec na stranskih stebrih: $V_{\mathrm{p}} = 3 \cdot 10^{5} \cdot 1{,}2 \cdot 10^{-3}\,\mathrm{A} = 360\,\mathrm{A}$. Preostalih $240\,\mathrm{A}$ porabi srednji steber.« -/
theorem dusilka_5 {Φs Φ₁ Φ₂ : ℝ} (h : Razvejan (vzb 300 2) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ Φ₂) :
    (3 * 10 ^ 5 * (1.2 * 10 ^ (-3 : ℤ)) : ℝ) = 360 ∧ 4 * 10 ^ 5 * Φ₁ = 360 ∧ 1.2 * 10 ^ 6 * Φ₂ = 360 ∧ 600 - 360 = (240 : ℝ) ∧ 2 * 10 ^ 5 * Φs = 240 := by
  rw [(dusilka h).1, (dusilka h).2.1, (dusilka h).2.2]; norm_num

example := dusilka_5 dusilka_je

/-- Primer 3, korak 6.
trditev: UNI-UMFE-ET1/magnetni-krogi#dusilka-6
besedilo: »Pretoka v stranskih stebrih: $\Phi_1 = \dfrac{360\,\mathrm{A}}{4 \cdot 10^{5}\,\mathrm{A/Wb}} = 9 \cdot 10^{-4}\,\mathrm{Wb}$ in $\Phi_2 = \dfrac{360\,\mathrm{A}}{1{,}2 \cdot 10^{6}\,\mathrm{A/Wb}} = 3 \cdot 10^{-4}\,\mathrm{Wb}$.« -/
theorem dusilka_6 {Φs Φ₁ Φ₂ : ℝ} (h : Razvejan (vzb 300 2) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ Φ₂) :
    Φ₁ = 360 / (4 * 10 ^ 5) ∧ Φ₁ = 9 * 10 ^ (-4 : ℤ) ∧ Φ₂ = 360 / (1.2 * 10 ^ 6) ∧ Φ₂ = 3 * 10 ^ (-4 : ℤ) := by
  rw [(dusilka h).2.1, (dusilka h).2.2]; norm_num

example := dusilka_6 dusilka_je

/-- Primer 3, korak 7 (v mWb).
trditev: UNI-UMFE-ET1/magnetni-krogi#dusilka-7
besedilo: »Kontrola s prvim Kirchhoffovim zakonom: $0{,}9 + 0{,}3 = 1{,}2\,\mathrm{mWb}$, kar se ujema s $\Phi_{\mathrm{s}}$.« -/
theorem dusilka_7 {Φs Φ₁ Φ₂ : ℝ} (h : Razvejan (vzb 300 2) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ Φ₂) :
    Φ₁ / 10 ^ (-3 : ℤ) = 0.9 ∧ Φ₂ / 10 ^ (-3 : ℤ) = 0.3 ∧ (0.9 + 0.3 : ℝ) = 1.2 ∧ Φs / 10 ^ (-3 : ℤ) = 1.2 := by
  rw [(dusilka h).1, (dusilka h).2.1, (dusilka h).2.2]; norm_num

example := dusilka_7 dusilka_je

/-- Primer 4, obrazci: iz pretoka v desnem stebru nazaj do toka.
trditev: UNI-UMFE-ET1/magnetni-krogi#obrazci-4
besedilo: »$V_{\mathrm{p}} = R_2 \Phi_2$, $\Phi_1 = \dfrac{V_{\mathrm{p}}}{R_1}$, $\Phi_{\mathrm{s}} = \Phi_1 + \Phi_2$, $\Theta = R_{\mathrm{s}} \Phi_{\mathrm{s}} + V_{\mathrm{p}}$, $I = \dfrac{\Theta}{N}$« -/
theorem obrazci_4 {Rs R₁ R₂ Φs Φ₁ Φ₂ I Vp : ℝ} {N : ℕ} (h1 : R₁ ≠ 0) (hN : N ≠ 0) (h : Razvejan (vzb N I) Rs R₁ R₂ Φs Φ₁ Φ₂) (hV : Vp = R₂ * Φ₂) :
    Φ₁ = Vp / R₁ ∧ Φs = Φ₁ + Φ₂ ∧ vzb N I = Rs * Φs + Vp ∧ I = vzb N I / N := by
  obtain ⟨a, b, c⟩ := h
  exact ⟨by rw [eq_div_iff h1, hV]; linarith, a, by rw [hV]; linarith, by rw [vzb_eq]; field_simp⟩

example := obrazci_4 (by norm_num) (by norm_num) dusilka_je rfl

/-- pomozno -/
theorem obrat {Φs Φ₁ I : ℝ} (h : Razvejan (vzb 300 I) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ (5 * 10 ^ (-4 : ℤ))) :
    Φ₁ = 1.5 * 10 ^ (-3 : ℤ) ∧ Φs = 2 * 10 ^ (-3 : ℤ) ∧ vzb 300 I = 1000 ∧ I = 10 / 3 := by
  obtain ⟨a, b, c⟩ := h; rw [vzb_eq] at b c ⊢; norm_num at a b c ⊢
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩
/-- pomozno -/
theorem obrat_je : Razvejan (vzb 300 (10 / 3)) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) (2 * 10 ^ (-3 : ℤ)) (1.5 * 10 ^ (-3 : ℤ)) (5 * 10 ^ (-4 : ℤ)) := by
  unfold Razvejan; rw [vzb_eq]; norm_num

/-- Primer 4, korak 1.
trditev: UNI-UMFE-ET1/magnetni-krogi#obrat-1
besedilo: »Padec na desnem stebru: $V_{\mathrm{p}} = 1{,}2 \cdot 10^{6} \cdot 5 \cdot 10^{-4}\,\mathrm{A} = 600\,\mathrm{A}$. Enak padec je na levem stebru, ker sta vzporedna.« -/
theorem obrat_1 {Φs Φ₁ I : ℝ} (h : Razvejan (vzb 300 I) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ (5 * 10 ^ (-4 : ℤ))) :
    (1.2 * 10 ^ 6 * (5 * 10 ^ (-4 : ℤ)) : ℝ) = 600 ∧ 4 * 10 ^ 5 * Φ₁ = 600 := by rw [(obrat h).1]; norm_num

example := obrat_1 obrat_je

/-- Primer 4, korak 2.
trditev: UNI-UMFE-ET1/magnetni-krogi#obrat-2
besedilo: »Levi steber: $\Phi_1 = \dfrac{600\,\mathrm{A}}{4 \cdot 10^{5}\,\mathrm{A/Wb}} = 1{,}5 \cdot 10^{-3}\,\mathrm{Wb}$.« -/
theorem obrat_2 {Φs Φ₁ I : ℝ} (h : Razvejan (vzb 300 I) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ (5 * 10 ^ (-4 : ℤ))) :
    Φ₁ = 600 / (4 * 10 ^ 5) ∧ Φ₁ = 1.5 * 10 ^ (-3 : ℤ) := by rw [(obrat h).1]; norm_num

example := obrat_2 obrat_je

/-- Primer 4, korak 3.
trditev: UNI-UMFE-ET1/magnetni-krogi#obrat-3
besedilo: »Srednji steber: $\Phi_{\mathrm{s}} = 1{,}5 \cdot 10^{-3} + 5 \cdot 10^{-4} = 2 \cdot 10^{-3}\,\mathrm{Wb}$.« -/
theorem obrat_3 {Φs Φ₁ I : ℝ} (h : Razvejan (vzb 300 I) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ (5 * 10 ^ (-4 : ℤ))) :
    Φs = 1.5 * 10 ^ (-3 : ℤ) + 5 * 10 ^ (-4 : ℤ) ∧ Φs = 2 * 10 ^ (-3 : ℤ) := by rw [(obrat h).2.1]; norm_num

example := obrat_3 obrat_je

/-- Primer 4, vzbujanje in tok.
trditev: UNI-UMFE-ET1/magnetni-krogi#obrat-4
besedilo: »Na srednjem stebru je padec $2 \cdot 10^{5} \cdot 2 \cdot 10^{-3}\,\mathrm{A} = 400\,\mathrm{A}$, zato je $\Theta = 400\,\mathrm{A} + 600\,\mathrm{A} = 1000\,\mathrm{A}$. Tok je $I = \dfrac{1000\,\mathrm{A}}{300} \approx 3{,}33\,\mathrm{A}$.« -/
theorem obrat_4 {Φs Φ₁ I : ℝ} (h : Razvejan (vzb 300 I) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ (5 * 10 ^ (-4 : ℤ))) :
    2 * 10 ^ 5 * Φs = 400 ∧ vzb 300 I = 400 + 600 ∧ vzb 300 I = 1000 ∧ I = 1000 / 300 ∧ |I - 3.33| ≤ 0.005 := by
  rw [(obrat h).2.1, (obrat h).2.2.1, (obrat h).2.2.2]; norm_num [abs_le]

example := obrat_4 obrat_je

/-! ## Pogoste napake in povzetek -/

/-- Napaka 2: iz Φ = BA in ohranitve pretoka sledi zveza za gostote s preseki; seštevanje gostot je na splošno napačno.
trditev: UNI-UMFE-ET1/magnetni-krogi#gostote
besedilo: »Ohranja se pretok, ne gostota. Popravek: Kirchhoffov zakon zapiši za $\Phi$, gostoto v vsakem stebru izračunaj posebej z $B = \Phi/A$« -/
theorem gostote : (∀ Φs Φ₁ Φ₂ As A₁ A₂ : ℝ, 0 < As → 0 < A₁ → 0 < A₂ → Φs = Φ₁ + Φ₂ → Φs / As * As = Φ₁ / A₁ * A₁ + Φ₂ / A₂ * A₂) ∧
    ∃ Φs Φ₁ Φ₂ As A₁ A₂ : ℝ, 0 < As ∧ 0 < A₁ ∧ 0 < A₂ ∧ Φs = Φ₁ + Φ₂ ∧ Φs / As ≠ Φ₁ / A₁ + Φ₂ / A₂ := by
  refine ⟨fun Φs Φ₁ Φ₂ As A₁ A₂ h h1 h2 e => ?_, 2, 1, 1, 2, 1, 1, by norm_num⟩
  rw [div_mul_cancel₀ _ h.ne', div_mul_cancel₀ _ h1.ne', div_mul_cancel₀ _ h2.ne', e]

example := gostote.1 3 1 2 1 2 1 one_pos two_pos one_pos (by norm_num)

/-- Napaka 3, pri podatkih Primera 3: srednji steber porabi del vzbujanja; Θ/R₁ je več od pravega pretoka v veji in več od pretoka celega kroga.
trditev: UNI-UMFE-ET1/magnetni-krogi#celo-vzbujanje
besedilo: »Študent deli $\Theta$ kar z $R_1$ in pozabi, da del magnetne napetosti porabi srednji steber. V Primeru 3 tako dobi v veji več pretoka, kot ga je v celem krogu.« -/
theorem celo_vzbujanje {Φs Φ₁ Φ₂ : ℝ} (h : Razvejan (vzb 300 2) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ Φ₂) :
    0 < 2 * 10 ^ 5 * Φs ∧ Φ₁ < vzb 300 2 / (4 * 10 ^ 5) ∧ Φs < vzb 300 2 / (4 * 10 ^ 5) := by
  rw [(dusilka h).1, (dusilka h).2.1, vzb_eq]; norm_num

example := celo_vzbujanje dusilka_je

/-- Napaka 4: pri Θ = I je pretok N-krat premajhen; presek v cm² namesto v m² da 10⁴-krat premajhen upor.
trditev: UNI-UMFE-ET1/magnetni-krogi#brez-ovojev
besedilo: »**Brez ovojev ali brez pretvorbe enot.** Kdor vzame $\Theta = I$, dobi $N$-krat premajhen pretok. Kdor vstavi presek v $\mathrm{cm^2}$, se zmoti za faktor $10^{4}$. Popravek: $\Theta = N I$ ter $1\,\mathrm{cm^2} = 10^{-4}\,\mathrm{m^2}$, $1\,\mathrm{mm} = 10^{-3}\,\mathrm{m}$.« -/
theorem brez_ovojev {l μr A Φ Φ' I : ℝ} {N : ℕ} (hl : 0 < l) (hm : 0 < μr) (hA : 0 < A) (h : Padec l μr A Φ (vzb N I)) (h' : Padec l μr A Φ' I) :
    Φ = N * Φ' ∧ (∀ a, 0 < a → Rm l μr (a * 10 ^ (-4 : ℤ)) = 10 ^ 4 * Rm l μr a) ∧ vzb N I = N * I ∧
      (1 * ((10 : ℝ) ^ (-2 : ℤ)) ^ 2 = 10 ^ (-4 : ℤ) ∧ (1 * 10 ^ (-3 : ℤ) : ℝ) = 10 ^ (-3 : ℤ)) := by
  rw [padec_iff hm hA] at h h'
  have m := mu0_pos
  refine ⟨?_, fun a ha => by unfold Rm; field_simp, vzb_eq _ _, by norm_num⟩
  rw [vzb_eq, h'] at h
  exact (mul_left_cancel₀ (Rm_pos hl hm hA).ne' (by linarith)).symm

example := (brez_ovojev (N := 3) one_pos two_pos three_pos (padec_od one_pos two_pos three_pos _) (padec_od one_pos two_pos three_pos 5)).2.1 1 one_pos

/-- Povzetek 1: vzbujanje je vsota tokov ovojev.
trditev: UNI-UMFE-ET1/magnetni-krogi#povzetek-1
besedilo: »Tuljava vzbuja magnetni krog z magnetno napetostjo $\Theta = N I$ (enota A).« -/
theorem povzetek_1 (N : ℕ) (I : ℝ) : ∑ _k : Fin N, I = N * I := vzb_eq N I

/-- Povzetek 2: količnik padca in pretoka odseka.
trditev: UNI-UMFE-ET1/magnetni-krogi#povzetek-2
besedilo: »Magnetni upor odseka je $R_{\mathrm{m}} = \dfrac{l}{\mu_0 \mu_{\mathrm{r}} A}$ (enota A/Wb).« -/
theorem povzetek_2 {l μr A Φ V : ℝ} (hm : 0 < μr) (hA : 0 < A) (hF : Φ ≠ 0) (h : Padec l μr A Φ V) : V / Φ = l / (mu0 * μr * A) := upor hm hA hF h

example := povzetek_2 (Φ := 5 / Rm 1 2 3) (V := 5) two_pos three_pos (by have := Rm_pos one_pos two_pos three_pos; positivity) (padec_od one_pos two_pos three_pos 5)

/-- Povzetek 3: Ohmov zakon in padec na odseku.
trditev: UNI-UMFE-ET1/magnetni-krogi#povzetek-3
besedilo: »Ohmov zakon magnetnega kroga: $\Theta = R_{\mathrm{m}} \Phi$; padec na odseku je $V_{\mathrm{m}} = H l$.« -/
theorem povzetek_3 {l μr A Φ B H : ℝ} (hm : 0 < μr) (hA : 0 < A) (h1 : Φ = B * A) (h2 : B = mu0 * μr * H) :
    (∀ Θ, Padec l μr A Φ Θ → Θ = Rm l μr A * Φ) ∧ Rm l μr A * Φ = H * l := ⟨fun _ h => (padec_iff hm hA).1 h, padec hm hA h1 h2⟩

example := (povzetek_3 (l := 1) (B := mu0 * 2 * 5) (H := 5) two_pos three_pos rfl rfl).1 5 ⟨_, 5, rfl, rfl, by norm_num⟩

/-- Povzetek 5: vsota pretokov v razcepišču n stebrov je 0; n vzporednih vej z istim padcem ima upor R z 1/R = Σ 1/R_k.
trditev: UNI-UMFE-ET1/magnetni-krogi#povzetek-5
besedilo: »Razvejani krog: v razcepišču velja $\sum \Phi = 0$, vzporedne veje računaš kot vzporedne upore.« -/
theorem povzetek_5 {n : ℕ} (R Φ : Fin n → ℝ) (V Φs : ℝ) (hR : ∀ k, R k ≠ 0) (hV : ∀ k, V = R k * Φ k) (h0 : -Φs + ∑ k, Φ k = 0) :
    Φs = ∑ k, Φ k ∧ Φs = V * ∑ k, (R k)⁻¹ := by
  have a : Φs = ∑ k, Φ k := by linarith
  refine ⟨a, ?_⟩
  rw [a, Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by rw [hV k]; have := hR k; field_simp

example := povzetek_5 (![2, 3]) (![3, 2]) 6 5 (fun k => by fin_cases k <;> norm_num) (fun k => by fin_cases k <;> norm_num) (by norm_num [Fin.sum_univ_two])

/-! ## Naloga 1 -/

/-- Naloga 1: jedro E, stebri z μ_r = 2000, reži 0,5 mm in 1,5 mm, 600 ovojev, gostota v desni reži 0,4 T. -/
def Nal (I Φs Φ₁ Φ₂ : ℝ) : Prop :=
  Razvejan (vzb 600 I) (Rm 0.08 2000 (6 * 10 ^ (-4 : ℤ))) (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (0.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ)))
    (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) Φs Φ₁ Φ₂ ∧ Φ₂ = 0.4 * (3 * 10 ^ (-4 : ℤ))
/-- pomozno -/
theorem nal_pi : Rm 0.08 2000 (6 * 10 ^ (-4 : ℤ)) * π = 500000 / 3 ∧
    (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (0.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) * π = 15500000 / 3 ∧
    (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) * π = 13500000 := by
  rw [add_mul, add_mul, Rm_pi, Rm_pi, Rm_pi, Rm_pi]; norm_num
/-- pomozno -/
theorem nal_alg {p a b c T s x y : ℝ} (ha : a * p = 500000 / 3) (hb : b * p = 15500000 / 3) (hc : c * p = 13500000)
    (h : Razvejan T a b c s x y) (hy : y = 0.4 * (3 * 10 ^ (-4 : ℤ))) :
    x = 0.00972 / 31 ∧ s = 0.01344 / 31 ∧ a * s * p = 2240 / 31 ∧ c * y * p = 1620 ∧ T * p = 2240 / 31 + 1620 := by
  obtain ⟨h1, h2, h3⟩ := h
  have hy' : y = 0.00012 := by rw [hy]; norm_num
  have k : (b * p) * x = (c * p) * y := by linear_combination p * (h2 - h3)
  rw [hb, hc, hy'] at k
  have ex : x = 0.00972 / 31 := by norm_num at k ⊢; linarith
  have es : s = 0.01344 / 31 := by rw [h1, ex, hy']; norm_num
  have e1 : a * s * p = 2240 / 31 := by rw [show a * s * p = a * p * s by ring, ha, es]; norm_num
  have e2 : c * y * p = 1620 := by rw [show c * y * p = c * p * y by ring, hc, hy']; norm_num
  exact ⟨ex, es, e1, e2, by rw [← h3, add_mul, e1, e2]⟩
/-- pomozno -/
theorem nal {I Φs Φ₁ Φ₂ : ℝ} (h : Nal I Φs Φ₁ Φ₂) : Φ₁ = 0.00972 / 31 ∧ Φs = 0.01344 / 31 ∧ Rm 0.08 2000 (6 * 10 ^ (-4 : ℤ)) * Φs * π = 2240 / 31 ∧
    (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) * Φ₂ * π = 1620 ∧ vzb 600 I * π = 2240 / 31 + 1620 :=
  nal_alg nal_pi.1 nal_pi.2.1 nal_pi.2.2 h.1 h.2
/-- pomozno -/
theorem nal_je : Nal ((2240 / 31 + 1620) / π / 600) (0.01344 / 31) (0.00972 / 31) (0.4 * (3 * 10 ^ (-4 : ℤ))) := by
  obtain ⟨a, b, c⟩ := nal_pi
  have p := pi_ne_zero
  refine ⟨⟨by norm_num, ?_, ?_⟩, rfl⟩ <;> rw [vzb_eq]
  · rw [eq_div_of_mul_eq p a, eq_div_of_mul_eq p b]; push_cast; field_simp; norm_num
  · rw [eq_div_of_mul_eq p a, eq_div_of_mul_eq p c]; push_cast; field_simp; norm_num

/-- Naloga 1, korak 1.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-1
besedilo: »Srednji steber: $R_{\mathrm{s}} = \dfrac{0{,}08}{4\pi \cdot 10^{-7} \cdot 2000 \cdot 6 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 5{,}31 \cdot 10^{4}\,\mathrm{A/Wb}$.« -/
theorem nal1_1 : Rm 0.08 2000 (6 * 10 ^ (-4 : ℤ)) = 0.08 / (4 * π * 10 ^ (-7 : ℤ) * 2000 * (6 * 10 ^ (-4 : ℤ))) ∧
    |Rm 0.08 2000 (6 * 10 ^ (-4 : ℤ)) - 5.31 * 10 ^ 4| ≤ 0.005 * 10 ^ 4 :=
  ⟨by rw [Rm, mu0], pi_del (Rm_pi _ _ _) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Naloga 1, korak 2.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-2
besedilo: »Železo enega stranskega stebra: $R_{\mathrm{Fe}} = \dfrac{0{,}24}{4\pi \cdot 10^{-7} \cdot 2000 \cdot 3 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 3{,}18 \cdot 10^{5}\,\mathrm{A/Wb}$.« -/
theorem nal1_2 : Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) = 0.24 / (4 * π * 10 ^ (-7 : ℤ) * 2000 * (3 * 10 ^ (-4 : ℤ))) ∧
    |Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) - 3.18 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 :=
  ⟨by rw [Rm, mu0], pi_del (Rm_pi _ _ _) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Naloga 1, korak 3.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-3
besedilo: »Reži: $R_{\delta 1} = \dfrac{0{,}5 \cdot 10^{-3}}{4\pi \cdot 10^{-7} \cdot 3 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 1{,}326 \cdot 10^{6}\,\mathrm{A/Wb}$ in $R_{\delta 2} = \dfrac{1{,}5 \cdot 10^{-3}}{4\pi \cdot 10^{-7} \cdot 3 \cdot 10^{-4}}\,\mathrm{A/Wb} \approx 3{,}979 \cdot 10^{6}\,\mathrm{A/Wb}$.« -/
theorem nal1_3 : (∀ δ, Rm δ 1 (3 * 10 ^ (-4 : ℤ)) = δ / (4 * π * 10 ^ (-7 : ℤ) * (3 * 10 ^ (-4 : ℤ)))) ∧
    |Rm (0.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ)) - 1.326 * 10 ^ 6| ≤ 0.0005 * 10 ^ 6 ∧
    |Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ)) - 3.979 * 10 ^ 6| ≤ 0.0005 * 10 ^ 6 :=
  ⟨fun δ => by rw [Rm, mu0, mul_one], pi_del (Rm_pi _ _ _) (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    pi_del (Rm_pi _ _ _) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

/-- Naloga 1, korak 4: zaporedna vezava (R₁, R₂ iz definicije kroga `Nal`).
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-4
besedilo: »Železo in reža sta v stebru zaporedna: $R_1 = R_{\mathrm{Fe}} + R_{\delta 1} \approx 1{,}645 \cdot 10^{6}\,\mathrm{A/Wb}$, $R_2 = R_{\mathrm{Fe}} + R_{\delta 2} \approx 4{,}297 \cdot 10^{6}\,\mathrm{A/Wb}$.« -/
theorem nal1_4 {Φ V₁ V₂ δ : ℝ} (h1 : Padec 0.24 2000 (3 * 10 ^ (-4 : ℤ)) Φ V₁) (h2 : Padec δ 1 (3 * 10 ^ (-4 : ℤ)) Φ V₂) :
    V₁ + V₂ = (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm δ 1 (3 * 10 ^ (-4 : ℤ))) * Φ ∧
    |Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (0.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ)) - 1.645 * 10 ^ 6| ≤ 0.0005 * 10 ^ 6 ∧
    |Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ)) - 4.297 * 10 ^ 6| ≤ 0.0005 * 10 ^ 6 :=
  ⟨by rw [(padec_iff (by norm_num) (by norm_num)).1 h1, (padec_iff one_pos (by norm_num)).1 h2]; ring,
    pi_del nal_pi.2.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num), pi_del nal_pi.2.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := nal1_4 (δ := 1) (Φ := 2) ((padec_iff (by norm_num) (by norm_num)).2 rfl) ((padec_iff one_pos (by norm_num)).2 rfl)

/-- Naloga 1, korak 5.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-5
besedilo: »Pretok v desnem stebru: $\Phi_2 = 0{,}4\,\mathrm{T} \cdot 3 \cdot 10^{-4}\,\mathrm{m^2} = 1{,}2 \cdot 10^{-4}\,\mathrm{Wb}$.« -/
theorem nal1_5 {I Φs Φ₁ Φ₂ : ℝ} (h : Nal I Φs Φ₁ Φ₂) : Φ₂ = 0.4 * (3 * 10 ^ (-4 : ℤ)) ∧ Φ₂ = 1.2 * 10 ^ (-4 : ℤ) := ⟨h.2, by rw [h.2]; norm_num⟩

example := nal1_5 nal_je

/-- Naloga 1, korak 6: padca na desnem in levem stebru sta enaka; nezaokrožena vrednost je 515,66, produkt zaokroženih faktorjev 515,64.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-6
besedilo: »Padec na desnem (in zato tudi na levem) stebru: $V_{\mathrm{p}} = R_2 \Phi_2 \approx 4{,}297 \cdot 10^{6} \cdot 1{,}2 \cdot 10^{-4}\,\mathrm{A} \approx 515{,}7\,\mathrm{A}$.« -/
theorem nal1_6 {I Φs Φ₁ Φ₂ : ℝ} (h : Nal I Φs Φ₁ Φ₂) :
    |(Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) * Φ₂ - 515.7| ≤ 0.05 ∧ |4.297 * 10 ^ 6 * (1.2 * 10 ^ (-4 : ℤ)) - 515.7| ≤ (0.1 : ℝ) ∧
    (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (0.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) * Φ₁ =
      (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) * Φ₂ :=
  ⟨pi_del (nal h).2.2.2.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_le], by linarith [h.1.2.1, h.1.2.2]⟩

example := nal1_6 nal_je

/-- Naloga 1, korak 7.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-7
besedilo: »Levi steber: $\Phi_1 = \dfrac{V_{\mathrm{p}}}{R_1} \approx \dfrac{515{,}7\,\mathrm{A}}{1{,}645 \cdot 10^{6}\,\mathrm{A/Wb}} \approx 3{,}135 \cdot 10^{-4}\,\mathrm{Wb}$.« -/
theorem nal1_7 {I Φs Φ₁ Φ₂ : ℝ} (h : Nal I Φs Φ₁ Φ₂) :
    Φ₁ = (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) * Φ₂ /
      (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (0.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) ∧
    |515.7 / (1.645 * 10 ^ 6) - 3.135 * 10 ^ (-4 : ℤ)| ≤ (0.0005 * 10 ^ (-4 : ℤ) : ℝ) ∧ |Φ₁ - 3.135 * 10 ^ (-4 : ℤ)| ≤ 0.0005 * 10 ^ (-4 : ℤ) := by
  have p := Rm_pos (l := 0.24) (μr := 2000) (A := 3 * 10 ^ (-4 : ℤ)) (by norm_num) (by norm_num) (by norm_num)
  have q := Rm_pos (l := 0.5 * 10 ^ (-3 : ℤ)) (μr := 1) (A := 3 * 10 ^ (-4 : ℤ)) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [eq_div_iff (by positivity)]; linarith [(nal1_6 h).2.2], by norm_num [abs_le], by rw [(nal h).1]; norm_num [abs_le]⟩

example := nal1_7 nal_je

/-- Naloga 1, korak 8.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-8
besedilo: »Srednji steber: $\Phi_{\mathrm{s}} = \Phi_1 + \Phi_2 \approx 4{,}335 \cdot 10^{-4}\,\mathrm{Wb}$; padec na njem je $R_{\mathrm{s}} \Phi_{\mathrm{s}} \approx 23{,}0\,\mathrm{A}$.« -/
theorem nal1_8 {I Φs Φ₁ Φ₂ : ℝ} (h : Nal I Φs Φ₁ Φ₂) : Φs = Φ₁ + Φ₂ ∧ |Φs - 4.335 * 10 ^ (-4 : ℤ)| ≤ 0.0005 * 10 ^ (-4 : ℤ) ∧
    |Rm 0.08 2000 (6 * 10 ^ (-4 : ℤ)) * Φs - 23.0| ≤ 0.05 :=
  ⟨h.1.1, by rw [(nal h).2.1]; norm_num [abs_le], pi_del (nal h).2.2.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := nal1_8 nal_je

/-- Naloga 1, korak 9.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-9
besedilo: »Vzbujanje in tok: $\Theta = R_{\mathrm{s}} \Phi_{\mathrm{s}} + V_{\mathrm{p}} \approx 23{,}0\,\mathrm{A} + 515{,}7\,\mathrm{A} = 538{,}7\,\mathrm{A}$, $I = \dfrac{\Theta}{N} = \dfrac{538{,}7\,\mathrm{A}}{600} \approx 0{,}90\,\mathrm{A}$.« -/
theorem nal1_9 {I Φs Φ₁ Φ₂ : ℝ} (h : Nal I Φs Φ₁ Φ₂) :
    vzb 600 I = Rm 0.08 2000 (6 * 10 ^ (-4 : ℤ)) * Φs + (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) * Φ₂ ∧
    (23.0 + 515.7 : ℝ) = 538.7 ∧ |vzb 600 I - 538.7| ≤ 0.05 ∧ I = vzb 600 I / 600 ∧ |538.7 / 600 - 0.90| ≤ (0.005 : ℝ) ∧ |I - 0.90| ≤ 0.005 := by
  have t := (nal h).2.2.2.2
  refine ⟨h.1.2.2.symm, by norm_num, pi_del t (by norm_num) (by norm_num) (by norm_num) (by norm_num), by rw [vzb_eq]; norm_num, by norm_num [abs_le], ?_⟩
  refine pi_del (c := (2240 / 31 + 1620) / 600) ?_ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← t, vzb_eq]; push_cast; ring

example := nal1_9 nal_je

/-- Naloga 1, korak 10: gostoti iz Φ = BA; vse gostote pod 1,5 T.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-10
besedilo: »Gostoti: levi steber $B_1 = \dfrac{3{,}135 \cdot 10^{-4}\,\mathrm{Wb}}{3 \cdot 10^{-4}\,\mathrm{m^2}} \approx 1{,}05\,\mathrm{T}$, srednji steber $B_{\mathrm{s}} = \dfrac{4{,}335 \cdot 10^{-4}\,\mathrm{Wb}}{6 \cdot 10^{-4}\,\mathrm{m^2}} \approx 0{,}72\,\mathrm{T}$. Vse gostote so pod približno $1{,}5\,\mathrm{T}$« -/
theorem nal1_10 {I Φs Φ₁ Φ₂ B₁ Bs : ℝ} (h : Nal I Φs Φ₁ Φ₂) (h1 : Φ₁ = B₁ * (3 * 10 ^ (-4 : ℤ))) (hs : Φs = Bs * (6 * 10 ^ (-4 : ℤ))) :
    |3.135 * 10 ^ (-4 : ℤ) / (3 * 10 ^ (-4 : ℤ)) - 1.05| ≤ (0.005 : ℝ) ∧ |B₁ - 1.05| ≤ 0.005 ∧
    |4.335 * 10 ^ (-4 : ℤ) / (6 * 10 ^ (-4 : ℤ)) - 0.72| ≤ (0.005 : ℝ) ∧ |Bs - 0.72| ≤ 0.005 ∧ B₁ < 1.5 ∧ Bs < 1.5 ∧ (0.4 : ℝ) < 1.5 := by
  have a : B₁ = 32.4 / 31 := by rw [(nal h).1] at h1; norm_num at h1 ⊢; linarith
  have b : Bs = 22.4 / 31 := by rw [(nal h).2.1] at hs; norm_num at hs ⊢; linarith
  rw [a, b]; norm_num [abs_le]

example := nal1_10 (B₁ := 32.4 / 31) (Bs := 22.4 / 31) nal_je (by norm_num) (by norm_num)

/-- Naloga 1, korak 11: delež reže v uporu desnega stebra.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal1-11
besedilo: »Delež reže v desnem stebru: $\dfrac{R_{\delta 2}}{R_2} \approx \dfrac{3{,}979}{4{,}297} \approx 0{,}93$.« -/
theorem nal1_11 : Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ)) / (Rm 0.24 2000 (3 * 10 ^ (-4 : ℤ)) + Rm (1.5 * 10 ^ (-3 : ℤ)) 1 (3 * 10 ^ (-4 : ℤ))) = 25 / 27 ∧
    |3.979 / 4.297 - 0.93| ≤ (0.005 : ℝ) ∧ |(25 / 27 : ℝ) - 0.93| ≤ 0.005 := by
  refine ⟨?_, by norm_num [abs_le], by norm_num [abs_le]⟩
  rw [← mul_div_mul_right _ _ pi_ne_zero, nal_pi.2.2, Rm_pi]; norm_num

/-! ## Naloga 2 -/

/-- Naloga 2, korak 2: isti pretok in isti presek dasta isto gostoto.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal2-2
besedilo: »Polje $B$ nima izvorov, zato je pretok $\Phi$ skozi železo in režo isti. Ker je presek enak, je enaka tudi gostota: $B_{\mathrm{Fe}} = B_\delta = B$.« -/
theorem nal2_2 {A Φ BFe Bδ : ℝ} (hA : 0 < A) (h1 : Φ = BFe * A) (h2 : Φ = Bδ * A) : BFe = Bδ := mul_right_cancel₀ hA.ne' (h1.symm.trans h2)

example := nal2_2 (Φ := 6) (BFe := 3) (Bδ := 3) two_pos (by norm_num) (by norm_num)

/-- Naloga 2, korak 3: jakosti pri isti gostoti B.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal2-3
besedilo: »Poljski jakosti sta različni: $H_{\mathrm{Fe}} = \dfrac{B}{\mu_0 \mu_{\mathrm{r}}}$ in $H_\delta = \dfrac{B}{\mu_0}$. V reži je $H$ torej $\mu_{\mathrm{r}}$-krat večja.« -/
theorem nal2_3 {B μr HFe Hδ : ℝ} (hm : 0 < μr) (h1 : B = mu0 * μr * HFe) (h2 : B = mu0 * 1 * Hδ) :
    HFe = B / (mu0 * μr) ∧ Hδ = B / mu0 ∧ Hδ = μr * HFe := by
  have m := mu0_pos
  have a : HFe = B / (mu0 * μr) := by rw [h1]; field_simp
  have b : Hδ = B / mu0 := by rw [h2]; field_simp
  exact ⟨a, b, by rw [a, b]; field_simp⟩

example := nal2_3 (B := mu0 * 6) (μr := 2) (HFe := 3) (Hδ := 6) two_pos (by ring) (by ring)

/-- Naloga 2, korak 4: vsota padcev H·l po srednji silnici.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal2-4
besedilo: »Amperov zakon po srednji silnici: $H_{\mathrm{Fe}} l_{\mathrm{Fe}} + H_\delta \delta = N I$.« -/
theorem nal2_4 {N : ℕ} {I l μr δ A Φ : ℝ} (h : Jedro (vzb N I) l μr δ A Φ) :
    ∃ HFe Hδ, Φ = mu0 * μr * HFe * A ∧ Φ = mu0 * 1 * Hδ * A ∧ HFe * l + Hδ * δ = N * I := by
  obtain ⟨V₁, V₂, ⟨B, H, a, b, c⟩, ⟨B', H', a', b', c'⟩, e⟩ := h
  exact ⟨H, H', by rw [a, b], by rw [a', b'], by rw [← c, ← c', e, vzb_eq]⟩

example := nal2_4 (jedro_od one_pos two_pos one_pos three_pos (vzb 3 2))

/-- Naloga 2, korak 5: gostota v reži.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal2-5
besedilo: »Vstavimo: $\dfrac{B}{\mu_0}\left(\dfrac{l_{\mathrm{Fe}}}{\mu_{\mathrm{r}}} + \delta\right) = N I$, torej $B = \dfrac{\mu_0 N I}{\dfrac{l_{\mathrm{Fe}}}{\mu_{\mathrm{r}}} + \delta}$.« -/
theorem nal2_5 {N : ℕ} {I l μr δ A B : ℝ} (hl : 0 < l) (hm : 0 < μr) (hd : 0 < δ) (hA : 0 < A) (h : Jedro (vzb N I) l μr δ A (B * A)) :
    B / mu0 * (l / μr + δ) = N * I ∧ B = mu0 * N * I / (l / μr + δ) := by
  have m := mu0_pos
  have e := (jedro_iff hm hA).1 h
  have k : B / mu0 * (l / μr + δ) = N * I := by rw [← vzb_eq, e]; unfold Rm; field_simp
  exact ⟨k, by rw [eq_div_iff (by positivity), mul_assoc, ← k]; field_simp⟩

example := nal2_5 (N := 3) (I := 2) (l := 1) (μr := 2) (δ := 1) (A := 3) (B := vzb 3 2 / (Rm 1 2 3 + Rm 1 1 3) / 3) one_pos two_pos one_pos three_pos
  (by rw [div_mul_cancel₀ _ (by norm_num)]; exact jedro_od one_pos two_pos one_pos three_pos _)

/-- Naloga 2, korak 6: Ohmov zakon, deljen s presekom, je enačba koraka 5; l/μ_r zraka ima isti upor kot železo.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal2-6
besedilo: »To je Ohmov zakon $\Theta = (R_{\mathrm{Fe}} + R_\delta)\,\Phi$, deljen s presekom; $l_{\mathrm{Fe}}/\mu_{\mathrm{r}}$ je enakovredna dolžina zraka.« -/
theorem nal2_6 {l μr δ A B : ℝ} (hm : 0 < μr) (hA : 0 < A) : (Rm l μr A + Rm δ 1 A) * (B * A) = B / mu0 * (l / μr + δ) ∧
    (Rm l μr A + Rm δ 1 A) * B = B / mu0 * (l / μr + δ) / A ∧ Rm l μr A = Rm (l / μr) 1 A := by
  have m := mu0_pos
  refine ⟨?_, ?_, ?_⟩ <;> unfold Rm <;> field_simp

example := nal2_6 (l := 1) (δ := 1) (B := 1) two_pos three_pos

/-- Naloga 2, korak 7: približek μ₀NI/δ je večji od prave gostote natanko za relativni delež (l/μ_r)/δ, ki gre proti 0, ko gre l/μ_r proti 0.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal2-7
besedilo: »Železo smeš zanemariti, ko je $\dfrac{l_{\mathrm{Fe}}}{\mu_{\mathrm{r}}} \ll \delta$. Tedaj je $B \approx \dfrac{\mu_0 N I}{\delta}$.« -/
theorem nal2_7 {M δ : ℝ} (hM : 0 < M) (hd : 0 < δ) : (∀ x, 0 ≤ x → M / δ / (M / (x + δ)) - 1 = x / δ) ∧
    Filter.Tendsto (fun x => M / (x + δ)) (nhds 0) (nhds (M / δ)) := by
  refine ⟨fun x hx => by have : 0 < x + δ := by positivity
                         field_simp; ring, ?_⟩
  have : ContinuousAt (fun x => M / (x + δ)) 0 := by
    refine ContinuousAt.div continuousAt_const (by fun_prop) (by simpa using hd.ne')
  simpa [ContinuousAt] using this

example := (nal2_7 (M := 2) (δ := 3) two_pos three_pos).1 1 (by norm_num)

/-! ## Naloga 3 -/

/-- Izmerjene točke krivulje magnetenja (B, H). -/
def Tabela (B H : ℝ) : Prop := B = 1.0 ∧ H = 250 ∨ B = 1.2 ∧ H = 400 ∨ B = 1.4 ∧ H = 1000 ∨ B = 1.6 ∧ H = 4000
/-- pomozno -/
theorem jedroH_iff {Θ l δ A B H : ℝ} (hA : 0 < A) : JedroH Θ l δ A B H ↔ Θ = H * l + B / mu0 * δ := by
  have m := mu0_pos
  have k : Rm δ 1 A * (B * A) = B / mu0 * δ := by unfold Rm; field_simp
  constructor
  · rintro ⟨V, h, rfl⟩; rw [(padec_iff one_pos hA).1 h, k]
  · rintro rfl; exact ⟨_, (padec_iff one_pos hA).2 k.symm, rfl⟩
/-- pomozno -/
theorem reza_pi (B : ℝ) : B / mu0 * (0.8 * 10 ^ (-3 : ℤ)) * π = 2000 * B := by unfold mu0; field_simp; norm_num; ring
/-- pomozno -/
theorem tabela_a {H : ℝ} (h : Tabela 1.2 H) : H = 400 := by
  rcases h with ⟨h, _⟩ | ⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩ <;> first | exact h | norm_num at h
/-- pomozno -/
theorem tabela_b {H : ℝ} (h : Tabela 1.6 H) : H = 4000 := by
  rcases h with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, h⟩ <;> first | exact h | norm_num at h
/-- pomozno -/
theorem jedroH_je (l δ B H : ℝ) (N : ℕ) (hN : N ≠ 0) : JedroH (vzb N ((H * l + B / mu0 * δ) / N)) l δ 1 B H :=
  (jedroH_iff one_pos).2 (by rw [vzb_eq]; field_simp)

/-- Naloga 3, korak 1: vzbujanje iz jakosti s krivulje in gostote.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal3-1
besedilo: »$\Theta = H_{\mathrm{Fe}} l_{\mathrm{Fe}} + \dfrac{B}{\mu_0}\,\delta$« -/
theorem nal3_1 {Θ l δ A B H : ℝ} (hA : 0 < A) (h : JedroH Θ l δ A B H) : Θ = H * l + B / mu0 * δ := (jedroH_iff hA).1 h

example := nal3_1 one_pos (jedroH_je 1 2 3 4 5 (by norm_num))

/-- Naloga 3, korak 2: H pri 1,2 T iz tabele.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal3-2
besedilo: »(a) Železo: $400\,\mathrm{A/m} \cdot 0{,}4\,\mathrm{m} = 160\,\mathrm{A}$. Reža: $\dfrac{1{,}2}{4\pi \cdot 10^{-7}} \cdot 0{,}8 \cdot 10^{-3}\,\mathrm{A} \approx 763{,}9\,\mathrm{A}$.« -/
theorem nal3_2 {H : ℝ} (h : Tabela 1.2 H) : H * 0.4 = 400 * 0.4 ∧ H * 0.4 = 160 ∧
    1.2 / mu0 * (0.8 * 10 ^ (-3 : ℤ)) = 1.2 / (4 * π * 10 ^ (-7 : ℤ)) * 0.8 * 10 ^ (-3 : ℤ) ∧ |1.2 / mu0 * (0.8 * 10 ^ (-3 : ℤ)) - 763.9| ≤ 0.05 := by
  rw [tabela_a h]
  exact ⟨rfl, by norm_num, by rw [mu0]; ring, pi_del (reza_pi _) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := nal3_2 (H := 400) (Or.inr (Or.inl ⟨rfl, rfl⟩))

/-- pomozno -/
theorem tok_pi {A B H I : ℝ} (hA : 0 < A) (h : JedroH (vzb 400 I) 0.4 (0.8 * 10 ^ (-3 : ℤ)) A B H) : (vzb 400 I - H * 0.4) * π = 2000 * B ∧ I = vzb 400 I / 400 := by
  refine ⟨?_, by rw [vzb_eq]; norm_num⟩
  rw [(jedroH_iff hA).1 h, ← reza_pi]; ring
/-- pomozno -/
theorem zamik {x a v e : ℝ} (h : |x - a - v| ≤ e) : |x - (a + v)| ≤ e := by rwa [show x - (a + v) = x - a - v by ring]
/-- pomozno -/
theorem del400 {x v e : ℝ} (h : |x - 400 * v| ≤ 400 * e) : |x / 400 - v| ≤ e := by rw [abs_le] at h ⊢; constructor <;> linarith [h.1, h.2]
/-- pomozno -/
theorem tok_a {A H I : ℝ} (hA : 0 < A) (hT : Tabela 1.2 H) (h : JedroH (vzb 400 I) 0.4 (0.8 * 10 ^ (-3 : ℤ)) A 1.2 H) :
    (763.93 : ℝ) + 160 < vzb 400 I ∧ vzb 400 I < 763.95 + 160 := by
  have e := (tok_pi hA h).1
  rw [tabela_a hT] at e
  have := abs_le.1 (pi_del (v := 763.94) (e := 0.005) e (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  constructor <;> linarith [this.1, this.2]
/-- pomozno -/
theorem tok_b {A H I : ℝ} (hA : 0 < A) (hT : Tabela 1.6 H) (h : JedroH (vzb 400 I) 0.4 (0.8 * 10 ^ (-3 : ℤ)) A 1.6 H) :
    (1018.58 : ℝ) + 1600 < vzb 400 I ∧ vzb 400 I < 1018.6 + 1600 := by
  have e := (tok_pi hA h).1
  rw [tabela_b hT] at e
  have := abs_le.1 (pi_del (v := 1018.592) (e := 0.005) e (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  constructor <;> linarith [this.1, this.2]
/-- pomozno -/
theorem tok_a_je : JedroH (vzb 400 ((400 * 0.4 + 1.2 / mu0 * (0.8 * 10 ^ (-3 : ℤ))) / (400 : ℕ))) 0.4 (0.8 * 10 ^ (-3 : ℤ)) 1 1.2 400 :=
  jedroH_je _ _ _ _ _ (by norm_num)
/-- pomozno -/
theorem tok_b_je : JedroH (vzb 400 ((4000 * 0.4 + 1.6 / mu0 * (0.8 * 10 ^ (-3 : ℤ))) / (400 : ℕ))) 0.4 (0.8 * 10 ^ (-3 : ℤ)) 1 1.6 4000 :=
  jedroH_je _ _ _ _ _ (by norm_num)

/-- Naloga 3, korak 3.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal3-3
besedilo: »$\Theta \approx 160\,\mathrm{A} + 763{,}9\,\mathrm{A} = 923{,}9\,\mathrm{A}$, $I = \dfrac{923{,}9\,\mathrm{A}}{400} \approx 2{,}31\,\mathrm{A}$.« -/
theorem nal3_3 {A H I : ℝ} (hA : 0 < A) (hT : Tabela 1.2 H) (h : JedroH (vzb 400 I) 0.4 (0.8 * 10 ^ (-3 : ℤ)) A 1.2 H) :
    (160 + 763.9 : ℝ) = 923.9 ∧ |vzb 400 I - 923.9| ≤ 0.05 ∧ I = vzb 400 I / 400 ∧ |923.9 / 400 - 2.31| ≤ (0.005 : ℝ) ∧ |I - 2.31| ≤ 0.005 := by
  obtain ⟨a, b⟩ := tok_a hA hT h
  have e := (tok_pi hA h).2
  refine ⟨by norm_num, by rw [abs_le]; constructor <;> linarith, e, by norm_num [abs_le], ?_⟩
  rw [e, abs_le]; constructor <;> linarith

example := nal3_3 one_pos (Or.inr (Or.inl ⟨rfl, rfl⟩)) tok_a_je

/-- Naloga 3, korak 4: H pri 1,6 T iz tabele.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal3-4
besedilo: »(b) Železo: $4000\,\mathrm{A/m} \cdot 0{,}4\,\mathrm{m} = 1600\,\mathrm{A}$. Reža: $\dfrac{1{,}6}{4\pi \cdot 10^{-7}} \cdot 0{,}8 \cdot 10^{-3}\,\mathrm{A} \approx 1018{,}6\,\mathrm{A}$.« -/
theorem nal3_4 {H : ℝ} (h : Tabela 1.6 H) : H * 0.4 = 4000 * 0.4 ∧ H * 0.4 = 1600 ∧
    1.6 / mu0 * (0.8 * 10 ^ (-3 : ℤ)) = 1.6 / (4 * π * 10 ^ (-7 : ℤ)) * 0.8 * 10 ^ (-3 : ℤ) ∧ |1.6 / mu0 * (0.8 * 10 ^ (-3 : ℤ)) - 1018.6| ≤ 0.05 := by
  rw [tabela_b h]
  exact ⟨rfl, by norm_num, by rw [mu0]; ring, pi_del (reza_pi _) (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩

example := nal3_4 (H := 4000) (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩)))

/-- Naloga 3, korak 5.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal3-5
besedilo: »$\Theta \approx 1600\,\mathrm{A} + 1018{,}6\,\mathrm{A} = 2618{,}6\,\mathrm{A}$, $I = \dfrac{2618{,}6\,\mathrm{A}}{400} \approx 6{,}55\,\mathrm{A}$.« -/
theorem nal3_5 {A H I : ℝ} (hA : 0 < A) (hT : Tabela 1.6 H) (h : JedroH (vzb 400 I) 0.4 (0.8 * 10 ^ (-3 : ℤ)) A 1.6 H) :
    (1600 + 1018.6 : ℝ) = 2618.6 ∧ |vzb 400 I - 2618.6| ≤ 0.05 ∧ I = vzb 400 I / 400 ∧ |2618.6 / 400 - 6.55| ≤ (0.005 : ℝ) ∧ |I - 6.55| ≤ 0.005 := by
  obtain ⟨a, b⟩ := tok_b hA hT h
  have e := (tok_pi hA h).2
  refine ⟨by norm_num, by rw [abs_le]; constructor <;> linarith, e, by norm_num [abs_le], ?_⟩
  rw [e, abs_le]; constructor <;> linarith

example := nal3_5 one_pos (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩))) tok_b_je

/-- Naloga 3, korak 6: linearni model s permeabilnostjo μ_r, pri kateri je pri 1,2 T jakost 400: vzbujanje je sorazmerno z B.
trditev: UNI-UMFE-ET1/magnetni-krogi#nal3-6
besedilo: »(c) V linearnem modelu je $\Theta$ sorazmeren z $B$: $\Theta \approx 923{,}9\,\mathrm{A} \cdot \dfrac{1{,}6}{1{,}2} \approx 1231{,}9\,\mathrm{A}$, $I \approx \dfrac{1231{,}9\,\mathrm{A}}{400} \approx 3{,}08\,\mathrm{A}$.« -/
theorem nal3_6 {A μr I J : ℝ} (hA : 0 < A) (hm : 0 < μr) (hμ : 1.2 = mu0 * μr * 400) (h : Jedro (vzb 400 I) 0.4 μr (0.8 * 10 ^ (-3 : ℤ)) A (1.2 * A))
    (h' : Jedro (vzb 400 J) 0.4 μr (0.8 * 10 ^ (-3 : ℤ)) A (1.6 * A)) :
    vzb 400 J = vzb 400 I * (1.6 / 1.2) ∧ |923.9 * (1.6 / 1.2) - 1231.9| ≤ (0.05 : ℝ) ∧ |vzb 400 J - 1231.9| ≤ 0.05 ∧ J = vzb 400 J / 400 ∧
      |J - 3.08| ≤ 0.005 := by
  have e := (jedro_iff hm hA).1 h
  have e' := (jedro_iff hm hA).1 h'
  have r : vzb 400 J = vzb 400 I * (1.6 / 1.2) := by rw [e, e']; ring
  have g : JedroH (vzb 400 I) 0.4 (0.8 * 10 ^ (-3 : ℤ)) A 1.2 400 := by
    obtain ⟨V₁, V₂, ⟨B, H, a, b, c⟩, d, k⟩ := h
    have m := mu0_pos
    have hB : B = 1.2 := (mul_right_cancel₀ hA.ne' a).symm
    have hH : H = 400 := mul_left_cancel₀ (mul_pos m hm).ne' (by rw [← b, hB, hμ])
    exact ⟨V₂, d, by rw [← k, c, hH]⟩
  obtain ⟨a, b⟩ := tok_a hA (Or.inr (Or.inl ⟨rfl, rfl⟩)) g
  have s : J = vzb 400 J / 400 := by rw [vzb_eq]; norm_num
  have t : |vzb 400 J - 1231.9| ≤ 0.05 := by rw [r, abs_le]; constructor <;> linarith
  refine ⟨r, by norm_num [abs_le], t, s, ?_⟩
  rw [abs_le] at t; rw [s, abs_le]; constructor <;> linarith [t.1, t.2]

/-- pomozno -/
theorem jedro_tok {l μr δ A Φ : ℝ} (hm : 0 < μr) (hA : 0 < A) (N : ℕ) (hN : N ≠ 0) : Jedro (vzb N ((Rm l μr A + Rm δ 1 A) * Φ / N)) l μr δ A Φ :=
  (jedro_iff hm hA).2 (by rw [vzb_eq]; field_simp)

example := nal3_6 (μr := 1.2 / (mu0 * 400)) one_pos (by have := mu0_pos; positivity) (by have := mu0_pos; field_simp)
  (jedro_tok (by have := mu0_pos; positivity) one_pos 400 (by norm_num)) (jedro_tok (by have := mu0_pos; positivity) one_pos 400 (by norm_num))

/-- Naloga 3, korak 7: deleža železa v vzbujanju in relativni permeabilnosti B/(μ₀H).
trditev: UNI-UMFE-ET1/magnetni-krogi#nal3-7
besedilo: »Razlika: pri $1{,}2\,\mathrm{T}$ železo porabi le $160\,\mathrm{A}$ od $924\,\mathrm{A}$ (okoli $17\,\%$), pri $1{,}6\,\mathrm{T}$ pa $1600\,\mathrm{A}$ od $2619\,\mathrm{A}$ (okoli $61\,\%$). Železo je nasičeno, njegov $\mu_{\mathrm{r}}$ je padel z okoli $2390$ na okoli $320$« -/
theorem nal3_7 {A H H' I J μa μb : ℝ} (hA : 0 < A) (hT : Tabela 1.2 H) (h : JedroH (vzb 400 I) 0.4 (0.8 * 10 ^ (-3 : ℤ)) A 1.2 H)
    (hT' : Tabela 1.6 H') (h' : JedroH (vzb 400 J) 0.4 (0.8 * 10 ^ (-3 : ℤ)) A 1.6 H') (ha : 1.2 = mu0 * μa * H) (hb : 1.6 = mu0 * μb * H') :
    H * 0.4 = 160 ∧ |vzb 400 I - 924| ≤ 0.5 ∧ |H * 0.4 / vzb 400 I - 0.17| ≤ 0.005 ∧ H' * 0.4 = 1600 ∧ |vzb 400 J - 2619| ≤ 0.5 ∧
      |H' * 0.4 / vzb 400 J - 0.61| ≤ 0.005 ∧ |μa - 2390| ≤ 5 ∧ |μb - 320| ≤ 5 := by
  obtain ⟨a, b⟩ := tok_a hA hT h
  obtain ⟨c, d⟩ := tok_b hA hT' h'
  rw [tabela_a hT] at ha ⊢
  rw [tabela_b hT'] at hb ⊢
  have p : 0 < vzb 400 I := by linarith
  have q : 0 < vzb 400 J := by linarith
  have u : μa * π = 7500 := by unfold mu0 at ha; norm_num at ha ⊢; linarith
  have v : μb * π = 1000 := by unfold mu0 at hb; norm_num at hb ⊢; linarith
  refine ⟨by norm_num, by rw [abs_le]; constructor <;> linarith, ?_, by norm_num, by rw [abs_le]; constructor <;> linarith, ?_,
    pi_del u (by norm_num) (by norm_num) (by norm_num) (by norm_num), pi_del v (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  · rw [abs_le, le_sub_iff_add_le, sub_le_iff_le_add, le_div_iff₀ p, div_le_iff₀ p]; constructor <;> linarith
  · rw [abs_le, le_sub_iff_add_le, sub_le_iff_le_add, le_div_iff₀ q, div_le_iff₀ q]; constructor <;> linarith

example := nal3_7 (μa := 1.2 / (mu0 * 400)) (μb := 1.6 / (mu0 * 4000)) one_pos (Or.inr (Or.inl ⟨rfl, rfl⟩)) tok_a_je (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩))) tok_b_je
  (by have := mu0_pos; field_simp) (by have := mu0_pos; field_simp)

/-! ## Bolj natančno -/

/-- Bolj natančno: vsota padcev n odsekov z istim pretokom je NI; ker je H_kl_k = V_k = R_kΦ, se upori seštejejo. V razcepišču je vsota pretokov 0
natanko tedaj, ko priteče toliko, kot odteče.
trditev: UNI-UMFE-ET1/magnetni-krogi#kirchhoff
besedilo: »Amperov zakon po sklenjeni zanki skozi odseke da $\sum_k H_k l_k = N I$. Ker je $H_k l_k = V_{\mathrm{m},k}$, je to drugi Kirchhoffov zakon.« -/
theorem kirchhoff {n N : ℕ} {I Φ : ℝ} (l μr A H V : Fin n → ℝ) (hm : ∀ k, 0 < μr k) (hA : ∀ k, 0 < A k) (hF : ∀ k, Φ = mu0 * μr k * H k * A k)
    (hV : ∀ k, V k = H k * l k) (h : ∑ k, H k * l k = vzb N I) : ∑ k, V k = N * I ∧ N * I = (∑ k, Rm (l k) (μr k) (A k)) * Φ := by
  refine ⟨by rw [← vzb_eq, ← h]; exact Finset.sum_congr rfl fun k _ => hV k, ?_⟩
  rw [← vzb_eq, ← h, Finset.sum_mul]
  exact Finset.sum_congr rfl fun k _ => (padec_iff (hm k) (hA k)).1 ⟨_, H k, hF k, rfl, rfl⟩

example := kirchhoff (N := 2) (I := 5) (Φ := mu0 * 1 * 5 * 1) (![1, 1]) (![1, 1]) (![1, 1]) (![5, 5]) (![5, 5]) (fun k => by fin_cases k <;> norm_num)
  (fun k => by fin_cases k <;> norm_num) (fun k => by fin_cases k <;> norm_num) (fun k => by fin_cases k <;> norm_num)
  (by rw [vzb_eq]; norm_num [Fin.sum_univ_two])

/-- Bolj natančno: enačba jedra z režo je v ravnini (H, B) premica B = (μ₀/δ)(Θ − Hl); delovna točka je njeno presečišče s krivuljo B = f(H).
trditev: UNI-UMFE-ET1/magnetni-krogi#delovna-premica
besedilo: »Za jedro z režo velja $\Theta = H_{\mathrm{Fe}} l_{\mathrm{Fe}} + \dfrac{B}{\mu_0}\,\delta$. To je premica v ravnini $(H, B)$; njeno presečišče s krivuljo magnetenja je delovna točka.« -/
theorem delovna_premica {l δ A Θ : ℝ} (hd : 0 < δ) (hA : 0 < A) (f : ℝ → ℝ) (H B : ℝ) :
    (JedroH Θ l δ A B H ↔ Θ = H * l + B / mu0 * δ) ∧ (JedroH Θ l δ A B H ↔ B = -(mu0 * l / δ) * H + mu0 * Θ / δ) ∧
      (JedroH Θ l δ A B H ∧ B = f H ↔ B = f H ∧ f H = -(mu0 * l / δ) * H + mu0 * Θ / δ) := by
  have m := mu0_pos
  have k : JedroH Θ l δ A B H ↔ B = -(mu0 * l / δ) * H + mu0 * Θ / δ := by
    rw [jedroH_iff hA]; constructor <;> intro h
    · rw [h]; field_simp; ring
    · rw [h]; field_simp; ring
  refine ⟨jedroH_iff hA, k, ?_⟩
  rw [k]; constructor
  · rintro ⟨a, b⟩; exact ⟨b, by rw [← b]; exact a⟩
  · rintro ⟨a, b⟩; exact ⟨by rw [← b]; exact a, a⟩

example := delovna_premica (l := 1) (Θ := 5) two_pos one_pos (fun h => h) 1 1

/-- Pogled naprej: induktivnost NΦ/I je N²/R_m; z dodano režo je manjša.
trditev: UNI-UMFE-ET1/magnetni-krogi#induktivnost
besedilo: »induktivnost tuljave na jedru $L = N^2/R_{\mathrm{m}}$. Reža zato zmanjša induktivnost« -/
theorem induktivnost {l μr δ A Φ Φ' I : ℝ} {N : ℕ} (hN : 0 < N) (hl : 0 < l) (hm : 0 < μr) (hd : 0 < δ) (hA : 0 < A) (hI : 0 < I)
    (h : Padec l μr A Φ (vzb N I)) (h' : Jedro (vzb N I) l μr δ A Φ') : N * Φ / I = N ^ 2 / Rm l μr A ∧ N * Φ' / I < N * Φ / I := by
  have p := Rm_pos hl hm hA
  have q := Rm_pos hd one_pos hA
  have n : (0 : ℝ) < N := by exact_mod_cast hN
  have a : Φ = N * I / Rm l μr A := (obrazci_1 hl hm hA h).2
  have b : Φ' = N * I / (Rm l μr A + Rm δ 1 A) := by
    rw [eq_div_iff (by positivity), ← vzb_eq, (jedro_iff hm hA).1 h', mul_comm]
  refine ⟨by rw [a]; field_simp, ?_⟩
  have : Φ' < Φ := by rw [a, b]; exact div_lt_div_of_pos_left (by positivity) p (by linarith)
  gcongr

example := induktivnost (N := 3) (by norm_num) one_pos two_pos one_pos three_pos two_pos (padec_od one_pos two_pos three_pos (vzb 3 2))
  (jedro_od one_pos two_pos one_pos three_pos (vzb 3 2))

/-! ## Preveri se -/

/-- Vprašanje 1: magnetni upor strogo raste z dolžino, pada s presekom in s permeabilnostjo.
trditev: UNI-UMFE-ET1/magnetni-krogi#kviz-upor
besedilo: »$R_{\mathrm{m}} = \dfrac{l}{\mu_0 \mu_{\mathrm{r}} A}$: daljša pot ga poveča, večji presek in večja permeabilnost ga zmanjšata.« -/
theorem kviz_upor {l l' μ μ' A A' : ℝ} (hl : 0 < l) (hm : 0 < μ) (hA : 0 < A) (h1 : l < l') (h2 : μ < μ') (h3 : A < A') :
    Rm l μ A = l / (mu0 * μ * A) ∧ Rm l μ A < Rm l' μ A ∧ Rm l μ A' < Rm l μ A ∧ Rm l μ' A < Rm l μ A := by
  have m := mu0_pos
  refine ⟨rfl, ?_, ?_, ?_⟩ <;> unfold Rm
  · gcongr
  · gcongr
  · gcongr

example := kviz_upor one_pos one_pos one_pos one_lt_two one_lt_two one_lt_two

/-- Vprašanje 2: jedri z istim vzbujanjem; pretok v jedru z režo je petkrat manjši. Enakovredni dolžini zraka sta 0,2 mm in 1,0 mm.
trditev: UNI-UMFE-ET1/magnetni-krogi#kviz-reza
besedilo: »Železo ustreza $0{,}2\,\mathrm{m} / 1000 = 0{,}2\,\mathrm{mm}$ zraka. Jedro B ima enakovredno $0{,}2 + 0{,}8 = 1{,}0\,\mathrm{mm}$ zraka, torej $5$-krat večji upor in $5$-krat manjši pretok.« -/
theorem kviz_reza {Θ A Φ Φ' : ℝ} (hA : 0 < A) (h : Padec 0.2 1000 A Φ Θ) (h' : Jedro Θ 0.2 1000 (0.8 * 10 ^ (-3 : ℤ)) A Φ') :
    (0.2 / 1000 : ℝ) = 0.2 * 10 ^ (-3 : ℤ) ∧ (0.2 + 0.8 : ℝ) = 1.0 ∧
      Rm 0.2 1000 A + Rm (0.8 * 10 ^ (-3 : ℤ)) 1 A = Rm (1.0 * 10 ^ (-3 : ℤ)) 1 A ∧
      Rm 0.2 1000 A + Rm (0.8 * 10 ^ (-3 : ℤ)) 1 A = 5 * Rm 0.2 1000 A ∧ Φ' = Φ / 5 := by
  have m := mu0_pos
  have p := Rm_pos (l := 0.2) (μr := 1000) (by norm_num) (by norm_num) hA
  have r : Rm 0.2 1000 A + Rm (0.8 * 10 ^ (-3 : ℤ)) 1 A = 5 * Rm 0.2 1000 A := by unfold Rm; field_simp; norm_num
  refine ⟨by norm_num, by norm_num, by unfold Rm; field_simp; norm_num, r, ?_⟩
  have a := (padec_iff (by norm_num) hA).1 h
  have b := (jedro_iff (by norm_num) hA).1 h'
  rw [r, a] at b
  have := mul_left_cancel₀ p.ne' (show Rm 0.2 1000 A * Φ = Rm 0.2 1000 A * (5 * Φ') by linarith)
  linarith

example := kviz_reza one_pos (padec_od (by norm_num) (by norm_num) one_pos 5) (jedro_od (by norm_num) (by norm_num) (by norm_num) one_pos 5)

/-- Vprašanje 2, napačna pot: razmerje reže in enakovrednega zraka je 4, razmerje uporov jeder pa 5.
trditev: UNI-UMFE-ET1/magnetni-krogi#kviz-stiri
besedilo: »Razmerje reže in enakovrednega zraka železa je res $4$, a jedro B ima oba upora zaporedno: železo in režo.« -/
theorem kviz_stiri {A : ℝ} (hA : 0 < A) : (0.8 * 10 ^ (-3 : ℤ) / (0.2 / 1000) : ℝ) = 4 ∧
    (Rm 0.2 1000 A + Rm (0.8 * 10 ^ (-3 : ℤ)) 1 A) / Rm 0.2 1000 A = 5 := by
  have m := mu0_pos
  refine ⟨by norm_num, ?_⟩
  unfold Rm; field_simp; norm_num

example := kviz_stiri one_pos

/-- Vprašanje 3: Ohmov zakon da količnik, obrnjeni obrazec R_mΘ pa ne; v krogu naloge je na stranskem stebru napetost 360 A in ne vstavljenih 600 A.
trditev: UNI-UMFE-ET1/magnetni-krogi#kviz-ohm
besedilo: »Ohmov zakon je $\Phi = \Theta/R_{\mathrm{m}}$; deljenje je pravilno. Napaka je v tem, katero napetost je vstavila.« -/
theorem kviz_ohm {R Φ Θ Φs Φ₁ Φ₂ : ℝ} (hR : R ≠ 0) (h : Θ = R * Φ) (k : Razvejan 600 (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ Φ₂) :
    Φ = Θ / R ∧ (600 / (4 * 10 ^ 5) : ℝ) ≠ 4 * 10 ^ 5 * 600 ∧ 4 * 10 ^ 5 * Φ₁ = 360 ∧ (360 : ℝ) ≠ 600 := by
  obtain ⟨a, b, c⟩ := k; norm_num at b c
  exact ⟨by rw [h]; field_simp, by norm_num, by linarith, by norm_num⟩

example := kviz_ohm (R := 2) (Φ := 3) (Θ := 6) two_ne_zero (by norm_num) (by have := dusilka_je; rwa [dusilka_1.2] at this)

/-- Vprašanje 3, napačna pot: 600/(4·10⁵) = 1,5 mWb bi bilo več od pretoka 1,2 mWb v srednjem stebru, veji pa ga skupaj ne presežeta.
trditev: UNI-UMFE-ET1/magnetni-krogi#kviz-prevec
besedilo: »Pretok $1{,}5\,\mathrm{mWb}$ v eni veji bi bil večji od vsega pretoka $1{,}2\,\mathrm{mWb}$, kar krši prvi Kirchhoffov zakon.« -/
theorem kviz_prevec {Φs Φ₁ Φ₂ : ℝ} (h : Razvejan (vzb 300 2) (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ Φ₂) :
    (600 / (4 * 10 ^ 5) : ℝ) = 1.5 * 10 ^ (-3 : ℤ) ∧ Φs = 1.2 * 10 ^ (-3 : ℤ) ∧ Φs < 1.5 * 10 ^ (-3 : ℤ) ∧ Φ₁ ≤ Φs := by
  rw [(dusilka h).1, (dusilka h).2.1]; norm_num

example := kviz_prevec dusilka_je

/-- Vprašanje 3, odgovor: krog z Θ = 600.
trditev: UNI-UMFE-ET1/magnetni-krogi#kviz-pravilno
besedilo: »Pravilno: $\Phi_{\mathrm{s}} = 1{,}2\,\mathrm{mWb}$, $V_{\mathrm{p}} = 360\,\mathrm{A}$, $\Phi_1 = 360/(4 \cdot 10^{5}) = 0{,}9\,\mathrm{mWb}$.« -/
theorem kviz_pravilno {Φs Φ₁ Φ₂ : ℝ} (h : Razvejan 600 (2 * 10 ^ 5) (4 * 10 ^ 5) (1.2 * 10 ^ 6) Φs Φ₁ Φ₂) :
    Φs = 1.2 * 10 ^ (-3 : ℤ) ∧ 4 * 10 ^ 5 * Φ₁ = 360 ∧ Φ₁ = 360 / (4 * 10 ^ 5) ∧ Φ₁ = 0.9 * 10 ^ (-3 : ℤ) := by
  obtain ⟨a, b, c⟩ := h; norm_num at b c
  exact ⟨by norm_num; linarith, by linarith, by norm_num; linarith, by norm_num; linarith⟩

example := kviz_pravilno (by have := dusilka_je; rwa [dusilka_1.2] at this)

/-- Vprašanje 4: odgovor.
trditev: UNI-UMFE-ET1/magnetni-krogi#kviz-tok
besedilo: »$\Theta = 250 \cdot 2\,\mathrm{A} = 500\,\mathrm{A}$, $\Phi = \dfrac{500\,\mathrm{A}}{2{,}5 \cdot 10^{6}\,\mathrm{A/Wb}} = 2 \cdot 10^{-4}\,\mathrm{Wb}$.« -/
theorem kviz_tok {Φ : ℝ} (h : vzb 250 2 = 2.5 * 10 ^ 6 * Φ) : vzb 250 2 = 500 ∧ Φ = 500 / (2.5 * 10 ^ 6) ∧ Φ = 2 * 10 ^ (-4 : ℤ) := by
  rw [vzb_eq] at h ⊢; norm_num at h; exact ⟨by norm_num, by norm_num; linarith, by norm_num; linarith⟩

example := kviz_tok (Φ := 2 * 10 ^ (-4 : ℤ)) (by rw [vzb_eq]; norm_num)

/-- Vprašanje 4, napačna pot: I/R_m = 0,8 µWb je 250-krat premalo.
trditev: UNI-UMFE-ET1/magnetni-krogi#kviz-brez-n
besedilo: »To je $I/R_{\mathrm{m}}$: manjka število ovojev. Vzbujanje je $\Theta = N I$.« -/
theorem kviz_brez_n {Φ : ℝ} (h : vzb 250 2 = 2.5 * 10 ^ 6 * Φ) : (2 / (2.5 * 10 ^ 6) : ℝ) = 0.8 * 10 ^ (-6 : ℤ) ∧ Φ = 250 * (2 / (2.5 * 10 ^ 6)) ∧
    Φ ≠ 2 / (2.5 * 10 ^ 6) ∧ vzb 250 2 = 250 * 2 := by
  rw [(kviz_tok h).2.2, vzb_eq]; norm_num

example := kviz_brez_n (Φ := 2 * 10 ^ (-4 : ℤ)) (by rw [vzb_eq]; norm_num)

/-- Vprašanje 4, napačna pot: produkt Θ·R_m.
trditev: UNI-UMFE-ET1/magnetni-krogi#kviz-produkt
besedilo: »To je produkt $\Theta \cdot R_{\mathrm{m}}$. Pretok dobiš z deljenjem, kot tok pri Ohmovem zakonu.« -/
theorem kviz_produkt {Φ : ℝ} (h : vzb 250 2 = 2.5 * 10 ^ 6 * Φ) : vzb 250 2 * (2.5 * 10 ^ 6) = 1.25 * 10 ^ 9 ∧ Φ = vzb 250 2 / (2.5 * 10 ^ 6) ∧
    Φ ≠ 1.25 * 10 ^ 9 := by
  rw [(kviz_tok h).2.2, vzb_eq]; norm_num

example := kviz_produkt (Φ := 2 * 10 ^ (-4 : ℤ)) (by rw [vzb_eq]; norm_num)

end Evklid.Lekcije.UNI_UMFE_ET1.MagnetniKrogi
