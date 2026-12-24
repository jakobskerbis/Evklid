/-
vir: content/lessons/MAT-SS-1/togi-premiki.md
sha256: 20a844625de89e029cc5c269216b15d286b84c6287751b4d1e1fa29f33f8ee8c
Model: ravnina je ℂ, točka T(x, y) je x + yi (`⟨x, y⟩`), razdalja je evklidska (`dist`), koti so Mathlibov `∠`.
Vzporedni premik za (p, q) je z ↦ z + (p + qi); vrtež okoli S je z ↦ S + e(z − S) z ‖e‖ = 1 (e = cos φ + i sin φ,
pozitivna smer pri φ > 0; vrtež za 90° je e = i); zrcaljenje čez premico skozi točko a s smernim enotskim u je
z ↦ a + u²·conj(z − a) (os x: a = 0, u = 1; os y: u = i; y = x in y = −x: u² = ±i); zrcaljenje čez točko S je
z ↦ 2S − z. Orientacija trikotnika ABC je predznak `orient A B C = (B − A)ₓ(C − A)_y − (B − A)_y(C − A)ₓ`
(> 0: nasproti urinemu kazalcu). »≈ a« je |vrednost − a| < ½·10⁻ᵏ.
Osnovni togi premiki so `Osnovni` (premik, zrcaljenje čez premico, zrcaljenje čez točko, vrtež), njihovo zaporedje je
`zaporedje` (kompozitum po seznamu). Premica y = x je skozi O v smeri enotskega u z u.im = u.re, y = −x pa u.im = −u.re.
Ni v Leanu: zgodbe (papirnati trikotnik, igra, sestavljanka, biljard, zaklad, Tjašini odtisi), risbe in simulacija
(»Zrcaljenje čez premico in točko, orientacija«); definicije (preslikava, slika, usmerjena daljica, pozitivna smer)
kot opis; »izreki SSS ... povedo, kdaj premik obstaja« (dokazano za trikotnika z enakimi tremi stranicami:
`skladna_ista_orientacija`, `skladna_nasprotna_orientacija`); da je vsak togi premik zaporedje osnovnih (lekcija tega ne
trdi); kot TST' pri splošnem vrtežu (dokazan je kot 90° za e = i in |ST'| = |ST| za vsak vrtež); skladnost trikotnikov 1–3
z ABC v kvizu 1 (opis risbe; orientacije in zrcaljenje čez os x so dokazani) in kviz 6 (razvrščanje korakov konstrukcije);
Ninin zapis v kvizu 5 (napačni koraki); Postopek, točkovanje. Pri Primeru 3 je »vpadni kot je enak odbojnemu« dokazan za
izračunano točko R(6,5; 0) (∠ARO = ∠BRX, X = 10), da je R edina točka roba na premici AB', pa kot ↔.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.TogiPremiki

open Real EuclideanGeometry ComplexConjugate
open scoped Congruent

/-- Vzporedni premik za (p, q). -/
def premik (p q : ℝ) (z : ℂ) : ℂ := z + ⟨p, q⟩

/-- Vrtež okoli S z enotskim e (‖e‖ = 1). -/
def vrtez (S e z : ℂ) : ℂ := S + e * (z - S)

/-- Zrcaljenje čez premico skozi a s smernim enotskim vektorjem u: z ↦ a + u²·conj(z − a). -/
def zrcPremica (a u z : ℂ) : ℂ := a + u ^ 2 * conj (z - a)

/-- Zrcaljenje čez točko S: z ↦ 2S − z. -/
def zrcTocka (S z : ℂ) : ℂ := 2 * S - z

/-- Orientacija trikotnika ABC (dvojna predznačena ploščina). -/
def orient (A B C : ℂ) : ℝ := (B - A).re * (C - A).im - (B - A).im * (C - A).re

/-! ## 2. Togi premik ohranja razdalje in kote -/

/-- Razlaga 2, Ustno vprašanje 1, Povzetek: preslikava, ki ohranja razdalje, ohranja kote, in slika trikotnika je
z njim skladna.
trditev: MAT-SS-1/togi-premiki#ohranja-kote
besedilo: »Ker se dolžine ne spremenijo, se ne spremenijo niti koti. Slika lika je zato lik, ki je z njim skladen.« -/
theorem ohranja_kote (f : ℂ → ℂ) (hf : ∀ z w, dist (f z) (f w) = dist z w) (A B C : ℂ) :
    (![A, B, C] ≅ ![f A, f B, f C]) ∧ ∠ (f A) (f B) (f C) = ∠ A B C := by
  have h := side_side_side (hf A B).symm (hf B C).symm (hf C A).symm
  exact ⟨h, by simpa using (angle_eq_of_congruent h 0 1 2).symm⟩

example := ohranja_kote (premik 6 (-2)) (fun z w => by unfold premik; exact dist_add_right _ _ _) ⟨-4, 1⟩ ⟨-1, 1⟩ ⟨-3, 3⟩

/-- Razlaga 3: vzporedni premik ohranja razdalje.
pomozno – lekcija ne izreče posebej, da vzporedni premik ohranja razdalje; to pove le skupaj za vse štiri osnovne toge premike -/
theorem premik_razdalje (z w : ℂ) (a b : ℝ) : dist (premik a b z) (premik a b w) = dist z w := by
  unfold premik; exact dist_add_right _ _ _

/-- Razlaga 6: vrtež (‖e‖ = 1) ohranja razdalje.
trditev: MAT-SS-1/togi-premiki#vrtez-razdalje
besedilo: »Vrtež je togi premik« -/
theorem vrtez_razdalje (S e : ℂ) (he : ‖e‖ = 1) (z w : ℂ) : dist (vrtez S e z) (vrtez S e w) = dist z w := by
  unfold vrtez
  rw [dist_eq_norm, dist_eq_norm, show S + e * (z - S) - (S + e * (w - S)) = e * (z - w) by ring, norm_mul, he,
    one_mul]

example := vrtez_razdalje 0 Complex.I Complex.norm_I ⟨3, 1⟩ ⟨5, 1⟩

/-- Razlaga 4: zrcaljenje čez premico (‖u‖ = 1) ohranja razdalje.
trditev: MAT-SS-1/togi-premiki#zrc-razdalje
besedilo: »Zrcaljenje ohranja razdalje« -/
theorem zrc_razdalje (a u : ℂ) (hu : ‖u‖ = 1) (z w : ℂ) :
    dist (zrcPremica a u z) (zrcPremica a u w) = dist z w := by
  unfold zrcPremica
  rw [dist_eq_norm, dist_eq_norm,
    show a + u ^ 2 * conj (z - a) - (a + u ^ 2 * conj (w - a)) = u ^ 2 * conj (z - w) by
      rw [map_sub, map_sub, map_sub]; ring,
    norm_mul, norm_pow, hu, one_pow, one_mul, Complex.norm_conj]

example := zrc_razdalje 0 Complex.I Complex.norm_I ⟨3, 1⟩ ⟨5, 1⟩

/-- Razlaga 5: zrcaljenje čez točko ohranja razdalje.
pomozno – lekcija ne izreče posebej, da zrcaljenje čez točko ohranja razdalje; to pove le skupaj za vse štiri osnovne toge premike -/
theorem zrcTocka_razdalje (S z w : ℂ) : dist (zrcTocka S z) (zrcTocka S w) = dist z w := by
  unfold zrcTocka
  rw [dist_eq_norm, dist_eq_norm, show 2 * S - z - (2 * S - w) = -(z - w) by ring, norm_neg]

/-- Osnovni togi premiki: vzporedni premik, zrcaljenje čez premico, zrcaljenje čez točko, vrtež. -/
inductive Osnovni : (ℂ → ℂ) → Prop
  | premik (p q : ℝ) : Osnovni (premik p q)
  | premica (a u : ℂ) (hu : ‖u‖ = 1) : Osnovni (zrcPremica a u)
  | tocka (S : ℂ) : Osnovni (zrcTocka S)
  | vrtez (S e : ℂ) (he : ‖e‖ = 1) : Osnovni (vrtez S e)

/-- Zaporedje osnovnih premikov: f₁, nato f₂, … (seznam po vrsti). -/
def zaporedje (fs : List (ℂ → ℂ)) (z : ℂ) : ℂ := fs.foldl (fun w f => f w) z

/-- Pomožna trditev: točki D in C', enako oddaljeni od A' in od B' ter na istem bregu premice A'B', sta isti.
pomozno – orodje: tretje oglišče je z razdaljama in orientacijo določeno -/
theorem tretja_tocka {A B C D : ℂ} (hd : B - A ≠ 0) (h1 : dist A D = dist A C) (h2 : dist B D = dist B C)
    (ho : 0 < orient A B D * orient A B C) : D = C := by
  obtain ⟨a1, a2⟩ := A; obtain ⟨b1, b2⟩ := B; obtain ⟨c1, c2⟩ := C; obtain ⟨d1, d2⟩ := D
  have hn : 0 < (b1 - a1) ^ 2 + (b2 - a2) ^ 2 := by
    by_contra hh; have e1 : b1 - a1 = 0 := by nlinarith [sq_nonneg (b1 - a1), sq_nonneg (b2 - a2)]
    have e2 : b2 - a2 = 0 := by nlinarith [sq_nonneg (b1 - a1), sq_nonneg (b2 - a2)]
    exact hd (Complex.ext (by simpa using e1) (by simpa using e2))
  rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im, Real.sqrt_inj (by positivity) (by positivity)] at h1 h2
  unfold orient at ho; simp only [Complex.sub_re, Complex.sub_im] at h1 h2 ho
  -- komponenta vzdolž AB je enaka
  have hs : (b1 - a1) * (d1 - c1) + (b2 - a2) * (d2 - c2) = 0 := by linarith
  -- kvadrata orientacij sta enaka
  have hq : ((b1 - a1) * (d2 - a2) - (b2 - a2) * (d1 - a1)) ^ 2 = ((b1 - a1) * (c2 - a2) - (b2 - a2) * (c1 - a1)) ^ 2 := by
    have hs' : (b1 - a1) * (d1 - a1) + (b2 - a2) * (d2 - a2) = (b1 - a1) * (c1 - a1) + (b2 - a2) * (c2 - a2) := by linarith
    have g1 : ((b1 - a1) * (d2 - a2) - (b2 - a2) * (d1 - a1)) ^ 2 = ((b1 - a1) ^ 2 + (b2 - a2) ^ 2) *
        ((a1 - d1) ^ 2 + (a2 - d2) ^ 2) - ((b1 - a1) * (d1 - a1) + (b2 - a2) * (d2 - a2)) ^ 2 := by ring
    rw [g1, h1, hs']; ring
  have ht : (b1 - a1) * (d2 - c2) - (b2 - a2) * (d1 - c1) = 0 := by
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp hq with h | h
    · linarith
    · rw [h] at ho; nlinarith [sq_nonneg ((b1 - a1) * (c2 - a2) - (b2 - a2) * (c1 - a1))]
  have k1 : ((b1 - a1) ^ 2 + (b2 - a2) ^ 2) * (d1 - c1) = 0 := by linear_combination (b1 - a1) * hs - (b2 - a2) * ht
  have k2 : ((b1 - a1) ^ 2 + (b2 - a2) ^ 2) * (d2 - c2) = 0 := by linear_combination (b2 - a2) * hs + (b1 - a1) * ht
  exact Complex.ext (sub_eq_zero.mp ((mul_eq_zero.mp k1).resolve_left hn.ne'))
    (sub_eq_zero.mp ((mul_eq_zero.mp k2).resolve_left hn.ne'))

/-! ## 3.–6. Koordinatna pravila in negibne točke -/

/-- Razlaga 3: v koordinatah T(x, y) ↦ T'(x + p, y + q).
trditev: MAT-SS-1/togi-premiki#premik-koord
besedilo: »T(x, y) \mapsto T'(x + p, y + q)« -/
theorem premik_koord (p q x y : ℝ) : premik p q ⟨x, y⟩ = ⟨x + p, y + q⟩ := by
  unfold premik; apply Complex.ext <;> simp

/-- Razlaga 3, premisli 1, Povzetek: vzporedni premik za (p, q) ≠ (0, 0) ne pusti nobene točke na mestu.
trditev: MAT-SS-1/togi-premiki#premik-brez-negibnih
besedilo: »Pri neničelnem vzporednem premiku ($p$ in $q$ nista oba $0$) nobena točka ne ostane na mestu.« -/
theorem premik_brez_negibnih (p q : ℝ) (h : (p, q) ≠ (0, 0)) (z : ℂ) : premik p q z ≠ z := by
  unfold premik
  intro hz
  apply h
  have : (⟨p, q⟩ : ℂ) = 0 := by
    have := congrArg (· - z) hz; simpa using this
  have h1 := congrArg Complex.re this
  have h2 := congrArg Complex.im this
  simp at h1 h2
  rw [h1, h2]

example := premik_brez_negibnih 6 (-2) (by simp) ⟨-4, 1⟩

/-- Premisli 1: vsaka točka se premakne za isto dolžino |PQ| = √(p² + q²) > 0, zato nobena ne ostane na mestu; pri vrtežu ostane
na mestu središče, pri zrcaljenju čez premico točka na osi, pri zrcaljenju čez točko središče.
trditev: MAT-SS-1/togi-premiki#premisli1
besedilo: »Nobene. Vsaka točka se premakne za isto dolžino $|PQ| > 0$, zato nobena ne ostane, kjer je bila. Pri vrtežu in zrcaljenju je drugače: tam negibne točke obstajajo.« -/
theorem premisli1 {p q : ℝ} (h : (p, q) ≠ (0, 0)) :
    (∀ z, dist z (premik p q z) = √(p ^ 2 + q ^ 2)) ∧ 0 < √(p ^ 2 + q ^ 2) ∧ (∀ z, premik p q z ≠ z) ∧
      ∀ S e a u : ℂ, vrtez S e S = S ∧ zrcPremica a u a = a ∧ zrcTocka S S = S := by
  have hpos : 0 < p ^ 2 + q ^ 2 := by
    rcases eq_or_ne p 0 with rfl | hp
    · have hq : q ≠ 0 := fun hq => h (by rw [hq])
      positivity
    · positivity
  refine ⟨fun z => ?_, Real.sqrt_pos.mpr hpos, premik_brez_negibnih p q h, fun S e a u => ⟨?_, ?_, ?_⟩⟩
  · unfold premik; rw [Complex.dist_eq_re_im]; simp
  · unfold vrtez; ring
  · unfold zrcPremica; simp
  · unfold zrcTocka; ring

example := premisli1 (p := 6) (q := -2) (by simp)

/-- Razlaga 4 in Povzetek (tabela): os x: (x, y) ↦ (x, −y), os y: (−x, y), y = x: (y, x), y = −x: (−y, −x);
os x je u = 1, os y je u = i, y = x je u² = i, y = −x je u² = −i.
trditev: MAT-SS-1/togi-premiki#zrcaljenja-koord
besedilo: »čez premico $y = x$ (simetrala lihih kvadrantov): $(x, y) \mapsto (y, x)$« -/
theorem zrcaljenja_koord (x y : ℝ) (u : ℂ) :
    zrcPremica 0 1 ⟨x, y⟩ = ⟨x, -y⟩ ∧ zrcPremica 0 Complex.I ⟨x, y⟩ = ⟨-x, y⟩ ∧
      (u ^ 2 = Complex.I → zrcPremica 0 u ⟨x, y⟩ = ⟨y, x⟩) ∧
      (u ^ 2 = -Complex.I → zrcPremica 0 u ⟨x, y⟩ = ⟨-y, -x⟩) := by
  unfold zrcPremica
  refine ⟨?_, ?_, fun h => ?_, fun h => ?_⟩
  · apply Complex.ext <;> simp
  · apply Complex.ext <;> simp
  · rw [h]; apply Complex.ext <;> simp
  · rw [h]; apply Complex.ext <;> simp

/-- Pomožna trditev: smerna vektorja premic y = x in y = −x, u = (1 + i)/√2 in v = (1 − i)/√2, sta enotska, u² = i, v² = −i.
pomozno – orodje: konkretna smerna vektorja -/
theorem smer_simetral : (((1 + Complex.I) / (√2 : ℝ)) ^ 2 = Complex.I ∧ ‖(1 + Complex.I) / (√2 : ℝ)‖ = 1) ∧
    ((1 - Complex.I) / (√2 : ℝ)) ^ 2 = -Complex.I ∧ ‖(1 - Complex.I) / (√2 : ℝ)‖ = 1 := by
  have h2 : ((√2 : ℝ) : ℂ) ^ 2 = 2 := by rw [← Complex.ofReal_pow, Real.sq_sqrt (by norm_num)]; norm_num
  have hne : ((√2 : ℝ) : ℂ) ≠ 0 := by rw [Complex.ofReal_ne_zero]; positivity
  have a1 : ((1 + Complex.I) / (√2 : ℝ)) ^ 2 = Complex.I := by
    rw [div_pow, h2]; field_simp; ring_nf; rw [Complex.I_sq]; ring
  have a2 : ((1 - Complex.I) / (√2 : ℝ)) ^ 2 = -Complex.I := by
    rw [div_pow, h2]; field_simp; ring_nf; rw [Complex.I_sq]; ring
  refine ⟨⟨a1, ?_⟩, a2, ?_⟩
  · exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).mp (by rw [← norm_pow, a1, Complex.norm_I])
  · exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).mp (by rw [← norm_pow, a2, norm_neg, Complex.norm_I])

example := ((zrcaljenja_koord 4 1 ((1 + Complex.I) / (√2 : ℝ))).2.2.1) smer_simetral.1.1
example := ((zrcaljenja_koord 4 1 ((1 - Complex.I) / (√2 : ℝ))).2.2.2) smer_simetral.2.1

/-- Razlaga 4: premica y = −x gre skozi O v smeri enotskega v z v.im = −v.re; zrcaljenje čez njo je (x, y) ↦ (−y, −x),
njene točke (t, −t) pa ostanejo na mestu.
trditev: MAT-SS-1/togi-premiki#zrcaljenje-minus-x
besedilo: »čez premico $y = -x$ (simetrala sodih kvadrantov): $(x, y) \mapsto (-y, -x)$.« -/
theorem zrcaljenje_minus_x {v : ℂ} (hv : ‖v‖ = 1) (hs : v.im = -v.re) (x y t : ℝ) :
    zrcPremica 0 v ⟨x, y⟩ = ⟨-y, -x⟩ ∧ zrcPremica 0 v ⟨t, -t⟩ = ⟨t, -t⟩ := by
  have h1 : v.re ^ 2 + v.im ^ 2 = 1 := by
    have := Complex.normSq_eq_norm_sq v; rw [hv, Complex.normSq_apply] at this; nlinarith [this]
  have h2 : v ^ 2 = -Complex.I := by
    rw [hs] at h1; apply Complex.ext <;> simp [sq, hs]; nlinarith
  refine ⟨(zrcaljenja_koord x y v).2.2.2 h2, ?_⟩; rw [(zrcaljenja_koord t (-t) v).2.2.2 h2, neg_neg]

/-- Pomožna trditev: v = (1 − i)/√2 ima v.im = −v.re, u = (1 + i)/√2 ima u.im = u.re.
pomozno – orodje: konkretna smerna vektorja -/
theorem smer_simetral_koord : ((1 - Complex.I) / (√2 : ℝ)).im = -((1 - Complex.I) / (√2 : ℝ)).re ∧
    ((1 + Complex.I) / (√2 : ℝ)).im = ((1 + Complex.I) / (√2 : ℝ)).re := by
  constructor
  · rw [Complex.div_ofReal_im, Complex.div_ofReal_re]; simp; ring
  · rw [Complex.div_ofReal_im, Complex.div_ofReal_re]; simp

example := zrcaljenje_minus_x smer_simetral.2.2 smer_simetral_koord.1 4 1 2

/-- Povzetek (tabela): zrcaljenje čez y = x (skozi O v smeri enotskega u z u.im = u.re) da sliko (y, x); točke (t, t) mirujejo.
trditev: MAT-SS-1/togi-premiki#tabela-yx
besedilo: »| $y = x$ | $(y, x)$ |« -/
theorem tabela_yx {u : ℂ} (hu : ‖u‖ = 1) (hs : u.im = u.re) (x y t : ℝ) :
    zrcPremica 0 u ⟨x, y⟩ = ⟨y, x⟩ ∧ zrcPremica 0 u ⟨t, t⟩ = ⟨t, t⟩ := by
  have h1 : u.re ^ 2 + u.im ^ 2 = 1 := by
    have := Complex.normSq_eq_norm_sq u; rw [hu, Complex.normSq_apply] at this; nlinarith [this]
  have h2 : u ^ 2 = Complex.I := by
    rw [hs] at h1; apply Complex.ext <;> simp [sq, hs]; nlinarith
  exact ⟨(zrcaljenja_koord x y u).2.2.1 h2, (zrcaljenja_koord t t u).2.2.1 h2⟩

example := tabela_yx smer_simetral.1.2 smer_simetral_koord.2 4 1 2

/-- Povzetek (tabela): slika pri zrcaljenju čez y = −x je (−y, −x), to je isto kot čez y = x in nato še čez O.
trditev: MAT-SS-1/togi-premiki#tabela-minus-yx
besedilo: »| $y = -x$ | $(-y, -x)$ |« -/
theorem tabela_minus_yx {u v : ℂ} (hu : ‖u‖ = 1) (hu' : u.im = u.re) (hv : ‖v‖ = 1) (hv' : v.im = -v.re) (x y : ℝ) :
    zrcPremica 0 v ⟨x, y⟩ = ⟨-y, -x⟩ ∧ zrcPremica 0 v ⟨x, y⟩ = zrcTocka 0 (zrcPremica 0 u ⟨x, y⟩) := by
  have h := (zrcaljenje_minus_x hv hv' x y 0).1; refine ⟨h, ?_⟩; rw [h, (tabela_yx hu hu' x y 0).1]
  unfold zrcTocka; apply Complex.ext <;> simp

example := tabela_minus_yx smer_simetral.1.2 smer_simetral_koord.2 smer_simetral.2.2 smer_simetral_koord.1 4 1

/-- Razlaga 4: točke osi ostanejo na mestu (z = a + r·u, ‖u‖ = 1), in os je simetrala daljice TT': vsaka točka osi
je enako oddaljena od T in T'.
trditev: MAT-SS-1/togi-premiki#os-simetrala
besedilo: »Natančneje: os $s$ je simetrala daljice $TT'$. Točke na osi ostanejo na mestu.« -/
theorem os_simetrala (a u z : ℂ) (hu : ‖u‖ = 1) (r : ℝ) :
    zrcPremica a u (a + r * u) = a + r * u ∧ dist (a + r * u) z = dist (a + r * u) (zrcPremica a u z) := by
  have hfix : zrcPremica a u (a + r * u) = a + r * u := by
    unfold zrcPremica
    have hc : u * conj u = 1 := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, hu]; norm_num
    rw [show a + r * u - a = r * u by ring, map_mul, Complex.conj_ofReal]
    rw [show u ^ 2 * (↑r * conj u) = r * u * (u * conj u) by ring, hc, mul_one]
  refine ⟨hfix, ?_⟩
  have := zrc_razdalje a u hu (a + r * u) z
  rw [hfix] at this
  exact this.symm

example := os_simetrala 0 Complex.I ⟨3, 1⟩ Complex.norm_I 2

/-- Razlaga 4 (zakaj y = x): točka P(t, t) je enako oddaljena od T(x, y) in T'(y, x).
trditev: MAT-SS-1/togi-premiki#simetrala-yx
besedilo: »Vsaka točka premice $y = x$ je zato enako daleč od $T$ in $T'$« -/
theorem simetrala_yx (t x y : ℝ) : dist (⟨t, t⟩ : ℂ) ⟨x, y⟩ = dist (⟨t, t⟩ : ℂ) ⟨y, x⟩ := by
  rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; simp only; ring_nf

/-- Razlaga 4 (zgled): T(4, 1) ima čez y = x sliko (1, 4), čez y = −x pa (−1, −4).
trditev: MAT-SS-1/togi-premiki#zgled-41
besedilo: »Zgled: $T(4, 1)$ ima čez $y = x$ sliko $T_1(1, 4)$, čez $y = -x$ pa $T_2(-1, -4)$.« -/
theorem zgled_41 (u v : ℂ) (hu : u ^ 2 = Complex.I) (hv : v ^ 2 = -Complex.I) :
    zrcPremica 0 u ⟨4, 1⟩ = ⟨1, 4⟩ ∧ zrcPremica 0 v ⟨4, 1⟩ = ⟨-1, -4⟩ :=
  ⟨(zrcaljenja_koord 4 1 u).2.2.1 hu, (zrcaljenja_koord 4 1 v).2.2.2 hv⟩

example := zgled_41 _ _ smer_simetral.1.1 smer_simetral.2.1

/-- Razlaga 5, Ustno vprašanje 2: S je razpolovišče daljice TT' (T' = 2S − T), v koordinatah x' = 2x_S − x,
y' = 2y_S − y, čez O je slika (−x, −y).
trditev: MAT-SS-1/togi-premiki#zrctocka-lastnosti
besedilo: »Točka $S$ je razpolovišče daljice $TT'$. Čez izhodišče $O$ se spremenita predznaka obeh koordinat: $(x, y) \mapsto (-x, -y)$.« -/
theorem zrcTocka_lastnosti (S z : ℂ) (xS yS x y : ℝ) :
    midpoint ℝ z (zrcTocka S z) = S ∧ zrcTocka ⟨xS, yS⟩ ⟨x, y⟩ = ⟨2 * xS - x, 2 * yS - y⟩ ∧
      zrcTocka 0 ⟨x, y⟩ = ⟨-x, -y⟩ := by
  refine ⟨?_, ?_, ?_⟩
  · unfold zrcTocka; rw [midpoint_eq_smul_add]; simp only [invOf_eq_inv]
    rw [show z + (2 * S - z) = (2 : ℝ) • S by rw [two_smul]; ring, smul_smul]; norm_num
  · unfold zrcTocka; apply Complex.ext <;> simp
  · unfold zrcTocka; apply Complex.ext <;> simp

/-- Ustno vprašanje 2 (obratno): če je S razpolovišče TT', je T' = 2S − T (slika je določena enolično).
trditev: MAT-SS-1/togi-premiki#zrctocka-enolicno
besedilo: »Enačbi pomnožimo z $2$ in izrazimo $x' = 2x_S - x$ ter $y' = 2y_S - y$.« -/
theorem zrcTocka_enolicno (S z z' : ℂ) (h : midpoint ℝ z z' = S) : z' = zrcTocka S z := by
  unfold zrcTocka
  rw [midpoint_eq_smul_add] at h
  simp only [invOf_eq_inv] at h
  rw [← h, Complex.real_smul]; push_cast; ring

example := zrcTocka_enolicno 2 1 3 (by rw [midpoint_eq_smul_add]; norm_num)

/-- Razlaga 5: S(x_S, y_S) je razpolovišče daljice TT' za T(x, y), T'(x', y') natanko tedaj, ko je x' = 2x_S − x in y' = 2y_S − y.
trditev: MAT-SS-1/togi-premiki#zrctocka-formula
besedilo: »x' = 2x_S - x \qquad y' = 2y_S - y« -/
theorem zrcTocka_formula (xS yS x y x' y' : ℝ) :
    midpoint ℝ (⟨x, y⟩ : ℂ) ⟨x', y'⟩ = ⟨xS, yS⟩ ↔ x' = 2 * xS - x ∧ y' = 2 * yS - y := by
  rw [midpoint_eq_smul_add, Complex.ext_iff]
  simp only [invOf_eq_inv, Complex.smul_re, Complex.smul_im, Complex.add_re, Complex.add_im, smul_eq_mul]
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; constructor <;> ring

/-- Ponovitev: zrcaljenje čez točko S je T' = S + (S − T) (od T do S in še enkrat enako daleč), x' = 2x_S − x, y' = 2y_S − y.
trditev: MAT-SS-1/togi-premiki#zrctocka-ponovitev
besedilo: »čez točko $S$: $x' = 2x_S - x$, $y' = 2y_S - y$« -/
theorem zrcTocka_ponovitev (xS yS x y : ℝ) :
    zrcTocka ⟨xS, yS⟩ ⟨x, y⟩ = ⟨xS, yS⟩ + (⟨xS, yS⟩ - ⟨x, y⟩) ∧
      (zrcTocka ⟨xS, yS⟩ ⟨x, y⟩).re = 2 * xS - x ∧ (zrcTocka ⟨xS, yS⟩ ⟨x, y⟩).im = 2 * yS - y := by
  refine ⟨by unfold zrcTocka; ring, ?_, ?_⟩ <;> rw [(zrcTocka_lastnosti 0 0 xS yS x y).2.1]

/-- Pogoste napake: negativno ordinato −b (b > 0) vstaviš z oklepajem, y' = 2y_S − (−b) = 2y_S + b; zapis brez oklepaja 2y_S − b da
napačen predznak in drugo število.
trditev: MAT-SS-1/togi-premiki#predznak
besedilo: »Negativni $y$ vstavi v $y' = 2y_S - y$ z oklepajem, sicer dobiš napačen predznak.« -/
theorem predznak {b : ℝ} (hb : 0 < b) (xS yS x : ℝ) :
    (zrcTocka ⟨xS, yS⟩ ⟨x, -b⟩).im = 2 * yS - (-b) ∧ 2 * yS - (-b) = 2 * yS + b ∧ 2 * yS - (-b) ≠ 2 * yS - b := by
  refine ⟨(zrcTocka_ponovitev xS yS x (-b)).2.2, by ring, fun h => by linarith⟩

example := predznak two_pos 1 1 3

/-- Razlaga 6: središče vrteža ostane na mestu, |ST'| = |ST|; vrtež za 90° okoli O je (x, y) ↦ (−y, x), kot TOT'
je pravi (⟪T, T'⟫ = 0) in v pozitivni smeri (orient(O, T, T') = x² + y² > 0 za T ≠ O); dvakrat zapored je (−x, −y).
trditev: MAT-SS-1/togi-premiki#vrtez-lastnosti
besedilo: »Središče ostane na mestu. Vrtež za $90^\circ$ okoli izhodišča v pozitivni smeri: $$T(x, y) \mapsto T'(-y, x)$$« -/
theorem vrtez_lastnosti (S e z : ℂ) (he : ‖e‖ = 1) (x y : ℝ) :
    vrtez S e S = S ∧ dist S (vrtez S e z) = dist S z ∧ vrtez 0 Complex.I ⟨x, y⟩ = ⟨-y, x⟩ ∧
      inner ℝ (⟨x, y⟩ : ℂ) (vrtez 0 Complex.I ⟨x, y⟩) = 0 ∧
      orient 0 ⟨x, y⟩ (vrtez 0 Complex.I ⟨x, y⟩) = x ^ 2 + y ^ 2 ∧
      vrtez 0 Complex.I (vrtez 0 Complex.I ⟨x, y⟩) = ⟨-x, -y⟩ := by
  have hS : vrtez S e S = S := by unfold vrtez; ring
  refine ⟨hS, ?_, ?_, ?_, ?_, ?_⟩
  · have := vrtez_razdalje S e he S z; rwa [hS] at this
  · unfold vrtez; apply Complex.ext <;> simp
  · unfold vrtez; simp [Complex.inner]; ring
  · unfold vrtez orient; simp; ring
  · unfold vrtez; apply Complex.ext <;> simp

example := vrtez_lastnosti ⟨1, 2⟩ Complex.I ⟨3, 1⟩ Complex.norm_I 3 1

/-- Razlaga 6, Ustno vprašanje 3, Povzetek: zrcaljenje čez točko S je vrtež okoli S za 180° (e = −1 = cos π + i sin π).
trditev: MAT-SS-1/togi-premiki#zrctocka-je-vrtez
besedilo: »zrcaljenje čez točko je vrtež za $180^\circ$« -/
theorem zrcTocka_je_vrtez (S z : ℂ) : zrcTocka S z = vrtez S (-1) z ∧ Complex.exp (π * Complex.I) = -1 := by
  refine ⟨by unfold zrcTocka vrtez; ring, Complex.exp_pi_mul_I⟩

/-- Razlaga 6 (preizkus) in Pogoste napake: T(3, 1) ↦ (−1, 3); (1, 0) ↦ (0, 1); pravilo (x, y) ↦ (y, −x) je vrtež
v negativni smeri (e = −i: orient < 0).
trditev: MAT-SS-1/togi-premiki#vrtez-preizkus
besedilo: »Preveri na točki $(1, 0)$, ki mora iti v $(0, 1)$.« -/
theorem vrtez_preizkus : vrtez 0 Complex.I ⟨3, 1⟩ = ⟨-1, 3⟩ ∧ vrtez 0 Complex.I ⟨1, 0⟩ = ⟨0, 1⟩ ∧
    vrtez 0 (-Complex.I) ⟨3, 1⟩ = ⟨1, -3⟩ ∧ orient 0 ⟨3, 1⟩ (vrtez 0 (-Complex.I) ⟨3, 1⟩) < 0 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold vrtez; apply Complex.ext <;> simp
  · unfold vrtez; apply Complex.ext <;> simp
  · unfold vrtez; apply Complex.ext <;> simp
  · unfold vrtez orient; simp; norm_num

/-! ## 7. Orientacija -/

/-- Razlaga 7 in Povzetek: vzporedni premik ohrani orientacijo.
trditev: MAT-SS-1/togi-premiki#premik-orient
besedilo: »Potiskanje po mizi je vzporedni premik, vrtenje je vrtež. Oba orientacijo **ohranita**.« -/
theorem premik_orient (p q : ℝ) (A B C : ℂ) :
    orient (premik p q A) (premik p q B) (premik p q C) = orient A B C := by
  unfold orient premik; simp

/-- Razlaga 7 in Povzetek: vrtež (‖e‖ = 1) ohrani orientacijo.
trditev: MAT-SS-1/togi-premiki#vrtez-orient
besedilo: »Potiskanje po mizi je vzporedni premik, vrtenje je vrtež. Oba orientacijo **ohranita**.« -/
theorem vrtez_orient (S e : ℂ) (he : ‖e‖ = 1) (A B C : ℂ) :
    orient (vrtez S e A) (vrtez S e B) (vrtez S e C) = orient A B C := by
  have hn : e.re ^ 2 + e.im ^ 2 = 1 := by
    have := Complex.normSq_eq_norm_sq e
    rw [he, Complex.normSq_apply] at this; nlinarith [this]
  unfold orient vrtez
  simp only [add_sub_add_left_eq_sub, ← mul_sub, sub_sub_sub_cancel_right, Complex.mul_re, Complex.mul_im]
  linear_combination ((B - A).re * (C - A).im - (B - A).im * (C - A).re) * hn

example := vrtez_orient 0 Complex.I Complex.norm_I ⟨1, 1⟩ ⟨4, 1⟩ ⟨4, 3⟩

/-- Razlaga 7 in Povzetek: zrcaljenje čez premico (‖u‖ = 1) obrne orientacijo.
trditev: MAT-SS-1/togi-premiki#zrc-orient
besedilo: »Obračanje papirja je zrcaljenje čez premico, ki orientacijo **obrne**.« -/
theorem zrc_orient (a u : ℂ) (hu : ‖u‖ = 1) (A B C : ℂ) :
    orient (zrcPremica a u A) (zrcPremica a u B) (zrcPremica a u C) = -orient A B C := by
  have hn : (u ^ 2).re ^ 2 + (u ^ 2).im ^ 2 = 1 := by
    have := Complex.normSq_eq_norm_sq (u ^ 2)
    rw [norm_pow, hu, one_pow, Complex.normSq_apply] at this; nlinarith [this]
  unfold orient zrcPremica
  simp only [add_sub_add_left_eq_sub, ← mul_sub, ← map_sub, Complex.mul_re, Complex.mul_im, Complex.conj_re,
    Complex.conj_im, sub_sub_sub_cancel_right]
  linear_combination (-((B - A).re * (C - A).im - (B - A).im * (C - A).re)) * hn

example := zrc_orient 0 Complex.I Complex.norm_I ⟨2, 1⟩ ⟨5, 1⟩ ⟨2, 3⟩

/-- Razlaga 7, Pogoste napake, kviz 2: zrcaljenje čez točko orientacijo ohrani; dve zaporedni zrcaljenji čez
premici jo ohranita (vsako jo obrne enkrat).
trditev: MAT-SS-1/togi-premiki#dve-zrcaljenji
besedilo: »Vsako zrcaljenje čez premico orientacijo obrne, dvakrat obrnjena je spet prvotna.« -/
theorem dve_zrcaljenji (S a u b v : ℂ) (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) (A B C : ℂ) :
    orient (zrcTocka S A) (zrcTocka S B) (zrcTocka S C) = orient A B C ∧
      orient (zrcPremica b v (zrcPremica a u A)) (zrcPremica b v (zrcPremica a u B))
        (zrcPremica b v (zrcPremica a u C)) = orient A B C := by
  refine ⟨?_, ?_⟩
  · have := vrtez_orient S (-1) (by simp) A B C
    simp only [← (zrcTocka_je_vrtez S _).1] at this
    exact this
  · rw [zrc_orient b v hv, zrc_orient a u hu, neg_neg]

example := dve_zrcaljenji 0 0 Complex.I 0 1 Complex.norm_I (by simp) ⟨2, 1⟩ ⟨5, 1⟩ ⟨2, 3⟩

/-- Ustno vprašanje 1: osnovni premiki in vsako njihovo zaporedje ohranjajo razdalje; preslikava, ki ohranja razdalje, ohranja
kote in slika trikotnika mu je skladna; orientacijo med osnovnimi premiki obrne le zrcaljenje čez premico, drugi jo ohranijo.
trditev: MAT-SS-1/togi-premiki#ustno1
besedilo: »Togi premik je preslikava ravnine, ki ohranja razdalje: za poljubni točki $A$ in $B$ velja $|A'B'| = |AB|$. Ker se ohranijo dolžine, se ohranijo tudi koti, zato je slika lika z njim skladen lik. Osnovni togi premiki so vzporedni premik, zrcaljenje čez premico, zrcaljenje čez točko in vrtež, togi premik pa je tudi vsako njihovo zaporedje. Od osnovnih premikov orientacijo trikotnika obrne le zrcaljenje čez premico, drugi jo ohranijo.« -/
theorem ustno1 :
    (∀ fs : List (ℂ → ℂ), (∀ f ∈ fs, Osnovni f) → ∀ A B, dist (zaporedje fs A) (zaporedje fs B) = dist A B) ∧
    (∀ f : ℂ → ℂ, (∀ A B, dist (f A) (f B) = dist A B) →
      ∀ A B C, ∠ (f A) (f B) (f C) = ∠ A B C ∧ (![A, B, C] ≅ ![f A, f B, f C])) ∧
    ∀ f, Osnovni f → ((∃ a u, ‖u‖ = 1 ∧ f = zrcPremica a u) ∧ ∀ A B C, orient (f A) (f B) (f C) = -orient A B C) ∨
      (((∃ p q, f = premik p q) ∨ (∃ S, f = zrcTocka S) ∨ ∃ S e, ‖e‖ = 1 ∧ f = vrtez S e) ∧
        ∀ A B C, orient (f A) (f B) (f C) = orient A B C) := by
  refine ⟨?_, fun f hf A B C => ⟨(ohranja_kote f hf A B C).2, (ohranja_kote f hf A B C).1⟩, ?_⟩
  · intro fs
    induction fs with
    | nil => intro _ A B; rfl
    | cons f fs ih =>
      intro h A B
      have hf : dist (f A) (f B) = dist A B := by
        cases h f List.mem_cons_self with
        | premik p q => exact premik_razdalje A B p q
        | premica a u hu => exact zrc_razdalje a u hu A B
        | tocka S => exact zrcTocka_razdalje S A B
        | vrtez S e he => exact vrtez_razdalje S e he A B
      rw [← hf]; exact ih (fun g hg => h g (List.mem_cons_of_mem f hg)) (f A) (f B)
  · intro f hf
    cases hf with
    | premik p q => exact Or.inr ⟨Or.inl ⟨p, q, rfl⟩, premik_orient p q⟩
    | premica a u hu => exact Or.inl ⟨⟨a, u, hu, rfl⟩, zrc_orient a u hu⟩
    | tocka S => exact Or.inr ⟨Or.inr (Or.inl ⟨S, rfl⟩), fun A B C => (dve_zrcaljenji S 0 1 0 1 (by simp) (by simp) A B C).1⟩
    | vrtez S e he => exact Or.inr ⟨Or.inr (Or.inr ⟨S, e, he, rfl⟩), vrtez_orient S e he⟩

/-- Pomožna trditev: zaporedje vrteža za 90° okoli O in zrcaljenja čez os y je iz osnovnih premikov.
pomozno – orodje: konkretno zaporedje za izpolnljivost -/
theorem zaporedje_osnovnih : ∀ f ∈ [vrtez 0 Complex.I, zrcPremica 0 Complex.I], Osnovni f := by
  intro f hf
  rcases List.mem_pair.mp hf with rfl | rfl
  · exact .vrtez _ _ Complex.norm_I
  · exact .premica _ _ Complex.norm_I

example := (ustno1.1) [vrtez 0 Complex.I, zrcPremica 0 Complex.I] zaporedje_osnovnih ⟨2, 1⟩ ⟨5, 2⟩
example := (ustno1.2.1) (vrtez 0 Complex.I) (vrtez_razdalje 0 Complex.I Complex.norm_I) ⟨2, 1⟩ ⟨5, 2⟩ ⟨3, 4⟩
example := (ustno1.2.2) (zrcPremica 0 Complex.I) (Osnovni.premica _ _ Complex.norm_I)

/-- Razlaga 8: trikotnika ABC in A'B'C' z enakimi stranicami in enako orientacijo preslikaš enega v drugega z enim samim vzporednim
premikom ali vrtežem.
trditev: MAT-SS-1/togi-premiki#skladna-ista-orientacija
besedilo: »Skladna trikotnika z enako orientacijo preslikaš z vzporednim premikom ali vrtežem.« -/
theorem skladna_ista_orientacija {A B C A' B' C' : ℂ} (hAB : dist A' B' = dist A B) (hAC : dist A' C' = dist A C)
    (hBC : dist B' C' = dist B C) (ho : 0 < orient A B C * orient A' B' C') :
    ∃ f : ℂ → ℂ, ((∃ p q, f = premik p q) ∨ ∃ S e, ‖e‖ = 1 ∧ f = vrtez S e) ∧ f A = A' ∧ f B = B' ∧ f C = C' := by
  have hAB0 : B - A ≠ 0 := by
    intro h; rw [show orient A B C = 0 by unfold orient; rw [h]; simp, zero_mul] at ho; exact lt_irrefl _ ho
  have hn : ‖B' - A'‖ = ‖B - A‖ := by rw [← dist_eq_norm, ← dist_eq_norm, dist_comm, hAB, dist_comm]
  obtain ⟨e, he⟩ : ∃ e, e = (B' - A') / (B - A) := ⟨_, rfl⟩
  have he1 : ‖e‖ = 1 := by rw [he, norm_div, hn, div_self (norm_ne_zero_iff.mpr hAB0)]
  have hB : e * (B - A) = B' - A' := by rw [he, div_mul_cancel₀ _ hAB0]
  -- slika C
  have hC : e * (C - A) = C' - A' := by
    obtain ⟨D, hD⟩ : ∃ D, D = A' + e * (C - A) := ⟨_, rfl⟩
    have h1 : dist A' D = dist A' C' := by
      rw [hAC, hD, dist_eq_norm, dist_eq_norm, show A' - (A' + e * (C - A)) = e * (A - C) by ring, norm_mul, he1, one_mul]
    have h2 : dist B' D = dist B' C' := by
      rw [hBC, hD, dist_eq_norm, dist_eq_norm,
        show B' - (A' + e * (C - A)) = e * (B - C) by linear_combination -hB, norm_mul, he1, one_mul]
    have h3 : orient A' B' D = orient A B C := by
      have := vrtez_orient 0 e he1 A B C; rw [← this, hD]; have hB' : B' = A' + e * (B - A) := by rw [hB]; ring
      rw [hB']; unfold orient vrtez; simp; ring
    suffices D = C' by rw [← this, hD]; ring
    have hd : B' - A' ≠ 0 := by rw [← hB]; exact mul_ne_zero (norm_ne_zero_iff.mp (by rw [he1]; exact one_ne_zero)) hAB0
    rw [← h3] at ho; exact tretja_tocka hd h1 h2 ho
  by_cases h1 : e = 1
  · refine ⟨premik (A' - A).re (A' - A).im, Or.inl ⟨_, _, rfl⟩, ?_, ?_, ?_⟩ <;> unfold premik <;>
      rw [show (⟨(A' - A).re, (A' - A).im⟩ : ℂ) = A' - A from Complex.eta _]
    · ring
    · rw [h1] at hB; linear_combination hB
    · rw [h1] at hC; linear_combination hC
  · have h1' : 1 - e ≠ 0 := sub_ne_zero.mpr (Ne.symm h1)
    have hA : vrtez ((A' - e * A) / (1 - e)) e A = A' := by unfold vrtez; field_simp; ring
    have hv : ∀ z, vrtez ((A' - e * A) / (1 - e)) e z = A' + e * (z - A) := by
      intro z; have := hA; unfold vrtez at this ⊢; linear_combination this
    refine ⟨vrtez ((A' - e * A) / (1 - e)) e, Or.inr ⟨_, e, he1, rfl⟩, hA, ?_, ?_⟩
    · rw [hv, hB]; ring
    · rw [hv, hC]; ring

example := skladna_ista_orientacija (A := ⟨1, 1⟩) (B := ⟨4, 1⟩) (C := ⟨4, 3⟩) (A' := ⟨-1, 1⟩) (B' := ⟨-1, 4⟩) (C' := ⟨-3, 4⟩)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by unfold orient; norm_num)

/-- Razlaga 8: pri nasprotni orientaciji skladnih trikotnikov nobeno zaporedje premikov in vrtežev ne preslika ABC v A'B'C',
z enim zrcaljenjem čez premico in nato premikom ali vrtežem pa gre.
trditev: MAT-SS-1/togi-premiki#skladna-nasprotna-orientacija
besedilo: »Pri nasprotni orientaciji potrebuješ tudi zrcaljenje čez premico.« -/
theorem skladna_nasprotna_orientacija {A B C A' B' C' : ℂ} (hAB : dist A' B' = dist A B) (hAC : dist A' C' = dist A C)
    (hBC : dist B' C' = dist B C) (ho : orient A B C * orient A' B' C' < 0) :
    (∀ fs : List (ℂ → ℂ), (∀ f ∈ fs, (∃ p q, f = premik p q) ∨ ∃ S e, ‖e‖ = 1 ∧ f = vrtez S e) →
      ¬ (zaporedje fs A = A' ∧ zaporedje fs B = B' ∧ zaporedje fs C = C')) ∧
    ∃ a u, ‖u‖ = 1 ∧ ∃ f : ℂ → ℂ, ((∃ p q, f = premik p q) ∨ ∃ S e, ‖e‖ = 1 ∧ f = vrtez S e) ∧
      f (zrcPremica a u A) = A' ∧ f (zrcPremica a u B) = B' ∧ f (zrcPremica a u C) = C' := by
  constructor
  · intro fs h
    have key : ∀ gs : List (ℂ → ℂ), (∀ f ∈ gs, (∃ p q, f = premik p q) ∨ ∃ S e, ‖e‖ = 1 ∧ f = vrtez S e) →
        ∀ A B C, orient (zaporedje gs A) (zaporedje gs B) (zaporedje gs C) = orient A B C := by
      intro gs
      induction gs with
      | nil => intro _ A B C; rfl
      | cons f gs ih =>
        intro h A B C
        have hf : orient (f A) (f B) (f C) = orient A B C := by
          rcases h f List.mem_cons_self with ⟨p, q, rfl⟩ | ⟨S, e, he, rfl⟩
          · exact premik_orient p q A B C
          · exact vrtez_orient S e he A B C
        rw [← hf]; exact ih (fun g hg => h g (List.mem_cons_of_mem f hg)) (f A) (f B) (f C)
    rintro ⟨h1, h2, h3⟩; have := key fs h A B C; rw [h1, h2, h3] at this; rw [this] at ho
    nlinarith [mul_self_nonneg (orient A B C)]
  · have hu : ‖(1 : ℂ)‖ = 1 := by simp
    refine ⟨0, 1, hu, skladna_ista_orientacija ?_ ?_ ?_ ?_⟩
    · rw [zrc_razdalje 0 1 hu, hAB]
    · rw [zrc_razdalje 0 1 hu, hAC]
    · rw [zrc_razdalje 0 1 hu, hBC]
    · rw [zrc_orient 0 1 hu]; linarith

/-- Pomožna trditev: trikotnika (2, 1), (5, 2), (3, 4) in (1, 2), (2, 5), (4, 3) sta skladna in nasprotno orientirana.
pomozno – priča izpolnljivosti -/
theorem nasprotna_obstaja : dist (⟨1, 2⟩ : ℂ) ⟨2, 5⟩ = dist (⟨2, 1⟩ : ℂ) ⟨5, 2⟩ ∧
    dist (⟨1, 2⟩ : ℂ) ⟨4, 3⟩ = dist (⟨2, 1⟩ : ℂ) ⟨3, 4⟩ ∧ dist (⟨2, 5⟩ : ℂ) ⟨4, 3⟩ = dist (⟨5, 2⟩ : ℂ) ⟨3, 4⟩ ∧
    orient ⟨2, 1⟩ ⟨5, 2⟩ ⟨3, 4⟩ * orient ⟨1, 2⟩ ⟨2, 5⟩ ⟨4, 3⟩ < 0 := by
  refine ⟨?_, ?_, ?_, by unfold orient; norm_num⟩ <;> rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im] <;> norm_num

example := skladna_nasprotna_orientacija nasprotna_obstaja.1 nasprotna_obstaja.2.1 nasprotna_obstaja.2.2.1
  nasprotna_obstaja.2.2.2
example := ((skladna_nasprotna_orientacija nasprotna_obstaja.1 nasprotna_obstaja.2.1 nasprotna_obstaja.2.2.1
  nasprotna_obstaja.2.2.2).1) [premik 6 (-2)] (fun _f hf => Or.inl ⟨6, -2, List.mem_singleton.mp hf⟩)

/-- Premisli 2 in Pogoste napake: T(2, 1) čez O je (−2, −1), čez os x (2, −1); sliki sta različni, in zrcaljenje čez
os x orientacijo obrne, čez O pa ne.
trditev: MAT-SS-1/togi-premiki#premisli2
besedilo: »Čez $O$ dobiš $(-2, -1)$, čez os $x$ pa $(2, -1)$. Sliki sta različni, torej premika nista enaka.« -/
theorem premisli2 : zrcTocka 0 ⟨2, 1⟩ = ⟨-2, -1⟩ ∧ zrcPremica 0 1 ⟨2, 1⟩ = ⟨2, -1⟩ ∧
    (⟨-2, -1⟩ : ℂ) ≠ ⟨2, -1⟩ := by
  refine ⟨(zrcTocka_lastnosti 0 0 0 0 2 1).2.2, (zrcaljenja_koord 2 1 0).1, ?_⟩
  intro h; have := congrArg Complex.re h; norm_num at this

/-! ## Rešeni primeri -/

/-- Primer 1, 1. korak: premik 6 desno in 2 dol pošlje A(−4, 1) v točko z x = −4 + 6 = 2, y = 1 + (−2) = −1, torej A'(2, −1).
trditev: MAT-SS-1/togi-premiki#primer1-korak1
besedilo: »Abscisi prištejemo $6$, ordinati $-2$, ker gre desno in dol: $x_{A'} = -4 + 6 = 2$, $y_{A'} = 1 + (-2) = -1$, torej $A'(2, -1)$.« -/
theorem primer1_korak1 : (premik 6 (-2) ⟨-4, 1⟩).re = -4 + 6 ∧ (-4 : ℝ) + 6 = 2 ∧
    (premik 6 (-2) ⟨-4, 1⟩).im = 1 + (-2) ∧ (1 : ℝ) + (-2) = -1 ∧ premik 6 (-2) ⟨-4, 1⟩ = ⟨2, -1⟩ := by
  rw [premik_koord]; norm_num

/-- Primer 1, 2. korak: B(−1, 1) gre v (−1 + 6, 1 − 2) = (5, −1).
trditev: MAT-SS-1/togi-premiki#primer1-korak2
besedilo: »Enako za $B$: $-1 + 6 = 5$ in $1 - 2 = -1$, torej $B'(5, -1)$.« -/
theorem primer1_korak2 : premik 6 (-2) ⟨-1, 1⟩ = ⟨-1 + 6, 1 - 2⟩ ∧ (-1 : ℝ) + 6 = 5 ∧ (1 : ℝ) - 2 = -1 ∧
    premik 6 (-2) ⟨-1, 1⟩ = ⟨5, -1⟩ := by
  rw [premik_koord]; norm_num

/-- Primer 1, 3. korak: C(−3, 3) gre v (−3 + 6, 3 − 2) = (3, 1).
trditev: MAT-SS-1/togi-premiki#primer1-korak3
besedilo: »Za $C$: $-3 + 6 = 3$ in $3 - 2 = 1$, torej $C'(3, 1)$.« -/
theorem primer1_korak3 : premik 6 (-2) ⟨-3, 3⟩ = ⟨-3 + 6, 3 - 2⟩ ∧ (-3 : ℝ) + 6 = 3 ∧ (3 : ℝ) - 2 = 1 ∧
    premik 6 (-2) ⟨-3, 3⟩ = ⟨3, 1⟩ := by
  rw [premik_koord]; norm_num

/-- Primer 1, 4. korak: AB in A'B' sta vodoravni (enaki ordinati); dolžina vodoravne daljice je razlika abscis, |AB| = −1 − (−4) = 3,
|A'B'| = 5 − 2 = 3.
trditev: MAT-SS-1/togi-premiki#primer1-korak4
besedilo: »Stranici sta vodoravni, zato dolžino preberemo iz abscis: $|AB| = -1 - (-4) = 3$ in $|A'B'| = 5 - 2 = 3$.« -/
theorem primer1_korak4 : (∀ x₁ x₂ y : ℝ, x₁ ≤ x₂ → dist (⟨x₁, y⟩ : ℂ) ⟨x₂, y⟩ = x₂ - x₁) ∧
    dist (⟨-4, 1⟩ : ℂ) ⟨-1, 1⟩ = -1 - (-4) ∧ (-1 : ℝ) - (-4) = 3 ∧
    dist (premik 6 (-2) ⟨-4, 1⟩) (premik 6 (-2) ⟨-1, 1⟩) = 5 - 2 ∧ (5 : ℝ) - 2 = 3 := by
  have h : ∀ x₁ x₂ y : ℝ, x₁ ≤ x₂ → dist (⟨x₁, y⟩ : ℂ) ⟨x₂, y⟩ = x₂ - x₁ := by
    intro x₁ x₂ y hx
    rw [Complex.dist_of_im_eq (z := ⟨x₁, y⟩) (w := ⟨x₂, y⟩) rfl, Real.dist_eq, abs_sub_comm, abs_of_nonneg (by simpa using hx)]
  refine ⟨h, h _ _ _ (by norm_num), by norm_num, ?_, by norm_num⟩
  rw [primer1_korak1.2.2.2.2, primer1_korak2.2.2.2]; exact h _ _ _ (by norm_num)

example := (primer1_korak4.1) (-4) (-1) 1 (by norm_num)

/-- Primer 1 in `RACUN`: premik (6, −2): A(−4, 1) ↦ (2, −1), B(−1, 1) ↦ (5, −1), C(−3, 3) ↦ (3, 1);
|AB| = −1 − (−4) = 3 = |A'B'| = 5 − 2.
trditev: MAT-SS-1/togi-premiki#primer1
besedilo: »Odgovor: ladjica ima oglišča $A'(2, -1)$, $B'(5, -1)$, $C'(3, 1)$. Stranica je še vedno dolga $3$ enote, kot mora biti pri togem premiku.« -/
theorem primer1 : premik 6 (-2) ⟨-4, 1⟩ = ⟨2, -1⟩ ∧ premik 6 (-2) ⟨-1, 1⟩ = ⟨5, -1⟩ ∧
    premik 6 (-2) ⟨-3, 3⟩ = ⟨3, 1⟩ ∧ dist (⟨-4, 1⟩ : ℂ) ⟨-1, 1⟩ = 3 ∧ dist (⟨2, -1⟩ : ℂ) ⟨5, -1⟩ = 3 ∧
    (-1 : ℝ) - (-4) = 3 ∧ (5 : ℝ) - 2 = 3 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, by norm_num, by norm_num⟩
  · unfold premik; apply Complex.ext <;> norm_num
  · unfold premik; apply Complex.ext <;> norm_num
  · unfold premik; apply Complex.ext <;> norm_num
  · rw [Complex.dist_eq_re_im]; norm_num
  · rw [Complex.dist_eq_re_im]; norm_num

/-- Primer 2: vrtež za 90° okoli O: A(1, 1) ↦ (−1, 1), B(4, 1) ↦ (−1, 4), C(4, 3) ↦ (−3, 4); kot pri B ostane pravi;
orientacija ABC in A'B'C' je pozitivna.
trditev: MAT-SS-1/togi-premiki#primer2
besedilo: »Odgovor: $A'(-1, 1)$, $B'(-1, 4)$, $C'(-3, 4)$. Orientacija je ostala pozitivna« -/
theorem primer2 : vrtez 0 Complex.I ⟨1, 1⟩ = ⟨-1, 1⟩ ∧ vrtez 0 Complex.I ⟨4, 1⟩ = ⟨-1, 4⟩ ∧
    vrtez 0 Complex.I ⟨4, 3⟩ = ⟨-3, 4⟩ ∧ ∠ (⟨-1, 1⟩ : ℂ) ⟨-1, 4⟩ ⟨-3, 4⟩ = π / 2 ∧
    0 < orient ⟨1, 1⟩ ⟨4, 1⟩ ⟨4, 3⟩ ∧ 0 < orient ⟨-1, 1⟩ ⟨-1, 4⟩ ⟨-3, 4⟩ := by
  refine ⟨(vrtez_lastnosti 0 1 0 (by simp) 1 1).2.2.1, (vrtez_lastnosti 0 1 0 (by simp) 4 1).2.2.1,
    (vrtez_lastnosti 0 1 0 (by simp) 4 3).2.2.1, ?_, ?_, ?_⟩
  · rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [Complex.inner]
  · unfold orient; norm_num
  · unfold orient; norm_num

/-- Primer 3 in `RACUN`: B(8, 1) ↦ B'(8, −1); R(x, 0) leži na premici AB' (A(2, 3)) natanko pri x = 2 + ¾·6 = 6,5;
|RB'| = |RB|, |AR| + |RB| = |AB'| = √(6² + 4²) = √52 ≈ 7,21 (≈ 7,2).
trditev: MAT-SS-1/togi-premiki#primer3
besedilo: »Odgovor: krogla mora zadeti rob v točki $R(6{,}5; 0)$, do rdeče krogle opravi približno $7{,}2\,\mathrm{dm}$ poti.« -/
theorem primer3 (x : ℝ) : zrcPremica 0 1 ⟨8, 1⟩ = ⟨8, -1⟩ ∧
    (orient ⟨2, 3⟩ ⟨8, -1⟩ ⟨x, 0⟩ = 0 ↔ x = 2 + 3 / 4 * 6) ∧ (2 : ℝ) + 3 / 4 * 6 = 13 / 2 ∧
    dist (⟨13 / 2, 0⟩ : ℂ) ⟨8, -1⟩ = dist (⟨13 / 2, 0⟩ : ℂ) ⟨8, 1⟩ ∧
    dist (⟨2, 3⟩ : ℂ) ⟨13 / 2, 0⟩ + dist (⟨13 / 2, 0⟩ : ℂ) ⟨8, 1⟩ = dist (⟨2, 3⟩ : ℂ) ⟨8, -1⟩ ∧
    dist (⟨2, 3⟩ : ℂ) ⟨8, -1⟩ = √(6 ^ 2 + 4 ^ 2) ∧ √((6 : ℝ) ^ 2 + 4 ^ 2) = √52 ∧
    |√(52 : ℝ) - 721 / 100| < 5 / 1000 ∧ |√(52 : ℝ) - 72 / 10| < 5 / 100 := by
  have h13 : √(13 : ℝ) ^ 2 = 13 := Real.sq_sqrt (by norm_num)
  have hs52 : √(52 : ℝ) = 2 * √13 := by
    rw [show (52 : ℝ) = 2 ^ 2 * 13 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  have hAR : dist (⟨2, 3⟩ : ℂ) ⟨13 / 2, 0⟩ = 3 / 2 * √13 := by
    rw [Complex.dist_eq_re_im]; norm_num
    rw [show (117 : ℝ) = 3 ^ 2 * 13 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]; ring
  have hRB : dist (⟨13 / 2, 0⟩ : ℂ) ⟨8, 1⟩ = 1 / 2 * √13 := by
    rw [Complex.dist_eq_re_im]; norm_num
    ring
  have hAB : dist (⟨2, 3⟩ : ℂ) ⟨8, -1⟩ = √(6 ^ 2 + 4 ^ 2) := by
    rw [Complex.dist_eq_re_im]; norm_num
  have l : (721 / 100 : ℝ) < √52 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u : √(52 : ℝ) < 7212 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨(zrcaljenja_koord 8 1 0).1, ?_, by norm_num, ?_, ?_, hAB, by norm_num, ?_, ?_⟩
  · unfold orient; simp only [Complex.sub_re, Complex.sub_im]; constructor <;> intro h <;> linarith
  · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num
  · rw [hAR, hRB, hAB, show (6 : ℝ) ^ 2 + 4 ^ 2 = 52 by norm_num, hs52]; ring
  · rw [abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> linarith

/-- Primer 3, 3. korak: na poti od A(2, 3) do B'(8, −1) se x poveča za 6, y zmanjša za 4. Točka A + t(B' − A) je na robu (y = 0)
natanko pri t = 3/4 (y se zmanjša za 3 = ¾·4), tam je x_R = 2 + ¾·6 = 2 + 4,5 = 6,5.
trditev: MAT-SS-1/togi-premiki#primer3-korak3
besedilo: »Od $A$ do $B'$ se $x$ poveča za $6$, $y$ pa zmanjša za $4$. Do roba se $y$ zmanjša za $3$, kar so tri četrtine celotnega spusta. Zato se $x$ poveča za $\frac{3}{4} \cdot 6 = 4{,}5$ in $x_R = 2 + 4{,}5 = 6{,}5$.« -/
theorem primer3_korak3 (t : ℝ) : (8 : ℝ) - 2 = 6 ∧ (3 : ℝ) - (-1) = 4 ∧ (3 : ℝ) = 3 / 4 * 4 ∧
    ((AffineMap.lineMap (⟨2, 3⟩ : ℂ) ⟨8, -1⟩ t : ℂ).im = 0 ↔ t = 3 / 4) ∧
    (AffineMap.lineMap (⟨2, 3⟩ : ℂ) ⟨8, -1⟩ (3 / 4 : ℝ) : ℂ) = ⟨2 + 3 / 4 * 6, 0⟩ ∧
    (3 : ℝ) / 4 * 6 = 4.5 ∧ (2 : ℝ) + 4.5 = 6.5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_, by norm_num, by norm_num⟩
  · simp only [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add, Complex.add_im, Complex.smul_im, Complex.sub_im,
      smul_eq_mul]
    constructor <;> intro h <;> linarith
  · simp only [AffineMap.lineMap_apply, vsub_eq_sub, vadd_eq_add]
    apply Complex.ext <;> simp <;> norm_num

/-- Primer 3, 4. korak: |AR| + |RB| = |AR| + |RB'| = |AB'| za R(6,5; 0); |AB'| = √(6² + 4²) = √52 ≈ 7,21.
trditev: MAT-SS-1/togi-premiki#primer3-korak4
besedilo: »Pot: $|AR| + |RB| = |AR| + |RB'| = |AB'|$. Po Pitagorovem izreku s katetama $6$ in $4$ je $|AB'| = \sqrt{6^2 + 4^2} = \sqrt{52} \approx 7{,}21$.« -/
theorem primer3_korak4 :
    dist (⟨2, 3⟩ : ℂ) ⟨13 / 2, 0⟩ + dist (⟨13 / 2, 0⟩ : ℂ) ⟨8, 1⟩ =
      dist (⟨2, 3⟩ : ℂ) ⟨13 / 2, 0⟩ + dist (⟨13 / 2, 0⟩ : ℂ) ⟨8, -1⟩ ∧
    dist (⟨2, 3⟩ : ℂ) ⟨13 / 2, 0⟩ + dist (⟨13 / 2, 0⟩ : ℂ) ⟨8, -1⟩ = dist (⟨2, 3⟩ : ℂ) ⟨8, -1⟩ ∧
    dist (⟨2, 3⟩ : ℂ) ⟨8, -1⟩ = √(6 ^ 2 + 4 ^ 2) ∧ √((6 : ℝ) ^ 2 + 4 ^ 2) = √52 ∧ |√(52 : ℝ) - 7.21| < 0.005 := by
  obtain ⟨-, -, -, h1, h2, h3, h4, h5, -⟩ := primer3 0; refine ⟨by rw [h1], by rw [h1, h2], h3, h4, ?_⟩
  norm_num at h5 ⊢; exact h5

/-- Primer 3: vpadni kot je enak odbojnemu: ∠ARO = ∠BRX za R(6,5; 0), O(0, 0), X(10, 0) na robu.
pomozno – enakost vpadnega in odbojnega kota je v Primeru 3 podatek naloge; izrek preveri, da ga najdeni R izpolni, rešitev tega ne izreče -/
theorem primer3_koti : ∠ (⟨2, 3⟩ : ℂ) ⟨13 / 2, 0⟩ 0 = ∠ (⟨8, 1⟩ : ℂ) ⟨13 / 2, 0⟩ 10 := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub]
  unfold InnerProductGeometry.angle
  congr 1
  have h13 : (0 : ℝ) < √13 := by positivity
  have n1 : ‖(⟨2, 3⟩ : ℂ) - ⟨13 / 2, 0⟩‖ = 3 / 2 * √13 := by
    rw [← dist_eq_norm, Complex.dist_eq_re_im]; norm_num
    rw [show (117 : ℝ) = 3 ^ 2 * 13 by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]; ring
  have n2 : ‖(0 : ℂ) - ⟨13 / 2, 0⟩‖ = 13 / 2 := by
    rw [← dist_eq_norm, Complex.dist_eq_re_im]; norm_num
  have n3 : ‖(⟨8, 1⟩ : ℂ) - ⟨13 / 2, 0⟩‖ = 1 / 2 * √13 := by
    rw [← dist_eq_norm, Complex.dist_eq_re_im]; norm_num
    ring
  have n4 : ‖(10 : ℂ) - ⟨13 / 2, 0⟩‖ = 7 / 2 := by
    rw [← dist_eq_norm, Complex.dist_eq_re_im]; norm_num
  rw [n1, n2, n3, n4]
  simp [Complex.inner]
  field_simp
  ring

/-- Primer 4 (premisli): Z(3, −5) čez os y je Z₁(−3, −5), nato čez os x Z₂(−3, 5) = zrcaljenje Z čez O; orientacija
je po dveh zrcaljenjih ohranjena (`dve_zrcaljenji`).
trditev: MAT-SS-1/togi-premiki#primer4
besedilo: »V primerjavi z $Z(3, -5)$ sta obe koordinati nasprotni: $(x, y) \mapsto (-x, -y)$. To je zrcaljenje čez izhodišče« -/
theorem primer4 : zrcPremica 0 Complex.I ⟨3, -5⟩ = ⟨-3, -5⟩ ∧ zrcPremica 0 1 ⟨-3, -5⟩ = ⟨-3, 5⟩ ∧
    zrcTocka 0 ⟨3, -5⟩ = ⟨-3, 5⟩ ∧
    ∀ x y : ℝ, zrcPremica 0 1 (zrcPremica 0 Complex.I ⟨x, y⟩) = zrcTocka 0 ⟨x, y⟩ := by
  refine ⟨(zrcaljenja_koord 3 (-5) 0).2.1, ?_, ?_, fun x y => ?_⟩
  · rw [(zrcaljenja_koord (-3) (-5) 0).1]; norm_num
  · rw [(zrcTocka_lastnosti 0 0 0 0 3 (-5)).2.2]; norm_num
  · rw [(zrcaljenja_koord x y 0).2.1, (zrcaljenja_koord (-x) y 0).1, (zrcTocka_lastnosti 0 0 0 0 x y).2.2]

/-! ## Za maturo -/

/-- Naloga 1, 1. korak: S je razpolovišče A(−3, 5) in A'(7, −1), koordinati sta (−3 + 7)/2 = 2 in (5 + (−1))/2 = 2.
trditev: MAT-SS-1/togi-premiki#naloga1-korak1
besedilo: »Središče $S$ je razpolovišče daljice $AA'$: $x_S = \dfrac{-3 + 7}{2} = 2$, $y_S = \dfrac{5 + (-1)}{2} = 2$, torej $S(2, 2)$.« -/
theorem naloga1_korak1 : midpoint ℝ (⟨-3, 5⟩ : ℂ) ⟨7, -1⟩ = ⟨(-3 + 7) / 2, (5 + (-1)) / 2⟩ ∧
    ((-3 : ℝ) + 7) / 2 = 2 ∧ ((5 : ℝ) + (-1)) / 2 = 2 ∧ midpoint ℝ (⟨-3, 5⟩ : ℂ) ⟨7, -1⟩ = ⟨2, 2⟩ := by
  have h : midpoint ℝ (⟨-3, 5⟩ : ℂ) ⟨7, -1⟩ = ⟨2, 2⟩ := by rw [zrcTocka_formula]; norm_num
  exact ⟨by rw [h]; norm_num, by norm_num, by norm_num, h⟩

/-- Naloga 1, 2. korak: zrcaljenje, ki A preslika v A', ima S = (2, 2), zato ima slika vsake točke B(x, y) koordinati
x' = 2x_S − x in y' = 2y_S − y.
trditev: MAT-SS-1/togi-premiki#naloga1-korak2
besedilo: »Za sliko točke $B$ velja $x' = 2x_S - x$ in $y' = 2y_S - y$.« -/
theorem naloga1_korak2 {S : ℂ} (hS : zrcTocka S ⟨-3, 5⟩ = ⟨7, -1⟩) (x y : ℝ) :
    (zrcTocka S ⟨x, y⟩).re = 2 * S.re - x ∧ (zrcTocka S ⟨x, y⟩).im = 2 * S.im - y ∧ S = ⟨2, 2⟩ := by
  refine ⟨(zrcTocka_ponovitev S.re S.im x y).2.1, (zrcTocka_ponovitev S.re S.im x y).2.2, ?_⟩
  unfold zrcTocka at hS; have h1 := congrArg Complex.re hS; have h2 := congrArg Complex.im hS
  simp at h1 h2
  apply Complex.ext <;> simp <;> linarith

/-- Pomožna trditev: zrcaljenje čez (2, 2) pošlje (−3, 5) v (7, −1).
pomozno – priča izpolnljivosti -/
theorem zrc22 : zrcTocka ⟨2, 2⟩ ⟨-3, 5⟩ = ⟨7, -1⟩ := by
  rw [(zrcTocka_lastnosti 0 0 2 2 (-3) 5).2.1]; norm_num

/-- Naloga 1, 3. korak: slika točke B(2, 4) ima x' = 2·2 − 2 = 2 in y' = 2·2 − 4 = 0.
trditev: MAT-SS-1/togi-premiki#naloga1-korak3
besedilo: »$x' = 2 \cdot 2 - 2 = 2$ in $y' = 2 \cdot 2 - 4 = 0$.« -/
theorem naloga1_korak3 {S : ℂ} (hS : zrcTocka S ⟨-3, 5⟩ = ⟨7, -1⟩) :
    ((zrcTocka S ⟨2, 4⟩).re = 2 * 2 - 2 ∧ (2 : ℝ) * 2 - 2 = 2) ∧
      (zrcTocka S ⟨2, 4⟩).im = 2 * 2 - 4 ∧ (2 : ℝ) * 2 - 4 = 0 := by
  obtain ⟨h1, h2, rfl⟩ := naloga1_korak2 hS 2 4; exact ⟨⟨h1, by norm_num⟩, h2, by norm_num⟩

example := naloga1_korak2 zrc22 2 4
example := naloga1_korak3 zrc22

/-- Naloga 1 in `RACUN`: S je razpolovišče AA' za A(−3, 5), A'(7, −1): x_S = (−3 + 7)/2 = 2, y_S = (5 + (−1))/2 = 2
(edina možnost), slika B(2, 4) je (2·2 − 2, 2·2 − 4) = (2, 0).
trditev: MAT-SS-1/togi-premiki#naloga1
besedilo: »Odgovor: $S(2, 2)$, slika točke $B$ je $B'(2, 0)$.« -/
theorem naloga1 (S : ℂ) : (zrcTocka S ⟨-3, 5⟩ = ⟨7, -1⟩ ↔ S = ⟨2, 2⟩) ∧ ((-3 : ℝ) + 7) / 2 = 2 ∧
    ((5 : ℝ) + (-1)) / 2 = 2 ∧ zrcTocka ⟨2, 2⟩ ⟨2, 4⟩ = ⟨2 * 2 - 2, 2 * 2 - 4⟩ ∧
    (⟨2 * 2 - 2, 2 * 2 - 4⟩ : ℂ) = ⟨2, 0⟩ := by
  refine ⟨?_, by norm_num, by norm_num, (zrcTocka_lastnosti 0 0 2 2 2 4).2.1, by norm_num⟩
  unfold zrcTocka
  constructor
  · intro h
    have h1 := congrArg Complex.re h; have h2 := congrArg Complex.im h
    simp at h1 h2
    apply Complex.ext <;> simp <;> linarith
  · rintro rfl; apply Complex.ext <;> simp <;> norm_num

/-- Naloga 2 a), b), c): vrtež 90°: A(2, 1) ↦ (−1, 2), B(5, 2) ↦ (−2, 5), C(3, 4) ↦ (−4, 3); čez os y: (1, 2),
(2, 5), (4, 3); skupni predpis (x, y) ↦ (y, x); ABC je pozitivno, A''B''C'' negativno orientiran.
trditev: MAT-SS-1/togi-premiki#naloga2
besedilo: »$A'(-1, 2)$, $B'(-2, 5)$, $C'(-4, 3)$; $A''(1, 2)$, $B''(2, 5)$, $C''(4, 3)$; predpis $(x, y) \mapsto (y, x)$« -/
theorem naloga2 (x y : ℝ) :
    vrtez 0 Complex.I ⟨2, 1⟩ = ⟨-1, 2⟩ ∧ vrtez 0 Complex.I ⟨5, 2⟩ = ⟨-2, 5⟩ ∧ vrtez 0 Complex.I ⟨3, 4⟩ = ⟨-4, 3⟩ ∧
    zrcPremica 0 Complex.I ⟨-1, 2⟩ = ⟨1, 2⟩ ∧ zrcPremica 0 Complex.I ⟨-2, 5⟩ = ⟨2, 5⟩ ∧
    zrcPremica 0 Complex.I ⟨-4, 3⟩ = ⟨4, 3⟩ ∧ zrcPremica 0 Complex.I (vrtez 0 Complex.I ⟨x, y⟩) = ⟨y, x⟩ ∧
    0 < orient ⟨2, 1⟩ ⟨5, 2⟩ ⟨3, 4⟩ ∧ orient ⟨1, 2⟩ ⟨2, 5⟩ ⟨4, 3⟩ < 0 := by
  refine ⟨(vrtez_lastnosti 0 1 0 (by simp) 2 1).2.2.1, (vrtez_lastnosti 0 1 0 (by simp) 5 2).2.2.1,
    (vrtez_lastnosti 0 1 0 (by simp) 3 4).2.2.1, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [(zrcaljenja_koord (-1) 2 0).2.1]; norm_num
  · rw [(zrcaljenja_koord (-2) 5 0).2.1]; norm_num
  · rw [(zrcaljenja_koord (-4) 3 0).2.1]; norm_num
  · rw [(vrtez_lastnosti 0 1 0 (by simp) x y).2.2.1, (zrcaljenja_koord (-y) x 0).2.1]; norm_num
  · unfold orient; norm_num
  · unfold orient; norm_num

/-- Naloga 2 c): nobeno zaporedje vzporednih premikov in vrtežev (preslikava f, ki ohranja orientacijo, kot jo
`premik_orient`, `vrtez_orient`) ne preslika ABC v A''B''C''.
trditev: MAT-SS-1/togi-premiki#naloga2c
besedilo: »Vzporedni premiki in vrteži orientacijo ohranijo, zato trikotnika $A''B''C''$ iz $ABC$ samo z njimi ne dobimo.« -/
theorem naloga2c (f : ℂ → ℂ) (hf : ∀ A B C, orient (f A) (f B) (f C) = orient A B C) :
    ¬ (f ⟨2, 1⟩ = ⟨1, 2⟩ ∧ f ⟨5, 2⟩ = ⟨2, 5⟩ ∧ f ⟨3, 4⟩ = ⟨4, 3⟩) := by
  rintro ⟨h1, h2, h3⟩
  have := hf ⟨2, 1⟩ ⟨5, 2⟩ ⟨3, 4⟩
  rw [h1, h2, h3] at this
  have a := (naloga2 0 0).2.2.2.2.2.2.2.1
  have b := (naloga2 0 0).2.2.2.2.2.2.2.2
  linarith

example := naloga2c (vrtez 0 Complex.I) (vrtez_orient 0 Complex.I Complex.norm_I)

/-! ## Korak za korakom in Preveri se -/

/-- Razlaga 7 (risba): ABC z A(2, 1), B(5, 1), C(2, 3) ima pozitivno orientacijo, A'B'C' (čez os y) negativno,
A''B''C'' (čez O) spet pozitivno.
trditev: MAT-SS-1/togi-premiki#razlaga7-orient
besedilo: »Na risbi ima $ABC$ pozitivno orientacijo, $A'B'C'$ negativno, $A''B''C''$ spet pozitivno.« -/
theorem razlaga7_orient : 0 < orient ⟨2, 1⟩ ⟨5, 1⟩ ⟨2, 3⟩ ∧ orient ⟨-2, 1⟩ ⟨-5, 1⟩ ⟨-2, 3⟩ < 0 ∧
    0 < orient ⟨-2, -1⟩ ⟨-5, -1⟩ ⟨-2, -3⟩ := by
  unfold orient; norm_num

/-- Preveri se 1: ABC (A(1, 2), B(4, 2), C(1, 4)), trikotnik 1 in trikotnik 3 imajo pozitivno orientacijo,
trikotnik 2 negativno (zato ga s premikom in vrtežem ne dobiš, `naloga2c`); trikotnik 2 je slika ABC čez os x.
Skladnost vseh treh z ABC je opis risbe.
trditev: MAT-SS-1/togi-premiki#kviz1
besedilo: »Obhod $A_2 \to B_2 \to C_2$ gre v smeri urinega kazalca, pri $ABC$, trikotniku 1 in trikotniku 3 pa nasproti. Trikotnik 2 je zrcalna slika čez os $x$.« -/
theorem kviz1 : 0 < orient ⟨1, 2⟩ ⟨4, 2⟩ ⟨1, 4⟩ ∧ 0 < orient ⟨-2, 1⟩ ⟨-2, 4⟩ ⟨-4, 1⟩ ∧
    orient ⟨1, -2⟩ ⟨4, -2⟩ ⟨1, -4⟩ < 0 ∧ 0 < orient ⟨-1, -2⟩ ⟨-4, -2⟩ ⟨-1, -4⟩ ∧
    zrcPremica 0 1 ⟨1, 2⟩ = ⟨1, -2⟩ ∧ zrcPremica 0 1 ⟨4, 2⟩ = ⟨4, -2⟩ ∧ zrcPremica 0 1 ⟨1, 4⟩ = ⟨1, -4⟩ := by
  refine ⟨?_, ?_, ?_, ?_, (zrcaljenja_koord 1 2 0).1, (zrcaljenja_koord 4 2 0).1, (zrcaljenja_koord 1 4 0).1⟩ <;>
    (unfold orient; norm_num)

/-- Korak za korakom: T(3, 1) ↦ premik (−4, 2): (−1, 3); os x: (3, −1); os y: (−3, 1); O: (−3, −1); vrtež 90°:
(−1, 3); čez S(1, 2): (2 − 3, 4 − 1) = (−1, 3); U(5, 1) ↦ (1, 3), (−1, 5), (−3, 3); |TU| = 2 se ohrani.
trditev: MAT-SS-1/togi-premiki#korak-za-korakom
besedilo: »Opazi: trije različni premiki pošljejo $T$ v isto točko $(-1, 3)$.« -/
theorem korak_za_korakom :
    premik (-4) 2 ⟨3, 1⟩ = ⟨-1, 3⟩ ∧ zrcPremica 0 1 ⟨3, 1⟩ = ⟨3, -1⟩ ∧ zrcPremica 0 Complex.I ⟨3, 1⟩ = ⟨-3, 1⟩ ∧
    zrcTocka 0 ⟨3, 1⟩ = ⟨-3, -1⟩ ∧ vrtez 0 Complex.I ⟨3, 1⟩ = ⟨-1, 3⟩ ∧ zrcTocka ⟨1, 2⟩ ⟨3, 1⟩ = ⟨-1, 3⟩ ∧
    premik (-4) 2 ⟨5, 1⟩ = ⟨1, 3⟩ ∧ vrtez 0 Complex.I ⟨5, 1⟩ = ⟨-1, 5⟩ ∧ zrcTocka ⟨1, 2⟩ ⟨5, 1⟩ = ⟨-3, 3⟩ ∧
    dist (⟨3, 1⟩ : ℂ) ⟨5, 1⟩ = 2 ∧ dist (⟨-1, 3⟩ : ℂ) ⟨-1, 5⟩ = 2 ∧ dist (⟨-1, 3⟩ : ℂ) ⟨1, 3⟩ = 2 ∧
    dist (⟨-1, 3⟩ : ℂ) ⟨-3, 3⟩ = 2 := by
  refine ⟨?_, (zrcaljenja_koord 3 1 0).1, (zrcaljenja_koord 3 1 0).2.1, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold premik; apply Complex.ext <;> norm_num
  · rw [(zrcTocka_lastnosti 0 0 0 0 3 1).2.2]
  · exact (vrtez_lastnosti 0 1 0 (by simp) 3 1).2.2.1
  · rw [(zrcTocka_lastnosti 0 0 1 2 3 1).2.1]; norm_num
  · unfold premik; apply Complex.ext <;> norm_num
  · exact (vrtez_lastnosti 0 1 0 (by simp) 5 1).2.2.1
  · rw [(zrcTocka_lastnosti 0 0 1 2 5 1).2.1]; norm_num
  all_goals rw [Complex.dist_eq_re_im]; norm_num

/-- Korak za korakom, 2. točka: U(5, 1) gre pri premiku (−4, 2) v (1, 3), pri vrtežu za 90° v (−1, 5), pri zrcaljenju čez S(1, 2) v
(−3, 3); te tri slike so paroma različne.
trditev: MAT-SS-1/togi-premiki#korak2-slike-u
besedilo: »Pri premiku za $(-4, 2)$ je $U' = (1, 3)$, pri vrtežu $U' = (-1, 5)$, pri zrcaljenju čez $S$ pa $U' = (-3, 3)$. Zdaj so slike različne.« -/
theorem korak2_slike_u : premik (-4) 2 ⟨5, 1⟩ = ⟨1, 3⟩ ∧ vrtez 0 Complex.I ⟨5, 1⟩ = ⟨-1, 5⟩ ∧
    zrcTocka ⟨1, 2⟩ ⟨5, 1⟩ = ⟨-3, 3⟩ ∧ (⟨1, 3⟩ : ℂ) ≠ ⟨-1, 5⟩ ∧ (⟨1, 3⟩ : ℂ) ≠ ⟨-3, 3⟩ ∧ (⟨-1, 5⟩ : ℂ) ≠ ⟨-3, 3⟩ := by
  obtain ⟨-, -, -, -, -, -, h1, h2, h3, -⟩ := korak_za_korakom
  refine ⟨h1, h2, h3, ?_, ?_, ?_⟩ <;> intro h <;> have := congrArg Complex.re h <;> norm_num at this

/-- Korak za korakom, 3. točka: |TU| = 5 − 3 = 2 za T(3, 1), U(5, 1); pri vrtežu je |T'U'| = 5 − 3, pri premiku 1 − (−1), pri
zrcaljenju čez S −1 − (−3), vedno 2.
trditev: MAT-SS-1/togi-premiki#korak3-razdalje
besedilo: »Preveri ohranitev razdalje: $|TU| = 5 - 3 = 2$. Pri vrtežu je $|T'U'| = 5 - 3 = 2$, pri premiku $1 - (-1) = 2$, pri zrcaljenju čez $S$ pa $-1 - (-3) = 2$.« -/
theorem korak3_razdalje : (dist (⟨3, 1⟩ : ℂ) ⟨5, 1⟩ = 5 - 3 ∧ (5 : ℝ) - 3 = 2) ∧
    dist (vrtez 0 Complex.I ⟨3, 1⟩) (vrtez 0 Complex.I ⟨5, 1⟩) = 5 - 3 ∧
    (dist (premik (-4) 2 ⟨3, 1⟩) (premik (-4) 2 ⟨5, 1⟩) = 1 - (-1) ∧ (1 : ℝ) - (-1) = 2) ∧
    dist (zrcTocka ⟨1, 2⟩ ⟨3, 1⟩) (zrcTocka ⟨1, 2⟩ ⟨5, 1⟩) = -1 - (-3) ∧ (-1 : ℝ) - (-3) = 2 := by
  have h := (primer1_korak4.1) 3 5 1 (by norm_num)
  rw [vrtez_razdalje 0 Complex.I Complex.norm_I, premik_razdalje, zrcTocka_razdalje, h]
  norm_num

/-- Preveri se 3: T(−3, 4) ↦ (−4, −3) (abscisa −4); v negativni smeri (4, 3), čez O (3, −4).
trditev: MAT-SS-1/togi-premiki#kviz3
besedilo: »$(x, y) \mapsto (-y, x)$ da $T'(-4, -3)$.« -/
theorem kviz3 : vrtez 0 Complex.I ⟨-3, 4⟩ = ⟨-4, -3⟩ ∧ vrtez 0 (-Complex.I) ⟨-3, 4⟩ = ⟨4, 3⟩ ∧
    zrcTocka 0 ⟨-3, 4⟩ = ⟨3, -4⟩ := by
  refine ⟨?_, ?_, ?_⟩
  · rw [(vrtez_lastnosti 0 1 0 (by simp) (-3) 4).2.2.1]
  · unfold vrtez; apply Complex.ext <;> simp
  · rw [(zrcTocka_lastnosti 0 0 0 0 (-3) 4).2.2]; norm_num

/-- Preveri se 3, napačni odgovor 4: vrtež za 90° v smeri urinega kazalca (e = −i) je (x, y) ↦ (y, −x), za T(−3, 4) da (4, 3);
za T ≠ O je orient(O, T, T') < 0 (negativna smer), pri pozitivni smeri pa > 0 in abscisa slike je −4.
trditev: MAT-SS-1/togi-premiki#kviz3-napacna-smer
besedilo: »To je vrtež v smeri urinega kazalca: $(y, -x) = (4, 3)$. Pozitivna smer je nasprotna.« -/
theorem kviz3_napacna_smer : (∀ x y : ℝ, vrtez 0 (-Complex.I) ⟨x, y⟩ = ⟨y, -x⟩) ∧
    vrtez 0 (-Complex.I) ⟨-3, 4⟩ = ⟨4, 3⟩ ∧
    (∀ T : ℂ, T ≠ 0 → orient 0 T (vrtez 0 (-Complex.I) T) < 0 ∧ 0 < orient 0 T (vrtez 0 Complex.I T)) ∧
    (vrtez 0 Complex.I ⟨-3, 4⟩).re = -4 := by
  refine ⟨fun x y => by unfold vrtez; apply Complex.ext <;> simp, kviz3.2.1, fun T hT => ?_, by rw [kviz3.1]⟩
  have h : 0 < T.re * T.re + T.im * T.im := Complex.normSq_pos.2 hT
  constructor <;> simp [orient, vrtez] <;> linarith
/-- Predpostavka trditve `kviz3_napacna_smer` se da izpolniti (T(−3, 4)). -/
example := kviz3_napacna_smer.2.2.1 ⟨-3, 4⟩ (by simp [Complex.ext_iff])

/-- Preveri se 4 in `RACUN`: T(2, −5) čez y = −x je (5, −2) (ordinata −2); razpolovišče (3,5; −3,5) leži na y = −x.
trditev: MAT-SS-1/togi-premiki#kviz4
besedilo: »$(x, y) \mapsto (-y, -x)$ da $T'(5, -2)$. Preizkus: razpolovišče daljice $TT'$ je $(3{,}5; -3{,}5)$ in leži na premici $y = -x$.« -/
theorem kviz4 (v : ℂ) (hv : v ^ 2 = -Complex.I) :
    zrcPremica 0 v ⟨2, -5⟩ = ⟨5, -2⟩ ∧ midpoint ℝ (⟨2, -5⟩ : ℂ) ⟨5, -2⟩ = ⟨7 / 2, -7 / 2⟩ ∧
    ((2 : ℝ) + 5) / 2 = 7 / 2 ∧ ((-5 : ℝ) - 2) / 2 = -7 / 2 ∧ (-7 / 2 : ℝ) = -(7 / 2) := by
  refine ⟨?_, ?_, by norm_num, by norm_num, by norm_num⟩
  · rw [(zrcaljenja_koord 2 (-5) v).2.2.2 hv]; norm_num
  · rw [midpoint_eq_smul_add]; apply Complex.ext <;> simp <;> norm_num

example := kviz4 _ smer_simetral.2.1

/-- Preveri se 4, napačni odgovor 2: zrcaljenje čez y = x (smer u, u.im = u.re) da (y, x) = (−5, 2); čez y = −x (smer v) koordinati
zamenjata mesti in obe spremenita predznak, slika je (5, −2) z ordinato −2, ne 2.
trditev: MAT-SS-1/togi-premiki#kviz4-napacna-premica
besedilo: »To je zrcaljenje čez premico $y = x$: $(y, x) = (-5, 2)$. Čez $y = -x$ koordinati zamenjata mesti in obe spremenita predznak.« -/
theorem kviz4_napacna_premica {u v : ℂ} (hu : ‖u‖ = 1) (hu' : u.im = u.re) (hv : ‖v‖ = 1) (hv' : v.im = -v.re) :
    zrcPremica 0 u ⟨2, -5⟩ = ⟨-5, 2⟩ ∧ (∀ x y : ℝ, zrcPremica 0 v ⟨x, y⟩ = ⟨-y, -x⟩) ∧
      (zrcPremica 0 v ⟨2, -5⟩).im = -2 ∧ (-2 : ℝ) ≠ 2 :=
  ⟨(tabela_yx hu hu' 2 (-5) 0).1, fun x y => (zrcaljenje_minus_x hv hv' x y 0).1,
    by rw [(zrcaljenje_minus_x hv hv' 2 (-5) 0).1], by norm_num⟩

/-- Preveri se 4, napačni odgovor 5: zrcaljenje čez izhodišče da (−x, −y) = (−2, 5); šele z zamenjavo koordinat dobiš pravo
sliko (5, −2) čez y = −x.
trditev: MAT-SS-1/togi-premiki#kviz4-izhodisce
besedilo: »To je zrcaljenje čez izhodišče: $(-x, -y) = (-2, 5)$. Koordinati morata še zamenjati mesti.« -/
theorem kviz4_izhodisce {v : ℂ} (hv : ‖v‖ = 1) (hv' : v.im = -v.re) :
    (∀ x y : ℝ, zrcTocka 0 ⟨x, y⟩ = ⟨-x, -y⟩) ∧ zrcTocka 0 ⟨2, -5⟩ = ⟨-2, 5⟩ ∧
      zrcPremica 0 v ⟨2, -5⟩ = ⟨(zrcTocka 0 ⟨2, -5⟩).im, (zrcTocka 0 ⟨2, -5⟩).re⟩ ∧
      (zrcPremica 0 v ⟨2, -5⟩).im ≠ (zrcTocka 0 ⟨2, -5⟩).im := by
  have h : zrcTocka 0 ⟨2, -5⟩ = ⟨-2, 5⟩ := by rw [(zrcTocka_lastnosti 0 0 0 0 2 (-5)).2.2, neg_neg]
  refine ⟨fun x y => (zrcTocka_lastnosti 0 0 0 0 x y).2.2, h, ?_, ?_⟩
  · rw [h, (zrcaljenje_minus_x hv hv' 2 (-5) 0).1, neg_neg]
  · rw [h, (zrcaljenje_minus_x hv hv' 2 (-5) 0).1]; norm_num

example := kviz4_napacna_premica smer_simetral.1.2 smer_simetral_koord.2 smer_simetral.2.2 smer_simetral_koord.1
example := kviz4_izhodisce smer_simetral.2.2 smer_simetral_koord.1

/-- Preveri se 5 in `RACUN`: A(3, −2) čez S(1, 1): x' = 2·1 − 3 = −1, y' = 2·1 − (−2) = 4, A' = (−1, 4)
(Ninin y' = 0 je napačen).
trditev: MAT-SS-1/togi-premiki#kviz5
besedilo: »$y' = 2y_S - y = 2 \cdot 1 - (-2) = 4$. Pravilna slika je $A'(-1, 4)$.« -/
theorem kviz5 : zrcTocka ⟨1, 1⟩ ⟨3, -2⟩ = ⟨-1, 4⟩ ∧ (2 : ℝ) * 1 - 3 = -1 ∧ (2 : ℝ) * 1 - (-2) = 4 ∧
    (2 : ℝ) * 1 - (-2) ≠ 0 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [(zrcTocka_lastnosti 0 0 1 1 3 (-2)).2.1]; norm_num

/-- Preveri se 5, napačni odgovor −4: v napačnem vrstnem redu je y − 2y_S = −2 − 2 = −4; prava ordinata slike točke A(3, −2) čez S(1, 1)
je y' = 2y_S − y = 2·1 − (−2) = 4.
trditev: MAT-SS-1/togi-premiki#kviz5-vrstni-red
besedilo: »Odšteto je v napačnem vrstnem redu: $y - 2y_S = -2 - 2 = -4$. Prav je $y' = 2y_S - y = 2 \cdot 1 - (-2) = 4$.« -/
theorem kviz5_vrstni_red : (∀ xS yS x y : ℝ, (zrcTocka ⟨xS, yS⟩ ⟨x, y⟩).im = 2 * yS - y) ∧
    ((-2 : ℝ) - 2 * 1 = -2 - 2 ∧ (-2 : ℝ) - 2 = -4) ∧
    (zrcTocka ⟨1, 1⟩ ⟨3, -2⟩).im = 2 * 1 - (-2) ∧ (2 : ℝ) * 1 - (-2) = 4 ∧ (-4 : ℝ) ≠ 4 :=
  ⟨fun xS yS x y => (zrcTocka_ponovitev xS yS x y).2.2, by norm_num, (zrcTocka_ponovitev 1 1 3 (-2)).2.2, by norm_num,
    by norm_num⟩

/-- Preveri se 5, napačni odgovor 2: nasprotno ordinato −(−2) = 2 da zrcaljenje čez os x; središče S(1, 1) ni O, zato velja
y' = 2y_S − y = 4 ≠ 2. Pravilo y' = −y velja za vse y natanko pri y_S = 0.
trditev: MAT-SS-1/togi-premiki#kviz5-os-x
besedilo: »To je le nasprotna ordinata, kot pri zrcaljenju čez os $x$. Središče ni $O$, zato velja $y' = 2y_S - y$.« -/
theorem kviz5_os_x : zrcPremica 0 1 ⟨3, -2⟩ = ⟨3, 2⟩ ∧ (⟨1, 1⟩ : ℂ) ≠ 0 ∧
    (∀ xS yS x y : ℝ, (zrcTocka ⟨xS, yS⟩ ⟨x, y⟩).im = 2 * yS - y ∧ (2 * yS - y = -y ↔ yS = 0)) ∧
    (zrcTocka ⟨1, 1⟩ ⟨3, -2⟩).im = 4 ∧ (4 : ℝ) ≠ 2 := by
  refine ⟨by rw [(zrcaljenja_koord 3 (-2) 0).1, neg_neg], ?_, fun xS yS x y => ⟨(zrcTocka_ponovitev xS yS x y).2.2, ?_⟩, ?_,
    by norm_num⟩
  · intro h; simpa using congrArg Complex.re h
  · constructor <;> intro h <;> linarith
  · rw [(zrcTocka_ponovitev 1 1 3 (-2)).2.2]; norm_num

end Evklid.Lekcije.MAT_SS_1.TogiPremiki
