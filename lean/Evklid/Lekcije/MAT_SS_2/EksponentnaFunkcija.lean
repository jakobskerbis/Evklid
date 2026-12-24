/-
vir: content/lessons/MAT-SS-2/eksponentna-funkcija.md
sha256: 3cb8acc42d988f7eba669f85a153706362e8e7e53fb60502f7b06513421486a4
Model: aˣ je `Real.rpow`; graf je množica točk (x, y) z y = f(x), premik, zrcaljenje in razteg so preslikave ravnine, trditve o
grafih so enakosti množic. »Vodoravna asimptota y = q« (`Asimptota`): limita v −∞ ali v ∞ je q, vrednost q pa ni dosežena (starejši
izrek `asimptota` isto pove z ε). »Definicijsko območje ℝ« (`Potenca`): funkcija je zvezna na ℝ, pri m/n pa je njena vrednost
pozitivno število, katerega n-ta potenca je aᵐ. Strmina grafa je absolutna vrednost odvoda. »≈ v« pomeni, da se število od v
razlikuje za manj kot pol enote zadnjega mesta. Enote (Hz, mm, mg, h, €) so izpuščene; količina zdravila je zaporedje po celih urah.
Ni v Leanu: slušni vtis (»zveni razglašeno«, dokazano je, da je enak korak spodaj prevelik in zgoraj premajhen); risbe, drsniki in
simulacija (dokazane so točke, premiki, ničle, asimptote, ki jih navajajo); »potence 2^1,4, 2^1,41, 2^1,414, … se približujejo
2^√2« kot konvergenca zaporedja (dokazano je, da naraščajo, da so manjše od 2^1,5 in da je 2^√2 ≈ 2,665); razlaga 11: da je 685
prvo število, pri katerem 1,1ˣ prehiti x¹⁰ (dokazana sta računa pri 685 in 686); »(−2)ˣ ni eksponentna funkcija« in »−2ˣ pomeni
−(2ˣ)« (dogovor o zapisu); besedilo primera 3 (obratno sorazmerje frekvence in dolžine kot fizikalni zakon); ustno vprašanje 3
(besedno); gola definicija f(x) = aˣ; vprašanja, ponujeni odgovori, točkovanje; risanje grafov v nalogi 3 c) (dokazane so točke).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.EksponentnaFunkcija

/-! ## Pomožne trditve -/

/-- Pomožno (za vse približke): če je e·q = p in aᵠ < yᵖ < bᵠ (y > 0, a, b ≥ 0), potem leži y^e med a in b, ker je (y^e)^q = y^p (a < 0
je trivialno).
pomozno -/
theorem koren_med {y a b e : ℝ} {p : ℤ} {q : ℕ} (hy : 0 < y)
    (hb : 0 ≤ b) (he : e * q = p) (h1 : a ^ q < y ^ p) (h2 : y ^ p < b ^ q) : a < y ^ e ∧ y ^ e < b := by
  have hz0 : 0 ≤ y ^ e := Real.rpow_nonneg hy.le e
  have hz : (y ^ e) ^ q = y ^ p := by rw [← Real.rpow_natCast, ← Real.rpow_mul hy.le, he, Real.rpow_intCast]
  constructor
  · by_contra h
    have := pow_le_pow_left₀ hz0 (not_lt.mp h) q; linarith
  · by_contra h
    have := pow_le_pow_left₀ hb (not_lt.mp h) q; linarith
/-- Predpostavke trditve `koren_med` se dajo izpolniti (y = 4, e = 1/2, p = 1, q = 2, a = 1, b = 3; a ≥ 0 ni pogoj). -/
example : (0 : ℝ) < 4 ∧ (0 : ℝ) ≤ 3 ∧ (1 / 2 : ℝ) * ((2 : ℕ) : ℝ) = ((1 : ℤ) : ℝ)
    ∧ (1 : ℝ) ^ 2 < (4 : ℝ) ^ (1 : ℤ) ∧ (4 : ℝ) ^ (1 : ℤ) < 3 ^ 2 := by norm_num

/-! ## Razlaga 5: lastnosti (najprej, ker jih rabijo primeri) -/

/-- Razlaga 5: pri a > 1 je aˣ strogo naraščajoča.
trditev: MAT-SS-2/eksponentna-funkcija#narasca
besedilo: »Ker je funkcija pri $a > 1$ strogo naraščajoča« -/
theorem narasca (a : ℝ) (ha : 1 < a) : StrictMono fun x : ℝ => a ^ x := fun _ _ h => (Real.rpow_lt_rpow_left_iff ha).mpr h
example := have w : (1 : ℝ) < 2 := (by norm_num); narasca (ha := w)
/-- Razlaga 5: pri 0 < a < 1 je aˣ strogo padajoča.
trditev: MAT-SS-2/eksponentna-funkcija#pada
besedilo: »Pri $0 < a < 1$ je strogo padajoča« -/
theorem pada (a : ℝ) (h0 : 0 < a) (h1 : a < 1) : StrictAnti fun x : ℝ => a ^ x :=
  fun _ _ h => (Real.rpow_lt_rpow_left_iff_of_base_lt_one h0 h1).mpr h
example := have w : (0 : ℝ) < 1 / 2 ∧ (1 / 2 : ℝ) < 1 := (by norm_num); pada (h0 := w.1) (h1 := w.2)
/-- Razlaga 5 (injektivnost): za a > 0, a ≠ 1 je aᵘ = aᵛ natanko tedaj, ko je u = v.
trditev: MAT-SS-2/eksponentna-funkcija#injektivna
besedilo: »Ker je funkcija strogo monotona, je **injektivna**: vsako vrednost doseže le pri enem $x$ (vodoravna premica seka graf največ enkrat).« -/
theorem injektivna (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (u v : ℝ) : a ^ u = a ^ v ↔ u = v := by
  constructor
  · intro h; rcases lt_or_gt_of_ne ha1 with h1 | h1
    · exact (pada a ha h1).injective h
    · exact (narasca a h1).injective h
  · intro h; rw [h]
example := have w : (0 : ℝ) < 2 ∧ (2 : ℝ) ≠ 1 := (by norm_num); injektivna (ha := w.1) (ha1 := w.2)
/-- Razlaga 5: za a > 0, a ≠ 1 je zaloga vrednosti aˣ (definirane za vsak realen x) interval (0, ∞): vse vrednosti so pozitivne (ničel
ni) in vsaka pozitivna vrednost je dosežena.
trditev: MAT-SS-2/eksponentna-funkcija#zaloga
besedilo: »Pri vsaki osnovi je definicijsko območje $\mathbb{R}$, zaloga vrednosti $(0, \infty)$ in presečišče z osjo $y$ točka $(0, 1)$.« -/
theorem zaloga (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Set.range (fun x : ℝ => a ^ x) = Set.Ioi 0 := by
  ext y; constructor
  · rintro ⟨x, rfl⟩; exact Real.rpow_pos_of_pos ha x
  · intro hy; exact ⟨Real.logb a y, Real.rpow_logb ha ha1 hy⟩
example := have w : (0 : ℝ) < 2 ∧ (2 : ℝ) ≠ 1 := (by norm_num); zaloga (ha := w.1) (ha1 := w.2)
/-- Razlaga 5: graf gre skozi (0, 1) in (1, a); ničel ni; funkcija je navzdol omejena z 0, navzgor pa ni omejena (vsako mejo M preseže).
trditev: MAT-SS-2/eksponentna-funkcija#lastnosti
besedilo: »Ničel ni. Funkcija je navzdol omejena (z $0$), navzgor ne« -/
theorem lastnosti (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : a ^ (0 : ℝ) = 1 ∧ a ^ (1 : ℝ) = a ∧ (∀ x : ℝ, a ^ x ≠ 0) ∧ (∀ x : ℝ, 0 < a ^ x) ∧
    (∀ M : ℝ, ∃ x : ℝ, M < a ^ x) := by
  refine ⟨Real.rpow_zero a, Real.rpow_one a, fun x => (Real.rpow_pos_of_pos ha x).ne', fun x => Real.rpow_pos_of_pos ha x, fun M => ?_⟩
  refine ⟨Real.logb a (|M| + 1), ?_⟩; rw [Real.rpow_logb ha ha1 (by positivity)]; linarith [le_abs_self M]
example := have w : (0 : ℝ) < 3 ∧ (3 : ℝ) ≠ 1 := (by norm_num); lastnosti (ha := w.1) (ha1 := w.2)
/-- Razlaga 5 (tabela): pri a > 1 in x > 0 je aˣ > 1, pri 0 < a < 1 in x > 0 je 0 < aˣ < 1.
trditev: MAT-SS-2/eksponentna-funkcija#nad-pod-ena
besedilo: »| $x > 0$ | $a^x > 1$ | $0 < a^x < 1$ |« -/
theorem nad_pod_ena (a x : ℝ) (hx : 0 < x) : (1 < a → 1 < a ^ x) ∧ (0 < a → a < 1 → 0 < a ^ x ∧ a ^ x < 1) :=
  ⟨fun ha => Real.one_lt_rpow ha hx, fun h0 h1 => ⟨Real.rpow_pos_of_pos h0 x, Real.rpow_lt_one h0.le h1 hx⟩⟩
example := have w : (0 : ℝ) < 1 ∧ (1 : ℝ) < 2 ∧ (0 : ℝ) < 1 / 2 ∧ (1 / 2 : ℝ) < 1 := (by norm_num); nad_pod_ena (hx := w.1)
/-- Razlaga 5 (asimptota y = 0): pri a > 1 so vrednosti levo od neke meje poljubno blizu 0 (asimptota na levi), pri 0 < a < 1 pa desno
od neke meje (asimptota na desni); 0 ni dosežena (`lastnosti`).
trditev: MAT-SS-2/eksponentna-funkcija#asimptota
besedilo: »Os $x$ je **vodoravna asimptota**: graf se ji poljubno približa, a je ne doseže.« -/
theorem asimptota (a : ℝ) (ε : ℝ) (hε : 0 < ε) : (1 < a → ∃ x₀ : ℝ, ∀ x, x < x₀ → a ^ x < ε) ∧ (0 < a → a < 1 → ∃ x₀ : ℝ, ∀ x,
    x₀ < x → a ^ x < ε) := by
  constructor
  · intro ha; refine ⟨Real.logb a ε, fun x hx => ?_⟩; rw [← Real.rpow_logb (by linarith) ha.ne' hε]; exact narasca a ha hx
  · intro h0 h1; refine ⟨Real.logb a ε, fun x hx => ?_⟩; rw [← Real.rpow_logb h0 h1.ne hε]; exact pada a h0 h1 hx
example := have w : (0 : ℝ) < 1 / 100 ∧ (1 : ℝ) < 2 ∧ (0 : ℝ) < 1 / 2 ∧ (1 / 2 : ℝ) < 1 := (by norm_num); asimptota (hε := w.1)
/-- Razlaga 5: korak za 1 v desno vrednost pomnoži z a: a^(x+1) = aˣ·a (a > 0); primerjava: 2ˣ pri x = 0, 1, 2, 3 da 1, 2, 4, 8, 2x + 1
pa 1, 3, 5, 7 (vsakič +2).
trditev: MAT-SS-2/eksponentna-funkcija#korak
besedilo: »Bistvena lastnost sledi iz pravila za množenje potenc: $a^{x+1} = a^x \cdot a$. Korak za $1$ v desno vrednost vedno **pomnoži** z $a$, pri linearni funkciji pa se ji prišteje $k$. Primerjaj vrednosti pri $x = 0, 1, 2, 3$: $2^x$ da $1, 2, 4, 8$ (vsakič krat $2$), $2x + 1$ pa $1, 3, 5, 7$ (vsakič plus $2$).« -/
theorem korak (a x : ℝ) (ha : 0 < a) : a ^ (x + 1) = a ^ x * a ∧ ((2 : ℝ) ^ (0 : ℝ) = 1 ∧ (2 : ℝ) ^ (1 : ℝ) = 2 ∧
    (2 : ℝ) ^ (2 : ℝ) = 4 ∧ (2 : ℝ) ^ (3 : ℝ) = 8) ∧ ((2 : ℝ) * 0 + 1 = 1 ∧ (2 : ℝ) * 1 + 1 = 3 ∧ (2 : ℝ) * 2 + 1 = 5 ∧
    (2 : ℝ) * 3 + 1 = 7) := by
  refine ⟨by rw [Real.rpow_add ha, Real.rpow_one], by norm_num, by norm_num⟩
example := have w : (0 : ℝ) < 2 := (by norm_num); korak (ha := w)

/-! ## Graf kot množica točk: premik, zrcaljenje, razteg, asimptota -/

open Filter Topology in
/-- Vodoravna asimptota y = q: vrednosti se na eni strani (x → −∞ ali x → ∞) poljubno približajo q, a q ni nikoli dosežen. -/
@[expose] def Asimptota (f : ℝ → ℝ) (q : ℝ) : Prop := (Tendsto f atBot (𝓝 q) ∨ Tendsto f atTop (𝓝 q)) ∧ ∀ x, f x ≠ q
/-- Graf funkcije f: vse točke (x, y) z y = f(x). -/
@[expose] def graf (f : ℝ → ℝ) : Set (ℝ × ℝ) := {t | t.2 = f t.1}
/-- Premik ravnine za p v smeri osi x in za q v smeri osi y. -/
@[expose] def premik (p q : ℝ) (t : ℝ × ℝ) : ℝ × ℝ := (t.1 + p, t.2 + q)
/-- Zrcaljenje čez os y. -/
@[expose] def zrcaliY (t : ℝ × ℝ) : ℝ × ℝ := (-t.1, t.2)
/-- Razteg za faktor c v smeri osi y; pri c = −1 je to zrcaljenje čez os x. -/
@[expose] def raztegY (c : ℝ) (t : ℝ × ℝ) : ℝ × ℝ := (t.1, c * t.2)
/-- f je »potenca z osnovo a« za vsak realen eksponent: zvezna je (graf brez lukenj), pri racionalnem m/n pa je f(m/n) pozitivno
število, katerega n-ta potenca je aᵐ. -/
@[expose] def Potenca (a : ℝ) (f : ℝ → ℝ) : Prop := Continuous f ∧ ∀ (m : ℤ) (n : ℕ), 0 < n → 0 < f (m / n) ∧ f (m / n) ^ n = a ^ m
/-- Pri a > 0 je potenca aˣ določena za vsak realen x (definicijsko območje ℝ).
pomozno -/
theorem potenca_obstaja (a : ℝ) (ha : 0 < a) : Potenca a (fun x => a ^ x) := by
  refine ⟨Real.continuous_const_rpow ha.ne', fun m n hn => ⟨Real.rpow_pos_of_pos ha _, ?_⟩⟩
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [← Real.rpow_natCast, ← Real.rpow_mul ha.le, div_mul_cancel₀ _ hn', Real.rpow_intCast]
/-- Premik grafa f za (p, q) je graf f(x − p) + q.
pomozno -/
theorem slika_premik (f : ℝ → ℝ) (p q : ℝ) : graf (fun x => f (x - p) + q) = premik p q '' graf f := by
  ext ⟨x, y⟩; constructor
  · intro h; exact ⟨(x - p, f (x - p)), rfl, Prod.ext (by simp [premik]) (Eq.symm h)⟩
  · rintro ⟨⟨u, v⟩, h, e⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj e; have h' : v = f u := h; change v + q = f (u + p - p) + q
    rw [h', add_sub_cancel_right]
/-- Razteg grafa f za c v smeri osi y je graf c·f(x).
pomozno -/
theorem slika_razteg (f : ℝ → ℝ) (c : ℝ) : graf (fun x => c * f x) = raztegY c '' graf f := by
  ext ⟨x, y⟩; constructor
  · intro h; exact ⟨(x, f x), rfl, Prod.ext rfl (Eq.symm h)⟩
  · rintro ⟨⟨u, v⟩, h, e⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj e; have h' : v = f u := h; change c * v = c * f u; rw [h']
/-- Graf (1/a)ˣ = a⁻ˣ je zrcalna slika grafa aˣ čez os y.
pomozno -/
theorem slika_zrcalo (a : ℝ) (ha : 0 < a) : (∀ x : ℝ, (1 / a) ^ x = a ^ (-x)) ∧
    graf (fun x => (1 / a) ^ x) = zrcaliY '' graf (fun x => a ^ x) := by
  have k : ∀ x : ℝ, (1 / a) ^ x = a ^ (-x) := fun x => by rw [one_div, Real.inv_rpow ha.le, Real.rpow_neg ha.le]
  refine ⟨k, ?_⟩; ext ⟨x, y⟩; constructor
  · intro h; exact ⟨(-x, a ^ (-x)), rfl, Prod.ext (by simp [zrcaliY]) (by rw [← k x]; exact Eq.symm h)⟩
  · rintro ⟨⟨u, v⟩, h, e⟩; obtain ⟨rfl, rfl⟩ := Prod.mk.inj e; have h' : v = a ^ u := h; change v = (1 / a) ^ (-u); rw [k, neg_neg, h']
open Filter Topology in
/-- Funkcija c·a^(x − p) + q (a > 0, a ≠ 1, c ≠ 0) ima vodoravno asimptoto y = q.
pomozno -/
theorem asim (a p q c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hc : c ≠ 0) : Asimptota (fun x => c * a ^ (x - p) + q) q := by
  refine ⟨?_, fun x h => (mul_ne_zero hc (Real.rpow_pos_of_pos ha (x - p)).ne') (by linarith)⟩
  have e : 𝓝 q = 𝓝 (c * 0 + q) := by rw [mul_zero, zero_add]
  rw [e]; rcases lt_or_gt_of_ne ha1 with h | h
  · have t : Tendsto (fun x : ℝ => x - p) atTop atTop := tendsto_atTop_add_const_right atTop (-p) tendsto_id
    exact Or.inr ((((tendsto_rpow_atTop_of_base_lt_one a (by linarith) h).comp t).const_mul c).add_const q)
  · have t : Tendsto (fun x : ℝ => x - p) atBot atBot := tendsto_atBot_add_const_right atBot (-p) tendsto_id
    exact Or.inl ((((tendsto_rpow_atBot_of_base_gt_one a h).comp t).const_mul c).add_const q)
/-- Asimptota aˣ je y = 0, grafa aˣ + q pa y = q.
pomozno -/
theorem asim0 (a q : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Asimptota (fun x => a ^ x) 0 ∧ Asimptota (fun x => a ^ x + q) q := by
  have h0 := asim a 0 0 1 ha ha1 one_ne_zero; have h1 := asim a 0 q 1 ha ha1 one_ne_zero
  simp only [one_mul, sub_zero, add_zero] at h0 h1; exact ⟨h0, h1⟩

/-! ## Razlaga 1: oktave -/

/-- Uvod: 880 − 440 = 440, 440/12 ≈ 36,67. Enaki koraki 440/12 so spodaj preveliki (pravi prvi polton zraste za 440·2^(1/12) − 440 <
27), zgoraj premajhni (zadnji za 880 − 440·2^(11/12) > 49); pravi korak od tona n do n + 1 je manjši od 440/12 natanko pri n ≤ 5 (spodnjih 6 od 12).
trditev: MAT-SS-2/eksponentna-funkcija#uvod-koraki
besedilo: »razliko $880 - 440 = 440\,\mathrm{Hz}$ razdeli na $12$ enakih delov, vsak korak doda približno $36{,}67\,\mathrm{Hz}$. Ko zaigra lestvico, zveni razglašeno: spodnji koraki so preveliki, zgornji premajhni« -/
theorem uvod_koraki : (880 : ℝ) - 440 = 440 ∧ (36.665 < (440 : ℝ) / 12 ∧ (440 : ℝ) / 12 < 36.675) ∧
    440 * (2 : ℝ) ^ (1 / 12 : ℝ) - 440 < 27 ∧ (27 : ℝ) < 440 / 12 ∧ 49 < 880 - 440 * (2 : ℝ) ^ (11 / 12 : ℝ) ∧ (440 : ℝ) / 12 < 49 ∧
    ∀ n : ℕ, n < 12 → (440 * (2 : ℝ) ^ (((n : ℝ) + 1) / 12) - 440 * (2 : ℝ) ^ ((n : ℝ) / 12) < 440 / 12 ↔ n ≤ 5) := by
  have h1 : 1 < (2 : ℝ) ^ (1 / 12 : ℝ) ∧ (2 : ℝ) ^ (1 / 12 : ℝ) < 1.06 :=
    koren_med (p := 1) (q := 12) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 : 1 < (2 : ℝ) ^ (11 / 12 : ℝ) ∧ (2 : ℝ) ^ (11 / 12 : ℝ) < 1.888 :=
    koren_med (p := 11) (q := 12) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num, by norm_num, by linarith [h1.2], by norm_num, by linarith [h2.2], by norm_num, fun n _ => ?_⟩
  have hr : 1.0594 < (2 : ℝ) ^ (1 / 12 : ℝ) ∧ (2 : ℝ) ^ (1 / 12 : ℝ) < 1.0595 :=
    koren_med (p := 1) (q := 12) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have e : ∀ k : ℕ, (2 : ℝ) ^ ((k : ℝ) / 12) = ((2 : ℝ) ^ (1 / 12 : ℝ)) ^ k := fun k => by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; congr 1; ring
  have e1 : (2 : ℝ) ^ (((n : ℝ) + 1) / 12) = ((2 : ℝ) ^ (1 / 12 : ℝ)) ^ n * (2 : ℝ) ^ (1 / 12 : ℝ) := by
    have := e (n + 1); push_cast at this; rw [this, pow_succ]
  rw [e1, e n]; generalize (2 : ℝ) ^ (1 / 12 : ℝ) = r at hr
  have p0 : 0 < r ^ n := pow_pos (by linarith [hr.1]) n
  constructor
  · intro h; by_contra hn
    have a : r ^ 6 ≤ r ^ n := pow_le_pow_right₀ (by linarith [hr.1]) (by omega)
    have b : (1.0594 : ℝ) ^ 6 ≤ r ^ 6 := pow_le_pow_left₀ (by norm_num) hr.1.le 6
    have c : (1.4137 : ℝ) ≤ r ^ n := by norm_num at b ⊢; linarith
    nlinarith [hr.1]
  · intro hn
    have a : r ^ n ≤ r ^ 5 := pow_le_pow_right₀ (by linarith [hr.1]) hn
    have b : r ^ 5 ≤ (1.0595 : ℝ) ^ 5 := pow_le_pow_left₀ (by linarith [hr.1]) hr.2.le 5
    have c : r ^ n ≤ 1.336 := by norm_num at b ⊢; linarith
    nlinarith [hr.2]
example := uvod_koraki.2.2.2.2.2.2 7 (by norm_num)

/-- Razlaga 1, tabela: 440·2ˣ pri x = −2, −1, 0, 1, 2 da 110, 220, 440, 880, 1760; 2^(1/2) = √2.
trditev: MAT-SS-2/eksponentna-funkcija#oktave
besedilo: »| $-2$ | $\frac{1}{4}$ | $110$ | | $-1$ | $\frac{1}{2}$ | $220$ | | $0$ | $1$ | $440$ | | $\frac{1}{2}$ | $\sqrt{2} \approx 1{,}4142$ | $\approx 622{,}25$ | | $1$ | $2$ | $880$ | | $2$ | $4$ | $1760$ |« -/
theorem oktave : (2 : ℝ) ^ (-2 : ℝ) = 1 / 4 ∧ (440 : ℝ) * (1 / 4) = 110 ∧ (2 : ℝ) ^ (-1 : ℝ) = 1 / 2 ∧ (440 : ℝ) * (1 / 2) = 220 ∧
    (2 : ℝ) ^ (0 : ℝ) = 1 ∧ (440 : ℝ) * 1 = 440 ∧ (2 : ℝ) ^ (1 / 2 : ℝ) = Real.sqrt 2 ∧ (2 : ℝ) ^ (1 : ℝ) = 2 ∧ (440 : ℝ) * 2 = 880 ∧
    (2 : ℝ) ^ (2 : ℝ) = 4 ∧ (440 : ℝ) * 4 = 1760 := by
  refine ⟨by norm_num [Real.rpow_neg], by norm_num, by norm_num [Real.rpow_neg], by norm_num, by norm_num, by norm_num,
    (Real.sqrt_eq_rpow 2).symm, by norm_num, by norm_num, by norm_num, by norm_num⟩
/-- Razlaga 1: √2 ≈ 1,4142 in 440·√2 ≈ 622,25 (ne 660); ena dvanajstina: 2^(1/12) ≈ 1,0595; prva zamisel: 880 − 440 = 440 in 440/12 ≈
36,67; ton e² je 440·2^(7/12) ≈ 659,26, skoraj 660; na sliki: razlika 660 − 622,25 ≈ 38.
trditev: MAT-SS-2/eksponentna-funkcija#oktave-priblizki
besedilo: »Ton na sredini oktave, $6$ poltonov nad a¹, ima torej $440 \cdot \sqrt{2} \approx 622{,}25\,\mathrm{Hz}$ in ne $660\,\mathrm{Hz}$, kot bi dala Nikina prva zamisel. En polton je $\frac{1}{12}$ oktave, zato vsak polton frekvenco pomnoži z $2^{\frac{1}{12}} \approx 1{,}0595$.« -/
theorem oktave_priblizki : (1.41415 < Real.sqrt 2 ∧ Real.sqrt 2 < 1.41425) ∧ (622.245 < 440 * Real.sqrt 2 ∧
    440 * Real.sqrt 2 < 622.255) ∧ (1.05945 < (2 : ℝ) ^ (1 / 12 : ℝ) ∧
    (2 : ℝ) ^ (1 / 12 : ℝ) < 1.05955) ∧ ((880 : ℝ) - 440 = 440 ∧ 36.665 < (440 : ℝ) / 12 ∧
    (440 : ℝ) / 12 < 36.675) ∧ (659.255 < 440 * (2 : ℝ) ^ (7 / 12 : ℝ) ∧
    440 * (2 : ℝ) ^ (7 / 12 : ℝ) < 659.265) ∧ (37.5 < (660 : ℝ) - 622.25 ∧ (660 : ℝ) - 622.25 < 38.5) := by
  have hs : 622.245 / 440 < (2 : ℝ) ^ (1 / 2 : ℝ) ∧ (2 : ℝ) ^ (1 / 2 : ℝ) < 622.255 / 440 :=
    koren_med (p := 1) (q := 2) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  have h7 : 659.255 / 440 < (2 : ℝ) ^ (7 / 12 : ℝ) ∧ (2 : ℝ) ^ (7 / 12 : ℝ) < 659.265 / 440 :=
    koren_med (p := 7) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  rw [← Real.sqrt_eq_rpow] at hs
  refine ⟨⟨by linarith [hs.1], by linarith [hs.2]⟩, ⟨by linarith [hs.1], by linarith [hs.2]⟩, ?_, by norm_num, ⟨by linarith [h7.1],
    by linarith [h7.2]⟩, by norm_num⟩
  exact koren_med (p := 1) (q := 12) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)
/-- Razlaga 1 (in slika): za 0 < n < 12 je pravilna uglasitev 440·2^(n/12) pod Nikino prvo zamislijo 440 + 440·n/12 (stroga konveksnost
eksponentne funkcije); na koncih (n = 0, n = 12) sta enaki.
trditev: MAT-SS-2/eksponentna-funkcija#pod-premico
besedilo: »Črti se ujemata le na robovih, pri a¹ in a²; vmes leži krivulja pod ravno črto.« -/
theorem pod_premico (n : ℝ) (h0 : 0 < n) (h12 : n < 12) : 440 * (2 : ℝ) ^ (n / 12) < 440 + 440 * n / 12 := by
  have t0 : 0 < n / 12 := by positivity
  have t1 : 0 < 1 - n / 12 := by linarith
  have hc := strictConvexOn_exp.2 (Set.mem_univ 0) (Set.mem_univ (Real.log 2))
    (by have := Real.log_pos (show (1 : ℝ) < 2 by norm_num); exact this.ne) t1 t0 (by ring)
  simp only [smul_eq_mul, mul_zero, zero_add, Real.exp_zero, mul_one, Real.exp_log (show (0 : ℝ) < 2 by norm_num)] at hc
  rw [Real.rpow_def_of_pos (by norm_num), mul_comm (Real.log 2) (n / 12)]; linarith
example := have w : (0 : ℝ) < 6 ∧ (6 : ℝ) < 12 := (by norm_num); pod_premico (h0 := w.1) (h12 := w.2)
/-- Razlaga 1: Nikina zamisel da na sredini oktave 440 + 6·440/12 = 660, ton e² (7 poltonov nad a¹) je 440·2^(7/12) ≈ 659,26, pravi ton na
sredini pa 440·2^(6/12); e² je natanko en polton (faktor 2^(1/12)) nad njim, 660 pa za faktor, ki se od 2^(1/12) razlikuje za manj kot 0,0015.
trditev: MAT-SS-2/eksponentna-funkcija#cel-polton
besedilo: »Na sredini oktave da Nikina zamisel $660\,\mathrm{Hz}$, kar je skoraj natanko ton e² ($659{,}26\,\mathrm{Hz}$), ki je $7$ poltonov nad a¹. Zgrešila je za cel polton« -/
theorem cel_polton : (440 : ℝ) + 6 * (440 / 12) = 660 ∧ (659.255 < 440 * (2 : ℝ) ^ (7 / 12 : ℝ) ∧ 440 * (2 : ℝ) ^ (7 / 12 : ℝ) < 659.265) ∧
    440 * (2 : ℝ) ^ (7 / 12 : ℝ) = 440 * (2 : ℝ) ^ (6 / 12 : ℝ) * (2 : ℝ) ^ (1 / 12 : ℝ) ∧
    |660 / (440 * (2 : ℝ) ^ (6 / 12 : ℝ)) - (2 : ℝ) ^ (1 / 12 : ℝ)| < 0.0015 := by
  have hs : 1.41415 < (2 : ℝ) ^ (6 / 12 : ℝ) ∧ (2 : ℝ) ^ (6 / 12 : ℝ) < 1.41425 :=
    koren_med (p := 1) (q := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hr := oktave_priblizki.2.2.1
  have hd : 1.0606 < 660 / (440 * (2 : ℝ) ^ (6 / 12 : ℝ)) ∧ 660 / (440 * (2 : ℝ) ^ (6 / 12 : ℝ)) < 1.0608 :=
    ⟨by rw [lt_div_iff₀ (by linarith [hs.1])]; linarith [hs.2], by rw [div_lt_iff₀ (by linarith [hs.1])]; linarith [hs.1]⟩
  refine ⟨by norm_num, oktave_priblizki.2.2.2.2.1, ?_, by rw [abs_lt]; constructor <;> linarith [hr.1, hr.2, hd.1, hd.2]⟩
  rw [mul_assoc, ← Real.rpow_add (by norm_num)]; norm_num
/-- Razlaga 1, premisli: 10 oktav pod a¹ je 440·2^(−10) = 440/1024 ≈ 0,43 Hz > 0.
trditev: MAT-SS-2/eksponentna-funkcija#deset-oktav
besedilo: »Pozitivna: $440 \cdot 2^{-10} = \dfrac{440}{1024} \approx 0{,}43\,\mathrm{Hz}$.« -/
theorem deset_oktav : (440 : ℝ) * (2 : ℝ) ^ (-10 : ℝ) = 440 / 1024 ∧ (0.425 : ℝ) < 440 / 1024 ∧ (440 : ℝ) / 1024 < 0.435 ∧
    (0 : ℝ) < 440 / 1024 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩; norm_num [Real.rpow_neg]

/-! ## Razlaga 3: definicija -/

/-- Razlaga 3 (in ustno vprašanje 1): (−2)^(1/2) = √(−2) ni realno število (noben realen x nima kvadrata −2), pri a = 1 pa je 1ˣ = 1 za
vsak x (konstantna funkcija).
trditev: MAT-SS-2/eksponentna-funkcija#zakaj-pogoji
besedilo: »Že $(-2)^{\frac{1}{2}} = \sqrt{-2}$ ni realno število, graf bi imel luknje. Pri $a = 1$ bi bila funkcija konstantna, $1^x = 1$, zato tudi to osnovo izločimo.« -/
theorem zakaj_pogoji : (¬ ∃ x : ℝ, x ^ 2 = -2) ∧ (∀ x : ℝ, (1 : ℝ) ^ x = 1) := by
  refine ⟨?_, fun x => Real.one_rpow x⟩; rintro ⟨x, hx⟩; have := sq_nonneg x; linarith

/-! ## Razlaga 4: tabela -/

/-- Razlaga 4, tabela: 2ˣ in (1/2)ˣ pri x = −3, …, 3.
trditev: MAT-SS-2/eksponentna-funkcija#tabela
besedilo: »| $-3$ | $\frac{1}{8}$ | $8$ | | $-2$ | $\frac{1}{4}$ | $4$ | | $-1$ | $\frac{1}{2}$ | $2$ | | $0$ | $1$ | $1$ | | $1$ | $2$ | $\frac{1}{2}$ | | $2$ | $4$ | $\frac{1}{4}$ | | $3$ | $8$ | $\frac{1}{8}$ |« -/
theorem tabela : (2 : ℝ) ^ (-3 : ℝ) = 1 / 8 ∧ (1 / 2 : ℝ) ^ (-3 : ℝ) = 8 ∧ (2 : ℝ) ^ (-2 : ℝ) = 1 / 4 ∧ (1 / 2 : ℝ) ^ (-2 : ℝ) = 4 ∧
    (2 : ℝ) ^ (-1 : ℝ) = 1 / 2 ∧ (1 / 2 : ℝ) ^ (-1 : ℝ) = 2 ∧ (2 : ℝ) ^ (0 : ℝ) = 1 ∧ (1 / 2 : ℝ) ^ (0 : ℝ) = 1 ∧
    (2 : ℝ) ^ (1 : ℝ) = 2 ∧ (1 / 2 : ℝ) ^ (1 : ℝ) = 1 / 2 ∧ (2 : ℝ) ^ (2 : ℝ) = 4 ∧ (1 / 2 : ℝ) ^ (2 : ℝ) = 1 / 4 ∧
    (2 : ℝ) ^ (3 : ℝ) = 8 ∧ (1 / 2 : ℝ) ^ (3 : ℝ) = 1 / 8 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [Real.rpow_neg]
/-- Razlaga 4: ob povečanju x za 1 se 2ˣ podvoji, (1/2)ˣ pa razpolovi; vrednosti so pozitivne.
trditev: MAT-SS-2/eksponentna-funkcija#podvoji
besedilo: »Ob povečanju $x$ za $1$ se $2^x$ **podvoji**, $\left(\frac{1}{2}\right)^x$ pa **razpolovi**. Vrednosti so vedno pozitivne, tudi pri negativnih $x$: $2^{-3} = \dfrac{1}{8}$.« -/
theorem podvoji (x : ℝ) : (2 : ℝ) ^ (x + 1) = 2 * (2 : ℝ) ^ x ∧ (1 / 2 : ℝ) ^ (x + 1) = (1 / 2 : ℝ) ^ x / 2 ∧ 0 < (2 : ℝ) ^ x ∧
    0 < (1 / 2 : ℝ) ^ x := by
  refine ⟨?_, ?_, Real.rpow_pos_of_pos (by norm_num) x, Real.rpow_pos_of_pos (by norm_num) x⟩
  · rw [Real.rpow_add (by norm_num), Real.rpow_one]; ring
  · rw [Real.rpow_add (by norm_num), Real.rpow_one]; ring

/-! ## Razlaga 6: vpliv osnove -/

/-- Razlaga 6: od x = 1 do x = 2 zraste 2ˣ za 2, 3ˣ za 6, 4ˣ za 12; za 1 < a < b in x > 0 je strmina (odvod) grafa bˣ večja.
trditev: MAT-SS-2/eksponentna-funkcija#vpliv-osnove
besedilo: »Vpliv osnove.** Pri $a > 1$ je graf za $x > 0$ tem strmejši, čim večja je osnova: od $x = 1$ do $x = 2$ zraste $2^x$ za $2$, $3^x$ za $6$, $4^x$ pa za $12$.« -/
theorem vpliv_osnove : (2 : ℝ) ^ (2 : ℝ) - 2 ^ (1 : ℝ) = 2 ∧ (3 : ℝ) ^ (2 : ℝ) - 3 ^ (1 : ℝ) = 6 ∧
    (4 : ℝ) ^ (2 : ℝ) - 4 ^ (1 : ℝ) = 12 ∧ ∀ a b x : ℝ,
    1 < a → a < b → 0 < x → deriv (fun t : ℝ => a ^ t) x < deriv (fun t : ℝ => b ^ t) x := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun a b x ha hab hx => ?_⟩; have ha0 : 0 < a := by linarith
  rw [(Real.hasStrictDerivAt_const_rpow (ha0.trans hab) x).hasDerivAt.deriv, (Real.hasStrictDerivAt_const_rpow ha0 x).hasDerivAt.deriv]
  exact mul_lt_mul'' (Real.rpow_lt_rpow ha0.le hab hx) (Real.log_lt_log ha0 hab) (Real.rpow_pos_of_pos ha0 x).le (Real.log_pos ha).le
example := (vpliv_osnove.2.2.2) 2 3 1 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 6, premisli: 2^(−1) = 1/2 > 3^(−1) = 1/3; splošno za 0 < a < b: pri x > 0 je aˣ < bˣ, pri x < 0 pa bˣ < aˣ (levo od osi y je
graf z večjo osnovo nižje).
trditev: MAT-SS-2/eksponentna-funkcija#vecja-osnova
besedilo: »Višje je $y = 2^x$, ker je $2^{-1} = \frac{1}{2}$ večje od $3^{-1} = \frac{1}{3}$. Negativni eksponent pomeni deljenje, večja osnova pa deli z večjim številom. Levo od osi $y$ je zato graf z večjo osnovo nižje in se tesneje prilega osi $x$.« -/
theorem vecja_osnova : (2 : ℝ) ^ (-1 : ℝ) = 1 / 2 ∧ (3 : ℝ) ^ (-1 : ℝ) = 1 / 3 ∧ (1 / 3 : ℝ) < 1 / 2 ∧ ∀ a b x : ℝ,
    0 < a → a < b → (0 < x → a ^ x < b ^ x) ∧ (x < 0 → b ^ x < a ^ x) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun a b x ha hab => ⟨fun hx =>
    Real.rpow_lt_rpow ha.le hab hx, fun hx => ?_⟩⟩
  have hb : 0 < b := by linarith
  have h := Real.rpow_lt_rpow ha.le hab (show 0 < -x by linarith); rw [show x = -(-x) by ring, Real.rpow_neg hb.le, Real.rpow_neg ha.le]
  exact inv_strictAnti₀ (Real.rpow_pos_of_pos ha _) h
/-- Razlaga 6 (slika pri a = 2): stopnici od (−1, 1/2) do (0, 1) in od (0, 1) do (1, 2); pri a = 0,5 je graf zrcalna slika grafa pri a =
2: 0,5ˣ = 2^(−x).
trditev: MAT-SS-2/eksponentna-funkcija#stopnici
besedilo: »Pod $1$ se obrneta navzdol in graf pada; pri $a = 0{,}5$ je natanko zrcalna slika grafa pri $a = 2$.« -/
theorem stopnici (x : ℝ) : (2 : ℝ) ^ (-1 : ℝ) = 1 / 2 ∧ (2 : ℝ) ^ (0 : ℝ) = 1 ∧ (2 : ℝ) ^ (1 : ℝ) = 2 ∧ (2 : ℝ) * (1 / 2) = 1 ∧
    (0.5 : ℝ) ^ x = (2 : ℝ) ^ (-x) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [Real.rpow_neg (by norm_num), ← Real.inv_rpow (by norm_num)]; norm_num

/-- Razlaga 6 (0 < a < 1): strmina grafa aˣ v x je absolutna vrednost odvoda; za x < 0 in osnovi 0 < a < b < 1 je graf aˣ (osnova bližje
0) strmejši od bˣ.
trditev: MAT-SS-2/eksponentna-funkcija#vpliv-osnove-pod-1
besedilo: »Pri $0 < a < 1$ velja zrcalno: za $x < 0$ je graf tem strmejši, čim bližje $0$ je osnova.« -/
theorem vpliv_osnove_pod_1 (a b x : ℝ) (ha : 0 < a) (hab : a < b) (hb : b < 1) (hx : x < 0) :
    |deriv (fun t : ℝ => b ^ t) x| < |deriv (fun t : ℝ => a ^ t) x| := by
  have hb0 : 0 < b := ha.trans hab
  rw [(Real.hasStrictDerivAt_const_rpow hb0 x).hasDerivAt.deriv, (Real.hasStrictDerivAt_const_rpow ha x).hasDerivAt.deriv, abs_mul,
    abs_mul, abs_of_pos (Real.rpow_pos_of_pos hb0 x), abs_of_pos (Real.rpow_pos_of_pos ha x), abs_of_neg (Real.log_neg hb0 hb),
    abs_of_neg (Real.log_neg ha (hab.trans hb))]
  exact mul_lt_mul'' ((vecja_osnova.2.2.2 a b x ha hab).2 hx) (neg_lt_neg (Real.log_lt_log ha hab))
    (Real.rpow_pos_of_pos hb0 x).le (neg_nonneg.2 (Real.log_neg hb0 hb).le)
example := vpliv_osnove_pod_1 (1 / 4) (1 / 2) (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 7: zrcaljenje -/

/-- Razlaga 7 (in Povzetek, Ponovitev): (1/a)ˣ = a^(−x) za a > 0; vrednost 2ˣ pri x = 3 je enaka vrednosti (1/2)ˣ pri x = −3.
trditev: MAT-SS-2/eksponentna-funkcija#zrcaljenje
besedilo: »Ker je $\left(\dfrac{1}{a}\right)^x = a^{-x}$, je graf funkcije $y = \left(\dfrac{1}{a}\right)^x$ zrcalna slika grafa $y = a^x$ čez os $y$.« -/
theorem zrcaljenje (a x : ℝ) (ha : 0 < a) : (1 / a) ^ x = a ^ (-x) := by rw [one_div, Real.inv_rpow ha.le, Real.rpow_neg ha.le]
example := have w : (0 : ℝ) < 2 := (by norm_num); zrcaljenje (ha := w)
/-- Razlaga 7: 2³ = (1/2)^(−3) = 8.
trditev: MAT-SS-2/eksponentna-funkcija#zrcaljenje-primer
besedilo: »vrednost $2^x$ pri $x = 3$ je enaka vrednosti $\left(\frac{1}{2}\right)^x$ pri $x = -3$.« -/
theorem zrcaljenje_primer : (2 : ℝ) ^ (3 : ℝ) = (1 / 2 : ℝ) ^ (-3 : ℝ) := by rw [zrcaljenje 2 (-3) (by norm_num), neg_neg]

/-! ## Razlaga 8: število e -/

/-- Razlaga 8: e = 2,71828… (2,71825 < e < 2,71835, torej e ≈ 2,718 in 2 < e < 3); zato za x > 0 leži eˣ med 2ˣ in 3ˣ, za x < 0 pa med
3ˣ in 2ˣ.
trditev: MAT-SS-2/eksponentna-funkcija#stevilo-e
besedilo: »Ker je $2 < e < 3$, leži njen graf med grafoma $2^x$ in $3^x$.« -/
theorem stevilo_e : (2.71825 < Real.exp 1 ∧ Real.exp 1 < 2.71835) ∧ (2.7175 < Real.exp 1 ∧ Real.exp 1 < 2.7185) ∧
    (2 < Real.exp 1 ∧ Real.exp 1 < 3) ∧ ∀ x : ℝ, (0 < x → (2 : ℝ) ^ x < Real.exp x ∧ Real.exp x < (3 : ℝ) ^ x) ∧
      (x < 0 → (3 : ℝ) ^ x < Real.exp x ∧ Real.exp x < (2 : ℝ) ^ x) := by
  have h1 := Real.exp_one_gt_d9; have h2 := Real.exp_one_lt_d9; have he2 : (2 : ℝ) < Real.exp 1 := by linarith
  have he3 : Real.exp 1 < 3 := by linarith
  refine ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, ⟨he2, he3⟩, fun x => ?_⟩; have hv := (vecja_osnova).2.2.2
  rw [← Real.exp_one_rpow]
  exact ⟨fun hx => ⟨(hv 2 _ x (by norm_num) he2).1 hx, (hv _ 3 x (by linarith) he3).1 hx⟩, fun hx => ⟨(hv _ 3 x (by linarith) he3).2 hx,
    (hv 2 _ x (by norm_num) he2).2 hx⟩⟩
set_option exponentiation.threshold 700 in
/-- Razlaga 8: (1 + 1/n)ⁿ pri n = 1, 2, 12, 365 je 2; 2,25; ≈ 2,613; ≈ 2,7146 (meja za računanje velikih potenc je dvignjena, da
norm_num izračuna 366³⁶⁵).
trditev: MAT-SS-2/eksponentna-funkcija#obresti-e
besedilo: »Po letu imamo $\left(1 + \frac{1}{n}\right)^n$ €: pri $n = 1, 2, 12, 365$ dobimo $2;\ 2{,}25;\ 2{,}613;\ 2{,}7146$.« -/
theorem obresti_e : ((1 : ℝ) + 1 / 1) ^ 1 = 2 ∧ ((1 : ℝ) + 1 / 2) ^ 2 = 2.25 ∧ (2.6125 < ((1 : ℝ) + 1 / 12) ^ 12 ∧
    ((1 : ℝ) + 1 / 12) ^ 12 < 2.6135) ∧ (2.71455 < ((1 : ℝ) + 1 / 365) ^ 365 ∧ ((1 : ℝ) + 1 / 365) ^ 365 < 2.71465) := by
  norm_num
/-- Razlaga 8: z večanjem n se (1 + 1/n)ⁿ približuje številu e (limita).
trditev: MAT-SS-2/eksponentna-funkcija#limita-e
besedilo: »Z večanjem $n$ se vrednosti približujejo številu $e = 2{,}71828\ldots$.« -/
theorem limita_e : Filter.Tendsto (fun n : ℕ => (1 + 1 / (n : ℝ)) ^ n) Filter.atTop (nhds (Real.exp 1)) :=
  Real.tendsto_one_add_div_pow_exp 1

/-! ## Razlaga 9: premiki grafa -/

/-- Razlaga 9 (in Povzetek): za a > 0, a ≠ 1 ima y = a^(x−p) + q zalogo vrednosti (q, ∞) (asimptota y = q), y = −aˣ zalogo (−∞, 0), y =
c·aˣ (c > 0) zalogo (0, ∞) in gre skozi (0, c); graf a^(x−p) je graf aˣ, premaknjen za p (vrednost pri x + p je vrednost aˣ pri x);
grafi so slike grafa aˣ, asimptote y = q, y = 0, y = 0.
trditev: MAT-SS-2/eksponentna-funkcija#premiki
besedilo: »$y = a^x + q$: graf premaknemo za $q$ v smeri osi $y$; asimptota postane $y = q$, zaloga vrednosti $(q, \infty)$. - $y = a^{x - p}$: graf premaknemo za $p$ v smeri osi $x$ (pri $p > 0$ v desno); asimptota ostane $y = 0$. - $y = -a^x$: graf prezrcalimo čez os $x$; zaloga vrednosti postane $(-\infty, 0)$. - $y = c \cdot a^x$, $c > 0$: graf raztegnemo v smeri osi $y$; os $y$ seka v $(0, c)$, asimptota ostane $y = 0$.« -/
theorem premiki (a p q c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hc : 0 < c) : Set.range (fun x : ℝ => a ^ (x - p) + q) = Set.Ioi q ∧
    Set.range (fun x : ℝ => -a ^ x) = Set.Iio 0 ∧ Set.range (fun x : ℝ => c * a ^ x) = Set.Ioi 0 ∧ c * a ^ (0 : ℝ) = c ∧ (∀ x : ℝ,
    a ^ ((x + p) - p) = a ^ x) ∧ graf (fun x => a ^ (x - p) + q) = premik p q '' graf (fun x => a ^ x) ∧
    graf (fun x => c * a ^ x) = raztegY c '' graf (fun x => a ^ x) ∧ graf (fun x => -a ^ x) = raztegY (-1) '' graf (fun x => a ^ x) ∧
    Asimptota (fun x => a ^ (x - p) + q) q ∧ Asimptota (fun x => a ^ (x - p)) 0 ∧ Asimptota (fun x => c * a ^ x) 0 := by
  have r1 := asim a p q 1 ha ha1 one_ne_zero; have r2 := asim a p 0 1 ha ha1 one_ne_zero; have r3 := asim a 0 0 c ha ha1 hc.ne'
  have s := slika_razteg (fun x => a ^ x) (-1); simp only [one_mul, add_zero, sub_zero, neg_one_mul] at r1 r2 r3 s
  refine ⟨?_, ?_, ?_, by rw [Real.rpow_zero, mul_one], fun x => by rw [add_sub_cancel_right], slika_premik _ p q, slika_razteg _ c, s, r1, r2, r3⟩
  · ext y; constructor
    · rintro ⟨x, rfl⟩; show q < a ^ (x - p) + q; linarith [Real.rpow_pos_of_pos ha (x - p)]
    · intro hy; have hy' : q < y := hy; refine ⟨Real.logb a (y - q) + p, ?_⟩; show a ^ (Real.logb a (y - q) + p - p) + q = y
      rw [add_sub_cancel_right, Real.rpow_logb ha ha1 (by linarith)]; ring
  · ext y; constructor
    · rintro ⟨x, rfl⟩; show -a ^ x < 0; linarith [Real.rpow_pos_of_pos ha x]
    · intro hy; have hy' : y < 0 := hy; refine ⟨Real.logb a (-y), ?_⟩; show -a ^ Real.logb a (-y) = y
      rw [Real.rpow_logb ha ha1 (by linarith)]; ring
  · ext y; constructor
    · rintro ⟨x, rfl⟩; show 0 < c * a ^ x; exact mul_pos hc (Real.rpow_pos_of_pos ha x)
    · intro hy; have hy' : 0 < y := hy; refine ⟨Real.logb a (y / c), ?_⟩; show c * a ^ Real.logb a (y / c) = y
      rw [Real.rpow_logb ha ha1 (div_pos hy' hc)]; field_simp
example := have w : (0 : ℝ) < 2 ∧ (2 : ℝ) ≠ 1 ∧ (0 : ℝ) < 3 := (by norm_num); premiki (ha := w.1) (ha1 := w.2.1) (hc := w.2.2)
/-- Razlaga 9: aˣ + q: graf aˣ, premaknjen za q v smeri osi y; asimptota y = q, zaloga (q, ∞).
trditev: MAT-SS-2/eksponentna-funkcija#premik-q
besedilo: »$y = a^x + q$: graf premaknemo za $q$ v smeri osi $y$; asimptota postane $y = q$, zaloga vrednosti $(q, \infty)$.« -/
theorem premik_q (a q : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : graf (fun x => a ^ x + q) = premik 0 q '' graf (fun x => a ^ x) ∧
    Asimptota (fun x => a ^ x + q) q ∧ Set.range (fun x : ℝ => a ^ x + q) = Set.Ioi q := by
  have h := slika_premik (fun x => a ^ x) 0 q; have r := (premiki a 0 q 1 ha ha1 one_pos).1; simp only [sub_zero] at h r
  exact ⟨h, (asim0 a q ha ha1).2, r⟩
example := premik_q 2 (-3) (by norm_num) (by norm_num)
/-- Razlaga 9: a^(x − p): graf aˣ, premaknjen za p v smeri osi x (pri p > 0 v desno: točka z absciso x gre v x + p > x); asimptota
ostane y = 0.
trditev: MAT-SS-2/eksponentna-funkcija#premik-p
besedilo: »$y = a^{x - p}$: graf premaknemo za $p$ v smeri osi $x$ (pri $p > 0$ v desno); asimptota ostane $y = 0$.« -/
theorem premik_p (a p : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : graf (fun x => a ^ (x - p)) = premik p 0 '' graf (fun x => a ^ x) ∧
    (0 < p → ∀ t : ℝ × ℝ, t.1 < (premik p 0 t).1) ∧ Asimptota (fun x => a ^ (x - p)) 0 := by
  have h := slika_premik (fun x => a ^ x) p 0; have r := asim a p 0 1 ha ha1 one_ne_zero; simp only [add_zero, one_mul] at h r
  exact ⟨h, fun hp t => by change t.1 < t.1 + p; linarith, r⟩
example := ((premik_p 2 3 (by norm_num) (by norm_num)).2.1) (by norm_num) (0, 1)
/-- Razlaga 9: −aˣ: zrcaljenje čez os x (točka (x, y) gre v (x, −y)); zaloga (−∞, 0).
trditev: MAT-SS-2/eksponentna-funkcija#zrcaljenje-x
besedilo: »$y = -a^x$: graf prezrcalimo čez os $x$; zaloga vrednosti postane $(-\infty, 0)$.« -/
theorem zrcaljenje_x (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) :
    graf (fun x => -a ^ x) = (fun t : ℝ × ℝ => (t.1, -t.2)) '' graf (fun x => a ^ x) ∧ Set.range (fun x : ℝ => -a ^ x) = Set.Iio 0 := by
  have h := slika_razteg (fun x => a ^ x) (-1); have e : raztegY (-1) = fun t : ℝ × ℝ => (t.1, -t.2) := by funext t; simp [raztegY]
  simp only [e, neg_one_mul] at h; exact ⟨h, (premiki a 0 0 1 ha ha1 one_pos).2.1⟩
example := zrcaljenje_x 2 (by norm_num) (by norm_num)
/-- Razlaga 9: c·aˣ, c > 0: razteg za c v smeri osi y; os y seka v (0, c), asimptota ostane y = 0.
trditev: MAT-SS-2/eksponentna-funkcija#razteg-c
besedilo: »$y = c \cdot a^x$, $c > 0$: graf raztegnemo v smeri osi $y$; os $y$ seka v $(0, c)$, asimptota ostane $y = 0$.« -/
theorem razteg_c (a c : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hc : 0 < c) :
    graf (fun x => c * a ^ x) = raztegY c '' graf (fun x => a ^ x) ∧ graf (fun x => c * a ^ x) ∩ {t | t.1 = 0} = {(0, c)} ∧
    Asimptota (fun x => c * a ^ x) 0 := by
  have r := asim a 0 0 c ha ha1 hc.ne'; simp only [add_zero, sub_zero] at r; refine ⟨slika_razteg _ c, ?_, r⟩; ext ⟨x, y⟩; constructor
  · rintro ⟨h1, h2⟩; have h2' : x = 0 := h2; have h1' : y = c * a ^ x := h1; rw [h1', h2', Real.rpow_zero, mul_one]; rfl
  · intro h; obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; refine ⟨?_, rfl⟩; change y = y * a ^ (0 : ℝ); rw [Real.rpow_zero, mul_one]
example := razteg_c 2 3 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 9, slika y = 2^(x−2) − 2: točka (0, 1) gre v (2, −1); edina ničla je x = 3 (2¹ − 2 = 0); pri q ≥ 0 je 2^(x−p) + q > 0, zato
ničle ni; asimptota je za vsak p in q premica y = q (tu p = 2, q = −2).
trditev: MAT-SS-2/eksponentna-funkcija#premik-primer
besedilo: »Slika kaže $y = 2^{x-2} - 2$: točka $(0, 1)$ osnovnega grafa se preseli v $(2, -1)$, asimptota pa z osi $x$ na premico $y = -2$. Ker je asimptota zdaj pod osjo $x$, graf seka os $x$: ničla je pri $x = 3$, saj je $2^{1} - 2 = 0$. V aplikaciji premikaj najprej samo $p$: graf drsi levo in desno, asimptota miruje. Nato samo $q$: asimptota se premika skupaj z grafom. Pri $q \ge 0$ ničla izgine, ker je ves graf nad osjo $x$.« -/
theorem premik_primer : (2 : ℝ) ^ ((2 : ℝ) - 2) - 2 = -1 ∧ (2 : ℝ) ^ ((3 : ℝ) - 2) - 2 = 0 ∧ (∀ x : ℝ,
    (2 : ℝ) ^ (x - 2) - 2 = 0 ↔ x = 3) ∧ (∀ p q x : ℝ, 0 ≤ q → 0 < (2 : ℝ) ^ (x - p) + q) ∧ ∀ p q : ℝ,
    Asimptota (fun x => (2 : ℝ) ^ (x - p) + q) q := by
  refine ⟨by norm_num, by norm_num, fun x => ?_, fun p q x hq => ?_, fun p q => (premiki 2 p q 1 (by norm_num) (by norm_num) one_pos).2.2.2.2.2.2.2.2.1⟩
  · rw [sub_eq_zero, show (2 : ℝ) = (2 : ℝ) ^ (1 : ℝ) from (Real.rpow_one 2).symm]; rw [← Real.rpow_one 2]; constructor
    · intro h; have := (injektivna 2 (by norm_num) (by norm_num) (x - 2) 1).mp (by simpa using h); linarith
    · intro h; rw [h]; norm_num
  · linarith [Real.rpow_pos_of_pos (show (0 : ℝ) < 2 by norm_num) (x - p)]
/-- Razlaga 9, simulacija: pri a = 2 in q = −2 gre točka (0, 1) v (0, −1) (asimptota y = −2), pri p = 1 pa v (1, −1).
trditev: MAT-SS-2/eksponentna-funkcija#simulacija
besedilo: »Opazuj, da se vodoravna asimptota premakne na $y = -2$, točka $(0, 1)$ pa v $(0, -1)$.« -/
theorem simulacija : (2 : ℝ) ^ ((0 : ℝ) - 0) + (-2) = -1 ∧ (2 : ℝ) ^ ((1 : ℝ) - 1) + (-2) = -1 ∧
    Asimptota (fun x => (2 : ℝ) ^ (x - 0) + (-2)) (-2) := ⟨by norm_num, by norm_num, premik_primer.2.2.2.2 0 (-2)⟩

/-! ## Razlaga 10: primerjanje potenc -/

/-- Razlaga 10: pri a > 1 iz x₁ < x₂ sledi a^x₁ < a^x₂, pri 0 < a < 1 pa a^x₁ > a^x₂.
trditev: MAT-SS-2/eksponentna-funkcija#primerjanje
besedilo: »10. Primerjanje potenc.** Ker je funkcija pri $a > 1$ strogo naraščajoča, iz $x_1 < x_2$ sledi $a^{x_1} < a^{x_2}$. Pri $0 < a < 1$ je strogo padajoča, zato iz $x_1 < x_2$ sledi $a^{x_1} > a^{x_2}$. Potence z isto osnovo tako primerjamo brez računanja.« -/
theorem primerjanje (a x₁ x₂ : ℝ) (h : x₁ < x₂) : (1 < a → a ^ x₁ < a ^ x₂) ∧ (0 < a → a < 1 → a ^ x₂ < a ^ x₁) :=
  ⟨fun ha => narasca a ha h, fun h0 h1 => pada a h0 h1 h⟩
example := have w : (0 : ℝ) < 1 := (by norm_num); primerjanje (h := w)

/-! ## Razlaga 11: potenčna ali eksponentna rast -/

/-- Razlaga 11: x² proti 2ˣ pri x = 1, 2, 3, 4, 5, 10: 1 < 2, 4 = 4, 9 > 8, 16 = 16, 25 < 32, 100 < 1024; grafa se sekata v (2, 4) in
(4, 16).
trditev: MAT-SS-2/eksponentna-funkcija#potencna-eksponentna
besedilo: »Potenčna ali eksponentna rast.** Primerjaj potenčno funkcijo $x^2$ in eksponentno $2^x$ pri $x = 1, 2, 3, 4, 5, 10$: $\;1 < 2,\; 4 = 4,\; 9 > 8,\; 16 = 16,\; 25 < 32,\; 100 < 1024$.« -/
theorem potencna_eksponentna : (1 : ℝ) ^ 2 < (2 : ℝ) ^ (1 : ℝ) ∧ (2 : ℝ) ^ 2 = (2 : ℝ) ^ (2 : ℝ) ∧ (2 : ℝ) ^ (3 : ℝ) < (3 : ℝ) ^ 2 ∧
    (4 : ℝ) ^ 2 = (2 : ℝ) ^ (4 : ℝ) ∧ (5 : ℝ) ^ 2 < (2 : ℝ) ^ (5 : ℝ) ∧ (10 : ℝ) ^ 2 < (2 : ℝ) ^ (10 : ℝ) ∧ (2 : ℝ) ^ (5 : ℝ) = 32 ∧
    (2 : ℝ) ^ (10 : ℝ) = 1024 := by
  norm_num
/-- Razlaga 11: za naravna n ≥ 5 je 2ⁿ > n² (za realne x > 4 glej `presecisca`).
trditev: MAT-SS-2/eksponentna-funkcija#dve-na-n
besedilo: »za $x > 4$ pa je $2^x$ večja.« -/
theorem dve_na_n (n : ℕ) (hn : 5 ≤ n) : n ^ 2 < 2 ^ n := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ k hk ih =>
    have e : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
    rw [e]; nlinarith [ih, hk]
example := have w : 5 ≤ 5 := le_rfl; dve_na_n (hn := w)
/-- Razlaga 11: korak za 1 vrednost 2ˣ podvoji (2^(x+1)/2ˣ = 2), x² pa pomnoži z ((x+1)/x)² (x ≠ 0; v Leanu velja zapis tudi pri x = 0,
ker je x/0 = 0).
trditev: MAT-SS-2/eksponentna-funkcija#razmerji
besedilo: »Razlog: korak za $1$ vrednost $2^x$ vedno podvoji, vrednost $x^2$ pa pomnoži le z $\left(\frac{x+1}{x}\right)^2$, kar je pri velikih $x$ blizu $1$.« -/
theorem razmerji (x : ℝ) : (2 : ℝ) ^ (x + 1) / (2 : ℝ) ^ x = 2 ∧ (x + 1) ^ 2 / x ^ 2 = ((x + 1) / x) ^ 2 := by
  refine ⟨?_, by rw [div_pow]⟩; rw [Real.rpow_add (by norm_num), Real.rpow_one]
  have : (2 : ℝ) ^ x ≠ 0 := (Real.rpow_pos_of_pos (by norm_num) x).ne'; field_simp
/-- Pomožno (stroga konkavnost ln): za 0 < a < b < c je (c − a)·ln b > (c − b)·ln a + (b − a)·ln c.
pomozno -/
theorem log_tri {a b c : ℝ} (ha : 0 < a) (hab : a < b) (hbc : b < c) :
    (c - b) * Real.log a + (b - a) * Real.log c < (c - a) * Real.log b := by
  have hca : 0 < c - a := by linarith
  have hne : c - a ≠ 0 := hca.ne'
  have h := strictConcaveOn_log_Ioi.2 (Set.mem_Ioi.mpr ha) (Set.mem_Ioi.mpr (by linarith))
    (by linarith : a ≠ c) (div_pos (by linarith : 0 < c - b) hca)
    (div_pos (by linarith : 0 < b - a) hca)
    (by rw [← add_div, show c - b + (b - a) = c - a by ring, div_self hne])
  have hb : ((c - b) / (c - a)) * a + ((b - a) / (c - a)) * c = b := by field_simp; ring
  simp only [smul_eq_mul] at h; rw [hb] at h
  have e : (c - a) * ((c - b) / (c - a) * Real.log a + (b - a) / (c - a) * Real.log c) =
      (c - b) * Real.log a + (b - a) * Real.log c := by field_simp
  rw [← e]; exact mul_lt_mul_of_pos_left h hca
/-- Predpostavke trditve `log_tri` se dajo izpolniti (a = 2, b = 3, c = 4). -/
example : (0 : ℝ) < 2 ∧ (2 : ℝ) < 3 ∧ (3 : ℝ) < 4 := by norm_num
/-- Razlaga 11: za x > 0 se grafa y = 2ˣ in y = x² sekata le v x = 2 in x = 4 (točki (2, 4) in (4, 16)), za x > 4 pa je 2ˣ > x². Dokaz:
2ˣ = x² ⟺ 2·ln x = x·ln 2, ln pa je strogo konkavna, zato tri različne rešitve niso mogoče.
trditev: MAT-SS-2/eksponentna-funkcija#presecisca
besedilo: »Za $x > 0$ se grafa sekata v $(2, 4)$ in $(4, 16)$, za $x > 4$ pa je $2^x$ večja.« -/
theorem presecisca : (∀ x : ℝ, 0 < x → ((2 : ℝ) ^ x = x ^ 2 ↔ x = 2 ∨ x = 4)) ∧ ∀ x : ℝ, 4 < x → x ^ 2 < (2 : ℝ) ^ x := by
  have hsq : ∀ x : ℝ, 0 < x → x ^ 2 = Real.exp (2 * Real.log x) := by intro x hx; rw [two_mul, Real.exp_add, Real.exp_log hx]; ring
  have hpw : ∀ x : ℝ, (2 : ℝ) ^ x = Real.exp (Real.log 2 * x) := fun x => Real.rpow_def_of_pos (by norm_num) x
  have h4 : Real.log 4 = 2 * Real.log 2 := by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; push_cast; ring
  have iff_eq : ∀ x : ℝ, 0 < x → ((2 : ℝ) ^ x = x ^ 2 ↔ 2 * Real.log x = Real.log 2 * x) := by
    intro x hx; rw [hpw, hsq x hx, Real.exp_eq_exp]; constructor <;> intro h <;> linarith
  -- tri ničle 2·ln t = t·ln 2 pri 0 < a < b < c niso mogoče
  have tri : ∀ a b c : ℝ, 0 < a → a < b → b < c → 2 * Real.log a = Real.log 2 * a →
      2 * Real.log b = Real.log 2 * b → 2 * Real.log c = Real.log 2 * c → False := by
    intro a b c ha hab hbc ea eb ec; have k := log_tri ha hab hbc
    have e : (c - a) * Real.log b - ((c - b) * Real.log a + (b - a) * Real.log c) = 0 := by
      linear_combination (c - a) / 2 * eb - (c - b) / 2 * ea - (b - a) / 2 * ec
    linarith
  have e2 : 2 * Real.log 2 = Real.log 2 * 2 := by ring
  have e4 : 2 * Real.log 4 = Real.log 2 * 4 := by rw [h4]; ring
  refine ⟨fun x hx => ⟨fun h => ?_, ?_⟩, fun x hx => ?_⟩
  · have ex := (iff_eq x hx).mp h; rcases lt_trichotomy x 2 with h1 | h1 | h1
    · exact (tri x 2 4 hx h1 (by norm_num) ex e2 e4).elim
    · exact Or.inl h1
    · rcases lt_trichotomy x 4 with h2 | h2 | h2
      · exact (tri 2 x 4 (by norm_num) h1 h2 e2 ex e4).elim
      · exact Or.inr h2
      · exact (tri 2 4 x (by norm_num) (by norm_num) h2 e2 e4 ex).elim
  · rintro (h | h) <;> subst h <;> norm_num
  · have hx0 : 0 < x := by linarith
    have k := log_tri (show (0 : ℝ) < 2 by norm_num) (show (2 : ℝ) < 4 by norm_num) hx; rw [hsq x hx0, hpw, Real.exp_lt_exp]
    have e : (x - 2) * Real.log 4 - (x - 4) * Real.log 2 = Real.log 2 * x := by rw [h4]; ring
    linarith
/-- Razlaga 11 (splošno): pri a > 1 aˣ sčasoma prehiti vsako potenco xⁿ (xⁿ = o(aˣ)).
trditev: MAT-SS-2/eksponentna-funkcija#prehiti-vsako
besedilo: »Splošno: pri $a > 1$ funkcija $a^x$ prej ali slej preseže vsako potenco $x^n$« -/
theorem prehiti_vsako (a : ℝ) (ha : 1 < a) (n : ℕ) : Asymptotics.IsLittleO Filter.atTop (fun x : ℝ => x ^ n) (fun x : ℝ => a ^ x) := by
  have h := isLittleO_pow_exp_pos_mul_atTop n (Real.log_pos ha); refine h.congr_right fun x => ?_
  rw [Real.rpow_def_of_pos (by linarith)]
example := have w : (1 : ℝ) < 1.1 := (by norm_num); prehiti_vsako (ha := w)
set_option exponentiation.threshold 700 in
/-- Razlaga 11 in RAČUN: 1,1⁶⁸⁵/685¹⁰ ≈ 0,993 < 1 in 1,1⁶⁸⁶/686¹⁰ ≈ 1,077 > 1.
trditev: MAT-SS-2/eksponentna-funkcija#prehiti
besedilo: »$1{,}1^x$ prehiti $x^{10}$ pri $x \approx 685$.« -/
theorem prehiti : ((0.9925 : ℝ) < 1.1 ^ 685 / 685 ^ 10 ∧ (1.1 : ℝ) ^ 685 / 685 ^ 10 < 0.9935) ∧ ((1.0765 : ℝ) < 1.1 ^ 686 / 686 ^ 10 ∧
    (1.1 : ℝ) ^ 686 / 686 ^ 10 < 1.0775) := by
  norm_num

/-! ## Primer 1 -/

/-- Primer 1: f(x) = 3ˣ; f(−2) = 1/3² = 1/9, f(0) = 1, f(1/2) = √3 ≈ 1,73, f(2) = 9; 1/9 < 1 < 1,73 < 9; od x = 0 do x = 2 zraste za 9 −
1 = 8, to je na 9-kratnik (9 = 3²); vsak korak za 2 pomnoži z 9 (tudi od 1/9 do 1).
trditev: MAT-SS-2/eksponentna-funkcija#primer1
besedilo: »Odgovor: vrednosti so $\dfrac{1}{9}$, $1$, $\sqrt{3} \approx 1{,}73$ in $9$. Funkcija narašča in seka os $y$ v $(0, 1)$. Od $x = 0$ do $x = 2$ zraste za $8$, to je $9$-krat.« -/
theorem primer1 : (3 : ℝ) ^ (-2 : ℝ) = 1 / 3 ^ 2 ∧ (1 : ℝ) / 3 ^ 2 = 1 / 9 ∧ (3 : ℝ) ^ (0 : ℝ) = 1 ∧
    (3 : ℝ) ^ (1 / 2 : ℝ) = Real.sqrt 3 ∧ (1.725 < Real.sqrt 3 ∧ Real.sqrt 3 < 1.735) ∧ (3 : ℝ) ^ (2 : ℝ) = 9 ∧ ((1 : ℝ) / 9 < 1 ∧
    (1 : ℝ) < 1.73 ∧ (1.73 : ℝ) < 9) ∧ (9 : ℝ) - 1 = 8 ∧ (9 : ℝ) / 1 = 3 ^ 2 ∧ (∀ x : ℝ, (3 : ℝ) ^ (x + 2) = 9 * (3 : ℝ) ^ x) ∧
    (1 : ℝ) / 9 * 9 = 1 := by
  have hs : 1.725 < (3 : ℝ) ^ (1 / 2 : ℝ) ∧ (3 : ℝ) ^ (1 / 2 : ℝ) < 1.735 :=
    koren_med (p := 1) (q := 2) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  rw [← Real.sqrt_eq_rpow] at hs
  refine ⟨by norm_num [Real.rpow_neg], by norm_num, by norm_num, (Real.sqrt_eq_rpow 3).symm, hs, by norm_num, by norm_num, by norm_num,
    by norm_num, fun x => ?_, by norm_num⟩
  rw [Real.rpow_add (by norm_num)]; norm_num; ring
/-- Primer 1, formula: a^(−n) = 1/aⁿ (n naravno), a⁰ = 1, a^(1/2) = √a za a > 0; pri a > 1 aˣ narašča.
trditev: MAT-SS-2/eksponentna-funkcija#primer1-formula
besedilo: »$a^{-n} = \dfrac{1}{a^n}$, $\;a^0 = 1$, $\;a^{\frac{1}{2}} = \sqrt{a}$; pri $a > 1$ je $a^x$ naraščajoča.« -/
theorem primer1_formula (a : ℝ) (ha : 0 < a) : (∀ n : ℕ, a ^ (-(n : ℝ)) = 1 / a ^ n) ∧ a ^ (0 : ℝ) = 1 ∧ a ^ (1 / 2 : ℝ) = √a ∧
    (1 < a → StrictMono fun x : ℝ => a ^ x) :=
  ⟨fun n => by rw [Real.rpow_neg ha.le, Real.rpow_natCast, one_div], Real.rpow_zero a, (Real.sqrt_eq_rpow a).symm, narasca a⟩
example := ((primer1_formula 3 (by norm_num)).2.2.2) (by norm_num)
/-- Primer 1, korak 1.
trditev: MAT-SS-2/eksponentna-funkcija#primer1-m2
besedilo: »$f(-2) = 3^{-2} = \dfrac{1}{3^2} = \dfrac{1}{9}$.« -/
theorem primer1_m2 : (3 : ℝ) ^ (-2 : ℝ) = 1 / 3 ^ 2 ∧ (1 : ℝ) / 3 ^ 2 = 1 / 9 := ⟨primer1.1, primer1.2.1⟩
/-- Primer 1, korak 2: vrednost funkcije 3ˣ pri 0, ki je 3⁰ = 1.
trditev: MAT-SS-2/eksponentna-funkcija#primer1-nic
besedilo: »$f(0) = 3^0 = 1$.«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem primer1_nic : (fun x : ℝ => (3 : ℝ) ^ x) 0 = 3 ^ 0 ∧ (3 : ℝ) ^ 0 = 1 := by norm_num
/-- Primer 1, korak 4: vrednost funkcije 3ˣ pri 2, ki je 3² = 9.
trditev: MAT-SS-2/eksponentna-funkcija#primer1-dva
besedilo: »$f(2) = 3^2 = 9$.«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem primer1_dva : (fun x : ℝ => (3 : ℝ) ^ x) 2 = 3 ^ 2 ∧ (3 : ℝ) ^ 2 = 9 := by norm_num
/-- Primer 1, korak 3: 3^(1/2) = √3 in |√3 − 1,73| < 0,005.
trditev: MAT-SS-2/eksponentna-funkcija#primer1-pol
besedilo: »$f\!\left(\dfrac{1}{2}\right) = 3^{\frac{1}{2}} = \sqrt{3} \approx 1{,}73$.« -/
theorem primer1_pol : (3 : ℝ) ^ (1 / 2 : ℝ) = √3 ∧ |√3 - 1.73| < 0.005 := by
  have h := primer1.2.2.2.2.1; exact ⟨primer1.2.2.2.1, by rw [abs_lt]; constructor <;> linarith [h.1, h.2]⟩
/-- Primer 1, korak 5: 3 > 1, zato 3ˣ strogo narašča; vrednosti f(−2) = 1/9 < f(0) = 1 < f(1/2) ≈ 1,73 < f(2) = 9.
trditev: MAT-SS-2/eksponentna-funkcija#primer1-osnova
besedilo: »Osnova $a = 3$ je večja od $1$, zato je funkcija strogo naraščajoča, kar kažejo tudi vrednosti: $\dfrac{1}{9} < 1 < 1{,}73 < 9$.« -/
theorem primer1_osnova : (1 : ℝ) < 3 ∧ StrictMono (fun x : ℝ => (3 : ℝ) ^ x) ∧ ((1 : ℝ) / 9 < 1 ∧ (1 : ℝ) < 1.73 ∧ (1.73 : ℝ) < 9) ∧
    (3 : ℝ) ^ (-2 : ℝ) < 3 ^ (0 : ℝ) ∧ (3 : ℝ) ^ (0 : ℝ) < 3 ^ (1 / 2 : ℝ) ∧ (3 : ℝ) ^ (1 / 2 : ℝ) < 3 ^ (2 : ℝ) := by
  have h := narasca 3 (by norm_num); exact ⟨by norm_num, h, by norm_num, h (by norm_num), h (by norm_num), h (by norm_num)⟩
/-- Primer 1, korak 6: f(2) − f(0) = 9 − 1 = 8, f(2) = 9·f(0); vsak korak za 2 pomnoži z 9 = 3² (tudi od 1/9 do 1), prirastek pa ni
vedno 8 (od x = −2 do 0 je 8/9).
trditev: MAT-SS-2/eksponentna-funkcija#primer1-faktor
besedilo: »Od $x = 0$ do $x = 2$ vrednost zraste za $9 - 1 = 8$, to je na $9$-kratnik. Faktor $9 = 3^2$ da vsak korak za $2$ (tudi od $\frac{1}{9}$ do $1$), razlike $8$ pa ne.« -/
theorem primer1_faktor : (3 : ℝ) ^ (2 : ℝ) - 3 ^ (0 : ℝ) = 9 - 1 ∧ (9 : ℝ) - 1 = 8 ∧ (3 : ℝ) ^ (2 : ℝ) = 9 * 3 ^ (0 : ℝ) ∧
    (9 : ℝ) = 3 ^ 2 ∧ (∀ x : ℝ, (3 : ℝ) ^ (x + 2) = 9 * 3 ^ x) ∧ (3 : ℝ) ^ (-2 : ℝ) = 1 / 9 ∧ 9 * (1 / 9 : ℝ) = 1 ∧
    (3 : ℝ) ^ (0 : ℝ) - 3 ^ (-2 : ℝ) ≠ 8 := by
  have h : (3 : ℝ) ^ (-2 : ℝ) = 1 / 9 := by norm_num [Real.rpow_neg]
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, primer1.2.2.2.2.2.2.2.2.2.1, h, by norm_num, by rw [h]; norm_num⟩

/-- Primer 1: osnova 3 > 1, zato je f(x) = 3ˣ strogo naraščajoča in seka os y v (0, 1).
trditev: MAT-SS-2/eksponentna-funkcija#primer1-narasca
besedilo: »Funkcija narašča in seka os $y$ v $(0, 1)$.« -/
theorem primer1_narasca : StrictMono (fun x : ℝ => (3 : ℝ) ^ x) ∧ (3 : ℝ) ^ (0 : ℝ) = 1 := ⟨narasca 3 (by norm_num), by norm_num⟩

/-! ## Primer 2 -/

/-- Primer 2: a) 2^0,4 < 2^0,7; b) 0,3^(−1,2) > 0,3^(−0,8); c) (1/2)^(−0,3) = 2^0,3 > 2^0,2.
trditev: MAT-SS-2/eksponentna-funkcija#primer2
besedilo: »Osnova $2 > 1$, funkcija $2^x$ narašča. Ker je $0{,}4 < 0{,}7$, je $2^{0{,}4} < 2^{0{,}7}$. 2. b) Osnova $0{,}3$ je med $0$ in $1$, funkcija $0{,}3^x$ pada. Ker je $-1{,}2 < -0{,}8$, je $0{,}3^{-1{,}2} > 0{,}3^{-0{,}8}$. 3. c) Osnovi sta različni, zato prvo število najprej zapišemo z osnovo $2$: $\left(\frac{1}{2}\right)^{-0{,}3} = 2^{0{,}3}$. Funkcija $2^x$ narašča in $0{,}2 < 0{,}3$, zato je $2^{0{,}2} < 2^{0{,}3}$.« -/
theorem primer2 : (2 : ℝ) ^ (0.4 : ℝ) < (2 : ℝ) ^ (0.7 : ℝ) ∧ (0.3 : ℝ) ^ (-0.8 : ℝ) < (0.3 : ℝ) ^ (-1.2 : ℝ) ∧
    (1 / 2 : ℝ) ^ (-0.3 : ℝ) = (2 : ℝ) ^ (0.3 : ℝ) ∧ (2 : ℝ) ^ (0.2 : ℝ) < (2 : ℝ) ^ (0.3 : ℝ) := by
  refine ⟨narasca 2 (by norm_num) (by norm_num), pada 0.3 (by norm_num) (by norm_num) (by norm_num), ?_,
    narasca 2 (by norm_num) (by norm_num)⟩
  rw [zrcaljenje 2 (-0.3) (by norm_num), neg_neg]
/-- Primer 2, formula.
trditev: MAT-SS-2/eksponentna-funkcija#primer2-formula
besedilo: »Pri $a > 1$: $x_1 < x_2 \Rightarrow a^{x_1} < a^{x_2}$. Pri $0 < a < 1$: $x_1 < x_2 \Rightarrow a^{x_1} > a^{x_2}$. Velja $\left(\dfrac{1}{a}\right)^x = a^{-x}$.« -/
theorem primer2_formula (a x₁ x₂ x : ℝ) (ha : 0 < a) : (1 < a → (x₁ < x₂ → a ^ x₁ < a ^ x₂)) ∧ (a < 1 → (x₁ < x₂ → a ^ x₁ > a ^ x₂)) ∧
    (1 / a) ^ x = a ^ (-x) :=
  ⟨fun h1 h => narasca a h1 h, fun h1 h => pada a ha h1 h, zrcaljenje a x ha⟩
example := ((primer2_formula 2 0 1 0 (by norm_num)).1) (by norm_num) (by norm_num)
example := ((primer2_formula (1 / 2) 0 1 0 (by norm_num)).2.1) (by norm_num) (by norm_num)
/-- Primer 2 a).
trditev: MAT-SS-2/eksponentna-funkcija#primer2-a
besedilo: »a) Osnova $2 > 1$, funkcija $2^x$ narašča. Ker je $0{,}4 < 0{,}7$, je $2^{0{,}4} < 2^{0{,}7}$.« -/
theorem primer2_a : (1 : ℝ) < 2 ∧ StrictMono (fun x : ℝ => (2 : ℝ) ^ x) ∧ (0.4 : ℝ) < 0.7 ∧ (2 : ℝ) ^ (0.4 : ℝ) < 2 ^ (0.7 : ℝ) :=
  ⟨by norm_num, narasca 2 (by norm_num), by norm_num, primer2.1⟩
/-- Primer 2 b).
trditev: MAT-SS-2/eksponentna-funkcija#primer2-b
besedilo: »b) Osnova $0{,}3$ je med $0$ in $1$, funkcija $0{,}3^x$ pada. Ker je $-1{,}2 < -0{,}8$, je $0{,}3^{-1{,}2} > 0{,}3^{-0{,}8}$.« -/
theorem primer2_b : ((0 : ℝ) < 0.3 ∧ (0.3 : ℝ) < 1) ∧ StrictAnti (fun x : ℝ => (0.3 : ℝ) ^ x) ∧ (-1.2 : ℝ) < -0.8 ∧
    (0.3 : ℝ) ^ (-1.2 : ℝ) > 0.3 ^ (-0.8 : ℝ) := ⟨by norm_num, pada 0.3 (by norm_num) (by norm_num), by norm_num, primer2.2.1⟩
/-- Primer 2 c).
trditev: MAT-SS-2/eksponentna-funkcija#primer2-c
besedilo: »c) Osnovi sta različni, zato prvo število najprej zapišemo z osnovo $2$: $\left(\frac{1}{2}\right)^{-0{,}3} = 2^{0{,}3}$. Funkcija $2^x$ narašča in $0{,}2 < 0{,}3$, zato je $2^{0{,}2} < 2^{0{,}3}$.« -/
theorem primer2_c : (1 / 2 : ℝ) ^ (-0.3 : ℝ) = 2 ^ (0.3 : ℝ) ∧ StrictMono (fun x : ℝ => (2 : ℝ) ^ x) ∧ (0.2 : ℝ) < 0.3 ∧
    (2 : ℝ) ^ (0.2 : ℝ) < 2 ^ (0.3 : ℝ) := ⟨primer2.2.2.1, narasca 2 (by norm_num), by norm_num, primer2.2.2.2⟩

/-- Primer 2, preizkus: 2^0,7 ≈ 1,62, 2^0,4 ≈ 1,32, 0,3^(−1,2) ≈ 4,24, 0,3^(−0,8) ≈ 2,62, 2^0,3 ≈ 1,23, 2^0,2 ≈ 1,15.
trditev: MAT-SS-2/eksponentna-funkcija#primer2-preizkus
besedilo: »Preizkus (z računalom, le za kontrolo): $2^{0{,}7} \approx 1{,}62 > 2^{0{,}4} \approx 1{,}32$; $0{,}3^{-1{,}2} \approx 4{,}24 > 0{,}3^{-0{,}8} \approx 2{,}62$; $2^{0{,}3} \approx 1{,}23 > 2^{0{,}2} \approx 1{,}15$.« -/
theorem primer2_preizkus : (1.615 < (2 : ℝ) ^ (0.7 : ℝ) ∧ (2 : ℝ) ^ (0.7 : ℝ) < 1.625) ∧ (1.315 < (2 : ℝ) ^ (0.4 : ℝ) ∧
    (2 : ℝ) ^ (0.4 : ℝ) < 1.325) ∧ (4.235 < (0.3 : ℝ) ^ (-1.2 : ℝ) ∧ (0.3 : ℝ) ^ (-1.2 : ℝ) < 4.245) ∧ (2.615 < (0.3 : ℝ) ^ (-0.8 : ℝ) ∧
    (0.3 : ℝ) ^ (-0.8 : ℝ) < 2.625) ∧ (1.225 < (2 : ℝ) ^ (0.3 : ℝ) ∧ (2 : ℝ) ^ (0.3 : ℝ) < 1.235) ∧ (1.145 < (2 : ℝ) ^ (0.2 : ℝ) ∧
    (2 : ℝ) ^ (0.2 : ℝ) < 1.155) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact koren_med (p := 7) (q := 10) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := 2) (q := 5) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := -6) (q := 5) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := -4) (q := 5) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := 3) (q := 10) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · exact koren_med (p := 1) (q := 5) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)

/-! ## Primer 3: prečke na kitari -/

/-- Primer 3 a): 2^(−n/12) = (2^(−1/12))ⁿ (vsak realen n), 2^(−1/12) ≈ 0,9439, zato L(n) = 650·2^(−n/12) strogo pada; vsaka prečka
skrajša za 1 − 2^(−1/12) ≈ 5,6 %.
trditev: MAT-SS-2/eksponentna-funkcija#primer3a
besedilo: »Predpis zapišemo z eno samo osnovo: $2^{-\frac{n}{12}} = \left(2^{-\frac{1}{12}}\right)^n$, osnova je $2^{-\frac{1}{12}} \approx 0{,}9439$. 2. Osnova je med $0$ in $1$, zato $L$ strogo pada. Vsaka prečka nihajoči del **pomnoži** z $0{,}9439$, torej ga skrajša za približno $5{,}6\,\%$.« -/
theorem primer3a : (∀ n : ℝ, (2 : ℝ) ^ (-n / 12) = ((2 : ℝ) ^ (-1 / 12 : ℝ)) ^ n) ∧ (0.94385 < (2 : ℝ) ^ (-1 / 12 : ℝ) ∧
    (2 : ℝ) ^ (-1 / 12 : ℝ) < 0.94395) ∧ StrictAnti (fun n : ℝ => 650 * (2 : ℝ) ^ (-n / 12)) ∧ (0.0555 < 1 - (2 : ℝ) ^ (-1 / 12 : ℝ) ∧
    1 - (2 : ℝ) ^ (-1 / 12 : ℝ) < 0.0565) := by
  have hb : 0.94385 < (2 : ℝ) ^ (-1 / 12 : ℝ) ∧ (2 : ℝ) ^ (-1 / 12 : ℝ) < 0.94395 :=
    koren_med (p := -1) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  refine ⟨fun n => ?_, hb, fun x y h => ?_, ⟨by linarith [hb.2], by linarith [hb.1]⟩⟩
  · rw [← Real.rpow_mul (by norm_num)]; congr 1; ring
  · have : (2 : ℝ) ^ (-y / 12) < (2 : ℝ) ^ (-x / 12) := narasca 2 (by norm_num) (by linarith)
    show 650 * (2 : ℝ) ^ (-y / 12) < 650 * (2 : ℝ) ^ (-x / 12); linarith
/-- Primer 3 b): 2^(−5/12) ≈ 0,74915, 650·0,74915 ≈ 486,95 (tudi 650·2^(−5/12) ≈ 486,95), razdalja prečke od sedla 650 − 486,95 = 163,05
mm (≈ 163 mm).
trditev: MAT-SS-2/eksponentna-funkcija#primer3b
besedilo: »$L(5) = 650 \cdot 2^{-\frac{5}{12}}$. Z računalom: $650 \cdot 0{,}74915 \approx 486{,}95$, torej niha še $486{,}95\,\mathrm{mm}$ strune. 4. Prečka je od sedla oddaljena za preostanek: $650 - 486{,}95 = 163{,}05\,\mathrm{mm}$.« -/
theorem primer3b : (0.749145 < (2 : ℝ) ^ (-5 / 12 : ℝ) ∧ (2 : ℝ) ^ (-5 / 12 : ℝ) < 0.749155) ∧ (486.945 < (650 : ℝ) * 0.74915 ∧
    (650 : ℝ) * 0.74915 < 486.955) ∧ (486.945 < 650 * (2 : ℝ) ^ (-5 / 12 : ℝ) ∧ 650 * (2 : ℝ) ^ (-5 / 12 : ℝ) < 486.955) ∧
    (650 : ℝ) - 486.95 = 163.05 := by
  have hb : 486.945 / 650 < (2 : ℝ) ^ (-5 / 12 : ℝ) ∧ (2 : ℝ) ^ (-5 / 12 : ℝ) < 486.955 / 650 :=
    koren_med (p := -5) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  have hc : 0.749145 < (2 : ℝ) ^ (-5 / 12 : ℝ) ∧ (2 : ℝ) ^ (-5 / 12 : ℝ) < 0.749155 :=
    koren_med (p := -5) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  exact ⟨hc, by norm_num, ⟨by linarith [hb.1], by linarith [hb.2]⟩, by norm_num⟩
/-- Primer 3 c): 325 = 650·1/2 = 650·2^(−1); za realen n je 650·2^(−n/12) = 325 natanko pri n = 12.
trditev: MAT-SS-2/eksponentna-funkcija#primer3c
besedilo: »Ker je $325 = 650 \cdot \dfrac{1}{2} = 650 \cdot 2^{-1}$, mora biti eksponent $-\dfrac{n}{12}$ enak $-1$, torej $n = 12$. Ker $L$ strogo pada, drugega takega $n$ ni.« -/
theorem primer3c (n : ℝ) : 650 * (2 : ℝ) ^ (-n / 12) = 325 ↔ n = 12 := by
  calc 650 * (2 : ℝ) ^ (-n / 12) = 325 ↔ (2 : ℝ) ^ (-n / 12) = (2 : ℝ) ^ (-1 : ℝ) := by
        rw [show (2 : ℝ) ^ (-1 : ℝ) = 1 / 2 by norm_num]; constructor <;> intro h <;> linarith
    _ ↔ -n / 12 = -1 := injektivna 2 (by norm_num) (by norm_num) _ _
    _ ↔ n = 12 := by constructor <;> intro h <;> linarith
/-- Primer 3 d): L(1) ≈ 613,52, prvi razmik 650 − 613,52 = 36,48; L(11) ≈ 344,33, razmik med 11. in 12. prečko 344,33 − 325 = 19,33
(L(12) = 325).
trditev: MAT-SS-2/eksponentna-funkcija#primer3d
besedilo: »Ta dolžina pada, zato padajo tudi razmiki: prvi meri $650 - 613{,}52 = 36{,}48\,\mathrm{mm}$, razmik med $11.$ in $12.$ prečko pa le še $344{,}33 - 325 = 19{,}33\,\mathrm{mm}$.« -/
theorem primer3d : (613.515 < 650 * (2 : ℝ) ^ (-1 / 12 : ℝ) ∧ 650 * (2 : ℝ) ^ (-1 / 12 : ℝ) < 613.525) ∧ (650 : ℝ) - 613.52 = 36.48 ∧
    (344.325 < 650 * (2 : ℝ) ^ (-11 / 12 : ℝ) ∧ 650 * (2 : ℝ) ^ (-11 / 12 : ℝ) < 344.335) ∧ 650 * (2 : ℝ) ^ (-12 / 12 : ℝ) = 325 ∧
    (344.33 : ℝ) - 325 = 19.33 := by
  have h1 : 613.515 / 650 < (2 : ℝ) ^ (-1 / 12 : ℝ) ∧ (2 : ℝ) ^ (-1 / 12 : ℝ) < 613.525 / 650 :=
    koren_med (p := -1) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  have h11 : 344.325 / 650 < (2 : ℝ) ^ (-11 / 12 : ℝ) ∧ (2 : ℝ) ^ (-11 / 12 : ℝ) < 344.335 / 650 :=
    koren_med (p := -11) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  exact ⟨⟨by linarith [h1.1], by linarith [h1.2]⟩, by norm_num, ⟨by linarith [h11.1], by linarith [h11.2]⟩, by norm_num, by norm_num⟩
/-- Primer 3 d) (splošno): razmik med n-to in (n+1)-to prečko L(n) − L(n+1) je (1 − 2^(−1/12))·L(n), to je približno 5,6 % (0,0561 < 1 −
2^(−1/12) < 0,0562) dolžine L(n) = 650·2^(−n/12); ker L pada, razmiki strogo padajo.
trditev: MAT-SS-2/eksponentna-funkcija#primer3d-razmiki
besedilo: »d) Vsak razmik je približno $5{,}6\,\%$ dolžine, ki še niha. Ta dolžina pada, zato padajo tudi razmiki: prvi meri $650 - 613{,}52 = 36{,}48\,\mathrm{mm}$, razmik med $11.$ in $12.$ prečko pa le še $344{,}33 - 325 = 19{,}33\,\mathrm{mm}$.« -/
theorem primer3d_razmiki : (∀ n : ℝ, 650 * (2 : ℝ) ^ (-n / 12) - 650 * (2 : ℝ) ^ (-(n + 1) / 12) =
      (1 - (2 : ℝ) ^ (-1 / 12 : ℝ)) * (650 * (2 : ℝ) ^ (-n / 12))) ∧
    (0.0561 < 1 - (2 : ℝ) ^ (-1 / 12 : ℝ) ∧ 1 - (2 : ℝ) ^ (-1 / 12 : ℝ) < 0.0562) ∧
    StrictAnti fun n : ℝ => 650 * (2 : ℝ) ^ (-n / 12) - 650 * (2 : ℝ) ^ (-(n + 1) / 12) := by
  have h1 : 1 - 0.0562 < (2 : ℝ) ^ (-1 / 12 : ℝ) ∧ (2 : ℝ) ^ (-1 / 12 : ℝ) < 1 - 0.0561 :=
    koren_med (p := -1) (q := 12) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  have hr : ∀ n : ℝ, 650 * (2 : ℝ) ^ (-n / 12) - 650 * (2 : ℝ) ^ (-(n + 1) / 12) =
      (1 - (2 : ℝ) ^ (-1 / 12 : ℝ)) * (650 * (2 : ℝ) ^ (-n / 12)) := by
    intro n; rw [show -(n + 1) / 12 = -n / 12 + (-1 / 12) by ring, Real.rpow_add (by norm_num)]; ring
  refine ⟨hr, ⟨by linarith [h1.2], by linarith [h1.1]⟩, fun u v huv => ?_⟩; simp only [hr]
  have hd := narasca 2 (by norm_num) (show -v / 12 < -u / 12 by linarith)
  have hc : 0 < 1 - (2 : ℝ) ^ (-1 / 12 : ℝ) := by linarith [h1.2]
  simp only at hd; nlinarith

/-- Dolžina nihajočega dela strune (mm) pri prečki n. -/
@[expose] noncomputable def struna (n : ℝ) : ℝ := 650 * 2 ^ (-n / 12)
/-- Primer 3, formula: potenca potence za vsak n in 2^(−1) = 1/2.
trditev: MAT-SS-2/eksponentna-funkcija#primer3-formula
besedilo: »$2^{-\frac{n}{12}} = \left(2^{-\frac{1}{12}}\right)^n$ (potenca potence); $2^{-1} = \dfrac{1}{2}$.« -/
theorem primer3_formula : (∀ n : ℝ, (2 : ℝ) ^ (-n / 12) = ((2 : ℝ) ^ (-1 / 12 : ℝ)) ^ n) ∧ (2 : ℝ) ^ (-1 : ℝ) = 1 / 2 :=
  ⟨primer3a.1, by norm_num⟩
/-- Primer 3 a): predpis z eno osnovo 2^(−1/12), |2^(−1/12) − 0,9439| < 0,00005; od prečke do prečke se L pomnoži z njo.
trditev: MAT-SS-2/eksponentna-funkcija#primer3-osnova
besedilo: »a) Predpis zapišemo z eno samo osnovo: $2^{-\frac{n}{12}} = \left(2^{-\frac{1}{12}}\right)^n$, osnova je $2^{-\frac{1}{12}} \approx 0{,}9439$.« -/
theorem primer3_osnova : (∀ n : ℝ, struna n = 650 * ((2 : ℝ) ^ (-1 / 12 : ℝ)) ^ n) ∧ |(2 : ℝ) ^ (-1 / 12 : ℝ) - 0.9439| < 0.00005 ∧
    ∀ n : ℝ, struna (n + 1) = struna n * 2 ^ (-1 / 12 : ℝ) := by
  have h := primer3a.2.1
  refine ⟨fun n => by rw [struna, primer3a.1 n], by rw [abs_lt]; constructor <;> linarith [h.1, h.2], fun n => ?_⟩
  rw [struna, struna, show -(n + 1) / 12 = -n / 12 + -1 / 12 by ring, Real.rpow_add (by norm_num), mul_assoc]
/-- Primer 3 b), korak 3: L(5) = 650·2^(−5/12), 650·0,74915 ≈ 486,95 in |L(5) − 486,95| < 0,005.
trditev: MAT-SS-2/eksponentna-funkcija#primer3-l5
besedilo: »b) $L(5) = 650 \cdot 2^{-\frac{5}{12}}$. Z računalom: $650 \cdot 0{,}74915 \approx 486{,}95$, torej niha še $486{,}95\,\mathrm{mm}$ strune.« -/
theorem primer3_l5 : struna 5 = 650 * 2 ^ (-5 / 12 : ℝ) ∧ |(2 : ℝ) ^ (-5 / 12 : ℝ) - 0.74915| < 0.000005 ∧
    |(650 : ℝ) * 0.74915 - 486.95| < 0.005 ∧ |struna 5 - 486.95| < 0.005 := by
  obtain ⟨h1, -, h3, -⟩ := primer3b; refine ⟨rfl, by rw [abs_lt]; constructor <;> linarith [h1.1, h1.2], by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> unfold struna <;> linarith [h3.1, h3.2]
/-- Primer 3 b), korak 4: razdalja prečke od sedla L(0) − L(5) ≈ 163,05.
trditev: MAT-SS-2/eksponentna-funkcija#primer3-sedlo
besedilo: »Prečka je od sedla oddaljena za preostanek: $650 - 486{,}95 = 163{,}05\,\mathrm{mm}$.« -/
theorem primer3_sedlo : (650 : ℝ) - 486.95 = 163.05 ∧ struna 0 = 650 ∧ |struna 0 - struna 5 - 163.05| < 0.005 := by
  have h := abs_lt.1 primer3_l5.2.2.2; have h0 : struna 0 = 650 := by norm_num [struna]
  exact ⟨by norm_num, h0, by rw [h0, abs_lt]; constructor <;> linarith [h.1, h.2]⟩

/-! ## Primer 4 -/

/-- Primer 4, formula: graf a^(x − p) + q je premik grafa aˣ za (p, q); asimptota y = q, zaloga (q, ∞).
trditev: MAT-SS-2/eksponentna-funkcija#primer4-formula
besedilo: »Graf $y = a^{x-p} + q$: graf $y = a^x$, premaknjen za $p$ po osi $x$ in za $q$ po osi $y$; asimptota $y = q$, zaloga vrednosti $(q, \infty)$.« -/
theorem primer4_formula (a p q : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) :
    graf (fun x => a ^ (x - p) + q) = premik p q '' graf (fun x => a ^ x) ∧ Asimptota (fun x => a ^ (x - p) + q) q ∧
    Set.range (fun x : ℝ => a ^ (x - p) + q) = Set.Ioi q := by
  have r := asim a p q 1 ha ha1 one_ne_zero; simp only [one_mul] at r; exact ⟨slika_premik _ p q, r, (premiki a p q 1 ha ha1 one_pos).1⟩
example := primer4_formula 2 (-1) (-4) (by norm_num) (by norm_num)
/-- Primer 4, korak 1: premik za 1 v levo (p = −1) in 4 navzdol (q = −4).
trditev: MAT-SS-2/eksponentna-funkcija#primer4-premik
besedilo: »Zapis $2^{x+1} = 2^{x-(-1)}$ pomeni premik grafa $y = 2^x$ za $1$ v **levo**, člen $-4$ pa premik za $4$ **navzdol**.« -/
theorem primer4_premik : (∀ x : ℝ, (2 : ℝ) ^ (x + 1) = 2 ^ (x - -1)) ∧
    graf (fun x => (2 : ℝ) ^ (x + 1) - 4) = premik (-1) (-4) '' graf (fun x => (2 : ℝ) ^ x) := by
  have h := (primer4_formula 2 (-1) (-4) (by norm_num) (by norm_num)).1; simp only [sub_neg_eq_add, ← sub_eq_add_neg] at h
  exact ⟨fun x => by rw [sub_neg_eq_add], h⟩
/-- Primer 4, korak 2: potenca z osnovo 2 je določena za vsak realen eksponent, zato je g(x) določen za vsak x.
trditev: MAT-SS-2/eksponentna-funkcija#primer4-obmocje
besedilo: »$D_g = \mathbb{R}$, ker potenco $2^{x+1}$ izračunamo za vsak $x$.« -/
theorem primer4_obmocje : Potenca 2 (fun x => (2 : ℝ) ^ x) ∧ ∀ x : ℝ, 0 < (2 : ℝ) ^ (x + 1) :=
  ⟨potenca_obstaja 2 (by norm_num), fun x => Real.rpow_pos_of_pos (by norm_num) _⟩
/-- Primer 4, korak 3: g(x) > −4, zaloga (−4, ∞), asimptota y = −4.
trditev: MAT-SS-2/eksponentna-funkcija#primer4-zaloga
besedilo: »Ker je $2^{x+1} > 0$, je $g(x) > -4$. Zato je $Z_g = (-4, \infty)$, asimptota pa $y = -4$.« -/
theorem primer4_zaloga : (∀ x : ℝ, 0 < (2 : ℝ) ^ (x + 1) ∧ (2 : ℝ) ^ (x + 1) - 4 > -4) ∧
    Set.range (fun x : ℝ => (2 : ℝ) ^ (x + 1) - 4) = Set.Ioi (-4) ∧ Asimptota (fun x => (2 : ℝ) ^ (x + 1) - 4) (-4) := by
  have h := (primer4_formula 2 (-1) (-4) (by norm_num) (by norm_num)).2; simp only [sub_neg_eq_add, ← sub_eq_add_neg] at h
  exact ⟨fun x => ⟨primer4_obmocje.2 x, by linarith [primer4_obmocje.2 x]⟩, h.2, h.1⟩
/-- Primer 4, korak 4: točka (0, −2).
trditev: MAT-SS-2/eksponentna-funkcija#primer4-os-y
besedilo: »Presečišče z osjo $y$: $g(0) = 2^1 - 4 = -2$, torej točka $(0, -2)$.« -/
theorem primer4_os_y : (2 : ℝ) ^ ((0 : ℝ) + 1) - 4 = 2 ^ 1 - 4 ∧ (2 : ℝ) ^ 1 - 4 = -2 ∧ ∀ y, (0,
    y) ∈ graf (fun x => (2 : ℝ) ^ (x + 1) - 4) ↔ y = -2 := by
  refine ⟨by norm_num, by norm_num, fun y => ?_⟩; change y = (2 : ℝ) ^ ((0 : ℝ) + 1) - 4 ↔ y = -2; norm_num

/-- Primer 4: g(x) = 2^(x+1) − 4 = 2^(x−(−1)) − 4; D = ℝ, Z = (−4, ∞), g(0) = 2¹ − 4 = −2; g(1) = 2² − 4 = 0 je edina ničla; g(x) < 0 ⟺
x < 1; g(−1) = 2⁰ − 4 = −3, g(2) = 2³ − 4 = 4.
trditev: MAT-SS-2/eksponentna-funkcija#primer4
besedilo: »$g(1) = 2^2 - 4 = 0$, zato je $x = 1$ ničla. Osnova $2 > 1$, zato je $g$ strogo naraščajoča in vrednost $0$ doseže le enkrat: druge ničle ni. Levo od ničle so vrednosti manjše, $g(-1) = 2^0 - 4 = -3 < 0$, desno večje, $g(2) = 2^3 - 4 = 4 > 0$. Odgovor: edina ničla je $x = 1$, $g(x) < 0$ za $x \in (-\infty, 1)$.« -/
theorem primer4 : (∀ x : ℝ, (2 : ℝ) ^ (x + 1) - 4 = (2 : ℝ) ^ (x - (-1)) - 4) ∧
    Set.range (fun x : ℝ => (2 : ℝ) ^ (x + 1) - 4) = Set.Ioi (-4) ∧ (2 : ℝ) ^ ((0 : ℝ) + 1) - 4 = -2 ∧ (2 : ℝ) ^ ((1 : ℝ) + 1) - 4 = 0 ∧
    (∀ x : ℝ, (2 : ℝ) ^ (x + 1) - 4 = 0 ↔ x = 1) ∧ (∀ x : ℝ, (2 : ℝ) ^ (x + 1) - 4 < 0 ↔ x < 1) ∧ (2 : ℝ) ^ ((-1 : ℝ) + 1) - 4 = -3 ∧
    (2 : ℝ) ^ ((2 : ℝ) + 1) - 4 = 4 := by
  have h4 : (4 : ℝ) = (2 : ℝ) ^ (2 : ℝ) := by norm_num
  refine ⟨fun x => by rw [sub_neg_eq_add], ?_, by norm_num, by norm_num, fun x => ?_, fun x => ?_, by norm_num, by norm_num⟩
  · have h := (premiki 2 (-1) (-4) 1 (by norm_num) (by norm_num) (by norm_num)).1
    simpa [sub_neg_eq_add, ← sub_eq_add_neg] using h
  · rw [sub_eq_zero, h4, injektivna 2 (by norm_num) (by norm_num)]; constructor <;> intro h <;> linarith
  · rw [sub_neg, h4, Real.rpow_lt_rpow_left_iff (by norm_num)]; constructor <;> intro h <;> linarith

/-! ## Pogoste napake -/

/-- Pogoste napake: 2³ = 8, 3² = 9, 2¹⁰ = 1024, 10² = 100; 2^(−3) = 1/8 ≠ −8; 2^(x−3) = 1 natanko pri x = 3; 0,5³ = 0,125 < 0,5² = 0,25;
8·0,5ˣ je padajoča.
trditev: MAT-SS-2/eksponentna-funkcija#napake
besedilo: »**Zamenjava $2^x$ z $x^2$ ali z enakomerno rastjo.** Pri $x = 3$ je $2^3 = 8$ in $3^2 = 9$, pri $x = 10$ pa $2^{10} = 1024$ in $10^2 = 100$. Spremenljivka je v eksponentu, ne v osnovi. Tudi Nikina prva zamisel je taka napaka: korak $x$ za $1$ vrednost **pomnoži** z $a$, ne prišteje stalnega števila. - **Negativni eksponent da negativno vrednost.** $2^{-3} = -8$ ni res. Negativni eksponent pomeni obratno vrednost: $2^{-3} = \dfrac{1}{8}$. Vrednosti $a^x$ so **vedno pozitivne**, zato graf ne seka osi $x$. - **Smer premika.** Graf $y = 2^{x-3}$ ni premaknjen v levo, ampak za $3$ v **desno**. Vrednost $1$ ima $2^{x-3}$ šele pri $x = 3$. - **Napačna smer pri osnovi, manjši od $1$.** Pri $0 < a < 1$ funkcija pada, zato večji eksponent da manjšo vrednost: $0{,}5^3 = 0{,}125 < 0{,}5^2 = 0{,}25$. O smeri odloča le osnova, ne faktor pred potenco: $8 \cdot 0{,}5^x$ pada, čeprav je $8 > 1$.« -/
theorem napake : (2 : ℝ) ^ (3 : ℝ) = 8 ∧ (3 : ℝ) ^ 2 = 9 ∧ (2 : ℝ) ^ (10 : ℝ) = 1024 ∧ (10 : ℝ) ^ 2 = 100 ∧ (2 : ℝ) ^ (-3 : ℝ) = 1 / 8 ∧
    (1 / 8 : ℝ) ≠ -8 ∧ (∀ x : ℝ, (2 : ℝ) ^ (x - 3) = 1 ↔ x = 3) ∧ (0.5 : ℝ) ^ (3 : ℝ) = 0.125 ∧ (0.5 : ℝ) ^ (2 : ℝ) = 0.25 ∧
    (0.125 : ℝ) < 0.25 ∧ StrictAnti (fun x : ℝ => 8 * (0.5 : ℝ) ^ x) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num [Real.rpow_neg], by norm_num, fun x => ?_, by norm_num,
    by norm_num, by norm_num, fun x y h => ?_⟩
  · rw [show (1 : ℝ) = (2 : ℝ) ^ (0 : ℝ) by norm_num, injektivna 2 (by norm_num) (by norm_num)]; constructor <;> intro h <;> linarith
  · have := pada 0.5 (by norm_num) (by norm_num) h; show 8 * (0.5 : ℝ) ^ y < 8 * (0.5 : ℝ) ^ x; linarith

/-- Pogoste napake 1: 2³ = 8 in 3² = 9, 2¹⁰ = 1024 in 10² = 100; korak za 1 vrednost pomnoži z a, prirastek ni stalen (2² − 2¹ ≠ 2¹ − 2⁰).
trditev: MAT-SS-2/eksponentna-funkcija#napaka-kvadrat
besedilo: »**Zamenjava $2^x$ z $x^2$ ali z enakomerno rastjo.** Pri $x = 3$ je $2^3 = 8$ in $3^2 = 9$, pri $x = 10$ pa $2^{10} = 1024$ in $10^2 = 100$. Spremenljivka je v eksponentu, ne v osnovi. Tudi Nikina prva zamisel je taka napaka: korak $x$ za $1$ vrednost **pomnoži** z $a$, ne prišteje stalnega števila.« -/
theorem napaka_kvadrat : ((2 : ℝ) ^ (3 : ℝ) = 8 ∧ (3 : ℝ) ^ 2 = 9 ∧ (2 : ℝ) ^ (10 : ℝ) = 1024 ∧ (10 : ℝ) ^ 2 = 100) ∧ (∀ a x : ℝ,
    0 < a → a ^ (x + 1) = a ^ x * a) ∧ (2 : ℝ) ^ (2 : ℝ) - 2 ^ (1 : ℝ) ≠ 2 ^ (1 : ℝ) - 2 ^ (0 : ℝ) :=
  ⟨by norm_num, fun a x ha => (korak a x ha).1, by norm_num⟩
example := (napaka_kvadrat.2.1) 2 1 (by norm_num)
/-- Pogoste napake 2: 2^(−3) = 1/8, ne −8; vrednosti aˣ so pozitivne, graf ne seka osi x.
trditev: MAT-SS-2/eksponentna-funkcija#napaka-negativni
besedilo: »**Negativni eksponent da negativno vrednost.** $2^{-3} = -8$ ni res. Negativni eksponent pomeni obratno vrednost: $2^{-3} = \dfrac{1}{8}$. Vrednosti $a^x$ so **vedno pozitivne**, zato graf ne seka osi $x$.« -/
theorem napaka_negativni (a : ℝ) (ha : 0 < a) : (2 : ℝ) ^ (-3 : ℝ) ≠ -8 ∧ (2 : ℝ) ^ (-3 : ℝ) = 1 / 8 ∧ (∀ x : ℝ, 0 < a ^ x) ∧
    graf (fun x => a ^ x) ∩ {t | t.2 = 0} = ∅ := by
  have e : (2 : ℝ) ^ (-3 : ℝ) = 1 / 8 := napake.2.2.2.2.1
  refine ⟨by rw [e]; norm_num, e, Real.rpow_pos_of_pos ha, Set.eq_empty_of_forall_notMem ?_⟩; rintro ⟨x, y⟩ ⟨h1, h2⟩
  have h1' : y = a ^ x := h1; have h2' : y = 0 := h2; linarith [Real.rpow_pos_of_pos ha x]
example := napaka_negativni 2 (by norm_num)
/-- Pogoste napake 3: graf 2^(x − 3) je premaknjen za 3 v desno (ne v levo); vrednost 1 ima šele pri x = 3.
trditev: MAT-SS-2/eksponentna-funkcija#napaka-premik
besedilo: »**Smer premika.** Graf $y = 2^{x-3}$ ni premaknjen v levo, ampak za $3$ v **desno**. Vrednost $1$ ima $2^{x-3}$ šele pri $x = 3$.« -/
theorem napaka_premik : graf (fun x => (2 : ℝ) ^ (x - 3)) = premik 3 0 '' graf (fun x => (2 : ℝ) ^ x) ∧
    graf (fun x => (2 : ℝ) ^ (x - 3)) ≠ premik (-3) 0 '' graf (fun x => (2 : ℝ) ^ x) ∧ ∀ x : ℝ, (2 : ℝ) ^ (x - 3) = 1 ↔ x = 3 := by
  refine ⟨(premik_p 2 3 (by norm_num) (by norm_num)).1, fun h => ?_, napake.2.2.2.2.2.2.1⟩
  rw [← (premik_p 2 (-3) (by norm_num) (by norm_num)).1] at h
  have k : ((3 : ℝ), (1 : ℝ)) ∈ graf (fun x => (2 : ℝ) ^ (x - 3)) := by change (1 : ℝ) = 2 ^ ((3 : ℝ) - 3); norm_num
  rw [h] at k; have k' : (1 : ℝ) = 2 ^ ((3 : ℝ) - -3) := k; norm_num at k'
/-- Pogoste napake 4: pri 0 < a < 1 aˣ pada (večji eksponent, manjša vrednost); 0,5³ = 0,125 < 0,5² = 0,25; 8·0,5ˣ pada, čeprav je 8 > 1
(splošno c·aˣ s c > 0).
trditev: MAT-SS-2/eksponentna-funkcija#napaka-smer
besedilo: »**Napačna smer pri osnovi, manjši od $1$.** Pri $0 < a < 1$ funkcija pada, zato večji eksponent da manjšo vrednost: $0{,}5^3 = 0{,}125 < 0{,}5^2 = 0{,}25$. O smeri odloča le osnova, ne faktor pred potenco: $8 \cdot 0{,}5^x$ pada, čeprav je $8 > 1$.« -/
theorem napaka_smer (a c : ℝ) (ha : 0 < a) (ha1 : a < 1) (hc : 0 < c) : (∀ u v : ℝ, u < v → a ^ v < a ^ u) ∧
    ((0.5 : ℝ) ^ (3 : ℝ) = 0.125 ∧ (0.125 : ℝ) < 0.5 ^ (2 : ℝ) ∧ (0.5 : ℝ) ^ (2 : ℝ) = 0.25) ∧ StrictAnti (fun x : ℝ => c * a ^ x) ∧
    StrictAnti (fun x : ℝ => 8 * (0.5 : ℝ) ^ x) ∧ (8 : ℝ) > 1 :=
  ⟨fun _ _ h => pada a ha ha1 h, by norm_num, fun _ _ h => mul_lt_mul_of_pos_left (pada a ha ha1 h) hc, napake.2.2.2.2.2.2.2.2.2.2,
    by norm_num⟩
example := ((napaka_smer 0.5 8 (by norm_num) (by norm_num) (by norm_num)).1) 2 3 (by norm_num)

/-! ## Povzetek in Ponovitev -/

/-- Povzetek: aˣ je določena za vsak realen x (D = ℝ), zaloga je (0, ∞), ničel ni.
trditev: MAT-SS-2/eksponentna-funkcija#povzetek-zaloga
besedilo: »$D_f = \mathbb{R}$, $Z_f = (0, \infty)$; ničel ni.« -/
theorem povzetek_zaloga (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Potenca a (fun x => a ^ x) ∧ Set.range (fun x : ℝ => a ^ x) = Set.Ioi 0 ∧
    ¬ ∃ x : ℝ, a ^ x = 0 :=
  ⟨potenca_obstaja a ha, zaloga a ha ha1, fun ⟨x, h⟩ => (lastnosti a ha ha1).2.2.1 x h⟩
example := povzetek_zaloga 2 (by norm_num) (by norm_num)
/-- Povzetek: os x (y = 0) je vodoravna asimptota.
trditev: MAT-SS-2/eksponentna-funkcija#povzetek-asimptota
besedilo: »**Vodoravna asimptota** je os $x$ ($y = 0$).« -/
theorem povzetek_asimptota (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Asimptota (fun x => a ^ x) 0 := (asim0 a 0 ha ha1).1
example := povzetek_asimptota 2 (by norm_num) (by norm_num)
/-- Povzetek: (1/a)ˣ = a^(−x), graf je zrcalna slika čez os y.
trditev: MAT-SS-2/eksponentna-funkcija#povzetek-zrcalo
besedilo: »Graf $y = \left(\frac{1}{a}\right)^x = a^{-x}$ je zrcalna slika grafa $y = a^x$ čez os $y$.« -/
theorem povzetek_zrcalo (a : ℝ) (ha : 0 < a) : (∀ x : ℝ, (1 / a) ^ x = a ^ (-x)) ∧
    graf (fun x => (1 / a) ^ x) = zrcaliY '' graf (fun x => a ^ x) := slika_zrcalo a ha
example := povzetek_zrcalo 2 (by norm_num)
/-- Povzetek: premik za (p, q) in asimptota y = q.
trditev: MAT-SS-2/eksponentna-funkcija#povzetek-premik
besedilo: »**Premik**: $y = a^{x - p} + q$ je premik za $p$ po osi $x$ in za $q$ po osi $y$; asimptota je $y = q$.« -/
theorem povzetek_premik (a p q : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) :
    graf (fun x => a ^ (x - p) + q) = (fun t : ℝ × ℝ => (t.1 + p, t.2 + q)) '' graf (fun x => a ^ x) ∧
    Asimptota (fun x => a ^ (x - p) + q) q := ⟨(primer4_formula a p q ha ha1).1, (primer4_formula a p q ha ha1).2.1⟩
example := povzetek_premik 2 3 1 (by norm_num) (by norm_num)
/-- Povzetek: razteg za c > 0 v smeri osi y; graf gre skozi (0, c).
trditev: MAT-SS-2/eksponentna-funkcija#povzetek-razteg
besedilo: »**Razteg**: $y = c \cdot a^x$, $c > 0$, je razteg v smeri osi $y$; graf gre skozi $(0, c)$.« -/
theorem povzetek_razteg (a c : ℝ) (_hc : 0 < c) : graf (fun x => c * a ^ x) = raztegY c '' graf (fun x => a ^ x) ∧ (0,
    c) ∈ graf (fun x => c * a ^ x) :=
  ⟨slika_razteg _ c, by change c = c * a ^ (0 : ℝ); rw [Real.rpow_zero, mul_one]⟩
example := povzetek_razteg 2 3 (by norm_num)
/-- Ponovitev: za a > 0, a ≠ 1 je D = ℝ in Z = (0, ∞): enačba aˣ = y ima (natanko eno) rešitev natanko za y > 0.
trditev: MAT-SS-2/eksponentna-funkcija#ponovitev-zaloga
besedilo: »$f(x) = a^x$, $a > 0$, $a \ne 1$; $D_f = \mathbb{R}$, $Z_f = (0, \infty)$ (na pamet)« -/
theorem ponovitev_zaloga (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Potenca a (fun x => a ^ x) ∧ ∀ y : ℝ, (∃! x : ℝ,
    a ^ x = y) ↔ y ∈ Set.Ioi 0 := by
  refine ⟨potenca_obstaja a ha, fun y => ⟨?_, fun hy => ?_⟩⟩
  · rintro ⟨x, rfl, -⟩; exact Real.rpow_pos_of_pos ha x
  · exact ⟨Real.logb a y, Real.rpow_logb ha ha1 hy, fun z hz => by rw [← hz, Real.logb_rpow ha ha1]⟩
example := ponovitev_zaloga 2 (by norm_num) (by norm_num)
/-- Ponovitev: a > 1 narašča, 0 < a < 1 pada; za a > 0 velja tudi obratno.
trditev: MAT-SS-2/eksponentna-funkcija#ponovitev-monotona
besedilo: »$a > 1$ narašča, $0 < a < 1$ pada (na pamet)« -/
theorem ponovitev_monotona (a : ℝ) (ha : 0 < a) : (StrictMono (fun x : ℝ => a ^ x) ↔ 1 < a) ∧
    (StrictAnti (fun x : ℝ => a ^ x) ↔ a < 1) := by
  have h1 : (fun x : ℝ => a ^ x) 1 = a := Real.rpow_one a; have h0 : (fun x : ℝ => a ^ x) 0 = 1 := Real.rpow_zero a
  refine ⟨⟨fun h => ?_, narasca a⟩, ⟨fun h => ?_, pada a ha⟩⟩
  · have := h (show (0 : ℝ) < 1 by norm_num); rwa [h1, h0] at this
  · have := h (show (0 : ℝ) < 1 by norm_num); rwa [h1, h0] at this
example := ponovitev_monotona 2 (by norm_num)
/-- Ponovitev: a^(−x) = (1/a)ˣ in a^(−3) = 1/a³ za a > 0.
trditev: MAT-SS-2/eksponentna-funkcija#ponovitev-obratna
besedilo: »$a^{-x} = \left(\frac{1}{a}\right)^x$, $a^{-3} = \dfrac{1}{a^3}$ (na pamet)« -/
theorem ponovitev_obratna (a x : ℝ) (ha : 0 < a) : a ^ (-x) = (1 / a) ^ x ∧ a ^ (-3 : ℝ) = 1 / a ^ 3 :=
  ⟨(zrcaljenje a x ha).symm, by have h := (primer1_formula a ha).1 3; norm_num at h ⊢⟩
example := ponovitev_obratna 2 1 (by norm_num)
/-- Ponovitev: asimptota y = q.
trditev: MAT-SS-2/eksponentna-funkcija#ponovitev-asimptota
besedilo: »$y = a^{x - p} + q$: asimptota $y = q$ (na pamet)« -/
theorem ponovitev_asimptota (a p q : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Asimptota (fun x => a ^ (x - p) + q) q :=
  (primer4_formula a p q ha ha1).2.1
example := ponovitev_asimptota 2 1 (-3) (by norm_num) (by norm_num)
/-- Ponovitev: c·aˣ gre skozi (0, c); os y seka le tam.
trditev: MAT-SS-2/eksponentna-funkcija#ponovitev-razteg
besedilo: »$y = c \cdot a^x$, $c > 0$, gre skozi $(0, c)$ (na pamet)« -/
theorem ponovitev_razteg (a c y : ℝ) (_hc : 0 < c) : (0, y) ∈ graf (fun x => c * a ^ x) ↔ y = c := by
  change y = c * a ^ (0 : ℝ) ↔ y = c; rw [Real.rpow_zero, mul_one]
example := ponovitev_razteg 2 3 3 (by norm_num)
/-- Ponovitev, postopek 4: asimptota y = q in zaloga (q, ∞) za y = a^(x − p) + q.
trditev: MAT-SS-2/eksponentna-funkcija#ponovitev-korak4
besedilo: »Zapiši asimptoto $y = q$ in zalogo vrednosti $(q, \infty)$.« -/
theorem ponovitev_korak4 (a p q : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : Asimptota (fun x => a ^ (x - p) + q) q ∧
    Set.range (fun x : ℝ => a ^ (x - p) + q) = Set.Ioi q := (primer4_formula a p q ha ha1).2
example := ponovitev_korak4 2 1 (-3) (by norm_num) (by norm_num)
/-- Ponovitev, postopek 5: presečišče z osjo y (x = 0) je točka (0, f(0)); za f(x) = a^(x − p) + q je to (0, a^(−p) + q).
trditev: MAT-SS-2/eksponentna-funkcija#ponovitev-korak5
besedilo: »Izračunaj presečišče z osjo $y$: vstavi $x = 0$.« -/
theorem ponovitev_korak5 (f : ℝ → ℝ) (a p q : ℝ) : graf f ∩ {t | t.1 = 0} = {(0, f 0)} ∧
    graf (fun x => a ^ (x - p) + q) ∩ {t | t.1 = 0} = {(0, a ^ (-p) + q)} := by
  have k : ∀ g : ℝ → ℝ, graf g ∩ {t | t.1 = 0} = {(0, g 0)} := fun g => by
    ext ⟨x, y⟩; constructor
    · rintro ⟨h1, h2⟩; have h2' : x = 0 := h2; subst h2'; have h1' : y = g 0 := h1; rw [h1']; rfl
    · intro h; obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; exact ⟨rfl, rfl⟩
  exact ⟨k f, by rw [k, zero_sub]⟩
/-- Ponovitev, Pazi na: a^(−x) = 1/aˣ > 0, npr. 2^(−3) = 1/8.
trditev: MAT-SS-2/eksponentna-funkcija#pazi-negativni
besedilo: »Negativni eksponent pomeni obratno vrednost, ne negativne: $2^{-3} = \dfrac{1}{8}$.« -/
theorem pazi_negativni : (∀ a x : ℝ, 0 < a → a ^ (-x) = 1 / a ^ x ∧ 0 < a ^ (-x)) ∧ (2 : ℝ) ^ (-3 : ℝ) = 1 / 8 :=
  ⟨fun a x ha => ⟨by rw [Real.rpow_neg ha.le, one_div], Real.rpow_pos_of_pos ha _⟩, napake.2.2.2.2.1⟩
example := (pazi_negativni.1) 2 3 (by norm_num)
/-- Ponovitev, Pazi na: točka (0, 1) grafa 2ˣ gre v (3, 1), graf 2^(x − 3) je premik za 3 v desno, ne v levo.
trditev: MAT-SS-2/eksponentna-funkcija#pazi-premik
besedilo: »$y = 2^{x-3}$ je premaknjen za $3$ v desno, ne v levo.« -/
theorem pazi_premik : graf (fun x => (2 : ℝ) ^ (x - 3)) = premik 3 0 '' graf (fun x => (2 : ℝ) ^ x) ∧ premik 3 0 (0, 1) = (3, 1) ∧
    graf (fun x => (2 : ℝ) ^ (x - 3)) ≠ premik (-3) 0 '' graf (fun x => (2 : ℝ) ^ x) :=
  ⟨napaka_premik.1, by norm_num [premik], napaka_premik.2.1⟩

/-! ## Za maturo -/

/-- Za maturo, naloga 1: za c > 0, a > 0 iz c·a^(−1) = 12 in c·a = 3 sledi a² = (c·a)/(c·a^(−1)) = 3/12 = 1/4; rešitev je natanko a =
1/2, c = 6 (preizkus 6·(1/2)^(−1) = 12).
trditev: MAT-SS-2/eksponentna-funkcija#matura1
besedilo: »Iz točk dobimo $c \cdot a^{-1} = 12$ in $c \cdot a = 3$. Drugo enačbo delimo s prvo: $\dfrac{c \cdot a}{c \cdot a^{-1}} = a^2 = \dfrac{3}{12} = \dfrac{1}{4}$. 2. Ker je $a > 0$, je $a = \dfrac{1}{2}$. Iz $c \cdot \dfrac{1}{2} = 3$ sledi $c = 6$. Preizkus: $6 \cdot \left(\dfrac{1}{2}\right)^{-1} = 6 \cdot 2 = 12$.« -/
theorem matura1 (a c : ℝ) (ha : 0 < a) (hc : 0 < c) : (c * a ^ (-1 : ℝ) = 12 ∧ c * a = 3) ↔ (a = 1 / 2 ∧ c = 6) := by
  rw [Real.rpow_neg_one]; constructor
  · rintro ⟨h1, h2⟩; have hk : (c * a) / (c * a⁻¹) = a ^ 2 := by field_simp
    have hsq : a ^ 2 = 3 / 12 := by rw [← hk, h1, h2]
    have hsq' : (a - 1 / 2) * (a + 1 / 2) = 0 := by nlinarith
    rcases mul_eq_zero.mp hsq' with h | h
    · have ha2 : a = 1 / 2 := by linarith
      refine ⟨ha2, ?_⟩; rw [ha2] at h2; linarith
    · linarith
  · rintro ⟨rfl, rfl⟩; norm_num
example := have w : (0 : ℝ) < 1 / 2 ∧ (0 : ℝ) < 6 := (by norm_num); matura1 (ha := w.1) (hc := w.2)
/-- Za maturo, naloga 1 in RAČUN: 3/12 = 1/4, 3/(1/2) = 6, 6·(1/2)^(−1) = 12; f(x) = 6·(1/2)ˣ pada.
trditev: MAT-SS-2/eksponentna-funkcija#matura1-racun
besedilo: »Odgovor: $a = \dfrac{1}{2}$, $c = 6$, torej $f(x) = 6 \cdot \left(\dfrac{1}{2}\right)^x$; funkcija je padajoča.« -/
theorem matura1_racun : (3 : ℝ) / 12 = 1 / 4 ∧ (3 : ℝ) / (1 / 2) = 6 ∧ 6 * (1 / 2 : ℝ) ^ (-1 : ℝ) = 12 ∧
    StrictAnti (fun x : ℝ => 6 * (1 / 2 : ℝ) ^ x) := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun x y h => ?_⟩; have := pada (1 / 2) (by norm_num) (by norm_num) h
  show 6 * (1 / 2 : ℝ) ^ y < 6 * (1 / 2 : ℝ) ^ x; linarith
/-- Za maturo, naloga 2 a), b), d) in RAČUN: faktor 1 − 0,15 = 0,85; m(3) = 400·0,85³ = 400·0,614125 = 245,65 ≈ 246; m(4) ≈ 208,80, m(5)
≈ 177,48; 0,85² = 0,7225, 1 − 0,7225 = 0,2775 (27,75 % < 30 %).
trditev: MAT-SS-2/eksponentna-funkcija#matura2
besedilo: »V vsaki uri ostane $100\,\% - 15\,\% = 85\,\%$ količine, zato se količina vsako uro pomnoži z $0{,}85$. 2. a) Predpis je $m(t) = 400 \cdot 0{,}85^t$. 3. b) $m(3) = 400 \cdot 0{,}85^3 = 400 \cdot 0{,}614125 = 245{,}65$, zaokroženo $246\,\mathrm{mg}$. 4. c) Osnova $0{,}85$ je med $0$ in $1$, zato $m$ strogo pada. Izračunamo zaporedne vrednosti: $m(4) = 400 \cdot 0{,}85^4 \approx 208{,}80\,\mathrm{mg}$ in $m(5) = 400 \cdot 0{,}85^5 \approx 177{,}48\,\mathrm{mg}$. 5. c) Ker $m$ pada, je do četrte ure količina vedno vsaj $208{,}80\,\mathrm{mg}$, po peti uri pa manjša od $200\,\mathrm{mg}$. 6. d) V dveh urah se količina pomnoži z $0{,}85^2 = 0{,}7225$, ostane torej $72{,}25\,\%$ začetne količine. 7. d) Zmanjšanje je $100\,\% - 72{,}25\,\% = 27{,}75\,\%$, kar je manj kot $2 \cdot 15\,\% = 30\,\%$, ker druga ura vzame $15\,\%$ že manjše količine.« -/
theorem matura2 : (1 : ℝ) - 0.15 = 0.85 ∧ (0.85 : ℝ) ^ (3 : ℝ) = 0.614125 ∧ (400 : ℝ) * 0.614125 = 245.65 ∧ ((245.5 : ℝ) < 245.65 ∧
    (245.65 : ℝ) < 246.5) ∧ ((208.795 : ℝ) < 400 * (0.85 : ℝ) ^ (4 : ℝ) ∧
    400 * (0.85 : ℝ) ^ (4 : ℝ) < 208.805) ∧ ((177.475 : ℝ) < 400 * (0.85 : ℝ) ^ (5 : ℝ) ∧
    400 * (0.85 : ℝ) ^ (5 : ℝ) < 177.485) ∧ (0.85 : ℝ) ^ (2 : ℝ) = 0.7225 ∧ (1 : ℝ) - 0.85 ^ 2 = 0.2775 ∧ (27.75 : ℝ) < 2 * 15 := by
  norm_num
/-- Za maturo, naloga 2 c): m strogo pada; v celih urah je 400·0,85ⁿ < 200 natanko za n ≥ 5 (do četrte ure je vsaj 400·0,85⁴ ≈ 208,8).
trditev: MAT-SS-2/eksponentna-funkcija#matura2c
besedilo: »Osnova $0{,}85$ je med $0$ in $1$, zato $m$ strogo pada. Izračunamo zaporedne vrednosti: $m(4) = 400 \cdot 0{,}85^4 \approx 208{,}80\,\mathrm{mg}$ in $m(5) = 400 \cdot 0{,}85^5 \approx 177{,}48\,\mathrm{mg}$. 5. c) Ker $m$ pada, je do četrte ure količina vedno vsaj $208{,}80\,\mathrm{mg}$, po peti uri pa manjša od $200\,\mathrm{mg}$.« -/
theorem matura2c : StrictAnti (fun t : ℝ => 400 * (0.85 : ℝ) ^ t) ∧ ∀ n : ℕ, (400 : ℝ) * 0.85 ^ n < 200 ↔ 5 ≤ n := by
  refine ⟨fun x y h => ?_, fun n => ?_⟩
  · have := pada 0.85 (by norm_num) (by norm_num) h; show 400 * (0.85 : ℝ) ^ y < 400 * (0.85 : ℝ) ^ x; linarith
  · have h4 : (0.85 : ℝ) ^ 4 = 0.52200625 := by norm_num
    have h5 : (0.85 : ℝ) ^ 5 = 0.4437053125 := by norm_num
    constructor
    · intro h
      by_contra hn
      have : (0.85 : ℝ) ^ 4 ≤ 0.85 ^ n := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega); linarith
    · intro hn; have : (0.85 : ℝ) ^ n ≤ 0.85 ^ 5 := pow_le_pow_of_le_one (by norm_num) (by norm_num) hn; linarith
/-- Za maturo 1, korak 1: točki (−1, 12) in (1, 3) dasta enačbi; količnik enačb je a² = 3/12 = 1/4.
trditev: MAT-SS-2/eksponentna-funkcija#matura1-delimo
besedilo: »Iz točk dobimo $c \cdot a^{-1} = 12$ in $c \cdot a = 3$. Drugo enačbo delimo s prvo: $\dfrac{c \cdot a}{c \cdot a^{-1}} = a^2 = \dfrac{3}{12} = \dfrac{1}{4}$.« -/
theorem matura1_delimo (a c : ℝ) (ha : 0 < a) (hc : 0 < c) (hA : (-1, 12) ∈ graf (fun x => c * a ^ x))
    (hB : (1, 3) ∈ graf (fun x => c * a ^ x)) : c * a ^ (-1 : ℝ) = 12 ∧ c * a = 3 ∧ c * a / (c * a ^ (-1 : ℝ)) = a ^ 2 ∧
    a ^ 2 = 3 / 12 ∧ (3 : ℝ) / 12 = 1 / 4 := by
  have h1 : c * a ^ (-1 : ℝ) = 12 := Eq.symm hA
  have h2 : c * a = 3 := by have h : (3 : ℝ) = c * a ^ (1 : ℝ) := hB; rw [Real.rpow_one] at h; exact h.symm
  have h3 : c * a / (c * a ^ (-1 : ℝ)) = a ^ 2 := by rw [Real.rpow_neg_one]; field_simp
  exact ⟨h1, h2, h3, by rw [← h3, h1, h2], by norm_num⟩
example := matura1_delimo (1 / 2) 6 (by norm_num) (by norm_num) (by change (12 : ℝ) = 6 * (1 / 2) ^ (-1 : ℝ); norm_num)
  (by change (3 : ℝ) = 6 * (1 / 2) ^ (1 : ℝ); norm_num)
/-- Za maturo 1, korak 2: a² = 1/4 in a > 0 ⇔ a = 1/2; c·1/2 = 3 ⇔ c = 6; preizkus.
trditev: MAT-SS-2/eksponentna-funkcija#matura1-resitev
besedilo: »Ker je $a > 0$, je $a = \dfrac{1}{2}$. Iz $c \cdot \dfrac{1}{2} = 3$ sledi $c = 6$. Preizkus: $6 \cdot \left(\dfrac{1}{2}\right)^{-1} = 6 \cdot 2 = 12$.« -/
theorem matura1_resitev (a c : ℝ) : (a ^ 2 = 1 / 4 ∧ 0 < a ↔ a = 1 / 2) ∧ (c * (1 / 2) = 3 ↔ c = 6) ∧
    (6 : ℝ) * (1 / 2) ^ (-1 : ℝ) = 6 * 2 ∧ (6 : ℝ) * 2 = 12 := by
  refine ⟨⟨fun h => ?_, fun h => by rw [h]; norm_num⟩, by constructor <;> intro h <;> linarith, by norm_num, by norm_num⟩
  nlinarith [h.1, h.2, mul_pos h.2 h.2]
/-- Za maturo 1, korak 3: osnova med 0 in 1 in pozitiven faktor: 6·(1/2)ˣ strogo pada.
trditev: MAT-SS-2/eksponentna-funkcija#matura1-pada
besedilo: »Osnova $a = \dfrac{1}{2}$ leži med $0$ in $1$, faktor $c = 6$ pa je pozitiven, zato je $f$ strogo padajoča.« -/
theorem matura1_pada : ((0 : ℝ) < 1 / 2 ∧ (1 / 2 : ℝ) < 1) ∧ (0 : ℝ) < 6 ∧ StrictAnti (fun x : ℝ => 6 * (1 / 2 : ℝ) ^ x) :=
  ⟨by norm_num, by norm_num, matura1_racun.2.2.2⟩
/-- Za maturo 2 a), korak 1: 100 − 15 = 85; od vsake količine k ostane k − 0,15k = 0,85k.
trditev: MAT-SS-2/eksponentna-funkcija#matura2-faktor
besedilo: »a) V vsaki uri ostane $100\,\% - 15\,\% = 85\,\%$ količine, zato se količina vsako uro pomnoži z $0{,}85$.« -/
theorem matura2_faktor (k : ℝ) : (100 : ℝ) - 15 = 85 ∧ k - 15 / 100 * k = 85 / 100 * k ∧ 85 / 100 * k = 0.85 * k :=
  ⟨by norm_num, by ring, by ring⟩
/-- Za maturo 2 a), korak 2: če je na začetku 400 mg in telo vsako uro izloči 15 % količine z začetka ure, je po n urah 400·0,85ⁿ
(predpis m(t) = 400·0,85ᵗ).
trditev: MAT-SS-2/eksponentna-funkcija#matura2-predpis
besedilo: »a) Predpis je $m(t) = 400 \cdot 0{,}85^t$.« -/
theorem matura2_predpis (m : ℕ → ℝ) (h0 : m 0 = 400) (h : ∀ n, m (n + 1) = m n - 0.15 * m n) (n : ℕ) :
    m n = 400 * (0.85 : ℝ) ^ (n : ℝ) := by
  rw [Real.rpow_natCast]
  induction n with
  | zero => rw [h0]; norm_num
  | succ k ih => rw [h, ih, pow_succ]; ring
example := matura2_predpis (fun n => 400 * (0.85 : ℝ) ^ n) (by norm_num) (fun n => by simp only [pow_succ]; ring) 3
/-- Za maturo 2 b): m(3) = 245,65, na cele miligrame 246.
trditev: MAT-SS-2/eksponentna-funkcija#matura2-m3
besedilo: »b) $m(3) = 400 \cdot 0{,}85^3 = 400 \cdot 0{,}614125 = 245{,}65$, zaokroženo $246\,\mathrm{mg}$.« -/
theorem matura2_m3 : (400 : ℝ) * 0.85 ^ (3 : ℝ) = 400 * 0.614125 ∧ (400 : ℝ) * 0.614125 = 245.65 ∧ round (245.65 : ℝ) = 246 := by
  refine ⟨by norm_num, by norm_num, ?_⟩; rw [round_eq, Int.floor_eq_iff]; norm_num
/-- Za maturo 2 c), korak 4: m strogo pada; m(4) ≈ 208,80, m(5) ≈ 177,48.
trditev: MAT-SS-2/eksponentna-funkcija#matura2-m45
besedilo: »c) Osnova $0{,}85$ je med $0$ in $1$, zato $m$ strogo pada. Izračunamo zaporedne vrednosti: $m(4) = 400 \cdot 0{,}85^4 \approx 208{,}80\,\mathrm{mg}$ in $m(5) = 400 \cdot 0{,}85^5 \approx 177{,}48\,\mathrm{mg}$.« -/
theorem matura2_m45 : ((0 : ℝ) < 0.85 ∧ (0.85 : ℝ) < 1) ∧ StrictAnti (fun t : ℝ => 400 * (0.85 : ℝ) ^ t) ∧
    |400 * (0.85 : ℝ) ^ (4 : ℝ) - 208.80| < 0.005 ∧ |400 * (0.85 : ℝ) ^ (5 : ℝ) - 177.48| < 0.005 :=
  ⟨by norm_num, matura2c.1, by norm_num [abs_lt], by norm_num [abs_lt]⟩
/-- Za maturo 2 d), korak 6: v dveh urah (od poljubnega t) se količina pomnoži z 0,85² = 0,7225, ostane 72,25 %.
trditev: MAT-SS-2/eksponentna-funkcija#matura2-dve-uri
besedilo: »d) V dveh urah se količina pomnoži z $0{,}85^2 = 0{,}7225$, ostane torej $72{,}25\,\%$ začetne količine.« -/
theorem matura2_dve_uri (t : ℝ) : 400 * (0.85 : ℝ) ^ (t + 2) = 400 * (0.85 : ℝ) ^ t * 0.85 ^ 2 ∧ (0.85 : ℝ) ^ 2 = 0.7225 ∧
    (0.7225 : ℝ) * 100 = 72.25 := by
  refine ⟨?_, by norm_num, by norm_num⟩; rw [Real.rpow_add (by norm_num), show (0.85 : ℝ) ^ (2 : ℝ) = 0.85 ^ 2 by norm_num, mul_assoc]
/-- Za maturo 2 d), korak 7: 100 − 72,25 = 27,75 < 2·15 = 30, ker druga ura vzame 15 % od preostalih 85 %.
trditev: MAT-SS-2/eksponentna-funkcija#matura2-zmanjsanje
besedilo: »d) Zmanjšanje je $100\,\% - 72{,}25\,\% = 27{,}75\,\%$, kar je manj kot $2 \cdot 15\,\% = 30\,\%$, ker druga ura vzame $15\,\%$ že manjše količine.« -/
theorem matura2_zmanjsanje : (100 : ℝ) - 72.25 = 27.75 ∧ (27.75 : ℝ) < 2 * 15 ∧ (2 : ℝ) * 15 = 30 ∧
    (15 : ℝ) + 15 / 100 * (100 - 15) = 27.75 ∧ (15 / 100 : ℝ) * (100 - 15) < 15 := by norm_num
/-- Za maturo 2, odgovor: b) m(3) ≈ 246 (na celo), c) prva cela ura pod 200 mg je 5, d) relativno zmanjšanje v dveh urah je 27,75 % (a)
glej `matura2_predpis`).
trditev: MAT-SS-2/eksponentna-funkcija#matura2-odgovor
besedilo: »b) približno $246\,\mathrm{mg}$; c) po $5$ urah; d) za $27{,}75\,\%$.« -/
theorem matura2_odgovor : round (400 * (0.85 : ℝ) ^ 3) = 246 ∧ IsLeast {n : ℕ | (400 : ℝ) * 0.85 ^ n < 200} 5 ∧ ∀ t : ℝ,
    400 * (0.85 : ℝ) ^ t - 400 * (0.85 : ℝ) ^ (t + 2) = 27.75 / 100 * (400 * (0.85 : ℝ) ^ t) := by
  refine ⟨?_, ⟨(matura2c.2 5).2 le_rfl, fun n hn => (matura2c.2 n).1 hn⟩, fun t => ?_⟩
  · rw [show (400 : ℝ) * 0.85 ^ 3 = 245.65 by norm_num]; exact matura2_m3.2.2
  · rw [(matura2_dve_uri t).1, matura2_zmanjsanje.1.symm, matura2_dve_uri t |>.2.1]; ring

/-- Za maturo, naloga 3 a), b): f(x) = 2^(x−1) + 1 ima zalogo vrednosti (1, ∞) (asimptota y = 1), f(0) = 2^(−1) + 1 = 3/2, ničel nima
(f(x) > 1 > 0).
trditev: MAT-SS-2/eksponentna-funkcija#matura3ab
besedilo: »Ker je $2^{x-1} > 0$, je $f(x) > 1$; zaloga vrednosti je $Z_f = (1, \infty)$, vodoravna asimptota pa premica $y = 1$. 3. b) $f(0) = 2^{-1} + 1 = \dfrac{3}{2}$, presečišče z osjo $y$ je točka $\left(0, \dfrac{3}{2}\right)$. 4. b) Ker je $f(x) > 1 > 0$ za vsak $x$, vrednosti $0$ funkcija ne doseže, zato nima ničel.« -/
theorem matura3ab : Set.range (fun x : ℝ => (2 : ℝ) ^ (x - 1) + 1) = Set.Ioi 1 ∧ (2 : ℝ) ^ ((0 : ℝ) - 1) + 1 = 3 / 2 ∧ (∀ x : ℝ,
    0 < (2 : ℝ) ^ (x - 1) + 1) := by
  refine ⟨(premiki 2 1 1 1 (by norm_num) (by norm_num) (by norm_num)).1, by norm_num, fun x => ?_⟩
  linarith [Real.rpow_pos_of_pos (show (0 : ℝ) < 2 by norm_num) (x - 1)]
/-- Za maturo 3 a), korak 1: graf f je premik grafa 2ˣ za 1 v desno in 1 navzgor; potenca je določena za vsak x.
trditev: MAT-SS-2/eksponentna-funkcija#matura3-premik
besedilo: »a) Graf $f$ dobimo iz grafa $y = 2^x$ s premikom za $1$ v desno in za $1$ navzgor. Potenco izračunamo za vsak $x$, zato je $D_f = \mathbb{R}$.« -/
theorem matura3_premik : graf (fun x => (2 : ℝ) ^ (x - 1) + 1) = premik 1 1 '' graf (fun x => (2 : ℝ) ^ x) ∧
    Potenca 2 (fun x => (2 : ℝ) ^ x) := ⟨slika_premik (fun x => (2 : ℝ) ^ x) 1 1, potenca_obstaja 2 (by norm_num)⟩
/-- Za maturo 3 a), korak 2: f(x) > 1, zaloga (1, ∞), asimptota y = 1.
trditev: MAT-SS-2/eksponentna-funkcija#matura3-zaloga
besedilo: »a) Ker je $2^{x-1} > 0$, je $f(x) > 1$; zaloga vrednosti je $Z_f = (1, \infty)$, vodoravna asimptota pa premica $y = 1$.« -/
theorem matura3_zaloga : (∀ x : ℝ, 0 < (2 : ℝ) ^ (x - 1) ∧ 1 < (2 : ℝ) ^ (x - 1) + 1) ∧
    Set.range (fun x : ℝ => (2 : ℝ) ^ (x - 1) + 1) = Set.Ioi 1 ∧ Asimptota (fun x => (2 : ℝ) ^ (x - 1) + 1) 1 := by
  have p : ∀ x : ℝ, 0 < (2 : ℝ) ^ (x - 1) := fun x => Real.rpow_pos_of_pos (by norm_num) _
  exact ⟨fun x => ⟨p x, by linarith [p x]⟩, matura3ab.1, (primer4_formula 2 1 1 (by norm_num) (by norm_num)).2.1⟩
/-- Za maturo 3 b), korak 3: f(0) = 2^(−1) + 1 = 3/2, presečišče z osjo y (0, 3/2).
trditev: MAT-SS-2/eksponentna-funkcija#matura3-os-y
besedilo: »b) $f(0) = 2^{-1} + 1 = \dfrac{3}{2}$, presečišče z osjo $y$ je točka $\left(0, \dfrac{3}{2}\right)$.« -/
theorem matura3_os_y : (2 : ℝ) ^ ((0 : ℝ) - 1) + 1 = 2 ^ (-1 : ℝ) + 1 ∧ (2 : ℝ) ^ (-1 : ℝ) + 1 = 3 / 2 ∧
    graf (fun x => (2 : ℝ) ^ (x - 1) + 1) ∩ {t | t.1 = 0} = {(0, 3 / 2)} := by
  refine ⟨by norm_num, by norm_num, ?_⟩; rw [(ponovitev_korak5 _ 0 0 0).1]; norm_num
/-- Za maturo 3 b), korak 4: f(x) > 1 > 0, zato ničel ni.
trditev: MAT-SS-2/eksponentna-funkcija#matura3-nicle
besedilo: »b) Ker je $f(x) > 1 > 0$ za vsak $x$, vrednosti $0$ funkcija ne doseže, zato nima ničel.« -/
theorem matura3_nicle : (∀ x : ℝ, (2 : ℝ) ^ (x - 1) + 1 > 1) ∧ (1 : ℝ) > 0 ∧ ¬ ∃ x : ℝ, (2 : ℝ) ^ (x - 1) + 1 = 0 :=
  ⟨fun x => (matura3_zaloga.1 x).2, one_pos, fun ⟨x, h⟩ => by linarith [(matura3_zaloga.1 x).2]⟩

/-- Za maturo, naloga 3 c) in RAČUN: točke grafa f: (−2, 9/8), (−1, 5/4), (0, 3/2), (1, 2), (2, 3), (3, 5); premica g(x) = x + 1 gre
skozi (−1, 0) in (0, 1).
trditev: MAT-SS-2/eksponentna-funkcija#matura3c
besedilo: »c) Točke grafa $f$: $\left(-2, \dfrac{9}{8}\right)$, $\left(-1, \dfrac{5}{4}\right)$, $\left(0, \dfrac{3}{2}\right)$, $(1, 2)$, $(2, 3)$, $(3, 5)$; graf se na levi približuje asimptoti $y = 1$. Graf $g$ je premica skozi $(-1, 0)$ in $(0, 1)$.« -/
theorem matura3c : (2 : ℝ) ^ ((-2 : ℝ) - 1) + 1 = 9 / 8 ∧ (2 : ℝ) ^ ((-1 : ℝ) - 1) + 1 = 5 / 4 ∧ (2 : ℝ) ^ ((0 : ℝ) - 1) + 1 = 3 / 2 ∧
    (2 : ℝ) ^ ((1 : ℝ) - 1) + 1 = 2 ∧ (2 : ℝ) ^ ((2 : ℝ) - 1) + 1 = 3 ∧ (2 : ℝ) ^ ((3 : ℝ) - 1) + 1 = 5 ∧ (-1 : ℝ) + 1 = 0 ∧
    (0 : ℝ) + 1 = 1 := by
  norm_num [Real.rpow_neg]
/-- Pomožno: za t < 0 in t > 1 je 2ᵗ > 1 + t, za 0 ≤ t ≤ 1 pa 2ᵗ ≤ 1 + t (konveksnost eksponentne funkcije in ocena eᵘ ≥ 1 + u).
pomozno -/
theorem dve_na_t (t : ℝ) : (t < 0 → 1 + t < (2 : ℝ) ^ t) ∧ (1 < t → 1 + t < (2 : ℝ) ^ t) ∧ (0 ≤ t → t ≤ 1 → (2 : ℝ) ^ t ≤ 1 + t) := by
  have hl1 := Real.log_two_gt_d9; have hl2 := Real.log_two_lt_d9
  have hdef : ∀ s : ℝ, (2 : ℝ) ^ s = Real.exp (Real.log 2 * s) := fun s => Real.rpow_def_of_pos (by norm_num) s
  refine ⟨fun ht => ?_, fun ht => ?_, fun h0 h1 => ?_⟩
  · rw [hdef]; have := Real.add_one_le_exp (Real.log 2 * t); nlinarith
  · rw [show t = (t - 1) + 1 by ring, Real.rpow_add (by norm_num), Real.rpow_one, hdef]
    have := Real.add_one_le_exp (Real.log 2 * (t - 1)); nlinarith
  · have hc := convexOn_exp.2 (Set.mem_univ 0) (Set.mem_univ (Real.log 2))
      (show (0 : ℝ) ≤ 1 - t by linarith) h0 (by ring)
    simp only [smul_eq_mul, mul_zero, zero_add, Real.exp_zero, mul_one, Real.exp_log (show (0 : ℝ) < 2 by norm_num)] at hc
    rw [hdef, mul_comm]; linarith
/-- Za maturo, naloga 3 d): f(1) = 2 = g(1), f(2) = 3 = g(2); f(3/2) = √2 + 1 < 5/2 = g(3/2) (√2 < 3/2); f(0) = 3/2 > 1 = g(0), f(3) = 5
> 4 = g(3); neenačba 2^(x−1) + 1 ≤ x + 1 velja natanko za x ∈ [1, 2] (za vsak realen x, torej tudi na [−2, 3]).
trditev: MAT-SS-2/eksponentna-funkcija#matura3d
besedilo: »Z grafa razberemo, da se grafa sekata v točkah $(1, 2)$ in $(2, 3)$. Preverimo: $f(1) = 2^0 + 1 = 2 = g(1)$ in $f(2) = 2^1 + 1 = 3 = g(2)$. 7. d) Med presečiščema leži graf $f$ pod premico, na primer $f\!\left(\dfrac{3}{2}\right) = \sqrt{2} + 1 < \dfrac{5}{2} = g\!\left(\dfrac{3}{2}\right)$, ker je $\sqrt{2} < \dfrac{3}{2}$. Na preostalem delu intervala $[-2, 3]$, levo od $x = 1$ in desno od $x = 2$, leži nad njo, na primer $f(0) = \dfrac{3}{2} > 1 = g(0)$ in $f(3) = 5 > 4 = g(3)$.« -/
theorem matura3d : (2 : ℝ) ^ ((1 : ℝ) - 1) + 1 = 1 + 1 ∧ (2 : ℝ) ^ ((2 : ℝ) - 1) + 1 = 2 + 1 ∧
    (2 : ℝ) ^ ((3 / 2 : ℝ) - 1) + 1 = Real.sqrt 2 + 1 ∧ Real.sqrt 2 < 3 / 2 ∧ Real.sqrt 2 + 1 < 3 / 2 + 1 ∧
    (2 : ℝ) ^ ((0 : ℝ) - 1) + 1 = 3 / 2 ∧ (1 : ℝ) < 3 / 2 ∧ (2 : ℝ) ^ ((3 : ℝ) - 1) + 1 = 5 ∧ (3 : ℝ) + 1 < 5 ∧ ∀ x : ℝ,
    (2 : ℝ) ^ (x - 1) + 1 ≤ x + 1 ↔ x ∈ Set.Icc 1 2 := by
  have hs : Real.sqrt 2 < 3 / 2 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num, ?_, hs, by linarith, by norm_num [Real.rpow_neg], by norm_num, by norm_num, by norm_num,
    fun x => ?_⟩
  · rw [Real.sqrt_eq_rpow]; norm_num
  · obtain ⟨hA, hB, hC⟩ := dve_na_t (x - 1); rw [Set.mem_Icc]; constructor
    · intro h; constructor
      · by_contra hx; have hx' := not_le.mp hx; linarith [hA (by linarith)]
      · by_contra hx; have hx' := not_le.mp hx; linarith [hB (by linarith)]
    · rintro ⟨h1, h2⟩; linarith [hC (by linarith) (by linarith)]
/-- Za maturo 3 d), korak 6: grafa 2^(x − 1) + 1 in x + 1 se sekata natanko v (1, 2) in (2, 3).
trditev: MAT-SS-2/eksponentna-funkcija#matura3-tocki
besedilo: »d) Z grafa razberemo, da se grafa sekata v točkah $(1, 2)$ in $(2, 3)$. Preverimo: $f(1) = 2^0 + 1 = 2 = g(1)$ in $f(2) = 2^1 + 1 = 3 = g(2)$.« -/
theorem matura3_tocki : ((2 : ℝ) ^ ((1 : ℝ) - 1) + 1 = 2 ^ (0 : ℝ) + 1 ∧ (2 : ℝ) ^ (0 : ℝ) + 1 = 2 ∧ (2 : ℝ) = 1 + 1) ∧
    ((2 : ℝ) ^ ((2 : ℝ) - 1) + 1 = 2 ^ (1 : ℝ) + 1 ∧ (2 : ℝ) ^ (1 : ℝ) + 1 = 3 ∧ (3 : ℝ) = 2 + 1) ∧
    graf (fun x => (2 : ℝ) ^ (x - 1) + 1) ∩ graf (fun x => x + 1) = {(1, 2), (2, 3)} := by
  refine ⟨by norm_num, by norm_num, ?_⟩; ext ⟨x, y⟩; constructor
  · rintro ⟨h1, h2⟩; have h1' : y = (2 : ℝ) ^ (x - 1) + 1 := h1; have h2' : y = x + 1 := h2
    have e : (2 : ℝ) ^ (x - 1) = x := by linarith
    obtain ⟨hx1, hx2⟩ := (matura3d.2.2.2.2.2.2.2.2.2 x).1 (by linarith); rcases (eq_or_lt_of_le hx1) with rfl | k1
    · exact Or.inl (Prod.ext rfl (by rw [h2']; norm_num))
    rcases (eq_or_lt_of_le hx2) with rfl | k2
    · exact Or.inr (Prod.ext rfl (by rw [h2']; norm_num))
    exfalso
    have hc := strictConvexOn_exp.2 (Set.mem_univ 0) (Set.mem_univ (Real.log 2)) (Real.log_pos (by norm_num)).ne
      (show 0 < 1 - (x - 1) by linarith) (show 0 < x - 1 by linarith) (by ring)
    simp only [smul_eq_mul, mul_zero, zero_add, Real.exp_zero, mul_one, Real.exp_log (show (0 : ℝ) < 2 by norm_num)] at hc
    rw [Real.rpow_def_of_pos (by norm_num), mul_comm] at e; linarith
  · rintro (h | h) <;> obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    · exact ⟨by change (2 : ℝ) = 2 ^ ((1 : ℝ) - 1) + 1; norm_num, by change (2 : ℝ) = 1 + 1; norm_num⟩
    · exact ⟨by change (3 : ℝ) = 2 ^ ((2 : ℝ) - 1) + 1; norm_num, by change (3 : ℝ) = 2 + 1; norm_num⟩
/-- Za maturo 3 d), korak 7: na (1, 2) je f pod premico (zgled 3/2: √2 + 1 < 5/2, ker je √2 < 3/2), levo od 1 in desno od 2 nad njo
(zgleda f(0) = 3/2 > 1, f(3) = 5 > 4).
trditev: MAT-SS-2/eksponentna-funkcija#matura3-lega
besedilo: »d) Med presečiščema leži graf $f$ pod premico, na primer $f\!\left(\dfrac{3}{2}\right) = \sqrt{2} + 1 < \dfrac{5}{2} = g\!\left(\dfrac{3}{2}\right)$, ker je $\sqrt{2} < \dfrac{3}{2}$. Na preostalem delu intervala $[-2, 3]$, levo od $x = 1$ in desno od $x = 2$, leži nad njo, na primer $f(0) = \dfrac{3}{2} > 1 = g(0)$ in $f(3) = 5 > 4 = g(3)$.« -/
theorem matura3_lega : (∀ x : ℝ, 1 < x → x < 2 → (2 : ℝ) ^ (x - 1) + 1 < x + 1) ∧ (∀ x : ℝ,
    x < 1 ∨ 2 < x → x + 1 < (2 : ℝ) ^ (x - 1) + 1) ∧ ((2 : ℝ) ^ ((3 / 2 : ℝ) - 1) + 1 = √2 + 1 ∧ √2 + 1 < 5 / 2 ∧
    (5 / 2 : ℝ) = 3 / 2 + 1 ∧ √2 < 3 / 2) ∧ ((2 : ℝ) ^ ((0 : ℝ) - 1) + 1 = 3 / 2 ∧ (3 / 2 : ℝ) > 1 ∧
    (1 : ℝ) = 0 + 1) ∧ ((2 : ℝ) ^ ((3 : ℝ) - 1) + 1 = 5 ∧ (5 : ℝ) > 4 ∧ (4 : ℝ) = 3 + 1) := by
  obtain ⟨-, -, h3, h4, h5, -⟩ := matura3d
  refine ⟨fun x h1 h2 => ?_, fun x h => ?_, ⟨h3, by linarith, by norm_num, h4⟩, by norm_num, by norm_num⟩
  · refine lt_of_le_of_ne ((matura3d.2.2.2.2.2.2.2.2.2 x).2 ⟨h1.le, h2.le⟩) fun e => ?_
    have k : (x, x + 1) ∈ graf (fun x => (2 : ℝ) ^ (x - 1) + 1) ∩ graf (fun x => x + 1) := ⟨Eq.symm e, rfl⟩; rw [matura3_tocki.2.2] at k
    rcases k with k | k
    · linarith [(Prod.mk.inj k).1]
    · linarith [(Prod.mk.inj k).1]
  · by_contra hc
    obtain ⟨k1, k2⟩ := (matura3d.2.2.2.2.2.2.2.2.2 x).1 (not_lt.1 hc); rcases h with h | h <;> linarith
example := (matura3_lega.1) 1.5 (by norm_num) (by norm_num)
example := (matura3_lega.2.1) 3 (Or.inr (by norm_num))

/-- Za maturo, naloga 3 e): za x > 1 je eˣ⁻¹ > 2ˣ⁻¹ (e > 2, pozitiven eksponent), zato h(x) = eˣ⁻¹ + 1 > 2ˣ⁻¹ + 1 = f(x).
trditev: MAT-SS-2/eksponentna-funkcija#matura3e
besedilo: »e) Za $x > 1$ je eksponent $x - 1$ pozitiven. Pri pozitivnem eksponentu da večja osnova večjo potenco, in ker je $e \approx 2{,}718 > 2$, je $e^{x-1} > 2^{x-1}$. Zato je $h(x) = e^{x-1} + 1 > 2^{x-1} + 1 = f(x)$ za vsak $x > 1$.« -/
theorem matura3e (x : ℝ) (hx : 1 < x) : (2 : ℝ) ^ (x - 1) + 1 < Real.exp (x - 1) + 1 := by
  have he : (2 : ℝ) < Real.exp 1 := by linarith [Real.exp_one_gt_d9]
  rw [← Real.exp_one_rpow]; linarith [Real.rpow_lt_rpow (by norm_num) he (show 0 < x - 1 by linarith)]
example := have w : (1 : ℝ) < 2 := (by norm_num); matura3e (hx := w)
/-- RAČUN: 2^(3/2 − 1) + 1 ≈ 2,414 in (1 + 1/2)² = 2,25.
trditev: MAT-SS-2/eksponentna-funkcija#racun-sqrt
besedilo: »pri $n = 1, 2, 12, 365$ dobimo $2;\ 2{,}25;\ 2{,}613;\ 2{,}7146$.« -/
theorem racun_sqrt : (2.4135 < (2 : ℝ) ^ ((3 / 2 : ℝ) - 1) + 1 ∧ (2 : ℝ) ^ ((3 / 2 : ℝ) - 1) + 1 < 2.4145) ∧
    ((1 : ℝ) + 1 / 2) ^ 2 = 2.25 := by
  have hs : 1.4135 < (2 : ℝ) ^ (1 / 2 : ℝ) ∧ (2 : ℝ) ^ (1 / 2 : ℝ) < 1.4145 :=
    koren_med (p := 1) (q := 2) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  rw [show (3 / 2 : ℝ) - 1 = 1 / 2 by norm_num]; exact ⟨⟨by linarith [hs.1], by linarith [hs.2]⟩, by norm_num⟩

/-- Za maturo 3, odgovor: a)–e) skupaj.
trditev: MAT-SS-2/eksponentna-funkcija#matura3-odgovor
besedilo: »Odgovor: a) $D_f = \mathbb{R}$, $Z_f = (1, \infty)$, asimptota $y = 1$; b) $\left(0, \dfrac{3}{2}\right)$, ničel ni, ker je $f(x) > 1$; d) na intervalu $[-2, 3]$ velja $f(x) \le g(x)$ natanko za $x \in [1, 2]$; e) $h(x) > f(x)$, ker je $e > 2$ in $x - 1 > 0$.« -/
theorem matura3_odgovor : Potenca 2 (fun x => (2 : ℝ) ^ x) ∧ Set.range (fun x : ℝ => (2 : ℝ) ^ (x - 1) + 1) = Set.Ioi 1 ∧
    Asimptota (fun x => (2 : ℝ) ^ (x - 1) + 1) 1 ∧ graf (fun x => (2 : ℝ) ^ (x - 1) + 1) ∩ {t | t.1 = 0} = {(0, 3 / 2)} ∧ (¬ ∃ x : ℝ,
    (2 : ℝ) ^ (x - 1) + 1 = 0) ∧ {x ∈ Set.Icc (-2 : ℝ) 3 | (2 : ℝ) ^ (x - 1) + 1 ≤ x + 1} = Set.Icc 1 2 ∧ 2 < Real.exp 1 ∧ ∀ x : ℝ,
    0 < x - 1 → (2 : ℝ) ^ (x - 1) + 1 < Real.exp (x - 1) + 1 := by
  refine ⟨potenca_obstaja 2 (by norm_num), matura3ab.1, matura3_zaloga.2.2, matura3_os_y.2.2, matura3_nicle.2.2, ?_, stevilo_e.2.2.1.1,
    fun x hx => matura3e x (by linarith)⟩
  ext x; constructor
  · rintro ⟨-, h⟩; exact (matura3d.2.2.2.2.2.2.2.2.2 x).1 h
  · intro h; exact ⟨⟨by linarith [h.1], by linarith [h.2]⟩, (matura3d.2.2.2.2.2.2.2.2.2 x).2 h⟩
example := (matura3_odgovor.2.2.2.2.2.2.2) 2 (by norm_num)

/-! ## Ustno vprašanje 2 in »Bolj natančno« -/

/-- Ustno vprašanje 1: pri a > 0 je aˣ določena za vsak realen x, pri osnovi −2 pa (−2)^(1/2) ne obstaja (ni realnega števila s
kvadratom −2); pri a = 1 je funkcija konstantna; za a > 0, a ≠ 1 je zaloga (0, ∞).
trditev: MAT-SS-2/eksponentna-funkcija#ustno1
besedilo: »Eksponentna funkcija je funkcija s predpisom $f(x) = a^x$, kjer je osnova $a > 0$ in $a \ne 1$. Pri negativni osnovi potenca ni definirana za vse realne eksponente, na primer $(-2)^{\frac{1}{2}}$ ni realno število. Pri $a = 1$ je $1^x = 1$ za vsak $x$, zato bi bila funkcija konstantna. Definicijsko območje eksponentne funkcije je $\mathbb{R}$, zaloga vrednosti pa $(0, \infty)$.« -/
theorem ustno1 (a : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) : (¬ ∃ y : ℝ, y ^ 2 = -2) ∧ (∀ x : ℝ, (1 : ℝ) ^ x = 1) ∧ Potenca a (fun x => a ^ x) ∧
    Set.range (fun x : ℝ => a ^ x) = Set.Ioi 0 :=
  ⟨zakaj_pogoji.1, zakaj_pogoji.2, potenca_obstaja a ha, zaloga a ha ha1⟩
example := ustno1 2 (by norm_num) (by norm_num)

/-- Ustno vprašanje 2 in Bolj natančno: za x₁ < x₂ je a^x₂ = a^x₁·a^(x₂−x₁); pri a > 1 je a^(x₂−x₁) > 1 in zato a^x₂ > a^x₁; pri 0 < a <
1 je a^(x₂−x₁) < 1 in neenakost se obrne.
trditev: MAT-SS-2/eksponentna-funkcija#dokaz-monotonosti
besedilo: »Naj bo $x_1 < x_2$. Potem je $x_2 - x_1 > 0$ in $$a^{x_2} = a^{x_1} \cdot a^{x_2 - x_1}.$$ Za $a > 1$ in pozitiven eksponent je $a^{x_2 - x_1} > 1$. Ker je $a^{x_1} > 0$, sledi $a^{x_2} > a^{x_1}$. Pri $0 < a < 1$ je $a^{x_2 - x_1} < 1$ in neenakost se obrne.« -/
theorem dokaz_monotonosti (a x₁ x₂ : ℝ) (ha : 0 < a) (h : x₁ < x₂) : a ^ x₂ = a ^ x₁ * a ^ (x₂ - x₁) ∧ (1 < a → 1 < a ^ (x₂ - x₁) ∧
    a ^ x₁ < a ^ x₂) ∧ (a < 1 → a ^ (x₂ - x₁) < 1 ∧ a ^ x₂ < a ^ x₁) := by
  have hsplit : a ^ x₂ = a ^ x₁ * a ^ (x₂ - x₁) := by rw [← Real.rpow_add ha]; congr 1; ring
  have hp : 0 < a ^ x₁ := Real.rpow_pos_of_pos ha x₁; have hd : 0 < x₂ - x₁ := by linarith
  refine ⟨hsplit, fun ha1 => ?_, fun ha1 => ?_⟩
  · have h1 : 1 < a ^ (x₂ - x₁) := Real.one_lt_rpow ha1 hd; refine ⟨h1, ?_⟩; rw [hsplit]; nlinarith
  · have h1 : a ^ (x₂ - x₁) < 1 := Real.rpow_lt_one ha.le ha1 hd; refine ⟨h1, ?_⟩; rw [hsplit]; nlinarith
example := have w : (0 : ℝ) < 2 ∧ (0 : ℝ) < 1 := (by norm_num); dokaz_monotonosti (ha := w.1) (h := w.2)
/-- Ustno vprašanje 2: dokaz po korakih: x₂ − x₁ > 0, a^x₂ = a^x₁·a^(x₂ − x₁), a^(x₂ − x₁) > 1, a^x₁ > 0, zato a^x₂ > a^x₁.
trditev: MAT-SS-2/eksponentna-funkcija#ustno2
besedilo: »Vzemimo poljubna $x_1 < x_2$, tedaj je razlika $x_2 - x_1$ pozitivna. Zapišemo $a^{x_2} = a^{x_1} \cdot a^{x_2 - x_1}$. Ker je $a > 1$ in eksponent $x_2 - x_1$ pozitiven, je $a^{x_2 - x_1} > 1$. Ker je še $a^{x_1} > 0$, sledi $a^{x_2} > a^{x_1}$, zato je funkcija strogo naraščajoča.« -/
theorem ustno2 (a : ℝ) (ha : 1 < a) : (∀ x₁ x₂ : ℝ, x₁ < x₂ → 0 < x₂ - x₁ ∧ a ^ x₂ = a ^ x₁ * a ^ (x₂ - x₁) ∧ 1 < a ^ (x₂ - x₁) ∧
    0 < a ^ x₁ ∧ a ^ x₁ < a ^ x₂) ∧ StrictMono fun x : ℝ => a ^ x := by
  refine ⟨fun x₁ x₂ h => ?_, narasca a ha⟩; obtain ⟨h1, h2, -⟩ := dokaz_monotonosti a x₁ x₂ (by linarith) h
  exact ⟨by linarith, h1, (h2 ha).1, Real.rpow_pos_of_pos (by linarith) _, (h2 ha).2⟩
example := ((ustno2 2 (by norm_num)).1) 0 1 (by norm_num)
/-- Bolj natančno: x₁ < x₂ natanko tedaj, ko je x₂ − x₁ > 0.
trditev: MAT-SS-2/eksponentna-funkcija#natancno-razlika
besedilo: »Naj bo $x_1 < x_2$. Potem je $x_2 - x_1 > 0$« -/
theorem natancno_razlika (x₁ x₂ : ℝ) : x₁ < x₂ ↔ x₂ - x₁ > 0 := sub_pos.symm
/-- Bolj natančno: razstavljanje potence (a > 0).
trditev: MAT-SS-2/eksponentna-funkcija#natancno-razcep
besedilo: »$$a^{x_2} = a^{x_1} \cdot a^{x_2 - x_1}.$$« -/
theorem natancno_razcep (a x₁ x₂ : ℝ) (ha : 0 < a) : a ^ x₂ = a ^ x₁ * a ^ (x₂ - x₁) := by rw [← Real.rpow_add ha, add_sub_cancel]
example := natancno_razcep 2 1 3 (by norm_num)
/-- Bolj natančno: a > 1 in 0 < a < 1.
trditev: MAT-SS-2/eksponentna-funkcija#natancno-sklep
besedilo: »Za $a > 1$ in pozitiven eksponent je $a^{x_2 - x_1} > 1$. Ker je $a^{x_1} > 0$, sledi $a^{x_2} > a^{x_1}$. Pri $0 < a < 1$ je $a^{x_2 - x_1} < 1$ in neenakost se obrne.« -/
theorem natancno_sklep (a x₁ x₂ : ℝ) (ha : 0 < a) (h : x₁ < x₂) : 0 < a ^ x₁ ∧ (1 < a → 1 < a ^ (x₂ - x₁) ∧ a ^ x₁ < a ^ x₂) ∧
    (a < 1 → a ^ (x₂ - x₁) < 1 ∧ a ^ x₂ < a ^ x₁) :=
  ⟨Real.rpow_pos_of_pos ha _, (dokaz_monotonosti a x₁ x₂ ha h).2⟩
example := ((natancno_sklep 2 0 1 (by norm_num) (by norm_num)).2.1) (by norm_num)
example := ((natancno_sklep (1 / 2) 0 1 (by norm_num) (by norm_num)).2.2) (by norm_num)

/-- Bolj natančno (iracionalni eksponenti): 2^1,4 < 2^1,41 < 2^1,414 < 2^1,5.
trditev: MAT-SS-2/eksponentna-funkcija#iracionalni
besedilo: »Potence $2^{1{,}4}$, $2^{1{,}41}$, $2^{1{,}414}$, … zaradi monotonosti naraščajo, so manjše od $2^{1{,}5}$« -/
theorem iracionalni : (2 : ℝ) ^ (1.4 : ℝ) < (2 : ℝ) ^ (1.41 : ℝ) ∧ (2 : ℝ) ^ (1.41 : ℝ) < (2 : ℝ) ^ (1.414 : ℝ) ∧
    (2 : ℝ) ^ (1.414 : ℝ) < (2 : ℝ) ^ (1.5 : ℝ) := by
  refine ⟨?_, ?_, ?_⟩ <;> exact narasca 2 (by norm_num) (by norm_num)
/-- Bolj natančno: 2^√2 ≈ 2,665 (2,6645 < 2^√2 < 2,6655), ker je 140/99 < √2 < 99/70 in potenca z osnovo 2 narašča.
trditev: MAT-SS-2/eksponentna-funkcija#dve-na-koren2
besedilo: »$2^{\sqrt{2}} \approx 2{,}665$.« -/
theorem dve_na_koren2 : 2.6645 < (2 : ℝ) ^ Real.sqrt 2 ∧ (2 : ℝ) ^ Real.sqrt 2 < 2.6655 := by
  have s1 : (140 / 99 : ℝ) < Real.sqrt 2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have s2 : Real.sqrt 2 < 99 / 70 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have b1 : 2.6645 < (2 : ℝ) ^ (140 / 99 : ℝ) := (koren_med (p := 140) (q := 99) (b := 3) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)).1
  have b2 : (2 : ℝ) ^ (99 / 70 : ℝ) < 2.6655 := (koren_med (p := 99) (q := 70) (a := 2) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)).2
  exact ⟨b1.trans (narasca 2 (by norm_num) s1), (narasca 2 (by norm_num) s2).trans b2⟩
/-- Bolj natančno (značilna lastnost): f(u + v) = f(u)·f(v) za f(x) = aˣ, a > 0.
trditev: MAT-SS-2/eksponentna-funkcija#produkt
besedilo: »Značilna lastnost.** Za eksponentno funkcijo velja $f(u + v) = f(u) \cdot f(v)$, ker je $a^{u+v} = a^u \cdot a^v$.« -/
theorem produkt (a u v : ℝ) (ha : 0 < a) : a ^ (u + v) = a ^ u * a ^ v := Real.rpow_add ha u v
example := have w : (0 : ℝ) < 2 := (by norm_num); produkt (ha := w)
/-- Drugače, list papirja: d(0) = 0,1 in vsak pregib podvoji, zato d(n) = 0,1·2ⁿ, d(10) = 0,1·1024 = 102,4 mm > 100 mm = 10 cm; če bi
vsak pregib dodal 0,1 mm, bi bilo po 10 pregibih 1,1 mm.
trditev: MAT-SS-2/eksponentna-funkcija#list-papirja
besedilo: »List je debel $0{,}1\,\mathrm{mm}$, vsak pregib debelino podvoji. Po $n$ pregibih je sveženj debel $0{,}1 \cdot 2^n$ milimetrov. Če bi list lahko prepognil $10$-krat, bi bil debel že $0{,}1 \cdot 1024 = 102{,}4\,\mathrm{mm}$, več kot $10\,\mathrm{cm}$. Pri linearni rasti bi vsak pregib dodal le $0{,}1\,\mathrm{mm}$ in sveženj bi meril komaj $1{,}1\,\mathrm{mm}$.« -/
theorem list_papirja (d l : ℕ → ℝ) (d0 : d 0 = 0.1) (hd : ∀ n, d (n + 1) = 2 * d n) (l0 : l 0 = 0.1) (hl : ∀ n, l (n + 1) = l n + 0.1) :
    (∀ n, d n = 0.1 * 2 ^ n) ∧ d 10 = 0.1 * 1024 ∧ (0.1 : ℝ) * 1024 = 102.4 ∧ (102.4 : ℝ) > 100 ∧ l 10 = 1.1 := by
  have h1 : ∀ n, d n = 0.1 * 2 ^ n := fun n => by
    induction n with
    | zero => rw [d0]; norm_num
    | succ k ih => rw [hd, ih, pow_succ]; ring
  have h2 : ∀ n : ℕ, l n = 0.1 + n * 0.1 := fun n => by
    induction n with
    | zero => rw [l0]; norm_num
    | succ k ih => rw [hl, ih]; push_cast; ring
  exact ⟨h1, by rw [h1]; norm_num, by norm_num, by norm_num, by rw [h2]; norm_num⟩
example := list_papirja (fun n => 0.1 * 2 ^ n) (fun n => 0.1 + n * 0.1) (by norm_num) (fun n => by simp only [pow_succ]; ring)
  (by norm_num) (fun n => by push_cast; ring)
/-- Drugače, torta: korak za 1 kos (1/2)ˣ razpolovi, kos je manjši, a pozitiven, zato 0 ni dosežena.
trditev: MAT-SS-2/eksponentna-funkcija#torta
besedilo: »Padajoči graf $y = \left(\frac{1}{2}\right)^x$ je kot torta, ki jo vedno znova razrežeš na pol. Kos je vsakič manjši, a polovica kosa je še vedno kos, zato do nič nikoli ne prideš.« -/
theorem torta (x : ℝ) : StrictAnti (fun x : ℝ => (1 / 2 : ℝ) ^ x) ∧ (1 / 2 : ℝ) ^ (x + 1) = (1 / 2 : ℝ) ^ x / 2 ∧
    (1 / 2 : ℝ) ^ (x + 1) < (1 / 2 : ℝ) ^ x ∧ (1 / 2 : ℝ) ^ x ≠ 0 :=
  have h := pada (1 / 2) (by norm_num) (by norm_num)
  ⟨h, (podvoji x).2.1, h (by linarith), (podvoji x).2.2.2.ne'⟩

/-- Drugače, z analogijo: 0,1·2¹⁰ = 0,1·1024 = 102,4 mm > 100 mm; linearno 0,1 + 10·0,1 = 1,1 mm; polovica pozitivnega kosa je še vedno
pozitivna ((1/2)ˣ > 0).
trditev: MAT-SS-2/eksponentna-funkcija#analogija
besedilo: »Če bi list lahko prepognil $10$-krat, bi bil debel že $0{,}1 \cdot 1024 = 102{,}4\,\mathrm{mm}$, več kot $10\,\mathrm{cm}$. Pri linearni rasti bi vsak pregib dodal le $0{,}1\,\mathrm{mm}$ in sveženj bi meril komaj $1{,}1\,\mathrm{mm}$. Padajoči graf $y = \left(\frac{1}{2}\right)^x$ je kot torta, ki jo vedno znova razrežeš na pol. Kos je vsakič manjši, a polovica kosa je še vedno kos, zato do nič nikoli ne prideš.« -/
theorem analogija : (0.1 : ℝ) * 2 ^ 10 = 0.1 * 1024 ∧ (0.1 : ℝ) * 1024 = 102.4 ∧ (100 : ℝ) < 102.4 ∧ (0.1 : ℝ) + 10 * 0.1 = 1.1 ∧
    ∀ x : ℝ, 0 < (1 / 2 : ℝ) ^ x :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun x => Real.rpow_pos_of_pos (by norm_num) x⟩

/-! ## Preveri se -/

/-- Preveri se 1: 0,5³ < 0,5^0,5 < 3⁰ = 1 < 3^0,2 < 0,5^(−2) = 4 (in 3^0,2 < 3¹ = 3).
trditev: MAT-SS-2/eksponentna-funkcija#kviz1
besedilo: »Funkcija $0{,}5^x$ pada, zato je $0{,}5^3 < 0{,}5^{0{,}5} < 0{,}5^0 = 1$, pri negativnem eksponentu pa je vrednost nad $1$: $0{,}5^{-2} = 2^2 = 4$.« -/
theorem kviz1 : (0.5 : ℝ) ^ (3 : ℝ) < (0.5 : ℝ) ^ (0.5 : ℝ) ∧ (0.5 : ℝ) ^ (0.5 : ℝ) < (3 : ℝ) ^ (0 : ℝ) ∧
    (3 : ℝ) ^ (0 : ℝ) < (3 : ℝ) ^ (0.2 : ℝ) ∧ (3 : ℝ) ^ (0.2 : ℝ) < (0.5 : ℝ) ^ (-2 : ℝ) ∧ (0.5 : ℝ) ^ (-2 : ℝ) = 4 ∧
    (3 : ℝ) ^ (0.2 : ℝ) < 3 := by
  have h4 : (0.5 : ℝ) ^ (-2 : ℝ) = 4 := by norm_num [Real.rpow_neg]
  have h3 : (3 : ℝ) ^ (0.2 : ℝ) < (3 : ℝ) ^ (1 : ℝ) := narasca 3 (by norm_num) (by norm_num); rw [Real.rpow_one] at h3
  refine ⟨pada 0.5 (by norm_num) (by norm_num) (by norm_num), ?_, narasca 3 (by norm_num) (by norm_num), by rw [h4]; linarith, h4, h3⟩
  rw [Real.rpow_zero]; exact Real.rpow_lt_one (by norm_num) (by norm_num) (by norm_num)
/-- Preveri se 2: iz a^(−1) = 4 sledi a = 1/4; pri a = 4 bi bilo 4^(−1) = 1/4, pri a = 1/2 pa (1/2)^(−1) = 2.
trditev: MAT-SS-2/eksponentna-funkcija#kviz2
besedilo: »Iz točke $(-1, 4)$ sledi $a^{-1} = 4$, torej $\dfrac{1}{a} = 4$ in $a = \dfrac{1}{4}$.« -/
theorem kviz2 (a : ℝ) : (a ^ (-1 : ℝ) = 4 ↔ a = 1 / 4) ∧ (4 : ℝ) ^ (-1 : ℝ) = 1 / 4 ∧ (1 / 2 : ℝ) ^ (-1 : ℝ) = 2 := by
  refine ⟨?_, by norm_num, by norm_num⟩; rw [Real.rpow_neg_one]; constructor
  · intro h; have : a = (a⁻¹)⁻¹ := (inv_inv a).symm; rw [this, h]; norm_num
  · intro h; rw [h]; norm_num
/-- Preveri se 2, a = 4: 4^(−1) = 1/4 ≠ 4 in 4ˣ narašča, graf na sliki pa pada.
trditev: MAT-SS-2/eksponentna-funkcija#kviz2-a4
besedilo: »Spregledan je negativni eksponent: pri $a = 4$ bi bilo $a^{-1} = \frac{1}{4}$, ne $4$, in graf bi naraščal.« -/
theorem kviz2_a4 : (4 : ℝ) ^ (-1 : ℝ) = 1 / 4 ∧ (4 : ℝ) ^ (-1 : ℝ) ≠ 4 ∧ StrictMono fun x : ℝ => (4 : ℝ) ^ x :=
  ⟨by norm_num, by norm_num, narasca 4 (by norm_num)⟩
/-- Preveri se 2, a = 1/2: pada, a gre skozi (−1, 2) in ne skozi (−1, 4).
trditev: MAT-SS-2/eksponentna-funkcija#kviz2-a-pol
besedilo: »Graf res pada, a pri $a = \frac{1}{2}$ bi šel skozi $(-1, 2)$, ne skozi $(-1, 4)$.« -/
theorem kviz2_a_pol : StrictAnti (fun x : ℝ => (1 / 2 : ℝ) ^ x) ∧ (-1, 2) ∈ graf (fun x => (1 / 2 : ℝ) ^ x) ∧ (-1,
    4) ∉ graf (fun x => (1 / 2 : ℝ) ^ x) := by
  refine ⟨pada (1 / 2) (by norm_num) (by norm_num), by change (2 : ℝ) = (1 / 2) ^ (-1 : ℝ); norm_num, fun h => ?_⟩
  have h' : (4 : ℝ) = (1 / 2) ^ (-1 : ℝ) := h; norm_num at h'

open Filter Topology in
/-- Preveri se 3: premica y = −3 je asimptota grafa y = 2ˣ + q natanko pri q = −3; graf y = 2ˣ − 3 ima asimptoto y = −3 (zaloga (−3, ∞)), seka os y v 2⁰ − 3 = −2 in gre skozi (2, 1).
trditev: MAT-SS-2/eksponentna-funkcija#kviz3
besedilo: »Na levi se graf prilega premici $y = -3$, to je asimptota $y = q$, zato je $q = -3$. Preizkus: $2^0 - 3 = -2$, graf res seka os $y$ pri $-2$.« -/
theorem kviz3 : Set.range (fun x : ℝ => (2 : ℝ) ^ (x - 0) + (-3)) = Set.Ioi (-3) ∧ (2 : ℝ) ^ (0 : ℝ) - 3 = -2 ∧
    (2 : ℝ) ^ (2 : ℝ) - 3 = 1 ∧ Asimptota (fun x => (2 : ℝ) ^ (x - 0) + (-3)) (-3) ∧
    ∀ q : ℝ, Asimptota (fun x => (2 : ℝ) ^ x + q) (-3) ↔ q = -3 := by
  refine ⟨(premiki 2 0 (-3) 1 (by norm_num) (by norm_num) (by norm_num)).1, by norm_num, by norm_num, premik_primer.2.2.2.2 0 (-3), fun q => ⟨fun h => ?_, ?_⟩⟩
  · have h0 : Tendsto (fun x : ℝ => (2 : ℝ) ^ x + q) atBot (𝓝 (0 + q)) := (tendsto_rpow_atBot_of_base_gt_one 2 (by norm_num)).add_const q
    have h1 : Tendsto (fun x : ℝ => (2 : ℝ) ^ x + q) atTop atTop :=
      tendsto_atTop_add_const_right _ q (tendsto_rpow_atTop_of_base_gt_one 2 (by norm_num))
    rcases h.1 with h | h
    · simpa using tendsto_nhds_unique h0 h
    · exact absurd h (not_tendsto_nhds_of_tendsto_atTop h1 _)
  · rintro rfl; simpa using premik_primer.2.2.2.2 0 (-3)
/-- Preveri se 3, vpis −2: pri x = 0 je vrednost 2⁰ + q = 1 + q (pri q = −3 torej −2); to je presečišče z osjo y, dosežena vrednost,
zato y = −2 ni asimptota.
trditev: MAT-SS-2/eksponentna-funkcija#kviz3-os-y
besedilo: »To je presečišče z osjo $y$, ne asimptota: tam je vrednost $2^0 + q = 1 + q$.« -/
theorem kviz3_os_y (q : ℝ) : (2 : ℝ) ^ (0 : ℝ) + q = 1 + q ∧ (1 : ℝ) + -3 = -2 ∧ ¬ Asimptota (fun x => (2 : ℝ) ^ x + -3) (-2) :=
  ⟨by rw [Real.rpow_zero], by norm_num, fun h => h.2 0 (by norm_num)⟩
open Filter Topology in
/-- Preveri se 3, vpis 0: premica y = 0 je asimptota grafa 2ˣ + q le pri q = 0; graf, ki seka os x, ima q < 0 (premik navzdol), graf 2ˣ
− 3 jo res seka.
trditev: MAT-SS-2/eksponentna-funkcija#kviz3-nic
besedilo: »Os $x$ je asimptota le pri $y = 2^x$. Ta graf os $x$ seka, torej je premaknjen navzdol.« -/
theorem kviz3_nic (q : ℝ) : (Asimptota (fun x => (2 : ℝ) ^ x + q) 0 ↔ q = 0) ∧ ((∃ x : ℝ, (2 : ℝ) ^ x + q = 0) ↔ q < 0) ∧ ∃ x : ℝ,
    (2 : ℝ) ^ x + -3 = 0 := by
  have k : ∀ q : ℝ, (∃ x : ℝ, (2 : ℝ) ^ x + q = 0) ↔ q < 0 := fun q => by
    constructor
    · rintro ⟨x, h⟩; linarith [(podvoji x).2.2.1]
    · intro h; exact ⟨Real.logb 2 (-q), by rw [Real.rpow_logb (by norm_num) (by norm_num) (by linarith)]; ring⟩
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, k q, (k (-3)).2 (by norm_num)⟩
  · rcases h.1 with t | t
    · have u := (tendsto_rpow_atBot_of_base_gt_one 2 (by norm_num)).add_const q; rw [zero_add] at u; exact tendsto_nhds_unique u t
    · have u : Tendsto (fun x : ℝ => (2 : ℝ) ^ x + q) atTop atTop :=
        tendsto_atTop_add_const_right atTop q (tendsto_rpow_atTop_of_base_gt_one 2 (by norm_num))
      exact absurd t (not_tendsto_nhds_of_tendsto_atTop u 0)
  · rw [h]; exact (asim0 2 0 (by norm_num) (by norm_num)).2

/-- Preveri se 4: za a > 0 je aˣ > 0 za vsak x, zato y = aˣ nima ničel; parabola 1 − x² gre skozi (0, 1) in ima ničli ±1; 2^(−3) = 1/8.
trditev: MAT-SS-2/eksponentna-funkcija#kviz4
besedilo: »Za $a > 0$ je $a^x > 0$ pri vsakem $x$, zato funkcija nima ničel.« -/
theorem kviz4 (a : ℝ) (ha : 0 < a) : (∀ x : ℝ, 0 < a ^ x) ∧ (1 : ℝ) - 0 ^ 2 = 1 ∧ (1 : ℝ) - (-1) ^ 2 = 0 ∧ (1 : ℝ) - 1 ^ 2 = 0 ∧
    (2 : ℝ) ^ (-3 : ℝ) = 1 / 8 :=
  ⟨fun x => Real.rpow_pos_of_pos ha x, by norm_num, by norm_num, by norm_num, by norm_num [Real.rpow_neg]⟩
example := have w : (0 : ℝ) < 1 / 2 := (by norm_num); kviz4 (ha := w)
/-- Preveri se 4: padajoča 0,5ˣ osi x ne seka, naraščajoča y = x pa jo (v 0), zato monotonost ni razlog.
trditev: MAT-SS-2/eksponentna-funkcija#kviz4-monotonost
besedilo: »Tudi padajoče funkcije, na primer $0{,}5^x$, ne sekajo osi $x$, naraščajoča premica $y = x$ pa jo seka.« -/
theorem kviz4_monotonost : (StrictAnti (fun x : ℝ => (0.5 : ℝ) ^ x) ∧ ∀ x : ℝ, (0.5 : ℝ) ^ x ≠ 0) ∧ StrictMono (fun x : ℝ => x) ∧
    ∃ x : ℝ, x = 0 :=
  ⟨⟨pada 0.5 (by norm_num) (by norm_num), fun x => (Real.rpow_pos_of_pos (by norm_num) x).ne'⟩, fun _ _ h => h, 0, rfl⟩
/-- Preveri se 4: parabola 1 − x² gre skozi (0, 1), os x pa seka natanko pri x = −1 in x = 1.
trditev: MAT-SS-2/eksponentna-funkcija#kviz4-parabola
besedilo: »Tudi parabola $y = 1 - x^2$ gre skozi $(0, 1)$, pa vseeno seka os $x$ pri $x = -1$ in $x = 1$.« -/
theorem kviz4_parabola : (0, 1) ∈ graf (fun x => 1 - x ^ 2) ∧ ∀ x : ℝ, 1 - x ^ 2 = 0 ↔ x = -1 ∨ x = 1 := by
  refine ⟨by change (1 : ℝ) = 1 - 0 ^ 2; norm_num, fun x => ?_⟩; rw [show 1 - x ^ 2 = (x + 1) * (1 - x) by ring, mul_eq_zero]
  constructor <;> rintro (h | h)
  · left; linarith
  · right; linarith
  · left; linarith
  · right; linarith
/-- Preveri se 4: 2ˣ je določena za vsak realen x, 2^(−3) = 1/8.
trditev: MAT-SS-2/eksponentna-funkcija#kviz4-obmocje
besedilo: »Definirana je za vsak realen $x$, na primer $2^{-3} = \frac{1}{8}$.« -/
theorem kviz4_obmocje : Potenca 2 (fun x => (2 : ℝ) ^ x) ∧ (2 : ℝ) ^ (-3 : ℝ) = 1 / 8 :=
  ⟨potenca_obstaja 2 (by norm_num), napake.2.2.2.2.1⟩

/-- Preveri se 5: 3^(x−2) ima vrednost 1 pri x = 2 (premik za 2 v desno); 3ˣ > 0; f(x) = 3^(x−2) − 1 ima zalogo vrednosti (−1, ∞).
trditev: MAT-SS-2/eksponentna-funkcija#kviz5
besedilo: »Pri $y = a^{x-p}$ se graf premakne za $p$ v **desno**: vrednost $1$, ki jo ima $3^x$ pri $x = 0$, ima $3^{x-2}$ šele pri $x = 2$.« -/
theorem kviz5 : (3 : ℝ) ^ ((2 : ℝ) - 2) = 1 ∧ (∀ x : ℝ, 0 < (3 : ℝ) ^ x) ∧
    Set.range (fun x : ℝ => (3 : ℝ) ^ (x - 2) + (-1)) = Set.Ioi (-1) :=
  ⟨by norm_num, fun x => Real.rpow_pos_of_pos (by norm_num) x, (premiki 3 2 (-1) 1 (by norm_num) (by norm_num) (by norm_num)).1⟩
/-- Preveri se 5, korak (1): 3ˣ > 0 in asimptota y = 0.
trditev: MAT-SS-2/eksponentna-funkcija#kviz5-korak1
besedilo: »Osnovni graf $3^x$ res ima asimptoto $y = 0$, ker je $3^x > 0$ za vsak $x$.« -/
theorem kviz5_korak1 : Asimptota (fun x => (3 : ℝ) ^ x) 0 ∧ ∀ x : ℝ, 0 < (3 : ℝ) ^ x :=
  ⟨(asim0 3 0 (by norm_num) (by norm_num)).1, kviz5.2.1⟩
/-- Preveri se 5, korak (3): premik za 1 navzdol (tudi grafa 3^(x − 2)) premakne asimptoto z y = 0 na y = −1.
trditev: MAT-SS-2/eksponentna-funkcija#kviz5-korak3
besedilo: »Premik za $1$ navzdol res premakne tudi asimptoto, iz $y = 0$ v $y = -1$.« -/
theorem kviz5_korak3 : Asimptota (fun x => (3 : ℝ) ^ (x - 2)) 0 ∧
    graf (fun x => (3 : ℝ) ^ (x - 2) + -1) = premik 2 (-1) '' graf (fun x => (3 : ℝ) ^ x) ∧
    Asimptota (fun x => (3 : ℝ) ^ (x - 2) + -1) (-1) :=
  ⟨(premik_p 3 2 (by norm_num) (by norm_num)).2.2, (primer4_formula 3 2 (-1) (by norm_num) (by norm_num)).1,
    (primer4_formula 3 2 (-1) (by norm_num) (by norm_num)).2.1⟩
/-- Preveri se 5, korak (4): f(x) > −1, zaloga (−1, ∞).
trditev: MAT-SS-2/eksponentna-funkcija#kviz5-korak4
besedilo: »Ker je $3^{x-2} > 0$, je $f(x) > -1$. Zaloga vrednosti $(-1, \infty)$ je pravilna.« -/
theorem kviz5_korak4 : (∀ x : ℝ, 0 < (3 : ℝ) ^ (x - 2) ∧ (3 : ℝ) ^ (x - 2) + -1 > -1) ∧
    Set.range (fun x : ℝ => (3 : ℝ) ^ (x - 2) + -1) = Set.Ioi (-1) :=
  ⟨fun x => ⟨kviz5.2.1 _, by linarith [kviz5.2.1 (x - 2)]⟩, kviz5.2.2⟩

/-- Preveri se 6: B: 3·2ˣ da 3, 6, 12, 24 (razmerja 2) in pri x = 4 vrednost 48 = 24·2; A ima stalne razlike +3 (naslednja 15) in nima
stalnih razmerij (9/6 ≠ 6/3), C = x² + 3 (3, 4, 7, 12; naslednja 19) nima stalnih razmerij (4/3 ≠ 7/4); 24 + 12 = 36.
trditev: MAT-SS-2/eksponentna-funkcija#kviz6
besedilo: »Funkcija je $3 \cdot 2^x$, zato je pri $x = 4$ vrednost $24 \cdot 2 = 48$.« -/
theorem kviz6 : (3 : ℝ) * 2 ^ (0 : ℝ) = 3 ∧ (3 : ℝ) * 2 ^ (1 : ℝ) = 6 ∧ (3 : ℝ) * 2 ^ (2 : ℝ) = 12 ∧ (3 : ℝ) * 2 ^ (3 : ℝ) = 24 ∧
    (3 : ℝ) * 2 ^ (4 : ℝ) = 48 ∧ (24 : ℝ) * 2 = 48 ∧ (6 : ℝ) / 3 = 2 ∧ (12 : ℝ) / 6 = 2 ∧ (24 : ℝ) / 12 = 2 ∧ (12 : ℝ) + 3 = 15 ∧
    ((0 : ℝ) ^ 2 + 3 = 3 ∧ (1 : ℝ) ^ 2 + 3 = 4 ∧ (2 : ℝ) ^ 2 + 3 = 7 ∧ (3 : ℝ) ^ 2 + 3 = 12 ∧ (4 : ℝ) ^ 2 + 3 = 19) ∧
      (9 : ℝ) / 6 ≠ 6 / 3 ∧ (4 : ℝ) / 3 ≠ 7 / 4 ∧ (24 : ℝ) + 12 = 36 := by
  norm_num
/-- Preveri se 7 in RAČUN: 2,7 < e < 2,8, 2,7² = 7,29, 2,8² = 7,84, zato 7,29 < e² < 7,84 in celi del e² je 7; e² ≈ 7,389.
trditev: MAT-SS-2/eksponentna-funkcija#kviz7
besedilo: »$2{,}7 < e < 2{,}8$, zato je $7{,}29 < e^2 < 7{,}84$.« -/
theorem kviz7 : (2.7 < Real.exp 1 ∧ Real.exp 1 < 2.8) ∧ (2.7 : ℝ) ^ 2 = 7.29 ∧ (2.8 : ℝ) ^ 2 = 7.84 ∧ (7.29 < Real.exp 2 ∧
    Real.exp 2 < 7.84) ∧ ⌊Real.exp 2⌋ = 7 ∧ (7.3885 < Real.exp 2 ∧ Real.exp 2 < 7.3895) := by
  have h1 := Real.exp_one_gt_d9; have h2 := Real.exp_one_lt_d9
  have e2 : Real.exp 2 = Real.exp 1 * Real.exp 1 := by rw [← Real.exp_add]; norm_num
  have hp : 0 < Real.exp 1 := Real.exp_pos 1; have b1 : 7.3885 < Real.exp 2 := by rw [e2]; nlinarith
  have b2 : Real.exp 2 < 7.3895 := by rw [e2]; nlinarith
  refine ⟨⟨by linarith, by linarith⟩, by norm_num, by norm_num, ⟨by linarith, by linarith⟩, ?_, ⟨b1, b2⟩⟩; rw [Int.floor_eq_iff]
  constructor <;> push_cast <;> linarith
/-- RAČUN: exp(1) ≈ 2,71828.
trditev: MAT-SS-2/eksponentna-funkcija#racun-e
besedilo: »$e = 2{,}71828\ldots$« -/
theorem racun_e : 2.718275 < Real.exp 1 ∧ Real.exp 1 < 2.718285 := ⟨by linarith [Real.exp_one_gt_d9], by linarith [Real.exp_one_lt_d9]⟩

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Predpostavke trditve `vecja_osnova` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := vecja_osnova.2.2.2 2 3 1 (by norm_num) (by norm_num)
/-- Predpostavke trditve `presecisca` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := And.intro (presecisca.1 2 (by norm_num)) (presecisca.2 5 (by norm_num))
example := And.intro (((stevilo_e.2.2.2 1).1) (by norm_num)) (((stevilo_e.2.2.2 (-1)).2) (by norm_num))
example := (premik_primer.2.2.2.1) 1 2 0 (by norm_num)

end Evklid.Lekcije.MAT_SS_2.EksponentnaFunkcija
