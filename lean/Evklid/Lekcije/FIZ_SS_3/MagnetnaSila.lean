/-
vir: content/lessons/FIZ-SS-3/magnetna-sila.md
sha256: 93a98c662d436d7610313f87e0535d3858283d34944d90f5590fb144eeb8ae79
Model: količine so realna števila v osnovnih enotah SI (A, m, T, N, kg, s, A s, V); cm, g, mA so faktorji `cm`, `gram`,
`mA`, stopinje `st x` = x·π/180. Smeri in velikosti: vektorji so v ℝ³ (`Fin 3 → ℝ`), dolžina `norma`, kot med
vektorjema `Kot a b α` (0 ≤ α ≤ π in a·b = |a||b| cos α). Zakon narave je vzet kot definicija: sila na žico
I·(l × B) (`silaZice`), na naboj q·(v × B) (`silaNaboja`); iz njega sledita velikosti `FZ` = I l B sin α in
`FN` = e v B sin α (izreka `velikost_sile_na_zico`, `velikost_sile_na_naboj`). Gibanje je določeno z odvodi in
2. Newtonovim zakonom, kroženje s centripetalno silo m v²/r. Tuljava je v koordinatah: os z, polje vzdolž x.
Pri zaokroženih vrednostih so dokazane meje, ki ustrezajo zapisanim mestom.
Ni v Leanu: da zakon velja (poskusi z žico v polju; vektorski obrazec v »Bolj natančno« je sam zakon); pravilo desne
roke kot kretnja in slike »v zaslon/iz zaslona«; vijačnica kot tir (dokazano: vzdolžna komponenta hitrosti ostane
enaka); da je masa elektrona približno 1800-krat manjša (podatek; dokazano sorazmerje r z m); vlogi komutatorja in
ciklotrona, obstanek tuljave v legi α = 0; analogija s kladivom in drsalcem, simulacija, zgodbe.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.MagnetnaSila

open Real Matrix

/-! ## Enote, vektorji, zakon -/

/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 0.01
/-- Gram v kilogramih. -/
noncomputable def gram : ℝ := 0.001
/-- Miliamper v amperih. -/
noncomputable def mA : ℝ := 0.001
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

/-- Dolžina vektorja. -/
noncomputable def norma (a : Fin 3 → ℝ) : ℝ := √(a ⬝ᵥ a)

/-- α je kot med vektorjema a in b (med 0 in 180°). -/
def Kot (a b : Fin 3 → ℝ) (α : ℝ) : Prop := 0 ≤ α ∧ α ≤ π ∧ a ⬝ᵥ b = norma a * norma b * cos α

/-- Magnetna sila na raven kos žice l (v smeri toka I) v polju B: F = I·(l × B). -/
noncomputable def silaZice (I : ℝ) (l B : Fin 3 → ℝ) : Fin 3 → ℝ := I • (l ⨯₃ B)

/-- Magnetna sila na naboj q s hitrostjo v v polju B: F = q·(v × B). -/
noncomputable def silaNaboja (q : ℝ) (v B : Fin 3 → ℝ) : Fin 3 → ℝ := q • (v ⨯₃ B)

/-- Velikost sile na žico, I l B sin α. -/
noncomputable def FZ (I l B α : ℝ) : ℝ := I * l * B * sin α

/-- Velikost sile na naboj, e v B sin α. -/
noncomputable def FN (e v B α : ℝ) : ℝ := e * v * B * sin α

/-- pomozno -/
theorem st30 : st 30 = π / 6 := by unfold st; ring
/-- pomozno -/
theorem st90 : st 90 = π / 2 := by unfold st; ring
/-- pomozno -/
theorem st60 : st 60 = π / 3 := by unfold st; ring
/-- pomozno -/
theorem sin30 : sin (st 30) = 0.5 := by rw [st30, sin_pi_div_six]; norm_num
/-- pomozno -/
theorem sin90 : sin (st 90) = 1 := by rw [st90, sin_pi_div_two]
/-- pomozno -/
theorem dot3 (a b : Fin 3 → ℝ) : a ⬝ᵥ b = a 0 * b 0 + a 1 * b 1 + a 2 * b 2 := by
  simp [dotProduct, Fin.sum_univ_three]
/-- pomozno -/
theorem dot_nn (a : Fin 3 → ℝ) : 0 ≤ a ⬝ᵥ a := by
  rw [dot3]; nlinarith [mul_self_nonneg (a 0), mul_self_nonneg (a 1), mul_self_nonneg (a 2)]
/-- pomozno -/
theorem norma_nn (a : Fin 3 → ℝ) : 0 ≤ norma a := Real.sqrt_nonneg _
/-- pomozno -/
theorem norma_sq (a : Fin 3 → ℝ) : norma a ^ 2 = a ⬝ᵥ a := Real.sq_sqrt (dot_nn a)
/-- pomozno -/
theorem norma_smul (c : ℝ) (a : Fin 3 → ℝ) : norma (c • a) = |c| * norma a := by
  unfold norma
  rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← sq,
    Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq_eq_abs]

/-- Bolj natančno: velikost vektorskega produkta je |a||b| sin α, smer je pravokotna na oba vektorja, pri
negativnem naboju se sila obrne.
trditev: FIZ-SS-3/magnetna-sila#vektorski-produkt
besedilo: »Velikost vektorskega produkta je $|\vec a||\vec b|\sin\alpha$, smer pa je pravokotna na oba vektorja po pravilu desnega vijaka. Od tod $\sin\alpha$ in obrat sile pri negativnem $q$.« -/
theorem vektorski_produkt (a b : Fin 3 → ℝ) (α : ℝ) (h : Kot a b α) :
    norma (a ⨯₃ b) = norma a * norma b * sin α ∧ a ⬝ᵥ (a ⨯₃ b) = 0 ∧ b ⬝ᵥ (a ⨯₃ b) = 0 ∧
      ∀ q, silaNaboja (-q) a b = -silaNaboja q a b := by
  obtain ⟨h0, hp, hd⟩ := h
  refine ⟨?_, dot_self_cross a b, dot_cross_self a b, fun q => by simp [silaNaboja]⟩
  have hs := sin_nonneg_of_nonneg_of_le_pi h0 hp
  have hsq : (a ⨯₃ b) ⬝ᵥ (a ⨯₃ b) = (norma a * norma b * sin α) ^ 2 := by
    rw [cross_dot_cross, dotProduct_comm b a, hd, ← norma_sq a, ← norma_sq b]
    have := sin_sq_add_cos_sq α
    linear_combination (norma a ^ 2 * norma b ^ 2) * (-this)
  rw [norma, hsq]
  exact Real.sqrt_sq (mul_nonneg (mul_nonneg (norma_nn a) (norma_nn b)) hs)

/-- Vektorja ![x,0,0] in ![0,y,0] oklepata pravi kot.
pomozno -/
theorem kot_pravi (x y : ℝ) : Kot ![x, 0, 0] ![0, y, 0] (π / 2) :=
  ⟨by positivity, by linarith [pi_pos], by simp⟩

example := vektorski_produkt (![2, 0, 0]) (![0, 3, 0]) (π / 2) (kot_pravi 2 3)

/-! ## Razlaga 1 in 2: žica -/

/-- Razlaga 1: kos žice 3 cm s tokom 2 A pravokotno v polju 0,5 T.
trditev: FIZ-SS-3/magnetna-sila#avtomobilcek
besedilo: »$$F = I\, l\, B = 2\,\mathrm{A} \cdot 0{,}03\,\mathrm{m} \cdot 0{,}5\,\mathrm{T} = 0{,}03\,\mathrm{N}$$« -/
theorem avtomobilcek :
    FZ 2 (3 * cm) 0.5 (st 90) = 2 * 0.03 * 0.5 ∧ (2 * 0.03 * 0.5 : ℝ) = 0.03 := by
  rw [FZ, sin90, cm]; norm_num

/-- Razlaga 1: pomen tesle; pri 1 m, 1 A in pravem kotu je sila 1 N natanko pri polju 1 T.
trditev: FIZ-SS-3/magnetna-sila#pomen-tesle
besedilo: »Iz tega dobimo tudi pomen tesle: $1\,\mathrm{T} = 1\,\dfrac{\mathrm{N}}{\mathrm{A\,m}}$. V polju $1\,\mathrm{T}$ deluje na $1\,\mathrm{m}$ žice s tokom $1\,\mathrm{A}$, ki je pravokotna na polje, sila $1\,\mathrm{N}$.« -/
theorem pomen_tesle (B : ℝ) : FZ 1 1 B (st 90) = 1 ↔ B = 1 / (1 * 1) := by
  rw [FZ, sin90]; norm_num

/-- Povzetek: B = F/(I l), zato je enota polja N/(A m) (v osnovnih enotah 1 = 1/(1·1)).
trditev: FIZ-SS-3/magnetna-sila#tesla-povzetek
besedilo: »$1\,\mathrm{T} = 1\,\mathrm{N/(A\,m)}$.« -/
theorem tesla_povzetek (I l B F : ℝ) (hI : I ≠ 0) (hl : l ≠ 0) :
    (FZ I l B (st 90) = F ↔ B = F / (I * l)) ∧ (1 : ℝ) = 1 / (1 * 1) := by
  rw [FZ, sin90]
  exact ⟨by rw [eq_div_iff (mul_ne_zero hI hl)]; constructor <;> intro h <;> linarith, by norm_num⟩

example := tesla_povzetek 2 0.03 0.5 0.03 (by norm_num) (by norm_num)

/-- Razlaga 2: velikost sile na žico iz zakona F = I·(l × B): I l B sin α; to je I·B krat del dolžine l sin α.
trditev: FIZ-SS-3/magnetna-sila#sila-na-zico
besedilo: »$$F = I\, l\, B\, \sin\alpha$$« -/
theorem velikost_sile_na_zico (I : ℝ) (l B : Fin 3 → ℝ) (α : ℝ) (hI : 0 ≤ I) (h : Kot l B α) :
    norma (silaZice I l B) = FZ I (norma l) (norma B) α ∧
      FZ I (norma l) (norma B) α = I * (norma l * sin α) * norma B := by
  constructor
  · rw [silaZice, norma_smul, (vektorski_produkt l B α h).1, abs_of_nonneg hI, FZ]; ring
  · rw [FZ]; ring

example := velikost_sile_na_zico 2 (![0.03, 0, 0]) (![0, 0.5, 0]) (π / 2) (by norm_num) (kot_pravi 0.03 0.5)

/-- Razlaga 2: sila pri 30° na našo žico je 0,015 N.
trditev: FIZ-SS-3/magnetna-sila#tabela-30
besedilo: »| $30^\circ$ | $0{,}5$ | $0{,}015\,\mathrm{N}$ |« -/
theorem tabela_30 : sin (st 30) = 0.5 ∧ FZ 2 (3 * cm) 0.5 (st 30) = 0.015 := by
  rw [FZ, sin30, cm]; norm_num

/-- Razlaga 2 (premisli): pri 150° je sila enaka kot pri 30°; pri 0° in 180° je nič.
trditev: FIZ-SS-3/magnetna-sila#kot-150
besedilo: »Enaka, $0{,}015\,\mathrm{N}$. Ker je $\sin 150^\circ = \sin 30^\circ = 0{,}5$, je del dolžine, pravokoten na polje, v obeh legah enako dolg. Ko pa žica leži vzdolž silnic ($0^\circ$ ali $180^\circ$), takega dela ni in sila je nič.« -/
theorem kot_150 :
    FZ 2 (3 * cm) 0.5 (st 150) = 0.015 ∧ FZ 2 (3 * cm) 0.5 (st 30) = 0.015 ∧ sin (st 150) = sin (st 30) ∧
      sin (st 30) = 0.5 ∧ (∀ l : ℝ, l * sin (st 150) = l * sin (st 30)) ∧
      (∀ I l B : ℝ, l * sin (st 0) = 0 ∧ l * sin (st 180) = 0 ∧ FZ I l B (st 0) = 0 ∧ FZ I l B (st 180) = 0) := by
  have h : sin (st 150) = sin (st 30) := by
    rw [← sin_pi_sub]; congr 1; unfold st; ring
  have h0 : sin (st 0) = 0 := by simp [st]
  have h1 : sin (st 180) = 0 := by rw [show st 180 = π by unfold st; ring, sin_pi]
  refine ⟨?_, tabela_30.2, h, sin30, fun l => by rw [h], fun I l B => ?_⟩
  · rw [FZ, h, sin30, cm]; norm_num
  · simp [FZ, h0, h1]

/-! ## Razlaga 4: naboj -/

/-- Razlaga 4: naboj e v času t preleti l, zato je I = e/t, v = l/t in I l = e v; sila na žico je sila na naboj.
trditev: FIZ-SS-3/magnetna-sila#od-zice-do-naboja
besedilo: »**4. Od žice do enega naboja.** Tok v žici so gibajoči se naboji. Če naboj $e$ v času $t$ preleti kos žice dolžine $l$, je $I\, l = \dfrac{e}{t}\, l = e\, v$. V formuli za silo zato $I\, l$ zamenjamo z $e\, v$ in dobimo silo na en naboj, **magnetno (Lorentzovo) silo**:« -/
theorem od_zice_do_naboja (e t l I v B α : ℝ) (hI : I = e / t) (hv : v = l / t) :
    I * l = e / t * l ∧ e / t * l = e * v ∧ FZ I l B α = FN e v B α := by
  subst hI hv
  refine ⟨rfl, by ring, by unfold FZ FN; ring⟩

example := od_zice_do_naboja 6 2 4 3 2 5 1 (by norm_num) (by norm_num)

/-- Razlaga 4: velikost sile na naboj iz zakona F = q·(v × B) za pozitiven naboj e.
trditev: FIZ-SS-3/magnetna-sila#sila-na-naboj
besedilo: »$$F = e\, v\, B\, \sin\alpha$$« -/
theorem velikost_sile_na_naboj (e : ℝ) (v B : Fin 3 → ℝ) (α : ℝ) (he : 0 ≤ e) (h : Kot v B α) :
    norma (silaNaboja e v B) = FN e (norma v) (norma B) α := by
  rw [silaNaboja, norma_smul, (vektorski_produkt v B α h).1, abs_of_nonneg he, FN]; ring

example := velikost_sile_na_naboj 1.6e-19 (![2e6, 0, 0]) (![0, 0.3, 0]) (π / 2) (by norm_num) (kot_pravi 2e6 0.3)

/-- Razlaga 4: na nasprotno nabit delec z isto hitrostjo deluje nasprotno enaka sila.
trditev: FIZ-SS-3/magnetna-sila#sila-na-elektron
besedilo: »Na elektron deluje sila v nasprotno smer.« -/
theorem sila_na_elektron (e : ℝ) (v B : Fin 3 → ℝ) :
    silaNaboja (-e) v B = -silaNaboja e v B ∧ norma (silaNaboja (-e) v B) = norma (silaNaboja e v B) := by
  constructor
  · simp [silaNaboja]
  · rw [silaNaboja, silaNaboja, norma_smul, norma_smul, abs_neg]

/-- Razlaga 4: pri v = 0 je sila nič, ne glede na polje in kot.
trditev: FIZ-SS-3/magnetna-sila#mirujoc-naboj
besedilo: »Iz formule sledi: naboj, ki miruje ($v = 0$), magnetne sile ne čuti.« -/
theorem mirujoc_naboj (e : ℝ) (B : Fin 3 → ℝ) (b α : ℝ) : silaNaboja e 0 B = 0 ∧ FN e 0 b α = 0 := by
  simp [silaNaboja, FN]

/-- Preveri se: pri v = 0 je F = e v B sin α = 0.
trditev: FIZ-SS-3/magnetna-sila#kviz-mirujoc
besedilo: »Pri $v = 0$ je $F = e v B \sin\alpha = 0$. Mirujočega naboja magnetno polje ne potiska.« -/
theorem kviz_mirujoc (e v B α : ℝ) (hv : v = 0) : FN e v B α = 0 := by simp [FN, hv]

example := kviz_mirujoc 1.6e-19 0 0.3 1 rfl

/-! ## Razlaga 5: kroženje -/

/-- 2. Newtonov zakon za naboj v (poljubnem) magnetnem polju: hitrost v ima odvod a in m·a = q·(v × B). -/
def GibanjeVPolju (q m : ℝ) (v a B : ℝ → Fin 3 → ℝ) : Prop :=
  ∀ t, HasDerivAt v (a t) t ∧ m • a t = silaNaboja q (v t) (B t)

/-- pomozno -/
theorem dot_konst (f : ℝ → ℝ) (h : ∀ t, HasDerivAt f 0 t) (t s : ℝ) : f t = f s :=
  is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t s

/-- Iz 2. Newtonovega zakona: v·v se ne spreminja.
pomozno -/
theorem kvadrat_hitrosti (q m : ℝ) (v a B : ℝ → Fin 3 → ℝ) (hm : m ≠ 0) (h : GibanjeVPolju q m v a B) (t s : ℝ) :
    v t ⬝ᵥ v t = v s ⬝ᵥ v s := by
  refine dot_konst (fun t => v t ⬝ᵥ v t) (fun t => ?_) t s
  obtain ⟨hd, hN⟩ := h t
  have hc := hasDerivAt_pi.1 hd
  have h0 : v t ⬝ᵥ (m • a t) = 0 := by rw [hN, silaNaboja, dotProduct_smul, dot_self_cross, smul_zero]
  rw [dotProduct_smul, smul_eq_mul, mul_eq_zero, or_iff_right hm, dot3] at h0
  have h1 := (((hc 0).mul (hc 0)).add ((hc 1).mul (hc 1))).add ((hc 2).mul (hc 2))
  have e1 : (fun t => v t ⬝ᵥ v t) = fun t => v t 0 * v t 0 + v t 1 * v t 1 + v t 2 * v t 2 := by
    funext t; exact dot3 _ _
  rw [e1]
  refine h1.congr_deriv ?_
  linarith

/-- Mirujoč naboj je (trivialna) rešitev.
pomozno -/
theorem mirovanje : GibanjeVPolju 1 1 (fun _ => 0) (fun _ => 0) (fun _ => ![0, 0, 1]) := fun t =>
  ⟨hasDerivAt_const t 0, by simp [silaNaboja]⟩

/-- Kroženje v polju vzdolž z z v = (cos t, −sin t, 0) je rešitev za q = m = B = 1.
pomozno -/
theorem krozenje_resitev : GibanjeVPolju 1 1 (fun t => ![cos t, -sin t, 0]) (fun t => ![-sin t, -cos t, 0])
    (fun _ => ![0, 0, 1]) := fun t => by
  constructor
  · rw [hasDerivAt_pi]
    intro i
    fin_cases i
    · simpa using hasDerivAt_cos t
    · simpa using (hasDerivAt_sin t).fun_neg
    · simpa using hasDerivAt_const t (0 : ℝ)
  · ext i
    fin_cases i <;> simp [silaNaboja, cross_apply]

/-- Razlaga 5: sila je vedno pravokotna na hitrost, zato se velikost hitrosti ne spremeni (2. Newtonov zakon).
trditev: FIZ-SS-3/magnetna-sila#velikost-hitrosti
besedilo: »Sila je vedno pravokotna na hitrost, zato ne more spremeniti njene velikosti, le smer.« -/
theorem velikost_hitrosti (q m : ℝ) (v a B : ℝ → Fin 3 → ℝ) (hm : m ≠ 0) (h : GibanjeVPolju q m v a B) (t s : ℝ) :
    v t ⬝ᵥ silaNaboja q (v t) (B t) = 0 ∧ norma (v t) = norma (v s) := by
  refine ⟨by rw [silaNaboja, dotProduct_smul, dot_self_cross, smul_zero], ?_⟩
  rw [norma, norma, kvadrat_hitrosti q m v a B hm h t s]

example := velikost_hitrosti 1 1 _ _ _ one_ne_zero krozenje_resitev 2 0

/-- Bolj natančno: moč sile je F·v = 0 in kinetična energija m v²/2 ostane enaka.
trditev: FIZ-SS-3/magnetna-sila#moc-sile
besedilo: »Ker je $\vec F \perp \vec v$, je moč sile $P = \vec F \cdot \vec v = 0$. Magnetna sila ne opravlja dela in kinetična energija delca ostane enaka.« -/
theorem moc_sile (q m : ℝ) (v a B : ℝ → Fin 3 → ℝ) (hm : m ≠ 0) (h : GibanjeVPolju q m v a B) (t s : ℝ) :
    silaNaboja q (v t) (B t) ⬝ᵥ v t = 0 ∧ m * norma (v t) ^ 2 / 2 = m * norma (v s) ^ 2 / 2 := by
  obtain ⟨h1, h2⟩ := velikost_hitrosti q m v a B hm h t s
  exact ⟨by rw [dotProduct_comm, h1], by rw [h2]⟩

example := moc_sile 1 1 _ _ _ one_ne_zero krozenje_resitev 2 0

/-- Preveri se: velikost sile e v B sin α, pravokotna na v, ne opravlja dela (moč nič), velikost hitrosti je enaka.
trditev: FIZ-SS-3/magnetna-sila#kviz-pravokotna
besedilo: »$F = e v B \sin\alpha$ in sila je pravokotna na $\vec v$, zato ne opravlja dela: hitrost ostane enaka, spremeni se le smer.« -/
theorem kviz_pravokotna (e m α t s : ℝ) (v a B : ℝ → Fin 3 → ℝ) (he : 0 ≤ e) (hm : m ≠ 0)
    (h : GibanjeVPolju e m v a B) (hk : Kot (v t) (B t) α) :
    norma (silaNaboja e (v t) (B t)) = FN e (norma (v t)) (norma (B t)) α ∧
      silaNaboja e (v t) (B t) ⬝ᵥ v t = 0 ∧ norma (v t) = norma (v s) :=
  ⟨velikost_sile_na_naboj e _ _ α he hk, (moc_sile e m v a B hm h t s).1, (velikost_hitrosti e m v a B hm h t s).2⟩

example := kviz_pravokotna 1 1 (π / 2) 0 1 _ _ _ zero_le_one one_ne_zero krozenje_resitev
  ⟨by positivity, by linarith [pi_pos], by simp⟩

/-- Bolj natančno: komponenta hitrosti vzdolž homogenega polja se ne spremeni.
trditev: FIZ-SS-3/magnetna-sila#komponenta-vzdolz-polja
besedilo: »Če ima hitrost tudi komponento vzdolž $\vec B$, se ta ne spremeni« -/
theorem komponenta_vzdolz_polja (q m : ℝ) (v a : ℝ → Fin 3 → ℝ) (B : Fin 3 → ℝ) (hm : m ≠ 0)
    (h : GibanjeVPolju q m v a (fun _ => B)) (t s : ℝ) : B ⬝ᵥ v t = B ⬝ᵥ v s := by
  refine dot_konst (fun t => B ⬝ᵥ v t) (fun t => ?_) t s
  obtain ⟨hd, hN⟩ := h t
  have hc := hasDerivAt_pi.1 hd
  have h0 : B ⬝ᵥ (m • a t) = 0 := by rw [hN, silaNaboja, dotProduct_smul, dot_cross_self, smul_zero]
  rw [dotProduct_smul, smul_eq_mul, mul_eq_zero, or_iff_right hm, dot3] at h0
  have h1 := (((hc 0).const_mul (B 0)).add ((hc 1).const_mul (B 1))).add ((hc 2).const_mul (B 2))
  have e1 : (fun t => B ⬝ᵥ v t) = fun t => B 0 * v t 0 + B 1 * v t 1 + B 2 * v t 2 := by
    funext t; exact dot3 _ _
  rw [e1]
  exact h1.congr_deriv h0

example := komponenta_vzdolz_polja 1 1 _ _ _ one_ne_zero krozenje_resitev 2 0

/-- Razlaga 5: magnetna sila je centripetalna, e v B = m v²/r, natanko pri r = m v/(e B).
trditev: FIZ-SS-3/magnetna-sila#polmer
besedilo: »$$e\, v\, B = \frac{m\, v^2}{r} \quad\Rightarrow\quad r = \frac{m\, v}{e\, B}$$« -/
theorem polmer (e v B m r : ℝ) (he : 0 < e) (hv : 0 < v) (hB : 0 < B) (hr : 0 < r) :
    e * v * B = m * v ^ 2 / r ↔ r = m * v / (e * B) := by
  rw [eq_div_iff hr.ne', eq_div_iff (mul_pos he hB).ne']
  constructor
  · intro h; exact mul_left_cancel₀ hv.ne' (by linarith)
  · intro h; linear_combination v * h

example := polmer 1 2 3 6 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5: polmer raste s hitrostjo in z maso, pada z gostoto polja.
trditev: FIZ-SS-3/magnetna-sila#vecji-krog
besedilo: »Hitrejši ali težji delec opiše večji krog, močnejše polje ga zavije v manjšega.« -/
theorem vecji_krog (e v v' B B' m m' : ℝ) (he : 0 < e) (hv : 0 < v) (hB : 0 < B) (hm : 0 < m) (h1 : v < v')
    (h2 : m < m') (h3 : B < B') :
    m * v / (e * B) < m * v' / (e * B) ∧ m * v / (e * B) < m' * v / (e * B) ∧
      m * v / (e * B') < m * v / (e * B) := by
  have hB' := hB.trans h3
  refine ⟨?_, ?_, ?_⟩ <;> gcongr

example := vecji_krog 1 2 3 4 5 6 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Razlaga 5 (premisli): pri enako velikem naboju, hitrosti in polju je polmer k-krat manjši, če je masa k-krat
manjša; sila na nasprotni naboj je nasprotna.
trditev: FIZ-SS-3/magnetna-sila#elektron-manjsi-krog
besedilo: »zato je $r = \dfrac{mv}{eB}$ toliko manjši. Ker je negativen, zavije v nasprotno smer kot proton.« -/
theorem elektron_manjsi_krog (e v B M m k : ℝ) (vv BB : Fin 3 → ℝ) (hm : m = M / k) :
    m * v / (e * B) = M * v / (e * B) / k ∧ silaNaboja (-e) vv BB = -silaNaboja e vv BB := by
  subst hm; exact ⟨by ring, by simp [silaNaboja]⟩

example := elektron_manjsi_krog 1 1 1 1836 1 1836 (![1, 0, 0]) (![0, 1, 0]) (by norm_num)

/-- Povzetek: v homogenem polju B pravokotno na ravnino gibanja (2. Newtonov zakon po komponentah: m u' = e w B,
m w' = −e u B) ostane velikost hitrosti v enaka, tir pa leži na krožnici s polmerom m v/(e B).
trditev: FIZ-SS-3/magnetna-sila#krozi
besedilo: »Magnetna sila ne spremeni velikosti hitrosti, le smer; pri pravokotnem vpadu naboj kroži s polmerom $r = \dfrac{m v}{e B}$.« -/
theorem krozi (e m B V : ℝ) (x y u w : ℝ → ℝ) (he : 0 < e) (hm : 0 < m) (hB : 0 < B) (hx : ∀ t, HasDerivAt x (u t) t)
    (hy : ∀ t, HasDerivAt y (w t) t) (hu : ∀ t, HasDerivAt u (e * w t * B / m) t)
    (hw : ∀ t, HasDerivAt w (-(e * u t * B) / m) t) (hV : u 0 ^ 2 + w 0 ^ 2 = V ^ 2) :
    (∀ t, u t ^ 2 + w t ^ 2 = V ^ 2) ∧
      ∃ p q : ℝ, ∀ t, (x t - p) ^ 2 + (y t - q) ^ 2 = (m * V / (e * B)) ^ 2 := by
  have h1 : ∀ t, u t ^ 2 + w t ^ 2 = V ^ 2 := fun t => by
    rw [← hV]
    refine dot_konst (fun t => u t ^ 2 + w t ^ 2) (fun t => ?_) t 0
    refine (((hu t).pow 2).add ((hw t).pow 2)).congr_deriv ?_
    push_cast; ring
  refine ⟨h1, x 0 + m / (e * B) * w 0, y 0 - m / (e * B) * u 0, fun t => ?_⟩
  have h2 : x t + m / (e * B) * w t = x 0 + m / (e * B) * w 0 := by
    refine dot_konst (fun t => x t + m / (e * B) * w t) (fun t => ?_) t 0
    refine ((hx t).add ((hw t).const_mul _)).congr_deriv ?_
    field_simp; ring
  have h3 : y t - m / (e * B) * u t = y 0 - m / (e * B) * u 0 := by
    refine dot_konst (fun t => y t - m / (e * B) * u t) (fun t => ?_) t 0
    refine ((hy t).sub ((hu t).const_mul _)).congr_deriv ?_
    field_simp; ring
  rw [← h2, ← h3, show m * V / (e * B) = m / (e * B) * V by ring, mul_pow, ← h1 t]
  ring

example := krozi 1 1 1 1 sin cos cos (fun t => -sin t) one_pos one_pos one_pos hasDerivAt_sin hasDerivAt_cos
  (fun t => (hasDerivAt_cos t).congr_deriv (by ring)) (fun t => (hasDerivAt_sin t).neg.congr_deriv (by ring))
  (by simp)

/-! ## Razlaga 6: električno polje in masni spektrometer -/

/-- Gibanje po 2. Newtonovem zakonu v homogenem električnem polju E v smeri y: naboj prileti iz izhodišča s
hitrostjo v₀ v smeri x; u, w sta komponenti hitrosti, m u' = 0, m w' = e E. -/
structure ElGibanje (e E m v₀ : ℝ) (x y u w : ℝ → ℝ) : Prop where
  x0 : x 0 = 0
  y0 : y 0 = 0
  u0 : u 0 = v₀
  w0 : w 0 = 0
  hx : ∀ t, HasDerivAt x (u t) t
  hy : ∀ t, HasDerivAt y (w t) t
  hu : ∀ t, HasDerivAt u 0 t
  hw : ∀ t, ∃ a, HasDerivAt w a t ∧ m * a = e * E

/-- Rešitev gibanja: u = v₀, w = a t, x = v₀ t, y = a t²/2 z a = e E/m.
pomozno -/
theorem el_resitev (e E m v₀ : ℝ) (x y u w : ℝ → ℝ) (hm : m ≠ 0) (h : ElGibanje e E m v₀ x y u w) (t : ℝ) :
    u t = v₀ ∧ w t = e * E / m * t ∧ x t = v₀ * t ∧ y t = e * E / m * t ^ 2 / 2 := by
  have hu : ∀ t, u t = v₀ := fun t => by rw [← h.u0]; exact dot_konst u h.hu t 0
  have hw' : ∀ t, HasDerivAt w (e * E / m) t := fun t => by
    obtain ⟨a, ha, hN⟩ := h.hw t
    exact ha.congr_deriv (by rw [eq_div_iff hm]; linarith)
  have hw : ∀ t, w t = e * E / m * t := fun t => by
    have := dot_konst (fun t => w t - e * E / m * t)
      (fun t => ((hw' t).sub ((hasDerivAt_id t).const_mul _)).congr_deriv (by ring)) t 0
    simp only [h.w0, mul_zero, sub_zero] at this; linarith
  refine ⟨hu t, hw t, ?_, ?_⟩
  · have := dot_konst (fun t => x t - v₀ * t)
      (fun t => ((h.hx t).sub ((hasDerivAt_id t).const_mul _)).congr_deriv (by rw [hu]; ring)) t 0
    simp only [h.x0, mul_zero, sub_zero] at this; linarith
  · have := dot_konst (fun t => y t - e * E / m * t ^ 2 / 2)
      (fun t => ((h.hy t).sub (((hasDerivAt_pow 2 t).const_mul (e * E / m)).div_const 2)).congr_deriv
        (by rw [hw]; push_cast; ring)) t 0
    simp only [h.y0, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero, zero_div, sub_zero] at this
    linarith

/-- Zgled gibanja: e = 2, E = 1, m = 1, v₀ = 3.
pomozno -/
theorem el_zgled : ElGibanje 2 1 1 3 (fun t => 3 * t) (fun t => t ^ 2) (fun _ => 3) (fun t => 2 * t) where
  x0 := by simp
  y0 := by simp
  u0 := rfl
  w0 := by simp
  hx t := ((hasDerivAt_id t).const_mul 3).congr_deriv (by ring)
  hy t := (hasDerivAt_pow 2 t).congr_deriv (by push_cast; ring)
  hu t := hasDerivAt_const t 3
  hw t := ⟨2, ((hasDerivAt_id t).const_mul 2).congr_deriv (by ring), by norm_num⟩

/-- Razlaga 6: vzdolž plošč je hitrost stalna v₀ in x = v₀ t.
trditev: FIZ-SS-3/magnetna-sila#vzdolz-plosc
besedilo: »vzdolž plošč enakomerno, $x = v_0 t$;« -/
theorem vzdolz_plosc (e E m v₀ : ℝ) (x y u w : ℝ → ℝ) (hm : m ≠ 0) (h : ElGibanje e E m v₀ x y u w) (t : ℝ) :
    u t = v₀ ∧ x t = v₀ * t :=
  ⟨(el_resitev e E m v₀ x y u w hm h t).1, (el_resitev e E m v₀ x y u w hm h t).2.2.1⟩

example := vzdolz_plosc 2 1 1 3 _ _ _ _ one_ne_zero el_zgled 5

/-- Razlaga 6: v smeri polja je pospešek a = e E/m stalen, zato y = a t²/2.
trditev: FIZ-SS-3/magnetna-sila#v-smeri-polja
besedilo: »v smeri polja enakomerno pospešeno s pospeškom $a = \dfrac{e E}{m}$, zato je $y = \dfrac{a t^2}{2}$.« -/
theorem v_smeri_polja (e E m v₀ a : ℝ) (x y u w : ℝ → ℝ) (hm : m ≠ 0) (h : ElGibanje e E m v₀ x y u w)
    (ha : a = e * E / m) (t : ℝ) : HasDerivAt w a t ∧ y t = a * t ^ 2 / 2 := by
  subst ha
  refine ⟨?_, (el_resitev e E m v₀ x y u w hm h t).2.2.2⟩
  obtain ⟨a, ha, hN⟩ := h.hw t
  exact ha.congr_deriv (by rw [eq_div_iff hm]; linarith)

example := v_smeri_polja 2 1 1 3 2 _ _ _ _ one_ne_zero el_zgled (by norm_num) 5

/-- Povzetek: tir je parabola y = e E/(2 m v₀²)·x² (v₀ ≠ 0, e E ≠ 0: koeficient ni nič).
trditev: FIZ-SS-3/magnetna-sila#parabola
besedilo: »V homogenem električnem polju je tir naboja parabola« -/
theorem parabola (e E m v₀ : ℝ) (x y u w : ℝ → ℝ) (hm : m ≠ 0) (hv : v₀ ≠ 0) (hE : e * E ≠ 0)
    (h : ElGibanje e E m v₀ x y u w) :
    ∃ k : ℝ, k ≠ 0 ∧ k = e * E / (2 * m * v₀ ^ 2) ∧ ∀ t, y t = k * x t ^ 2 := by
  refine ⟨e * E / (2 * m * v₀ ^ 2), by positivity, rfl, fun t => ?_⟩
  obtain ⟨-, -, hx, hy⟩ := el_resitev e E m v₀ x y u w hm h t
  rw [hx, hy]; field_simp

example := parabola 2 1 1 3 _ _ _ _ one_ne_zero (by norm_num) (by norm_num) el_zgled

/-- Preveri se: vzdolž plošč enakomerno, čez polje enakomerno pospešeno; delo e E y je enako spremembi kinetične
energije in velikost hitrosti se s časom veča.
trditev: FIZ-SS-3/magnetna-sila#kviz-parabola
besedilo: »Sila $F = eE$ je stalna in ima smer polja: vzdolž plošč je gibanje enakomerno, čez polje enakomerno pospešeno, kot pri vodoravnem metu. Sila opravlja delo, zato se hitrost veča.« -/
theorem kviz_parabola (e E m v₀ : ℝ) (x y u w : ℝ → ℝ) (hm : 0 < m) (hE : e * E ≠ 0)
    (h : ElGibanje e E m v₀ x y u w) :
    (∀ t, x t = v₀ * t ∧ y t = e * E / m * t ^ 2 / 2 ∧
      e * E * y t = m * (u t ^ 2 + w t ^ 2) / 2 - m * v₀ ^ 2 / 2) ∧
      ∀ s t, 0 ≤ s → s < t → 0 < e * E * y t ∧ √(u s ^ 2 + w s ^ 2) < √(u t ^ 2 + w t ^ 2) := by
  have H := el_resitev e E m v₀ x y u w hm.ne' h
  refine ⟨fun t => ?_, fun s t hs hst => ?_⟩
  · obtain ⟨hu, hw, hx, hy⟩ := H t
    refine ⟨hx, hy, ?_⟩
    rw [hy, hu, hw]; field_simp; ring
  · obtain ⟨hu, hw, hx, hy⟩ := H t
    obtain ⟨hu', hw', -, -⟩ := H s
    have ht : 0 < t := hs.trans_lt hst
    constructor
    · rw [hy, show e * E * (e * E / m * t ^ 2 / 2) = (e * E) ^ 2 * t ^ 2 / (2 * m) by ring]; positivity
    · rw [hu, hu', hw, hw']
      refine Real.sqrt_lt_sqrt (by positivity) ?_
      rw [mul_pow, mul_pow]
      have : 0 < (e * E / m) ^ 2 := by positivity
      have : s ^ 2 < t ^ 2 := by gcongr
      gcongr

example := kviz_parabola 2 1 1 3 _ _ _ _ one_pos (by norm_num) el_zgled

/-- Polmer v masnem spektrometru: iz e U = m v²/2 in r = m v/(e B) sledi r² = 2 m U/(e B²).
pomozno -/
theorem spekter_kvadrat (e U B m v r : ℝ) (he : 0 < e) (hB : 0 < B) (h1 : e * U = m * v ^ 2 / 2)
    (h2 : r = m * v / (e * B)) : r ^ 2 = m * (2 * U / (e * B ^ 2)) := by
  subst h2
  have : m * v ^ 2 = 2 * (e * U) := by linarith
  rw [div_pow, mul_pow, show m ^ 2 * v ^ 2 = m * (m * v ^ 2) by ring, this]
  field_simp

/-- Razlaga 6 (masni spektrometer): pri istih e, U, B ima težji ion večji polmer in zadene dlje (na razdalji 2r).
trditev: FIZ-SS-3/magnetna-sila#spektrometer
besedilo: »Težji ioni opišejo večji polkrog in zadenejo dlje.« -/
theorem spektrometer (e U B m₁ m₂ v₁ v₂ r₁ r₂ : ℝ) (he : 0 < e) (hU : 0 < U) (hB : 0 < B) (hv : 0 < v₂)
    (hm₁ : 0 < m₁) (hm : m₁ < m₂) (h1 : e * U = m₁ * v₁ ^ 2 / 2) (h2 : e * U = m₂ * v₂ ^ 2 / 2)
    (hr1 : r₁ = m₁ * v₁ / (e * B)) (hr2 : r₂ = m₂ * v₂ / (e * B)) : r₁ < r₂ ∧ 2 * r₁ < 2 * r₂ := by
  have hm₂ := hm₁.trans hm
  have hr : 0 < r₂ := by rw [hr2]; positivity
  have : r₁ ^ 2 < r₂ ^ 2 := by
    rw [spekter_kvadrat e U B m₁ v₁ r₁ he hB h1 hr1, spekter_kvadrat e U B m₂ v₂ r₂ he hB h2 hr2]
    exact mul_lt_mul_of_pos_right hm (by positivity)
  have := lt_of_pow_lt_pow_left₀ 2 hr.le this
  exact ⟨this, by linarith⟩

example := spektrometer 1 8 1 1 4 4 2 4 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 7: navor na tuljavo

Os vrtenja je os z, polje B kaže v smeri x. Pravokotnica na ploskev je (cos α, sin α, 0), stranica b ima zato smer
(−sin α, cos α, 0); stranici a sta pri ±(b/2) od osi, tokova v njiju tečeta v nasprotnih smereh. -/

/-- Polje v smeri x. -/
noncomputable def poljeX (B : ℝ) : Fin 3 → ℝ := ![B, 0, 0]
/-- Smer stranice b. -/
noncomputable def smerB (α : ℝ) : Fin 3 → ℝ := ![-sin α, cos α, 0]
/-- Pravokotnica na ploskev tuljave. -/
noncomputable def pravokotnica (α : ℝ) : Fin 3 → ℝ := ![cos α, sin α, 0]
/-- Sila na N odsekov stranice a s tokom v smeri +z oziroma −z. -/
noncomputable def silaA (N I a B : ℝ) : Fin 3 → ℝ := N • silaZice I ![0, 0, a] (poljeX B)
/-- Sila na N odsekov nasprotne stranice a. -/
noncomputable def silaA' (N I a B : ℝ) : Fin 3 → ℝ := N • silaZice I (-![0, 0, a]) (poljeX B)
/-- Navor obeh sil na stranicah a okoli osi: r × F + r' × F'. -/
noncomputable def navorT (N I a b B α : ℝ) : Fin 3 → ℝ :=
  ((b / 2) • smerB α) ⨯₃ silaA N I a B + (-((b / 2) • smerB α)) ⨯₃ silaA' N I a B

/-- Velikost navora na tuljavo, N I S B sin α. -/
noncomputable def MT (N I S B α : ℝ) : ℝ := N * I * S * B * sin α

/-- pomozno -/
theorem norma_osi (i : Fin 3) (c : ℝ) : norma (Pi.single i c) = |c| := by
  rw [norma, ← Real.sqrt_sq_eq_abs]; congr 1
  fin_cases i <;> simp [sq]

/-- pomozno -/
theorem silaA_vr (N I a B : ℝ) :
    silaA N I a B = Pi.single 1 (N * I * a * B) ∧ silaA' N I a B = Pi.single 1 (-(N * I * a * B)) := by
  constructor <;> ext i <;> fin_cases i <;> simp [silaA, silaA', silaZice, poljeX, cross_apply] <;> ring

/-- pomozno -/
theorem navorT_vr (N I a b B α : ℝ) : navorT N I a b B α = Pi.single 2 (-(N * I * (a * b) * B * sin α)) := by
  rw [navorT, (silaA_vr N I a B).1, (silaA_vr N I a B).2]
  ext i; fin_cases i <;> simp [smerB, cross_apply]; ring

/-- Razlaga 7: sili na stranicah a sta nasprotni in veliki N I a B, njuna vsota je nič.
trditev: FIZ-SS-3/magnetna-sila#sili-na-stranici-a
besedilo: »Na stranici $a$ delujeta nasprotni sili $F = N I a B$.« -/
theorem sili_na_stranici_a (N I a B : ℝ) (hN : 0 ≤ N) (hI : 0 ≤ I) (ha : 0 ≤ a) (hB : 0 ≤ B) :
    silaA' N I a B = -silaA N I a B ∧ norma (silaA N I a B) = N * I * a * B ∧
      norma (silaA' N I a B) = N * I * a * B ∧ silaA N I a B + silaA' N I a B = 0 := by
  have h : 0 ≤ N * I * a * B := by positivity
  obtain ⟨h1, h2⟩ := silaA_vr N I a B
  rw [h1, h2, norma_osi, norma_osi, abs_neg, abs_of_nonneg h]
  refine ⟨by rw [Pi.single_neg], rfl, rfl, by rw [Pi.single_neg, add_neg_cancel]⟩

example := sili_na_stranici_a 50 0.6 0.04 0.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 7: sili na stranicah b kažeta vzdolž osi (z) in se izničita.
trditev: FIZ-SS-3/magnetna-sila#sili-na-stranici-b
besedilo: »Sili na stranici $b$ kažeta vzdolž osi in se izničita.« -/
theorem sili_na_stranici_b (N I b B α : ℝ) :
    ∃ c : ℝ, N • silaZice I (b • smerB α) (poljeX B) = Pi.single 2 c ∧
      N • silaZice I (-(b • smerB α)) (poljeX B) = Pi.single 2 (-c) ∧
      N • silaZice I (b • smerB α) (poljeX B) + N • silaZice I (-(b • smerB α)) (poljeX B) = 0 := by
  refine ⟨-(N * (I * (b * cos α * B))), ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;>
    simp [silaZice, smerB, poljeX, cross_apply]

/-- Razlaga 7: α je kot med poljem in pravokotnico na ploskev, S = a b; velikost navora para sil F = N I a B je
M = F·b sin α = N I S B sin α.
trditev: FIZ-SS-3/magnetna-sila#navor
besedilo: »Ročica para sil je $b \sin\alpha$« -/
theorem navor (N I a b B α S F : ℝ) (hN : 0 ≤ N) (hI : 0 ≤ I) (ha : 0 ≤ a) (hb : 0 ≤ b) (hB : 0 ≤ B) (h0 : 0 ≤ α)
    (hp : α ≤ π) (hS : S = a * b) (hF : F = N * I * a * B) :
    Kot (poljeX B) (pravokotnica α) α ∧ smerB α ⬝ᵥ pravokotnica α = 0 ∧
      norma (navorT N I a b B α) = F * (b * sin α) ∧ norma (navorT N I a b B α) = MT N I S B α := by
  have hs := sin_nonneg_of_nonneg_of_le_pi h0 hp
  have h : 0 ≤ N * I * (a * b) * B * sin α := by positivity
  have hn : norma (pravokotnica α) = 1 := by
    rw [norma, dot3, Real.sqrt_eq_one]; simp [pravokotnica]; nlinarith [sin_sq_add_cos_sq α]
  have hB' : norma (poljeX B) = B := by
    rw [norma, dot3, show poljeX B 0 * poljeX B 0 + poljeX B 1 * poljeX B 1 + poljeX B 2 * poljeX B 2 = B ^ 2 by
      simp [poljeX]; ring, Real.sqrt_sq hB]
  subst hS hF
  rw [navorT_vr, norma_osi, abs_neg, abs_of_nonneg h, MT]
  refine ⟨⟨h0, hp, ?_⟩, ?_, by ring, rfl⟩
  · rw [hn, hB', dot3]; simp [poljeX, pravokotnica]
  · rw [dot3]; simp [smerB, pravokotnica]; ring

example := navor 50 0.6 0.04 0.05 0.2 (π / 6) 0.002 0.24 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by positivity) (by linarith [pi_pos]) (by norm_num) (by norm_num)

/-- Povzetek: velikost navora je N I S B sin α z α med poljem in pravokotnico na ploskev.
trditev: FIZ-SS-3/magnetna-sila#navor-povzetek
besedilo: »Navor na tuljavo: $M = N I S B \sin\alpha$, $\alpha$ med poljem in pravokotnico na ploskev.« -/
theorem navor_povzetek (N I a b B α : ℝ) (hN : 0 ≤ N) (hI : 0 ≤ I) (ha : 0 ≤ a) (hb : 0 ≤ b) (hB : 0 ≤ B)
    (h : 0 ≤ α ∧ α ≤ π) :
    Kot (poljeX B) (pravokotnica α) α ∧ norma (navorT N I a b B α) = MT N I (a * b) B α := by
  obtain ⟨h1, -, -, h2⟩ := navor N I a b B α _ _ hN hI ha hb hB h.1 h.2 rfl rfl
  exact ⟨h1, h2⟩

example := navor_povzetek 50 0.6 0.04 0.05 0.2 (π / 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) ⟨by positivity, by linarith [pi_pos]⟩

/-- pomozno -/
theorem sin_manj (α : ℝ) (h0 : 0 ≤ α) (hp : α ≤ π) (h : α ≠ π / 2) : sin α < 1 := by
  refine lt_of_le_of_ne (sin_le_one α) fun h1 => h ?_
  have hc : cos α = 0 := by nlinarith [sin_sq_add_cos_sq α]
  exact injOn_cos ⟨h0, hp⟩ ⟨by positivity, by linarith [pi_pos]⟩ (by rw [hc, cos_pi_div_two])

/-- Razlaga 7: med koti od 0° do 180° je navor največji natanko pri α = 90°.
trditev: FIZ-SS-3/magnetna-sila#najvecji-navor
besedilo: »Navor je največji, ko ploskev tuljave leži vzdolž silnic ($\alpha = 90^\circ$).« -/
theorem najvecji_navor (N I S B α : ℝ) (h : 0 < N * I * S * B) (h0 : 0 ≤ α) (hp : α ≤ π) :
    MT N I S B α ≤ MT N I S B (st 90) ∧ (MT N I S B α = MT N I S B (st 90) ↔ α = st 90) := by
  have e : MT N I S B (st 90) = N * I * S * B := by rw [MT, sin90, mul_one]
  rw [e, MT]
  refine ⟨by nlinarith [sin_le_one α], fun h1 => ?_, fun h1 => by rw [h1, sin90, mul_one]⟩
  by_contra hne
  rw [st90] at hne
  nlinarith [sin_manj α h0 hp hne]

example := najvecji_navor 1 1 1 1 1 (by norm_num) (by norm_num) (by linarith [pi_gt_three])

/-- Razlaga 7: pri α = 0 (ploskev pravokotna na silnice) je navor nič.
trditev: FIZ-SS-3/magnetna-sila#navor-nic
besedilo: »Navor je nič, ko je ploskev pravokotna na silnice ($\alpha = 0^\circ$).« -/
theorem navor_nic (N I S B : ℝ) : MT N I S B (st 0) = 0 := by simp [MT, st]

/-! ## Rešeni primeri -/

/-- Primer 1, 1. korak: 15 cm = 0,15 m.
trditev: FIZ-SS-3/magnetna-sila#primer-1-dolzina
besedilo: »Dolžina v metrih: $l = 0{,}15\,\mathrm{m}$.« -/
theorem primer1_dolzina : 15 * cm = 0.15 := by norm_num [cm]

/-- Primer 1, 2. korak: sinus pravega kota je 1, zato je sila I l B.
trditev: FIZ-SS-3/magnetna-sila#primer-1-kot
besedilo: »Žica je pravokotna na polje, zato je $\sin 90^\circ = 1$.« -/
theorem primer1_kot : sin (st 90) = 1 ∧ ∀ I l B, FZ I l B (st 90) = I * l * B :=
  ⟨sin90, fun I l B => by rw [FZ, sin90, mul_one]⟩

/-- Primer 1, 3. korak: žica 15 cm, 4 A, 0,2 T, pravi kot.
trditev: FIZ-SS-3/magnetna-sila#primer-1-sila
besedilo: »$F = 4\,\mathrm{A} \cdot 0{,}15\,\mathrm{m} \cdot 0{,}2\,\mathrm{T} = 0{,}12\,\mathrm{N}$.« -/
theorem primer1_sila : FZ 4 (15 * cm) 0.2 (st 90) = 4 * 0.15 * 0.2 ∧ (4 * 0.15 * 0.2 : ℝ) = 0.12 := by
  rw [FZ, sin90, cm]; norm_num

/-- Primer 2, 1. korak: sin 30° = 0,5, zato šteje pravokotni del hitrosti v sin 30° = v/2.
trditev: FIZ-SS-3/magnetna-sila#primer-2-sinus
besedilo: »$\sin 30^\circ = 0{,}5$, ker šteje le pravokotni del hitrosti.« -/
theorem primer2_sinus : sin (st 30) = 0.5 ∧ ∀ e v B, FN e v B (st 30) = e * (v * 0.5) * B :=
  ⟨sin30, fun e v B => by rw [FN, sin30]; ring⟩

/-- Primer 2, 2. korak: vstavljeni podatki.
trditev: FIZ-SS-3/magnetna-sila#primer-2-vstavljeno
besedilo: »$F = 1{,}6\cdot10^{-19}\,\mathrm{A\,s} \cdot 2\cdot10^6\,\mathrm{m/s} \cdot 0{,}3\,\mathrm{T} \cdot 0{,}5$.« -/
theorem primer2_vstavljeno : FN 1.6e-19 2e6 0.3 (st 30) = 1.6 * 10 ^ (-19 : ℤ) * (2 * 10 ^ 6) * 0.3 * 0.5 := by
  rw [FN, sin30]; norm_num

/-- Primer 2, 3. korak: števila brez potenc in potenci posebej.
trditev: FIZ-SS-3/magnetna-sila#primer-2-potence
besedilo: »Najprej številke brez potenc: $1{,}6 \cdot 2 \cdot 0{,}3 \cdot 0{,}5 = 0{,}48$; potenci: $10^{-19} \cdot 10^{6} = 10^{-13}$.« -/
theorem primer2_potence :
    (1.6 * 2 * 0.3 * 0.5 : ℝ) = 0.48 ∧ (10 : ℝ) ^ (-19 : ℤ) * 10 ^ 6 = 10 ^ (-13 : ℤ) := by norm_num

/-- Primer 2, 4. korak: rezultat.
trditev: FIZ-SS-3/magnetna-sila#primer-2-sila
besedilo: »$F = 0{,}48\cdot10^{-13}\,\mathrm{N} = 4{,}8\cdot10^{-14}\,\mathrm{N}$.« -/
theorem primer2_sila :
    FN 1.6e-19 2e6 0.3 (st 30) = 0.48 * 10 ^ (-13 : ℤ) ∧
      (0.48 * 10 ^ (-13 : ℤ) : ℝ) = 4.8 * 10 ^ (-14 : ℤ) := by
  rw [FN, sin30]; norm_num

/-- Primer 2, odgovor: sila je pol manjša kot pri pravokotnem vpadu.
trditev: FIZ-SS-3/magnetna-sila#primer-2-odgovor
besedilo: »na proton deluje sila $4{,}8\cdot10^{-14}\,\mathrm{N}$, pol manjša kot pri pravokotnem vpadu.« -/
theorem primer2_odgovor :
    FN 1.6e-19 2e6 0.3 (st 30) = 4.8 * 10 ^ (-14 : ℤ) ∧
      ∀ e v B, FN e v B (st 30) = FN e v B (st 90) / 2 := by
  refine ⟨by rw [FN, sin30]; norm_num, fun e v B => by rw [FN, FN, sin30, sin90]; ring⟩

/-- Primer 3: iz F = e v B in F = m v²/r sledi r = m v/(e B).
trditev: FIZ-SS-3/magnetna-sila#primer-3-formula
besedilo: »$F = e\, v\, B$ in $F = \dfrac{m\, v^2}{r}$, torej $r = \dfrac{m\, v}{e\, B}$« -/
theorem primer3_formula (F e v B m r : ℝ) (he : 0 < e) (hv : 0 < v) (hB : 0 < B) (hr : 0 < r)
    (h1 : F = e * v * B) (h2 : F = m * v ^ 2 / r) : r = m * v / (e * B) :=
  (polmer e v B m r he hv hB hr).1 (h1.symm.trans h2)

example := primer3_formula 6 1 2 3 6 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Primer 3, 1. korak: sila na proton pri pravokotnem vpadu.
trditev: FIZ-SS-3/magnetna-sila#primer-3-sila
besedilo: »Sila pri pravokotnem vpadu: $F = 1{,}6\cdot10^{-19} \cdot 2\cdot10^6 \cdot 0{,}3\,\mathrm{N} = 9{,}6\cdot10^{-14}\,\mathrm{N}$.« -/
theorem primer3_sila : FN 1.6e-19 2e6 0.3 (st 90) = 9.6 * 10 ^ (-14 : ℤ) := by
  rw [FN, sin90]; norm_num

/-- Primer 3, 2. korak: iz F = m v²/r sledi r = m v²/F (F, r ≠ 0) in obratno.
trditev: FIZ-SS-3/magnetna-sila#primer-3-centripetalna
besedilo: »Ta sila je centripetalna, ker je ves čas pravokotna na hitrost: $r = \dfrac{m v^2}{F}$.« -/
theorem primer3_centripetalna (F m v r : ℝ) (hF : F ≠ 0) (hr : r ≠ 0) :
    F = m * v ^ 2 / r ↔ r = m * v ^ 2 / F := by
  rw [eq_div_iff hr, eq_div_iff hF, mul_comm]

example := primer3_centripetalna 6 6 2 4 (by norm_num) (by norm_num)

/-- Primer 3, 3. korak: polmer iz F = m v²/r je 0,070 m (na tri decimalke).
trditev: FIZ-SS-3/magnetna-sila#primer-3-polmer
besedilo: »$r = \dfrac{1{,}67\cdot10^{-27}\,\mathrm{kg} \cdot (2\cdot10^6\,\mathrm{m/s})^2}{9{,}6\cdot10^{-14}\,\mathrm{N}} \approx 0{,}070\,\mathrm{m}$.« -/
theorem primer3_polmer (r : ℝ) (hr : 0 < r) (h : FN 1.6e-19 2e6 0.3 (st 90) = 1.67e-27 * 2e6 ^ 2 / r) :
    r = 1.67 * 10 ^ (-27 : ℤ) * (2 * 10 ^ 6) ^ 2 / (9.6 * 10 ^ (-14 : ℤ)) ∧ |r - 0.070| < 0.0005 := by
  rw [primer3_sila, primer3_centripetalna _ _ _ _ (by norm_num) hr.ne'] at h
  subst h
  constructor
  · norm_num
  · rw [abs_lt]; constructor <;> norm_num

example := primer3_polmer (1.67e-27 * 2e6 ^ 2 / 9.6e-14) (by norm_num) (by rw [primer3_sila]; norm_num)

/-- Primer 3, 4. korak: pri dvakrat močnejšem polju je sila dvakrat večja, polmer dvakrat manjši; tu 0,035 m.
trditev: FIZ-SS-3/magnetna-sila#primer-3-dvojno-polje
besedilo: »Pri dvakrat močnejšem polju je sila dvakrat večja, zato je $r$ dvakrat manjši: $r' \approx 0{,}035\,\mathrm{m}$.« -/
theorem primer3_dvojno_polje :
    (∀ e v B m : ℝ, FN e v (2 * B) (st 90) = 2 * FN e v B (st 90) ∧
      m * v / (e * (2 * B)) = m * v / (e * B) / 2) ∧
      |1.67e-27 * 2e6 / (1.6e-19 * (2 * 0.3)) - (0.035 : ℝ)| < 0.0005 := by
  refine ⟨fun e v B m => ⟨by unfold FN; ring, by ring⟩, ?_⟩
  rw [abs_lt]; constructor <;> norm_num

/-- Primer 3, odgovor: 9,6·10⁻¹⁴ N, okoli 7 cm, pri 0,6 T okoli 3,5 cm.
trditev: FIZ-SS-3/magnetna-sila#primer-3-odgovor
besedilo: »sila je $9{,}6\cdot10^{-14}\,\mathrm{N}$, proton kroži po krogu s polmerom približno $7\,\mathrm{cm}$; pri $0{,}6\,\mathrm{T}$ le še približno $3{,}5\,\mathrm{cm}$.« -/
theorem primer3_odgovor :
    FN 1.6e-19 2e6 0.3 (st 90) = 9.6 * 10 ^ (-14 : ℤ) ∧
      |1.67e-27 * 2e6 / (1.6e-19 * 0.3) - 7 * cm| < 0.5 * cm ∧
      |1.67e-27 * 2e6 / (1.6e-19 * 0.6) - 3.5 * cm| < 0.05 * cm := by
  refine ⟨primer3_sila, ?_, ?_⟩ <;> rw [abs_lt] <;> unfold cm <;> constructor <;> norm_num

/-- Primer 4: N enako usmerjenih sil I l B se sešteje v N I l B.
trditev: FIZ-SS-3/magnetna-sila#primer-4-formula
besedilo: »$F_\mathrm{s} = N\, I\, l\, B$« -/
theorem primer4_formula (N : ℕ) (I l B : ℝ) : ∑ _i : Fin N, FZ I l B (st 90) = N * I * l * B := by
  simp only [FZ, sin90, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring

/-- Primer 4, 1. korak: 3 cm = 0,03 m.
trditev: FIZ-SS-3/magnetna-sila#primer-4-dolzina
besedilo: »Dolžina: $l = 0{,}03\,\mathrm{m}$.« -/
theorem primer4_dolzina : 3 * cm = 0.03 := by norm_num [cm]

/-- Primer 4, 2. korak: sila na en odsek.
trditev: FIZ-SS-3/magnetna-sila#primer-4-odsek
besedilo: »Sila na en odsek: $F_1 = 10\,\mathrm{A} \cdot 0{,}03\,\mathrm{m} \cdot 0{,}8\,\mathrm{T} = 0{,}24\,\mathrm{N}$.« -/
theorem primer4_odsek : FZ 10 (3 * cm) 0.8 (st 90) = 10 * 0.03 * 0.8 ∧ (10 * 0.03 * 0.8 : ℝ) = 0.24 := by
  rw [FZ, sin90, cm]; norm_num

/-- Primer 4: vseh 40 odsekov da 40·0,24 N = 9,6 N; ena žica da približno četrt newtona.
trditev: FIZ-SS-3/magnetna-sila#primer-4-skupaj
besedilo: »$F_\mathrm{s} = 9{,}6\,\mathrm{N}$. Ena žica da le četrt newtona« -/
theorem primer4_skupaj :
    ∑ _i : Fin 40, FZ 10 (3 * cm) 0.8 (st 90) = 9.6 ∧ |FZ 10 (3 * cm) 0.8 (st 90) - 1 / 4| ≤ 0.01 := by
  rw [primer4_formula, primer4_odsek.1, abs_le, cm]; norm_num

/-- Primer 5: velikost navora tuljave s ploščino S = a b.
trditev: FIZ-SS-3/magnetna-sila#primer-5-formula
besedilo: »$M = N I S B \sin\alpha$, $S = a b$« -/
theorem primer5_formula (N I a b B α S : ℝ) (hN : 0 ≤ N) (hI : 0 ≤ I) (ha : 0 ≤ a) (hb : 0 ≤ b) (hB : 0 ≤ B)
    (h : 0 ≤ α ∧ α ≤ π) (hS : S = a * b) : norma (navorT N I a b B α) = N * I * S * B * sin α := by
  rw [hS]; exact (navor_povzetek N I a b B α hN hI ha hb hB h).2

example := primer5_formula 50 0.6 0.04 0.05 0.2 (π / 6) 0.002 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) ⟨by positivity, by linarith [pi_pos]⟩ (by norm_num)

/-- Primer 5, 1. korak: ploščina tuljave.
trditev: FIZ-SS-3/magnetna-sila#primer-5-ploscina
besedilo: »$S = a b = 0{,}04 \cdot 0{,}05\,\mathrm{m^2}$, to je $0{,}002\,\mathrm{m^2}$.« -/
theorem primer5_ploscina : 4 * cm * (5 * cm) = 0.04 * 0.05 ∧ (0.04 * 0.05 : ℝ) = 0.002 := by norm_num [cm]

/-- Primer 5, 2. korak: navor pri 30°.
trditev: FIZ-SS-3/magnetna-sila#primer-5-navor
besedilo: »$N I = 50 \cdot 0{,}6\,\mathrm{A} = 30\,\mathrm{A}$, $S B = 4\cdot10^{-4}\,\mathrm{T\,m^2}$, $M = 30 \cdot 4\cdot10^{-4} \cdot 0{,}5\,\mathrm{N\,m}$, to je $0{,}006\,\mathrm{N\,m}$.« -/
theorem primer5_navor :
    (50 * 0.6 : ℝ) = 30 ∧ (0.002 * 0.2 : ℝ) = 4 * 10 ^ (-4 : ℤ) ∧
      MT 50 0.6 (4 * cm * (5 * cm)) 0.2 (st 30) = 30 * (4 * 10 ^ (-4 : ℤ)) * 0.5 ∧
      (30 * (4 * 10 ^ (-4 : ℤ)) * 0.5 : ℝ) = 0.006 := by
  rw [MT, sin30, cm]; norm_num

/-- Primer 5, 3. korak: preverba s silo na stranico a in ročico.
trditev: FIZ-SS-3/magnetna-sila#primer-5-preverba
besedilo: »Preverba s silo na stranico $a$: $F = 30 \cdot 0{,}04 \cdot 0{,}2\,\mathrm{N}$, to je $0{,}24\,\mathrm{N}$, z ročico $b \sin 30^\circ = 0{,}025\,\mathrm{m}$ da $0{,}006\,\mathrm{N\,m}$.« -/
theorem primer5_preverba :
    norma (silaA 50 0.6 (4 * cm) 0.2) = 30 * 0.04 * 0.2 ∧ (30 * 0.04 * 0.2 : ℝ) = 0.24 ∧
      5 * cm * sin (st 30) = 0.025 ∧ (0.24 * 0.025 : ℝ) = 0.006 := by
  rw [(sili_na_stranici_a 50 0.6 (4 * cm) 0.2 (by norm_num) (by norm_num) (by norm_num [cm]) (by norm_num)).2.1,
    sin30, cm]
  norm_num

/-- Primer 5, 4. korak: največji navor (sin α = 1) je dvakratnik navora pri 30°.
trditev: FIZ-SS-3/magnetna-sila#primer-5-najvecji
besedilo: »Pri $\sin\alpha = 1$: $M_\mathrm{max} = 2 M = 0{,}012\,\mathrm{N\,m}$.« -/
theorem primer5_najvecji (α : ℝ) (h : sin α = 1) :
    MT 50 0.6 0.002 0.2 α = 2 * MT 50 0.6 0.002 0.2 (st 30) ∧ MT 50 0.6 0.002 0.2 α = 0.012 := by
  rw [MT, MT, h, sin30]; norm_num

example := primer5_najvecji (st 90) sin90

/-! ## Pogoste napake, povzetek -/

/-- Pogoste napake: pri kotu α ≠ 90° (med 0° in 180°) je sila manjša od I l B, pri vzporedni žici je nič.
trditev: FIZ-SS-3/magnetna-sila#pozabljeni-kot
besedilo: »Pri kotu $\alpha$ je sila manjša, pri vzporedni žici nič.« -/
theorem pozabljeni_kot (I l B α : ℝ) (h : 0 < I * l * B) (h0 : 0 ≤ α) (hp : α ≤ π) (h1 : α ≠ st 90) :
    FZ I l B α < I * l * B ∧ FZ I l B (st 0) = 0 ∧ FZ I l B (st 180) = 0 := by
  rw [st90] at h1
  refine ⟨by rw [FZ]; nlinarith [sin_manj α h0 hp h1], by simp [FZ, st], ?_⟩
  rw [FZ, show st 180 = π by unfold st; ring, sin_pi, mul_zero]

example := pozabljeni_kot 1 1 1 0 (by norm_num) le_rfl pi_pos.le (by rw [st90]; positivity)

/-- Pogoste napake: če polje oklepa s ploskvijo kot φ (njegova komponenta vzdolž pravokotnice je B sin φ, s
pravokotnico pa oklepa α, komponenta B cos α), je α = 90° − φ.
trditev: FIZ-SS-3/magnetna-sila#kot-ploskve
besedilo: »kot ploskve s silnicami odštej od $90^\circ$.« -/
theorem kot_ploskve (B α φ : ℝ) (hB : B ≠ 0) (h : B * cos α = B * sin φ) (h0 : 0 ≤ α) (h1 : α ≤ st 90) (h2 : 0 ≤ φ)
    (h3 : φ ≤ st 90) : α = st 90 - φ := by
  have := pi_pos
  rw [st90] at *
  have h' := mul_left_cancel₀ hB h
  rw [← cos_pi_div_two_sub] at h'
  exact injOn_cos ⟨h0, by linarith⟩ ⟨by linarith, by linarith⟩ h'

example := kot_ploskve 1 (st 60) (st 30) one_ne_zero
  (by rw [st60, sin30, cos_pi_div_three]; norm_num) (by unfold st; positivity)
  (by unfold st; linarith [pi_pos]) (by unfold st; positivity) (by unfold st; linarith [pi_pos])

/-- Povzetek: velikost sile na žico, α je kot med žico in poljem.
trditev: FIZ-SS-3/magnetna-sila#zica-povzetek
besedilo: »Na žico s tokom v magnetnem polju deluje sila $F = I\, l\, B\, \sin\alpha$, kjer je $\alpha$ kot med žico in poljem.« -/
theorem zica_povzetek (I : ℝ) (l B : Fin 3 → ℝ) (α : ℝ) (hI : 0 ≤ I) (h : Kot l B α) :
    norma (silaZice I l B) = I * norma l * norma B * sin α := (velikost_sile_na_zico I l B α hI h).1

example := zica_povzetek 2 (![0.03, 0, 0]) (![0, 0.5, 0]) (π / 2) (by norm_num) (kot_pravi 0.03 0.5)

/-- Povzetek: velikost sile na naboj; na mirujoč naboj sile ni.
trditev: FIZ-SS-3/magnetna-sila#naboj-povzetek
besedilo: »Na naboj, ki se giblje, deluje magnetna (Lorentzova) sila $F = e\, v\, B\, \sin\alpha$; na mirujoč naboj ne deluje.« -/
theorem naboj_povzetek (e : ℝ) (v B : Fin 3 → ℝ) (α : ℝ) (he : 0 ≤ e) (h : Kot v B α) :
    norma (silaNaboja e v B) = e * norma v * norma B * sin α ∧ silaNaboja e 0 B = 0 :=
  ⟨velikost_sile_na_naboj e v B α he h, (mirujoc_naboj e B 0 0).1⟩

example := naboj_povzetek 1.6e-19 (![2e6, 0, 0]) (![0, 0.3, 0]) (π / 2) (by norm_num) (kot_pravi 2e6 0.3)

/-- Bolj natančno: obhodni čas t₀ = 2πr/v pri r = m v/(q B) je 2πm/(q B), neodvisen od hitrosti.
trditev: FIZ-SS-3/magnetna-sila#obhodni-cas
besedilo: »$$t_0 = \frac{2\pi r}{v} = \frac{2\pi m}{q B}$$« -/
theorem obhodni_cas (q m B v r : ℝ) (hv : v ≠ 0) (hr : r = m * v / (q * B)) :
    2 * π * r / v = 2 * π * m / (q * B) := by
  subst hr; field_simp

example := obhodni_cas 1 1 1 2 2 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se: dvakrat večji B da dvakrat manjši r.
trditev: FIZ-SS-3/magnetna-sila#kviz-dvojni-b
besedilo: »$r = \dfrac{mv}{eB}$: dvakrat večji $B$ da dvakrat manjši $r$.« -/
theorem kviz_dvojni_B (e v B m r r' : ℝ) (he : 0 < e) (hv : 0 < v) (hB : 0 < B) (hr : 0 < r) (hr' : 0 < r')
    (h : e * v * B = m * v ^ 2 / r) (h' : e * v * (2 * B) = m * v ^ 2 / r') :
    r = m * v / (e * B) ∧ r' = r / 2 := by
  have h1 := (polmer e v B m r he hv hB hr).1 h
  have h2 := (polmer e v (2 * B) m r' he hv (by positivity) hr').1 h'
  exact ⟨h1, by rw [h2, h1]; ring⟩

example := kviz_dvojni_B 1 2 3 6 4 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Preveri se: brez sin 30° = 0,5 dobiš 0,30 N, kar je sila pri pravokotni žici, ne pri 30°.
trditev: FIZ-SS-3/magnetna-sila#kviz-brez-sinusa
besedilo: »Pozabil si na $\sin 30^\circ = 0{,}5$; tako bi bilo le pri pravokotni žici.« -/
theorem kviz_brez_sinusa :
    sin (st 30) = 0.5 ∧ FZ 3 (40 * cm) 0.25 (st 90) = 0.30 ∧ (3 * 0.4 * 0.25 : ℝ) = 0.30 ∧
      FZ 3 (40 * cm) 0.25 (st 30) ≠ 0.30 := by
  rw [FZ, FZ, sin30, sin90, cm]; norm_num

/-- Preveri se: s cos 30° dobiš približno 0,26 N, kar ni sila.
trditev: FIZ-SS-3/magnetna-sila#kviz-kosinus
besedilo: »Uporabil si $\cos 30^\circ$. V formuli je sinus kota med žico in poljem.« -/
theorem kviz_kosinus :
    |3 * 0.4 * 0.25 * cos (st 30) - 0.26| < 0.005 ∧ 3 * 0.4 * 0.25 * cos (st 30) ≠ FZ 3 0.4 0.25 (st 30) := by
  have h1 : (1.73 : ℝ) < √3 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √3 < 1.74 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [FZ, sin30, st30, cos_pi_div_six, abs_lt]
  refine ⟨⟨by linarith, by linarith⟩, fun h => by linarith⟩

/-- Preveri se: 40 cm = 0,4 m; z l = 40 bi dobil 15 N.
trditev: FIZ-SS-3/magnetna-sila#kviz-centimetri
besedilo: »Dolžino si vstavil v centimetrih. Pretvori: $l = 0{,}4\,\mathrm{m}$.« -/
theorem kviz_centimetri :
    40 * cm = 0.4 ∧ FZ 3 40 0.25 (st 30) = 15 ∧ FZ 3 (40 * cm) 0.25 (st 30) ≠ 15 := by
  rw [FZ, FZ, sin30, cm]; norm_num

/-- Preveri se: žica 40 cm, 3 A, 0,25 T, 30°.
trditev: FIZ-SS-3/magnetna-sila#kviz-zica
besedilo: »$F = 3 \cdot 0{,}4 \cdot 0{,}25 \cdot 0{,}5\,\mathrm{N} = 0{,}15\,\mathrm{N}$.« -/
theorem kviz_zica :
    FZ 3 (40 * cm) 0.25 (st 30) = 3 * 0.4 * 0.25 * 0.5 ∧ (3 * 0.4 * 0.25 * 0.5 : ℝ) = 0.15 := by
  rw [FZ, sin30, cm]; norm_num

/-- Preveri se: brez naboja dobiš v B = 6·10⁵, kar ni sila.
trditev: FIZ-SS-3/magnetna-sila#kviz-brez-naboja
besedilo: »Pozabil si pomnožiti z nabojem $e = 1{,}6\cdot10^{-19}\,\mathrm{A\,s}$.« -/
theorem kviz_brez_naboja :
    (3e6 * 0.2 : ℝ) = 6 * 10 ^ 5 ∧ FN 1.6e-19 3e6 0.2 (st 90) = 1.6 * 10 ^ (-19 : ℤ) * (3e6 * 0.2) ∧
      FN 1.6e-19 3e6 0.2 (st 90) ≠ 6 * 10 ^ 5 := by
  rw [FN, sin90]; norm_num

/-- Preveri se: sila na elektron.
trditev: FIZ-SS-3/magnetna-sila#kviz-elektron
besedilo: »$F = e v B = 1{,}6\cdot10^{-19} \cdot 3\cdot10^6 \cdot 0{,}2\,\mathrm{N} = 9{,}6\cdot10^{-14}\,\mathrm{N}$.« -/
theorem kviz_elektron :
    FN 1.6e-19 3e6 0.2 (st 90) = 1.6 * 10 ^ (-19 : ℤ) * (3 * 10 ^ 6) * 0.2 ∧
      (1.6 * 10 ^ (-19 : ℤ) * (3 * 10 ^ 6) * 0.2 : ℝ) = 9.6 * 10 ^ (-14 : ℤ) := by
  rw [FN, sin90]; norm_num

/-- Preveri se: polmer iz e v B = m v²/r je 0,063 m = 6,3 cm (na desetinko centimetra).
trditev: FIZ-SS-3/magnetna-sila#kviz-polmer
besedilo: »$r = \dfrac{m v}{e B} = \dfrac{1{,}67\cdot10^{-27}\,\mathrm{kg} \cdot 3{,}0\cdot10^6\,\mathrm{m/s}}{1{,}6\cdot10^{-19}\,\mathrm{A\,s} \cdot 0{,}50\,\mathrm{T}} \approx 0{,}063\,\mathrm{m} = 6{,}3\,\mathrm{cm}$.« -/
theorem kviz_polmer (r : ℝ) (hr : 0 < r) (h : 1.6e-19 * 3.0e6 * 0.50 = 1.67e-27 * 3.0e6 ^ 2 / r) :
    r = 1.67 * 10 ^ (-27 : ℤ) * (3.0 * 10 ^ 6) / (1.6 * 10 ^ (-19 : ℤ) * 0.50) ∧ |r - 0.063| < 0.0005 ∧
      0.063 = 6.3 * cm := by
  have h' := (polmer 1.6e-19 3.0e6 0.50 1.67e-27 r (by norm_num) (by norm_num) (by norm_num) hr).1 h
  subst h'
  refine ⟨by norm_num, ?_, by norm_num [cm]⟩
  rw [abs_lt]; constructor <;> norm_num

example := kviz_polmer (1.67e-27 * 3.0e6 / (1.6e-19 * 0.50)) (by norm_num) (by norm_num)

/-- Preveri se: obrnjen ulomek e B/(m v) da približno 16,0, pravi polmer pa ni 16 (cm ali m).
trditev: FIZ-SS-3/magnetna-sila#kviz-obrnjen-ulomek
besedilo: »Ulomek si obrnil: $r = \dfrac{m v}{e B}$.« -/
theorem kviz_obrnjen_ulomek :
    |1.6e-19 * 0.50 / (1.67e-27 * 3.0e6) - (16.0 : ℝ)| < 0.05 ∧
      1.67e-27 * 3.0e6 / (1.6e-19 * 0.50) < 16 * cm := by
  rw [abs_lt, cm]; norm_num

/-- Preveri se: 6,0 g = 0,0060 kg; z grami dobiš 1962.
trditev: FIZ-SS-3/magnetna-sila#kviz-grami
besedilo: »Maso moraš vstaviti v kilogramih: $6{,}0\,\mathrm{g} = 0{,}0060\,\mathrm{kg}$.« -/
theorem kviz_grami : 6.0 * gram = 0.0060 ∧ (6.0 * 9.81 / (0.20 * 0.15) : ℝ) = 1962 := by norm_num [gram]

/-- Preveri se: 20 cm = 0,20 m; s centimetri dobiš približno 0,0196.
trditev: FIZ-SS-3/magnetna-sila#kviz-dolzina-tok
besedilo: »Dolžino moraš vstaviti v metrih: $20\,\mathrm{cm} = 0{,}20\,\mathrm{m}$.« -/
theorem kviz_dolzina_tok :
    20 * cm = 0.20 ∧ |0.0060 * 9.81 / (20 * 0.15) - (0.0196 : ℝ)| < 0.00005 := by
  rw [abs_lt, cm]; norm_num

/-- Preveri se: ravnovesje magnetne sile in teže I l B = m g (l B ≠ 0) da I = m g/(l B), tu 1,96 A.
trditev: FIZ-SS-3/magnetna-sila#kviz-ravnovesje
besedilo: »Ravnovesje: $I l B = m g$, torej $I = \dfrac{m g}{l B} = \dfrac{0{,}0060\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2}}{0{,}20\,\mathrm{m} \cdot 0{,}15\,\mathrm{T}} \approx 1{,}96\,\mathrm{A}$.« -/
theorem kviz_ravnovesje (I : ℝ) (h : FZ I (20 * cm) 0.15 (st 90) = 6.0 * gram * 9.81) :
    (∀ I l B m g : ℝ, l * B ≠ 0 → (I * l * B = m * g ↔ I = m * g / (l * B))) ∧
      I = 0.0060 * 9.81 / (0.20 * 0.15) ∧ |I - 1.96| < 0.005 := by
  rw [FZ, sin90, cm, gram] at h
  have hI : I = 0.0060 * 9.81 / (0.20 * 0.15) := by norm_num at h ⊢; linarith
  refine ⟨fun I l B m g hlB => by rw [eq_div_iff hlB, mul_assoc], hI, ?_⟩
  rw [hI, abs_lt]; norm_num

example := kviz_ravnovesje 1.962 (by rw [FZ, sin90, cm, gram]; norm_num)

/-- Hitrost iona neona: meje.
pomozno -/
theorem neon_meje : 69400 < √(2 * 1.6e-19 * 500 / 3.32e-26) ∧ √(2 * 1.6e-19 * 500 / 3.32e-26) < 69440 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- pomozno -/
theorem hitrost_iz_napetosti (e U m v : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (h : e * U = m * v ^ 2 / 2) :
    v = √(2 * e * U / m) := by
  rw [show 2 * e * U / m = v ^ 2 by rw [mul_assoc, h]; field_simp, Real.sqrt_sq hv]

/-- Preveri se: iz e U = m v²/2 sledi v ≈ 6,94·10⁴ m/s, nato polmer 0,144 m = 14,4 cm.
trditev: FIZ-SS-3/magnetna-sila#kviz-neon
besedilo: »$v = \sqrt{\dfrac{2 e U}{m}} = \sqrt{\dfrac{2 \cdot 1{,}6\cdot10^{-19} \cdot 500}{3{,}32\cdot10^{-26}}}\,\mathrm{m/s} \approx 6{,}94\cdot10^4\,\mathrm{m/s}$, nato $r = \dfrac{m v}{e B} \approx 0{,}144\,\mathrm{m} = 14{,}4\,\mathrm{cm}$.« -/
theorem kviz_neon (v r : ℝ) (hv : 0 ≤ v) (h : 1.6e-19 * 500 = 3.32e-26 * v ^ 2 / 2)
    (hr : r = 3.32e-26 * v / (1.6e-19 * 0.10)) :
    v = √(2 * 1.6e-19 * 500 / 3.32e-26) ∧ |v - 6.94 * 10 ^ 4| < 0.005 * 10 ^ 4 ∧ |r - 0.144| < 0.0005 ∧
      0.144 = 14.4 * cm := by
  have h1 := hitrost_iz_napetosti _ _ _ v (by norm_num) hv h
  obtain ⟨h2, h3⟩ := neon_meje
  rw [← h1] at h2 h3
  refine ⟨h1, by rw [abs_lt]; constructor <;> linarith, ?_, by norm_num [cm]⟩
  have hr' : r = 2.075e-6 * v := by rw [hr]; ring
  rw [hr', abs_lt]; constructor <;> linarith

example := kviz_neon (√(2 * 1.6e-19 * 500 / 3.32e-26)) _ (Real.sqrt_nonneg _)
  (by rw [Real.sq_sqrt (by norm_num)]; norm_num) rfl

/-- Preveri se: 28,8 cm je razdalja 2r do zadetka na zaslonu, ne polmer.
trditev: FIZ-SS-3/magnetna-sila#kviz-razdalja-zadetka
besedilo: »To je razdalja $2r$ od reže do zadetka na zaslonu, ne polmer.« -/
theorem kviz_razdalja_zadetka :
    |2 * (3.32e-26 * √(2 * 1.6e-19 * 500 / 3.32e-26) / (1.6e-19 * 0.10)) - 28.8 * cm| < 0.05 * cm := by
  obtain ⟨h2, h3⟩ := neon_meje
  rw [show ∀ x : ℝ, 2 * (3.32e-26 * x / (1.6e-19 * 0.10)) = 4.15e-6 * x from fun x => by ring, abs_lt, cm]
  constructor <;> linarith

/-- Preveri se: iz e U = m v²/2 je v = √(2eU/m); brez 1/2 dobiš polmer približno 10,2 cm.
trditev: FIZ-SS-3/magnetna-sila#kviz-brez-polovice
besedilo: »Pri hitrosti si pozabil na $\dfrac{1}{2}$: iz $e U = \dfrac{m v^2}{2}$ je $v = \sqrt{\dfrac{2 e U}{m}}$.« -/
theorem kviz_brez_polovice :
    (∀ e U m v : ℝ, 0 < m → 0 ≤ v → e * U = m * v ^ 2 / 2 → v = √(2 * e * U / m)) ∧
      |3.32e-26 * √(1.6e-19 * 500 / 3.32e-26) / (1.6e-19 * 0.10) - 10.2 * cm| < 0.05 * cm := by
  refine ⟨hitrost_iz_napetosti, ?_⟩
  have h2 : (49080 : ℝ) < √(1.6e-19 * 500 / 3.32e-26) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h3 : √(1.6e-19 * 500 / 3.32e-26) < 49100 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [show ∀ x : ℝ, 3.32e-26 * x / (1.6e-19 * 0.10) = 2.075e-6 * x from fun x => by ring, abs_lt, cm]
  constructor <;> linarith

example := kviz_brez_polovice.1 1 2 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se: s sin 30° dobiš 0,60 mN m; pravi kot do pravokotnice je 90° − 30° = 60°, navor pa ni 0,60 mN m.
trditev: FIZ-SS-3/magnetna-sila#kviz-sinus-30
besedilo: »Vzel si $\sin 30^\circ$. Kot $\alpha$ v $M = N I S B \sin\alpha$ je med poljem in pravokotnico na ploskev, tu $60^\circ$.« -/
theorem kviz_sinus_30 :
    MT 200 0.050 ((2.0 * cm) ^ 2) 0.30 (st 30) = 0.60e-3 ∧ st 90 - st 30 = st 60 ∧
      MT 200 0.050 ((2.0 * cm) ^ 2) 0.30 (st 60) ≠ 0.60e-3 := by
  have h1 : (1.73 : ℝ) < √3 := Real.lt_sqrt_of_sq_lt (by norm_num)
  rw [MT, MT, sin30, cm]
  refine ⟨by norm_num, by unfold st; ring, fun h => ?_⟩
  rw [st60, sin_pi_div_three] at h
  norm_num at h; linarith

/-- Preveri se: največji navor je 1,2 mN m (pravokotnica pod 90°), pri 60° je manjši.
trditev: FIZ-SS-3/magnetna-sila#kviz-najvecji-navor
besedilo: »To je največji navor, ko ploskev leži vzdolž silnic. Pri $\alpha = 60^\circ$ je manjši.« -/
theorem kviz_najvecji_navor :
    MT 200 0.050 ((2.0 * cm) ^ 2) 0.30 (st 90) = 1.2e-3 ∧
      MT 200 0.050 ((2.0 * cm) ^ 2) 0.30 (st 60) < 1.2e-3 := by
  have h1 : √3 < 1.74 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [MT, MT, sin90, cm, st60, sin_pi_div_three]
  constructor <;> norm_num; linarith

/-- Preveri se: kvadratna tuljava s stranico 2,0 cm, 200 ovojev, 50 mA, 0,30 T, kot do pravokotnice 60°.
trditev: FIZ-SS-3/magnetna-sila#kviz-tuljava
besedilo: »$S = (0{,}020\,\mathrm{m})^2 = 4{,}0\cdot10^{-4}\,\mathrm{m^2}$, $\alpha = 90^\circ - 30^\circ = 60^\circ$; $M = 200 \cdot 0{,}050\,\mathrm{A} \cdot 4{,}0\cdot10^{-4}\,\mathrm{m^2} \cdot 0{,}30\,\mathrm{T} \cdot \sin 60^\circ \approx 1{,}04\cdot10^{-3}\,\mathrm{N\,m}$.« -/
theorem kviz_tuljava :
    (2.0 * cm) ^ 2 = 4.0 * 10 ^ (-4 : ℤ) ∧ st 90 - st 30 = st 60 ∧ 50 * mA = 0.050 ∧
      |MT 200 (50 * mA) ((2.0 * cm) ^ 2) 0.30 (st 60) - 1.04 * 10 ^ (-3 : ℤ)| < 0.005 * 10 ^ (-3 : ℤ) := by
  have h1 : (1.73 : ℝ) < √3 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √3 < 1.74 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨by norm_num [cm], by unfold st; ring, by norm_num [mA], ?_⟩
  rw [MT, st60, sin_pi_div_three, cm, mA, abs_lt]
  constructor <;> norm_num <;> linarith

end Evklid.Lekcije.FIZ_SS_3.MagnetnaSila
