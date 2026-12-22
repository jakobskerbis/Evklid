/-
vir: content/lessons/MAT-TEK-SS/ekstremalni-princip.md
sha256: 4f319c828b46247b488de89cfb30b6075905159120ceb72f0e0fcfe39d8d7380
Model: turnir je relacija R x y (»x je premagala y«) na končni množici skupin: nihče ne premaga sebe, od dveh različnih skupin
premaga natanko ena; `zmage R x` je število premaganih skupin. Festival štirih skupin: A = 0, B = 1, C = 2, D = 3. Glasnosti so
g : ℕ → ℝ z indeksi 1, …, 12 in dogovorom g₀ = g₁₂, g₁₃ = g₁. Dueti so graf (`SimpleGraph`), pot je seznam različnih točk, v
katerem so zaporedne povezane, krog je pot z vsaj tremi točkami, katere zadnja točka je povezana s prvo; indeks točke na poti je
`idxOf + 1` (šteto od 1). Enačbe Primerov 3 in 4 so v celih številih. Enote (Hz) so izpuščene.
Ni v Leanu: zgodbe, simulacija, splošni recept in nasveti (kako izbrati ekstrem); enakovrednost načela dobre urejenosti in
indukcije (dokazano je samo načelo); analogija s klavirjem; vrstni red korakov v kvizu o √2 (ponujeni odgovori; sami koraki so
dokazani v razlagi); vprašanji »Ali obstajajo …« in »Dokaži …« (dokazana sta odgovora); enakomerna uglasitev kot dejstvo iz
glasbe (dokazano je, kaj sledi iz f¹² = 2).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.EkstremalniPrincip

open Finset

/-! ## Turnirji -/

/-- Turnir brez neodločenih izidov: nihče ne premaga sebe, od dveh različnih skupin premaga natanko ena. -/
abbrev Turnir {α : Type*} (R : α → α → Prop) : Prop :=
  (∀ x, ¬ R x x) ∧ ∀ x y, x ≠ y → (R x y ↔ ¬ R y x)

/-- Število zmag skupine x. -/
abbrev zmage {α : Type*} [Fintype α] (R : α → α → Prop) [DecidableRel R] (x : α) : ℕ := #(univ.filter fun y => R x y)

/-- x je kralj: vsako drugo skupino je premagal neposredno ali v dveh korakih. -/
abbrev Kralj {α : Type*} (R : α → α → Prop) (x : α) : Prop := ∀ y, y ≠ x → R x y ∨ ∃ z, R x z ∧ R z y

/-- Izidi festivala štirih skupin: A premaga B in C, B premaga C in D, C premaga D, D premaga A. -/
abbrev festival (x y : Fin 4) : Prop :=
  (x, y) ∈ ([(0, 1), (0, 2), (1, 2), (1, 3), (2, 3), (3, 0)] : List (Fin 4 × Fin 4))

/-- Razlaga: štiri skupine, vsak par en dvoboj: parov je 4 · 3 / 2 = 6, toliko je tudi vseh zmag v tabeli.
trditev: MAT-TEK-SS/ekstremalni-princip#sest-dvobojev
besedilo: »Vsak par skupin je odigral en dvoboj, skupaj $\frac{4 \cdot 3}{2} = 6$ dvobojev:« -/
theorem sest_dvobojev :
    #(univ.filter fun p : Fin 4 × Fin 4 => p.1 < p.2) = 4 * 3 / 2 ∧ 4 * 3 / 2 = 6 ∧ Turnir festival ∧
      ∑ x, zmage festival x = 6 :=
  ⟨by decide, by decide, by decide, by decide⟩

/-- Razlaga (tabela): A ima 2 zmagi, B 2, C 1, D 1; nobena ni premagala vseh.
trditev: MAT-TEK-SS/ekstremalni-princip#nihce-ne-premaga-vseh
besedilo: »Nobena skupina ni premagala vseh.« -/
theorem nihce_ne_premaga_vseh :
    (zmage festival 0 = 2 ∧ zmage festival 1 = 2 ∧ zmage festival 2 = 1 ∧ zmage festival 3 = 1) ∧
      ¬ ∃ x, ∀ y, y ≠ x → festival x y := by
  decide

/-- Razlaga: A premaga B in C neposredno, z D izgubi, a premaga B, ki je premagala D; A je kralj.
trditev: MAT-TEK-SS/ekstremalni-princip#a-je-kralj
besedilo: »B in C je A premagala neposredno. Z D je izgubila, a A je premagala B, B pa je premagala D. Za vsako skupino ima A torej zmago neposredno ali v dveh korakih: A je kralj.« -/
theorem a_je_kralj : festival 0 1 ∧ festival 0 2 ∧ festival 3 0 ∧ festival 0 1 ∧ festival 1 3 ∧ Kralj festival 0 :=
  ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- Razlaga (premisli): D je kralj (premagala je A, A pa B in C), C ni kralj (premagala je samo D, D pa ne B).
trditev: MAT-TEK-SS/ekstremalni-princip#d-in-c
besedilo: »D je kralj: premagala je A, A pa je premagala B in C. C ni kralj: premagala je samo D, D pa ni premagala B.« -/
theorem d_in_c :
    (Kralj festival 3 ∧ festival 3 0 ∧ festival 0 1 ∧ festival 0 2) ∧
      ¬ Kralj festival 2 ∧ (∀ y, festival 2 y ↔ y = 3) ∧ ¬ festival 3 1 :=
  ⟨⟨by decide, by decide, by decide, by decide⟩, by decide, by decide, by decide⟩

/-- Dokaz o kralju: če skupina X na turnirju ne doseže Y niti v dveh korakih, je Y premagala X in vse, ki jih je premagala X,
zato ima vsaj m + 1 zmag, kjer je m število zmag X.
trditev: MAT-TEK-SS/ekstremalni-princip#vec-zmag
besedilo: »Torej X ni premagala Y, in ker neodločenih izidov ni, je Y premagala X. Poleg tega nobena od $m$ skupin, ki jih je premagala X, ni premagala Y, zato je Y premagala vse te. Y ima tako vsaj $m + 1$ zmag, več kot X.« -/
theorem vec_zmag {α : Type*} [Fintype α] {R : α → α → Prop} [DecidableRel R] (hR : Turnir R) {x y : α}
    (hxy : y ≠ x) (h : ¬ (R x y ∨ ∃ z, R x z ∧ R z y)) :
    R y x ∧ (∀ z, R x z → R y z) ∧ zmage R x + 1 ≤ zmage R y ∧ zmage R x < zmage R y := by
  classical
  push Not at h
  have h1 : R y x := (hR.2 y x hxy).mpr h.1
  have h2 : ∀ z, R x z → R y z := fun z hz => (hR.2 y z (by rintro rfl; exact h.1 hz)).mpr (h.2 z hz)
  have h3 : zmage R x + 1 ≤ zmage R y := by
    rw [← card_insert_of_notMem (a := x) (s := univ.filter fun z => R x z) (by simpa using hR.1 x)]
    refine card_le_card fun z hz => ?_
    rcases Finset.mem_insert.mp hz with rfl | hz
    · simpa using h1
    · simpa using h2 z (by simpa using hz)
  exact ⟨h1, h2, h3, h3⟩

example := vec_zmag (R := festival) (by decide) (x := 2) (y := 1) (by decide) (by decide)

/-- Povzetek: na vsakem turnirju je skupina z največ zmagami kralj.
trditev: MAT-TEK-SS/ekstremalni-princip#kralj
besedilo: »Kralj turnirja: skupina z največ zmagami premaga vsako drugo neposredno ali v dveh korakih.« -/
theorem kralj {α : Type*} [Fintype α] {R : α → α → Prop} [DecidableRel R] (hR : Turnir R) {x : α}
    (hx : ∀ y, zmage R y ≤ zmage R x) : Kralj R x := by
  intro y hy
  by_contra h
  exact absurd (hx y) (not_le.mpr (vec_zmag hR hy h).2.2.2)

example := kralj (R := festival) (by decide) (x := 0) (by decide)

/-- Uvod: na vsakem turnirju (z vsaj eno skupino) obstaja kralj: skupina, ki je vsako drugo premagala neposredno ali v dveh
korakih.
trditev: MAT-TEK-SS/ekstremalni-princip#kralj-obstaja
besedilo: »Na **vsakem** takem festivalu, ne glede na izide, obstaja skupina, ki lahko za vsako drugo skupino reče:« -/
theorem kralj_obstaja {α : Type*} [Finite α] [Nonempty α] (R : α → α → Prop) (hR : Turnir R) : ∃ x, Kralj R x := by
  classical
  have := Fintype.ofFinite α
  obtain ⟨x, -, hx⟩ := exists_max_image (univ : Finset α) (zmage R) univ_nonempty
  exact ⟨x, kralj hR fun y => hx y (Finset.mem_univ y)⟩

example := kralj_obstaja festival (by decide)

/-- Pogoste napake: skupin z največ zmagami je lahko več (na festivalu A in B, obe z 2), kralj je vsaka od njih.
trditev: MAT-TEK-SS/ekstremalni-princip#vec-najboljsih
besedilo: »Skupin z največ zmagami je lahko več. Dokaz mora delovati za katero koli izbrano.« -/
theorem vec_najboljsih :
    (∀ y, zmage festival y ≤ zmage festival 0) ∧ (∀ y, zmage festival y ≤ zmage festival 1) ∧
      Kralj festival 0 ∧ Kralj festival 1 :=
  ⟨by decide, by decide, by decide, by decide⟩

/-- Pogoste napake: skupina C ima najmanj zmag, a ni kralj.
trditev: MAT-TEK-SS/ekstremalni-princip#napacen-ekstrem
besedilo: »Pri kralju turnirja skupina z najmanj zmagami ne deluje vedno (v tabeli zgoraj C ni kralj).« -/
theorem napacen_ekstrem : (∀ y, zmage festival 2 ≤ zmage festival y) ∧ ¬ Kralj festival 2 := by decide

/-! ## Neskončni spust -/

/-- Neskončni spust: zaporedje pozitivnih celih števil ne more strogo padati v nedogled.
trditev: MAT-TEK-SS/ekstremalni-princip#ni-neskoncnega-padanja
besedilo: »Zaporedje pozitivnih celih števil ne more strogo padati v nedogled.« -/
theorem ni_neskoncnega_padanja : ¬ ∃ a : ℕ → ℤ, (∀ n, 0 < a n) ∧ ∀ n, a (n + 1) < a n := by
  rintro ⟨a, h0, h⟩
  have key : ∀ n : ℕ, a n ≤ a 0 - n := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => have := h n; push_cast; omega
  have h1 := key (a 0).toNat
  have h2 := h0 (a 0).toNat
  have h3 := h0 0
  omega

/-- Neskončni spust: če iz vsake rešitve (velikosti n) znaš sestaviti manjšo, rešitve ni.
trditev: MAT-TEK-SS/ekstremalni-princip#spust
besedilo: »Če iz vsake rešitve naloge znaš sestaviti manjšo, rešitve ni.« -/
theorem spust (P : ℕ → Prop) (h : ∀ n, P n → ∃ m < n, P m) : ∀ n, ¬ P n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih => intro hn; obtain ⟨m, hm, hP⟩ := h n hn; exact ih m hm hP

example := spust (fun n => n < 0) (fun n hn => absurd hn (Nat.not_lt_zero n))

/-- Tritonus: če je f¹² = 2 (12 enakih poltonov podvoji frekvenco), je f⁶ · f⁶ = 2 in f⁶ = √2; ton nad 440 ima frekvenco
440√2, približno 440 · 1,4142 ≈ 622,25 (oboje na manj kot 0,005 natančno).
trditev: MAT-TEK-SS/ekstremalni-princip#tritonus
besedilo: »zato velja $f^6 \cdot f^6 = 2$ in tritonus pomnoži frekvenco z $\sqrt{2}$. Ton, ki je tritonus nad $440\,\mathrm{Hz}$, ima frekvenco približno $440 \cdot 1{,}4142 \approx 622{,}25\,\mathrm{Hz}$.« -/
theorem tritonus (f : ℝ) (hf : 0 < f) (h : f ^ 12 = 2) :
    f ^ 6 * f ^ 6 = 2 ∧ f ^ 6 = √2 ∧ |440 * f ^ 6 - 622.25| < 0.005 ∧ |(440 : ℝ) * 1.4142 - 622.25| < 0.005 := by
  have h1 : f ^ 6 * f ^ 6 = 2 := by rw [← h]; ring
  have h2 : f ^ 6 = √2 := by
    rw [eq_comm, Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by positivity)]; exact h1.symm
  have l : (1.414205 : ℝ) < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u : √2 < (1.414215 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨h1, h2, ?_, ?_⟩
  · rw [h2, abs_lt]; constructor <;> linarith
  · rw [abs_lt]; constructor <;> norm_num

example := tritonus ((2 : ℝ) ^ ((1 : ℝ) / 12)) (by positivity) (by
  rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num)

/-- Spust za √2: iz √2 = p/q (p, q pozitivni) sledi p² = 2q², p = 2r, 4r² = 2q², q² = 2r², √2 = q/r in q = p/√2 < p.
izpolnljivo: ročno – dokaz s protislovjem: takih p, q ni, kar je sklep lekcije (`tritonus_ni_razmerje`).
trditev: MAT-TEK-SS/ekstremalni-princip#koren-2-spust
besedilo: »Kvadriramo in dobimo enačbo $p^2 = 2q^2$. Desna stran je soda, kvadrat lihega števila pa je lih, zato je $p$ sod: $p = 2r$. Vstavimo in dobimo $4r^2 = 2q^2$, torej enačbo $q^2 = 2r^2$. Zdaj je tudi $\sqrt{2} = \frac{q}{r}$, pri tem pa je $q < p$, ker je $q = \frac{p}{\sqrt{2}}$. Našli smo zapis z manjšim števcem, kar nasprotuje izbiri.« -/
theorem koren_2_spust {p q : ℕ} (hp : 0 < p) (hq : 0 < q) (h : √2 = (p : ℝ) / q) :
    p ^ 2 = 2 * q ^ 2 ∧ (∀ n : ℕ, Odd n → Odd (n ^ 2)) ∧
      ∃ r : ℕ, 0 < r ∧ p = 2 * r ∧ 4 * r ^ 2 = 2 * q ^ 2 ∧ q ^ 2 = 2 * r ^ 2 ∧ √2 = (q : ℝ) / r ∧
        (q : ℝ) = p / √2 ∧ q < p := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have h1 : (p : ℝ) = √2 * q := by rw [h]; field_simp
  have h2 : p ^ 2 = 2 * q ^ 2 := by
    have : (p : ℝ) ^ 2 = 2 * q ^ 2 := by rw [h1, mul_pow, Real.sq_sqrt (by norm_num)]
    exact_mod_cast this
  obtain ⟨r, rfl⟩ : 2 ∣ p := Nat.prime_two.dvd_of_dvd_pow (Dvd.intro _ h2.symm)
  have hr : 0 < r := by omega
  have h3 : q ^ 2 = 2 * r ^ 2 := by nlinarith
  refine ⟨h2, fun n hn => hn.pow, r, hr, rfl, by nlinarith, h3, ?_, ?_, by nlinarith⟩
  · have hr' : (0 : ℝ) < r := by exact_mod_cast hr
    rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by positivity)]
    have : (q : ℝ) ^ 2 = 2 * r ^ 2 := by exact_mod_cast h3
    field_simp
    linarith
  · rw [h1]; field_simp

/-- √2 ni ulomek pozitivnih celih števil, zato razmerje frekvenc tritonusa f⁶ (kjer je f¹² = 2) ni razmerje celih števil,
torej tudi ne 3 : 2.
trditev: MAT-TEK-SS/ekstremalni-princip#tritonus-ni-razmerje
besedilo: »Tritonus v enakomerni uglasitvi nima razmerja celih števil.« -/
theorem tritonus_ni_razmerje (f : ℝ) (hf : 0 < f) (h : f ^ 12 = 2) :
    (¬ ∃ p q : ℕ, 0 < p ∧ 0 < q ∧ √2 = (p : ℝ) / q) ∧ ¬ ∃ p q : ℕ, 0 < p ∧ 0 < q ∧ f ^ 6 = (p : ℝ) / q := by
  have key : ¬ ∃ p q : ℕ, 0 < p ∧ 0 < q ∧ √2 = (p : ℝ) / q := by
    rintro ⟨p, q, hp, hq, h⟩
    refine spust (fun p => ∃ q : ℕ, 0 < p ∧ 0 < q ∧ √2 = (p : ℝ) / q) ?_ p ⟨q, hp, hq, h⟩
    rintro p ⟨q, hp, hq, h⟩
    obtain ⟨-, -, r, hr, -, -, -, h', -, hlt⟩ := koren_2_spust hp hq h
    exact ⟨q, hlt, r, hq, hr, h'⟩
  exact ⟨key, by rw [(tritonus f hf h).2.1]; exact key⟩

example := tritonus_ni_razmerje ((2 : ℝ) ^ ((1 : ℝ) / 12)) (by positivity) (by
  rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num)

/-- Isti dokaz za √4 = p/q: p² = 4q², p = 2r, 4r² = 4q², r = q; ulomek q/r je 1 in ne √4; √4 = 2/1.
trditev: MAT-TEK-SS/ekstremalni-princip#koren-4
besedilo: »Dobimo enačbo $p^2 = 4q^2$, zato je $p$ sod, $p = 2r$. Vstavimo in dobimo enačbo $4r^2 = 4q^2$, torej $r = q$. Ulomek $\frac{q}{r}$ je zdaj enak $1$, ne $\sqrt{4}$, zato nismo dobili novega zapisa z manjšim števcem.« -/
theorem koren_4 {p q : ℕ} (hp : 0 < p) (hq : 0 < q) (h : √4 = (p : ℝ) / q) :
    p ^ 2 = 4 * q ^ 2 ∧
      (∃ r : ℕ, p = 2 * r ∧ 4 * r ^ 2 = 4 * q ^ 2 ∧ r = q ∧ (q : ℝ) / r = 1 ∧ (q : ℝ) / r ≠ √4) ∧ √4 = (2 : ℝ) / 1 := by
  have h4 : √4 = (2 : ℝ) := by
    rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  have h1 : p = 2 * q := by
    have : (p : ℝ) = 2 * q := by rw [← h4, h]; field_simp
    exact_mod_cast this
  have h5 : (q : ℝ) / q = 1 := div_self hq'.ne'
  exact ⟨by rw [h1]; ring, ⟨q, h1, rfl, rfl, h5, by rw [h5, h4]; norm_num⟩, by rw [h4]; norm_num⟩

example := koren_4 (p := 2) (q := 1) (by norm_num) (by norm_num) (by
  rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num)

/-! ## Primer 1: zvočniki v krogu -/

/-- Primer 1, korak 1: med 12 glasnostmi je ena največja, M = g_i.
trditev: MAT-TEK-SS/ekstremalni-princip#zvocniki-najvecja
besedilo: »Glasnosti je končno mnogo, zato je ena od njih največja. Naj bo $M = g_i$.« -/
theorem zvocniki_najvecja (g : ℕ → ℝ) :
    ∃ M, (∃ i ∈ Finset.Icc 1 12, M = g i) ∧ ∀ j ∈ Finset.Icc 1 12, g j ≤ M := by
  obtain ⟨i, hi, h⟩ := exists_max_image (Finset.Icc 1 12) g ⟨1, by decide⟩
  exact ⟨g i, ⟨i, hi, rfl⟩, h⟩

/-- Primer 1, korak 2: če sta a, b ≤ M, je povprečje enako M natanko za a = b = M; če je eno manjše, je povprečje manjše.
trditev: MAT-TEK-SS/ekstremalni-princip#zvocniki-soseda
besedilo: »Oba soseda imata glasnost največ $M$. Njuno povprečje je enako $M$ samo, če sta obe enaki $M$. Če bi bila ena manjša, bi bilo povprečje manjše od $M$.« -/
theorem zvocniki_soseda (a b M : ℝ) (ha : a ≤ M) (hb : b ≤ M) :
    ((a + b) / 2 = M ↔ a = M ∧ b = M) ∧ ((a < M ∨ b < M) → (a + b) / 2 < M) := by
  refine ⟨⟨fun h => ⟨by linarith, by linarith⟩, fun ⟨h1, h2⟩ => by rw [h1, h2]; ring⟩, ?_⟩
  rintro (h | h) <;> linarith

example := (zvocniki_soseda 1 2 2 (by norm_num) (by norm_num)).2 (Or.inl (by norm_num))

/-- Primer 1, pogoj in ekstremni objekt: če je g₀ = g₁₂, g₁₃ = g₁ in g_i = (g_{i−1} + g_{i+1})/2 za i = 1, …, 12, obstaja
zvočnik z največjo glasnostjo M in soseda vsakega takega zvočnika imata glasnost M.
trditev: MAT-TEK-SS/ekstremalni-princip#zvocniki-pogoj
besedilo: »Pogoj za vsak $i$ (indeksi v krogu, $g_0 = g_{12}$ in $g_{13} = g_1$): $g_i = \frac{g_{i-1} + g_{i+1}}{2}$. Ekstremni objekt: zvočnik z največjo glasnostjo $M$.« -/
theorem zvocniki_pogoj (g : ℕ → ℝ) (h0 : g 0 = g 12) (h13 : g 13 = g 1)
    (h : ∀ i ∈ Finset.Icc 1 12, g i = (g (i - 1) + g (i + 1)) / 2) :
    ∃ M, (∃ i ∈ Finset.Icc 1 12, g i = M) ∧ (∀ j ∈ Finset.Icc 1 12, g j ≤ M) ∧
      ∀ i ∈ Finset.Icc 1 12, g i = M → g (i - 1) = M ∧ g (i + 1) = M := by
  obtain ⟨M, ⟨i, hi, hM⟩, hmax⟩ := zvocniki_najvecja g
  have all : ∀ j ≤ 13, g j ≤ M := by
    intro j hj
    rcases Nat.eq_zero_or_pos j with rfl | hj0
    · rw [h0]; exact hmax 12 (by decide)
    · rcases Nat.lt_or_ge j 13 with h' | h'
      · exact hmax j (Finset.mem_Icc.mpr ⟨hj0, by omega⟩)
      · obtain rfl : j = 13 := by omega
        rw [h13]; exact hmax 1 (by decide)
  refine ⟨M, ⟨i, hi, hM.symm⟩, hmax, fun k hk hgk => ?_⟩
  have hk' := Finset.mem_Icc.mp hk
  exact (zvocniki_soseda _ _ M (all _ (by omega)) (all _ (by omega))).1.mp (by rw [← h k hk, hgk])

example := zvocniki_pogoj (fun _ => 3) rfl rfl (fun _ _ => by norm_num)

/-- Primer 1, odgovor: vsi zvočniki imajo največjo glasnost M, torej so enako glasni.
trditev: MAT-TEK-SS/ekstremalni-princip#zvocniki-odgovor
besedilo: »Odgovor: vsi zvočniki imajo glasnost $M$, torej so enako glasni.« -/
theorem zvocniki_odgovor (g : ℕ → ℝ) (h0 : g 0 = g 12) (h13 : g 13 = g 1)
    (h : ∀ i ∈ Finset.Icc 1 12, g i = (g (i - 1) + g (i + 1)) / 2) :
    ∃ M, IsGreatest {x | ∃ i ∈ Finset.Icc 1 12, g i = x} M ∧ ∀ i ∈ Finset.Icc 1 12, g i = M := by
  obtain ⟨M, ⟨i, hi, hM⟩, hmax, hs⟩ := zvocniki_pogoj g h0 h13 h
  have up : ∀ k, i + k ≤ 12 → g (i + k) = M := by
    intro k
    induction k with
    | zero => intro _; exact hM
    | succ k ih =>
      intro hk
      exact (hs (i + k) (Finset.mem_Icc.mpr ⟨by have := Finset.mem_Icc.mp hi; omega, by omega⟩) (ih (by omega))).2
  have down : ∀ k, k < 12 → g (12 - k) = M := by
    intro k
    induction k with
    | zero => intro _; have := up (12 - i) (by have := Finset.mem_Icc.mp hi; omega)
              rwa [show i + (12 - i) = 12 by have := Finset.mem_Icc.mp hi; omega] at this
    | succ k ih =>
      intro hk
      exact (hs (12 - k) (Finset.mem_Icc.mpr ⟨by omega, by omega⟩) (ih (by omega))).1
  refine ⟨M, ⟨⟨i, hi, hM⟩, ?_⟩, fun j hj => ?_⟩
  · rintro x ⟨j, hj, rfl⟩; exact hmax j hj
  · have hj' := Finset.mem_Icc.mp hj
    have := down (12 - j) (by omega)
    rwa [show 12 - (12 - j) = j by omega] at this

example := zvocniki_odgovor (fun _ => 3) rfl rfl (fun _ _ => by norm_num)

/-! ## Primer 2: dueti -/

/-- Pot v grafu: seznam različnih točk, v katerem sta zaporedni točki povezani. -/
def Pot {V : Type*} (G : SimpleGraph V) (l : List V) : Prop := l.Nodup ∧ l.IsChain G.Adj

/-- Najdaljša pot v grafu. -/
def NajdaljsaPot {V : Type*} (G : SimpleGraph V) (l : List V) : Prop := Pot G l ∧ ∀ l', Pot G l' → l'.length ≤ l.length

/-- Sklenjen krog (cikel): pot z vsaj tremi točkami, katere zadnja točka je povezana s prvo. -/
def Krog {V : Type*} (G : SimpleGraph V) (l : List V) : Prop :=
  Pot G l ∧ 3 ≤ l.length ∧ ∃ a b, l.head? = some a ∧ l.getLast? = some b ∧ G.Adj b a

/-- Primer 2, korak 2: v končnem grafu obstaja najdaljša pot.
trditev: MAT-TEK-SS/ekstremalni-princip#najdaljsa-pot
besedilo: »Točk je končno mnogo, zato je tudi poti končno mnogo in ena je najdaljša: $v_1, v_2, \dots, v_k$.« -/
theorem najdaljsa_pot {V : Type*} [Finite V] (G : SimpleGraph V) : {l | Pot G l}.Finite ∧ ∃ l, NajdaljsaPot G l := by
  have hfin : {l | Pot G l}.Finite := by
    have := Fintype.ofFinite V
    refine (List.finite_length_le V (Fintype.card V)).subset fun l hl => ?_
    exact hl.1.length_le_card
  have hne : {l | Pot G l}.Nonempty := ⟨[], List.nodup_nil, List.isChain_nil⟩
  obtain ⟨l, hl, hmax⟩ := Set.exists_max_image _ List.length hfin hne
  exact ⟨hfin, l, hl, hmax⟩

/-- Primer 2, korak 3: vsak sosed krajišča v₁ najdaljše poti leži na poti; sicer bi ga dodali pred v₁ in dobili daljšo pot.
trditev: MAT-TEK-SS/ekstremalni-princip#sosedi-na-poti
besedilo: »Vsak sosed točke $v_1$ leži na poti. Če kateri ne bi, bi ga dodali pred $v_1$ in dobili daljšo pot.« -/
theorem sosedi_na_poti {V : Type*} (G : SimpleGraph V) {a : V} {t : List V} (h : NajdaljsaPot G (a :: t)) {w : V}
    (hw : G.Adj a w) : w ∈ t := by
  by_contra hn
  have h1 : Pot G (w :: a :: t) :=
    ⟨List.nodup_cons.mpr ⟨by simp [hn, hw.ne'], h.1.1⟩, List.isChain_cons_cons.mpr ⟨hw.symm, h.1.2⟩⟩
  have := h.2 _ h1
  simp at this

example := sosedi_na_poti (⊤ : SimpleGraph (Fin 2)) (a := 0) (t := [1])
  ⟨⟨by decide, by simp⟩, fun l hl => by simpa using hl.1.length_le_card⟩ (w := 1) (by simp)

/-- Primer 2, korak 4: trije različni indeksi, ki so vsi vsaj 2, imajo največjega vsaj 4.
trditev: MAT-TEK-SS/ekstremalni-princip#najvecji-indeks
besedilo: »Njihovi indeksi so različni in vsaj $2$, zato je največji izmed njih vsaj $4$.« -/
theorem najvecji_indeks (s : Finset ℕ) (h : ∀ i ∈ s, 2 ≤ i) (hs : 3 ≤ #s) : ∃ j, IsGreatest (s : Set ℕ) j ∧ 4 ≤ j := by
  have hne : s.Nonempty := card_pos.mp (by omega)
  refine ⟨s.max' hne, s.isGreatest_max' hne, ?_⟩
  by_contra hlt
  have : s ⊆ Finset.Icc 2 3 := fun i hi =>
    Finset.mem_Icc.mpr ⟨h i hi, by have := s.le_max' i hi; omega⟩
  have := card_le_card this
  simp at this
  omega

example := najvecji_indeks {2, 3, 4} (by decide) (by decide)

/-- Primer 2, korak 5: naj bo v₁, …, v_k najdaljša pot (indeks točke v je njeno mesto na poti) in naj ima v₁ vsaj d ≥ 2 sosedov.
Indeksi sosedov so različni in vsaj 2, največji izmed njih j je vsaj d + 1, točke v₁, …, v_j pa v tem vrstnem redu tvorijo krog.
trditev: MAT-TEK-SS/ekstremalni-princip#krog-na-poti
besedilo: »Glasbeniki $v_1, v_2, \dots, v_j$ sedejo v krog v tem vrstnem redu. Zaporedna sta povezana po poti, zadnji $v_j$ pa je sosed prvega $v_1$.« -/
theorem krog_na_poti {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] {d : ℕ} (hd : 2 ≤ d)
    {a : V} {t : List V} (hl : NajdaljsaPot G (a :: t)) (h : d ≤ G.degree a) :
    (∀ v w, G.Adj a v → G.Adj a w → (a :: t).idxOf v + 1 = (a :: t).idxOf w + 1 → v = w) ∧
      (∀ w, G.Adj a w → 2 ≤ (a :: t).idxOf w + 1) ∧
      ∃ j, IsGreatest {i | ∃ w, G.Adj a w ∧ i = (a :: t).idxOf w + 1} j ∧ d + 1 ≤ j ∧ ((a :: t).take j).length = j ∧
        Krog G ((a :: t).take j) := by
  have hi : ∀ w, G.Adj a w → (a :: t).idxOf w + 1 = t.idxOf w + 2 := fun w hw => by
    rw [List.idxOf_cons_ne _ hw.ne]
  have hN : 0 < #(G.neighborFinset a) := by rw [G.card_neighborFinset_eq_degree]; omega
  obtain ⟨w, hw, hmax⟩ := exists_max_image (G.neighborFinset a) (fun x => t.idxOf x) (card_pos.mp hN)
  have hwa : G.Adj a w := (G.mem_neighborFinset a w).mp hw
  have hwt := sosedi_na_poti G hl hwa
  have hk : t.idxOf w < t.length := List.idxOf_lt_length_iff.mpr hwt
  have hsub : G.neighborFinset a ⊆ (t.take (t.idxOf w + 1)).toFinset := by
    intro x hx
    have hxt := sosedi_na_poti G hl ((G.mem_neighborFinset a x).mp hx)
    have hxk : t.idxOf x < t.length := List.idxOf_lt_length_iff.mpr hxt
    have := hmax x hx
    rw [List.mem_toFinset, List.mem_take_iff_getElem]
    exact ⟨t.idxOf x, by simp only [lt_min_iff]; omega, List.getElem_idxOf hxk⟩
  have hlen : d ≤ (t.take (t.idxOf w + 1)).length :=
    calc d ≤ G.degree a := h
      _ = #(G.neighborFinset a) := (G.card_neighborFinset_eq_degree a).symm
      _ ≤ _ := card_le_card hsub
      _ ≤ _ := List.toFinset_card_le _
  have hpre : (a :: t).take (t.idxOf w + 2) <+: a :: t := List.take_prefix _ _
  have hle : d ≤ t.idxOf w + 1 := hlen.trans (List.length_take_le _ _)
  have hlj : ((a :: t).take (t.idxOf w + 2)).length = t.idxOf w + 2 := by
    rw [List.length_take, List.length_cons]; omega
  refine ⟨fun v x hv hx e => ?_, fun x hx => by rw [hi x hx]; omega, t.idxOf w + 2, ⟨⟨w, hwa, (hi w hwa).symm⟩, ?_⟩,
    by omega, hlj, ⟨hl.1.1.sublist hpre.sublist, hl.1.2.prefix hpre⟩, by omega, a, w, rfl, ?_, hwa.symm⟩
  · exact (List.idxOf_inj (List.mem_cons_of_mem a (sosedi_na_poti G hl hv))).mp (by omega)
  · rintro i ⟨x, hx, rfl⟩
    have := hmax x ((G.mem_neighborFinset a x).mpr hx)
    rw [hi x hx]
    omega
  · rw [List.take_succ_cons, List.take_succ_eq_append_getElem hk, ← List.cons_append, List.getLast?_append,
      List.getElem_idxOf hk]
    rfl

example := krog_na_poti (⊤ : SimpleGraph (Fin 4)) (d := 3) (by norm_num) (a := 0) (t := [1, 2, 3])
  ⟨⟨by decide, by simp⟩, fun l hl => by simpa using hl.1.length_le_card⟩ (by decide)

/-- Pomožno: najdaljša pot v nepraznem grafu ima začetno točko.
pomozno -/
theorem najdaljsa_neprazna {V : Type*} [Finite V] [Nonempty V] (G : SimpleGraph V) : ∃ a t, NajdaljsaPot G (a :: t) := by
  obtain ⟨-, l, hl⟩ := najdaljsa_pot G
  rcases l with _ | ⟨a, t⟩
  · have := hl.2 [Classical.arbitrary V] ⟨by simp, by simp⟩
    simp at this
  · exact ⟨a, t, hl⟩

/-- Povzetek: vsi sosedi krajišča najdaljše poti ležijo na poti; če ima v končnem nepraznem grafu vsaka točka stopnjo vsaj
d ≥ 2, je na začetku najdaljše poti p krog l z vsaj d + 1 točkami.
trditev: MAT-TEK-SS/ekstremalni-princip#krog
besedilo: »Najdaljša pot v grafu: vsi sosedi krajišča ležijo na poti. Če ima vsaka točka stopnjo vsaj $d \ge 2$, obstaja cikel z vsaj $d + 1$ točkami.« -/
theorem krog {V : Type*} [Fintype V] [Nonempty V] (G : SimpleGraph V) [DecidableRel G.Adj] {d : ℕ} (hd : 2 ≤ d)
    (h : ∀ v, d ≤ G.degree v) :
    (∀ a t, NajdaljsaPot G (a :: t) → ∀ w, G.Adj a w → w ∈ t) ∧
      ∃ p l, NajdaljsaPot G p ∧ l <+: p ∧ Krog G l ∧ d + 1 ≤ l.length := by
  classical
  refine ⟨fun a t ht w hw => sosedi_na_poti G ht hw, ?_⟩
  obtain ⟨a, t, hl⟩ := najdaljsa_neprazna G
  obtain ⟨-, -, j, -, hj, hlj, hK⟩ := krog_na_poti G hd hl (h a)
  exact ⟨a :: t, (a :: t).take j, hl, List.take_prefix _ _, hK, by omega⟩

example := krog (⊤ : SimpleGraph (Fin 4)) (d := 3) (by norm_num) (by decide)

/-- Primer 2, odgovor: 12 glasbenikov, vsak je igral z vsaj 3 drugimi: na začetku najdaljše poti p je krog l z j ≥ 4
glasbeniki, v katerem je vsak igral z obema sosedoma.
trditev: MAT-TEK-SS/ekstremalni-princip#dueti
besedilo: »Odgovor: v krogu je $j \ge 4$ glasbenikov in vsak je igral z obema sosedoma.« -/
theorem dueti (G : SimpleGraph (Fin 12)) [DecidableRel G.Adj] (h : ∀ v, 3 ≤ G.degree v) :
    ∃ p l, NajdaljsaPot G p ∧ l <+: p ∧ Krog G l ∧ 4 ≤ l.length := (krog G (by norm_num) h).2

example := dueti (⊤ : SimpleGraph (Fin 12)) (by decide)

/-! ## Primer 3: x² + y² = 3z² -/

/-- Primer 3, obrazec: kvadrat celega števila da pri deljenju s 3 ostanek 0 ali 1.
trditev: MAT-TEK-SS/ekstremalni-princip#kvadrat-mod-3
besedilo: »Kvadrat celega števila da pri deljenju s $3$ ostanek $0$ ali $1$.« -/
theorem kvadrat_mod_3 (n : ℤ) : n ^ 2 % 3 = 0 ∨ n ^ 2 % 3 = 1 := by
  have h : n % 3 = 0 ∨ n % 3 = 1 ∨ n % 3 = 2 := by omega
  rcases h with h | h | h <;> simp [pow_two, Int.mul_emod, h]

/-- Pomožno: kvadrat je deljiv s 3 natanko tedaj, ko je število deljivo s 3.
pomozno -/
theorem tri_deli {n : ℤ} (h : n ^ 2 % 3 = 0) : ∃ a, n = 3 * a :=
  Int.prime_three.dvd_of_dvd_pow (Int.dvd_of_emod_eq_zero h)

/-- Primer 3, korak 1: (3t)² = 9t², (3t ± 1)² = 9t² ± 6t + 1 z ostankom 1.
trditev: MAT-TEK-SS/ekstremalni-princip#kvadrat-3t
besedilo: »Zakaj samo $0$ ali $1$: število oblike $3t$ ima kvadrat $9t^2$, število oblike $3t \pm 1$ pa kvadrat $9t^2 \pm 6t + 1$, ki da ostanek $1$.« -/
theorem kvadrat_3t (t : ℤ) :
    (3 * t) ^ 2 = 9 * t ^ 2 ∧ (3 * t + 1) ^ 2 = 9 * t ^ 2 + 6 * t + 1 ∧ (3 * t - 1) ^ 2 = 9 * t ^ 2 - 6 * t + 1 ∧
      (9 * t ^ 2 + 6 * t + 1) % 3 = 1 ∧ (9 * t ^ 2 - 6 * t + 1) % 3 = 1 ∧
      ∀ n : ℤ, ∃ s, n = 3 * s ∨ n = 3 * s + 1 ∨ n = 3 * s - 1 :=
  ⟨by ring, by ring, by ring, by omega, by omega, fun n => ⟨(n + 1) / 3, by omega⟩⟩

/-- Primer 3, korak 3: ostanka x² in y² sta 0 ali 1, njuna vsota je deljiva s 3 le, če sta oba 0; zato x = 3a, y = 3b.
trditev: MAT-TEK-SS/ekstremalni-princip#x-y-deljiva
besedilo: »Desna stran $3z^2$ je deljiva s $3$. Ostanka $x^2$ in $y^2$ sta $0$ ali $1$, vsota ostankov je deljiva s $3$ le, če sta oba $0$. Torej sta $x$ in $y$ deljiva s $3$: $x = 3a$, $y = 3b$.« -/
theorem x_y_deljiva (x y z : ℤ) (h : x ^ 2 + y ^ 2 = 3 * z ^ 2) :
    3 ∣ 3 * z ^ 2 ∧ (3 ∣ x ^ 2 % 3 + y ^ 2 % 3 ↔ x ^ 2 % 3 = 0 ∧ y ^ 2 % 3 = 0) ∧ ∃ a b, x = 3 * a ∧ y = 3 * b := by
  have hx := kvadrat_mod_3 x
  have hy := kvadrat_mod_3 y
  obtain ⟨a, ha⟩ := tri_deli (n := x) (by omega)
  obtain ⟨b, hb⟩ := tri_deli (n := y) (by omega)
  exact ⟨Dvd.intro _ rfl, by omega, a, b, ha, hb⟩

example := x_y_deljiva 0 0 0 (by norm_num)

/-- Primer 3, korak 4: iz (3a)² + (3b)² = 3z² sledi 9a² + 9b² = 3z², z² = 3(a² + b²) in z = 3c.
trditev: MAT-TEK-SS/ekstremalni-princip#z-deljiv
besedilo: »Vstavimo: $9a^2 + 9b^2 = 3z^2$, zato velja enačba $z^2 = 3(a^2 + b^2)$. Tudi $z^2$ je deljiv s $3$, zato je po 1. koraku $z$ deljiv s $3$: $z = 3c$.« -/
theorem z_deljiv (a b z : ℤ) (h : (3 * a) ^ 2 + (3 * b) ^ 2 = 3 * z ^ 2) :
    9 * a ^ 2 + 9 * b ^ 2 = 3 * z ^ 2 ∧ z ^ 2 = 3 * (a ^ 2 + b ^ 2) ∧ 3 ∣ z ^ 2 ∧ ∃ c, z = 3 * c := by
  have h1 : 9 * a ^ 2 + 9 * b ^ 2 = 3 * z ^ 2 := by rw [← h]; ring
  have h2 : z ^ 2 = 3 * (a ^ 2 + b ^ 2) := by linarith
  exact ⟨h1, h2, Dvd.intro _ h2.symm, tri_deli (by omega)⟩

example := z_deljiv 0 0 0 (by norm_num)

/-- Primer 3, korak 5: iz (3c)² = 3(a² + b²) sledi 9c² = 3(a² + b²) in a² + b² = 3c².
trditev: MAT-TEK-SS/ekstremalni-princip#ista-enacba
besedilo: »Vstavimo še to: $9c^2 = 3(a^2 + b^2)$, torej velja enačba $a^2 + b^2 = 3c^2$.« -/
theorem ista_enacba (a b c : ℤ) (h : (3 * c) ^ 2 = 3 * (a ^ 2 + b ^ 2)) :
    9 * c ^ 2 = 3 * (a ^ 2 + b ^ 2) ∧ a ^ 2 + b ^ 2 = 3 * c ^ 2 := by
  constructor <;> nlinarith

example := ista_enacba 0 0 0 (by norm_num)

/-- Pomožno: iz rešitve x² + y² = 3z² v celih številih dobimo trikrat manjšo.
pomozno -/
theorem manjsa_3 {x y z : ℤ} (h : x ^ 2 + y ^ 2 = 3 * z ^ 2) :
    ∃ a b c, x = 3 * a ∧ y = 3 * b ∧ z = 3 * c ∧ a ^ 2 + b ^ 2 = 3 * c ^ 2 := by
  obtain ⟨-, -, a, b, rfl, rfl⟩ := x_y_deljiva x y z h
  obtain ⟨-, h2, -, c, rfl⟩ := z_deljiv a b z h
  exact ⟨a, b, c, rfl, rfl, rfl, (ista_enacba a b c h2).2⟩

/-- Pomožno: če iz vsake pozitivne rešitve dobimo pozitivno rešitev z manjšim z, rešitev ni.
pomozno -/
theorem spust_z (P : ℤ → ℤ → ℤ → Prop) (hP : ∀ x y z, P x y z → 0 < z)
    (h : ∀ x y z, P x y z → ∃ a b c, P a b c ∧ c < z) : ¬ ∃ x y z, P x y z := by
  rintro ⟨x, y, z, hxyz⟩
  refine spust (fun n => ∃ x y z, P x y z ∧ z.toNat = n) ?_ z.toNat ⟨x, y, z, hxyz, rfl⟩
  rintro n ⟨x, y, z, hs, rfl⟩
  obtain ⟨a, b, c, hc, hlt⟩ := h x y z hs
  exact ⟨c.toNat, by have := hP _ _ _ hs; have := hP _ _ _ hc; omega, a, b, c, hc, rfl⟩

/-- Primer 3, korak 6: iz pozitivne rešitve dobimo pozitivno rešitev a, b, c iste enačbe s c = z/3 < z.
izpolnljivo: ročno – dokaz s protislovjem: pozitivne rešitve ni, kar je sklep lekcije (`primer_3_odgovor`).
trditev: MAT-TEK-SS/ekstremalni-princip#manjsa-resitev
besedilo: »Števila $a$, $b$, $c$ so pozitivna cela in rešijo isto enačbo, pri tem je $c = \frac{z}{3} < z$. To nasprotuje izbiri najmanjšega $z$.« -/
theorem manjsa_resitev (x y z : ℤ) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) (h : x ^ 2 + y ^ 2 = 3 * z ^ 2) :
    (∃ a b c : ℤ, 0 < a ∧ 0 < b ∧ 0 < c ∧ a ^ 2 + b ^ 2 = 3 * c ^ 2 ∧ (c : ℚ) = z / 3 ∧ c < z) ∧
      ¬ ∀ a b c : ℤ, 0 < a → 0 < b → 0 < c → a ^ 2 + b ^ 2 = 3 * c ^ 2 → z ≤ c := by
  obtain ⟨a, b, c, rfl, rfl, rfl, h'⟩ := manjsa_3 h
  exact ⟨⟨a, b, c, by omega, by omega, by omega, h', by push_cast; ring, by omega⟩,
    fun hm => absurd (hm a b c (by omega) (by omega) (by omega) h') (by omega)⟩

/-- Primer 3, odgovor: pozitivnih celih rešitev ni; edina celoštevilska rešitev je x = y = z = 0.
trditev: MAT-TEK-SS/ekstremalni-princip#primer-3-odgovor
besedilo: »Odgovor: pozitivnih celih rešitev ni. Edina celoštevilska rešitev je $x = y = z = 0$.« -/
theorem primer_3_odgovor :
    (¬ ∃ x y z : ℤ, 0 < x ∧ 0 < y ∧ 0 < z ∧ x ^ 2 + y ^ 2 = 3 * z ^ 2) ∧
      ∀ x y z : ℤ, x ^ 2 + y ^ 2 = 3 * z ^ 2 ↔ x = 0 ∧ y = 0 ∧ z = 0 := by
  have key : ¬ ∃ x y z : ℤ, 0 < z ∧ x ^ 2 + y ^ 2 = 3 * z ^ 2 := by
    refine spust_z (fun x y z => 0 < z ∧ x ^ 2 + y ^ 2 = 3 * z ^ 2) (fun _ _ _ h => h.1) ?_
    rintro x y z ⟨hz, h⟩
    obtain ⟨a, b, c, rfl, rfl, rfl, h'⟩ := manjsa_3 h
    exact ⟨a, b, c, ⟨by omega, h'⟩, by omega⟩
  refine ⟨fun ⟨x, y, z, _, _, hz, h⟩ => key ⟨x, y, z, hz, h⟩, fun x y z => ⟨fun h => ?_, ?_⟩⟩
  · have hz : z = 0 := by
      rcases lt_trichotomy z 0 with h0 | h0 | h0
      · exact absurd ⟨x, y, -z, by omega, by rw [h]; ring⟩ key
      · exact h0
      · exact absurd ⟨x, y, z, h0, h⟩ key
    subst hz
    have hx : x ^ 2 = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
    have hy : y ^ 2 = 0 := by nlinarith [sq_nonneg x, sq_nonneg y]
    exact ⟨by simpa using hx, by simpa using hy, rfl⟩
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-! ## Primer 4: x³ + 2y³ = 4z³ -/

/-- Primer 4, obrazec: kub lihega števila je lih.
trditev: MAT-TEK-SS/ekstremalni-princip#kub-lihega
besedilo: »Kub lihega števila je lih.« -/
theorem kub_lihega (n : ℤ) (h : Odd n) : Odd (n ^ 3) := h.pow

example := kub_lihega 3 (by decide)

/-- Pomožno: če je kub sod, je število sodo.
pomozno -/
theorem sod_kub {n m : ℤ} (h : n ^ 3 = 2 * m) : ∃ a, n = 2 * a :=
  Int.prime_two.dvd_of_dvd_pow (Dvd.intro _ h.symm)

/-- Primer 4, korak 2: x³ = 4z³ − 2y³ je sod, zato x = 2a; 8a³ + 2y³ = 4z³ in 4a³ + y³ = 2z³.
trditev: MAT-TEK-SS/ekstremalni-princip#primer-4-x
besedilo: »Iz enačbe $x^3 = 4z^3 - 2y^3$ je $x^3$ sod, zato je $x$ sod: $x = 2a$. Vstavimo: $8a^3 + 2y^3 = 4z^3$, po deljenju z $2$ dobimo enačbo $4a^3 + y^3 = 2z^3$.« -/
theorem primer_4_x (x y z : ℤ) (h : x ^ 3 + 2 * y ^ 3 = 4 * z ^ 3) :
    x ^ 3 = 4 * z ^ 3 - 2 * y ^ 3 ∧ Even (x ^ 3) ∧
      ∃ a, x = 2 * a ∧ 8 * a ^ 3 + 2 * y ^ 3 = 4 * z ^ 3 ∧ 4 * a ^ 3 + y ^ 3 = 2 * z ^ 3 := by
  have h1 : x ^ 3 = 2 * (2 * z ^ 3 - y ^ 3) := by linarith
  obtain ⟨a, rfl⟩ := sod_kub h1
  have h2 : 8 * a ^ 3 + 2 * y ^ 3 = 4 * z ^ 3 := by rw [← h]; ring
  exact ⟨by linarith, even_iff_two_dvd.mpr (Dvd.intro _ h1.symm), a, rfl, h2, by linarith⟩

example := primer_4_x 0 0 0 (by norm_num)

/-- Primer 4, korak 3: iz 4a³ + y³ = 2z³ je y³ sod, y = 2b; 4a³ + 8b³ = 2z³ in 2a³ + 4b³ = z³.
trditev: MAT-TEK-SS/ekstremalni-princip#primer-4-y
besedilo: »Zdaj je $y^3$ sod, zato $y = 2b$. Vstavimo: $4a^3 + 8b^3 = 2z^3$, po deljenju z $2$ dobimo enačbo $2a^3 + 4b^3 = z^3$.« -/
theorem primer_4_y (a y z : ℤ) (h : 4 * a ^ 3 + y ^ 3 = 2 * z ^ 3) :
    Even (y ^ 3) ∧ ∃ b, y = 2 * b ∧ 4 * a ^ 3 + 8 * b ^ 3 = 2 * z ^ 3 ∧ 2 * a ^ 3 + 4 * b ^ 3 = z ^ 3 := by
  have h1 : y ^ 3 = 2 * (z ^ 3 - 2 * a ^ 3) := by linarith
  obtain ⟨b, rfl⟩ := sod_kub h1
  have h2 : 4 * a ^ 3 + 8 * b ^ 3 = 2 * z ^ 3 := by rw [← h]; ring
  exact ⟨even_iff_two_dvd.mpr (Dvd.intro _ h1.symm), b, rfl, h2, by linarith⟩

example := primer_4_y 0 0 0 (by norm_num)

/-- Primer 4, konec: iz pozitivne rešitve dobimo z = 2c, 2a³ + 4b³ = 8c³, a³ + 2b³ = 4c³, spet pozitivno rešitev s
c = z/2 < z; zato enačba x³ + 2y³ = 4z³ nima rešitve v pozitivnih celih številih.
izpolnljivo: ročno – prvi del je korak dokaza s protislovjem: pozitivnih a, b, z s to enačbo ni, kar je sklep v drugem delu.
trditev: MAT-TEK-SS/ekstremalni-princip#primer-4-odgovor
besedilo: »$z^3$ je sod, zato je $z = 2c$. Iz $2a^3 + 4b^3 = 8c^3$ po deljenju z $2$ dobimo enačbo $a^3 + 2b^3 = 4c^3$. Trojica $a$, $b$, $c$ je spet rešitev v pozitivnih celih številih, pri tem pa je $c = \frac{z}{2} < z$. To nasprotuje izbiri najmanjšega $z$, zato rešitve ni.« -/
theorem primer_4_odgovor :
    (∀ a b z : ℤ, 0 < a → 0 < b → 0 < z → 2 * a ^ 3 + 4 * b ^ 3 = z ^ 3 →
      Even (z ^ 3) ∧ ∃ c, z = 2 * c ∧ 2 * a ^ 3 + 4 * b ^ 3 = 8 * c ^ 3 ∧ a ^ 3 + 2 * b ^ 3 = 4 * c ^ 3 ∧ 0 < c ∧
        (c : ℚ) = z / 2 ∧ c < z) ∧
      ¬ ∃ x y z : ℤ, 0 < x ∧ 0 < y ∧ 0 < z ∧ x ^ 3 + 2 * y ^ 3 = 4 * z ^ 3 := by
  have key : ∀ a b z : ℤ, 0 < a → 0 < b → 0 < z → 2 * a ^ 3 + 4 * b ^ 3 = z ^ 3 →
      Even (z ^ 3) ∧ ∃ c, z = 2 * c ∧ 2 * a ^ 3 + 4 * b ^ 3 = 8 * c ^ 3 ∧ a ^ 3 + 2 * b ^ 3 = 4 * c ^ 3 ∧ 0 < c ∧
        (c : ℚ) = z / 2 ∧ c < z := by
    intro a b z _ _ hz h
    have h1 : z ^ 3 = 2 * (a ^ 3 + 2 * b ^ 3) := by linarith
    obtain ⟨c, rfl⟩ := sod_kub h1
    have h2 : 2 * a ^ 3 + 4 * b ^ 3 = 8 * c ^ 3 := by rw [h]; ring
    exact ⟨even_iff_two_dvd.mpr (Dvd.intro _ h1.symm), c, rfl, h2, by linarith, by omega, by push_cast; ring, by omega⟩
  refine ⟨key, spust_z (fun x y z => 0 < x ∧ 0 < y ∧ 0 < z ∧ x ^ 3 + 2 * y ^ 3 = 4 * z ^ 3) (fun _ _ _ h => h.2.2.1) ?_⟩
  rintro x y z ⟨hx, hy, hz, h⟩
  obtain ⟨-, -, a, rfl, -, h1⟩ := primer_4_x x y z h
  obtain ⟨-, b, rfl, -, h2⟩ := primer_4_y a y z h1
  obtain ⟨-, c, rfl, -, h3, hc, -, hlt⟩ := key a b z (by omega) (by omega) hz h2
  exact ⟨a, b, c, ⟨by omega, by omega, hc, h3⟩, hlt⟩

/-! ## Pogoste napake, povzetek, bolj natančno -/

/-- Pogoste napake: pri √4 = p/q (torej p = 2r, r = q) novi ulomek q/r ni √4; trojica 0, 0, 0 reši x² + y² = 3z² in deljena s 3
da spet samo sebe.
trditev: MAT-TEK-SS/ekstremalni-princip#brez-padanja
besedilo: »Pri $\sqrt{4}$ novi ulomek $\frac{q}{r}$ ni več enak $\sqrt{4}$, pri $x^2 + y^2 = 3z^2$ pa trojica $0, 0, 0$ preide sama vase.« -/
theorem brez_padanja :
    (∀ p q r : ℕ, 0 < p → 0 < q → √4 = (p : ℝ) / q → p = 2 * r → (q : ℝ) / r ≠ √4) ∧
      (0 : ℤ) ^ 2 + 0 ^ 2 = 3 * 0 ^ 2 ∧ ∀ a b c : ℤ, 0 = 3 * a → 0 = 3 * b → 0 = 3 * c → a = 0 ∧ b = 0 ∧ c = 0 := by
  refine ⟨fun p q r hp hq h hr => ?_, by norm_num, fun a b c ha hb hc => by omega⟩
  obtain ⟨-, ⟨r', h1, -, -, -, h2⟩, -⟩ := koren_4 hp hq h
  obtain rfl : r = r' := by omega
  exact h2

example := brez_padanja.1 2 1 1 (by norm_num) (by norm_num) (by
  rw [Real.sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num) (by norm_num)

/-- Pogoste napake: najdaljša pot ne gre nujno skozi vse točke (dve nepovezani točki); že iz tega, da poti na začetku ni mogoče
podaljšati, sledi, da so vsi sosedi krajišča na njej.
trditev: MAT-TEK-SS/ekstremalni-princip#ne-vse-tocke
besedilo: »Ni nujno. Uporabljamo le, da je ni mogoče podaljšati, zato so vsi sosedi krajišča na njej.« -/
theorem ne_vse_tocke : (∃ l, NajdaljsaPot (⊥ : SimpleGraph (Fin 2)) l ∧ ∃ v, v ∉ l) ∧
    ∀ (V : Type*) (G : SimpleGraph V) (a : V) (t : List V), Pot G (a :: t) → (∀ w, ¬ Pot G (w :: a :: t)) →
      ∀ w, G.Adj a w → w ∈ a :: t := by
  refine ⟨⟨[0], ⟨⟨by simp, by simp⟩, fun l hl => ?_⟩, 1, by simp⟩, fun V G a t hp hm w hw => ?_⟩
  · rcases l with _ | ⟨a, _ | ⟨b, t⟩⟩
    · simp
    · simp
    · exact absurd (List.isChain_cons_cons.mp hl.2).1 (by simp)
  · by_contra hn
    exact hm w ⟨List.nodup_cons.mpr ⟨hn, hp.1⟩, List.isChain_cons_cons.mpr ⟨hw.symm, hp.2⟩⟩

example := ne_vse_tocke.2 (Fin 2) ⊤ 0 [1] ⟨by decide, by simp⟩
  (fun w hw => by have := hw.1.length_le_card; simp at this) 1 (by simp)

/-- Povzetek: končna neprazna množica realnih števil ima največji in najmanjši element, neprazna množica pozitivnih celih
števil najmanjšega; pozitivna realna (racionalna) števila najmanjšega nimajo.
trditev: MAT-TEK-SS/ekstremalni-princip#kdaj-ekstrem-obstaja
besedilo: »Največji in najmanjši element obstajata v končni neprazni množici, najmanjši tudi v vsaki neprazni množici pozitivnih celih števil, ne pa nujno v neskončni množici realnih ali racionalnih števil.« -/
theorem kdaj_ekstrem_obstaja :
    (∀ s : Set ℝ, s.Finite → s.Nonempty → (∃ M, IsGreatest s M) ∧ ∃ m, IsLeast s m) ∧
      (∀ s : Set ℤ, (∀ n ∈ s, 0 < n) → s.Nonempty → ∃ m, IsLeast s m) ∧
      (¬ ∃ m, IsLeast {x : ℝ | 0 < x} m) ∧ ¬ ∃ m, IsLeast {x : ℚ | 0 < x} m := by
  refine ⟨fun s hf hn => ?_, fun s hs hn => ?_, ?_, ?_⟩
  · obtain ⟨M, hM, h1⟩ := Set.exists_max_image s id hf hn
    obtain ⟨m, hm, h2⟩ := Set.exists_min_image s id hf hn
    exact ⟨⟨M, hM, h1⟩, ⟨m, hm, h2⟩⟩
  · obtain ⟨m, hm, h⟩ := Int.exists_least_of_bdd ⟨0, fun z hz => (hs z hz).le⟩ hn
    exact ⟨m, hm, h⟩
  · rintro ⟨m, hm, h⟩
    have := h (show (0 : ℝ) < m / 2 from half_pos hm)
    linarith [show (0 : ℝ) < m from hm]
  · rintro ⟨m, hm, h⟩
    have := h (show (0 : ℚ) < m / 2 from half_pos hm)
    linarith [show (0 : ℚ) < m from hm]

example := And.intro (kdaj_ekstrem_obstaja.1 {1, 2} (Set.toFinite _) ⟨1, by simp⟩) (kdaj_ekstrem_obstaja.2.1 {1} (by simp) ⟨1, by simp⟩)

/-- Povzetek: iz vsake pozitivne rešitve strogo manjša, zato rešitve ni; √2 ni ulomek, x² + y² = 3z² in x³ + 2y³ = 4z³ nimata
pozitivnih rešitev.
trditev: MAT-TEK-SS/ekstremalni-princip#povzetek-spust
besedilo: »Neskončni spust: iz vsake pozitivne celoštevilske rešitve sestavi strogo manjšo, zato rešitve ni. Primeri: $\sqrt{2}$ ni ulomek, $x^2 + y^2 = 3z^2$ in $x^3 + 2y^3 = 4z^3$ nimata pozitivnih rešitev.« -/
theorem povzetek_spust :
    (∀ P : ℕ → Prop, (∀ n, P n → 0 < n ∧ ∃ m < n, P m) → ∀ n, ¬ P n) ∧ (¬ ∃ r : ℚ, √2 = r) ∧
      (¬ ∃ x y z : ℤ, 0 < x ∧ 0 < y ∧ 0 < z ∧ x ^ 2 + y ^ 2 = 3 * z ^ 2) ∧
      ¬ ∃ x y z : ℤ, 0 < x ∧ 0 < y ∧ 0 < z ∧ x ^ 3 + 2 * y ^ 3 = 4 * z ^ 3 :=
  ⟨fun P h => spust P fun n hn => (h n hn).2, fun ⟨r, hr⟩ => irrational_sqrt_two ⟨r, hr.symm⟩, primer_3_odgovor.1,
    primer_4_odgovor.2⟩

example := povzetek_spust.1 (fun n => n < 0) (fun n hn => absurd hn (Nat.not_lt_zero n))

/-- Načelo dobre urejenosti: vsaka neprazna množica naravnih števil ima najmanjši element.
trditev: MAT-TEK-SS/ekstremalni-princip#dobra-urejenost
besedilo: »Vsaka neprazna množica naravnih števil ima najmanjši element.« -/
theorem dobra_urejenost (s : Set ℕ) (hs : s.Nonempty) : ∃ m, IsLeast s m :=
  ⟨sInf s, Nat.sInf_mem hs, fun _ hn => Nat.sInf_le hn⟩

example := dobra_urejenost {3} ⟨3, rfl⟩

/-- Bolj natančno: na intervalu (0, 1) ni ne največjega ne najmanjšega števila; vsa pozitivna cela števila nimajo največjega.
trditev: MAT-TEK-SS/ekstremalni-princip#interval
besedilo: »Neprazna množica pozitivnih celih števil ima vedno najmanjšega, največjega pa ne nujno. Na intervalu $(0, 1)$ ni ne največjega ne najmanjšega števila.« -/
theorem interval :
    (∀ s : Set ℤ, (∀ n ∈ s, 0 < n) → s.Nonempty → ∃ m, IsLeast s m) ∧ (¬ ∃ M, IsGreatest {n : ℤ | 0 < n} M) ∧
      (¬ ∃ M, IsGreatest (Set.Ioo (0 : ℝ) 1) M) ∧ ¬ ∃ m, IsLeast (Set.Ioo (0 : ℝ) 1) m := by
  refine ⟨kdaj_ekstrem_obstaja.2.1, ?_, ?_, ?_⟩
  · rintro ⟨M, hM, h⟩
    have h0 : 0 < M := hM
    have := h (show 0 < M + 1 by omega)
    omega
  · rintro ⟨M, ⟨h0, h1⟩, h⟩
    have := h (show (M + 1) / 2 ∈ Set.Ioo (0 : ℝ) 1 from ⟨by linarith, by linarith⟩)
    linarith
  · rintro ⟨m, ⟨h0, h1⟩, h⟩
    have := h (show m / 2 ∈ Set.Ioo (0 : ℝ) 1 from ⟨by linarith, by linarith⟩)
    linarith

example := interval.1 {1} (by simp) ⟨1, by simp⟩

/-! ## Preveri se -/

/-- Preveri se: pri ciklu A → B → C → A nobena skupina ne premaga vseh.
trditev: MAT-TEK-SS/ekstremalni-princip#kviz-cikel
besedilo: »pri ciklu A premaga B, B premaga C, C premaga A, nobena ne premaga vseh.« -/
theorem kviz_cikel :
    Turnir (fun x y : Fin 3 => y = x + 1) ∧ ¬ ∃ x : Fin 3, ∀ y, y ≠ x → y = x + 1 := by
  decide

/-- Preveri se: če skupina z največ zmagami ne bi bila kralj, bi neka skupina imela več zmag od nje.
trditev: MAT-TEK-SS/ekstremalni-princip#kviz-kralj
besedilo: »Če skupina z največ zmagami ne bi bila kralj, bi skupina, ki je ne doseže, imela več zmag od nje.« -/
theorem kviz_kralj {α : Type*} [Fintype α] {R : α → α → Prop} [DecidableRel R] (hR : Turnir R) (x : α) (h : ¬ Kralj R x) :
    ∃ y ≠ x, ¬ (R x y ∨ ∃ z, R x z ∧ R z y) ∧ zmage R x < zmage R y := by
  rw [Kralj] at h
  push Not at h
  obtain ⟨y, hy, h'⟩ := h
  have h'' : ¬ (R x y ∨ ∃ z, R x z ∧ R z y) := by push Not; exact h'
  exact ⟨y, hy, h'', (vec_zmag hR hy h'').2.2.2⟩

example := kviz_kralj (R := festival) (by decide) 2 (by decide)

/-- Preveri se: če so vsi dvoboji neodločeni (nihče ne premaga nikogar) in sta skupini vsaj dve, kralja ni.
trditev: MAT-TEK-SS/ekstremalni-princip#kviz-neodloceni
besedilo: »Pri samih neodločenih izidih kralja sploh ni.« -/
theorem kviz_neodloceni {α : Type*} [Nontrivial α] : ¬ ∃ x : α, Kralj (fun _ _ : α => False) x := by
  rintro ⟨x, hx⟩
  obtain ⟨y, hy⟩ := exists_ne x
  simpa using hx y hy

/-- Preveri se: brez neodločenih izidov iz »X ni premagala Y« sledi »Y je premagala X«.
trditev: MAT-TEK-SS/ekstremalni-princip#kviz-brez-neodlocenih
besedilo: »Brez neodločenih izidov vsak dvoboj nekdo dobi.« -/
theorem kviz_brez_neodlocenih {α : Type*} {R : α → α → Prop} (hR : Turnir R) {x y : α} (hxy : x ≠ y) :
    (R x y ∨ R y x) ∧ (¬ R x y → R y x) := by
  have := hR.2 x y hxy
  tauto

example := kviz_brez_neodlocenih (R := festival) (by decide) (x := 0) (y := 3) (by decide)

/-- Pomožno: na turnirju z n skupinami je vseh zmag n(n − 1)/2.
pomozno -/
theorem vse_zmage {α : Type*} [Fintype α] {R : α → α → Prop} [DecidableRel R] (hR : Turnir R) :
    2 * ∑ x, zmage R x = Fintype.card α * (Fintype.card α - 1) := by
  classical
  have h1 : ∀ x, zmage R x + #(univ.filter fun y => R y x) = Fintype.card α - 1 := by
    intro x
    rw [← card_union_of_disjoint, ← card_univ, ← card_erase_of_mem (Finset.mem_univ x)]
    · congr 1
      ext y
      simp only [mem_union, mem_filter, Finset.mem_univ, true_and, mem_erase, and_true]
      constructor
      · rintro (h | h) rfl <;> exact hR.1 _ h
      · intro h; have := hR.2 y x h; tauto
    · rw [disjoint_filter]
      intro y _ h h'
      have hne : x ≠ y := by rintro rfl; exact hR.1 _ h
      exact (hR.2 x y hne).mp h h'
  have h2 : ∑ x, #(univ.filter fun y => R y x) = ∑ x, zmage R x := by
    simp only [zmage, card_filter]
    exact sum_comm
  calc 2 * ∑ x, zmage R x = ∑ x, (zmage R x + #(univ.filter fun y => R y x)) := by rw [sum_add_distrib, h2]; ring
    _ = _ := by simp [h1]

/-- Izidi turnirja osmih skupin: i premaga naslednje tri v krogu, skupine 0 do 3 še nasprotno skupino. -/
abbrev osem (x y : Fin 8) : Prop := y = x + 1 ∨ y = x + 2 ∨ y = x + 3 ∨ (y = x + 4 ∧ x < 4)

/-- Preveri se: 8 skupin odigra 8 · 7/2 = 28 dvobojev, vsak da eno zmago, povprečje je 3,5; neka skupina ima vsaj 4 zmage;
mogoče je, da imajo štiri skupine 4 in štiri 3 zmage.
trditev: MAT-TEK-SS/ekstremalni-princip#kviz-osem-skupin
besedilo: »Dvobojev je $\frac{8 \cdot 7}{2} = 28$, vsak da eno zmago. Povprečje je $3{,}5$, največje število zmag je vsaj povprečje in celo, zato vsaj $4$. Mogoče je, da imajo štiri skupine po $4$ in štiri po $3$ zmage.« -/
theorem kviz_osem_skupin :
    (#(univ.filter fun p : Fin 8 × Fin 8 => p.1 < p.2) = 8 * 7 / 2 ∧ 8 * 7 / 2 = 28 ∧ (28 : ℚ) / 8 = 3.5) ∧
      (∀ (R : Fin 8 → Fin 8 → Prop) [DecidableRel R], Turnir R → ∑ x, zmage R x = 28 ∧ ∃ x, 4 ≤ zmage R x) ∧
      (Turnir osem ∧ #(univ.filter fun x => zmage osem x = 4) = 4 ∧ #(univ.filter fun x => zmage osem x = 3) = 4) := by
  refine ⟨⟨by decide, by norm_num, by norm_num⟩, fun R _ hR => ?_, by decide⟩
  have h := vse_zmage hR
  simp only [Fintype.card_fin] at h
  have h28 : ∑ x, zmage R x = 28 := by omega
  refine ⟨h28, ?_⟩
  by_contra hc
  push Not at hc
  have := sum_le_sum fun x (_ : x ∈ (univ : Finset (Fin 8))) => Nat.lt_succ_iff.mp (hc x)
  rw [h28] at this
  simp at this

example := kviz_osem_skupin.2.1 osem (by decide)

/-- Preveri se (napačen odgovor 3): če bi imelo vseh 8 skupin največ 3 zmage, bi bilo zmag največ 24, dvobojev pa je 28.
trditev: MAT-TEK-SS/ekstremalni-princip#kviz-najvec-tri
besedilo: »Če bi imele vse največ $3$ zmage, bi bilo zmag največ $24$, dvobojev pa je $28$.« -/
theorem kviz_najvec_tri (w : Fin 8 → ℕ) (h : ∀ x, w x ≤ 3) :
    ∑ x, w x ≤ 24 ∧ #(univ.filter fun p : Fin 8 × Fin 8 => p.1 < p.2) = 28 := by
  refine ⟨?_, by decide⟩
  have := sum_le_sum fun x (_ : x ∈ (univ : Finset (Fin 8))) => h x
  simpa using this

example := kviz_najvec_tri (fun _ => 3) (fun _ => le_rfl)

/-- Preveri se: če je vsak igral z vsaj 4 drugimi, so sosedi krajišča vsake najdaljše poti v₁, …, v_k na poti, njihovi indeksi so
različni in vsaj 2, največji j je vsaj 5, točke v₁, …, v_j pa so krog z j ≥ 5 glasbeniki. Šest jih ni zagotovljeno: pri petih
glasbenikih, ki so igrali vsak z vsakim, krog ne more imeti 6 točk.
trditev: MAT-TEK-SS/ekstremalni-princip#kviz-stirje-sosedi
besedilo: »Krajišče $v_1$ najdaljše poti ima vsaj $4$ sosede, vsi so na poti z različnimi indeksi od $2$ naprej. Največji je vsaj $5$, zato krog $v_1, \dots, v_j$ obsega vsaj $5$ glasbenikov.« -/
theorem kviz_stirje_sosedi {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (h : ∀ v, 4 ≤ G.degree v) :
    (∃ a t, NajdaljsaPot G (a :: t)) ∧
      (∀ a t, NajdaljsaPot G (a :: t) → (∀ w, G.Adj a w → w ∈ t) ∧
        (∀ v w, G.Adj a v → G.Adj a w → (a :: t).idxOf v + 1 = (a :: t).idxOf w + 1 → v = w) ∧
        (∀ w, G.Adj a w → 2 ≤ (a :: t).idxOf w + 1) ∧
        ∃ j, IsGreatest {i | ∃ w, G.Adj a w ∧ i = (a :: t).idxOf w + 1} j ∧ 5 ≤ j ∧ ((a :: t).take j).length = j ∧
          Krog G ((a :: t).take j)) ∧
      (∀ v, 4 ≤ (⊤ : SimpleGraph (Fin 5)).degree v) ∧ ¬ ∃ l, Krog (⊤ : SimpleGraph (Fin 5)) l ∧ 6 ≤ l.length := by
  refine ⟨najdaljsa_neprazna G, fun a t hl => ⟨fun w hw => sosedi_na_poti G hl hw, krog_na_poti G (by norm_num) hl (h a)⟩,
    by decide, ?_⟩
  rintro ⟨l, hK, h6⟩
  have := hK.1.1.length_le_card
  simp at this
  omega

example := kviz_stirje_sosedi (⊤ : SimpleGraph (Fin 5)) (by decide)

end Evklid.Lekcije.MAT_TEK_SS.EkstremalniPrincip
