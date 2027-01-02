/-
vir: content/lessons/UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov.md
sha256: 41f150d8c229002c970c4ec1a54dd9ae01e621299e5394e89cea3d140e8fe0f5
Model: sile so v N, dolžine v mm, napetosti in modul E v MPa = N/mm², delo na enoto prostornine v MPa = MJ/m³, energije nihala v J, mase v kg, višine v m, cene v €. Prečni presek palice
(`presek`) je ploščina kroga (Lebesguova mera v ravnini). Prožno območje (`Elast`) je Hookov zakon F/S₀ = E·(ΔL/L₀); da ga jeklo pod mejo tečenja izpolnjuje, je predpostavka. Pri
enakomerni plastični deformaciji je predpostavka stalna prostornina S·L = S₀·L₀. Charpyjev preizkus z izgubami (`CharpyIzgube`) je ohranitev energije pri prostem nihaju in pri nihaju z epruveto,
z istimi izgubami W. Vickersov vtisk je štiristrana piramida s kvadratno osnovno ploskvijo in kotom 136° med nasprotnima ploskvama.
»≈« so meje na pol enote zadnjega zapisanega mesta (57,75 → 57,8 točno na polovici), za natančno vrednost in za račun z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: potek krivulje σ–ε po meji sorazmernosti (vrat, utrjevanje, padec sile), dogovorna meja tečenja kot presečišče s premico, prečni raztezek in Poissonovo število, vrednosti E, R_e in R_m
za posamezna jekla (podatki), ocena R_m ≈ 3,3·HV (izkustvena), vpliv toplotne obdelave, martenzit in popuščanje, prehodna temperatura, izbira ponudbe B po oznaki J2, zgodba o ladjah,
analogije, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_MATINZ.MehanskeLastnostiMaterialov

open Real MeasureTheory Set

/-! ## Orodje -/

/-- pomozno -/
theorem delj {a b x e : ℝ} (hb : 0 < b) (h1 : (x - e) * b < a) (h2 : a < (x + e) * b) : |a / b - x| < e := by
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hb, div_lt_iff₀ hb]
  constructor <;> linarith

/-- pomozno -/
theorem kor {x a e : ℝ} (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩

/-- Prečni presek okrogle palice s premerom d: ploščina kroga s polmerom d/2. -/
noncomputable def presek (d : ℝ) : ℝ := volume.real (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (d / 2))

/-- pomozno -/
theorem presek_eq {d : ℝ} (hd : 0 ≤ d) : presek d = π * d ^ 2 / 4 := by
  rw [presek, Measure.real, EuclideanSpace.volume_ball_fin_two, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal (by linarith),
    ENNReal.toReal_ofReal pi_pos.le]
  ring

/-- pomozno -/
theorem presek_poz {d : ℝ} (hd : 0 < d) : 0 < presek d := by rw [presek_eq hd.le]; have := pi_pos; positivity

/-- pomozno -/
theorem nap {F d x e : ℝ} (hd : 0 < d) (h1 : (x - e) * (π * d ^ 2 / 4) < F) (h2 : F < (x + e) * (π * d ^ 2 / 4)) : |F / presek d - x| < e :=
  delj (presek_poz hd) (by rwa [presek_eq hd.le]) (by rwa [presek_eq hd.le])

/-- Hookov zakon za palico s premerom d in merilno dolžino L₀, ki jo sila F podaljša za ΔL. -/
def Elast (E F d L₀ ΔL : ℝ) : Prop := F / presek d = E * (ΔL / L₀)

/-- pomozno -/
theorem elast_iff {E F d L₀ ΔL : ℝ} (hE : E ≠ 0) (hL : L₀ ≠ 0) : Elast E F d L₀ ΔL ↔ ΔL = F / presek d / E * L₀ := by
  rw [Elast]
  constructor
  · intro h; rw [h]; field_simp
  · rintro rfl; field_simp

/-- Nihalo z maso m pade z višine h₁ (hitrost v₁ tik pred udarcem) in se po udarcu s hitrostjo v₂ dvigne do h₂; preizkušanec porabi KV = razlika kinetičnih energij. -/
def Charpy (m g h₁ h₂ KV : ℝ) : Prop :=
  ∃ v₁ v₂ : ℝ, m * g * h₁ = 1 / 2 * m * v₁ ^ 2 ∧ 1 / 2 * m * v₂ ^ 2 = m * g * h₂ ∧ KV = 1 / 2 * m * v₁ ^ 2 - 1 / 2 * m * v₂ ^ 2

/-- pomozno -/
theorem charpy_iff {m g h₁ h₂ KV : ℝ} (hg : 0 ≤ g) (h1 : 0 ≤ h₁) (h2 : 0 ≤ h₂) : Charpy m g h₁ h₂ KV ↔ KV = m * g * (h₁ - h₂) := by
  constructor
  · rintro ⟨v, w, a, b, c⟩; rw [c, ← a, b]; ring
  · intro h
    refine ⟨√(2 * g * h₁), √(2 * g * h₂), ?_, ?_, ?_⟩
    all_goals simp only [Real.sq_sqrt (show 0 ≤ 2 * g * h₁ by positivity), Real.sq_sqrt (show 0 ≤ 2 * g * h₂ by positivity)]
    all_goals first | (rw [h]; ring) | ring

/-- pomozno -/
theorem linearna (c x : ℝ) : HasDerivAt (fun y => c * y) c x := by simpa using (hasDerivAt_id' x).const_mul c

/-- Ploščine po poti: presek je sorazmeren s kvadratom premera.
pomozno -/
theorem presek_razmerje {d e : ℝ} (hd : 0 < d) (he : 0 ≤ e) : presek e / presek d = (e / d) ^ 2 := by
  rw [presek_eq hd.le, presek_eq he]; have := pi_pos; field_simp

/-- Zaokroženi preseki palic s premeri 8, 10, 12 in 21 mm ter vratu 6 mm.
pomozno -/
theorem preseki : |presek 8 - 50.27| < 0.005 ∧ |presek 10 - 78.54| < 0.005 ∧ |presek 12 - 113.1| < 0.05 ∧ |presek 21 - 346.4| < 0.05 ∧ |presek 6 - 28.27| < 0.005 := by
  have := pi_meji
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> rw [presek_eq (by norm_num), abs_lt] <;> constructor <;> linarith

/-- Prosti nihaj izgubi energijo W (z višine h₁ na h₀), nihaj z epruveto porabi KV in izgubi isto energijo W (z višine h₁ na h₂). -/
def CharpyIzgube (m g h₁ h₀ h₂ KV : ℝ) : Prop := ∃ W, m * g * h₁ = W + m * g * h₀ ∧ m * g * h₁ = KV + W + m * g * h₂

/-- pomozno -/
theorem izgube_iff {m g h₁ h₀ h₂ KV : ℝ} : CharpyIzgube m g h₁ h₀ h₂ KV ↔ KV = m * g * (h₀ - h₂) := by
  constructor
  · rintro ⟨W, a, b⟩; linarith
  · intro h; exact ⟨m * g * h₁ - m * g * h₀, by ring, by rw [h]; ring⟩

/-! ## Razlaga -/

/-- Napetost in raztezek epruvete (d₀ = 10 mm, L₀ = 50 mm). Večja epruveta iz n vzporednih in k zaporednih enakih delov: sile in preseki ter dolžine in podaljški se seštejejo,
napetost in raztezek ostaneta. Vrednost 78,54 je zaokrožena.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#napetost-in-raztezek
besedilo: »silo delimo s prvotnim presekom $S_0 = \pi d_0^2/4 = 78{,}54\,\mathrm{mm^2}$. Dobimo **inženirsko (nazivno) napetost** $\sigma = F/S_0$ v $\mathrm{MPa}$ ($1\,\mathrm{MPa} = 1\,\mathrm{N/mm^2}$). Pri $12{,}0\,\mathrm{kN}$ je $\sigma \approx 152{,}8\,\mathrm{MPa}$. Podaljšek delimo z $L_0$ in dobimo **raztezek** (relativni podaljšek) $\varepsilon = \Delta L/L_0 = 7{,}28 \cdot 10^{-4}$. Tako rezultat ni odvisen od velikosti epruvete.« -/
theorem napetost_in_raztezek (n k : ℕ) (hn : 0 < n) (hk : 0 < k) (F S L x : ℝ) : presek 10 = π * 10 ^ 2 / 4 ∧ |presek 10 - 78.54| < 0.005 ∧ (1e6 : ℝ) = 1 / 0.001 ^ 2 ∧
    |12000 / presek 10 - 152.8| < 0.05 ∧ (0.0364 : ℝ) / 50 = 7.28e-4 ∧ (∑ _ : Fin n, F) / (∑ _ : Fin n, S) = F / S ∧ (∑ _ : Fin k, x) / (∑ _ : Fin k, L) = x / L := by
  have a : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  have b : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  have := pi_meji
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  exact ⟨presek_eq (by norm_num), preseki.2.1, by norm_num, nap (by norm_num) (by linarith) (by linarith), by norm_num, mul_div_mul_left _ _ a, mul_div_mul_left _ _ b⟩

example := napetost_in_raztezek 3 5 (by norm_num) (by norm_num) 12000 78.54 50 0.0364

/-- pomozno -/
theorem modul_iz_meritve {E F d L₀ ΔL : ℝ} (hL : 0 < L₀) (hx : 0 < ΔL) : Elast E F d L₀ ΔL ↔ E = F / presek d / (ΔL / L₀) := by
  rw [Elast, eq_div_iff (by positivity)]
  exact eq_comm

/-- Modul iz meritve 12 kN in 0,0364 mm, natančno in z zaokroženima vrednostma.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#modul-epruvete
besedilo: »Za našo epruveto je $E = 152{,}8\,\mathrm{MPa} / 7{,}28 \cdot 10^{-4} \approx 2{,}10 \cdot 10^5\,\mathrm{MPa} = 210\,\mathrm{GPa}$« -/
theorem modul_epruvete (E : ℝ) (h : Elast E 12000 10 50 0.0364) : |(152.8 : ℝ) / 7.28e-4 - 2.10e5| < 0.005e5 ∧ |E - 2.10e5| < 0.005e5 ∧ (2.10e5 : ℝ) = 210 * 1000 := by
  have := pi_meji
  have a := abs_lt.1 (nap (F := 12000) (d := 10) (x := 152.8) (e := 0.05) (by norm_num) (by linarith) (by linarith))
  refine ⟨by norm_num [abs_lt], ?_, by norm_num⟩
  rw [(modul_iz_meritve (by norm_num) (by norm_num)).1 h, abs_lt]
  norm_num at a ⊢; constructor <;> linarith [a.1, a.2]

example := modul_epruvete _ ((modul_iz_meritve (by norm_num) (by norm_num)).2 rfl)

/-- Podaljšek palice iz Hookovega zakona.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#podaljsek-palice
besedilo: »Iz $\dfrac{F}{S_0} = E\dfrac{\Delta L}{L_0}$ sledi podaljšek palice $\Delta L = \dfrac{F L_0}{E S_0}$« -/
theorem podaljsek_palice (E F d L₀ ΔL : ℝ) (hE : 0 < E) (hd : 0 < d) (hL : 0 < L₀) : F / presek d = E * (ΔL / L₀) ↔ ΔL = F * L₀ / (E * presek d) := by
  have p := presek_poz hd
  rw [show F / presek d = E * (ΔL / L₀) ↔ _ from elast_iff hE.ne' hL.ne', show F / presek d / E * L₀ = F * L₀ / (E * presek d) by field_simp]

example := podaljsek_palice 210000 12000 10 50 0.0364 (by norm_num) (by norm_num) (by norm_num)

/-- Napetost pri 28,3 kN.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#meja-tecenja
besedilo: »$R_e = 28\,300\,\mathrm{N}/78{,}54\,\mathrm{mm^2} \approx 360\,\mathrm{MPa}$« -/
theorem meja_tecenja : |28300 / presek 10 - 360| < 0.5 ∧ |(28300 : ℝ) / 78.54 - 360| < 0.5 := by
  have := pi_meji
  exact ⟨nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt]⟩

/-- F(t) je sila med preizkusom: največja napetost preizkusa je natanko največja sila, deljena s prvotnim presekom.
pomozno -/
theorem trdnost_iff (F : ℝ → ℝ) (T R d : ℝ) (hd : 0 < d) :
    IsGreatest ((fun t => F t / presek d) '' Icc 0 T) R ↔ ∃ Fm, IsGreatest (F '' Icc 0 T) Fm ∧ R = Fm / presek d := by
  have p := presek_poz hd
  constructor
  · rintro ⟨⟨t, ht, rfl⟩, h⟩
    refine ⟨F t, ⟨⟨t, ht, rfl⟩, ?_⟩, rfl⟩
    rintro _ ⟨s, hs, rfl⟩
    exact (div_le_div_iff_of_pos_right p).1 (h ⟨s, hs, rfl⟩)
  · rintro ⟨Fm, ⟨⟨t, ht, rfl⟩, h⟩, rfl⟩
    refine ⟨⟨t, ht, rfl⟩, ?_⟩
    rintro _ ⟨s, hs, rfl⟩
    exact (div_le_div_iff_of_pos_right p).2 (h ⟨s, hs, rfl⟩)

/-- pomozno -/
theorem najvecja (c : ℝ) (hc : 0 ≤ c) : IsGreatest ((fun t : ℝ => c * t) '' Icc 0 1) c :=
  ⟨⟨1, by norm_num, by norm_num⟩, by rintro _ ⟨t, ht, rfl⟩; simp only; nlinarith [ht.2]⟩

/-- Največja inženirska napetost preizkusa z največjo silo 41,6 kN.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#natezna-trdnost
besedilo: »Največja sila da **natezno trdnost** $R_m = 41\,600\,\mathrm{N}/78{,}54\,\mathrm{mm^2} \approx 530\,\mathrm{MPa}$« -/
theorem natezna_trdnost (F : ℝ → ℝ) (T : ℝ) (h : IsGreatest (F '' Icc 0 T) 41600) :
    IsGreatest ((fun t => F t / presek 10) '' Icc 0 T) (41600 / presek 10) ∧ |41600 / presek 10 - 530| < 0.5 ∧ |(41600 : ℝ) / 78.54 - 530| < 0.5 := by
  have := pi_meji
  exact ⟨(trdnost_iff F T _ 10 (by norm_num)).2 ⟨_, h, rfl⟩, nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt]⟩

example := natezna_trdnost (fun t => 41600 * t) 1 (najvecja _ (by norm_num))

/-- pomozno -/
theorem trikotnik (E x : ℝ) : ∫ e in (0 : ℝ)..x, E * e = 1 / 2 * E * x ^ 2 := by
  rw [intervalIntegral.integral_const_mul, integral_id]; ring

/-- pomozno -/
theorem energija {E d L x Re : ℝ} {F : ℝ → ℝ} (hE : 0 < E) (hd : 0 < d) (hL : 0 < L) (hx : 0 ≤ x) (h : ∀ u ∈ Icc 0 x, Elast E (F u) d L u) (hR : Re = F x / presek d) :
    (∫ u in (0 : ℝ)..x, F u) / (presek d * L) = Re ^ 2 / (2 * E) ∧ x / L = Re / E := by
  have p := presek_poz hd
  have f : ∀ u ∈ Icc 0 x, F u = E * presek d / L * u := fun u hu => by
    have := h u hu; rw [Elast, div_eq_iff p.ne'] at this; rw [this]; ring
  have e : ∫ u in (0 : ℝ)..x, F u = ∫ u in (0 : ℝ)..x, E * presek d / L * u := by
    refine intervalIntegral.integral_congr fun u hu => f u ?_
    rwa [uIcc_of_le hx] at hu
  have r : Re = E * x / L := by rw [hR, f x ⟨hx, le_rfl⟩]; field_simp
  refine ⟨?_, by rw [r]; field_simp⟩
  rw [e, trikotnik, r]; field_simp

/-- Delo sile F(u) pri raztezanju do podaljška x (meja tečenja, napetost Rₑ), deljeno s prostornino S₀L₀. Predpostavka: do Rₑ velja Hookov zakon.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#prozna-energija
besedilo: »shrani delo na enoto prostornine, ki je enako ploščini trikotnika pod premico: $U_\mathrm{p} = \tfrac12 R_e\,\varepsilon_e = \dfrac{R_e^2}{2E}$, ker je $\varepsilon_e = R_e/E$. Enota $\mathrm{MPa} = \mathrm{MJ/m^3}$« -/
theorem prozna_energija (E d L x Re : ℝ) (F : ℝ → ℝ) (hE : 0 < E) (hd : 0 < d) (hL : 0 < L) (hx : 0 ≤ x) (h : ∀ u ∈ Icc 0 x, Elast E (F u) d L u) (hR : Re = F x / presek d) :
    (∫ u in (0 : ℝ)..x, F u) / (presek d * L) = ∫ e in (0 : ℝ)..(x / L), E * e ∧ (∫ u in (0 : ℝ)..x, F u) / (presek d * L) = 1 / 2 * Re * (x / L) ∧
      (∫ u in (0 : ℝ)..x, F u) / (presek d * L) = Re ^ 2 / (2 * E) ∧ x / L = Re / E ∧ (1 : ℝ) / 0.001 ^ 2 = 1e6 := by
  have a := energija hE hd hL hx h hR
  refine ⟨?_, ?_, a.1, a.2, by norm_num⟩
  · rw [a.1, trikotnik, a.2]; field_simp
  · rw [a.1, a.2]; field_simp

/-- Zgled: sila pri podaljšku u.
pomozno -/
theorem prozna_sila (E d L : ℝ) (hd : 0 < d) (hL : 0 < L) (x : ℝ) : ∀ u ∈ Icc 0 x, Elast E ((fun u => E * presek d / L * u) u) d L u := fun u _ => by
  have p := presek_poz hd
  simp only [Elast]; field_simp

example := prozna_energija 210000 10 50 0.08 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (prozna_sila 210000 10 50 (by norm_num) (by norm_num) 0.08) rfl

/-- Raztezek po pretrgu in kontrakcija epruvete (Lᵤ = 61, L₀ = 50, dᵤ = 6, d₀ = 10); pri okroglem preseku je Z = 1 − dᵤ²/d₀² za vsaka premera.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#duktilnost
besedilo: »$A = (L_u - L_0)/L_0 = 22{,}0\,\%$ in **kontrakcija** $Z = (S_0 - S_u)/S_0 = 64{,}0\,\%$, kjer je $S_u = 28{,}27\,\mathrm{mm^2}$ presek v vratu. Pri okroglem preseku je $S = \pi d^2/4$, zato se $\pi/4$ pokrajša in $Z = 1 - \dfrac{d_u^2}{d_0^2}$« -/
theorem duktilnost (d e : ℝ) (hd : 0 < d) (he : 0 ≤ e) : (61 - 50 : ℝ) / 50 = 22.0 / 100 ∧ (presek 10 - presek 6) / presek 10 = 64.0 / 100 ∧ |presek 6 - 28.27| < 0.005 ∧
    presek d = π * d ^ 2 / 4 ∧ (presek d - presek e) / presek d = 1 - e ^ 2 / d ^ 2 := by
  have z : ∀ d e : ℝ, 0 < d → 0 ≤ e → (presek d - presek e) / presek d = 1 - e ^ 2 / d ^ 2 := fun d e hd he => by
    rw [sub_div, div_self (presek_poz hd).ne', presek_razmerje hd he, div_pow]
  exact ⟨by norm_num, by rw [z 10 6 (by norm_num) (by norm_num)]; norm_num, preseki.2.2.2.2, presek_eq hd.le, z d e hd he⟩

example := duktilnost 8 6.4 (by norm_num) (by norm_num)

/-- pomozno -/
theorem prava {F S S₀ L L₀ e : ℝ} (hS₀ : 0 < S₀) (hL₀ : 0 < L₀) (he : 0 < 1 + e) (hV : S * L = S₀ * L₀) (hL : L = L₀ * (1 + e)) :
    S = S₀ / (1 + e) ∧ F / S = F * (1 + e) / S₀ ∧ F / S = F / S₀ * (1 + e) := by
  have a : S = S₀ / (1 + e) := by
    rw [eq_div_iff he.ne']
    have : L₀ * (S * (1 + e)) = L₀ * S₀ := by rw [hL] at hV; linarith
    exact mul_left_cancel₀ hL₀.ne' this
  exact ⟨a, by rw [a]; field_simp, by rw [a]; field_simp⟩

/-- Prava napetost F/S iz stalne prostornine in enakomernega raztezka.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#prava-napetost
besedilo: »iz $S L = S_0 L_0$ in $L = L_0(1 + \varepsilon)$ sledi $S = \dfrac{S_0}{1 + \varepsilon}$, torej $\sigma_\mathrm{p} = \dfrac{F(1+\varepsilon)}{S_0} = \sigma(1 + \varepsilon)$« -/
theorem prava_napetost (F S S₀ L L₀ e : ℝ) (hS₀ : 0 < S₀) (hL₀ : 0 < L₀) (he : 0 < 1 + e) (hV : S * L = S₀ * L₀) (hL : L = L₀ * (1 + e)) :
    S = S₀ / (1 + e) ∧ F / S = F * (1 + e) / S₀ ∧ F * (1 + e) / S₀ = F / S₀ * (1 + e) := by
  have a := prava (F := F) hS₀ hL₀ he hV hL
  exact ⟨a.1, a.2.1, by ring⟩

example := prava_napetost 41600 (78.54 / 1.15) 78.54 57.5 50 0.15 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Porabljena energija kot razlika kinetičnih energij tik pred udarcem in po njem je enaka razliki potencialnih energij v skrajnih legah.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#charpy
besedilo: »Porabljena energija je $\mathrm{KV} = m g (h_1 - h_2)$ v joulih. *Izpeljava:* v skrajnih legah nihalo miruje, zato je razlika njegovih potencialnih energij $mgh_1 - mgh_2$ enaka energiji, ki jo je oddalo epruveti« -/
theorem charpy (m g h₁ h₂ KV : ℝ) (hg : 0 ≤ g) (h1 : 0 ≤ h₁) (h2 : 0 ≤ h₂) : (Charpy m g h₁ h₂ KV ↔ KV = m * g * (h₁ - h₂)) ∧ (Charpy m g h₁ h₂ KV ↔ KV = m * g * h₁ - m * g * h₂) :=
  ⟨charpy_iff hg h1 h2, by rw [charpy_iff hg h1 h2, mul_sub]⟩

example := charpy 20 9.81 1.5 1.38 23.544 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primeri -/

/-- pomozno -/
theorem sin68 : |sin (68 * π / 180) - 0.92718| < 0.00001 := by
  have p := pi_meji
  obtain ⟨x, hx⟩ : ∃ x, x = 5.5 * π / 180 := ⟨_, rfl⟩
  have x1 : 0.0959930 < x := by rw [hx]; linarith
  have x2 : x < 0.0959932 := by rw [hx]; linarith
  have x0 : 0 < x := by linarith
  have b := abs_le.1 (Real.sin_bound (x := x) (by rw [abs_of_pos x0]; linarith))
  rw [abs_of_pos x0] at b
  have c3 : 0.0959930 ^ 3 < x ^ 3 ∧ x ^ 3 < 0.0959932 ^ 3 := by constructor <;> gcongr
  have c4 : x ^ 5 < 0.0959932 ^ 5 := by gcongr
  norm_num at c3 c4
  have s1 : 0.095841 < sin x := by linarith [b.1]
  have s2 : sin x < 0.095851 := by linarith [b.2]
  have e : sin (68 * π / 180) = 2 * (1 - 2 * sin x ^ 2) ^ 2 - 1 := by
    rw [show 68 * π / 180 = π / 2 - 2 * (2 * x) by rw [hx]; ring, sin_pi_div_two_sub, cos_two_mul, cos_two_mul, cos_sq' x]; ring
  have t : 0.095841 ^ 2 < sin x ^ 2 ∧ sin x ^ 2 < 0.095851 ^ 2 := by constructor <;> gcongr
  norm_num at t
  rw [e, abs_lt]; constructor <;> nlinarith [t.1, t.2]

/-- Vickersov vtisk s stranico kvadrata s in globino h: kot med nasprotnima ploskvama je 136°, zato je s/2 = h·tan 68°. Stranska ploskev je trikotnik s stranico s in višino √((s/2)² + h²). -/
noncomputable def vtisk (s h : ℝ) : ℝ := 4 * (s * √((s / 2) ^ 2 + h ^ 2) / 2)

/-- pomozno -/
theorem vickers {F d s h : ℝ} (hh : 0 < h) (hs : 0 < s) (hk : s / 2 = h * tan (68 * π / 180)) (hd : d ^ 2 = s ^ 2 + s ^ 2) :
    F / vtisk s h = 2 * F * sin (68 * π / 180) / d ^ 2 := by
  have p := pi_pos
  have c : 0 < cos (68 * π / 180) := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have q : 0 < sin (68 * π / 180) := by have := abs_lt.1 sin68; linarith [this.1]
  have e : √((s / 2) ^ 2 + h ^ 2) = h / cos (68 * π / 180) := by
    rw [hk, tan_eq_sin_div_cos, Real.sqrt_eq_iff_mul_self_eq (by positivity) (by positivity)]
    have := sin_sq_add_cos_sq (68 * π / 180)
    field_simp
    linarith
  have hs2 : s = 2 * h * sin (68 * π / 180) / cos (68 * π / 180) := by rw [tan_eq_sin_div_cos] at hk; linear_combination 2 * hk
  rw [vtisk, e, hd]
  have : h / cos (68 * π / 180) = s / (2 * sin (68 * π / 180)) := by rw [hs2]; field_simp
  rw [this]
  field_simp
  ring

/-- pomozno -/
theorem vtisk_poz {s h : ℝ} (hs : 0 < s) : 0 < vtisk s h := by rw [vtisk]; positivity

/-- Trdota po Vickersu z zaokroženo stalnico iz lekcije. -/
noncomputable def hv (F d₁ d₂ : ℝ) : ℝ := 0.1891 * F / ((d₁ + d₂) / 2) ^ 2

/-- Trdota 0,102·F na ploščino vtiska je c·F/d² s stalnico c ≈ 0,1891 (d diagonala kvadratnega vtiska).
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#vickers-obrazec
besedilo: »$\mathrm{HV} = 0{,}1891\,\dfrac{F}{d^2}$, $F$ v N, $d = \dfrac{d_1 + d_2}{2}$ v mm« -/
theorem vickers_obrazec (F d₁ d₂ d s h : ℝ) (hh : 0 < h) (hs : 0 < s) (hk : s / 2 = h * tan (68 * π / 180)) (hd : d = (d₁ + d₂) / 2) (hq : d ^ 2 = s ^ 2 + s ^ 2) :
    0.102 * F / vtisk s h = 2 * sin (68 * π / 180) * 0.102 * F / d ^ 2 ∧ |2 * sin (68 * π / 180) * 0.102 - 0.1891| < 0.00005 ∧ hv F d₁ d₂ = 0.1891 * F / d ^ 2 := by
  have a := abs_lt.1 sin68
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith [a.1, a.2], by rw [hv, hd]⟩
  rw [mul_div_assoc, vickers hh hs hk hq]; ring

/-- pomozno -/
theorem tan_poz : 0 < tan (68 * π / 180) := by have p := pi_pos; exact tan_pos_of_pos_of_lt_pi_div_two (by positivity) (by linarith)

/-- pomozno -/
theorem diagonala (s : ℝ) : (s * √2) ^ 2 = s ^ 2 + s ^ 2 := by rw [mul_pow, Real.sq_sqrt (by norm_num)]; ring

example := vickers_obrazec 294.2 (2 * tan (68 * π / 180) * √2) (2 * tan (68 * π / 180) * √2) _ (2 * tan (68 * π / 180)) 1 one_pos (by have := tan_poz; positivity) (by ring)
  rfl (by rw [← diagonala]; ring)

/-- Povprečna diagonala.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-1-diagonala
besedilo: »Povprečna diagonala: $d = \dfrac{0{,}510 + 0{,}530}{2} = 0{,}520\,\mathrm{mm}$« -/
theorem primer_1_diagonala : ((0.510 : ℝ) + 0.530) / 2 = 0.520 := by norm_num

/-- Kvadrat povprečne diagonale.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-1-kvadrat
besedilo: »$d^2 = 0{,}520^2 = 0{,}2704\,\mathrm{mm^2}$.« -/
theorem primer_1_kvadrat : (((0.510 : ℝ) + 0.530) / 2) ^ 2 = 0.520 ^ 2 ∧ (0.520 : ℝ) ^ 2 = 0.2704 := by norm_num

/-- Trdota iz sile 294,2 N in obeh diagonal.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-1-trdota
besedilo: »$\mathrm{HV} = 0{,}1891 \cdot \dfrac{294{,}2}{0{,}2704} \approx 206$.« -/
theorem primer_1_trdota : hv 294.2 0.510 0.530 = 0.1891 * (294.2 / 0.2704) ∧ |hv 294.2 0.510 0.530 - 206| < 0.5 := by norm_num [hv, abs_lt]

/-- Sila pri napetosti Rₑ po vsem preseku, presek in cena c palice na enoto sile.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-2-obrazci
besedilo: »$F = R_e \cdot S$, $S = \dfrac{\pi d^2}{4}$; cena na kN $= \dfrac{\text{cena}}{F}$« -/
theorem primer_2_obrazci (F Re d c k : ℝ) (hd : 0 < d) (hR : 0 < Re) :
    ((∫ _ in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (d / 2), Re) = F ↔ F = Re * presek d) ∧ presek d = π * d ^ 2 / 4 ∧ (k * (Re * presek d) = c ↔ k = c / (Re * presek d)) := by
  have p := presek_poz hd
  refine ⟨?_, presek_eq hd.le, by rw [eq_div_iff (by positivity)]⟩
  rw [setIntegral_const, smul_eq_mul, mul_comm Re]
  exact eq_comm

example := primer_2_obrazci 11812 235 8 2.40 0.000203 (by norm_num) (by norm_num)

/-- Presek palice s premerom 8 mm.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-2-presek
besedilo: »Presek: $S = \dfrac{\pi \cdot 8{,}0^2}{4} \approx 50{,}27\,\mathrm{mm^2}$.« -/
theorem primer_2_presek : presek 8.0 = π * 8.0 ^ 2 / 4 ∧ |presek 8.0 - 50.27| < 0.005 := by
  have a := preseki.1
  norm_num at a ⊢
  exact ⟨by rw [presek_eq (by norm_num)]; ring, a⟩

/-- Sila palice iz S235 na desetice newtonov in na desetinko kilonewtona.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-2-s235
besedilo: »S235: $F_1 = 235\,\mathrm{N/mm^2} \cdot 50{,}27\,\mathrm{mm^2} \approx 11\,810\,\mathrm{N} \approx 11{,}8\,\mathrm{kN}$.« -/
theorem primer_2_s235 : |235 * presek 8 - 11810| < 5 ∧ |(235 : ℝ) * 50.27 - 11810| < 5 ∧ |235 * presek 8 / 1000 - 11.8| < 0.05 := by
  have a := abs_lt.1 preseki.1
  refine ⟨?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2]

/-- Sila palice iz S355 z nezaokroženim presekom: 17 844 N, torej na desetice 17 840 N in na desetinko 17,8 kN.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-2-s355
besedilo: »S355: $F_2 = 355\,\mathrm{N/mm^2} \cdot S \approx 17\,840\,\mathrm{N} \approx 17{,}8\,\mathrm{kN}$ (z nezaokroženim $S$).« -/
theorem primer_2_s355 : |355 * presek 8 - 17844| < 0.5 ∧ |355 * presek 8 - 17840| < 5 ∧ |355 * presek 8 / 1000 - 17.8| < 0.05 := by
  have a := pi_meji
  refine ⟨?_, ?_, ?_⟩ <;> rw [presek_eq (by norm_num), abs_lt] <;> constructor <;> linarith [a.1, a.2]

/-- Cena na kilonewton za obe palici: z zaokroženima silama 11,81 kN in 17,84 kN in z nezaokroženima.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-2-cena
besedilo: »Cena na kN: $\dfrac{2{,}40}{11{,}81} \approx 0{,}203$ € in $\dfrac{2{,}90}{17{,}84} \approx 0{,}163$ €.« -/
theorem primer_2_cena : |235 * presek 8 / 1000 - 11.81| < 0.005 ∧ |355 * presek 8 / 1000 - 17.84| < 0.005 ∧ |(2.40 : ℝ) / 11.81 - 0.203| < 0.0005 ∧ |(2.90 : ℝ) / 17.84 - 0.163| < 0.0005 ∧
    |2.40 / (235 * presek 8 / 1000) - 0.203| < 0.0005 ∧ |2.90 / (355 * presek 8 / 1000) - 0.163| < 0.0005 := by
  have a := pi_meji
  have p := presek_poz (d := 8) (by norm_num)
  refine ⟨?_, ?_, by norm_num [abs_lt], by norm_num [abs_lt], delj (by positivity) ?_ ?_, delj (by positivity) ?_ ?_⟩ <;> rw [presek_eq (by norm_num)]
  · rw [abs_lt]; constructor <;> linarith [a.1, a.2]
  · rw [abs_lt]; constructor <;> linarith [a.1, a.2]
  all_goals linarith [a.1, a.2]

/-- Pri vsakem (enakem) preseku S je cena S355 na enoto sile za približno petino nižja od cene S235; razmerje mej tečenja je večje od razmerja cen.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-2-odgovor
besedilo: »dražja palica S355 je na enoto nosilnosti za približno petino cenejša, ker trdnost naraste bolj kot cena.« -/
theorem primer_2_odgovor (S : ℝ) (hS : 0 < S) : 2.90 / (355 * S) < 2.40 / (235 * S) ∧ |(1 - 2.90 / (355 * S) / (2.40 / (235 * S))) - 1 / 5| < 0.005 ∧ (2.90 : ℝ) / 2.40 < 355 / 235 := by
  have e : 2.90 / (355 * S) / (2.40 / (235 * S)) = (2.90 * 235 / (355 * 2.40) : ℝ) := by field_simp
  refine ⟨?_, by rw [e]; norm_num [abs_lt], by norm_num⟩
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]; linarith

example := primer_2_odgovor (presek 8) (presek_poz (by norm_num))

/-- Popravek za izgube iz ohranitve energije pri obeh nihajih; KV je vsaj K natanko do višine h₀ − K/(mg); razlika cen za maso M.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-3-obrazci
besedilo: »$\mathrm{KV} = m g (h_0 - h_2)$, kjer $h_0$ upošteva izgube; $h_{2,\max} = h_0 - \dfrac{\mathrm{KV}_{\min}}{m g}$; razlika v ceni $= m_{\text{pl}} \cdot \Delta(\text{cena na kg})$« -/
theorem primer_3_obrazci (m g h₁ h₀ h₂ KV K M p q : ℝ) (hm : 0 < m) (hg : 0 < g) (h : CharpyIzgube m g h₁ h₀ h₂ KV) :
    KV = m * g * (h₀ - h₂) ∧ (K ≤ KV ↔ h₂ ≤ h₀ - K / (m * g)) ∧ M * q - M * p = M * (q - p) := by
  have e := izgube_iff.1 h
  refine ⟨e, ?_, by ring⟩
  rw [e, le_sub_iff_add_le, ← le_sub_iff_add_le', div_le_iff₀ (by positivity), mul_comm]

example := primer_3_obrazci 20 9.81 1.50 1.49 1.38 _ 27 2400 1.10 1.18 (by norm_num) (by norm_num) (izgube_iff.2 rfl)

/-- Višinska razlika in energija brez popravka za izgube.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-3-brez-popravka
besedilo: »Višinska razlika: $h_1 - h_2 = 1{,}50 - 1{,}38 = 0{,}12\,\mathrm{m}$, kar brez popravka da $20{,}0 \cdot 9{,}81 \cdot 0{,}12\,\mathrm{J} \approx 23{,}5\,\mathrm{J}$.« -/
theorem primer_3_brez_popravka (KV : ℝ) (h : Charpy 20.0 9.81 1.50 1.38 KV) : (1.50 : ℝ) - 1.38 = 0.12 ∧ KV = 20.0 * 9.81 * 0.12 ∧ |KV - 23.5| < 0.05 := by
  rw [charpy_iff (by norm_num) (by norm_num) (by norm_num)] at h
  subst h
  norm_num [abs_lt]

example := primer_3_brez_popravka _ ((charpy_iff (by norm_num) (by norm_num) (by norm_num)).2 rfl)

/-- Energija W, ki jo izgubi prosti nihaj z višine 1,50 m na 1,49 m.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-3-izgube
besedilo: »prosti nihaj izgubi $20{,}0 \cdot 9{,}81 \cdot 0{,}01\,\mathrm{J} \approx 1{,}96\,\mathrm{J}$« -/
theorem primer_3_izgube (W : ℝ) (h : 20.0 * 9.81 * 1.50 = W + 20.0 * 9.81 * 1.49) : W = 20.0 * 9.81 * 0.01 ∧ |W - 1.96| < 0.005 := by
  have e : W = 20.0 * 9.81 * 0.01 := by linarith
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩

example := primer_3_izgube 1.962 (by norm_num)

/-- Popravljena vrednost ne izpolni zahteve 27 J.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-3-popravljena
besedilo: »Popravljena vrednost: $\mathrm{KV} = 20{,}0 \cdot 9{,}81 \cdot (1{,}49 - 1{,}38)\,\mathrm{J} \approx 21{,}6\,\mathrm{J}$, kar je manj od $27\,\mathrm{J}$« -/
theorem primer_3_popravljena (KV : ℝ) (h : CharpyIzgube 20.0 9.81 1.50 1.49 1.38 KV) : KV = 20.0 * 9.81 * (1.49 - 1.38) ∧ |KV - 21.6| < 0.05 ∧ KV < 27 := by
  rw [izgube_iff] at h
  subst h
  norm_num [abs_lt]

example := primer_3_popravljena _ (izgube_iff.2 rfl)

/-- Največja dopustna višina po lomu: množica višin h₂, pri katerih je KV vsaj 27 J.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-3-visina
besedilo: »epruveta bi morala porabiti vsaj $27\,\mathrm{J}$, kar ustreza višini $\dfrac{27}{20{,}0 \cdot 9{,}81}\,\mathrm{m} \approx 0{,}138\,\mathrm{m}$, zato $h_{2,\max} = 1{,}49 - 0{,}1376 \approx 1{,}35\,\mathrm{m}$.« -/
theorem primer_3_visina : |(27 : ℝ) / (20.0 * 9.81) - 0.138| < 0.0005 ∧ |(27 : ℝ) / (20.0 * 9.81) - 0.1376| < 0.00005 ∧ |(1.49 : ℝ) - 0.1376 - 1.35| < 0.005 ∧
    ∃ h, IsGreatest {h₂ : ℝ | ∀ KV, CharpyIzgube 20.0 9.81 1.50 1.49 h₂ KV → 27 ≤ KV} h ∧ h = 1.49 - 27 / (20.0 * 9.81) ∧ |h - 1.35| < 0.005 := by
  refine ⟨by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], _, ⟨fun KV h => ?_, fun x hx => ?_⟩, rfl, by norm_num [abs_lt]⟩
  · rw [izgube_iff] at h; rw [h]; norm_num
  · have := hx _ (izgube_iff.2 rfl); norm_num at this ⊢; linarith

/-- Razlika v ceni 2400 kg pločevine.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-3-cena
besedilo: »Razlika v ceni: $2400 \cdot (1{,}18 - 1{,}10) = 192$ €.« -/
theorem primer_3_cena : (2400 : ℝ) * 1.18 - 2400 * 1.10 = 2400 * (1.18 - 1.10) ∧ (2400 : ℝ) * (1.18 - 1.10) = 192 := by norm_num

/-- A je odstotek, za katerega se merilna dolžina poveča; Z odstotek, za katerega se presek zmanjša, izražen s premeroma.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-4-obrazca
besedilo: »$A = \dfrac{L_u - L_0}{L_0} \cdot 100\,\%$, $Z = \left(1 - \dfrac{d_u^2}{d_0^2}\right) \cdot 100\,\%$« -/
theorem primer_4_obrazca (A Z L₀ Lu d₀ du : ℝ) (hL : 0 < L₀) (hd : 0 < d₀) (hu : 0 ≤ du) :
    (Lu = L₀ * (1 + A / 100) ↔ A = (Lu - L₀) / L₀ * 100) ∧ (presek du = presek d₀ * (1 - Z / 100) ↔ Z = (1 - du ^ 2 / d₀ ^ 2) * 100) := by
  have p := presek_poz hd
  have r := presek_razmerje hd hu
  constructor
  · constructor
    · rintro rfl; field_simp; ring
    · rintro rfl; field_simp; ring
  · rw [show presek du = presek d₀ * (1 - Z / 100) ↔ presek du / presek d₀ = 1 - Z / 100 by rw [div_eq_iff p.ne', mul_comm], r, div_pow]
    constructor <;> intro h <;> linarith

example := primer_4_obrazca 15 36 80 92 8 6.4 (by norm_num) (by norm_num) (by norm_num)

/-- Trajni podaljšek.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-4-podaljsek
besedilo: »Podaljšek: $L_u - L_0 = 92{,}0 - 80{,}0 = 12{,}0\,\mathrm{mm}$.« -/
theorem primer_4_podaljsek : (92.0 : ℝ) - 80.0 = 12.0 := by norm_num

/-- Razmerje premerov; razmerje presekov je njegov kvadrat.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-4-razmerje
besedilo: »Razmerje premerov: $\dfrac{d_u}{d_0} = \dfrac{6{,}4}{8{,}0} = 0{,}80$; pri kontrakciji ga kvadriramo, ker je presek sorazmeren s kvadratom premera.« -/
theorem primer_4_razmerje : (6.4 : ℝ) / 8.0 = 0.80 ∧ presek 6.4 / presek 8.0 = 0.80 ^ 2 ∧ ∀ d e : ℝ, 0 < d → 0 ≤ e → presek e / presek d = (e / d) ^ 2 :=
  ⟨by norm_num, by rw [presek_razmerje (by norm_num) (by norm_num)]; norm_num, fun _ _ => presek_razmerje⟩

example := primer_4_razmerje.2.2 8 6.4 (by norm_num) (by norm_num)

/-- Edini odstotka A in Z, ki ustrezata meritvam.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#primer-4-odgovor
besedilo: »$A = \dfrac{12{,}0}{80{,}0} \cdot 100\,\% = 15{,}0\,\%$ in $Z = (1 - 0{,}64) \cdot 100\,\% = 36\,\%$.« -/
theorem primer_4_odgovor (A Z : ℝ) : (92.0 = 80.0 * (1 + A / 100) ↔ A = 12.0 / 80.0 * 100 ∧ A = 15.0) ∧ (presek 6.4 = presek 8.0 * (1 - Z / 100) ↔ Z = (1 - 0.64) * 100 ∧ Z = 36) := by
  refine ⟨?_, ?_⟩
  · rw [(primer_4_obrazca A 0 80.0 92.0 1 1 (by norm_num) (by norm_num) (by norm_num)).1]; norm_num
  · rw [(primer_4_obrazca 0 Z 1 1 8.0 6.4 (by norm_num) (by norm_num) (by norm_num)).2]; norm_num

/-! ## Pogoste napake in povzetek -/

/-- Račun s premerom namesto polmera.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#premer-namesto-polmera
besedilo: »$S = \pi d^2$ da štirikrat prevelik presek in štirikrat premajhno napetost. Pravilno je $S = \pi d^2/4$.« -/
theorem premer_namesto_polmera (d F : ℝ) (hd : 0 < d) : π * d ^ 2 = 4 * presek d ∧ F / (π * d ^ 2) = F / presek d / 4 ∧ presek d = π * d ^ 2 / 4 := by
  have p := pi_pos
  rw [presek_eq hd.le]
  exact ⟨by ring, by field_simp, rfl⟩

example := premer_namesto_polmera 12 20000 (by norm_num)

/-- Diagram s(ε) se začne v izhodišču in ima do raztezka e povsod naklon E; tam velja Hookov zakon.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#hookov-zakon
besedilo: »prožno območje $\sigma = E\,\varepsilon$« -/
theorem hookov_zakon (s : ℝ → ℝ) (E e : ℝ) (h0 : s 0 = 0) (hs : ∀ x ∈ Icc 0 e, HasDerivWithinAt s E (Icc 0 e) x) : ∀ ε ∈ Icc 0 e, s ε = E * ε := by
  intro ε hε
  have d : ∀ x ∈ Icc 0 e, HasDerivWithinAt (fun x => s x - E * x) 0 (Icc 0 e) x := fun x hx =>
    ((hs x hx).sub (linearna E x).hasDerivWithinAt).congr_deriv (by ring)
  have := (convex_Icc 0 e).norm_image_sub_le_of_norm_hasDerivWithin_le (C := 0) d (by simp) (x := 0) (y := ε) ⟨le_rfl, hε.1.trans hε.2⟩ hε
  rw [zero_mul, norm_le_zero_iff, h0] at this
  linarith

example := hookov_zakon (fun x => 210000 * x) 210000 0.001 (by norm_num) (fun x _ => (linearna 210000 x).hasDerivWithinAt) 0.0005 (by norm_num)

/-- Največja napetost preizkusa ustreza natanko največji sili.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#povzetek-trdnost
besedilo: »natezna trdnost $R_m = F_{\max}/S_0$« -/
theorem povzetek_trdnost (F : ℝ → ℝ) (T R d : ℝ) (hd : 0 < d) :
    IsGreatest ((fun t => F t / presek d) '' Icc 0 T) R ↔ ∃ Fm, IsGreatest (F '' Icc 0 T) Fm ∧ R = Fm / presek d := trdnost_iff F T R d hd

example := povzetek_trdnost (fun t => 41600 * t) 1 (41600 / presek 10) 10 (by norm_num)

/-- Porabljena energija iz hitrosti v₁ in v₂ nihala v najnižji legi.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#povzetek-charpy
besedilo: »Udarna žilavost (Charpy) $\mathrm{KV} = m g (h_1 - h_2)$« -/
theorem povzetek_charpy (m g h₁ h₂ v₁ v₂ KV : ℝ) (a : m * g * h₁ = 1 / 2 * m * v₁ ^ 2) (b : 1 / 2 * m * v₂ ^ 2 = m * g * h₂) (c : KV = 1 / 2 * m * v₁ ^ 2 - 1 / 2 * m * v₂ ^ 2) :
    KV = m * g * (h₁ - h₂) := by rw [c, ← a, b]; ring

example := povzetek_charpy 2 10 5 1.25 10 5 75 (by norm_num) (by norm_num) (by norm_num)

/-- Podaljšek in delo na enoto prostornine iz Hookovega zakona do meje tečenja.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#izpeljavi
besedilo: »izpeljavo $\Delta L = \dfrac{F L_0}{E S_0}$ in prožne energije $\dfrac{R_e^2}{2E}$« -/
theorem izpeljavi (E d L x Re : ℝ) (F : ℝ → ℝ) (hE : 0 < E) (hd : 0 < d) (hL : 0 < L) (hx : 0 ≤ x) (h : ∀ u ∈ Icc 0 x, Elast E (F u) d L u) (hR : Re = F x / presek d) :
    (∀ u ∈ Icc 0 x, u = F u * L / (E * presek d)) ∧ (∫ u in (0 : ℝ)..x, F u) / (presek d * L) = Re ^ 2 / (2 * E) :=
  ⟨fun u hu => (podaljsek_palice E (F u) d L u hE hd hL).1 (h u hu), (energija hE hd hL hx h hR).1⟩

example := (izpeljavi 210000 10 50 0.08 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (prozna_sila 210000 10 50 (by norm_num) (by norm_num) 0.08) rfl).1 0.05 (by norm_num)

/-- Pri enakomerni deformaciji in sili F ≠ 0 je prava napetost enaka σ(1 + ε) natanko tedaj, ko se prostornina ohrani.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#dokaz-prave-napetosti
besedilo: »Dokaz $\sigma_\mathrm{p} = \sigma(1 + \varepsilon)$ s pogoji« -/
theorem dokaz_prave_napetosti (F S S₀ L L₀ e : ℝ) (hF : F ≠ 0) (hS : 0 < S) (hS₀ : 0 < S₀) (hL₀ : 0 < L₀) (he : 0 < 1 + e) (hL : L = L₀ * (1 + e)) :
    F / S = F / S₀ * (1 + e) ↔ S * L = S₀ * L₀ := by
  refine ⟨fun h => ?_, fun h => (prava hS₀ hL₀ he h hL).2.2⟩
  rw [div_mul_eq_mul_div, div_eq_div_iff hS.ne' hS₀.ne'] at h
  have : S₀ = (1 + e) * S := mul_left_cancel₀ hF (by linarith)
  rw [hL, this]; ring

example := dokaz_prave_napetosti 41600 (78.54 / 1.15) 78.54 57.5 50 0.15 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Brez popravka (W = 0, h₀ = h₁) in z njim: izgube W = mg(h₁ − h₀) se odštejejo.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#charpy-s-popravkom
besedilo: »izpeljavo $\mathrm{KV} = mg(h_1 - h_2)$ s popravkom za izgube.« -/
theorem charpy_s_popravkom (m g h₁ h₀ h₂ KV : ℝ) : (CharpyIzgube m g h₁ h₁ h₂ KV ↔ KV = m * g * (h₁ - h₂)) ∧
    (CharpyIzgube m g h₁ h₀ h₂ KV ↔ KV = m * g * (h₁ - h₂) - m * g * (h₁ - h₀)) := by
  rw [izgube_iff, izgube_iff]
  refine ⟨Iff.rfl, ?_⟩
  rw [show m * g * (h₁ - h₂) - m * g * (h₁ - h₀) = m * g * (h₀ - h₂) by ring]

/-! ## Naloga 1 -/

/-- Presek epruvete s premerom 12 mm.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-presek
besedilo: »$S_0 = \dfrac{\pi \cdot 12{,}0^2}{4} \approx 113{,}1\,\mathrm{mm^2}$.« -/
theorem naloga_1_presek : presek 12 = π * 12.0 ^ 2 / 4 ∧ |presek 12 - 113.1| < 0.05 := ⟨by rw [presek_eq (by norm_num)]; norm_num, preseki.2.2.1⟩

/-- Napetost, raztezek in modul pri 15 kN.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-modul
besedilo: »$\sigma = \dfrac{15\,000}{113{,}1}\,\mathrm{MPa} \approx 132{,}6\,\mathrm{MPa}$, $\varepsilon = \dfrac{0{,}0379}{60{,}0} \approx 6{,}317 \cdot 10^{-4}$, $E = \dfrac{132{,}6}{6{,}317 \cdot 10^{-4}}\,\mathrm{MPa} \approx 2{,}10 \cdot 10^5\,\mathrm{MPa} = 210\,\mathrm{GPa}$.« -/
theorem naloga_1_modul (E : ℝ) (h : Elast E 15000 12 60 0.0379) : |15000 / presek 12 - 132.6| < 0.05 ∧ |(15000 : ℝ) / 113.1 - 132.6| < 0.05 ∧
    |(0.0379 : ℝ) / 60.0 - 6.317e-4| < 0.0005e-4 ∧ |(132.6 : ℝ) / 6.317e-4 - 2.10e5| < 0.005e5 ∧ |E - 2.10e5| < 0.005e5 ∧ (2.10e5 : ℝ) = 210 * 1000 := by
  have := pi_meji
  have a := nap (F := 15000) (d := 12) (x := 132.6) (e := 0.05) (by norm_num) (by linarith) (by linarith)
  have b := abs_lt.1 a
  refine ⟨a, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], ?_, by norm_num⟩
  rw [(modul_iz_meritve (by norm_num) (by norm_num)).1 h, abs_lt]
  norm_num at b ⊢; constructor <;> linarith [b.1, b.2]

example := naloga_1_modul _ ((modul_iz_meritve (by norm_num) (by norm_num)).2 rfl)

/-- pomozno -/
theorem rp : |39600 / presek 12 - 350.14| < 0.005 := by have := pi_meji; exact nap (by norm_num) (by linarith) (by linarith)

/-- Dogovorna meja tečenja in natezna trdnost.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-trdnosti
besedilo: »$R_{p0,2} = \dfrac{39\,600}{113{,}1}\,\mathrm{MPa} \approx 350\,\mathrm{MPa}$, $R_m = \dfrac{56\,500}{113{,}1}\,\mathrm{MPa} \approx 500\,\mathrm{MPa}$« -/
theorem naloga_1_trdnosti : |39600 / presek 12 - 350| < 0.5 ∧ |(39600 : ℝ) / 113.1 - 350| < 0.5 ∧ |56500 / presek 12 - 500| < 0.5 ∧ |(56500 : ℝ) / 113.1 - 500| < 0.5 := by
  have := pi_meji
  exact ⟨nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt], nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt]⟩

/-- Raztezek po pretrgu in kontrakcija: edina odstotka, ki ustrezata meritvam (Z = 57,75 %).
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-duktilnost
besedilo: »$A = \dfrac{73{,}2 - 60{,}0}{60{,}0} \cdot 100\,\% = 22{,}0\,\%$, $Z = \left(1 - \dfrac{7{,}8^2}{12{,}0^2}\right) \cdot 100\,\% = (1 - 0{,}4225) \cdot 100\,\% \approx 57{,}8\,\%$.« -/
theorem naloga_1_duktilnost (A Z : ℝ) (hA : 73.2 = 60.0 * (1 + A / 100)) (hZ : presek 7.8 = presek 12.0 * (1 - Z / 100)) :
    A = (73.2 - 60.0) / 60.0 * 100 ∧ A = 22.0 ∧ Z = (1 - 7.8 ^ 2 / 12.0 ^ 2) * 100 ∧ Z = (1 - 0.4225) * 100 ∧ |Z - 57.8| ≤ 0.05 := by
  have a := (primer_4_obrazca A 0 60.0 73.2 1 1 (by norm_num) (by norm_num) (by norm_num)).1.1 hA
  have z := (primer_4_obrazca 0 Z 1 1 12.0 7.8 (by norm_num) (by norm_num) (by norm_num)).2.1 hZ
  exact ⟨a, by rw [a]; norm_num, z, by rw [z]; norm_num, by rw [z]; norm_num [abs_le]⟩

example := naloga_1_duktilnost 22 57.75 (by norm_num) ((primer_4_obrazca 0 57.75 1 1 12.0 7.8 (by norm_num) (by norm_num) (by norm_num)).2.2 (by norm_num))

/-- Prava napetost F/S pri največji sili in enakomernem raztezku 0,15.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-prava
besedilo: »Do $R_m$ je deformacija enakomerna, zato velja $\sigma_\mathrm{p} = R_m(1 + \varepsilon) = 499{,}6 \cdot 1{,}15\,\mathrm{MPa} \approx 575\,\mathrm{MPa}$.« -/
theorem naloga_1_prava (S L : ℝ) (hV : S * L = presek 12 * 60) (hL : L = 60 * (1 + 0.15)) :
    56500 / S = 56500 / presek 12 * (1 + 0.15) ∧ |56500 / presek 12 - 499.6| < 0.05 ∧ |(499.6 : ℝ) * 1.15 - 575| < 0.5 ∧ |56500 / S - 575| < 0.5 := by
  have := pi_meji
  have a := (prava (F := 56500) (presek_poz (d := 12) (by norm_num)) (by norm_num) (by norm_num) hV hL).2.2
  have b := abs_lt.1 (nap (F := 56500) (d := 12) (x := 499.57) (e := 0.002) (by norm_num) (by linarith) (by linarith))
  refine ⟨a, ?_, by norm_num [abs_lt], ?_⟩
  · rw [abs_lt]; constructor <;> linarith [b.1, b.2]
  · rw [a, abs_lt]; constructor <;> linarith [b.1, b.2]

example := naloga_1_prava (presek 12 / 1.15) 69 (by ring) (by norm_num)

/-- Dopustna napetost pri varnostnem faktorju 1,5.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-dopustna
besedilo: »Dopustna napetost: $\sigma_\mathrm{dop} = \dfrac{350{,}1}{1{,}5}\,\mathrm{MPa} \approx 233{,}4\,\mathrm{MPa}$.« -/
theorem naloga_1_dopustna : |(350.1 : ℝ) / 1.5 - 233.4| < 0.05 ∧ |39600 / presek 12 / 1.5 - 233.4| < 0.05 := by
  have a := abs_lt.1 rp
  generalize 39600 / presek 12 = q at a ⊢
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [show (1.5 : ℝ) = 3 / 2 by norm_num, abs_lt]; constructor <;> linarith [a.1, a.2]

/-- Napetost palice s premerom d je dopustna natanko pri d² ≥ 4S/π = 4800/11.
pomozno -/
theorem dopustno {d : ℝ} (hd : 0 < d) : 80000 / presek d ≤ 39600 / presek 12 / 1.5 ↔ 4800 / 11 ≤ d ^ 2 := by
  have p := pi_pos
  rw [presek_eq hd.le, presek_eq (by norm_num), div_div (39600 : ℝ), div_le_div_iff₀ (by positivity) (by positivity)]
  constructor
  · intro h
    refine le_of_mul_le_mul_left (a := π) ?_ p
    linarith
  · intro h
    have := mul_le_mul_of_nonneg_left h p.le
    linarith

/-- Potrebni presek pri dopustni napetosti: z nezaokroženo napetostjo je na desetinko 342,7 mm², z zaokroženo 233,4 MPa pa 342,76 mm² (odmik pod 0,06).
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-potrebni-presek
besedilo: »Potrebni presek $S = \dfrac{80\,000}{233{,}4}\,\mathrm{mm^2} \approx 342{,}7\,\mathrm{mm^2}$« -/
theorem naloga_1_potrebni_presek (S : ℝ) (hS : 0 < S) (h : 80000 / S = 39600 / presek 12 / 1.5) : |S - 342.7| < 0.05 ∧ |(80000 : ℝ) / 233.4 - 342.7| < 0.06 := by
  have p := pi_meji
  have e : S = 1200 * π / 11 := by
    have := pi_pos
    rw [presek_eq (by norm_num)] at h
    field_simp at h ⊢
    norm_num at h ⊢; linarith
  exact ⟨by rw [e, abs_lt]; constructor <;> linarith [p.1, p.2], by norm_num [abs_lt]⟩

example := naloga_1_potrebni_presek (80000 / (39600 / presek 12 / 1.5)) (by have := presek_poz (d := 12) (by norm_num); positivity) (by have := presek_poz (d := 12) (by norm_num); field_simp)

/-- Presek S je najmanjši, pri katerem je napetost dopustna; ustreza mu premer d = √(4S/π). Najmanjši celi premer z dopustno napetostjo je 21 mm.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-premer
besedilo: »premer $d = \sqrt{\dfrac{4S}{\pi}} \approx 20{,}9\,\mathrm{mm}$, zato izberemo $21\,\mathrm{mm}$.« -/
theorem naloga_1_premer (S : ℝ) (hS : 0 < S) (h : 80000 / S = 39600 / presek 12 / 1.5) :
    √(4 * S / π) = √(4800 / 11) ∧ |√(4 * S / π) - 20.9| < 0.05 ∧ IsLeast {n : ℕ | 0 < n ∧ 80000 / presek n ≤ 39600 / presek 12 / 1.5} 21 := by
  have p := pi_pos
  have e : 4 * S / π = 4800 / 11 := by
    rw [presek_eq (by norm_num)] at h
    field_simp at h ⊢
    norm_num at h ⊢; linarith
  refine ⟨by rw [e], by rw [e]; exact kor (by norm_num) (by norm_num) (by norm_num) (by norm_num), ⟨by norm_num, ?_⟩, ?_⟩
  · rw [dopustno (by norm_num)]; norm_num
  · rintro n ⟨h1, h2⟩
    rw [dopustno (by exact_mod_cast h1)] at h2
    by_contra hn
    have : (n : ℝ) ≤ 20 := by exact_mod_cast (by omega : n ≤ 20)
    have h1' : (0 : ℝ) < n := by exact_mod_cast h1
    nlinarith

example := naloga_1_premer (80000 / (39600 / presek 12 / 1.5)) (by have := presek_poz (d := 12) (by norm_num); positivity) (by have := presek_poz (d := 12) (by norm_num); field_simp)

/-- Presek in napetost pri 21 mm; napetost je pod dogovorno mejo tečenja.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-napetost
besedilo: »S $d = 21\,\mathrm{mm}$: $S = \dfrac{\pi \cdot 21^2}{4} \approx 346{,}4\,\mathrm{mm^2}$, napetost $\dfrac{80\,000}{346{,}4}\,\mathrm{MPa} \approx 231\,\mathrm{MPa}$ je pod mejo tečenja« -/
theorem naloga_1_napetost : presek 21 = π * 21 ^ 2 / 4 ∧ |presek 21 - 346.4| < 0.05 ∧ |80000 / presek 21 - 231| < 0.5 ∧ |(80000 : ℝ) / 346.4 - 231| < 0.5 ∧ 80000 / presek 21 < 39600 / presek 12 := by
  have := pi_meji
  have a := nap (F := 80000) (d := 21) (x := 231) (e := 0.5) (by norm_num) (by linarith) (by linarith)
  have b := abs_lt.1 rp
  exact ⟨presek_eq (by norm_num), preseki.2.2.2.1, a, by norm_num [abs_lt], by linarith [b.1, (abs_lt.1 a).2]⟩

/-- pomozno -/
theorem palica {x : ℝ} (h : Elast 210000 80000 21 2000 x) : x = 80000 * 2000 / (210000 * presek 21) ∧ |x - 2.20| < 0.005 := by
  have := pi_meji
  have e := (podaljsek_palice 210000 80000 21 2000 x (by norm_num) (by norm_num) (by norm_num)).1 h
  have p := presek_poz (d := 21) (by norm_num)
  refine ⟨e, ?_⟩
  rw [e]
  refine delj (by positivity) ?_ ?_ <;> rw [presek_eq (by norm_num)] <;> linarith

/-- Podaljšek palice s premerom 21 mm in dolžino 2 m.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-podaljsek
besedilo: »$\Delta L = \dfrac{F L_0}{E S} = \dfrac{80\,000 \cdot 2000}{210\,000 \cdot 346{,}4}\,\mathrm{mm} \approx 2{,}20\,\mathrm{mm}$.« -/
theorem naloga_1_podaljsek (x : ℝ) (h : Elast 210000 80000 21 2000 x) :
    x = 80000 * 2000 / (210000 * presek 21) ∧ |(80000 : ℝ) * 2000 / (210000 * 346.4) - 2.20| < 0.005 ∧ |x - 2.20| < 0.005 :=
  ⟨(palica h).1, by norm_num [abs_lt], (palica h).2⟩

example := naloga_1_podaljsek _ ((elast_iff (by norm_num) (by norm_num)).2 rfl)

/-- Najmanjši celi premer in podaljšek palice.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-1-odgovor
besedilo: »palica mora imeti premer $21\,\mathrm{mm}$ in se podaljša za okoli $2{,}2\,\mathrm{mm}$.« -/
theorem naloga_1_odgovor (x : ℝ) (h : Elast 210000 80000 21 2000 x) :
    IsLeast {n : ℕ | 0 < n ∧ 80000 / presek n ≤ 39600 / presek 12 / 1.5} 21 ∧ |x - 2.2| < 0.05 := by
  have p := presek_poz (d := 12) (by norm_num)
  have a := abs_lt.1 (palica h).2
  exact ⟨(naloga_1_premer (80000 / (39600 / presek 12 / 1.5)) (by positivity) (by field_simp)).2.2, by rw [abs_lt]; constructor <;> linarith [a.1, a.2]⟩

example := naloga_1_odgovor _ ((elast_iff (by norm_num) (by norm_num)).2 rfl)

/-! ## Naloga 2 -/

/-- Napetost σ, enakomerno porazdeljena po krogu s premerom d, da silo F natanko pri σ = F/S: inženirska s prvotnim premerom d₀, prava s trenutnim premerom d.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#definiciji
besedilo: »Inženirska napetost je $\sigma = F/S_0$ (prvotni presek), prava $\sigma_\mathrm{p} = F/S$ (trenutni presek).« -/
theorem definiciji (F σ τ d₀ d : ℝ) (h0 : 0 < d₀) (hd : 0 < d) : ((∫ _ in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (d₀ / 2), σ) = F ↔ σ = F / presek d₀) ∧
    ((∫ _ in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (d / 2), τ) = F ↔ τ = F / presek d) := by
  have k : ∀ d s : ℝ, 0 < d → ((∫ _ in Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (d / 2), s) = F ↔ s = F / presek d) := fun d s hd => by
    rw [setIntegral_const, smul_eq_mul, eq_div_iff (presek_poz hd).ne', mul_comm]; rfl
  exact ⟨k _ _ h0, k _ _ hd⟩

example := definiciji 41600 530 600 10 9.3 (by norm_num) (by norm_num)

/-- Trenutni presek iz stalne prostornine.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#stalna-prostornina
besedilo: »Stalna prostornina: $S L = S_0 L_0$; z $L = L_0(1 + \varepsilon)$ dobimo $S = \dfrac{S_0}{1 + \varepsilon}$.« -/
theorem stalna_prostornina (S S₀ L L₀ e : ℝ) (hL₀ : 0 < L₀) (he : 0 < 1 + e) (hL : L = L₀ * (1 + e)) : S * L = S₀ * L₀ ↔ S = S₀ / (1 + e) := by
  rw [eq_div_iff he.ne', hL]
  constructor
  · intro h; exact mul_left_cancel₀ hL₀.ne' (by linarith)
  · intro h; rw [← h]; ring

example := stalna_prostornina (78.54 / 1.15) 78.54 57.5 50 0.15 (by norm_num) (by norm_num) (by norm_num)

/-- Prava napetost pri enakomerni deformaciji.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#prava-iz-inzenirske
besedilo: »$\sigma_\mathrm{p} = \dfrac{F}{S} = \dfrac{F(1 + \varepsilon)}{S_0} = \sigma(1 + \varepsilon)$« -/
theorem prava_iz_inzenirske (F S S₀ L L₀ e : ℝ) (hS₀ : 0 < S₀) (hL₀ : 0 < L₀) (he : 0 < 1 + e) (hV : S * L = S₀ * L₀) (hL : L = L₀ * (1 + e)) :
    F / S = F * (1 + e) / S₀ ∧ F / S = F / S₀ * (1 + e) := (prava hS₀ hL₀ he hV hL).2

example := prava_iz_inzenirske 41600 (78.54 / 1.15) 78.54 57.5 50 0.15 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ploščina pod premico do raztezka e = Rₑ/E.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-2-energija
besedilo: »delo na enoto prostornine je ploščina pod premico: $U_\mathrm{p} = \int_0^{\varepsilon_e} E\varepsilon\,\mathrm{d}\varepsilon = \tfrac12 E\varepsilon_e^2 = \dfrac{R_e^2}{2E}$.« -/
theorem naloga_2_energija (E d L x Re : ℝ) (F : ℝ → ℝ) (hE : 0 < E) (hd : 0 < d) (hL : 0 < L) (hx : 0 ≤ x) (h : ∀ u ∈ Icc 0 x, Elast E (F u) d L u) (hR : Re = F x / presek d) :
    (∫ u in (0 : ℝ)..x, F u) / (presek d * L) = ∫ e in (0 : ℝ)..(x / L), E * e ∧ ∫ e in (0 : ℝ)..(x / L), E * e = 1 / 2 * E * (x / L) ^ 2 ∧ 1 / 2 * E * (x / L) ^ 2 = Re ^ 2 / (2 * E) :=
  ⟨(prozna_energija E d L x Re F hE hd hL hx h hR).1, trikotnik _ _, by rw [(energija hE hd hL hx h hR).2]; field_simp⟩

example := naloga_2_energija 210000 10 50 0.08 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (prozna_sila 210000 10 50 (by norm_num) (by norm_num) 0.08) rfl

/-- Vrednost za Rₑ = 355 MPa in E = 210 GPa.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-2-vrednost
besedilo: »$U_\mathrm{p} = \dfrac{355^2}{2 \cdot 210\,000}\,\mathrm{MPa} \approx 0{,}300\,\mathrm{MJ/m^3}$.« -/
theorem naloga_2_vrednost : |(355 : ℝ) ^ 2 / (2 * 210000) - 0.300| < 0.0005 := by norm_num [abs_lt]

/-- Delo na enoto prostornine za jeklo, ki do Rₑ = 355 MPa izpolnjuje Hookov zakon.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#naloga-2-odgovor
besedilo: »jeklo do meje tečenja shrani okoli $0{,}30\,\mathrm{MJ/m^3}$ prožne energije.« -/
theorem naloga_2_odgovor (d L x : ℝ) (F : ℝ → ℝ) (hd : 0 < d) (hL : 0 < L) (hx : 0 ≤ x) (h : ∀ u ∈ Icc 0 x, Elast 210000 (F u) d L u) (hR : 355 = F x / presek d) :
    |(∫ u in (0 : ℝ)..x, F u) / (presek d * L) - 0.30| < 0.005 := by
  rw [(energija (by norm_num) hd hL hx h hR).1]; norm_num [abs_lt]

example := naloga_2_odgovor 10 210 0.355 _ (by norm_num) (by norm_num) (by norm_num) (prozna_sila 210000 10 210 (by norm_num) (by norm_num) 0.355)
  (by have := presek_poz (d := 10) (by norm_num); field_simp; norm_num)

/-! ## Bolj natančno -/

/-- Prava deformacija kot integral dL/L od L₀ do L; pri zaporednih raztegih L₀ → L → M se prave deformacije seštejejo.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#prava-deformacija
besedilo: »z integracijo $\varepsilon_\mathrm{p} = \ln(L/L_0) = \ln(1 + \varepsilon)$« -/
theorem prava_deformacija (L₀ L M e : ℝ) (h0 : 0 < L₀) (hL : 0 < L) (hM : 0 < M) (he : e = (L - L₀) / L₀) :
    ∫ l in L₀..L, 1 / l = log (L / L₀) ∧ log (L / L₀) = log (1 + e) ∧ log (L / L₀) + log (M / L) = log (M / L₀) := by
  refine ⟨integral_one_div_of_pos h0 hL, by rw [he]; congr 1; field_simp; ring, ?_⟩
  rw [Real.log_div hL.ne' h0.ne', Real.log_div hM.ne' hL.ne', Real.log_div hM.ne' h0.ne']; ring

example := prava_deformacija 50 57.5 61 0.15 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Trdota kot sila na ploščino plašča piramide z diagonalo d in kotom 136° ter stalnica za silo v newtonih.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#vickers-izpeljava
besedilo: »**Formula za Vickers.** Piramida ima kot med ploskvama $136^\circ$. Trdota je sila na ploščino vtiska: $\mathrm{HV} = \dfrac{2F\sin 68^\circ}{d^2}$ v $\mathrm{kgf/mm^2}$. Ko silo vstavimo v newtonih, pomnožimo z $1/9{,}807 \approx 0{,}102$, zato je konstanta $2 \cdot \sin 68^\circ \cdot 0{,}102 \approx 0{,}1891$.« -/
theorem vickers_izpeljava (F d s h : ℝ) (hh : 0 < h) (hs : 0 < s) (hk : s / 2 = h * tan (68 * π / 180)) (hd : d ^ 2 = s ^ 2 + s ^ 2) :
    F / vtisk s h = 2 * F * sin (68 * π / 180) / d ^ 2 ∧ |(1 : ℝ) / 9.807 - 0.102| < 0.0005 ∧ |2 * sin (68 * π / 180) * 0.102 - 0.1891| < 0.00005 := by
  have a := abs_lt.1 sin68
  exact ⟨vickers hh hs hk hd, by norm_num [abs_lt], by rw [abs_lt]; constructor <;> linarith [a.1, a.2]⟩

example := vickers_izpeljava 30 (2 * tan (68 * π / 180) * √2) (2 * tan (68 * π / 180)) 1 one_pos (by have := tan_poz; positivity) (by ring) (diagonala _)

/-! ## Preveri se -/

/-- Pravilna napetost; napačna računa s πd² (44,2) in d² (139) sta drugačna.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#kviz-napetost
besedilo: »$S = \pi \cdot 12{,}0^2/4 \approx 113{,}1\,\mathrm{mm^2}$, $\sigma = 20\,000\,\mathrm{N}/113{,}1\,\mathrm{mm^2} \approx 177\,\mathrm{MPa}$.« -/
theorem kviz_napetost : presek 12 = π * 12.0 ^ 2 / 4 ∧ |presek 12 - 113.1| < 0.05 ∧ |20000 / presek 12 - 177| < 0.5 ∧ |(20000 : ℝ) / 113.1 - 177| < 0.5 ∧
    |20000 / (π * 12 ^ 2) - 44.2| < 0.05 ∧ |(20000 : ℝ) / 12 ^ 2 - 139| < 0.5 := by
  have := pi_meji
  have p := pi_pos
  exact ⟨naloga_1_presek.1, preseki.2.2.1, nap (by norm_num) (by linarith) (by linarith), by norm_num [abs_lt], delj (by positivity) (by linarith) (by linarith), by norm_num [abs_lt]⟩

/-- Natezna trdnost s prvotnim presekom; študentov račun s presekom vratu da okoli 1470 MPa, kar je več kot dvakrat preveč.
trditev: UNI-ULFKKT-MATINZ/mehanske-lastnosti-materialov#kviz-trdnost
besedilo: »Natezno trdnost računamo s prvotnim presekom: $R_m = 41\,600/78{,}5 \approx 530\,\mathrm{MPa}$.« -/
theorem kviz_trdnost : |41600 / presek 10 - 530| < 0.5 ∧ |(41600 : ℝ) / 78.5 - 530| < 0.5 ∧ |(41600 : ℝ) / 28.3 - 1470| < 5 ∧ 2 * (41600 / presek 10) < 41600 / presek 6 := by
  have := pi_meji
  have a := nap (F := 41600) (d := 10) (x := 530) (e := 0.5) (by norm_num) (by linarith) (by linarith)
  have b := nap (F := 41600) (d := 6) (x := 1471) (e := 1) (by norm_num) (by linarith) (by linarith)
  exact ⟨a, by norm_num [abs_lt], by norm_num [abs_lt], by linarith [(abs_lt.1 a).2, (abs_lt.1 b).1]⟩

end Evklid.Lekcije.UNI_ULFKKT_MATINZ.MehanskeLastnostiMaterialov
