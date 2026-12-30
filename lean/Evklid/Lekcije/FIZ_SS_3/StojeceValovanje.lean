/-
vir: content/lessons/FIZ-SS-3/stojece-valovanje.md
sha256: 3aecbd7e3313f57746aae5d2431f8dbe5bbde697e79561ebeeb91b0baf57ac71
Model: količine so realna števila v osnovnih enotah SI (m, s, Hz, N, kg, kg/m); cm in g sta faktorja `cm`, `gram`,
stopinje `st x` = x·π/180. Potujoča vala z valovno dolžino λ in frekvenco ν sta A sin 2π(x/λ ∓ νt), njuna vsota je
stoječe valovanje `stoj A lam nu x t` = 2A sin(2πx/λ) cos(2πνt) (izrek `stojece_je_vsota`). Vozel je lega x, ki ves čas
miruje; vpeto krajišče mora biti vozel, prosto krajišče hrbet. Hitrost na struni sledi iz 2. Newtonovega zakona za
košček strune (μ ∂²y/∂t² = F ∂²y/∂x²). Lomni zakon sledi iz tega, da se valovni čeli v istem času t vzdolž meje
premakneta za isto razdaljo d (d sin α = c₁t, d sin β = c₂t). Račka: y = 0,3 sin(π(x − 2,5t)/2) (z grafa).
Pri zaokroženih vrednostih so dokazane meje, ki ustrezajo zapisanim mestom.
Ni v Leanu: odboj posameznega hriba (vpeto: dolina, prosto: hrib) in jezerski breg kot poskus; da energija ostane ujeta
med vozli; resonanca in dušenje, izničenje odbojev pri drugih frekvencah; lom zvoka v hladnem zraku; običajne hitrosti
na strunah in hitrost hoje (podatki); analogija z gugalnicami kot opis; zgodba o ograji, risbe in simulacija.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.StojeceValovanje

open Real

/-! ## Osnove -/

/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 0.01
/-- Gram v kilogramih. -/
noncomputable def gram : ℝ := 0.001
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Stoječe valovanje z valovno dolžino lam in frekvenco nu; v x = 0 je vozel. -/
noncomputable def stoj (A lam nu x t : ℝ) : ℝ := 2 * A * sin (2 * π * x / lam) * cos (2 * π * nu * t)
/-- Lega x je vozel: tam odmik ves čas ostane nič. -/
def Vozel (A lam nu x : ℝ) : Prop := ∀ t, stoj A lam nu x t = 0
/-- Lastna frekvenca strune: ν_n = n c/(2L). -/
noncomputable def lastna (n : ℕ) (c L : ℝ) : ℝ := n * c / (2 * L)
/-- Hitrost valovanja na struni s silo F, dolžino kosa l in maso kosa m. -/
noncomputable def hitrost (F l m : ℝ) : ℝ := √(F * l / m)

/-- pomozno -/
theorem vozel_sin (A lam nu x : ℝ) (hA : A ≠ 0) : Vozel A lam nu x ↔ sin (2 * π * x / lam) = 0 := by
  constructor
  · intro h
    have := h 0
    simpa [stoj, hA] using this
  · intro h t; simp [stoj, h]

/-- pomozno -/
theorem vozel_n (A lam nu x : ℝ) (hA : A ≠ 0) (hl : lam ≠ 0) : Vozel A lam nu x ↔ ∃ n : ℤ, x = n * (lam / 2) := by
  have hp := pi_ne_zero
  rw [vozel_sin A lam nu x hA, sin_eq_zero_iff]
  refine exists_congr fun n => ?_
  rw [eq_div_iff hl]
  constructor
  · intro h
    exact mul_left_cancel₀ (mul_ne_zero two_ne_zero hp) (by linarith)
  · intro h; rw [h]; ring

/-! ## Razlaga: potujoči val -/

/-- Uvod v razlago: oblika vala A sin 2π(x/λ − νt) se v času s premakne za λν·s, hitrost je torej c = λν (λ ≠ 0).
trditev: FIZ-SS-3/stojece-valovanje#hitrost-vala
besedilo: »Valovanje že poznaš: $c = \lambda\nu$« -/
theorem hitrost_vala (A lam nu x t s : ℝ) (hl : lam ≠ 0) :
    A * sin (2 * π * ((x + lam * nu * s) / lam - nu * (t + s))) = A * sin (2 * π * (x / lam - nu * t)) := by
  rw [show (x + lam * nu * s) / lam - nu * (t + s) = x / lam - nu * t by field_simp; ring]

example := hitrost_vala 1 2 3 4 5 6 (by norm_num)

/-- Razlaga 2: val poljubne oblike f s hitrostjo c: slika čas Δt kasneje je ista oblika, premaknjena za Δx = c Δt.
trditev: FIZ-SS-3/stojece-valovanje#premik-slike
besedilo: »celotno obliko premakneš v smeri širjenja za $\Delta x = c\,\Delta t$« -/
theorem premik_slike (f : ℝ → ℝ) (c t dt dx : ℝ) (h : dx = c * dt) (x : ℝ) :
    f (x - c * (t + dt)) = f (x - dx - c * t) := by rw [h]; congr 1; ring

example := premik_slike sin 2 1 3 6 (by norm_num) 5

/-- Razlaga 2: v valu f(x − ct), c > 0, je hitrost delca −c·f′. Pred vrhom (v smeri širjenja) oblika pada, f′ < 0: delec
se dviga; za vrhom f′ > 0: spušča se; na vrhu ali v dolini f′ = 0: miruje.
trditev: FIZ-SS-3/stojece-valovanje#delec-pred-vrhom
besedilo: »**delec pred vrhom** (na strani, kamor val potuje) se dviga, delec za vrhom se spušča, delec na vrhu ali v dolini za hip miruje.« -/
theorem delec_pred_vrhom (f : ℝ → ℝ) (c x t d : ℝ) (hc : 0 < c) (hf : HasDerivAt f d (x - c * t)) :
    HasDerivAt (fun t => f (x - c * t)) (-(c * d)) t ∧ (d < 0 → 0 < -(c * d)) ∧ (0 < d → -(c * d) < 0) ∧
      (d = 0 → -(c * d) = 0) := by
  refine ⟨?_, fun h => by nlinarith, fun h => by nlinarith, fun h => by rw [h]; ring⟩
  have h1 : HasDerivAt (fun t => x - c * t) (-c) t :=
    (((hasDerivAt_id' t).const_mul c).const_sub x).congr_deriv (by ring)
  exact (hf.comp t h1).congr_deriv (by ring)

example := (delec_pred_vrhom cos 1 1 0 (-sin (1 - 1 * 0)) one_pos (hasDerivAt_cos _)).2.1
  (by simpa using sin_pos_of_pos_of_lt_pi one_pos (by linarith [pi_gt_three]))

/-! ## Razlaga 3: stoječe valovanje -/

/-- Vsota dveh enakih nasproti potujočih valov je stoječe valovanje.
pomozno -/
theorem stojece_je_vsota (A lam nu x t : ℝ) :
    A * sin (2 * π * (x / lam - nu * t)) + A * sin (2 * π * (x / lam + nu * t)) = stoj A lam nu x t := by
  rw [stoj, show 2 * π * (x / lam - nu * t) = 2 * π * x / lam - 2 * π * nu * t by ring,
    show 2 * π * (x / lam + nu * t) = 2 * π * x / lam + 2 * π * nu * t by ring, sin_sub, sin_add]
  ring

/-- Povzetek: vsota dveh nasproti potujočih enakih valov ima vozle natanko na večkratnikih λ/2, sosednja sta torej λ/2
narazen; na sredi med njima je amplituda največja, 2|A|.
trditev: FIZ-SS-3/stojece-valovanje#vozli-in-hrbti
besedilo: »**Stoječe valovanje** nastane iz dveh enakih valov, ki potujeta nasproti. **Vozli** ne nihajo, **hrbti** nihajo najmočneje; sosednja vozla sta narazen $\frac{\lambda}{2}$.« -/
theorem vozli_in_hrbti (A lam nu : ℝ) (hA : A ≠ 0) (hl : lam ≠ 0) :
    (∀ x t, A * sin (2 * π * (x / lam - nu * t)) + A * sin (2 * π * (x / lam + nu * t)) = stoj A lam nu x t) ∧
      (∀ x, Vozel A lam nu x ↔ ∃ n : ℤ, x = n * (lam / 2)) ∧ (∀ x t, |stoj A lam nu x t| ≤ 2 * |A|) ∧
      ∀ n : ℤ, |stoj A lam nu ((n + 1 / 2) * (lam / 2)) 0| = 2 * |A| := by
  refine ⟨stojece_je_vsota A lam nu, fun x => vozel_n A lam nu x hA hl, fun x t => ?_, fun n => ?_⟩
  · rw [stoj, abs_mul, abs_mul, abs_mul, abs_two]
    have h1 := abs_sin_le_one (2 * π * x / lam)
    have h2 := abs_cos_le_one (2 * π * nu * t)
    have h3 : |sin (2 * π * x / lam)| * |cos (2 * π * nu * t)| ≤ 1 := by nlinarith [abs_nonneg (sin (2 * π * x / lam)), abs_nonneg (cos (2 * π * nu * t))]
    nlinarith [abs_nonneg A]
  · rw [stoj, show 2 * π * ((n + 1 / 2) * (lam / 2)) / lam = π / 2 + n * π by field_simp; ring, sin_add_int_mul_pi,
      sin_pi_div_two, mul_zero, cos_zero, abs_mul, abs_mul, abs_mul, abs_two]
    rw [abs_one, mul_one, abs_mul, abs_zpow, abs_neg, abs_one, one_zpow, mul_one, mul_one]

example := vozli_in_hrbti 1 2 3 (by norm_num) (by norm_num)

/-- Razlaga 3: iz največjega odklona (t = 0) je struna po t₀/4 ravna, po t₀/2 v obrnjeni obliki (ν = 1/t₀).
trditev: FIZ-SS-3/stojece-valovanje#cetrtina-in-polovica
besedilo: »V času $\frac{t_0}{4}$ gre struna iz največjega odklona v ravno lego, v času $\frac{t_0}{2}$ pa v obrnjeno obliko. Vozli so ves čas na istem mestu.« -/
theorem cetrtina_in_polovica (A lam t₀ : ℝ) (h : t₀ ≠ 0) :
    (∀ x, stoj A lam (1 / t₀) x (t₀ / 4) = 0) ∧ (∀ x, stoj A lam (1 / t₀) x (t₀ / 2) = -stoj A lam (1 / t₀) x 0) ∧
      ∀ x t, |stoj A lam (1 / t₀) x t| ≤ |stoj A lam (1 / t₀) x 0| := by
  refine ⟨fun x => ?_, fun x => ?_, fun x t => ?_⟩
  · rw [stoj, show 2 * π * (1 / t₀) * (t₀ / 4) = π / 2 by field_simp; ring, cos_pi_div_two, mul_zero]
  · rw [stoj, stoj, show 2 * π * (1 / t₀) * (t₀ / 2) = π by field_simp, cos_pi, mul_zero, cos_zero]; ring
  · rw [stoj, stoj, mul_zero, cos_zero, mul_one, abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (abs_cos_le_one _)

example := cetrtina_in_polovica 1 2 1.6 (by norm_num)

/-! ## Razlaga 4: lastna nihanja -/

/-- Celo število polovic valovne dolžine na [0, L].
pomozno -/
theorem vpeta (A lam nu L : ℝ) (hA : A ≠ 0) (hl : 0 < lam) (hL : 0 < L) :
    Vozel A lam nu 0 ∧ (Vozel A lam nu L ↔ ∃ n : ℕ, 1 ≤ n ∧ L = n * (lam / 2)) := by
  refine ⟨(vozel_n A lam nu 0 hA hl.ne').2 ⟨0, by simp⟩, ?_⟩
  rw [vozel_n A lam nu L hA hl.ne']
  constructor
  · rintro ⟨n, hn⟩
    have h0 : (0 : ℝ) < n := pos_of_mul_pos_left (hn ▸ hL) (by positivity)
    have h1 : 0 < n := Int.cast_pos.1 h0
    refine ⟨n.toNat, by omega, ?_⟩
    rw [hn]; congr 1
    exact_mod_cast (Int.toNat_of_nonneg h1.le).symm
  · rintro ⟨n, -, hn⟩; exact ⟨n, by exact_mod_cast hn⟩

/-- Razlaga 4: struna je vpeta na obeh koncih (vozla pri 0 in L) natanko tedaj, ko je L celo število polovic valovne
dolžine, L = n·λ/2, n ≥ 1.
trditev: FIZ-SS-3/stojece-valovanje#pogoj-strune
besedilo: »$$L = n\,\frac{\lambda}{2}$$« -/
theorem pogoj_strune (A lam nu L : ℝ) (hA : A ≠ 0) (hl : 0 < lam) (hL : 0 < L) :
    (Vozel A lam nu 0 ∧ Vozel A lam nu L) ↔ ∃ n : ℕ, 1 ≤ n ∧ L = n * (lam / 2) := by
  obtain ⟨h1, h2⟩ := vpeta A lam nu L hA hl hL
  rw [h2]; exact ⟨fun h => h.2, fun h => ⟨h1, h⟩⟩

example := pogoj_strune 1 2 3 4 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4: iz ν = c/λ in L = n·λ/2 dobimo lastno frekvenco.
trditev: FIZ-SS-3/stojece-valovanje#iz-valovne-dolzine
besedilo: »Iz $\nu = \frac{c}{\lambda}$ dobimo frekvence, s katerimi struna lahko stoječe niha, **lastne frekvence**:« -/
theorem iz_valovne_dolzine (n : ℕ) (c lam nu L : ℝ) (hl : lam ≠ 0) (hL : L ≠ 0) (h1 : nu = c / lam)
    (h2 : L = n * (lam / 2)) : nu = lastna n c L := by
  rw [h1, lastna, div_eq_div_iff hl (mul_ne_zero two_ne_zero hL), h2]; ring

example := iz_valovne_dolzine 2 6 2 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4: vpeta struna lahko pri hitrosti c stoječe niha natanko s frekvencami n c/(2L), n = 1, 2, 3, …
trditev: FIZ-SS-3/stojece-valovanje#lastne-frekvence
besedilo: »$$\nu_n = \frac{n\,c}{2L}$$« -/
theorem lastne_frekvence (A c nu L : ℝ) (hA : A ≠ 0) (hc : 0 < c) (hn : 0 < nu) (hL : 0 < L) :
    (Vozel A (c / nu) nu 0 ∧ Vozel A (c / nu) nu L) ↔ ∃ n : ℕ, 1 ≤ n ∧ nu = n * c / (2 * L) := by
  rw [pogoj_strune A _ nu L hA (by positivity) hL]
  refine exists_congr fun n => and_congr_right fun _ => ?_
  rw [eq_div_iff (by positivity)]
  constructor
  · intro h; rw [h]; field_simp
  · intro h; field_simp; linarith

example := lastne_frekvence 1 6 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem lastna_osnovna (n : ℕ) (c L : ℝ) : lastna n c L = n * lastna 1 c L := by
  simp only [lastna, Nat.cast_one]; ring

/-- Vozli n-tega lastnega nihanja (λ = 2L/n) na struni [0, L] so k·L/n, k = 0, …, n; skupaj jih je n + 1.
pomozno -/
theorem stevilo_vozlov (n : ℕ) (A nu L : ℝ) (hn : 1 ≤ n) (hA : A ≠ 0) (hL : 0 < L) :
    {x | 0 ≤ x ∧ x ≤ L ∧ Vozel A (2 * L / n) nu x}.ncard = n + 1 := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have e : {x | 0 ≤ x ∧ x ≤ L ∧ Vozel A (2 * L / n) nu x} =
      ((Finset.range (n + 1)).image fun k : ℕ => (k : ℝ) * (L / n) : Finset ℝ) := by
    ext x
    simp only [Set.mem_ofPred_eq, Finset.coe_image, Set.mem_image, Finset.mem_coe, Finset.mem_range]
    rw [vozel_n A _ nu x hA (by positivity)]
    constructor
    · rintro ⟨h0, h1, k, rfl⟩
      have q : (0 : ℝ) < L / n := by positivity
      rw [show 2 * L / n / 2 = L / n by ring] at *
      have k0 : (0 : ℝ) ≤ k := nonneg_of_mul_nonneg_left h0 q
      have k1 : (k : ℝ) ≤ n := by
        have : (k : ℝ) * (L / n) ≤ n * (L / n) := by rwa [mul_div_cancel₀ _ hn'.ne']
        exact le_of_mul_le_mul_right this q
      have k0' : 0 ≤ k := by exact_mod_cast k0
      have k1' : k ≤ n := by exact_mod_cast k1
      refine ⟨k.toNat, by omega, ?_⟩
      congr 1; exact_mod_cast Int.toNat_of_nonneg k0'
    · rintro ⟨k, hk, rfl⟩
      have hk' : (k : ℝ) ≤ n := by exact_mod_cast Nat.lt_succ_iff.1 hk
      refine ⟨by positivity, ?_, k, by push_cast; ring⟩
      calc (k : ℝ) * (L / n) ≤ n * (L / n) := by gcongr
        _ = L := by field_simp
  rw [e, Set.ncard_coe_finset, Finset.card_image_of_injective, Finset.card_range]
  intro a b h
  have q : L / n ≠ 0 := by positivity
  exact_mod_cast mul_right_cancel₀ q h

/-- Razlaga 4 (tabela): pri n = 3 je λ₃ = 2L/3, ν₃ = 3ν₁, vozli so štirje.
trditev: FIZ-SS-3/stojece-valovanje#tabela-tretje
besedilo: »| 3 | $\frac{2L}{3}$ | $3\nu_1$ | 4 |« -/
theorem tabela_tretje (A c nu L : ℝ) (hA : A ≠ 0) (hL : 0 < L) :
    (∀ lam, L = (3 : ℕ) * (lam / 2) ↔ lam = 2 * L / 3) ∧ lastna 3 c L = 3 * lastna 1 c L ∧
      {x | 0 ≤ x ∧ x ≤ L ∧ Vozel A (2 * L / 3) nu x}.ncard = 4 := by
  refine ⟨fun lam => ?_, by exact_mod_cast lastna_osnovna 3 c L, ?_⟩
  · push_cast; constructor <;> intro h <;> linarith
  · exact_mod_cast stevilo_vozlov 3 A nu L (by norm_num) hA hL

example := tabela_tretje 1 6 3 2 (by norm_num) (by norm_num)

/-- Razlaga 4: z vsakim višjim n je en vozel več (krajišči sta šteti), frekvenca pa naraste za ν₁.
trditev: FIZ-SS-3/stojece-valovanje#en-vozel-vec
besedilo: »vsakič pride en vozel več, frekvenca pa naraste za $\nu_1$.« -/
theorem en_vozel_vec (n : ℕ) (A c nu L : ℝ) (hn : 1 ≤ n) (hA : A ≠ 0) (hL : 0 < L) :
    {x | 0 ≤ x ∧ x ≤ L ∧ Vozel A (2 * L / (n + 1 : ℕ)) nu x}.ncard =
      {x | 0 ≤ x ∧ x ≤ L ∧ Vozel A (2 * L / n) nu x}.ncard + 1 ∧
      lastna (n + 1) c L = lastna n c L + lastna 1 c L := by
  refine ⟨by rw [stevilo_vozlov n A nu L hn hA hL, stevilo_vozlov (n + 1) A nu L (by omega) hA hL], ?_⟩
  simp only [lastna]; push_cast; ring

example := en_vozel_vec 2 1 6 3 2 (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 5: hitrost na struni -/

/-- pomozno -/
theorem odvod_cos (w t : ℝ) : HasDerivAt (fun t => cos (w * t)) (-w * sin (w * t)) t :=
  (((hasDerivAt_id' t).const_mul w).cos).congr_deriv (by ring)
/-- pomozno -/
theorem odvod_sin (w t : ℝ) : HasDerivAt (fun t => sin (w * t)) (w * cos (w * t)) t :=
  (((hasDerivAt_id' t).const_mul w).sin).congr_deriv (by ring)

/-- Drugi odvod po času in po legi.
pomozno -/
theorem drugi_odvoda (A lam nu x t : ℝ) :
    deriv (deriv fun t => stoj A lam nu x t) t = -(2 * π * nu) ^ 2 * stoj A lam nu x t ∧
      deriv (deriv fun x => stoj A lam nu x t) x = -(2 * π / lam) ^ 2 * stoj A lam nu x t := by
  constructor
  · have h1 : (deriv fun t => stoj A lam nu x t) =
        fun t => 2 * A * sin (2 * π * x / lam) * (-(2 * π * nu) * sin (2 * π * nu * t)) :=
      funext fun t => ((odvod_cos (2 * π * nu) t).const_mul _).deriv
    rw [h1, (((odvod_sin (2 * π * nu) t).const_mul _).const_mul _).deriv, stoj]; ring
  · have e : (fun x => stoj A lam nu x t) =
        fun x => 2 * A * cos (2 * π * nu * t) * sin (2 * π / lam * x) := by
      funext x; rw [stoj, show 2 * π * x / lam = 2 * π / lam * x by ring]; ring
    have h1 : (deriv fun x => stoj A lam nu x t) =
        fun x => 2 * A * cos (2 * π * nu * t) * (2 * π / lam * cos (2 * π / lam * x)) := by
      rw [e]; exact funext fun x => ((odvod_sin (2 * π / lam) x).const_mul _).deriv
    rw [h1, (((odvod_cos (2 * π / lam) x).const_mul _).const_mul _).deriv, congrFun e x]; ring

/-- Razlaga 5: stoječe valovanje zadošča 2. Newtonovemu zakonu za košček strune, μ ∂²y/∂t² = F ∂²y/∂x², natanko
tedaj, ko je hitrost c = λν enaka √(F/μ).
trditev: FIZ-SS-3/stojece-valovanje#hitrost-na-struni
besedilo: »$$c = \sqrt{\frac{F}{\mu}}$$« -/
theorem hitrost_na_struni (A lam nu F mu : ℝ) (hA : A ≠ 0) (hl : 0 < lam) (hn : 0 < nu) (hF : 0 < F) (hm : 0 < mu) :
    (∀ x t, mu * deriv (deriv fun t => stoj A lam nu x t) t = F * deriv (deriv fun x => stoj A lam nu x t) x) ↔
      lam * nu = √(F / mu) := by
  have hp := pi_pos
  rw [eq_comm (b := √(F / mu)), Real.sqrt_eq_iff_eq_sq (by positivity) (by positivity)]
  constructor
  · intro h
    have := h (lam / 4) 0
    rw [(drugi_odvoda _ _ _ _ _).1, (drugi_odvoda _ _ _ _ _).2] at this
    have s0 : stoj A lam nu (lam / 4) 0 ≠ 0 := by
      rw [stoj, show 2 * π * (lam / 4) / lam = π / 2 by field_simp; ring, sin_pi_div_two, mul_zero, cos_zero]
      simpa using hA
    have h2 : mu * (2 * π * nu) ^ 2 = F * (2 * π / lam) ^ 2 := mul_right_cancel₀ s0 (by linarith)
    field_simp at h2 ⊢
    linarith
  · intro h x t
    rw [(drugi_odvoda _ _ _ _ _).1, (drugi_odvoda _ _ _ _ _).2]
    have h2 : F = mu * (lam * nu) ^ 2 := by rw [← h]; field_simp
    rw [h2]; field_simp

example := hitrost_na_struni 1 2 3 36 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Z μ = m/l je √(F/μ) = √(F l/m).
pomozno -/
theorem hitrost_mu (F l m mu : ℝ) (h : mu = m / l) : √(F / mu) = √(F * l / m) := by
  rw [h, div_div_eq_mul_div]

/-- Razlaga 5: z maso m kosa dolžine l (μ = m/l) je hitrost √(F l/m).
trditev: FIZ-SS-3/stojece-valovanje#hitrost-z-maso
besedilo: »$$c = \sqrt{\frac{F\,l}{m}}$$« -/
theorem hitrost_z_maso (F l m mu c : ℝ) (h : mu = m / l) (hc : c = √(F / mu)) : c = √(F * l / m) :=
  hc.trans (hitrost_mu F l m mu h)

example := hitrost_z_maso 2000 12 2.4 0.2 _ (by norm_num) rfl

/-- Povzetek: oba zapisa hitrosti na struni sta enaka (μ = m/l).
trditev: FIZ-SS-3/stojece-valovanje#hitrost-povzetek
besedilo: »$$c = \sqrt{\frac{F\,l}{m}} = \sqrt{\frac{F}{\mu}}$$« -/
theorem hitrost_povzetek (F l m mu : ℝ) (h : mu = m / l) :
    hitrost F l m = √(F * l / m) ∧ √(F * l / m) = √(F / mu) := ⟨rfl, (hitrost_mu F l m mu h).symm⟩

example := hitrost_povzetek 2000 12 2.4 0.2 (by norm_num)

/-- pomozno -/
theorem hitrost_poz (F l m : ℝ) (hF : 0 < F) (hl : 0 < l) (hm : 0 < m) : 0 < hitrost F l m :=
  Real.sqrt_pos.2 (by positivity)

/-- Razlaga 5: večja sila zviša osnovno frekvenco, večja masa (debelejša struna) jo zniža.
trditev: FIZ-SS-3/stojece-valovanje#kitarist
besedilo: »Zato kitarist ton zviša tako, da struno bolj napne, debele strune pa dajo nizke tone.« -/
theorem kitarist (F F' l m m' L : ℝ) (hF : 0 < F) (hl : 0 < l) (hm : 0 < m) (hL : 0 < L) (h1 : F < F') (h2 : m < m') :
    lastna 1 (hitrost F l m) L < lastna 1 (hitrost F' l m) L ∧
      lastna 1 (hitrost F l m') L < lastna 1 (hitrost F l m) L := by
  have a1 : hitrost F l m < hitrost F' l m := Real.sqrt_lt_sqrt (by positivity) (by gcongr)
  have a2 : hitrost F l m' < hitrost F l m :=
    Real.sqrt_lt_sqrt (by have := hm.trans h2; positivity) (by gcongr)
  unfold lastna
  constructor <;> gcongr

example := kitarist 1 2 1 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- k²-kratna sila da k-kratno hitrost.
pomozno -/
theorem hitrost_kvadrat (k F l m : ℝ) (hk : 0 ≤ k) : hitrost (k ^ 2 * F) l m = k * hitrost F l m := by
  rw [hitrost, hitrost, show k ^ 2 * F * l / m = k ^ 2 * (F * l / m) by ring, Real.sqrt_mul (sq_nonneg k),
    Real.sqrt_sq hk]

/-- Razlaga 5 (premisli): osnovna frekvenca se podvoji natanko pri štirikratni sili.
trditev: FIZ-SS-3/stojece-valovanje#stirikratna-sila
besedilo: »Štirikrat. $\nu_1 = \frac{c}{2L}$ je sorazmerna s $c$, ta pa s $\sqrt{F}$. Za dvakrat večjo $c$ potrebuješ $2^2 = 4$-krat večjo silo.« -/
theorem stirikratna_sila (F F' l m L : ℝ) (hF : 0 < F) (hF' : 0 < F') (hl : 0 < l) (hm : 0 < m) (hL : 0 < L) :
    (lastna 1 (hitrost F' l m) L = 2 * lastna 1 (hitrost F l m) L ↔ F' = 2 ^ 2 * F) ∧ (2 : ℝ) ^ 2 = 4 ∧
      (∀ k : ℝ, 0 ≤ k → hitrost (k ^ 2 * F) l m = k * hitrost F l m) := by
  refine ⟨?_, by norm_num, fun k hk => hitrost_kvadrat k F l m hk⟩
  have e : lastna 1 (hitrost F' l m) L = 2 * lastna 1 (hitrost F l m) L ↔
      hitrost F' l m = hitrost (2 ^ 2 * F) l m := by
    rw [hitrost_kvadrat 2 F l m (by norm_num), lastna, lastna]
    constructor
    · intro h; field_simp at h; linarith
    · intro h; rw [h]; ring
  rw [e, hitrost, hitrost, Real.sqrt_inj (by positivity) (by positivity), div_left_inj₀ hm.ne', mul_left_inj' hl.ne']

example := (stirikratna_sila 1 4 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 2
  (by norm_num)

/-- Razlaga 5 (preizkus): 21 % večja sila zviša ton za 10 %.
trditev: FIZ-SS-3/stojece-valovanje#sila-za-21-odstotkov
besedilo: »$10\,\%$, ker je $\sqrt{1{,}21} = 1{,}1$« -/
theorem sila_za_21_odstotkov (F l m L : ℝ) :
    √1.21 = (1.1 : ℝ) ∧ lastna 1 (hitrost ((1 + 21 / 100) * F) l m) L =
      (1 + 10 / 100) * lastna 1 (hitrost F l m) L := by
  constructor
  · rw [show (1.21 : ℝ) = 1.1 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  · rw [show (1 + 21 / 100 : ℝ) = (1 + 10 / 100) ^ 2 by norm_num, hitrost_kvadrat _ _ _ _ (by norm_num), lastna, lastna]
    ring

/-! ## Razlaga 6: lom -/

/-- Razlaga 6: valovni čeli se v času t ob meji premakneta za isto razdaljo d: d sin α = c₁t, d sin β = c₂t; od tod
lomni zakon.
trditev: FIZ-SS-3/stojece-valovanje#lomni-zakon
besedilo: »$$\frac{\sin \alpha}{\sin \beta} = \frac{c_1}{c_2}$$« -/
theorem lomni_zakon (d t c₁ c₂ α β : ℝ) (hd : 0 < d) (ht : 0 < t) (hc : 0 < c₂) (h1 : d * sin α = c₁ * t)
    (h2 : d * sin β = c₂ * t) : sin α / sin β = c₁ / c₂ := by
  have hb : 0 < sin β := pos_of_mul_pos_right (h2 ▸ mul_pos hc ht) hd.le
  rw [div_eq_div_iff hb.ne' hc.ne']
  have : d * t * (sin α * c₂) = d * t * (c₁ * sin β) := by linear_combination c₂ * t * h1 - c₁ * t * h2
  exact mul_left_cancel₀ (mul_pos hd ht).ne' this

example := lomni_zakon 1 1 1 1 (π / 2) (π / 2) one_pos one_pos one_pos (by simp) (by simp)

/-- Povzetek: če je v plitvini val počasnejši (c₂ < c₁), je lomni kot manjši od vpadnega: val se zasuče proti
pravokotnici na mejo, torej proti obali.
trditev: FIZ-SS-3/stojece-valovanje#lom-povzetek
besedilo: »**Lom**: $\frac{\sin\alpha}{\sin\beta} = \frac{c_1}{c_2}$; valovi v plitvini se zasučejo proti obali.« -/
theorem lom_povzetek (d t c₁ c₂ α β : ℝ) (hd : 0 < d) (ht : 0 < t) (hc : 0 < c₂) (h : c₂ < c₁)
    (h1 : d * sin α = c₁ * t) (h2 : d * sin β = c₂ * t) (ha : 0 ≤ α ∧ α ≤ π / 2) (hb : 0 ≤ β ∧ β ≤ π / 2) :
    sin α / sin β = c₁ / c₂ ∧ β < α := by
  refine ⟨lomni_zakon d t c₁ c₂ α β hd ht hc h1 h2, ?_⟩
  by_contra hh
  have := sin_le_sin_of_le_of_le_pi_div_two (by linarith [pi_pos]) hb.2 (not_lt.1 hh)
  have h3 : d * sin α ≤ d * sin β := by gcongr
  have h4 : c₂ * t < c₁ * t := by gcongr
  linarith

example := lom_povzetek 1 (1 / 2) 2 1 (π / 2) (π / 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by simp) (by rw [sin_pi_div_six]) ⟨by positivity, le_rfl⟩ ⟨by positivity, by linarith [pi_pos]⟩

/-! ## Primer 1: račka na valovih -/

/-- Gladina iz primera 1: λ = 4 m, amplituda 0,3 m, vrh pri x = 1 m ob t = 0, hitrost 2,5 m/s v desno. -/
noncomputable def gladina (x t : ℝ) : ℝ := 0.3 * sin (π * (x - 2.5 * t) / 2)
/-- Navpična hitrost delca vode na legi x. -/
noncomputable def hitrostDelca (x t : ℝ) : ℝ := -(0.375 * π) * cos (π * (x - 2.5 * t) / 2)

/-- `hitrostDelca` je odvod gladine po času.
pomozno -/
theorem hitrostDelca_odvod (x t : ℝ) : HasDerivAt (fun t => gladina x t) (hitrostDelca x t) t := by
  have h1 : HasDerivAt (fun t => π * (x - 2.5 * t) / 2) (π * -2.5 / 2) t :=
    ((((((hasDerivAt_id' t).const_mul 2.5).const_sub x).congr_deriv (by ring : _ = (-2.5 : ℝ))).const_mul π).div_const 2)
  exact (h1.sin.const_mul 0.3).congr_deriv (by unfold hitrostDelca; ring)

/-- Primer 1: val z obliko f (perioda λ) in hitrostjo c se na istem mestu ponovi po t₀ = λ/c; slika se v Δt premakne za
c Δt (c ≠ 0).
trditev: FIZ-SS-3/stojece-valovanje#racka-formula
besedilo: »$t_0 = \frac{\lambda}{c}$, premik oblike $\Delta x = c\,\Delta t$« -/
theorem racka_formula (f : ℝ → ℝ) (lam c : ℝ) (hc : c ≠ 0) (hf : ∀ x, f (x + lam) = f x) :
    (∀ x t, f (x - c * (t + lam / c)) = f (x - c * t)) ∧ ∀ x t dt, f (x - c * (t + dt)) = f (x - c * dt - c * t) := by
  refine ⟨fun x t => ?_, fun x t dt => by ring_nf⟩
  rw [← hf (x - c * (t + lam / c))]; congr 1; field_simp; ring

example := racka_formula sin (2 * π) 1 one_ne_zero sin_add_two_pi

/-- Primer 1, 1. korak: nihajni čas in njegova četrtina.
trditev: FIZ-SS-3/stojece-valovanje#racka-nihajni-cas
besedilo: »Nihajni čas: $t_0 = \frac{4{,}0\,\mathrm{m}}{2{,}5\,\mathrm{m/s}} = 1{,}6\,\mathrm{s}$, četrtina je $0{,}4\,\mathrm{s}$.« -/
theorem racka_nihajni_cas : (4.0 / 2.5 : ℝ) = 1.6 ∧ (1.6 / 4 : ℝ) = 0.4 ∧ ∀ x t, gladina x (t + 1.6) = gladina x t := by
  refine ⟨by norm_num, by norm_num, fun x t => ?_⟩
  rw [gladina, gladina, show π * (x - 2.5 * (t + 1.6)) / 2 = π * (x - 2.5 * t) / 2 - 2 * π by ring, sin_sub_two_pi]

/-- Primer 1, 2. korak: v četrtini nihajnega časa se oblika premakne za 1 m = λ/4.
trditev: FIZ-SS-3/stojece-valovanje#racka-premik
besedilo: »V tem času se oblika premakne za $\Delta x = 2{,}5\,\mathrm{m/s} \cdot 0{,}4\,\mathrm{s} = 1{,}0\,\mathrm{m}$, to je $\frac{\lambda}{4}$ (črtkana črta).« -/
theorem racka_premik :
    (2.5 * 0.4 : ℝ) = 1.0 ∧ (1.0 : ℝ) = 4.0 / 4 ∧ ∀ x t, gladina x (t + 0.4) = gladina (x - 1) t := by
  refine ⟨by norm_num, by norm_num, fun x t => ?_⟩
  rw [gladina, gladina]; congr 3; ring

/-- pomozno -/
theorem racka_A : gladina 1 0 = 0.3 ∧ 0 < hitrostDelca 2 0 ∧ gladina 2 0.4 = 0.3 := by
  have hp := pi_pos
  refine ⟨?_, ?_, ?_⟩
  · rw [gladina, show π * (1 - 2.5 * 0) / 2 = π / 2 by ring, sin_pi_div_two, mul_one]
  · rw [hitrostDelca, show π * (2 - 2.5 * 0) / 2 = π by ring, cos_pi]; linarith
  · rw [gladina, show π * (2 - 2.5 * 0.4) / 2 = π / 2 by ring, sin_pi_div_two, mul_one]
/-- pomozno -/
theorem racka_B : gladina 5 0 = 0.3 ∧ hitrostDelca 5 0 = 0 ∧ gladina 5 0.4 = 0 ∧ hitrostDelca 5 0.4 < 0 := by
  have hp := pi_pos
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [gladina, show π * (5 - 2.5 * 0) / 2 = π / 2 + 2 * π by ring, sin_add_two_pi, sin_pi_div_two, mul_one]
  · rw [hitrostDelca, show π * (5 - 2.5 * 0) / 2 = π / 2 + 2 * π by ring, cos_add_two_pi, cos_pi_div_two, mul_zero]
  · rw [gladina, show π * (5 - 2.5 * 0.4) / 2 = 2 * π by ring, sin_two_pi, mul_zero]
  · rw [hitrostDelca, show π * (5 - 2.5 * 0.4) / 2 = 2 * π by ring, cos_two_pi]; linarith
/-- pomozno -/
theorem racka_C : hitrostDelca 4 0 < 0 ∧ gladina 4 0.4 = -0.3 := by
  have hp := pi_pos
  constructor
  · rw [hitrostDelca, show π * (4 - 2.5 * 0) / 2 = 2 * π by ring, cos_two_pi]; linarith
  · rw [gladina, show π * (4 - 2.5 * 0.4) / 2 = π / 2 + π by ring, sin_add_pi, sin_pi_div_two]; norm_num

/-- Primer 1, 3. korak: vrh je pri 1 m, levo od A (2 m); A se dviga in je po 0,4 s na vrhu, +0,3 m.
trditev: FIZ-SS-3/stojece-valovanje#racka-a
besedilo: »Vrh pri $1\,\mathrm{m}$ je levo od A, torej je A pred vrhom in se dviga; na črtkani črti je pri $x = 2\,\mathrm{m}$ vrh, odmik $+0{,}3\,\mathrm{m}$.« -/
theorem racka_a : gladina 1 0 = 0.3 ∧ (1 : ℝ) < 2 ∧ HasDerivAt (fun t => gladina 2 t) (hitrostDelca 2 0) 0 ∧
    0 < hitrostDelca 2 0 ∧ gladina 2 0.4 = 0.3 :=
  ⟨racka_A.1, by norm_num, hitrostDelca_odvod 2 0, racka_A.2⟩

/-- Primer 1, 4. korak: B (5 m) je na vrhu in miruje; po 0,4 s je v ravnovesni legi in se spušča.
trditev: FIZ-SS-3/stojece-valovanje#racka-b
besedilo: »B je na vrhu, zato ta hip miruje; čez $0{,}4\,\mathrm{s}$ je na ravnovesni legi in se spušča.« -/
theorem racka_b : gladina 5 0 = 0.3 ∧ (∀ x, gladina x 0 ≤ 0.3) ∧ hitrostDelca 5 0 = 0 ∧ gladina 5 0.4 = 0 ∧
    hitrostDelca 5 0.4 < 0 :=
  ⟨racka_B.1, fun x => by rw [gladina]; linarith [sin_le_one (π * (x - 2.5 * 0) / 2)], racka_B.2⟩

/-- Primer 1, 5. korak: vrh pri 5 m je desno od C (4 m); C se spušča, po 0,4 s je v dolini, −0,3 m.
trditev: FIZ-SS-3/stojece-valovanje#racka-c
besedilo: »Vrh pri $5\,\mathrm{m}$ je desno od C, torej je C za vrhom in se spušča; čez $0{,}4\,\mathrm{s}$ je v dolini, odmik $-0{,}3\,\mathrm{m}$.« -/
theorem racka_c : gladina 5 0 = 0.3 ∧ (4 : ℝ) < 5 ∧ hitrostDelca 4 0 < 0 ∧ gladina 4 0.4 = -0.3 ∧
    ∀ x, -0.3 ≤ gladina x 0.4 :=
  ⟨racka_B.1, by norm_num, racka_C.1, racka_C.2, fun x => by
    rw [gladina]; linarith [neg_one_le_sin (π * (x - 2.5 * 0.4) / 2)]⟩

/-- Primer 1, odgovor.
trditev: FIZ-SS-3/stojece-valovanje#racka-odgovor
besedilo: »A se dviga, B miruje, C se spušča; po $0{,}4\,\mathrm{s}$ so odmiki $+0{,}3\,\mathrm{m}$; $0$ in $-0{,}3\,\mathrm{m}$.« -/
theorem racka_odgovor : 0 < hitrostDelca 2 0 ∧ hitrostDelca 5 0 = 0 ∧ hitrostDelca 4 0 < 0 ∧ gladina 2 0.4 = 0.3 ∧
    gladina 5 0.4 = 0 ∧ gladina 4 0.4 = -0.3 :=
  ⟨racka_A.2.1, racka_B.2.1, racka_C.1, racka_A.2.2, racka_B.2.2.1, racka_C.2⟩

/-! ## Primer 2: jeklenica -/

/-- pomozno -/
theorem jeklenica : hitrost 2000 12 2.4 = 100 := by
  rw [hitrost, show (2000 * 12 / 2.4 : ℝ) = 100 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Primer 2: lastne frekvence vpete strune s silo F in maso m na dolžini l.
trditev: FIZ-SS-3/stojece-valovanje#jeklenica-formula
besedilo: »$c = \sqrt{\frac{F\,l}{m}}$, $\nu_n = \frac{n\,c}{2L}$« -/
theorem jeklenica_formula (A F l m mu c nu L : ℝ) (hA : A ≠ 0) (hF : 0 < F) (hm : 0 < m) (hl : 0 < l) (hL : 0 < L)
    (hn : 0 < nu) (hmu : mu = m / l) (hc : c = √(F / mu)) :
    c = √(F * l / m) ∧ ((Vozel A (c / nu) nu 0 ∧ Vozel A (c / nu) nu L) ↔ ∃ n : ℕ, 1 ≤ n ∧ nu = n * c / (2 * L)) := by
  have e := hitrost_z_maso F l m mu c hmu hc
  exact ⟨e, lastne_frekvence A c nu L hA (by rw [e]; positivity) hn hL⟩

example := jeklenica_formula 1 2000 12 2.4 0.2 _ 12.5 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) rfl

/-- Primer 2, 1. korak: hitrost na jeklenici je √(2000·12/2,4).
trditev: FIZ-SS-3/stojece-valovanje#jeklenica-vstavljeno
besedilo: »$$c = \sqrt{\frac{2000\,\mathrm{N} \cdot 12\,\mathrm{m}}{2{,}4\,\mathrm{kg}}}$$« -/
theorem jeklenica_vstavljeno (c : ℝ) (h : c = √(2000 / (2.4 / 12))) : c = √(2000 * 12 / 2.4) :=
  hitrost_z_maso 2000 12 2.4 (2.4 / 12) c rfl h

example := jeklenica_vstavljeno _ rfl

/-- Primer 2, 1. korak: to je natanko 100 m/s.
trditev: FIZ-SS-3/stojece-valovanje#jeklenica-hitrost
besedilo: »torej $c = \sqrt{10\,000}\,\mathrm{m/s} = 100\,\mathrm{m/s}$.« -/
theorem jeklenica_hitrost : (2000 * 12 / 2.4 : ℝ) = 10000 ∧ √(10000 : ℝ) = 100 ∧ hitrost 2000 12 2.4 = 100 := by
  refine ⟨by norm_num, ?_, jeklenica⟩
  rw [show (10000 : ℝ) = 100 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Primer 2, 2. korak: osnovna frekvenca približno 4,17 Hz.
trditev: FIZ-SS-3/stojece-valovanje#jeklenica-osnovna
besedilo: »Osnovna frekvenca: $\nu_1 = \frac{100\,\mathrm{m/s}}{2 \cdot 12\,\mathrm{m}} \approx 4{,}17\,\mathrm{Hz}$.« -/
theorem jeklenica_osnovna : lastna 1 (hitrost 2000 12 2.4) 12 = 100 / (2 * 12) ∧
    |lastna 1 (hitrost 2000 12 2.4) 12 - 4.17| < 0.005 := by
  rw [jeklenica, lastna, abs_lt]; norm_num

/-- Primer 2, 3. korak: tretja lastna frekvenca je natanko 12,5 Hz.
trditev: FIZ-SS-3/stojece-valovanje#jeklenica-tretja
besedilo: »Tretje lastno nihanje: $\nu_3 = 3\nu_1 = 12{,}5\,\mathrm{Hz}$.« -/
theorem jeklenica_tretja : lastna 3 (hitrost 2000 12 2.4) 12 = 3 * lastna 1 (hitrost 2000 12 2.4) 12 ∧
    lastna 3 (hitrost 2000 12 2.4) 12 = 12.5 := by
  refine ⟨by exact_mod_cast lastna_osnovna 3 _ _, by rw [jeklenica, lastna]; norm_num⟩

/-- Primer 2, 4. korak: λ₃ = 8 m, vozli na [0, 12] so natanko 0, 4, 8, 12, hrbti (odmik po velikosti največji) 2, 6, 10.
trditev: FIZ-SS-3/stojece-valovanje#jeklenica-vozli
besedilo: »Valovna dolžina: $\lambda_3 = \frac{2 \cdot 12\,\mathrm{m}}{3} = 8\,\mathrm{m}$, vozli so narazen $4\,\mathrm{m}$: pri $0$; $4$; $8$ in $12\,\mathrm{m}$. Hrbti so pri $2$; $6$ in $10\,\mathrm{m}$.« -/
theorem jeklenica_vozli (A nu : ℝ) (hA : A ≠ 0) :
    (∀ lam : ℝ, 12 = 3 * (lam / 2) ↔ lam = 2 * 12 / 3) ∧ (2 * 12 / 3 : ℝ) = 8 ∧ (8 / 2 : ℝ) = 4 ∧
      (∀ x, 0 ≤ x → x ≤ 12 → (Vozel A 8 nu x ↔ x = 0 ∨ x = 4 ∨ x = 8 ∨ x = 12)) ∧
      ∀ x, 0 ≤ x → x ≤ 12 → (|sin (2 * π * x / 8)| = 1 ↔ x = 2 ∨ x = 6 ∨ x = 10) := by
  have hp := pi_pos
  refine ⟨fun lam => by constructor <;> intro h <;> linarith, by norm_num, by norm_num, fun x h0 h1 => ?_,
    fun x h0 h1 => ?_⟩
  · rw [vozel_n A 8 nu x hA (by norm_num)]
    constructor
    · rintro ⟨n, rfl⟩
      have a0 : (0 : ℝ) ≤ n := by linarith
      have a1 : (n : ℝ) ≤ 3 := by linarith
      have b0 : 0 ≤ n := by exact_mod_cast a0
      have b1 : n ≤ 3 := by exact_mod_cast a1
      interval_cases n <;> norm_num
    · rintro (rfl | rfl | rfl | rfl)
      exacts [⟨0, by norm_num⟩, ⟨1, by norm_num⟩, ⟨2, by norm_num⟩, ⟨3, by norm_num⟩]
  · have e : |sin (2 * π * x / 8)| = 1 ↔ cos (2 * π * x / 8) = 0 := by
      have hs := sin_sq_add_cos_sq (2 * π * x / 8)
      constructor
      · intro h
        have : sin (2 * π * x / 8) ^ 2 = 1 := by rw [← sq_abs, h, one_pow]
        nlinarith
      · intro h
        have h3 : |sin (2 * π * x / 8)| ^ 2 = 1 := by rw [sq_abs]; rw [h] at hs; linarith
        exact (pow_eq_one_iff_of_nonneg (abs_nonneg _) two_ne_zero).1 h3
    rw [e, cos_eq_zero_iff]
    constructor
    · rintro ⟨n, hn⟩
      have hx : x = 4 * n + 2 := mul_left_cancel₀ hp.ne' (by linarith)
      have a0 : (-1 : ℝ) < n := by linarith
      have a1 : (n : ℝ) < 3 := by linarith
      have b0 : -1 < n := by exact_mod_cast a0
      have b1 : n < 3 := by exact_mod_cast a1
      interval_cases n <;> norm_num at hx <;> simp [hx]
    · rintro (rfl | rfl | rfl)
      exacts [⟨0, by push_cast; ring⟩, ⟨1, by push_cast; ring⟩, ⟨2, by push_cast; ring⟩]

example := (jeklenica_vozli 1 12.5 (by norm_num)).2.2.2.1 4 (by norm_num) (by norm_num)

/-- Primer 2, 5. korak: nihajni čas in četrtina, po kateri je jeklenica ravna.
trditev: FIZ-SS-3/stojece-valovanje#jeklenica-cas
besedilo: »Nihajni čas $t_0 = \frac{1}{12{,}5\,\mathrm{Hz}} = 0{,}08\,\mathrm{s}$; četrtina je $0{,}02\,\mathrm{s}$.« -/
theorem jeklenica_cas (A : ℝ) : (1 / 12.5 : ℝ) = 0.08 ∧ (0.08 / 4 : ℝ) = 0.02 ∧ ∀ x, stoj A 8 12.5 x 0.02 = 0 := by
  refine ⟨by norm_num, by norm_num, fun x => ?_⟩
  have := (cetrtina_in_polovica A 8 0.08 (by norm_num)).1 x
  norm_num at this ⊢; exact this

/-- Primer 2, odgovor: hitrost, frekvenci, štirje vozli in čas do ravne lege.
trditev: FIZ-SS-3/stojece-valovanje#jeklenica-odgovor
besedilo: »Odgovor: $c = 100\,\mathrm{m/s}$, $\nu_1 \approx 4{,}2\,\mathrm{Hz}$, $\nu_3 = 12{,}5\,\mathrm{Hz}$; štirje vozli, iz skrajne v ravno lego v $0{,}02\,\mathrm{s}$.« -/
theorem jeklenica_odgovor (A : ℝ) (hA : A ≠ 0) :
    hitrost 2000 12 2.4 = 100 ∧ |lastna 1 100 12 - 4.2| < 0.05 ∧ lastna 3 100 12 = 12.5 ∧
      {x | 0 ≤ x ∧ x ≤ 12 ∧ Vozel A (2 * 12 / (3 : ℕ)) 12.5 x}.ncard = 4 ∧ ∀ x, stoj A 8 12.5 x 0.02 = 0 := by
  refine ⟨jeklenica, by rw [lastna, abs_lt]; norm_num, by rw [lastna]; norm_num,
    stevilo_vozlov 3 A 12.5 12 (by norm_num) hA (by norm_num), (jeklenica_cas A).2.2⟩

example := jeklenica_odgovor 1 (by norm_num)

/-! ## Primer 3: žica v vetru -/

/-- Primer 3: iz L = nλ/2, c = λν, c = √(F/μ) sledita λ = 2L/n in F = μ(2Lν/n)² (n ≥ 1, F, μ > 0).
trditev: FIZ-SS-3/stojece-valovanje#zica-formula
besedilo: »$L = n\,\frac{\lambda}{2}$, $c = \lambda\nu$, $c = \sqrt{\frac{F}{\mu}}$« -/
theorem zica_formula (n : ℕ) (L lam c nu F mu : ℝ) (hn : 1 ≤ n) (hF : 0 < F) (hm : 0 < mu) (h1 : L = n * (lam / 2))
    (h2 : c = lam * nu) (h3 : c = √(F / mu)) : lam = 2 * L / n ∧ F = mu * (2 * L * nu / n) ^ 2 := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  have e : lam = 2 * L / n := by rw [h1]; field_simp
  refine ⟨e, ?_⟩
  have h4 : c ^ 2 = F / mu := by rw [h3, Real.sq_sqrt (by positivity)]
  rw [show 2 * L * nu / n = c by rw [h2, e]; ring, h4]; field_simp

example := zica_formula 3 30 20 40 2 1920 1.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [show (1920 / 1.2 : ℝ) = 40 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)])

/-- Primer 3, 1. korak: štirje vozli (s krajiščema) so natanko pri n = 3; tedaj je L = 3·λ/2.
trditev: FIZ-SS-3/stojece-valovanje#zica-trije-hrbti
besedilo: »Trije hrbti pomenijo $n = 3$ (med štirimi vozli so tri polovice valovne dolžine).« -/
theorem zica_trije_hrbti (n : ℕ) (A nu L : ℝ) (hn : 1 ≤ n) (hA : A ≠ 0) (hL : 0 < L) :
    ({x | 0 ≤ x ∧ x ≤ L ∧ Vozel A (2 * L / n) nu x}.ncard = 4 ↔ n = 3) ∧ L = 3 * (2 * L / 3 / 2) := by
  rw [stevilo_vozlov n A nu L hn hA hL]
  exact ⟨by omega, by ring⟩

example := zica_trije_hrbti 3 1 2 30 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 2. korak: valovna dolžina.
trditev: FIZ-SS-3/stojece-valovanje#zica-valovna-dolzina
besedilo: »$\lambda = \frac{2L}{n} = \frac{2 \cdot 30\,\mathrm{m}}{3} = 20\,\mathrm{m}$.« -/
theorem zica_valovna_dolzina (n : ℕ) (L lam : ℝ) (hn : 1 ≤ n) :
    (L = n * (lam / 2) ↔ lam = 2 * L / n) ∧ (2 * 30 / 3 : ℝ) = 20 := by
  have hn' : (n : ℝ) ≠ 0 := by positivity
  refine ⟨?_, by norm_num⟩
  rw [eq_div_iff hn']; constructor <;> intro h <;> linarith

example := zica_valovna_dolzina 3 30 20 (by norm_num)

/-- Primer 3, 3. korak: hitrost.
trditev: FIZ-SS-3/stojece-valovanje#zica-hitrost
besedilo: »$c = \lambda\nu$, torej $c = 20\,\mathrm{m} \cdot 2{,}0\,\mathrm{Hz} = 40\,\mathrm{m/s}$.« -/
theorem zica_hitrost (c lam nu : ℝ) (h : c = lam * nu) (h1 : 30 = 3 * (lam / 2)) (h2 : nu = 2.0) :
    c = 20 * 2.0 ∧ c = 40 := by
  have : lam = 20 := by linarith
  subst h2; rw [h, this]; norm_num

example := zica_hitrost 40 20 2.0 (by norm_num) (by norm_num) rfl

/-- Primer 3 (premisli): F = μc² (kvadriramo c = √(F/μ)); tu 1920 N, približno 1,9 kN.
trditev: FIZ-SS-3/stojece-valovanje#zica-sila
besedilo: »Kvadriramo: $F = \mu c^2$. Vstavimo: $F = 1{,}2\,\mathrm{kg/m} \cdot (40\,\mathrm{m/s})^2$, torej $F = 1920\,\mathrm{N} \approx 1{,}9\,\mathrm{kN}$.« -/
theorem zica_sila (F mu c : ℝ) (hF : 0 ≤ F) (hm : 0 < mu) (hc : 0 ≤ c) :
    (c = √(F / mu) ↔ F = mu * c ^ 2) ∧ (1.2 * 40 ^ 2 : ℝ) = 1920 ∧ |(1920 : ℝ) - 1.9 * 1000| < 0.05 * 1000 := by
  refine ⟨?_, by norm_num, by rw [abs_lt]; norm_num⟩
  rw [eq_comm (a := c), Real.sqrt_eq_iff_eq_sq (by positivity) hc, div_eq_iff hm.ne', mul_comm mu]

example := zica_sila 1920 1.2 40 (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Pogoste napake: sosednja vozla sta λ/2 narazen; dolžina strune je L = nλ/2 in to ni nλ (n ≥ 1).
trditev: FIZ-SS-3/stojece-valovanje#razdalja-vozlov
besedilo: »Vozla sta narazen $\frac{\lambda}{2}$, zato je $L = n\frac{\lambda}{2}$, ne $L = n\lambda$.« -/
theorem razdalja_vozlov (n : ℕ) (A lam nu L : ℝ) (hn : 1 ≤ n) (hA : A ≠ 0) (hl : 0 < lam) (h : L = n * (lam / 2)) :
    (∀ x, Vozel A lam nu x ↔ ∃ k : ℤ, x = k * (lam / 2)) ∧ (∀ k : ℤ, ((k + 1 : ℤ) : ℝ) * (lam / 2) - k * (lam / 2) = lam / 2) ∧
      L ≠ n * lam := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨fun x => vozel_n A lam nu x hA hl.ne', fun k => by push_cast; ring, fun h' => ?_⟩
  have : 0 < (n : ℝ) * lam := by positivity
  linarith

example := razdalja_vozlov 3 1 8 12.5 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem koren2 : 1.4142 < √2 ∧ √2 < 1.4143 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- Pogoste napake: dvakratna sila zviša lastno frekvenco za faktor √2 ≈ 1,41, ne dvakrat.
trditev: FIZ-SS-3/stojece-valovanje#dvakratna-sila
besedilo: »Frekvenca gre s $\sqrt{F}$. Dvakratna sila zviša ton le za faktor $\sqrt{2} \approx 1{,}41$.« -/
theorem dvakratna_sila (n : ℕ) (F l m L : ℝ) :
    (∀ k : ℝ, 0 ≤ k → lastna n (hitrost (k * F) l m) L = √k * lastna n (hitrost F l m) L) ∧ |√2 - 1.41| < 0.005 := by
  obtain ⟨h1, h2⟩ := koren2
  refine ⟨fun k hk => ?_, by rw [abs_lt]; constructor <;> linarith⟩
  have := hitrost_kvadrat (√k) F l m (Real.sqrt_nonneg k)
  rw [Real.sq_sqrt hk] at this
  rw [this, lastna, lastna]; ring

example := (dvakratna_sila 1 1 1 1 1).1 2 (by norm_num)

/-- Pogoste napake: masa v gramih je 1000-krat večje število; hitrost je √1000 ≈ 32-krat premajhna.
trditev: FIZ-SS-3/stojece-valovanje#masa-v-gramih
besedilo: »Masa v gramih da $\sqrt{1000} \approx 32$-krat premajhno hitrost.« -/
theorem masa_v_gramih (F l m : ℝ) :
    m = 1000 * m * gram ∧ hitrost F l (1000 * m) = hitrost F l m / √1000 ∧ |√1000 - 32| < 0.5 := by
  refine ⟨by rw [gram]; ring, ?_, ?_⟩
  · rw [hitrost, hitrost, show F * l / (1000 * m) = F * l / m / 1000 by rw [div_div, mul_comm m],
      Real.sqrt_div' _ (by norm_num)]
  · have h1 : (31.6 : ℝ) < √1000 := Real.lt_sqrt_of_sq_lt (by norm_num)
    have h2 : √(1000 : ℝ) < 31.7 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]; constructor <;> linarith

/-! ## Drugače -/

/-- Na sliki: pri n = 3 (λ = 2L/3) je odmik v srednjem odseku ves čas nasproten odmiku v prvem in tretjem; stičišči
odsekov L/3 in 2L/3 sta vozla.
trditev: FIZ-SS-3/stojece-valovanje#tri-gugalnice
besedilo: »srednja gre dol, ko gresta zunanji gor. Mesta, kjer se odseki stikajo, so vozli in se ne premaknejo.« -/
theorem tri_gugalnice (A nu L : ℝ) (hL : L ≠ 0) (x t : ℝ) :
    stoj A (2 * L / 3) nu (x + L / 3) t = -stoj A (2 * L / 3) nu x t ∧
      stoj A (2 * L / 3) nu (x + 2 * L / 3) t = stoj A (2 * L / 3) nu x t ∧
      Vozel A (2 * L / 3) nu (L / 3) ∧ Vozel A (2 * L / 3) nu (2 * L / 3) := by
  refine ⟨?_, ?_, fun s => ?_, fun s => ?_⟩
  · rw [stoj, stoj, show 2 * π * (x + L / 3) / (2 * L / 3) = 2 * π * x / (2 * L / 3) + π by field_simp, sin_add_pi]
    ring
  · rw [stoj, stoj, show 2 * π * (x + 2 * L / 3) / (2 * L / 3) = 2 * π * x / (2 * L / 3) + 2 * π by field_simp,
      sin_add_two_pi]
  · rw [stoj, show 2 * π * (L / 3) / (2 * L / 3) = π by field_simp, sin_pi]; ring
  · rw [stoj, show 2 * π * (2 * L / 3) / (2 * L / 3) = 2 * π by field_simp, sin_two_pi]; ring

example := tri_gugalnice 1 2 3 (by norm_num) 1 1

/-- Bolj natančno: pogoja 2L = nλ in L = nλ/2 sta enakovredna.
trditev: FIZ-SS-3/stojece-valovanje#pot-tja-in-nazaj
besedilo: »Pogoj $2L = n\lambda$ je isti kot $L = n\frac{\lambda}{2}$.« -/
theorem pot_tja_in_nazaj (n : ℕ) (L lam : ℝ) : 2 * L = n * lam ↔ L = n * (lam / 2) := by
  constructor <;> intro h <;> linarith

/-- Bolj natančno: vozel pri 0 in hrbet (največja amplituda, sinus ±1) pri L je natanko pri L = (2n − 1)λ/4, n ≥ 1; s
c = λν so lastne frekvence lihi večkratniki osnovne c/(4L).
trditev: FIZ-SS-3/stojece-valovanje#prosto-krajisce
besedilo: »Takrat gre na dolžino liho število četrtin valovne dolžine, $L = (2n-1)\frac{\lambda}{4}$, in manjkajo sode harmonske frekvence.« -/
theorem prosto_krajisce (lam nu c L : ℝ) (hl : 0 < lam) (hL : 0 < L) (hc : c = lam * nu) :
    (|sin (2 * π * L / lam)| = 1 ↔ ∃ n : ℕ, 1 ≤ n ∧ L = (2 * n - 1) * (lam / 4)) ∧
      ∀ n : ℕ, L = (2 * n - 1) * (lam / 4) → nu = (2 * n - 1) * (c / (4 * L)) := by
  have hp := pi_pos
  constructor
  · have e : |sin (2 * π * L / lam)| = 1 ↔ cos (2 * π * L / lam) = 0 := by
      have hs := sin_sq_add_cos_sq (2 * π * L / lam)
      constructor
      · intro h
        have : sin (2 * π * L / lam) ^ 2 = 1 := by rw [← sq_abs, h, one_pow]
        nlinarith
      · intro h
        have h3 : |sin (2 * π * L / lam)| ^ 2 = 1 := by rw [sq_abs]; rw [h] at hs; linarith
        exact (pow_eq_one_iff_of_nonneg (abs_nonneg _) two_ne_zero).1 h3
    rw [e, cos_eq_zero_iff]
    constructor
    · rintro ⟨k, hk⟩
      rw [div_eq_iff hl.ne'] at hk
      have hk' : L = (2 * k + 1) * (lam / 4) := mul_left_cancel₀ hp.ne' (by linarith)
      have h1 : (0 : ℝ) < 2 * k + 1 := pos_of_mul_pos_left (hk' ▸ hL) (by positivity)
      have h2 : 0 < 2 * k + 1 := by exact_mod_cast h1
      refine ⟨(k + 1).toNat, by omega, ?_⟩
      have h3 : (((k + 1).toNat : ℕ) : ℝ) = k + 1 := by exact_mod_cast Int.toNat_of_nonneg (by omega : 0 ≤ k + 1)
      rw [h3, hk']; ring
    · rintro ⟨n, -, hn⟩
      refine ⟨n - 1, ?_⟩
      rw [div_eq_iff hl.ne', hn]; push_cast; ring
  · intro n h
    have : c / (4 * L) * (4 * L) = c := by field_simp
    have h0 : nu * lam = (2 * n - 1) * (c / (4 * L)) * lam := by
      calc nu * lam = c := by rw [hc]; ring
        _ = c / (4 * L) * (4 * L) := this.symm
        _ = c / (4 * L) * (4 * ((2 * n - 1) * (lam / 4))) := by rw [← h]
        _ = _ := by ring
    exact mul_right_cancel₀ hl.ne' h0

example := (prosto_krajisce 4 1 4 1 (by norm_num) (by norm_num) (by norm_num)).2 1 (by norm_num)

/-! ## Preveri se -/

/-- Preveri se: osnovna frekvenca je 200 Hz, druga lastna je dvakratna.
trditev: FIZ-SS-3/stojece-valovanje#kviz-osnovna
besedilo: »To je osnovna frekvenca $\nu_1$. Drugo lastno nihanje ima $\nu_2 = 2\nu_1$.« -/
theorem kviz_osnovna : lastna 1 320 0.80 = 200 ∧ ∀ c L, lastna 2 c L = 2 * lastna 1 c L :=
  ⟨by rw [lastna]; norm_num, fun c L => by exact_mod_cast lastna_osnovna 2 c L⟩

/-- Preveri se: z λ = L/2 bi dobil 800 Hz; pri n = 2 je λ = L = 0,80 m.
trditev: FIZ-SS-3/stojece-valovanje#kviz-napacna-valovna
besedilo: »Vzel si $\lambda = \frac{L}{2}$. Pri $n = 2$ je $\lambda = L = 0{,}80\,\mathrm{m}$.« -/
theorem kviz_napacna_valovna :
    (320 / (0.80 / 2) : ℝ) = 800 ∧ ∀ L lam : ℝ, L = (2 : ℕ) * (lam / 2) ↔ lam = L := by
  refine ⟨by norm_num, fun L lam => ?_⟩
  push_cast; constructor <;> intro h <;> linarith

/-- Preveri se: druga lastna frekvenca strune 0,80 m pri 320 m/s.
trditev: FIZ-SS-3/stojece-valovanje#kviz-druga-lastna
besedilo: »$\nu_2 = \frac{2 \cdot 320\,\mathrm{m/s}}{2 \cdot 0{,}80\,\mathrm{m}} = 400\,\mathrm{Hz}$.« -/
theorem kviz_druga_lastna : lastna 2 320 0.80 = 2 * 320 / (2 * 0.80) ∧ (2 * 320 / (2 * 0.80) : ℝ) = 400 := by
  rw [lastna]; norm_num

/-- Preveri se: večja masa na dolžino pomeni počasnejši val.
trditev: FIZ-SS-3/stojece-valovanje#kviz-masa-v-imenovalcu
besedilo: »večja masa na dolžino pomeni počasnejši val, zato je $m$ v imenovalcu.« -/
theorem kviz_masa_v_imenovalcu (F mu mu' : ℝ) (hF : 0 < F) (hm : 0 < mu) (h : mu < mu') : √(F / mu') < √(F / mu) :=
  Real.sqrt_lt_sqrt (by have := hm.trans h; positivity) (by gcongr)

example := kviz_masa_v_imenovalcu 1 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se: z 2 g = 0,002 kg je hitrost √12500 ≈ 112 m/s; z 2 namesto 0,002 dobi Ana približno 3,5 m/s.
trditev: FIZ-SS-3/stojece-valovanje#kviz-ana
besedilo: »$c = \sqrt{\frac{50\,\mathrm{N} \cdot 0{,}5\,\mathrm{m}}{0{,}002\,\mathrm{kg}}} = \sqrt{12\,500}\,\mathrm{m/s} \approx 112\,\mathrm{m/s}$.« -/
theorem kviz_ana : 2 * gram = 0.002 ∧ hitrost 50 0.5 0.002 = √12500 ∧ |√12500 - 112| < 0.5 ∧
    |hitrost 50 0.5 2 - 3.5| < 0.05 := by
  have h1 : (111.8 : ℝ) < √12500 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(12500 : ℝ) < 111.9 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have h3 : (3.53 : ℝ) < hitrost 50 0.5 2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h4 : hitrost 50 0.5 2 < 3.54 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by norm_num [gram], by rw [hitrost]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Preveri se: pri isti frekvenci in različnih valovnih dolžinah sta hitrosti c = λν različni.
trditev: FIZ-SS-3/stojece-valovanje#kviz-ista-frekvenca
besedilo: »Frekvenca je enaka, valovna dolžina pa ne. Hitrost je $c = \lambda\nu$.« -/
theorem kviz_ista_frekvenca (nu lamA lamB cA cB : ℝ) (hn : nu ≠ 0) (hA : cA = lamA * nu) (hB : cB = lamB * nu)
    (h : lamA ≠ lamB) : cA ≠ cB := by
  rw [hA, hB]; exact fun e => h (mul_right_cancel₀ hn e)

example := kviz_ista_frekvenca 1 3 2 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se: pri isti dolžini in frekvenci pomeni več hrbtov (n < n′) krajšo valovno dolžino in manjšo hitrost.
trditev: FIZ-SS-3/stojece-valovanje#kviz-vec-hrbtov
besedilo: »Več hrbtov pri isti dolžini pomeni krajšo valovno dolžino, torej manjšo hitrost.« -/
theorem kviz_vec_hrbtov (n n' : ℕ) (L lam lam' nu : ℝ) (hn : 1 ≤ n) (h : n < n') (hL : 0 < L) (hnu : 0 < nu)
    (h1 : L = n * (lam / 2)) (h2 : L = n' * (lam' / 2)) : lam' < lam ∧ lam' * nu < lam * nu := by
  have e1 := (zica_valovna_dolzina n L lam hn).1.1 h1
  have e2 := (zica_valovna_dolzina n' L lam' (by omega)).1.1 h2
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hh : (n : ℝ) < n' := by exact_mod_cast h
  have : lam' < lam := by rw [e1, e2]; gcongr
  exact ⟨this, by gcongr⟩

example := kviz_vec_hrbtov 2 3 3 3 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Preveri se: struna A ima n = 2 (λ_A = L), B n = 3 (λ_B = 2L/3); pri istem ν je c_A/c_B = λ_A/λ_B = 1,5.
trditev: FIZ-SS-3/stojece-valovanje#kviz-razmerje-hitrosti
besedilo: »A: $\lambda_A = L$; B: $\lambda_B = \frac{2L}{3}$. Pri istem $\nu$ je $\frac{c_A}{c_B} = \frac{\lambda_A}{\lambda_B} = 1{,}5$.« -/
theorem kviz_razmerje_hitrosti (L nu lamA lamB cA cB : ℝ) (hL : L ≠ 0) (hn : nu ≠ 0) (h1 : L = 2 * (lamA / 2))
    (h2 : L = 3 * (lamB / 2)) (hA : cA = lamA * nu) (hB : cB = lamB * nu) :
    lamA = L ∧ lamB = 2 * L / 3 ∧ cA / cB = lamA / lamB ∧ lamA / lamB = 1.5 := by
  have e1 : lamA = L := by linarith
  have e2 : lamB = 2 * L / 3 := by linarith
  refine ⟨e1, e2, by rw [hA, hB, mul_div_mul_right _ _ hn], ?_⟩
  rw [e1, e2]; field_simp; norm_num

example := kviz_razmerje_hitrosti 3 1 3 2 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Meje za sin 40° iz sin 120° = 3s − 4s³.
pomozno -/
theorem sin40 : 0.6427 < sin (st 40) ∧ sin (st 40) < 0.6428 := by
  have hp := pi_pos
  have r1 : (1.73205 : ℝ) < √3 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have r2 : √3 < 1.73206 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have h3 : 3 * sin (st 40) - 4 * sin (st 40) ^ 3 = √3 / 2 := by
    rw [← sin_three_mul, show 3 * st 40 = π - π / 3 by unfold st; ring, sin_pi_sub, sin_pi_div_three]
  have h0 : 1 / 2 < sin (st 40) := by
    rw [← sin_pi_div_six]
    refine sin_lt_sin_of_lt_of_le_pi_div_two (by linarith) ?_ ?_ <;>
      rw [show st 40 = 2 * π / 9 by unfold st; ring] <;> linarith
  generalize sin (st 40) = s at *
  have key : ∀ b : ℝ, 3 * s - 4 * s ^ 3 - (3 * b - 4 * b ^ 3) = (b - s) * (4 * (s ^ 2 + s * b + b ^ 2) - 3) :=
    fun b => by ring
  constructor
  · by_contra hh
    have k := key 0.6427
    have q : 0 < 4 * (s ^ 2 + s * 0.6427 + 0.6427 ^ 2) - 3 := by nlinarith
    have : 0 ≤ (0.6427 - s) * (4 * (s ^ 2 + s * 0.6427 + 0.6427 ^ 2) - 3) := mul_nonneg (by linarith) q.le
    norm_num at k this; linarith
  · by_contra hh
    have k := key 0.6428
    have q : 0 < 4 * (s ^ 2 + s * 0.6428 + 0.6428 ^ 2) - 3 := by nlinarith
    have : 0 ≤ (s - 0.6428) * (4 * (s ^ 2 + s * 0.6428 + 0.6428 ^ 2) - 3) := mul_nonneg (by linarith) q.le
    norm_num at k this; linarith

/-- Lomni kot pri vpadnem 40° in razmerju hitrosti 6 : 3 (0 ≤ β ≤ 90°) leži med 18,65° in 18,75°.
pomozno -/
theorem lomni_kot (β : ℝ) (h0 : 0 ≤ β) (h1 : β ≤ π / 2) (h : sin (st 40) / sin β = 6.0 / 3.0) :
    sin β = sin (st 40) * (3.0 / 6.0) ∧ st 18.65 < β ∧ β < st 18.75 := by
  obtain ⟨s1, s2⟩ := sin40
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have hb : sin β ≠ 0 := by intro h'; rw [h', div_zero] at h; norm_num at h
  have q1 : (6.0 / 3.0 : ℝ) = 2 := by norm_num
  have q2 : (3.0 / 6.0 : ℝ) = 1 / 2 := by norm_num
  have e' : sin β = sin (st 40) * (1 / 2) := by rw [q1, div_eq_iff hb] at h; rw [h]; ring
  have e : sin β = sin (st 40) * (3.0 / 6.0) := by rw [q2]; exact e'
  refine ⟨e, ?_, ?_⟩
  · by_contra hh
    have a := sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by unfold st; linarith) (not_lt.1 hh)
    have b1 : st 18.65 < 0.3256 := by unfold st; linarith
    have b0 : 0 < st 18.65 := by unfold st; positivity
    have b2 : sin (st 18.65) ≤ sin 0.3256 := sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) b1.le
    have b3 := (abs_le.1 (sin_bound (x := 0.3256) (by rw [abs_of_nonneg] <;> norm_num))).2
    rw [abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 0.3256)] at b3
    have b4 : (0.3256 - 0.3256 ^ 3 / 6 + 0.3256 ^ 5 / 100 : ℝ) < 0.3205 := by norm_num
    have b5 : sin β = sin (st 40) / 2 := by rw [e']; ring
    linarith
  · by_contra hh
    have a := sin_le_sin_of_le_of_le_pi_div_two (by unfold st; linarith) h1 (not_lt.1 hh)
    have b1 : 0.327249 < st 18.75 := by unfold st; linarith
    have b2 : sin 0.327249 ≤ sin (st 18.75) :=
      sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by unfold st; linarith) b1.le
    have b3 := sin_gt_sub_cube (x := 0.327249) (by norm_num)
    have b4 : (0.3214 : ℝ) < 0.327249 - 0.327249 ^ 3 / 6 := by norm_num
    have b5 : sin β = sin (st 40) / 2 := by rw [e']; ring
    linarith

/-- Preveri se: 20 dobiš, če deliš kot (40·3/6); lomni zakon velja za sinusa, sin 20° ni sin 40°·3/6.
trditev: FIZ-SS-3/stojece-valovanje#kviz-delil-kot
besedilo: »Delil si kot namesto sinusa. Lomni zakon velja za $\sin\alpha$ in $\sin\beta$.« -/
theorem kviz_delil_kot : (40 * (3.0 / 6.0) : ℝ) = 20 ∧ sin (st 40) / sin (st 20) ≠ 6.0 / 3.0 := by
  refine ⟨by norm_num, fun h => ?_⟩
  have hp := pi_pos
  have h1 := (lomni_kot (st 20) (by unfold st; positivity) (by unfold st; linarith) h).2.2
  unfold st at h1; linarith

/-- Preveri se: 80 dobiš z obrnjenim razmerjem (40·6/3); val v počasnejši vodi ima lomni kot manjši od 40°.
trditev: FIZ-SS-3/stojece-valovanje#kviz-obrnjeno-razmerje
besedilo: »Kot si pomnožil z obrnjenim razmerjem hitrosti. Val v počasnejši vodi se zasuče *proti* pravokotnici, zato se kot zmanjša.« -/
theorem kviz_obrnjeno_razmerje (β : ℝ) (h0 : 0 ≤ β) (h1 : β ≤ π / 2) (h : sin (st 40) / sin β = 6.0 / 3.0) :
    (40 * (6.0 / 3.0) : ℝ) = 80 ∧ β < st 40 := by
  refine ⟨by norm_num, (lomni_kot β h0 h1 h).2.2.trans ?_⟩
  unfold st; linarith [pi_pos]

/-- Zgled lomnega kota: arkus sinus.
pomozno -/
theorem beta_zgled : 0 ≤ arcsin (sin (st 40) * (3.0 / 6.0)) ∧ arcsin (sin (st 40) * (3.0 / 6.0)) ≤ π / 2 ∧
    sin (st 40) / sin (arcsin (sin (st 40) * (3.0 / 6.0))) = 6.0 / 3.0 := by
  obtain ⟨s1, s2⟩ := sin40
  refine ⟨arcsin_nonneg.2 (by norm_num; linarith), arcsin_le_pi_div_two _, ?_⟩
  rw [sin_arcsin (by norm_num; linarith) (by norm_num; linarith)]
  have : sin (st 40) ≠ 0 := by linarith
  field_simp

example := kviz_obrnjeno_razmerje _ beta_zgled.1 beta_zgled.2.1 beta_zgled.2.2

/-- Preveri se: sin β = sin 40°·3/6 ≈ 0,321, β ≈ 18,7° (na desetinko stopinje); kot je manjši od vpadnega.
trditev: FIZ-SS-3/stojece-valovanje#kviz-lomni-kot
besedilo: »$\sin\beta = \sin 40^\circ \cdot \frac{3{,}0}{6{,}0} \approx 0{,}321$, $\beta \approx 18{,}7^\circ$. Valovi se obrnejo proti obali.« -/
theorem kviz_lomni_kot (β : ℝ) (h0 : 0 ≤ β) (h1 : β ≤ π / 2) (h : sin (st 40) / sin β = 6.0 / 3.0) :
    sin β = sin (st 40) * (3.0 / 6.0) ∧ |sin β - 0.321| < 0.0005 ∧ |β - st 18.7| < st 0.05 ∧ β < st 40 := by
  obtain ⟨e, b1, b2⟩ := lomni_kot β h0 h1 h
  obtain ⟨s1, s2⟩ := sin40
  refine ⟨e, ?_, ?_, (kviz_obrnjeno_razmerje β h0 h1 h).2⟩
  · rw [e, abs_lt]; constructor <;> norm_num <;> linarith
  · unfold st at *; rw [abs_lt]; constructor <;> linarith

example := kviz_lomni_kot _ beta_zgled.1 beta_zgled.2.1 beta_zgled.2.2

end Evklid.Lekcije.FIZ_SS_3.StojeceValovanje
