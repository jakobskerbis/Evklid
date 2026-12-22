/-
Obrazci generatorjev FIZ: temperatura in raztezanje, plini, kinetična teorija, prvi zakon termodinamike, toplotni stroji,
kalorimetrija, prevajanje in sevanje toplote, zvezde, moč elektrarn.

Kako brati izreke: predpostavke so definicije (n = N/N_A, c = Q/(mΔT), η = A/Q₁, P = Q/t, j = P/S) in zakoni (plinska
enačba, prvi in drugi zakon termodinamike, ohranitev energije in množine, zakon o prevajanju toplote, Stefanov zakon);
obrazec iz njih sledi. Temperature T so absolutne. Količine so realna števila brez enot. Ni v Leanu: da zakoni za resnične
snovi veljajo (izkustvo), vrednosti konstant.
-/
module

public import Mathlib
public import Evklid.Generatorji.FizGibanje

public section

namespace Evklid.Generatorji.FizToplota

private theorem koren {x y : ℝ} (hx : 0 ≤ x) (h : x ^ 2 = y) : x = √y := by
  rw [← h, Real.sqrt_sq hx]

/-! ## Temperatura in raztezanje -/

/-- Absolutna temperatura je T = t + 273,15; razlika v kelvinih je enaka razliki v stopinjah Celzija.
obrazec: »\Delta T = t_2 - t_1«
obrazec: »\Delta T = \Delta t = t_2 - t_1«
obrazec: »t = t_0 + \Delta T« -/
theorem razlika_temperatur (t₁ t₂ T₁ T₂ dT dt : ℝ) (h₁ : T₁ = t₁ + 273.15) (h₂ : T₂ = t₂ + 273.15)
    (h : dT = T₂ - T₁) (ht : dt = t₂ - t₁) : dT = dt ∧ dT = t₂ - t₁ ∧ t₂ = t₁ + dT := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := razlika_temperatur 39 23 312.15 296.15 (-16) (-16) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Obseg obroča π·d se raztegne kot vsaka dolžina: za delež αΔT. Enako se poveča notranji premer.
obrazec: »\Delta d = \alpha\, d_0\, \Delta T« -/
theorem premer_obroca (d₀ d α dT dd : ℝ) (h : Real.pi * d = Real.pi * d₀ * (1 + α * dT)) (hd : dd = d - d₀) :
    dd = α * d₀ * dT := by
  have : d = d₀ * (1 + α * dT) := mul_left_cancel₀ Real.pi_pos.ne' (by linarith)
  rw [hd, this]
  ring

example := premer_obroca 50 51 0.0002 100 1 (by ring) (by norm_num)

/-- Rob kocke pri segrevanju za x je a·(1 + αx), prostornina V(x) je njegova tretja potenca. Koeficient β je relativna
hitrost spreminjanja prostornine V'(0)/V(0) (za majhne ΔT je ΔV = βVΔT).
obrazec: »\beta = 3\alpha«
obrazec: »\beta_{st} = 3\alpha_{st}« -/
theorem prostorninski_koeficient (a α β V₁ : ℝ) (V : ℝ → ℝ) (ha : 0 < a) (hV : ∀ x, V x = (a * (1 + α * x)) ^ 3)
    (hd : HasDerivAt V V₁ 0) (hβ : β = V₁ / V 0) : β = 3 * α := by
  obtain rfl : V = fun x => (a * (1 + α * x)) ^ 3 := funext hV
  have h : HasDerivAt (fun x => (a * (1 + α * x)) ^ 3) (3 * (a * (1 + α * 0)) ^ 2 * (a * α)) 0 := by
    have h₁ : HasDerivAt (fun x : ℝ => a * (1 + α * x)) (a * α) 0 := by
      simpa using (((hasDerivAt_id (0 : ℝ)).const_mul α).const_add 1).const_mul a
    exact (h₁.pow 3).congr_deriv (by norm_num)
  rw [hβ, hd.unique h]
  simp only [mul_zero, add_zero, mul_one]
  field_simp

example := prostorninski_koeficient 2 5 15 120 (fun x => (2 * (1 + 5 * x)) ^ 3) (by norm_num) (fun _ => rfl)
  (by
    have h₁ : HasDerivAt (fun x : ℝ => 2 * (1 + 5 * x)) (2 * 5) 0 := by
      simpa using (((hasDerivAt_id (0 : ℝ)).const_mul 5).const_add 1).const_mul 2
    exact (h₁.pow 3).congr_deriv (by norm_num)) (by norm_num)

/-- Tekočina in votlina posode imata na začetku prostornino V in se širita linearno s temperaturo (ΔV = βVΔT);
prostornina steklene votline naraste s koeficientom β_st = 3α_st (`prostorninski_koeficient`). Izteče razlika.
obrazec: »\Delta V_{izt} = (\beta_{tek} - 3\alpha_{st})\, V\, \Delta T« -/
theorem iztek_tekocine (V βt βs αs dT Vt Vp dV : ℝ) (hs : βs = 3 * αs) (h₁ : Vt = V * (1 + βt * dT))
    (h₂ : Vp = V * (1 + βs * dT)) (h : dV = Vt - Vp) : dV = (βt - 3 * αs) * V * dT := by
  subst hs h₁ h₂ h
  ring

example := iztek_tekocine 500 0.0007 0.00003 0.00001 100 535 501.5 33.5 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Plinska enačba -/

/-- Plinska enačba pV = nRT, množina je n = m/M, gostota ρ = m/V.
obrazec: »pV = \dfrac{m}{M} RT«
obrazec: »\rho = \dfrac{p M}{R T}«
obrazec: »m = \dfrac{p V M}{R T}«
obrazec: »T = \dfrac{p V}{n R}«
obrazec: »n = \dfrac{p V}{R T}« -/
theorem plinska_enacba (p V n R T m M ρ : ℝ) (hV : 0 < V) (hn : 0 < n) (hR : 0 < R) (hT : 0 < T)
    (hM : 0 < M) (h : p * V = n * R * T) (hn : n = m / M) (hρ : ρ = m / V) :
    p * V = m / M * R * T ∧ ρ = p * M / (R * T) ∧ m = p * V * M / (R * T) ∧ T = p * V / (n * R) ∧
    n = p * V / (R * T) := by
  have hm : m = n * M := by rw [hn]; field_simp
  have hp : p = n * R * T / V := by rw [← h]; field_simp
  refine ⟨by rw [h, hn], ?_, ?_, ?_, ?_⟩
  · rw [hρ, hm, hp]; field_simp
  · rw [h, hm]; field_simp
  · rw [h]; field_simp
  · rw [h]; field_simp

example := plinska_enacba 12 5 2 3 10 8 4 1.6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ista množina plina v dveh stanjih; pV = nRT velja v obeh.
obrazec: »\dfrac{p_1 V_1}{T_1} = \dfrac{p_2 V_2}{T_2}«
obrazec: »\dfrac{V_1}{T_1} = \dfrac{V_2}{T_2}«
obrazec: »\dfrac{p_1}{T_1} = \dfrac{p_2}{T_2}«
obrazec: »p_2 = p_1 \cdot \dfrac{V_1}{V_2} \cdot \dfrac{T_2}{T_1}« -/
theorem dve_stanji (n R p₁ V₁ T₁ p₂ V₂ T₂ : ℝ) (hp₁ : 0 < p₁) (hV₁ : 0 < V₁) (hT₁ : 0 < T₁) (hV₂ : 0 < V₂)
    (hT₂ : 0 < T₂) (h₁ : p₁ * V₁ = n * R * T₁) (h₂ : p₂ * V₂ = n * R * T₂) :
    p₁ * V₁ / T₁ = p₂ * V₂ / T₂ ∧ (p₁ = p₂ → V₁ / T₁ = V₂ / T₂) ∧ (V₁ = V₂ → p₁ / T₁ = p₂ / T₂) ∧
    p₂ = p₁ * (V₁ / V₂) * (T₂ / T₁) := by
  have h : p₁ * V₁ / T₁ = p₂ * V₂ / T₂ := by rw [h₁, h₂]; field_simp
  refine ⟨h, fun e => ?_, fun e => ?_, ?_⟩
  · rw [← e] at h; exact mul_left_cancel₀ hp₁.ne' (by rw [← mul_div_assoc, h, mul_div_assoc])
  · rw [← e] at h
    exact mul_right_cancel₀ hV₁.ne' (by rw [div_mul_eq_mul_div, h, div_mul_eq_mul_div])
  · field_simp at h ⊢
    linarith

example := dve_stanji 2 3 12 5 10 18 5 15 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

example := dve_stanji 2 3 12 5 10 12 7.5 15 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Jeklenka ima stalno prostornino V. Množina plina pri tlaku p₁ in temperaturi T₁ je n₁, pozneje n₂.
obrazec: »\Delta n = \dfrac{(p_1 - p_2) V}{R T}«
obrazec: »\dfrac{n_2}{n_1} = \dfrac{p_2 T_1}{p_1 T_2}« -/
theorem pretocen_plin (R V p₁ p₂ T₁ T₂ n₁ n₂ dn : ℝ) (hR : 0 < R) (hV : 0 < V) (hp₁ : 0 < p₁) (hT₁ : 0 < T₁)
    (hT₂ : 0 < T₂) (h₁ : p₁ * V = n₁ * R * T₁) (h₂ : p₂ * V = n₂ * R * T₂) (hd : dn = n₁ - n₂) :
    (T₁ = T₂ → dn = (p₁ - p₂) * V / (R * T₁)) ∧ n₂ / n₁ = p₂ * T₁ / (p₁ * T₂) := by
  have e₁ : n₁ = p₁ * V / (R * T₁) := by rw [h₁]; field_simp
  have e₂ : n₂ = p₂ * V / (R * T₂) := by rw [h₂]; field_simp
  refine ⟨fun e => by rw [hd, e₁, e₂, ← e]; ring, by rw [e₁, e₂]; field_simp⟩

example := pretocen_plin 2 5 40 12 10 10 10 3 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := pretocen_plin 2 5 40 12 10 5 10 6 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pri stalni temperaturi se množine seštejejo: v gumi n₁, v vsakem potegu tlačilke n₀, po N potegih je v gumi n₂.
obrazec: »p_1 V_g + N p_0 V_t = p_2 V_g«
obrazec: »N = \dfrac{(p_2 - p_1) V_g}{p_0 V_t}« -/
theorem tlacilka (R T p₁ p₂ p₀ Vg Vt N n₁ n₀ n₂ : ℝ) (hp₀ : 0 < p₀) (hVt : 0 < Vt)
    (h₁ : p₁ * Vg = n₁ * R * T) (h₀ : p₀ * Vt = n₀ * R * T) (h₂ : p₂ * Vg = n₂ * R * T)
    (h : n₁ + N * n₀ = n₂) : p₁ * Vg + N * p₀ * Vt = p₂ * Vg ∧ N = (p₂ - p₁) * Vg / (p₀ * Vt) := by
  have e : p₁ * Vg + N * p₀ * Vt = p₂ * Vg := by rw [h₂, ← h, mul_assoc N, h₀, h₁]; ring
  refine ⟨e, ?_⟩
  rw [eq_div_iff (by positivity)]
  linarith

example := tlacilka 1 1 200 360 100 4 0.2 32 800 20 1440 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Molekule iz obeh posod se razporedijo po skupni prostornini, njihovo število se ohrani; množina je število
molekul skozi N_A. Temperatura je povsod ista.
obrazec: »n_1 + n_2 = n«
obrazec: »p_1 V_1 + p_2 V_2 = p\,(V_1 + V_2)« -/
theorem povezani_posodi (R T NA N₁ N₂ N n₁ n₂ n p₁ p₂ p V₁ V₂ : ℝ) (hN : N = N₁ + N₂) (g₁ : n₁ = N₁ / NA)
    (g₂ : n₂ = N₂ / NA) (g : n = N / NA) (h₁ : p₁ * V₁ = n₁ * R * T) (h₂ : p₂ * V₂ = n₂ * R * T)
    (h : p * (V₁ + V₂) = n * R * T) : n₁ + n₂ = n ∧ p₁ * V₁ + p₂ * V₂ = p * (V₁ + V₂) := by
  have e : n₁ + n₂ = n := by rw [g₁, g₂, g, hN, add_div]
  exact ⟨e, by rw [h₁, h₂, h, ← e]; ring⟩

example := povezani_posodi 1 6 2 4 6 10 2 3 5 6 3 3.75 2 6 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Bat s ploščino S se premakne za x, plin ga potiska s silo p·S; delo okolice B je nasprotno enako. Plinska enačba
velja na začetku in na koncu.
obrazec: »A = p \Delta V = n R \Delta T«
obrazec: »A = -p\Delta V = -n R \Delta T« -/
theorem delo_pri_stalnem_tlaku (p S x n R V₁ V₂ T₁ T₂ A B : ℝ) (hA : A = p * S * x) (hB : B = -(p * S) * x)
    (hV : V₂ = V₁ + S * x) (h₁ : p * V₁ = n * R * T₁) (h₂ : p * V₂ = n * R * T₂) :
    A = p * (V₂ - V₁) ∧ p * (V₂ - V₁) = n * R * (T₂ - T₁) ∧ B = -p * (V₂ - V₁) ∧
    -p * (V₂ - V₁) = -n * R * (T₂ - T₁) := by
  exact ⟨by rw [hA, hV]; ring, by linarith, by rw [hB, hV]; ring, by linarith⟩

example := delo_pri_stalnem_tlaku 12 2 0.5 2 3 5 6 10 12 12 (-12) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Množina in kinetična teorija -/

/-- Množina je število delcev skozi N_A, molska masa je M = m/n, masa delca m₀ = m/N, prostornina na delec V₀ = V/N,
gostota ρ = m/V.
obrazec: »m = n M«
obrazec: »N = \frac{m N_A}{M}«
obrazec: »m_0 = \frac{M}{N_A}«
obrazec: »V_0 = \frac{M}{\rho N_A}« -/
theorem mnozina_snovi (N NA n m M m₀ V V₀ ρ : ℝ) (hN : 0 < N) (hNA : 0 < NA) (hm : 0 < m) (hV : 0 < V)
    (hn : n = N / NA) (hM : M = m / n) (h₀ : m₀ = m / N) (hv : V₀ = V / N) (hρ : ρ = m / V) :
    m = n * M ∧ N = m * NA / M ∧ m₀ = M / NA ∧ V₀ = M / (ρ * NA) := by
  subst hn hM h₀ hv hρ
  refine ⟨?_, ?_, ?_, ?_⟩ <;> field_simp

example := mnozina_snovi 12 6 2 36 18 3 4 (1 / 3) 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kinetična teorija da tlak N molekul z maso m₀ in povprečnim kvadratom hitrosti v²: pV = N·m₀·v²/3. Plinska
enačba je pV = NkT. Kinetična energija premikanja molekule je W = m₀v²/2.
obrazec: »\frac{1}{2} m_0 v^2 = \frac{3}{2} k T«
obrazec: »v = \sqrt{\frac{2 \overline{W}_k}{m_0}}« -/
theorem znacilna_hitrost (p V N k T m₀ v W : ℝ) (hN : 0 < N) (hm₀ : 0 < m₀) (hv : 0 ≤ v)
    (h₁ : p * V = N * m₀ * v ^ 2 / 3) (h₂ : p * V = N * k * T) (hW : W = 1 / 2 * m₀ * v ^ 2) :
    1 / 2 * m₀ * v ^ 2 = 3 / 2 * k * T ∧ v = √(2 * W / m₀) := by
  refine ⟨mul_left_cancel₀ hN.ne' (by linarith), koren hv ?_⟩
  rw [hW]
  field_simp

example := znacilna_hitrost 24 1 2 3 4 4 3 18 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Povprečna kinetična energija premikanja molekule je W = m₀v²/2; kinetična teorija da pV = N·m₀·v²/3, plinska
enačba je pV = NkT.
obrazec: »\overline{W}_k = \frac{3}{2} k T«
obrazec: »T = \frac{2 \overline{W}_k}{3 k}«
pogoj: »kinetična energija premikanja (brez vrtenja molekule)« -/
theorem povprecna_kineticna_energija (p V N k T m₀ v W : ℝ) (hN : 0 < N) (hk : 0 < k)
    (h₁ : p * V = N * m₀ * v ^ 2 / 3) (h₂ : p * V = N * k * T) (hW : W = 1 / 2 * m₀ * v ^ 2) :
    W = 3 / 2 * k * T ∧ T = 2 * W / (3 * k) := by
  have h : W = 3 / 2 * k * T := by rw [hW]; exact mul_left_cancel₀ hN.ne' (by linarith)
  exact ⟨h, by rw [h]; field_simp⟩

example := povprecna_kineticna_energija 24 1 2 3 4 4 3 18 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Notranja energija enoatomnega plina je kinetična energija premikanja vseh N atomov, na atom 3kT/2
(`povprecna_kineticna_energija`).
obrazec: »W_n = \frac{3}{2} N k T«
pogoj: »enoatomni plin« -/
theorem energija_enoatomnega_plina (N k T W₁ Wn : ℝ) (h₁ : W₁ = 3 / 2 * k * T) (h : Wn = N * W₁) :
    Wn = 3 / 2 * N * k * T := by
  subst h₁ h
  ring

example := energija_enoatomnega_plina 2 3 4 18 36 (by norm_num) (by norm_num)

/-- Ekviparticijski izrek: na vsako od f prostostnih stopenj molekule odpade kT/2; enoatomna ima f = 3, dvoatomna f
= 5 (brez nihanja). Pri tem je R = N_A·k, N = (m/M)·N_A.
obrazec: »W_n = \frac{3}{2}\,\frac{m}{M}\,R T«
obrazec: »W_n = \frac{5}{2}\,\frac{m}{M}\,R T«
obrazec: »\Delta W_n = \tfrac{3}{2} n R \Delta T« -/
theorem notranja_energija (f N NA k R T T₂ dT m M n Wn W₂ dW : ℝ) (hR : R = NA * k) (hn : n = m / M)
    (hN : N = n * NA) (h : Wn = N * (f * (1 / 2 * k * T))) (h₂ : W₂ = N * (f * (1 / 2 * k * T₂)))
    (hT : dT = T₂ - T) (hd : dW = W₂ - Wn) :
    (f = 3 → Wn = 3 / 2 * (m / M) * R * T) ∧ (f = 5 → Wn = 5 / 2 * (m / M) * R * T) ∧
    (f = 3 → dW = 3 / 2 * n * R * dT) := by
  refine ⟨?_, ?_, ?_⟩ <;> rintro rfl
  · rw [h, hN, hn, hR]; ring
  · rw [h, hN, hn, hR]; ring
  · rw [hd, h, h₂, hT, hN, hR]; ring

example := notranja_energija 3 12 6 2 12 10 11 1 8 4 2 360 396 36 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := notranja_energija 5 12 6 2 12 10 11 1 8 4 2 600 660 60 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Prvi zakon termodinamike -/

/-- Plin potiska bat s ploščino S s silo p·S (tlak p se med premikom lahko spreminja), okolica pritiska nazaj z enako veliko
silo. Delo je integral sile po premiku od 0 do x: plin opravi A', okolica plinu dovede A. Prvi zakon: ΔW_n = A + Q. Pri
stalnem tlaku je delo −p·ΔV, ΔV = S·x.
obrazec: »A = -A'«
obrazec: »A' = -A«
obrazec: »A = -p\,\Delta V«
obrazec: »A = \Delta W_n - Q«
obrazec: »Q = \Delta W_n - A« -/
theorem delo_in_toplota (S x dV Ap A Q dW : ℝ) (p : ℝ → ℝ) (hA : Ap = ∫ y in (0 : ℝ)..x, p y * S)
    (hB : A = ∫ y in (0 : ℝ)..x, -(p y * S)) (hV : dV = S * x) (h : dW = A + Q) :
    A = -Ap ∧ Ap = -A ∧ (∀ p₀, (∀ y, p y = p₀) → A = -p₀ * dV) ∧ A = dW - Q ∧ Q = dW - A := by
  have e : A = -Ap := by rw [hA, hB, intervalIntegral.integral_neg]
  refine ⟨e, by linarith, fun p₀ hp => ?_, by linarith, by linarith⟩
  rw [hB, hV]
  simp only [hp, intervalIntegral.integral_const, smul_eq_mul, sub_zero]
  ring

example := delo_in_toplota 2 0.5 1 _ _ 350 _ (fun _ => 100) rfl rfl (by norm_num) rfl

/-- Notranja energija idealnega plina je odvisna le od temperature (`notranja_energija`), ta pa ostane enaka.
obrazec: »\Delta W_n = 0«
obrazec: »Q = -A«
obrazec: »A = -Q« -/
theorem izotermna_sprememba (C T₁ T₂ W₁ W₂ dW A Q : ℝ) (hT : T₂ = T₁) (h₁ : W₁ = C * T₁) (h₂ : W₂ = C * T₂)
    (hd : dW = W₂ - W₁) (h : dW = A + Q) : dW = 0 ∧ Q = -A ∧ A = -Q := by
  have e : dW = 0 := by rw [hd, h₁, h₂, hT, sub_self]
  exact ⟨e, by linarith, by linarith⟩

example := izotermna_sprememba 3 300 300 900 900 0 (-224) 224 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Pri stalni prostornini plin ne opravi dela: Q_v = ΔW_n. Pri stalnem tlaku opravi A' = p·ΔV: Q_p = ΔW_n + A'.
Specifična toplota je c = Q/(m·ΔT). Sprememba ΔW_n je v obeh primerih ista (odvisna le od temperature).
obrazec: »Q = m c_v \Delta T«
obrazec: »Q = m c_p \Delta T«
obrazec: »A' = \frac{m}{M} R \Delta T«
obrazec: »c_p = c_v + \frac{R}{M}«
obrazec: »c_p - c_v = \frac{R}{M}«
obrazec: »Q_p - Q_v = m (c_p - c_v) \Delta T«
obrazec: »M = \frac{R}{c_p - c_v}« -/
theorem specificni_toploti (m M R p V₁ V₂ T₁ T₂ dT dW Ap Qv Qp cv cp : ℝ) (hm : 0 < m) (hM : 0 < M)
    (hR : 0 < R) (hdT : dT ≠ 0) (hT : dT = T₂ - T₁) (h₁ : p * V₁ = m / M * R * T₁)
    (h₂ : p * V₂ = m / M * R * T₂) (hA : Ap = p * (V₂ - V₁)) (hQv : Qv = dW) (hQp : Qp = dW + Ap)
    (hcv : cv = Qv / (m * dT)) (hcp : cp = Qp / (m * dT)) :
    Qv = m * cv * dT ∧ Qp = m * cp * dT ∧ Ap = m / M * R * dT ∧ cp = cv + R / M ∧ cp - cv = R / M ∧
    Qp - Qv = m * (cp - cv) * dT ∧ M = R / (cp - cv) := by
  have a : Ap = m / M * R * dT := by rw [hA, hT]; linarith
  have b₁ : Qv = m * cv * dT := by rw [hcv]; field_simp
  have b₂ : Qp = m * cp * dT := by rw [hcp]; field_simp
  have d : cp - cv = R / M := by
    rw [hcp, hcv, hQp, hQv, a]
    field_simp
    ring
  exact ⟨b₁, b₂, a, by linarith, d, by rw [b₁, b₂]; ring, by rw [d]; field_simp⟩

example := specificni_toploti 8 4 12 12 20 22 10 11 1 36 24 36 60 4.5 7.5 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Iz ΔW_n = (f/2)(m/M)RΔT (`notranja_energija`; f = 3 enoatomni, f = 5 dvoatomni plin), c_v = ΔW_n/(mΔT) in c_p =
c_v + R/M (`specificni_toploti`).
obrazec: »c_v = \frac{3R}{2M}«
obrazec: »c_p = \frac{5R}{2M}«
obrazec: »c_v = \frac{5R}{2M}«
obrazec: »c_p = \frac{7R}{2M}«
obrazec: »\Delta W_n = m c_v \Delta T = \frac{3}{2}\,\frac{m}{M}\,R\,\Delta T«
obrazec: »\Delta W_n = m c_v \Delta T = \frac{5}{2}\,\frac{m}{M}\,R\,\Delta T«
obrazec: »Q = m c_p \Delta T = \frac{7}{2}\,\frac{m}{M} R \Delta T« -/
theorem specificni_toploti_po_atomih (f m M R dT dW Q cv cp : ℝ) (hm : 0 < m) (hM : 0 < M) (hdT : dT ≠ 0)
    (hW : dW = f / 2 * (m / M) * R * dT) (hcv : cv = dW / (m * dT)) (hcp : cp = cv + R / M)
    (hQ : cp = Q / (m * dT)) :
    dW = m * cv * dT ∧ Q = m * cp * dT ∧ (f = 3 → cv = 3 * R / (2 * M) ∧ cp = 5 * R / (2 * M) ∧
    m * cv * dT = 3 / 2 * (m / M) * R * dT) ∧ (f = 5 → cv = 5 * R / (2 * M) ∧ cp = 7 * R / (2 * M) ∧
    m * cv * dT = 5 / 2 * (m / M) * R * dT ∧ m * cp * dT = 7 / 2 * (m / M) * R * dT) := by
  have a : cv = f * R / (2 * M) := by rw [hcv, hW]; field_simp
  refine ⟨by rw [hcv]; field_simp, by rw [hQ]; field_simp, ?_, ?_⟩ <;> rintro rfl
  · refine ⟨a, ?_, ?_⟩
    · rw [hcp, a]; field_simp; ring
    · rw [a]; field_simp
  · refine ⟨a, ?_, ?_, ?_⟩
    · rw [hcp, a]; field_simp; ring
    · rw [a]; field_simp
    · rw [hcp, a]; field_simp; ring

example := specificni_toploti_po_atomih 3 8 4 12 1 36 60 4.5 7.5 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := specificni_toploti_po_atomih 5 8 4 12 1 60 84 7.5 10.5 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Toplotni stroji in elektrarne -/

/-- V krožni spremembi je notranja energija na koncu ista: 0 = Q₁ − Q₂ − A. Izkoristek je η = A/Q₁. Kurilna vrednost
je q = Q₁/m, moč P = A/t.
obrazec: »A = \eta\, Q_1«
obrazec: »A = \eta Q_1«
obrazec: »A = Q_1 - Q_2«
obrazec: »Q_1 = \dfrac{A}{\eta}«
obrazec: »m = \dfrac{Q_1}{q}«
obrazec: »A = P t« -/
theorem toplotni_stroj (Q₁ Q₂ A η m q P t : ℝ) (hQ₁ : 0 < Q₁) (hA : 0 < A) (hm : 0 < m) (ht : 0 < t)
    (h : 0 = Q₁ - Q₂ - A) (hη : η = A / Q₁) (hq : q = Q₁ / m) (hP : P = A / t) :
    A = η * Q₁ ∧ A = Q₁ - Q₂ ∧ Q₁ = A / η ∧ m = Q₁ / q ∧ A = P * t := by
  refine ⟨by rw [hη]; field_simp, by linarith, by rw [hη]; field_simp, by rw [hq]; field_simp, by rw [hP]; field_simp⟩

example := toplotni_stroj 8400 5600 2800 (1 / 3) 2 4200 1400 2 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Drugi zakon termodinamike: entropija se ne zmanjša, Q₁/T₁ ≤ Q₂/T₂; pri idealnem (obrnljivem) stroju velja
enačaj. Izkoristek je η = A/Q₁, A = Q₁ − Q₂ (`toplotni_stroj`).
obrazec: »\eta_C = 1 - \dfrac{T_2}{T_1}«
obrazec: »\eta = 1 - \dfrac{T_2}{T_1}«
obrazec: »\eta = 1 - \dfrac{T_c}{T_h}«
obrazec: »T_1 = \dfrac{T_2}{1 - \eta_C}« -/
theorem carnotov_izkoristek (Q₁ Q₂ A T₁ T₂ η : ℝ) (hQ₁ : 0 < Q₁) (hT₁ : 0 < T₁) (hT₂ : 0 < T₂)
    (hA : A = Q₁ - Q₂) (hη : η = A / Q₁) (h : Q₁ / T₁ ≤ Q₂ / T₂) :
    η ≤ 1 - T₂ / T₁ ∧ (Q₁ / T₁ = Q₂ / T₂ → η = 1 - T₂ / T₁ ∧ T₁ = T₂ / (1 - η)) := by
  have a : η = 1 - Q₂ / Q₁ := by rw [hη, hA]; field_simp
  refine ⟨?_, fun e => ?_⟩
  · have : T₂ / T₁ ≤ Q₂ / Q₁ := by
      rw [div_le_div_iff₀ hT₁ hQ₁]
      rw [div_le_div_iff₀ hT₁ hT₂] at h
      linarith
    linarith
  · have b : Q₂ / Q₁ = T₂ / T₁ := by
      rw [div_eq_div_iff hT₁.ne' hT₂.ne'] at e
      rw [div_eq_div_iff hQ₁.ne' hT₁.ne']
      linarith
    have d : η = 1 - T₂ / T₁ := by rw [a, b]
    refine ⟨d, ?_⟩
    rw [d, sub_sub_cancel]
    field_simp

example := carnotov_izkoristek 1000 500 500 500 250 0.5 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- V času t se razcepi N jeder, vsako sprosti energijo W₁; jedro ima maso m₁ = m/N.
obrazec: »P = \dfrac{N}{t} \cdot W_1«
obrazec: »N = \dfrac{P_t\, t}{W_1}«
obrazec: »m = N\, m_1« -/
theorem moc_reaktorja (N t W₁ E P m m₁ : ℝ) (hN : 0 < N) (ht : 0 < t) (hW₁ : 0 < W₁) (hE : E = N * W₁)
    (hP : P = E / t) (hm : m₁ = m / N) : P = N / t * W₁ ∧ N = P * t / W₁ ∧ m = N * m₁ := by
  subst hE hP hm
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

example := moc_reaktorja 12 2 3 36 18 6 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Toplotna moč P_t se porazdeli na električno P_el in odvedeno P_odv; izkoristek je η = P_el/P_t. V času t vodo z
maso m in prostornino V segreje toplota Q = P_odv·t.
obrazec: »P_{el} = \eta\, P_t«
obrazec: »P_{odv} = P_t - P_{el}«
obrazec: »P_{odv} = (1 - \eta) P_t«
obrazec: »P_t = \dfrac{P_{el}}{\eta}«
obrazec: »P_{odv} = \dfrac{m}{t} c_v \Delta T«
obrazec: »\Phi_V = \dfrac{m/t}{\rho}« -/
theorem hladilna_voda (Pt Pe Po η m t c dT Q V ρ Φ : ℝ) (hPt : 0 < Pt) (hη : 0 < η) (hm : 0 < m)
    (ht : 0 < t) (hV : 0 < V) (h : Pt = Pe + Po) (hη : η = Pe / Pt) (hc : Q = m * c * dT) (hP : Po = Q / t)
    (hρ : ρ = m / V) (hΦ : Φ = V / t) :
    Pe = η * Pt ∧ Po = Pt - Pe ∧ Po = (1 - η) * Pt ∧ Pt = Pe / η ∧ Po = m / t * c * dT ∧ Φ = m / t / ρ := by
  have a : Pe = η * Pt := by rw [hη]; field_simp
  refine ⟨a, by linarith, by linarith, by rw [a]; field_simp, by rw [hP, hc]; ring, ?_⟩
  rw [hΦ, hρ]
  field_simp

example := hladilna_voda 100 25 75 0.25 10 2 5 3 150 5 2 2.5 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Toplotni tok je toplota na enoto časa; Q₁ uide brez izolacije, Q₂ z njo.
obrazec: »\Delta Q = \Delta P \cdot t« -/
theorem prihranek_toplote (P₁ P₂ Q₁ Q₂ dP dQ t : ℝ) (ht : 0 < t) (h₁ : P₁ = Q₁ / t) (h₂ : P₂ = Q₂ / t)
    (hP : dP = P₁ - P₂) (hQ : dQ = Q₁ - Q₂) : dQ = dP * t := by
  subst h₁ h₂ hP hQ
  field_simp

example := prihranek_toplote 400 200 1200 600 200 600 3 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Kalorimetrija -/

/-- Specifična toplota je c = Q/(m·ΔT), talilna toplota L_f = Q₁/m. Led pri 0 °C se stali (Q₁), nato se voda segreje
na T (Q₂).
obrazec: »c = \dfrac{Q}{m \Delta T}«
obrazec: »\Delta T = \dfrac{Q}{m \cdot c}«
obrazec: »Q = m L_f + m c (T - 0)« -/
theorem specificna_toplota (Q m c dT T L Q₁ Q₂ Qs : ℝ) (hm : 0 < m) (hc : 0 < c) (hdT : dT ≠ 0)
    (h : Q = m * c * dT) (h₁ : L = Q₁ / m) (h₂ : Q₂ = m * c * (T - 0)) (hs : Qs = Q₁ + Q₂) :
    c = Q / (m * dT) ∧ dT = Q / (m * c) ∧ Qs = m * L + m * c * (T - 0) := by
  refine ⟨by rw [h]; field_simp, by rw [h]; field_simp, ?_⟩
  rw [hs, h₂, h₁]
  field_simp

example := specificna_toplota 24 2 4 3 5 336 672 40 712 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Brez izgub je vsota prejetih toplot nič: m₁c₁(T − T₁) + m₂c₂(T − T₂) = 0. Pri isti snovi (c₁ = c₂) je T tehtano
povprečje.
obrazec: »m_1 c_1 (T_1 - T) = m_2 c_2 (T - T_2)«
obrazec: »m_2 c (T_2 - T) = m_1 c (T - T_1)«
obrazec: »m_1 c (T - T_1) = m_2 c (T_2 - T)«
obrazec: »T = \dfrac{m_1 T_1 + m_2 T_2}{m_1 + m_2}« -/
theorem mesanje (m₁ m₂ c₁ c₂ T₁ T₂ T : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hc₁ : 0 < c₁)
    (h : m₁ * c₁ * (T - T₁) + m₂ * c₂ * (T - T₂) = 0) :
    m₁ * c₁ * (T₁ - T) = m₂ * c₂ * (T - T₂) ∧ m₂ * c₂ * (T₂ - T) = m₁ * c₁ * (T - T₁) ∧
    m₁ * c₁ * (T - T₁) = m₂ * c₂ * (T₂ - T) ∧ (c₁ = c₂ → T = (m₁ * T₁ + m₂ * T₂) / (m₁ + m₂)) := by
  refine ⟨by linarith, by linarith, by linarith, ?_⟩
  rintro rfl
  rw [eq_div_iff (by positivity)]
  exact mul_left_cancel₀ hc₁.ne' (by linarith)

example := mesanje 1 3 4 4 20 60 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Voda se ohladi s T_v na T, led pri 0 °C (masa m_l) se stali in njegova voda segreje na T; brez izgub je vsota
toplot nič. Če se stali le del ledu (masa m_s), ostane pri 0 °C.
obrazec: »m_v c (T_v - T) = m_l q_t + m_l c (T - 0)«
obrazec: »m_w c (T_w - T) = m_{ice} L_f + m_{ice} c (T - 0)«
obrazec: »m_w c (T_1 - T_2) = m_{ice} (L_f + c T_2)«
obrazec: »m_v c (T_v - 0) = m_{stal} q_t« -/
theorem led_v_vodi (mv ml ms c Tv T q : ℝ) (h : mv * c * (T - Tv) + (ml * q + ml * c * (T - 0)) = 0)
    (h₀ : mv * c * (0 - Tv) + ms * q = 0) :
    mv * c * (Tv - T) = ml * q + ml * c * (T - 0) ∧ mv * c * (Tv - T) = ml * (q + c * T) ∧
    mv * c * (Tv - 0) = ms * q := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := led_v_vodi 10 1 (100 / 23) 4 40 28 368 (by norm_num) (by norm_num)

/-! ## Prevajanje in sevanje -/

/-- V steni debeline d je toplotni tok P skozi ploščino S povsod enak; temperatura u se spreminja po zakonu o prevajanju
P = −λ·S·du/dx. Na levi je T₁, na desni T₂.
obrazec: »P_0 = \dfrac{\lambda_1\,S\,\Delta T}{d_1}«
obrazec: »d = \dfrac{\lambda\,S\,\Delta T}{P}« -/
theorem prevajanje (lam S d P T₁ T₂ : ℝ) (u u' : ℝ → ℝ) (hl : 0 < lam) (hS : 0 < S) (hd : 0 < d) (hP : P ≠ 0)
    (hu : ∀ x, HasDerivAt u (u' x) x) (h : ∀ x, P = -(lam * S * u' x)) (h₁ : u 0 = T₁) (h₂ : u d = T₂) :
    P = lam * S * (T₁ - T₂) / d ∧ d = lam * S * (T₁ - T₂) / P := by
  have e : ∀ x, u' x = -(P / (lam * S)) := fun x => by rw [h x]; field_simp
  have g := FizGibanje.lega_pri_stalnem_pospesku u (fun _ => -(P / (lam * S))) 0 (-(P / (lam * S)))
    (fun x => hasDerivAt_const x _) rfl (fun x => (hu x).congr_deriv (e x)) d
  rw [h₂, h₁] at g
  have k : lam * S * (T₁ - T₂) = P * d := by
    rw [show T₁ - T₂ = P / (lam * S) * d by linarith]
    field_simp
  exact ⟨by rw [k]; field_simp, by rw [k]; field_simp⟩

example := prevajanje 2 3 5 6 20 15 (fun x => 20 - x) (fun _ => -1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (fun x => by simpa using (hasDerivAt_id x).const_sub 20) (fun _ => by norm_num) (by norm_num) (by norm_num)

/-- Skozi oba sloja teče isti toplotni tok P (`prevajanje`), temperaturni razliki se seštejeta. Toplota v času t je
Q = P·t.
obrazec: »P = \dfrac{S\,\Delta T}{\dfrac{d_1}{\lambda_1} + \dfrac{d_2}{\lambda_2}}«
obrazec: »Q = P\,t« -/
theorem dvoslojna_stena (P S d₁ d₂ l₁ l₂ T₁ T₂ dT Q t : ℝ) (hS : 0 < S) (hd₁ : 0 < d₁) (hd₂ : 0 < d₂)
    (hl₁ : 0 < l₁) (hl₂ : 0 < l₂) (ht : 0 < t) (h₁ : P = l₁ * S * T₁ / d₁) (h₂ : P = l₂ * S * T₂ / d₂)
    (hT : dT = T₁ + T₂) (hQ : P = Q / t) : P = S * dT / (d₁ / l₁ + d₂ / l₂) ∧ Q = P * t := by
  have e₁ : T₁ = P * d₁ / (l₁ * S) := by rw [h₁]; field_simp
  have e₂ : T₂ = P * d₂ / (l₂ * S) := by rw [h₂]; field_simp
  refine ⟨?_, by rw [hQ]; field_simp⟩
  rw [hT, e₁, e₂, eq_div_iff (by positivity)]
  field_simp

example := dvoslojna_stena 12 2 1 3 2 1 3 18 21 48 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Stefanov zakon: črno telo s temperaturo T izseva gostoto toka σT⁴; moč je gostota toka krat površina. Iz okolice
s temperaturo T_o telo prejme σT_o⁴ na enoto površine.
obrazec: »P = \sigma\,S\,T^4«
obrazec: »\dfrac{P_2}{P_1} = \left(\dfrac{T_2}{T_1}\right)^4«
obrazec: »P = \sigma\,S\,(T_{\text{k}}^4 - T_{\text{o}}^4)« -/
theorem sevanje_crnega_telesa (σ S T₁ T₂ j₁ j₂ P₁ P₂ P : ℝ) (hσ : 0 < σ) (hS : 0 < S) (hT₁ : 0 < T₁)
    (h₁ : j₁ = σ * T₁ ^ 4) (h₂ : j₂ = σ * T₂ ^ 4) (hj₁ : j₁ = P₁ / S) (hj₂ : j₂ = P₂ / S) (hP : P = P₁ - P₂) :
    P₁ = σ * S * T₁ ^ 4 ∧ P₂ / P₁ = (T₂ / T₁) ^ 4 ∧ P = σ * S * (T₁ ^ 4 - T₂ ^ 4) := by
  have e₁ : P₁ = σ * S * T₁ ^ 4 := by rw [h₁] at hj₁; field_simp at hj₁; linarith
  have e₂ : P₂ = σ * S * T₂ ^ 4 := by rw [h₂] at hj₂; field_simp at hj₂; linarith
  refine ⟨e₁, by rw [e₁, e₂]; field_simp, by rw [hP, e₁, e₂]; ring⟩

example := sevanje_crnega_telesa 2 3 2 1 32 2 96 6 90 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Spekter črnega telesa ima obliko T⁵·h(λT) (tako je tudi v Planckovem zakonu), h pa ima en sam vrh, pri k_W. Vrh
spektra pri temperaturi T je pri valovni dolžini l (Wienov zakon). Za dve telesi sledi razmerje temperatur.
obrazec: »\lambda_{\max}\,T = k_{\text{W}}«
obrazec: »T = \dfrac{k_{\text{W}}}{\lambda_{\max}}«
obrazec: »\dfrac{T_1}{T_2} = \dfrac{\lambda_2}{\lambda_1}«
pogoj: »zvezda seva kot črno telo« -/
theorem wienov_zakon (h : ℝ → ℝ) (B : ℝ → ℝ → ℝ) (kW T₁ T₂ l₁ l₂ : ℝ) (hk : 0 < kW) (hT₁ : 0 < T₁) (hT₂ : 0 < T₂)
    (hl₁ : 0 < l₁) (hl₂ : 0 < l₂) (hB : ∀ l T, B l T = T ^ 5 * h (l * T)) (hv : ∀ x, 0 < x → x ≠ kW → h x < h kW)
    (h₁ : ∀ l, 0 < l → B l T₁ ≤ B l₁ T₁) (h₂ : ∀ l, 0 < l → B l T₂ ≤ B l₂ T₂) :
    l₁ * T₁ = kW ∧ T₁ = kW / l₁ ∧ T₁ / T₂ = l₂ / l₁ := by
  have key : ∀ l T, 0 < l → 0 < T → (∀ m, 0 < m → B m T ≤ B l T) → l * T = kW := by
    intro l T hl hT hm
    by_contra hne
    have a := hm (kW / T) (by positivity)
    rw [hB, hB, div_mul_cancel₀ _ hT.ne'] at a
    exact absurd (le_of_mul_le_mul_left a (by positivity)) (not_le.mpr (hv _ (by positivity) hne))
  have e₁ := key l₁ T₁ hl₁ hT₁ h₁
  have e₂ := key l₂ T₂ hl₂ hT₂ h₂
  refine ⟨e₁, by rw [← e₁]; field_simp, ?_⟩
  rw [div_eq_div_iff hT₂.ne' hl₁.ne']
  linarith

example := wienov_zakon (fun x => -(x - 6) ^ 2) (fun l T => T ^ 5 * -(l * T - 6) ^ 2) 6 2 3 3 2 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (fun _ _ => rfl)
  (fun x _ hx => by have : 0 < (x - 6) ^ 2 := by { have := sub_ne_zero.mpr hx; positivity }
                    norm_num; exact this)
  (fun l _ => by norm_num; positivity) (fun l _ => by norm_num; positivity)

/-- Zvezda je krogla s površino 4πR² in seva kot črno telo (`sevanje_crnega_telesa`).
obrazec: »\dfrac{L}{L_{\odot}} = \left(\dfrac{R}{R_{\odot}}\right)^2 \left(\dfrac{T}{T_{\odot}}\right)^4«
obrazec: »\dfrac{R}{R_{\odot}} = \sqrt{\dfrac{L}{L_{\odot}}} \left(\dfrac{T_{\odot}}{T}\right)^2«
obrazec: »\dfrac{L_1}{L_2} = \left(\dfrac{T_1}{T_2}\right)^4«
pogoj: »zvezda seva kot črno telo« -/
theorem izsev_zvezde (σ R₁ R₂ T₁ T₂ L₁ L₂ : ℝ) (hσ : 0 < σ) (hR₁ : 0 < R₁) (hR₂ : 0 < R₂) (hT₁ : 0 < T₁)
    (hT₂ : 0 < T₂) (h₁ : L₁ = σ * (4 * Real.pi * R₁ ^ 2) * T₁ ^ 4)
    (h₂ : L₂ = σ * (4 * Real.pi * R₂ ^ 2) * T₂ ^ 4) :
    L₁ / L₂ = (R₁ / R₂) ^ 2 * (T₁ / T₂) ^ 4 ∧ R₁ / R₂ = √(L₁ / L₂) * (T₂ / T₁) ^ 2 ∧
    (R₁ = R₂ → L₁ / L₂ = (T₁ / T₂) ^ 4) := by
  have hπ := Real.pi_pos
  have h : L₁ / L₂ = (R₁ / R₂) ^ 2 * (T₁ / T₂) ^ 4 := by rw [h₁, h₂]; field_simp
  refine ⟨h, ?_, fun e => by rw [h, e]; field_simp⟩
  rw [← koren (show 0 ≤ R₁ / R₂ * (T₁ / T₂) ^ 2 by positivity) (by rw [h]; ring)]
  field_simp

example := izsev_zvezde 1 2 1 3 1 (1296 * Real.pi) (4 * Real.pi) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by ring) (by ring)

/-- Izsev L se na razdalji r enakomerno porazdeli po krogli s površino 4πr².
obrazec: »j = \dfrac{L_{\odot}}{4\pi r^2}«
obrazec: »r = \sqrt{\dfrac{L}{4\pi j}}« -/
theorem gostota_toka_zvezde (L r j S : ℝ) (hr : 0 < r) (hL : 0 < L) (hS : S = 4 * Real.pi * r ^ 2)
    (h : j = L / S) : j = L / (4 * Real.pi * r ^ 2) ∧ r = √(L / (4 * Real.pi * j)) := by
  have hπ := Real.pi_pos
  subst hS h
  refine ⟨rfl, koren hr.le ?_⟩
  field_simp

example := gostota_toka_zvezde (16 * Real.pi) 2 1 (16 * Real.pi) (by norm_num) (by positivity) (by ring)
  (by field_simp)

end Evklid.Generatorji.FizToplota
