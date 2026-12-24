/-
vir: content/lessons/UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina.md
sha256: 40575e7712aa0c73ad0a5656d255e832dda189199f97aeacbb92fa4472b1f4be
Model: količine so realna števila v osnovnih enotah SI; lega r(t), hitrost v = r' in pospešek a = v' so v vektorskem prostoru s skalarnim
produktom. Gibanje točkastega telesa (`Telo m R r v a`) zadošča 2. Newtonovemu zakonu R = m·a z rezultanto R(t). Delo sile vzdolž gibanja
je `delo F v t₁ t₂` = ∫ F·v dt (krivuljni integral F·dr). `Spust m g e T N r v a`: na telo delujejo teža −mg·e (e enotski vektor navzgor,
višina je r·e), sila N, ki je pravokotna na hitrost (podlaga, vrvica), in še sila T; izreki o energiji so izpeljani. `Drsenje`: vodoravno
gibanje naprej s stalnim trenjem μmg. `Sistem`: N teles z notranjimi silami F i j = −F j i in zunanjimi silami. Trk: ohranitev gibalne
količine (`Trk`), prožni trk z mirujočim telesom še ohranitev kinetične energije in u₁ ≠ v₁ (`Prozni`). Potencialna energija sile F je
funkcija W z dW = −F·dr (`Potencialna`). Zaokrožene vrednosti so dokazane z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: da sta gravitacija in električna sila v prostoru konservativni (za gravitacijo je dokazan le radialni del), ohranitev celotne
energije skupaj z notranjo, da zakoni veljajo za resnična telesa, od kod notranja energija (segrevanje, deformacija, mišice), da je delo trenja za vsako pot
negativno, definicije enot, udarna žilavost kot lastnost snovi, spektrometer na čas preleta kot naprava, stabilnost ravnovesja, besedila
nalog, navodila za risanje in simulacije.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.DeloEnergijaInGibalnaKolicina

open Real Filter Topology RealInnerProductSpace InnerProductGeometry

set_option linter.unusedSimpArgs false

/-! ## Osnove -/

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Kinetična energija. -/
noncomputable def Wk (m v : ℝ) : ℝ := 1 / 2 * m * v ^ 2
/-- Delo sile F(t) vzdolž gibanja s hitrostjo v(t). -/
noncomputable def delo (F v : ℝ → E) (t₁ t₂ : ℝ) : ℝ := ∫ t in t₁..t₂, ⟪F t, v t⟫
/-- Točkasto telo s stalno maso m pod rezultanto R. -/
structure Telo (m : ℝ) (R r v a : ℝ → E) : Prop where
  hr : ∀ t, HasDerivAt r (v t) t
  hv : ∀ t, HasDerivAt v (a t) t
  N : ∀ t, R t = m • a t
  hR : Continuous R
/-- Telo pod težo, silo N pravokotno na gibanje in še silo T. -/
structure Spust (m g : ℝ) (e : E) (T N r v a : ℝ → E) : Prop where
  he : ‖e‖ = 1
  telo : Telo m (fun t => T t + N t - (m * g) • e) r v a
  hT : Continuous T
  pr : ∀ t, ⟪N t, v t⟫ = 0
/-- Vodoravno drsenje naprej s stalnim trenjem μmg: začetna hitrost v₀, pot s, končna hitrost w. -/
structure Drsenje (m μ g v₀ s w : ℝ) (x v a : ℝ → ℝ) (t₁ : ℝ) : Prop where
  telo : Telo m (fun _ => -(μ * (m * g))) x v a
  ht : 0 ≤ t₁
  naprej : ∀ t ∈ Set.Icc 0 t₁, 0 ≤ v t
  zac : v 0 = v₀
  pot : x t₁ - x 0 = s
  kon : v t₁ = w
/-- W je potencialna energija zvezne sile F(r): dW = −F·dr. -/
structure Potencialna (F : E → E) (W : E → ℝ) : Prop where
  hF : Continuous F
  hW : ∀ x, HasFDerivAt W (-(innerSL ℝ (F x))) x
/-- Sistem teles z notranjimi silami F i j (telesa j na telo i) in zunanjimi Fz i. -/
structure Sistem {ι : Type*} [Fintype ι] [DecidableEq ι] (m : ι → ℝ) (Fz : ι → ℝ → E) (F : ι → ι → ℝ → E) (r v a : ι → ℝ → E) : Prop where
  hr : ∀ i t, HasDerivAt (r i) (v i t) t
  hv : ∀ i t, HasDerivAt (v i) (a i t) t
  N : ∀ i t, m i • a i t = Fz i t + ∑ j ∈ Finset.univ.erase i, F i j t
  tretji : ∀ i j t, i ≠ j → F i j t = -F j i t
/-- Trk dveh teles: gibalna količina se ohrani. -/
def Trk (m₁ m₂ : ℝ) (v₁ v₂ u₁ u₂ : E) : Prop := m₁ • v₁ + m₂ • v₂ = m₁ • u₁ + m₂ • u₂
/-- Čelni prožni trk telesa m₁ (hitrost v₁) z mirujočim telesom m₂. -/
structure Prozni (m₁ m₂ v₁ u₁ u₂ : ℝ) : Prop where
  G : m₁ * v₁ = m₁ * u₁ + m₂ * u₂
  W : Wk m₁ v₁ = Wk m₁ u₁ + Wk m₂ u₂
  ne : u₁ ≠ v₁

/-- pomozno -/
theorem koren_je {a b : ℝ} (hb : 0 ≤ b) (h : b ^ 2 = a) : √a = b := by rw [← h, Real.sqrt_sq hb]
/-- pomozno -/
theorem koren_med {u lo hi : ℝ} (hhi : 0 < hi) (h1 : lo ^ 2 < u) (h2 : u < hi ^ 2) : lo < √u ∧ √u < hi :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hhi).2 h2⟩
/-- pomozno -/
theorem med {y c e : ℝ} (h1 : c - e < y) (h2 : y < c + e) : |y - c| < e := abs_lt.2 ⟨by linarith, by linarith⟩
/-- pomozno -/
theorem med_del {p d c e : ℝ} (hd : 0 < d) (h1 : (c - e) * d < p) (h2 : p < (c + e) * d) : |p / d - c| < e :=
  med ((lt_div_iff₀ hd).2 h1) ((div_lt_iff₀ hd).2 h2)
/-- pomozno -/
theorem konst {f : ℝ → E} (h : ∀ t, HasDerivAt f 0 t) (t s : ℝ) : f t = f s :=
  is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t s
/-- pomozno -/
theorem zv {f f' : ℝ → E} (h : ∀ t, HasDerivAt f (f' t) t) : Continuous f := continuous_iff_continuousAt.2 fun t => (h t).continuousAt
/-- Delo stalne sile je F·(r₂ − r₁).
pomozno -/
theorem delo_stalna (F : E) {r v : ℝ → E} (h : ∀ t, HasDerivAt r (v t) t) (hv : Continuous v) (t₁ t₂ : ℝ) :
    delo (fun _ => F) v t₁ t₂ = ⟪F, r t₂ - r t₁⟫ := by
  rw [delo, inner_sub_right]
  exact intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => ⟪F, r t⟫)
    (fun t _ => ((hasDerivAt_const t F).inner ℝ (h t)).congr_deriv (by simp)) ((continuous_const.inner hv).intervalIntegrable _ _)
/-- Odvod kinetične energije je moč rezultante.
pomozno -/
theorem wk_odv {m : ℝ} {R r v a : ℝ → E} (h : Telo m R r v a) (t : ℝ) : HasDerivAt (fun t => Wk m ‖v t‖) ⟪R t, v t⟫ t := by
  refine ((h.hv t).norm_sq.const_mul (1 / 2 * m)).congr_deriv ?_
  rw [h.N, inner_smul_left, real_inner_comm]; simp; ring
/-- Izrek o kinetični energiji.
pomozno -/
theorem wk {m : ℝ} {R r v a : ℝ → E} (h : Telo m R r v a) (t₁ t₂ : ℝ) : delo R v t₁ t₂ = Wk m ‖v t₂‖ - Wk m ‖v t₁‖ :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => wk_odv h t) ((h.hR.inner (zv h.hv)).intervalIntegrable _ _)
/-- Mehanska energija telesa pod težo se spremeni za delo sile T.
pomozno -/
theorem en {m g : ℝ} {e : E} {T N r v a : ℝ → E} (h : Spust m g e T N r v a) (t₁ t₂ : ℝ) :
    delo T v t₁ t₂ = (Wk m ‖v t₂‖ - Wk m ‖v t₁‖) + (m * g * ⟪r t₂, e⟫ - m * g * ⟪r t₁, e⟫) := by
  have d : ∀ t, HasDerivAt (fun t => Wk m ‖v t‖ + m * g * ⟪r t, e⟫) ⟪T t, v t⟫ t := fun t => by
    have k := ((h.telo.hr t).inner ℝ (hasDerivAt_const t e)).const_mul (m * g)
    refine ((wk_odv h.telo t).add k).congr_deriv ?_
    simp only [inner_sub_left, inner_add_left, inner_smul_left, h.pr, inner_zero_right, zero_add, add_zero, real_inner_comm e (v t)]
    simp
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := t₁) (b := t₂) (fun t _ => d t) ((h.hT.inner (zv h.telo.hv)).intervalIntegrable _ _)
  rw [delo, this]; ring
/-- pomozno -/
theorem delo_nic (v : ℝ → E) (t₁ t₂ : ℝ) : delo (fun _ => 0) v t₁ t₂ = 0 := by simp [delo]
/-- Gibanje pod stalno rezultanto c.
pomozno -/
theorem telo_k {m : ℝ} (hm : m ≠ 0) (c r₀ v₀ : E) :
    Telo m (fun _ => c) (fun t => r₀ + t • v₀ + (t ^ 2 / 2 / m) • c) (fun t => v₀ + (t / m) • c) (fun _ => (1 / m) • c) where
  hr t := by
    have h1 := ((hasDerivAt_id' t).smul_const v₀).const_add r₀
    have h2 := ((((hasDerivAt_id' t).pow 2).div_const 2).div_const m).smul_const c
    refine (h1.add h2).congr_deriv ?_
    rw [one_smul]; congr 2; norm_num
  hv t := (((hasDerivAt_id' t).div_const m).smul_const c).const_add v₀
  N t := by rw [smul_smul, mul_one_div_cancel hm, one_smul]
  hR := continuous_const
/-- Spust s stalnima silama T in N.
pomozno -/
theorem spust_k {m : ℝ} (hm : m ≠ 0) (g : ℝ) {e T N c r₀ v₀ : E} (he : ‖e‖ = 1) (hc : c = T + N - (m * g) • e) (h1 : ⟪N, v₀⟫ = 0) (h2 : ⟪N, c⟫ = 0) :
    Spust m g e (fun _ => T) (fun _ => N) (fun t => r₀ + t • v₀ + (t ^ 2 / 2 / m) • c) (fun t => v₀ + (t / m) • c) (fun _ => (1 / m) • c) :=
  ⟨he, by rw [← hc]; exact telo_k hm c r₀ v₀, continuous_const, fun t => by rw [inner_add_right, inner_smul_right, h1, h2]; simp⟩
/-- Vsako gladko gibanje je mogoče s primerno silo T.
pomozno -/
theorem spust_p (m g : ℝ) {e : E} (he : ‖e‖ = 1) {r v a : ℝ → E} (h1 : ∀ t, HasDerivAt r (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) (h3 : Continuous a) :
    Spust m g e (fun t => m • a t + (m * g) • e) (fun _ => 0) r v a :=
  ⟨he, ⟨h1, h2, fun t => by simp, by fun_prop⟩, by fun_prop, fun t => by simp⟩

/-! ## Najprej en primer -/

/-- Kovček pri spustu brez trenja (sila klančine N je pravokotna na gibanje, oblika poljubna) z višine 0,80 m: mgh ≈ 78,5 J, v = √(2gh) ≈ 3,96 m/s;
hitrost velja za vsako maso.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kovcek-po-klancini
besedilo: »Lukov kovček izračunajmo kar z ohranitvijo energije, ki jo poznaš iz gimnazije: masa $10\,\mathrm{kg}$, višina odra $0{,}80\,\mathrm{m}$, kovček zdrsne iz mirovanja, trenje zanemarimo. Normalna sila klančine je ves čas pravokotna na gibanje in ne opravi dela, zato kovček vso izgubljeno potencialno energijo $mgh = 10 \cdot 9{,}81 \cdot 0{,}80\,\mathrm{J} \approx 78{,}5\,\mathrm{J}$ dobi kot kinetično. Iz $\tfrac{1}{2}mv^2 = mgh$ sledi $v = \sqrt{2gh} = \sqrt{2 \cdot 9{,}81 \cdot 0{,}80}\,\mathrm{m/s} \approx 3{,}96\,\mathrm{m/s}$. Masa se pokrajša, oblika klančine pa v računu sploh ne nastopa. Spodaj korak za korakom posplošimo, zakaj tak račun deluje: od dela sile prek potencialne energije do ohranitve energije in nato do gibalne količine, ki ureja trke.« -/
theorem kovcek_po_klancini (m : ℝ) (e : E) (N r v a : ℝ → E) (t₁ t₂ : ℝ) (hm : 0 < m) (h : Spust m 9.81 e (fun _ => 0) N r v a) (h1 : v t₁ = 0)
    (h2 : ⟪r t₁, e⟫ - ⟪r t₂, e⟫ = 0.80) : Wk m ‖v t₂‖ = m * 9.81 * 0.80 ∧ |(10 * 9.81 * 0.80 : ℝ) - 78.5| < 0.05 ∧ ‖v t₂‖ = √(2 * 9.81 * 0.80) ∧
      |‖v t₂‖ - 3.96| < 0.005 := by
  have k := en h t₁ t₂
  rw [delo_nic, h1, norm_zero] at k
  have w : Wk m ‖v t₂‖ = m * 9.81 * 0.80 := by rw [← h2]; simp only [Wk] at k ⊢; linarith
  have s : ‖v t₂‖ = √(2 * 9.81 * 0.80) := by
    refine (koren_je (norm_nonneg _) ?_).symm
    rw [Wk] at w; exact mul_left_cancel₀ hm.ne' (by linarith)
  obtain ⟨a1, a2⟩ := koren_med (u := 2 * 9.81 * 0.80) (lo := 3.961) (hi := 3.962) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨w, by rw [abs_lt]; norm_num, s, by rw [s]; exact med (by linarith) (by linarith)⟩
/-- pomozno -/
theorem pad (m : ℝ) (hm : m ≠ 0) (g : ℝ) : Spust m g (1 : ℝ) (fun _ => 0) (fun _ => 0) (fun t => 0 + t • 0 + (t ^ 2 / 2 / m) • (-(m * g))) (fun t => 0 + (t / m) • (-(m * g)))
    (fun _ => (1 / m) • (-(m * g))) := spust_k hm g (by simp) (by simp) (by simp) (by simp)
example := kovcek_po_klancini 10 1 _ _ _ _ 0 (√(2 * 0.80 / 9.81)) (by norm_num) (pad 10 (by norm_num) 9.81) (by simp) (by
  simp only [smul_eq_mul, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2 * 0.80 / 9.81)]; norm_num [real_inner_eq_re_inner])

/-! ## Delo in moč -/

/-- Zgled gibanja po premici s hitrostjo v₀.
pomozno -/
theorem premo (v₀ : E) (t : ℝ) : HasDerivAt (fun t : ℝ => t • v₀) v₀ t := by simpa using (hasDerivAt_id' t).smul_const v₀

/-- Stalna sila: ∫ F·dr = F·Δr = |F||Δr|cos φ, φ je kot med silo in premikom.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#delo-stalne-sile
besedilo: »$$A = \vec{F}\cdot\Delta\vec{r} = F\,\Delta r\cos\varphi,$$« -/
theorem delo_stalne_sile (F : E) (r v : ℝ → E) (t₁ t₂ : ℝ) (h : ∀ t, HasDerivAt r (v t) t) (hv : Continuous v) :
    delo (fun _ => F) v t₁ t₂ = ⟪F, r t₂ - r t₁⟫ ∧ ⟪F, r t₂ - r t₁⟫ = ‖F‖ * ‖r t₂ - r t₁‖ * cos (angle F (r t₂ - r t₁)) :=
  ⟨delo_stalna F h hv t₁ t₂, by rw [← cos_angle_mul_norm_mul_norm]; ring⟩
example := delo_stalne_sile (2 : ℝ) _ _ 0 3 (premo (5 : ℝ)) continuous_const

/-- Predznak dela: φ < 90° pozitivno, φ > 90° negativno, φ = 90° nič; pri kroženju (|r| stalen, sila proti središču) je delo nič.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#predznak-dela
besedilo: »Delo je pozitivno, če ima sila komponento v smeri gibanja, negativno, če ima komponento proti gibanju (trenje), in nič, če je sila pravokotna na premik (normalna sila podlage, sila pri enakomernem kroženju). Splošno« -/
theorem predznak_dela (F d : E) (hF : F ≠ 0) (hd : d ≠ 0) (r v : ℝ → E) (c : ℝ → ℝ) (R t₁ t₂ : ℝ) (h : ∀ t, HasDerivAt r (v t) t) (hR : ∀ t, ‖r t‖ = R) :
    (0 < ⟪F, d⟫ ↔ angle F d < π / 2) ∧ (⟪F, d⟫ < 0 ↔ π / 2 < angle F d) ∧ (⟪F, d⟫ = 0 ↔ angle F d = π / 2) ∧ delo (fun t => -c t • r t) v t₁ t₂ = 0 := by
  have p := pi_pos
  have n : 0 < ‖F‖ * ‖d‖ := mul_pos (norm_pos_iff.2 hF) (norm_pos_iff.2 hd)
  have e := cos_angle_mul_norm_mul_norm F d
  have a0 := angle_nonneg F d; have a1 := angle_le_pi F d
  have s1 : angle F d < π / 2 → 0 < ⟪F, d⟫ := fun h => by rw [← e]; exact mul_pos (cos_pos_of_mem_Ioo ⟨by linarith, h⟩) n
  have s2 : π / 2 < angle F d → ⟪F, d⟫ < 0 := fun h => by
    rw [← e]; exact mul_neg_of_neg_of_pos (cos_neg_of_pi_div_two_lt_of_lt h (by linarith)) n
  have s3 : ⟪F, d⟫ = 0 ↔ angle F d = π / 2 := inner_eq_zero_iff_angle_eq_pi_div_two F d
  refine ⟨⟨fun h => ?_, s1⟩, ⟨fun h => ?_, s2⟩, s3, ?_⟩
  · rcases lt_trichotomy (angle F d) (π / 2) with k | k | k
    · exact k
    · linarith [s3.2 k]
    · linarith [s2 k]
  · rcases lt_trichotomy (angle F d) (π / 2) with k | k | k
    · linarith [s1 k]
    · linarith [s3.2 k]
    · exact k
  · have o : ∀ t, ⟪r t, v t⟫ = 0 := fun t => by
      have k := (h t).norm_sq
      rw [show (fun t => ‖r t‖ ^ 2) = fun _ => R ^ 2 from funext fun t => by rw [hR]] at k
      linarith [k.unique (hasDerivAt_const t (R ^ 2))]
    simp [delo, inner_smul_left, o]
example := predznak_dela (1 : ℝ) 2 one_ne_zero two_ne_zero (fun _ => 3) (fun _ => 0) (fun t => t) 3 0 1 (fun t => hasDerivAt_const t 3) (fun t => by norm_num)

/-- Krivuljni integral sile F(r) je odvisen od krivulje, ne od tega, kako hitro jo preletimo: gibanje r(φ(t)) da isto delo.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#krivuljni-integral
besedilo: »$$A = \int_{\vec{r}_1}^{\vec{r}_2} \vec{F}\cdot\mathrm{d}\vec{r}.$$« -/
theorem krivuljni_integral (F : E → E) (r r' : ℝ → E) (φ φ' : ℝ → ℝ) (t₁ t₂ : ℝ) (hF : Continuous F) (h : ∀ u, HasDerivAt r (r' u) u) (h' : Continuous r')
    (hφ : ∀ t, HasDerivAt φ (φ' t) t) (hφ' : Continuous φ') :
    (∀ t, HasDerivAt (fun t => r (φ t)) (φ' t • r' (φ t)) t) ∧
      delo (fun t => F (r (φ t))) (fun t => φ' t • r' (φ t)) t₁ t₂ = delo (fun u => F (r u)) r' (φ t₁) (φ t₂) := by
  refine ⟨fun t => (h (φ t)).scomp t (hφ t), ?_⟩
  rw [delo, delo, ← intervalIntegral.integral_comp_mul_deriv (g := fun u => ⟪F (r u), r' u⟫) (fun t _ => hφ t) hφ'.continuousOn ((hF.comp (zv h)).inner h')]
  refine intervalIntegral.integral_congr fun t _ => ?_
  simp only [Function.comp, inner_smul_right]; ring
example := krivuljni_integral (fun x : ℝ => x) _ _ (fun t => t ^ 2) (fun t => 2 * t) 0 1 continuous_id (premo (5 : ℝ)) continuous_const
  (fun t => by simpa using hasDerivAt_pow 2 t) (by fun_prop)

/-- pomozno -/
theorem int_k (k x : ℝ) : ∫ y in (0 : ℝ)..x, k * y = 1 / 2 * k * x ^ 2 := by
  rw [intervalIntegral.integral_const_mul, integral_id]; ring

/-- V eni razsežnosti je delo ploščina pod grafom F(x) med začetno in končno lego; za raztezanje vzmeti s silo kx' je delo ½kx².
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#delo-vzmeti
besedilo: »V eni razsežnosti je to ploščina pod grafom $F(x)$. Vzmet deluje s silo $F = -kx$; da jo raztegnemo za $x$, moramo delovati s silo $kx'$ pri vsakem vmesnem raztezku $x'$, zato je potrebno delo $A = \int_0^x kx'\,\mathrm{d}x' = \tfrac{1}{2}kx^2$.« -/
theorem delo_vzmeti (F : ℝ → ℝ) (x v : ℝ → ℝ) (t₁ t₂ k s : ℝ) (hF : Continuous F) (h : ∀ t, HasDerivAt x (v t) t) (hv : Continuous v) :
    delo (fun t => F (x t)) v t₁ t₂ = ∫ y in x t₁..x t₂, F y ∧ ∫ y in (0 : ℝ)..s, k * y = 1 / 2 * k * s ^ 2 ∧
      (x t₁ = 0 → x t₂ = s → delo (fun t => k * x t) v t₁ t₂ = 1 / 2 * k * s ^ 2) := by
  have g : ∀ F : ℝ → ℝ, Continuous F → delo (fun t => F (x t)) v t₁ t₂ = ∫ y in x t₁..x t₂, F y := fun F hF => by
    rw [← intervalIntegral.integral_comp_mul_deriv (f := x) (f' := v) (fun t _ => h t) hv.continuousOn hF, delo]
    refine intervalIntegral.integral_congr fun t _ => ?_
    simp [mul_comm]
  exact ⟨g F hF, int_k k s, fun h1 h2 => by rw [g (fun y => k * y) (by fun_prop), h1, h2, int_k]⟩
example := delo_vzmeti (fun y => y ^ 2) _ _ 0 3 200 0.1 (by fun_prop) (premo (5 : ℝ)) continuous_const

/-- Nošenje torbe: sila roke navzgor (vzdolž e), gibanje ves čas vodoravno; kot je 90° in delo nič, čeprav sila ni nič.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#torba
besedilo: »Ne. Roka drži torbo s silo navpično navzgor, premik pa je vodoraven, zato je $\cos\varphi = \cos 90^\circ = 0$ in $A = 0$. Utrujenost« -/
theorem torba (f : ℝ) (e : E) (r v : ℝ → E) (t₁ t₂ : ℝ) (hf : 0 < f) (he : ‖e‖ = 1) (h : ∀ t, HasDerivAt r (v t) t) (hv : Continuous v)
    (hvod : ∀ t, ⟪e, v t⟫ = 0) : ‖f • e‖ = f ∧ delo (fun _ => f • e) v t₁ t₂ = 0 ∧ angle (f • e) (r t₂ - r t₁) = π / 2 ∧ cos (angle (f • e) (r t₂ - r t₁)) = 0 := by
  have d : delo (fun _ => f • e) v t₁ t₂ = 0 := by simp [delo, inner_smul_left, hvod]
  have k := delo_stalna (f • e) h hv t₁ t₂
  have a : angle (f • e) (r t₂ - r t₁) = π / 2 := (inner_eq_zero_iff_angle_eq_pi_div_two _ _).1 (by rw [← k, d])
  exact ⟨by rw [norm_smul, he, mul_one, Real.norm_of_nonneg hf.le], d, a, by rw [a, cos_pi_div_two]⟩
/-- pomozno -/
theorem skal2 (x y x' y' : ℝ) : ⟪(!₂[x, y] : EuclideanSpace ℝ (Fin 2)), !₂[x', y']⟫ = x * x' + y * y' := by
  simp [PiLp.inner_apply, Fin.sum_univ_two]; ring
/-- pomozno -/
theorem norma2 (x y : ℝ) : ‖(!₂[x, y] : EuclideanSpace ℝ (Fin 2))‖ = √(x ^ 2 + y ^ 2) := by
  rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two]
example := torba 50 (!₂[0, 1] : EuclideanSpace ℝ (Fin 2)) _ _ 0 9 (by norm_num) (by rw [norma2]; norm_num) (premo (!₂[2, 0] : EuclideanSpace ℝ (Fin 2))) continuous_const (fun _ => by rw [skal2]; norm_num)

/-- Moč je odvod opravljenega dela po času in je enaka F·v.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#moc
besedilo: »Moč je delo na časovno enoto: $P = \mathrm{d}A/\mathrm{d}t$. Ker je $\mathrm{d}A = \vec{F}\cdot\mathrm{d}\vec{r}$ in $\mathrm{d}\vec{r} = \vec{v}\,\mathrm{d}t$, je $P = \vec{F}\cdot\vec{v}$. Enota« -/
theorem moc (F r v : ℝ → E) (t₀ t : ℝ) (hF : Continuous F) (_hr : ∀ t, HasDerivAt r (v t) t) (hv : Continuous v) :
    HasDerivAt (fun t => delo F v t₀ t) ⟪F t, v t⟫ t := by
  have c : Continuous fun t => ⟪F t, v t⟫ := hF.inner hv
  exact intervalIntegral.integral_hasDerivAt_right (c.intervalIntegrable _ _) (c.stronglyMeasurableAtFilter _ _) c.continuousAt
example := moc (fun t : ℝ => t) _ _ 0 3 continuous_id (premo (5 : ℝ)) continuous_const

/-! ## Energija -/

/-- Zgled: dve sili po 5 N na telo z maso 2 kg.
pomozno -/
theorem telo_z2 : Telo 2 (fun t => ∑ i : Fin 2, (fun (_ : Fin 2) (_ : ℝ) => (5 : ℝ)) i t) (fun t => 0 + t • (0 : ℝ) + (t ^ 2 / 2 / 2) • 10) (fun t => 0 + (t / 2) • 10)
    (fun _ => ((1 / 2 : ℝ)) • 10) :=
  ⟨(telo_k two_ne_zero (10 : ℝ) 0 0).hr, (telo_k two_ne_zero (10 : ℝ) 0 0).hv, fun t => by simp; norm_num, by fun_prop⟩

/-- Izrek o kinetični energiji: vsota del vseh sil na telo s stalno maso je sprememba ½mv².
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kineticna-energija
besedilo: »**Izrek o kinetični energiji:** naj na točkasto telo s stalno maso $m$ deluje več sil in naj se telo premakne iz lege 1 (hitrost $v_1$) v lego 2 (hitrost $v_2$). Potem je delo rezultante vseh sil« -/
theorem kineticna_energija {ι : Type*} [Fintype ι] (m : ℝ) (F : ι → ℝ → E) (r v a : ℝ → E) (hF : ∀ i, Continuous (F i)) (h : Telo m (fun t => ∑ i, F i t) r v a)
    (t₁ t₂ : ℝ) : ∑ i, delo (F i) v t₁ t₂ = 1 / 2 * m * ‖v t₂‖ ^ 2 - 1 / 2 * m * ‖v t₁‖ ^ 2 := by
  rw [← Wk, ← Wk, ← wk h t₁ t₂]
  simp only [delo, sum_inner]
  exact (intervalIntegral.integral_finsetSum fun i _ => ((hF i).inner (zv h.hv)).intervalIntegrable _ _).symm
example := kineticna_energija 2 _ _ _ _ (fun _ => continuous_const) telo_z2 0 3

/-- Delo rezultante vseh sil je ΔW_k = ½mv₂² − ½mv₁²; pri pozitivni masi se hitrost poveča natanko tedaj, ko je to delo pozitivno.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#izrek-delo
besedilo: »$$A_{\text{vseh sil}} = \Delta W_k = \tfrac{1}{2}mv_2^2 - \tfrac{1}{2}mv_1^2.$$« -/
theorem izrek_delo (m : ℝ) (R r v a : ℝ → E) (hm : 0 < m) (h : Telo m R r v a) (t₁ t₂ : ℝ) :
    delo R v t₁ t₂ = 1 / 2 * m * ‖v t₂‖ ^ 2 - 1 / 2 * m * ‖v t₁‖ ^ 2 ∧ (0 < delo R v t₁ t₂ ↔ ‖v t₁‖ < ‖v t₂‖) := by
  have e := wk h t₁ t₂
  simp only [Wk] at e
  refine ⟨e, ?_⟩
  rw [e, sub_pos, mul_lt_mul_iff_right₀ (by positivity), sq_lt_sq₀ (norm_nonneg _) (norm_nonneg _)]
example := izrek_delo 2 _ _ _ _ two_pos (telo_k two_ne_zero (10 : ℝ) 0 0) 0 3

/-- Dokaz: moč rezultante R·v = m v·a je odvod ½mv², integral od t₁ do t₂ pa njena sprememba.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#izrek-dokaz
besedilo: »*Dokaz.* Iz $\sum\vec{F} = m\,\mathrm{d}\vec{v}/\mathrm{d}t$ in $\mathrm{d}\vec{r} = \vec{v}\,\mathrm{d}t$ sledi $\sum\vec{F}\cdot\mathrm{d}\vec{r} = m\vec{v}\cdot\mathrm{d}\vec{v} = \mathrm{d}\left(\tfrac{1}{2}mv^2\right)$. Integral od lege 1 do lege 2 da $A_{\text{vseh sil}} = \tfrac{1}{2}mv_2^2 - \tfrac{1}{2}mv_1^2$.« -/
theorem izrek_dokaz (m : ℝ) (R r v a : ℝ → E) (h : Telo m R r v a) (t₁ t₂ : ℝ) :
    (∀ t, ⟪R t, v t⟫ = m * ⟪v t, a t⟫ ∧ HasDerivAt (fun t => 1 / 2 * m * ‖v t‖ ^ 2) ⟪R t, v t⟫ t) ∧
      ∫ t in t₁..t₂, ⟪R t, v t⟫ = 1 / 2 * m * ‖v t₂‖ ^ 2 - 1 / 2 * m * ‖v t₁‖ ^ 2 :=
  ⟨fun t => ⟨by rw [h.N, inner_smul_left, real_inner_comm]; simp, wk_odv h t⟩, wk h t₁ t₂⟩
example := izrek_dokaz 2 _ _ _ _ (telo_k two_ne_zero (10 : ℝ) 0 0) 0 3

/-! ### Potencialna energija -/

/-- Delo konservativne sile je razlika potencialnih energij v krajiščih.
pomozno -/
theorem pot_delo {F : E → E} {W : E → ℝ} (h : Potencialna F W) {r v : ℝ → E} (hr : ∀ t, HasDerivAt r (v t) t) (hv : Continuous v) (t₁ t₂ : ℝ) :
    delo (fun t => F (r t)) v t₁ t₂ = W (r t₁) - W (r t₂) := by
  have d : ∀ t, HasDerivAt (fun t => -W (r t)) ⟪F (r t), v t⟫ t := fun t =>
    ((h.hW (r t)).comp_hasDerivAt t (hr t)).neg.congr_deriv (by simp)
  rw [delo, intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => d t) (((h.hF.comp (zv hr)).inner hv).intervalIntegrable _ _)]; ring
/-- Vzmet: W = ½kx².
pomozno -/
theorem vz_pot (k : ℝ) : Potencialna (fun x : ℝ => -k * x) (fun x => 1 / 2 * k * x ^ 2) where
  hF := by fun_prop
  hW x := by
    have := ((hasDerivAt_pow 2 x).const_mul (1 / 2 * k)).hasFDerivAt
    convert this using 1
    ext; simp; ring

/-- Predpostavimo, da ima sila potencial W (dW = −F·dr); da obstaja, če je delo po sklenjenih poteh nič, dokaže `gradient`. Tedaj je delo enako po
vseh poteh med istima legama, po sklenjeni poti nič; W_p(r) = −∫F·dr od referenčne lege, A = −ΔW_p.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#konservativna-sila
besedilo: »**4. Konservativne sile in potencialna energija.** Sila $\vec{F}(\vec{r})$, ki je odvisna le od lege, je **konservativna**, če je njeno delo med poljubnima legama enako po vseh poteh; enakovredno: delo po vsaki sklenjeni poti je nič (teža, sila vzmeti, gravitacija, električna sila). Za takšno silo izberemo referenčno lego $\vec{r}_0$ in definiramo **potencialno energijo** $W_p(\vec{r}) = -\int_{\vec{r}_0}^{\vec{r}}\vec{F}\cdot\mathrm{d}\vec{r}$; tedaj je $A_{\text{kons}} = -\Delta W_p$:« -/
theorem konservativna_sila (F : E → E) (W : E → ℝ) (h : Potencialna F W) (r v q w : ℝ → E) (hr : ∀ t, HasDerivAt r (v t) t) (hv : Continuous v)
    (hq : ∀ t, HasDerivAt q (w t) t) (hw : Continuous w) (t₁ t₂ s₁ s₂ : ℝ) (h1 : r t₁ = q s₁) :
    delo (fun t => F (r t)) v t₁ t₂ = -(W (r t₂) - W (r t₁)) ∧ (r t₂ = q s₂ → delo (fun t => F (r t)) v t₁ t₂ = delo (fun t => F (q t)) w s₁ s₂) ∧
      (r t₂ = r t₁ → delo (fun t => F (r t)) v t₁ t₂ = 0) ∧ (W (r t₁) = 0 → W (r t₂) = -delo (fun t => F (r t)) v t₁ t₂) := by
  have e := pot_delo h hr hv t₁ t₂
  refine ⟨by rw [e]; ring, fun h2 => by rw [e, pot_delo h hq hw, h1, h2], fun h2 => by rw [e, h2, sub_self], fun h0 => by rw [e, h0]; ring⟩
example := konservativna_sila _ _ (vz_pot 3) _ _ _ _ (premo (5 : ℝ)) continuous_const (premo (7 : ℝ)) continuous_const 0 7 0 5 (by simp)

/-- Teža ob površju: W_p(h) = −∫₀ʰ (−mg) dz = mgh.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#potencialna-teza
besedilo: »teža ob površju ($F_z = -mg$, os $z$ navzgor, referenca $z = 0$): $W_p = -\int_0^h(-mg)\,\mathrm{d}z = mgh$,« -/
theorem potencialna_teza (m g h : ℝ) : -∫ _z in (0 : ℝ)..h, -(m * g) = m * g * h := by
  rw [intervalIntegral.integral_const, smul_eq_mul]; ring

/-- Vzmet: W_p(x) = −∫₀ˣ (−kx') dx' = ½kx²; ta funkcija je res potencialna energija sile −kx.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#potencialna-vzmet
besedilo: »prožnostna energija vzmeti (referenca $x = 0$): $W_p = \tfrac{1}{2}kx^2$,« -/
theorem potencialna_vzmet (k x : ℝ) : -∫ y in (0 : ℝ)..x, -(k * y) = 1 / 2 * k * x ^ 2 ∧ Potencialna (fun x : ℝ => -k * x) (fun x => 1 / 2 * k * x ^ 2) :=
  ⟨by rw [intervalIntegral.integral_neg, int_k, neg_neg], vz_pot k⟩

/-- Gravitacija z referenco v neskončnosti: −∫ od R do r sile −GmM/r'² gre za R → ∞ proti −GmM/r.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#potencialna-gravitacija
besedilo: »gravitacija (referenca v neskončnosti): $W_p = -\int_\infty^r\left(-\dfrac{GmM}{r'^2}\right)\mathrm{d}r' = -G\dfrac{mM}{r}$.« -/
theorem potencialna_gravitacija (G m M r : ℝ) (hr : 0 < r) :
    Tendsto (fun R => -∫ x in R..r, -(G * m * M / x ^ 2)) atTop (𝓝 (-(G * (m * M / r)))) := by
  have e : ∀ᶠ R in atTop, G * m * M * R⁻¹ - G * m * M / r = -∫ x in R..r, -(G * m * M / x ^ 2) := by
    filter_upwards [eventually_gt_atTop r] with R hR
    have pos : ∀ x ∈ Set.uIcc R r, 0 < x := fun x hx => by rw [Set.uIcc_of_ge hR.le] at hx; linarith [hx.1]
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun x => G * m * M * x⁻¹)]
    · field_simp; ring
    · intro x hx
      exact ((hasDerivAt_inv (pos x hx).ne').const_mul (G * m * M)).congr_deriv (by field_simp)
    · refine ContinuousOn.intervalIntegrable fun x hx => ContinuousAt.continuousWithinAt ?_
      have := (pos x hx).ne'
      fun_prop (disch := positivity)
  refine Tendsto.congr' e ?_
  have := (tendsto_inv_atTop_zero.const_mul (G * m * M)).sub_const (G * m * M / r)
  rw [mul_zero, zero_sub] at this
  convert this using 2; ring
example := potencialna_gravitacija 6.67e-11 5 6e24 6.4e6 (by norm_num)

/-! ### Ohranitev mehanske energije -/

/-- Telo pod konservativno silo F(r) in ostalimi silami N: ΔW_k + ΔW_p = A'.
pomozno -/
theorem en_pot {m : ℝ} {F : E → E} {W : E → ℝ} {N r v a : ℝ → E} (hW : Potencialna F W) (hN : Continuous N) (h : Telo m (fun t => F (r t) + N t) r v a) (t₁ t₂ : ℝ) :
    (Wk m ‖v t₂‖ - Wk m ‖v t₁‖) + (W (r t₂) - W (r t₁)) = delo N v t₁ t₂ := by
  have k := wk h t₁ t₂
  have hv := zv h.hv
  have s : delo (fun t => F (r t) + N t) v t₁ t₂ = delo (fun t => F (r t)) v t₁ t₂ + delo N v t₁ t₂ := by
    simp only [delo, inner_add_left]
    exact intervalIntegral.integral_add (((hW.hF.comp (zv h.hr)).inner hv).intervalIntegrable _ _) ((hN.inner hv).intervalIntegrable _ _)
  rw [s, pot_delo hW h.hr hv] at k; linarith
/-- Zgled: utež z maso 1 kg na vzmeti s k = 1 N/m niha kot sin t.
pomozno -/
theorem nihaj : Telo 1 (fun t => (fun x : ℝ => -1 * x) (sin t) + (fun _ => 0) t) sin cos (fun t => -sin t) :=
  ⟨hasDerivAt_sin, hasDerivAt_cos, fun t => by simp, by fun_prop⟩

/-- Če ostale sile ne opravljajo dela (N·v = 0), je W_k + W_p stalna.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#ohranitev-energije
besedilo: »**5. Izrek o ohranitvi mehanske energije.** Če so vse sile, ki opravljajo delo na telo, konservativne (delo ostalih sil je $A' = 0$), potem je **mehanska energija** $W_k + W_p$ stalna. *Dokaz.* Delo vseh sil razdelimo: $A_{\text{vseh sil}} = A_{\text{kons}} + A' = -\Delta W_p + A'$. Po izreku o kinetični energiji je to $\Delta W_k$, torej« -/
theorem ohranitev_energije (m : ℝ) (F : E → E) (W : E → ℝ) (N r v a : ℝ → E) (hW : Potencialna F W) (hN : Continuous N) (h : Telo m (fun t => F (r t) + N t) r v a)
    (h0 : ∀ t, ⟪N t, v t⟫ = 0) (t₁ t₂ : ℝ) : Wk m ‖v t₂‖ + W (r t₂) = Wk m ‖v t₁‖ + W (r t₁) := by
  have k := en_pot hW hN h t₁ t₂
  rw [show delo N v t₁ t₂ = 0 by simp [delo, h0]] at k; linarith
example := ohranitev_energije 1 _ _ _ _ _ _ (vz_pot 1) continuous_const nihaj (fun t => by simp) 0 3

/-- ΔW_k + ΔW_p = A', kjer je A' delo nekonservativnih sil; delo vseh sil je −ΔW_p + A'.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#energijska-enacba
besedilo: »$$\Delta W_k + \Delta W_p = A',$$« -/
theorem energijska_enacba (m : ℝ) (F : E → E) (W : E → ℝ) (N r v a : ℝ → E) (hW : Potencialna F W) (hN : Continuous N) (h : Telo m (fun t => F (r t) + N t) r v a)
    (t₁ t₂ : ℝ) : (Wk m ‖v t₂‖ - Wk m ‖v t₁‖) + (W (r t₂) - W (r t₁)) = delo N v t₁ t₂ ∧
      delo (fun t => F (r t) + N t) v t₁ t₂ = -(W (r t₂) - W (r t₁)) + delo N v t₁ t₂ := by
  have k := en_pot hW hN h t₁ t₂
  exact ⟨k, by rw [wk h]; linarith⟩
example := energijska_enacba 1 _ _ _ _ _ _ (vz_pot 1) continuous_const nihaj 0 3

/-- Pri A' = 0 je Δ(W_k + W_p) = 0; pri A' < 0 se mehanska energija zmanjša, pri A' > 0 poveča. Delo sile, ki ves čas kaže proti gibanju
(trenje, N·v ≤ 0), je ne poveča, delo sile v smeri gibanja (motor, N·v ≥ 0) pa ne zmanjša.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#trenje-in-motor
besedilo: »pri $A' = 0$ pa $\Delta(W_k + W_p) = 0$. Trenje mehansko energijo zmanjša ($A' < 0$), motor ali mišice jo povečajo ($A' > 0$).« -/
theorem trenje_in_motor (m : ℝ) (F : E → E) (W : E → ℝ) (N r v a : ℝ → E) (hW : Potencialna F W) (hN : Continuous N) (h : Telo m (fun t => F (r t) + N t) r v a)
    (t₁ t₂ : ℝ) (ht : t₁ ≤ t₂) : (delo N v t₁ t₂ = 0 → Wk m ‖v t₂‖ + W (r t₂) - (Wk m ‖v t₁‖ + W (r t₁)) = 0) ∧
      (delo N v t₁ t₂ < 0 → Wk m ‖v t₂‖ + W (r t₂) < Wk m ‖v t₁‖ + W (r t₁)) ∧
      (0 < delo N v t₁ t₂ → Wk m ‖v t₁‖ + W (r t₁) < Wk m ‖v t₂‖ + W (r t₂)) ∧
      ((∀ t, ⟪N t, v t⟫ ≤ 0) → Wk m ‖v t₂‖ + W (r t₂) ≤ Wk m ‖v t₁‖ + W (r t₁)) ∧
      ((∀ t, 0 ≤ ⟪N t, v t⟫) → Wk m ‖v t₁‖ + W (r t₁) ≤ Wk m ‖v t₂‖ + W (r t₂)) := by
  have k := en_pot hW hN h t₁ t₂
  refine ⟨fun h0 => by linarith, fun h0 => by linarith, fun h0 => by linarith, fun h0 => ?_, fun h0 => ?_⟩
  · have : delo N v t₁ t₂ ≤ 0 := by
      have : 0 ≤ ∫ t in t₁..t₂, -⟪N t, v t⟫ := intervalIntegral.integral_nonneg ht fun t _ => neg_nonneg.2 (h0 t)
      rw [intervalIntegral.integral_neg] at this; rw [delo]; linarith
    linarith
  · have : 0 ≤ delo N v t₁ t₂ := intervalIntegral.integral_nonneg ht fun t _ => h0 t
    linarith
example := trenje_in_motor 1 _ _ _ _ _ _ (vz_pot 1) continuous_const nihaj 0 3 (by norm_num)

/-! ## Gibalna količina -/

/-- pomozno -/
theorem gib_odv {m : ℝ} {R r v a : ℝ → E} (h : Telo m R r v a) (t : ℝ) : HasDerivAt (fun t => m • v t) (R t) t := by
  rw [h.N]; exact (h.hv t).const_smul m
/-- pomozno -/
theorem sunek {m : ℝ} {R r v a : ℝ → E} [CompleteSpace E] (h : Telo m R r v a) (t₁ t₂ : ℝ) : m • v t₂ - m • v t₁ = ∫ t in t₁..t₂, R t :=
  (intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => gib_odv h t) (h.hR.intervalIntegrable _ _)).symm

/-- 2. Newtonov zakon v splošni obliki: vsota sil je odvod gibalne količine G = mv.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#gibalna-kolicina
besedilo: »**6. Gibalna količina in sunek sile.** Gibalna količina je vektor $\vec{G} = m\vec{v}$, enota $\mathrm{kg\,m/s}$. Drugi Newtonov zakon v splošni obliki je $\sum\vec{F} = \mathrm{d}\vec{G}/\mathrm{d}t$. Z integriranjem« -/
theorem gibalna_kolicina (m : ℝ) (R r v a : ℝ → E) (h : Telo m R r v a) (t : ℝ) : HasDerivAt (fun t => m • v t) (R t) t := gib_odv h t
example := gibalna_kolicina 2 _ _ _ _ (telo_k two_ne_zero (10 : ℝ) 0 0) 3

/-- Izrek o gibalni količini: ΔG je sunek sile ∫R dt; pri stalni sili R₀Δt, zato je pri istem ΔG sila obratno sorazmerna s časom.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#sunek-sile
besedilo: »$$\Delta\vec{G} = \int_{t_1}^{t_2}\sum\vec{F}\,\mathrm{d}t.$$« -/
theorem sunek_sile [CompleteSpace E] (m : ℝ) (R r v a : ℝ → E) (h : Telo m R r v a) (t₁ t₂ : ℝ) :
    m • v t₂ - m • v t₁ = ∫ t in t₁..t₂, R t ∧ ∀ R₀ : E, (∀ t, R t = R₀) → m • v t₂ - m • v t₁ = (t₂ - t₁) • R₀ := by
  refine ⟨sunek h t₁ t₂, fun R₀ h0 => ?_⟩
  rw [sunek h, show R = fun _ => R₀ from funext h0, intervalIntegral.integral_const]
example := sunek_sile 2 _ _ _ _ (telo_k two_ne_zero (10 : ℝ) 0 0) 0 3

section Sis
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Notranje sile se v dvojni vsoti odštejejo v parih.
pomozno -/
theorem notranje {F : ι → ι → E} (h : ∀ i j, i ≠ j → F i j = -F j i) : ∑ i, ∑ j ∈ Finset.univ.erase i, F i j = 0 := by
  have e : ∀ F : ι → ι → E, ∑ i, ∑ j ∈ Finset.univ.erase i, F i j = ∑ i, ∑ j, if i = j then 0 else F i j := fun F =>
    Finset.sum_congr rfl fun i _ => by
      rw [← Finset.sum_erase_add _ _ (Finset.mem_univ i), ite_eq_left rfl, add_zero]
      exact Finset.sum_congr rfl fun j hj => by rw [ite_eq_right (Finset.ne_of_mem_erase hj).symm]
  have k : ∑ i, ∑ j, (if i = j then 0 else F i j) = -∑ i, ∑ j, (if i = j then 0 else F i j) := by
    conv_lhs => rw [Finset.sum_comm]
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases hij : i = j
    · simp [hij]
    · rw [ite_eq_right hij, ite_eq_right (Ne.symm hij), h j i (Ne.symm hij)]
  rw [e]
  have h2 : (2 : ℝ) • ∑ i, ∑ j, (if i = j then 0 else F i j) = 0 := by rw [two_smul]; nth_rewrite 1 [k]; exact neg_add_cancel _
  exact (smul_eq_zero.1 h2).resolve_left two_ne_zero
/-- pomozno -/
theorem sis_G {m : ι → ℝ} {Fz : ι → ℝ → E} {F : ι → ι → ℝ → E} {r v a : ι → ℝ → E} (h : Sistem m Fz F r v a) (t : ℝ) :
    HasDerivAt (fun t => ∑ i, m i • v i t) (∑ i, Fz i t) t := by
  have k : HasDerivAt (fun t => ∑ i, m i • v i t) (∑ i, m i • a i t) t := HasDerivAt.fun_sum fun i _ => (h.hv i t).const_smul (m i)
  refine k.congr_deriv ?_
  rw [Finset.sum_congr rfl fun i _ => h.N i t, Finset.sum_add_distrib, notranje fun i j hij => h.tretji i j t hij, add_zero]
/-- Zgled: telesi z masama 1 kg in 2 kg se odrivata s silo 2 N.
pomozno -/
theorem sis_prica : Sistem (![1, 2] : Fin 2 → ℝ) (fun _ _ => (0 : ℝ)) (fun i _ _ => (![2, -2] : Fin 2 → ℝ) i) (fun i t => (![2, -1] : Fin 2 → ℝ) i * (t ^ 2 / 2))
    (fun i t => (![2, -1] : Fin 2 → ℝ) i * t) (fun i _ => (![2, -1] : Fin 2 → ℝ) i) where
  hr i t := (((hasDerivAt_pow 2 t).div_const 2).const_mul _).congr_deriv (by norm_num)
  hv i t := ((hasDerivAt_id' t).const_mul _).congr_deriv (mul_one _)
  N i t := by
    have c : (Finset.univ.erase i : Finset (Fin 2)).card = 1 := by rw [Finset.card_erase_of_mem (Finset.mem_univ i)]; simp
    rw [Finset.sum_const, c]; fin_cases i <;> simp
  tretji i j t hij := by fin_cases i <;> fin_cases j <;> simp_all

/-- Če je vsota zunanjih sil nič, je celotna gibalna količina pred dogodkom (t₁) in po njem (t₂) enaka.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#ohranitev-gibalne
besedilo: »$$\sum_i m_i\vec{v}_i = \sum_i m_i\vec{v}_i\,'.$$« -/
theorem ohranitev_gibalne (m : ι → ℝ) (Fz : ι → ℝ → E) (F : ι → ι → ℝ → E) (r v a : ι → ℝ → E) (h : Sistem m Fz F r v a) (h0 : ∀ t, ∑ i, Fz i t = 0)
    (t₁ t₂ : ℝ) : ∑ i, m i • v i t₁ = ∑ i, m i • v i t₂ := konst (fun t => (sis_G h t).congr_deriv (h0 t)) t₁ t₂
example := ohranitev_gibalne _ _ _ _ _ _ sis_prica (fun t => by simp) 0 3

/-- Dokaz: v odvodu ΣG notranje sile odpadejo v parih (3. Newtonov zakon) in ostane vsota zunanjih sil; če je nič le njena komponenta v smeri u,
se ohranja le ta komponenta gibalne količine.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#dokaz-gibalna
besedilo: »*Dokaz.* $\dfrac{\mathrm{d}}{\mathrm{d}t}\sum_i\vec{G}_i = \sum_i\vec{F}_i^{\text{zun}} + \sum_i\sum_{j\neq i}\vec{F}_{ij}$. Po tretjem Newtonovem zakonu je $\vec{F}_{ij} = -\vec{F}_{ji}$, zato se v dvojni vsoti členi odštejejo v parih in ostane $\mathrm{d}\vec{G}/\mathrm{d}t = \sum\vec{F}^{\text{zun}} = 0$. Enačba je vektorska: če je nič le ena komponenta zunanjih sil (na primer vodoravna), se ohranja le ta komponenta $\vec{G}$.« -/
theorem dokaz_gibalna (m : ι → ℝ) (Fz : ι → ℝ → E) (F : ι → ι → ℝ → E) (r v a : ι → ℝ → E) (h : Sistem m Fz F r v a) (u : E) :
    (∀ t, ∑ i, ∑ j ∈ Finset.univ.erase i, F i j t = 0) ∧ (∀ t, HasDerivAt (fun t => ∑ i, m i • v i t) (∑ i, Fz i t) t) ∧
      ((∀ t, ⟪∑ i, Fz i t, u⟫ = 0) → ∀ t s, ⟪∑ i, m i • v i t, u⟫ = ⟪∑ i, m i • v i s, u⟫) :=
  ⟨fun t => notranje fun i j hij => h.tretji i j t hij, sis_G h, fun h0 t s =>
    konst (fun t => ((sis_G h t).inner ℝ (hasDerivAt_const t u)).congr_deriv (by simp [h0])) t s⟩
example := dokaz_gibalna _ _ _ _ _ _ sis_prica 1

/-- Masno središče: G = m_cel v_ms, m_cel a_ms = ΣF_zun; brez zunanjih sil se giblje premo enakomerno.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#masno-sredisce
besedilo: »**9. Masno središče.** Za sistem teles definiramo masno središče $\vec{r}_{ms} = \sum m_i\vec{r}_i / \sum m_i$. Z odvajanjem dobimo $\vec{G} = m_{\text{cel}}\vec{v}_{ms}$, iz dokaza v točki 7 pa $m_{\text{cel}}\vec{a}_{ms} = \sum\vec{F}^{\text{zun}}$. Masno središče sistema brez zunanjih sil se zato giblje premo enakomerno, kar koli se dogaja med telesi.« -/
theorem masno_sredisce (m : ι → ℝ) (Fz : ι → ℝ → E) (F : ι → ι → ℝ → E) (r v a : ι → ℝ → E) (h : Sistem m Fz F r v a) (hM : ∑ i, m i ≠ 0)
    (rs vs as : ℝ → E) (hr : ∀ t, rs t = (∑ i, m i)⁻¹ • ∑ i, m i • r i t) (hv : ∀ t, HasDerivAt rs (vs t) t) (ha : ∀ t, HasDerivAt vs (as t) t) (t : ℝ) :
    ∑ i, m i • v i t = (∑ i, m i) • vs t ∧ (∑ i, m i) • as t = ∑ i, Fz i t ∧ ((∀ t, ∑ i, Fz i t = 0) → vs t = vs 0 ∧ rs t = rs 0 + t • vs 0) := by
  have e : ∀ t, vs t = (∑ i, m i)⁻¹ • ∑ i, m i • v i t := fun t => (hv t).unique (by
    rw [show rs = fun t => (∑ i, m i)⁻¹ • ∑ i, m i • r i t from funext hr]
    exact (HasDerivAt.fun_sum fun i _ => (h.hr i t).const_smul (m i)).const_smul _)
  have e2 : ∀ t, as t = (∑ i, m i)⁻¹ • ∑ i, Fz i t := fun t => (ha t).unique (by
    rw [show vs = fun t => (∑ i, m i)⁻¹ • ∑ i, m i • v i t from funext e]; exact (sis_G h t).const_smul _)
  refine ⟨by rw [e, smul_inv_smul₀ hM], by rw [e2, smul_inv_smul₀ hM], fun h0 => ?_⟩
  have c : ∀ t, vs t = vs 0 := fun t => konst (fun t => (ha t).congr_deriv (by rw [e2, h0, smul_zero])) t 0
  refine ⟨c t, ?_⟩
  have := konst (f := fun t => rs t - t • vs 0) (fun t => ((hv t).sub (premo (vs 0) t)).congr_deriv (by rw [c, sub_self])) t 0
  simp only [zero_smul, sub_zero] at this
  rw [← this]; abel
example := masno_sredisce _ _ _ _ _ _ sis_prica (by simp [Fin.sum_univ_two]; norm_num) (fun _ => 0) (fun _ => 0) (fun _ => 0)
  (fun t => by simp [Fin.sum_univ_two]) (fun t => hasDerivAt_const t 0) (fun t => hasDerivAt_const t 0) 3
end Sis

/-! ## Trki -/

/-- Popolnoma neprožni trk: telesi imata po trku skupno hitrost v' = (m₁v₁ + m₂v₂)/(m₁ + m₂).
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#skupna-hitrost
besedilo: »Pri popolnoma neprožnem trku je skupna hitrost $\vec{v}\,' = \dfrac{m_1\vec{v}_1 + m_2\vec{v}_2}{m_1 + m_2}$.« -/
theorem skupna_hitrost (m₁ m₂ : ℝ) (v₁ v₂ w : E) (h1 : 0 < m₁) (h2 : 0 < m₂) (h : Trk m₁ m₂ v₁ v₂ w w) : w = (m₁ + m₂)⁻¹ • (m₁ • v₁ + m₂ • v₂) := by
  rw [Trk, ← add_smul] at h
  rw [h, inv_smul_smul₀ (by positivity)]
example := skupna_hitrost 1 3 (4 : ℝ) 0 1 (by norm_num) (by norm_num) (by norm_num [Trk])

/-- Iz ohranitvenih zakonov za čelni prožni trk sledita hitrosti po trku; obratno ju ti hitrosti izpolnita.
pomozno -/
theorem prozni {m₁ m₂ v₁ u₁ u₂ : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ 0) :
    Prozni m₁ m₂ v₁ u₁ u₂ ↔ u₁ = (m₁ - m₂) / (m₁ + m₂) * v₁ ∧ u₂ = 2 * m₁ / (m₁ + m₂) * v₁ := by
  have s : m₁ + m₂ ≠ 0 := by positivity
  constructor
  · rintro ⟨hG, hW, hne⟩
    have a : m₁ * (v₁ - u₁) = m₂ * u₂ := by linarith
    have b : m₁ * (v₁ - u₁) * (v₁ + u₁) = m₁ * (v₁ - u₁) * u₂ := by simp only [Wk] at hW; rw [a]; linear_combination 2 * hW - (v₁ + u₁) * a
    have c : v₁ + u₁ = u₂ := mul_left_cancel₀ (mul_ne_zero h1.ne' (sub_ne_zero.2 hne.symm)) b
    have d : u₁ * (m₁ + m₂) = (m₁ - m₂) * v₁ := by rw [← c] at a; linarith
    have d' : u₁ = (m₁ - m₂) / (m₁ + m₂) * v₁ := by field_simp; linarith
    exact ⟨d', by rw [← c, d']; field_simp; ring⟩
  · rintro ⟨rfl, rfl⟩
    refine ⟨by field_simp; ring, by simp only [Wk]; field_simp; ring, fun h => ?_⟩
    have : (m₁ - m₂) / (m₁ + m₂) = 1 := mul_right_cancel₀ hv (by rw [h, one_mul])
    rw [div_eq_one_iff_eq s] at this; linarith

/-- Čelni prožni trk z mirujočim telesom: v₁' = (m₁ − m₂)/(m₁ + m₂)·v₁ in v₂' = 2m₁/(m₁ + m₂)·v₁.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#prozni-trk
besedilo: »$$v_1' = \frac{m_1 - m_2}{m_1 + m_2}\,v_1, \qquad v_2' = \frac{2m_1}{m_1 + m_2}\,v_1.$$« -/
theorem prozni_trk (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ 0) (h : Prozni m₁ m₂ v₁ u₁ u₂) :
    u₁ = (m₁ - m₂) / (m₁ + m₂) * v₁ ∧ u₂ = 2 * m₁ / (m₁ + m₂) * v₁ := (prozni h1 h2 hv).1 h
/-- pomozno -/
theorem pr12 : Prozni 1.0 2.0 6.0 (-2.0) 4.0 := (prozni (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)
example := prozni_trk _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) pr12

/-- Izpeljava: ohranitvena zakona sta m₁(v₁ − v₁') = m₂v₂' in m₁(v₁² − v₁'²) = m₂v₂'²; deljenje da v₁ + v₁' = v₂' (relativna hitrost spremeni predznak).
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#prozni-izpeljava
besedilo: »*Izpeljava.* Ohranitvena zakona zapišemo kot $m_1(v_1 - v_1') = m_2v_2'$ in $m_1(v_1^2 - v_1'^2) = m_2v_2'^2$. Drugo enačbo delimo s prvo (za $v_1' \neq v_1$) in dobimo $v_1 + v_1' = v_2'$: relativna hitrost le spremeni predznak. To vstavimo v prvo enačbo in izrazimo $v_1'$, nato še $v_2'$.« -/
theorem prozni_izpeljava (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h : Prozni m₁ m₂ v₁ u₁ u₂) :
    m₁ * (v₁ - u₁) = m₂ * u₂ ∧ m₁ * (v₁ ^ 2 - u₁ ^ 2) = m₂ * u₂ ^ 2 ∧ v₁ + u₁ = u₂ ∧ u₁ - u₂ = -(v₁ - 0) := by
  have a : m₁ * (v₁ - u₁) = m₂ * u₂ := by linarith [h.G]
  have b : m₁ * (v₁ ^ 2 - u₁ ^ 2) = m₂ * u₂ ^ 2 := by have := h.W; simp only [Wk] at this; linarith
  have c : v₁ + u₁ = u₂ := mul_left_cancel₀ (mul_ne_zero h1.ne' (sub_ne_zero.2 h.ne.symm)) (by linear_combination b - u₂ * a)
  exact ⟨a, b, c, by linarith⟩
example := prozni_izpeljava _ _ _ _ _ (by norm_num) pr12

/-! ## Primer 1: potiskanje kovčka -/

/-- Podatki: masa 2,0 kg, vodoravno gibanje iz mirovanja, sila P velikosti 10 N na poti 3,0 m vzporedno s premikom. -/
structure Kovcek (e P : E) (N r v a : ℝ → E) (t₁ t₂ : ℝ) : Prop where
  sp : Spust 2.0 9.81 e (fun _ => P) N r v a
  vod : ∀ t, ⟪v t, e⟫ = 0
  mir : v t₁ = 0
  sila : ‖P‖ = 10
  pot : r t₂ - r t₁ = (3.0 / 10 : ℝ) • P
/-- pomozno -/
theorem kov {e P : E} {N r v a : ℝ → E} {t₁ t₂ : ℝ} (h : Kovcek e P N r v a t₁ t₂) : delo (fun _ => P) v t₁ t₂ = 30 ∧ Wk 2.0 ‖v t₂‖ = 30 := by
  have hv := zv h.sp.telo.hv
  have d : delo (fun _ => P) v t₁ t₂ = 30 := by
    rw [delo_stalna P h.sp.telo.hr hv, h.pot, inner_smul_right, real_inner_self_eq_norm_sq, h.sila]; norm_num
  have k := en h.sp t₁ t₂
  have z : ⟪r t₂, e⟫ = ⟪r t₁, e⟫ :=
    konst (f := fun t => ⟪r t, e⟫) (fun t => ((h.sp.telo.hr t).inner ℝ (hasDerivAt_const t e)).congr_deriv (by simp [h.vod])) t₂ t₁
  rw [d, h.mir, z] at k
  refine ⟨d, ?_⟩
  simp only [Wk, norm_zero] at k ⊢; linarith
/-- pomozno -/
theorem kov_prica : Kovcek (!₂[0, 1] : EuclideanSpace ℝ (Fin 2)) !₂[10, 0] (fun _ => !₂[0, 2.0 * 9.81])
    (fun t => 0 + t • (0 : EuclideanSpace ℝ (Fin 2)) + (t ^ 2 / 2 / 2.0) • !₂[10, 0]) (fun t => 0 + (t / 2.0) • !₂[10, 0]) (fun _ => ((1 : ℝ) / 2.0) • !₂[10, 0]) 0 (√1.2) where
  sp := spust_k (m := 2.0) (c := !₂[10, 0]) (r₀ := 0) (v₀ := 0) (by norm_num) 9.81 (by rw [norma2]; norm_num) (by ext i; fin_cases i <;> simp)
    (by simp) (by rw [skal2]; norm_num)
  vod t := by rw [zero_add, inner_smul_left, skal2]; simp
  mir := by simp
  sila := by rw [norma2]; exact koren_je (by norm_num) (by norm_num)
  pot := by rw [Real.sq_sqrt (by norm_num)]; simp only [smul_zero, zero_add, ← sub_smul]; congr 1; norm_num

/-- Pri stalni sili f vzdolž premika s je A = fs, po izreku o kinetični energiji je to ½mv₂² − ½mv₁².
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#obrazec-delo
besedilo: »$A = Fs$, $A = \Delta W_k = \tfrac{1}{2}mv_2^2 - \tfrac{1}{2}mv_1^2$« -/
theorem obrazec_delo (m f s : ℝ) (u : E) (r v a : ℝ → E) (t₁ t₂ : ℝ) (hu : ‖u‖ = 1) (h : Telo m (fun _ => f • u) r v a) (hs : r t₂ - r t₁ = s • u) :
    delo (fun _ => f • u) v t₁ t₂ = f * s ∧ f * s = 1 / 2 * m * ‖v t₂‖ ^ 2 - 1 / 2 * m * ‖v t₁‖ ^ 2 := by
  have d : delo (fun _ => f • u) v t₁ t₂ = f * s := by
    rw [delo_stalna _ h.hr (zv h.hv), hs, inner_smul_left, inner_smul_right, real_inner_self_eq_norm_sq, hu]; simp
  exact ⟨d, by rw [← d, wk h, Wk, Wk]⟩
example := obrazec_delo 2 10 (9 / 4 * 10) (1 : ℝ) _ _ _ 0 3 (by simp) (telo_k two_ne_zero ((10 : ℝ) • (1 : ℝ)) 0 0) (by simp; norm_num)

/-- Primer 1, korak 1: teža in normalna sila ne opravita dela, sila potiskanja opravi 10 N · 3,0 m = 30 J.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kovcek-delo
besedilo: »Teža in normalna sila sta pravokotni na premik in ne opravita dela. Delo opravi le sila potiskanja: $A = 10\,\mathrm{N} \cdot 3{,}0\,\mathrm{m} = 30\,\mathrm{J}$.« -/
theorem kovcek_delo (e P : E) (N r v a : ℝ → E) (t₁ t₂ : ℝ) (h : Kovcek e P N r v a t₁ t₂) :
    delo (fun _ => -(2.0 * 9.81 : ℝ) • e) v t₁ t₂ = 0 ∧ delo N v t₁ t₂ = 0 ∧ delo (fun _ => P) v t₁ t₂ = 10 * 3.0 ∧ delo (fun _ => P) v t₁ t₂ = 30 := by
  refine ⟨?_, by simp [delo, h.sp.pr], by rw [(kov h).1]; norm_num, (kov h).1⟩
  have : ∀ t, ⟪e, v t⟫ = 0 := fun t => by rw [real_inner_comm]; exact h.vod t
  simp only [delo, inner_smul_left, this, mul_zero, intervalIntegral.integral_zero]
example := kovcek_delo _ _ _ _ _ _ _ _ kov_prica

/-- Primer 1, korak 2: ½mv₂² je enako celotnemu delu, 30 J.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kovcek-energija
besedilo: »Po izreku o kinetični energiji je $\tfrac{1}{2}mv_2^2 = 30\,\mathrm{J}$ (ker kovček na začetku miruje, je vse delo kar končna kinetična energija).« -/
theorem kovcek_energija (e P : E) (N r v a : ℝ → E) (t₁ t₂ : ℝ) (h : Kovcek e P N r v a t₁ t₂) :
    1 / 2 * 2.0 * ‖v t₂‖ ^ 2 = 30 ∧ 1 / 2 * 2.0 * ‖v t₂‖ ^ 2 = delo (fun _ => P) v t₁ t₂ := by
  have k := kov h
  exact ⟨k.2, by rw [k.1]; exact k.2⟩
example := kovcek_energija _ _ _ _ _ _ _ _ kov_prica

/-- Primer 1, korak 3: v₂ = √(2A/m) = √30 ≈ 5,48 m/s.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kovcek-hitrost
besedilo: »$v_2 = \sqrt{2A/m} = \sqrt{2 \cdot 30\,\mathrm{J} / 2{,}0\,\mathrm{kg}} = \sqrt{30}\,\mathrm{m/s} \approx 5{,}48\,\mathrm{m/s}$.« -/
theorem kovcek_hitrost (e P : E) (N r v a : ℝ → E) (t₁ t₂ : ℝ) (h : Kovcek e P N r v a t₁ t₂) :
    ‖v t₂‖ = √(2 * delo (fun _ => P) v t₁ t₂ / 2.0) ∧ ‖v t₂‖ = √30 ∧ |‖v t₂‖ - 5.48| < 0.005 := by
  have k := kov h
  have e : ‖v t₂‖ = √30 := (koren_je (norm_nonneg _) (by have := k.2; rw [Wk] at this; norm_num at this; linarith)).symm
  obtain ⟨a1, a2⟩ := koren_med (u := 30) (lo := 5.477) (hi := 5.478) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨by rw [e, k.1]; norm_num, e, by rw [e]; exact med (by linarith) (by linarith)⟩
example := kovcek_hitrost _ _ _ _ _ _ _ _ kov_prica

/-! ## Primer 2: sani -/

/-- Podatki: masa 20 kg, iz mirovanja 10 m niže, končna hitrost 12 m/s; T je sila trenja, N sila podlage. -/
structure Sanke (e : E) (T N r v a : ℝ → E) (t₁ t₂ : ℝ) : Prop where
  sp : Spust 20 9.81 e T N r v a
  mir : v t₁ = 0
  visina : ⟪r t₁, e⟫ - ⟪r t₂, e⟫ = 10
  kon : ‖v t₂‖ = 12
/-- pomozno -/
theorem sanke_prica : Sanke (1 : ℝ) (fun _ => 52.2) (fun _ => 0) (fun t => 0 + t • 0 + (t ^ 2 / 2 / 20) • (-144)) (fun t => 0 + (t / 20) • (-144)) (fun _ => ((1 : ℝ) / 20) • (-144))
    0 (5 / 3) where
  sp := spust_k (m := 20) (c := -144) (r₀ := 0) (v₀ := 0) (by norm_num) 9.81 (by simp) (by norm_num) (by simp) (by simp)
  mir := by simp
  visina := by simp; norm_num
  kon := by simp; norm_num

/-- Pod težo in trenjem je ΔW_k + ΔW_p = A_tr; brez trenja iz mirovanja z višine h ½mv₀² = mgh.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#sanke-obrazci
besedilo: »$\Delta W_k + \Delta W_p = A_{tr}$; brez trenja $\tfrac{1}{2}mv_0^2 = mgh$« -/
theorem sanke_obrazci (m g h : ℝ) (e : E) (T N r v a : ℝ → E) (t₁ t₂ : ℝ) (hs : Spust m g e T N r v a) (hh : ⟪r t₁, e⟫ - ⟪r t₂, e⟫ = h) :
    (Wk m ‖v t₂‖ - Wk m ‖v t₁‖) + (m * g * ⟪r t₂, e⟫ - m * g * ⟪r t₁, e⟫) = delo T v t₁ t₂ ∧
      ((∀ t, T t = 0) → v t₁ = 0 → 1 / 2 * m * ‖v t₂‖ ^ 2 = m * g * h) := by
  have k := en hs t₁ t₂
  refine ⟨k.symm, fun h0 h1 => ?_⟩
  rw [show T = fun _ => 0 from funext h0, delo_nic, h1, norm_zero] at k
  rw [← hh]; simp only [Wk] at k; linarith
example := sanke_obrazci _ _ _ _ _ _ _ _ _ _ _ sanke_prica.sp sanke_prica.visina

/-- Primer 2, korak 1: ΔW_p = −mgh = −1962 J.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#sanke-potencialna
besedilo: »Sprememba potencialne energije je negativna, ker se sani spustijo: $\Delta W_p = -mgh = -20 \cdot 9{,}81 \cdot 10\,\mathrm{J} = -1962\,\mathrm{J}$.« -/
theorem sanke_potencialna (e : E) (T N r v a : ℝ → E) (t₁ t₂ : ℝ) (h : Sanke e T N r v a t₁ t₂) :
    20 * 9.81 * ⟪r t₂, e⟫ - 20 * 9.81 * ⟪r t₁, e⟫ = -20 * 9.81 * 10 ∧ (-20 * 9.81 * 10 : ℝ) = -1962 := by
  have := h.visina
  exact ⟨by linarith, by norm_num⟩
example := sanke_potencialna _ _ _ _ _ _ _ _ sanke_prica

/-- Primer 2, korak 2: ΔW_k = ½·20·12² = 1440 J.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#sanke-kineticna
besedilo: »Sprememba kinetične energije: $\Delta W_k = \tfrac{1}{2} \cdot 20\,\mathrm{kg} \cdot (12\,\mathrm{m/s})^2 = 1440\,\mathrm{J}$.« -/
theorem sanke_kineticna (e : E) (T N r v a : ℝ → E) (t₁ t₂ : ℝ) (h : Sanke e T N r v a t₁ t₂) :
    Wk 20 ‖v t₂‖ - Wk 20 ‖v t₁‖ = 1 / 2 * 20 * 12 ^ 2 ∧ Wk 20 ‖v t₂‖ - Wk 20 ‖v t₁‖ = 1440 := by
  rw [h.kon, h.mir, norm_zero, Wk, Wk]; norm_num
example := sanke_kineticna _ _ _ _ _ _ _ _ sanke_prica

/-- Primer 2, korak 3: delo trenja je 1440 J − 1962 J = −522 J.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#sanke-trenje
besedilo: »Trenje je edina nekonservativna sila, ki opravi delo, zato iz $\Delta W_k + \Delta W_p = A_{tr}$ sledi: $A_{tr} = 1440\,\mathrm{J} - 1962\,\mathrm{J} = -522\,\mathrm{J}$.« -/
theorem sanke_trenje (e : E) (T N r v a : ℝ → E) (t₁ t₂ : ℝ) (h : Sanke e T N r v a t₁ t₂) :
    delo T v t₁ t₂ = 1440 - 1962 ∧ delo T v t₁ t₂ = -522 := by
  have k := en h.sp t₁ t₂
  have k1 := (sanke_potencialna _ _ _ _ _ _ _ _ h).1
  rw [(sanke_kineticna _ _ _ _ _ _ _ _ h).2, k1] at k
  exact ⟨by rw [k]; norm_num, by rw [k]; norm_num⟩
example := sanke_trenje _ _ _ _ _ _ _ _ sanke_prica

/-- Primer 2, korak 4: brez trenja je (za vsako maso) v₀ = √(2gh) = √(2·9,81·10) ≈ 14,0 m/s.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#sanke-brez-trenja
besedilo: »Brez trenja se mehanska energija ohranja, zato $\tfrac{1}{2}mv_0^2 = mgh$ in masa se pokrajša: $v_0 = \sqrt{2gh} = \sqrt{2 \cdot 9{,}81 \cdot 10}\,\mathrm{m/s} \approx 14{,}0\,\mathrm{m/s}$.« -/
theorem sanke_brez_trenja (m : ℝ) (e : E) (N r v a : ℝ → E) (t₁ t₂ : ℝ) (hm : 0 < m) (h : Spust m 9.81 e (fun _ => 0) N r v a) (h1 : v t₁ = 0)
    (h2 : ⟪r t₁, e⟫ - ⟪r t₂, e⟫ = 10) : 1 / 2 * m * ‖v t₂‖ ^ 2 = m * 9.81 * 10 ∧ ‖v t₂‖ = √(2 * 9.81 * 10) ∧ |‖v t₂‖ - 14.0| < 0.05 := by
  have k := (sanke_obrazci m 9.81 10 e _ N r v a t₁ t₂ h h2).2 (fun _ => rfl) h1
  have s : ‖v t₂‖ = √(2 * 9.81 * 10) := (koren_je (norm_nonneg _) (mul_left_cancel₀ hm.ne' (by linarith))).symm
  obtain ⟨a1, a2⟩ := koren_med (u := 2 * 9.81 * 10) (lo := 14.007) (hi := 14.008) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨k, s, by rw [s]; exact med (by linarith) (by linarith)⟩
example := sanke_brez_trenja 20 1 _ _ _ _ 0 (√(2 * 10 / 9.81)) (by norm_num) (pad 20 (by norm_num) 9.81) (by simp) (by
  simp only [smul_eq_mul, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2 * 10 / 9.81)]; norm_num [real_inner_eq_re_inner])

/-! ## Primer 3: balistično nihalo -/

/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Izstrelek (masa m, hitrost v) obtiči v mirujoči kladi M na vrvici dolžine l s pritrdiščem o; skupna hitrost po trku je w. Od lege pod
pritrdiščem se klada dvigne do lege pri kotu ϑ, kjer obmiruje; sila vrvice N je pravokotna na gibanje. -/
structure Nihalo (m M l g ϑ v w : ℝ) (e o : E) (N r u a : ℝ → E) (t₁ t₂ : ℝ) : Prop where
  trk : Trk m M v 0 w w
  sp : Spust (m + M) g e (fun _ => 0) N r u a
  zac : ‖u t₁‖ = w
  spodaj : ⟪r t₁ - o, e⟫ = -l
  zgoraj : ⟪r t₂ - o, e⟫ = -(l * cos ϑ)
  mir : u t₂ = 0
/-- pomozno -/
theorem nih {m M l g ϑ v w : ℝ} {e o : E} {N r u a : ℝ → E} {t₁ t₂ : ℝ} (hM : 0 < m + M) (h : Nihalo m M l g ϑ v w e o N r u a t₁ t₂) :
    ⟪r t₂, e⟫ - ⟪r t₁, e⟫ = l * (1 - cos ϑ) ∧ 1 / 2 * (m + M) * w ^ 2 = (m + M) * g * (l * (1 - cos ϑ)) ∧ m * v = (m + M) * w ∧ 0 ≤ w ∧
      w = √(2 * g * (l * (1 - cos ϑ))) := by
  have a1 := h.spodaj; have a2 := h.zgoraj
  rw [inner_sub_left] at a1 a2
  have hh : ⟪r t₂, e⟫ - ⟪r t₁, e⟫ = l * (1 - cos ϑ) := by linarith
  have k := en h.sp t₁ t₂
  rw [delo_nic, h.mir, h.zac, norm_zero] at k
  have k2 : 1 / 2 * (m + M) * w ^ 2 = (m + M) * g * (l * (1 - cos ϑ)) := by rw [← hh]; simp only [Wk] at k; linarith
  have w0 : 0 ≤ w := by rw [← h.zac]; exact norm_nonneg _
  refine ⟨hh, k2, ?_, w0, (koren_je w0 (mul_left_cancel₀ hM.ne' (by linarith))).symm⟩
  have := h.trk; simp only [Trk, smul_eq_mul, mul_zero, add_zero] at this; linarith
/-- pomozno -/
theorem cos30 : cos (st 30.0) = √3 / 2 ∧ 1.73205 < √(3 : ℝ) ∧ √(3 : ℝ) < 1.732051 := by
  refine ⟨by rw [show st 30.0 = π / 6 by unfold st; norm_num; ring, cos_pi_div_six], ?_⟩
  exact koren_med (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem nih_w : 1.98565 < √(2 * 9.81 * (1.50 * (1 - cos (st 30.0)))) ∧ √(2 * 9.81 * (1.50 * (1 - cos (st 30.0)))) < 1.98570 := by
  obtain ⟨c, s1, s2⟩ := cos30
  rw [c]
  exact koren_med (by norm_num) (by linarith) (by linarith)
/-- pomozno -/
theorem nih_prica : ∃ v w : ℝ, ∃ N r u a : ℝ → ℝ, ∃ t₂, Nihalo 0.010 2.0 1.50 9.81 (st 30.0) v w (1 : ℝ) 0 N r u a 0 t₂ := by
  obtain ⟨w1, w2⟩ := nih_w
  have hq : 0 ≤ 2 * 9.81 * (1.50 * (1 - cos (st 30.0))) := by have := cos_le_one (st 30.0); nlinarith
  have q := Real.sq_sqrt hq
  generalize √(2 * 9.81 * (1.50 * (1 - cos (st 30.0)))) = w at *
  refine ⟨2.010 * w / 0.010, w, _, _, _, _, w / 9.81, ?_, spust_k (m := 0.010 + 2.0) (N := 0) (c := -((0.010 + 2.0) * 9.81)) (r₀ := -1.50) (v₀ := w) (by norm_num) 9.81
    (by simp) (by simp) (by simp) (by simp), ?_, by simp, ?_, ?_⟩
  · simp only [Trk, smul_eq_mul]; norm_num; ring
  · simp; linarith
  · simp only [sub_zero, real_inner_eq_re_inner, RCLike.inner_apply, smul_eq_mul]
    simp
    field_simp
    norm_num at q ⊢
    linarith
  · simp; field_simp; norm_num

/-- Iz lege na vrvici sledi h = l(1 − cos ϑ), iz ohranitve energije ½(m + M)v'² = (m + M)gh, iz trka mv = (m + M)v'.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#nihalo-obrazci
besedilo: »Nihanje po trku: $h = l(1 - \cos\vartheta)$, $\tfrac{1}{2}(m + M)v'^2 = (m + M)gh$. Trk: $mv = (m + M)v'$.« -/
theorem nihalo_obrazci (m M l g ϑ v w : ℝ) (e o : E) (N r u a : ℝ → E) (t₁ t₂ : ℝ) (hM : 0 < m + M) (h : Nihalo m M l g ϑ v w e o N r u a t₁ t₂) :
    ⟪r t₂, e⟫ - ⟪r t₁, e⟫ = l * (1 - cos ϑ) ∧ 1 / 2 * (m + M) * w ^ 2 = (m + M) * g * (⟪r t₂, e⟫ - ⟪r t₁, e⟫) ∧ m * v = (m + M) * w := by
  obtain ⟨h1, h2, h3, -⟩ := nih hM h
  exact ⟨h1, by rw [h1]; exact h2, h3⟩
example : ∃ v w : ℝ, 0.010 * v = (0.010 + 2.0) * w ∧ 1.98565 < w := by
  obtain ⟨v, w, N, r, u, a, t₂, h⟩ := nih_prica
  exact ⟨v, w, (nihalo_obrazci _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ (by norm_num) h).2.2, by rw [(nih (by norm_num) h).2.2.2.2]; exact nih_w.1⟩

/-- Primer 3, korak 2: klada se dvigne za h = 1,50·(1 − cos 30,0°) ≈ 0,201 m.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#nihalo-dvig
besedilo: »Dvig klade iz geometrije: $h = l(1 - \cos\vartheta) = 1{,}50 \cdot (1 - \cos 30{,}0^\circ)\,\mathrm{m} \approx 0{,}201\,\mathrm{m}$.« -/
theorem nihalo_dvig (v w : ℝ) (e o : E) (N r u a : ℝ → E) (t₁ t₂ : ℝ) (h : Nihalo 0.010 2.0 1.50 9.81 (st 30.0) v w e o N r u a t₁ t₂) :
    ⟪r t₂, e⟫ - ⟪r t₁, e⟫ = 1.50 * (1 - cos (st 30.0)) ∧ |⟪r t₂, e⟫ - ⟪r t₁, e⟫ - 0.201| < 0.0005 := by
  have k := (nih (by norm_num) h).1
  obtain ⟨c, s1, s2⟩ := cos30
  exact ⟨k, by rw [k, c]; exact med (by linarith) (by linarith)⟩
example : ∃ N r u a : ℝ → ℝ, ∃ v w t₂, Nihalo 0.010 2.0 1.50 9.81 (st 30.0) v w (1 : ℝ) 0 N r u a 0 t₂ ∧ |⟪r t₂, (1 : ℝ)⟫ - ⟪r 0, (1 : ℝ)⟫ - 0.201| < 0.0005 := by
  obtain ⟨v, w, N, r, u, a, t₂, h⟩ := nih_prica
  exact ⟨N, r, u, a, v, w, t₂, h, (nihalo_dvig _ _ _ _ _ _ _ _ _ _ h).2⟩

/-- Primer 3, korak 3: hitrost takoj po trku je v' = √(2gh) ≈ 1,99 m/s.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#nihalo-po-trku
besedilo: »Hitrost takoj po trku iz ohranitve mehanske energije (masa se pokrajša): $v' = \sqrt{2gh} = \sqrt{2 \cdot 9{,}81 \cdot 0{,}201}\,\mathrm{m/s} \approx 1{,}99\,\mathrm{m/s}$.« -/
theorem nihalo_po_trku (v w : ℝ) (e o : E) (N r u a : ℝ → E) (t₁ t₂ : ℝ) (h : Nihalo 0.010 2.0 1.50 9.81 (st 30.0) v w e o N r u a t₁ t₂) :
    w = √(2 * 9.81 * (⟪r t₂, e⟫ - ⟪r t₁, e⟫)) ∧ |w - 1.99| < 0.005 := by
  obtain ⟨k, -, -, -, k2⟩ := nih (by norm_num) h
  obtain ⟨w1, w2⟩ := nih_w
  exact ⟨by rw [k]; exact k2, by rw [k2]; exact med (by linarith) (by linarith)⟩
example : ∃ N r u a : ℝ → ℝ, ∃ v w t₂, Nihalo 0.010 2.0 1.50 9.81 (st 30.0) v w (1 : ℝ) 0 N r u a 0 t₂ ∧ |w - 1.99| < 0.005 := by
  obtain ⟨v, w, N, r, u, a, t₂, h⟩ := nih_prica
  exact ⟨N, r, u, a, v, w, t₂, h, (nihalo_po_trku _ _ _ _ _ _ _ _ _ _ h).2⟩

/-- Primer 3, korak 4: hitrost izstrelka v = (m + M)v'/m ≈ 399 m/s (v odgovoru zaokroženo na 400).
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#nihalo-izstrelek
besedilo: »Med kratkim trkom vrvici ostaneta navpični, zato vodoravnih zunanjih sil ni in $mv = (m + M)v'$: $v = \dfrac{(m + M)v'}{m} = \dfrac{2{,}010 \cdot 1{,}986}{0{,}010}\,\mathrm{m/s} \approx 399\,\mathrm{m/s}$.« -/
theorem nihalo_izstrelek (v w : ℝ) (e o : E) (N r u a : ℝ → E) (t₁ t₂ : ℝ) (h : Nihalo 0.010 2.0 1.50 9.81 (st 30.0) v w e o N r u a t₁ t₂) :
    0.010 * v = (0.010 + 2.0) * w ∧ v = (0.010 + 2.0) * w / 0.010 ∧ |w - 1.986| < 0.0005 ∧ |v - 399| < 0.5 ∧ |v - 400| < 1 := by
  obtain ⟨-, -, k, -, k2⟩ := nih (by norm_num) h
  obtain ⟨w1, w2⟩ := nih_w
  rw [← k2] at w1 w2
  have e : v = (0.010 + 2.0) * w / 0.010 := by rw [← k]; norm_num
  exact ⟨k, e, med (by linarith) (by linarith), by rw [e]; exact med_del (by norm_num) (by linarith) (by linarith), by rw [e]; exact med_del (by norm_num) (by linarith) (by linarith)⟩
example : ∃ N r u a : ℝ → ℝ, ∃ v w t₂, Nihalo 0.010 2.0 1.50 9.81 (st 30.0) v w (1 : ℝ) 0 N r u a 0 t₂ ∧ |v - 399| < 0.5 := by
  obtain ⟨v, w, N, r, u, a, t₂, h⟩ := nih_prica
  exact ⟨N, r, u, a, v, w, t₂, h, (nihalo_izstrelek _ _ _ _ _ _ _ _ _ _ h).2.2.2.1⟩

/-- Popolnoma neprožni trk z mirujočim telesom: W_k' = m₁/(m₁ + m₂)·W_k, izgubljeni delež m₂/(m₁ + m₂).
pomozno -/
theorem neprozni {m₁ m₂ v w : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v ≠ 0) (h : Trk m₁ m₂ v 0 w w) :
    w = m₁ * v / (m₁ + m₂) ∧ Wk (m₁ + m₂) w = (m₁ * v) ^ 2 / (2 * (m₁ + m₂)) ∧ Wk m₁ v = (m₁ * v) ^ 2 / (2 * m₁) ∧
      Wk (m₁ + m₂) w / Wk m₁ v = m₁ / (m₁ + m₂) ∧ (Wk m₁ v - Wk (m₁ + m₂) w) / Wk m₁ v = m₂ / (m₁ + m₂) := by
  have e : w = m₁ * v / (m₁ + m₂) := by
    simp only [Trk, smul_eq_mul, mul_zero, add_zero] at h
    rw [eq_div_iff (by positivity)]; linarith
  have a : Wk (m₁ + m₂) w = (m₁ * v) ^ 2 / (2 * (m₁ + m₂)) := by rw [e, Wk]; field_simp
  have b : Wk m₁ v = (m₁ * v) ^ 2 / (2 * m₁) := by rw [Wk]; field_simp
  exact ⟨e, a, b, by rw [a, b]; field_simp, by rw [a, b]; field_simp; ring⟩

/-- Primer 3, korak 5: W_k'/W_k = m/(m + M), v notranjo energijo preide M/(m + M) = 2,0/2,010 ≈ 0,995.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#nihalo-delez
besedilo: »Delež splošno: ker je $v' = mv/(m + M)$, je $W_k' = \tfrac{1}{2}(m + M)v'^2 = \dfrac{(mv)^2}{2(m + M)}$ in $W_k = \dfrac{(mv)^2}{2m}$, zato $W_k'/W_k = m/(m + M)$ in v notranjo energijo preide delež $\dfrac{M}{m + M} = \dfrac{2{,}0}{2{,}010} \approx 0{,}995$.« -/
theorem nihalo_delez (v w : ℝ) (hv : v ≠ 0) (h : Trk 0.010 2.0 v 0 w w) :
    Wk (0.010 + 2.0) w = (0.010 * v) ^ 2 / (2 * (0.010 + 2.0)) ∧ Wk 0.010 v = (0.010 * v) ^ 2 / (2 * 0.010) ∧ Wk (0.010 + 2.0) w / Wk 0.010 v = 0.010 / (0.010 + 2.0) ∧
      (Wk 0.010 v - Wk (0.010 + 2.0) w) / Wk 0.010 v = 2.0 / 2.010 ∧ |(Wk 0.010 v - Wk (0.010 + 2.0) w) / Wk 0.010 v - 0.995| < 0.0005 := by
  obtain ⟨-, a, b, c, d⟩ := neprozni (by norm_num) (by norm_num) hv h
  have d' : (Wk 0.010 v - Wk (0.010 + 2.0) w) / Wk 0.010 v = 2.0 / 2.010 := by rw [d]; norm_num
  exact ⟨a, b, c, d', by rw [d', abs_lt]; norm_num⟩
example := nihalo_delez 402 2 (by norm_num) (by norm_num [Trk])

/-! ## Primer 4: klada in vzmet -/

/-- Klada (masa m) na gladki podlagi ob vzmeti (k): iz mirovanja pri skrčku d do lege x = 0, kjer se loči od vzmeti. -/
structure Vzmet (m k d : ℝ) (x v a : ℝ → ℝ) (t₂ : ℝ) : Prop where
  telo : Telo m (fun t => -k * x t) x v a
  zac : x 0 = -d
  mir : v 0 = 0
  kon : x t₂ = 0
/-- pomozno -/
theorem vz_en {m k : ℝ} {x v a : ℝ → ℝ} (h : Telo m (fun t => -k * x t) x v a) (t₁ t₂ : ℝ) :
    1 / 2 * m * v t₂ ^ 2 + 1 / 2 * k * x t₂ ^ 2 = 1 / 2 * m * v t₁ ^ 2 + 1 / 2 * k * x t₁ ^ 2 := by
  have a := wk h t₁ t₂
  rw [show (fun t => -k * x t) = fun t => (fun x : ℝ => -k * x) (x t) from rfl, pot_delo (vz_pot k) h.hr (zv h.hv)] at a
  simp only [Wk, Real.norm_eq_abs, sq_abs] at a; linarith
/-- pomozno -/
theorem odn (A w t : ℝ) : HasDerivAt (fun t => A * sin (w * t)) (A * w * cos (w * t)) t ∧ HasDerivAt (fun t => A * cos (w * t)) (-(A * w) * sin (w * t)) t := by
  have h : HasDerivAt (fun t => w * t) w t := by simpa using (hasDerivAt_id' t).const_mul w
  exact ⟨(h.sin.const_mul A).congr_deriv (by ring), (h.cos.const_mul A).congr_deriv (by ring)⟩
/-- pomozno -/
theorem vz_prica : Vzmet 0.50 200 0.10 (fun t => -0.10 * cos (20 * t)) (fun t => 2.0 * sin (20 * t)) (fun t => 40 * cos (20 * t)) (π / 40) where
  telo := ⟨fun t => (odn (-0.10) 20 t).2.congr_deriv (by congr 1; norm_num), fun t => (odn 2.0 20 t).1.congr_deriv (by congr 1; norm_num),
    fun t => by rw [smul_eq_mul, ← mul_assoc, ← mul_assoc]; congr 1; norm_num, by fun_prop⟩
  zac := by simp
  mir := by simp
  kon := by rw [show 20 * (π / 40) = π / 2 by ring, cos_pi_div_two, mul_zero]

/-- Ohranitev energije klade ob vzmeti: ½kx² = ½mv².
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#vzmet-obrazec
besedilo: »$\tfrac{1}{2}kx^2 = \tfrac{1}{2}mv^2$« -/
theorem vzmet_obrazec (m k d : ℝ) (x v a : ℝ → ℝ) (t₂ : ℝ) (h : Vzmet m k d x v a t₂) : 1 / 2 * k * d ^ 2 = 1 / 2 * m * v t₂ ^ 2 := by
  have e := vz_en h.telo 0 t₂
  rw [h.zac, h.mir, h.kon] at e; linarith
example := vzmet_obrazec _ _ _ _ _ _ _ vz_prica

/-- Primer 4, korak 2: prožnostna energija stisnjene vzmeti je ½·200·0,10² = 1,0 J.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#vzmet-energija
besedilo: »Prožnostna energija stisnjene vzmeti: $W_p = \tfrac{1}{2} \cdot 200\,\mathrm{N/m} \cdot (0{,}10\,\mathrm{m})^2 = 1{,}0\,\mathrm{J}$.« -/
theorem vzmet_energija (x v a : ℝ → ℝ) (t₂ : ℝ) (h : Vzmet 0.50 200 0.10 x v a t₂) :
    -∫ y in (0 : ℝ)..x 0, -(200 * y) = 1 / 2 * 200 * 0.10 ^ 2 ∧ -∫ y in (0 : ℝ)..x 0, -(200 * y) = 1.0 := by
  rw [(potencialna_vzmet 200 (x 0)).1, h.zac]; norm_num
example := vzmet_energija _ _ _ _ vz_prica

/-- Primer 4, korak 3: iz ½mv² = W_p sledi v = √(2W_p/m).
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#vzmet-izrazi
besedilo: »Zdaj ti: zapiši $\tfrac{1}{2}mv^2 = W_p$, izrazi $v$ in vstavi podatke.« -/
theorem vzmet_izrazi (m k d : ℝ) (x v a : ℝ → ℝ) (t₂ : ℝ) (hm : 0 < m) (h : Vzmet m k d x v a t₂) :
    1 / 2 * m * v t₂ ^ 2 = 1 / 2 * k * d ^ 2 ∧ |v t₂| = √(2 * (1 / 2 * k * d ^ 2) / m) := by
  have e := vzmet_obrazec m k d x v a t₂ h
  exact ⟨e.symm, by rw [e, ← Real.sqrt_sq_eq_abs]; congr 1; field_simp⟩
example := vzmet_izrazi _ _ _ _ _ _ _ (by norm_num) vz_prica

/-- Primer 4, rešitev: v = √(2·1,0/0,50) = 2,0 m/s.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#vzmet-hitrost
besedilo: »$v = \sqrt{2W_p/m} = \sqrt{2 \cdot 1{,}0\,\mathrm{J}/0{,}50\,\mathrm{kg}} = 2{,}0\,\mathrm{m/s}$.« -/
theorem vzmet_hitrost (x v a : ℝ → ℝ) (t₂ : ℝ) (h : Vzmet 0.50 200 0.10 x v a t₂) : |v t₂| = √(2 * 1.0 / 0.50) ∧ |v t₂| = 2.0 := by
  have e : |v t₂| = √(2 * 1.0 / 0.50) := by rw [(vzmet_izrazi _ _ _ _ _ _ _ (by norm_num) h).2]; congr 1; norm_num
  exact ⟨e, by rw [e]; exact koren_je (by norm_num) (by norm_num)⟩
example := vzmet_hitrost _ _ _ _ vz_prica

/-! ## Pogoste napake in povzetek -/

/-- Ničla potencialne energije je poljubna: W + C je potencialna energija iste sile, razlike so enake; dve potencialni energiji iste sile se razlikujeta
le za konstanto.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#napaka-nicla
besedilo: »**Ničla potencialne energije.** Izbira, kje je $W_p = 0$, je poljubna, a ves račun mora uporabljati isto izbiro; fizikalno pomembne so le razlike.« -/
theorem napaka_nicla (F : E → E) (W W' : E → ℝ) (C : ℝ) (h : Potencialna F W) (h' : Potencialna F W') :
    Potencialna F (fun x => W x + C) ∧ (∀ x y, W y + C - (W x + C) = W y - W x) ∧ ∀ x y, W' y - W' x = W y - W x := by
  refine ⟨⟨h.hF, fun x => (h.hW x).add_const C⟩, fun x y => by ring, fun x y => ?_⟩
  have d : ∀ x, HasFDerivAt (fun x => W' x - W x) (0 : E →L[ℝ] ℝ) x := fun x => ((h'.hW x).sub (h.hW x)).congr_fderiv (sub_self _)
  have := is_const_of_fderiv_eq_zero (𝕜 := ℝ) (fun x => (d x).differentiableAt) (fun x => (d x).fderiv) y x
  linarith
example := napaka_nicla _ _ _ 7 (vz_pot 3) (vz_pot 3)

/-- pomozno -/
theorem moc_odv {F v : ℝ → E} (hF : Continuous F) (hv : Continuous v) (t₀ t : ℝ) : HasDerivAt (fun t => delo F v t₀ t) ⟪F t, v t⟫ t := by
  have c : Continuous fun t => ⟪F t, v t⟫ := hF.inner hv
  exact intervalIntegral.integral_hasDerivAt_right (c.intervalIntegrable _ _) (c.stronglyMeasurableAtFilter _ _) c.continuousAt

/-- Povzetek: pri stalni sili je ∫F·dr = Fs cos φ, kjer je s velikost premika; moč P = dA/dt = F·v.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#povzetek-delo
besedilo: »Delo: $A = \int\vec{F}\cdot\mathrm{d}\vec{r}$, pri stalni sili $A = Fs\cos\varphi$; moč $P = \vec{F}\cdot\vec{v}$.« -/
theorem povzetek_delo (F₀ : E) (F r v : ℝ → E) (t₁ t₂ s φ : ℝ) (hF : Continuous F) (h : ∀ t, HasDerivAt r (v t) t) (hv : Continuous v)
    (hs : s = ‖r t₂ - r t₁‖) (hφ : φ = angle F₀ (r t₂ - r t₁)) :
    delo (fun _ => F₀) v t₁ t₂ = ‖F₀‖ * s * cos φ ∧ ∀ t, HasDerivAt (fun t => delo F v t₁ t) ⟪F t, v t⟫ t := by
  obtain ⟨a, b⟩ := delo_stalne_sile F₀ r v t₁ t₂ h hv
  exact ⟨by rw [a, b, hs, hφ], moc_odv hF hv t₁⟩
example := povzetek_delo (2 : ℝ) (fun t => t) _ _ 0 3 _ _ continuous_id (premo (5 : ℝ)) continuous_const rfl rfl

/-- Povzetek: delo vseh sil je Δ(½mv²); če rezultanta ne opravlja dela (R·v = 0), je velikost hitrosti stalna.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#povzetek-kineticna
besedilo: »Izrek o kinetični energiji: $A_{\text{vseh sil}} = \Delta(\tfrac{1}{2}mv^2)$.« -/
theorem povzetek_kineticna (m : ℝ) (R r v a : ℝ → E) (hm : 0 < m) (h : Telo m R r v a) (t₁ t₂ : ℝ) :
    delo R v t₁ t₂ = 1 / 2 * m * ‖v t₂‖ ^ 2 - 1 / 2 * m * ‖v t₁‖ ^ 2 ∧ ((∀ t, ⟪R t, v t⟫ = 0) → ‖v t₂‖ = ‖v t₁‖) := by
  have e := (izrek_delo m R r v a hm h t₁ t₂).1
  refine ⟨e, fun h0 => ?_⟩
  rw [show delo R v t₁ t₂ = 0 by simp [delo, h0]] at e
  exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 (mul_left_cancel₀ (by positivity : 1 / 2 * m ≠ 0) (by linarith))
example := povzetek_kineticna 2 _ _ _ _ two_pos (telo_k two_ne_zero (10 : ℝ) 0 0) 0 3

/-- Teža −mg·e ima potencialno energijo mg·(r·e).
pomozno -/
theorem teza_pot (m g : ℝ) (e : E) : Potencialna (fun _ => -(m * g) • e) (fun x => m * g * ⟪x, e⟫) where
  hF := continuous_const
  hW x := by
    refine ((innerSL ℝ ((m * g) • e)).hasFDerivAt.congr_fderiv ?_).congr_of_eventuallyEq (Eventually.of_forall fun y => ?_)
    · rw [neg_smul, map_neg, neg_neg]
    · simp [inner_smul_left, real_inner_comm]

/-- Povzetek: teža ima W = mgh, vzmet ½kx², gravitacija na oddaljenosti r −GmM/r (odvod po r je GmM/r², nasproten sili); ΔW_k + ΔW_p = A',
brez dela ostalih sil je mehanska energija stalna.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#povzetek-potencialne
besedilo: »Konservativne sile imajo potencialno energijo ($mgh$, $\tfrac{1}{2}kx^2$, $-GmM/r$); $\Delta W_k + \Delta W_p = A'$, brez nekonservativnih sil se mehanska energija ohranja.« -/
theorem povzetek_potencialne (m g k G M R₀ : ℝ) (e : E) (hR : 0 < R₀) (F : E → E) (W : E → ℝ) (N r v a : ℝ → E) (hW : Potencialna F W) (hN : Continuous N)
    (h : Telo m (fun t => F (r t) + N t) r v a) (t₁ t₂ : ℝ) :
    Potencialna (fun _ => -(m * g) • e) (fun x => m * g * ⟪x, e⟫) ∧ Potencialna (fun x : ℝ => -k * x) (fun x => 1 / 2 * k * x ^ 2) ∧
      HasDerivAt (fun R => -(G * m * M / R)) (-(-(G * m * M / R₀ ^ 2))) R₀ ∧
      (Wk m ‖v t₂‖ - Wk m ‖v t₁‖) + (W (r t₂) - W (r t₁)) = delo N v t₁ t₂ ∧
      ((∀ t, N t = 0) → Wk m ‖v t₂‖ + W (r t₂) = Wk m ‖v t₁‖ + W (r t₁)) := by
  refine ⟨teza_pot m g e, vz_pot k, ?_, en_pot hW hN h t₁ t₂, fun h0 => ohranitev_energije m F W N r v a hW hN h (fun t => by simp [h0]) t₁ t₂⟩
  have := ((hasDerivAt_inv hR.ne').const_mul (G * m * M)).neg
  exact this.congr_deriv (by field_simp)
example := povzetek_potencialne 1 9.81 1 6.67e-11 6e24 6.4e6 1 (by norm_num) _ _ _ _ _ _ (vz_pot 1) continuous_const nihaj 0 3

/-- Povzetek: G = mv, ΔG = ∫F dt; v sistemu brez zunanjih sil se celotna gibalna količina ohrani.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#povzetek-gibalna
besedilo: »$\vec{G} = m\vec{v}$, $\Delta\vec{G} = \int\vec{F}\,\mathrm{d}t$; brez zunanjih sil se celotna gibalna količina ohranja.« -/
theorem povzetek_gibalna {ι : Type*} [Fintype ι] [DecidableEq ι] [CompleteSpace E] (M : ℝ) (R q w b : ℝ → E) (h : Telo M R q w b)
    (m : ι → ℝ) (F : ι → ι → ℝ → E) (r v a : ι → ℝ → E) (h' : Sistem m (fun _ _ => 0) F r v a) (t₁ t₂ : ℝ) :
    M • w t₂ - M • w t₁ = ∫ t in t₁..t₂, R t ∧ ∑ i, m i • v i t₁ = ∑ i, m i • v i t₂ :=
  ⟨sunek h t₁ t₂, ohranitev_gibalne m _ F r v a h' (fun t => by simp) t₁ t₂⟩
example := povzetek_gibalna 2 _ _ _ _ (telo_k two_ne_zero (10 : ℝ) 0 0) _ _ _ _ _ sis_prica 0 3

/-- Za izpit: P = F·v kot odvod dela po času; delo pri raztezanju vzmeti od 0 do s je ½ks².
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#izpit-moc
besedilo: »definicijo dela kot krivuljnega integrala in moči ter izpeljavo $P = \vec{F}\cdot\vec{v}$ in dela pri raztezanju vzmeti;« -/
theorem izpit_moc (F r v : ℝ → E) (hF : Continuous F) (h : ∀ t, HasDerivAt r (v t) t) (hv : Continuous v) (t₀ t k s : ℝ) :
    HasDerivAt (fun t => delo F v t₀ t) ⟪F t, v t⟫ t ∧ deriv r t = v t ∧ ∫ y in (0 : ℝ)..s, k * y = 1 / 2 * k * s ^ 2 :=
  ⟨moc_odv hF hv t₀ t, (h t).deriv, int_k k s⟩
example := izpit_moc (fun t : ℝ => t) _ _ continuous_id (premo (5 : ℝ)) continuous_const 0 3 200 0.1

/-! ## Naloga 1: klanec, trenje, trk, vzmet -/

/-- pomozno -/
theorem drs {m μ g v₀ s w : ℝ} {x v a : ℝ → ℝ} {t₁ : ℝ} (h : Drsenje m μ g v₀ s w x v a t₁) :
    delo (fun _ => -(μ * (m * g))) v 0 t₁ = -(μ * (m * g)) * s ∧ 1 / 2 * m * w ^ 2 - 1 / 2 * m * v₀ ^ 2 = -(μ * (m * g)) * s ∧ 0 ≤ w ∧ 0 ≤ v₀ := by
  have d : delo (fun _ => -(μ * (m * g))) v 0 t₁ = -(μ * (m * g)) * s := by
    rw [delo_stalna _ h.telo.hr (zv h.telo.hv), h.pot]; simp [mul_comm]
  have k := wk h.telo 0 t₁
  rw [d, h.kon, h.zac] at k
  simp only [Wk, Real.norm_eq_abs, sq_abs] at k
  exact ⟨d, k.symm, by rw [← h.kon]; exact h.naprej _ ⟨h.ht, le_rfl⟩, by rw [← h.zac]; exact h.naprej _ ⟨le_rfl, h.ht⟩⟩
/-- pomozno -/
theorem drs_prica {m μ g v₀ w : ℝ} (hm : 0 < m) (hμ : 0 < μ) (hg : 0 < g) (hw : 0 ≤ w) (h : w ≤ v₀) :
    Drsenje m μ g v₀ ((v₀ ^ 2 - w ^ 2) / (2 * (μ * g))) w (fun t => 0 + t • v₀ + (t ^ 2 / 2 / m) • (-(μ * (m * g)))) (fun t => v₀ + (t / m) • (-(μ * (m * g))))
      (fun _ => (1 / m) • (-(μ * (m * g)))) ((v₀ - w) / (μ * g)) where
  telo := telo_k hm.ne' _ _ _
  ht := div_nonneg (by linarith) (by positivity)
  naprej t ht := by
    have := (le_div_iff₀ (by positivity : 0 < μ * g)).1 ht.2
    rw [smul_eq_mul, show t / m * -(μ * (m * g)) = -(t * (μ * g)) by field_simp]; linarith
  zac := by simp
  pot := by simp only [smul_eq_mul]; field_simp; ring
  kon := by simp only [smul_eq_mul]; field_simp; ring
/-- pomozno -/
theorem va_med : 3.43103 < √(2 * 9.81 * 0.60) ∧ √(2 * 9.81 * 0.60) < 3.43104 ∧ √(2 * 9.81 * 0.60) ^ 2 = 2 * 9.81 * 0.60 :=
  ⟨(koren_med (hi := 3.43104) (by norm_num) (by norm_num) (by norm_num)).1, (koren_med (lo := 3.43103) (by norm_num) (by norm_num) (by norm_num)).2,
    Real.sq_sqrt (by norm_num)⟩

/-- Naloga 1, korak 1: po gladki klančini z višine h in po hrapavem delu dolžine s je ½m v_A² = mgh − μmgs, v_A = √(2g(h − μs)) ≈ 3,43 m/s.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga1-pred-trkom
besedilo: »Od vrha do trka: normalni sili ne opravljata dela, trenje opravi $A_{tr} = -\mu m_A g s$. Iz $\Delta W_k + \Delta W_p = A_{tr}$ sledi $\tfrac{1}{2}m_Av_A^2 = m_Agh - \mu m_Ags$, torej $v_A = \sqrt{2g(h - \mu s)}$. Ker je $h - \mu s = 0{,}80\,\mathrm{m} - 0{,}20 \cdot 1{,}0\,\mathrm{m} = 0{,}60\,\mathrm{m}$, je $v_A = \sqrt{2 \cdot 9{,}81 \cdot 0{,}60}\,\mathrm{m/s} \approx 3{,}43\,\mathrm{m/s}$.« -/
theorem naloga1_pred_trkom (m μ g h s vA : ℝ) (e : E) (N r u b : ℝ → E) (t₁ t₂ : ℝ) (x v a : ℝ → ℝ) (t₃ : ℝ) (hm : 0 < m) (hk : Spust m g e (fun _ => 0) N r u b)
    (h0 : u t₁ = 0) (hh : ⟪r t₁, e⟫ - ⟪r t₂, e⟫ = h) (hd : Drsenje m μ g ‖u t₂‖ s vA x v a t₃) :
    delo (fun _ => -(μ * (m * g))) v 0 t₃ = -(μ * m * g * s) ∧ 1 / 2 * m * vA ^ 2 = m * g * h - μ * m * g * s ∧ vA = √(2 * g * (h - μ * s)) ∧
      (0.80 - 0.20 * 1.0 : ℝ) = 0.60 ∧ (g = 9.81 → h = 0.80 → μ = 0.20 → s = 1.0 → vA = √(2 * 9.81 * 0.60) ∧ |vA - 3.43| < 0.005) := by
  obtain ⟨d1, d2, d3, -⟩ := drs hd
  have k := (sanke_obrazci m g h e _ N r u b t₁ t₂ hk hh).2 (fun _ => rfl) h0
  have w : 1 / 2 * m * vA ^ 2 = m * g * h - μ * m * g * s := by linarith
  have ev : vA = √(2 * g * (h - μ * s)) := (koren_je d3 (mul_left_cancel₀ hm.ne' (by linarith))).symm
  refine ⟨by rw [d1]; ring, w, ev, by norm_num, ?_⟩
  rintro rfl rfl rfl rfl
  have e2 : vA = √(2 * 9.81 * 0.60) := by rw [ev]; congr 1; norm_num
  obtain ⟨a1, a2, -⟩ := va_med
  exact ⟨e2, by rw [e2]; exact med (by linarith) (by linarith)⟩
example := naloga1_pred_trkom 0.40 0.20 9.81 0.80 _ 1 1 _ _ _ _ 0 (√(2 * 0.80 / 9.81)) _ _ _ _ (by norm_num) (pad 0.40 (by norm_num) 9.81) (by simp) (by
  simp only [smul_eq_mul, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2 * 0.80 / 9.81)]; norm_num [real_inner_eq_re_inner])
  (drs_prica (w := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by
    have : (1 : ℝ) ≤ 9.81 * √(2 * 0.80 / 9.81) := by
      have := (koren_med (u := 2 * 0.80 / 9.81) (lo := 0.4) (hi := 1) (by norm_num) (by norm_num) (by norm_num)).1
      linarith
    refine this.trans (le_of_eq ?_)
    rw [zero_add, smul_eq_mul, Real.norm_eq_abs, show √(2 * 0.80 / 9.81) / 0.40 * -(0.40 * 9.81) = -(9.81 * √(2 * 0.80 / 9.81)) by field_simp, abs_neg,
      abs_of_nonneg (by positivity)]))

/-- pomozno -/
theorem trkAB {vA uA uB : ℝ} (hv : vA = √(2 * 9.81 * 0.60)) (h : Prozni 0.40 1.20 vA uA uB) : uA = -(vA / 2) ∧ uB = vA / 2 := by
  have p : vA ≠ 0 := by rw [hv]; linarith [va_med.1]
  obtain ⟨a, b⟩ := (prozni (by norm_num) (by norm_num) p).1 h
  exact ⟨by rw [a]; norm_num; ring, by rw [b]; norm_num; ring⟩
/-- pomozno -/
theorem trkAB_prica : Prozni 0.40 1.20 (√(2 * 9.81 * 0.60)) (-(√(2 * 9.81 * 0.60) / 2)) (√(2 * 9.81 * 0.60) / 2) :=
  (prozni (by norm_num) (by norm_num) (by linarith [va_med.1])).2 ⟨by norm_num; ring, by norm_num; ring⟩

/-- Naloga 1, korak 2: po prožnem trku je v_A' ≈ −1,72 m/s (nazaj) in v_B' ≈ 1,72 m/s.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga1-trk
besedilo: »Prožni trk z mirujočo B: $v_A' = \dfrac{0{,}40 - 1{,}20}{1{,}60} \cdot 3{,}431\,\mathrm{m/s} \approx -1{,}72\,\mathrm{m/s}$ (A se odbije nazaj), $v_B' = \dfrac{2 \cdot 0{,}40}{1{,}60} \cdot 3{,}431\,\mathrm{m/s} \approx 1{,}72\,\mathrm{m/s}$.« -/
theorem naloga1_trk (vA uA uB : ℝ) (hv : vA = √(2 * 9.81 * 0.60)) (h : Prozni 0.40 1.20 vA uA uB) :
    uA = (0.40 - 1.20) / 1.60 * vA ∧ uB = 2 * 0.40 / 1.60 * vA ∧ |vA - 3.431| < 0.0005 ∧ |uA + 1.72| < 0.005 ∧ |uB - 1.72| < 0.005 := by
  obtain ⟨a, b⟩ := trkAB hv h
  obtain ⟨a1, a2, -⟩ := va_med
  rw [← hv] at a1 a2
  exact ⟨by rw [a]; norm_num; ring, by rw [b]; norm_num; ring, med (by linarith) (by linarith), abs_lt.2 ⟨by linarith, by linarith⟩, med (by linarith) (by linarith)⟩
example := naloga1_trk _ _ _ rfl trkAB_prica

/-- Naloga 1, korak 3: gibalna količina pred trkom in po njem je enaka, ≈ 1,37 kg m/s.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga1-preizkus
besedilo: »Preizkus gibalne količine: pred trkom $0{,}40 \cdot 3{,}431 \approx 1{,}37\,\mathrm{kg\,m/s}$, po trku $0{,}40 \cdot (-1{,}716) + 1{,}20 \cdot 1{,}716 \approx 1{,}37\,\mathrm{kg\,m/s}$.« -/
theorem naloga1_preizkus (vA uA uB : ℝ) (hv : vA = √(2 * 9.81 * 0.60)) (h : Prozni 0.40 1.20 vA uA uB) :
    0.40 * vA = 0.40 * uA + 1.20 * uB ∧ |0.40 * vA - 1.37| < 0.005 ∧ |0.40 * uA + 1.20 * uB - 1.37| < 0.005 := by
  obtain ⟨a1, a2, -⟩ := va_med
  rw [← hv] at a1 a2
  have g := h.G
  have k : |0.40 * vA - 1.37| < 0.005 := med (by linarith) (by linarith)
  exact ⟨g, k, by rw [← g]; exact k⟩
example := naloga1_preizkus _ _ _ rfl trkAB_prica

/-- Naloga 1, korak 4: B stisne vzmet, dokler ne obmiruje; največji skrček je v_B'√(m_B/k) ≈ 0,086 m.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga1-vzmet
besedilo: »Vzmet: na gladkem delu se mehanska energija ohranja, $\tfrac{1}{2}m_Bv_B'^2 = \tfrac{1}{2}kx^2$, zato $x = v_B'\sqrt{m_B/k} = 1{,}716 \cdot \sqrt{1{,}20/480}\,\mathrm{m} \approx 0{,}086\,\mathrm{m}$.« -/
theorem naloga1_vzmet (vA uA uB : ℝ) (hv : vA = √(2 * 9.81 * 0.60)) (h : Prozni 0.40 1.20 vA uA uB) (x v a : ℝ → ℝ) (t₂ : ℝ)
    (hT : Telo 1.20 (fun t => -480 * x t) x v a) (h0 : x 0 = 0) (h1 : v 0 = uB) (h2 : v t₂ = 0) (h3 : 0 ≤ x t₂) :
    1 / 2 * 1.20 * uB ^ 2 = 1 / 2 * 480 * x t₂ ^ 2 ∧ x t₂ = uB * √(1.20 / 480) ∧ |x t₂ - 0.086| < 0.0005 ∧ ∀ t, x t ≤ x t₂ := by
  obtain ⟨-, b⟩ := trkAB hv h
  obtain ⟨a1, a2, -⟩ := va_med
  rw [← hv] at a1 a2
  have k := vz_en hT 0 t₂
  rw [h0, h1, h2] at k
  have w : 1 / 2 * 1.20 * uB ^ 2 = 1 / 2 * 480 * x t₂ ^ 2 := by linarith
  have s : √(1.20 / 480 : ℝ) = 0.05 := koren_je (by norm_num) (by norm_num)
  have e : x t₂ = uB * √(1.20 / 480) := by
    rw [s]
    exact (sq_eq_sq₀ h3 (by rw [b]; linarith)).1 (by rw [mul_pow]; linarith)
  refine ⟨w, e, by rw [e, s, b]; exact med (by linarith) (by linarith), fun t => ?_⟩
  have k2 := vz_en hT t t₂
  rw [h2] at k2
  exact abs_le_of_sq_le_sq' (by have := sq_nonneg (v t); linarith) h3 |>.2
/-- pomozno -/
theorem n1_vz (u : ℝ) : Telo 1.20 (fun t => -480 * (fun t => u / 20 * sin (20 * t)) t) (fun t => u / 20 * sin (20 * t)) (fun t => u * cos (20 * t)) (fun t => -(u * 20) * sin (20 * t)) :=
  ⟨fun t => (odn (u / 20) 20 t).1.congr_deriv (by ring), fun t => (odn u 20 t).2, fun t => by simp only [smul_eq_mul]; norm_num; ring, by fun_prop⟩
example := naloga1_vzmet _ _ _ rfl trkAB_prica _ _ _ (π / 40) (n1_vz (√(2 * 9.81 * 0.60) / 2)) (by simp) (by simp) (by rw [show 20 * (π / 40) = π / 2 by ring, cos_pi_div_two, mul_zero])
  (by rw [show 20 * (π / 40) = π / 2 by ring, sin_pi_div_two]; positivity)

/-- Naloga 1, korak 5: A se s hitrostjo |v_A'| vrne na hrapavi del in se ustavi po d = v_A'²/(2μg) ≈ 0,75 m, kar je manj od 1,0 m.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga1-ustavitev
besedilo: »Klada A se vrne na hrapavi del in ga trenje ustavi: $\tfrac{1}{2}m_Av_A'^2 = \mu m_Agd$, torej $d = \dfrac{v_A'^2}{2\mu g} = \dfrac{1{,}716^2}{2 \cdot 0{,}20 \cdot 9{,}81}\,\mathrm{m} \approx 0{,}75\,\mathrm{m}$. To je manj od $1{,}0\,\mathrm{m}$, zato A klančine ne doseže več.« -/
theorem naloga1_ustavitev (vA uA uB d : ℝ) (hv : vA = √(2 * 9.81 * 0.60)) (h : Prozni 0.40 1.20 vA uA uB) (x v a : ℝ → ℝ) (t₁ : ℝ)
    (hd : Drsenje 0.40 0.20 9.81 |uA| d 0 x v a t₁) :
    1 / 2 * 0.40 * uA ^ 2 = 0.20 * 0.40 * 9.81 * d ∧ d = uA ^ 2 / (2 * 0.20 * 9.81) ∧ d = 0.75 ∧ d < 1.0 ∧ 1.0 - d = 0.25 := by
  obtain ⟨a0, -⟩ := trkAB hv h
  have k := (drs hd).2.1
  rw [sq_abs] at k
  have e : d = uA ^ 2 / (2 * 0.20 * 9.81) := by rw [eq_div_iff (by norm_num)]; linarith
  have e2 : d = 0.75 := by rw [e, a0, neg_sq, div_pow, hv, va_med.2.2]; norm_num
  exact ⟨by linarith, e, e2, by rw [e2]; norm_num, by rw [e2]; norm_num⟩
example := naloga1_ustavitev _ _ _ _ rfl trkAB_prica _ _ _ _ (drs_prica (by norm_num) (by norm_num) (by norm_num) le_rfl (abs_nonneg _))

/-! ## Naloga 2: izreka in delež -/

section Sis2
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
/-- Izrek: brez zunanjih sil (vsota nič) je G = Σmᵢvᵢ ves čas enaka začetni.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga2-izrek
besedilo: »Izrek: če je vsota zunanjih sil na sistem teles nič, je celotna gibalna količina $\vec{G} = \sum_i m_i\vec{v}_i$ stalna.« -/
theorem naloga2_izrek (m : ι → ℝ) (Fz : ι → ℝ → E) (F : ι → ι → ℝ → E) (r v a : ι → ℝ → E) (G : ℝ → E) (h : Sistem m Fz F r v a)
    (hG : ∀ t, G t = ∑ i, m i • v i t) (h0 : ∀ t, ∑ i, Fz i t = 0) (t : ℝ) : G t = G 0 := by
  rw [hG, hG]; exact ohranitev_gibalne m Fz F r v a h h0 t 0
example := naloga2_izrek _ _ _ _ _ _ _ sis_prica (fun _ => rfl) (fun t => by simp) 5

/-- Dokaz: dG/dt je vsota zunanjih in dvojna vsota notranjih sil; druga je zaradi F_ij = −F_ji nič, zato je pri ΣF_zun = 0 tudi dG/dt = 0.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga2-dokaz
besedilo: »Dokaz: $\dfrac{\mathrm{d}\vec{G}}{\mathrm{d}t} = \sum_i\vec{F}_i^{\text{zun}} + \sum_i\sum_{j\neq i}\vec{F}_{ij}$. Po tretjem Newtonovem zakonu je $\vec{F}_{ij} = -\vec{F}_{ji}$, zato je dvojna vsota nič, in pri $\sum\vec{F}^{\text{zun}} = 0$ je $\mathrm{d}\vec{G}/\mathrm{d}t = 0$.« -/
theorem naloga2_dokaz (m : ι → ℝ) (Fz : ι → ℝ → E) (F : ι → ι → ℝ → E) (r v a : ι → ℝ → E) (h : Sistem m Fz F r v a) (t : ℝ) :
    deriv (fun t => ∑ i, m i • v i t) t = ∑ i, Fz i t + ∑ i, ∑ j ∈ Finset.univ.erase i, F i j t ∧ ∑ i, ∑ j ∈ Finset.univ.erase i, F i j t = 0 ∧
      (∑ i, Fz i t = 0 → deriv (fun t => ∑ i, m i • v i t) t = 0) := by
  have n := notranje fun i j hij => h.tretji i j t hij
  have d := (sis_G h t).deriv
  exact ⟨by rw [d, n, add_zero], n, fun h0 => by rw [d, h0]⟩
example := naloga2_dokaz _ _ _ _ _ _ sis_prica 5
end Sis2

/-- Prožni trk: iz obeh ohranitvenih enačb z deljenjem sledi v₂' = v₁ + v₁'.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga2-prozni
besedilo: »Prožni trk: $m_1(v_1 - v_1') = m_2v_2'$ in $m_1(v_1^2 - v_1'^2) = m_2v_2'^2$. Deljenje druge enačbe s prvo da $v_2' = v_1 + v_1'$.« -/
theorem naloga2_prozni (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h : Prozni m₁ m₂ v₁ u₁ u₂) :
    m₁ * (v₁ - u₁) = m₂ * u₂ ∧ m₁ * (v₁ ^ 2 - u₁ ^ 2) = m₂ * u₂ ^ 2 ∧ m₁ * (v₁ ^ 2 - u₁ ^ 2) / (m₁ * (v₁ - u₁)) = v₁ + u₁ ∧ u₂ = v₁ + u₁ := by
  obtain ⟨a, b, c, -⟩ := prozni_izpeljava m₁ m₂ v₁ u₁ u₂ h1 h
  have hne := sub_ne_zero.2 h.ne.symm
  exact ⟨a, b, by field_simp; ring, c.symm⟩
example := naloga2_prozni _ _ _ _ _ (by norm_num) pr12

/-- Vstavljanje v₂' = v₁ + v₁' v prvo enačbo da v₁' = (m₁ − m₂)/(m₁ + m₂)·v₁ in v₂' = 2m₁/(m₁ + m₂)·v₁.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga2-hitrosti
besedilo: »Vstavimo v prvo: $m_1(v_1 - v_1') = m_2(v_1 + v_1')$, torej $v_1' = \dfrac{m_1 - m_2}{m_1 + m_2}\,v_1$ in $v_2' = v_1 + v_1' = \dfrac{2m_1}{m_1 + m_2}\,v_1$.« -/
theorem naloga2_hitrosti (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ 0) (h : Prozni m₁ m₂ v₁ u₁ u₂) :
    m₁ * (v₁ - u₁) = m₂ * (v₁ + u₁) ∧ u₁ = (m₁ - m₂) / (m₁ + m₂) * v₁ ∧ u₂ = v₁ + u₁ ∧ u₂ = 2 * m₁ / (m₁ + m₂) * v₁ := by
  obtain ⟨a, -, c, -⟩ := prozni_izpeljava m₁ m₂ v₁ u₁ u₂ h1 h
  obtain ⟨d, e⟩ := (prozni h1 h2 hv).1 h
  exact ⟨by rw [c]; exact a, d, c.symm, e⟩
example := naloga2_hitrosti _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) pr12

/-- pomozno -/
theorem np : Trk 1 3 (4 : ℝ) 0 1 1 := by norm_num [Trk]

/-- Popolnoma neprožni trk: v' = m₁v₁/(m₁ + m₂), W_k' = m₁/(m₁ + m₂)·½m₁v₁², izgubljeni delež m₂/(m₁ + m₂).
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga2-neprozni
besedilo: »Popolnoma neprožni trk: $v' = \dfrac{m_1v_1}{m_1 + m_2}$, $W_k' = \tfrac{1}{2}(m_1 + m_2)v'^2 = \dfrac{m_1}{m_1 + m_2} \cdot \tfrac{1}{2}m_1v_1^2$. V notranjo energijo preide delež $1 - \dfrac{m_1}{m_1 + m_2} = \dfrac{m_2}{m_1 + m_2}$.« -/
theorem naloga2_neprozni (m₁ m₂ v₁ w : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ 0) (h : Trk m₁ m₂ v₁ 0 w w) :
    w = m₁ * v₁ / (m₁ + m₂) ∧ 1 / 2 * (m₁ + m₂) * w ^ 2 = m₁ / (m₁ + m₂) * (1 / 2 * m₁ * v₁ ^ 2) ∧ (Wk m₁ v₁ - Wk (m₁ + m₂) w) / Wk m₁ v₁ = 1 - m₁ / (m₁ + m₂) ∧
      1 - m₁ / (m₁ + m₂) = m₂ / (m₁ + m₂) := by
  obtain ⟨a, -, -, -, d⟩ := neprozni h1 h2 hv h
  have e : 1 - m₁ / (m₁ + m₂) = m₂ / (m₁ + m₂) := by field_simp; ring
  exact ⟨a, by rw [a]; field_simp, by rw [d, e], e⟩
example := naloga2_neprozni _ _ _ _ (by norm_num) (by norm_num) (by norm_num) np

/-- Izgubljeni delež je manjši od 1, ker telesi po trku ne mirujeta; splošno (tudi drugo telo se giblje) po sprijetju obmirujeta natanko tedaj, ko je
celotna gibalna količina pred trkom nič.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga2-vsa
besedilo: »Ta delež je pri $m_1 > 0$ vedno manjši od 1: gibalna količina $m_1v_1 \neq 0$ se ohrani, zato se telesi po trku gibljeta in nekaj kinetične energije ostane. Vsa bi se pretvorila le, če bi bila celotna gibalna količina pred trkom nič.« -/
theorem naloga2_vsa (m₁ m₂ v₁ w : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ 0) (h : Trk m₁ m₂ v₁ 0 w w) (v v' u : ℝ) (h' : Trk m₁ m₂ v v' u u) :
    (Wk m₁ v₁ - Wk (m₁ + m₂) w) / Wk m₁ v₁ < 1 ∧ w ≠ 0 ∧ 0 < Wk (m₁ + m₂) w ∧ (Wk (m₁ + m₂) u = 0 ↔ m₁ * v + m₂ * v' = 0) := by
  obtain ⟨a, -, -, -, d⟩ := neprozni h1 h2 hv h
  have w0 : w ≠ 0 := by rw [a]; exact div_ne_zero (mul_ne_zero h1.ne' hv) (by positivity)
  refine ⟨by rw [d, div_lt_one (by positivity)]; linarith, w0, by rw [Wk]; positivity, ?_⟩
  simp only [Trk, smul_eq_mul] at h'
  rw [h', ← add_mul, Wk]
  have : m₁ + m₂ ≠ 0 := by positivity
  simp [this]
example := naloga2_vsa _ _ _ _ (by norm_num) (by norm_num) (by norm_num) np 3 (-1) 0 (by norm_num [Trk])

/-- Odgovor: hitrosti po prožnem trku in delež m₂/(m₁ + m₂) < 1 pri popolnoma neprožnem trku.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#naloga2-odgovor
besedilo: »Odgovor: $v_1' = \dfrac{m_1 - m_2}{m_1 + m_2}v_1$, $v_2' = \dfrac{2m_1}{m_1 + m_2}v_1$; pri popolnoma neprožnem trku se izgubi delež $m_2/(m_1 + m_2)$, nikoli vsa kinetična energija.« -/
theorem naloga2_odgovor (m₁ m₂ v₁ u₁ u₂ w : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ 0) (h : Prozni m₁ m₂ v₁ u₁ u₂) (h' : Trk m₁ m₂ v₁ 0 w w) :
    u₁ = (m₁ - m₂) / (m₁ + m₂) * v₁ ∧ u₂ = 2 * m₁ / (m₁ + m₂) * v₁ ∧ (Wk m₁ v₁ - Wk (m₁ + m₂) w) / Wk m₁ v₁ = m₂ / (m₁ + m₂) ∧ m₂ / (m₁ + m₂) < 1 :=
  ⟨((prozni h1 h2 hv).1 h).1, ((prozni h1 h2 hv).1 h).2, (neprozni h1 h2 hv h').2.2.2.2, by rw [div_lt_one (by positivity)]; linarith⟩
example := naloga2_odgovor 1.0 2.0 6.0 _ _ 2.0 (by norm_num) (by norm_num) (by norm_num) pr12 (by norm_num [Trk])

/-! ## Uporaba v stroki -/

/-- Charpyjev preizkus: kladivo (20 kg) z višine 1,50 m po lomu obmiruje na 1,10 m; delo proti sili preizkušanca je mgΔh = 20·9,81·0,40 ≈ 78 J.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#charpy
besedilo: »**Udarna žilavost (Charpyjev preizkus).** Kladivo nihala ($20\,\mathrm{kg}$) spustijo z višine $1{,}50\,\mathrm{m}$; ko prelomi zarezan preizkušanec, se dvigne le na $1{,}10\,\mathrm{m}$. Za lom je porabljeno $mg\Delta h = 20 \cdot 9{,}81 \cdot 0{,}40\,\mathrm{J} \approx 78\,\mathrm{J}$.« -/
theorem charpy (e : E) (T N r v a : ℝ → E) (t₁ t₂ : ℝ) (h : Spust 20 9.81 e T N r v a) (h1 : v t₁ = 0) (h2 : v t₂ = 0) (z1 : ⟪r t₁, e⟫ = 1.50)
    (z2 : ⟪r t₂, e⟫ = 1.10) : -delo T v t₁ t₂ = 20 * 9.81 * 0.40 ∧ |-delo T v t₁ t₂ - 78| < 0.5 := by
  have k := en h t₁ t₂
  rw [h1, h2, z1, z2] at k
  have k2 : -delo T v t₁ t₂ = 20 * 9.81 * 0.40 := by rw [k]; norm_num
  exact ⟨k2, by rw [k2, abs_lt]; norm_num⟩
/-- pomozno -/
theorem charpy_prica : Spust 20 9.81 (1 : ℝ) (fun t => (20 : ℝ) • (-(0.2 * π * π) * cos (π * t)) + (20 * 9.81 : ℝ) • (1 : ℝ)) (fun _ => 0) (fun t => 1.3 + 0.2 * cos (π * t))
    (fun t => -(0.2 * π) * sin (π * t)) (fun t => -(0.2 * π * π) * cos (π * t)) :=
  spust_p 20 9.81 (by simp) (fun t => (odn 0.2 π t).2.const_add 1.3) (fun t => (odn (-(0.2 * π)) π t).1.congr_deriv (by ring)) (by fun_prop)
example := charpy 1 _ _ _ _ _ 0 1 charpy_prica (by simp) (by simp) (by simp; norm_num) (by simp; norm_num)

/-- Nevtron pri čelnem prožnem trku: na enaki masi obstane, na 12-krat večji obdrži (11/13)² ≈ 72 % kinetične energije.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#moderator
besedilo: »Po formuli za čelni prožni trk nevtron na protonu (enaka masa) obstane, na jedru ogljika ($m_2 \approx 12m_1$) pa obdrži $(11/13)^2 \approx 72\,\%$ kinetične energije, zato v vodi« -/
theorem moderator (m v u₁ u₂ w₁ w₂ : ℝ) (hm : 0 < m) (hv : v ≠ 0) (h : Prozni m m v u₁ u₂) (h' : Prozni m (12 * m) v w₁ w₂) :
    u₁ = 0 ∧ Wk m w₁ / Wk m v = (11 / 13) ^ 2 ∧ |((11 / 13) ^ 2 : ℝ) * 100 - 72| < 0.5 := by
  have a := ((prozni hm hm hv).1 h).1
  have b := ((prozni hm (by positivity) hv).1 h').1
  have c : w₁ = -(11 / 13) * v := by rw [b]; field_simp; norm_num
  exact ⟨by rw [a, sub_self, zero_div, zero_mul], by rw [c, Wk, Wk]; field_simp, by rw [abs_lt]; norm_num⟩
example := moderator 1 13 0 13 (-11) 2 one_pos (by norm_num) ((prozni one_pos one_pos (by norm_num)).2 (by norm_num))
  ((prozni one_pos (by norm_num) (by norm_num)).2 (by norm_num))

/-- Ion, ki ga polje pospeši iz mirovanja z delom eU: ½mv² = eU; čas za razdaljo L je L√(m/(2eU)), pri istih eU in L torej sorazmeren s √m.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#masna-spektrometrija
besedilo: »**Masna spektrometrija.** Ion z nabojem $e$, pospešen z napetostjo $U$, dobi $\tfrac{1}{2}mv^2 = eU$, zato je čas, v katerem ion preleti isto razdaljo, sorazmeren s $\sqrt{m}$; na tem temelji« -/
theorem masna_spektrometrija (m m' eU L t t' s s' : ℝ) (R r v a R' r' v' a' : ℝ → E) (hm : 0 < m) (hm' : 0 < m') (hU : 0 < eU) (hL : 0 < L)
    (h : Telo m R r v a) (h' : Telo m' R' r' v' a') (h0 : v 0 = 0) (h0' : v' 0 = 0) (hd : delo R v 0 s = eU) (hd' : delo R' v' 0 s' = eU)
    (ht : ‖v s‖ * t = L) (ht' : ‖v' s'‖ * t' = L) :
    1 / 2 * m * ‖v s‖ ^ 2 = eU ∧ t = L * √(m / (2 * eU)) ∧ t' / t = √(m' / m) := by
  have g : ∀ {m t s : ℝ} {R r v a : ℝ → E}, 0 < m → Telo m R r v a → v 0 = 0 → delo R v 0 s = eU → ‖v s‖ * t = L →
      1 / 2 * m * ‖v s‖ ^ 2 = eU ∧ t = L * √(m / (2 * eU)) := by
    intro m t s R r v a hm h h0 hd ht
    have k := wk h 0 s
    rw [hd, h0, norm_zero] at k
    have k2 : 1 / 2 * m * ‖v s‖ ^ 2 = eU := by simp only [Wk] at k; linarith
    refine ⟨k2, ?_⟩
    have n : 0 < ‖v s‖ := by
      rcases (norm_nonneg (v s)).eq_or_lt with hh | hh
      · rw [← hh, zero_mul] at ht; linarith
      · exact hh
    have q : √(m / (2 * eU)) = 1 / ‖v s‖ := koren_je (by positivity) (by rw [← k2]; field_simp)
    rw [q, ← ht]; field_simp
  obtain ⟨a1, a2⟩ := g hm h h0 hd ht
  obtain ⟨-, b2⟩ := g hm' h' h0' hd' ht'
  refine ⟨a1, a2, ?_⟩
  rw [a2, b2, mul_div_mul_left _ _ hL.ne', ← Real.sqrt_div' _ (by positivity)]; congr 1; field_simp
/-- pomozno -/
theorem ion_delo (m s : ℝ) (hm : m ≠ 0) : delo (fun _ => (1 : ℝ)) (fun t => 0 + (t / m) • (1 : ℝ)) 0 s = s ^ 2 / 2 / m := by
  have k := telo_k hm (1 : ℝ) 0 0
  rw [delo_stalna (1 : ℝ) k.hr (zv k.hv)]; simp
example := masna_spektrometrija 2 8 1 1 1 2 2 4 _ _ _ _ _ _ _ _ two_pos (by norm_num) one_pos one_pos (telo_k (m := 2) two_ne_zero (1 : ℝ) 0 0)
  (telo_k (m := 8) (by norm_num) (1 : ℝ) 0 0) (by simp) (by simp) (by rw [ion_delo _ _ two_ne_zero]; norm_num) (by rw [ion_delo _ _ (by norm_num)]; norm_num)
  (by norm_num) (by norm_num)

/-- Črpalka: v času t dvigne maso ρQt za h; pri izkoristku η je Pηt = ρQt·gh, torej P = ρQgh/η ≈ 2,8 kW.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#crpalka
besedilo: »**Črpalke.** Za dvig $10\,\mathrm{L/s}$ vode za $20\,\mathrm{m}$ pri izkoristku $70\,\%$ potrebuje črpalka moč $P = \rho Q g h/\eta = 1000 \cdot 0{,}010 \cdot 9{,}81 \cdot 20/0{,}70\,\mathrm{W} \approx 2{,}8\,\mathrm{kW}$.« -/
theorem crpalka (P ρ Q g h η t : ℝ) (hη : 0 < η) (ht : 0 < t) (hP : P * η * t = ρ * (Q * t) * g * h) :
    P = ρ * Q * g * h / η ∧ (ρ = 1000 → Q = 10 / 1000 → g = 9.81 → h = 20 → η = 0.70 → P = 1000 * 0.010 * 9.81 * 20 / 0.70 ∧ |P - 2.8e3| < 0.05e3) := by
  have e : P = ρ * Q * g * h / η := by
    rw [eq_div_iff hη.ne']; exact mul_right_cancel₀ ht.ne' (by linarith)
  refine ⟨e, ?_⟩
  rintro rfl rfl rfl rfl rfl
  exact ⟨by rw [e]; norm_num, by rw [e, abs_lt]; norm_num⟩
example := crpalka (1000 * (10 / 1000) * 9.81 * 20 / 0.70) 1000 (10 / 1000) 9.81 20 0.70 5 (by norm_num) (by norm_num) (by norm_num)

/-! ## Korak za korakom: prožni trk kroglic -/

/-- pomozno -/
theorem kr {u₁ u₂ : ℝ} (h : Prozni 1.0 2.0 6.0 u₁ u₂) : u₁ = -2.0 ∧ u₂ = 4.0 := by
  obtain ⟨a, b⟩ := (prozni (by norm_num) (by norm_num) (by norm_num)).1 h
  exact ⟨by rw [a]; norm_num, by rw [b]; norm_num⟩

/-- Korak 1: ohranitev gibalne količine 1,0·6,0 = 1,0 v₁' + 2,0 v₂'.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kroglici-gibalna
besedilo: »**Ohranitev gibalne količine:** $1{,}0 \cdot 6{,}0 = 1{,}0\,v_1' + 2{,}0\,v_2'$.« -/
theorem kroglici_gibalna (u₁ u₂ : ℝ) (h : Prozni 1.0 2.0 6.0 u₁ u₂) : 1.0 * 6.0 = 1.0 * u₁ + 2.0 * u₂ ∧ u₁ = 6.0 - 2 * u₂ :=
  ⟨h.G, by have := h.G; norm_num at this ⊢; linarith⟩
example := kroglici_gibalna _ _ pr12

/-- Korak 2: ohranitev kinetične energije ½·1,0·36 = ½·1,0·v₁'² + ½·2,0·v₂'².
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kroglici-energija
besedilo: »**Ohranitev kinetične energije:** $\tfrac{1}{2} \cdot 1{,}0 \cdot 36 = \tfrac{1}{2} \cdot 1{,}0\,v_1'^2 + \tfrac{1}{2} \cdot 2{,}0\,v_2'^2$.« -/
theorem kroglici_energija (u₁ u₂ : ℝ) (h : Prozni 1.0 2.0 6.0 u₁ u₂) :
    1 / 2 * 1.0 * 36 = 1 / 2 * 1.0 * u₁ ^ 2 + 1 / 2 * 2.0 * u₂ ^ 2 ∧ (1 / 2 * 1.0 * 36 : ℝ) = 18 := by
  have := h.W; simp only [Wk] at this
  exact ⟨by rw [← this]; norm_num, by norm_num⟩
example := kroglici_energija _ _ pr12

/-- Korak 3: v₁' = (1,0 − 2,0)/3,0·6,0 = −2,0 m/s.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kroglici-prva
besedilo: »**Formula za prožni trk:** $v_1' = \frac{1{,}0 - 2{,}0}{3{,}0} \cdot 6{,}0\,\mathrm{m/s} = -2{,}0\,\mathrm{m/s}$.« -/
theorem kroglici_prva (u₁ u₂ : ℝ) (h : Prozni 1.0 2.0 6.0 u₁ u₂) : u₁ = (1.0 - 2.0) / 3.0 * 6.0 ∧ u₁ = -2.0 :=
  ⟨by rw [(kr h).1]; norm_num, (kr h).1⟩
example := kroglici_prva _ _ pr12

/-- Korak 4: v₂' = 2·1,0/3,0·6,0 = 4,0 m/s.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kroglici-druga
besedilo: »**Druga kroglica:** $v_2' = \frac{2 \cdot 1{,}0}{3{,}0} \cdot 6{,}0\,\mathrm{m/s} = 4{,}0\,\mathrm{m/s}$.« -/
theorem kroglici_druga (u₁ u₂ : ℝ) (h : Prozni 1.0 2.0 6.0 u₁ u₂) : u₂ = 2 * 1.0 / 3.0 * 6.0 ∧ u₂ = 4.0 :=
  ⟨by rw [(kr h).2]; norm_num, (kr h).2⟩
example := kroglici_druga _ _ pr12

/-- Korak 5: preizkus z izračunanima hitrostma: 6,0 kg m/s in 18 J kot pred trkom; edini par hitrosti po trku, lažja kroglica gre nazaj.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kroglici-preizkus
besedilo: »**Preizkus:** $1{,}0 \cdot (-2{,}0) + 2{,}0 \cdot 4{,}0 = 6{,}0\,\mathrm{kg\,m/s}$ ✓ in $\tfrac{1}{2} \cdot 1{,}0 \cdot 4{,}0 + \tfrac{1}{2} \cdot 2{,}0 \cdot 16 = 18\,\mathrm{J}$ ✓. Lažja kroglica se odbije nazaj.« -/
theorem kroglici_preizkus (u₁ u₂ : ℝ) : (Prozni 1.0 2.0 6.0 u₁ u₂ ↔ u₁ = -2.0 ∧ u₂ = 4.0) ∧ (1.0 * -2.0 + 2.0 * 4.0 : ℝ) = 6.0 ∧
    (1 / 2 * 1.0 * 4.0 + 1 / 2 * 2.0 * 16 : ℝ) = 18 ∧ (-2.0 : ℝ) < 0 :=
  ⟨⟨kr, by rintro ⟨rfl, rfl⟩; exact pr12⟩, by norm_num, by norm_num, by norm_num⟩

/-! ## Bolj natančno -/

/-- Delo po daljici od x do y.
pomozno -/
theorem daljica_zv {F : E → E} (hF : Continuous F) (x y : E) : Continuous fun t : ℝ => ⟪F (x + t • (y - x)), y - x⟫ := by fun_prop

/-- Če je delo zvezne sile po vsaki sklenjeni poti nič (zadoščajo že trikotniki), obstaja W_p z dW_p = −F·dr (F = −∇W_p); v krajevnem minimumu je
F = 0; v eni razsežnosti je F = −dW_p/dx.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#gradient
besedilo: »**Konservativna sila in gradient.** Če je $\oint\vec{F}\cdot\mathrm{d}\vec{r} = 0$ po vsaki sklenjeni poti, obstaja $W_p(\vec{r})$, da je $\vec{F} = -\nabla W_p$; v eni razsežnosti $F = -\mathrm{d}W_p/\mathrm{d}x$. Ravnovesne lege so v točkah, kjer je $\mathrm{d}W_p/\mathrm{d}x = 0$; minimum je stabilno ravnovesje.« -/
theorem gradient (F : E → E) (hF : Continuous F)
    (h : ∀ x y z : E, (∫ t in (0 : ℝ)..1, ⟪F (x + t • (y - x)), y - x⟫) + (∫ t in (0 : ℝ)..1, ⟪F (y + t • (z - y)), z - y⟫) +
      (∫ t in (0 : ℝ)..1, ⟪F (z + t • (x - z)), x - z⟫) = 0) :
    (∃ W, Potencialna F W ∧ ∀ x, IsLocalMin W x → F x = 0) ∧ ∀ (f W : ℝ → ℝ), Potencialna f W → ∀ x, f x = -deriv W x := by
  have loc : ∀ W, Potencialna F W → ∀ x, IsLocalMin W x → F x = 0 := fun W hW x hx => by
    have := hx.hasFDerivAt_eq_zero (hW.hW x)
    have k := congrArg (fun l : E →L[ℝ] ℝ => l (F x)) this
    simpa using k
  refine ⟨?_, fun f W hW x => ?_⟩
  · have aa : ∀ x : E, ∫ t in (0 : ℝ)..1, ⟪F (x + t • (x - x)), x - x⟫ = 0 := fun x => by simp
    have ob : ∀ x y : E, ∫ t in (0 : ℝ)..1, ⟪F (y + t • (x - y)), x - y⟫ = -∫ t in (0 : ℝ)..1, ⟪F (x + t • (y - x)), y - x⟫ := fun x y => by
      have := h x y x; rw [aa, add_zero] at this; linarith
    let W : E → ℝ := fun x => -∫ t in (0 : ℝ)..1, ⟪F (0 + t • (x - 0)), x - 0⟫
    have dif : ∀ x y, W y - W x = -∫ t in (0 : ℝ)..1, ⟪F (x + t • (y - x)), y - x⟫ := fun x y => by
      have := h 0 x y; rw [ob 0 y] at this; simp only [W]; linarith
    have hW : Potencialna F W := by
      refine ⟨hF, fun x => ?_⟩
      rw [hasFDerivAt_iff_isLittleO, Asymptotics.isLittleO_iff]
      intro ε hε
      obtain ⟨δ, hδ, hc⟩ := Metric.continuous_iff.1 hF x ε hε
      filter_upwards [Metric.ball_mem_nhds x hδ] with y hy
      have c : ∫ _t in (0 : ℝ)..1, ⟪F x, y - x⟫ = ⟪F x, y - x⟫ := by simp
      have e : W y - W x - (-(innerSL ℝ (F x))) (y - x) = -∫ t in (0 : ℝ)..1, ⟪F (x + t • (y - x)) - F x, y - x⟫ := by
        simp only [inner_sub_left (F _)]
        rw [intervalIntegral.integral_sub ((daljica_zv hF x y).intervalIntegrable _ _) (continuous_const.intervalIntegrable _ _), c, dif]
        simp; ring
      rw [e, norm_neg]
      have b := intervalIntegral.norm_integral_le_of_norm_le_const (a := (0 : ℝ)) (b := 1) (C := ε * ‖y - x‖) (f := fun t => ⟪F (x + t • (y - x)) - F x, y - x⟫)
        (fun t ht => by
          rw [Set.uIoc_of_le zero_le_one] at ht
          refine (norm_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
          rw [← dist_eq_norm]
          refine (hc _ ?_).le
          rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg ht.1.le]
          rw [Metric.mem_ball, dist_eq_norm] at hy
          nlinarith [ht.2, norm_nonneg (y - x)])
      simpa using b
    exact ⟨W, hW, loc W hW⟩
  · have := (hW.hW x).hasDerivAt.deriv
    rw [this]; simp
example := gradient (fun _ : ℝ => 3) continuous_const (fun x y z => by simp; ring)

/-- Sistem masnega središča: W_k = ½m_cel v_ms² + W_k'. Pri trku (gibalna količina se ohrani) ostane prvi člen enak, zato se izgubi največ W_k',
pri popolnoma neprožnem trku (vse hitrosti enake) pa ves W_k'.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#sistem-masnega-sredisca
besedilo: »**Sistem masnega središča.** Velja $W_k = \tfrac{1}{2}m_{\text{cel}}v_{ms}^2 + W_k'$, kjer je $W_k'$ kinetična energija glede na masno središče. Prvi člen se pri trku ohrani (ker se ohrani $\vec{G}$), zato se v notranjo energijo pretvori največ $W_k'$, pri popolnoma neprožnem trku ves.« -/
theorem sistem_masnega_sredisca {ι : Type*} [Fintype ι] (m : ι → ℝ) (v u : ι → E) (c c' : E) (hm : ∀ i, 0 ≤ m i) (hM : 0 < ∑ i, m i)
    (hc : (∑ i, m i) • c = ∑ i, m i • v i) (hc' : (∑ i, m i) • c' = ∑ i, m i • u i) (h : ∑ i, m i • v i = ∑ i, m i • u i) :
    ∑ i, Wk (m i) ‖v i‖ = Wk (∑ i, m i) ‖c‖ + ∑ i, Wk (m i) ‖v i - c‖ ∧ c' = c ∧
      ∑ i, Wk (m i) ‖v i‖ - ∑ i, Wk (m i) ‖u i‖ ≤ ∑ i, Wk (m i) ‖v i - c‖ ∧
      (∀ w, (∀ i, u i = w) → ∑ i, Wk (m i) ‖v i‖ - ∑ i, Wk (m i) ‖u i‖ = ∑ i, Wk (m i) ‖v i - c‖) := by
  have K : ∀ (v : ι → E) (c : E), (∑ i, m i) • c = ∑ i, m i • v i → ∑ i, Wk (m i) ‖v i‖ = Wk (∑ i, m i) ‖c‖ + ∑ i, Wk (m i) ‖v i - c‖ := by
    intro v c hc
    have a : ∀ i, Wk (m i) ‖v i - c‖ = Wk (m i) ‖v i‖ - ⟪m i • v i, c⟫ + 1 / 2 * ‖c‖ ^ 2 * m i := fun i => by
      rw [Wk, Wk, norm_sub_sq_real, inner_smul_left]; simp; ring
    rw [Finset.sum_congr rfl fun i _ => a i, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← sum_inner, ← hc, inner_smul_left, real_inner_self_eq_norm_sq,
      ← Finset.mul_sum, Wk]; simp; ring
  have e : c' = c := by
    have : (∑ i, m i) • c' = (∑ i, m i) • c := by rw [hc, hc', h]
    exact smul_right_injective E hM.ne' this
  have k1 := K v c hc
  have k2 := K u c (by rw [← e]; exact hc')
  refine ⟨k1, e, ?_, fun w hw => ?_⟩
  · have : 0 ≤ ∑ i, Wk (m i) ‖u i - c‖ := Finset.sum_nonneg fun i _ => by have := hm i; rw [Wk]; positivity
    linarith
  · have cw : c = w := by
      refine smul_right_injective E hM.ne' ?_
      simp only; rw [hc, h, Finset.sum_smul]; exact Finset.sum_congr rfl fun i _ => by rw [hw]
    have : ∑ i, Wk (m i) ‖u i - c‖ = 0 := Finset.sum_eq_zero fun i _ => by rw [hw, cw, sub_self, norm_zero, Wk]; ring
    linarith
example := sistem_masnega_sredisca (![1, 3] : Fin 2 → ℝ) (![4, 0] : Fin 2 → ℝ) (fun _ => 1) 1 1 (fun i => by fin_cases i <;> simp) (by simp [Fin.sum_univ_two]; norm_num)
  (by simp [Fin.sum_univ_two]; norm_num) (by simp [Fin.sum_univ_two]) (by simp [Fin.sum_univ_two]; norm_num)

/-! ## Preveri se -/

/-- Napačen odgovor 6,0: to je gibalna količina mv, kinetična energija ima hitrost na kvadrat in je drugačna.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kviz-gibalna
besedilo: »To je $mv = 6{,}0\,\mathrm{kg\,m/s}$, gibalna količina, ne energija; v kinetični energiji je hitrost na kvadrat.« -/
theorem kviz_gibalna (m v : ℝ) (hm : m = 2.0) (hv : v = 3.0) : m * v = 6.0 ∧ Wk m v ≠ 6.0 ∧ Wk m v = 1 / 2 * (m * v) * v := by
  exact ⟨by rw [hm, hv]; norm_num, by rw [hm, hv, Wk]; norm_num, by rw [Wk]; ring⟩
example := kviz_gibalna _ _ rfl rfl

/-- Rešitev: W_k = ½·2,0·9,0 = 9,0 J; brez faktorja ½ bi dobili 18.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kviz-kineticna
besedilo: »$W_k = \tfrac{1}{2}mv^2 = \tfrac{1}{2} \cdot 2{,}0 \cdot 9{,}0\,\mathrm{J} = 9{,}0\,\mathrm{J}$. $18\,\mathrm{J}$ dobiš, če pozabiš na faktor $\tfrac{1}{2}$, $6{,}0$ pa je gibalna količina v $\mathrm{kg\,m/s}$.« -/
theorem kviz_kineticna (m v : ℝ) (hm : m = 2.0) (hv : v = 3.0) : Wk m v = 1 / 2 * 2.0 * 9.0 ∧ Wk m v = 9.0 ∧ m * v ^ 2 = 18 ∧ m * v = 6.0 ∧ (9.0 : ℝ) ≠ 18 := by
  subst hm hv; rw [Wk]; norm_num
example := kviz_kineticna _ _ rfl rfl

/-- Rešitev: skupna hitrost je 1,0·4,0/4,0 = 1,0 m/s; 1,3 dobiš z deljenjem le s 3,0 kg, 2,0 pa z ohranitvijo kinetične energije, ki se tu ne ohrani.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kviz-vozicka
besedilo: »$v' = \frac{1{,}0 \cdot 4{,}0}{4{,}0}\,\mathrm{m/s} = 1{,}0\,\mathrm{m/s}$. Ohranja se gibalna količina, ne kinetična energija.« -/
theorem kviz_vozicka (w : ℝ) (h : Trk 1.0 3.0 (4.0 : ℝ) 0 w w) : w = 1.0 * 4.0 / 4.0 ∧ w = 1.0 ∧ |(1.0 * 4.0 / 3.0 : ℝ) - 1.3| < 0.05 ∧
    Wk (1.0 + 3.0) 2.0 = Wk 1.0 4.0 ∧ Wk (1.0 + 3.0) w < Wk 1.0 4.0 := by
  have e : w = 1.0 := by rw [(neprozni (by norm_num) (by norm_num) (by norm_num) h).1]; norm_num
  subst e
  exact ⟨by norm_num, rfl, by rw [abs_lt]; norm_num, by simp only [Wk]; norm_num, by simp only [Wk]; norm_num⟩
example := kviz_vozicka 1.0 (by norm_num [Trk])

/-- Rešitev: pri enakih masah prva obstane, druga dobi hitrost prve; če bi se sprijeli (v₁/2), bi se izgubila polovica kinetične energije.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kviz-enaki-krogli
besedilo: »Pri $m_1 = m_2$ je $v_1' = 0$ in $v_2' = v_1$: krogli si zamenjata hitrosti. Prvi odgovor bi bil popolnoma neprožen trk, pri katerem se izgubi polovica kinetične energije.« -/
theorem kviz_enaki_krogli (m v u₁ u₂ w : ℝ) (hm : 0 < m) (hv : v ≠ 0) (h : Prozni m m v u₁ u₂) (h' : Trk m m v 0 w w) :
    u₁ = 0 ∧ u₂ = v ∧ w = v / 2 ∧ (Wk m v - Wk (m + m) w) / Wk m v = 1 / 2 := by
  obtain ⟨a, b⟩ := (prozni hm hm hv).1 h
  obtain ⟨c, -, -, -, d⟩ := neprozni hm hm hv h'
  exact ⟨by rw [a]; simp, by rw [b]; field_simp; norm_num, by rw [c]; field_simp; norm_num, by rw [d]; field_simp; norm_num⟩
example := kviz_enaki_krogli 1 4 0 4 2 one_pos (by norm_num) ((prozni one_pos one_pos (by norm_num)).2 (by norm_num)) (by norm_num [Trk])

/-- Rešitev: dvigalo s stalno hitrostjo dvigne 500 kg za 20 m; delo vrvi je mgh = 98,1 kJ, povprečna moč v 25 s pa 3924 W ≈ 3,9 kW; brez g bi dobili 400.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kviz-dvigalo
besedilo: »$P = mgh/t = 500 \cdot 9{,}81 \cdot 20 / 25\,\mathrm{W} = 3924\,\mathrm{W} \approx 3{,}9\,\mathrm{kW}$. $98\,\mathrm{kW}$ je opravljeno delo v $\mathrm{kJ}$, ne moč.« -/
theorem kviz_dvigalo (e : E) (T N r v a : ℝ → E) (h : Spust 500 9.81 e T N r v a) (h1 : ‖v 25‖ = ‖v 0‖) (h2 : ⟪r 25, e⟫ - ⟪r 0, e⟫ = 20) :
    delo T v 0 25 / 25 = 500 * 9.81 * 20 / 25 ∧ delo T v 0 25 / 25 = 3924 ∧ |delo T v 0 25 / 25 - 3.9e3| < 0.05e3 ∧ |delo T v 0 25 - 98e3| < 0.5e3 ∧
      (500 * 20 / 25 : ℝ) = 400 := by
  have k := en h 0 25
  rw [h1] at k
  have k2 : delo T v 0 25 = 98100 := by rw [k]; linarith
  rw [k2]
  exact ⟨by norm_num, by norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, by norm_num⟩
example := kviz_dvigalo (1 : ℝ) _ _ _ _ _ (spust_p 500 9.81 (by simp) (premo (0.8 : ℝ)) (fun t => hasDerivAt_const t _) continuous_const) rfl (by simp; norm_num)

/-- Vektorja mv' in mv sta pri odboju nasprotna: velikosti sta enaki, razlika pa ni nič.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kviz-vektor
besedilo: »Gibalna količina je vektor: velikost je res enaka, smer pa se obrne, zato $\Delta\vec{G} = m\vec{v}\,' - m\vec{v} \neq 0$.« -/
theorem kviz_vektor (m : ℝ) (v v' : E) (hm : 0 < m) (hv : v ≠ 0) (h : v' = -v) : ‖v'‖ = ‖v‖ ∧ m • v' - m • v ≠ 0 ∧ ‖m • v' - m • v‖ = 2 * m * ‖v‖ := by
  have e : m • v' - m • v = (-(2 * m)) • v := by rw [h]; module
  refine ⟨by rw [h, norm_neg], by rw [e]; exact smul_ne_zero (by linarith) hv, ?_⟩
  rw [e, norm_smul, norm_neg, Real.norm_of_nonneg (by positivity)]
example := kviz_vektor 1 (3 : ℝ) _ one_pos (by norm_num) rfl

/-- Rešitev (os navzgor): pred odbojem −v, po njem +v, zato je ΔG = mv − (−mv) = 2mv; to je sunek rezultante, sunek sile tal N pa je še za mgΔt večji.
trditev: UNI-ULFKKT-FIZ/delo-energija-in-gibalna-kolicina#kviz-odboj
besedilo: »Navzgor vzemimo za pozitivno smer: $\Delta G = mv - (-mv) = 2mv$. Ta sunek žogi dajo tla, zato je sila tal med odbojem velika.« -/
theorem kviz_odboj (m g V t₁ t₂ : ℝ) (N r v a : ℝ → ℝ) (hN : Continuous N) (h : Telo m (fun t => N t - m * g) r v a) (h1 : v t₁ = -V) (h2 : v t₂ = V) :
    m * v t₂ - m * v t₁ = m * V - -(m * V) ∧ m * v t₂ - m * v t₁ = 2 * m * V ∧ ∫ t in t₁..t₂, N t = 2 * m * V + m * g * (t₂ - t₁) := by
  have e : m * v t₂ - m * v t₁ = 2 * m * V := by rw [h1, h2]; ring
  refine ⟨by rw [e]; ring, e, ?_⟩
  have k := sunek h t₁ t₂
  rw [intervalIntegral.integral_sub (hN.intervalIntegrable _ _) (continuous_const.intervalIntegrable _ _), intervalIntegral.integral_const] at k
  simp only [smul_eq_mul] at k; linarith
example := kviz_odboj 1 9.81 3 0 2 (fun _ => 3 + 1 * 9.81) _ _ _ continuous_const (by simpa only [add_sub_cancel_right] using telo_k one_ne_zero (3 : ℝ) 0 (-3)) (by simp)
  (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_FIZ.DeloEnergijaInGibalnaKolicina
