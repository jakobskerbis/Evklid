/-
vir: content/lessons/UNI-ULFKKT-KEMIJA/termokemija.md
sha256: 90fa48d9533870053e862036b1e09bd5f4353118abcb430b2f95c3b72645cca1
Model: energije so realna števila v kJ oziroma J (kakor v citirani vrstici), množine v mol, mase v g, temperature v K; `R` = 8,314 J/(mol K), v kJ je R/1000.
Reakcija je predznačena preslikava r snovi v koeficiente (produkti +, reaktanti −); H je molska entalpija snovi v danem stanju (entalpija je funkcija stanja, to je predpostavka modela),
reakcijska entalpija `rH H r` = Σ r_i H_i. Tvorbena entalpija `fH H s` je H snovi brez H elementov (grafit, H₂, O₂, Ca), iz katerih je sestavljena; `Tabela H` pravi, da so
tvorbene entalpije tiste iz preglednice lekcije (metan in etanol iz preglednice). Od neznanih absolutnih vrednosti H izidi niso odvisni: velja za vsak H, ki ustreza preglednici.
Prvi zakon ΔU = q + w in volumsko delo w = −pΔV sta predpostavki (`StalniTlak`), H = U + pV. Reakcija v kalorimetru odda natanko toploto, ki jo sprejme raztopina ali kalorimeter (izolirana posoda).
»≈« in zaokrožen »=« sta dokazana z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: prvi zakon in q = mc_pΔT kot naravna zakona; definicije standardnega stanja, tvorbene entalpije in entalpije kot vrstice; izmerjene vrednosti v preglednicah;
taljenje ledu in poškodba; pojasnila odstopanja pri nevtralizaciji; spontanost in ΔG; vzroki različnih veznih entalpij; varnost, DSC, zgodbe, risba, simboli, besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_KEMIJA.Termokemija

/-! ## Reakcije in entalpije -/

/-- Splošna plinska konstanta v J/(mol K). -/
noncomputable def R : ℝ := 8.314
/-- Reakcijska entalpija: vsota koeficient krat molska entalpija. -/
noncomputable def rH {ι : Type} [Fintype ι] (H r : ι → ℝ) : ℝ := ∑ i, r i * H i

/-- Snovi iz lekcije z agregatnim stanjem; C je grafit. -/
inductive S
  | C | H2 | O2 | Ca | CH4 | CO2 | CO | H2Ol | H2Og | EtOH | Glu | CaCO3 | CaO
  deriving DecidableEq
instance : Fintype S := ⟨{.C, .H2, .O2, .Ca, .CH4, .CO2, .CO, .H2Ol, .H2Og, .EtOH, .Glu, .CaCO3, .CaO}, by intro x; cases x <;> decide⟩

/-- Število atomov C, H, O, Ca v enoti snovi. -/
noncomputable def at' : S → Fin 4 → ℝ
  | .C => ![1, 0, 0, 0] | .H2 => ![0, 2, 0, 0] | .O2 => ![0, 0, 2, 0] | .Ca => ![0, 0, 0, 1] | .CH4 => ![1, 4, 0, 0] | .CO2 => ![1, 0, 2, 0]
  | .CO => ![1, 0, 1, 0] | .H2Ol => ![0, 2, 1, 0] | .H2Og => ![0, 2, 1, 0] | .EtOH => ![2, 6, 1, 0] | .Glu => ![6, 12, 6, 0]
  | .CaCO3 => ![1, 0, 3, 1] | .CaO => ![0, 0, 1, 1]
/-- 1 za pline, 0 za trdne snovi in tekočine. -/
noncomputable def plin : S → ℝ
  | .H2 => 1 | .O2 => 1 | .CH4 => 1 | .CO2 => 1 | .CO => 1 | .H2Og => 1 | _ => 0
/-- Tvorbene entalpije iz preglednice lekcije (kJ/mol); elementi v standardnem stanju imajo 0. -/
noncomputable def tf : S → ℝ
  | .CH4 => -74.8 | .CO2 => -393.5 | .CO => -110.5 | .H2Ol => -285.8 | .H2Og => -241.8 | .EtOH => -277.7 | .Glu => -1273.3
  | .CaCO3 => -1206.9 | .CaO => -635.1 | _ => 0
/-- Enačba je urejena: vsota atomov vsakega elementa s predznačenimi koeficienti je 0. -/
def Urejena (r : S → ℝ) : Prop := ∀ k, ∑ i, r i * at' i k = 0
/-- Molska entalpija elementov v standardnem stanju, preračunana na atom. -/
noncomputable def elem (H : S → ℝ) : Fin 4 → ℝ := ![H .C, H .H2 / 2, H .O2 / 2, H .Ca]
/-- Tvorbena entalpija: H snovi minus H elementov, iz katerih nastane. -/
noncomputable def fH (H : S → ℝ) (s : S) : ℝ := H s - ∑ k, at' s k * elem H k
/-- Molske entalpije H se ujemajo s preglednico tvorbenih entalpij. -/
def Tabela (H : S → ℝ) : Prop := ∀ s, fH H s = tf s

/-- Sežig metana do tekoče vode. -/
noncomputable def metan : S → ℝ | .CH4 => -1 | .O2 => -2 | .CO2 => 1 | .H2Ol => 2 | _ => 0
/-- Sežig metana do vodne pare. -/
noncomputable def metanPara : S → ℝ | .CH4 => -1 | .O2 => -2 | .CO2 => 1 | .H2Og => 2 | _ => 0
/-- Nastanek tekoče vode iz elementov (sežig vodika). -/
noncomputable def voda : S → ℝ | .H2 => -1 | .O2 => -(1 / 2) | .H2Ol => 1 | _ => 0
/-- Izparevanje vode. -/
noncomputable def izpar : S → ℝ | .H2Ol => -1 | .H2Og => 1 | _ => 0
/-- Reakcija (a): C + O₂ → CO₂. -/
noncomputable def ra : S → ℝ | .C => -1 | .O2 => -1 | .CO2 => 1 | _ => 0
/-- Reakcija (b): CO + ½ O₂ → CO₂. -/
noncomputable def rb : S → ℝ | .CO => -1 | .O2 => -(1 / 2) | .CO2 => 1 | _ => 0
/-- Nastanek CO: C + ½ O₂ → CO. -/
noncomputable def rCO : S → ℝ | .C => -1 | .O2 => -(1 / 2) | .CO => 1 | _ => 0
/-- Sežig etanola. -/
noncomputable def etanol : S → ℝ | .EtOH => -1 | .O2 => -3 | .CO2 => 2 | .H2Ol => 3 | _ => 0
/-- Oksidacija glukoze do tekoče vode. -/
noncomputable def glukoza : S → ℝ | .Glu => -1 | .O2 => -6 | .CO2 => 6 | .H2Ol => 6 | _ => 0
/-- Oksidacija glukoze do vodne pare. -/
noncomputable def glukozaPara : S → ℝ | .Glu => -1 | .O2 => -6 | .CO2 => 6 | .H2Og => 6 | _ => 0
/-- Nastanek metana iz elementov. -/
noncomputable def nastanekCH4 : S → ℝ | .C => -1 | .H2 => -2 | .CH4 => 1 | _ => 0
/-- Razkroj apnenca. -/
noncomputable def apno : S → ℝ | .CaCO3 => -1 | .CaO => 1 | .CO2 => 1 | _ => 0

/-- pomozno -/
theorem vsotaS (f : S → ℝ) : ∑ i, f i = f .C + f .H2 + f .O2 + f .Ca + f .CH4 + f .CO2 + f .CO + f .H2Ol + f .H2Og + f .EtOH + f .Glu + f .CaCO3 + f .CaO := by
  change ∑ i ∈ ({.C, .H2, .O2, .Ca, .CH4, .CO2, .CO, .H2Ol, .H2Og, .EtOH, .Glu, .CaCO3, .CaO} : Finset S), f i = _
  simp; ring
/-- pomozno -/
theorem rH_vsota {ι κ : Type} [Fintype ι] (J : Finset κ) (c : κ → ℝ) (r : κ → ι → ℝ) (H : ι → ℝ) :
    rH H (fun i => ∑ j ∈ J, c j * r j i) = ∑ j ∈ J, c j * rH H (r j) := by
  unfold rH; simp only [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by ring
/-- pomozno -/
theorem rH_tvorbene {ι κ : Type} [Fintype ι] [Fintype κ] (a : ι → κ → ℝ) (E : κ → ℝ) (H r : ι → ℝ) (h : ∀ k, ∑ i, r i * a i k = 0) :
    rH H r = ∑ i, r i * (H i - ∑ k, a i k * E k) := by
  have : ∑ i, r i * ∑ k, a i k * E k = 0 := by
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [show ∑ i, r i * (a i k * E k) = (∑ i, r i * a i k) * E k by rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun i _ => by ring, h k, zero_mul]
  simp only [mul_sub, Finset.sum_sub_distrib]
  rw [this, sub_zero]; rfl
/-- pomozno -/
theorem iz_tabele {H r : S → ℝ} (h : Tabela H) (hr : Urejena r) : rH H r = rH tf r := by
  rw [rH_tvorbene at' (elem H) H r hr]; exact Finset.sum_congr rfl fun i _ => by rw [← h i]; rfl
/-- pomozno -/
theorem tabela_tf : Tabela tf := by
  intro s; have : elem tf = 0 := by ext k; fin_cases k <;> norm_num [elem, tf]
  simp [fH, this]
/-- pomozno -/
theorem ur_metan : Urejena metan ∧ Urejena metanPara ∧ Urejena voda ∧ Urejena izpar := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro k <;> fin_cases k <;> simp [vsotaS, at', metan, metanPara, voda, izpar] <;> norm_num
/-- pomozno -/
theorem ur_ogljik : Urejena ra ∧ Urejena rb ∧ Urejena rCO ∧ Urejena nastanekCH4 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro k <;> fin_cases k <;> simp [vsotaS, at', ra, rb, rCO, nastanekCH4] <;> norm_num
/-- pomozno -/
theorem ur_ostalo : Urejena etanol ∧ Urejena glukoza ∧ Urejena glukozaPara ∧ Urejena apno := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro k <;> fin_cases k <;> simp [vsotaS, at', etanol, glukoza, glukozaPara, apno] <;> norm_num
/-- pomozno -/
theorem vrednosti {H : S → ℝ} (h : Tabela H) : rH H metan = -890.3 ∧ rH H metanPara = -802.3 ∧ rH H glukoza = -2802.5 ∧ rH H glukozaPara = -2538.5 ∧
    rH H apno = 178.3 ∧ rH H izpar = 44 ∧ rH H voda = -285.8 := by
  rw [iz_tabele h ur_metan.1, iz_tabele h ur_metan.2.1, iz_tabele h ur_ostalo.2.1, iz_tabele h ur_ostalo.2.2.1, iz_tabele h ur_ostalo.2.2.2,
    iz_tabele h ur_metan.2.2.2, iz_tabele h ur_metan.2.2.1]
  simp only [rH, vsotaS, metan, metanPara, glukoza, glukozaPara, apno, izpar, voda, tf]; norm_num

/-! ## Razlaga 1 do 3: prvi zakon in entalpija -/

/-- Zaprt sistem pri stalnem tlaku p, enakem zunanjemu, samo volumsko delo: prvi zakon in w = −pΔV. -/
structure StalniTlak (U₁ U₂ p V₁ V₂ q w : ℝ) : Prop where
  prvi : U₂ - U₁ = q + w
  delo : w = -p * (V₂ - V₁)
/-- pomozno -/
theorem dH_q {U₁ U₂ p V₁ V₂ q w : ℝ} (h : StalniTlak U₁ U₂ p V₁ V₂ q w) : (U₂ + p * V₂) - (U₁ + p * V₁) = q := by
  have := h.prvi; rw [h.delo] at this; linarith
/-- pomozno -/
theorem tlak_prica : StalniTlak 0 (-3) 1 1 2 (-2) (-1) := ⟨by norm_num, by norm_num⟩

/-- Razlaga 2, posledica: prvi zakon ΔU = q + w, volumsko delo w = −p_zun ΔV, stalna prostornina.
trditev: UNI-ULFKKT-KEMIJA/termokemija#stalna-prostornina
besedilo: »če sistem opravlja le volumsko delo $w = -p_\text{zun}\,\Delta V$ in je prostornina stalna, je $\Delta V = 0$, torej $w = 0$ in $\Delta U = q_V$« -/
theorem stalna_prostornina (U₁ U₂ p V₁ V₂ q w : ℝ) (h : U₂ - U₁ = q + w) (hw : w = -p * (V₂ - V₁)) (hV : V₂ = V₁) :
    V₂ - V₁ = 0 ∧ w = 0 ∧ U₂ - U₁ = q := by
  have : w = 0 := by rw [hw, hV]; ring
  exact ⟨by rw [hV]; ring, this, by rw [h, this, add_zero]⟩
example := stalna_prostornina 0 1 1 1 1 1 0 (by norm_num) (by norm_num) rfl
/-- Razlaga 3: X so stanja, U, p, V funkcije stanja; vrednost H = U + pV je določena s stanjem (enaka stanja, enak H), njena sprememba po poti je le razlika med koncem in začetkom.
trditev: UNI-ULFKKT-KEMIJA/termokemija#entalpija-stanje
besedilo: »**3. Entalpija.** Večina reakcij v laboratoriju in v naravi poteka pri **stalnem tlaku** (odprta posoda, celica). Tam je primerna funkcija **entalpija**, definirana kot $H = U + pV$. Ker so $U$, $p$ in $V$ funkcije stanja, je tudi $H$ funkcija stanja.« -/
theorem entalpija_stanje {X : Type} (U p V H : X → ℝ) (hH : ∀ x, H x = U x + p x * V x) :
    (∀ x y, U x = U y → p x = p y → V x = V y → H x = H y) ∧
    ∀ (σ τ : ℕ → X) (k m : ℕ), σ 0 = τ 0 → σ k = τ m → ∑ i ∈ Finset.range k, (H (σ (i + 1)) - H (σ i)) = ∑ i ∈ Finset.range m, (H (τ (i + 1)) - H (τ i)) := by
  refine ⟨fun x y a b c => by rw [hH, hH, a, b, c], fun σ τ k m h0 h1 => ?_⟩
  rw [Finset.sum_range_sub fun i => H (σ i), Finset.sum_range_sub fun i => H (τ i), h0, h1]
example := (entalpija_stanje (fun x : ℝ => x) (fun _ => 1) (fun x => x) (fun x => x + 1 * x) (fun _ => rfl)).2 (fun i => i) (fun i => 2 * i) 2 1 (by norm_num) (by norm_num)
/-- Razlaga 3, izrek: zaprt sistem, samo volumsko delo, stalen tlak (`StalniTlak`); H = U + pV.
trditev: UNI-ULFKKT-KEMIJA/termokemija#izrek-entalpija
besedilo: »$$\Delta H = q_p.$$« -/
theorem izrek_entalpija (U₁ U₂ p V₁ V₂ q w : ℝ) (h : StalniTlak U₁ U₂ p V₁ V₂ q w) : (U₂ + p * V₂) - (U₁ + p * V₁) = q := dH_q h
example := izrek_entalpija _ _ _ _ _ _ _ tlak_prica
/-- Razlaga 3, dokaz po korakih.
trditev: UNI-ULFKKT-KEMIJA/termokemija#dokaz-entalpija
besedilo: »Pri stalnem $p$ je $\Delta H = \Delta U + \Delta(pV) = \Delta U + p\,\Delta V$. Po prvem zakonu je $\Delta U = q_p + w = q_p - p\,\Delta V$, zato $\Delta H = q_p - p\,\Delta V + p\,\Delta V = q_p$. $\square$« -/
theorem dokaz_entalpija (U₁ U₂ p V₁ V₂ q w : ℝ) (h : StalniTlak U₁ U₂ p V₁ V₂ q w) :
    (U₂ + p * V₂) - (U₁ + p * V₁) = (U₂ - U₁) + (p * V₂ - p * V₁) ∧ (U₂ - U₁) + (p * V₂ - p * V₁) = (U₂ - U₁) + p * (V₂ - V₁) ∧
    U₂ - U₁ = q + w ∧ q + w = q - p * (V₂ - V₁) ∧ (U₂ + p * V₂) - (U₁ + p * V₁) = q - p * (V₂ - V₁) + p * (V₂ - V₁) ∧
    q - p * (V₂ - V₁) + p * (V₂ - V₁) = q := by
  have := dH_q h
  exact ⟨by ring, by ring, h.prvi, by rw [h.delo]; ring, by linarith, by ring⟩
example := dokaz_entalpija _ _ _ _ _ _ _ tlak_prica
/-- Razlaga 3: pri stalnem tlaku ΔH < 0 natanko tedaj, ko je prejeta toplota negativna (sistem toploto odda).
trditev: UNI-ULFKKT-KEMIJA/termokemija#eksotermna
besedilo: »$\Delta H < 0$: **eksotermna** reakcija, sistem oddaja toploto« -/
theorem eksotermna (U₁ U₂ p V₁ V₂ q w : ℝ) (h : StalniTlak U₁ U₂ p V₁ V₂ q w) : (U₂ + p * V₂) - (U₁ + p * V₁) < 0 ↔ q < 0 := by rw [dH_q h]
example := eksotermna _ _ _ _ _ _ _ tlak_prica
/-- Razlaga 3: ΔH > 0 natanko tedaj, ko sistem toploto prejme; razkroj apnenca ima po preglednici ΔH = +178,3 kJ/mol > 0.
trditev: UNI-ULFKKT-KEMIJA/termokemija#endotermna
besedilo: »$\Delta H > 0$: **endotermna** reakcija, sistem toploto prejema (razkroj apnenca« -/
theorem endotermna (U₁ U₂ p V₁ V₂ q w : ℝ) (h : StalniTlak U₁ U₂ p V₁ V₂ q w) (H : S → ℝ) (hH : Tabela H) :
    (0 < (U₂ + p * V₂) - (U₁ + p * V₁) ↔ 0 < q) ∧ 0 < rH H apno := by rw [dH_q h, (vrednosti hH).2.2.2.2.1]; norm_num
example := endotermna _ _ _ _ _ _ _ tlak_prica tf tabela_tf

/-! ## Razlaga 4 do 7: Hessov zakon in tvorbene entalpije -/

/-- Razlaga 4: enačba je urejena, reakcijska entalpija sledi iz tvorbenih entalpij preglednice.
trditev: UNI-ULFKKT-KEMIJA/termokemija#metan-enacba
besedilo: »$$\mathrm{CH_4(g) + 2\,O_2(g) \longrightarrow CO_2(g) + 2\,H_2O(l)}, \qquad \Delta_\mathrm{r}H^\circ = -890{,}3\,\mathrm{kJ/mol}.$$« -/
theorem metan_enacba (H : S → ℝ) (h : Tabela H) : Urejena metan ∧ rH H metan = -890.3 := ⟨ur_metan.1, (vrednosti h).1⟩
example := metan_enacba tf tabela_tf
/-- Razlaga 4: vsi koeficienti, pomnoženi s c.
trditev: UNI-ULFKKT-KEMIJA/termokemija#veckratnik
besedilo: »če enačbo pomnožimo s faktorjem, se $\Delta H$ pomnoži z istim faktorjem,« -/
theorem veckratnik {ι : Type} [Fintype ι] (H r : ι → ℝ) (c : ℝ) : rH H (fun i => c * r i) = c * rH H r := by
  unfold rH; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by ring
/-- Razlaga 4: obrnjena reakcija ima nasprotne koeficiente.
trditev: UNI-ULFKKT-KEMIJA/termokemija#obrnjena
besedilo: »obrnjena reakcija ima nasprotni predznak $\Delta H$,« -/
theorem obrnjena {ι : Type} [Fintype ι] (H r : ι → ℝ) : rH H (fun i => -r i) = -rH H r := by
  unfold rH; rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun i _ => by ring
/-- Razlaga 4: razlika tvorbenih entalpij vodne pare in tekoče vode je izparilna entalpija 44 kJ/mol.
trditev: UNI-ULFKKT-KEMIJA/termokemija#agregatno-stanje
besedilo: »agregatno stanje je pomembno: $\Delta H$ za nastanek $\mathrm{H_2O(l)}$ in $\mathrm{H_2O(g)}$ se razlikujeta za izparilno entalpijo ($44\,\mathrm{kJ/mol}$ pri $25\,^\circ\mathrm{C}$).« -/
theorem agregatno_stanje (H : S → ℝ) (h : Tabela H) : fH H .H2Og - fH H .H2Ol = 44 ∧ fH H .H2Og - fH H .H2Ol = rH H izpar := by
  rw [(vrednosti h).2.2.2.2.2.1, h, h]; norm_num [tf]
example := agregatno_stanje tf tabela_tf
/-- Razlaga 4: zreagira n mol snovi s koeficientom ν > 0, obseg reakcije je ξ (n = νξ, ξ ≥ 0); velikost toplote |ξ·ΔH|.
trditev: UNI-ULFKKT-KEMIJA/termokemija#toplota-mnozina
besedilo: »Toplota pri dani množini snovi: $q = n \cdot \dfrac{|\Delta_\mathrm{r}H|}{\nu}$« -/
theorem toplota_mnozina (n ν ξ dH : ℝ) (hν : 0 < ν) (hξ : 0 ≤ ξ) (h : n = ν * ξ) : |ξ * dH| = n * (|dH| / ν) := by
  rw [abs_mul, abs_of_nonneg hξ, h]; field_simp
example := toplota_mnozina 2 2 1 (-3) two_pos one_pos.le (by norm_num)

/-- Razlaga 6, Hessov zakon: enačba r je algebrska vsota enačb stopenj r_j (j ∈ J) pri istih H.
trditev: UNI-ULFKKT-KEMIJA/termokemija#hess
besedilo: »$$\Delta H_\text{celotna} = \Delta H_1 + \Delta H_2 + \dots$$« -/
theorem hess {ι κ : Type} [Fintype ι] (J : Finset κ) (rj : κ → ι → ℝ) (r H : ι → ℝ) (h : ∀ i, r i = ∑ j ∈ J, rj j i) :
    rH H r = ∑ j ∈ J, rH H (rj j) := by
  have := rH_vsota J (fun _ => 1) rj H
  simp only [one_mul] at this
  rw [← this]; congr 1; exact funext h
/-- pomozno -/
theorem hess_prica (i : S) : ra i = ∑ j ∈ (Finset.univ : Finset (Fin 2)), (![rCO, rb] : Fin 2 → S → ℝ) j i := by
  rw [Fin.sum_univ_two]; cases i <;> norm_num [ra, rCO, rb]
example := hess (Finset.univ) (![rCO, rb] : Fin 2 → S → ℝ) ra tf hess_prica
/-- Razlaga 6, dokaz: X so stanja, H funkcija stanja, pot σ od σ 0 = Z do σ k = K; vsota sprememb stopenj je teleskopska.
trditev: UNI-ULFKKT-KEMIJA/termokemija#hess-dokaz
besedilo: »Ker je $H$ funkcija stanja, je $\Delta H_i = H(S_i) - H(S_{i-1})$; vsota je teleskopska: $\sum_i \Delta H_i = H(K) - H(Z) = \Delta H_\text{celotna}$« -/
theorem hess_dokaz {X : Type} (H : X → ℝ) (σ : ℕ → X) (k : ℕ) (Z K : X) (h0 : σ 0 = Z) (hk : σ k = K) :
    ∑ i ∈ Finset.range k, (H (σ (i + 1)) - H (σ i)) = H K - H Z := by
  rw [Finset.sum_range_sub fun i => H (σ i), h0, hk]
example := hess_dokaz (fun x : ℕ => (x : ℝ)) (fun i => i) 2 0 2 rfl rfl
/-- Razlaga 6: seštevanje, odštevanje in množenje enačb se prenese na entalpije.
trditev: UNI-ULFKKT-KEMIJA/termokemija#enacbe-algebra
besedilo: »Termokemijske enačbe torej lahko seštevamo, odštevamo in množimo kot algebrske enačbe« -/
theorem enacbe_algebra {ι : Type} [Fintype ι] (H r s : ι → ℝ) (c : ℝ) : rH H (fun i => r i + s i) = rH H r + rH H s ∧
    rH H (fun i => r i - s i) = rH H r - rH H s ∧ rH H (fun i => c * r i) = c * rH H r := by
  refine ⟨?_, ?_, veckratnik H r c⟩ <;> unfold rH
  · rw [← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => by ring
  · rw [← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun i _ => by ring
/-- Premisli: poljubna razčlenitev oksidacije glukoze na stopnje r_j (j ∈ J) da skupaj −2802,5 kJ/mol.
trditev: UNI-ULFKKT-KEMIJA/termokemija#glukoza-v-celici
besedilo: »Ne. Začetek (glukoza in kisik) in konec ($\mathrm{CO_2}$ in tekoča voda) sta enaka, zato je tudi skupna $\Delta H$ enaka, $-2802{,}5\,\mathrm{kJ/mol}$« -/
theorem glukoza_v_celici {κ : Type} (J : Finset κ) (rj : κ → S → ℝ) (H : S → ℝ) (hH : Tabela H) (h : ∀ i, glukoza i = ∑ j ∈ J, rj j i) :
    ∑ j ∈ J, rH H (rj j) = -2802.5 := by rw [← hess J rj glukoza H h]; exact (vrednosti hH).2.2.1
example := glukoza_v_celici ({0} : Finset ℕ) (fun _ => glukoza) tf tabela_tf (fun i => by simp)
/-- Razlaga 7: enačba nastanka tekoče vode iz elementov je urejena, njena entalpija je tvorbena entalpija vode.
trditev: UNI-ULFKKT-KEMIJA/termokemija#tvorbena-voda
besedilo: »Za $\mathrm{H_2O(l)}$: $\mathrm{H_2(g) + \tfrac12\,O_2(g) \to H_2O(l)}$, $\Delta_\mathrm{f}H^\circ = -285{,}8\,\mathrm{kJ/mol}$« -/
theorem tvorbena_voda (H : S → ℝ) (h : Tabela H) : Urejena voda ∧ rH H voda = fH H .H2Ol ∧ fH H .H2Ol = -285.8 := by
  rw [(vrednosti h).2.2.2.2.2.2, h]; exact ⟨ur_metan.2.2.1, by norm_num [tf], by norm_num [tf]⟩
example := tvorbena_voda tf tabela_tf
/-- Razlaga 7: ν koeficienti produktov, μ koeficienti reaktantov, a i k število atomov elementa k v snovi i, E k entalpija elementa na atom; tvorbena entalpija snovi i je
H i − Σ_k a i k·E k. Za urejeno enačbo je reakcijska entalpija razlika obeh vsot.
trditev: UNI-ULFKKT-KEMIJA/termokemija#tvorbene-entalpije
besedilo: »$$\Delta_\mathrm{r}H^\circ = \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{produkti}) - \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{reaktanti}).$$« -/
theorem tvorbene_entalpije {ι κ : Type} [Fintype ι] [Fintype κ] (a : ι → κ → ℝ) (E : κ → ℝ) (H ν μ f : ι → ℝ) (hf : ∀ i, f i = H i - ∑ k, a i k * E k)
    (h : ∀ k, ∑ i, ν i * a i k = ∑ i, μ i * a i k) : ∑ i, ν i * H i - ∑ i, μ i * H i = ∑ i, ν i * f i - ∑ i, μ i * f i := by
  have := rH_tvorbene a E H (fun i => ν i - μ i) fun k => by simp only [sub_mul, Finset.sum_sub_distrib]; rw [h k, sub_self]
  simp only [rH, ← hf, sub_mul, Finset.sum_sub_distrib] at this; exact this
example := tvorbene_entalpije (fun (_ : Fin 2) (_ : Fin 1) => 1) (fun _ => 1) (![2, 3]) (![0, 1]) (![1, 0]) (![1, 2]) (by intro i; fin_cases i <;> norm_num) (by intro k; norm_num)
/-- Razlaga 7, izpeljava: razgradnja reaktantov v elemente (1) in sestava produktov iz istih elementov (2); vsoti elementov sta enaki, vsota obeh stopenj je reakcijska entalpija.
trditev: UNI-ULFKKT-KEMIJA/termokemija#tvorbene-izpeljava
besedilo: »*Izpeljava.* Reakcijo v mislih izvedemo v dveh stopnjah: (1) reaktante razgradimo v elemente v standardnem stanju, kar je obrat njihovega nastanka, $\Delta H_1 = -\sum \nu\,\Delta_\mathrm{f}H^\circ(\text{reaktanti})$; (2) iz istih elementov sestavimo produkte, $\Delta H_2 = +\sum \nu\,\Delta_\mathrm{f}H^\circ(\text{produkti})$. Elementi se ohranijo, zato je to res pot od reaktantov do produktov, in po Hessovem zakonu je $\Delta_\mathrm{r}H^\circ = \Delta H_1 + \Delta H_2$.« -/
theorem tvorbene_izpeljava {ι κ : Type} [Fintype ι] [Fintype κ] (a : ι → κ → ℝ) (E : κ → ℝ) (H ν μ f : ι → ℝ) (dH₁ dH₂ : ℝ) (hf : ∀ i, f i = H i - ∑ k, a i k * E k)
    (h : ∀ k, ∑ i, ν i * a i k = ∑ i, μ i * a i k) (h1 : dH₁ = ∑ i, μ i * ∑ k, a i k * E k - ∑ i, μ i * H i) (h2 : dH₂ = ∑ i, ν i * H i - ∑ i, ν i * ∑ k, a i k * E k) :
    dH₁ = -∑ i, μ i * f i ∧ dH₂ = ∑ i, ν i * f i ∧ ∑ i, ν i * H i - ∑ i, μ i * H i = dH₁ + dH₂ := by
  have e := tvorbene_entalpije a E H ν μ f hf h
  have p1 : dH₁ = -∑ i, μ i * f i := by rw [h1]; simp only [hf, mul_sub, Finset.sum_sub_distrib]; ring
  have p2 : dH₂ = ∑ i, ν i * f i := by rw [h2]; simp only [hf, mul_sub, Finset.sum_sub_distrib]
  exact ⟨p1, p2, by rw [e, p1, p2]; ring⟩
example := tvorbene_izpeljava (fun (_ : Fin 2) (_ : Fin 1) => 1) (fun _ => 1) (![2, 3]) (![0, 1]) (![1, 0]) (![1, 2]) _ _ (by intro i; fin_cases i <;> norm_num) (by intro k; norm_num) rfl rfl

/-! ## Razlaga 8 in 9 -/

/-- Razlaga 8: izolirana posoda, reakcija odda n·ΔH, raztopina sprejme q, skupaj 0; če se raztopina segreje (m, c_p > 0), je ΔH negativen.
trditev: UNI-ULFKKT-KEMIJA/termokemija#kalorimeter
besedilo: »Če reakcija toploto sprosti, se raztopina segreje, zato je $\Delta H$ reakcije $-q/n$, kjer je $n$ množina zreagirane snovi« -/
theorem kalorimeter (n dH q m cp dT : ℝ) (hn : 0 < n) (h : n * dH + q = 0) (hq : q = m * cp * dT) (hm : 0 < m) (hc : 0 < cp) :
    dH = -q / n ∧ (0 < dT ↔ dH < 0) := by
  have e : dH = -q / n := by rw [eq_div_iff hn.ne']; linarith
  refine ⟨e, ?_⟩
  have hp : 0 < m * cp := mul_pos hm hc
  rw [e, div_lt_iff₀ hn, zero_mul, neg_lt_zero, hq, mul_pos_iff_of_pos_left hp]
example := kalorimeter 1 (-1) 1 1 1 1 one_pos (by norm_num) (by norm_num) one_pos one_pos
/-- Razlaga 9: H = U + pV v začetnem in končnem stanju.
trditev: UNI-ULFKKT-KEMIJA/termokemija#entalpija-energija
besedilo: »Razlika izhaja iz dela razpenjanja plinov: $\Delta H = \Delta U + \Delta(pV)$« -/
theorem entalpija_energija (U₁ U₂ p₁ p₂ V₁ V₂ H₁ H₂ : ℝ) (h1 : H₁ = U₁ + p₁ * V₁) (h2 : H₂ = U₂ + p₂ * V₂) :
    H₂ - H₁ = (U₂ - U₁) + (p₂ * V₂ - p₁ * V₁) := by rw [h1, h2]; ring
example := entalpija_energija 0 1 1 1 1 1 1 2 (by norm_num) (by norm_num)
/-- Razlaga 9: isti T, idealni plini (p·V plinov = nRT), prostornina kondenziranih faz zanemarjena: V je prostornina plinov.
trditev: UNI-ULFKKT-KEMIJA/termokemija#plini-entalpija
besedilo: »$$\Delta H = \Delta U + \Delta n_\mathrm{g}\,RT,$$« -/
theorem plini_entalpija (U₁ U₂ p₁ p₂ V₁ V₂ n₁ n₂ T : ℝ) (h1 : p₁ * V₁ = n₁ * R * T) (h2 : p₂ * V₂ = n₂ * R * T) :
    (U₂ + p₂ * V₂) - (U₁ + p₁ * V₁) = (U₂ - U₁) + (n₂ - n₁) * R * T := by rw [h1, h2]; ring
example := plini_entalpija 0 1 R (2 * R) 1 1 1 2 1 (by ring) (by ring)
/-- Razlaga 9, izpeljava: sprememba pV plinov; RT pri 298 K v kJ/mol.
trditev: UNI-ULFKKT-KEMIJA/termokemija#plini-izpeljava
besedilo: »za pline je $pV = n_\mathrm{g}RT$, zato pri stalni $T$ velja $\Delta(pV) = \Delta n_\mathrm{g}\,RT$. Pri $298\,\mathrm{K}$ je $RT = 2{,}48\,\mathrm{kJ/mol}$« -/
theorem plini_izpeljava (p₁ p₂ V₁ V₂ n₁ n₂ T : ℝ) (h1 : p₁ * V₁ = n₁ * R * T) (h2 : p₂ * V₂ = n₂ * R * T) :
    p₂ * V₂ - p₁ * V₁ = (n₂ - n₁) * R * T ∧ |R / 1000 * 298 - 2.48| ≤ 0.005 := ⟨by rw [h1, h2]; ring, by norm_num [R, abs_le]⟩
example := plini_izpeljava R (2 * R) 1 1 1 2 1 (by ring) (by ring)

/-! ## Primera 1 in 2 -/

/-- Primer 1, obrazca: m gramov metana (M > 0, m ≥ 0), koeficient 1; velikost toplote je n·|ΔH|.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p1-obrazca
besedilo: »$n = \dfrac{m}{M}$, $\quad q = n \cdot |\Delta_\mathrm{r}H^\circ|$ (koeficient metana je $1$)« -/
theorem p1_obrazca (m M n dH : ℝ) (hM : 0 < M) (hm : 0 ≤ m) (h : m = n * M) : n = m / M ∧ |n * dH| = n * |dH| := by
  have e : n = m / M := by rw [h]; field_simp
  exact ⟨e, by rw [abs_mul, abs_of_nonneg (by rw [e]; positivity)]⟩
example := p1_obrazca 2 1 2 (-1) one_pos two_pos.le (by norm_num)
/-- Primer 1, 1. korak: množina metana.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p1-mnozina
besedilo: »Entalpija je podana na mol, zato maso pretvorimo v množino: $n(\mathrm{CH_4}) = 8{,}00\,\mathrm{g} / 16{,}04\,\mathrm{g/mol} = 0{,}4988\,\mathrm{mol}$.« -/
theorem p1_mnozina (n : ℝ) (h : n * 16.04 = 8.00) : n = 8.00 / 16.04 ∧ |n - 0.4988| ≤ 0.00005 := by
  have : n = 8.00 / 16.04 := by rw [eq_div_iff (by norm_num)]; exact h
  rw [this]; norm_num [abs_le]
example := p1_mnozina (8.00 / 16.04) (by norm_num)
/-- Primer 1, 2. korak: entalpija sežiga n mol metana (iz tvorbenih entalpij preglednice −890,3 kJ/mol).
trditev: UNI-ULFKKT-KEMIJA/termokemija#p1-entalpija
besedilo: »Koeficient metana je $1$, zato: $\Delta H = 0{,}4988\,\mathrm{mol} \cdot (-890{,}3\,\mathrm{kJ/mol}) = -444\,\mathrm{kJ}$.« -/
theorem p1_entalpija (n : ℝ) (h : n * 16.04 = 8.00) (H : S → ℝ) (hH : Tabela H) : |n * rH H metan - (-444)| ≤ 0.5 ∧ |0.4988 * (-890.3) - (-444 : ℝ)| ≤ 0.5 := by
  rw [(p1_mnozina n h).1, (vrednosti hH).1]; norm_num [abs_le]
example := p1_entalpija (8.00 / 16.04) (by norm_num) tf tabela_tf

/-- Primer 2, 2. korak: obrat reakcije (b) da CO₂ → CO + ½ O₂ z entalpijo +283,0 kJ/mol.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p2-obrat
besedilo: »reakcijo (b) obrnemo, $\mathrm{CO_2(g) \to CO(g) + \tfrac12\,O_2(g)}$, $\Delta H = +283{,}0\,\mathrm{kJ/mol}$.« -/
theorem p2_obrat (H : S → ℝ) (h : rH H rb = -283.0) : -rb .CO2 = -1 ∧ -rb .CO = 1 ∧ -rb .O2 = 1 / 2 ∧ rH H (fun i => -rb i) = 283.0 := by
  rw [obrnjena, h]; norm_num [rb]
/-- pomozno -/
theorem tf_ab : rH tf ra = -393.5 ∧ rH tf rb = -283.0 := by simp only [rH, vsotaS, ra, rb, tf]; norm_num
example := p2_obrat tf tf_ab.2
/-- Primer 2, 3. korak: vsota reakcije (a) in obrnjene (b) je po okrajšanju C + ½ O₂ → CO.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p2-vsota
besedilo: »Seštejemo: $\mathrm{C + O_2 + CO_2 \to CO_2 + CO + \tfrac12\,O_2}$. Okrajšamo $\mathrm{CO_2}$ in $\tfrac12\,\mathrm{O_2}$: $\mathrm{C + \tfrac12\,O_2 \to CO}$.« -/
theorem p2_vsota (i : S) : ra i + -rb i = rCO i := by cases i <;> norm_num [ra, rb, rCO]
/-- pomozno -/
theorem p2_e {H : S → ℝ} (ha : rH H ra = -393.5) (hb : rH H rb = -283.0) : rH H rCO = -393.5 + 283.0 := by
  have := (enacbe_algebra H ra (fun i => -rb i) 1).1
  rw [obrnjena, ha, hb, show (fun i => ra i + -rb i) = rCO from funext p2_vsota] at this
  rw [this]; norm_num
/-- Primer 2, 4. korak: za vsak H, pri katerem imata (a) in (b) dani entalpiji.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p2-izid
besedilo: »$\Delta H = -393{,}5 + 283{,}0 = -110{,}5\,\mathrm{kJ/mol}$.« -/
theorem p2_izid (H : S → ℝ) (ha : rH H ra = -393.5) (hb : rH H rb = -283.0) : rH H rCO = -393.5 + 283.0 ∧ rH H rCO = -110.5 := by
  rw [p2_e ha hb]; norm_num
example := p2_izid tf tf_ab.1 tf_ab.2
/-- Primer 2, odgovor: iskana reakcija je nastanek CO iz elementov, zato je njena entalpija tvorbena entalpija CO.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p2-tvorbena
besedilo: »Odgovor: reakcijska entalpija nastanka $\mathrm{CO}$ iz ogljika je $-110{,}5\,\mathrm{kJ/mol}$; to je hkrati standardna tvorbena entalpija $\mathrm{CO(g)}$.« -/
theorem p2_tvorbena (H : S → ℝ) (ha : rH H ra = -393.5) (hb : rH H rb = -283.0) : rH H rCO = -110.5 ∧ fH H .CO = -110.5 := by
  have e := (p2_izid H ha hb).2
  refine ⟨e, ?_⟩
  rw [← e]; simp [rH, vsotaS, rCO, fH, Fin.sum_univ_four, at', elem]; ring
example := p2_tvorbena tf tf_ab.1 tf_ab.2

/-! ## Primer 3 -/

/-- Reakcijska energija sežiga etanola iz bombe: toplota kalorimetra 10,00·2,961 kJ na 1,000/46,07 mol, z nasprotnim predznakom. -/
noncomputable def dU : ℝ := -(10.00 * 2.961) / (1.000 / 46.07)
/-- Reakcijska entalpija sežiga etanola pri 298 K (kJ/mol). -/
noncomputable def dHe : ℝ := dU + (∑ i, etanol i * plin i) * (R / 1000) * 298
/-- pomozno -/
theorem dng : ∑ i, etanol i * plin i = -1 := by simp only [vsotaS, etanol, plin]; norm_num
/-- Primer 3, obrazci: bomba (V stalna) sprejme q = CΔT, n mol etanola odda to toploto; ΔH iz ΔU pri istem T za idealne pline.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p3-obrazci
besedilo: »$q_V = C\,\Delta T$, $\quad \Delta_\mathrm{r}U = -q_V/n$, $\quad \Delta H = \Delta U + \Delta n_\mathrm{g}RT$« -/
theorem p3_obrazci (C dT q n u U₁ U₂ p₁ p₂ V₁ V₂ n₁ n₂ T : ℝ) (hn : 0 < n) (hq : q = C * dT) (h : n * u + q = 0) (h1 : p₁ * V₁ = n₁ * R * T) (h2 : p₂ * V₂ = n₂ * R * T) :
    q = C * dT ∧ u = -q / n ∧ (U₂ + p₂ * V₂) - (U₁ + p₁ * V₁) = (U₂ - U₁) + (n₂ - n₁) * R * T :=
  ⟨hq, by rw [eq_div_iff hn.ne']; linarith, plini_entalpija U₁ U₂ p₁ p₂ V₁ V₂ n₁ n₂ T h1 h2⟩
example := p3_obrazci 1 1 1 1 (-1) 0 1 R (2 * R) 1 1 1 2 1 one_pos (by norm_num) (by norm_num) (by ring) (by ring)
/-- Primer 3, 1. korak: pri stalni prostornini je toplota sistema ΔU; kalorimeter sprejme 29,61 kJ.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p3-toplota
besedilo: »Bomba ima stalno prostornino, zato izmerjena toplota da $\Delta U$: $q_V = 10{,}00\,\mathrm{kJ/K} \cdot 2{,}961\,\mathrm{K} = 29{,}61\,\mathrm{kJ}$, ki jih sprejme kalorimeter.« -/
theorem p3_toplota (U₁ U₂ p V q w : ℝ) (h : U₂ - U₁ = q + w) (hw : w = -p * (V - V)) (hk : q + 10.00 * 2.961 = 0) :
    U₂ - U₁ = q ∧ (10.00 * 2.961 : ℝ) = 29.61 ∧ U₂ - U₁ = -29.61 := by
  have := (stalna_prostornina U₁ U₂ p V V q w h hw rfl).2.2
  exact ⟨this, by norm_num, by linarith⟩
example := p3_toplota 0 (-29.61) 1 1 (-29.61) 0 (by norm_num) (by norm_num) (by norm_num)
/-- Primer 3, 2. korak: množina etanola.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p3-mnozina
besedilo: »Množina etanola: $n = 1{,}000/46{,}07 = 0{,}021\,706\,\mathrm{mol}$.« -/
theorem p3_mnozina : |(1.000 / 46.07 : ℝ) - 0.021706| ≤ 0.0000005 := by norm_num [abs_le]
/-- Primer 3, 3. korak: reakcijska energija na mol: rešitev n·ΔU = −29,61.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p3-energija
besedilo: »Sistem toploto odda, zato $\Delta_\mathrm{r}U = -29{,}61\,\mathrm{kJ}/0{,}021\,706\,\mathrm{mol} = -1364{,}1\,\mathrm{kJ/mol}$.« -/
theorem p3_energija (u : ℝ) (h : 1.000 / 46.07 * u = -29.61) : u = dU ∧ |u - (-1364.1)| ≤ 0.05 ∧ |(-29.61 / 0.021706 : ℝ) - (-1364.1)| ≤ 0.05 := by
  have : u = dU := by unfold dU; rw [eq_div_iff (by norm_num)]; linarith
  rw [this]; norm_num [dU, abs_le]
example := p3_energija (-29.61 * 46.07) (by norm_num)
/-- Primer 3, 4. korak: plina v enačbi sta O₂ in CO₂.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p3-plini
besedilo: »$\Delta n_\mathrm{g} = 2 - 3 = -1$.« -/
theorem p3_plini : etanol .O2 = -3 ∧ etanol .CO2 = 2 ∧ plin .H2Ol = 0 ∧ ∑ i, etanol i * plin i = 2 - 3 ∧ ∑ i, etanol i * plin i = -1 := by
  rw [dng]; norm_num [etanol, plin]
/-- Primer 3, 5. korak: ΔH = ΔU + Δn_g·RT v kJ/mol, z natančno in z zaokroženo ΔU.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p3-entalpija
besedilo: »$\Delta_\mathrm{r}H = -1364{,}1 + (-1) \cdot 8{,}314 \cdot 10^{-3} \cdot 298\,\mathrm{kJ/mol} = -1364{,}1 - 2{,}5 = -1366{,}6\,\mathrm{kJ/mol}$.« -/
theorem p3_entalpija : dHe = dU + -1 * (8.314 * 10 ^ (-3 : ℤ)) * 298 ∧ |dHe - (-1366.6)| ≤ 0.05 ∧ |(-1 * (8.314 * 10 ^ (-3 : ℤ)) * 298 : ℝ) - (-2.5)| ≤ 0.05 ∧
    (-1364.1 - 2.5 : ℝ) = -1366.6 := by
  unfold dHe; rw [dng]; norm_num [dU, R, abs_le]
/-- pomozno -/
theorem etanol_f {H : S → ℝ} (h1 : fH H .CO2 = -393.5) (h2 : fH H .H2Ol = -285.8) : fH H .EtOH = -1644.4 - rH H etanol := by
  have := rH_tvorbene at' (elem H) H etanol ur_ostalo.1
  have e : ∀ i, H i - ∑ k, at' i k * elem H k = fH H i := fun i => rfl
  have h3 : fH H .O2 = 0 := by simp [fH, Fin.sum_univ_four, at', elem]; ring
  simp only [e, vsotaS, etanol, h1, h2, h3] at this
  linarith
/-- Primer 3, 6. korak: samo CO₂ in H₂O(l) sta iz preglednice, tvorbena entalpija etanola je neznanka; sledi iz ΔH sežiga (`dHe`).
trditev: UNI-ULFKKT-KEMIJA/termokemija#p3-tvorbena
besedilo: »Formulo s tvorbenimi entalpijami rešimo za edino neznanko, etanol ($\mathrm{O_2}$ ima $0$): produkti $2 \cdot (-393{,}5) + 3 \cdot (-285{,}8) = -1644{,}4\,\mathrm{kJ/mol}$, zato $\Delta_\mathrm{f}H^\circ(\mathrm{C_2H_5OH}) = -1644{,}4 - \Delta_\mathrm{r}H = -1644{,}4 + 1366{,}6 = -277{,}8\,\mathrm{kJ/mol}$.« -/
theorem p3_tvorbena (H : S → ℝ) (h1 : fH H .CO2 = -393.5) (h2 : fH H .H2Ol = -285.8) (h : rH H etanol = dHe) :
    2 * fH H .CO2 + 3 * fH H .H2Ol = -1644.4 ∧ fH H .O2 = 0 ∧ fH H .EtOH = -1644.4 - rH H etanol ∧ |fH H .EtOH - (-277.8)| ≤ 0.05 ∧ (-1644.4 + 1366.6 : ℝ) = -277.8 := by
  have e := etanol_f h1 h2
  refine ⟨by rw [h1, h2]; norm_num, by simp [fH, Fin.sum_univ_four, at', elem]; ring, e, ?_, by norm_num⟩
  rw [e, h]; unfold dHe; rw [dng]; norm_num [dU, R, abs_le]
/-- pomozno -/
theorem p3_prica : fH (fun s => if s = .EtOH then -1644.4 - dHe else tf s) .CO2 = -393.5 ∧ fH (fun s => if s = .EtOH then -1644.4 - dHe else tf s) .H2Ol = -285.8 ∧
    rH (fun s => if s = .EtOH then -1644.4 - dHe else tf s) etanol = dHe := by
  refine ⟨by norm_num [fH, Fin.sum_univ_four, at', elem, tf], by norm_num [fH, Fin.sum_univ_four, at', elem, tf], ?_⟩
  simp only [rH, vsotaS, etanol, tf, reduceCtorEq, ite_true, ite_false]; norm_num
example := p3_tvorbena _ p3_prica.1 p3_prica.2.1 p3_prica.2.2
/-- Primer 3, 7. korak: toplota pri sežigu 10,0 g etanola pri stalnem tlaku.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p3-toplota-porcije
besedilo: »Pri stalnem tlaku je toplota $|\Delta_\mathrm{r}H|$ na mol: $n = 10{,}0/46{,}07 = 0{,}2171\,\mathrm{mol}$, $q = 0{,}2171 \cdot 1366{,}6\,\mathrm{kJ} \approx 297\,\mathrm{kJ}$.« -/
theorem p3_toplota_porcije : |(10.0 / 46.07 : ℝ) - 0.2171| ≤ 0.00005 ∧ |10.0 / 46.07 * |dHe| - 297| ≤ 0.5 ∧ |(0.2171 * 1366.6 : ℝ) - 297| ≤ 0.5 := by
  have e : dHe = -(29.61 * 46.07) - 8.314 / 1000 * 298 := by unfold dHe; rw [dng]; norm_num [dU, R]
  have h : |dHe| = 29.61 * 46.07 + 8.314 / 1000 * 298 := by rw [e, abs_of_neg (by norm_num)]; ring
  rw [h]; norm_num [abs_le]
/-- Primer 3, odgovor: vsi štirje izidi (tvorbena entalpija kot rešitev −1644,4 − ΔH); od preglednične −277,7 se razlikuje za manj kot 0,1.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p3-odgovor
besedilo: »Odgovor: $\Delta_\mathrm{r}U \approx -1364{,}1\,\mathrm{kJ/mol}$, $\Delta_\mathrm{r}H \approx -1366{,}6\,\mathrm{kJ/mol}$, $\Delta_\mathrm{f}H^\circ(\mathrm{C_2H_5OH, l}) \approx -277{,}8\,\mathrm{kJ/mol}$ (tabelirano $-277{,}7$, razlika je v zaokroževanju); sežig $10{,}0\,\mathrm{g}$ etanola sprosti okoli $297\,\mathrm{kJ}$.« -/
theorem p3_odgovor : |dU - (-1364.1)| ≤ 0.05 ∧ |dHe - (-1366.6)| ≤ 0.05 ∧ |(-1644.4 - dHe) - (-277.8)| ≤ 0.05 ∧ |(-1644.4 - dHe) - tf .EtOH| < 0.1 ∧ |10.0 / 46.07 * |dHe| - 297| ≤ 0.5 := by
  refine ⟨?_, p3_entalpija.2.1, ?_, ?_, p3_toplota_porcije.2.1⟩
  · norm_num [dU, abs_le]
  · unfold dHe; rw [dng]; norm_num [dU, R, abs_le]
  · unfold dHe; rw [dng]; norm_num [dU, R, tf, abs_lt]

/-! ## Primer 4 -/

/-- Primer 4 in povzetek: urejena enačba r = produkti ν minus reaktanti μ, H po preglednici tvorbenih entalpij.
trditev: UNI-ULFKKT-KEMIJA/termokemija#vsoti-tvorbenih
besedilo: »$\Delta_\mathrm{r}H^\circ = \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{prod.}) - \sum \nu\,\Delta_\mathrm{f}H^\circ(\text{reakt.})« -/
theorem vsoti_tvorbenih (H r ν μ : S → ℝ) (hr : ∀ i, r i = ν i - μ i) (h : Urejena r) : rH H r = ∑ i, ν i * fH H i - ∑ i, μ i * fH H i := by
  rw [rH_tvorbene at' (elem H) H r h, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun i _ => by rw [hr i, sub_mul]; rfl
example := vsoti_tvorbenih tf metan metan 0 (fun i => by simp) ur_metan.1
/-- Primer 4, 1. korak: vsota po produktih.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p4-produkti
besedilo: »Produkti (tvorbene entalpije veljajo na mol, zato pomnožimo s koeficienti): $6 \cdot (-393{,}5) + 6 \cdot (-285{,}8) = -2361{,}0 - 1714{,}8 = -4075{,}8\,\mathrm{kJ/mol}$.« -/
theorem p4_produkti (H : S → ℝ) (h : Tabela H) : 6 * fH H .CO2 + 6 * fH H .H2Ol = 6 * (-393.5) + 6 * (-285.8) ∧ (6 * (-393.5) + 6 * (-285.8) : ℝ) = -2361.0 - 1714.8 ∧
    (-2361.0 - 1714.8 : ℝ) = -4075.8 := by rw [h, h]; norm_num [tf]
example := p4_produkti tf tabela_tf
/-- Primer 4, 2. korak: vsota po reaktantih; tvorbena entalpija O₂ je 0 pri vsakem H.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p4-reaktanti
besedilo: »Reaktanti ($\mathrm{O_2}$ je element, zato $0$): $-1273{,}3 + 6 \cdot 0 = -1273{,}3\,\mathrm{kJ/mol}$.« -/
theorem p4_reaktanti (H : S → ℝ) (h : Tabela H) : fH H .O2 = 0 ∧ fH H .Glu + 6 * fH H .O2 = -1273.3 + 6 * 0 ∧ (-1273.3 + 6 * 0 : ℝ) = -1273.3 := by rw [h, h]; norm_num [tf]
example := p4_reaktanti tf tabela_tf
/-- Primer 4, 3. korak: reakcijska entalpija oksidacije glukoze.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p4-entalpija
besedilo: »$\Delta_\mathrm{r}H^\circ = -4075{,}8 - (-1273{,}3) = -2802{,}5\,\mathrm{kJ/mol}$.« -/
theorem p4_entalpija (H : S → ℝ) (h : Tabela H) : rH H glukoza = -4075.8 - (-1273.3) ∧ rH H glukoza = -2802.5 := by rw [(vrednosti h).2.2.1]; norm_num
example := p4_entalpija tf tabela_tf
/-- Primer 4, 4. korak: množina glukoze.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p4-mnozina
besedilo: »Množina glukoze, ker je $\Delta_\mathrm{r}H^\circ$ na mol: $n = 25{,}0/180{,}16 = 0{,}1388\,\mathrm{mol}$.« -/
theorem p4_mnozina (n : ℝ) (h : n * 180.16 = 25.0) : n = 25.0 / 180.16 ∧ |n - 0.1388| ≤ 0.00005 := by
  have : n = 25.0 / 180.16 := by rw [eq_div_iff (by norm_num)]; exact h
  rw [this]; norm_num [abs_le]
example := p4_mnozina (25.0 / 180.16) (by norm_num)
/-- Primer 4, odgovor: sproščena toplota za 25,0 g glukoze; če nastane para, je na mol glukoze manjša za 6·44 kJ.
trditev: UNI-ULFKKT-KEMIJA/termokemija#p4-toplota
besedilo: »$q = 0{,}1388 \cdot 2802{,}5\,\mathrm{kJ} \approx 389\,\mathrm{kJ}$. S paro bi bila manjša: končno stanje bi bilo drugo, del energije bi ostal v pari kot izparilna entalpija ($44\,\mathrm{kJ}$ na mol vode, nastane pa je $6\,\mathrm{mol}$ na mol glukoze).« -/
theorem p4_toplota (n : ℝ) (h : n * 180.16 = 25.0) (H : S → ℝ) (hH : Tabela H) : |n * |rH H glukoza| - 389| ≤ 0.5 ∧ |(0.1388 * 2802.5 : ℝ) - 389| ≤ 0.5 ∧
    |rH H glukozaPara| = |rH H glukoza| - 6 * 44 ∧ |rH H glukozaPara| < |rH H glukoza| := by
  rw [(p4_mnozina n h).1, (vrednosti hH).2.2.1, (vrednosti hH).2.2.2.1, abs_of_neg (by norm_num : (-2802.5 : ℝ) < 0), abs_of_neg (by norm_num : (-2538.5 : ℝ) < 0)]
  norm_num [abs_le]
example := p4_toplota (25.0 / 180.16) (by norm_num) tf tabela_tf

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: »reaktanti minus produkti« da za vsako urejeno enačbo nasprotno vrednost.
trditev: UNI-ULFKKT-KEMIJA/termokemija#napaka-vrstni-red
besedilo: »**Obrnjen vrstni red.** $\Delta_\mathrm{r}H^\circ$ je »produkti minus reaktanti«, ne obratno. Pri obrnjenem vrstnem redu dobiš pravo vrednost z napačnim predznakom.« -/
theorem napaka_vrstni_red (H r ν μ : S → ℝ) (hr : ∀ i, r i = ν i - μ i) (h : Urejena r) : ∑ i, μ i * fH H i - ∑ i, ν i * fH H i = -rH H r := by
  rw [vsoti_tvorbenih H r ν μ hr h]; ring
example := napaka_vrstni_red tf metan metan 0 (fun i => by simp) ur_metan.1
/-- Pogoste napake: sežig metana s paro oziroma s tekočo vodo (na 1 kJ/mol).
trditev: UNI-ULFKKT-KEMIJA/termokemija#napaka-para
besedilo: »**Agregatno stanje vode.** S $\mathrm{H_2O(g)}$ namesto $\mathrm{H_2O(l)}$ dobiš pri sežigu metana $-802\,\mathrm{kJ/mol}$ namesto $-890\,\mathrm{kJ/mol}$.« -/
theorem napaka_para (H : S → ℝ) (h : Tabela H) : |rH H metanPara - (-802)| ≤ 0.5 ∧ |rH H metan - (-890)| ≤ 0.5 ∧ rH H metanPara - rH H metan = 2 * 44 := by
  rw [(vrednosti h).1, (vrednosti h).2.1]; norm_num [abs_le]
example := napaka_para tf tabela_tf
/-- Pogoste napake: raztopina z m, c_p > 0 se segreje (ΔT > 0), reakcija n > 0 mol v izolirani posodi.
trditev: UNI-ULFKKT-KEMIJA/termokemija#napaka-predznak
besedilo: »**Predznak v kalorimetriji.** Če se raztopina segreje, je $q$ raztopine pozitiven, $\Delta H$ reakcije pa negativen.« -/
theorem napaka_predznak (n dH q m cp dT : ℝ) (hn : 0 < n) (h : n * dH + q = 0) (hq : q = m * cp * dT) (hm : 0 < m) (hc : 0 < cp) (hT : 0 < dT) : 0 < q ∧ dH < 0 :=
  ⟨by rw [hq]; positivity, (kalorimeter n dH q m cp dT hn h hq hm hc).2.1 hT⟩
example := napaka_predznak 1 (-1) 1 1 1 1 one_pos (by norm_num) (by norm_num) one_pos one_pos one_pos
/-- Pogoste napake: R v kJ/(mol K); brez pretvorbe je popravek Δn_g·RT tisočkrat prevelik.
trditev: UNI-ULFKKT-KEMIJA/termokemija#napaka-enota-r
besedilo: »**Enote $R$.** $R = 8{,}314\,\mathrm{J\,mol^{-1}\,K^{-1}}$; pri seštevanju s $\mathrm{kJ/mol}$ ga pretvori v $0{,}008\,314\,\mathrm{kJ\,mol^{-1}\,K^{-1}}$.« -/
theorem napaka_enota_R (dn T : ℝ) : R / 1000 = 0.008314 ∧ dn * R * T = 1000 * (dn * (R / 1000) * T) := ⟨by norm_num [R], by ring⟩
/-- Pogoste napake: obrat in množenje reakcije (H poljuben).
trditev: UNI-ULFKKT-KEMIJA/termokemija#napaka-hess
besedilo: »Ko reakcijo obrneš, obrni tudi predznak $\Delta H$; ko jo pomnožiš, pomnoži tudi $\Delta H$.« -/
theorem napaka_hess {ι : Type} [Fintype ι] (H r : ι → ℝ) (c : ℝ) : rH H (fun i => -r i) = -rH H r ∧ rH H (fun i => c * r i) = c * rH H r := ⟨obrnjena H r, veckratnik H r c⟩
/-- Povzetek: prvi zakon in stalen tlak; sprememba funkcije stanja (H ali U) po dveh poteh med istima stanjema je enaka.
trditev: UNI-ULFKKT-KEMIJA/termokemija#povzetek-prvi-zakon
besedilo: »pri stalnem tlaku $\Delta H = q_p$; $H$ in $U$ sta funkciji stanja.« -/
theorem povzetek_prvi_zakon : (∀ U₁ U₂ p V₁ V₂ q w : ℝ, StalniTlak U₁ U₂ p V₁ V₂ q w → (U₂ + p * V₂) - (U₁ + p * V₁) = q) ∧
    ∀ (X : Type) (F : X → ℝ) (σ τ : ℕ → X) (k m : ℕ), σ 0 = τ 0 → σ k = τ m →
      ∑ i ∈ Finset.range k, (F (σ (i + 1)) - F (σ i)) = ∑ i ∈ Finset.range m, (F (τ (i + 1)) - F (τ i)) :=
  ⟨fun _ _ _ _ _ _ _ h => dH_q h, fun X F σ τ k m h0 h1 => by rw [Finset.sum_range_sub fun i => F (σ i), Finset.sum_range_sub fun i => F (τ i), h0, h1]⟩
example := povzetek_prvi_zakon.1 _ _ _ _ _ _ _ tlak_prica
example := povzetek_prvi_zakon.2 ℝ (fun x => x) (fun i => i) (fun i => 2 * i) 2 1 (by norm_num) (by norm_num)
/-- Povzetek: predznak ΔH pri stalnem tlaku pove smer toplote; obrat in k-kratnik reakcije.
trditev: UNI-ULFKKT-KEMIJA/termokemija#povzetek-predznak
besedilo: »$\Delta H < 0$ eksotermno, $\Delta H > 0$ endotermno; obrnjena reakcija: $-\Delta H$, pomnožena: $k\,\Delta H$.« -/
theorem povzetek_predznak (U₁ U₂ p V₁ V₂ q w : ℝ) (h : StalniTlak U₁ U₂ p V₁ V₂ q w) (H r : S → ℝ) (k : ℝ) :
    ((U₂ + p * V₂) - (U₁ + p * V₁) < 0 ↔ q < 0) ∧ (0 < (U₂ + p * V₂) - (U₁ + p * V₁) ↔ 0 < q) ∧ rH H (fun i => -r i) = -rH H r ∧ rH H (fun i => k * r i) = k * rH H r := by
  rw [dH_q h]; exact ⟨Iff.rfl, Iff.rfl, obrnjena H r, veckratnik H r k⟩
example := povzetek_predznak _ _ _ _ _ _ _ tlak_prica tf metan 2
/-- Povzetek: entalpija reakcije iz toplote q, ki jo sprejme raztopina (mc_pΔT) ali kalorimeter (CΔT), in zveza ΔH z ΔU pri istem T za idealne pline.
trditev: UNI-ULFKKT-KEMIJA/termokemija#povzetek-kalorimetrija
besedilo: »Kalorimetrija: $q = mc_p\Delta T$ ali $C\Delta T$, $\Delta H = -q/n$; $\Delta H = \Delta U + \Delta n_\mathrm{g}RT$.« -/
theorem povzetek_kalorimetrija (n dH q x dT U₁ U₂ p₁ p₂ V₁ V₂ n₁ n₂ T : ℝ) (hn : 0 < n) (h : n * dH + q = 0) (hq : q = x * dT) (h1 : p₁ * V₁ = n₁ * R * T) (h2 : p₂ * V₂ = n₂ * R * T) :
    (∀ m cp, x = m * cp → dH = -(m * cp * dT) / n) ∧ dH = -(x * dT) / n ∧ (U₂ + p₂ * V₂) - (U₁ + p₁ * V₁) = (U₂ - U₁) + (n₂ - n₁) * R * T := by
  have e : dH = -(x * dT) / n := by rw [eq_div_iff hn.ne', ← hq]; linarith
  exact ⟨fun m cp q => by rw [← q]; exact e, e, plini_entalpija U₁ U₂ p₁ p₂ V₁ V₂ n₁ n₂ T h1 h2⟩
example := (povzetek_kalorimetrija 1 (-1) 1 1 1 0 1 R (2 * R) 1 1 1 2 1 one_pos (by norm_num) (by norm_num) (by ring) (by ring)).1 1 1 (by norm_num)
/-- Za izpit: oba izreka iz prvega zakona in volumskega dela.
trditev: UNI-ULFKKT-KEMIJA/termokemija#izpit-izrek
besedilo: »izrek $\Delta H = q_p$ s pogoji (zaprt sistem, le volumsko delo, stalen tlak) z dokazom, ter zakaj je $\Delta U = q_V$;« -/
theorem izpit_izrek (U₁ U₂ p V₁ V₂ q w : ℝ) (h : StalniTlak U₁ U₂ p V₁ V₂ q w) : (U₂ + p * V₂) - (U₁ + p * V₁) = q ∧ (V₂ = V₁ → U₂ - U₁ = q) :=
  ⟨dH_q h, fun hV => (stalna_prostornina U₁ U₂ p V₁ V₂ q w h.prvi h.delo hV).2.2⟩
example := (izpit_izrek 0 1 1 1 1 1 0 ⟨by norm_num, by norm_num⟩).2 rfl
/-- Za izpit: s prostornino kondenziranih faz Vk (enako pred in po reakciji ali zanemarjeno) in plini n₁, n₂ pri istem T in tlaku p.
trditev: UNI-ULFKKT-KEMIJA/termokemija#izpit-plini
besedilo: »izpeljavo $\Delta H = \Delta U + \Delta n_\mathrm{g}RT$« -/
theorem izpit_plini (U₁ U₂ p V₁ V₂ Vk n₁ n₂ T : ℝ) (h1 : p * V₁ = n₁ * R * T) (h2 : p * V₂ = n₂ * R * T) :
    (U₂ + p * (V₂ + Vk)) - (U₁ + p * (V₁ + Vk)) = (U₂ - U₁) + (n₂ - n₁) * R * T := by linear_combination h2 - h1
example := izpit_plini 0 1 R 1 2 1 1 2 1 (by ring) (by ring)

/-! ## Naloga 1 -/

/-- Naloga 1, 1. korak: nastanek metana je sežig grafita + 2 · sežig vodika − sežig metana (O₂, CO₂ in voda se pokrajšajo).
trditev: UNI-ULFKKT-KEMIJA/termokemija#n1-sestava
besedilo: »Iskana reakcija je $\mathrm{C(s) + 2\,H_2(g) \to CH_4(g)}$. Sestavimo jo iz sežiga grafita, dvakratnega sežiga vodika in obrnjenega sežiga metana; $\mathrm{O_2}$, $\mathrm{CO_2}$ in voda se pokrajšajo.« -/
theorem n1_sestava : (∀ i, nastanekCH4 i = ra i + 2 * voda i + -metan i) ∧ nastanekCH4 .C = -1 ∧ nastanekCH4 .H2 = -2 ∧ nastanekCH4 .CH4 = 1 ∧
    nastanekCH4 .O2 = 0 ∧ nastanekCH4 .CO2 = 0 ∧ nastanekCH4 .H2Ol = 0 :=
  ⟨fun i => by cases i <;> norm_num [nastanekCH4, ra, voda, metan], rfl, rfl, rfl, rfl, rfl, rfl⟩
/-- Naloga 1, 2. korak: za vsak H z danimi sežignimi entalpijami grafita, vodika in metana.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n1-tvorbena
besedilo: »$\Delta_\mathrm{f}H^\circ(\mathrm{CH_4}) = -393{,}5 + 2 \cdot (-285{,}8) - (-890{,}3) = -74{,}8\,\mathrm{kJ/mol}$.« -/
theorem n1_tvorbena (H : S → ℝ) (h1 : rH H ra = -393.5) (h2 : rH H voda = -285.8) (h3 : rH H metan = -890.3) :
    fH H .CH4 = -393.5 + 2 * (-285.8) - (-890.3) ∧ fH H .CH4 = -74.8 := by
  have e : fH H .CH4 = rH H ra + 2 * rH H voda - rH H metan := by
    simp [rH, vsotaS, ra, voda, metan, fH, Fin.sum_univ_four, at', elem]; ring
  rw [e, h1, h2, h3]; norm_num
example := n1_tvorbena tf tf_ab.1 ((vrednosti tabela_tf).2.2.2.2.2.2) ((vrednosti tabela_tf).1)
/-- Naloga 1, 3. korak: sežig do pare je sežig do tekoče vode in izparevanje 2 mol vode.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n1-para
besedilo: »Voda v dimnih plinih je para, zato sežigu metana do $\mathrm{H_2O(l)}$ prištejemo izparevanje $2\,\mathrm{mol}$ vode: $\Delta H = -890{,}3 + 2 \cdot 44{,}0 = -802{,}3\,\mathrm{kJ/mol}$.« -/
theorem n1_para (H : S → ℝ) (h3 : rH H metan = -890.3) (h4 : rH H izpar = 44.0) : rH H metanPara = -890.3 + 2 * 44.0 ∧ rH H metanPara = -802.3 := by
  have e : rH H metanPara = rH H metan + 2 * rH H izpar := by simp only [rH, vsotaS, metan, metanPara, izpar]; ring
  rw [e, h3, h4]; norm_num
example := n1_para tf ((vrednosti tabela_tf).1) (by rw [(vrednosti tabela_tf).2.2.2.2.2.1]; norm_num)
/-- Naloga 1, 4. korak: 200 L vode (1,00 kg/L), segrete s 15,0 na 55,0 °C.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n1-toplota-vode
besedilo: »Toplota za vodo: $q = 200\,000\,\mathrm{g} \cdot 4{,}18\,\mathrm{J\,g^{-1}\,K^{-1}} \cdot 40{,}0\,\mathrm{K} = 3{,}344 \cdot 10^7\,\mathrm{J} = 33\,440\,\mathrm{kJ}$.« -/
theorem n1_toplota_vode : (200 * 1000 * 4.18 * (55.0 - 15.0) : ℝ) = 3.344 * 10 ^ 7 ∧ (55.0 - 15.0 : ℝ) = 40.0 ∧ (3.344 * 10 ^ 7 / 1000 : ℝ) = 33440 := by norm_num
/-- Naloga 1, 5. korak: toplota Q, od katere 80,0 % preide v vodo.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n1-izkoristek
besedilo: »Izkoristek je $80{,}0\,\%$, zato mora metan sprostiti $33\,440/0{,}800 = 41\,800\,\mathrm{kJ}$.« -/
theorem n1_izkoristek (Q : ℝ) : 0.800 * Q = 33440 ↔ Q = 41800 := by constructor <;> intro h <;> linarith
/-- Naloga 1, 6. korak: množina metana, ki odda 41 800 kJ.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n1-mnozina
besedilo: »Množina metana: $n = 41\,800/802{,}3 = 52{,}10\,\mathrm{mol}$.« -/
theorem n1_mnozina (n : ℝ) (h : n * 802.3 = 41800) : n = 41800 / 802.3 ∧ |n - 52.10| ≤ 0.005 := by
  have : n = 41800 / 802.3 := by rw [eq_div_iff (by norm_num)]; exact h
  rw [this]; norm_num [abs_le]
example := n1_mnozina (41800 / 802.3) (by norm_num)
/-- Naloga 1, 7. korak: prostornina iz pV = nRT pri 298,15 K in 101 300 Pa.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n1-prostornina
besedilo: »Prostornina iz splošne plinske enačbe: $V = nRT/p = 52{,}10 \cdot 8{,}314 \cdot 298{,}15/101\,300\,\mathrm{m^3} = 1{,}27\,\mathrm{m^3}$.« -/
theorem n1_prostornina (n V : ℝ) (h : n * 802.3 = 41800) (hV : 101300 * V = n * R * 298.15) : V = n * R * 298.15 / 101300 ∧ |V - 1.27| ≤ 0.005 ∧
    |(52.10 * 8.314 * 298.15 / 101300 : ℝ) - 1.27| ≤ 0.005 := by
  have e : V = n * R * 298.15 / 101300 := by rw [eq_div_iff (by norm_num)]; linarith
  refine ⟨e, ?_, by norm_num [abs_le]⟩
  rw [e, (n1_mnozina n h).1]; norm_num [R, abs_le]
example := n1_prostornina (41800 / 802.3) (41800 / 802.3 * R * 298.15 / 101300) (by norm_num) (by ring)
/-- Naloga 1, odgovor: iz sežignih entalpij, izparilne entalpije in bilance toplote (n mol metana s paro v dimnih plinih, 80,0 % v vodo) do prostornine V.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n1-odgovor
besedilo: »Odgovor: $\Delta_\mathrm{f}H^\circ(\mathrm{CH_4}) = -74{,}8\,\mathrm{kJ/mol}$; porabimo okoli $1{,}27\,\mathrm{m^3}$ metana.« -/
theorem n1_odgovor (H : S → ℝ) (h1 : rH H ra = -393.5) (h2 : rH H voda = -285.8) (h3 : rH H metan = -890.3) (h4 : rH H izpar = 44.0) (n V : ℝ)
    (hn : 0.800 * (n * -rH H metanPara) = 200000 * 4.18 * 40.0 / 1000) (hV : 101300 * V = n * R * 298.15) : fH H .CH4 = -74.8 ∧ |V - 1.27| ≤ 0.005 := by
  rw [(n1_para H h3 h4).2] at hn
  exact ⟨(n1_tvorbena H h1 h2 h3).2, (n1_prostornina n V (by linarith) hV).2.1⟩
example := n1_odgovor tf tf_ab.1 ((vrednosti tabela_tf).2.2.2.2.2.2) ((vrednosti tabela_tf).1) (by rw [(vrednosti tabela_tf).2.2.2.2.2.1]; norm_num)
  (41800 / 802.3) (41800 / 802.3 * R * 298.15 / 101300) (by rw [(vrednosti tabela_tf).2.1]; norm_num) (by ring)

/-! ## Naloga 2 -/

/-- Naloga 2, 1. korak: algebrska vsota stopenj s koeficienti c_j (tudi negativnimi pri obratu); ΔH_j·c_j so prispevki stopenj.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n2-izrek
besedilo: »Izrek: naj bo reakcija pri danih $T$ in $p$ algebrska vsota stopenj; potem je $\Delta_\mathrm{r}H = \sum_i \Delta H_i$.« -/
theorem n2_izrek {ι κ : Type} [Fintype ι] (J : Finset κ) (c : κ → ℝ) (rj : κ → ι → ℝ) (r H : ι → ℝ) (h : ∀ i, r i = ∑ j ∈ J, c j * rj j i) :
    rH H r = ∑ j ∈ J, c j * rH H (rj j) := by rw [← rH_vsota]; congr 1; exact funext h
/-- pomozno -/
theorem n2_prica (i : S) : rCO i = ∑ j ∈ (Finset.univ : Finset (Fin 2)), (![1, -1] : Fin 2 → ℝ) j * (![ra, rb] : Fin 2 → S → ℝ) j i := by
  rw [Fin.sum_univ_two]; cases i <;> norm_num [ra, rCO, rb]
example := n2_izrek (Finset.univ) (![1, -1] : Fin 2 → ℝ) (![ra, rb] : Fin 2 → S → ℝ) rCO tf n2_prica
/-- Naloga 2, 2. korak: H = U + pV je pri stanjih z istimi U, p, V ista.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n2-funkcija-stanja
besedilo: »Iz prvega zakona je $U$ funkcija stanja; $p$ in $V$ sta tudi, zato je funkcija stanja $H = U + pV$« -/
theorem n2_funkcija_stanja {X : Type} (U p V H : X → ℝ) (hH : ∀ x, H x = U x + p x * V x) (x y : X) (h1 : U x = U y) (h2 : p x = p y) (h3 : V x = V y) : H x = H y :=
  (entalpija_stanje U p V H hH).1 x y h1 h2 h3
example := n2_funkcija_stanja (fun _ : ℕ => 1) (fun _ => 1) (fun _ => 1) (fun _ => 1 + 1 * 1) (fun _ => rfl) 0 1 rfl rfl rfl
/-- Naloga 2, 3. korak: spremembe stopenj d i vzdolž stanj σ 0, …, σ k.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n2-teleskop
besedilo: »Stopnje vodijo skozi stanja $S_0, S_1, \dots, S_k$, kjer je $S_0$ začetno in $S_k$ končno stanje. Za vsako je $\Delta H_i = H(S_i) - H(S_{i-1})$, vsota je teleskopska in enaka $H(S_k) - H(S_0) = \Delta_\mathrm{r}H$.« -/
theorem n2_teleskop {X : Type} (H : X → ℝ) (σ : ℕ → X) (d : ℕ → ℝ) (k : ℕ) (h : ∀ i, d i = H (σ (i + 1)) - H (σ i)) : ∑ i ∈ Finset.range k, d i = H (σ k) - H (σ 0) := by
  simp only [h]; exact Finset.sum_range_sub (fun i => H (σ i)) k
example := n2_teleskop (fun x : ℕ => (x : ℝ)) (fun i => i) (fun _ => 1) 2 (fun i => by push_cast; ring)
/-- Naloga 2, 4. korak: vsaka stopnja pri stalni prostornini V, delo w i = −p i·(V − V); toplote q i se seštejejo v ΔU ne glede na pot.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n2-stalna-prostornina
besedilo: »Pri stalni prostornini in le volumskem delu je $q_V = \Delta U$, $U$ pa je funkcija stanja; isti dokaz z $U$ namesto $H$ pokaže, da so tudi toplote $q_V$ aditivne.« -/
theorem n2_stalna_prostornina {X : Type} (U : X → ℝ) (σ : ℕ → X) (q w p : ℕ → ℝ) (V : ℝ) (k : ℕ) (h : ∀ i, U (σ (i + 1)) - U (σ i) = q i + w i) (hw : ∀ i, w i = -p i * (V - V)) :
    (∀ i, q i = U (σ (i + 1)) - U (σ i)) ∧ ∑ i ∈ Finset.range k, q i = U (σ k) - U (σ 0) := by
  have e : ∀ i, q i = U (σ (i + 1)) - U (σ i) := fun i => ((stalna_prostornina _ _ (p i) V V (q i) (w i) (h i) (hw i) rfl).2.2).symm
  exact ⟨e, n2_teleskop U σ q k e⟩
example := n2_stalna_prostornina (fun x : ℕ => (x : ℝ)) (fun i => i) (fun _ => 1) (fun _ => 0) (fun _ => 1) 1 2 (fun i => by push_cast; ring) (fun i => by ring)
/-- Naloga 2, 5. korak: stalen tlak p, volumsko delo −pΔV in električno delo w_el < 0; toplota je ΔH − w_el, torej različna od ΔH in odvisna od w_el.
trditev: UNI-ULFKKT-KEMIJA/termokemija#n2-galvanski
besedilo: »V galvanskem členu sistem opravi še električno delo $w_\mathrm{el} < 0$, zato je $\Delta U = q + w_\mathrm{vol} + w_\mathrm{el}$. Pri stalnem tlaku je $w_\mathrm{vol} = -p\,\Delta V$ in $\Delta H = \Delta U + p\,\Delta V$, torej $q = \Delta H - w_\mathrm{el} \ne \Delta H$. Izmenjana toplota je odvisna od tega, koliko dela dobimo, torej od poti.« -/
theorem n2_galvanski (U₁ U₂ p V₁ V₂ q wv we : ℝ) (h : U₂ - U₁ = q + wv + we) (hv : wv = -p * (V₂ - V₁)) (he : we < 0) :
    (U₂ + p * V₂) - (U₁ + p * V₁) = (U₂ - U₁) + p * (V₂ - V₁) ∧ q = (U₂ + p * V₂) - (U₁ + p * V₁) - we ∧ q ≠ (U₂ + p * V₂) - (U₁ + p * V₁) ∧
    ∀ q' we', U₂ - U₁ = q' + wv + we' → we' ≠ we → q' ≠ q := by
  have e : q = (U₂ + p * V₂) - (U₁ + p * V₁) - we := by rw [hv] at h; linarith
  refine ⟨by ring, e, fun hq => by linarith, fun q' we' h' hne hq => hne (by linarith)⟩
example := (n2_galvanski 0 (-3) 1 1 1 (-1) 0 (-2) (by norm_num) (by norm_num) (by norm_num)).2.2.2 (-3) 0 (by norm_num) (by norm_num)
/-- Naloga 2, odgovor: q_p in q_V sta spremembi H oziroma U; člen z električnim delom w_el < 0 pri isti eksotermni reakciji (ΔH < 0) in q < 0 odda manj toplote kot reakcija brez njega (q₀ = ΔH).
trditev: UNI-ULFKKT-KEMIJA/termokemija#n2-odgovor
besedilo: »Odgovor: Hessov zakon velja za $\Delta H$ (in zato za $q_p$, ko je le volumsko delo) ter za $q_V = \Delta U$; za toploto na splošno ne velja, ker toplota ni funkcija stanja: člen, ki opravlja električno delo, odda manj toplote kot ista reakcija v čaši.« -/
theorem n2_odgovor (U₁ U₂ p V₁ V₂ q₀ q w we : ℝ) (h₀ : StalniTlak U₁ U₂ p V₁ V₂ q₀ w) (h : U₂ - U₁ = q + w + we) (he : we < 0) (hq : q < 0) :
    q₀ = (U₂ + p * V₂) - (U₁ + p * V₁) ∧ (V₂ = V₁ → U₂ - U₁ = q₀) ∧ q ≠ q₀ ∧ |q| < |q₀| := by
  have e := h₀.prvi
  have : q₀ < q := by linarith
  exact ⟨(dH_q h₀).symm, (izpit_izrek U₁ U₂ p V₁ V₂ q₀ w h₀).2, this.ne', by rw [abs_of_neg hq, abs_of_neg (this.trans hq)]; linarith⟩
example := (n2_odgovor 0 (-3) 1 1 1 (-3) (-1) 0 (-2) ⟨by norm_num, by norm_num⟩ (by norm_num) (by norm_num) (by norm_num)).2.1 rfl

/-! ## Drugače -/

/-- Na sliki: pot čez CO (nastanek CO, nato sežig CO) in neposredna pot; entalpije po preglednici.
trditev: UNI-ULFKKT-KEMIJA/termokemija#dve-poti
besedilo: »Pot čez $\mathrm{CO}$ in neposredna pot se končata na isti višini: $-110{,}5 + (-283{,}0) = -393{,}5\,\mathrm{kJ/mol}$« -/
theorem dve_poti (H : S → ℝ) (h : Tabela H) : (∀ i, rCO i + rb i = ra i) ∧ rH H rCO = -110.5 ∧ rH H rb = -283.0 ∧ rH H rCO + rH H rb = -393.5 ∧ rH H ra = -393.5 := by
  have e : rH tf rCO = -110.5 := by simp only [rH, vsotaS, rCO, tf]; norm_num
  rw [iz_tabele h ur_ogljik.1, iz_tabele h ur_ogljik.2.1, iz_tabele h ur_ogljik.2.2.1, tf_ab.1, tf_ab.2, e]
  exact ⟨fun i => by cases i <;> norm_num [ra, rb, rCO], rfl, rfl, by norm_num, rfl⟩
example := dve_poti tf tabela_tf
/-- V stroki: zgornja in spodnja kurilnost metana (kJ/g = MJ/kg, M = 16,04 g/mol).
trditev: UNI-ULFKKT-KEMIJA/termokemija#kurilnost
besedilo: »Bomba da zgornjo kurilnost (voda tekoča), za metan $890{,}3/16{,}04 \approx 55{,}5\,\mathrm{MJ/kg}$; spodnja (voda kot para) je $802{,}3/16{,}04 \approx 50{,}0\,\mathrm{MJ/kg}$« -/
theorem kurilnost (H : S → ℝ) (h : Tabela H) : |-rH H metan / 16.04 - 55.5| ≤ 0.05 ∧ |-rH H metanPara / 16.04 - 50.0| ≤ 0.05 := by
  rw [(vrednosti h).1, (vrednosti h).2.1]; norm_num [abs_le]
example := kurilnost tf tabela_tf
/-- V stroki: 1 L raztopine (ρ v g/L) s koncentracijo c odda c·|ΔH| J in se segreje brez izgub; za 1 mol/L in −100 kJ/mol v 1000 g vode okoli 24 K.
trditev: UNI-ULFKKT-KEMIJA/termokemija#adiabatni-dvig
besedilo: »$\Delta T_\mathrm{ad} = c\,|\Delta_\mathrm{r}H|/(\rho\,c_p)$. Za $1\,\mathrm{mol/L}$ reakcije z $-100\,\mathrm{kJ/mol}$ v vodni raztopini je to $100\,000\,\mathrm{J}/(1000\,\mathrm{g} \cdot 4{,}18\,\mathrm{J\,g^{-1}\,K^{-1}}) \approx 24\,\mathrm{K}$« -/
theorem adiabatni_dvig (c dH ρ cp dT V : ℝ) (hρ : 0 < ρ) (hc : 0 < cp) (hV : 0 < V) (h : c * V * |dH| = ρ * V * cp * dT) :
    dT = c * |dH| / (ρ * cp) ∧ |(100000 / (1000 * 4.18) : ℝ) - 24| ≤ 0.5 := by
  refine ⟨?_, by norm_num [abs_le]⟩
  rw [eq_div_iff (by positivity)]; exact mul_right_cancel₀ hV.ne' (by linarith)
example := adiabatni_dvig 1 (-1) 1 1 1 1 one_pos one_pos one_pos (by norm_num)
/-- V stroki: razkroj apnenca na mol in na kilogram (molska masa CaCO₃ = 100,09 g/mol, v lekciji ni zapisana).
trditev: UNI-ULFKKT-KEMIJA/termokemija#zganje-apna
besedilo: »Razkroj $\mathrm{CaCO_3}$ ima $\Delta_\mathrm{r}H^\circ = +178{,}3\,\mathrm{kJ/mol}$, torej okoli $1{,}78\,\mathrm{MJ}$ na kilogram apnenca« -/
theorem zganje_apna (H : S → ℝ) (h : Tabela H) : rH H apno = 178.3 ∧ |rH H apno / 100.09 - 1.78| ≤ 0.005 := by rw [(vrednosti h).2.2.2.2.1]; norm_num [abs_le]
example := zganje_apna tf tabela_tf

/-- S številkami 1: prostornini se seštejeta (približek), gostota 1,00 g/mL.
trditev: UNI-ULFKKT-KEMIJA/termokemija#s1-masa
besedilo: »**Masa raztopine:** $V = 100{,}0\,\mathrm{mL}$, $m = 100{,}0\,\mathrm{g}$.« -/
theorem s1_masa : (50.0 + 50.0 : ℝ) = 100.0 ∧ ((50.0 + 50.0) * 1.00 : ℝ) = 100.0 := by norm_num
/-- S številkami 2: toplota raztopine.
trditev: UNI-ULFKKT-KEMIJA/termokemija#s2-toplota
besedilo: »**Toplota, ki jo sprejme raztopina:** $q = 100{,}0\,\mathrm{g} \cdot 4{,}18\,\mathrm{J\,g^{-1}\,K^{-1}} \cdot 6{,}80\,\mathrm{K} \approx 2842\,\mathrm{J}$.« -/
theorem s2_toplota : |(100.0 * 4.18 * 6.80 : ℝ) - 2842| ≤ 0.5 := by norm_num [abs_le]
/-- S številkami 3: množini kisline in baze sta enaki.
trditev: UNI-ULFKKT-KEMIJA/termokemija#s3-mnozina
besedilo: »**Množina reakcije:** $n(\mathrm{H^+}) = n(\mathrm{OH^-}) = 1{,}00\,\mathrm{mol/L} \cdot 0{,}0500\,\mathrm{L} = 0{,}0500\,\mathrm{mol}$; reagenta sta v stehiometričnem razmerju.« -/
theorem s3_mnozina (a b : ℝ) (ha : a / (50.0 / 1000) = 1.00) (hb : b / (50.0 / 1000) = 1.00) : a = b ∧ a = 1.00 * 0.0500 ∧ a = 0.0500 := by
  rw [div_eq_iff (by norm_num)] at ha hb; rw [ha, hb]; norm_num
example := s3_mnozina 0.05 0.05 (by norm_num) (by norm_num)
/-- S številkami 4: iz bilance n·ΔH + q = 0 z natančno toploto; z zaokroženo 2842 J je izid −56 840 J/mol.
trditev: UNI-ULFKKT-KEMIJA/termokemija#s4-entalpija
besedilo: »**Entalpija:** $\Delta H = -q/n = -2842\,\mathrm{J}/0{,}0500\,\mathrm{mol} = -56\,840\,\mathrm{J/mol} \approx -56{,}8\,\mathrm{kJ/mol}$.« -/
theorem s4_entalpija (dH : ℝ) (h : 0.0500 * dH + 100.0 * 4.18 * 6.80 = 0) : |dH / 1000 - (-56.8)| ≤ 0.05 ∧ (-2842 / 0.0500 : ℝ) = -56840 ∧ |(-56840 / 1000 : ℝ) - (-56.8)| ≤ 0.05 := by
  have : dH = -(100.0 * 4.18 * 6.80) / 0.0500 := by rw [eq_div_iff (by norm_num)]; linarith
  rw [this]; norm_num [abs_le]
example := s4_entalpija (-(100.0 * 4.18 * 6.80) / 0.0500) (by norm_num)
/-- S številkami 5: predznak ΔH določa sprememba temperature raztopine.
trditev: UNI-ULFKKT-KEMIJA/termokemija#s5-predznak
besedilo: »**Predznak:** raztopina se je segrela, zato je reakcija eksotermna in $\Delta H < 0$.« -/
theorem s5_predznak (dH dT : ℝ) (h : 0.0500 * dH + 100.0 * 4.18 * dT = 0) (hT : 0 < dT) : dH < 0 := by linarith
example := s5_predznak (-(100.0 * 4.18 * 6.80) / 0.0500) 6.80 (by norm_num) (by norm_num)
/-- S številkami 6: izmerjena vrednost je po absolutni vrednosti večja od tabelirane −55,8; zanemarjena toplotna kapaciteta C > 0 kalorimetra pomeni premajhno |ΔH|.
trditev: UNI-ULFKKT-KEMIJA/termokemija#s6-primerjava
besedilo: »izmerjena vrednost po absolutni vrednosti celo večja, je ne pojasni toplota, ki jo sprejme posoda (njeno zanemarjenje bi dalo premajhno $|\Delta H|$)« -/
theorem s6_primerjava : |(-55.8 : ℝ)| < |(-56.8 : ℝ)| ∧ ∀ n x C dT : ℝ, 0 < n → 0 < x → 0 < C → 0 < dT → |-(x * dT) / n| < |-((x + C) * dT) / n| := by
  refine ⟨by rw [abs_of_neg, abs_of_neg] <;> norm_num, fun n x C dT hn hx hC hT => ?_⟩
  rw [neg_div, neg_div, abs_neg, abs_neg, abs_of_pos (by positivity), abs_of_pos (by positivity)]
  gcongr; linarith
example := s6_primerjava.2 1 1 1 1 one_pos one_pos one_pos one_pos

/-- Bolj natančno, Kirchhoffov zakon: H i T je molska entalpija snovi i pri stalnem tlaku, njen odvod po T je zvezna toplotna kapaciteta C i T (predpostavka).
trditev: UNI-ULFKKT-KEMIJA/termokemija#kirchhoff
besedilo: »$$\Delta_\mathrm{r}H^\circ(T_2) = \Delta_\mathrm{r}H^\circ(T_1) + \int_{T_1}^{T_2} \Delta_\mathrm{r}C_p^\circ\,\mathrm{d}T, \qquad \Delta_\mathrm{r}C_p^\circ = \sum \nu\,C_{p,\mathrm{m}}^\circ(\text{prod.}) - \sum \nu\,C_{p,\mathrm{m}}^\circ(\text{reakt.}).$$« -/
theorem kirchhoff {ι : Type} [Fintype ι] (H C : ι → ℝ → ℝ) (r : ι → ℝ) (T₁ T₂ : ℝ) (h : ∀ i, ∀ T ∈ Set.uIcc T₁ T₂, HasDerivAt (H i) (C i T) T)
    (hC : ∀ i, ContinuousOn (C i) (Set.uIcc T₁ T₂)) : rH (fun i => H i T₂) r = rH (fun i => H i T₁) r + ∫ T in T₁..T₂, ∑ i, r i * C i T := by
  have d : ∀ T ∈ Set.uIcc T₁ T₂, HasDerivAt (fun T => ∑ i, r i * H i T) (∑ i, r i * C i T) T := fun T hT =>
    HasDerivAt.fun_sum fun i _ => (h i T hT).const_mul (r i)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt d (ContinuousOn.intervalIntegrable (continuousOn_finsetSum _ fun i _ => continuousOn_const.mul (hC i)))]
  unfold rH; ring
example := kirchhoff (fun (_ : Fin 1) T => 2 * T) (fun _ _ => 2) (fun _ => 1) 0 1 (fun _ T _ => by simpa using (hasDerivAt_id T).const_mul 2) (fun _ => continuousOn_const)
/-- Bolj natančno: stalna sprememba toplotnih kapacitet D da popravek D(T₂ − T₁).
trditev: UNI-ULFKKT-KEMIJA/termokemija#kirchhoff-stalna
besedilo: »Če je $\Delta_\mathrm{r}C_p^\circ$ približno stalna, je popravek $\Delta_\mathrm{r}C_p^\circ\,(T_2 - T_1)$« -/
theorem kirchhoff_stalna {ι : Type} [Fintype ι] (H C : ι → ℝ → ℝ) (r : ι → ℝ) (T₁ T₂ D : ℝ) (h : ∀ i, ∀ T ∈ Set.uIcc T₁ T₂, HasDerivAt (H i) (C i T) T)
    (hC : ∀ i, ContinuousOn (C i) (Set.uIcc T₁ T₂)) (hD : ∀ T, ∑ i, r i * C i T = D) : rH (fun i => H i T₂) r - rH (fun i => H i T₁) r = D * (T₂ - T₁) := by
  rw [kirchhoff H C r T₁ T₂ h hC]; simp only [hD, intervalIntegral.integral_const, smul_eq_mul]; ring
example := kirchhoff_stalna (fun (_ : Fin 1) T => 2 * T) (fun _ _ => 2) (fun _ => 1) 0 1 2 (fun _ T _ => by simpa using (hasDerivAt_id T).const_mul 2) (fun _ => continuousOn_const)
  (fun _ => by simp)
/-- Bolj natančno, vezne entalpije: ν, μ koeficienti produktov in reaktantov v plinski fazi, A i entalpija prostih atomov snovi i, D i vsota (povprečnih) veznih entalpij njenih vezi;
ker se atomi ohranijo, je ΔH vsota pretrganih minus vsota nastalih vezi. Zapis »≈« v lekciji izvira iz tega, da so D povprečja.
trditev: UNI-ULFKKT-KEMIJA/termokemija#vezne-entalpije
besedilo: »Reakcijsko entalpijo v plinski fazi lahko ocenimo iz povprečnih veznih entalpij: $\Delta_\mathrm{r}H \approx \sum D(\text{pretrgane vezi}) - \sum D(\text{nastale vezi})$« -/
theorem vezne_entalpije {ι : Type} [Fintype ι] (H A D ν μ : ι → ℝ) (h : ∀ i, H i = A i - D i) (hA : ∑ i, ν i * A i = ∑ i, μ i * A i) :
    ∑ i, ν i * H i - ∑ i, μ i * H i = ∑ i, μ i * D i - ∑ i, ν i * D i := by
  simp only [h, mul_sub, Finset.sum_sub_distrib]; rw [hA]; ring
example := vezne_entalpije (![0, 1] : Fin 2 → ℝ) (![2, 2]) (![2, 1]) (![1, 0]) (![0, 1]) (by intro i; fin_cases i <;> norm_num) (by norm_num)
/-- Bolj natančno: vezi v CH₄ so 4 C–H, v O₂ ena O=O, v CO₂ dve C=O, v H₂O dve O–H; CH₄ + 2 O₂ → CO₂ + 2 H₂O(g).
trditev: UNI-ULFKKT-KEMIJA/termokemija#vezne-metan
besedilo: »$$\Delta_\mathrm{r}H \approx (4 \cdot 413 + 2 \cdot 498) - (2 \cdot 799 + 4 \cdot 463) = 2648 - 3450 = -802\,\mathrm{kJ/mol},$$« -/
theorem vezne_metan (D : S → ℝ) (h1 : D .CH4 = 4 * 413) (h2 : D .O2 = 498) (h3 : D .CO2 = 2 * 799) (h4 : D .H2Og = 2 * 463) :
    D .CH4 + 2 * D .O2 - (D .CO2 + 2 * D .H2Og) = (4 * 413 + 2 * 498) - (2 * 799 + 4 * 463) ∧ (4 * 413 + 2 * 498 : ℝ) = 2648 ∧ (2 * 799 + 4 * 463 : ℝ) = 3450 ∧
    (2648 - 3450 : ℝ) = -802 := by rw [h1, h2, h3, h4]; norm_num
example := vezne_metan (fun s => match s with | .CH4 => 4 * 413 | .O2 => 498 | .CO2 => 2 * 799 | _ => 2 * 463) rfl rfl rfl rfl
/-- Bolj natančno: ista reakcija iz tvorbenih entalpij.
trditev: UNI-ULFKKT-KEMIJA/termokemija#vezne-primerjava
besedilo: »kar se tu dobro ujema z vrednostjo iz tvorbenih entalpij ($-393{,}5 + 2 \cdot (-241{,}8) + 74{,}8 = -802{,}3\,\mathrm{kJ/mol}$)« -/
theorem vezne_primerjava (H : S → ℝ) (h : Tabela H) : rH H metanPara = -393.5 + 2 * (-241.8) + 74.8 ∧ rH H metanPara = -802.3 ∧ |rH H metanPara - (-802)| < 1 := by
  rw [(vrednosti h).2.1]; norm_num [abs_lt]
example := vezne_primerjava tf tabela_tf

/-! ## Preveri se -/

/-- Preveri se 2, napaka: podvojena vrednost brez obrata predznaka (r: A → B z ΔH = −50).
trditev: UNI-ULFKKT-KEMIJA/termokemija#k2-brez-obrata
besedilo: »Vrednost si podvojil, predznaka pa nisi obrnil. Obrnjena reakcija ima nasprotni predznak $\Delta H$.« -/
theorem k2_brez_obrata {ι : Type} [Fintype ι] (H r : ι → ℝ) (h : rH H r = -50) : 2 * rH H r = -100 ∧ rH H (fun i => 2 * -r i) ≠ -100 ∧ rH H (fun i => -r i) = -rH H r := by
  rw [veckratnik, obrnjena, h]; norm_num
example := k2_brez_obrata (fun _ : Fin 1 => -50) (fun _ => 1) (by norm_num [rH])
/-- Preveri se 2, napaka: obrnjen predznak brez množenja z 2.
trditev: UNI-ULFKKT-KEMIJA/termokemija#k2-brez-koeficienta
besedilo: »Predznak si pravilno obrnil, pozabil pa si, da so koeficienti $2$; pomnožena enačba ima pomnoženo $\Delta H$.« -/
theorem k2_brez_koeficienta {ι : Type} [Fintype ι] (H r : ι → ℝ) (h : rH H r = -50) : rH H (fun i => -r i) = 50 ∧ rH H (fun i => 2 * -r i) ≠ 50 := by
  rw [veckratnik, obrnjena, h]; norm_num
example := k2_brez_koeficienta (fun _ : Fin 1 => -50) (fun _ => 1) (by norm_num [rH])
/-- Preveri se 2: 2 B → 2 A je dvakratnik obrnjene reakcije.
trditev: UNI-ULFKKT-KEMIJA/termokemija#k2-izid
besedilo: »Obrat reakcije zamenja predznak ($+50$), množenje z $2$ podvoji vrednost: $+100\,\mathrm{kJ/mol}$.« -/
theorem k2_izid {ι : Type} [Fintype ι] (H r : ι → ℝ) (h : rH H r = -50) : rH H (fun i => -r i) = 50 ∧ rH H (fun i => 2 * -r i) = 100 := by
  rw [veckratnik, obrnjena, h]; norm_num
example := k2_izid (fun _ : Fin 1 => -50) (fun _ => 1) (by norm_num [rH])
/-- Preveri se 3, napaka: reaktanti minus produkti za razkroj apnenca.
trditev: UNI-ULFKKT-KEMIJA/termokemija#k3-vrstni-red
besedilo: »Odštel si reaktante minus produkte. Pravilo je produkti minus reaktanti; obrnjen vrstni red da napačen predznak.« -/
theorem k3_vrstni_red (H : S → ℝ) (h : Tabela H) : fH H .CaCO3 - (fH H .CaO + fH H .CO2) = -178.3 ∧ rH H apno = fH H .CaO + fH H .CO2 - fH H .CaCO3 := by
  rw [(vrednosti h).2.2.2.2.1, h, h, h]; norm_num [tf]
example := k3_vrstni_red tf tabela_tf
/-- Preveri se 3, napaka: vsota vseh treh vrednosti je −2235,5 in ni reakcijska entalpija.
trditev: UNI-ULFKKT-KEMIJA/termokemija#k3-vsota
besedilo: »Seštel si vse tri tvorbene entalpije. Tvorbene entalpije reaktantov se odštevajo, ker reaktante v mislih najprej razgradimo v elemente.« -/
theorem k3_vsota (H : S → ℝ) (h : Tabela H) : fH H .CaCO3 + fH H .CaO + fH H .CO2 = -2235.5 ∧ rH H apno ≠ -2235.5 := by
  rw [(vrednosti h).2.2.2.2.1, h, h, h]; norm_num [tf]
example := k3_vsota tf tabela_tf
/-- Preveri se 3: reakcijska entalpija razkroja apnenca in napačni vrednosti.
trditev: UNI-ULFKKT-KEMIJA/termokemija#k3-izid
besedilo: »$\Delta_\mathrm{r}H^\circ = (-635{,}1 - 393{,}5) - (-1206{,}9) = +178{,}3\,\mathrm{kJ/mol}$. Razkroj apnenca je endotermen, zato apnenice potrebujejo veliko toplote. $-178{,}3$ dobiš z obrnjenim odštevanjem, $-2235{,}5$ s seštevanjem vseh vrednosti.« -/
theorem k3_izid (H : S → ℝ) (h : Tabela H) : rH H apno = (-635.1 - 393.5) - (-1206.9) ∧ rH H apno = 178.3 ∧ 0 < rH H apno ∧ (-1206.9 - (-635.1 - 393.5) : ℝ) = -178.3 ∧
    (-635.1 - 393.5 + -1206.9 : ℝ) = -2235.5 := by rw [(vrednosti h).2.2.2.2.1]; norm_num
example := k3_izid tf tabela_tf
/-- Preveri se 4, napaka: toplota pri stalni prostornini je ΔU; od ΔH se pri spremembi pV razlikuje.
trditev: UNI-ULFKKT-KEMIJA/termokemija#k4-zamenjava
besedilo: »pri stalni prostornini je toplota enaka $\Delta U$, pri stalnem tlaku $\Delta H$« -/
theorem k4_zamenjava : (∀ U₁ U₂ p₁ p₂ V q w : ℝ, U₂ - U₁ = q + w → w = -p₁ * (V - V) → U₂ - U₁ = q ∧ ((U₂ + p₂ * V) - (U₁ + p₁ * V) = q ↔ p₂ * V = p₁ * V)) ∧
    ∀ U₁ U₂ p V₁ V₂ q w : ℝ, StalniTlak U₁ U₂ p V₁ V₂ q w → (U₂ + p * V₂) - (U₁ + p * V₁) = q := by
  refine ⟨fun U₁ U₂ p₁ p₂ V q w h hw => ?_, fun _ _ _ _ _ _ _ h => dH_q h⟩
  have e := (stalna_prostornina U₁ U₂ p₁ V V q w h hw rfl).2.2
  exact ⟨e, by constructor <;> intro h <;> linarith⟩
example := k4_zamenjava.1 0 1 1 2 1 1 0 (by norm_num) (by norm_num)
example := k4_zamenjava.2 _ _ _ _ _ _ _ tlak_prica
/-- Preveri se 4: stopnje r_j seštete dajo reakcijo r; pri stalni prostornini je toplota ΔU.
trditev: UNI-ULFKKT-KEMIJA/termokemija#k4-izid
besedilo: »Ker je entalpija funkcija stanja, je skupna $\Delta H$ večstopenjske reakcije enaka vsoti $\Delta H$ posameznih stopenj. Pri stalni prostornini je toplota enaka $\Delta U$, ne $\Delta H$.« -/
theorem k4_izid {ι κ : Type} [Fintype ι] (J : Finset κ) (rj : κ → ι → ℝ) (r H : ι → ℝ) (h : ∀ i, r i = ∑ j ∈ J, rj j i) (U₁ U₂ p₁ p₂ V q w : ℝ) (hU : U₂ - U₁ = q + w)
    (hw : w = -p₁ * (V - V)) (hp : p₁ * V ≠ p₂ * V) : rH H r = ∑ j ∈ J, rH H (rj j) ∧ U₂ - U₁ = q ∧ (U₂ + p₂ * V) - (U₁ + p₁ * V) ≠ q := by
  obtain ⟨a, b⟩ := k4_zamenjava.1 U₁ U₂ p₁ p₂ V q w hU hw
  exact ⟨hess J rj r H h, a, fun e => hp (b.1 e).symm⟩
example := k4_izid (Finset.univ) (![rCO, rb] : Fin 2 → S → ℝ) ra tf hess_prica 0 1 1 2 1 1 0 (by norm_num) (by norm_num) (by norm_num)
/-- Preveri se 5, napaka: masa krat molska entalpija je 1028; pravilno je množina krat molska entalpija.
trditev: UNI-ULFKKT-KEMIJA/termokemija#k5-masa
besedilo: »Maso si pomnožil z molsko entalpijo. $\Delta H$ velja na mol, zato maso najprej pretvori v množino.« -/
theorem k5_masa : (40.0 * 25.7 : ℝ) = 1028 ∧ (40.0 / 80.04 * 25.7 : ℝ) ≠ 1028 := by norm_num
/-- Preveri se 5, napaka: pri stalnem tlaku pozitivna ΔH pomeni prejeto toploto sistema; okolica prejme −q < 0.
trditev: UNI-ULFKKT-KEMIJA/termokemija#k5-predznak
besedilo: »Pozitivna $\Delta H$ pomeni, da sistem toploto prejema. Obkladek jo jemlje okolici, zato hladi.« -/
theorem k5_predznak (U₁ U₂ p V₁ V₂ q w qo : ℝ) (h : StalniTlak U₁ U₂ p V₁ V₂ q w) (ho : q + qo = 0) (hH : 0 < (U₂ + p * V₂) - (U₁ + p * V₁)) : 0 < q ∧ qo < 0 := by
  rw [dH_q h] at hH; exact ⟨hH, by linarith⟩
example := k5_predznak 0 1 1 1 1 1 0 (-1) ⟨by norm_num, by norm_num⟩ (by norm_num) (by norm_num)
/-- Preveri se 5: množina 40,0 g amonijevega nitrata in prejeta toplota.
trditev: UNI-ULFKKT-KEMIJA/termokemija#k5-izid
besedilo: »$n = 40{,}0/80{,}04 = 0{,}4998\,\mathrm{mol}$, $q = 0{,}4998 \cdot 25{,}7\,\mathrm{kJ} \approx 12{,}8\,\mathrm{kJ}$. Raztapljanje je endotermno, zato raztopina toploto jemlje gležnju.« -/
theorem k5_izid (n : ℝ) (h : n * 80.04 = 40.0) : |n - 0.4998| ≤ 0.00005 ∧ |n * 25.7 - 12.8| ≤ 0.05 ∧ |(0.4998 * 25.7 : ℝ) - 12.8| ≤ 0.05 ∧ 0 < n * 25.7 := by
  have : n = 40.0 / 80.04 := by rw [eq_div_iff (by norm_num)]; exact h
  rw [this]; norm_num [abs_le]
example := k5_izid (40.0 / 80.04) (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_KEMIJA.Termokemija
