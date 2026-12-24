/-
vir: content/lessons/UNI-ULFKKT-KEMIJA/plini.md
sha256: e00c893521db3eb62bc6bf2823ecc079348a7eb5e48a00c7ebab07f5c18a6c2f
Model: količine so realna števila v osnovnih enotah SI (Pa, m³, K, mol, J); L, kPa, bar in MPa so faktorji, molske mase so v g/mol, mase v g (v kinetični teoriji kg).
`R` = 8,314, `K t` = t + 273,15. `Plin p V n T` je plinska enačba pV = nRT; iz Boylovega, Charlesovega in Avogadrovega zakona je izpeljana v `izpeljava_enacbe`, v računih je predpostavka.
Parcialni tlak `parc` je tlak, ki bi ga komponenta imela sama; da je tlak zmesi vsota, je izpeljano iz tega, da je skupna množina vsota množin in da zmes uboga pV = nRT.
Kinetični model `Kocka`: N ≥ 1 molekul z maso m v kocki s stranico l; molekula ob prožnem odboju preda 2m|v_x| in se vrne po 2l/|v_x| (`sila`), tlak je vsota sil na ploščino,
povprečja kvadratov komponent so enaka v vseh smereh. Naloga 1: razmerje 2 H₂ : 1 O₂ iz urejene enačbe. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: definicije tlaka, prostornine, temperature in enot kot vrstice; da resnični plini ubogajo te zakone in kdaj ne; obnašanje v limiti nizkega tlaka;
kateri plin ima dano molsko maso; van der Waalsova enačba kot zakon (samo njena rešitev za p) in njena razlaga; uporaba v bioprocesih; zgodbe, risba, simboli, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_KEMIJA.Plini

/-! ## Količine in zakoni -/

/-- Splošna plinska konstanta. -/
noncomputable def R : ℝ := 8.314
/-- Avogadrova konstanta. -/
noncomputable def NA : ℝ := 6.02214076 * 10 ^ 23
/-- Boltzmannova konstanta. -/
noncomputable def kB : ℝ := R / NA
/-- Absolutna temperatura za t stopinj Celzija. -/
noncomputable def K (t : ℝ) : ℝ := t + 273.15
/-- Liter v kubičnih metrih. -/
noncomputable def L : ℝ := 1 / 1000
/-- Kilopaskal v paskalih. -/
noncomputable def kPa : ℝ := 1000
/-- Plinska enačba pV = nRT. -/
def Plin (p V n T : ℝ) : Prop := p * V = n * R * T
/-- Parcialni tlak komponente z množino n v prostornini V pri temperaturi T. -/
noncomputable def parc (n V T : ℝ) : ℝ := n * R * T / V

/-- pomozno -/
theorem R_poz : 0 < R := by norm_num [R]
/-- pomozno -/
theorem NA_poz : 0 < NA := by norm_num [NA]
/-- pomozno -/
theorem kB_poz : 0 < kB := div_pos R_poz NA_poz
/-- pomozno -/
theorem kB_NA : kB * NA = R := div_mul_cancel₀ _ NA_poz.ne'
/-- pomozno -/
theorem mnozina {p V n T : ℝ} (hT : 0 < T) : Plin p V n T ↔ n = p * V / (R * T) := by
  have := R_poz
  rw [Plin, eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
/-- pomozno -/
theorem tlak {p V n T : ℝ} (hV : 0 < V) : Plin p V n T ↔ p = parc n V T := by
  rw [Plin, parc, eq_div_iff hV.ne']
/-- pomozno -/
theorem koren_meja {x : ℝ} (b d : ℝ) (hd : 0 < d) (hb : 0 ≤ b - d) (h1 : (b - d) ^ 2 < x) (h2 : x < (b + d) ^ 2) :
    |√x - b| ≤ d := by
  have h3 := (Real.lt_sqrt hb).2 h1
  have h4 := (Real.sqrt_lt' (by linarith : 0 < b + d)).2 h2
  rw [abs_le]; constructor <;> linarith

/-! ## Razlaga 1 do 3 -/

/-- Uvodni račun: množina metana v 1,00 m³ pri 15 °C in 101,325 kPa.
trditev: UNI-ULFKKT-KEMIJA/plini#uvodni-racun
besedilo: »$$n = \frac{pV}{RT} = \frac{101\,325\,\mathrm{Pa} \cdot 1{,}00\,\mathrm{m^3}}{8{,}314\,\mathrm{J/(mol\,K)} \cdot 288{,}15\,\mathrm{K}} \approx 42{,}3\,\mathrm{mol}.$$« -/
theorem uvodni_racun (n : ℝ) (h : Plin 101325 1.00 n (K 15)) : n = 101325 * 1.00 / (8.314 * 288.15) ∧ |n - 42.3| ≤ 0.05 := by
  rw [(mnozina (by norm_num [K])).1 h]; norm_num [K, R, abs_le]
example := uvodni_racun (101325 * 1.00 / (R * K 15)) ((mnozina (by norm_num [K])).2 rfl)
/-- Uvodni račun: masa te množine metana.
trditev: UNI-ULFKKT-KEMIJA/plini#uvodna-masa
besedilo: »Z $M(\mathrm{CH_4}) = 16{,}04\,\mathrm{g/mol}$ je to okoli $678\,\mathrm{g}$ metana.« -/
theorem uvodna_masa (n : ℝ) (h : Plin 101325 1.00 n (K 15)) : |n * 16.04 - 678| ≤ 0.5 := by
  rw [(uvodni_racun n h).1]; norm_num [abs_le]
example := uvodna_masa (101325 * 1.00 / (R * K 15)) ((mnozina (by norm_num [K])).2 rfl)

/-- Razlaga 2, Boylov zakon: stanji z istima n in T; podvojen tlak (p > 0) razpolovi prostornino.
trditev: UNI-ULFKKT-KEMIJA/plini#boyle
besedilo: »**Boylov zakon:** pri stalnih $T$ in $n$ je $pV = \text{konst.}$ (če tlak podvojimo, se prostornina razpolovi),« -/
theorem boyle (n T p V p' V' : ℝ) (hp : 0 < p) (h : Plin p V n T) (h' : Plin p' V' n T) : p * V = p' * V' ∧ (p' = 2 * p → V' = V / 2) := by
  have e : p * V = p' * V' := Eq.trans h (Eq.symm h')
  refine ⟨e, fun q => ?_⟩
  rw [q] at e
  exact mul_left_cancel₀ hp.ne' (by linarith)
example := (boyle 1 1 R 1 (2 * R) (1 / 2) R_poz (by unfold Plin; ring) (by unfold Plin; ring)).2 rfl
/-- Razlaga 2, Charlesov zakon: stanji z istima p > 0 in n.
trditev: UNI-ULFKKT-KEMIJA/plini#charles
besedilo: »**Gay-Lussacov (Charlesov) zakon:** pri stalnih $p$ in $n$ je $V/T = \text{konst.}$,« -/
theorem charles (n p V T V' T' : ℝ) (hp : 0 < p) (hT : 0 < T) (hT' : 0 < T') (h : Plin p V n T) (h' : Plin p V' n T') : V / T = V' / T' := by
  unfold Plin at *
  rw [div_eq_div_iff hT.ne' hT'.ne']
  exact mul_left_cancel₀ hp.ne' (by linear_combination T' * h - T * h')
example := charles 1 R 1 1 2 2 R_poz one_pos two_pos (by unfold Plin; ring) (by unfold Plin; ring)
/-- Razlaga 2, Amontonsov zakon: stanji z istima V > 0 in n.
trditev: UNI-ULFKKT-KEMIJA/plini#amontons
besedilo: »**Amontonsov zakon:** pri stalnih $V$ in $n$ je $p/T = \text{konst.}$,« -/
theorem amontons (n V p T p' T' : ℝ) (hV : 0 < V) (hT : 0 < T) (hT' : 0 < T') (h : Plin p V n T) (h' : Plin p' V n T') : p / T = p' / T' := by
  unfold Plin at *
  rw [div_eq_div_iff hT.ne' hT'.ne']
  exact mul_left_cancel₀ hV.ne' (by linear_combination T' * h - T * h')
example := amontons 1 1 R 1 (2 * R) 2 one_pos one_pos two_pos (by unfold Plin; ring) (by unfold Plin; ring)
/-- Razlaga 2, Avogadrov zakon: stanji z istima p > 0 in T; enaki prostornini imata enaki množini (števili molekul nN_A).
trditev: UNI-ULFKKT-KEMIJA/plini#avogadro
besedilo: »**Avogadrov zakon:** pri stalnih $p$ in $T$ je $V/n = \text{konst.}$ (enake prostornine plinov pri enakih pogojih vsebujejo enako število molekul).« -/
theorem avogadro (p T V n V' n' : ℝ) (hp : 0 < p) (hT : 0 < T) (hn : 0 < n) (hn' : 0 < n') (h : Plin p V n T) (h' : Plin p V' n' T) :
    V / n = V' / n' ∧ (V = V' → n * NA = n' * NA) := by
  unfold Plin at *
  have := R_poz
  refine ⟨?_, fun q => ?_⟩
  · rw [div_eq_div_iff hn.ne' hn'.ne']
    exact mul_left_cancel₀ hp.ne' (by linear_combination n' * h - n * h')
  · rw [q, h'] at h
    rw [mul_right_cancel₀ (by positivity : R * T ≠ 0) (show n * (R * T) = n' * (R * T) by linarith)]
example := (avogadro R 1 1 1 1 1 R_poz one_pos one_pos one_pos (by unfold Plin; ring) (by unfold Plin; ring)).2 rfl

/-- Trije zakoni za prostornino V(n, T, p): pV je stalen pri istih n, T; V/T pri istih n, p; V/n pri istih p, T. -/
def Zakoni (V : ℝ → ℝ → ℝ → ℝ) : Prop :=
  (∀ n T p p', 0 < n → 0 < T → 0 < p → 0 < p' → p * V n T p = p' * V n T p') ∧
  (∀ n T T' p, 0 < n → 0 < T → 0 < T' → 0 < p → V n T p / T = V n T' p / T') ∧
  ∀ n n' T p, 0 < n → 0 < n' → 0 < T → 0 < p → V n T p / n = V n' T p / n'
/-- pomozno -/
theorem zakoni_iff (V : ℝ → ℝ → ℝ → ℝ) : Zakoni V ↔ ∃ c, ∀ n T p, 0 < n → 0 < T → 0 < p → p * V n T p = n * c * T := by
  constructor
  · rintro ⟨b, c, a⟩
    refine ⟨V 1 1 1, fun n T p hn hT hp => ?_⟩
    have h1 := b n T p 1 hn hT hp one_pos
    have h2 := c n T 1 1 hn hT one_pos one_pos
    have h3 := a n 1 1 1 hn one_pos one_pos one_pos
    rw [div_one, div_eq_iff hT.ne'] at h2
    rw [div_one, div_eq_iff hn.ne'] at h3
    rw [h1, h2, h3]; ring
  · rintro ⟨c, h⟩
    have e : ∀ n T p, 0 < n → 0 < T → 0 < p → V n T p = n * c * T / p := fun n T p hn hT hp => by
      rw [eq_div_iff hp.ne', ← h n T p hn hT hp]; ring
    refine ⟨fun n T p p' hn hT hp hp' => by rw [h n T p hn hT hp, h n T p' hn hT hp'], fun n T T' p hn hT hT' hp => ?_, fun n n' T p hn hn' hT hp => ?_⟩
    · rw [e n T p hn hT hp, e n T' p hn hT' hp]; field_simp
    · rw [e n T p hn hT hp, e n' T p hn' hT hp]; field_simp
/-- pomozno -/
theorem zakoni_prica : Zakoni fun n T p => n * R * T / p := (zakoni_iff _).2 ⟨R, fun n T p _ _ hp => by field_simp⟩

/-- Razlaga 3, izpeljava: iz treh zakonov za pozitivne n, T, p (in pozitivne prostornine) sledi V = R'·nT/p z eno pozitivno konstanto R' za vse n, T, p.
Da je R' za vse pline enaka, je izkustveno.
trditev: UNI-ULFKKT-KEMIJA/plini#izpeljava-enacbe
besedilo: »po Boylu je $V \propto 1/p$ (pri stalnih $T$, $n$), po Charlesu $V \propto T$ (pri stalnih $p$, $n$), po Avogadru $V \propto n$ (pri stalnih $p$, $T$). Ker vsaka sorazmernost velja, ko sta drugi dve količini stalni, je $V \propto nT/p$« -/
theorem izpeljava_enacbe (V : ℝ → ℝ → ℝ → ℝ) (h : Zakoni V) (h0 : 0 < V 1 1 1) : ∃ R' > 0, ∀ n T p, 0 < n → 0 < T → 0 < p → V n T p = R' * (n * T / p) := by
  obtain ⟨c, hc⟩ := (zakoni_iff V).1 h
  refine ⟨c, ?_, fun n T p hn hT hp => ?_⟩
  · have := hc 1 1 1 one_pos one_pos one_pos; linarith
  · rw [← mul_div_assoc, eq_div_iff hp.ne']; linarith [hc n T p hn hT hp]
example := izpeljava_enacbe _ zakoni_prica (by have := R_poz; positivity)

/-- Razlaga 3, enote: tlak P v kPa in prostornina W v L dasta isto enačbo z isto številsko vrednostjo R.
trditev: UNI-ULFKKT-KEMIJA/plini#enote
besedilo: »Ker je $1\,\mathrm{J} = 1\,\mathrm{Pa\,m^3}$, moramo vstaviti tlak v $\mathrm{Pa}$ in prostornino v $\mathrm{m^3}$. Priročno je tudi $R = 8{,}314\,\mathrm{kPa\,L/(mol\,K)}$ (tlak v $\mathrm{kPa}$, prostornina v $\mathrm{L}$)« -/
theorem enote (P W n T : ℝ) : Plin (P * kPa) (W * L) n T ↔ P * W = n * 8.314 * T := by
  unfold Plin kPa L R; constructor <;> intro h <;> linarith

/-- Razlaga 3: stalna množina, temperaturi pozitivni.
trditev: UNI-ULFKKT-KEMIJA/plini#dve-stanji
besedilo: »$$\frac{p_1V_1}{T_1} = \frac{p_2V_2}{T_2}.$$« -/
theorem dve_stanji (n p₁ V₁ T₁ p₂ V₂ T₂ : ℝ) (h1 : 0 < T₁) (h2 : 0 < T₂) (a : Plin p₁ V₁ n T₁) (b : Plin p₂ V₂ n T₂) :
    p₁ * V₁ / T₁ = p₂ * V₂ / T₂ := by rw [a, b]; field_simp
example := dve_stanji 1 R 1 1 (2 * R) 1 2 one_pos two_pos (by unfold Plin; ring) (by unfold Plin; ring)
/-- Razlaga 3: pV/T je enak nR v vsakem stanju s T > 0.
trditev: UNI-ULFKKT-KEMIJA/plini#konstanta
besedilo: »To sledi neposredno iz $pV/T = nR$, kar je pri stalnem $n$ konstanta.« -/
theorem konstanta (n p V T : ℝ) (h : 0 < T) : Plin p V n T ↔ p * V / T = n * R := by
  rw [Plin, div_eq_iff h.ne']
example := konstanta 1 1 1 1 one_pos

/-- Premisli: števec pri 5 °C in 15 °C, isti p in V; razmerje množin in množina pri 5 °C.
trditev: UNI-ULFKKT-KEMIJA/plini#hladen-stevec
besedilo: »Več. Pri stalnih $p$ in $V$ je $n \propto 1/T$, zato se množina poveča za faktor $288{,}15/278{,}15 \approx 1{,}036$, na okoli $43{,}8\,\mathrm{mol}$ (za približno $3{,}6\,\%$)« -/
theorem hladen_stevec (n n' : ℝ) (h : Plin 101325 1.00 n (K 15)) (h' : Plin 101325 1.00 n' (K 5)) :
    n < n' ∧ n' / n = 288.15 / 278.15 ∧ |n' / n - 1.036| ≤ 0.0005 ∧ |n' - 43.8| ≤ 0.05 ∧ |(n' / n - 1) * 100 - 3.6| ≤ 0.05 := by
  rw [(mnozina (by norm_num [K])).1 h, (mnozina (by norm_num [K])).1 h']; norm_num [K, R, abs_le]
example := hladen_stevec (101325 * 1.00 / (R * K 15)) (101325 * 1.00 / (R * K 5)) ((mnozina (by norm_num [K])).2 rfl) ((mnozina (by norm_num [K])).2 rfl)

/-- pomozno -/
theorem molska {p V n T : ℝ} (hp : 0 < p) (hn : 0 < n) (h : Plin p V n T) : V / n = R * T / p := by
  rw [div_eq_div_iff hn.ne' hp.ne']; unfold Plin at h; linarith
/-- Razlaga 3, molska prostornina V/n = RT/p (v L/mol) pri treh parih pogojev.
trditev: UNI-ULFKKT-KEMIJA/plini#molska-prostornina
besedilo: »**Molska prostornina** idealnega plina pri $0\,^\circ\mathrm{C}$ in $101{,}325\,\mathrm{kPa}$ je $V_m = RT/p \approx 22{,}4\,\mathrm{L/mol}$. (Pri standardnem tlaku $100\,\mathrm{kPa}$ in $0\,^\circ\mathrm{C}$ je $22{,}7\,\mathrm{L/mol}$, pri $25\,^\circ\mathrm{C}$ in $101{,}325\,\mathrm{kPa}$ pa $24{,}5\,\mathrm{L/mol}$« -/
theorem molska_prostornina : (∀ p V n T, 0 < p → 0 < n → Plin p V n T → V / n = R * T / p) ∧ |R * K 0 / 101325 / L - 22.4| ≤ 0.05 ∧
    |R * K 0 / 100000 / L - 22.7| ≤ 0.05 ∧ |R * K 25 / 101325 / L - 24.5| ≤ 0.05 :=
  ⟨fun _ _ _ _ hp hn h => molska hp hn h, by norm_num [R, K, L, abs_le], by norm_num [R, K, L, abs_le], by norm_num [R, K, L, abs_le]⟩
example := molska_prostornina.1 R 1 1 1 R_poz one_pos (by unfold Plin; ring)

/-! ## Razlaga 4 do 7 -/

/-- pomozno -/
theorem gostota_e {p V m M T : ℝ} (hV : 0 < V) (hM : 0 < M) (h : Plin p V (m / M) T) : p * M = m / V * R * T := by
  unfold Plin at h
  have : p * M * V = m * R * T := by
    rw [mul_right_comm, h]; field_simp
  rw [show m / V * R * T = m * R * T / V by ring, eq_div_iff hV.ne']; exact this
/-- Razlaga 4: z n = m/M in ρ = m/V (vse količine pozitivne) trije enakovredni zapisi.
trditev: UNI-ULFKKT-KEMIJA/plini#gostota
besedilo: »$$pM = \rho RT \quad\Rightarrow\quad M = \frac{\rho RT}{p}, \qquad \rho = \frac{pM}{RT}.$$« -/
theorem gostota (p V m M T ρ : ℝ) (hp : 0 < p) (hV : 0 < V) (hM : 0 < M) (hT : 0 < T) (hρ : ρ = m / V) (h : Plin p V (m / M) T) :
    p * M = ρ * R * T ∧ M = ρ * R * T / p ∧ ρ = p * M / (R * T) := by
  have e := gostota_e hV hM h
  have := R_poz
  rw [← hρ] at e
  exact ⟨e, by rw [eq_div_iff hp.ne']; linarith, by rw [eq_div_iff (by positivity)]; linarith⟩
example := gostota R 1 1 1 1 1 R_poz one_pos one_pos one_pos (by norm_num) (by unfold Plin; ring)
/-- Razlaga 4: pri istih p, T > 0 je razmerje gostot enako razmerju molskih mas; CO₂ (44) je gostejši od zraka (29), helij (4) redkejši.
trditev: UNI-ULFKKT-KEMIJA/plini#gostejsi
besedilo: »Gostota plina je sorazmerna z molsko maso: pri enakih pogojih je $\mathrm{CO_2}$ ($44\,\mathrm{g/mol}$) gostejši od zraka (povprečno $29\,\mathrm{g/mol}$), helij ($4\,\mathrm{g/mol}$) pa redkejši.« -/
theorem gostejsi (p T : ℝ) (hp : 0 < p) (hT : 0 < T) : (∀ M M', 0 < M' → p * M / (R * T) / (p * M' / (R * T)) = M / M') ∧
    p * 29 / (R * T) < p * 44 / (R * T) ∧ p * 4 / (R * T) < p * 29 / (R * T) := by
  have := R_poz
  refine ⟨fun M M' h => by field_simp, ?_, ?_⟩ <;> gcongr <;> norm_num
example := (gostejsi 1 1 one_pos one_pos).1 1 1 one_pos

/-- Razlaga 5, Daltonov zakon: v prostornini V > 0 je zmes snovi i ∈ s z množinami n i; zmes s skupno množino uboga plinsko enačbo, vsaka komponenta sama bi imela tlak p_i.
trditev: UNI-ULFKKT-KEMIJA/plini#dalton
besedilo: »$$p = p_1 + p_2 + \dots = \sum_i p_i.$$« -/
theorem dalton {ι : Type} (s : Finset ι) (n pi : ι → ℝ) (p V T : ℝ) (hV : 0 < V) (h : Plin p V (∑ i ∈ s, n i) T) (hi : ∀ i ∈ s, Plin (pi i) V (n i) T) :
    p = ∑ i ∈ s, pi i := by
  have : ∀ i ∈ s, pi i = parc (n i) V T := fun i h => (tlak hV).1 (hi i h)
  rw [Finset.sum_congr rfl this, (tlak hV).1 h]
  simp only [parc, ← Finset.sum_div, ← Finset.sum_mul]
/-- pomozno -/
theorem dalton_prica : ∀ i ∈ (Finset.univ : Finset (Fin 2)), Plin ((![R, R] : Fin 2 → ℝ) i) 1 ((![1, 1] : Fin 2 → ℝ) i) 1 := by
  intro i _; fin_cases i <;> simp [Plin]
example := dalton (Finset.univ) (![1, 1] : Fin 2 → ℝ) (![R, R]) (2 * R) 1 1 one_pos (by norm_num [Plin]) dalton_prica
/-- Razlaga 5, dokaz: vsota parcialnih tlakov je tlak skupne množine; količnik p_i/p je množinski delež (skupna množina, V, T pozitivne).
trditev: UNI-ULFKKT-KEMIJA/plini#dalton-dokaz
besedilo: »*Dokaz:* $\sum_i p_i = \sum_i n_iRT/V = (\sum_i n_i)RT/V = nRT/V$, kar je tlak celotne množine $n$. Iz tega sledi zveza z **množinskim deležem** $x_i = n_i/n_{\text{skupna}}$: deljenje $p_i = n_iRT/V$ s $p = nRT/V$ da« -/
theorem dalton_dokaz {ι : Type} (s : Finset ι) (n : ι → ℝ) (V T : ℝ) (hV : 0 < V) (hT : 0 < T) (hn : 0 < ∑ i ∈ s, n i) :
    ∑ i ∈ s, parc (n i) V T = (∑ i ∈ s, n i) * R * T / V ∧ Plin (∑ i ∈ s, parc (n i) V T) V (∑ i ∈ s, n i) T ∧
    ∀ i, parc (n i) V T / parc (∑ i ∈ s, n i) V T = n i / ∑ i ∈ s, n i := by
  have := R_poz
  have e : ∑ i ∈ s, parc (n i) V T = (∑ i ∈ s, n i) * R * T / V := by simp only [parc, ← Finset.sum_div, ← Finset.sum_mul]
  exact ⟨e, (tlak hV).2 e, fun i => by unfold parc; field_simp⟩
example := dalton_dokaz (Finset.univ) (![1, 1] : Fin 2 → ℝ) 1 1 one_pos one_pos (by norm_num)
/-- Razlaga 5: parcialni tlak je delež x_i = n_i/n krat skupni tlak p zmesi; vsota deležev je 1.
trditev: UNI-ULFKKT-KEMIJA/plini#delezi
besedilo: »$$p_i = x_i\,p, \qquad \sum_i x_i = 1.$$« -/
theorem delezi {ι : Type} (s : Finset ι) (n : ι → ℝ) (p V T : ℝ) (hV : 0 < V) (hn : 0 < ∑ i ∈ s, n i) (h : Plin p V (∑ i ∈ s, n i) T) :
    (∀ i, parc (n i) V T = n i / (∑ j ∈ s, n j) * p) ∧ ∑ i ∈ s, n i / (∑ j ∈ s, n j) = 1 := by
  refine ⟨fun i => ?_, by rw [← Finset.sum_div, div_self hn.ne']⟩
  rw [(tlak hV).1 h]; unfold parc; field_simp
example := delezi (Finset.univ) (![1, 1] : Fin 2 → ℝ) (2 * R) 1 1 one_pos (by norm_num) (by norm_num [Plin])

/-- Premisli: dušik n pri 100 kPa, z dodanim kisikom k (isti V, T) skupni tlak 150 kPa; parcialni tlak dušika ostane 100 kPa, delež je 2/3.
trditev: UNI-ULFKKT-KEMIJA/plini#dodan-kisik
besedilo: »Ostane $100\,\mathrm{kPa}$. Parcialni tlak $p_i = n_iRT/V$ je odvisen le od množine dušika, prostornine in temperature, ki se niso spremenile. Množinski delež dušika je sicer padel na $2/3$, a skupni tlak se je povečal: $\tfrac23 \cdot 150\,\mathrm{kPa} = 100\,\mathrm{kPa}$.« -/
theorem dodan_kisik (n k V T : ℝ) (hV : 0 < V) (_hn : 0 < n) (_hk : 0 < k) (h : Plin 100 V n T) (h' : Plin 150 V (n + k) T) :
    parc n V T = 100 ∧ n / (n + k) = 2 / 3 ∧ n / (n + k) * 150 = 100 := by
  have a := (tlak hV).1 h
  have b := (tlak hV).1 h'
  have q : n / (n + k) = parc n V T / parc (n + k) V T := by
    have hRT : R * T / V ≠ 0 := by
      intro h0; rw [parc, show n * R * T / V = n * (R * T / V) by ring, h0] at a; norm_num at a
    rw [parc, parc, show n * R * T / V = n * (R * T / V) by ring, show (n + k) * R * T / V = (n + k) * (R * T / V) by ring, mul_div_mul_right _ _ hRT]
  rw [q, ← a, ← b]; norm_num
example := dodan_kisik 2 1 1 (50 / R) one_pos two_pos one_pos (by have := R_poz; unfold Plin; field_simp; norm_num) (by have := R_poz; unfold Plin; field_simp; norm_num)

/-! ### Kinetični model -/

/-- Povprečje količine f po N molekulah. -/
noncomputable def povp {N : ℕ} (f : Fin N → ℝ) : ℝ := (∑ i, f i) / N
/-- Povprečna sila molekule s komponento hitrosti v na steno kocke s stranico l: predana gibalna količina (v se obrne v −v) na čas
med zaporednima trkoma z isto steno. -/
noncomputable def sila (m l v : ℝ) : ℝ := (m * |v| - m * (-|v|)) / (2 * l / |v|)
/-- Kvadrat hitrosti molekule. -/
def kv {N : ℕ} (vx vy vz : Fin N → ℝ) (i : Fin N) : ℝ := vx i ^ 2 + vy i ^ 2 + vz i ^ 2
/-- N molekul z maso m in komponentami hitrosti vx, vy, vz v kocki s stranico l in prostornino V; p je tlak na steno, pravokotno na x.
Smeri so enakovredne: povprečja kvadratov vseh treh komponent so enaka. -/
structure Kocka {N : ℕ} (m l : ℝ) (vx vy vz : Fin N → ℝ) (p V : ℝ) : Prop where
  nN : 0 < N
  hm : 0 < m
  hl : 0 < l
  prostornina : V = l ^ 3
  tlak : p = (∑ i, sila m l (vx i)) / l ^ 2
  smer_y : povp (fun i => vy i ^ 2) = povp (fun i => vx i ^ 2)
  smer_z : povp (fun i => vz i ^ 2) = povp (fun i => vx i ^ 2)
/-- pomozno -/
theorem sila_e (m l v : ℝ) (hl : 0 < l) : sila m l v = m * v ^ 2 / l := by
  unfold sila
  rcases eq_or_ne v 0 with h | h
  · simp [h]
  · have : |v| ≠ 0 := abs_ne_zero.2 h
    rw [← sq_abs v]; field_simp; ring
/-- pomozno -/
theorem povp_kv {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    povp (fun i => vx i ^ 2) = 1 / 3 * povp (kv vx vy vz) := by
  have e : povp (kv vx vy vz) = povp (fun i => vx i ^ 2) + povp (fun i => vy i ^ 2) + povp (fun i => vz i ^ 2) := by
    unfold povp kv; rw [Finset.sum_add_distrib, Finset.sum_add_distrib]; ring
  rw [e, h.smer_y, h.smer_z]; ring
/-- pomozno -/
theorem skupna_sila {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    ∑ i, sila m l (vx i) = N * m * povp (fun i => vx i ^ 2) / l := by
  have hN : (N : ℝ) ≠ 0 := by have := h.nN; positivity
  simp only [sila_e _ _ _ h.hl]
  rw [← Finset.sum_div, ← Finset.mul_sum]; unfold povp; field_simp
/-- pomozno -/
theorem tlak_x {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    p = N * m * povp (fun i => vx i ^ 2) / V := by
  have := h.hl
  rw [h.tlak, skupna_sila h, h.prostornina]; field_simp
/-- pomozno -/
theorem tretjina {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    p * V = 1 / 3 * N * m * povp (kv vx vy vz) := by
  have hV : V ≠ 0 := by rw [h.prostornina]; have := h.hl; positivity
  rw [tlak_x h, povp_kv h]; field_simp
/-- pomozno -/
theorem povp_wk {N : ℕ} (m : ℝ) (vx vy vz : Fin N → ℝ) :
    povp (fun i => 1 / 2 * m * kv vx vy vz i) = 1 / 2 * m * povp (kv vx vy vz) := by
  unfold povp; rw [← Finset.mul_sum]; ring
/-- pomozno -/
theorem temp {N : ℕ} {m l p V T : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) (hT : Plin p V (N / NA) T) :
    p * V = N * kB * T ∧ 1 / 3 * m * povp (kv vx vy vz) = kB * T ∧ povp (fun i => 1 / 2 * m * kv vx vy vz i) = 3 / 2 * kB * T := by
  have hN : (0 : ℝ) < N := by exact_mod_cast h.nN
  have hT' : p * V = N * kB * T := by rw [hT, kB]; ring
  have e : 1 / 3 * m * povp (kv vx vy vz) = kB * T :=
    mul_left_cancel₀ hN.ne' (by linarith [tretjina h])
  exact ⟨hT', e, by rw [povp_wk]; linarith⟩
/-- pomozno -/
theorem ef {N : ℕ} {m l p V T M : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) (hT : Plin p V (N / NA) T) (hM : M = m * NA) :
    povp (kv vx vy vz) = 3 * R * T / M ∧ √(povp (kv vx vy vz)) = √(3 * R * T / M) := by
  have hm := h.hm
  have := NA_poz
  have e := (temp h hT).2.1
  have : povp (kv vx vy vz) = 3 * R * T / M := by
    rw [eq_div_iff (by rw [hM]; positivity), hM, ← kB_NA]; linear_combination 3 * NA * e
  exact ⟨this, by rw [this]⟩
/-- pomozno -/
theorem dve : Kocka (N := 2) 1 1 ![1, -1] ![1, -1] ![1, -1] 2 1 := by
  refine ⟨by norm_num, one_pos, one_pos, by norm_num, ?_, rfl, rfl⟩
  simp only [sila_e _ _ _ one_pos, Fin.sum_univ_two]; norm_num
/-- pomozno -/
theorem dve_T : Plin 2 1 ((2 : ℕ) / NA) (1 / kB) := by
  have := R_poz; have := NA_poz; unfold Plin kB; field_simp; norm_num
/-- pomozno -/
theorem tezja : Kocka (N := 2) 4 1 ![1 / 2, -(1 / 2)] ![1 / 2, -(1 / 2)] ![1 / 2, -(1 / 2)] 2 1 := by
  refine ⟨by norm_num, by norm_num, one_pos, by norm_num, ?_, rfl, rfl⟩
  simp only [sila_e _ _ _ one_pos, Fin.sum_univ_two]; norm_num

/-- Razlaga 7: v modelu `Kocka` z M = mN_A in plinsko enačbo za n = N/N_A; v_rms je koren povprečja kvadrata hitrosti.
trditev: UNI-ULFKKT-KEMIJA/plini#kineticna
besedilo: »Za $N$ molekul z maso $m$ in povprečjem kvadrata hitrosti $\langle v^2 \rangle$ dobi $pV = \tfrac13 Nm\langle v^2 \rangle$. Primerjava s $pV = nRT$ da povprečno kinetično energijo molekule $\tfrac12 m\langle v^2 \rangle = \tfrac32 k_BT$ (Boltzmannova konstanta $k_B = R/N_A$, $N_A$ je Avogadrova konstanta) in korensko srednjo hitrost $v_\mathrm{rms} = \sqrt{3RT/M}$« -/
theorem kineticna {N : ℕ} {m l p V T M : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) (hT : Plin p V (N / NA) T) (hM : M = m * NA) :
    p * V = 1 / 3 * N * m * povp (kv vx vy vz) ∧ povp (fun i => 1 / 2 * m * kv vx vy vz i) = 3 / 2 * kB * T ∧ √(povp (kv vx vy vz)) = √(3 * R * T / M) :=
  ⟨tretjina h, (temp h hT).2.2, (ef h hT hM).2⟩
example := kineticna dve dve_T rfl

/-! ## Primera 1 in 2 -/

/-- Primer 1, obrazci: množina iz plinske enačbe (T > 0), temperatura v K, molska masa kot količnik m/n (n ≠ 0).
trditev: UNI-ULFKKT-KEMIJA/plini#p1-obrazci
besedilo: »$n = \dfrac{pV}{RT}$, $T = t + 273{,}15\,\mathrm{K}$, $m = nM$« -/
theorem p1_obrazci (p V n t m M : ℝ) (hT : 0 < K t) (hn : 0 < n) (hM : M = m / n) :
    (Plin p V n (K t) ↔ n = p * V / (R * K t)) ∧ K t = t + 273.15 ∧ m = n * M :=
  ⟨mnozina hT, rfl, by rw [hM]; field_simp⟩
example := p1_obrazci 1 1 1 0 1 1 (by norm_num [K]) one_pos (by norm_num)
/-- Primer 1, 1. korak: pretvorbe 200 kPa, 5,00 L, 25 °C.
trditev: UNI-ULFKKT-KEMIJA/plini#p1-pretvorbe
besedilo: »$p = 2{,}00 \cdot 10^5\,\mathrm{Pa}$, $V = 5{,}00 \cdot 10^{-3}\,\mathrm{m^3}$, $T = 298{,}15\,\mathrm{K}$.« -/
theorem p1_pretvorbe : 200 * kPa = 2.00 * 10 ^ 5 ∧ 5.00 * L = 5.00 * 10 ^ (-3 : ℤ) ∧ K 25 = 298.15 := by norm_num [kPa, L, K]
/-- Primer 1, 2. korak: števec 1000 J, imenovalec 2479 J/mol.
trditev: UNI-ULFKKT-KEMIJA/plini#p1-mnozina
besedilo: »$n = \dfrac{2{,}00 \cdot 10^5\,\mathrm{Pa} \cdot 5{,}00 \cdot 10^{-3}\,\mathrm{m^3}}{8{,}314\,\mathrm{J/(mol\,K)} \cdot 298{,}15\,\mathrm{K}} = \dfrac{1000\,\mathrm{J}}{2479\,\mathrm{J/mol}} \approx 0{,}403\,\mathrm{mol}$.« -/
theorem p1_mnozina (n : ℝ) (h : Plin (200 * kPa) (5.00 * L) n (K 25)) :
    n = 2.00 * 10 ^ 5 * (5.00 * 10 ^ (-3 : ℤ)) / (8.314 * 298.15) ∧ (2.00 * 10 ^ 5 * (5.00 * 10 ^ (-3 : ℤ)) : ℝ) = 1000 ∧
    |(8.314 * 298.15 : ℝ) - 2479| ≤ 0.5 ∧ |n - 0.403| ≤ 0.0005 := by
  rw [(mnozina (by norm_num [K])).1 h]; norm_num [kPa, L, K, R, abs_le]
example := p1_mnozina (200 * kPa * (5.00 * L) / (R * K 25)) ((mnozina (by norm_num [K])).2 rfl)
/-- Primer 1, 3. korak: masa dušika iz natančne in iz zaokrožene množine.
trditev: UNI-ULFKKT-KEMIJA/plini#p1-masa
besedilo: »$m = 0{,}403\,\mathrm{mol} \cdot 28{,}02\,\mathrm{g/mol} \approx 11{,}3\,\mathrm{g}$.« -/
theorem p1_masa (n : ℝ) (h : Plin (200 * kPa) (5.00 * L) n (K 25)) : |n * 28.02 - 11.3| ≤ 0.05 ∧ |(0.403 * 28.02 : ℝ) - 11.3| ≤ 0.05 := by
  rw [(mnozina (by norm_num [K])).1 h]; norm_num [kPa, L, K, R, abs_le]
example := p1_masa (200 * kPa * (5.00 * L) / (R * K 25)) ((mnozina (by norm_num [K])).2 rfl)

/-- Primer 2, obrazec: za plin z maso m in prostornino V, ρ = m/V.
trditev: UNI-ULFKKT-KEMIJA/plini#p2-obrazec
besedilo: »$M = \dfrac{\rho RT}{p}$« -/
theorem p2_obrazec (p V m M T ρ : ℝ) (hp : 0 < p) (hV : 0 < V) (hM : 0 < M) (hρ : ρ = m / V) (h : Plin p V (m / M) T) : M = ρ * R * T / p := by
  rw [eq_div_iff hp.ne', hρ]; linarith [gostota_e hV hM h]
example := p2_obrazec R 1 1 1 1 1 R_poz one_pos one_pos (by norm_num) (by unfold Plin; ring)
/-- Primer 2, 1. korak: 1 g/L je 0,001 kg na 0,001 m³.
trditev: UNI-ULFKKT-KEMIJA/plini#p2-pretvorbe
besedilo: »$\rho = 1{,}25\,\mathrm{g/L} = 1{,}25\,\mathrm{kg/m^3}$, $T = 273{,}15\,\mathrm{K}$, $p = 101\,325\,\mathrm{Pa}$.« -/
theorem p2_pretvorbe : 1.25 * (1 / 1000) / L = 1.25 ∧ K 0 = 273.15 ∧ 101.325 * kPa = 101325 := by norm_num [L, K, kPa]
/-- Primer 2, 2. korak: molska masa (kg/mol) plina z gostoto 1,25 kg/m³; v g/mol tisočkrat več.
trditev: UNI-ULFKKT-KEMIJA/plini#p2-molska-masa
besedilo: »$M = \dfrac{1{,}25\,\mathrm{kg/m^3} \cdot 8{,}314\,\mathrm{J/(mol\,K)} \cdot 273{,}15\,\mathrm{K}}{101\,325\,\mathrm{Pa}} \approx 0{,}0280\,\mathrm{kg/mol} = 28{,}0\,\mathrm{g/mol}$.« -/
theorem p2_molska_masa (V m M : ℝ) (hV : 0 < V) (hM : 0 < M) (hρ : 1.25 = m / V) (h : Plin 101325 V (m / M) (K 0)) :
    M = 1.25 * 8.314 * 273.15 / 101325 ∧ |M - 0.0280| ≤ 0.00005 ∧ |M * 1000 - 28.0| ≤ 0.05 := by
  rw [p2_obrazec _ _ _ _ _ _ (by norm_num) hV hM hρ h]; norm_num [K, R, abs_le]
example := p2_molska_masa 1 1.25 (1.25 * R * K 0 / 101325) one_pos (by norm_num [R, K]) (by norm_num) (by norm_num [Plin, R, K])
/-- Primer 2, 3. korak: masa enega mola je gostota krat molska prostornina.
trditev: UNI-ULFKKT-KEMIJA/plini#p2-preizkus
besedilo: »$1{,}25\,\mathrm{g/L} \cdot 22{,}4\,\mathrm{L/mol} = 28{,}0\,\mathrm{g/mol}$.« -/
theorem p2_preizkus : (∀ m V n : ℝ, 0 < V → 0 < n → m / V * (V / n) = m / n) ∧ (1.25 * 22.4 : ℝ) = 28.0 :=
  ⟨fun m V n h1 h2 => by field_simp, by norm_num⟩
example := p2_preizkus.1 1 1 1 one_pos one_pos

/-! ## Primer 3 -/

/-- Množina helija. -/
noncomputable def nHe : ℝ := 4.00 / 4.003
/-- Množina kisika. -/
noncomputable def nO : ℝ := 16.0 / 32.00
/-- Prostornina posode. -/
noncomputable def Vp : ℝ := 10.0 * L
/-- pomozno -/
theorem Vp_poz : 0 < Vp := by norm_num [Vp, L]

/-- Primer 3, obrazci: zmes dveh plinov z masama m₁, m₂ in molskima masama M₁, M₂ (vse pozitivno); parcialna tlaka in Daltonov zakon.
trditev: UNI-ULFKKT-KEMIJA/plini#p3-obrazci
besedilo: »$n_i = m_i/M_i$, $x_i = n_i/n$, $p = \dfrac{nRT}{V}$, $p_i = x_i\,p = \dfrac{n_iRT}{V}$ (Daltonov zakon $p = \sum p_i$)« -/
theorem p3_obrazci (n₁ n₂ m₁ m₂ M₁ M₂ p V T : ℝ) (hV : 0 < V) (h1 : 0 < n₁) (h2 : 0 < n₂) (e1 : m₁ = n₁ * M₁) (e2 : m₂ = n₂ * M₂)
    (hM1 : 0 < M₁) (hM2 : 0 < M₂) (h : Plin p V (n₁ + n₂) T) :
    n₁ = m₁ / M₁ ∧ n₂ = m₂ / M₂ ∧ p = (n₁ + n₂) * R * T / V ∧ parc n₁ V T = n₁ / (n₁ + n₂) * p ∧ parc n₂ V T = n₂ / (n₁ + n₂) * p ∧
    p = parc n₁ V T + parc n₂ V T := by
  have e := (tlak hV).1 h
  refine ⟨by rw [e1]; field_simp, by rw [e2]; field_simp, e, ?_, ?_, ?_⟩ <;> rw [e] <;> unfold parc <;> field_simp
example := p3_obrazci 1 1 1 1 1 1 (2 * R) 1 1 one_pos one_pos one_pos (by norm_num) (by norm_num) one_pos one_pos (by unfold Plin; ring)
/-- Primer 3, 1. korak: množini in skupna množina.
trditev: UNI-ULFKKT-KEMIJA/plini#p3-mnozini
besedilo: »Množini: $n(\mathrm{He}) = 4{,}00 / 4{,}003\,\mathrm{mol} \approx 0{,}999\,\mathrm{mol}$, $n(\mathrm{O_2}) = 16{,}0 / 32{,}00\,\mathrm{mol} = 0{,}500\,\mathrm{mol}$; skupaj $n \approx 1{,}499\,\mathrm{mol}$.« -/
theorem p3_mnozini : |nHe - 0.999| ≤ 0.0005 ∧ nO = 0.500 ∧ |nHe + nO - 1.499| ≤ 0.0005 := by norm_num [nHe, nO, abs_le]
/-- Primer 3, 2. korak: množinska deleža; masi 4,00 g in 16,0 g, množini v razmerju 2 : 1 na 0,002.
trditev: UNI-ULFKKT-KEMIJA/plini#p3-delezi
besedilo: »Množinska deleža: $x(\mathrm{He}) = 0{,}9993 / 1{,}4993 \approx 0{,}667$, $x(\mathrm{O_2}) \approx 0{,}333$. Čeprav je kisika po masi štirikrat več, je helija po množini dvakrat več.« -/
theorem p3_delezi : |nHe / (nHe + nO) - 0.667| ≤ 0.0005 ∧ |(0.9993 / 1.4993 : ℝ) - 0.667| ≤ 0.0005 ∧ |nO / (nHe + nO) - 0.333| ≤ 0.0005 ∧
    (16.0 : ℝ) = 4 * 4.00 ∧ |nHe / nO - 2| ≤ 0.002 := by norm_num [nHe, nO, abs_le]
/-- Primer 3, 3. korak: skupni tlak pri 27 °C v 10,0 L.
trditev: UNI-ULFKKT-KEMIJA/plini#p3-tlak
besedilo: »Skupni tlak: $T = 300{,}15\,\mathrm{K}$, $V = 1{,}00 \cdot 10^{-2}\,\mathrm{m^3}$, $p = \dfrac{1{,}499 \cdot 8{,}314 \cdot 300{,}15}{1{,}00 \cdot 10^{-2}}\,\mathrm{Pa} \approx 3{,}74 \cdot 10^5\,\mathrm{Pa} = 374\,\mathrm{kPa}$.« -/
theorem p3_tlak (p : ℝ) (h : Plin p Vp (nHe + nO) (K 27)) : K 27 = 300.15 ∧ Vp = 1.00 * 10 ^ (-2 : ℤ) ∧
    |p - 3.74 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 ∧ |p / kPa - 374| ≤ 0.5 ∧ |(1.499 * 8.314 * 300.15 / (1.00 * 10 ^ (-2 : ℤ)) : ℝ) - 3.74 * 10 ^ 5| ≤ 0.005 * 10 ^ 5 := by
  rw [(tlak Vp_poz).1 h]; norm_num [K, Vp, L, parc, nHe, nO, R, kPa, abs_le]
example := p3_tlak (parc (nHe + nO) Vp (K 27)) ((tlak Vp_poz).2 rfl)
/-- Primer 3, 4. korak: parcialna tlaka (kPa) kot delež krat skupni tlak p, natančno in z zaokroženimi vrednostmi.
trditev: UNI-ULFKKT-KEMIJA/plini#p3-parcialna
besedilo: »Parcialna tlaka (po Daltonu je vsak sorazmeren z množinskim deležem): $p(\mathrm{He}) = 0{,}667 \cdot 374\,\mathrm{kPa} \approx 249\,\mathrm{kPa}$, $p(\mathrm{O_2}) = 0{,}333 \cdot 374\,\mathrm{kPa} \approx 125\,\mathrm{kPa}$.« -/
theorem p3_parcialna (p : ℝ) (h : Plin p Vp (nHe + nO) (K 27)) : parc nHe Vp (K 27) = nHe / (nHe + nO) * p ∧ parc nO Vp (K 27) = nO / (nHe + nO) * p ∧
    |parc nHe Vp (K 27) / kPa - 249| ≤ 0.5 ∧ |parc nO Vp (K 27) / kPa - 125| ≤ 0.5 ∧ |(0.667 * 374 : ℝ) - 249| ≤ 0.5 ∧ |(0.333 * 374 : ℝ) - 125| ≤ 0.5 := by
  rw [(tlak Vp_poz).1 h]; norm_num [K, Vp, L, parc, nHe, nO, R, kPa, abs_le]
example := p3_parcialna (parc (nHe + nO) Vp (K 27)) ((tlak Vp_poz).2 rfl)
/-- Primer 3, 5. korak: parcialni tlak kisika neposredno; vsota parcialnih tlakov je skupni tlak.
trditev: UNI-ULFKKT-KEMIJA/plini#p3-preizkus
besedilo: »Preizkus: $p(\mathrm{O_2}) = \dfrac{0{,}500 \cdot 8{,}314 \cdot 300{,}15}{1{,}00 \cdot 10^{-2}}\,\mathrm{Pa} \approx 125\,\mathrm{kPa}$ in $249 + 125 = 374\,\mathrm{kPa}$.« -/
theorem p3_preizkus : |(0.500 * 8.314 * 300.15 / (1.00 * 10 ^ (-2 : ℤ)) : ℝ) / kPa - 125| ≤ 0.5 ∧ parc nO Vp (K 27) = 0.500 * 8.314 * 300.15 / (1.00 * 10 ^ (-2 : ℤ)) ∧
    parc nHe Vp (K 27) + parc nO Vp (K 27) = parc (nHe + nO) Vp (K 27) ∧ (249 + 125 : ℝ) = 374 := by
  norm_num [K, Vp, L, parc, nHe, nO, R, kPa, abs_le]
/-- Primer 3, 6. korak: skupna množina pri 500 kPa.
trditev: UNI-ULFKKT-KEMIJA/plini#p3-obratno
besedilo: »Obratni račun: za $500\,\mathrm{kPa}$ potrebujemo skupno množino $n' = \dfrac{5{,}00 \cdot 10^5 \cdot 1{,}00 \cdot 10^{-2}}{8{,}314 \cdot 300{,}15}\,\mathrm{mol} \approx 2{,}00365\,\mathrm{mol}$.« -/
theorem p3_obratno (n : ℝ) (h : Plin (500 * kPa) Vp n (K 27)) : n = 5.00 * 10 ^ 5 * (1.00 * 10 ^ (-2 : ℤ)) / (8.314 * 300.15) ∧ |n - 2.00365| ≤ 0.000005 := by
  rw [(mnozina (by norm_num [K])).1 h]; norm_num [K, Vp, L, R, kPa, abs_le]
example := p3_obratno (500 * kPa * Vp / (R * K 27)) ((mnozina (by norm_num [K])).2 rfl)
/-- Primer 3, 7. korak: množina in masa dodanega dušika k (množini helija in kisika ostaneta).
trditev: UNI-ULFKKT-KEMIJA/plini#p3-dusik
besedilo: »Dodati moramo $n(\mathrm{N_2}) = 2{,}00365 - 1{,}49925 \approx 0{,}5044\,\mathrm{mol}$ (množini helija in kisika se ne spremenita), to je $m = 0{,}5044 \cdot 28{,}02\,\mathrm{g} \approx 14{,}1\,\mathrm{g}$.« -/
theorem p3_dusik (k : ℝ) (h : Plin (500 * kPa) Vp (nHe + nO + k) (K 27)) : |k - 0.5044| ≤ 0.00005 ∧ |(2.00365 - 1.49925 : ℝ) - 0.5044| ≤ 0.00005 ∧ |nHe + nO - 1.49925| ≤ 0.000005 ∧ |k * 28.02 - 14.1| ≤ 0.05 := by
  have : k = 500 * kPa * Vp / (R * K 27) - (nHe + nO) := by rw [← (mnozina (by norm_num [K])).1 h]; ring
  rw [this]; norm_num [K, Vp, L, R, kPa, nHe, nO, abs_le]
example := p3_dusik (500 * kPa * Vp / (R * K 27) - (nHe + nO)) ((mnozina (by norm_num [K])).2 (by ring))
/-- Primer 3, 8. korak: parcialni tlak kisika je v zmesi z dušikom isti (delež krat 500 kPa), delež pa pade z okoli 0,333 na okoli 0,250.
trditev: UNI-ULFKKT-KEMIJA/plini#p3-kisik-ostane
besedilo: »Parcialni tlak kisika ostane $125\,\mathrm{kPa}$, ker so $n(\mathrm{O_2})$, $V$ in $T$ enaki; delež kisika pa pade na $0{,}500/2{,}0036 \approx 0{,}250$, in res $0{,}250 \cdot 500\,\mathrm{kPa} = 125\,\mathrm{kPa}$.« -/
theorem p3_kisik_ostane (k : ℝ) (h : Plin (500 * kPa) Vp (nHe + nO + k) (K 27)) : nO / (nHe + nO + k) * (500 * kPa) = parc nO Vp (K 27) ∧
    |parc nO Vp (K 27) / kPa - 125| ≤ 0.5 ∧ |nO / (nHe + nO + k) - 0.250| ≤ 0.0005 ∧ |(0.500 / 2.0036 : ℝ) - 0.250| ≤ 0.0005 ∧ nO / (nHe + nO + k) < nO / (nHe + nO) ∧ (0.250 * 500 : ℝ) = 125 := by
  rw [(mnozina (by norm_num [K])).1 h]; norm_num [K, Vp, L, R, kPa, nHe, nO, parc, abs_le]
example := p3_kisik_ostane (500 * kPa * Vp / (R * K 27) - (nHe + nO)) ((mnozina (by norm_num [K])).2 (by ring))

/-! ## Primer 4 -/

/-- Primer 4, obrazec: stalna množina, p₂ in temperaturi pozitivni.
trditev: UNI-ULFKKT-KEMIJA/plini#p4-obrazec
besedilo: »$\dfrac{p_1V_1}{T_1} = \dfrac{p_2V_2}{T_2} \Rightarrow V_2 = V_1 \cdot \dfrac{p_1}{p_2} \cdot \dfrac{T_2}{T_1}$« -/
theorem p4_obrazec (p₁ V₁ T₁ p₂ V₂ T₂ : ℝ) (hp : 0 < p₂) (h1 : 0 < T₁) (h2 : 0 < T₂) :
    p₁ * V₁ / T₁ = p₂ * V₂ / T₂ ↔ V₂ = V₁ * (p₁ / p₂) * (T₂ / T₁) := by
  rw [show V₁ * (p₁ / p₂) * (T₂ / T₁) = p₁ * V₁ * T₂ / (T₁ * p₂) by field_simp, div_eq_div_iff h1.ne' h2.ne', eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith
example := p4_obrazec 1 1 1 1 1 1 one_pos one_pos one_pos
/-- Primer 4, 1. korak: temperaturi.
trditev: UNI-ULFKKT-KEMIJA/plini#p4-temperaturi
besedilo: »$T_1 = 293{,}15\,\mathrm{K}$, $T_2 = 298{,}15\,\mathrm{K}$.« -/
theorem p4_temperaturi : K 20 = 293.15 ∧ K 25 = 298.15 := by norm_num [K]
/-- pomozno -/
theorem p4_e {n V₂ : ℝ} (h1 : Plin (2.00 * 10 ^ 4 * kPa) (10.0 * L) n (K 20)) (h2 : Plin (101 * kPa) (V₂ * L) n (K 25)) :
    V₂ = 10.0 * (2.00 * 10 ^ 4 / 101) * (298.15 / 293.15) := by
  have := dve_stanji _ _ _ _ _ _ _ (by norm_num [K]) (by norm_num [K]) h1 h2
  norm_num [kPa, L, K] at this ⊢; linarith
/-- pomozno -/
theorem p4_prica : Plin (2.00 * 10 ^ 4 * kPa) (10.0 * L) (200000 / (R * K 20)) (K 20) ∧
    Plin (101 * kPa) (10.0 * (2.00 * 10 ^ 4 / 101) * (298.15 / 293.15) * L) (200000 / (R * K 20)) (K 25) := by
  norm_num [Plin, kPa, L, K, R]
/-- Primer 4, 2. korak: prostornina V₂ (v L) iste množine helija pri 101 kPa in 25 °C.
trditev: UNI-ULFKKT-KEMIJA/plini#p4-prostornina
besedilo: »Množina helija se ne spremeni, zato $V_2 = 10{,}0\,\mathrm{L} \cdot \dfrac{2{,}00 \cdot 10^4\,\mathrm{kPa}}{101\,\mathrm{kPa}} \cdot \dfrac{298{,}15\,\mathrm{K}}{293{,}15\,\mathrm{K}} \approx 2014\,\mathrm{L}$.« -/
theorem p4_prostornina (n V₂ : ℝ) (h1 : Plin (2.00 * 10 ^ 4 * kPa) (10.0 * L) n (K 20)) (h2 : Plin (101 * kPa) (V₂ * L) n (K 25)) :
    V₂ = 10.0 * (2.00 * 10 ^ 4 / 101) * (298.15 / 293.15) ∧ |V₂ - 2014| ≤ 0.5 := by
  rw [p4_e h1 h2]; norm_num [abs_le]
example := p4_prostornina _ _ p4_prica.1 p4_prica.2
/-- Primer 4, odgovor: 10 L ostane v jeklenki; največje število k polnih balonov po 5,00 L je 400, helij v enem stane 0,15 €.
trditev: UNI-ULFKKT-KEMIJA/plini#p4-baloni
besedilo: »Uporabnega helija je $2014\,\mathrm{L} - 10\,\mathrm{L} = 2004\,\mathrm{L}$, kar da $2004 / 5{,}00 \approx 400{,}8$, torej $400$ polnih balonov (zaokrožimo navzdol, ker zadnji ne bi bil poln). Helij v enem balonu stane $60\,€ / 400 = 0{,}15\,€$.« -/
theorem p4_baloni (n V₂ : ℝ) (h1 : Plin (2.00 * 10 ^ 4 * kPa) (10.0 * L) n (K 20)) (h2 : Plin (101 * kPa) (V₂ * L) n (K 25)) :
    |V₂ - 10 - 2004| ≤ 0.5 ∧ |(V₂ - 10) / 5.00 - 400.8| ≤ 0.05 ∧ IsGreatest {k : ℕ | k * 5.00 ≤ V₂ - 10} 400 ∧ (60 / 400 : ℝ) = 0.15 := by
  rw [p4_e h1 h2]
  refine ⟨by norm_num [abs_le], by norm_num [abs_le], ⟨by simp only [Set.mem_ofPred_eq]; norm_num, fun k hk => ?_⟩, by norm_num⟩
  simp only [Set.mem_ofPred_eq] at hk
  norm_num at hk
  have : (k : ℝ) < 401 := by linarith
  have : k < 401 := by exact_mod_cast this
  omega
example := p4_baloni _ _ p4_prica.1 p4_prica.2

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: s stopinjami Celzija namesto kelvinov je pri 0 °C imenovalec 0 (absolutna temperatura pa je pozitivna); enačba z isto množino pri 0 °C velja s kelvini, s t = 0 bi dala pV = 0.
trditev: UNI-ULFKKT-KEMIJA/plini#napaka-celzij
besedilo: »**Temperatura v stopinjah Celzija.** V $pV = nRT$ in $p_1V_1/T_1 = p_2V_2/T_2$ vedno vstavimo kelvine. Pri $0\,^\circ\mathrm{C}$ bi sicer delili z nič.« -/
theorem napaka_celzij (p V n : ℝ) (h : Plin p V n (K 0)) (hp : 0 < p) (hV : 0 < V) : 0 < K 0 ∧ p * V / K 0 = n * R ∧ ¬ Plin p V n 0 := by
  have hK : 0 < K 0 := by norm_num [K]
  refine ⟨hK, (konstanta n p V _ hK).1 h, fun q => ?_⟩
  unfold Plin at q; rw [mul_zero] at q
  have := mul_pos hp hV; linarith
example := napaka_celzij (R * K 0) 1 1 (by unfold Plin; ring) (mul_pos R_poz (by norm_num [K])) one_pos
/-- Pogoste napake: tlak P v kPa in prostornina (W v L, V v m³) pri pravi množini n; kPa z L da pravo vrednost, kPa z m³ (V = W·10⁻³) tisočkrat premajhno.
trditev: UNI-ULFKKT-KEMIJA/plini#napaka-enote
besedilo: »Če vstaviš $\mathrm{kPa}$ in $\mathrm{L}$, je rezultat pravilen (faktorja $10^3$ in $10^{-3}$ se izničita), če pa $\mathrm{kPa}$ in $\mathrm{m^3}$, se zmotiš za faktor $1000$.« -/
theorem napaka_enote (P W n T : ℝ) (hT : 0 < T) (h : Plin (P * kPa) (W * L) n T) : P * W / (R * T) = n ∧ P * (W * L) / (R * T) = n / 1000 := by
  have := (mnozina hT).1 h
  rw [this]; unfold kPa L; constructor <;> ring
example := napaka_enote R 1 1 1 one_pos (by unfold Plin kPa L; ring)
/-- Pogoste napake: v Primeru 3 je masni delež kisika 80 %, delež njegovega parcialnega tlaka pa okoli tretjina.
trditev: UNI-ULFKKT-KEMIJA/plini#napaka-masni-delez
besedilo: »**Parcialni tlak iz masnega deleža.** $p_i = x_i\,p$ velja za **množinski** delež, ne za masnega. V Primeru 3 je kisika po masi $80\,\%$, njegov parcialni tlak pa je le tretjina skupnega.« -/
theorem napaka_masni_delez (p : ℝ) (h : Plin p Vp (nHe + nO) (K 27)) : (16.0 / (16.0 + 4.00) : ℝ) = 80 / 100 ∧ parc nO Vp (K 27) = nO / (nHe + nO) * p ∧
    |parc nO Vp (K 27) / p - 1 / 3| ≤ 0.0005 ∧ parc nO Vp (K 27) ≠ 80 / 100 * p := by
  rw [(tlak Vp_poz).1 h]; norm_num [K, Vp, L, parc, nHe, nO, R, abs_le]
example := napaka_masni_delez (parc (nHe + nO) Vp (K 27)) ((tlak Vp_poz).2 rfl)
/-- Pogoste napake: pri 101,325 kPa je molska prostornina enaka tisti pri 0 °C le pri 0 °C; pri 25 °C je drugačna.
trditev: UNI-ULFKKT-KEMIJA/plini#napaka-molska
besedilo: »Ta vrednost velja le pri $0\,^\circ\mathrm{C}$ in $101{,}325\,\mathrm{kPa}$.« -/
theorem napaka_molska (t : ℝ) : (R * K t / 101325 = R * K 0 / 101325 ↔ t = 0) ∧ |R * K 0 / 101325 / L - 22.4| ≤ 0.05 ∧ 0.05 < |R * K 25 / 101325 / L - 22.4| := by
  refine ⟨?_, molska_prostornina.2.1, by rw [abs_of_nonneg] <;> norm_num [R, K, L]⟩
  unfold K R; constructor <;> intro h <;> linarith
/-- Povzetek: zveza dveh stanj z isto množino in trije posebni primeri (T stalna, p stalen, V stalna).
trditev: UNI-ULFKKT-KEMIJA/plini#povzetek-stanji
besedilo: »Za stalno množino: $p_1V_1/T_1 = p_2V_2/T_2$ (Boyle, Gay-Lussac, Amontons kot posebni primeri).« -/
theorem povzetek_stanji (p₁ V₁ T₁ p₂ V₂ T₂ : ℝ) (h1 : 0 < T₁) (h2 : 0 < T₂) (hp : 0 < p₁) (hV : 0 < V₁) (h : p₁ * V₁ / T₁ = p₂ * V₂ / T₂) :
    (T₁ = T₂ → p₁ * V₁ = p₂ * V₂) ∧ (p₁ = p₂ → V₁ / T₁ = V₂ / T₂) ∧ (V₁ = V₂ → p₁ / T₁ = p₂ / T₂) := by
  rw [div_eq_div_iff h1.ne' h2.ne'] at h
  refine ⟨fun e => ?_, fun e => ?_, fun e => ?_⟩
  · rw [e] at h; exact mul_right_cancel₀ h2.ne' h
  · rw [div_eq_div_iff h1.ne' h2.ne']; rw [← e] at h; exact mul_left_cancel₀ hp.ne' (by linarith)
  · rw [div_eq_div_iff h1.ne' h2.ne']; rw [← e] at h; exact mul_left_cancel₀ hV.ne' (by linarith)
example := (povzetek_stanji 1 1 1 1 1 1 one_pos one_pos one_pos one_pos rfl).1 rfl
/-- Povzetek: molska prostornina in molska masa iz gostote ρ = m/V (vse pozitivno).
trditev: UNI-ULFKKT-KEMIJA/plini#povzetek-molska
besedilo: »$V_m \approx 22{,}4\,\mathrm{L/mol}$ pri $0\,^\circ\mathrm{C}$ in $101{,}325\,\mathrm{kPa}$; $M = \rho RT/p$.« -/
theorem povzetek_molska (p V m M T ρ : ℝ) (hp : 0 < p) (hV : 0 < V) (hM : 0 < M) (hρ : ρ = m / V) (h : Plin p V (m / M) T) :
    |R * K 0 / (101.325 * kPa) / L - 22.4| ≤ 0.05 ∧ M = ρ * R * T / p :=
  ⟨by norm_num [R, K, L, kPa, abs_le], p2_obrazec p V m M T ρ hp hV hM hρ h⟩
example := povzetek_molska R 1 1 1 1 1 R_poz one_pos one_pos (by norm_num) (by unfold Plin; ring)
/-- Povzetek: zmes snovi i ∈ s v prostornini V > 0.
trditev: UNI-ULFKKT-KEMIJA/plini#povzetek-dalton
besedilo: »Daltonov zakon: $p = \sum p_i$, $p_i = x_i\,p = n_iRT/V$.« -/
theorem povzetek_dalton {ι : Type} (s : Finset ι) (n : ι → ℝ) (p V T : ℝ) (hV : 0 < V) (hn : 0 < ∑ i ∈ s, n i) (h : Plin p V (∑ i ∈ s, n i) T) :
    p = ∑ i ∈ s, parc (n i) V T ∧ ∀ i, n i / (∑ j ∈ s, n j) * p = n i * R * T / V :=
  ⟨dalton s n _ p V T hV h fun _ _ => (tlak hV).2 rfl, fun i => ((delezi s n p V T hV hn h).1 i).symm⟩
example := povzetek_dalton (Finset.univ) (![1, 1] : Fin 2 → ℝ) (2 * R) 1 1 one_pos (by norm_num) (by norm_num [Plin])
/-- Povzetek: v posodi sta plin (n) in vodna para (w), izmerjeni tlak p je tlak zmesi.
trditev: UNI-ULFKKT-KEMIJA/plini#povzetek-para
besedilo: »Plin nad vodo: $p(\text{plin}) = p - p(\mathrm{H_2O})$.« -/
theorem povzetek_para (n w p V T : ℝ) (hV : 0 < V) (h : Plin p V (n + w) T) : parc n V T = p - parc w V T := by
  rw [(tlak hV).1 h]; unfold parc; ring
example := povzetek_para 1 1 (2 * R) 1 1 one_pos (by unfold Plin; ring)

/-- Za izpit: Boylov, Charlesov in Avogadrov zakon skupaj veljajo natanko tedaj, ko je pV = nR'T z eno konstanto R' (za pozitivne n, T, p); Amontonsov sledi (V = const).
trditev: UNI-ULFKKT-KEMIJA/plini#izpit-izpeljava
besedilo: »plinske zakone (Boyle, Charles, Amontons, Avogadro) s pogoji, kaj je stalno, in izpeljavo $pV = nRT$ iz njih;« -/
theorem izpit_izpeljava (V : ℝ → ℝ → ℝ → ℝ) : (Zakoni V ↔ ∃ R', ∀ n T p, 0 < n → 0 < T → 0 < p → p * V n T p = n * R' * T) ∧
    (Zakoni V → ∀ n T T' p p', 0 < n → 0 < T → 0 < T' → 0 < p → 0 < p' → V n T p ≠ 0 → V n T p = V n T' p' → p / T = p' / T') := by
  refine ⟨zakoni_iff V, fun h n T T' p p' hn hT hT' hp hp' h0 e => ?_⟩
  obtain ⟨c, hc⟩ := (zakoni_iff V).1 h
  have a := hc n T p hn hT hp
  have b := hc n T' p' hn hT' hp'
  rw [← e] at b
  rw [div_eq_div_iff hT.ne' hT'.ne']
  exact mul_right_cancel₀ h0 (by linear_combination T' * a - T * b)
example := (izpit_izpeljava fun n T p => n * R * T / p).2 zakoni_prica 1 1 2 1 2 one_pos one_pos two_pos one_pos two_pos (by have := R_poz; positivity) (by ring)
/-- Za izpit: iz definicije parcialnega tlaka in skupnega tlaka p > 0 je delež tlaka enak deležu množine.
trditev: UNI-ULFKKT-KEMIJA/plini#izpit-delez
besedilo: »dokaz zveze $p_i = x_i\,p$;« -/
theorem izpit_delez {ι : Type} (s : Finset ι) (n : ι → ℝ) (p V T : ℝ) (hV : 0 < V) (hp : 0 < p) (hn : 0 < ∑ i ∈ s, n i) (h : Plin p V (∑ i ∈ s, n i) T) (i : ι) :
    parc (n i) V T = n i / (∑ j ∈ s, n j) * p ∧ parc (n i) V T / p = n i / ∑ j ∈ s, n j := by
  have e := (delezi s n p V T hV hn h).1 i
  exact ⟨e, by rw [e]; field_simp⟩
example := izpit_delez (Finset.univ) (![1, 1] : Fin 2 → ℝ) (2 * R) 1 1 one_pos (mul_pos two_pos R_poz) (by norm_num) (by norm_num [Plin]) 0
/-- Za izpit: M je iz p, T in ρ enolično določena.
trditev: UNI-ULFKKT-KEMIJA/plini#izpit-molska-masa
besedilo: »izpeljavo $M = \rho RT/p$;« -/
theorem izpit_molska_masa (p V m T : ℝ) (hp : 0 < p) (hV : 0 < V) (hm : 0 < m) (hT : 0 < T) (M : ℝ) (hM : 0 < M) :
    Plin p V (m / M) T ↔ M = m / V * R * T / p := by
  refine ⟨fun h => p2_obrazec p V m M T _ hp hV hM rfl h, fun h => ?_⟩
  have := R_poz
  rw [h]; unfold Plin; field_simp
example := izpit_molska_masa 1 1 1 1 one_pos one_pos one_pos one_pos 1 one_pos
/-- Za izpit: kinetična teorija v modelu `Kocka` (M = mN_A).
trditev: UNI-ULFKKT-KEMIJA/plini#izpit-kineticna
besedilo: »izpeljavo kinetične teorije $pV = \tfrac13 Nm\langle v^2 \rangle$, $\tfrac12 m\langle v^2 \rangle = \tfrac32 k_BT$ in $v_\mathrm{rms} = \sqrt{3RT/M}$.« -/
theorem izpit_kineticna {N : ℕ} {m l p V T M : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) (hT : Plin p V (N / NA) T) (hM : M = m * NA) :
    p * V = 1 / 3 * N * m * povp (kv vx vy vz) ∧ 1 / 2 * m * povp (kv vx vy vz) = 3 / 2 * kB * T ∧ √(povp (kv vx vy vz)) = √(3 * R * T / M) :=
  ⟨tretjina h, by rw [← povp_wk]; exact (temp h hT).2.2, (ef h hT hM).2⟩
example := izpit_kineticna dve dve_T rfl

/-! ## Naloga 1 -/

/-- Naloga 1, 1. korak: skupna množina pred reakcijo in tlak v 2,00 L pri 25 °C.
trditev: UNI-ULFKKT-KEMIJA/plini#n1-pred
besedilo: »Pred reakcijo: $n = 0{,}0700\,\mathrm{mol}$, $T = 298{,}15\,\mathrm{K}$, $V = 2{,}00 \cdot 10^{-3}\,\mathrm{m^3}$, zato $p = \dfrac{0{,}0700 \cdot 8{,}314 \cdot 298{,}15}{2{,}00 \cdot 10^{-3}}\,\mathrm{Pa} \approx 8{,}68 \cdot 10^4\,\mathrm{Pa} = 86{,}8\,\mathrm{kPa}$.« -/
theorem n1_pred (p : ℝ) (h : Plin p (2.00 * L) (0.0500 + 0.0200) (K 25)) : (0.0500 + 0.0200 : ℝ) = 0.0700 ∧ K 25 = 298.15 ∧ 2.00 * L = 2.00 * 10 ^ (-3 : ℤ) ∧
    p = 0.0700 * 8.314 * 298.15 / (2.00 * 10 ^ (-3 : ℤ)) ∧ |p - 8.68 * 10 ^ 4| ≤ 0.005 * 10 ^ 4 ∧ |p / kPa - 86.8| ≤ 0.05 := by
  rw [(tlak (by norm_num [L])).1 h]; norm_num [parc, K, L, R, kPa, abs_le]
example := n1_pred (parc (0.0500 + 0.0200) (2.00 * L) (K 25)) ((tlak (by norm_num [L])).2 rfl)
/-- Naloga 1, 2. korak: pri obsegu ξ (2ξ mol H₂, ξ mol O₂) je za 0,0500 mol H₂ potreben ξ = 0,0250; največji obseg z nenegativnima množinama je 0,0200, pri njem kisika zmanjka.
trditev: UNI-ULFKKT-KEMIJA/plini#n1-omejujoci
besedilo: »Reakcija $\mathrm{2\,H_2 + O_2 \to 2\,H_2O}$: za $0{,}0500\,\mathrm{mol}$ $\mathrm{H_2}$ bi potrebovali $0{,}0250\,\mathrm{mol}$ $\mathrm{O_2}$, imamo le $0{,}0200\,\mathrm{mol}$, zato je kisik omejujoči reaktant.« -/
theorem n1_omejujoci : (∀ ξ : ℝ, 2 * ξ = 0.0500 ↔ ξ = 0.0250) ∧ (0.0200 : ℝ) < 0.0250 ∧
    IsGreatest {ξ : ℝ | 0 ≤ ξ ∧ 0 ≤ 0.0500 - 2 * ξ ∧ 0 ≤ 0.0200 - ξ} 0.0200 ∧ (0.0200 - 0.0200 : ℝ) = 0 := by
  refine ⟨fun ξ => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, ⟨by simp only [Set.mem_ofPred_eq]; norm_num, fun ξ h => ?_⟩, by norm_num⟩
  have := h.2.2; linarith
/-- Naloga 1, 3. korak: pri največjem obsegu X (kisik se porabi) porabljeni vodik, ostanek in nastala voda (2X).
trditev: UNI-ULFKKT-KEMIJA/plini#n1-ostanek
besedilo: »Porabi se $2 \cdot 0{,}0200 = 0{,}0400\,\mathrm{mol}$ $\mathrm{H_2}$; ostane $0{,}0100\,\mathrm{mol}$ $\mathrm{H_2}$, nastane $0{,}0400\,\mathrm{mol}$ vode.« -/
theorem n1_ostanek (X : ℝ) (h : IsGreatest {ξ : ℝ | 0 ≤ ξ ∧ 0 ≤ 0.0500 - 2 * ξ ∧ 0 ≤ 0.0200 - ξ} X) :
    2 * X = 2 * 0.0200 ∧ 2 * X = 0.0400 ∧ 0.0500 - 2 * X = 0.0100 := by
  rw [h.unique n1_omejujoci.2.2.1]; norm_num
example := n1_ostanek 0.0200 n1_omejujoci.2.2.1
/-- Naloga 1, 4. korak: največja množina pare v 2,00 L pri 25 °C, če tlak pare ne preseže nasičenega 3170 Pa; to je manj kot polovica 0,0400 mol, zato večina vode kondenzira. Da ima para ob tekoči vodi nasičeni tlak, je predpostavka.
trditev: UNI-ULFKKT-KEMIJA/plini#n1-para
besedilo: »Pri $25\,^\circ\mathrm{C}$ je v $2{,}00\,\mathrm{L}$ lahko največ $n = \dfrac{3170 \cdot 2{,}00 \cdot 10^{-3}}{8{,}314 \cdot 298{,}15}\,\mathrm{mol} \approx 2{,}56 \cdot 10^{-3}\,\mathrm{mol}$ pare. To je manj od $0{,}0400\,\mathrm{mol}$, zato večina vode kondenzira in para je nasičena: $p(\mathrm{H_2O}) = 3{,}17\,\mathrm{kPa}$« -/
theorem n1_para : IsGreatest {n | ∃ q ≤ 3170, Plin q (2.00 * L) n (K 25)} (3170 * (2.00 * L) / (R * K 25)) ∧
    |3170 * (2.00 * L) / (R * K 25) - 2.56 * 10 ^ (-3 : ℤ)| ≤ 0.005 * 10 ^ (-3 : ℤ) ∧ 3170 * (2.00 * L) / (R * K 25) < 0.0400 / 2 ∧ 3170 / kPa = 3.17 := by
  have hT : 0 < K 25 := by norm_num [K]
  refine ⟨⟨⟨3170, le_rfl, (mnozina hT).2 rfl⟩, ?_⟩, by norm_num [K, L, R, abs_le], by norm_num [K, L, R], by norm_num [kPa]⟩
  rintro n ⟨q, hq, h⟩
  rw [(mnozina hT).1 h]
  have := R_poz
  have : 0 < L := by norm_num [L]
  gcongr
/-- Naloga 1, 5. korak: parcialni tlak 0,0100 mol vodika.
trditev: UNI-ULFKKT-KEMIJA/plini#n1-vodik
besedilo: »Parcialni tlak preostalega vodika: $p(\mathrm{H_2}) = \dfrac{0{,}0100 \cdot 8{,}314 \cdot 298{,}15}{2{,}00 \cdot 10^{-3}}\,\mathrm{Pa} \approx 1{,}24 \cdot 10^4\,\mathrm{Pa} = 12{,}4\,\mathrm{kPa}$.« -/
theorem n1_vodik : parc 0.0100 (2.00 * L) (K 25) = 0.0100 * 8.314 * 298.15 / (2.00 * 10 ^ (-3 : ℤ)) ∧
    |parc 0.0100 (2.00 * L) (K 25) - 1.24 * 10 ^ 4| ≤ 0.005 * 10 ^ 4 ∧ |parc 0.0100 (2.00 * L) (K 25) / kPa - 12.4| ≤ 0.05 := by
  norm_num [parc, K, L, R, kPa, abs_le]
/-- Naloga 1, 6. korak: skupni tlak vodika in nasičene pare (w mol pare s tlakom 3,17 kPa).
trditev: UNI-ULFKKT-KEMIJA/plini#n1-koncni
besedilo: »Po Daltonu: $p = 12{,}4\,\mathrm{kPa} + 3{,}17\,\mathrm{kPa} \approx 15{,}6\,\mathrm{kPa}$.« -/
theorem n1_koncni (p w : ℝ) (hw : parc w (2.00 * L) (K 25) = 3.17 * kPa) (h : Plin p (2.00 * L) (0.0100 + w) (K 25)) :
    p = parc 0.0100 (2.00 * L) (K 25) + 3.17 * kPa ∧ |p / kPa - 15.6| ≤ 0.05 ∧ |(12.4 + 3.17 : ℝ) - 15.6| ≤ 0.05 := by
  have e : p = parc 0.0100 (2.00 * L) (K 25) + 3.17 * kPa := by linarith [povzetek_para _ _ _ _ _ (by norm_num [L]) h]
  refine ⟨e, ?_, by norm_num [abs_le]⟩
  rw [e]; norm_num [parc, K, L, R, kPa, abs_le]
example := n1_koncni (parc (0.0100 + 3170 * (2.00 * L) / (R * K 25)) (2.00 * L) (K 25)) (3170 * (2.00 * L) / (R * K 25)) (by norm_num [parc, K, L, R, kPa])
  ((tlak (by norm_num [L])).2 rfl)

/-! ## Naloga 2 -/

/-- Naloga 2, 2. korak: sprememba gibalne količine molekule je −2mv_x, steni preda 2mv_x.
trditev: UNI-ULFKKT-KEMIJA/plini#n2-odboj
besedilo: »Molekula s komponento hitrosti $v_x$ se od stene odbije z $-v_x$, zato se ji gibalna količina spremeni za $2mv_x$.« -/
theorem n2_odboj (m v : ℝ) : m * v - m * (-v) = 2 * m * v ∧ |m * (-v) - m * v| = |2 * m * v| := by
  exact ⟨by ring, by rw [show m * (-v) - m * v = -(2 * m * v) by ring, abs_neg]⟩
/-- Naloga 2, 3. korak (v_x > 0, stranica l > 0): v času 2l/v_x molekula preleti 2l; povprečna sila.
trditev: UNI-ULFKKT-KEMIJA/plini#n2-sila
besedilo: »Do iste stene se vrne po času $2L/v_x$, zato je povprečna sila ene molekule na steno $\dfrac{2mv_x}{2L/v_x} = \dfrac{mv_x^2}{L}$.« -/
theorem n2_sila (m l v : ℝ) (hl : 0 < l) (hv : 0 < v) : v * (2 * l / v) = 2 * l ∧ sila m l v = 2 * m * v / (2 * l / v) ∧ 2 * m * v / (2 * l / v) = m * v ^ 2 / l := by
  refine ⟨by field_simp, ?_, by field_simp⟩
  rw [sila, abs_of_pos hv]; congr 1; ring
example := n2_sila 1 1 1 one_pos one_pos
/-- Naloga 2, 4. korak: sila vseh molekul in tlak.
trditev: UNI-ULFKKT-KEMIJA/plini#n2-tlak
besedilo: »Za vse molekule je sila $Nm\langle v_x^2 \rangle/L$, tlak pa sila na ploščino $L^2$: $p = Nm\langle v_x^2 \rangle/V$.« -/
theorem n2_tlak {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    ∑ i, sila m l (vx i) = N * m * povp (fun i => vx i ^ 2) / l ∧ p = (∑ i, sila m l (vx i)) / l ^ 2 ∧ p = N * m * povp (fun i => vx i ^ 2) / V :=
  ⟨skupna_sila h, h.tlak, tlak_x h⟩
example := n2_tlak dve
/-- Naloga 2, 5. korak: enakovredne smeri so predpostavka modela, tretjina povprečja celotnega kvadrata sledi iz v² = v_x² + v_y² + v_z².
trditev: UNI-ULFKKT-KEMIJA/plini#n2-smeri
besedilo: »Nobena smer ni izbrana, zato $\langle v_x^2 \rangle = \langle v_y^2 \rangle = \langle v_z^2 \rangle = \tfrac13\langle v^2 \rangle$ in $pV = \tfrac13 Nm\langle v^2 \rangle$.« -/
theorem n2_smeri {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    povp (fun i => vx i ^ 2) = 1 / 3 * povp (kv vx vy vz) ∧ povp (fun i => vy i ^ 2) = 1 / 3 * povp (kv vx vy vz) ∧ povp (fun i => vz i ^ 2) = 1 / 3 * povp (kv vx vy vz) ∧
    p * V = 1 / 3 * N * m * povp (kv vx vy vz) :=
  ⟨povp_kv h, h.smer_y.trans (povp_kv h), h.smer_z.trans (povp_kv h), tretjina h⟩
example := n2_smeri dve
/-- Naloga 2, 6. korak: plinska enačba za n = N/N_A in primerjava s kinetično.
trditev: UNI-ULFKKT-KEMIJA/plini#n2-energija
besedilo: »Splošna plinska enačba z $n = N/N_A$ in $k_B = R/N_A$ se glasi $pV = Nk_BT$. Primerjava da $\tfrac13 m\langle v^2 \rangle = k_BT$, torej $\tfrac12 m\langle v^2 \rangle = \tfrac32 k_BT$.« -/
theorem n2_energija {N : ℕ} {m l p V T : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) (hT : Plin p V (N / NA) T) :
    p * V = N * kB * T ∧ 1 / 3 * m * povp (kv vx vy vz) = kB * T ∧ 1 / 2 * m * povp (kv vx vy vz) = 3 / 2 * kB * T :=
  ⟨(temp h hT).1, (temp h hT).2.1, by linarith [(temp h hT).2.1]⟩
example := n2_energija dve dve_T
/-- Naloga 2, 7. korak: M = mN_A.
trditev: UNI-ULFKKT-KEMIJA/plini#n2-hitrost
besedilo: »Ker je $mN_A = M$ in $k_BN_A = R$, je $\langle v^2 \rangle = 3RT/M$ in $v_\mathrm{rms} = \sqrt{3RT/M}$.« -/
theorem n2_hitrost {N : ℕ} {m l p V T M : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) (hT : Plin p V (N / NA) T) (hM : M = m * NA) :
    kB * NA = R ∧ povp (kv vx vy vz) = 3 * R * T / M ∧ √(povp (kv vx vy vz)) = √(3 * R * T / M) := ⟨kB_NA, ef h hT hM⟩
example := n2_hitrost dve dve_T rfl
/-- Naloga 2, 8. korak: plina pri isti T imata enako povprečno kinetično energijo; hitrosti He in O₂ pri 300,15 K (M v kg/mol) in razmerje.
trditev: UNI-ULFKKT-KEMIJA/plini#n2-he-o2
besedilo: »Povprečna kinetična energija je odvisna le od $T$, zato je pri $300{,}15\,\mathrm{K}$ za He in $\mathrm{O_2}$ enaka. Hitrosti pa ne: $v_\mathrm{rms}(\mathrm{He}) = \sqrt{3 \cdot 8{,}314 \cdot 300{,}15/0{,}004003}\,\mathrm{m/s} \approx 1368\,\mathrm{m/s}$, $v_\mathrm{rms}(\mathrm{O_2}) = \sqrt{3 \cdot 8{,}314 \cdot 300{,}15/0{,}03200}\,\mathrm{m/s} \approx 484\,\mathrm{m/s}$; razmerje je $\sqrt{32{,}00/4{,}003} \approx 2{,}83$.« -/
theorem n2_he_o2 : (∀ {N N' : ℕ} {m l p V m' l' p' V' T : ℝ} {vx vy vz : Fin N → ℝ} {wx wy wz : Fin N' → ℝ}, Kocka m l vx vy vz p V → Plin p V (N / NA) T →
      Kocka m' l' wx wy wz p' V' → Plin p' V' (N' / NA) T → povp (fun i => 1 / 2 * m * kv vx vy vz i) = povp (fun i => 1 / 2 * m' * kv wx wy wz i)) ∧
    |√(3 * R * K 27 / 0.004003) - 1368| ≤ 0.5 ∧ |√(3 * R * K 27 / 0.03200) - 484| ≤ 0.5 ∧
    √(3 * R * K 27 / 0.004003) / √(3 * R * K 27 / 0.03200) = √(32.00 / 4.003) ∧ |√(32.00 / 4.003 : ℝ) - 2.83| ≤ 0.005 := by
  refine ⟨fun h a h' b => (temp h a).2.2.trans (temp h' b).2.2.symm, koren_meja _ _ (by norm_num) (by norm_num) (by norm_num [R, K]) (by norm_num [R, K]),
    koren_meja _ _ (by norm_num) (by norm_num) (by norm_num [R, K]) (by norm_num [R, K]), ?_, koren_meja _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  rw [← Real.sqrt_div (by norm_num [R, K])]; congr 1; norm_num [R, K]
example := n2_he_o2.1 dve dve_T tezja dve_T
/-- Naloga 2, odgovor: v_rms je za lažjo molekulo večja pri isti T > 0; za He in O₂ je razmerje √(32,00/4,003) okoli 2,83.
trditev: UNI-ULFKKT-KEMIJA/plini#n2-odgovor
besedilo: »Odgovor: $pV = \tfrac13 Nm\langle v^2 \rangle$, $\tfrac12 m\langle v^2 \rangle = \tfrac32 k_BT$, $v_\mathrm{rms} = \sqrt{3RT/M}$; helij in kisik imata enako povprečno kinetično energijo, helijeve molekule pa so okoli $2{,}83$-krat hitrejše.« -/
theorem n2_odgovor {N N' : ℕ} {m l p V m' l' p' V' T : ℝ} {vx vy vz : Fin N → ℝ} {wx wy wz : Fin N' → ℝ} (h : Kocka m l vx vy vz p V) (hT : Plin p V (N / NA) T)
    (h' : Kocka m' l' wx wy wz p' V') (hT' : Plin p' V' (N' / NA) T) (h0 : 0 < T) :
    p * V = 1 / 3 * N * m * povp (kv vx vy vz) ∧ 1 / 2 * m * povp (kv vx vy vz) = 3 / 2 * kB * T ∧ √(povp (kv vx vy vz)) = √(3 * R * T / (m * NA)) ∧
    1 / 2 * m * povp (kv vx vy vz) = 1 / 2 * m' * povp (kv wx wy wz) ∧ √(povp (kv vx vy vz)) / √(povp (kv wx wy wz)) = √(m' / m) ∧
    |√(32.00 / 4.003 : ℝ) - 2.83| ≤ 0.005 := by
  have a := (temp h hT).2.1
  have b := (temp h' hT').2.1
  have := h.hm; have := h'.hm; have := R_poz; have := NA_poz
  refine ⟨tretjina h, by linarith, (ef h hT rfl).2, by linarith, ?_, n2_he_o2.2.2.2.2⟩
  rw [(ef h hT rfl).2, (ef h' hT' rfl).2, ← Real.sqrt_div (by positivity)]; congr 1; field_simp
example := n2_odgovor dve dve_T tezja dve_T (one_div_pos.2 kB_poz)

/-! ## Drugače -/

/-- V stroki: množina v 1 m³ pri 0 °C in 101,325 kPa (vrsta plina ne nastopa).
trditev: UNI-ULFKKT-KEMIJA/plini#normni-meter
besedilo: »$1\,\mathrm{Nm^3}$ idealnega plina je približno $44{,}6\,\mathrm{mol}$ ne glede na vrsto plina« -/
theorem normni_meter (n : ℝ) (h : Plin (101.325 * kPa) 1 n (K 0)) : |n - 44.6| ≤ 0.05 := by
  rw [(mnozina (by norm_num [K])).1 h]; norm_num [K, R, kPa, abs_le]
example := normni_meter (101.325 * kPa * 1 / (R * K 0)) ((mnozina (by norm_num [K])).2 rfl)
/-- V stroki: jeklenka s stalnima V in n, 200 bar pri 20 °C; tlak p (v bar) pri 50 °C.
trditev: UNI-ULFKKT-KEMIJA/plini#jeklenka
besedilo: »Pri stalni prostornini je $p \propto T$: jeklenka, napolnjena na $200\,\mathrm{bar}$ pri $20\,^\circ\mathrm{C}$, ima pri $50\,^\circ\mathrm{C}$ tlak okoli $200 \cdot 323/293 \approx 220\,\mathrm{bar}$.« -/
theorem jeklenka (n V p : ℝ) (hV : 0 < V) (h : Plin (200 * 10 ^ 5) V n (K 20)) (h' : Plin (p * 10 ^ 5) V n (K 50)) :
    (∀ T, Plin (n * R / V * T) V n T) ∧ |p - 220| ≤ 0.5 ∧ |(200 * 323 / 293 : ℝ) - 220| ≤ 0.5 := by
  have := amontons n V _ _ _ _ hV (by norm_num [K]) (by norm_num [K]) h h'
  have e : p = 200 * 323.15 / 293.15 := by norm_num [K] at this ⊢; linarith
  refine ⟨fun T => by unfold Plin; field_simp, by rw [e]; norm_num [abs_le], by norm_num [abs_le]⟩
example := jeklenka (200 * 10 ^ 5 / (R * K 20)) 1 (200 * 323.15 / 293.15) one_pos (by norm_num [Plin, R, K]) (by norm_num [Plin, R, K])
/-- V stroki: parcialni tlak kisika v zraku (delež 0,21) pri 500 kPa je 105 kPa; pod 140 kPa ostane pri vsakem skupnem tlaku do 666 kPa.
trditev: UNI-ULFKKT-KEMIJA/plini#potapljanje
besedilo: »na $40\,\mathrm{m}$ (okoli $500\,\mathrm{kPa}$) je to pri zraku $0{,}21 \cdot 500 = 105\,\mathrm{kPa}$« -/
theorem potapljanje : (0.21 * 500 : ℝ) = 105 ∧ (0.21 * 500 : ℝ) < 140 ∧ ∀ p : ℝ, p ≤ 666 → 0.21 * p < 140 :=
  ⟨by norm_num, by norm_num, fun p h => by linarith⟩
example := potapljanje.2.2 500 (by norm_num)

/-- S številkami 1: vodik (n) in para s tlakom 3,17 kPa imata skupaj 101,0 kPa.
trditev: UNI-ULFKKT-KEMIJA/plini#s1-suhi-vodik
besedilo: »**Tlak suhega vodika:** $p(\mathrm{H_2}) = 101{,}0\,\mathrm{kPa} - 3{,}17\,\mathrm{kPa} = 97{,}83\,\mathrm{kPa}$.« -/
theorem s1_suhi_vodik (n w V T : ℝ) (hV : 0 < V) (h : Plin (101.0 * kPa) V (n + w) T) (hw : parc w V T = 3.17 * kPa) :
    parc n V T = 101.0 * kPa - 3.17 * kPa ∧ parc n V T = 97.83 * kPa := by
  rw [povzetek_para n w _ V T hV h, hw]; norm_num [kPa]
example := s1_suhi_vodik (97830 / R) (3170 / R) 1 1 one_pos (by norm_num [Plin, kPa, R]) (by norm_num [parc, kPa, R])
/-- S številkami 2: pretvorbe.
trditev: UNI-ULFKKT-KEMIJA/plini#s2-enote
besedilo: »**Enote:** $p = 9{,}783 \cdot 10^4\,\mathrm{Pa}$, $V = 2{,}50 \cdot 10^{-4}\,\mathrm{m^3}$, $T = 298{,}15\,\mathrm{K}$.« -/
theorem s2_enote : 97.83 * kPa = 9.783 * 10 ^ 4 ∧ 250 * (L / 1000) = 2.50 * 10 ^ (-4 : ℤ) ∧ K 25 = 298.15 := by norm_num [kPa, L, K]
/-- S številkami 3: produkt pV.
trditev: UNI-ULFKKT-KEMIJA/plini#s3-produkt
besedilo: »**Produkt $pV$:** $9{,}783 \cdot 10^4 \cdot 2{,}50 \cdot 10^{-4} \approx 24{,}46\,\mathrm{J}$.« -/
theorem s3_produkt : |97.83 * kPa * (250 * (L / 1000)) - 24.46| ≤ 0.005 := by norm_num [kPa, L, abs_le]
/-- S številkami 4: produkt RT.
trditev: UNI-ULFKKT-KEMIJA/plini#s4-produkt
besedilo: »**Produkt $RT$:** $8{,}314 \cdot 298{,}15 \approx 2479\,\mathrm{J/mol}$.« -/
theorem s4_produkt : |R * K 25 - 2479| ≤ 0.5 := by norm_num [R, K, abs_le]
/-- S številkami 5: množina vodika.
trditev: UNI-ULFKKT-KEMIJA/plini#s5-mnozina
besedilo: »**Množina:** $n = 24{,}46 / 2479\,\mathrm{mol} \approx 9{,}87 \cdot 10^{-3}\,\mathrm{mol}$.« -/
theorem s5_mnozina (n : ℝ) (h : Plin (97.83 * kPa) (250 * (L / 1000)) n (K 25)) :
    |n - 9.87 * 10 ^ (-3 : ℤ)| ≤ 0.005 * 10 ^ (-3 : ℤ) ∧ |(24.46 / 2479 : ℝ) - 9.87 * 10 ^ (-3 : ℤ)| ≤ 0.005 * 10 ^ (-3 : ℤ) := by
  rw [(mnozina (by norm_num [K])).1 h]; norm_num [R, K, L, kPa, abs_le]
example := s5_mnozina (97.83 * kPa * (250 * (L / 1000)) / (R * K 25)) ((mnozina (by norm_num [K])).2 rfl)
/-- S številkami 6: masa vodika z M = 2,016 g/mol.
trditev: UNI-ULFKKT-KEMIJA/plini#s6-masa
besedilo: »**Masa:** $m = 9{,}87 \cdot 10^{-3}\,\mathrm{mol} \cdot 2{,}016\,\mathrm{g/mol} \approx 0{,}0199\,\mathrm{g}$.« -/
theorem s6_masa (n : ℝ) (h : Plin (97.83 * kPa) (250 * (L / 1000)) n (K 25)) : |n * 2.016 - 0.0199| ≤ 0.00005 ∧ |(9.87 * 10 ^ (-3 : ℤ) * 2.016 : ℝ) - 0.0199| ≤ 0.00005 := by
  rw [(mnozina (by norm_num [K])).1 h]; norm_num [R, K, L, kPa, abs_le]
example := s6_masa (97.83 * kPa * (250 * (L / 1000)) / (R * K 25)) ((mnozina (by norm_num [K])).2 rfl)
/-- S številkami 7: s tlakom 101,0 kPa namesto 97,83 kPa dobljena množina n' je za okoli 3 % prevelika.
trditev: UNI-ULFKKT-KEMIJA/plini#s7-brez-pare
besedilo: »**Primerjava:** če vodne pare ne bi upoštevali, bi dobili $1{,}019 \cdot 10^{-2}\,\mathrm{mol}$, kar je približno $3\,\%$ preveč.« -/
theorem s7_brez_pare (n n' : ℝ) (h : Plin (97.83 * kPa) (250 * (L / 1000)) n (K 25)) (h' : Plin (101.0 * kPa) (250 * (L / 1000)) n' (K 25)) :
    |n' - 1.019 * 10 ^ (-2 : ℤ)| ≤ 0.0005 * 10 ^ (-2 : ℤ) ∧ |(n' - n) / n * 100 - 3| ≤ 0.5 := by
  rw [(mnozina (by norm_num [K])).1 h, (mnozina (by norm_num [K])).1 h']; norm_num [R, K, L, kPa, abs_le]
example := s7_brez_pare (97.83 * kPa * (250 * (L / 1000)) / (R * K 25)) (101.0 * kPa * (250 * (L / 1000)) / (R * K 25))
  ((mnozina (by norm_num [K])).2 rfl) ((mnozina (by norm_num [K])).2 rfl)

/-- Bolj natančno: osnovna enačba kinetične teorije v modelu `Kocka`.
trditev: UNI-ULFKKT-KEMIJA/plini#kineticna-enacba
besedilo: »$$pV = \tfrac{1}{3}Nm\langle v^2 \rangle,$$« -/
theorem kineticna_enacba {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) : p * V = 1 / 3 * N * m * povp (kv vx vy vz) := tretjina h
example := kineticna_enacba dve
/-- Bolj natančno: nRT = Nk_BT za N = nN_A, povprečna energija in v_rms; za dušik pri 25 °C (M = 0,02802 kg/mol) 515 m/s.
trditev: UNI-ULFKKT-KEMIJA/plini#kineticna-dusik
besedilo: »Primerjava s $pV = nRT = Nk_BT$ da povprečno kinetično energijo molekule $\frac{1}{2}m\langle v^2 \rangle = \frac{3}{2}k_BT$: temperatura je merilo za kinetično energijo molekul. Korenska srednja hitrost je $v_{\mathrm{rms}} = \sqrt{3RT/M}$; za dušik pri $25\,^\circ\mathrm{C}$ je $\sqrt{3 \cdot 8{,}314 \cdot 298{,}15 / 0{,}02802}\,\mathrm{m/s} \approx 515\,\mathrm{m/s}$« -/
theorem kineticna_dusik {N : ℕ} {m l p V T M : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) (hT : Plin p V (N / NA) T) (hM : M = m * NA) :
    p * V = N / NA * R * T ∧ p * V = N * kB * T ∧ 1 / 2 * m * povp (kv vx vy vz) = 3 / 2 * kB * T ∧ √(povp (kv vx vy vz)) = √(3 * R * T / M) ∧
    |√(3 * 8.314 * 298.15 / 0.02802 : ℝ) - 515| ≤ 0.5 :=
  ⟨hT, (temp h hT).1, by linarith [(temp h hT).2.1], (ef h hT hM).2, koren_meja _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
example := kineticna_dusik dve dve_T rfl
/-- Tlak iz van der Waalsove enačbe za 1,00 mol CO₂ v 1,00 L pri 300 K (Pa). -/
noncomputable def pW : ℝ := 1.00 * R * 300 / (1.00 * L - 1.00 * (4.27 * 10 ^ (-5 : ℤ))) - 0.364 * 1.00 ^ 2 / (1.00 * L) ^ 2
/-- Bolj natančno: idealni tlak iste množine v MPa.
trditev: UNI-ULFKKT-KEMIJA/plini#vdw-idealni
besedilo: »Za $1{,}00\,\mathrm{mol}$ $\mathrm{CO_2}$ v $1{,}00\,\mathrm{L}$ pri $300\,\mathrm{K}$ da idealni plin $p = 2{,}49\,\mathrm{MPa}$« -/
theorem vdw_idealni (p : ℝ) (h : Plin p (1.00 * L) 1.00 300) : |p / 10 ^ 6 - 2.49| ≤ 0.005 := by
  rw [(tlak (by norm_num [L])).1 h]; norm_num [parc, R, L, abs_le]
example := vdw_idealni (parc 1.00 (1.00 * L) 300) ((tlak (by norm_num [L])).2 rfl)
/-- Bolj natančno: rešitev van der Waalsove enačbe za p (V > nb, V > 0) in oba člena za CO₂ v MPa; razlika členov brez zaokroževanja je 2,24.
trditev: UNI-ULFKKT-KEMIJA/plini#vdw-tlak
besedilo: »$$p = \frac{nRT}{V - nb} - \frac{an^2}{V^2} \approx 2{,}61\,\mathrm{MPa} - 0{,}36\,\mathrm{MPa} \approx 2{,}24\,\mathrm{MPa},$$« -/
theorem vdw_tlak (p V n T a b : ℝ) (_hV : 0 < V) (hb : n * b < V) :
    ((p + a * n ^ 2 / V ^ 2) * (V - n * b) = n * R * T ↔ p = n * R * T / (V - n * b) - a * n ^ 2 / V ^ 2) ∧
    |1.00 * R * 300 / (1.00 * L - 1.00 * (4.27 * 10 ^ (-5 : ℤ))) / 10 ^ 6 - 2.61| ≤ 0.005 ∧ |0.364 * 1.00 ^ 2 / (1.00 * L) ^ 2 / 10 ^ 6 - 0.36| ≤ 0.005 ∧
    |pW / 10 ^ 6 - 2.24| ≤ 0.005 := by
  have : 0 < V - n * b := by linarith
  refine ⟨?_, by norm_num [R, L, abs_le], by norm_num [L, abs_le], by norm_num [pW, R, L, abs_le]⟩
  rw [eq_sub_iff_add_eq, eq_div_iff this.ne']
example := vdw_tlak 1 1 1 1 1 0 one_pos (by norm_num)
/-- Bolj natančno: van der Waalsov tlak je za okoli 10 % manjši od idealnega.
trditev: UNI-ULFKKT-KEMIJA/plini#vdw-manj
besedilo: »kar je okoli $10\,\%$ manj.« -/
theorem vdw_manj (p : ℝ) (h : Plin p (1.00 * L) 1.00 300) : |(p - pW) / p * 100 - 10| ≤ 0.5 := by
  rw [(tlak (by norm_num [L])).1 h]; norm_num [pW, parc, R, L, abs_le]
example := vdw_manj (parc 1.00 (1.00 * L) 300) ((tlak (by norm_num [L])).2 rfl)
/-- Bolj natančno: kompresijski faktor pV_m/(RT) z V_m = V/n je 1 natanko tedaj, ko velja plinska enačba (n, T pozitivna).
trditev: UNI-ULFKKT-KEMIJA/plini#kompresijski-faktor
besedilo: »**Kompresijski faktor.** Odstop od idealnosti opišemo z $Z = pV_m/(RT)$. Za idealni plin je $Z = 1$« -/
theorem kompresijski_faktor (p V n T : ℝ) (hn : 0 < n) (hT : 0 < T) : p * (V / n) / (R * T) = 1 ↔ Plin p V n T := by
  have := R_poz
  rw [div_eq_one_iff_eq (by positivity), Plin, ← mul_div_assoc, div_eq_iff hn.ne']
  constructor <;> intro h <;> linarith
example := kompresijski_faktor 1 1 1 1 one_pos one_pos

/-! ## Preveri se -/

/-- Preveri se 1, napaka: odštevanje da 248,15 K; 25 °C je nad lediščem, zato je več kot 273,15 K.
trditev: UNI-ULFKKT-KEMIJA/plini#k1-odstevanje
besedilo: »Od $273{,}15$ si odštel $25$ namesto prištel; temperatura nad lediščem je več kot $273{,}15\,\mathrm{K}$.« -/
theorem k1_odstevanje : (273.15 - 25 : ℝ) = 248.15 ∧ 273.15 < K 25 ∧ ∀ t, 0 < t ↔ 273.15 < K t :=
  ⟨by norm_num, by norm_num [K], fun t => by unfold K; constructor <;> intro h <;> linarith⟩
/-- Preveri se 1: 25 °C.
trditev: UNI-ULFKKT-KEMIJA/plini#k1-izid
besedilo: »$T/\mathrm{K} = t/^\circ\mathrm{C} + 273{,}15 = 298{,}15$.« -/
theorem k1_izid : K 25 = 25 + 273.15 ∧ K 25 = 298.15 := by norm_num [K]
/-- Preveri se 2: stanji z istima n in T, p > 0.
trditev: UNI-ULFKKT-KEMIJA/plini#k2-izid
besedilo: »Po Boylovem zakonu je $pV$ stalen, zato se pri dvakrat večjem tlaku prostornina razpolovi.« -/
theorem k2_izid (n T p V V' : ℝ) (hp : 0 < p) (h : Plin p V n T) (h' : Plin (2 * p) V' n T) : 2 * p * V' = p * V ∧ V' = V / 2 :=
  ⟨(boyle n T p V _ V' hp h h').1.symm, (boyle n T p V _ V' hp h h').2 rfl⟩
example := k2_izid 1 1 R 1 (1 / 2) R_poz (by unfold Plin; ring) (by unfold Plin; ring)
/-- Preveri se 3, napaka: polovica tlaka bi ustrezala natanko enakima množinama; kisika je četrtina.
trditev: UNI-ULFKKT-KEMIJA/plini#k3-polovica
besedilo: »Polovico tlaka bi dobil kisik le, če bi bilo obeh plinov enako; kisik je le četrtina vseh molov.« -/
theorem k3_polovica (n k : ℝ) (hn : 0 < n) (hk : 0 < k) : (k / (n + k) * 200 = 100 ↔ k = n) ∧ (0.10 / (0.30 + 0.10) : ℝ) = 1 / 4 := by
  refine ⟨?_, by norm_num⟩
  rw [div_mul_eq_mul_div, div_eq_iff (by positivity)]; constructor <;> intro h <;> linarith
example := k3_polovica 1 1 one_pos one_pos
/-- Preveri se 3, napaka: 0,10/0,30 krat 200 kPa je okoli 66,7 kPa, pravi delež je 0,10/0,40.
trditev: UNI-ULFKKT-KEMIJA/plini#k3-dusik
besedilo: »Delil si z množino dušika ($0{,}10/0{,}30$) namesto s skupno množino $0{,}40\,\mathrm{mol}$.« -/
theorem k3_dusik : |(0.10 / 0.30 * 200 : ℝ) - 66.7| ≤ 0.05 ∧ (0.30 + 0.10 : ℝ) = 0.40 ∧ (0.10 / 0.30 : ℝ) ≠ 0.10 / 0.40 := by norm_num [abs_le]
/-- Preveri se 3: v V > 0 pri T je 0,30 mol N₂ in 0,10 mol O₂ s skupnim tlakom 200 (kPa).
trditev: UNI-ULFKKT-KEMIJA/plini#k3-izid
besedilo: »$x(\mathrm{O_2}) = 0{,}10/0{,}40 = 0{,}25$, $p(\mathrm{O_2}) = 0{,}25 \cdot 200\,\mathrm{kPa} = 50\,\mathrm{kPa}$. $66{,}7\,\mathrm{kPa}$ dobiš, če deliš z množino dušika namesto s skupno množino.« -/
theorem k3_izid (V T : ℝ) (hV : 0 < V) (h : Plin 200 V (0.30 + 0.10) T) : (0.10 / 0.40 : ℝ) = 0.25 ∧ parc 0.10 V T = 0.25 * 200 ∧ parc 0.10 V T = 50 ∧
    |(0.10 / 0.30 * 200 : ℝ) - 66.7| ≤ 0.05 := by
  have : parc 0.10 V T = 0.25 * 200 := by rw [(tlak hV).1 h]; unfold parc; ring
  rw [this]; norm_num [abs_le]
example := k3_izid 1 (200 / (0.4 * R)) one_pos (by norm_num [Plin, R])
/-- Preveri se 4, napaka: molska prostornina pri 25 °C je 24,5 L/mol in večja kot pri 0 °C (isti tlak), zato je plin pri 0 °C gostejši.
trditev: UNI-ULFKKT-KEMIJA/plini#k4-petindvajset
besedilo: »To je molska prostornina pri $25\,^\circ\mathrm{C}$; pri $0\,^\circ\mathrm{C}$ je plin gostejši in zavzame manj prostora.« -/
theorem k4_petindvajset : |R * K 25 / 101325 / L - 24.5| ≤ 0.05 ∧ R * K 0 / 101325 < R * K 25 / 101325 ∧
    ∀ M, 0 < M → 101325 * M / (R * K 25) < 101325 * M / (R * K 0) := by
  refine ⟨molska_prostornina.2.2.2, by norm_num [R, K], fun M h => ?_⟩
  have : R * K 0 < R * K 25 := by norm_num [R, K]
  have : 0 < R * K 0 := by norm_num [R, K]
  gcongr
example := k4_petindvajset.2.2 1 one_pos
/-- Preveri se 4: molska prostornina v m³/mol pri 0 °C in v L/mol pri 25 °C (101,325 kPa).
trditev: UNI-ULFKKT-KEMIJA/plini#k4-izid
besedilo: »$V_m = RT/p = 8{,}314 \cdot 273{,}15 / 101\,325\,\mathrm{m^3/mol} \approx 0{,}0224\,\mathrm{m^3/mol}$. $24{,}5\,\mathrm{L/mol}$ velja pri $25\,^\circ\mathrm{C}$.« -/
theorem k4_izid (V n : ℝ) (hn : 0 < n) (h : Plin 101325 V n (K 0)) : V / n = 8.314 * 273.15 / 101325 ∧ |V / n - 0.0224| ≤ 0.00005 ∧ |R * K 25 / 101325 / L - 24.5| ≤ 0.05 := by
  refine ⟨?_, ?_, molska_prostornina.2.2.2⟩ <;> rw [molska (by norm_num) hn h] <;> norm_num [R, K, abs_le]
example := k4_izid (R * K 0 / 101325) 1 one_pos (by norm_num [Plin, R, K])
/-- Preveri se 5: trije baloni z istimi p, V, T > 0 imajo enako množino n; mase nM so pri n > 0 različne.
trditev: UNI-ULFKKT-KEMIJA/plini#k5-enaka-mnozina
besedilo: »Enaka je množina (Avogadrov zakon), ne masa: masa je $m = nM$, molske mase pa so $4$, $28$ in $44\,\mathrm{g/mol}$.« -/
theorem k5_enaka_mnozina (p V T n₁ n₂ n₃ : ℝ) (hT : 0 < T) (hp : 0 < p) (hV : 0 < V) (h1 : Plin p V n₁ T) (h2 : Plin p V n₂ T) (h3 : Plin p V n₃ T) :
    n₁ = n₂ ∧ n₂ = n₃ ∧ n₁ * 4 ≠ n₂ * 28 ∧ n₂ * 28 ≠ n₃ * 44 := by
  have := R_poz
  rw [(mnozina hT).1 h1, (mnozina hT).1 h2, (mnozina hT).1 h3]
  have : 0 < p * V / (R * T) := by positivity
  exact ⟨rfl, rfl, by linarith, by linarith⟩
example := k5_enaka_mnozina R 1 1 1 1 1 one_pos R_poz one_pos (by unfold Plin; ring) (by unfold Plin; ring) (by unfold Plin; ring)
/-- Preveri se 5: masa n·M z isto množino n = pV/(RT) > 0 raste z molsko maso: helij, dušik, ogljikov dioksid.
trditev: UNI-ULFKKT-KEMIJA/plini#k5-izid
besedilo: »Pri enakih $p$, $V$ in $T$ je v vseh balonih enaka množina plina, $n = pV/(RT)$. Masa $m = nM$ zato raste z molsko maso: $\mathrm{He}$ ($4\,\mathrm{g/mol}$) < $\mathrm{N_2}$ ($28\,\mathrm{g/mol}$) < $\mathrm{CO_2}$ ($44\,\mathrm{g/mol}$).« -/
theorem k5_izid (p V T n₁ n₂ n₃ : ℝ) (hT : 0 < T) (hp : 0 < p) (hV : 0 < V) (h1 : Plin p V n₁ T) (h2 : Plin p V n₂ T) (h3 : Plin p V n₃ T) :
    n₁ = p * V / (R * T) ∧ n₂ = p * V / (R * T) ∧ n₃ = p * V / (R * T) ∧ n₁ * 4 < n₂ * 28 ∧ n₂ * 28 < n₃ * 44 := by
  have := R_poz
  rw [(mnozina hT).1 h1, (mnozina hT).1 h2, (mnozina hT).1 h3]
  have : 0 < p * V / (R * T) := by positivity
  exact ⟨rfl, rfl, rfl, by linarith, by linarith⟩
example := k5_izid R 1 1 1 1 1 one_pos R_poz one_pos (by unfold Plin; ring) (by unfold Plin; ring) (by unfold Plin; ring)

end Evklid.Lekcije.UNI_ULFKKT_KEMIJA.Plini
