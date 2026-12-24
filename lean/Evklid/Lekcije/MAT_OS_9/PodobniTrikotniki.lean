/-
vir: content/lessons/MAT-OS-9/podobni-trikotniki.md
sha256: 26dc955c19e7499e507b8da1889cbd9024637c5fb168c3fe2dea01aeb683553b
Model: `Stranice A B C a b c` pove a = |BC|, b = |CA|, c = |AB|; `obs` je obseg, `pl` ploščina (= stranica · višina : 2,
`pl_visina`), `cena` pretvori cm v m in pomnoži s ceno za meter. `Senci` opiše dva navpična predmeta s senco: pravi kot ob
podnožju in enak kot sončnega žarka ob koncu sence (vzporednost žarkov je privzeta kot enakost kotov). Povečava od
izhodišča s faktorjem k je k • X. Dolžine so brez enot.
Ni v Leanu: risba in simulacija kot sliki; merjenje s
kotomerom, poimenovanja (ustrezni deli, črtica) in navodila (»najprej poišči enake kote«, »preveri
smiselnost«); trditev »ustrezni stranici ležita nasproti skladnima kotoma, najkrajša ustreza najkrajši« kot
splošno pravilo (dokazano je le, da podobnost ohrani vse kote in pomnoži vse stranice z istim k > 0, zato se
vrstni red stranic ohrani: a < b ⇒ ka < kb); zgodbe (nosilec, zemljevid, maketa, fotokopirni stroj, recept) kot
modeli: dokazani so računi; »recept« je dokazan kot a/b ≠ (a + c)/(b + c) pri a ≠ b, c > 0; besedila nalog, vprašanja in
ponujeni odgovori. Geometrija: trikotnik je trojica točk evklidskega prostora, ki niso kolinearne;
podobnost je Mathlibova `Similar` (vse razdalje v istem razmerju), koti so `∠` v radianih (180° = π).
Izreki KK, SKS, SSS so Mathlibovi (`similar_of_angle_angle`, `similar_of_side_angle_side`,
`similar_of_dist_mul_eq_dist_mul_eq`). Kjer so podani le števila stranic, je »nista podobna« dokazano kot
»ni k, da bi bile vse tri stranice (urejene po velikosti, kot v `vrstni_red`) pomnožene s k« (za 4, 6, 8 in 6, 9, 13 tudi
za prave trikotnike in vsak vrstni red oglišč). V številskem primeru 3·4/2 je ploščina račun ab/2. Decimalna števila so
točna racionalna števila v ℝ.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.PodobniTrikotniki

open EuclideanGeometry
open scoped Similar

/-- Ravnina ℝ² za primere. -/
abbrev R2 := EuclideanSpace ℝ (Fin 2)

/-! ## Trikotniki s podanimi stranicami -/

/-- Trikotnik ABC ima stranice a = |BC|, b = |CA|, c = |AB|. -/
def Stranice {P : Type*} [MetricSpace P] (A B C : P) (a b c : ℝ) : Prop := dist B C = a ∧ dist C A = b ∧ dist A B = c

/-- Obseg trikotnika ABC. -/
noncomputable def obs {P : Type*} [MetricSpace P] (A B C : P) : ℝ := dist A B + dist B C + dist C A

/-- Neizrojen trikotnik v ravnini ℂ s stranicami a, b, c > 0, ki zadoščajo trikotniški neenakosti, obstaja.
pomozno – orodje za izpolnljivost (obstoj trikotnika) -/
theorem obstoj (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h1 : a < b + c) (h2 : b < a + c) (h3 : c < a + b) :
    ∃ A B C : ℂ, ¬ Collinear ℝ ({A, B, C} : Set ℂ) ∧ Stranice A B C a b c := by
  set x := (b ^ 2 + c ^ 2 - a ^ 2) / (2 * c) with hx
  have hpos : 0 < b ^ 2 - x ^ 2 := by
    have key : 4 * c ^ 2 * (b ^ 2 - x ^ 2) = (a ^ 2 - (b - c) ^ 2) * ((b + c) ^ 2 - a ^ 2) := by
      rw [hx]; field_simp; ring
    have k1 : 0 < a ^ 2 - (b - c) ^ 2 := by nlinarith [mul_pos (by linarith : 0 < a - (b - c)) (by linarith : 0 < a + (b - c))]
    have k2 : 0 < (b + c) ^ 2 - a ^ 2 := by nlinarith [mul_pos (by linarith : 0 < b + c - a) (by linarith : 0 < b + c + a)]
    have : 0 < 4 * c ^ 2 * (b ^ 2 - x ^ 2) := by rw [key]; positivity
    exact pos_of_mul_pos_right this (by positivity)
  obtain ⟨y, hy0, hy2⟩ : ∃ y : ℝ, 0 < y ∧ y ^ 2 = b ^ 2 - x ^ 2 := ⟨√(b ^ 2 - x ^ 2), Real.sqrt_pos.mpr hpos, Real.sq_sqrt hpos.le⟩
  refine ⟨0, c, ⟨x, y⟩, ?_, ?_, ?_, ?_⟩
  · rw [collinear_iff_of_mem (p₀ := (0:ℂ)) (by simp)]
    rintro ⟨v, hv⟩
    obtain ⟨r, hr⟩ := hv c (by simp)
    obtain ⟨s, hs⟩ := hv ⟨x, y⟩ (by simp)
    have r1 := congrArg Complex.re hr
    have r2 := congrArg Complex.im hr
    have s2 := congrArg Complex.im hs
    simp at r1 r2 s2
    rcases r2 with r2 | r2
    · rw [r2] at r1; simp at r1; exact hc.ne' r1
    · rw [r2] at s2; simp at s2; exact hy0.ne' s2
  · rw [Complex.dist_eq_re_im]; simp only [Complex.ofReal_re, Complex.ofReal_im]
    rw [show (c - x) ^ 2 + (0 - y) ^ 2 = a ^ 2 by rw [show (0 - y) ^ 2 = y ^ 2 by ring, hy2, hx]; field_simp; ring]
    exact Real.sqrt_sq ha.le
  · rw [Complex.dist_eq_re_im]; simp only [Complex.zero_re, Complex.zero_im]
    rw [show (x - 0) ^ 2 + (y - 0) ^ 2 = b ^ 2 by rw [show (y - 0) ^ 2 = y ^ 2 by ring, hy2]; ring]
    exact Real.sqrt_sq hb.le
  · rw [Complex.dist_eq_re_im]; simp only [Complex.zero_re, Complex.zero_im, Complex.ofReal_re, Complex.ofReal_im]
    rw [show (0 - c) ^ 2 + (0 - 0) ^ 2 = c ^ 2 by ring]
    exact Real.sqrt_sq hc.le

/-- Povečava vseh točk s faktorjem k > 0 (od izhodišča) je podoben trikotnik s k-kratnimi stranicami.
pomozno – orodje (povečava s faktorjem k) -/
theorem povecava {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (A B C : V) (k : ℝ) (hk : 0 < k) :
    (![A, B, C] ∼ ![k • A, k • B, k • C]) ∧ ∀ X Y : V, dist (k • X) (k • Y) = k * dist X Y := by
  have hd : ∀ X Y : V, dist (k • X) (k • Y) = k * dist X Y := fun X Y => by
    rw [dist_smul₀, Real.norm_of_nonneg hk.le]
  refine ⟨Similar.symm (similar_iff_exists_pos_dist_eq.mpr ⟨k, hk, fun i j => ?_⟩), hd⟩
  fin_cases i <;> fin_cases j <;> simp [hd]

/-- Neizrojen trikotnik s stranicami a, b, c in njemu podoben s stranicami ka, kb, kc obstajata.
pomozno – orodje za izpolnljivost -/
theorem prica (a b c k : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (h1 : a < b + c) (h2 : b < a + c) (h3 : c < a + b)
    (hk : 0 < k) : ∃ A B C A' B' C' : ℂ, ¬ Collinear ℝ ({A, B, C} : Set ℂ) ∧ Stranice A B C a b c ∧
      Stranice A' B' C' (k * a) (k * b) (k * c) ∧ (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨A, B, C, hn, hs⟩ := obstoj a b c ha hb hc h1 h2 h3
  obtain ⟨h, hd⟩ := povecava A B C k hk
  exact ⟨A, B, C, _, _, _, hn, hs, ⟨by rw [hd, hs.1], by rw [hd, hs.2.1], by rw [hd, hs.2.2]⟩, h⟩

/-- Trikotnik 3, 4, 5 in njegova dvakratna povečava.
pomozno – orodje za izpolnljivost -/
theorem prica2 : ∃ A B C A' B' C' : ℂ, ¬ Collinear ℝ ({A, B, C} : Set ℂ) ∧ Stranice A B C 3 4 5 ∧
    Stranice A' B' C' (2 * 3) (2 * 4) (2 * 5) ∧ (![A, B, C] ∼ ![A', B', C']) :=
  prica 3 4 5 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 1 in 2: povečava nalepke -/

/-- Razlaga 2 (tabela): 6/3 = 8/4 = 10/5 = 2, vse stranice nalepke so pomnožene z istim številom 2.
trditev: MAT-OS-9/podobni-trikotniki#tabela
besedilo: »| najkrajša | $3\,\text{cm}$ | $6\,\text{cm}$ | $2$ | | srednja | $4\,\text{cm}$ | $8\,\text{cm}$ | $2$ | | najdaljša | $5\,\text{cm}$ | $10\,\text{cm}$ | $2$ |« -/
theorem tabela : (6:ℝ) / 3 = 2 ∧ (8:ℝ) / 4 = 2 ∧ (10:ℝ) / 5 = 2 := by norm_num

/-- Razlaga 2, Premisli: prištevanje 3 cm da 6, 7, 8; razmerja 6/3 = 2, 7/4 = 1,75, 8/5 = 1,6 niso enaka
(ni k, da bi bile vse tri stranice pomnožene s k); 6² + 7² = 85, 8² = 64.
trditev: MAT-OS-9/podobni-trikotniki#pristevanje
besedilo: »Razmerja $\dfrac{6}{3} = 2$, $\dfrac{7}{4} = 1{,}75$ in $\dfrac{8}{5} = 1{,}6$ niso enaka« -/
theorem pristevanje :
    (3:ℝ) + 3 = 6 ∧ (4:ℝ) + 3 = 7 ∧ (5:ℝ) + 3 = 8 ∧ (6:ℝ) / 3 = 2 ∧ (7:ℝ) / 4 = 1.75 ∧ (8:ℝ) / 5 = 1.6 ∧
      (¬ ∃ k : ℝ, 6 = k * 3 ∧ 7 = k * 4 ∧ 8 = k * 5) ∧ (6:ℝ) ^ 2 + 7 ^ 2 = 85 ∧ (8:ℝ) ^ 2 = 64 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_, by norm_num,
    by norm_num⟩
  rintro ⟨k, h1, h2, _⟩
  linarith

/-- Razlaga 2, Premisli: trikotnik s stranicami 6, 7, 8 nima pravega kota (pri nobenem oglišču; obrat
Pitagorovega izreka).
trditev: MAT-OS-9/podobni-trikotniki#trikotnik-678-brez-pravega
besedilo: »Tak trikotnik nima niti pravega kota, saj je $6^2 + 7^2 = 85$, $8^2$ pa je $64$.« -/
theorem trikotnik_678_brez_pravega {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    [MetricSpace P] [NormedAddTorsor V P] (A B C : P)
    (hAB : dist A B = 6) (hBC : dist B C = 7) (hAC : dist A C = 8) :
    ∠ A B C ≠ Real.pi / 2 ∧ ∠ B C A ≠ Real.pi / 2 ∧ ∠ C A B ≠ Real.pi / 2 := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have := (dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two A B C).mpr h
    rw [dist_comm C B, hAB, hBC, hAC] at this
    norm_num at this
  · have := (dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two B C A).mpr h
    rw [dist_comm B A, hAB, hBC, hAC] at this
    norm_num at this
  · have := (dist_sq_eq_dist_sq_add_dist_sq_iff_angle_eq_pi_div_two C A B).mpr h
    rw [dist_comm C B, dist_comm C A, dist_comm B A, hAB, hBC, hAC] at this
    norm_num at this
/-- Predpostavke trditve `trikotnik_678_brez_pravega` se dajo izpolniti. -/
example : ∃ A B C : ℂ, ∠ A B C ≠ Real.pi / 2 := by
  obtain ⟨A, B, C, -, h1, h2, h3⟩ := obstoj 7 8 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h4 : dist A C = 8 := by rw [dist_comm]; exact h2
  exact ⟨A, B, C, (trikotnik_678_brez_pravega A B C h3 h1 h4).1⟩

/-! ## Razlaga 3, 4, 5: podobnost in razmerje podobnosti -/

/-- Razlaga 3 (definicija, smer ⇒): podobna trikotnika imata skladne ustrezne kote.
trditev: MAT-OS-9/podobni-trikotniki#podobna-koti
besedilo: »ustrezni koti so skladni: $\alpha = \alpha'$, $\beta = \beta'$, $\gamma = \gamma'$« -/
theorem podobna_koti {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {a b c a' b' c' : P} (h : ![a, b, c] ∼ ![a', b', c']) :
    ∠ a b c = ∠ a' b' c' ∧ ∠ b c a = ∠ b' c' a' ∧ ∠ c a b = ∠ c' a' b' :=
  h.angle_eq_all
/-- Predpostavke trditve `podobna_koti` se dajo izpolniti. -/
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ ∠ A B C = ∠ A' B' C' := by
  obtain ⟨A, B, C, A', B', C', -, -, -, h⟩ := prica2
  exact ⟨A, B, C, A', B', C', h, (podobna_koti h).1⟩

/-- Razlaga 3 in 4 (definicija, smer ⇒): pri podobnih trikotnikih obstaja k > 0, da je a' = ka, b' = kb,
c' = kc (vse tri ustrezne stranice v istem razmerju k).
trditev: MAT-OS-9/podobni-trikotniki#podobna-stranice
besedilo: »ustrezne stranice so v istem razmerju: $$\frac{a'}{a} = \frac{b'}{b} = \frac{c'}{c} = k$$« -/
theorem podobna_stranice {P : Type*} [MetricSpace P] {a b c a' b' c' : P}
    (h : ![a, b, c] ∼ ![a', b', c']) :
    ∃ k : ℝ, 0 < k ∧ dist a' b' = k * dist a b ∧ dist b' c' = k * dist b c ∧ dist c' a' = k * dist c a := by
  have h' := (Similar.symm h)
  rw [similar_iff_exists_pos_dist_eq] at h'
  obtain ⟨k, hk, hd⟩ := h'
  exact ⟨k, hk, hd 0 1, hd 1 2, hd 2 0⟩
/-- Predpostavke trditve `podobna_stranice` se dajo izpolniti. -/
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ A ≠ B ∧ ∃ k : ℝ, 0 < k ∧ dist A' B' = k * dist A B := by
  obtain ⟨A, B, C, A', B', C', hn, -, -, h⟩ := prica2
  obtain ⟨k, hk, h1, -⟩ := podobna_stranice h
  exact ⟨A, B, C, A', B', C', h, ne₁₂_of_not_collinear hn, k, hk, h1⟩

/-- Podobna trikotnika: skupno razmerje k > 0 in stranice drugega v oznakah a = |BC|, b = |CA|, c = |AB|.
pomozno – orodje (zapis z oznakami a, b, c) -/
theorem k_stranic {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {a b c a' b' c' : ℝ} (h : (![A, B, C] ∼ ![A', B', C']))
    (s : Stranice A B C a b c) (s' : Stranice A' B' C' a' b' c') : ∃ k : ℝ, 0 < k ∧ a' = k * a ∧ b' = k * b ∧ c' = k * c := by
  obtain ⟨k, hk, h1, h2, h3⟩ := podobna_stranice h
  exact ⟨k, hk, by rw [← s'.1, h2, s.1], by rw [← s'.2.1, h3, s.2.1], by rw [← s'.2.2, h1, s.2.2]⟩

/-- Trikotniku, podobnemu neizrojenemu, oglišča prav tako niso na isti premici.
pomozno – orodje (nekolinearnost se s podobnostjo ohrani) -/
theorem nekolinearna_podobna {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {A B C A' B' C' : P} (hn : ¬ Collinear ℝ ({A, B, C} : Set P)) (h : (![A, B, C] ∼ ![A', B', C'])) :
    ¬ Collinear ℝ ({A', B', C'} : Set P) := by
  obtain ⟨k, hk, h1, h2, h3⟩ := podobna_stranice h
  have q1 := dist_pos.mpr (ne₁₂_of_not_collinear hn)
  have q2 := dist_pos.mpr (ne₂₃_of_not_collinear hn)
  have n1 : A' ≠ B' := dist_pos.mp (by rw [h1]; positivity)
  have n2 : C' ≠ B' := dist_pos.mp (by rw [dist_comm, h2]; positivity)
  intro hc
  rcases collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.mp hc with e | e | e | e
  · exact n1 e
  · exact n2 e
  · rw [← h.angle_eq_all.1] at e
    exact hn (collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.mpr (Or.inr (Or.inr (Or.inl e))))
  · rw [← h.angle_eq_all.1] at e
    exact hn (collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.mpr (Or.inr (Or.inr (Or.inr e))))

/-- Razlaga 3 (definicija, obe smeri): neizrojen trikotnik ABC in A'B'C' sta podobna natanko tedaj, ko so ustrezni koti
skladni in je a'/a = b'/b = c'/c = k za neki k > 0 (a = |BC|, b = |CA|, c = |AB|).
trditev: MAT-OS-9/podobni-trikotniki#enaka-razmerja
besedilo: »$$\frac{a'}{a} = \frac{b'}{b} = \frac{c'}{c} = k$$« -/
theorem enaka_razmerja {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {A B C A' B' C' : P} (hn : ¬ Collinear ℝ ({A, B, C} : Set P)) :
    (![A, B, C] ∼ ![A', B', C']) ↔ (∠ C A B = ∠ C' A' B' ∧ ∠ A B C = ∠ A' B' C' ∧ ∠ B C A = ∠ B' C' A') ∧
      ∃ k : ℝ, 0 < k ∧ dist B' C' / dist B C = k ∧ dist C' A' / dist C A = k ∧ dist A' B' / dist A B = k := by
  have q1 := dist_ne_zero.mpr (ne₁₂_of_not_collinear hn)
  have q2 := dist_ne_zero.mpr (ne₂₃_of_not_collinear hn)
  have q3 := dist_ne_zero.mpr (ne₁₃_of_not_collinear hn).symm
  constructor
  · intro h
    obtain ⟨k, hk, h1, h2, h3⟩ := podobna_stranice h
    exact ⟨⟨h.angle_eq_all.2.2, h.angle_eq_all.1, h.angle_eq_all.2.1⟩, k, hk, by rw [h2]; field_simp,
      by rw [h3]; field_simp, by rw [h1]; field_simp⟩
  · rintro ⟨-, k, hk, e1, e2, e3⟩
    rw [div_eq_iff q2] at e1
    rw [div_eq_iff q3] at e2
    rw [div_eq_iff q1] at e3
    exact similar_of_dist_mul_eq_dist_mul_eq q1 (by rw [e3]; positivity) (by rw [e1, e3]; ring) (by rw [e2, e3]; ring)
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ ∃ k : ℝ, dist A' B' / dist A B = k := by
  obtain ⟨A, B, C, A', B', C', hn, -, -, h⟩ := prica2
  obtain ⟨-, k, -, -, -, h3⟩ := (enaka_razmerja (A' := A') (B' := B') (C' := C') hn).mp h
  exact ⟨A, B, C, A', B', C', h, k, h3⟩

/-- Razlaga 4 za trikotnika: naj bo drugi trikotnik podoben prvemu z razmerjem k (vse stranice so k-kratne, stranice prvega
niso 0). Vse tri stranice drugega so daljše natanko pri k > 1, krajše natanko pri k < 1, trikotnika sta skladna natanko pri k = 1.
pomozno – orodje (trije primeri za k skupaj) -/
theorem trije_k {P : Type*} [MetricSpace P] {A B C A' B' C' : P} (hAB : A ≠ B) (hBC : B ≠ C) (hCA : C ≠ A) (k : ℝ)
    (h1 : dist A' B' = k * dist A B) (h2 : dist B' C' = k * dist B C) (h3 : dist C' A' = k * dist C A) :
    (1 < k ↔ dist A B < dist A' B' ∧ dist B C < dist B' C' ∧ dist C A < dist C' A') ∧
    (k < 1 ↔ dist A' B' < dist A B ∧ dist B' C' < dist B C ∧ dist C' A' < dist C A) ∧
    (k = 1 ↔ Congruent ![A, B, C] ![A', B', C']) := by
  have q1 := dist_pos.mpr hAB
  have q2 := dist_pos.mpr hBC
  have q3 := dist_pos.mpr hCA
  rw [h1, h2, h3]
  refine ⟨⟨fun h => ⟨by nlinarith, by nlinarith, by nlinarith⟩, fun h => by nlinarith [h.1]⟩,
    ⟨fun h => ⟨by nlinarith, by nlinarith, by nlinarith⟩, fun h => by nlinarith [h.1]⟩, fun h => ?_, fun h => ?_⟩
  · rw [h, one_mul] at h1 h2 h3
    exact EuclideanGeometry.side_side_side h1.symm h2.symm h3.symm
  · have := h.dist_eq 0 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, h1] at this
    exact mul_right_cancel₀ q1.ne' (by linarith)

/-- Razlaga 4: pri k > 1 je drugi trikotnik povečava: vsaka njegova stranica je daljša od ustrezne (in obratno).
trditev: MAT-OS-9/podobni-trikotniki#k-povecava
besedilo: »$k > 1$: drugi trikotnik je povečava.« -/
theorem k_povecava {P : Type*} [MetricSpace P] {A B C A' B' C' : P} (hAB : A ≠ B) (hBC : B ≠ C) (hCA : C ≠ A) (k : ℝ)
    (h1 : dist A' B' = k * dist A B) (h2 : dist B' C' = k * dist B C) (h3 : dist C' A' = k * dist C A) :
    1 < k ↔ dist A B < dist A' B' ∧ dist B C < dist B' C' ∧ dist C A < dist C' A' := (trije_k hAB hBC hCA k h1 h2 h3).1
example := k_povecava (A := (0:ℂ)) (B := 1) (C := Complex.I) (A' := (2:ℝ) • (0:ℂ)) (B' := (2:ℝ) • (1:ℂ))
  (C' := (2:ℝ) • Complex.I) zero_ne_one (by simp [Complex.ext_iff]) Complex.I_ne_zero 2 ((povecava 0 0 0 2 two_pos).2 _ _)
  ((povecava 0 0 0 2 two_pos).2 _ _) ((povecava 0 0 0 2 two_pos).2 _ _)

/-- Razlaga 4: pri k < 1 je drugi trikotnik pomanjšava: vsaka njegova stranica je krajša od ustrezne (in obratno).
trditev: MAT-OS-9/podobni-trikotniki#k-pomanjsava
besedilo: »$k < 1$: drugi trikotnik je pomanjšava.« -/
theorem k_pomanjsava {P : Type*} [MetricSpace P] {A B C A' B' C' : P} (hAB : A ≠ B) (hBC : B ≠ C) (hCA : C ≠ A) (k : ℝ)
    (h1 : dist A' B' = k * dist A B) (h2 : dist B' C' = k * dist B C) (h3 : dist C' A' = k * dist C A) :
    k < 1 ↔ dist A' B' < dist A B ∧ dist B' C' < dist B C ∧ dist C' A' < dist C A := (trije_k hAB hBC hCA k h1 h2 h3).2.1
example := k_pomanjsava (A := (0:ℂ)) (B := 1) (C := Complex.I) (A' := (1/2:ℝ) • (0:ℂ)) (B' := (1/2:ℝ) • (1:ℂ))
  (C' := (1/2:ℝ) • Complex.I) zero_ne_one (by simp [Complex.ext_iff]) Complex.I_ne_zero (1/2)
  ((povecava 0 0 0 (1/2) (by norm_num)).2 _ _) ((povecava 0 0 0 (1/2) (by norm_num)).2 _ _)
  ((povecava 0 0 0 (1/2) (by norm_num)).2 _ _)

/-- Razlaga 4: k = 1 natanko tedaj, ko sta trikotnika skladna (`Congruent`: vse ustrezne razdalje so enake).
trditev: MAT-OS-9/podobni-trikotniki#k-skladnost
besedilo: »$k = 1$: trikotnika sta skladna.« -/
theorem k_skladnost {P : Type*} [MetricSpace P] {A B C A' B' C' : P} (hAB : A ≠ B) (hBC : B ≠ C) (hCA : C ≠ A) (k : ℝ)
    (h1 : dist A' B' = k * dist A B) (h2 : dist B' C' = k * dist B C) (h3 : dist C' A' = k * dist C A) :
    k = 1 ↔ Congruent ![A, B, C] ![A', B', C'] := (trije_k hAB hBC hCA k h1 h2 h3).2.2
example := k_skladnost (A := (0:ℂ)) (B := 1) (C := Complex.I) (A' := (0:ℂ)) (B' := 1) (C' := Complex.I)
  zero_ne_one (by simp [Complex.ext_iff]) Complex.I_ne_zero 1 (by rw [one_mul]) (by rw [one_mul])
  (by rw [one_mul])

/-- Razlaga 4: pri stranici a > 0 je k > 1 povečava (ka > a), k < 1 pomanjšava (ka < a), k = 1 skladnost
(ka = a).
trditev: MAT-OS-9/podobni-trikotniki#razmerje-k
besedilo: »$k > 1$: drugi trikotnik je povečava. - $k < 1$: drugi trikotnik je pomanjšava. - $k = 1$: trikotnika sta skladna.« -/
theorem razmerje_k (a k : ℝ) (ha : 0 < a) :
    (1 < k → a < k * a) ∧ (k < 1 → k * a < a) ∧ (k = 1 → k * a = a) := by
  refine ⟨fun h => by nlinarith, fun h => by nlinarith, fun h => by rw [h, one_mul]⟩
/-- Predpostavke trditve `razmerje_k` se dajo izpolniti. -/
example := ((razmerje_k 3 2 (by norm_num)).1) (by norm_num)

/-- Razlaga 5: množenje s k > 0 ohrani vrstni red stranic (najkrajša ostane najkrajša).
trditev: MAT-OS-9/podobni-trikotniki#vrstni-red
besedilo: »Najkrajša stranica ustreza najkrajši, najdaljša najdaljši.« -/
theorem vrstni_red (a b k : ℝ) (hk : 0 < k) : a < b ↔ k * a < k * b := (mul_lt_mul_iff_right₀ hk).symm
/-- Predpostavke trditve `vrstni_red` se dajo izpolniti. -/
example := vrstni_red 3 4 2 (by norm_num)

/-! ## Razlaga 6: izreki o podobnosti -/

/-- Razlaga 6 (KK): če se ujemata dva para kotov, sta trikotnika podobna.
trditev: MAT-OS-9/podobni-trikotniki#kk
besedilo: »Dovolj je eno od naslednjega: - **KK:** dva para ustreznih kotov sta skladna.« -/
theorem kk {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {a b c a' b' c' : P} (hnc : ¬ Collinear ℝ {a, b, c})
    (h₁ : ∠ a b c = ∠ a' b' c') (h₂ : ∠ b c a = ∠ b' c' a') : ![a, b, c] ∼ ![a', b', c'] :=
  similar_of_angle_angle hnc h₁ h₂
/-- Predpostavke trditve `kk` se dajo izpolniti. -/
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨A, B, C, A', B', C', hn, -, -, h⟩ := prica2
  exact ⟨A, B, C, A', B', C', kk hn h.angle_eq_all.1 h.angle_eq_all.2.1⟩

/-- Pomožno: (0, 0), (1, 0), (0, 1) niso kolinearne (trikotnik v ravnini obstaja).
pomozno – priča, da nekolinearen trikotnik v ravnini obstaja (za primer izpolnljivosti); ni v besedilu lekcije -/
theorem trikotnik_ravnina : ¬ Collinear ℝ ({!₂[0, 0], !₂[1, 0], !₂[0, 1]} : Set R2) := by
  rw [collinear_iff_of_mem (p₀ := !₂[0, 0]) (by simp)]
  rintro ⟨v, hv⟩
  obtain ⟨r1, h1⟩ := hv !₂[1, 0] (by simp)
  obtain ⟨r2, h2⟩ := hv !₂[0, 1] (by simp)
  have a0 := congrArg (fun p : R2 => p 0) h1
  have a1 := congrArg (fun p : R2 => p 1) h1
  have b0 := congrArg (fun p : R2 => p 0) h2
  have b1 := congrArg (fun p : R2 => p 1) h2
  simp at a0 a1 b0 b1
  rcases a1 with h | h
  · rw [h] at a0; norm_num at a0
  · rw [h] at b1; norm_num at b1

/-- Predpostavke `kk` se dajo izpolniti (isti nekolinearen trikotnik dvakrat). -/
example : ¬ Collinear ℝ ({!₂[0, 0], !₂[1, 0], !₂[0, 1]} : Set R2) ∧
    ∠ (!₂[0, 0] : R2) !₂[1, 0] !₂[0, 1] = ∠ (!₂[0, 0] : R2) !₂[1, 0] !₂[0, 1] ∧
    ∠ (!₂[1, 0] : R2) !₂[0, 1] !₂[0, 0] = ∠ (!₂[1, 0] : R2) !₂[0, 1] !₂[0, 0] :=
  ⟨trikotnik_ravnina, rfl, rfl⟩

/-- Razlaga 6, Premisli, Bolj natančno: v trikotniku je vsota kotov π (180°), zato se pri dveh parih
skladnih kotov ujema tudi tretji kot.
trditev: MAT-OS-9/podobni-trikotniki#tretji-kot
besedilo: »Če se ujemata dva para kotov, se ujema tudi tretji.« -/
theorem tretji_kot {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {a b c a' b' c' : P} (hab : b ≠ a) (hab' : b' ≠ a')
    (h₁ : ∠ a b c = ∠ a' b' c') (h₂ : ∠ b c a = ∠ b' c' a') : ∠ c a b = ∠ c' a' b' := by
  have s := angle_add_angle_add_angle_eq_pi c hab
  have s' := angle_add_angle_add_angle_eq_pi c' hab'
  linarith
/-- Predpostavke trditve `tretji_kot` se dajo izpolniti. -/
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ ∠ C A B = ∠ C' A' B' := by
  obtain ⟨A, B, C, A', B', C', hn, -, hs, h⟩ := prica2
  have h1 : B ≠ A := (ne₁₂_of_not_collinear hn).symm
  have h2 : B' ≠ A' := fun e => by have := hs.2.2; rw [e, dist_self] at this; norm_num at this
  exact ⟨A, B, C, A', B', C', h, tretji_kot h1 h2 h.angle_eq_all.1 h.angle_eq_all.2.1⟩

/-- Razlaga 6, Premisli (v stopinjah): γ = 180° − α − β, zato α = α', β = β' ⇒ γ = γ'.
trditev: MAT-OS-9/podobni-trikotniki#tretji-kot-stopinje
besedilo: »Vsota kotov v trikotniku je $180^\circ$, zato je tretji kot $\gamma = 180^\circ - \alpha - \beta$.« -/
theorem tretji_kot_stopinje (α β γ α' β' γ' : ℝ) (h : α + β + γ = 180) (h' : α' + β' + γ' = 180)
    (h₁ : α = α') (h₂ : β = β') : γ = 180 - α - β ∧ γ = γ' := ⟨by linarith, by linarith⟩
/-- Predpostavke trditve `tretji_kot_stopinje` se dajo izpolniti. -/
example := tretji_kot_stopinje 90 35 55 90 35 55 (by norm_num) (by norm_num) rfl rfl

/-- Razlaga 6 (SSS): če so vse tri stranice pomnožene z istim k > 0 (a'/a = b'/b = c'/c = k), sta
trikotnika podobna.
trditev: MAT-OS-9/podobni-trikotniki#sss
besedilo: »**SSS:** vsi trije pari ustreznih stranic so v istem razmerju: $\dfrac{a'}{a} = \dfrac{b'}{b} = \dfrac{c'}{c}$.« -/
theorem sss {P : Type*} [MetricSpace P] {a b c a' b' c' : P} (hab : a ≠ b) (k : ℝ) (hk : 0 < k)
    (h1 : dist a' b' = k * dist a b) (h2 : dist b' c' = k * dist b c) (h3 : dist c' a' = k * dist c a) :
    ![a, b, c] ∼ ![a', b', c'] := by
  have hd : dist a b ≠ 0 := dist_ne_zero.mpr hab
  have hd' : dist a' b' ≠ 0 := by rw [h1]; exact mul_ne_zero hk.ne' hd
  refine similar_of_dist_mul_eq_dist_mul_eq hd hd' ?_ ?_
  · rw [h1, h2]; ring
  · rw [h1, h3]; ring
/-- Predpostavke trditve `sss` se dajo izpolniti. -/
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨A, B, C, A', B', C', hn, -, -, h⟩ := prica2
  obtain ⟨k, hk, h1, h2, h3⟩ := podobna_stranice h
  exact ⟨A, B, C, A', B', C', sss (ne₁₂_of_not_collinear hn) k hk h1 h2 h3⟩

/-- Razlaga 6 (SKS): dva para stranic v istem razmerju k > 0 in skladen kot med njima ⇒ podobna.
trditev: MAT-OS-9/podobni-trikotniki#sks
besedilo: »**SKS:** dva para ustreznih stranic sta v istem razmerju in kota, ki ju stranici oklepata, sta skladna.« -/
theorem sks {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {a b c a' b' c' : P} (hnc : ¬ Collinear ℝ {a, b, c})
    (hnc' : ¬ Collinear ℝ {a', b', c'}) (k : ℝ) (h1 : dist a' b' = k * dist a b)
    (h2 : dist b' c' = k * dist b c) (hk : ∠ a b c = ∠ a' b' c') : ![a, b, c] ∼ ![a', b', c'] := by
  refine similar_of_side_angle_side hnc hnc' hk ?_
  rw [h1, h2]; ring
/-- Predpostavke trditve `sks` se dajo izpolniti. -/
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨A, B, C, A', B', C', hn, -, -, h⟩ := prica2
  obtain ⟨k, hk, h1, h2, h3⟩ := podobna_stranice h
  exact ⟨A, B, C, A', B', C', sks hn (nekolinearna_podobna hn h) k h1 h2 h.angle_eq_all.1⟩

/-- Razlaga 6 (SsK): stranici |AB|, |BC| v istem razmerju k > 0 in skladna kota pri A in A', ki ležita nasproti daljši od njiju
(|AB| ≤ |BC|), dajo podobna trikotnika. Dokaz: po kosinusnem izreku je |AC| edina pozitivna rešitev kvadratne enačbe.
trditev: MAT-OS-9/podobni-trikotniki#ssk
besedilo: »**SsK:** dva para ustreznih stranic sta v istem razmerju in kota, ki ležita nasproti daljši od teh dveh stranic, sta skladna.« -/
theorem ssk {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {A B C A' B' C' : P} (hn : ¬ Collinear ℝ ({A, B, C} : Set P)) (hAC' : A' ≠ C') (k : ℝ) (hk : 0 < k)
    (h1 : dist A' B' = k * dist A B) (h2 : dist B' C' = k * dist B C) (h : ∠ B A C = ∠ B' A' C')
    (hdalj : dist A B ≤ dist B C) : (![A, B, C] ∼ ![A', B', C']) := by
  have l1 := EuclideanGeometry.law_cos B A C
  have l2 := EuclideanGeometry.law_cos B' A' C'
  have hb : 0 < dist A C := dist_pos.mpr (ne₁₃_of_not_collinear hn)
  have hb' : 0 < dist A' C' := dist_pos.mpr hAC'
  rw [dist_comm B A, dist_comm C A] at l1
  rw [dist_comm B' A', dist_comm C' A', ← h, h1, h2] at l2
  have key : dist A' C' = k * dist A C := by
    by_contra hne
    have e : (dist A' C' - k * dist A C) * (dist A' C' + k * dist A C - 2 * k * dist A B * Real.cos (∠ B A C)) = 0 := by
      linear_combination k ^ 2 * l1 - l2
    have hsum := (mul_eq_zero.mp e).resolve_left (sub_ne_zero.mpr hne)
    have hprod : dist A' C' * (k * dist A C) = k ^ 2 * (dist A B * dist A B - dist B C * dist B C) := by
      linear_combination k ^ 2 * l1 + k * dist A C * hsum
    have q1 : dist A B * dist A B - dist B C * dist B C ≤ 0 := by nlinarith [dist_nonneg (x := A) (y := B)]
    nlinarith [mul_pos hb' (mul_pos hk hb), mul_nonneg (sq_nonneg k) (neg_nonneg.mpr q1)]
  exact sss (ne₁₂_of_not_collinear hn) k hk h1 h2 (by rw [dist_comm C' A', dist_comm C A]; exact key)
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨A, B, C, A', B', C', hn, hs, -, h⟩ := prica 5 4 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨k, hk, h1, h2, h3⟩ := podobna_stranice h
  have a := h.angle_eq_all.2.2
  rw [EuclideanGeometry.angle_comm C A B, EuclideanGeometry.angle_comm C' A' B'] at a
  have d : dist A B ≤ dist B C := by rw [hs.1, hs.2.2]; norm_num
  exact ⟨A, B, C, A', B', C', ssk hn (ne₁₃_of_not_collinear (nekolinearna_podobna hn h)) k hk h1 h2 a d⟩

/-- Ploščina trikotnika ABC: polovica zmnožka stranic AB in AC ter sinusa kota med njima (= stranica · višina : 2, glej
`pl_visina`). -/
noncomputable def pl {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    (A B C : P) : ℝ := dist A B * dist A C * Real.sin (∠ B A C) / 2

/-- Ploščina `pl` je res stranica · višina : 2: če je D na premici AB in CD ⊥ AB, je pl = |AB|·|CD|/2.
pomozno – orodje (povezava s šolskim obrazcem za ploščino) -/
theorem pl_visina {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {A B C D : P} (h1 : D ∈ line[ℝ, A, B]) (h2 : inner ℝ (C -ᵥ D) (B -ᵥ A) = 0) :
    pl A B C = dist A B * dist C D / 2 := by
  have vis : ∀ (u w : V) (t : ℝ), inner ℝ w u = 0 →
      Real.sin (InnerProductGeometry.angle u (w + t • u)) * (‖u‖ * ‖w + t • u‖) = ‖u‖ * ‖w‖ := fun u w t h => by
    have h' : inner ℝ u w = 0 := by rw [real_inner_comm]; exact h
    rw [InnerProductGeometry.sin_angle_mul_norm_mul_norm]
    simp only [inner_add_left, inner_add_right, inner_smul_left, inner_smul_right, h, h', real_inner_self_eq_norm_sq,
      RCLike.conj_to_real]
    exact (Real.sqrt_eq_iff_eq_sq (by nlinarith [sq_nonneg (‖u‖ * ‖w‖)]) (by positivity)).mpr (by ring)
  obtain ⟨t, rfl⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp h1
  have e : C -ᵥ A = (C -ᵥ AffineMap.lineMap A B t) + t • (B -ᵥ A) := by
    rw [← AffineMap.lineMap_vsub_left, vsub_add_vsub_cancel]
  have := vis _ _ t h2
  rw [← e, ← dist_eq_norm_vsub', ← dist_eq_norm_vsub', ← dist_eq_norm_vsub] at this
  rw [pl, EuclideanGeometry.angle, ← this]; ring

/-- Podobna trikotnika z razmerjem k: obseg je k-kraten, ploščina k²-kratna.
pomozno – orodje (skupno za obseg in ploščino) -/
theorem obs_pl {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {A B C A' B' C' : P} (h : (![A, B, C] ∼ ![A', B', C'])) (hAB : A ≠ B) (k : ℝ) (hk : dist A' B' / dist A B = k) :
    obs A' B' C' = k * obs A B C ∧ pl A' B' C' = k ^ 2 * pl A B C := by
  obtain ⟨r, -, h1, h2, h3⟩ := podobna_stranice h
  have q := dist_ne_zero.mpr hAB
  obtain rfl : r = k := by rw [← hk, h1]; field_simp
  have a := h.angle_eq_all.2.2
  rw [EuclideanGeometry.angle_comm C A B, EuclideanGeometry.angle_comm C' A' B'] at a
  refine ⟨by rw [obs, obs, h1, h2, h3]; ring, ?_⟩
  rw [pl, pl, ← a, h1, dist_comm A' C', h3, dist_comm C A]; ring

/-! ## Razlaga 7: obseg -/

/-- Razlaga 7, Povzetek, Preveri se 3: o' = ka + kb + kc = k(a + b + c) = k·o.
trditev: MAT-OS-9/podobni-trikotniki#obseg
besedilo: »Če je razmerje podobnosti $k$, so v razmerju $k$ vse ustrezne dolžine, torej tudi obsega: $o' = k \cdot o$.« -/
theorem obseg (a b c k : ℝ) : k * a + k * b + k * c = k * (a + b + c) := by ring

/-- Razlaga 7: o = 3 + 4 + 5 = 12, o' = 6 + 8 + 10 = 24 = 2·12.
trditev: MAT-OS-9/podobni-trikotniki#obseg-letak
besedilo: »Pri nalepki in letaku je $o = 12\,\text{cm}$ in $o' = 24\,\text{cm}$.« -/
theorem obseg_letak : (3:ℝ) + 4 + 5 = 12 ∧ (6:ℝ) + 8 + 10 = 24 ∧ (2:ℝ) * 12 = 24 := by norm_num

/-- Razlaga 7 (simulacija): slika trikotnika pri povečavi vseh točk s k med 0,5 in 2: vsaka stranica je k-kratnik prvotne, pri
k < 1 krajša, koti in s tem oblika ostanejo enaki (trikotnika sta podobna).
trditev: MAT-OS-9/podobni-trikotniki#drsnik
besedilo: »Opazuj, da je vsaka stranica slike $k$-kratnik ustrezne stranice prvotnega lika (pri $k < 1$ je krajša), oblika pa ostane enaka.« -/
theorem drsnik {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] (A B C : V) (hn : ¬ Collinear ℝ ({A, B, C} : Set V))
    (k : ℝ) (h1 : 0.5 ≤ k) (_h2 : k ≤ 2) :
    (dist (k • A) (k • B) = k * dist A B ∧ dist (k • B) (k • C) = k * dist B C ∧ dist (k • C) (k • A) = k * dist C A) ∧
    (k < 1 → dist (k • A) (k • B) < dist A B ∧ dist (k • B) (k • C) < dist B C ∧ dist (k • C) (k • A) < dist C A) ∧
    (∠ (k • A) (k • B) (k • C) = ∠ A B C ∧ ∠ (k • B) (k • C) (k • A) = ∠ B C A ∧ ∠ (k • C) (k • A) (k • B) = ∠ C A B) ∧
    (![A, B, C] ∼ ![k • A, k • B, k • C]) := by
  obtain ⟨h, hd⟩ := povecava A B C k (by linarith)
  exact ⟨⟨hd _ _, hd _ _, hd _ _⟩, (trije_k (ne₁₂_of_not_collinear hn) (ne₂₃_of_not_collinear hn)
    (ne₁₃_of_not_collinear hn).symm k (hd _ _) (hd _ _) (hd _ _)).2.1.mp,
    ⟨h.angle_eq_all.1.symm, h.angle_eq_all.2.1.symm, h.angle_eq_all.2.2.symm⟩, h⟩
example := ((drsnik _ _ _ trikotnik_ravnina 0.75 (by norm_num) (by norm_num)).2.1) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1 (obrazec): če so vse tri stranice v istem razmerju a'/a = b'/b = c'/c = k > 0, sta trikotnika podobna (SSS) in je
obseg o' = k·o.
trditev: MAT-OS-9/podobni-trikotniki#primer1-obrazec
besedilo: »SSS: $\dfrac{a'}{a} = \dfrac{b'}{b} = \dfrac{c'}{c} = k$; obseg $o' = k \cdot o$« -/
theorem primer1_obrazec {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {A B C A' B' C' : P} (hn : ¬ Collinear ℝ ({A, B, C} : Set P)) (k : ℝ) (hk : 0 < k)
    (h1 : dist B' C' / dist B C = k) (h2 : dist C' A' / dist C A = k) (h3 : dist A' B' / dist A B = k) :
    (![A, B, C] ∼ ![A', B', C']) ∧ obs A' B' C' = k * obs A B C := by
  rw [div_eq_iff (dist_ne_zero.mpr (ne₂₃_of_not_collinear hn))] at h1
  rw [div_eq_iff (dist_ne_zero.mpr (ne₁₃_of_not_collinear hn).symm)] at h2
  have h3' := h3
  rw [div_eq_iff (dist_ne_zero.mpr (ne₁₂_of_not_collinear hn))] at h3'
  have s := sss (ne₁₂_of_not_collinear hn) k hk h3' h1 h2
  exact ⟨s, (obs_pl s (ne₁₂_of_not_collinear hn) k h3).1⟩
example : ∃ A B C A' B' C' : ℂ, obs A' B' C' = 2 * obs A B C := by
  obtain ⟨A, B, C, A', B', C', hn, s, s', -⟩ := prica2
  have h1 : dist B' C' / dist B C = 2 := by rw [s'.1, s.1]; norm_num
  have h2 : dist C' A' / dist C A = 2 := by rw [s'.2.1, s.2.1]; norm_num
  have h3 : dist A' B' / dist A B = 2 := by rw [s'.2.2, s.2.2]; norm_num
  exact ⟨A, B, C, A', B', C', (primer1_obrazec hn 2 two_pos h1 h2 h3).2⟩

/-- Primer 1, korak 2: razmerja ustreznih stranic nalepke (3, 4, 5) in plakata (36, 48, 60) so 36/3 = 48/4 = 60/5 = 12.
trditev: MAT-OS-9/podobni-trikotniki#primer1-razmerja
besedilo: »Razmerja: $\dfrac{36}{3} = 12$, $\dfrac{48}{4} = 12$, $\dfrac{60}{5} = 12$.« -/
theorem primer1_razmerja {P : Type*} [MetricSpace P] {A B C A' B' C' : P} (s : Stranice A B C 3 4 5)
    (s' : Stranice A' B' C' 36 48 60) : dist B' C' / dist B C = 36 / 3 ∧ dist C' A' / dist C A = 48 / 4 ∧
      dist A' B' / dist A B = 60 / 5 ∧ (36:ℝ) / 3 = 12 ∧ (48:ℝ) / 4 = 12 ∧ (60:ℝ) / 5 = 12 := by
  rw [s.1, s.2.1, s.2.2, s'.1, s'.2.1, s'.2.2]; norm_num

/-- Trikotnika 3, 4, 5 in 36, 48, 60 obstajata.
pomozno – orodje za izpolnljivost -/
theorem prica12 : ∃ A B C A' B' C' : ℂ, Stranice A B C 3 4 5 ∧ Stranice A' B' C' 36 48 60 := by
  obtain ⟨A, B, C, -, h⟩ := obstoj 3 4 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨A', B', C', -, h'⟩ := obstoj 36 48 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, A', B', C', h, h'⟩
example : ∃ A B C A' B' C' : ℂ, Stranice A B C 3 4 5 ∧ Stranice A' B' C' 36 48 60 ∧ dist B' C' / dist B C = 36 / 3 := by
  obtain ⟨A, B, C, A', B', C', s, s'⟩ := prica12
  exact ⟨A, B, C, A', B', C', s, s', (primer1_razmerja s s').1⟩

/-- Primer 1, korak 3: trikotnika s stranicami 3, 4, 5 in 36, 48, 60 sta po izreku SSS podobna; edini faktor k je 12.
trditev: MAT-OS-9/podobni-trikotniki#primer1-sss
besedilo: »Vsa tri razmerja so enaka, zato sta trikotnika po izreku SSS podobna, $k = 12$.« -/
theorem primer1_sss {P : Type*} [MetricSpace P] {A B C A' B' C' : P} (s : Stranice A B C 3 4 5)
    (s' : Stranice A' B' C' 36 48 60) : (![A, B, C] ∼ ![A', B', C']) ∧
      ∀ k : ℝ, dist A' B' = k * dist A B ∧ dist B' C' = k * dist B C ∧ dist C' A' = k * dist C A ↔ k = 12 := by
  obtain ⟨a1, a2, a3⟩ := s
  obtain ⟨b1, b2, b3⟩ := s'
  refine ⟨sss (fun e => ?_) 12 (by norm_num) (by rw [b3, a3]; norm_num) (by rw [b1, a1]; norm_num)
    (by rw [b2, a2]; norm_num), fun k => ?_⟩
  · rw [e, dist_self] at a3; norm_num at a3
  · rw [a1, a2, a3, b1, b2, b3]
    exact ⟨fun h => by linarith [h.1], fun h => by rw [h]; norm_num⟩
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨A, B, C, A', B', C', s, s'⟩ := prica12
  exact ⟨A, B, C, A', B', C', (primer1_sss s s').1⟩

/-- Primer 1: 36/3 = 48/4 = 60/5 = 12; edini k z 36 = 3k, 48 = 4k, 60 = 5k je 12 (SSS); o = 12, o' = 144
= 12·12.
trditev: MAT-OS-9/podobni-trikotniki#primer1
besedilo: »Obsega: $o = 3 + 4 + 5 = 12\,\text{cm}$ in $o' = 36 + 48 + 60 = 144\,\text{cm}$. Res je $o' = k \cdot o = 12 \cdot 12 = 144$ ✓.« -/
theorem primer1 (k : ℝ) :
    (36:ℝ) / 3 = 12 ∧ (48:ℝ) / 4 = 12 ∧ (60:ℝ) / 5 = 12 ∧ ((36 = k * 3 ∧ 48 = k * 4 ∧ 60 = k * 5) ↔ k = 12) ∧
      (3:ℝ) + 4 + 5 = 12 ∧ (36:ℝ) + 48 + 60 = 144 ∧ (12:ℝ) * 12 = 144 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ⟨fun h => by linarith [h.1], ?_⟩, by norm_num, by norm_num,
    by norm_num⟩
  rintro rfl
  norm_num

/-- Primer 2 (obrazec): pri podobnih trikotnikih je k = a'/a, nato b' = k·b in c' = k·c (a > 0).
trditev: MAT-OS-9/podobni-trikotniki#primer2-obrazec
besedilo: »$k = \dfrac{a'}{a}$, nato $b' = k \cdot b$ in $c' = k \cdot c$« -/
theorem primer2_obrazec {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {a b c a' b' c' : ℝ}
    (h : (![A, B, C] ∼ ![A', B', C'])) (s : Stranice A B C a b c) (s' : Stranice A' B' C' a' b' c') (ha : 0 < a) :
    ∃ k : ℝ, k = a' / a ∧ b' = k * b ∧ c' = k * c := by
  obtain ⟨k, -, h1, h2, h3⟩ := k_stranic h s s'
  exact ⟨k, by rw [h1]; field_simp, h2, h3⟩
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ ∃ k : ℝ, k = (2 * 3) / 3 ∧ 2 * 4 = k * 4 ∧ 2 * 5 = k * 5 := by
  obtain ⟨A, B, C, A', B', C', -, s, s', h⟩ := prica2
  exact ⟨A, B, C, A', B', C', h, primer2_obrazec h s s' (by norm_num)⟩

/-- Podobna trikotnika 4, 6, 8 in 10, 15, 20 obstajata.
pomozno – orodje za izpolnljivost -/
theorem prica10 : ∃ A B C A' B' C' : ℂ, Stranice A B C 4 6 8 ∧ Stranice A' B' C' 10 15 20 ∧ (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨A, B, C, A', B', C', -, s, s', h⟩ := prica 4 6 8 2.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, A', B', C', s, by norm_num at s' ⊢; exact s', h⟩

/-- Primer 2, korak 1: iz a = 4, a' = 10 pri podobnih trikotnikih je razmerje podobnosti k = 10/4 = 2,5 (za vse pare stranic).
trditev: MAT-OS-9/podobni-trikotniki#primer2-k
besedilo: »Razmerje podobnosti dobimo iz para, ki ga poznamo v celoti: $k = \dfrac{10}{4} = 2{,}5$.« -/
theorem primer2_k {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {b' c' : ℝ} (h : (![A, B, C] ∼ ![A', B', C']))
    (s : Stranice A B C 4 6 8) (s' : Stranice A' B' C' 10 b' c') :
    (∀ k : ℝ, dist B' C' = k * dist B C → k = 10 / 4) ∧ (10:ℝ) / 4 = 2.5 ∧ b' = 10 / 4 * 6 ∧ c' = 10 / 4 * 8 := by
  obtain ⟨k, -, h1, h2, h3⟩ := k_stranic h s s'
  obtain rfl : k = 10 / 4 := by linarith
  refine ⟨fun r hr => ?_, by norm_num, h2, h3⟩
  rw [s'.1, s.1] at hr; linarith
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ (15:ℝ) = 10 / 4 * 6 := by
  obtain ⟨A, B, C, A', B', C', s, s', h⟩ := prica10
  exact ⟨A, B, C, A', B', C', h, (primer2_k h s s').2.2.1⟩

/-- Primer 2, korak 2: ustrezni par b, b' ima isto razmerje 2,5 kot a, a', zato b' = 2,5·6 = 15.
trditev: MAT-OS-9/podobni-trikotniki#primer2-b
besedilo: »Vse ustrezne stranice so v istem razmerju, zato vsako pomnožimo s $k$: $b' = 2{,}5 \cdot 6 = 15\,\text{cm}$.« -/
theorem primer2_b {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {b' c' : ℝ} (h : (![A, B, C] ∼ ![A', B', C']))
    (s : Stranice A B C 4 6 8) (s' : Stranice A' B' C' 10 b' c') :
    (dist B' C' = 2.5 * dist B C ∧ dist C' A' = 2.5 * dist C A ∧ dist A' B' = 2.5 * dist A B) ∧ b' = 2.5 * 6 ∧ b' = 15 := by
  obtain ⟨-, e, h2, h3⟩ := primer2_k h s s'
  rw [s.1, s.2.1, s.2.2, s'.1, s'.2.1, s'.2.2, h2, h3]; norm_num
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ (15:ℝ) = 2.5 * 6 := by
  obtain ⟨A, B, C, A', B', C', s, s', h⟩ := prica10
  exact ⟨A, B, C, A', B', C', h, (primer2_b h s s').2.1⟩

/-- Primer 2, korak 3: enako je c' = 2,5·8 = 20.
trditev: MAT-OS-9/podobni-trikotniki#primer2-c
besedilo: »Enako: $c' = 2{,}5 \cdot 8 = 20\,\text{cm}$.« -/
theorem primer2_c {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {b' c' : ℝ} (h : (![A, B, C] ∼ ![A', B', C']))
    (s : Stranice A B C 4 6 8) (s' : Stranice A' B' C' 10 b' c') : c' = 2.5 * 8 ∧ c' = 20 := by
  obtain ⟨-, -, -, h3⟩ := primer2_k h s s'
  rw [h3]; norm_num
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ (20:ℝ) = 2.5 * 8 := by
  obtain ⟨A, B, C, A', B', C', s, s', h⟩ := prica10
  exact ⟨A, B, C, A', B', C', h, (primer2_c h s s').1⟩

/-- Primer 2, korak 4: preizkus: 15/6 = 2,5 in 20/8 = 2,5; trikotnik s stranicami 10, 15, 20 je res podoben danemu.
trditev: MAT-OS-9/podobni-trikotniki#primer2-preizkus
besedilo: »Preizkus: $\dfrac{15}{6} = 2{,}5$ in $\dfrac{20}{8} = 2{,}5$ ✓.« -/
theorem primer2_preizkus {P : Type*} [MetricSpace P] {A B C A' B' C' : P} (s : Stranice A B C 4 6 8)
    (s' : Stranice A' B' C' 10 15 20) : (15:ℝ) / 6 = 2.5 ∧ (20:ℝ) / 8 = 2.5 ∧ (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨a1, a2, a3⟩ := s
  obtain ⟨b1, b2, b3⟩ := s'
  refine ⟨by norm_num, by norm_num, sss (fun e => ?_) 2.5 (by norm_num) (by rw [b3, a3]; norm_num)
    (by rw [b1, a1]; norm_num) (by rw [b2, a2]; norm_num)⟩
  rw [e, dist_self] at a3; norm_num at a3
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨A, B, C, A', B', C', s, s', -⟩ := prica10
  exact ⟨A, B, C, A', B', C', (primer2_preizkus s s').2.2⟩

/-- Primer 2: k = 10/4 = 2,5; iz a'/a = b'/b = c'/c pri a = 4, b = 6, c = 8, a' = 10 sledi natanko
b' = 15, c' = 20 (b' = 2,5·6, c' = 2,5·8); preizkus 15/6 = 20/8 = 2,5.
trditev: MAT-OS-9/podobni-trikotniki#primer2
besedilo: »Odgovor: $b' = 15\,\text{cm}$ in $c' = 20\,\text{cm}$.« -/
theorem primer2 (k b' c' : ℝ) :
    ((10 = k * 4 ∧ b' = k * 6 ∧ c' = k * 8) ↔ (k = 2.5 ∧ b' = 15 ∧ c' = 20)) ∧ (10:ℝ) / 4 = 2.5 ∧
      (2.5:ℝ) * 6 = 15 ∧ (2.5:ℝ) * 8 = 20 ∧ (15:ℝ) / 6 = 2.5 ∧ (20:ℝ) / 8 = 2.5 := by
  refine ⟨⟨fun ⟨h1, h2, h3⟩ => ?_, fun ⟨h1, h2, h3⟩ => ?_⟩, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩
  · have hk : k = 2.5 := by norm_num; linarith
    subst hk
    refine ⟨rfl, by rw [h2]; norm_num, by rw [h3]; norm_num⟩
  · subst h1 h2 h3
    norm_num

/-- Cena traku: dolžina v cm, pretvorjena v metre (1 m = 100 cm), krat cena za meter. -/
noncomputable def cena (dolzinaCm cenaMeter : ℝ) : ℝ := dolzinaCm / 100 * cenaMeter

/-- Primer 3 (obrazec): k = c'/c, o' = k·o, cena = dolžina v metrih · cena za meter (z oznako `cena`).
trditev: MAT-OS-9/podobni-trikotniki#primer3-obrazec
besedilo: »$k = \dfrac{c'}{c}$, $o' = k \cdot o$, cena $=$ dolžina v metrih $\cdot$ cena za meter« -/
theorem primer3_obrazec {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {a b c a' b' c' : ℝ}
    (h : (![A, B, C] ∼ ![A', B', C'])) (s : Stranice A B C a b c) (s' : Stranice A' B' C' a' b' c') (hc : 0 < c) (e : ℝ) :
    ∃ k : ℝ, k = c' / c ∧ obs A' B' C' = k * obs A B C ∧ cena (obs A' B' C') e = obs A' B' C' / 100 * e := by
  obtain ⟨k, -, h1, h2, h3⟩ := k_stranic h s s'
  refine ⟨k, by rw [h3]; field_simp, ?_, rfl⟩
  rw [obs, obs, s.1, s.2.1, s.2.2, s'.1, s'.2.1, s'.2.2, h1, h2, h3]; ring
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ ∃ k : ℝ, k = (2 * 5) / 5 ∧ obs A' B' C' = k * obs A B C := by
  obtain ⟨A, B, C, A', B', C', -, s, s', h⟩ := prica2
  obtain ⟨k, h1, h2, -⟩ := primer3_obrazec h s s' (by norm_num) 6
  exact ⟨A, B, C, A', B', C', h, k, h1, h2⟩

/-- Nalepka 3, 4, 5 in podoben logotip z najdaljšo stranico 150 obstajata.
pomozno – orodje za izpolnljivost -/
theorem prica30 : ∃ A B C A' B' C' : ℂ, Stranice A B C 3 4 5 ∧ Stranice A' B' C' 90 120 150 ∧ (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨A, B, C, A', B', C', -, s, s', h⟩ := prica 3 4 5 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, A', B', C', s, by norm_num at s' ⊢; exact s', h⟩

/-- Primer 3, korak 1: najdaljši stranici si ustrezata (150 je najdaljša tudi v podobnem trikotniku), zato k = 150/5 = 30.
trditev: MAT-OS-9/podobni-trikotniki#primer3-k
besedilo: »Najdaljša stranica ustreza najdaljši, zato $k = \dfrac{150}{5} = 30$.« -/
theorem primer3_k {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {a' b' : ℝ} (h : (![A, B, C] ∼ ![A', B', C']))
    (s : Stranice A B C 3 4 5) (s' : Stranice A' B' C' a' b' 150) :
    (∀ k : ℝ, dist A' B' = k * dist A B → k = 150 / 5) ∧ (150:ℝ) / 5 = 30 ∧ a' < 150 ∧ b' < 150 ∧
      a' = 30 * 3 ∧ b' = 30 * 4 := by
  obtain ⟨k, -, h1, h2, h3⟩ := k_stranic h s s'
  obtain rfl : k = 30 := by linarith
  refine ⟨fun r hr => ?_, by norm_num, by linarith, by linarith, h1, h2⟩
  rw [s'.2.2, s.2.2] at hr; linarith
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ (90:ℝ) = 30 * 3 := by
  obtain ⟨A, B, C, A', B', C', s, s', h⟩ := prica30
  exact ⟨A, B, C, A', B', C', h, (primer3_k h s s').2.2.2.2.1⟩

/-- Primer 3, korak 2: obseg nalepke je o = 3 + 4 + 5 = 12, obseg podobnega logotipa o' = 30·o = 360.
trditev: MAT-OS-9/podobni-trikotniki#primer3-obseg
besedilo: »Obseg nalepke je $o = 3 + 4 + 5 = 12\,\text{cm}$. Ker se vse dolžine pomnožijo s $k$, je $o' = 30 \cdot 12 = 360\,\text{cm}$.« -/
theorem primer3_obseg {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {a' b' : ℝ} (h : (![A, B, C] ∼ ![A', B', C']))
    (s : Stranice A B C 3 4 5) (s' : Stranice A' B' C' a' b' 150) : obs A B C = 3 + 4 + 5 ∧ (3:ℝ) + 4 + 5 = 12 ∧
      obs A' B' C' = 30 * obs A B C ∧ obs A' B' C' = 30 * 12 ∧ (30:ℝ) * 12 = 360 := by
  obtain ⟨-, -, -, -, h1, h2⟩ := primer3_k h s s'
  rw [obs, obs, s.1, s.2.1, s.2.2, s'.1, s'.2.1, s'.2.2, h1, h2]; norm_num
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ obs A' B' C' = 30 * 12 := by
  obtain ⟨A, B, C, A', B', C', s, s', h⟩ := prica30
  exact ⟨A, B, C, A', B', C', h, (primer3_obseg h s s').2.2.2.1⟩

/-- Primer 3, korak 3: preizkus po stranicah: a' = 30·3 = 90, b' = 30·4 = 120, vsota 90 + 120 + 150 = 360 je obseg logotipa.
trditev: MAT-OS-9/podobni-trikotniki#primer3-preizkus
besedilo: »Preizkus po stranicah: $30 \cdot 3 = 90$, $30 \cdot 4 = 120$ in $90 + 120 + 150 = 360$ ✓.« -/
theorem primer3_preizkus {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {a' b' : ℝ} (h : (![A, B, C] ∼ ![A', B', C']))
    (s : Stranice A B C 3 4 5) (s' : Stranice A' B' C' a' b' 150) : (a' = 30 * 3 ∧ (30:ℝ) * 3 = 90) ∧
      (b' = 30 * 4 ∧ (30:ℝ) * 4 = 120) ∧ obs A' B' C' = 90 + 120 + 150 ∧ (90:ℝ) + 120 + 150 = 360 := by
  obtain ⟨-, -, -, -, h1, h2⟩ := primer3_k h s s'
  rw [obs, s'.1, s'.2.1, s'.2.2, h1, h2]; norm_num
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ obs A' B' C' = 90 + 120 + 150 := by
  obtain ⟨A, B, C, A', B', C', s, s', h⟩ := prica30
  exact ⟨A, B, C, A', B', C', h, (primer3_preizkus h s s').2.2.1⟩

/-- Primer 3, korak 4: obseg logotipa 360 cm je 3,6 m (1 m = 100 cm).
trditev: MAT-OS-9/podobni-trikotniki#primer3-metri
besedilo: »Cena je podana za meter, zato pretvorimo: $360\,\text{cm} = 3{,}6\,\text{m}$.« -/
theorem primer3_metri {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {a' b' : ℝ} (h : (![A, B, C] ∼ ![A', B', C']))
    (s : Stranice A B C 3 4 5) (s' : Stranice A' B' C' a' b' 150) :
    obs A' B' C' = 360 ∧ obs A' B' C' / 100 = 3.6 ∧ (3.6:ℝ) * 100 = 360 := by
  rw [(primer3_obseg h s s').2.2.2.1]; norm_num
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ obs A' B' C' / 100 = 3.6 := by
  obtain ⟨A, B, C, A', B', C', s, s', h⟩ := prica30
  exact ⟨A, B, C, A', B', C', h, (primer3_metri h s s').2.1⟩

/-- Primer 3, korak 5: cena traku za obseg logotipa po 6 € za meter je 3,6·6 = 21,6 €.
trditev: MAT-OS-9/podobni-trikotniki#primer3-cena
besedilo: »Cena: $3{,}6 \cdot 6 = 21{,}6$, torej $21{,}60\,€$.« -/
theorem primer3_cena {P : Type*} [MetricSpace P] {A B C A' B' C' : P} {a' b' : ℝ} (h : (![A, B, C] ∼ ![A', B', C']))
    (s : Stranice A B C 3 4 5) (s' : Stranice A' B' C' a' b' 150) :
    cena (obs A' B' C') 6 = 3.6 * 6 ∧ (3.6:ℝ) * 6 = 21.6 := by
  rw [cena, (primer3_metri h s s').2.1]; norm_num
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ cena (obs A' B' C') 6 = 3.6 * 6 := by
  obtain ⟨A, B, C, A', B', C', s, s', h⟩ := prica30
  exact ⟨A, B, C, A', B', C', h, (primer3_cena h s s').1⟩

/-- Primer 3: k = 150/5 = 30, o = 12, o' = 30·12 = 360; preizkus 30·3 = 90, 30·4 = 120, 90 + 120 + 150 =
360; 360 cm = 3,6 m; cena 3,6·6 = 21,6 €.
trditev: MAT-OS-9/podobni-trikotniki#primer3
besedilo: »Odgovor: trak stane $21{,}60\,€$.« -/
theorem primer3 :
    (150:ℝ) / 5 = 30 ∧ (3:ℝ) + 4 + 5 = 12 ∧ (30:ℝ) * 12 = 360 ∧ (30:ℝ) * 3 = 90 ∧ (30:ℝ) * 4 = 120 ∧
      (90:ℝ) + 120 + 150 = 360 ∧ (360:ℝ) / 100 = 3.6 ∧ (3.6:ℝ) * 6 = 21.6 := by norm_num

/-- Dva navpična predmeta z vrhom V, podnožjem N in koncem sence K: pravi kot pri N in enak kot sončnega žarka pri K. -/
def Senci {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    (T N K T' N' K' : P) : Prop := T ≠ N ∧ K ≠ N ∧ ∠ T N K = Real.pi / 2 ∧ ∠ T' N' K' = Real.pi / 2 ∧ ∠ N K T = ∠ N' K' T'

/-- Primer 4, korak 1: palica (vrh T, podnožje N, konec sence K) in steber (T', N', K') s senco tvorita pravokotna trikotnika s
še enim enakim kotom (vzporedni žarki), zato sta po izreku KK podobna.
trditev: MAT-OS-9/podobni-trikotniki#primer4-kk
besedilo: »Trikotnika imata pravi kot in še en enak kot, zato sta po izreku KK podobna.« -/
theorem primer4_kk {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {T N K T' N' K' : P} (h : Senci T N K T' N' K') : (![T, N, K] ∼ ![T', N', K']) := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := h
  refine kk (fun hc => ?_) (h3.trans h4.symm) h5
  rcases collinear_iff_eq_or_eq_or_angle_eq_zero_or_angle_eq_pi.mp hc with e | e | e | e
  · exact h1 e
  · exact h2 e
  · rw [h3] at e; linarith [Real.pi_pos]
  · rw [h3] at e; linarith [Real.pi_pos]

/-- Palica 1,5 s senco 2 in steber 9 s senco 12 v ravnini ℂ.
pomozno – orodje za izpolnljivost -/
theorem prica_senci : ∃ T N K T' N' K' : ℂ, Senci T N K T' N' K' ∧ dist T N = 1.5 ∧ dist N K = 2 ∧ dist N' K' = 12 := by
  obtain ⟨h, hd⟩ := povecava (1.5 * Complex.I) 0 (2:ℂ) 6 (by norm_num)
  have r : ∠ (1.5 * Complex.I) (0:ℂ) 2 = Real.pi / 2 := by
    rw [EuclideanGeometry.angle, ← InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two]
    simp [Complex.inner]
  have e : dist (0:ℂ) 2 = 2 := by rw [dist_zero_left]; norm_num
  refine ⟨_, _, _, _, _, _, ⟨by simp; norm_num, by norm_num, r, h.angle_eq_all.1 ▸ r, h.angle_eq_all.2.1⟩, ?_, e, by rw [hd, e]; norm_num⟩
  rw [dist_zero_right, norm_mul, Complex.norm_I]; norm_num
example : ∃ T N K T' N' K' : ℂ, (![T, N, K] ∼ ![T', N', K']) := by
  obtain ⟨T, N, K, T', N', K', h, -⟩ := prica_senci
  exact ⟨T, N, K, T', N', K', primer4_kk h⟩

/-- Primer 4 (obrazec): višini in senci sta v istem razmerju: h/h_p = s/s_p (h = |T'N'|, h_p = |TN|, s = |N'K'|, s_p = |NK|).
trditev: MAT-OS-9/podobni-trikotniki#primer4-obrazec
besedilo: »$\dfrac{h}{h_p} = \dfrac{s}{s_p}$« -/
theorem primer4_obrazec {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {T N K T' N' K' : P} (h : Senci T N K T' N' K') : dist T' N' / dist T N = dist N' K' / dist N K := by
  obtain ⟨k, -, h1, h2, -⟩ := podobna_stranice (primer4_kk h)
  rw [h1, h2, mul_div_assoc, mul_div_assoc, div_self (dist_ne_zero.mpr h.1), div_self (dist_ne_zero.mpr h.2.1.symm)]
example : ∃ T N K T' N' K' : ℂ, dist T' N' / dist T N = dist N' K' / dist N K := by
  obtain ⟨T, N, K, T', N', K', h, -⟩ := prica_senci
  exact ⟨T, N, K, T', N', K', primer4_obrazec h⟩

/-- Primer 4, korak 2: višini si ustrezata in senci si ustrezata (isti faktor); s senco palice 2 in stebra 12 je faktor 12/2 = 6.
trditev: MAT-OS-9/podobni-trikotniki#primer4-senci
besedilo: »Višina ustreza višini, senca senci. Senca stebra je $\dfrac{12}{2} = 6$-krat daljša od sence palice.« -/
theorem primer4_senci {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {T N K T' N' K' : P} (h : Senci T N K T' N' K') (h1 : dist N K = 2) (h2 : dist N' K' = 12) :
    dist N' K' / dist N K = 12 / 2 ∧ (12:ℝ) / 2 = 6 ∧ dist N' K' = 6 * dist N K ∧ dist T' N' = 6 * dist T N := by
  have e := primer4_obrazec h
  rw [h1, h2, div_eq_iff (dist_ne_zero.mpr h.1)] at e
  rw [h1, h2, e]; norm_num
example : ∃ T N K T' N' K' : ℂ, Senci T N K T' N' K' ∧ dist T' N' = 6 * dist T N := by
  obtain ⟨T, N, K, T', N', K', h, -, h1, h2⟩ := prica_senci
  exact ⟨T, N, K, T', N', K', h, (primer4_senci h h1 h2).2.2.2⟩

/-- Primer 4, Premisli (z geometrijo): palica 1,5 s senco 2 in steber s senco 12: senca in višina stebra sta 6-krat večji, h = 9.
trditev: MAT-OS-9/podobni-trikotniki#primer4-steber
besedilo: »Steber je $6$-krat višji od palice, ker je njegova senca $6$-krat daljša.« -/
theorem primer4_steber {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {T N K T' N' K' : P} (h : Senci T N K T' N' K') (h0 : dist T N = 1.5) (h1 : dist N K = 2) (h2 : dist N' K' = 12) :
    dist N' K' = 6 * dist N K ∧ dist T' N' = 6 * dist T N ∧ dist T' N' = 9 := by
  obtain ⟨-, -, h3, h4⟩ := primer4_senci h h1 h2
  exact ⟨h3, h4, by rw [h4, h0]; norm_num⟩
example : ∃ T N K T' N' K' : ℂ, Senci T N K T' N' K' ∧ dist T N = 1.5 ∧ dist N K = 2 ∧ dist N' K' = 12 ∧ dist T' N' = 9 := by
  obtain ⟨T, N, K, T', N', K', h, h0, h1, h2⟩ := prica_senci
  exact ⟨T, N, K, T', N', K', h, h0, h1, h2, (primer4_steber h h0 h1 h2).2.2⟩

/-- Primer 4 in Premisli: h/1,5 = 12/2 ⇔ h = 9 (12/2 = 6, h = 6·1,5 = 9 m).
trditev: MAT-OS-9/podobni-trikotniki#primer4
besedilo: »$h = 6 \cdot 1{,}5\,\text{m} = 9\,\text{m}$.« -/
theorem primer4 (h : ℝ) : (h / 1.5 = 12 / 2 ↔ h = 9) ∧ (12:ℝ) / 2 = 6 ∧ (6:ℝ) * 1.5 = 9 := by
  refine ⟨⟨fun hh => ?_, fun hh => by rw [hh]; norm_num⟩, by norm_num, by norm_num⟩
  norm_num at hh
  linarith

/-! ## Pogoste napake -/

/-- Pogoste napake 2: pri k ≠ 0 je a' = ka ⇔ a = a'/k.
trditev: MAT-OS-9/podobni-trikotniki#obrnjeno
besedilo: »Če je $k = \dfrac{a'}{a}$, potem je $a' = k \cdot a$ in $a = \dfrac{a'}{k}$.« -/
theorem obrnjeno (a a' k : ℝ) (hk : k ≠ 0) : a' = k * a ↔ a = a' / k := by
  rw [eq_div_iff hk, mul_comm]
  exact eq_comm
/-- Predpostavke trditve `obrnjeno` se dajo izpolniti. -/
example := obrnjeno 4 10 2.5 (by norm_num)

/-- Pogoste napake 3: 5 → 15 pomeni k = 3; 3·3 = 9, ne 3 + 10 = 13.
trditev: MAT-OS-9/podobni-trikotniki#sestevanje
besedilo: »Če se stranica $5$ poveča na $15$, se vsaka stranica ne podaljša za $10$, ampak se pomnoži s $3$.« -/
theorem sestevanje : (15:ℝ) / 5 = 3 ∧ (3:ℝ) * 3 = 9 ∧ (3:ℝ) + 10 = 13 ∧ (9:ℝ) ≠ 13 := by norm_num

/-- Pogoste napake 3, Povzetek, Z analogijo: prištevanje istega števila d > 0 spremeni razmerje, če stranici
nista enaki: (a + d)/a ≠ (c + d)/c pri a, c > 0, a ≠ c.
trditev: MAT-OS-9/podobni-trikotniki#pristevanje-splosno
besedilo: »Prištevanje istega števila spremeni obliko.« -/
theorem pristevanje_splosno (a c d : ℝ) (ha : 0 < a) (hc : 0 < c) (hac : a ≠ c) (hd : 0 < d) :
    (a + d) / a ≠ (c + d) / c := by
  rw [Ne, div_eq_div_iff ha.ne' hc.ne']
  intro h
  have : d * (c - a) = 0 := by linarith
  rcases mul_eq_zero.mp this with h' | h'
  · linarith
  · exact hac (by linarith)
/-- Predpostavke trditve `pristevanje_splosno` se dajo izpolniti. -/
example := pristevanje_splosno 3 5 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Z analogijo (recept): prištevanje c > 0 obema sestavinama a ≠ b (b > 0) pokvari razmerje: a/b ≠ (a + c)/(b + c).
trditev: MAT-OS-9/podobni-trikotniki#recept
besedilo: »Če pa vsaki sestavini prišteješ $100\,\text{g}$, se razmerje sestavin pokvari« -/
theorem recept (a b c : ℝ) (hb : 0 < b) (hab : a ≠ b) (hc : 0 < c) :
    a / b ≠ (a + c) / (b + c) := by
  rw [Ne, div_eq_div_iff hb.ne' (by linarith)]
  intro h
  apply hab
  have : c * (a - b) = 0 := by linarith
  rcases mul_eq_zero.mp this with h' | h'
  · linarith
  · linarith
/-- Predpostavke trditve `recept` se dajo izpolniti. -/
example := recept 200 500 100 (by norm_num) (by norm_num) (by norm_num)

/-- Z analogijo (recept 4 → 8 oseb): podvojitev vsake sestavine ohrani razmerje: (2a)/(2b) = a/b.
trditev: MAT-OS-9/podobni-trikotniki#recept-podvojen
besedilo: »Če recept za palačinke za $4$ osebe preračunaš za $8$ oseb, podvojiš **vsako** sestavino: moko, mleko in jajca. Palačinke so enake, le več jih je.« -/
theorem recept_podvojen (a b : ℝ) : (2 * a) / (2 * b) = a / b := by
  rw [mul_div_mul_left a b (by norm_num : (2:ℝ) ≠ 0)]

/-- Pogoste napake 4: eno ujemajoče razmerje, enak obseg ali enakokrakost ne zadoščajo: 4, 6, 8 in 6, 9, 13
(6/4 = 9/6, a 13/8 = 1,625 ≠ 1,5); 3, 4, 5 in 4, 4, 4 (oba obseg 12); 2, 2, 3 in 2, 2, 1 (oba enakokraka);
v nobenem paru ni k, da bi bile vse tri stranice, urejene po velikosti (2, 2, 3 ↔ 1, 2, 2), pomnožene s k. Vsi so trikotniki (trikotniška neenakost).
trditev: MAT-OS-9/podobni-trikotniki#premalo
besedilo: »Eno samo ujemajoče se razmerje stranic, enak obseg ali to, da sta oba trikotnika enakokraka, še ne pomeni podobnosti.« -/
theorem premalo :
    ((6:ℝ) / 4 = 1.5 ∧ (9:ℝ) / 6 = 1.5 ∧ (13:ℝ) / 8 = 1.625 ∧ (1.625:ℝ) ≠ 1.5 ∧
      ¬ ∃ k : ℝ, 6 = k * 4 ∧ 9 = k * 6 ∧ 13 = k * 8) ∧ (13:ℝ) < 6 + 9 ∧
    ((3:ℝ) + 4 + 5 = 4 + 4 + 4 ∧ ¬ ∃ k : ℝ, 4 = k * 3 ∧ 4 = k * 4 ∧ 4 = k * 5) ∧
    ((¬ ∃ k : ℝ, 1 = k * 2 ∧ 2 = k * 2 ∧ 2 = k * 3) ∧ (3:ℝ) < 2 + 2 ∧ (1:ℝ) < 2 + 2) := by
  refine ⟨⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩, by norm_num, ⟨by norm_num, ?_⟩,
    ⟨?_, by norm_num, by norm_num⟩⟩
  · rintro ⟨k, h1, _, h3⟩; linarith
  · rintro ⟨k, h1, h2, _⟩; linarith
  · rintro ⟨k, h1, h2, _⟩; linarith

/-- Pogoste napake 5: pri podobnih trikotnikih z razmerjem k se obseg pomnoži s k, ploščina s k²; za k ≠ 1 obseg ni k²-kraten.
trditev: MAT-OS-9/podobni-trikotniki#obseg-ploscina
besedilo: »Obseg se pomnoži s $k$, ne s $k^2$. S $k^2$ se pomnoži ploščina.« -/
theorem obseg_ploscina {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {A B C A' B' C' : P} (h : (![A, B, C] ∼ ![A', B', C'])) (hAB : A ≠ B) (k : ℝ) (hk : dist A' B' / dist A B = k) :
    obs A' B' C' = k * obs A B C ∧ (0 < k → k ≠ 1 → obs A' B' C' ≠ k ^ 2 * obs A B C) ∧ pl A' B' C' = k ^ 2 * pl A B C := by
  obtain ⟨h1, h2⟩ := obs_pl h hAB k hk
  refine ⟨h1, fun k0 k1 e => k1 ?_, h2⟩
  have ho : 0 < obs A B C := by
    unfold obs; linarith [dist_pos.mpr hAB, dist_nonneg (x := B) (y := C), dist_nonneg (x := C) (y := A)]
  rw [h1] at e
  have := mul_right_cancel₀ ho.ne' e
  exact (mul_left_cancel₀ k0.ne' (by linarith : k * 1 = k * k)).symm
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ obs A' B' C' ≠ 2 ^ 2 * obs A B C := by
  obtain ⟨A, B, C, A', B', C', hn, s, s', h⟩ := prica2
  have hk : dist A' B' / dist A B = 2 := by rw [s'.2.2, s.2.2]; norm_num
  exact ⟨A, B, C, A', B', C', h, ((obseg_ploscina h (ne₁₂_of_not_collinear hn) 2 hk).2.1) (by norm_num) (by norm_num)⟩

/-! ## Povzetek -/

/-- Povzetek 2: pri podobnih trikotnikih je a'/a = b'/b = c'/c = k; k > 1 pomeni povečavo (vse stranice daljše), k < 1
pomanjšavo, k = 1 skladnost.
trditev: MAT-OS-9/podobni-trikotniki#povzetek-k
besedilo: »Razmerje podobnosti $k = \dfrac{a'}{a} = \dfrac{b'}{b} = \dfrac{c'}{c}$; $k > 1$ povečava, $k < 1$ pomanjšava, $k = 1$ skladnost.« -/
theorem povzetek_k {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {A B C A' B' C' : P} (hn : ¬ Collinear ℝ ({A, B, C} : Set P)) (h : (![A, B, C] ∼ ![A', B', C'])) :
    ∃ k : ℝ, (k = dist B' C' / dist B C ∧ dist B' C' / dist B C = dist C' A' / dist C A ∧
      dist C' A' / dist C A = dist A' B' / dist A B) ∧
      (1 < k ↔ dist A B < dist A' B' ∧ dist B C < dist B' C' ∧ dist C A < dist C' A') ∧
      (k < 1 ↔ dist A' B' < dist A B ∧ dist B' C' < dist B C ∧ dist C' A' < dist C A) ∧
      (k = 1 ↔ Congruent ![A, B, C] ![A', B', C']) := by
  obtain ⟨-, k, hk, e1, e2, e3⟩ := (enaka_razmerja hn).mp h
  refine ⟨k, ⟨e1.symm, e1.trans e2.symm, e2.trans e3.symm⟩, ?_⟩
  refine trije_k (ne₁₂_of_not_collinear hn) (ne₂₃_of_not_collinear hn) (ne₁₃_of_not_collinear hn).symm k ?_ ?_ ?_
  · rwa [div_eq_iff (dist_ne_zero.mpr (ne₁₂_of_not_collinear hn))] at e3
  · rwa [div_eq_iff (dist_ne_zero.mpr (ne₂₃_of_not_collinear hn))] at e1
  · rwa [div_eq_iff (dist_ne_zero.mpr (ne₁₃_of_not_collinear hn).symm)] at e2
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ ∃ k : ℝ, k = dist B' C' / dist B C := by
  obtain ⟨A, B, C, A', B', C', hn, -, -, h⟩ := prica2
  obtain ⟨k, h1, -⟩ := povzetek_k hn h
  exact ⟨A, B, C, A', B', C', h, k, h1.1⟩

/-! ## Bolj natančno: izreka o kotih in stranicah -/

/-- Bolj natančno (KK): v trikotniku je γ = π − α − β (180° = π). Če imata trikotnika enaka dva kota, imata enake vse tri in sta
podobna, stranice so sorazmerne (skupni k > 0).
trditev: MAT-OS-9/podobni-trikotniki#zakaj-kk
besedilo: »Ko poznaš dva kota trikotnika, je tretji natanko določen: $\gamma = 180^\circ - \alpha - \beta$. Če imata dva trikotnika enaka dva kota, imata torej enake vse tri. Trikotniki z enakimi koti pa imajo isto obliko, saj je oblika trikotnika določena z njegovimi koti. Razlikujejo se lahko le v velikosti, zato so stranice sorazmerne.« -/
theorem zakaj_kk {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {A B C A' B' C' : P} (hn : ¬ Collinear ℝ ({A, B, C} : Set P)) (hn' : ¬ Collinear ℝ ({A', B', C'} : Set P))
    (h1 : ∠ C A B = ∠ C' A' B') (h2 : ∠ A B C = ∠ A' B' C') :
    ∠ B C A = Real.pi - ∠ C A B - ∠ A B C ∧ ∠ B C A = ∠ B' C' A' ∧ (![A, B, C] ∼ ![A', B', C']) ∧
    ∃ k : ℝ, 0 < k ∧ dist A' B' = k * dist A B ∧ dist B' C' = k * dist B C ∧ dist C' A' = k * dist C A := by
  have s := angle_add_angle_add_angle_eq_pi C (ne₁₂_of_not_collinear hn).symm
  have s' := angle_add_angle_add_angle_eq_pi C' (ne₁₂_of_not_collinear hn').symm
  have e : ∠ B C A = ∠ B' C' A' := by linarith
  have hs := kk hn h2 e
  exact ⟨by linarith, e, hs, podobna_stranice hs⟩
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) := by
  obtain ⟨A, B, C, A', B', C', hn, -, -, h⟩ := prica2
  exact ⟨A, B, C, A', B', C', (zakaj_kk hn (nekolinearna_podobna hn h) h.angle_eq_all.2.2 h.angle_eq_all.1).2.2.1⟩

/-- Bolj natančno (dve razmerji): trikotnik s stranicama 6 in 9 (6/4 = 9/6 = 1,5) in tretjo stranico 13 obstaja, tak s tretjo
stranico 12 tudi; 13/8 = 1,625, zato trikotnik 6, 9, 13 trikotniku 4, 6, 8 ni podoben pri nobenem vrstnem redu oglišč.
trditev: MAT-OS-9/podobni-trikotniki#dve-razmerji
besedilo: »Vzemimo trikotnik $4, 6, 8$. Drugi trikotnik ima prvi dve stranici $6$ in $9$, torej v razmerju $1{,}5$. Njegova tretja stranica ni nujno $12$. Lahko je tudi $13$; takrat je $\dfrac{13}{8} = 1{,}625$ in trikotnika nista podobna.« -/
theorem dve_razmerji : (6:ℝ) / 4 = 1.5 ∧ (9:ℝ) / 6 = 1.5 ∧ (13:ℝ) / 8 = 1.625 ∧
    (∃ A B C : ℂ, ¬ Collinear ℝ ({A, B, C} : Set ℂ) ∧ Stranice A B C 6 9 12) ∧
    (∃ A B C : ℂ, ¬ Collinear ℝ ({A, B, C} : Set ℂ) ∧ Stranice A B C 6 9 13) ∧
    ∀ A B C A' B' C' : ℂ, Stranice A B C 4 6 8 → Stranice A' B' C' 6 9 13 →
      ∀ σ : Equiv.Perm (Fin 3), ¬ (![A, B, C] ∼ ![A', B', C'] ∘ σ) := by
  refine ⟨by norm_num, by norm_num, by norm_num, obstoj 6 9 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num), obstoj 6 9 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num), fun A B C A' B' C' s s' σ h => ?_⟩
  obtain ⟨k, hk, hd⟩ := similar_iff_exists_pos_dist_eq.mp (Similar.symm h)
  have hv : ∀ i j : Fin 3, i ≠ j → dist (![A', B', C'] i) (![A', B', C'] j) = 6 ∨ dist (![A', B', C'] i) (![A', B', C'] j) = 9 ∨
      dist (![A', B', C'] i) (![A', B', C'] j) = 13 := fun i j hij => by
    obtain ⟨b1, b2, b3⟩ := s'
    fin_cases i <;> fin_cases j <;> simp_all [dist_comm B' A', dist_comm C' B', dist_comm A' C']
  have w := fun i j (hij : i ≠ j) => hv (σ i) (σ j) (fun e => hij (σ.injective e))
  have a1 := w 1 2 (by decide)
  have a2 := w 2 0 (by decide)
  have a3 := w 0 1 (by decide)
  have d1 := hd 1 2
  have d2 := hd 2 0
  have d3 := hd 0 1
  simp only [Function.comp_apply] at d1 d2 d3
  rw [d1] at a1
  rw [d2] at a2
  rw [d3] at a3
  simp only [Matrix.cons_val, s.1, s.2.1, s.2.2] at a1 a2 a3
  rcases a1 with a1 | a1 | a1 <;> rcases a2 with a2 | a2 | a2 <;> rcases a3 with a3 | a3 | a3 <;> linarith
example : ∃ A B C A' B' C' : ℂ, ¬ (![A, B, C] ∼ ![A', B', C'] ∘ (1 : Equiv.Perm (Fin 3))) := by
  obtain ⟨A, B, C, -, s⟩ := obstoj 4 6 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨A', B', C', -, s'⟩ := obstoj 6 9 13 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨A, B, C, A', B', C', (dve_razmerji.2.2.2.2.2) A B C A' B' C' s s' 1⟩

/-! ## Bolj natančno: ploščine -/

/-- Bolj natančno, Pogoste napake 5: ploščina pravokotnega trikotnika s katetama ka, kb je
(ka)(kb)/2 = k²·(ab/2).
pomozno – izrek dokaže k² le za pravokotni trikotnik s katetama (ploščina ab/2); lekcija trdi za vse podobne trikotnike -/
theorem ploscina (a b k : ℝ) : (k * a) * (k * b) / 2 = k ^ 2 * (a * b / 2) := by ring

/-- Bolj natančno (ploščine): pri podobnih trikotnikih z razmerjem k je razmerje obsegov k, razmerje ploščin k² (ploščina `pl` =
stranica · višina : 2).
trditev: MAT-OS-9/podobni-trikotniki#razmerje-ploscin
besedilo: »razmerje ploščin je $k^2$.« -/
theorem razmerje_ploscin {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {A B C A' B' C' : P} (h : (![A, B, C] ∼ ![A', B', C'])) (hn : ¬ Collinear ℝ ({A, B, C} : Set P)) (k : ℝ)
    (hk : dist A' B' / dist A B = k) : obs A' B' C' / obs A B C = k ∧ pl A' B' C' / pl A B C = k ^ 2 := by
  have hAB := ne₁₂_of_not_collinear hn
  obtain ⟨h1, h2⟩ := obs_pl h hAB k hk
  have ho : 0 < obs A B C := by
    unfold obs; linarith [dist_pos.mpr hAB, dist_nonneg (x := B) (y := C), dist_nonneg (x := C) (y := A)]
  have hp : 0 < pl A B C := by
    have := sin_pos_of_not_collinear (p₁ := B) (p₂ := A) (p₃ := C) (by rwa [Set.insert_comm])
    have q1 := dist_pos.mpr hAB
    have q2 := dist_pos.mpr (ne₁₃_of_not_collinear hn)
    unfold pl; positivity
  rw [h1, h2, mul_div_cancel_right₀ _ ho.ne', mul_div_cancel_right₀ _ hp.ne']
  exact ⟨rfl, rfl⟩
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ pl A' B' C' / pl A B C = 2 ^ 2 := by
  obtain ⟨A, B, C, A', B', C', hn, s, s', h⟩ := prica2
  have hk : dist A' B' / dist A B = 2 := by rw [s'.2.2, s.2.2]; norm_num
  exact ⟨A, B, C, A', B', C', h, (razmerje_ploscin h hn 2 hk).2⟩

/-- Bolj natančno: 3·4/2 = 6, 6·8/2 = 24 = 2²·6.
trditev: MAT-OS-9/podobni-trikotniki#ploscina-primer
besedilo: »in ploščino $\dfrac{6 \cdot 8}{2} = 24\,\text{cm}^2$. Res je $24 = 2^2 \cdot 6$.« -/
theorem ploscina_primer : (3:ℝ) * 4 / 2 = 6 ∧ (6:ℝ) * 8 / 2 = 24 ∧ (24:ℝ) = 2 ^ 2 * 6 := by norm_num

/-! ## Iz vsakdanjega življenja -/

/-- Iz vsakdanjega življenja: 1 cm na zemljevidu 1 : 100 000 je 100 000 cm = 1000 m = 1 km; maketa
1 : 18: dolžina d na avtu je na maketi d/18 (18-krat krajša).
trditev: MAT-OS-9/podobni-trikotniki#merilo
besedilo: »Na zemljevidu z merilom $1 : 100\,000$ je $1\,\text{cm}$ v resnici $100\,000\,\text{cm} = 1\,\text{km}$.« -/
theorem merilo (d : ℝ) : (100000:ℝ) / 100 = 1000 ∧ (1000:ℝ) / 1000 = 1 ∧ 18 * (d / 18) = d := by
  refine ⟨by norm_num, by norm_num, by ring⟩

/-- Iz vsakdanjega življenja (senca): če so sence sorazmerne višinam (s/h = S/H, h, H > 0) in je s = 2h,
je S = 2H.
trditev: MAT-OS-9/podobni-trikotniki#senca
besedilo: »Če je tvoja senca dvakrat daljša od tvoje višine, je tudi senca stolpa dvakrat daljša od njegove višine.« -/
theorem senca (h s H S : ℝ) (hh : 0 < h) (hH : 0 < H) (hp : s / h = S / H) (hs : s = 2 * h) :
    S = 2 * H := by
  rw [hs, mul_div_assoc, div_self hh.ne', mul_one, eq_div_iff hH.ne'] at hp
  linarith
/-- Predpostavke trditve `senca` se dajo izpolniti. -/
example := senca 1.5 3 10 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: tretji kot je pri obeh 180° − 90° − 35° = 55°, zato se ujemajo vsi koti (KK).
trditev: MAT-OS-9/podobni-trikotniki#preveri1
besedilo: »Tretji kot je pri obeh $180^\circ - 90^\circ - 35^\circ = 55^\circ$.« -/
theorem preveri1 : (180:ℝ) - 90 - 35 = 55 := by norm_num

/-- Preveri se 1 (napačna »skladna«): trikotnika z enakimi koti sta skladna natanko pri k = 1; dvakratna povečava ima iste kote,
ni pa skladna.
trditev: MAT-OS-9/podobni-trikotniki#preveri1-skladna
besedilo: »Skladna bi bila le, če bi bila enako velika ($k = 1$). Enaki koti zagotovijo samo enako obliko.« -/
theorem preveri1_skladna {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]
    {A B C A' B' C' : P} (hn : ¬ Collinear ℝ ({A, B, C} : Set P)) (h1 : ∠ A B C = ∠ A' B' C') (h2 : ∠ B C A = ∠ B' C' A') :
    (![A, B, C] ∼ ![A', B', C']) ∧ (Congruent ![A, B, C] ![A', B', C'] ↔ dist A' B' / dist A B = 1) ∧
    ∀ X Y Z : ℂ, X ≠ Y → ∠ ((2:ℝ) • X) ((2:ℝ) • Y) ((2:ℝ) • Z) = ∠ X Y Z ∧ ∠ ((2:ℝ) • Y) ((2:ℝ) • Z) ((2:ℝ) • X) = ∠ Y Z X ∧
      ¬ Congruent ![X, Y, Z] ![(2:ℝ) • X, (2:ℝ) • Y, (2:ℝ) • Z] := by
  have s := kk hn h1 h2
  obtain ⟨-, k, hk, e1, e2, e3⟩ := (enaka_razmerja hn).mp s
  refine ⟨s, ?_, fun X Y Z hXY => ?_⟩
  · rw [e3, ← (trije_k (ne₁₂_of_not_collinear hn) (ne₂₃_of_not_collinear hn) (ne₁₃_of_not_collinear hn).symm k
      ((div_eq_iff (dist_ne_zero.mpr (ne₁₂_of_not_collinear hn))).mp e3)
      ((div_eq_iff (dist_ne_zero.mpr (ne₂₃_of_not_collinear hn))).mp e1)
      ((div_eq_iff (dist_ne_zero.mpr (ne₁₃_of_not_collinear hn).symm)).mp e2)).2.2]
  · obtain ⟨p, hd⟩ := povecava X Y Z 2 two_pos
    refine ⟨p.angle_eq_all.1.symm, p.angle_eq_all.2.1.symm, fun c => ?_⟩
    have := c.dist_eq 0 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, hd] at this
    linarith [dist_pos.mpr hXY]
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ (Congruent ![A, B, C] ![A', B', C'] ↔ dist A' B' / dist A B = 1) := by
  obtain ⟨A, B, C, A', B', C', hn, -, -, h⟩ := prica2
  exact ⟨A, B, C, A', B', C', h, (preveri1_skladna hn h.angle_eq_all.1 h.angle_eq_all.2.1).2.1⟩

/-- Preveri se 2: Q (1; 1,5; 2), P (4, 6, 8), R (6, 9, 12) so podobni 2, 3, 4 z razmerji 0,5 < 2 < 3
(vsaka trojica s svojim k).
trditev: MAT-OS-9/podobni-trikotniki#preveri2
besedilo: »Razmerja so $Q$: $\dfrac{1}{2} = 0{,}5$, $P$: $\dfrac{4}{2} = 2$ in $R$: $\dfrac{6}{2} = 3$.« -/
theorem preveri2 :
    ((1:ℝ) = 0.5 * 2 ∧ (1.5:ℝ) = 0.5 * 3 ∧ (2:ℝ) = 0.5 * 4) ∧ ((4:ℝ) = 2 * 2 ∧ (6:ℝ) = 2 * 3 ∧ (8:ℝ) = 2 * 4) ∧
      ((6:ℝ) = 3 * 2 ∧ (9:ℝ) = 3 * 3 ∧ (12:ℝ) = 3 * 4) ∧ (0.5:ℝ) < 2 ∧ (2:ℝ) < 3 ∧ (1:ℝ) / 2 = 0.5 := by
  norm_num

/-- Preveri se 3: o' = 3o, kar ni o + 3 (razen pri o = 1,5) in ni 9o (razen pri o = 0).
trditev: MAT-OS-9/podobni-trikotniki#preveri3
besedilo: »$o' = 3a + 3b + 3c = 3(a + b + c) = 3 \cdot o$.« -/
theorem preveri3 (a b c : ℝ) (ho : 0 < a + b + c) :
    3 * a + 3 * b + 3 * c = 3 * (a + b + c) ∧ 3 * (a + b + c) ≠ 9 * (a + b + c) ∧
      (3 * (a + b + c) = (a + b + c) + 3 ↔ a + b + c = 1.5) := by
  refine ⟨by ring, fun h => by linarith, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩
/-- Predpostavke trditve `preveri3` se dajo izpolniti. -/
example := preveri3 3 4 5 (by norm_num)

/-- Preveri se 3 (napačno 9-krat): če vse stranice pomnožimo s 3, je ploščina 9 = 3²-kratna, obseg (vsota dolžin) pa 3-kraten.
trditev: MAT-OS-9/podobni-trikotniki#preveri3-devetkrat
besedilo: »$9 = 3^2$ velja za ploščino. Obseg je vsota dolžin, zato se pomnoži s $k = 3$.« -/
theorem preveri3_devetkrat {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P]
    [NormedAddTorsor V P] {A B C A' B' C' : P} (hAB : A ≠ B) (h1 : dist A' B' = 3 * dist A B)
    (h2 : dist B' C' = 3 * dist B C) (h3 : dist C' A' = 3 * dist C A) :
    (9:ℝ) = 3 ^ 2 ∧ pl A' B' C' = 9 * pl A B C ∧ obs A' B' C' = 3 * obs A B C ∧ obs A' B' C' ≠ 9 * obs A B C := by
  have s := sss hAB 3 (by norm_num) h1 h2 h3
  obtain ⟨o1, o2⟩ := obs_pl s hAB 3 (by rw [h1, mul_div_assoc, div_self (dist_ne_zero.mpr hAB), mul_one])
  refine ⟨by norm_num, by rw [o2]; norm_num, o1, fun e => ?_⟩
  rw [o1] at e; unfold obs at e
  linarith [dist_pos.mpr hAB, dist_nonneg (x := B) (y := C), dist_nonneg (x := C) (y := A)]
example := preveri3_devetkrat (A := (0:ℂ)) (B := 1) (C := Complex.I) (A' := (3:ℝ) • (0:ℂ)) (B' := (3:ℝ) • (1:ℂ))
  (C' := (3:ℝ) • Complex.I) zero_ne_one ((povecava 0 0 0 3 three_pos).2 _ _)
  ((povecava 0 0 0 3 three_pos).2 _ _) ((povecava 0 0 0 3 three_pos).2 _ _)

/-- Preveri se 4: k = 15/5 = 3, ustrezna stranica 3·4 = 12 cm (napačno 4 + 10 = 14 in 4/3).
trditev: MAT-OS-9/podobni-trikotniki#preveri4
besedilo: »Razmerje podobnosti je $k = \dfrac{15}{5} = 3$, zato je ustrezna stranica $3 \cdot 4 = 12\,\text{cm}$.« -/
theorem preveri4 (x : ℝ) : (15:ℝ) / 5 = 3 ∧ (x = 3 * 4 ↔ x = 12) ∧ (4:ℝ) + 10 = 14 ∧ (12:ℝ) ≠ 14 ∧
    (4:ℝ) / 3 ≠ 12 := by
  refine ⟨by norm_num, ⟨fun h => by rw [h]; norm_num, fun h => by rw [h]; norm_num⟩, by norm_num,
    by norm_num, by norm_num⟩

/-- Preveri se 4 (napačno 14): pri podobnih trikotnikih z ustreznima stranicama 5 in 15 stranici 4 ustreza 3·4 = 12; prištevanje
razlike 15 − 5 = 10 bi dalo 14.
trditev: MAT-OS-9/podobni-trikotniki#preveri4-razlika
besedilo: »Tu je stranici prišteta razlika $15 - 5 = 10$. Pri podobnosti stranice množimo s $k$.« -/
theorem preveri4_razlika {P : Type*} [MetricSpace P] {A B C A' B' C' : P} (h : (![A, B, C] ∼ ![A', B', C']))
    (h1 : dist A B = 5) (h2 : dist A' B' = 15) (h3 : dist B C = 4) :
    (15:ℝ) - 5 = 10 ∧ (4:ℝ) + 10 = 14 ∧ dist B' C' = 3 * 4 ∧ dist B' C' ≠ 14 := by
  obtain ⟨k, -, e1, e2, -⟩ := podobna_stranice h
  obtain rfl : k = 3 := by rw [h1, h2] at e1; linarith
  rw [e2, h3]; norm_num
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ dist A B = 5 ∧ dist A' B' = 15 ∧ dist B C = 4 ∧ dist B' C' = 3 * 4 := by
  obtain ⟨A, B, C, A', B', C', -, s, s', h⟩ := prica 4 3 5 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  have e : dist A' B' = 15 := by rw [s'.2.2]; norm_num
  exact ⟨A, B, C, A', B', C', h, s.2.2, e, s.1, (preveri4_razlika h s.2.2 e s.1).2.2.1⟩

/-- Preveri se 5: k = 100/5 = 20, o' = 20·12 = 240 cm = 2,4 m, cena 2,4·3 = 7,2 €; napačni: 240·3 = 720,
k² = 400, 12·400 = 4800 cm = 48 m, 48·3 = 144; +95 cm vsaki stranici: 12 + 3·95 = 297 cm, 2,97·3 = 8,91.
trditev: MAT-OS-9/podobni-trikotniki#preveri5
besedilo: »$k = \dfrac{100}{5} = 20$, $o' = 20 \cdot 12 = 240\,\text{cm} = 2{,}4\,\text{m}$, cena $2{,}4 \cdot 3 = 7{,}2$, torej $7{,}20\,€$.« -/
theorem preveri5 :
    (100:ℝ) / 5 = 20 ∧ (20:ℝ) * 12 = 240 ∧ (240:ℝ) / 100 = 2.4 ∧ (2.4:ℝ) * 3 = 7.2 ∧ (240:ℝ) * 3 = 720 ∧
      (20:ℝ) ^ 2 = 400 ∧ (12:ℝ) * 400 / 100 * 3 = 144 ∧ (100:ℝ) - 5 = 95 ∧
      ((12:ℝ) + 3 * 95) / 100 * 3 = 8.91 := by norm_num

/-- Preveri se 5 (napačno 144 €): logotip z obsegom 12 in najdaljšo stranico 5, na plakatu 100: k = 20, k² = 400; obseg plakata
je 20·12 = 240, ne 400·12; cena po 3 € za meter je 7,2 €, z napačnim obsegom bi bila 144 €.
trditev: MAT-OS-9/podobni-trikotniki#preveri5-ploscina
besedilo: »Obseg je pomnožen s $k^2 = 400$, kot pri ploščini. Obseg se pomnoži s $k = 20$.« -/
theorem preveri5_ploscina {P : Type*} [MetricSpace P] {A B C A' B' C' : P} (h : (![A, B, C] ∼ ![A', B', C']))
    (h1 : dist A B = 5) (h2 : dist A' B' = 100) (h3 : obs A B C = 12) :
    (20:ℝ) ^ 2 = 400 ∧ obs A' B' C' = 20 * obs A B C ∧ obs A' B' C' ≠ 400 * obs A B C ∧ cena (400 * obs A B C) 3 = 144 ∧
    cena (obs A' B' C') 3 = 7.2 := by
  obtain ⟨k, -, e1, e2, e3⟩ := podobna_stranice h
  obtain rfl : k = 20 := by rw [h1, h2] at e1; linarith
  have e : obs A' B' C' = 20 * obs A B C := by rw [obs, obs, e1, e2, e3]; ring
  rw [e, h3, cena, cena]; norm_num
example : ∃ A B C A' B' C' : ℂ, (![A, B, C] ∼ ![A', B', C']) ∧ obs A' B' C' = 20 * obs A B C := by
  obtain ⟨A, B, C, A', B', C', -, s, s', h⟩ := prica 3 4 5 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by norm_num)
  have e : dist A' B' = 100 := by rw [s'.2.2]; norm_num
  have o : obs A B C = 12 := by rw [obs, s.1, s.2.1, s.2.2]; norm_num
  exact ⟨A, B, C, A', B', C', h, (preveri5_ploscina h s.2.2 e o).2.1⟩

end Evklid.Lekcije.MAT_OS_9.PodobniTrikotniki
