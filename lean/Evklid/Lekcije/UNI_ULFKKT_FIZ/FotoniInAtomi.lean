/-
vir: content/lessons/UNI-ULFKKT-FIZ/fotoni-in-atomi.md
sha256: 22807e75fffeb69966150a30bafd0c5bc34fa63dae0e80a66f69895130265857
Model: količine so realna števila v osnovnih enotah SI (konstante hK, cK, e0K, meK, epsK so vrednosti iz lekcije); kjer lekcija računa v eV in nm, je hc = 1240 in e₀ = 1. Foton
(`Foton`) je kvant W = hν valovanja c = λν, delec brez mase z W² = p²c² + m²c⁴. Fotoefekt: elektron z vezavo a ≥ A_i dobi energijo enega fotona, množica kinetičnih energij je `Izbiti`; zaporna napetost
je najmanjša, ki ustavi vse (`Zaporna`). Bohrov model (`Bohr`, jedro z nabojem Z e₀) je vrtilna količina nℏ in Coulombova sila kot centripetalna. Vodikovi nivoji v eV so `Nivo n` = −13,6/n².
Vidna svetloba je med 400 in 700 nm. »≈« so meje na zapisana mesta, tudi za račune z zaokroženimi vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: da ti zakoni opisujejo naravo (Planckov in Einsteinov kvant, de Brogliejeva hipoteza, Bohrova postulata, Coulombov zakon so predpostavke), poskusna dejstva fotoefekta, uklon elektronov, Schrödingerjeva
enačba in orbitale, Heisenbergovo načelo samo, absorpcija v hladnem in vročem plinu, učinki UV na kožo, uporaba v stroki, zgodovina, risba, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.FotoniInAtomi

open Real Set Filter Topology

/-! ## Orodje -/

/-- pomozno -/
theorem kor (x a e : ℝ) (h0 : 0 < e) (h1 : 0 ≤ a - e) (h2 : (a - e) ^ 2 < x) (h3 : x < (a + e) ^ 2) : |√x - a| < e := by
  have he : 0 < a + e := by linarith
  rw [abs_lt]
  constructor
  · linarith [Real.lt_sqrt_of_sq_lt h2]
  · linarith [(Real.sqrt_lt' he).2 h3]

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem pi_kv : 9.86959 < π ^ 2 ∧ π ^ 2 < 9.86961 := by have := pi_meji; constructor <;> nlinarith
/-- Lega pri enakomernem kroženju s polmerom r in kotno hitrostjo ω. -/
noncomputable def lega (r ω t : ℝ) : ℂ := r * Complex.exp ((ω * t : ℝ) * Complex.I)

/-- pomozno -/
theorem lega_kart (r ω t : ℝ) : lega r ω t = (r : ℂ) * ⟨cos (ω * t), sin (ω * t)⟩ := by
  rw [lega]; congr 1
  apply Complex.ext
  · simp only [Complex.exp_ofReal_mul_I_re]
  · simp only [Complex.exp_ofReal_mul_I_im]

/-- pomozno -/
theorem lega_odvod (r ω t : ℝ) : HasDerivAt (lega r ω) (Complex.I * ω * lega r ω t) t := by
  have b := ((((hasDerivAt_id' t).const_mul ω).ofReal_comp.mul_const Complex.I).cexp).const_mul (r : ℂ)
  refine b.congr_deriv ?_
  simp only [lega]; push_cast; ring

/-- pomozno -/
theorem lega_odvoda (r ω : ℝ) : deriv (lega r ω) = (fun t => Complex.I * ω * lega r ω t) ∧ ∀ t, deriv (deriv (lega r ω)) t = -(ω : ℂ) ^ 2 * lega r ω t := by
  have a : deriv (lega r ω) = fun t => Complex.I * ω * lega r ω t := funext fun t => (lega_odvod r ω t).deriv
  refine ⟨a, fun t => ?_⟩
  rw [a, ((lega_odvod r ω t).const_mul (Complex.I * ω)).deriv]
  linear_combination ((ω : ℂ) ^ 2 * lega r ω t) * Complex.I_sq

/-- pomozno -/
theorem lega_norma (r ω t : ℝ) (hr : 0 ≤ r) : ‖lega r ω t‖ = r := by
  rw [lega, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hr]

/-- Planckova konstanta. -/
noncomputable def hK : ℝ := 6.626 * 10 ^ (-34 : ℤ)
/-- Hitrost svetlobe. -/
noncomputable def cK : ℝ := 3 * 10 ^ (8 : ℕ)
/-- Osnovni naboj (in elektronvolt v joulih). -/
noncomputable def e0K : ℝ := 1.602 * 10 ^ (-19 : ℤ)
/-- Masa elektrona. -/
noncomputable def meK : ℝ := 9.11 * 10 ^ (-31 : ℤ)
/-- Influenčna konstanta. -/
noncomputable def epsK : ℝ := 8.85 * 10 ^ (-12 : ℤ)
/-- Nanometer. -/
noncomputable def nm : ℝ := 10 ^ (-9 : ℤ)

/-- Foton: valovanje s frekvenco ν in valovno dolžino lam, energija W = hν, gibalna količina p; energijska enačba posebne relativnosti z maso 0. -/
structure Foton (h c ν lam W p : ℝ) : Prop where
  poz_c : 0 < c
  poz_h : 0 < h
  poz_lam : 0 < lam
  val : c = lam * ν
  obrok : W = h * ν
  poz_p : 0 ≤ p
  relativnost : W ^ 2 = p ^ 2 * c ^ 2 + (0 : ℝ) ^ 2 * c ^ 4

/-- pomozno -/
theorem foton {h c ν lam W p : ℝ} (f : Foton h c ν lam W p) : 0 < ν ∧ ν = c / lam ∧ W = h * c / lam ∧ W = p * c ∧ p = h / lam ∧ p = W / c := by
  obtain ⟨hc, hh, hl, e1, e2, hp, e3⟩ := f
  have hν : 0 < ν := by by_contra q; nlinarith
  have a : ν = c / lam := by rw [e1]; field_simp
  have hW : 0 < W := by rw [e2]; positivity
  have b : W = p * c := (sq_eq_sq₀ hW.le (by positivity)).1 (by rw [e3]; ring)
  have d : W = h * c / lam := by rw [e2, a]; ring
  have k : p = W / c := by rw [b]; field_simp
  exact ⟨hν, a, d, b, by rw [k, d]; field_simp, k⟩

/-- pomozno -/
theorem foton_je {h c lam : ℝ} (hh : 0 < h) (hc : 0 < c) (hl : 0 < lam) : Foton h c (c / lam) lam (h * c / lam) (h / lam) :=
  ⟨hc, hh, hl, by field_simp, by ring, by positivity, by field_simp; ring⟩

/-- Kinetične energije elektronov, ki jih iz kovine z izstopnim delom A izbije foton z energijo W: elektron porabi za izstop delo a ≥ A, preostanek je nenegativen. -/
def Izbiti (W A : ℝ) : Set ℝ := {K | 0 ≤ K ∧ ∃ a, A ≤ a ∧ K = W - a}

/-- pomozno -/
theorem izbiti_ima {W A : ℝ} : (Izbiti W A).Nonempty ↔ A ≤ W := by
  constructor
  · rintro ⟨K, h0, a, ha, e⟩; linarith
  · intro h; exact ⟨W - A, by linarith, A, le_rfl, rfl⟩

/-- pomozno -/
theorem najvecja {W A K : ℝ} : IsGreatest (Izbiti W A) K ↔ A ≤ W ∧ K = W - A := by
  constructor
  · intro h
    have hA := izbiti_ima.1 ⟨K, h.1⟩
    refine ⟨hA, le_antisymm ?_ (h.2 ⟨by linarith, A, le_rfl, rfl⟩)⟩
    obtain ⟨-, a, ha, e⟩ := h.1
    linarith
  · rintro ⟨h, rfl⟩
    refine ⟨⟨by linarith, A, le_rfl, rfl⟩, ?_⟩
    rintro K ⟨-, a, ha, e⟩
    linarith

/-- Zaporna napetost: najmanjša napetost U, ki ustavi vse izbite elektrone (K ≤ e₀U). -/
def Zaporna (e₀ W A U : ℝ) : Prop := IsLeast {U | ∀ K ∈ Izbiti W A, K ≤ e₀ * U} U

/-- pomozno -/
theorem zaporna {e₀ W A U : ℝ} (he : 0 < e₀) (h : A ≤ W) : Zaporna e₀ W A U ↔ e₀ * U = W - A := by
  have g : IsGreatest (Izbiti W A) (W - A) := najvecja.2 ⟨h, rfl⟩
  have s : {U | ∀ K ∈ Izbiti W A, K ≤ e₀ * U} = Ici ((W - A) / e₀) := by
    ext V
    rw [Set.mem_ofPred_eq, mem_Ici, div_le_iff₀ he, mul_comm V]
    exact ⟨fun q => q _ g.1, fun q K hK => (g.2 hK).trans q⟩
  rw [Zaporna, s]
  constructor
  · intro q
    rw [q.unique isLeast_Ici]; field_simp
  · intro q
    have : U = (W - A) / e₀ := by rw [← q]; field_simp
    rw [this]; exact isLeast_Ici

/-- Nerelativističen elektron (delec mase m), ki ga iz mirovanja pospeši napetost U: gibalna količina p = mv, kinetična energija p²/(2m) = e₀U, de Brogliejeva valovna dolžina h/p. -/
structure Val (h m e₀ U v p lam : ℝ) : Prop where
  poz_h : 0 < h
  poz_m : 0 < m
  poz_v : 0 < v
  gibalna : p = m * v
  delo : 1 / 2 * m * v ^ 2 = e₀ * U
  broglie : lam = h / p

/-- pomozno -/
theorem broglie {h m e₀ U v p lam : ℝ} (f : Val h m e₀ U v p lam) :
    p ^ 2 / (2 * m) = e₀ * U ∧ p = √(2 * m * (e₀ * U)) ∧ v = √(2 * (e₀ * U) / m) ∧ lam = h / (m * v) ∧ lam = h / √(2 * m * e₀ * U) := by
  obtain ⟨hh, hm, hv, e1, e2, e3⟩ := f
  have a : p = √(2 * m * (e₀ * U)) := by
    rw [← e2, show 2 * m * (1 / 2 * m * v ^ 2) = (m * v) ^ 2 by ring, Real.sqrt_sq (by positivity), e1]
  refine ⟨by rw [e1, ← e2]; field_simp, a, ?_, by rw [e3, e1], by rw [e3, a, mul_assoc (2 * m)]⟩
  rw [← e2, show 2 * (1 / 2 * m * v ^ 2) / m = v ^ 2 by field_simp, Real.sqrt_sq hv.le]

/-- pomozno -/
theorem val_je {h m e₀ U : ℝ} (hh : 0 < h) (hm : 0 < m) (he : 0 < e₀) (hU : 0 < U) :
    Val h m e₀ U (√(2 * (e₀ * U) / m)) (m * √(2 * (e₀ * U) / m)) (h / (m * √(2 * (e₀ * U) / m))) :=
  ⟨hh, hm, by positivity, rfl, by rw [Real.sq_sqrt (by positivity)]; field_simp, rfl⟩

/-- Bohrov model atoma z enim elektronom in jedrom z nabojem Z e₀: vrtilna količina nℏ, Coulombova sila je centripetalna. -/
structure Bohr (Z e₀ ε₀ m h : ℝ) (n : ℕ) (r v : ℝ) : Prop where
  poz_r : 0 < r
  poz_v : 0 < v
  vrtilna : m * v * r = n * (h / (2 * π))
  sila : Z * e₀ ^ 2 / (4 * π * ε₀ * r ^ 2) = m * v ^ 2 / r

/-- pomozno -/
theorem bohr {Z e₀ ε₀ m h : ℝ} {n : ℕ} {r v : ℝ} (hZ : 0 < Z) (he : 0 < e₀) (hε : 0 < ε₀) (hm : 0 < m) (b : Bohr Z e₀ ε₀ m h n r v) :
    r = 4 * π * ε₀ * (h / (2 * π)) ^ 2 / (Z * m * e₀ ^ 2) * n ^ 2 ∧ 1 / 2 * m * v ^ 2 = Z * e₀ ^ 2 / (8 * π * ε₀ * r) ∧
      1 / 2 * m * v ^ 2 + -(Z * e₀ ^ 2 / (4 * π * ε₀ * r)) = -(Z * e₀ ^ 2 / (8 * π * ε₀ * r)) ∧
      1 / 2 * m * v ^ 2 + -(Z * e₀ ^ 2 / (4 * π * ε₀ * r)) = -(Z ^ 2 * (m * e₀ ^ 4 / (8 * ε₀ ^ 2 * h ^ 2)) * (1 / n ^ 2)) := by
  obtain ⟨hr, hv, e1, e2⟩ := b
  have hp := pi_pos
  have hn : (n : ℝ) * (h / (2 * π)) ≠ 0 := by rw [← e1]; positivity
  have hn0 : (n : ℝ) ≠ 0 := left_ne_zero_of_mul hn
  have hh0 : h ≠ 0 := by rintro rfl; simp at hn
  have a : Z * e₀ ^ 2 = 4 * π * ε₀ * (m * v ^ 2 * r) := by field_simp at e2; linarith
  have er : r = 4 * π * ε₀ * (h / (2 * π)) ^ 2 / (Z * m * e₀ ^ 2) * n ^ 2 := by
    have : 4 * π * ε₀ * (h / (2 * π)) ^ 2 / (Z * m * e₀ ^ 2) * n ^ 2 = 4 * π * ε₀ * (n * (h / (2 * π))) ^ 2 / (m * (Z * e₀ ^ 2)) := by ring
    rw [this, ← e1, a]; field_simp
  have k : 1 / 2 * m * v ^ 2 = Z * e₀ ^ 2 / (8 * π * ε₀ * r) := by rw [a]; field_simp; norm_num
  have w : 1 / 2 * m * v ^ 2 + -(Z * e₀ ^ 2 / (4 * π * ε₀ * r)) = -(Z * e₀ ^ 2 / (8 * π * ε₀ * r)) := by rw [k]; field_simp; norm_num
  refine ⟨er, k, w, ?_⟩
  rw [w, er]; field_simp; norm_num

/-- Tiri obstajajo za vsak n ≥ 1.
pomozno -/
theorem bohr_je {Z e₀ ε₀ m h : ℝ} (n : ℕ) (hZ : 0 < Z) (he : 0 < e₀) (hε : 0 < ε₀) (hm : 0 < m) (hh : 0 < h) (hn : 0 < n) :
    Bohr Z e₀ ε₀ m h n (4 * π * ε₀ * (h / (2 * π)) ^ 2 / (Z * m * e₀ ^ 2) * n ^ 2) (Z * e₀ ^ 2 / (4 * π * ε₀ * (n * (h / (2 * π))))) := by
  have hp := pi_pos
  have : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨by positivity, by positivity, by field_simp, by field_simp⟩

/-- pomozno -/
theorem konst : 0 < hK ∧ 0 < cK ∧ 0 < e0K ∧ 0 < meK ∧ 0 < epsK := by unfold hK cK e0K meK epsK; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> positivity

/-- Energija n-tega nivoja vodikovega atoma v eV. -/
noncomputable def Nivo (n : ℕ) : ℝ := -13.6 / n ^ 2

/-- Izsevana črta: pri prehodu z nivoja m na nižji nivo n odnese foton z valovno dolžino lam (v nm, hc = 1240 eV nm) razliko energij nivojev. -/
def Crta (m n : ℕ) (lam : ℝ) : Prop := 0 < n ∧ n < m ∧ Nivo m = Nivo n + 1240 / lam

/-- pomozno -/
theorem nivo_raste {n m : ℕ} (hn : 0 < n) (h : n < m) : Nivo n < Nivo m := by
  have a : (0 : ℝ) < n := by exact_mod_cast hn
  have b : (n : ℝ) < m := by exact_mod_cast h
  unfold Nivo
  rw [neg_div, neg_div, neg_lt_neg_iff]
  exact div_lt_div_of_pos_left (by norm_num) (by positivity) (by gcongr)

/-- pomozno -/
theorem crta {m n : ℕ} {lam : ℝ} : Crta m n lam ↔ 0 < n ∧ n < m ∧ lam = 1240 / (Nivo m - Nivo n) := by
  constructor
  · rintro ⟨a, b, e⟩
    have := nivo_raste a b
    refine ⟨a, b, ?_⟩
    rw [e, add_sub_cancel_left, div_div_cancel₀ (by norm_num)]
  · rintro ⟨a, b, rfl⟩
    refine ⟨a, b, ?_⟩
    rw [div_div_cancel₀ (by norm_num)]; ring

/-! ## Razlaga: foton -/

/-- UV-B s 300 nm in infrardeča svetloba z 10 μm.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#uv-foton
besedilo: »Njena frekvenca je $\nu = c/\lambda = 3{,}00 \cdot 10^8/3{,}00 \cdot 10^{-7}\,\mathrm{Hz} = 1{,}00 \cdot 10^{15}\,\mathrm{Hz}$, en obrok energije pa je zmnožek frekvence in Planckove konstante $h$ (natančneje jo vpeljemo spodaj): $h\nu = 6{,}626 \cdot 10^{-34} \cdot 1{,}00 \cdot 10^{15}\,\mathrm{J} \approx 6{,}6 \cdot 10^{-19}\,\mathrm{J} \approx 4{,}1\,\mathrm{eV}$. To je dovolj za prekinitev ali preureditev kemijske vezi v DNK. Infrardeče sevanje radiatorja ima valovno dolžino okoli $10\,\mu\mathrm{m}$, njegov obrok je zato več kot tridesetkrat manjši, okoli $0{,}12\,\mathrm{eV}$, in molekule le segreje. Iz tega primera sledi splošno pravilo.« -/
theorem uv_foton (ν ν' W W' p p' : ℝ) (f : Foton hK cK ν (300 * nm) W p) (f' : Foton hK cK ν' (10 * 10 ^ (-6 : ℤ)) W' p') :
    ν = 3 * 10 ^ (8 : ℕ) / (3 * 10 ^ (-7 : ℤ)) ∧ ν = 1 * 10 ^ (15 : ℕ) ∧ W = 6.626 * 10 ^ (-34 : ℤ) * (1 * 10 ^ (15 : ℕ)) ∧
      |W - 6.6 * 10 ^ (-19 : ℤ)| < 0.05 * 10 ^ (-19 : ℤ) ∧ |W / e0K - 4.1| < 0.05 ∧ 30 * W' < W ∧ |W' / e0K - 0.12| < 0.005 := by
  obtain ⟨-, a, b, -⟩ := foton f
  obtain ⟨-, a', b', -⟩ := foton f'
  rw [a, b, b']
  unfold hK cK e0K nm
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (try rw [abs_lt]) <;> norm_num

example := uv_foton _ _ _ _ _ _ (foton_je konst.1 konst.2.1 (by unfold nm; norm_num)) (foton_je konst.1 konst.2.1 (by norm_num))

/-- Energija fotona iz W = hν in c = λν.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#foton-energija
besedilo: »Svetloba s frekvenco $\nu$ izmenjuje energijo s snovjo v obrokih, **fotonih**, z energijo  $$W_f = h\nu = \frac{hc}{\lambda},$$« -/
theorem foton_energija (h c ν lam W p : ℝ) (f : Foton h c ν lam W p) : W = h * ν ∧ h * ν = h * c / lam :=
  ⟨f.obrok, by rw [← f.obrok]; exact (foton f).2.2.1⟩

example := foton_energija _ _ _ _ _ _ (foton_je (h := 2) (c := 3) (lam := 5) (by norm_num) (by norm_num) (by norm_num))

/-- Obrazec, zapisan z valovno dolžino: v sorazmerju 1/λ, krajša valovna dolžina ima večjo energijo.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#foton-obrazec
besedilo: »$$W_f = h\nu = \frac{hc}{\lambda},$$« -/
theorem foton_obrazec (h c ν lam W p ν' lam' W' p' : ℝ) (f : Foton h c ν lam W p) (f' : Foton h c ν' lam' W' p') :
    W = h * ν ∧ W = h * c / lam ∧ (lam < lam' ↔ W' < W) := by
  have b := (foton f).2.2.1
  have hl := f.poz_lam; have hl' := f'.poz_lam
  have hk := mul_pos f.poz_h f.poz_c
  refine ⟨f.obrok, b, ?_⟩
  rw [b, (foton f').2.2.1, div_lt_div_iff_of_pos_left hk hl' hl]

example := foton_obrazec _ _ _ _ _ _ _ _ _ _ (foton_je (h := 2) (c := 3) (lam := 5) (by norm_num) (by norm_num) (by norm_num)) (foton_je (lam := 7) (by norm_num) (by norm_num) (by norm_num))

/-- Foton nima mase (v energijski enačbi je m = 0), gibalna količina pa je h/λ = W/c.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#foton-gibalna
besedilo: »Foton nima mase, ima pa gibalno količino« -/
theorem foton_gibalna (h c ν lam W p : ℝ) (f : Foton h c ν lam W p) : W ^ 2 = p ^ 2 * c ^ 2 ∧ p = h / lam ∧ h / lam = W / c ∧ 0 < p := by
  obtain ⟨hν, -, -, b, d, e⟩ := foton f
  have := f.poz_h; have := f.poz_lam
  exact ⟨by rw [b]; ring, d, by rw [← d, e], by rw [d]; positivity⟩

example := foton_gibalna _ _ _ _ _ _ (foton_je (h := 2) (c := 3) (lam := 5) (by norm_num) (by norm_num) (by norm_num))

/-- Obrazec za gibalno količino.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#gibalna-obrazec
besedilo: »$$p = \frac{h}{\lambda} = \frac{W_f}{c}.$$« -/
theorem gibalna_obrazec (h c ν lam W p : ℝ) (f : Foton h c ν lam W p) : p = h / lam ∧ p = W / c := ⟨(foton f).2.2.2.2.1, (foton f).2.2.2.2.2⟩

example := gibalna_obrazec _ _ _ _ _ _ (foton_je (h := 2) (c := 3) (lam := 5) (by norm_num) (by norm_num) (by norm_num))

/-- Izpeljava: za delec brez mase (in le zanj) je W = pc.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#gibalna-izpeljava
besedilo: »*Izpeljava:* po posebni teoriji relativnosti velja za vsak delec $W^2 = p^2c^2 + m^2c^4$; za delec brez mase je $W = pc$, zato $p = h\nu/c = h/\lambda$.« -/
theorem gibalna_izpeljava (h c ν lam W p m : ℝ) (hc : 0 < c) (hl : 0 < lam) (hW : 0 ≤ W) (hp : 0 ≤ p) (e : W ^ 2 = p ^ 2 * c ^ 2 + m ^ 2 * c ^ 4) (h1 : W = h * ν)
    (h2 : c = lam * ν) : (m = 0 ↔ W = p * c) ∧ (m = 0 → p = h * ν / c ∧ h * ν / c = h / lam) := by
  have a : m = 0 ↔ W = p * c := by
    rw [← sq_eq_sq₀ hW (by positivity), e]
    constructor
    · rintro rfl; ring
    · intro q
      have : m ^ 2 * c ^ 4 = 0 := by linarith
      exact pow_eq_zero_iff (two_ne_zero) |>.1 ((mul_eq_zero.1 this).resolve_right (by positivity))
  refine ⟨a, fun q => ⟨?_, ?_⟩⟩
  · rw [← h1, a.1 q]; field_simp
  · rw [div_eq_div_iff hc.ne' hl.ne', h2]; ring

example := gibalna_izpeljava 2 3 1 3 2 (2 / 3) 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- hc v elektronvoltih in nanometrih, energija fotona (lam v nm) in meji vidne svetlobe; svetlobni tok z močjo P prinese v času t energijo Pt = N W.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#hc-1240
besedilo: »Priročno je računati v elektronvoltih: $hc \approx 1240\,\mathrm{eV\,nm}$, zato ima foton z valovno dolžino $\lambda$ (v nanometrih) energijo $W_f \approx 1240/\lambda\,\mathrm{eV}$. Vidna svetloba ($400$ do $700\,\mathrm{nm}$) ima fotone z energijo od približno $3{,}1$ do $1{,}8\,\mathrm{eV}$, kar je ravno reda energije kemijskih vezi in elektronskih prehodov v molekulah. Svetlobni tok z močjo $P$ prinese v sekundi $P/W_f$ fotonov.« -/
theorem hc_1240 : |hK * cK / e0K / nm - 1240| < 5 ∧
    (∀ ν lam W p, 0 < lam → Foton hK cK ν (lam * nm) W p → |W / e0K - 1240 / lam| < 1 / lam) ∧ |(1240 : ℝ) / 400 - 3.1| < 0.05 ∧ |(1240 : ℝ) / 700 - 1.8| < 0.05 ∧
    ∀ P W N t : ℝ, 0 < W → 0 < t → N * W = P * t → N / t = P / W := by
  have k : hK * cK / e0K / nm = 1240 + 66 / 80.1 := by unfold hK cK e0K nm; norm_num
  refine ⟨by rw [k, abs_lt]; norm_num, fun ν lam W p hl f => ?_, by norm_num, by rw [abs_lt]; norm_num, fun P W N t hW ht e => ?_⟩
  · have e : W / e0K = (hK * cK / e0K / nm) / lam := by rw [(foton f).2.2.1]; ring
    rw [e, k, ← sub_div, abs_div, abs_of_pos hl, div_lt_div_iff_of_pos_right hl, abs_lt]; norm_num
  · rw [div_eq_div_iff ht.ne' hW.ne', e]

example := hc_1240.2.1 _ 500 _ _ (by norm_num) (foton_je konst.1 konst.2.1 (by unfold nm; norm_num))
example := hc_1240.2.2.2.2 6 2 3 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga: fotoefekt -/

/-- Einsteinova enačba: največja kinetična energija izbitih elektronov.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#einstein
besedilo: »$$W_{k,\max} = h\nu - A_i.$$« -/
theorem einstein (h ν A K : ℝ) : IsGreatest (Izbiti (h * ν) A) K ↔ A ≤ h * ν ∧ K = h * ν - A := najvecja

/-- Mejna frekvenca in mejna valovna dolžina.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#mejna-frekvenca
besedilo: »Ker kinetična energija ne more biti negativna, fotoefekt nastopi natanko tedaj, ko je $h\nu \ge A_i$, torej nad **mejno frekvenco** $\nu_0 = A_i/h$ ali pod mejno valovno dolžino $\lambda_0 = hc/A_i$« -/
theorem mejna_frekvenca (h c ν lam W p A : ℝ) (hA : 0 < A) (f : Foton h c ν lam W p) :
    ((Izbiti (h * ν) A).Nonempty ↔ A ≤ h * ν) ∧ ((Izbiti (h * ν) A).Nonempty ↔ A / h ≤ ν) ∧ ((Izbiti (h * ν) A).Nonempty ↔ lam ≤ h * c / A) := by
  have hl := f.poz_lam
  refine ⟨izbiti_ima, by rw [izbiti_ima, div_le_iff₀' f.poz_h], ?_⟩
  rw [izbiti_ima, ← f.obrok, (foton f).2.2.1, le_div_iff₀ hl, le_div_iff₀ hA, mul_comm]

example := mejna_frekvenca _ _ _ _ _ _ 1 (by norm_num) (foton_je (h := 2) (c := 3) (lam := 5) (by norm_num) (by norm_num) (by norm_num))

/-- Zaporna napetost: e₀U_z je največja kinetična energija; U_z(ν) je premica z naklonom h/e₀ in odsekom −A/e₀.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#zaporna-napetost
besedilo: »to je napetost, pri kateri tudi najhitrejši elektroni ne dosežejo nasprotne elektrode, $e_0U_z = W_{k,\max}$. Iz Einsteinove enačbe sledi $U_z = (h/e_0)\,\nu - A_i/e_0$: graf $U_z$ v odvisnosti od $\nu$ je premica z naklonom $h/e_0$, ki seka navpično os pri $-A_i/e_0$« -/
theorem zaporna_napetost (h e₀ ν A U K : ℝ) (he : 0 < e₀) (hA : A ≤ h * ν) (hU : Zaporna e₀ (h * ν) A U) (hK : IsGreatest (Izbiti (h * ν) A) K) :
    e₀ * U = K ∧ U = h / e₀ * ν - A / e₀ ∧ (∀ x, HasDerivAt (fun x => h / e₀ * x - A / e₀) (h / e₀) x) ∧ h / e₀ * 0 - A / e₀ = -A / e₀ := by
  have a := (zaporna he hA).1 hU
  refine ⟨by rw [a, (najvecja.1 hK).2], ?_, fun x => ?_, by ring⟩
  · field_simp; linarith
  · simpa using ((hasDerivAt_id' x).const_mul (h / e₀)).sub_const (A / e₀)

example := zaporna_napetost 2 1 3 1 5 5 (by norm_num) (by norm_num) ((zaporna (by norm_num) (by norm_num)).2 (by norm_num)) (najvecja.2 (by norm_num))

/-! ## Razlaga: delci kot valovi -/

/-- De Brogliejeva valovna dolžina delca z gibalno količino p = mv.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#broglie
besedilo: »$$\lambda = \frac{h}{p} = \frac{h}{mv}.$$« -/
theorem broglie_obrazec (h m e₀ U v p lam : ℝ) (f : Val h m e₀ U v p lam) : lam = h / p ∧ h / p = h / (m * v) := ⟨f.broglie, by rw [f.gibalna]⟩

example := broglie_obrazec _ _ _ _ _ _ _ (val_je (h := 1) (m := 2) (e₀ := 3) (U := 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Mirovna energija elektrona v keV, s c = 2,998·10⁸ m/s; relativistično je p² = 2mW(1 + W/(2mc²)), zato je pri W ≪ mc² (popravek ε) p² med 2mW in 2mW(1 + ε); nerelativistično p = √(2mW), W = e₀U.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#gibalna-iz-energije
besedilo: »Za nerelativističen delec ($W_k \ll mc^2$, za elektron $mc^2 = 511\,\mathrm{keV}$) s kinetično energijo $W_k$ je $W_k = p^2/(2m)$, torej $p = \sqrt{2mW_k}$. Elektron, ki ga pospešimo iz mirovanja z napetostjo $U$, dobi od polja delo $e_0U$, zato $W_k = e_0U$ in« -/
theorem gibalna_iz_energije : |meK * (2.998 * 10 ^ 8) ^ 2 / e0K / 1000 - 511| < 0.5 ∧
    (∀ m c p W ε : ℝ, 0 < m → 0 < c → 0 < W → W ≤ 2 * ε * (m * c ^ 2) → (W + m * c ^ 2) ^ 2 = p ^ 2 * c ^ 2 + m ^ 2 * c ^ 4 → 2 * m * W < p ^ 2 ∧ p ^ 2 ≤ 2 * m * W * (1 + ε)) ∧
    ∀ h m e₀ U v p lam : ℝ, Val h m e₀ U v p lam → 1 / 2 * m * v ^ 2 = p ^ 2 / (2 * m) ∧ p = √(2 * m * (1 / 2 * m * v ^ 2)) ∧ 1 / 2 * m * v ^ 2 = e₀ * U := by
  refine ⟨by unfold meK e0K; rw [abs_lt]; norm_num, fun m c p W ε hm hc hW hε e => ?_, fun h m e₀ U v p lam f => ?_⟩
  · have k : p ^ 2 * c ^ 2 = 2 * m * W * c ^ 2 + W ^ 2 := by linear_combination -e
    have hc2 : 0 < c ^ 2 := by positivity
    constructor
    · refine lt_of_mul_lt_mul_right (a := c ^ 2) ?_ hc2.le
      rw [k]; nlinarith
    · refine le_of_mul_le_mul_right (a := c ^ 2) ?_ hc2
      rw [k]; nlinarith
  · have := broglie f
    rw [f.delo]; exact ⟨this.1.symm, this.2.1, rfl⟩

example := gibalna_iz_energije.2.1 1 1 (√3) 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [Real.sq_sqrt (by norm_num)]; norm_num)
example := gibalna_iz_energije.2.2 _ _ _ _ _ _ _ (val_je (h := 1) (m := 2) (e₀ := 3) (U := 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- pomozno -/
theorem kor_me : |√(2 * meK * e0K) - 5.4026 * 10 ^ (-25 : ℤ)| < 0.0001 * 10 ^ (-25 : ℤ) := by
  unfold meK e0K; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Konstanta 1,23 nm.
pomozno -/
theorem broglie_konst : |hK / √(2 * meK * e0K) / nm - 1.2264| < 0.0001 := by
  have b := abs_lt.1 kor_me
  have p : 0 < √(2 * meK * e0K) := by have := konst; have := this.2.2.1; have := konst.2.2.2.1; positivity
  generalize √(2 * meK * e0K) = x at *
  unfold hK nm
  rw [abs_lt, div_div, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
  norm_num at *; constructor <;> linarith

/-- pomozno -/
theorem broglie_e {U v p lam : ℝ} (f : Val hK meK e0K U v p lam) : lam / nm = hK / √(2 * meK * e0K) / nm / √U := by
  have := konst.2.2.1; have := konst.2.2.2.1
  rw [(broglie f).2.2.2.2, Real.sqrt_mul (by positivity)]; ring

/-- Valovna dolžina elektrona pri napetosti U (v voltih); odstopanje je manjše od pol enote zadnjega mesta števila 1,23.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#broglie-napetost
besedilo: »$$\lambda = \frac{h}{\sqrt{2m_ee_0U}} \approx \frac{1{,}23\,\mathrm{nm}}{\sqrt{U/\mathrm{V}}}.$$« -/
theorem broglie_napetost (U v p lam : ℝ) (hU : 0 < U) (f : Val hK meK e0K U v p lam) : lam = hK / √(2 * meK * e0K * U) ∧ |lam / nm - 1.23 / √U| < 0.005 / √U := by
  have b := abs_lt.1 broglie_konst
  have s : 0 < √U := Real.sqrt_pos.2 hU
  refine ⟨(broglie f).2.2.2.2, ?_⟩
  rw [broglie_e f, ← sub_div, abs_div, abs_of_pos s, div_lt_div_iff_of_pos_right s, abs_lt]
  constructor <;> linarith

example := broglie_napetost 100 _ _ _ (by norm_num) (val_je konst.1 konst.2.2.2.1 konst.2.2.1 (by norm_num))

/-- Elektron pri 100 V.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#broglie-sto
besedilo: »Pri $U = 100\,\mathrm{V}$ je $\lambda \approx 0{,}12\,\mathrm{nm}$« -/
theorem broglie_sto (v p lam : ℝ) (f : Val hK meK e0K 100 v p lam) : |lam / nm - 0.12| < 0.005 := by
  have b := abs_lt.1 broglie_konst
  rw [broglie_e f, show (100 : ℝ) = 10 ^ 2 by norm_num, Real.sqrt_sq (by norm_num), abs_lt]
  constructor <;> linarith

example := broglie_sto _ _ _ (val_je konst.1 konst.2.2.2.1 konst.2.2.1 (by norm_num))

/-- Elektron (masa m) in proton (masa 1836 m) z enako kinetično energijo W.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#proton-elektron
besedilo: »Elektron. Pri enaki kinetični energiji je $p = \sqrt{2mW_k}$ manjša pri manjši masi, $\lambda = h/p$ pa zato daljša. Proton je okoli $1836$-krat težji, zato je njegova valovna dolžina okoli $\sqrt{1836} \approx 43$-krat krajša.« -/
theorem proton_elektron (h m W : ℝ) (hh : 0 < h) (hm : 0 < m) (hW : 0 < W) :
    (∀ a b : ℝ, 0 < a → a < b → √(2 * a * W) < √(2 * b * W) ∧ h / √(2 * b * W) < h / √(2 * a * W)) ∧ h / √(2 * m * W) = √1836 * (h / √(2 * (1836 * m) * W)) ∧ |√1836 - 43| < 0.5 := by
  refine ⟨fun a b ha hab => ?_, ?_, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  · have : √(2 * a * W) < √(2 * b * W) := Real.sqrt_lt_sqrt (by positivity) (by nlinarith)
    exact ⟨this, div_lt_div_of_pos_left hh (by positivity) this⟩
  · rw [show 2 * (1836 * m) * W = 1836 * (2 * m * W) by ring, Real.sqrt_mul (show (0 : ℝ) ≤ 1836 by norm_num)]
    have a : 0 < √1836 := by positivity
    have b : 0 < √(2 * m * W) := by positivity
    generalize √1836 = x at *
    generalize √(2 * m * W) = y at *
    field_simp

example := (proton_elektron 1 2 3 (by norm_num) (by norm_num) (by norm_num)).1 1 2 (by norm_num) (by norm_num)

/-! ## Razlaga: nivoji -/

/-- Ohranitev energije: atom z energijo Wm preide v stanje Wn in odda foton; frekvenca je pozitivna natanko pri prehodu na nižji nivo.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#bohrov-pogoj
besedilo: »Ko elektron preide z višjega nivoja $W_m$ na nižji $W_n$, atom izseva foton z energijo« -/
theorem bohrov_pogoj (Wm Wn h ν : ℝ) (hh : 0 < h) (e : Wm = Wn + h * ν) : h * ν = Wm - Wn ∧ (0 < ν ↔ Wn < Wm) := by
  refine ⟨by linarith, ?_⟩
  rw [← mul_pos_iff_of_pos_left hh]; constructor <;> intro <;> linarith

example := bohrov_pogoj 5 3 1 2 (by norm_num) (by norm_num)

/-- Frekvenca in valovna dolžina črte sta z nivojema natanko določeni, zato je spekter črtast.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#bohrov-obrazec
besedilo: »$$h\nu = W_m - W_n.$$« -/
theorem bohrov_obrazec (h c ν lam W p Wm Wn : ℝ) (f : Foton h c ν lam W p) (e : Wm = Wn + W) : h * ν = Wm - Wn ∧ ν = (Wm - Wn) / h ∧ lam = h * c / (Wm - Wn) := by
  have hh := f.poz_h; have hl := f.poz_lam; have hc := f.poz_c
  have a : h * ν = Wm - Wn := by rw [← f.obrok]; linarith
  refine ⟨a, by rw [← a]; field_simp, ?_⟩
  rw [← a, ← f.obrok, (foton f).2.2.1]; field_simp

example := bohrov_obrazec _ _ _ _ _ _ (2 * 3 / 5) 0 (foton_je (h := 2) (c := 3) (lam := 5) (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- pomozno -/
theorem ryd : |meK * e0K ^ 4 / (8 * epsK ^ 2 * hK ^ 2) - 2.18 * 10 ^ (-18 : ℤ)| < 0.002 * 10 ^ (-18 : ℤ) := by
  unfold meK e0K epsK hK; rw [abs_lt]; norm_num

/-- pomozno -/
theorem ryd_ev : |meK * e0K ^ 4 / (8 * epsK ^ 2 * hK ^ 2) / e0K - 13.6| < 0.02 := by
  unfold meK e0K epsK hK; rw [abs_lt]; norm_num

/-- Energija n-tega Bohrovega tira vodika (Z = 1) s konstantami lekcije, v eV: številski faktor je 13,6 na tri mesta.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#vodik-nivoji
besedilo: »$$W_n = -\frac{13{,}6\,\mathrm{eV}}{n^2}, \qquad n = 1, 2, 3, \dots$$« -/
theorem vodik_nivoji (n : ℕ) (r v : ℝ) (hn : 0 < n) (b : Bohr 1 e0K epsK meK hK n r v) :
    |(1 / 2 * meK * v ^ 2 + -(1 * e0K ^ 2 / (4 * π * epsK * r))) / e0K - Nivo n| < 0.05 / (n : ℝ) ^ 2 := by
  have h0 : (0 : ℝ) < n := by exact_mod_cast hn
  rw [(bohr one_pos konst.2.2.1 konst.2.2.2.2 konst.2.2.2.1 b).2.2.2]
  have k := abs_lt.1 ryd_ev
  generalize hR : meK * e0K ^ 4 / (8 * epsK ^ 2 * hK ^ 2) = R at *
  rw [Nivo, show -(1 ^ 2 * R * (1 / (n : ℝ) ^ 2)) / e0K - -13.6 / (n : ℝ) ^ 2 = (13.6 - R / e0K) / (n : ℝ) ^ 2 by ring, abs_div, abs_of_pos (show (0 : ℝ) < n ^ 2 by positivity),
    div_lt_div_iff_of_pos_right (by positivity), abs_lt]
  constructor <;> linarith

example := vodik_nivoji 2 _ _ (by norm_num) (bohr_je 2 (by norm_num) konst.2.2.1 konst.2.2.2.2 konst.2.2.2.1 konst.1 (by norm_num))

/-- Ion z jedrom Z in enim elektronom: energija istega nivoja je Z²-kratnik vodikove; najnižji nivo je n = 1, do proste (mirujoče, energija 0) lege manjka 13,6 eV.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#ioni
besedilo: »Pri ionih z enim elektronom (npr. $\mathrm{He^+}$) in vrstnim številom $Z$ je energija nivojev $Z^2$-krat večja po absolutni vrednosti. Nivo $n = 1$ je **osnovno stanje**; energija $13{,}6\,\mathrm{eV}$ je **ionizacijska energija** vodika iz osnovnega stanja. Valovne dolžine črt podaja Rydbergova formula« -/
theorem ioni (Z e₀ ε₀ m h : ℝ) (n : ℕ) (r v r' v' : ℝ) (hZ : 0 < Z) (he : 0 < e₀) (hε : 0 < ε₀) (hm : 0 < m) (b : Bohr 1 e₀ ε₀ m h n r v) (b' : Bohr Z e₀ ε₀ m h n r' v') :
    |1 / 2 * m * v' ^ 2 + -(Z * e₀ ^ 2 / (4 * π * ε₀ * r'))| = Z ^ 2 * |1 / 2 * m * v ^ 2 + -(1 * e₀ ^ 2 / (4 * π * ε₀ * r))| ∧
      (∀ k : ℕ, 1 < k → Nivo 1 < Nivo k) ∧ Tendsto Nivo atTop (𝓝 0) ∧ 0 - Nivo 1 = 13.6 := by
  refine ⟨?_, fun k hk => nivo_raste one_pos hk, ?_, by norm_num [Nivo]⟩
  · rw [(bohr hZ he hε hm b').2.2.2, (bohr one_pos he hε hm b).2.2.2, ← abs_of_nonneg (sq_nonneg Z), ← abs_mul, abs_of_nonneg (sq_nonneg Z)]
    congr 1; ring
  · exact Tendsto.div_atTop tendsto_const_nhds ((tendsto_pow_atTop two_ne_zero).comp tendsto_natCast_atTop_atTop)

example := ioni 2 1 1 1 1 3 _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (bohr_je 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
  (bohr_je 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Rydbergova formula iz razlike nivojev; konstanta 13,6/1240 nm⁻¹ v m⁻¹.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#rydberg
besedilo: »$$\frac{1}{\lambda} = R_\infty\left(\frac{1}{n^2} - \frac{1}{m^2}\right), \qquad R_\infty = 1{,}097 \cdot 10^7\,\mathrm{m^{-1}}, \qquad m > n.$$« -/
theorem rydberg (m n : ℕ) (lam : ℝ) (h : Crta m n lam) : n < m ∧ 1 / lam = 13.6 / 1240 * (1 / n ^ 2 - 1 / m ^ 2) ∧ |(13.6 / 1240 / nm : ℝ) - 1.097 * 10 ^ (7 : ℕ)| < 0.0005 * 10 ^ (7 : ℕ) := by
  refine ⟨h.2.1, ?_, by unfold nm; rw [abs_lt]; norm_num⟩
  have := h.2.2
  unfold Nivo at this
  have e : 1240 / lam = 13.6 / n ^ 2 - 13.6 / m ^ 2 := by rw [neg_div, neg_div] at this; linarith
  rw [show 1 / lam = 1240 / lam / 1240 by ring, e]; ring

example := rydberg 3 2 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Izpeljava s splošnim hc (energije v eV).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#rydberg-izpeljava
besedilo: »*Izpeljava:* iz $hc/\lambda = W_m - W_n = 13{,}6\,\mathrm{eV}\,(1/n^2 - 1/m^2)$ sledi $R_\infty = 13{,}6\,\mathrm{eV}/(hc) = 13{,}6/1240\,\mathrm{nm^{-1}} \approx 1{,}097 \cdot 10^{-2}\,\mathrm{nm^{-1}}$.« -/
theorem rydberg_izpeljava (hc lam : ℝ) (m n : ℕ) (h0 : 0 < hc) (h : hc / lam = Nivo m - Nivo n) :
    Nivo m - Nivo n = 13.6 * (1 / n ^ 2 - 1 / m ^ 2) ∧ 1 / lam = 13.6 / hc * (1 / n ^ 2 - 1 / m ^ 2) ∧ |(13.6 / 1240 : ℝ) - 1.097 * 10 ^ (-2 : ℤ)| < 0.0005 * 10 ^ (-2 : ℤ) := by
  have a : Nivo m - Nivo n = 13.6 * (1 / n ^ 2 - 1 / m ^ 2) := by unfold Nivo; ring
  refine ⟨a, ?_, by rw [abs_lt]; norm_num⟩
  rw [show 1 / lam = hc / lam / hc by field_simp, h, a]; ring

example := rydberg_izpeljava 1240 (1240 / (Nivo 3 - Nivo 2)) 3 2 (by norm_num) (by rw [div_div_cancel₀ (by norm_num)])

/-- Meje serije na nivo n: energije so med razliko do naslednjega nivoja in |Wₙ|.
pomozno -/
theorem serija {m n : ℕ} (h : n < m) (hn : 0 < n) : Nivo (n + 1) - Nivo n ≤ Nivo m - Nivo n ∧ Nivo m - Nivo n < 13.6 / n ^ 2 := by
  have hm : (0 : ℝ) < m := by exact_mod_cast (hn.trans h)
  constructor
  · rcases (Nat.succ_le_of_lt h).eq_or_lt with e | e
    · rw [← e]
    · have := nivo_raste (Nat.succ_pos n) e; linarith
  · unfold Nivo
    have : 0 < 13.6 / (m : ℝ) ^ 2 := by positivity
    rw [neg_div, neg_div]; linarith

/-- Lymanova serija je ultravijolična (pod 400 nm), štiri Balmerjeve črte so vidne, Paschenova serija je infrardeča (nad 700 nm).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#serije
besedilo: »Prehodi na $n = 1$ tvorijo **Lymanovo serijo** (ultravijolično), na $n = 2$ **Balmerjevo** (vidno: rdeča črta $656\,\mathrm{nm}$, modrozelena $486\,\mathrm{nm}$, vijolični $434$ in $410\,\mathrm{nm}$), na $n = 3$ **Paschenovo** (infrardečo).« -/
theorem serije : (∀ m lam, Crta m 1 lam → 0 < lam ∧ lam < 400) ∧ (∀ lam, Crta 3 2 lam → |lam - 656| < 0.5) ∧ (∀ lam, Crta 4 2 lam → |lam - 486| < 0.5) ∧
    (∀ lam, Crta 5 2 lam → |lam - 434| < 0.5) ∧ (∀ lam, Crta 6 2 lam → |lam - 410| < 0.5) ∧ ∀ m lam, Crta m 3 lam → 700 < lam := by
  refine ⟨fun m lam h => ?_, fun lam h => ?_, fun lam h => ?_, fun lam h => ?_, fun lam h => ?_, fun m lam h => ?_⟩
  · obtain ⟨-, a, rfl⟩ := crta.1 h
    have := (serija a one_pos).1
    norm_num [Nivo] at this
    have q : 10 < Nivo m - Nivo 1 := by norm_num [Nivo]; linarith
    refine ⟨by positivity, ?_⟩
    rw [div_lt_iff₀ (by linarith)]; linarith
  · obtain ⟨-, -, rfl⟩ := crta.1 h; rw [abs_lt]; norm_num [Nivo]
  · obtain ⟨-, -, rfl⟩ := crta.1 h; rw [abs_lt]; norm_num [Nivo]
  · obtain ⟨-, -, rfl⟩ := crta.1 h; rw [abs_lt]; norm_num [Nivo]
  · obtain ⟨-, -, rfl⟩ := crta.1 h; rw [abs_lt]; norm_num [Nivo]
  · obtain ⟨-, a, rfl⟩ := crta.1 h
    have := (serija a (by norm_num)).2
    have q := nivo_raste (by norm_num) a
    rw [lt_div_iff₀ (by linarith)]; norm_num at *; linarith

example := serije.1 2 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)
example := serije.2.2.2.2.2 4 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Prvi postulat je enakovreden temu, da gre na obseg tira n de Brogliejevih valovnih dolžin h/(mv).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#stojece-valovanje
besedilo: »vrtilna količina $m_evr = n\hbar$ ($\hbar = h/2\pi$; enakovredno: na obseg gre $n$ de Brogliejevih valovnih dolžin« -/
theorem stojece_valovanje (m v r h : ℝ) (n : ℕ) (hm : 0 < m) (hv : 0 < v) : m * v * r = n * (h / (2 * π)) ↔ 2 * π * r = n * (h / (m * v)) := by
  have := pi_pos
  constructor
  · intro e; field_simp at e ⊢; linarith
  · intro e; field_simp at e ⊢; linarith

example := stojece_valovanje 1 1 (1 / (2 * π)) 1 1 (by norm_num) (by norm_num)

/-- pomozno -/
theorem polmer : |4 * π * epsK * (hK / (2 * π)) ^ 2 / (1 * meK * e0K ^ 2) - 0.0529 * nm| < 0.00005 * nm := by
  have p := pi_meji
  have hp := pi_pos
  rw [show 4 * π * epsK * (hK / (2 * π)) ^ 2 / (1 * meK * e0K ^ 2) = epsK * hK ^ 2 / (meK * e0K ^ 2) / π by field_simp; norm_num; ring]
  unfold epsK hK meK e0K nm
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hp, div_lt_iff₀ hp]
  norm_num; constructor <;> linarith

/-- Izpeljava Bohrovega modela za vodik iz Coulombove sile kot centripetalne in vrtilne količine nℏ, s polmerom r₁ iz konstant.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#bohrov-model
besedilo: »Coulombova sila je centripetalna, $\frac{e_0^2}{4\pi\varepsilon_0r^2} = \frac{m_ev^2}{r}$. Z $v = n\hbar/(m_er)$ dobimo $r_n = \frac{4\pi\varepsilon_0\hbar^2}{m_ee_0^2}\,n^2$. Iz sile je $W_k = \frac{1}{2}m_ev^2 = \frac{e_0^2}{8\pi\varepsilon_0r}$, z $W_p = -\frac{e_0^2}{4\pi\varepsilon_0r}$ pa $W_n = -\frac{e_0^2}{8\pi\varepsilon_0r_n} = -\frac{m_ee_0^4}{8\varepsilon_0^2h^2}\,\frac{1}{n^2}$. To so pravilne energije in polmeri $r_n = n^2r_1$ z $r_1 = 0{,}0529\,\mathrm{nm}$« -/
theorem bohrov_model (e₀ ε₀ m h : ℝ) (n : ℕ) (r v : ℝ) (he : 0 < e₀) (hε : 0 < ε₀) (hm : 0 < m) (b : Bohr 1 e₀ ε₀ m h n r v) :
    v = n * (h / (2 * π)) / (m * r) ∧ r = 4 * π * ε₀ * (h / (2 * π)) ^ 2 / (m * e₀ ^ 2) * n ^ 2 ∧ 1 / 2 * m * v ^ 2 = e₀ ^ 2 / (8 * π * ε₀ * r) ∧
      1 / 2 * m * v ^ 2 + -(e₀ ^ 2 / (4 * π * ε₀ * r)) = -(e₀ ^ 2 / (8 * π * ε₀ * r)) ∧
      -(e₀ ^ 2 / (8 * π * ε₀ * r)) = -(m * e₀ ^ 4 / (8 * ε₀ ^ 2 * h ^ 2)) * (1 / n ^ 2) ∧
      (∀ r₁ v₁, Bohr 1 e₀ ε₀ m h 1 r₁ v₁ → r = n ^ 2 * r₁) ∧ ∀ r₁ v₁, Bohr 1 e0K epsK meK hK 1 r₁ v₁ → |r₁ - 0.0529 * nm| < 0.00005 * nm := by
  obtain ⟨a, k, w, w2⟩ := bohr one_pos he hε hm b
  have hr := b.poz_r
  simp only [one_mul, one_pow] at a k w w2
  refine ⟨?_, a, k, w, by rw [← w, w2]; ring, fun r₁ v₁ b₁ => ?_, fun r₁ v₁ b₁ => ?_⟩
  · rw [← b.vrtilna]; field_simp
  · have := (bohr one_pos he hε hm b₁).1
    simp only [one_mul, Nat.cast_one, one_pow, mul_one] at this
    rw [a, this]; ring
  · have := (bohr one_pos konst.2.2.1 konst.2.2.2.2 konst.2.2.2.1 b₁).1
    rw [Nat.cast_one, one_pow, mul_one] at this
    rw [this]; exact polmer

example := bohrov_model 1 1 1 1 3 _ _ (by norm_num) (by norm_num) (by norm_num) (bohr_je 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-! ## Primer 1: laser -/

/-- Obrazci primera 1: svetloba z močjo P prinese v času t energijo Pt v N fotonih.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#obrazci1
besedilo: »$W_f = hc/\lambda$, $p = h/\lambda$, $N = Pt/W_f$« -/
theorem obrazci1 (h c ν lam W p P t N : ℝ) (f : Foton h c ν lam W p) (e : N * W = P * t) : W = h * c / lam ∧ p = h / lam ∧ N = P * t / W := by
  have hW : W ≠ 0 := by rw [f.obrok]; exact (mul_pos f.poz_h (foton f).1).ne'
  exact ⟨(foton f).2.2.1, (foton f).2.2.2.2.1, by rw [← e]; field_simp⟩

example := obrazci1 _ _ _ _ _ _ (2 * 3 / 5) 4 4 (foton_je (h := 2) (c := 3) (lam := 5) (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- pomozno -/
theorem laser {ν W p : ℝ} (f : Foton hK cK ν (500 * nm) W p) : W = 6.626 * 10 ^ (-34 : ℤ) * (3 * 10 ^ (8 : ℕ)) / (5 * 10 ^ (-7 : ℤ)) ∧ p = 6.626 * 10 ^ (-34 : ℤ) / (5 * 10 ^ (-7 : ℤ)) := by
  rw [(foton f).2.2.1, (foton f).2.2.2.2.1]; unfold hK cK nm; norm_num

/-- Primer 1, korak 1.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer1-energija
besedilo: »$W_f = 6{,}626 \cdot 10^{-34} \cdot 3{,}00 \cdot 10^8/5{,}00 \cdot 10^{-7}\,\mathrm{J} \approx 3{,}98 \cdot 10^{-19}\,\mathrm{J}$; to je energija enega obroka svetlobe dane valovne dolžine.« -/
theorem primer1_energija (ν W p : ℝ) (f : Foton hK cK ν (500 * nm) W p) :
    W = 6.626 * 10 ^ (-34 : ℤ) * (3 * 10 ^ (8 : ℕ)) / (5 * 10 ^ (-7 : ℤ)) ∧ |W - 3.98 * 10 ^ (-19 : ℤ)| < 0.005 * 10 ^ (-19 : ℤ) := by
  refine ⟨(laser f).1, ?_⟩
  rw [(laser f).1, abs_lt]; norm_num

example := primer1_energija _ _ _ (foton_je konst.1 konst.2.1 (by unfold nm; norm_num))

/-- Primer 1, korak 2 (natančno in z zaokroženo energijo).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer1-ev
besedilo: »V elektronvoltih: $W_f = 3{,}98 \cdot 10^{-19}/1{,}602 \cdot 10^{-19}\,\mathrm{eV} \approx 2{,}48\,\mathrm{eV}$ (preizkus: $1240/500 = 2{,}48$ ✓).« -/
theorem primer1_ev (ν W p : ℝ) (f : Foton hK cK ν (500 * nm) W p) :
    |W / e0K - 2.48| < 0.005 ∧ |(3.98 * 10 ^ (-19 : ℤ) / (1.602 * 10 ^ (-19 : ℤ)) : ℝ) - 2.48| < 0.005 ∧ (1240 / 500 : ℝ) = 2.48 := by
  rw [(laser f).1]; unfold e0K
  refine ⟨?_, ?_, by norm_num⟩ <;> rw [abs_lt] <;> norm_num

example := primer1_ev _ _ _ (foton_je konst.1 konst.2.1 (by unfold nm; norm_num))

/-- Primer 1, korak 3.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer1-gibalna
besedilo: »$p = 6{,}626 \cdot 10^{-34}/5{,}00 \cdot 10^{-7}\,\mathrm{kg\,m/s} \approx 1{,}33 \cdot 10^{-27}\,\mathrm{kg\,m/s}$.« -/
theorem primer1_gibalna (ν W p : ℝ) (f : Foton hK cK ν (500 * nm) W p) :
    p = 6.626 * 10 ^ (-34 : ℤ) / (5 * 10 ^ (-7 : ℤ)) ∧ |p - 1.33 * 10 ^ (-27 : ℤ)| < 0.005 * 10 ^ (-27 : ℤ) := by
  refine ⟨(laser f).2, ?_⟩
  rw [(laser f).2, abs_lt]; norm_num

example := primer1_gibalna _ _ _ (foton_je konst.1 konst.2.1 (by unfold nm; norm_num))

/-- Primer 1, korak 4: N fotonov nosi energijo Pt = 1 mW · 1 s.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer1-stevilo
besedilo: »$N = 1{,}0 \cdot 10^{-3}\,\mathrm{J}/3{,}98 \cdot 10^{-19}\,\mathrm{J} \approx 2{,}5 \cdot 10^{15}$, ker laser v sekundi odda energijo $Pt$ v obrokih po $W_f$.« -/
theorem primer1_stevilo (ν W p N : ℝ) (f : Foton hK cK ν (500 * nm) W p) (e : N * W = 1 * 10 ^ (-3 : ℤ) * 1) :
    |N - 2.5 * 10 ^ (15 : ℕ)| < 0.05 * 10 ^ (15 : ℕ) ∧ |(1 * 10 ^ (-3 : ℤ) / (3.98 * 10 ^ (-19 : ℤ)) : ℝ) - 2.5 * 10 ^ (15 : ℕ)| < 0.05 * 10 ^ (15 : ℕ) := by
  have k : N = 1 * 10 ^ (-3 : ℤ) * 1 / W := (obrazci1 _ _ _ _ _ _ _ _ _ f e).2.2
  rw [k, (laser f).1]
  constructor <;> rw [abs_lt] <;> norm_num

example := primer1_stevilo _ _ _ (1 * 10 ^ (-3 : ℤ) * 1 / (hK * cK / (500 * nm))) (foton_je konst.1 konst.2.1 (by unfold nm; norm_num))
  (by unfold hK cK nm; norm_num)

/-! ## Primer 2: natrij -/

/-- Obrazci primera 2.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#obrazci2
besedilo: »$W_{k,\max} = \dfrac{hc}{\lambda} - A_i$, $e_0U_z = W_{k,\max}$, $v = \sqrt{2W_k/m_e}$, $\lambda_e = \dfrac{h}{m_ev}$, $\lambda_0 = \dfrac{hc}{A_i}$« -/
theorem obrazci2 (h c ν lam W p A e₀ U K m v q le : ℝ) (f : Foton h c ν lam W p) (hA0 : 0 < A) (hA : A ≤ W) (he : 0 < e₀) (hK : IsGreatest (Izbiti W A) K) (hU : Zaporna e₀ W A U)
    (hv : Val h m e₀ U v q le) :
    K = h * c / lam - A ∧ e₀ * U = K ∧ v = √(2 * K / m) ∧ le = h / (m * v) ∧ ∀ ν' l' W' p', Foton h c ν' l' W' p' → ((Izbiti W' A).Nonempty ↔ l' ≤ h * c / A) := by
  have a := (najvecja.1 hK).2
  have b := (zaporna he hA).1 hU
  refine ⟨by rw [a, (foton f).2.2.1], by rw [a, b], ?_, (broglie hv).2.2.2.1, fun ν' l' W' p' f' => ?_⟩
  · rw [(broglie hv).2.2.1, b, a]
  · have := (mejna_frekvenca _ _ _ _ _ _ A hA0 f').2.2
    rwa [← f'.obrok] at this

example := obrazci2 _ _ _ _ _ _ 1 1 (2 * 3 / 5 - 1) (2 * 3 / 5 - 1) 1 _ _ _ (foton_je (h := 2) (c := 3) (lam := 5) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  (by norm_num) (najvecja.2 (by norm_num)) ((zaporna (by norm_num) (by norm_num)).2 (by norm_num)) (val_je (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Primer 2, korak 1 (hc = 1240 eV nm, lam v nm).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer2-foton
besedilo: »$W_f = 1240\,\mathrm{eV\,nm}/400\,\mathrm{nm} = 3{,}10\,\mathrm{eV}$.« -/
theorem primer2_foton (h c ν W p : ℝ) (hc : h * c = 1240) (f : Foton h c ν 400 W p) : W = 1240 / 400 ∧ W = 3.1 := by
  rw [(foton f).2.2.1, hc]; norm_num

example := primer2_foton 1240 1 _ _ _ (by norm_num) (foton_je (by norm_num) (by norm_num) (by norm_num))

/-- Primer 2, korak 2: največja kinetična energija v eV in v joulih.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer2-kineticna
besedilo: »$W_{k,\max} = 3{,}10 - 2{,}28 = 0{,}82\,\mathrm{eV} = 0{,}82 \cdot 1{,}602 \cdot 10^{-19}\,\mathrm{J} \approx 1{,}31 \cdot 10^{-19}\,\mathrm{J}$; del energije fotona elektron porabi za izstop iz kovine.« -/
theorem primer2_kineticna (K : ℝ) (h : IsGreatest (Izbiti 3.1 2.28) K) :
    K = 3.1 - 2.28 ∧ (3.1 - 2.28 : ℝ) = 0.82 ∧ K * e0K = 0.82 * (1.602 * 10 ^ (-19 : ℤ)) ∧ |K * e0K - 1.31 * 10 ^ (-19 : ℤ)| < 0.005 * 10 ^ (-19 : ℤ) := by
  have a := (najvecja.1 h).2
  refine ⟨a, by norm_num, by rw [a, e0K]; norm_num, ?_⟩
  rw [a, e0K, abs_lt]; norm_num

example := primer2_kineticna 0.82 (najvecja.2 (by norm_num))

/-- Primer 2, korak 3 (v eV in voltih je e₀ = 1; v joulih e₀ = 1,602 · 10⁻¹⁹).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer2-zaporna
besedilo: »Zaporna napetost: $U_z = W_{k,\max}/e_0 = 0{,}82\,\mathrm{V}$, ker mora ustaviti ravno najhitrejše elektrone.« -/
theorem primer2_zaporna (U : ℝ) : (Zaporna 1 3.1 2.28 U ↔ U = 0.82) ∧ (Zaporna e0K (3.1 * e0K) (2.28 * e0K) U ↔ U = 0.82) := by
  have := konst.2.2.1
  constructor
  · rw [zaporna (by norm_num) (by norm_num)]; norm_num
  · rw [zaporna this (by nlinarith), ← sub_mul, mul_comm, mul_left_inj' this.ne']; norm_num

/-- pomozno -/
theorem kor_v : |√(2 * (e0K * 0.82) / meK) - 5.3702 * 10 ^ (5 : ℕ)| < 0.0001 * 10 ^ (5 : ℕ) := by
  unfold e0K meK; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 4: hitrost elektrona, ki ga ustavi 0,82 V (natančno in z zaokroženo energijo).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer2-hitrost
besedilo: »$v_{\max} = \sqrt{2 \cdot 1{,}31 \cdot 10^{-19}/9{,}11 \cdot 10^{-31}}\,\mathrm{m/s} \approx 5{,}4 \cdot 10^5\,\mathrm{m/s}$; energijo vstavimo v joulih, ker je masa v kilogramih.« -/
theorem primer2_hitrost (v p lam : ℝ) (f : Val hK meK e0K 0.82 v p lam) :
    |v - 5.4 * 10 ^ (5 : ℕ)| < 0.05 * 10 ^ (5 : ℕ) ∧ |√(2 * (1.31 * 10 ^ (-19 : ℤ)) / (9.11 * 10 ^ (-31 : ℤ))) - 5.4 * 10 ^ (5 : ℕ)| < 0.05 * 10 ^ (5 : ℕ) := by
  refine ⟨?_, kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)⟩
  have b := abs_lt.1 kor_v
  rw [(broglie f).2.2.1, abs_lt]
  generalize √(2 * (e0K * 0.82) / meK) = x at *
  norm_num at *; constructor <;> linarith

example := primer2_hitrost _ _ _ (val_je konst.1 konst.2.2.2.1 konst.2.2.1 (by norm_num))

/-- Primer 2, korak 5: valovna dolžina z zaokroženo in z natančno hitrostjo; hitrost je pod petstotino svetlobne.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer2-valovna
besedilo: »$\lambda_e = 6{,}626 \cdot 10^{-34}/(9{,}11 \cdot 10^{-31} \cdot 5{,}37 \cdot 10^5)\,\mathrm{m} \approx 1{,}35 \cdot 10^{-9}\,\mathrm{m} = 1{,}35\,\mathrm{nm}$; nerelativistična formula zadošča, ker je $v \ll c$.« -/
theorem primer2_valovna (v p lam : ℝ) (f : Val hK meK e0K 0.82 v p lam) :
    |6.626 * 10 ^ (-34 : ℤ) / (9.11 * 10 ^ (-31 : ℤ) * (5.37 * 10 ^ (5 : ℕ))) - 1.35 * 10 ^ (-9 : ℤ)| < (0.005 * 10 ^ (-9 : ℤ) : ℝ) ∧ |lam / nm - 1.35| < 0.005 ∧ v < cK / 500 := by
  have b := abs_lt.1 kor_v
  have b2 : √(2 * (e0K * 0.82) / meK) = v := (broglie f).2.2.1.symm
  rw [b2] at b
  have hv := f.poz_v
  refine ⟨by rw [abs_lt]; norm_num, ?_, by unfold cK; norm_num at *; linarith⟩
  rw [(broglie f).2.2.2.1]
  unfold hK meK nm
  rw [abs_lt, div_div, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
  norm_num at *; constructor <;> linarith

example := primer2_valovna _ _ _ (val_je konst.1 konst.2.2.2.1 konst.2.2.1 (by norm_num))

/-- Primer 2, korak 6: pri daljši valovni dolžini elektronov ni.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer2-mejna
besedilo: »Mejna valovna dolžina: $\lambda_0 = 1240/2{,}28\,\mathrm{nm} \approx 544\,\mathrm{nm}$; svetloba z daljšo valovno dolžino (rumena, rdeča) elektronov iz natrija ne izbije.« -/
theorem primer2_mejna : |(1240 / 2.28 : ℝ) - 544| < 0.5 ∧ (∀ lam : ℝ, 0 < lam → ((Izbiti (1240 / lam) 2.28).Nonempty ↔ lam ≤ 1240 / 2.28)) ∧ ∀ lam : ℝ, 570 ≤ lam → Izbiti (1240 / lam) 2.28 = ∅ := by
  have a : ∀ lam : ℝ, 0 < lam → ((Izbiti (1240 / lam) 2.28).Nonempty ↔ lam ≤ 1240 / 2.28) := fun lam h => by
    rw [izbiti_ima, le_div_iff₀ h, le_div_iff₀ (by norm_num), mul_comm]
  refine ⟨by rw [abs_lt]; norm_num, a, fun lam h => ?_⟩
  rw [← not_nonempty_iff_eq_empty, a lam (by linarith), not_le]
  exact lt_of_lt_of_le (by norm_num) h

example := primer2_mejna.2.1 400 (by norm_num)
example := primer2_mejna.2.2 600 (by norm_num)

/-! ## Primer 3: obstreljevanje vodika -/

/-- Obrazci primera 3 (e₀ = 1 v eV in voltih).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#obrazci3
besedilo: »$W_k = e_0U$, $h\nu = W_m - W_n = 13{,}6\,\mathrm{eV}\left(\dfrac{1}{n^2} - \dfrac{1}{m^2}\right)$, $\lambda = \dfrac{hc}{h\nu}$« -/
theorem obrazci3 (h m₀ e₀ U v p l : ℝ) (f : Val h m₀ e₀ U v p l) (m n : ℕ) (lam : ℝ) (c : Crta m n lam) :
    1 / 2 * m₀ * v ^ 2 = e₀ * U ∧ 1240 / lam = Nivo m - Nivo n ∧ Nivo m - Nivo n = 13.6 * (1 / n ^ 2 - 1 / m ^ 2) ∧ lam = 1240 / (1240 / lam) := by
  refine ⟨f.delo, by linarith [c.2.2], by unfold Nivo; ring, by rw [div_div_cancel₀ (by norm_num)]⟩

example := obrazci3 _ _ _ _ _ _ _ (val_je (h := 1) (m := 2) (e₀ := 3) (U := 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num)) 3 2 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Primer 3, korak 1: kinetična energija elektrona pri 12,5 V v eV; pri vzbuditvi na nivo m elektronu ostane razlika; ker ta ni negativna, vzbudi le nivoje do 12,5 eV nad osnovnim.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer3-elektron
besedilo: »Elektron prinese kinetično energijo $W_k = e_0U = 12{,}5\,\mathrm{eV}$; pri trku atomu preda le razliko dveh nivojev, preostanek obdrži.« -/
theorem primer3_elektron (h m₀ v p l : ℝ) (f : Val h m₀ e0K 12.5 v p l) : 1 / 2 * m₀ * v ^ 2 / e0K = 12.5 ∧
    ∀ (m : ℕ) (K : ℝ), 0 ≤ K → Nivo 1 + 12.5 = Nivo m + K → K = 12.5 - (Nivo m - Nivo 1) ∧ Nivo m - Nivo 1 ≤ 12.5 := by
  have := konst.2.2.1
  exact ⟨by rw [f.delo]; field_simp, fun m K hK e => ⟨by linarith, by linarith⟩⟩

example := primer3_elektron _ _ _ _ _ (val_je konst.1 konst.2.2.2.1 konst.2.2.1 (by norm_num))

/-- Primer 3, korak 2.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer3-energije
besedilo: »Vzbujevalne energije iz $n = 1$: $W_2 - W_1 = 13{,}6\,(1 - 1/4)\,\mathrm{eV} = 10{,}2\,\mathrm{eV}$, $W_3 - W_1 = 13{,}6\,(1 - 1/9)\,\mathrm{eV} \approx 12{,}09\,\mathrm{eV}$, $W_4 - W_1 = 13{,}6\,(1 - 1/16)\,\mathrm{eV} = 12{,}75\,\mathrm{eV}$.« -/
theorem primer3_energije : Nivo 2 - Nivo 1 = 13.6 * (1 - 1 / 4) ∧ (13.6 * (1 - 1 / 4) : ℝ) = 10.2 ∧ Nivo 3 - Nivo 1 = 13.6 * (1 - 1 / 9) ∧ |(13.6 * (1 - 1 / 9) : ℝ) - 12.09| < 0.005 ∧
    Nivo 4 - Nivo 1 = 13.6 * (1 - 1 / 16) ∧ (13.6 * (1 - 1 / 16) : ℝ) = 12.75 := by
  unfold Nivo; refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (try rw [abs_lt]) <;> norm_num

/-- Primer 3, korak 3: med nivoji, ki jih elektron z 12,5 eV lahko vzbudi, je najvišji n = 3.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer3-nivo
besedilo: »Ker je $12{,}75\,\mathrm{eV} > 12{,}5\,\mathrm{eV}$, je najvišji dosegljivi nivo $n = 3$.« -/
theorem primer3_nivo : (12.5 : ℝ) < Nivo 4 - Nivo 1 ∧ IsGreatest {n : ℕ | 0 < n ∧ Nivo n - Nivo 1 ≤ 12.5} 3 := by
  have a : (12.5 : ℝ) < Nivo 4 - Nivo 1 := by norm_num [Nivo]
  refine ⟨a, ⟨by norm_num, by norm_num [Nivo]⟩, fun n hn => ?_⟩
  by_contra h
  rcases (show 4 ≤ n by omega).eq_or_lt with e | e
  · rw [← e] at hn; linarith [hn.2]
  · linarith [hn.2, nivo_raste (by norm_num) e]

/-- Primer 3, korak 4: vsi prehodi navzdol med nivoji 1, 2, 3 so trije in dajo različne valovne dolžine.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer3-prehodi
besedilo: »Iz $n = 3$ atom preide v osnovno stanje neposredno ali prek $n = 2$: prehodi $3 \to 1$, $3 \to 2$ in $2 \to 1$ dajo tri črte.« -/
theorem primer3_prehodi : ((Finset.Icc 1 3 ×ˢ Finset.Icc 1 3).filter fun x : ℕ × ℕ => x.2 < x.1) = {(3, 1), (3, 2), (2, 1)} ∧
    ∀ a b c : ℝ, Crta 3 1 a → Crta 3 2 b → Crta 2 1 c → a ≠ b ∧ b ≠ c ∧ a ≠ c := by
  refine ⟨by decide, fun a b c ha hb hc => ?_⟩
  rw [(crta.1 ha).2.2, (crta.1 hb).2.2, (crta.1 hc).2.2]; norm_num [Nivo]

example := primer3_prehodi.2 _ _ _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩) (crta.2 ⟨by norm_num, by norm_num, rfl⟩) (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Primer 3, korak 5 (natančno in z zaokroženo energijo); obe pod 400 nm.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer3-lyman
besedilo: »$\lambda_{31} = 1240/12{,}09\,\mathrm{nm} \approx 103\,\mathrm{nm}$ in $\lambda_{21} = 1240/10{,}2\,\mathrm{nm} \approx 122\,\mathrm{nm}$ sta v Lymanovi seriji (UV).« -/
theorem primer3_lyman (a b : ℝ) (ha : Crta 3 1 a) (hb : Crta 2 1 b) :
    |a - 103| < 0.5 ∧ |(1240 / 12.09 : ℝ) - 103| < 0.5 ∧ |b - 122| < 0.5 ∧ b = 1240 / 10.2 ∧ a < 400 ∧ b < 400 := by
  rw [(crta.1 ha).2.2, (crta.1 hb).2.2]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (try rw [abs_lt]) <;> norm_num [Nivo]

example := primer3_lyman _ _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩) (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Primer 3, korak 6: edina od treh črt med 400 in 700 nm.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer3-balmer
besedilo: »$W_3 - W_2 = 13{,}6\,(1/4 - 1/9)\,\mathrm{eV} \approx 1{,}89\,\mathrm{eV}$, zato $\lambda_{32} = 1240/1{,}889\,\mathrm{nm} \approx 656\,\mathrm{nm}$: rdeča črta Balmerjeve serije (končno stanje $n = 2$), edina vidna.« -/
theorem primer3_balmer (a b c : ℝ) (ha : Crta 3 1 a) (hb : Crta 2 1 b) (hc : Crta 3 2 c) :
    Nivo 3 - Nivo 2 = 13.6 * (1 / 4 - 1 / 9) ∧ |(13.6 * (1 / 4 - 1 / 9) : ℝ) - 1.89| < 0.005 ∧ |(1240 / 1.889 : ℝ) - 656| < 0.5 ∧ |c - 656| < 0.5 ∧
      (400 < c ∧ c < 700) ∧ ¬(400 < a ∧ a < 700) ∧ ¬(400 < b ∧ b < 700) := by
  rw [(crta.1 ha).2.2, (crta.1 hb).2.2, (crta.1 hc).2.2]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (try rw [abs_lt]) <;> norm_num [Nivo]

example := primer3_balmer _ _ _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩) (crta.2 ⟨by norm_num, by norm_num, rfl⟩) (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Primer 3, korak 7.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer3-preizkus
besedilo: »Preizkus: $1/\lambda = 1{,}097 \cdot 10^7 \cdot (1/4 - 1/9)\,\mathrm{m^{-1}}$, $\lambda \approx 6{,}56 \cdot 10^{-7}\,\mathrm{m}$ ✓.« -/
theorem primer3_preizkus (lam : ℝ) (h : 1 / lam = 1.097 * 10 ^ (7 : ℕ) * (1 / 4 - 1 / 9)) : |lam - 6.56 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) := by
  have : lam = 1 / (1.097 * 10 ^ (7 : ℕ) * (1 / 4 - 1 / 9)) := by rw [← h, one_div_one_div]
  rw [this, abs_lt]; norm_num

example := primer3_preizkus (1 / (1.097 * 10 ^ (7 : ℕ) * (1 / 4 - 1 / 9))) (by rw [one_div_one_div])

/-- Primer 3, korak 8: modrozelena črta je prehod 4 → 2; elektron z napetostjo U vzbudi n = 4 natanko pri U ≥ 12,75 V.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer3-modrozelena
besedilo: »Črta $486\,\mathrm{nm}$ ima energijo $1240/486\,\mathrm{eV} \approx 2{,}55\,\mathrm{eV} = 13{,}6\,(1/4 - 1/16)\,\mathrm{eV}$, torej prehod $4 \to 2$. Vzbuditi moramo $n = 4$, zato $e_0U_4 \ge 12{,}75\,\mathrm{eV}$ in $U_4 = 12{,}75\,\mathrm{V}$.« -/
theorem primer3_modrozelena (lam : ℝ) (h : Crta 4 2 lam) : |(1240 / 486 : ℝ) - 2.55| < 0.005 ∧ (2.55 : ℝ) = 13.6 * (1 / 4 - 1 / 16) ∧ 1240 / lam = 2.55 ∧ |lam - 486| < 0.5 ∧
    IsLeast {U : ℝ | Nivo 4 - Nivo 1 ≤ 1 * U} 12.75 := by
  have e : Nivo 4 - Nivo 1 = 12.75 := by norm_num [Nivo]
  refine ⟨by rw [abs_lt]; norm_num, by norm_num, ?_, serije.2.2.1 _ h, ⟨by rw [Set.mem_ofPred_eq, e, one_mul], fun U hU => by rwa [Set.mem_ofPred_eq, e, one_mul] at hU⟩⟩
  have := h.2.2
  norm_num [Nivo] at this; linarith

example := primer3_modrozelena _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer3-odgovor
besedilo: »Odgovor: elektroni vzbudijo atome največ do $n = 3$; plin seva tri črte, $103\,\mathrm{nm}$ in $122\,\mathrm{nm}$ v UV ter vidno rdečo $656\,\mathrm{nm}$. Za modrozeleno črto mora biti napetost vsaj $12{,}75\,\mathrm{V}$.« -/
theorem primer3_odgovor (a b c : ℝ) (ha : Crta 3 1 a) (hb : Crta 2 1 b) (hc : Crta 3 2 c) : IsGreatest {n : ℕ | 0 < n ∧ Nivo n - Nivo 1 ≤ 12.5} 3 ∧
    |a - 103| < 0.5 ∧ |b - 122| < 0.5 ∧ |c - 656| < 0.5 ∧ a < 400 ∧ b < 400 ∧ IsLeast {U : ℝ | Nivo 4 - Nivo 1 ≤ U} 12.75 := by
  obtain ⟨h1, -, h2, -, h3, h4⟩ := primer3_lyman a b ha hb
  have e : Nivo 4 - Nivo 1 = 12.75 := by norm_num [Nivo]
  refine ⟨primer3_nivo.2, h1, h2, serije.2.1 _ hc, h3, h4, ?_⟩
  rw [e]; exact isLeast_Ici

example := primer3_odgovor _ _ _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩) (crta.2 ⟨by norm_num, by norm_num, rfl⟩) (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-! ## Primer 4: neznana kovina -/

/-- Obrazci primera 4: iz zaporne napetosti določimo izstopno delo.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#obrazci4
besedilo: »$W_{k,\max} = \dfrac{hc}{\lambda} - A_i$, $e_0U_z = W_{k,\max}$, $\lambda_0 = \dfrac{hc}{A_i}$« -/
theorem obrazci4 (h c ν lam W p A e₀ U K : ℝ) (f : Foton h c ν lam W p) (hA0 : 0 < A) (hA : A ≤ W) (he : 0 < e₀) (hK : IsGreatest (Izbiti W A) K) (hU : Zaporna e₀ W A U) :
    K = h * c / lam - A ∧ e₀ * U = K ∧ ∀ ν' l' W' p', Foton h c ν' l' W' p' → ((Izbiti W' A).Nonempty ↔ l' ≤ h * c / A) := by
  have a := (najvecja.1 hK).2
  refine ⟨by rw [a, (foton f).2.2.1], by rw [a, (zaporna he hA).1 hU], fun ν' l' W' p' f' => ?_⟩
  have := (mejna_frekvenca _ _ _ _ _ _ A hA0 f').2.2
  rwa [← f'.obrok] at this

example := obrazci4 _ _ _ _ _ _ 1 1 (2 * 3 / 5 - 1) (2 * 3 / 5 - 1) (foton_je (h := 2) (c := 3) (lam := 5) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num)
  (by norm_num) (najvecja.2 (by norm_num)) ((zaporna (by norm_num) (by norm_num)).2 (by norm_num))

/-- Primer 4, korak 1.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer4-foton
besedilo: »$W_f = 1240\,\mathrm{eV\,nm}/300\,\mathrm{nm} \approx 4{,}13\,\mathrm{eV}$« -/
theorem primer4_foton (h c ν W p : ℝ) (hc : h * c = 1240) (f : Foton h c ν 300 W p) : W = 1240 / 300 ∧ |W - 4.13| < 0.005 := by
  have a : W = 1240 / 300 := by rw [(foton f).2.2.1, hc]
  exact ⟨a, by rw [a, abs_lt]; norm_num⟩

example := primer4_foton 1240 1 _ _ _ (by norm_num) (foton_je (by norm_num) (by norm_num) (by norm_num))

/-- Primer 4, korak 2 za poljubno kovino, ki jo foton še ionizira: v joulih in v eV.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer4-kineticna
besedilo: »Največja kinetična energija: $W_{k,\max} = e_0U_z = 2{,}00\,\mathrm{eV}$, ker zaporna napetost ravno ustavi najhitrejše elektrone (naboj $e_0$ pri napetosti $2{,}00\,\mathrm{V}$ da $2{,}00\,\mathrm{eV}$).« -/
theorem primer4_kineticna (W A K : ℝ) (hA : A ≤ W) (hU : Zaporna e0K W A 2) (hK : IsGreatest (Izbiti W A) K) : K = e0K * 2 ∧ K / e0K = 2 := by
  have := konst.2.2.1
  have a : K = e0K * 2 := by rw [(najvecja.1 hK).2, (zaporna this hA).1 hU]
  exact ⟨a, by rw [a]; field_simp⟩

example := primer4_kineticna (5 * e0K) (3 * e0K) (2 * e0K) (by have := konst.2.2.1; linarith) ((zaporna konst.2.2.1 (by have := konst.2.2.1; linarith)).2 (by ring))
  (najvecja.2 ⟨by have := konst.2.2.1; linarith, by ring⟩)

/-- Primer 4, izstopno delo in mejna valovna dolžina (natančno in z zaokroženimi vrednostmi); rdeča svetloba elektronov ne izbija.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#primer4-izstopno
besedilo: »$A_i = W_f - W_{k,\max} \approx 4{,}13 - 2{,}00 = 2{,}13\,\mathrm{eV}$, $\lambda_0 = 1240/2{,}133\,\mathrm{nm} \approx 581\,\mathrm{nm}$. Rdeča svetloba ima daljšo valovno dolžino od mejne, njeni fotoni imajo premalo energije ($1240/650 \approx 1{,}9\,\mathrm{eV}$), zato elektronov ne izbija, ne glede na jakost.« -/
theorem primer4_izstopno (A : ℝ) (hA : A ≤ 1240 / 300) (hU : Zaporna 1 (1240 / 300) A 2) :
    A = 1240 / 300 - 2 ∧ (4.13 - 2 : ℝ) = 2.13 ∧ |A - 2.13| < 0.005 ∧ |(1240 / 2.133 : ℝ) - 581| < 0.5 ∧ |1240 / A - 581| < 0.5 ∧ 1240 / A < 650 ∧
      |(1240 / 650 : ℝ) - 1.9| < 0.05 ∧ Izbiti (1240 / 650) A = ∅ := by
  have a : A = 1240 / 300 - 2 := by have := (zaporna one_pos hA).1 hU; linarith
  refine ⟨a, by norm_num, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [a, abs_lt]; norm_num
  · rw [abs_lt]; norm_num
  · rw [a, abs_lt]; norm_num
  · rw [a]; norm_num
  · rw [abs_lt]; norm_num
  · rw [← not_nonempty_iff_eq_empty, izbiti_ima, a]; norm_num

example := primer4_izstopno (1240 / 300 - 2) (by norm_num) ((zaporna one_pos (by norm_num)).2 (by norm_num))

/-! ## Pogoste napake -/

/-- Pod izstopnim delom fotoefekta ni; vsaka kinetična energija izbitega elektrona je nenegativna in najmanj za A manjša od energije fotona.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#napaka-izstopno
besedilo: »**Kinetična energija in izstopno delo.** Odštej izstopno delo; pri $h\nu < A_i$ fotoefekta ni, kinetična energija ne more biti negativna.« -/
theorem napaka_izstopno (h ν A : ℝ) : (h * ν < A → Izbiti (h * ν) A = ∅) ∧ ∀ K ∈ Izbiti (h * ν) A, 0 ≤ K ∧ K ≤ h * ν - A := by
  refine ⟨fun q => ?_, fun K hK => ⟨hK.1, ?_⟩⟩
  · rw [← not_nonempty_iff_eq_empty, izbiti_ima]; linarith
  · obtain ⟨-, a, ha, e⟩ := hK; linarith

example := (napaka_izstopno 1 2 3).1 (by norm_num)
example := (napaka_izstopno 1 3 2).2 1 (najvecja.2 (by norm_num)).1

/-- Energija K elektronvoltov je K e₀ joulov; če v obrazca vstavimo število K brez pretvorbe, sta hitrost in valovna dolžina napačni.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#napaka-enote
besedilo: »**Mešanje enot eV in J.** Pri $v = \sqrt{2W_k/m}$ in $\lambda = h/p$ mora biti energija v joulih.« -/
theorem napaka_enote (K U v p lam : ℝ) (hK' : K = U) (f : Val hK meK e0K U v p lam) (hU : 0 < U) :
    v = √(2 * (K * e0K) / meK) ∧ lam = hK / p ∧ v ≠ √(2 * K / meK) ∧ lam ≠ hK / √(2 * meK * K) := by
  subst hK'
  obtain ⟨c1, -, c3, c4, -⟩ := konst
  have e1 : e0K < 1 := by unfold e0K; norm_num
  have a : v = √(2 * (K * e0K) / meK) := by rw [(broglie f).2.2.1, mul_comm e0K]
  have q : K * e0K < K := by nlinarith
  refine ⟨a, f.broglie, ?_, ?_⟩
  · rw [a]; refine (Real.sqrt_lt_sqrt (by positivity) ?_).ne
    gcongr
  · rw [(broglie f).2.2.2.2]
    have : √(2 * meK * e0K * K) < √(2 * meK * K) := Real.sqrt_lt_sqrt (by positivity) (by nlinarith [mul_pos c4 hU])
    exact (div_lt_div_of_pos_left c1 (by positivity) this).ne'

example := napaka_enote 0.82 0.82 _ _ _ rfl (val_je konst.1 konst.2.2.2.1 konst.2.2.1 (by norm_num)) (by norm_num)

/-- Delec z maso m > 0: λ = h/(mv) je različna od c/ν, kjer je hν njegova celotna energija W, in W = hc/λ velja natanko pri masi 0.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#napaka-broglie
besedilo: »**De Broglie s svetlobno hitrostjo.** Za delec z maso velja $\lambda = h/(mv)$, ne $\lambda = c/\nu$. Formula $W = hc/\lambda$ velja le za fotone.« -/
theorem napaka_broglie (h c m v p lam W ν : ℝ) (hh : 0 < h) (hc : 0 < c) (hp : 0 < p) (hW : 0 < W) (hm : 0 ≤ m) (e : W ^ 2 = p ^ 2 * c ^ 2 + m ^ 2 * c ^ 4) (hl : lam = h / p) (hν : W = h * ν) :
    (p = m * v → lam = h / (m * v)) ∧ (W = h * c / lam ↔ m = 0) ∧ (0 < m → lam ≠ c / ν) := by
  have a : W = h * c / lam ↔ m = 0 := by
    rw [hl, show h * c / (h / p) = p * c by field_simp, ← sq_eq_sq₀ hW.le (by positivity), e]
    constructor
    · intro q
      have : m ^ 2 * c ^ 4 = 0 := by linarith
      exact pow_eq_zero_iff (two_ne_zero) |>.1 ((mul_eq_zero.1 this).resolve_right (by positivity))
    · rintro rfl; ring
  refine ⟨fun q => by rw [hl, q], a, fun h0 q => h0.ne' (a.1 ?_)⟩
  have hν0 : 0 < ν := by by_contra; nlinarith
  rw [q, hν]; field_simp

example := napaka_broglie 1 1 4 (3 / 4) 3 (1 / 3) 5 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek in za izpit -/

/-- trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#povzetek-foton
besedilo: »Foton: $W_f = h\nu = hc/\lambda$, $p = h/\lambda$; $hc \approx 1240\,\mathrm{eV\,nm}$.« -/
theorem povzetek_foton (h c ν lam W p : ℝ) (f : Foton h c ν lam W p) : W = h * ν ∧ h * ν = h * c / lam ∧ p = h / lam ∧ |hK * cK / e0K / nm - 1240| < 5 :=
  ⟨f.obrok, (foton_energija _ _ _ _ _ _ f).2, (foton f).2.2.2.2.1, hc_1240.1⟩

example := povzetek_foton _ _ _ _ _ _ (foton_je (h := 2) (c := 3) (lam := 5) (by norm_num) (by norm_num) (by norm_num))

/-- Svetloba z močjo P in frekvenco ν prinese na sekundo N fotonov, N hν = P, vsak izbije kvečjemu en elektron: k-kratna moč pomeni k-krat več fotonov, medtem ko
je množica kinetičnih energij `Izbiti (hν) A` od P neodvisna.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#povzetek-fotoefekt
besedilo: »Fotoefekt: $W_{k,\max} = h\nu - A_i$, mejna frekvenca $\nu_0 = A_i/h$, zaporna napetost $e_0U_z = W_{k,\max}$; jakost svetlobe vpliva le na število elektronov.« -/
theorem povzetek_fotoefekt (h e₀ ν A : ℝ) (hh : 0 < h) (he : 0 < e₀) (hν : 0 < ν) :
    (∀ K, IsGreatest (Izbiti (h * ν) A) K → K = h * ν - A) ∧ ((Izbiti (h * ν) A).Nonempty ↔ A / h ≤ ν) ∧ (∀ U, A ≤ h * ν → (Zaporna e₀ (h * ν) A U ↔ e₀ * U = h * ν - A)) ∧
      ∀ P k N N' : ℝ, N * (h * ν) = P → N' * (h * ν) = k * P → N' = k * N := by
  refine ⟨fun K hK => (najvecja.1 hK).2, by rw [izbiti_ima, div_le_iff₀' hh], fun U hA => zaporna he hA, fun P k N N' e1 e2 => ?_⟩
  refine mul_right_cancel₀ (mul_pos hh hν).ne' ?_
  rw [e2, ← e1]; ring

example := (povzetek_fotoefekt 1 1 3 2 (by norm_num) (by norm_num) (by norm_num)).1 1 (najvecja.2 (by norm_num))
example := (povzetek_fotoefekt 1 1 3 2 (by norm_num) (by norm_num) (by norm_num)).2.2.1 1 (by norm_num)
example := (povzetek_fotoefekt 1 1 3 2 (by norm_num) (by norm_num) (by norm_num)).2.2.2 6 2 2 4 (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#povzetek-broglie
besedilo: »De Brogliejeva valovna dolžina: $\lambda = h/p = h/\sqrt{2mW_k}$; elektron pri napetosti $U$: $\lambda \approx 1{,}23\,\mathrm{nm}/\sqrt{U/\mathrm{V}}$.« -/
theorem povzetek_broglie (U v p lam : ℝ) (hU : 0 < U) (f : Val hK meK e0K U v p lam) :
    lam = hK / p ∧ hK / p = hK / √(2 * meK * (1 / 2 * meK * v ^ 2)) ∧ |lam / nm - 1.23 / √U| < 0.005 / √U :=
  ⟨f.broglie, by rw [f.delo, ← (broglie f).2.1], (broglie_napetost U v p lam hU f).2⟩

example := povzetek_broglie 100 _ _ _ (by norm_num) (val_je konst.1 konst.2.2.2.1 konst.2.2.1 (by norm_num))

/-- Sevanje (prvi del) in absorpcija (drugi del): ohranitev energije določi energijo fotona; pri končno mnogo nivojih je mogočih energij fotona končno mnogo.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#povzetek-nivoji
besedilo: »Energijski nivoji: atom seva ali absorbira foton s $h\nu = W_m - W_n$; spekter je črtast.« -/
theorem povzetek_nivoji (Wm Wn h ν : ℝ) : (Wm = Wn + h * ν ↔ h * ν = Wm - Wn) ∧ (Wn + h * ν = Wm ↔ h * ν = Wm - Wn) ∧
    ∀ (M : ℕ) (W : Fin M → ℝ), {E : ℝ | ∃ i j, W i = W j + E}.Finite := by
  refine ⟨by constructor <;> intro <;> linarith, by constructor <;> intro <;> linarith, fun M W => ?_⟩
  refine (Set.finite_range fun x : Fin M × Fin M => W x.1 - W x.2).subset ?_
  rintro E ⟨i, j, e⟩
  exact ⟨(i, j), by simp only; linarith⟩

/-- Serije: Lymanova pod 400 nm, prve štiri Balmerjeve črte med 400 in 700 nm, Paschenova nad 700 nm.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#povzetek-vodik
besedilo: »Vodik: $W_n = -13{,}6\,\mathrm{eV}/n^2$; Lymanova serija ($n = 1$, UV), Balmerjeva ($n = 2$, vidna), Paschenova ($n = 3$, IR).« -/
theorem povzetek_vodik : (∀ n : ℕ, Nivo n = -13.6 / n ^ 2) ∧ (∀ m lam, Crta m 1 lam → lam < 400) ∧ (∀ m lam, 2 < m → m ≤ 6 → Crta m 2 lam → 400 < lam ∧ lam < 700) ∧
    ∀ m lam, Crta m 3 lam → 700 < lam := by
  refine ⟨fun n => rfl, fun m lam h => (serije.1 m lam h).2, fun m lam h1 h2 h => ?_, serije.2.2.2.2.2⟩
  interval_cases m
  · have := abs_lt.1 (serije.2.1 _ h); constructor <;> linarith
  · have := abs_lt.1 (serije.2.2.1 _ h); constructor <;> linarith
  · have := abs_lt.1 (serije.2.2.2.1 _ h); constructor <;> linarith
  · have := abs_lt.1 (serije.2.2.2.2.1 _ h); constructor <;> linarith

example := povzetek_vodik.2.1 2 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)
example := povzetek_vodik.2.2.1 5 _ (by norm_num) (by norm_num) (crta.2 ⟨by norm_num, by norm_num, rfl⟩)
example := povzetek_vodik.2.2.2 4 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Gibalna količina fotona iz W = pc, W = hν in c = λν.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#izpit-foton
besedilo: »$W_f = h\nu$, $p = h/\lambda$ in izpeljavo gibalne količine iz $W = pc$;« -/
theorem izpit_foton (h c ν lam W p : ℝ) (hc : 0 < c) (hl : 0 < lam) (h1 : W = h * ν) (h2 : c = lam * ν) (h3 : W = p * c) : W = h * ν ∧ p = h / lam := by
  refine ⟨h1, ?_⟩
  rw [eq_div_iff hl.ne']
  refine mul_right_cancel₀ hc.ne' ?_
  linear_combination lam * (h1 - h3) - h * h2

example := izpit_foton 2 3 1 3 2 (2 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Nerelativistična valovna dolžina; natančna relativistična (z W = e₀U) je zanjo manjša, in sicer za največ faktor √(1 + ε), če je e₀U ≤ 2ε mc².
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#izpit-broglie
besedilo: »izpeljavo $\lambda = h/\sqrt{2m_ee_0U}$ s pogojem $W_k \ll mc^2$;« -/
theorem izpit_broglie (h m c e₀ U v p lam q ε : ℝ) (f : Val h m e₀ U v p lam) (hc : 0 < c) (hU : 0 < e₀ * U) (hq : 0 < q) (hε : e₀ * U ≤ 2 * ε * (m * c ^ 2))
    (e : (e₀ * U + m * c ^ 2) ^ 2 = q ^ 2 * c ^ 2 + m ^ 2 * c ^ 4) : lam = h / √(2 * m * e₀ * U) ∧ h / q < lam ∧ lam ≤ √(1 + ε) * (h / q) := by
  have k := gibalna_iz_energije.2.1 m c q (e₀ * U) ε f.poz_m hc hU hε e
  have hp : 0 < p := by rw [f.gibalna]; exact mul_pos f.poz_m f.poz_v
  have hh := f.poz_h
  have p2 : p ^ 2 = 2 * m * (e₀ * U) := by rw [f.gibalna, ← f.delo]; ring
  have hε0 : 0 ≤ 1 + ε := by
    by_contra c0
    have : 0 < 2 * m * (e₀ * U) := by rw [← p2]; positivity
    nlinarith [k.2, sq_nonneg q]
  refine ⟨(broglie f).2.2.2.2, ?_, ?_⟩
  · rw [f.broglie]
    exact div_lt_div_of_pos_left hh hp ((sq_lt_sq₀ hp.le hq.le).1 (by rw [p2]; exact k.1))
  · have r : q ≤ √(1 + ε) * p := by
      rw [← Real.sqrt_sq hp.le, ← Real.sqrt_mul hε0]
      exact Real.le_sqrt_of_sq_le (by rw [p2]; linarith [k.2])
    rw [f.broglie, mul_div_assoc', div_le_div_iff₀ hp hq]
    nlinarith

example := izpit_broglie 1 1 1 1 1 _ _ _ (√3) 1 (val_je (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [Real.sq_sqrt (by norm_num)]; norm_num)

/-! ### Naloga 1: Balmerjeve črte in kalij -/

/-- pomozno -/
theorem e_balmer : Nivo 3 - Nivo 2 = 17 / 9 ∧ Nivo 4 - Nivo 2 = 2.55 ∧ Nivo 5 - Nivo 2 = 2.856 ∧ Nivo 6 - Nivo 2 = 136 / 45 := by
  unfold Nivo; norm_num

/-- Naloga 1, korak 1: energije na stotinke eV, valovne dolžine na nanometer.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga1-energije
besedilo: »Energije fotonov so $W_m - W_2 = 13{,}6\,(1/4 - 1/m^2)\,\mathrm{eV}$: za $m = 3$ $1{,}89\,\mathrm{eV}$ ($656\,\mathrm{nm}$), za $m = 4$ $2{,}55\,\mathrm{eV}$ ($486\,\mathrm{nm}$), za $m = 5$ $2{,}86\,\mathrm{eV}$ ($434\,\mathrm{nm}$), za $m = 6$ $3{,}02\,\mathrm{eV}$ ($410\,\mathrm{nm}$).« -/
theorem naloga1_energije : (∀ m : ℕ, Nivo m - Nivo 2 = 13.6 * (1 / 4 - 1 / m ^ 2)) ∧ (|Nivo 3 - Nivo 2 - 1.89| < 0.005 ∧ ∀ lam, Crta 3 2 lam → |lam - 656| < 0.5) ∧
    (Nivo 4 - Nivo 2 = 2.55 ∧ ∀ lam, Crta 4 2 lam → |lam - 486| < 0.5) ∧ (|Nivo 5 - Nivo 2 - 2.86| < 0.005 ∧ ∀ lam, Crta 5 2 lam → |lam - 434| < 0.5) ∧
    (|Nivo 6 - Nivo 2 - 3.02| < 0.005 ∧ ∀ lam, Crta 6 2 lam → |lam - 410| < 0.5) := by
  obtain ⟨a, b, c, d⟩ := e_balmer
  refine ⟨fun m => by unfold Nivo; push_cast; ring, ⟨by rw [a, abs_lt]; norm_num, serije.2.1⟩, ⟨b, serije.2.2.1⟩, ⟨by rw [c, abs_lt]; norm_num, serije.2.2.2.1⟩,
    ⟨by rw [d, abs_lt]; norm_num, serije.2.2.2.2.1⟩⟩

example := naloga1_energije.2.1.2 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)
example := naloga1_energije.2.2.1.2 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)
example := naloga1_energije.2.2.2.1.2 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)
example := naloga1_energije.2.2.2.2.2 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Naloga 1, korak 2: od črt m = 3, 4, 5, 6 elektrone izbijajo natanko 4, 5, 6.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga1-mejna
besedilo: »Mejna valovna dolžina kalija: $\lambda_0 = 1240/2{,}30\,\mathrm{nm} \approx 539\,\mathrm{nm}$. Elektrone izbijajo črte $486$, $434$ in $410\,\mathrm{nm}$; rdeča $656\,\mathrm{nm}$ jih ne, ne glede na jakost, ker en foton preda energijo enemu elektronu.« -/
theorem naloga1_mejna : |(1240 / 2.3 : ℝ) - 539| < 0.5 ∧ (∀ lam : ℝ, 0 < lam → ((Izbiti (1240 / lam) 2.3).Nonempty ↔ lam ≤ 1240 / 2.3)) ∧
    (Izbiti (Nivo 4 - Nivo 2) 2.3).Nonempty ∧ (Izbiti (Nivo 5 - Nivo 2) 2.3).Nonempty ∧ (Izbiti (Nivo 6 - Nivo 2) 2.3).Nonempty ∧ Izbiti (Nivo 3 - Nivo 2) 2.3 = ∅ := by
  obtain ⟨a, b, c, d⟩ := e_balmer
  rw [a, b, c, d, ← not_nonempty_iff_eq_empty]
  simp only [izbiti_ima]
  refine ⟨by rw [abs_lt]; norm_num, fun lam h => by rw [le_div_iff₀ h, le_div_iff₀ (by norm_num), mul_comm], ?_, ?_, ?_, ?_⟩ <;> norm_num

example := naloga1_mejna.2.1 486 (by norm_num)

/-- Naloga 1, korak 3: najhitrejši elektroni med vsemi, ki jih izbijejo črte m = 3, 4, 5, 6; zaporna napetost za vse skupaj (e₀ = 1).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga1-zaporna
besedilo: »Zaporno napetost določajo najhitrejši elektroni, torej fotoni z največjo energijo ($410\,\mathrm{nm}$): $W_{k,\max} = 3{,}02 - 2{,}30 = 0{,}72\,\mathrm{eV}$, $U_z = 0{,}72\,\mathrm{V}$.« -/
theorem naloga1_zaporna (K U : ℝ) (hK : IsGreatest {K | ∃ m : ℕ, 3 ≤ m ∧ m ≤ 6 ∧ K ∈ Izbiti (Nivo m - Nivo 2) 2.3} K)
    (hU : IsLeast {U : ℝ | ∀ m : ℕ, 3 ≤ m → m ≤ 6 → ∀ K ∈ Izbiti (Nivo m - Nivo 2) 2.3, K ≤ 1 * U} U) :
    K = Nivo 6 - Nivo 2 - 2.3 ∧ (3.02 - 2.3 : ℝ) = 0.72 ∧ |K - 0.72| < 0.005 ∧ U = K ∧ |U - 0.72| < 0.005 := by
  obtain ⟨-, -, -, d⟩ := e_balmer
  have g : Nivo 6 - Nivo 2 - 2.3 ∈ Izbiti (Nivo 6 - Nivo 2) 2.3 := (najvecja.2 ⟨by rw [d]; norm_num, rfl⟩).1
  have a : K = Nivo 6 - Nivo 2 - 2.3 := by
    refine le_antisymm ?_ (hK.2 ⟨6, by norm_num, le_rfl, g⟩)
    obtain ⟨m, h3, h6, -, x, hx, e⟩ := hK.1
    rcases h6.eq_or_lt with rfl | h6
    · linarith
    · linarith [nivo_raste (by omega) h6]
  have b : U = K := by
    refine le_antisymm (hU.2 fun m h3 h6 k hk => ?_) ?_
    · rw [one_mul]; exact hK.2 ⟨m, h3, h6, hk⟩
    · have := hU.1 6 (by norm_num) le_rfl _ g
      rw [a]; linarith
  have q : |K - 0.72| < 0.005 := by rw [a, d, abs_lt]; norm_num
  exact ⟨a, by norm_num, q, b, by rw [b]; exact q⟩

/-- Največja energija in zaporna napetost obstajata.
pomozno -/
theorem kalij_je : IsGreatest {K | ∃ m : ℕ, 3 ≤ m ∧ m ≤ 6 ∧ K ∈ Izbiti (Nivo m - Nivo 2) 2.3} (Nivo 6 - Nivo 2 - 2.3) ∧
    IsLeast {U : ℝ | ∀ m : ℕ, 3 ≤ m → m ≤ 6 → ∀ K ∈ Izbiti (Nivo m - Nivo 2) 2.3, K ≤ 1 * U} (Nivo 6 - Nivo 2 - 2.3) := by
  obtain ⟨-, -, -, d⟩ := e_balmer
  have g : Nivo 6 - Nivo 2 - 2.3 ∈ Izbiti (Nivo 6 - Nivo 2) 2.3 := (najvecja.2 ⟨by rw [d]; norm_num, rfl⟩).1
  have u : ∀ m : ℕ, 3 ≤ m → m ≤ 6 → ∀ K ∈ Izbiti (Nivo m - Nivo 2) 2.3, K ≤ Nivo 6 - Nivo 2 - 2.3 := by
    rintro m h3 h6 K ⟨-, x, hx, e⟩
    rcases h6.eq_or_lt with rfl | h6
    · linarith
    · linarith [nivo_raste (by omega) h6]
  refine ⟨⟨⟨6, by norm_num, le_rfl, g⟩, ?_⟩, ⟨fun m h3 h6 K hK => by rw [one_mul]; exact u m h3 h6 K hK, fun U hU => ?_⟩⟩
  · rintro K ⟨m, h3, h6, hK⟩; exact u m h3 h6 K hK
  · have := hU 6 (by norm_num) le_rfl _ g; linarith

example := naloga1_zaporna _ _ kalij_je.1 kalij_je.2

/-- pomozno -/
theorem kor_p : |√(2 * meK * (e0K * 0.72)) - 4.5843 * 10 ^ (-25 : ℤ)| < 0.0001 * 10 ^ (-25 : ℤ) := by
  unfold meK e0K; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 1, korak 4: elektron s kinetično energijo 0,72 eV.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga1-gibalna
besedilo: »Gibalna količina: $p = \sqrt{2m_eW_{k,\max}} = \sqrt{2 \cdot 9{,}11 \cdot 10^{-31} \cdot 0{,}72 \cdot 1{,}602 \cdot 10^{-19}}\,\mathrm{kg\,m/s} \approx 4{,}58 \cdot 10^{-25}\,\mathrm{kg\,m/s}$; energijo smo pretvorili v joule.« -/
theorem naloga1_gibalna (v p lam : ℝ) (f : Val hK meK e0K 0.72 v p lam) : p = √(2 * meK * (1 / 2 * meK * v ^ 2)) ∧
    p = √(2 * (9.11 * 10 ^ (-31 : ℤ)) * (0.72 * (1.602 * 10 ^ (-19 : ℤ)))) ∧ |p - 4.58 * 10 ^ (-25 : ℤ)| < 0.005 * 10 ^ (-25 : ℤ) := by
  have b := abs_lt.1 kor_p
  have a := (broglie f).2.1
  refine ⟨by rw [f.delo]; exact a, by rw [a]; unfold meK e0K; congr 1; ring, ?_⟩
  rw [← a] at b
  rw [abs_lt]; norm_num at *; constructor <;> linarith

example := naloga1_gibalna _ _ _ (val_je konst.1 konst.2.2.2.1 konst.2.2.1 (by norm_num))

/-- Naloga 1, korak 5 (z zaokroženo in z natančno gibalno količino) in preizkus s konstanto 1,23 nm.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga1-valovna
besedilo: »$\lambda_e = h/p = 6{,}626 \cdot 10^{-34}/4{,}58 \cdot 10^{-25}\,\mathrm{m} \approx 1{,}45 \cdot 10^{-9}\,\mathrm{m}$ (preizkus: $1{,}23/\sqrt{0{,}72}\,\mathrm{nm} \approx 1{,}45\,\mathrm{nm}$ ✓).« -/
theorem naloga1_valovna (v p lam : ℝ) (f : Val hK meK e0K 0.72 v p lam) : lam = hK / p ∧ |(6.626 * 10 ^ (-34 : ℤ) / (4.58 * 10 ^ (-25 : ℤ)) : ℝ) - 1.45 * 10 ^ (-9 : ℤ)| < 0.005 * 10 ^ (-9 : ℤ) ∧
    |lam - 1.45 * 10 ^ (-9 : ℤ)| < 0.005 * 10 ^ (-9 : ℤ) ∧ |1.23 / √0.72 - 1.45| < 0.005 := by
  have b := abs_lt.1 kor_p
  rw [← (broglie f).2.1] at b
  have hp : 0 < p := by rw [f.gibalna]; exact mul_pos f.poz_m f.poz_v
  refine ⟨f.broglie, by rw [abs_lt]; norm_num, ?_, ?_⟩
  · rw [f.broglie]; unfold hK
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hp, div_lt_iff₀ hp]
    norm_num at *; constructor <;> linarith
  · have k := abs_lt.1 (kor 0.72 0.84853 0.00001 (by norm_num) (by norm_num) (by norm_num) (by norm_num))
    have s : 0 < √0.72 := by positivity
    generalize √0.72 = x at *
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ s, div_lt_iff₀ s]
    constructor <;> linarith

example := naloga1_valovna _ _ _ (val_je konst.1 konst.2.2.2.1 konst.2.2.1 (by norm_num))

/-- pomozno -/
theorem nivo_lim : Tendsto Nivo atTop (𝓝 0) := Tendsto.div_atTop tendsto_const_nhds ((tendsto_pow_atTop two_ne_zero).comp tendsto_natCast_atTop_atTop)

/-- Naloga 1, korak 6: meja serije kot limita energij in valovnih dolžin; ionizacija iz n = 2 (stanje z energijo 0).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga1-meja
besedilo: »Meja Balmerjeve serije je prehod z $m \to \infty$ na $n = 2$; foton nosi $3{,}40\,\mathrm{eV}$, kar je tudi ionizacijska energija iz $n = 2$, in ima $\lambda_{\infty 2} = 1240/3{,}40\,\mathrm{nm} \approx 365\,\mathrm{nm}$ (bližnji UV).« -/
theorem naloga1_meja : Tendsto (fun m => Nivo m - Nivo 2) atTop (𝓝 3.4) ∧ 0 - Nivo 2 = 3.4 ∧ Tendsto (fun m => 1240 / (Nivo m - Nivo 2)) atTop (𝓝 (1240 / 3.4)) ∧
    |(1240 / 3.4 : ℝ) - 365| < 0.5 ∧ (1240 / 3.4 : ℝ) < 400 := by
  have e : 0 - Nivo 2 = 3.4 := by norm_num [Nivo]
  have a : Tendsto (fun m => Nivo m - Nivo 2) atTop (𝓝 3.4) := by rw [← e]; exact nivo_lim.sub_const _
  exact ⟨a, e, tendsto_const_nhds.div a (by norm_num), by rw [abs_lt]; norm_num, by norm_num⟩

/-- Naloga 1, korak 7: za vse Balmerjeve črte skupaj je 1,10 V najmanjša napetost, ki ustavi vse elektrone; pri meji serije je največja kinetična energija 1,10 eV.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga1-meja-zaporna
besedilo: »Tedaj bi bilo $W_{k,\max} = 3{,}40 - 2{,}30 = 1{,}10\,\mathrm{eV}$ in $U_z = 1{,}10\,\mathrm{V}$.« -/
theorem naloga1_meja_zaporna : (∀ K, IsGreatest (Izbiti 3.4 2.3) K ↔ K = 3.4 - 2.3) ∧ (3.4 - 2.3 : ℝ) = 1.1 ∧ (∀ U, Zaporna 1 3.4 2.3 U ↔ U = 1.1) ∧
    IsLeast {U : ℝ | ∀ m : ℕ, 2 < m → ∀ K ∈ Izbiti (Nivo m - Nivo 2) 2.3, K ≤ 1 * U} 1.1 := by
  refine ⟨fun K => ?_, by norm_num, fun U => ?_, ⟨?_, fun U hU => ?_⟩⟩
  · rw [najvecja]; exact and_iff_right (by norm_num)
  · rw [zaporna one_pos (by norm_num)]; norm_num
  · rintro m hm K ⟨-, x, hx, e⟩
    have := (serija hm (by norm_num)).2
    norm_num at *; linarith
  · have k := le_of_tendsto (naloga1_meja.1.sub_const 2.3) (eventually_atTop.2 ⟨4, fun m h => (?_ : Nivo m - Nivo 2 - 2.3 ≤ U)⟩)
    · norm_num at *; linarith
    · have q : 2.3 ≤ Nivo m - Nivo 2 := by
        have := e_balmer.2.1
        rcases h.eq_or_lt with e | e
        · rw [← e, this]; norm_num
        · have := nivo_raste (by norm_num) e; norm_num at *; linarith
      have := hU m (by omega) _ (najvecja.2 ⟨q, rfl⟩).1
      linarith

/-! ### Naloga 2: Bohrov model -/

/-- Naloga 2, korak 2: elektron na krožnici s polmerom r in hitrostjo v; velikost sile m a je Coulombova natanko tedaj, ko velja zapisana enačba.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga2-sila
besedilo: »Jedro miruje ($m_p \gg m_e$), Coulombova sila je centripetalna: $\dfrac{e_0^2}{4\pi\varepsilon_0r^2} = \dfrac{m_ev^2}{r}$.« -/
theorem naloga2_sila (e₀ ε₀ m r v t : ℝ) (hm : 0 < m) (hr : 0 < r) :
    m * ‖deriv (deriv (lega r (v / r))) t‖ = e₀ ^ 2 / (4 * π * ε₀ * r ^ 2) ↔ e₀ ^ 2 / (4 * π * ε₀ * r ^ 2) = m * v ^ 2 / r := by
  rw [(lega_odvoda r (v / r)).2, norm_mul, lega_norma r _ t hr.le]
  have : ‖-((v / r : ℝ) : ℂ) ^ 2‖ = (v / r) ^ 2 := by rw [norm_neg, norm_pow, Complex.norm_real, Real.norm_eq_abs, sq_abs]
  rw [this, show m * ((v / r) ^ 2 * r) = m * v ^ 2 / r by field_simp, eq_comm]

example := naloga2_sila 1 1 1 2 3 0 (by norm_num) (by norm_num)

/-- Naloga 2, korak 3.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga2-polmer
besedilo: »Iz postulata (1) je $v = n\hbar/(m_er)$; vstavimo in dobimo $\dfrac{e_0^2}{4\pi\varepsilon_0} = \dfrac{n^2\hbar^2}{m_er}$, torej $r_n = \dfrac{4\pi\varepsilon_0\hbar^2}{m_ee_0^2}\,n^2 = n^2 \cdot 0{,}0529\,\mathrm{nm}$.« -/
theorem naloga2_polmer (e₀ ε₀ m h : ℝ) (n : ℕ) (r v : ℝ) (he : 0 < e₀) (hε : 0 < ε₀) (hm : 0 < m) (b : Bohr 1 e₀ ε₀ m h n r v) :
    v = n * (h / (2 * π)) / (m * r) ∧ e₀ ^ 2 / (4 * π * ε₀) = n ^ 2 * (h / (2 * π)) ^ 2 / (m * r) ∧ r = 4 * π * ε₀ * (h / (2 * π)) ^ 2 / (m * e₀ ^ 2) * n ^ 2 ∧
      |4 * π * epsK * (hK / (2 * π)) ^ 2 / (meK * e0K ^ 2) - 0.0529 * nm| < 0.00005 * nm := by
  have hr := b.poz_r
  have hp := pi_pos
  obtain ⟨a, c, -⟩ := bohrov_model e₀ ε₀ m h n r v he hε hm b
  refine ⟨a, ?_, c, by have := polmer; rwa [one_mul] at this⟩
  rw [← mul_pow, ← b.vrtilna]
  have := b.sila
  rw [one_mul] at this
  field_simp at this ⊢; linarith

example := naloga2_polmer 1 1 1 1 3 _ _ (by norm_num) (by norm_num) (by norm_num) (bohr_je 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Naloga 2, korak 4: W_p je delo proti Coulombovi sili iz neskončnosti (odvod −e₀²/(4πε₀r) po r je sila).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga2-energija
besedilo: »Iz koraka 2 je $W_k = \tfrac{1}{2}m_ev^2 = \dfrac{e_0^2}{8\pi\varepsilon_0r}$, potencialna energija pa $W_p = -\dfrac{e_0^2}{4\pi\varepsilon_0r}$; skupaj $W_n = -\dfrac{e_0^2}{8\pi\varepsilon_0r_n} = -\dfrac{m_ee_0^4}{8\varepsilon_0^2h^2}\,\dfrac{1}{n^2}$.« -/
theorem naloga2_energija (e₀ ε₀ m h : ℝ) (n : ℕ) (r v : ℝ) (he : 0 < e₀) (hε : 0 < ε₀) (hm : 0 < m) (b : Bohr 1 e₀ ε₀ m h n r v) :
    1 / 2 * m * v ^ 2 = e₀ ^ 2 / (8 * π * ε₀ * r) ∧ HasDerivAt (fun x => -(e₀ ^ 2 / (4 * π * ε₀ * x))) (e₀ ^ 2 / (4 * π * ε₀ * r ^ 2)) r ∧
      1 / 2 * m * v ^ 2 + -(e₀ ^ 2 / (4 * π * ε₀ * r)) = -(e₀ ^ 2 / (8 * π * ε₀ * r)) ∧ -(e₀ ^ 2 / (8 * π * ε₀ * r)) = -(m * e₀ ^ 4 / (8 * ε₀ ^ 2 * h ^ 2)) * (1 / n ^ 2) := by
  obtain ⟨-, -, c, d, e, -⟩ := bohrov_model e₀ ε₀ m h n r v he hε hm b
  have hr := b.poz_r
  have hp := pi_pos
  refine ⟨c, ?_, d, e⟩
  have q := ((hasDerivAt_inv hr.ne').const_mul (-(e₀ ^ 2 / (4 * π * ε₀))))
  refine (q.congr_deriv (by field_simp)).congr_of_eventuallyEq (Eventually.of_forall fun x => ?_)
  simp only; rw [mul_comm (4 * π * ε₀) x, ← div_div, div_right_comm, div_eq_mul_inv (e₀ ^ 2 / (4 * π * ε₀)) x]; ring

example := naloga2_energija 1 1 1 1 3 _ _ (by norm_num) (by norm_num) (by norm_num) (bohr_je 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Naloga 2, korak 5.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga2-stevilsko
besedilo: »Številsko: $\dfrac{m_ee_0^4}{8\varepsilon_0^2h^2} = \dfrac{9{,}11 \cdot 10^{-31} \cdot (1{,}602 \cdot 10^{-19})^4}{8 \cdot (8{,}85 \cdot 10^{-12})^2 \cdot (6{,}626 \cdot 10^{-34})^2}\,\mathrm{J} \approx 2{,}18 \cdot 10^{-18}\,\mathrm{J} \approx 13{,}6\,\mathrm{eV}$.« -/
theorem naloga2_stevilsko : meK * e0K ^ 4 / (8 * epsK ^ 2 * hK ^ 2) =
      9.11 * 10 ^ (-31 : ℤ) * (1.602 * 10 ^ (-19 : ℤ)) ^ 4 / (8 * (8.85 * 10 ^ (-12 : ℤ)) ^ 2 * (6.626 * 10 ^ (-34 : ℤ)) ^ 2) ∧
    |meK * e0K ^ 4 / (8 * epsK ^ 2 * hK ^ 2) - 2.18 * 10 ^ (-18 : ℤ)| < 0.005 * 10 ^ (-18 : ℤ) ∧ |meK * e0K ^ 4 / (8 * epsK ^ 2 * hK ^ 2) / e0K - 13.6| < 0.05 := by
  refine ⟨rfl, ryd.trans (by norm_num), ryd_ev.trans (by norm_num)⟩

/-- Naloga 2, korak 6 (hc = 1240 eV nm).
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga2-rydberg
besedilo: »Po postulatu (2) je $hc/\lambda = W_m - W_n = 13{,}6\,\mathrm{eV}\,(1/n^2 - 1/m^2)$ za $m > n$, kar je Rydbergova formula z $R_\infty = 13{,}6\,\mathrm{eV}/(hc) \approx 1{,}097 \cdot 10^7\,\mathrm{m^{-1}}$.« -/
theorem naloga2_rydberg (m n : ℕ) (lam : ℝ) (hn : 0 < n) (hmn : n < m) :
    1240 / lam = Nivo m - Nivo n ↔ 1 / lam = 13.6 / 1240 * (1 / n ^ 2 - 1 / m ^ 2) ∧ Nivo m - Nivo n = 13.6 * (1 / n ^ 2 - 1 / m ^ 2) ∧ 0 < lam ∧
      |(13.6 / 1240 / nm : ℝ) - 1.097 * 10 ^ (7 : ℕ)| < 0.0005 * 10 ^ (7 : ℕ) := by
  have a : Nivo m - Nivo n = 13.6 * (1 / n ^ 2 - 1 / m ^ 2) := by unfold Nivo; ring
  constructor
  · intro e
    refine ⟨?_, a, ?_, by unfold nm; rw [abs_lt]; norm_num⟩
    · rw [show 1 / lam = 1240 / lam / 1240 by ring, e, a]; ring
    · have := nivo_raste hn hmn
      have : 0 < 1240 / lam := by rw [e]; linarith
      by_contra c
      linarith [div_nonpos_of_nonneg_of_nonpos (show (0 : ℝ) ≤ 1240 by norm_num) (not_lt.1 c)]
  · rintro ⟨e, -⟩
    rw [show 1240 / lam = 1240 * (1 / lam) by ring, e, a]; ring

example := naloga2_rydberg 3 2 656 (by norm_num) (by norm_num)

/-- Naloga 2, korak 7: energija 0 je meja nivojev; razlika do osnovnega stanja je 13,6 eV in nobeno vezano stanje je ne doseže.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga2-ionizacija
besedilo: »Ionizacija iz osnovnega stanja je prehod z $W_1 = -13{,}6\,\mathrm{eV}$ v $W_\infty = 0$ (prost mirujoč elektron), zato je potrebna energija $13{,}6\,\mathrm{eV}$.« -/
theorem naloga2_ionizacija : Nivo 1 = -13.6 ∧ Tendsto Nivo atTop (𝓝 0) ∧ 0 - Nivo 1 = 13.6 ∧ ∀ m : ℕ, 1 < m → Nivo m - Nivo 1 < 13.6 := by
  refine ⟨by norm_num [Nivo], nivo_lim, by norm_num [Nivo], fun m hm => ?_⟩
  have := (serija hm one_pos).2
  norm_num at *; linarith

example := naloga2_ionizacija.2.2.2 2 (by norm_num)

/-- Naloga 2, odgovor: polmeri, nivoji, Rydbergova formula in ionizacijska energija.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#naloga2-odgovor
besedilo: »Odgovor: $r_n = n^2 \cdot 0{,}0529\,\mathrm{nm}$, $W_n = -13{,}6\,\mathrm{eV}/n^2$, $1/\lambda = R_\infty(1/n^2 - 1/m^2)$ z $R_\infty \approx 1{,}097 \cdot 10^7\,\mathrm{m^{-1}}$; ionizacijska energija je $-W_1 = 13{,}6\,\mathrm{eV}$.« -/
theorem naloga2_odgovor (n : ℕ) (r v : ℝ) (hn : 0 < n) (b : Bohr 1 e0K epsK meK hK n r v) :
    |r - n ^ 2 * (0.0529 * nm)| < n ^ 2 * (0.00005 * nm) ∧ |(1 / 2 * meK * v ^ 2 + -(1 * e0K ^ 2 / (4 * π * epsK * r))) / e0K - Nivo n| < 0.05 / (n : ℝ) ^ 2 ∧
      (∀ (m : ℕ) (lam : ℝ), Crta m n lam → 1 / lam = 13.6 / 1240 * (1 / n ^ 2 - 1 / m ^ 2)) ∧ |(13.6 / 1240 / nm : ℝ) - 1.097 * 10 ^ (7 : ℕ)| < 0.0005 * 10 ^ (7 : ℕ) ∧ -Nivo 1 = 13.6 := by
  have h0 : (0 : ℝ) < (n : ℝ) ^ 2 := by have : (0 : ℝ) < n := by exact_mod_cast hn
                                        positivity
  refine ⟨?_, vodik_nivoji n r v hn b, fun m lam h => (rydberg m n lam h).2.1, by unfold nm; rw [abs_lt]; norm_num, by norm_num [Nivo]⟩
  rw [(bohr one_pos konst.2.2.1 konst.2.2.2.2 konst.2.2.2.1 b).1, mul_comm _ ((n : ℝ) ^ 2), ← mul_sub, abs_mul, abs_of_pos h0]
  exact mul_lt_mul_of_pos_left polmer h0

example := naloga2_odgovor 2 _ _ (by norm_num) (bohr_je 2 (by norm_num) konst.2.2.1 konst.2.2.2.2 konst.2.2.2.1 konst.1 (by norm_num))

/-! ## Drugače: Bolj natančno -/

/-- Polmeri in nivoji z vstavljenimi konstantami.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#bohr-stevilsko
besedilo: »$$r_n = \frac{4\pi\varepsilon_0\hbar^2}{m_ee_0^2}\,n^2 = n^2 \cdot 0{,}0529\,\mathrm{nm}, \qquad W_n = -\frac{m_ee_0^4}{8\varepsilon_0^2h^2}\,\frac{1}{n^2} = -\frac{13{,}6\,\mathrm{eV}}{n^2}.$$« -/
theorem bohr_stevilsko (n : ℕ) (r v : ℝ) (hn : 0 < n) (b : Bohr 1 e0K epsK meK hK n r v) :
    r = 4 * π * epsK * (hK / (2 * π)) ^ 2 / (meK * e0K ^ 2) * n ^ 2 ∧ |r - n ^ 2 * (0.0529 * nm)| < n ^ 2 * (0.00005 * nm) ∧
      1 / 2 * meK * v ^ 2 + -(1 * e0K ^ 2 / (4 * π * epsK * r)) = -(meK * e0K ^ 4 / (8 * epsK ^ 2 * hK ^ 2)) * (1 / n ^ 2) ∧
      |(1 / 2 * meK * v ^ 2 + -(1 * e0K ^ 2 / (4 * π * epsK * r))) / e0K - Nivo n| < 0.05 / (n : ℝ) ^ 2 := by
  obtain ⟨-, a, -, d, e, -⟩ := bohrov_model _ _ _ _ _ _ _ konst.2.2.1 konst.2.2.2.2 konst.2.2.2.1 b
  obtain ⟨x, y, -⟩ := naloga2_odgovor n r v hn b
  exact ⟨a, x, by rw [one_mul, d, e], y⟩

example := bohr_stevilsko 2 _ _ (by norm_num) (bohr_je 2 (by norm_num) konst.2.2.1 konst.2.2.2.2 konst.2.2.2.1 konst.1 (by norm_num))

/-- pomozno -/
theorem kor_2n : |√(2 * meK * (e0K * 3.4)) - 9.962 * 10 ^ (-25 : ℤ)| < 0.001 * 10 ^ (-25 : ℤ) := by
  unfold meK e0K; exact kor _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Preizkus za n = 2: obseg s polmerom 0,212 nm (= 4 · 0,0529 nm), valovna dolžina pri 3,40 eV; na natančni obseg gresta točno dve valovni dolžini.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#preizkus-dva
besedilo: »Preizkus za $n = 2$: obseg $2\pi \cdot 0{,}212\,\mathrm{nm} \approx 1{,}33\,\mathrm{nm}$, de Brogliejeva valovna dolžina elektrona s kinetično energijo $3{,}40\,\mathrm{eV}$ pa je $0{,}665\,\mathrm{nm}$: na obseg gresta točno dve.« -/
theorem preizkus_dva (v p lam : ℝ) (f : Val hK meK e0K 3.4 v p lam) : |(2 ^ 2 * 0.0529 : ℝ) - 0.212| < 0.0005 ∧ |2 * π * 0.212 - 1.33| < 0.005 ∧ |lam / nm - 0.665| < 0.0005 ∧
    (2 * 0.665 : ℝ) = 1.33 ∧ ∀ e₀ ε₀ m h r w : ℝ, 0 < m → Bohr 1 e₀ ε₀ m h 2 r w → 2 * π * r = 2 * (h / (m * w)) := by
  have b := abs_lt.1 kor_2n
  rw [← (broglie f).2.1] at b
  have hp : 0 < p := by rw [f.gibalna]; exact mul_pos f.poz_m f.poz_v
  have q := pi_meji
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith, ?_, by norm_num, fun e₀ ε₀ m h r w hm B => ?_⟩
  · rw [f.broglie]; unfold hK nm
    rw [abs_lt, div_div, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
    norm_num at *; constructor <;> linarith
  · have := (stojece_valovanje m w r h 2 hm B.poz_v).1 B.vrtilna
    exact_mod_cast this

example := preizkus_dva _ _ _ (val_je konst.1 konst.2.2.2.1 konst.2.2.1 (by norm_num))

/-- Iz neenačbe Δx Δp ≥ ħ/2 pri Δx = 0,1 nm sledi spodnja meja za Δp; kinetična energija (Δp)²/(2m) pri tej meji je med 0,5 in 1,5 eV.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#nedolocenost
besedilo: »Elektron, omejen na $\Delta x \approx 0{,}1\,\mathrm{nm}$, ima $\Delta p \approx 5 \cdot 10^{-25}\,\mathrm{kg\,m/s}$ in kinetično energijo reda elektronvolta« -/
theorem nedolocenost (dp : ℝ) (h : hK / (2 * π) / 2 ≤ 0.1 * nm * dp) : hK / (2 * π) / 2 / (0.1 * nm) ≤ dp ∧ |hK / (2 * π) / 2 / (0.1 * nm) - 5 * 10 ^ (-25 : ℤ)| < 0.5 * 10 ^ (-25 : ℤ) ∧
    |(hK / (2 * π) / 2 / (0.1 * nm)) ^ 2 / (2 * meK) / e0K - 1| < 0.5 := by
  have q := pi_meji
  have hp := pi_pos
  have hn : 0 < nm := by unfold nm; positivity
  have k : 5.2 * 10 ^ (-25 : ℤ) < hK / (2 * π) / 2 / (0.1 * nm) ∧ hK / (2 * π) / 2 / (0.1 * nm) < 5.3 * 10 ^ (-25 : ℤ) := by
    rw [div_div, div_div]; unfold hK nm
    rw [lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
    norm_num; constructor <;> linarith
  refine ⟨by rw [div_le_iff₀ (by positivity)]; linarith, ?_, ?_⟩
  · generalize hK / (2 * π) / 2 / (0.1 * nm) = x at *
    rw [abs_lt]; norm_num at *; constructor <;> linarith
  · generalize hK / (2 * π) / 2 / (0.1 * nm) = x at *
    have h1 : (5.2 * 10 ^ (-25 : ℤ)) ^ 2 < x ^ 2 := by gcongr; exact k.1
    have h2 : x ^ 2 < (5.3 * 10 ^ (-25 : ℤ)) ^ 2 := by have := k.1; have : 0 < x := lt_trans (by positivity) this
                                                       gcongr; exact k.2
    unfold meK e0K
    rw [abs_lt, div_div, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
    norm_num at *; constructor <;> linarith

example := nedolocenost (hK / (2 * π) / 2 / (0.1 * nm)) (by have : nm ≠ 0 := by unfold nm; norm_num
                                                            field_simp; norm_num)

/-- Delec v škatli: stoječe valovanje sin(2πx/λ), ki je na robu x = L nič, ima L = nλ/2; od tod energije.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#skatla
besedilo: »ima stoječe valovanje z $L = n\lambda/2$. Iz $p = h/\lambda$ dobimo $W_n = \frac{p^2}{2m} = \frac{n^2h^2}{8mL^2}$« -/
theorem skatla (h m L lam : ℝ) (hm : 0 < m) (hL : 0 < L) (hl : 0 < lam) (hh : 0 < h) :
    (sin (2 * π * L / lam) = 0 ↔ ∃ n : ℕ, 0 < n ∧ L = n * lam / 2) ∧ ∀ (n : ℕ) (p W : ℝ), 0 < n → L = n * lam / 2 → p = h / lam → W = p ^ 2 / (2 * m) → W = n ^ 2 * h ^ 2 / (8 * m * L ^ 2) := by
  have hp := pi_pos
  constructor
  · rw [Real.sin_eq_zero_iff]
    constructor
    · rintro ⟨k, e⟩
      have e' : (k : ℝ) = 2 * L / lam := by
        refine mul_right_cancel₀ hp.ne' ?_
        rw [e]; ring
      have hk : 0 < k := by have : (0 : ℝ) < k := by rw [e']; positivity
                            exact_mod_cast this
      obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hk.le
      refine ⟨n, by exact_mod_cast hk, ?_⟩
      have : (n : ℝ) = 2 * L / lam := by exact_mod_cast e'
      rw [this]; field_simp
    · rintro ⟨n, -, e⟩
      exact ⟨n, by rw [e]; push_cast; field_simp⟩
  · rintro n p W hn e rfl rfl
    have : (0 : ℝ) < n := by exact_mod_cast hn
    rw [e]; field_simp; norm_num

example := (skatla 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 2 1 (1 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Comptonov pojav: foton (energija hc/λ, gibalna količina h/λ v smeri x) se siplje na mirujočem elektronu za kot θ; elektron dobi energijo E in gibalno količino (a, b), zanj velja
relativistična energijska enačba. Ohranitev energije in gibalne količine dasta premik valovne dolžine.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#compton
besedilo: »se valovna dolžina poveča za $\Delta\lambda = \frac{h}{m_ec}(1 - \cos\vartheta)$. Dobimo ga iz ohranitve energije in **gibalne količine** fotona $p = h/\lambda$« -/
theorem compton (h c m lam lam' th E a b : ℝ) (hh : 0 < h) (hc : 0 < c) (hm : 0 < m) (hl : 0 < lam) (hl' : 0 < lam') (e1 : h * c / lam + m * c ^ 2 = h * c / lam' + E)
    (e2 : h / lam = h / lam' * cos th + a) (e3 : 0 = h / lam' * sin th + b) (e4 : E ^ 2 = (a ^ 2 + b ^ 2) * c ^ 2 + m ^ 2 * c ^ 4) :
    lam' - lam = h / (m * c) * (1 - cos th) ∧ lam ≤ lam' := by
  have s := sin_sq_add_cos_sq th
  have ha : a = h / lam - h / lam' * cos th := by linarith
  have hb : b = -(h / lam' * sin th) := by linarith
  have hE : E = h / lam * c + m * c ^ 2 - h / lam' * c := by rw [mul_div_right_comm, mul_div_right_comm] at e1; linarith
  have k : m * c * (h / lam - h / lam') = h / lam * (h / lam') * (1 - cos th) := by
    rw [ha, hb, hE] at e4
    refine mul_left_cancel₀ (show 2 * c ^ 2 ≠ 0 by positivity) ?_
    linear_combination e4 + (h / lam') ^ 2 * c ^ 2 * s
  have r : lam' - lam = h / (m * c) * (1 - cos th) := by
    field_simp at k ⊢; linarith
  refine ⟨r, ?_⟩
  have : 0 ≤ h / (m * c) * (1 - cos th) := mul_nonneg (by positivity) (by linarith [cos_le_one th])
  linarith

example := compton 1 1 1 1 3 π (5 / 3) (4 / 3) 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by rw [cos_pi]; norm_num) (by rw [sin_pi]; norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Napačna izbira 0,50 eV je λ/(hc); pri krajši valovni dolžini je energija večja.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz1-obrnjeno
besedilo: »Razmerje si obrnil: izračunal si $\lambda/(hc)$; energija fotona je $hc/\lambda$, zato je pri krajši valovni dolžini večja.« -/
theorem kviz1_obrnjeno (h c ν W p : ℝ) (hc : h * c = 1240) (f : Foton h c ν 620 W p) :
    (620 / (h * c) = 0.5 ∧ W = h * c / 620 ∧ W ≠ 0.5) ∧ ∀ a b : ℝ, 0 < a → a < b → 1240 / b < 1240 / a := by
  have a := (foton f).2.2.1
  refine ⟨⟨by rw [hc]; norm_num, a, by rw [a, hc]; norm_num⟩, fun a b ha hab => div_lt_div_of_pos_left (by norm_num) ha hab⟩

example := kviz1_obrnjeno 1240 1 _ _ _ (by norm_num) (foton_je (by norm_num) (by norm_num) (by norm_num))
example := (kviz1_obrnjeno 1240 1 _ _ _ (by norm_num) (foton_je (by norm_num) (by norm_num) (by norm_num))).2 1 2 (by norm_num) (by norm_num)

/-- Napačna izbira 1,24 eV: 1240 eV nm = 1,24 eV μm (1 μm = 1000 nm); toliko ima natanko foton s 1000 nm.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz1-brez-deljenja
besedilo: »To je $hc = 1{,}24\,\mathrm{eV\,\mu m}$ brez deljenja z valovno dolžino $0{,}62\,\mu\mathrm{m}$; tako energijo ima foton z valovno dolžino $1000\,\mathrm{nm}$.« -/
theorem kviz1_brez_deljenja (h c ν W p : ℝ) (hc : h * c = 1240) (f : Foton h c ν 620 W p) :
    h * c = 1.24 * 1000 ∧ (620 : ℝ) = 0.62 * 1000 ∧ W ≠ 1.24 ∧ ∀ ν' lam W' p', Foton h c ν' lam W' p' → (W' = 1.24 ↔ lam = 1000) := by
  refine ⟨by rw [hc]; norm_num, by norm_num, by rw [(foton f).2.2.1, hc]; norm_num, fun ν' lam W' p' f' => ?_⟩
  have := f'.poz_lam
  rw [(foton f').2.2.1, hc, div_eq_iff this.ne']
  constructor <;> intro q <;> norm_num at * <;> linarith

example := kviz1_brez_deljenja 1240 1 _ _ _ (by norm_num) (foton_je (by norm_num) (by norm_num) (by norm_num))

/-- trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz1
besedilo: »$W_f = 1240\,\mathrm{eV\,nm}/620\,\mathrm{nm} = 2{,}0\,\mathrm{eV}$.« -/
theorem kviz1 (h c ν W p : ℝ) (hc : h * c = 1240) (f : Foton h c ν 620 W p) : W = 1240 / 620 ∧ W = 2 := by
  rw [(foton f).2.2.1, hc]; norm_num

example := kviz1 1240 1 _ _ _ (by norm_num) (foton_je (by norm_num) (by norm_num) (by norm_num))

/-- Množica frekvenc, pri katerih elektroni izstopajo, je določena le z izstopnim delom; njena najmanjša vrednost je A/h.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz2-mejna
besedilo: »Mejna frekvenca $\nu_0 = A_i/h$ je lastnost kovine (izstopnega dela), ne svetlobe.« -/
theorem kviz2_mejna (h A : ℝ) (hh : 0 < h) : {ν | (Izbiti (h * ν) A).Nonempty} = Ici (A / h) ∧ IsLeast {ν | (Izbiti (h * ν) A).Nonempty} (A / h) := by
  have a : {ν | (Izbiti (h * ν) A).Nonempty} = Ici (A / h) := by
    ext ν; rw [Set.mem_ofPred_eq, izbiti_ima, mem_Ici, div_le_iff₀' hh]
  exact ⟨a, by rw [a]; exact isLeast_Ici⟩

example := kviz2_mejna 2 3 (by norm_num)

/-- Napačna izbira »podvoji se«.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz3-sorazmernost
besedilo: »Zamenjal si sorazmernost: $\lambda = h/(mv)$ je obratno sorazmerna s hitrostjo, hitrejši delec ima krajšo valovno dolžino.« -/
theorem kviz3_sorazmernost (h m v w : ℝ) (hh : 0 < h) (hm : 0 < m) (hv : 0 < v) (hw : v < w) :
    h / (m * w) < h / (m * v) ∧ h / (m * w) * w = h / (m * v) * v ∧ h / (m * (2 * v)) ≠ 2 * (h / (m * v)) := by
  have hw0 := hv.trans hw
  refine ⟨div_lt_div_of_pos_left hh (by positivity) (by gcongr), by field_simp, fun q => ?_⟩
  field_simp at q; norm_num at q

example := kviz3_sorazmernost 1 2 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz3
besedilo: »$\lambda = h/(mv)$ je obratno sorazmerna s hitrostjo. Na četrtino bi se zmanjšala šele pri štirikratni hitrosti (šestnajstkratni kinetični energiji).« -/
theorem kviz3 (h m v w : ℝ) (hh : 0 < h) (hm : 0 < m) (hv : 0 < v) (hw : 0 < w) :
    h / (m * (2 * v)) = h / (m * v) / 2 ∧ (h / (m * w) = h / (m * v) / 4 ↔ w = 4 * v) ∧ (w = 4 * v ↔ 1 / 2 * m * w ^ 2 = 16 * (1 / 2 * m * v ^ 2)) := by
  refine ⟨by field_simp, ?_, ?_⟩
  · constructor
    · intro e; field_simp at e; linarith
    · rintro rfl; field_simp
  · constructor
    · rintro rfl; ring
    · intro e
      refine (sq_eq_sq₀ hw.le (by positivity)).1 (mul_left_cancel₀ (show 1 / 2 * m ≠ 0 by positivity) ?_)
      linear_combination e

example := kviz3 1 2 3 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Napačna izbira 13,6 eV: razlika do meje n → ∞, ne do nivoja 2.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz4-ionizacija
besedilo: »To je ionizacijska energija, prehod iz $n = 1$ v $n = \infty$; foton nosi razliko nivojev $2$ in $1$.« -/
theorem kviz4_ionizacija : Tendsto (fun n => Nivo n - Nivo 1) atTop (𝓝 13.6) ∧ ∀ E, Nivo 2 = Nivo 1 + E → E = Nivo 2 - Nivo 1 ∧ E ≠ 13.6 := by
  refine ⟨?_, fun E e => ⟨by linarith, fun q => ?_⟩⟩
  · have := nivo_lim.sub_const (Nivo 1)
    rwa [naloga2_ionizacija.2.2.1] at this
  · rw [q] at e; norm_num [Nivo] at e

example := kviz4_ionizacija.2 (Nivo 2 - Nivo 1) (by ring)

/-- Napačna izbira 3,4 eV.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz4-nivo
besedilo: »To je absolutna vrednost energije nivoja $n = 2$, ne razlika nivojev.« -/
theorem kviz4_nivo : |Nivo 2| = 3.4 ∧ Nivo 2 - Nivo 1 ≠ 3.4 := by
  have : Nivo 2 = -3.4 := by norm_num [Nivo]
  refine ⟨by rw [this, abs_neg, abs_of_pos (by norm_num)], by norm_num [Nivo]⟩

/-- trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz4
besedilo: »$W_2 - W_1 = -3{,}4\,\mathrm{eV} - (-13{,}6\,\mathrm{eV}) = 10{,}2\,\mathrm{eV}$, kar ustreza ultravijolični črti z valovno dolžino okoli $122\,\mathrm{nm}$.« -/
theorem kviz4 (lam : ℝ) (h : Crta 2 1 lam) : Nivo 2 - Nivo 1 = -3.4 - -13.6 ∧ (-3.4 - -13.6 : ℝ) = 10.2 ∧ 1240 / lam = 10.2 ∧ |lam - 122| < 0.5 ∧ lam < 400 := by
  have := h.2.2
  refine ⟨by norm_num [Nivo], by norm_num, by norm_num [Nivo] at this; linarith, ?_, (serije.1 2 lam h).2⟩
  rw [(crta.1 h).2.2, abs_lt]; norm_num [Nivo]

example := kviz4 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Prehodi na n = 1.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz5-lyman
besedilo: »prehodi na osnovno stanje imajo veliko energijo (vsaj $10{,}2\,\mathrm{eV}$), zato so njihove črte v ultravijoličnem delu.« -/
theorem kviz5_lyman (m : ℕ) (lam : ℝ) (h : Crta m 1 lam) : 10.2 ≤ 1240 / lam ∧ lam < 400 := by
  have a := (serija h.2.1 one_pos).1
  have := h.2.2
  refine ⟨?_, (serije.1 m lam h).2⟩
  norm_num [Nivo] at *; linarith

example := kviz5_lyman 2 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- Prehodi na n = 3.
trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz5-paschen
besedilo: »prehodi na $n = 3$ dajo fotone pod $1{,}6\,\mathrm{eV}$, ki so že v infrardečem delu.« -/
theorem kviz5_paschen (m : ℕ) (lam : ℝ) (h : Crta m 3 lam) : 1240 / lam < 1.6 ∧ 700 < lam := by
  have a := (serija h.2.1 (by norm_num)).2
  have := h.2.2
  refine ⟨?_, serije.2.2.2.2.2 m lam h⟩
  norm_num at *; linarith

example := kviz5_paschen 4 _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

/-- trditev: UNI-ULFKKT-FIZ/fotoni-in-atomi#kviz5
besedilo: »Balmerjeva serija ima črte pri $656$, $486$, $434$ in $410\,\mathrm{nm}$, torej v vidnem delu.« -/
theorem kviz5 (a b c d : ℝ) (ha : Crta 3 2 a) (hb : Crta 4 2 b) (hc : Crta 5 2 c) (hd : Crta 6 2 d) :
    (|a - 656| < 0.5 ∧ |b - 486| < 0.5 ∧ |c - 434| < 0.5 ∧ |d - 410| < 0.5) ∧ ∀ x ∈ ({a, b, c, d} : Set ℝ), 400 < x ∧ x < 700 := by
  have h1 := serije.2.1 _ ha; have h2 := serije.2.2.1 _ hb; have h3 := serije.2.2.2.1 _ hc; have h4 := serije.2.2.2.2.1 _ hd
  refine ⟨⟨h1, h2, h3, h4⟩, ?_⟩
  rw [abs_lt] at h1 h2 h3 h4
  rintro x (rfl | rfl | rfl | rfl) <;> constructor <;> linarith

example := kviz5 _ _ _ _ (crta.2 ⟨by norm_num, by norm_num, rfl⟩) (crta.2 ⟨by norm_num, by norm_num, rfl⟩) (crta.2 ⟨by norm_num, by norm_num, rfl⟩) (crta.2 ⟨by norm_num, by norm_num, rfl⟩)

end Evklid.Lekcije.UNI_ULFKKT_FIZ.FotoniInAtomi
