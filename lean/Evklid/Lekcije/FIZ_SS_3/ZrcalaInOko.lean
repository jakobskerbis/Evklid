/-
vir: content/lessons/FIZ-SS-3/zrcala-in-oko.md
sha256: db3b0446ff15aa707261b5f03b6b98e059c890d1b2f387abd586d8dc122f3ea3
Model: količine so realna števila v metrih oziroma dioptrijah (1/m); kjer lekcija računa v cm ali km, je cm faktor `cm`, km faktor `km`.
Odboj: smer d se na zrcalu z normalo n (dolžine 1) spremeni v d − 2(d·n)n (odbojni zakon, `odboj`). Gorišče krogelnega
zrcala je izpeljano iz tega: lega presečišča odbitega vzporednega žarka z osjo in njena limita za žarke tik ob osi.
Slika (`Slika f a P b y`): os x meri v smer, kamor svetloba po napravi gre (pri leči za njo, pri zrcalu pred njim); na razdalji x = b se
sekata premici vzporednega žarka P − (P/f)x in žarka v teme oziroma skozi središče −(P/a)x, presečišče je na višini y. y > 0 je
pokončna, y < 0 obrnjena slika, b > 0 realna, b < 0 navidezna (sekajo se podaljški). f > 0 zbiralno, f < 0 razpršilno. Ravnina
naprave je tanka (približek žarkov blizu osi). Zaokrožene vrednosti so dokazane z mejami na zapisana mesta;
0,625 → 0,63 je natanko na polovici zadnjega mesta, zato meja z ≤. Zelo oddaljen predmet pomeni 1/a = 0.
Ni v Leanu: da žarki, ki niso blizu osi, dajo neostro sliko, značilni žarki kot fizikalno dejstvo (predpostavka modela), dogovor o
predznakih, zgradba in delovanje očesa, akomodacija z mišico, starovidnost, lomnost roženice in gledanje pod vodo (lomni količniki),
fotoaparat, podatki o Luni in pokrovači, razlaga oznak C/S na maturi, risbe, simulacije, primeri iz vsakdanjega življenja.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.ZrcalaInOko

open Real Filter Topology

/-! ## Osnove -/

/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 0.01
/-- Milimeter v metrih. -/
noncomputable def mm : ℝ := 0.001
/-- Kilometer v metrih. -/
noncomputable def km : ℝ := 1000
/-- Lomnost leče z goriščno razdaljo f (v metrih) v dioptrijah. -/
noncomputable def lomnost (f : ℝ) : ℝ := 1 / f

/-- Odbojni zakon: smer d po odboju na zrcalu z enotsko normalo n. -/
noncomputable def odboj (d n : ℝ × ℝ) : ℝ × ℝ :=
  (d.1 - 2 * (d.1 * n.1 + d.2 * n.2) * n.1, d.2 - 2 * (d.1 * n.1 + d.2 * n.2) * n.2)

/-- Slika predmeta višine P na razdalji a: na razdalji b in višini y se sekata vzporedni žarek (po napravi gre skozi
gorišče) in žarek v teme (skozi središče leče). -/
structure Slika (f a P b y : ℝ) : Prop where
  vzporedni : y = P - P / f * b
  sredinski : y = -(P / a) * b

/-- Slika je natanko tam, kjer velja enačba zrcala oziroma leče, na višini −P·b/a.
pomozno -/
theorem slika_iff (f a P b y : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) :
    Slika f a P b y ↔ b ≠ 0 ∧ 1 / f = 1 / a + 1 / b ∧ y = -(P * (b / a)) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hb : b ≠ 0 := by
      rintro rfl; apply hP; rw [h2] at h1; simpa using h1.symm
    refine ⟨hb, ?_, by rw [h2]; ring⟩
    rw [h2] at h1
    field_simp at h1 ⊢
    linarith
  · rintro ⟨hb, h, h2⟩
    refine ⟨?_, by rw [h2]; ring⟩
    rw [h2]
    have : P / f * b = P * b * (1 / f) := by ring
    rw [this, h]; field_simp; ring

/-- pomozno -/
theorem slika_lin {f a P b y : ℝ} (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) (h : Slika f a P b y) :
    b * (a - f) = a * f ∧ y * (a - f) = -(P * f) := by
  obtain ⟨hb, e, hy⟩ := (slika_iff _ _ _ _ _ hf ha hP).1 h
  have e' : b * (a - f) = a * f := by field_simp at e; linarith
  refine ⟨e', ?_⟩
  rw [hy, show -(P * (b / a)) * (a - f) = -(P / a * (b * (a - f))) by ring, e']; field_simp

/-- Kjer predmet ni v gorišču, slika obstaja.
pomozno -/
theorem slika_obstaja (f a P : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (h : a ≠ f) :
    Slika f a P (a * f / (a - f)) (-(P * f / (a - f))) := by
  have : a - f ≠ 0 := sub_ne_zero.2 h
  constructor <;> field_simp
  ring

/-- Razpršilna naprava (f < 0): slika je vedno navidezna, med napravo in goriščem, pokončna in pomanjšana.
pomozno -/
theorem razprsilna {f a P b y : ℝ} (hf : f < 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    b < 0 ∧ f < b ∧ 0 < y ∧ y < P := by
  obtain ⟨h1, h2⟩ := slika_lin hf.ne ha.ne' hP.ne' h
  have hq : 0 < a - f := by linarith
  have e1 : b = a * f / (a - f) := by rw [eq_div_iff hq.ne']; exact h1
  have e2 : y = P * -f / (a - f) := by rw [eq_div_iff hq.ne']; linarith
  have hf' : 0 < -f := by linarith
  refine ⟨by rw [e1]; exact div_neg_of_neg_of_pos (by nlinarith) hq, ?_, by rw [e2]; positivity, ?_⟩
  · rw [e1, lt_div_iff₀ hq]; nlinarith
  · rw [e2, div_lt_iff₀ hq]; nlinarith

/-- Zbiralna naprava, predmet med goriščem in napravo: slika je navidezna, pokončna in povečana.
pomozno -/
theorem lupa {f a P b y : ℝ} (ha : 0 < a) (haf : a < f) (hP : 0 < P) (h : Slika f a P b y) : b < 0 ∧ P < y := by
  have hf : 0 < f := ha.trans haf
  obtain ⟨h1, h2⟩ := slika_lin hf.ne' ha.ne' hP.ne' h
  have : 0 < a * f := by positivity
  constructor
  · by_contra hh; push Not at hh; nlinarith
  · by_contra hh; push Not at hh; nlinarith

/-! ## Zrcala -/

/-- Razlaga 1: ravno zrcalo x = 0, predmet v (−a, p). Podaljški vseh odbitih žarkov gredo skozi zrcalno točko (a, p), ki leži na
pravokotnici enako daleč za zrcalom; podaljška dveh različnih žarkov se sekata samo tam.
trditev: FIZ-SS-3/zrcala-in-oko#ravno-zrcalo
besedilo: »Sliko točke najdeš tako: iz točke nariši pravokotnico na zrcalo in jo podaljšaj za zrcalo enako daleč. Po odbojnem zakonu se podaljški vseh žarkov, ki se odbijejo v oko, sekajo prav v tej točki.« -/
theorem ravno_zrcalo (a p : ℝ) (ha : 0 < a) :
    (∀ y : ℝ, ((0, y) : ℝ × ℝ) - (1 : ℝ) • odboj (a, y - p) (1, 0) = (a, p)) ∧
      ∀ y y' s s' : ℝ, y ≠ y' → ((0, y) : ℝ × ℝ) - s • odboj (a, y - p) (1, 0) = (0, y') - s' • odboj (a, y' - p) (1, 0) →
        ((0, y) : ℝ × ℝ) - s • odboj (a, y - p) (1, 0) = (a, p) := by
  have e : ∀ y s : ℝ, ((0, y) : ℝ × ℝ) - s • odboj (a, y - p) (1, 0) = (s * a, y - s * (y - p)) := by
    intro y s; ext <;> simp [odboj]; ring
  constructor
  · intro y; rw [e]; ext <;> simp
  · intro y y' s s' hy h
    rw [e, e, Prod.mk.injEq] at h
    have h1 : s = s' := mul_right_cancel₀ ha.ne' h.1
    subst h1
    have h2 : (1 - s) * (y - y') = 0 := by linarith [h.2]
    have h3 : s = 1 := by have := (mul_eq_zero.1 h2).resolve_right (sub_ne_zero.2 hy); linarith
    rw [e, h3]; ext <;> simp

example := (ravno_zrcalo 1 0 one_pos).2 0 1 1 1 (by norm_num) (by ext <;> simp [odboj])

/-- Vbočeno zrcalo s središčem (0, 0) in polmerom r: žarek vzporedno z osjo zadene točko Z = r(cos α, sin α); odbiti žarek seka os na
razdalji r/(2 cos α) od središča, od Z pa je presečišče enako daleč.
pomozno -/
theorem vboceno (r α t : ℝ) (hr : 0 < r) (h0 : 0 < α) (h1 : α < π / 2)
    (h : r * sin α + t * (odboj (1, 0) (cos α, sin α)).2 = 0) :
    t = r / (2 * cos α) ∧ 0 < t ∧ r * cos α + t * (odboj (1, 0) (cos α, sin α)).1 = r / (2 * cos α) := by
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have hs : 0 < sin α := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  simp only [odboj, one_mul, zero_mul, add_zero, zero_sub] at h ⊢
  have e : r = 2 * t * cos α := by
    refine mul_right_cancel₀ hs.ne' ?_
    linarith
  have ht : t = r / (2 * cos α) := by rw [eq_div_iff (by positivity)]; linarith
  refine ⟨ht, by rw [ht]; positivity, ?_⟩
  rw [← ht]; linear_combination cos α * e

/-- Izbočeno zrcalo: seka se podaljšek nazaj (t < 0), na razdalji r/(2 cos α) od središča.
pomozno -/
theorem izboceno (r α t : ℝ) (hr : 0 < r) (h0 : 0 < α) (h1 : α < π / 2)
    (h : r * sin α + t * (odboj (1, 0) (-cos α, sin α)).2 = 0) :
    t < 0 ∧ -(r * cos α) + t * (odboj (1, 0) (-cos α, sin α)).1 = -(r / (2 * cos α)) := by
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have hs : 0 < sin α := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  simp only [odboj, one_mul, zero_mul, add_zero, zero_sub] at h ⊢
  have e : r = -(2 * t * cos α) := by
    refine mul_right_cancel₀ hs.ne' ?_
    linarith
  have ht : t = -(r / (2 * cos α)) := by rw [← neg_eq_iff_eq_neg, eq_div_iff (by positivity)]; linarith
  refine ⟨by rw [ht, neg_lt_zero]; positivity, ?_⟩
  rw [← ht]; linear_combination -cos α * e

/-- pomozno -/
theorem limita (r : ℝ) : Tendsto (fun α => r - r / (2 * cos α)) (𝓝 0) (𝓝 (r / 2)) := by
  have : ContinuousAt (fun α => r - r / (2 * cos α)) 0 := by
    apply ContinuousAt.sub continuousAt_const
    apply ContinuousAt.div continuousAt_const (by fun_prop); simp
  have h := this.tendsto
  simp only [cos_zero, mul_one] at h
  rwa [show r - r / 2 = r / 2 by ring] at h

/-- Razlaga 2: razdalja presečišča od temena (r, 0) je r − r/(2 cos α); za žarke tik ob osi (α → 0) gre proti r/2.
trditev: FIZ-SS-3/zrcala-in-oko#goriscna-razdalja
besedilo: »$$f = \frac{r}{2}$$« -/
theorem goriscna_razdalja (r α t : ℝ) (hr : 0 < r) (h0 : 0 < α) (h1 : α < π / 2)
    (h : r * sin α + t * (odboj (1, 0) (cos α, sin α)).2 = 0) :
    r - (r * cos α + t * (odboj (1, 0) (cos α, sin α)).1) = r - r / (2 * cos α) ∧
      Tendsto (fun α => r - r / (2 * cos α)) (𝓝 0) (𝓝 (r / 2)) :=
  ⟨by rw [(vboceno r α t hr h0 h1 h).2.2], limita r⟩

/-- Presečišče pri α = 60° (r = 2): t = 2.
pomozno -/
theorem zgled_sest : 2 * sin (π / 3) + 2 * (odboj (1, 0) (cos (π / 3), sin (π / 3))).2 = 0 := by
  simp only [odboj, cos_pi_div_three]; ring

example := goriscna_razdalja 2 (π / 3) 2 two_pos (by positivity) (by linarith [pi_pos]) zgled_sest

/-- Razlaga 2: pri izbočenem zrcalu (teme (−r, 0)) se odbiti žarek razhaja: os seka njegov podaljšek (t < 0) za zrcalom, na razdalji od temena, ki
gre za žarke ob osi proti r/2; s predznakom »za zrcalom« je to −r/2.
trditev: FIZ-SS-3/zrcala-in-oko#izboceno-zrcalo
besedilo: »Izbočeno zrcalo vzporedne žarke razprši, kot da bi prihajali iz gorišča za zrcalom; to je **razpršilno zrcalo**. Zato mu pripišemo negativno goriščno razdaljo, $f = -r/2$.« -/
theorem izboceno_zrcalo (r α t : ℝ) (hr : 0 < r) (h0 : 0 < α) (h1 : α < π / 2)
    (h : r * sin α + t * (odboj (1, 0) (-cos α, sin α)).2 = 0) :
    t < 0 ∧ -r - (-(r * cos α) + t * (odboj (1, 0) (-cos α, sin α)).1) = -(r - r / (2 * cos α)) ∧
      Tendsto (fun α => -(r - r / (2 * cos α))) (𝓝 0) (𝓝 (-r / 2)) := by
  have := izboceno r α t hr h0 h1 h
  refine ⟨this.1, by rw [this.2]; ring, ?_⟩
  rw [neg_div]; exact (limita r).neg

example := izboceno_zrcalo 2 (π / 3) (-2) two_pos (by positivity) (by linarith [pi_pos])
  (by simp only [odboj, cos_pi_div_three]; ring)

/-- Razlaga 3 (žlica): predmet bliže od gorišča zbiralnega zrcala: slika je pokončna in povečana.
trditev: FIZ-SS-3/zrcala-in-oko#zlica
besedilo: »ko je oko bližje od gorišča, se obraz obrne pokonci in poveča.« -/
theorem zlica (f a P b y : ℝ) (ha : 0 < a) (haf : a < f) (hP : 0 < P) (h : Slika f a P b y) : 0 < y ∧ P < y :=
  ⟨hP.trans (lupa ha haf hP h).2, (lupa ha haf hP h).2⟩

example := zlica 2 1 0.5 _ _ (by norm_num) (by norm_num) (by norm_num)
  (slika_obstaja 2 1 0.5 (by norm_num) (by norm_num) (by norm_num))

/-- Razlaga (premisli): predmet v gorišču (a = f): odbita žarka sta vzporedna (isti naklon, različni premici), slike ni.
trditev: FIZ-SS-3/zrcala-in-oko#predmet-v-goriscu
besedilo: »zato se ne sekajo nikjer in slike ni« -/
theorem predmet_v_goriscu (f P : ℝ) (hP : P ≠ 0) : ¬∃ b y, Slika f f P b y := by
  rintro ⟨b, y, h1, h2⟩
  apply hP; linarith

example := predmet_v_goriscu 2 1 one_ne_zero

/-- Razlaga 4: slika v izbočenem zrcalu je vedno pomanjšana.
trditev: FIZ-SS-3/zrcala-in-oko#izboceno-pomanjsana
besedilo: »Ker je slika vedno pomanjšana« -/
theorem izboceno_pomanjsana (f a P b y : ℝ) (hf : f < 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : |y| < P := by
  have := razprsilna hf ha hP h
  rw [abs_of_pos this.2.2.1]; exact this.2.2.2

/-- pomozno -/
theorem zgled_razp : Slika (-2) 4 1.5 (4 * -2 / (4 - -2)) (-(1.5 * -2 / (4 - -2))) :=
  slika_obstaja (-2) 4 1.5 (by norm_num) (by norm_num) (by norm_num)

example := izboceno_pomanjsana _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) zgled_razp

/-! ## Enačba zrcala in leče -/

/-- Razlaga 5: enačba zrcala je izpeljana iz presečišča značilnih žarkov.
trditev: FIZ-SS-3/zrcala-in-oko#enacba-zrcala
besedilo: »$$\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$$« -/
theorem enacba_zrcala (f a P b y : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) (h : Slika f a P b y) :
    1 / f = 1 / a + 1 / b := ((slika_iff _ _ _ _ _ hf ha hP).1 h).2.1

/-- Risba s predmetom za C: a = 6, f = 2, P = 1.
pomozno -/
theorem zgled_zbir : Slika 2 6 1 (6 * 2 / (6 - 2)) (-(1 * 2 / (6 - 2))) :=
  slika_obstaja 2 6 1 (by norm_num) (by norm_num) (by norm_num)

example := enacba_zrcala _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) zgled_zbir

/-- Razlaga 5: realna slika (b > 0) je obrnjena, njena višina S = −y pa je v razmerju S/P = b/a.
trditev: FIZ-SS-3/zrcala-in-oko#povecava
besedilo: »$$\frac{S}{P} = \frac{b}{a}$$« -/
theorem povecava (f a P b y S : ℝ) (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b) (h : Slika f a P b y) (hS : S = |y|) :
    S / P = b / a ∧ y < 0 := by
  have e := ((slika_iff _ _ _ _ _ hf ha.ne' hP.ne').1 h).2.2
  have : 0 < P * (b / a) := by positivity
  refine ⟨?_, by rw [e]; linarith⟩
  rw [hS, e, abs_neg, abs_of_pos this]; field_simp

example := povecava _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_zbir rfl

/-- Pri vsaki sliki je |y|/P = |b|/a.
pomozno -/
theorem povecava_abs {f a P b y : ℝ} (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : |y| / P = |b| / a := by
  rw [((slika_iff _ _ _ _ _ hf ha.ne' hP.ne').1 h).2.2, abs_neg, abs_mul, abs_div, abs_of_pos hP, abs_of_pos ha]
  field_simp

/-- Razlaga 5: pri navidezni sliki (b < 0) je slika pokončna, velikost pa |b|/a; na risbi a = 6, f = 2 da b = 3 in S/P = 0,5.
trditev: FIZ-SS-3/zrcala-in-oko#preverba-risbe
besedilo: »Pri navidezni sliki računaš velikost z $|b|$; slika je pokončna. Preveri na risbi s predmetom za $C$: $a = 6$, $f = 2$ da $b = 3$ in $S/P = 0{,}5$.« -/
theorem preverba_risbe (f a P b y : ℝ) (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    (b < 0 → 0 < y ∧ |y| / P = |b| / a) ∧ (a = 6 → f = 2 → b = 3 ∧ |y| / P = 0.5) := by
  have e := ((slika_iff _ _ _ _ _ hf ha.ne' hP.ne').1 h).2.2
  refine ⟨fun hb => ⟨?_, povecava_abs hf ha hP h⟩, ?_⟩
  · rw [e, ← mul_neg, ← neg_div]; have : 0 < -b := by linarith
    positivity
  · rintro rfl rfl
    have hb : b = 3 := by linarith [(slika_lin hf ha.ne' hP.ne' h).1]
    refine ⟨hb, ?_⟩
    rw [povecava_abs hf ha hP h, hb, abs_of_pos] <;> norm_num

example := (preverba_risbe _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) zgled_zbir).2 rfl rfl
example := (preverba_risbe _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) zgled_razp).1 (by norm_num)

/-- Razlaga 6: razpršilna leča: b < 0 za vsak a, slika pokončna in pomanjšana; a = 4, f = −2 da b = −4/3 ≈ −1,33 in S/P = 1/3.
trditev: FIZ-SS-3/zrcala-in-oko#razprsilna-leca
besedilo: »slika je vedno navidezna, pokončna in pomanjšana, saj iz enačbe leče z $f < 0$ izide $b < 0$ za vsak $a$. Na risbi je $a = 4$ in $f = -2$, zato $b \approx -1{,}33$ in $S/P = 1/3$.« -/
theorem razprsilna_leca (f a P b y : ℝ) (hf : f < 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    b < 0 ∧ 0 < y ∧ y < P ∧ (a = 4 → f = -2 → |b - -1.33| < 0.005 ∧ |y| / P = 1 / 3) := by
  have r := razprsilna hf ha hP h
  refine ⟨r.1, r.2.2.1, r.2.2.2, ?_⟩
  rintro rfl rfl
  have hb : b = -(4 / 3) := by linarith [(slika_lin hf.ne ha.ne' hP.ne' h).1]
  refine ⟨by rw [hb, abs_lt]; norm_num, ?_⟩
  rw [povecava_abs hf.ne ha hP h, hb, abs_neg, abs_of_pos] <;> norm_num

example := (razprsilna_leca _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) zgled_razp).2.2.2 rfl rfl

/-- Razlaga 6 (simulacija): slika v razpršilni leči je med goriščem in lečo in ni nikoli obrnjena.
trditev: FIZ-SS-3/zrcala-in-oko#med-goriscem-in-leco
besedilo: »Slika ostane med lečo in goriščem in se nikoli ne obrne.« -/
theorem med_goriscem_in_leco (f a P b y : ℝ) (hf : f < 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    f < b ∧ b < 0 ∧ 0 < y := by
  have r := razprsilna hf ha hP h
  exact ⟨r.2.1, r.1, r.2.2.1⟩

example := med_goriscem_in_leco _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) zgled_razp

/-- Razlaga 7: lomnost je pozitivna natanko pri f > 0 (zbiralna) in negativna natanko pri f < 0 (razpršilna leča).
trditev: FIZ-SS-3/zrcala-in-oko#predznak-lomnosti
besedilo: »Zbiralna leča ima pozitivno lomnost, razpršilna negativno.« -/
theorem predznak_lomnosti (f : ℝ) : (0 < lomnost f ↔ 0 < f) ∧ (lomnost f < 0 ↔ f < 0) := by
  rw [lomnost]; exact ⟨one_div_pos, one_div_neg⟩

/-- Razlaga 7: pri 1/a = 0 je f = b = 0,017 m, lomnost 58,8 dpt, okoli 59 dpt.
trditev: FIZ-SS-3/zrcala-in-oko#oko-dalec
besedilo: »zato ima oko $b = f = 0{,}017\,\mathrm{m}$ in lomnost okoli $59\,\mathrm{dpt}$« -/
theorem oko_dalec (f b : ℝ) (hb : b = 0.017) (h : 1 / f = 0 + 1 / b) : f = b ∧ |lomnost f - 59| < 0.5 := by
  have e : f = b := by rw [zero_add] at h; simpa using h
  refine ⟨e, ?_⟩
  rw [e, hb, lomnost, abs_lt]; norm_num

example := oko_dalec 0.017 0.017 rfl (by norm_num)

/-- Razlaga 7: predmet na 25 cm: 1/f = 62,8 ≈ 63 (na celo).
trditev: FIZ-SS-3/zrcala-in-oko#oko-blizu
besedilo: »$$\frac{1}{f} = \frac{1}{0{,}25\,\mathrm{m}} + \frac{1}{0{,}017\,\mathrm{m}} \approx 63\,\mathrm{m^{-1}}$$« -/
theorem oko_blizu : |(1 / 0.25 + 1 / 0.017 : ℝ) - 63| < 0.5 := by rw [abs_lt]; norm_num

/-- Razlaga 7: razlika lomnosti med gledanjem na 25 cm in v daljavo je 4 dpt.
trditev: FIZ-SS-3/zrcala-in-oko#akomodacija
besedilo: »torej $63\,\mathrm{dpt}$. Akomodacija doda okoli $4\,\mathrm{dpt}$.« -/
theorem akomodacija (f f' : ℝ) (h : 1 / f = 0 + 1 / 0.017) (h' : 1 / f' = 1 / 0.25 + 1 / 0.017) :
    |lomnost f' - 63| < 0.5 ∧ lomnost f' - lomnost f = 4 := by
  rw [lomnost, lomnost, h, h', abs_lt]; norm_num

example := akomodacija 0.017 (1 / (1 / 0.25 + 1 / 0.017)) (by norm_num) (by rw [one_div_one_div])

/-- Razlaga 7: oddaljen predmet (1/a = 0) mora leča preslikati v daljno točko na razdalji d pred očesom (b = −d): lomnost je −1/d < 0.
trditev: FIZ-SS-3/zrcala-in-oko#kratkovidno
besedilo: »Popravi ga **razpršilna** leča ($D < 0$): žarke od oddaljenega predmeta razprši, kot da bi prihajali iz daljne točke.« -/
theorem kratkovidno (f d : ℝ) (hd : 0 < d) (h : 1 / f = 0 + 1 / -d) : lomnost f < 0 ∧ f = -d := by
  have e : f = -d := by rw [zero_add] at h; rw [← one_div_one_div f, h, one_div_one_div]
  refine ⟨?_, e⟩
  rw [(predznak_lomnosti f).2, e]; linarith

example := kratkovidno (-0.4) 0.4 (by norm_num) (by norm_num)

/-- Razlaga 7: predmet na razdalji a, bližji od bližnje točke n, mora leča preslikati v bližnjo točko (b = −n): lomnost 1/a − 1/n > 0.
trditev: FIZ-SS-3/zrcala-in-oko#daljnovidno
besedilo: »Popravi ga **zbiralna** leča ($D > 0$).« -/
theorem daljnovidno (f a n : ℝ) (ha : 0 < a) (hn : a < n) (h : 1 / f = 1 / a + 1 / -n) : 0 < lomnost f ∧ 0 < f := by
  have : 1 / n < 1 / a := one_div_lt_one_div_of_lt ha hn
  have e : 0 < lomnost f := by rw [lomnost, h, one_div_neg_eq_neg_one_div]; linarith
  exact ⟨e, (predznak_lomnosti f).1.1 e⟩

example := daljnovidno (1 / 3) 0.25 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1: Luna -/

/-- Primer 1: višina realne slike je P·b/a; 1/b = 1/f − 1/a.
trditev: FIZ-SS-3/zrcala-in-oko#luna-obrazci
besedilo: »$f = \frac{r}{2}$, $\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$, $S = P \cdot \frac{b}{a}$« -/
theorem luna_obrazci (r f a P b y : ℝ) (hr : 0 < r) (hf : f = r / 2) (ha : 0 < a) (hP : 0 < P) (hb : 0 < b)
    (h : Slika f a P b y) : f = r / 2 ∧ 1 / f = 1 / a + 1 / b ∧ |y| = P * (b / a) := by
  have h0 : f ≠ 0 := by rw [hf]; positivity
  have e := (slika_iff _ _ _ _ _ h0 ha.ne' hP.ne').1 h
  refine ⟨hf, e.2.1, ?_⟩
  rw [e.2.2, abs_neg, abs_of_pos]; positivity

example := luna_obrazci 4 2 6 1 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) zgled_zbir

/-- Primer 1, korak 1: polovica polmera 1,20 m.
trditev: FIZ-SS-3/zrcala-in-oko#luna-gorisce
besedilo: »Goriščna razdalja je polovica polmera: $f = 1{,}20\,\mathrm{m}/2 = 0{,}60\,\mathrm{m}$.« -/
theorem luna_gorisce (f r : ℝ) (hr : r = 1.20) (h : f = r / 2) : f = 1.20 / 2 ∧ f = 0.60 := by
  rw [h, hr]; norm_num

example := luna_gorisce 0.6 1.2 (by norm_num) (by norm_num)

/-- Primer 1, korak 2: 1/a = 2,6·10⁻⁹ (na desetinko), 1/f = 1,67 (na stotinko); slika je od gorišča oddaljena manj kot milijoninko metra.
trditev: FIZ-SS-3/zrcala-in-oko#luna-v-goriscu
besedilo: »Luna je zelo daleč: $1/a \approx 2{,}6 \cdot 10^{-9}\,\mathrm{m^{-1}}$ je zanemarljivo proti $1/f \approx 1{,}67\,\mathrm{m^{-1}}$. Zato je $b \approx f = 0{,}60\,\mathrm{m}$: slika nastane v gorišču.« -/
theorem luna_v_goriscu (b : ℝ) (h : 1 / 0.60 = 1 / (3.844 * 10 ^ 8) + 1 / b) :
    |1 / (3.844 * 10 ^ 8) - 2.6 * 10 ^ (-9 : ℤ)| < (0.05 * 10 ^ (-9 : ℤ) : ℝ) ∧ |(1 / 0.60 : ℝ) - 1.67| < 0.005 ∧
      |b - 0.60| < 0.000001 := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_⟩
  have e : 1 / b = 1 / 0.60 - 1 / (3.844 * 10 ^ 8) := by linarith
  rw [← one_div_one_div b, e, abs_lt]; norm_num

example := luna_v_goriscu (1 / (1 / 0.60 - 1 / (3.844 * 10 ^ 8))) (by rw [one_div_one_div]; ring)

/-- Primer 1, korak 3: S = P·b/a z b = 0,60 m; P in a v kilometrih data isto kot v metrih.
trditev: FIZ-SS-3/zrcala-in-oko#luna-premer-vstavljeno
besedilo: »$$S = \frac{3474 \cdot 0{,}60}{3{,}844 \cdot 10^{5}}\,\mathrm{m}$$« -/
theorem luna_premer_vstavljeno (S : ℝ) (h : S = 3.474 * 10 ^ 6 * (0.60 / (3.844 * 10 ^ 8))) :
    S = 3474 * 0.60 / (3.844 * 10 ^ 5) ∧ (3474 * km) * (0.60 / (3.844 * 10 ^ 5 * km)) = S := by
  rw [h]; norm_num [km]

example := luna_premer_vstavljeno _ rfl

/-- Primer 1, korak 3: premer slike je 5,4·10⁻³ m (na dve mesti).
trditev: FIZ-SS-3/zrcala-in-oko#luna-premer
besedilo: »$$S \approx 5{,}4 \cdot 10^{-3}\,\mathrm{m}$$« -/
theorem luna_premer : |(3474 * 0.60 / (3.844 * 10 ^ 5) : ℝ) - 5.4 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) := by
  rw [abs_lt]; norm_num

/-- Primer 1, odgovor: slika Lune (P in a iz podatkov, f = 0,60 m) je realna (b > 0), obrnjena (y < 0), pri 0,60 m, s premerom 5,4 mm.
trditev: FIZ-SS-3/zrcala-in-oko#luna-odgovor
besedilo: »realna, obrnjena slika Lune nastane $0{,}60\,\mathrm{m}$ pred zrcalom in ima premer okoli $5{,}4\,\mathrm{mm}$.« -/
theorem luna_odgovor (b y : ℝ) (h : Slika 0.60 (3.844 * 10 ^ 8) (3.474 * 10 ^ 6) b y) :
    0 < b ∧ y < 0 ∧ |b - 0.60| < 0.005 ∧ |(|y|) - 5.4 * mm| < 0.05 * mm := by
  obtain ⟨h1, h2⟩ := slika_lin (by norm_num) (by norm_num) (by norm_num) h
  have hb : b = 3.844 * 10 ^ 8 * 0.60 / (3.844 * 10 ^ 8 - 0.60) := by rw [eq_div_iff (by norm_num)]; exact h1
  have hy : y = -(3.474 * 10 ^ 6 * 0.60 / (3.844 * 10 ^ 8 - 0.60)) := by
    rw [← neg_div, eq_div_iff (by norm_num)]; exact h2
  refine ⟨by rw [hb]; norm_num, by rw [hy]; norm_num, by rw [hb, abs_lt]; norm_num, ?_⟩
  rw [hy, abs_neg, abs_of_pos (a := 3.474 * 10 ^ 6 * 0.60 / (3.844 * 10 ^ 8 - 0.60)) (by norm_num), abs_lt, mm]
  constructor <;> norm_num

example := luna_odgovor _ _ (slika_obstaja _ _ _ (by norm_num) (by norm_num) (by norm_num))

/-! ## Primer 2: srna -/

/-- Primer 2: izbočeno zrcalo f = −r/2: 1/b = 1/f − 1/a, višina slike P|b|/a.
trditev: FIZ-SS-3/zrcala-in-oko#srna-obrazci
besedilo: »$f = -\frac{r}{2}$ (izbočeno zrcalo), $\frac{1}{b} = \frac{1}{f} - \frac{1}{a}$, $S = P \cdot \frac{|b|}{a}$« -/
theorem srna_obrazci (r f a P b y : ℝ) (hr : 0 < r) (hf : f = -(r / 2)) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    f = -(r / 2) ∧ 1 / b = 1 / f - 1 / a ∧ y = P * (|b| / a) := by
  have h0 : f < 0 := by rw [hf]; linarith
  have e := (slika_iff _ _ _ _ _ h0.ne ha.ne' hP.ne').1 h
  have hb := (razprsilna h0 ha hP h).1
  refine ⟨hf, by linarith [e.2.1], ?_⟩
  rw [e.2.2, abs_of_neg hb]; ring

/-- Slika srne.
pomozno -/
theorem srna_slika : Slika (-1) 9 0.9 (-0.9) 0.09 := by constructor <;> norm_num

example := srna_obrazci 2 (-1) 9 0.9 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) srna_slika

/-- Primer 2, korak 1.
trditev: FIZ-SS-3/zrcala-in-oko#srna-gorisce
besedilo: »Zrcalo je izbočeno, zato je goriščna razdalja negativna: $f = -2{,}0\,\mathrm{m}/2 = -1{,}0\,\mathrm{m}$.« -/
theorem srna_gorisce (f r : ℝ) (hr : r = 2.0) (h : f = -(r / 2)) : f = -2.0 / 2 ∧ f = -1.0 ∧ f < 0 := by
  rw [h, hr]; norm_num

example := srna_gorisce (-1) 2 (by norm_num) (by norm_num)

/-- Primer 2, korak 2: vstavljeni podatki.
trditev: FIZ-SS-3/zrcala-in-oko#srna-enacba
besedilo: »$$\frac{1}{b} = -\frac{1}{1{,}0\,\mathrm{m}} - \frac{1}{9{,}0\,\mathrm{m}}$$« -/
theorem srna_enacba (P b y : ℝ) (hP : 0 < P) (h : Slika (-1.0) 9.0 P b y) : 1 / b = -(1 / 1.0) - 1 / 9.0 := by
  have e := ((slika_iff _ _ _ _ _ (by norm_num) (by norm_num) hP.ne').1 h).2.1
  rw [div_neg] at e; linarith

example := srna_enacba 0.9 (-0.9) 0.09 (by norm_num) (by constructor <;> norm_num)

/-- Primer 2, korak 3: 1/b = −1,11 (na stotinko), b = −0,90 natanko; b < 0.
trditev: FIZ-SS-3/zrcala-in-oko#srna-razdalja
besedilo: »$1/b \approx -1{,}11\,\mathrm{m^{-1}}$, zato $b = -0{,}90\,\mathrm{m}$. Negativni $b$ pomeni navidezno sliko za zrcalom.« -/
theorem srna_razdalja (b : ℝ) (h : 1 / b = -(1 / 1.0) - 1 / 9.0) : |1 / b - -1.11| < 0.005 ∧ b = -0.90 ∧ b < 0 := by
  have hb : b = -0.90 := by rw [← one_div_one_div b, h]; norm_num
  refine ⟨by rw [h, abs_lt]; norm_num, hb, by rw [hb]; norm_num⟩

example := srna_razdalja (-0.9) (by norm_num)

/-- Primer 2, korak 4: višina slike je natanko 0,090 m.
trditev: FIZ-SS-3/zrcala-in-oko#srna-visina
besedilo: »$$S = \frac{0{,}90 \cdot 0{,}90}{9{,}0}\,\mathrm{m} = 0{,}090\,\mathrm{m}$$« -/
theorem srna_visina (S b : ℝ) (hb : b = -0.90) (h : S = 0.90 * (|b| / 9.0)) : S = 0.90 * 0.90 / 9.0 ∧ S = 0.090 := by
  rw [h, hb, abs_neg, abs_of_pos] <;> norm_num

example := srna_visina 0.09 (-0.9) (by norm_num) (by rw [abs_neg, abs_of_pos] <;> norm_num)

/-- Primer 2, odgovor: navidezna (b < 0), pokončna (y > 0), 0,90 m za zrcalom, visoka 9,0 cm, desetkrat manjša.
trditev: FIZ-SS-3/zrcala-in-oko#srna-odgovor
besedilo: »slika srne je navidezna in pokončna, $0{,}90\,\mathrm{m}$ za zrcalom, visoka $9{,}0\,\mathrm{cm}$, torej desetkrat manjša od srne.« -/
theorem srna_odgovor (b y : ℝ) (h : Slika (-1) 9 0.9 b y) :
    b < 0 ∧ 0 < y ∧ |b| = 0.90 ∧ y = 9.0 * cm ∧ 10 * y = 0.90 := by
  obtain ⟨h1, h2⟩ := slika_lin (by norm_num) (by norm_num) (by norm_num) h
  have hb : b = -0.9 := by linarith
  have hy : y = 0.09 := by linarith
  rw [hb, hy, cm, abs_neg, abs_of_pos] <;> norm_num

example := srna_odgovor _ _ srna_slika

/-! ## Primer 3: zemljevid -/

/-- Primer 3: enačba leče in lomnost.
trditev: FIZ-SS-3/zrcala-in-oko#zemljevid-obrazca
besedilo: »$\frac{1}{f} = \frac{1}{a} + \frac{1}{b}$, $D = \frac{1}{f}$« -/
theorem zemljevid_obrazca (f a P b y : ℝ) (hf : f ≠ 0) (ha : a ≠ 0) (hP : P ≠ 0) (h : Slika f a P b y) :
    1 / f = 1 / a + 1 / b ∧ lomnost f = 1 / a + 1 / b := by
  have := enacba_zrcala f a P b y hf ha hP h
  exact ⟨this, this⟩

example := zemljevid_obrazca _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) zgled_zbir

/-- Primer 3, korak 3: leča, ki predmet na 0,25 m preslika v navidezno sliko 1,00 m pred lečo.
trditev: FIZ-SS-3/zrcala-in-oko#zemljevid-vstavljeno
besedilo: »$1/f = 1/(0{,}25\,\mathrm{m}) + 1/(-1{,}00\,\mathrm{m})$« -/
theorem zemljevid_vstavljeno (f P y : ℝ) (hf : f ≠ 0) (hP : P ≠ 0) (h : Slika f 0.25 P (-1.00) y) :
    1 / f = 1 / 0.25 + 1 / -1.00 := enacba_zrcala f _ P _ y hf (by norm_num) hP h

example := zemljevid_vstavljeno (1 / 3) 1 4 (by norm_num) one_ne_zero (by constructor <;> norm_num)

/-- Primer 3 (premisli): vsota je natanko 3,0.
trditev: FIZ-SS-3/zrcala-in-oko#zemljevid-vsota
besedilo: »$$\frac{1}{f} = (4{,}0 - 1{,}0)\,\mathrm{m^{-1}} = 3{,}0\,\mathrm{m^{-1}}$$« -/
theorem zemljevid_vsota (f : ℝ) (h : 1 / f = 1 / 0.25 + 1 / -1.00) : 1 / f = 4.0 - 1.0 ∧ 1 / f = 3.0 := by
  rw [h]; norm_num

example := zemljevid_vsota (1 / 3) (by norm_num)

/-- Primer 3 (premisli): D = 3,0 dpt, f = 0,33 m (na stotinko), zbiralna leča; zemljevid (0,25 m) je bližje od gorišča.
trditev: FIZ-SS-3/zrcala-in-oko#zemljevid-odgovor
besedilo: »Torej $D = +3{,}0\,\mathrm{dpt}$ in $f \approx 0{,}33\,\mathrm{m}$. Lomnost je pozitivna: to je zbiralna leča, kot jo potrebuje daljnovidno oko. Zemljevid je bližje od gorišča« -/
theorem zemljevid_odgovor (f : ℝ) (h : 1 / f = 1 / 0.25 + 1 / -1.00) :
    lomnost f = 3.0 ∧ |f - 0.33| < 0.005 ∧ 0 < lomnost f ∧ 0 < f ∧ 0.25 < f := by
  have e : 1 / f = 3 := by rw [h]; norm_num
  have hf : f = 1 / 3 := by rw [← one_div_one_div f, e]
  rw [lomnost, hf, abs_lt]; norm_num

example := zemljevid_odgovor (1 / 3) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: razdalja gorišča od temena gre proti r/2, kar ni r.
trditev: FIZ-SS-3/zrcala-in-oko#gorisce-ni-polmer
besedilo: »Gorišče leži na sredini med temenom in središčem ukrivljenosti: $f = r/2$.« -/
theorem gorisce_ni_polmer (r : ℝ) (hr : 0 < r) :
    Tendsto (fun α => r - r / (2 * cos α)) (𝓝 0) (𝓝 (r / 2)) ∧ r / 2 ≠ r ∧ r - r / 2 = r / 2 :=
  ⟨limita r, by linarith, by ring⟩

example := gorisce_ni_polmer 1 one_pos

/-- Pogosta napaka: f < 0 da pri vsaki legi predmeta navidezno, pokončno, pomanjšano sliko, ki vedno obstaja.
trditev: FIZ-SS-3/zrcala-in-oko#razprsilna-vedno
besedilo: »Razpršilna leča in izbočeno zrcalo dasta pri vsaki legi predmeta navidezno, pokončno, pomanjšano sliko.« -/
theorem razprsilna_vedno (f a P : ℝ) (hf : f < 0) (ha : 0 < a) (hP : 0 < P) :
    ∃ b y, Slika f a P b y ∧ b < 0 ∧ 0 < y ∧ y < P := by
  have h := slika_obstaja f a P hf.ne ha.ne' (by linarith)
  have r := razprsilna hf ha hP h
  exact ⟨_, _, h, r.1, r.2.2.1, r.2.2.2⟩

example := razprsilna_vedno (-2) 4 1 (by norm_num) (by norm_num) one_pos

/-- Pogosta napaka: za kratkovidno oko je lomnost očal negativna, za daljnovidno pozitivna.
trditev: FIZ-SS-3/zrcala-in-oko#ocala-predznak
besedilo: »potrebuje razpršilno lečo ($D < 0$). Zbiralna je za daljnovidne.« -/
theorem ocala_predznak (f f' d a n : ℝ) (hd : 0 < d) (ha : 0 < a) (hn : a < n) (h : 1 / f = 0 + 1 / -d)
    (h' : 1 / f' = 1 / a + 1 / -n) : lomnost f < 0 ∧ 0 < f' :=
  ⟨(kratkovidno f d hd h).1, (daljnovidno f' a n ha hn h').2⟩

example := ocala_predznak (-0.4) (1 / 3) 0.4 0.25 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: ravno zrcalo: slika točke v razdalji a in višini p je za zrcalom na isti razdalji in višini.
trditev: FIZ-SS-3/zrcala-in-oko#povzetek-ravno
besedilo: »navidezna, pokončna, enako velika slika, enako daleč za zrcalom.« -/
theorem povzetek_ravno (a p y : ℝ) : ((0, y) : ℝ × ℝ) - (1 : ℝ) • odboj (a, y - p) (1, 0) = (a, p) := by
  ext <;> simp [odboj]
  ring

/-- Povzetek: predznak b loči obrnjeno realno in pokončno navidezno sliko, povečava je |b|/a.
trditev: FIZ-SS-3/zrcala-in-oko#povzetek-povecava
besedilo: »**Povečava** $S/P = b/a$. Pri $b > 0$ je slika realna (pri zrcalu pred njim), pri $b < 0$ navidezna.« -/
theorem povzetek_povecava (f a P b y : ℝ) (hf : f ≠ 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    |y| / P = |b| / a ∧ (0 < b ↔ y < 0) ∧ (b < 0 ↔ 0 < y) := by
  have e := ((slika_iff _ _ _ _ _ hf ha.ne' hP.ne').1 h).2.2
  have k : 0 < P / a := by positivity
  have e' : y = -(P / a * b) := by rw [e]; ring
  refine ⟨povecava_abs hf ha hP h, ?_, ?_⟩
  · rw [e', neg_lt_zero, mul_pos_iff_of_pos_left k]
  · rw [e', neg_pos]; constructor <;> intro hh <;> nlinarith

example := povzetek_povecava _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) zgled_zbir

/-- Povzetek: f < 0 da vedno navidezno, pokončno, pomanjšano sliko.
trditev: FIZ-SS-3/zrcala-in-oko#povzetek-razprsilna
besedilo: »**Izbočeno zrcalo in razpršilna leča** imata $f < 0$ in dasta vedno navidezno, pokončno, pomanjšano sliko.« -/
theorem povzetek_razprsilna (f a P b y : ℝ) (hf : f < 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) :
    b < 0 ∧ 0 < y ∧ y < P := by
  have r := razprsilna hf ha hP h
  exact ⟨r.1, r.2.2.1, r.2.2.2⟩

example := povzetek_razprsilna _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) zgled_razp

/-- Povzetek: predznaka lomnosti očal.
trditev: FIZ-SS-3/zrcala-in-oko#povzetek-ocala
besedilo: »**Kratkovidnost** popravi razpršilna leča ($D < 0$), **daljnovidnost** zbiralna ($D > 0$).« -/
theorem povzetek_ocala (f f' d a n : ℝ) (hd : 0 < d) (ha : 0 < a) (hn : a < n) (h : 1 / f = 0 + 1 / -d)
    (h' : 1 / f' = 1 / a + 1 / -n) : lomnost f < 0 ∧ 0 < lomnost f' :=
  ⟨(kratkovidno f d hd h).1, (daljnovidno f' a n ha hn h').1⟩

example := povzetek_ocala (-0.4) (1 / 3) 0.4 0.25 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Na sliki, 3: v trikotniku iz C, točke zadetka Z in presečišča X sta stranici CX in XZ enako dolgi, zato je enakokrak
(smer odbitega žarka ima dolžino 1, zato je t razdalja XZ).
trditev: FIZ-SS-3/zrcala-in-oko#enakokrak
besedilo: »Trikotnik iz $C$, točke zadetka in presečišča z osjo ima zato dva enaka kota: je enakokrak.« -/
theorem enakokrak (r α t : ℝ) (hr : 0 < r) (h0 : 0 < α) (h1 : α < π / 2)
    (h : r * sin α + t * (odboj (1, 0) (cos α, sin α)).2 = 0) :
    (odboj (1, 0) (cos α, sin α)).1 ^ 2 + (odboj (1, 0) (cos α, sin α)).2 ^ 2 = 1 ∧ 0 < t ∧
      r * cos α + t * (odboj (1, 0) (cos α, sin α)).1 = t := by
  have v := vboceno r α t hr h0 h1 h
  refine ⟨?_, v.2.1, by rw [v.2.2, v.1]⟩
  simp only [odboj]; linear_combination (4 * cos α ^ 2) * sin_sq_add_cos_sq α

example := enakokrak 2 (π / 3) 2 two_pos (by positivity) (by linarith [pi_pos]) zgled_sest

/-- Na sliki, 4: presečišče je r/(2 cos α) od C in od Z; ob osi gre razdalja proti polovici polmera, stran od osi pa je večja od
polovice, torej je presečišče bliže temenu.
trditev: FIZ-SS-3/zrcala-in-oko#polovica-polmera
besedilo: »Presečišče je zato enako daleč od $C$ in od točke zadetka, pri žarkih blizu osi (točka zadetka je skoraj v temenu) torej na polovici polmera, v $F$. Žarek na risbi vpada daleč od osi, zato seka os malo bliže temenu.« -/
theorem polovica_polmera (r α t : ℝ) (hr : 0 < r) (h0 : 0 < α) (h1 : α < π / 2)
    (h : r * sin α + t * (odboj (1, 0) (cos α, sin α)).2 = 0) :
    r * cos α + t * (odboj (1, 0) (cos α, sin α)).1 = t ∧ t = r / (2 * cos α) ∧ r / 2 < t ∧
      Tendsto (fun α => r / (2 * cos α)) (𝓝 0) (𝓝 (r / 2)) := by
  have v := vboceno r α t hr h0 h1 h
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have hc1 : cos α < 1 := by
    rw [← cos_zero]; exact cos_lt_cos_of_nonneg_of_le_pi_div_two le_rfl h1.le h0
  refine ⟨by rw [v.2.2, v.1], v.1, ?_, ?_⟩
  · rw [v.1]; exact div_lt_div_of_pos_left hr (by positivity) (by linarith)
  · have := (limita r).const_sub r
    simpa [show r - r / 2 = r / 2 by ring] using this

example := polovica_polmera 2 (π / 3) 2 two_pos (by positivity) (by linarith [pi_pos]) zgled_sest

/-- Vsakdanje življenje: lomnost −2,0 dpt pomeni f = −0,50 m, razpršilno lečo; oddaljen predmet preslika 0,50 m pred oko.
trditev: FIZ-SS-3/zrcala-in-oko#recept
besedilo: »pomeni razpršilno lečo z lomnostjo $-2{,}0\,\mathrm{dpt}$, torej $f = -0{,}50\,\mathrm{m}$: lastnik je kratkoviden in brez očal ostro vidi le do pol metra.« -/
theorem recept (f d : ℝ) (h : lomnost f = -2.0) (hd : 1 / f = 0 + 1 / -d) : f < 0 ∧ f = -0.50 ∧ d = 0.50 := by
  have e : f = -0.50 := by rw [← one_div_one_div f, show 1 / f = -2.0 from h]; norm_num
  have e2 : f = -d := by rw [zero_add] at hd; rw [← one_div_one_div f, hd, one_div_one_div]
  refine ⟨by rw [e]; norm_num, e, by linarith⟩

example := recept (-0.5) 0.5 (by norm_num [lomnost]) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: predmet bliže od gorišča: slika je pokončna in povečana.
trditev: FIZ-SS-3/zrcala-in-oko#kviz-kozmeticno
besedilo: »Ko je predmet bližje od gorišča, je slika pokončna in povečana (kozmetično zrcalo).« -/
theorem kviz_kozmeticno (f a P b y : ℝ) (ha : 0 < a) (haf : a < f) (hP : 0 < P) (h : Slika f a P b y) : 0 < y ∧ P < y :=
  zlica f a P b y ha haf hP h

example := kviz_kozmeticno 2 1 0.5 _ _ (by norm_num) (by norm_num) (by norm_num)
  (slika_obstaja 2 1 0.5 (by norm_num) (by norm_num) (by norm_num))

/-- Kviz 1: predmet v središču ukrivljenosti (a = r = 2f) ima sliko na istem mestu, enako veliko in obrnjeno.
trditev: FIZ-SS-3/zrcala-in-oko#predmet-v-srediscu
besedilo: »Gorišče je na polovici polmera, $f = r/2$. Predmet v središču ukrivljenosti ima enako veliko, obrnjeno sliko.« -/
theorem predmet_v_srediscu (r f P b y : ℝ) (hr : 0 < r) (hP : 0 < P) (hf : f = r / 2) (h : Slika f r P b y) :
    f = r / 2 ∧ b = r ∧ y = -P := by
  have h0 : f ≠ 0 := by rw [hf]; positivity
  obtain ⟨h1, h2⟩ := slika_lin h0 hr.ne' hP.ne' h
  rw [hf] at h1 h2
  exact ⟨hf, mul_right_cancel₀ (b := r / 2) (by positivity) (by linarith),
    mul_right_cancel₀ (b := r / 2) (by positivity) (by linarith)⟩

example := predmet_v_srediscu 4 2 1 _ _ (by norm_num) one_pos (by norm_num)
  (slika_obstaja 2 4 1 (by norm_num) (by norm_num) (by norm_num))

/-- Kviz 1: podaljški pri izbočenem zrcalu se sekajo za zrcalom, med temenom in goriščem.
trditev: FIZ-SS-3/zrcala-in-oko#kviz-izboceno
besedilo: »podaljški se sekajo za zrcalom, med temenom in goriščem.« -/
theorem kviz_izboceno (f a P b y : ℝ) (hf : f < 0) (ha : 0 < a) (hP : 0 < P) (h : Slika f a P b y) : f < b ∧ b < 0 := by
  have r := razprsilna hf ha hP h
  exact ⟨r.2.1, r.1⟩

example := kviz_izboceno _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num) zgled_razp

/-- Kviz 2: f = −3, a = 3, P = 1,2: slika 1,5 enote pred lečo na višini 0,6, pol predmeta; enačba da isto.
trditev: FIZ-SS-3/zrcala-in-oko#smerokaz
besedilo: »Črtkani podaljšek in žarek skozi središče se sekata $1{,}5$ enote pred lečo na višini $0{,}6$ enote, pol toliko kot je visok predmet. Enačba da isto: $1/b = 1/(-3) - 1/3$, $b = -1{,}5$.« -/
theorem smerokaz (b y : ℝ) (h : Slika (-3) 3 1.2 b y) :
    1 / b = 1 / -3 - 1 / 3 ∧ b = -1.5 ∧ y = 0.6 ∧ y = 1.2 / 2 := by
  obtain ⟨h1, h2⟩ := slika_lin (by norm_num) (by norm_num) (by norm_num) h
  have hb : b = -1.5 := by linarith
  have hy : y = 0.6 := by linarith
  rw [hb, hy]; norm_num

example := smerokaz (-1.5) 0.6 (by constructor <;> norm_num)

/-- Povečava iz enačbe zrcala.
pomozno -/
theorem ocena_povecave (f a b k : ℝ) (h : 1 / f = 1 / a + 1 / b) (hk : 1 / f - 1 / a = k) : b = 1 / k := by
  rw [← hk, h, add_sub_cancel_left, one_div_one_div]

/-- Kviz 3: s f = r = 50 cm dobiš 1,4 (na desetinko), prava povečava z f = 25 cm je 2,5.
trditev: FIZ-SS-3/zrcala-in-oko#napaka-cel-polmer
besedilo: »Vzel si $f = r = 50\,\mathrm{cm}$. Gorišče je na polovici polmera: $f = 25\,\mathrm{cm}$.« -/
theorem napaka_cel_polmer (b b' : ℝ) (h : 1 / 50 = 1 / 15 + 1 / b) (h' : 1 / 25 = 1 / 15 + 1 / b') :
    |(|b| / 15) - 1.4| < 0.05 ∧ (50 : ℝ) / 2 = 25 ∧ |b'| / 15 = 2.5 ∧ |b| / 15 ≠ |b'| / 15 := by
  have e := ocena_povecave 50 15 b (-(7 / 150)) h (by norm_num)
  have e' := ocena_povecave 25 15 b' (-(2 / 75)) h' (by norm_num)
  rw [show (1 / -(7 / 150) : ℝ) = -(150 / 7) by norm_num] at e
  rw [show (1 / -(2 / 75) : ℝ) = -37.5 by norm_num] at e'
  rw [e, e', abs_neg, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 150 / 7), abs_of_pos (by norm_num : (0 : ℝ) < 37.5), abs_lt]
  norm_num

example := napaka_cel_polmer (-(150 / 7)) (-37.5) (by norm_num) (by norm_num)

/-- Kviz 3: obrnjeno razmerje a/|b| da 0,4, pravo |b|/a pa 2,5.
trditev: FIZ-SS-3/zrcala-in-oko#napaka-obrnjeno
besedilo: »Razmerje je obrnjeno: $S/P = |b|/a$, ne $a/|b|$.« -/
theorem napaka_obrnjeno (f a P b y : ℝ) (hf : f = 25) (ha : a = 15) (hP : 0 < P) (h : Slika f a P b y) :
    a / |b| = 0.4 ∧ |y| / P = |b| / a ∧ |b| / a = 2.5 := by
  subst hf ha
  have hb : b = -37.5 := by linarith [(slika_lin (by norm_num) (by norm_num) hP.ne' h).1]
  refine ⟨?_, povecava_abs (by norm_num) (by norm_num) hP h, ?_⟩ <;> rw [hb, abs_neg, abs_of_pos] <;> norm_num

/-- pomozno -/
theorem obraz_slika : Slika 25 15 10 (-37.5) 25 := by constructor <;> norm_num

example := napaka_obrnjeno _ _ _ _ _ rfl rfl (by norm_num) obraz_slika

/-- Kviz 3: s plusom 1/f + 1/a dobiš b = 9,375 in razmerje 0,625 ≈ 0,63; prava enačba ima minus.
trditev: FIZ-SS-3/zrcala-in-oko#napaka-predznak
besedilo: »Predznak: $1/b = 1/f - 1/a$, ne $1/f + 1/a$.« -/
theorem napaka_predznak (b c : ℝ) (h : 1 / 25 = 1 / 15 + 1 / b) (hc : 1 / c = 1 / 25 + 1 / 15) :
    1 / b = 1 / 25 - 1 / 15 ∧ |c / 15 - 0.63| ≤ 0.005 ∧ b ≠ c := by
  have e' := ocena_povecave 25 15 b (-(2 / 75)) h (by norm_num)
  have ec : c = 9.375 := by rw [← one_div_one_div c, hc]; norm_num
  refine ⟨by linarith, by rw [ec, abs_le]; norm_num, ?_⟩
  rw [e', ec]; norm_num

example := napaka_predznak (-37.5) 9.375 (by norm_num) (by norm_num)

/-- Kviz 3: r = 50 cm, a = 15 cm: b = −37,5 cm, povečava natanko 2,5.
trditev: FIZ-SS-3/zrcala-in-oko#kozmeticno-zrcalo
besedilo: »$f = 25\,\mathrm{cm}$, $1/b = 1/25 - 1/15$, $b = -37{,}5\,\mathrm{cm}$ (navidezna slika za zrcalom). Povečava $|b|/a = 37{,}5/15 = 2{,}5$.« -/
theorem kozmeticno_zrcalo (f P b y : ℝ) (hf : f = 50 / 2) (hP : 0 < P) (h : Slika f 15 P b y) :
    f = 25 ∧ 1 / b = 1 / 25 - 1 / 15 ∧ b = -37.5 ∧ b < 0 ∧ |y| / P = |b| / 15 ∧ |b| / 15 = 37.5 / 15 ∧ |b| / 15 = 2.5 := by
  have e : f = 25 := by rw [hf]; norm_num
  subst e
  have hb : b = -37.5 := by linarith [(slika_lin (by norm_num) (by norm_num) hP.ne' h).1]
  refine ⟨rfl, by rw [hb]; norm_num, hb, by rw [hb]; norm_num, povecava_abs (by norm_num) (by norm_num) hP h, ?_, ?_⟩ <;>
    rw [hb, abs_neg, abs_of_pos] <;> norm_num

example := kozmeticno_zrcalo _ _ _ _ (by norm_num) (by norm_num) obraz_slika

/-- Kviz 4: razpršilna leča, ki popravi oko z daljno točko 0,40 m (f = −0,40), da slike predmetov na razdalji a pred daljno točko
(navidezne, b < 0), in sicer tem bliže daljni točki, čim večji je a (b → −0,40).
trditev: FIZ-SS-3/zrcala-in-oko#dijakinja-daljna-tocka
besedilo: »slika mora biti v daljni točki na strani predmeta, torej navidezna z $b < 0$.« -/
theorem dijakinja_daljna_tocka : (∀ a P b y : ℝ, 0 < a → 0 < P → Slika (-0.40) a P b y → b < 0 ∧ -0.40 < b) ∧
    Tendsto (fun a : ℝ => 1 / (1 / -0.40 - 1 / a)) atTop (𝓝 (-0.40)) := by
  refine ⟨fun a P b y ha hP h => ⟨(razprsilna (by norm_num) ha hP h).1, (razprsilna (by norm_num) ha hP h).2.1⟩, ?_⟩
  have h0 : Tendsto (fun a : ℝ => 1 / a) atTop (𝓝 0) := by simpa using tendsto_inv_atTop_zero (𝕜 := ℝ)
  have h1 := (tendsto_const_nhds (x := (1 : ℝ))).div (h0.const_sub (1 / -0.40)) (by norm_num)
  rwa [show (1 / (1 / -0.40 - 0) : ℝ) = -0.40 by norm_num] at h1

example := dijakinja_daljna_tocka.1 1 1 _ _ one_pos one_pos (slika_obstaja _ _ _ (by norm_num) (by norm_num) (by norm_num))

/-- Kviz 4: 1/a je pri velikem a poljubno blizu nič, in račun 0 + 1/(−0,40) = −2,5 je pravilen.
trditev: FIZ-SS-3/zrcala-in-oko#dijakinja-racun
besedilo: »Račun je pravilen: pri zelo velikem $a$ je $1/a$ skoraj nič.« -/
theorem dijakinja_racun : Tendsto (fun a : ℝ => 1 / a) atTop (𝓝 0) ∧ (0 + 1 / -0.40 : ℝ) = -2.5 := by
  refine ⟨?_, by norm_num⟩
  simpa using tendsto_inv_atTop_zero (𝕜 := ℝ)

/-- Kviz 4: lomnost pri f = −0,40 m.
trditev: FIZ-SS-3/zrcala-in-oko#dijakinja-lomnost
besedilo: »Lomnost je obratna vrednost goriščne razdalje v metrih: $D = -2{,}5\,\mathrm{dpt}$ drži.« -/
theorem dijakinja_lomnost (f : ℝ) (h : 1 / f = 0 + 1 / -0.40) : lomnost f = 1 / f ∧ lomnost f = -2.5 ∧ f = -0.40 := by
  have e := (kratkovidno f 0.40 (by norm_num) h).2
  rw [lomnost, e]; norm_num

example := dijakinja_lomnost (-0.4) (by norm_num)

/-- Kviz 4: negativna lomnost pomeni f < 0, torej razpršilno lečo.
trditev: FIZ-SS-3/zrcala-in-oko#dijakinja-razprsilna
besedilo: »Negativna lomnost pomeni razpršilno lečo« -/
theorem dijakinja_razprsilna (f : ℝ) (h : lomnost f < 0) : f < 0 := (predznak_lomnosti f).2.1 h

example := dijakinja_razprsilna (-0.4) (by norm_num [lomnost])

/-- Kviz 5: pri stalni razdalji b do mrežnice potrebuje bližji predmet manjšo goriščno razdaljo.
trditev: FIZ-SS-3/zrcala-in-oko#blizja-goba
besedilo: »za bližnjo gobo potrebuje manjši $f$« -/
theorem blizja_goba (a a' b f f' : ℝ) (ha : 0 < a') (h : a' < a) (hb : 0 < b) (h1 : 1 / f = 1 / a + 1 / b)
    (h2 : 1 / f' = 1 / a' + 1 / b) : f' < f := by
  have ha0 := ha.trans h
  have p : 0 < 1 / f := by rw [h1]; positivity
  have : 1 / f < 1 / f' := by
    rw [h1, h2]; have := one_div_lt_one_div_of_lt ha h; linarith
  exact (one_div_lt_one_div (one_div_pos.1 p) (one_div_pos.1 (p.trans this))).1 this

example := blizja_goba 2 1 1 (2 / 3) (1 / 2) one_pos (by norm_num) one_pos (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_SS_3.ZrcalaInOko
