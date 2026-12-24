/-
vir: content/lessons/UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija.md
sha256: 3a67982ea27397e2668495801f944455e91077ef66ad8a0160846b7921d448c0
Model: količine so realna števila v osnovnih enotah SI (Pa, m³, K, J, mol, kg); L, bar in kPa so faktorji. Konstanti iz
lekcije: `R` = 8,314, `NA` = 6,022·10²³; `kB` je količnik R/NA (v lekciji zapisana vrednost 1,381·10⁻²³ je zaokrožena, dokazana je
meja). `Plin p V n T` je plinska enačba pV = nRT, `K t` = t + 273,15. Mikroskopski model `Kocka`: N ≥ 1 molekul z maso m₀ v kocki s stranico l; molekula
ob prožnem odboju preda 2m₀|v_x| in se vrne po 2l/|v_x| (to je `sila`), tlak je vsota teh sil na ploščino, vse tri smeri so enakovredne
(enaka povprečja kvadratov komponent); `povp` je povprečje po molekulah. Iz tega in plinske enačbe je izpeljan pomen temperature.
Ekviparticijski izrek je predpostavka (`Ekvi`: povprečna energija vsakega načina gibanja je k_BT/2), notranja energija je vsota po molekulah in načinih.
Toplota je iz prvega zakona Q = ΔW_n + pΔV (`Izohora`, `Izobara`); C_V in C_p sta (1/n)·dQ/dT.
»≈« je dokazan z mejo na zapisana mesta.
Ni v Leanu: da resnični plini ubogajo te zakone in koliko od njih odstopajo; dokaz ekviparticijskega izreka in njegove kvantne meje
(vrstice o nihanju vezi); van der Waalsova enačba (samo zapisana); definiciji C_V in C_p kot vrstica; da so hitrosti molekul porazdeljene po Maxwellu
(dokazano je, da je obrazec produkt treh normalnih gostot in ploščine krogle ter kar iz njega sledi); Arrheniusova odvisnost;
obratna sorazmernost srednje proste poti s tlakom (predpostavka); postopno štetje trkov s steno v razdelku »Bolj natančno« (dokazan je izid); besedilne razlage, risba, zgodba, besedila nalog.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.IdealniPlinInKineticnaTeorija

open Real

/-! ## Količine in zakoni -/

/-- Splošna plinska konstanta. -/
noncomputable def R : ℝ := 8.314
/-- Avogadrova konstanta. -/
noncomputable def NA : ℝ := 6.022 * 10 ^ 23
/-- Boltzmannova konstanta. -/
noncomputable def kB : ℝ := R / NA
/-- Absolutna temperatura za t stopinj Celzija. -/
noncomputable def K (t : ℝ) : ℝ := t + 273.15
/-- Liter v kubičnih metrih. -/
noncomputable def L : ℝ := 1 / 1000
/-- Bar v paskalih. -/
noncomputable def bar : ℝ := 10 ^ 5
/-- Kilopaskal v paskalih. -/
noncomputable def kPa : ℝ := 1000
/-- Plinska enačba pV = nRT. -/
def Plin (p V n T : ℝ) : Prop := p * V = n * R * T
/-- Notranja energija idealnega plina z f prostostnimi stopnjami. -/
noncomputable def Wn (f n T : ℝ) : ℝ := f / 2 * n * R * T
/-- Molska toplotna kapaciteta pri stalni prostornini za f prostostnih stopenj (izpeljana v `cv_iz_energije`). -/
noncomputable def CV (f : ℝ) : ℝ := f / 2 * R
/-- Molska toplotna kapaciteta pri stalnem tlaku (izpeljana v `mayer`). -/
noncomputable def Cp (f : ℝ) : ℝ := CV f + R
/-- Efektivna hitrost pri temperaturi T za molsko maso M (izpeljana v `efektivna`). -/
noncomputable def vef (M T : ℝ) : ℝ := √(3 * R * T / M)

/-- Segrevanje pri stalni prostornini: plin ne opravi dela, Q = ΔW_n (prvi zakon). -/
structure Izohora (f n T₁ T₂ Q dW : ℝ) : Prop where
  energija : dW = Wn f n T₂ - Wn f n T₁
  prvi : Q = dW

/-- Segrevanje pri stalnem tlaku: plin opravi delo A' = p(V₂ − V₁), Q = ΔW_n + A' (prvi zakon). -/
structure Izobara (f n p T₁ T₂ V₁ V₂ Q dW A' : ℝ) : Prop where
  z : Plin p V₁ n T₁
  k : Plin p V₂ n T₂
  delo : A' = p * (V₂ - V₁)
  energija : dW = Wn f n T₂ - Wn f n T₁
  prvi : Q = dW + A'
/-- pomozno -/
theorem R_poz : 0 < R := by norm_num [R]
/-- pomozno -/
theorem NA_poz : 0 < NA := by norm_num [NA]
/-- pomozno -/
theorem kB_poz : 0 < kB := div_pos R_poz NA_poz
/-- pomozno -/
theorem kB_NA : kB * NA = R := div_mul_cancel₀ _ NA_poz.ne'
/-- pomozno -/
theorem izohora_e {f n T₁ T₂ Q dW : ℝ} (h : Izohora f n T₁ T₂ Q dW) :
    dW = n * CV f * (T₂ - T₁) ∧ Q = n * CV f * (T₂ - T₁) := by
  have e : dW = n * CV f * (T₂ - T₁) := by rw [h.energija]; unfold Wn CV; ring
  exact ⟨e, h.prvi.trans e⟩
/-- pomozno -/
theorem izobara_e {f n p T₁ T₂ V₁ V₂ Q dW A' : ℝ} (h : Izobara f n p T₁ T₂ V₁ V₂ Q dW A') :
    A' = n * R * (T₂ - T₁) ∧ dW = n * CV f * (T₂ - T₁) ∧ Q = n * Cp f * (T₂ - T₁) := by
  have a := h.z
  have b := h.k
  unfold Plin at a b
  have e : A' = n * R * (T₂ - T₁) := by rw [h.delo]; linear_combination b - a
  have e' : dW = n * CV f * (T₂ - T₁) := by rw [h.energija]; unfold Wn CV; ring
  exact ⟨e, e', by rw [h.prvi, e, e']; unfold Cp; ring⟩
/-- pomozno -/
theorem koren_meja {x : ℝ} (b d : ℝ) (hd : 0 < d) (hb : 0 ≤ b - d) (h1 : (b - d) ^ 2 < x) (h2 : x < (b + d) ^ 2) :
    |√x - b| < d := by
  have h3 := (Real.lt_sqrt hb).2 h1
  have h4 := (Real.sqrt_lt' (by linarith : 0 < b + d)).2 h2
  rw [abs_lt]; constructor <;> linarith

/-! ## Razlaga 3: plinska enačba -/
/-- Razlaga 3: N = nN_A molekul: nRT = Nk_BT, zato sta obliki plinske enačbe enakovredni.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#plinska-enacba
besedilo: »$$pV = nRT = Nk_BT,$$« -/
theorem plinska_enacba (p V n T N : ℝ) (hN : N = n * NA) :
    n * R * T = N * kB * T ∧ (Plin p V n T ↔ p * V = N * kB * T) := by
  have e : n * R * T = N * kB * T := by rw [hN, ← kB_NA]; ring
  exact ⟨e, by rw [Plin, e]⟩
example := plinska_enacba R 1 1 1 NA (by ring)
/-- Razlaga 3: vrednost k_B je zaokrožena na zapisana mesta; stalna množina n > 0 pri T₁, T₂ > 0.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#konstanti
besedilo: »kjer je $R = 8{,}314\,\mathrm{J/(mol\,K)}$ splošna plinska konstanta in $k_B = R/N_A = 1{,}381 \cdot 10^{-23}\,\mathrm{J/K}$ Boltzmannova konstanta. Za stalno množino plina, ki preide iz stanja 1 v stanje 2, velja $\dfrac{p_1V_1}{T_1} = \dfrac{p_2V_2}{T_2}$.« -/
theorem konstanti : R = 8.314 ∧ kB = R / NA ∧ |kB - 1.381 * 10 ^ (-23 : ℤ)| < 0.0005 * 10 ^ (-23 : ℤ) ∧
    ∀ n p₁ V₁ T₁ p₂ V₂ T₂ : ℝ, 0 < T₁ → 0 < T₂ → Plin p₁ V₁ n T₁ → Plin p₂ V₂ n T₂ → p₁ * V₁ / T₁ = p₂ * V₂ / T₂ := by
  refine ⟨rfl, rfl, ?_, fun n p₁ V₁ T₁ p₂ V₂ T₂ h1 h2 a b => ?_⟩
  · rw [abs_lt]; constructor <;> norm_num [kB, R, NA]
  · rw [a, b]; field_simp
example := konstanti.2.2.2 1 R 1 1 (2 * R) 1 2 one_pos two_pos (by unfold Plin; ring) (by unfold Plin; ring)
/-- pomozno -/
theorem izpeljava_prica (n p T : ℝ) (hp : 0 < p) (hT : 0 < T) (hn : 0 < n) :
    p * (n * R * T / p) = n * R * T ∧ n * R * T / p / T = n * R / p ∧ n / (n * R * T / p) = p / (R * T) := by
  have := R_poz
  refine ⟨?_, ?_, ?_⟩ <;> field_simp
/-- Razlaga 3, izpeljava: prostornina plina V(n, p, T) uboga Boylov, Gay-Lussacov in Avogadrov zakon (enake prostornine pri istih p in T
imajo enako množino, n/V je za vse vzorce ista). Potem je vmesna prostornina p₁V₁/p₂, končna V'T₂/T₁, pV/T je stalen in enak nR' z isto konstanto R'.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#izpeljava
besedilo: »Plin iz stanja $(p_1, V_1, T_1)$ najprej pri stalni temperaturi stisnemo do tlaka $p_2$; po Boylovem zakonu ($pV$ stalen) je $V' = p_1V_1/p_2$. Nato ga pri stalnem tlaku $p_2$ segrejemo na $T_2$; po Gay-Lussacovem zakonu ($V/T$ stalen) je $V_2 = V'T_2/T_1$. Iz obeh zvez sledi $p_2V_2/T_2 = p_1V_1/T_1$, torej je $pV/T$ za dano množino stalen. Po Avogadrovem zakonu (enake prostornine plinov pri enakih $p$ in $T$ vsebujejo enako število molekul) je ta stalnica sorazmerna z $n$, kar zapišemo kot $nR$.« -/
theorem izpeljava (V : ℝ → ℝ → ℝ → ℝ) (h0 : ∀ n p T, 0 < n → 0 < p → 0 < T → 0 < V n p T)
    (boyle : ∀ n p p' T, 0 < n → 0 < p → 0 < p' → 0 < T → p * V n p T = p' * V n p' T)
    (gayLussac : ∀ n p T T', 0 < n → 0 < p → 0 < T → 0 < T' → V n p T / T = V n p T' / T')
    (avogadro : ∀ n n' p T, 0 < n → 0 < n' → 0 < p → 0 < T → n / V n p T = n' / V n' p T) :
    (∀ n p₁ p₂ T₁ T₂, 0 < n → 0 < p₁ → 0 < p₂ → 0 < T₁ → 0 < T₂ →
      V n p₂ T₁ = p₁ * V n p₁ T₁ / p₂ ∧ V n p₂ T₂ = V n p₂ T₁ * T₂ / T₁ ∧
      p₂ * V n p₂ T₂ / T₂ = p₁ * V n p₁ T₁ / T₁) ∧
    ∃ R' > 0, ∀ n p T, 0 < n → 0 < p → 0 < T → p * V n p T / T = n * R' := by
  have A : ∀ n p₁ p₂ T₁ T₂, 0 < n → 0 < p₁ → 0 < p₂ → 0 < T₁ → 0 < T₂ →
      V n p₂ T₁ = p₁ * V n p₁ T₁ / p₂ ∧ V n p₂ T₂ = V n p₂ T₁ * T₂ / T₁ ∧
      p₂ * V n p₂ T₂ / T₂ = p₁ * V n p₁ T₁ / T₁ := by
    intro n p₁ p₂ T₁ T₂ hn h1 h2 t1 t2
    have b := boyle n p₁ p₂ T₁ hn h1 h2 t1
    have g := gayLussac n p₂ T₁ T₂ hn h2 t1 t2
    refine ⟨?_, ?_, ?_⟩
    · rw [b]; field_simp
    · rw [mul_div_right_comm, g]; field_simp
    · rw [b, mul_div_assoc, mul_div_assoc, g]
  refine ⟨A, 1 * V 1 1 1 / 1, by have := h0 1 1 1 one_pos one_pos one_pos; simpa, fun n p T hn hp hT => ?_⟩
  rw [(A n 1 p 1 T hn one_pos hp one_pos hT).2.2]
  have a := avogadro n 1 1 1 hn one_pos one_pos one_pos
  have v1 := h0 1 1 1 one_pos one_pos one_pos
  have v2 := h0 n 1 1 hn one_pos one_pos
  rw [div_eq_div_iff v2.ne' v1.ne'] at a
  linarith
example := izpeljava (fun n p T => n * R * T / p) (fun n p T a b c => by have := R_poz; positivity)
  (fun n p p' T a b c d => by rw [(izpeljava_prica n p T b d a).1, (izpeljava_prica n p' T c d a).1])
  (fun n p T T' a b c d => by rw [(izpeljava_prica n p T b c a).2.1, (izpeljava_prica n p T' b d a).2.1])
  (fun n n' p T a b c d => by rw [(izpeljava_prica n p T c d a).2.2, (izpeljava_prica n' p T c d b).2.2])

/-- Tabela: pri stalni T (in n) je novo stanje (p₂, V₂) plinsko natanko tedaj, ko ima isti produkt pV.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#izotermna
besedilo: »| **izotermna** | $T$ | $pV = \text{konst.}$ (Boyle-Mariotte) |« -/
theorem izotermna (p₁ V₁ p₂ V₂ n T : ℝ) (h : Plin p₁ V₁ n T) : Plin p₂ V₂ n T ↔ p₂ * V₂ = p₁ * V₁ := by
  rw [Plin, h]
example := izotermna R 1 (2 * R) (1 / 2) 1 1 (by unfold Plin; ring)

/-- Tabela: pri stalnem tlaku p > 0 je novo stanje (V₂, T₂) plinsko natanko tedaj, ko ima isti količnik V/T.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#izobarna
besedilo: »| **izobarna** | $p$ | $V/T = \text{konst.}$ (Gay-Lussac) |« -/
theorem izobarna (p V₁ T₁ V₂ T₂ n : ℝ) (hp : 0 < p) (h1 : 0 < T₁) (h2 : 0 < T₂) (h : Plin p V₁ n T₁) :
    Plin p V₂ n T₂ ↔ V₂ / T₂ = V₁ / T₁ := by
  unfold Plin at *
  have e : V₁ / T₁ = n * R / p := by rw [div_eq_div_iff h1.ne' hp.ne']; linarith
  rw [e, div_eq_div_iff h2.ne' hp.ne']; constructor <;> intro h <;> linarith
example := izobarna R 1 1 2 2 1 R_poz one_pos two_pos (by unfold Plin; ring)

/-- Tabela: pri stalni prostornini V > 0 je novo stanje (p₂, T₂) plinsko natanko tedaj, ko ima isti količnik p/T.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#izohorna
besedilo: »| **izohorna** | $V$ | $p/T = \text{konst.}$ |« -/
theorem izohorna (V p₁ T₁ p₂ T₂ n : ℝ) (hV : 0 < V) (h1 : 0 < T₁) (h2 : 0 < T₂) (h : Plin p₁ V n T₁) :
    Plin p₂ V n T₂ ↔ p₂ / T₂ = p₁ / T₁ := by
  unfold Plin at *
  have e : p₁ / T₁ = n * R / V := by rw [div_eq_div_iff h1.ne' hV.ne']; linarith
  rw [e, div_eq_div_iff h2.ne' hV.ne']
example := izohorna 1 R 1 (2 * R) 2 1 one_pos one_pos two_pos (by unfold Plin; ring)
/-- Razlaga 3: molska prostornina pri 0 °C in 101,325 kPa ter gostota ρ = m/V z m = nM.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#molska-prostornina
besedilo: »Pri $0\,^\circ\mathrm{C}$ in $101{,}325\,\mathrm{kPa}$ zavzame $1\,\mathrm{mol}$ idealnega plina $22{,}4\,\mathrm{L}$. Iz plinske enačbe sledi tudi gostota plina $\rho = pM/(RT)$.« -/
theorem molska_prostornina : (∀ V, Plin (101.325 * kPa) V 1 (K 0) → |V - 22.4 * L| < 0.05 * L) ∧
    ∀ p V n T M ρ : ℝ, 0 < V → 0 < T → Plin p V n T → ρ = n * M / V → ρ = p * M / (R * T) := by
  have := R_poz
  refine ⟨fun V h => ?_, fun p V n T M ρ hV hT h hr => ?_⟩
  · have e : V = R * 273.15 / 101325 := by unfold Plin K kPa at h; norm_num [R] at h ⊢; linarith
    rw [e, abs_lt]; constructor <;> norm_num [R, L]
  · unfold Plin at h
    rw [hr, div_eq_div_iff hV.ne' (by positivity)]; linear_combination -M * h
example := molska_prostornina.1 (R * 273.15 / 101325) (by unfold Plin K kPa; norm_num [R])
example := molska_prostornina.2 R 1 1 1 2 2 one_pos one_pos (by unfold Plin; ring) (by norm_num)

/-- Vrečka čipsa: pri istih n in T (nT > 0) manjši tlak pomeni večjo prostornino.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#vrecka-cipsa
besedilo: »pri stalnem $nT$ manjši $p$ pomeni večjo $V$.« -/
theorem vrecka (p p' V V' n T : ℝ) (hp : 0 < p') (hpp : p' < p) (hV : 0 < V) (h : Plin p V n T) (h' : Plin p' V' n T) :
    V < V' := by
  unfold Plin at h h'
  by_contra hh; push Not at hh
  nlinarith [mul_le_mul_of_nonneg_left hh hp.le, mul_lt_mul_of_pos_right hpp hV]
example := vrecka (2 * R) R 1 2 1 2 R_poz (by linarith [R_poz]) one_pos (by unfold Plin; ring) (by unfold Plin; ring)

/-! ## Razlaga 4 in 5: kinetična teorija -/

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
theorem povp_vsota {N : ℕ} (hN : 0 < N) (f : Fin N → ℝ) : ∑ i, f i = N * povp f := by
  have : (N : ℝ) ≠ 0 := by positivity
  unfold povp; field_simp
/-- pomozno -/
theorem povp_kv {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    povp (fun i => vx i ^ 2) = 1 / 3 * povp (kv vx vy vz) := by
  have e : povp (kv vx vy vz) = povp (fun i => vx i ^ 2) + povp (fun i => vy i ^ 2) + povp (fun i => vz i ^ 2) := by
    unfold povp kv; rw [Finset.sum_add_distrib, Finset.sum_add_distrib]; ring
  rw [e, h.smer_y, h.smer_z]; ring
/-- pomozno -/
theorem skupna_sila {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    ∑ i, sila m l (vx i) = N * m * povp (fun i => vx i ^ 2) / l := by
  have e := povp_vsota h.nN (fun i => vx i ^ 2)
  simp only [sila_e _ _ _ h.hl]
  rw [mul_assoc, mul_left_comm, ← e, Finset.mul_sum, Finset.sum_div]
/-- pomozno -/
theorem tlak_x {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    p = N * m * povp (fun i => vx i ^ 2) / V := by
  have := h.hl
  rw [h.tlak, skupna_sila h, h.prostornina]; field_simp
/-- pomozno -/
theorem povp_wk {N : ℕ} (m : ℝ) (vx vy vz : Fin N → ℝ) :
    povp (fun i => 1 / 2 * m * kv vx vy vz i) = 1 / 2 * m * povp (kv vx vy vz) := by
  unfold povp; rw [← Finset.mul_sum]; ring
/-- Dve molekuli z nasprotnima hitrostma v kocki s stranico 1.
pomozno -/
theorem dve : Kocka (N := 2) 1 1 ![1, -1] ![1, -1] ![1, -1] 2 1 := by
  refine ⟨by norm_num, one_pos, one_pos, by norm_num, ?_, rfl, rfl⟩
  simp only [sila_e _ _ _ one_pos, Fin.sum_univ_two]; norm_num
/-- Razlaga 4, izrek o tlaku.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#tlak
besedilo: »$$p = \frac{1}{3}\frac{N}{V}m_0\langle v^2\rangle = \frac{2}{3}\frac{N}{V}\langle W_k\rangle,$$« -/
theorem tlak_izrek {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    p = 1 / 3 * (N / V) * m * povp (kv vx vy vz) ∧
      p = 2 / 3 * (N / V) * povp (fun i => 1 / 2 * m * kv vx vy vz i) := by
  rw [povp_wk, tlak_x h, povp_kv h]; constructor <;> ring
example := tlak_izrek dve
/-- Razlaga 4: povprečje kinetičnih energij molekul (m₀ enak za vse) je m₀⟨v²⟩/2.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#povprecna-energija
besedilo: »$\langle W_k\rangle = \tfrac{1}{2}m_0\langle v^2\rangle$ pa povprečna kinetična energija translacijskega gibanja ene molekule.« -/
theorem povprecna_energija {N : ℕ} (m : ℝ) (vx vy vz : Fin N → ℝ) :
    povp (fun i => 1 / 2 * m * (vx i ^ 2 + vy i ^ 2 + vz i ^ 2)) = 1 / 2 * m * povp (fun i => vx i ^ 2 + vy i ^ 2 + vz i ^ 2) :=
  povp_wk m vx vy vz
/-- Razlaga 4, izpeljava v kocki: predana gibalna količina, čas do vrnitve, sila ene molekule, sila vseh, tlak in enakovrednost smeri.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#izpeljava-tlaka
besedilo: »Molekula s komponento hitrosti $v_x$ se od stene odbije z $-v_x$ in steni preda gibalno količino $2m_0v_x$. Do iste stene se vrne po času $2L/v_x$, zato je njena povprečna sila na steno $2m_0v_x/(2L/v_x) = m_0v_x^2/L$. Vseh $N$ molekul deluje s silo $Nm_0\langle v_x^2\rangle/L$ na ploščino $L^2$, torej $p = Nm_0\langle v_x^2\rangle/V$. Ker so vse smeri enakovredne, je $\langle v_x^2\rangle = \tfrac{1}{3}\langle v^2\rangle$.« -/
theorem izpeljava_tlaka {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) :
    (∀ v, 0 < v → m * v - m * (-v) = 2 * m * v ∧ v * (2 * l / v) = 2 * l ∧ sila m l v = 2 * m * v / (2 * l / v) ∧
      2 * m * v / (2 * l / v) = m * v ^ 2 / l) ∧
    ∑ i, sila m l (vx i) = N * m * povp (fun i => vx i ^ 2) / l ∧ p = (∑ i, sila m l (vx i)) / l ^ 2 ∧
    p = N * m * povp (fun i => vx i ^ 2) / V ∧ povp (fun i => vx i ^ 2) = 1 / 3 * povp (kv vx vy vz) := by
  have hl := h.hl
  refine ⟨fun v hv => ⟨by ring, by field_simp, ?_, by field_simp⟩, skupna_sila h, h.tlak, tlak_x h, povp_kv h⟩
  rw [sila, abs_of_pos hv]; congr 1; ring
example := izpeljava_tlaka dve
example := (izpeljava_tlaka dve).1 3 (by norm_num)
/-- pomozno -/
theorem temp {N : ℕ} {m l p V T : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) (hT : p * V = N * kB * T) :
    povp (fun i => 1 / 2 * m * kv vx vy vz i) = 3 / 2 * kB * T := by
  have hN : (0 : ℝ) < N := by exact_mod_cast h.nN
  have hV : 0 < V := by rw [h.prostornina]; have := h.hl; positivity
  have e := (tlak_izrek h).2
  rw [e] at hT
  have : 2 / 3 * (N : ℝ) * povp (fun i => 1 / 2 * m * kv vx vy vz i) = N * kB * T := by rw [← hT]; field_simp
  have := mul_left_cancel₀ hN.ne' (show (N : ℝ) * (2 / 3 * povp (fun i => 1 / 2 * m * kv vx vy vz i)) = N * (kB * T) by linarith)
  linarith
/-- pomozno -/
theorem dve_T : (2 : ℝ) * 1 = (2 : ℕ) * kB * (1 / kB) := by have := kB_poz; field_simp; norm_num
/-- Razlaga 5: tlak iz kinetične teorije skupaj s plinsko enačbo pV = Nk_BT.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#pomen-temperature
besedilo: »$$\langle W_k\rangle = \tfrac{3}{2}k_BT.$$« -/
theorem pomen_temperature {N : ℕ} {m l p V T : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V)
    (hT : p * V = N * kB * T) : povp (fun i => 1 / 2 * m * kv vx vy vz i) = 3 / 2 * kB * T := temp h hT
example := pomen_temperature dve dve_T
/-- pomozno -/
theorem ef {N : ℕ} {m l p V T M : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V)
    (hT : p * V = N * kB * T) (hM : M = m * NA) :
    √(povp (kv vx vy vz)) = √(3 * kB * T / m) ∧ √(3 * kB * T / m) = vef M T := by
  have := h.hm
  have := NA_poz
  have e := temp h hT
  rw [povp_wk] at e
  constructor
  · congr 1; rw [eq_div_iff h.hm.ne']; linarith
  · rw [vef, hM, ← kB_NA]; congr 1; field_simp
/-- Razlaga 5: molekule dveh plinov pri isti temperaturi imajo enako ⟨W_k⟩, tiste z manjšo maso pa večjo efektivno hitrost.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#lazje-hitrejse
besedilo: »Pri isti temperaturi imajo molekule vseh plinov enako povprečno kinetično energijo, lažje molekule pa se zato gibljejo hitreje.« -/
theorem lazje {N N' : ℕ} {m l p V m' l' p' V' T : ℝ} {vx vy vz : Fin N → ℝ} {wx wy wz : Fin N' → ℝ}
    (h : Kocka m l vx vy vz p V) (hT : p * V = N * kB * T) (h' : Kocka m' l' wx wy wz p' V') (hT' : p' * V' = N' * kB * T)
    (hT0 : 0 < T) : povp (fun i => 1 / 2 * m * kv vx vy vz i) = povp (fun i => 1 / 2 * m' * kv wx wy wz i) ∧
      (m < m' → √(povp (kv wx wy wz)) < √(povp (kv vx vy vz))) := by
  refine ⟨(temp h hT).trans (temp h' hT').symm, fun hm => ?_⟩
  have := kB_poz
  have := h.hm
  rw [(ef h hT rfl).1, (ef h' hT' rfl).1]
  exact Real.sqrt_lt_sqrt (by have := h'.hm; positivity) (by gcongr)
/-- Ena težja molekula v isti kocki.
pomozno -/
theorem tezja : Kocka (N := 2) 4 1 ![1 / 2, -(1 / 2)] ![1 / 2, -(1 / 2)] ![1 / 2, -(1 / 2)] 2 1 := by
  refine ⟨by norm_num, by norm_num, one_pos, by norm_num, ?_, rfl, rfl⟩
  simp only [sila_e _ _ _ one_pos, Fin.sum_univ_two]; norm_num
example := lazje dve dve_T tezja dve_T (one_div_pos.2 kB_poz)
example := (lazje dve dve_T tezja dve_T (one_div_pos.2 kB_poz)).2 (by norm_num)
/-- Razlaga 5: efektivna hitrost; M = m₀N_A.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#efektivna-hitrost
besedilo: »$$v_{\text{ef}} = \sqrt{\langle v^2\rangle} = \sqrt{\frac{3k_BT}{m_0}} = \sqrt{\frac{3RT}{M}}.$$« -/
theorem efektivna {N : ℕ} {m l p V T M : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V)
    (hT : p * V = N * kB * T) (hM : M = m * NA) :
    √(povp (kv vx vy vz)) = √(3 * kB * T / m) ∧ √(3 * kB * T / m) = √(3 * R * T / M) := ef h hT hM
example := efektivna dve dve_T rfl
/-- Razmerje efektivnih hitrosti pri isti temperaturi.
pomozno -/
theorem vef_razmerje (M M' T : ℝ) (hM : 0 < M) (hM' : 0 < M') (hT : 0 < T) : vef M T / vef M' T = √(M' / M) := by
  have := R_poz
  rw [vef, vef, ← Real.sqrt_div (by positivity)]; congr 1; field_simp

/-- Vodik in kisik: v_ef·√M je pri dani T za vse pline isti, razmerje hitrosti je 4.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#vodik-kisik
besedilo: »Pri isti temperaturi imajo enako $\langle W_k\rangle$, zato je $v_{\text{ef}} \propto 1/\sqrt{M}$. Vodik je hitrejši za faktor $\sqrt{32/2} = 4$.« -/
theorem vodik_kisik (T : ℝ) (hT : 0 < T) : (∀ M, 0 < M → vef M T = √(3 * R * T) * (1 / √M)) ∧
    vef 0.002 T / vef 0.032 T = √(32 / 2) ∧ √(32 / 2) = 4 := by
  have := R_poz
  refine ⟨fun M hM => ?_, ?_, ?_⟩
  · rw [vef, Real.sqrt_div (by positivity)]; ring
  · rw [vef_razmerje _ _ _ (by norm_num) (by norm_num) hT]; norm_num
  · rw [show (32 / 2 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
example := vodik_kisik 300 (by norm_num)
example := (vodik_kisik 300 (by norm_num)).1 0.002 (by norm_num)

/-! ## Razlaga 6 in 7: notranja energija in toplotni kapaciteti -/

/-- Ekviparticijski izrek (predpostavka): N molekul, vsaka ima energijo E i j v vsakem od načinov j ∈ ι; povprečna energija vsakega načina je k_BT/2. -/
def Ekvi {N : ℕ} {ι : Type} [Fintype ι] (E : Fin N → ι → ℝ) (T : ℝ) : Prop := ∀ j, povp (fun i => E i j) = 1 / 2 * kB * T
/-- Notranja energija: vsota energij vseh molekul po vseh načinih. -/
noncomputable def skupna {N : ℕ} {ι : Type} [Fintype ι] (E : Fin N → ι → ℝ) : ℝ := ∑ i, ∑ j, E i j
/-- Iz ekviparticije: W_n = N·(f/2)k_BT = (f/2)nRT, kjer je f število načinov.
pomozno -/
theorem ekvi_e {N : ℕ} (hN : 0 < N) {ι : Type} [Fintype ι] (E : Fin N → ι → ℝ) (T n : ℝ) (h : Ekvi E T) (hn : (N : ℝ) = n * NA) :
    skupna E = N * (Fintype.card ι / 2 * kB * T) ∧ skupna E = Wn (Fintype.card ι) n T := by
  have e : skupna E = N * (Fintype.card ι / 2 * kB * T) := by
    unfold skupna
    rw [Finset.sum_comm, Finset.sum_congr rfl fun j _ => (povp_vsota hN (fun i => E i j)).trans (by rw [h j])]
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]; ring
  exact ⟨e, by rw [e, hn, Wn, ← kB_NA]; ring⟩
/-- pomozno -/
theorem ekvi_prica (ι : Type) [Fintype ι] (T : ℝ) : Ekvi (N := 1) (fun _ (_ : ι) => 1 / 2 * kB * T) T := by
  intro j; simp [povp]
/-- pomozno -/
theorem en_atom : ((1 : ℕ) : ℝ) = 1 / NA * NA := by have := NA_poz; field_simp; norm_num
/-- Razlaga 6: enoatomni plin, trije translacijski načini (Fin 3).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#enoatomni
besedilo: »**enoatomni plin** (He, Ne, Ar): 3 translacijske prostostne stopnje, $W_n = \tfrac{3}{2}nRT$;« -/
theorem enoatomni {N : ℕ} (hN : 0 < N) (E : Fin N → Fin 3 → ℝ) (T n : ℝ) (h : Ekvi E T) (hn : (N : ℝ) = n * NA) :
    skupna E = 3 / 2 * n * R * T := by simpa [Wn] using (ekvi_e hN E T n h hn).2
example := enoatomni one_pos (fun _ _ => 1 / 2 * kB * 300) 300 (1 / NA) (ekvi_prica _ _) en_atom
/-- Razlaga 6: dvoatomni plin, trije translacijski in dva rotacijska načina (Fin 3 ⊕ Fin 2).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#dvoatomni
besedilo: »**dvoatomni plin** ($\mathrm{N_2}$, $\mathrm{O_2}$, zrak) pri sobni temperaturi: 3 translacijske in 2 rotacijski, $W_n = \tfrac{5}{2}nRT$;« -/
theorem dvoatomni {N : ℕ} (hN : 0 < N) (E : Fin N → Fin 3 ⊕ Fin 2 → ℝ) (T n : ℝ) (h : Ekvi E T) (hn : (N : ℝ) = n * NA) :
    skupna E = 5 / 2 * n * R * T := by
  have := (ekvi_e hN E T n h hn).2
  rw [this, Wn]; norm_num
example := dvoatomni one_pos (fun _ _ => 1 / 2 * kB * 300) 300 (1 / NA) (ekvi_prica _ _) en_atom
/-- Razlaga 6: nelinearna molekula, trije translacijski in trije rotacijski načini.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#vecatomni
besedilo: »**večatomne nelinearne molekule** ($\mathrm{H_2O}$, $\mathrm{CH_4}$): 3 translacijske in 3 rotacijske, $W_n \approx 3nRT$.« -/
theorem vecatomni {N : ℕ} (hN : 0 < N) (E : Fin N → Fin 3 ⊕ Fin 3 → ℝ) (T n : ℝ) (h : Ekvi E T) (hn : (N : ℝ) = n * NA) :
    skupna E = 3 * n * R * T := by
  have := (ekvi_e hN E T n h hn).2
  rw [this, Wn]; norm_num
example := vecatomni one_pos (fun _ _ => 1 / 2 * kB * 300) 300 (1 / NA) (ekvi_prica _ _) en_atom
/-- Razlaga 6: splošno za f načinov.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#splosna-energija
besedilo: »Splošno je $W_n = \tfrac{f}{2}nRT$, kjer je $f$ število prostostnih stopenj.« -/
theorem splosna_energija {N : ℕ} (hN : 0 < N) {ι : Type} [Fintype ι] (E : Fin N → ι → ℝ) (T n f : ℝ) (hf : f = Fintype.card ι)
    (h : Ekvi E T) (hn : (N : ℝ) = n * NA) : skupna E = f / 2 * n * R * T := by
  rw [(ekvi_e hN E T n h hn).2, hf, Wn]
example := splosna_energija one_pos (fun _ (_ : Fin 5) => 1 / 2 * kB * 300) 300 (1 / NA) 5 (by simp) (ekvi_prica _ _) en_atom

/-- Toplota, ki jo n molov z notranjo energijo U(T) prejme pri stalni prostornini od T₀ do T (brez dela). -/
def toplotaV (U : ℝ → ℝ) (T₀ T : ℝ) : ℝ := U T - U T₀
/-- Toplota pri stalnem tlaku p od T₀ do T: ΔU in delo p(V − V₀), kjer je V = nRT/p iz plinske enačbe. -/
noncomputable def toplotaP (U : ℝ → ℝ) (n p T₀ T : ℝ) : ℝ := U T - U T₀ + p * (n * R * T / p - n * R * T₀ / p)
/-- Mayerjeva zveza za vsako notranjo energijo U(T), odvisno le od temperature: (1/n)dQ/dT pri stalnem p je za R večji kot pri stalni V.
pomozno -/
theorem mayer_e (U : ℝ → ℝ) (n p T c : ℝ) (hn : n ≠ 0) (hp : p ≠ 0) (hU : HasDerivAt U (n * c) T) :
    1 / n * deriv (toplotaV U T) T = c ∧ 1 / n * deriv (toplotaP U n p T) T = c + R := by
  have a : HasDerivAt (toplotaV U T) (n * c) T := hU.sub_const _
  have b : HasDerivAt (toplotaP U n p T) (n * c + p * (n * R / p)) T := by
    unfold toplotaP
    refine (hU.sub_const _).add (HasDerivAt.const_mul p (HasDerivAt.sub_const _ (HasDerivAt.div_const ?_ p)))
    simpa using (hasDerivAt_id' T).const_mul (n * R)
  rw [a.deriv, b.deriv]; constructor <;> field_simp
/-- pomozno -/
theorem wn_odvod (f n T : ℝ) : HasDerivAt (Wn f n) (n * CV f) T := by
  have := (hasDerivAt_id' T).const_mul (f / 2 * n * R)
  refine this.congr_deriv ?_
  unfold CV; ring
/-- Razlaga 7: stalna prostornina: Q_V = nC_VΔT in C_V = (1/n)dQ/dT = (f/2)R.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#cv-iz-energije
besedilo: »pri **stalni prostornini** plin ne opravlja dela, vsa toplota gre v notranjo energijo: $Q_V = nC_V\Delta T$, in ker je $W_n = \tfrac{f}{2}nRT$, je $C_V = \tfrac{f}{2}R$;« -/
theorem cv_iz_energije (f n T : ℝ) (hn : n ≠ 0) : 1 / n * deriv (toplotaV (Wn f n) T) T = f / 2 * R ∧
    ∀ T₁ T₂ Q dW, Izohora f n T₁ T₂ Q dW → Q = dW ∧ Q = n * (f / 2 * R) * (T₂ - T₁) :=
  ⟨(mayer_e _ n 1 T (CV f) hn one_ne_zero (wn_odvod f n T)).1, fun _ _ _ _ h => ⟨h.prvi, (izohora_e h).2⟩⟩
example := cv_iz_energije 5 2 300 (by norm_num)
example := (cv_iz_energije 5 2 300 (by norm_num)).2 300 400 _ _ ⟨rfl, rfl⟩
/-- pomozno -/
theorem izobara_prica (f n p T₁ T₂ : ℝ) (hp : p ≠ 0) : Izobara f n p T₁ T₂ (n * R * T₁ / p) (n * R * T₂ / p)
    (Wn f n T₂ - Wn f n T₁ + p * (n * R * T₂ / p - n * R * T₁ / p)) (Wn f n T₂ - Wn f n T₁)
    (p * (n * R * T₂ / p - n * R * T₁ / p)) := by
  constructor <;> first | rfl | (unfold Plin; field_simp)
/-- Razlaga 7: stalni tlak: delo pΔV = nRΔT, Q_p = nC_pΔT, in ta je pri segrevanju (n > 0) večja od nC_VΔT.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#cp-stalni-tlak
besedilo: »pri **stalnem tlaku** se plin razteza in opravi delo $p\Delta V = nR\Delta T$, zato potrebuje več toplote: $Q_p = nC_p\Delta T$.« -/
theorem cp_stalni_tlak (f n p T₁ T₂ V₁ V₂ Q dW A' : ℝ) (hn : 0 < n) (hT : T₁ < T₂) (h : Izobara f n p T₁ T₂ V₁ V₂ Q dW A') :
    p * (V₂ - V₁) = n * R * (T₂ - T₁) ∧ n * CV f * (T₂ - T₁) < Q ∧ Q = n * Cp f * (T₂ - T₁) := by
  obtain ⟨a, -, c⟩ := izobara_e h
  have := mul_pos (mul_pos hn R_poz) (sub_pos.2 hT)
  refine ⟨by rw [← h.delo, a], ?_, c⟩
  rw [c]; unfold Cp; linarith
example := cp_stalni_tlak 5 2 1 300 400 _ _ _ _ _ two_pos (by norm_num) (izobara_prica 5 2 1 300 400 one_ne_zero)

/-- Mayerjeva enačba za vsak idealni plin, katerega notranja energija U je odvisna le od T; C_V in C_p sta (1/n)dQ/dT pri stalni V oziroma p.
besedilo-kratko: samostojen obrazec v lekciji
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#mayer
besedilo: »$$C_p = C_V + R.$$« -/
theorem mayer (U : ℝ → ℝ) (n p T : ℝ) (hn : n ≠ 0) (hp : p ≠ 0) (hU : DifferentiableAt ℝ U T) :
    1 / n * deriv (toplotaP U n p T) T = 1 / n * deriv (toplotaV U T) T + R := by
  have e := mayer_e U n p T (deriv U T / n) hn hp (by rw [mul_div_cancel₀ _ hn]; exact hU.hasDerivAt)
  rw [e.1, e.2]
example := mayer (fun T => T ^ 2) 1 1 300 one_ne_zero one_ne_zero (by fun_prop)

/-- Dokaz Mayerjeve enačbe: prvi zakon Q = ΔW + pΔV, ΔW = nC_VΔT, plinska enačba v obeh stanjih, Q = nC_pΔT (ΔT ≠ 0, n ≠ 0).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#mayer-dokaz
besedilo: »Po prvem zakonu termodinamike je $Q = \Delta W_n + p\Delta V$. Notranja energija idealnega plina je odvisna le od $T$, zato je $\Delta W_n = nC_V\Delta T$ pri vsaki spremembi. Pri stalnem tlaku je iz plinske enačbe $p\Delta V = nR\Delta T$, torej $nC_p\Delta T = nC_V\Delta T + nR\Delta T$ in $C_p - C_V = R$.« -/
theorem mayer_dokaz (n p V₁ V₂ T₁ T₂ Q dW cV cp : ℝ) (hn : n ≠ 0) (hT : T₂ - T₁ ≠ 0) (h1 : Q = dW + p * (V₂ - V₁))
    (h2 : dW = n * cV * (T₂ - T₁)) (s1 : Plin p V₁ n T₁) (s2 : Plin p V₂ n T₂) (h3 : Q = n * cp * (T₂ - T₁)) :
    p * (V₂ - V₁) = n * R * (T₂ - T₁) ∧ n * cp * (T₂ - T₁) = n * cV * (T₂ - T₁) + n * R * (T₂ - T₁) ∧ cp - cV = R := by
  unfold Plin at s1 s2
  have e : p * (V₂ - V₁) = n * R * (T₂ - T₁) := by linear_combination s2 - s1
  have e2 : n * cp * (T₂ - T₁) = n * cV * (T₂ - T₁) + n * R * (T₂ - T₁) := by rw [← h3, h1, h2, e]
  exact ⟨e, e2, mul_left_cancel₀ (mul_ne_zero hn hT) (by linear_combination e2)⟩
example := mayer_dokaz 1 1 R (2 * R) 1 2 (3 * R) (2 * R) (2 * R) (3 * R) one_ne_zero (by norm_num) (by ring) (by ring)
  (by unfold Plin; ring) (by unfold Plin; ring) (by ring)
/-- pomozno -/
theorem kappa (f : ℝ) (hf : f ≠ 0) : Cp f / CV f = (f + 2) / f := by
  have := R_poz; unfold Cp CV; field_simp
/-- Razlaga 7: adiabatni eksponent in specifična toplotna kapaciteta: ista toplota nCΔT = mcΔT pri m = nM natanko za c = C/M.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kappa
besedilo: »Razmerje $\kappa = C_p/C_V$ (adiabatni eksponent) je $5/3 \approx 1{,}67$ za enoatomne in $7/5 = 1{,}40$ za dvoatomne pline. Tu sta $C_V$ in $C_p$ molski toplotni kapaciteti v $\mathrm{J/(mol\,K)}$; specifični toplotni kapaciteti (na kilogram) dobimo z deljenjem z molsko maso: $c = C/M$.« -/
theorem kappa_vrednosti : Cp 3 / CV 3 = 5 / 3 ∧ |(5 / 3 : ℝ) - 1.67| < 0.005 ∧ Cp 5 / CV 5 = 7 / 5 ∧ (7 / 5 : ℝ) = 1.40 ∧
    ∀ n M C c dT : ℝ, 0 < n → 0 < M → dT ≠ 0 → (n * C * dT = n * M * c * dT ↔ c = C / M) := by
  refine ⟨by rw [kappa _ (by norm_num)]; norm_num, by norm_num [abs_lt], by rw [kappa _ (by norm_num)]; norm_num, by norm_num, ?_⟩
  intro n M C c dT hn hM hd
  rw [eq_div_iff hM.ne']
  constructor
  · intro h; exact mul_left_cancel₀ (mul_ne_zero hn.ne' hd) (by linear_combination -h)
  · intro h; rw [← h]; ring
example := kappa_vrednosti.2.2.2.2 1 0.028 20.785 742 100 one_pos (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/
/-- Primer 1, obrazci: množina, masa in prostornina pri p₀, T₀.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#jeklenka-obrazci
besedilo: »$pV = nRT \Rightarrow n = \dfrac{pV}{RT}$, $m = nM$, $V_0 = \dfrac{nRT_0}{p_0}$« -/
theorem jeklenka_obrazci (p V n T M m p₀ V₀ T₀ : ℝ) (hT : 0 < T) (hp : 0 < p₀) (hm : m = n * M) :
    (Plin p V n T ↔ n = p * V / (R * T)) ∧ (Plin p V n T → m = p * V / (R * T) * M) ∧ (Plin p₀ V₀ n T₀ ↔ V₀ = n * R * T₀ / p₀) := by
  have := R_poz
  have e : Plin p V n T ↔ n = p * V / (R * T) := by
    rw [Plin, eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
  refine ⟨e, fun h => by rw [hm, ← e.1 h], ?_⟩
  rw [Plin, eq_div_iff hp.ne']; constructor <;> intro h <;> linarith
example := jeklenka_obrazci R 1 1 1 2 2 R 1 1 one_pos R_poz (by norm_num)
example := (jeklenka_obrazci R 1 1 1 2 2 R 1 1 one_pos R_poz (by norm_num)).2.1 (by unfold Plin; ring)
/-- pomozno -/
theorem jek {n : ℝ} (h : Plin (150 * bar) (20 * L) n (K 20)) : n = 1.50 * 10 ^ 7 * 0.020 / (8.314 * 293.15) := by
  unfold Plin K bar L R at h; norm_num at h ⊢; linarith
/-- pomozno -/
theorem jek_p : Plin (150 * bar) (20 * L) (1.50 * 10 ^ 7 * 0.020 / (8.314 * 293.15)) (K 20) := by
  unfold Plin K bar L R; norm_num
/-- Primer 1: 20 L kisika pri 150 bar in 20 °C.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#jeklenka-mnozina
besedilo: »$n = \dfrac{1{,}50 \cdot 10^7\,\mathrm{Pa} \cdot 0{,}020\,\mathrm{m^3}}{8{,}314\,\mathrm{J/(mol\,K)} \cdot 293{,}15\,\mathrm{K}} = \dfrac{3{,}00 \cdot 10^5\,\mathrm{J}}{2437\,\mathrm{J/mol}} \approx 123\,\mathrm{mol}$.« -/
theorem jeklenka_mnozina (n : ℝ) (h : Plin (150 * bar) (20 * L) n (K 20)) :
    n = 1.50 * 10 ^ 7 * 0.020 / (8.314 * 293.15) ∧ (1.50 * 10 ^ 7 * 0.020 : ℝ) = 3.00 * 10 ^ 5 ∧
      |(8.314 * 293.15 : ℝ) - 2437| < 0.5 ∧ |n - 123| < 0.5 := by
  refine ⟨jek h, by norm_num, by norm_num [abs_lt], ?_⟩
  rw [jek h, abs_lt]; constructor <;> norm_num
example := jeklenka_mnozina _ jek_p
/-- Primer 1: masa kisika (M = 32 g/mol = 0,032 kg/mol): iz zaokrožene in iz natančne množine.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#jeklenka-masa
besedilo: »$m = 123{,}1\,\mathrm{mol} \cdot 32\,\mathrm{g/mol} \approx 3{,}94 \cdot 10^3\,\mathrm{g} = 3{,}94\,\mathrm{kg}$.« -/
theorem jeklenka_masa (n : ℝ) (h : Plin (150 * bar) (20 * L) n (K 20)) : |n - 123.1| < 0.05 ∧
    |(123.1 * 32 : ℝ) - 3.94 * 10 ^ 3| < 0.005 * 10 ^ 3 ∧ (3.94 * 10 ^ 3 / 1000 : ℝ) = 3.94 ∧ |n * 0.032 - 3.94| < 0.005 := by
  rw [jek h]
  refine ⟨?_, by norm_num [abs_lt], by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num
example := jeklenka_masa _ jek_p
/-- Primer 1: ista množina pri 0 °C in 101,325 kPa.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#jeklenka-prostornina
besedilo: »$V_0 = \dfrac{123{,}1 \cdot 8{,}314 \cdot 273{,}15}{101\,325}\,\mathrm{m^3} \approx 2{,}76\,\mathrm{m^3}$.« -/
theorem jeklenka_prostornina (n V₀ : ℝ) (h : Plin (150 * bar) (20 * L) n (K 20)) (h0 : Plin (101.325 * kPa) V₀ n (K 0)) :
    V₀ = n * 8.314 * 273.15 / 101325 ∧ |(123.1 * 8.314 * 273.15 / 101325 : ℝ) - 2.76| < 0.005 ∧ |V₀ - 2.76| < 0.005 := by
  have e : V₀ = n * 8.314 * 273.15 / 101325 := by unfold Plin K kPa R at h0; norm_num at h0 ⊢; linarith
  refine ⟨e, by norm_num [abs_lt], ?_⟩
  rw [e, jek h, abs_lt]; constructor <;> norm_num
example := jeklenka_prostornina _ (1.50 * 10 ^ 7 * 0.020 / (8.314 * 293.15) * 8.314 * 273.15 / 101325) jek_p
  (by unfold Plin K kPa R; norm_num)
/-- Primer 2, obrazca: za vsak plin v modelu `Kocka` pri temperaturi T.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#hitrosti-obrazca
besedilo: »$\langle W_k\rangle = \tfrac{3}{2}k_BT$, $v_{\text{ef}} = \sqrt{\dfrac{3RT}{M}}$« -/
theorem hitrosti_obrazca {N : ℕ} {m l p V T M : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V)
    (hT : p * V = N * kB * T) (hM : M = m * NA) : povp (fun i => 1 / 2 * m * kv vx vy vz i) = 3 / 2 * kB * T ∧
      √(povp (kv vx vy vz)) = √(3 * R * T / M) := ⟨temp h hT, (ef h hT hM).1.trans (ef h hT hM).2⟩
example := hitrosti_obrazca dve dve_T rfl
/-- Primer 2: ⟨W_k⟩ pri 300 K za vsak plin (z zaokroženo vrednostjo k_B iz lekcije in z R/N_A).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#energija-molekule
besedilo: »$\langle W_k\rangle = 1{,}5 \cdot 1{,}381 \cdot 10^{-23}\,\mathrm{J/K} \cdot 300\,\mathrm{K} \approx 6{,}21 \cdot 10^{-21}\,\mathrm{J}$. Velja za vse pline, ker je odvisna le od temperature.« -/
theorem energija_molekule : |1.5 * (1.381 * 10 ^ (-23 : ℤ)) * 300 - 6.21 * 10 ^ (-21 : ℤ)| < (0.005 * 10 ^ (-21 : ℤ) : ℝ) ∧
    ∀ {N : ℕ} {m l p V : ℝ} {vx vy vz : Fin N → ℝ}, Kocka m l vx vy vz p V → p * V = N * kB * 300 →
      |povp (fun i => 1 / 2 * m * kv vx vy vz i) - 6.21 * 10 ^ (-21 : ℤ)| < 0.005 * 10 ^ (-21 : ℤ) := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, fun h hT => ?_⟩
  rw [temp h hT, abs_lt]; constructor <;> norm_num [kB, R, NA]
/-- pomozno -/
theorem dve_300 : Kocka (N := 2) (300 * kB) 1 ![1, -1] ![1, -1] ![1, -1] (2 * (300 * kB)) 1 := by
  have := kB_poz
  refine ⟨by norm_num, by positivity, one_pos, by norm_num, ?_, rfl, rfl⟩
  simp only [sila_e _ _ _ one_pos, Fin.sum_univ_two]; norm_num; ring
example := energija_molekule.2 dve_300 (by push_cast; ring)
/-- Primer 2: dušik, M = 0,028 kg/mol.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#dusik-hitrost
besedilo: »Dušik: $v_{\text{ef}} = \sqrt{\dfrac{3 \cdot 8{,}314 \cdot 300}{0{,}028}}\,\mathrm{m/s} \approx 517\,\mathrm{m/s}$ (molska masa v $\mathrm{kg/mol}$!).« -/
theorem dusik_hitrost : vef 0.028 300 = √(3 * 8.314 * 300 / 0.028) ∧ |vef 0.028 300 - 517| < 0.5 :=
  ⟨rfl, koren_meja _ _ (by norm_num) (by norm_num) (by norm_num [R]) (by norm_num [R])⟩
/-- Primer 2: helij, M = 0,0040 kg/mol.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#helij-hitrost
besedilo: »Helij: $v_{\text{ef}} = \sqrt{\dfrac{3 \cdot 8{,}314 \cdot 300}{0{,}0040}}\,\mathrm{m/s} \approx 1{,}37 \cdot 10^3\,\mathrm{m/s}$.« -/
theorem helij_hitrost : vef 0.0040 300 = √(3 * 8.314 * 300 / 0.0040) ∧ |vef 0.0040 300 - 1.37 * 10 ^ 3| < 0.005 * 10 ^ 3 :=
  ⟨rfl, koren_meja _ _ (by norm_num) (by norm_num) (by norm_num [R]) (by norm_num [R])⟩
/-- pomozno -/
theorem koren7 : |√7 - 2.65| < 0.005 := koren_meja _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 2: razmerje hitrosti helija in dušika pri isti temperaturi.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#razmerje-hitrosti
besedilo: »Ker je $v_{\text{ef}} \propto 1/\sqrt{M}$, je razmerje hitrosti $\sqrt{28/4{,}0} = \sqrt{7} \approx 2{,}65$.« -/
theorem razmerje_hitrosti (T : ℝ) (hT : 0 < T) : (∀ M, 0 < M → vef M T = √(3 * R * T) * (1 / √M)) ∧
    vef 0.0040 T / vef 0.028 T = √(28 / 4.0) ∧ √(28 / 4.0) = √7 ∧ |√7 - 2.65| < 0.005 := by
  refine ⟨(vodik_kisik T hT).1, ?_, by norm_num, koren7⟩
  rw [vef_razmerje _ _ _ (by norm_num) (by norm_num) hT]; norm_num
example := razmerje_hitrosti 300 (by norm_num)
example := (razmerje_hitrosti 300 (by norm_num)).1 0.028 (by norm_num)
/-- Primer 3, obrazci za dvoatomni plin (f = 5).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#segrevanje-obrazci
besedilo: »$C_V = \tfrac{5}{2}R$, $C_p = C_V + R = \tfrac{7}{2}R$; $Q_V = nC_V\Delta T$, $Q_p = nC_p\Delta T$, $\Delta W_n = nC_V\Delta T$, $A' = p\Delta V = nR\Delta T$, $V = nRT/p$« -/
theorem segrevanje_obrazci (n p T₁ T₂ V₁ V₂ Q Q' dW dW' A' : ℝ) (hp : 0 < p) (hV : Izohora 5 n T₁ T₂ Q' dW')
    (h : Izobara 5 n p T₁ T₂ V₁ V₂ Q dW A') : CV 5 = 5 / 2 * R ∧ Cp 5 = CV 5 + R ∧ Cp 5 = 7 / 2 * R ∧
      Q' = n * CV 5 * (T₂ - T₁) ∧ Q = n * Cp 5 * (T₂ - T₁) ∧ dW = n * CV 5 * (T₂ - T₁) ∧
      A' = p * (V₂ - V₁) ∧ A' = n * R * (T₂ - T₁) ∧ V₁ = n * R * T₁ / p := by
  obtain ⟨a, b, c⟩ := izobara_e h
  refine ⟨rfl, rfl, by unfold Cp CV; ring, (izohora_e hV).2, c, b, h.delo, a, ?_⟩
  rw [eq_div_iff hp.ne', ← h.z]; ring
example := segrevanje_obrazci 2 1 300 400 _ _ _ _ _ _ _ one_pos ⟨rfl, rfl⟩ (izobara_prica 5 2 1 300 400 one_ne_zero)
/-- Primer 3: molski toplotni kapaciteti dušika.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#dusik-kapaciteti
besedilo: »$\Delta T = 100\,\mathrm{K}$, $C_V = 2{,}5 \cdot 8{,}314 \approx 20{,}8\,\mathrm{J/(mol\,K)}$, $C_p \approx 29{,}1\,\mathrm{J/(mol\,K)}$.« -/
theorem dusik_kapaciteti : (400 - 300 : ℝ) = 100 ∧ CV 5 = 2.5 * 8.314 ∧ |CV 5 - 20.8| < 0.05 ∧ |Cp 5 - 29.1| < 0.05 := by
  refine ⟨by norm_num, by norm_num [CV, R], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num [CV, Cp, R]
/-- pomozno -/
theorem dQV {Q dW : ℝ} (h : Izohora 5 2.0 300 400 Q dW) : Q = 4157 ∧ dW = 4157 := by
  obtain ⟨a, b⟩ := izohora_e h
  rw [a, b]; norm_num [CV, R]
/-- pomozno -/
theorem dQp {V₁ V₂ Q dW A' : ℝ} (h : Izobara 5 2.0 (1.00 * bar) 300 400 V₁ V₂ Q dW A') : Q = 5819.8 ∧ dW = 4157 ∧ A' = 1662.8 := by
  obtain ⟨a, b, c⟩ := izobara_e h
  rw [a, b, c]; norm_num [CV, Cp, R]
/-- pomozno -/
theorem bar1 : (1.00 * bar) ≠ 0 := by norm_num [bar]
/-- Primer 3: toplota pri stalni prostornini.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#dusik-qv
besedilo: »Pri stalni prostornini: $Q_V = 2{,}0 \cdot 20{,}785 \cdot 100\,\mathrm{J} \approx 4{,}16\,\mathrm{kJ}$.« -/
theorem dusik_qv (Q dW : ℝ) (h : Izohora 5 2.0 300 400 Q dW) :
    Q = 2.0 * 20.785 * 100 ∧ |Q - 4.16 * 1000| < 0.005 * 1000 := by
  rw [(dQV h).1]; norm_num [abs_lt]
example := dusik_qv _ _ ⟨rfl, rfl⟩
/-- Primer 3: toplota pri stalnem tlaku.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#dusik-qp
besedilo: »Pri stalnem tlaku: $Q_p = 2{,}0 \cdot 29{,}10 \cdot 100\,\mathrm{J} \approx 5{,}82\,\mathrm{kJ}$.« -/
theorem dusik_qp (V₁ V₂ Q dW A' : ℝ) (h : Izobara 5 2.0 (1.00 * bar) 300 400 V₁ V₂ Q dW A') :
    |Cp 5 - 29.10| < 0.005 ∧ |(2.0 * 29.10 * 100 : ℝ) - 5.82 * 1000| < 0.005 * 1000 ∧ |Q - 5.82 * 1000| < 0.005 * 1000 := by
  rw [(dQp h).1]; norm_num [abs_lt, Cp, CV, R]
example := dusik_qp _ _ _ _ _ (izobara_prica 5 2.0 (1.00 * bar) 300 400 bar1)
/-- Primer 3: sprememba notranje energije je pri obeh poteh ista.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#dusik-notranja
besedilo: »Notranja energija idealnega plina je odvisna le od temperature, zato je v obeh primerih $\Delta W_n = nC_V\Delta T \approx 4{,}16\,\mathrm{kJ}$.« -/
theorem dusik_notranja (V₁ V₂ Q Q' dW dW' A' : ℝ) (h : Izobara 5 2.0 (1.00 * bar) 300 400 V₁ V₂ Q dW A')
    (h' : Izohora 5 2.0 300 400 Q' dW') : dW = dW' ∧ dW = 2.0 * CV 5 * (400 - 300) ∧ |dW - 4.16 * 1000| < 0.005 * 1000 := by
  rw [(dQp h).2.1, (dQV h').2]; norm_num [abs_lt, CV, R]
example := dusik_notranja _ _ _ _ _ _ _ (izobara_prica 5 2.0 (1.00 * bar) 300 400 bar1) ⟨rfl, rfl⟩
/-- Primer 3: delo plina in preizkus Q_p − ΔW_n (natančno in z zaokroženima vrednostma).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#dusik-delo
besedilo: »Delo plina pri stalnem tlaku: $A' = nR\Delta T = 2{,}0 \cdot 8{,}314 \cdot 100\,\mathrm{J} \approx 1{,}66\,\mathrm{kJ}$. Preizkus: $Q_p - \Delta W_n = 5{,}82 - 4{,}16 = 1{,}66\,\mathrm{kJ}$. ✓« -/
theorem dusik_delo (V₁ V₂ Q dW A' : ℝ) (h : Izobara 5 2.0 (1.00 * bar) 300 400 V₁ V₂ Q dW A') :
    A' = 2.0 * 8.314 * 100 ∧ |A' - 1.66 * 1000| < 0.005 * 1000 ∧ Q - dW = A' ∧ (5.82 - 4.16 : ℝ) = 1.66 := by
  rw [(dQp h).1, (dQp h).2.1, (dQp h).2.2]; norm_num [abs_lt]
example := dusik_delo _ _ _ _ _ (izobara_prica 5 2.0 (1.00 * bar) 300 400 bar1)
/-- pomozno -/
theorem dobr {n p T' V₁ V' Q dW dW' A' : ℝ} (hn : 0 < n) (hV : Izohora 5 n 300 400 Q dW) (h : Izobara 5 n p 300 T' V₁ V' Q dW' A') :
    T' - 300 = 100 / 1.40 := by
  have a := (izohora_e hV).2
  rw [(izobara_e h).2.2] at a
  have : n * R * (7 / 2 * (T' - 300)) = n * R * (5 / 2 * (400 - 300)) := by unfold Cp CV at a; linarith
  have := mul_left_cancel₀ (mul_ne_zero hn.ne' R_poz.ne') this
  norm_num; linarith
/-- Primer 3, obratno vprašanje: pri stalnem tlaku dovedemo Q = Q_V (toploto izohornega segretja s 300 K na 400 K).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#dusik-obratno
besedilo: »Obratno vprašanje: pri stalnem tlaku dovedemo $Q_V$, zato $\Delta T' = \dfrac{Q_V}{nC_p} = \dfrac{nC_V\Delta T}{nC_p} = \dfrac{\Delta T}{\kappa} = \dfrac{100\,\mathrm{K}}{1{,}40} \approx 71{,}4\,\mathrm{K}$ in $T' \approx 371{,}4\,\mathrm{K}$. Segretje je manjše, ker gre del toplote v delo.« -/
theorem dusik_obratno (T' V₁ V' Q dW dW' A' : ℝ) (hV : Izohora 5 2.0 300 400 Q dW)
    (h : Izobara 5 2.0 (1.00 * bar) 300 T' V₁ V' Q dW' A') :
    T' - 300 = Q / (2.0 * Cp 5) ∧ Q / (2.0 * Cp 5) = 2.0 * CV 5 * 100 / (2.0 * Cp 5) ∧
      2.0 * CV 5 * 100 / (2.0 * Cp 5) = 100 / (Cp 5 / CV 5) ∧ Cp 5 / CV 5 = 1.40 ∧ |T' - 300 - 71.4| < 0.05 ∧
      |T' - 371.4| < 0.05 ∧ T' - 300 < 400 - 300 ∧ 0 < A' := by
  have e := dobr (by norm_num) hV h
  have c : Cp 5 / CV 5 = 1.40 := by rw [kappa _ (by norm_num)]; norm_num
  have q := (dQV hV).1
  refine ⟨by rw [e, q]; norm_num [Cp, CV, R], by rw [q]; norm_num [CV, R], by norm_num [Cp, CV, R], c, ?_, ?_, ?_, ?_⟩
  · rw [e, abs_lt]; constructor <;> norm_num
  · rw [abs_lt]; constructor <;> norm_num at e ⊢ <;> linarith
  · rw [e]; norm_num
  · rw [(izobara_e h).1, e]; norm_num [R]
/-- pomozno -/
theorem dobr_p : Izobara 5 2.0 (1.00 * bar) 300 (300 + 500 / 7) (2.0 * R * 300 / (1.00 * bar)) (2.0 * R * (300 + 500 / 7) / (1.00 * bar))
    (Wn 5 2.0 400 - Wn 5 2.0 300) (Wn 5 2.0 (300 + 500 / 7) - Wn 5 2.0 300) (2.0 * R * (500 / 7)) := by
  constructor <;> norm_num [Plin, Wn, R, bar]
example := dusik_obratno _ _ _ _ _ _ _ ⟨rfl, rfl⟩ dobr_p
/-- Primer 3: začetna in končna prostornina.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#dusik-prostornina
besedilo: »Začetna prostornina iz plinske enačbe: $V_1 = \dfrac{2{,}0 \cdot 8{,}314 \cdot 300}{1{,}00 \cdot 10^5}\,\mathrm{m^3} \approx 0{,}0499\,\mathrm{m^3} = 49{,}9\,\mathrm{L}$. Pri stalnem tlaku je $V \propto T$: $V' = V_1T'/T_1 = 49{,}9\,\mathrm{L} \cdot 371{,}4/300 \approx 61{,}8\,\mathrm{L}$.« -/
theorem dusik_prostornina (T' V₁ V' Q dW dW' A' : ℝ) (hV : Izohora 5 2.0 300 400 Q dW)
    (h : Izobara 5 2.0 (1.00 * bar) 300 T' V₁ V' Q dW' A') :
    V₁ = 2.0 * 8.314 * 300 / (1.00 * 10 ^ 5) ∧ |V₁ - 0.0499| < 0.00005 ∧ 0.0499 = 49.9 * L ∧ V' = V₁ * T' / 300 ∧
      |(49.9 * 371.4 / 300 : ℝ) - 61.8| < 0.05 ∧ |V' - 61.8 * L| < 0.05 * L := by
  have e := dobr (by norm_num) hV h
  have a : V₁ = 2.0 * 8.314 * 300 / (1.00 * 10 ^ 5) := by have := h.z; unfold Plin bar R at this; norm_num at this ⊢; linarith
  have b : V' = V₁ * T' / 300 := by
    have := h.k; unfold Plin bar R at this; rw [a]; norm_num at this ⊢; linarith
  have t : T' = 300 + 500 / 7 := by norm_num at e; linarith
  refine ⟨a, ?_, by norm_num [L], b, by norm_num [abs_lt], ?_⟩
  · rw [a, abs_lt]; constructor <;> norm_num
  · rw [b, a, t, abs_lt]; constructor <;> norm_num [L]
example := dusik_prostornina _ _ _ _ _ _ _ ⟨rfl, rfl⟩ dobr_p
/-- Primer 4, obrazec: pri stalnih V > 0 in n.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#pnevmatika-obrazec
besedilo: »$\dfrac{p_1}{T_1} = \dfrac{p_2}{T_2}$ (izohorna sprememba)« -/
theorem pnevmatika_obrazec (p₁ p₂ V n T₁ T₂ : ℝ) (hV : 0 < V) (h1 : 0 < T₁) (h2 : 0 < T₂) (a : Plin p₁ V n T₁) (b : Plin p₂ V n T₂) :
    p₁ / T₁ = p₂ / T₂ := ((izohorna V p₁ T₁ p₂ T₂ n hV h1 h2 a).1 b).symm
example := pnevmatika_obrazec R (2 * R) 1 1 1 2 one_pos one_pos two_pos (by unfold Plin; ring) (by unfold Plin; ring)
/-- Primer 4: 15 °C in 45 °C v kelvinih.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#pnevmatika-kelvini
besedilo: »$T_1 = 288{,}15\,\mathrm{K}$, $T_2 = 318{,}15\,\mathrm{K}$.« -/
theorem pnevmatika_kelvini : K 15 = 288.15 ∧ K 45 = 318.15 := by norm_num [K]
/-- Primer 4: p₂ iz p₁ in razmerja temperatur.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#pnevmatika-sorazmerje
besedilo: »Množina in prostornina sta stalni, zato je $p \propto T$: $p_2 = p_1 \cdot T_2/T_1$.« -/
theorem pnevmatika_sorazmerje (p₁ p₂ V n T₁ T₂ : ℝ) (hV : 0 < V) (h1 : 0 < T₁) (h2 : 0 < T₂) (a : Plin p₁ V n T₁)
    (b : Plin p₂ V n T₂) : p₂ = p₁ * T₂ / T₁ := by
  have := pnevmatika_obrazec p₁ p₂ V n T₁ T₂ hV h1 h2 a b
  rw [div_eq_div_iff h1.ne' h2.ne'] at this
  rw [eq_div_iff h1.ne']; linarith
example := pnevmatika_sorazmerje R (2 * R) 1 1 1 2 one_pos one_pos two_pos (by unfold Plin; ring) (by unfold Plin; ring)
/-- Primer 4: 3,20 bar pri 15 °C, tlak pri 45 °C, nadtlak nad 1,00 bar in relativni prirastki (10 % in 15 %, zaokroženo na odstotek).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#pnevmatika-izid
besedilo: »$p_2 = 3{,}20\,\mathrm{bar} \cdot 318{,}15/288{,}15 \approx 3{,}53\,\mathrm{bar}$, nadtlak je $3{,}53 - 1{,}00 \approx 2{,}53\,\mathrm{bar}$ (zjutraj $2{,}20\,\mathrm{bar}$). Absolutni tlak je zrasel za okoli $10\,\%$, nadtlak pa za okoli $15\,\%$, ker od obeh odštejemo isti zunanji tlak $1{,}00\,\mathrm{bar}$.« -/
theorem pnevmatika_izid (p₂ V n : ℝ) (hV : 0 < V) (a : Plin (3.20 * bar) V n (K 15)) (b : Plin (p₂ * bar) V n (K 45)) :
    p₂ = 3.20 * 318.15 / 288.15 ∧ |p₂ - 3.53| < 0.005 ∧ (3.53 - 1.00 : ℝ) = 2.53 ∧ |p₂ - 1.00 - 2.53| < 0.005 ∧
      (3.20 - 1.00 : ℝ) = 2.20 ∧ |(p₂ - 3.20) / 3.20 - 0.10| < 0.005 ∧ |(p₂ - 3.20) / 2.20 - 0.15| < 0.005 := by
  have e := pnevmatika_sorazmerje _ _ V n _ _ hV (by norm_num [K]) (by norm_num [K]) a b
  have e : p₂ = 3.20 * 318.15 / 288.15 := by norm_num [K, bar] at e ⊢; linarith
  rw [e]
  refine ⟨rfl, ?_, by norm_num, ?_, by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num
example := pnevmatika_izid (3.20 * 318.15 / 288.15) 1 (3.20 * bar / (R * 288.15)) one_pos
  (by have := R_poz; unfold Plin K; field_simp; norm_num) (by have := R_poz; unfold Plin K; field_simp; norm_num; ring)

/-! ## Pogoste napake -/
/-- Napaka 1: segrevanje zaprte posode s 27 °C na 127 °C; faktor tlaka je 400,15/300,15 ≈ 400/300, daleč od 127/27.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#napaka-celzij
besedilo: »Segrevanje zaprte posode s $27\,^\circ\mathrm{C}$ na $127\,^\circ\mathrm{C}$ poveča tlak za faktor $400/300$, ne $127/27$.« -/
theorem napaka_celzij (p₁ p₂ V n : ℝ) (hV : 0 < V) (hp : 0 < p₁) (a : Plin p₁ V n (K 27)) (b : Plin p₂ V n (K 127)) :
    p₂ / p₁ = 400.15 / 300.15 ∧ |p₂ / p₁ - 400 / 300| < 0.0005 ∧ 3 < 127 / 27 - p₂ / p₁ := by
  have e : p₂ / p₁ = 400.15 / 300.15 := by
    rw [pnevmatika_sorazmerje _ _ V n _ _ hV (by norm_num [K]) (by norm_num [K]) a b, mul_div_assoc, mul_div_cancel_left₀ _ hp.ne']
    norm_num [K]
  rw [e]; norm_num [abs_lt]
example := napaka_celzij (R * K 27) (R * K 127) 1 1 one_pos (by have := R_poz; unfold K; positivity) (by unfold Plin; ring) (by unfold Plin; ring)
/-- Napaka 2: M v g/mol (število 1000-krat preveliko) da √1000-krat premajhno hitrost.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#napaka-molska-masa
besedilo: »V $\sqrt{3RT/M}$ vstavi $M$ v $\mathrm{kg/mol}$, sicer dobiš hitrost, ki je $\sqrt{1000} \approx 32$-krat premajhna.« -/
theorem napaka_molska_masa (M T : ℝ) (hM : 0 < M) (hT : 0 < T) : vef M T = √1000 * vef (1000 * M) T ∧ |√1000 - 32| < 0.5 := by
  have h := vef_razmerje M (1000 * M) T hM (by positivity) hT
  rw [mul_div_assoc, div_self hM.ne', mul_one] at h
  refine ⟨?_, koren_meja _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  have : 0 < vef (1000 * M) T := by have := R_poz; unfold vef; positivity
  rw [← h]; field_simp
example := napaka_molska_masa 0.028 300 (by norm_num) (by norm_num)
/-- Napaka 3: številski vrednosti v kPa in L dasta isto enačbo kot v Pa in m³, vrednosti v bar in L pa stokrat premajhen produkt.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#napaka-enote
besedilo: »**Mešanje enot tlaka in prostornine.** Z $R = 8{,}314\,\mathrm{J/(mol\,K)}$ uporabljaj $\mathrm{Pa}$ in $\mathrm{m^3}$ (ali dosledno $\mathrm{kPa}$ in $\mathrm{L}$). $1\,\mathrm{bar} = 10^5\,\mathrm{Pa}$, $1\,\mathrm{L} = 10^{-3}\,\mathrm{m^3}$.« -/
theorem napaka_enote (p V n T : ℝ) : (Plin (p * kPa) (V * L) n T ↔ p * V = n * R * T) ∧
    (Plin (p * bar) (V * L) n T ↔ 100 * (p * V) = n * R * T) ∧ 1 * bar = 10 ^ 5 ∧ 1 * L = 1 / 10 ^ 3 := by
  refine ⟨?_, ?_, by norm_num [bar], by norm_num [L]⟩ <;> unfold Plin
  · rw [show p * kPa * (V * L) = p * V by unfold kPa L; ring]
  · rw [show p * bar * (V * L) = 100 * (p * V) by unfold bar L; ring]
/-- Napaka 4: pri istem segretju je toplota pri stalnem tlaku za delo plina A' > 0 večja; C_p > C_V.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#napaka-ena-kapaciteta
besedilo: »Plin ima različno toplotno kapaciteto pri stalnem tlaku in pri stalni prostornini; $C_p > C_V$, ker pri stalnem tlaku plin opravlja delo.« -/
theorem napaka_ena (f n p T₁ T₂ V₁ V₂ Q dW A' Q' dW' : ℝ) (hn : 0 < n) (hT : T₁ < T₂) (h : Izobara f n p T₁ T₂ V₁ V₂ Q dW A')
    (h' : Izohora f n T₁ T₂ Q' dW') : CV f < Cp f ∧ 0 < A' ∧ Q = Q' + A' ∧ n * Cp f * (T₂ - T₁) = Q ∧ n * CV f * (T₂ - T₁) = Q' := by
  obtain ⟨a, b, c⟩ := izobara_e h
  have := R_poz
  refine ⟨by unfold Cp; linarith, by rw [a]; have := sub_pos.2 hT; positivity, ?_, c.symm, (izohora_e h').2.symm⟩
  rw [h.prvi, b, (izohora_e h').2]
example := napaka_ena 5 2 1 300 400 _ _ _ _ _ _ _ two_pos (by norm_num) (izobara_prica 5 2 1 300 400 one_ne_zero) ⟨rfl, rfl⟩
/-- Napaka 5: pri dvoatomnem plinu je 3nRT/2 le translacijski del (prvi trije načini), celota je 5nRT/2, kar je več.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#napaka-translacija
besedilo: »Ta izraz je le translacijski del. Dvoatomni plini imajo pri sobni temperaturi $W_n = \tfrac{5}{2}nRT$.« -/
theorem napaka_translacija {N : ℕ} (hN : 0 < N) (E : Fin N → Fin 3 ⊕ Fin 2 → ℝ) (T n : ℝ) (hT : 0 < T) (h : Ekvi E T)
    (hn : (N : ℝ) = n * NA) : skupna (fun i (j : Fin 3) => E i (Sum.inl j)) = 3 / 2 * n * R * T ∧ skupna E = 5 / 2 * n * R * T ∧
      3 / 2 * n * R * T < 5 / 2 * n * R * T := by
  refine ⟨enoatomni hN _ T n (fun j => h (Sum.inl j)) hn, dvoatomni hN E T n h hn, ?_⟩
  have h1 : 0 < n * NA := by rw [← hn]; exact_mod_cast hN
  have h2 : 0 < n := pos_of_mul_pos_left h1 NA_poz.le
  have := R_poz
  have : 0 < n * R * T := by positivity
  linarith
example := napaka_translacija one_pos (fun _ _ => 1 / 2 * kB * 300) 300 (1 / NA) (by norm_num) (ekvi_prica _ _) en_atom

/-! ## Maxwellova porazdelitev -/

/-- Maxwellova porazdelitev velikosti hitrosti. -/
noncomputable def maxw (m T v : ℝ) : ℝ :=
  4 * π * (m / (2 * π * kB * T)) ^ (3 / 2 : ℝ) * v ^ 2 * exp (-m * v ^ 2 / (2 * kB * T))
/-- pomozno -/
theorem gauss_int (a : ℝ) (ha : 0 < a) (k : ℕ) : ∫ v in Set.Ioi (0 : ℝ), v ^ k * exp (-a * v ^ 2) =
    a ^ (-((k : ℝ) + 1) / 2) * (1 / 2) * Gamma (((k : ℝ) + 1) / 2) := by
  rw [← integral_rpow_mul_exp_neg_mul_rpow (p := 2) (q := k) (b := a) (by norm_num) (by have : (0 : ℝ) ≤ k := by positivity
                                                                                        linarith) ha]
  refine MeasureTheory.setIntegral_congr_fun measurableSet_Ioi fun v _ => ?_
  simp only [Real.rpow_natCast]
  norm_num
/-- pomozno -/
theorem maxw_int (m T : ℝ) (hm : 0 < m) (hT : 0 < T) (k : ℕ) : ∫ v in Set.Ioi (0 : ℝ), v ^ k * maxw m T v =
    4 * π * (m / (2 * kB * T) / π) ^ (3 / 2 : ℝ) * ((m / (2 * kB * T)) ^ (-((k : ℝ) + 3) / 2) * (1 / 2) * Gamma (((k : ℝ) + 3) / 2)) := by
  have hk := kB_poz
  have ha : 0 < m / (2 * kB * T) := by positivity
  have g := gauss_int _ ha (k + 2)
  push_cast at g
  rw [show (k : ℝ) + 2 + 1 = k + 3 by ring] at g
  rw [← g, ← MeasureTheory.integral_const_mul]
  refine MeasureTheory.setIntegral_congr_fun measurableSet_Ioi fun v _ => ?_
  simp only [maxw]
  rw [show m / (2 * π * kB * T) = m / (2 * kB * T) / π by field_simp, show -m * v ^ 2 / (2 * kB * T) = -(m / (2 * kB * T)) * v ^ 2 by ring]
  ring
/-- pomozno -/
theorem pol3 (x : ℝ) (hx : 0 < x) : x ^ (3 / 2 : ℝ) = x * √x := by
  rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add hx, Real.rpow_one, Real.sqrt_eq_rpow]
/-- pomozno -/
theorem g32 : Gamma (3 / 2) = √π / 2 := by
  rw [show (3 / 2 : ℝ) = 1 / 2 + 1 by norm_num, Real.Gamma_add_one (by norm_num), Real.Gamma_one_half_eq]; ring
/-- pomozno -/
theorem g52 : Gamma (5 / 2) = 3 * √π / 4 := by
  rw [show (5 / 2 : ℝ) = 3 / 2 + 1 by norm_num, Real.Gamma_add_one (by norm_num), g32]; ring
/-- pomozno -/
theorem maxw_gostota (m T : ℝ) (hm : 0 < m) (hT : 0 < T) : ∫ v in Set.Ioi (0 : ℝ), maxw m T v = 1 := by
  have hk := kB_poz
  have h := maxw_int m T hm hT 0
  have ha : 0 < m / (2 * kB * T) := by positivity
  generalize m / (2 * kB * T) = a at *
  simp only [pow_zero, one_mul] at h
  rw [h, pol3 _ (by positivity), show (-(((0 : ℕ) : ℝ) + 3) / 2 : ℝ) = -(3 / 2) by norm_num, show ((((0 : ℕ) : ℝ) + 3) / 2 : ℝ) = 3 / 2 by norm_num,
    g32, Real.rpow_neg ha.le, pol3 a ha, Real.sqrt_div ha.le]
  have := Real.sqrt_pos.2 ha
  have := pi_pos
  have := Real.sqrt_pos.2 pi_pos
  field_simp; norm_num
/-- pomozno -/
theorem maxw_povp (m T : ℝ) (hm : 0 < m) (hT : 0 < T) : ∫ v in Set.Ioi (0 : ℝ), v * maxw m T v = √(8 * kB * T / (π * m)) := by
  have hk := kB_poz
  have h := maxw_int m T hm hT 1
  have ha : 0 < m / (2 * kB * T) := by positivity
  rw [show 8 * kB * T / (π * m) = 2 ^ 2 / (π * (m / (2 * kB * T))) by field_simp; norm_num]
  generalize m / (2 * kB * T) = a at *
  simp only [pow_one] at h
  rw [h, pol3 _ (by positivity), show (-(((1 : ℕ) : ℝ) + 3) / 2 : ℝ) = -((2 : ℕ) : ℝ) by norm_num, show ((((1 : ℕ) : ℝ) + 3) / 2 : ℝ) = 1 + 1 by norm_num,
    Real.Gamma_add_one one_ne_zero, Real.Gamma_one, Real.rpow_neg ha.le, Real.rpow_natCast, Real.sqrt_div ha.le,
    Real.sqrt_div (by norm_num), Real.sqrt_sq (by norm_num), Real.sqrt_mul pi_pos.le]
  have := Real.sqrt_pos.2 ha
  have := pi_pos
  have := Real.sqrt_pos.2 pi_pos
  have q1 := Real.sq_sqrt ha.le
  have q2 := Real.sq_sqrt pi_pos.le
  field_simp
  rw [q1]; ring
/-- pomozno -/
theorem maxw_kv (m T : ℝ) (hm : 0 < m) (hT : 0 < T) : ∫ v in Set.Ioi (0 : ℝ), v ^ 2 * maxw m T v = 3 * kB * T / m := by
  have hk := kB_poz
  have h := maxw_int m T hm hT 2
  have ha : 0 < m / (2 * kB * T) := by positivity
  rw [show 3 * kB * T / m = 3 / (2 * (m / (2 * kB * T))) by field_simp]
  generalize m / (2 * kB * T) = a at *
  rw [h, pol3 _ (by positivity), show (-(((2 : ℕ) : ℝ) + 3) / 2 : ℝ) = -(1 + 3 / 2) by norm_num, show ((((2 : ℕ) : ℝ) + 3) / 2 : ℝ) = 5 / 2 by norm_num,
    g52, Real.rpow_neg ha.le, Real.rpow_add ha, Real.rpow_one, pol3 a ha, Real.sqrt_div ha.le]
  have := Real.sqrt_pos.2 ha
  have := pi_pos
  have := Real.sqrt_pos.2 pi_pos
  field_simp
/-- Maxwellova gostota ima največjo vrednost pri √(2k_BT/m₀).
pomozno -/
theorem maxw_vrh (m T v : ℝ) (hm : 0 < m) (hT : 0 < T) (hv : 0 ≤ v) (hne : v ≠ √(2 * kB * T / m)) :
    maxw m T v < maxw m T √(2 * kB * T / m) := by
  have hk := kB_poz
  have q : (√(2 * kB * T / m)) ^ 2 = 2 * kB * T / m := Real.sq_sqrt (by positivity)
  have k : ∀ w, maxw m T w = 4 * π * (m / (2 * π * kB * T)) ^ (3 / 2 : ℝ) * (w ^ 2 * exp (-m * w ^ 2 / (2 * kB * T))) := fun w => by
    unfold maxw; ring
  rw [k, k, q]
  refine mul_lt_mul_of_pos_left ?_ (by positivity)
  rw [show -m * (2 * kB * T / m) / (2 * kB * T) = -1 by field_simp, show -m * v ^ 2 / (2 * kB * T) = -(v ^ 2 / (2 * kB * T / m)) by field_simp]
  set b := 2 * kB * T / m with hb
  have hb0 : 0 < b := by positivity
  have hx : v ^ 2 / b ≠ 1 := by
    rw [Ne, div_eq_one_iff_eq hb0.ne']; intro h; exact hne (by rw [← h, Real.sqrt_sq hv])
  have e := Real.add_one_lt_exp (x := v ^ 2 / b - 1) (sub_ne_zero.2 hx)
  rw [sub_add_cancel] at e
  have e2 : exp (-1) = exp (v ^ 2 / b - 1) * exp (-(v ^ 2 / b)) := by rw [← Real.exp_add]; congr 1; ring
  rw [e2, ← mul_assoc]
  refine mul_lt_mul_of_pos_right ?_ (Real.exp_pos _)
  calc v ^ 2 = b * (v ^ 2 / b) := by field_simp
    _ < b * exp (v ^ 2 / b - 1) := mul_lt_mul_of_pos_left e hb0
/-- Bolj natančno: obrazec je verjetnostna gostota: komponente hitrosti so neodvisne in normalno porazdeljene z varianco k_BT/m₀,
hitrost v ima ploščino krogle 4πv² smeri; vsota vseh deležev je 1.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#maxwell
besedilo: »$$f(v) = 4\pi\left(\frac{m_0}{2\pi k_BT}\right)^{3/2}v^2\,e^{-m_0v^2/(2k_BT)}.$$« -/
theorem maxwell (m T : ℝ) (hm : 0 < m) (hT : 0 < T) (s : NNReal) (hs : (s : ℝ) = kB * T / m) :
    (∀ vx vy vz v : ℝ, v ^ 2 = vx ^ 2 + vy ^ 2 + vz ^ 2 → 4 * π * v ^ 2 * (ProbabilityTheory.gaussianPDFReal 0 s vx *
      ProbabilityTheory.gaussianPDFReal 0 s vy * ProbabilityTheory.gaussianPDFReal 0 s vz) =
        4 * π * (m / (2 * π * kB * T)) ^ (3 / 2 : ℝ) * v ^ 2 * exp (-m * v ^ 2 / (2 * kB * T))) ∧
    ∫ v in Set.Ioi (0 : ℝ), maxw m T v = 1 := by
  refine ⟨fun vx vy vz v hv => ?_, maxw_gostota m T hm hT⟩
  have hk := kB_poz
  have hp := pi_pos
  simp only [ProbabilityTheory.gaussianPDFReal, sub_zero, hs]
  have c : (m / (2 * π * kB * T)) ^ (3 / 2 : ℝ) = (√(2 * π * (kB * T / m)))⁻¹ * (√(2 * π * (kB * T / m)))⁻¹ * (√(2 * π * (kB * T / m)))⁻¹ := by
    rw [pol3 _ (by positivity), show m / (2 * π * kB * T) = (2 * π * (kB * T / m))⁻¹ by field_simp, Real.sqrt_inv,
      mul_eq_mul_right_iff]
    left
    rw [← mul_inv, Real.mul_self_sqrt (by positivity)]
  have d : exp (-m * v ^ 2 / (2 * kB * T)) = exp (-vx ^ 2 / (2 * (kB * T / m))) * exp (-vy ^ 2 / (2 * (kB * T / m))) *
      exp (-vz ^ 2 / (2 * (kB * T / m))) := by
    rw [← Real.exp_add, ← Real.exp_add, hv]; congr 1; field_simp; ring
  rw [c, d]; ring
example := maxwell 1 (1 / kB) one_pos (one_div_pos.2 kB_poz) 1 (by have := kB_poz; field_simp; norm_num)
example := (maxwell 1 (1 / kB) one_pos (one_div_pos.2 kB_poz) 1 (by have := kB_poz; field_simp; norm_num)).1 1 2 2 3 (by norm_num)
/-- pomozno -/
theorem razmerja : |√(4 / π) - 1.13| < 0.005 ∧ |√(3 / 2) - 1.22| < 0.005 := by
  have h1 := pi_gt_d4
  have h2 := pi_lt_d4
  constructor
  · refine koren_meja _ _ (by norm_num) (by norm_num) ?_ ?_
    · rw [lt_div_iff₀ pi_pos]; norm_num; linarith
    · rw [div_lt_iff₀ pi_pos]; norm_num; linarith
  · exact koren_meja _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Bolj natančno: najverjetnejša hitrost je edini vrh gostote, povprečna je ∫v f(v)dv, efektivna √∫v² f(v)dv; razmerja 1 : 1,13 : 1,22.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#tri-hitrosti
besedilo: »Iz nje sledijo najverjetnejša hitrost $\sqrt{2k_BT/m_0}$, povprečna $\sqrt{8k_BT/(\pi m_0)}$ in efektivna $\sqrt{3k_BT/m_0}$, v razmerju približno $1 : 1{,}13 : 1{,}22$.« -/
theorem tri_hitrosti (m T : ℝ) (hm : 0 < m) (hT : 0 < T) :
    (∀ v, 0 ≤ v → v ≠ √(2 * kB * T / m) → maxw m T v < maxw m T √(2 * kB * T / m)) ∧
    ∫ v in Set.Ioi (0 : ℝ), v * maxw m T v = √(8 * kB * T / (π * m)) ∧
    √(∫ v in Set.Ioi (0 : ℝ), v ^ 2 * maxw m T v) = √(3 * kB * T / m) ∧
    √(8 * kB * T / (π * m)) = √(4 / π) * √(2 * kB * T / m) ∧ √(3 * kB * T / m) = √(3 / 2) * √(2 * kB * T / m) ∧
    |√(4 / π) - 1.13| < 0.005 ∧ |√(3 / 2) - 1.22| < 0.005 := by
  have hk := kB_poz
  have hp := pi_pos
  refine ⟨fun v h0 h1 => maxw_vrh m T v hm hT h0 h1, maxw_povp m T hm hT, by rw [maxw_kv m T hm hT], ?_, ?_, razmerja⟩
  · rw [← Real.sqrt_mul (by positivity)]; congr 1; field_simp; norm_num
  · rw [← Real.sqrt_mul (by positivity)]; congr 1; field_simp
example := tri_hitrosti 1 300 one_pos (by norm_num)
example := (tri_hitrosti 1 (1 / (2 * kB)) one_pos (by have := kB_poz; positivity)).1 0 le_rfl
  (by have := kB_poz; exact (Real.sqrt_pos.2 (by positivity)).ne)
/-- Napaka 6: pri Maxwellovi porazdelitvi je v_ef za 8 do 9 % večja od povprečne velikosti hitrosti.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#napaka-povprecna
besedilo: »$v_{\text{ef}} = \sqrt{\langle v^2\rangle}$ ni enaka povprečni velikosti hitrosti $\langle v\rangle$; razlikujeta se za nekaj odstotkov.« -/
theorem napaka_povprecna (m T : ℝ) (hm : 0 < m) (hT : 0 < T) :
    1.08 * (∫ v in Set.Ioi (0 : ℝ), v * maxw m T v) < √(∫ v in Set.Ioi (0 : ℝ), v ^ 2 * maxw m T v) ∧
    √(∫ v in Set.Ioi (0 : ℝ), v ^ 2 * maxw m T v) < 1.09 * ∫ v in Set.Ioi (0 : ℝ), v * maxw m T v := by
  have hk := kB_poz
  have hp := pi_pos
  have h1 := pi_gt_d4
  have h2 := pi_lt_d4
  rw [maxw_povp m T hm hT, maxw_kv m T hm hT]
  have e : ∀ c : ℝ, 0 ≤ c → c * √(8 * kB * T / (π * m)) = √(c ^ 2 * (8 * kB * T / (π * m))) := fun c hc => by
    rw [Real.sqrt_mul (by positivity), Real.sqrt_sq hc]
  rw [e _ (by norm_num), e _ (by norm_num)]
  have x : 0 < kB * T := by positivity
  constructor <;> apply Real.sqrt_lt_sqrt (by positivity)
  · rw [← mul_div_assoc, div_lt_div_iff₀ (by positivity) hm]
    have : 0 < kB * T * m := by positivity
    norm_num; nlinarith
  · rw [← mul_div_assoc, div_lt_div_iff₀ hm (by positivity)]
    have : 0 < kB * T * m := by positivity
    norm_num; nlinarith
example := napaka_povprecna 1 300 one_pos (by norm_num)

/-! ## Povzetek in za izpit -/
/-- Povzetek: obe obliki plinske enačbe in konstanti (k_B zaokrožen).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#povzetek-plin
besedilo: »Idealni plin: $pV = nRT = Nk_BT$, $R = 8{,}314\,\mathrm{J/(mol\,K)}$, $k_B = 1{,}381 \cdot 10^{-23}\,\mathrm{J/K}$« -/
theorem povzetek_plin (p V n T N : ℝ) (hN : N = n * NA) : (Plin p V n T ↔ p * V = N * kB * T) ∧ n * R * T = N * kB * T ∧
    R = 8.314 ∧ |kB - 1.381 * 10 ^ (-23 : ℤ)| < 0.0005 * 10 ^ (-23 : ℤ) :=
  ⟨(plinska_enacba p V n T N hN).2, (plinska_enacba p V n T N hN).1, rfl, konstanti.2.2.1⟩
example := povzetek_plin R 1 1 1 NA (by ring)
/-- Povzetek: kinetična teorija.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#povzetek-kineticna
besedilo: »Kinetična teorija: $p = \tfrac{1}{3}\tfrac{N}{V}m_0\langle v^2\rangle$, $\langle W_k\rangle = \tfrac{3}{2}k_BT$, $v_{\text{ef}} = \sqrt{3RT/M}$.« -/
theorem povzetek_kineticna {N : ℕ} {m l p V T M : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V)
    (hT : p * V = N * kB * T) (hM : M = m * NA) : p = 1 / 3 * (N / V) * m * povp (kv vx vy vz) ∧
      povp (fun i => 1 / 2 * m * kv vx vy vz i) = 3 / 2 * kB * T ∧ √(povp (kv vx vy vz)) = √(3 * R * T / M) :=
  ⟨(tlak_izrek h).1, hitrosti_obrazca h hT hM⟩
example := povzetek_kineticna dve dve_T rfl
/-- Povzetek: dva vzorca iste množine pri isti T imata isto notranjo energijo (ne glede na p in V); f = 3 in f = 5.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#povzetek-notranja
besedilo: »Notranja energija idealnega plina je odvisna le od $T$: $W_n = \tfrac{f}{2}nRT$ ($f = 3$ enoatomni, $f = 5$ dvoatomni).« -/
theorem povzetek_notranja {N : ℕ} (hN : 0 < N) (T n : ℝ) (hn : (N : ℝ) = n * NA) :
    (∀ E E' : Fin N → Fin 3 → ℝ, Ekvi E T → Ekvi E' T → skupna E = 3 / 2 * n * R * T ∧ skupna E = skupna E') ∧
    ∀ E E' : Fin N → Fin 3 ⊕ Fin 2 → ℝ, Ekvi E T → Ekvi E' T → skupna E = 5 / 2 * n * R * T ∧ skupna E = skupna E' :=
  ⟨fun E E' h h' => ⟨enoatomni hN E T n h hn, by rw [enoatomni hN E T n h hn, enoatomni hN E' T n h' hn]⟩,
    fun E E' h h' => ⟨dvoatomni hN E T n h hn, by rw [dvoatomni hN E T n h hn, dvoatomni hN E' T n h' hn]⟩⟩
example := povzetek_notranja one_pos 300 (1 / NA) en_atom
example := (povzetek_notranja one_pos 300 (1 / NA) en_atom).1 _ _ (ekvi_prica _ _) (ekvi_prica _ _)
example := (povzetek_notranja one_pos 300 (1 / NA) en_atom).2 _ _ (ekvi_prica _ _) (ekvi_prica _ _)
/-- Povzetek: C_V in C_p kot (1/n)dQ/dT, κ na dve decimalki.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#povzetek-kapaciteti
besedilo: »$C_V = \tfrac{f}{2}R$, $C_p = C_V + R$, $\kappa = C_p/C_V$ ($1{,}67$ oziroma $1{,}40$).« -/
theorem povzetek_kapaciteti (f n p T : ℝ) (hn : n ≠ 0) (hp : p ≠ 0) (hf : 0 < f) :
    1 / n * deriv (toplotaV (Wn f n) T) T = f / 2 * R ∧ 1 / n * deriv (toplotaP (Wn f n) n p T) T = f / 2 * R + R ∧
      Cp f / CV f = (f + 2) / f ∧ |Cp 3 / CV 3 - 1.67| < 0.005 ∧ Cp 5 / CV 5 = 1.40 := by
  have e := mayer_e _ n p T (CV f) hn hp (wn_odvod f n T)
  refine ⟨e.1, e.2, kappa f hf.ne', ?_, ?_⟩ <;> rw [kappa _ (by norm_num)] <;> norm_num [abs_lt]
example := povzetek_kapaciteti 5 2 1 300 two_ne_zero one_ne_zero (by norm_num)
/-- Za izpit: za dve stanji (T₁, T₂ > 0) velja p₁V₁/T₁ = p₂V₂/T₂ natanko tedaj, ko je množina ista.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#stalna-mnozina
besedilo: »stalna množina pri $p_1V_1/T_1 = p_2V_2/T_2$« -/
theorem stalna_mnozina (p₁ V₁ n₁ T₁ p₂ V₂ n₂ T₂ : ℝ) (h1 : 0 < T₁) (h2 : 0 < T₂) (a : Plin p₁ V₁ n₁ T₁) (b : Plin p₂ V₂ n₂ T₂) :
    p₁ * V₁ / T₁ = p₂ * V₂ / T₂ ↔ n₁ = n₂ := by
  rw [a, b, mul_div_cancel_right₀ _ h1.ne', mul_div_cancel_right₀ _ h2.ne', mul_left_inj' R_poz.ne']
example := stalna_mnozina R 1 1 1 (2 * R) 1 1 2 one_pos two_pos (by unfold Plin; ring) (by unfold Plin; ring)
/-- Za izpit: tlak, iz njega povprečna energija in efektivna hitrost.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#izpit-tlak
besedilo: »izpeljavo $p = \tfrac{1}{3}\tfrac{N}{V}m_0\langle v^2\rangle$ in iz nje $\langle W_k\rangle = \tfrac{3}{2}k_BT$ ter $v_{\text{ef}} = \sqrt{3RT/M}$;« -/
theorem izpit_tlak {N : ℕ} {m l p V T M : ℝ} {vx vy vz : Fin N → ℝ} (h : Kocka m l vx vy vz p V) (hM : M = m * NA) :
    p = 1 / 3 * (N / V) * m * povp (kv vx vy vz) ∧ (p * V = N * kB * T →
      povp (fun i => 1 / 2 * m * kv vx vy vz i) = 3 / 2 * kB * T ∧ √(povp (kv vx vy vz)) = √(3 * R * T / M)) :=
  ⟨(tlak_izrek h).1, fun hT => hitrosti_obrazca h hT hM⟩
example := izpit_tlak (T := 1 / kB) dve rfl
example := (izpit_tlak (T := 1 / kB) dve rfl).2 dve_T
/-- Za izpit: iz ekviparticije W_n = (f/2)nRT za f = 3, 5 in 6 načinov.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#izpit-ekviparticija
besedilo: »ekviparticijski izrek s pogoji in $W_n = \tfrac{f}{2}nRT$ za enoatomne, dvoatomne in nelinearne molekule;« -/
theorem izpit_ekvi {N : ℕ} (hN : 0 < N) (T n : ℝ) (hn : (N : ℝ) = n * NA) :
    (∀ E : Fin N → Fin 3 → ℝ, Ekvi E T → skupna E = Wn 3 n T) ∧ (∀ E : Fin N → Fin 3 ⊕ Fin 2 → ℝ, Ekvi E T → skupna E = Wn 5 n T) ∧
      ∀ E : Fin N → Fin 3 ⊕ Fin 3 → ℝ, Ekvi E T → skupna E = Wn 6 n T := by
  refine ⟨fun E h => enoatomni hN E T n h hn, fun E h => dvoatomni hN E T n h hn, fun E h => ?_⟩
  rw [vecatomni hN E T n h hn, Wn]; ring
example := (izpit_ekvi one_pos 300 (1 / NA) en_atom).1 _ (ekvi_prica _ _)
example := (izpit_ekvi one_pos 300 (1 / NA) en_atom).2.1 _ (ekvi_prica _ _)
example := (izpit_ekvi one_pos 300 (1 / NA) en_atom).2.2 _ (ekvi_prica _ _)
/-- Za izpit: med poljubnima stanjema (p₁, V₁, T₁) in (p₂, V₂, T₂) iste množine je ΔW_n = nC_VΔT, izraženo tudi s pV.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#izpit-vsaka-sprememba
besedilo: »$\Delta W_n = nC_V\Delta T$ pri vsaki spremembi idealnega plina.« -/
theorem izpit_vsaka (f n p₁ V₁ T₁ p₂ V₂ T₂ : ℝ) (a : Plin p₁ V₁ n T₁) (b : Plin p₂ V₂ n T₂) :
    Wn f n T₂ - Wn f n T₁ = n * CV f * (T₂ - T₁) ∧ Wn f n T₂ - Wn f n T₁ = f / 2 * (p₂ * V₂ - p₁ * V₁) := by
  rw [a, b]; constructor <;> simp only [Wn, CV] <;> ring
example := izpit_vsaka 3 1 R 1 1 (3 * R) 2 6 (by unfold Plin; ring) (by unfold Plin; ring)

/-! ## Naloga 1: posodi z ventilom -/

/-- Dve togi izolirani posodi s plinom z f prostostnimi stopnjami; po odprtju ventila se množini združita, notranja energija se ohrani. -/
structure Posodi (f pA VA TA nA pB VB TB nB p T : ℝ) : Prop where
  a : Plin pA VA nA TA
  b : Plin pB VB nB TB
  konec : Plin p (VA + VB) (nA + nB) T
  energija : Wn f nA TA + Wn f nB TB = Wn f (nA + nB) T
/-- pomozno -/
theorem posodi_e {f pA VA TA nA pB VB TB nB p T : ℝ} (hf : 0 < f) (hV : 0 < VA + VB) (h : Posodi f pA VA TA nA pB VB TB nB p T) :
    p = (pA * VA + pB * VB) / (VA + VB) ∧ nA * R * TA + nB * R * TB = (nA + nB) * R * T := by
  have e := h.energija
  unfold Wn at e
  have e : nA * R * TA + nB * R * TB = (nA + nB) * R * T := mul_left_cancel₀ (show f / 2 ≠ 0 by positivity) (by linarith)
  refine ⟨?_, e⟩
  rw [eq_div_iff hV.ne', h.a, h.b, h.konec, e]

/-- Podatki naloge: A 2,0 L, 2,0 bar, 300 K; B 3,0 L, 1,0 bar, 450 K. -/
def Naloga (f nA nB p T : ℝ) : Prop := Posodi f (2.0 * bar) (2.0 * L) 300 nA (1.0 * bar) (3.0 * L) 450 nB p T
/-- pomozno -/
theorem nal {f nA nB p T : ℝ} (hf : 0 < f) (h : Naloga f nA nB p T) :
    nA = 400 / (8.314 * 300) ∧ nB = 300 / (8.314 * 450) ∧ p = 1.4 * bar ∧ T = 350 := by
  obtain ⟨e1, e2⟩ := posodi_e hf (by norm_num [L]) h
  have a := h.a
  have b := h.b
  have a : nA = 400 / (8.314 * 300) := by unfold Plin R bar L at a; norm_num at a ⊢; linarith
  have b : nB = 300 / (8.314 * 450) := by unfold Plin R bar L at b; norm_num at b ⊢; linarith
  refine ⟨a, b, by rw [e1]; norm_num [bar, L], ?_⟩
  rw [a, b] at e2; norm_num [R] at e2; linarith
/-- pomozno -/
theorem nal_p (f : ℝ) : Naloga f (400 / (8.314 * 300)) (300 / (8.314 * 450)) (1.4 * bar) 350 := by
  constructor <;> norm_num [Plin, Wn, R, bar, L]
  ring
/-- Naloga 1: množini.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#posodi-mnozini
besedilo: »Množini iz plinske enačbe: $n_A = \dfrac{2{,}0 \cdot 10^5 \cdot 2{,}0 \cdot 10^{-3}}{8{,}314 \cdot 300}\,\mathrm{mol} \approx 0{,}160\,\mathrm{mol}$, $n_B = \dfrac{1{,}0 \cdot 10^5 \cdot 3{,}0 \cdot 10^{-3}}{8{,}314 \cdot 450}\,\mathrm{mol} \approx 0{,}0802\,\mathrm{mol}$, skupaj $n \approx 0{,}241\,\mathrm{mol}$.« -/
theorem posodi_mnozini (nA nB p T : ℝ) (h : Naloga 3 nA nB p T) :
    nA = 2.0 * 10 ^ 5 * (2.0 / 10 ^ 3) / (8.314 * 300) ∧ |nA - 0.160| < 0.0005 ∧
      nB = 1.0 * 10 ^ 5 * (3.0 / 10 ^ 3) / (8.314 * 450) ∧ |nB - 0.0802| < 0.00005 ∧ |nA + nB - 0.241| < 0.0005 := by
  obtain ⟨a, b, -, -⟩ := nal (by norm_num) h
  rw [a, b]
  refine ⟨by norm_num, ?_, by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num
example := posodi_mnozini _ _ _ _ (nal_p 3)
/-- Naloga 1: W_n = 3pV/2, ohranitev energije in končni tlak.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#posodi-tlak
besedilo: »Za enoatomni plin je $W_n = \tfrac{3}{2}nRT = \tfrac{3}{2}pV$. Ohranitev energije da $\tfrac{3}{2}(p_AV_A + p_BV_B) = \tfrac{3}{2}p(V_A + V_B)$, torej $p = \dfrac{2{,}0 \cdot 2{,}0 + 1{,}0 \cdot 3{,}0}{5{,}0}\,\mathrm{bar} = 1{,}4\,\mathrm{bar}$.« -/
theorem posodi_tlak (nA nB p T : ℝ) (h : Naloga 3 nA nB p T) :
    (∀ p V n T : ℝ, Plin p V n T → Wn 3 n T = 3 / 2 * n * R * T ∧ Wn 3 n T = 3 / 2 * (p * V)) ∧
    3 / 2 * (2.0 * bar * (2.0 * L) + 1.0 * bar * (3.0 * L)) = 3 / 2 * (p * (2.0 * L + 3.0 * L)) ∧
    p = (2.0 * 2.0 + 1.0 * 3.0) / 5.0 * bar ∧ p = 1.4 * bar := by
  have e := (nal (by norm_num) h).2.2.1
  refine ⟨fun p V n T h => ⟨rfl, by rw [h]; unfold Wn; ring⟩, ?_, ?_, e⟩ <;> rw [e] <;> norm_num [bar, L]
example := posodi_tlak _ _ _ _ (nal_p 3)
example := (posodi_tlak _ _ _ _ (nal_p 3)).1 R 1 1 1 (by unfold Plin; ring)
/-- Naloga 1: končna temperatura iz plinske enačbe in iz ohranitve energije (natančno 350 K; v lekciji z zaokroženimi množinami).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#posodi-temperatura
besedilo: »Končna temperatura: $T = \dfrac{p(V_A + V_B)}{nR} = \dfrac{1{,}4 \cdot 10^5 \cdot 5{,}0 \cdot 10^{-3}}{0{,}2406 \cdot 8{,}314}\,\mathrm{K} \approx 350\,\mathrm{K}$. Preizkus z ohranitvijo energije: $T = (n_AT_A + n_BT_B)/n = (0{,}1604 \cdot 300 + 0{,}0802 \cdot 450)/0{,}2406\,\mathrm{K} \approx 350\,\mathrm{K}$. ✓« -/
theorem posodi_temperatura (nA nB p T : ℝ) (h : Naloga 3 nA nB p T) :
    T = p * (2.0 * L + 3.0 * L) / ((nA + nB) * R) ∧ |(1.4 * 10 ^ 5 * (5.0 / 10 ^ 3) / (0.2406 * 8.314) : ℝ) - 350| < 0.5 ∧
      T = (nA * 300 + nB * 450) / (nA + nB) ∧ |((0.1604 * 300 + 0.0802 * 450) / 0.2406 : ℝ) - 350| < 0.5 ∧ T = 350 := by
  obtain ⟨a, b, c, d⟩ := nal (by norm_num) h
  rw [a, b, c, d]; norm_num [abs_lt, bar, L, R]
example := posodi_temperatura _ _ _ _ (nal_p 3)
/-- Naloga 1: efektivna hitrost helija pri končni temperaturi.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#posodi-hitrost
besedilo: »Efektivna hitrost: $v_{\text{ef}} = \sqrt{3 \cdot 8{,}314 \cdot 350/0{,}0040}\,\mathrm{m/s} \approx 1{,}48 \cdot 10^3\,\mathrm{m/s}$.« -/
theorem posodi_hitrost (nA nB p T : ℝ) (h : Naloga 3 nA nB p T) :
    vef 0.0040 T = √(3 * 8.314 * 350 / 0.0040) ∧ |vef 0.0040 T - 1.48 * 10 ^ 3| < 0.005 * 10 ^ 3 := by
  rw [(nal (by norm_num) h).2.2.2]
  exact ⟨rfl, koren_meja _ _ (by norm_num) (by norm_num) (by norm_num [R]) (by norm_num [R])⟩
example := posodi_hitrost _ _ _ _ (nal_p 3)
/-- Naloga 1: za dušik (f = 5) in splošno za isti f > 0 v obeh posodah sta tlak in temperatura enaka.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#posodi-dusik
besedilo: »Za dušik je $W_n = \tfrac{5}{2}pV$; faktor $\tfrac{f}{2}$ se v enačbi iz točke 3 pokrajša, zato je končni tlak spet $1{,}4\,\mathrm{bar}$ (in tudi $T$ enaka), dokler je plin v obeh posodah isti.« -/
theorem posodi_dusik (nA nB p T nA' nB' p' T' : ℝ) (h : Naloga 5 nA nB p T) :
    (∀ p V n T : ℝ, Plin p V n T → Wn 5 n T = 5 / 2 * (p * V)) ∧ p = 1.4 * bar ∧ T = 350 ∧
      ∀ f, 0 < f → Naloga f nA' nB' p' T' → p' = p ∧ T' = T := by
  obtain ⟨-, -, c, d⟩ := nal (by norm_num) h
  refine ⟨fun p V n T h => by rw [h]; unfold Wn; ring, c, d, fun f hf h' => ?_⟩
  obtain ⟨-, -, c', d'⟩ := nal hf h'
  exact ⟨c'.trans c.symm, d'.trans d.symm⟩
example := posodi_dusik _ _ _ _ 1 1 1 1 (nal_p 5)
example := (posodi_dusik _ _ _ _ 1 1 1 1 (nal_p 5)).1 R 1 1 1 (by unfold Plin; ring)
example := (posodi_dusik _ _ _ _ _ _ _ _ (nal_p 5)).2.2.2 3 (by norm_num) (nal_p 3)

/-! ## Naloga 2 -/
/-- Naloga 2: energija N molekul s f načini in odvod po T.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kapacitete-cv
besedilo: »je $W_n = N\tfrac{f}{2}k_BT = \tfrac{f}{2}nRT$. Pri stalni prostornini je $Q = \Delta W_n$, zato $C_V = \tfrac{1}{n}\tfrac{\mathrm{d}W_n}{\mathrm{d}T} = \tfrac{f}{2}R$.« -/
theorem kapacitete_cv {N : ℕ} (hN : 0 < N) {ι : Type} [Fintype ι] (E : ℝ → Fin N → ι → ℝ) (n T : ℝ) (h : ∀ T, Ekvi (E T) T)
    (hn : (N : ℝ) = n * NA) : (∀ T, skupna (E T) = N * (Fintype.card ι / 2 * kB * T) ∧
      skupna (E T) = Fintype.card ι / 2 * n * R * T) ∧ (∀ T₁ T₂ Q dW, Izohora (Fintype.card ι) n T₁ T₂ Q dW → Q = dW) ∧
      1 / n * deriv (fun T => skupna (E T)) T = Fintype.card ι / 2 * R := by
  have e := fun T => ekvi_e hN (E T) T n (h T) hn
  refine ⟨e, fun _ _ _ _ h => h.prvi, ?_⟩
  have h1 : n ≠ 0 := by
    rintro rfl; rw [zero_mul] at hn; exact hN.ne' (by exact_mod_cast hn)
  rw [funext fun T => (e T).2, (wn_odvod _ n T).deriv, CV]; field_simp
example := kapacitete_cv one_pos (fun T _ (_ : Fin 3) => 1 / 2 * kB * T) (1 / NA) 300 (fun _ => ekvi_prica _ _) en_atom
example := (kapacitete_cv one_pos (fun T _ (_ : Fin 3) => 1 / 2 * kB * T) (1 / NA) 300 (fun _ => ekvi_prica _ _) en_atom).2.1 1 2 _ _ ⟨rfl, rfl⟩
/-- Naloga 2: Mayerjeva enačba iz prvega zakona pri stalnem tlaku.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kapacitete-mayer
besedilo: »Mayerjeva enačba: $Q = \Delta W_n + p\Delta V$, $\Delta W_n = nC_V\Delta T$ (odvisna le od $T$), pri stalnem tlaku $p\Delta V = nR\Delta T$, torej $C_p = C_V + R$.« -/
theorem kapacitete_mayer (n p V₁ V₂ T₁ T₂ Q dW cV cp : ℝ) (hn : n ≠ 0) (hT : T₂ - T₁ ≠ 0) (h1 : Q = dW + p * (V₂ - V₁))
    (h2 : dW = n * cV * (T₂ - T₁)) (s1 : Plin p V₁ n T₁) (s2 : Plin p V₂ n T₂) (h3 : Q = n * cp * (T₂ - T₁)) :
    p * (V₂ - V₁) = n * R * (T₂ - T₁) ∧ cp = cV + R := by
  have e := mayer_dokaz n p V₁ V₂ T₁ T₂ Q dW cV cp hn hT h1 h2 s1 s2 h3
  exact ⟨e.1, by linarith [e.2.2]⟩
example := kapacitete_mayer 1 1 R (2 * R) 1 2 (3 * R) (2 * R) (2 * R) (3 * R) one_ne_zero (by norm_num) (by ring) (by ring)
  (by unfold Plin; ring) (by unfold Plin; ring) (by ring)
/-- Kapaciteti kot (1/n)dQ/dT za dani f.
pomozno -/
theorem kap (f n p T : ℝ) (hn : n ≠ 0) (hp : p ≠ 0) : 1 / n * deriv (toplotaV (Wn f n) T) T = CV f ∧
    1 / n * deriv (toplotaP (Wn f n) n p T) T = Cp f := mayer_e _ n p T (CV f) hn hp (wn_odvod f n T)
/-- Naloga 2: enoatomni plin (c_V, c_p sta (1/n)dQ/dT pri f = 3).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kapacitete-enoatomni
besedilo: »Enoatomni plin ($f = 3$, le translacija): $C_V = \tfrac{3}{2}R \approx 12{,}5\,\mathrm{J/(mol\,K)}$, $C_p = \tfrac{5}{2}R \approx 20{,}8\,\mathrm{J/(mol\,K)}$, $\kappa = 5/3$.« -/
theorem kapacitete_eno (n p T cV cp : ℝ) (hn : n ≠ 0) (hp : p ≠ 0) (h1 : cV = 1 / n * deriv (toplotaV (Wn 3 n) T) T)
    (h2 : cp = 1 / n * deriv (toplotaP (Wn 3 n) n p T) T) :
    cV = 3 / 2 * R ∧ |cV - 12.5| < 0.05 ∧ cp = 5 / 2 * R ∧ |cp - 20.8| < 0.05 ∧ cp / cV = 5 / 3 := by
  rw [h1, h2, (kap 3 n p T hn hp).1, (kap 3 n p T hn hp).2]
  refine ⟨rfl, ?_, by unfold Cp CV; ring, ?_, by rw [kappa _ (by norm_num)]; norm_num⟩ <;> rw [abs_lt] <;> constructor <;> norm_num [CV, Cp, R]
example := kapacitete_eno 1 1 300 _ _ one_ne_zero one_ne_zero rfl rfl
/-- Naloga 2: dvoatomni plin (f = 5).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kapacitete-dvoatomni
besedilo: »Dvoatomni plin ($f = 5$: tri translacijske in dve rotacijski stopnji; vrtenje okoli osi molekule in nihanje nista vzbujena): $C_V = \tfrac{5}{2}R \approx 20{,}8\,\mathrm{J/(mol\,K)}$, $C_p = \tfrac{7}{2}R \approx 29{,}1\,\mathrm{J/(mol\,K)}$, $\kappa = 1{,}40$.« -/
theorem kapacitete_dvo (n p T cV cp : ℝ) (hn : n ≠ 0) (hp : p ≠ 0) (h1 : cV = 1 / n * deriv (toplotaV (Wn (3 + 2) n) T) T)
    (h2 : cp = 1 / n * deriv (toplotaP (Wn (3 + 2) n) n p T) T) :
    cV = 5 / 2 * R ∧ |cV - 20.8| < 0.05 ∧ cp = 7 / 2 * R ∧ |cp - 29.1| < 0.05 ∧ cp / cV = 1.40 := by
  rw [h1, h2, (kap _ n p T hn hp).1, (kap _ n p T hn hp).2]
  refine ⟨by unfold CV; ring, ?_, by unfold Cp CV; ring, ?_, by rw [kappa _ (by norm_num)]; norm_num⟩ <;> rw [abs_lt] <;> constructor <;> norm_num [CV, Cp, R]
example := kapacitete_dvo 1 1 300 _ _ one_ne_zero one_ne_zero rfl rfl
/-- Naloga 2: voda, tri translacijske in tri rotacijske stopnje.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kapacitete-voda
besedilo: »Nelinearna molekula $\mathrm{H_2O}$ ima tri rotacijske stopnje, $f = 6$: $C_V = 3R$, $C_p = 4R$, $\kappa = 4/3 \approx 1{,}33$.« -/
theorem kapacitete_voda (n p T cV cp : ℝ) (hn : n ≠ 0) (hp : p ≠ 0) (h1 : cV = 1 / n * deriv (toplotaV (Wn (3 + 3) n) T) T)
    (h2 : cp = 1 / n * deriv (toplotaP (Wn (3 + 3) n) n p T) T) :
    cV = 3 * R ∧ cp = 4 * R ∧ cp / cV = 4 / 3 ∧ |cp / cV - 1.33| < 0.005 := by
  rw [h1, h2, (kap _ n p T hn hp).1, (kap _ n p T hn hp).2]
  have : Cp (3 + 3) / CV (3 + 3) = 4 / 3 := by rw [kappa _ (by norm_num)]; norm_num
  exact ⟨by unfold CV; ring, by unfold Cp CV; ring, this, by rw [this]; norm_num [abs_lt]⟩
example := kapacitete_voda 1 1 300 _ _ one_ne_zero one_ne_zero rfl rfl
/-- Naloga 2: κ = 1 + R/C_V se z f manjša; vodna para (f = 6) je pod 1,40.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kapacitete-odgovor
besedilo: »Odgovor: več prostostnih stopenj pomeni večji $C_V$ ob isti razliki $C_p - C_V = R$, zato je $\kappa = 1 + R/C_V$ manjši; za vodno paro je $\kappa \approx 1{,}33 < 1{,}40$« -/
theorem kapacitete_odgovor : (∀ f g : ℝ, 0 < f → f < g → CV f < CV g ∧ Cp f - CV f = R ∧ Cp g - CV g = R ∧ Cp f / CV f = 1 + R / CV f ∧
    Cp g / CV g < Cp f / CV f) ∧ |Cp 6 / CV 6 - 1.33| < 0.005 ∧ Cp 6 / CV 6 < 1.40 := by
  have hR := R_poz
  refine ⟨fun f g hf hg => ?_, ?_, ?_⟩
  · have hg0 := hf.trans hg
    refine ⟨by unfold CV; gcongr, by unfold Cp; ring, by unfold Cp; ring, ?_, ?_⟩
    · have : CV f ≠ 0 := by unfold CV; positivity
      unfold Cp; field_simp
    · rw [kappa _ hf.ne', kappa _ hg0.ne', div_lt_div_iff₀ hg0 hf]; nlinarith
  · rw [kappa _ (by norm_num)]; norm_num [abs_lt]
  · rw [kappa _ (by norm_num)]; norm_num
example := kapacitete_odgovor.1 5 6 (by norm_num) (by norm_num)

/-! ## Drugače -/
/-- Na sliki: pol manjša škatla pri istih n in T ima dvakraten tlak.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#pol-skatle
besedilo: »Pol manjša škatla (enaka $T$): dvakrat pogostejši udarci, dvakratni tlak.« -/
theorem pol_skatle (p p' V n T : ℝ) (hV : 0 < V) (h : Plin p V n T) (h' : Plin p' (V / 2) n T) : p' = 2 * p := by
  unfold Plin at h h'
  exact mul_right_cancel₀ (show V / 2 ≠ 0 by positivity) (by rw [h', ← h]; ring)
example := pol_skatle R (2 * R) 1 1 1 one_pos (by unfold Plin; ring) (by unfold Plin; ring)
/-- Na sliki: izoterma je graf p = nRT/V; pri višji temperaturi je pri istem V višja in pri istem p bolj desno (n > 0).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#izoterme
besedilo: »V diagramu $p(V)$ so izoterme hiperbole $p = nRT/V$; izoterma pri višji temperaturi leži više in bolj desno.« -/
theorem izoterme (n T T' : ℝ) (hn : 0 < n) (hTT : T < T') : (∀ p V : ℝ, 0 < V → (Plin p V n T ↔ p = n * R * T / V)) ∧
    (∀ V p p' : ℝ, 0 < V → Plin p V n T → Plin p' V n T' → p < p') ∧
    ∀ p V V' : ℝ, 0 < p → Plin p V n T → Plin p V' n T' → V < V' := by
  have hR := R_poz
  have e : n * R * T < n * R * T' := by gcongr
  refine ⟨fun p V hV => by rw [Plin, eq_div_iff hV.ne'], fun V p p' hV a b => ?_, fun p V V' hp a b => ?_⟩
  · rw [← a, ← b] at e; exact lt_of_mul_lt_mul_right e hV.le
  · rw [← a, ← b] at e; exact lt_of_mul_lt_mul_left e hp.le
example := izoterme 1 1 2 one_pos (by norm_num)
example := (izoterme 1 1 2 one_pos (by norm_num)).1 R 1 one_pos
example := (izoterme 1 1 2 one_pos (by norm_num)).2.1 1 R (2 * R) one_pos (by unfold Plin; ring) (by unfold Plin; ring)
example := (izoterme 1 1 2 one_pos (by norm_num)).2.2 R 1 2 R_poz (by unfold Plin; ring) (by unfold Plin; ring)
/-- Uporaba: molska masa iz gostote pare ρ = nM/V; gostota zraka pri 20 °C in 101 kPa.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#molska-masa-pare
besedilo: »Iz $\rho = pM/(RT)$ sledi $M = \rho RT/p$: posodo znane prostornine pri znanih $T$ in $p$ napolnijo s paro snovi in paro stehtajo (Dumasova metoda). Za zrak ($M \approx 29\,\mathrm{g/mol}$) pri $20\,^\circ\mathrm{C}$ in $101\,\mathrm{kPa}$ dobiš $\rho \approx 1{,}20\,\mathrm{kg/m^3}$.« -/
theorem molska_masa_pare : (∀ p V n T M ρ : ℝ, 0 < p → 0 < V → 0 < T → Plin p V n T → ρ = n * M / V →
      ρ = p * M / (R * T) ∧ M = ρ * R * T / p) ∧
    ∀ V n ρ : ℝ, 0 < V → Plin (101 * kPa) V n (K 20) → ρ = n * 0.029 / V → |ρ - 1.20| < 0.005 := by
  have hR := R_poz
  refine ⟨fun p V n T M ρ hp hV hT h hr => ?_, fun V n ρ hV h hr => ?_⟩
  · have e := molska_prostornina.2 p V n T M ρ hV hT h hr
    refine ⟨e, ?_⟩
    rw [e]; field_simp
  · rw [molska_prostornina.2 _ V n _ 0.029 ρ hV (by norm_num [K]) h hr, abs_lt]
    constructor <;> norm_num [K, kPa, R]
example := molska_masa_pare.1 R 1 1 1 2 2 R_poz one_pos one_pos (by unfold Plin; ring) (by norm_num)
example := molska_masa_pare.2 1 (101 * kPa / (R * K 20)) _ one_pos
  (by have := R_poz; unfold Plin K; field_simp) rfl
/-- Uporaba: predpostavki sta l = c/p (srednja prosta pot je pri stalni T obratno sorazmerna s tlakom) in l(101325 Pa) = 70 nm; iz njiju sledi, da je pri 10⁻⁴ Pa
prosta pot med 10 m in 100 m.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#prosta-pot
besedilo: »Pri atmosferskem tlaku meri okoli $70\,\mathrm{nm}$ (difuzija je zato počasna), pri $10^{-4}\,\mathrm{Pa}$ v masnem spektrometru pa desetine metrov« -/
theorem prosta_pot (l : ℝ → ℝ) (c : ℝ) (h : ∀ p, 0 < p → l p = c / p) (h0 : l 101325 = 70 / 10 ^ 9) :
    (∀ p k, 0 < p → 0 < k → l (k * p) = l p / k) ∧ 10 < l (1 / 10 ^ 4) ∧ l (1 / 10 ^ 4) < 100 := by
  have e : c = 70 / 10 ^ 9 * 101325 := by rw [h _ (by norm_num)] at h0; norm_num at h0 ⊢; linarith
  refine ⟨fun p k hp hk => by rw [h _ (by positivity), h _ hp]; field_simp, ?_, ?_⟩ <;> rw [h _ (by norm_num), e] <;> norm_num
example := prosta_pot (fun p => 70 / 10 ^ 9 * 101325 / p) _ (fun _ _ => rfl) (by norm_num)
example := (prosta_pot (fun p => 70 / 10 ^ 9 * 101325 / p) _ (fun _ _ => rfl) (by norm_num)).1 1 2 one_pos two_pos
/-- Uporaba: osmozni tlak s koncentracijo c = n/V je plinska enačba za topljenec.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#osmozni-tlak
besedilo: »$\Pi = cRT$ (oblika plinske enačbe $p = \frac{n}{V}RT$« -/
theorem osmozni_tlak (P V n T c : ℝ) (hV : 0 < V) (hc : c = n / V) : P = c * R * T ↔ Plin P V n T := by
  rw [hc, Plin, show n / V * R * T = n * R * T / V by ring, eq_div_iff hV.ne']
example := osmozni_tlak R 1 1 1 1 one_pos (by norm_num)
/-- Uporaba: molekuli UF₆ z molskima masama 349 in 352 g/mol pri isti temperaturi.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#izotopa-urana
besedilo: »Pri plinastem $\mathrm{UF_6}$ se hitrosti molekul z izotopoma urana razlikujeta le za faktor $\sqrt{352/349} \approx 1{,}004$« -/
theorem izotopa (T : ℝ) (hT : 0 < T) : vef 0.349 T / vef 0.352 T = √(352 / 349) ∧ |√(352 / 349) - 1.004| < 0.0005 := by
  refine ⟨by rw [vef_razmerje _ _ _ (by norm_num) (by norm_num) hT]; norm_num, ?_⟩
  exact koren_meja _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := izotopa 330 (by norm_num)
/-- Korak 1: kocka s stranico 1 cm in 20 °C.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#molekule-enote
besedilo: »$V = 1\,\mathrm{cm^3} = 1{,}0 \cdot 10^{-6}\,\mathrm{m^3}$, $T = 293{,}15\,\mathrm{K}$.« -/
theorem molekule_enote : ((1 / 100 : ℝ)) ^ 3 = 1.0 * 10 ^ (-6 : ℤ) ∧ K 20 = 293.15 := by norm_num [K]
/-- Korak 2: število molekul iz plinske enačbe.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#molekule-obrazec
besedilo: »**Plinska enačba z molekulami:** $N = \dfrac{pV}{k_BT}$.« -/
theorem molekule_obrazec (p V n T N : ℝ) (hT : 0 < T) (hN : N = n * NA) : Plin p V n T ↔ N = p * V / (kB * T) := by
  have := kB_poz
  rw [(plinska_enacba p V n T N hN).2, eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith
example := molekule_obrazec R 1 1 1 NA one_pos (by ring)
/-- Korak 3: števec in imenovalec.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#molekule-stevec
besedilo: »**Števec in imenovalec:** $pV = 101\,325 \cdot 1{,}0 \cdot 10^{-6}\,\mathrm{J} \approx 0{,}101\,\mathrm{J}$, $k_BT = 1{,}381 \cdot 10^{-23} \cdot 293{,}15\,\mathrm{J} \approx 4{,}05 \cdot 10^{-21}\,\mathrm{J}$.« -/
theorem molekule_stevec : (101325 * (1.0 * 10 ^ (-6 : ℤ)) : ℝ) = 0.101325 ∧ |(0.101325 : ℝ) - 0.101| < 0.0005 ∧
    |(1.381 * 10 ^ (-23 : ℤ) * 293.15 : ℝ) - 4.05 * 10 ^ (-21 : ℤ)| < 0.005 * 10 ^ (-21 : ℤ) ∧
    |kB * K 20 - 4.05 * 10 ^ (-21 : ℤ)| < 0.005 * 10 ^ (-21 : ℤ) := by
  norm_num [abs_lt, kB, K, R, NA]
/-- Korak 4: število molekul v 1 cm³ (iz zaokroženih vrednosti in natančno iz podatkov).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#molekule-rezultat
besedilo: »**Rezultat:** $N \approx 0{,}101 / 4{,}05 \cdot 10^{-21} \approx 2{,}5 \cdot 10^{19}$ molekul.« -/
theorem molekule_rezultat (n N : ℝ) (hN : N = n * NA) (h : Plin 101325 (1.0 * 10 ^ (-6 : ℤ)) n (K 20)) :
    |N - 2.5 * 10 ^ 19| < 0.05 * 10 ^ 19 ∧ |(0.101 / (4.05 * 10 ^ (-21 : ℤ)) : ℝ) - 2.5 * 10 ^ 19| < 0.05 * 10 ^ 19 := by
  rw [(molekule_obrazec _ _ n _ N (by norm_num [K]) hN).1 h]
  norm_num [abs_lt, kB, K, R, NA]
example := molekule_rezultat (0.101325 / (R * K 20)) _ rfl (by have := R_poz; unfold Plin K; field_simp; norm_num)
/-- Korak 5: preizkus z molsko prostornino pri 20 °C in 101325 Pa.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#molekule-preizkus
besedilo: »pri $20\,^\circ\mathrm{C}$ je molska prostornina $24{,}1\,\mathrm{L}$; $N_A/(24{,}1 \cdot 10^{3}\,\mathrm{cm^3}) \approx 2{,}5 \cdot 10^{19}\,\mathrm{cm^{-3}}$. ✓« -/
theorem molekule_preizkus (V : ℝ) (h : Plin 101325 V 1 (K 20)) : |V - 24.1 * L| < 0.05 * L ∧
    |NA / (24.1 * 10 ^ 3) - 2.5 * 10 ^ 19| < 0.05 * 10 ^ 19 := by
  have e : V = 8.314 * 293.15 / 101325 := by unfold Plin K R at h; norm_num at h ⊢; linarith
  rw [e]; norm_num [abs_lt, NA, L]
example := molekule_preizkus (8.314 * 293.15 / 101325) (by unfold Plin K R; norm_num)
/-- Bolj natančno: v času Δt steno S zadenejo molekule z v > 0 iz plasti Sv_xΔt (delež te plasti v V), vsaka preda 2m₀v_x; proti steni gre polovica
(vsoti v_x² po obeh smereh sta enaki). Sila F je predana gibalna količina na čas.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#tlak-poljubna-posoda
besedilo: »$$p = \frac{F}{S} = \frac{1}{S\Delta t}\cdot\frac{1}{2}\frac{N}{V}S\Delta t\cdot 2m_0\langle v_x^2\rangle = \frac{N}{V}m_0\langle v_x^2\rangle.$$« -/
theorem tlak_poljubna {N : ℕ} (hN : 0 < N) (m S V dt p F : ℝ) (vx : Fin N → ℝ) (hS : 0 < S) (hV : 0 < V) (ht : 0 < dt)
    (hsim : ∑ i with 0 < vx i, vx i ^ 2 = 1 / 2 * ∑ i, vx i ^ 2)
    (hF : F = (∑ i with 0 < vx i, S * vx i * dt / V * (2 * m * vx i)) / dt) (hp : p = F / S) :
    p = 1 / (S * dt) * (1 / 2) * (N / V) * (S * dt) * (2 * m) * povp (fun i => vx i ^ 2) ∧
      p = N / V * m * povp (fun i => vx i ^ 2) := by
  have e : ∑ i with 0 < vx i, S * vx i * dt / V * (2 * m * vx i) = S * dt / V * (2 * m) * (1 / 2 * (N * povp (fun i => vx i ^ 2))) := by
    rw [← povp_vsota hN (fun i => vx i ^ 2), ← hsim, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [hp, hF, e]
  constructor <;> field_simp
example := tlak_poljubna (N := 2) two_pos 1 1 1 1 _ _ (![1, -1]) one_pos one_pos one_pos
  (by simp [Finset.sum_filter, Fin.sum_univ_two]; norm_num) rfl rfl
/-- Bolj natančno: enakovrednost smeri da tretjino ⟨v²⟩ in tlak.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#tlak-smeri
besedilo: »Ker so vse smeri enakovredne, je $\langle v_x^2\rangle = \langle v_y^2\rangle = \langle v_z^2\rangle = \tfrac{1}{3}\langle v^2\rangle$ in dobimo $p = \tfrac{1}{3}\tfrac{N}{V}m_0\langle v^2\rangle$.« -/
theorem tlak_smeri {N : ℕ} (vx vy vz : Fin N → ℝ) (m V p : ℝ) (hy : povp (fun i => vx i ^ 2) = povp (fun i => vy i ^ 2))
    (hz : povp (fun i => vy i ^ 2) = povp (fun i => vz i ^ 2)) (hp : p = N / V * m * povp (fun i => vx i ^ 2)) :
    povp (fun i => vz i ^ 2) = 1 / 3 * povp (kv vx vy vz) ∧ p = 1 / 3 * (N / V) * m * povp (kv vx vy vz) := by
  have e : povp (kv vx vy vz) = povp (fun i => vx i ^ 2) + povp (fun i => vy i ^ 2) + povp (fun i => vz i ^ 2) := by
    unfold povp kv; rw [Finset.sum_add_distrib, Finset.sum_add_distrib]; ring
  rw [hp, e, hy, hz]; constructor <;> ring
example := tlak_smeri (N := 2) (![1, -1]) (![1, -1]) (![1, 1]) 1 1 _ rfl (by simp [povp, Fin.sum_univ_two]) rfl

/-! ## Preveri se -/
/-- Vprašanje 1, napačna pot: pri stalni T je tlak obratno sorazmeren s prostornino, zato polovična prostornina tlaka ne prepolovi.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz1-sorazmerje
besedilo: »pri stalni temperaturi sta $p$ in $V$ obratno sorazmerna« -/
theorem kviz1_sorazmerje (p V n T : ℝ) (hV : 0 < V) : (Plin p V n T ↔ p = n * R * T / V) ∧
    ∀ p' : ℝ, 0 < p → Plin p V n T → Plin p' (V / 2) n T → p' ≠ p / 2 := by
  refine ⟨by rw [Plin, eq_div_iff hV.ne'], fun p' hp h h' he => ?_⟩
  have := pol_skatle p p' V n T hV h h'
  linarith
example := kviz1_sorazmerje R 1 1 1 one_pos
example := (kviz1_sorazmerje R 1 1 1 one_pos).2 (2 * R) R_poz (by unfold Plin; ring) (by unfold Plin; ring)
/-- Vprašanje 1.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz1-izid
besedilo: »Pri izotermni spremembi je $pV = \text{konst.}$, zato pri polovični prostornini tlak naraste na dvakratno vrednost.« -/
theorem kviz1_izid (p p' V n T : ℝ) (hV : 0 < V) (h : Plin p V n T) (h' : Plin p' (V / 2) n T) : p' * (V / 2) = p * V ∧ p' = 2 * p :=
  ⟨h'.trans h.symm, pol_skatle p p' V n T hV h h'⟩
example := kviz1_izid R (2 * R) 1 1 1 one_pos (by unfold Plin; ring) (by unfold Plin; ring)
/-- pomozno -/
theorem vef_k (M T k : ℝ) (hk : 0 < k) : vef M (k * T) = √k * vef M T := by
  have := R_poz
  rw [vef, vef, ← Real.sqrt_mul hk.le]; congr 1; ring
/-- pomozno -/
theorem vef_poz (M T : ℝ) (hM : 0 < M) (hT : 0 < T) : 0 < vef M T := by have := R_poz; unfold vef; positivity
/-- Vprašanje 2, napačna pot »podvoji se«: podvoji se 3k_BT/2, hitrost pa zraste za √2 < 2.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz2-dvakrat
besedilo: »hitrost raste le s $\sqrt{T}$.« -/
theorem kviz2_dvakrat (M T : ℝ) (hM : 0 < M) (hT : 0 < T) : 3 / 2 * kB * (2 * T) = 2 * (3 / 2 * kB * T) ∧
    (∀ k, 0 < k → vef M (k * T) = √k * vef M T) ∧ vef M (2 * T) < 2 * vef M T := by
  refine ⟨by ring, fun k hk => vef_k M T k hk, ?_⟩
  rw [vef_k M T 2 two_pos]
  have : √2 < 2 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  exact mul_lt_mul_of_pos_right this (vef_poz M T hM hT)
example := kviz2_dvakrat 0.028 300 (by norm_num) (by norm_num)
example := (kviz2_dvakrat 0.028 300 (by norm_num) (by norm_num)).2.1 2 two_pos
/-- Vprašanje 2, napačna pot »štirikrat« (kot da bi bila hitrost sorazmerna s T²).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz2-stirikrat
besedilo: »Hitrost ni sorazmerna s $T^2$; v $v_{\text{ef}} = \sqrt{3RT/M}$ je temperatura pod korenom.« -/
theorem kviz2_stirikrat (M T : ℝ) (hM : 0 < M) (hT : 0 < T) : vef M T = √(3 * R * T / M) ∧ vef M (2 * T) ≠ 2 ^ 2 * vef M T := by
  have h := (kviz2_dvakrat M T hM hT).2.2
  have := vef_poz M T hM hT
  exact ⟨rfl, by intro e; linarith⟩
example := kviz2_stirikrat 0.028 300 (by norm_num) (by norm_num)
/-- Vprašanje 2.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz2-izid
besedilo: »$v_{\text{ef}} = \sqrt{3RT/M} \propto \sqrt{T}$, zato se pri dvakratni temperaturi hitrost poveča za $\sqrt{2} \approx 1{,}41$. Dvakrat se poveča povprečna kinetična energija.« -/
theorem kviz2_izid (M T : ℝ) (hM : 0 < M) : vef M T = √(3 * R / M) * √T ∧ vef M (2 * T) = √2 * vef M T ∧
    |√2 - 1.41| < 0.005 ∧ 3 / 2 * kB * (2 * T) = 2 * (3 / 2 * kB * T) := by
  have := R_poz
  refine ⟨by rw [vef, ← Real.sqrt_mul (by positivity)]; congr 1; ring, vef_k M T 2 two_pos, ?_, by ring⟩
  exact koren_meja _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := kviz2_izid 0.028 300 (by norm_num)
/-- Vprašanje 3, napačna pot 20,8: to je 5R/2, torej C_V pri f = 5 in C_p pri f = 3, ne C_V pri f = 3.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz3-dvoatomni
besedilo: »To je $\tfrac{5}{2}R$: velja za $C_V$ dvoatomnega plina ali za $C_p$ enoatomnega; enoatomni plin ima le $3$ prostostne stopnje.« -/
theorem kviz3_dvo : |5 / 2 * R - 20.8| < 0.05 ∧ CV 5 = 5 / 2 * R ∧ Cp 3 = 5 / 2 * R ∧ CV 3 ≠ 5 / 2 * R := by
  refine ⟨by norm_num [abs_lt, R], rfl, by unfold Cp CV; ring, by norm_num [CV, R]⟩
/-- Vprašanje 3, napačna pot 8,31: to je C_p − C_V.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz3-razlika
besedilo: »To je $R$, razlika $C_p - C_V$ po Mayerjevi enačbi, ne sama $C_V$.« -/
theorem kviz3_razlika : |R - 8.31| < 0.005 ∧ (∀ f, Cp f - CV f = R) ∧ CV 3 ≠ R := by
  refine ⟨by norm_num [abs_lt, R], fun f => by unfold Cp; ring, by norm_num [CV, R]⟩
/-- Vprašanje 3.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz3-izid
besedilo: »$C_V = \tfrac{3}{2}R = 1{,}5 \cdot 8{,}314\,\mathrm{J/(mol\,K)} \approx 12{,}5\,\mathrm{J/(mol\,K)}$. $20{,}8$ velja za $C_p$ enoatomnega ali $C_V$ dvoatomnega plina.« -/
theorem kviz3_izid (n T : ℝ) (hn : n ≠ 0) : 1 / n * deriv (toplotaV (Wn 3 n) T) T = 3 / 2 * R ∧ 3 / 2 * R = 1.5 * 8.314 ∧
    |3 / 2 * R - 12.5| < 0.05 ∧ |Cp 3 - 20.8| < 0.05 ∧ |CV 5 - 20.8| < 0.05 := by
  refine ⟨(cv_iz_energije 3 n T hn).1, by norm_num [R], ?_, ?_, ?_⟩ <;> norm_num [abs_lt, R, CV, Cp]
example := kviz3_izid 1 300 one_ne_zero
/-- Vprašanje 4, napačna pot 4,7 (stopinje Celzija) ni pravi faktor tlaka.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz4-celzij
besedilo: »To je $127/27$: temperaturi v stopinjah Celzija; plinska enačba zahteva kelvine.« -/
theorem kviz4_celzij (p₁ p₂ V n : ℝ) (hV : 0 < V) (hp : 0 < p₁) (a : Plin p₁ V n (K 27)) (b : Plin p₂ V n (K 127)) :
    |(127 / 27 : ℝ) - 4.7| < 0.05 ∧ p₂ / p₁ = K 127 / K 27 ∧ p₂ / p₁ ≠ 127 / 27 := by
  have h := napaka_celzij p₁ p₂ V n hV hp a b
  exact ⟨by norm_num [abs_lt], by rw [h.1]; norm_num [K], by rw [h.1]; norm_num⟩
example := kviz4_celzij (R * K 27) (R * K 127) 1 1 one_pos (by have := R_poz; unfold K; positivity) (by unfold Plin; ring) (by unfold Plin; ring)
/-- Vprašanje 4, napačna pot 1,15: razmerje efektivnih hitrosti, ne tlakov; razmerje tlakov je njegov kvadrat.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz4-koren
besedilo: »To je $\sqrt{T_2/T_1}$, za kolikor naraste efektivna hitrost molekul; tlak je sorazmeren z $\langle v^2\rangle$, torej s $T$.« -/
theorem kviz4_koren (M p₁ p₂ V n : ℝ) (hM : 0 < M) (hV : 0 < V) (hp : 0 < p₁) (a : Plin p₁ V n (K 27)) (b : Plin p₂ V n (K 127)) :
    vef M (K 127) / vef M (K 27) = √(K 127 / K 27) ∧ |√(K 127 / K 27) - 1.15| < 0.005 ∧ p₂ / p₁ = K 127 / K 27 ∧
      p₂ / p₁ = (vef M (K 127) / vef M (K 27)) ^ 2 ∧ p₂ / p₁ ≠ √(K 127 / K 27) := by
  have k1 : 0 < K 27 := by norm_num [K]
  have k2 : 0 < K 127 := by norm_num [K]
  have m : |√(K 127 / K 27) - 1.15| < 0.005 := koren_meja _ _ (by norm_num) (by norm_num) (by norm_num [K]) (by norm_num [K])
  have q := (kviz4_celzij p₁ p₂ V n hV hp a b).2.1
  have e : vef M (K 127) / vef M (K 27) = √(K 127 / K 27) := by
    have := vef_k M (K 27) (K 127 / K 27) (by positivity)
    rw [div_mul_cancel₀ _ k1.ne'] at this
    rw [this, mul_div_cancel_right₀ _ (vef_poz M _ hM k1).ne']
  refine ⟨e, m, q, by rw [e, sq_sqrt (by positivity), q], fun h => ?_⟩
  · rw [q] at h; rw [← h] at m; norm_num [abs_lt, K] at m
example := kviz4_koren 0.028 (R * K 27) (R * K 127) 1 1 (by norm_num) one_pos (by have := R_poz; unfold K; positivity)
  (by unfold Plin; ring) (by unfold Plin; ring)
/-- Vprašanje 4.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz4-izid
besedilo: »Pri stalni prostornini je $p \propto T$ v kelvinih: $400{,}15/300{,}15 \approx 1{,}33$. Faktor $4{,}7$ dobiš, če napačno deliš temperaturi v stopinjah Celzija.« -/
theorem kviz4_izid (p₁ p₂ V n : ℝ) (hV : 0 < V) (hp : 0 < p₁) (a : Plin p₁ V n (K 27)) (b : Plin p₂ V n (K 127)) :
    p₂ / p₁ = 400.15 / 300.15 ∧ |p₂ / p₁ - 1.33| < 0.005 ∧ |(127 / 27 : ℝ) - 4.7| < 0.05 := by
  have h := (napaka_celzij p₁ p₂ V n hV hp a b).1
  exact ⟨h, by rw [h]; norm_num [abs_lt], by norm_num [abs_lt]⟩
example := kviz4_izid (R * K 27) (R * K 127) 1 1 one_pos (by have := R_poz; unfold K; positivity) (by unfold Plin; ring) (by unfold Plin; ring)
/-- Vprašanje 5, napačna pot: W_n je pri isti T sorazmerna z n in odvisna od f, zato temperatura sama ne določi celotne energije.
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz5-celotna
besedilo: »Notranja energija $W_n = \tfrac{f}{2}nRT$ je odvisna tudi od množine plina in prostostnih stopenj; temperatura je mera na eno molekulo.« -/
theorem kviz5_celotna (n T : ℝ) (hn : 0 < n) (hT : 0 < T) : (∀ f k, Wn f (k * n) T = k * Wn f n T) ∧ Wn 3 n T < Wn 5 n T ∧
    Wn 5 n T < Wn 5 (2 * n) T := by
  have := R_poz
  have : 0 < n * R * T := by positivity
  refine ⟨fun f k => by unfold Wn; ring, ?_, ?_⟩ <;> unfold Wn <;> nlinarith
example := kviz5_celotna 1 300 one_pos (by norm_num)
/-- Vprašanje 5: ⟨W_k⟩ je pri isti temperaturi ista za poljubna vzorca (različno število molekul, različni molekuli).
trditev: UNI-ULFKKT-FIZ/idealni-plin-in-kineticna-teorija#kviz5-izid
besedilo: »$\langle W_k\rangle = \tfrac{3}{2}k_BT$: absolutna temperatura je mera za povprečno translacijsko kinetično energijo ene molekule, ne glede na to, koliko je plina.« -/
theorem kviz5_izid {N N' : ℕ} {m l p V m' l' p' V' T : ℝ} {vx vy vz : Fin N → ℝ} {wx wy wz : Fin N' → ℝ}
    (h : Kocka m l vx vy vz p V) (hT : p * V = N * kB * T) (h' : Kocka m' l' wx wy wz p' V') (hT' : p' * V' = N' * kB * T) :
    povp (fun i => 1 / 2 * m * kv vx vy vz i) = 3 / 2 * kB * T ∧ povp (fun i => 1 / 2 * m' * kv wx wy wz i) = 3 / 2 * kB * T :=
  ⟨temp h hT, temp h' hT'⟩
example := kviz5_izid dve dve_T tezja dve_T

end Evklid.Lekcije.UNI_ULFKKT_FIZ.IdealniPlinInKineticnaTeorija
