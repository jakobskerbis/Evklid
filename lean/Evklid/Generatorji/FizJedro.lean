/-
Obrazci generatorjev FIZ: vodikov atom, fotoefekt, jedrske reakcije in razpadi, reaktor, merske napake, grafi meritev.

Kako brati izreke: predpostavke so definicije (relativna napaka δ = Δx/x, povprečje, frekvenca) in zakoni (energija fotona
hν, ohranitev energije, gibalne količine, nukleonov in naboja, hitrost razpada N' = −λN); obrazec iz njih sledi. Pravila za
napake produktov so linearni približek: relativna napaka je največja relativna sprememba v prvem redu (`NajvecjaNapaka`).
Količine so realna števila brez enot. Ni v Leanu: da zakoni za resnične pojave veljajo (izkustvo), vrednosti konstant.
-/
module

public import Mathlib
public import Evklid.Generatorji.FizGibanje

public section

namespace Evklid.Generatorji.FizJedro

private theorem koren {x y : ℝ} (hx : 0 ≤ x) (h : x ^ 2 = y) : x = √y := by
  rw [← h, Real.sqrt_sq hx]

/-! ## Atom in foton -/

/-- Energija fotona je hν, c = λν. Ohranitev energije: pri izsevanju je E_z = E_k + W_f, pri absorpciji pa E_{n_z} +
W_f = E_{n_k} (tu E₁ + W = E₂).
obrazec: »W_f = E_z - E_k = \dfrac{hc}{\lambda}«
obrazec: »\lambda = \dfrac{hc}{\Delta E}«
obrazec: »E_{n_k} = E_{n_z} + W_f« -/
theorem prehod_v_atomu (h c l ν W Ez Ek E₁ E₂ : ℝ) (hh : 0 < h) (hl : 0 < l) (hc : 0 < c) (hν : c = l * ν)
    (hW : W = h * ν) (he : Ez = Ek + W) (ha : E₂ - W = E₁) :
    W = Ez - Ek ∧ Ez - Ek = h * c / l ∧ l = h * c / (Ez - Ek) ∧ E₂ = E₁ + W := by
  have a : W = h * c / l := by rw [hW, hν]; field_simp
  have b : Ez - Ek = W := by linarith
  refine ⟨b.symm, by rw [b, a], ?_, by linarith⟩
  rw [b, a]
  field_simp

example := prehod_v_atomu 2 12 4 3 6 10 4 1 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Energija fotona je hν, c = λν. Laser z močjo P v času t odda N fotonov, skupna energija je N·W.
obrazec: »W_f = \dfrac{h c}{\lambda}«
obrazec: »E = \dfrac{hc}{\lambda}«
obrazec: »N = \dfrac{P t}{W_f}«
obrazec: »N = \dfrac{P}{E}« -/
theorem foton (h c l ν W P t N : ℝ) (hh : 0 < h) (hl : 0 < l) (hc : 0 < c) (ht : 0 < t) (hν : c = l * ν)
    (hW : W = h * ν) (hP : P = N * W / t) : W = h * c / l ∧ N = P * t / W ∧ (t = 1 → N = P / W) := by
  have a : W = h * c / l := by rw [hW, hν]; field_simp
  have b : 0 < W := by rw [a]; positivity
  have d : N = P * t / W := by rw [hP]; field_simp
  exact ⟨a, d, fun e => by rw [d, e, mul_one]⟩

example := foton 2 12 4 3 6 30 2 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

example := foton 2 12 4 3 6 60 1 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Foton ionizira atom, če je njegova energija hc/λ (`foton`) vsaj ionizacijska energija W. Največja taka valovna
dolžina je l₀.
obrazec: »\lambda_{max} = \dfrac{hc}{W_{ion}}« -/
theorem ionizacija (h c W l₀ : ℝ) (hh : 0 < h) (hc : 0 < c) (hW : 0 < W)
    (h₀ : IsGreatest {l : ℝ | 0 < l ∧ W ≤ h * c / l} l₀) : l₀ = h * c / W := by
  refine h₀.unique ⟨⟨by positivity, by rw [div_div_cancel₀ (by positivity)]⟩, ?_⟩
  rintro l ⟨hl, h₁⟩
  rw [le_div_iff₀ hl] at h₁
  rw [le_div_iff₀ hW]
  linarith

example := ionizacija 2 12 4 6 (by norm_num) (by norm_num) (by norm_num)
  ⟨⟨by norm_num, by norm_num⟩, fun l ⟨hl, h⟩ => by rw [le_div_iff₀ hl] at h; linarith⟩

/-- Vsaka spektralna črta ustreza paru različnih stanj izmed 1, 2, …, n (prehod z višjega na nižje); pare štejemo kot
množice z dvema elementoma (enako štejemo pare pri rokovanju).
obrazec: »N = \dfrac{n(n-1)}{2}« -/
theorem spektralne_crte (n N : ℕ) (h : N = ((Finset.Icc 1 n).powersetCard 2).card) : N = n * (n - 1) / 2 := by
  rw [h, Finset.card_powersetCard, Nat.card_Icc, Nat.add_sub_cancel, Nat.choose_two_right]

example := spektralne_crte 6 15 (by decide)

/-- Foton z energijo E = hν odda energijo elektronu: E = A + W_k (A je izstopno delo, W_k največja kinetična
energija). Zaporna napetost U ustavi najhitrejše elektrone: W_k − e·U = 0. Pri mejni valovni dolžini l₀ je W_k =
0.
obrazec: »W_{k,max} = \dfrac{hc}{\lambda} - A_i«
obrazec: »e_0 U_z = W_{k,max}«
obrazec: »\dfrac{hc}{\lambda_0} = A_i«
obrazec: »\dfrac{hc}{\lambda} = A_i + e_0 U_z«
obrazec: »v = \sqrt{\dfrac{2W_{k,max}}{m_e}}«
obrazec: »\lambda_0 = \dfrac{hc}{W}«
obrazec: »eV_s = E - W«
obrazec: »W = E - eV_s« -/
theorem fotoefekt (h c l ν l₀ ν₀ E A W e U m v : ℝ) (hh : 0 < h) (hc : 0 < c) (hl : 0 < l) (hl₀ : 0 < l₀)
    (hm : 0 < m) (hv : 0 ≤ v) (hν : c = l * ν) (hν₀ : c = l₀ * ν₀) (hE : E = h * ν) (he : E = A + W)
    (h₀ : h * ν₀ = A + 0) (hU : W - e * U = 0) (hW : W = m * v ^ 2 / 2) :
    W = h * c / l - A ∧ e * U = W ∧ h * c / l₀ = A ∧ h * c / l = A + e * U ∧ v = √(2 * W / m) ∧
    l₀ = h * c / A ∧ e * U = E - A ∧ A = E - e * U := by
  have a : E = h * c / l := by rw [hE, hν]; field_simp
  have b : h * c / l₀ = A := by rw [← add_zero A, ← h₀, hν₀]; field_simp
  refine ⟨by linarith, by linarith, b, by linarith, koren hv ?_, ?_, by linarith, by linarith⟩
  · rw [hW]; field_simp
  · rw [← b]; field_simp

example := fotoefekt 2 12 2 6 6 2 12 4 8 1 8 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Jedrske reakcije -/

/-- Vsaka cepitev povzroči v naslednji generaciji k novih: N(g+1) = k·N(g). Moč je sorazmerna s številom cepitev.
obrazec: »N = N_1 \cdot k^g«
obrazec: »k = 1 \Rightarrow \text{stalna moč}« -/
theorem verizna_reakcija (k N₁ C : ℝ) (N P : ℕ → ℝ) (h₀ : N 0 = N₁) (h : ∀ g, N (g + 1) = k * N g)
    (hP : ∀ g, P g = C * N g) : (∀ g, N g = N₁ * k ^ g) ∧ (k = 1 → ∀ g, P g = P 0) := by
  have e : ∀ g, N g = N₁ * k ^ g := fun g => by
    induction g with
    | zero => rw [h₀, pow_zero, mul_one]
    | succ g ih => rw [h, ih, pow_succ]; ring
  exact ⟨e, fun hk g => by rw [hP, hP, e, e, hk]; simp⟩

example := verizna_reakcija 1 8 2 (fun _ => 8) (fun _ => 16) rfl (fun _ => by norm_num) (fun _ => by norm_num)

example := verizna_reakcija 2 8 1 (fun g => 8 * 2 ^ g) (fun g => 8 * 2 ^ g) (by norm_num) (fun g => by rw [pow_succ]; ring)
  (fun g => by ring)

/-- Vsaka reakcija sprosti energijo W₁, vseh N skupaj W. Množina je N/N_A, molska masa M = m/n, masa enega jedra m₁
= m/N.
obrazec: »N = \dfrac{W}{W_1}«
obrazec: »N = \dfrac{Q}{W_1}«
obrazec: »m = \dfrac{N}{N_A} M«
obrazec: »m_U = N\, m_1« -/
theorem stevilo_cepitev (N W W₁ NA n M m m₁ : ℝ) (hN : 0 < N) (hW₁ : 0 < W₁) (hNA : 0 < NA) (h : W = N * W₁)
    (hn : n = N / NA) (hM : M = m / n) (h₁ : m₁ = m / N) : N = W / W₁ ∧ m = N / NA * M ∧ m = N * m₁ := by
  subst h hn hM h₁
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

example := stevilo_cepitev 12 24 2 6 2 5 10 (5 / 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Pri razpadu alfa odleti jedro ⁴₂He, pri beta minus elektron z nabojem −1. Ohranita se število nukleonov in
naboj.
obrazec: »A_1 - 4N_\alpha = A_2«
obrazec: »Z_1 - 2N_\alpha + N_\beta = Z_2« -/
theorem razpadna_vrsta (A₁ A₂ Z₁ Z₂ Na Nb : ℝ) (hA : A₁ = A₂ + Na * 4 + Nb * 0)
    (hZ : Z₁ = Z₂ + Na * 2 + Nb * -1) : A₁ - 4 * Na = A₂ ∧ Z₁ - 2 * Na + Nb = Z₂ := by
  constructor <;> linarith

example := razpadna_vrsta 226 206 88 82 5 4 (by norm_num) (by norm_num)

/-- Pred razpadom jedro miruje, zato sta gibalni količini delca alfa in novega jedra nasprotno enaki; W = p²/(2m),
skupaj dasta reakcijsko energijo W_r.
obrazec: »p_\alpha = p_{jedra},\ W = \dfrac{p^2}{2m}«
obrazec: »W_{jedra} = W_r \cdot \dfrac{m_\alpha}{m_{jedra} + m_\alpha}«
obrazec: »W_\alpha = W_r \cdot \dfrac{m_{jedra}}{m_{jedra} + m_\alpha}« -/
theorem odriv_jedra (ma mj va vj pa pj Wa Wj Wr : ℝ) (hma : 0 < ma) (hmj : 0 < mj)
    (h : ma * va + mj * -vj = 0) (h₁ : pa = ma * va) (h₂ : pj = mj * vj) (hWa : Wa = ma * va ^ 2 / 2)
    (hWj : Wj = mj * vj ^ 2 / 2) (hWr : Wr = Wa + Wj) :
    pa = pj ∧ Wa = pa ^ 2 / (2 * ma) ∧ Wj = pj ^ 2 / (2 * mj) ∧ Wj = Wr * (ma / (mj + ma)) ∧
    Wa = Wr * (mj / (mj + ma)) := by
  have e : pa = pj := by linarith
  have a : Wa = pa ^ 2 / (2 * ma) := by rw [hWa, h₁]; field_simp
  have b : Wj = pj ^ 2 / (2 * mj) := by rw [hWj, h₂]; field_simp
  refine ⟨e, a, b, ?_, ?_⟩ <;> rw [hWr, a, b, e] <;> field_simp

example := odriv_jedra 2 6 3 1 6 6 9 3 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zakon razpada: v vsakem trenutku razpade delež λ prisotnih jeder na enoto časa, N' = −λN; aktivnost je A = λN. Razpolovni
čas T je čas, v katerem ostane polovica jeder.
obrazec: »A = A_0 \cdot 2^{-t/t_{1/2}}«
obrazec: »\dfrac{A}{A_0} = 2^{-t/t_{1/2}}«
obrazec: »\dfrac{A}{A_0} = 2^{-t/T_{1/2}}«
obrazec: »\dfrac{N}{N_0} = 2^{-t/t_{1/2}}«
obrazec: »t_{1/2} = \dfrac{t \ln 2}{\ln(A_0/A)}«
obrazec: »t = t_{1/2} \cdot \dfrac{\ln(N_0/N)}{\ln 2}«
obrazec: »t = T_{1/2} \log_2\dfrac{N_0}{N}« -/
theorem radioaktivni_razpad (lam T t : ℝ) (N A : ℝ → ℝ) (hN₀ : 0 < N 0) (hT : 0 < T) (ht : 0 < t) (hl : 0 < lam)
    (h : ∀ s, HasDerivAt N (-lam * N s) s) (hA : ∀ s, A s = lam * N s) (hh : N T = N 0 / 2) :
    A t = A 0 * 2 ^ (-t / T) ∧ A t / A 0 = 2 ^ (-t / T) ∧ N t / N 0 = 2 ^ (-t / T) ∧
      T = t * Real.log 2 / Real.log (A 0 / A t) ∧ t = T * (Real.log (N 0 / N t) / Real.log 2) ∧
      t = T * Real.logb 2 (N 0 / N t) := by
  have l2 : 0 < Real.log 2 := Real.log_pos one_lt_two
  have k : ∀ s, N s = N 0 * Real.exp (-lam * s) := fun s => by
    have d : ∀ s, HasDerivAt (fun s => N s * Real.exp (lam * s)) 0 s := fun s => by
      have h₁ : HasDerivAt (fun s => lam * s) lam s := by simpa using (hasDerivAt_id s).const_mul lam
      exact ((h s).mul h₁.exp).congr_deriv (by ring)
    have e := is_const_of_deriv_eq_zero (fun s => (d s).differentiableAt) (fun s => (d s).deriv) s 0
    simp only [mul_zero, Real.exp_zero, mul_one] at e
    rw [← e, mul_assoc, ← Real.exp_add]
    simp
  have hlT : lam * T = Real.log 2 := by
    have e := k T
    rw [hh] at e
    have e₁ : Real.exp (-lam * T) = 1 / 2 := mul_left_cancel₀ hN₀.ne' (by linarith)
    have e₂ := congrArg Real.log e₁
    rw [Real.log_exp, one_div, Real.log_inv] at e₂
    linarith
  have p : ∀ s, N s / N 0 = 2 ^ (-s / T) := fun s => by
    rw [k s, mul_div_cancel_left₀ _ hN₀.ne', Real.rpow_def_of_pos two_pos, ← hlT]
    congr 1
    field_simp
  have q : A t / A 0 = 2 ^ (-t / T) := by rw [hA, hA, ← p t]; field_simp
  have hNt : 0 < N t := by rw [k t]; positivity
  have g : Real.log (N 0 / N t) = t * Real.log 2 / T := by
    rw [← inv_div, p t, Real.log_inv, Real.log_rpow two_pos]
    ring
  have gA : A 0 / A t = N 0 / N t := by rw [hA, hA]; field_simp
  have hA₀ : A 0 ≠ 0 := by rw [hA]; positivity
  refine ⟨?_, q, p t, ?_, ?_, ?_⟩
  · rw [← q]; field_simp
  · rw [gA, g]; field_simp
  · rw [g]; field_simp
  · rw [Real.logb, g]; field_simp

private theorem razpad_primer (s : ℝ) :
    HasDerivAt (fun s => 8 * Real.exp (-Real.log 2 * s)) (-Real.log 2 * (8 * Real.exp (-Real.log 2 * s))) s := by
  have h₁ : HasDerivAt (fun s => -Real.log 2 * s) (-Real.log 2) s := by
    simpa using (hasDerivAt_id s).const_mul (-Real.log 2)
  exact (h₁.exp.const_mul 8).congr_deriv (by ring)

example := radioaktivni_razpad (Real.log 2) 1 3 (fun s => 8 * Real.exp (-Real.log 2 * s))
  (fun s => Real.log 2 * (8 * Real.exp (-Real.log 2 * s))) (by positivity) (by norm_num) (by norm_num)
  (Real.log_pos one_lt_two) razpad_primer (fun _ => rfl)
  (by rw [mul_one, mul_zero, Real.exp_zero, Real.exp_neg, Real.exp_log two_pos]; norm_num)

/-! ## Merske napake -/

/-- Relativna napaka je δ = Δx/x.
obrazec: »\Delta m = \delta_{m} \cdot m«
obrazec: »\Delta l = \delta_{l} \cdot l«
obrazec: »\Delta t = \delta_{t} \cdot t«
obrazec: »\Delta U = \delta_{U} \cdot U«
obrazec: »\Delta v = \delta_v \cdot v«
obrazec: »\Delta W_k = \delta_W \cdot W_k«
obrazec: »\Delta\mathrm{ITM} = \delta_{\mathrm{ITM}} \cdot \mathrm{ITM}« -/
theorem absolutna_iz_relativne (x D δ : ℝ) (hx : 0 < x) (h : δ = D / x) : D = δ * x := by
  rw [h]
  field_simp

example := absolutna_iz_relativne 230 4.6 0.02 (by norm_num) (by norm_num)

/-- Prava vrednost a leži največ Δa stran od izmerjene, b največ Δb. Absolutna napaka vsote ali razlike je največje mogoče
odstopanje.
obrazec: »\Delta x = \Delta a + \Delta b \quad (x = a \pm b)« -/
theorem napaka_vsote (a b Da Db Dv Dr : ℝ) (ha : 0 ≤ Da) (hb : 0 ≤ Db)
    (hv : IsGreatest {r : ℝ | ∃ x y, |x - a| ≤ Da ∧ |y - b| ≤ Db ∧ r = |x + y - (a + b)|} Dv)
    (hr : IsGreatest {r : ℝ | ∃ x y, |x - a| ≤ Da ∧ |y - b| ≤ Db ∧ r = |x - y - (a - b)|} Dr) :
    Dv = Da + Db ∧ Dr = Da + Db := by
  constructor
  · refine hv.unique ⟨⟨a + Da, b + Db, by simp [abs_of_nonneg ha], by simp [abs_of_nonneg hb], ?_⟩, ?_⟩
    · rw [show a + Da + (b + Db) - (a + b) = Da + Db by ring, abs_of_nonneg (by positivity)]
    · rintro r ⟨x, y, hx, hy, rfl⟩
      rw [show x + y - (a + b) = (x - a) + (y - b) by ring]
      exact (abs_add_le _ _).trans (add_le_add hx hy)
  · refine hr.unique ⟨⟨a + Da, b - Db, by simp [abs_of_nonneg ha], by simp [abs_of_nonneg hb], ?_⟩, ?_⟩
    · rw [show a + Da - (b - Db) - (a - b) = Da + Db by ring, abs_of_nonneg (by positivity)]
    · rintro r ⟨x, y, hx, hy, rfl⟩
      rw [show x - y - (a - b) = (x - a) - (y - b) by ring]
      exact (abs_sub _ _).trans (add_le_add hx hy)

example := napaka_vsote 5 3 2 1 3 3 (by norm_num) (by norm_num)
  ⟨⟨7, 4, by norm_num, by norm_num, by norm_num⟩, by
    rintro r ⟨x, y, hx, hy, rfl⟩; rw [abs_le] at *; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]⟩
  ⟨⟨7, 2, by norm_num, by norm_num, by norm_num⟩, by
    rintro r ⟨x, y, hx, hy, rfl⟩; rw [abs_le] at *; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]⟩

/-- Količina je C·∏ (a i)^(n i). Vsako a i zamenjamo z a i·(1 + t·s i·δ i), kjer je δ i relativna napaka in s i ∈ [−1, 1]
določa smer odstopanja. `dx` je največja relativna hitrost spreminjanja pri t = 0, torej največje relativno odstopanje v prvem
redu (linearni približek za majhne napake). -/
def NajvecjaNapaka {ι : Type} [Fintype ι] (C : ℝ) (a δ : ι → ℝ) (n : ι → ℤ) (dx : ℝ) : Prop :=
  IsGreatest {r : ℝ | ∃ s : ι → ℝ, (∀ i, |s i| ≤ 1) ∧ ∃ d, HasDerivAt
    (fun t : ℝ => C * ∏ i, (a i * (1 + t * (s i * δ i))) ^ n i) d 0 ∧ r = |d / (C * ∏ i, a i ^ n i)|} dx

private theorem odvod_produkta {ι : Type} [Fintype ι] (C : ℝ) (a e : ι → ℝ) (n : ι → ℤ) (ha : ∀ i, 0 < a i) :
    HasDerivAt (fun t : ℝ => C * ∏ i, (a i * (1 + t * e i)) ^ n i) (C * (∏ i, a i ^ n i) * ∑ i, n i * e i) 0 := by
  have h₁ : ∀ i, HasDerivAt (fun t : ℝ => a i * (1 + t * e i)) (a i * e i) 0 := fun i => by
    simpa using (((hasDerivAt_id (0 : ℝ)).mul_const (e i)).const_add 1).const_mul (a i)
  have h₂ : HasDerivAt (fun t : ℝ => ∑ i, n i * Real.log (a i * (1 + t * e i))) (∑ i, n i * e i) 0 := by
    refine HasDerivAt.fun_sum fun i _ => ?_
    refine (((h₁ i).log (by simpa using (ha i).ne')).const_mul (n i : ℝ)).congr_deriv ?_
    have := (ha i).ne'
    simp only [zero_mul, add_zero, mul_one]
    field_simp
  have pos : ∀ᶠ t : ℝ in nhds 0, ∀ i, 0 < a i * (1 + t * e i) := by
    rw [Filter.eventually_all]
    intro i
    exact (h₁ i).continuousAt.eventually_const_lt (by simpa using ha i)
  have e₁ : ∀ t : ℝ, (∀ i, 0 < a i * (1 + t * e i)) →
      ∏ i, (a i * (1 + t * e i)) ^ n i = Real.exp (∑ i, n i * Real.log (a i * (1 + t * e i))) := fun t ht => by
    rw [Real.exp_sum]
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [← Real.log_zpow, Real.exp_log (zpow_pos (ht i) _)]
  have e₀ : ∏ i, a i ^ n i = Real.exp (∑ i, n i * Real.log (a i * (1 + 0 * e i))) := by
    rw [← e₁ 0 (fun i => by simpa using ha i)]
    simp
  refine ((h₂.exp.const_mul C).congr_of_eventuallyEq (pos.mono fun t ht => by simp only [e₁ t ht])).congr_deriv ?_
  rw [e₀]
  ring

/-- Največja relativna napaka v prvem redu je vsota relativnih napak, pomnoženih z velikostjo eksponenta. -/
theorem najvecja_napaka {ι : Type} [Fintype ι] (C : ℝ) (a δ : ι → ℝ) (n : ι → ℤ) (hC : C ≠ 0) (ha : ∀ i, 0 < a i)
    (hδ : ∀ i, 0 ≤ δ i) : NajvecjaNapaka C a δ n (∑ i, |(n i : ℝ)| * δ i) := by
  have hp : C * ∏ i, a i ^ n i ≠ 0 := mul_ne_zero hC (Finset.prod_pos fun i _ => zpow_pos (ha i) _).ne'
  constructor
  · refine ⟨fun i => (SignType.sign (n i : ℝ) : ℝ), fun i => ?_, _, odvod_produkta C a _ n ha, ?_⟩
    · rcases lt_trichotomy (n i : ℝ) 0 with h | h | h
      · simp [sign_neg h]
      · simp [h]
      · simp [sign_pos h]
    · rw [mul_div_cancel_left₀ _ hp]
      have : ∀ i, (n i : ℝ) * ((SignType.sign (n i : ℝ) : ℝ) * δ i) = |(n i : ℝ)| * δ i := fun i => by
        rw [← mul_assoc, self_mul_sign]
      simp only [this]
      exact (abs_of_nonneg (Finset.sum_nonneg fun i _ => mul_nonneg (abs_nonneg _) (hδ i))).symm
  · rintro r ⟨s, hs, d, hd, rfl⟩
    rw [hd.unique (odvod_produkta C a _ n ha), mul_div_cancel_left₀ _ hp]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    rw [abs_mul, abs_mul, abs_of_nonneg (hδ i)]
    exact mul_le_mul_of_nonneg_left (mul_le_of_le_one_left (hδ i) (hs i)) (abs_nonneg _)

example := najvecja_napaka 2 (fun _ : Fin 2 => 3) (fun _ => 1) (fun _ => 2) (by norm_num) (fun _ => by norm_num)
  (fun _ => by norm_num)

/-- Količina x = C·aⁿ (ploščina kvadrata ali kroga n = 2, prostornina kocke ali krogle n = 3), δ = Δa/a, dx = Δx/x.
obrazec: »\delta_{x} = n\,\delta_{r} \quad (x \propto r^n)«
obrazec: »\delta_{x} = n\,\delta_{a} \quad (x \propto a^n)«
obrazec: »\delta_{x} = n\,\delta_{d} \quad (x \propto d^n)«
obrazec: »\dfrac{\Delta Q}{Q} = n\,\dfrac{\Delta x}{x}«
pogoj: »majhne napake (linearni približek)« -/
theorem napaka_potence (C a Da δ x Dx dx : ℝ) (n : ℕ) (hC : C ≠ 0) (ha : 0 < a) (hD : 0 ≤ Da) (hδ : δ = Da / a)
    (hx : dx = Dx / x) (h : NajvecjaNapaka C (fun _ : Fin 1 => a) (fun _ => δ) (fun _ => n) dx) :
    dx = n * δ ∧ Dx / x = n * (Da / a) := by
  have hδ₀ : 0 ≤ δ := by rw [hδ]; positivity
  have e := h.unique (najvecja_napaka C (fun _ : Fin 1 => a) (fun _ => δ) (fun _ => n) hC (fun _ => ha) (fun _ => hδ₀))
  simp only [Finset.univ_unique, Finset.sum_singleton, Int.cast_natCast, Nat.abs_cast] at e
  exact ⟨e, by rw [← hx, e, hδ]⟩

private theorem ena_napaka : NajvecjaNapaka 1 (fun _ : Fin 1 => 2) (fun _ => 0.5) (fun _ => (3 : ℕ)) 1.5 := by
  have h := najvecja_napaka 1 (fun _ : Fin 1 => 2) (fun _ => 0.5) (fun _ => (3 : ℕ)) (by norm_num) (fun _ => by norm_num)
    (fun _ => by norm_num)
  convert h using 1
  norm_num

example := napaka_potence 1 2 1 0.5 8 12 1.5 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ena_napaka

/-- Količina x = C·a^p·b^q. Produkt ali kvocient (S = ab, ρ = m/V, v = s/t, R = U/I): |p| = |q| = 1; W = mv²/2, ITM = m/h²,
g = 4π²l/T²: |p| = 1, |q| = 2. Relativne napake so δa = Δa/a, δb = Δb/b, dx = Δx/x.
obrazec: »\delta_S = \delta_a + \delta_b«
obrazec: »\delta_\rho = \delta_m + \delta_V«
obrazec: »\delta_v = \delta_s + \delta_t«
obrazec: »\delta_\rho = \dfrac{\Delta m}{m} + \dfrac{\Delta V}{V}«
obrazec: »\dfrac{\Delta \rho}{\rho} = \dfrac{\Delta m}{m} + \dfrac{\Delta V}{V}«
obrazec: »\dfrac{\Delta R}{R} = \dfrac{\Delta V}{V} + \dfrac{\Delta I}{I}«
obrazec: »\dfrac{\Delta A}{A} = \dfrac{\Delta l}{l} + \dfrac{\Delta b}{b}«
obrazec: »\delta_W = \delta_m + 2\,\delta_v«
obrazec: »\delta_{\mathrm{ITM}} = \delta_m + 2\,\delta_h«
obrazec: »\delta_g = \delta_l + 2\,\delta_T«
obrazec: »\dfrac{\Delta g}{g} = \dfrac{\Delta l}{l} + 2\,\dfrac{\Delta T}{T}«
pogoj: »majhne napake (linearni približek)« -/
theorem napaka_dveh_kolicin (C a b Da Db da db x Dx dx : ℝ) (p q : ℤ) (hC : C ≠ 0) (ha : 0 < a) (hb : 0 < b)
    (hDa : 0 ≤ Da) (hDb : 0 ≤ Db) (hda : da = Da / a) (hdb : db = Db / b) (hx : dx = Dx / x) (hp : |p| = 1)
    (h : NajvecjaNapaka C (Fin.cons a fun _ : Fin 1 => b) (Fin.cons da fun _ => db) (Fin.cons p fun _ => q) dx) :
    (|q| = 1 → dx = da + db ∧ dx = Da / a + Db / b ∧ Dx / x = Da / a + Db / b) ∧
      (|q| = 2 → dx = da + 2 * db ∧ Dx / x = Da / a + 2 * (Db / b)) := by
  have h₁ : 0 ≤ da := by rw [hda]; positivity
  have h₂ : 0 ≤ db := by rw [hdb]; positivity
  have e := h.unique (najvecja_napaka C (Fin.cons a fun _ : Fin 1 => b) (Fin.cons da fun _ => db) (Fin.cons p fun _ => q) hC
    (fun i => by refine Fin.cases ?_ (fun _ => ?_) i <;> simpa) (fun i => by refine Fin.cases ?_ (fun _ => ?_) i <;> simpa))
  rw [Fin.sum_univ_succ] at e
  simp only [Fin.cons_zero, Fin.cons_succ, Finset.univ_unique, Finset.sum_singleton, ← Int.cast_abs, hp, Int.cast_one,
    one_mul] at e
  constructor <;> intro hq <;> rw [hq] at e <;> push_cast at e
  · rw [one_mul] at e
    exact ⟨e, by rw [e, hda, hdb], by rw [← hx, e, hda, hdb]⟩
  · exact ⟨e, by rw [← hx, e, hda, hdb]⟩

private theorem dve_napaki (q : ℤ) : NajvecjaNapaka 1 (Fin.cons 2 fun _ : Fin 1 => 4) (Fin.cons 0.5 fun _ => 0.25)
    (Fin.cons 1 fun _ => q) (0.5 + |(q : ℝ)| * 0.25) := by
  have h := najvecja_napaka 1 (Fin.cons 2 fun _ : Fin 1 => 4) (Fin.cons 0.5 fun _ => 0.25) (Fin.cons 1 fun _ => q)
    (by norm_num) (fun i => by refine Fin.cases ?_ (fun _ => ?_) i <;> norm_num)
    (fun i => by refine Fin.cases ?_ (fun _ => ?_) i <;> norm_num)
  convert h using 1
  rw [Fin.sum_univ_succ]
  simp

example := napaka_dveh_kolicin 1 2 4 1 1 0.5 0.25 4 3 _ 1 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (dve_napaki (-1))

example := napaka_dveh_kolicin 1 2 4 1 1 0.5 0.25 4 4 _ 1 (-2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (dve_napaki (-2))

/-- Količina P = a^p·b^q/c^s; napake se seštejejo ne glede na to, ali je količina v števcu ali imenovalcu.
obrazec: »\dfrac{\Delta P}{P} = p\,\dfrac{\Delta a}{a} + q\,\dfrac{\Delta b}{b} + s\,\dfrac{\Delta c}{c}«
pogoj: »majhne napake (linearni približek)« -/
theorem napaka_treh_kolicin (a b c Da Db Dc P DP : ℝ) (p q s : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hDa : 0 ≤ Da)
    (hDb : 0 ≤ Db) (hDc : 0 ≤ Dc) (h : NajvecjaNapaka 1 (Fin.cons a (Fin.cons b fun _ : Fin 1 => c))
      (Fin.cons (Da / a) (Fin.cons (Db / b) fun _ => Dc / c)) (Fin.cons (p : ℤ) (Fin.cons (q : ℤ) fun _ => -(s : ℤ)))
      (DP / P)) : DP / P = p * (Da / a) + q * (Db / b) + s * (Dc / c) := by
  have e := h.unique (najvecja_napaka 1 (Fin.cons a (Fin.cons b fun _ : Fin 1 => c))
    (Fin.cons (Da / a) (Fin.cons (Db / b) fun _ => Dc / c)) (Fin.cons (p : ℤ) (Fin.cons (q : ℤ) fun _ => -(s : ℤ)))
    one_ne_zero (fun i => by refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun _ => ?_) j) i <;> simpa)
    (fun i => by refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun _ => ?_) j) i <;> simp <;> positivity))
  rw [e, Fin.sum_univ_succ, Fin.sum_univ_succ]
  simp
  ring

private theorem tri_napake : NajvecjaNapaka 1 (Fin.cons 1 (Fin.cons 2 fun _ : Fin 1 => 4))
    (Fin.cons (1 / 1) (Fin.cons (1 / 2) fun _ => 2 / 4)) (Fin.cons ((2 : ℕ) : ℤ) (Fin.cons ((1 : ℕ) : ℤ) fun _ => -((2 : ℕ) : ℤ)))
    (7 / 2) := by
  have h := najvecja_napaka 1 (Fin.cons 1 (Fin.cons 2 fun _ : Fin 1 => 4))
    (Fin.cons (1 / 1) (Fin.cons (1 / 2) fun _ => 2 / 4)) (Fin.cons ((2 : ℕ) : ℤ) (Fin.cons ((1 : ℕ) : ℤ) fun _ => -((2 : ℕ) : ℤ)))
    one_ne_zero (fun i => by refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun _ => ?_) j) i <;> norm_num)
    (fun i => by refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun _ => ?_) j) i <;> norm_num)
  convert h using 1
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ]
  norm_num

example := napaka_treh_kolicin 1 2 4 1 1 2 2 7 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) tri_napake

/-- Čas N enakih nihajev je t = N·T. Prava vrednost t je največ Δt stran od izmerjene; napaka nihajnega časa ΔT je največje
odstopanje t'/N od T, relativna napaka je δ = ΔT/T in ne sme preseči δ_max.
obrazec: »T = \dfrac{t}{N}«
obrazec: »\Delta T = \dfrac{\Delta t}{N}«
obrazec: »T = \dfrac{t}{N},\ \Delta T = \dfrac{\Delta t}{N}«
obrazec: »\delta_T = \dfrac{\Delta t / N}{T} = \dfrac{\Delta t}{N\,T}«
obrazec: »N \ge \dfrac{\Delta t}{\delta_{max}\, T}« -/
theorem cas_vec_nihajev (N : ℕ) (T t Dt DT δ δm : ℝ) (hN : 0 < N) (hT : 0 < T) (hDt : 0 ≤ Dt) (hδm : 0 < δm)
    (h : t = ∑ _i : Fin N, T) (hD : IsGreatest {r : ℝ | ∃ x, |x - t| ≤ Dt ∧ r = |x / N - T|} DT) (hδ : δ = DT / T)
    (hm : δ ≤ δm) :
    T = t / N ∧ DT = Dt / N ∧ δ = Dt / N / T ∧ Dt / N / T = Dt / (N * T) ∧ Dt / (δm * T) ≤ N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h
  have a : T = t / N := by rw [h]; field_simp
  have k : ∀ x : ℝ, |x / N - T| = |x - t| / N := fun x => by rw [a, ← sub_div, abs_div, abs_of_pos hN']
  have b : DT = Dt / N := by
    refine hD.unique ⟨⟨t + Dt, by simp [abs_of_nonneg hDt], by rw [k]; simp [abs_of_nonneg hDt]⟩, ?_⟩
    rintro r ⟨x, hx, rfl⟩
    rw [k]
    exact div_le_div_of_nonneg_right hx hN'.le
  refine ⟨a, b, by rw [hδ, b], by rw [div_div], ?_⟩
  rw [hδ, b, div_div, div_le_iff₀ (by positivity)] at hm
  rw [div_le_iff₀ (by positivity)]
  linarith

example := cas_vec_nihajev 10 2 20 1 0.1 0.05 0.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Finset.sum_const]) ⟨⟨21, by norm_num, by norm_num⟩, by
    rintro r ⟨x, hx, rfl⟩; rw [abs_le] at *; push_cast; constructor <;> linarith [hx.1, hx.2]⟩ (by norm_num) (by norm_num)

/-- Povprečje n meritev je njihova vsota, deljena z n.
obrazec: »m_1 + \dots + m_n = n \cdot \bar{m}«
obrazec: »l_1 + \dots + l_n = n \cdot \bar{l}«
obrazec: »d_1 + \dots + d_n = n \cdot \bar{d}«
obrazec: »t_1 + \dots + t_n = n \cdot \bar{t}«
obrazec: »h_1 + \dots + h_n = n \cdot \bar{h}« -/
theorem vsota_meritev (n : ℕ) (x : Fin n → ℝ) (p : ℝ) (hn : 0 < n) (h : p = (∑ i, x i) / n) : ∑ i, x i = n * p := by
  have : (0 : ℝ) < n := by exact_mod_cast hn
  rw [h]
  field_simp

example := vsota_meritev 2 (fun i => 150 + 2 * (i : ℝ)) 151 (by norm_num) (by norm_num [Fin.sum_univ_two])

/-- Ploščina pravokotnika s stranicama l in b, kvadrata s stranico a in prostornina krogle s premerom d (Lebesgueova mera).
obrazec: »A = l\,b«
obrazec: »S = a^2«
obrazec: »V = \dfrac{\pi d^3}{6}« -/
theorem ploscina_in_prostornina (l b a d A S V : ℝ) (hl : 0 ≤ l) (ha : 0 ≤ a) (hd : 0 ≤ d)
    (hA : A = (MeasureTheory.volume (Set.Icc 0 l ×ˢ Set.Icc 0 b)).toReal)
    (hS : S = (MeasureTheory.volume (Set.Icc 0 a ×ˢ Set.Icc 0 a)).toReal)
    (hV : V = (MeasureTheory.volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 3)) (d / 2))).toReal) (hb : 0 ≤ b) :
    A = l * b ∧ S = a ^ 2 ∧ V = Real.pi * d ^ 3 / 6 := by
  have hπ := Real.pi_pos
  have r : ∀ x y : ℝ, 0 ≤ x → 0 ≤ y → (MeasureTheory.volume (Set.Icc 0 x ×ˢ Set.Icc 0 y)).toReal = x * y := by
    intro x y hx hy
    rw [MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, Real.volume_Icc, Real.volume_Icc,
      ENNReal.toReal_mul, ENNReal.toReal_ofReal (by simpa), ENNReal.toReal_ofReal (by simpa), sub_zero, sub_zero]
  refine ⟨by rw [hA, r l b hl hb], by rw [hS, r a a ha ha, sq], ?_⟩
  rw [hV, EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow,
    ENNReal.toReal_ofReal (by positivity), ENNReal.toReal_ofReal (by positivity)]
  ring

example := ploscina_in_prostornina 3 2 4 2 _ _ _ (by norm_num) (by norm_num) (by norm_num) rfl rfl rfl (by norm_num)

/-! ## Grafi meritev -/

/-- Nihajni čas nihala dolžine l je T = C·√(l/g), C je pri isti amplitudi ves čas isti (`FizVrtenje.nitno_nihalo`:
2π za majhne odmike). T² je sorazmeren z l; naklon k izračunamo iz dveh točk A in B na premici.
obrazec: »T^2 = k\, l«
obrazec: »k = \dfrac{T_B^2 - T_A^2}{l_B - l_A}«
obrazec: »k = \dfrac{\Delta(T^2)}{\Delta l}«
pogoj: »majhni ali enaki odmiki« -/
theorem graf_nihala (C g l T k lA lB TA TB : ℝ) (hg : 0 < g) (hl : 0 ≤ l) (hA : 0 ≤ lA) (hB : 0 ≤ lB)
    (hAB : lA ≠ lB) (hk : k = C ^ 2 / g) (h : T = C * √(l / g)) (h₁ : TA = C * √(lA / g))
    (h₂ : TB = C * √(lB / g)) : T ^ 2 = k * l ∧ k = (TB ^ 2 - TA ^ 2) / (lB - lA) := by
  have e : ∀ x, 0 ≤ x → (C * √(x / g)) ^ 2 = k * x := fun x hx => by
    rw [mul_pow, Real.sq_sqrt (by positivity), hk]; ring
  have : lB - lA ≠ 0 := sub_ne_zero.mpr hAB.symm
  refine ⟨by rw [h, e l hl], ?_⟩
  rw [h₁, h₂, e _ hA, e _ hB]
  field_simp

example := graf_nihala 2 1 4 4 4 1 9 2 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by rw [← koren (show (0 : ℝ) ≤ 2 by norm_num) (by norm_num)]; norm_num)
  (by norm_num) (by rw [← koren (show (0 : ℝ) ≤ 3 by norm_num) (by norm_num)]; norm_num)

/-- Naklon premice T²(l) je k = (2π)²/g (`graf_nihala` s C = 2π).
obrazec: »g = \dfrac{4\pi^2}{k}«
pogoj: »majhni odmiki (sin φ ≈ φ)« -/
theorem tezni_pospesek_iz_grafa (g k : ℝ) (hg : 0 < g) (h : k = (2 * Real.pi) ^ 2 / g) :
    g = 4 * Real.pi ^ 2 / k := by
  have hπ := Real.pi_pos
  rw [h]
  field_simp
  ring

example := tezni_pospesek_iz_grafa 2 (2 * Real.pi ^ 2) (by norm_num) (by ring)

/-- Prava dolžina nihala je l + r (r je polmer kroglice, l izmerjena dolžina); T² = k·(prava dolžina)
(`graf_nihala`). Premica T²(l) seka navpično os pri n (tam je l = 0), njen naklon dobimo iz točk A in B.
obrazec: »T^2 = k\,(l + r) = k\,l + k\,r«
obrazec: »k = \dfrac{\Delta(T^2)}{\Delta l}«
obrazec: »r = \dfrac{n}{k}\ (n:\ \text{presečišče})« -/
theorem napacno_izmerjena_dolzina (k l r L T n lA lB TA TB : ℝ) (hk : 0 < k) (hL : L = l + r)
    (h : T ^ 2 = k * L) (hn : n = k * (0 + r)) (hAB : lA ≠ lB) (hA : TA ^ 2 = k * (lA + r))
    (hB : TB ^ 2 = k * (lB + r)) :
    T ^ 2 = k * (l + r) ∧ k * (l + r) = k * l + k * r ∧ r = n / k ∧ k = (TB ^ 2 - TA ^ 2) / (lB - lA) := by
  have : lB - lA ≠ 0 := sub_ne_zero.mpr hAB.symm
  refine ⟨by rw [h, hL], by ring, ?_, ?_⟩
  · rw [hn]; field_simp; ring
  · rw [hA, hB]; field_simp; ring

example := napacno_izmerjena_dolzina 4 2 0.25 2.25 3 1 0 2 1 3 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Nihajni čas uteži na vzmeti je t = 2π√(m/k) (`FizVrtenje.nihajni_cas_vzmeti`); naklon premice T²(m) iz dveh
točk.
obrazec: »\text{naklon} = \dfrac{\Delta(T^2)}{\Delta m} = \dfrac{4\pi^2}{k}«
pogoj: »brez dušenja (pri šibkem dušenju približno)« -/
theorem naklon_vzmeti (k m₁ m₂ T₁ T₂ s : ℝ) (hk : 0 < k) (h₁ : 0 ≤ m₁) (h₂ : 0 ≤ m₂) (hm : m₁ ≠ m₂)
    (g₁ : T₁ = 2 * Real.pi * √(m₁ / k)) (g₂ : T₂ = 2 * Real.pi * √(m₂ / k))
    (hs : s * (m₂ - m₁) = T₂ ^ 2 - T₁ ^ 2) :
    s = (T₂ ^ 2 - T₁ ^ 2) / (m₂ - m₁) ∧ (T₂ ^ 2 - T₁ ^ 2) / (m₂ - m₁) = 4 * Real.pi ^ 2 / k := by
  have : m₂ - m₁ ≠ 0 := sub_ne_zero.mpr hm.symm
  refine ⟨by rw [← hs]; field_simp, ?_⟩
  rw [g₁, g₂, mul_pow _ √(m₂ / k), mul_pow _ √(m₁ / k), Real.sq_sqrt (by positivity), Real.sq_sqrt (by positivity)]
  field_simp
  ring

example := naklon_vzmeti 1 0 1 0 (2 * Real.pi) (4 * Real.pi ^ 2) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by simp) (by simp) (by ring)

/-- Prosto padanje iz mirovanja: hitrost ima odvod g, pot ima odvod v. Pot je s = (g/2)·t²; naklon premice s(t²) skozi točki
ob časih t₁ in t₂.
obrazec: »s = \dfrac{g}{2}\, t^2«
obrazec: »\text{naklon} = \dfrac{\Delta s}{\Delta(t^2)} = \dfrac{g}{2}«
pogoj: »brez zračnega upora« -/
theorem graf_padanja (s v : ℝ → ℝ) (g t₁ t₂ k : ℝ) (hv : ∀ t, HasDerivAt v g t) (h₀ : v 0 = 0)
    (hs : ∀ t, HasDerivAt s (v t) t) (hs₀ : s 0 = 0) (ht : t₁ ^ 2 ≠ t₂ ^ 2)
    (hk : k * (t₂ ^ 2 - t₁ ^ 2) = s t₂ - s t₁) :
    (∀ t, s t = g / 2 * t ^ 2) ∧ k = (s t₂ - s t₁) / (t₂ ^ 2 - t₁ ^ 2) ∧ (s t₂ - s t₁) / (t₂ ^ 2 - t₁ ^ 2) = g / 2 := by
  have e : ∀ t, s t = g / 2 * t ^ 2 := fun t => by
    have := FizGibanje.lega_pri_stalnem_pospesku s v g 0 hv h₀ hs t
    rw [hs₀] at this
    linarith
  have d : t₂ ^ 2 - t₁ ^ 2 ≠ 0 := sub_ne_zero.mpr ht.symm
  refine ⟨e, by rw [← hk]; field_simp, ?_⟩
  rw [e, e]
  field_simp

example := graf_padanja (fun t => t ^ 2) (fun t => 2 * t) 2 1 3 1 (fun t => by simpa using (hasDerivAt_id t).const_mul 2)
  (by norm_num) (fun t => by simpa using hasDerivAt_pow 2 t) (by norm_num) (by norm_num) (by norm_num)

/-- Točke (x, kx) so natanko večkratniki vektorja (1, k), torej premica skozi izhodišče.
obrazec: »y = k\, x \Rightarrow \text{premica skozi izhodišče}« -/
theorem premica_skozi_izhodisce (k : ℝ) :
    {p : ℝ × ℝ | p.2 = k * p.1} = (Submodule.span ℝ {((1 : ℝ), k)} : Set (ℝ × ℝ)) := by
  ext ⟨x, y⟩
  simp only [Set.mem_ofPred_eq, SetLike.mem_coe, Submodule.mem_span_singleton, Prod.smul_mk, smul_eq_mul, mul_one,
    Prod.mk.injEq]
  exact ⟨fun h => ⟨x, rfl, by rw [h]; ring⟩, fun ⟨a, h₁, h₂⟩ => by rw [← h₁, ← h₂]; ring⟩

end Evklid.Generatorji.FizJedro
