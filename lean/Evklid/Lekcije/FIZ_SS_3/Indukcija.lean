/-
vir: content/lessons/FIZ-SS-3/indukcija.md
sha256: 54943a3a65efb9243cc16455c4e948335475136afefe8e91f688825d8013cf59
Model: količine so realna števila v osnovnih enotah SI (T, m², V s, V, s, A, Ω, W, N); predpone so faktorji `ms`, `cm2` ….
Gostota polja je vektor v prostoru, `pretok B n S` = S·⟨B, n⟩ je pretok skozi ravno ploskev s ploščino S in enotsko
pravokotnico n; za računanje je `Fi B S x` = B S cos x° (kot v stopinjah). `Uind N Φ₁ Φ₂ Δt` = N(Φ₂ − Φ₁)/Δt je povprečna
inducirana napetost N zaporednih ovojev po indukcijskem zakonu (brez minusa, kot v lekciji); da je to vsota napetosti
ovojev, je dokazano. Transformator (`Trafo`): napetost vsake tuljave je število ovojev krat ista hitrost spreminjanja
pretoka; idealni transformator: oddano delo = prejeto delo (ohranitev energije brez izgub) je predpostavka. Palica: ploščina zanke je l(x₀ + v t), napetost je odvod pretoka B·S. Kjer lekcija piše »=« za zaokroženo
vrednost, je dokazana meja, ki ustreza zapisanim mestom.
Ni v Leanu: poskusi z magnetom in kazalcem (tabela), Lenzovo pravilo kot izkustveni zakon in smeri polj, tokov in polov (dokazan je
le nasprotni predznak); od kod napetost v žici; izgube v transformatorju; polžev vsadek, učinek toka na živce; zgodba o
Faradayu; risba in simulacija; trenje palice po tirnicah.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.Indukcija

open Real InnerProductGeometry
open scoped RealInnerProductSpace

/-! ## Osnove -/

/-- Prostor. -/
abbrev E3 := EuclideanSpace ℝ (Fin 3)
/-- Milisekunda. -/
noncomputable def ms : ℝ := 1 / 1000
/-- Centimeter. -/
noncomputable def cm : ℝ := 1 / 100
/-- Kvadratni centimeter. -/
noncomputable def cm2 : ℝ := cm ^ 2
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Magnetni pretok skozi ravno ploskev s ploščino S in enotsko pravokotnico n. -/
noncomputable def pretok (B n : E3) (S : ℝ) : ℝ := S * ⟪B, n⟫
/-- Pretok pri kotu x stopinj med poljem in pravokotnico. -/
noncomputable def Fi (B S x : ℝ) : ℝ := B * S * cos (st x)
/-- Povprečna inducirana napetost v tuljavi z N ovoji, ko se pretok skozi en ovoj v času dt spremeni s P na P'. -/
noncomputable def Uind (N P P' dt : ℝ) : ℝ := N * ((P' - P) / dt)
/-- Transformator: skozi vsak ovoj obeh tuljav gre pretok z isto hitrostjo spreminjanja e. -/
structure Trafo (N₁ N₂ U₁ U₂ e : ℝ) : Prop where
  prim : U₁ = N₁ * e
  sek : U₂ = N₂ * e

/-- pomozno -/
theorem pim : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem cos0 : cos (st 0) = 1 := by simp [st]
/-- pomozno -/
theorem cos60 : cos (st 60) = 1 / 2 := by rw [show st 60 = π / 3 by unfold st; ring, cos_pi_div_three]
/-- pomozno -/
theorem cos90 : cos (st 90) = 0 := by rw [show st 90 = π / 2 by unfold st; ring, cos_pi_div_two]
/-- pomozno -/
theorem cos30 : cos (st 30) = √3 / 2 := by rw [show st 30 = π / 6 by unfold st; ring, cos_pi_div_six]
/-- pomozno -/
theorem pretok_kot (B n : E3) (S : ℝ) (hn : ‖n‖ = 1) : pretok B n S = ‖B‖ * S * cos (angle B n) := by
  rw [pretok, ← cos_angle_mul_norm_mul_norm, hn]; ring
/-- pomozno -/
theorem Fi_kot (B n : E3) (S x : ℝ) (hn : ‖n‖ = 1) (h : angle B n = st x) : pretok B n S = Fi ‖B‖ S x := by
  rw [pretok_kot B n S hn, h, Fi]
/-- pomozno -/
theorem Fi0 (B S : ℝ) : Fi B S 0 = B * S := by rw [Fi, cos0, mul_one]
/-- pomozno -/
theorem enota_e : ‖(EuclideanSpace.single 0 1 : E3)‖ = 1 := by simp
/-- pomozno -/
theorem angle_e : angle (EuclideanSpace.single 0 1 : E3) (EuclideanSpace.single 0 1) = 0 := by
  apply angle_self; intro h; have := enota_e; rw [h] at this; simp at this
/-- pomozno -/
theorem trafo_razmerje {N₁ N₂ U₁ U₂ e : ℝ} (h : Trafo N₁ N₂ U₁ U₂ e) (h1 : U₁ ≠ 0) : N₁ ≠ 0 ∧ U₂ / U₁ = N₂ / N₁ := by
  have hN : N₁ ≠ 0 := fun h0 => h1 (by rw [h.prim, h0, zero_mul])
  have he : e ≠ 0 := fun h0 => h1 (by rw [h.prim, h0, mul_zero])
  exact ⟨hN, by rw [h.prim, h.sek]; field_simp⟩

/-! ## Razlaga -/

/-- Razlaga 2: pri polju, pravokotnem na ploskev (vzporednem s pravokotnico), je pretok BS.
trditev: FIZ-SS-3/indukcija#pretok-pravokotno
besedilo: »$$\Phi = B S$$«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem pretok_pravokotno (B n : E3) (S : ℝ) (hn : ‖n‖ = 1) (h : angle B n = 0) : pretok B n S = ‖B‖ * S := by
  rw [pretok_kot B n S hn, h, cos_zero, mul_one]
example := pretok_pravokotno (EuclideanSpace.single 0 1) (EuclideanSpace.single 0 1) 2 enota_e angle_e

/-- Razlaga 2: iz T = N/(A m) in V = J/(A s) = N m/(A s) sledi T m² = V s (enote kot pozitivni faktorji).
trditev: FIZ-SS-3/indukcija#enota-weber
besedilo: »Enota je $\mathrm{T\,m^2} = \mathrm{V\,s}$« -/
theorem enota_weber (Nw A m s : ℝ) (hA : 0 < A) (hm : 0 < m) (hs : 0 < s) :
    Nw / (A * m) * m ^ 2 = Nw * m / (A * s) * s := by field_simp
example := enota_weber 1 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 2: pretok pri kotu α med poljem in pravokotnico na ploskev.
trditev: FIZ-SS-3/indukcija#pretok-kot
besedilo: »$\Phi = B S \cos\alpha$« -/
theorem pretok_pri_kotu (B n : E3) (S α : ℝ) (hn : ‖n‖ = 1) (h : angle B n = α) : pretok B n S = ‖B‖ * S * cos α := by
  rw [pretok_kot B n S hn, h]
example := pretok_pri_kotu (EuclideanSpace.single 0 1) (EuclideanSpace.single 0 1) 2 0 enota_e angle_e

/-- Razlaga 2: pri 0° je pretok BS največji, pri 90° nič; zasuk z enega kota (0°–180°) na drugega pretok spremeni.
trditev: FIZ-SS-3/indukcija#pretok-zasuk
besedilo: »Pri $\alpha = 0^\circ$ je ploskev pravokotna na polje in pretok je največji, $\Phi = B S$ (formula zgoraj). Pri $\alpha = 90^\circ$ leži ploskev vzdolž silnic, te gredo mimo nje in $\Phi = 0$. Pretok se torej spremeni tudi, če zanko le zasučeš.« -/
theorem pretok_zasuk (B S : ℝ) (hB : 0 < B) (hS : 0 < S) :
    Fi B S 0 = B * S ∧ (∀ x, Fi B S x ≤ Fi B S 0) ∧ Fi B S 90 = 0 ∧
      ∀ x y, 0 ≤ x → x < y → y ≤ 180 → Fi B S y < Fi B S x := by
  have hk : 0 < B * S := by positivity
  have hp := pi_pos
  refine ⟨Fi0 B S, fun x => ?_, by rw [Fi, cos90, mul_zero], fun x y h0 h1 h2 => ?_⟩
  · rw [Fi0, Fi]; have := cos_le_one (st x); nlinarith
  · refine mul_lt_mul_of_pos_left (cos_lt_cos_of_nonneg_of_le_pi ?_ ?_ ?_) hk
    · unfold st; positivity
    · unfold st; rw [div_le_iff₀ (by norm_num)]; nlinarith
    · unfold st; gcongr
example := (pretok_zasuk 1 1 (by norm_num) (by norm_num)).2.2.2 0 60 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3: če v vsakem od N ovojev velja u·Δt = ΔΦ, je napetost zaporedno vezanih ovojev N·ΔΦ/Δt.
trditev: FIZ-SS-3/indukcija#indukcijski-zakon
besedilo: »$$U_i = N \frac{\Delta \Phi}{\Delta t}$$« -/
theorem indukcijski_zakon (N : ℕ) (u : Fin N → ℝ) (dF dt : ℝ) (ht : dt ≠ 0) (h : ∀ i, u i * dt = dF) :
    ∑ i, u i = N * (dF / dt) := by
  rw [Finset.sum_congr rfl fun i _ => (eq_div_iff ht).2 (h i), Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]
example := indukcijski_zakon 3 (fun _ => 2) 1 0.5 (by norm_num) (fun _ => by norm_num)

/-- Razlaga 4: zakon z minusom za en ovoj: predznak napetosti je nasproten spremembi pretoka; N ovojev da N-krat toliko;
velikost je |ΔΦ|/Δt.
trditev: FIZ-SS-3/indukcija#zakon-z-minusom
besedilo: »Na maturitetni prilogi je indukcijski zakon zapisan za en ovoj in z minusom: $U_i = -\dfrac{\Delta \Phi}{\Delta t}$. Minus je Lenzovo pravilo v formuli: inducirana napetost nasprotuje spremembi pretoka. Pri $N$ ovojih je napetost $N$-krat večja (točka 3). Ko računaš velikost napetosti, minus izpustiš, smer pa določiš z Lenzovim pravilom.« -/
theorem zakon_z_minusom (N : ℕ) (U dF dt : ℝ) (ht : 0 < dt) (h : U * dt = -dF) :
    U = -(dF / dt) ∧ (0 < dF → U < 0) ∧ (dF < 0 → 0 < U) ∧ ∑ _i : Fin N, U = N * U ∧ |U| = |dF| / dt := by
  have e : U = -(dF / dt) := by rw [← neg_div, eq_div_iff ht.ne', h]
  refine ⟨e, fun h1 => ?_, fun h1 => ?_, by simp, by rw [e, abs_neg, abs_div, abs_of_pos ht]⟩
  · rw [e]; have := div_pos h1 ht; linarith
  · rw [e]; have := div_neg_of_neg_of_pos h1 ht; linarith
example := (zakon_z_minusom 3 (-2) 1 0.5 (by norm_num) (by norm_num)).2.1 (by norm_num)

/-- Razlaga 5: pri isti hitrosti spreminjanja pretoka skozi vsak ovoj sta napetosti v razmerju števil ovojev.
trditev: FIZ-SS-3/indukcija#transformator
besedilo: »$$\frac{U_2}{U_1} = \frac{N_2}{N_1}$$« -/
theorem transformator (N₁ N₂ U₁ U₂ e : ℝ) (h : Trafo N₁ N₂ U₁ U₂ e) (h1 : U₁ ≠ 0) : U₂ / U₁ = N₂ / N₁ :=
  (trafo_razmerje h h1).2
example := transformator 200 60000 230 69000 1.15 ⟨by norm_num, by norm_num⟩ (by norm_num)

/-- Razlaga 5: idealni transformator: oddano delo = prejeto delo (ohranitev energije brez izgub) je predpostavka; iz enakega dela v času
Δt ≠ 0 sledi, da sta moči enaki.
trditev: FIZ-SS-3/indukcija#idealni-transformator
besedilo: »$$U_1 I_1 = U_2 I_2$$« -/
theorem idealni_transformator (U₁ I₁ U₂ I₂ dt : ℝ) (ht : dt ≠ 0) (h : U₁ * I₁ * dt = U₂ * I₂ * dt) :
    U₁ * I₁ = U₂ * I₂ := mul_right_cancel₀ ht h
example := idealni_transformator 230 2.1 69000 0.007 1 (by norm_num) (by norm_num)

/-- Razlaga 5: pri enaki moči je na strani z višjo napetostjo tok manjši; stalen pretok ne inducira ničesar.
trditev: FIZ-SS-3/indukcija#visja-napetost
besedilo: »Kjer je napetost višja, je tok manjši. Pri enosmerni napetosti transformator ne deluje, ker se pretok ne spreminja.« -/
theorem visja_napetost (U₁ I₁ U₂ I₂ : ℝ) (h1 : 0 < U₁) (hI : 0 < I₁) (h : U₁ * I₁ = U₂ * I₂) (hU : U₁ < U₂) :
    I₂ < I₁ ∧ ∀ N P dt, Uind N P P dt = 0 := by
  refine ⟨?_, fun N P dt => by simp [Uind]⟩
  by_contra hh
  have : U₁ * I₁ < U₂ * I₂ := by have := not_lt.1 hh; nlinarith
  linarith
example := visja_napetost 230 2.1 69000 0.007 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6: ploščina zanke l·(x₀ + v t): v času Δt naraste za l v Δt, pretok za B l v Δt.
trditev: FIZ-SS-3/indukcija#palica-pretok
besedilo: »v času $\Delta t$ palica prepotuje $v\,\Delta t$, zato ploščina zanke naraste za $\Delta S = l\, v\, \Delta t$ in pretok za $\Delta \Phi = B\, l\, v\, \Delta t$.« -/
theorem palica_pretok (B l v x₀ t dt : ℝ) :
    v * (t + dt) - v * t = v * dt ∧ l * (x₀ + v * (t + dt)) - l * (x₀ + v * t) = l * v * dt ∧
      B * (l * (x₀ + v * (t + dt))) - B * (l * (x₀ + v * t)) = B * l * v * dt := by
  refine ⟨by ring, by ring, by ring⟩

/-- Razlaga 6: napetost palice (odvod pretoka skozi zanko, tudi povprečna v vsakem času Δt) je l v B.
trditev: FIZ-SS-3/indukcija#palica-napetost
besedilo: »$U_i = l v B$«
besedilo-kratko: obrazec stoji v lekciji sam v svoji vrstici -/
theorem palica_napetost (B l v x₀ U : ℝ) (t : ℝ) (h : HasDerivAt (fun t => B * (l * (x₀ + v * t))) U t) :
    U = l * v * B ∧ ∀ dt, dt ≠ 0 → Uind 1 (B * (l * (x₀ + v * t))) (B * (l * (x₀ + v * (t + dt)))) dt = l * v * B := by
  refine ⟨h.unique (((((hasDerivAt_id' t).const_mul v).const_add x₀).const_mul l).const_mul B |>.congr_deriv
    (by ring)), fun dt hd => ?_⟩
  rw [Uind]; field_simp; ring
example := (palica_napetost 1 1 1 0 1 0 ((((((hasDerivAt_id' (0 : ℝ)).const_mul 1).const_add 0).const_mul 1).const_mul
  1).congr_deriv (by norm_num))).2 1 (by norm_num)

/-- Razlaga 6: moč vlečne sile F = I l B pri hitrosti v je pri I = U/R, U = l v B enaka moči U²/R na uporniku.
trditev: FIZ-SS-3/indukcija#palica-delo
besedilo: »tvoje delo se v uporniku spremeni v toploto.« -/
theorem palica_delo (l v B R I : ℝ) (hR : R ≠ 0) (hI : R * I = l * v * B) :
    I * l * B * v = I ^ 2 * R ∧ I * l * B * v = (l * v * B) ^ 2 / R := by
  have e : I = l * v * B / R := by rw [eq_div_iff hR, mul_comm, hI]
  constructor <;> rw [e] <;> field_simp
example := palica_delo 0.4 2.5 0.5 0.25 2 (by norm_num) (by norm_num)

/-! ## Rešena primera 1 in 2 -/

/-- Primer 1: pri stalni ploščini in polju, pravokotnem na ovoj, je ΔΦ = S ΔB.
trditev: FIZ-SS-3/indukcija#obrazci-1
besedilo: »$\Delta \Phi = S\,\Delta B$, nato $U_i = N \dfrac{\Delta \Phi}{\Delta t}$« -/
theorem obrazci_1 (N B₁ B₂ S dt : ℝ) :
    Fi B₂ S 0 - Fi B₁ S 0 = S * (B₂ - B₁) ∧ Uind N (Fi B₁ S 0) (Fi B₂ S 0) dt = N * (S * (B₂ - B₁) / dt) := by
  rw [Uind, Fi0, Fi0]; constructor <;> ring

/-- Primer 1: 4 cm² = 4·10⁻⁴ m².
trditev: FIZ-SS-3/indukcija#magnet-ploscina
besedilo: »$4\,\mathrm{cm^2} = 4\cdot10^{-4}\,\mathrm{m^2}$.« -/
theorem magnet_ploscina : 4 * cm2 = 4 * 10 ^ (-4 : ℤ) := by norm_num [cm2, cm]
/-- Primer 1: ΔΦ = S ΔB = 2,4·10⁻⁴ V s.
trditev: FIZ-SS-3/indukcija#magnet-pretok
besedilo: »Sprememba pretoka skozi en ovoj: $\Delta \Phi = 4\cdot10^{-4}\,\mathrm{m^2} \cdot 0{,}6\,\mathrm{T} = 2{,}4\cdot10^{-4}\,\mathrm{V\,s}$.« -/
theorem magnet_pretok : Fi 0.6 (4 * cm2) 0 - Fi 0 (4 * cm2) 0 = 4 * 10 ^ (-4 : ℤ) * 0.6 ∧
    (4 * 10 ^ (-4 : ℤ) * 0.6 : ℝ) = 2.4 * 10 ^ (-4 : ℤ) := by
  rw [Fi0, Fi0]; constructor <;> norm_num [cm2, cm]
/-- Primer 1: povprečna napetost pri podatkih naloge je 500·2,4·10⁻⁴/0,2 = 0,6 V.
trditev: FIZ-SS-3/indukcija#magnet-napetost
besedilo: »Napetost: $U_i = 500 \cdot \dfrac{2{,}4\cdot10^{-4}\,\mathrm{V\,s}}{0{,}2\,\mathrm{s}} = 0{,}6\,\mathrm{V}$.« -/
theorem magnet_napetost :
    Uind 500 (Fi 0 (4 * cm2) 0) (Fi 0.6 (4 * cm2) 0) 0.2 = 500 * (2.4 * 10 ^ (-4 : ℤ) / 0.2) ∧
      (500 * (2.4 * 10 ^ (-4 : ℤ) / 0.2) : ℝ) = 0.6 := by
  rw [Uind, Fi0, Fi0]; constructor <;> norm_num [cm2, cm]
/-- Primer 1, odgovor.
trditev: FIZ-SS-3/indukcija#magnet-odgovor
besedilo: »v tuljavi se inducira povprečna napetost $0{,}6\,\mathrm{V}$.« -/
theorem magnet_odgovor : Uind 500 (Fi 0 (4 * cm2) 0) (Fi 0.6 (4 * cm2) 0) 0.2 = 0.6 :=
  magnet_napetost.1.trans magnet_napetost.2

/-- Primer 2: ploščina kroga s polmerom r je πr², sprememba pretoka S ΔB, napetost N ΔΦ/Δt.
trditev: FIZ-SS-3/indukcija#obrazci-2
besedilo: »$S = \pi r^2$, $\Delta \Phi = S\,\Delta B$, $U_i = N \dfrac{\Delta \Phi}{\Delta t}$« -/
theorem obrazci_2 (r B₁ B₂ N dt : ℝ) (hr : 0 ≤ r) :
    (MeasureTheory.volume (Metric.ball (0 : ℂ) r)).toReal = π * r ^ 2 ∧
      Fi B₂ (π * r ^ 2) 0 - Fi B₁ (π * r ^ 2) 0 = π * r ^ 2 * (B₂ - B₁) ∧
      Uind N (Fi B₁ (π * r ^ 2) 0) (Fi B₂ (π * r ^ 2) 0) dt = N * (π * r ^ 2 * (B₂ - B₁) / dt) := by
  refine ⟨?_, obrazci_1 N B₁ B₂ _ dt⟩
  rw [Complex.volume_ball]
  simp [ENNReal.toReal_ofReal hr, mul_comm]
example := obrazci_2 0.02 0 1 1 0.0001 (by norm_num)

/-- Primer 2: π·0,02² ≈ 1,26·10⁻³ m² (na tri mesta).
trditev: FIZ-SS-3/indukcija#zanka-ploscina
besedilo: »Ploščina zanke: $S = \pi \cdot (0{,}02\,\mathrm{m})^2 \approx 1{,}26\cdot10^{-3}\,\mathrm{m^2}$.« -/
theorem zanka_ploscina : |π * (2 * cm) ^ 2 - 1.26 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) ∧ 2 * cm = 0.02 := by
  obtain ⟨a, b⟩ := pim
  refine ⟨?_, by norm_num [cm]⟩
  norm_num [cm]; rw [abs_lt]; constructor <;> linarith
/-- Primer 2: ΔΦ = 1,26·10⁻³ m² · 1 T.
trditev: FIZ-SS-3/indukcija#zanka-pretok
besedilo: »Sprememba pretoka: $\Delta \Phi = 1{,}26\cdot10^{-3}\,\mathrm{m^2} \cdot 1\,\mathrm{T} = 1{,}26\cdot10^{-3}\,\mathrm{V\,s}$.« -/
theorem zanka_pretok : |Fi 1 (π * (2 * cm) ^ 2) 0 - Fi 0 (π * (2 * cm) ^ 2) 0 - 1.26 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) ∧
    (1.26 * 10 ^ (-3 : ℤ) * 1 : ℝ) = 1.26 * 10 ^ (-3 : ℤ) := by
  refine ⟨?_, by ring⟩
  rw [Fi0, Fi0, one_mul, zero_mul, sub_zero]; exact zanka_ploscina.1
/-- Primer 2: 0,1 ms = 10⁻⁴ s; pri isti spremembi pretoka da krajši čas večjo napetost.
trditev: FIZ-SS-3/indukcija#zanka-cas
besedilo: »Čas v sekundah: $0{,}1\,\mathrm{ms} = 10^{-4}\,\mathrm{s}$. Zelo kratek čas je razlog za veliko napetost.« -/
theorem zanka_cas (P P' dt dt' : ℝ) (hP : P < P') (h0 : 0 < dt) (h : dt < dt') :
    0.1 * ms = 10 ^ (-4 : ℤ) ∧ Uind 1 P P' dt' < Uind 1 P P' dt := by
  have : 0 < P' - P := by linarith
  exact ⟨by norm_num [ms], by unfold Uind; gcongr⟩
example := zanka_cas 0 1 1 2 (by norm_num) (by norm_num) (by norm_num)
/-- Primer 2: 1,26·10⁻³/10⁻⁴ = 12,6 V, enako (na desetinko) nezaokrožena vrednost.
trditev: FIZ-SS-3/indukcija#zanka-napetost
besedilo: »Napetost: $U_i = \dfrac{1{,}26\cdot10^{-3}\,\mathrm{V\,s}}{10^{-4}\,\mathrm{s}} = 12{,}6\,\mathrm{V}$.« -/
theorem zanka_napetost : (1.26 * 10 ^ (-3 : ℤ) / 10 ^ (-4 : ℤ) : ℝ) = 12.6 ∧
    |Uind 1 (Fi 0 (π * (2 * cm) ^ 2) 0) (Fi 1 (π * (2 * cm) ^ 2) 0) (0.1 * ms) - 12.6| < 0.05 := by
  obtain ⟨a, b⟩ := pim
  refine ⟨by norm_num, ?_⟩
  rw [Uind, Fi0, Fi0]; norm_num [cm, ms]; rw [abs_lt]; constructor <;> linarith

/-! ## Rešeni primer 3: transformator -/

/-- Primer 3: iz razmerja ovojev in enakih moči.
trditev: FIZ-SS-3/indukcija#obrazci-3
besedilo: »$N_2 = N_1 \dfrac{U_2}{U_1}$, nato $P = U_2 I_2$ in $I_1 = \dfrac{P}{U_1}$« -/
theorem obrazci_3 (N₁ N₂ U₁ U₂ I₁ I₂ P e : ℝ) (h : Trafo N₁ N₂ U₁ U₂ e) (h1 : U₁ ≠ 0) (hP : P = U₂ * I₂)
    (hI : U₁ * I₁ = U₂ * I₂) : N₂ = N₁ * (U₂ / U₁) ∧ I₁ = P / U₁ := by
  obtain ⟨hN, hr⟩ := trafo_razmerje h h1
  exact ⟨by rw [hr]; field_simp, by rw [hP, ← hI]; field_simp⟩
/-- pomozno -/
theorem trafo_zgled : Trafo 200 60000 230 69000 1.15 := ⟨by norm_num, by norm_num⟩
example := obrazci_3 200 60000 230 69000 2.1 0.007 483 1.15 trafo_zgled (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3: 69 kV = 69 000 V, 7 mA = 0,007 A.
trditev: FIZ-SS-3/indukcija#rentgen-enote
besedilo: »Pretvorimo enote: $U_2 = 69\,000\,\mathrm{V}$, $I_2 = 0{,}007\,\mathrm{A}$.« -/
theorem rentgen_enote : (69 * 10 ^ 3 : ℝ) = 69000 ∧ (7 / 10 ^ 3 : ℝ) = 0.007 := by norm_num
/-- Primer 3: napetost je 300-krat večja, zato N₂ = 200·69 000/230 = 60 000.
trditev: FIZ-SS-3/indukcija#rentgen-ovoji
besedilo: »Napetost mora narasti $300$-krat, zato mora biti toliko več tudi ovojev: $N_2 = 200 \cdot \dfrac{69\,000\,\mathrm{V}}{230\,\mathrm{V}} = 60\,000$.« -/
theorem rentgen_ovoji (N₂ e : ℝ) (h : Trafo 200 N₂ 230 69000 e) :
    (69000 : ℝ) = 300 * 230 ∧ N₂ = 300 * 200 ∧ N₂ = 200 * (69000 / 230) ∧ N₂ = 60000 := by
  have e1 := (trafo_razmerje h (by norm_num)).2
  have e2 : N₂ = 60000 := by rw [div_eq_div_iff (by norm_num) (by norm_num)] at e1; linarith
  rw [e2]; norm_num
example := rentgen_ovoji 60000 1.15 trafo_zgled
/-- Primer 3: moč na sekundarni strani.
trditev: FIZ-SS-3/indukcija#rentgen-moc
besedilo: »Moč na sekundarni strani: $P = 69\,000\,\mathrm{V} \cdot 0{,}007\,\mathrm{A} = 483\,\mathrm{W}$.« -/
theorem rentgen_moc : (69000 * 0.007 : ℝ) = 483 := by norm_num
/-- Primer 3: iz 230·I₁ = 69 000·0,007 je I₁ = 483/230 = 2,1 A, 300-krat več od I₂; napetost primarja je 300-krat nižja.
trditev: FIZ-SS-3/indukcija#rentgen-tok
besedilo: »$I_1 = \dfrac{483\,\mathrm{W}}{230\,\mathrm{V}} = 2{,}1\,\mathrm{A}$. Je $300$-krat večji od $I_2$: napetost na primarni strani je $300$-krat nižja, moč pa enaka.« -/
theorem rentgen_tok (I₁ : ℝ) (h : 230 * I₁ = 69000 * 0.007) :
    I₁ = 483 / 230 ∧ I₁ = 2.1 ∧ I₁ = 300 * 0.007 ∧ (230 : ℝ) = 69000 / 300 := by
  have e : I₁ = 2.1 := by linarith
  rw [e]; norm_num
example := rentgen_tok 2.1 (by norm_num)

/-! ## Rešena primera 4 in 5 -/

/-- Primer 4: napetost palice kot odvod pretoka, Ohmov zakon U = R I, sila na palico I l B.
trditev: FIZ-SS-3/indukcija#obrazci-4
besedilo: »$U_i = l v B$, $I = \dfrac{U_i}{R}$« -/
theorem obrazci_4 (B l v x₀ U R I t : ℝ) (h : HasDerivAt (fun t => B * (l * (x₀ + v * t))) U t) (hR : R ≠ 0)
    (hI : U = R * I) : U = l * v * B ∧ I = U / R :=
  ⟨(palica_napetost B l v x₀ U t h).1, by rw [hI]; field_simp⟩
example := obrazci_4 1 1 1 0 1 1 1 0 ((((((hasDerivAt_id' (0 : ℝ)).const_mul 1).const_add 0).const_mul 1).const_mul
  1).congr_deriv (by norm_num)) (by norm_num) (by norm_num)
/-- Primer 4: 40 cm = 0,40 m.
trditev: FIZ-SS-3/indukcija#palica-dolzina
besedilo: »Dolžina v metrih: $l = 0{,}40\,\mathrm{m}$.« -/
theorem palica_dolzina : 40 * cm = 0.40 := by norm_num [cm]
/-- Primer 4: napetost iz odvoda pretoka: 0,40·2,5·0,50 = 0,50 V.
trditev: FIZ-SS-3/indukcija#palica-u
besedilo: »Napetost: $U_i = 0{,}40 \cdot 2{,}5 \cdot 0{,}50\,\mathrm{V}$, to je $0{,}50\,\mathrm{V}$.« -/
theorem palica_u (x₀ U t : ℝ) (h : HasDerivAt (fun t => 0.50 * (40 * cm * (x₀ + 2.5 * t))) U t) :
    U = 0.40 * 2.5 * 0.50 ∧ U = 0.50 := by
  have e := (palica_napetost _ _ _ _ _ _ h).1
  rw [palica_dolzina] at e; rw [e]; norm_num
example := palica_u 0 0.5 0 ((((((hasDerivAt_id' (0 : ℝ)).const_mul 2.5).const_add 0).const_mul (40 * cm)).const_mul
  0.50).congr_deriv (by norm_num [cm]))
/-- Primer 4, preverba: v 1 s zanka zraste za 1,0 m², pretok za 0,50 V s, napetost je 0,50 V.
trditev: FIZ-SS-3/indukcija#palica-preverba
besedilo: »Preverba s pretokom: v $1\,\mathrm{s}$ zanka naraste za $0{,}40\,\mathrm{m} \cdot 2{,}5\,\mathrm{m} = 1{,}0\,\mathrm{m^2}$, pretok za $0{,}50\,\mathrm{T} \cdot 1{,}0\,\mathrm{m^2} = 0{,}50\,\mathrm{V\,s}$, kar da $0{,}50\,\mathrm{V}$.« -/
theorem palica_preverba (x₀ t : ℝ) :
    0.40 * (x₀ + 2.5 * (t + 1)) - 0.40 * (x₀ + 2.5 * t) = 0.40 * 2.5 ∧ (0.40 * 2.5 : ℝ) = 1.0 ∧ (0.50 * 1.0 : ℝ) = 0.50 ∧
      Uind 1 (0.50 * (0.40 * (x₀ + 2.5 * t))) (0.50 * (0.40 * (x₀ + 2.5 * (t + 1)))) 1 = 0.50 := by
  refine ⟨by ring, by norm_num, by norm_num, by rw [Uind]; ring_nf⟩
/-- Primer 4: iz 0,50 = 0,25·I je I = 2,0 A.
trditev: FIZ-SS-3/indukcija#palica-tok
besedilo: »Tok: $I = \dfrac{0{,}50\,\mathrm{V}}{0{,}25\,\Omega} = 2{,}0\,\mathrm{A}$.« -/
theorem palica_tok (I : ℝ) (h : 0.50 = 0.25 * I) : I = 0.50 / 0.25 ∧ I = 2.0 := by
  have e : I = 2 := by norm_num at h; linarith
  rw [e]; norm_num
example := palica_tok 2 (by norm_num)
/-- Primer 4: sila I l B = 0,40 N; pri enakomernem gibanju (vsota sil nič) je vlečna sila enako velika.
trditev: FIZ-SS-3/indukcija#palica-sila
besedilo: »Zavorna sila na palico: $F = 2{,}0 \cdot 0{,}40 \cdot 0{,}50\,\mathrm{N}$, to je $0{,}40\,\mathrm{N}$. Enako veliko silo moraš dodati ti.« -/
theorem palica_sila (F : ℝ) (h : F - 2.0 * (40 * cm) * 0.50 = 0) :
    2.0 * (40 * cm) * 0.50 = 2.0 * 0.40 * 0.50 ∧ (2.0 * 0.40 * 0.50 : ℝ) = 0.40 ∧ F = 0.40 := by
  rw [palica_dolzina] at h ⊢; norm_num at h ⊢; linarith
example := palica_sila 0.4 (by norm_num [cm])
/-- Primer 4, odgovor: 0,50 V, 2,0 A, 0,40 N.
trditev: FIZ-SS-3/indukcija#palica-odgovor
besedilo: »inducira se $0{,}50\,\mathrm{V}$, teče $2{,}0\,\mathrm{A}$, palico vlečeš s silo $0{,}40\,\mathrm{N}$.« -/
theorem palica_odgovor (U I F : ℝ) (hU : U = 40 * cm * 2.5 * 0.50) (hI : U = 0.25 * I) (hF : F = I * (40 * cm) * 0.50) :
    U = 0.50 ∧ I = 2.0 ∧ F = 0.40 := by
  rw [palica_dolzina] at hU hF
  have e : U = 0.5 := by rw [hU]; norm_num
  have e1 : I = 2 := by rw [e] at hI; norm_num at hI; linarith
  rw [hF, e1, e]; norm_num
example := palica_odgovor 0.5 2 0.4 (by norm_num [cm]) (by norm_num) (by norm_num [cm])

/-- Primer 5: pretok pri kotu in zakon z minusom za zasuk z enega kota na drugega.
trditev: FIZ-SS-3/indukcija#obrazci-5
besedilo: »$\Phi = B S \cos\alpha$, $U_i = -\dfrac{\Delta \Phi}{\Delta t}$« -/
theorem obrazci_5 (B n : E3) (S x y U dt : ℝ) (hn : ‖n‖ = 1) (h : angle B n = st x) (ht : dt ≠ 0)
    (hU : U * dt = -(Fi ‖B‖ S y - Fi ‖B‖ S x)) :
    pretok B n S = ‖B‖ * S * cos (st x) ∧ U = -((Fi ‖B‖ S y - Fi ‖B‖ S x) / dt) :=
  ⟨Fi_kot B n S x hn h, by rw [← neg_div, eq_div_iff ht, hU]⟩
example := obrazci_5 (EuclideanSpace.single 0 1) (EuclideanSpace.single 0 1) 1 0 60 (1 / 2) 1 enota_e
  (by rw [angle_e]; simp [st]) (by norm_num) (by simp only [Fi, cos60, cos0, enota_e]; norm_num)
/-- Primer 5: ploščina kvadrata.
trditev: FIZ-SS-3/indukcija#zasuk-ploscina
besedilo: »Ploščina: $S = (0{,}20\,\mathrm{m})^2 = 0{,}04\,\mathrm{m^2}$.« -/
theorem zasuk_ploscina : (20 * cm) ^ 2 = 0.20 ^ 2 ∧ (0.20 ^ 2 : ℝ) = 0.04 := by constructor <;> norm_num [cm]
/-- Primer 5: največji pretok BS = 0,016 V s.
trditev: FIZ-SS-3/indukcija#zasuk-najvecji
besedilo: »Največji pretok: $B S = 0{,}40 \cdot 0{,}04\,\mathrm{V\,s}$, to je $0{,}016\,\mathrm{V\,s}$.« -/
theorem zasuk_najvecji : (∀ x, Fi 0.40 ((20 * cm) ^ 2) x ≤ 0.40 * 0.04) ∧ (0.40 * 0.04 : ℝ) = 0.016 := by
  refine ⟨fun x => ?_, by norm_num⟩
  have h := (pretok_zasuk 0.40 ((20 * cm) ^ 2) (by norm_num) (by unfold cm; positivity)).2.1 x
  rw [Fi0, zasuk_ploscina.1, zasuk_ploscina.2] at h; rwa [zasuk_ploscina.1, zasuk_ploscina.2]
/-- Primer 5: cos 60° = 0,5, cos 0° = 1, začetni in končni pretok.
trditev: FIZ-SS-3/indukcija#zasuk-pretoka
besedilo: »Na začetku je $\cos 60^\circ = 0{,}5$, zato $\Phi_1 = 0{,}008\,\mathrm{V\,s}$. Na koncu je $\cos 0^\circ = 1$, zato $\Phi_2 = 0{,}016\,\mathrm{V\,s}$.« -/
theorem zasuk_pretoka : cos (st 60) = 0.5 ∧ Fi 0.40 ((20 * cm) ^ 2) 60 = 0.008 ∧ cos (st 0) = 1 ∧
    Fi 0.40 ((20 * cm) ^ 2) 0 = 0.016 := by
  refine ⟨by rw [cos60]; norm_num, by rw [Fi, cos60]; norm_num [cm], cos0, by rw [Fi0]; norm_num [cm]⟩
/-- Primer 5: sprememba pretoka.
trditev: FIZ-SS-3/indukcija#zasuk-sprememba
besedilo: »Sprememba pretoka: $\Delta \Phi = \Phi_2 - \Phi_1 = 0{,}008\,\mathrm{V\,s}$.« -/
theorem zasuk_sprememba : Fi 0.40 ((20 * cm) ^ 2) 0 - Fi 0.40 ((20 * cm) ^ 2) 60 = 0.008 := by
  rw [zasuk_pretoka.2.1, zasuk_pretoka.2.2.2]; norm_num
/-- Primer 5: iz zakona z minusom U·0,05 = −ΔΦ: velikost 0,008/0,05 = 0,16 V, predznak je negativen (nasprotuje rasti).
trditev: FIZ-SS-3/indukcija#zasuk-napetost
besedilo: »Velikost napetosti: $U_i = \dfrac{0{,}008\,\mathrm{V\,s}}{0{,}05\,\mathrm{s}} = 0{,}16\,\mathrm{V}$. Minus pove le, da inducirani tok nasprotuje naraščanju pretoka.« -/
theorem zasuk_napetost (U : ℝ) (h : U * 0.05 = -(Fi 0.40 ((20 * cm) ^ 2) 0 - Fi 0.40 ((20 * cm) ^ 2) 60)) :
    |U| = 0.008 / 0.05 ∧ (0.008 / 0.05 : ℝ) = 0.16 ∧ U < 0 := by
  rw [zasuk_sprememba] at h
  have e : U = -0.16 := by linarith
  rw [e]; norm_num
/-- pomozno -/
theorem zasuk_prica : (-0.16 : ℝ) * 0.05 = -(Fi 0.40 ((20 * cm) ^ 2) 0 - Fi 0.40 ((20 * cm) ^ 2) 60) := by
  rw [zasuk_sprememba]; norm_num
example := zasuk_napetost (-0.16) zasuk_prica
/-- Primer 5, odgovor.
trditev: FIZ-SS-3/indukcija#zasuk-odgovor
besedilo: »povprečna inducirana napetost je $0{,}16\,\mathrm{V}$.« -/
theorem zasuk_odgovor : Uind 1 (Fi 0.40 ((20 * cm) ^ 2) 60) (Fi 0.40 ((20 * cm) ^ 2) 0) 0.05 = 0.16 := by
  rw [Uind, zasuk_sprememba]; norm_num

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: stalen pretok, še tako velik, ne inducira ničesar; napetost je sorazmerna s hitrostjo spremembe.
trditev: FIZ-SS-3/indukcija#napaka-magnet
besedilo: »Mirujoč magnet v tuljavi ne inducira ničesar, tudi če je zelo močan. Napetost je sorazmerna s hitrostjo spremembe pretoka $\dfrac{\Delta \Phi}{\Delta t}$, ne s pretokom $\Phi$.« -/
theorem napaka_magnet (N : ℝ) : (∀ P dt, Uind N P P dt = 0) ∧
    ∀ k P P' dt, Uind N (k * P) (k * P') dt = k * Uind N P P' dt ∧ Uind N P P' dt = N * ((P' - P) / dt) := by
  refine ⟨fun P dt => by simp [Uind], fun k P P' dt => ⟨by unfold Uind; ring, by unfold Uind; rfl⟩⟩
/-- Pogoste napake: ista sprememba v k-krat daljšem času da k-krat manjšo napetost.
trditev: FIZ-SS-3/indukcija#napaka-cas
besedilo: »Če magnet potiskaš počasi, je sprememba enaka, a porazdeljena na daljši čas. Napetost je manjša, saj je $\Delta t$ v imenovalcu.« -/
theorem napaka_cas (N P P' dt dt' : ℝ) (hN : 0 < N) (hP : P < P') (h0 : 0 < dt) (h : dt < dt') :
    Uind N P P' dt' < Uind N P P' dt ∧ ∀ k, Uind N P P' (k * dt) = Uind N P P' dt / k := by
  have : 0 < P' - P := by linarith
  refine ⟨by unfold Uind; gcongr, fun k => ?_⟩
  unfold Uind; rw [mul_comm k, ← div_div, mul_div_assoc]
example := napaka_cas 1 0 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Pogoste napake: idealni transformator: oddano delo = prejeto delo (ohranitev energije brez izgub) je predpostavka; višja napetost
pomeni manjši tok, moč se ne poveča.
trditev: FIZ-SS-3/indukcija#napaka-moc
besedilo: »Višja napetost na sekundarni strani pomeni manjši tok. Pri idealnem transformatorju velja $U_1 I_1 = U_2 I_2$, energije ne pridobimo.« -/
theorem napaka_moc (U₁ I₁ U₂ I₂ dt : ℝ) (h1 : 0 < U₁) (hI : 0 < I₁) (ht : dt ≠ 0) (h : U₁ * I₁ * dt = U₂ * I₂ * dt)
    (hU : U₁ < U₂) : I₂ < I₁ ∧ U₁ * I₁ = U₂ * I₂ := by
  have e := idealni_transformator _ _ _ _ dt ht h
  exact ⟨(visja_napetost U₁ I₁ U₂ I₂ h1 hI e hU).1, e⟩
example := napaka_moc 230 2.1 69000 0.007 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: pretok pri polju, pravokotnem na ploskev; T m² = V s.
trditev: FIZ-SS-3/indukcija#povzetek-pretok
besedilo: »Magnetni pretok skozi zanko: $\Phi = B S$ (polje pravokotno na ploskev); enota $\mathrm{Wb} = \mathrm{V\,s}$.« -/
theorem povzetek_pretok (B n : E3) (S Nw A m s : ℝ) (hn : ‖n‖ = 1) (h : angle B n = 0) (hA : 0 < A) (hm : 0 < m)
    (hs : 0 < s) : pretok B n S = ‖B‖ * S ∧ Nw / (A * m) * m ^ 2 = Nw * m / (A * s) * s :=
  ⟨pretok_pravokotno B n S hn h, enota_weber Nw A m s hA hm hs⟩
example := povzetek_pretok (EuclideanSpace.single 0 1) (EuclideanSpace.single 0 1) 2 1 1 1 1 enota_e angle_e
  (by norm_num) (by norm_num) (by norm_num)
/-- Povzetek: pretok pri poljubnem kotu med poljem in pravokotnico.
trditev: FIZ-SS-3/indukcija#povzetek-kot
besedilo: »Pri poljubnem kotu: $\Phi = B S \cos\alpha$, $\alpha$ med poljem in pravokotnico na ploskev.« -/
theorem povzetek_kot (B n : E3) (S : ℝ) (hn : ‖n‖ = 1) : pretok B n S = ‖B‖ * S * cos (angle B n) := pretok_kot B n S hn
example := povzetek_kot (EuclideanSpace.single 0 1) (EuclideanSpace.single 0 1) 2 enota_e
/-- Povzetek: napetost je nič natanko tedaj, ko se pretok ne spremeni; hitrejša sprememba in več ovojev dasta večjo.
trditev: FIZ-SS-3/indukcija#povzetek-zakon
besedilo: »Indukcijski zakon: $U_i = N \dfrac{\Delta \Phi}{\Delta t}$. Napetost nastane le, ko se pretok spreminja; hitrejša sprememba in več ovojev pomenita večjo napetost.« -/
theorem povzetek_zakon (N N' P P' dt dt' : ℝ) (hN : 0 < N) (hN' : N < N') (hP : P < P') (h0 : 0 < dt') (h : dt' < dt) :
    Uind N P P' dt = N * ((P' - P) / dt) ∧ (∀ Q, Uind N P Q dt = 0 ↔ Q = P) ∧ Uind N P P' dt < Uind N P P' dt' ∧
      Uind N P P' dt < Uind N' P P' dt := by
  have h1 : 0 < P' - P := by linarith
  have h2 : 0 < dt := h0.trans h
  refine ⟨by unfold Uind; rfl, fun Q => ?_, by unfold Uind; gcongr, by unfold Uind; gcongr⟩
  unfold Uind
  rw [mul_eq_zero, or_iff_right hN.ne', div_eq_zero_iff, or_iff_left h2.ne', sub_eq_zero]
example := povzetek_zakon 1 2 0 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Povzetek: zakon z minusom, predznak napetosti je nasproten predznaku spremembe pretoka.
trditev: FIZ-SS-3/indukcija#povzetek-minus
besedilo: »Priloga ga vključi z minusom: $U_i = -\dfrac{\Delta \Phi}{\Delta t}$.« -/
theorem povzetek_minus (U dF dt : ℝ) (ht : 0 < dt) (h : U * dt = -dF) : U = -(dF / dt) ∧ (dF ≠ 0 → U * dF < 0) := by
  have e := (zakon_z_minusom 1 U dF dt ht h).1
  refine ⟨e, fun h1 => ?_⟩
  rw [e, neg_mul, div_mul_eq_mul_div, neg_neg_iff_pos]
  exact div_pos (mul_self_pos.2 h1) ht
example := (povzetek_minus (-2) 1 0.5 (by norm_num) (by norm_num)).2 (by norm_num)
/-- Povzetek: palica, ki se giblje pravokotno na polje.
trditev: FIZ-SS-3/indukcija#povzetek-palica
besedilo: »Palica, ki se giblje pravokotno na polje: $U_i = l v B$.« -/
theorem povzetek_palica (B l v x₀ U t : ℝ) (h : HasDerivAt (fun t => B * (l * (x₀ + v * t))) U t) : U = l * v * B :=
  (palica_napetost B l v x₀ U t h).1
example := povzetek_palica 1 1 1 0 1 0 ((((((hasDerivAt_id' (0 : ℝ)).const_mul 1).const_add 0).const_mul 1).const_mul
  1).congr_deriv (by norm_num))
/-- Povzetek: razmerje napetosti in enaki moči; idealni transformator: oddano delo = prejeto delo (ohranitev energije brez izgub) je predpostavka.
trditev: FIZ-SS-3/indukcija#povzetek-transformator
besedilo: »Transformator: $\dfrac{U_2}{U_1} = \dfrac{N_2}{N_1}$; idealni ima $U_1 I_1 = U_2 I_2$« -/
theorem povzetek_transformator (N₁ N₂ U₁ U₂ I₁ I₂ e dt : ℝ) (h : Trafo N₁ N₂ U₁ U₂ e) (h1 : U₁ ≠ 0) (ht : dt ≠ 0)
    (hE : U₁ * I₁ * dt = U₂ * I₂ * dt) : U₂ / U₁ = N₂ / N₁ ∧ U₁ * I₁ = U₂ * I₂ :=
  ⟨transformator _ _ _ _ e h h1, idealni_transformator _ _ _ _ dt ht hE⟩
example := povzetek_transformator 200 60000 230 69000 2.1 0.007 1.15 1 trafo_zgled (by norm_num) (by norm_num)
  (by norm_num)

/-! ## Korak za korakom -/

/-- Tabela: ko polje v 0,1 s naraste za 0,2 T, se pretok skozi ovoj spremeni za +0,002 V s, napetost je 2 V.
trditev: FIZ-SS-3/indukcija#tabela-raste
besedilo: »| 1. polje raste | $+0{,}2\,\mathrm{T}$ | $+0{,}002\,\mathrm{V\,s}$ | $2\,\mathrm{V}$ |« -/
theorem tabela_raste (B : ℝ) : Fi (B + 0.2) 0.01 0 - Fi B 0.01 0 = 0.002 ∧
    Uind 100 (Fi B 0.01 0) (Fi (B + 0.2) 0.01 0) 0.1 = 2 := by
  rw [Uind, Fi0, Fi0]; constructor <;> ring_nf
/-- Tabela: pri stalnem polju ni spremembe pretoka in ni napetosti.
trditev: FIZ-SS-3/indukcija#tabela-stalno
besedilo: »| 2. polje stalno | $0$ | $0$ | $0$ |« -/
theorem tabela_stalno (B : ℝ) : B - B = 0 ∧ Fi B 0.01 0 - Fi B 0.01 0 = 0 ∧ Uind 100 (Fi B 0.01 0) (Fi B 0.01 0) 0.1 = 0 := by
  simp [Uind]
/-- Tabela: ko polje pade za 0,2 T, je sprememba pretoka −0,002 V s, napetost 2 V z nasprotnim predznakom.
trditev: FIZ-SS-3/indukcija#tabela-pada
besedilo: »| 3. polje pada | $-0{,}2\,\mathrm{T}$ | $-0{,}002\,\mathrm{V\,s}$ | $2\,\mathrm{V}$, obratno |« -/
theorem tabela_pada (B : ℝ) : Fi (B + (-0.2)) 0.01 0 - Fi B 0.01 0 = -0.002 ∧
    Uind 100 (Fi B 0.01 0) (Fi (B + (-0.2)) 0.01 0) 0.1 = -2 := by
  rw [Uind, Fi0, Fi0]; constructor <;> ring_nf
/-- Postopek: ΔΦ = S ΔB, npr. 0,01·0,2 = 0,002.
trditev: FIZ-SS-3/indukcija#postopek-pretok
besedilo: »Sprememba pretoka: $\Delta \Phi = S\,\Delta B$, npr. $0{,}01 \cdot 0{,}2 = 0{,}002$.« -/
theorem postopek_pretok (B₁ B₂ S : ℝ) : Fi B₂ S 0 - Fi B₁ S 0 = S * (B₂ - B₁) ∧ (0.01 * 0.2 : ℝ) = 0.002 :=
  ⟨(obrazci_1 1 B₁ B₂ S 1).1, by norm_num⟩
/-- Postopek: napetost N zaporednih ovojev, npr. 100·0,002/0,1 = 2.
trditev: FIZ-SS-3/indukcija#postopek-napetost
besedilo: »Napetost: $U_i = N \dfrac{\Delta \Phi}{\Delta t}$, npr. $100 \cdot \dfrac{0{,}002}{0{,}1} = 2$.« -/
theorem postopek_napetost (N : ℕ) (u : Fin N → ℝ) (dF dt : ℝ) (ht : dt ≠ 0) (h : ∀ i, u i * dt = dF) :
    ∑ i, u i = N * (dF / dt) ∧ (100 * (0.002 / 0.1) : ℝ) = 2 := ⟨indukcijski_zakon N u dF dt ht h, by norm_num⟩
example := postopek_napetost 3 (fun _ => 2) 1 0.5 (by norm_num) (fun _ => by norm_num)
/-- Postopek: predznak napetosti se ujema s predznakom spremembe polja; pri padanju je nasproten kot pri naraščanju.
trditev: FIZ-SS-3/indukcija#postopek-predznak
besedilo: »Predznak spremembe pove smer toka: ko polje pada, teče tok v nasprotno smer kot pri naraščanju.« -/
theorem postopek_predznak (N S B B' dt : ℝ) (hN : 0 < N) (hS : 0 < S) (ht : 0 < dt) :
    (0 < Uind N (Fi B S 0) (Fi B' S 0) dt ↔ B < B') ∧ (Uind N (Fi B S 0) (Fi B' S 0) dt < 0 ↔ B' < B) := by
  have e : Uind N (Fi B S 0) (Fi B' S 0) dt = N * S / dt * (B' - B) := by rw [Uind, Fi0, Fi0]; ring
  have hk : 0 < N * S / dt := by positivity
  rw [e]
  exact ⟨by rw [mul_pos_iff_of_pos_left hk, sub_pos], by rw [← neg_pos, ← mul_neg, mul_pos_iff_of_pos_left hk, neg_sub, sub_pos]⟩
example := postopek_predznak 100 0.01 0 0.2 0.1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: pri stalnem polju ni spremembe pretoka, napetosti in toka U/R, naj bo polje še tako močno.
trditev: FIZ-SS-3/indukcija#kviz1-stalno
besedilo: »Pri stalnem polju ni spremembe pretoka in toka ni, tudi če je polje zelo močno.« -/
theorem kviz1_stalno (N B S R dt : ℝ) : Fi B S 0 - Fi B S 0 = 0 ∧ Uind N (Fi B S 0) (Fi B S 0) dt / R = 0 := by
  simp [Uind]
/-- Kviz 2: pri nespremenjenem pretoku je napetost A nič, najmanjša med napetostmi pri naraščajočem pretoku.
trditev: FIZ-SS-3/indukcija#kviz2-miruje
besedilo: »Mirujoč magnet ne spremeni pretoka, zato je napetost v A enaka nič, torej najmanjša.« -/
theorem kviz2_miruje (N P P' dt : ℝ) (hN : 0 < N) (hP : P < P') (ht : 0 < dt) :
    Uind N P P 1 = 0 ∧ Uind N P P 1 < Uind N P P' dt := by
  have : 0 < P' - P := by linarith
  have e : Uind N P P 1 = 0 := by simp [Uind]
  exact ⟨e, by rw [e]; unfold Uind; positivity⟩
example := kviz2_miruje 1 0 1 1 (by norm_num) (by norm_num) (by norm_num)
/-- Kviz 2: B (0,5 s) in C (0,1 s) imata enako spremembo pretoka, napetost pri B je manjša.
trditev: FIZ-SS-3/indukcija#kviz2-cas
besedilo: »Daljši čas ne prinese več napetosti. Pri B je sprememba enaka kot pri C, a počasnejša, zato je napetost manjša.« -/
theorem kviz2_cas (P P' : ℝ) (hP : P < P') : Uind 500 P P' 0.5 < Uind 500 P P' 0.1 := by
  have : 0 < P' - P := by linarith
  unfold Uind; gcongr; norm_num
example := kviz2_cas 0 1 (by norm_num)
/-- Kviz 2: A = 0 < B < C < D, D je dvakratnik C.
trditev: FIZ-SS-3/indukcija#kviz2-izid
besedilo: »$U_i = N \dfrac{\Delta \Phi}{\Delta t}$: A nima spremembe ($0$), B ima večji $\Delta t$ kot C, D ima dvakrat več ovojev kot C.« -/
theorem kviz2_izid (P P' : ℝ) (hP : P < P') : (∀ dt, Uind 500 P P dt = 0) ∧ 0 < Uind 500 P P' 0.5 ∧
    Uind 500 P P' 0.5 < Uind 500 P P' 0.1 ∧ Uind 1000 P P' 0.1 = 2 * Uind 500 P P' 0.1 ∧
    Uind 500 P P' 0.1 < Uind 1000 P P' 0.1 := by
  have h : 0 < P' - P := by linarith
  refine ⟨fun dt => by simp [Uind], by unfold Uind; positivity, kviz2_cas P P' hP, by unfold Uind; ring, ?_⟩
  unfold Uind; gcongr; norm_num
example := kviz2_izid 0 1 (by norm_num)
/-- Kviz 3: stalen pretok (hitrost spreminjanja 0) da U₂ = 0.
trditev: FIZ-SS-3/indukcija#kviz3-baterija
besedilo: »Indukcija potrebuje spremembo pretoka. Stalen tok v primarni tuljavi da stalen pretok, zato je $U_2 = 0$.« -/
theorem kviz3_baterija (N₂ P U₂ t : ℝ) (h : HasDerivAt (fun _ : ℝ => N₂ * P) U₂ t) : U₂ = 0 :=
  h.unique (hasDerivAt_const t _)
example := kviz3_baterija 60 1 0 0 (hasDerivAt_const 0 _)
/-- Kviz 4: napetost enega ovoja je 0,004 V, tisočih 1000-krat toliko.
trditev: FIZ-SS-3/indukcija#kviz4-en-ovoj
besedilo: »To je napetost enega samega ovoja. Pomnožiti moraš še s številom ovojev $N$.« -/
theorem kviz4_en_ovoj (P : ℝ) : Uind 1 P (P + 2 / 10 ^ 4) 0.05 = 0.004 ∧
    ∀ N P' dt, Uind N P P' dt = N * Uind 1 P P' dt := by
  refine ⟨by unfold Uind; ring_nf, fun N P' dt => by unfold Uind; ring⟩
/-- Kviz 4: 0,01 dobiš z množenjem s časom; prava vrednost z deljenjem je drugačna.
trditev: FIZ-SS-3/indukcija#kviz4-mnozenje
besedilo: »Čas si pomnožil namesto delil. Šteje hitrost spremembe, $\Delta t$ je v imenovalcu.« -/
theorem kviz4_mnozenje (P : ℝ) : (1000 * (2 / 10 ^ 4) * 0.05 : ℝ) = 0.01 ∧ Uind 1000 P (P + 2 / 10 ^ 4) 0.05 ≠ 0.01 := by
  refine ⟨by norm_num, ?_⟩
  rw [show Uind 1000 P (P + 2 / 10 ^ 4) 0.05 = 4 by unfold Uind; ring_nf]; norm_num
/-- Kviz 4: 1000·2·10⁻⁴/0,05 = 4 V.
trditev: FIZ-SS-3/indukcija#kviz4-izid
besedilo: »$U_i = N \dfrac{\Delta \Phi}{\Delta t} = 1000 \cdot \dfrac{2\cdot10^{-4}\,\mathrm{V\,s}}{0{,}05\,\mathrm{s}} = 4\,\mathrm{V}$.« -/
theorem kviz4_izid (P : ℝ) : Uind 1000 P (P + 2 / 10 ^ 4) 0.05 = 1000 * (2 * 10 ^ (-4 : ℤ) / 0.05) ∧
    (1000 * (2 * 10 ^ (-4 : ℤ) / 0.05) : ℝ) = 4 := by
  constructor
  · unfold Uind; norm_num
  · norm_num
/-- Kviz 5: obrnjeno razmerje 230·2300/60 ≈ 8817 je napačno; na strani z manj ovoji je napetost nižja, U₂ = U₁N₂/N₁.
trditev: FIZ-SS-3/indukcija#kviz5-obrnjeno
besedilo: »Razmerje si obrnil. Na strani z manj ovoji je napetost nižja: $U_2 = U_1 \dfrac{N_2}{N_1}$.« -/
theorem kviz5_obrnjeno (N₁ N₂ U₁ U₂ e : ℝ) (h : Trafo N₁ N₂ U₁ U₂ e) (h1 : 0 < U₁) (h2 : 0 < N₂) (hN : N₂ < N₁) :
    U₂ < U₁ ∧ U₂ = U₁ * (N₂ / N₁) ∧ |230 * (2300 / 60) - (8817 : ℝ)| < 0.5 := by
  obtain ⟨h0, hr⟩ := trafo_razmerje h h1.ne'
  have hp : 0 < N₁ := h2.trans hN
  have e1 : U₂ = U₁ * (N₂ / N₁) := by rw [← hr]; field_simp
  refine ⟨?_, e1, by rw [abs_lt]; norm_num⟩
  have : N₂ / N₁ < 1 := (div_lt_one hp).2 hN
  rw [e1]; nlinarith
example := kviz5_obrnjeno 2300 60 230 6 0.1 ⟨by norm_num, by norm_num⟩ (by norm_num) (by norm_num) (by norm_num)
/-- Kviz 5: U₂ = 230·60/2300 = 6 V.
trditev: FIZ-SS-3/indukcija#kviz5-izid
besedilo: »$U_2 = 230\,\mathrm{V} \cdot \dfrac{60}{2300} = 6\,\mathrm{V}$.« -/
theorem kviz5_izid (U₂ e : ℝ) (h : Trafo 2300 60 230 U₂ e) : U₂ = 230 * (60 / 2300) ∧ U₂ = 6 := by
  have e0 : e = 0.1 := by linarith [h.prim]
  rw [h.sek, e0]; norm_num
example := kviz5_izid 6 0.1 ⟨by norm_num, by norm_num⟩
/-- Kviz 6: 2,5 dobiš s stranico namesto ploščine; ploščina je 0,10² = 0,010 m².
trditev: FIZ-SS-3/indukcija#kviz6-stranica
besedilo: »Ploščina kvadrata je stranica na kvadrat: $S = (0{,}10\,\mathrm{m})^2 = 0{,}010\,\mathrm{m^2}$.« -/
theorem kviz6_stranica : (10 * cm) ^ 2 = 0.10 ^ 2 ∧ (0.10 ^ 2 : ℝ) = 0.010 ∧ |Uind 1 (Fi 0.50 (10 * cm) 0) 0 0.020| = 2.5 := by
  refine ⟨by norm_num [cm], by norm_num, ?_⟩
  rw [Uind, Fi0]; norm_num [cm]
/-- Kviz 6: 2500 dobiš s ploščino 100 v cm²; 100 cm² = 0,010 m².
trditev: FIZ-SS-3/indukcija#kviz6-enote
besedilo: »Ploščino moraš vstaviti v $\mathrm{m^2}$: $100\,\mathrm{cm^2} = 0{,}010\,\mathrm{m^2}$.« -/
theorem kviz6_enote : 100 * cm2 = 0.010 ∧ |Uind 1 (Fi 0.50 100 0) 0 0.020| = 2500 := by
  refine ⟨by norm_num [cm2, cm], ?_⟩
  rw [Uind, Fi0]; norm_num
/-- Kviz 6: |ΔΦ| = 5,0·10⁻³ V s, velikost napetosti 0,25 V.
trditev: FIZ-SS-3/indukcija#kviz6-izid
besedilo: »$\Delta\Phi = S\,\Delta B = 0{,}010\,\mathrm{m^2} \cdot 0{,}50\,\mathrm{T} = 5{,}0\cdot10^{-3}\,\mathrm{V\,s}$, $U_i = \dfrac{\Delta\Phi}{\Delta t} = \dfrac{5{,}0\cdot10^{-3}\,\mathrm{V\,s}}{0{,}020\,\mathrm{s}} = 0{,}25\,\mathrm{V}$.« -/
theorem kviz6_izid : |Fi 0 ((10 * cm) ^ 2) 0 - Fi 0.50 ((10 * cm) ^ 2) 0| = 0.010 * 0.50 ∧
    (0.010 * 0.50 : ℝ) = 5.0 * 10 ^ (-3 : ℤ) ∧
    |Uind 1 (Fi 0.50 ((10 * cm) ^ 2) 0) (Fi 0 ((10 * cm) ^ 2) 0) 0.020| = 5.0 * 10 ^ (-3 : ℤ) / 0.020 ∧
    (5.0 * 10 ^ (-3 : ℤ) / 0.020 : ℝ) = 0.25 := by
  rw [Uind, Fi0, Fi0]; refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [cm]
/-- Kviz 7: 4 A je tok sekundarja 46/11,5; primar z višjo napetostjo ima manjši tok.
trditev: FIZ-SS-3/indukcija#kviz7-sekundar
besedilo: »To je tok v sekundarni tuljavi, $\dfrac{46\,\mathrm{W}}{11{,}5\,\mathrm{V}}$. Primarna stran ima višjo napetost in zato manjši tok.« -/
theorem kviz7_sekundar (I₁ I₂ : ℝ) (h1 : 230 * I₁ = 46) (h2 : 11.5 * I₂ = 46) :
    I₂ = 46 / 11.5 ∧ I₂ = 4 ∧ (11.5 : ℝ) < 230 ∧ I₁ < I₂ := by
  have a : I₂ = 4 := by linarith
  have b : I₁ = 0.2 := by linarith
  rw [a, b]; norm_num
example := kviz7_sekundar 0.2 4 (by norm_num) (by norm_num)
/-- Kviz 7: iz enakih moči I₁/I₂ = U₂/U₁; obrnjeno razmerje da 4·230/11,5 = 80.
trditev: FIZ-SS-3/indukcija#kviz7-obrnjeno
besedilo: »Razmerje tokov si obrnil: $\dfrac{I_1}{I_2} = \dfrac{U_2}{U_1}$, zato je primarni tok manjši od sekundarnega: $I_1 = \dfrac{P}{U_1}$.« -/
theorem kviz7_obrnjeno (U₁ U₂ I₁ I₂ P : ℝ) (h1 : 0 < U₂) (hU : U₂ < U₁) (hI : 0 < I₂) (hP : U₁ * I₁ = P)
    (hP2 : U₂ * I₂ = P) : I₁ / I₂ = U₂ / U₁ ∧ I₁ < I₂ ∧ I₁ = P / U₁ ∧ (4 * (230 / 11.5) : ℝ) = 80 := by
  have h0 : 0 < U₁ := h1.trans hU
  have e : I₁ = P / U₁ := by rw [← hP]; field_simp
  refine ⟨by rw [div_eq_div_iff hI.ne' h0.ne']; linarith, ?_, e, by norm_num⟩
  exact (visja_napetost U₂ I₂ U₁ I₁ h1 hI (by rw [hP, hP2]) hU).1
example := kviz7_obrnjeno 230 11.5 0.2 4 46 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Kviz 7: I₁ = 46/230 = 0,20 A.
trditev: FIZ-SS-3/indukcija#kviz7-izid
besedilo: »Idealni transformator ne izgublja moči: $U_1 I_1 = P$, torej $I_1 = \dfrac{46\,\mathrm{W}}{230\,\mathrm{V}} = 0{,}20\,\mathrm{A}$.« -/
theorem kviz7_izid (I₁ I₂ : ℝ) (h : 230 * I₁ = 11.5 * I₂) (hP : 11.5 * I₂ = 46) :
    230 * I₁ = 46 ∧ I₁ = 46 / 230 ∧ I₁ = 0.20 := by
  have : I₁ = 0.2 := by linarith
  rw [this]; norm_num
example := kviz7_izid 0.2 4 (by norm_num) (by norm_num)
/-- Kviz 8: s cos 30° dobiš 0,87 mWb; pravi kot med poljem in pravokotnico je 90° − 30° = 60°.
trditev: FIZ-SS-3/indukcija#kviz8-kot
besedilo: »Vzel si $\cos 30^\circ$. Kot $\alpha$ v $\Phi = B S \cos\alpha$ je med poljem in pravokotnico na ploskev, tu $60^\circ$.« -/
theorem kviz8_kot : |Fi 0.20 (50 * cm2) 30 * 1000 - 0.87| < 0.005 ∧ (90 - 30 : ℝ) = 60 ∧
    Fi 0.20 (50 * cm2) 60 ≠ Fi 0.20 (50 * cm2) 30 := by
  have a : 1.732 < √3 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √3 < 1.733 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨?_, by norm_num, fun h => ?_⟩
  · rw [Fi, cos30]; norm_num [cm2, cm]; rw [abs_lt]; constructor <;> linarith
  · rw [Fi, Fi, cos30, cos60] at h; norm_num [cm2, cm] at h; linarith
/-- Kviz 8: 1,0 mWb je največji pretok (pravokotno polje); pri 60° je manjši.
trditev: FIZ-SS-3/indukcija#kviz8-najvecji
besedilo: »To je največji pretok, ko je ploskev pravokotna na polje. Pri $\alpha = 60^\circ$ je manjši.« -/
theorem kviz8_najvecji : Fi 0.20 (50 * cm2) 0 * 1000 = 1.0 ∧ (∀ x, Fi 0.20 (50 * cm2) x ≤ Fi 0.20 (50 * cm2) 0) ∧
    Fi 0.20 (50 * cm2) 60 < Fi 0.20 (50 * cm2) 0 := by
  have h := pretok_zasuk 0.20 (50 * cm2) (by norm_num) (by unfold cm2 cm; positivity)
  exact ⟨by rw [Fi0]; norm_num [cm2, cm], h.2.1, h.2.2.2 0 60 (by norm_num) (by norm_num) (by norm_num)⟩
/-- Kviz 8: S = 5,0·10⁻³ m², α = 60°, pretok 5,0·10⁻⁴ V s = 0,50 mWb.
trditev: FIZ-SS-3/indukcija#kviz8-izid
besedilo: »$S = 5{,}0\cdot10^{-3}\,\mathrm{m^2}$, $\alpha = 90^\circ - 30^\circ = 60^\circ$; $\Phi = 0{,}20\,\mathrm{T} \cdot 5{,}0\cdot10^{-3}\,\mathrm{m^2} \cdot \cos 60^\circ = 5{,}0\cdot10^{-4}\,\mathrm{V\,s} = 0{,}50\,\mathrm{mWb}$.« -/
theorem kviz8_izid (B n : E3) (hB : ‖B‖ = 0.20) (hn : ‖n‖ = 1) (h : angle B n = st (90 - 30)) :
    50 * cm2 = 5.0 * 10 ^ (-3 : ℤ) ∧ (90 - 30 : ℝ) = 60 ∧
      pretok B n (50 * cm2) = 0.20 * (5.0 * 10 ^ (-3 : ℤ)) * cos (st 60) ∧
      pretok B n (50 * cm2) = 5.0 * 10 ^ (-4 : ℤ) ∧ (5.0 * 10 ^ (-4 : ℤ) : ℝ) = 0.50 / 1000 := by
  have e : 50 * cm2 = 5.0 * 10 ^ (-3 : ℤ) := by norm_num [cm2, cm]
  have e1 : (90 - 30 : ℝ) = 60 := by norm_num
  have e2 := Fi_kot B n (50 * cm2) _ hn h
  rw [hB, e1, Fi, e] at e2
  rw [e]
  exact ⟨rfl, e1, e2, by rw [e2, cos60]; norm_num, by norm_num⟩
/-- Priča za polje 0,20 T pod kotom 60° na pravokotnico.
pomozno -/
theorem prica60 : ∃ B n : E3, ‖B‖ = 0.20 ∧ ‖n‖ = 1 ∧ angle B n = st (90 - 30) := by
  have h1 : ‖(!₂[1 / 2, √3 / 2, 0] : E3)‖ = 1 := by
    rw [EuclideanSpace.norm_eq, Fin.sum_univ_three]
    norm_num [div_pow, Real.sq_sqrt]
  have h2 : ‖((0.20 : ℝ) • EuclideanSpace.single 0 1 : E3)‖ = 0.20 := by rw [norm_smul, enota_e]; norm_num
  refine ⟨(0.20 : ℝ) • EuclideanSpace.single 0 1, !₂[1 / 2, √3 / 2, 0], h2, h1, ?_⟩
  rw [InnerProductGeometry.angle_smul_left_of_pos _ _ (by norm_num), angle, enota_e, h1,
    show st (90 - 30) = π / 3 by unfold st; ring, ← arccos_cos (x := π / 3) (by positivity) (by linarith [pi_pos]),
    cos_pi_div_three]
  congr 1
  simp [EuclideanSpace.inner_single_left]
example : ∃ P : ℝ, P = 5.0 * 10 ^ (-4 : ℤ) := by
  obtain ⟨B, n, a, b, c⟩ := prica60
  exact ⟨_, (kviz8_izid B n a b c).2.2.2.1⟩
/-- Kviz 9: 405 000 dobiš s 45 namesto 45·10⁻⁶; 45 µT = 4,5·10⁻⁵ T.
trditev: FIZ-SS-3/indukcija#kviz9-enote
besedilo: »Gostoto polja moraš vstaviti v teslah: $45\,\mu\mathrm{T} = 4{,}5\cdot10^{-5}\,\mathrm{T}$.« -/
theorem kviz9_enote : (45 / 10 ^ 6 : ℝ) = 4.5 * 10 ^ (-5 : ℤ) ∧ (36 * 250 * 45 : ℝ) = 405000 := by norm_num
/-- Kviz 9: 0,20 dobiš s polovičnim razponom 18 m; celotna dolžina je 36 m.
trditev: FIZ-SS-3/indukcija#kviz9-pol
besedilo: »Krila so cela palica dolžine $36\,\mathrm{m}$, ne pol razpona.« -/
theorem kviz9_pol : |36 / 2 * 250 * (45 / 10 ^ 6) - (0.20 : ℝ)| < 0.005 ∧
    (36 / 2 * 250 * (45 / 10 ^ 6) : ℝ) ≠ 36 * 250 * (45 / 10 ^ 6) := by
  constructor
  · rw [abs_lt]; norm_num
  · norm_num
/-- Kviz 9: napetost je 36·250·4,5·10⁻⁵ = 0,405 V, zaokroženo 0,41 V (meja z ≤, ker je 0,405 točno na polovici).
trditev: FIZ-SS-3/indukcija#kviz9-izid
besedilo: »Krila so palica, ki seka navpične silnice: $U_i = l v B = 36\,\mathrm{m} \cdot 250\,\mathrm{m/s} \cdot 4{,}5\cdot10^{-5}\,\mathrm{T} \approx 0{,}41\,\mathrm{V}$.« -/
theorem kviz9_izid (x₀ U t : ℝ) (h : HasDerivAt (fun t => 4.5 * 10 ^ (-5 : ℤ) * (36 * (x₀ + 250 * t))) U t) :
    U = 36 * 250 * (4.5 * 10 ^ (-5 : ℤ)) ∧ |U - 0.41| ≤ 0.005 := by
  have e := (palica_napetost _ _ _ _ _ _ h).1
  exact ⟨e, by rw [e, abs_le]; norm_num⟩
example := kviz9_izid 0 0.405 0 ((((((hasDerivAt_id' (0 : ℝ)).const_mul 250).const_add 0).const_mul 36).const_mul
  (4.5 * 10 ^ (-5 : ℤ))).congr_deriv (by norm_num))

end Evklid.Lekcije.FIZ_SS_3.Indukcija
