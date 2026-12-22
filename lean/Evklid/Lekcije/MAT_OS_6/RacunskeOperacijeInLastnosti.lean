/-
vir: content/lessons/MAT-OS-6/racunske-operacije-in-lastnosti.md
sha256: 6c02be8be71bf54fadc14cd7e1b16de793fef77a43cc2fd65385ac4456e9e46c
Model: zakoni seštevanja in množenja so dokazani za vsak komutativni polkolobar (torej za ℕ z ničlo, ℤ, ℚ, ℝ), zakoni
z odštevanjem za vsak komutativni kolobar in posebej za naravna števila s pogojem b ≥ c; zakoni z deljenjem za realna
števila. Vrednosti številskih izrazov so izračunane v ℚ, kjer sta razlika in količnik točna (v ℕ bi Lean odštevanje in
deljenje porezal). »Mogoče v naravnih številih« je obstoj naravne razlike oziroma količnika. Štetja (stoli, sedeži) so
moči končnih množic. Enote (doba, takt, €) so izpuščene.
Lean: x/0 = 0; zato ima vsaka trditev z deljenjem pogoj b ≠ 0, »z ničlo ne delimo« pa je dokazano z množenjem.
Ni v Leanu: zgodovina znakov; imena (seštevanec, razlika, količnik …) in vrstice tabele imen; dogovor o vrstnem redu
kot dogovor (Lean ga ima v zapisu izrazov, dokazane so vrednosti obeh branj); risba in simulacija; obnašanje
kalkulatorjev; koraki za razvrščanje v kvizu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.RacunskeOperacijeInLastnosti

/-! ## Uvod in Razlaga 1–3 -/

/-- Uvod: od leve 2 + 3 = 5, 5·4 = 20; z množenjem najprej 3·4 = 12, 2 + 12 = 14; po dogovoru je 2 + 3·4 = 14.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#anja-luka
besedilo: »Anja računa od leve: $2 + 3 = 5$, nato $5 \cdot 4 = 20$. Luka najprej pomnoži: $3 \cdot 4 = 12$, nato $2 + 12 = 14$.« -/
theorem anja_luka : (2 + 3 : ℚ) = 5 ∧ (5 * 4 : ℚ) = 20 ∧ (3 * 4 : ℚ) = 12 ∧ (2 + 12 : ℚ) = 14 ∧
    (2 + 3 * 4 : ℚ) = 14 := by norm_num

/-- Razlaga 1: 2 dobi predtakta in 3 takti po 4 dobe so 14 dob (prešteto), 2 + 3·4 = 2 + 12 = 14.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#takti
besedilo: »Takti dajo $3 \cdot 4 = 12$ dob, s predtaktom vred $2 + 12 = 14$ dob. Če to zapišemo v en izraz, $2 + 3 \cdot 4$, mora biti njegova vrednost $14$.« -/
theorem takti : Fintype.card (Fin 3 × Fin 4) = 12 ∧ Fintype.card (Fin 2 ⊕ Fin 3 × Fin 4) = 14 ∧
    (3 * 4 : ℚ) = 12 ∧ (2 + 12 : ℚ) = 14 ∧ (2 + 3 * 4 : ℚ) = 14 := by
  refine ⟨by simp, by simp, by norm_num, by norm_num, by norm_num⟩

/-- Razlaga 1: (2 + 3)·4 = 5·4 = 20 (5 taktov po 4 dobe).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#oklepaj
besedilo: »To zapišemo z **oklepajem**: $(2 + 3) \cdot 4 = 5 \cdot 4 = 20$.« -/
theorem oklepaj : ((2 + 3) * 4 : ℚ) = 5 * 4 ∧ (5 * 4 : ℚ) = 20 ∧ Fintype.card ((Fin 2 ⊕ Fin 3) × Fin 4) = 20 := by
  refine ⟨by norm_num, by norm_num, by simp⟩

/-- Razlaga 2: odštevanje razveljavi seštevanje in obratno, deljenje množenje in obratno (b ≠ 0); 6·7 = 42, 42 : 7 = 6.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#obratne-operacije
besedilo: »Seštevanje in odštevanje sta obratni operaciji (ena razveljavi, kar naredi druga), prav tako množenje in deljenje. Zato račun preizkusiš z obratno operacijo: iz $6 \cdot 7 = 42$ sledi $42 : 7 = 6$.« -/
theorem obratne_operacije (a b : ℝ) (hb : b ≠ 0) :
    a + b - b = a ∧ a - b + b = a ∧ a * b / b = a ∧ a / b * b = a ∧ (6 * 7 : ℝ) = 42 ∧ (42 / 7 : ℝ) = 6 :=
  ⟨add_sub_cancel_right a b, sub_add_cancel a b, mul_div_cancel_right₀ a hb, div_mul_cancel₀ a hb, by norm_num,
    by norm_num⟩

example := obratne_operacije 6 7 (by norm_num)

/-- Razlaga 2: naravna razlika c = a − b (torej b + c = a) obstaja natanko za a ≥ b; pri b ≠ 0 naravni količnik (b·c = a)
obstaja natanko tedaj, ko se deljenje izide (ostanek 0), in je en sam.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kdaj-mogoce
besedilo: »Računamo z naravnimi števili in ničlo, zato je razlika $a - b$ mogoča le, kadar je $a \ge b$, količnik $a : b$ pa je naravno število le, kadar se deljenje izide.« -/
theorem kdaj_mogoce (a b : ℕ) (hb : b ≠ 0) : ((∃ c, b + c = a) ↔ a ≥ b) ∧ ((∃ c, b * c = a) ↔ a % b = 0) ∧
    ∀ c d, b * c = a → b * d = a → c = d := by
  refine ⟨⟨?_, fun h => ⟨a - b, Nat.add_sub_cancel' h⟩⟩, ⟨?_, fun h => ?_⟩, fun c d h1 h2 => ?_⟩
  · rintro ⟨c, rfl⟩
    exact Nat.le_add_right b c
  · rintro ⟨c, rfl⟩
    exact Nat.mul_mod_right b c
  · obtain ⟨c, hc⟩ := Nat.dvd_of_mod_eq_zero h
    exact ⟨c, hc.symm⟩
  · exact Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hb) (h1.trans h2.symm)

example := (kdaj_mogoce 42 7 (by norm_num)).2.2 6 6 (by norm_num) (by norm_num)

/-! ## Razlaga 4 in 5: vrstni red -/

/-- Razlaga 4: 24 : 6 · 2 = 4·2 = 8 (od leve).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#od-leve-krat
besedilo: »$$24 : 6 \cdot 2 = 4 \cdot 2 = 8$$« -/
theorem od_leve_krat : (24 / 6 * 2 : ℚ) = 4 * 2 ∧ (4 * 2 : ℚ) = 8 := by norm_num

/-- Razlaga 4: 20 − 8 + 3 = 12 + 3 = 15 (od leve).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#od-leve-plus
besedilo: »$$20 - 8 + 3 = 12 + 3 = 15$$« -/
theorem od_leve_plus : (20 - 8 + 3 : ℚ) = 12 + 3 ∧ (12 + 3 : ℚ) = 15 := by norm_num

/-- Razlaga 4 (premisli): 36 : 6 : 2 = 3; 12 da branje od desne, 36 : (6 : 2) = 36 : 3.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#deljenje-od-leve
besedilo: »$36 : 6 = 6$, nato $6 : 2 = 3$. Število $12$ dobiš, če najprej izračunaš $6 : 2 = 3$ in nato $36 : 3$.« -/
theorem deljenje_od_leve : (36 / 6 : ℚ) = 6 ∧ (6 / 2 : ℚ) = 3 ∧ (36 / 6 / 2 : ℚ) = 3 ∧ (36 / 3 : ℚ) = 12 ∧
    (36 / (6 / 2) : ℚ) = 12 := by norm_num

/-- Razlaga 5: notranji oklepaj 7 − 4 = 3.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#oklepaji-1
besedilo: »$$50 - [12 + 3 \cdot (7 - 4)] = 50 - [12 + 3 \cdot 3]$$« -/
theorem oklepaji1 : (7 - 4 : ℚ) = 3 ∧ (50 - (12 + 3 * (7 - 4)) : ℚ) = 50 - (12 + 3 * 3) := by norm_num

/-- Razlaga 5: 50 − [12 + 3·3] = 50 − [12 + 9] = 50 − 21 = 29.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#oklepaji-2
besedilo: »$$50 - [12 + 3 \cdot 3] = 50 - [12 + 9] = 50 - 21 = 29$$« -/
theorem oklepaji2 : (50 - (12 + 3 * 3) : ℚ) = 50 - (12 + 9) ∧ (50 - (12 + 9) : ℚ) = 50 - 21 ∧
    (50 - 21 : ℚ) = 29 := by norm_num

/-! ## Razlaga 6 in 7: računski zakoni -/

/-- Razlaga 6: 8 + 5 = 5 + 8 = 13; (7 + 5) + 15 = 27 = 7 + (5 + 15) = 7 + 20; enako velja za vsa števila in za množenje.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#izkusnja
besedilo: »Seštej $8 + 5$ in nato $5 + 8$: obakrat dobiš $13$. Izračunaj $(7 + 5) + 15 = 27$ in $7 + (5 + 15) = 7 + 20 = 27$. Ista izkušnja velja za vsa števila in tudi za množenje.« -/
theorem izkusnja {R : Type*} [CommSemiring R] (a b c : R) :
    (8 + 5 : ℚ) = 13 ∧ (5 + 8 : ℚ) = 13 ∧ ((7 + 5) + 15 : ℚ) = 27 ∧ (7 + (5 + 15) : ℚ) = 7 + 20 ∧
      (7 + 20 : ℚ) = 27 ∧ a + b = b + a ∧ (a + b) + c = a + (b + c) ∧ a * b = b * a ∧ (a * b) * c = a * (b * c) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, add_comm a b, add_assoc a b c, mul_comm a b,
    mul_assoc a b c⟩

/-- Zamenjalni zakon za seštevanje.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#zamenjalni-plus
besedilo: »$$a + b = b + a$$«
besedilo-kratko: cela enačba zakona v svoji vrstici -/
theorem zamenjalni_plus {R : Type*} [CommSemiring R] (a b : R) : a + b = b + a := add_comm a b

/-- Zamenjalni zakon za množenje.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#zamenjalni-krat
besedilo: »$$a \cdot b = b \cdot a$$« -/
theorem zamenjalni_krat {R : Type*} [CommSemiring R] (a b : R) : a * b = b * a := mul_comm a b

/-- Združevalni zakon za seštevanje.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#zdruzevalni-plus
besedilo: »$$(a + b) + c = a + (b + c)$$« -/
theorem zdruzevalni_plus {R : Type*} [CommSemiring R] (a b c : R) : (a + b) + c = a + (b + c) := add_assoc a b c

/-- Združevalni zakon za množenje.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#zdruzevalni-krat
besedilo: »$$(a \cdot b) \cdot c = a \cdot (b \cdot c)$$« -/
theorem zdruzevalni_krat {R : Type*} [CommSemiring R] (a b c : R) : (a * b) * c = a * (b * c) := mul_assoc a b c

/-- Razlaga 6: v vsoti (produktu) poljubno mnogo števil sprememba vrstnega reda (permutacija l ~ m) in združevanje v
skupine (seznam skupin s) ne spremenita rezultata; (5·4)·9 = 5·(4·9) = 5·36 = 180.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#poljubno-zamenjaj
besedilo: »v računu, ki ima samo seštevanja ali samo množenja, smeš števila poljubno zamenjati in združiti. Zato je $(5 \cdot 4) \cdot 9 = 5 \cdot (4 \cdot 9) = 5 \cdot 36 = 180$.« -/
theorem poljubno_zamenjaj {R : Type*} [CommSemiring R] {l m : List R} (h : l.Perm m) (s : List (List R)) :
    l.sum = m.sum ∧ l.prod = m.prod ∧ (s.map List.sum).sum = s.flatten.sum ∧
      (s.map List.prod).prod = s.flatten.prod ∧
      ((5 * 4) * 9 : ℚ) = 5 * (4 * 9) ∧ (5 * (4 * 9) : ℚ) = 5 * 36 ∧ (5 * 36 : ℚ) = 180 :=
  ⟨h.sum_eq, h.prod_eq, List.sum_flatten.symm, List.prod_flatten.symm, by norm_num, by norm_num, by norm_num⟩

example := poljubno_zamenjaj (l := [5, 4, 9]) (m := [4, 5, 9]) (List.Perm.swap 4 5 [9]) [[5, 4], [(9 : ℕ)]]

/-- Razlaga 7: 3 vrste s 4 violinisti in 5 violisti: po vrstah 3·(4 + 5) = 3·9 = 27, po delih 3·4 + 3·5 = 12 + 15 = 27.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#stoli
besedilo: »Po vrstah: $3 \cdot (4 + 5) = 3 \cdot 9 = 27$. Po delih: $3 \cdot 4 + 3 \cdot 5 = 12 + 15 = 27$. Rezultat je enak« -/
theorem stoli : Fintype.card (Fin 3 × (Fin 4 ⊕ Fin 5)) = 27 ∧ Fintype.card (Fin 3 × Fin 4 ⊕ Fin 3 × Fin 5) = 27 ∧
    (3 * (4 + 5) : ℚ) = 3 * 9 ∧ (3 * 9 : ℚ) = 27 ∧ (3 * 4 + 3 * 5 : ℚ) = 12 + 15 ∧ (12 + 15 : ℚ) = 27 := by
  refine ⟨by simp, by simp, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Razčlenjevalni zakon za vsoto.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#razclenjevalni-plus
besedilo: »$$a \cdot (b + c) = a \cdot b + a \cdot c$$« -/
theorem razclenjevalni_plus {R : Type*} [CommSemiring R] (a b c : R) : a * (b + c) = a * b + a * c := mul_add a b c

/-- Razčlenjevalni zakon za razliko (v vsakem kolobaru; v naravnih številih za b ≥ c, glej naslednji izrek).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#razclenjevalni-minus
besedilo: »$a \cdot (b - c) = a \cdot b - a \cdot c$« -/
theorem razclenjevalni_minus {R : Type*} [CommRing R] (a b c : R) : a * (b - c) = a * b - a * c := mul_sub a b c

/-- Razlaga 7: v naravnih številih za b ≥ c obstajata razliki d = b − c in a·b − a·c, zakon velja: a·c + a·d = a·b;
izpostavljanje: 37·8 + 37·2 = 37·(8 + 2) = 37·10 = 370.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#izpostavljanje
besedilo: »Drugi zapis uporabljamo, ko je $b \ge c$. S faktorjem pomnožimo **vsak** člen v oklepaju. Zakon beremo tudi od desne proti levi. Temu pravimo **izpostavljanje skupnega faktorja**: $37 \cdot 8 + 37 \cdot 2 = 37 \cdot (8 + 2) = 37 \cdot 10 = 370$.« -/
theorem izpostavljanje (a b c : ℕ) (h : b ≥ c) :
    a * c ≤ a * b ∧ a * (b - c) = a * b - a * c ∧ a * c + a * (b - c) = a * b ∧
      37 * 8 + 37 * 2 = 37 * (8 + 2) ∧ 37 * (8 + 2) = 37 * 10 ∧ 37 * 10 = 370 := by
  refine ⟨Nat.mul_le_mul_left a h, Nat.mul_sub a b c, ?_, by norm_num, by norm_num, by norm_num⟩
  rw [← mul_add, Nat.add_sub_cancel' h]

example := izpostavljanje 6 100 1 (by norm_num)

/-- Razlaga 7 (premisli): (10 + 3)·6 = 6·(10 + 3) = 6·10 + 6·3 = 78 = 10·6 + 3·6; splošno (a + b)·c = a·c + b·c.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#oklepaj-levo
besedilo: »Velja. Po zamenjalnem zakonu je $(10 + 3) \cdot 6 = 6 \cdot (10 + 3)$, to pa je po razčlenjevalnem zakonu $6 \cdot 10 + 6 \cdot 3 = 78$.« -/
theorem oklepaj_levo {R : Type*} [CommSemiring R] (a b c : R) :
    (a + b) * c = a * c + b * c ∧ ((10 + 3) * 6 : ℚ) = 6 * (10 + 3) ∧ (6 * (10 + 3) : ℚ) = 6 * 10 + 6 * 3 ∧
      (6 * 10 + 6 * 3 : ℚ) = 78 ∧ ((10 + 3) * 6 : ℚ) = 10 * 6 + 3 * 6 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  calc (a + b) * c = c * (a + b) := mul_comm _ _
    _ = c * a + c * b := mul_add _ _ _
    _ = a * c + b * c := by rw [mul_comm c a, mul_comm c b]

/-! ## Razlaga 8–10 -/

/-- Razlaga 8: 8 − 3 = 5, naravne razlike 3 − 8 ni; 12 : 4 = 3, 4 : 12 ni naravno število: zamenjalni zakon za
odštevanje in deljenje ne velja.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#ni-zamenjalnega
besedilo: »$8 - 3 = 5$, a $3 - 8$ med naravnimi števili ni mogoče; $12 : 4 = 3$, a $4 : 12$ ni naravno število.« -/
theorem ni_zamenjalnega : (8 - 3 : ℚ) = 5 ∧ (¬ ∃ n : ℕ, (n : ℚ) = 3 - 8) ∧ (12 / 4 : ℚ) = 3 ∧
    (¬ ∃ n : ℕ, (n : ℚ) = 4 / 12) := by
  refine ⟨by norm_num, ?_, by norm_num, ?_⟩
  · rintro ⟨n, hn⟩
    have : (0 : ℚ) ≤ n := Nat.cast_nonneg n
    linarith
  · rintro ⟨n, hn⟩
    have h : (3 * n : ℚ) = 1 := by rw [hn]; norm_num
    have h' : 3 * n = 1 := by exact_mod_cast h
    omega

/-- Razlaga 8: (20 − 8) − 4 = 8, 20 − (8 − 4) = 16.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#ni-zdruzevalnega-minus
besedilo: »$(20 - 8) - 4 = 8$, a $20 - (8 - 4) = 16$.« -/
theorem ni_zdruzevalnega_minus : ((20 - 8) - 4 : ℚ) = 8 ∧ (20 - (8 - 4) : ℚ) = 16 := by norm_num

/-- Razlaga 8: (24 : 6) : 2 = 2, 24 : (6 : 2) = 8.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#ni-zdruzevalnega-deljeno
besedilo: »$(24 : 6) : 2 = 2$, a $24 : (6 : 2) = 8$.« -/
theorem ni_zdruzevalnega_deljeno : ((24 / 6) / 2 : ℚ) = 2 ∧ (24 / (6 / 2) : ℚ) = 8 := by norm_num

/-- Razlaga 9: a + 0 = a, a − 0 = a, a·1 = a, a : 1 = a.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#nic-in-ena
besedilo: »$a + 0 = a$ in $a - 0 = a$; $a \cdot 1 = a$ in $a : 1 = a$.« -/
theorem nic_in_ena (a : ℝ) : a + 0 = a ∧ a - 0 = a ∧ a * 1 = a ∧ a / 1 = a := by simp

/-- Razlaga 9: a·0 = 0; za a ≠ 0 je 0 : a = 0 (0 je edino število, ki pomnoženo z a da 0).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#krat-nic
besedilo: »$a \cdot 0 = 0$, in kadar je $a \ne 0$, tudi $0 : a = 0$.« -/
theorem krat_nic (a : ℝ) (ha : a ≠ 0) : a * 0 = 0 ∧ 0 / a = 0 ∧ ∀ c : ℝ, c * a = 0 ↔ c = 0 := by
  refine ⟨mul_zero a, zero_div a, fun c => ?_⟩
  simp [ha]

example := krat_nic 7 (by norm_num)

/-- Razlaga 9: količnik a : 0 bi bil število c, za katero je c·0 = a; enolično določenega takega števila ni za noben a.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#z-niclo-ne-delimo
besedilo: »**Z ničlo ne delimo.** Izraz $a : 0$ nima pomena.« -/
theorem z_niclo_ne_delimo (a : ℝ) : ¬ ∃! c : ℝ, c * 0 = a := by
  rintro ⟨c, hc, h⟩
  have h1 := h (c + 1) (by simpa using hc)
  linarith

/-- Razlaga 10: 4·37·25 = 37·(4·25) = 37·100 = 3700; 12·15 = 12·(10 + 5) = 120 + 60 = 180.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#na-pamet
besedilo: »ali število razbij, $12 \cdot 15 = 12 \cdot (10 + 5) = 120 + 60 = 180$.« -/
theorem na_pamet : (4 * 37 * 25 : ℚ) = 37 * (4 * 25) ∧ (37 * (4 * 25) : ℚ) = 37 * 100 ∧ (37 * 100 : ℚ) = 3700 ∧
    (12 * 15 : ℚ) = 12 * (10 + 5) ∧ (12 * (10 + 5) : ℚ) = 120 + 60 ∧ (120 + 60 : ℚ) = 180 := by norm_num

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-1-korak-1
besedilo: »Oklepajev ni, zato najprej množimo in delimo: $6 \cdot 4 = 24$ in $18 : 3 = 6$.« -/
theorem primer1_korak1 : (6 * 4 : ℚ) = 24 ∧ (18 / 3 : ℚ) = 6 := by norm_num

/-- Primer 1, korak 3.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-1-korak-3
besedilo: »Od leve proti desni: $5 + 24 = 29$, nato $29 - 6 = 23$.« -/
theorem primer1_korak3 : (5 + 24 : ℚ) = 29 ∧ (29 - 6 : ℚ) = 23 := by norm_num

/-- Primer 1: 5 + 6·4 − 18 : 3 = 5 + 24 − 6 = 29 − 6 = 23.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-1
besedilo: »Odgovor: vrednost izraza je $23$.« -/
theorem primer1 : (5 + 6 * 4 - 18 / 3 : ℚ) = 23 := by
  calc (5 + 6 * 4 - 18 / 3 : ℚ) = 5 + 24 - 6 := by norm_num
    _ = 29 - 6 := by norm_num
    _ = 23 := by norm_num

/-- Primer 1, korak 5: strogo od leve pridemo do 26 : 3, kar se ne izide (ostanek 2).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-1-od-leve
besedilo: »Kdor računa le od leve, dobi $5 + 6 = 11$, $11 \cdot 4 = 44$, $44 - 18 = 26$ in nato $26 : 3$, kar se ne izide.« -/
theorem primer1_od_leve : (5 + 6 : ℚ) = 11 ∧ (11 * 4 : ℚ) = 44 ∧ (44 - 18 : ℚ) = 26 ∧ 26 % 3 = 2 := by norm_num

/-- Primer 2, korak 1.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-2-korak-1
besedilo: »Prvi oklepaj: najprej množenje, $3 \cdot 6 = 18$, nato $48 - 18 = 30$.« -/
theorem primer2_korak1 : (3 * 6 : ℚ) = 18 ∧ (48 - 18 : ℚ) = 30 ∧ (48 - 3 * 6 : ℚ) = 30 := by norm_num

/-- Primer 2, korak 2.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-2-korak-2
besedilo: »Drugi oklepaj: $9 - 4 = 5$.« -/
theorem primer2_korak2 : (9 - 4 : ℚ) = 5 := by norm_num

/-- Primer 2, korak 3: izraz po izračunu oklepajev.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-2-korak-3
besedilo: »Izraz je zdaj $30 : 5 + 2 \cdot 5$.« -/
theorem primer2_korak3 : ((48 - 3 * 6) / 5 + 2 * (9 - 4) : ℚ) = 30 / 5 + 2 * 5 := by norm_num

/-- Primer 2, korak 4.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-2-korak-4
besedilo: »Deljenje in množenje: $30 : 5 = 6$ in $2 \cdot 5 = 10$.« -/
theorem primer2_korak4 : (30 / 5 : ℚ) = 6 ∧ (2 * 5 : ℚ) = 10 := by norm_num

/-- Primer 2, korak 5.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-2-korak-5
besedilo: »5. Seštevanje: $6 + 10 = 16$.« -/
theorem primer2_korak5 : (30 / 5 + 2 * 5 : ℚ) = 6 + 10 ∧ (6 + 10 : ℚ) = 16 := by norm_num

/-- Primer 2: (48 − 3·6) : 5 + 2·(9 − 4) = 16; preizkus 6·5 = 30.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-2
besedilo: »Odgovor: vrednost izraza je $16$. Preizkus deljenja: $6 \cdot 5 = 30$.« -/
theorem primer2 : ((48 - 3 * 6) / 5 + 2 * (9 - 4) : ℚ) = 16 ∧ (6 * 5 : ℚ) = 30 := by
  refine ⟨?_, by norm_num⟩
  calc ((48 - 3 * 6) / 5 + 2 * (9 - 4) : ℚ) = (48 - 18) / 5 + 2 * 5 := by norm_num
    _ = 30 / 5 + 2 * 5 := by norm_num
    _ = 6 + 10 := by norm_num
    _ = 16 := by norm_num

/-- Primer 3 (formula): izpostavljanje skupnega faktorja.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#formula-izpostavljanje
besedilo: »$a \cdot b + a \cdot c = a \cdot (b + c)$« -/
theorem formula_izpostavljanje {R : Type*} [CommSemiring R] (a b c : R) : a * b + a * c = a * (b + c) :=
  (mul_add a b c).symm

/-- Primer 3, korak 2.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-3-korak-2
besedilo: »Faktor $4$ je v obeh členih, zato ga izpostavimo: $4 \cdot 125 + 4 \cdot 25 = 4 \cdot (125 + 25)$.« -/
theorem primer3_korak2 : (4 * 125 + 4 * 25 : ℚ) = 4 * (125 + 25) := formula_izpostavljanje 4 125 25

/-- Primer 3, korak 3.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-3-korak-3
besedilo: »V oklepaju je okroglo število: $125 + 25 = 150$, zato $4 \cdot 150 = 600$.« -/
theorem primer3_korak3 : (125 + 25 : ℚ) = 150 ∧ (4 * 150 : ℚ) = 600 := by norm_num

/-- Primer 3, korak 4.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-3-korak-4
besedilo: »Preizkus po delih: $4 \cdot 125 = 500$, $4 \cdot 25 = 100$, $500 + 100 = 600$.« -/
theorem primer3_korak4 : (4 * 125 : ℚ) = 500 ∧ (4 * 25 : ℚ) = 100 ∧ (500 + 100 : ℚ) = 600 := by norm_num

/-- Primer 3: cena 4 kitar po 125 in 4 ukulel po 25 (vsota cen posameznih inštrumentov) je 600.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-3
besedilo: »Odgovor: šola je plačala $600$ €.« -/
theorem primer3 : (List.replicate 4 125 ++ List.replicate 4 25).sum = 4 * 125 + 4 * 25 ∧
    4 * 125 + 4 * 25 = 600 := by
  refine ⟨by simp, by norm_num⟩

/-- Primer 4, korak 2: 99 = 100 − 1, zato 6·99 = 6·(100 − 1).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-4-korak-2
besedilo: »Število $99$ je blizu $100$, zato zapišemo $99 = 100 - 1$ in dobimo $6 \cdot (100 - 1)$.« -/
theorem primer4_korak2 : (99 : ℚ) = 100 - 1 ∧ (6 * 99 : ℚ) = 6 * (100 - 1) := by norm_num

/-- Primer 4: 6 vrst po 99 sedežev je 6·100 − 6·1 = 600 − 6 = 594 sedežev; 6·100 − 1 = 599 je napačno.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#primer-4
besedilo: »$6 \cdot 100 - 6 \cdot 1 = 600 - 6 = 594$ sedežev. Kdor zapiše $6 \cdot 100 - 1 = 599$, je s $6$ pomnožil le prvi člen.« -/
theorem primer4 : Fintype.card (Fin 6 × Fin 99) = 594 ∧ (6 * (100 - 1) : ℚ) = 6 * 100 - 6 * 1 ∧
    (6 * 100 - 6 * 1 : ℚ) = 600 - 6 ∧ (600 - 6 : ℚ) = 594 ∧ (6 * 100 - 1 : ℚ) = 599 ∧
    (6 * (100 - 1) : ℚ) ≠ 6 * 100 - 1 := by
  refine ⟨by simp, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: 7 + 3·5 = 7 + 15 = 22, ne (7 + 3)·5 = 10·5 = 50.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#napaka-od-leve
besedilo: »Pri $7 + 3 \cdot 5$ nekdo računa $10 \cdot 5 = 50$. Množenje ima prednost pred seštevanjem. Pravilno: $3 \cdot 5 = 15$, nato $7 + 15 = 22$.« -/
theorem napaka_od_leve : (10 * 5 : ℚ) = 50 ∧ (3 * 5 : ℚ) = 15 ∧ (7 + 15 : ℚ) = 22 ∧ (7 + 3 * 5 : ℚ) = 22 ∧
    (7 + 3 * 5 : ℚ) ≠ (7 + 3) * 5 := by norm_num

/-- Pogoste napake 2: 24 : 6 · 2 = 8 (2 da 24 : (6·2)); 20 − 8 + 3 = 15 (9 da 20 − (8 + 3)).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#napaka-mnozenje-prej
besedilo: »nekdo najprej izračuna $6 \cdot 2 = 12$ in dobi $2$. Množenje in deljenje sta iste stopnje, zato gremo od leve: $24 : 6 = 4$, $4 \cdot 2 = 8$. Enako pri $20 - 8 + 3 = 15$, ne $9$.« -/
theorem napaka_mnozenje_prej : (6 * 2 : ℚ) = 12 ∧ (24 / (6 * 2) : ℚ) = 2 ∧ (24 / 6 : ℚ) = 4 ∧ (4 * 2 : ℚ) = 8 ∧
    (24 / 6 * 2 : ℚ) = 8 ∧ (20 - 8 + 3 : ℚ) = 15 ∧ (20 - (8 + 3) : ℚ) = 9 := by norm_num

/-- Pogoste napake 3: zakona veljata za seštevanje in množenje vseh števil, za odštevanje in deljenje pa ne:
(20 − 8) − 4 = 8, 20 − (8 − 4) = 16.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#napaka-zakoni
besedilo: »Zamenjalni in združevalni zakon veljata le za seštevanje in množenje: $(20 - 8) - 4 = 8$, a $20 - (8 - 4) = 16$.« -/
theorem napaka_zakoni :
    (∀ a b c : ℚ, a + b = b + a ∧ a * b = b * a ∧ (a + b) + c = a + (b + c) ∧ (a * b) * c = a * (b * c)) ∧
    (¬ ∀ a b : ℚ, a - b = b - a) ∧ (¬ ∀ a b c : ℚ, (a - b) - c = a - (b - c)) ∧
    (¬ ∀ a b : ℚ, a / b = b / a) ∧ (¬ ∀ a b c : ℚ, (a / b) / c = a / (b / c)) ∧
    ((20 - 8) - 4 : ℚ) = 8 ∧ (20 - (8 - 4) : ℚ) = 16 := by
  refine ⟨fun a b c => ⟨by ring, by ring, by ring, by ring⟩, fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_,
    by norm_num, by norm_num⟩
  · have := h 8 3; norm_num at this
  · have := h 20 8 4; norm_num at this
  · have := h 12 4; norm_num at this
  · have := h 24 6 2; norm_num at this

/-- Pogoste napake 4: 3·(4 + 5) = 3·4 + 3·5 = 3·9 = 27, ne 3·4 + 5 = 17.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#napaka-prvi-clen
besedilo: »nekdo zapiše $3 \cdot 4 + 5 = 17$. S faktorjem pomnožimo vsak člen: $3 \cdot 4 + 3 \cdot 5 = 27$. Preizkus: $3 \cdot 9 = 27$.« -/
theorem napaka_prvi_clen : (3 * 4 + 5 : ℚ) = 17 ∧ (3 * 4 + 3 * 5 : ℚ) = 27 ∧ (3 * 9 : ℚ) = 27 ∧
    (3 * (4 + 5) : ℚ) = 3 * 4 + 3 * 5 ∧ (3 * (4 + 5) : ℚ) ≠ 3 * 4 + 5 := by norm_num

/-- Pogoste napake 5: 7·0 = 0; ni števila c s c·0 = 7; 0 : 7 = 0.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#napaka-nicla
besedilo: »Produkt z ničlo je $0$. Deliti z ničlo ne moremo, ker ni števila, ki bi ga pomnožil z $0$ in dobil $7$. Velja le $0 : 7 = 0$.« -/
theorem napaka_nicla : (∀ a : ℝ, a * 0 = 0) ∧ (7 * 0 : ℝ) = 0 ∧ (¬ ∃ c : ℝ, c * 0 = 7) ∧ (0 / 7 : ℝ) = 0 := by
  refine ⟨mul_zero, by norm_num, ?_, by norm_num⟩
  rintro ⟨c, hc⟩
  norm_num at hc

/-! ## Povzetek -/

/-- Povzetek: zamenjalni in združevalni zakon veljata za seštevanje in množenje, za odštevanje in deljenje ne.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#povzetek-zakoni
besedilo: »Zamenjalni zakon: $a + b = b + a$, $a \cdot b = b \cdot a$; združevalni: $(a + b) + c = a + (b + c)$, $(a \cdot b) \cdot c = a \cdot (b \cdot c)$. Za odštevanje in deljenje ne veljata.« -/
theorem povzetek_zakoni :
    (∀ a b c : ℝ, a + b = b + a ∧ a * b = b * a ∧ (a + b) + c = a + (b + c) ∧ (a * b) * c = a * (b * c)) ∧
    (¬ ∀ a b : ℝ, a - b = b - a) ∧ (¬ ∀ a b c : ℝ, (a - b) - c = a - (b - c)) ∧
    (¬ ∀ a b : ℝ, a / b = b / a) ∧ (¬ ∀ a b c : ℝ, (a / b) / c = a / (b / c)) := by
  refine ⟨fun a b c => ⟨by ring, by ring, by ring, by ring⟩, fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have := h 8 3; norm_num at this
  · have := h 20 8 4; norm_num at this
  · have := h 12 4; norm_num at this
  · have := h 24 6 2; norm_num at this

/-- Povzetek: razčlenjevalni zakon za vsoto in razliko, tudi v obratni smeri.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#povzetek-razclenjevalni
besedilo: »Razčlenjevalni zakon: $a \cdot (b + c) = a \cdot b + a \cdot c$ in $a \cdot (b - c) = a \cdot b - a \cdot c$; obratno branje je izpostavljanje.« -/
theorem povzetek_razclenjevalni {R : Type*} [CommRing R] (a b c : R) :
    a * (b + c) = a * b + a * c ∧ a * (b - c) = a * b - a * c ∧ a * b + a * c = a * (b + c) ∧
      a * b - a * c = a * (b - c) :=
  ⟨mul_add a b c, mul_sub a b c, (mul_add a b c).symm, (mul_sub a b c).symm⟩

/-- Povzetek: a + 0 = a, a·1 = a, a·0 = 0; količnik z 0 ni enolično določen za noben a.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#povzetek-nic
besedilo: »$a + 0 = a$, $a \cdot 1 = a$, $a \cdot 0 = 0$; z ničlo ne delimo.« -/
theorem povzetek_nic (a : ℝ) : a + 0 = a ∧ a * 1 = a ∧ a * 0 = 0 ∧ ¬ ∃! c : ℝ, c * 0 = a :=
  ⟨add_zero a, mul_one a, mul_zero a, z_niclo_ne_delimo a⟩

/-! ## Drugače -/

/-- Z analogijo: 2·(3 + 5) = 2·8 = 16 taktov.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#ponavljalni-znak
besedilo: »kitica s $3$ takti in refren s $5$ takti. Zaigraš $2 \cdot (3 + 5) = 2 \cdot 8 = 16$ taktov.« -/
theorem ponavljalni_znak : (2 * (3 + 5) : ℚ) = 2 * 8 ∧ (2 * 8 : ℚ) = 16 ∧
    Fintype.card (Fin 2 × (Fin 3 ⊕ Fin 5)) = 16 := by
  refine ⟨by norm_num, by norm_num, by simp⟩

/-- Z analogijo: 2·3 = 6, 2·5 = 10, skupaj 16 = 2·(3 + 5).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#ponavljalni-znak-po-delih
besedilo: »kitico igraš dvakrat, $2 \cdot 3 = 6$ taktov, refren dvakrat, $2 \cdot 5 = 10$ taktov, skupaj $16$.« -/
theorem ponavljalni_znak_po_delih : (2 * 3 : ℚ) = 6 ∧ (2 * 5 : ℚ) = 10 ∧ (6 + 10 : ℚ) = 16 ∧
    (2 * 3 + 2 * 5 : ℚ) = 2 * (3 + 5) := by norm_num

/-- Z analogijo: brez oklepaja je 2·3 + 5 = 11, kar ni 2·(3 + 5).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#brez-oklepaja
besedilo: »Zato je $2 \cdot 3 + 5 = 11$ taktov: kitica dvakrat, refren enkrat.« -/
theorem brez_oklepaja : (2 * 3 + 5 : ℚ) = 11 ∧ (2 * 3 + 5 : ℚ) ≠ 2 * (3 + 5) := by norm_num

/-- Bolj natančno: n·b je vsota n enakih členov b; 3·4 = 4 + 4 + 4; 2 + 3·4 = 2 + (4 + 4 + 4) = 14.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#skrajsano-sestevanje
besedilo: »Množenje je skrajšano seštevanje enakih členov: $3 \cdot 4 = 4 + 4 + 4$. Zato je $2 + 3 \cdot 4 = 2 + (4 + 4 + 4) = 14$, kot pri taktih.« -/
theorem skrajsano_sestevanje (n : ℕ) (b : ℚ) : n * b = (List.replicate n b).sum ∧ (3 * 4 : ℚ) = 4 + 4 + 4 ∧
    (2 + 3 * 4 : ℚ) = 2 + (4 + 4 + 4) ∧ (2 + (4 + 4 + 4) : ℚ) = 14 := by
  refine ⟨by simp, by norm_num, by norm_num, by norm_num⟩

/-- Bolj natančno: 3·(4 + 5) = (4 + 5) + (4 + 5) + (4 + 5) = 4 + 4 + 4 + 5 + 5 + 5 = 3·4 + 3·5; enako za poljubna števila.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#zakaj-razclenjevalni
besedilo: »$3 \cdot (4 + 5)$ je $(4 + 5) + (4 + 5) + (4 + 5)$. Z zamenjalnim in združevalnim zakonom člene preuredimo v $4 + 4 + 4 + 5 + 5 + 5 = 3 \cdot 4 + 3 \cdot 5$. Isti razmislek deluje za poljubna števila.« -/
theorem zakaj_razclenjevalni {R : Type*} [CommSemiring R] (n : ℕ) (b c : R) :
    (3 * (4 + 5) : ℚ) = (4 + 5) + (4 + 5) + (4 + 5) ∧
      ((4 + 5) + (4 + 5) + (4 + 5) : ℚ) = 4 + 4 + 4 + 5 + 5 + 5 ∧
      (4 + 4 + 4 + 5 + 5 + 5 : ℚ) = 3 * 4 + 3 * 5 ∧
      (List.replicate n (b + c)).sum = (List.replicate n b).sum + (List.replicate n c).sum := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  simp only [List.sum_replicate, nsmul_add]

/-- Naravna razlika: če so vse razlike mogoče v naravnih številih (b + c ≤ a oziroma c ≤ b ≤ a), pravili o odštevanju vsote in
razlike veljata tudi za naravno odštevanje.
pomozno -/
theorem odstevanje_vsote_naravna (a b c : ℕ) :
    (b + c ≤ a → a - (b + c) = a - b - c ∧ a - (b + c) + (b + c) = a) ∧
      (c ≤ b → b ≤ a → a - (b - c) = a - b + c ∧ a - (b - c) + (b - c) = a) := by omega

example := (odstevanje_vsote_naravna 20 8 5).1 (by norm_num)
example := (odstevanje_vsote_naravna 20 8 5).2 (by norm_num) (by norm_num)

/-- Bolj natančno: a − (b + c) = a − b − c in a − (b − c) = a − b + c (za ℤ, ℚ, ℝ; za naravna števila, kadar so razlike
mogoče, tudi z naravnim odštevanjem); 20 − (8 + 5) = 20 − 8 − 5 = 7,
20 − (8 − 5) = 20 − 8 + 5 = 17.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#odstevanje-vsote
besedilo: »Kdor odšteje vsoto, odšteje vsak člen: $20 - (8 + 5) = 7$ in $20 - 8 - 5 = 7$. Kdor odšteje razliko, odšteje premalo, zato drugi člen prišteje nazaj: $20 - (8 - 5) = 17$ in $20 - 8 + 5 = 17$.« -/
theorem odstevanje_vsote {R : Type*} [CommRing R] (a b c : R) :
    a - (b + c) = a - b - c ∧ a - (b - c) = a - b + c ∧ (20 - (8 + 5) : ℚ) = 7 ∧ (20 - 8 - 5 : ℚ) = 7 ∧
      (20 - (8 - 5) : ℚ) = 17 ∧ (20 - 8 + 5 : ℚ) = 17 ∧
      ∀ x y z : ℕ, (y + z ≤ x → x - (y + z) = x - y - z) ∧ (z ≤ y → y ≤ x → x - (y - z) = x - y + z) := by
  refine ⟨by ring, by ring, by norm_num, by norm_num, by norm_num, by norm_num, fun x y z => ?_⟩
  exact ⟨fun h => ((odstevanje_vsote_naravna x y z).1 h).1, fun h h1 => ((odstevanje_vsote_naravna x y z).2 h h1).1⟩

example : 20 - (8 - 5) = 20 - 8 + 5 :=
  ((odstevanje_vsote (20 : ℤ) 8 5).2.2.2.2.2.2 20 8 5).2 (by norm_num) (by norm_num)

/-- Bolj natančno: a : b = c pomeni c·b = a (b ≠ 0); števila c s c·0 = 12 ni.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#zakaj-ne-z-niclo
besedilo: »$12 : 3 = 4$ pomeni $4 \cdot 3 = 12$. Če bi bilo $12 : 0$ neko število, bi moralo dati $12$, ko ga pomnožimo z $0$. Vsak produkt z ničlo pa je $0$, zato takega števila ni.« -/
theorem zakaj_ne_z_niclo (a b c : ℝ) (hb : b ≠ 0) :
    (a / b = c ↔ c * b = a) ∧ (12 / 3 : ℝ) = 4 ∧ (4 * 3 : ℝ) = 12 ∧ c * 0 = 0 ∧ ¬ ∃ d : ℝ, d * 0 = 12 := by
  refine ⟨by rw [div_eq_iff hb, eq_comm], by norm_num, by norm_num, mul_zero c, ?_⟩
  rintro ⟨d, hd⟩
  norm_num at hd

example := zakaj_ne_z_niclo 12 3 4 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: 2 + 3·4 = 2 + 12 = 14 = 3·4 + 2.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-1-a
besedilo: »Vrednost je $2 + 12 = 14$, enako kot pri $3 \cdot 4 + 2$ in $2 + 12$.« -/
theorem kviz1_a : (2 + 3 * 4 : ℚ) = 2 + 12 ∧ (2 + 12 : ℚ) = 14 ∧ (3 * 4 + 2 : ℚ) = 14 := by norm_num

/-- Kviz 1: 3·4 + 2 = 12 + 2 = 14 = 2 + 3·4 (zamenjalni zakon).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-1-b
besedilo: »Vrednost je $12 + 2 = 14$. Zamenjalni zakon dovoli, da $2$ prišteješ na koncu.« -/
theorem kviz1_b : (3 * 4 + 2 : ℚ) = 12 + 2 ∧ (12 + 2 : ℚ) = 14 ∧ (2 + 3 * 4 : ℚ) = 3 * 4 + 2 := by norm_num

/-- Kviz 1: (2 + 3)·4 = 5·4 = 20, ostali trije izrazi imajo vrednost 14.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-1
besedilo: »Oklepaj zahteva, da najprej seštejemo: $5 \cdot 4 = 20$. Ostali trije izrazi imajo vrednost $14$.« -/
theorem kviz1 : ((2 + 3) * 4 : ℚ) = 5 * 4 ∧ (5 * 4 : ℚ) = 20 ∧ (2 + 3 * 4 : ℚ) = 14 ∧ (3 * 4 + 2 : ℚ) = 14 ∧
    (2 + 12 : ℚ) = 14 := by norm_num

/-- Kviz 2: 174 da napačen vrstni red v oklepaju, (14 − 2)·3 = 12·3.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-2-napaka
besedilo: »V oklepaju si najprej odštel ($14 - 2 = 12$).« -/
theorem kviz2_napaka : (14 - 2 : ℚ) = 12 ∧ ((14 - 2) * 3 * 5 - 6 : ℚ) = 174 ∧
    ((14 - 2 * 3) * 5 - 6 : ℚ) ≠ 174 := by norm_num

/-- Kviz 2: (14 − 2·3)·5 − 6 = 34.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-2
besedilo: »V oklepaju: $2 \cdot 3 = 6$, $14 - 6 = 8$. Nato $8 \cdot 5 = 40$ in $40 - 6 = 34$.« -/
theorem kviz2 : ((14 - 2 * 3) * 5 - 6 : ℚ) = 34 ∧ (2 * 3 : ℚ) = 6 ∧ (14 - 6 : ℚ) = 8 ∧ (8 * 5 : ℚ) = 40 ∧
    (40 - 6 : ℚ) = 34 := by norm_num

/-- Kviz 3: združevalni zakon za odštevanje ne velja; vrednost se z 8 spremeni na 16.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-3-zakon
besedilo: »Združevalni zakon pri odštevanju ne velja. Vrednost se spremeni z $8$ na $16$.« -/
theorem kviz3_zakon : (¬ ∀ a b c : ℚ, (a - b) - c = a - (b - c)) ∧ (20 - 8 - 4 : ℚ) = 8 ∧
    (20 - (8 - 4) : ℚ) = 16 := by
  refine ⟨fun h => ?_, by norm_num, by norm_num⟩
  have := h 20 8 4
  norm_num at this

/-- Kviz 3: z oklepajem od 20 odštejemo 8 − 4 = 4, kar je manj kot 8 + 4 = 12.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-3-manjse
besedilo: »Odštevamo še vedno enkrat od $20$, le manjše število: $8 - 4 = 4$.« -/
theorem kviz3_manjse : (8 - 4 : ℚ) = 4 ∧ (20 - (8 - 4) : ℚ) = 20 - 4 ∧ (20 - 8 - 4 : ℚ) = 20 - 12 ∧
    (4 : ℚ) < 12 := by norm_num

/-- Kviz 3: 20 − 8 − 4 = 12 − 4 = 8, 20 − (8 − 4) = 20 − 4 = 16.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-3
besedilo: »$20 - 8 - 4 = 12 - 4 = 8$, $20 - (8 - 4) = 20 - 4 = 16$.« -/
theorem kviz3 : (20 - 8 - 4 : ℚ) = 12 - 4 ∧ (12 - 4 : ℚ) = 8 ∧ (20 - (8 - 4) : ℚ) = 20 - 4 ∧
    (20 - 4 : ℚ) = 16 := by norm_num

/-- Kviz 4: 24 : 12 = 2 je prav, 12 = 4·3 pa pride iz napačnega koraka: 24 : 4 · 3 ni 24 : (4·3).
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-4-korak-2
besedilo: »Deljenje $24 : 12 = 2$ je izračunano prav, a $12$ je nastalo iz napačnega koraka (1).« -/
theorem kviz4_korak2 : (24 / 12 : ℚ) = 2 ∧ (4 * 3 : ℚ) = 12 ∧ (24 / 4 * 3 : ℚ) ≠ 24 / (4 * 3) := by norm_num

/-- Kviz 4: vrednost izraza 24 : 4 · 3 + 2 je 20, ne 4.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-4-vrednost
besedilo: »Množenje in deljenje sta iste stopnje, zato gremo od leve. Vrednost je $20$.« -/
theorem kviz4_vrednost : (24 / 4 * 3 + 2 : ℚ) = 20 ∧ (24 / 4 * 3 + 2 : ℚ) ≠ 4 := by norm_num

/-- Kviz 4: 24 : 4 = 6, 6·3 = 18, 18 + 2 = 20.
trditev: MAT-OS-6/racunske-operacije-in-lastnosti#kviz-4
besedilo: »Najprej od leve: $24 : 4 = 6$, nato $6 \cdot 3 = 18$ in $18 + 2 = 20$.« -/
theorem kviz4 : (24 / 4 : ℚ) = 6 ∧ (6 * 3 : ℚ) = 18 ∧ (18 + 2 : ℚ) = 20 := by norm_num

end Evklid.Lekcije.MAT_OS_6.RacunskeOperacijeInLastnosti
