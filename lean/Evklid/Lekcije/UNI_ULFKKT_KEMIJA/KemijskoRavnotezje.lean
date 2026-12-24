/-
vir: content/lessons/UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje.md
sha256: 50be1a210ea0c0788f82c42dba184394f975a16755268b153dfc07eac0ea1333
Model: aktivnosti so pozitivna realna števila (koncentracija, deljena s c° = 1 mol/L, oziroma tlak, deljen s p° = 1 bar; zato številsko enaka koncentraciji v mol/L ali tlaku v barih);
enote so izpuščene. `Kv ν a = ∏ aᵢ^νᵢ` je izraz za kvocient ali konstanto s stehiometričnimi števili νᵢ (produkti pozitivna, reaktanti negativna, realna, da zajamemo tudi množenje enačbe
z ½). Predpostavke lekcije (naravni zakoni in podatki): kemijski potencial μᵢ = μᵢ° + RT ln aᵢ in ΔG = Σ νᵢμᵢ, v ravnotežju ΔG = 0, `v desno` pomeni ΔG < 0, `v levo` ΔG > 0;
enačba idealnega plina; ΔG° = ΔH° − TΔS° s stalnima ΔH° in ΔS°; ohranitev atomov; pri elementarni reakciji hitrost, sorazmerna z zmnožkom koncentracij, in Arrheniusova
enačba. Ravnotežni izkoristek v odgovoru Naloge 2 je delež produkta pri A ⇌ B. Iz njih so izpeljani zakon o vplivu koncentracij, ΔG° = −RT ln K, K_p = K_c(RT)^Δn, računanje s konstantami, smer reakcije in van 't Hoffova enačba. »≈« je dokazan z mejo
pol enote zadnjega zapisanega mesta; »=« pri zaokroženih vrednostih enako kot »≈«. Kjer lekcija računa z že zaokroženo vrednostjo, je dokazan račun s to vrednostjo.
Ni v Leanu: da hitrosti v resnici postaneta enaki in da se sestava ne spreminja (opis, graf s časom), vrednosti konstant in entalpij (podatki), koeficienti aktivnosti pri večjih koncentracijah,
Le Chatelierovo načelo kot splošno načelo (dokazana sta vpliv prostornine in temperature), hitrost uhajanja plina, industrijski pogoji, gravimetrija, risba.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_KEMIJA.KemijskoRavnotezje

/-- Meji za kvadratni koren.
pomozno -/
theorem kor {l u a : ℝ} (hu : 0 < u) (h1 : l ^ 2 < a) (h2 : a < u ^ 2) : l < √a ∧ √a < u :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hu).2 h2⟩

/-- Spodnja meja za ln c iz cele potence števila e.
pomozno -/
theorem ln_sp (c : ℝ) (q a : ℕ) (hq : 0 < q) (h : (2.7182818286 : ℝ) ^ a < c ^ q) : (a : ℝ) / q < Real.log c := by
  have k : Real.exp 1 ^ a < c ^ q := lt_of_le_of_lt (pow_le_pow_left₀ (Real.exp_pos 1).le Real.exp_one_lt_d9.le a) h
  have k2 := Real.log_lt_log (pow_pos (Real.exp_pos 1) a) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [div_lt_iff₀ (by exact_mod_cast hq)]; linarith

/-- Zgornja meja za ln c iz cele potence števila e.
pomozno -/
theorem ln_zg (c : ℝ) (q b : ℕ) (hc : 0 < c) (hq : 0 < q) (h : c ^ q < (2.7182818283 : ℝ) ^ b) : Real.log c < (b : ℝ) / q := by
  have k : c ^ q < Real.exp 1 ^ b := lt_of_lt_of_le h (pow_le_pow_left₀ (by norm_num) Real.exp_one_gt_d9.le b)
  have k2 := Real.log_lt_log (pow_pos hc q) k
  rw [Real.log_pow, Real.log_pow, Real.log_exp, mul_one] at k2
  rw [lt_div_iff₀ (by exact_mod_cast hq)]; linarith

/-! ## Kvocient, konstanta in Gibbsova energija -/

/-- Izraz za kvocient oziroma konstanto: zmnožek aktivnosti na stehiometrična števila. -/
noncomputable def Kv {ι : Type} [Fintype ι] (ν a : ι → ℝ) : ℝ := ∏ i, a i ^ ν i

/-- Reakcijska Gibbsova energija: vsota νᵢ-kratnikov kemijskih potencialov μᵢ° + RT ln aᵢ. -/
noncomputable def dG {ι : Type} [Fintype ι] (R T : ℝ) (μ ν a : ι → ℝ) : ℝ := ∑ i, ν i * (μ i + R * T * Real.log (a i))

/-- Standardna reakcijska Gibbsova energija. -/
noncomputable def dG0 {ι : Type} [Fintype ι] (μ ν : ι → ℝ) : ℝ := ∑ i, ν i * μ i

/-- pomozno -/
theorem Kv_poz {ι : Type} [Fintype ι] {ν a : ι → ℝ} (ha : ∀ i, 0 < a i) : 0 < Kv ν a := Finset.prod_pos fun i _ => Real.rpow_pos_of_pos (ha i) _

/-- pomozno -/
theorem dG_eq {ι : Type} [Fintype ι] (R T : ℝ) (μ ν : ι → ℝ) {a : ι → ℝ} (ha : ∀ i, 0 < a i) : dG R T μ ν a = dG0 μ ν + R * T * Real.log (Kv ν a) := by
  unfold dG dG0 Kv
  rw [Real.log_prod (fun i _ => (Real.rpow_pos_of_pos (ha i) _).ne'), Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Real.log_rpow (ha i)]; ring

/-- pomozno -/
theorem kv4 (a b c d A B C D : ℝ) (hA : 0 < A) (hB : 0 < B) : Kv ![-a, -b, c, d] ![A, B, C, D] = C ^ c * D ^ d / (A ^ a * B ^ b) := by
  simp only [Kv, Fin.prod_univ_four, Matrix.cons_val, Real.rpow_neg hA.le, Real.rpow_neg hB.le]
  have h1 := (Real.rpow_pos_of_pos hA a).ne'
  have h2 := (Real.rpow_pos_of_pos hB b).ne'
  field_simp

/-- pomozno -/
theorem poz4 {A B C D : ℝ} (hA : 0 < A) (hB : 0 < B) (hC : 0 < C) (hD : 0 < D) : ∀ i, 0 < (![A, B, C, D] : Fin 4 → ℝ) i := by
  intro i; fin_cases i <;> assumption

/-- pomozno -/
theorem neg_l {r x : ℝ} (h : 0 < r) : r * x < 0 ↔ x < 0 := by constructor <;> intro k <;> nlinarith

/-- pomozno -/
theorem neg_d {r x : ℝ} (h : 0 < r) : x * r < 0 ↔ x < 0 := by rw [mul_comm, neg_l h]

/-- pomozno -/
theorem smer {R T Q K : ℝ} (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) (hK : 0 < K) :
    (R * T * Real.log Q - R * T * Real.log K = R * T * Real.log (Q / K)) ∧ (R * T * Real.log (Q / K) < 0 ↔ Q < K) ∧
    (0 < R * T * Real.log (Q / K) ↔ K < Q) ∧ (R * T * Real.log (Q / K) = 0 ↔ Q = K) := by
  have rt : 0 < R * T := mul_pos hR hT
  have d : Real.log (Q / K) = Real.log Q - Real.log K := Real.log_div hQ.ne' hK.ne'
  refine ⟨by rw [d]; ring, ?_, ?_, ?_⟩
  · rw [d, neg_l rt, sub_neg, Real.log_lt_log_iff hQ hK]
  · rw [d, mul_pos_iff_of_pos_left rt, sub_pos, Real.log_lt_log_iff hK hQ]
  · rw [d, mul_eq_zero, or_iff_right rt.ne', sub_eq_zero, Real.log_injOn_pos.eq_iff hQ hK]

/-- Zakon o vplivu koncentracij, izpeljan: če je K konstanta z ΔG° = −RT ln K, je zmes (s pozitivnimi aktivnostmi) v ravnotežju (ΔG = 0) natanko tedaj, ko je ta ulomek enak K.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#zakon
besedilo: »$$K_c = \frac{[\mathrm{C}]^c\,[\mathrm{D}]^d}{[\mathrm{A}]^a\,[\mathrm{B}]^b},$$« -/
theorem zakon (R T a b c d A B C D K : ℝ) (μ : Fin 4 → ℝ) (hR : 0 < R) (hT : 0 < T) (hA : 0 < A) (hB : 0 < B) (hC : 0 < C) (hD : 0 < D) (hK : 0 < K)
    (h0 : dG0 μ ![-a, -b, c, d] = -R * T * Real.log K) :
    dG R T μ ![-a, -b, c, d] ![A, B, C, D] = 0 ↔ K = C ^ c * D ^ d / (A ^ a * B ^ b) := by
  have p := poz4 hA hB hC hD
  have q := Kv_poz (ν := ![-a, -b, c, d]) p
  rw [dG_eq R T μ _ p, h0, ← kv4 a b c d A B C D hA hB, show ∀ x : ℝ, -R * T * Real.log K + x = x - R * T * Real.log K from fun x => by ring,
    (smer hR hT q hK).1, (smer hR hT q hK).2.2.2, eq_comm]

example := zakon 1 1 1 1 1 1 1 1 1 1 1 (fun _ => 0) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp [dG0])

/-- Iz kemijskih potencialov sledi ΔG = ΔG° + RT ln Q, kjer je Q zmnožek aktivnosti na stehiometrična števila (za poljubno število snovi).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#gibbs
besedilo: »Reakcijska Gibbsova energija pri dani sestavi je $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$« -/
theorem gibbs {ι : Type} [Fintype ι] (R T : ℝ) (μ ν a : ι → ℝ) (ha : ∀ i, 0 < a i) : dG R T μ ν a = dG0 μ ν + R * T * Real.log (Kv ν a) := dG_eq R T μ ν ha

example := gibbs 8.314 298 (fun _ : Fin 2 => 1) (![-1, 2]) (fun _ => 2) (fun _ => by norm_num)

/-- pomozno -/
theorem dg0_iff {G G0 R T Q K : ℝ} (hG : G = G0 + R * T * Real.log Q) (e : Q = K) : G = 0 ↔ G0 = -R * T * Real.log K := by
  subst e; rw [hG]; constructor <;> intro h <;> linarith

/-- V ravnotežju (ΔG = 0, sestava z aktivnostmi a) je ΔG° = −RT ln K za K = Q te sestave.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#dg0
besedilo: »$$\Delta_\mathrm{r}G^\circ = -RT\ln K.$$« -/
theorem dg0 {ι : Type} [Fintype ι] (R T K : ℝ) (μ ν a : ι → ℝ) (ha : ∀ i, 0 < a i) (hK : K = Kv ν a) (h : dG R T μ ν a = 0) :
    dG0 μ ν = -R * T * Real.log K := (dg0_iff (dG_eq R T μ ν ha) hK.symm).1 h

example := dg0 1 1 1 (fun _ : Fin 2 => 0) (![-1, 2]) (fun _ => 1) (fun _ => by norm_num) (by simp [Kv]) (by simp [dG])

/-- Snov z aktivnostjo 1 da v zmnožku faktor 1 (ne glede na koeficient); pri razpadu CaCO₃ (trdni snovi z aktivnostjo 1) ostane K = [CO₂].
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#heterogena
besedilo: »Čiste trdne snovi in čiste tekočine (tudi topilo voda v razredčenih raztopinah) v izrazu za $K$ **ne nastopajo**, ker je njihova aktivnost $1$. Za $\mathrm{CaCO_3(s) \rightleftharpoons CaO(s) + CO_2(g)}$ je $K_c = [\mathrm{CO_2}]$.« -/
theorem heterogena : (∀ {ι : Type} [Fintype ι] [DecidableEq ι] (ν a : ι → ℝ) (s : ι), a s = 1 → Kv ν a = ∏ i ∈ Finset.univ.erase s, a i ^ ν i) ∧
    ∀ x : ℝ, Kv ![-1, 1, 1] ![1, 1, x] = x := by
  constructor
  · intro ι _ _ ν a s h
    rw [Kv, ← Finset.mul_prod_erase _ _ (Finset.mem_univ s), h, Real.one_rpow, one_mul]
  · intro x; simp [Kv, Fin.prod_univ_three]

example := heterogena.1 (![-1, 1, 1]) (![1, 1, 2]) (0 : Fin 3) (by simp)

/-! ## Konstanta s tlaki -/

/-- pomozno -/
theorem kp_kc {RT a b c d A B C D : ℝ} (h : 0 < RT) (hA : 0 < A) (hB : 0 < B) (hC : 0 < C) (hD : 0 < D) :
    (C * RT) ^ c * (D * RT) ^ d / ((A * RT) ^ a * (B * RT) ^ b) = C ^ c * D ^ d / (A ^ a * B ^ b) * RT ^ (c + d - a - b) := by
  rw [Real.mul_rpow hC.le h.le, Real.mul_rpow hD.le h.le, Real.mul_rpow hA.le h.le, Real.mul_rpow hB.le h.le, Real.rpow_sub h, Real.rpow_sub h, Real.rpow_add h]
  have h1 := (Real.rpow_pos_of_pos h a).ne'
  have h2 := (Real.rpow_pos_of_pos h b).ne'
  have h3 := (Real.rpow_pos_of_pos hA a).ne'
  have h4 := (Real.rpow_pos_of_pos hB b).ne'
  field_simp

/-- Iz pᵢV = nᵢRT sledi pᵢ = cᵢRT, od tod K_p s parcialnimi tlaki kot K_c-jev ulomek krat (RT)^(c+d−a−b).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#kp-izpeljava
besedilo: »Za idealni plin je $p_i V = n_i RT$, torej $p_i = c_i RT$. Ko to vstavimo v $K_p$, dobimo $K_p = \dfrac{[\mathrm{C}]^c[\mathrm{D}]^d}{[\mathrm{A}]^a[\mathrm{B}]^b}\,(RT)^{c + d - a - b}$« -/
theorem kp_izpeljava (R T V a b c d A B C D : ℝ) (p n : Fin 4 → ℝ) (hR : 0 < R) (hT : 0 < T) (hV : 0 < V) (hA : 0 < A) (hB : 0 < B) (hC : 0 < C) (hD : 0 < D)
    (hp : ∀ i, p i * V = n i * R * T) (hc : ∀ i, n i / V = ![A, B, C, D] i) :
    (∀ i, p i = ![A, B, C, D] i * (R * T)) ∧ p 2 ^ c * p 3 ^ d / (p 0 ^ a * p 1 ^ b) = C ^ c * D ^ d / (A ^ a * B ^ b) * (R * T) ^ (c + d - a - b) := by
  have k (i : Fin 4) : p i = ![A, B, C, D] i * (R * T) := by
    rw [← hc, eq_comm, div_mul_eq_mul_div, div_eq_iff hV.ne', hp]; ring
  refine ⟨k, ?_⟩
  rw [k 0, k 1, k 2, k 3]
  exact kp_kc (mul_pos hR hT) hA hB hC hD

example := kp_izpeljava 1 2 1 1 1 1 1 1 1 1 1 (fun _ => 2) (fun _ => 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by intro i; fin_cases i <;> norm_num)

/-- K_p = K_c (RT)^Δn z Δn = (c + d) − (a + b).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#kp
besedilo: »$$K_p = K_c\,(RT)^{\Delta n}, \qquad \Delta n = (c + d) - (a + b),$$« -/
theorem kp (Kc Kp RT a b c d A B C D Δ : ℝ) (h : 0 < RT) (hA : 0 < A) (hB : 0 < B) (hC : 0 < C) (hD : 0 < D) (hΔ : Δ = (c + d) - (a + b))
    (hc : Kc = C ^ c * D ^ d / (A ^ a * B ^ b)) (hp : Kp = (C * RT) ^ c * (D * RT) ^ d / ((A * RT) ^ a * (B * RT) ^ b)) : Kp = Kc * RT ^ Δ := by
  rw [hp, kp_kc h hA hB hC hD, hc, hΔ, sub_sub]

example := kp 1 2 2 1 0 1 1 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek za poljubno število plinov: K_p = K_c (RT)^(Σνᵢ), obrnjena reakcija, m-kratnik in vsota.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#povzetek-k
besedilo: »$K_p = K_c\,(RT)^{\Delta n}$; obrnjena reakcija $1/K$, pomnožena z $m$: $K^m$, vsota reakcij: $K_1K_2$.« -/
theorem povzetek_k {ι : Type} [Fintype ι] (ν ν' c : ι → ℝ) (RT m : ℝ) (h : 0 < RT) (hc : ∀ i, 0 < c i) :
    Kv ν (fun i => c i * RT) = Kv ν c * RT ^ (∑ i, ν i) ∧ Kv (-ν) c = 1 / Kv ν c ∧ Kv (m • ν) c = Kv ν c ^ m ∧ Kv (ν + ν') c = Kv ν c * Kv ν' c := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> unfold Kv
  · rw [Real.rpow_sum_of_pos h, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun i _ => Real.mul_rpow (hc i).le h.le
  · rw [one_div, ← Finset.prod_inv_distrib]
    exact Finset.prod_congr rfl fun i _ => Real.rpow_neg (hc i).le _
  · rw [← Real.finsetProd_rpow _ _ (fun i _ => (Real.rpow_pos_of_pos (hc i) _).le)]
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [← Real.rpow_mul (hc i).le, Pi.smul_apply, smul_eq_mul, mul_comm]
  · rw [← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun i _ => Real.rpow_add (hc i) _ _

example := povzetek_k (![-1, 2]) (![1, 0]) (fun _ => 2) 3 2 (by norm_num) (fun _ => by norm_num)

/-- Zapis z ločenima zmnožkoma: produkti v števcu, reaktanti v imenovalcu; čista trdna snov ali tekočina (aktivnost 1) med reaktanti ali produkti ne spremeni ničesar.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#povzetek-zmnozek
besedilo: »$K_c = \prod[\text{produkti}]^{\nu} / \prod[\text{reaktanti}]^{\nu}$ z ravnotežnimi koncentracijami; trdnih snovi in čistih tekočin ne pišemo.« -/
theorem povzetek_zmnozek {ι κ : Type} [Fintype ι] [Fintype κ] (r a : ι → ℝ) (p b : κ → ℝ) (ha : ∀ i, 0 < a i) :
    Kv (Sum.elim (-r) p) (Sum.elim a b) = (∏ j, b j ^ p j) / ∏ i, a i ^ r i ∧
    ∀ s : ℝ, Kv (Sum.elim (Sum.elim (-r) p) (fun _ : Unit => s)) (Sum.elim (Sum.elim a b) (fun _ => 1)) = Kv (Sum.elim (-r) p) (Sum.elim a b) := by
  constructor
  · simp only [Kv, Fintype.prod_sum_type, Sum.elim_inl, Sum.elim_inr, Pi.neg_apply]
    rw [Finset.prod_congr rfl (fun i _ => Real.rpow_neg (ha i).le (r i)), Finset.prod_inv_distrib, div_eq_mul_inv, mul_comm]
  · intro s
    simp [Kv, Fintype.prod_sum_type]

example := povzetek_zmnozek (fun _ : Unit => 1) (fun _ => 2) (fun _ : Unit => 2) (fun _ => 3) (fun _ => by norm_num)

/-- Izpeljava zveze iz enačbe idealnega plina za poljubno število plinov.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#znam-kp
besedilo: »izpeljavo $K_p = K_c(RT)^{\Delta n}$ iz enačbe idealnega plina;« -/
theorem znam_kp {ι : Type} [Fintype ι] (ν p n : ι → ℝ) (R T V : ℝ) (hR : 0 < R) (hT : 0 < T) (hV : 0 < V) (hn : ∀ i, 0 < n i) (hp : ∀ i, p i * V = n i * R * T) :
    Kv ν p = Kv ν (fun i => n i / V) * (R * T) ^ (∑ i, ν i) := by
  have : p = fun i => n i / V * (R * T) := by
    funext i; rw [div_mul_eq_mul_div, eq_div_iff hV.ne', hp]; ring
  rw [this]
  exact (povzetek_k ν ν (fun i => n i / V) (R * T) 1 (mul_pos hR hT) (fun i => div_pos (hn i) hV)).1

example := znam_kp (![-1, 2]) (fun _ => 2) (fun _ => 1) 1 2 1 (by norm_num) (by norm_num) (by norm_num) (fun _ => by norm_num) (fun _ => by norm_num)

/-- Plinska konstanta v drugih enotah: 8,314 J/(mol K) = 8,314 Pa·m³/(mol K); 1 bar = 10⁵ Pa, 1 L = 10⁻³ m³, zato je številka v L·bar enaka 0,083 14.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#r-bar
besedilo: »Če so tlaki v barih in koncentracije v $\mathrm{mol/L}$, je $R = 0{,}083\,14\,\mathrm{L\,bar\,mol^{-1}\,K^{-1}}$« -/
theorem r_bar (pbar Vl n T : ℝ) : pbar * 10 ^ 5 * (Vl / 10 ^ 3) = n * 8.314 * T ↔ pbar * Vl = n * 0.08314 * T := by
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-! ## Računanje s konstantami -/

/-- Obrnjena reakcija ima nasprotna stehiometrična števila in obratno vrednost konstante.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#obrnjena
besedilo: »obrnjena reakcija: $K' = 1/K$« -/
theorem obrnjena {ι : Type} [Fintype ι] (ν c : ι → ℝ) (hc : ∀ i, 0 < c i) : Kv (-ν) c = 1 / Kv ν c := (povzetek_k ν ν c 1 1 one_pos hc).2.1

example := obrnjena (![-1, 2]) (fun _ => 2) (fun _ => by norm_num)

/-- Enačba, pomnožena z m, ima konstanto Kᵐ; pri m = ½ je to √K.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#pomnozena
besedilo: »enačba, pomnožena z $m$: $K' = K^m$ (npr. z $\tfrac12$ dobimo $\sqrt K$),« -/
theorem pomnozena {ι : Type} [Fintype ι] (ν c : ι → ℝ) (m : ℝ) (hc : ∀ i, 0 < c i) : Kv (m • ν) c = Kv ν c ^ m ∧ Kv ((1 / 2 : ℝ) • ν) c = √(Kv ν c) :=
  ⟨(povzetek_k ν ν c 1 m one_pos hc).2.2.1, by rw [(povzetek_k ν ν c 1 (1 / 2) one_pos hc).2.2.1, Real.sqrt_eq_rpow]⟩

example := pomnozena (![-1, 2]) (fun _ => 2) 3 (fun _ => by norm_num)

/-- Vsota reakcij: stehiometrična števila se seštejejo, konstanti zmnožita.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#vsota
besedilo: »vsota dveh reakcij: $K = K_1 \cdot K_2$« -/
theorem vsota {ι : Type} [Fintype ι] (ν ν' c : ι → ℝ) (hc : ∀ i, 0 < c i) : Kv (ν + ν') c = Kv ν c * Kv ν' c := (povzetek_k ν ν' c 1 1 one_pos hc).2.2.2

example := vsota (![-1, 1, 0]) (![0, -1, 1]) (fun _ => 2) (fun _ => by norm_num)

/-- Ista pravila z ulomki (obrat, m-kratnik, vsota A ⇌ B, B ⇌ C z vmesno snovjo B, ki se okrajša) in iz ΔG° = −RT ln K, ker se ΔG° pri obratu, množenju in seštevanju
obnaša linearno.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#utemeljitev
besedilo: »Utemeljitev: pri obratu zamenjata števec in imenovalec; pri množenju z $m$ se vsak eksponent pomnoži z $m$; pri seštevanju zmnožimo izraza in koncentracije vmesnih snovi se okrajšajo. Enako sledi iz $\Delta_\mathrm{r}G^\circ = -RT\ln K$, ker se Gibbsove energije seštevajo.« -/
theorem utemeljitev (A B C x y m R T K₁ K₂ K₃ G₁ G₂ : ℝ) (hA : 0 < A) (hB : 0 < B) (hC : 0 < C) (hR : 0 < R) (hT : 0 < T) (h1 : 0 < K₁) (h2 : 0 < K₂) (h3 : 0 < K₃)
    (e1 : G₁ = -R * T * Real.log K₁) (e2 : G₂ = -R * T * Real.log K₂) :
    A ^ x / B ^ y = 1 / (B ^ y / A ^ x) ∧ B ^ (m * y) / A ^ (m * x) = (B ^ y / A ^ x) ^ m ∧ B ^ y / A ^ x * (C / B ^ y) = C / A ^ x ∧
    (-G₁ = -R * T * Real.log K₃ ↔ K₃ = 1 / K₁) ∧ (m * G₁ = -R * T * Real.log K₃ ↔ K₃ = K₁ ^ m) ∧ (G₁ + G₂ = -R * T * Real.log K₃ ↔ K₃ = K₁ * K₂) := by
  have rt : R * T ≠ 0 := (mul_pos hR hT).ne'
  have pA := Real.rpow_pos_of_pos hA x
  have pB := Real.rpow_pos_of_pos hB y
  have k (z : ℝ) (hz : 0 < z) (G : ℝ) (hG : G = -R * T * Real.log z) : G = -R * T * Real.log K₃ ↔ K₃ = z := by
    rw [hG, neg_mul, neg_mul, neg_mul, neg_inj, mul_right_inj' rt, Real.log_injOn_pos.eq_iff hz h3, eq_comm]
  refine ⟨by field_simp, ?_, by field_simp, k _ (by positivity) _ ?_, k _ (by positivity) _ ?_, k _ (by positivity) _ ?_⟩
  · rw [Real.div_rpow pB.le pA.le, ← Real.rpow_mul hB.le, ← Real.rpow_mul hA.le, mul_comm y, mul_comm x]
  · rw [one_div, Real.log_inv, e1]; ring
  · rw [Real.log_rpow h1, e1]; ring
  · rw [Real.log_mul h1.ne' h2.ne', e1, e2]; ring

example := utemeljitev 1 2 3 1 2 (1 / 2) 1 1 1 1 1 0 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp) (by simp)

/-- A ⇌ B s K = 4,0·10²: obrnjena konstanta 1/400 = 2,5·10⁻³. Vsaka konstanta (pozitivne aktivnosti) je pozitivna.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#kviz-obrnjena
besedilo: »Za obrnjeno reakcijo je $K' = 1/K = 1/400 = 2{,}5 \cdot 10^{-3}$. Konstanta ravnotežja ni nikoli negativna.« -/
theorem kviz_obrnjena : (∀ A B : ℝ, 0 < A → 0 < B → Kv ![-1, 1] ![A, B] = 4.0e2 → Kv ![1, -1] ![A, B] = 1 / 400 ∧ (1 / 400 : ℝ) = 2.5e-3) ∧
    ∀ {ι : Type} [Fintype ι] (ν a : ι → ℝ), (∀ i, 0 < a i) → 0 < Kv ν a := by
  refine ⟨fun A B hA hB h => ⟨?_, by norm_num⟩, fun ν a => Kv_poz⟩
  have e : (![1, -1] : Fin 2 → ℝ) = -![-1, 1] := by ext i; fin_cases i <;> simp
  rw [e, obrnjena _ _ (by intro i; fin_cases i <;> assumption), h]; norm_num

example := kviz_obrnjena.1 1 400 (by norm_num) (by norm_num) (by norm_num [Kv, Fin.prod_univ_two])
example := kviz_obrnjena.2 (![-1, 2]) (fun _ => 2) (fun _ => by norm_num)

/-! ## Smer reakcije -/

/-- pomozno -/
theorem smer_dG {ι : Type} [Fintype ι] {R T K : ℝ} {μ ν a : ι → ℝ} (hR : 0 < R) (hT : 0 < T) (ha : ∀ i, 0 < a i) (hK : 0 < K) (h0 : dG0 μ ν = -R * T * Real.log K) :
    dG R T μ ν a = R * T * Real.log (Kv ν a / K) ∧ (dG R T μ ν a < 0 ↔ Kv ν a < K) ∧ (0 < dG R T μ ν a ↔ K < Kv ν a) ∧ (dG R T μ ν a = 0 ↔ Kv ν a = K) := by
  have s := smer hR hT (Kv_poz (ν := ν) ha) hK
  have e : dG R T μ ν a = R * T * Real.log (Kv ν a / K) := by rw [dG_eq R T μ ν ha, h0, ← s.1]; ring
  exact ⟨e, by rw [e]; exact s.2.1, by rw [e]; exact s.2.2.1, by rw [e]; exact s.2.2.2⟩

/-- Pri Q < K je ΔG < 0: spontana je reakcija v desno (velja tudi obratno).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#q-manj
besedilo: »$Q < K$ (levo od oznake): produktov je premalo, reakcija teče v desno (nastajajo produkti),« -/
theorem q_manj {ι : Type} [Fintype ι] (R T K : ℝ) (μ ν a : ι → ℝ) (hR : 0 < R) (hT : 0 < T) (ha : ∀ i, 0 < a i) (hK : 0 < K)
    (h0 : dG0 μ ν = -R * T * Real.log K) : Kv ν a < K ↔ dG R T μ ν a < 0 := (smer_dG hR hT ha hK h0).2.1.symm

example := q_manj 1 1 1 (fun _ : Fin 2 => 0) (![-1, 2]) (fun _ => 1 / 2) (by norm_num) (by norm_num) (fun _ => by norm_num) (by norm_num) (by simp [dG0])

/-- Pri Q > K je ΔG > 0, za obrnjeno reakcijo (nasprotna stehiometrična števila) pa ΔG < 0: reakcija teče v levo.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#q-vec
besedilo: »$Q > K$ (desno od oznake): produktov je preveč, reakcija teče v levo,« -/
theorem q_vec {ι : Type} [Fintype ι] (R T K : ℝ) (μ ν a : ι → ℝ) (hR : 0 < R) (hT : 0 < T) (ha : ∀ i, 0 < a i) (hK : 0 < K)
    (h0 : dG0 μ ν = -R * T * Real.log K) : (K < Kv ν a ↔ 0 < dG R T μ ν a) ∧ (K < Kv ν a ↔ dG R T μ (-ν) a < 0) := by
  have s := (smer_dG hR hT ha hK h0).2.2.1.symm
  refine ⟨s, s.trans ?_⟩
  have : dG R T μ (-ν) a = -dG R T μ ν a := by simp [dG, Finset.sum_neg_distrib]
  rw [this, neg_lt_zero]

example := q_vec 1 1 1 (fun _ : Fin 2 => 0) (![-1, 2]) (fun _ => 2) (by norm_num) (by norm_num) (fun _ => by norm_num) (by norm_num) (by simp [dG0])

/-- Q = K natanko v ravnotežju (ΔG = 0).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#q-enako
besedilo: »$Q = K$: sistem je v ravnotežju.« -/
theorem q_enako {ι : Type} [Fintype ι] (R T K : ℝ) (μ ν a : ι → ℝ) (hR : 0 < R) (hT : 0 < T) (ha : ∀ i, 0 < a i) (hK : 0 < K)
    (h0 : dG0 μ ν = -R * T * Real.log K) : Kv ν a = K ↔ dG R T μ ν a = 0 := (smer_dG hR hT ha hK h0).2.2.2.symm

example := q_enako 1 1 1 (fun _ : Fin 2 => 0) (![-1, 2]) (fun _ => 1) (by norm_num) (by norm_num) (fun _ => by norm_num) (by norm_num) (by simp [dG0])

/-- Vse tri možnosti skupaj.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#povzetek-q
besedilo: »$Q < K$: v desno, $Q > K$: v levo, $Q = K$: ravnotežje.« -/
theorem povzetek_q {ι : Type} [Fintype ι] (R T K : ℝ) (μ ν a : ι → ℝ) (hR : 0 < R) (hT : 0 < T) (ha : ∀ i, 0 < a i) (hK : 0 < K)
    (h0 : dG0 μ ν = -R * T * Real.log K) : (Kv ν a < K ↔ dG R T μ ν a < 0) ∧ (K < Kv ν a ↔ 0 < dG R T μ ν a) ∧ (Kv ν a = K ↔ dG R T μ ν a = 0) :=
  have s := smer_dG hR hT ha hK h0
  ⟨s.2.1.symm, s.2.2.1.symm, s.2.2.2.symm⟩

example := povzetek_q 1 1 1 (fun _ : Fin 2 => 0) (![-1, 2]) (fun _ => 1) (by norm_num) (by norm_num) (fun _ => by norm_num) (by norm_num) (by simp [dG0])

/-- V desno teče (ΔG < 0) natanko pri Q < K, ne pri Q > K.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#kviz-obrnil
besedilo: »v desno teče pri $Q < K$« -/
theorem kviz_obrnil {ι : Type} [Fintype ι] (R T K : ℝ) (μ ν a : ι → ℝ) (hR : 0 < R) (hT : 0 < T) (ha : ∀ i, 0 < a i) (hK : 0 < K)
    (h0 : dG0 μ ν = -R * T * Real.log K) : (dG R T μ ν a < 0 ↔ Kv ν a < K) ∧ (K < Kv ν a → ¬ dG R T μ ν a < 0) :=
  have s := smer_dG hR hT ha hK h0
  ⟨s.2.1, fun h => not_lt.2 (s.2.2.1.2 h).le⟩

example := (kviz_obrnil 1 1 1 (fun _ : Fin 2 => 0) (![-1, 2]) (fun _ => 2) (by norm_num) (by norm_num) (fun _ => by norm_num) (by norm_num) (by simp [dG0])).2
  (by norm_num [Kv, Fin.prod_univ_two])

/-- Ravnotežje je samo pri Q = K; pri Q > K zmes ni v ravnotežju.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#kviz-ravnotezje
besedilo: »Ravnotežje velja le pri $Q = K$« -/
theorem kviz_ravnotezje {ι : Type} [Fintype ι] (R T K : ℝ) (μ ν a : ι → ℝ) (hR : 0 < R) (hT : 0 < T) (ha : ∀ i, 0 < a i) (hK : 0 < K)
    (h0 : dG0 μ ν = -R * T * Real.log K) : (dG R T μ ν a = 0 ↔ Kv ν a = K) ∧ (K < Kv ν a → dG R T μ ν a ≠ 0) :=
  have s := smer_dG hR hT ha hK h0
  ⟨s.2.2.2, fun h => (s.2.2.1.2 h).ne'⟩

example := (kviz_ravnotezje 1 1 1 (fun _ : Fin 2 => 0) (![-1, 2]) (fun _ => 2) (by norm_num) (by norm_num) (fun _ => by norm_num) (by norm_num) (by simp [dG0])).2
  (by norm_num [Kv, Fin.prod_univ_two])

/-- Pri Q > K je ΔG > 0 (v levo). Ko se v reakciji A ⇌ B pretvarja produkt v reaktant (premik t), Q strogo pada in pri natanko enem t doseže K.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#kviz-prevec
besedilo: »Pri $Q > K$ je produktov preveč glede na ravnotežje, zato se del produktov pretvori nazaj v reaktante, dokler ni $Q = K$.« -/
theorem kviz_prevec (R T K A B : ℝ) (hR : 0 < R) (hT : 0 < T) (hK : 0 < K) (hA : 0 < A) (hB : 0 < B) (h : K < B / A) :
    0 < R * T * Real.log (B / A / K) ∧ (∀ s t : ℝ, 0 ≤ s → s < t → t < B → (B - t) / (A + t) < (B - s) / (A + s)) ∧
    ∃! t : ℝ, 0 < t ∧ t < B ∧ (B - t) / (A + t) = K := by
  refine ⟨(smer hR hT (div_pos hB hA) hK).2.2.1.2 h, fun s t s0 st tB => ?_, (B - K * A) / (1 + K), ⟨?_, ?_, ?_⟩, ?_⟩
  · rw [div_lt_div_iff₀ (by linarith) (by linarith)]; nlinarith
  · rw [lt_div_iff₀ hA] at h; exact div_pos (by linarith) (by linarith)
  · rw [div_lt_iff₀ (by linarith)]; nlinarith [mul_pos hK hA, mul_pos hK hB]
  · have : A + (B - K * A) / (1 + K) = (A + B) / (1 + K) := by field_simp; ring
    rw [this]; field_simp; ring
  · rintro t ⟨t0, tB, e⟩
    rw [div_eq_iff (by linarith)] at e
    rw [eq_div_iff (by linarith)]; linarith

example := kviz_prevec 1 1 1 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razpadla množina x je med 0 in začetno množino, zato je stopnja disociacije med 0 in 1 (0 brez razpada, 1 pri popolnem razpadu).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#stopnja
besedilo: »**Stopnja disociacije** $\alpha$ je razmerje med razpadlo in začetno množino snovi ($0 \le \alpha \le 1$)« -/
theorem stopnja (n₀ n x α : ℝ) (h0 : 0 < n₀) (hn : 0 ≤ n) (hx : 0 ≤ x) (e : n + x = n₀) (hα : α = x / n₀) : 0 ≤ α ∧ α ≤ 1 ∧ (α = 0 ↔ x = 0) ∧ (α = 1 ↔ n = 0) := by
  subst hα
  refine ⟨by positivity, (div_le_one h0).2 (by linarith), by rw [div_eq_zero_iff, or_iff_left h0.ne'], ?_⟩
  rw [div_eq_one_iff_eq h0.ne']; constructor <;> intro h <;> linarith

example := stopnja 4 3 1 (1 / 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-! ## Vpliv prostornine -/

/-- Ko se vse koncentracije pomnožijo s faktorjem s, se kvocient pomnoži s s^Δn.
pomozno -/
theorem Kv_stisk {ι : Type} [Fintype ι] {ν c : ι → ℝ} {s : ℝ} (hs : 0 < s) (hc : ∀ i, 0 < c i) : Kv ν (fun i => c i * s) = Kv ν c * s ^ (∑ i, ν i) :=
  (povzetek_k ν ν c s 1 hs hc).1

/-- Ravnotežno zmes (Q = K) stisnemo, vse koncentracije se povečajo s-krat (s > 1), K pa ostane. Potem je Q > K (v levo) natanko pri Δn > 0, Q < K (v desno) natanko pri Δn < 0,
vedno torej k manj molekulam plina; pri Δn = 0 ostane Q = K.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#stiskanje
besedilo: »na stran z **manj molekulami plina**; pri $\Delta n = 0$ brez vpliva« -/
theorem stiskanje {ι : Type} [Fintype ι] (ν c : ι → ℝ) (K s : ℝ) (hs : 1 < s) (hc : ∀ i, 0 < c i) (hK : Kv ν c = K) :
    (K < Kv ν (fun i => c i * s) ↔ 0 < ∑ i, ν i) ∧ (Kv ν (fun i => c i * s) < K ↔ ∑ i, ν i < 0) ∧ (Kv ν (fun i => c i * s) = K ↔ ∑ i, ν i = 0) := by
  have p : 0 < K := hK ▸ Kv_poz hc
  have s0 : 0 < s := by linarith
  rw [Kv_stisk s0 hc, hK]
  have a1 : (1 < s ^ (∑ i, ν i) ↔ 0 < ∑ i, ν i) := by rw [Real.one_lt_rpow_iff_of_pos s0]; constructor <;> intro h <;> [(rcases h with h | h <;> linarith); exact Or.inl ⟨hs, h⟩]
  have a2 : (s ^ (∑ i, ν i) < 1 ↔ ∑ i, ν i < 0) := by rw [Real.rpow_lt_one_iff_of_pos s0]; constructor <;> intro h <;> [(rcases h with h | h <;> linarith); exact Or.inl ⟨hs, h⟩]
  have b1 : (K < K * s ^ (∑ i, ν i) ↔ 1 < s ^ (∑ i, ν i)) := by constructor <;> intro h <;> nlinarith
  have b2 : (K * s ^ (∑ i, ν i) < K ↔ s ^ (∑ i, ν i) < 1) := by constructor <;> intro h <;> nlinarith
  refine ⟨b1.trans a1, b2.trans a2, fun h => ?_, fun h => by rw [h, Real.rpow_zero, mul_one]⟩
  rcases lt_trichotomy (∑ i, ν i) 0 with k | k | k
  · linarith [(b2.trans a2).2 k]
  · exact k
  · linarith [(b1.trans a1).2 k]

example := stiskanje (![-1, 2]) (fun _ => 1) 1 2 (by norm_num) (fun _ => by norm_num) (by simp [Kv])

/-- Elementi v reakcijah lekcije. -/
inductive El | C | O | N | H
  deriving DecidableEq

/-- Razlika plinastih molekul: seštejemo stehiometrična števila le pri plinih (`true`). -/
def deltaN (r : List (ℤ × Bool)) : ℤ := (r.map fun p => if p.2 then p.1 else 0).sum

/-- Ohranitev atomov C in O da pri C(s) + x CO₂(g) ⇌ y CO(g) koeficienta x = 1, y = 2; trdnega ogljika ne štejemo, zato je Δn = 1.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#delta-ogljik
besedilo: »V reakciji $\mathrm{C(s) + CO_2(g) \rightleftharpoons 2\,CO(g)}$ je $\Delta n = 2 - 1 = 1$« -/
theorem delta_ogljik (x y : ℤ) (hC : 1 + x = y) (hO : 2 * x = y) : x = 1 ∧ y = 2 ∧ deltaN [(-1, false), (-x, true), (y, true)] = 2 - 1 ∧
    deltaN [(-1, false), (-x, true), (y, true)] = 1 := by
  have a : x = 1 := by omega
  have b : y = 2 := by omega
  subst a b; exact ⟨rfl, rfl, by decide, by decide⟩

example := delta_ogljik 1 2 (by norm_num) (by norm_num)

/-- N₂ + x H₂ ⇌ y NH₃: ohranitev atomov da x = 3, y = 2, zato je Δn = −2 (štiri molekule plina v dve).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#delta-amoniak
besedilo: »in zmanjša število molekul plina ($\Delta n = -2$)« -/
theorem delta_amoniak (x y : ℤ) (hN : 2 * 1 = y) (hH : 2 * x = 3 * y) : x = 3 ∧ y = 2 ∧ deltaN [(-1, true), (-x, true), (y, true)] = -2 ∧ y < 1 + x := by
  have b : y = 2 := by omega
  have a : x = 3 := by omega
  subst a b; exact ⟨rfl, rfl, by decide, by decide⟩

example := delta_amoniak 3 2 (by norm_num) (by norm_num)

/-! ## Vpliv temperature -/

/-- pomozno -/
theorem lnk {R T H S K : ℝ} (hR : 0 < R) (hT : 0 < T) : -R * T * Real.log K = H - T * S ↔ Real.log K = -(H / (R * T)) + S / R := by
  have : -(H / (R * T)) + S / R = (H - T * S) / (-R * T) := by field_simp; ring
  rw [this, eq_div_iff (by nlinarith [mul_pos hR hT])]; constructor <;> intro h <;> linarith

/-- pomozno -/
theorem hoff {R T₁ T₂ H S K₁ K₂ : ℝ} (hR : 0 < R) (h1 : 0 < T₁) (h2 : 0 < T₂) (k1 : 0 < K₁) (k2 : 0 < K₂) (e1 : -R * T₁ * Real.log K₁ = H - T₁ * S)
    (e2 : -R * T₂ * Real.log K₂ = H - T₂ * S) : Real.log (K₂ / K₁) = -(H / R) * (1 / T₂ - 1 / T₁) := by
  rw [Real.log_div k2.ne' k1.ne', (lnk hR h1).1 e1, (lnk hR h2).1 e2]; field_simp; ring

/-- Iz ΔG° = ΔH° − TΔS° in ΔG° = −RT ln K dobimo ln K (enakovredno).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#ln-k
besedilo: »iz $-RT\ln K = \Delta_\mathrm{r}H^\circ - T\Delta_\mathrm{r}S^\circ$ sledi $\ln K = -\frac{\Delta_\mathrm{r}H^\circ}{RT} + \frac{\Delta_\mathrm{r}S^\circ}{R}$« -/
theorem ln_k (R T H S K : ℝ) (hR : 0 < R) (hT : 0 < T) : -R * T * Real.log K = H - T * S ↔ Real.log K = -(H / (R * T)) + S / R := lnk hR hT

example := ln_k 1 1 0 0 1 (by norm_num) (by norm_num)

/-- Van 't Hoffova enačba iz obeh enačb za ln K pri stalnih ΔH° in ΔS°.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#van-t-hoff
besedilo: »$$\ln\frac{K_2}{K_1} = -\frac{\Delta_\mathrm{r}H^\circ}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right).$$« -/
theorem van_t_hoff (R T₁ T₂ H S K₁ K₂ : ℝ) (hR : 0 < R) (h1 : 0 < T₁) (h2 : 0 < T₂) (k1 : 0 < K₁) (k2 : 0 < K₂) (e1 : -R * T₁ * Real.log K₁ = H - T₁ * S)
    (e2 : -R * T₂ * Real.log K₂ = H - T₂ * S) : Real.log (K₂ / K₁) = -(H / R) * (1 / T₂ - 1 / T₁) := hoff hR h1 h2 k1 k2 e1 e2

/-- Zgled konstant z ΔS° = 0, R = 1, ΔH° = H.
pomozno -/
theorem zg (H T : ℝ) (hT : 0 < T) : -1 * T * Real.log (Real.exp (-H / T)) = H - T * 0 := by rw [Real.log_exp]; field_simp; ring

example := van_t_hoff 1 1 2 3 0 (Real.exp (-3 / 1)) (Real.exp (-3 / 2)) (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos _) (Real.exp_pos _) (zg 3 1 (by norm_num)) (zg 3 2 (by norm_num))

/-- pomozno -/
theorem hoff_smer {R T₁ T₂ H K₁ K₂ : ℝ} (hR : 0 < R) (h1 : 0 < T₁) (h2 : T₁ < T₂) (k1 : 0 < K₁) (k2 : 0 < K₂)
    (e : Real.log (K₂ / K₁) = -(H / R) * (1 / T₂ - 1 / T₁)) : 1 / T₂ - 1 / T₁ < 0 ∧ (H < 0 ↔ K₂ < K₁) ∧ (0 < H ↔ K₁ < K₂) ∧
    (H < 0 ↔ -(H / R) * (1 / T₂ - 1 / T₁) < 0) ∧ (0 < H ↔ 0 < -(H / R) * (1 / T₂ - 1 / T₁)) := by
  have d : 1 / T₂ - 1 / T₁ < 0 := by linarith [one_div_lt_one_div_of_lt h1 h2]
  have s : -(H / R) * (1 / T₂ - 1 / T₁) = H * ((1 / T₁ - 1 / T₂) / R) := by ring
  have p : 0 < (1 / T₁ - 1 / T₂) / R := div_pos (by linarith) hR
  have a1 : H < 0 ↔ -(H / R) * (1 / T₂ - 1 / T₁) < 0 := by rw [s, neg_d p]
  have a2 : 0 < H ↔ 0 < -(H / R) * (1 / T₂ - 1 / T₁) := by rw [s, mul_pos_iff_of_pos_right p]
  have l : Real.log (K₂ / K₁) = Real.log K₂ - Real.log K₁ := Real.log_div k2.ne' k1.ne'
  refine ⟨d, ?_, ?_, a1, a2⟩
  · rw [a1, ← e, l, sub_neg, Real.log_lt_log_iff k2 k1]
  · rw [a2, ← e, l, sub_pos, Real.log_lt_log_iff k1 k2]

/-- pomozno -/
theorem zgH (H T₁ T₂ : ℝ) : Real.log (Real.exp (-(H / 1) * (1 / T₂ - 1 / T₁)) / 1) = -(H / 1) * (1 / T₂ - 1 / T₁) := by rw [div_one, Real.log_exp]

/-- Pri eksotermni reakciji in višji temperaturi je desna stran van 't Hoffove enačbe negativna in K₂ < K₁.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#eksotermna
besedilo: »Pri $\Delta_\mathrm{r}H^\circ < 0$ in $T_2 > T_1$ je desna stran negativna, zato $K_2 < K_1$.« -/
theorem eksotermna (R T₁ T₂ H K₁ K₂ : ℝ) (hR : 0 < R) (h1 : 0 < T₁) (h2 : T₁ < T₂) (k1 : 0 < K₁) (k2 : 0 < K₂) (hH : H < 0)
    (e : Real.log (K₂ / K₁) = -(H / R) * (1 / T₂ - 1 / T₁)) : -(H / R) * (1 / T₂ - 1 / T₁) < 0 ∧ K₂ < K₁ :=
  have s := hoff_smer hR h1 h2 k1 k2 e
  ⟨s.2.2.2.1.1 hH, s.2.1.1 hH⟩

example := eksotermna 1 1 2 (-3) 1 (Real.exp (-(-3 / 1) * (1 / 2 - 1 / 1))) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos _) (by norm_num) (zgH (-3) 1 2)

/-- Vrstica preglednice: zmes v ravnotežju pri T₁ (Q = K₁) po segrevanju ni več v ravnotežju, ker je K₂ < K₁: ΔG = RT₂ ln(Q/K₂) > 0, premik v levo.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#tabela-eksotermna
besedilo: »višja temperatura, **eksotermna** reakcija ($\Delta H < 0$) | v levo | se zmanjša« -/
theorem tabela_eksotermna (R T₁ T₂ H K₁ K₂ Q : ℝ) (hR : 0 < R) (h1 : 0 < T₁) (h2 : T₁ < T₂) (k1 : 0 < K₁) (k2 : 0 < K₂) (hH : H < 0) (hQ : Q = K₁)
    (e : Real.log (K₂ / K₁) = -(H / R) * (1 / T₂ - 1 / T₁)) : K₂ < K₁ ∧ 0 < R * T₂ * Real.log (Q / K₂) := by
  have s := (hoff_smer hR h1 h2 k1 k2 e).2.1.1 hH
  exact ⟨s, (smer hR (h1.trans h2) (hQ ▸ k1) k2).2.2.1.2 (hQ ▸ s)⟩

example := tabela_eksotermna 1 1 2 (-3) 1 (Real.exp (-(-3 / 1) * (1 / 2 - 1 / 1))) 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos _) (by norm_num) rfl (zgH (-3) 1 2)

/-- Povzetek: ΔG° = −RT ln K iz ravnotežnega pogoja ΔG = 0 in van 't Hoffova enačba.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#povzetek-g
besedilo: »$\Delta_\mathrm{r}G^\circ = -RT\ln K$; van 't Hoff: $\ln\frac{K_2}{K_1} = -\frac{\Delta_\mathrm{r}H^\circ}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$.« -/
theorem povzetek_g (R T₁ T₂ H S K₁ K₂ G₁ G₂ : ℝ) (hR : 0 < R) (h1 : 0 < T₁) (h2 : 0 < T₂) (k1 : 0 < K₁) (k2 : 0 < K₂) (r1 : 0 = G₁ + R * T₁ * Real.log K₁)
    (r2 : 0 = G₂ + R * T₂ * Real.log K₂) (e1 : G₁ = H - T₁ * S) (e2 : G₂ = H - T₂ * S) :
    G₁ = -R * T₁ * Real.log K₁ ∧ Real.log (K₂ / K₁) = -(H / R) * (1 / T₂ - 1 / T₁) :=
  ⟨by linarith, hoff hR h1 h2 k1 k2 (S := S) (by linarith) (by linarith)⟩

example := povzetek_g 1 1 2 3 0 (Real.exp (-3 / 1)) (Real.exp (-3 / 2)) 3 3 (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos _) (Real.exp_pos _)
  (by rw [Real.log_exp]; norm_num) (by rw [Real.log_exp]; norm_num) (by norm_num) (by norm_num)

/-- ln K kot funkcija spremenljivke u = 1/T je linearna z naklonom −ΔH°/R in odsekom ΔS°/R.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#graf-ln-k
besedilo: »Iz $\ln K = -\frac{\Delta_\mathrm{r}H^\circ}{RT} + \frac{\Delta_\mathrm{r}S^\circ}{R}$ sledi, da je graf premica z naklonom $-\Delta_\mathrm{r}H^\circ/R$« -/
theorem graf_ln_k (R H S : ℝ) (hR : 0 < R) (K : ℝ → ℝ) (e : ∀ T > 0, Real.log (K T) = -(H / (R * T)) + S / R) :
    (∀ T > 0, Real.log (K T) = -H / R * (1 / T) + S / R) ∧
    ∀ T₁ > 0, ∀ T₂ > 0, T₁ ≠ T₂ → (Real.log (K T₂) - Real.log (K T₁)) / (1 / T₂ - 1 / T₁) = -H / R := by
  have a (T : ℝ) (hT : T > 0) : Real.log (K T) = -H / R * (1 / T) + S / R := by rw [e T hT]; field_simp
  refine ⟨a, fun T₁ h1 T₂ h2 ne => ?_⟩
  have : 1 / T₂ - 1 / T₁ ≠ 0 := fun h => ne (by have := sub_eq_zero.1 h; field_simp at this; linarith)
  rw [a _ h1, a _ h2, div_eq_iff this]; ring

example := (graf_ln_k 1 3 0 (by norm_num) (fun T => Real.exp (-(3 / (1 * T)) + 0 / 1)) (fun T _ => Real.log_exp _)).2 1 (by norm_num) 2 (by norm_num) (by norm_num)

/-! ## Izpeljave iz Naloge 2 in kinetični pogled -/

/-- Ravnotežni pogoj ΔG = 0 pri Q = K da ΔG° = −RT ln K.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n2-ravnotezje
besedilo: »V ravnotežju je $\Delta_\mathrm{r}G = 0$ in $Q = K$: $0 = \Delta_\mathrm{r}G^\circ + RT\ln K$, torej $\Delta_\mathrm{r}G^\circ = -RT\ln K$.« -/
theorem n2_ravnotezje (G G0 R T Q K : ℝ) (hG : G = G0 + R * T * Real.log Q) (h : G = 0) (hQ : Q = K) : 0 = G0 + R * T * Real.log K ∧ G0 = -R * T * Real.log K := by
  subst hQ; exact ⟨by linarith, by linarith⟩

example := n2_ravnotezje 0 0 1 1 1 1 (by simp) rfl rfl

/-- ΔG = RT ln(Q/K) in predznak v odvisnosti od Q in K; pri Q > K ima obratna reakcija negativno ΔG.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n2-smer
besedilo: »Vstavimo nazaj: $\Delta_\mathrm{r}G = RT\ln Q - RT\ln K = RT\ln\dfrac{Q}{K}$. Pri $Q < K$ je $\Delta_\mathrm{r}G < 0$ in reakcija spontano teče v desno; pri $Q > K$ je $\Delta_\mathrm{r}G > 0$, spontano teče obratna reakcija, torej v levo.« -/
theorem n2_smer (G G0 R T Q K : ℝ) (hR : 0 < R) (hT : 0 < T) (hQ : 0 < Q) (hK : 0 < K) (hG : G = G0 + R * T * Real.log Q) (h0 : G0 = -R * T * Real.log K) :
    G = R * T * Real.log Q - R * T * Real.log K ∧ G = R * T * Real.log (Q / K) ∧ (Q < K ↔ G < 0) ∧ (K < Q ↔ 0 < G) ∧ (K < Q ↔ -G < 0) := by
  have s := smer hR hT hQ hK
  have e : G = R * T * Real.log Q - R * T * Real.log K := by rw [hG, h0]; ring
  have e2 := e.trans s.1
  exact ⟨e, e2, by rw [e2]; exact s.2.1.symm, by rw [e2]; exact s.2.2.1.symm, by rw [neg_lt_zero, e2]; exact s.2.2.1.symm⟩

example := n2_smer 0 0 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp) (by simp)

/-- Zveza ΔG = ΔG° + RT ln Q, iz nje ΔG° = −RT ln K in pravilo za smer, v splošnem modelu s kemijskimi potenciali.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#znam-g
besedilo: »zvezo $\Delta_\mathrm{r}G = \Delta_\mathrm{r}G^\circ + RT\ln Q$, izpeljavo $\Delta_\mathrm{r}G^\circ = -RT\ln K$ in iz nje pravilo za smer reakcije;« -/
theorem znam_g {ι : Type} [Fintype ι] (R T K : ℝ) (μ ν a r : ι → ℝ) (hR : 0 < R) (hT : 0 < T) (ha : ∀ i, 0 < a i) (hr : ∀ i, 0 < r i)
    (h : dG R T μ ν r = 0) (hK : K = Kv ν r) : dG R T μ ν a = dG0 μ ν + R * T * Real.log (Kv ν a) ∧ dG0 μ ν = -R * T * Real.log K ∧
    (Kv ν a < K ↔ dG R T μ ν a < 0) ∧ (K < Kv ν a ↔ 0 < dG R T μ ν a) := by
  have h0 := dg0 R T K μ ν r hr hK h
  have s := smer_dG hR hT ha (hK ▸ Kv_poz hr) h0
  exact ⟨dG_eq R T μ ν ha, h0, s.2.1.symm, s.2.2.1.symm⟩

example := znam_g 1 1 1 (fun _ : Fin 2 => 0) (![-1, 2]) (fun _ => 2) (fun _ => 1) (by norm_num) (by norm_num) (fun _ => by norm_num) (fun _ => by norm_num) (by simp [dG]) (by simp [Kv])

/-- Ker je ΔG° vsota standardnih potencialov (funkcija stanja), se pri seštevanju reakcij sešteje; ln K₃ = ln K₁ + ln K₂ in K₃ = K₁K₂.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n2-vsota
besedilo: »Vsota reakcij: $G$ je funkcija stanja, zato $\Delta_\mathrm{r}G^\circ_3 = \Delta_\mathrm{r}G^\circ_1 + \Delta_\mathrm{r}G^\circ_2$. Z $\Delta_\mathrm{r}G^\circ = -RT\ln K$ dobimo $\ln K_3 = \ln K_1 + \ln K_2$, torej $K_3 = K_1 K_2$.« -/
theorem n2_vsota {ι : Type} [Fintype ι] (μ ν₁ ν₂ : ι → ℝ) (R T K₁ K₂ K₃ : ℝ) (hR : 0 < R) (hT : 0 < T) (h1 : 0 < K₁) (h2 : 0 < K₂) (h3 : 0 < K₃)
    (e1 : dG0 μ ν₁ = -R * T * Real.log K₁) (e2 : dG0 μ ν₂ = -R * T * Real.log K₂) (e3 : dG0 μ (ν₁ + ν₂) = -R * T * Real.log K₃) :
    dG0 μ (ν₁ + ν₂) = dG0 μ ν₁ + dG0 μ ν₂ ∧ Real.log K₃ = Real.log K₁ + Real.log K₂ ∧ K₃ = K₁ * K₂ := by
  have a : dG0 μ (ν₁ + ν₂) = dG0 μ ν₁ + dG0 μ ν₂ := by simp [dG0, add_mul, Finset.sum_add_distrib]
  have b : Real.log K₃ = Real.log K₁ + Real.log K₂ := by
    rw [e1, e2, e3] at a
    exact mul_left_cancel₀ (mul_pos hR hT).ne' (by linarith)
  refine ⟨a, b, ?_⟩
  rw [← Real.log_mul h1.ne' h2.ne'] at b
  exact Real.log_injOn_pos h3 (mul_pos h1 h2) b

example := n2_vsota (fun _ : Fin 2 => 0) (![-1, 1]) (![1, 0]) 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by simp [dG0]) (by simp [dG0]) (by simp [dG0])

/-- Celotna izpeljava van 't Hoffove enačbe: ln K pri obeh temperaturah, entropijski člen se pri odštevanju izgubi.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n2-hoff
besedilo: »Van 't Hoff: $-RT\ln K = \Delta_\mathrm{r}H^\circ - T\Delta_\mathrm{r}S^\circ$ da $\ln K = -\dfrac{\Delta_\mathrm{r}H^\circ}{RT} + \dfrac{\Delta_\mathrm{r}S^\circ}{R}$. Zapišemo za $T_1$ in $T_2$ in odštejemo; pri stalnih $\Delta_\mathrm{r}H^\circ$ in $\Delta_\mathrm{r}S^\circ$ se člen z entropijo odšteje: $\ln\dfrac{K_2}{K_1} = -\dfrac{\Delta_\mathrm{r}H^\circ}{R}\left(\dfrac{1}{T_2} - \dfrac{1}{T_1}\right)$.« -/
theorem n2_hoff (R T₁ T₂ H S K₁ K₂ : ℝ) (hR : 0 < R) (h1 : 0 < T₁) (h2 : 0 < T₂) (k1 : 0 < K₁) (k2 : 0 < K₂) (e1 : -R * T₁ * Real.log K₁ = H - T₁ * S)
    (e2 : -R * T₂ * Real.log K₂ = H - T₂ * S) : Real.log K₁ = -(H / (R * T₁)) + S / R ∧ Real.log K₂ = -(H / (R * T₂)) + S / R ∧
    Real.log (K₂ / K₁) = -(H / R) * (1 / T₂ - 1 / T₁) := ⟨(lnk hR h1).1 e1, (lnk hR h2).1 e2, hoff hR h1 h2 k1 k2 e1 e2⟩

example := n2_hoff 1 1 2 3 0 (Real.exp (-3 / 1)) (Real.exp (-3 / 2)) (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos _) (Real.exp_pos _) (zg 3 1 (by norm_num)) (zg 3 2 (by norm_num))

/-- Predznak ΔH° odloča o smeri spremembe K pri segrevanju (v obe smeri).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n2-predznak
besedilo: »Pri $T_2 > T_1$ je $\frac{1}{T_2} - \frac{1}{T_1} < 0$. Za $\Delta_\mathrm{r}H^\circ > 0$ je desna stran pozitivna in $K_2 > K_1$; za $\Delta_\mathrm{r}H^\circ < 0$ je negativna in $K_2 < K_1$.« -/
theorem n2_predznak (R T₁ T₂ H K₁ K₂ : ℝ) (hR : 0 < R) (h1 : 0 < T₁) (h2 : T₁ < T₂) (k1 : 0 < K₁) (k2 : 0 < K₂)
    (e : Real.log (K₂ / K₁) = -(H / R) * (1 / T₂ - 1 / T₁)) : 1 / T₂ - 1 / T₁ < 0 ∧ (0 < H → 0 < -(H / R) * (1 / T₂ - 1 / T₁) ∧ K₁ < K₂) ∧
    (H < 0 → -(H / R) * (1 / T₂ - 1 / T₁) < 0 ∧ K₂ < K₁) :=
  have s := hoff_smer hR h1 h2 k1 k2 e
  ⟨s.1, fun h => ⟨s.2.2.2.2.1 h, s.2.2.1.1 h⟩, fun h => ⟨s.2.2.2.1.1 h, s.2.1.1 h⟩⟩

example := (n2_predznak 1 1 2 3 1 (Real.exp (-(3 / 1) * (1 / 2 - 1 / 1))) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos _) (zgH 3 1 2)).2.1 (by norm_num)
example := (n2_predznak 1 1 2 (-3) 1 (Real.exp (-(-3 / 1) * (1 / 2 - 1 / 1))) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos _) (zgH (-3) 1 2)).2.2 (by norm_num)

/-- Pri A ⇌ B je ravnotežni delež produkta K/(1 + K); pri višji temperaturi zraste natanko pri endotermni reakciji in pade natanko pri eksotermni.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n2-odgovor
besedilo: »$\Delta_\mathrm{r}G^\circ = -RT\ln K$; višja temperatura poveča ravnotežni izkoristek le pri endotermnih reakcijah, pri eksotermnih ga zmanjša« -/
theorem n2_odgovor (R T₁ T₂ H K₁ K₂ A B : ℝ) (hR : 0 < R) (h1 : 0 < T₁) (h2 : T₁ < T₂) (k1 : 0 < K₁) (k2 : 0 < K₂) (hA : 0 < A) (hK : K₁ = B / A)
    (e : Real.log (K₂ / K₁) = -(H / R) * (1 / T₂ - 1 / T₁)) : (∀ G0 : ℝ, 0 = G0 + R * T₁ * Real.log K₁ ↔ G0 = -R * T₁ * Real.log K₁) ∧
    B / (A + B) = K₁ / (1 + K₁) ∧ (0 < H ↔ K₁ / (1 + K₁) < K₂ / (1 + K₂)) ∧ (H < 0 ↔ K₂ / (1 + K₂) < K₁ / (1 + K₁)) := by
  have s := hoff_smer hR h1 h2 k1 k2 e
  have m (x y : ℝ) (hx : 0 < x) (hy : 0 < y) : x / (1 + x) < y / (1 + y) ↔ x < y := by
    rw [div_lt_div_iff₀ (by linarith) (by linarith)]; constructor <;> intro h <;> linarith
  refine ⟨fun G0 => by constructor <;> intro h <;> linarith, ?_, s.2.2.1.trans (m _ _ k1 k2).symm, s.2.1.trans (m _ _ k2 k1).symm⟩
  have b : B = K₁ * A := by rw [hK]; field_simp
  rw [b]; field_simp

example := n2_odgovor 1 1 2 3 1 (Real.exp (-(3 / 1) * (1 / 2 - 1 / 1))) 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (Real.exp_pos _) (by norm_num) (by norm_num) (zgH 3 1 2)

/-- Enaki hitrosti elementarnih reakcij data K_c = k→/k←. Katalizator, ki obe aktivacijski energiji zniža za δ (Arrheniusova enačba), razmerja ne spremeni.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#kineticni
besedilo: »V ravnotežju je $v_\to = v_\leftarrow$, torej $K_c = k_\to/k_\leftarrow$. Katalizator zniža aktivacijsko energijo v obe smeri enako, zato se razmerje $k_\to/k_\leftarrow$ ne spremeni« -/
theorem kineticni (k₁ k₂ A B C D : ℝ) (h2 : 0 < k₂) (hA : 0 < A) (hB : 0 < B) (e : k₁ * A * B = k₂ * C * D) :
    C * D / (A * B) = k₁ / k₂ ∧ ∀ F₁ F₂ E₁ E₂ R T δ : ℝ, 0 < F₂ → F₁ * Real.exp (-(E₁ - δ) / (R * T)) / (F₂ * Real.exp (-(E₂ - δ) / (R * T))) =
      F₁ * Real.exp (-E₁ / (R * T)) / (F₂ * Real.exp (-E₂ / (R * T))) := by
  refine ⟨by rw [div_eq_div_iff (by positivity) h2.ne']; linarith, fun F₁ F₂ E₁ E₂ R T δ hF => ?_⟩
  have k (E : ℝ) : Real.exp (-(E - δ) / (R * T)) = Real.exp (-E / (R * T)) * Real.exp (δ / (R * T)) := by rw [← Real.exp_add]; congr 1; ring
  rw [k, k]; field_simp

example := kineticni 2 1 1 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := (kineticni 2 1 1 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 1 2 30 40 8 300 5 (by norm_num)

/-! ## Primer 1: N₂O₄ ⇌ 2 NO₂ -/

/-- pomozno -/
theorem kv_no2 {n o : ℝ} : Kv ![-1, 2] ![n, o] = o ^ 2 / n := by
  simp [Kv, Fin.prod_univ_two, Real.rpow_neg_one]; ring

/-- Izraz za reakcijo s koeficientoma 1 in 2 iz splošne definicije.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p1-izraz
besedilo: »$K_c = \dfrac{[\mathrm{NO_2}]^2}{[\mathrm{N_2O_4}]}$« -/
theorem p1_izraz (n o : ℝ) : Kv ![-1, 2] ![n, o] = o ^ 2 / n := kv_no2

/-- Konstanta iz ravnotežnih koncentracij primera.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p1-vrednost
besedilo: »Vstavimo: $K_c = \dfrac{(0{,}0120)^2}{0{,}0400} = \dfrac{1{,}44 \cdot 10^{-4}}{0{,}0400} = 3{,}6 \cdot 10^{-3}$.« -/
theorem p1_vrednost : Kv ![-1, 2] ![0.0400, 0.0120] = 0.0120 ^ 2 / 0.0400 ∧ (0.0120 ^ 2 / 0.0400 : ℝ) = 1.44e-4 / 0.0400 ∧ (1.44e-4 / 0.0400 : ℝ) = 3.6e-3 := ⟨kv_no2, by norm_num, by norm_num⟩

/-- Odgovor: K_c = 3,6·10⁻³ je več kot stokrat manjša od 1; med delci ravnotežne zmesi je N₂O₄ več kot tri četrtine.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p1-odgovor
besedilo: »Odgovor: $K_c = 3{,}6 \cdot 10^{-3}$ (izraženo v $\mathrm{mol/L}$, glej »Bolj natančno«); ker je $K_c \ll 1$, je pri tej temperaturi v ravnotežju večinoma $\mathrm{N_2O_4}$.« -/
theorem p1_odgovor : Kv ![-1, 2] ![0.0400, 0.0120] = 3.6e-3 ∧ (3.6e-3 : ℝ) < 1 / 100 ∧ (3 / 4 : ℝ) < 0.0400 / (0.0400 + 0.0120) := by rw [kv_no2]; norm_num

/-- Brez kvadrata: 0,300 namesto 3,6·10⁻³, več kot 80-krat preveč.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#kviz-kvadrat
besedilo: »Pravilno je $K_c = 0{,}0120^2/0{,}0400 = 3{,}6 \cdot 10^{-3}$ (Primer 1). Brez kvadrata dobi vrednost, ki je več kot osemdesetkrat prevelika.« -/
theorem kviz_kvadrat : Kv ![-1, 2] ![0.0400, 0.0120] = 0.0120 ^ 2 / 0.0400 ∧ (0.0120 ^ 2 / 0.0400 : ℝ) = 3.6e-3 ∧ (0.0120 / 0.0400 : ℝ) = 0.300 ∧ (80 * 3.6e-3 : ℝ) < 0.0120 / 0.0400 :=
  ⟨kv_no2, by norm_num, by norm_num, by norm_num⟩

/-! ## Primer 2: H₂ + I₂ ⇌ 2 HI -/

/-- Izraz za K_c in ravnotežne koncentracije: ohranitev atomov H in I pri porabi x mol/L vodika da −x, −x, +2x.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p2-izraz
besedilo: »$K_c = \dfrac{[\mathrm{HI}]^2}{[\mathrm{H_2}][\mathrm{I_2}]}$; preglednica: začetek, sprememba ($-x$, $-x$, $+2x$), ravnotežje« -/
theorem p2_izraz (h₀ i₀ h i y x : ℝ) (eh : 2 * h + y = 2 * h₀) (ei : 2 * i + y = 2 * i₀) (hx : h₀ - h = x) : Kv ![-1, -1, 2] ![h, i, y] = y ^ 2 / (h * i) ∧
    h = h₀ - x ∧ i = i₀ - x ∧ y = 2 * x := by
  refine ⟨?_, by linarith, by linarith, by linarith⟩
  simp [Kv, Fin.prod_univ_three, Real.rpow_neg_one]; ring

example := p2_izraz 1 1 (1 / 2) (1 / 2) 1 (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- Začetni koncentraciji iz množine in prostornine.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p2-zacetek
besedilo: »Začetne koncentracije (v $K_c$ gredo koncentracije, ne množine): $c_0(\mathrm{H_2}) = c_0(\mathrm{I_2}) = 1{,}00/2{,}00 = 0{,}500\,\mathrm{mol/L}$.« -/
theorem p2_zacetek (n V c : ℝ) (hn : n = 1.00) (hV : V = 2.00) (hc : c = n / V) : c = 0.500 := by rw [hc, hn, hV]; norm_num

example := p2_zacetek 1.00 2.00 0.5 rfl rfl (by norm_num)

/-- Enačba s kvadratoma se (za 0 < x < 0,500) prevede na linearno: korenimo lahko, ker sta obe strani pozitivni.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p2-koren
besedilo: »$49{,}0 = \dfrac{(2x)^2}{(0{,}500 - x)^2}$. Obe strani sta kvadrata, zato korenimo: $7{,}00 = \dfrac{2x}{0{,}500 - x}$.« -/
theorem p2_koren (x : ℝ) (h0 : 0 < x) (h1 : x < 0.500) : 49.0 = (2 * x) ^ 2 / (0.500 - x) ^ 2 ↔ 7.00 = 2 * x / (0.500 - x) := by
  have p : 0 < 2 * x / (0.500 - x) := div_pos (by linarith) (by linarith)
  rw [← div_pow, show (49.0 : ℝ) = 7.00 ^ 2 by norm_num, pow_left_inj₀ (by norm_num) p.le two_ne_zero]

example := p2_koren (3.5 / 9) (by norm_num) (by norm_num)

/-- pomozno -/
theorem p2_iff {x : ℝ} (h1 : x < 0.500) : 7.00 = 2 * x / (0.500 - x) ↔ x = 3.50 / 9.00 := by
  rw [eq_div_iff (by linarith)]; constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Linearna enačba in njena rešitev x ≈ 0,389.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p2-resitev
besedilo: »$3{,}50 - 7{,}00x = 2x$, $9{,}00x = 3{,}50$, $x = 0{,}389\,\mathrm{mol/L}$.« -/
theorem p2_resitev (x : ℝ) (h1 : x < 0.500) (e : 7.00 = 2 * x / (0.500 - x)) : 3.50 - 7.00 * x = 2 * x ∧ 9.00 * x = 3.50 ∧ |x - 0.389| < 0.0005 := by
  have k := (p2_iff h1).1 e
  subst k; norm_num [abs_lt]

example := p2_resitev (3.50 / 9.00) (by norm_num) (by norm_num)

/-- Ravnotežne koncentracije na tri mesta (iz nezaokroženega x).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p2-ravnotezje
besedilo: »Ravnotežje: $[\mathrm{H_2}] = [\mathrm{I_2}] = 0{,}500 - 0{,}389 = 0{,}111\,\mathrm{mol/L}$, $[\mathrm{HI}] = 2 \cdot 0{,}389 = 0{,}778\,\mathrm{mol/L}$.« -/
theorem p2_ravnotezje (x : ℝ) (h1 : x < 0.500) (e : 7.00 = 2 * x / (0.500 - x)) : (0.500 - 0.389 : ℝ) = 0.111 ∧ |0.500 - x - 0.111| < 0.0005 ∧
    (2 * 0.389 : ℝ) = 0.778 ∧ |2 * x - 0.778| < 0.0005 := by
  have k := (p2_iff h1).1 e
  subst k; norm_num [abs_lt]

example := p2_ravnotezje (3.50 / 9.00) (by norm_num) (by norm_num)

/-- Odgovor: iz K_c = 49,0 in začetnih 0,500 mol/L so ravnotežne koncentracije enolično določene; zreagira ≈ 78 % vodika.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p2-odgovor
besedilo: »Odgovor: v ravnotežju je $[\mathrm{H_2}] = [\mathrm{I_2}] = 0{,}111\,\mathrm{mol/L}$ in $[\mathrm{HI}] = 0{,}778\,\mathrm{mol/L}$; zreagiralo je $78\,\%$ vodika.« -/
theorem p2_odgovor (x : ℝ) (h0 : 0 < x) (h1 : x < 0.500) (e : 49.0 = (2 * x) ^ 2 / (0.500 - x) ^ 2) : |0.500 - x - 0.111| < 0.0005 ∧ |2 * x - 0.778| < 0.0005 ∧
    |x / 0.500 * 100 - 78| < 0.5 := by
  have k := (p2_iff h1).1 ((p2_koren x h0 h1).1 e)
  subst k; norm_num [abs_lt]

example := p2_odgovor (3.50 / 9.00) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 3: PCl₅ ⇌ PCl₃ + Cl₂ -/

/-- pomozno -/
theorem kv_pcl {a b c : ℝ} : Kv ![-1, 1, 1] ![a, b, c] = b * c / a := by
  simp [Kv, Fin.prod_univ_three, Real.rpow_neg_one]; ring

/-- Izraza primera iz splošnih: Q reakcije in K_p za Δn (tukaj Δn = 1).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p3-izraza
besedilo: »$Q = \dfrac{[\mathrm{PCl_3}][\mathrm{Cl_2}]}{[\mathrm{PCl_5}]}$, primerjava $Q$ s $K$; $\quad K_p = K_c\,(RT)^{\Delta n}$« -/
theorem p3_izraza (a b c RT : ℝ) (h : 0 < RT) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) : Kv ![-1, 1, 1] ![a, b, c] = b * c / a ∧
    Kv ![-1, 1, 1] (fun i => ![a, b, c] i * RT) = Kv ![-1, 1, 1] ![a, b, c] * RT ^ (∑ i, (![-1, 1, 1] : Fin 3 → ℝ) i) ∧ ∑ i, (![-1, 1, 1] : Fin 3 → ℝ) i = 1 :=
  ⟨kv_pcl, Kv_stisk h (by intro i; fin_cases i <;> assumption), by simp [Fin.sum_univ_three]⟩

example := p3_izraza 1 2 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Q = 0,0250 < K_c, zato je RT ln(Q/K) < 0 (v desno).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p3-q
besedilo: »$Q = \dfrac{0{,}0500 \cdot 0{,}0500}{0{,}100} = 0{,}0250$. Ker je $Q < K_c$, reakcija teče v desno (razpada $\mathrm{PCl_5}$).« -/
theorem p3_q (R T : ℝ) (hR : 0 < R) (hT : 0 < T) : Kv ![-1, 1, 1] ![0.100, 0.0500, 0.0500] = 0.0500 * 0.0500 / 0.100 ∧ (0.0500 * 0.0500 / 0.100 : ℝ) = 0.0250 ∧
    (0.0250 : ℝ) < 0.0420 ∧ R * T * Real.log (0.0250 / 0.0420) < 0 :=
  ⟨kv_pcl, by norm_num, by norm_num, (smer hR hT (by norm_num) (by norm_num)).2.1.2 (by norm_num)⟩

example := p3_q 8.314 523.15 (by norm_num) (by norm_num)

/-- Ohranitev atomov P in Cl pri razpadu x mol/L PCl₅ da obe koncentraciji 0,0500 + x.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p3-tabela
besedilo: »Ravnotežje: $[\mathrm{PCl_5}] = 0{,}100 - x$, $[\mathrm{PCl_3}] = [\mathrm{Cl_2}] = 0{,}0500 + x$« -/
theorem p3_tabela (a b c x : ℝ) (hP : a + b = 0.100 + 0.0500) (hCl : 5 * a + 3 * b + 2 * c = 5 * 0.100 + 3 * 0.0500 + 2 * 0.0500) (hx : a = 0.100 - x) :
    a = 0.100 - x ∧ b = 0.0500 + x ∧ c = 0.0500 + x := ⟨hx, by linarith, by linarith⟩

example := p3_tabela 0.09 0.06 0.06 0.01 (by norm_num) (by norm_num) (by norm_num)

/-- Ravnotežna enačba je za x < 0,100 enakovredna kvadratni.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p3-enacba
besedilo: »Enačba: $\dfrac{(0{,}0500 + x)^2}{0{,}100 - x} = 0{,}0420$, kar uredimo v $x^2 + 0{,}142\,x - 0{,}001\,70 = 0$.« -/
theorem p3_enacba (x : ℝ) (h1 : x < 0.100) : (0.0500 + x) ^ 2 / (0.100 - x) = 0.0420 ↔ x ^ 2 + 0.142 * x - 0.00170 = 0 := by
  rw [div_eq_iff (by linarith)]; constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

example := p3_enacba 0 (by norm_num)

/-- Ničli kvadratne enačbe v splošnem.
pomozno -/
theorem nicli {a b c x : ℝ} (ha : 0 < a) (hD : 0 ≤ b ^ 2 - 4 * a * c) :
    a * x ^ 2 + b * x + c = 0 ↔ x = (-b + √(b ^ 2 - 4 * a * c)) / (2 * a) ∨ x = (-b - √(b ^ 2 - 4 * a * c)) / (2 * a) := by
  have := quadratic_eq_zero_iff ha.ne' (s := √(b ^ 2 - 4 * a * c)) (by rw [discrim, Real.mul_self_sqrt hD]) x
  rw [sq x]; exact this

/-- Meji za koren.
pomozno -/
theorem kp3 : 0.16420 < √(0.142 ^ 2 + 4 * 0.00170) ∧ √(0.142 ^ 2 + 4 * 0.00170) < 0.16421 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem p3_iff {x : ℝ} (h0 : -0.0500 < x) (h1 : x < 0.100) : (0.0500 + x) ^ 2 / (0.100 - x) = 0.0420 ↔ x = (-0.142 + √(0.142 ^ 2 + 4 * 0.00170)) / 2 := by
  rw [p3_enacba x h1]
  have n := nicli (a := 1) (b := 0.142) (c := -0.00170) (x := x) one_pos (by norm_num)
  rw [show (0.142 ^ 2 - 4 * 1 * -0.00170 : ℝ) = 0.142 ^ 2 + 4 * 0.00170 by norm_num, one_mul, mul_one, ← sub_eq_add_neg] at n
  rw [n]
  refine ⟨fun h => h.resolve_right fun e => ?_, Or.inl⟩
  linarith [kp3.1]

/-- pomozno -/
theorem p3_meje {x : ℝ} (h0 : -0.0500 < x) (h1 : x < 0.100) (e : (0.0500 + x) ^ 2 / (0.100 - x) = 0.0420) : 0.0111 < x ∧ x < 0.011105 := by
  have k := (p3_iff h0 h1).1 e
  constructor <;> rw [k] <;> linarith [kp3.1, kp3.2]

/-- Pozitivni koren kvadratne enačbe je ≈ 0,0111, drugi je negativen in bi dal negativno koncentracijo PCl₃.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p3-koren
besedilo: »$x = \dfrac{-0{,}142 + \sqrt{0{,}142^2 + 4 \cdot 0{,}001\,70}}{2} = \dfrac{-0{,}142 + 0{,}1642}{2} = 0{,}0111\,\mathrm{mol/L}$ (negativna rešitev nima pomena).« -/
theorem p3_koren (x : ℝ) (h0 : -0.0500 < x) (h1 : x < 0.100) (e : (0.0500 + x) ^ 2 / (0.100 - x) = 0.0420) : x = (-0.142 + √(0.142 ^ 2 + 4 * 0.00170)) / 2 ∧
    |√(0.142 ^ 2 + 4 * 0.00170) - 0.1642| < 0.00005 ∧ |x - 0.0111| < 0.00005 ∧ 0.0500 + (-0.142 - √(0.142 ^ 2 + 4 * 0.00170)) / 2 < 0 := by
  have m := p3_meje h0 h1 e
  have k := kp3
  refine ⟨(p3_iff h0 h1).1 e, ?_, ?_, by linarith [k.1]⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2, m.1, m.2]

/-- pomozno -/
theorem p3_obstaja : -0.0500 < (-0.142 + √(0.142 ^ 2 + 4 * 0.00170)) / 2 ∧ (-0.142 + √(0.142 ^ 2 + 4 * 0.00170)) / 2 < 0.100 ∧
    (0.0500 + (-0.142 + √(0.142 ^ 2 + 4 * 0.00170)) / 2) ^ 2 / (0.100 - (-0.142 + √(0.142 ^ 2 + 4 * 0.00170)) / 2) = 0.0420 := by
  have a : -0.0500 < (-0.142 + √(0.142 ^ 2 + 4 * 0.00170)) / 2 := by linarith [kp3.1]
  have b : (-0.142 + √(0.142 ^ 2 + 4 * 0.00170)) / 2 < 0.100 := by linarith [kp3.2]
  exact ⟨a, b, (p3_iff a b).2 rfl⟩

example := p3_koren _ (p3_obstaja.1) (p3_obstaja.2.1) (p3_obstaja.2.2)

/-- Ravnotežni koncentraciji in preizkus z zaokroženima vrednostma.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p3-ravnotezje
besedilo: »Ravnotežje: $[\mathrm{PCl_5}] = 0{,}0889\,\mathrm{mol/L}$, $[\mathrm{PCl_3}] = [\mathrm{Cl_2}] = 0{,}0611\,\mathrm{mol/L}$. Preizkus: $0{,}0611^2/0{,}0889 \approx 0{,}0420$.« -/
theorem p3_ravnotezje (x : ℝ) (h0 : -0.0500 < x) (h1 : x < 0.100) (e : (0.0500 + x) ^ 2 / (0.100 - x) = 0.0420) : |0.100 - x - 0.0889| < 0.00005 ∧
    |0.0500 + x - 0.0611| < 0.00005 ∧ |(0.0611 ^ 2 / 0.0889 : ℝ) - 0.0420| < 0.00005 := by
  have m := p3_meje h0 h1 e
  refine ⟨?_, ?_, by norm_num [abs_lt]⟩ <;> rw [abs_lt] <;> constructor <;> linarith [m.1, m.2]

example := p3_ravnotezje _ (p3_obstaja.1) (p3_obstaja.2.1) (p3_obstaja.2.2)

/-- pomozno -/
theorem del01 (x : ℝ) : x / 0.100 = x * 10 ∧ x / 0.0200 = x * 50 := by constructor <;> norm_num [div_eq_mul_inv]

/-- Stopnja disociacije glede na trenutno stanje.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p3-stopnja
besedilo: »Stopnja disociacije glede na trenutno stanje: $\alpha = \dfrac{0{,}0111}{0{,}100} = 0{,}111$, torej razpade še $11{,}1\,\%$ $\mathrm{PCl_5}$.« -/
theorem p3_stopnja (x : ℝ) (h0 : -0.0500 < x) (h1 : x < 0.100) (e : (0.0500 + x) ^ 2 / (0.100 - x) = 0.0420) : (0.0111 / 0.100 : ℝ) = 0.111 ∧
    |x / 0.100 - 0.111| < 0.0005 ∧ |x / 0.100 * 100 - 11.1| < 0.05 := by
  have m := p3_meje h0 h1 e
  rw [(del01 x).1]
  refine ⟨by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [m.1, m.2]

example := p3_stopnja _ (p3_obstaja.1) (p3_obstaja.2.1) (p3_obstaja.2.2)

/-- Δn = 1 in K_p = K_c(RT)¹ pri 523,15 K.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p3-kp
besedilo: »$\Delta n = 2 - 1 = 1$, $K_p = 0{,}0420 \cdot 0{,}083\,14 \cdot 523{,}15 \approx 1{,}83$.« -/
theorem p3_kp (Kp : ℝ) (h : Kp = 0.0420 * (0.08314 * 523.15) ^ (deltaN [(-1, true), (1, true), (1, true)])) : deltaN [(-1, true), (1, true), (1, true)] = 2 - 1 ∧
    Kp = 0.0420 * 0.08314 * 523.15 ∧ |Kp - 1.83| < 0.005 := by
  rw [show deltaN [(-1, true), (1, true), (1, true)] = 1 from by decide, zpow_one, ← mul_assoc] at h
  exact ⟨by decide, h, by rw [h]; norm_num [abs_lt]⟩

example := p3_kp _ rfl

/-- Pri nespremenjenih ostalih koncentracijah je Q = K_c natanko pri [Cl₂] = 0,0840.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p3-obratno
besedilo: »Obratno vprašanje: ravnotežje velja, ko je $Q = K_c$, torej $[\mathrm{Cl_2}] = \dfrac{K_c[\mathrm{PCl_5}]}{[\mathrm{PCl_3}]} = \dfrac{0{,}0420 \cdot 0{,}100}{0{,}0500} = 0{,}0840\,\mathrm{mol/L}$.« -/
theorem p3_obratno (c : ℝ) : (0.0500 * c / 0.100 = 0.0420 ↔ c = 0.0420 * 0.100 / 0.0500) ∧ (0.0420 * 0.100 / 0.0500 : ℝ) = 0.0840 := by
  refine ⟨?_, by norm_num⟩
  rw [div_eq_iff (by norm_num), eq_div_iff (by norm_num), mul_comm c]

/-- Odgovor: ravnotežje in α iz enačbe, K_p, koncentracija klora v ravnotežju; pri večji prostornini (koncentracije pomnožene s faktorjem s < 1) je Q < K, zato razpade še več PCl₅.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p3-odgovor
besedilo: »Odgovor: reakcija teče v desno do $[\mathrm{PCl_5}] = 0{,}0889\,\mathrm{mol/L}$ in $[\mathrm{PCl_3}] = [\mathrm{Cl_2}] = 0{,}0611\,\mathrm{mol/L}$ ($\alpha = 11{,}1\,\%$); $K_p \approx 1{,}83$; pri $[\mathrm{Cl_2}] = 0{,}0840\,\mathrm{mol/L}$ bi bil sistem že v ravnotežju; večja prostornina še poveča razpad $\mathrm{PCl_5}$.« -/
theorem p3_odgovor (x : ℝ) (h0 : -0.0500 < x) (h1 : x < 0.100) (e : (0.0500 + x) ^ 2 / (0.100 - x) = 0.0420) : 0 < x ∧ |0.100 - x - 0.0889| < 0.00005 ∧
    |0.0500 + x - 0.0611| < 0.00005 ∧ |x / 0.100 * 100 - 11.1| < 0.05 ∧ |(0.0420 * (0.08314 * 523.15) : ℝ) - 1.83| < 0.005 ∧
    (∀ c : ℝ, 0.0500 * c / 0.100 = 0.0420 ↔ c = 0.0840) ∧ ∀ s : ℝ, 0 < s → s < 1 → ((0.0500 + x) * s) * ((0.0500 + x) * s) / ((0.100 - x) * s) < 0.0420 := by
  have r := p3_ravnotezje x h0 h1 e
  refine ⟨by linarith [(p3_meje h0 h1 e).1], r.1, r.2.1, (p3_stopnja x h0 h1 e).2.2, by norm_num [abs_lt], fun c => ?_, fun s s0 s1 => ?_⟩
  · rw [(p3_obratno c).1, (p3_obratno c).2]
  · have p : 0 < 0.100 - x := by linarith
    have : ((0.0500 + x) * s) * ((0.0500 + x) * s) / ((0.100 - x) * s) = (0.0500 + x) ^ 2 / (0.100 - x) * s := by field_simp
    rw [this, e]; nlinarith

example := p3_odgovor _ (p3_obstaja.1) (p3_obstaja.2.1) (p3_obstaja.2.2)

/-! ## Primer 4: CO₂ v plastenki -/

/-- Zaprta plastenka je v ravnotežju: [CO₂(aq)] = K·p = 0,102.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p4-zaprta
besedilo: »Zaprta plastenka je v ravnotežju, zato velja $[\mathrm{CO_2(aq)}] = K \cdot p_{\mathrm{CO_2}} = 0{,}034 \cdot 3{,}0 = 0{,}102\,\mathrm{mol/L}$.« -/
theorem p4_zaprta (c p K : ℝ) (hp : p = 3.0) (hK : K = 0.034) (e : K = c / p) : c = K * p ∧ c = 0.102 := by
  have : c = K * p := by rw [e, div_mul_cancel₀ _ (by rw [hp]; norm_num)]
  exact ⟨this, by rw [this, hp, hK]; norm_num⟩

example := p4_zaprta 0.102 3.0 0.034 rfl rfl (by norm_num)

/-- Po odprtju: Q = 255, več tisočkrat več od K, zato je RT ln(Q/K) > 0 in proces teče v levo.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p4-odprta
besedilo: »Takoj po odprtju je raztopljenega $\mathrm{CO_2}$ še enako, tlak pa pade, zato $Q = \dfrac{0{,}102}{4{,}0 \cdot 10^{-4}} = 255$. Ker je $Q \gg K$, proces teče v levo: $\mathrm{CO_2}$ uhaja iz vode.« -/
theorem p4_odprta (R T : ℝ) (hR : 0 < R) (hT : 0 < T) : (0.102 / 4.0e-4 : ℝ) = 255 ∧ (7000 * 0.034 : ℝ) < 255 ∧ 0 < R * T * Real.log (255 / 0.034) :=
  ⟨by norm_num, by norm_num, (smer hR hT (by norm_num) (by norm_num)).2.2.1.2 (by norm_num)⟩

example := p4_odprta 8.314 298.15 (by norm_num) (by norm_num)

/-- Izraz za K in pravilo za smer pri tem procesu (c° = p° = 1): pri Q > K v levo.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p4-izraz
besedilo: »$K = \dfrac{[\mathrm{CO_2(aq)}]/c^\circ}{p_{\mathrm{CO_2}}/p^\circ}$; $\quad Q > K$: v levo« -/
theorem p4_izraz (c p R T K : ℝ) (hc : 0 < c) (hp : 0 < p) (hR : 0 < R) (hT : 0 < T) (hK : 0 < K) : Kv ![-1, 1] ![p, c] = c / p ∧
    (K < c / p ↔ 0 < R * T * Real.log (c / p / K)) :=
  ⟨by simp [Kv, Fin.prod_univ_two, Real.rpow_neg_one]; ring, (smer hR hT (div_pos hc hp) hK).2.2.1.symm⟩

example := p4_izraz 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Novo ravnotežje pri tlaku 4,0·10⁻⁴ bar: raztopljenega ostane manj kot 0,02 % prvotnega.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#p4-novo
besedilo: »$[\mathrm{CO_2(aq)}] = 0{,}034 \cdot 4{,}0 \cdot 10^{-4} = 1{,}36 \cdot 10^{-5}\,\mathrm{mol/L}$« -/
theorem p4_novo (c p K : ℝ) (hp : p = 4.0e-4) (hK : K = 0.034) (e : K = c / p) : c = 0.034 * 4.0e-4 ∧ c = 1.36e-5 ∧ c / 0.102 * 100 < 0.02 := by
  have : c = K * p := by rw [e, div_mul_cancel₀ _ (by rw [hp]; norm_num)]
  rw [this, hp, hK]; norm_num

example := p4_novo 1.36e-5 4.0e-4 0.034 rfl rfl (by norm_num)

/-! ## Naloga 1: N₂O₄ pri 350 K -/

/-- Meji za ln 30.85.
pomozno -/
theorem l1 : 3.428 < Real.log (30.85) ∧ Real.log (30.85) < 3.430 := by
  have h1 := ln_sp (30.85) 7 24 (by norm_num) (by norm_num)
  have h2 := ln_zg (30.85) 100 343 (by norm_num) (by norm_num) (by rw [show 343 = 7 * 49 from rfl, pow_mul]; norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- Meji za ln 30.91.
pomozno -/
theorem l2 : 3.4302 < Real.log (30.91) ∧ Real.log (30.91) < 3.433 := by
  have h1 := ln_sp (30.91) 58 199 (by norm_num) (by norm_num)
  have h2 := ln_zg (30.91) 37 127 (by norm_num) (by norm_num) (by norm_num)
  norm_num at h1 h2 ⊢
  constructor <;> linarith

/-- Van 't Hoffova enačba s podatki naloge: ln(K₂/K₁) ≈ 3,430, K₂/K₁ ≈ 30,9, K_p(350 K) ≈ 4,57 in K₂ > K₁ (endotermna).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n1-hoff
besedilo: »Van 't Hoff: $\ln\dfrac{K_2}{K_1} = -\dfrac{57\,200}{8{,}314}\left(\dfrac{1}{350} - \dfrac{1}{298}\right) = 3{,}430$, torej $\dfrac{K_2}{K_1} = 30{,}9$ in $K_p(350\,\mathrm{K}) = 0{,}148 \cdot 30{,}9 \approx 4{,}57$. Reakcija je endotermna, zato $K$ s temperaturo raste.« -/
theorem n1_hoff (K₂ : ℝ) (h : 0 < K₂) (e : Real.log (K₂ / 0.148) = -(57200 / 8.314) * (1 / 350 - 1 / 298)) : |Real.log (K₂ / 0.148) - 3.430| < 0.0005 ∧
    |K₂ / 0.148 - 30.9| < 0.05 ∧ |(0.148 * 30.9 : ℝ) - 4.57| < 0.005 ∧ |K₂ - 4.57| < 0.005 ∧ 0.148 < K₂ := by
  have p : 0 < K₂ / 0.148 := by positivity
  have v : 3.430 < Real.log (K₂ / 0.148) ∧ Real.log (K₂ / 0.148) < 3.4302 := by rw [e]; norm_num
  have a : 30.85 < K₂ / 0.148 := (Real.log_lt_log_iff (by norm_num) p).1 (l1.2.trans v.1)
  have b : K₂ / 0.148 < 30.91 := (Real.log_lt_log_iff p (by norm_num)).1 (v.2.trans l2.1)
  have a' := (lt_div_iff₀ (by norm_num)).1 a
  have b' := (div_lt_iff₀ (by norm_num)).1 b
  refine ⟨?_, ?_, by norm_num [abs_lt], ?_, by linarith⟩ <;> rw [abs_lt] <;> constructor <;> linarith [v.1, v.2]

example := n1_hoff (0.148 * Real.exp (-(57200 / 8.314) * (1 / 350 - 1 / 298))) (by positivity) (by rw [mul_div_cancel_left₀ _ (by norm_num), Real.log_exp])

/-- Pretvorba v K_c: Δn = 1, RT ≈ 29,10, K_c = K_p/(RT) ≈ 0,157.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n1-kc
besedilo: »Pretvorba v $K_c$ ($\Delta n = 1$): $RT = 0{,}083\,14 \cdot 350 = 29{,}10$, $K_c = \dfrac{4{,}57}{29{,}10} = 0{,}157$.« -/
theorem n1_kc (Kc : ℝ) (e : 4.57 = Kc * (0.08314 * 350) ^ (deltaN [(-1, true), (2, true)])) : deltaN [(-1, true), (2, true)] = 1 ∧ |(0.08314 * 350 : ℝ) - 29.10| < 0.005 ∧
    |(4.57 / 29.10 : ℝ) - 0.157| < 0.0005 ∧ |Kc - 0.157| < 0.0005 := by
  rw [show deltaN [(-1, true), (2, true)] = 1 from by decide, zpow_one] at e
  have k : Kc = 4.57 / (0.08314 * 350) := by rw [e]; field_simp
  exact ⟨by decide, by norm_num [abs_lt], by norm_num [abs_lt], by rw [k]; norm_num [abs_lt]⟩

example := n1_kc (4.57 / (0.08314 * 350)) (by rw [show deltaN [(-1, true), (2, true)] = 1 from by decide]; norm_num)

/-- Ohranitev dušika: iz x mol/L razpadlega N₂O₄ nastane 2x NO₂.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n1-tabela
besedilo: »Preglednica: $c_0(\mathrm{N_2O_4}) = 0{,}0200\,\mathrm{mol/L}$; v ravnotežju $[\mathrm{N_2O_4}] = 0{,}0200 - x$, $[\mathrm{NO_2}] = 2x$.« -/
theorem n1_tabela (c₀ n o x : ℝ) (h0 : c₀ = 0.0200 / 1.00) (hN : 2 * n + o = 2 * c₀) (hx : c₀ - n = x) : c₀ = 0.0200 ∧ n = 0.0200 - x ∧ o = 2 * x := by
  have : c₀ = 0.0200 := by rw [h0]; norm_num
  exact ⟨this, by linarith, by linarith⟩

example := n1_tabela 0.0200 0.0100 0.0200 0.0100 (by norm_num) (by norm_num) (by norm_num)

/-- Ravnotežna enačba (z [NO₂] = 2x) in kvadratna enačba sta za x < 0,0200 enakovredni.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n1-enacba
besedilo: »Enačba: $\dfrac{4x^2}{0{,}0200 - x} = 0{,}157$, urejeno $4x^2 + 0{,}157\,x - 0{,}003\,14 = 0$.« -/
theorem n1_enacba (x : ℝ) (h1 : x < 0.0200) : ((2 * x) ^ 2 / (0.0200 - x) = 4 * x ^ 2 / (0.0200 - x)) ∧ (4 * x ^ 2 / (0.0200 - x) = 0.157 ↔ 4 * x ^ 2 + 0.157 * x - 0.00314 = 0) := by
  refine ⟨by rw [mul_pow]; norm_num, ?_⟩
  rw [div_eq_iff (by linarith)]; constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

example := n1_enacba 0 (by norm_num)

/-- Meji za koren.
pomozno -/
theorem kn1 : 0.273657 < √(0.157 ^ 2 + 16 * 0.00314) ∧ √(0.157 ^ 2 + 16 * 0.00314) < 0.273659 := kor (by norm_num) (by norm_num) (by norm_num)

/-- pomozno -/
theorem n1_iff {x : ℝ} (h0 : 0 ≤ x) (h1 : x < 0.0200) : 4 * x ^ 2 / (0.0200 - x) = 0.157 ↔ x = (-0.157 + √(0.157 ^ 2 + 16 * 0.00314)) / 8 := by
  rw [(n1_enacba x h1).2]
  have n := nicli (a := 4) (b := 0.157) (c := -0.00314) (x := x) (by norm_num) (by norm_num)
  rw [show (0.157 ^ 2 - 4 * 4 * -0.00314 : ℝ) = 0.157 ^ 2 + 16 * 0.00314 by norm_num, show (2 * 4 : ℝ) = 8 by norm_num, ← sub_eq_add_neg] at n
  rw [n]
  exact ⟨fun h => h.resolve_right fun e => by linarith [kn1.1], Or.inl⟩

/-- pomozno -/
theorem n1_obstaja : 0 ≤ (-0.157 + √(0.157 ^ 2 + 16 * 0.00314)) / 8 ∧ (-0.157 + √(0.157 ^ 2 + 16 * 0.00314)) / 8 < 0.0200 ∧
    4 * ((-0.157 + √(0.157 ^ 2 + 16 * 0.00314)) / 8) ^ 2 / (0.0200 - (-0.157 + √(0.157 ^ 2 + 16 * 0.00314)) / 8) = 0.157 := by
  have a : 0 ≤ (-0.157 + √(0.157 ^ 2 + 16 * 0.00314)) / 8 := by linarith [kn1.1]
  have b : (-0.157 + √(0.157 ^ 2 + 16 * 0.00314)) / 8 < 0.0200 := by linarith [kn1.2]
  exact ⟨a, b, (n1_iff a b).2 rfl⟩

/-- pomozno -/
theorem n1_meje {x : ℝ} (h0 : 0 ≤ x) (h1 : x < 0.0200) (e : 4 * x ^ 2 / (0.0200 - x) = 0.157) : 0.014582 < x ∧ x < 0.0145825 := by
  have k := (n1_iff h0 h1).1 e
  constructor <;> rw [k] <;> linarith [kn1.1, kn1.2]

/-- Edina rešitev z 0 ≤ x < 0,0200; drugi koren je negativen.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n1-koren
besedilo: »$x = \dfrac{-0{,}157 + \sqrt{0{,}157^2 + 16 \cdot 0{,}003\,14}}{8} = \dfrac{-0{,}157 + 0{,}273\,66}{8} = 0{,}014\,58\,\mathrm{mol/L}$; negativna rešitev nima pomena.« -/
theorem n1_koren (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 0.0200) (e : 4 * x ^ 2 / (0.0200 - x) = 0.157) : x = (-0.157 + √(0.157 ^ 2 + 16 * 0.00314)) / 8 ∧
    |√(0.157 ^ 2 + 16 * 0.00314) - 0.27366| < 0.000005 ∧ |x - 0.01458| < 0.000005 ∧ (-0.157 - √(0.157 ^ 2 + 16 * 0.00314)) / 8 < 0 := by
  have m := n1_meje h0 h1 e
  have k := kn1
  refine ⟨(n1_iff h0 h1).1 e, ?_, ?_, by linarith [k.1]⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2, m.1, m.2]

example := n1_koren _ (n1_obstaja.1) (n1_obstaja.2.1) (n1_obstaja.2.2)

/-- Stopnja disociacije (z zaokroženim in z nezaokroženim x).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n1-stopnja
besedilo: »Stopnja disociacije: $\alpha = \dfrac{0{,}014\,58}{0{,}0200} = 0{,}729$.« -/
theorem n1_stopnja (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 0.0200) (e : 4 * x ^ 2 / (0.0200 - x) = 0.157) : (0.01458 / 0.0200 : ℝ) = 0.729 ∧ |x / 0.0200 - 0.729| < 0.0005 := by
  have m := n1_meje h0 h1 e
  rw [(del01 x).2]
  refine ⟨by norm_num, ?_⟩; rw [abs_lt]; constructor <;> linarith [m.1, m.2]

example := n1_stopnja _ (n1_obstaja.1) (n1_obstaja.2.1) (n1_obstaja.2.2)

/-- Skupna koncentracija in tlak p = cRT.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n1-tlak
besedilo: »Skupna koncentracija plina: $0{,}0200 - x + 2x = 0{,}0346\,\mathrm{mol/L}$, skupni tlak $p = cRT = 0{,}0346 \cdot 29{,}10 = 1{,}01\,\mathrm{bar}$.« -/
theorem n1_tlak (x : ℝ) (h0 : 0 ≤ x) (h1 : x < 0.0200) (e : 4 * x ^ 2 / (0.0200 - x) = 0.157) : |0.0200 - x + 2 * x - 0.0346| < 0.00005 ∧
    |(0.0346 * 29.10 : ℝ) - 1.01| < 0.005 ∧ |(0.0200 - x + 2 * x) * (0.08314 * 350) - 1.01| < 0.005 := by
  have m := n1_meje h0 h1 e
  refine ⟨?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := n1_tlak _ (n1_obstaja.1) (n1_obstaja.2.1) (n1_obstaja.2.2)

/-- Preizkus z zaokroženima parcialnima tlakoma: 4,56 se od K_p = 4,57 loči za ≈ 0,01.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#n1-preizkus
besedilo: »Preizkus s parcialnimi tlaki: $p(\mathrm{NO_2}) = 0{,}029\,16 \cdot 29{,}10 = 0{,}849\,\mathrm{bar}$; $p(\mathrm{N_2O_4}) = 0{,}005\,42 \cdot 29{,}10 = 0{,}158\,\mathrm{bar}$; $0{,}849^2/0{,}158 \approx 4{,}56 \approx K_p$.« -/
theorem n1_preizkus : |(0.02916 * 29.10 : ℝ) - 0.849| < 0.0005 ∧ |(0.00542 * 29.10 : ℝ) - 0.158| < 0.0005 ∧ |(0.849 ^ 2 / 0.158 : ℝ) - 4.56| < 0.005 ∧
    |(0.849 ^ 2 / 0.158 : ℝ) - 4.57| < 0.01 ∧ (2 * 0.01458 : ℝ) = 0.02916 ∧ (0.0200 - 0.01458 : ℝ) = 0.00542 := by norm_num [abs_lt]

/-! ## Korak za korakom: stiskanje zmesi N₂O₄/NO₂ na polovico -/

/-- Pri polovični prostornini in enakih množinah se koncentraciji podvojita.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#k-podvojitev
besedilo: »**Takoj po stiskanju** se koncentraciji podvojita: $[\mathrm{N_2O_4}] = 0{,}0800\,\mathrm{mol/L}$, $[\mathrm{NO_2}] = 0{,}0240\,\mathrm{mol/L}$.« -/
theorem k_podvojitev (n o V a b : ℝ) (hV : 0 < V) (h1 : n / V = 0.0400) (h2 : o / V = 0.0120) (ha : a = n / (V / 2)) (hb : b = o / (V / 2)) :
    a = 2 * (n / V) ∧ b = 2 * (o / V) ∧ a = 0.0800 ∧ b = 0.0240 := by
  have e (x : ℝ) : x / (V / 2) = 2 * (x / V) := by field_simp
  rw [ha, hb, e, e, h1, h2]; norm_num

example := k_podvojitev 0.04 0.012 1 0.08 0.024 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kvocient se podvoji: Q = 2K_c > K_c, zato RT ln(Q/K) > 0 (v levo).
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#k-kvocient
besedilo: »**Kvocient:** $Q = 0{,}0240^2/0{,}0800 = 7{,}2 \cdot 10^{-3} = 2K_c$. Ker je $Q > K_c$, teče reakcija v levo (k manj molekulam plina), kot napove Le Chatelier.« -/
theorem k_kvocient (R T : ℝ) (hR : 0 < R) (hT : 0 < T) : Kv ![-1, 2] ![0.0800, 0.0240] = 0.0240 ^ 2 / 0.0800 ∧ (0.0240 ^ 2 / 0.0800 : ℝ) = 7.2e-3 ∧ (7.2e-3 : ℝ) = 2 * 3.6e-3 ∧
    (3.6e-3 : ℝ) < 7.2e-3 ∧ 0 < R * T * Real.log (7.2e-3 / 3.6e-3) :=
  ⟨kv_no2, by norm_num, by norm_num, by norm_num, (smer hR hT (by norm_num) (by norm_num)).2.2.1.2 (by norm_num)⟩

example := k_kvocient 8.314 298 (by norm_num) (by norm_num)

/-- Ohranitev dušika: ko nastane z mol/L N₂O₄, se porabi 2z NO₂.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#k-tabela
besedilo: »**Preglednica:** $[\mathrm{NO_2}] = 0{,}0240 - 2z$, $[\mathrm{N_2O_4}] = 0{,}0800 + z$.« -/
theorem k_tabela (n o z : ℝ) (hN : 2 * n + o = 2 * 0.0800 + 0.0240) (hz : n - 0.0800 = z) : o = 0.0240 - 2 * z ∧ n = 0.0800 + z := ⟨by linarith, by linarith⟩

example := k_tabela 0.0810 0.0220 0.0010 (by norm_num) (by norm_num)

/-- Ravnotežni pogoj Q = K_c in obe obliki enačbe (za [N₂O₄] > 0) so enakovredni.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#k-enacba
besedilo: »**Enačba:** $(0{,}0240 - 2z)^2 = 3{,}6 \cdot 10^{-3}\,(0{,}0800 + z)$ oziroma $4z^2 - 0{,}0996\,z + 2{,}88 \cdot 10^{-4} = 0$.« -/
theorem k_enacba (z : ℝ) (hz : 0 < 0.0800 + z) : ((0.0240 - 2 * z) ^ 2 / (0.0800 + z) = 3.6e-3 ↔ (0.0240 - 2 * z) ^ 2 = 3.6e-3 * (0.0800 + z)) ∧
    ((0.0240 - 2 * z) ^ 2 = 3.6e-3 * (0.0800 + z) ↔ 4 * z ^ 2 - 0.0996 * z + 2.88e-4 = 0) := by
  refine ⟨div_eq_iff hz.ne', ?_⟩
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

example := k_enacba 0 (by norm_num)

/-- Meji za koren.
pomozno -/
theorem kz : 0.07288 < √(0.0996 ^ 2 - 16 * 2.88e-4) ∧ √(0.0996 ^ 2 - 16 * 2.88e-4) < 0.07289 := kor (by norm_num) (by norm_num) (by norm_num)

/-- Rešitvi kvadratne enačbe.
pomozno -/
theorem k_iff {z : ℝ} : 4 * z ^ 2 - 0.0996 * z + 2.88e-4 = 0 ↔ z = (0.0996 - √(0.0996 ^ 2 - 16 * 2.88e-4)) / 8 ∨ z = (0.0996 + √(0.0996 ^ 2 - 16 * 2.88e-4)) / 8 := by
  have n := nicli (a := 4) (b := -0.0996) (c := 2.88e-4) (x := z) (by norm_num) (by norm_num)
  rw [show ((-0.0996) ^ 2 - 4 * 4 * 2.88e-4 : ℝ) = 0.0996 ^ 2 - 16 * 2.88e-4 by norm_num, show (2 * 4 : ℝ) = 8 by norm_num, neg_neg, neg_mul, ← sub_eq_add_neg] at n
  rw [n, or_comm]

/-- Rešitev kvadratne enačbe s pozitivno [NO₂] je ≈ 0,00334; edina druga rešitev je ≈ 0,0216 in da negativno [NO₂].
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#k-resitev
besedilo: »**Rešitev:** $z = 0{,}003\,34\,\mathrm{mol/L}$« -/
theorem k_resitev (z : ℝ) (e : 4 * z ^ 2 - 0.0996 * z + 2.88e-4 = 0) : (|z - 0.00334| < 0.000005 ∧ 0 < 0.0240 - 2 * z) ∨ (|z - 0.0216| < 0.00005 ∧ 0.0240 - 2 * z < 0) := by
  have k := kz
  rcases k_iff.1 e with h | h
  · left; refine ⟨?_, by rw [h]; linarith [k.1]⟩; rw [h, abs_lt]; constructor <;> linarith [k.1, k.2]
  · right; refine ⟨?_, by rw [h]; linarith [k.1]⟩; rw [h, abs_lt]; constructor <;> linarith [k.1, k.2]

example := k_resitev _ (k_iff.2 (Or.inl rfl))

/-- pomozno -/
theorem k_meje {z : ℝ} (h : 0 < 0.0240 - 2 * z) (e : 4 * z ^ 2 - 0.0996 * z + 2.88e-4 = 0) : 0.003338 < z ∧ z < 0.00334 := by
  have k := kz
  rcases k_iff.1 e with r | r
  · constructor <;> rw [r] <;> linarith [k.1, k.2]
  · rw [r] at h; linarith [k.1]

/-- pomozno -/
theorem k_obstaja : 0 < 0.0240 - 2 * ((0.0996 - √(0.0996 ^ 2 - 16 * 2.88e-4)) / 8) := by linarith [kz.1]

/-- Novo ravnotežje in preizkus z zaokroženima vrednostma.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#k-novo
besedilo: »**Novo ravnotežje:** $[\mathrm{NO_2}] = 0{,}0173\,\mathrm{mol/L}$, $[\mathrm{N_2O_4}] = 0{,}0833\,\mathrm{mol/L}$. Preizkus: $0{,}0173^2/0{,}0833 \approx 3{,}6 \cdot 10^{-3}$.« -/
theorem k_novo (z : ℝ) (h : 0 < 0.0240 - 2 * z) (e : 4 * z ^ 2 - 0.0996 * z + 2.88e-4 = 0) : |0.0240 - 2 * z - 0.0173| < 0.00005 ∧ |0.0800 + z - 0.0833| < 0.00005 ∧
    |(0.0173 ^ 2 / 0.0833 : ℝ) - 3.6e-3| < 0.05e-3 := by
  have m := k_meje h e
  refine ⟨?_, ?_, by norm_num [abs_lt]⟩ <;> rw [abs_lt] <;> constructor <;> linarith [m.1, m.2]

example := k_novo _ k_obstaja (k_iff.2 (Or.inl rfl))

/-- Razpadla koncentracija N₂O₄ je polovica [NO₂]. Stopnja je pred stiskanjem in takoj po njem ≈ 13,0 %, v novem ravnotežju ≈ 9,4 %; [NO₂] je med vrednostjo pred stiskanjem in vrednostjo takoj po njem.
trditev: UNI-ULFKKT-KEMIJA/kemijsko-ravnotezje#k-stopnja
besedilo: »**Stopnja disociacije** $\mathrm{N_2O_4}$: pred stiskanjem je razpadlo $0{,}0120/2 = 0{,}006\,\mathrm{mol/L}$ od skupaj $0{,}0400 + 0{,}006 = 0{,}046\,\mathrm{mol/L}$, po stiskanju sta obe vrednosti dvakratni ($0{,}0120$ od $0{,}092\,\mathrm{mol/L}$), v novem ravnotežju pa je razpadlo le še $0{,}0120 - 0{,}003\,34 = 0{,}008\,66\,\mathrm{mol/L}$. Stopnja pade s $0{,}006/0{,}046 = 13{,}0\,\%$ na približno $9{,}4\,\%$. Koncentracija $\mathrm{NO_2}$ je sicer večja kot pred stiskanjem ($0{,}0173 > 0{,}0120$), a manjša kot takoj po njem ($0{,}0240$): motnja je le delno izničena.« -/
theorem k_stopnja (z : ℝ) (h : 0 < 0.0240 - 2 * z) (e : 4 * z ^ 2 - 0.0996 * z + 2.88e-4 = 0) : (0.0120 / 2 : ℝ) = 0.006 ∧ (0.0400 + 0.006 : ℝ) = 0.046 ∧
    (0.0240 / 2 : ℝ) = 2 * 0.006 ∧ (0.0800 + 0.0120 : ℝ) = 2 * 0.046 ∧ (0.0120 - 0.00334 : ℝ) = 0.00866 ∧ |(0.0240 - 2 * z) / 2 - 0.00866| < 0.000005 ∧
    |(0.006 / 0.046 * 100 : ℝ) - 13.0| < 0.05 ∧ (0.0800 + z + (0.0240 - 2 * z) / 2 = 0.092) ∧ |(0.0240 - 2 * z) / 2 / 0.092 * 100 - 9.4| < 0.05 ∧
    0.0120 < 0.0240 - 2 * z ∧ 0.0240 - 2 * z < 0.0240 := by
  have m := k_meje h e
  have d : (0.0240 - 2 * z) / 2 / 0.092 * 100 = (0.0120 - z) * (100 / 0.092) := by ring
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, by norm_num [abs_lt], by ring, ?_, by linarith [m.2], by linarith [m.1]⟩
  · rw [abs_lt]; constructor <;> linarith [m.1, m.2]
  · rw [d, abs_lt]; constructor <;> norm_num at m ⊢ <;> linarith [m.1, m.2]

example := k_stopnja _ k_obstaja (k_iff.2 (Or.inl rfl))

end Evklid.Lekcije.UNI_ULFKKT_KEMIJA.KemijskoRavnotezje
