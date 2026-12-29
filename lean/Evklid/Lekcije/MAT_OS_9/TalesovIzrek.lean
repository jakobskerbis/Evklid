/-
vir: content/lessons/MAT-OS-9/talesov-izrek.md
sha256: 6ec37e693689322db5c55827612b39b35965eeeb5d59bb4bd303547450dbf7d4
Model (geometrija): ravnina je poljuben realni normiran prostor V; kot z vrhom S ima kraka S + a·u in S + b·v
(a, b > 0) z linearno neodvisnima u, v (kraka nista na isti premici). A = S + a·u, C = S + c·u z 0 < a < c
(A bližje vrhu), B = S + b·v, D = S + d·v z b, d > 0. »AB ∥ CD« pomeni D − C = t·(B − A) za neki t ∈ ℝ.
Dolžina XY je dist X Y. `TalesovaSlika S A C B D` je ta slika s točkami (A, C na prvem, B, D na drugem kraku, AB ∥ CD);
priče so v ravnini ℂ. `Konstrukcija A B w T m n` pove, da je T na premici AB in na vzporednici k P_{m+n}B skozi P_m.
Ploščina p(XYZ) v »Bolj natančno« je osnovnica · višina : 2 (višina = razdalja oglišča od premice);
koraka 3 in 4 veljata brez vzporednosti, enaki ploščini v koraku 1 sledita iz AB ∥ CD, da B leži med S in D ter C ≠ D, pa je
vzeto iz `slika_k`. Pri deljenju daljice so P_k = A + k·w (w ni vzporeden z AB), točke na premici AB pa
A + s·(B − A). Razmerje p : q je količnik p/q (Lean: x/0 = 0; sorazmerje p/q = r/x zato ni pravilno niti pri
x = 0, ker je p, q, r ≠ 0). Števila brez enot (cm, mm, km, m so le v docstringih); decimalna števila so točni
ulomki v ℝ (2,5 = 5/2, 1,2 = 12/10 …). »Približno« je dokazano kot |točna − približek| < meja.
Ni v Leanu: risbe, simulacija in fizikalna poskusa (krožec na oknu, kovanec, palica in senca) kot meritve:
dokazani so le računi iz podatkov; »žarka sta kraka kota, krožec in Luna sta vzporedni daljici« in »premera sta pravokotna
na smer pogleda« (geometrijski model, privzet); utemeljitev podobnosti SAB in SCD z izrekom KK (enaki koti pri
vzporednicah; podobnost sama je dokazana, iz razdalj); da daljica AD trikotnik SCD razdeli na dva dela kot množici točk
(dokazano: ploščini se seštejeta); krožnica s središčem A in dve presečišči pri obratu (dokazan je protiprimer);
konstrukcija s šestilom in ravnilom kot postopek (dokazano: vzporednica skozi P_m k P_{m+n}B seka AB v natanko eni točki T z
AT : TB = m : n; pri N enakih odsekih vzporednice sekajo AB v T_k = A + (k/N)·(B − A), deli so enako dolgi); »Talesov
izrek o kotu v polkrogu« (le omenjen);
opozorilo o Soncu; »Uporaba: višina iz sence« je dokazana le kot račun kviza 5 (vzporedni žarki so privzeti);
»Drugače: Na sliki« (lijak) kot slika: dokazano je, da se pri 2,5-krat daljšem odseku 2,5-krat podaljšata odsek na drugem
kraku in prečna daljica ter da je 384 000 km : 55 cm med 690 000 000 in 700 000 000; »prava vrednost 3 474 km« in
razdalje Lune 357 000–407 000 km so podatki; »mrk je
popoln/kolobarjast« je razlaga (dokazano: 357 000 < SA < 407 000); besedila nalog, vprašanja in ponujeni odgovori.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.TalesovIzrek

/-! ## Sorazmerje: zmnožek zunanjih = zmnožek notranjih -/

/-- Primer 1, korak 2 (pravilo): p : q = r : x natanko tedaj, ko je zmnožek zunanjih členov enak zmnožku
notranjih, p·x = q·r (p, q, r ≠ 0; tudi pri x = 0, kjer v Leanu r/0 = 0, sta obe strani napačni).
trditev: MAT-OS-9/talesov-izrek#zunanji-notranji
besedilo: »Zmnožek zunanjih členov je enak zmnožku notranjih« -/
theorem sorazmerje (p q r x : ℝ) (hp : p ≠ 0) (hq : q ≠ 0) (hr : r ≠ 0) : p / q = r / x ↔ p * x = q * r := by
  by_cases hx : x = 0
  · subst hx
    simp [hp, hq, hr]
  · rw [div_eq_div_iff hq hx]
    constructor <;> intro h <;> linarith
/-- Predpostavke trditve `sorazmerje` se dajo izpolniti. -/
example := sorazmerje 3 9 4 12 (by norm_num) (by norm_num) (by norm_num)

/-- Razdalja od S do S + a·u je |a|·‖u‖.
pomozno – orodje (razdalja na kraku kota v vektorskem zapisu) -/
theorem dist_vrh {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (S u : V) (a : ℝ) :
    dist S (S + a • u) = |a| * ‖u‖ := by
  rw [dist_comm, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs]

/-- Razdalja med S + a·u in S + c·u je |a − c|·‖u‖.
pomozno – orodje (razdalja med točkama na istem kraku) -/
theorem dist_krak {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (S u : V) (a c : ℝ) :
    dist (S + a • u) (S + c • u) = |a - c| * ‖u‖ := by
  rw [dist_eq_norm]
  have : S + a • u - (S + c • u) = (a - c) • u := by rw [sub_smul]; abel
  rw [this, norm_smul, Real.norm_eq_abs]

/-- Vzporednost AB ∥ CD na krakih kota da c = t·a in d = t·b (zaradi linearne neodvisnosti u, v).
pomozno – orodje (koeficienta vzporednice iz linearne neodvisnosti krakov) -/
theorem vzporednost_koef {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (S u v : V)
    (hi : LinearIndependent ℝ ![u, v]) (a b c d t : ℝ)
    (ht : (S + d • v) - (S + c • u) = t • ((S + b • v) - (S + a • u))) : c = t * a ∧ d = t * b := by
  have h0 : (t * a - c) • u + (d - t * b) • v = 0 := by
    linear_combination (norm := module) ht
  obtain ⟨h1, h2⟩ := LinearIndependent.pair_iff.mp hi _ _ h0
  constructor <;> linarith

/-- Konkretna slika kota: u = (1, 0), v = (0, 1) v ℝ × ℝ sta linearno neodvisna.
pomozno – priča, da konkreten kot obstaja (linearna neodvisnost); ni v besedilu lekcije -/
theorem primer_kota : LinearIndependent ℝ ![((1:ℝ), (0:ℝ)), ((0:ℝ), (1:ℝ))] := by
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp at h1 h2
  exact ⟨h1, h2⟩

/-- Kot z vrhom S: A in C sta na prvem kraku (A bližje vrhu), B in D na drugem; kraka nista na isti premici. -/
def NaKrakih {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (S A C B D : V) : Prop :=
  ∃ (u v : V) (a b c d : ℝ), LinearIndependent ℝ ![u, v] ∧ 0 < a ∧ a < c ∧ 0 < b ∧ 0 < d ∧
    A = S + a • u ∧ C = S + c • u ∧ B = S + b • v ∧ D = S + d • v

/-- AB ∥ CD: vektor od C do D je večkratnik vektorja od A do B. -/
def Vzporedni {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (A B C D : V) : Prop :=
  ∃ t : ℝ, D - C = t • (B - A)

/-- Slika izreka: kot z vrhom S, A in C na enem kraku, B in D na drugem, AB ∥ CD. -/
def TalesovaSlika {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (S A C B D : V) : Prop :=
  NaKrakih S A C B D ∧ Vzporedni A B C D

/-- Vse dolžine na sliki z enim številom k > 1: SC = k·SA, SD = k·SB, CD = k·AB, AC = (k − 1)·SA, BD = (k − 1)·SB.
pomozno – orodje (skupni faktor vseh dolžin na sliki) -/
theorem slika_k {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {S A C B D : V} (h : TalesovaSlika S A C B D) :
    ∃ k : ℝ, 1 < k ∧ 0 < dist S A ∧ 0 < dist S B ∧ 0 < dist A B ∧ dist S C = k * dist S A ∧
      dist S D = k * dist S B ∧ dist C D = k * dist A B ∧ dist A C = (k - 1) * dist S A ∧
      dist B D = (k - 1) * dist S B := by
  obtain ⟨⟨u, v, a, b, c, d, hi, ha, hac, hb, hd, rfl, rfl, rfl, rfl⟩, t, ht⟩ := h
  obtain ⟨rfl, rfl⟩ := vzporednost_koef S u v hi a b c d t ht
  have hu : 0 < ‖u‖ := norm_pos_iff.mpr (hi.ne_zero 0)
  have hv : 0 < ‖v‖ := norm_pos_iff.mpr (hi.ne_zero 1)
  have ht1 : 1 < t := by nlinarith
  have hAB : S + a • u ≠ S + b • v := fun h => by
    have h0 : a • u + (-b) • v = 0 := by linear_combination (norm := module) h
    linarith [(LinearIndependent.pair_iff.mp hi _ _ h0).1]
  refine ⟨t, ht1, ?_, ?_, dist_pos.mpr hAB, ?_, ?_, ?_, ?_, ?_⟩
  · rw [dist_vrh, abs_of_pos ha]; positivity
  · rw [dist_vrh, abs_of_pos hb]; positivity
  · rw [dist_vrh, dist_vrh, abs_mul, abs_of_pos (by linarith : 0 < t)]; ring
  · rw [dist_vrh, dist_vrh, abs_mul, abs_of_pos (by linarith : 0 < t)]; ring
  · rw [dist_comm, dist_eq_norm, ht, norm_smul, Real.norm_eq_abs, abs_of_pos (by linarith : 0 < t), dist_comm,
      dist_eq_norm]
  · rw [dist_vrh, dist_krak, abs_of_pos ha, show a - t * a = -((t - 1) * a) by ring, abs_neg, abs_of_pos (by nlinarith)]
    ring
  · rw [dist_vrh, dist_krak, abs_of_pos hb, show b - t * b = -((t - 1) * b) by ring, abs_neg, abs_of_pos (by nlinarith)]
    ring

/-- Vsa tri sorazmerja s slike.
pomozno – orodje (skupni izrek za vrstice s posameznim sorazmerjem) -/
theorem slika_razmerja {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {S A C B D : V}
    (h : TalesovaSlika S A C B D) : dist S A / dist S C = dist S B / dist S D ∧
      dist S A / dist A C = dist S B / dist B D ∧ dist S A / dist S C = dist A B / dist C D := by
  obtain ⟨k, hk, h1, h2, h3, e1, e2, e3, e4, e5⟩ := slika_k h
  have hk0 : k ≠ 0 := by linarith
  have hk1 : k - 1 ≠ 0 := by linarith
  rw [e1, e2, e3, e4, e5]
  refine ⟨?_, ?_, ?_⟩ <;> field_simp

/-- Realni vektor 1 in v z v.im ≠ 0 sta v ravnini ℂ linearno neodvisna.
pomozno – orodje (kot v ravnini ℂ) -/
theorem kot_c {v : ℂ} (hv : v.im ≠ 0) : LinearIndependent ℝ ![(1:ℂ), v] := by
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h1 := congrArg Complex.re h
  have h2 := congrArg Complex.im h
  simp [hv] at h1 h2
  subst h2
  simpa using h1

/-- Priča v ravnini ℂ: S = 0, A = a, C = k·a, B = b·v, D = k·b·v.
pomozno – orodje (slika izreka obstaja za poljubne dolžine) -/
theorem slika_c (a b k : ℝ) (v : ℂ) (ha : 0 < a) (hb : 0 < b) (hk : 1 < k) (hv : v.im ≠ 0) :
    TalesovaSlika (0:ℂ) (a:ℂ) ((k * a : ℝ):ℂ) ((b:ℂ) * v) (((k * b : ℝ):ℂ) * v) :=
  ⟨⟨1, v, a, b, k * a, k * b, kot_c hv, ha, by nlinarith, hb, by nlinarith, by simp, by simp, by simp, by simp⟩, k, by
    simp only [Complex.real_smul]; push_cast; ring⟩

/-- Priča s pravim kotom pri S in njene dolžine: SA = a, SC = k·a, AC = (k − 1)·a, SB = b, SD = k·b.
pomozno – orodje (konkretne dolžine za izpolnljivost) -/
theorem slika_i (a b k : ℝ) (ha : 0 < a) (hb : 0 < b) (hk : 1 < k) :
    TalesovaSlika (0:ℂ) (a:ℂ) ((k * a : ℝ):ℂ) ((b:ℂ) * Complex.I) (((k * b : ℝ):ℂ) * Complex.I) ∧
    dist (0:ℂ) (a:ℂ) = a ∧ dist (0:ℂ) ((k * a : ℝ):ℂ) = k * a ∧ dist (a:ℂ) ((k * a : ℝ):ℂ) = (k - 1) * a ∧
    dist (0:ℂ) ((b:ℂ) * Complex.I) = b := by
  refine ⟨slika_c a b k _ ha hb hk (by simp), ?_, ?_, ?_, ?_⟩
  · rw [dist_zero_left, Complex.norm_real, Real.norm_of_nonneg ha.le]
  · rw [dist_zero_left, Complex.norm_real, Real.norm_of_nonneg (by nlinarith)]
  · rw [dist_comm, dist_eq_norm, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_of_nonneg (by nlinarith)]; ring
  · rw [dist_zero_left, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hb.le]

/-- Priča z vzporednicama, pravokotnima na krak SA (kot pri Luni): SA = a, SC = k·a, AB = h, CD = k·h.
pomozno – orodje (konkretne dolžine za izpolnljivost) -/
theorem slika_pravokotna (a h k : ℝ) (ha : 0 < a) (hh : 0 < h) (hk : 1 < k) :
    TalesovaSlika (0:ℂ) (a:ℂ) ((k * a : ℝ):ℂ) ((a:ℂ) * (1 + ((h / a : ℝ):ℂ) * Complex.I))
      (((k * a : ℝ):ℂ) * (1 + ((h / a : ℝ):ℂ) * Complex.I)) ∧ dist (0:ℂ) ((k * a : ℝ):ℂ) = k * a ∧
    dist (a:ℂ) ((a:ℂ) * (1 + ((h / a : ℝ):ℂ) * Complex.I)) = h ∧
    dist ((k * a : ℝ):ℂ) (((k * a : ℝ):ℂ) * (1 + ((h / a : ℝ):ℂ) * Complex.I)) = k * h := by
  have e : ∀ x : ℝ, 0 < x → dist (x:ℂ) ((x:ℂ) * (1 + ((h / a : ℝ):ℂ) * Complex.I)) = x * (h / a) := fun x hx => by
    rw [dist_comm, dist_eq_norm, show (x:ℂ) * (1 + ((h / a : ℝ):ℂ) * Complex.I) - x = ((x * (h / a) : ℝ):ℂ) * Complex.I by
      push_cast; ring, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
  refine ⟨slika_c a a k _ ha ha hk (by simp [hh.ne', ha.ne']), ?_, ?_, ?_⟩
  · rw [dist_zero_left, Complex.norm_real, Real.norm_of_nonneg (by nlinarith)]
  · rw [e a ha]; field_simp
  · rw [e _ (by nlinarith)]; field_simp

/-! ## Razlaga 2–5: Talesov izrek in obrat -/

section Izrek

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Razlaga 2 in Povzetek (Talesov izrek, cela odseka od vrha): če je AB ∥ CD, je SA : SC = SB : SD.
trditev: MAT-OS-9/talesov-izrek#tales-cela
besedilo: »Vzporednici odrežeta na obeh krakih **sorazmerne** odseke. Odsek od vrha do prve vzporednice primerjamo z odsekom od vrha do druge: $$SA : SC = SB : SD$$« -/
theorem tales_cela (S u v : V) (hi : LinearIndependent ℝ ![u, v]) (a b c d : ℝ) (ha : 0 < a) (hac : a < c)
    (hb : 0 < b) (hd : 0 < d) (hpar : ∃ t : ℝ, (S + d • v) - (S + c • u) = t • ((S + b • v) - (S + a • u))) :
    dist S (S + a • u) / dist S (S + c • u) = dist S (S + b • v) / dist S (S + d • v) := by
  obtain ⟨t, ht⟩ := hpar
  obtain ⟨hc', hd'⟩ := vzporednost_koef S u v hi a b c d t ht
  have hu : ‖u‖ ≠ 0 := norm_ne_zero_iff.mpr (hi.ne_zero 0)
  have hv : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr (hi.ne_zero 1)
  have hc : 0 < c := by linarith
  rw [dist_vrh, dist_vrh, dist_vrh, dist_vrh, abs_of_pos ha, abs_of_pos hb, abs_of_pos hc, abs_of_pos hd]
  rw [div_eq_div_iff (mul_ne_zero hc.ne' hu) (mul_ne_zero hd.ne' hv), hc', hd']
  ring
/-- Predpostavke trditve `tales_cela` se dajo izpolniti. -/
example := tales_cela (0:ℝ × ℝ) ((1:ℝ), (0:ℝ)) ((0:ℝ), (1:ℝ)) primer_kota 3 4 9 12 (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) ⟨3, by ext <;> simp <;> norm_num⟩

/-- Razlaga 2 (obrazec s točkami): na sliki izreka je SA : SC = SB : SD in SD = k·SB, kadar je SC = k·SA.
trditev: MAT-OS-9/talesov-izrek#obrazec-cela
besedilo: »$$SA : SC = SB : SD$$« -/
theorem obrazec_cela {S A C B D : V} (h : TalesovaSlika S A C B D) : dist S A / dist S C = dist S B / dist S D ∧
    ∀ k : ℝ, dist S C = k * dist S A → dist S D = k * dist S B := by
  refine ⟨(slika_razmerja h).1, fun k hk => ?_⟩
  obtain ⟨k', -, h1, -, -, e1, e2, -⟩ := slika_k h
  rw [e2, mul_right_cancel₀ h1.ne' (hk.symm.trans e1)]
example := ((obrazec_cela ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1)).2) 3
  (by rw [(slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).2.2.1, (slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).2.1])

/-- Razlaga 2 (slika SA = 3, SC = 7,5): SC je 2,5-krat SA, zato je SD 2,5-krat SB.
trditev: MAT-OS-9/talesov-izrek#slika-dva-pet
besedilo: »Na sliki je $SC$ $2{,}5$-krat daljši od $SA$. Zato je tudi $SD$ $2{,}5$-krat daljši od $SB$.« -/
theorem slika_dva_pet {S A C B D : V} (h : TalesovaSlika S A C B D) (hA : dist S A = 3) (hC : dist S C = 7.5) :
    dist S C = 2.5 * dist S A ∧ dist S D = 2.5 * dist S B := by
  have e : dist S C = 2.5 * dist S A := by rw [hA, hC]; norm_num
  exact ⟨e, (obrazec_cela h).2 _ e⟩
example := slika_dva_pet ((slika_i 3 4 2.5 (by norm_num) (by norm_num) (by norm_num)).1)
  ((slika_i 3 4 2.5 (by norm_num) (by norm_num) (by norm_num)).2.1)
  ((slika_i 3 4 2.5 (by norm_num) (by norm_num) (by norm_num)).2.2.1.trans (by norm_num))

/-- Razlaga 3 in Povzetek (odseka med vzporednicama): če je AB ∥ CD, je SA : AC = SB : BD.
trditev: MAT-OS-9/talesov-izrek#tales-deli
besedilo: »Sorazmerje velja tudi, če namesto celega odseka vzamemo samo del **med** vzporednicama: $$SA : AC = SB : BD$$« -/
theorem tales_deli (S u v : V) (hi : LinearIndependent ℝ ![u, v]) (a b c d : ℝ) (ha : 0 < a) (hac : a < c)
    (hb : 0 < b) (hpar : ∃ t : ℝ, (S + d • v) - (S + c • u) = t • ((S + b • v) - (S + a • u))) :
    dist S (S + a • u) / dist (S + a • u) (S + c • u) = dist S (S + b • v) / dist (S + b • v) (S + d • v) := by
  obtain ⟨t, ht⟩ := hpar
  obtain ⟨hc', hd'⟩ := vzporednost_koef S u v hi a b c d t ht
  have hu : ‖u‖ ≠ 0 := norm_ne_zero_iff.mpr (hi.ne_zero 0)
  have hv : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr (hi.ne_zero 1)
  have ht1 : 1 < t := by nlinarith
  have hbd : b < d := by rw [hd']; nlinarith
  rw [dist_vrh, dist_vrh, dist_krak, dist_krak, abs_of_pos ha, abs_of_pos hb, abs_of_neg (by linarith),
    abs_of_neg (by linarith)]
  rw [div_eq_div_iff (mul_ne_zero (by linarith) hu) (mul_ne_zero (by linarith) hv), hc', hd']
  ring
/-- Predpostavke trditve `tales_deli` se dajo izpolniti. -/
example := tales_deli (0:ℝ × ℝ) ((1:ℝ), (0:ℝ)) ((0:ℝ), (1:ℝ)) primer_kota 3 4 9 12 (by norm_num) (by norm_num)
  (by norm_num) ⟨3, by ext <;> simp <;> norm_num⟩

/-- Razlaga 3 (obrazec s točkami): na sliki izreka je SA : AC = SB : BD, odseka med vzporednicama nista nič.
trditev: MAT-OS-9/talesov-izrek#obrazec-deli
besedilo: »$$SA : AC = SB : BD$$« -/
theorem obrazec_deli {S A C B D : V} (h : TalesovaSlika S A C B D) :
    dist S A / dist A C = dist S B / dist B D ∧ 0 < dist A C ∧ 0 < dist B D := by
  obtain ⟨k, hk, h1, h2, -, -, -, -, e4, e5⟩ := slika_k h
  exact ⟨(slika_razmerja h).2.1, by rw [e4]; exact mul_pos (by linarith) h1, by rw [e5]; exact mul_pos (by linarith) h2⟩
example := obrazec_deli ((slika_i 4 6 1.5 (by norm_num) (by norm_num) (by norm_num)).1)

/-- Razlaga 4 in Povzetek (vzporednici sami): če je AB ∥ CD, je SA : SC = AB : CD (s celima odsekoma od vrha).
trditev: MAT-OS-9/talesov-izrek#tales-vzporednici
besedilo: »Zato v istem razmerju kot cela odseka od vrha stojita tudi vzporednici: $$SA : SC = AB : CD$$« -/
theorem tales_vzporednici (S u v : V) (hi : LinearIndependent ℝ ![u, v]) (a b c d : ℝ) (ha : 0 < a)
    (hac : a < c) (hpar : ∃ t : ℝ, (S + d • v) - (S + c • u) = t • ((S + b • v) - (S + a • u))) :
    dist S (S + a • u) / dist S (S + c • u) = dist (S + a • u) (S + b • v) / dist (S + c • u) (S + d • v) := by
  obtain ⟨t, ht⟩ := hpar
  obtain ⟨hc', -⟩ := vzporednost_koef S u v hi a b c d t ht
  have hu : ‖u‖ ≠ 0 := norm_ne_zero_iff.mpr (hi.ne_zero 0)
  have hc : 0 < c := by linarith
  have htp : 0 < t := by nlinarith
  have hAB : (S + a • u) - (S + b • v) ≠ 0 := by
    intro h
    have h0 : a • u + (-b) • v = 0 := by
      rw [neg_smul, ← sub_eq_add_neg]
      have : (S + a • u) - (S + b • v) = a • u - b • v := by abel
      rw [← this, h]
    have := (LinearIndependent.pair_iff.mp hi _ _ h0).1
    linarith
  have hCD : dist (S + c • u) (S + d • v) = t * dist (S + a • u) (S + b • v) := by
    rw [dist_comm, dist_eq_norm, ht, norm_smul, Real.norm_eq_abs, abs_of_pos htp, dist_comm, dist_eq_norm]
  have hABpos : dist (S + a • u) (S + b • v) ≠ 0 := by
    rw [dist_eq_norm]; exact norm_ne_zero_iff.mpr hAB
  rw [hCD, dist_vrh, dist_vrh, abs_of_pos ha, abs_of_pos hc, hc']
  field_simp
/-- Predpostavke trditve `tales_vzporednici` se dajo izpolniti. -/
example := tales_vzporednici (0:ℝ × ℝ) ((1:ℝ), (0:ℝ)) ((0:ℝ), (1:ℝ)) primer_kota 3 4 9 12 (by norm_num)
  (by norm_num) ⟨3, by ext <;> simp <;> norm_num⟩

/-- Razlaga 4 (obrazec s točkami): na sliki izreka je SA : SC = AB : CD.
trditev: MAT-OS-9/talesov-izrek#obrazec-vzporednici
besedilo: »$$SA : SC = AB : CD$$« -/
theorem obrazec_vzporednici {S A C B D : V} (h : TalesovaSlika S A C B D) :
    dist S A / dist S C = dist A B / dist C D := (slika_razmerja h).2.2
example := obrazec_vzporednici ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1)

/-- Razlaga 5 in Povzetek (obrat): če je SA : SC = SB : SD, sta AB in CD vzporedni (D − C = (c/a)·(B − A)).
trditev: MAT-OS-9/talesov-izrek#tales-obrat
besedilo: »Velja tudi obratno: če je $SA : SC = SB : SD$, sta $AB$ in $CD$ vzporedni.« -/
theorem tales_obrat (S u v : V) (hi : LinearIndependent ℝ ![u, v]) (a b c d : ℝ) (ha : 0 < a) (hac : a < c)
    (hb : 0 < b) (hd : 0 < d)
    (h : dist S (S + a • u) / dist S (S + c • u) = dist S (S + b • v) / dist S (S + d • v)) :
    ∃ t : ℝ, (S + d • v) - (S + c • u) = t • ((S + b • v) - (S + a • u)) := by
  have hu : ‖u‖ ≠ 0 := norm_ne_zero_iff.mpr (hi.ne_zero 0)
  have hv : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr (hi.ne_zero 1)
  have hc : 0 < c := by linarith
  rw [dist_vrh, dist_vrh, dist_vrh, dist_vrh, abs_of_pos ha, abs_of_pos hb, abs_of_pos hc, abs_of_pos hd,
    div_eq_div_iff (mul_ne_zero hc.ne' hu) (mul_ne_zero hd.ne' hv)] at h
  have key : a * d = b * c := by
    have : (a * d - b * c) * (‖u‖ * ‖v‖) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h' | h'
    · linarith
    · exact absurd h' (mul_ne_zero hu hv)
  refine ⟨c / a, ?_⟩
  have hd' : d = c / a * b := by field_simp; linarith
  have hc' : c = c / a * a := by field_simp
  linear_combination (norm := module) hd' • v - hc' • u
/-- Predpostavke trditve `tales_obrat` se dajo izpolniti. -/
example := tales_obrat (0:ℝ × ℝ) ((1:ℝ), (0:ℝ)) ((0:ℝ), (1:ℝ)) primer_kota 2 3 5 (15/2) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by
    rw [dist_vrh, dist_vrh, dist_vrh, dist_vrh, show ‖((1:ℝ), (0:ℝ))‖ = 1 by simp [Prod.norm_def],
      show ‖((0:ℝ), (1:ℝ))‖ = 1 by simp [Prod.norm_def]]
    norm_num)

end Izrek

/-- Bolj natančno: iz SA : SC = AB : CD vzporednosti ne smemo sklepati, tudi ko je B' med S in D (bližje vrhu,
kot v lekciji). Protiprimer v evklidski ravnini: S(0, 0), A(50, 0), C(100, 0), D(30, 40) in B'(21, 28) = 0,7·D
na istem kraku kot D (SB' = 35 < SD = 50); AB' = √1625, CD = √6500 = 2√1625, zato SA : SC = AB' : CD = 1 : 2,
a D − C = (−70, 40) ni večkratnik B' − A = (−29, 28) (vzporednica bi šla skozi (15, 20)).
trditev: MAT-OS-9/talesov-izrek#obrat-ne-za-vzporednici
besedilo: »iz enakosti $SA : SC = AB : CD$ pa vzporednosti ne smemo sklepati.« -/
theorem obrat_ne_za_vzporednici :
    let S : EuclideanSpace ℝ (Fin 2) := !₂[0, 0]
    let A : EuclideanSpace ℝ (Fin 2) := !₂[50, 0]
    let C : EuclideanSpace ℝ (Fin 2) := !₂[100, 0]
    let B' : EuclideanSpace ℝ (Fin 2) := !₂[21, 28]
    let D : EuclideanSpace ℝ (Fin 2) := !₂[30, 40]
    B' = (7/10 : ℝ) • D ∧ dist S A / dist S C = dist A B' / dist C D ∧ ¬ ∃ t : ℝ, D - C = t • (B' - A) := by
  intro S A C B' D
  refine ⟨?_, ?_, ?_⟩
  · ext i; fin_cases i <;> norm_num [B', D]
  · have hSA : dist S A = 50 := by
      simp only [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, S, A]
      simp
    have hSC : dist S C = 100 := by
      simp only [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, S, C]
      simp
    have hAB : dist A B' = Real.sqrt 1625 := by
      simp only [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, A, B']
      simp
      norm_num
    have hCD : dist C D = 2 * Real.sqrt 1625 := by
      simp only [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, C, D]
      simp
      rw [show ((100:ℝ) - 30) ^ 2 + 40 ^ 2 = 2 ^ 2 * 1625 by norm_num, Real.sqrt_mul (by norm_num),
        Real.sqrt_sq (by norm_num)]
    have h0 : Real.sqrt 1625 ≠ 0 := by positivity
    rw [hSA, hSC, hAB, hCD]
    field_simp
    norm_num
  · rintro ⟨t, ht⟩
    have h0 := congrArg (fun x => x 0) ht
    have h1 := congrArg (fun x => x 1) ht
    simp [C, D, A, B'] at h0 h1
    norm_num at h0 h1
    linarith

/-- Razlaga 4: sorazmerje SA : AC = AB : CD je napačno. Protiprimer z vzporednicama v evklidski ravnini:
S(0, 0), A(3, 0), C(9, 0), B(0, 3), D(0, 9); D − C = 3·(B − A) (AB ∥ CD), SA : AC = 3 : 6 = 1/2, a
AB : CD = √18 : (3√18) = 1/3.
trditev: MAT-OS-9/talesov-izrek#del-ni-za-vzporednici
besedilo: »Sorazmerje $SA : AC = AB : CD$ je napačno.« -/
theorem del_ni_za_vzporednici :
    let S : EuclideanSpace ℝ (Fin 2) := !₂[0, 0]
    let A : EuclideanSpace ℝ (Fin 2) := !₂[3, 0]
    let C : EuclideanSpace ℝ (Fin 2) := !₂[9, 0]
    let B : EuclideanSpace ℝ (Fin 2) := !₂[0, 3]
    let D : EuclideanSpace ℝ (Fin 2) := !₂[0, 9]
    D - C = (3:ℝ) • (B - A) ∧ dist S A / dist A C = 1 / 2 ∧ dist A B / dist C D = 1 / 3 ∧
    dist S A / dist A C ≠ dist A B / dist C D := by
  intro S A C B D
  have hSA : dist S A = 3 := by
    simp only [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, S, A]
    simp
  have hAC : dist A C = 6 := by
    simp only [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, A, C]
    norm_num
  have hAB : dist A B = Real.sqrt 18 := by
    simp only [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, A, B]
    simp
    norm_num
  have hCD : dist C D = 3 * Real.sqrt 18 := by
    simp only [EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, C, D]
    simp
    rw [show (9:ℝ) ^ 2 + 9 ^ 2 = 3 ^ 2 * 18 by norm_num, Real.sqrt_mul (by norm_num),
      Real.sqrt_sq (by norm_num)]
  have h0 : Real.sqrt 18 ≠ 0 := by positivity
  have h2 : dist A B / dist C D = 1 / 3 := by rw [hAB, hCD]; field_simp
  refine ⟨?_, by rw [hSA, hAC]; norm_num, h2, ?_⟩
  · ext i; fin_cases i <;> norm_num [B, A, C, D]
  · rw [h2, hSA, hAC]; norm_num

/-! ## Razlaga 6 in 7: deljenje daljice -/

section Deljenje

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Smer (0, 1) in daljica od (0, 0) do (10, 0) nista vzporedni.
pomozno – orodje (konkretna daljica in poltrak) -/
theorem kot_daljice : LinearIndependent ℝ ![((0:ℝ), (1:ℝ)), ((10:ℝ), (0:ℝ)) - (0:ℝ × ℝ)] := by
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp at h1 h2
  exact ⟨h2, h1⟩

/-- Razlaga 7 in Povzetek (deljenje v razmerju m : n): z P_k = A + k·w (w ni vzporeden z AB) točka
T = A + (m/(m+n))·(B − A) leži na vzporednici k P_{m+n}B skozi P_m; to je edina točka premice AB na tej
vzporednici; in AT : TB = m : n.
trditev: MAT-OS-9/talesov-izrek#deljenje
besedilo: »Ta seka $AB$ v točki $T$, za katero velja $AT : TB = m : n$.« -/
theorem deljenje (A B w : V) (hi : LinearIndependent ℝ ![w, B - A]) (m n : ℝ) (hm : 0 < m) (hn : 0 < n) :
    (A + (m / (m + n)) • (B - A)) - (A + m • w) = (m / (m + n)) • (B - (A + (m + n) • w)) ∧
    (∀ s r : ℝ, (A + s • (B - A)) - (A + m • w) = r • (B - (A + (m + n) • w)) → s = m / (m + n)) ∧
    dist A (A + (m / (m + n)) • (B - A)) / dist (A + (m / (m + n)) • (B - A)) B = m / n := by
  have hmn : m + n ≠ 0 := by linarith
  refine ⟨?_, ?_, ?_⟩
  · have e : (m / (m + n)) * (m + n) = m := by field_simp
    linear_combination (norm := module) e • w
  · intro s r h
    have h0 : (r * (m + n) - m) • w + (s - r) • (B - A) = 0 := by
      linear_combination (norm := module) h
    obtain ⟨h1, h2⟩ := LinearIndependent.pair_iff.mp hi _ _ h0
    have hr : r = m / (m + n) := by field_simp; linarith
    linarith
  · have hBA : ‖B - A‖ ≠ 0 := norm_ne_zero_iff.mpr (hi.ne_zero 1)
    have e1 : dist A (A + (m / (m + n)) • (B - A)) = m / (m + n) * ‖B - A‖ := by
      rw [dist_vrh, abs_of_pos (by positivity)]
    have e2 : dist (A + (m / (m + n)) • (B - A)) B = n / (m + n) * ‖B - A‖ := by
      rw [dist_eq_norm]
      have : A + (m / (m + n)) • (B - A) - B = (-(n / (m + n))) • (B - A) := by
        have e : m / (m + n) + n / (m + n) = 1 := by field_simp
        linear_combination (norm := module) e • (B - A)
      rw [this, norm_smul, Real.norm_eq_abs, abs_neg, abs_of_pos (by positivity)]
    rw [e1, e2]
    field_simp
/-- Predpostavke trditve `deljenje` se dajo izpolniti. -/
example := (deljenje (0:ℝ × ℝ) ((10:ℝ), (0:ℝ)) ((0:ℝ), (1:ℝ)) kot_daljice 2 3 (by norm_num) (by norm_num)).2.1
  (2/5) (2/5) (by ext <;> simp; norm_num)

/-- Razlaga 6 (deljenje na N enakih delov), povezava s konstrukcijo: iz `deljenje` za m = k, n = N − k
(0 < k < N): vzporednica skozi P_k = A + k·w k P_N B seka premico AB natanko v T_k = A + (k/N)·(B − A).
trditev: MAT-OS-9/talesov-izrek#konstrukcija-t
besedilo: »Poltrak in $AB$ sta zdaj kraka kota z vrhom $A$. Več vzporednic odreže na obeh krakih sorazmerne odseke.« -/
theorem konstrukcija_T (A B w : V) (hi : LinearIndependent ℝ ![w, B - A]) (N k : ℕ) (hk : 0 < k) (hkN : k < N) :
    (A + ((k:ℝ) / N) • (B - A)) - (A + (k:ℝ) • w) = ((k:ℝ) / N) • (B - (A + (N:ℝ) • w)) ∧
    (∀ s r : ℝ, (A + s • (B - A)) - (A + (k:ℝ) • w) = r • (B - (A + (N:ℝ) • w)) → s = (k:ℝ) / N) := by
  have hk' : (0:ℝ) < k := by exact_mod_cast hk
  have hkN' : (0:ℝ) < (N:ℝ) - k := by
    have : (k:ℝ) < N := by exact_mod_cast hkN
    linarith
  have e : (k:ℝ) + ((N:ℝ) - k) = N := by ring
  have h := deljenje A B w hi (k:ℝ) ((N:ℝ) - k) hk' hkN'
  rw [e] at h
  exact ⟨h.1, h.2.1⟩
/-- Predpostavke trditve `konstrukcija_T` se dajo izpolniti. -/
example := (konstrukcija_T (0:ℝ × ℝ) ((10:ℝ), (0:ℝ)) ((0:ℝ), (1:ℝ)) kot_daljice 5 2 (by norm_num)
  (by norm_num)).2 (2/5) (2/5) (by ext <;> simp)

/-- Razlaga 6 (deljenje na N enakih delov): točke T_k = A + (k/N)·(B − A) (po `konstrukcija_T` presečišča
vzporednic z AB) razdelijo AB na dele enake dolžine AB/N; T_0 = A, T_N = B.
trditev: MAT-OS-9/talesov-izrek#enaki-deli
besedilo: »Na poltraku so vsi odseki enaki, zato so enaki tudi odseki na $AB$.« -/
theorem enaki_deli (A B : V) (N : ℕ) (hN : 0 < N) (k : ℕ) :
    dist (A + ((k:ℝ) / N) • (B - A)) (A + (((k:ℝ) + 1) / N) • (B - A)) = dist A B / N ∧
    A + ((0:ℝ) / N) • (B - A) = A ∧ A + ((N:ℝ) / N) • (B - A) = B := by
  have hN' : (N:ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  refine ⟨?_, by simp, ?_⟩
  · rw [dist_krak, dist_eq_norm, norm_sub_rev]
    have : (k:ℝ) / N - ((k:ℝ) + 1) / N = -(1 / N) := by field_simp; ring
    rw [this, abs_neg, abs_of_pos (by positivity)]
    ring
  · rw [div_self hN', one_smul]; abel
/-- Predpostavke trditve `enaki_deli` se dajo izpolniti. -/
example := enaki_deli (0:ℝ × ℝ) ((10:ℝ), (0:ℝ)) 5 (by norm_num) 2

end Deljenje

/-- Razlaga 6, preizkus: na poltraku so krajišča odsekov A + k·w (k = 0, …, 7), T_k pa je točka premice AB na vzporednici skozi
k-to krajišče k zveznici zadnjega krajišča z B. Potem je T_0 = A, T_7 = B in vsaki sosednji točki sta oddaljeni za AB : 7,
torej dobiš 7 enakih delov.
trditev: MAT-OS-9/talesov-izrek#sedem-delov
besedilo: »Na $7$ enakih delov.« -/
theorem sedem_delov {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] (A B w : V)
    (hi : LinearIndependent ℝ ![w, B - A]) (T : ℕ → V)
    (h : ∀ k ≤ 7, (∃ s : ℝ, T k = A + s • (B - A)) ∧
      ∃ r : ℝ, T k - (A + (k:ℝ) • w) = r • (B - (A + (7:ℝ) • w))) :
    T 0 = A ∧ T 7 = B ∧ ∀ k < 7, dist (T k) (T (k + 1)) = dist A B / 7 := by
  have t : ∀ k ≤ 7, T k = A + ((k:ℝ) / 7) • (B - A) := by
    intro k hk
    obtain ⟨⟨s, hs⟩, r, hr⟩ := h k hk
    rw [hs] at hr
    have h0 : (r * 7 - k) • w + (s - r) • (B - A) = 0 := by linear_combination (norm := module) hr
    obtain ⟨h1, h2⟩ := LinearIndependent.pair_iff.mp hi _ _ h0
    rw [hs, show s = (k:ℝ) / 7 by linarith]
  refine ⟨by rw [t 0 (by norm_num)]; simp, by rw [t 7 le_rfl]; norm_num, fun k hk => ?_⟩
  rw [t k hk.le, t (k + 1) hk, Nat.cast_add, Nat.cast_one]
  exact_mod_cast (enaki_deli A B 7 (by norm_num) k).1
/-- Predpostavke trditve `sedem_delov` se dajo izpolniti (daljica dolžine 10, T_k = A + (k/7)·(B − A)). -/
example := (sedem_delov (0:ℝ × ℝ) ((10:ℝ), (0:ℝ)) ((0:ℝ), (1:ℝ)) kot_daljice
  (fun k => (0:ℝ × ℝ) + ((k:ℝ) / 7) • (((10:ℝ), (0:ℝ)) - (0:ℝ × ℝ)))
  (fun k _ => ⟨⟨(k:ℝ) / 7, rfl⟩, (k:ℝ) / 7, by ext <;> simp⟩)).2.2 2 (by norm_num)

/-! ## Preizkusi v razlagi -/

/-- Razlaga 2, preizkus: 2 : 6 = 2,5 : SD natanko pri SD = 7,5 (SC je trikrat SA, SD = 3·2,5).
trditev: MAT-OS-9/talesov-izrek#preizkus2
besedilo: »$SC$ je trikrat daljši od $SA$, zato $SD = 3 \cdot 2{,}5 = 7{,}5\,\text{cm}$.« -/
theorem preizkus2 (x : ℝ) : (2:ℝ) / 6 = (5/2) / x ↔ x = 15/2 := by
  rw [sorazmerje _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Razlaga 2, preizkus: SC = 3·SA (6 = 3·2) in SD = 3·2,5 = 7,5.
trditev: MAT-OS-9/talesov-izrek#preizkus2-racun
besedilo: »$SC$ je trikrat daljši od $SA$, zato $SD = 3 \cdot 2{,}5 = 7{,}5\,\text{cm}$.« -/
theorem preizkus2_racun : (6:ℝ) = 3 * 2 ∧ (3:ℝ) * (5/2) = 15/2 := by norm_num

/-- Razlaga 3, preizkus: 4 : 2 = 6 : BD natanko pri BD = 3 (= 6 : 2).
trditev: MAT-OS-9/talesov-izrek#preizkus3
besedilo: »$AC$ je pol od $SA$, zato $BD = 6 : 2 = 3\,\text{cm}$.« -/
theorem preizkus3 (x : ℝ) : (4:ℝ) / 2 = 6 / x ↔ x = 3 := by
  rw [sorazmerje _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Razlaga 3, premisli: če je SC = 2,5·SA, je AC = SC − SA = 1,5·SA.
trditev: MAT-OS-9/talesov-izrek#premisli3
besedilo: »$AC = SC - SA = 2{,}5 \cdot SA - SA = 1{,}5 \cdot SA$.« -/
theorem premisli3 (SA : ℝ) : 5/2 * SA - SA = 3/2 * SA := by ring

/-- Bolj natančno (drugo sorazmerje iz prvega): če je SC = k·SA in SD = k·SB (k > 1), je AC = (k − 1)·SA,
BD = (k − 1)·SB in SA : AC = SB : BD.
trditev: MAT-OS-9/talesov-izrek#drugo-iz-prvega
besedilo: »Če je $SC = k \cdot SA$ in $SD = k \cdot SB$, je $AC = (k - 1) \cdot SA$ in $BD = (k - 1) \cdot SB$, torej $SA : AC = SB : BD$.« -/
theorem drugo_iz_prvega (SA SB k : ℝ) (hA : 0 < SA) (hB : 0 < SB) (hk : 1 < k) :
    k * SA - SA = (k - 1) * SA ∧ k * SB - SB = (k - 1) * SB ∧ SA / (k * SA - SA) = SB / (k * SB - SB) := by
  refine ⟨by ring, by ring, ?_⟩
  have h1 : k - 1 ≠ 0 := by linarith
  rw [show k * SA - SA = (k - 1) * SA by ring, show k * SB - SB = (k - 1) * SB by ring]
  field_simp
/-- Predpostavke trditve `drugo_iz_prvega` se dajo izpolniti. -/
example := drugo_iz_prvega 3 4 (5/2) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4, preizkus in Zakaj se tega učimo: 5 mm : 550 mm = CD : 384 000 km natanko pri
CD = 384 000·5 : 550, kar je ≈ 3 491 km (|CD − 3 491| < 1/2), torej približno 3 500 km (|CD − 3 500| < 10).
trditev: MAT-OS-9/talesov-izrek#luna
besedilo: »$CD = 384\,000 \cdot 5 : 550 \approx 3\,491\,\text{km}$, torej približno $3\,500\,\text{km}$.« -/
theorem luna (x : ℝ) :
    ((5:ℝ) / 550 = x / 384000 ↔ x = 384000 * 5 / 550) ∧
    |(384000:ℝ) * 5 / 550 - 3491| < 1/2 ∧ |(384000:ℝ) * 5 / 550 - 3500| < 10 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [div_eq_div_iff (by norm_num) (by norm_num)]
    constructor <;> intro h <;> linarith
  · rw [abs_lt]; constructor <;> norm_num
  · rw [abs_lt]; constructor <;> norm_num

/-- Razlaga 5, preizkus: 2 : 5 = 0,4 in 3 : 7,5 = 0,4.
trditev: MAT-OS-9/talesov-izrek#preizkus5
besedilo: »$2 : 5 = 0{,}4$ in $3 : 7{,}5 = 0{,}4$« -/
theorem preizkus5 : (2:ℝ) / 5 = 4/10 ∧ (3:ℝ) / (15/2) = 4/10 := by norm_num

/-- Razlaga 7, premisli: pri 2 : 3 ima cela daljica 2 + 3 = 5 delov; s 3 odseki bi dobil 1 : 2 ali 2 : 1
(1 + 2 = 3).
trditev: MAT-OS-9/talesov-izrek#premisli7
besedilo: »$AT$ ima $2$ dela, $TB$ ima $3$ dele, cela daljica $AB$ pa $2 + 3 = 5$ delov.« -/
theorem premisli7 : (2:ℕ) + 3 = 5 ∧ (1:ℕ) + 2 = 3 ∧ (2:ℕ) + 1 = 3 := by norm_num

/-! ## Povzetek (s točkami) -/

section Povzetek

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Povzetek 1: če je AB ∥ CD, A in C na enem, B in D na drugem kraku kota z vrhom S, veljata obe sorazmerji.
trditev: MAT-OS-9/talesov-izrek#povzetek-izrek
besedilo: »Če $AB \parallel CD$ ($A, C$ na enem kraku kota z vrhom $S$, $B, D$ na drugem), velja $SA : SC = SB : SD$ in $SA : AC = SB : BD$.« -/
theorem povzetek_izrek {S A C B D : V} (hk : NaKrakih S A C B D) (hp : Vzporedni A B C D) :
    dist S A / dist S C = dist S B / dist S D ∧ dist S A / dist A C = dist S B / dist B D :=
  ⟨(slika_razmerja ⟨hk, hp⟩).1, (slika_razmerja ⟨hk, hp⟩).2.1⟩
example := povzetek_izrek ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1.1)
  ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1.2)

/-- Povzetek 2: SA : SC = AB : CD (cela odseka od vrha, sorazmerje z delom SA : AC ne velja), trikotnika SAB in SCD sta
podobna (`Similar`: vse razdalje v istem razmerju).
trditev: MAT-OS-9/talesov-izrek#povzetek-vzporednici
besedilo: »Za vzporednici sami velja $SA : SC = AB : CD$, vedno s celima odsekoma od vrha (podobna trikotnika $SAB$ in $SCD$).« -/
theorem povzetek_vzporednici {S A C B D : V} (h : TalesovaSlika S A C B D) :
    dist S A / dist S C = dist A B / dist C D ∧ dist S A / dist A C ≠ dist A B / dist C D ∧
    Similar ![S, A, B] ![S, C, D] := by
  obtain ⟨k, hk, h1, h2, h3, e1, e2, e3, e4, e5⟩ := slika_k h
  have hk0 : 0 < k := by linarith
  have hk1 : 0 < k - 1 := by linarith
  refine ⟨(slika_razmerja h).2.2, ?_, ?_⟩
  · rw [e3, e4]; intro hh
    have : k * dist A B * dist S A = dist A B * ((k - 1) * dist S A) := by
      rw [div_eq_div_iff (by positivity) (by positivity)] at hh; linarith
    nlinarith [mul_pos h3 h1]
  · refine Similar.symm (similar_iff_exists_pos_dist_eq.mpr ⟨k, hk0, fun i j => ?_⟩)
    fin_cases i <;> fin_cases j <;> simp [e1, e2, e3, dist_comm C S, dist_comm A S, dist_comm D S, dist_comm B S,
      dist_comm D C, dist_comm B A]
example := povzetek_vzporednici ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1)

/-- Povzetek 3 (obrat s točkami): če A, C in B, D ležijo na krakih kota in je SA : SC = SB : SD, je AB ∥ CD (in obratno).
trditev: MAT-OS-9/talesov-izrek#povzetek-obrat
besedilo: »Obrat: če je $SA : SC = SB : SD$, sta $AB$ in $CD$ vzporedni.« -/
theorem povzetek_obrat {S A C B D : V} (h : NaKrakih S A C B D) :
    dist S A / dist S C = dist S B / dist S D ↔ Vzporedni A B C D := by
  refine ⟨fun hr => ?_, fun hp => (slika_razmerja ⟨h, hp⟩).1⟩
  obtain ⟨u, v, a, b, c, d, hi, ha, hac, hb, hd, rfl, rfl, rfl, rfl⟩ := h
  exact tales_obrat S u v hi a b c d ha hac hb hd hr
example := povzetek_obrat ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1.1)

/-- Povzetek 4 in Primer 2: točka T na premici AB in na vzporednici k P_{m+n}B skozi P_m, kjer je P_k = A + k·w
(m + n enakih odsekov na poltraku, ki ne leži na AB). -/
def Konstrukcija (A B w T : V) (m n : ℕ) : Prop :=
  LinearIndependent ℝ ![w, B - A] ∧ 0 < m ∧ 0 < n ∧ (∃ s : ℝ, T = A + s • (B - A)) ∧
    ∃ r : ℝ, T - (A + (m:ℝ) • w) = r • (B - (A + ((m:ℝ) + n) • w))

/-- Konstrukcija da natanko točko T = A + (m/(m + n))·(B − A).
pomozno – orodje (enolična točka konstrukcije iz izreka o deljenju) -/
theorem konstr_tocka {A B w : V} {m n : ℕ} (hi : LinearIndependent ℝ ![w, B - A]) (hm : 0 < m) (hn : 0 < n) (T : V) :
    Konstrukcija A B w T m n ↔ T = A + ((m:ℝ) / (m + n)) • (B - A) := by
  have h := deljenje A B w hi m n (by exact_mod_cast hm) (by exact_mod_cast hn)
  constructor
  · rintro ⟨-, -, -, ⟨s, rfl⟩, r, hr⟩
    rw [h.2.1 s r hr]
  · rintro rfl
    exact ⟨hi, hm, hn, ⟨_, rfl⟩, _, h.1⟩

/-- Dolžini delov pri konstrukciji: AT = m·d, TB = n·d, d = AB/(m + n) > 0.
pomozno – orodje (dolžini delov) -/
theorem konstr_dolzini {A B w T : V} {m n : ℕ} (h : Konstrukcija A B w T m n) :
    0 < dist A B / (m + n) ∧ dist A T = m * (dist A B / (m + n)) ∧ dist T B = n * (dist A B / (m + n)) := by
  obtain rfl := (konstr_tocka h.1 h.2.1 h.2.2.1 T).mp h
  have hm : (0:ℝ) < m := by exact_mod_cast h.2.1
  have hn : (0:ℝ) < n := by exact_mod_cast h.2.2.1
  have hBA : 0 < ‖B - A‖ := norm_pos_iff.mpr (h.1.ne_zero 1)
  have eB : A + (1:ℝ) • (B - A) = B := by rw [one_smul]; abel
  rw [dist_comm A B, dist_eq_norm B A]
  refine ⟨by positivity, ?_, ?_⟩
  · rw [dist_vrh, abs_of_pos (by positivity)]; ring
  · nth_rw 2 [← eB]
    rw [dist_krak, show (m:ℝ) / (m + n) - 1 = -(n / (m + n)) by field_simp; ring, abs_neg, abs_of_pos (by positivity)]
    ring

/-- Priča: A = 0, B = L (na realni osi), w = i, T = m·L/(m + n).
pomozno – orodje (konstrukcija obstaja) -/
theorem konstr_prica (L : ℝ) (hL : 0 < L) (m n : ℕ) (hm : 0 < m) (hn : 0 < n) :
    Konstrukcija (0:ℂ) (L:ℂ) Complex.I (0 + ((m:ℝ) / (m + n)) • ((L:ℂ) - 0)) m n ∧ dist (0:ℂ) (L:ℂ) = L := by
  refine ⟨(konstr_tocka ?_ hm hn _).mpr rfl, by
    rw [dist_zero_left, Complex.norm_real, Real.norm_of_nonneg hL.le]⟩
  rw [LinearIndependent.pair_iff]
  intro s t h
  have h1 := congrArg Complex.re h
  have h2 := congrArg Complex.im h
  simp [hL.ne'] at h1 h2
  exact ⟨h2, h1⟩

/-- Povzetek 4: vzporednica skozi P_m (pri m + n odsekih) seka AB v natanko eni točki T in AT : TB = m : n.
trditev: MAT-OS-9/talesov-izrek#povzetek-razmerje
besedilo: »za razmerje $m : n$ nanesemo $m + n$ odsekov in vzporednico narišemo skozi $P_m$.« -/
theorem povzetek_razmerje (A B w : V) (m n : ℕ) (hi : LinearIndependent ℝ ![w, B - A]) (hm : 0 < m) (hn : 0 < n) :
    (∃! T, Konstrukcija A B w T m n) ∧ ∀ T, Konstrukcija A B w T m n → dist A T / dist T B = m / n := by
  refine ⟨⟨_, (konstr_tocka hi hm hn _).mpr rfl, fun T hT => (konstr_tocka hi hm hn T).mp hT⟩, fun T hT => ?_⟩
  obtain ⟨h0, h1, h2⟩ := konstr_dolzini hT
  have hn' : (n:ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [h1, h2, mul_div_mul_right _ _ h0.ne']
example := (povzetek_razmerje (0:ℂ) ((10:ℝ):ℂ) Complex.I 2 3 ((konstr_prica 10 (by norm_num) 2 3 (by norm_num) (by norm_num)).1.1)
  (by norm_num) (by norm_num)).2 _ ((konstr_prica 10 (by norm_num) 2 3 (by norm_num) (by norm_num)).1)

end Povzetek

/-! ## Rešeni primeri -/

/-- Primer 1: 3 : 9 = 4 : SD ima natanko rešitev SD = 12, po korakih: 3·SD = 9·4 = 36, SD = 36 : 3 = 12.
trditev: MAT-OS-9/talesov-izrek#primer1
besedilo: »Daljica $SD$ meri $12\,\text{cm}$.« -/
theorem primer1 (x : ℝ) : (3:ℝ) / 9 = 4 / x ↔ x = 12 := by
  calc (3:ℝ) / 9 = 4 / x ↔ 3 * x = 9 * 4 := sorazmerje _ _ _ _ (by norm_num) (by norm_num) (by norm_num)
    _ ↔ 3 * x = 36 := by norm_num
    _ ↔ x = 36 / 3 := by constructor <;> intro h <;> linarith
    _ ↔ x = 12 := by norm_num

section Primer1

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Primer 1 (obrazec): SA : SC = SB : SD, odseka SC in SD sta cela (SC = SA + AC, SD = SB + BD).
trditev: MAT-OS-9/talesov-izrek#primer1-obrazec
besedilo: »$SA : SC = SB : SD$ (Talesov izrek, cela odseka od vrha)« -/
theorem primer1_obrazec {S A C B D : V} (h : TalesovaSlika S A C B D) :
    dist S A / dist S C = dist S B / dist S D ∧ dist S C = dist S A + dist A C ∧ dist S D = dist S B + dist B D := by
  obtain ⟨k, -, -, -, -, e1, e2, -, e4, e5⟩ := slika_k h
  exact ⟨(slika_razmerja h).1, by rw [e1, e4]; ring, by rw [e2, e5]; ring⟩
example := primer1_obrazec ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1)

/-- Primer 1, korak 1: iz SA = 3, SC = 9, SB = 4 na sliki izreka je 3 : 9 = 4 : SD.
trditev: MAT-OS-9/talesov-izrek#primer1-vstavimo
besedilo: »Vstavimo podatke, ker poznamo oba odseka na prvem kraku: $3 : 9 = 4 : SD$.« -/
theorem primer1_vstavimo {S A C B D : V} (h : TalesovaSlika S A C B D) (h1 : dist S A = 3) (h2 : dist S C = 9)
    (h3 : dist S B = 4) : 3 / 9 = 4 / dist S D := by
  have := (slika_razmerja h).1
  rwa [h1, h2, h3] at this
example := primer1_vstavimo ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1)
  ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).2.1)
  ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).2.2.1.trans (by norm_num))
  ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).2.2.2.2)

/-- Primer 1, korak 3: na sliki s SA = 3, SC = 9, SB = 4 je SD = 36 : 3 = 12.
trditev: MAT-OS-9/talesov-izrek#primer1-delimo
besedilo: »Delimo s $3$: $SD = 36 : 3 = 12\,\text{cm}$.« -/
theorem primer1_delimo {S A C B D : V} (h : TalesovaSlika S A C B D) (h1 : dist S A = 3) (h2 : dist S C = 9)
    (h3 : dist S B = 4) : 3 * dist S D = 36 ∧ dist S D = 36 / 3 ∧ (36:ℝ) / 3 = 12 := by
  have := (primer1 _).mp (primer1_vstavimo h h1 h2 h3)
  rw [this]; norm_num
example := primer1_delimo ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1)
  ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).2.1)
  ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).2.2.1.trans (by norm_num))
  ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).2.2.2.2)

end Primer1

/-- Primer 1, preizkus: 3 : 9 = 1/3 in 4 : 12 = 1/3.
trditev: MAT-OS-9/talesov-izrek#primer1-preizkus
besedilo: »Preizkus: $3 : 9 = \dfrac{1}{3}$ in $4 : 12 = \dfrac{1}{3}$.« -/
theorem primer1_preizkus : (3:ℝ) / 9 = 1/3 ∧ (4:ℝ) / 12 = 1/3 := by norm_num

section Primer2

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Primer 2 (obrazec): pri konstrukciji z m + n enakimi odseki je d = AB : (m + n), AT = m·d, TB = n·d; odseki
P_kP_{k+1} na poltraku so vsi dolgi ‖w‖.
trditev: MAT-OS-9/talesov-izrek#primer2-obrazec
besedilo: »Na poltrak nanesemo $m + n$ enakih odsekov. En del: $d = \dfrac{AB}{m + n}$, nato $AT = m \cdot d$ in $TB = n \cdot d$.« -/
theorem primer2_obrazec {A B w T : V} {m n : ℕ} (h : Konstrukcija A B w T m n) :
    (∀ k : ℕ, dist (A + (k:ℝ) • w) (A + ((k:ℝ) + 1) • w) = ‖w‖) ∧
    ∃ d : ℝ, d = dist A B / (m + n) ∧ dist A T = m * d ∧ dist T B = n * d := by
  refine ⟨fun k => ?_, _, rfl, (konstr_dolzini h).2⟩
  rw [dist_krak]; simp
example := primer2_obrazec ((konstr_prica 10 (by norm_num) 2 3 (by norm_num) (by norm_num)).1)

/-- Primer 2, korak 1: pri 2 + 3 = 5 odsekih vzporednica k P₅B skozi P₂ = A + 2w seka premico AB v natanko eni točki T; ta
leži med A in B (T = A + (2/5)·(B − A)).
trditev: MAT-OS-9/talesov-izrek#primer2-konstrukcija
besedilo: »Konstrukcija: iz $A$ nariši poltrak in nanj nanesi $2 + 3 = 5$ enakih odsekov. Poveži $P_5$ z $B$ in skozi $P_2$ nariši vzporednico k $P_5B$. Kjer seka $AB$, je $T$« -/
theorem primer2_konstrukcija (A B w : V) (hi : LinearIndependent ℝ ![w, B - A]) :
    2 + 3 = 5 ∧ (∃! T, (∃ s : ℝ, T = A + s • (B - A)) ∧ ∃ r : ℝ, T - (A + (2:ℝ) • w) = r • (B - (A + (5:ℝ) • w))) ∧
    ∀ T, Konstrukcija A B w T 2 3 ↔ T = A + (2 / 5 : ℝ) • (B - A) := by
  have e : ∀ T, Konstrukcija A B w T 2 3 ↔ T = A + (2 / 5 : ℝ) • (B - A) := fun T => by
    rw [konstr_tocka hi (by norm_num) (by norm_num)]; norm_num
  have f : ∀ T, ((∃ s : ℝ, T = A + s • (B - A)) ∧ ∃ r : ℝ, T - (A + (2:ℝ) • w) = r • (B - (A + (5:ℝ) • w))) ↔
      Konstrukcija A B w T 2 3 := fun T => by
    simp only [Konstrukcija, hi, true_and, Nat.ofNat_pos, Nat.cast_ofNat, show (2:ℝ) + 3 = 5 by norm_num]
  refine ⟨rfl, ?_, e⟩
  simp only [f, e, existsUnique_eq]
example := primer2_konstrukcija (0:ℂ) ((10:ℝ):ℂ) Complex.I ((konstr_prica 10 (by norm_num) 2 3 (by norm_num) (by norm_num)).1.1)

/-- Primer 2, korak 2: P₂T ∥ P₅B, AT : TB = AP₂ : P₂P₅ = 2 : 3 (P_k = A + k·w).
trditev: MAT-OS-9/talesov-izrek#primer2-zakaj
besedilo: »Zakaj deluje: $P_2T \parallel P_5B$, zato je $AT : TB = AP_2 : P_2P_5 = 2 : 3$.« -/
theorem primer2_zakaj {A B w T : V} (h : Konstrukcija A B w T 2 3) :
    Vzporedni (A + (5:ℝ) • w) B (A + (2:ℝ) • w) T ∧
    dist A T / dist T B = dist A (A + (2:ℝ) • w) / dist (A + (2:ℝ) • w) (A + (5:ℝ) • w) ∧
    dist A (A + (2:ℝ) • w) / dist (A + (2:ℝ) • w) (A + (5:ℝ) • w) = 2 / 3 := by
  obtain ⟨h0, h1, h2⟩ := konstr_dolzini h
  have hw : ‖w‖ ≠ 0 := norm_ne_zero_iff.mpr (h.1.ne_zero 0)
  have e : dist A (A + (2:ℝ) • w) / dist (A + (2:ℝ) • w) (A + (5:ℝ) • w) = 2 / 3 := by
    rw [dist_vrh, dist_krak, mul_div_mul_right _ _ hw]; norm_num [abs_of_neg]
  refine ⟨?_, ?_, e⟩
  · obtain ⟨-, -, -, -, r, hr⟩ := h
    norm_num at hr
    exact ⟨r, hr⟩
  · rw [e, h1, h2, mul_div_mul_right _ _ h0.ne']; norm_num
example := primer2_zakaj ((konstr_prica 10 (by norm_num) 2 3 (by norm_num) (by norm_num)).1)

/-- Primer 2, korak 3: pri AB = 10 je en del d = 10 : 5 = 2, cela daljica ima 2 + 3 = 5 takih delov (AT = 2d, TB = 3d).
trditev: MAT-OS-9/talesov-izrek#primer2-del
besedilo: »En del meri $d = 10 : 5 = 2\,\text{cm}$, ker ima cela daljica $5$ delov.« -/
theorem primer2_del {A B w T : V} (h : Konstrukcija A B w T 2 3) (hAB : dist A B = 10) :
    ∃ d : ℝ, d = 10 / 5 ∧ d = 2 ∧ dist A T = 2 * d ∧ dist T B = 3 * d ∧ dist A B = 5 * d := by
  obtain ⟨-, h1, h2⟩ := konstr_dolzini h
  rw [hAB] at h1 h2
  refine ⟨2, by norm_num, rfl, ?_, ?_, ?_⟩
  · rw [h1]; norm_num
  · rw [h2]; norm_num
  · rw [hAB]; norm_num
example := primer2_del ((konstr_prica 10 (by norm_num) 2 3 (by norm_num) (by norm_num)).1)
  ((konstr_prica 10 (by norm_num) 2 3 (by norm_num) (by norm_num)).2)

/-- Primer 2, korak 5: za AT = 4 in TB = 6 (konstrukcija pri AB = 10) je 4 + 6 = 10 = AB in 4 : 6 = 2 : 3.
trditev: MAT-OS-9/talesov-izrek#primer2-preizkus
besedilo: »Preizkus: $4 + 6 = 10$ in $4 : 6 = 2 : 3$.« -/
theorem primer2_preizkus {A B w T : V} (h : Konstrukcija A B w T 2 3) (hAB : dist A B = 10) :
    dist A T = 4 ∧ dist T B = 6 ∧ dist A T + dist T B = dist A B ∧ (4:ℝ) + 6 = 10 ∧ (4:ℝ) / 6 = 2 / 3 := by
  obtain ⟨d, -, rfl, h1, h2, -⟩ := primer2_del h hAB
  rw [h1, h2, hAB]; norm_num
example := primer2_preizkus ((konstr_prica 10 (by norm_num) 2 3 (by norm_num) (by norm_num)).1)
  ((konstr_prica 10 (by norm_num) 2 3 (by norm_num) (by norm_num)).2)

end Primer2

/-- Primer 2: en del d = 10 : 5 = 2 cm, AT = 2·2 = 4, TB = 3·2 = 6; preizkus 4 + 6 = 10 in 4 : 6 = 2 : 3.
trditev: MAT-OS-9/talesov-izrek#primer2-racun
besedilo: »$AT = 2 \cdot 2 = 4\,\text{cm}$ in $TB = 3 \cdot 2 = 6\,\text{cm}$.« -/
theorem primer2_racun :
    (10:ℝ) / (2 + 3) = 10 / 5 ∧ (10:ℝ) / 5 = 2 ∧ (2:ℝ) * 2 = 4 ∧ (3:ℝ) * 2 = 6 ∧ (4:ℝ) + 6 = 10 ∧
    (4:ℝ) / 6 = 2 / 3 := by norm_num

/-- Primer 2: AT + TB = 10 in AT : TB = 2 : 3 natanko pri AT = 4, TB = 6.
trditev: MAT-OS-9/talesov-izrek#primer2
besedilo: »Točka $T$ je $4\,\text{cm}$ od $A$ in $6\,\text{cm}$ od $B$.« -/
theorem primer2 (x y : ℝ) : (x + y = 10 ∧ x / y = 2 / 3) ↔ (x = 4 ∧ y = 6) := by
  constructor
  · rintro ⟨h1, h2⟩
    have hy : y ≠ 0 := by
      rintro rfl; norm_num at h2
    rw [div_eq_div_iff hy (by norm_num)] at h2
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

section Primer3

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Primer 3 (obrazec): SA : SC = AB : CD; odseka segata od vrha S (SC = SA + AC).
trditev: MAT-OS-9/talesov-izrek#primer3-obrazec
besedilo: »$SA : SC = AB : CD$ (vzporednici in cela odseka od vrha)« -/
theorem primer3_obrazec {S A C B D : V} (h : TalesovaSlika S A C B D) :
    dist S A / dist S C = dist A B / dist C D ∧ dist S C = dist S A + dist A C :=
  ⟨(slika_razmerja h).2.2, (primer1_obrazec h).2.1⟩
example := primer3_obrazec ((slika_pravokotna 2 1 3 (by norm_num) (by norm_num) (by norm_num)).1)

/-- Primer 3, korak 2: oko S, premer Lune AB = 3 474 vzporeden s premerom Sonca CD = 1 392 000, SC = 149 600 000 (km):
SA : 149 600 000 = 3 474 : 1 392 000.
trditev: MAT-OS-9/talesov-izrek#primer3-vstavimo
besedilo: »Vstavimo: $SA : 149\,600\,000 = 3\,474 : 1\,392\,000$.« -/
theorem primer3_vstavimo {S A C B D : V} (h : TalesovaSlika S A C B D) (h1 : dist A B = 3474) (h2 : dist C D = 1392000)
    (h3 : dist S C = 149600000) : dist S A / 149600000 = 3474 / 1392000 := by
  have := (slika_razmerja h).2.2
  rwa [h1, h2, h3] at this

/-- Slika z AB = 3 474, CD = 1 392 000, SC = 149 600 000 obstaja.
pomozno – orodje (priča) -/
theorem prica_mrk : ∃ S A C B D : ℂ, TalesovaSlika S A C B D ∧ dist A B = 3474 ∧ dist C D = 1392000 ∧
    dist S C = 149600000 := by
  have h := slika_pravokotna (149600000 * 3474 / 1392000) 3474 (1392000 / 3474) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨_, _, _, _, _, h.1, h.2.2.1, h.2.2.2.trans (by norm_num), h.2.1.trans (by norm_num)⟩
example : ∃ S A C B D : ℂ, TalesovaSlika S A C B D ∧ dist S A / 149600000 = 3474 / 1392000 := by
  obtain ⟨S, A, C, B, D, h, h1, h2, h3⟩ := prica_mrk
  exact ⟨S, A, C, B, D, h, primer3_vstavimo h h1 h2 h3⟩

/-- Primer 3, korak 3: razdalja, pri kateri Luna ravno pokrije Sonce, je SA = 149 600 000 · 3 474 : 1 392 000.
trditev: MAT-OS-9/talesov-izrek#primer3-izrazimo
besedilo: »Izrazimo $SA$: $SA = 149\,600\,000 \cdot 3\,474 : 1\,392\,000$.« -/
theorem primer3_izrazimo {S A C B D : V} (h : TalesovaSlika S A C B D) (h1 : dist A B = 3474) (h2 : dist C D = 1392000)
    (h3 : dist S C = 149600000) : dist S A = 149600000 * 3474 / 1392000 := by
  have := primer3_vstavimo h h1 h2 h3
  rw [div_eq_div_iff (by norm_num) (by norm_num)] at this
  rw [eq_div_iff (by norm_num)]; linarith
example : ∃ S A C B D : ℂ, TalesovaSlika S A C B D ∧ dist S A = 149600000 * 3474 / 1392000 := by
  obtain ⟨S, A, C, B, D, h, h1, h2, h3⟩ := prica_mrk
  exact ⟨S, A, C, B, D, h, primer3_izrazimo h h1 h2 h3⟩

end Primer3

/-- Primer 3: SA : 149 600 000 = 3 474 : 1 392 000 natanko pri SA = 149 600 000·3 474 : 1 392 000 ≈ 373 355 km
(|SA − 373 355| < 1/2), približno 373 000 km (|SA − 373 000| < 500), in 357 000 < SA < 407 000.
trditev: MAT-OS-9/talesov-izrek#primer3
besedilo: »Izračunamo: $SA \approx 373\,355\,\text{km}$, torej približno $373\,000\,\text{km}$.« -/
theorem primer3 (x : ℝ) :
    (x / 149600000 = (3474:ℝ) / 1392000 ↔ x = 149600000 * 3474 / 1392000) ∧
    |(149600000:ℝ) * 3474 / 1392000 - 373355| < 1/2 ∧ |(149600000:ℝ) * 3474 / 1392000 - 373000| < 500 ∧
    (357000:ℝ) < 149600000 * 3474 / 1392000 ∧ (149600000:ℝ) * 3474 / 1392000 < 407000 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num⟩
  · rw [div_eq_div_iff (by norm_num) (by norm_num)]
    constructor <;> intro h
    · field_simp; linarith
    · rw [h]; ring
  · rw [abs_lt]; constructor <;> norm_num
  · rw [abs_lt]; constructor <;> norm_num

section Primer4

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Primer 4 (obrazec): SA : AC = SB : BD; AC in BD sta dela med vzporednicama (AC = SC − SA, BD = SD − SB).
trditev: MAT-OS-9/talesov-izrek#primer4-obrazec
besedilo: »$SA : AC = SB : BD$ (odseka med vzporednicama)« -/
theorem primer4_obrazec {S A C B D : V} (h : TalesovaSlika S A C B D) :
    dist S A / dist A C = dist S B / dist B D ∧ dist A C = dist S C - dist S A ∧ dist B D = dist S D - dist S B := by
  obtain ⟨h1, h2, h3⟩ := primer1_obrazec h
  exact ⟨(slika_razmerja h).2.1, by linarith, by linarith⟩
example := primer4_obrazec ((slika_i 6 9 (5/3) (by norm_num) (by norm_num) (by norm_num)).1)

/-- Primer 4, korak 1: na sliki izreka s SA = 6, AC = 4, SB = 9 je 6 : 4 = 9 : BD.
trditev: MAT-OS-9/talesov-izrek#primer4-vstavimo
besedilo: »Podan je odsek med vzporednicama $AC$, iščemo odsek med vzporednicama $BD$, zato vzamemo drugo sorazmerje: $6 : 4 = 9 : BD$.« -/
theorem primer4_vstavimo {S A C B D : V} (h : TalesovaSlika S A C B D) (h1 : dist S A = 6) (h2 : dist A C = 4)
    (h3 : dist S B = 9) : 6 / 4 = 9 / dist B D := by
  have := (slika_razmerja h).2.1
  rwa [h1, h2, h3] at this
example := primer4_vstavimo ((slika_i 6 9 (5/3) (by norm_num) (by norm_num) (by norm_num)).1)
  ((slika_i 6 9 (5/3) (by norm_num) (by norm_num) (by norm_num)).2.1)
  ((slika_i 6 9 (5/3) (by norm_num) (by norm_num) (by norm_num)).2.2.2.1.trans (by norm_num))
  ((slika_i 6 9 (5/3) (by norm_num) (by norm_num) (by norm_num)).2.2.2.2)

end Primer4

/-- Primer 4: 6 : 4 = 9 : BD ima natanko rešitev BD = 6, po korakih: 6·BD = 4·9 = 36, BD = 36 : 6 = 6.
trditev: MAT-OS-9/talesov-izrek#primer4
besedilo: »$6 \cdot BD = 36$, zato $BD = 36 : 6 = 6\,\text{cm}$.« -/
theorem primer4 (x : ℝ) : (6:ℝ) / 4 = 9 / x ↔ x = 6 := by
  calc (6:ℝ) / 4 = 9 / x ↔ 6 * x = 4 * 9 := sorazmerje _ _ _ _ (by norm_num) (by norm_num) (by norm_num)
    _ ↔ 6 * x = 36 := by norm_num
    _ ↔ x = 36 / 6 := by constructor <;> intro h <;> linarith
    _ ↔ x = 6 := by norm_num

/-- Primer 4, preizkus: 6 : 4 = 1,5 in 9 : 6 = 1,5.
trditev: MAT-OS-9/talesov-izrek#primer4-preizkus
besedilo: »Preizkus: $6 : 4 = 1{,}5$ in $9 : 6 = 1{,}5$.« -/
theorem primer4_preizkus : (6:ℝ) / 4 = 3/2 ∧ (9:ℝ) / 6 = 3/2 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1: napačno sorazmerje 6 : 4 = 9 : SD bi dalo SD = 6; pravilno je SA : SC = SB : SD s
SC = 6 + 4 = 10, torej SD = 15 (= 9 + BD, BD = 6).
pomozno – lekcija napačnega rezultata SD = 6 in pravilnega SD = 15 ne navede (pove le, katera odseka vzeti) -/
theorem napaka_cel_del (x : ℝ) : ((6:ℝ) / 4 = 9 / x ↔ x = 6) ∧ ((6:ℝ) / (6 + 4) = 9 / x ↔ x = 15) ∧
    (9:ℝ) + 6 = 15 := by
  refine ⟨primer4 x, ?_, by norm_num⟩
  rw [sorazmerje _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Pogoste napake 1: del na enem in cel odsek na drugem kraku nista sorazmerna (SA : AC ≠ SB : SD, SA : SC ≠ SB : BD); dela
sta (SA : AC = SB : BD), cela odseka tudi (SA : SC = SB : SD), pri vzporednicah velja cel odsek (SA : SC = AB : CD, ne del).
trditev: MAT-OS-9/talesov-izrek#napaka-vrsta-odseka
besedilo: »Napaka: na prvem kraku je del med vzporednicama, na drugem pa cel odsek od vrha. Na obeh krakih vzemi isto vrsto odseka: $SA : AC = SB : BD$ ali $SA : SC = SB : SD$. Pri vzporednicah $AB$ in $CD$ vedno vzemi cel odsek: $SA : SC = AB : CD$.« -/
theorem napaka_vrsta_odseka {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {S A C B D : V}
    (h : TalesovaSlika S A C B D) : (dist S A / dist A C ≠ dist S B / dist S D ∧ dist S A / dist S C ≠ dist S B / dist B D) ∧
    dist S A / dist A C = dist S B / dist B D ∧ dist S A / dist S C = dist S B / dist S D ∧
    dist S A / dist S C = dist A B / dist C D ∧ dist S A / dist A C ≠ dist A B / dist C D := by
  obtain ⟨r1, r2, r3⟩ := slika_razmerja h
  obtain ⟨-, p1, p2⟩ := obrazec_deli h
  obtain ⟨-, s1, s2⟩ := primer1_obrazec h
  obtain ⟨k, -, h1, h2, -⟩ := slika_k h
  have a1 : dist S A / dist S C < dist S A / dist A C := div_lt_div_of_pos_left h1 p1 (by linarith)
  exact ⟨⟨by rw [← r1]; exact a1.ne', by rw [← r2]; exact a1.ne⟩, r2, r1, r3, by rw [← r3]; exact a1.ne'⟩
example := napaka_vrsta_odseka ((slika_i 6 9 (5/3) (by norm_num) (by norm_num) (by norm_num)).1)

/-- Pogoste napake 2: pri SA = 2, SC = 8 je SC štirikrat SA, zato je SD = 4·SB (iz 2 : 8 = SB : SD, SB ≠ 0);
pravilo »za isto razliko« bi dalo SD = SB + 6, kar je pri SB ≠ 2 drugo število.
trditev: MAT-OS-9/talesov-izrek#napaka-razlika
besedilo: »Pri $SA = 2$, $SC = 8$ je $SC$ štirikrat daljši, zato je tudi $SD = 4 \cdot SB$.« -/
theorem napaka_razlika (SB SD : ℝ) (hB : SB ≠ 0) : ((2:ℝ) / 8 = SB / SD ↔ SD = 4 * SB) ∧ (8:ℝ) = 4 * 2 ∧
    (SB ≠ 2 → 4 * SB ≠ SB + 6) := by
  refine ⟨?_, by norm_num, fun h h' => h (by linarith)⟩
  rw [sorazmerje _ _ _ _ (by norm_num) (by norm_num) hB]
  constructor <;> intro h <;> linarith
/-- Predpostavke trditve `napaka_razlika` se dajo izpolniti. -/
example := ((napaka_razlika 3 12 (by norm_num)).2.2) (by norm_num)

/-- Pogoste napake 3 (obrnjeno sorazmerje): če je 0 < SA < SC in 0 < SB < SD, je SA : SC < 1 < SD : SB, zato
SA : SC = SD : SB ne more veljati.
trditev: MAT-OS-9/talesov-izrek#napaka-obrnjeno
besedilo: »Levo razmerje je zato manjše od $1$, desno večje od $1$, in ne moreta biti enaki.« -/
theorem napaka_obrnjeno (SA SC SB SD : ℝ) (h1 : 0 < SA) (h2 : SA < SC) (h3 : 0 < SB) (h4 : SB < SD) :
    SA / SC < 1 ∧ 1 < SD / SB ∧ SA / SC ≠ SD / SB := by
  have a : SA / SC < 1 := (div_lt_one (by linarith)).mpr h2
  have b : 1 < SD / SB := (one_lt_div h3).mpr h4
  exact ⟨a, b, by intro h; linarith⟩
/-- Predpostavke trditve `napaka_obrnjeno` se dajo izpolniti. -/
example := napaka_obrnjeno 2 6 3 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake 4: za AT : TB = 2 : 3 je en del AB : 5, ne AB : 3 (pri AB > 0).
trditev: MAT-OS-9/talesov-izrek#napaka-deli
besedilo: »en del pa je $AB : 5$, ne $AB : 3$« -/
theorem napaka_deli (AB : ℝ) (h : 0 < AB) : AB / (2 + 3) = AB / 5 ∧ AB / 5 ≠ AB / 3 := by
  refine ⟨by norm_num, ?_⟩
  intro h'
  field_simp at h'
  linarith
/-- Predpostavke trditve `napaka_deli` se dajo izpolniti. -/
example := napaka_deli 10 (by norm_num)

/-- Pogoste napake 5 (različne enote): 1 m = 1000 mm, zato je količnik x : y (x v mm, y v m) 1000-krat
količnik x : (1000y) (oba v mm); pri x ≠ 0, y ≠ 0 sta zato različna.
trditev: MAT-OS-9/talesov-izrek#napaka-enote
besedilo: »kdor ne pretvori, dobi rezultat, ki je za faktor $1\,000$ napačen.« -/
theorem napaka_enote (x y : ℝ) : x / y = 1000 * (x / (1000 * y)) := by
  by_cases hy : y = 0
  · subst hy; simp
  · field_simp

/-- Pogoste napake 5: pri x ≠ 0 in y ≠ 0 se razmerji x : y in x : (1000y) res razlikujeta.
pomozno – izrek pove le, da se razmerji razlikujeta; faktor 1000 iz besedila dokaže izrek napaka_enote -/
theorem napaka_enote_razlicno (x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) : x / y ≠ x / (1000 * y) := by
  intro h
  rw [div_eq_div_iff hy (by positivity)] at h
  have : x * y * 999 = 0 := by linarith
  simp_all

/-- Predpostavki `napaka_enote_razlicno` se dasta izpolniti (x = 2, y = 3). -/
example : (2:ℝ) ≠ 0 ∧ (3:ℝ) ≠ 0 := by norm_num

/-! ## Drugače: Na sliki -/

/-- Na sliki: če je druga vzporednica 2,5-krat dlje od vrha (SC = 2,5·SA), se 2,5-krat podaljšata odsek na drugem kraku in
prečna daljica; trikotnika sta podobna z razmerjem 2,5.
trditev: MAT-OS-9/talesov-izrek#lijak
besedilo: »Ko se od vrha oddaljiš $2{,}5$-krat dlje, se $2{,}5$-krat podaljšajo **vse** dolžine: odsek na drugem kraku in prečna daljica.« -/
theorem lijak {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {S A C B D : V} (h : TalesovaSlika S A C B D)
    (hk : dist S C = 2.5 * dist S A) : dist S D = 2.5 * dist S B ∧ dist C D = 2.5 * dist A B := by
  obtain ⟨k, -, h1, -, -, e1, e2, e3, -⟩ := slika_k h
  rw [e2, e3, mul_right_cancel₀ h1.ne' (hk.symm.trans e1)]
  exact ⟨rfl, rfl⟩
example := lijak ((slika_i 3 4 2.5 (by norm_num) (by norm_num) (by norm_num)).1) (by
  rw [(slika_i 3 4 2.5 (by norm_num) (by norm_num) (by norm_num)).2.2.1, (slika_i 3 4 2.5 (by norm_num) (by norm_num) (by norm_num)).2.1])

/-- Na sliki: 384 000 km = 38 400 000 000 cm; 38 400 000 000 : 55 je med 690 000 000 in 700 000 000
(»skoraj 700 000 000-krat«).
trditev: MAT-OS-9/talesov-izrek#na-sliki
besedilo: »Od očesa do krožca je $55\,\text{cm}$, do Lune pa skoraj $700\,000\,000$-krat dlje.« -/
theorem na_sliki : (384000:ℝ) * 100000 = 38400000000 ∧ (690000000:ℝ) < 38400000000 / 55 ∧
    (38400000000:ℝ) / 55 < 700000000 := by norm_num

/-! ## Bolj natančno: dokaz s ploščinami (v ravnini ℂ) -/

/-- Vektorski (križni) produkt v ravnini. -/
def kriz (u v : ℂ) : ℝ := u.re * v.im - u.im * v.re

/-- Ploščina trikotnika XYZ: osnovnica YZ krat višina iz X (razdalja X od premice YZ), deljeno z 2. -/
noncomputable def p (X Y Z : ℂ) : ℝ := dist Y Z * Metric.infDist X (line[ℝ, Y, Z] : Set ℂ) / 2

/-- Kvadrat dolžine v koordinatah.
pomozno – orodje -/
theorem norma_sq (z : ℂ) : ‖z‖ ^ 2 = z.re ^ 2 + z.im ^ 2 := by
  rw [Complex.sq_norm, Complex.normSq_apply]; ring

/-- Višina iz X na premico YZ, pomnožena z dolžino YZ, je |(Y − X) × (Z − X)|.
pomozno – orodje (razdalja točke od premice s križnim produktom) -/
theorem visina {X Y Z : ℂ} (h : Y ≠ Z) :
    dist Y Z * Metric.infDist X (line[ℝ, Y, Z] : Set ℂ) = |kriz (Y - X) (Z - X)| := by
  have hd : 0 < dist Y Z := dist_pos.mpr h
  have hN : dist Y Z ^ 2 = (Z - Y).re ^ 2 + (Z - Y).im ^ 2 := by rw [dist_comm, dist_eq_norm, norma_sq]
  have hN0 : 0 < (Z - Y).re ^ 2 + (Z - Y).im ^ 2 := by rw [← hN]; positivity
  have hW : ∀ r : ℝ, dist X (AffineMap.lineMap Y Z r) ^ 2 =
      ((Y - X).re + r * (Z - Y).re) ^ 2 + ((Y - X).im + r * (Z - Y).im) ^ 2 := fun r => by
    rw [dist_comm, dist_eq_norm, norma_sq, AffineMap.lineMap_apply]
    simp only [vsub_eq_sub, vadd_eq_add, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.add_im, Complex.smul_re,
      Complex.smul_im, smul_eq_mul]
    ring
  have hK : kriz (Y - X) (Z - X) = (Y - X).re * (Z - Y).im - (Y - X).im * (Z - Y).re := by
    simp only [kriz, Complex.sub_re, Complex.sub_im]; ring
  rw [hK]
  generalize (Y - X).re = q₁ at *
  generalize (Y - X).im = q₂ at *
  generalize (Z - Y).re = m₁ at *
  generalize (Z - Y).im = m₂ at *
  apply le_antisymm
  · have hle := Metric.infDist_le_dist_of_mem (x := X)
      (AffineMap.lineMap_mem_affineSpan_pair (-(q₁ * m₁ + q₂ * m₂) / (m₁ ^ 2 + m₂ ^ 2)) Y Z)
    refine (mul_le_mul_of_nonneg_left hle hd.le).trans (le_of_eq ?_)
    rw [← abs_of_nonneg (mul_nonneg hd.le dist_nonneg), ← sq_eq_sq_iff_abs_eq_abs, mul_pow, hN, hW]
    field_simp; ring
  · rw [← div_le_iff₀' hd]
    refine (Metric.le_infDist ⟨Y, left_mem_affineSpan_pair ℝ Y Z⟩).mpr fun W hWm => ?_
    obtain ⟨r, rfl⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp hWm
    rw [div_le_iff₀' hd, ← abs_of_nonneg (mul_nonneg hd.le dist_nonneg), ← sq_le_sq, mul_pow, hN, hW]
    nlinarith [sq_nonneg (m₁ * (q₁ + r * m₁) + m₂ * (q₂ + r * m₂))]

/-- Ploščina s križnim produktom.
pomozno – orodje -/
theorem p_kriz (X Y Z : ℂ) : p X Y Z = |kriz (Y - X) (Z - X)| / 2 := by
  rcases eq_or_ne Y Z with rfl | h
  · simp [p, kriz, mul_comm]
  · rw [p, visina h]

/-- Ploščine na krakih kota (brez vzporednosti): SA = a·|u|, SC = c·|u|, SB = b·|v|, SD = d·|v|, K = |u × v|/2 > 0.
pomozno – orodje (ploščine brez uporabe izreka) -/
theorem p_kraki {S A C B D : ℂ} (h : NaKrakih S A C B D) : ∃ a b c d m n K : ℝ, 0 < a ∧ a < c ∧ 0 < b ∧ 0 < d ∧ 0 < m ∧ 0 < n ∧
    0 < K ∧ dist S A = a * m ∧ dist S C = c * m ∧ dist S B = b * n ∧ dist S D = d * n ∧ p A S B = a * b * K ∧ p B S A = a * b * K ∧
    p A S D = a * d * K ∧ p S A D = a * d * K ∧ p B S C = c * b * K ∧ p S B C = c * b * K ∧ p S C D = c * d * K ∧
    p A C D = (c - a) * d * K ∧ (b < d → p B C D = c * (d - b) * K) := by
  obtain ⟨u, v, a, b, c, d, hi, ha, hac, hb, hd, rfl, rfl, rfl, rfl⟩ := h
  have hu : 0 < ‖u‖ := norm_pos_iff.mpr (hi.ne_zero 0)
  have hv : 0 < ‖v‖ := norm_pos_iff.mpr (hi.ne_zero 1)
  have hc : 0 < c := ha.trans hac
  have hK : kriz u v ≠ 0 := fun h0 => by
    have key : ∀ x y : ℝ, x * u.re + y * v.re = 0 → x * u.im + y * v.im = 0 → x = 0 ∧ y = 0 := fun x y h1 h2 =>
      LinearIndependent.pair_iff.mp hi x y (by apply Complex.ext <;> simp [h1, h2])
    unfold kriz at h0
    have a1 := key v.re (-u.re) (by ring) (by linarith)
    have a2 := key v.im (-u.im) (by linarith) (by ring)
    exact hi.ne_zero 1 (Complex.ext a1.1 a2.1)
  have q : ∀ (X Y Z : ℂ) (r : ℝ), 0 ≤ r → (kriz (Y - X) (Z - X) = r * kriz u v ∨ kriz (Y - X) (Z - X) = -(r * kriz u v)) →
      p X Y Z = r * (|kriz u v| / 2) := fun X Y Z r hr h => by
    rw [p_kriz]
    rcases h with h | h <;> rw [h]
    · rw [abs_mul, abs_of_nonneg hr]; ring
    · rw [abs_neg, abs_mul, abs_of_nonneg hr]; ring
  have w : 0 < c - a := by linarith
  refine ⟨a, b, c, d, ‖u‖, ‖v‖, |kriz u v| / 2, ha, hac, hb, hd, hu, hv, by positivity, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, fun hbd => ?_⟩
  · rw [dist_vrh, abs_of_pos ha]
  · rw [dist_vrh, abs_of_pos hc]
  · rw [dist_vrh, abs_of_pos hb]
  · rw [dist_vrh, abs_of_pos hd]
  · exact q _ _ _ (a * b) (by positivity) (by right; simp [kriz]; ring)
  · exact q _ _ _ (a * b) (by positivity) (by left; simp [kriz]; ring)
  · exact q _ _ _ (a * d) (by positivity) (by right; simp [kriz]; ring)
  · exact q _ _ _ (a * d) (by positivity) (by left; simp [kriz]; ring)
  · exact q _ _ _ (c * b) (by positivity) (by left; simp [kriz]; ring)
  · exact q _ _ _ (c * b) (by positivity) (by right; simp [kriz]; ring)
  · exact q _ _ _ (c * d) (by positivity) (by left; simp [kriz]; ring)
  · exact q _ _ _ ((c - a) * d) (by positivity) (by left; simp [kriz]; ring)
  · exact q _ _ _ (c * (d - b)) (mul_nonneg hc.le (by linarith)) (by left; simp [kriz]; ring)

/-- Bolj natančno, korak 1: trikotnika ACD in BCD imata skupno osnovnico CD in enaki višini (A in B sta enako oddaljeni
od premice CD), zato p(ACD) = p(BCD).
trditev: MAT-OS-9/talesov-izrek#dokaz-1
besedilo: »Trikotnika $ACD$ in $BCD$ imata skupno osnovnico $CD$. Ker je $AB \parallel CD$, sta $A$ in $B$ enako oddaljeni od $CD$, zato imata enaki višini in $p(ACD) = p(BCD)$.« -/
theorem dokaz_1 {S A C B D : ℂ} (h : TalesovaSlika S A C B D) :
    Metric.infDist A (line[ℝ, C, D] : Set ℂ) = Metric.infDist B (line[ℝ, C, D] : Set ℂ) ∧ p A C D = p B C D := by
  obtain ⟨k', hk', -, -, h3, -, -, e5, -⟩ := slika_k h
  have hCD : 0 < dist C D := by rw [e5]; positivity
  obtain ⟨-, t, ht⟩ := h
  have e : p A C D = p B C D := by
    have r := congrArg Complex.re ht
    have i := congrArg Complex.im ht
    simp only [Complex.sub_re, Complex.sub_im, Complex.real_smul, Complex.mul_re, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im] at r i
    rw [p_kriz, p_kriz]; congr 2
    simp only [kriz, Complex.sub_re, Complex.sub_im]
    linear_combination (B.re - A.re) * i - (B.im - A.im) * r
  refine ⟨?_, e⟩
  simp only [p] at e
  exact mul_left_cancel₀ hCD.ne' (by linarith)
example := dokaz_1 ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1)

/-- Bolj natančno, korak 2: p(SCD) = p(SAD) + p(ACD) = p(SBC) + p(BCD), zato p(SAD) = p(SCD) − p(ACD) = p(SCD) − p(BCD) = p(SBC).
trditev: MAT-OS-9/talesov-izrek#dokaz-2
besedilo: »Daljica $AD$ razdeli trikotnik $SCD$ na $SAD$ in $ACD$, daljica $BC$ pa na $SBC$ in $BCD$. Zato je $p(SAD) = p(SCD) - p(ACD) = p(SCD) - p(BCD) = p(SBC)$.« -/
theorem dokaz_2 {S A C B D : ℂ} (h : TalesovaSlika S A C B D) :
    (p S C D = p S A D + p A C D ∧ p S C D = p S B C + p B C D) ∧ p S A D = p S C D - p A C D ∧
    p S C D - p A C D = p S C D - p B C D ∧ p S C D - p B C D = p S B C := by
  obtain ⟨a, b, c, d, m, n, K, ha, hac, hb, hd, hm, hn, hK, -, -, e1, e2, -, -, -, a1, -, a2, a3, a4, a5⟩ := p_kraki h.1
  obtain ⟨k, hk, -, h2, -, -, e3, -⟩ := slika_k h
  have hbd : b < d := lt_of_mul_lt_mul_right (by rw [← e1, ← e2, e3]; nlinarith : b * n < d * n) hn.le
  have s1 : p S C D = p S A D + p A C D := by rw [a1, a3, a4]; ring
  have s2 : p S C D = p S B C + p B C D := by rw [a2, a3, a5 hbd]; ring
  exact ⟨⟨s1, s2⟩, by linarith, by rw [(dokaz_1 h).2], by linarith⟩
example := dokaz_2 ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1)

/-- Bolj natančno, korak 3: trikotnika SAB in SAD z osnovnicama SB, SD na isti premici imata skupno višino iz A, zato je
p(SAB) : p(SAD) = SB : SD (AB ∥ CD tu ni potrebno).
trditev: MAT-OS-9/talesov-izrek#dokaz-3
besedilo: »Trikotnika $SAB$ in $SAD$ imata skupno oglišče $A$, osnovnici $SB$ in $SD$ pa ležita na isti premici. Višina iz $A$ je skupna, zato je razmerje ploščin enako razmerju osnovnic: $p(SAB) : p(SAD) = SB : SD$.« -/
theorem dokaz_3 {S A C B D : ℂ} (h : NaKrakih S A C B D) :
    Metric.infDist A (line[ℝ, S, B] : Set ℂ) = Metric.infDist A (line[ℝ, S, D] : Set ℂ) ∧
    p A S B / p A S D = dist S B / dist S D := by
  obtain ⟨a, b, c, d, m, n, K, ha, hac, hb, hd, hm, hn, hK, -, -, e1, e2, a1, -, a3, -⟩ := p_kraki h
  refine ⟨?_, by rw [a1, a3, e1, e2]; field_simp⟩
  simp only [p, e1, e2] at a1 a3
  refine mul_left_cancel₀ (by positivity : b * d * n ≠ 0) ?_
  linear_combination 2 * d * a1 - 2 * b * a3
example := dokaz_3 ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1.1)

/-- Bolj natančno, korak 4: enako za SAB in SBC z osnovnicama SA, SC in višino iz B: p(SAB) : p(SBC) = SA : SC
(AB ∥ CD tu ni potrebno).
trditev: MAT-OS-9/talesov-izrek#dokaz-4
besedilo: »Enako imata $SAB$ in $SBC$ skupno oglišče $B$ in osnovnici $SA$, $SC$ na isti premici: $p(SAB) : p(SBC) = SA : SC$.« -/
theorem dokaz_4 {S A C B D : ℂ} (h : NaKrakih S A C B D) :
    Metric.infDist B (line[ℝ, S, A] : Set ℂ) = Metric.infDist B (line[ℝ, S, C] : Set ℂ) ∧
    p B S A / p B S C = dist S A / dist S C := by
  obtain ⟨a, b, c, d, m, n, K, ha, hac, hb, hd, hm, hn, hK, e1, e2, -, -, -, a1, -, -, a3, -⟩ := p_kraki h
  have hc : 0 < c := ha.trans hac
  refine ⟨?_, by rw [a1, a3, e1, e2]; field_simp⟩
  simp only [p, e1, e2] at a1 a3
  refine mul_left_cancel₀ (by positivity : a * c * m ≠ 0) ?_
  linear_combination 2 * c * a1 - 2 * a * a3
example := dokaz_4 ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1.1)

/-- Bolj natančno, korak 5: ker je p(SAD) = p(SBC), sta levi strani korakov 3 in 4 enaki, zato SB : SD = SA : SC.
trditev: MAT-OS-9/talesov-izrek#dokaz-5
besedilo: »Ker je $p(SAD) = p(SBC)$, sta levi strani v korakih 3 in 4 enaki. Zato je $SB : SD = SA : SC$.« -/
theorem dokaz_5 {S A C B D : ℂ} (h : TalesovaSlika S A C B D) : p A S D = p B S C ∧
    p A S B / p A S D = p B S A / p B S C ∧ dist S B / dist S D = dist S A / dist S C := by
  have e : p A S D = p B S C ∧ p A S B = p B S A := by
    obtain ⟨a, b, c, d, m, n, K, -, -, -, -, -, -, -, -, -, -, -, a1, a2, a3, a4, a5, a6, -⟩ := p_kraki h.1
    have := (dokaz_2 h).2
    exact ⟨a3.trans (a4.symm.trans ((this.1.trans (this.2.1.trans this.2.2)).trans (a6.trans a5.symm))), a1.trans a2.symm⟩
  have f : p A S B / p A S D = p B S A / p B S C := by rw [e.1, e.2]
  exact ⟨e.1, f, by rw [← (dokaz_3 h.1).2, f, (dokaz_4 h.1).2]⟩
example := dokaz_5 ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1)

/-- Bolj natančno (cel dokaz): za kot z vrhom S v ravnini iz AB ∥ CD sledi SA : SC = SB : SD, sestavljeno iz korakov 1–5
(3 in 4 brez vzporednosti); p(XYZ) je ploščina (osnovnica · višina : 2).
trditev: MAT-OS-9/talesov-izrek#dokaz-izrek
besedilo: »Dokaz, da iz $AB \parallel CD$ sledi $SA : SC = SB : SD$.« -/
theorem dokaz_izrek {S A C B D : ℂ} (hk : NaKrakih S A C B D) (hp : Vzporedni A B C D) :
    dist S A / dist S C = dist S B / dist S D := (dokaz_5 ⟨hk, hp⟩).2.2.symm
example := dokaz_izrek ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1.1)
  ((slika_i 3 4 3 (by norm_num) (by norm_num) (by norm_num)).1.2)

/-! ## Preveri se -/

/-- Preveri se 1: pri SA = 2, SC = 6, SB = 3 je SD = 9 edina pravilna vrednost (2 : 6 = 3 : SD ↔ SD = 9);
SD = 7, SD = 3 (z SB = 9) in SD = 6 niso; 6 je BD iz 2 : 4 = 3 : 6, cel odsek je 3 + 6 = 9.
trditev: MAT-OS-9/talesov-izrek#kviz1
besedilo: »$SC$ je trikrat daljši od $SA$, zato mora biti $SD$ trikrat daljši od $SB$: $SD = 3 \cdot 3 = 9$.« -/
theorem kviz1 (x : ℝ) :
    ((2:ℝ) / 6 = 3 / x ↔ x = 9) ∧ (2:ℝ) / 6 ≠ 3 / 7 ∧ (2:ℝ) / 6 ≠ 9 / 3 ∧ (2:ℝ) / 6 ≠ 3 / 6 ∧
    (2:ℝ) / (6 - 2) = 3 / 6 ∧ (3:ℝ) + 6 = 9 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [sorazmerje _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Preveri se 1, razlaga napačne vrednosti: pri SA = 2, SC = 6, SB = 3 je SA : AC = 2 : 4 = 3 : 6, torej BD = 6; cel odsek
je SD = 3 + 6 = 9, ne 6.
trditev: MAT-OS-9/talesov-izrek#kviz1-napacni
besedilo: »$SD = 6$ bi bil odsek $BD$ iz sorazmerja $SA : AC = 2 : 4 = 3 : 6$. Cel odsek je $SD = 3 + 6 = 9$.« -/
theorem kviz1_napacni {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {S A C B D : V} (h : TalesovaSlika S A C B D)
    (h1 : dist S A = 2) (h2 : dist S C = 6) (h3 : dist S B = 3) : dist A C = 4 ∧ (2:ℝ) / 4 = 3 / 6 ∧ dist B D = 6 ∧
    dist S D = 3 + 6 ∧ (3:ℝ) + 6 = 9 ∧ dist S D ≠ 6 := by
  obtain ⟨k, -, -, -, -, e1, e2, -, e4, e5⟩ := slika_k h
  rw [h1, h2] at e1
  obtain rfl : k = 3 := by linarith
  rw [e2, e4, e5, h1, h3]; norm_num
example := kviz1_napacni ((slika_i 2 3 3 (by norm_num) (by norm_num) (by norm_num)).1)
  ((slika_i 2 3 3 (by norm_num) (by norm_num) (by norm_num)).2.1)
  ((slika_i 2 3 3 (by norm_num) (by norm_num) (by norm_num)).2.2.1.trans (by norm_num))
  ((slika_i 2 3 3 (by norm_num) (by norm_num) (by norm_num)).2.2.2.2)

/-- Preveri se 2: 2,2 m = 220 cm; 2 : 220 = CD : 384 000 natanko pri CD = 384 000·2 : 220 ≈ 3 491
(|CD − 3 491| < 1/2), približno 3 500 km. Napačni vrednosti: brez pretvorbe 384 000·2 : 2,2 ≈ 349 091,
s 2 200 cm 384 000·2 : 2 200 ≈ 349, obrnjeno 384 000·220 : 2 = 42 240 000.
trditev: MAT-OS-9/talesov-izrek#kviz2
besedilo: »$2 : 220 = CD : 384\,000\,\text{km}$, zato $CD = 384\,000 \cdot 2 : 220 \approx 3\,491\,\text{km}$, torej približno $3\,500\,\text{km}$.« -/
theorem kviz2 (x : ℝ) :
    (22/10:ℝ) * 100 = 220 ∧ ((2:ℝ) / 220 = x / 384000 ↔ x = 384000 * 2 / 220) ∧
    |(384000:ℝ) * 2 / 220 - 3491| < 1/2 ∧ |(384000:ℝ) * 2 / 220 - 3500| < 10 ∧
    |(384000:ℝ) * 2 / (22/10) - 349091| < 1/2 ∧ |(384000:ℝ) * 2 / 2200 - 349| < 1/2 ∧
    (384000:ℝ) * 220 / 2 = 42240000 := by
  refine ⟨by norm_num, ?_, ?_, ?_, ?_, ?_, by norm_num⟩
  · rw [div_eq_div_iff (by norm_num) (by norm_num)]
    constructor <;> intro h <;> linarith
  all_goals (rw [abs_lt]; constructor <;> norm_num)

/-- Preveri se 2, prva napačna vrednost: brez pretvorbe (2 : 2,2) dobiš 384 000·2 : 2,2 ≈ 350 000 (na dve mesti); 2,2 m =
220 cm (1 m = 100 cm), pravilna vrednost 384 000·2 : 220 je stokrat manjša.
trditev: MAT-OS-9/talesov-izrek#kviz2-brez-pretvorbe
besedilo: »To dobiš, če centimetre in metre deliš brez pretvorbe ($2 : 2{,}2$). Najprej pretvori: $2{,}2\,\text{m} = 220\,\text{cm}$.« -/
theorem kviz2_brez_pretvorbe : |(384000:ℝ) * (2 / 2.2) - 350000| < 5000 ∧ (2.2:ℝ) * 100 = 220 ∧
    (384000:ℝ) * (2 / 2.2) = 100 * (384000 * (2 / 220)) ∧ ¬ |(384000:ℝ) * (2 / 220) - 350000| < 5000 := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by norm_num, by norm_num, fun h => ?_⟩
  rw [abs_lt] at h; norm_num at h

/-- Preveri se 2, druga napačna vrednost: z 2,2 m = 2 200 cm bi dobil 384 000·2 : 2 200 ≈ 350; pravilno je 2,2 m = 220 cm.
trditev: MAT-OS-9/talesov-izrek#kviz2-napacna-pretvorba
besedilo: »To dobiš, če $2{,}2\,\text{m}$ pretvoriš v $2\,200\,\text{cm}$. Pravilno je $2{,}2\,\text{m} = 220\,\text{cm}$.« -/
theorem kviz2_napacna_pretvorba : |(384000:ℝ) * (2 / 2200) - 350| < 5 ∧ (2.2:ℝ) * 100 = 220 ∧ (2.2:ℝ) * 100 ≠ 2200 ∧
    ¬ |(384000:ℝ) * (2 / 220) - 350| < 5 := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by norm_num, by norm_num, fun h => ?_⟩
  rw [abs_lt] at h; norm_num at h

/-- Preveri se 2, tretja napačna vrednost: obrnjeno razmerje 220 : 2 da 384 000·110 = 42 240 000, več od razdalje do
Lune 384 000; pravo razmerje 2 : 220 da manj od razdalje.
trditev: MAT-OS-9/talesov-izrek#kviz2-obrnjeno
besedilo: »To je obrnjeno sorazmerje ($220 : 2$ namesto $2 : 220$).« -/
theorem kviz2_obrnjeno : (384000:ℝ) * (220 / 2) = 42240000 ∧ (384000:ℝ) < 384000 * (220 / 2) ∧
    (384000:ℝ) * (2 / 220) < 384000 := by norm_num

/-- Preveri se 3: za 3 : 4 je vseh delov 3 + 4 = 7; za 1 : 1 sta 2 (sodo).
trditev: MAT-OS-9/talesov-izrek#kviz3
besedilo: »Razmerje $3 : 4$ primerja dva dela, skupaj sta $7$ delov.« -/
theorem kviz3 : (3:ℕ) + 4 = 7 ∧ (1:ℕ) + 1 = 2 := by norm_num

/-- Preveri se 3 (pravilni odgovor in razlaga): vzporednica skozi P₃ pri 3 + 4 = 7 odsekih razdeli AB v razmerju 3 : 4;
AT ima 3 dele, TB 4 dele, cela daljica 7 delov.
trditev: MAT-OS-9/talesov-izrek#kviz3-delitev
besedilo: »Vzporednica skozi $P_3$ razdeli $AB$ v razmerju $3 : 4$.« -/
theorem kviz3_delitev {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {A B w T : V} (h : Konstrukcija A B w T 3 4) :
    dist A T / dist T B = 3 / 4 ∧ dist A T = 3 * (dist A B / 7) ∧ dist T B = 4 * (dist A B / 7) := by
  obtain ⟨h0, h1, h2⟩ := konstr_dolzini h
  have e : dist A T / dist T B = 3 / 4 := by rw [h1, h2, mul_div_mul_right _ _ h0.ne']; norm_num
  norm_num at h1 h2
  exact ⟨e, h1, h2⟩
example := kviz3_delitev ((konstr_prica 14 (by norm_num) 3 4 (by norm_num) (by norm_num)).1)

/-- Preveri se 4: AT : TB = 1 : 3 in AT = 3 natanko pri TB = 9, torej AB = 3 + 9 = 12 = 4·3.
trditev: MAT-OS-9/talesov-izrek#kviz4
besedilo: »En del meri $AT = 3\,\text{cm}$. Delov je $1 + 3 = 4$, zato $AB = 4 \cdot 3 = 12\,\text{cm}$.« -/
theorem kviz4 (y : ℝ) : ((3:ℝ) / y = 1 / 3 ↔ y = 9) ∧ (3:ℝ) + 9 = 12 ∧ (4:ℝ) * 3 = 12 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [eq_comm, sorazmerje _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Preveri se 5: 1,2 : 1,8 = h : 60 natanko pri h = 60·1,2 : 1,8 = 40 m. Napačni vrednosti: obrnjeno
60·1,8 : 1,2 = 90, »enaka razlika« 60 − (1,8 − 1,2) = 59,4.
trditev: MAT-OS-9/talesov-izrek#kviz5
besedilo: »Od tod $h = 60 \cdot 1{,}2 : 1{,}8 = 40\,\text{m}$.« -/
theorem kviz5 (h : ℝ) :
    ((12/10:ℝ) / (18/10) = h / 60 ↔ h = 40) ∧ (60:ℝ) * (12/10) / (18/10) = 40 ∧
    (60:ℝ) * (18/10) / (12/10) = 90 ∧ (60:ℝ) - (18/10 - 12/10) = 594/10 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [div_eq_div_iff (by norm_num) (by norm_num)]
  constructor <;> intro h' <;> linarith

end Evklid.Lekcije.MAT_OS_9.TalesovIzrek
