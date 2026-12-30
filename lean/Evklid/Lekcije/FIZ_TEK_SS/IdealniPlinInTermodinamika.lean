/-
vir: content/lessons/FIZ-TEK-SS/idealni-plin-in-termodinamika.md
sha256: caf527f9afe5c37b0d9e32fa1ba5c1d1da8b39f3c9c11ff7a4f670be35c348aa
Model: količine so realna števila v osnovnih enotah SI; kjer lekcija računa v bar, L, kPa, min, to pove docstring (1 kPa·L = 1 J je
dokazano posebej). `kelvin t` = t + 273 je absolutna temperatura (zaokrožena kot v lekciji), `absolutni pn p0` = pn + p0 absolutni tlak,
R = 8,314. `Plin n p V T` pove, da so vse štiri količine pozitivne in velja plinska enačba pV = nRT. `delo p V₁ V₂` je delo plina,
integral tlaka po prostornini (da to res sledi iz moči p·dV/dt in je ploščina pod krivuljo, je dokazano). `Wn f n T` = f/2·nRT je notranja
energija, f = 3 za enoatomni in f = 5 za dvoatomni plin. Prvi zakon Q = ΔW + A je predpostavka.
Ni v Leanu: goli zapisi T = t + 273, p = p_nad + p₀, pV = nRT, W_n in prvega zakona (so definicije ali zakoni, uporabljeni v izrekih), da je
notranja energija vsota kinetičnih energij molekul, vedenje molekul, simulacija (dokazani sta le ploščini), risbe, napačni koraki in
vrstni red v kvizu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_SS.IdealniPlinInTermodinamika

open MeasureTheory

/-- Splošna plinska konstanta v J/(mol K). -/
noncomputable def R : ℝ := 8.314

/-- Absolutna temperatura iz stopinj Celzija. -/
def kelvin (t : ℝ) : ℝ := t + 273

/-- Absolutni tlak iz nadtlaka in zračnega tlaka. -/
def absolutni (pn p0 : ℝ) : ℝ := pn + p0

/-- Stanje idealnega plina: pozitivne količine in plinska enačba. -/
def Plin (n p V T : ℝ) : Prop := 0 < n ∧ 0 < p ∧ 0 < V ∧ 0 < T ∧ p * V = n * R * T

/-- Delo plina pri spremembi prostornine od `V₁` do `V₂`, ko je tlak pri prostornini `V` enak `p V`. -/
noncomputable def delo (p : ℝ → ℝ) (V₁ V₂ : ℝ) : ℝ := ∫ V in V₁..V₂, p V

/-- Notranja energija idealnega plina (f = 3 enoatomni, f = 5 dvoatomni). -/
noncomputable def Wn (f n T : ℝ) : ℝ := f / 2 * n * R * T

/-- R je pozitivna.
pomozno -/
theorem R_poz : 0 < R := by unfold R; norm_num

/-- Priča: plin s poljubnimi pozitivnimi n, V, T.
pomozno -/
theorem plin_obstaja {n V T : ℝ} (hn : 0 < n) (hV : 0 < V) (hT : 0 < T) : Plin n (n * R * T / V) V T := by
  have := R_poz
  exact ⟨hn, by positivity, hV, hT, by field_simp⟩

/-! ## Temperatura in tlak -/

/-- Račun s stopinjami Celzija da negativen tlak, absolutni tlak plina pa je vedno pozitiven.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#negativni-tlak
besedilo: »Dobi negativen tlak, kar je nesmisel« -/
theorem negativni_tlak : (0.90 * (-5 / 20) : ℝ) < 0 ∧ ∀ n p V T : ℝ, Plin n p V T → 0 < p :=
  ⟨by norm_num, fun _ _ _ _ h => h.2.1⟩

example := negativni_tlak.2 1 (1 * R * 1 / 1) 1 1 (plin_obstaja one_pos one_pos one_pos)

/-- Pretvorba v kelvine; razmerje je pod 1 in nad 0,9.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#kelvini
besedilo: »Pri $20\,°\mathrm{C}$ je $T = 293\,\mathrm{K}$, pri $-5\,°\mathrm{C}$ je $T = 268\,\mathrm{K}$. Razmerje $\frac{268}{293}$ je malo pod $1$, ne negativno.« -/
theorem kelvini : kelvin 20 = 293 ∧ kelvin (-5) = 268 ∧ (268 / 293 : ℝ) < 1 ∧ (0.9 : ℝ) < 268 / 293 := by
  norm_num [kelvin]

/-- Nadtlak 0 bar pri zračnem tlaku 1 bar.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#prazna-zoga
besedilo: »Prazna žoga ima nadtlak $0$, v njej pa je še vedno zrak s tlakom $1\,\mathrm{bar}$.« -/
theorem prazna_zoga : absolutni 0 1 = 1 := by norm_num [absolutni]

/-- Pri stalni prostornini je p/T stalen.
pomozno -/
theorem izohorna {n p₁ p₂ V T₁ T₂ : ℝ} (h1 : Plin n p₁ V T₁) (h2 : Plin n p₂ V T₂) : p₁ / T₁ = p₂ / T₂ := by
  obtain ⟨-, -, hV, hT1, e1⟩ := h1
  obtain ⟨-, -, -, hT2, e2⟩ := h2
  rw [div_eq_div_iff hT1.ne' hT2.ne']
  exact mul_left_cancel₀ hV.ne' (by linear_combination T₂ * e1 - T₁ * e2)

/-- Segrevanje z 10 °C na 20 °C pri stalni prostornini: temperatura in tlak zrasteta za isti delež, 3,5 % na eno decimalko.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#se-ne-podvoji
besedilo: »Ne. Absolutna temperatura zraste z $283\,\mathrm{K}$ na $293\,\mathrm{K}$, kar je le za $3{,}5\,\%$. Za toliko zraste tudi absolutni tlak.« -/
theorem se_ne_podvoji (n p₁ p₂ V : ℝ) (h1 : Plin n p₁ V (kelvin 10)) (h2 : Plin n p₂ V (kelvin 20)) :
    kelvin 10 = 283 ∧ kelvin 20 = 293 ∧ |(kelvin 20 - kelvin 10) / kelvin 10 * 100 - 3.5| < 0.05 ∧
      (p₂ - p₁) / p₁ = (kelvin 20 - kelvin 10) / kelvin 10 ∧ p₂ ≠ 2 * p₁ := by
  have h := izohorna h1 h2
  have hp := h1.2.1
  have e1 : kelvin 10 = 283 := by norm_num [kelvin]
  have e2 : kelvin 20 = 293 := by norm_num [kelvin]
  rw [e1, e2] at h ⊢
  have h' : p₂ = 293 / 283 * p₁ := by linarith
  refine ⟨rfl, rfl, by norm_num [abs_lt], ?_, by intro hc; linarith⟩
  rw [h']; field_simp

example := se_ne_podvoji 1 _ _ 1 (plin_obstaja one_pos one_pos (by norm_num [kelvin])) (plin_obstaja one_pos one_pos (by norm_num [kelvin]))

/-! ## Plinska enačba -/

/-- Isti zaprti plin (n moli) v dveh stanjih.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#zaprt-plin
besedilo: »$$\frac{p_1 V_1}{T_1} = \frac{p_2 V_2}{T_2}$$« -/
theorem zaprt_plin (n p₁ V₁ T₁ p₂ V₂ T₂ : ℝ) (h1 : Plin n p₁ V₁ T₁) (h2 : Plin n p₂ V₂ T₂) :
    p₁ * V₁ / T₁ = p₂ * V₂ / T₂ := by
  rw [h1.2.2.2.2, h2.2.2.2.2, mul_div_assoc, mul_div_assoc, div_self h1.2.2.2.1.ne', div_self h2.2.2.2.1.ne']

example := zaprt_plin 1 _ 1 1 _ 2 3 (plin_obstaja one_pos one_pos one_pos) (plin_obstaja one_pos two_pos (by norm_num))

/-- Pri stalni temperaturi je produkt pV enak.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#izotermna
besedilo: »| izotermna | $T$ | $pV$ stalen |« -/
theorem izotermna (n p₁ V₁ p₂ V₂ T : ℝ) (h1 : Plin n p₁ V₁ T) (h2 : Plin n p₂ V₂ T) : p₁ * V₁ = p₂ * V₂ := by
  rw [h1.2.2.2.2, h2.2.2.2.2]

example := izotermna 1 _ 1 _ 2 1 (plin_obstaja one_pos one_pos one_pos) (plin_obstaja one_pos two_pos one_pos)

/-- Pri stalnem tlaku je kvocient V/T enak.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#izobarna
besedilo: »| izobarna | $p$ | $V/T$ stalen |« -/
theorem izobarna (n p V₁ T₁ V₂ T₂ : ℝ) (h1 : Plin n p V₁ T₁) (h2 : Plin n p V₂ T₂) : V₁ / T₁ = V₂ / T₂ := by
  have h := zaprt_plin n p V₁ T₁ p V₂ T₂ h1 h2
  rw [mul_div_assoc, mul_div_assoc] at h
  exact mul_left_cancel₀ h1.2.1.ne' h

example := izobarna 1 R 1 1 2 2 ⟨one_pos, R_poz, one_pos, one_pos, by ring⟩ ⟨one_pos, R_poz, two_pos, two_pos, by ring⟩

/-- Pri stalni prostornini je kvocient p/T enak.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#izohorna
besedilo: »| izohorna | $V$ | $p/T$ stalen |« -/
theorem izohorna_zveza (n V p₁ T₁ p₂ T₂ : ℝ) (h1 : Plin n p₁ V T₁) (h2 : Plin n p₂ V T₂) : p₁ / T₁ = p₂ / T₂ :=
  izohorna h1 h2

example := izohorna_zveza 1 1 _ 1 _ 2 (plin_obstaja one_pos one_pos one_pos) (plin_obstaja one_pos one_pos two_pos)

/-! ## Delo plina -/

/-- Bat s ploščino S se pri stalnem tlaku premakne za ds: delo sile F = pS je F·ds = pS·ds, sprememba prostornine je S·ds.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#delo-bata
besedilo: »Plin v valju potiska bat s ploščino $S$ s silo $F = pS$. Če se bat pri stalnem tlaku premakne za $\Delta s$, plin opravi delo $F\,\Delta s = pS\,\Delta s$. Ker je $S\,\Delta s = \Delta V$, je **delo plina** pri stalnem tlaku« -/
theorem delo_bata (p S ds dV F : ℝ) (hF : F = p * S) (hV : dV = S * ds) : F * ds = p * S * ds ∧ F * ds = p * dV := by
  subst hF hV; exact ⟨rfl, by ring⟩

example := delo_bata 100000 0.01 0.1 0.001 1000 (by norm_num) (by norm_num)

/-- Delo pri stalnem tlaku.
pomozno -/
theorem delo_stalno (p V₁ V₂ : ℝ) : delo (fun _ => p) V₁ V₂ = p * (V₂ - V₁) := by
  simp [delo, mul_comm]

/-- Delo kot integral tlaka po prostornini pri stalnem tlaku.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#izobarno-delo
besedilo: »$$A_\mathrm{pl} = p\,\Delta V$$« -/
theorem izobarno_delo (p V₁ V₂ dV : ℝ) (h : V₁ + dV = V₂) : delo (fun _ => p) V₁ V₂ = p * dV := by
  rw [delo_stalno, ← h]; ring

example := izobarno_delo 100 1 3 2 (by norm_num)

/-- Brez spremembe prostornine ni dela pri nobenem tlaku. Če se prostornina V(t) spreminja od časa 0 do τ in je moč plina p(V)·V'(t), je opravljeno delo integral tlaka po prostornini, ta pa (pri raztezanju) enak ploščini lika med osjo V in krivuljo p(V).
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#delo-ploscina
besedilo: »Plin, ki se ne razširi, ne opravi dela, ne glede na to, kako velik tlak ima. Kadar se tlak spreminja, je delo plina enako **ploščini pod krivuljo v $p$–$V$ diagramu**.« -/
theorem delo_ploscina (p : ℝ → ℝ) (hp : Continuous p) :
    (∀ V, delo p V V = 0) ∧
      (∀ (V V' : ℝ → ℝ) (τ : ℝ), (∀ t, HasDerivAt V (V' t) t) → Continuous V' →
        ∫ t in (0 : ℝ)..τ, p (V t) * V' t = delo p (V 0) (V τ)) ∧
      ∀ V₁ V₂, V₁ ≤ V₂ → (∀ V, 0 ≤ p V) →
        volume (regionBetween (fun _ => 0) p (Set.Ioc V₁ V₂)) = ENNReal.ofReal (delo p V₁ V₂) := by
  refine ⟨fun V => by simp [delo], fun V V' τ h hc => ?_, fun V₁ V₂ hV h0 => ?_⟩
  · exact intervalIntegral.integral_comp_mul_deriv (fun t _ => h t) hc.continuousOn hp
  · rw [Measure.volume_eq_prod, volume_regionBetween_eq_integral (by simp) (hp.integrableOn_Ioc) measurableSet_Ioc
      (fun x _ => h0 x), delo, intervalIntegral.integral_of_le hV]
    congr 1
    exact integral_congr_ae (Filter.Eventually.of_forall fun x => by simp)

example := (delo_ploscina (fun _ => 1) continuous_const).2.2 1 3 (by norm_num) (fun _ => by norm_num)

/-- Delo pri izotermni spremembi.
pomozno -/
theorem delo_izotermno {n T V₁ V₂ : ℝ} (h1 : 0 < V₁) (h2 : 0 < V₂) :
    delo (fun V => n * R * T / V) V₁ V₂ = n * R * T * Real.log (V₂ / V₁) := by
  unfold delo
  simp only [div_eq_mul_inv]
  rw [intervalIntegral.integral_const_mul, integral_inv_of_pos h1 h2, div_eq_mul_inv]

/-- Izotermno delo (tlak iz plinske enačbe je nRT/V), izohorno delo in delo pri stiskanju (V₂ < V₁, tlak pozitiven).
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#dela-po-spremembah
besedilo: »Pri izotermni spremembi je delo $A_\mathrm{pl} = nRT\ln\frac{V_2}{V_1}$, pri izohorni nič. Ko plin stiskamo, je $\Delta V < 0$ in delo plina negativno: tedaj okolica opravi delo na plinu.« -/
theorem dela_po_spremembah :
    (∀ (n T V₁ V₂ : ℝ) (p : ℝ → ℝ), 0 < V₁ → 0 < V₂ → (∀ V ∈ Set.uIcc V₁ V₂, Plin n (p V) V T) →
        delo p V₁ V₂ = n * R * T * Real.log (V₂ / V₁)) ∧
      (∀ (p : ℝ → ℝ) (V : ℝ), delo p V V = 0) ∧
      ∀ (p : ℝ → ℝ) (V₁ V₂ : ℝ), Continuous p → (∀ V, 0 < p V) → V₂ - V₁ < 0 → delo p V₁ V₂ < 0 := by
  refine ⟨fun n T V₁ V₂ p h1 h2 h => ?_, fun p V => by simp [delo], fun p V₁ V₂ hc hp hV => ?_⟩
  · rw [← delo_izotermno h1 h2]
    refine intervalIntegral.integral_congr fun V hV => ?_
    have := h V hV
    show p V = n * R * T / V
    rw [eq_div_iff this.2.2.1.ne', this.2.2.2.2]
  · unfold delo
    rw [intervalIntegral.integral_symm]
    have := intervalIntegral.intervalIntegral_pos_of_pos (hc.intervalIntegrable V₂ V₁) hp (by linarith)
    linarith

example := dela_po_spremembah.2.2 (fun _ => 1) 3 1 continuous_const (fun _ => one_pos) (by norm_num)

/-- Od 1 L do 3 L z začetnim tlakom 100 kPa (kPa·L = J): izobarno 200 J, izotermno (pV = 100 J) 110 J na celo število.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#simulacija
besedilo: »plin pride do iste končne prostornine, a pri izobarni opravi približno $200\,\mathrm{J}$, pri izotermni le okoli $110\,\mathrm{J}$« -/
theorem simulacija : delo (fun _ => 100) 1 3 = 200 ∧ |delo (fun V => 100 / V) 1 3 - 110| < 0.5 := by
  refine ⟨by rw [delo_stalno]; norm_num, ?_⟩
  have h : delo (fun V => 100 / V) 1 3 = 100 * Real.log 3 := by
    unfold delo
    simp only [div_eq_mul_inv]
    rw [intervalIntegral.integral_const_mul, integral_inv_of_pos one_pos (by norm_num), div_one]
  have h1 := Real.log_three_gt_d9
  have h2 := Real.log_three_lt_d9
  rw [h, abs_lt]; constructor <;> linarith

/-! ## Notranja energija in prvi zakon -/

/-- Zapisa prvega zakona sta enakovredna, ko je A = −A_pl.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#drugi-zapis
besedilo: »V nekaterih učbenikih piše $\Delta W_n = Q + A$, kjer je $A = -A_\mathrm{pl}$ delo, ki ga na plinu opravi okolica. Vsebina je ista, pazi le na predznak.« -/
theorem drugi_zapis (Q dW A Apl : ℝ) (hA : A = -Apl) : dW = Q + A ↔ Q = dW + Apl := by
  subst hA; constructor <;> intro h <;> linarith

example := drugi_zapis 208 125 (-83) 83 (by norm_num)

/-- Izotermno raztezanje: notranja energija se ne spremeni, zato je po prvem zakonu Q = A, delo pa je pozitivno.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#izotermno-raztezanje
besedilo: »Ker je $T$ stalna, je $\Delta W_n = 0$, zato $Q = A_\mathrm{pl} > 0$. Vsa prejeta toplota gre za delo« -/
theorem izotermno_raztezanje (f n T V₁ V₂ Q A : ℝ) (hn : 0 < n) (hT : 0 < T) (h1 : 0 < V₁) (hV : V₁ < V₂)
    (hA : A = delo (fun V => n * R * T / V) V₁ V₂) (hQ : Q = (Wn f n T - Wn f n T) + A) :
    Wn f n T - Wn f n T = 0 ∧ Q = A ∧ 0 < A := by
  refine ⟨sub_self _, by rw [hQ, sub_self, zero_add], ?_⟩
  have := R_poz
  rw [hA, delo_izotermno h1 (h1.trans hV)]
  exact mul_pos (by positivity) (Real.log_pos ((one_lt_div h1).mpr hV))

example := izotermno_raztezanje 3 1 1 1 2 _ _ one_pos one_pos one_pos one_lt_two rfl rfl

/-- Notranja energija raste s temperaturo.
pomozno -/
theorem Wn_raste {f n T₁ T₂ : ℝ} (hf : 0 < f) (hn : 0 < n) : 0 < Wn f n T₂ - Wn f n T₁ ↔ T₁ < T₂ := by
  have := R_poz
  have e : Wn f n T₂ - Wn f n T₁ = f / 2 * n * R * (T₂ - T₁) := by unfold Wn; ring
  rw [e, mul_pos_iff_of_pos_left (by positivity), sub_pos]

/-- Brez izmenjave toplote (Q = 0): sprememba notranje energije je −A; pri stiskanju (V₂ < V₁, tlak pozitiven) je delo negativno, energija in temperatura pa zrasteta.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#hitro-stiskanje
besedilo: »pri hitrem stiskanju toplota ne uspe uiti, $Q = 0$. Tedaj je $\Delta W_n = -A_\mathrm{pl}$. Pri stiskanju je $A_\mathrm{pl} < 0$, zato $\Delta W_n > 0$ in plin se segreje.« -/
theorem hitro_stiskanje (f n T₁ T₂ V₁ V₂ Q A : ℝ) (p : ℝ → ℝ) (hf : 0 < f) (hn : 0 < n) (hc : Continuous p) (hp : ∀ V, 0 < p V)
    (hA : A = delo p V₁ V₂) (hQ : Q = (Wn f n T₂ - Wn f n T₁) + A) (h0 : Q = 0) (hV : V₂ < V₁) :
    Wn f n T₂ - Wn f n T₁ = -A ∧ A < 0 ∧ 0 < Wn f n T₂ - Wn f n T₁ ∧ T₁ < T₂ := by
  have hA0 : A < 0 := by rw [hA]; exact dela_po_spremembah.2.2 p V₁ V₂ hc hp (by linarith)
  have hW : Wn f n T₂ - Wn f n T₁ = -A := by linarith
  have hW0 : 0 < Wn f n T₂ - Wn f n T₁ := by linarith
  exact ⟨hW, hA0, hW0, (Wn_raste hf hn).mp hW0⟩

/-- Priča za stiskanje brez izmenjave toplote.
pomozno -/
theorem stiskanje_prica : (0 : ℝ) = (Wn 3 1 (1 + 2 / (3 * R)) - Wn 3 1 1) + delo (fun _ => 1) 3 2 := by
  have := R_poz
  rw [delo_stalno]; unfold Wn; field_simp; ring

example := hitro_stiskanje 3 1 1 (1 + 2 / (3 * R)) 3 2 0 _ (fun _ => 1) (by norm_num) one_pos continuous_const (fun _ => one_pos)
  rfl stiskanje_prica rfl (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1: izohorna sprememba in absolutni tlak v obeh stanjih iz nadtlakov.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer1-obrazec
besedilo: »$\dfrac{p_1}{T_1} = \dfrac{p_2}{T_2}$ (izohorna sprememba), $p = p_\mathrm{nad} + p_0$« -/
theorem primer1_obrazec (n V T₁ T₂ pn₁ pn₂ p0 : ℝ) (h1 : Plin n (absolutni pn₁ p0) V T₁) (h2 : Plin n (absolutni pn₂ p0) V T₂) :
    absolutni pn₁ p0 / T₁ = absolutni pn₂ p0 / T₂ ∧ (pn₁ + p0) / T₁ = (pn₂ + p0) / T₂ :=
  ⟨izohorna h1 h2, izohorna h1 h2⟩

example := primer1_obrazec 1 R 2 3 1 2 1 ⟨one_pos, by norm_num [absolutni], R_poz, two_pos, by norm_num [absolutni]; ring⟩
  ⟨one_pos, by norm_num [absolutni], R_poz, by norm_num, by norm_num [absolutni]; ring⟩

/-- Primer 1: absolutni tlak v bar.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer1-tlak
besedilo: »Absolutni tlak: $p_1 = 0{,}90\,\mathrm{bar} + 1{,}00\,\mathrm{bar} = 1{,}90\,\mathrm{bar}$.« -/
theorem primer1_tlak : absolutni 0.90 1.00 = 1.90 := by norm_num [absolutni]

/-- Primer 1: 20 °C in −5 °C v kelvinih.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer1-temperaturi
besedilo: »Absolutni temperaturi: $T_1 = 293\,\mathrm{K}$, $T_2 = 268\,\mathrm{K}$.« -/
theorem primer1_temperaturi : kelvin 20 = 293 ∧ kelvin (-5) = 268 := by norm_num [kelvin]

/-- Primer 1: končni absolutni tlak v bar iz stanj plina, zaokrožen na dve decimalki.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer1-koncni-tlak
besedilo: »$p_2 = p_1 \dfrac{T_2}{T_1} = 1{,}90 \cdot \dfrac{268}{293}\,\mathrm{bar} \approx 1{,}74\,\mathrm{bar}$.« -/
theorem primer1_koncni_tlak (n V k p₂ : ℝ) (hk : 0 < k) (h1 : Plin n (1.90 * k) V 293) (h2 : Plin n (p₂ * k) V 268) :
    p₂ = 1.90 * (268 / 293) ∧ |p₂ - 1.74| < 0.005 := by
  have h := izohorna h1 h2
  have e : p₂ = 1.90 * (268 / 293) := by
    refine mul_right_cancel₀ hk.ne' ?_
    linarith
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩

example := primer1_koncni_tlak 1 (293 * R / 1.90) 1 (1.90 * (268 / 293)) one_pos
  ⟨one_pos, by norm_num, by have := R_poz; positivity, by norm_num, by ring⟩
  ⟨one_pos, by norm_num, by have := R_poz; positivity, by norm_num, by ring⟩

/-- Primer 1: nadtlak v bar iz zaokroženega absolutnega tlaka.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer1-nadtlak
besedilo: »Nazaj v nadtlak: $p_\mathrm{nad,2} = 1{,}74\,\mathrm{bar} - 1{,}00\,\mathrm{bar} = 0{,}74\,\mathrm{bar}$.« -/
theorem primer1_nadtlak (pn : ℝ) (h : absolutni pn 1.00 = 1.74) : pn = 1.74 - 1.00 ∧ pn = 0.74 := by
  unfold absolutni at h; constructor <;> linarith

example := primer1_nadtlak 0.74 (by norm_num [absolutni])

/-- Primer 1: nadtlak v bar neposredno iz podatkov naloge, na dve decimalki, in primerjava z mejo sodnika.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer1-odgovor
besedilo: »žoga ima pri $-5\,°\mathrm{C}$ nadtlak $0{,}74\,\mathrm{bar}$, kar je več od $0{,}60\,\mathrm{bar}$.« -/
theorem primer1_odgovor (pn : ℝ) (h : absolutni 0.90 1.00 / kelvin 20 = absolutni pn 1.00 / kelvin (-5)) :
    |pn - 0.74| < 0.005 ∧ 0.60 < pn := by
  norm_num [absolutni, kelvin] at h
  rw [abs_lt]
  refine ⟨⟨?_, ?_⟩, ?_⟩ <;> linarith

example := primer1_odgovor (1.90 * (268 / 293) - 1) (by norm_num [absolutni, kelvin])

/-! ## Primer 2 -/

/-- Primer 2: izobarna sprememba enoatomnega plina od (V₁, T₁) do (V₂, T₂), toplota po prvem zakonu.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer2-obrazec
besedilo: »$A_\mathrm{pl} = p\,\Delta V = nR\,\Delta T$ (izobarno), $\Delta W_n = \dfrac{3}{2}nR\,\Delta T$, $Q = \Delta W_n + A_\mathrm{pl}$« -/
theorem primer2_obrazec (n p V₁ T₁ V₂ T₂ Q : ℝ) (h1 : Plin n p V₁ T₁) (h2 : Plin n p V₂ T₂)
    (hQ : Q = (Wn 3 n T₂ - Wn 3 n T₁) + delo (fun _ => p) V₁ V₂) :
    delo (fun _ => p) V₁ V₂ = p * (V₂ - V₁) ∧ p * (V₂ - V₁) = n * R * (T₂ - T₁) ∧
      Wn 3 n T₂ - Wn 3 n T₁ = 3 / 2 * n * R * (T₂ - T₁) ∧ Q = 3 / 2 * n * R * (T₂ - T₁) + n * R * (T₂ - T₁) := by
  have e1 := h1.2.2.2.2
  have e2 := h2.2.2.2.2
  have e3 : p * (V₂ - V₁) = n * R * (T₂ - T₁) := by linear_combination e2 - e1
  have e4 : Wn 3 n T₂ - Wn 3 n T₁ = 3 / 2 * n * R * (T₂ - T₁) := by unfold Wn; ring
  exact ⟨delo_stalno _ _ _, e3, e4, by rw [hQ, e4, delo_stalno, e3]⟩

example := primer2_obrazec 1 R 1 1 2 2 _ ⟨one_pos, R_poz, one_pos, one_pos, by ring⟩ ⟨one_pos, R_poz, two_pos, two_pos, by ring⟩ rfl

/-- Primer 2: delo helija pri segrevanju s 300 K na 400 K pri stalnem tlaku, ne glede na prostornini.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer2-delo
besedilo: »Iz plinske enačbe pri stalnem tlaku je $p\,\Delta V = nR\,\Delta T$, zato prostornine sploh ne potrebujemo: $A_\mathrm{pl} = 0{,}10 \cdot 8{,}314 \cdot 100\,\mathrm{J} = 83{,}14\,\mathrm{J}$.« -/
theorem primer2_delo (p V₁ V₂ : ℝ) (h1 : Plin 0.10 p V₁ 300) (h2 : Plin 0.10 p V₂ 400) :
    p * (V₂ - V₁) = 0.10 * R * (400 - 300) ∧ delo (fun _ => p) V₁ V₂ = 0.10 * 8.314 * 100 ∧
      delo (fun _ => p) V₁ V₂ = 83.14 := by
  have h := (primer2_obrazec _ _ _ _ _ _ _ h1 h2 rfl).2.1
  refine ⟨h, ?_, ?_⟩ <;> rw [delo_stalno, h] <;> norm_num [R]

/-- Priča: 0,10 mol plina pri 100 kPa.
pomozno -/
theorem helij_prica (T : ℝ) (hT : 0 < T) : Plin 0.10 100000 (0.10 * R * T / 100000) T := by
  have := R_poz
  exact ⟨by norm_num, by norm_num, by positivity, hT, by field_simp⟩

example := primer2_delo 100000 _ _ (helij_prica 300 (by norm_num)) (helij_prica 400 (by norm_num))

/-- Primer 2: sprememba prostornine v m³ na dve veljavni mesti in v litrih (1 L = 0,001 m³).
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer2-prostornina
besedilo: »Za občutek: $\Delta V = \dfrac{83{,}1\,\mathrm{J}}{100\,000\,\mathrm{Pa}} \approx 8{,}3 \cdot 10^{-4}\,\mathrm{m^3}$, to je $0{,}83\,\mathrm{L}$.« -/
theorem primer2_prostornina (dV : ℝ) (h : 100000 * dV = 83.1) :
    dV = 83.1 / 100000 ∧ |dV - 8.3 * 10 ^ (-4 : ℤ)| < 0.05 * 10 ^ (-4 : ℤ) ∧ |dV / 0.001 - 0.83| < 0.005 := by
  have e : dV = 83.1 / 100000 := by linarith
  rw [e]; norm_num [abs_lt]

example := primer2_prostornina (83.1 / 100000) (by norm_num)

/-- Primer 2: sprememba notranje energije, na eno decimalko.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer2-notranja
besedilo: »Notranja energija enoatomnega plina: $\Delta W_n = \dfrac{3}{2}nR\,\Delta T = \dfrac{3}{2} \cdot 83{,}14\,\mathrm{J} \approx 124{,}7\,\mathrm{J}$.« -/
theorem primer2_notranja : Wn 3 0.10 400 - Wn 3 0.10 300 = 3 / 2 * 0.10 * R * (400 - 300) ∧
    Wn 3 0.10 400 - Wn 3 0.10 300 = 3 / 2 * 83.14 ∧ |Wn 3 0.10 400 - Wn 3 0.10 300 - 124.7| < 0.05 := by
  norm_num [Wn, R, abs_lt]

/-- Primer 2: vsota zaokroženih vrednosti po prvem zakonu.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer2-toplota
besedilo: »Prvi zakon: $Q = 124{,}7\,\mathrm{J} + 83{,}1\,\mathrm{J} = 207{,}8\,\mathrm{J}$.« -/
theorem primer2_toplota (Q : ℝ) (h : Q = 124.7 + 83.1) : Q = 207.8 := by rw [h]; norm_num

example := primer2_toplota 207.8 (by norm_num)

/-- Primer 2: iz stanj plina in prvega zakona, na cel joule; delež toplote za segrevanje je 60 %.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer2-odgovor
besedilo: »plin opravi $83\,\mathrm{J}$ dela, notranja energija se poveča za $125\,\mathrm{J}$, prejeti mora $208\,\mathrm{J}$ toplote. Le $60\,\%$ toplote gre v segrevanje.« -/
theorem primer2_odgovor (p V₁ V₂ Q : ℝ) (h1 : Plin 0.10 p V₁ 300) (h2 : Plin 0.10 p V₂ 400)
    (hQ : Q = (Wn 3 0.10 400 - Wn 3 0.10 300) + delo (fun _ => p) V₁ V₂) :
    |delo (fun _ => p) V₁ V₂ - 83| < 0.5 ∧ |Wn 3 0.10 400 - Wn 3 0.10 300 - 125| < 0.5 ∧ |Q - 208| < 0.5 ∧
      (Wn 3 0.10 400 - Wn 3 0.10 300) / Q = 60 / 100 := by
  have e := (primer2_delo p V₁ V₂ h1 h2).2.2
  rw [hQ, e, primer2_notranja.2.1]
  norm_num [abs_lt]

example := primer2_odgovor 100000 _ _ _ (helij_prica 300 (by norm_num)) (helij_prica 400 (by norm_num)) rfl

/-! ## Primer 3 -/

/-- Primer 3: ista količina zraka pri stalni temperaturi.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer3-obrazec
besedilo: »izotermno: $p_1 V_1 = p_2 V_2$« -/
theorem primer3_obrazec (n p₁ V₁ p₂ V₂ T₁ T₂ : ℝ) (hT : T₁ = T₂) (h1 : Plin n p₁ V₁ T₁) (h2 : Plin n p₂ V₂ T₂) :
    p₁ * V₁ = p₂ * V₂ := by subst hT; exact izotermna n p₁ V₁ p₂ V₂ T₁ h1 h2

example := primer3_obrazec 1 _ 1 _ 2 1 1 rfl (plin_obstaja one_pos one_pos one_pos) (plin_obstaja one_pos two_pos one_pos)

/-- Primer 3: pri isti temperaturi je razmerje množin zraka enako razmerju produktov pV; produkti v bar·L.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer3-kolicina
besedilo: »Pri stalni temperaturi je količina zraka sorazmerna s produktom $pV$. Na začetku je v jeklenki $200 \cdot 12 = 2400\,\mathrm{bar\,L}$, ob rezervi $50 \cdot 12 = 600\,\mathrm{bar\,L}$. Porabi se sme razlika, $2400 - 600 = 1800\,\mathrm{bar\,L}$.« -/
theorem primer3_kolicina :
    (∀ n₁ p₁ V₁ n₂ p₂ V₂ T : ℝ, Plin n₁ p₁ V₁ T → Plin n₂ p₂ V₂ T → n₁ / n₂ = p₁ * V₁ / (p₂ * V₂)) ∧
      (200 * 12 : ℝ) = 2400 ∧ (50 * 12 : ℝ) = 600 ∧ (200 * 12 - 50 * 12 : ℝ) = 2400 - 600 ∧ (2400 - 600 : ℝ) = 1800 := by
  refine ⟨fun n₁ p₁ V₁ n₂ p₂ V₂ T h1 h2 => ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  have := R_poz
  have hT := h1.2.2.2.1
  have hn := h2.1
  rw [h1.2.2.2.2, h2.2.2.2.2]
  field_simp

example := primer3_kolicina.1 1 _ 1 2 _ 1 1 (plin_obstaja one_pos one_pos one_pos) (plin_obstaja two_pos one_pos one_pos)

/-- Primer 3: prostornina porabljenega zraka v L pri tlaku 3,0 bar iz pV = (200 − 50)·12.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer3-prostornina
besedilo: »Pri tlaku na globini ima ta zrak prostornino $V = \dfrac{1800\,\mathrm{bar\,L}}{3{,}0\,\mathrm{bar}} = 600\,\mathrm{L}$.« -/
theorem primer3_prostornina (V : ℝ) (h : 3.0 * V = (200 - 50) * 12) : V = 1800 / 3.0 ∧ V = 600 := by
  constructor <;> linarith

example := primer3_prostornina 600 (by norm_num)

/-- Primer 3: čas v minutah pri porabi 25 L na minuto.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer3-cas
besedilo: »Čas: $t_\mathrm{p} = \dfrac{600}{25}\,\mathrm{min} = 24\,\mathrm{min}$.« -/
theorem primer3_cas (t : ℝ) (h : 25 * t = 600) : t = 600 / 25 ∧ t = 24 := by constructor <;> linarith

example := primer3_cas 24 (by norm_num)

/-- Primer 3: v času t porabi 25t litrov pri tlaku okolice, na globini 3,0 bar, na površini 1 bar; razlika v jeklenki je (200 − 50)·12 bar·L.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer3-odgovor
besedilo: »potapljač lahko na $20\,\mathrm{m}$ ostane $24$ minut. Na površini (pri $1\,\mathrm{bar}$) bi z istim zrakom dihal trikrat dlje.« -/
theorem primer3_odgovor (t s : ℝ) (h : 3.0 * (25 * t) = (200 - 50) * 12) (hs : 1 * (25 * s) = (200 - 50) * 12) :
    t = 24 ∧ s = 3 * t := by constructor <;> linarith

example := primer3_odgovor 24 72 (by norm_num) (by norm_num)

/-! ## Primer 4 -/

/-- Primer 4: delo na izobari je pΔV; v celem krogu se temperatura vrne na začetno, zato ΔW = 0 in Q = A.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer4-obrazec
besedilo: »$A_\mathrm{pl} = p\,\Delta V$ za vsako izobaro; v celem krogu $\Delta W_n = 0$, zato $Q = A_\mathrm{pl}$« -/
theorem primer4_obrazec (f n T₁ T₂ Q A : ℝ) (hT : T₂ = T₁) (hQ : Q = (Wn f n T₂ - Wn f n T₁) + A) :
    (∀ p V₁ V₂ : ℝ, delo (fun _ => p) V₁ V₂ = p * (V₂ - V₁)) ∧ Wn f n T₂ - Wn f n T₁ = 0 ∧ Q = A := by
  subst hT
  exact ⟨delo_stalno, sub_self _, by rw [hQ, sub_self, zero_add]⟩

example := primer4_obrazec 3 1 300 300 400 400 rfl (by simp)

/-- Primer 4: zgornja izobara od 1,0 L do 3,0 L; 1 kPa = 1000 Pa, 1 L = 0,001 m³, produkt je v J.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer4-zgornja
besedilo: »Zgornja izobara: $A_1 = 300\,\mathrm{kPa} \cdot 2{,}0\,\mathrm{L} = 600\,\mathrm{J}$ (kPa krat L je ravno J).« -/
theorem primer4_zgornja : delo (fun _ => 300) 1.0 3.0 = 300 * 2.0 ∧ delo (fun _ => 300) 1.0 3.0 = 600 ∧
    delo (fun _ => 300 * 1000) (1.0 * 0.001) (3.0 * 0.001) = 600 := by
  simp only [delo_stalno]; norm_num

/-- Primer 4: pri stalni prostornini je sprememba prostornine 0 in delo 0 za vsak potek tlaka.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer4-izohori
besedilo: »Izohori: $\Delta V = 0$, delo je $0$.« -/
theorem primer4_izohori (p : ℝ → ℝ) (V : ℝ) : V - V = 0 ∧ delo p V V = 0 := ⟨sub_self V, by simp [delo]⟩

/-- Primer 4: spodnja izobara od 3,0 L nazaj na 1,0 L (kPa·L = J).
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer4-spodnja
besedilo: »Spodnja izobara: $A_3 = 100\,\mathrm{kPa} \cdot (-2{,}0\,\mathrm{L}) = -200\,\mathrm{J}$, ker se plin stiska.« -/
theorem primer4_spodnja : delo (fun _ => 100) 3.0 1.0 = 100 * (-2.0) ∧ delo (fun _ => 100) 3.0 1.0 = -200 := by
  simp only [delo_stalno]; norm_num

/-- Primer 4: vsota del štirih sprememb, ploščina pravokotnika (300 − 100)·(3,0 − 1,0) in toplota po prvem zakonu (končna temperatura je enaka začetni).
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#primer4-krog
besedilo: »$A_\mathrm{pl} = 600\,\mathrm{J} + 0 - 200\,\mathrm{J} = 400\,\mathrm{J}$, kar je ploščina pravokotnika $200\,\mathrm{kPa} \cdot 2{,}0\,\mathrm{L}$. Plin se vrne v začetno stanje, zato $\Delta W_n = 0$ in $Q = 400\,\mathrm{J}$.« -/
theorem primer4_krog (p₁ p₂ : ℝ → ℝ) (f n T A Q : ℝ)
    (hA : A = delo (fun _ => 300) 1.0 3.0 + delo p₁ 3.0 3.0 + delo (fun _ => 100) 3.0 1.0 + delo p₂ 1.0 1.0)
    (hQ : Q = (Wn f n T - Wn f n T) + A) :
    A = 600 + 0 - 200 ∧ A = 400 ∧ A = (300 - 100) * (3.0 - 1.0) ∧ (300 - 100 : ℝ) * (3.0 - 1.0) = 200 * 2.0 ∧
      Wn f n T - Wn f n T = 0 ∧ Q = 400 := by
  have e : A = 400 := by
    rw [hA, primer4_zgornja.2.1, primer4_spodnja.2, (primer4_izohori p₁ 3.0).2, (primer4_izohori p₂ 1.0).2]; norm_num
  rw [hQ, e]; norm_num

example := primer4_krog (fun _ => 1) (fun _ => 1) 3 1 300 _ _ rfl rfl

/-! ## Pogoste napake in povzetek -/

/-- Enaki temperaturi: ΔW = 0, zato je po prvem zakonu Q = A.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#napaka-izotermna
besedilo: »Pri stalni $T$ je $\Delta W_n = 0$, toplota pa je enaka delu plina.« -/
theorem napaka_izotermna (f n T₁ T₂ Q A : ℝ) (hT : T₁ = T₂) (hQ : Q = (Wn f n T₂ - Wn f n T₁) + A) :
    Wn f n T₂ - Wn f n T₁ = 0 ∧ Q = A := by
  subst hT; exact ⟨sub_self _, by rw [hQ, sub_self, zero_add]⟩

example := napaka_izotermna 3 1 300 300 5 5 rfl (by simp)

/-- Pravokotni krog med tlakoma s < z in prostorninama a < b: delo spodnje izobare je negativno, pravo delo je razlika ploščin, z napačnim predznakom pa vsota.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#napaka-predznak
besedilo: »Pri stiskanju je delo plina negativno. Kdor ga šteje pozitivno, v krožni spremembi sešteje ploščini, namesto da ju odšteje.« -/
theorem napaka_predznak (z s a b : ℝ) (hs : 0 < s) (hz : s < z) (hab : a < b) :
    delo (fun _ => s) b a < 0 ∧ delo (fun _ => z) a b + delo (fun _ => s) b a = z * (b - a) - s * (b - a) ∧
      delo (fun _ => z) a b + |delo (fun _ => s) b a| = z * (b - a) + s * (b - a) ∧
      z * (b - a) - s * (b - a) < z * (b - a) + s * (b - a) ∧ 0 < z * (b - a) - s * (b - a) := by
  have h1 : 0 < s * (b - a) := mul_pos hs (by linarith)
  have h2 : 0 < (z - s) * (b - a) := mul_pos (by linarith) (by linarith)
  have e : s * (a - b) = -(s * (b - a)) := by ring
  refine ⟨by rw [delo_stalno, e]; linarith, by rw [delo_stalno, delo_stalno, e]; ring, ?_, by linarith, by linarith⟩
  rw [delo_stalno, delo_stalno, e, abs_neg, abs_of_pos h1]

example := napaka_predznak 300 100 1 3 (by norm_num) (by norm_num) (by norm_num)

/-- Dve stanji istega zaprtega plina.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#povzetek-plinska
besedilo: »za zaprt plin $\frac{p_1V_1}{T_1} = \frac{p_2V_2}{T_2}$.« -/
theorem povzetek_plinska (n p₁ V₁ T₁ p₂ V₂ T₂ : ℝ) (h1 : p₁ * V₁ = n * R * T₁) (h2 : p₂ * V₂ = n * R * T₂)
    (hT1 : 0 < T₁) (hT2 : 0 < T₂) : p₁ * V₁ / T₁ = p₂ * V₂ / T₂ := by
  rw [h1, h2]; field_simp

example := povzetek_plinska 1 R 1 1 R 2 2 (by ring) (by ring) one_pos two_pos

/-- Ploščina pod krivuljo (raztezanje, zvezen nenegativen tlak) in posebni primeri dela.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#povzetek-delo
besedilo: »Delo plina je ploščina pod krivuljo v $p$–$V$ diagramu; izobarno $A_\mathrm{pl} = p\,\Delta V = nR\,\Delta T$, izohorno $0$, izotermno $nRT\ln\frac{V_2}{V_1}$.« -/
theorem povzetek_delo :
    (∀ (p : ℝ → ℝ) (V₁ V₂ : ℝ), Continuous p → (∀ V, 0 ≤ p V) → V₁ ≤ V₂ →
      volume (regionBetween (fun _ => 0) p (Set.Ioc V₁ V₂)) = ENNReal.ofReal (delo p V₁ V₂)) ∧
      (∀ n p V₁ T₁ V₂ T₂ : ℝ, Plin n p V₁ T₁ → Plin n p V₂ T₂ →
        delo (fun _ => p) V₁ V₂ = p * (V₂ - V₁) ∧ p * (V₂ - V₁) = n * R * (T₂ - T₁)) ∧
      (∀ (p : ℝ → ℝ) (V : ℝ), delo p V V = 0) ∧
      ∀ n T V₁ V₂ : ℝ, 0 < V₁ → 0 < V₂ → delo (fun V => n * R * T / V) V₁ V₂ = n * R * T * Real.log (V₂ / V₁) :=
  ⟨fun p V₁ V₂ hc h0 hV => (delo_ploscina p hc).2.2 V₁ V₂ hV h0,
    fun n p V₁ T₁ V₂ T₂ h1 h2 => ⟨delo_stalno _ _ _, (primer2_obrazec n p V₁ T₁ V₂ T₂ _ h1 h2 rfl).2.1⟩,
    fun p V => by simp [delo], fun _ _ _ _ h1 h2 => delo_izotermno h1 h2⟩

example := povzetek_delo.2.2.2 1 1 1 2 one_pos two_pos

/-- Iz prvega zakona Q = ΔW + A za izotermno (T₁ = T₂), izohorno (delo pri stalni prostornini) spremembo in spremembo brez izmenjave toplote.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#povzetek-prvi-zakon
besedilo: »Prvi zakon: $Q = \Delta W_n + A_\mathrm{pl}$. Izotermno $Q = A_\mathrm{pl}$; izohorno $Q = \Delta W_n$; brez izmenjave toplote $\Delta W_n = -A_\mathrm{pl}$.« -/
theorem povzetek_prvi_zakon (f n T₁ T₂ V₁ V₂ Q : ℝ) (p : ℝ → ℝ) (hQ : Q = (Wn f n T₂ - Wn f n T₁) + delo p V₁ V₂) :
    (T₁ = T₂ → Q = delo p V₁ V₂) ∧ (V₁ = V₂ → Q = Wn f n T₂ - Wn f n T₁) ∧
      (Q = 0 → Wn f n T₂ - Wn f n T₁ = -delo p V₁ V₂) := by
  refine ⟨?_, ?_, fun h => by linarith⟩
  · rintro rfl; rw [hQ, sub_self, zero_add]
  · rintro rfl; rw [hQ]; simp [delo]

example := (povzetek_prvi_zakon 3 1 1 1 1 2 _ (fun _ => 1) rfl).1 rfl

/-- Krožna sprememba po zgornji krivulji z od a do b in po spodnji krivulji s nazaj: temperatura se vrne, delo je ploščina lika med krivuljama.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#povzetek-krog
besedilo: »V krožni spremembi je $\Delta W_n = 0$, delo je ploščina, ki jo krivulja obkroži.« -/
theorem povzetek_krog (f n T a b : ℝ) (z s : ℝ → ℝ) (hab : a ≤ b) (hz : Continuous z) (hs : Continuous s) (h : ∀ V, s V ≤ z V) :
    Wn f n T - Wn f n T = 0 ∧
      volume (regionBetween s z (Set.Ioc a b)) = ENNReal.ofReal (delo z a b + delo s b a) := by
  refine ⟨sub_self _, ?_⟩
  rw [Measure.volume_eq_prod, volume_regionBetween_eq_integral (hs.integrableOn_Ioc) (hz.integrableOn_Ioc) measurableSet_Ioc
    (fun x _ => h x)]
  congr 1
  unfold delo
  rw [intervalIntegral.integral_symm a b, ← sub_eq_add_neg,
    ← intervalIntegral.integral_sub (hz.intervalIntegrable _ _) (hs.intervalIntegrable _ _), intervalIntegral.integral_of_le hab]
  rfl

example := povzetek_krog 3 1 300 1 3 (fun _ => 300) (fun _ => 100) (by norm_num) continuous_const continuous_const (fun _ => by norm_num)

/-! ## Drugače -/

/-- Pri stalni prostornini tlak pade za isti delež kot absolutna temperatura, za 9 % na cel odstotek.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#mrzlo-jutro
besedilo: »tlak pade, a le toliko, za kolikor pade absolutna temperatura: z $293\,\mathrm{K}$ na $268\,\mathrm{K}$, okoli $9\,\%$.« -/
theorem mrzlo_jutro (n V p₁ p₂ : ℝ) (h1 : Plin n p₁ V 293) (h2 : Plin n p₂ V 268) :
    (p₁ - p₂) / p₁ = (293 - 268) / 293 ∧ |(293 - 268) / 293 * 100 - (9 : ℝ)| < 0.5 := by
  have h := izohorna h1 h2
  have hp := h1.2.1
  have h' : p₂ = 268 / 293 * p₁ := by linarith
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [h']; field_simp

example := mrzlo_jutro 1 1 _ _ (plin_obstaja one_pos one_pos (by norm_num)) (plin_obstaja one_pos one_pos (by norm_num))

/-- Dva mola zraka, izobarno segrevanje za 10 K: delo na eno decimalko.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#zrak-delo
besedilo: »**Delo plina:** $A_\mathrm{pl} = nR\,\Delta T = 2{,}0 \cdot 8{,}314 \cdot 10\,\mathrm{J} \approx 166{,}3\,\mathrm{J}$.« -/
theorem zrak_delo (p V₁ V₂ T : ℝ) (h1 : Plin 2.0 p V₁ T) (h2 : Plin 2.0 p V₂ (T + 10)) :
    delo (fun _ => p) V₁ V₂ = 2.0 * R * 10 ∧ delo (fun _ => p) V₁ V₂ = 2.0 * 8.314 * 10 ∧
      |delo (fun _ => p) V₁ V₂ - 166.3| < 0.05 := by
  have h := (primer2_obrazec _ _ _ _ _ _ _ h1 h2 rfl).2.1
  rw [delo_stalno, h, add_sub_cancel_left]
  norm_num [R, abs_lt]

/-- Priča: dva mola plina pri tlaku R.
pomozno -/
theorem zrak_prica (T : ℝ) (hT : 0 < T) : Plin 2.0 R (2.0 * T) T :=
  ⟨by norm_num, R_poz, by positivity, hT, by rw [mul_left_comm, mul_assoc]⟩

/-- Sprememba notranje energije pri segrevanju za d.
pomozno -/
theorem Wn_razlika (f n T d : ℝ) : Wn f n (T + d) - Wn f n T = f / 2 * n * R * d := by unfold Wn; ring

example := zrak_delo R _ _ 300 (zrak_prica 300 (by norm_num)) (zrak_prica (300 + 10) (by norm_num))

/-- Dvoatomni plin, dva mola, segrevanje za 10 K.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#zrak-notranja
besedilo: »**Sprememba notranje energije** (dvoatomni, faktor $\frac{5}{2}$): $\Delta W_n = \frac{5}{2} \cdot 166{,}28\,\mathrm{J} = 415{,}7\,\mathrm{J}$.« -/
theorem zrak_notranja (T : ℝ) : Wn 5 2.0 (T + 10) - Wn 5 2.0 T = 5 / 2 * 166.28 ∧
    Wn 5 2.0 (T + 10) - Wn 5 2.0 T = 415.7 := by
  rw [Wn_razlika]; norm_num [R]

/-- Toplota kot vsota zaokroženih vrednosti; neposredno iz podatkov je enaka na eno decimalko.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#zrak-toplota
besedilo: »**Toplota:** $Q = 415{,}7\,\mathrm{J} + 166{,}3\,\mathrm{J} = 582{,}0\,\mathrm{J}$.« -/
theorem zrak_toplota (p V₁ V₂ T Q : ℝ) (h1 : Plin 2.0 p V₁ T) (h2 : Plin 2.0 p V₂ (T + 10))
    (hQ : Q = (Wn 5 2.0 (T + 10) - Wn 5 2.0 T) + delo (fun _ => p) V₁ V₂) : (415.7 + 166.3 : ℝ) = 582.0 ∧ |Q - 582.0| < 0.05 := by
  rw [hQ, (zrak_notranja T).2, (zrak_delo p V₁ V₂ T h1 h2).2.1]
  norm_num [abs_lt]

example := zrak_toplota R _ _ 300 _ (zrak_prica 300 (by norm_num)) (zrak_prica (300 + 10) (by norm_num)) rfl

/-- Pri raztezanju je Q večji od ΔW; pri izohornem segrevanju za 10 K je delo 0 in Q = 415,7 J.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#zrak-smiselnost
besedilo: »$Q$ je večji od $\Delta W_n$, ker se plin razteza in del energije odda kot delo. Pri izohornem segrevanju za istih $10\,\mathrm{K}$ bi zadoščalo $415{,}7\,\mathrm{J}$.« -/
theorem zrak_smiselnost :
    (∀ p V₁ V₂ dW Q : ℝ, 0 < p → V₁ < V₂ → Q = dW + delo (fun _ => p) V₁ V₂ → dW < Q) ∧
      ∀ (p : ℝ → ℝ) (V T Q : ℝ), Q = (Wn 5 2.0 (T + 10) - Wn 5 2.0 T) + delo p V V → Q = 415.7 := by
  refine ⟨fun p V₁ V₂ dW Q hp hV h => ?_, fun p V T Q h => ?_⟩
  · have : 0 < p * (V₂ - V₁) := mul_pos hp (by linarith)
    rw [delo_stalno] at h; linarith
  · rw [h, (zrak_notranja T).2]; simp [delo]

example := zrak_smiselnost.1 1 1 2 5 _ one_pos one_lt_two rfl

/-! ## Preveri se -/

/-- Enote iz osnovnih kg, m, s: N = kg·m/s², Pa = N/m², J = N·m.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#enota-joule
besedilo: »$\mathrm{Pa \cdot m^3} = \frac{\mathrm{N}}{\mathrm{m^2}} \cdot \mathrm{m^3} = \mathrm{N\,m} = \mathrm{J}$. To je enota za delo, saj je delo $p\,\Delta V$.« -/
theorem enota_joule (kg m s N Pa J : ℝ) (hm : 0 < m) (hN : N = kg * m / s ^ 2) (hPa : Pa = N / m ^ 2) (hJ : J = N * m) :
    Pa * m ^ 3 = N / m ^ 2 * m ^ 3 ∧ Pa * m ^ 3 = N * m ∧ Pa * m ^ 3 = J ∧ J = kg * m ^ 2 / s ^ 2 := by
  subst hPa hJ
  refine ⟨rfl, ?_, ?_, ?_⟩
  · field_simp
  · field_simp
  · rw [hN]; ring

example := enota_joule 1 1 1 1 1 1 one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Faktorji: 1 kPa = 10³ Pa, 1 L = 10⁻³ m³, Pa·m³ = J.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#enota-kilopaskal-liter
besedilo: »$1\,\mathrm{kPa} \cdot 1\,\mathrm{L} = 10^3\,\mathrm{Pa} \cdot 10^{-3}\,\mathrm{m^3} = 1\,\mathrm{J}$« -/
theorem enota_kilopaskal_liter (Pa m J kPa L : ℝ) (hJ : Pa * m ^ 3 = J) (hk : kPa = 10 ^ 3 * Pa) (hL : L = 10 ^ (-3 : ℤ) * m ^ 3) :
    1 * kPa * (1 * L) = 10 ^ 3 * Pa * (10 ^ (-3 : ℤ) * m ^ 3) ∧ 1 * kPa * (1 * L) = 1 * J := by
  subst hk hL
  refine ⟨by ring, ?_⟩
  rw [← hJ]; norm_num; ring

example := enota_kilopaskal_liter 1 1 1 1000 0.001 (by norm_num) (by norm_num) (by norm_num)

/-- Stiskanje (V₂ < V₁) pri poljubnem zveznem pozitivnem tlaku brez izmenjave toplote: notranja energija in temperatura zrasteta.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#kviz-tlacilka
besedilo: »$Q = 0$, zato $\Delta W_n = -A_\mathrm{pl}$. Pri stiskanju je $A_\mathrm{pl} < 0$, torej $\Delta W_n > 0$ in temperatura zraste.« -/
theorem kviz_tlacilka (f n T₁ T₂ V₁ V₂ : ℝ) (p : ℝ → ℝ) (hf : 0 < f) (hn : 0 < n) (hc : Continuous p) (hp : ∀ V, 0 < p V)
    (hQ : 0 = (Wn f n T₂ - Wn f n T₁) + delo p V₁ V₂) (hV : V₂ < V₁) :
    Wn f n T₂ - Wn f n T₁ = -delo p V₁ V₂ ∧ delo p V₁ V₂ < 0 ∧ 0 < Wn f n T₂ - Wn f n T₁ ∧ T₁ < T₂ :=
  hitro_stiskanje f n T₁ T₂ V₁ V₂ 0 _ p hf hn hc hp rfl hQ rfl hV

example := kviz_tlacilka 3 1 1 (1 + 2 / (3 * R)) 3 2 (fun _ => 1) (by norm_num) one_pos continuous_const (fun _ => one_pos)
  stiskanje_prica (by norm_num)

/-- Pri stalnih n in V je tlak večkratnik absolutne temperature.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#kviz-sorazmeren
besedilo: »pri stalni prostornini je tlak sorazmeren z absolutno temperaturo.« -/
theorem kviz_sorazmeren (n V : ℝ) (hn : 0 < n) (hV : 0 < V) :
    ∃ k > 0, ∀ p T : ℝ, Plin n p V T → p = k * T := by
  have := R_poz
  refine ⟨n * R / V, by positivity, fun p T h => ?_⟩
  have h' := h.2.2.2.2
  field_simp
  linarith

example := kviz_sorazmeren 1 1 one_pos one_pos

/-- Teniška žoga: tlak pri 5 °C v bar na dve decimalki in izgubljeni odstotek tlaka.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#kviz-teniska
besedilo: »Temperaturi morata biti v kelvinih: $p_2 = 1{,}8 \cdot \frac{278}{298}\,\mathrm{bar} \approx 1{,}68\,\mathrm{bar}$. Žoga izgubi le okoli $7\,\%$ tlaka.« -/
theorem kviz_teniska (p₂ : ℝ) (h : 1.8 / kelvin 25 = p₂ / kelvin 5) :
    p₂ = 1.8 * (278 / 298) ∧ |p₂ - 1.68| < 0.005 ∧ |(1.8 - p₂) / 1.8 * 100 - 7| < 0.5 := by
  have e : p₂ = 1.8 * (278 / 298) := by norm_num [kelvin] at h ⊢; linarith
  rw [e]; norm_num [abs_lt]

example := kviz_teniska (1.8 * (278 / 298)) (by norm_num [kelvin])

/-- Izobarno raztezanje enoatomnega plina od 2 L do 5 L pri 150 kPa (kPa·L = J).
pomozno – skupni račun za tri izreke o napačnih odgovorih in izrek kviz_toplota -/
theorem kviz_izobara {n T₁ T₂ : ℝ} (h1 : Plin n 150 2 T₁) (h2 : Plin n 150 5 T₂) :
    delo (fun _ => 150) 2 5 = 450 ∧ Wn 3 n T₂ - Wn 3 n T₁ = 675 ∧ Wn 3 n T₂ - Wn 3 n T₁ = 3 / 2 * (150 * (5 - 2)) := by
  have h := primer2_obrazec _ _ _ _ _ _ _ h1 h2 rfl
  have e : Wn 3 n T₂ - Wn 3 n T₁ = 3 / 2 * (150 * (5 - 2)) := by rw [h.2.2.1, h.2.1]; ring
  exact ⟨by rw [delo_stalno]; norm_num, by rw [e]; norm_num, e⟩

/-- Priča za izobaro iz kviza.
pomozno – stanji plina za primere izpolnljivosti -/
theorem kviz_prica : Plin (300 / R) 150 2 1 ∧ Plin (300 / R) 150 5 2.5 := by
  have := R_poz
  refine ⟨⟨by positivity, by norm_num, by norm_num, by norm_num, ?_⟩, ⟨by positivity, by norm_num, by norm_num, by norm_num, ?_⟩⟩ <;>
    field_simp <;> norm_num

/-- Delo plina je 450 J; toplota je večja za ΔW, ker se plin segreje.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#kviz-samo-delo
besedilo: »To je le delo plina. Plin se pri tem tudi segreje, zato potrebuje še $\Delta W_n$.« -/
theorem kviz_samo_delo (n T₁ T₂ Q : ℝ) (h1 : Plin n 150 2 T₁) (h2 : Plin n 150 5 T₂)
    (hQ : Q = (Wn 3 n T₂ - Wn 3 n T₁) + delo (fun _ => 150) 2 5) :
    delo (fun _ => 150) 2 5 = 450 ∧ Q = 450 + (Wn 3 n T₂ - Wn 3 n T₁) ∧ T₁ < T₂ ∧ Q ≠ 450 := by
  obtain ⟨a, b, -⟩ := kviz_izobara h1 h2
  have : 0 < Wn 3 n T₂ - Wn 3 n T₁ := by rw [b]; norm_num
  exact ⟨a, by rw [hQ, a]; ring, (Wn_raste (by norm_num) h1.1).mp this, by rw [hQ, a, b]; norm_num⟩

example := kviz_samo_delo (300 / R) 1 2.5 _ kviz_prica.1 kviz_prica.2 rfl

/-- Sprememba notranje energije je 675 J; do toplote manjka delo plina.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#kviz-samo-energija
besedilo: »To je le sprememba notranje energije. Pozabil si delo, ki ga plin opravi, ko potiska bat.« -/
theorem kviz_samo_energija (n T₁ T₂ Q : ℝ) (h1 : Plin n 150 2 T₁) (h2 : Plin n 150 5 T₂)
    (hQ : Q = (Wn 3 n T₂ - Wn 3 n T₁) + delo (fun _ => 150) 2 5) :
    Wn 3 n T₂ - Wn 3 n T₁ = 675 ∧ Q = 675 + delo (fun _ => 150) 2 5 ∧ Q ≠ 675 := by
  obtain ⟨a, b, -⟩ := kviz_izobara h1 h2
  exact ⟨b, by rw [hQ, b], by rw [hQ, a, b]; norm_num⟩

example := kviz_samo_energija (300 / R) 1 2.5 _ kviz_prica.1 kviz_prica.2 rfl

/-- Napačni račun s celo prostornino V₂ = 5 L da 750, delo pa je pΔV.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#kviz-pv
besedilo: »To je $p V_2$. Delo je povezano s spremembo prostornine, $p\,\Delta V$.« -/
theorem kviz_pv (V₁ V₂ : ℝ) (h1 : V₁ = 2) (h2 : V₂ = 5) :
    150 * V₂ = 750 ∧ delo (fun _ => 150) V₁ V₂ = 150 * (V₂ - V₁) ∧ delo (fun _ => 150) V₁ V₂ ≠ 750 := by
  subst h1 h2
  rw [delo_stalno]; norm_num

example := kviz_pv 2 5 rfl rfl

/-- Izobarno raztezanje enoatomnega plina od 2 L do 5 L pri 150 kPa; kPa·L = J.
trditev: FIZ-TEK-SS/idealni-plin-in-termodinamika#kviz-toplota
besedilo: »$A_\mathrm{pl} = 150\,\mathrm{kPa} \cdot 3{,}0\,\mathrm{L} = 450\,\mathrm{J}$, $\Delta W_n = \frac{3}{2} p\,\Delta V = 675\,\mathrm{J}$, $Q = 675\,\mathrm{J} + 450\,\mathrm{J} = 1125\,\mathrm{J}$.« -/
theorem kviz_toplota (n T₁ T₂ Q : ℝ) (h1 : Plin n 150 2 T₁) (h2 : Plin n 150 5 T₂)
    (hQ : Q = (Wn 3 n T₂ - Wn 3 n T₁) + delo (fun _ => 150) 2 5) :
    delo (fun _ => 150) 2 5 = 150 * 3.0 ∧ delo (fun _ => 150) 2 5 = 450 ∧
      Wn 3 n T₂ - Wn 3 n T₁ = 3 / 2 * (150 * (5 - 2)) ∧ Wn 3 n T₂ - Wn 3 n T₁ = 675 ∧ Q = 675 + 450 ∧ Q = 1125 := by
  obtain ⟨a, b, c⟩ := kviz_izobara h1 h2
  exact ⟨by rw [a]; norm_num, a, c, b, by rw [hQ, a, b], by rw [hQ, a, b]; norm_num⟩

example := kviz_toplota (300 / R) 1 2.5 _ kviz_prica.1 kviz_prica.2 rfl

end Evklid.Lekcije.FIZ_TEK_SS.IdealniPlinInTermodinamika
