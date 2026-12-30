/-
vir: content/lessons/MAT-SS-2/kompleksna-stevila.md
sha256: e5db3428fc72aece052de7504adec02448d70bd1b3494557376e03d995770bd4
Model: kompleksna števila so ℂ iz Mathliba, kompleksna ravnina je ℂ kot realna evklidska ravnina; »zasuk za pravi kot v
levo« je usmerjeni kot +π/2 (`orientation.oangle`) ob enaki dolžini; »zrcalna slika čez realno os« je razpolovišče na osi
in enaka oddaljenost od vseh točk osi; paralelogram je štirikotnik z enakima nasprotnima stranicama kot puščicama.
Ni v Leanu: risbe in simulacija; zemljevid in smeri neba (kot dogovor: vzhod = 1, sever = i); »puščica
z₁ − z₂ je vzporedna daljici« kot geometrijski opis (dokazano je |z₁ − z₂| = razdalja točk in −z₂ = −c − di);
uporabe v elektrotehniki in obdelavi zvoka (opis; račun impedance |30 + 40i| = 50 je dokazan); oznaka j
namesto i (dogovor); »letalo potuje malo severno od vzhoda« (smer; dokazana je hitrost ≈ 401 km/h); da analogija
s √5 »neha veljati« (√5 je realno število med 2 in 3, i pa ni realno – oboje dokazano); napačni sklep
»√−1 · √−1 = √1« (v Leanu je √x = 0 za x < 0, zato sta korena števil −a, −b zapisana kot √a·i, √b·i); »zapis 3 + i < 2 + 5i nima
smisla« (dokazano je, da v ℂ ni pozitivnega dela, zaprtega za vsote, ki bi vseboval vse kvadrate neničelnih
števil, ne pa 0); točkovanje. Oznaka √−36 = 6i (Naloga 2) je zapisana z rešitvama enačbe w² = −36, to je ±6i.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.KompleksnaStevila

open Complex ComplexConjugate

attribute [local instance] Complex.finrank_real_complex_fact

/-! ## Pomožno -/
/-- Pomožno: kompleksno število a + bi z realnima a in b.
pomozno -/
theorem re_im (a b : ℝ) : ((a:ℂ) + b * I).re = a ∧ ((a:ℂ) + b * I).im = b := by simp
/-- Razlaga 6: |a + bi| = √(a² + b²) (Pitagorov izrek).
trditev: MAT-SS-2/kompleksna-stevila#abs-ab
besedilo: »$$|z| = \sqrt{a^2 + b^2}$$« -/
theorem abs_ab (a b : ℝ) : ‖(a:ℂ) + b * I‖ = √(a ^ 2 + b ^ 2) := norm_add_mul_I a b

/-! ## Razlaga 1: kompleksno število -/
/-- Razlaga 1: Re z = a, Im z = b (imaginarni del je realno število b, ne bi).
trditev: MAT-SS-2/kompleksna-stevila#re-in-im
besedilo: »Število $a$ je **realni del** ($\mathrm{Re}\,z = a$), $b$ pa **imaginarni del** ($\mathrm{Im}\,z = b$).« -/
theorem re_in_im (a b : ℝ) : ((a:ℂ) + b * I).re = a ∧ ((a:ℂ) + b * I).im = b := re_im a b
/-- Razlaga 1: tabela – točke 3 + 4i, −2 − i, 5, 3i imajo koordinati (3, 4), (−2, −1), (5, 0), (0, 3).
trditev: MAT-SS-2/kompleksna-stevila#tabela-tock
besedilo: »| $3$ vzhodno, $4$ severno | $3 + 4i$ | | $2$ zahodno, $1$ južno | $-2 - i$ | | le $5$ vzhodno | $5$ | | le $3$ severno | $3i$ |« -/
theorem tabela_tock : ((3 + 4 * I : ℂ).re = 3 ∧ (3 + 4 * I : ℂ).im = 4) ∧ ((-2 - I : ℂ).re = -2 ∧ (-2 - I : ℂ).im = -1) ∧
    ((5 : ℂ).re = 5 ∧ (5 : ℂ).im = 0) ∧ ((3 * I : ℂ).re = 0 ∧ (3 * I : ℂ).im = 3) := by
  simp
/-- Razlaga 1: pri b = 0 je z = a realno število, R ⊂ C (vložitev je injektivna).
trditev: MAT-SS-2/kompleksna-stevila#realna-v-kompleksnih
besedilo: »Pri $b = 0$ je $z = a$ realno število na realni osi. Zato je $\mathbb{R} \subset \mathbb{C}$.« -/
theorem realna_v_kompleksnih (a : ℝ) : (a:ℂ) + 0 * I = a ∧ Function.Injective ((↑) : ℝ → ℂ) :=
  ⟨by simp, ofReal_injective⟩
/-- Razlaga 1: enakost a + bi = c + di natanko tedaj, ko a = c in b = d.
trditev: MAT-SS-2/kompleksna-stevila#enakost
besedilo: »Števili sta **enaki**, če pomenita isto točko: $a + bi = c + di$ natanko tedaj, ko je $a = c$ in $b = d$.« -/
theorem enakost (a b c d : ℝ) : (a:ℂ) + b * I = c + d * I ↔ a = c ∧ b = d := by
  rw [Complex.ext_iff]; simp

/-! ## Razlaga 2: imaginarna enota -/
/-- Razlaga 2: 1 · i = i, i · i = i² = −1.
trditev: MAT-SS-2/kompleksna-stevila#i-kvadrat
besedilo: »Dva zasuka sta $i \cdot i$, rezultat pa je $-1$: $$i^2 = -1$$« -/
theorem i_kvadrat : (1:ℂ) * I = I ∧ I * I = -1 ∧ I ^ 2 = -1 := ⟨one_mul I, I_mul_I, I_sq⟩
/-- Razlaga 2: i ni realno število (kvadrat realnega števila je nenegativen, i² = −1).
trditev: MAT-SS-2/kompleksna-stevila#i-ni-realno
besedilo: »Ni realno, saj je kvadrat vsakega realnega števila nenegativen.« -/
theorem i_ni_realno : (∀ r : ℝ, (r:ℂ) ≠ I) ∧ ¬ ∃ r : ℝ, r ^ 2 = -1 := by
  refine ⟨fun r h => by have := congrArg Complex.im h; simp at this, fun ⟨r, hr⟩ => ?_⟩
  nlinarith [sq_nonneg r]
/-- Razlaga 2 in Ustno vprašanje 2: i³ = −i, i⁴ = 1; za n = 4k + r je iⁿ = (i⁴)ᵏ · iʳ = iʳ (perioda 4); tabela ostankov 0,
1, 2, 3 → 1, i, −1, −i.
trditev: MAT-SS-2/kompleksna-stevila#potence-i
besedilo: »Vrednost $i^n$ je odvisna le od ostanka $r$ pri deljenju $n$ s $4$: ostankom $0, 1, 2, 3$ pripadajo vrednosti $1, i, -1, -i$.« -/
theorem potence_i (k r : ℕ) : I ^ 3 = -I ∧ I ^ 4 = 1 ∧ I ^ (4 * k + r) = (I ^ 4) ^ k * I ^ r ∧
    I ^ (4 * k + r) = I ^ r ∧ (∀ n : ℕ, I ^ n = I ^ (n % 4)) ∧
    (I ^ 0 = 1 ∧ I ^ 1 = I ∧ I ^ 2 = -1 ∧ I ^ 3 = -I) := by
  have h4 : I ^ (4 * k + r) = (I ^ 4) ^ k * I ^ r := by rw [pow_add, pow_mul]
  refine ⟨I_pow_three, I_pow_four, h4, by rw [h4, I_pow_four, one_pow, one_mul], fun n => ?_,
    ⟨pow_zero I, pow_one I, I_sq, I_pow_three⟩⟩
  conv_lhs => rw [← Nat.div_add_mod n 4, pow_add, pow_mul, I_pow_four, one_pow, one_mul]
/-- Premisli: 27 = 6 · 4 + 3, i²⁷ = i²⁴ · i³ = 1 · (−i) = −i.
trditev: MAT-SS-2/kompleksna-stevila#i27
besedilo: »Proti jugu. Ker je $27 = 6 \cdot 4 + 3$, šest polnih krogov ničesar ne spremeni, ostanejo trije zasuki. Zato je $i^{27} = i^{24} \cdot i^3 = 1 \cdot (-i) = -i$.« -/
theorem i27 : 27 = 6 * 4 + 3 ∧ I ^ 27 = I ^ 24 * I ^ 3 ∧ I ^ 24 = 1 ∧ I ^ 27 = -I := by
  have h24 : I ^ 24 = 1 := by rw [show 24 = 4 * 6 by norm_num, pow_mul, I_pow_four, one_pow]
  refine ⟨by norm_num, by rw [← pow_add], h24, by rw [show 27 = 24 + 3 by norm_num, pow_add, h24, I_pow_three, one_mul]⟩

/-! ## Razlaga 3–4: seštevanje, odštevanje, množenje -/
/-- Razlaga 3: (a + bi) ± (c + di) = (a ± c) + (b ± d)i.
trditev: MAT-SS-2/kompleksna-stevila#sestevanje
besedilo: »$$(a + bi) \pm (c + di) = (a \pm c) + (b \pm d)\,i$$« -/
theorem sestevanje (a b c d : ℝ) : ((a:ℂ) + b * I) + (c + d * I) = (a + c : ℝ) + (b + d : ℝ) * I ∧
    ((a:ℂ) + b * I) - (c + d * I) = (a - c : ℝ) + (b - d : ℝ) * I := by
  constructor <;> push_cast <;> ring
/-- Razlaga 3: (3 + 4i) + (−1 + 2i) = 2 + 6i.
trditev: MAT-SS-2/kompleksna-stevila#premik-za-premikom
besedilo: »Greš najprej za $3 + 4i$, nato za $-1 + 2i$ ($1$ zahodno in $2$ severno). Končaš v točki $2 + 6i$.« -/
theorem premik_za_premikom : (3 + 4 * I) + (-1 + 2 * I) = (2 + 6 * I : ℂ) := by ring
/-- Razlaga 3 (grafično): z₁ − z₂ = z₁ + (−z₂), −(c + di) = −c − di (zrcaljenje čez izhodišče), |z₁ − z₂| = √((a − c)² +
(b − d)²) je razdalja med točkama.
trditev: MAT-SS-2/kompleksna-stevila#razlika
besedilo: »Razlika je vsota z nasprotnim številom: $z_1 - z_2 = z_1 + (-z_2)$. Število $-z_2$ je zrcalna slika $z_2$ čez izhodišče. Puščica $z_1 - z_2$ je vzporedna daljici od točke $z_2$ do točke $z_1$ in enako dolga, zato je $|z_1 - z_2|$ razdalja med točkama.« -/
theorem razlika (a b c d : ℝ) : ((a:ℂ) + b * I) - (c + d * I) = (a + b * I) + -(c + d * I) ∧
    -((c:ℂ) + d * I) = (-c : ℝ) + (-d : ℝ) * I ∧
    ‖((a:ℂ) + b * I) - (c + d * I)‖ = √((a - c) ^ 2 + (b - d) ^ 2) := by
  refine ⟨by ring, by push_cast; ring, ?_⟩
  rw [(sestevanje a b c d).2, abs_ab]
/-- Razlaga 4: (a + bi)(c + di) = (ac − bd) + (ad + bc)i.
trditev: MAT-SS-2/kompleksna-stevila#mnozenje
besedilo: »$$(a + bi)(c + di) = (ac - bd) + (ad + bc)\,i$$« -/
theorem mnozenje (a b c d : ℝ) : ((a:ℂ) + b * I) * (c + d * I) = (a * c - b * d : ℝ) + (a * d + b * c : ℝ) * I := by
  push_cast; linear_combination (b * d : ℂ) * I_sq
/-- Razlaga 4: i(3 + 4i) = 3i + 4i² = −4 + 3i.
trditev: MAT-SS-2/kompleksna-stevila#i-krat-3-4i
besedilo: »$i(3 + 4i) = 3i + 4i^2 = -4 + 3i$« -/
theorem i_krat_3_4i : I * (3 + 4 * I) = 3 * I + 4 * I ^ 2 ∧ 3 * I + 4 * I ^ 2 = (-4 + 3 * I : ℂ) :=
  ⟨by ring, by rw [I_sq]; ring⟩
/-- Razlaga 2, 4 in simulacija: množenje z i zasuka a + bi v −b + ai (za pravi kot v levo) in ohrani absolutno vrednost.
trditev: MAT-SS-2/kompleksna-stevila#zasuk
besedilo: »$z \cdot w$ je vedno $z$, zasukan za pravi kot v levo, z enako absolutno vrednostjo.« -/
theorem zasuk (a b : ℝ) : I * ((a:ℂ) + b * I) = (-b : ℝ) + a * I ∧ ‖I * ((a:ℂ) + b * I)‖ = ‖(a:ℂ) + b * I‖ := by
  refine ⟨by push_cast; linear_combination (b : ℂ) * I_sq, by rw [norm_mul, norm_I, one_mul]⟩

/-! ## Razlaga 5–7: konjugirano število, absolutna vrednost, deljenje -/
/-- Razlaga 5: z̄ = a − bi.
trditev: MAT-SS-2/kompleksna-stevila#konjugirano
besedilo: »Konjugirano število je $\bar{z} = a - bi$: realni del ostane, imaginarni del spremeni predznak.« -/
theorem konjugirano (a b : ℝ) : conj ((a:ℂ) + b * I) = a - b * I := by simp; ring
/-- Razlaga 5: 3 + 4i → 3 − 4i; conj(3 + 2i) = 3 − 2i, conj(−4i) = 4i, conj 5 = 5.
trditev: MAT-SS-2/kompleksna-stevila#konjugirano-primeri
besedilo: »Spremeni se samo predznak imaginarnega dela: $\overline{3 + 2i} = 3 - 2i$, $\overline{-4i} = 4i$, $\overline{5} = 5$.« -/
theorem konjugirano_primeri : conj (3 + 4 * I : ℂ) = 3 - 4 * I ∧ conj (3 + 2 * I : ℂ) = 3 - 2 * I ∧
    conj (-4 * I : ℂ) = 4 * I ∧ conj (5 : ℂ) = 5 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [map_add, map_mul, map_neg, conj_I, map_ofNat] <;> ring
/-- Razlaga 5: z + z̄ = 2a; z · z̄ = (a + bi)(a − bi) = a² − b²i² = a² + b² (realno, nenegativno).
trditev: MAT-SS-2/kompleksna-stevila#z-krat-konj
besedilo: »Velja $z + \bar{z} = 2a$. Pri produktu se mešana člena $-abi$ in $+abi$ odštejeta: $$z \cdot \bar{z} = (a + bi)(a - bi) = a^2 - b^2 i^2$$ $$z \cdot \bar{z} = a^2 + b^2$$ Produkt števila s konjugiranim je zato vedno realen in nenegativen.« -/
theorem z_krat_konj (a b : ℝ) : ((a:ℂ) + b * I) + (a - b * I) = 2 * a ∧
    ((a:ℂ) + b * I) * (a - b * I) = a ^ 2 - b ^ 2 * I ^ 2 ∧ (a:ℂ) ^ 2 - b ^ 2 * I ^ 2 = (a ^ 2 + b ^ 2 : ℝ) ∧
    0 ≤ a ^ 2 + b ^ 2 :=
  ⟨by ring, by ring, by rw [I_sq]; push_cast; ring, by positivity⟩
/-- Razlaga 6: |3 − 4i| = √(9 + 16) = 5; |−7| = √49 = 7.
trditev: MAT-SS-2/kompleksna-stevila#abs-primeri
besedilo: »Na primer $|3 - 4i| = \sqrt{9 + 16} = 5$. Za realno število se ujema z znano absolutno vrednostjo: $|-7| = \sqrt{49} = 7$.« -/
theorem abs_primeri : ‖(3 - 4 * I : ℂ)‖ = √(9 + 16) ∧ √((9:ℝ) + 16) = 5 ∧ ‖(-7 : ℂ)‖ = √49 ∧ √(49:ℝ) = 7 := by
  have e : (3 - 4 * I : ℂ) = ((3:ℝ):ℂ) + ((-4:ℝ):ℂ) * I := by push_cast; ring
  have e7 : (-7 : ℂ) = ((-7:ℝ):ℂ) + ((0:ℝ):ℂ) * I := by push_cast; ring
  refine ⟨by rw [e, abs_ab]; norm_num, by norm_num, by rw [e7, abs_ab]; norm_num, by norm_num⟩
/-- Razlaga 6: |z| = √(z · z̄) (z · z̄ = a² + b² je realno), |z̄| = |z|, |z₁z₂| = |z₁||z₂|, |z₁/z₂| = |z₁|/|z₂|.
trditev: MAT-SS-2/kompleksna-stevila#abs-lastnosti
besedilo: »Ker je $a^2 + b^2 = z \cdot \bar{z}$, velja tudi $|z| = \sqrt{z \cdot \bar{z}}$. Zrcaljenje razdalje ne spremeni, zato je $|\bar{z}| = |z|$. Velja še $|z_1 \cdot z_2| = |z_1| \cdot |z_2|$ in $\left|\dfrac{z_1}{z_2}\right| = \dfrac{|z_1|}{|z_2|}$.« -/
theorem abs_lastnosti (z w : ℂ) (_hw : w ≠ 0) : z * conj z = (normSq z : ℂ) ∧ ‖z‖ = √(normSq z) ∧
    ‖conj z‖ = ‖z‖ ∧ ‖z * w‖ = ‖z‖ * ‖w‖ ∧ ‖z / w‖ = ‖z‖ / ‖w‖ :=
  ⟨mul_conj z, norm_def z, norm_conj z, norm_mul z w, norm_div z w⟩
/-- Predpostavke trditve `abs_lastnosti` se dajo izpolniti. -/
example : (1 : ℂ) ≠ 0 := one_ne_zero
/-- Predpostavke trditve `abs_lastnosti` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℂ) ≠ 0 := one_ne_zero
  abs_lastnosti (_hw := w)
/-- Premisli: |3 + 4i| = 5, |3| + |4i| = 3 + 4 = 7, zato |3 + 4i| ≠ |3| + |4i|.
trditev: MAT-SS-2/kompleksna-stevila#premisli-abs
besedilo: »$|3| + |4i| = 3 + 4 = 7$, $|3 + 4i| = 5$.« -/
theorem premisli_abs : ‖(3 + 4 * I : ℂ)‖ = 5 ∧ ‖(3 : ℂ)‖ + ‖(4 * I : ℂ)‖ = 7 ∧
    ‖(3 + 4 * I : ℂ)‖ ≠ ‖(3 : ℂ)‖ + ‖(4 * I : ℂ)‖ := by
  have h5 : ‖(3 + 4 * I : ℂ)‖ = 5 := by
    rw [show (3 + 4 * I : ℂ) = ((3:ℝ):ℂ) + ((4:ℝ):ℂ) * I by push_cast; ring, abs_ab]; norm_num
  have h7 : ‖(3 : ℂ)‖ + ‖(4 * I : ℂ)‖ = 7 := by
    rw [norm_mul, norm_I]; norm_num
  exact ⟨h5, h7, by rw [h5, h7]; norm_num⟩
/-- Razlaga 7: (a + bi)/(c + di) = (a + bi)(c − di)/(c² + d²) za c + di ≠ 0.
trditev: MAT-SS-2/kompleksna-stevila#deljenje
besedilo: »$$\frac{a + bi}{c + di} = \frac{(a + bi)(c - di)}{c^2 + d^2}$$« -/
theorem deljenje (a b c d : ℝ) (h : (c:ℂ) + d * I ≠ 0) :
    ((a:ℂ) + b * I) / (c + d * I) = (a + b * I) * (c - d * I) / (c ^ 2 + d ^ 2) := by
  have hcd : (c:ℂ) ^ 2 + d ^ 2 = (c + d * I) * (c - d * I) := by linear_combination (d ^ 2 : ℂ) * I_sq
  have hne : (c:ℂ) ^ 2 + d ^ 2 ≠ 0 := by
    rw [hcd]; refine mul_ne_zero h ?_
    intro h0; apply h
    have h1 := congrArg Complex.re h0; have h2 := congrArg Complex.im h0
    simp at h1 h2; apply Complex.ext <;> simp [h1, h2]
  rw [div_eq_div_iff h hne, hcd]; ring
/-- Predpostavke trditve `deljenje` se dajo izpolniti. -/
example : ((1:ℝ):ℂ) + ((2:ℝ):ℂ) * I ≠ 0 := by
  intro h; have := congrArg Complex.re h; simp at this
/-- Predpostavke trditve `deljenje` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : ((1:ℝ):ℂ) + ((2:ℝ):ℂ) * I ≠ 0 := by
    intro h; have := congrArg Complex.re h; simp at this
  deljenje (h := w)
/-- Razlaga 7 (obratna vrednost): 1/(a + bi) = (a − bi)/(a² + b²) za z ≠ 0.
trditev: MAT-SS-2/kompleksna-stevila#obratna
besedilo: »$$\frac{1}{a + bi} = \frac{a - bi}{a^2 + b^2}$$« -/
theorem obratna (a b : ℝ) (h : (a:ℂ) + b * I ≠ 0) : 1 / ((a:ℂ) + b * I) = (a - b * I) / (a ^ 2 + b ^ 2) := by
  rw [show (1:ℂ) = (1:ℝ) + (0:ℝ) * I by simp, deljenje 1 0 a b h]; push_cast; ring
/-- Predpostavke trditve `obratna` se dajo izpolniti. -/
example : ((3:ℝ):ℂ) + ((4:ℝ):ℂ) * I ≠ 0 := by
  intro h; have := congrArg Complex.re h; simp at this
/-- Predpostavke trditve `obratna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : ((3:ℝ):ℂ) + ((4:ℝ):ℂ) * I ≠ 0 := by
    intro h; have := congrArg Complex.re h; simp at this
  obratna (h := w)
/-- Razlaga 7: 1/(3 + 4i) = (3 − 4i)/25 = 3/25 − 4/25 i; preizkus (3 + 4i)(3 − 4i) = 9 + 16 = 25; 1/i = −i (i · (−i) = −i²
= 1); 1/(3 + 4i) ≠ 1/3 + 1/4 i.
trditev: MAT-SS-2/kompleksna-stevila#obratna-primeri
besedilo: »Na primer $\dfrac{1}{3 + 4i} = \dfrac{3 - 4i}{25} = \dfrac{3}{25} - \dfrac{4}{25}\,i$. Preizkus: $(3 + 4i)(3 - 4i) = 9 + 16 = 25$, deljeno s $25$ je $1$. Posebej je $\dfrac{1}{i} = -i$, saj je $i \cdot (-i) = -i^2 = 1$. Pozor: $\dfrac{1}{3 + 4i}$ ni $\dfrac{1}{3} + \dfrac{1}{4}\,i$« -/
theorem obratna_primeri : 1 / (3 + 4 * I : ℂ) = (3 - 4 * I) / 25 ∧ (3 - 4 * I : ℂ) / 25 = 3 / 25 - 4 / 25 * I ∧
    (3 + 4 * I : ℂ) * (3 - 4 * I) = 9 + 16 ∧ (1 : ℂ) / I = -I ∧ I * -I = -I ^ 2 ∧ -I ^ 2 = 1 ∧
    1 / (3 + 4 * I : ℂ) ≠ 1 / 3 + 1 / 4 * I := by
  have hne : (3 + 4 * I : ℂ) ≠ 0 := by intro h; have := congrArg Complex.re h; simp at this
  have e : 1 / (3 + 4 * I : ℂ) = (3 - 4 * I) / 25 := by
    rw [div_eq_div_iff hne (by norm_num)]; linear_combination (16 : ℂ) * I_sq
  refine ⟨e, by ring, by linear_combination (-16 : ℂ) * I_sq, by rw [one_div, inv_I], by ring, by rw [I_sq]; ring, ?_⟩
  rw [e]; intro h; have := congrArg Complex.re h; simp at this; norm_num at this
/-- Pomožna trditev: kompleksni števili sta različni natanko tedaj, ko se razlikujeta realna ali imaginarna dela.
pomozno -/
theorem razlicni (z w : ℂ) : z ≠ w ↔ z.re ≠ w.re ∨ z.im ≠ w.im := by
  rw [ne_eq, Complex.ext_iff, not_and_or]
/-- Pomožna trditev: |z| = √((Re z)² + (Im z)²).
pomozno -/
theorem norma (z : ℂ) : ‖z‖ = √(z.re ^ 2 + z.im ^ 2) := by
  rw [Complex.norm_def, normSq_apply, sq, sq]
/-- Razlaga 1: bi z b ≠ 0 ima realni del 0, ni 0 in ni realno število; tak je na primer 3i.
trditev: MAT-SS-2/kompleksna-stevila#cisto-imaginarno
besedilo: »Pri $a = 0$ in $b \ne 0$ je $z = bi$ **čisto imaginarno** število, na primer $3i$.« -/
theorem cisto_imaginarno (b : ℝ) (hb : b ≠ 0) : ((0:ℝ):ℂ) + b * I = b * I ∧ (b * I : ℂ).re = 0 ∧ (b * I : ℂ).im = b ∧
    (∀ r : ℝ, (b * I : ℂ) ≠ r) ∧ ((3 * I : ℂ).re = 0 ∧ (3 * I : ℂ).im = 3) := by
  refine ⟨by simp, by simp, by simp, fun r h => hb ?_, by simp⟩
  simpa using congrArg Complex.im h
example := cisto_imaginarno (b := 3) (hb := by norm_num)
/-- Razlaga 2: i² = −1; enačbi z² = −1 v ℂ zadoščata natanko števili i in −i, v ℝ pa nobeno.
trditev: MAT-SS-2/kompleksna-stevila#i-na-kvadrat
besedilo: »$$i^2 = -1$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem i_na_kvadrat : I ^ 2 = -1 ∧ (∀ z : ℂ, z ^ 2 = -1 ↔ z = I ∨ z = -I) ∧ ∀ r : ℝ, r ^ 2 ≠ -1 :=
  ⟨I_sq, fun z => by rw [← I_sq, sq_eq_sq_iff_eq_or_eq_neg], fun r h => i_ni_realno.2 ⟨r, h⟩⟩
/-- Razlaga 2 (zasuk kot geometrijska slika): za z ≠ 0 je w = i · z natanko tedaj, ko je usmerjeni kot od z do w enak +π/2
(pravi kot v levo) in |w| = |z|.
pomozno -/
theorem zasuk_natanko (z w : ℂ) (hz : z ≠ 0) :
    w = I * z ↔ Complex.orientation.oangle z w = ((Real.pi / 2 : ℝ) : Real.Angle) ∧ ‖w‖ = ‖z‖ := by
  have hp : 0 < ‖z‖ ^ 2 := by positivity
  have hc : conj z * z = ((‖z‖ ^ 2 : ℝ) : ℂ) := by rw [mul_comm, mul_conj, normSq_eq_norm_sq]
  have ha : arg (((‖z‖ ^ 2 : ℝ) : ℂ) * I) = Real.pi / 2 := by rw [arg_real_mul _ hp, arg_I]
  rw [Complex.oangle]
  constructor
  · rintro rfl
    refine ⟨?_, by rw [norm_mul, norm_I, one_mul]⟩
    rw [show conj z * (I * z) = conj z * z * I by ring, hc, ha]
  · rintro ⟨h1, h2⟩
    rw [arg_coe_angle_eq_iff_eq_toReal, Real.Angle.toReal_pi_div_two] at h1
    have h3 : conj z * w = conj z * (I * z) := by
      rw [show conj z * (I * z) = conj z * z * I by ring, hc]
      refine Complex.ext_norm_arg ?_ (by rw [h1, ha])
      rw [norm_mul, norm_conj, h2, norm_mul, norm_I, mul_one, Complex.norm_real, Real.norm_of_nonneg hp.le, sq]
    exact mul_left_cancel₀ ((map_ne_zero _).mpr hz) h3
example := zasuk_natanko (z := 1) (w := I) (hz := one_ne_zero)
/-- Razlaga 2: zasuk za pravi kot v levo pripelje 1 v 1 · i = i, še en zasuk pa i v i · i = −1.
trditev: MAT-SS-2/kompleksna-stevila#zasuk-v-levo
besedilo: »Dogovorimo se, da tak zasuk zapišemo kot množenje s številom $i$: $1 \cdot i = i$. Še en zasuk v levo te obrne proti zahodu, k točki $-1$. Dva zasuka sta $i \cdot i$, rezultat pa je $-1$« -/
theorem zasuk_v_levo : (1:ℂ) * I = I ∧ I * I = -1 ∧
    (∀ w : ℂ, w = 1 * I ↔ Complex.orientation.oangle 1 w = ((Real.pi / 2 : ℝ) : Real.Angle) ∧ ‖w‖ = ‖(1:ℂ)‖) ∧
    (∀ w : ℂ, w = I * I ↔ Complex.orientation.oangle I w = ((Real.pi / 2 : ℝ) : Real.Angle) ∧ ‖w‖ = ‖I‖) :=
  ⟨one_mul I, I_mul_I, fun w => by rw [mul_comm, zasuk_natanko 1 w one_ne_zero], fun w => zasuk_natanko I w I_ne_zero⟩
/-- Razlaga 5: z̄ ima isti realni del in nasprotni imaginarni del; razpolovišče točk z in z̄ leži na realni osi in vsaka
točka realne osi je od obeh enako oddaljena – z̄ je zrcalna slika z čez realno os.
pomozno -/
theorem zrcalna (z : ℂ) : (conj z).re = z.re ∧ (conj z).im = -z.im ∧ ((z + conj z) / 2).im = 0 ∧
    ∀ r : ℝ, ‖conj z - r‖ = ‖z - r‖ := by
  refine ⟨by simp, by simp, by simp [add_conj], fun r => ?_⟩
  rw [show conj z - r = conj (z - r) by simp, norm_conj]
/-- Pomožna trditev: (a + bi) · conj(a + bi) = a² + b² kot realno število.
pomozno -/
theorem ustno1_produkt (a b : ℝ) : ((a:ℂ) + b * I) * conj ((a:ℂ) + b * I) = ((a ^ 2 + b ^ 2 : ℝ) : ℂ) := by
  rw [mul_conj, normSq_add_mul_I]
/-- Razlaga 5: konjugirano število števila a + bi je a − bi.
trditev: MAT-SS-2/kompleksna-stevila#konj-obrazec
besedilo: »$$\bar{z} = a - bi$$« -/
theorem konj_obrazec (a b : ℝ) : conj ((a:ℂ) + b * I) = a - b * I ∧ (conj ((a:ℂ) + b * I)).re = a ∧
    (conj ((a:ℂ) + b * I)).im = -b := ⟨konjugirano a b, by simp, by simp⟩
/-- Razlaga 5: z · z̄ = (a + bi)(a − bi) = a² − b²i².
trditev: MAT-SS-2/kompleksna-stevila#z-konj-razvoj
besedilo: »$$z \cdot \bar{z} = (a + bi)(a - bi) = a^2 - b^2 i^2$$« -/
theorem z_konj_razvoj (a b : ℝ) : ((a:ℂ) + b * I) * conj ((a:ℂ) + b * I) = (a + b * I) * (a - b * I) ∧
    ((a:ℂ) + b * I) * (a - b * I) = a ^ 2 - b ^ 2 * I ^ 2 := ⟨by rw [konjugirano], by ring⟩
/-- Razlaga 5 in Povzetek: z · z̄ = a² + b².
trditev: MAT-SS-2/kompleksna-stevila#z-konj-vrednost
besedilo: »$$z \cdot \bar{z} = a^2 + b^2$$« -/
theorem z_konj_vrednost (a b : ℝ) : ((a:ℂ) + b * I) * conj ((a:ℂ) + b * I) = a ^ 2 + b ^ 2 := by
  rw [(ustno1_produkt a b)]; push_cast; ring
/-- Razlaga 7: (c + di)(c − di) = c² + d² je realno in pozitivno, zato je količnik (ac + bd)/(c² + d²) + (bc − ad)/(c² +
d²) · i.
trditev: MAT-SS-2/kompleksna-stevila#deljenje-postopek
besedilo: »Ulomek razširimo s številom, konjugiranim **imenovalcu**. Imenovalec postane realen, $c^2 + d^2$, nato ulomek razdelimo na realni in imaginarni del (za $c + di \ne 0$)« -/
theorem deljenje_postopek (a b c d : ℝ) (h : (c:ℂ) + d * I ≠ 0) :
    ((c:ℂ) + d * I) * conj ((c:ℂ) + d * I) = ((c ^ 2 + d ^ 2 : ℝ) : ℂ) ∧ 0 < c ^ 2 + d ^ 2 ∧
    ((a:ℂ) + b * I) / (c + d * I) = (a + b * I) * conj ((c:ℂ) + d * I) / ((c + d * I) * conj ((c:ℂ) + d * I)) ∧
    ((a:ℂ) + b * I) / (c + d * I) = ((a * c + b * d) / (c ^ 2 + d ^ 2) : ℝ) + ((b * c - a * d) / (c ^ 2 + d ^ 2) : ℝ) * I := by
  refine ⟨ustno1_produkt c d, ?_, (mul_div_mul_right _ _ ((map_ne_zero _).mpr h)).symm, ?_⟩
  · have := normSq_pos.mpr h
    rw [normSq_add_mul_I] at this; exact this
  · rw [deljenje a b c d h]; push_cast; linear_combination (-(b * d : ℂ) / (c ^ 2 + d ^ 2)) * I_sq
example := deljenje_postopek (a := 1) (b := 8) (c := 3) (d := 4) (h := (razlicni _ _).mpr (Or.inl (by simp)))
/-- Razlaga 7: za z ≠ 0 je 1/z edino število, ki v produktu z z da 1; razširimo z z̄, imenovalec je z · z̄ = a² + b².
trditev: MAT-SS-2/kompleksna-stevila#obratna-opis
besedilo: »**Obratna vrednost.** Obratna vrednost števila $z \ne 0$ je število, ki da v produktu z $z$ število $1$. Označimo jo z $\dfrac{1}{z}$, torej $z \cdot \dfrac{1}{z} = 1$. Izračunamo jo kot vsak količnik: razširimo s $\bar{z}$ in imenovalec postane $z \cdot \bar{z} = a^2 + b^2$:« -/
theorem obratna_opis (a b : ℝ) (h : (a:ℂ) + b * I ≠ 0) : ((a:ℂ) + b * I) * (1 / (a + b * I)) = 1 ∧
    (∀ w : ℂ, ((a:ℂ) + b * I) * w = 1 ↔ w = 1 / (a + b * I)) ∧
    1 / ((a:ℂ) + b * I) = conj ((a:ℂ) + b * I) / ((a + b * I) * conj ((a:ℂ) + b * I)) ∧
    ((a:ℂ) + b * I) * conj ((a:ℂ) + b * I) = a ^ 2 + b ^ 2 := by
  refine ⟨mul_one_div_cancel h, fun w => ?_, ?_, z_konj_vrednost a b⟩
  · rw [eq_div_iff h, mul_comm]
  · rw [← mul_div_mul_right (1:ℂ) _ ((map_ne_zero (starRingEnd ℂ)).mpr h), one_mul]
example := obratna_opis (a := 3) (b := 4) (h := (razlicni _ _).mpr (Or.inl (by simp)))

/-! ## Razlaga 8: kvadratne enačbe -/
/-- Razlaga 8: če x² + px + q = 0 z realnima p, q nima realnih rešitev in je x₁ rešitev v ℂ, je druga rešitev x̄₁ ≠ x₁,
drugih ni, x₁ + x̄₁ = −p in x₁ · x̄₁ = q sta realna.
trditev: MAT-SS-2/kompleksna-stevila#konj-par
besedilo: »Tako je pri vsaki kvadratni enačbi z realnimi koeficienti, ki nima realnih rešitev. Vsota in produkt konjugiranih števil sta realna« -/
theorem konj_par (p q : ℝ) (x₁ : ℂ) (h : x₁ ^ 2 + p * x₁ + q = 0) (hr : ∀ r : ℝ, r ^ 2 + p * r + q ≠ 0) : conj x₁ ≠ x₁ ∧
    x₁ + conj x₁ = -p ∧ x₁ * conj x₁ = q ∧ ∀ x : ℂ, x ^ 2 + p * x + q = 0 ↔ x = x₁ ∨ x = conj x₁ := by
  have hn : x₁.im ≠ 0 := fun h0 => hr x₁.re (by
    have e : x₁ = (x₁.re : ℂ) := Complex.ext (by simp) (by simpa using h0)
    rw [e] at h; exact_mod_cast h)
  have hc : conj x₁ ^ 2 + p * conj x₁ + q = 0 := by simpa using congrArg conj h
  have hne : conj x₁ ≠ x₁ := fun h0 => hn (conj_eq_iff_im.mp h0)
  have hp : x₁ + conj x₁ = -p := by
    have : (x₁ - conj x₁) * (x₁ + conj x₁ + p) = 0 := by linear_combination h - hc
    rcases mul_eq_zero.mp this with h0 | h0
    · exact absurd (sub_eq_zero.mp h0).symm hne
    · linear_combination h0
  have hq : x₁ * conj x₁ = q := by linear_combination x₁ * hp - h
  refine ⟨hne, hp, hq, fun x => ?_⟩
  rw [show x ^ 2 + p * x + q = (x - x₁) * (x - conj x₁) by linear_combination x * hp - hq, mul_eq_zero, sub_eq_zero,
    sub_eq_zero]
example := konj_par (p := 0) (q := 1) (x₁ := I) (h := by simp) (hr := fun r => by nlinarith [sq_nonneg r])
/-- Razlaga 8: x² = −9 ima v C rešitvi ±3i, (3i)² = (−3i)² = 9i² = −9.
trditev: MAT-SS-2/kompleksna-stevila#x2-minus9
besedilo: »Enačba $x^2 = -9$ v realnih številih nima rešitve, v kompleksnih ima dve: $x_{1,2} = \pm 3i$, saj je $(3i)^2 = (-3i)^2 = 9i^2 = -9$.« -/
theorem x2_minus9 (x : ℂ) : (x ^ 2 = -9 ↔ x = 3 * I ∨ x = -(3 * I)) ∧ (3 * I) ^ 2 = 9 * I ^ 2 ∧
    (-(3 * I)) ^ 2 = 9 * I ^ 2 ∧ 9 * I ^ 2 = -9 := by
  have h9 : (3 * I) ^ 2 = (-9 : ℂ) := by rw [mul_pow, I_sq]; norm_num
  refine ⟨by rw [← h9, sq_eq_sq_iff_eq_or_eq_neg], by ring, by ring, by rw [I_sq]; ring⟩
/-- Razlaga 8: (x − 3)² = x² − 6x + 9, x² − 6x + 13 = (x − 3)² + 4; enačba je (x − 3)² = −4, rešitvi 3 ± 2i.
trditev: MAT-SS-2/kompleksna-stevila#kvadratna-primer
besedilo: »Ker je $(x - 3)^2 = x^2 - 6x + 9$, enačbo $x^2 - 6x + 13 = 0$ zapišemo kot $(x - 3)^2 + 4 = 0$, torej $(x - 3)^2 = -4$. Od tod je $x - 3 = 2i$ ali $x - 3 = -2i$.« -/
theorem kvadratna_primer (x : ℂ) : (x - 3) ^ 2 = x ^ 2 - 6 * x + 9 ∧ x ^ 2 - 6 * x + 13 = (x - 3) ^ 2 + 4 ∧
    (x ^ 2 - 6 * x + 13 = 0 ↔ (x - 3) ^ 2 = -4) ∧ (x ^ 2 - 6 * x + 13 = 0 ↔ x - 3 = 2 * I ∨ x - 3 = -(2 * I)) ∧
    (x ^ 2 - 6 * x + 13 = 0 ↔ x = 3 + 2 * I ∨ x = 3 - 2 * I) := by
  have h4 : (2 * I) ^ 2 = (-4 : ℂ) := by rw [mul_pow, I_sq]; norm_num
  have e1 : x ^ 2 - 6 * x + 13 = 0 ↔ (x - 3) ^ 2 = -4 :=
    ⟨fun h => by linear_combination h, fun h => by linear_combination h⟩
  have e2 : x ^ 2 - 6 * x + 13 = 0 ↔ x - 3 = 2 * I ∨ x - 3 = -(2 * I) := by
    rw [e1, ← h4, sq_eq_sq_iff_eq_or_eq_neg]
  refine ⟨by ring, by ring, e1, e2, ?_⟩
  rw [e2]; constructor <;> rintro (h | h)
  · left; linear_combination h
  · right; linear_combination h
  · left; linear_combination h
  · right; linear_combination h
/-- Razlaga 8: rešitvi sta konjugirani; (3 + 2i) + (3 − 2i) = 6, (3 + 2i)(3 − 2i) = 9 + 4 = 13, (x − 3 − 2i)(x − 3 + 2i) =
x² − 6x + 13.
trditev: MAT-SS-2/kompleksna-stevila#konjugirani-resitvi
besedilo: »Vsota in produkt konjugiranih števil sta realna: $(3 + 2i) + (3 - 2i) = 6$ in $(3 + 2i)(3 - 2i) = 9 + 4 = 13$. Zato ima produkt $(x - 3 - 2i)(x - 3 + 2i) = x^2 - 6x + 13$ realne koeficiente.« -/
theorem konjugirani_resitvi (x : ℂ) : conj (3 + 2 * I : ℂ) = 3 - 2 * I ∧ (3 + 2 * I) + (3 - 2 * I : ℂ) = 6 ∧
    (3 + 2 * I : ℂ) * (3 - 2 * I) = 9 + 4 ∧ (9 + 4 : ℂ) = 13 ∧
    (x - 3 - 2 * I) * (x - 3 + 2 * I) = x ^ 2 - 6 * x + 13 := by
  refine ⟨?_, by ring, by linear_combination (-4 : ℂ) * I_sq, by norm_num, by linear_combination (-4 : ℂ) * I_sq⟩
  simp [map_add, map_mul, conj_I, map_ofNat]; ring
/-- Razlaga 8, Povzetek in Ustno vprašanje 3: kvadratna enačba x² + px + q = 0 z realnima p, q in p² − 4q < 0 ima v C
natanko dve rešitvi (−p ± i√(4q − p²))/2, ki sta konjugirani.
trditev: MAT-SS-2/kompleksna-stevila#kvadratna-splosno
besedilo: »Kvadratna enačba z realnimi koeficienti in negativno diskriminanto ima vedno dve konjugirani kompleksni rešitvi.« -/
theorem kvadratna_splosno (p q : ℝ) (hD : p ^ 2 - 4 * q < 0) (x : ℂ) :
    (x ^ 2 + p * x + q = 0 ↔ x = (-p + √(4 * q - p ^ 2) * I) / 2 ∨ x = (-p - √(4 * q - p ^ 2) * I) / 2) ∧
    conj ((-p + √(4 * q - p ^ 2) * I) / 2 : ℂ) = (-p - √(4 * q - p ^ 2) * I) / 2 := by
  set s := √(4 * q - p ^ 2) with hs
  have hs2 : (s:ℂ) ^ 2 = 4 * q - p ^ 2 := by
    have : s ^ 2 = 4 * q - p ^ 2 := Real.sq_sqrt (by linarith)
    exact_mod_cast this
  have fac : x ^ 2 + p * x + q = (x - (-p + s * I) / 2) * (x - (-p - s * I) / 2) := by
    linear_combination (-1/4 : ℂ) * hs2 + ((s:ℂ) ^ 2 / 4) * I_sq
  refine ⟨by rw [fac, mul_eq_zero, sub_eq_zero, sub_eq_zero], ?_⟩
  simp [map_div₀, map_add, map_mul, conj_I, Complex.conj_ofReal, map_ofNat]; ring
/-- Predpostavke trditve `kvadratna_splosno` se dajo izpolniti. -/
example : (0:ℝ) ^ 2 - 4 * 1 < 0 := by norm_num
/-- Predpostavke trditve `kvadratna_splosno` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ^ 2 - 4 * 1 < 0 := by norm_num
  kvadratna_splosno (hD := w)
/-- Razlaga 8 in Povzetek (splošno, a ≠ 0): kvadratna enačba ax² + bx + c = 0 z realnimi koeficienti in D = b² − 4ac < 0
ima v C natanko dve rešitvi (−b ± i√(4ac − b²))/(2a), ki sta konjugirani.
trditev: MAT-SS-2/kompleksna-stevila#kvadratna-splosno-a
besedilo: »Kvadratna enačba z realnimi koeficienti brez realnih rešitev ima dve konjugirani kompleksni rešitvi.« -/
theorem kvadratna_splosno_a (a b c : ℝ) (ha : a ≠ 0) (hD : b ^ 2 - 4 * a * c < 0) (x : ℂ) :
    (a * x ^ 2 + b * x + c = 0 ↔
      x = (-b + √(4 * a * c - b ^ 2) * I) / (2 * a) ∨ x = (-b - √(4 * a * c - b ^ 2) * I) / (2 * a)) ∧
    conj ((-b + √(4 * a * c - b ^ 2) * I) / (2 * a) : ℂ) = (-b - √(4 * a * c - b ^ 2) * I) / (2 * a) := by
  set s := √(4 * a * c - b ^ 2) with hs
  have hs2 : (s:ℂ) ^ 2 = 4 * a * c - b ^ 2 := by
    have : s ^ 2 = 4 * a * c - b ^ 2 := Real.sq_sqrt (by linarith)
    exact_mod_cast this
  have ha' : (a:ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ha
  have hd : discrim (a:ℂ) b c = (s * I) * (s * I) := by
    rw [discrim]; linear_combination (1 : ℂ) * hs2 + (-(s:ℂ) ^ 2) * I_sq
  refine ⟨by rw [sq]; exact quadratic_eq_zero_iff ha' hd x, ?_⟩
  simp [map_div₀, map_add, map_mul, conj_I, Complex.conj_ofReal, map_ofNat]; ring
/-- Predpostavke trditve `kvadratna_splosno_a` se dajo izpolniti. -/
example : (1:ℝ) ≠ 0 ∧ (0:ℝ) ^ 2 - 4 * 1 * 1 < 0 := by norm_num
/-- Predpostavke trditve `kvadratna_splosno_a` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1:ℝ) ≠ 0 ∧ (0:ℝ) ^ 2 - 4 * 1 * 1 < 0 := by norm_num
  kvadratna_splosno_a (ha := w.1) (hD := w.2)
/-- Ustno vprašanje 3: v C ima vsaka kvadratna enačba az² + bz + c = 0 z a ≠ 0 rešitev (tudi s kompleksnimi koeficienti),
ker je v C vsako število kvadrat (diskriminanta ima koren).
trditev: MAT-SS-2/kompleksna-stevila#vsaka-kvadratna
besedilo: »Vpeljemo imaginarno enoto $i$ z lastnostjo $i^2 = -1$ in kompleksna števila $a + bi$, v katerih ima vsaka kvadratna enačba rešitev.« -/
theorem vsaka_kvadratna (a b c : ℂ) (ha : a ≠ 0) : ∃ x : ℂ, a * x ^ 2 + b * x + c = 0 := by
  obtain ⟨x, hx⟩ := exists_quadratic_eq_zero ha (IsAlgClosed.isSquare (discrim a b c))
  exact ⟨x, by rw [sq]; exact hx⟩
/-- Predpostavke trditve `vsaka_kvadratna` se dajo izpolniti. -/
example : (1 : ℂ) ≠ 0 := one_ne_zero
/-- Predpostavke trditve `vsaka_kvadratna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℂ) ≠ 0 := one_ne_zero
  vsaka_kvadratna (ha := w)
/-- Razlaga 8: kvadratna enačba ax² + bx + c = 0 z realnimi koeficienti (a ≠ 0) nima realne rešitve natanko tedaj, ko je D
= b² − 4ac < 0 (posebej x² + px + q: natanko tedaj, ko je p² − 4q < 0).
pomozno -/
theorem brez_realne (a b c : ℝ) (ha : a ≠ 0) : (¬ ∃ x : ℝ, a * x ^ 2 + b * x + c = 0) ↔ b ^ 2 - 4 * a * c < 0 := by
  constructor
  · intro h
    by_contra hD
    replace hD := not_lt.mp hD
    have hd : discrim a b c = √(discrim a b c) * √(discrim a b c) := by
      rw [Real.mul_self_sqrt (by rw [discrim]; linarith)]
    obtain ⟨x, hx⟩ := exists_quadratic_eq_zero ha ⟨_, hd⟩
    exact h ⟨x, by rw [sq]; exact hx⟩
  · rintro hD ⟨x, hx⟩
    have := discrim_eq_sq_of_quadratic_eq_zero (show a * (x * x) + b * x + c = 0 by rw [← sq]; exact hx)
    rw [discrim] at this; nlinarith [sq_nonneg (2 * a * x + b)]
/-- Predpostavke trditve `brez_realne` se dajo izpolniti. -/
example : (1:ℝ) ≠ 0 := one_ne_zero
/-- Predpostavke trditve `brez_realne` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1:ℝ) ≠ 0 := one_ne_zero
  brez_realne (ha := w)
/-- Razlaga 8: x² + px + q = 0 nima realne rešitve natanko tedaj, ko je p² − 4q < 0.
pomozno -/
theorem brez_realne_pq (p q : ℝ) : (¬ ∃ x : ℝ, x ^ 2 + p * x + q = 0) ↔ p ^ 2 - 4 * q < 0 := by
  have := brez_realne 1 p q one_ne_zero; simp only [one_mul, mul_one] at this; exact this

/-! ## Rešeni primeri -/
/-- Primer 1: z₁ + z₂ = (3 + 1) + (2 − 4)i = 4 − 2i; z₁ − z₂ = (3 − 1) + (2 + 4)i = 2 + 6i; z₁z₂ = 3 − 12i + 2i − 8i² = 3
− 10i + 8 = 11 − 10i; grafično −z₂ = −1 + 4i in z₁ + (−z₂) = 2 + 6i.
trditev: MAT-SS-2/kompleksna-stevila#primer1
besedilo: »Odgovor: $z_1 + z_2 = 4 - 2i$, $z_1 - z_2 = 2 + 6i$ in $z_1 \cdot z_2 = 11 - 10i$.« -/
theorem primer1 :
    (3 + 2 * I) + (1 - 4 * I) = ((3 + 1) + (2 - 4) * I : ℂ) ∧ ((3 + 1) + (2 - 4) * I : ℂ) = 4 - 2 * I ∧
    (3 + 2 * I) - (1 - 4 * I) = ((3 - 1) + (2 + 4) * I : ℂ) ∧ ((3 - 1) + (2 + 4) * I : ℂ) = 2 + 6 * I ∧
    (3 + 2 * I) * (1 - 4 * I) = (3 - 12 * I + 2 * I - 8 * I ^ 2 : ℂ) ∧
    (3 - 12 * I + 2 * I - 8 * I ^ 2 : ℂ) = 3 - 10 * I + 8 ∧ (3 - 10 * I + 8 : ℂ) = 11 - 10 * I ∧
    -(1 - 4 * I : ℂ) = -1 + 4 * I ∧ (3 + 2 * I) + (-1 + 4 * I) = (2 + 6 * I : ℂ) :=
  ⟨by ring, by ring, by ring, by ring, by ring, by rw [I_sq]; ring, by ring, by ring, by ring⟩
/-- Primer 2: imenovalec (2 + i)(2 − i) = 2² + 1² = 5; števec (1 + 8i)(2 − i) = 2 − i + 16i − 8i² = 2 + 15i + 8 = 10 +
15i; w = (10 + 15i)/5 = 2 + 3i; preverjanje (2 + 3i)(2 + i) = 4 + 2i + 6i + 3i² = 1 + 8i.
trditev: MAT-SS-2/kompleksna-stevila#primer2
besedilo: »Količnik: $w = \dfrac{10 + 15i}{5} = 2 + 3i$.« -/
theorem primer2 :
    (2 + I) * (2 - I) = (2 ^ 2 + 1 ^ 2 : ℂ) ∧ (2 ^ 2 + 1 ^ 2 : ℂ) = 5 ∧
    (1 + 8 * I) * (2 - I) = (2 - I + 16 * I - 8 * I ^ 2 : ℂ) ∧ (2 - I + 16 * I - 8 * I ^ 2 : ℂ) = 2 + 15 * I + 8 ∧
    (2 + 15 * I + 8 : ℂ) = 10 + 15 * I ∧ (1 + 8 * I) / (2 + I) = ((10 + 15 * I) / 5 : ℂ) ∧
    ((10 + 15 * I) / 5 : ℂ) = 2 + 3 * I ∧
    (2 + 3 * I) * (2 + I) = (4 + 2 * I + 6 * I + 3 * I ^ 2 : ℂ) ∧ (4 + 2 * I + 6 * I + 3 * I ^ 2 : ℂ) = 1 + 8 * I := by
  have hne : (2 + I : ℂ) ≠ 0 := by intro h; have := congrArg Complex.re h; simp at this
  refine ⟨by linear_combination (-1 : ℂ) * I_sq, by norm_num, by ring, by rw [I_sq]; ring, by ring, ?_, by ring,
    by ring, by rw [I_sq]; ring⟩
  rw [div_eq_div_iff hne (by norm_num)]; linear_combination (-15 : ℂ) * I_sq
/-- Primer 2: |w| = √(2² + 3²) = √13 ≈ 3,61; drugače |1 + 8i|/|2 + i| = √65/√5 = √13.
trditev: MAT-SS-2/kompleksna-stevila#primer2-abs
besedilo: »Absolutna vrednost: $|w| = \sqrt{2^2 + 3^2} = \sqrt{13} \approx 3{,}61$. Drugače: $\dfrac{|1 + 8i|}{|2 + i|} = \dfrac{\sqrt{65}}{\sqrt{5}} = \sqrt{13}$.« -/
theorem primer2_abs : ‖(2 + 3 * I : ℂ)‖ = √(2 ^ 2 + 3 ^ 2) ∧ √((2:ℝ) ^ 2 + 3 ^ 2) = √13 ∧
    3.605 < √(13:ℝ) ∧ √(13:ℝ) < 3.615 ∧ ‖(1 + 8 * I : ℂ)‖ / ‖(2 + I : ℂ)‖ = √65 / √5 ∧ √(65:ℝ) / √5 = √13 := by
  have e1 : (2 + 3 * I : ℂ) = ((2:ℝ):ℂ) + ((3:ℝ):ℂ) * I := by push_cast; ring
  have e2 : (1 + 8 * I : ℂ) = ((1:ℝ):ℂ) + ((8:ℝ):ℂ) * I := by push_cast; ring
  have e3 : (2 + I : ℂ) = ((2:ℝ):ℂ) + ((1:ℝ):ℂ) * I := by push_cast; ring
  refine ⟨by rw [e1, abs_ab], by norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num), by rw [e2, e3, abs_ab, abs_ab]; norm_num, ?_⟩
  rw [← Real.sqrt_div' _ (by norm_num)]; norm_num
/-- Primer 3: z₂ = i(3 + 4i) = 3i + 4i² = −4 + 3i; z = (3 + 4i) + (−4 + 3i) = −1 + 7i; |z| = √((−1)² + 7²) = √50 ≈ 7,07;
vsak premik je dolg |3 + 4i| = √(9 + 16) = 5, pot 5 + 5 = 10 km > √50.
trditev: MAT-SS-2/kompleksna-stevila#primer3
besedilo: »Odgovor: zaklad je $1\,\text{km}$ zahodno in $7\,\text{km}$ severno od tabora, zračne črte do tabora je približno $7{,}07\,\text{km}$, Nika pa je prehodila $10\,\text{km}$.« -/
theorem primer3 : I * (3 + 4 * I) = (3 * I + 4 * I ^ 2 : ℂ) ∧ (3 * I + 4 * I ^ 2 : ℂ) = -4 + 3 * I ∧
    (3 + 4 * I) + (-4 + 3 * I) = (-1 + 7 * I : ℂ) ∧ ‖(-1 + 7 * I : ℂ)‖ = √((-1) ^ 2 + 7 ^ 2) ∧
    √((-1:ℝ) ^ 2 + 7 ^ 2) = √50 ∧ 7.065 < √(50:ℝ) ∧ √(50:ℝ) < 7.075 ∧
    ‖(3 + 4 * I : ℂ)‖ = √(9 + 16) ∧ √((9:ℝ) + 16) = 5 ∧ ‖(-4 + 3 * I : ℂ)‖ = 5 ∧ (5:ℝ) + 5 = 10 ∧ √(50:ℝ) < 10 := by
  have e1 : (-1 + 7 * I : ℂ) = ((-1:ℝ):ℂ) + ((7:ℝ):ℂ) * I := by push_cast; ring
  have e2 : (3 + 4 * I : ℂ) = ((3:ℝ):ℂ) + ((4:ℝ):ℂ) * I := by push_cast; ring
  have e3 : (-4 + 3 * I : ℂ) = ((-4:ℝ):ℂ) + ((3:ℝ):ℂ) * I := by push_cast; ring
  have a : (7.065:ℝ) < √50 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  have b : √(50:ℝ) < 7.075 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  refine ⟨by ring, by rw [I_sq]; ring, by ring, by rw [e1, abs_ab], by norm_num, a, b, by rw [e2, abs_ab]; norm_num,
    by norm_num, by rw [e3, abs_ab]; norm_num, by norm_num, by linarith⟩
/-- Primer 4: za z = a + bi je (1 + i)(a + bi) = (a − b) + (a + b)i, 3z̄ = 3a − 3bi, leva stran (4a − b) + (a − 2b)i;
enačba (1 + i)z + 3z̄ = 10 − i ⇔ 4a − b = 10 in a − 2b = −1 ⇔ a = 3, b = 2.
trditev: MAT-SS-2/kompleksna-stevila#primer4
besedilo: »Izenačimo z desno stranjo $10 - i$, ker sta števili enaki le, če se ujemata oba dela: realna dela $4a - b = 10$, imaginarna dela $a - 2b = -1$.« -/
theorem primer4 (a b : ℝ) :
    (1 + I) * ((a:ℂ) + b * I) = (a - b : ℝ) + (a + b : ℝ) * I ∧ 3 * conj ((a:ℂ) + b * I) = 3 * a - 3 * b * I ∧
    (1 + I) * ((a:ℂ) + b * I) + 3 * conj ((a:ℂ) + b * I) = (4 * a - b : ℝ) + (a - 2 * b : ℝ) * I ∧
    ((1 + I) * ((a:ℂ) + b * I) + 3 * conj ((a:ℂ) + b * I) = 10 - I ↔ 4 * a - b = 10 ∧ a - 2 * b = -1) ∧
    ((4 * a - b = 10 ∧ a - 2 * b = -1) ↔ a = 3 ∧ b = 2) := by
  have h1 : (1 + I) * ((a:ℂ) + b * I) = (a - b : ℝ) + (a + b : ℝ) * I := by
    push_cast; linear_combination (b : ℂ) * I_sq
  have h2 : 3 * conj ((a:ℂ) + b * I) = 3 * a - 3 * b * I := by simp; ring
  have h3 : (1 + I) * ((a:ℂ) + b * I) + 3 * conj ((a:ℂ) + b * I) = (4 * a - b : ℝ) + (a - 2 * b : ℝ) * I := by
    rw [h1, h2]; push_cast; ring
  refine ⟨h1, h2, h3, ?_, ⟨fun ⟨e1, e2⟩ => ⟨by linarith, by linarith⟩, fun ⟨e1, e2⟩ => ⟨by rw [e1, e2]; norm_num,
    by rw [e1, e2]; norm_num⟩⟩⟩
  rw [h3, show (10 - I : ℂ) = ((10:ℝ):ℂ) + ((-1:ℝ):ℂ) * I by push_cast; ring, enakost]
/-- Primer 4 (koraki): iz druge enačbe je a = 2b − 1; vstavimo v prvo: 4(2b − 1) − b = 10, torej 7b = 14 in b = 2, nato a
= 2 · 2 − 1 = 3.
trditev: MAT-SS-2/kompleksna-stevila#primer4-koraki
besedilo: »Iz druge enačbe je $a = 2b - 1$. Vstavimo v prvo: $4(2b - 1) - b = 10$, torej $7b = 14$ in $b = 2$, nato $a = 2 \cdot 2 - 1 = 3$.« -/
theorem primer4_koraki (a b : ℝ) : (a - 2 * b = -1 ↔ a = 2 * b - 1) ∧ (4 * (2 * b - 1) - b = 10 ↔ 7 * b = 14) ∧
    (7 * b = 14 ↔ b = 2) ∧ (2:ℝ) * 2 - 1 = 3 :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩
/-- Primer 4 (premisli): z = 3 + 2i, |z| = √(3² + 2²) = √13 ≈ 3,61; preizkus (1 + i)(3 + 2i) = 1 + 5i, 3(3 − 2i) = 9 − 6i,
vsota 10 − i.
trditev: MAT-SS-2/kompleksna-stevila#primer4-resitev
besedilo: »Torej je $z = 3 + 2i$ in $|z| = \sqrt{3^2 + 2^2} = \sqrt{13} \approx 3{,}61$. Preizkus: $(1 + i)(3 + 2i) = 3 + 2i + 3i - 2 = 1 + 5i$ in $3(3 - 2i) = 9 - 6i$, vsota je $10 - i$.« -/
theorem primer4_resitev : ‖(3 + 2 * I : ℂ)‖ = √(3 ^ 2 + 2 ^ 2) ∧ √((3:ℝ) ^ 2 + 2 ^ 2) = √13 ∧
    (1 + I) * (3 + 2 * I) = (1 + 5 * I : ℂ) ∧ 3 * conj (3 + 2 * I : ℂ) = 9 - 6 * I ∧ (1 + 5 * I) + (9 - 6 * I) = (10 - I : ℂ) := by
  have e : (3 + 2 * I : ℂ) = ((3:ℝ):ℂ) + ((2:ℝ):ℂ) * I := by push_cast; ring
  refine ⟨by rw [e, abs_ab], by norm_num, by linear_combination (2 : ℂ) * I_sq, ?_, by ring⟩
  simp [map_add, map_mul, conj_I, map_ofNat]; ring
/-- Primer 1 (formule): vsota in razlika po delih, produkt kot dvočlenika, paralelogram, z₁ − z₂ = z₁ + (−z₂).
trditev: MAT-SS-2/kompleksna-stevila#primer1-formule
besedilo: »$(a + bi) \pm (c + di) = (a \pm c) + (b \pm d)i$; množimo kot dvočlenika in upoštevamo $i^2 = -1$; grafično: pravilo paralelograma, $z_1 - z_2 = z_1 + (-z_2)$« -/
theorem primer1_formule (a b c d : ℝ) : (((a:ℂ) + b * I) + (c + d * I) = (a + c : ℝ) + (b + d : ℝ) * I ∧
    ((a:ℂ) + b * I) - (c + d * I) = (a - c : ℝ) + (b - d : ℝ) * I) ∧
    (((a:ℂ) + b * I) * (c + d * I) = a * c + a * (d * I) + b * I * c + b * d * I ^ 2 ∧ I ^ 2 = -1) ∧
    (∀ z w : ℂ, (z + w) - w = z ∧ (z + w) - z = w ∧ z - w = z + -w) :=
  ⟨sestevanje a b c d, ⟨by ring, I_sq⟩, fun z w => ⟨by ring, by ring, by ring⟩⟩
/-- Primer 1, 1. korak: vsota.
trditev: MAT-SS-2/kompleksna-stevila#primer1-vsota
besedilo: »Vsota: $(3 + 2i) + (1 - 4i) = (3 + 1) + (2 - 4)i = 4 - 2i$.« -/
theorem primer1_vsota : (3 + 2 * I) + (1 - 4 * I) = ((3 + 1) + (2 - 4) * I : ℂ) ∧
    ((3 + 1) + (2 - 4) * I : ℂ) = 4 - 2 * I := ⟨by ring, by ring⟩
/-- Primer 1, 2. korak: razlika.
trditev: MAT-SS-2/kompleksna-stevila#primer1-razlika
besedilo: »Razlika: $(3 + 2i) - (1 - 4i) = (3 - 1) + (2 + 4)i = 2 + 6i$.« -/
theorem primer1_razlika : (3 + 2 * I) - (1 - 4 * I) = ((3 - 1) + (2 + 4) * I : ℂ) ∧
    ((3 - 1) + (2 + 4) * I : ℂ) = 2 + 6 * I := ⟨by ring, by ring⟩
/-- Primer 1, 3. korak: produkt.
trditev: MAT-SS-2/kompleksna-stevila#primer1-produkt
besedilo: »Produkt: $(3 + 2i)(1 - 4i) = 3 - 12i + 2i - 8i^2 = 3 - 10i + 8 = 11 - 10i$.« -/
theorem primer1_produkt : (3 + 2 * I) * (1 - 4 * I) = (3 - 12 * I + 2 * I - 8 * I ^ 2 : ℂ) ∧
    (3 - 12 * I + 2 * I - 8 * I ^ 2 : ℂ) = 3 - 10 * I + 8 ∧ (3 - 10 * I + 8 : ℂ) = 11 - 10 * I :=
  ⟨by ring, by rw [I_sq]; ring, by ring⟩
/-- Primer 1, 4. korak: 0, z₁, 4 − 2i, z₂ in 0, z₁, 2 + 6i, −z₂ sta (neizrojena) paralelograma z diagonalama iz 0 do 4 −
2i in do 2 + 6i; −z₂ = −1 + 4i.
trditev: MAT-SS-2/kompleksna-stevila#primer1-graficno
besedilo: »Grafično: puščici $z_1$ in $z_2$ napenjata paralelogram, njegova diagonala iz izhodišča se konča v točki $4 - 2i$. Za razliko narišemo $-z_2 = -1 + 4i$ in s puščico $z_1$ napnemo drugi paralelogram. Njegova diagonala se konča v točki $2 + 6i$. Oba rezultata se ujemata z računom.« -/
theorem primer1_graficno : (4 - 2 * I) - (1 - 4 * I) = (3 + 2 * I : ℂ) ∧ (4 - 2 * I) - (3 + 2 * I) = (1 - 4 * I : ℂ) ∧
    -(1 - 4 * I) = (-1 + 4 * I : ℂ) ∧ (2 + 6 * I) - (-1 + 4 * I) = (3 + 2 * I : ℂ) ∧
    (2 + 6 * I) - (3 + 2 * I) = (-1 + 4 * I : ℂ) ∧ (∀ t : ℝ, (1 - 4 * I : ℂ) ≠ t * (3 + 2 * I)) ∧
    (3 + 2 * I) + (1 - 4 * I) = (4 - 2 * I : ℂ) ∧ (3 + 2 * I) - (1 - 4 * I) = (2 + 6 * I : ℂ) := by
  refine ⟨by ring, by ring, by ring, by ring, by ring, fun t h => ?_, by ring, by ring⟩
  have h1 := congrArg Complex.re h; have h2 := congrArg Complex.im h
  simp at h1 h2; linarith
/-- Primer 2 (formule): z₁/z₂ = z₁z̄₂/(z₂z̄₂) za z₂ ≠ 0, (c + di)(c − di) = c² + d², |a + bi| = √(a² + b²).
trditev: MAT-SS-2/kompleksna-stevila#primer2-formule
besedilo: »$\dfrac{z_1}{z_2} = \dfrac{z_1 \cdot \bar{z}_2}{z_2 \cdot \bar{z}_2}$, $\;(c + di)(c - di) = c^2 + d^2$, $\;|a + bi| = \sqrt{a^2 + b^2}$« -/
theorem primer2_formule (z₁ z₂ : ℂ) (h : z₂ ≠ 0) (a b c d : ℝ) : z₁ / z₂ = z₁ * conj z₂ / (z₂ * conj z₂) ∧
    ((c:ℂ) + d * I) * (c - d * I) = c ^ 2 + d ^ 2 ∧ ‖(a:ℂ) + b * I‖ = √(a ^ 2 + b ^ 2) :=
  ⟨(mul_div_mul_right _ _ ((map_ne_zero _).mpr h)).symm, by linear_combination (-(d:ℂ) ^ 2) * I_sq, abs_ab a b⟩
example := primer2_formule (z₁ := 1) (z₂ := I) (h := I_ne_zero)
/-- Primer 2, 2. korak: imenovalec.
trditev: MAT-SS-2/kompleksna-stevila#primer2-imenovalec
besedilo: »Imenovalec: $(2 + i)(2 - i) = 2^2 + 1^2 = 5$.« -/
theorem primer2_imenovalec : conj (2 + I) = 2 - I ∧ (2 + I) * (2 - I) = (2 ^ 2 + 1 ^ 2 : ℂ) ∧ (2 ^ 2 + 1 ^ 2 : ℂ) = 5 :=
  ⟨Complex.ext (by simp) (by simp), primer2.1, primer2.2.1⟩
/-- Primer 2, 3. korak: števec.
trditev: MAT-SS-2/kompleksna-stevila#primer2-stevec
besedilo: »Števec: $(1 + 8i)(2 - i) = 2 - i + 16i - 8i^2 = 2 + 15i + 8 = 10 + 15i$.« -/
theorem primer2_stevec : (1 + 8 * I) * (2 - I) = (2 - I + 16 * I - 8 * I ^ 2 : ℂ) ∧
    (2 - I + 16 * I - 8 * I ^ 2 : ℂ) = 2 + 15 * I + 8 ∧ (2 + 15 * I + 8 : ℂ) = 10 + 15 * I :=
  ⟨by ring, by rw [I_sq]; ring, by ring⟩
/-- Primer 2, 5. korak: preverjanje; w = 2 + 3i je edino število z w(2 + i) = 1 + 8i.
trditev: MAT-SS-2/kompleksna-stevila#primer2-preverjanje
besedilo: »Preverjanje: $(2 + 3i)(2 + i) = 4 + 2i + 6i + 3i^2 = 1 + 8i$. Ujema se.« -/
theorem primer2_preverjanje : (2 + 3 * I) * (2 + I) = (4 + 2 * I + 6 * I + 3 * I ^ 2 : ℂ) ∧
    (4 + 2 * I + 6 * I + 3 * I ^ 2 : ℂ) = 1 + 8 * I ∧ ∀ w : ℂ, w * (2 + I) = 1 + 8 * I ↔ w = 2 + 3 * I := by
  have e : (2 + 3 * I) * (2 + I) = (1 + 8 * I : ℂ) := by linear_combination (3 : ℂ) * I_sq
  refine ⟨by ring, by rw [I_sq]; ring, fun w => ?_⟩
  rw [← e, mul_left_inj' ((razlicni _ _).mpr (Or.inl (by simp)))]
/-- Primer 2, odgovor: (1 + 8i)/(2 + i) = 2 + 3i z absolutno vrednostjo √13.
trditev: MAT-SS-2/kompleksna-stevila#primer2-odgovor
besedilo: »Odgovor: $w = 2 + 3i$ in $|w| = \sqrt{13}$.« -/
theorem primer2_odgovor : (1 + 8 * I) / (2 + I) = (2 + 3 * I : ℂ) ∧ ‖(1 + 8 * I) / (2 + I : ℂ)‖ = √13 := by
  have e : (1 + 8 * I) / (2 + I) = (2 + 3 * I : ℂ) := primer2.2.2.2.2.2.1.trans primer2.2.2.2.2.2.2.1
  exact ⟨e, by rw [e, primer2_abs.1, primer2_abs.2.1]⟩
/-- Primer 3 (formule): z₂ = i z₁ je natanko zasuk z₁ za pravi kot v levo z enako dolžino; |a + bi| = √(a² + b²).
trditev: MAT-SS-2/kompleksna-stevila#primer3-formule
besedilo: »zasuk za pravi kot v levo: $z_2 = i \cdot z_1$; $\;z = z_1 + z_2$; $\;|z| = \sqrt{a^2 + b^2}$« -/
theorem primer3_formule (z₁ z₂ : ℂ) (h : z₁ ≠ 0) :
    (z₂ = I * z₁ ↔ Complex.orientation.oangle z₁ z₂ = ((Real.pi / 2 : ℝ) : Real.Angle) ∧ ‖z₂‖ = ‖z₁‖) ∧
    (z₁ + z₂ - z₁ = z₂) ∧ ∀ a b : ℝ, ‖(a:ℂ) + b * I‖ = √(a ^ 2 + b ^ 2) :=
  ⟨zasuk_natanko z₁ z₂ h, by ring, abs_ab⟩
example := primer3_formule (z₁ := 1) (z₂ := I) (h := one_ne_zero)
/-- Primer 3, 1. korak: edino število, ki je 3 + 4i, zasukano za pravi kot v levo in enako dolgo, je i(3 + 4i) = −4 + 3i.
trditev: MAT-SS-2/kompleksna-stevila#primer3-drugi-premik
besedilo: »Drugi premik: $z_2 = i(3 + 4i) = 3i + 4i^2 = -4 + 3i$, ker množenje z $i$ zasuka v levo. Nika gre torej $4\,\text{km}$ proti zahodu in $3\,\text{km}$ proti severu.« -/
theorem primer3_drugi_premik : I * (3 + 4 * I) = (3 * I + 4 * I ^ 2 : ℂ) ∧ (3 * I + 4 * I ^ 2 : ℂ) = -4 + 3 * I ∧
    (∀ w : ℂ, Complex.orientation.oangle (3 + 4 * I) w = ((Real.pi / 2 : ℝ) : Real.Angle) ∧ ‖w‖ = ‖(3 + 4 * I : ℂ)‖ ↔
      w = -4 + 3 * I) ∧ (-4 + 3 * I : ℂ).re = -4 ∧ (-4 + 3 * I : ℂ).im = 3 := by
  have e : I * (3 + 4 * I) = (-4 + 3 * I : ℂ) := by linear_combination (4 : ℂ) * I_sq
  refine ⟨by ring, by rw [I_sq]; ring, fun w => ?_, by simp, by simp⟩
  rw [← zasuk_natanko _ w ((razlicni _ _).mpr (Or.inl (by simp))), e]
/-- Primer 3, 2. korak: lega zaklada.
trditev: MAT-SS-2/kompleksna-stevila#primer3-lega
besedilo: »Lega zaklada je vsota premikov: $z = (3 + 4i) + (-4 + 3i) = -1 + 7i$.« -/
theorem primer3_lega : (3 + 4 * I) + (-4 + 3 * I) = (-1 + 7 * I : ℂ) ∧ (3 + 4 * I) + I * (3 + 4 * I) = (-1 + 7 * I : ℂ) :=
  ⟨by ring, by linear_combination (4 : ℂ) * I_sq⟩
/-- Primer 3, 3. korak: zračna razdalja √50, zaokroženo 7,07.
trditev: MAT-SS-2/kompleksna-stevila#primer3-zracna
besedilo: »Zračna razdalja: $|z| = \sqrt{(-1)^2 + 7^2} = \sqrt{50} \approx 7{,}07$, torej približno $7{,}07\,\text{km}$.« -/
theorem primer3_zracna : ‖(-1 + 7 * I : ℂ)‖ = √((-1) ^ 2 + 7 ^ 2) ∧ √((-1:ℝ) ^ 2 + 7 ^ 2) = √50 ∧
    |√(50:ℝ) - 7.07| < 0.005 := by
  obtain ⟨_, _, _, h1, h2, h3, h4, _⟩ := primer3
  exact ⟨h1, h2, abs_lt.mpr ⟨by linarith, by linarith⟩⟩
/-- Primer 3, 4. korak: oba premika sta dolga 5, pot 10 je daljša od zračne razdalje.
trditev: MAT-SS-2/kompleksna-stevila#primer3-pot
besedilo: »Vsak premik je dolg $|3 + 4i| = \sqrt{9 + 16} = 5$, pot je zato $5\,\text{km} + 5\,\text{km} = 10\,\text{km}$. To je več od zračne razdalje, kot mora biti pri ovinku.« -/
theorem primer3_pot : ‖(3 + 4 * I : ℂ)‖ = √(9 + 16) ∧ √((9:ℝ) + 16) = 5 ∧ ‖(-4 + 3 * I : ℂ)‖ = 5 ∧
    ‖(3 + 4 * I : ℂ)‖ + ‖(-4 + 3 * I : ℂ)‖ = 10 ∧ ‖(-1 + 7 * I : ℂ)‖ < 10 := by
  obtain ⟨_, _, _, h1, h2, _, _, h5, h6, h7, h8, h9⟩ := primer3
  exact ⟨h5, h6, h7, by rw [h5, h6, h7, h8], by rw [h1, h2]; exact h9⟩
/-- Primer 4 (formule): z = a + bi, z̄ = a − bi; enakost po delih.
trditev: MAT-SS-2/kompleksna-stevila#primer4-formule
besedilo: »$z = a + bi$, $\;\bar{z} = a - bi$; kompleksni števili sta enaki, ko se ujemata realna in imaginarna dela« -/
theorem primer4_formule (z w : ℂ) : z = z.re + z.im * I ∧ conj z = z.re - z.im * I ∧
    (z = w ↔ z.re = w.re ∧ z.im = w.im) :=
  ⟨(re_add_im z).symm, by conv_lhs => rw [← re_add_im z, konjugirano], Complex.ext_iff⟩
/-- Primer 4, 1. korak: vsako kompleksno število je a + bi za natanko določena realna a, b; z̄ = a − bi.
trditev: MAT-SS-2/kompleksna-stevila#primer4-nastavek
besedilo: »Pišemo $z = a + bi$, kjer sta $a$ in $b$ realni neznanki. Potem je $\bar{z} = a - bi$.« -/
theorem primer4_nastavek (z : ℂ) : ∃! u : ℝ × ℝ, z = u.1 + u.2 * I ∧ conj z = u.1 - u.2 * I := by
  refine ⟨(z.re, z.im), ⟨(primer4_formule z z).1, (primer4_formule z z).2.1⟩, fun u hu => ?_⟩
  ext <;> rw [hu.1] <;> simp
/-- Primer 4, 2. korak: (1 + i)(a + bi) = a + bi + ai + bi² = (a − b) + (a + b)i.
trditev: MAT-SS-2/kompleksna-stevila#primer4-korak2
besedilo: »$(1 + i)(a + bi) = a + bi + ai + bi^2 = (a - b) + (a + b)i$.« -/
theorem primer4_korak2 (a b : ℝ) : (1 + I) * ((a:ℂ) + b * I) = a + b * I + a * I + b * I ^ 2 ∧
    (a:ℂ) + b * I + a * I + b * I ^ 2 = (a - b) + (a + b) * I := ⟨by ring, by rw [I_sq]; ring⟩
/-- Primer 4, 3. korak: 3z̄ = 3a − 3bi (za z = a + bi).
trditev: MAT-SS-2/kompleksna-stevila#primer4-korak3
besedilo: »$3\bar{z} = 3a - 3bi$.« -/
theorem primer4_korak3 (a b : ℝ) : 3 * conj ((a:ℂ) + b * I) = 3 * a - 3 * b * I := (primer4 a b).2.1
/-- Primer 4, 4. korak: leva stran enačbe.
trditev: MAT-SS-2/kompleksna-stevila#primer4-korak4
besedilo: »Vsota leve strani: $(a - b + 3a) + (a + b - 3b)i = (4a - b) + (a - 2b)i$.« -/
theorem primer4_korak4 (a b : ℝ) :
    (1 + I) * ((a:ℂ) + b * I) + 3 * conj ((a:ℂ) + b * I) = (a - b + 3 * a) + (a + b - 3 * b) * I ∧
    ((a:ℂ) - b + 3 * a) + (a + b - 3 * b) * I = (4 * a - b) + (a - 2 * b) * I := by
  refine ⟨?_, by ring⟩
  rw [(primer4 a b).1, (primer4 a b).2.1]; push_cast; ring

/-! ## Pogoste napake -/
/-- Pogoste napake: i² = −1 ≠ 1, zato −8i² = +8 in (3 + 2i)(1 − 4i) = 11 − 10i ≠ 3 − 10i − 8; Im(4 − 7i) = −7; conj(3 +
2i) = 3 − 2i ≠ −3 − 2i (to je nasprotno število); |3 − 4i| = √(3² + (−4)²) = 5 ≠ −1; i · i = −1 ≠ 1.
trditev: MAT-SS-2/kompleksna-stevila#pogoste-napake
besedilo: »Ko množiš, rad pozabiš, da je $i^2 = -1$. Napačno: $(3 + 2i)(1 - 4i) = 3 - 10i - 8$. Pravilno: $-8i^2 = -8 \cdot (-1) = +8$, zato je rezultat $11 - 10i$.« -/
theorem pogoste_napake : I ^ 2 ≠ (1 : ℂ) ∧ -8 * I ^ 2 = (8 : ℂ) ∧ (3 + 2 * I) * (1 - 4 * I) ≠ (3 - 10 * I - 8 : ℂ) ∧
    (4 - 7 * I : ℂ).im = -7 ∧ conj (3 + 2 * I : ℂ) ≠ -3 - 2 * I ∧ -(3 + 2 * I : ℂ) = -3 - 2 * I ∧
    ‖(3 - 4 * I : ℂ)‖ = √(3 ^ 2 + (-4) ^ 2) ∧ √((3:ℝ) ^ 2 + (-4) ^ 2) = 5 ∧ I * I ≠ (1 : ℂ) := by
  have hI : I ^ 2 ≠ (1 : ℂ) := by rw [I_sq]; intro h; have := congrArg Complex.re h; norm_num at this
  have e : (3 - 4 * I : ℂ) = ((3:ℝ):ℂ) + ((-4:ℝ):ℂ) * I := by push_cast; ring
  refine ⟨hI, by rw [I_sq]; ring, ?_, by simp, ?_, by ring, by rw [e, abs_ab], by norm_num,
    by rw [← sq]; exact hI⟩
  · intro h; have := congrArg Complex.re (show (3 + 2 * I) * (1 - 4 * I) = (3 - 10 * I - 8 : ℂ) from h)
    simp at this; norm_num at this
  · simp [map_add, map_mul, conj_I, map_ofNat]; intro h; have := congrArg Complex.re h; simp at this; norm_num at this
/-- Pogoste napake: Im(4 − 7i) = −7, kar ni število −7i.
trditev: MAT-SS-2/kompleksna-stevila#napaka-im
besedilo: »**Imaginarni del z $i$.** Za $z = 4 - 7i$ je $\mathrm{Im}\,z = -7$, ne $-7i$. Imaginarni del je realno število pred $i$, s predznakom vred.« -/
theorem napaka_im : (4 - 7 * I : ℂ).im = -7 ∧ (((4 - 7 * I : ℂ).im : ℝ) : ℂ) ≠ -7 * I ∧
    ∀ a b : ℝ, ((a:ℂ) + b * I).im = b :=
  ⟨by simp, (razlicni _ _).mpr (Or.inl (by simp)), fun a b => (re_im a b).2⟩
/-- Pogoste napake: konjugiranje pusti realni del; −3 − 2i je nasprotno število, ne konjugirano.
trditev: MAT-SS-2/kompleksna-stevila#napaka-konj
besedilo: »**Konjugiranje realnega dela.** $\overline{3 + 2i} = -3 - 2i$ je napačno. Spremeni se samo predznak imaginarnega dela: $\overline{3 + 2i} = 3 - 2i$. Zrcaljenje čez realno os točke ne premakne levo ali desno. Število $-3 - 2i$ je nasprotno število.« -/
theorem napaka_konj : conj (3 + 2 * I) ≠ -3 - 2 * I ∧ conj (3 + 2 * I) = 3 - 2 * I ∧ -(3 + 2 * I) = (-3 - 2 * I : ℂ) ∧
    ∀ z : ℂ, (conj z).re = z.re ∧ (conj z).im = -z.im :=
  ⟨(razlicni _ _).mpr (Or.inl (by simp; norm_num)), Complex.ext (by simp) (by simp), by ring,
    fun z => ⟨by simp, by simp⟩⟩
/-- Pogoste napake: 3 − 4 = −1 in 3² + (−4i)² = 9 − 16 (ta nima realnega korena) nista prava; |3 − 4i| = 5 in |z| ≥ 0.
trditev: MAT-SS-2/kompleksna-stevila#napaka-abs
besedilo: »**Absolutna vrednost brez kvadratov ali z $i$.** Napačno: $|3 - 4i| = 3 - 4 = -1$ ali $\sqrt{3^2 + (-4i)^2} = \sqrt{9 - 16}$, kar ni niti realno. V formulo vstaviš realni števili $a = 3$ in $b = -4$, oba kvadrata sta pozitivna: $|3 - 4i| = \sqrt{3^2 + (-4)^2} = 5$. Absolutna vrednost je razdalja, zato nikoli ni negativna.« -/
theorem napaka_abs : (3:ℝ) - 4 = -1 ∧ ‖(3 - 4 * I : ℂ)‖ ≠ -1 ∧ (3:ℂ) ^ 2 + (-4 * I) ^ 2 = 9 - 16 ∧
    (¬ ∃ r : ℝ, r ^ 2 = 9 - 16) ∧ 0 < (3:ℝ) ^ 2 ∧ 0 < (-4:ℝ) ^ 2 ∧ ‖(3 - 4 * I : ℂ)‖ = √(3 ^ 2 + (-4) ^ 2) ∧
    √((3:ℝ) ^ 2 + (-4) ^ 2) = 5 ∧ ∀ z : ℂ, 0 ≤ ‖z‖ := by
  have h5 : √((3:ℝ) ^ 2 + (-4) ^ 2) = 5 := by
    rw [show (3:ℝ) ^ 2 + (-4) ^ 2 = 5 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  have hn : ‖(3 - 4 * I : ℂ)‖ = √(3 ^ 2 + (-4) ^ 2) := by rw [norma]; simp
  exact ⟨by norm_num, by rw [hn, h5]; norm_num, by rw [mul_pow, I_sq]; norm_num,
    fun ⟨r, hr⟩ => by nlinarith [sq_nonneg r], by norm_num, by norm_num, hn, h5, norm_nonneg⟩
/-- Pogoste napake: √a√b = √(ab) velja za a, b ≥ 0; korena števil −a in −b, to sta √a·i in √b·i, pa dasta −√(ab) (pri a =
b = 1: i · i = −1 in ne √((−1)(−1)) = 1).
trditev: MAT-SS-2/kompleksna-stevila#napaka-koren
besedilo: »**Pravilo za korene pri negativnih številih.** »$i^2 = \sqrt{-1} \cdot \sqrt{-1} = \sqrt{(-1)(-1)} = \sqrt{1} = 1$« je napačen sklep. Pravilo $\sqrt{a}\sqrt{b} = \sqrt{ab}$ velja le za $a, b \ge 0$. Raje računaj z $i$ in upoštevaj $i^2 = -1$.« -/
theorem napaka_koren (a b : ℝ) (ha : 0 ≤ a) : √a * √b = √(a * b) ∧
    ((√a:ℂ) * I) * (√b * I) = -(√(a * b) : ℝ) ∧ √((-1:ℝ) * (-1)) = √1 ∧ √(1:ℝ) = 1 ∧ I ^ 2 = I * I ∧ I * I = -1 ∧
    I * I ≠ ((√((-1:ℝ) * (-1)) : ℝ) : ℂ) := by
  refine ⟨(Real.sqrt_mul ha b).symm, ?_, by norm_num, by simp, sq I, I_mul_I, ?_⟩
  · rw [Real.sqrt_mul ha b]; push_cast; linear_combination ((√a:ℂ) * √b) * I_sq
  · rw [I_mul_I]; exact (razlicni _ _).mpr (Or.inl (by norm_num))
example := napaka_koren (a := 1) (b := 1) (ha := zero_le_one)

/-! ## Povzetek in Ponovitev -/
/-- Povzetek: i² = −1 (in nobeno realno število nima kvadrata −1).
trditev: MAT-SS-2/kompleksna-stevila#povzetek-i
besedilo: »**Imaginarna enota:** $i^2 = -1$.« -/
theorem povzetek_i : I ^ 2 = -1 ∧ ∀ r : ℝ, r ^ 2 ≠ -1 := ⟨I_sq, i_na_kvadrat.2.2⟩
/-- Povzetek: vsako kompleksno število je z = a + bi z a = Re z in b = Im z.
trditev: MAT-SS-2/kompleksna-stevila#povzetek-stevilo
besedilo: »**Kompleksno število** $z = a + bi$ ($a, b \in \mathbb{R}$): $\mathrm{Re}\,z = a$, $\mathrm{Im}\,z = b$.« -/
theorem povzetek_stevilo (z : ℂ) (a b : ℝ) : z = a + b * I ↔ z.re = a ∧ z.im = b := by
  rw [Complex.ext_iff]; simp
/-- Povzetek: enakost po delih.
trditev: MAT-SS-2/kompleksna-stevila#povzetek-enakost
besedilo: »**Enakost**: $a + bi = c + di$ natanko tedaj, ko je $a = c$ in $b = d$.« -/
theorem povzetek_enakost (a b c d : ℝ) : (a:ℂ) + b * I = c + d * I ↔ a = c ∧ b = d := enakost a b c d
/-- Povzetek: množenje dvočlenikov z i² = −1.
trditev: MAT-SS-2/kompleksna-stevila#povzetek-mnozenje
besedilo: »Množiš kot dvočlenika in upoštevaš $i^2 = -1$.« -/
theorem povzetek_mnozenje (a b c d : ℝ) :
    ((a:ℂ) + b * I) * (c + d * I) = a * c + a * d * I + b * c * I + b * d * I ^ 2 ∧
    (a:ℂ) * c + a * d * I + b * c * I + b * d * I ^ 2 = (a * c - b * d) + (a * d + b * c) * I :=
  ⟨by ring, by rw [I_sq]; ring⟩
/-- Povzetek: z̄ = a − bi je zrcalna slika čez realno os (razpolovišče je na osi, točke osi so enako oddaljene).
trditev: MAT-SS-2/kompleksna-stevila#povzetek-konj
besedilo: »**Konjugirano število** $\bar{z} = a - bi$ je zrcalna slika čez realno os.« -/
theorem povzetek_konj (a b : ℝ) : conj ((a:ℂ) + b * I) = a - b * I ∧ ((((a:ℂ) + b * I) + (a - b * I)) / 2).im = 0 ∧
    ∀ r : ℝ, ‖(a - b * I : ℂ) - r‖ = ‖((a:ℂ) + b * I) - r‖ := by
  have h := zrcalna ((a:ℂ) + b * I)
  rw [konjugirano] at h
  exact ⟨konjugirano a b, h.2.2.1, h.2.2.2⟩
/-- Povzetek: z₁ + z₂ je četrto oglišče paralelograma 0, z₁, z₁ + z₂, z₂; z₁ − z₂ = z₁ + (−z₂).
trditev: MAT-SS-2/kompleksna-stevila#povzetek-graficno
besedilo: »Grafično je vsota diagonala paralelograma s stranicama $z_1$ in $z_2$; $z_1 - z_2 = z_1 + (-z_2)$.« -/
theorem povzetek_graficno (z₁ z₂ s : ℂ) : (s - z₂ = z₁ - 0 ∧ s - z₁ = z₂ - 0 ↔ s = z₁ + z₂) ∧ z₁ - z₂ = z₁ + -z₂ :=
  ⟨⟨fun h => by linear_combination h.1, fun h => ⟨by rw [h]; ring, by rw [h]; ring⟩⟩, by ring⟩
/-- Ponovitev: i² = −1, z = a + bi, Re z = a, Im z = b.
trditev: MAT-SS-2/kompleksna-stevila#ponovitev-osnove
besedilo: »$i^2 = -1$, $z = a + bi$, $\mathrm{Re}\,z = a$, $\mathrm{Im}\,z = b$ (na pamet)« -/
theorem ponovitev_osnove (a b : ℝ) : I ^ 2 = -1 ∧ ((a:ℂ) + b * I).re = a ∧ ((a:ℂ) + b * I).im = b :=
  ⟨I_sq, re_im a b⟩
/-- Ponovitev: z̄ = a − bi, z · z̄ = a² + b².
trditev: MAT-SS-2/kompleksna-stevila#ponovitev-konj
besedilo: »$\bar{z} = a - bi$, $\;z \cdot \bar{z} = a^2 + b^2$ (na pamet)« -/
theorem ponovitev_konj (a b : ℝ) : conj ((a:ℂ) + b * I) = a - b * I ∧
    ((a:ℂ) + b * I) * conj ((a:ℂ) + b * I) = a ^ 2 + b ^ 2 := ⟨konjugirano a b, z_konj_vrednost a b⟩
/-- Ponovitev: |z| = √(a² + b²).
trditev: MAT-SS-2/kompleksna-stevila#ponovitev-abs
besedilo: »$|z| = \sqrt{a^2 + b^2}$ (na pamet)« -/
theorem ponovitev_abs (z : ℂ) (a b : ℝ) (h : z = a + b * I) : ‖z‖ = √(a ^ 2 + b ^ 2) := by rw [h, abs_ab]
example := ponovitev_abs (z := (3:ℝ) + (4:ℝ) * I) (a := 3) (b := 4) (h := rfl)
/-- Ponovitev: 1/(a + bi) = (a − bi)/(a² + b²) za a + bi ≠ 0.
trditev: MAT-SS-2/kompleksna-stevila#ponovitev-obratna
besedilo: »$\dfrac{1}{a + bi} = \dfrac{a - bi}{a^2 + b^2}$ (na pamet)« -/
theorem ponovitev_obratna (a b : ℝ) (h : (a:ℂ) + b * I ≠ 0) : 1 / ((a:ℂ) + b * I) = (a - b * I) / (a ^ 2 + b ^ 2) ∧
    ((a:ℂ) + b * I) * ((a - b * I) / (a ^ 2 + b ^ 2)) = 1 :=
  ⟨obratna a b h, by rw [← obratna a b h]; exact mul_one_div_cancel h⟩
example := ponovitev_obratna (a := 3) (b := 4) (h := (razlicni _ _).mpr (Or.inl (by simp)))
/-- Pazi na: i² = −1 ≠ 1, zato −8i² = 8.
trditev: MAT-SS-2/kompleksna-stevila#pazi-i2
besedilo: »$i^2 = -1$, ne $1$: zato je $-8i^2 = +8$.« -/
theorem pazi_i2 : I ^ 2 = -1 ∧ I ^ 2 ≠ 1 ∧ -8 * I ^ 2 = 8 := ⟨I_sq, pogoste_napake.1, pogoste_napake.2.1⟩
/-- Pazi na: konjugiranje spremeni le imaginarni del.
trditev: MAT-SS-2/kompleksna-stevila#pazi-konj
besedilo: »Konjugiraš le imaginarni del: $\overline{3 + 2i} = 3 - 2i$.« -/
theorem pazi_konj : conj (3 + 2 * I) = 3 - 2 * I ∧ ∀ z : ℂ, (conj z).re = z.re ∧ (conj z).im = -z.im :=
  napaka_konj.2.imp_right And.right

/-! ## Za maturo -/
/-- Naloga 1: 23 = 5 · 4 + 3, i²³ = (i⁴)⁵ · i³ = −i, z = 2 − i; 1/(2 − i) = (2 + i)/((2 − i)(2 + i)) = (2 + i)/5 = 2/5 +
1/5 i.
trditev: MAT-SS-2/kompleksna-stevila#matura1
besedilo: »Odgovor: $\dfrac{1}{z} = \dfrac{2}{5} + \dfrac{1}{5}\,i$.« -/
theorem matura1 : 23 = 5 * 4 + 3 ∧ I ^ 23 = (I ^ 4) ^ 5 * I ^ 3 ∧ I ^ 23 = -I ∧ 2 + I ^ 23 = (2 - I : ℂ) ∧
    (2 - I) * (2 + I) = (2 ^ 2 + 1 ^ 2 : ℂ) ∧ 1 / (2 - I : ℂ) = (2 + I) / 5 ∧ (2 + I : ℂ) / 5 = 2 / 5 + 1 / 5 * I := by
  have h23 : I ^ 23 = -I := by
    rw [show 23 = 4 * 5 + 3 by norm_num, pow_add, pow_mul, I_pow_four, one_pow, one_mul, I_pow_three]
  have hne : (2 - I : ℂ) ≠ 0 := by intro h; have := congrArg Complex.re h; simp at this
  refine ⟨by norm_num, by rw [← pow_mul, ← pow_add], h23, by rw [h23]; ring,
    by linear_combination (-1 : ℂ) * I_sq, ?_, by ring⟩
  rw [div_eq_div_iff hne (by norm_num)]; linear_combination (1 : ℂ) * I_sq
/-- Naloga 2 a): D = (−4)² − 4 · 1 · 13 = −36, (6i)² = −36; x² − 4x + 13 = 0 ⇔ x = (4 ± 6i)/2 = 2 ± 3i.
trditev: MAT-SS-2/kompleksna-stevila#matura2a
besedilo: »a) $x_{1,2} = \dfrac{4 \pm 6i}{2} = 2 \pm 3i$.« -/
theorem matura2a (x : ℂ) : ((-4:ℝ) ^ 2 - 4 * 1 * 13 = -36) ∧ (6 * I) ^ 2 = (-36 : ℂ) ∧
    ((4 + 6 * I) / 2 = (2 + 3 * I : ℂ) ∧ (4 - 6 * I) / 2 = (2 - 3 * I : ℂ)) ∧
    (x ^ 2 - 4 * x + 13 = 0 ↔ x = 2 + 3 * I ∨ x = 2 - 3 * I) := by
  refine ⟨by norm_num, by rw [mul_pow, I_sq]; norm_num, ⟨by ring, by ring⟩, ?_⟩
  have fac : x ^ 2 - 4 * x + 13 = (x - (2 + 3 * I)) * (x - (2 - 3 * I)) := by linear_combination (9 : ℂ) * I_sq
  rw [fac, mul_eq_zero, sub_eq_zero, sub_eq_zero]
/-- Naloga 2 b): z₁ = 2 + 3i je točka (2, 3), z₂ = 2 − 3i točka (2, −3); z₂ = z̄₁ (zrcalni čez realno os); |z₁| = |z₂| =
√(2² + 3²) = √13.
trditev: MAT-SS-2/kompleksna-stevila#matura2b
besedilo: »$z_1 = 2 + 3i$, $z_2 = 2 - 3i$; točki sta zrcalni glede na realno os, $|z_1| = |z_2| = \sqrt{13}$« -/
theorem matura2b : ((2 + 3 * I : ℂ).re = 2 ∧ (2 + 3 * I : ℂ).im = 3) ∧ ((2 - 3 * I : ℂ).re = 2 ∧ (2 - 3 * I : ℂ).im = -3) ∧
    conj (2 + 3 * I : ℂ) = 2 - 3 * I ∧ ‖(2 + 3 * I : ℂ)‖ = √13 ∧ ‖(2 - 3 * I : ℂ)‖ = √13 := by
  have e1 : (2 + 3 * I : ℂ) = ((2:ℝ):ℂ) + ((3:ℝ):ℂ) * I := by push_cast; ring
  have e2 : (2 - 3 * I : ℂ) = ((2:ℝ):ℂ) + ((-3:ℝ):ℂ) * I := by push_cast; ring
  refine ⟨by simp, by simp, ?_, by rw [e1, abs_ab]; norm_num, by rw [e2, abs_ab]; norm_num⟩
  simp [map_add, map_mul, conj_I, map_ofNat]; ring
/-- Naloga 2 c): števec (2 + 3i)² = 4 + 12i + 9i² = −5 + 12i, imenovalec (2 − 3i)(2 + 3i) = 4 + 9 = 13; z₁/z₂ = (−5 +
12i)/13 = −5/13 + 12/13 i; |z₁/z₂| = √(25 + 144)/13 = 13/13 = 1 = |z₁|/|z₂|.
trditev: MAT-SS-2/kompleksna-stevila#matura2c
besedilo: »$\dfrac{z_1}{z_2} = -\dfrac{5}{13} + \dfrac{12}{13}\,i$ z absolutno vrednostjo $1$.« -/
theorem matura2c : (2 + 3 * I : ℂ) ^ 2 = 4 + 12 * I + 9 * I ^ 2 ∧ (4 + 12 * I + 9 * I ^ 2 : ℂ) = -5 + 12 * I ∧
    (2 - 3 * I) * (2 + 3 * I) = (4 + 9 : ℂ) ∧ (2 + 3 * I) / (2 - 3 * I) = ((-5 + 12 * I) / 13 : ℂ) ∧
    ((-5 + 12 * I) / 13 : ℂ) = -5 / 13 + 12 / 13 * I ∧ ‖(-5 / 13 + 12 / 13 * I : ℂ)‖ = √(25 + 144) / 13 ∧
    √((25:ℝ) + 144) / 13 = 13 / 13 ∧ ‖(2 + 3 * I : ℂ) / (2 - 3 * I)‖ = 1 := by
  have hne : (2 - 3 * I : ℂ) ≠ 0 := by intro h; have := congrArg Complex.re h; simp at this
  have e : (-5 / 13 + 12 / 13 * I : ℂ) = ((-5/13:ℝ):ℂ) + ((12/13:ℝ):ℂ) * I := by push_cast; ring
  have h169 : √((25:ℝ) + 144) = 13 := by
    rw [show (25:ℝ) + 144 = 13 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  have hq : (2 + 3 * I) / (2 - 3 * I) = ((-5 + 12 * I) / 13 : ℂ) := by
    rw [div_eq_div_iff hne (by norm_num)]; linear_combination (36 : ℂ) * I_sq
  have hn : ‖(-5 / 13 + 12 / 13 * I : ℂ)‖ = √(25 + 144) / 13 := by
    rw [e, abs_ab, show ((-5:ℝ)/13) ^ 2 + (12/13) ^ 2 = (25 + 144) / 13 ^ 2 by norm_num,
      Real.sqrt_div' _ (by norm_num), Real.sqrt_sq (by norm_num)]
  refine ⟨by ring, by rw [I_sq]; ring, by linear_combination (-9 : ℂ) * I_sq, hq, by ring, hn, by rw [h169], ?_⟩
  rw [hq, show ((-5 + 12 * I) / 13 : ℂ) = -5 / 13 + 12 / 13 * I by ring, hn, h169]; norm_num
/-- Ustno vprašanje 1: z̄ = a − bi, z · z̄ = a² + b² = |z|².
trditev: MAT-SS-2/kompleksna-stevila#ustno1
besedilo: »Produkt je $z \cdot \bar{z} = a^2 + b^2$, torej realno nenegativno število, enako $|z|^2$.« -/
theorem ustno1 (a b : ℝ) : conj ((a:ℂ) + b * I) = a - b * I ∧ ((a:ℂ) + b * I) * conj ((a:ℂ) + b * I) = (a ^ 2 + b ^ 2 : ℝ) ∧
    ‖(a:ℂ) + b * I‖ ^ 2 = a ^ 2 + b ^ 2 := by
  refine ⟨konjugirano a b, by rw [konjugirano]; push_cast; linear_combination (-(b:ℂ) ^ 2) * I_sq, ?_⟩
  rw [abs_ab, Real.sq_sqrt (by positivity)]
/-- Ustno vprašanje 3: x² = −1 nima realne rešitve; x² + 4 = 0 ima rešitvi ±2i ((x − 2i)(x + 2i) = x² + 4).
trditev: MAT-SS-2/kompleksna-stevila#ustno3
besedilo: »Primer je enačba $x^2 + 4 = 0$ z rešitvama $x = 2i$ in $x = -2i$.« -/
theorem ustno3 (x : ℂ) : (¬ ∃ r : ℝ, r ^ 2 = -1) ∧ (x - 2 * I) * (x + 2 * I) = x ^ 2 + 4 ∧
    (x ^ 2 + 4 = 0 ↔ x = 2 * I ∨ x = -(2 * I)) := by
  have fac : (x - 2 * I) * (x + 2 * I) = x ^ 2 + 4 := by linear_combination (-4 : ℂ) * I_sq
  refine ⟨i_ni_realno.2, fac, ?_⟩
  rw [← fac, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]
/-- Naloga 1, 1. korak: i²³ = −i in z = 2 − i.
trditev: MAT-SS-2/kompleksna-stevila#matura1-korak1
besedilo: »Ker je $23 = 5 \cdot 4 + 3$, je $i^{23} = \left(i^4\right)^5 \cdot i^3 = 1 \cdot (-i) = -i$. Torej je $z = 2 - i$.« -/
theorem matura1_korak1 : 23 = 5 * 4 + 3 ∧ I ^ 23 = (I ^ 4) ^ 5 * I ^ 3 ∧ (I ^ 4) ^ 5 = 1 ∧ I ^ 3 = -I ∧ I ^ 23 = -I ∧
    2 + I ^ 23 = (2 - I : ℂ) :=
  ⟨matura1.1, matura1.2.1, by rw [I_pow_four, one_pow], I_pow_three, matura1.2.2.1, matura1.2.2.2.1⟩
/-- Naloga 1, 2. korak: razširitev s konjugiranim številom 2 + i.
trditev: MAT-SS-2/kompleksna-stevila#matura1-korak2
besedilo: »Ulomek razširimo s številom, konjugiranim imenovalcu: $\dfrac{1}{2 - i} = \dfrac{2 + i}{(2 - i)(2 + i)}$, imenovalec je $2^2 + 1^2 = 5$.« -/
theorem matura1_korak2 : conj (2 - I) = 2 + I ∧ 1 / (2 - I) = ((2 + I) / ((2 - I) * (2 + I)) : ℂ) ∧
    (2 - I) * (2 + I) = (2 ^ 2 + 1 ^ 2 : ℂ) ∧ (2 ^ 2 + 1 ^ 2 : ℂ) = 5 := by
  have h : (2 + I : ℂ) ≠ 0 := (razlicni _ _).mpr (Or.inl (by simp))
  exact ⟨Complex.ext (by simp) (by simp), by rw [← mul_div_mul_right (1:ℂ) (2 - I) h, one_mul], matura1.2.2.2.2.1,
    by norm_num⟩
/-- Naloga 1, 3. korak: obratna vrednost števila z = 2 + i²³.
trditev: MAT-SS-2/kompleksna-stevila#matura1-korak3
besedilo: »$\dfrac{1}{z} = \dfrac{2 + i}{5} = \dfrac{2}{5} + \dfrac{1}{5}\,i$.« -/
theorem matura1_korak3 : 1 / (2 + I ^ 23) = ((2 + I) / 5 : ℂ) ∧ ((2 + I) / 5 : ℂ) = 2 / 5 + 1 / 5 * I :=
  ⟨by rw [matura1.2.2.2.1, matura1.2.2.2.2.2.1], matura1.2.2.2.2.2.2⟩
/-- Naloga 2 a): D = −36; korena števila −36 v ℂ sta natanko ±6i (lekcija zapiše √−36 = 6i).
trditev: MAT-SS-2/kompleksna-stevila#matura2-diskriminanta
besedilo: »a) Diskriminanta: $D = (-4)^2 - 4 \cdot 1 \cdot 13 = 16 - 52 = -36$, zato je $\sqrt{D} = \sqrt{-36} = 6i$.« -/
theorem matura2_diskriminanta : (-4:ℝ) ^ 2 - 4 * 1 * 13 = 16 - 52 ∧ (16:ℝ) - 52 = -36 ∧
    ∀ w : ℂ, w ^ 2 = -36 ↔ w = 6 * I ∨ w = -(6 * I) :=
  ⟨by norm_num, by norm_num, fun w => by rw [← (matura2a 0).2.1, sq_eq_sq_iff_eq_or_eq_neg]⟩
/-- Naloga 2 b): z₁ = 2 + 3i je rešitev s pozitivnim, z₂ = 2 − 3i z negativnim imaginarnim delom; z₂ = z̄₁, točki sta
zrcalni čez realno os.
trditev: MAT-SS-2/kompleksna-stevila#matura2-lega
besedilo: »b) $z_1 = 2 + 3i$ je točka $(2, 3)$, $z_2 = 2 - 3i$ je točka $(2, -3)$. Števili sta konjugirani, $z_2 = \bar{z}_1$, zato sta točki zrcalni glede na realno os.« -/
theorem matura2_lega : (∀ x : ℂ, (x ^ 2 - 4 * x + 13 = 0 ∧ 0 < x.im) ↔ x = 2 + 3 * I) ∧
    ((2 + 3 * I : ℂ).re = 2 ∧ (2 + 3 * I : ℂ).im = 3) ∧ ((2 - 3 * I : ℂ).re = 2 ∧ (2 - 3 * I : ℂ).im = -3) ∧
    2 - 3 * I = conj (2 + 3 * I) ∧ (((2 + 3 * I) + (2 - 3 * I)) / 2 : ℂ) = 2 ∧
    ∀ r : ℝ, ‖(2 - 3 * I : ℂ) - r‖ = ‖(2 + 3 * I : ℂ) - r‖ := by
  refine ⟨fun x => ?_, matura2b.1, matura2b.2.1, matura2b.2.2.1.symm, by ring, fun r => ?_⟩
  · rw [(matura2a x).2.2.2]
    constructor
    · rintro ⟨h | h, hp⟩
      · exact h
      · rw [h] at hp; norm_num at hp
    · intro h; exact ⟨Or.inl h, by rw [h]; norm_num⟩
  · rw [← matura2b.2.2.1]; exact (zrcalna _).2.2.2 r
/-- Naloga 2 b): |z₁| = |z₂| = √(2² + 3²) = √13; zrcaljenje čez realno os ohrani razdaljo do izhodišča.
trditev: MAT-SS-2/kompleksna-stevila#matura2-abs
besedilo: »b) $|z_1| = |z_2| = \sqrt{2^2 + 3^2} = \sqrt{13}$; zrcaljenje razdalje od izhodišča ne spremeni.« -/
theorem matura2_abs : ‖(2 + 3 * I : ℂ)‖ = ‖(2 - 3 * I : ℂ)‖ ∧ ‖(2 - 3 * I : ℂ)‖ = √(2 ^ 2 + 3 ^ 2) ∧
    √((2:ℝ) ^ 2 + 3 ^ 2) = √13 ∧ ∀ z : ℂ, ‖conj z‖ = ‖z‖ :=
  ⟨by rw [matura2b.2.2.2.1, matura2b.2.2.2.2], by rw [matura2b.2.2.2.2]; norm_num, by norm_num, norm_conj⟩
/-- Naloga 2 c): števec in imenovalec po razširitvi z 2 + 3i.
trditev: MAT-SS-2/kompleksna-stevila#matura2-razsiritev
besedilo: »c) Ulomek razširimo s številom $2 + 3i$, ki je konjugirano imenovalcu: števec $(2 + 3i)^2 = 4 + 12i + 9i^2 = -5 + 12i$, imenovalec $(2 - 3i)(2 + 3i) = 4 + 9 = 13$.« -/
theorem matura2_razsiritev : conj (2 - 3 * I) = 2 + 3 * I ∧ (2 + 3 * I : ℂ) ^ 2 = 4 + 12 * I + 9 * I ^ 2 ∧
    (4 + 12 * I + 9 * I ^ 2 : ℂ) = -5 + 12 * I ∧ (2 - 3 * I) * (2 + 3 * I) = (4 + 9 : ℂ) ∧ (4 + 9 : ℂ) = 13 :=
  ⟨Complex.ext (by simp) (by simp), matura2c.1, matura2c.2.1, matura2c.2.2.1, by norm_num⟩
/-- Naloga 2 c): količnik.
trditev: MAT-SS-2/kompleksna-stevila#matura2-kolicnik
besedilo: »c) $\dfrac{z_1}{z_2} = \dfrac{-5 + 12i}{13} = -\dfrac{5}{13} + \dfrac{12}{13}\,i$.« -/
theorem matura2_kolicnik : (2 + 3 * I) / (2 - 3 * I) = ((-5 + 12 * I) / 13 : ℂ) ∧
    ((-5 + 12 * I) / 13 : ℂ) = -(5 / 13) + 12 / 13 * I := ⟨matura2c.2.2.2.1, by ring⟩
/-- Naloga 2 c): |z₁/z₂| = √(25 + 144)/13 = 13/13 = 1 in |z₁|/|z₂| = √13/√13 = 1.
trditev: MAT-SS-2/kompleksna-stevila#matura2-abs-kolicnika
besedilo: »c) $\left|\dfrac{z_1}{z_2}\right| = \dfrac{\sqrt{25 + 144}}{13} = \dfrac{13}{13} = 1$. To se ujema z $\dfrac{|z_1|}{|z_2|} = \dfrac{\sqrt{13}}{\sqrt{13}} = 1$.« -/
theorem matura2_abs_kolicnika : ‖(2 + 3 * I : ℂ) / (2 - 3 * I)‖ = √(25 + 144) / 13 ∧ √((25:ℝ) + 144) / 13 = 13 / 13 ∧
    (13:ℝ) / 13 = 1 ∧ ‖(2 + 3 * I : ℂ)‖ / ‖(2 - 3 * I : ℂ)‖ = √13 / √13 ∧ √(13:ℝ) / √13 = 1 := by
  obtain ⟨_, _, _, _, _, _, h7, h8⟩ := matura2c
  exact ⟨by rw [h8, h7]; norm_num, h7, by norm_num, by rw [matura2b.2.2.2.1, matura2b.2.2.2.2],
    div_self (by positivity)⟩

/-! ## Drugače -/
/-- Z analogijo: (1 + 2√5) + (3 − √5) = 4 + √5 in (1 + 2i) + (3 − i) = 4 + i; (3 + √5)(3 − √5) = 9 − 5 = 4 in (3 + i)(3 −
i) = 9 − i² = 10; √5 leži med 2 in 3, i pa ni realno število.
trditev: MAT-SS-2/kompleksna-stevila#analogija
besedilo: »$(3 + \sqrt{5})(3 - \sqrt{5}) = 9 - 5 = 4$ in $(3 + i)(3 - i) = 9 - i^2 = 10$.« -/
theorem analogija : (1 + 2 * √5) + (3 - √(5:ℝ)) = 4 + √5 ∧ (1 + 2 * I) + (3 - I) = (4 + I : ℂ) ∧
    (3 + √5) * (3 - √(5:ℝ)) = 9 - 5 ∧ (9:ℝ) - 5 = 4 ∧ (3 + I) * (3 - I) = (9 - I ^ 2 : ℂ) ∧ (9 - I ^ 2 : ℂ) = 10 ∧
    2 < √(5:ℝ) ∧ √(5:ℝ) < 3 ∧ ∀ r : ℝ, (r:ℂ) ≠ I := by
  refine ⟨by ring, by ring, by linear_combination -(Real.sq_sqrt (show (0:ℝ) ≤ 5 by norm_num)), by norm_num, by ring,
    by rw [I_sq]; norm_num, (Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num),
    i_ni_realno.1⟩
/-- Iz vsakdanjega življenja: |400 + 30i| = √(400² + 30²) ≈ 401 km/h; impedanca |30 + 40i| = √(30² + 40²) = 50 Ω.
trditev: MAT-SS-2/kompleksna-stevila#vsakdan
besedilo: »Za upor $30\,\Omega$ in imaginarni del $40\,\Omega$ je velikost impedance $\sqrt{30^2 + 40^2}\,\Omega = 50\,\Omega$, torej ravno absolutna vrednost.« -/
theorem vsakdan : ‖(400 + 30 * I : ℂ)‖ = √(400 ^ 2 + 30 ^ 2) ∧ 400.5 < √((400:ℝ) ^ 2 + 30 ^ 2) ∧
    √((400:ℝ) ^ 2 + 30 ^ 2) < 401.5 ∧ ‖(30 + 40 * I : ℂ)‖ = √(30 ^ 2 + 40 ^ 2) ∧ √((30:ℝ) ^ 2 + 40 ^ 2) = 50 := by
  have e1 : (400 + 30 * I : ℂ) = ((400:ℝ):ℂ) + ((30:ℝ):ℂ) * I := by push_cast; ring
  have e2 : (30 + 40 * I : ℂ) = ((30:ℝ):ℂ) + ((40:ℝ):ℂ) * I := by push_cast; ring
  refine ⟨by rw [e1, abs_ab], (Real.lt_sqrt (by norm_num)).mpr (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num),
    by rw [e2, abs_ab], ?_⟩
  rw [show (30:ℝ) ^ 2 + 40 ^ 2 = 50 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
/-- Bolj natančno: urejeni pari – (a, b)(c, d) = (ac − bd, ad + bc) je natanko množenje v C (Re in Im zmnožka); (0, 1)(0,
1) = (−1, 0), torej i² = −1.
trditev: MAT-SS-2/kompleksna-stevila#urejeni-pari
besedilo: »Po pravilu je $(0, 1) \cdot (0, 1) = (-1, 0)$, torej $i^2 = -1$.« -/
theorem urejeni_pari (z w : ℂ) : (z * w).re = z.re * w.re - z.im * w.im ∧ (z * w).im = z.re * w.im + z.im * w.re ∧
    (I * I).re = -1 ∧ (I * I).im = 0 ∧ I.re = 0 ∧ I.im = 1 := by
  refine ⟨mul_re z w, mul_im z w, by simp, by simp, by simp, by simp⟩
/-- Bolj natančno: conj(z₁ + z₂) = z̄₁ + z̄₂, conj(z₁z₂) = z̄₁z̄₂, |z₁z₂|² = |z₁|²|z₂|².
trditev: MAT-SS-2/kompleksna-stevila#konjugiranje-lastnosti
besedilo: »Z računom preveriš, da velja $\overline{z_1 + z_2} = \bar{z}_1 + \bar{z}_2$ in $\overline{z_1 \cdot z_2} = \bar{z}_1 \cdot \bar{z}_2$. Od tod sledi pravilo za absolutno vrednost produkta: $|z_1 z_2|^2 = z_1 z_2 \cdot \bar{z}_1 \bar{z}_2 = \left(z_1 \bar{z}_1\right)\left(z_2 \bar{z}_2\right) = |z_1|^2 |z_2|^2$.« -/
theorem konjugiranje_lastnosti (z w : ℂ) : conj (z + w) = conj z + conj w ∧ conj (z * w) = conj z * conj w ∧
    ‖z * w‖ ^ 2 = ‖z‖ ^ 2 * ‖w‖ ^ 2 :=
  ⟨map_add conj z w, map_mul conj z w, by rw [norm_mul, mul_pow]⟩
/-- Bolj natančno: kompleksnih števil ne urejamo – ni množice »pozitivnih« števil, ki bi vsebovala kvadrat vsakega
neničelnega števila, bila zaprta za vsoto in ne bi vsebovala 0 (1 = 1² in −1 = i² bi bili pozitivni, torej tudi 0).
trditev: MAT-SS-2/kompleksna-stevila#ni-urejanja
besedilo: »Če bi za kompleksna števila veljala ista pravila urejanja, bi bila pozitivna $1 = 1^2$ in $-1 = i^2$, zato tudi njuna vsota $0$, kar ni mogoče.« -/
theorem ni_urejanja : ¬ ∃ P : Set ℂ, (∀ z : ℂ, z ≠ 0 → z ^ 2 ∈ P) ∧ (∀ a ∈ P, ∀ b ∈ P, a + b ∈ P) ∧ (0:ℂ) ∉ P := by
  rintro ⟨P, hsq, hadd, h0⟩
  have h1 : (1:ℂ) ∈ P := by simpa using hsq 1 one_ne_zero
  have h2 : (-1:ℂ) ∈ P := by simpa [I_sq] using hsq I I_ne_zero
  exact h0 (by simpa using hadd 1 h1 (-1) h2)
/-- Z analogijo: (√5)² = 5 in i² = −1; produkta (a + b√5)(c + d√5) in (a + bi)(c + di) se razlikujeta le v tem pravilu.
trditev: MAT-SS-2/kompleksna-stevila#analogija-pravilo
besedilo: »Pri korenih si računal z izrazi, kot je $3 + 2\sqrt{5}$. S $\sqrt{5}$ si ravnal kot s črko in šele na koncu upošteval $\left(\sqrt{5}\right)^2 = 5$. S številom $i$ ravnaš enako, le pravilo je $i^2 = -1$.« -/
theorem analogija_pravilo (a b c d : ℝ) : √(5:ℝ) ^ 2 = 5 ∧ I ^ 2 = -1 ∧
    (a + b * √5) * (c + d * √5) = (a * c + b * d * 5) + (a * d + b * c) * √5 ∧
    ((a:ℂ) + b * I) * (c + d * I) = (a * c + b * d * (-1)) + (a * d + b * c) * I := by
  have h5 : √(5:ℝ) ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  exact ⟨h5, I_sq, by linear_combination (b * d) * h5, by linear_combination (b * d : ℂ) * I_sq⟩
/-- Z analogijo: seštevanje istovrstnih členov.
trditev: MAT-SS-2/kompleksna-stevila#analogija-sestevanje
besedilo: »**Seštevanje.** Kot $(1 + 2\sqrt{5}) + (3 - \sqrt{5}) = 4 + \sqrt{5}$ velja tudi $(1 + 2i) + (3 - i) = 4 + i$. Združiš istovrstne člene.« -/
theorem analogija_sestevanje : (1 + 2 * √5) + (3 - √(5:ℝ)) = 4 + √5 ∧ (1 + 2 * I) + (3 - I) = (4 + I : ℂ) :=
  ⟨by ring, by ring⟩
/-- Bolj natančno: pari (a, b) z množenjem (ac − bd, ad + bc) in seštevanjem po komponentah so natanko ℂ (par (a, b) je
število a + bi).
trditev: MAT-SS-2/kompleksna-stevila#pari-mnozenje
besedilo: »$$(a, b) \cdot (c, d) = (ac - bd,\ ad + bc).$$« -/
theorem pari_mnozenje (a b c d : ℝ) : (⟨a, b⟩ * ⟨c, d⟩ : ℂ) = ⟨a * c - b * d, a * d + b * c⟩ ∧
    (⟨a, b⟩ + ⟨c, d⟩ : ℂ) = ⟨a + c, b + d⟩ ∧ (⟨a, b⟩ : ℂ) = a + b * I :=
  ⟨Complex.ext (by simp) (by simp), Complex.ext (by simp) (by simp), Complex.ext (by simp) (by simp)⟩

/-! ## Preveri se -/
/-- Preveri se, 1: za z = 4 − 7i je Re z = 4, Im z = −7 (ne −7i), z̄ = 4 + 7i, |z| = √(16 + 49) = √65.
trditev: MAT-SS-2/kompleksna-stevila#preveri1
besedilo: »$|z| = \sqrt{4^2 + (-7)^2} = \sqrt{16 + 49} = \sqrt{65}$« -/
theorem preveri1 : (4 - 7 * I : ℂ).re = 4 ∧ (4 - 7 * I : ℂ).im = -7 ∧ conj (4 - 7 * I : ℂ) = 4 + 7 * I ∧
    ‖(4 - 7 * I : ℂ)‖ = √(4 ^ 2 + (-7) ^ 2) ∧ √((4:ℝ) ^ 2 + (-7) ^ 2) = √(16 + 49) ∧ √((16:ℝ) + 49) = √65 := by
  have e : (4 - 7 * I : ℂ) = ((4:ℝ):ℂ) + ((-7:ℝ):ℂ) * I := by push_cast; ring
  refine ⟨by simp, by simp, ?_, by rw [e, abs_ab], by norm_num, by norm_num⟩
  simp [map_sub, map_mul, conj_I, map_ofNat]
/-- Preveri se, 2: (2 − i)² = 4 − 4i + i² = 4 − 4i − 1 = 3 − 4i (ne 5, ne 5 − 4i, ne 3 + 4i).
trditev: MAT-SS-2/kompleksna-stevila#preveri2
besedilo: »$(2 - i)^2 = 4 - 4i + i^2 = 4 - 4i - 1 = 3 - 4i$« -/
theorem preveri2 : (2 - I : ℂ) ^ 2 = 4 - 4 * I + I ^ 2 ∧ (4 - 4 * I + I ^ 2 : ℂ) = 4 - 4 * I - 1 ∧
    (4 - 4 * I - 1 : ℂ) = 3 - 4 * I ∧ (3 - 4 * I : ℂ) ≠ 5 ∧ (3 - 4 * I : ℂ) ≠ 5 - 4 * I ∧ (3 - 4 * I : ℂ) ≠ 3 + 4 * I := by
  refine ⟨by ring, by rw [I_sq]; ring, by ring, ?_, ?_, ?_⟩ <;> intro h
  · have := congrArg Complex.re h; norm_num at this
  · have := congrArg Complex.re h; norm_num at this
  · have := congrArg Complex.im h; norm_num at this
/-- Preveri se, 3: (1 − 2i)(1 + 2i) = 1 − 4i² = 1 + 4 = 5 (realno), zato (3 + 4i)/(1 − 2i) = (−5 + 10i)/5 = −1 + 2i.
trditev: MAT-SS-2/kompleksna-stevila#preveri3
besedilo: »$(1 - 2i)(1 + 2i) = 1^2 + 2^2 = 5$. Produkt števila s konjugiranim je realen, zato je $\dfrac{3 + 4i}{1 - 2i} = \dfrac{-5 + 10i}{5} = -1 + 2i$.« -/
theorem preveri3 : (1 - 2 * I) * (1 + 2 * I) = (1 - 4 * I ^ 2 : ℂ) ∧ (1 - 4 * I ^ 2 : ℂ) = 5 ∧
    (3 + 4 * I) / (1 - 2 * I) = ((-5 + 10 * I) / 5 : ℂ) ∧ ((-5 + 10 * I) / 5 : ℂ) = -1 + 2 * I := by
  have hne : (1 - 2 * I : ℂ) ≠ 0 := by intro h; have := congrArg Complex.re h; simp at this
  refine ⟨by ring, by rw [I_sq]; norm_num, ?_, by ring⟩
  rw [div_eq_div_iff hne (by norm_num)]; linear_combination (20 : ℂ) * I_sq
/-- Preveri se, 4: (2 + 3i)(1 − i) = 2 − 2i + 3i − 3i² = 2 + i − 3i² = 2 + i + 3 = 5 + i; korak (3) 2 + i − 3 je napačen.
trditev: MAT-SS-2/kompleksna-stevila#preveri4
besedilo: »Ker je $i^2 = -1$, je $-3i^2 = +3$. Pravilno je $2 + i + 3 = 5 + i$.« -/
theorem preveri4 : (2 + 3 * I) * (1 - I) = (2 - 2 * I + 3 * I - 3 * I ^ 2 : ℂ) ∧
    (2 - 2 * I + 3 * I - 3 * I ^ 2 : ℂ) = 2 + I - 3 * I ^ 2 ∧ (2 + I - 3 * I ^ 2 : ℂ) = 2 + I + 3 ∧
    (2 + I + 3 : ℂ) = 5 + I ∧ (2 + I - 3 * I ^ 2 : ℂ) ≠ 2 + I - 3 := by
  refine ⟨by ring, by ring, by rw [I_sq]; ring, by ring, ?_⟩
  rw [I_sq]; intro h; have := congrArg Complex.re h; simp at this; norm_num at this
/-- Preveri se, 5: |−6 + 8i| = √((−6)² + 8²) = √(36 + 64) = √100 = 10 km; napačni odgovori 6 + 8 = 14, −6 + 8 = 2, √28 ≈
5,29.
trditev: MAT-SS-2/kompleksna-stevila#preveri5
besedilo: »$|-6 + 8i| = \sqrt{(-6)^2 + 8^2} = \sqrt{36 + 64} = \sqrt{100} = 10$« -/
theorem preveri5 : ‖(-6 + 8 * I : ℂ)‖ = √((-6) ^ 2 + 8 ^ 2) ∧ √((-6:ℝ) ^ 2 + 8 ^ 2) = √(36 + 64) ∧
    √((36:ℝ) + 64) = √100 ∧ √(100:ℝ) = 10 ∧ 5.285 < √(28:ℝ) ∧ √(28:ℝ) < 5.295 ∧
    (6:ℝ) + 8 = 14 ∧ (-6:ℝ) + 8 = 2 := by
  have e : (-6 + 8 * I : ℂ) = ((-6:ℝ):ℂ) + ((8:ℝ):ℂ) * I := by push_cast; ring
  refine ⟨by rw [e, abs_ab], by norm_num, by norm_num, ?_, (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num), by norm_num, by norm_num⟩
  rw [show (100:ℝ) = 10 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
/-- Preveri se, 6: z₁ = 2 + 3i, z₂ = 4 − i, z₁ − z₂ = −2 + 4i, imaginarni del 4 (z₂ − z₁ ima −4, vsota ima 2).
trditev: MAT-SS-2/kompleksna-stevila#preveri6
besedilo: »Z risbe: $z_1 = 2 + 3i$, $z_2 = 4 - i$. Razlika je $z_1 - z_2 = -2 + 4i$, zato je imaginarni del $4$. Grafično: puščica od $z_2$ do $z_1$ gre $2$ enoti levo in $4$ enote navzgor.« -/
theorem preveri6 : (2 + 3 * I) - (4 - I) = (-2 + 4 * I : ℂ) ∧ ((2 + 3 * I) - (4 - I) : ℂ).im = 4 ∧
    ((4 - I) - (2 + 3 * I) : ℂ).im = -4 ∧ ((2 + 3 * I) + (4 - I) : ℂ).im = 2 := by
  refine ⟨by ring, ?_, ?_, ?_⟩ <;> simp <;> norm_num
/-- Preveri se, 7: 1/(1 − 2i) = (1 + 2i)/((1 − 2i)(1 + 2i)) = (1 + 2i)/5 = 1/5 + 2/5 i, b = 0,4. Napačni odgovori: z v
števcu, (1 − 2i)/5, da b = −0,4; brez deljenja s 5 je b = 2 (1 + 2i); deljenje po členih 1/1 + 1/(−2) i da b = −0,5.
trditev: MAT-SS-2/kompleksna-stevila#preveri7
besedilo: »$\dfrac{1}{1 - 2i} = \dfrac{1 + 2i}{(1 - 2i)(1 + 2i)} = \dfrac{1 + 2i}{5} = \dfrac{1}{5} + \dfrac{2}{5}\,i$, torej $b = 0{,}4$.« -/
theorem preveri7 : 1 / (1 - 2 * I : ℂ) = (1 + 2 * I) / 5 ∧ ((1 + 2 * I) / 5 : ℂ) = 1 / 5 + 2 / 5 * I ∧
    (1 / (1 - 2 * I : ℂ)).im = 0.4 ∧ ((1 - 2 * I) / 5 : ℂ).im = -0.4 ∧ (1 + 2 * I : ℂ).im = 2 ∧
    ((1:ℂ) / 1 + 1 / (-2) * I).im = -0.5 := by
  have hne : (1 - 2 * I : ℂ) ≠ 0 := by intro h; have := congrArg Complex.re h; simp at this
  have e : 1 / (1 - 2 * I : ℂ) = (1 + 2 * I) / 5 := by
    rw [div_eq_div_iff hne (by norm_num)]; linear_combination (4 : ℂ) * I_sq
  refine ⟨e, by ring, ?_, ?_, ?_, ?_⟩
  · rw [e]; simp; norm_num
  · simp; norm_num
  · simp
  · simp; norm_num
/-- Preveri se, 8: če ima x² + px + q = 0 z realnima p, q rešitev 2 + 5i, je p = −4 in q = 29 = (2 + 5i)(2 − 5i) = 2² +
5²; (x − 2 − 5i)(x − 2 + 5i) = x² − 4x + 29.
trditev: MAT-SS-2/kompleksna-stevila#preveri8
besedilo: »Ker sta koeficienta realna, je druga rešitev konjugirana, $x_2 = 2 - 5i$. Velja $(x - 2 - 5i)(x - 2 + 5i) = x^2 - 4x + 29$, zato je $q = (2 + 5i)(2 - 5i) = 2^2 + 5^2 = 29$.« -/
theorem preveri8 (p q : ℝ) (h : (2 + 5 * I : ℂ) ^ 2 + p * (2 + 5 * I) + q = 0) : p = -4 ∧ q = 29 ∧
    (2 + 5 * I) * (2 - 5 * I) = (2 ^ 2 + 5 ^ 2 : ℂ) ∧ ∀ x : ℂ, (x - 2 - 5 * I) * (x - 2 + 5 * I) = x ^ 2 - 4 * x + 29 := by
  have hre := congrArg Complex.re h
  have him := congrArg Complex.im h
  simp [sq] at hre him
  have hp : p = -4 := by linarith
  refine ⟨hp, by rw [hp] at hre; linarith, by linear_combination (-25 : ℂ) * I_sq,
    fun x => by linear_combination (-25 : ℂ) * I_sq⟩
/-- Predpostavke trditve `preveri8` se dajo izpolniti. -/
example : (2 + 5 * I : ℂ) ^ 2 + ((-4:ℝ):ℂ) * (2 + 5 * I) + ((29:ℝ):ℂ) = 0 := by
  push_cast; linear_combination (25 : ℂ) * I_sq
/-- Predpostavke trditve `preveri8` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 + 5 * I : ℂ) ^ 2 + ((-4:ℝ):ℂ) * (2 + 5 * I) + ((29:ℝ):ℂ) = 0 := by
    push_cast; linear_combination (25 : ℂ) * I_sq
  preveri8 (h := w)
/-- Preveri se, 1 (razlaga): Im(4 − 7i) = −7, ne −7i (−7i ni realno število).
trditev: MAT-SS-2/kompleksna-stevila#preveri1-im
besedilo: »Imaginarni del je realno število pred $i$, s predznakom vred: $\mathrm{Im}\,z = -7$, ne $-7i$.« -/
theorem preveri1_im : (4 - 7 * I : ℂ).im = -7 ∧ ∀ r : ℝ, (r:ℂ) ≠ -7 * I :=
  ⟨by simp, fun r => (razlicni _ _).mpr (Or.inr (by simp))⟩
/-- Preveri se, 2: napačna pot z i² = 1 da 4 − 4i + 1 = 5 − 4i; prava vrednost je 3 − 4i.
trditev: MAT-SS-2/kompleksna-stevila#preveri2-i2
besedilo: »Upošteval si $i^2 = 1$. Ker je $i^2 = -1$, je $4 - 4i + i^2 = 3 - 4i$.« -/
theorem preveri2_i2 : (4 - 4 * I + 1 : ℂ) = 5 - 4 * I ∧ I ^ 2 = -1 ∧ (2 - I) ^ 2 = 4 - 4 * I + I ^ 2 ∧
    4 - 4 * I + I ^ 2 = 3 - 4 * I ∧ (2 - I) ^ 2 ≠ 5 - 4 * I := by
  have e : 4 - 4 * I + I ^ 2 = 3 - 4 * I := by rw [I_sq]; ring
  have e' : (2 - I) ^ 2 = 4 - 4 * I + I ^ 2 := by ring
  exact ⟨by ring, I_sq, e', e, by rw [e', e]; exact preveri2.2.2.2.2.1⟩
/-- Preveri se, 2: mešani člen je −4i, imaginarni del števila 2 − i je −1; odgovor 3 + 4i ni pravi.
trditev: MAT-SS-2/kompleksna-stevila#preveri2-mesani
besedilo: »Mešani člen $2 \cdot 2 \cdot (-i) = -4i$ je negativen, ker je imaginarni del števila $2 - i$ enak $-1$.« -/
theorem preveri2_mesani : 2 * 2 * (-I) = -4 * I ∧ (-4 * I : ℂ).im < 0 ∧ (2 - I : ℂ).im = -1 ∧
    (2 - I) ^ 2 = 2 ^ 2 + 2 * 2 * (-I) + (-I) ^ 2 ∧ (2 - I) ^ 2 ≠ 3 + 4 * I := by
  refine ⟨by ring, by simp, by simp, by ring, ?_⟩
  rw [preveri2.1, preveri2.2.1, preveri2.2.2.1]; exact preveri2.2.2.2.2.2
/-- Preveri se, 3: napačna pot z i² = 1 da 1 − 4 = −3, pravilno je 1 − 4i² = 1 + 4 = 5.
trditev: MAT-SS-2/kompleksna-stevila#preveri3-i2
besedilo: »Upošteval si $i^2 = 1$. Pravilno je $(1 - 2i)(1 + 2i) = 1 - 4i^2 = 1 + 4 = 5$.« -/
theorem preveri3_i2 : (1:ℂ) - 4 * 1 = -3 ∧ I ^ 2 = -1 ∧ (1 - 2 * I) * (1 + 2 * I) = 1 - 4 * I ^ 2 ∧
    1 - 4 * I ^ 2 = 1 + 4 ∧ (1:ℂ) + 4 = 5 ∧ (1 - 2 * I) * (1 + 2 * I) ≠ -3 := by
  refine ⟨by norm_num, I_sq, by ring, by rw [I_sq]; ring, by norm_num, ?_⟩
  rw [preveri3.1, preveri3.2.1]; norm_num
/-- Preveri se, 4: korak (2) je pravilen.
trditev: MAT-SS-2/kompleksna-stevila#preveri4-korak2
besedilo: »Korak je pravilen: $-2i + 3i = i$.« -/
theorem preveri4_korak2 : -2 * I + 3 * I = I ∧ 2 - 2 * I + 3 * I - 3 * I ^ 2 = 2 + I - 3 * I ^ 2 := ⟨by ring, by ring⟩
/-- Preveri se, 4: korak (4) sledi iz koraka (3), a rezultat −1 + i ni pravi produkt, ker je napačen že korak (3).
trditev: MAT-SS-2/kompleksna-stevila#preveri4-korak4
besedilo: »Korak (4) pravilno nadaljuje korak (3), saj je $2 - 3 = -1$. Napaka je nastala prej.« -/
theorem preveri4_korak4 : (2:ℂ) - 3 = -1 ∧ 2 + I - 3 = -1 + I ∧ 2 + I - 3 * I ^ 2 ≠ 2 + I - 3 ∧
    (2 + 3 * I) * (1 - I) ≠ -1 + I := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := preveri4
  exact ⟨by norm_num, by ring, h5, by rw [h1, h2, h3, h4]; exact (razlicni _ _).mpr (Or.inl (by simp; norm_num))⟩
/-- Preveri se, 5: (−6)² je 36, ne −36; napačna pot da √(−36 + 64) = √28 ≈ 5,29, prava razdalja je 10.
trditev: MAT-SS-2/kompleksna-stevila#preveri5-kvadrat
besedilo: »Računal si $(-6)^2 = -36$ in dobil $\sqrt{-36 + 64} = \sqrt{28}$. Kvadrat negativnega števila je pozitiven.« -/
theorem preveri5_kvadrat : √((-36:ℝ) + 64) = √28 ∧ |√(28:ℝ) - 5.29| < 0.005 ∧ (-6:ℝ) ^ 2 = 36 ∧ (-6:ℝ) ^ 2 ≠ -36 ∧
    (∀ r : ℝ, r < 0 → 0 < r ^ 2) ∧ ‖(-6 + 8 * I : ℂ)‖ ≠ √28 := by
  obtain ⟨h1, h2, h3, h4, h5, h6, _⟩ := preveri5
  exact ⟨by norm_num, abs_lt.mpr ⟨by linarith, by linarith⟩, by norm_num, by norm_num, fun r hr => by nlinarith,
    by rw [h1, h2, h3, h4]; intro h; linarith⟩
example := preveri5_kvadrat.2.2.2.2.1 (-6) (by norm_num)
/-- Preveri se, 6: 2 je imaginarni del vsote, imaginarni del razlike je 4.
trditev: MAT-SS-2/kompleksna-stevila#preveri6-vsota
besedilo: »To je imaginarni del vsote, $3 + (-1)$. Pri razliki odšteješ: $3 - (-1) = 4$« -/
theorem preveri6_vsota : ((2 + 3 * I) + (4 - I) : ℂ).im = 3 + (-1) ∧ (3:ℝ) + (-1) = 2 ∧
    ((2 + 3 * I) - (4 - I) : ℂ).im = 3 - (-1) ∧ (3:ℝ) - (-1) = 4 := by
  refine ⟨by simp, by norm_num, by simp, by norm_num⟩
/-- Preveri se, 7: z v števcu namesto z̄ da (1 − 2i)/5 z imaginarnim delom −0,4, a to ni obratna vrednost.
trditev: MAT-SS-2/kompleksna-stevila#preveri7-konj
besedilo: »V števec si napisal $z$ namesto konjugiranega števila $\bar{z} = 1 + 2i$.« -/
theorem preveri7_konj : conj (1 - 2 * I) = 1 + 2 * I ∧ ((1 - 2 * I) / 5 : ℂ).im = -0.4 ∧
    1 / (1 - 2 * I) ≠ (1 - 2 * I) / 5 ∧ 1 / (1 - 2 * I) = conj (1 - 2 * I) / 5 := by
  obtain ⟨h1, _, h3, h4, _⟩ := preveri7
  have hc : conj (1 - 2 * I) = 1 + 2 * I := Complex.ext (by simp) (by simp)
  exact ⟨hc, h4, (razlicni _ _).mpr (Or.inr (by rw [h3, h4]; norm_num)), by rw [hc, h1]⟩
/-- Preveri se, 7: brez deljenja z z · z̄ = 1 + 4 = 5 dobiš 1 + 2i z imaginarnim delom 2, pravi je 0,4.
trditev: MAT-SS-2/kompleksna-stevila#preveri7-deljenje
besedilo: »Pozabil si deliti z $z \cdot \bar{z} = 1 + 4 = 5$.« -/
theorem preveri7_deljenje : (1 - 2 * I) * conj (1 - 2 * I) = 1 + 4 ∧ (1:ℂ) + 4 = 5 ∧ (conj (1 - 2 * I)).im = 2 ∧
    (1 / (1 - 2 * I)).im = 0.4 ∧ (1 / (1 - 2 * I)).im ≠ 2 := by
  refine ⟨?_, by norm_num, by simp, preveri7.2.2.1, by rw [preveri7.2.2.1]; norm_num⟩
  rw [preveri7_konj.1]; linear_combination (-4 : ℂ) * I_sq
/-- Preveri se, 8: z i² = 1 dobiš 4 − 25 = −21, pravilno je 4 − 25i² = 4 + 25 = 29.
trditev: MAT-SS-2/kompleksna-stevila#preveri8-i2
besedilo: »Računal si $(2 + 5i)(2 - 5i) = 4 - 25$, kot da bi bilo $i^2 = 1$. Pravilno je $4 - 25i^2 = 4 + 25$.« -/
theorem preveri8_i2 : (4:ℂ) - 25 = -21 ∧ (2 + 5 * I) * (2 - 5 * I) = 4 - 25 * I ^ 2 ∧ 4 - 25 * I ^ 2 = 4 + 25 ∧
    (2 + 5 * I) * (2 - 5 * I) ≠ -21 := by
  have e : (2 + 5 * I) * (2 - 5 * I) = 4 - 25 * I ^ 2 := by ring
  have e' : 4 - 25 * I ^ 2 = 4 + 25 := by rw [I_sq]; ring
  exact ⟨by norm_num, e, e', by rw [e, e']; norm_num⟩
/-- Preveri se, 8: −4 je koeficient p, enačba je x² − 4x + 29 = 0, prosti člen q je 29 ≠ −4.
trditev: MAT-SS-2/kompleksna-stevila#preveri8-p
besedilo: »To je koeficient $p$ (enačba je $x^2 - 4x + 29 = 0$). Sprašujemo po prostem členu $q$.« -/
theorem preveri8_p (p q : ℝ) (h : (2 + 5 * I : ℂ) ^ 2 + p * (2 + 5 * I) + q = 0) : p = -4 ∧
    (∀ x : ℂ, x ^ 2 + p * x + q = x ^ 2 - 4 * x + 29) ∧ q = 29 ∧ q ≠ -4 := by
  obtain ⟨hp, hq, _⟩ := preveri8 p q h
  exact ⟨hp, fun x => by rw [hp, hq]; push_cast; ring, hq, by rw [hq]; norm_num⟩
example := preveri8_p (p := -4) (q := 29) (h := by push_cast; linear_combination (25 : ℂ) * I_sq)
/-- RACUN (vse vrstice): i²³ = −i; 1/(2 − i) = 2/5 + i/5; (−4)² − 4 · 1 · 13 = −36; (x − 2 − 3i)(x − 2 + 3i) = x² − 4x +
13; (4 + √−36)/2 = 2 + 3i (√−36 = 6i, zapisano kot (4 + 6i)/2); (2 + 3i)² = −5 + 12i; (2 + 3i)/(2 − 3i) = −5/13 + 12i/13;
|2 + 3i| = √13; |−5/13 + 12i/13| = 1; (x − 2i)(x + 2i) = x² + 4; (3 + 2i) + (1 − 4i) = 4 − 2i; (3 + 2i) − (1 − 4i) = 2 +
6i; (3 + 2i) + (−1 + 4i) = 2 + 6i; 1/(3 + 4i) = 3/25 − 4i/25; 1/i = −i; (x − 3)² = x² − 6x + 9; (x − 3)² + 4 = x² − 6x +
13; (3 + 2i)² − 6(3 + 2i) + 13 = 0; (3i)² = −9; (x − 3 − 2i)(x − 3 + 2i) = x² − 6x + 13; (2 + 3i) − (4 − i) = −2 + 4i;
1/(1 − 2i) = 1/5 + 2i/5; (x − 2 − 5i)(x − 2 + 5i) = x² − 4x + 29.
pomozno -/
theorem racun (x : ℂ) : I ^ 23 = -I ∧ 1 / (2 - I) = (2 / 5 + I / 5 : ℂ) ∧ ((-4:ℝ) ^ 2 - 4 * 1 * 13 = -36) ∧
    (x - 2 - 3 * I) * (x - 2 + 3 * I) = x ^ 2 - 4 * x + 13 ∧ (6 * I) ^ 2 = (-36 : ℂ) ∧ (4 + 6 * I) / 2 = (2 + 3 * I : ℂ) ∧
    (2 + 3 * I : ℂ) ^ 2 = -5 + 12 * I ∧ (2 + 3 * I) / (2 - 3 * I) = (-5 / 13 + 12 * I / 13 : ℂ) ∧
    ‖(2 + 3 * I : ℂ)‖ = √13 ∧ ‖(-5 / 13 + 12 * I / 13 : ℂ)‖ = 1 ∧
    (x - 2 * I) * (x + 2 * I) = x ^ 2 + 4 ∧ (3 + 2 * I) + (1 - 4 * I) = (4 - 2 * I : ℂ) ∧
    (3 + 2 * I) - (1 - 4 * I) = (2 + 6 * I : ℂ) ∧ (3 + 2 * I) + (-1 + 4 * I) = (2 + 6 * I : ℂ) ∧
    1 / (3 + 4 * I) = (3 / 25 - 4 * I / 25 : ℂ) ∧ 1 / I = -I ∧ (x - 3) ^ 2 = x ^ 2 - 6 * x + 9 ∧
    (x - 3) ^ 2 + 4 = x ^ 2 - 6 * x + 13 ∧ (3 + 2 * I : ℂ) ^ 2 - 6 * (3 + 2 * I) + 13 = 0 ∧ (3 * I : ℂ) ^ 2 = -9 ∧
    (x - 3 - 2 * I) * (x - 3 + 2 * I) = x ^ 2 - 6 * x + 13 ∧ (2 + 3 * I) - (4 - I) = (-2 + 4 * I : ℂ) ∧
    1 / (1 - 2 * I) = (1 / 5 + 2 * I / 5 : ℂ) ∧ (x - 2 - 5 * I) * (x - 2 + 5 * I) = x ^ 2 - 4 * x + 29 := by
  have h2i : (2 - I : ℂ) ≠ 0 := by intro h; have := congrArg Complex.im h; simp at this
  have h23 : (2 - 3 * I : ℂ) ≠ 0 := by intro h; have := congrArg Complex.im h; simp at this
  have h34 : (3 + 4 * I : ℂ) ≠ 0 := by intro h; have := congrArg Complex.im h; simp at this
  have h12 : (1 - 2 * I : ℂ) ≠ 0 := by intro h; have := congrArg Complex.im h; simp at this
  have e1 : (2 + 3 * I : ℂ) = ((2:ℝ):ℂ) + ((3:ℝ):ℂ) * I := by push_cast; ring
  have e2 : (-5 / 13 + 12 * I / 13 : ℂ) = ((-5 / 13:ℝ):ℂ) + ((12 / 13:ℝ):ℂ) * I := by push_cast; ring
  have i23 : I ^ 23 = -I := by
    rw [show 23 = 4 * 5 + 3 by norm_num, pow_add, pow_mul, I_pow_four, one_pow, one_mul, I_pow_three]
  refine ⟨i23, ?_, by norm_num, by linear_combination (-9 : ℂ) * I_sq, by linear_combination (36 : ℂ) * I_sq,
    by ring, by linear_combination (9 : ℂ) * I_sq, ?_, ?_, ?_, by linear_combination (-4 : ℂ) * I_sq, by ring, by ring,
    by ring, ?_, by rw [one_div, inv_I], by ring, by ring, by linear_combination (4 : ℂ) * I_sq,
    by linear_combination (9 : ℂ) * I_sq, by linear_combination (-4 : ℂ) * I_sq, by ring, ?_,
    by linear_combination (-25 : ℂ) * I_sq⟩
  · rw [div_eq_iff h2i]; linear_combination (1 / 5 : ℂ) * I_sq
  · rw [div_eq_iff h23]; linear_combination (36 / 13 : ℂ) * I_sq
  · rw [e1, abs_ab]; norm_num
  · rw [e2, abs_ab]; norm_num
  · rw [div_eq_iff h34]; linear_combination (16 / 25 : ℂ) * I_sq
  · rw [div_eq_iff h12]; linear_combination (4 / 5 : ℂ) * I_sq
/-- Drugače, Bolj natančno: pari (a, 0) se obnašajo natanko kot realna števila: vložitev ℝ → ℂ, a ↦ a + 0i, je injektiven
homomorfizem kolobarjev (ohranja vsoto, produkt, 0 in 1); (0, 1) · (0, 1) = (−1, 0).
trditev: MAT-SS-2/kompleksna-stevila#pari-realni
besedilo: »Pari oblike $(a, 0)$ se obnašajo natanko kot realna števila, par $(0, 1)$ pa označimo z $i$.« -/
theorem pari_realni (a b : ℝ) : (((a + b : ℝ) : ℂ) = a + b ∧ ((a * b : ℝ) : ℂ) = a * b ∧ ((0:ℝ):ℂ) = 0 ∧
    ((1:ℝ):ℂ) = 1 ∧ (a:ℂ).im = 0) ∧ Function.Injective (Complex.ofRealHom : ℝ →+* ℂ) ∧ I * I = ((-1:ℝ):ℂ) :=
  ⟨⟨by push_cast; ring, by push_cast; ring, by simp, by simp, by simp⟩, Complex.ofReal_injective,
    by rw [I_mul_I]; push_cast; ring⟩

end Evklid.Lekcije.MAT_SS_2.KompleksnaStevila
