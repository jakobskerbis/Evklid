/-
vir: content/lessons/MAT-OS-8/mnozenje-izrazov.md
sha256: 5b70f9799b809bcda1aa7b8e963700c7075f1772c4c67ffd8a2c1fc3b4a3bbe3
Model: spremenljivke so realna števila (`ℝ`), izrazi so funkcije spremenljivk; »izraza sta enaka« pomeni
enakost za vsa števila (identiteta), »ni enako« pa, da enakost ne velja za vsa števila (pokazano z rešitvijo
ustrezne enačbe ali s protiprimerom). Količine so brez enot (km, m, m², cm², evri so le v docstringih).
Pot iz analogije je par (izbira za prvi del, izbira za drugi del), prva izbira je cesta (`inl`) ali vlak (`inr`), druga
avtobus (`inl`) ali kolo (`inr`); število poti je moč množice takih parov. List in legenda v Primeru 3 sta pravokotnika v
ℝ² s skupnim kotom, ploščina je Lebesgueova mera.
Ni v Leanu: pojmi (enočlenik, dvočlenik, podobni členi, koeficient, črkovni del) kot definicije in »štetje
produktov« (koliko členov ima razčlenjen produkt; dokazane so same identitete s štirimi oz. šestimi produkti);
risba s pravokotniki in simulacija (dokazane so ploščine delov kot računi); »popravki« v Pogostih napakah
(nasveti, npr. risanje lokov); zgodba o Tini in Mihi kot besedilo (dokazani so njeni računi);
Preveri se 5: da izraz res opiše plačilo (model besedila; dokazana je identiteta (n + 2)(c + 4) = nc + 4n + 2c + 8).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.MnozenjeIzrazov

open MeasureTheory Set

/-! ## Razlaga -/

/-- Razlaga, »Najprej s števili«: pri x = 250 je 4·(250 + 35) = 4·285 = 1140 in po delih
4·250 + 4·35 = 1000 + 140 = 1140; Mihov izraz da 4·250 + 35 = 1035.
trditev: MAT-OS-8/mnozenje-izrazov#stevila-250
besedilo: »To je $4 \cdot 250 + 4 \cdot 35 = 1000 + 140 = 1140$.« -/
theorem stevila_250 :
    (4 : ℝ) * (250 + 35) = 4 * 285 ∧ (4 : ℝ) * 285 = 1140 ∧ (4 : ℝ) * 250 + 4 * 35 = 1000 + 140 ∧
      (1000 : ℝ) + 140 = 1140 ∧ (4 : ℝ) * 250 + 35 = 1035 := by
  norm_num

/-- Razlaga, »Najprej s števili«: dnevna pot je 250 + 35 = 285, v štirih dneh (vsota štirih dnevnih poti) 4 · 285 = 1140.
trditev: MAT-OS-8/mnozenje-izrazov#stiri-dni
besedilo: »Dnevna pot je $250 + 35 = 285\,\text{km}$, v štirih dneh pa $4 \cdot 285 = 1140\,\text{km}$.« -/
theorem stiri_dni : (250 : ℝ) + 35 = 285 ∧ (∑ _dan ∈ Finset.range 4, ((250 : ℝ) + 35)) = 4 * 285 ∧
    (4 : ℝ) * 285 = 1140 := by norm_num

/-- Razlaga: vrednost Mihovega izraza 4x + 35 pri x = 250 je 4 · 250 + 35 = 1035, kar ni prava pot 4 · (250 + 35).
trditev: MAT-OS-8/mnozenje-izrazov#mihov-izraz
besedilo: »Mihov izraz pa pri $x = 250$ da $4 \cdot 250 + 35 = 1035$.« -/
theorem mihov_izraz : (fun x : ℝ => 4 * x + 35) 250 = 4 * 250 + 35 ∧ (4 : ℝ) * 250 + 35 = 1035 ∧
    (4 : ℝ) * 250 + 35 ≠ 4 * (250 + 35) := by norm_num

/-- Razlaga, »Premisli«: Miha se je zmotil za 1140 − 1035 = 105 = 3·35 km.
trditev: MAT-OS-8/mnozenje-izrazov#miha-razlika
besedilo: »Za $1140 - 1035 = 105$ kilometrov.« -/
theorem miha_razlika : (1140 : ℝ) - 1035 = 105 ∧ (3 : ℝ) * 35 = 105 := by norm_num

/-- Razlaga, »Posplošimo«: 4·(x + 35) = 4x + 140 za vsako število x.
trditev: MAT-OS-8/mnozenje-izrazov#stiri-krat
besedilo: »4 \cdot (x + 35) = 4x + 140« -/
theorem stiri_krat (x : ℝ) : 4 * (x + 35) = 4 * x + 140 := by ring

/-- Zakaj se tega učimo in Pogoste napake 1: Miha nima prav — 4(x + 35) = 4x + 35 ne velja za nobeno število
(razlika je vedno 105).
trditev: MAT-OS-8/mnozenje-izrazov#miha-nima-prav
besedilo: »Manjkajo tri vožnje po $35\,\text{km}$, $3 \cdot 35 = 105$.« -/
theorem miha_nima_prav (x : ℝ) : 4 * (x + 35) ≠ 4 * x + 35 ∧ 4 * (x + 35) - (4 * x + 35) = 105 := by
  constructor
  · intro h; linarith
  · ring

/-- Razlaga in Povzetek 1: zakon o razčlenjevanju a(b + c) = ab + ac in a(b − c) = ab − ac.
trditev: MAT-OS-8/mnozenje-izrazov#razclenjevanje
besedilo: »a(b + c) = ab + ac \qquad a(b - c) = ab - ac« -/
theorem razclenjevanje (a b c : ℝ) : a * (b + c) = a * b + a * c ∧ a * (b - c) = a * b - a * c :=
  ⟨mul_add a b c, mul_sub a b c⟩

/-- Razlaga in Povzetek 2: enočlenika množimo po koeficientih in spremenljivkah: 3x·2x = (3·2)(x·x) = 6x².
trditev: MAT-OS-8/mnozenje-izrazov#enoclenika
besedilo: »$3x \cdot 2x = 6x^2$, ker je $3 \cdot 2 = 6$ in $x \cdot x = x^2$« -/
theorem enoclenika (x : ℝ) : 3 * x * (2 * x) = (3 * 2) * (x * x) ∧ (3 * 2) * (x * x) = 6 * x ^ 2 := by
  constructor <;> ring

/-- Razlaga, »Dva oklepaja, spet s števili«: kvadrat s stranico 50 povečamo v eno smer za 20, v drugo za 10: nova parcela
meri 50 + 20 = 70 krat 50 + 10 = 60, ploščina je 70 · 60 = 4200.
trditev: MAT-OS-8/mnozenje-izrazov#nova-parcela
besedilo: »Lastnik ga bo povečal: v eno smer za $20\,\text{m}$, v drugo za $10\,\text{m}$. Nova parcela meri $70\,\text{m}$ krat $60\,\text{m}$, njena ploščina pa je $70 \cdot 60 = 4200\,\text{m}^2$.« -/
theorem nova_parcela : (50 : ℝ) + 20 = 70 ∧ (50 : ℝ) + 10 = 60 ∧ ((50 : ℝ) + 20) * (50 + 10) = 70 * 60 ∧
    (70 : ℝ) * 60 = 4200 := by norm_num

/-- Razlaga, »Dva oklepaja, spet s števili«: parcela 70·60 = 4200 m² razpade na 50·50 = 2500, 50·10 = 500,
20·50 = 1000, 20·10 = 200, vsota 2500 + 500 + 1000 + 200 = 4200.
trditev: MAT-OS-8/mnozenje-izrazov#parcela
besedilo: »Vsota delov je $2500 + 500 + 1000 + 200 = 4200$, enako kot prej.« -/
theorem parcela :
    (50 : ℝ) + 20 = 70 ∧ (50 : ℝ) + 10 = 60 ∧ (70 : ℝ) * 60 = 4200 ∧ (50 : ℝ) * 50 = 2500 ∧
      (50 : ℝ) * 10 = 500 ∧ (20 : ℝ) * 50 = 1000 ∧ (20 : ℝ) * 10 = 200 ∧
      (2500 : ℝ) + 500 + 1000 + 200 = 4200 := by
  norm_num

/-- Razlaga, »Posplošimo«: (x + 20)(x + 10) = x² + 10x + 20x + 200 = x² + 30x + 200 (deli x², 10x, 20x, 200).
trditev: MAT-OS-8/mnozenje-izrazov#parcela-x
besedilo: »Ploščina je $x^2 + 30x + 200$.« -/
theorem parcela_x (x : ℝ) : (x + 20) * (x + 10) = x ^ 2 + 30 * x + 200 := by
  calc (x + 20) * (x + 10) = x * x + x * 10 + 20 * x + 20 * 10 := by ring
    _ = x ^ 2 + 10 * x + 20 * x + 200 := by ring
    _ = x ^ 2 + 30 * x + 200 := by ring

/-- Razlaga, »Posplošimo«, obrazec: (x + 20)(x + 10) = x² + 10x + 20x + 200 za vsak x (štirje deli iz tabele).
trditev: MAT-OS-8/mnozenje-izrazov#parcela-stirje-deli
besedilo: »$$(x + 20)(x + 10) = x^2 + 10x + 20x + 200$$« -/
theorem parcela_stirje_deli (x : ℝ) : (x + 20) * (x + 10) = x ^ 2 + 10 * x + 20 * x + 200 := by ring

/-- Razlaga, obrazec: vsak člen prvega dvočlenika z vsakim členom drugega: (a + b)(c + d) = ac + ad + bc + bd.
trditev: MAT-OS-8/mnozenje-izrazov#dvoclenika-obrazec
besedilo: »$$(a + b)(c + d) = ac + ad + bc + bd$$« -/
theorem dvoclenika_obrazec (a b c d : ℝ) : (a + b) * (c + d) = a * c + a * d + b * c + b * d := by ring

/-- Razlaga in Povzetek 3: dvočlenik krat dvočlenik (a + b)(c + d) = ac + ad + bc + bd.
trditev: MAT-OS-8/mnozenje-izrazov#dvoclenika
besedilo: »Dvočlenik krat dvočlenik: $(a + b)(c + d) = ac + ad + bc + bd$ (vsak člen z vsakim, štirje produkti).« -/
theorem dvoclenika (a b c d : ℝ) : (a + b) * (c + d) = a * c + a * d + b * c + b * d := by ring

/-- Povzetek 4 (na sliki): pravokotnik s stranicama a + b in c + d ima ploščino, enako vsoti ploščin štirih
delov ac, ad, bc, bd (kot račun ploščin pravokotnikov).
pomozno – lekcija trdi geometrijski razrez pravokotnika na štiri dele; izrek je le identiteta (a + b)(c + d) = ac + ad + bc + bd (citirana pri dvoclenika) -/
theorem stirje_deli (a b c d : ℝ) : (a + b) * (c + d) = a * c + a * d + b * c + b * d := dvoclenika a b c d

/-- Razlaga, »Premisli«: (x + 3)² = (x + 3)(x + 3) = x² + 3x + 3x + 9 = x² + 6x + 9; pri x = 1 je (1 + 3)² = 16,
x² + 9 pa le 10.
trditev: MAT-OS-8/mnozenje-izrazov#kvadrat-x3
besedilo: »$(x + 3)^2 = (x + 3)(x + 3) = x^2 + 3x + 3x + 9 = x^2 + 6x + 9$« -/
theorem kvadrat_x3 (x : ℝ) :
    (x + 3) ^ 2 = (x + 3) * (x + 3) ∧ (x + 3) * (x + 3) = x ^ 2 + 3 * x + 3 * x + 9 ∧
      x ^ 2 + 3 * x + 3 * x + 9 = x ^ 2 + 6 * x + 9 := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Razlaga, »Premisli« in Pogoste napake 2: (x + 3)² = x² + 9 ni identiteta — velja le pri x = 0
(manjkata dva pravokotnika 3x); pri x = 1 je 16 ≠ 10.
trditev: MAT-OS-8/mnozenje-izrazov#kvadrat-ni
besedilo: »Ista napaka je »$(x + 3)^2 = x^2 + 9$«.« -/
theorem kvadrat_ni (x : ℝ) : (x + 3) ^ 2 = x ^ 2 + 9 ↔ x = 0 := by
  constructor
  · intro h; nlinarith
  · rintro rfl; norm_num

/-- Razlaga, »Premisli«: vrednosti pri x = 1.
trditev: MAT-OS-8/mnozenje-izrazov#kvadrat-pri-1
besedilo: »Pri $x = 1$ je $(1 + 3)^2 = 16$, izraz $x^2 + 9$ pa da le $10$.« -/
theorem kvadrat_pri_1 : ((1 : ℝ) + 3) ^ 2 = 16 ∧ (1 : ℝ) ^ 2 + 9 = 10 := by norm_num

/-- Razlaga, »Predznaki«: x − 3 = x + (−3); (x − 3)(x + 2) = x² + 2x − 3x − 6 = x² − x − 6.
trditev: MAT-OS-8/mnozenje-izrazov#predznaki
besedilo: »(x - 3)(x + 2) = x^2 + 2x - 3x - 6 = x^2 - x - 6« -/
theorem predznaki (x : ℝ) : x - 3 = x + (-3) ∧ (x - 3) * (x + 2) = x ^ 2 + 2 * x - 3 * x - 6 ∧
    x ^ 2 + 2 * x - 3 * x - 6 = x ^ 2 - x - 6 := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Razlaga, »Predznaki«: pravilo predznakov — enaka predznaka dasta plus, različna minus:
(−a)(−b) = ab, (−a)·b = −ab, a·(−b) = −ab.
trditev: MAT-OS-8/mnozenje-izrazov#pravilo-predznakov
besedilo: »enaka predznaka dasta plus, različna minus« -/
theorem pravilo_predznakov (a b : ℝ) : (-a) * (-b) = a * b ∧ (-a) * b = -(a * b) ∧ a * (-b) = -(a * b) := by
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Razlaga, »Predznaki« in Povzetek 5: minus pred oklepajem je množenje z −1 in zamenja predznake vseh členov:
−(4a² − 4a) = (−1)·(4a² − 4a) = −4a² + 4a.
trditev: MAT-OS-8/mnozenje-izrazov#minus-pred
besedilo: »Vsem členom v oklepaju zamenja predznak: $-(4a^2 - 4a) = -4a^2 + 4a$.« -/
theorem minus_pred (a : ℝ) : -(4 * a ^ 2 - 4 * a) = (-1) * (4 * a ^ 2 - 4 * a) ∧
    (-1) * (4 * a ^ 2 - 4 * a) = -4 * a ^ 2 + 4 * a := by
  constructor <;> ring

/-- Primer 4 (formula): minus pred oklepajem −(m − n) = −m + n.
trditev: MAT-OS-8/mnozenje-izrazov#minus-oklepaj
besedilo: »minus pred oklepajem: $-(m - n) = -m + n$« -/
theorem minus_oklepaj (m n : ℝ) : -(m - n) = -m + n := by ring

/-! ## Rešeni primeri -/

/-- Primer 1: 3x·(2x + 5) = 3x·2x + 3x·5 = 6x² + 15x; preizkus z x = 1: 3·(2 + 5) = 21 = 6 + 15.
trditev: MAT-OS-8/mnozenje-izrazov#primer1
besedilo: »Odgovor: $3x \cdot (2x + 5) = 6x^2 + 15x$.« -/
theorem primer1 (x : ℝ) : 3 * x * (2 * x + 5) = 6 * x ^ 2 + 15 * x := by
  calc 3 * x * (2 * x + 5) = 3 * x * (2 * x) + 3 * x * 5 := by ring
    _ = 6 * x ^ 2 + 3 * x * 5 := by ring
    _ = 6 * x ^ 2 + 15 * x := by ring

/-- Primer 1, korak 2: 3 · 2 = 6 in x · x = x², zato 3x · 2x = 6x².
trditev: MAT-OS-8/mnozenje-izrazov#primer1-prvi
besedilo: »Prvi produkt: $3 \cdot 2 = 6$ in $x \cdot x = x^2$, torej $6x^2$.« -/
theorem primer1_prvi (x : ℝ) : (3 : ℝ) * 2 = 6 ∧ x * x = x ^ 2 ∧ 3 * x * (2 * x) = 6 * x ^ 2 :=
  ⟨by norm_num, by ring, by ring⟩

/-- Primer 1, korak 3: 3x · 5 = (3 · 5)x = 15x: množi se samo koeficient.
trditev: MAT-OS-8/mnozenje-izrazov#primer1-drugi
besedilo: »Drugi produkt: $3x \cdot 5 = 15x$, ker se množi samo koeficient.« -/
theorem primer1_drugi (x : ℝ) : 3 * x * 5 = (3 * 5) * x ∧ 3 * x * 5 = 15 * x := ⟨by ring, by ring⟩

/-- Primer 1, korak 4: preizkus z x = 1.
trditev: MAT-OS-8/mnozenje-izrazov#primer1-preizkus
besedilo: »Preizkus z $x = 1$: levo $3 \cdot (2 + 5) = 21$, desno $6 + 15 = 21$.« -/
theorem primer1_preizkus : (3 : ℝ) * (2 + 5) = 21 ∧ (6 : ℝ) + 15 = 21 := by norm_num

/-- Primer 2, obrazec: (a + b)(c + d) = ac + ad + bc + bd; za a = x, b = 5, c = x, d = −4 da (x + 5)(x − 4).
trditev: MAT-OS-8/mnozenje-izrazov#primer2-obrazec
besedilo: »$(a + b)(c + d) = ac + ad + bc + bd$« -/
theorem primer2_obrazec : (∀ a b c d : ℝ, (a + b) * (c + d) = a * c + a * d + b * c + b * d) ∧
    ∀ x : ℝ, (x + 5) * (x - 4) = x * x + x * (-4) + 5 * x + 5 * (-4) :=
  ⟨fun a b c d => by ring, fun x => by ring⟩

/-- Primer 2, korak 1: x · x + x · (−4) = x² − 4x, kar je produkt x(x − 4).
trditev: MAT-OS-8/mnozenje-izrazov#primer2-korak1
besedilo: »$x$ pomnožimo z obema členoma drugega oklepaja: $x \cdot x + x \cdot (-4) = x^2 - 4x$.« -/
theorem primer2_korak1 (x : ℝ) : x * (x - 4) = x * x + x * (-4) ∧ x * x + x * (-4) = x ^ 2 - 4 * x :=
  ⟨by ring, by ring⟩

/-- Primer 2, korak 2: 5 · x + 5 · (−4) = 5x − 20, kar je produkt 5(x − 4); plus krat minus da minus.
trditev: MAT-OS-8/mnozenje-izrazov#primer2-korak2
besedilo: »$5$ pomnožimo z obema členoma: $5 \cdot x + 5 \cdot (-4) = 5x - 20$, ker plus krat minus da minus.« -/
theorem primer2_korak2 (x : ℝ) : 5 * (x - 4) = 5 * x + 5 * (-4) ∧ 5 * x + 5 * (-4) = 5 * x - 20 ∧
    ∀ a b : ℝ, 0 < a → 0 < b → a * (-b) < 0 :=
  ⟨by ring, by ring, fun a b ha hb => mul_neg_of_pos_of_neg ha (by linarith)⟩
/-- Predpostavki trditve `primer2_korak2` se dasta izpolniti (5 in 4). -/
example := (primer2_korak2 2).2.2 5 4 (by norm_num) (by norm_num)

/-- Primer 2, korak 4: −4x + 5x = x, zato x² − 4x + 5x − 20 = x² + x − 20.
trditev: MAT-OS-8/mnozenje-izrazov#primer2-korak4
besedilo: »Združimo podobna člena: $-4x + 5x = x$, dobimo $x^2 + x - 20$.« -/
theorem primer2_korak4 (x : ℝ) : -4 * x + 5 * x = x ∧ x ^ 2 - 4 * x + 5 * x - 20 = x ^ 2 + x - 20 :=
  ⟨by ring, by ring⟩

/-- Primer 2: (x + 5)(x − 4): x·x + x·(−4) = x² − 4x; 5·x + 5·(−4) = 5x − 20; skupaj x² − 4x + 5x − 20 = x² + x − 20.
trditev: MAT-OS-8/mnozenje-izrazov#primer2
besedilo: »Odgovor: $(x + 5)(x - 4) = x^2 + x - 20$.« -/
theorem primer2 (x : ℝ) : (x + 5) * (x - 4) = x ^ 2 + x - 20 := by
  calc (x + 5) * (x - 4) = (x * x + x * (-4)) + (5 * x + 5 * (-4)) := by ring
    _ = (x ^ 2 - 4 * x) + (5 * x - 20) := by ring
    _ = x ^ 2 - 4 * x + 5 * x - 20 := by ring
    _ = x ^ 2 + x - 20 := by ring

/-- Primer 2, korak 5: preizkus z x = 2: (2 + 5)(2 − 4) = −14 = 4 + 2 − 20.
trditev: MAT-OS-8/mnozenje-izrazov#primer2-preizkus
besedilo: »Preizkus z $x = 2$: levo $(2 + 5)(2 - 4) = -14$, desno $4 + 2 - 20 = -14$.« -/
theorem primer2_preizkus : ((2 : ℝ) + 5) * (2 - 4) = -14 ∧ (4 : ℝ) + 2 - 20 = -14 := by norm_num

/-- Ploščina pravokotnika [0, u] × [0, v] je u · v (u, v ≥ 0).
pomozno -/
theorem pravokotnik_ploscina (u v : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    volume.real (Icc 0 u ×ˢ Icc 0 v : Set (ℝ × ℝ)) = u * v := by
  rw [Measure.volume_eq_prod, measureReal_prod_prod, Real.volume_real_Icc_of_le hu, Real.volume_real_Icc_of_le hv]
  ring

/-- Primer 3, obrazec: list je pravokotnik (x + 8) × (x + 5), v kotu je iz njega izrezana legenda x × 3; ploščina
preostanka je p = (x + 8)(x + 5) − 3x (x > 0).
trditev: MAT-OS-8/mnozenje-izrazov#primer3-obrazec
besedilo: »$p = (x + 8)(x + 5) - 3x$« -/
theorem primer3_obrazec (x : ℝ) (hx : 0 < x) :
    volume.real ((Icc 0 (x + 8) ×ˢ Icc 0 (x + 5)) \ (Icc 0 x ×ˢ Icc 0 3) : Set (ℝ × ℝ)) =
      (x + 8) * (x + 5) - 3 * x := by
  have hs : (Icc 0 x ×ˢ Icc 0 3 : Set (ℝ × ℝ)) ⊆ Icc 0 (x + 8) ×ˢ Icc 0 (x + 5) :=
    prod_mono (Icc_subset_Icc_right (by linarith)) (Icc_subset_Icc_right (by linarith))
  have hf : volume (Icc 0 (x + 8) ×ˢ Icc 0 (x + 5) : Set (ℝ × ℝ)) ≠ ⊤ :=
    (isCompact_Icc.prod isCompact_Icc).measure_lt_top.ne
  rw [measureReal_sdiff hs (measurableSet_Icc.prod measurableSet_Icc) hf, pravokotnik_ploscina _ _ (by linarith)
    (by linarith), pravokotnik_ploscina _ _ hx.le (by norm_num)]
  ring
/-- Predpostavka trditve `primer3_obrazec` se da izpolniti (x = 20). -/
example := primer3_obrazec 20 (by norm_num)

/-- Primer 3, korak 1: ploščina celega lista (x + 8)(x + 5) = x² + 5x + 8x + 40 = x² + 13x + 40.
trditev: MAT-OS-8/mnozenje-izrazov#primer3-list
besedilo: »Ploščina celega lista, vsak člen z vsakim: $(x + 8)(x + 5) = x^2 + 5x + 8x + 40 = x^2 + 13x + 40$.« -/
theorem primer3_list (x : ℝ) : (x + 8) * (x + 5) = x ^ 2 + 5 * x + 8 * x + 40 ∧
    x ^ 2 + 5 * x + 8 * x + 40 = x ^ 2 + 13 * x + 40 := ⟨by ring, by ring⟩

/-- Primer 3: p = (x + 8)(x + 5) − 3x = x² + 5x + 8x + 40 − 3x = x² + 13x + 40 − 3x = x² + 10x + 40.
trditev: MAT-OS-8/mnozenje-izrazov#primer3
besedilo: »Odštejemo ploščino legende $3x$: $x^2 + 13x + 40 - 3x = x^2 + 10x + 40$.« -/
theorem primer3 (x : ℝ) : (x + 8) * (x + 5) - 3 * x = x ^ 2 + 10 * x + 40 := by
  calc (x + 8) * (x + 5) - 3 * x = x ^ 2 + 5 * x + 8 * x + 40 - 3 * x := by ring
    _ = x ^ 2 + 13 * x + 40 - 3 * x := by ring
    _ = x ^ 2 + 10 * x + 40 := by ring

/-- Primer 3, koraka 3 in 4: pri x = 20 je 20² + 10·20 + 40 = 400 + 200 + 40 = 640; brez izraza: list
(20 + 8)(20 + 5) = 28·25 = 700, legenda 20·3 = 60, razlika 700 − 60 = 640.
trditev: MAT-OS-8/mnozenje-izrazov#primer3-vrednost
besedilo: »Vstavimo $x = 20$: $20^2 + 10 \cdot 20 + 40 = 400 + 200 + 40 = 640$.« -/
theorem primer3_vrednost :
    (20 : ℝ) ^ 2 + 10 * 20 + 40 = 400 + 200 + 40 ∧ (400 : ℝ) + 200 + 40 = 640 ∧ (20 : ℝ) + 8 = 28 ∧
      (20 : ℝ) + 5 = 25 ∧ (28 : ℝ) * 25 = 700 ∧ (20 : ℝ) * 3 = 60 ∧ (700 : ℝ) - 60 = 640 := by
  norm_num

/-- Primer 3, korak 4: pri x = 20 je list 28 × 25 = 700, legenda 20 · 3 = 60, razlika 700 − 60 = 640.
trditev: MAT-OS-8/mnozenje-izrazov#primer3-brez-izraza
besedilo: »Preizkus brez izraza: list meri $28 \cdot 25 = 700\,\text{cm}^2$, legenda $20 \cdot 3 = 60\,\text{cm}^2$, razlika $700 - 60 = 640$.« -/
theorem primer3_brez_izraza : ((20 : ℝ) + 8) * (20 + 5) = 28 * 25 ∧ (28 : ℝ) * 25 = 700 ∧ (20 : ℝ) * 3 = 60 ∧
    (700 : ℝ) - 60 = 640 := by norm_num

/-- Primer 3, odgovor: ploščina lista brez legende je za vsak x > 0 enaka x² + 10x + 40, pri x = 20 pa 640.
trditev: MAT-OS-8/mnozenje-izrazov#primer3-odgovor
besedilo: »Odgovor: za zemljevid ostane $(x^2 + 10x + 40)\,\text{cm}^2$, pri $x = 20$ je to $640\,\text{cm}^2$.« -/
theorem primer3_odgovor :
    (∀ x : ℝ, 0 < x → volume.real ((Icc 0 (x + 8) ×ˢ Icc 0 (x + 5)) \ (Icc 0 x ×ˢ Icc 0 3) : Set (ℝ × ℝ)) =
      x ^ 2 + 10 * x + 40) ∧ (20 : ℝ) ^ 2 + 10 * 20 + 40 = 640 :=
  ⟨fun x hx => by rw [primer3_obrazec x hx]; ring, by norm_num⟩
/-- Predpostavka trditve `primer3_odgovor` se da izpolniti (x = 20). -/
example := primer3_odgovor.1 20 (by norm_num)

/-- Primer 4, korak 1: (2a − 3)(a + 5) = 2a · a + 2a · 5 − 3 · a − 3 · 5 = 2a² + 10a − 3a − 15.
trditev: MAT-OS-8/mnozenje-izrazov#primer4-prvi
besedilo: »Prvi produkt, vsak člen z vsakim: $2a \cdot a + 2a \cdot 5 - 3 \cdot a - 3 \cdot 5 = 2a^2 + 10a - 3a - 15$.« -/
theorem primer4_prvi (a : ℝ) : (2 * a - 3) * (a + 5) = 2 * a * a + 2 * a * 5 - 3 * a - 3 * 5 ∧
    2 * a * a + 2 * a * 5 - 3 * a - 3 * 5 = 2 * a ^ 2 + 10 * a - 3 * a - 15 := ⟨by ring, by ring⟩

/-- Primer 4, korak 3: 4a(a − 1) = 4a² − 4a.
trditev: MAT-OS-8/mnozenje-izrazov#primer4-drugi
besedilo: »Drugi produkt: $4a(a - 1) = 4a^2 - 4a$.« -/
theorem primer4_drugi (a : ℝ) : 4 * a * (a - 1) = 4 * a ^ 2 - 4 * a := by ring

/-- Primer 4: (2a − 3)(a + 5) − 4a(a − 1): prvi produkt 2a·a + 2a·5 − 3·a − 3·5 = 2a² + 10a − 3a − 15 =
2a² + 7a − 15, drugi 4a(a − 1) = 4a² − 4a z minusom −4a² + 4a, skupaj 2a² + 7a − 15 − 4a² + 4a = −2a² + 11a − 15.
trditev: MAT-OS-8/mnozenje-izrazov#primer4
besedilo: »$-2a^2 + 11a - 15$, ker je $2a^2 - 4a^2 = -2a^2$ in $7a + 4a = 11a$.« -/
theorem primer4 (a : ℝ) : (2 * a - 3) * (a + 5) - 4 * a * (a - 1) = -2 * a ^ 2 + 11 * a - 15 := by
  have h1 : (2 * a - 3) * (a + 5) = 2 * a * a + 2 * a * 5 - 3 * a - 3 * 5 := by ring
  have h2 : 2 * a * a + 2 * a * 5 - 3 * a - 3 * 5 = 2 * a ^ 2 + 10 * a - 3 * a - 15 := by ring
  have h3 : 2 * a ^ 2 + 10 * a - 3 * a - 15 = 2 * a ^ 2 + 7 * a - 15 := by ring
  have h4 : 4 * a * (a - 1) = 4 * a ^ 2 - 4 * a := by ring
  have h5 : -(4 * a ^ 2 - 4 * a) = -4 * a ^ 2 + 4 * a := by ring
  calc (2 * a - 3) * (a + 5) - 4 * a * (a - 1) = (2 * a ^ 2 + 7 * a - 15) - (4 * a ^ 2 - 4 * a) := by
        rw [h1, h2, h3, h4]
    _ = 2 * a ^ 2 + 7 * a - 15 + (-4 * a ^ 2 + 4 * a) := by rw [sub_eq_add_neg, h5]
    _ = 2 * a ^ 2 + 7 * a - 15 - 4 * a ^ 2 + 4 * a := by ring
    _ = -2 * a ^ 2 + 11 * a - 15 := by ring

/-- Primer 4, »Premisli«: 2a² − 4a² = −2a², 7a + 4a = 11a; preizkus z a = 2: (4 − 3)(2 + 5) − 8·1 = −1 in
−8 + 22 − 15 = −1.
trditev: MAT-OS-8/mnozenje-izrazov#primer4-preizkus
besedilo: »Preizkus z $a = 2$: levo $(4 - 3)(2 + 5) - 8 \cdot 1 = -1$, desno $-8 + 22 - 15 = -1$.« -/
theorem primer4_preizkus (a : ℝ) :
    2 * a ^ 2 - 4 * a ^ 2 = -2 * a ^ 2 ∧ 7 * a + 4 * a = 11 * a ∧ ((4 : ℝ) - 3) * (2 + 5) - 8 * 1 = -1 ∧
      (-8 : ℝ) + 22 - 15 = -1 ∧ (2 * (2 : ℝ) - 3) * (2 + 5) - 4 * 2 * (2 - 1) = -1 := by
  refine ⟨by ring, by ring, by norm_num, by norm_num, by norm_num⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: »4(x + 35) = 4x + 35« ne velja za noben x; pravilno je 4(x + 35) = 4x + 4 · 35, izgubljeni del poti
je 4 · 35 − 35 = 105.
trditev: MAT-OS-8/mnozenje-izrazov#napaka-le-prvi
besedilo: »»$4(x + 35) = 4x + 35$.« Število pred oklepajem pomnoži celo vsoto, torej vsak njen del, sicer del poti izgubiš.« -/
theorem napaka_le_prvi (x : ℝ) : 4 * (x + 35) ≠ 4 * x + 35 ∧ 4 * (x + 35) = 4 * x + 4 * 35 ∧
    4 * (x + 35) - (4 * x + 35) = 4 * 35 - 35 := ⟨fun h => by linarith, by ring, by ring⟩

/-- Pogoste napake 2: (x + 3)(x + 4) = x² + 7x + 12 (manjkata 4x in 3x); »x² + 12« velja le pri x = 0.
trditev: MAT-OS-8/mnozenje-izrazov#napaka-prvi-zadnji
besedilo: »Tako dobiš le dva od štirih delov pravokotnika, manjkata $4x$ in $3x$.« -/
theorem napaka_prvi_zadnji (x : ℝ) : (x + 3) * (x + 4) = x ^ 2 + 4 * x + 3 * x + 12 ∧
    ((x + 3) * (x + 4) = x ^ 2 + 12 ↔ x = 0) := by
  refine ⟨by ring, ⟨fun h => by linarith, by rintro rfl; norm_num⟩⟩

/-- Pogoste napake 3: zadnji člen produkta (x − 3)(x + 2) je −3·2 = −6, ne +6.
trditev: MAT-OS-8/mnozenje-izrazov#napaka-minus
besedilo: »Ni, ker je $-3 \cdot 2 = -6$.« -/
theorem napaka_minus : (-3 : ℝ) * 2 = -6 ∧ ∀ x : ℝ, (x - 3) * (x + 2) ≠ x ^ 2 - x + 6 := by
  refine ⟨by norm_num, fun x h => ?_⟩
  have : (x - 3) * (x + 2) = x ^ 2 - x - 6 := by ring
  linarith

/-- Pogoste napake 4: 5 − (x − 3) = 5 − x + 3 = 8 − x; »5 − x − 3« ne velja za nobeno število.
trditev: MAT-OS-8/mnozenje-izrazov#napaka-minus-pred
besedilo: »Odšteti moraš celoten oklepaj, zato se zamenjajo vsi predznaki: $5 - x + 3 = 8 - x$.« -/
theorem napaka_minus_pred (x : ℝ) : 5 - (x - 3) = 5 - x + 3 ∧ 5 - x + 3 = 8 - x ∧ 5 - (x - 3) ≠ 5 - x - 3 := by
  refine ⟨by ring, by ring, fun h => by linarith⟩

/-- Pogoste napake 5: x·x = x²; »x² + 7x = 8x²« velja le pri x = 0 ali x = 1, »x·x = 2x« le pri x = 0 ali x = 2
(nista identiteti).
trditev: MAT-OS-8/mnozenje-izrazov#napaka-nepodobni
besedilo: »Člena $x^2$ in $x$ nista podobna, $x \cdot x$ pa je $x^2$.« -/
theorem napaka_nepodobni (x : ℝ) : x * x = x ^ 2 ∧ (x ^ 2 + 7 * x = 8 * x ^ 2 ↔ x = 0 ∨ x = 1) ∧
    (x * x = 2 * x ↔ x = 0 ∨ x = 2) := by
  refine ⟨by ring, ⟨fun h => ?_, ?_⟩, ⟨fun h => ?_, ?_⟩⟩
  · have : x * (x - 1) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (by linarith)
  · rintro (rfl | rfl) <;> norm_num
  · have : x * (x - 2) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (by linarith)
  · rintro (rfl | rfl) <;> norm_num

/-! ## Povzetek -/

/-- Povzetek 1: a(b + c) = ab + ac; pri več členih s katerimkoli številom pomnožimo vsak člen: a · ∑ bᵢ = ∑ a · bᵢ.
trditev: MAT-OS-8/mnozenje-izrazov#povzetek-vsota
besedilo: »Vsota krat enočlenik: $a(b + c) = ab + ac$; pomnožimo vsak člen v oklepaju.« -/
theorem povzetek_vsota (a : ℝ) : (∀ b c : ℝ, a * (b + c) = a * b + a * c) ∧
    ∀ (n : ℕ) (b : ℕ → ℝ), a * ∑ i ∈ Finset.range n, b i = ∑ i ∈ Finset.range n, a * b i :=
  ⟨fun b c => mul_add a b c, fun _ _ => Finset.mul_sum _ _ _⟩

/-- Povzetek 2: (m · u)(n · v) = (m · n)(u · v): koeficiente in spremenljivke množimo posebej, npr. 3x · 2x = 6x².
trditev: MAT-OS-8/mnozenje-izrazov#povzetek-enoclenika
besedilo: »Enočlenika množimo tako, da posebej množimo koeficiente in posebej spremenljivke: $3x \cdot 2x = 6x^2$.« -/
theorem povzetek_enoclenika : (∀ m n u v : ℝ, m * u * (n * v) = (m * n) * (u * v)) ∧
    ∀ x : ℝ, 3 * x * (2 * x) = 6 * x ^ 2 := ⟨fun m n u v => by ring, fun x => by ring⟩

/-! ## Drugače -/

/-- Poti iz Ljubljane do Pirana: a cest ali b vlakov do Kopra, nato c avtobusov ali d kolesarskih poti. -/
abbrev Poti (a b c d : ℕ) : Type := (Fin a ⊕ Fin b) × (Fin c ⊕ Fin d)

/-- Z analogijo: vsaka izbira za prvi del (2 cesti ali 1 vlak) z vsako za drugega (3 avtobusi ali 2 kolesarski poti) da
(2 + 1)(3 + 2) = 15 poti.
trditev: MAT-OS-8/mnozenje-izrazov#vseh-poti
besedilo: »Vsako izbiro za prvi del poti lahko združiš z vsako izbiro za drugi del. Vseh poti je zato $(2 + 1)(3 + 2) = 15$.« -/
theorem vseh_poti : Fintype.card (Poti 2 1 3 2) = (2 + 1) * (3 + 2) ∧ (2 + 1) * (3 + 2) = 15 := by decide

/-- Z analogijo: poti »cesta, nato avtobus« je 2 · 3 = 6.
trditev: MAT-OS-8/mnozenje-izrazov#cesta-avtobus
besedilo: »cesta, nato avtobus: $2 \cdot 3 = 6$« -/
theorem cesta_avtobus : (Finset.univ.filter fun p : Poti 2 1 3 2 => p.1.isLeft ∧ p.2.isLeft).card = 2 * 3 ∧
    2 * 3 = 6 := by decide

/-- Z analogijo: poti »cesta, nato kolo« je 2 · 2 = 4.
trditev: MAT-OS-8/mnozenje-izrazov#cesta-kolo
besedilo: »cesta, nato kolo: $2 \cdot 2 = 4$« -/
theorem cesta_kolo : (Finset.univ.filter fun p : Poti 2 1 3 2 => p.1.isLeft ∧ p.2.isRight).card = 2 * 2 ∧
    2 * 2 = 4 := by decide

/-- Z analogijo: poti »vlak, nato avtobus« je 1 · 3 = 3.
trditev: MAT-OS-8/mnozenje-izrazov#vlak-avtobus
besedilo: »vlak, nato avtobus: $1 \cdot 3 = 3$« -/
theorem vlak_avtobus : (Finset.univ.filter fun p : Poti 2 1 3 2 => p.1.isRight ∧ p.2.isLeft).card = 1 * 3 ∧
    1 * 3 = 3 := by decide

/-- Z analogijo: poti »vlak, nato kolo« je 1 · 2 = 2.
trditev: MAT-OS-8/mnozenje-izrazov#vlak-kolo
besedilo: »vlak, nato kolo: $1 \cdot 2 = 2$« -/
theorem vlak_kolo : (Finset.univ.filter fun p : Poti 2 1 3 2 => p.1.isRight ∧ p.2.isRight).card = 1 * 2 ∧
    1 * 2 = 2 := by decide

/-- Z analogijo: (2 + 1)(3 + 2) = 15 in po skupinah 2·3 + 2·2 + 1·3 + 1·2 = 6 + 4 + 3 + 2 = 15.
trditev: MAT-OS-8/mnozenje-izrazov#poti
besedilo: »Skupaj $6 + 4 + 3 + 2 = 15$.« -/
theorem poti : (2 + 1) * (3 + 2) = 15 ∧ 2 * 3 = 6 ∧ 2 * 2 = 4 ∧ 1 * 3 = 3 ∧ 1 * 2 = 2 ∧ 6 + 4 + 3 + 2 = 15 := by
  norm_num

/-- Z analogijo, splošno: pri a cestah, b vlakih, c avtobusih in d kolesarskih poteh je vseh poti ac + ad + bc + bd.
trditev: MAT-OS-8/mnozenje-izrazov#poti-splosno
besedilo: »Tudi če bi bilo cest $a$, vlakov $b$, avtobusov $c$ in kolesarskih poti $d$, bi bile skupine iste: $ac + ad + bc + bd$.« -/
theorem poti_splosno (a b c d : ℕ) : Fintype.card (Poti a b c d) = a * c + a * d + b * c + b * d := by
  simp only [Fintype.card_prod, Fintype.card_sum, Fintype.card_fin]; ring

/-- Bolj natančno, prvi korak: za vsako število m (ena črka namesto oklepaja) je (a + b) · m = a · m + b · m.
trditev: MAT-OS-8/mnozenje-izrazov#prvi-korak
besedilo: »$$(a + b) \cdot m = a \cdot m + b \cdot m.$$« -/
theorem prvi_korak (a b m : ℝ) : (a + b) * m = a * m + b * m := add_mul a b m

/-- Bolj natančno, drugi korak: če je m = c + d, je a · m + b · m = a(c + d) + b(c + d), z razčlenjevanjem pa
a(c + d) = ac + ad in b(c + d) = bc + bd.
trditev: MAT-OS-8/mnozenje-izrazov#drugi-korak
besedilo: »Nazaj vstavimo $m = c + d$ in še enkrat razčlenimo:« -/
theorem drugi_korak (a b c d m : ℝ) (hm : m = c + d) : a * m + b * m = a * (c + d) + b * (c + d) ∧
    a * (c + d) = a * c + a * d ∧ b * (c + d) = b * c + b * d :=
  ⟨by rw [hm], mul_add a c d, mul_add b c d⟩
/-- Predpostavka trditve `drugi_korak` se da izpolniti (m = 3 + 2). -/
example := drugi_korak 2 1 3 2 5 (by norm_num)

/-- Bolj natančno: z m = c + d je (a + b)·m = a·m + b·m = a(c + d) + b(c + d) = ac + ad + bc + bd.
trditev: MAT-OS-8/mnozenje-izrazov#iz-razclenjevanja
besedilo: »a(c + d) + b(c + d) = ac + ad + bc + bd.« -/
theorem iz_razclenjevanja (a b c d : ℝ) : (a + b) * (c + d) = a * c + a * d + b * c + b * d := by
  set m := c + d with hm
  calc (a + b) * m = a * m + b * m := add_mul a b m
    _ = a * (c + d) + b * (c + d) := by rw [hm]
    _ = a * c + a * d + b * c + b * d := by ring

/-- Bolj natančno: a − b = a + (−b), zato pravilo velja tudi za razlike: (a − b)(c − d) = ac − ad − bc + bd.
trditev: MAT-OS-8/mnozenje-izrazov#razlike
besedilo: »Ker je $a - b = a + (-b)$, pravilo velja tudi za razlike, le predznak ostane pri členu.« -/
theorem razlike (a b c d : ℝ) : a - b = a + (-b) ∧ (a - b) * (c - d) = a * c - a * d - b * c + b * d := by
  constructor <;> ring

/-- Bolj natančno: pri treh členih v enem oklepaju je produktov 2·3 = 6:
(a + b)(c + d + e) = ac + ad + ae + bc + bd + be.
trditev: MAT-OS-8/mnozenje-izrazov#trije-cleni
besedilo: »Pri treh členih v enem oklepaju je produktov $2 \cdot 3 = 6$, pravilo pa je isto.« -/
theorem trije_cleni (a b c d e : ℝ) :
    (a + b) * (c + d + e) = a * c + a * d + a * e + b * c + b * d + b * e ∧ 2 * 3 = 6 := by
  constructor <;> ring

/-! ## Preveri se -/

/-- Preveri se 1: 2(x + 5) = 2x + 10 = (x + 5) + (x + 5) = 10 + 2x, izraz 2x + 5 pa ni enak 2(x + 5)
(za nobeno število).
trditev: MAT-OS-8/mnozenje-izrazov#kviz1
besedilo: »V $2x + 5$ je z $2$ pomnožen samo prvi člen. Pravilno je $2x + 10$.« -/
theorem kviz1 (x : ℝ) : 2 * (x + 5) = 2 * x + 10 ∧ 2 * (x + 5) = (x + 5) + (x + 5) ∧ 2 * (x + 5) = 10 + 2 * x ∧
    2 * (x + 5) ≠ 2 * x + 5 := by
  refine ⟨by ring, by ring, by ring, fun h => by linarith⟩

/-- Preveri se 2: (x + 4)(x + 6) = x² + bx + 24 za vsa x natanko tedaj, ko je b = 10 (x·6 + 4·x = 10x).
trditev: MAT-OS-8/mnozenje-izrazov#kviz2
besedilo: »$x \cdot 6 + 4 \cdot x = 6x + 4x = 10x$, torej je $b = 10$.« -/
theorem kviz2 (b : ℝ) : (∀ x : ℝ, (x + 4) * (x + 6) = x ^ 2 + b * x + 24) ↔ b = 10 := by
  constructor
  · intro h; have := h 1; linarith
  · rintro rfl x; ring

/-- Preveri se 2, napačni odgovori: 24 = 4·6 je zadnji člen; b = 0 bi dobil, če bi množil le prvi člen s prvim in
zadnji z zadnjim (manjkata 6x in 4x); 2 = 6 − 4, pravilno pa je x·6 + 4·x = 6x + 4x = 10x.
trditev: MAT-OS-8/mnozenje-izrazov#kviz2-napacni
besedilo: »$24$ je produkt $4 \cdot 6$, to je zadnji člen.« -/
theorem kviz2_napacni : (4 : ℝ) * 6 = 24 ∧ (∀ x : ℝ, (x + 4) * (x + 6) - (x ^ 2 + 24) = 6 * x + 4 * x) ∧
    (6 : ℝ) - 4 = 2 ∧ ∀ x : ℝ, x * 6 + 4 * x = 10 * x := by
  refine ⟨by norm_num, fun x => by ring, by norm_num, fun x => by ring⟩

/-- Preveri se 3: igrišče s stranico x, obe stranici + 3: (x + 3)(x + 3) = x² + 3x + 3x + 9 = x² + 6x + 9,
povečanje je 6x + 9.
trditev: MAT-OS-8/mnozenje-izrazov#kviz3
besedilo: »$(x + 3)(x + 3) = x^2 + 3x + 3x + 9 = x^2 + 6x + 9$. Od tega je $x^2$ staro igrišče, povečanje je $6x + 9$.« -/
theorem kviz3 (x : ℝ) : (x + 3) * (x + 3) = x ^ 2 + 3 * x + 3 * x + 9 ∧ (x + 3) * (x + 3) - x ^ 2 = 6 * x + 9 := by
  constructor <;> ring

/-- Preveri se 3, napačni odgovori: 9 = 3·3 je le kvadratek v kotu (manjkata dva pravokotnika 3x); 3x + 9
upošteva le en pravokotnik (manjka še 3x); 6x pozabi kvadratek 9.
trditev: MAT-OS-8/mnozenje-izrazov#kviz3-napacni
besedilo: »To je le kvadratek v kotu, $3 \cdot 3$.« -/
theorem kviz3_napacni (x : ℝ) : (3 : ℝ) * 3 = 9 ∧ (x + 3) * (x + 3) - x ^ 2 - 9 = 3 * x + 3 * x ∧
    (x + 3) * (x + 3) - x ^ 2 - (3 * x + 9) = 3 * x ∧ (x + 3) * (x + 3) - x ^ 2 - 6 * x = 3 * 3 := by
  refine ⟨by norm_num, by ring, by ring, by ring⟩

/-- Preveri se 4: −3·x = −3x in −3·(−2) = +6, zato 4 − 3(x − 2) = 4 − 3x + 6 = 10 − 3x. Lukov korak 1
(4 − 3x − 6) je napačen za vsa x, korak 2 (4 − 3x − 6 = −2 − 3x) pa pravilen; pri x = 0: 10 ≠ −2.
trditev: MAT-OS-8/mnozenje-izrazov#kviz4
besedilo: »Pravilno je $4 - 3x + 6 = 10 - 3x$.« -/
theorem kviz4 (x : ℝ) : (-3) * (-2 : ℝ) = 6 ∧ 4 - 3 * (x - 2) = 4 - 3 * x + 6 ∧ 4 - 3 * x + 6 = 10 - 3 * x ∧
    4 - 3 * (x - 2) ≠ 4 - 3 * x - 6 ∧ 4 - 3 * x - 6 = -2 - 3 * x ∧
    ((4 : ℝ) - 3 * (0 - 2) = 10 ∧ (-2 : ℝ) - 3 * 0 = -2) := by
  refine ⟨by norm_num, by ring, by ring, fun h => by linarith, by ring, by norm_num, by norm_num⟩

/-- Preveri se 4, preizkus z x = 0: 4 − 3(0 − 2) = 4 + 6 = 10, Lukov rezultat −2 − 3 · 0 = −2 pa je drugačen.
trditev: MAT-OS-8/mnozenje-izrazov#kviz4-preizkus
besedilo: »Preizkus z $x = 0$: prvotni izraz da $4 + 6 = 10$, Lukov rezultat pa $-2$.« -/
theorem kviz4_preizkus : (4 : ℝ) - 3 * (0 - 2) = 4 + 6 ∧ (4 : ℝ) + 6 = 10 ∧ (-2 : ℝ) - 3 * 0 = -2 ∧
    (4 : ℝ) - 3 * (0 - 2) ≠ -2 - 3 * 0 := by norm_num

/-- Preveri se 5: (n + 2)(c + 4) = nc + 4n + 2c + 8.
trditev: MAT-OS-8/mnozenje-izrazov#kviz5
besedilo: »$(n + 2)(c + 4) = nc + 4n + 2c + 8$« -/
theorem kviz5 (n c : ℝ) : (n + 2) * (c + 4) = n * c + 4 * n + 2 * c + 8 := by ring

/-- Preveri se 5, napačni odgovori: nc + 8 izpusti avtobus učencev 4n in vstopnico učiteljev 2c; pri nc + 4n + 2
sta učitelja le prišteta, plačata pa 2(c + 4) = 2c + 8; pri n + 2c + 8 so učenci le prišteti, plačajo pa
n(c + 4) = nc + 4n.
trditev: MAT-OS-8/mnozenje-izrazov#kviz5-napacni
besedilo: »Tudi onadva plačata vstopnico in avtobus: $2c + 8$.« -/
theorem kviz5_napacni (n c : ℝ) : (n + 2) * (c + 4) - (n * c + 8) = 4 * n + 2 * c ∧
    (n + 2) * (c + 4) = n * (c + 4) + 2 * (c + 4) ∧ 2 * (c + 4) = 2 * c + 8 ∧ n * (c + 4) = n * c + 4 * n := by
  refine ⟨by ring, by ring, by ring, by ring⟩

end Evklid.Lekcije.MAT_OS_8.MnozenjeIzrazov
