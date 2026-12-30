/-
vir: content/lessons/MAT-OS-7/konstrukcije-stirikotnikov.md
sha256: 6f41fbace0121a0bf3bb4562d15425993da53cf3fdc8f1653a4cb5a9189e4352
Ni v Leanu: risanje s šestilom in ravnilom, skica, analiza in diskusija kot postopek; simulacija in zgodbe
(slamice, mizar, ograja, mostovi) kot slike oziroma besedilo; oznake in označevanje »v nasprotni smeri urnega
kazalca« (Pogoste napake 5) kot dogovor; »diagonala zaklene obliko« kot opis. »Štirikotnik je določen« pomeni, da so
vsi liki z istimi podatki skladni (`Skladna`: ujema se vseh šest razdalj med oglišči). Dokazano je, da podatki iz tabele
zadoščajo (kvadrat a; pravokotnik a, b; romb a, α; paralelogram a, b, α; deltoid a, b, e; trapez a, c, d, α; splošni
a, b, c, d, e), pri paralelogramu in rombu pa tudi diagonala e namesto α; ni dokazano, da manj podatkov ne bi zadoščalo
(za paralelogram je dokazano, da ne zadoščata niti a in b niti a in α) in da zadošča vsaka druga izbira istega števila
podatkov. Deltoid in splošni štirikotnik sta v ravnini ℂ, B in D na
nasprotnih straneh diagonale AC (`Usmerjen`). Dve rešitvi pri ssk in »se stranice ne križajo« v splošnem: zahtevno, še
ni dokazano. Četrto oglišče kot presečišče lokov je dokazano za podatke Primerov 1, 3, 4 in Korak za korakom (natanko
ena točka na izbrani strani; A = 0, B oziroma C na realni osi). Merjenje (|BC| = 4 cm v Primeru 3, stranica ≈ 3,6 cm
v Primeru 2) je nadomeščeno z izračunom. Lastnost »AB ∥ CD« pri trapezu je zapisana kot C − D = (c/a)·(B − A) (vzporedni in
enako usmerjeni osnovnici, c ≤ a). Romb je tu paralelogram s sosednjima stranicama enake dolžine
(B − A = C − D in |AB| = |BC|); deltoid z osjo AC je dobljen z zrcaljenjem B čez premico AC.
Model: točke so vektorji v realnem prostoru s skalarnim produktom V (ravnina je poseben primer); primeri
izpolnljivosti so v ℂ. Kot ∠ je Mathlibov `EuclideanGeometry.angle` v radianih (180° = π); stopinje v primerih
so računane kot števila. Dolžine (cm) so števila v ℝ. Napačni odgovori kvizov: dokazano je, da napačne
vrednosti niso pravilne, razen pri Preveri se 1 (napačna 4 in 5: dokazano je le, da zadoščajo trije podatki) in pri
Preveri se 3 (»lik na drugi strani AB je zrcalna slika in skladen s prvim«: ni dokazano). Preveri se 5
je dokazan na zgledu v ℂ (A = 0, B = 4): C = 4 + 3i je na pravokotnici v B in |AC| = 5; napačna izbira
»5 cm na pravokotnico v A« da točko 5i ≠ C, »5 cm na pravokotnico v B« pa točko z |AC| = √41 ≠ 5.
Da je to edino oglišče C nad AB, dokaže `korak_nacrtaj`.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_7.KonstrukcijeStirikotnikov

open EuclideanGeometry Complex Real
open scoped InnerProductSpace

/-- Pomožna trditev za primere: √a = b, če je b ≥ 0 in a = b².
pomozno -/
theorem koren (a b : ℝ) (hb : 0 ≤ b) (h : a = b ^ 2) : √a = b := by
  rw [h, Real.sqrt_sq hb]

/-! ## Skladnost štirikotnikov: kdaj je štirikotnik določen -/

section Skladnost

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Paralelogram ABCD: B − A = C − D. -/
def Par (A B C D : V) : Prop := B - A = C - D

/-- Pravokotnik: paralelogram s pravim kotom pri A. -/
def Prav (A B C D : V) : Prop := Par A B C D ∧ ∠ D A B = π / 2

/-- Romb: paralelogram z enakima sosednjima stranicama. -/
def Romb (A B C D : V) : Prop := Par A B C D ∧ dist A B = dist B C

/-- Kvadrat: pravokotnik in romb. -/
def Kvad (A B C D : V) : Prop := Prav A B C D ∧ Romb A B C D

/-- Štirikotnika sta skladna: ujema se vseh šest razdalj med istoležnimi oglišči (Mathlib `Congruent`). -/
def Skladna (A B C D A' B' C' D' : V) : Prop := Congruent ![A, B, C, D] ![A', B', C', D']

/-- Pomožno: šest enakih razdalj da skladna štirikotnika.
pomozno -/
theorem skl4 {W : Type*} [NormedAddCommGroup W] {A B C D A' B' C' D' : W} (h1 : dist A B = dist A' B') (h2 : dist B C = dist B' C')
    (h3 : dist C D = dist C' D') (h4 : dist D A = dist D' A') (h5 : dist A C = dist A' C')
    (h6 : dist B D = dist B' D') : Skladna A B C D A' B' C' D' := by
  have k1 : dist B A = dist B' A' := by rw [dist_comm, h1, dist_comm]
  have k2 : dist C B = dist C' B' := by rw [dist_comm, h2, dist_comm]
  have k3 : dist D C = dist D' C' := by rw [dist_comm, h3, dist_comm]
  have k4 : dist A D = dist A' D' := by rw [dist_comm, h4, dist_comm]
  have k5 : dist C A = dist C' A' := by rw [dist_comm, h5, dist_comm]
  have k6 : dist D B = dist D' B' := by rw [dist_comm, h6, dist_comm]
  have k0 : ∀ X Y : W, dist X X = dist Y Y := fun X Y => by rw [dist_self, dist_self]
  unfold Skladna
  rw [congruent_iff_dist_eq]
  intro i j
  fin_cases i <;> fin_cases j <;>
    first | exact k0 _ _ | exact h1 | exact h2 | exact h3 | exact h4 | exact h5 | exact h6 | exact k1 | exact k2 | exact k3 | exact k4 | exact k5 | exact k6

/-- Pomožno: ‖v + k·u‖ je odvisno le od ‖u‖, ‖v‖ in skalarnega produkta.
pomozno -/
theorem norma_enaka {u v u' v' : V} (k : ℝ) (h1 : ‖u‖ = ‖u'‖) (h2 : ‖v‖ = ‖v'‖) (hi : ⟪v, u⟫_ℝ = ⟪v', u'⟫_ℝ) :
    ‖v + k • u‖ = ‖v' + k • u'‖ := by
  rw [← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _), norm_add_sq_real, norm_add_sq_real, real_inner_smul_right,
    real_inner_smul_right, norm_smul, norm_smul, h1, h2, hi]

/-- Pomožno: lika s C − D = k·(B − A) (paralelogram pri k = 1, trapez pri k > 0) sta skladna, če se ujemajo |AB|, |AD|
in kot pri A.
pomozno -/
theorem skl_kot {A B C D A' B' C' D' : V} (k : ℝ) (h : C - D = k • (B - A)) (h' : C' - D' = k • (B' - A'))
    (h1 : dist A B = dist A' B') (h2 : dist A D = dist A' D') (hα : ∠ D A B = ∠ D' A' B') :
    Skladna A B C D A' B' C' D' := by
  have n1 : ‖B - A‖ = ‖B' - A'‖ := by rw [← dist_eq_norm, ← dist_eq_norm, dist_comm, h1, dist_comm]
  have n2 : ‖D - A‖ = ‖D' - A'‖ := by rw [← dist_eq_norm, ← dist_eq_norm, dist_comm, h2, dist_comm]
  have hi : ⟪D - A, B - A⟫_ℝ = ⟪D' - A', B' - A'⟫_ℝ := by
    have a1 := InnerProductGeometry.cos_angle_mul_norm_mul_norm (D - A) (B - A)
    have a2 := InnerProductGeometry.cos_angle_mul_norm_mul_norm (D' - A') (B' - A')
    rw [← a1, ← a2, n1, n2]
    exact congrArg (fun t => Real.cos t * _) hα
  have g : ∀ A B C D : V, C - D = k • (B - A) → dist B C = ‖(D - A) + (k - 1) • (B - A)‖ ∧
      dist C D = ‖k • (B - A)‖ ∧ dist A C = ‖(D - A) + k • (B - A)‖ ∧ dist B D = ‖(D - A) + (-1 : ℝ) • (B - A)‖ := by
    intro A B C D h
    refine ⟨?_, by rw [dist_eq_norm, h], ?_, ?_⟩
    · rw [dist_comm, dist_eq_norm, sub_smul, ← h]; congr 1; module
    · rw [dist_comm, dist_eq_norm, ← h]; congr 1; abel
    · rw [dist_comm, dist_eq_norm]; congr 1; module
  obtain ⟨p1, p2, p3, p4⟩ := g A B C D h
  obtain ⟨q1, q2, q3, q4⟩ := g A' B' C' D' h'
  refine skl4 h1 ?_ ?_ (by rw [dist_comm, h2, dist_comm]) ?_ ?_
  · rw [p1, q1]; exact norma_enaka _ n1 n2 hi
  · rw [p2, q2, norm_smul, norm_smul, n1]
  · rw [p3, q3]; exact norma_enaka _ n1 n2 hi
  · rw [p4, q4]; exact norma_enaka _ n1 n2 hi

/-- Pomožno: v paralelogramu je |CD| = |AB| in |DA| = |BC|.
pomozno -/
theorem par_str {W : Type*} [NormedAddCommGroup W] {A B C D : W} (h : Par A B C D) : dist C D = dist A B ∧ dist D A = dist B C := by
  unfold Par at h
  constructor
  · rw [dist_eq_norm, ← h, ← dist_eq_norm, dist_comm]
  · rw [dist_eq_norm, dist_comm B, dist_eq_norm, show C = B - A + D by rw [h]; abel]; congr 1; abel

/-- Razlaga 3 (tabela, paralelogram): v paralelogramu je c = a in d = b; trije podatki a, b, α ga določajo: paralelograma
z enakima stranicama in enakim kotom pri A sta skladna.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#doloci-paralelogram
besedilo: »| paralelogram | $c = a$, $d = b$ | $3$ | $a$, $b$, $\alpha$ |« -/
theorem doloci_paralelogram (A B C D A' B' C' D' : V) (h : Par A B C D) (h' : Par A' B' C' D') :
    (dist C D = dist A B ∧ dist D A = dist B C) ∧
    (dist A B = dist A' B' → dist B C = dist B' C' → ∠ D A B = ∠ D' A' B' → Skladna A B C D A' B' C' D') := by
  refine ⟨par_str h, fun h1 h2 hα => skl_kot 1 (by rw [one_smul]; exact h.symm) (by rw [one_smul]; exact h'.symm) h1 ?_ hα⟩
  rw [dist_comm A, (par_str h).2, h2, ← (par_str h').2, dist_comm]

/-- Pomožno: vsi koti pravokotnika so pravi.
pomozno -/
theorem prav_koti {A B C D : V} (h : Prav A B C D) : ∠ A B C = π / 2 ∧ ∠ B C D = π / 2 ∧ ∠ C D A = π / 2 := by
  obtain ⟨h, hα⟩ := h
  unfold Par at h
  have hC : C = B - A + D := by rw [h]; abel
  subst hC
  unfold EuclideanGeometry.angle at hα ⊢
  simp only [vsub_eq_sub] at hα ⊢
  rw [show A - B = -(B - A) by abel, show B - A + D - B = D - A by abel, show B - (B - A + D) = -(D - A) by abel,
    show D - (B - A + D) = -(B - A) by abel, show B - A + D - D = B - A by abel, show A - D = -(D - A) by abel,
    InnerProductGeometry.angle_neg_neg, InnerProductGeometry.angle_neg_left, InnerProductGeometry.angle_neg_right,
    InnerProductGeometry.angle_comm (B - A), hα]
  exact ⟨by ring, rfl, by ring⟩

/-- Razlaga 3 (tabela, pravokotnik): koti so 90°, c = a, d = b; podatka a, b pravokotnik določata.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#doloci-pravokotnik
besedilo: »| pravokotnik | koti $90^\circ$, $c = a$, $d = b$ | $2$ | $a$, $b$ |« -/
theorem doloci_pravokotnik (A B C D A' B' C' D' : V) (h : Prav A B C D) (h' : Prav A' B' C' D') :
    (∠ D A B = π / 2 ∧ ∠ A B C = π / 2 ∧ ∠ B C D = π / 2 ∧ ∠ C D A = π / 2) ∧
    (dist C D = dist A B ∧ dist D A = dist B C) ∧
    (dist A B = dist A' B' → dist B C = dist B' C' → Skladna A B C D A' B' C' D') :=
  ⟨⟨h.2, prav_koti h⟩, par_str h.1, fun h1 h2 =>
    (doloci_paralelogram A B C D A' B' C' D' h.1 h'.1).2 h1 h2 (by rw [h.2, h'.2])⟩

/-- Pomožno: v rombu so vse stranice enake |AB|.
pomozno -/
theorem romb_str {W : Type*} [NormedAddCommGroup W] {A B C D : W} (h : Romb A B C D) : dist B C = dist A B ∧ dist C D = dist A B ∧ dist D A = dist A B :=
  ⟨h.2.symm, (par_str h.1).1, by rw [(par_str h.1).2, h.2]⟩

/-- Razlaga 3 (tabela, romb): vse stranice so enake; podatka a, α romb določata.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#doloci-romb
besedilo: »| romb | vse stranice enake | $2$ | $a$, $\alpha$ |« -/
theorem doloci_romb (A B C D A' B' C' D' : V) (h : Romb A B C D) (h' : Romb A' B' C' D') :
    (dist B C = dist A B ∧ dist C D = dist A B ∧ dist D A = dist A B) ∧
    (dist A B = dist A' B' → ∠ D A B = ∠ D' A' B' → Skladna A B C D A' B' C' D') :=
  ⟨romb_str h, fun h1 hα => (doloci_paralelogram A B C D A' B' C' D' h.1 h'.1).2 h1 (by rw [← h.2, h1, h'.2]) hα⟩

/-- Razlaga 3 (tabela, kvadrat): vse stranice so enake, koti 90°; en podatek (a) kvadrat določa.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#doloci-kvadrat
besedilo: »| kvadrat | vse stranice enake, koti $90^\circ$ | $1$ | $a$ |« -/
theorem doloci_kvadrat (A B C D A' B' C' D' : V) (h : Kvad A B C D) (h' : Kvad A' B' C' D') :
    (dist B C = dist A B ∧ dist C D = dist A B ∧ dist D A = dist A B) ∧
    (∠ D A B = π / 2 ∧ ∠ A B C = π / 2 ∧ ∠ B C D = π / 2 ∧ ∠ C D A = π / 2) ∧
    (dist A B = dist A' B' → Skladna A B C D A' B' C' D') :=
  ⟨romb_str h.2, ⟨h.1.2, prav_koti h.1⟩, fun h1 => (doloci_romb A B C D A' B' C' D' h.2 h'.2).2 h1 (by rw [h.1.2, h'.1.2])⟩

/-- Razlaga 3 (tabela, trapez): AB ∥ CD (C − D = k(B − A), k > 0); štirje podatki a, c, d, α trapez določajo (a > 0).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#doloci-trapez
besedilo: »| trapez | $AB \parallel CD$ | $4$ | $a$, $c$, $d$, $\alpha$ |« -/
theorem doloci_trapez (A B C D A' B' C' D' : V) (k k' : ℝ) (hk : 0 < k) (hk' : 0 < k') (h : C - D = k • (B - A))
    (h' : C' - D' = k' • (B' - A')) (hAB : A ≠ B) (ha : dist A B = dist A' B') (hc : dist C D = dist C' D')
    (hd : dist A D = dist A' D') (hα : ∠ D A B = ∠ D' A' B') : Skladna A B C D A' B' C' D' := by
  have hp : 0 < ‖B - A‖ := by rw [← dist_eq_norm, dist_comm]; exact dist_pos.mpr hAB
  have n1 : ‖B - A‖ = ‖B' - A'‖ := by rw [← dist_eq_norm, ← dist_eq_norm, dist_comm, ha, dist_comm]
  rw [dist_eq_norm, dist_eq_norm, h, h', norm_smul, norm_smul, Real.norm_of_nonneg hk.le, Real.norm_of_nonneg hk'.le,
    ← n1] at hc
  have : k = k' := mul_right_cancel₀ hp.ne' hc
  subst this
  exact skl_kot k h h' ha hd hα

end Skladnost

/-- Podpisana (dvojna) ploščina trikotnika 0, z, w: pozitivna, ko je w levo od smeri z. -/
def kriz (z w : ℂ) : ℝ := z.re * w.im - z.im * w.re

/-- ABCD v ravnini je označen v nasprotni smeri urnega kazalca glede na diagonalo AC: B je desno, D levo od nje. -/
def Usmerjen (A B C D : ℂ) : Prop := kriz (C - A) (B - A) < 0 ∧ 0 < kriz (C - A) (D - A)

/-- Pomožno: razdalja v ℂ iz koordinat.
pomozno -/
theorem krog (z w : ℂ) {r : ℝ} (hr : 0 ≤ r) : dist z w = r ↔ (z.re - w.re) ^ 2 + (z.im - w.im) ^ 2 = r ^ 2 := by
  rw [Complex.dist_eq_re_im]
  constructor
  · intro h; rw [← h, Real.sq_sqrt (by positivity)]
  · intro h; rw [h, Real.sqrt_sq hr]

/-- Pomožno (algebra ravnine): u, b, d so C − A, B − A, D − A v koordinatah; |BD|² je določen z a², e², b², d², c².
pomozno -/
theorem bd_alg {u1 u2 b1 b2 d1 d2 v1 v2 c1 c2 f1 f2 : ℝ} (hu : u1 ^ 2 + u2 ^ 2 = v1 ^ 2 + v2 ^ 2)
    (hb : b1 ^ 2 + b2 ^ 2 = c1 ^ 2 + c2 ^ 2) (hd : d1 ^ 2 + d2 ^ 2 = f1 ^ 2 + f2 ^ 2)
    (hbi : u1 * b1 + u2 * b2 = v1 * c1 + v2 * c2) (hdi : u1 * d1 + u2 * d2 = v1 * f1 + v2 * f2)
    (s1 : u1 * b2 - u2 * b1 < 0) (s2 : 0 < u1 * d2 - u2 * d1) (s3 : v1 * c2 - v2 * c1 < 0)
    (s4 : 0 < v1 * f2 - v2 * f1) : (b1 - d1) ^ 2 + (b2 - d2) ^ 2 = (c1 - f1) ^ 2 + (c2 - f2) ^ 2 := by
  have e1 : u1 * b2 - u2 * b1 = v1 * c2 - v2 * c1 := by
    have : (u1 * b2 - u2 * b1) ^ 2 = (v1 * c2 - v2 * c1) ^ 2 := by
      calc _ = (u1 ^ 2 + u2 ^ 2) * (b1 ^ 2 + b2 ^ 2) - (u1 * b1 + u2 * b2) ^ 2 := by ring
        _ = _ := by rw [hu, hb, hbi]; ring
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp this with h | h <;> linarith
  have e2 : u1 * d2 - u2 * d1 = v1 * f2 - v2 * f1 := by
    have : (u1 * d2 - u2 * d1) ^ 2 = (v1 * f2 - v2 * f1) ^ 2 := by
      calc _ = (u1 ^ 2 + u2 ^ 2) * (d1 ^ 2 + d2 ^ 2) - (u1 * d1 + u2 * d2) ^ 2 := by ring
        _ = _ := by rw [hu, hd, hdi]; ring
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp this with h | h <;> linarith
  have hp : 0 < u1 ^ 2 + u2 ^ 2 := by
    by_contra h
    have h1 : u1 = 0 := by nlinarith [sq_nonneg u1, sq_nonneg u2]
    have h2 : u2 = 0 := by nlinarith [sq_nonneg u1, sq_nonneg u2]
    rw [h1, h2] at s2; linarith
  have key : (u1 ^ 2 + u2 ^ 2) * ((b1 - d1) ^ 2 + (b2 - d2) ^ 2) =
      (u1 ^ 2 + u2 ^ 2) * ((c1 - f1) ^ 2 + (c2 - f2) ^ 2) := by
    calc _ = ((u1 * b1 + u2 * b2) - (u1 * d1 + u2 * d2)) ^ 2 + ((u1 * b2 - u2 * b1) - (u1 * d2 - u2 * d1)) ^ 2 := by ring
      _ = ((v1 * c1 + v2 * c2) - (v1 * f1 + v2 * f2)) ^ 2 + ((v1 * c2 - v2 * c1) - (v1 * f2 - v2 * f1)) ^ 2 := by
        rw [hbi, hdi, e1, e2]
      _ = (v1 ^ 2 + v2 ^ 2) * ((c1 - f1) ^ 2 + (c2 - f2) ^ 2) := by ring
      _ = _ := by rw [hu]
  exact mul_left_cancel₀ hp.ne' key

/-- Bolj natančno: splošni štirikotnik v ravnini določa 3 + 2 = 5 podatkov: a, b, e določajo trikotnik ABC (sss), c, d in
že narisana e pa trikotnik ACD; štirikotnika z enakimi a, b, c, d, e (B in D na nasprotnih straneh AC) sta skladna.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#doloci-splosni
besedilo: »Diagonala $e$ ga razdeli na trikotnika $ABC$ in $ACD$. Za prvega potrebuješ $3$ podatke. Drugi trikotnik ima stranico $AC$ že narisano, zato zanj potrebuješ le še $2$ podatka, npr. $c$ in $d$. Skupaj $3 + 2 = 5$« -/
theorem doloci_splosni (A B C D A' B' C' D' : ℂ) (o : Usmerjen A B C D) (o' : Usmerjen A' B' C' D')
    (ha : dist A B = dist A' B') (hb : dist B C = dist B' C') (he : dist A C = dist A' C') (hc : dist C D = dist C' D')
    (hd : dist D A = dist D' A') :
    Congruent ![A, B, C] ![A', B', C'] ∧ Congruent ![A, C, D] ![A', C', D'] ∧ Skladna A B C D A' B' C' D' ∧ 3 + 2 = 5 := by
  refine ⟨EuclideanGeometry.side_side_side ha hb (by rw [dist_comm, he, dist_comm]),
    EuclideanGeometry.side_side_side he hc hd, skl4 ha hb hc hd he ?_, rfl⟩
  have g : ∀ {X Y X' Y' : ℂ}, dist X Y = dist X' Y' →
      (X.re - Y.re) ^ 2 + (X.im - Y.im) ^ 2 = (X'.re - Y'.re) ^ 2 + (X'.im - Y'.im) ^ 2 := by
    intro X Y X' Y' h
    rw [(krog X Y dist_nonneg).mp rfl, (krog X' Y' dist_nonneg).mp rfl, h]
  have ga := g ha; have gb := g hb; have ge := g he; have gc := g hc; have gd := g hd
  obtain ⟨o1, o2⟩ := o; obtain ⟨o3, o4⟩ := o'
  simp only [kriz, Complex.sub_re, Complex.sub_im] at o1 o2 o3 o4
  have k := bd_alg (u1 := C.re - A.re) (u2 := C.im - A.im) (b1 := B.re - A.re) (b2 := B.im - A.im) (d1 := D.re - A.re)
    (d2 := D.im - A.im) (v1 := C'.re - A'.re) (v2 := C'.im - A'.im) (c1 := B'.re - A'.re) (c2 := B'.im - A'.im)
    (f1 := D'.re - A'.re) (f2 := D'.im - A'.im) (by linarith) (by linarith) (by linarith) (by linarith) (by linarith)
    o1 o2 o3 o4
  rw [krog B D dist_nonneg, ← (krog B' D' dist_nonneg).mp rfl]
  linarith

/-- Razlaga 3 (tabela, deltoid): |AD| = |AB|, |CD| = |CB|; trije podatki a, b, e deltoid v ravnini določajo (B in D na
nasprotnih straneh osi AC).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#doloci-deltoid
besedilo: »| deltoid | $\lvert AD \rvert = \lvert AB \rvert$, $\lvert CD \rvert = \lvert CB \rvert$ | $3$ | $a$, $b$, $e$ |« -/
theorem doloci_deltoid (A B C D A' B' C' D' : ℂ) (o : Usmerjen A B C D) (o' : Usmerjen A' B' C' D')
    (h1 : dist A D = dist A B) (h2 : dist C D = dist C B) (h1' : dist A' D' = dist A' B') (h2' : dist C' D' = dist C' B')
    (ha : dist A B = dist A' B') (hb : dist B C = dist B' C') (he : dist A C = dist A' C') :
    Skladna A B C D A' B' C' D' :=
  (doloci_splosni A B C D A' B' C' D' o o' ha hb he (by rw [h2, h2', dist_comm, hb, dist_comm])
    (by rw [dist_comm, h1, ha, ← h1', dist_comm])).2.2.1

/-- Pomožno: pravokotnik 0, 5, 5 + 3i, 3i in paralelogram 0, 5, 34/5 + 12/5 i, 9/5 + 12/5 i imata a = 5, b = 3, a nista
skladna (različni diagonali AC).
pomozno -/
theorem par_dva : Prav (0:ℂ) ⟨5, 0⟩ ⟨5, 3⟩ ⟨0, 3⟩ ∧ Par (0:ℂ) ⟨5, 0⟩ ⟨34 / 5, 12 / 5⟩ ⟨9 / 5, 12 / 5⟩ ∧
    dist (0:ℂ) ⟨5, 0⟩ = 5 ∧ dist (⟨5, 0⟩ : ℂ) ⟨5, 3⟩ = 3 ∧ dist (⟨5, 0⟩ : ℂ) ⟨34 / 5, 12 / 5⟩ = 3 ∧
    ¬ Skladna (0:ℂ) ⟨5, 0⟩ ⟨5, 3⟩ ⟨0, 3⟩ 0 ⟨5, 0⟩ ⟨34 / 5, 12 / 5⟩ ⟨9 / 5, 12 / 5⟩ := by
  refine ⟨⟨by unfold Par; apply Complex.ext <;> norm_num, ?_⟩, by unfold Par; apply Complex.ext <;> norm_num, ?_, ?_, ?_, ?_⟩
  · unfold EuclideanGeometry.angle
    rw [← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner]; simp
  · rw [krog _ _ (by norm_num)]; norm_num
  · rw [krog _ _ (by norm_num)]; norm_num
  · rw [krog _ _ (by norm_num)]; norm_num
  · intro h
    have := (congruent_iff_dist_eq.mp h) 0 2
    simp only [Matrix.cons_val_zero, Matrix.cons_val] at this
    rw [krog _ _ dist_nonneg, ← (krog _ _ dist_nonneg).mp rfl] at this
    norm_num at this

/-- Predpostavke `doloci_paralelogram` se dajo izpolniti (paralelogram a = 5, b = 3 in njegov premik za 1). -/
example := (doloci_paralelogram (0:ℂ) 5 (6 + I) (1 + I) 1 6 (7 + I) (2 + I) (by unfold Par; ring) (by unfold Par; ring)).2
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by unfold EuclideanGeometry.angle; congr 1 <;> (simp only [vsub_eq_sub]; ring))

/-- Pomožno: kvadrat t, t + 4, t + 4 + 4i, t + 4i v ℂ.
pomozno -/
theorem kvad_z (t : ℂ) : Kvad t (t + 4) (t + (4 + 4 * I)) (t + 4 * I) := by
  have p : Par t (t + 4) (t + (4 + 4 * I)) (t + 4 * I) := by unfold Par; ring
  refine ⟨⟨p, ?_⟩, p, ?_⟩
  · unfold EuclideanGeometry.angle
    rw [← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner]; simp
  · rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; simp

/-- Predpostavke `doloci_pravokotnik` se dajo izpolniti (kvadrat s stranico 4 in njegov premik za 1). -/
example := (doloci_pravokotnik _ _ _ _ _ _ _ _ ((kvad_z 0).1) ((kvad_z 1).1)).2.2
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)

/-- Predpostavke `doloci_romb` se dajo izpolniti (isti lik). -/
example := (doloci_romb _ _ _ _ _ _ _ _ ((kvad_z 0).2) ((kvad_z 1).2)).2
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [(kvad_z 0).1.2, (kvad_z 1).1.2])

/-- Predpostavke `doloci_kvadrat` se dajo izpolniti (isti lik). -/
example := (doloci_kvadrat _ _ _ _ _ _ _ _ (kvad_z 0) (kvad_z 1)).2.2
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)

/-- Predpostavke `doloci_trapez` se dajo izpolniti (trapez 0, 4, 3 + i, 1 + i, k = 1/2, in njegov premik za 1). -/
example := doloci_trapez (0:ℂ) 4 (3 + I) (1 + I) 1 5 (4 + I) (2 + I) (1 / 2) (1 / 2) (by norm_num) (by norm_num)
  (by rw [Complex.real_smul]; push_cast; ring) (by rw [Complex.real_smul]; push_cast; ring) (by norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by unfold EuclideanGeometry.angle; congr 1 <;> (simp only [vsub_eq_sub]; ring))

/-- Predpostavke `doloci_splosni` se dajo izpolniti (0, 5 − 2i, 6, 4 + 3i in premik za i). -/
example := doloci_splosni 0 ⟨5, -2⟩ ⟨6, 0⟩ ⟨4, 3⟩ ⟨0, 1⟩ ⟨5, -1⟩ ⟨6, 1⟩ ⟨4, 4⟩ (by constructor <;> norm_num [kriz])
  (by constructor <;> norm_num [kriz]) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)

/-- Predpostavke `doloci_deltoid` se dajo izpolniti (deltoid 0, 4 − 2i, 6, 4 + 2i in premik za i). -/
example := doloci_deltoid 0 ⟨4, -2⟩ ⟨6, 0⟩ ⟨4, 2⟩ ⟨0, 1⟩ ⟨4, -1⟩ ⟨6, 1⟩ ⟨4, 3⟩ (by constructor <;> norm_num [kriz])
  (by constructor <;> norm_num [kriz]) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)

/-- Pomožno: paralelograma z enakima stranicama a, b in enako diagonalo e = |AC| sta skladna (|BD|² = 2(a² + b²) − e²).
pomozno -/
theorem par_diag {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] {A B C D A' B' C' D' : V}
    (h : Par A B C D) (h' : Par A' B' C' D') (h1 : dist A B = dist A' B') (h2 : dist B C = dist B' C')
    (h3 : dist A C = dist A' C') : Skladna A B C D A' B' C' D' := by
  have g : ∀ A B C D : V, Par A B C D → dist B D ^ 2 = 2 * (dist A B ^ 2 + dist B C ^ 2) - dist A C ^ 2 := by
    intro A B C D h
    have hD : D = C - (B - A) := by unfold Par at h; rw [h]; abel
    subst hD
    have p := parallelogram_law_with_norm ℝ (B - A) (C - B)
    rw [dist_comm A B, dist_comm B C, dist_comm A C, dist_comm B, dist_eq_norm, dist_eq_norm, dist_eq_norm, dist_eq_norm]
    rw [show B - A + (C - B) = C - A by abel, show B - A - (C - B) = -(C - (B - A) - B) by abel, norm_neg] at p
    nlinarith [p]
  refine skl4 h1 h2 (by rw [(par_str h).1, (par_str h').1, h1]) (by rw [(par_str h).2, (par_str h').2, h2]) h3 ?_
  rw [← sq_eq_sq₀ dist_nonneg dist_nonneg, g A B C D h, g A' B' C' D' h', h1, h2, h3]

/-- Razlaga 3 (premisli): pri znanih a = 5, b = 3 oblika paralelograma ni določena, prav tako ne pri znanih a in α (v obeh
primerih obstajata dva nesploščena neskladna paralelograma); a, b in še kot α ali diagonala e ga določijo. V rombu je
b = a, zato ga že a in podatek o obliki (kot α ali diagonala e) določita.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#zakaj-romb-dva
besedilo: »V paralelogramu sta lahko sosednji stranici različni, zato moraš poznati $a$ in $b$ ter še en podatek o obliki (kot ali diagonalo). V rombu je $b = a$, zato je ena dolžina že znana in ostane le še podatek o obliki.« -/
theorem zakaj_romb_dva (A B C D A' B' C' D' : ℂ) (h : Romb A B C D) (h' : Romb A' B' C' D') :
    (∃ P Q R S P' Q' R' S' : ℂ, Par P Q R S ∧ Par P' Q' R' S' ∧ kriz (Q - P) (S - P) > 0 ∧
      kriz (Q' - P') (S' - P') > 0 ∧ dist P Q = 5 ∧ dist P' Q' = 5 ∧ dist Q R = 3 ∧ dist Q' R' = 3 ∧
      ¬ Skladna P Q R S P' Q' R' S') ∧
    (∃ P Q R S P' Q' R' S' : ℂ, Par P Q R S ∧ Par P' Q' R' S' ∧ kriz (Q - P) (S - P) > 0 ∧
      kriz (Q' - P') (S' - P') > 0 ∧ dist P Q = dist P' Q' ∧ ∠ S P Q = ∠ S' P' Q' ∧
      ¬ Skladna P Q R S P' Q' R' S') ∧
    (∀ P Q R S P' Q' R' S' : ℂ, Par P Q R S → Par P' Q' R' S' → dist P Q = dist P' Q' → dist Q R = dist Q' R' →
      (∠ S P Q = ∠ S' P' Q' ∨ dist P R = dist P' R') → Skladna P Q R S P' Q' R' S') ∧
    dist B C = dist A B ∧ (dist A B = dist A' B' → (∠ D A B = ∠ D' A' B' ∨ dist A C = dist A' C') →
      Skladna A B C D A' B' C' D') := by
  have k : ∀ P Q R S P' Q' R' S' : ℂ, Par P Q R S → Par P' Q' R' S' → dist P Q = dist P' Q' → dist Q R = dist Q' R' →
      (∠ S P Q = ∠ S' P' Q' ∨ dist P R = dist P' R') → Skladna P Q R S P' Q' R' S' :=
    fun _ _ _ _ _ _ _ _ p p' a b o => o.elim ((doloci_paralelogram _ _ _ _ _ _ _ _ p p').2 a b) (par_diag p p' a b)
  obtain ⟨p1, p2, p3, p4, p5, p6⟩ := par_dva
  refine ⟨⟨_, _, _, _, _, _, _, _, p1.1, p2, by norm_num [kriz], by norm_num [kriz], p3, p3, p4, p5, p6⟩,
    ⟨0, ⟨5, 0⟩, ⟨5, 3⟩, ⟨0, 3⟩, 0, ⟨5, 0⟩, ⟨5, 5⟩, ⟨0, 5⟩,
    p1.1, by unfold Par; apply Complex.ext <;> norm_num, by norm_num [kriz], by norm_num [kriz], rfl, ?_, ?_⟩,
    k, (romb_str h).1, fun a o =>
      k _ _ _ _ _ _ _ _ h.1 h'.1 a (by rw [(romb_str h).1, (romb_str h').1, a]) o⟩
  · rw [p1.2, eq_comm]; unfold EuclideanGeometry.angle
    rw [← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner]; simp
  · intro h
    have := (congruent_iff_dist_eq.mp h) 1 2
    simp only [Matrix.cons_val_one, Matrix.cons_val_zero, Matrix.cons_val] at this
    rw [krog _ _ dist_nonneg, ← (krog _ _ dist_nonneg).mp rfl] at this
    norm_num at this

/-- Predpostavke `zakaj_romb_dva` se dajo izpolniti (kvadrat s stranico 4 in njegov premik za 1). -/
example := (zakaj_romb_dva _ _ _ _ _ _ _ _ ((kvad_z 0).2) ((kvad_z 1).2)).2.2.2.2
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (Or.inl (by rw [(kvad_z 0).1.2, (kvad_z 1).1.2]))

/-! ## Obstoj pomožnega trikotnika (trikotniška neenakost) -/

/-- Razlaga 4 (preverjanje obstoja): če trikotnik s stranicami x, y, z obstaja (tri točke v metričnem
prostoru), je z ≤ x + y; zato pri x + y < z ne obstaja.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#trikotniska-neenakost
besedilo: »Za pomožni trikotnik preveri trikotniško neenakost (krajši stranici skupaj sta daljši od najdaljše)« -/
theorem ni_trikotnika {M : Type*} [MetricSpace M] (x y z : ℝ) (h : x + y < z) :
    ¬ ∃ A B C : M, dist A B = x ∧ dist B C = y ∧ dist A C = z := by
  rintro ⟨A, B, C, hAB, hBC, hAC⟩
  have := dist_triangle A B C
  linarith
/-- Predpostavka trditve `ni_trikotnika` se da izpolniti (5 + 3 < 9). -/
example := ni_trikotnika (M := ℝ) 5 3 9 (by norm_num)

/-- Razlaga 4 (premisli): paralelogram z a = 5, b = 3, e = 9 ne obstaja, ker pomožni trikotnik ABC
ne obstaja (5 + 3 = 8 < 9).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#premisli-5-3-9
besedilo: »Trikotnik $ABC$ ne obstaja, zato tak paralelogram ne obstaja.« -/
theorem premisli_5_3_9 {M : Type*} [MetricSpace M] :
    (5 : ℝ) + 3 = 8 ∧ (8 : ℝ) < 9 ∧ ¬ ∃ A B C : M, dist A B = 5 ∧ dist B C = 3 ∧ dist A C = 9 :=
  ⟨by norm_num, by norm_num, ni_trikotnika 5 3 9 (by norm_num)⟩

/-- Pogoste napake 3 in Preveri se 3: paralelogram z a = 6, b = 2, e = 9 ne obstaja (6 + 2 < 9).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#kviz3
besedilo: »Paralelogram z $a = 6\,\text{cm}$, $b = 2\,\text{cm}$ in $e = 9\,\text{cm}$ ne obstaja, ker $6 + 2 < 9$.« -/
theorem kviz3 {M : Type*} [MetricSpace M] :
    (6 : ℝ) + 2 < 9 ∧ ¬ ∃ A B C : M, dist A B = 6 ∧ dist B C = 2 ∧ dist A C = 9 :=
  ⟨by norm_num, ni_trikotnika 6 2 9 (by norm_num)⟩

/-! ## Paralelogram -/

/-- Primer 1 (formula) in Na sliki: v paralelogramu (B − A = C − D) sta nasprotni stranici enaki,
|CD| = |AB| in |DA| = |BC|; zrcaljenje čez razpolovišče diagonale BD (X ↦ B + D − X) preslika A v C,
B v D in D v B in ohranja razdalje (‖(B + D − X) − (B + D − Y)‖ = ‖X − Y‖), zato sta trikotnika ABD in
CDB skladna.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#paralelogram
besedilo: »V paralelogramu sta nasprotni stranici enaki: $|CD| = a$, $|DA| = b$.« -/
theorem paralelogram {V : Type*} [NormedAddCommGroup V] (A B C D : V) (h : B - A = C - D) :
    ‖C - D‖ = ‖B - A‖ ∧ ‖D - A‖ = ‖C - B‖ ∧ B + D - A = C ∧ B + D - B = D ∧ B + D - D = B ∧
      ∀ X Y : V, ‖(B + D - X) - (B + D - Y)‖ = ‖X - Y‖ := by
  have hC : C = B - A + D := by rw [h]; abel
  subst hC
  refine ⟨by congr 1; abel, by congr 1; abel, by abel, by abel, by abel, fun X Y => ?_⟩
  rw [show (B + D - X) - (B + D - Y) = -(X - Y) by abel, norm_neg]
/-- Predpostavka trditve `paralelogram` se da izpolniti (A = 0, B = 1, C = 1 + i, D = i v ℂ). -/
example := paralelogram (V := ℂ) 0 1 (1 + I) I (by ring)

section Vektorji

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Primer 1, korak 6: v paralelogramu (B − A = C − D) je vsota sosednjih kotov 180°:
∠DAB + ∠ABC = π.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#sosednja-kota
besedilo: »ker je vsota sosednjih kotov paralelograma $180^\circ$.« -/
theorem sosednja_kota (A B C D : V) (h : B - A = C - D) : ∠ D A B + ∠ A B C = π := by
  have hC : C = B - A + D := by rw [h]; abel
  subst hC
  unfold EuclideanGeometry.angle
  simp only [vsub_eq_sub]
  rw [show A - B = -(B - A) by abel, show B - A + D - B = D - A by abel,
    InnerProductGeometry.angle_neg_left, InnerProductGeometry.angle_comm (B - A)]
  ring
/-- Predpostavka trditve `sosednja_kota` se da izpolniti (A = 0, B = 1, C = 1 + i, D = i v ℂ). -/
example := sosednja_kota (V := ℂ) 0 1 (1 + I) I (by ring)

/-- Primer 1, korak 6: β = 180° − 60° = 120°.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer1-beta
besedilo: »kot $\beta$ mora meriti $180^\circ - 60^\circ = 120^\circ$« -/
theorem primer1_beta : (180 : ℝ) - 60 = 120 := by norm_num

/-- Primer 2 (formula): v rombu (paralelogram B − A = C − D z |AB| = |BC|) se diagonali razpolavljata
(A + C = B + D, skupno razpolovišče S) in sta pravokotni (⟪C − A, D − B⟫ = 0).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#romb-diagonali
besedilo: »Diagonali romba sta pravokotni in se razpolavljata v točki $S$:« -/
theorem romb_diagonali (A B C D : V) (h : B - A = C - D) (hab : ‖B - A‖ = ‖C - B‖) :
    A + C = B + D ∧ ⟪C - A, D - B⟫_ℝ = 0 := by
  have hC : C = B - A + D := by rw [h]; abel
  subst hC
  refine ⟨by abel, ?_⟩
  rw [show B - A + D - A = (D - A) + (B - A) by abel, show D - B = (D - A) - (B - A) by abel,
    real_inner_add_sub_eq_zero_iff, hab]
  congr 1; abel
/-- Predpostavke trditve `romb_diagonali` se dajo izpolniti (kvadrat A = 0, B = 1, C = 1 + i, D = i v ℂ). -/
example := romb_diagonali (V := ℂ) 0 1 (1 + I) I (by ring) (by simp)

/-- Primer 2 (konstrukcija): če se diagonali AC in BD razpolavljata v S (A = S − u, C = S + u, B = S − v,
D = S + v) in sta pravokotni (⟪u, v⟫ = 0), so vse štiri stranice enako dolge, √(|u|² + |v|²) (lik je romb).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#romb-iz-diagonal
besedilo: »Povežemo $A$, $B$, $C$, $D$. Preverimo z merjenjem: vse štiri stranice so enako dolge« -/
theorem romb_iz_diagonal (S u v : V) (h : ⟪u, v⟫_ℝ = 0) :
    ‖(S - v) - (S - u)‖ = √(‖u‖ ^ 2 + ‖v‖ ^ 2) ∧ ‖(S + u) - (S - v)‖ = √(‖u‖ ^ 2 + ‖v‖ ^ 2) ∧
      ‖(S + v) - (S + u)‖ = √(‖u‖ ^ 2 + ‖v‖ ^ 2) ∧ ‖(S - u) - (S + v)‖ = √(‖u‖ ^ 2 + ‖v‖ ^ 2) := by
  have hp : ‖u + v‖ = √(‖u‖ ^ 2 + ‖v‖ ^ 2) := by
    rw [eq_comm]; apply koren _ _ (norm_nonneg _); rw [norm_add_sq_real, h]; ring
  have hm : ‖u - v‖ = √(‖u‖ ^ 2 + ‖v‖ ^ 2) := by
    rw [eq_comm]; apply koren _ _ (norm_nonneg _); rw [norm_sub_sq_real, h]; ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [show (S - v) - (S - u) = u - v by abel, hm]
  · rw [show (S + u) - (S - v) = u + v by abel, hp]
  · rw [show (S + v) - (S + u) = -(u - v) by abel, norm_neg, hm]
  · rw [show (S - u) - (S + v) = -(u + v) by abel, norm_neg, hp]
/-- Predpostavka trditve `romb_iz_diagonal` se da izpolniti (u = 3, v = 2i v ℂ, e = 6, f = 4). -/
example := romb_iz_diagonal (V := ℂ) 0 3 (2 * I) (by simp [Complex.inner])

/-- Korak za korakom (preveri) in Pogoste napake 2: v pravokotniku (paralelogram B − A = C − D s pravim
kotom pri B) sta diagonali enako dolgi, |AC| = |BD| (f = e), in |AC|² = |AB|² + |BC|².
trditev: MAT-OS-7/konstrukcije-stirikotnikov#pravokotnik-diagonali
besedilo: »izmeri $|BD|$; v pravokotniku mora biti $f = e = 5\,\text{cm}$.« -/
theorem pravokotnik_diagonali (A B C D : V) (h : B - A = C - D) (hp : ⟪B - A, C - B⟫_ℝ = 0) :
    ‖C - A‖ = ‖D - B‖ ∧ ‖C - A‖ ^ 2 = ‖B - A‖ ^ 2 + ‖C - B‖ ^ 2 := by
  have hC : C = B - A + D := by rw [h]; abel
  subst hC
  have e1 : B - A + D - A = (B - A) + (B - A + D - B) := by abel
  have e2 : D - B = (B - A + D - B) - (B - A) := by abel
  have h1 := norm_add_sq_real (B - A) (B - A + D - B)
  have h2 := norm_sub_sq_real (B - A + D - B) (B - A)
  rw [hp] at h1
  rw [real_inner_comm, hp] at h2
  refine ⟨?_, by rw [e1, h1]; ring⟩
  rw [e1, e2]
  exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp (by rw [h1, h2]; ring)
/-- Predpostavke trditve `pravokotnik_diagonali` se dajo izpolniti (A = 0, B = 4, C = 4 + 3i, D = 3i). -/
example := pravokotnik_diagonali (V := ℂ) 0 4 (4 + 3 * I) (3 * I) (by ring) (by simp [Complex.inner])

/-- Primer 3 (formula) in Povzetek: v trapezu z AB ∥ CD (C − D = (c/a)·(B − A), |AB| = a > 0, c ≤ a)
in točko E = B − (C − D) je EBCD paralelogram (B − E = C − D), |ED| = |BC| = b in |AE| = a − c.
Trapez je pri 0 < c; trditev velja za vsak c ≤ a (pogoj c ≥ 0 ni potreben).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#trapez-pomozni
besedilo: »Pomožni trikotnik $AED$ ima stranice $|AE| = a - c$, $|ED| = b$, $|AD| = d$.« -/
theorem trapez (A B C D : V) (a c : ℝ) (ha : 0 < a) (hca : c ≤ a) (hAB : ‖B - A‖ = a)
    (hpar : C - D = (c / a) • (B - A)) :
    B - (B - (C - D)) = C - D ∧ ‖(B - (C - D)) - D‖ = ‖B - C‖ ∧ ‖(B - (C - D)) - A‖ = a - c := by
  refine ⟨by abel, by congr 1; abel, ?_⟩
  rw [show B - (C - D) - A = (B - A) - (C - D) by abel, hpar,
    show (B - A) - (c / a) • (B - A) = (1 - c / a) • (B - A) by module, norm_smul, hAB,
    Real.norm_eq_abs, abs_of_nonneg (by rw [sub_nonneg, div_le_one ha]; exact hca)]
  field_simp
/-- Predpostavke trditve `trapez` se dajo izpolniti (A = 0, B = 7, D = i, C = 3 + i v ℂ, a = 7, c = 3). -/
example := trapez (V := ℂ) 0 7 (3 + I) I 7 3 (by norm_num) (by norm_num) (by simp)
  (by rw [Complex.real_smul]; push_cast; ring)

end Vektorji

/-! ## Primer 1: konstrukcija paralelograma v ravnini (A = 0, B = 5) -/

/-- Primer 1, korak 1: trikotnik ABD z |AB| = 5, |DA| = 3 in kotom α = 60° med njima je po izreku sks določen: vsaka
dva taka trikotnika sta skladna.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer1-analiza
besedilo: »ker je $|DA| = b = 3\,\text{cm}$, poznamo dve stranici trikotnika $ABD$ in kot $\alpha$ med njima, zato ga načrtamo po izreku sks.« -/
theorem primer1_analiza {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (A B D A' B' D' : V)
    (h1 : dist A B = 5) (h2 : dist D A = 3) (h3 : ∠ D A B = 60 * π / 180) (h1' : dist A' B' = 5) (h2' : dist D' A' = 3)
    (h3' : ∠ D' A' B' = 60 * π / 180) : Congruent ![D, A, B] ![D', A', B'] :=
  EuclideanGeometry.side_angle_side (by rw [h3, h3']) (by rw [h2, h2']) (by rw [h1, h1'])

/-- Primer 1, korak 4: nad premico AB (A = 0, B = 5) je natanko ena točka D s kotom ∠DAB = 60° in |AD| = 3:
D = 3/2 + (3√3/2)i.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer1-oglisce-d
besedilo: »Na novi krak od $A$ nanesemo $3\,\text{cm}$ in dobimo oglišče $D$, ker je $|AD| = b$.« -/
theorem primer1_oglisce_d (D : ℂ) : (0 < D.im ∧ ∠ D (0:ℂ) ⟨5, 0⟩ = 60 * π / 180 ∧ dist 0 D = 3) ↔
    D = ⟨3 / 2, 3 * √3 / 2⟩ := by
  have h3 : √3 ^ 2 = (3:ℝ) := Real.sq_sqrt (by norm_num)
  have h0 : (0:ℝ) < √3 := by positivity
  have hB : ‖(⟨5, 0⟩ : ℂ)‖ = 5 := by
    have := (krog (⟨5, 0⟩ : ℂ) 0 (r := 5) (by norm_num)).mpr (by norm_num); rwa [dist_zero_right] at this
  have hc : 60 * π / 180 = π / 3 := by ring
  have hi : ∀ z : ℂ, ⟪z, (⟨5, 0⟩ : ℂ)⟫_ℝ = 5 * z.re := by intro z; rw [Complex.inner]; simp
  unfold EuclideanGeometry.angle
  simp only [vsub_eq_sub, sub_zero]
  constructor
  · rintro ⟨hy, hα, hd⟩
    have hn : ‖D‖ = 3 := by rwa [dist_zero_left] at hd
    have c := InnerProductGeometry.cos_angle_mul_norm_mul_norm D (⟨5, 0⟩ : ℂ)
    rw [hα, hc, Real.cos_pi_div_three, hn, hB, hi] at c
    have hq := (krog 0 D (r := 3) (by norm_num)).mp hd
    simp only [Complex.zero_re, Complex.zero_im] at hq
    have hx : D.re = 3 / 2 := by linarith
    rw [hx] at hq
    refine Complex.ext hx ?_
    have : (D.im - 3 * √3 / 2) * (D.im + 3 * √3 / 2) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · simpa using sub_eq_zero.mp h
    · exact absurd h (by positivity)
  · rintro rfl
    have hd : dist (0:ℂ) ⟨3 / 2, 3 * √3 / 2⟩ = 3 := by
      rw [krog _ _ (by norm_num)]; simp only [Complex.zero_re, Complex.zero_im]; nlinarith
    refine ⟨by positivity, ?_, hd⟩
    have hn : ‖(⟨3 / 2, 3 * √3 / 2⟩ : ℂ)‖ = 3 := by rwa [dist_zero_left] at hd
    unfold InnerProductGeometry.angle
    rw [hn, hB, hi, hc, show (5 * (3 / 2) / (3 * 5) : ℝ) = Real.cos (π / 3) by rw [Real.cos_pi_div_three]; norm_num,
      Real.arccos_cos (by positivity) (by linarith [Real.pi_pos])]

/-- Primer 1, korak 5: loka okoli D (polmer 5) in okoli B (polmer 3) se na isti strani premice AB kot D sekata v natanko
eni točki C = B + D − A; zanjo je |CD| = a = 5, |BC| = b = 3 in ABCD je paralelogram.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer1-oglisce-c
besedilo: »Okoli $D$ zarišemo lok s polmerom $5\,\text{cm}$, okoli $B$ pa lok s polmerom $3\,\text{cm}$. Presečišče na isti strani premice $AB$ kot $D$ je oglišče $C$, ker mora veljati $|CD| = a$ in $|BC| = b$.« -/
theorem primer1_oglisce_c (C : ℂ) : ((dist C ⟨3 / 2, 3 * √3 / 2⟩ = 5 ∧ dist ⟨5, 0⟩ C = 3 ∧ 0 < C.im) ↔
    C = ⟨5, 0⟩ + ⟨3 / 2, 3 * √3 / 2⟩) ∧ Par (0:ℂ) ⟨5, 0⟩ (⟨5, 0⟩ + ⟨3 / 2, 3 * √3 / 2⟩) ⟨3 / 2, 3 * √3 / 2⟩ := by
  have h3 : √3 ^ 2 = (3:ℝ) := Real.sq_sqrt (by norm_num)
  have h0 : (0:ℝ) < √3 := by positivity
  refine ⟨?_, by unfold Par; ring⟩
  rw [krog _ _ (by norm_num), krog _ _ (by norm_num)]
  constructor
  · rintro ⟨e1, e2, hy⟩
    simp only at e1 e2
    have hx : C.re = (32 + 3 * √3 * C.im) / 7 := by nlinarith
    have hq : (C.im - 3 * √3 / 2) * (76 * C.im + 96 * √3) = 0 := by
      rw [hx] at e2; nlinarith
    have hy' : C.im = 3 * √3 / 2 := by
      rcases mul_eq_zero.mp hq with h | h
      · exact sub_eq_zero.mp h
      · exact absurd h (by positivity)
    apply Complex.ext
    · rw [hx, hy', Complex.add_re]; nlinarith
    · rw [hy', Complex.add_im]; ring
  · rintro rfl
    simp only [Complex.add_re, Complex.add_im]
    exact ⟨by ring_nf, by nlinarith, by positivity⟩

/-- Predpostavke `primer1_analiza` se dajo izpolniti (D iz `primer1_oglisce_d`, drugi trikotnik je isti). -/
example :=
  have d := (primer1_oglisce_d ⟨3 / 2, 3 * √3 / 2⟩).mpr rfl
  have b : dist (0:ℂ) ⟨5, 0⟩ = 5 := by rw [krog _ _ (by norm_num)]; norm_num
  primer1_analiza (0:ℂ) ⟨5, 0⟩ ⟨3 / 2, 3 * √3 / 2⟩ 0 ⟨5, 0⟩ ⟨3 / 2, 3 * √3 / 2⟩ b (by rw [dist_comm]; exact d.2.2) d.2.1 b
    (by rw [dist_comm]; exact d.2.2) d.2.1

/-! ## Primera 2 in 3: razpolovišče romba in pomožni trikotnik trapeza -/

/-- Primer 2 (formula): v rombu se diagonali sekata v skupnem razpolovišču S; |AS| = |SC| = e/2, |BS| = |SD| = f/2.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#romb-polovici
besedilo: »$|AS| = |SC| = \dfrac{e}{2}$, $|BS| = |SD| = \dfrac{f}{2}$« -/
theorem romb_polovici (A B C D S : ℂ) (h : Romb A B C D) (hS : S = midpoint ℝ A C) :
    (dist A S = dist S C ∧ dist S C = dist A C / 2) ∧ (dist B S = dist S D ∧ dist S D = dist B D / 2) := by
  have hBD : midpoint ℝ A C = midpoint ℝ B D := by
    have := h.1; unfold Par at this
    rw [midpoint_eq_smul_add, midpoint_eq_smul_add, show C = B - A + D by rw [this]; abel]; congr 1; abel
  have g : ∀ X Y : ℂ, dist X (midpoint ℝ X Y) = dist X Y / 2 ∧ dist (midpoint ℝ X Y) Y = dist X Y / 2 := by
    intro X Y; rw [dist_left_midpoint, dist_midpoint_right, Real.norm_of_nonneg (by norm_num)]
    constructor <;> ring
  refine ⟨?_, ?_⟩
  · rw [hS, (g A C).1, (g A C).2]; exact ⟨rfl, rfl⟩
  · rw [hS, hBD, (g B D).1, (g B D).2]; exact ⟨rfl, rfl⟩

/-- Predpostavki `romb_polovici` se dajo izpolniti (kvadrat s stranico 4). -/
example := romb_polovici _ _ _ _ _ ((kvad_z 0).2) rfl

/-- Primer 2, korak 3: v rombu z diagonalo f = |BD| = 4 je f/2 = 4/2 = 2 in |BS| = |SD| = 2, ker S (razpolovišče AC)
razpolavlja tudi BD.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer2-polovica
besedilo: »Izračunamo $\dfrac{f}{2} = \dfrac{4\,\text{cm}}{2} = 2\,\text{cm}$, ker $S$ razpolavlja tudi diagonalo $f$.« -/
theorem primer2_polovica (A B C D S : ℂ) (h : Romb A B C D) (hS : S = midpoint ℝ A C) (hf : dist B D = 4) :
    dist B D / 2 = 4 / 2 ∧ (4:ℝ) / 2 = 2 ∧ dist B S = 2 ∧ dist S D = 2 := by
  have k := (romb_polovici A B C D S h hS).2
  rw [hf] at k
  exact ⟨by rw [hf], by norm_num, by rw [k.1, k.2]; norm_num, by rw [k.2]; norm_num⟩

/-- Predpostavke `primer2_polovica` se dajo izpolniti (romb iz Primera 2: A = −3, B = −2i, C = 3, D = 2i). -/
example := primer2_polovica ⟨-3, 0⟩ ⟨0, -2⟩ ⟨3, 0⟩ ⟨0, 2⟩ _
  ⟨by unfold Par; apply Complex.ext <;> norm_num, by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num⟩ rfl
  (by rw [krog _ _ (by norm_num)]; norm_num)

/-- Primer 3, korak 1: na papirju je dolžina desetina prave: a = 7, c = 3, b = 4, d = 5; obratno je 1 cm na papirju 10 cm
v resnici.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer3-papir
besedilo: »Pretvorimo na papir (delimo z $10$): $a = 7\,\text{cm}$, $c = 3\,\text{cm}$, $b = 4\,\text{cm}$, $d = 5\,\text{cm}$.« -/
theorem primer3_papir (papir : ℝ → ℝ) (h : ∀ x, 10 * papir x = x) :
    papir 70 = 7 ∧ papir 30 = 3 ∧ papir 40 = 4 ∧ papir 50 = 5 ∧ papir 10 = 1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith [h 70, h 30, h 40, h 50, h 10]

/-- Predpostavka `primer3_papir` se da izpolniti (delimo z 10). -/
example := primer3_papir (fun x => x / 10) (fun x => by ring)

/-- Primer 3, korak 2: v trapezu (C − D = (c/a)(B − A), stranici AB in BC nista vzporedni) naj bo E na premici AB in
ED ∥ BC. Tedaj je E ena sama točka, EBCD je paralelogram, |EB| = c in |ED| = b.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer3-ebcd
besedilo: »štirikotnik $EBCD$ je paralelogram, ker sta $EB \parallel DC$ in $ED \parallel BC$. Zato je $|EB| = c$ in $|ED| = b$.« -/
theorem primer3_ebcd {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (A B C D E : V) (a c b s t : ℝ)
    (ha : 0 < a) (hc : 0 < c) (hAB : ‖B - A‖ = a) (hBC : ‖C - B‖ = b) (hpar : C - D = (c / a) • (B - A))
    (hli : LinearIndependent ℝ ![B - A, C - B]) (hE : E = A + t • (B - A)) (hED : D - E = s • (C - B)) :
    Par E B C D ∧ t = 1 - c / a ∧ dist E B = c ∧ dist E D = b := by
  have hD : D = C - (c / a) • (B - A) := by rw [← hpar]; abel
  have h0 : (1 - c / a - t) • (B - A) + (1 - s) • (C - B) = 0 := by
    have : (1 - c / a - t) • (B - A) + (1 - s) • (C - B) = (D - E) - s • (C - B) := by rw [hD, hE]; module
    rw [this, hED, sub_self]
  obtain ⟨h1, h2⟩ := LinearIndependent.pair_iff.mp hli _ _ h0
  have ht : t = 1 - c / a := by linarith
  have hs : s = 1 := by linarith
  have e1 : B - E = (c / a) • (B - A) := by rw [hE, ht]; module
  refine ⟨?_, ht, ?_, ?_⟩
  · unfold Par; rw [e1, hpar]
  · rw [dist_comm, dist_eq_norm, e1, norm_smul, hAB, Real.norm_of_nonneg (by positivity)]; field_simp
  · rw [dist_comm, dist_eq_norm, hED, hs, one_smul, hBC]

/-- Predpostavke `primer3_ebcd` se dajo izpolniti (A = 0, B = 2, C = 2 + i, D = 1 + i, E = 1, a = 2, c = 1, b = 1). -/
example := primer3_ebcd (0:ℂ) 2 (2 + I) (1 + I) 1 2 1 1 1 (1 / 2) (by norm_num) (by norm_num) (by simp) (by simp)
  (by rw [Complex.real_smul]; push_cast; ring)
  (by
    rw [LinearIndependent.pair_iff]; intro x y h
    have h1 := congrArg Complex.re h; have h2 := congrArg Complex.im h
    simp at h1 h2; exact ⟨h1, h2⟩)
  (by rw [Complex.real_smul]; push_cast; ring) (by rw [one_smul]; ring)

/-- Primer 3, korak 5 (A = 0, E = 4 na AB = 7): loka okoli A (polmer 5) in okoli E (polmer 4) se nad AB sekata v natanko
eni točki D = 25/8 + (√975/8)i.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer3-oglisce-d
besedilo: »Načrtamo $AB = 7\,\text{cm}$ in na njej točko $E$ tako, da je $|AE| = 4\,\text{cm}$. Okoli $A$ zarišemo lok s polmerom $5\,\text{cm}$, okoli $E$ lok s polmerom $4\,\text{cm}$. Presečišče je $D$.« -/
theorem primer3_oglisce_d (D : ℂ) : dist (0:ℂ) ⟨7, 0⟩ = 7 ∧ dist (0:ℂ) ⟨4, 0⟩ = 4 ∧
    ((dist 0 D = 5 ∧ dist ⟨4, 0⟩ D = 4 ∧ 0 < D.im) ↔ D = ⟨25 / 8, √975 / 8⟩) := by
  have h3 : √975 ^ 2 = (975:ℝ) := Real.sq_sqrt (by norm_num)
  have h0 : (0:ℝ) < √975 := by positivity
  refine ⟨by rw [krog _ _ (by norm_num)]; norm_num, by rw [krog _ _ (by norm_num)]; norm_num, ?_⟩
  rw [krog _ _ (by norm_num), krog _ _ (by norm_num)]
  simp only [Complex.zero_re, Complex.zero_im]
  constructor
  · rintro ⟨e1, e2, hy⟩
    have hx : D.re = 25 / 8 := by nlinarith
    rw [hx] at e1
    refine Complex.ext hx ?_
    have : (D.im - √975 / 8) * (D.im + √975 / 8) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · simpa using sub_eq_zero.mp h
    · exact absurd h (by positivity)
  · rintro rfl
    exact ⟨by nlinarith, by nlinarith, by positivity⟩

/-- Primer 3, koraka 6 in 7: od D v smeri AB nanesemo 3 in dobimo C = D + 3; merjenje res da |BC| = 4 (in |CD| = 3).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer3-merjenje
besedilo: »Preverimo z merjenjem: $|BC|$ mora biti $4\,\text{cm}$.« -/
theorem primer3_merjenje (C : ℂ) (h : C = ⟨25 / 8, √975 / 8⟩ + ⟨3, 0⟩) :
    dist C ⟨25 / 8, √975 / 8⟩ = 3 ∧ dist ⟨7, 0⟩ C = 4 := by
  have h3 : √975 ^ 2 = (975:ℝ) := Real.sq_sqrt (by norm_num)
  subst h
  rw [krog _ _ (by norm_num), krog _ _ (by norm_num)]
  simp only [Complex.add_re, Complex.add_im]
  exact ⟨by ring, by nlinarith⟩

/-- Predpostavka `primer3_merjenje` se da izpolniti (C je kar ta točka). -/
example := primer3_merjenje _ rfl

/-! ## Deltoid -/

/-- Primer 4 (premisli) in Na sliki: zrcalna slika D točke B čez premico AC je od A in C enako oddaljena
kot B (|AD| = |AB|, |CD| = |CB|), zato je ABCD deltoid z osjo AC.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#deltoid-zrcaljenje
besedilo: »$D$ je zrcalna slika $B$ čez diagonalo $AC$, ker je $e$ os simetrije.« -/
theorem deltoid (A B C : ℂ) :
    dist A (EuclideanGeometry.reflection line[ℝ, A, C] B) = dist A B ∧
      dist C (EuclideanGeometry.reflection line[ℝ, A, C] B) = dist C B :=
  ⟨EuclideanGeometry.dist_reflection_eq_of_mem _ (left_mem_affineSpan_pair ℝ A C) B,
    EuclideanGeometry.dist_reflection_eq_of_mem _ (right_mem_affineSpan_pair ℝ A C) B⟩

/-- Primer 4, korak 2 (A = 0, C = 6): loka okoli A (polmer 5) in okoli C (polmer 3) se sekata v natanko dveh točkah
13/3 ± (√56/3)i; ker je √56/3 > 0, sta različni, po ena na vsaki strani AC: ena je B, druga (zrcalna slika) D.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer4-oglisce-b
besedilo: »Načrtamo $AC = 6\,\text{cm}$. Okoli $A$ zarišemo lok s polmerom $5\,\text{cm}$, okoli $C$ lok s polmerom $3\,\text{cm}$; presečišče je $B$, ker mora veljati $|AB| = a$ in $|CB| = b$.« -/
theorem primer4_oglisce_b (B : ℂ) : dist (0:ℂ) ⟨6, 0⟩ = 6 ∧
    ((dist 0 B = 5 ∧ dist ⟨6, 0⟩ B = 3) ↔ B = ⟨13 / 3, √56 / 3⟩ ∨ B = ⟨13 / 3, -(√56 / 3)⟩) ∧ 0 < √56 / 3 := by
  have h3 : √56 ^ 2 = (56:ℝ) := Real.sq_sqrt (by norm_num)
  refine ⟨by rw [krog _ _ (by norm_num)]; norm_num, ?_, by positivity⟩
  rw [krog _ _ (by norm_num), krog _ _ (by norm_num)]
  simp only [Complex.zero_re, Complex.zero_im]
  constructor
  · rintro ⟨e1, e2⟩
    have hx : B.re = 13 / 3 := by nlinarith
    rw [hx] at e1
    have : (B.im - √56 / 3) * (B.im + √56 / 3) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · left; exact Complex.ext hx (sub_eq_zero.mp h)
    · right; exact Complex.ext hx (by simp only; linarith)
  · rintro (rfl | rfl) <;> exact ⟨by nlinarith, by nlinarith⟩

/-! ## Štiri stranice ne določajo štirikotnika -/

/-- Pogoste napake 1, Preveri se 2 in Povzetek: kvadrat 0, 4, 4 + 4i, 4i in romb 0, 4, 6 + 2√3·i, 2 + 2√3·i
imata vse stranice 4 cm, diagonali AC pa sta različni (√32 ≠ √48), zato štiri stranice ne določajo
štirikotnika (in štirikotnik s stranicami 4, 4, 4, 4 ni nujno kvadrat).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#stiri-stranice
besedilo: »Štiri stranice ne določajo štirikotnika; potreben je še kot ali diagonala.« -/
theorem stiri_stranice :
    (‖(4 : ℂ) - 0‖ = 4 ∧ ‖(4 + 4 * I) - 4‖ = 4 ∧ ‖4 * I - (4 + 4 * I)‖ = 4 ∧ ‖(0 : ℂ) - 4 * I‖ = 4) ∧
      (‖(4 : ℂ) - 0‖ = 4 ∧ ‖((6 : ℂ) + (2 * √3 : ℝ) * I) - 4‖ = 4 ∧
        ‖((2 : ℂ) + (2 * √3 : ℝ) * I) - (6 + (2 * √3 : ℝ) * I)‖ = 4 ∧
        ‖(0 : ℂ) - (2 + (2 * √3 : ℝ) * I)‖ = 4) ∧
      ‖(4 + 4 * I) - (0 : ℂ)‖ = √32 ∧ ‖((6 : ℂ) + (2 * √3 : ℝ) * I) - 0‖ = √48 ∧ √32 ≠ √48 := by
  have h3 : (√3 : ℝ) ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  refine ⟨⟨by simp, ?_, ?_, ?_⟩, ⟨by simp, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · rw [show (4 : ℂ) + 4 * I - 4 = 4 * I by ring]; simp
  · rw [show 4 * I - (4 + 4 * I) = (-4 : ℂ) by ring]; simp
  · rw [show (0 : ℂ) - 4 * I = -(4 * I) by ring, norm_neg]; simp
  · rw [Complex.norm_eq_sqrt_sq_add_sq]; apply koren _ _ (by norm_num); simp; nlinarith
  · rw [show ((2 : ℂ) + (2 * √3 : ℝ) * I) - (6 + (2 * √3 : ℝ) * I) = (-4 : ℂ) by ring]; simp
  · rw [Complex.norm_eq_sqrt_sq_add_sq]; apply koren _ _ (by norm_num); simp; nlinarith
  · rw [Complex.norm_eq_sqrt_sq_add_sq]; congr 1; simp; norm_num
  · rw [Complex.norm_eq_sqrt_sq_add_sq]; congr 1; simp; nlinarith
  · intro h
    have := Real.sqrt_lt_sqrt (by norm_num : (0 : ℝ) ≤ 32) (by norm_num : (32 : ℝ) < 48)
    linarith

/-! ## Rešeni primeri: računi -/

/-- Primer 2: f/2 = 4/2 = 2; stranica romba je √(3² + 2²) = √13 ≈ 3,6 cm.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer2
besedilo: »vse štiri stranice so enako dolge, približno $3{,}6\,\text{cm}$.« -/
theorem primer2 : (4 : ℝ) / 2 = 2 ∧ (6 : ℝ) / 2 = 3 ∧ (3 : ℝ) ^ 2 + 2 ^ 2 = 13 ∧ |√13 - 3.6| < 0.05 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rw [abs_lt]
  constructor
  · have : (3.55 : ℝ) < √13 := by
      rw [Real.lt_sqrt (by norm_num)]; norm_num
    linarith
  · have : √13 < (3.65 : ℝ) := by
      rw [Real.sqrt_lt' (by norm_num)]; norm_num
    linarith

/-- Primer 3: merilo 1 : 10: 70/10 = 7, 30/10 = 3, 40/10 = 4, 50/10 = 5; |AE| = 7 − 3 = 4; obstoj
pomožnega trikotnika 4 + 4 = 8 > 5 (in 4 + 5 > 4).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer3
besedilo: »Stranice pomožnega trikotnika: $|AE| = a - c = 7\,\text{cm} - 3\,\text{cm} = 4\,\text{cm}$« -/
theorem primer3 : (70 : ℝ) / 10 = 7 ∧ (30 : ℝ) / 10 = 3 ∧ (40 : ℝ) / 10 = 4 ∧ (50 : ℝ) / 10 = 5 ∧
    (7 : ℝ) - 3 = 4 ∧ (4 : ℝ) + 4 = 8 ∧ (8 : ℝ) > 5 ∧ (4 : ℝ) + 5 > 4 := by norm_num

/-- Primer 3, korak 4: pomožni trikotnik AED s stranicami |AE| = 4, |ED| = 4, |AD| = 5 obstaja
(A = 0, E = 4, D = 25/8 + (√975/8)·i v ℂ).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer3-obstoj
besedilo: »Preverimo obstoj: $4 + 4 = 8 > 5$, zato trikotnik $AED$ obstaja.« -/
theorem primer3_obstoj :
    ‖(4 : ℂ) - 0‖ = 4 ∧ ‖((25 / 8 : ℂ) + (√975 / 8 : ℝ) * I) - 4‖ = 4 ∧
      ‖((25 / 8 : ℂ) + (√975 / 8 : ℝ) * I) - 0‖ = 5 := by
  have h : (√975 : ℝ) ^ 2 = 975 := Real.sq_sqrt (by norm_num)
  refine ⟨by simp, ?_, ?_⟩
  · rw [Complex.norm_eq_sqrt_sq_add_sq]; apply koren _ _ (by norm_num); simp; nlinarith
  · rw [Complex.norm_eq_sqrt_sq_add_sq]; apply koren _ _ (by norm_num); simp; nlinarith

/-- Primer 4, korak 1: 5 + 3 = 8 > 6; pomožni trikotnik ABC (|AC| = 6, |AB| = 5, |CB| = 3) obstaja
(A = 0, C = 6, B = 13/3 + (√56/3)·i v ℂ).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#primer4
besedilo: »Preverimo obstoj trikotnika $ABC$: $5 + 3 = 8 > 6$, zato obstaja.« -/
theorem primer4 : (5 : ℝ) + 3 = 8 ∧ (8 : ℝ) > 6 ∧ ‖(6 : ℂ) - 0‖ = 6 ∧
    ‖((13 / 3 : ℂ) + (√56 / 3 : ℝ) * I) - 0‖ = 5 ∧ ‖(6 : ℂ) - ((13 / 3 : ℂ) + (√56 / 3 : ℝ) * I)‖ = 3 := by
  have h : (√56 : ℝ) ^ 2 = 56 := Real.sq_sqrt (by norm_num)
  refine ⟨by norm_num, by norm_num, by simp, ?_, ?_⟩
  · rw [Complex.norm_eq_sqrt_sq_add_sq]; apply koren _ _ (by norm_num); simp; nlinarith
  · rw [Complex.norm_eq_sqrt_sq_add_sq]; apply koren _ _ (by norm_num); simp; nlinarith

/-- Korak za korakom: pravokotnik z a = 4 in e = 5: e > a; |BC| = b > 0 z 4² + b² = 5² je natanko b = 3;
Pogoste napake 2: b = 5 bi dal diagonalo √41 ≠ 5. (Da je f = e, dokazuje `pravokotnik_diagonali`.)
trditev: MAT-OS-7/konstrukcije-stirikotnikov#korak-bc
besedilo: »izmeriš $|BC| = 3\,\text{cm}$« -/
theorem korak (b : ℝ) (hb : 0 < b) : (5 : ℝ) > 4 ∧ ((4 : ℝ) ^ 2 + b ^ 2 = 5 ^ 2 ↔ b = 3) ∧
    √((4 : ℝ) ^ 2 + 5 ^ 2) ≠ 5 := by
  refine ⟨by norm_num, ⟨fun h => by nlinarith, fun h => by rw [h]; norm_num⟩, ?_⟩
  intro h
  have := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 4 ^ 2 + 5 ^ 2)
  rw [h] at this
  norm_num at this
/-- Predpostavka trditve `korak` se da izpolniti (b = 3). -/
example := korak 3 (by norm_num)

/-- Korak za korakom, korak 2: trikotnik z |AB| = 4, β = 90° in |AC| = 5 (kot nasproti daljše stranice, 5 > 4) je po
izreku ssk določen: vsaka dva taka trikotnika sta skladna.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#korak-ssk
besedilo: »**Podatki za trikotnik:** $|AB| = 4\,\text{cm}$, $\beta = 90^\circ$, $|AC| = 5\,\text{cm}$. Dani kot $\beta$ leži nasproti daljše stranice $e$, zato gre za izrek ssk.« -/
theorem korak_ssk {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (A B C A' B' C' : V)
    (h1 : dist A B = 4) (h2 : ∠ A B C = π / 2) (h3 : dist A C = 5) (h1' : dist A' B' = 4) (h2' : ∠ A' B' C' = π / 2)
    (h3' : dist A' C' = 5) : dist A C > dist A B ∧ Congruent ![A, B, C] ![A', B', C'] := by
  have g : ∀ A B C : V, dist A B = 4 → ∠ A B C = π / 2 → dist A C = 5 → dist B C = 3 := by
    intro A B C h1 h2 h3
    have := (EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A B C).mpr h2
    rw [h1, h3, dist_comm C B] at this
    nlinarith [dist_nonneg (x := B) (y := C)]
  exact ⟨by rw [h1, h3]; norm_num, EuclideanGeometry.side_side_side (by rw [h1, h1'])
    (by rw [g A B C h1 h2 h3, g A' B' C' h1' h2' h3']) (by rw [dist_comm, h3, dist_comm, h3'])⟩

/-- Pomožno: 0, 4, 4 + 3i je pravokotni trikotnik s |AB| = 4 in |AC| = 5.
pomozno -/
theorem trik345 : dist (0:ℂ) ⟨4, 0⟩ = 4 ∧ ∠ (0:ℂ) ⟨4, 0⟩ ⟨4, 3⟩ = π / 2 ∧ dist (0:ℂ) ⟨4, 3⟩ = 5 := by
  refine ⟨by rw [krog _ _ (by norm_num)]; norm_num, ?_, by rw [krog _ _ (by norm_num)]; norm_num⟩
  unfold EuclideanGeometry.angle
  rw [← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two, Complex.inner]; simp

/-- Predpostavke `korak_ssk` se dajo izpolniti (trikotnik 0, 4, 4 + 3i). -/
example := korak_ssk (0:ℂ) ⟨4, 0⟩ ⟨4, 3⟩ 0 ⟨4, 0⟩ ⟨4, 3⟩ trik345.1 trik345.2.1 trik345.2.2 trik345.1 trik345.2.1 trik345.2.2

/-- Korak za korakom, korak 3: v pravokotnem trikotniku (pravi kot pri B, B ≠ C) je hipotenuza AC daljša od AB; pri e = 5 >
a = 4 trikotnik obstaja.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#korak-obstoj
besedilo: »**Obstoj:** $e = 5\,\text{cm} > a = 4\,\text{cm}$, ker je diagonala kot hipotenuza daljša od stranice. Trikotnik obstaja.« -/
theorem korak_obstoj {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (A B C : V) (hBC : B ≠ C)
    (h : ∠ A B C = π / 2) : dist A C > dist A B ∧ (5:ℝ) > 4 ∧
    ∃ P Q R : ℂ, dist P Q = 4 ∧ ∠ P Q R = π / 2 ∧ dist P R = 5 := by
  refine ⟨?_, by norm_num, _, _, _, trik345⟩
  have := (EuclideanGeometry.dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A B C).mpr h
  have hp : 0 < dist C B := dist_pos.mpr hBC.symm
  nlinarith [dist_nonneg (x := A) (y := B), dist_nonneg (x := A) (y := C), mul_pos hp hp]

/-- Predpostavki `korak_obstoj` se dajo izpolniti (trikotnik 0, 4, 4 + 3i). -/
example := korak_obstoj (0:ℂ) ⟨4, 0⟩ ⟨4, 3⟩ (by intro h; have := congrArg Complex.im h; norm_num at this) trik345.2.1

/-- Korak za korakom, korak 4 (A = 0, B = 4): lok okoli A s polmerom 5 seka pravokotnico na AB v B nad AB v natanko eni
točki C = 4 + 3i.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#korak-nacrtaj
besedilo: »$AB = 4\,\text{cm}$, v $B$ pravokotnica, lok okoli $A$ s polmerom $5\,\text{cm}$ seka pravokotnico v $C$.« -/
theorem korak_nacrtaj (C : ℂ) : dist (0:ℂ) ⟨4, 0⟩ = 4 ∧
    ((⟪(0:ℂ) - ⟨4, 0⟩, C - ⟨4, 0⟩⟫_ℝ = 0 ∧ dist 0 C = 5 ∧ 0 < C.im) ↔ C = ⟨4, 3⟩) := by
  refine ⟨trik345.1, ?_⟩
  rw [krog _ _ (by norm_num), Complex.inner]
  constructor
  · rintro ⟨h1, h2, h3⟩
    simp at h1 h2
    have hx : C.re = 4 := by linarith
    rw [hx] at h2
    exact Complex.ext hx (by simp only; nlinarith)
  · rintro rfl; norm_num

/-- Pogoste napake 2 (A = 0, B = 4): pravilno je C = 4 + 3i (pravi kot v B, lok okoli A s polmerom e = 5); če na pravokotnico
v B naneseš 5, dobiš točko X, za katero |AX| ni 5.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#napaka-diagonala
besedilo: »v $B$ postavi pravi kot, $C$ pa dobiš z lokom okoli $A$ s polmerom $e$.« -/
theorem napaka_diagonala (X : ℂ) (h1 : ⟪(0:ℂ) - ⟨4, 0⟩, X - ⟨4, 0⟩⟫_ℝ = 0) (h2 : dist ⟨4, 0⟩ X = 5) :
    dist 0 X ≠ 5 ∧ ∀ C : ℂ, (⟪(0:ℂ) - ⟨4, 0⟩, C - ⟨4, 0⟩⟫_ℝ = 0 ∧ dist 0 C = 5 ∧ 0 < C.im) ↔ C = ⟨4, 3⟩ := by
  refine ⟨?_, fun C => (korak_nacrtaj C).2⟩
  rw [krog _ _ (by norm_num)] at h2
  rw [Ne, krog _ _ (by norm_num)]
  rw [Complex.inner] at h1
  simp at h1 h2
  have hx : X.re = 4 := by linarith
  rw [hx] at h2
  simp [hx]
  intro h; linarith

/-- Predpostavki `napaka_diagonala` se dajo izpolniti (X = 4 + 5i). -/
example := napaka_diagonala ⟨4, 5⟩ (by rw [Complex.inner]; simp) (by rw [krog _ _ (by norm_num)]; norm_num)

/-- Preveri se 1 (napačni odgovor 2): podatka a, b določata pravokotnik, a, α pa romb; pri paralelogramu sta znani le zvezi
c = a, d = b: nesploščena paralelograma z enakima a in b sta lahko neskladna (a = 5, b = 3).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#kviz1-dva
besedilo: »Dva podatka zadoščata za pravokotnik ali romb, kjer lastnost lika poda obliko ali dolžino. Pri paralelogramu sta znani le zvezi $c = a$ in $d = b$.« -/
theorem kviz1_dva : (∀ A B C D A' B' C' D' : ℂ, Prav A B C D → Prav A' B' C' D' → dist A B = dist A' B' →
      dist B C = dist B' C' → Skladna A B C D A' B' C' D') ∧
    (∀ A B C D A' B' C' D' : ℂ, Romb A B C D → Romb A' B' C' D' → dist A B = dist A' B' → ∠ D A B = ∠ D' A' B' →
      Skladna A B C D A' B' C' D') ∧
    (∀ A B C D : ℂ, Par A B C D → dist C D = dist A B ∧ dist D A = dist B C) ∧
    ¬ ∀ A B C D A' B' C' D' : ℂ, Par A B C D → Par A' B' C' D' → 0 < kriz (B - A) (D - A) →
      0 < kriz (B' - A') (D' - A') → dist A B = dist A' B' → dist B C = dist B' C' →
      Skladna A B C D A' B' C' D' := by
  refine ⟨fun A B C D A' B' C' D' h h' => (doloci_pravokotnik A B C D A' B' C' D' h h').2.2,
    fun A B C D A' B' C' D' h h' => (doloci_romb A B C D A' B' C' D' h h').2, fun A B C D h => par_str h, fun H => ?_⟩
  obtain ⟨p1, p2, p3, p4, p5, p6⟩ := par_dva
  exact p6 (H _ _ _ _ _ _ _ _ p1.1 p2 (by norm_num [kriz]) (by norm_num [kriz]) rfl (by rw [p4, p5]))

/-- Predpostavke v `kviz1_dva` se dajo izpolniti (kvadrat s stranico 4 in njegov premik za 1). -/
example := kviz1_dva.1 _ _ _ _ _ _ _ _ ((kvad_z 0).1) ((kvad_z 1).1)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)

/-- Preveri se 1 (razlaga): pri danih a, b, α je trikotnik ABD po sks določen; za četrto oglišče velja |CD| = a in |BC| = b
in ves paralelogram je določen (3 podatki).
trditev: MAT-OS-7/konstrukcije-stirikotnikov#kviz1-trije
besedilo: »Npr. $a$, $b$ in $\alpha$: pomožni trikotnik $ABD$ po sks, nato $C$ iz lokov $|CD| = a$, $|BC| = b$.« -/
theorem kviz1_trije {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (A B C D A' B' C' D' : V)
    (h : Par A B C D) (h' : Par A' B' C' D') (h1 : dist A B = dist A' B') (h2 : dist B C = dist B' C')
    (hα : ∠ D A B = ∠ D' A' B') : Congruent ![D, A, B] ![D', A', B'] ∧ (dist C D = dist A B ∧ dist B C = dist D A) ∧
    Skladna A B C D A' B' C' D' :=
  ⟨EuclideanGeometry.side_angle_side hα (by rw [(par_str h).2, h2, (par_str h').2]) h1,
    ⟨(par_str h).1, (par_str h).2.symm⟩, (doloci_paralelogram A B C D A' B' C' D' h h').2 h1 h2 hα⟩

/-- Predpostavke `kviz1_trije` se dajo izpolniti (paralelogram 0, 5, 6 + i, 1 + i in njegov premik za 1). -/
example := kviz1_trije (0:ℂ) 5 (6 + I) (1 + I) 1 6 (7 + I) (2 + I) (by unfold Par; ring) (by unfold Par; ring)
  (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num) (by rw [Complex.dist_eq_re_im, Complex.dist_eq_re_im]; norm_num)
  (by unfold EuclideanGeometry.angle; congr 1 <;> (simp only [vsub_eq_sub]; ring))

/-- Preveri se 5 (zgled v ℂ, A = 0, B = 4, a = 4, e = 5): C = 4 + 3i leži na pravokotnici na AB v B in je
od A oddaljen 5; napačno: točka 5i (5 cm na pravokotnico v A) je od A oddaljena 5, a ni C; točka 4 + 5i
(5 cm na pravokotnico v B) je od A oddaljena √41 ≠ 5.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#kviz5
besedilo: »$C$ leži na pravokotnici v $B$ (pravi kot) in je od $A$ oddaljen $e = 5\,\text{cm}$, zato je presečišče loka in pravokotnice.« -/
theorem kviz5 :
    ⟪(4 : ℂ) - 0, (4 + 3 * I) - 4⟫_ℝ = 0 ∧ ‖(4 + 3 * I : ℂ) - 0‖ = 5 ∧
      ⟪(4 : ℂ) - 0, 5 * I - 0⟫_ℝ = 0 ∧ ‖(5 * I : ℂ) - 0‖ = 5 ∧ (5 * I : ℂ) ≠ 4 + 3 * I ∧
      ⟪(4 : ℂ) - 0, (4 + 5 * I) - 4⟫_ℝ = 0 ∧ ‖(4 + 5 * I : ℂ) - 0‖ = √41 ∧ √41 ≠ 5 := by
  refine ⟨by simp [Complex.inner], ?_, by simp [Complex.inner], by simp, ?_, by simp [Complex.inner], ?_, ?_⟩
  · rw [Complex.norm_eq_sqrt_sq_add_sq]; apply koren _ _ (by norm_num); simp; norm_num
  · intro h
    have := congrArg Complex.re h
    simp at this
  · rw [Complex.norm_eq_sqrt_sq_add_sq]; congr 1; simp; norm_num
  · intro h
    have := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 41)
    rw [h] at this
    norm_num at this

/-- Preveri se 4 in Pogoste napake 4: trapez a = 8, c = 5, b = 4, d = 3: pomožni trikotnik ima stranice
a − c = 3, 4, 3 (obstaja: 3 + 3 > 4); napačni sta 8 (cela osnovnica) in 13 = 8 + 5.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#kviz4
besedilo: »$a - c = 8\,\text{cm} - 5\,\text{cm} = 3\,\text{cm}$, ostali stranici sta kraka $b = 4\,\text{cm}$ in $d = 3\,\text{cm}$.« -/
theorem kviz4 : (8 : ℝ) - 5 = 3 ∧ (3 : ℝ) + 3 > 4 ∧ (8 : ℝ) ≠ 3 ∧ (8 : ℝ) + 5 = 13 ∧ (13 : ℝ) ≠ 3 := by
  norm_num

/-- Bolj natančno: štetje podatkov 3 + 2 = 5; paralelogram 5 − 2 = 3; romb 5 − 3 = 2; pravokotnik
5 − 3 = 2; kvadrat 5 − 4 = 1.
trditev: MAT-OS-7/konstrukcije-stirikotnikov#stetje
besedilo: »Pri paralelogramu sta to $c = a$ in $d = b$, zato $5 - 2 = 3$.« -/
theorem stetje : (3 : ℕ) + 2 = 5 ∧ (5 : ℕ) - 2 = 3 ∧ (5 : ℕ) - 3 = 2 ∧ (5 : ℕ) - 4 = 1 := by decide

end Evklid.Lekcije.MAT_OS_7.KonstrukcijeStirikotnikov
