/-
vir: content/lessons/MAT-SS-1/racionalna-stevila.md
sha256: d33cd1cd84bdfabb65513b01771b55e8507ae93c507e8d56100e759d654ddeac
Model: enote (l, %, tekme) so izpuščene ali zapisane kot faktor (odstotek = 1/100); mešano število a b/c je vsota
a + b/c; količek z oznako r je ostanek r, korak je preslikava r ↦ 10r mod 7.
Ni v Leanu: zgodbe (strelki, palačinke, nogomet, Lana na stezi) kot besedilo, njihovi računi so dokazani; risbe
številske premice in simulacija (dokazane so lege števil: urejenost in −3/2 kot sredina med −2 in −1); »kosa sta
različno velika« in podobne razlage; primerjanje decimalnih števil »od leve« števko za števko (dokazano je primerjanje
pri enakem številu decimalk); zapis z mešanim številom in »predznak pišemo pred ulomek« (dogovor o zapisu; dokazano je
19/12 = 1 + 7/12 in −3/5 = (−3)/5); besedila nalog, vprašanja, ponujeni odgovori, navodila za postopek, točkovanje.
Dogovori: ℚ je Leanov `ℚ`; »končen decimalni zapis« je `koncen q`: q = m / 10ᵏ za celo m in naravno k.
Periodični zapis je v ℝ: `rep p L` = 0,(p)(p)(p)… s periodo p dolžine L mest, to je vrsta ∑ p · (10^L)^−(k+1);
npr. 0,58(3) je 58/100 + rep 3 1 / 100. Zaokroženi zapisi (≈) so dokazani kot ocena napake (polovica enote
zadnjega mesta). Nekrajšljiv ulomek je `Rat.num / Rat.den` (imenovalec q.den je po krajšanju).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.RacionalnaStevila

/-! ## Pomožne definicije: končen in periodičen decimalni zapis -/

/-- Končen decimalni zapis: q = m / 10ᵏ (k decimalk). -/
def koncen (q : ℚ) : Prop := ∃ m : ℤ, ∃ k : ℕ, q = m / 10 ^ k

/-- Periodični del 0,(p)(p)(p)…: perioda p z L mesti, vrednost ∑ₖ p · (10^L)^−(k+1). -/
noncomputable def rep (p : ℝ) (L : ℕ) : ℝ := ∑' k : ℕ, p * ((10 : ℝ) ^ L)⁻¹ ^ (k + 1)

/-- Razlaga 5 in Pogoste napake 5: 0,(p)(p)… = p / (10^L − 1) (imenovalec ima L devetk).
trditev: MAT-SS-1/racionalna-stevila#rep-eq
besedilo: »Pri čisto periodičnem številu ima imenovalec pred krajšanjem toliko devetk, kolikor mest ima perioda.« -/
theorem rep_eq (p : ℝ) {L : ℕ} (hL : 1 ≤ L) : rep p L = p / (10 ^ L - 1) := by
  have h1 : (1 : ℝ) < 10 ^ L := one_lt_pow₀ (by norm_num) (by omega)
  have hr0 : 0 ≤ ((10 : ℝ) ^ L)⁻¹ := by positivity
  have hr1 : ((10 : ℝ) ^ L)⁻¹ < 1 := inv_lt_one_of_one_lt₀ h1
  have hs : ∀ k : ℕ, p * ((10 : ℝ) ^ L)⁻¹ ^ (k + 1) = (p * ((10 : ℝ) ^ L)⁻¹) * ((10 : ℝ) ^ L)⁻¹ ^ k :=
    fun k => by ring
  unfold rep
  rw [tsum_congr hs, tsum_mul_left, tsum_geometric_of_lt_one hr0 hr1]
  have ht : (10 : ℝ) ^ L ≠ 0 := by positivity
  have ht1 : (10 : ℝ) ^ L - 1 ≠ 0 := by linarith
  have h2 : 1 - ((10 : ℝ) ^ L)⁻¹ = ((10 : ℝ) ^ L - 1) / 10 ^ L := by field_simp
  rw [h2, inv_div]
  field_simp

/-- Razlaga 5: »repa« se ujemata: 10^L · 0,(p)(p)… = p + 0,(p)(p)…, zato pri odštevanju izgineta.
trditev: MAT-SS-1/racionalna-stevila#rep-premik
besedilo: »Razlikujeta se za toliko ničel, kolikor mest ima perioda, zato se »repa« ujemata in pri odštevanju izgineta.« -/
theorem rep_premik (p : ℝ) {L : ℕ} (hL : 1 ≤ L) : 10 ^ L * rep p L = p + rep p L := by
  have h1 : (1 : ℝ) < 10 ^ L := one_lt_pow₀ (by norm_num) (by omega)
  have ht1 : (10 : ℝ) ^ L - 1 ≠ 0 := by linarith
  rw [rep_eq p hL]; field_simp; ring

/-- Predpostavke `rep_premik` se dajo izpolniti hkrati. -/
example := rep_premik 45 (by norm_num : 1 ≤ 2)

/-- Razlaga 5: vsako periodično (in končno) decimalno število je racionalno: d / 10ⁿ + rep p L / 10ⁿ ∈ ℚ.
trditev: MAT-SS-1/racionalna-stevila#periodicno-racionalno
besedilo: »vsako končno ali periodično decimalno število je racionalno« -/
theorem periodicno_racionalno (d p : ℤ) (n L : ℕ) (hL : 1 ≤ L) :
    ∃ r : ℚ, ((d : ℝ) / 10 ^ n + rep p L / 10 ^ n) = r := by
  refine ⟨(d : ℚ) / 10 ^ n + ((p : ℚ) / (10 ^ L - 1)) / 10 ^ n, ?_⟩
  rw [rep_eq _ hL]; push_cast; ring

/-- Predpostavke `periodicno_racionalno` se dajo izpolniti hkrati. -/
example := periodicno_racionalno 1 6 1 1 (by norm_num)

/-- Predpostavke `rep_eq` se dajo izpolniti hkrati. -/
example := rep_eq 45 (by norm_num : 1 ≤ 2)

/-- Razlaga 4: vsako racionalno število je oblike d / 10ⁿ + 0,(p)(p)… / 10ⁿ s periodo p dolžine L ≥ 1 mest
(0 ≤ p < 10ᴸ − 1; pri p = 0 je zapis končen; za q < 0 vzamemo zapis −q z minusom). Dokaz: potence 10ⁱ imajo pri deljenju z imenovalcem le končno mnogo
ostankov, zato imenovalec deli neko število 10ⁿ · (10ᴸ − 1).
trditev: MAT-SS-1/racionalna-stevila#racionalno-periodicno
besedilo: »Vsako racionalno število ima končen ali periodičen decimalni zapis.« -/
theorem racionalno_periodicno (q : ℚ) : ∃ d p : ℤ, ∃ n L : ℕ, 1 ≤ L ∧ 0 ≤ p ∧ p < 10 ^ L - 1 ∧
    (q : ℝ) = d / 10 ^ n + rep p L / 10 ^ n := by
  have : NeZero q.den := ⟨q.den_nz⟩
  obtain ⟨i, j, hne, hij⟩ := Finite.exists_ne_map_eq_of_infinite (fun k : ℕ => (10 : ZMod q.den) ^ k)
  wlog hlt : i < j generalizing i j
  · exact this j i hne.symm hij.symm (by omega)
  obtain ⟨L, rfl⟩ := Nat.exists_eq_add_of_lt hlt
  have h1 : ((10 ^ i * (10 ^ (L + 1) - 1) : ℤ) : ZMod q.den) = 0 := by
    have h2 : (10 : ZMod q.den) ^ i = 10 ^ (i + L + 1) := hij
    push_cast
    rw [mul_sub, ← pow_add, ← add_assoc, ← h2, mul_one, sub_self]
  obtain ⟨c, hc⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h1
  have hM : (0 : ℤ) < 10 ^ (L + 1) - 1 := by
    have : (1 : ℤ) < 10 ^ (L + 1) := one_lt_pow₀ (by norm_num) (by omega)
    omega
  refine ⟨q.num * c / (10 ^ (L + 1) - 1), q.num * c % (10 ^ (L + 1) - 1), i, L + 1, by omega,
    Int.emod_nonneg _ hM.ne', Int.emod_lt_of_pos _ hM, ?_⟩
  rw [rep_eq _ (by omega)]
  have h3 : ((q.num * c : ℤ) : ℝ) = (q.num * c / (10 ^ (L + 1) - 1) : ℤ) * (10 ^ (L + 1) - 1) +
      (q.num * c % (10 ^ (L + 1) - 1) : ℤ) := by
    exact_mod_cast (Int.ediv_mul_add_emod (q.num * c) (10 ^ (L + 1) - 1)).symm
  have h4 : (10 : ℝ) ^ i * (10 ^ (L + 1) - 1) = q.den * c := by exact_mod_cast hc
  have hM' : ((10 : ℝ) ^ (L + 1) - 1) ≠ 0 := by
    have : ((0 : ℤ) : ℝ) < ((10 ^ (L + 1) - 1 : ℤ) : ℝ) := by exact_mod_cast hM
    push_cast at this; exact this.ne'
  have hd : (q.den : ℝ) ≠ 0 := by exact_mod_cast q.den_nz
  have hq : (q : ℝ) = q.num / q.den := Rat.cast_def q
  have h10 : (10 : ℝ) ^ i ≠ 0 := by positivity
  set A : ℝ := ((q.num * c / (10 ^ (L + 1) - 1) : ℤ) : ℝ)
  set B : ℝ := ((q.num * c % (10 ^ (L + 1) - 1) : ℤ) : ℝ)
  have h5 : A / 10 ^ i + B / (10 ^ (L + 1) - 1) / 10 ^ i = (q.num * c) / (10 ^ i * (10 ^ (L + 1) - 1)) := by
    push_cast at h3; rw [h3]; field_simp
  have hc0 : (c : ℝ) ≠ 0 := by
    intro h; rw [h, mul_zero] at h4; exact mul_ne_zero h10 hM' h4
  rw [h5, h4, hq, mul_div_mul_right _ _ hc0]

/-! ## Razlaga 1–3: racionalna števila in računanje -/

/-- Razlaga 1: vsako racionalno število je a / b z a ∈ ℤ, b ∈ ℕ, b ≠ 0 (nekrajšljivo: num / den).
trditev: MAT-SS-1/racionalna-stevila#racionalno-ulomek
besedilo: »Racionalno število je vsako število, ki ga lahko zapišemo kot ulomek $\dfrac{a}{b}$, kjer je $a$ celo število in $b$ naravno število« -/
theorem racionalno_ulomek (q : ℚ) : ∃ a : ℤ, ∃ b : ℕ, 0 < b ∧ Nat.Coprime a.natAbs b ∧ q = a / b :=
  ⟨q.num, q.den, q.den_pos, q.reduced, (Rat.num_div_den q).symm⟩

/-- Razlaga 1: racionalna števila so (med realnimi) natanko števila a / b z a ∈ ℤ in b ∈ ℕ, b ≥ 1.
trditev: MAT-SS-1/racionalna-stevila#mnozica-q
besedilo: »$$\mathbb{Q} = \left\{ \frac{a}{b} \mid a \in \mathbb{Z},\ b \in \mathbb{N} \right\}$$« -/
theorem mnozica_q : Set.range (fun q : ℚ => (q : ℝ)) = {x : ℝ | ∃ a : ℤ, ∃ b : ℕ, 1 ≤ b ∧ x = a / b} := by
  ext x; constructor
  · rintro ⟨q, rfl⟩
    exact ⟨q.num, q.den, q.den_pos, Rat.cast_def q⟩
  · rintro ⟨a, b, _, rfl⟩
    exact ⟨(a : ℚ) / b, by push_cast; rfl⟩

/-- Razlaga 1 in Povzetek: ℕ ⊂ ℤ ⊂ ℚ kot prave podmnožice realnih števil (ℕ = {1, 2, 3, …}).
pomozno -/
theorem veriga_mnozic : {x : ℝ | ∃ n : ℕ, 1 ≤ n ∧ x = n} ⊂ {x : ℝ | ∃ n : ℤ, x = n} ∧
    {x : ℝ | ∃ n : ℤ, x = n} ⊂ {x : ℝ | ∃ q : ℚ, x = q} := by
  refine ⟨⟨?_, fun h => ?_⟩, ⟨?_, fun h => ?_⟩⟩
  · rintro x ⟨n, _, rfl⟩; exact ⟨n, by push_cast; rfl⟩
  · obtain ⟨n, hn, h0⟩ := h (show (0 : ℝ) ∈ {x : ℝ | ∃ n : ℤ, x = n} from ⟨0, by norm_num⟩)
    have : 0 = n := by exact_mod_cast h0
    omega
  · rintro x ⟨n, rfl⟩; exact ⟨n, by push_cast; rfl⟩
  · obtain ⟨n, hn⟩ := h (show (1 / 2 : ℝ) ∈ {x : ℝ | ∃ q : ℚ, x = q} from ⟨1 / 2, by push_cast; rfl⟩)
    have h1 : (2 : ℝ) * n = 1 := by rw [← hn]; norm_num
    have h2 : (2 : ℤ) * n = 1 := by exact_mod_cast h1
    omega

/-- Razlaga 1 in Povzetek: ℕ ⊂ ℤ ⊂ ℚ; 5 = 5/1, −3 = (−3)/1; 1/2 ni celo število; −1 ni naravno.
trditev: MAT-SS-1/racionalna-stevila#veriga
besedilo: »npr. $5 = \dfrac{5}{1}$ in $-3 = \dfrac{-3}{1}$« -/
theorem veriga : ((5 : ℚ) = 5 / 1 ∧ (-3 : ℚ) = -3 / 1) ∧ (¬ ∃ n : ℤ, (n : ℚ) = 1 / 2) ∧
    (¬ ∃ n : ℕ, (n : ℤ) = -1) := by
  refine ⟨by norm_num, ?_, ?_⟩
  · rintro ⟨n, hn⟩
    have h1 : (2 : ℚ) * n = 1 := by rw [hn]; norm_num
    have h2 : (2 : ℤ) * n = 1 := by exact_mod_cast h1
    omega
  · rintro ⟨n, hn⟩; omega

/-- Zakaj se tega učimo in Ustno vprašanje 1: 3x = 1 nima rešitve v ℤ, v ℚ pa natanko x = 1/3.
trditev: MAT-SS-1/racionalna-stevila#enacba-3x
besedilo: »že enačba $3x = 1$ v njej nima rešitve« -/
theorem enacba_3x : (¬ ∃ x : ℤ, 3 * x = 1) ∧ ∀ x : ℚ, 3 * x = 1 ↔ x = 1 / 3 := by
  refine ⟨fun ⟨x, hx⟩ => by omega, fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩

/-- Razlaga 3 in Ustno vprašanje 1: v ℚ deljenje (razen z 0) vedno uspe: za q ≠ 0 je p = (p/q) · q.
trditev: MAT-SS-1/racionalna-stevila#deljenje-uspe
besedilo: »V $\mathbb{Q}$ torej deljenje vedno uspe« -/
theorem deljenje_uspe (p q : ℚ) (hq : q ≠ 0) : ∃ r : ℚ, r * q = p := ⟨p / q, div_mul_cancel₀ p hq⟩

/-- Predpostavke `deljenje_uspe` se dajo izpolniti hkrati. -/
example := deljenje_uspe 3 4 (by norm_num)

/-- Razlaga 2 in Povzetek: a/b = c/d ⇔ a · d = b · c (b, d ≠ 0).
trditev: MAT-SS-1/racionalna-stevila#enakost-ulomkov
besedilo: »\frac{a}{b} = \frac{c}{d} \iff a \cdot d = b \cdot c« -/
theorem enakost_ulomkov (a b c d : ℚ) (hb : b ≠ 0) (hd : d ≠ 0) : a / b = c / d ↔ a * d = b * c := by
  rw [div_eq_div_iff hb hd, mul_comm b c]

/-- Predpostavke `enakost_ulomkov` se dajo izpolniti hkrati. -/
example := enakost_ulomkov 6 9 10 15 (by norm_num) (by norm_num)

/-- Razlaga 2: razširjanje in krajšanje ne spremeni vrednosti: (a · k)/(b · k) = a/b za k ≠ 0.
trditev: MAT-SS-1/racionalna-stevila#razsirjanje
besedilo: »Ulomek **razširimo**, če števec in imenovalec pomnožimo z istim številom (različnim od $0$). Ulomek **skrajšamo**, če ju delimo z istim številom. Vrednost se pri tem ne spremeni.« -/
theorem razsirjanje (a b k : ℚ) (hk : k ≠ 0) : (a * k) / (b * k) = a / b := mul_div_mul_right a b hk

/-- Predpostavke `razsirjanje` se dajo izpolniti hkrati. -/
example := razsirjanje 1 2 3 (by norm_num)

/-- Razlaga 2: 1/2 = 2/4 = 3/6; 6/9 = 10/15 (6 · 15 = 90 = 9 · 10); D(18, 30) = 6 in 18/30 = 3/5 (nekrajšljiv);
−3/5 = (−3)/5.
trditev: MAT-SS-1/racionalna-stevila#razlaga2-primeri
besedilo: »Ulomka $\dfrac{6}{9}$ in $\dfrac{10}{15}$ sta enaka, ker je $6 \cdot 15 = 90 = 9 \cdot 10$.« -/
theorem razlaga2_primeri :
    ((1 : ℚ) / 2 = 2 / 4 ∧ (2 : ℚ) / 4 = 3 / 6) ∧ ((6 : ℚ) / 9 = 10 / 15 ∧ 6 * 15 = 90 ∧ 90 = 9 * 10) ∧
    (Nat.gcd 18 30 = 6 ∧ (18 : ℚ) / 30 = 3 / 5 ∧ Nat.Coprime 3 5) ∧ -((3 : ℚ) / 5) = (-3) / 5 := by
  refine ⟨by norm_num, by norm_num, ⟨by decide, by norm_num, by decide⟩, by ring⟩

/-- Razlaga 3 in Povzetek: vsota, razlika, zmnožek, količnik ulomkov (b, d ≠ 0) in obratna
vrednost (c/d · d/c = 1 pri c ≠ 0). Lekcija pri količniku zahteva c ≠ 0; enakost za količnik je tu brez tega pogoja
(pri c = 0 sta obe strani 0 po Leanovem dogovoru x/0 = 0, kar ni del lekcije).
trditev: MAT-SS-1/racionalna-stevila#racunanje
besedilo: »$\frac{a}{b} \cdot \frac{c}{d} = \frac{ac}{bd}$, $\frac{a}{b} : \frac{c}{d} = \frac{a}{b} \cdot \frac{d}{c}$« -/
theorem racunanje (a b c d : ℚ) (hb : b ≠ 0) (hd : d ≠ 0) :
    a / b + c / d = (a * d + b * c) / (b * d) ∧ a / b - c / d = (a * d - b * c) / (b * d) ∧
    a / b * (c / d) = (a * c) / (b * d) ∧ (a / b) / (c / d) = a / b * (d / c) ∧
    (c ≠ 0 → c / d * (d / c) = 1) := by
  refine ⟨by field_simp, by field_simp, by field_simp, by rw [div_eq_mul_inv (a / b), inv_div], fun hc => by field_simp⟩

/-- Predpostavke `racunanje` se dajo izpolniti hkrati. -/
example := (racunanje 3 4 9 8 (by norm_num) (by norm_num)).2.2.2.2 (by norm_num)

/-- Razlaga 3 in Pogoste napake 1: 1/2 + 1/3 = (3 + 2)/6 = 5/6 (= 3/6 + 2/6); napačni 2/5 = 0,4 je manjši od 1/2.
trditev: MAT-SS-1/racionalna-stevila#vsota-polovica-tretjina
besedilo: »Primer: $\dfrac{1}{2} + \dfrac{1}{3} = \dfrac{3 + 2}{6} = \dfrac{5}{6}$.« -/
theorem vsota_polovica_tretjina :
    (1 : ℚ) / 2 + 1 / 3 = (3 + 2) / 6 ∧ ((3 : ℚ) + 2) / 6 = 5 / 6 ∧ (3 : ℚ) / 6 + 2 / 6 = 5 / 6 ∧
    (1 : ℚ) / 2 + 1 / 3 ≠ 2 / 5 ∧ (2 : ℚ) / 5 = 0.4 ∧ (2 : ℚ) / 5 < 1 / 2 := by norm_num

/-- Razlaga 3, uvod: »vsota« 2/5 je napačna: je 0,4 in manjša že od prvega (pozitivnega) seštevanca 1/2; prava vsota je
3/6 + 2/6 = 5/6. Obratna vrednost c/d (c, d ≠ 0) je d/c, ker je zmnožek 1, in je edina taka.
trditev: MAT-SS-1/racionalna-stevila#skupni-imenovalec-uvod
besedilo: »Rezultat $0{,}4$ je manjši od $\dfrac{1}{2}$, zato ne more biti prav. Polovica in tretjina sta različno velika kosa. Najprej ju zapišemo s kosi iste velikosti, s **skupnim imenovalcem**: $\dfrac{3}{6} + \dfrac{2}{6} = \dfrac{5}{6}$. **Obratna vrednost** ulomka $\dfrac{c}{d}$ (za $c \neq 0$) je $\dfrac{d}{c}$, saj je njun zmnožek $1$« -/
theorem skupni_imenovalec_uvod :
    ((2 : ℚ) / 5 = 0.4 ∧ (0.4 : ℚ) < 1 / 2 ∧ (1 : ℚ) / 2 < 1 / 2 + 1 / 3 ∧ (1 : ℚ) / 2 + 1 / 3 ≠ 2 / 5) ∧
    ((1 : ℚ) / 2 = 3 / 6 ∧ (1 : ℚ) / 3 = 2 / 6 ∧ (3 : ℚ) / 6 + 2 / 6 = 5 / 6) ∧
    ∀ c d x : ℚ, c ≠ 0 → d ≠ 0 → (c / d * x = 1 ↔ x = d / c) := by
  refine ⟨by norm_num, by norm_num, fun c d x hc hd => ?_⟩
  constructor
  · intro h; field_simp at h ⊢; linarith
  · rintro rfl; field_simp

/-- Razlaga 3, uvod: predpostavki sta izpolnjeni pri c/d = 3/4. -/
example := skupni_imenovalec_uvod.2.2 3 4 (4 / 3) (by norm_num) (by norm_num)

/-- Razlaga 3, količnik: za b, d, c ≠ 0 je a/b : c/d = a/b · d/c (to je res število x z x · c/d = a/b);
3/4 : 9/8 = 3/4 · 8/9 = 2/3.
trditev: MAT-SS-1/racionalna-stevila#kolicnik
besedilo: »**Količnik**, množimo z obratno vrednostjo: $\dfrac{a}{b} : \dfrac{c}{d} = \dfrac{a}{b} \cdot \dfrac{d}{c}$, $c \neq 0$. Primer: $\dfrac{3}{4} : \dfrac{9}{8} = \dfrac{3}{4} \cdot \dfrac{8}{9} = \dfrac{2}{3}$« -/
theorem kolicnik (a b c d : ℚ) (hb : b ≠ 0) (hc : c ≠ 0) (hd : d ≠ 0) :
    a / b / (c / d) = a / b * (d / c) ∧ (∀ x : ℚ, x * (c / d) = a / b ↔ x = a / b * (d / c)) ∧
    (3 : ℚ) / 4 / (9 / 8) = 3 / 4 * (8 / 9) ∧ (3 : ℚ) / 4 * (8 / 9) = 2 / 3 := by
  have h : a / b / (c / d) = a / b * (d / c) := by field_simp
  refine ⟨h, fun x => ?_, by norm_num, by norm_num⟩
  rw [← h, eq_div_iff (div_ne_zero hc hd)]

/-- Predpostavke `kolicnik` se dajo izpolniti hkrati. -/
example := kolicnik 3 4 9 8 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3: 2/3 · 3/8 = 6/24 = 1/4; 3/4 : 9/8 = 3/4 · 8/9 = 2/3; 19/12 = 1 + 7/12.
trditev: MAT-SS-1/racionalna-stevila#razlaga3-primeri
besedilo: »Primer: $\dfrac{2}{3} \cdot \dfrac{3}{8} = \dfrac{6}{24} = \dfrac{1}{4}$.« -/
theorem razlaga3_primeri :
    ((2 : ℚ) / 3 * (3 / 8) = 6 / 24 ∧ (6 : ℚ) / 24 = 1 / 4) ∧
    ((3 : ℚ) / 4 / (9 / 8) = 3 / 4 * (8 / 9) ∧ (3 : ℚ) / 4 * (8 / 9) = 2 / 3) ∧ (19 : ℚ) / 12 = 1 + 7 / 12 := by
  norm_num

/-! ## Razlaga 4: decimalni zapis -/

/-- Razlaga 4, Povzetek, Ponovitev in Ustno vprašanje 2: q ima končen decimalni zapis natanko tedaj, ko ima
imenovalec nekrajšljivega ulomka (q.den) le prafaktorja 2 in 5.
trditev: MAT-SS-1/racionalna-stevila#koncen-iff
besedilo: »Nekrajšljiv ulomek ima končen decimalni zapis natanko tedaj, ko ima njegov imenovalec v razcepu na prafaktorje le praštevili $2$ in $5$.« -/
theorem koncen_iff (q : ℚ) : koncen q ↔ ∀ p : ℕ, p.Prime → p ∣ q.den → p = 2 ∨ p = 5 := by
  constructor
  · rintro ⟨m, k, hq⟩ p hp hpd
    have hq' : q = Rat.divInt m ((10 : ℤ) ^ k) := by rw [hq, Rat.divInt_eq_div]; push_cast; rfl
    have h1 : ((q.den : ℤ)) ∣ (10 : ℤ) ^ k := by rw [hq']; exact Rat.den_dvd m _
    have h2 : q.den ∣ 10 ^ k := by exact_mod_cast h1
    have h3 : p ∣ 10 := hp.dvd_of_dvd_pow (dvd_trans hpd h2)
    have h4 : p ∣ 2 * 5 := by simpa using h3
    rcases (Nat.Prime.dvd_mul hp).mp h4 with h | h
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h)
    · exact Or.inr ((Nat.prime_dvd_prime_iff_eq hp (by norm_num)).mp h)
  · intro h
    have hn : q.den ≠ 0 := q.den_nz
    obtain ⟨a, n1, h2, hn1⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn 2 (by norm_num)
    have hn1' : n1 ≠ 0 := by rintro rfl; simp at hn1
    obtain ⟨b, m, h5, hm⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn1' 5 (by norm_num)
    have hm1 : m = 1 := by
      by_contra hne
      have hp := Nat.minFac_prime hne
      have hdm : m.minFac ∣ m := Nat.minFac_dvd m
      have hdd : m.minFac ∣ q.den := by
        rw [hn1, hm]; exact Dvd.dvd.mul_left (Dvd.dvd.mul_left hdm _) _
      rcases h _ hp hdd with h' | h'
      · exact h2 (by rw [hm]; exact Dvd.dvd.mul_left (h' ▸ hdm) _)
      · exact h5 (h' ▸ hdm)
    subst hm1
    have hden : (q.den : ℚ) = 2 ^ a * 5 ^ b := by rw [hn1, hm]; push_cast; ring
    refine ⟨q.num * 2 ^ b * 5 ^ a, a + b, ?_⟩
    have hq : q = (q.num : ℚ) / (q.den : ℚ) := (Rat.num_div_den q).symm
    rw [hden] at hq
    have h10 : (10 : ℚ) ^ (a + b) = (2 ^ a * 5 ^ b) * (2 ^ b * 5 ^ a) := by
      rw [show (10 : ℚ) = 2 * 5 by norm_num, mul_pow, pow_add, pow_add]; ring
    conv_lhs => rw [hq]
    rw [h10]; push_cast; field_simp

/-- Predpostavke `koncen_iff` se dajo izpolniti hkrati. -/
example := (koncen_iff (3 / 8)).mp ⟨375, 3, by norm_num⟩ 2 Nat.prime_two (by norm_num)

/-- Razlaga 4 in Preveri se 1: 3/8 = 375/1000 = 0,375 je končen (8 = 2 · 2 · 2); 0,35 = 35/100 = 7/20.
trditev: MAT-SS-1/racionalna-stevila#koncni-primeri
besedilo: »na primer $\dfrac{3}{8} = \dfrac{375}{1000} = 0{,}375$« -/
theorem koncni_primeri : ((3 : ℚ) / 8 = 375 / 1000 ∧ (3 : ℚ) / 8 = 0.375 ∧ koncen (3 / 8)) ∧
    ((0.35 : ℚ) = 35 / 100 ∧ (35 : ℚ) / 100 = 7 / 20) ∧ (5 : ℚ) / 8 = 0.625 ∧ (1 : ℚ) / 8 = 0.125 :=
  ⟨⟨by norm_num, by norm_num, ⟨375, 3, by norm_num⟩⟩, ⟨by norm_num, by norm_num⟩, by norm_num, by norm_num⟩

/-- Razlaga 4: 3/8 = 0,375 je končen decimalni zapis.
trditev: MAT-SS-1/racionalna-stevila#koncen-3-8
besedilo: »**končen** decimalni zapis: $\dfrac{3}{8} = 0{,}375$« -/
theorem koncen_3_8 : (3 : ℚ) / 8 = 0.375 ∧ koncen (3 / 8) := koncni_primeri.1.2

/-- Razlaga 4, premisli, Ustno vprašanje 2 in Preveri se 1: 1/3, 5/12 (12 = 2 · 2 · 3), 2/7, 7/12 in 19/72
(72 = 2³ · 3²) nimajo končnega zapisa; 9/15 = 3/5 = 0,6 in 21/28 = 3/4 = 0,75 (D(21, 28) = 7) ga imata.
trditev: MAT-SS-1/racionalna-stevila#nekoncni-primeri
besedilo: »Ulomek $\dfrac{5}{12}$ je periodičen, ker je $12 = 2 \cdot 2 \cdot 3$ in nastopa praštevilo $3$.« -/
theorem nekoncni_primeri :
    ¬ koncen (1 / 3) ∧ ¬ koncen (5 / 12) ∧ ¬ koncen (2 / 7) ∧ ¬ koncen (7 / 12) ∧ ¬ koncen (19 / 72) ∧
    12 = 2 * 2 * 3 ∧ 72 = 2 ^ 3 * 3 ^ 2 ∧
    ((9 : ℚ) / 15 = 3 / 5 ∧ (3 : ℚ) / 5 = 0.6 ∧ koncen (9 / 15)) ∧
    (Nat.gcd 21 28 = 7 ∧ 28 = 2 * 2 * 7 ∧ (21 : ℚ) / 28 = 3 / 4 ∧ (3 : ℚ) / 4 = 0.75 ∧ koncen (21 / 28)) := by
  have n3 : ∀ q : ℚ, 3 ∣ q.den → ¬ koncen q := fun q h hk => by
    rcases (koncen_iff q).mp hk 3 Nat.prime_three h with h' | h' <;> norm_num at h'
  have n7 : ∀ q : ℚ, 7 ∣ q.den → ¬ koncen q := fun q h hk => by
    rcases (koncen_iff q).mp hk 7 (by norm_num) h with h' | h' <;> norm_num at h'
  refine ⟨n3 _ (by norm_num), n3 _ (by norm_num), n7 _ (by norm_num), n3 _ (by norm_num), n3 _ (by norm_num), by norm_num, by norm_num,
    ⟨by norm_num, by norm_num, ⟨6, 1, by norm_num⟩⟩, ⟨by decide, by norm_num, by norm_num, by norm_num,
    ⟨75, 2, by norm_num⟩⟩⟩

/-- Razlaga 4, uvod: 5 : 8 = 0,625 se konča, Anin količnik 7 : 12 pa ne.
trditev: MAT-SS-1/racionalna-stevila#deljenje-se-ne-konca
besedilo: »Mnogi mislijo, da se vsako deljenje prej ali slej konča, kot $5 : 8 = 0{,}625$. Pri Ani se ni.« -/
theorem deljenje_se_ne_konca : ((5 : ℚ) / 8 = 0.625 ∧ koncen (5 / 8)) ∧ ¬ koncen (7 / 12) :=
  ⟨⟨by norm_num, ⟨625, 3, by norm_num⟩⟩, nekoncni_primeri.2.2.2.1⟩

/-- Razlaga 4, premisli: D(21, 28) = 7, 21/28 = 3/4 = 0,75 je končen; imenovalec po krajšanju je 4 in ga 7 ne deli,
čeprav deli 28.
trditev: MAT-SS-1/racionalna-stevila#premisli-21-28
besedilo: »Končen. Ulomek ni nekrajšljiv: $D(21, 28) = 7$, zato je $\dfrac{21}{28} = \dfrac{3}{4} = 0{,}75$. Sedmica izgine pri krajšanju, pravilo velja šele za skrajšan imenovalec.« -/
theorem premisli_21_28 : koncen (21 / 28) ∧ Nat.gcd 21 28 = 7 ∧ ((21 : ℚ) / 28 = 3 / 4 ∧ (3 : ℚ) / 4 = 0.75) ∧
    7 ∣ 28 ∧ ((21 : ℚ) / 28).den = 4 ∧ ¬ 7 ∣ 4 :=
  ⟨⟨75, 2, by norm_num⟩, by decide, by norm_num, by decide, by norm_num, by decide⟩

/-- Razlaga 4, Primer 2, Preveri se 1 in 5, Kot zgodba: periodični zapisi 1/3 = 0,(3), 5/11 = 0,(45),
1/6 = 0,1(6), 7/12 = 0,58(3), 5/12 = 0,41(6), 2/7 = 0,(285714), 1/7 = 0,(142857), 11/15 = 0,7(3), 8/11 = 0,(72),
13/18 = 0,7(2).
trditev: MAT-SS-1/racionalna-stevila#periodicni-primeri
besedilo: »$\dfrac{1}{3} = 0{,}333\ldots = 0{,}\overline{3}$ in $\dfrac{5}{11} = 0{,}\overline{45}$« -/
theorem periodicni_primeri :
    (1 : ℝ) / 3 = rep 3 1 ∧ (5 : ℝ) / 11 = rep 45 2 ∧ (1 : ℝ) / 6 = 1 / 10 + rep 6 1 / 10 ∧
    (7 : ℝ) / 12 = 58 / 100 + rep 3 1 / 100 ∧ (5 : ℝ) / 12 = 41 / 100 + rep 6 1 / 100 ∧
    (2 : ℝ) / 7 = rep 285714 6 ∧ (1 : ℝ) / 7 = rep 142857 6 ∧ (11 : ℝ) / 15 = 7 / 10 + rep 3 1 / 10 ∧
    (8 : ℝ) / 11 = rep 72 2 ∧ (13 : ℝ) / 18 = 7 / 10 + rep 2 1 / 10 := by
  simp only [rep_eq _ (le_refl 1), rep_eq _ (by norm_num : 1 ≤ 2), rep_eq _ (by norm_num : 1 ≤ 6)]
  norm_num

/-- Razlaga 4 (Primer 2, koraki 3–4) in Kot zgodba: pisno deljenje z ostanki: 70 = 5 · 12 + 10, 100 = 8 · 12 + 4,
40 = 3 · 12 + 4 (ostanek 4 se ponovi); 1 : 7 da ostanke 3, 2, 6, 4, 5, 1 in števke 1, 4, 2, 8, 5, 7; pri 1 : 8 pride
po treh korakih ostanek 0.
trditev: MAT-SS-1/racionalna-stevila#deljenje-ostanki
besedilo: »$10 : 7 = 1$, ostanek $3$; $30 : 7 = 4$, ostanek $2$; $20 : 7 = 2$, ostanek $6$« -/
theorem deljenje_ostanki :
    (70 = 5 * 12 + 10 ∧ 100 = 8 * 12 + 4 ∧ 40 = 3 * 12 + 4) ∧
    (10 = 1 * 7 + 3 ∧ 30 = 4 * 7 + 2 ∧ 20 = 2 * 7 + 6 ∧ 60 = 8 * 7 + 4 ∧ 40 = 5 * 7 + 5 ∧ 50 = 7 * 7 + 1) ∧
    (10 = 1 * 8 + 2 ∧ 20 = 2 * 8 + 4 ∧ 40 = 5 * 8 + 0) := by norm_num

/-! ## Razlaga 5: od decimalnega zapisa k ulomku, odstotki -/

/-- Razlaga 5: 0,35 = 35/100 = 7/20 in 7/20 je nekrajšljiv.
trditev: MAT-SS-1/racionalna-stevila#koncno-v-ulomek
besedilo: »Končno število: $0{,}35 = \dfrac{35}{100} = \dfrac{7}{20}$« -/
theorem koncno_v_ulomek : (0.35 : ℚ) = 35 / 100 ∧ (35 : ℚ) / 100 = 7 / 20 ∧ Nat.Coprime 7 20 :=
  ⟨by norm_num, by norm_num, by decide⟩

/-- Razlaga 5: x = 2,(18): 100x = 218,(18), 99x = 216, x = 216/99 = 24/11.
trditev: MAT-SS-1/racionalna-stevila#dva-18
besedilo: »Odštejemo $x$: $99x = 216$, torej $x = \dfrac{216}{99} = \dfrac{24}{11}$.« -/
theorem dva_18 :
    let x : ℝ := 2 + rep 18 2
    100 * x = 218 + rep 18 2 ∧ 99 * x = 216 ∧ x = 216 / 99 ∧ (216 : ℝ) / 99 = 24 / 11 := by
  intro x
  have hp := rep_premik 18 (by norm_num : 1 ≤ 2)
  have h1 : 100 * x = 218 + rep 18 2 := by
    simp only [x]; norm_num at hp; linarith
  have h2 : 99 * x = 216 := by simp only [x] at h1 ⊢; linarith
  exact ⟨h1, h2, by field_simp; linarith, by norm_num⟩

/-- Razlaga 5: x = 0,1(6): 10x = 1,(6), 100x = 16,(6), 90x = 15, x = 15/90 = 1/6.
trditev: MAT-SS-1/racionalna-stevila#nic-1-6
besedilo: »Odštejemo: $90x = 15$, torej $x = \dfrac{15}{90} = \dfrac{1}{6}$.« -/
theorem nic_1_6 :
    let x : ℝ := 1 / 10 + rep 6 1 / 10
    10 * x = 1 + rep 6 1 ∧ 100 * x = 16 + rep 6 1 ∧ 90 * x = 15 ∧ x = 15 / 90 ∧ (15 : ℝ) / 90 = 1 / 6 := by
  intro x
  have hp := rep_premik 6 (le_refl 1)
  norm_num at hp
  have h1 : 10 * x = 1 + rep 6 1 := by simp only [x]; ring
  have h2 : 100 * x = 16 + rep 6 1 := by simp only [x]; linarith
  exact ⟨h1, h2, by linarith, by field_simp; linarith, by norm_num⟩

/-- Razlaga 5: odstotek je stotina; 5/8 = 0,625 = 62,5 %; 7/12 · 100 ≈ 58,3 (napaka pod 0,05); 35 % = 35/100 =
7/20, 35 % od 60 je 7/20 · 60 = 21.
trditev: MAT-SS-1/racionalna-stevila#odstotki
besedilo: »Obratno: $35\,\% = \dfrac{35}{100} = \dfrac{7}{20}$, zato je $35\,\%$ od $60$ enako $\dfrac{7}{20} \cdot 60 = 21$.« -/
theorem odstotki :
    (1 : ℚ) / 100 = 0.01 ∧ (5 : ℚ) / 8 * 100 = 62.5 ∧ |(7 : ℚ) / 12 * 100 - 58.3| < 0.05 ∧
    (35 : ℚ) / 100 = 7 / 20 ∧ (7 : ℚ) / 20 * 60 = 21 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  rw [abs_lt]; constructor <;> norm_num

/-! ## Razlaga 6: urejenost in gostost -/

/-- Razlaga 6: za racionalni p, q velja natanko ena od p < q, p = q, p > q.
trditev: MAT-SS-1/racionalna-stevila#trihotomija
besedilo: »Za poljubni racionalni števili $p$ in $q$ velja natanko ena od možnosti: $p < q$, $p = q$ ali $p > q$.« -/
theorem trihotomija (p q : ℚ) : (p < q ∨ p = q ∨ q < p) ∧ ¬ (p < q ∧ p = q) ∧ ¬ (p < q ∧ q < p) ∧
    ¬ (p = q ∧ q < p) :=
  ⟨lt_trichotomy p q, fun h => h.1.ne h.2, fun h => lt_asymm h.1 h.2, fun h => h.2.ne h.1.symm⟩

/-- Razlaga 6, Pogoste napake 3 in 4: −1 < −1/2 < −1/3 < 0 < 0,35 < 0,4 < 1 (0,35 = 35/100 < 40/100 = 0,40).
trditev: MAT-SS-1/racionalna-stevila#veriga-neenakosti
besedilo: »-1 \;<\; -\tfrac{1}{2} \;<\; -\tfrac{1}{3} \;<\; 0 \;<\; 0{,}35 \;<\; 0{,}4 \;<\; 1« -/
theorem veriga_neenakosti : (-1 : ℚ) < -1 / 2 ∧ (-1 : ℚ) / 2 < -1 / 3 ∧ (-1 : ℚ) / 3 < 0 ∧ (0 : ℚ) < 0.35 ∧
    (0.35 : ℚ) < 0.4 ∧ (0.4 : ℚ) < 1 ∧ (0.4 : ℚ) = 40 / 100 ∧ (35 : ℚ) / 100 < 40 / 100 := by norm_num

/-- Razlaga 6: pri istem pozitivnem imenovalcu je večji ulomek z večjim števcem; pri istem pozitivnem števcu z
manjšim imenovalcem (Preveri se 3: večji imenovalec, manjša vrednost).
trditev: MAT-SS-1/racionalna-stevila#primerjava-isti
besedilo: »Pri istem pozitivnem imenovalcu je večji ulomek tisti z večjim števcem« -/
theorem primerjava_isti (a b c d : ℚ) :
    (0 < b → (a / b < c / b ↔ a < c)) ∧ (0 < a → 0 < b → 0 < d → (a / d < a / b ↔ b < d)) :=
  ⟨fun hb => div_lt_div_iff_of_pos_right hb, fun ha hb hd => div_lt_div_iff_of_pos_left ha hd hb⟩

/-- Predpostavke `primerjava_isti` se dajo izpolniti hkrati. -/
example := (primerjava_isti 3 7 5 9).1 (by norm_num)
example := (primerjava_isti 1 5 5 8).2 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6: 3/7 < 5/7, 1/8 < 1/5.
trditev: MAT-SS-1/racionalna-stevila#primerjava-primeri
besedilo: »$\dfrac{3}{7} < \dfrac{5}{7}$« -/
theorem primerjava_primeri : (3 : ℚ) / 7 < 5 / 7 ∧ (1 : ℚ) / 8 < 1 / 5 := by norm_num

/-- Razlaga 6: pri istem pozitivnem števcu a je a/d < a/b ⇔ b < d (b, d > 0); 1/8 < 1/5.
trditev: MAT-SS-1/racionalna-stevila#isti-stevec
besedilo: »Pri istem pozitivnem števcu je večji ulomek tisti z manjšim imenovalcem: $\dfrac{1}{8} < \dfrac{1}{5}$« -/
theorem isti_stevec (a b d : ℚ) (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) : (a / d < a / b ↔ b < d) ∧ (1 : ℚ) / 8 < 1 / 5 :=
  ⟨div_lt_div_iff_of_pos_left ha hd hb, by norm_num⟩

/-- Predpostavke `isti_stevec` se dajo izpolniti hkrati. -/
example := isti_stevec 1 5 8 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6: števili z enakim številom decimalk k primerjamo kot celi števili m, n (m/10ᵏ < n/10ᵏ ⇔ m < n);
0,4 = 0,40 = 40/100, zato 0,35 < 0,4.
trditev: MAT-SS-1/racionalna-stevila#primerjava-decimalk
besedilo: »najprej izenačimo število decimalk ($0{,}4 = 0{,}40$), nato primerjamo« -/
theorem primerjava_decimalk : (∀ (m n : ℤ) (k : ℕ), (m : ℚ) / 10 ^ k < n / 10 ^ k ↔ m < n) ∧
    (0.4 : ℚ) = 40 / 10 ^ 2 ∧ (0.35 : ℚ) = 35 / 10 ^ 2 ∧ (0.35 : ℚ) < 0.4 := by
  refine ⟨fun m n k => ?_, by norm_num, by norm_num, by norm_num⟩
  rw [div_lt_div_iff_of_pos_right (by positivity)]; exact_mod_cast Iff.rfl

/-- Razlaga 6 in Povzetek: za b, d > 0 je a/b < c/d ⇔ a · d < b · c.
trditev: MAT-SS-1/racionalna-stevila#primerjava
besedilo: »Splošno za $b, d > 0$: $\dfrac{a}{b} < \dfrac{c}{d} \iff a \cdot d < b \cdot c$.« -/
theorem primerjava (a b c d : ℚ) (hb : 0 < b) (hd : 0 < d) : a / b < c / d ↔ a * d < b * c := by
  rw [div_lt_div_iff₀ hb hd, mul_comm c b]

/-- Predpostavke `primerjava` se dajo izpolniti hkrati. -/
example := primerjava 7 12 5 8 (by norm_num) (by norm_num)

/-- Razlaga 6, premisli: brez pogoja b, d > 0 pravilo ne velja vedno: 1/(−1) < 0/1, a 1 · 1 < (−1) · 0 ne velja.
trditev: MAT-SS-1/racionalna-stevila#primerjava-pogoj
besedilo: »zato zahtevamo $b, d > 0$ (imenovalca vzamemo pozitivna)« -/
theorem primerjava_pogoj : (1 : ℚ) / (-1) < 0 / 1 ∧ ¬ ((1 : ℚ) * 1 < (-1) * 0) := by norm_num

/-- Zakaj se tega učimo in premisli v Razlagi 6: 7 · 8 = 56 < 60 = 12 · 5, zato 7/12 < 5/8 (Maja je boljša);
5/8 = 0,625.
trditev: MAT-SS-1/racionalna-stevila#ana-maja
besedilo: »zato je $\dfrac{7}{12} < \dfrac{5}{8}$, ker je $56 < 60$: Majin delež je večji.« -/
theorem ana_maja : 7 * 8 = 56 ∧ 12 * 5 = 60 ∧ (7 : ℚ) / 12 < 5 / 8 ∧ (12 : ℚ) * 8 = 96 := by norm_num

/-- Razlaga 6, Povzetek in Ustno vprašanje 3: gostost: med p < q leži (p + q)/2; zato ni »naslednjega«
racionalnega števila.
trditev: MAT-SS-1/racionalna-stevila#gostost
besedilo: »med različnima $p < q$ leži vsaj njuno povprečje $\dfrac{p+q}{2}$« -/
theorem gostost (p q : ℚ) (h : p < q) : p < (p + q) / 2 ∧ (p + q) / 2 < q := ⟨by linarith, by linarith⟩

/-- Predpostavke `gostost` se dajo izpolniti hkrati. -/
example := gostost (1 / 3) (1 / 2) (by norm_num)

/-- Razlaga 6: 5/12 je povprečje 1/3 in 1/2; noben racionalni p nima naslednika; pri celih za 4 pride 5.
trditev: MAT-SS-1/racionalna-stevila#ni-naslednjega
besedilo: »Zato »naslednjega« racionalnega števila ni, pri celih pa za $4$ pride $5$.« -/
theorem ni_naslednjega : ((1 : ℚ) / 3 + 1 / 2) / 2 = 5 / 12 ∧
    (∀ p : ℚ, ¬ ∃ q, p < q ∧ ∀ r, p < r → q ≤ r) ∧ (∀ n : ℤ, ¬ (4 < n ∧ n < 5)) := by
  refine ⟨by norm_num, fun p ⟨q, hpq, hq⟩ => ?_, fun n => by omega⟩
  have := hq ((p + q) / 2) (gostost p q hpq).1
  linarith [(gostost p q hpq).2]

/-! ## Razlaga 7: zakoni -/

/-- Razlaga 7 in Povzetek: zakoni računskih operacij v ℚ; obratna vrednost za p ≠ 0.
trditev: MAT-SS-1/racionalna-stevila#zakoni
besedilo: »Za vsa racionalna števila $p$, $q$ in $r$ veljajo isti zakoni kot za cela števila« -/
theorem zakoni (p q r : ℚ) :
    p + q = q + p ∧ p * q = q * p ∧ (p + q) + r = p + (q + r) ∧ (p * q) * r = p * (q * r) ∧
    p * (q + r) = p * q + p * r ∧ p + 0 = p ∧ p * 1 = p ∧ p + (-p) = 0 ∧ (p ≠ 0 → p * (1 / p) = 1) :=
  ⟨add_comm p q, mul_comm p q, add_assoc p q r, mul_assoc p q r, mul_add p q r, add_zero p, mul_one p,
    add_neg_cancel p, fun hp => by rw [one_div, mul_inv_cancel₀ hp]⟩

/-- Predpostavke `zakoni` se dajo izpolniti hkrati. -/
example := (zakoni 3 4 5).2.2.2.2.2.2.2.2 (by norm_num)

/-- Razlaga 7: zamenljivost v ℚ.
trditev: MAT-SS-1/racionalna-stevila#zakon-zamenljivost
besedilo: »zamenljivost: $p + q = q + p$ in $p \cdot q = q \cdot p$« -/
theorem zakon_zamenljivost (p q : ℚ) : p + q = q + p ∧ p * q = q * p := ⟨add_comm p q, mul_comm p q⟩

/-- Razlaga 7: združevalnost v ℚ.
trditev: MAT-SS-1/racionalna-stevila#zakon-zdruzevalnost
besedilo: »združevalnost: $(p + q) + r = p + (q + r)$ in $(p \cdot q) \cdot r = p \cdot (q \cdot r)$« -/
theorem zakon_zdruzevalnost (p q r : ℚ) : (p + q) + r = p + (q + r) ∧ (p * q) * r = p * (q * r) :=
  ⟨add_assoc p q r, mul_assoc p q r⟩

/-- Razlaga 7: razčlenitev v ℚ.
trditev: MAT-SS-1/racionalna-stevila#zakon-razclenitev
besedilo: »razčlenitev: $p \cdot (q + r) = p \cdot q + p \cdot r$« -/
theorem zakon_razclenitev (p q r : ℚ) : p * (q + r) = p * q + p * r := mul_add p q r

/-- Razlaga 7: nevtralna elementa v ℚ.
trditev: MAT-SS-1/racionalna-stevila#zakon-nevtralna
besedilo: »nevtralna elementa: $p + 0 = p$ in $p \cdot 1 = p$« -/
theorem zakon_nevtralna (p : ℚ) : p + 0 = p ∧ p * 1 = p := ⟨add_zero p, mul_one p⟩

/-- Razlaga 7: nasprotno število −p je edino z vsoto 0, obratna vrednost 1/p (p ≠ 0) edina z zmnožkom 1.
trditev: MAT-SS-1/racionalna-stevila#zakon-nasprotno-obratno
besedilo: »nasprotno število: $p + (-p) = 0$; obratna vrednost: $p \cdot \dfrac{1}{p} = 1$ za $p \neq 0$« -/
theorem zakon_nasprotno_obratno (p : ℚ) : p + (-p) = 0 ∧ (∀ x : ℚ, p + x = 0 ↔ x = -p) ∧
    (p ≠ 0 → p * (1 / p) = 1 ∧ ∀ x : ℚ, p * x = 1 ↔ x = 1 / p) := by
  refine ⟨add_neg_cancel p, fun x => ⟨fun h => by linarith, fun h => by rw [h]; ring⟩, fun hp =>
    ⟨mul_one_div_cancel hp, fun x => ?_⟩⟩
  rw [eq_div_iff hp, mul_comm]

/-- Predpostavke `zakon_nasprotno_obratno` se dajo izpolniti hkrati. -/
example := (zakon_nasprotno_obratno 3).2.2 (by norm_num)

/-- Razlaga 7: zamenljivost zmnožka prek števcev in imenovalcev: a/b · c/d = ac/(bd) = ca/(db) = c/d · a/b.
trditev: MAT-SS-1/racionalna-stevila#zamenljivost-ulomki
besedilo: »Tako je $\dfrac{a}{b} \cdot \dfrac{c}{d} = \dfrac{a \cdot c}{b \cdot d} = \dfrac{c \cdot a}{d \cdot b} = \dfrac{c}{d} \cdot \dfrac{a}{b}$.« -/
theorem zamenljivost_ulomki (a b c d : ℚ) : a / b * (c / d) = (a * c) / (b * d) ∧
    (a * c) / (b * d) = (c * a) / (d * b) ∧ (c * a) / (d * b) = c / d * (a / b) :=
  ⟨div_mul_div_comm a b c d, by rw [mul_comm a c, mul_comm b d], (div_mul_div_comm c d a b).symm⟩

/-- Razlaga 7: v ℤ imata obratno vrednost samo 1 in −1, v ℚ vsako število razen 0.
trditev: MAT-SS-1/racionalna-stevila#obratna-z-q
besedilo: »v $\mathbb{Z}$ jo imata samo $1$ in $-1$« -/
theorem obratna_z_q (n : ℤ) : (∃ m : ℤ, n * m = 1) ↔ n = 1 ∨ n = -1 := by
  constructor
  · rintro ⟨m, hm⟩; exact Int.isUnit_iff.mp (IsUnit.of_mul_eq_one m hm)
  · rintro (rfl | rfl)
    · exact ⟨1, rfl⟩
    · exact ⟨-1, rfl⟩

/-- Razlaga 7: deljenje ni zamenljivo: 1/2 : 1/4 = 2, 1/4 : 1/2 = 1/2.
trditev: MAT-SS-1/racionalna-stevila#deljenje-ni-zamenljivo
besedilo: »$\dfrac{1}{2} : \dfrac{1}{4} = 2$, a $\dfrac{1}{4} : \dfrac{1}{2} = \dfrac{1}{2}$« -/
theorem deljenje_ni_zamenljivo : (1 : ℚ) / 2 / (1 / 4) = 2 ∧ (1 : ℚ) / 4 / (1 / 2) = 1 / 2 := by norm_num

/-- Razlaga 7: 5/6 + 2/9 + 1/6 = (5/6 + 1/6) + 2/9 = 1 + 2/9 = 11/9.
trditev: MAT-SS-1/racionalna-stevila#zakoni-primer1
besedilo: »$\dfrac{5}{6} + \dfrac{2}{9} + \dfrac{1}{6} = \left(\dfrac{5}{6} + \dfrac{1}{6}\right) + \dfrac{2}{9} = 1 + \dfrac{2}{9} = \dfrac{11}{9}$« -/
theorem zakoni_primer1 : (5 : ℚ) / 6 + 2 / 9 + 1 / 6 = (5 / 6 + 1 / 6) + 2 / 9 ∧
    ((5 : ℚ) / 6 + 1 / 6) + 2 / 9 = 1 + 2 / 9 ∧ (1 : ℚ) + 2 / 9 = 11 / 9 := by norm_num

/-- Razlaga 7: 3/7 · 5/8 + 3/7 · 3/8 = 3/7 · (5/8 + 3/8) = 3/7 · 1 = 3/7.
trditev: MAT-SS-1/racionalna-stevila#zakoni-primer2
besedilo: »$\dfrac{3}{7} \cdot \dfrac{5}{8} + \dfrac{3}{7} \cdot \dfrac{3}{8} = \dfrac{3}{7} \cdot \left(\dfrac{5}{8} + \dfrac{3}{8}\right) = \dfrac{3}{7} \cdot 1 = \dfrac{3}{7}$« -/
theorem zakoni_primer2 : (3 : ℚ) / 7 * (5 / 8) + 3 / 7 * (3 / 8) = 3 / 7 * (5 / 8 + 3 / 8) ∧
    (3 : ℚ) / 7 * (5 / 8 + 3 / 8) = 3 / 7 * 1 ∧ (3 : ℚ) / 7 * 1 = 3 / 7 :=
  ⟨(mul_add _ _ _).symm, by norm_num, mul_one _⟩

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: za b, d > 0 in v = v(b, d) sta a' = a · (v : b) in c' = c · (v : d) števca razširjenih ulomkov, torej
a/b = a'/v, c/d = c'/v in a/b + c/d = (a' + c')/v.
trditev: MAT-SS-1/racionalna-stevila#primer1-obrazec
besedilo: »Ulomka razširimo na skupni imenovalec $v$ (najmanjši skupni večkratnik imenovalcev) in seštejemo števca: $\dfrac{a}{b} + \dfrac{c}{d} = \dfrac{a' + c'}{v}$, kjer sta $a'$ in $c'$ števca razširjenih ulomkov« -/
theorem primer1_obrazec (a c : ℤ) (b d : ℕ) (hb : 0 < b) (hd : 0 < d) :
    let v := Nat.lcm b d
    let a' : ℤ := a * (v / b : ℕ)
    let c' : ℤ := c * (v / d : ℕ)
    (a : ℚ) / b = a' / v ∧ (c : ℚ) / d = c' / v ∧ (a : ℚ) / b + c / d = (a' + c') / v := by
  intro v a' c'
  have hv : 0 < v := Nat.lcm_pos hb hd
  have h1 : ((v / b : ℕ) : ℚ) * b = v := by exact_mod_cast Nat.div_mul_cancel (Nat.dvd_lcm_left b d)
  have h2 : ((v / d : ℕ) : ℚ) * d = v := by exact_mod_cast Nat.div_mul_cancel (Nat.dvd_lcm_right b d)
  have hv' : (v : ℚ) ≠ 0 := by exact_mod_cast hv.ne'
  have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast hb.ne'
  have hd' : (d : ℚ) ≠ 0 := by exact_mod_cast hd.ne'
  have e1 : (a : ℚ) / b = a' / v := by
    rw [div_eq_div_iff hb' hv', ← h1]; simp only [a', Int.cast_mul, Int.cast_natCast]; ring
  have e2 : (c : ℚ) / d = c' / v := by
    rw [div_eq_div_iff hd' hv', ← h2]; simp only [c', Int.cast_mul, Int.cast_natCast]; ring
  exact ⟨e1, e2, by rw [e1, e2, add_div]⟩

/-- Primer 1, obrazec: predpostavke so izpolnjene pri 3/4 + 5/6. -/
example := primer1_obrazec 3 5 4 6 (by norm_num) (by norm_num)

/-- Primer 1, korak 1: v(4, 6) = 12 je najmanjši pozitivni skupni večkratnik 4 in 6.
trditev: MAT-SS-1/racionalna-stevila#primer1-korak1
besedilo: »Najmanjši skupni večkratnik števil $4$ in $6$ je $v(4,6) = 12$.« -/
theorem primer1_korak1 : Nat.lcm 4 6 = 12 ∧ IsLeast {m : ℕ | 0 < m ∧ 4 ∣ m ∧ 6 ∣ m} 12 :=
  ⟨by decide, ⟨by norm_num, by decide, by decide⟩, fun m hm => by obtain ⟨h0, h1, h2⟩ := hm; omega⟩

/-- Primer 1, korak 2: razširitev na dvanajstine.
trditev: MAT-SS-1/racionalna-stevila#primer1-korak2
besedilo: »Razširimo: $\dfrac{3}{4} = \dfrac{3 \cdot 3}{4 \cdot 3} = \dfrac{9}{12}$ in $\dfrac{5}{6} = \dfrac{5 \cdot 2}{6 \cdot 2} = \dfrac{10}{12}$.« -/
theorem primer1_korak2 : ((3 : ℚ) / 4 = (3 * 3) / (4 * 3) ∧ ((3 : ℚ) * 3) / (4 * 3) = 9 / 12) ∧
    (5 : ℚ) / 6 = (5 * 2) / (6 * 2) ∧ ((5 : ℚ) * 2) / (6 * 2) = 10 / 12 := by norm_num

/-- Primer 1, korak 3: V = 3/4 + 5/6 = 9/12 + 10/12 = 19/12; 19 je praštevilo in ne deli 12, zato sta tuji.
trditev: MAT-SS-1/racionalna-stevila#primer1-korak3
besedilo: »Seštejemo: $V = \dfrac{9}{12} + \dfrac{10}{12} = \dfrac{19}{12}$. Ulomek je nekrajšljiv, ker je $19$ praštevilo in ne deli števila $12$.« -/
theorem primer1_korak3 : (3 : ℚ) / 4 + 5 / 6 = 9 / 12 + 10 / 12 ∧ (9 : ℚ) / 12 + 10 / 12 = 19 / 12 ∧
    Nat.Prime 19 ∧ ¬ 19 ∣ 12 ∧ Nat.Coprime 19 12 :=
  ⟨by norm_num, by norm_num, by norm_num, by decide, by decide⟩

/-- Primer 1, korak 4: 19 = 1 · 12 + 7 (ostanek 7 < 12), zato je 19/12 mešano število 1 + 7/12.
trditev: MAT-SS-1/racionalna-stevila#primer1-korak4
besedilo: »Mešano število: $19 = 1 \cdot 12 + 7$, torej $\dfrac{19}{12} = 1\dfrac{7}{12}$.« -/
theorem primer1_korak4 : 19 = 1 * 12 + 7 ∧ 7 < 12 ∧ (19 : ℚ) / 12 = 1 + 7 / 12 := by norm_num

/-- Primer 1: v(4, 6) = 12; 3/4 = (3 · 3)/(4 · 3) = 9/12, 5/6 = (5 · 2)/(6 · 2) = 10/12; V = 9/12 + 10/12 = 19/12
(19 praštevilo, tuje z 12); 19 = 1 · 12 + 7, 19/12 = 1 + 7/12 ≈ 1,58.
trditev: MAT-SS-1/racionalna-stevila#primer1
besedilo: »Odgovor: skupaj potrebuješ $\dfrac{19}{12}\,\text{l} = 1\dfrac{7}{12}\,\text{l}$ mleka, to je približno $1{,}58\,\text{l}$.« -/
theorem primer1 :
    Nat.lcm 4 6 = 12 ∧ ((3 : ℚ) / 4 = (3 * 3) / (4 * 3) ∧ ((3 : ℚ) * 3) / (4 * 3) = 9 / 12) ∧
    ((5 : ℚ) / 6 = (5 * 2) / (6 * 2) ∧ ((5 : ℚ) * 2) / (6 * 2) = 10 / 12) ∧
    ((3 : ℚ) / 4 + 5 / 6 = 9 / 12 + 10 / 12 ∧ (9 : ℚ) / 12 + 10 / 12 = 19 / 12) ∧
    Nat.Prime 19 ∧ Nat.Coprime 19 12 ∧ 19 = 1 * 12 + 7 ∧ (19 : ℚ) / 12 = 1 + 7 / 12 ∧
    |(19 : ℚ) / 12 - 1.58| < 0.005 := by
  refine ⟨by decide, by norm_num, by norm_num, by norm_num, by norm_num, by decide, by norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num

/-- Primer 2: 7 in 12 sta tuji, 12 = 2 · 2 · 3, zato zapis ni končen; 7/12 = 0,58(3).
trditev: MAT-SS-1/racionalna-stevila#primer2
besedilo: »Odgovor: $\dfrac{7}{12} = 0{,}58333\ldots = 0{,}58\overline{3}$.« -/
theorem primer2 : Nat.Coprime 7 12 ∧ 12 = 2 * 2 * 3 ∧ ¬ koncen (7 / 12) ∧
    (7 : ℝ) / 12 = 58 / 100 + rep 3 1 / 100 :=
  ⟨by decide, by norm_num, nekoncni_primeri.2.2.2.1, periodicni_primeri.2.2.2.1⟩

/-- Primer 2, korak 2: 12 = 2 · 2 · 3, 3 je prafaktor (nekrajšljivega) imenovalca, zato zapis ni končen; je periodičen.
trditev: MAT-SS-1/racionalna-stevila#primer2-korak2
besedilo: »Razcep imenovalca: $12 = 2 \cdot 2 \cdot 3$. Nastopa praštevilo $3$, zato bo zapis **periodičen**.« -/
theorem primer2_korak2 : 12 = 2 * 2 * 3 ∧ Nat.Prime 3 ∧ 3 ∣ ((7 : ℚ) / 12).den ∧ ¬ koncen (7 / 12) ∧
    (7 : ℝ) / 12 = 58 / 100 + rep 3 1 / 100 :=
  ⟨by norm_num, Nat.prime_three, by norm_num, nekoncni_primeri.2.2.2.1, periodicni_primeri.2.2.2.1⟩

/-- Primer 2, korak 3: prva decimalka: količnik in ostanek pri 70 : 12.
trditev: MAT-SS-1/racionalna-stevila#primer2-ostanek1
besedilo: »$70 : 12 = 5$, ostanek $70 - 60 = 10$,« -/
theorem primer2_ostanek1 : 70 / 12 = 5 ∧ 5 * 12 = 60 ∧ 70 - 60 = 10 ∧ 70 % 12 = 10 := by decide

/-- Primer 2, korak 3: druga decimalka: količnik in ostanek pri 100 : 12.
trditev: MAT-SS-1/racionalna-stevila#primer2-ostanek2
besedilo: »$100 : 12 = 8$, ostanek $100 - 96 = 4$,« -/
theorem primer2_ostanek2 : 100 / 12 = 8 ∧ 8 * 12 = 96 ∧ 100 - 96 = 4 ∧ 100 % 12 = 4 := by decide

/-- Primer 2, korak 3: tretja decimalka: količnik in ostanek pri 40 : 12 (spet 4).
trditev: MAT-SS-1/racionalna-stevila#primer2-ostanek3
besedilo: »$40 : 12 = 3$, ostanek $40 - 36 = 4$.« -/
theorem primer2_ostanek3 : 40 / 12 = 3 ∧ 3 * 12 = 36 ∧ 40 - 36 = 4 ∧ 40 % 12 = 4 := by decide

/-- Primer 3, obrazec: pri istem pozitivnem imenovalcu v je večje število tisto z večjim števcem.
trditev: MAT-SS-1/racionalna-stevila#primer3-obrazec
besedilo: »pri istem pozitivnem imenovalcu je večje število tisto z večjim števcem.« -/
theorem primer3_obrazec (a c v : ℚ) (hv : 0 < v) : a / v < c / v ↔ a < c := div_lt_div_iff_of_pos_right hv

/-- Predpostavke `primer3_obrazec` se dajo izpolniti hkrati. -/
example := primer3_obrazec 72 75 120 (by norm_num)

/-- Primer 3, korak 1: x = 0,(6): 10x = 6,(6), 9x = 6, x = 6/9 = 2/3.
trditev: MAT-SS-1/racionalna-stevila#primer3-periodicno
besedilo: »Pretvorimo $x = 0{,}\overline{6}$: $10x = 6{,}\overline{6}$, odštejemo $x$ in dobimo $9x = 6$, torej $x = \dfrac{6}{9} = \dfrac{2}{3}$.« -/
theorem primer3_periodicno :
    let x : ℝ := rep 6 1
    10 * x = 6 + rep 6 1 ∧ 9 * x = 6 ∧ x = 6 / 9 ∧ (6 : ℝ) / 9 = 2 / 3 := by
  intro x
  have hp := rep_premik 6 (le_refl 1)
  norm_num at hp
  have h1 : 10 * x = 6 + rep 6 1 := hp
  exact ⟨h1, by linarith, by field_simp; linarith, by norm_num⟩

/-- Primer 3, koraki 2–7: −0,7 = −7/10; v(5, 3, 10, 8) = 120; 3/5 = 72/120, −2/3 = −80/120, 2/3 = 80/120,
−7/10 = −84/120, 5/8 = 75/120; −84 < −80 < 72 < 75 < 80; vrstni red D, B, A, E, C.
trditev: MAT-SS-1/racionalna-stevila#primer3
besedilo: »Velja $-0{,}7 < -\dfrac{2}{3} < \dfrac{3}{5} < \dfrac{5}{8} < 0{,}\overline{6}$.« -/
theorem primer3 :
    (-0.7 : ℚ) = -7 / 10 ∧ Nat.lcm 5 (Nat.lcm 3 (Nat.lcm 10 8)) = 120 ∧
    (3 : ℚ) / 5 = 72 / 120 ∧ -(2 : ℚ) / 3 = -80 / 120 ∧ (2 : ℚ) / 3 = 80 / 120 ∧ -(7 : ℚ) / 10 = -84 / 120 ∧
    (5 : ℚ) / 8 = 75 / 120 ∧ (-84 < -80 ∧ -80 < 72 ∧ 72 < 75 ∧ 75 < 80 : Prop) ∧
    ((-0.7 : ℚ) < -2 / 3 ∧ -(2 : ℚ) / 3 < 3 / 5 ∧ (3 : ℚ) / 5 < 5 / 8 ∧ (5 : ℚ) / 8 < 2 / 3) := by
  refine ⟨by norm_num, by decide, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩

/-- Primer 3, korak 2: −0,7 = −7/10.
trditev: MAT-SS-1/racionalna-stevila#primer3-korak2
besedilo: »Zapišemo $-0{,}7 = -\dfrac{7}{10}$.« -/
theorem primer3_korak2 : (-0.7 : ℚ) = -(7 / 10) := by norm_num

/-- Primer 3, korak 3: najmanjši skupni večkratnik 5, 3, 10 in 8 je 120.
trditev: MAT-SS-1/racionalna-stevila#primer3-korak3
besedilo: »Najmanjši skupni večkratnik imenovalcev $5$, $3$, $10$ in $8$ je $v = 120$.« -/
theorem primer3_korak3 : Nat.lcm (Nat.lcm (Nat.lcm 5 3) 10) 8 = 120 ∧
    IsLeast {m : ℕ | 0 < m ∧ 5 ∣ m ∧ 3 ∣ m ∧ 10 ∣ m ∧ 8 ∣ m} 120 :=
  ⟨by decide, ⟨by norm_num, by decide, by decide, by decide, by decide⟩, fun m hm => by
    obtain ⟨h0, h1, h2, h3, h4⟩ := hm; omega⟩

/-- Primer 3, korak 4: A na imenovalcu 120.
trditev: MAT-SS-1/racionalna-stevila#primer3-a
besedilo: »$\dfrac{3}{5} = \dfrac{72}{120}$,« -/
theorem primer3_a : (3 : ℚ) / 5 = 72 / 120 := by norm_num

/-- Primer 3, korak 4: B na imenovalcu 120.
trditev: MAT-SS-1/racionalna-stevila#primer3-b
besedilo: »$-\dfrac{2}{3} = -\dfrac{80}{120}$,« -/
theorem primer3_b : -((2 : ℚ) / 3) = -(80 / 120) := by norm_num

/-- Primer 3, korak 4: C = 0,(6) na imenovalcu 120.
trditev: MAT-SS-1/racionalna-stevila#primer3-c
besedilo: »$0{,}\overline{6} = \dfrac{2}{3} = \dfrac{80}{120}$,« -/
theorem primer3_c : rep 6 1 = 2 / 3 ∧ (2 : ℝ) / 3 = 80 / 120 := by
  rw [rep_eq _ (le_refl 1)]; norm_num

/-- Primer 3, korak 4: D na imenovalcu 120.
trditev: MAT-SS-1/racionalna-stevila#primer3-d
besedilo: »$-0{,}7 = -\dfrac{7}{10} = -\dfrac{84}{120}$,« -/
theorem primer3_d : (-0.7 : ℚ) = -(7 / 10) ∧ -((7 : ℚ) / 10) = -(84 / 120) := by norm_num

/-- Primer 3, korak 4: E na imenovalcu 120.
trditev: MAT-SS-1/racionalna-stevila#primer3-e
besedilo: »$\dfrac{5}{8} = \dfrac{75}{120}$.« -/
theorem primer3_e : (5 : ℚ) / 8 = 75 / 120 := by norm_num

/-- Primer 3, korak 5: števci po velikosti; enako so zato urejeni ulomki D, B, A, E, C z imenovalcem 120.
trditev: MAT-SS-1/racionalna-stevila#primer3-korak5
besedilo: »Števci po velikosti: $-84 < -80 < 72 < 75 < 80$.« -/
theorem primer3_korak5 : ((-84 : ℤ) < -80 ∧ (-80 : ℤ) < 72 ∧ (72 : ℤ) < 75 ∧ (75 : ℤ) < 80) ∧
    ((-84 : ℚ) / 120 < -80 / 120 ∧ (-80 : ℚ) / 120 < 72 / 120 ∧ (72 : ℚ) / 120 < 75 / 120 ∧
      (75 : ℚ) / 120 < 80 / 120) := by norm_num

/-- Primer 4: x = 0,2(7): 10x = 2,(7), 100x = 27,(7), 100x − 10x = 27 − 2, 90x = 25, x = 25/90 = 5/18;
5/18 · 18 = 5 zmag.
trditev: MAT-SS-1/racionalna-stevila#primer4
besedilo: »$100x - 10x = 27 - 2$, torej $90x = 25$ in $x = \dfrac{25}{90} = \dfrac{5}{18}$. Ekipa je zmagala $5$ tekem od $18$.« -/
theorem primer4 :
    let x : ℝ := 2 / 10 + rep 7 1 / 10
    10 * x = 2 + rep 7 1 ∧ 100 * x = 27 + rep 7 1 ∧ 100 * x - 10 * x = 27 - 2 ∧ 90 * x = 25 ∧
    x = 25 / 90 ∧ (25 : ℝ) / 90 = 5 / 18 ∧ (5 : ℝ) / 18 * 18 = 5 := by
  intro x
  have hp := rep_premik 7 (le_refl 1)
  norm_num at hp
  have h1 : 10 * x = 2 + rep 7 1 := by simp only [x]; ring
  have h2 : 100 * x = 27 + rep 7 1 := by simp only [x]; linarith
  exact ⟨h1, h2, by linarith, by linarith, by field_simp; linarith, by norm_num, by norm_num⟩

/-- Primer 4, korak 1: x = 0,2(7) = 2/10 + 0,(7)/10: 10x = 2,(7) in 100x = 27,(7) imata enak »rep«.
trditev: MAT-SS-1/racionalna-stevila#primer4-korak1
besedilo: »Predperioda ima eno števko, perioda eno, zato množimo z $10$ in s $100$: $10x = 2{,}\overline{7}$ in $100x = 27{,}\overline{7}$.« -/
theorem primer4_korak1 : 10 * ((2 : ℝ) / 10 + rep 7 1 / 10) = 2 + rep 7 1 ∧
    100 * ((2 : ℝ) / 10 + rep 7 1 / 10) = 27 + rep 7 1 := ⟨primer4.1, primer4.2.1⟩

/-- Primer 5: −1,5 = −3/2 = −6/4; 5/4 = 1 + 1/4; −6/4 je sredina med −2 in −1; −1,5 < −3/4 < 5/4.
trditev: MAT-SS-1/racionalna-stevila#primer5
besedilo: »Odgovor: z leve proti desni ležijo $-1{,}5 < -\dfrac{3}{4} < \dfrac{5}{4}$.« -/
theorem primer5 : (-1.5 : ℚ) = -3 / 2 ∧ (-3 : ℚ) / 2 = -6 / 4 ∧ (5 : ℚ) / 4 = 1 + 1 / 4 ∧
    ((-2 : ℚ) + (-1)) / 2 = -6 / 4 ∧ (-1.5 : ℚ) < -3 / 4 ∧ (-3 : ℚ) / 4 < 5 / 4 := by norm_num

/-- Primer 5, korak 1: −1,5 = −3/2 = −6/4; vsa tri števila so cela mnogokratnika ene četrtine (5, −3, −6).
trditev: MAT-SS-1/racionalna-stevila#primer5-korak1
besedilo: »Decimalno število zapišemo kot ulomek: $-1{,}5 = -\dfrac{3}{2} = -\dfrac{6}{4}$. Vsa tri števila imajo imenovalec $4$, zato enoto razdelimo na četrtine.« -/
theorem primer5_korak1 : (-1.5 : ℚ) = -(3 / 2) ∧ -((3 : ℚ) / 2) = -(6 / 4) ∧
    ((5 : ℚ) / 4 = 5 * (1 / 4) ∧ -((3 : ℚ) / 4) = (-3) * (1 / 4) ∧ (-1.5 : ℚ) = (-6) * (1 / 4)) := by norm_num

/-- Primer 5, korak 2: 5/4 je 5 četrtin desno od 0, to je ena cela in še ena četrtina.
trditev: MAT-SS-1/racionalna-stevila#primer5-korak2
besedilo: »$\dfrac{5}{4}$: od $0$ odmerimo $5$ četrtin v desno. To je ena cela in še ena četrtina, $\dfrac{5}{4} = 1\dfrac{1}{4}$.« -/
theorem primer5_korak2 : (5 : ℚ) / 4 = 0 + 5 * (1 / 4) ∧ (0 : ℚ) < 5 / 4 ∧ (5 : ℚ) / 4 = 1 + 1 / 4 := by norm_num

/-- Pogoste napake 1: 2/5 = 0,4 < 1/2, zato ni vsota; prava vsota je 3/6 + 2/6 = 5/6.
trditev: MAT-SS-1/racionalna-stevila#napaka-sestevanje
besedilo: »$\dfrac{2}{5} = 0{,}4$ pa je celo manj kot $\dfrac{1}{2}$. Pravilno: skupni imenovalec $6$, $\dfrac{3}{6} + \dfrac{2}{6} = \dfrac{5}{6}$.« -/
theorem napaka_sestevanje : (2 : ℚ) / 5 = 0.4 ∧ (2 : ℚ) / 5 < 1 / 2 ∧ (1 : ℚ) / 2 + 1 / 3 = 3 / 6 + 2 / 6 ∧
    (3 : ℚ) / 6 + 2 / 6 = 5 / 6 ∧ (1 : ℚ) / 2 + 1 / 3 ≠ 2 / 5 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 2: (4 + 3)/4 = 7/4 ≠ 3; (4 · 3)/4 = 3.
trditev: MAT-SS-1/racionalna-stevila#krajsanje-sestevancev
besedilo: »Pravilno: $\dfrac{4 + 3}{4} = \dfrac{7}{4}$. Pri zmnožku se krajša: $\dfrac{4 \cdot 3}{4} = 3$.« -/
theorem krajsanje_sestevancev : ((4 : ℚ) + 3) / 4 = 7 / 4 ∧ ((4 : ℚ) + 3) / 4 ≠ 3 ∧ ((4 : ℚ) * 3) / 4 = 3 := by
  norm_num

/-- Pogoste napake 3: minus obrne vrstni red (p < q ⇔ −q < −p); −1/2 = −0,5 je levo od −0,(3) = −1/3.
trditev: MAT-SS-1/racionalna-stevila#napaka-negativni
besedilo: »Minus obrne vrstni red. Pravilno: na premici je $-0{,}5$ levo od $-0{,}33\ldots$, zato je $-\dfrac{1}{2} < -\dfrac{1}{3}$.« -/
theorem napaka_negativni : (∀ p q : ℚ, p < q ↔ -q < -p) ∧ (1 : ℚ) / 3 < 1 / 2 ∧
    -(1 / 2 : ℝ) = -0.5 ∧ -(1 / 3 : ℝ) = -rep 3 1 ∧ (-0.5 : ℝ) < -rep 3 1 ∧ -((1 : ℚ) / 2) < -(1 / 3) := by
  have h : rep 3 1 = 1 / 3 := by rw [rep_eq _ (le_refl 1)]; norm_num
  exact ⟨fun p q => neg_lt_neg_iff.symm, by norm_num, by norm_num, by rw [h], by rw [h]; norm_num, by norm_num⟩

/-- Pogoste napake 4: 0,35 je 35 stotink, 0,4 = 0,40 je 40 stotink; 35 < 40, zato 0,35 < 0,4.
trditev: MAT-SS-1/racionalna-stevila#napaka-decimalke
besedilo: »$0{,}35$ je $35$ stotink, $0{,}4$ pa $40$ stotink. Pravilno: izenači število decimalk, $0{,}35$ in $0{,}40$, nato primerjaj $35 < 40$« -/
theorem napaka_decimalke : (0.35 : ℚ) = 35 * (1 / 100) ∧ (0.4 : ℚ) = 40 * (1 / 100) ∧ (0.4 : ℚ) = 0.40 ∧
    35 < 40 ∧ (0.35 : ℚ) < 0.40 ∧ ¬ (0.4 : ℚ) < 0.35 := by norm_num

/-- Pogoste napake 3 in 5: −1/2 < −1/3 (−0,5 levo od −0,33…); 0,(3) ≠ 3/10 = 0,3, ampak 10x − x = 3, 9x = 3,
x = 1/3.
trditev: MAT-SS-1/racionalna-stevila#napake-3-5
besedilo: »Pravilno: $x = 0{,}\overline{3}$, $10x - x = 3$, torej $9x = 3$ in $x = \dfrac{1}{3}$.« -/
theorem napake_3_5 : (-1 : ℚ) / 2 < -1 / 3 ∧ rep 3 1 ≠ 3 / 10 ∧ (3 : ℚ) / 10 = 0.3 ∧
    10 * rep 3 1 - rep 3 1 = 3 ∧ 9 * rep 3 1 = 3 ∧ rep 3 1 = 1 / 3 := by
  have hp := rep_premik 3 (le_refl 1)
  norm_num at hp
  have h : rep 3 1 = 1 / 3 := by rw [rep_eq _ (le_refl 1)]; norm_num
  refine ⟨by norm_num, by rw [h]; norm_num, by norm_num, by linarith, by linarith, h⟩

/-! ## Povzetek in Ponovitev -/

/-- Povzetek: enakost ulomkov s celima števcema in pozitivnima (naravnima) imenovalcema.
trditev: MAT-SS-1/racionalna-stevila#povzetek-enakost
besedilo: »$$\dfrac{a}{b} = \dfrac{c}{d} \iff ad = bc$$« -/
theorem povzetek_enakost (a c : ℤ) (b d : ℕ) (hb : 0 < b) (hd : 0 < d) :
    (a : ℚ) / b = c / d ↔ a * d = b * c := by
  rw [enakost_ulomkov _ _ _ _ (by exact_mod_cast hb.ne') (by exact_mod_cast hd.ne')]; exact_mod_cast Iff.rfl

/-- Predpostavke `povzetek_enakost` se dajo izpolniti hkrati. -/
example := povzetek_enakost 6 10 9 15 (by norm_num) (by norm_num)

/-- Povzetek: zmnožek ulomkov (b, d ≠ 0; tudi imenovalec zmnožka ni 0).
trditev: MAT-SS-1/racionalna-stevila#povzetek-zmnozek
besedilo: »**Zmnožek**: $\dfrac{a}{b} \cdot \dfrac{c}{d} = \dfrac{ac}{bd}$« -/
theorem povzetek_zmnozek (a b c d : ℚ) (hb : b ≠ 0) (hd : d ≠ 0) :
    b * d ≠ 0 ∧ a / b * (c / d) = (a * c) / (b * d) := ⟨mul_ne_zero hb hd, div_mul_div_comm a b c d⟩

/-- Predpostavke `povzetek_zmnozek` se dajo izpolniti hkrati. -/
example := povzetek_zmnozek 2 3 3 8 (by norm_num) (by norm_num)

/-- Povzetek: primerjanje ulomkov pri b, d > 0.
trditev: MAT-SS-1/racionalna-stevila#povzetek-primerjanje
besedilo: »$$\dfrac{a}{b} < \dfrac{c}{d} \iff ad < bc$$« -/
theorem povzetek_primerjanje (a c : ℤ) (b d : ℕ) (hb : 0 < b) (hd : 0 < d) :
    (a : ℚ) / b < c / d ↔ a * d < b * c := by
  rw [primerjava _ _ _ _ (by exact_mod_cast hb) (by exact_mod_cast hd)]; exact_mod_cast Iff.rfl

/-- Predpostavke `povzetek_primerjanje` se dajo izpolniti hkrati. -/
example := povzetek_primerjanje 7 5 12 8 (by norm_num) (by norm_num)

/-- Povzetek: odstotek je stotina, 5/8 je 62,5 stotine.
trditev: MAT-SS-1/racionalna-stevila#povzetek-odstotek
besedilo: »**Odstotek** je stotina: $\dfrac{5}{8} = 62{,}5\,\%$.« -/
theorem povzetek_odstotek : (5 : ℚ) / 8 = 62.5 * (1 / 100) ∧ (1 : ℚ) / 100 = 0.01 := by norm_num

/-- Ponovitev (na pamet): enakost ulomkov v ℚ (b, d ≠ 0).
trditev: MAT-SS-1/racionalna-stevila#ponovitev-enakost
besedilo: »$\frac{a}{b} = \frac{c}{d} \iff ad = bc$« -/
theorem ponovitev_enakost (a b c d : ℚ) (hb : b ≠ 0) (hd : d ≠ 0) : a / b = c / d ↔ a * d = b * c :=
  enakost_ulomkov a b c d hb hd

/-- Predpostavke `ponovitev_enakost` se dajo izpolniti hkrati. -/
example := ponovitev_enakost 6 9 10 15 (by norm_num) (by norm_num)

/-- Ponovitev (na pamet): primerjanje ulomkov v ℚ za b, d > 0.
trditev: MAT-SS-1/racionalna-stevila#ponovitev-primerjanje
besedilo: »$\frac{a}{b} < \frac{c}{d} \iff ad < bc$ za $b, d > 0$« -/
theorem ponovitev_primerjanje (a b c d : ℚ) (hb : 0 < b) (hd : 0 < d) : a / b < c / d ↔ a * d < b * c :=
  primerjava a b c d hb hd

/-- Predpostavke `ponovitev_primerjanje` se dajo izpolniti hkrati. -/
example := ponovitev_primerjanje 7 12 5 8 (by norm_num) (by norm_num)

/-- Ponovitev, Postopek 4: x = 0,(3), 10x − x = 3, x = 1/3.
trditev: MAT-SS-1/racionalna-stevila#ponovitev-periodicno
besedilo: »Periodično število: $x = 0{,}\overline{3}$, $10x - x = 3$, $x = \frac{1}{3}$.« -/
theorem ponovitev_periodicno : 10 * rep 3 1 - rep 3 1 = 3 ∧ rep 3 1 = 1 / 3 ∧ ∀ x : ℝ, 10 * x - x = 3 ↔ x = 1 / 3 :=
  ⟨napake_3_5.2.2.2.1, napake_3_5.2.2.2.2.2, fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩

/-- Pazi na: 1/2 + 1/3 = 5/6, ne (1 + 1)/(2 + 3).
trditev: MAT-SS-1/racionalna-stevila#pazi-sestevanje
besedilo: »Števcev in imenovalcev ne seštevaj: $\frac{1}{2} + \frac{1}{3} = \frac{5}{6}$.« -/
theorem pazi_sestevanje : (1 : ℚ) / 2 + 1 / 3 = 5 / 6 ∧ (1 : ℚ) / 2 + 1 / 3 ≠ (1 + 1) / (2 + 3) := by norm_num

/-- Pazi na: (4 + 3)/4 = 7/4, »krajšanje« seštevanca bi dalo napačni 3; skupni faktor k ≠ 0 pa se krajša.
trditev: MAT-SS-1/racionalna-stevila#pazi-krajsanje
besedilo: »Krajšaš faktorje, ne seštevancev: $\frac{4 + 3}{4} = \frac{7}{4}$.« -/
theorem pazi_krajsanje : ((4 : ℚ) + 3) / 4 = 7 / 4 ∧ ((4 : ℚ) + 3) / 4 ≠ 3 ∧
    ∀ a b k : ℚ, k ≠ 0 → (k * a) / (k * b) = a / b :=
  ⟨by norm_num, by norm_num, fun a b _ hk => mul_div_mul_left a b hk⟩

/-- Predpostavke `pazi_krajsanje` se dajo izpolniti hkrati. -/
example := pazi_krajsanje.2.2 3 5 4 (by norm_num)

/-- Pazi na: minus obrne vrstni red, −1/2 < −1/3, čeprav 1/3 < 1/2.
trditev: MAT-SS-1/racionalna-stevila#pazi-minus
besedilo: »Minus obrne vrstni red: $-\frac{1}{2} < -\frac{1}{3}$.« -/
theorem pazi_minus : (∀ p q : ℚ, p < q ↔ -q < -p) ∧ (1 : ℚ) / 3 < 1 / 2 ∧ -((1 : ℚ) / 2) < -(1 / 3) :=
  ⟨fun p q => neg_lt_neg_iff.symm, by norm_num, by norm_num⟩

/-! ## Za maturo -/

/-- Naloga 1 in RACUN »resi: 999x = 135«: x = 0,(135): 1000x = 135,(135), 999x = 135 ⇔ x = 5/37 (135 = 27 · 5,
999 = 27 · 37); 5 · 15 = 75 > 74 = 37 · 2, zato 5/37 > 2/15.
trditev: MAT-SS-1/racionalna-stevila#naloga1
besedilo: »Odgovor: $0{,}\overline{135} = \dfrac{5}{37}$, večje je število $0{,}\overline{135}$.« -/
theorem naloga1 :
    1000 * rep 135 3 = 135 + rep 135 3 ∧ 999 * rep 135 3 = 135 ∧ (∀ x : ℝ, 999 * x = 135 ↔ x = 5 / 37) ∧
    rep 135 3 = 135 / 999 ∧ 135 = 27 * 5 ∧ 999 = 27 * 37 ∧ (135 : ℝ) / 999 = 5 / 37 ∧
    5 * 15 = 75 ∧ 37 * 2 = 74 ∧ (2 : ℚ) / 15 < 5 / 37 := by
  have hp := rep_premik 135 (by norm_num : 1 ≤ 3)
  norm_num at hp
  have h : rep 135 3 = 135 / 999 := by rw [rep_eq _ (by norm_num : 1 ≤ 3)]; norm_num
  refine ⟨hp, by linarith, fun x => ⟨fun hx => by linarith, fun hx => by rw [hx]; norm_num⟩, h, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Naloga 1, korak 1: x = 0,(135): 1000x = 135,(135) in 999x = 135.
trditev: MAT-SS-1/racionalna-stevila#naloga1-korak1
besedilo: »Naj bo $x = 0{,}\overline{135}$. Perioda ima tri števke, zato je $1000x = 135{,}\overline{135}$. Odštejemo $x$ in dobimo $999x = 135$.« -/
theorem naloga1_korak1 : 1000 * rep 135 3 = 135 + rep 135 3 ∧ 1000 * rep 135 3 - rep 135 3 = 999 * rep 135 3 ∧
    999 * rep 135 3 = 135 := ⟨naloga1.1, by ring, naloga1.2.1⟩

/-- Naloga 1, korak 2: x = 135/999 = 5/37, krajšano s 27 (nekrajšljivo).
trditev: MAT-SS-1/racionalna-stevila#naloga1-korak2
besedilo: »$x = \dfrac{135}{999} = \dfrac{5}{37}$, krajšali smo s $27$, saj je $135 = 27 \cdot 5$ in $999 = 27 \cdot 37$.« -/
theorem naloga1_korak2 : rep 135 3 = 135 / 999 ∧ (135 : ℝ) / 999 = 5 / 37 ∧ 135 = 27 * 5 ∧ 999 = 27 * 37 ∧
    Nat.gcd 135 999 = 27 ∧ Nat.Coprime 5 37 :=
  ⟨naloga1.2.2.2.1, by norm_num, by norm_num, by norm_num, by norm_num, by decide⟩

/-- Naloga 1, korak 3: 5 · 15 = 75 > 74 = 37 · 2, zato (pri pozitivnih imenovalcih) 5/37 > 2/15.
trditev: MAT-SS-1/racionalna-stevila#naloga1-korak3
besedilo: »Primerjamo $\dfrac{5}{37}$ in $\dfrac{2}{15}$: imenovalca sta pozitivna, $5 \cdot 15 = 75$ in $37 \cdot 2 = 74$. Ker je $75 > 74$, je $\dfrac{5}{37} > \dfrac{2}{15}$.« -/
theorem naloga1_korak3 : 5 * 15 = 75 ∧ 37 * 2 = 74 ∧ 75 > 74 ∧
    ((5 : ℚ) / 37 > 2 / 15 ↔ (5 : ℚ) * 15 > 37 * 2) ∧ (5 : ℚ) / 37 > 2 / 15 := by norm_num

/-- Naloga 2 a): v(8, 12) = 24, 3/8 + 5/12 = 9/24 + 10/24 = 19/24.
trditev: MAT-SS-1/racionalna-stevila#naloga2-a
besedilo: »a) Skupni imenovalec je $v(8, 12) = 24$: $\dfrac{3}{8} + \dfrac{5}{12} = \dfrac{9}{24} + \dfrac{10}{24} = \dfrac{19}{24}$.« -/
theorem naloga2_a : Nat.lcm 8 12 = 24 ∧ (3 : ℚ) / 8 + 5 / 12 = 9 / 24 + 10 / 24 ∧
    (9 : ℚ) / 24 + 10 / 24 = 19 / 24 := ⟨by decide, by norm_num, by norm_num⟩

/-- Naloga 2 a), b), d): v(8, 12) = 24; 3/8 + 5/12 = 9/24 + 10/24 = 19/24; 1 − 2/3 = 1/3; 1/3 · 19/24 = 19/72
(tudi 19/24 − 2/3 · 19/24 = 19/72), 19 praštevilo, tuje z 72; 19/72 · 360 = 19 · 5 = 95 l.
trditev: MAT-SS-1/racionalna-stevila#naloga2-abd
besedilo: »To je $\dfrac{1}{3} \cdot \dfrac{19}{24} = \dfrac{19}{72}$ prostornine.« -/
theorem naloga2_abd :
    Nat.lcm 8 12 = 24 ∧ (3 : ℚ) / 8 + 5 / 12 = 9 / 24 + 10 / 24 ∧ (9 : ℚ) / 24 + 10 / 24 = 19 / 24 ∧
    1 - (2 : ℚ) / 3 = 1 / 3 ∧ (1 : ℚ) / 3 * (19 / 24) = 19 / 72 ∧ (19 : ℚ) / 24 - 2 / 3 * (19 / 24) = 19 / 72 ∧
    Nat.Prime 19 ∧ Nat.Coprime 19 72 ∧ (19 : ℚ) / 72 * 360 = 19 * 5 ∧ (19 : ℚ) * 5 = 95 := by
  refine ⟨by decide, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by decide,
    by norm_num, by norm_num⟩

/-- Naloga 2 c): 72 = 2³ · 3², zapis 19/72 ni končen; deljenje: 190 = 2 · 72 + 46, 460 = 6 · 72 + 28,
280 = 3 · 72 + 64, 640 = 8 · 72 + 64; 19/72 = 0,263(8) ≈ 0,2638889.
trditev: MAT-SS-1/racionalna-stevila#naloga2-c
besedilo: »Ostanek se ponovi, zato se ponavlja števka $8$: $\dfrac{19}{72} = 0{,}263\overline{8}$.« -/
theorem naloga2_c :
    72 = 2 ^ 3 * 3 ^ 2 ∧ ¬ koncen (19 / 72) ∧
    (190 = 2 * 72 + 46 ∧ 460 = 6 * 72 + 28 ∧ 280 = 3 * 72 + 64 ∧ 640 = 8 * 72 + 64) ∧
    (19 : ℝ) / 72 = 263 / 1000 + rep 8 1 / 1000 ∧ |(19 : ℚ) / 72 - 0.2638889| < 0.00000005 := by
  refine ⟨by norm_num, nekoncni_primeri.2.2.2.2.1, by norm_num, ?_, ?_⟩
  · rw [rep_eq _ (le_refl 1)]; norm_num
  · rw [abs_lt]; constructor <;> norm_num

/-- Naloga 2 c), utemeljitev: 19/72 je nekrajšljiv, 72 = 2³ · 3² vsebuje praštevilo 3, zato zapis ni končen; je
periodičen s periodo 8.
trditev: MAT-SS-1/racionalna-stevila#naloga2-c-razlog
besedilo: »c) $72 = 2^3 \cdot 3^2$. Nekrajšljiv ulomek ima v imenovalcu tudi praštevilo $3$, zato je decimalni zapis periodičen.« -/
theorem naloga2_c_razlog : 72 = 2 ^ 3 * 3 ^ 2 ∧ ((19 : ℚ) / 72).den = 72 ∧ 3 ∣ 72 ∧ ¬ koncen (19 / 72) ∧
    (19 : ℝ) / 72 = 263 / 1000 + rep 8 1 / 1000 :=
  ⟨by norm_num, by norm_num, by norm_num, naloga2_c.2.1, naloga2_c.2.2.2.1⟩

/-- Naloga 2 d): 19/72 od 360 l je 19 · 5 l = 95 l.
trditev: MAT-SS-1/racionalna-stevila#naloga2-d
besedilo: »d) $\dfrac{19}{72} \cdot 360\,\text{l} = 19 \cdot 5\,\text{l} = 95\,\text{l}$.« -/
theorem naloga2_d : (19 : ℚ) / 72 * 360 = 19 * 5 ∧ (19 : ℚ) * 5 = 95 := by norm_num

/-- Naloga 2, odgovor: delež pred zalivanjem s = 3/8 + 5/12 = 19/24, po zalivanju s − 2/3 · s = 19/72 = 0,263(8)
(periodičen zapis), to je 95 l od 360 l.
trditev: MAT-SS-1/racionalna-stevila#naloga2-odgovor
besedilo: »Odgovor: pred zalivanjem je bilo napolnjenih $\dfrac{19}{24}$ prostornine, po zalivanju $\dfrac{19}{72} = 0{,}263\overline{8}$ prostornine (periodičen zapis), to je $95$ litrov vode.« -/
theorem naloga2_odgovor (s t : ℚ) (hs : s = 3 / 8 + 5 / 12) (ht : t = s - 2 / 3 * s) :
    s = 19 / 24 ∧ t = 19 / 72 ∧ (t : ℝ) = 263 / 1000 + rep 8 1 / 1000 ∧ ¬ koncen t ∧ t * 360 = 95 := by
  have h1 : s = 19 / 24 := by rw [hs]; norm_num
  have h2 : t = 19 / 72 := by rw [ht, h1]; norm_num
  refine ⟨h1, h2, ?_, by rw [h2]; exact naloga2_c.2.1, by rw [h2]; norm_num⟩
  rw [h2, ← naloga2_c.2.2.2.1]; push_cast; rfl

/-- Predpostavke `naloga2_odgovor` se dajo izpolniti hkrati. -/
example := naloga2_odgovor (3 / 8 + 5 / 12) (3 / 8 + 5 / 12 - 2 / 3 * (3 / 8 + 5 / 12)) rfl rfl

/-- Ustno vprašanje 1: racionalna števila so natanko ulomki a/b; 3x = 1 nima cele rešitve; vsota, razlika, zmnožek in
količnik (delitelj ≠ 0) racionalnih so racionalni; ℕ ⊂ ℤ ⊂ ℚ.
trditev: MAT-SS-1/racionalna-stevila#ustno1
besedilo: »Racionalno število je število, ki ga lahko zapišemo kot ulomek $\dfrac{a}{b}$, kjer je $a$ celo število in $b$ naravno število. V množici celih števil deljenje ne uspe vedno, saj na primer enačba $3x = 1$ v $\mathbb{Z}$ nima rešitve. V množici $\mathbb{Q}$ so vsota, razlika, zmnožek in količnik dveh racionalnih števil (pri količniku z deliteljem, različnim od $0$) spet racionalna števila. Vsako celo število je tudi racionalno, zato velja $\mathbb{N} \subset \mathbb{Z} \subset \mathbb{Q}$.« -/
theorem ustno1 :
    (∀ x : ℝ, (∃ q : ℚ, x = q) ↔ ∃ a : ℤ, ∃ b : ℕ, 1 ≤ b ∧ x = a / b) ∧ (¬ ∃ x : ℤ, 3 * x = 1) ∧
    (∀ x y : ℝ, (∃ q : ℚ, x = q) → (∃ q : ℚ, y = q) → (∃ q : ℚ, x + y = q) ∧ (∃ q : ℚ, x - y = q) ∧
      (∃ q : ℚ, x * y = q) ∧ (y ≠ 0 → ∃ q : ℚ, x / y = q ∧ q * y = x)) ∧
    ({x : ℝ | ∃ n : ℕ, 1 ≤ n ∧ x = n} ⊂ {x : ℝ | ∃ n : ℤ, x = n} ∧
      {x : ℝ | ∃ n : ℤ, x = n} ⊂ {x : ℝ | ∃ q : ℚ, x = q}) := by
  refine ⟨fun x => ?_, enacba_3x.1, ?_, veriga_mnozic⟩
  · have h := Set.ext_iff.mp mnozica_q x
    exact ⟨fun ⟨q, hq⟩ => h.mp ⟨q, hq.symm⟩, fun hx => (h.mpr hx).imp fun _ hq => hq.symm⟩
  · rintro _ _ ⟨p, rfl⟩ ⟨q, rfl⟩
    exact ⟨⟨p + q, by push_cast; rfl⟩, ⟨p - q, by push_cast; rfl⟩, ⟨p * q, by push_cast; rfl⟩,
      fun h => ⟨p / q, by push_cast; rfl, by push_cast; field_simp⟩⟩

/-- Ustno vprašanje 1: predpostavke so izpolnjene pri x = 1/2, y = 1/4. -/
example := ustno1.2.2.1 ((1 / 2 : ℚ) : ℝ) ((1 / 4 : ℚ) : ℝ) ⟨1 / 2, rfl⟩ ⟨1 / 4, rfl⟩
example := (ustno1.2.2.1 ((1 / 2 : ℚ) : ℝ) ((1 / 4 : ℚ) : ℝ) ⟨1 / 2, rfl⟩ ⟨1 / 4, rfl⟩).2.2.2 (by norm_num)

/-- Ustno vprašanje 2: 3/8 = 375/1000 = 0,375; 10ᵏ = 2ᵏ · 5ᵏ.
trditev: MAT-SS-1/racionalna-stevila#ustno2
besedilo: »z imenovalcem $10^k = 2^k \cdot 5^k$« -/
theorem ustno2 (k : ℕ) : (3 : ℚ) / 8 = 375 / 1000 ∧ (10 : ℕ) ^ k = 2 ^ k * 5 ^ k := by
  refine ⟨by norm_num, ?_⟩
  rw [show (10 : ℕ) = 2 * 5 by norm_num, mul_pow]

/-- Ustno vprašanje 3: iz p < q sledi 2p < p + q < 2q in p < (p + q)/2 < q (povprečje je v ℚ); med p in q je neskončno
mnogo racionalnih števil in p nima naslednika.
trditev: MAT-SS-1/racionalna-stevila#ustno3
besedilo: »Naj bosta $p$ in $q$ racionalni števili in $p < q$. Njuno povprečje $\dfrac{p + q}{2}$ je racionalno število, ker sta vsota in količnik racionalnih števil (z deliteljem $2 \neq 0$) spet racionalni števili. Iz $p < q$ sledi $2p < p + q < 2q$, po deljenju s pozitivnim številom $2$ pa $p < \dfrac{p + q}{2} < q$. Postopek lahko ponavljamo, zato med $p$ in $q$ leži neskončno mnogo racionalnih števil in »naslednjega« racionalnega števila ni.« -/
theorem ustno3 (p q : ℚ) (h : p < q) : (2 * p < p + q ∧ p + q < 2 * q) ∧ (p < (p + q) / 2 ∧ (p + q) / 2 < q) ∧
    (Set.Ioo p q).Infinite ∧ ¬ ∃ s, p < s ∧ ∀ r, p < r → s ≤ r :=
  ⟨⟨by linarith, by linarith⟩, gostost p q h, Set.Ioo_infinite h, ni_naslednjega.2.1 p⟩

/-- Predpostavke `ustno3` se dajo izpolniti hkrati. -/
example := ustno3 (1 / 3) (1 / 2) (by norm_num)

/-- Naslednji ostanek pri pisnem deljenju z b: ostanku r pripišemo ničlo in delimo z b.
pomozno -/
def ostanek (b r : ℕ) : ℕ := 10 * r % b

/-- Kot zgodba: drugi trije koraki deljenja 1 : 7.
trditev: MAT-SS-1/racionalna-stevila#zgodba-koraki
besedilo: »$60 : 7 = 8$, ostanek $4$; $40 : 7 = 5$, ostanek $5$; $50 : 7 = 7$, ostanek $1$.« -/
theorem zgodba_koraki : (60 / 7 = 8 ∧ 60 % 7 = 4) ∧ (40 / 7 = 5 ∧ 40 % 7 = 5) ∧ 50 / 7 = 7 ∧ 50 % 7 = 1 := by decide

/-- Kot zgodba: ostanki pri 1 : 7 so 1, 3, 2, 6, 4, 5 in po šestih korakih spet 1; zapisane števke so 1, 4, 2, 8, 5, 7 in se
ponavljajo; 1/7 = 0,(142857).
trditev: MAT-SS-1/racionalna-stevila#zgodba-krog
besedilo: »Spet stoji pri količku $1$. Od tu naprej teče isti krog in zapisuje iste števke: $\dfrac{1}{7} = 0{,}\overline{142857}$.« -/
theorem zgodba_krog : (List.range 7).map (fun k => (ostanek 7)^[k] 1) = [1, 3, 2, 6, 4, 5, 1] ∧
    (List.range 6).map (fun k => 10 * (ostanek 7)^[k] 1 / 7) = [1, 4, 2, 8, 5, 7] ∧
    (∀ k, (ostanek 7)^[k + 6] 1 = (ostanek 7)^[k] 1) ∧ (1 : ℝ) / 7 = rep 142857 6 := by
  refine ⟨by decide, by decide, fun k => ?_, periodicni_primeri.2.2.2.2.2.2.1⟩
  rw [Function.iterate_add_apply]; rfl

/-- Kot zgodba: iz količka r ∈ {1, …, 6} vedno prideš na enega od šestih količkov in se v največ šestih korakih vrneš na r;
pri 1 : 8 pa je po treh korakih ostanek 0 (prej ne) in 1/8 = 0,125.
trditev: MAT-SS-1/racionalna-stevila#zgodba-najvec-sest
besedilo: »Količkov je le šest, zato se mora prej ali slej vrniti k enemu od njih in krog je dolg največ šest korakov. Pri $1 : 8$ pa po treh korakih pride do ostanka $0$. To ni količek, ampak cilj: tam se tek in deljenje končata, $\dfrac{1}{8} = 0{,}125$.« -/
theorem zgodba_najvec_sest : (∀ r ∈ Finset.Icc 1 6, ostanek 7 r ∈ Finset.Icc 1 6) ∧
    (∀ r ∈ Finset.Icc 1 6, ∃ k ∈ Finset.Icc 1 6, (ostanek 7)^[k] r = r) ∧
    (ostanek 8 1 = 2 ∧ ostanek 8 2 = 4 ∧ ostanek 8 4 = 0 ∧ (ostanek 8)^[3] 1 = 0) ∧ (1 : ℚ) / 8 = 0.125 :=
  ⟨by decide, by decide, by decide, by norm_num⟩

/-- Kot zgodba: predpostavka je izpolnjena pri količku 3. -/
example := zgodba_najvec_sest.1 3 (by decide)
example := zgodba_najvec_sest.2.1 3 (by decide)

/-- Korak za korakom 1: v(3, 8) = 24, 2/3 = 16/24, 5/8 = 15/24.
trditev: MAT-SS-1/racionalna-stevila#korak1
besedilo: »Najmanjši skupni večkratnik $3$ in $8$ je $24$. | $\dfrac{2}{3} = \dfrac{16}{24}$, $\dfrac{5}{8} = \dfrac{15}{24}$« -/
theorem korak1 : Nat.lcm 3 8 = 24 ∧ (2 : ℚ) / 3 = 16 / 24 ∧ (5 : ℚ) / 8 = 15 / 24 :=
  ⟨by decide, by norm_num, by norm_num⟩

/-- Korak za korakom 2: 16/24 − 15/24 = 1/24.
trditev: MAT-SS-1/racionalna-stevila#korak2
besedilo: »Odštejemo števca. | $\dfrac{16}{24} - \dfrac{15}{24} = \dfrac{1}{24}$« -/
theorem korak2 : (16 : ℚ) / 24 - 15 / 24 = 1 / 24 := by norm_num

/-- Korak za korakom: (2/3 − 5/8) : 1/4 = (16/24 − 15/24) : 1/4 = 1/24 · 4/1 = 4/24 = 1/6 = 0,1(6);
10 = 1 · 6 + 4, 40 = 6 · 6 + 4.
trditev: MAT-SS-1/racionalna-stevila#korak-za-korakom
besedilo: »Rezultat je $\dfrac{1}{6} = 0{,}1\overline{6}$.« -/
theorem korak_za_korakom : ((2 : ℚ) / 3 - 5 / 8) / (1 / 4) = 1 / 6 ∧ 10 = 1 * 6 + 4 ∧ 40 = 6 * 6 + 4 ∧
    (1 : ℝ) / 6 = 1 / 10 + rep 6 1 / 10 := by
  refine ⟨?_, by norm_num, by norm_num, periodicni_primeri.2.2.1⟩
  calc ((2 : ℚ) / 3 - 5 / 8) / (1 / 4) = (16 / 24 - 15 / 24) / (1 / 4) := by norm_num
    _ = 1 / 24 * (4 / 1) := by norm_num
    _ = 4 / 24 := by norm_num
    _ = 1 / 6 := by norm_num

/-- Korak za korakom 4: 1/24 · 4/1 = 4/24, krajšano s 4 je 1/6.
trditev: MAT-SS-1/racionalna-stevila#korak4
besedilo: »Pomnožimo in skrajšamo s $4$. | $\dfrac{4}{24} = \dfrac{1}{6}$« -/
theorem korak4 : (1 : ℚ) / 24 * (4 / 1) = 4 / 24 ∧ (4 : ℚ) / 24 = 1 / 6 ∧ 4 / 4 = 1 ∧ 24 / 4 = 6 := by norm_num

/-- Korak za korakom 5: 10 : 6 = 1, ostanek 4; 40 : 6 = 6, ostanek 4 (se ponovi, zato števka 6 pri vseh nadaljnjih
korakih); 1/6 = 0,1(6).
trditev: MAT-SS-1/racionalna-stevila#korak5
besedilo: »Delimo $1 : 6$: $10 : 6 = 1$, ostanek $4$; $40 : 6 = 6$, ostanek $4$. Ostanek se ponovi, zato se števka $6$ ponavlja. | $0{,}1\overline{6}$« -/
theorem korak5 : (10 / 6 = 1 ∧ 10 % 6 = 4) ∧ (40 / 6 = 6 ∧ 40 % 6 = 4) ∧
    (∀ k, (ostanek 6)^[k + 1] 1 = 4 ∧ 10 * (ostanek 6)^[k + 1] 1 / 6 = 6) ∧ (1 : ℝ) / 6 = 1 / 10 + rep 6 1 / 10 := by
  refine ⟨by decide, by decide, fun k => ?_, periodicni_primeri.2.2.1⟩
  have h : (ostanek 6)^[k + 1] 1 = 4 := by
    induction k with
    | zero => rfl
    | succ k ih => rw [Function.iterate_succ_apply', ih]; rfl
  exact ⟨h, by rw [h]⟩

/-! ## Preveri se -/

/-- Preveri se 1: 2/7 = 0,(285714) je periodičen, ne končen.
trditev: MAT-SS-1/racionalna-stevila#kviz1-2-7
besedilo: »Dolga perioda ni druga vrsta zapisa. $\dfrac{2}{7} = 0{,}\overline{285714}$ je periodičen kot ostali.« -/
theorem kviz1_2_7 : (2 : ℝ) / 7 = rep 285714 6 ∧ ¬ koncen (2 / 7) :=
  ⟨periodicni_primeri.2.2.2.2.2.1, nekoncni_primeri.2.2.1⟩

/-- Preveri se 1: 8 = 2 · 2 · 2, 3/8 = 0,375 je končen; 1/3, 5/12 in 2/7 imajo v imenovalcu 3 ali 7 in niso končni, ampak
periodični.
trditev: MAT-SS-1/racionalna-stevila#kviz1
besedilo: »Nekrajšljiv $\dfrac{3}{8}$ ima v imenovalcu $8 = 2 \cdot 2 \cdot 2$ le praštevilo $2$, zato je edini končen: $0{,}375$. Ostali imajo v imenovalcu $3$ ali $7$ in so periodični.« -/
theorem kviz1 : (8 = 2 * 2 * 2 ∧ Nat.Coprime 3 8 ∧ (3 : ℚ) / 8 = 0.375 ∧ koncen (3 / 8)) ∧
    (¬ koncen (1 / 3) ∧ ¬ koncen (5 / 12) ∧ ¬ koncen (2 / 7)) ∧ (3 ∣ 12 ∧ 7 ∣ 7) ∧
    (1 : ℝ) / 3 = rep 3 1 ∧ (5 : ℝ) / 12 = 41 / 100 + rep 6 1 / 100 ∧ (2 : ℝ) / 7 = rep 285714 6 :=
  ⟨⟨by norm_num, by decide, koncen_3_8⟩, ⟨nekoncni_primeri.1, nekoncni_primeri.2.1, nekoncni_primeri.2.2.1⟩, by decide,
    periodicni_primeri.1, periodicni_primeri.2.2.2.2.1, periodicni_primeri.2.2.2.2.2.1⟩

/-- Preveri se 2, napačna pot 9/20: to je končno število 0,45 in ni enako 0,(45). Splošno: za p > 0 in
L ≥ 1 periodično število 0,(p)(p)… s periodo p dolžine L ni enako končnemu p/10ᴸ z istimi števkami.
trditev: MAT-SS-1/racionalna-stevila#kviz2-koncno
besedilo: »$\dfrac{9}{20} = 0{,}45$, brez ponavljanja. Periodično število ni enako končnemu z istimi števkami.« -/
theorem kviz2_koncno : (9 : ℚ) / 20 = 0.45 ∧ koncen (9 / 20) ∧ rep 45 2 ≠ 0.45 ∧
    ∀ (p : ℝ) (L : ℕ), 0 < p → 1 ≤ L → rep p L ≠ p / 10 ^ L := by
  refine ⟨by norm_num, ⟨45, 2, by norm_num⟩, ?_, fun p L hp hL => ?_⟩
  · rw [rep_eq _ (by norm_num : 1 ≤ 2)]; norm_num
  · have h1 : (1 : ℝ) < 10 ^ L := one_lt_pow₀ (by norm_num) (by omega)
    rw [rep_eq p hL]
    exact (div_lt_div_of_pos_left hp (by linarith) (by linarith)).ne'

/-- Predpostavki splošnega dela `kviz2_koncno` se dasta izpolniti (p = 45, L = 2). -/
example := kviz2_koncno.2.2.2 45 2 (by norm_num) (by norm_num)

/-- Preveri se 2: 0,(45) = 5/11 (100x = 45,(45), 99x = 45, x = 45/99); 9/20 = 0,45 in 1/2 nista.
trditev: MAT-SS-1/racionalna-stevila#kviz2
besedilo: »Odštejemo $x$: $99x = 45$, torej $x = \dfrac{45}{99} = \dfrac{5}{11}$.« -/
theorem kviz2 : 100 * rep 45 2 = 45 + rep 45 2 ∧ 99 * rep 45 2 = 45 ∧ rep 45 2 = 45 / 99 ∧
    (45 : ℝ) / 99 = 5 / 11 ∧ rep 45 2 ≠ 9 / 20 ∧ rep 45 2 ≠ 1 / 2 := by
  have hp := rep_premik 45 (by norm_num : 1 ≤ 2)
  norm_num at hp
  have h : rep 45 2 = 45 / 99 := by rw [rep_eq _ (by norm_num : 1 ≤ 2)]; norm_num
  refine ⟨hp, by linarith, h, by norm_num, by rw [h]; norm_num, by rw [h]; norm_num⟩

/-- Preveri se 3: pri istem pozitivnem števcu a večji imenovalec pomeni manjšo vrednost; 1/5 > 1/8.
trditev: MAT-SS-1/racionalna-stevila#kviz3
besedilo: »Pri istem pozitivnem števcu je večji ulomek tisti z manjšim imenovalcem, npr. $\dfrac{1}{5} > \dfrac{1}{8}$. Večji imenovalec torej pomeni manjšo vrednost.« -/
theorem kviz3 (a b d : ℚ) (ha : 0 < a) (hb : 0 < b) (hbd : b < d) : a / d < a / b ∧ (1 : ℚ) / 5 > 1 / 8 :=
  ⟨(isti_stevec a b d ha hb (hb.trans hbd)).1.mpr hbd, by norm_num⟩

/-- Predpostavke `kviz3` se dajo izpolniti hkrati. -/
example := kviz3 1 5 8 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 4, korak (1): v(4, 3) = 12.
trditev: MAT-SS-1/racionalna-stevila#kviz4-korak1
besedilo: »$v(4, 3) = 12$, korak je pravilen.« -/
theorem kviz4_korak1 : Nat.lcm 4 3 = 12 ∧ IsLeast {m : ℕ | 0 < m ∧ 4 ∣ m ∧ 3 ∣ m} 12 :=
  ⟨by decide, ⟨by norm_num, by decide, by decide⟩, fun m hm => by obtain ⟨h0, h1, h2⟩ := hm; omega⟩

/-- Preveri se 4, korak (2): 3/4 = 9/12 in 2/3 = 8/12, enako z minusom spredaj.
trditev: MAT-SS-1/racionalna-stevila#kviz4-korak2
besedilo: »$\dfrac{3}{4} = \dfrac{9}{12}$ in $\dfrac{2}{3} = \dfrac{8}{12}$, minus ostane spredaj. Razširjanje je pravilno.« -/
theorem kviz4_korak2 : ((3 : ℚ) / 4 = 9 / 12 ∧ (2 : ℚ) / 3 = 8 / 12) ∧
    -((3 : ℚ) / 4) = -(9 / 12) ∧ -((2 : ℚ) / 3) = -(8 / 12) := by norm_num

/-- Preveri se 4: −3/4 = −9/12, −2/3 = −8/12, −9 < −8, zato −3/4 < −2/3; v(4, 3) = 12.
trditev: MAT-SS-1/racionalna-stevila#kviz4
besedilo: »Ker je $-9 < -8$, je $-\dfrac{3}{4} < -\dfrac{2}{3}$« -/
theorem kviz4 : Nat.lcm 4 3 = 12 ∧ -(3 : ℚ) / 4 = -9 / 12 ∧ -(2 : ℚ) / 3 = -8 / 12 ∧ (-9 : ℤ) < -8 ∧
    -(3 : ℚ) / 4 < -2 / 3 := by
  refine ⟨by decide, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 5, ekipa B: porazi 15 − 11 = 4, 11 − 8 = 3, 18 − 13 = 5, najmanj ima B, a tudi najmanj tekem; njen delež
8/11 = 0,(72) je manjši od 11/15 = 0,7(3).
trditev: MAT-SS-1/racionalna-stevila#kviz5-b
besedilo: »B ima res najmanj porazov ($3$), a odigrala je manj tekem. Šteje delež: $\dfrac{8}{11} = 0{,}\overline{72} < \dfrac{11}{15} = 0{,}7\overline{3}$.« -/
theorem kviz5_b : (11 - 8 = 3 ∧ 11 - 8 < 15 - 11 ∧ 11 - 8 < 18 - 13) ∧ (11 < 15 ∧ 11 < 18) ∧
    (8 : ℝ) / 11 = rep 72 2 ∧ (8 : ℝ) / 11 < 11 / 15 ∧ (11 : ℝ) / 15 = 7 / 10 + rep 3 1 / 10 :=
  ⟨by norm_num, by norm_num, periodicni_primeri.2.2.2.2.2.2.2.2.1, by norm_num, periodicni_primeri.2.2.2.2.2.2.2.1⟩

/-- Preveri se 5, ekipa C: največ zmag (13) in največ tekem (18), a delež 13/18 = 0,7(2) je najmanjši.
trditev: MAT-SS-1/racionalna-stevila#kviz5-c
besedilo: »C ima največ zmag, a tudi največ tekem. Delež $\dfrac{13}{18} = 0{,}7\overline{2}$ je najmanjši.« -/
theorem kviz5_c : (13 > 11 ∧ 13 > 8 ∧ 18 > 15 ∧ 18 > 11) ∧ (13 : ℝ) / 18 = 7 / 10 + rep 2 1 / 10 ∧
    (13 : ℝ) / 18 < 8 / 11 ∧ (13 : ℝ) / 18 < 11 / 15 :=
  ⟨by norm_num, periodicni_primeri.2.2.2.2.2.2.2.2.2, by norm_num, by norm_num⟩

/-- Preveri se 5: 11 · 11 = 121 > 120 = 15 · 8 ⇒ 11/15 > 8/11; 8 · 18 = 144 > 143 = 11 · 13 ⇒ 8/11 > 13/18;
prva je ekipa A.
trditev: MAT-SS-1/racionalna-stevila#kviz5
besedilo: »$\dfrac{11}{15} > \dfrac{8}{11}$, ker je $11 \cdot 11 = 121 > 15 \cdot 8 = 120$, in $\dfrac{8}{11} > \dfrac{13}{18}$, ker je $8 \cdot 18 = 144 > 11 \cdot 13 = 143$.« -/
theorem kviz5 : 11 * 11 = 121 ∧ 15 * 8 = 120 ∧ (8 : ℚ) / 11 < 11 / 15 ∧ 8 * 18 = 144 ∧ 11 * 13 = 143 ∧
    (13 : ℚ) / 18 < 8 / 11 := by norm_num

/-- Preveri se 6: −7/5 = −1 − 2/5 = −1,4 (točka A); B = −2/5, C = 2/5, D = 7/5.
trditev: MAT-SS-1/racionalna-stevila#kviz6
besedilo: »$-\dfrac{7}{5} = -1\dfrac{2}{5}$« -/
theorem kviz6 : -(7 : ℚ) / 5 = -1 - 2 / 5 ∧ -(7 : ℚ) / 5 = -1.4 ∧ -(7 : ℚ) / 5 ≠ -2 / 5 ∧ -(7 : ℚ) / 5 ≠ 2 / 5 ∧
    -(7 : ℚ) / 5 ≠ 7 / 5 := by norm_num

/-- Preveri se 7: 3/4 · 7/9 + 3/4 · 2/9 = 3/4 · (7/9 + 2/9) = 3/4 · 1 = 3/4 = 0,75.
trditev: MAT-SS-1/racionalna-stevila#kviz7
besedilo: »$\dfrac{3}{4} \cdot \left(\dfrac{7}{9} + \dfrac{2}{9}\right) = \dfrac{3}{4} \cdot 1 = \dfrac{3}{4} = 0{,}75$« -/
theorem kviz7 : (3 : ℚ) / 4 * (7 / 9) + 3 / 4 * (2 / 9) = 3 / 4 * (7 / 9 + 2 / 9) ∧
    (3 : ℚ) / 4 * (7 / 9 + 2 / 9) = 3 / 4 * 1 ∧ (3 : ℚ) / 4 * 1 = 3 / 4 ∧ (3 : ℚ) / 4 = 0.75 :=
  ⟨(mul_add _ _ _).symm, by norm_num, mul_one _, by norm_num⟩

/-- Preveri se 8: 17/20 = 85/100 = 0,85 = 85 %.
trditev: MAT-SS-1/racionalna-stevila#kviz8
besedilo: »$\dfrac{17}{20} = \dfrac{85}{100} = 0{,}85 = 85\,\%$« -/
theorem kviz8 : (17 : ℚ) / 20 = 85 / 100 ∧ (85 : ℚ) / 100 = 0.85 ∧ (17 : ℚ) / 20 * 100 = 85 := by norm_num

/-- RACUN: vrstice »vrednost« (»resi« je v `naloga1`; 58,3 in 0,2638889 sta zaokrožitvi, dokazani v `odstotki` in
`naloga2_c`).
pomozno – preverja vrstice bloka RACUN, ki ni vidno besedilo lekcije -/
theorem racun :
    (5 : ℚ) / 8 = 0.625 ∧ (35 : ℚ) / 100 = 7 / 20 ∧ (7 : ℚ) / 20 * 60 = 21 ∧ (5 : ℚ) / 6 + 2 / 9 + 1 / 6 = 11 / 9 ∧
    (3 : ℚ) / 7 * (5 / 8) + 3 / 7 * (3 / 8) = 3 / 7 ∧ (1 : ℚ) / 2 / (1 / 4) = 2 ∧ (1 : ℚ) / 4 / (1 / 2) = 1 / 2 ∧
    (-1.5 : ℚ) * 4 = -6 ∧ (3 : ℚ) / 4 * (7 / 9) + 3 / 4 * (2 / 9) = 0.75 ∧ (17 : ℚ) / 20 * 100 = 85 ∧
    (5 : ℚ) / 4 = 1.25 ∧ -(7 : ℚ) / 5 = -1.4 ∧ (135 : ℚ) / 999 = 5 / 37 ∧ (5 : ℚ) * 15 = 75 ∧ (37 : ℚ) * 2 = 74 ∧
    (3 : ℚ) / 8 + 5 / 12 = 19 / 24 ∧ 1 - (2 : ℚ) / 3 = 1 / 3 ∧ (1 : ℚ) / 3 * (19 / 24) = 19 / 72 ∧
    (19 : ℚ) / 24 - 2 / 3 * (19 / 24) = 19 / 72 ∧ (19 : ℚ) / 72 * 360 = 95 := by norm_num

end Evklid.Lekcije.MAT_SS_1.RacionalnaStevila
