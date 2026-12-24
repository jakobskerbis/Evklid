/-
vir: content/lessons/MAT-SS-2/logaritemska-funkcija-in-enacbe.md
sha256: ff54f27c225ad993c2fa345fef9cf4c9d9c5823ecd3d3424782c5b63cf19ca4d
Model: logₐ je `Real.logb a`, desetiški log je `Real.logb 10`, aˣ je `Real.rpow`. V Leanu je `Real.logb` definiran za vsak x
  (log 0 = 0, log(−x) = log x), zato so pogoji »logaritmand > 0« predpostavke ali del množice rešitev, »logₐ(u(x)) obstaja« pa
  pomeni: obstaja eksponent y z aʸ = u(x) (`Dlog`, odtod D = {x : u(x) > 0}). `Graf f D` je množica točk (x, f(x)), x ∈ D;
  zrcaljenje čez y = x je zamenjava koordinat (`Prod.swap`), premik in razteg sta preslikavi točk. `NavAs f r`: premica x = r je
  navpična asimptota, tj. |f(x)| → ∞, ko gre x z desne proti r; vodoravna asimptota y = b je limita b v −∞. »≈ v« pomeni interval
  pol enote zadnjega mesta okoli v. Enote (Hz, mm, tedni, besede na minuto) so izpuščene.
Ni v Leanu: definicija logaritemske funkcije in glava tabele; besedila nalog, vprašanja in ponujeni odgovori; navodila (uvedi novo
  neznanko, naredi preizkus, prevedi v potenco); točkovanje; razlaga oznak; uvodna zgodba, simulacija, prepogibanje lista in risanje
  grafov kot dejanje; najboljša strategija ugibanja (dokazano je, kdaj je 2ⁿ ≥ 10⁶); magnituda potresa, slovarji.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.LogaritemskaFunkcijaInEnacbe
open Finset Filter Asymptotics Topology
open Real (logb)

/-! ## Pomožne trditve -/
/-- Pomožno: meje za log(1 − x) iz vrste (|x| < 1, n členov).
pomozno -/
theorem log_vrsta (x : ℝ) (hx : |x| < 1) (n : ℕ) : -(∑ i ∈ range n, x ^ (i + 1) / (i + 1)) - |x| ^ (n + 1) / (1 - |x|) ≤ Real.log (1 - x) ∧
    Real.log (1 - x) ≤ -(∑ i ∈ range n, x ^ (i + 1) / (i + 1)) + |x| ^ (n + 1) / (1 - |x|) := by
  have h := Real.abs_log_sub_add_sum_range_le hx n
  rw [abs_le] at h
  constructor <;> linarith [h.1, h.2]
/-- Pomožno: 1,609437 < ln 5 < 1,609438.
pomozno -/
theorem ln5 : 1.609437 < Real.log 5 ∧ Real.log 5 < 1.609438 := by
  have h := log_vrsta (1 / 5) (by norm_num [abs_of_pos]) 12
  norm_num [Finset.sum_range_succ, abs_of_pos] at h
  have e : Real.log 5 = 2 * Real.log 2 - Real.log (4 / 5) := by
    rw [Real.log_div (by norm_num) (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; push_cast; ring
  have l1 := Real.log_two_gt_d9
  have l2 := Real.log_two_lt_d9
  constructor <;> linarith [h.1, h.2]
/-- Pomožno: meje kvocienta: iz a₁ < a < a₂, b₁ < b < b₂ (a₁ ≥ 0, b₁ > 0) sledi a₁/b₂ < a/b < a₂/b₁.
pomozno -/
theorem kvocient {a b a₁ a₂ b₁ b₂ : ℝ} (ha₁ : 0 ≤ a₁) (hb₁ : 0 < b₁) (h1 : a₁ < a) (h2 : a < a₂) (h3 : b₁ < b) (h4 : b < b₂) :
    a₁ / b₂ < a / b ∧ a / b < a₂ / b₁ := by
  have hb : 0 < b := by linarith
  have hb2 : 0 < b₂ := by linarith
  constructor
  · rw [div_lt_div_iff₀ hb2 hb]; nlinarith
  · rw [div_lt_div_iff₀ hb hb₁]; nlinarith
/-- Pomožno (za približke potenc): če je e·q = p in aᵠ < yᵖ < bᵠ (y > 0, b ≥ 0), je a < y^e < b.
pomozno -/
theorem koren_med {y a b e : ℝ} {p : ℤ} {q : ℕ} (hy : 0 < y) (hb : 0 ≤ b) (he : e * q = p) (h1 : a ^ q < y ^ p) (h2 : y ^ p < b ^ q) :
    a < y ^ e ∧ y ^ e < b := by
  have hz0 : 0 ≤ y ^ e := Real.rpow_nonneg hy.le e
  have hz : (y ^ e) ^ q = y ^ p := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hy.le, he, Real.rpow_intCast]
  constructor
  · by_contra h
    have := pow_le_pow_left₀ hz0 (not_lt.mp h) q
    linarith
  · by_contra h
    have := pow_le_pow_left₀ hb (not_lt.mp h) q
    linarith
/-- Pomožno: logₐ(aˣ) = x (a > 0, a ≠ 1).
pomozno -/
theorem log_pot (a x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Real.logb a (a ^ x) = x :=
  Real.logb_rpow ha ha1
/-- Pomožno: log₂ 2ⁿ za n = −2, …, 4 in log₃ 3ⁿ za n = 0, 1, 2.
pomozno -/
theorem vrednosti : Real.logb 2 (1 / 4) = -2 ∧ Real.logb 2 (1 / 2) = -1 ∧ Real.logb 2 1 = 0 ∧ Real.logb 2 2 = 1 ∧ Real.logb 2 4 = 2 ∧
    Real.logb 2 8 = 3 ∧ Real.logb 2 16 = 4 ∧ Real.logb 2 32 = 5 ∧ Real.logb 3 1 = 0 ∧ Real.logb 3 3 = 1 ∧ Real.logb 3 9 = 2 := by
  have lp : ∀ k : ℝ, Real.logb 2 ((2 : ℝ) ^ k) = k := fun k => log_pot 2 k (by norm_num) (by norm_num)
  have lp3 : ∀ k : ℝ, Real.logb 3 ((3 : ℝ) ^ k) = k := fun k => log_pot 3 k (by norm_num) (by norm_num)
  refine ⟨?_, ?_, Real.logb_one, Real.logb_self_eq_one (by norm_num), ?_, ?_, ?_, ?_, Real.logb_one,
    Real.logb_self_eq_one (by norm_num), ?_⟩
  · rw [show (1 / 4 : ℝ) = 2 ^ (-2 : ℝ) by norm_num [Real.rpow_neg], lp]
  · rw [show (1 / 2 : ℝ) = 2 ^ (-1 : ℝ) by norm_num, lp]
  · rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, lp]
  · rw [show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, lp]
  · rw [show (16 : ℝ) = 2 ^ (4 : ℝ) by norm_num, lp]
  · rw [show (32 : ℝ) = 2 ^ (5 : ℝ) by norm_num, lp]
  · rw [show (9 : ℝ) = 3 ^ (2 : ℝ) by norm_num, lp3]
/-- Pomožno: za a > 0, a ≠ 1, A > 0 je logₐ A = c ⟺ A = a^c.
pomozno -/
theorem v_potenco (a A c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) : Real.logb a A = c ↔ A = a ^ c := by
  rw [Real.logb_eq_iff_rpow_eq ha ha1 hA, eq_comm]

/-! ## Razlaga 1 in 2 -/
/-- Graf funkcije f na množici D: točke (x, f(x)) z x ∈ D. -/
def Graf (f : ℝ → ℝ) (D : Set ℝ) : Set (ℝ × ℝ) := {T | T.1 ∈ D ∧ T.2 = f T.1}
/-- Definicijsko območje funkcije x ↦ logₐ(u(x)): tisti x, za katere obstaja eksponent y z aʸ = u(x). -/
def Dlog (a : ℝ) (u : ℝ → ℝ) : Set ℝ := {x | ∃ y : ℝ, a ^ y = u x}
/-- Premica x = r je navpična asimptota grafa f: |f(x)| raste čez vse meje, ko gre x z desne proti r. -/
def NavAs (f : ℝ → ℝ) (r : ℝ) : Prop := Tendsto (fun x => |f x|) (𝓝[>] r) atTop
/-- Eksponent y z aʸ = u(x) obstaja natanko tedaj, ko je u(x) > 0.
pomozno -/
theorem dlog (a : ℝ) (u : ℝ → ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Dlog a u = {x | 0 < u x} := by
  ext x
  exact ⟨fun ⟨y, h⟩ => show 0 < u x from h ▸ Real.rpow_pos_of_pos ha y, fun h => ⟨logb a (u x), Real.rpow_logb ha ha1 h⟩⟩
/-- Edina navpična asimptota grafa c·logₐ(x − p) + q (c ≠ 0) je x = p.
pomozno -/
theorem asim (a p c q r : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hc : c ≠ 0) : NavAs (fun x => c * logb a (x - p) + q) r ↔ r = p := by
  have hl : Real.log a ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one ha ha1
  constructor
  · intro h
    by_contra hr
    have h1 : ContinuousAt (fun x : ℝ => Real.log (x - p)) r := ContinuousAt.log (by fun_prop) (sub_ne_zero.2 hr)
    have h2 : ContinuousAt (fun x => |c * logb a (x - p) + q|) r := by
      simp only [Real.logb]; exact ((continuousAt_const.mul (h1.div_const _)).add continuousAt_const).abs
    exact not_tendsto_nhds_of_tendsto_atTop h _ (h2.tendsto.mono_left nhdsWithin_le_nhds)
  · rintro rfl
    have h1 : Tendsto (fun x : ℝ => x - r) (𝓝[>] r) (𝓝[>] 0) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, eventually_nhdsWithin_of_forall fun x hx => sub_pos.2 hx⟩
      have : Tendsto (fun x : ℝ => x - r) (𝓝 r) (𝓝 (r - r)) := (continuous_id.sub continuous_const).tendsto r
      rw [sub_self] at this; exact this.mono_left nhdsWithin_le_nhds
    have hk : 0 < |c / Real.log a| := abs_pos.2 (div_ne_zero hc hl)
    have h3 := tendsto_atTop_add_const_right _ (-|q|)
      ((tendsto_neg_atBot_atTop.comp (Real.tendsto_log_nhdsGT_zero.comp h1)).const_mul_atTop hk)
    refine tendsto_atTop_mono (fun x => ?_) h3
    have e : c * logb a (x - r) + q = c / Real.log a * Real.log (x - r) - -q := by rw [Real.logb]; ring
    have b := abs_sub_abs_le_abs_sub (c / Real.log a * Real.log (x - r)) (-q)
    have d := mul_le_mul_of_nonneg_left (neg_le_abs (Real.log (x - r))) hk.le
    rw [abs_mul, abs_neg] at b; show |c / Real.log a| * -Real.log (x - r) + -|q| ≤ |c * logb a (x - r) + q|; rw [e]; linarith
/-- Graf c·logₐ(x − p) + q nastane iz grafa logₐ s preslikavo (x, y) ↦ (x + p, cy + q).
pomozno -/
theorem graf_pre (a p c q : ℝ) : Graf (fun x => c * logb a (x - p) + q) (Set.Ioi p) = (fun T : ℝ × ℝ => (T.1 + p, c * T.2 + q))
    '' Graf (logb a) (Set.Ioi 0) := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨(x - p, logb a (x - p)), ⟨sub_pos.2 h1, rfl⟩, Prod.ext (sub_add_cancel x p) h2.symm⟩
  · rintro ⟨⟨u, v⟩, ⟨h1, h2⟩, h⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    have h1' : 0 < u := h1
    have h2' : v = logb a u := h2
    exact ⟨show p < u + p by linarith, show c * v + q = c * logb a (u + p - p) + q by rw [add_sub_cancel_right, h2']⟩
/-- Graf logₐ je zrcalna slika grafa aˣ pri zamenjavi koordinat (x, y) ↦ (y, x), tj. čez premico y = x.
pomozno -/
theorem graf_zrcalo (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Graf (logb a) (Set.Ioi 0) = Prod.swap '' Graf (fun x => a ^ x) Set.univ := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨(y, x), ⟨trivial, ((v_potenco a x y ha ha1 h1).1 h2.symm)⟩, rfl⟩
  · rintro ⟨⟨u, v⟩, ⟨-, h2⟩, h⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    have h2' : v = a ^ u := h2
    exact ⟨show 0 < v from h2' ▸ Real.rpow_pos_of_pos ha u, show u = logb a v by rw [h2', log_pot a u ha ha1]⟩
/-- Logaritem števila A ≤ 0 ne obstaja: noben eksponent c ne da bᶜ = A.
pomozno -/
theorem nedef (b A : ℝ) (hb : 0 < b) (hA : A ≤ 0) : ¬ ∃ c : ℝ, b ^ c = A :=
  fun ⟨c, h⟩ => absurd (Real.rpow_pos_of_pos hb c) (by rw [h]; exact not_lt.2 hA)
/-- Za osnovo 2 in A > 0: log₂ A = c ⟺ A = 2ᶜ.
pomozno -/
theorem pot2 (A c : ℝ) (hA : 0 < A) : logb 2 A = c ↔ A = 2 ^ c := v_potenco 2 A c (by norm_num) (by norm_num) hA
/-- Uvod: ton s frekvenco ν = 440·2ˣ je x oktav nad A natanko tedaj, ko je x = log₂(ν/440); pri 110 Hz je to −2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#uvod
besedilo: »Ta obratna pot je logaritem, zapisan kot funkcija: $x = \log_2 \dfrac{\nu}{440\,\mathrm{Hz}}$. Struna A na kitari zveni pri $110\,\mathrm{Hz}$ in aplikacija pokaže $-2$, dve oktavi niže.« -/
theorem uvod (ν x : ℝ) (hν : 0 < ν) : (ν = 440 * 2 ^ x ↔ x = logb 2 (ν / 440)) ∧ logb 2 (110 / 440) = -2 := by
  refine ⟨?_, by rw [show (110 / 440 : ℝ) = 1 / 4 by norm_num]; exact vrednosti.1⟩
  rw [eq_comm (a := x), pot2 _ _ (by positivity), div_eq_iff (by norm_num), mul_comm]
example := uvod 110 (-2) (by norm_num)
/-- Razlaga 1, tabela: log₂(ν/440) pri ν = 110, 220, 440, 880, 1760 je −2, −1, 0, 1, 2; premisli: 3520 : 440 = 8 = 2³, torej 3 oktave; frekvence 0 ne da
nobeno število oktav (440·2ˣ > 0).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#oktave
besedilo: »Ker je $3520 : 440 = 8 = 2^3$, je ton $3$ oktave nad A. Pri $0 \mathrm{Hz}$ ni nobenega odgovora: potenca $2^x$ je vedno pozitivna, zato nobeno število oktav ne da frekvence $0$. Logaritem števila $0$ (in negativnega števila) ne obstaja.« -/
theorem oktave : Real.logb 2 (110 / 440) = -2 ∧ Real.logb 2 (220 / 440) = -1 ∧ Real.logb 2 (440 / 440) = 0 ∧ Real.logb 2 (880 / 440) = 1 ∧
    Real.logb 2 (1760 / 440) = 2 ∧ (3520 : ℝ) / 440 = 8 ∧ (8 : ℝ) = 2 ^ 3 ∧ Real.logb 2 (3520 / 440) = 3 ∧
    (¬ ∃ x : ℝ, 440 * (2 : ℝ) ^ x = 0) ∧ {A : ℝ | ∃ x : ℝ, (2 : ℝ) ^ x = A} = Set.Ioi 0 := by
  obtain ⟨v1, v2, v3, v4, v5, v6, -⟩ := vrednosti
  have k : ∀ x y : ℝ, x / 440 = y → logb 2 (x / 440) = logb 2 y := fun x y h => by rw [h]
  refine ⟨(k _ _ (by norm_num)).trans v1, (k _ _ (by norm_num)).trans v2, (k _ _ (by norm_num)).trans v3, (k _ _ (by norm_num)).trans v4,
    (k _ _ (by norm_num)).trans v5, by norm_num, by norm_num, (k _ _ (by norm_num)).trans v6, ?_, dlog 2 (fun A => A) (by norm_num) (by norm_num)⟩
  exact fun ⟨x, hx⟩ => by linarith [Real.rpow_pos_of_pos (show (0 : ℝ) < 2 by norm_num) x]
/-- Razlaga 2: log₂ 2ⁿ = n za vsako celo število n, zato je tabela log₂ x pri x = 1/2, 1, 2, 4, 8 enaka −1, 0, 1, 2, 3.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#tabela-log2
besedilo: »**2. Od tabele do grafa.** Izpustimo glasbo in vzemimo kar $y = \log_2 x$. Vrednosti preberemo iz potenc števila $2$:« -/
theorem tabela_log2 : (∀ n : ℤ, logb 2 ((2 : ℝ) ^ n) = n) ∧ logb 2 (1 / 2) = -1 ∧ logb 2 1 = 0 ∧ logb 2 2 = 1 ∧ logb 2 4 = 2 ∧
    logb 2 8 = 3 :=
  ⟨fun n => by rw [← Real.rpow_intCast, log_pot 2 _ (by norm_num) (by norm_num)], vrednosti.2.1, vrednosti.2.2.1,
    vrednosti.2.2.2.1, vrednosti.2.2.2.2.1, vrednosti.2.2.2.2.2.1⟩
/-- Razlaga 2: (2, 4) je na grafu 2ˣ, (4, 2) na grafu log₂ x; graf log₂ je zrcalna slika grafa 2ˣ čez y = x; 2ˣ → 0, ko gre x proti −∞ (vodoravna asimptota
y = 0), edina navpična asimptota grafa log₂ pa je x = 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#zrcaljenje-grafa
besedilo: »Točka $(2, 4)$ na grafu $y = 2^x$ zato preide v točko $(4, 2)$ na grafu $y = \log_2 x$. Predstavljaj si list, na katerem je narisan graf $y = 2^x$ in črtkana premica $y = x$ (simetrala lihih kvadrantov). Če list prepogneš po črtkani premici, se graf odtisne na drugo stran in nastane graf $y = \log_2 x$. Vodoravna asimptota $y = 0$ eksponentne funkcije se pri tem spremeni v navpično asimptoto $x = 0$.« -/
theorem zrcaljenje_grafa : ((2, 4) : ℝ × ℝ) ∈ Graf (fun x => 2 ^ x) Set.univ ∧ ((4, 2) : ℝ × ℝ) ∈ Graf (logb 2) (Set.Ioi 0) ∧ Graf (logb 2)
    (Set.Ioi 0) = Prod.swap '' Graf (fun x => (2 : ℝ) ^ x) Set.univ ∧ Tendsto (fun x : ℝ => (2 : ℝ) ^ x) atBot (𝓝 0) ∧ ∀ r, NavAs (logb 2)
    r ↔ r = 0 := by
  refine ⟨⟨trivial, show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num⟩, ⟨show (0 : ℝ) < 4 by norm_num, vrednosti.2.2.2.2.1.symm⟩,
    graf_zrcalo 2 (by norm_num) (by norm_num), tendsto_rpow_atBot_of_base_gt_one 2 (by norm_num), fun r => ?_⟩
  simpa using asim 2 0 1 0 r (by norm_num) (by norm_num) one_ne_zero
/-- Razlaga 2, tabela: log₂ x pri x = 1/2, 1, 2, 4, 8 je −1, 0, 1, 2, 3; točka (2, 4) grafa 2ˣ preide v (4, 2) grafa log₂ x; obratni funkciji: logₐ aˣ = x
in a^(logₐ x) = x (x > 0); splošno je (x, y) na grafu aˣ natanko tedaj, ko je (y, x) na grafu logₐ (zrcaljenje čez y = x).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#obratni
besedilo: »Funkciji, ki druga drugi »izničita« učinek, imenujemo **obratni (inverzni) funkciji**: velja $\log_a a^x = x$ in $a^{\log_a x} = x$ za $x > 0$. Grafa obratnih funkcij sta vedno zrcalna čez premico $y = x$.« -/
theorem obratni (a x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) : (2 : ℝ) ^ (2 : ℝ) = 4 ∧ Real.logb 2 4 = 2 ∧ Real.logb a (a ^ x) = x ∧
    a ^ (Real.logb a x) = x ∧ (∀ u v : ℝ, 0 < v → (a ^ u = v ↔ Real.logb a v = u)) := by
  refine ⟨by norm_num, (vrednosti).2.2.2.2.1, log_pot a x ha ha1, Real.rpow_logb ha ha1 hx,
    fun u v hv => (Real.logb_eq_iff_rpow_eq ha ha1 hv).symm⟩
example := obratni (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hx := (by norm_num : (0 : ℝ) < 4))

/-! ## Razlaga 3 in 4: definicija in lastnosti -/
/-- Razlaga 3 (Povzetek): zaloga vrednosti logₐ na (0, ∞) je ℝ: za vsak y obstaja x > 0 z logₐ x = y.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#zaloga
besedilo: »Njena **zaloga vrednosti** je $Z_f = \mathbb{R}$: logaritem je lahko poljubno realno število.« -/
theorem zaloga (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (y : ℝ) : ∃ x : ℝ, 0 < x ∧ Real.logb a x = y :=
  ⟨a ^ y, Real.rpow_pos_of_pos ha y, log_pot a y ha ha1⟩
example := zaloga (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1))
/-- Razlaga 4: logₐ za a > 1 na (0, ∞) strogo narašča; edina ničla je x = 1, graf gre skozi (a, 1); logₐ x < 0 ⟺ x ∈ (0, 1), logₐ x > 0 ⟺ x ∈ (1, ∞).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#lastnosti-vecja
besedilo: »Za $a > 1$ funkcija strogo narašča« -/
theorem lastnosti_vecja (a : ℝ) (ha : 1 < a) : StrictMonoOn (Real.logb a) (Set.Ioi 0) ∧ Real.logb a 1 = 0 ∧ Real.logb a a = 1 ∧
    (∀ x : ℝ, 0 < x → (Real.logb a x = 0 ↔ x = 1)) ∧ (∀ x : ℝ, 0 < x → (Real.logb a x < 0 ↔ x < 1)) ∧
    (∀ x : ℝ, 0 < x → (0 < Real.logb a x ↔ 1 < x)) := by
  have hmono : StrictMonoOn (Real.logb a) (Set.Ioi 0) := fun x hx y hy h =>
    (Real.logb_lt_logb_iff ha hx hy).mpr h
  refine ⟨hmono, Real.logb_one, Real.logb_self_eq_one ha, fun x hx => ?_, fun x hx => ?_, fun x hx => ?_⟩
  · rw [v_potenco a x 0 (by linarith) ha.ne' hx, Real.rpow_zero]
  · rw [← Real.logb_one (b := a)]; exact Real.logb_lt_logb_iff ha hx one_pos
  · rw [← Real.logb_one (b := a)]; exact Real.logb_lt_logb_iff ha one_pos hx
example := lastnosti_vecja (ha := (by norm_num : (1 : ℝ) < 2))
/-- Razlaga 4: log_(1/a) x = −logₐ x (a > 0, a ≠ 1, x > 0), zato sta grafa simetrična glede na os x; iz aʸ = x sledi (1/a)^(−y) = x.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#simetrija
besedilo: »Grafa funkcij $y = \log_a x$ in $y = \log_{\frac{1}{a}} x$ sta simetrična glede na os $x$, ker je $\log_{\frac{1}{a}} x = -\log_a x$: iz $a^y = x$ sledi $\left(\frac{1}{a}\right)^{-y} = x$.« -/
theorem simetrija (a x y : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) : Real.logb (1 / a) x = -Real.logb a x ∧
    (a ^ y = x → (1 / a) ^ (-y) = x) := by
  have _h := And.intro ha1 hx
  refine ⟨by rw [Real.logb, Real.logb, one_div, Real.log_inv, div_neg], fun h => ?_⟩
  rw [one_div, Real.inv_rpow ha.le, Real.rpow_neg ha.le, inv_inv, h]
example := simetrija (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hx := (by norm_num : (0 : ℝ) < 8))
/-- Razlaga 4 in ustno vprašanje 2: za 0 < a < 1 logₐ na (0, ∞) strogo pada, edina ničla je x = 1, graf gre skozi (a, 1); logₐ x > 0 ⟺ x ∈ (0, 1), logₐ x <
0 ⟺ x ∈ (1, ∞).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#lastnosti-manjsa
besedilo: »Funkcija je strogo padajoča. Njena edina ničla je $x = 1$, graf pa gre tudi skozi točko $(a, 1)$. Os $y$ je navpična asimptota grafa. Funkcija je pozitivna na intervalu $(0, 1)$ in negativna na intervalu $(1, \infty)$.« -/
theorem lastnosti_manjsa (a : ℝ) (h0 : 0 < a) (h1 : a < 1) : StrictAntiOn (Real.logb a) (Set.Ioi 0) ∧ Real.logb a 1 = 0 ∧
    Real.logb a a = 1 ∧ (∀ x : ℝ, 0 < x → (Real.logb a x = 0 ↔ x = 1)) ∧ (∀ x : ℝ, 0 < x → (0 < Real.logb a x ↔ x < 1)) ∧
    (∀ x : ℝ, 0 < x → (Real.logb a x < 0 ↔ 1 < x)) := by
  have hb : 1 < 1 / a := by rw [lt_div_iff₀ h0]; linarith
  have hs : ∀ x, Real.logb a x = -Real.logb (1 / a) x := by
    intro x; rw [Real.logb, Real.logb, one_div, Real.log_inv, div_neg, neg_neg]
  obtain ⟨m, -, -, z, n, p⟩ := lastnosti_vecja (1 / a) hb
  refine ⟨fun x hx y hy h => ?_, Real.logb_one, ?_, fun x hx => ?_, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hs, hs]; exact neg_lt_neg (m hx hy h)
  · have : Real.log a ≠ 0 := (Real.log_neg h0 h1).ne
    rw [Real.logb, div_self this]
  · rw [hs, neg_eq_zero]; exact z x hx
  · rw [hs, neg_pos]; exact n x hx
  · rw [hs, neg_lt_zero]; exact p x hx
example := lastnosti_manjsa (h0 := (by norm_num : (0 : ℝ) < 1 / 2)) (h1 := (by norm_num : (1 / 2 : ℝ) < 1))
/-- Razlaga 4, tabela: pri obeh vrstah osnov (a > 0, a ≠ 1) je edina ničla na (0, ∞) x = 1.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#tabela-nicla
besedilo: »| ničla | $x = 1$ | $x = 1$ |« -/
theorem tabela_nicla (a x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) : logb a x = 0 ↔ x = 1 := by
  rw [v_potenco a x 0 ha ha1 hx, Real.rpow_zero]
example := tabela_nicla (1 / 2) 1 (by norm_num) (by norm_num) one_pos
/-- Razlaga 4, tabela: pri obeh vrstah osnov je edina navpična asimptota grafa logₐ premica x = 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#tabela-asimptota
besedilo: »| asimptota | $x = 0$ | $x = 0$ |« -/
theorem tabela_asimptota (a r : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : NavAs (logb a) r ↔ r = 0 := by
  simpa using asim a 0 1 0 r ha ha1 one_ne_zero
example := tabela_asimptota (1 / 2) 0 (by norm_num) (by norm_num)
/-- Razlaga 4, tabela: logₐ x < 0 natanko na (0, 1) pri a > 1 oziroma natanko na (1, ∞) pri 0 < a < 1.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#tabela-negativna
besedilo: »| $f(x) < 0$ | $(0, 1)$ | $(1, \infty)$ |« -/
theorem tabela_negativna (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (1 < a ∧ {x | 0 < x ∧ logb a x < 0} = Set.Ioo 0 1) ∨
    (a < 1 ∧ {x | 0 < x ∧ logb a x < 0} = Set.Ioi 1) := by
  rcases lt_or_gt_of_ne ha1 with h | h
  · refine Or.inr ⟨h, Set.ext fun x => ⟨fun ⟨p, q⟩ => ((lastnosti_manjsa a ha h).2.2.2.2.2 x p).1 q, fun q => ?_⟩⟩
    have p : 0 < x := lt_trans one_pos q
    exact ⟨p, ((lastnosti_manjsa a ha h).2.2.2.2.2 x p).2 q⟩
  · exact Or.inl ⟨h, Set.ext fun x => and_congr_right fun p => (lastnosti_vecja a h).2.2.2.2.1 x p⟩
example := tabela_negativna 2 (by norm_num) (by norm_num)
/-- Razlaga 4, tabela: logₐ x > 0 natanko na (1, ∞) pri a > 1 oziroma natanko na (0, 1) pri 0 < a < 1.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#tabela-pozitivna
besedilo: »| $f(x) > 0$ | $(1, \infty)$ | $(0, 1)$ |« -/
theorem tabela_pozitivna (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (1 < a ∧ {x | 0 < x ∧ 0 < logb a x} = Set.Ioi 1) ∨
    (a < 1 ∧ {x | 0 < x ∧ 0 < logb a x} = Set.Ioo 0 1) := by
  rcases lt_or_gt_of_ne ha1 with h | h
  · exact Or.inr ⟨h, Set.ext fun x => and_congr_right fun p => (lastnosti_manjsa a ha h).2.2.2.2.1 x p⟩
  · refine Or.inl ⟨h, Set.ext fun x => ⟨fun ⟨p, q⟩ => ((lastnosti_vecja a h).2.2.2.2.2 x p).1 q, fun q => ?_⟩⟩
    have p : 0 < x := lt_trans one_pos q
    exact ⟨p, ((lastnosti_vecja a h).2.2.2.2.2 x p).2 q⟩
example := tabela_pozitivna (1 / 2) (by norm_num) (by norm_num)
/-- Razlaga 4 (navpična asimptota in neomejenost): pri a > 1 je za vsak M logₐ x < M na (0, a^M), graf pa ni navzgor omejen; log₂ x = 10 natanko pri x =
1024.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#asimptota
besedilo: »Os $y$ je **navpična asimptota**: pri $a > 1$ se graf, ko gre $x$ proti $0$, spušča neomejeno navzdol in se osi $y$ približuje, a je nikoli ne doseže. Osi $y$ graf ne seka, ker $0$ ni v definicijskem območju. Za $x > 1$ graf pri $a > 1$ narašča vse počasneje, a ni navzgor omejen: $\log_2 x = 10$ doseže šele pri $x = 1024$.« -/
theorem asimptota (a : ℝ) (ha : 1 < a) : (∀ M : ℝ, ∃ δ > 0, ∀ x, 0 < x → x < δ → Real.logb a x < M) ∧ (∀ M : ℝ, ∃ x > 0, M < Real.logb a x)
    ∧ (∀ x : ℝ, 0 < x → (Real.logb 2 x = 10 ↔ x = 1024)) := by
  have ha0 : 0 < a := by linarith
  refine ⟨fun M => ⟨a ^ M, Real.rpow_pos_of_pos ha0 M, fun x hx hxd => ?_⟩,
    fun M => ⟨a ^ (M + 1), Real.rpow_pos_of_pos ha0 _, ?_⟩, fun x hx => ?_⟩
  · have := (Real.logb_lt_logb_iff ha hx (Real.rpow_pos_of_pos ha0 M)).mpr hxd
    rwa [log_pot a M ha0 ha.ne'] at this
  · rw [log_pot a _ ha0 ha.ne']; linarith
  · rw [v_potenco 2 x 10 (by norm_num) (by norm_num) hx]; norm_num
example := asimptota (ha := (by norm_num : (1 : ℝ) < 2))
/-- Razlaga 4 (tabela, 0 < a < 1): tudi tu je os y navpična asimptota: za vsak M je logₐ x > M na (0, a^M); graf ni navzdol omejen.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#asimptota-manjsa
besedilo: »Os $y$ je navpična asimptota grafa.« -/
theorem asimptota_manjsa (a : ℝ) (h0 : 0 < a) (h1 : a < 1) : (∀ M : ℝ, ∃ δ > 0, ∀ x, 0 < x → x < δ → M < Real.logb a x) ∧
    (∀ M : ℝ, ∃ x > 0, Real.logb a x < M) := by
  have ha1 : a ≠ 1 := h1.ne
  refine ⟨fun M => ⟨a ^ M, Real.rpow_pos_of_pos h0 M, fun x hx hxd => ?_⟩, fun M => ⟨a ^ (M - 1), Real.rpow_pos_of_pos h0 _, ?_⟩⟩
  · have := (Real.logb_lt_logb_iff_of_base_lt_one h0 h1 (Real.rpow_pos_of_pos h0 M) hx).mpr hxd
    rwa [log_pot a M h0 ha1] at this
  · rw [log_pot a _ h0 ha1]; linarith
example := asimptota_manjsa (h0 := (by norm_num : (0 : ℝ) < 1 / 2)) (h1 := (by norm_num : (1 / 2 : ℝ) < 1))
/-- Razlaga 4: pri a > 1 logₐ x (tudi za x > 1) narašča vse počasneje: logₐ je strogo konkavna na (0, ∞) (in zato tudi na (1, ∞)).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#vse-pocasneje
besedilo: »Za $x > 1$ graf pri $a > 1$ narašča vse počasneje,« -/
theorem vse_pocasneje (a : ℝ) (ha : 1 < a) : StrictConcaveOn ℝ (Set.Ioi 0) (Real.logb a) ∧ StrictConcaveOn ℝ (Set.Ioi 1) (Real.logb a) := by
  have hla : 0 < Real.log a := Real.log_pos ha
  have h : StrictConcaveOn ℝ (Set.Ioi 0) (Real.logb a) := by
    refine ⟨convex_Ioi 0, fun x hx y hy hxy s t hs ht hst => ?_⟩
    have hc := strictConcaveOn_log_Ioi.2 hx hy hxy hs ht hst
    simp only [smul_eq_mul] at hc ⊢; simp only [Real.logb]; rw [lt_div_iff₀ hla]
    have e : (s * (Real.log x / Real.log a) + t * (Real.log y / Real.log a)) * Real.log a =
        s * Real.log x + t * Real.log y := by field_simp
    rw [e]; exact hc
  exact ⟨h, h.subset (fun x (hx : 1 < x) => (show (0 : ℝ) < x by linarith)) (convex_Ioi 1)⟩
example := vse_pocasneje (ha := (by norm_num : (1 : ℝ) < 2))

/-! ## Razlaga 5: premiki in raztegi -/
/-- Razlaga 5: graf logₐ(x − p) + q je slika grafa logₐ pri premiku (x, y) ↦ (x + p, y + q).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#premik-grafa
besedilo: »Funkcijo $g(x) = \log_a (x - p) + q$ dobimo iz $y = \log_a x$ s premikom za $p$ v smeri osi $x$ in za $q$ v smeri osi $y$« -/
theorem premik_grafa (a p q : ℝ) : Graf (fun x => logb a (x - p) + q) (Set.Ioi p) =
    (fun T : ℝ × ℝ => (T.1 + p, T.2 + q)) '' Graf (logb a) (Set.Ioi 0) := by simpa using graf_pre a p 1 q
/-- Razlaga 5: edina navpična asimptota grafa logₐ(x − p) + q je x = p.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#premik-asimptota
besedilo: »asimptota je premica $x = p$« -/
theorem premik_asimptota (a p q r : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : NavAs (fun x => logb a (x - p) + q) r ↔ r = p := by
  simpa using asim a p 1 q r ha ha1 one_ne_zero
example := premik_asimptota 3 2 1 2 (by norm_num) (by norm_num)
/-- Razlaga 5: logₐ(x − p) je definiran natanko za x − p > 0, torej na (p, ∞).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#premik-obmocje
besedilo: »definicijsko območje je $(p, \infty)$, ker mora veljati $x - p > 0$« -/
theorem premik_obmocje (a p : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Dlog a (fun x => x - p) = {x | 0 < x - p} ∧ {x : ℝ | 0 < x - p} = Set.Ioi p :=
  ⟨dlog a _ ha ha1, Set.ext fun _ => sub_pos⟩
example := premik_obmocje 3 2 (by norm_num) (by norm_num)
/-- Razlaga 5: g(x) = logₐ(x − p) + q: pogoj x − p > 0 ⟺ x > p (asimptota x = p, D = (p, ∞)); točka (1, 0) preide v (1 + p, q) (a > 0, a ≠ 1).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#premik
besedilo: »definicijsko območje je $(p, \infty)$, ker mora veljati $x - p > 0$, - točka $(1, 0)$ preide v $(1 + p, q)$.« -/
theorem premik (a p q x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (0 < x - p ↔ p < x) ∧ Real.logb a ((1 + p) - p) + q = q := by
  have _h := And.intro ha ha1
  refine ⟨sub_pos, ?_⟩
  rw [add_sub_cancel_right, Real.logb_one, zero_add]
example := premik (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1))
/-- Razlaga 5, premisli: log₂(x + 3) = log₂(x − (−3)), asimptota x = −3, točka (1, 0) preide v (−2, 0): log₂(−2 + 3) = log₂ 1 = 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#premik-levo
besedilo: »Asimptota je $x = -3$, točka $(1, 0)$ pa preide v $(-2, 0)$. Tu je $p = -3$, ker je $x + 3 = x - (-3)$, zato se graf premakne za $3$ v levo. Preizkus: $\log_2 (-2 + 3) = \log_2 1 = 0$.« -/
theorem premik_levo (x : ℝ) : x + 3 = x - (-3) ∧ Real.logb 2 (-2 + 3) = 0 ∧ (0 < x + 3 ↔ -3 < x) ∧
    (∀ r, NavAs (fun x => logb 2 (x + 3)) r ↔ r = -3) ∧ Graf (fun x => logb 2 (x + 3)) (Set.Ioi (-3)) = (fun T : ℝ × ℝ => (T.1 - 3, T.2))
    '' Graf (logb 2) (Set.Ioi 0) := by
  refine ⟨by ring, by norm_num, by constructor <;> intro h <;> linarith, fun r => ?_, ?_⟩
  · simpa using asim 2 (-3) 1 0 r (by norm_num) (by norm_num) one_ne_zero
  · simpa [sub_eq_add_neg] using graf_pre 2 (-3) 1 0
/-- Razlaga 5 (raztegi): c·logₐ x preslika (x, y) v (x, cy): ničla x = 1 ostane, (a, 1) preide v (a, c); log₄ x = (1/2)·log₂ x (4ʸ = x ⟹ 2^(2y) = x).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#raztegi
besedilo: »točka $(a, 1)$ pa preide v $(a, c)$. Na primer $y = \log_4 x$ je graf $y = \log_2 x$, v smeri osi $y$ skrčen s faktorjem $\frac{1}{2}$, ker iz $4^y = x$ sledi $2^{2y} = x$.« -/
theorem raztegi (a c x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : c * Real.logb a 1 = 0 ∧ c * Real.logb a a = c ∧
    Real.logb 4 x = 1 / 2 * Real.logb 2 x ∧ ∀ y : ℝ, (4 : ℝ) ^ y = (2 : ℝ) ^ (2 * y) := by
  have haa : Real.logb a a = 1 := by have := log_pot a 1 ha ha1; rwa [Real.rpow_one] at this
  refine ⟨by rw [Real.logb_one, mul_zero], by rw [haa, mul_one], ?_, fun y => ?_⟩
  · rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num]; simp only [Real.logb]; rw [Real.log_rpow (by norm_num)]; ring
  · rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
example := raztegi (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1))
/-- Razlaga 5 (raztegi): graf c·logₐ x je slika grafa logₐ pri (x, y) ↦ (x, cy); pri c > 1 so točke (y ≠ 0) dlje od osi x (razteg), pri 0 < c < 1
bliže (skrčitev), pri c < 0 pa je to razteg za |c| in nato zrcaljenje čez os x.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#razteg-graf
besedilo: »Pri $g(x) = c \cdot \log_a x$ se vsaka vrednost pomnoži s $c$: točka $(x, y)$ preide v $(x, cy)$. Pri $c > 1$ se graf raztegne v smeri osi $y$, pri $0 < c < 1$ se skrči, pri $c < 0$ pa se še prezrcali čez os $x$.« -/
theorem razteg_graf (a c : ℝ) : Graf (fun x => c * logb a x) (Set.Ioi 0) = (fun T : ℝ × ℝ => (T.1, c * T.2)) '' Graf (logb a) (Set.Ioi 0) ∧
    (1 < c → ∀ y : ℝ, y ≠ 0 → |y| < |c * y|) ∧ (0 < c → c < 1 → ∀ y : ℝ, y ≠ 0 → |c * y| < |y|) ∧
    (c < 0 → Graf (fun x => c * logb a x) (Set.Ioi 0) =
      (fun T : ℝ × ℝ => (T.1, -T.2)) '' ((fun T : ℝ × ℝ => (T.1, |c| * T.2)) '' Graf (logb a) (Set.Ioi 0))) := by
  have g : Graf (fun x => c * logb a x) (Set.Ioi 0) = (fun T : ℝ × ℝ => (T.1, c * T.2)) '' Graf (logb a) (Set.Ioi 0) := by
    simpa using graf_pre a 0 c 0
  refine ⟨g, fun h y hy => ?_, fun h0 h y hy => ?_, fun h => ?_⟩
  · rw [abs_mul, abs_of_pos (show 0 < c by linarith)]; nlinarith [abs_pos.2 hy]
  · rw [abs_mul, abs_of_pos h0]; nlinarith [abs_pos.2 hy]
  · rw [g, Set.image_image]; simp only [abs_of_neg h, neg_mul, neg_neg]
example := (razteg_graf 2 3).2.1 (by norm_num) 1 one_ne_zero
example := (razteg_graf 2 (1 / 2)).2.2.1 (by norm_num) (by norm_num) 1 one_ne_zero
example := (razteg_graf 2 (-3)).2.2.2 (by norm_num)
/-- Razlaga 5: za vsako funkcijo f na D in k > 0 je graf f(kx) slika grafa f pri (x, y) ↦ (x/k, y): pri k > 1 so točke k-krat bliže osi y
(skrčitev), pri 0 < k < 1 dlje (razteg); posebej za logₐ na (0, ∞).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#skrcitev-graf
besedilo: »Pri $g(x) = \log_a (kx)$ s $k > 0$ se graf v smeri osi $x$ pri $k > 1$ skrči s faktorjem $k$, pri $0 < k < 1$ pa raztegne s faktorjem $\frac{1}{k}$ (kot pri vsaki funkciji).« -/
theorem skrcitev_graf (a k : ℝ) (hk : 0 < k) :
    (∀ (f : ℝ → ℝ) (D : Set ℝ), Graf (fun x => f (k * x)) {x | k * x ∈ D} = (fun T : ℝ × ℝ => (T.1 / k, T.2)) '' Graf f D) ∧
    Graf (fun x => logb a (k * x)) (Set.Ioi 0) = (fun T : ℝ × ℝ => (T.1 / k, T.2)) '' Graf (logb a) (Set.Ioi 0) ∧
    (1 < k → ∀ x : ℝ, 0 < x → x / k < x) ∧ (k < 1 → ∀ x : ℝ, 0 < x → x < x / k) := by
  have g : ∀ (f : ℝ → ℝ) (D : Set ℝ), Graf (fun x => f (k * x)) {x | k * x ∈ D} = (fun T : ℝ × ℝ => (T.1 / k, T.2)) '' Graf f D := by
    intro f D; ext ⟨x, y⟩; constructor
    · rintro ⟨h1, h2⟩; exact ⟨(k * x, y), ⟨h1, h2⟩, Prod.ext (mul_div_cancel_left₀ x hk.ne') rfl⟩
    · rintro ⟨⟨u, v⟩, ⟨h1, h2⟩, h⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      have e : k * (u / k) = u := mul_div_cancel₀ u hk.ne'
      exact ⟨show k * (u / k) ∈ D by rw [e]; exact h1, show v = f (k * (u / k)) by rw [e]; exact h2⟩
  refine ⟨g, ?_, fun h x hx => div_lt_self hx h, fun h x hx => by rw [lt_div_iff₀ hk]; nlinarith⟩
  rw [← g, show {x : ℝ | k * x ∈ Set.Ioi 0} = Set.Ioi 0 from Set.ext fun x => mul_pos_iff_of_pos_left hk]
example := (skrcitev_graf 2 4 (by norm_num)).2.2.1 (by norm_num) 1 one_pos
example := (skrcitev_graf 2 (1 / 4) (by norm_num)).2.2.2 (by norm_num) 1 one_pos
/-- Razlaga 5, razteg: pri c ≠ 0 je za x > 0 še vedno c·logₐ x = 0 ⟺ x = 1, edina navpična asimptota je x = 0, logₐ x pa obstaja natanko na (0, ∞).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#razteg-ohrani
besedilo: »Ničla $x = 1$, asimptota $x = 0$ in $D_g = (0, \infty)$ ostanejo« -/
theorem razteg_ohrani (a c x r : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hc : c ≠ 0) (hx : 0 < x) : (c * logb a x = 0 ↔ x = 1) ∧
    (NavAs (fun x => c * logb a x) r ↔ r = 0) ∧ Dlog a (fun x => x) = Set.Ioi 0 :=
  ⟨by rw [mul_eq_zero, or_iff_right hc, tabela_nicla a x ha ha1 hx], by simpa using asim a 0 c 0 r ha ha1 hc, dlog a _ ha ha1⟩
example := razteg_ohrani 2 3 1 0 (by norm_num) (by norm_num) (by norm_num) one_pos
/-- Razlaga 5 in Povzetek: logₐ(kx) = logₐ k + logₐ x (k, x > 0); log₂(4x) = 2 + log₂ x; ničla logₐ(kx) je x = 1/k (a > 0, a ≠ 1): edina pozitivna rešitev
logₐ(kx) = 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#skrcitev
besedilo: »Pri logaritmu pa je $\log_a (kx) = \log_a k + \log_a x$, zato je to hkrati premik za $\log_a k$ v smeri osi $y$: graf $y = \log_2 (4x)$ je graf $y = \log_2 x$, premaknjen za $2$ navzgor.« -/
theorem skrcitev (a k x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hk : 0 < k) (hx : 0 < x) : Real.logb a (k * x) = Real.logb a k + Real.logb a x ∧
    Real.logb 2 (4 * x) = 2 + Real.logb 2 x ∧ Real.logb a (k * (1 / k)) = 0 ∧ ∀ z : ℝ, 0 < z → (Real.logb a (k * z) = 0 ↔ z = 1 / k) := by
  refine ⟨Real.logb_mul hk.ne' hx.ne', ?_, ?_, fun z hz => ?_⟩
  · rw [Real.logb_mul (by norm_num) hx.ne', (vrednosti).2.2.2.2.1]
  · rw [mul_one_div_cancel hk.ne', Real.logb_one]
  · rw [v_potenco a (k * z) 0 ha ha1 (mul_pos hk hz), Real.rpow_zero, eq_div_iff hk.ne', mul_comm]
example := skrcitev (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hk := (by norm_num : (0 : ℝ) < 4)) (hx := (by norm_num : (0 : ℝ) < 1))

/-! ## Razlaga 6–8 -/
/-- Razlaga 5: pri k > 0 je edina navpična asimptota grafa logₐ(kx) x = 0, edina ničla na (0, ∞) pa x = 1/k.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#skrcitev-asimptota
besedilo: »Asimptota $x = 0$ ostane, ničla pa je $x = \frac{1}{k}$.« -/
theorem skrcitev_asimptota (a k x r : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hk : 0 < k) (hx : 0 < x) : (NavAs (fun x => logb a (k * x)) r ↔ r = 0)
    ∧ (logb a (k * x) = 0 ↔ x = 1 / k) := by
  refine ⟨?_, (skrcitev a k x ha ha1 hk hx).2.2.2 x hx⟩
  rw [← tabela_asimptota a r ha ha1]
  by_cases hr : r = 0
  · subst hr
    have h := (asim a 0 1 (logb a k) 0 ha ha1 one_ne_zero).2 rfl
    refine iff_of_true (Tendsto.congr' ?_ h) ((tabela_asimptota a 0 ha ha1).2 rfl)
    filter_upwards [self_mem_nhdsWithin] with y hy
    rw [Real.logb_mul hk.ne' (ne_of_gt hy), sub_zero, one_mul, add_comm]
  · refine iff_of_false (fun h => ?_) (fun h => hr ((tabela_asimptota a r ha ha1).1 h))
    have h1 : ContinuousAt (fun x : ℝ => Real.log (k * x)) r := ContinuousAt.log (by fun_prop) (mul_ne_zero hk.ne' hr)
    have h2 : ContinuousAt (fun x => |logb a (k * x)|) r := by simp only [Real.logb]; exact (h1.div_const _).abs
    exact not_tendsto_nhds_of_tendsto_atTop h _ (h2.tendsto.mono_left nhdsWithin_le_nhds)
example := skrcitev_asimptota 2 4 1 0 (by norm_num) (by norm_num) (by norm_num) one_pos
/-- Razlaga 6: 6 − 2x > 0 ⟺ x < 3; x² − x − 6 = (x − 3)(x + 2) > 0 ⟺ x < −2 ali x > 3.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#definicijsko
besedilo: »Za $f(x) = \log_3 (6 - 2x)$ rešimo neenačbo $6 - 2x > 0$ in dobimo $x < 3$, torej $D_f = (-\infty, 3)$. Če je pod logaritmom kvadratni izraz, rešimo kvadratno neenačbo. Pri $\log (x^2 - x - 6)$ ima izraz $(x - 3)(x + 2)$ ničli $-2$ in $3$; parabola je odprta navzgor, zato je izraz pozitiven zunaj ničel in $D = (-\infty, -2) \cup (3, \infty)$.« -/
theorem definicijsko (x : ℝ) : (0 < 6 - 2 * x ↔ x < 3) ∧ x ^ 2 - x - 6 = (x - 3) * (x + 2) ∧ (0 < x ^ 2 - x - 6 ↔ x < -2 ∨ 3 < x) := by
  refine ⟨by constructor <;> intro h <;> linarith, by ring, ?_⟩
  constructor
  · intro h
    by_contra hc
    push Not at hc
    nlinarith [hc.1, hc.2]
  · rintro (h | h) <;> nlinarith
/-- Razlaga 7: logₐ A = c ⟺ A = aᶜ (a > 0, a ≠ 1, A > 0).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#tip-potenca
besedilo: »$\log_a A = c$: po definiciji zapišemo $A = a^c$« -/
theorem tip_potenca (a A c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) : logb a A = c ↔ A = a ^ c := v_potenco a A c ha ha1 hA
example := tip_potenca 2 8 3 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 7: iz enakosti logaritmov pozitivnih števil z isto osnovo sledi enakost logaritmandov (in obratno).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#tip-enaka
besedilo: »$\log_a A = \log_a B$: sklepamo $A = B$« -/
theorem tip_enaka (a A B : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) (hB : 0 < B) : logb a A = logb a B ↔ A = B := by
  rw [v_potenco a A _ ha ha1 hA, Real.rpow_logb ha ha1 hB]
example := tip_enaka 2 8 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 7 in obrazec pri Primeru 2: vsota logaritmov pozitivnih števil z isto osnovo je logaritem produkta.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#tip-vsota
besedilo: »$\log_a A + \log_a B = \log_a (A \cdot B)$« -/
theorem tip_vsota (a A B : ℝ) (hA : 0 < A) (hB : 0 < B) : logb a A + logb a B = logb a (A * B) :=
  (Real.logb_mul hA.ne' hB.ne').symm
example := tip_vsota 2 4 8 (by norm_num) (by norm_num)
/-- Razlaga 7, nova neznanka: (logₐ x)² + b·logₐ x + d = 0 (x > 0) velja natanko tedaj, ko je x = aᵗ za ničlo t kvadratne enačbe t² + bt + d = 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#tip-substitucija
besedilo: »V enačbi nastopata $\log_a x$ in $(\log_a x)^2$: uvedemo **novo neznanko** $t = \log_a x$ in rešimo kvadratno enačbo.« -/
theorem tip_substitucija (a b d x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) : logb a x ^ 2 + b * logb a x + d = 0 ↔ ∃ t,
    x = a ^ t ∧ t ^ 2 + b * t + d = 0 :=
  ⟨fun h => ⟨_, (Real.rpow_logb ha ha1 hx).symm, h⟩, fun ⟨t, h1, h3⟩ => by rw [h1, log_pot a t ha ha1]; exact h3⟩
example := tip_substitucija 10 (-3) 2 100 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 7 (Povzetek, Ponovitev): za a > 0, a ≠ 1 in A, B > 0: logₐ A = c ⟺ A = a^c, logₐ A = logₐ B ⟺ A = B, logₐ A + logₐ B = logₐ(A·B).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#tipi
besedilo: »$\log_a A = c$: po definiciji zapišemo $A = a^c$. - $\log_a A = \log_a B$: sklepamo $A = B$. - Več logaritmov z isto osnovo: s pravili jih **združimo** v en logaritem, na primer $\log_a A + \log_a B = \log_a (A \cdot B)$« -/
theorem tipi (a A B c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) (hB : 0 < B) : (Real.logb a A = c ↔ A = a ^ c) ∧
    (Real.logb a A = Real.logb a B ↔ A = B) ∧ Real.logb a A + Real.logb a B = Real.logb a (A * B) := by
  refine ⟨v_potenco a A c ha ha1 hA, ⟨fun h => ?_, fun h => by rw [h]⟩, (Real.logb_mul hA.ne' hB.ne').symm⟩
  rw [← Real.rpow_logb ha ha1 hA, h, Real.rpow_logb ha ha1 hB]
example := tipi (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hA := (by norm_num : (0 : ℝ) < 4)) (hB := (by norm_num : (0 : ℝ) < 8))
/-- Razlaga 8: pri x = −7 sta x + 3 = −4 in x − 1 = −8 negativna, produkt (−4)(−8) = 32 pa pozitiven.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#razsiritev
besedilo: »v Primeru 2 je produkt $(x + 3)(x - 1)$ pri $x = -7$ pozitiven, čeprav sta oba faktorja negativna« -/
theorem razsiritev : (-7 : ℝ) + 3 < 0 ∧ (-7 : ℝ) - 1 < 0 ∧ ((-7 : ℝ) + 3) * ((-7 : ℝ) - 1) = 32 := by
  norm_num

/-! ## Razlaga 9: rast -/
/-- Pomožno: za naravna n je n + 1 ≤ 2ⁿ.
pomozno -/
theorem nat_dve (n : ℕ) : (n : ℝ) + 1 ≤ 2 ^ n := by
  induction n with
  | zero => norm_num
  | succ k ih => push_cast; rw [pow_succ]; linarith [one_le_pow₀ (show (1 : ℝ) ≤ 2 by norm_num) (n := k)]
/-- Razlaga 9: 2ˣ strogo narašča na ℝ, log₂ x pa na (0, ∞).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#obe-narascata
besedilo: »**9. Eksponentna in logaritemska rast.** Obe funkciji $y = 2^x$ in $y = \log_2 x$ naraščata« -/
theorem obe_narascata : StrictMono (fun x : ℝ => (2 : ℝ) ^ x) ∧ StrictMonoOn (logb 2) (Set.Ioi 0) :=
  ⟨Real.strictMono_rpow_of_base_gt_one (by norm_num), (lastnosti_vecja 2 (by norm_num)).1⟩
/-- Razlaga 9 (in Povzetek): za vsak x > 0 je log₂ x < x < 2ˣ.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#log-x-pot
besedilo: »Zato za vsak $x > 0$ velja $\log_2 x < x < 2^x$.« -/
theorem log_x_pot (x : ℝ) (hx : 0 < x) : Real.logb 2 x < x ∧ x < (2 : ℝ) ^ x := by
  have h2 : x < (2 : ℝ) ^ x := by
    set n := ⌊x⌋₊ with hn
    have h1 : x < n + 1 := Nat.lt_floor_add_one x
    have h2 : (n : ℝ) ≤ x := Nat.floor_le hx.le
    have h3 : (2 : ℝ) ^ (n : ℝ) ≤ (2 : ℝ) ^ x :=
      Real.rpow_le_rpow_of_exponent_le (by norm_num) h2
    rw [Real.rpow_natCast] at h3; linarith [nat_dve n]
  refine ⟨?_, h2⟩
  have := (Real.logb_lt_logb_iff (show (1 : ℝ) < 2 by norm_num) hx (Real.rpow_pos_of_pos (by norm_num) x)).mpr h2
  rwa [log_pot 2 x (by norm_num) (by norm_num)] at this
example := log_x_pot (hx := (by norm_num : (0 : ℝ) < 1))
/-- Razlaga 9: graf log₂ je zrcalna slika grafa 2ˣ čez y = x; za vsak realen x je 2ˣ > x (graf nad premico y = x), za vsak x > 0 pa log₂ x < x (graf pod njo).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#nad-premico
besedilo: »Grafa sta zrcalna čez premico $y = x$, graf $y = 2^x$ leži ves nad njo, graf $y = \log_2 x$ pa ves pod njo.« -/
theorem nad_premico : Graf (logb 2) (Set.Ioi 0) = Prod.swap '' Graf (fun x => (2 : ℝ) ^ x) Set.univ ∧
    (∀ T ∈ Graf (fun x => (2 : ℝ) ^ x) Set.univ, T.1 < T.2) ∧ ∀ T ∈ Graf (logb 2) (Set.Ioi 0), T.2 < T.1 := by
  refine ⟨graf_zrcalo 2 (by norm_num) (by norm_num), fun ⟨x, y⟩ ⟨_, h⟩ => ?_, fun ⟨x, y⟩ ⟨h0, h⟩ => ?_⟩
  · change y = (2 : ℝ) ^ x at h; change x < y; rw [h]
    rcases lt_or_ge 0 x with hx | hx
    · exact (log_x_pot x hx).2
    · exact hx.trans_lt (Real.rpow_pos_of_pos (by norm_num) x)
  · change y = logb 2 x at h; change y < x; rw [h]; exact (log_x_pot x h0).1
example := nad_premico.2.1 (-3, 2 ^ (-3 : ℝ)) ⟨Set.mem_univ _, rfl⟩
example := nad_premico.2.2 (8, logb 2 8) ⟨show (0 : ℝ) < 8 by norm_num, rfl⟩
/-- Razlaga 9, tabela: log₂ 1, 2, 4, 8, 16 = 0, 1, 2, 3, 4 in 2¹, 2², 2⁴, 2⁸, 2¹⁶ = 2, 4, 16, 256, 65536; 2^(x+1) = 2·2ˣ, log₂(2x) = 1 + log₂ x (x > 0).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#rast-tabela
besedilo: »| $1$ | $0$ | $2$ | | $2$ | $1$ | $4$ | | $4$ | $2$ | $16$ | | $8$ | $3$ | $256$ | | $16$ | $4$ | $65\,536$ | Ko se $x$ poveča za $1$, se $2^x$ **podvoji**. Da se $\log_2 x$ poveča za $1$, pa se mora $x$ **podvojiti**.« -/
theorem rast_tabela (x : ℝ) (hx : 0 < x) : (2 : ℝ) ^ (1 : ℝ) = 2 ∧ (2 : ℝ) ^ (2 : ℝ) = 4 ∧ (2 : ℝ) ^ (4 : ℝ) = 16 ∧ (2 : ℝ) ^ (8 : ℝ)
    = 256 ∧ (2 : ℝ) ^ (16 : ℝ) = 65536 ∧ Real.logb 2 16 = 4 ∧ (2 : ℝ) ^ (x + 1) = 2 * (2 : ℝ) ^ x ∧ Real.logb 2 (2 * x)
    = 1 + Real.logb 2 x := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, (vrednosti).2.2.2.2.2.2.1,
    by rw [Real.rpow_add (by norm_num), Real.rpow_one]; ring, ?_⟩
  rw [Real.logb_mul (by norm_num) hx.ne', Real.logb_self_eq_one (by norm_num)]
example := rast_tabela (hx := (by norm_num : (0 : ℝ) < 1))
set_option exponentiation.threshold 1100 in
/-- Razlaga 9 in RAČUN: 2ˣ = 1000 ⟺ x = log₂ 1000 ≈ 9,97; log₂ x = 1000 ⟺ x = 2¹⁰⁰⁰ (x > 0), ki ima 302 števki (10³⁰¹ ≤ 2¹⁰⁰⁰ < 10³⁰²); 1000·log 2 ≈
301,03; pri x = 2²⁰ je log₂ x = 20, √x = 1024.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#rast-stevila
besedilo: »Vrednost $1000$ doseže $2^x$ že pri $x \approx 9{,}97$, $\log_2 x$ pa šele pri $x = 2^{1000}$, številu s $302$ števkami.« -/
theorem rast_stevila : (∀ x : ℝ, (2 : ℝ) ^ x = 1000 ↔ x = Real.logb 2 1000) ∧ (9.965 < Real.logb 2 1000 ∧ Real.logb 2 1000 < 9.975) ∧
    (9.9655 < Real.logb 2 1000 ∧ Real.logb 2 1000 < 9.966) ∧ (∀ x : ℝ, 0 < x → (Real.logb 2 x = 1000 ↔ x = (2 : ℝ) ^ (1000 : ℝ))) ∧
    ((10 : ℕ) ^ 301 ≤ 2 ^ 1000 ∧ (2 : ℕ) ^ 1000 < 10 ^ 302) ∧ (301.025 < 1000 * Real.logb 10 2 ∧ 1000 * Real.logb 10 2 < 301.035) ∧
    Real.logb 2 ((2 : ℝ) ^ (20 : ℝ)) = 20 ∧ Real.sqrt ((2 : ℝ) ^ (20 : ℝ)) = 1024 := by
  have l1 := Real.log_two_gt_d9
  have l2 := Real.log_two_lt_d9
  obtain ⟨c1, c2⟩ := ln5
  have e10 : Real.log 10 = Real.log 2 + Real.log 5 := by
    rw [← Real.log_mul (by norm_num) (by norm_num)]; norm_num
  have e1000 : Real.log 1000 = 3 * Real.log 10 := by
    rw [show (1000 : ℝ) = 10 ^ 3 by norm_num, Real.log_pow]; push_cast; ring
  have q := kvocient (a := Real.log 1000) (b := Real.log 2) (by norm_num) (by norm_num)
    (show 6.9077523 < Real.log 1000 by rw [e1000, e10]; linarith)
    (show Real.log 1000 < 6.9077556 by rw [e1000, e10]; linarith) l1 l2
  have q2 := kvocient (a := Real.log 2) (b := Real.log 10) (by norm_num) (by norm_num) l1 l2
    (show 2.3025841 < Real.log 10 by rw [e10]; linarith) (show Real.log 10 < 2.3025852 by rw [e10]; linarith)
  refine ⟨fun x => ?_, ?_, ?_, fun x hx => v_potenco 2 x 1000 (by norm_num) (by norm_num) hx,
    by norm_num, ?_, log_pot 2 _ (by norm_num) (by norm_num), ?_⟩
  · rw [eq_comm (a := x), Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by norm_num)]
  · rw [Real.logb]; constructor <;> linarith [q.1, q.2]
  · rw [Real.logb]; constructor <;> linarith [q.1, q.2]
  · rw [Real.logb]; constructor <;> nlinarith [q2.1, q2.2]
  · rw [show (2 : ℝ) ^ (20 : ℝ) = 1024 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- Razlaga 9 (zahtevnejši trditvi): logₐ x (a > 1) in ln x sčasoma zaostaneta za √x (logₐ x = o(x^(1/2)), ln x = o(x^(1/2))), aˣ (a > 1) pa sčasoma
prehiti vsako potenco xⁿ (xⁿ = o(aˣ)).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#asimptotika
besedilo: »Za vsako osnovo $a > 1$ velja še več: $a^x$ sčasoma prehiti vsako potenco $x^n$, $\log_a x$ pa sčasoma zaostane celo za $\sqrt{x}$ (pri $x = 2^{20}$ je $\log_2 x = 20$, $\sqrt{x} = 1024$).« -/
theorem asimptotika (a : ℝ) (ha : 1 < a) (n : ℕ) : (fun x : ℝ => Real.logb a x) =o[atTop] (fun x : ℝ => x ^ (1 / 2 : ℝ)) ∧
    (fun x : ℝ => Real.log x) =o[atTop] (fun x : ℝ => x ^ (1 / 2 : ℝ)) ∧ (fun x : ℝ => x ^ n) =o[atTop] (fun x : ℝ => a ^ x) := by
  have hl := isLittleO_log_rpow_atTop (show (0 : ℝ) < 1 / 2 by norm_num)
  refine ⟨?_, hl, ?_⟩
  · refine (hl.const_mul_left (1 / Real.log a)).congr_left fun x => ?_
    rw [Real.logb]; ring
  have h := isLittleO_pow_exp_pos_mul_atTop n (Real.log_pos ha)
  refine h.congr_right fun x => ?_
  rw [Real.rpow_def_of_pos (by linarith)]
example := asimptotika (ha := (by norm_num : (1 : ℝ) < 2))

/-! ## Primer 1 -/
/-- Primer 1: f(x) = log₃(x − 2) + 1: pogoj x − 2 > 0 ⟺ x > 2; za x > 2 je f(x) = 0 ⟺ log₃(x − 2) = −1 ⟺ x − 2 = 3⁻¹ = 1/3 ⟺ x = 7/3; x = 0 ni v D (0 − 2 <
0); f(3) = log₃ 1 + 1 = 1, f(5) = log₃ 3 + 1 = 2, f(11) = log₃ 9 + 1 = 3; f na (2, ∞) strogo narašča.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#primer1
besedilo: »Logaritmand mora biti pozitiven: $x - 2 > 0$, torej $x > 2$« -/
theorem primer1 : (∀ x : ℝ, 0 < x - 2 ↔ 2 < x) ∧ (∀ x : ℝ, 2 < x → (Real.logb 3 (x - 2) + 1 = 0 ↔ x = 7 / 3)) ∧ (0 : ℝ) - 2 < 0 ∧
    Real.logb 3 ((3 : ℝ) - 2) + 1 = 1 ∧ Real.logb 3 ((5 : ℝ) - 2) + 1 = 2 ∧ Real.logb 3 ((11 : ℝ) - 2) + 1 = 3 ∧
    StrictMonoOn (fun x => Real.logb 3 (x - 2) + 1) (Set.Ioi 2) := by
  obtain ⟨-, -, -, -, -, -, -, -, w1, w3, w9⟩ := vrednosti
  refine ⟨fun x => sub_pos, fun x hx => ?_, by norm_num, by norm_num, by rw [show (5 : ℝ) - 2 = 3 by norm_num, w3]; norm_num,
    by rw [show (11 : ℝ) - 2 = 9 by norm_num, w9]; norm_num, fun x hx y hy h => ?_⟩
  · rw [← eq_neg_iff_add_eq_zero, v_potenco 3 _ _ (by norm_num) (by norm_num) (sub_pos.2 hx)]; norm_num
    constructor <;> intro h <;> linarith
  · have hx' : (0 : ℝ) < x - 2 := sub_pos.mpr hx
    have hy' : (0 : ℝ) < y - 2 := sub_pos.mpr hy
    have := (Real.logb_lt_logb_iff (show (1 : ℝ) < 3 by norm_num) hx' hy').mpr (by linarith)
    show Real.logb 3 (x - 2) + 1 < Real.logb 3 (y - 2) + 1; linarith
/-- Funkcija iz Primera 1. -/
noncomputable def f₁ (x : ℝ) : ℝ := logb 3 (x - 2) + 1
/-- Obrazec pri Primeru 1: D = (p, ∞), edina navpična asimptota x = p; logₐ A = c ⟺ A = aᶜ (A > 0).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#obrazec1
besedilo: »$g(x) = \log_a (x - p) + q$: $\;D_g = (p, \infty)$, asimptota $x = p$; $\;\log_a A = c \iff A = a^c$« -/
theorem obrazec1 (a p q r A c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) : Dlog a (fun x => x - p) = Set.Ioi p ∧
    (NavAs (fun x => logb a (x - p) + q) r ↔ r = p) ∧ (logb a A = c ↔ A = a ^ c) :=
  ⟨(dlog a _ ha ha1).trans (Set.ext fun _ => sub_pos), premik_asimptota a p q r ha ha1, v_potenco a A c ha ha1 hA⟩
example := obrazec1 3 2 1 2 9 2 (by norm_num) (by norm_num) (by norm_num)
/-- Primer 1, korak 1: logaritem log₃(x − 2) obstaja natanko za x − 2 > 0, torej za x > 2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p1-obmocje
besedilo: »Logaritmand mora biti pozitiven: $x - 2 > 0$, torej $x > 2$ in $D_f = (2, \infty)$.« -/
theorem p1_obmocje : Dlog 3 (fun x => x - 2) = {x | 0 < x - 2} ∧ {x : ℝ | 0 < x - 2} = Set.Ioi 2 :=
  premik_obmocje 3 2 (by norm_num) (by norm_num)
/-- Primer 1, korak 2: edina navpična asimptota grafa f je x = 2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p1-asimptota
besedilo: »Asimptota je navpična premica $x = 2$.« -/
theorem p1_asimptota (r : ℝ) : NavAs f₁ r ↔ r = 2 := premik_asimptota 3 2 1 r (by norm_num) (by norm_num)
/-- Primer 1, korak 3: za x > 2 je f(x) = 0 ⟺ log₃(x − 2) = −1 ⟺ x − 2 = 3⁻¹ ⟺ x = 7/3.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p1-nicla
besedilo: »Ničla: $\log_3 (x - 2) + 1 = 0$, torej $\log_3 (x - 2) = -1$. Po definiciji je $x - 2 = 3^{-1} = \dfrac{1}{3}$ in $x = \dfrac{7}{3}$.« -/
theorem p1_nicla (x : ℝ) (hx : 2 < x) : (f₁ x = 0 ↔ logb 3 (x - 2) = -1) ∧ (logb 3 (x - 2) = -1 ↔ x - 2 = 3 ^ (-1 : ℝ)) ∧ (3 : ℝ)
    ^ (-1 : ℝ) = 1 / 3 ∧ (x - 2 = 3 ^ (-1 : ℝ) ↔ x = 7 / 3) := by
  have e : (3 : ℝ) ^ (-1 : ℝ) = 1 / 3 := by norm_num
  refine ⟨by unfold f₁; constructor <;> intro h <;> linarith, v_potenco 3 _ _ (by norm_num) (by norm_num) (sub_pos.2 hx), e, ?_⟩
  rw [e]; constructor <;> intro h <;> linarith
example := p1_nicla (7 / 3) (by norm_num)
/-- Primer 1, korak 4: 0 ni v definicijskem območju, zato na grafu f ni točke z absciso 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p1-os-y
besedilo: »Presečišča z osjo $y$ ni, ker $x = 0$ ni v definicijskem območju.« -/
theorem p1_os_y : (0 : ℝ) ∉ Dlog 3 (fun x => x - 2) ∧ ¬ ∃ y, ((0, y) : ℝ × ℝ) ∈ Graf f₁ (Dlog 3 fun x => x - 2) := by
  have h : (0 : ℝ) ∉ Dlog 3 (fun x => x - 2) := nedef 3 (0 - 2) (by norm_num) (by norm_num)
  exact ⟨h, fun ⟨_, hy⟩ => h hy.1⟩
/-- Primer 1, korak 5: f(3) = log₃ 1 + 1 = 1, f(5) = log₃ 3 + 1 = 2, f(11) = log₃ 9 + 1 = 3.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p1-vrednosti
besedilo: »Vrednosti: $f(3) = \log_3 1 + 1 = 1$, $f(5) = \log_3 3 + 1 = 2$, $f(11) = \log_3 9 + 1 = 3$.« -/
theorem p1_vrednosti : (f₁ 3 = logb 3 1 + 1 ∧ f₁ 3 = 1) ∧ (f₁ 5 = logb 3 3 + 1 ∧ f₁ 5 = 2) ∧ (f₁ 11 = logb 3 9 + 1 ∧ f₁ 11 = 3) :=
  ⟨⟨by unfold f₁; norm_num, primer1.2.2.2.1⟩, ⟨by unfold f₁; norm_num, primer1.2.2.2.2.1⟩, by unfold f₁; norm_num, primer1.2.2.2.2.2.1⟩
/-- Primer 1, korak 6: osnova je 3 > 1 in f na (2, ∞) strogo narašča.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p1-narasca
besedilo: »Ker je $a = 3 > 1$, funkcija strogo narašča.« -/
theorem p1_narasca : (1 : ℝ) < 3 ∧ StrictMonoOn f₁ (Set.Ioi 2) := ⟨by norm_num, primer1.2.2.2.2.2.2⟩
/-- Primer 1, odgovor: območje, asimptota, edina ničla, brez presečišča z osjo y in tri vrednosti.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p1-odgovor
besedilo: »Odgovor: $D_f = (2, \infty)$, asimptota je $x = 2$, ničla je $x = \dfrac{7}{3}$, presečišča z osjo $y$ ni; $f(3) = 1$, $f(5) = 2$ in $f(11) = 3$.« -/
theorem p1_odgovor : Dlog 3 (fun x => x - 2) = Set.Ioi 2 ∧ (∀ r, NavAs f₁ r ↔ r = 2) ∧ {x | x ∈ Set.Ioi 2 ∧ f₁ x = 0} = {7 / 3} ∧ (0 : ℝ)
    ∉ Dlog 3 (fun x => x - 2) ∧ f₁ 3 = 1 ∧ f₁ 5 = 2 ∧ f₁ 11 = 3 := by
  refine ⟨p1_obmocje.1.trans p1_obmocje.2, p1_asimptota, Set.ext fun x => ⟨fun ⟨h, e⟩ => (primer1.2.1 x h).1 e, ?_⟩,
    p1_os_y.1, p1_vrednosti.1.2, p1_vrednosti.2.1.2, p1_vrednosti.2.2.2⟩
  rintro rfl; exact ⟨show (2 : ℝ) < 7 / 3 by norm_num, (primer1.2.1 _ (by norm_num)).2 rfl⟩
example := primer1.2.1 (7 / 3) (by norm_num)

/-! ## Primer 2 -/
/-- Primer 2: log₂(x + 3) + log₂(x − 1) = 5 s pogojema x + 3 > 0, x − 1 > 0 (torej x > 1) ⟺ log₂((x + 3)(x − 1)) = 5 ⟺ (x + 3)(x − 1) = 2⁵ = 32 ⟺ x² + 2x −
35 = 0 ⟺ (x + 7)(x − 5) = 0 ⟺ x = 5 (x = −7 ne ustreza pogoju).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#primer2
besedilo: »Odgovor: enačba ima eno rešitev, $x = 5$.« -/
theorem primer2 (x : ℝ) : (0 < x + 3 ∧ 0 < x - 1 ∧ Real.logb 2 (x + 3) + Real.logb 2 (x - 1) = 5) ↔ x = 5 := by
  constructor
  · rintro ⟨h1, h2, h⟩
    have e := (pot2 _ 5 (mul_pos h1 h2)).1 ((tip_vsota 2 _ _ h1 h2).symm.trans h)
    rw [show (2 : ℝ) ^ (5 : ℝ) = 32 by norm_num] at e; nlinarith
  · rintro rfl
    refine ⟨by norm_num, by norm_num, ?_⟩
    rw [tip_vsota 2 _ _ (by norm_num) (by norm_num), pot2 _ _ (by norm_num)]; norm_num
/-- Primer 2, račun: (x + 3)(x − 1) = x² + 2x − 3; x² + 2x − 35 = (x + 7)(x − 5); preizkus log₂ 8 + log₂ 4 = 3 + 2 = 5.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#primer2-racun
besedilo: »Odpravimo oklepaje: $x^2 + 2x - 3 = 32$, torej $x^2 + 2x - 35 = 0$. 5. Razcepimo: $(x + 7)(x - 5) = 0$, zato je $x_1 = 5$ in $x_2 = -7$.« -/
theorem primer2_racun (x : ℝ) : (x + 3) * (x - 1) = x ^ 2 + 2 * x - 3 ∧ x ^ 2 + 2 * x - 35 = (x + 7) * (x - 5) ∧
    Real.logb 2 8 + Real.logb 2 4 = 3 + 2 := by
  refine ⟨by ring, by ring, by rw [(vrednosti).2.2.2.2.2.1, (vrednosti).2.2.2.2.1]⟩
/-- Primer 2, korak 1: oba pogoja hkrati veljata natanko za x > 1.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p2-pogoja
besedilo: »Pogoja: $x + 3 > 0$ in $x - 1 > 0$. Oba hkrati veljata za $x > 1$.« -/
theorem p2_pogoja (x : ℝ) : 0 < x + 3 ∧ 0 < x - 1 ↔ 1 < x :=
  ⟨fun h => by linarith [h.2], fun h => ⟨by linarith, by linarith⟩⟩
/-- Primer 2, korak 2: pri x > 1 je enačba enakovredna log₂((x + 3)(x − 1)) = 5.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p2-zdruzimo
besedilo: »Logaritma združimo: $\log_2 \big((x + 3)(x - 1)\big) = 5$.« -/
theorem p2_zdruzimo (x : ℝ) (hx : 1 < x) : logb 2 (x + 3) + logb 2 (x - 1) = 5 ↔ logb 2 ((x + 3) * (x - 1)) = 5 := by
  rw [tip_vsota 2 _ _ (by linarith) (by linarith)]
example := p2_zdruzimo 5 (by norm_num)
/-- Primer 2, korak 3: log₂((x + 3)(x − 1)) = 5 ⟺ (x + 3)(x − 1) = 2⁵ = 32 (pri x > 1).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p2-potenca
besedilo: »Po definiciji: $(x + 3)(x - 1) = 2^5 = 32$.« -/
theorem p2_potenca (x : ℝ) (hx : 1 < x) : (logb 2 ((x + 3) * (x - 1)) = 5 ↔ (x + 3) * (x - 1) = 2 ^ (5 : ℝ)) ∧
    (2 : ℝ) ^ (5 : ℝ) = 32 := ⟨pot2 _ _ (mul_pos (by linarith) (by linarith)), by norm_num⟩
example := p2_potenca 5 (by norm_num)
/-- Primer 2, korak 4: (x + 3)(x − 1) = 32 ⟺ x² + 2x − 3 = 32 ⟺ x² + 2x − 35 = 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p2-oklepaji
besedilo: »Odpravimo oklepaje: $x^2 + 2x - 3 = 32$, torej $x^2 + 2x - 35 = 0$.« -/
theorem p2_oklepaji (x : ℝ) : ((x + 3) * (x - 1) = 32 ↔ x ^ 2 + 2 * x - 3 = 32) ∧ (x ^ 2 + 2 * x - 3 = 32 ↔ x ^ 2 + 2 * x - 35 = 0) :=
  ⟨by rw [show (x + 3) * (x - 1) = x ^ 2 + 2 * x - 3 by ring], by constructor <;> intro h <;> linarith⟩
/-- Primer 2, korak 5: x² + 2x − 35 = (x + 7)(x − 5), zato je ničelni natanko pri x = 5 in x = −7.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p2-razcep
besedilo: »Razcepimo: $(x + 7)(x - 5) = 0$, zato je $x_1 = 5$ in $x_2 = -7$.« -/
theorem p2_razcep (x : ℝ) : x ^ 2 + 2 * x - 35 = (x + 7) * (x - 5) ∧ ((x + 7) * (x - 5) = 0 ↔ x = 5 ∨ x = -7) :=
  ⟨by ring, by rw [mul_eq_zero, or_comm, sub_eq_zero, add_eq_zero_iff_eq_neg]⟩
/-- Primer 2, korak 6: med 5 in −7 pogoj x > 1 izpolni le 5; pri −7 je x + 3 = −4, log₂(−4) pa ne obstaja.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p2-izbira
besedilo: »Pogoj $x > 1$ izpolnjuje le $x = 5$. Pri $x = -7$ bi bil $\log_2 (-4)$, ki ni definiran.« -/
theorem p2_izbira : {x : ℝ | (x = 5 ∨ x = -7) ∧ 1 < x} = {5} ∧ (-7 : ℝ) + 3 = -4 ∧ ¬ ∃ c : ℝ, (2 : ℝ) ^ c = -4 := by
  refine ⟨Set.ext fun x => ⟨?_, ?_⟩, by norm_num, nedef 2 (-4) (by norm_num) (by norm_num)⟩
  · rintro ⟨rfl | rfl, h⟩
    · rfl
    · norm_num at h
  · rintro rfl; exact ⟨Or.inl rfl, by norm_num⟩
/-- Primer 2, preizkus: pri x = 5 je log₂(x + 3) + log₂(x − 1) = log₂ 8 + log₂ 4 = 3 + 2 = 5.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p2-preizkus
besedilo: »Preizkus: $\log_2 8 + \log_2 4 = 3 + 2 = 5$. ✓« -/
theorem p2_preizkus : logb 2 (5 + 3) + logb 2 (5 - 1) = logb 2 8 + logb 2 4 ∧ logb 2 8 + logb 2 4 = 3 + 2 ∧ (3 : ℝ) + 2 = 5 :=
  ⟨by norm_num, (primer2_racun 5).2.2, by norm_num⟩

/-! ## Primer 3: uglaševalnik -/
/-- Primer 3 a): 110/440 = 1/4 = 2⁻², log₂(1/4) = −2, k = 12·(−2) = −24.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#primer3a
besedilo: »Razmerje je $\dfrac{110}{440} = \dfrac{1}{4} = 2^{-2}$, zato je $\log_2 \dfrac{1}{4} = -2$. 3. a) Pomnožimo z $12$: $12 \cdot (-2) = -24$.« -/
theorem primer3a : (110 : ℝ) / 440 = 1 / 4 ∧ (1 / 4 : ℝ) = 2 ^ (-2 : ℝ) ∧ Real.logb 2 (110 / 440) = -2 ∧ 12 * Real.logb 2 (110 / 440)
    = -24 := by
  have h := (vrednosti).1
  refine ⟨by norm_num, by norm_num [Real.rpow_neg], by norm_num; exact h, ?_⟩
  rw [show (110 / 440 : ℝ) = 1 / 4 by norm_num, h]; norm_num
/-- Primer 3 b): za ν > 0 je 12 log₂(ν/440) = 7 ⟺ log₂(ν/440) = 7/12 ⟺ ν/440 = 2^(7/12) ⟺ ν = 440·2^(7/12); 2^(7/12) ≈ 1,4983, ν ≈ 659,3 Hz (tudi
440·1,4983 ≈ 659,3).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#primer3b
besedilo: »Enačbo $12 \log_2 \dfrac{\nu}{440} = 7$ delimo z $12$: $\log_2 \dfrac{\nu}{440} = \dfrac{7}{12}$. 5. b) Po definiciji logaritma je $\dfrac{\nu}{440} = 2^{\frac{7}{12}} \approx 1{,}4983$; osnova $2$ se potencira, desna stran je eksponent. 6. b) Pomnožimo s $440$: $\nu \approx 440 \cdot 1{,}4983 \approx 659{,}3\,\mathrm{Hz}$« -/
theorem primer3b (ν : ℝ) (hν : 0 < ν) : (12 * Real.logb 2 (ν / 440) = 7 ↔ Real.logb 2 (ν / 440) = 7 / 12) ∧
    (Real.logb 2 (ν / 440) = 7 / 12 ↔ ν / 440 = (2 : ℝ) ^ (7 / 12 : ℝ)) ∧
    (ν / 440 = (2 : ℝ) ^ (7 / 12 : ℝ) ↔ ν = 440 * (2 : ℝ) ^ (7 / 12 : ℝ)) ∧
    (1.49825 < (2 : ℝ) ^ (7 / 12 : ℝ) ∧ (2 : ℝ) ^ (7 / 12 : ℝ) < 1.49835) ∧
    (659.25 < 440 * (2 : ℝ) ^ (7 / 12 : ℝ) ∧ 440 * (2 : ℝ) ^ (7 / 12 : ℝ) < 659.35) ∧
    (659.25 < (440 : ℝ) * 1.4983 ∧ (440 : ℝ) * 1.4983 < 659.35) := by
  have hb : 659.25 / 440 < (2 : ℝ) ^ (7 / 12 : ℝ) ∧ (2 : ℝ) ^ (7 / 12 : ℝ) < 659.35 / 440 :=
    koren_med (p := 7) (q := 12) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hc : 1.49825 < (2 : ℝ) ^ (7 / 12 : ℝ) ∧ (2 : ℝ) ^ (7 / 12 : ℝ) < 1.49835 :=
    koren_med (p := 7) (q := 12) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by constructor <;> intro h <;> linarith, v_potenco 2 _ _ (by norm_num) (by norm_num)
    (by positivity), by rw [div_eq_iff (by norm_num)]; constructor <;> intro h <;> linarith, hc,
    ⟨by linarith [hb.1], by linarith [hb.2]⟩, by norm_num⟩
example := primer3b (hν := (by norm_num : (0 : ℝ) < 659.3))
/-- Obrazec pri Primeru 3: ker je k poltonov k/12 oktave, je ν = ν₀·2^(k/12) natanko tedaj, ko je k = 12 log₂(ν/ν₀); logₐ A = c ⟺ A = aᶜ.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#obrazec3
besedilo: »$k = 12 \log_2 \dfrac{\nu}{\nu_0}$; $\;\log_a A = c \iff A = a^c$« -/
theorem obrazec3 (ν ν₀ k a A c : ℝ) (hν : 0 < ν) (h₀ : 0 < ν₀) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) :
    (ν = ν₀ * 2 ^ (k / 12) ↔ k = 12 * logb 2 (ν / ν₀)) ∧ (logb a A = c ↔ A = a ^ c) := by
  refine ⟨?_, v_potenco a A c ha ha1 hA⟩
  rw [mul_comm, ← div_eq_iff h₀.ne', ← pot2 _ _ (div_pos hν h₀)]; constructor <;> intro h <;> linarith
example := obrazec3 880 440 12 2 8 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Primer 3, korak 1: log₂(ν/440) obstaja natanko za ν > 0; za ν ≤ 0 prikaza ni.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p3-pogoj
besedilo: »Pogoj: $\nu > 0$, saj je logaritem definiran le za pozitivne logaritmande. Ničelne ali negativne frekvence aplikacija ne more prikazati.« -/
theorem p3_pogoj : Dlog 2 (fun ν => ν / 440) = Set.Ioi 0 :=
  (dlog 2 _ (by norm_num) (by norm_num)).trans (Set.ext fun _ => div_pos_iff_of_pos_right (show (0 : ℝ) < 440 by norm_num))
/-- Primer 3, korak 2: 110/440 = 1/4 = 2⁻² in log₂(1/4) = −2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p3-razmerje
besedilo: »a) Razmerje je $\dfrac{110}{440} = \dfrac{1}{4} = 2^{-2}$, zato je $\log_2 \dfrac{1}{4} = -2$.« -/
theorem p3_razmerje : (110 : ℝ) / 440 = 1 / 4 ∧ (1 / 4 : ℝ) = 2 ^ (-2 : ℝ) ∧ logb 2 (1 / 4) = -2 :=
  ⟨primer3a.1, primer3a.2.1, vrednosti.1⟩
/-- Primer 3, korak 3: k = 12·(−2) = −24; to sta dve oktavi (−24 : 12 = −2) in 110 = 440 : 2 : 2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p3-poltoni
besedilo: »a) Pomnožimo z $12$: $12 \cdot (-2) = -24$. Ton je $24$ poltonov oziroma dve oktavi pod A.« -/
theorem p3_poltoni : 12 * logb 2 (110 / 440) = 12 * (-2) ∧ (12 : ℝ) * (-2) = -24 ∧ (24 : ℝ) = 2 * 12 ∧ (110 : ℝ) = 440 / 2 / 2 :=
  ⟨by rw [primer3a.2.2.1], by norm_num, by norm_num, by norm_num⟩
/-- Primer 3, korak 4: 12 log₂(ν/440) = 7 ⟺ log₂(ν/440) = 7/12.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p3-delimo
besedilo: »b) Enačbo $12 \log_2 \dfrac{\nu}{440} = 7$ delimo z $12$: $\log_2 \dfrac{\nu}{440} = \dfrac{7}{12}$.« -/
theorem p3_delimo (ν : ℝ) : 12 * logb 2 (ν / 440) = 7 ↔ logb 2 (ν / 440) = 7 / 12 := by
  constructor <;> intro h <;> linarith
/-- Primer 3, korak 5: za ν > 0 je log₂(ν/440) = 7/12 ⟺ ν/440 = 2^(7/12), ta potenca pa je med 1,49825 in 1,49835.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p3-potenca
besedilo: »Po definiciji logaritma je $\dfrac{\nu}{440} = 2^{\frac{7}{12}} \approx 1{,}4983$« -/
theorem p3_potenca (ν : ℝ) (hν : 0 < ν) : (logb 2 (ν / 440) = 7 / 12 ↔ ν / 440 = 2 ^ (7 / 12 : ℝ)) ∧
    1.49825 < (2 : ℝ) ^ (7 / 12 : ℝ) ∧ (2 : ℝ) ^ (7 / 12 : ℝ) < 1.49835 := ⟨(primer3b ν hν).2.1, (primer3b ν hν).2.2.2.1⟩
example := p3_potenca 659.3 (by norm_num)
/-- Primer 3, odgovor: pri 110 Hz je k = −24; za ν > 0 je k = 7 natanko pri ν = 440·2^(7/12), to pa je med 659,25 in 659,35.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p3-odgovor
besedilo: »Odgovor: pri struni A aplikacija pokaže $k = -24$, vrednost $k = 7$ pa pri frekvenci približno $659{,}3\,\mathrm{Hz}$ (ton E).« -/
theorem p3_odgovor (ν : ℝ) (hν : 0 < ν) : 12 * logb 2 (110 / 440) = -24 ∧ (12 * logb 2 (ν / 440) = 7 ↔ ν = 440 * 2 ^ (7 / 12 : ℝ)) ∧
    659.25 < 440 * (2 : ℝ) ^ (7 / 12 : ℝ) ∧ 440 * (2 : ℝ) ^ (7 / 12 : ℝ) < 659.35 :=
  have h := primer3b ν hν
  ⟨primer3a.2.2.2, h.1.trans (h.2.1.trans h.2.2.1), h.2.2.2.2.1⟩
example := p3_odgovor 220 (by norm_num)

/-! ## Primer 4 -/
/-- Primer 4: za x > 0 je log x³ = 3 log x in (log x)² − log x³ + 2 = 0 ⟺ t² − 3t + 2 = 0 (t = log x) ⟺ (t − 1)(t − 2) = 0 ⟺ log x = 1 ali log x = 2 ⟺ x =
10 ali x = 100.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#primer4
besedilo: »Rešitvi enačbe sta $x = 10$ in $x = 100$.« -/
theorem primer4 (x : ℝ) (hx : 0 < x) : Real.logb 10 (x ^ 3) = 3 * Real.logb 10 x ∧
    ((Real.logb 10 x) ^ 2 - Real.logb 10 (x ^ 3) + 2 = 0 ↔ x = 10 ∨ x = 100) := by
  have h3 : Real.logb 10 (x ^ 3) = 3 * Real.logb 10 x := by rw [Real.logb_pow]; push_cast; ring
  refine ⟨h3, ?_⟩
  rw [h3, show Real.logb 10 x ^ 2 - 3 * Real.logb 10 x + 2 = (Real.logb 10 x - 1) * (Real.logb 10 x - 2) by ring,
    mul_eq_zero, sub_eq_zero, sub_eq_zero, v_potenco 10 x 1 (by norm_num) (by norm_num) hx,
    v_potenco 10 x 2 (by norm_num) (by norm_num) hx]
  norm_num
example := primer4 10 (by norm_num)
/-- Primer 4, preizkus: 1² − log 1000 + 2 = 1 − 3 + 2 = 0 in 2² − log 10⁶ + 2 = 4 − 6 + 2 = 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#primer4-preizkus
besedilo: »Preizkus za $x = 10$: $1^2 - \log 1000 + 2 = 1 - 3 + 2 = 0$. Za $x = 100$: $2^2 - \log 10^6 + 2 = 4 - 6 + 2 = 0$.« -/
theorem primer4_preizkus : (1 : ℝ) ^ 2 - Real.logb 10 1000 + 2 = 0 ∧ (2 : ℝ) ^ 2 - Real.logb 10 (10 ^ 6) + 2 = 0 := by
  constructor
  · rw [show (1000 : ℝ) = 10 ^ (3 : ℝ) by norm_num, log_pot 10 3 (by norm_num) (by norm_num)]; norm_num
  · rw [Real.logb_pow, Real.logb_self_eq_one (by norm_num)]; norm_num
/-- Obrazec pri Primeru 4: logₐ xⁿ = n logₐ x in log x = c ⟺ x = 10ᶜ za x > 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#obrazec4
besedilo: »$\log_a x^n = n \log_a x$ (za $x > 0$); nova neznanka $t = \log x$; $\;\log x = c \iff x = 10^c$« -/
theorem obrazec4 (a x c : ℝ) (n : ℕ) (hx : 0 < x) : logb a (x ^ n) = n * logb a x ∧ (logb 10 x = c ↔ x = 10 ^ c) :=
  ⟨Real.logb_pow a x n, v_potenco 10 x c (by norm_num) (by norm_num) hx⟩
example := obrazec4 10 100 2 3 (by norm_num)
/-- Primer 4, korak 1: x in x³ sta oba pozitivna natanko tedaj, ko je x > 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p4-pogoj
besedilo: »Pogoj: $x > 0$ (tedaj je tudi $x^3 > 0$).« -/
theorem p4_pogoj (x : ℝ) : 0 < x ∧ 0 < x ^ 3 ↔ 0 < x := ⟨And.left, fun h => ⟨h, by positivity⟩⟩
/-- Primer 4, korak 2: log x³ = 3 log x (x > 0), zato je enačba enakovredna (log x)² − 3 log x + 2 = 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p4-preoblikuj
besedilo: »Drugi člen preoblikujemo: $\log x^3 = 3 \log x$. Enačba se glasi $(\log x)^2 - 3\log x + 2 = 0$.« -/
theorem p4_preoblikuj (x : ℝ) (hx : 0 < x) : logb 10 (x ^ 3) = 3 * logb 10 x ∧
    (logb 10 x ^ 2 - logb 10 (x ^ 3) + 2 = 0 ↔ logb 10 x ^ 2 - 3 * logb 10 x + 2 = 0) :=
  ⟨(primer4 x hx).1, by rw [(primer4 x hx).1]⟩
example := p4_preoblikuj 10 (by norm_num)
/-- Primer 4, korak 3: s t = log x (x > 0) prvotna enačba postane t² − 3t + 2 = 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p4-neznanka
besedilo: »Uvedemo novo neznanko $t = \log x$: $t^2 - 3t + 2 = 0$.« -/
theorem p4_neznanka (x t : ℝ) (hx : 0 < x) (ht : t = logb 10 x) :
    logb 10 x ^ 2 - logb 10 (x ^ 3) + 2 = 0 ↔ t ^ 2 - 3 * t + 2 = 0 := by rw [ht, (primer4 x hx).1]
example := p4_neznanka 10 (logb 10 10) (by norm_num) rfl
/-- Primer 4, korak 4: t² − 3t + 2 = (t − 1)(t − 2) je 0 natanko za t = 1 ali t = 2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p4-razcep
besedilo: »Razcepimo: $(t - 1)(t - 2) = 0$, zato je $t_1 = 1$ in $t_2 = 2$.« -/
theorem p4_razcep (t : ℝ) : t ^ 2 - 3 * t + 2 = (t - 1) * (t - 2) ∧ ((t - 1) * (t - 2) = 0 ↔ t = 1 ∨ t = 2) :=
  ⟨by ring, by rw [mul_eq_zero, sub_eq_zero, sub_eq_zero]⟩

/-! ## Primer 5 -/
/-- Primer 5: pri p = 1 (asimptota x = 1) je g(5) = c·log₂ 4 = 2c = 6 ⟺ c = 3; za x > 1 je 3 log₂(x − 1) = 0 ⟺ x − 1 = 1 ⟺ x = 2; točka (4, 2) preide v (5,
6), (8, 3) v (9, 9): g(9) = 3 log₂ 8 = 9.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#primer5
besedilo: »Vstavimo točko: $g(5) = c \log_2 4 = 2c = 6$, zato je $c = 3$. 3. Ničla: $3 \log_2 (x - 1) = 0$ velja pri $x - 1 = 1$, torej $x = 2$.« -/
theorem primer5 (c : ℝ) : (c * Real.logb 2 ((5 : ℝ) - 1) = 6 ↔ c = 3) ∧ (∀ x : ℝ, 1 < x → (3 * Real.logb 2 (x - 1) = 0 ↔ x = 2)) ∧
    3 * Real.logb 2 ((5 : ℝ) - 1) = 3 * Real.logb 2 4 ∧ (3 : ℝ) * 2 = 6 ∧ 3 * Real.logb 2 ((9 : ℝ) - 1) = 9 := by
  obtain ⟨-, -, -, -, w4, w8, -⟩ := vrednosti
  refine ⟨?_, fun x hx => ?_, by norm_num, by norm_num, by rw [show (9 : ℝ) - 1 = 8 by norm_num, w8]; norm_num⟩
  · rw [show (5 : ℝ) - 1 = 4 by norm_num, w4]; constructor <;> intro h <;> linarith
  · rw [mul_eq_zero, or_iff_right three_ne_zero, tabela_nicla 2 _ (by norm_num) (by norm_num) (sub_pos.2 hx)]
    constructor <;> intro h <;> linarith
/-- Obrazec pri Primeru 5: edina navpična asimptota grafa c·logₐ(x − p) (c ≠ 0) je x = p; graf je slika grafa logₐ pri preslikavi (x, y) ↦ (x + p, cy).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#obrazec5
besedilo: »$g(x) = c \log_a (x - p)$: asimptota $x = p$; $\;(x, y) \mapsto (x + p,\ cy)$« -/
theorem obrazec5 (a p c r : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hc : c ≠ 0) : (NavAs (fun x => c * logb a (x - p)) r ↔ r = p) ∧
    Graf (fun x => c * logb a (x - p)) (Set.Ioi p) = (fun T : ℝ × ℝ => (T.1 + p, c * T.2)) '' Graf (logb a) (Set.Ioi 0) :=
  ⟨by simpa using asim a p c 0 r ha ha1 hc, by simpa using graf_pre a p c 0⟩
example := obrazec5 2 1 3 1 (by norm_num) (by norm_num) (by norm_num)
/-- Primer 5, korak 1: premica x = 1 je asimptota grafa c·log₂(x − p) (c ≠ 0) natanko za p = 1.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p5-premik
besedilo: »Asimptota premaknjenega grafa je $x = p$, zato je $p = 1$ in $g(x) = c \log_2 (x - 1)$.« -/
theorem p5_premik (p c : ℝ) (hc : c ≠ 0) : NavAs (fun x => c * logb 2 (x - p)) 1 ↔ p = 1 :=
  ((obrazec5 2 p c 1 (by norm_num) (by norm_num) hc).1).trans eq_comm
example := p5_premik 1 3 (by norm_num)
/-- Primer 5, korak 2: za g(x) = c·log₂(x − 1) je g(5) = c·log₂ 4 = 2c, zato je g(5) = 6 natanko za c = 3.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p5-razteg
besedilo: »Vstavimo točko: $g(5) = c \log_2 4 = 2c = 6$, zato je $c = 3$.« -/
theorem p5_razteg (c : ℝ) (g : ℝ → ℝ) (hg : g = fun x => c * logb 2 (x - 1)) : g 5 = c * logb 2 4 ∧ g 5 = 2 * c ∧ (g 5 = 6 ↔ c = 3) := by
  have h : g 5 = c * logb 2 4 := by rw [hg]; norm_num
  refine ⟨h, by rw [h, vrednosti.2.2.2.2.1, mul_comm], by rw [h, vrednosti.2.2.2.2.1]; constructor <;> intro h <;> linarith⟩
example := p5_razteg 3 _ rfl
/-- Primer 5, korak 3: za x > 1 je 3 log₂(x − 1) = 0 ⟺ x − 1 = 1 ⟺ x = 2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p5-nicla
besedilo: »Ničla: $3 \log_2 (x - 1) = 0$ velja pri $x - 1 = 1$, torej $x = 2$.« -/
theorem p5_nicla (x : ℝ) (hx : 1 < x) : (3 * logb 2 (x - 1) = 0 ↔ x - 1 = 1) ∧ (x - 1 = 1 ↔ x = 2) := by
  refine ⟨?_, by constructor <;> intro h <;> linarith⟩
  rw [mul_eq_zero, or_iff_right three_ne_zero, tabela_nicla 2 _ (by norm_num) (by norm_num) (sub_pos.2 hx)]
example := p5_nicla 2 (by norm_num)
/-- Primer 5, korak 4: graf 3 log₂(x − 1) je slika grafa log₂ pri (x, y) ↦ (x + 1, 3y); ta preslikava pošlje točko grafa (4, 2) v (5, 6) in (1, 0) v (2,
0).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p5-preslikava
besedilo: »Graf $y = \log_2 x$ premaknemo za $1$ v desno in ga raztegnemo s faktorjem $3$ v smeri osi $y$. Točka $(4, 2)$ preide v $(5, 6)$, točka $(1, 0)$ v ničlo $(2, 0)$.« -/
theorem p5_preslikava (P : ℝ × ℝ → ℝ × ℝ) (hP : P = fun T => (T.1 + 1, 3 * T.2)) : Graf (fun x => 3 * logb 2 (x - 1)) (Set.Ioi 1)
    = P '' Graf (logb 2) (Set.Ioi 0) ∧ logb 2 4 = 2 ∧ P (4, 2) = (5, 6) ∧ logb 2 1 = 0 ∧ P (1, 0) = (2, 0) := by
  subst hP; exact ⟨by simpa using graf_pre 2 1 3 0, vrednosti.2.2.2.2.1, by norm_num, vrednosti.2.2.1, by norm_num⟩
example := p5_preslikava _ rfl
/-- Primer 5, korak 5: g(9) = 3 log₂ 8 = 9; (8, 3) je na grafu log₂ in preide v (8 + 1, 3·3) = (9, 9).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p5-preizkus
besedilo: »Preizkus še v eni točki: $g(9) = 3 \log_2 8 = 9$, iz točke $(8, 3)$ dobimo $(9, 9)$.« -/
theorem p5_preizkus : 3 * logb 2 (9 - 1) = 3 * logb 2 8 ∧ 3 * logb 2 8 = 9 ∧ logb 2 8 = 3 ∧ ((8 + 1, 3 * 3) : ℝ × ℝ) = (9, 9) := by
  rw [vrednosti.2.2.2.2.2.1]; norm_num [vrednosti.2.2.2.2.2.1]
/-- Primer 5, odgovor: graf c·log₂(x − p) (c ≠ 0) ima asimptoto x = 1 in gre skozi (5, 6) natanko za p = 1 in c = 3; edina ničla na (1, ∞) je tedaj 2, graf
pa je slika grafa log₂ pri (x, y) ↦ (x + 1, 3y).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#p5-odgovor
besedilo: »Odgovor: $p = 1$, $c = 3$, ničla je $x = 2$; graf nastane s premikom za $1$ v desno in raztegom s faktorjem $3$ v smeri osi $y$.« -/
theorem p5_odgovor (p c : ℝ) (hc : c ≠ 0) : (NavAs (fun x => c * logb 2 (x - p)) 1 ∧ c * logb 2 (5 - p) = 6 ↔ p = 1 ∧ c = 3) ∧
    {x : ℝ | 1 < x ∧ 3 * logb 2 (x - 1) = 0} = {2} ∧ Graf (fun x => 3 * logb 2 (x - 1)) (Set.Ioi 1) = (fun T : ℝ × ℝ => (T.1 + 1, 3 * T.2))
    '' Graf (logb 2) (Set.Ioi 0) := by
  refine ⟨?_, Set.ext fun x => ⟨fun ⟨h, e⟩ => (p5_nicla x h).2.1 ((p5_nicla x h).1.1 e), ?_⟩, by simpa using graf_pre 2 1 3 0⟩
  · rw [p5_premik p c hc]; exact and_congr_right fun h => by rw [h]; exact (primer5 c).1
  · rintro rfl; exact ⟨one_lt_two, by norm_num⟩
example := p5_odgovor 1 3 (by norm_num)
example := (primer5 3).2.1 2 (by norm_num)

/-! ## Pogoste napake -/
/-- Pogoste napake: log₂(x + 3) = log₂ x + log₂ 3 ne velja (pri x = 1: log₂ 4 = 2, log₂ 1 + log₂ 3 = log₂ 3 ≠ 2); log₃(2x + 1) = 2 ⟺ 2x + 1 = 3² = 9 ⟺ x =
4 (pri 2x + 1 > 0), ne 2x + 1 = 6 ali 8; (log x)² ≠ log x² (pri x = 1000: 9 ≠ 6). Premik log₂(x + 3) v levo je v `premik_levo`.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#napake
besedilo: »Osnova se potencira, desna stran je eksponent: $2x + 1 = 3^2 = 9$, torej $x = 4$.« -/
theorem napake : Real.logb 2 (1 + 3) ≠ Real.logb 2 1 + Real.logb 2 3 ∧ (∀ x : ℝ, 0 < 2 * x + 1 → (Real.logb 3 (2 * x + 1) = 2 ↔ x = 4)) ∧
    Real.logb 3 (2 * 2.5 + 1) ≠ 2 ∧ Real.logb 3 (2 * 3.5 + 1) ≠ 2 ∧ (Real.logb 10 1000) ^ 2 ≠ Real.logb 10 (1000 ^ 2) := by
  have ne3 : ∀ y : ℝ, 0 < y → y ≠ 9 → Real.logb 3 y ≠ 2 := fun y hy h9 h => by
    rw [v_potenco 3 y 2 (by norm_num) (by norm_num) hy] at h
    exact h9 (by rw [h]; norm_num)
  refine ⟨?_, fun x hx => ?_, ne3 _ (by norm_num) (by norm_num), ne3 _ (by norm_num) (by norm_num), ?_⟩
  · rw [tip_vsota 2 1 3 (by norm_num) (by norm_num)]
    exact fun h => by have := (tip_enaka 2 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 h; norm_num at this
  · rw [v_potenco 3 _ 2 (by norm_num) (by norm_num) hx, show (3 : ℝ) ^ (2 : ℝ) = 9 by norm_num]; constructor <;> intro h <;> linarith
  · rw [Real.logb_pow, show (1000 : ℝ) = 10 ^ (3 : ℝ) by norm_num, log_pot 10 3 (by norm_num) (by norm_num)]; norm_num
/-- Pogoste napake: −7 reši kvadratno enačbo in tudi log₂((x + 3)(x − 1)) = 5, prvotna enačba pa pri −7 ni definirana, ker log₂(−4) in log₂(−8) ne
obstajata.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#napaka-preizkus
besedilo: »**Rešitev brez preizkusa.** V Primeru 2 kvadratna enačba da tudi $x = -7$. Ko logaritme združimo, izraz $\log_2 \big((x + 3)(x - 1)\big)$ obstaja tudi pri $x = -7$, prvotna enačba pa ne.« -/
theorem napaka_preizkus : ((-7 : ℝ) ^ 2 + 2 * (-7) - 35 = 0) ∧ (-7 : ℝ) ∈ Dlog 2 (fun x => (x + 3) * (x - 1)) ∧ (-7 : ℝ)
    ∉ Dlog 2 (fun x => x + 3) ∧ (-7 : ℝ) ∉ Dlog 2 (fun x => x - 1) :=
  ⟨by norm_num, ⟨5, by norm_num⟩, nedef 2 (-7 + 3) (by norm_num) (by norm_num), nedef 2 (-7 - 1) (by norm_num) (by norm_num)⟩
/-- Pogoste napake in Ponovitev: pravilo je logₐ A + logₐ B = logₐ(AB) za A, B > 0; log₂(x + 3) = log₂ x + log₂ 3 (x > 0) pa velja le pri x = 3/2, torej to
ni pravilo.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#napaka-vsota
besedilo: »$\log_a A + \log_a B = \log_a (AB)$« -/
theorem napaka_vsota (a A B x : ℝ) (hA : 0 < A) (hB : 0 < B) (hx : 0 < x) : logb a A + logb a B = logb a (A * B) ∧
    (logb 2 (x + 3) = logb 2 x + logb 2 3 ↔ x = 3 / 2) ∧ logb 2 (1 + 3) ≠ logb 2 1 + logb 2 3 := by
  refine ⟨tip_vsota a A B hA hB, ?_, napake.1⟩
  rw [tip_vsota 2 x 3 hx (by norm_num), tip_enaka 2 _ _ (by norm_num) (by norm_num) (by linarith) (by linarith)]
  constructor <;> intro h <;> linarith
example := napaka_vsota 2 4 8 1 (by norm_num) (by norm_num) one_pos
/-- Pogoste napake: če je log₃(2x + 1) = 2 (2x + 1 > 0), je 2x + 1 = 3² = 9 in x = 4, ne 2x + 1 = 3·2 ali 2x + 1 = 2³.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#napaka-potenca
besedilo: »Iz $\log_3 (2x + 1) = 2$ ne sledi $2x + 1 = 3 \cdot 2$ ali $2x + 1 = 2^3$. Osnova se potencira, desna stran je eksponent: $2x + 1 = 3^2 = 9$, torej $x = 4$« -/
theorem napaka_potenca (x : ℝ) (hx : 0 < 2 * x + 1) (h : logb 3 (2 * x + 1) = 2) : 2 * x + 1 ≠ 3 * 2 ∧ 2 * x + 1 ≠ 2 ^ 3 ∧
    2 * x + 1 = 3 ^ 2 ∧ (3 : ℝ) ^ 2 = 9 ∧ x = 4 := by
  obtain rfl := (napake.2.1 x hx).1 h
  norm_num
example := napaka_potenca 4 (by norm_num) ((napake.2.1 4 (by norm_num)).2 rfl)
/-- Pogoste napake: graf log₂(x + 3) je graf log₂, premaknjen za 3 v levo; x + 3 = 0 ⟺ x = −3 je edina navpična asimptota in log₂(x + 3) obstaja natanko na
(−3, ∞).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#napaka-premik
besedilo: »Graf $y = \log_2 (x + 3)$ ni premaknjen v desno. Asimptoto najdeš tako, da logaritmand izenačiš z nič: $x + 3 = 0$, torej $x = -3$; graf je premaknjen za $3$ v levo in $D = (-3, \infty)$.« -/
theorem napaka_premik (x : ℝ) : (x + 3 = 0 ↔ x = -3) ∧ (NavAs (fun x => logb 2 (x + 3)) x ↔ x = -3) ∧ Graf (fun x => logb 2 (x + 3))
    (Set.Ioi (-3)) = (fun T : ℝ × ℝ => (T.1 - 3, T.2)) '' Graf (logb 2) (Set.Ioi 0) ∧ Dlog 2 (fun x => x + 3) = Set.Ioi (-3) :=
  ⟨add_eq_zero_iff_eq_neg, (premik_levo 0).2.2.2.1 x, (premik_levo 0).2.2.2.2,
    (dlog 2 _ (by norm_num) (by norm_num)).trans (Set.ext fun x => (premik_levo x).2.2.1)⟩
/-- Pogoste napake: za x > 0 in t = log x je log x² = 2t, log x³ = 3t in (log x)² = t²; (log x)² = log x² velja le pri x = 1 ali x = 100, torej izraza
nista enaka (pri x = 10 je 1 ≠ 2).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#napaka-kvadrat
besedilo: »$(\log x)^2$ ni enako $\log x^2 = 2\log x$. Pri substituciji $t = \log x$ je $(\log x)^2 = t^2$, $\log x^3$ pa je $3t$.« -/
theorem napaka_kvadrat (x t : ℝ) (hx : 0 < x) (ht : t = logb 10 x) : logb 10 (x ^ 2) = 2 * logb 10 x ∧ logb 10 x ^ 2 = t ^ 2 ∧
    logb 10 (x ^ 3) = 3 * t ∧ (logb 10 x ^ 2 = logb 10 (x ^ 2) ↔ x = 1 ∨ x = 100) ∧ logb 10 10 ^ 2 ≠ logb 10 (10 ^ 2) := by
  have h2 : logb 10 (x ^ 2) = 2 * logb 10 x := by rw [Real.logb_pow]; norm_num
  refine ⟨h2, by rw [ht], by rw [ht, (primer4 x hx).1], ?_, by rw [Real.logb_pow, Real.logb_self_eq_one (by norm_num)]; norm_num⟩
  rw [h2, show logb 10 x ^ 2 = 2 * logb 10 x ↔ logb 10 x = 0 ∨ logb 10 x = 2 by
    rw [← sub_eq_zero, show logb 10 x ^ 2 - 2 * logb 10 x = logb 10 x * (logb 10 x - 2) by ring, mul_eq_zero, sub_eq_zero],
    v_potenco 10 x 0 (by norm_num) (by norm_num) hx, v_potenco 10 x 2 (by norm_num) (by norm_num) hx]
  norm_num
example := napaka_kvadrat 10 (logb 10 10) (by norm_num) rfl
/-- Povzetek: za a > 0, a ≠ 1 logₐ x obstaja natanko na (0, ∞), vrednosti na (0, ∞) pa so vsa realna števila.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#povzetek-obmocje
besedilo: »$$D_f = (0, \infty), \quad Z_f = \mathbb{R}$$« -/
theorem povzetek_obmocje (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Dlog a (fun x => x) = Set.Ioi 0 ∧ logb a '' Set.Ioi 0 = Set.univ :=
  ⟨dlog a _ ha ha1, Set.eq_univ_of_forall fun y => zaloga a ha ha1 y⟩
example := povzetek_obmocje 2 (by norm_num) (by norm_num)
/-- Povzetek: graf logₐ je slika grafa aˣ pri zamenjavi koordinat, tj. pri zrcaljenju čez y = x.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#povzetek-zrcalo
besedilo: »Graf je zrcalna slika grafa $y = a^x$ čez premico $y = x$.« -/
theorem povzetek_zrcalo (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) :
    Graf (logb a) (Set.Ioi 0) = Prod.swap '' Graf (fun x => a ^ x) Set.univ := graf_zrcalo a ha ha1
example := povzetek_zrcalo 2 (by norm_num) (by norm_num)
/-- Povzetek: na (0, ∞) logₐ strogo narašča pri a > 1 in strogo pada pri 0 < a < 1.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#povzetek-monotonost
besedilo: »Za $a > 1$ funkcija strogo narašča, za $0 < a < 1$ strogo pada.« -/
theorem povzetek_monotonost (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (1 < a ∧ StrictMonoOn (logb a) (Set.Ioi 0)) ∨
    (a < 1 ∧ StrictAntiOn (logb a) (Set.Ioi 0)) :=
  (lt_or_gt_of_ne ha1).symm.imp (fun h => ⟨h, (lastnosti_vecja a h).1⟩) fun h => ⟨h, (lastnosti_manjsa a ha h).1⟩
example := povzetek_monotonost (1 / 2) (by norm_num) (by norm_num)
/-- Povzetek in Ponovitev: pri g(x) = logₐ(x − p) + q je edina navpična asimptota x = p, logaritem pa obstaja na (p, ∞).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#povzetek-premik
besedilo: »$g(x) = \log_a (x - p) + q$: asimptota $x = p$, $D_g = (p, \infty)$« -/
theorem povzetek_premik (a p q r : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (NavAs (fun x => logb a (x - p) + q) r ↔ r = p) ∧
    Dlog a (fun x => x - p) = Set.Ioi p :=
  ⟨premik_asimptota a p q r ha ha1, (premik_obmocje a p ha ha1).1.trans (premik_obmocje a p ha ha1).2⟩
example := povzetek_premik 3 2 1 2 (by norm_num) (by norm_num)
/-- Povzetek: logₐ(kx) = logₐ k + logₐ x za k, x > 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#povzetek-kx
besedilo: »$\log_a (kx) = \log_a k + \log_a x$.« -/
theorem povzetek_kx (a k x : ℝ) (hk : 0 < k) (hx : 0 < x) : logb a (k * x) = logb a k + logb a x :=
  Real.logb_mul hk.ne' hx.ne'
example := povzetek_kx 2 4 8 (by norm_num) (by norm_num)
/-- Povzetek: za x > 0 je log₂ x < x < 2ˣ.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#povzetek-neenakost
besedilo: »$$\log_2 x < x < 2^x$$« -/
theorem povzetek_neenakost (x : ℝ) (hx : 0 < x) : logb 2 x < x ∧ x < 2 ^ x := log_x_pot x hx
example := povzetek_neenakost 1 one_pos
/-- Povzetek in Ponovitev: iz logₐ A = c (a > 0, a ≠ 1, A > 0) sledi A = aᶜ.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#povzetek-potenca
besedilo: »\log_a A = c \Rightarrow A = a^c« -/
theorem povzetek_potenca (a A c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) (h : logb a A = c) : A = a ^ c :=
  (v_potenco a A c ha ha1 hA).1 h
example := povzetek_potenca 2 8 3 (by norm_num) (by norm_num) (by norm_num) vrednosti.2.2.2.2.2.1
/-- Povzetek in Ponovitev: iz logₐ A = logₐ B (A, B > 0) sledi A = B.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#povzetek-enaka
besedilo: »\log_a A = \log_a B \Rightarrow A = B« -/
theorem povzetek_enaka (a A B : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) (hB : 0 < B) (h : logb a A = logb a B) : A = B :=
  (tip_enaka a A B ha ha1 hA hB).1 h
example := povzetek_enaka 2 8 (2 ^ 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Ponovitev: za a > 0, a ≠ 1 je območje logₐ enako (0, ∞), zaloga vrednosti pa ℝ.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#ponovitev-obmocje
besedilo: »$D_f = (0, \infty)$, $Z_f = \mathbb{R}$« -/
theorem ponovitev_obmocje (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Dlog a (fun x => x) = Set.Ioi 0 ∧ logb a '' Dlog a (fun x => x) = Set.univ :=
  ⟨dlog a _ ha ha1, by rw [(povzetek_obmocje a ha ha1).1]; exact (povzetek_obmocje a ha ha1).2⟩
example := ponovitev_obmocje 2 (by norm_num) (by norm_num)
/-- Ponovitev: iz log₃(2x + 1) = 2 (2x + 1 > 0) sledi 2x + 1 = 3².
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#ponovitev-osnova
besedilo: »iz $\log_3 (2x + 1) = 2$ sledi $2x + 1 = 3^2$« -/
theorem ponovitev_osnova (x : ℝ) (hx : 0 < 2 * x + 1) (h : logb 3 (2 * x + 1) = 2) : 2 * x + 1 = 3 ^ 2 :=
  (napaka_potenca x hx h).2.2.1
example := ponovitev_osnova 4 (by norm_num) ((napake.2.1 4 (by norm_num)).2 rfl)
example := napake.2.1 4 (by norm_num)

/-! ## Za maturo -/
/-- Za maturo, naloga 1: log₂(x + 1) − log₂(x − 2) = 2 s pogojema x + 1 > 0, x − 2 > 0 (x > 2) ⟺ log₂((x + 1)/(x − 2)) = 2 ⟺ (x + 1)/(x − 2) = 4 ⟺ x + 1 =
4x − 8 ⟺ 3x = 9 ⟺ x = 3; preizkus log₂ 4 − log₂ 1 = 2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#matura1
besedilo: »Iz $x + 1 = 4x - 8$ sledi $3x = 9$ in $x = 3$, kar ustreza pogoju $x > 2$.« -/
theorem matura1 (x : ℝ) : (0 < x + 1 ∧ 0 < x - 2 ∧ Real.logb 2 (x + 1) - Real.logb 2 (x - 2) = 2) ↔ x = 3 := by
  constructor
  · rintro ⟨h1, h2, h⟩
    have e := (pot2 _ 2 (div_pos h1 h2)).1 ((Real.logb_div h1.ne' h2.ne').trans h)
    rw [show (2 : ℝ) ^ (2 : ℝ) = 4 by norm_num, div_eq_iff h2.ne'] at e; linarith
  · rintro rfl
    refine ⟨by norm_num, by norm_num, ?_⟩
    rw [← Real.logb_div (by norm_num) (by norm_num), pot2 _ _ (by norm_num)]; norm_num
/-- Za maturo, naloga 1: oba pogoja hkrati veljata natanko za x > 2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m1-pogoja
besedilo: »Pogoja: $x + 1 > 0$ in $x - 2 > 0$, oba hkrati veljata za $x > 2$.« -/
theorem m1_pogoja (x : ℝ) : 0 < x + 1 ∧ 0 < x - 2 ↔ 2 < x := ⟨fun h => by linarith [h.2], fun h => ⟨by linarith, by linarith⟩⟩
/-- Za maturo, naloga 1: pri x > 2 je enačba enakovredna log₂((x + 1)/(x − 2)) = 2 in ta (x + 1)/(x − 2) = 2² = 4.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m1-zdruzimo
besedilo: »Logaritma združimo: $\log_2 \dfrac{x + 1}{x - 2} = 2$, zato je po definiciji $\dfrac{x + 1}{x - 2} = 2^2 = 4$.« -/
theorem m1_zdruzimo (x : ℝ) (hx : 2 < x) : (logb 2 (x + 1) - logb 2 (x - 2) = 2 ↔ logb 2 ((x + 1) / (x - 2)) = 2) ∧
    (logb 2 ((x + 1) / (x - 2)) = 2 ↔ (x + 1) / (x - 2) = 2 ^ (2 : ℝ)) ∧ (2 : ℝ) ^ (2 : ℝ) = 4 := by
  have h1 : 0 < x + 1 := by linarith
  have h2 : 0 < x - 2 := by linarith
  exact ⟨by rw [Real.logb_div h1.ne' h2.ne'], pot2 _ _ (div_pos h1 h2), by norm_num⟩
example := m1_zdruzimo 3 (by norm_num)
/-- Za maturo, naloga 1, preizkus x = 3: log₂(3 + 1) − log₂(3 − 2) = log₂ 4 − log₂ 1 = 2 − 0 = 2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m1-preizkus
besedilo: »Preizkus: $\log_2 4 - \log_2 1 = 2 - 0 = 2$.« -/
theorem m1_preizkus : logb 2 (3 + 1) - logb 2 (3 - 2) = logb 2 4 - logb 2 1 ∧ logb 2 4 - logb 2 1 = 2 - 0 ∧ (2 : ℝ) - 0 = 2 :=
  ⟨by norm_num, by rw [vrednosti.2.2.2.2.1, vrednosti.2.2.1], by norm_num⟩
/-- Za maturo, naloga 1: množica rešitev (s pogojema) je {3}.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m1-odgovor
besedilo: »5. Odgovor: $x = 3$.« -/
theorem m1_odgovor : {x : ℝ | 0 < x + 1 ∧ 0 < x - 2 ∧ logb 2 (x + 1) - logb 2 (x - 2) = 2} = {3} := Set.ext matura1
/-- Za maturo, naloga 2 a), b): f(x) = log₂(x + 4) − 1: pogoj x + 4 > 0 ⟺ x > −4; za x > −4 je f(x) = 0 ⟺ log₂(x + 4) = 1 ⟺ x + 4 = 2 ⟺ x = −2; f(0) = log₂
4 − 1 = 1.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#matura2ab
besedilo: »Logaritmand mora biti pozitiven: $x + 4 > 0$, zato je $D_f = (-4, \infty)$.« -/
theorem matura2ab : (∀ x : ℝ, 0 < x + 4 ↔ -4 < x) ∧ (∀ x : ℝ, -4 < x → (Real.logb 2 (x + 4) - 1 = 0 ↔ x = -2)) ∧ Real.logb 2 ((0 : ℝ) + 4)
    - 1 = 1 := by
  refine ⟨fun x => by constructor <;> intro h <;> linarith, fun x hx => ?_, ?_⟩
  · rw [sub_eq_zero, pot2 _ _ (by linarith), Real.rpow_one]; constructor <;> intro h <;> linarith
  · rw [zero_add, (vrednosti).2.2.2.2.1]; norm_num
/-- Za maturo, naloga 2 c), d) in RAČUN: f⁻¹(x) = 2^(x+1) − 4 je obratna funkcija: f(f⁻¹(y)) = y za vsak y in f⁻¹(f(x)) = x za x > −4; zaloga vrednosti f⁻¹
je (−4, ∞) = D_f; točke f: (−3, −1), (−2, 0), (0, 1), (4, 2), točke f⁻¹: (−1, −3), (0, −2), (1, 0), (2, 4).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#matura2cd
besedilo: »Zapišemo $y = \log_2 (x + 4) - 1$ in izrazimo $x$: $y + 1 = \log_2 (x + 4)$, po definiciji $x + 4 = 2^{y+1}$ in $x = 2^{y+1} - 4$. 5. c) Zamenjamo vlogi spremenljivk: $f^{-1}(x) = 2^{x+1} - 4$. Zaloga vrednosti obratne funkcije je definicijsko območje funkcije $f$, torej $Z_{f^{-1}} = (-4, \infty)$; to se ujema z $2^{x+1} > 0$.« -/
theorem matura2cd : (∀ y : ℝ, Real.logb 2 (((2 : ℝ) ^ (y + 1) - 4) + 4) - 1 = y) ∧
    (∀ x : ℝ, -4 < x → (2 : ℝ) ^ ((Real.logb 2 (x + 4) - 1) + 1) - 4 = x) ∧ Set.range (fun x : ℝ => (2 : ℝ) ^ (x + 1) - 4) = Set.Ioi (-4) ∧
    (Real.logb 2 ((-3 : ℝ) + 4) - 1 = -1 ∧ Real.logb 2 ((-2 : ℝ) + 4) - 1 = 0 ∧ Real.logb 2 ((4 : ℝ) + 4) - 1 = 2) ∧
    ((2 : ℝ) ^ ((-1 : ℝ) + 1) - 4 = -3 ∧ (2 : ℝ) ^ ((0 : ℝ) + 1) - 4 = -2 ∧ (2 : ℝ) ^ ((1 : ℝ) + 1) - 4 = 0 ∧ (2 : ℝ) ^ ((2 : ℝ) + 1)
    - 4 = 4) := by
  obtain ⟨-, -, w1, w2, w4, w8, -⟩ := vrednosti
  refine ⟨fun y => ?_, fun x hx => ?_, ?_, ⟨?_, ?_, ?_⟩, by norm_num⟩
  · rw [sub_add_cancel, log_pot 2 _ (by norm_num) (by norm_num)]; ring
  · rw [sub_add_cancel, Real.rpow_logb (by norm_num) (by norm_num) (by linarith)]; ring
  · ext y
    constructor
    · rintro ⟨x, rfl⟩; show -4 < (2 : ℝ) ^ (x + 1) - 4; linarith [Real.rpow_pos_of_pos (show (0 : ℝ) < 2 by norm_num) (x + 1)]
    · intro hy
      have hy' : -4 < y := hy
      refine ⟨Real.logb 2 (y + 4) - 1, ?_⟩
      show (2 : ℝ) ^ ((Real.logb 2 (y + 4) - 1) + 1) - 4 = y
      rw [sub_add_cancel, Real.rpow_logb (by norm_num) (by norm_num) (by linarith)]; ring
  · rw [show (-3 : ℝ) + 4 = 1 by norm_num, w1]; norm_num
  · rw [show (-2 : ℝ) + 4 = 2 by norm_num, w2]; norm_num
  · rw [show (4 : ℝ) + 4 = 8 by norm_num, w8]; norm_num
/-- Funkcija iz 2. naloge za maturo. -/
noncomputable def f₂ (x : ℝ) : ℝ := logb 2 (x + 4) - 1
/-- Obratna funkcija iz 2. naloge za maturo. -/
noncomputable def g₂ (x : ℝ) : ℝ := 2 ^ (x + 1) - 4
/-- Za maturo, naloga 2 a): log₂(x + 4) obstaja natanko na (−4, ∞), edina navpična asimptota grafa f je x = −4.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m2-obmocje
besedilo: »a) Logaritmand mora biti pozitiven: $x + 4 > 0$, zato je $D_f = (-4, \infty)$. Asimptota je navpična premica $x = -4$.« -/
theorem m2_obmocje : Dlog 2 (fun x => x + 4) = {x | 0 < x + 4} ∧ {x : ℝ | 0 < x + 4} = Set.Ioi (-4) ∧ ∀ r, NavAs f₂ r ↔ r = -4 := by
  refine ⟨dlog 2 _ (by norm_num) (by norm_num), Set.ext fun x => ⟨fun h => ?_, fun h => ?_⟩, fun r => ?_⟩
  · have : 0 < x + 4 := h
    show -4 < x; linarith
  · have : -4 < x := h
    show 0 < x + 4; linarith
  · unfold f₂; simpa [sub_eq_add_neg] using asim 2 (-4) 1 (-1) r (by norm_num) (by norm_num) one_ne_zero
/-- Za maturo, naloga 2 b): za x > −4 je f(x) = 0 ⟺ log₂(x + 4) = 1 ⟺ x + 4 = 2 ⟺ x = −2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m2-nicla
besedilo: »b) Iz $\log_2 (x + 4) - 1 = 0$ sledi $\log_2 (x + 4) = 1$, torej $x + 4 = 2$ in $x = -2$.« -/
theorem m2_nicla (x : ℝ) (hx : -4 < x) : (logb 2 (x + 4) - 1 = 0 ↔ logb 2 (x + 4) = 1) ∧ (logb 2 (x + 4) = 1 ↔ x + 4 = 2) ∧
    (x + 4 = 2 ↔ x = -2) := by
  refine ⟨sub_eq_zero, ?_, by constructor <;> intro h <;> linarith⟩
  rw [pot2 _ _ (by linarith), Real.rpow_one]
example := m2_nicla (-2) (by norm_num)
/-- Za maturo, naloga 2 b): f(0) = log₂ 4 − 1 = 2 − 1 = 1, zato je presečišče grafa z osjo y edina točka (0, 1).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m2-os-y
besedilo: »b) $f(0) = \log_2 4 - 1 = 2 - 1 = 1$, presečišče z osjo $y$ je točka $(0, 1)$.« -/
theorem m2_os_y : f₂ 0 = logb 2 4 - 1 ∧ logb 2 4 - 1 = 2 - 1 ∧ (2 : ℝ) - 1 = 1 ∧ {T | T ∈ Graf f₂ (Set.Ioi (-4)) ∧ T.1 = 0} = {(0, 1)} := by
  have h : f₂ 0 = 1 := by unfold f₂; rw [zero_add, vrednosti.2.2.2.2.1]; norm_num
  refine ⟨by unfold f₂; norm_num, by rw [vrednosti.2.2.2.2.1], by norm_num, Set.ext fun ⟨x, y⟩ => ⟨?_, ?_⟩⟩
  · rintro ⟨⟨-, h2⟩, h3⟩
    have h3' : x = 0 := h3
    have h2' : y = f₂ x := h2
    rw [h2', h3', h]; rfl
  · intro e; obtain ⟨rfl, rfl⟩ := Prod.mk.inj (Set.mem_singleton_iff.1 e)
    exact ⟨⟨show (-4 : ℝ) < 0 by norm_num, h.symm⟩, rfl⟩
/-- Za maturo, naloga 2 c): za x > −4 je y = log₂(x + 4) − 1 ⟺ y + 1 = log₂(x + 4) ⟺ x + 4 = 2^(y+1) ⟺ x = 2^(y+1) − 4.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m2-izrazimo
besedilo: »c) Zapišemo $y = \log_2 (x + 4) - 1$ in izrazimo $x$: $y + 1 = \log_2 (x + 4)$, po definiciji $x + 4 = 2^{y+1}$ in $x = 2^{y+1} - 4$.« -/
theorem m2_izrazimo (x y : ℝ) (hx : -4 < x) : (y = logb 2 (x + 4) - 1 ↔ y + 1 = logb 2 (x + 4)) ∧
    (y + 1 = logb 2 (x + 4) ↔ x + 4 = 2 ^ (y + 1)) ∧ (x + 4 = 2 ^ (y + 1) ↔ x = 2 ^ (y + 1) - 4) :=
  ⟨eq_sub_iff_add_eq, eq_comm.trans (pot2 _ _ (by linarith)), eq_sub_iff_add_eq.symm⟩
example := m2_izrazimo 0 1 (by norm_num)
/-- Za maturo, naloga 2 c): g(x) = 2^(x+1) − 4 je obratna k f na (−4, ∞) (g(f(x)) = x in f(g(y)) = y); zaloga vrednosti g je (−4, ∞), kar je območje f;
2^(x+1) > 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m2-obratna
besedilo: »c) Zamenjamo vlogi spremenljivk: $f^{-1}(x) = 2^{x+1} - 4$. Zaloga vrednosti obratne funkcije je definicijsko območje funkcije $f$, torej $Z_{f^{-1}} = (-4, \infty)$; to se ujema z $2^{x+1} > 0$.« -/
theorem m2_obratna (x y : ℝ) (hx : -4 < x) : g₂ (f₂ x) = x ∧ f₂ (g₂ y) = y ∧ Set.range g₂ = Set.Ioi (-4) ∧ Dlog 2 (fun x => x + 4)
    = Set.Ioi (-4) ∧ (0 : ℝ) < 2 ^ (y + 1) :=
  ⟨matura2cd.2.1 x hx, matura2cd.1 y, matura2cd.2.2.1, m2_obmocje.1.trans m2_obmocje.2.1, by positivity⟩
example := m2_obratna 0 1 (by norm_num)
/-- Za maturo, naloga 2 d): štiri točke grafa f in štiri točke grafa f⁻¹, asimptoti (f: x = −4; f⁻¹ → −4, ko gre x proti −∞) in zrcaljenje: graf f⁻¹ je
slika grafa f pri zamenjavi koordinat.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m2-grafa
besedilo: »d) Točke grafa $f$: $(-3, -1)$, $(-2, 0)$, $(0, 1)$, $(4, 2)$, navpična asimptota $x = -4$. Točke grafa $f^{-1}$ dobimo z zamenjavo koordinat: $(-1, -3)$, $(0, -2)$, $(1, 0)$, $(2, 4)$, vodoravna asimptota $y = -4$. Grafa sta zrcalna čez premico $y = x$.« -/
theorem m2_grafa : (f₂ (-3) = -1 ∧ f₂ (-2) = 0 ∧ f₂ 0 = 1 ∧ f₂ 4 = 2) ∧ (∀ r, NavAs f₂ r ↔ r = -4) ∧
    (g₂ (-1) = -3 ∧ g₂ 0 = -2 ∧ g₂ 1 = 0 ∧ g₂ 2 = 4) ∧ Tendsto g₂ atBot (𝓝 (-4)) ∧ Graf g₂ Set.univ = Prod.swap '' Graf f₂ (Set.Ioi (-4))
    := by
  have p := matura2cd.2.2.2.1
  refine ⟨⟨p.1, p.2.1, matura2ab.2.2, p.2.2⟩, m2_obmocje.2.2, matura2cd.2.2.2.2, ?_, Set.ext fun ⟨x, y⟩ => ⟨?_, ?_⟩⟩
  · have h := (tendsto_rpow_atBot_of_base_gt_one (2 : ℝ) (by norm_num)).comp (tendsto_atBot_add_const_right atBot (1 : ℝ) tendsto_id)
    show Tendsto (fun x : ℝ => (2 : ℝ) ^ (x + 1) - 4) atBot (𝓝 (-4)); simpa [Function.comp_def] using h.sub_const 4
  · rintro ⟨-, h⟩
    have h' : y = g₂ x := h
    refine ⟨(y, x), ⟨?_, ?_⟩, rfl⟩
    · rw [h', ← matura2cd.2.2.1]; exact ⟨x, rfl⟩
    · show x = f₂ y; rw [h']; exact (matura2cd.1 x).symm
  · rintro ⟨⟨u, v⟩, ⟨h1, h2⟩, h⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    have h2' : v = f₂ u := h2
    exact ⟨trivial, show u = g₂ v by rw [h2']; exact (matura2cd.2.1 u h1).symm⟩
/-- Za maturo, naloga 2, odgovor: območje, asimptota, edina ničla, presečišče z osjo y, obratna funkcija in njena zaloga.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m2-odgovor
besedilo: »Odgovor: a) $D_f = (-4, \infty)$, asimptota $x = -4$; b) ničla $x = -2$, presečišče $(0, 1)$; c) $f^{-1}(x) = 2^{x+1} - 4$, $Z_{f^{-1}} = (-4, \infty)$.« -/
theorem m2_odgovor (x y : ℝ) (hx : -4 < x) : Dlog 2 (fun x => x + 4) = Set.Ioi (-4) ∧ (∀ r, NavAs f₂ r ↔ r = -4) ∧ (f₂ x = 0 ↔ x = -2) ∧
    {T | T ∈ Graf f₂ (Set.Ioi (-4)) ∧ T.1 = 0} = {(0, 1)} ∧ (g₂ (f₂ x) = x ∧ f₂ (g₂ y) = y) ∧ Set.range g₂ = Set.Ioi (-4) :=
  ⟨m2_obmocje.1.trans m2_obmocje.2.1, m2_obmocje.2.2, matura2ab.2.1 x hx, m2_os_y.2.2.2, ⟨matura2cd.2.1 x hx, matura2cd.1 y⟩,
    matura2cd.2.2.1⟩
example := m2_odgovor 0 1 (by norm_num)
example := matura2ab.2.1 (-2) (by norm_num)
example := matura2cd.2.1 0 (by norm_num)
/-- Za maturo, naloga 3 a)–d) in RAČUN: h(x) = r + s log₂(x + 1); h(0) = r = 20; 20 + 2s = 32 ⟺ s = 6; h(7) = 20 + 6 log₂ 8 = 38; za x > −1: h(x) = 50 ⟺ x
= 31, h(x) = 44 ⟺ x = 15; prirastka: 3 tedne, nato 15 − 3 = 12 tednov.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#matura3
besedilo: »$h(0) = r + s \log_2 1 = r$, zato je $r = 20$. 2. a) $h(3) = 20 + s \log_2 4 = 20 + 2s = 32$, zato je $s = 6$ in $h(x) = 20 + 6 \log_2 (x + 1)$. 3. b) $h(7) = 20 + 6 \log_2 8 = 20 + 18 = 38$ besed na minuto. 4. c) Iz $20 + 6 \log_2 (x + 1) = 50$ sledi $\log_2 (x + 1) = 5$, torej $x + 1 = 2^5 = 32$ in $x = 31$ tednov. 5. d) Hitrost $32$ doseže pri $x = 3$. Iz $20 + 6 \log_2 (x + 1) = 44$ sledi $\log_2 (x + 1) = 4$ in $x = 15$. 6. d) Za prvih $12$ besed na minuto potrebuje $3$ tedne, za naslednjih $12$ pa $15 - 3 = 12$ tednov.« -/
theorem matura3 (r s : ℝ) : r + s * Real.logb 2 ((0 : ℝ) + 1) = r ∧ (20 + 2 * s = 32 ↔ s = 6) ∧ 20 + 6 * Real.logb 2 ((3 : ℝ) + 1) = 32 ∧
    20 + 6 * Real.logb 2 ((7 : ℝ) + 1) = 38 ∧ (∀ x : ℝ, -1 < x → (20 + 6 * Real.logb 2 (x + 1) = 50 ↔ x = 31)) ∧
    (∀ x : ℝ, -1 < x → (20 + 6 * Real.logb 2 (x + 1) = 44 ↔ x = 15)) ∧ (15 : ℝ) - 3 = 12 := by
  obtain ⟨-, -, -, -, w4, w8, -⟩ := vrednosti
  have resi : ∀ x c : ℝ, -1 < x → (20 + 6 * Real.logb 2 (x + 1) = 20 + 6 * c ↔ x + 1 = (2 : ℝ) ^ c) := fun x c hx => by
    rw [← pot2 _ c (by linarith)]; constructor <;> intro h <;> linarith
  refine ⟨by rw [zero_add, Real.logb_one]; ring, by constructor <;> intro h <;> linarith,
    by rw [show (3 : ℝ) + 1 = 4 by norm_num, w4]; norm_num, by rw [show (7 : ℝ) + 1 = 8 by norm_num, w8]; norm_num,
    fun x hx => ?_, fun x hx => ?_, by norm_num⟩
  · rw [show (50 : ℝ) = 20 + 6 * 5 by norm_num, resi x 5 hx]; norm_num; constructor <;> intro h <;> linarith
  · rw [show (44 : ℝ) = 20 + 6 * 4 by norm_num, resi x 4 hx]; norm_num; constructor <;> intro h <;> linarith
/-- Za maturo, naloga 3 e) in RAČUN: za x > −1 je 20 + 6 log₂(x + 1) = 40 ⟺ log₂(x + 1) = 10/3 ⟺ x + 1 = 2^(10/3); 2^(10/3) ≈ 10,0794, x ≈ 9,0794 ≈ 9,08 ≈
9,1 tedna.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#matura3e
besedilo: »Iz $20 + 6 \log_2 (x + 1) = 40$ sledi $\log_2 (x + 1) = \dfrac{10}{3}$, po definiciji $x + 1 = 2^{\frac{10}{3}}$. 8. e) Z računalom: $2^{\frac{10}{3}} \approx 10{,}0794$, zato je $x \approx 9{,}0794$, zaokroženo $9{,}1$ tedna.« -/
theorem matura3e (x : ℝ) (hx : -1 < x) : (20 + 6 * Real.logb 2 (x + 1) = 40 ↔ Real.logb 2 (x + 1) = 10 / 3) ∧
    (Real.logb 2 (x + 1) = 10 / 3 ↔ x + 1 = (2 : ℝ) ^ (10 / 3 : ℝ)) ∧
    (10.07935 < (2 : ℝ) ^ (10 / 3 : ℝ) ∧ (2 : ℝ) ^ (10 / 3 : ℝ) < 10.07945) ∧
    (x + 1 = (2 : ℝ) ^ (10 / 3 : ℝ) → (9.075 < x ∧ x < 9.085) ∧ (9.05 < x ∧ x < 9.15)) := by
  have hb : 10.07935 < (2 : ℝ) ^ (10 / 3 : ℝ) ∧ (2 : ℝ) ^ (10 / 3 : ℝ) < 10.07945 :=
    koren_med (p := 10) (q := 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by constructor <;> intro h <;> linarith, v_potenco 2 _ _ (by norm_num) (by norm_num)
    (by linarith), hb, fun h => ⟨⟨by linarith [hb.1], by linarith [hb.2]⟩,
    ⟨by linarith [hb.1], by linarith [hb.2]⟩⟩⟩
example :=
  have w : (-1 : ℝ) < 2 ^ (10 / 3 : ℝ) - 1 := by
    linarith [Real.rpow_pos_of_pos (show (0 : ℝ) < 2 by norm_num) (10 / 3 : ℝ)]
  matura3e (hx := w)
example := (matura3 20 6).2.2.2.2.1 31 (by norm_num)
/-- Hitrost tipkanja s parametroma r in s po x tednih vadbe (3. naloga za maturo). -/
noncomputable def h₃ (r s x : ℝ) : ℝ := r + s * logb 2 (x + 1)
/-- Za maturo, naloga 3 a): h(0) = r + s log₂ 1 = r, zato je h(0) = 20 natanko za r = 20.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m3-r
besedilo: »a) $h(0) = r + s \log_2 1 = r$, zato je $r = 20$.« -/
theorem m3_r (r s : ℝ) : h₃ r s 0 = r + s * logb 2 1 ∧ r + s * logb 2 1 = r ∧ (h₃ r s 0 = 20 ↔ r = 20) := by
  have h : r + s * logb 2 1 = r := by rw [Real.logb_one]; ring
  exact ⟨by unfold h₃; rw [zero_add], h, by unfold h₃; rw [zero_add, h]⟩
/-- Za maturo, naloga 3 a): pri r = 20 je h(3) = 20 + s log₂ 4 = 20 + 2s, kar je 32 natanko za s = 6; tedaj je h(x) = 20 + 6 log₂(x + 1). Oba podatka
skupaj določita r = 20 in s = 6.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m3-s
besedilo: »a) $h(3) = 20 + s \log_2 4 = 20 + 2s = 32$, zato je $s = 6$ in $h(x) = 20 + 6 \log_2 (x + 1)$.« -/
theorem m3_s (r s : ℝ) : h₃ 20 s 3 = 20 + s * logb 2 4 ∧ 20 + s * logb 2 4 = 20 + 2 * s ∧ (20 + 2 * s = 32 ↔ s = 6) ∧
    (h₃ r s 0 = 20 ∧ h₃ r s 3 = 32 ↔ r = 20 ∧ s = 6) ∧ (∀ x, h₃ 20 6 x = 20 + 6 * logb 2 (x + 1)) := by
  have e : ∀ r, h₃ r s 3 = r + 2 * s := fun r => by
    unfold h₃; rw [show (3 : ℝ) + 1 = 4 by norm_num, vrednosti.2.2.2.2.1]; ring
  refine ⟨by unfold h₃; norm_num, by rw [vrednosti.2.2.2.2.1]; ring, (matura3 r s).2.1, ?_, fun x => rfl⟩
  rw [(m3_r r s).2.2, e]; exact and_congr_right fun h => by rw [h]; exact (matura3 r s).2.1
/-- Za maturo, naloga 3 b): h(7) = 20 + 6 log₂ 8 = 20 + 18 = 38.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m3-b
besedilo: »b) $h(7) = 20 + 6 \log_2 8 = 20 + 18 = 38$ besed na minuto.« -/
theorem m3_b : h₃ 20 6 7 = 20 + 6 * logb 2 8 ∧ 20 + 6 * logb 2 8 = 20 + 18 ∧ (20 : ℝ) + 18 = 38 :=
  ⟨by unfold h₃; norm_num, by rw [vrednosti.2.2.2.2.2.1]; norm_num, by norm_num⟩
/-- Za maturo, naloga 3 c): za x > −1 je h(x) = 50 ⟺ log₂(x + 1) = 5 ⟺ x + 1 = 2⁵ = 32 ⟺ x = 31.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m3-c
besedilo: »c) Iz $20 + 6 \log_2 (x + 1) = 50$ sledi $\log_2 (x + 1) = 5$, torej $x + 1 = 2^5 = 32$ in $x = 31$ tednov.« -/
theorem m3_c (x : ℝ) (hx : -1 < x) : (20 + 6 * logb 2 (x + 1) = 50 ↔ logb 2 (x + 1) = 5) ∧ (logb 2 (x + 1) = 5 ↔ x + 1 = 2 ^ (5 : ℝ)) ∧
    (2 : ℝ) ^ (5 : ℝ) = 32 ∧ (x + 1 = 32 ↔ x = 31) :=
  ⟨by constructor <;> intro h <;> linarith, pot2 _ _ (by linarith), by norm_num, by constructor <;> intro h <;> linarith⟩
example := m3_c 31 (by norm_num)
/-- Za maturo, naloga 3 d): za x > −1 je h(x) = 32 ⟺ x = 3 in h(x) = 44 ⟺ log₂(x + 1) = 4 ⟺ x = 15.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m3-d
besedilo: »d) Hitrost $32$ doseže pri $x = 3$. Iz $20 + 6 \log_2 (x + 1) = 44$ sledi $\log_2 (x + 1) = 4$ in $x = 15$.« -/
theorem m3_d (x : ℝ) (hx : -1 < x) : (20 + 6 * logb 2 (x + 1) = 32 ↔ x = 3) ∧ (20 + 6 * logb 2 (x + 1) = 44 ↔ logb 2 (x + 1) = 4) ∧
    (logb 2 (x + 1) = 4 ↔ x = 15) := by
  have e : ∀ c : ℝ, 20 + 6 * logb 2 (x + 1) = 20 + 6 * c ↔ x + 1 = 2 ^ c := fun c => by
    rw [← pot2 _ _ (by linarith)]; constructor <;> intro h <;> linarith
  refine ⟨?_, by constructor <;> intro h <;> linarith, ?_⟩
  · rw [show (32 : ℝ) = 20 + 6 * 2 by norm_num, e]; norm_num; constructor <;> intro h <;> linarith
  · rw [pot2 _ _ (by linarith)]; norm_num; constructor <;> intro h <;> linarith
example := m3_d 15 (by norm_num)
/-- Za maturo, naloga 3 d): z 20 na 32 pride v 3 tednih (h(0) = 20, h(3) = 32), z 32 na 44 v 12 (h(15) = 44). h strogo narašča, za enak prirastek d > 0 pa
od poznejšega tedna y > x ≥ 0 potrebuje več časa (v > u).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m3-pocasneje
besedilo: »d) Za prvih $12$ besed na minuto potrebuje $3$ tedne, za naslednjih $12$ pa $15 - 3 = 12$ tednov. Funkcija $h$ narašča, a vse počasneje: za enak prirastek potrebuje vedno več časa.« -/
theorem m3_pocasneje (x y u v d : ℝ) (hx : 0 ≤ x) (hxy : x < y) (hu : 0 ≤ u) (hv : 0 ≤ v) (hd : 0 < d)
    (h1 : h₃ 20 6 (x + u) = h₃ 20 6 x + d) (h2 : h₃ 20 6 (y + v) = h₃ 20 6 y + d) :
    (h₃ 20 6 0 = 20 ∧ h₃ 20 6 3 = 20 + 12 ∧ h₃ 20 6 15 = 32 + 12 ∧ (15 : ℝ) - 3 = 12) ∧ StrictMonoOn (h₃ 20 6) (Set.Ici 0) ∧ u < v := by
  have k : ∀ z w : ℝ, 0 ≤ z → 0 ≤ w → h₃ 20 6 (z + w) = h₃ 20 6 z + d → w = (z + 1) * (2 ^ (d / 6) - 1) := by
    intro z w hz hw h; unfold h₃ at h
    have e : logb 2 ((z + w + 1) / (z + 1)) = d / 6 := by
      rw [Real.logb_div (by linarith) (by linarith)]; linarith
    rw [pot2 _ _ (div_pos (by linarith) (by linarith)), div_eq_iff (by linarith)] at e; linarith
  have g : (1 : ℝ) < 2 ^ (d / 6) := Real.one_lt_rpow (by norm_num) (by positivity)
  refine ⟨⟨(m3_r 20 6).2.2.2 rfl, ((m3_s 20 6).2.2.2.1.2 ⟨rfl, rfl⟩).2.trans (by norm_num),
    ((m3_d 15 (by norm_num)).2.1.2 ((m3_d 15 (by norm_num)).2.2.2 rfl)).trans (by norm_num), by norm_num⟩, ?_, ?_⟩
  · intro p hp q hq hpq
    have hp' : 0 ≤ p := hp
    have := (Real.logb_lt_logb_iff (show (1 : ℝ) < 2 by norm_num) (show 0 < p + 1 by linarith) (show 0 < q + 1 by linarith)).2
      (by linarith)
    unfold h₃; linarith
  · rw [k x u hx hu h1, k y v (by linarith) hv h2]; exact mul_lt_mul_of_pos_right (by linarith) (by linarith)
example := m3_pocasneje 0 3 3 12 12 le_rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [zero_add, (m3_r 20 6).2.2.2 rfl, ((m3_s 20 6).2.2.2.1.2 ⟨rfl, rfl⟩).2]; norm_num)
  (by rw [show (3 : ℝ) + 12 = 15 by norm_num, ((m3_s 20 6).2.2.2.1.2 ⟨rfl, rfl⟩).2]
      exact ((m3_d 15 (by norm_num)).2.1.2 ((m3_d 15 (by norm_num)).2.2.2 rfl)).trans (by norm_num))
/-- Za maturo, naloga 3 e): za x > −1 je h(x) = 40 ⟺ log₂(x + 1) = 10/3 ⟺ x + 1 = 2^(10/3).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m3-e
besedilo: »e) Iz $20 + 6 \log_2 (x + 1) = 40$ sledi $\log_2 (x + 1) = \dfrac{10}{3}$, po definiciji $x + 1 = 2^{\frac{10}{3}}$.« -/
theorem m3_e (x : ℝ) (hx : -1 < x) : (20 + 6 * logb 2 (x + 1) = 40 ↔ logb 2 (x + 1) = 10 / 3) ∧
    (logb 2 (x + 1) = 10 / 3 ↔ x + 1 = 2 ^ (10 / 3 : ℝ)) := ⟨(matura3e x hx).1, (matura3e x hx).2.1⟩
example := m3_e 9 (by norm_num)
/-- Za maturo, naloga 3, odgovor: r = 20 in s = 6 iz podatkov; h(7) = 38; h(x) = 50 ⟺ x = 31; h(3) = 32 in h(15) = 44 (3 in 12 tednov, 3 < 12); rešitev
h(x) = 40 je med 9,05 in 9,15.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#m3-odgovor
besedilo: »Odgovor: a) $r = 20$, $s = 6$; b) $38$ besed na minuto; c) po $31$ tednih; d) $3$ tedne in $12$ tednov, rast se upočasnjuje; e) po približno $9{,}1$ tedna.« -/
theorem m3_odgovor (r s x t : ℝ) (hx : -1 < x) (ht : -1 < t) (h40 : h₃ 20 6 t = 40) : (h₃ r s 0 = 20 ∧ h₃ r s 3 = 32 ↔ r = 20 ∧ s = 6) ∧
    h₃ 20 6 7 = 38 ∧ (h₃ 20 6 x = 50 ↔ x = 31) ∧ (h₃ 20 6 x = 32 ↔ x = 0 + 3) ∧ (h₃ 20 6 x = 44 ↔ x = 3 + 12) ∧ 9.05 < t ∧ t < 9.15 := by
  have h := matura3e t ht
  refine ⟨(m3_s r s).2.2.2.1, m3_b.1.trans (m3_b.2.1.trans m3_b.2.2), (matura3 r s).2.2.2.2.1 x hx, ?_, ?_,
    (h.2.2.2 (h.2.1.1 (h.1.1 h40))).2⟩
  · rw [zero_add]; exact (m3_d x hx).1
  · rw [show (3 : ℝ) + 12 = 15 by norm_num]; exact (m3_d x hx).2.1.trans (m3_d x hx).2.2
example := m3_odgovor 20 6 31 (2 ^ (10 / 3 : ℝ) - 1) (by norm_num) (by linarith [(matura3e 0 (by norm_num)).2.2.1.1])
  ((m3_e _ (by linarith [(matura3e 0 (by norm_num)).2.2.1.1])).1.2 ((m3_e _ (by linarith [(matura3e 0 (by norm_num)).2.2.1.1])).2.2
    (sub_add_cancel _ _)))

/-! ## Ustna vprašanja in Drugače -/
/-- Ustno vprašanje 1: točka (0, 1) grafa aˣ preide v (1, 0), (1, a) v (a, 1) (a⁰ = 1, logₐ 1 = 0, a¹ = a, logₐ a = 1).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#ustno1
besedilo: »Točka $(0, 1)$ preide v točko $(1, 0)$, točka $(1, a)$ pa v točko $(a, 1)$.« -/
theorem ustno1 (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : a ^ (0 : ℝ) = 1 ∧ Real.logb a 1 = 0 ∧ a ^ (1 : ℝ) = a ∧ Real.logb a a = 1 := by
  refine ⟨Real.rpow_zero a, Real.logb_one, Real.rpow_one a, ?_⟩
  have := log_pot a 1 ha ha1; rwa [Real.rpow_one] at this
example := ustno1 (ha := (by norm_num : (0 : ℝ) < 3)) (ha1 := (by norm_num : (3 : ℝ) ≠ 1))
/-- Ustno vprašanje 3: log₂ x + log₂(x − 2) = 3 s pogojema x > 0, x − 2 > 0 ⟺ x = 4; x(x − 2) = 8 ⟺ x = 4 ali x = −2 (−2 je odvečna rešitev).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#ustno3
besedilo: »Ko logaritma združimo, dobimo enačbo $x(x - 2) = 8$ z rešitvama $x = 4$ in $x = -2$. Pri $x = -2$ logaritmanda nista pozitivna, zato prvotna enačba tam ni definirana in $-2$ ni njena rešitev.« -/
theorem ustno3 (x : ℝ) : ((0 < x ∧ 0 < x - 2 ∧ Real.logb 2 x + Real.logb 2 (x - 2) = 3) ↔ x = 4) ∧ (x * (x - 2) = 8 ↔ x = 4 ∨ x = -2) := by
  have hq : x * (x - 2) = 8 ↔ x = 4 ∨ x = -2 := by
    rw [← sub_eq_zero, show x * (x - 2) - 8 = (x - 4) * (x + 2) by ring, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  refine ⟨⟨fun ⟨h1, h2, h⟩ => ?_, ?_⟩, hq⟩
  · have e := (pot2 _ 3 (mul_pos h1 h2)).1 ((tip_vsota 2 _ _ h1 h2).symm.trans h)
    rw [show (2 : ℝ) ^ (3 : ℝ) = 8 by norm_num, hq] at e; exact e.resolve_right (by linarith)
  · rintro rfl
    refine ⟨by norm_num, by norm_num, ?_⟩
    rw [tip_vsota 2 _ _ (by norm_num) (by norm_num), pot2 _ _ (by norm_num)]; norm_num
/-- Z analogijo: kup je po x prepogibih debel 0,1·2ˣ mm; 0,8 mm doseže natanko pri x = log₂ 8 = 3.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#prepogibi
besedilo: »Za $0{,}8\,\mathrm{mm}$ je odgovor $\log_2 8 = 3$.« -/
theorem prepogibi (x : ℝ) : (0.1 * (2 : ℝ) ^ x = 0.8 ↔ x = logb 2 8) ∧ logb 2 8 = 3 := by
  have h : logb 2 8 = 3 := vrednosti.2.2.2.2.2.1
  refine ⟨?_, h⟩
  rw [eq_comm (a := x), pot2 _ _ (by norm_num)]; constructor <;> intro h <;> linarith
/-- Z analogijo: debelina 0,1·2ˣ je vedno pozitivna, zato debeline 0 ne da noben x; 0,05 mm da natanko x = log₂(1/2) = −1.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#odpogib
besedilo: »Debelina je vedno pozitivna, zato vprašanje »kolikokrat do debeline $0$« nima odgovora. Za debelino $0{,}05\,\mathrm{mm}$ bi morali list enkrat »odpogniti«, zato je odgovor negativen: $\log_2 \frac{1}{2} = -1$« -/
theorem odpogib (x : ℝ) : 0 < 0.1 * (2 : ℝ) ^ x ∧ (¬ ∃ z : ℝ, 0.1 * (2 : ℝ) ^ z = 0) ∧ (0.1 * (2 : ℝ) ^ x = 0.05 ↔ x = logb 2 (1 / 2)) ∧
    logb 2 (1 / 2) = -1 := by
  have p : ∀ z : ℝ, 0 < 0.1 * (2 : ℝ) ^ z := fun z => by positivity
  refine ⟨p x, fun ⟨z, h⟩ => (p z).ne' h, ?_, vrednosti.2.1⟩
  rw [eq_comm (a := x), pot2 _ _ (by norm_num)]; constructor <;> intro h <;> linarith
/-- Drugače, z analogijo: 0,1·2ˣ = 0,8 ⟺ x = 3 = log₂ 8; za 0,05 mm je log₂(1/2) = −1.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#analogija
besedilo: »Za $0{,}8\,\mathrm{mm}$ je odgovor $\log_2 8 = 3$. Analogija pokaže tudi definicijsko območje. Debelina je vedno pozitivna, zato vprašanje »kolikokrat do debeline $0$« nima odgovora. Za debelino $0{,}05\,\mathrm{mm}$ bi morali list enkrat »odpogniti«, zato je odgovor negativen: $\log_2 \frac{1}{2} = -1$.« -/
theorem analogija (x : ℝ) : (0.1 * (2 : ℝ) ^ x = 0.8 ↔ x = Real.logb 2 8) ∧ Real.logb 2 8 = 3 ∧ (0.05 : ℝ) / 0.1 = 1 / 2 ∧
    Real.logb 2 (1 / 2) = -1 := by
  refine ⟨?_, (vrednosti).2.2.2.2.2.1, by norm_num, (vrednosti).2.1⟩
  rw [eq_comm (a := x), Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) (by norm_num)]; constructor <;> intro h <;> linarith
/-- Iz vsakdanjega življenja: 2ⁿ ≥ 10⁶ ⟺ n ≥ log₂ 10⁶ ⟺ n ≥ 20 (najmanjše naravno število), log₂ 10⁶ je med 19,925 in 19,935.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#ugibanje-n
besedilo: »ko je $2^n \ge 1\,000\,000$. Rešitev je $n \ge \log_2 1\,000\,000 \approx 19{,}93$, torej zadošča $20$ vprašanj.« -/
theorem ugibanje_n (n : ℕ) : ((1000000 : ℝ) ≤ 2 ^ n ↔ logb 2 1000000 ≤ n) ∧ ((1000000 : ℝ) ≤ 2 ^ n ↔ 20 ≤ n) ∧ 19.925 < logb 2 1000000 ∧
    logb 2 1000000 < 19.935 := by
  have h := rast_stevila.2.2.1
  have e : logb 2 1000000 = 2 * logb 2 1000 := by
    rw [show (1000000 : ℝ) = 1000 ^ 2 by norm_num, Real.logb_pow]; push_cast; ring
  refine ⟨by rw [Real.logb_le_iff_le_rpow (by norm_num) (by norm_num), Real.rpow_natCast], ⟨fun h => ?_, fun h => ?_⟩,
    by rw [e]; linarith [h.1], by rw [e]; linarith [h.2]⟩
  · by_contra hn
    have : (2 : ℝ) ^ n ≤ 2 ^ 19 := pow_le_pow_right₀ (by norm_num) (by omega)
    norm_num at this; linarith
  · have : (2 : ℝ) ^ 20 ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) h
    norm_num at this; linarith
/-- Drugače, iz vsakdanjega življenja: log₂ 10⁶ ≈ 19,93; 2¹⁹ < 10⁶ ≤ 2²⁰ (dovolj je 20 vprašanj); 2⁹ < 1000 ≤ 2¹⁰ in 2²⁹ < 10⁹ ≤ 2³⁰; log₂(1000x) = log₂
1000 + log₂ x (x > 0), log₂ 1000 ≈ 9,97 ≈ 10.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#ugibanje
besedilo: »Rešitev je $n \ge \log_2 1\,000\,000 \approx 19{,}93$, torej zadošča $20$ vprašanj. Pri $1000$ številih zadošča $10$ vprašanj, pri milijardi pa le $30$. To je značilnost logaritemske funkcije: ko se $x$ tisočkrat poveča, se $\log_2 x$ poveča le za približno $10$.« -/
theorem ugibanje (x : ℝ) (hx : 0 < x) : (19.925 < Real.logb 2 1000000 ∧ Real.logb 2 1000000 < 19.935) ∧
    ((2 : ℕ) ^ 19 < 10 ^ 6 ∧ (10 : ℕ) ^ 6 ≤ 2 ^ 20) ∧ ((2 : ℕ) ^ 9 < 1000 ∧ 1000 ≤ (2 : ℕ) ^ 10) ∧
    ((2 : ℕ) ^ 29 < 10 ^ 9 ∧ (10 : ℕ) ^ 9 ≤ 2 ^ 30) ∧ Real.logb 2 (1000 * x) = Real.logb 2 1000 + Real.logb 2 x ∧
    (9.5 < Real.logb 2 1000 ∧ Real.logb 2 1000 < 10.5) := by
  have h := rast_stevila.2.2.1
  exact ⟨(ugibanje_n 0).2.2, by norm_num, by norm_num, by norm_num, Real.logb_mul (by norm_num) hx.ne', by linarith [h.1], by linarith [h.2]⟩
example := ugibanje 1 one_pos
/-- Bolj natančno: za a > 0, a ≠ 1 je aˣ strogo monotona z zalogo (0, ∞), vsakemu y > 0 pripada natanko en x z aˣ = y; logₐ je njen inverz z območjem (0,
∞) in zalogo ℝ, grafa sta zrcalna, monotonost se podeduje (a > 1 narašča, a < 1 pada).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#obratna-natancno
besedilo: »**Zakaj je logaritemska funkcija dobro definirana obratna funkcija.** Za $a > 0$, $a \ne 1$ je funkcija $x \mapsto a^x$ strogo monotona, zato nobene vrednosti ne zavzame dvakrat, njena zaloga vrednosti pa je $(0, \infty)$. Vsakemu $y > 0$ torej pripada natanko en $x$ z $a^x = y$. Zato ima obratno funkcijo z definicijskim območjem $(0, \infty)$ in zalogo vrednosti $\mathbb{R}$. To je $\log_a x$. Ker sta grafa obratnih funkcij zrcalna glede na $y = x$, obratna funkcija podeduje monotonost: pri $a > 1$ narašča, pri $0 < a < 1$ pada.« -/
theorem obratna_natancno (a y : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hy : 0 < y) :
    ((1 < a ∧ StrictMono (fun x : ℝ => a ^ x) ∧ StrictMonoOn (logb a) (Set.Ioi 0)) ∨
    (a < 1 ∧ StrictAnti (fun x : ℝ => a ^ x) ∧ StrictAntiOn (logb a) (Set.Ioi 0))) ∧ Set.range (fun x : ℝ => a ^ x) = Set.Ioi 0 ∧
    (∃! x : ℝ, a ^ x = y) ∧ a ^ logb a y = y ∧ logb a '' Set.Ioi 0 = Set.univ ∧ Graf (logb a) (Set.Ioi 0)
    = Prod.swap '' Graf (fun x => a ^ x) Set.univ := by
  refine ⟨(lt_or_gt_of_ne ha1).symm.imp (fun h => ⟨h, Real.strictMono_rpow_of_base_gt_one h, (lastnosti_vecja a h).1⟩)
    fun h => ⟨h, Real.strictAnti_rpow_of_base_lt_one ha h, (lastnosti_manjsa a ha h).1⟩, (povzetek_obmocje a ha ha1).1,
    ⟨logb a y, Real.rpow_logb ha ha1 hy, fun x hx => ?_⟩, Real.rpow_logb ha ha1 hy, (povzetek_obmocje a ha ha1).2,
    graf_zrcalo a ha ha1⟩
  exact ((v_potenco a y x ha ha1 hy).2 (Eq.symm hx)).symm
example := obratna_natancno 2 5 (by norm_num) (by norm_num) (by norm_num)
/-- Bolj natančno: na (0, ∞) je logₐ injektiven, zato je za A, B > 0 logₐ A = logₐ B ⟺ A = B; za nepozitivno število logₐ ne obstaja (števila z logaritmom
so natanko (0, ∞)), zato obratni sklep potrebuje pogoj A, B > 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#injektivnost
besedilo: »**Injektivnost in sklep $A = B$.** Iz $\log_a A = \log_a B$ sledi $A = B$ ravno zato, ker strogo monotona funkcija nobene vrednosti ne zavzame dvakrat. Obratni sklep zahteva previdnost: iz $A = B$ sledi $\log_a A = \log_a B$ le, če sta $A$ in $B$ pozitivna.« -/
theorem injektivnost (a A B : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hA : 0 < A) (hB : 0 < B) : Set.InjOn (logb a) (Set.Ioi 0) ∧
    (logb a A = logb a B ↔ A = B) ∧ {C : ℝ | ∃ c : ℝ, a ^ c = C} = Set.Ioi 0 :=
  ⟨fun _ h1 _ h2 h => (tip_enaka a _ _ ha ha1 h1 h2).1 h, tip_enaka a A B ha ha1 hA hB, dlog a (fun C => C) ha ha1⟩
example := injektivnost 2 8 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Drugače, bolj natančno: za a > 0, a ≠ 1 vsakemu y > 0 pripada natanko en x z aˣ = y (x = logₐ y); iz logₐ A = logₐ B (A, B > 0) sledi A = B.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#dobro-definirana
besedilo: »Vsakemu $y > 0$ torej pripada natanko en $x$ z $a^x = y$.« -/
theorem dobro_definirana (a y : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hy : 0 < y) : (∃! x : ℝ, a ^ x = y) ∧ ∀ A B : ℝ, 0 < A → 0 < B →
    Real.logb a A = Real.logb a B → A = B := by
  refine ⟨⟨Real.logb a y, Real.rpow_logb ha ha1 hy, fun x hx => ?_⟩, fun A B hA hB h => ?_⟩
  · have hx' : a ^ x = y := hx
    rw [← Real.logb_eq_iff_rpow_eq ha ha1 hy] at hx'; exact hx'.symm
  · rw [← Real.rpow_logb ha ha1 hA, ← Real.rpow_logb ha ha1 hB, h]
example := dobro_definirana (ha := (by norm_num : (0 : ℝ) < 2)) (ha1 := (by norm_num : (2 : ℝ) ≠ 1)) (hy := (by norm_num : (0 : ℝ) < 5))
/-- Drugače, bolj natančno: log x² = 2 log |x| (x ≠ 0); log x² = 2 ⟺ x = 10 ali x = −10 (x ≠ 0); 2 log x = 2 ⟺ x = 10 (x > 0).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kvadrat-pod-log
besedilo: »Splošno velja $\log x^2 = 2 \log |x|$. Enačba $\log x^2 = 2$ ima zato rešitvi $x = 10$ in $x = -10$, enačba $2\log x = 2$ pa le $x = 10$.« -/
theorem kvadrat_pod_log : (∀ x : ℝ, x ≠ 0 → Real.logb 10 (x ^ 2) = 2 * Real.logb 10 |x|) ∧
    (∀ x : ℝ, x ≠ 0 → (Real.logb 10 (x ^ 2) = 2 ↔ x = 10 ∨ x = -10)) ∧ (∀ x : ℝ, 0 < x → (2 * Real.logb 10 x = 2 ↔ x = 10)) := by
  have hl : ∀ x : ℝ, Real.logb 10 (x ^ 2) = 2 * Real.logb 10 |x| := fun x => by
    rw [← sq_abs, Real.logb_pow]; push_cast; ring
  have k : ∀ z : ℝ, 0 < z → (2 * Real.logb 10 z = 2 ↔ z = 10) := fun z hz => by
    rw [mul_eq_left₀ two_ne_zero, v_potenco 10 _ _ (by norm_num) (by norm_num) hz, Real.rpow_one]
  exact ⟨fun x _ => hl x, fun x hx => by rw [hl, k _ (abs_pos.2 hx), abs_eq (by norm_num)], k⟩

/-! ## Preveri se -/
example := And.intro (kvadrat_pod_log.1 (-10) (by norm_num)) (And.intro (kvadrat_pod_log.2.1 10 (by norm_num))
  (kvadrat_pod_log.2.2 10 (by norm_num)))
example := rast_stevila.2.2.2.1 (2 ^ (1000 : ℝ)) (by positivity)
/-- Preveri se 1: log₂ 1 = 0, zato je (1, 0) na grafu log₂; (0, 1) je na grafu 2ˣ, ne pa na grafu log₂.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz1-tocka
besedilo: »To drži, ker je $\log_2 1 = 0$. Točko $(0, 1)$ ima eksponentna funkcija, ne logaritemska.« -/
theorem kviz1_tocka : logb 2 1 = 0 ∧ ((1, 0) : ℝ × ℝ) ∈ Graf (logb 2) (Set.Ioi 0) ∧ ((0, 1) : ℝ × ℝ) ∈ Graf (fun x => 2 ^ x) Set.univ ∧
    ((0, 1) : ℝ × ℝ) ∉ Graf (logb 2) (Set.Ioi 0) :=
  ⟨Real.logb_one, ⟨show (0 : ℝ) < 1 from one_pos, Real.logb_one.symm⟩, ⟨trivial, (Real.rpow_zero 2).symm⟩, fun h => lt_irrefl (0 : ℝ) h.1⟩
/-- Preveri se 1: pri f(x) = log₂ x je log₂ 1 = 0 (točka (1, 0)); točka (0, 1) leži na grafu 2ˣ (2⁰ = 1) in po zrcaljenju postane (1, 0); 0 ni pozitiven
(ni v D).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz1
besedilo: »Graf osi $y$ ne seka, ker $x = 0$ ni v definicijskem območju. Točka $(0, 1)$ leži na grafu $y = 2^x$; po zrcaljenju čez $y = x$ postane $(1, 0)$.« -/
theorem kviz1 : Real.logb 2 1 = 0 ∧ (2 : ℝ) ^ (0 : ℝ) = 1 ∧ ¬ ((0 : ℝ) > 0) :=
  ⟨Real.logb_one, by norm_num, by norm_num⟩
/-- Preveri se 2: log x + log(x − 3) = 1 s pogojema x > 0, x − 3 > 0 ⟺ x = 5; x² − 3x − 10 = (x − 5)(x + 2); logaritem je lahko negativen: log 0,1 = −1.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz2
besedilo: »Razcep $(x - 5)(x + 2)$ je pravilen; $x = -2$ res reši kvadratno enačbo, ne pa prvotne.« -/
theorem kviz2 (x : ℝ) : ((0 < x ∧ 0 < x - 3 ∧ Real.logb 10 x + Real.logb 10 (x - 3) = 1) ↔ x = 5) ∧ x ^ 2 - 3 * x - 10 = (x - 5) * (x + 2)
    ∧ Real.logb 10 0.1 = -1 := by
  refine ⟨⟨fun ⟨h1, h2, h⟩ => ?_, ?_⟩, by ring, by
    rw [show (0.1 : ℝ) = 10 ^ (-1 : ℝ) by norm_num, log_pot 10 _ (by norm_num) (by norm_num)]⟩
  · have e := (v_potenco 10 _ 1 (by norm_num) (by norm_num) (mul_pos h1 h2)).1 ((tip_vsota 10 _ _ h1 h2).symm.trans h)
    rw [Real.rpow_one] at e; nlinarith
  · rintro rfl
    refine ⟨by norm_num, by norm_num, ?_⟩
    rw [tip_vsota 10 _ _ (by norm_num) (by norm_num)]; norm_num
/-- Preveri se 2: log 0,1 = −1 je negativen; logaritem nepozitivnega števila A pa ne obstaja.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz2-negativen
besedilo: »Logaritem je lahko negativen ($\log 0{,}1 = -1$); negativen ne sme biti logaritmand.« -/
theorem kviz2_negativen (A : ℝ) (hA : A ≤ 0) : logb 10 0.1 = -1 ∧ ¬ ∃ c : ℝ, (10 : ℝ) ^ c = A :=
  ⟨(kviz2 0).2.2, nedef 10 A (by norm_num) hA⟩
example := kviz2_negativen (-2) (by norm_num)
/-- Preveri se 2: x² − 3x − 10 = 0 ima dve rešitvi, 5 in −2; pogoja x > 0 in x − 3 > 0 pomenita x > 3 in ga −2 ne izpolni.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz2-pogoj
besedilo: »Kvadratna enačba ima lahko dve rešitvi. Tu odpade le zato, ker je pogoj $x > 3$.« -/
theorem kviz2_pogoj : {x : ℝ | x ^ 2 - 3 * x - 10 = 0} = {5, -2} ∧ {x : ℝ | 0 < x ∧ 0 < x - 3} = Set.Ioi 3 ∧ ¬ (3 : ℝ) < -2 := by
  refine ⟨Set.ext fun x => ?_, Set.ext fun x => ⟨fun h => sub_pos.1 h.2, fun h => ?_⟩, by norm_num⟩
  · show x ^ 2 - 3 * x - 10 = 0 ↔ x = 5 ∨ x = -2; rw [(kviz2 x).2.1, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
  · have h' : 3 < x := h
    exact ⟨by linarith, by linarith⟩
/-- Preveri se 2: log x in log(x − 3) hkrati obstajata le za x > 3, log(x(x − 3)) pa tudi za x < 0; −2 reši združeno enačbo, prvotna pa ima edino rešitev
5.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz2-razsiritev
besedilo: »Pogoj je $x > 3$. Pri združevanju v $\log \big(x(x - 3)\big)$ se definicijsko območje razširi, zato se pojavi odvečna rešitev $-2$. Preizkus v prvotni enačbi jo izloči.« -/
theorem kviz2_razsiritev (x : ℝ) : Dlog 10 (fun x => x) ∩ Dlog 10 (fun x => x - 3) = Set.Ioi 3 ∧ Dlog 10 (fun x => x * (x - 3))
    = Set.Iio 0 ∪ Set.Ioi 3 ∧ logb 10 (-2 * (-2 - 3)) = 1 ∧ ((0 < x ∧ 0 < x - 3 ∧ logb 10 x + logb 10 (x - 3) = 1) ↔ x = 5) := by
  refine ⟨?_, ?_, by norm_num, (kviz2 x).1⟩
  · rw [dlog _ _ (by norm_num) (by norm_num), dlog _ _ (by norm_num) (by norm_num)]; exact kviz2_pogoj.2.1
  · rw [dlog _ _ (by norm_num) (by norm_num)]
    ext z
    show 0 < z * (z - 3) ↔ z < 0 ∨ 3 < z; rw [mul_pos_iff, sub_pos, sub_neg]; constructor
    · rintro (h | h)
      · exact Or.inr h.2
      · exact Or.inl h.1
    · rintro (h | h)
      · exact Or.inr ⟨h, by linarith⟩
      · exact Or.inl ⟨by linarith, h⟩
/-- Preveri se 3: x² − 4 = (x − 2)(x + 2) > 0 ⟺ x < −2 ali x > 2 (pri x = 0 je 0 − 4 = −4 < 0).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz3
besedilo: »Parabola, odprta navzgor, je med ničlama pod osjo $x$: pri $x = 0$ je $0 - 4 = -4 < 0$. Izraz je pozitiven zunaj ničel, zato je $D_f = (-\infty, -2) \cup (2, \infty)$.« -/
theorem kviz3 (x : ℝ) : x ^ 2 - 4 = (x - 2) * (x + 2) ∧ (0 < x ^ 2 - 4 ↔ x < -2 ∨ 2 < x) ∧ (0 : ℝ) ^ 2 - 4 = -4 := by
  refine ⟨by ring, ⟨fun h => ?_, fun h => ?_⟩, by norm_num⟩
  · by_contra hc
    push Not at hc
    nlinarith [hc.1, hc.2]
  · rcases h with h | h <;> nlinarith
/-- Preveri se 4: log₃(2x + 1) = 2 ⟺ x = 4 (2x + 1 = 3² = 9); napačni odgovori 2,5, 1 in 3,5 dajo logaritmande 6, 3, 8 (ne 9); preizkus log₃ 9 = 2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz4
besedilo: »Po definiciji je $2x + 1 = 3^2 = 9$, zato je $x = 4$. Preizkus: $\log_3 9 = 2$.« -/
theorem kviz4 : (∀ x : ℝ, 0 < 2 * x + 1 → (Real.logb 3 (2 * x + 1) = 2 ↔ x = 4)) ∧ (2 : ℝ) * 2.5 + 1 = 6 ∧ (2 : ℝ) * 1 + 1 = 3 ∧ (2 : ℝ)
    * 3.5 + 1 = 8 ∧ Real.logb 3 9 = 2 :=
  ⟨(napake).2.1, by norm_num, by norm_num, by norm_num, (vrednosti).2.2.2.2.2.2.2.2.2.2⟩
example := kviz4.1 4 (by norm_num)
/-- Preveri se 4, napačna pot 2x + 1 = 3·2 da x = 2,5, log₃(2·2,5 + 1) pa ni 2; pravilno je 2x + 1 = 3².
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz4-produkt
besedilo: »To dobiš iz $2x + 1 = 3 \cdot 2$. Osnova se ne množi z desno stranjo, temveč potencira.« -/
theorem kviz4_produkt (x : ℝ) (hx : 0 < 2 * x + 1) : (2 * x + 1 = 3 * 2 ↔ x = 2.5) ∧ logb 3 (2 * 2.5 + 1) ≠ 2 ∧
    (logb 3 (2 * x + 1) = 2 ↔ 2 * x + 1 = 3 ^ (2 : ℝ)) :=
  ⟨by constructor <;> intro h <;> linarith, napake.2.2.1, v_potenco 3 _ 2 (by norm_num) (by norm_num) hx⟩
example := kviz4_produkt 4 (by norm_num)
/-- Preveri se 4, napačna pot 2x + 1 = 3 da x = 1; tam je vrednost logaritma 1, ne 2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz4-ena
besedilo: »To dobiš iz $2x + 1 = 3$, kot da bi bila vrednost logaritma $1$, ne $2$.« -/
theorem kviz4_ena (x : ℝ) : (2 * x + 1 = 3 ↔ x = 1) ∧ logb 3 (2 * 1 + 1) = 1 ∧ logb 3 (2 * 1 + 1) ≠ 2 := by
  have h : logb 3 (2 * 1 + 1) = 1 := by rw [show (2 : ℝ) * 1 + 1 = 3 by norm_num]; exact Real.logb_self_eq_one (by norm_num)
  exact ⟨by constructor <;> intro h <;> linarith, h, by rw [h]; norm_num⟩
/-- Preveri se 4, napačna pot 2x + 1 = 2³ da x = 3,5, log₃(2·3,5 + 1) pa ni 2; 2³ ≠ 3².
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz4-zamenjava
besedilo: »To dobiš iz $2x + 1 = 2^3$: osnovo in eksponent si zamenjal.« -/
theorem kviz4_zamenjava (x : ℝ) : (2 * x + 1 = 2 ^ 3 ↔ x = 3.5) ∧ logb 3 (2 * 3.5 + 1) ≠ 2 ∧ (2 : ℝ) ^ 3 ≠ 3 ^ 2 :=
  ⟨by constructor <;> intro h <;> linarith, napake.2.2.2.1, by norm_num⟩
/-- Preveri se 5: za ν > 0 je 12 log₂(ν/440) = −12 ⟺ log₂(ν/440) = −1 ⟺ ν/440 = 2⁻¹ ⟺ ν = 220.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz5
besedilo: »Iz $12 \log_2 \dfrac{\nu}{440} = -12$ sledi $\log_2 \dfrac{\nu}{440} = -1$ in $\dfrac{\nu}{440} = 2^{-1}$, torej $\nu = 220\,\mathrm{Hz}$: ena oktava pod A.« -/
theorem kviz5 (ν : ℝ) (hν : 0 < ν) : 12 * Real.logb 2 (ν / 440) = -12 ↔ ν = 220 := by
  calc 12 * Real.logb 2 (ν / 440) = -12 ↔ Real.logb 2 (ν / 440) = -1 := by
        constructor <;> intro h <;> linarith
    _ ↔ ν / 440 = (2 : ℝ) ^ (-1 : ℝ) := v_potenco 2 _ _ (by norm_num) (by norm_num) (by positivity)
    _ ↔ ν = 220 := by
        rw [div_eq_iff (by norm_num), show (2 : ℝ) ^ (-1 : ℝ) = 1 / 2 by norm_num]; constructor <;> intro h <;> linarith
example := kviz5 (hν := (by norm_num : (0 : ℝ) < 220))
/-- Preveri se 6: c·log₃ 9 = 2c = −4 ⟺ c = −2.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz6
besedilo: »$g(9) = c \log_3 9 = 2c = -4$, zato je $c = -2$« -/
theorem kviz6 (c : ℝ) : c * Real.logb 3 9 = -4 ↔ c = -2 := by
  rw [(vrednosti).2.2.2.2.2.2.2.2.2.2]; constructor <;> intro h <;> linarith
/-- Preveri se 6, napačen predznak: log₃ 9 = 2 > 0; pri c = 2 je g(9) = 4 ≠ −4, iz g(9) = −4 pa sledi c < 0.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz6-predznak
besedilo: »Pozabil si na predznak: ker je $\log_3 9 = 2$ pozitiven, mora biti $c$ negativen, da je $g(9) = -4$.« -/
theorem kviz6_predznak (c : ℝ) (h : c * logb 3 9 = -4) : logb 3 9 = 2 ∧ (0 : ℝ) < 2 ∧ 2 * logb 3 9 ≠ -4 ∧ c < 0 := by
  have e : logb 3 9 = 2 := vrednosti.2.2.2.2.2.2.2.2.2.2
  exact ⟨e, two_pos, by rw [e]; norm_num, by rw [(kviz6 c).1 h]; norm_num⟩
example := kviz6_predznak (-2) ((kviz6 (-2)).2 rfl)
/-- Preveri se 6, napačna pot: −4 : 9 ≈ −0,44, faktor −4/9 pa ne da g(9) = −4, ker je g(9) = c·log₃ 9 = 2c.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz6-delil
besedilo: »Delil si $-4$ z $9$. Faktor $c$ množi vrednost $\log_3 9 = 2$, ne abscise $9$.« -/
theorem kviz6_delil (c : ℝ) : |(-4 : ℝ) / 9 - (-0.44)| < 0.005 ∧ (-4 / 9) * logb 3 9 ≠ -4 ∧ logb 3 9 = 2 ∧ c * logb 3 9 = c * 2 := by
  have e : logb 3 9 = 2 := vrednosti.2.2.2.2.2.2.2.2.2.2
  exact ⟨by rw [abs_lt]; norm_num, by rw [e]; norm_num, e, by rw [e]⟩
/-- Preveri se 7: 2¹⁰ = 1024 in za x > 0: log₂ x = 10 ⟺ x = 2¹⁰ = 1024 (točka (10, 1024) preide v (1024, 10)).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz7
besedilo: »Iz $\log_2 x = 10$ sledi $x = 2^{10} = 1024$. Točka $(10, 1024)$ grafa $y = 2^x$ preide v točko $(1024, 10)$ grafa $y = \log_2 x$: eksponentna funkcija pride do $1024$ v desetih korakih, logaritemska pa potrebuje $1024$ enot, da pride do $10$.« -/
theorem kviz7 : (2 : ℝ) ^ (10 : ℝ) = 1024 ∧ ∀ x : ℝ, 0 < x → (Real.logb 2 x = 10 ↔ x = 1024) :=
  ⟨by norm_num, (asimptota 2 (by norm_num)).2.2⟩
/-- Preveri se 7, napačna pot: pri x = 10 je 2ˣ = 1024, log₂ 10 pa ni 10; graf log₂ je zrcalna slika grafa 2ˣ čez y = x.
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz7-zamenjava
besedilo: »To je abscisa za $2^x$. Graf $\log_2 x$ je zrcalna slika čez $y = x$, zato se koordinati zamenjata.« -/
theorem kviz7_zamenjava : (2 : ℝ) ^ (10 : ℝ) = 1024 ∧ logb 2 10 ≠ 10 ∧ Graf (logb 2) (Set.Ioi 0) = Prod.swap '' Graf (fun x => (2 : ℝ) ^ x)
    Set.univ :=
  ⟨by norm_num, fun h => by rw [pot2 _ _ (by norm_num)] at h; norm_num at h, graf_zrcalo 2 (by norm_num) (by norm_num)⟩
/-- Preveri se 7, napačna pot: 2·10 = 20, log₂ 20 pa ni 10; za x > 0 je log₂ x = 10 ⟺ x = 2¹⁰ (≠ 2·10).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#kviz7-produkt
besedilo: »Logaritem ni produkt: iz $\log_2 x = 10$ sledi $x = 2^{10}$, ne $x = 2 \cdot 10$.« -/
theorem kviz7_produkt (x : ℝ) (hx : 0 < x) : (2 : ℝ) * 10 = 20 ∧ logb 2 20 ≠ 10 ∧ (logb 2 x = 10 ↔ x = 2 ^ (10 : ℝ)) ∧ (2 : ℝ) ^ (10 : ℝ)
    ≠ 2 * 10 :=
  ⟨by norm_num, fun h => by rw [pot2 _ _ (by norm_num)] at h; norm_num at h, pot2 x 10 hx, by norm_num⟩
example := kviz7_produkt 1024 (by norm_num)
/-- RAČUN: 2·log₄ x = log₂ x in log₂(4x) = 2 + log₂ x (x > 0).
trditev: MAT-SS-2/logaritemska-funkcija-in-enacbe#racun-osnove
besedilo: »graf $y = \log_2 (4x)$ je graf $y = \log_2 x$, premaknjen za $2$ navzgor« -/
theorem racun_osnove (x : ℝ) (hx : 0 < x) : 2 * Real.logb 4 x = Real.logb 2 x ∧ Real.logb 2 (4 * x) = 2 + Real.logb 2 x := by
  refine ⟨?_, (skrcitev 2 4 x (by norm_num) (by norm_num) (by norm_num) hx).2.1⟩
  rw [(raztegi 2 0 x (by norm_num) (by norm_num)).2.2.1]; ring
example := kviz7.2 1024 (by norm_num)
example := racun_osnove (hx := (by norm_num : (0 : ℝ) < 1))

end Evklid.Lekcije.MAT_SS_2.LogaritemskaFunkcijaInEnacbe
