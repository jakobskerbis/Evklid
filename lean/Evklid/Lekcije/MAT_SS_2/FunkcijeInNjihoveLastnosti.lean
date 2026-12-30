/-
vir: content/lessons/MAT-SS-2/funkcije-in-njihove-lastnosti.md
sha256: c91e377278233d2aa75b38f3b2de6a7422acb5484e3f749dad82bdc3498456e8
Model: funkcija z definicijskim območjem D je par f : ℝ → ℝ, D ⊆ ℝ; Z_f = f '' D; graf je množica točk (x, f(x)), x ∈ D
(`graf`); soda in liha sta `Soda`, `Liha` (−x ∈ D je del pogoja); narašča/pada = StrictMonoOn/StrictAntiOn; injektivna
= InjOn, surjektivna A → B = SurjOn. Enote (ml, €, Ω, °C, J, m) so izpuščene. ≈ je dokazan z mejami zapisanih mest.
Ni v Leanu: risba in simulacija; gole definicije (sestavljena, inverzna funkcija, sodost, lihost, D_f, Z_f); »večina funkcij
ni ne soda ne liha« (dokazana sta zgleda x + 1 in x² + 2x); primeri iz vsakdanjega življenja kot opis (temperatura
juhe, ura na mizi, pečica, mlinček in tehtnica v Kot zgodba); »v praksi na 180 °C« (praktični nasvet); fizikalne
formule kot modeli (dokazano je le izražanje količin); navodila (»Postopek«: določi D_f, reši f(x) = 0, izrazi x),
vprašanja, ponujeni odgovori, točkovanje, tabela simbolov; »D_f = ℝ« pri polinomih (vsak x se sme vstaviti).
Lean: x/0 = 0, zato so pri izražanju iz formul pogoji (t ≠ 0, v ≠ 0, M ≠ 0, …) zapisani kot predpostavke;
√x = 0 za x < 0, zato je D_f = [−4, ∞) pri Primeru 1 zapisano kot pogoj x + 4 ≥ 0. Za x³ + 1 (Preveri se, 6) je
kubični koren `koren 3` (za a < 0 je −(−a)^(1/3)).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.FunkcijeInNjihoveLastnosti

open Real Set Function

/-! ## Pomožno: kubični koren -/

/-- Realni n-ti koren: za a ≥ 0 je a^(1/n), za a < 0 je −(−a)^(1/n). -/
noncomputable def koren (n : ℕ) (a : ℝ) : ℝ :=
  if 0 ≤ a then a ^ ((n : ℝ)⁻¹) else -((-a) ^ ((n : ℝ)⁻¹))

/-- Pomožna trditev (orodje za dokaze v tej datoteki).
pomozno -/
theorem koren_lih_pot {n : ℕ} (hn : Odd n) (a : ℝ) : koren n a ^ n = a := by
  have hn0 : n ≠ 0 := by rintro rfl; exact Nat.not_odd_zero hn
  by_cases ha : 0 ≤ a
  · simp only [koren, ha, ↓reduceIte]; exact Real.rpow_inv_natCast_pow ha hn0
  · have ha' : 0 ≤ -a := le_of_lt (neg_pos.mpr (not_le.mp ha))
    simp only [koren, ha, ↓reduceIte]; rw [hn.neg_pow, Real.rpow_inv_natCast_pow ha' hn0, neg_neg]

example : Odd 3 := ⟨1, rfl⟩

/-! ## Pomožno: graf, sodost, lihost, inverz linearne funkcije -/

/-- Graf funkcije f z definicijskim območjem D: vse točke (x, f(x)) z x ∈ D. -/
def graf (f : ℝ → ℝ) (D : Set ℝ) : Set (ℝ × ℝ) := {p | p.1 ∈ D ∧ p.2 = f p.1}

/-- f je na D soda: za vsak x ∈ D je tudi −x ∈ D in f(−x) = f(x). -/
def Soda (f : ℝ → ℝ) (D : Set ℝ) : Prop := ∀ x ∈ D, -x ∈ D ∧ f (-x) = f x

/-- f je na D liha: za vsak x ∈ D je tudi −x ∈ D in f(−x) = −f(x). -/
def Liha (f : ℝ → ℝ) (D : Set ℝ) : Prop := ∀ x ∈ D, -x ∈ D ∧ f (-x) = -f x

/-- Vrednosti pri a in −a, ki nista ne enaki ne nasprotni, izključita sodost in lihost.
pomozno -/
theorem ni_soda_liha {f : ℝ → ℝ} (a : ℝ) (h : f (-a) ≠ f a) (h' : f (-a) ≠ -f a) :
    ¬ Soda f univ ∧ ¬ Liha f univ := ⟨fun k => h (k a (mem_univ a)).2, fun k => h' (k a (mem_univ a)).2⟩

/-- Edini levi inverz funkcije kx + n (k ≠ 0) je (x − n)/k.
pomozno -/
theorem inverz_lin (k n : ℝ) (hk : k ≠ 0) (g : ℝ → ℝ) :
    (∀ x, g (k * x + n) = x) ↔ ∀ x, g x = (x - n) / k := by
  constructor
  · intro h x
    have := h ((x - n) / k)
    rwa [mul_div_cancel₀ _ hk, sub_add_cancel] at this
  · intro h x; rw [h]; field_simp; ring

/-! ## Uvod in razlaga -/

/-- Babičino pravilo f(x) = 50x + 100 (ml mleka za x palačink). -/
def babica (x : ℕ) : ℕ := 50 * x + 100

/-- Zakaj se tega učimo: f(10) = 600; 600 − 100 = 500, 500 : 50 = 10; 120 ml ne more porabiti (120 − 100 = 20,
20/50 = 0,4 ni naravno število), tj. 600 je v Z_f, 120 ni.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#uvod
besedilo: »Pri babici je $600$ v $Z_f$, $120$ pa ne, kot si videl v uganki.« -/
theorem uvod : babica 10 = 600 ∧ 600 - 100 = 500 ∧ 500 / 50 = 10 ∧ (∀ x : ℕ, babica x = 600 ↔ x = 10) ∧
    ((120:ℝ) - 100) / 50 = 0.4 ∧ (600 ∈ Set.range babica) ∧ (120 ∉ Set.range babica) := by
  refine ⟨rfl, rfl, rfl, fun x => ⟨fun h => by unfold babica at h; omega, fun h => by rw [h]; rfl⟩, by norm_num,
    ⟨10, rfl⟩, ?_⟩
  rintro ⟨x, hx⟩; unfold babica at hx; omega

/-- Uganka: 50x + 100 = 600 ima med naravnimi x edino rešitev 10; pot nazaj: 600 − 100 = 500 = 10 · 50.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#uganka
besedilo: »Odgovor je $10$: od $600\,\mathrm{ml}$ odšteješ $100\,\mathrm{ml}$, ostane $500\,\mathrm{ml}$, to je $10$ palačink po $50\,\mathrm{ml}$.« -/
theorem uganka : (∀ x : ℕ, babica x = 600 ↔ x = 10) ∧ (600:ℤ) - 100 = 500 ∧ (500:ℤ) = 10 * 50 := by
  refine ⟨fun x => ?_, by norm_num, by norm_num⟩
  unfold babica; omega

/-- Uganka: 120 ml bi pomenilo 0,4 palačinke, kar ni naravno število.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#uganka-120
besedilo: »Ne: $120 - 100 = 20$, to je le $0{,}4$ palačinke.« -/
theorem uganka_120 : (120:ℝ) - 100 = 20 ∧ (∀ x : ℝ, 50 * x + 100 = 120 ↔ x = 0.4) ∧ ¬ ∃ x : ℕ, babica x = 120 := by
  refine ⟨by norm_num, fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ?_⟩
  rintro ⟨x, hx⟩; unfold babica at hx; omega

/-- Razlaga, funkcija: množica točk G nad D priredi vsakemu x ∈ D natanko en y natanko tedaj, ko je nad D graf neke
funkcije f (y = f(x)).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#natanko-eno
besedilo: »Funkcija $f$ vsakemu številu $x$ iz neke množice priredi **natanko eno** število $f(x)$.« -/
theorem natanko_eno (G : Set (ℝ × ℝ)) (D : Set ℝ) :
    (∀ x ∈ D, ∃! y, (x, y) ∈ G) ↔ ∃ f : ℝ → ℝ, ∀ x ∈ D, ∀ y, (x, y) ∈ G ↔ y = f x := by
  classical
  constructor
  · intro h
    choose! f hf using h
    exact ⟨f, fun x hx y => ⟨fun hy => (hf x hx).2 y hy, fun hy => by rw [hy]; exact (hf x hx).1⟩⟩
  · rintro ⟨f, hf⟩ x hx
    exact ⟨f x, (hf x hx _).2 rfl, fun y hy => (hf x hx y).1 hy⟩
/-- Predpostavke trditve `natanko_eno` se dajo izpolniti (graf y = x² nad ℝ). -/
example := (natanko_eno {p | p.2 = p.1 ^ 2} univ).2 ⟨fun x => x ^ 2, fun _ _ _ => Iff.rfl⟩ 3 (mem_univ 3)

/-- Definicijsko območje: pri 1/(x − 2) mora biti x − 2 ≠ 0, tj. D_f = R \ {2}.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#d-ulomek
besedilo: »Pri $\dfrac{1}{x - 2}$ je zato $D_f = \mathbb{R} \setminus \{2\}$.« -/
theorem D_ulomek (x : ℝ) : x - 2 ≠ 0 ↔ x ≠ 2 := by rw [Ne, sub_eq_zero]

/-- Zaloga vrednosti: x² ima D_f = R, Z_f = [0, ∞).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#z-kvadrat
besedilo: »Funkcija $f(x) = x^2$ ima $D_f = \mathbb{R}$, a $Z_f = [0, \infty)$, ker kvadrat ni nikoli negativen.« -/
theorem Z_kvadrat : Set.range (fun x : ℝ => x ^ 2) = Set.Ici 0 := by
  ext y; constructor
  · rintro ⟨x, rfl⟩; exact sq_nonneg x
  · intro hy; exact ⟨√y, Real.sq_sqrt hy⟩

/-- Ničla: presečišča grafa z osjo x so natanko točke (x, 0), kjer je x ∈ D ničla.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#nicla-graf
besedilo: »**Ničla** je tisti $x$, pri katerem je $f(x) = 0$. Tam graf seka os $x$.« -/
theorem nicla_graf (f : ℝ → ℝ) (D : Set ℝ) :
    graf f D ∩ {p | p.2 = 0} = (fun x => (x, 0)) '' {x | x ∈ D ∧ f x = 0} := by
  ext ⟨a, b⟩; constructor
  · rintro ⟨⟨ha, hb⟩, h0⟩
    simp only [Set.mem_ofPred_eq] at h0 hb ha
    exact ⟨a, ⟨ha, by rw [← hb, h0]⟩, by rw [h0]⟩
  · rintro ⟨x, ⟨hx, h0⟩, e⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    exact ⟨⟨hx, h0.symm⟩, rfl⟩

/-- Naraščanje: babičino mleko s številom palačink narašča.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#babica-narasca
besedilo: »Babičino mleko s številom palačink narašča.« -/
theorem babica_narasca : StrictMono babica := fun _ _ h => by unfold babica; omega

/-- Simetrija (tabela): (±1)² = 1, (±2)² = 4, (±3)² = 9 (enaki), (±1)³ = ±1, (±2)³ = ±8, (±3)³ = ±27 (nasprotni).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#tabela
besedilo: »| $1$ in $-1$ | $1$ in $1$ | $1$ in $-1$ | | $2$ in $-2$ | $4$ in $4$ | $8$ in $-8$ | | $3$ in $-3$ | $9$ in $9$ | $27$ in $-27$ |« -/
theorem tabela : ((1:ℝ) ^ 2 = 1 ∧ (-1:ℝ) ^ 2 = 1 ∧ (2:ℝ) ^ 2 = 4 ∧ (-2:ℝ) ^ 2 = 4 ∧ (3:ℝ) ^ 2 = 9 ∧ (-3:ℝ) ^ 2 = 9) ∧
    ((1:ℝ) ^ 3 = 1 ∧ (-1:ℝ) ^ 3 = -1 ∧ (2:ℝ) ^ 3 = 8 ∧ (-2:ℝ) ^ 3 = -8 ∧ (3:ℝ) ^ 3 = 27 ∧ (-3:ℝ) ^ 3 = -27) := by
  norm_num

/-- Simetrija: x + 1 ni ne soda ne liha (f(−1) = 0, f(1) = 2).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#x-plus-1
besedilo: »ne soda ne liha, na primer $f(x) = x + 1$.« -/
theorem x_plus_1 : ¬ (∀ x : ℝ, (-x) + 1 = x + 1) ∧ ¬ (∀ x : ℝ, (-x) + 1 = -(x + 1)) ∧
    ((-1:ℝ) + 1 = 0 ∧ (1:ℝ) + 1 = 2) := by
  refine ⟨fun h => by have := h 1; norm_num at this, fun h => by have := h 1; norm_num at this, by norm_num⟩

/-- Premisli: |x| in x⁴ sta sodi (|−x| = |x|, (−x)⁴ = x⁴); splošno so sode potence sode, lihe lihe funkcije.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#sode-lihe
besedilo: »Obe sta sodi. $|-x| = |x|$ in $(-x)^4 = x^4$, ker sodo število minusov da plus. Iz tabele vidiš splošno: sode potence so sode funkcije, lihe potence lihe.« -/
theorem sode_lihe (x : ℝ) (n : ℕ) : |(-x)| = |x| ∧ (-x) ^ 4 = x ^ 4 ∧ (Even n → (-x) ^ n = x ^ n) ∧
    (Odd n → (-x) ^ n = -x ^ n) :=
  ⟨abs_neg x, by ring, fun h => h.neg_pow x, fun h => h.neg_pow x⟩

/-- Predpostavki v trditvi `sode_lihe` se dasta izpolniti (n = 2 in n = 3). -/
example := And.intro ((sode_lihe 5 2).2.2.1 (by decide)) ((sode_lihe 5 3).2.2.2 (by decide))

/-- Injektivnost: x³ je injektivna, x² na R ni (2 in −2 dasta 4).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#injektivnost
besedilo: »Funkcija $x^3$ je injektivna, $x^2$ na $\mathbb{R}$ ni.« -/
theorem injektivnost : Injective (fun x : ℝ => x ^ 3) ∧ ¬ Injective (fun x : ℝ => x ^ 2) :=
  ⟨(Odd.strictMono_pow (⟨1, rfl⟩ : Odd 3)).injective,
    fun h => by have := @h 2 (-2) (by norm_num); norm_num at this⟩

/-- Injektivnost na grafu: f je na D injektivna natanko tedaj, ko vsaka vodoravnica y = b seka graf največ enkrat.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#vodoravnica-inj
besedilo: »Funkcija je **injektivna**, če različnima $x_1 \ne x_2$ vedno pripadata različni vrednosti $f(x_1) \ne f(x_2)$. Na grafu: vsaka vodoravna premica seka graf največ enkrat.« -/
theorem vodoravnica_inj (f : ℝ → ℝ) (D : Set ℝ) :
    ((∀ x₁ ∈ D, ∀ x₂ ∈ D, x₁ ≠ x₂ → f x₁ ≠ f x₂) ↔ InjOn f D) ∧
    (InjOn f D ↔ ∀ b, (graf f D ∩ {p | p.2 = b}).Subsingleton) := by
  refine ⟨⟨fun h x hx y hy e => by_contra fun n => h x hx y hy n e, fun h x hx y hy n e => n (h hx hy e)⟩, ?_, ?_⟩
  · rintro h b ⟨a, c⟩ ⟨⟨ha, hc⟩, hb⟩ ⟨a', c'⟩ ⟨⟨ha', hc'⟩, hb'⟩
    simp only [Set.mem_ofPred_eq] at ha hc hb ha' hc' hb'
    rw [hb, hb', h ha ha' (by rw [← hc, ← hc', hb, hb'])]
  · intro h x hx y hy e
    exact congrArg Prod.fst (h (f x) (show (x, f x) ∈ _ from ⟨⟨hx, rfl⟩, rfl⟩) (show (y, f x) ∈ _ from ⟨⟨hy, e⟩, rfl⟩))
/-- Predpostavke trditve `vodoravnica_inj` se dajo izpolniti (f(x) = x, 1 ≠ 2). -/
example := (vodoravnica_inj (fun x => x) univ).1.2 (fun _ _ _ _ h => h) 1 (mem_univ 1) 2 (mem_univ 2) (by norm_num)

/-- Injektivnost in Ustno vprašanje 1: funkcija, ki na celem D_f narašča (ali pada), je injektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#monotona-injektivna
besedilo: »Funkcija, ki na celem $D_f$ narašča (ali pada), je vedno injektivna.« -/
theorem monotona_injektivna {f : ℝ → ℝ} {D : Set ℝ} :
    (StrictMonoOn f D → InjOn f D) ∧ (StrictAntiOn f D → InjOn f D) :=
  ⟨fun h => h.injOn, fun h => h.injOn⟩
/-- Predpostavke trditve `monotona_injektivna` se dajo izpolniti (x + 1 in −x na ℝ). -/
example := And.intro
  ((monotona_injektivna (f := (fun x => x + 1)) (D := univ)).1 (fun _ _ _ _ h => by simp only; linarith))
  ((monotona_injektivna (f := (fun x => -x)) (D := univ)).2 (fun _ _ _ _ h => by simp only; linarith))

/-- Razlaga, f : A → B: vse vrednosti ležijo v B natanko tedaj, ko je Z_f ⊆ B; Z_f ni nujno ves B (x² kot ℝ → ℝ).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#zaloga-v-b
besedilo: »Vse vrednosti funkcije ležijo v $B$, zato je $Z_f$ del množice $B$. Ni pa nujno, da je to vsa množica $B$.« -/
theorem zaloga_v_B (f : ℝ → ℝ) (A B : Set ℝ) : ((∀ x ∈ A, f x ∈ B) ↔ f '' A ⊆ B) ∧
    ((fun x : ℝ => x ^ 2) '' univ ⊆ univ ∧ (fun x : ℝ => x ^ 2) '' univ ≠ univ) := by
  refine ⟨image_subset_iff.symm, subset_univ _, fun h => ?_⟩
  obtain ⟨x, _, hx⟩ := h.symm ▸ mem_univ (-1:ℝ)
  have := sq_nonneg x; simp only at hx; linarith
/-- Predpostavke trditve `zaloga_v_B` se dajo izpolniti (x + 1 : [0, ∞) → [1, ∞)). -/
example := (zaloga_v_B (fun x => x + 1) (Ici 0) (Ici 1)).1.1 (fun x hx => by simp only [mem_Ici] at *; linarith)

/-- Surjektivna f : A → B: Z_f = B ⇔ vsak y ∈ B je vrednost za vsaj en x ∈ A ⇔ vsaka vodoravnica y = b, b ∈ B, seka
graf vsaj enkrat.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#surjektivna-graf
besedilo: »Funkcija $f\colon A \to B$ je **surjektivna**, če je $Z_f = B$: vsak $y \in B$ je vrednost $f(x)$ za vsaj en $x \in A$. Na grafu: vsaka vodoravna premica $y = b$ z $b \in B$ seka graf vsaj enkrat.« -/
theorem surjektivna_graf (f : ℝ → ℝ) (A B : Set ℝ) (h : MapsTo f A B) :
    (f '' A = B ↔ ∀ y ∈ B, ∃ x ∈ A, f x = y) ∧ (f '' A = B ↔ ∀ b ∈ B, (graf f A ∩ {p | p.2 = b}).Nonempty) := by
  have e : f '' A = B ↔ ∀ y ∈ B, ∃ x ∈ A, f x = y :=
    ⟨fun e y hy => by rw [← e] at hy; exact hy, fun k => subset_antisymm h.image_subset k⟩
  refine ⟨e, e.trans (forall₂_congr fun b _ => ⟨?_, ?_⟩)⟩
  · rintro ⟨x, hx, k⟩; exact ⟨(x, b), ⟨hx, k.symm⟩, rfl⟩
  · rintro ⟨⟨a, c⟩, ⟨ha, hc⟩, hb⟩; exact ⟨a, ha, hc.symm.trans hb⟩

/-- Pomožna trditev: x + 1 slika [0, ∞) na [1, ∞).
pomozno -/
theorem plus1_na : MapsTo (fun x : ℝ => x + 1) (Ici 0) (Ici 1) ∧ (fun x : ℝ => x + 1) '' Ici 0 = Ici 1 := by
  have m : MapsTo (fun x : ℝ => x + 1) (Ici 0) (Ici 1) := fun x hx => by simp only [mem_Ici] at *; linarith
  refine ⟨m, subset_antisymm m.image_subset fun y hy => ⟨y - 1, ?_, by simp⟩⟩
  simp only [mem_Ici] at *; linarith
/-- Predpostavke trditve `surjektivna_graf` se dajo izpolniti (x + 1 : [0, ∞) → [1, ∞)). -/
example := (surjektivna_graf (fun x => x + 1) (Ici 0) (Ici 1) plus1_na.1).1.1 plus1_na.2 5 (by simp [mem_Ici])

/-- Bijektivna f : A → B: injektivna in surjektivna ⇔ vsak y ∈ B je vrednost natanko enega x ∈ A ⇔ vsaka vodoravnica
y = b, b ∈ B, seka graf natanko enkrat.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#bijektivna-graf
besedilo: »Funkcija je **bijektivna**, če je injektivna in surjektivna: vsak $y \in B$ je vrednost natanko enega $x \in A$. Vsaka taka vodoravna premica seka graf natanko enkrat.« -/
theorem bijektivna_graf (f : ℝ → ℝ) (A B : Set ℝ) (h : MapsTo f A B) :
    ((InjOn f A ∧ f '' A = B) ↔ ∀ y ∈ B, ∃! x, x ∈ A ∧ f x = y) ∧
    ((InjOn f A ∧ f '' A = B) ↔ ∀ b ∈ B, ∃! p, p ∈ graf f A ∩ {p | p.2 = b}) := by
  have e : (InjOn f A ∧ f '' A = B) ↔ ∀ y ∈ B, ∃! x, x ∈ A ∧ f x = y := by
    constructor
    · rintro ⟨i, s⟩ y hy
      obtain ⟨x, hx, hxy⟩ := ((surjektivna_graf f A B h).1.1 s) y hy
      exact ⟨x, ⟨hx, hxy⟩, fun z hz => i hz.1 hx (hz.2.trans hxy.symm)⟩
    · intro k
      refine ⟨fun x hx z hz hxz => (k _ (h hx)).unique ⟨hx, rfl⟩ ⟨hz, hxz.symm⟩, (surjektivna_graf f A B h).1.2 ?_⟩
      intro y hy; obtain ⟨x, hx, _⟩ := k y hy; exact ⟨x, hx⟩
  refine ⟨e, e.trans (forall₂_congr fun b _ => ⟨?_, ?_⟩)⟩
  · rintro ⟨x, ⟨hx, k⟩, u⟩
    refine ⟨(x, b), ⟨⟨hx, k.symm⟩, rfl⟩, ?_⟩
    rintro ⟨a, c⟩ ⟨⟨ha, hc⟩, hb⟩
    have hb' : c = b := hb
    rw [hb', u a ⟨ha, hc.symm.trans hb⟩]
  · rintro ⟨⟨a, c⟩, ⟨⟨ha, hc⟩, hb⟩, u⟩
    refine ⟨a, ⟨ha, hc.symm.trans hb⟩, fun z hz => ?_⟩
    exact congrArg Prod.fst (u (z, b) ⟨⟨hz.1, hz.2.symm⟩, rfl⟩)
/-- Predpostavke trditve `bijektivna_graf` se dajo izpolniti (x + 1 : [0, ∞) → [1, ∞)). -/
example := (bijektivna_graf (fun x => x + 1) (Ici 0) (Ici 1) plus1_na.1).1.1
  ⟨fun a _ b _ h => by simpa using h, plus1_na.2⟩ 5 (by simp [mem_Ici])

/-- Surjektivnost: babičina funkcija N → N je injektivna, surjektivna pa ne (120 ni vrednost).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#babica-surj
besedilo: »Babičina funkcija $f\colon \mathbb{N} \to \mathbb{N}$ je injektivna, surjektivna pa ne, ker vrednosti $120$ ne doseže.« -/
theorem babica_surj : Injective babica ∧ ¬ Surjective babica :=
  ⟨babica_narasca.injective, fun h => by obtain ⟨x, hx⟩ := h 120; unfold babica at hx; omega⟩

/-- Surjektivnost: x² kot R → R ni injektivna ne surjektivna (−1 ni vrednost); kot R → [0, ∞) ni injektivna,
je surjektivna; kot [0, ∞) → [0, ∞) je injektivna, surjektivna in bijektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#kvadrat-abc
besedilo: »$\mathbb{R} \to \mathbb{R}$: ni injektivna, ni surjektivna ($-1$ ni vrednost), ni bijektivna; - $\mathbb{R} \to [0, \infty)$: ni injektivna, je surjektivna, ni bijektivna; - $[0, \infty) \to [0, \infty)$: je injektivna, surjektivna in bijektivna.« -/
theorem kvadrat_ABC :
    (¬ InjOn (fun x : ℝ => x ^ 2) univ ∧ ¬ SurjOn (fun x : ℝ => x ^ 2) univ univ) ∧
    (¬ InjOn (fun x : ℝ => x ^ 2) univ ∧ SurjOn (fun x : ℝ => x ^ 2) univ (Ici 0)) ∧
    BijOn (fun x : ℝ => x ^ 2) (Ici 0) (Ici 0) := by
  have ni : ¬ InjOn (fun x : ℝ => x ^ 2) univ := fun h => by
    have := h (mem_univ 2) (mem_univ (-2)) (by norm_num); norm_num at this
  have surj : SurjOn (fun x : ℝ => x ^ 2) (Ici 0) (Ici 0) := fun y hy =>
    ⟨√y, Real.sqrt_nonneg y, Real.sq_sqrt hy⟩
  refine ⟨⟨ni, fun h => ?_⟩, ⟨ni, fun y hy => ?_⟩, ⟨fun x _ => sq_nonneg x, ?_, surj⟩⟩
  · obtain ⟨x, _, hx⟩ := h (mem_univ (-1)); have := sq_nonneg x; simp only at hx; linarith
  · obtain ⟨x, _, hx⟩ := surj hy; exact ⟨x, mem_univ x, hx⟩
  · exact (pow_left_strictMonoOn₀ (by norm_num)).injOn

/-- Surjektivnost: x³ je kot R → R bijektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#kub-bijektivna
besedilo: »Funkcija $x^3$ je kot $\mathbb{R} \to \mathbb{R}$ bijektivna.« -/
theorem kub_bijektivna : Bijective (fun x : ℝ => x ^ 3) :=
  ⟨injektivnost.1, fun y => ⟨koren 3 y, koren_lih_pot ⟨1, rfl⟩ y⟩⟩

/-- Surjektivnost: kot f : A → Z_f je vsaka funkcija surjektivna, injektivna pa bijektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#na-zalogo
besedilo: »Če za $B$ vzamemo zalogo vrednosti $Z_f$, je vsaka funkcija surjektivna. Zato je vsaka injektivna funkcija kot $f\colon D_f \to Z_f$ bijektivna.« -/
theorem na_zalogo {α β : Type*} (f : α → β) : Surjective (rangeFactorization f) ∧
    (Injective f → Bijective (rangeFactorization f)) :=
  ⟨rangeFactorization_surjective, fun h => ⟨fun _ _ hab => h (congrArg Subtype.val hab), rangeFactorization_surjective⟩⟩
/-- Predpostavke trditve `na_zalogo` se dajo izpolniti (babičina funkcija). -/
example := (na_zalogo babica).2 babica_narasca.injective

/-- Sestavljena funkcija: (g ∘ f)(x) = g(f(x)).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#sestavljena
besedilo: »$(g \circ f)(x) = g(f(x))$« -/
theorem sestavljena {α β γ : Type*} (f : α → β) (g : β → γ) (x : α) : (g ∘ f) x = g (f x) := rfl

/-- Inverzna funkcija: levo obratna funkcija obstaja natanko za injektivno f; za injektivno f : A → Z_f obstaja
f⁻¹ : Z_f → A z f⁻¹(f(x)) = x za vsak x ∈ A in f(f⁻¹(y)) = y za vsak y ∈ Z_f.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#inverz-obstaja
besedilo: »Funkcija $f$ ima inverzno funkcijo $f^{-1}$ natanko takrat, ko je injektivna.« -/
theorem inverz_obstaja {α β : Type*} [Nonempty α] (f : α → β) : (Injective f ↔ HasLeftInverse f) ∧
    (Injective f → ∃ g : Set.range f → α, LeftInverse g (rangeFactorization f) ∧
      Function.RightInverse g (rangeFactorization f)) :=
  ⟨injective_iff_hasLeftInverse, fun h => bijective_iff_has_inverse.mp ((na_zalogo f).2 h)⟩
/-- Predpostavke trditve `inverz_obstaja` se dajo izpolniti (babičina funkcija). -/
example := (inverz_obstaja (α := ℕ) (β := ℕ) babica).2 babica_narasca.injective

/-- Inverzna funkcija: funkcija g, ki iz f(x) = y vrne g(y) = x (za vsak x ∈ D), obstaja natanko takrat, ko je f na D
injektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#inverz-natanko
besedilo: »če je $f(x) = y$, je $f^{-1}(y) = x$. Obstaja natanko takrat, ko je $f$ injektivna, sicer ne bi vedel, kateri $x$ vrniti.« -/
theorem inverz_natanko (f : ℝ → ℝ) (D : Set ℝ) :
    (∃ g : ℝ → ℝ, ∀ x ∈ D, ∀ y, f x = y → g y = x) ↔ InjOn f D := by
  constructor
  · rintro ⟨g, hg⟩ x hx z hz e
    rw [← hg x hx _ rfl, ← hg z hz _ rfl, e]
  · intro h
    exact ⟨invFunOn f D, fun x hx y e => by rw [← e]; exact h.leftInvOn_invFunOn hx⟩

/-- Inverzna funkcija babičinega pravila (na ℝ): edina funkcija, ki 50x + 100 vrne v x, je (x − 100)/50.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#babica-inverz-predpis
besedilo: »$$f^{-1}(x) = \frac{x - 100}{50}$$« -/
theorem babica_inverz_predpis (g : ℝ → ℝ) : (∀ x, g (50 * x + 100) = x) ↔ ∀ x, g x = (x - 100) / 50 :=
  inverz_lin 50 100 (by norm_num) g

/-- Inverzna funkcija za babico (na realnih številih): f(x) = 50x + 100 ima inverz f⁻¹(x) = (x − 100)/50:
f⁻¹(f(x)) = x in f(f⁻¹(x)) = x za vsak x; iz y = 50x + 100 sledi x = (y − 100)/50; graf: (a, b) na grafu f ⇔
(b, a) na grafu f⁻¹.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#babica-inverz
besedilo: »Za babico: $y = 50x + 100$, torej $x = \dfrac{y - 100}{50}$, in $$f^{-1}(x) = \frac{x - 100}{50}$$« -/
theorem babica_inverz (x y a b : ℝ) :
    LeftInverse (fun x : ℝ => (x - 100) / 50) (fun x : ℝ => 50 * x + 100) ∧
    Function.RightInverse (fun x : ℝ => (x - 100) / 50) (fun x : ℝ => 50 * x + 100) ∧
    (50 * x + 100 - 100) / 50 = x ∧ 50 * ((x - 100) / 50) + 100 = x ∧ (y = 50 * x + 100 ↔ x = (y - 100) / 50) ∧
    (b = 50 * a + 100 ↔ a = (b - 100) / 50) := by
  refine ⟨fun x => by ring, fun x => by ring, by ring, by ring, ⟨fun h => by rw [h]; ring, fun h => by rw [h]; ring⟩,
    ⟨fun h => by rw [h]; ring, fun h => by rw [h]; ring⟩⟩

/-- Točka q je zrcalna slika točke p čez premico y = x: razpolovišče leži na premici, zveznica je pravokotna nanjo
(skalarni produkt s smerjo (1, 1) je 0). -/
def ZrcalnaYX (p q : ℝ × ℝ) : Prop := (p.1 + q.1) / 2 = (p.2 + q.2) / 2 ∧ (q.1 - p.1) * 1 + (q.2 - p.2) * 1 = 0

/-- Zrcalna slika točke (a, b) čez premico y = x je natanko (b, a).
pomozno -/
theorem zrcalna_yx (p q : ℝ × ℝ) : ZrcalnaYX p q ↔ q = (p.2, p.1) := by
  obtain ⟨a, b⟩ := p; obtain ⟨c, d⟩ := q
  simp only [ZrcalnaYX, Prod.mk.injEq]
  constructor
  · rintro ⟨h, k⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; constructor <;> ring

/-- Inverzna funkcija g funkcije f na D (g(f(x)) = x, definirana na Z_f): Z_g = D_f, njen graf so natanko zrcalne slike
točk grafa f čez y = x; točka (a, b) postane (b, a).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#inverz-graf
besedilo: »Definicijsko območje in zaloga vrednosti se zamenjata: $D_{f^{-1}} = Z_f$ in $Z_{f^{-1}} = D_f$. Graf $f^{-1}$ je zrcalna slika grafa $f$ čez premico $y = x$, ker vsaka točka $(a, b)$ postane $(b, a)$.« -/
theorem inverz_graf (f g : ℝ → ℝ) (D Dg : Set ℝ) (hD : ∀ y, y ∈ Dg ↔ ∃ x ∈ D, f x = y) (h : ∀ x ∈ D, g (f x) = x) :
    Dg = f '' D ∧ g '' Dg = D ∧ graf g Dg = {q | ∃ p ∈ graf f D, ZrcalnaYX p q} ∧
    ∀ a b, (a, b) ∈ graf f D ↔ (b, a) ∈ graf g Dg := by
  have e : Dg = f '' D := by ext y; exact hD y
  have t : ∀ a b, (a, b) ∈ graf f D ↔ (b, a) ∈ graf g Dg := by
    intro a b; subst e; constructor
    · rintro ⟨ha, hb⟩
      simp only at ha hb
      exact ⟨⟨a, ha, hb.symm⟩, by simp only [hb]; exact (h a ha).symm⟩
    · rintro ⟨⟨x, hx, hb⟩, ha⟩
      simp only at ha hb
      rw [← hb, h x hx] at ha; subst ha; exact ⟨hx, hb.symm⟩
  refine ⟨e, ?_, ?_, t⟩
  · subst e; ext x; constructor
    · rintro ⟨_, ⟨z, hz, rfl⟩, rfl⟩; rw [h z hz]; exact hz
    · intro hx; exact ⟨f x, ⟨x, hx, rfl⟩, h x hx⟩
  · ext ⟨c, d⟩; constructor
    · intro k; exact ⟨(d, c), (t d c).2 k, (zrcalna_yx _ _).2 rfl⟩
    · rintro ⟨⟨a, b⟩, k, z⟩
      rw [(zrcalna_yx _ _).1 z]; exact (t a b).1 k

/-- Pomožna trditev: x − 1 je na [1, ∞) obrat funkcije x + 1 z [0, ∞).
pomozno -/
theorem plus1_minus1 : (∀ y, y ∈ Ici (1:ℝ) ↔ ∃ x ∈ Ici (0:ℝ), (fun x => x + 1) x = y) ∧
    ∀ x ∈ Ici (0:ℝ), (fun x : ℝ => x - 1) ((fun x : ℝ => x + 1) x) = x :=
  ⟨fun y => by rw [← plus1_na.2]; rfl, fun x _ => by simp⟩
/-- Predpostavke trditve `inverz_graf` se dajo izpolniti (x + 1 na [0, ∞)). -/
example := inverz_graf (fun x => x + 1) (fun x => x - 1) (Ici 0) (Ici 1) plus1_minus1.1 plus1_minus1.2

/-- Inverzna funkcija: D_{f⁻¹} = Z_f in Z_{f⁻¹} = D_f; inverz bijektivne funkcije A → B je bijektiven B → A.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#inverz-bij
besedilo: »Inverzna funkcija bijektivne funkcije $f\colon A \to B$ je $f^{-1}\colon B \to A$ in je spet bijektivna.« -/
theorem inverz_bij {α β : Type*} {f : α → β} {g : β → α} {A : Set α} {B : Set β} (hf : BijOn f A B)
    (hinv : InvOn g f A B) : BijOn g B A ∧ f '' A = B ∧ g '' B = A :=
  ⟨hf.symm hinv.symm, hf.image_eq, (hf.symm hinv.symm).image_eq⟩
/-- Predpostavke trditve `inverz_bij` se dajo izpolniti. -/
example : BijOn (fun x : ℝ => x) univ univ ∧ InvOn (fun x : ℝ => x) (fun x : ℝ => x) univ univ :=
  ⟨bijOn_id univ, ⟨fun _ _ => rfl, fun _ _ => rfl⟩⟩
/-- Predpostavke trditve `inverz_bij` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : BijOn (fun x : ℝ => x) univ univ ∧ InvOn (fun x : ℝ => x) (fun x : ℝ => x) univ univ :=
    ⟨bijOn_id univ, ⟨fun _ _ => rfl, fun _ _ => rfl⟩⟩
  inverz_bij (hf := w.1) (hinv := w.2)

/-- Premisli: na R x² nima inverzne (4 = f(2) = f(−2)); na [0, ∞) je inverzna √x.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#premisli-kvadrat
besedilo: »Na $\mathbb{R}$ vrednost $4$ dobiš iz $2$ in iz $-2$, zato $f^{-1}(4)$ ni enolično. Na $[0, \infty)$ funkcija narašča in je injektivna. Inverzna je $\sqrt{x}$, saj je koren po definiciji nenegativen.« -/
theorem premisli_kvadrat : (∀ x : ℝ, x ^ 2 = 4 ↔ x = 2 ∨ x = -2) ∧ StrictMonoOn (fun x : ℝ => x ^ 2) (Ici 0) ∧
    InjOn (fun x : ℝ => x ^ 2) (Ici 0) ∧ InvOn (fun x : ℝ => √x) (fun x : ℝ => x ^ 2) (Ici 0) (Ici 0) := by
  have m : StrictMonoOn (fun x : ℝ => x ^ 2) (Ici 0) := pow_left_strictMonoOn₀ (by norm_num)
  refine ⟨fun x => ?_, m, m.injOn, ⟨fun x hx => Real.sqrt_sq hx, fun y hy => Real.sq_sqrt hy⟩⟩
  rw [show (4:ℝ) = 2 ^ 2 by norm_num, sq_eq_sq_iff_eq_or_eq_neg]

/-! ## Izražanje neznanke iz formule -/

/-- Izražanje: v = s/t ⇔ t = s/v (t, v ≠ 0); n = m/M ⇔ m = n · M (M ≠ 0); c = n/V ⇔ V = n/c (V, c ≠ 0).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#izrazanje
besedilo: »Hitrost $v = \dfrac{s}{t}$: pomnožimo s $t$ in delimo z $v$, zato $t = \dfrac{s}{v}$. - Množina snovi $n = \dfrac{m}{M}$: pomnožimo z molsko maso $M$, zato $m = n \cdot M$. - Koncentracija $c = \dfrac{n}{V}$: pomnožimo z $V$ in delimo s $c$, zato $V = \dfrac{n}{c}$.« -/
theorem izrazanje (s t v m M n c V : ℝ) (ht : t ≠ 0) (hv : v ≠ 0) (hM : M ≠ 0) (hV : V ≠ 0) (hc : c ≠ 0) :
    (v = s / t ↔ t = s / v) ∧ (n = m / M ↔ m = n * M) ∧ (c = n / V ↔ V = n / c) := by
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩⟩
  · have hs : s ≠ 0 := by rintro rfl; rw [zero_div] at h; exact hv h
    rw [h]; field_simp
  · have hs : s ≠ 0 := by rintro rfl; rw [zero_div] at h; exact ht h
    rw [h]; field_simp
  · rw [h]; field_simp
  · rw [h]; field_simp
  · have hn : n ≠ 0 := by rintro rfl; rw [zero_div] at h; exact hc h
    rw [h]; field_simp
  · have hn : n ≠ 0 := by rintro rfl; rw [zero_div] at h; exact hV h
    rw [h]; field_simp
/-- Predpostavke trditve `izrazanje` se dajo izpolniti. -/
example : (1:ℝ) ≠ 0 := one_ne_zero
/-- Predpostavke trditve `izrazanje` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1:ℝ) ≠ 0 := one_ne_zero
  izrazanje (ht := w) (hv := w) (hM := w) (hV := w) (hc := w)

/-- Izražanje časa: v = s/t ⇔ t = s/v (t, v ≠ 0).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#izrazi-t
besedilo: »Hitrost $v = \dfrac{s}{t}$: pomnožimo s $t$ in delimo z $v$, zato $t = \dfrac{s}{v}$.« -/
theorem izrazi_t (s t v : ℝ) (ht : t ≠ 0) (hv : v ≠ 0) : v = s / t ↔ t = s / v :=
  (izrazanje s t v 1 1 1 1 1 ht hv one_ne_zero one_ne_zero one_ne_zero).1
/-- Predpostavke trditve `izrazi_t` se dajo izpolniti. -/
example := izrazi_t 10 2 5 (by norm_num) (by norm_num)

/-- Izražanje mase: n = m/M ⇔ m = n · M (M ≠ 0).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#izrazi-m
besedilo: »Množina snovi $n = \dfrac{m}{M}$: pomnožimo z molsko maso $M$, zato $m = n \cdot M$.« -/
theorem izrazi_m (n m M : ℝ) (hM : M ≠ 0) : n = m / M ↔ m = n * M :=
  (izrazanje 1 1 1 m M n 1 1 one_ne_zero one_ne_zero hM one_ne_zero one_ne_zero).2.1
/-- Predpostavke trditve `izrazi_m` se dajo izpolniti. -/
example := izrazi_m 2 36 18 (by norm_num)

/-- Izražanje prostornine: c = n/V ⇔ V = n/c (V, c ≠ 0).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#izrazi-v
besedilo: »Koncentracija $c = \dfrac{n}{V}$: pomnožimo z $V$ in delimo s $c$, zato $V = \dfrac{n}{c}$.« -/
theorem izrazi_V (n c V : ℝ) (hV : V ≠ 0) (hc : c ≠ 0) : c = n / V ↔ V = n / c :=
  (izrazanje 1 1 1 1 1 n c V one_ne_zero one_ne_zero one_ne_zero hV hc).2.2
/-- Predpostavke trditve `izrazi_V` se dajo izpolniti. -/
example := izrazi_V 6 3 2 (by norm_num) (by norm_num)

/-- Izražanje: E_k = mv²/2 ⇔ v = √(2E_k/m) (m > 0, E_k ≥ 0, v ≥ 0: vzamemo pozitivni koren).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#izrazanje-v
besedilo: »Kinetična energija $E_k = \dfrac{mv^2}{2}$: pomnožimo z $2$, delimo z $m$ in korenimo, $v = \sqrt{\dfrac{2E_k}{m}}$. Vzamemo le pozitivni koren, ker je $v$ tu velikost hitrosti.« -/
theorem izrazanje_v (E m v : ℝ) (hm : 0 < m) (hE : 0 ≤ E) (hv : 0 ≤ v) : E = m * v ^ 2 / 2 ↔ v = √(2 * E / m) := by
  constructor
  · intro h; rw [h, show 2 * (m * v ^ 2 / 2) / m = v ^ 2 by field_simp, Real.sqrt_sq hv]
  · intro h; rw [h, Real.sq_sqrt (by positivity)]; field_simp
/-- Predpostavke trditve `izrazanje_v` se dajo izpolniti. -/
example : (0:ℝ) < 8 ∧ (0:ℝ) ≤ 100 ∧ (0:ℝ) ≤ 5 := by norm_num
/-- Predpostavke trditve `izrazanje_v` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 8 ∧ (0:ℝ) ≤ 100 ∧ (0:ℝ) ≤ 5 := by norm_num
  izrazanje_v (hm := w.1) (hE := w.2.1) (hv := w.2.2)

/-- Izražanje: l = l₀ + αl₀ΔT = l₀(1 + αΔT), zato l₀ = l/(1 + αΔT) (1 + αΔT ≠ 0).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#izrazanje-l0
besedilo: »Izpostavimo $l_0$: $l = l_0(1 + \alpha \Delta T)$, zato je $l_0 = \dfrac{l}{1 + \alpha \Delta T}$.« -/
theorem izrazanje_l0 (l l0 α ΔT : ℝ) (h : 1 + α * ΔT ≠ 0) :
    l0 + α * l0 * ΔT = l0 * (1 + α * ΔT) ∧ (l = l0 + α * l0 * ΔT ↔ l0 = l / (1 + α * ΔT)) := by
  refine ⟨by ring, ⟨fun e => ?_, fun e => ?_⟩⟩
  · rw [e]; field_simp
  · rw [e]; field_simp
/-- Predpostavke trditve `izrazanje_l0` se dajo izpolniti. -/
example : (1:ℝ) + 1.2e-5 * 50 ≠ 0 := by norm_num
/-- Predpostavke trditve `izrazanje_l0` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1:ℝ) + 1.2e-5 * 50 ≠ 0 := by norm_num
  izrazanje_l0 (h := w)

/-! ## Rešeni primeri -/

/-- Primer 1, pod korenom: število r ≥ 0 z r² = x + 4 (kvadratni koren) obstaja natanko tedaj, ko je x + 4 ≥ 0.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer1-koren
besedilo: »Pod kvadratnim korenom: $x + 4 \ge 0$.« -/
theorem primer1_koren (x : ℝ) : (∃ r : ℝ, 0 ≤ r ∧ r ^ 2 = x + 4) ↔ x + 4 ≥ 0 :=
  ⟨by rintro ⟨r, _, h⟩; rw [← h]; exact sq_nonneg r, fun h => ⟨√(x + 4), Real.sqrt_nonneg _, Real.sq_sqrt h⟩⟩

/-- Primer 1, korak 1: x + 4 ≥ 0 ⇔ x ≥ −4; koren (r ≥ 0, r² = x + 4) obstaja natanko za x ∈ [−4, ∞).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer1-obmocje
besedilo: »Pod korenom ne sme biti negativno število: $x + 4 \ge 0$, torej $x \ge -4$ in $D_f = [-4, \infty)$.« -/
theorem primer1_obmocje : (∀ x : ℝ, x + 4 ≥ 0 ↔ x ≥ -4) ∧
    {x : ℝ | ∃ r : ℝ, 0 ≤ r ∧ r ^ 2 = x + 4} = Ici (-4) := by
  have k : ∀ x : ℝ, x + 4 ≥ 0 ↔ x ≥ -4 := fun x => ⟨fun h => by linarith, fun h => by linarith⟩
  refine ⟨k, ?_⟩
  ext x; exact (primer1_koren x).trans (k x)

/-- Primer 1, korak 2: f(x) = 0 ⇔ √(x + 4) = 2 ⇔ x + 4 = 4 ⇔ x = 0.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer1-nicla
besedilo: »Ničla iz enačbe $\sqrt{x + 4} = 2$; kvadriramo: $x + 4 = 4$, torej $x = 0$.« -/
theorem primer1_nicla (x : ℝ) : (√(x + 4) - 2 = 0 ↔ √(x + 4) = 2) ∧ (√(x + 4) = 2 ↔ x + 4 = 4) ∧
    (x + 4 = 4 ↔ x = 0) := by
  refine ⟨sub_eq_zero, ?_, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [Real.sqrt_eq_iff_mul_self_eq_of_pos (by norm_num)]
  constructor <;> intro h <;> linarith

/-- Primer 1, korak 3 (preizkus): f(0) = √4 − 2 = 0.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer1-preizkus
besedilo: »Preizkus: $f(0) = \sqrt{4} - 2 = 0$.« -/
theorem primer1_preizkus : √((0:ℝ) + 4) - 2 = √4 - 2 ∧ √(4:ℝ) - 2 = 0 := by
  have s : √(4:ℝ) = 2 := by rw [show (4:ℝ) = 2 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  exact ⟨by rw [zero_add], by rw [s]; norm_num⟩

/-- Primer 1, korak 4: na [−4, ∞) je najmanjša vrednost korena 0, dosežena le pri x = −4; najmanjša vrednost f je
0 − 2 = −2; koren narašča in ni navzgor omejen.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer1-najmanjsa
besedilo: »Najmanjša vrednost korena je $0$ (pri $x = -4$), zato je najmanjša vrednost $f$ enaka $0 - 2 = -2$; koren nato raste brez meje.« -/
theorem primer1_najmanjsa : IsLeast ((fun x : ℝ => √(x + 4)) '' Ici (-4)) 0 ∧
    (∀ x ∈ Ici (-4:ℝ), √(x + 4) = 0 ↔ x = -4) ∧ IsLeast ((fun x : ℝ => √(x + 4) - 2) '' Ici (-4)) (0 - 2) ∧
    (0:ℝ) - 2 = -2 ∧ StrictMonoOn (fun x : ℝ => √(x + 4)) (Ici (-4)) ∧
    ¬ BddAbove ((fun x : ℝ => √(x + 4)) '' Ici (-4)) := by
  have z : √((-4:ℝ) + 4) = 0 := by norm_num
  refine ⟨⟨⟨-4, self_mem_Ici, z⟩, ?_⟩, fun x hx => ?_, ⟨⟨-4, self_mem_Ici, by simp only [z]⟩, ?_⟩, by norm_num, ?_, ?_⟩
  · rintro _ ⟨x, _, rfl⟩; exact Real.sqrt_nonneg _
  · simp only [mem_Ici] at hx
    rw [Real.sqrt_eq_zero (by linarith)]
    exact ⟨fun h => by linarith, fun h => by linarith⟩
  · rintro _ ⟨x, _, rfl⟩; have := Real.sqrt_nonneg (x + 4); simp only; linarith
  · intro a ha b _ h
    simp only [mem_Ici] at ha
    exact Real.sqrt_lt_sqrt (by linarith) (by linarith)
  · rintro ⟨M, hM⟩
    have h := hM ⟨(|M| + 1) ^ 2 - 4, by simp only [mem_Ici]; nlinarith [sq_nonneg (|M| + 1)], rfl⟩
    simp only [sub_add_cancel] at h
    rw [Real.sqrt_sq (by positivity)] at h
    linarith [le_abs_self M]
/-- Predpostavke trditve `primer1_najmanjsa` se dajo izpolniti (x = 5). -/
example := primer1_najmanjsa.2.1 5 (by simp only [mem_Ici]; norm_num)

/-- Primer 1: f(x) = √(x + 4) − 2; D_f: x + 4 ≥ 0 ⇔ x ≥ −4; ničla: √(x + 4) = 2, x + 4 = 4, x = 0
(preizkus f(0) = √4 − 2 = 0); najmanjša vrednost f(−4) = 0 − 2 = −2, Z_f = [−2, ∞).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer1
besedilo: »Odgovor: $D_f = [-4, \infty)$, ničla je $x = 0$, $Z_f = [-2, \infty)$.« -/
theorem primer1 :
    (∀ x : ℝ, 0 ≤ x + 4 ↔ -4 ≤ x) ∧ (∀ x : ℝ, (0 ≤ x + 4 ∧ √(x + 4) - 2 = 0) ↔ x = 0) ∧
    √((0:ℝ) + 4) - 2 = 0 ∧ √((-4:ℝ) + 4) - 2 = -2 ∧
    (fun x : ℝ => √(x + 4) - 2) '' Ici (-4) = Ici (-2) := by
  have s4 : √((0:ℝ) + 4) = 2 := by
    rw [show (0:ℝ) + 4 = 2 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  refine ⟨fun x => ⟨fun h => by linarith, fun h => by linarith⟩, fun x => ⟨?_, ?_⟩, by rw [s4]; norm_num,
    by norm_num, ?_⟩
  · rintro ⟨hA, h⟩
    have h2 : √(x + 4) = 2 := by linarith
    have := Real.sq_sqrt hA; rw [h2] at this; linarith
  · rintro rfl; exact ⟨by norm_num, by rw [s4]; norm_num⟩
  · ext y; simp only [mem_image, mem_Ici]
    constructor
    · rintro ⟨x, _, rfl⟩; have := Real.sqrt_nonneg (x + 4); linarith
    · intro hy
      refine ⟨(y + 2) ^ 2 - 4, by nlinarith [sq_nonneg (y + 2)], ?_⟩
      rw [sub_add_cancel, Real.sqrt_sq (by linarith)]; ring

/-- Funkcija f iz primera 2: f(x) = x³ − 4x. -/
def p2f (x : ℝ) : ℝ := x ^ 3 - 4 * x

/-- Funkcija g iz primera 2: g(x) = x² + 2x. -/
def p2g (x : ℝ) : ℝ := x ^ 2 + 2 * x

/-- Primer 2, korak 1: f(−x) = (−x)³ − 4(−x) = −x³ + 4x.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer2-1
besedilo: »Vstavimo $-x$: $f(-x) = (-x)^3 - 4(-x) = -x^3 + 4x$.« -/
theorem primer2_1 (x : ℝ) : p2f (-x) = (-x) ^ 3 - 4 * (-x) ∧ (-x) ^ 3 - 4 * (-x) = -x ^ 3 + 4 * x := ⟨rfl, by ring⟩

/-- Primer 2, korak 2: −x³ + 4x = −(x³ − 4x) = −f(x), f je liha.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer2-2
besedilo: »To je $-(x^3 - 4x) = -f(x)$, zato je $f$ liha.« -/
theorem primer2_2 : (∀ x : ℝ, -x ^ 3 + 4 * x = -(x ^ 3 - 4 * x) ∧ -(x ^ 3 - 4 * x) = -p2f x) ∧ Liha p2f univ :=
  ⟨fun x => ⟨by ring, rfl⟩, fun x _ => ⟨mem_univ _, by unfold p2f; ring⟩⟩

/-- Primer 2, korak 3: g(−x) = (−x)² + 2(−x) = x² − 2x; −g(x) = −x² − 2x; g(−x) ni enako ne g(x) ne −g(x) (kot funkciji).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer2-3
besedilo: »Za $g$: $g(-x) = (-x)^2 + 2(-x) = x^2 - 2x$. To ni $g(x)$ in ni $-g(x) = -x^2 - 2x$.« -/
theorem primer2_3 : (∀ x : ℝ, p2g (-x) = (-x) ^ 2 + 2 * (-x) ∧ (-x) ^ 2 + 2 * (-x) = x ^ 2 - 2 * x ∧
    -p2g x = -x ^ 2 - 2 * x) ∧ (fun x => p2g (-x)) ≠ p2g ∧ (fun x => p2g (-x)) ≠ fun x => -p2g x := by
  refine ⟨fun x => ⟨rfl, by ring, by unfold p2g; ring⟩, fun h => ?_, fun h => ?_⟩
  · have := congrFun h 1; norm_num [p2g] at this
  · have := congrFun h 1; norm_num [p2g] at this

/-- Primer 2, korak 4: g(1) = 3, g(−1) = −1; ne enaki ne nasprotni, g ni ne soda ne liha.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer2-4
besedilo: »S števili: $g(1) = 3$, $g(-1) = -1$. Vrednosti nista ne enaki ne nasprotni, zato $g$ ni ne soda ne liha.« -/
theorem primer2_4 : p2g 1 = 3 ∧ p2g (-1) = -1 ∧ p2g (-1) ≠ p2g 1 ∧ p2g (-1) ≠ -p2g 1 ∧
    ¬ Soda p2g univ ∧ ¬ Liha p2g univ := by
  have a : p2g 1 = 3 := by norm_num [p2g]
  have b : p2g (-1) = -1 := by norm_num [p2g]
  have c : p2g (-1) ≠ p2g 1 := by rw [a, b]; norm_num
  have d : p2g (-1) ≠ -p2g 1 := by rw [a, b]; norm_num
  exact ⟨a, b, c, d, ni_soda_liha 1 c d⟩

/-- Primer 2, korak 5: f(0) = 0 in f(2) = 8 − 8 = 0, f ni injektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer2-5
besedilo: »Injektivnost: $f(0) = 0$ in $f(2) = 8 - 8 = 0$. Dva različna $x$ dasta isto vrednost, zato $f$ ni injektivna.« -/
theorem primer2_5 : p2f 0 = 0 ∧ p2f 2 = 8 - 8 ∧ (8:ℝ) - 8 = 0 ∧ ¬ Injective p2f := by
  refine ⟨by norm_num [p2f], by norm_num [p2f], by norm_num, fun h => ?_⟩
  have := @h 0 2 (by norm_num [p2f]); norm_num at this

/-- Primer 2: f(x) = x³ − 4x je liha: f(−x) = (−x)³ − 4(−x) = −x³ + 4x = −(x³ − 4x); g(x) = x² + 2x ni ne soda
ne liha (g(−x) = x² − 2x; g(1) = 3, g(−1) = −1); f(0) = 0 = f(2) = 8 − 8, zato f ni injektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer2
besedilo: »Odgovor: $f$ je liha, a ni injektivna; $g$ ni ne soda ne liha.« -/
theorem primer2 :
    (∀ x : ℝ, (-x) ^ 3 - 4 * (-x) = -x ^ 3 + 4 * x ∧ -x ^ 3 + 4 * x = -(x ^ 3 - 4 * x)) ∧
    (∀ x : ℝ, (-x) ^ 2 + 2 * (-x) = x ^ 2 - 2 * x) ∧ ((1:ℝ) ^ 2 + 2 * 1 = 3 ∧ (-1:ℝ) ^ 2 + 2 * (-1) = -1) ∧
    ¬ (∀ x : ℝ, (-x) ^ 2 + 2 * (-x) = x ^ 2 + 2 * x) ∧ ¬ (∀ x : ℝ, (-x) ^ 2 + 2 * (-x) = -(x ^ 2 + 2 * x)) ∧
    ((0:ℝ) ^ 3 - 4 * 0 = 0 ∧ (2:ℝ) ^ 3 - 4 * 2 = 8 - 8 ∧ (8:ℝ) - 8 = 0) ∧ ¬ Injective (fun x : ℝ => x ^ 3 - 4 * x) := by
  refine ⟨fun x => ⟨by ring, by ring⟩, fun x => by ring, by norm_num, fun h => ?_, fun h => ?_, by norm_num, fun h => ?_⟩
  · have := h 1; norm_num at this
  · have := h 1; norm_num at this
  · have := @h 0 2 (by norm_num); norm_num at this

/-- Primer 3, formula: če iz y = F(C) izrazimo C = G(y) (za vse C, y), je G natanko inverzna funkcija F⁻¹.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer3-formula
besedilo: »$y = F(C)$, iz tega izrazimo $C$: dobimo $F^{-1}$.« -/
theorem primer3_formula (F G : ℝ → ℝ) : (∀ C y, y = F C ↔ C = G y) ↔ (∀ C, G (F C) = C) ∧ ∀ y, F (G y) = y := by
  constructor
  · intro h; exact ⟨fun C => ((h C _).1 rfl).symm, fun y => ((h _ y).2 rfl).symm⟩
  · rintro ⟨h, k⟩ C y
    exact ⟨fun e => by rw [e, h], fun e => by rw [e, k]⟩

/-- Primer 3, korak 2: y = 1,8C + 32 ⇔ C = (y − 32)/1,8; edina funkcija, ki 1,8C + 32 vrne v C, je (y − 32)/1,8.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer3-inverz
besedilo: »Iz $y = 1{,}8\,C + 32$ izrazimo $C$: $C = \dfrac{y - 32}{1{,}8}$. To je inverzna funkcija $F^{-1}$, ki iz Fahrenheita vrne Celzija.« -/
theorem primer3_inverz : (∀ C y : ℝ, y = 1.8 * C + 32 ↔ C = (y - 32) / 1.8) ∧
    ∀ G : ℝ → ℝ, (∀ C, G (1.8 * C + 32) = C) ↔ ∀ y, G y = (y - 32) / 1.8 :=
  ⟨fun C y => ⟨fun h => by rw [h]; ring, fun h => by rw [h]; ring⟩, fun G => inverz_lin 1.8 32 (by norm_num) G⟩

/-- Primer 3: F(C) = 1,8C + 32 narašča (injektivna); iz y = 1,8C + 32 sledi C = (y − 32)/1,8 (F⁻¹);
F⁻¹(350) = (350 − 32)/1,8 = 318/1,8 ≈ 176,7 ≈ 177 °C; preizkus 1,8 · 176,7 + 32 ≈ 350.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer3
besedilo: »Vstavimo $y = 350$: $C = \dfrac{350 - 32}{1{,}8} = \dfrac{318}{1{,}8} \approx 176{,}7$.« -/
theorem primer3 :
    StrictMono (fun C : ℝ => 1.8 * C + 32) ∧ (∀ C y : ℝ, y = 1.8 * C + 32 ↔ C = (y - 32) / 1.8) ∧
    ((350:ℝ) - 32) / 1.8 = 318 / 1.8 ∧ 176.65 < (318:ℝ) / 1.8 ∧ (318:ℝ) / 1.8 < 176.75 ∧
    176.5 < (318:ℝ) / 1.8 ∧ (318:ℝ) / 1.8 < 177.5 ∧ 349.5 < (1.8:ℝ) * 176.7 + 32 ∧ (1.8:ℝ) * 176.7 + 32 < 350.5 := by
  refine ⟨fun a b h => by simp only; linarith, fun C y => ⟨fun h => by rw [h]; ring, fun h => by rw [h]; ring⟩,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Babičino pravilo na ℝ (primer 4): f(x) = 50x + 100. -/
def babicaR (x : ℝ) : ℝ := 50 * x + 100

/-- Primer 4, korak 1: f(10) = 50 · 10 + 100 = 600.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer4-1
besedilo: »$f(10) = 50 \cdot 10 + 100 = 600$, torej $600\,\mathrm{ml}$.« -/
theorem primer4_1 : babicaR 10 = 50 * 10 + 100 ∧ (50:ℝ) * 10 + 100 = 600 := ⟨rfl, by norm_num⟩

/-- Primer 4: f(10) = 50 · 10 + 100 = 600, g(600) = 0,0012 · 600 = 0,72 €; (g ∘ f)(x) = 0,0012(50x + 100)
= 0,06x + 0,12.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer4
besedilo: »$g(600) = 0{,}0012 \cdot 600 = 0{,}72$, mleko stane $0{,}72\,€$. Splošno $(g \circ f)(x) = 0{,}0012(50x + 100) = 0{,}06x + 0{,}12$.« -/
theorem primer4 (x : ℝ) : (50:ℝ) * 10 + 100 = 600 ∧ (0.0012:ℝ) * 600 = 0.72 ∧
    ((fun m : ℝ => 0.0012 * m) ∘ (fun x : ℝ => 50 * x + 100)) x = 0.0012 * (50 * x + 100) ∧
    (0.0012:ℝ) * (50 * x + 100) = 0.06 * x + 0.12 :=
  ⟨by norm_num, by norm_num, rfl, by ring⟩

/-- Primer 5, korak 1: 1/R = 1/R₁ + 1/R₂ ⇔ 1/R₂ = 1/R − 1/R₁.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer5-1
besedilo: »Člen $\dfrac{1}{R_1}$ prenesemo na levo stran in enačbo zapišemo obratno: $\dfrac{1}{R_2} = \dfrac{1}{R} - \dfrac{1}{R_1}$.« -/
theorem primer5_1 (R R1 R2 : ℝ) : 1 / R = 1 / R1 + 1 / R2 ↔ 1 / R2 = 1 / R - 1 / R1 :=
  ⟨fun h => by linarith, fun h => by linarith⟩

/-- Primer 5, korak 2: 1/R − 1/R₁ = (R₁ − R)/(R R₁), zato 1/R₂ = 1/R − 1/R₁ ⇔ 1/R₂ = (R₁ − R)/(R R₁) (R, R₁ ≠ 0).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer5-2
besedilo: »Desno stran zapišemo kot en ulomek in dobimo enačbo $\dfrac{1}{R_2} = \dfrac{R_1 - R}{R R_1}$.« -/
theorem primer5_2 (R R1 R2 : ℝ) (hR : R ≠ 0) (hR1 : R1 ≠ 0) :
    1 / R - 1 / R1 = (R1 - R) / (R * R1) ∧ (1 / R2 = 1 / R - 1 / R1 ↔ 1 / R2 = (R1 - R) / (R * R1)) := by
  have e : 1 / R - 1 / R1 = (R1 - R) / (R * R1) := by field_simp
  exact ⟨e, by rw [e]⟩
/-- Predpostavke trditve `primer5_2` se dajo izpolniti. -/
example := primer5_2 4 12 6 (by norm_num) (by norm_num)

/-- Primer 5, korak 3: obrnemo obe strani: 1/R₂ = (R₁ − R)/(R R₁) ⇔ R₂ = R R₁/(R₁ − R) (R, R₁, R₂ ≠ 0, R ≠ R₁).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer5-3
besedilo: »Obe strani obrnemo, izražena količina je $R_2 = \dfrac{R R_1}{R_1 - R}$.« -/
theorem primer5_3 (R R1 R2 : ℝ) (hR : R ≠ 0) (hR1 : R1 ≠ 0) (h2 : R2 ≠ 0) (hd : R1 - R ≠ 0) :
    1 / R2 = (R1 - R) / (R * R1) ↔ R2 = R * R1 / (R1 - R) := by
  constructor
  · intro h; field_simp at h ⊢; linarith
  · intro h; field_simp at h ⊢; linarith
/-- Predpostavke trditve `primer5_3` se dajo izpolniti. -/
example := primer5_3 4 12 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 5, korak 4: za R = 4, R₁ = 12 je 1/4 = 1/12 + 1/R₂ (R₂ > 0) natanko pri R₂ = 4 · 12/(12 − 4) = 48/8 = 6.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer5-4
besedilo: »Vstavimo podatke: $R_2 = \dfrac{4 \cdot 12}{12 - 4} = \dfrac{48}{8} = 6$, torej $6\,\Omega$.« -/
theorem primer5_4 : (∀ R2 : ℝ, 0 < R2 → (1 / 4 = 1 / 12 + 1 / R2 ↔ R2 = 4 * 12 / (12 - 4))) ∧
    (4:ℝ) * 12 / (12 - 4) = 48 / 8 ∧ (48:ℝ) / 8 = 6 :=
  ⟨fun R2 h => (primer5_1 4 12 R2).trans ((primer5_2 4 12 R2 (by norm_num) (by norm_num)).2.trans
    (primer5_3 4 12 R2 (by norm_num) (by norm_num) h.ne' (by norm_num))), by norm_num, by norm_num⟩
/-- Predpostavke trditve `primer5_4` se dajo izpolniti. -/
example := primer5_4.1 6 (by norm_num)

/-- Primer 5, korak 5: 1/12 + 1/6 = 3/12 = 1/4; skupni upor R z 1/R = 1/12 + 1/6 je natanko 4.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer5-5
besedilo: »Preizkus: $\dfrac{1}{12} + \dfrac{1}{6} = \dfrac{3}{12} = \dfrac{1}{4}$, skupni upor je res $4\,\Omega$.« -/
theorem primer5_5 : (1:ℝ) / 12 + 1 / 6 = 3 / 12 ∧ (3:ℝ) / 12 = 1 / 4 ∧ ∀ R : ℝ, 1 / R = 1 / 12 + 1 / 6 ↔ R = 4 := by
  refine ⟨by norm_num, by norm_num, fun R => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩⟩
  rw [show (1:ℝ) / 12 + 1 / 6 = 1 / 4 by norm_num, one_div, one_div] at h
  exact inv_injective h

/-- Primer 5: iz 1/R = 1/R₁ + 1/R₂ sledi 1/R₂ = 1/R − 1/R₁ = (R₁ − R)/(R R₁) in R₂ = R R₁/(R₁ − R)
(R, R₁, R₂ > 0); R₂ = 4 · 12/(12 − 4) = 48/8 = 6 Ω, preizkus 1/12 + 1/6 = 3/12 = 1/4.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#primer5
besedilo: »Odgovor: $R_2 = \dfrac{R R_1}{R_1 - R}$; vzporedno mora vezati upornik z uporom $6\,\Omega$.« -/
theorem primer5 (R R1 R2 : ℝ) (hR : 0 < R) (hR1 : 0 < R1) (hR2 : 0 < R2) :
    (1 / R = 1 / R1 + 1 / R2 ↔ 1 / R2 = 1 / R - 1 / R1) ∧ 1 / R - 1 / R1 = (R1 - R) / (R * R1) ∧
    (1 / R = 1 / R1 + 1 / R2 ↔ R2 = R * R1 / (R1 - R)) ∧
    (4:ℝ) * 12 / (12 - 4) = 48 / 8 ∧ (48:ℝ) / 8 = 6 ∧ (1:ℝ) / 12 + 1 / 6 = 3 / 12 ∧ (3:ℝ) / 12 = 1 / 4 := by
  have e2 : 1 / R - 1 / R1 = (R1 - R) / (R * R1) := by field_simp
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, e2, ⟨fun h => ?_, fun h => ?_⟩, by norm_num, by norm_num,
    by norm_num, by norm_num⟩
  · have h1 : 1 / R2 = (R1 - R) / (R * R1) := by rw [← e2]; linarith
    have hne : R1 - R ≠ 0 := by
      intro h0; rw [h0, zero_div] at h1; have : 0 < 1 / R2 := by positivity
      linarith
    rw [one_div, inv_eq_iff_eq_inv, inv_div] at h1; exact h1
  · have hne : R1 - R ≠ 0 := by
      intro h0; rw [h0, div_zero] at h; linarith
    rw [h]; field_simp; ring
/-- Predpostavke trditve `primer5` se dajo izpolniti. -/
example : (0:ℝ) < 4 ∧ (0:ℝ) < 12 ∧ (0:ℝ) < 6 ∧ (1:ℝ) / 4 = 1 / 12 + 1 / 6 := by norm_num
/-- Predpostavke trditve `primer5` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 4 ∧ (0:ℝ) < 12 ∧ (0:ℝ) < 6 ∧ (1:ℝ) / 4 = 1 / 12 + 1 / 6 := by norm_num
  primer5 (hR := w.1) (hR1 := w.2.1) (hR2 := w.2.2.1)

/-! ## Pogoste napake -/

/-- Pogoste napake: f⁻¹(x) ni 1/f(x) (npr. pri x = 200: (200 − 100)/50 = 2, 1/(50 · 200 + 100) ≠ 2); iz
1/R₂ = 1/R − 1/R₁ ne sledi R₂ = R − R₁ (pri R = 4, R₁ = 12 bi bilo −8 < 0, pravilno 6).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#pogoste-napake
besedilo: »Iz $\dfrac{1}{R_2} = \dfrac{1}{R} - \dfrac{1}{R_1}$ ne sledi $R_2 = R - R_1$ (napačno). Obratna vrednost razlike ni razlika obratnih vrednosti: pri $R = 4$ in $R_1 = 12$ bi dobil celo negativen upor.« -/
theorem pogoste_napake : ((200:ℝ) - 100) / 50 = 2 ∧ (1:ℝ) / (50 * 200 + 100) ≠ 2 ∧ (4:ℝ) - 12 = -8 ∧
    (1:ℝ) / 4 - 1 / 12 ≠ 1 / (4 - 12) ∧ (4:ℝ) * 12 / (12 - 4) = 6 := by norm_num

/-- Pogoste napake: 1/f(x) ni inverzna funkcija: pri babici f(10) = 600, 1/f(10) = 1/600, inverzna pa iz 600 vrne 10;
funkcija 1/(50x + 100) tudi kot funkcija ni (x − 100)/50.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#ni-ulomek
besedilo: »Oznaka $f^{-1}(x)$ ni $\dfrac{1}{f(x)}$. Pri babici je $\dfrac{1}{50x + 100}$ nesmiselna količina, prava inverzna pa je $\dfrac{x - 100}{50}$.« -/
theorem ni_ulomek : (∀ g : ℝ → ℝ, (∀ x, g (babicaR x) = x) ↔ ∀ x, g x = (x - 100) / 50) ∧
    ¬ (∀ x, 1 / (50 * babicaR x + 100) = x) ∧ (fun x : ℝ => 1 / (50 * x + 100)) ≠ (fun x => (x - 100) / 50) ∧
    babicaR 10 = 600 ∧ 1 / babicaR 10 = 1 / 600 ∧ ((600 : ℝ) - 100) / 50 = 10 := by
  refine ⟨fun g => inverz_lin 50 100 (by norm_num) g, fun h => ?_, fun h => ?_, by norm_num [babicaR], by norm_num [babicaR],
    by norm_num⟩
  · have := h 10; norm_num [babicaR] at this
  · have := congrFun h 200; norm_num at this

/-- Pogoste napake: (g ∘ f)(x) ni f(g(x)) in ni g(x) · f(x): za f(x) = 2x − 3, g(x) = x² + 1 so pri x = 1 vrednosti
(g ∘ f)(1) = 2, f(g(1)) = 1, g(1) · f(1) = −2.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#ni-zamenjan
besedilo: »$(g \circ f)(x)$ ni $f(g(x))$ in ni produkt $g(x) \cdot f(x)$.« -/
theorem ni_zamenjan : ∃ f g : ℝ → ℝ, (∀ x, f x = 2 * x - 3) ∧ (∀ x, g x = x ^ 2 + 1) ∧
    ((g ∘ f) 1 = 2 ∧ f (g 1) = 1 ∧ g 1 * f 1 = -2) ∧ (g ∘ f) 1 ≠ f (g 1) ∧ (g ∘ f) 1 ≠ g 1 * f 1 :=
  ⟨fun x => 2 * x - 3, fun x => x ^ 2 + 1, fun _ => rfl, fun _ => rfl, by norm_num [comp_apply], by norm_num [comp_apply],
    by norm_num [comp_apply]⟩

/-- Pogoste napake: g(x) = x² + 2x ni soda in ni liha.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#nobena
besedilo: »Sodost in lihost nista edini možnosti. Pri $g(x) = x^2 + 2x$ ne velja nobena.« -/
theorem nobena : ¬ Soda p2g univ ∧ ¬ Liha p2g univ := ⟨primer2_4.2.2.2.2.1, primer2_4.2.2.2.2.2⟩

/-! ## Povzetek in ponovitev -/

/-- Povzetek, pogoja za D_f: koren sode stopnje n ≥ 2 (r ≥ 0, rⁿ = a) obstaja natanko za a ≥ 0; količnik a/b (edini y
z y · b = a) obstaja natanko za b ≠ 0.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#pogoja
besedilo: »**Pogoja za $D_f$**: izraz pod korenom sode stopnje $\ge 0$, imenovalec $\ne 0$.« -/
theorem pogoja (n : ℕ) (hn : Even n) (h0 : n ≠ 0) (a b : ℝ) :
    ((∃ r : ℝ, 0 ≤ r ∧ r ^ n = a) ↔ a ≥ 0) ∧ ((∃! y : ℝ, y * b = a) ↔ b ≠ 0) := by
  refine ⟨⟨?_, fun h => ⟨a ^ ((n : ℝ)⁻¹), Real.rpow_nonneg h _, Real.rpow_inv_natCast_pow h h0⟩⟩, ⟨?_, fun h => ?_⟩⟩
  · rintro ⟨r, _, rfl⟩; exact hn.pow_nonneg r
  · rintro ⟨y, hy, u⟩ rfl
    have := u (y + 1) (by simpa using hy)
    linarith
  · exact ⟨a / b, div_mul_cancel₀ a h, fun y hy => by simp only at hy; rw [← hy]; field_simp⟩
/-- Predpostavke trditve `pogoja` se dajo izpolniti. -/
example := pogoja 4 (by decide) (by decide) 16 3

/-- Povzetek, ničla: točka (x, 0) osi x leži na grafu natanko tedaj, ko je x ∈ D rešitev enačbe f(x) = 0.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#nicla-tocka
besedilo: »**Ničla** je rešitev enačbe $f(x) = 0$; tam graf seka os $x$.« -/
theorem nicla_tocka (f : ℝ → ℝ) (D : Set ℝ) (x : ℝ) : (x, 0) ∈ graf f D ↔ x ∈ D ∧ f x = 0 :=
  and_congr_right fun _ => eq_comm

/-- Povzetek, narašča: iz x₁ < x₂ sledi f(x₁) < f(x₂); velja tudi obratno (za x₁, x₂ ∈ D).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#narasca
besedilo: »**Narašča**: iz $x_1 < x_2$ sledi $f(x_1) < f(x_2)$.« -/
theorem narasca (f : ℝ → ℝ) (D : Set ℝ) (h : StrictMonoOn f D) (x₁ x₂ : ℝ) (h1 : x₁ ∈ D) (h2 : x₂ ∈ D) :
    x₁ < x₂ ↔ f x₁ < f x₂ := (h.lt_iff_lt h1 h2).symm
/-- Predpostavke trditve `narasca` se dajo izpolniti (x² na [0, ∞)). -/
example := narasca (fun x => x ^ 2) (Ici 0) premisli_kvadrat.2.1 2 3 (by simp [mem_Ici]) (by simp [mem_Ici])

/-- Povzetek, pada: iz x₁ < x₂ sledi f(x₁) > f(x₂); velja tudi obratno (za x₁, x₂ ∈ D).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#pada
besedilo: »**Pada**: iz $x_1 < x_2$ sledi $f(x_1) > f(x_2)$.« -/
theorem pada (f : ℝ → ℝ) (D : Set ℝ) (h : StrictAntiOn f D) (x₁ x₂ : ℝ) (h1 : x₁ ∈ D) (h2 : x₂ ∈ D) :
    x₁ < x₂ ↔ f x₁ > f x₂ := (h.lt_iff_gt h2 h1).symm

/-- Pomožna trditev: −2x na ℝ pada.
pomozno -/
theorem pada_2 : StrictAntiOn (fun x : ℝ => -2 * x) univ := fun a _ b _ h => by simp only; linarith
/-- Predpostavke trditve `pada` se dajo izpolniti (−2x na ℝ). -/
example := pada (fun x => -2 * x) univ pada_2 2 3 (mem_univ 2) (mem_univ 3)

/-- Povzetek, soda: f(−x) = f(x) za vsak x ∈ D natanko tedaj, ko se graf pri zrcaljenju (x, y) ↦ (−x, y) čez os y
preslika vase.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#soda-graf
besedilo: »**Soda**: $f(-x) = f(x)$, simetrična glede na os $y$.« -/
theorem soda_graf (f : ℝ → ℝ) (D : Set ℝ) :
    Soda f D ↔ (fun p : ℝ × ℝ => (-p.1, p.2)) '' graf f D = graf f D := by
  constructor
  · intro h; ext ⟨a, b⟩; constructor
    · rintro ⟨⟨u, v⟩, ⟨hu, hv⟩, e⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      exact ⟨(h u hu).1, hv.trans (h u hu).2.symm⟩
    · rintro ⟨ha, hb⟩
      exact ⟨(-a, b), ⟨(h a ha).1, hb.trans (h a ha).2.symm⟩, by simp⟩
  · intro h x hx
    have k : (-x, f x) ∈ graf f D := by rw [← h]; exact ⟨(x, f x), ⟨hx, rfl⟩, rfl⟩
    exact ⟨k.1, k.2.symm⟩

/-- Povzetek, liha: f(−x) = −f(x) za vsak x ∈ D natanko tedaj, ko se graf pri zrcaljenju (x, y) ↦ (−x, −y) čez
izhodišče preslika vase.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#liha-graf
besedilo: »**Liha**: $f(-x) = -f(x)$, simetrična glede na izhodišče.« -/
theorem liha_graf (f : ℝ → ℝ) (D : Set ℝ) :
    Liha f D ↔ (fun p : ℝ × ℝ => (-p.1, -p.2)) '' graf f D = graf f D := by
  constructor
  · intro h; ext ⟨a, b⟩; constructor
    · rintro ⟨⟨u, v⟩, ⟨hu, hv⟩, e⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      exact ⟨(h u hu).1, by simp only at hv ⊢; rw [hv, (h u hu).2]⟩
    · rintro ⟨ha, hb⟩
      exact ⟨(-a, -b), ⟨(h a ha).1, by simp only at hb ⊢; rw [hb, (h a ha).2]⟩, by simp⟩
  · intro h x hx
    have k : (-x, -f x) ∈ graf f D := by rw [← h]; exact ⟨(x, f x), ⟨hx, rfl⟩, rfl⟩
    exact ⟨k.1, k.2.symm⟩

/-- Povzetek, surjektivna f : A → B: vsak y ∈ B je dosežen natanko tedaj, ko je Z_f = B.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#surjektivna-zaloga
besedilo: »**Surjektivna** $f\colon A \to B$: $Z_f = B$.« -/
theorem surjektivna_zaloga (f : ℝ → ℝ) (A B : Set ℝ) (h : MapsTo f A B) : SurjOn f A B ↔ f '' A = B :=
  ⟨fun k => k.image_eq_of_mapsTo h, fun k => k.symm.subset⟩
/-- Predpostavke trditve `surjektivna_zaloga` se dajo izpolniti (x + 1 : [0, ∞) → [1, ∞)). -/
example := surjektivna_zaloga (fun x => x + 1) (Ici 0) (Ici 1) plus1_na.1

/-- Povzetek, inverzna: če je f na D injektivna, obstaja g, da za x ∈ D in y ∈ Z_f iz y = f(x) izrazimo x = g(y);
en sam tak x obstaja natanko za y ∈ Z_f, zato je D_{f⁻¹} = Z_f.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#inverz-dobis
besedilo: »Dobiš jo iz $y = f(x)$ z izražanjem $x$; $D_{f^{-1}} = Z_f$.« -/
theorem inverz_dobis (f : ℝ → ℝ) (D : Set ℝ) (h : InjOn f D) :
    (∃ g : ℝ → ℝ, ∀ x ∈ D, ∀ y ∈ f '' D, y = f x ↔ x = g y) ∧ {y | ∃! x, x ∈ D ∧ y = f x} = f '' D := by
  constructor
  · refine ⟨invFunOn f D, fun x hx y hy => ⟨fun e => ?_, fun e => ?_⟩⟩
    · rw [e]; exact (h.leftInvOn_invFunOn hx).symm
    · rw [e]; exact (invFunOn_eq hy).symm
  · ext y; constructor
    · rintro ⟨x, ⟨hx, e⟩, _⟩; exact ⟨x, hx, e.symm⟩
    · rintro ⟨x, hx, rfl⟩; exact ⟨x, ⟨hx, rfl⟩, fun z hz => (h hx hz.1 hz.2).symm⟩
/-- Predpostavke trditve `inverz_dobis` se dajo izpolniti (x² na [0, ∞)). -/
example := inverz_dobis (fun x => x ^ 2) (Ici 0) premisli_kvadrat.2.2.1

/-- Povzetek, graf inverzne: za inverz g (g(f(x)) = x na D) so točke grafa g natanko zrcalne slike točk grafa f čez y = x.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#inverz-zrcalo
besedilo: »Graf $f^{-1}$ je graf $f$, zrcaljen čez $y = x$.« -/
theorem inverz_zrcalo (f g : ℝ → ℝ) (D : Set ℝ) (h : ∀ x ∈ D, g (f x) = x) (q : ℝ × ℝ) :
    q ∈ graf g (f '' D) ↔ ∃ p ∈ graf f D, ZrcalnaYX p q := by
  rw [(inverz_graf f g D (f '' D) (fun _ => Iff.rfl) h).2.2.1]; rfl
/-- Predpostavke trditve `inverz_zrcalo` se dajo izpolniti (x + 1 na [0, ∞)). -/
example := inverz_zrcalo (fun x => x + 1) (fun x => x - 1) (Ici 0) plus1_minus1.2 (3, 2)

/-- Ponovitev, soda in liha, po točkah grafa: soda ⇔ z (a, b) je na grafu tudi (−a, b); liha ⇔ z (a, b) tudi (−a, −b).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#soda-liha-tocke
besedilo: »soda: $f(-x) = f(x)$; liha: $f(-x) = -f(x)$« -/
theorem soda_liha_tocke (f : ℝ → ℝ) :
    ((∀ x, f (-x) = f x) ↔ ∀ a b, (a, b) ∈ graf f univ ↔ (-a, b) ∈ graf f univ) ∧
    ((∀ x, f (-x) = -f x) ↔ ∀ a b, (a, b) ∈ graf f univ ↔ (-a, -b) ∈ graf f univ) := by
  have m : ∀ a b, (a, b) ∈ graf f univ ↔ b = f a := fun a b => and_iff_right (mem_univ a)
  simp only [m]
  refine ⟨⟨fun h a b => by rw [h], fun h x => ((h x (f x)).1 rfl).symm⟩, ⟨fun h a b => by rw [h, neg_inj],
    fun h x => ((h x (f x)).1 rfl).symm⟩⟩

/-- Ponovitev, narašča: pogoj x₁ < x₂ ⇒ f(x₁) < f(x₂) pomeni, da f ohranja vrstni red v obe smeri.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#narasca-ponovitev
besedilo: »narašča: $x_1 < x_2 \Rightarrow f(x_1) < f(x_2)$« -/
theorem narasca_ponovitev (f : ℝ → ℝ) (D : Set ℝ) :
    StrictMonoOn f D ↔ ∀ x₁ ∈ D, ∀ x₂ ∈ D, (x₁ < x₂ ↔ f x₁ < f x₂) :=
  ⟨fun h a ha b hb => narasca f D h a b ha hb, fun h a ha b hb k => (h a ha b hb).1 k⟩
/-- Predpostavke trditve `narasca_ponovitev` se dajo izpolniti (x² na [0, ∞)). -/
example := (narasca_ponovitev (fun x => x ^ 2) (Ici 0)).1 premisli_kvadrat.2.1 2 (by simp [mem_Ici]) 3 (by simp [mem_Ici])

/-- Ponovitev, inverzna: vsaka vrednost iz Z_f (in le te) ima natanko en izvor natanko tedaj, ko je f injektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#inverz-ponovitev
besedilo: »$f^{-1}$ obstaja le za injektivno $f$; $D_{f^{-1}} = Z_f$« -/
theorem inverz_ponovitev (f : ℝ → ℝ) (D : Set ℝ) : InjOn f D ↔ {y | ∃! x, x ∈ D ∧ y = f x} = f '' D := by
  refine ⟨fun h => (inverz_dobis f D h).2, fun h x hx z hz e => ?_⟩
  have k : f x ∈ {y | ∃! x, x ∈ D ∧ y = f x} := by rw [h]; exact ⟨x, hx, rfl⟩
  exact ExistsUnique.unique k ⟨hx, rfl⟩ ⟨hz, e⟩

/-- Ponovitev, surjektivna f : A → B (A, B množici, f definirana na A): Z_f = B.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#surjektivna-ponovitev
besedilo: »surjektivna $f\colon A \to B$: $Z_f = B$« -/
theorem surjektivna_ponovitev (A B : Set ℝ) (f : A → B) : Surjective f ↔ Set.range (fun x => (f x : ℝ)) = B := by
  constructor
  · intro h; ext y; constructor
    · rintro ⟨x, rfl⟩; exact (f x).2
    · intro hy; obtain ⟨x, hx⟩ := h ⟨y, hy⟩; exact ⟨x, congrArg Subtype.val hx⟩
  · rintro h ⟨y, hy⟩
    rw [← h] at hy; obtain ⟨x, hx⟩ := hy; exact ⟨x, Subtype.ext hx⟩

/-- Ponovitev, postopek 5: injektivna f na D ima inverz g (g(f(x)) = x na D), definiran natanko na Z_f (vsak y ∈ Z_f in le ta
ima en sam x ∈ D), njegov graf so zrcalne slike točk grafa f čez y = x.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#postopek-5
besedilo: »$D_{f^{-1}} = Z_f$, graf zrcaljen čez $y = x$.« -/
theorem postopek_5 (f : ℝ → ℝ) (D : Set ℝ) (h : InjOn f D) : {y | ∃! x, x ∈ D ∧ y = f x} = f '' D ∧
    ∃ g : ℝ → ℝ, (∀ x ∈ D, g (f x) = x) ∧ graf g (f '' D) = {q | ∃ p ∈ graf f D, ZrcalnaYX p q} :=
  have k : ∀ x ∈ D, invFunOn f D (f x) = x := fun _ hx => h.leftInvOn_invFunOn hx
  ⟨(inverz_dobis f D h).2, invFunOn f D, k, (inverz_graf f _ D (f '' D) (fun _ => Iff.rfl) k).2.2.1⟩
/-- Predpostavke trditve `postopek_5` se dajo izpolniti (x² na [0, ∞)). -/
example := postopek_5 (fun x => x ^ 2) (Ici 0) premisli_kvadrat.2.2.1

/-! ## Za maturo -/

/-- Naloga 1: f(x) = x⁴ − 2x² + 3; f(−x) = (−x)⁴ − 2(−x)² + 3 = f(x), soda; ni liha (f(−1) = 2, −f(1) = −2);
f(1) = 1 − 2 + 3 = 2 = f(−1), ni injektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura1
besedilo: »Odgovor: $f$ je soda in na $\mathbb{R}$ ni injektivna.« -/
theorem matura1 :
    (∀ x : ℝ, (-x) ^ 4 - 2 * (-x) ^ 2 + 3 = x ^ 4 - 2 * x ^ 2 + 3) ∧ ¬ (∀ x : ℝ, (-x) ^ 4 - 2 * (-x) ^ 2 + 3 = -(x ^ 4 - 2 * x ^ 2 + 3)) ∧
    ((-1:ℝ) ^ 4 - 2 * (-1) ^ 2 + 3 = 2 ∧ -((1:ℝ) ^ 4 - 2 * 1 ^ 2 + 3) = -2 ∧ (1:ℝ) ^ 4 - 2 * 1 ^ 2 + 3 = 1 - 2 + 3) ∧
    ¬ Injective (fun x : ℝ => x ^ 4 - 2 * x ^ 2 + 3) := by
  refine ⟨fun x => by ring, fun h => by have := h 1; norm_num at this, by norm_num, fun h => ?_⟩
  have := @h 1 (-1) (by norm_num); norm_num at this

/-- Naloga 2: f(x) = 2x − 3, g(x) = x² + 1. -/
def f2 (x : ℝ) : ℝ := 2 * x - 3
def g2 (x : ℝ) : ℝ := x ^ 2 + 1

/-- Naloga 1: f(x) = x⁴ − 2x² + 3. -/
def m1 (x : ℝ) : ℝ := x ^ 4 - 2 * x ^ 2 + 3

/-- Naloga 1, korak 1: f(−x) = (−x)⁴ − 2(−x)² + 3 = x⁴ − 2x² + 3 = f(x).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura1-1
besedilo: »Izračunamo $f(-x) = (-x)^4 - 2(-x)^2 + 3 = x^4 - 2x^2 + 3 = f(x)$.« -/
theorem matura1_1 (x : ℝ) : m1 (-x) = (-x) ^ 4 - 2 * (-x) ^ 2 + 3 ∧
    (-x) ^ 4 - 2 * (-x) ^ 2 + 3 = x ^ 4 - 2 * x ^ 2 + 3 ∧ x ^ 4 - 2 * x ^ 2 + 3 = m1 x := ⟨rfl, by ring, rfl⟩

/-- Naloga 1, korak 2: f je soda; f(−1) = 2, −f(1) = −2, zato ni liha.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura1-2
besedilo: »Ker velja $f(-x) = f(x)$ za vsak $x \in \mathbb{R}$, je $f$ soda. Liha ni, saj je $f(-1) = 2$, $-f(1) = -2$.« -/
theorem matura1_2 : (∀ x, m1 (-x) = m1 x) ∧ Soda m1 univ ∧ m1 (-1) = 2 ∧ -m1 1 = -2 ∧ ¬ Liha m1 univ := by
  have s : ∀ x, m1 (-x) = m1 x := fun x => (matura1_1 x).1.trans (matura1_1 x).2.1
  have a : m1 (-1) = 2 := by norm_num [m1]
  have b : -m1 1 = -2 := by norm_num [m1]
  refine ⟨s, fun x _ => ⟨mem_univ _, s x⟩, a, b, fun h => ?_⟩
  have := (h 1 (mem_univ 1)).2; rw [a, b] at this; norm_num at this

/-- Naloga 1, korak 3: f(1) = 1 − 2 + 3 = 2 = f(−1), zato f ni injektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura1-3
besedilo: »Injektivnost: $f(1) = 1 - 2 + 3 = 2$ in $f(-1) = 2$. Različna $x$ imata isto vrednost, zato $f$ ni injektivna.« -/
theorem matura1_3 : m1 1 = 1 - 2 + 3 ∧ (1:ℝ) - 2 + 3 = 2 ∧ m1 (-1) = 2 ∧ (1:ℝ) ≠ -1 ∧ ¬ Injective m1 := by
  refine ⟨by norm_num [m1], by norm_num, matura1_2.2.2.1, by norm_num, fun h => ?_⟩
  have := @h 1 (-1) (matura1_2.1 1).symm; norm_num at this

/-- Naloga 2 a): f(1) = −1, (g ∘ f)(1) = g(−1) = 2; g(1) = 2, (f ∘ g)(1) = f(2) = 1 (vrednosti sta različni).
b) (g ∘ f)(x) = (2x − 3)² + 1 = 4x² − 12x + 10; (g ∘ f)(x) = 10 ⇔ 4x(x − 3) = 0 ⇔ x = 0 ali x = 3.
c) (g ∘ f)(0) = (g ∘ f)(3) = 10, zato g ∘ f ni injektivna. d) f narašča, f⁻¹(x) = (x + 3)/2,
f⁻¹(f(x)) = ((2x − 3) + 3)/2 = 2x/2 = x.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura2
besedilo: »Odgovor: $(g \circ f)(1) = 2$, $(f \circ g)(1) = 1$; $(g \circ f)(x) = 4x^2 - 12x + 10$, rešitvi enačbe sta $0$ in $3$; $g \circ f$ ni injektivna; $f^{-1}(x) = \dfrac{x + 3}{2}$.« -/
theorem matura2 :
    (f2 1 = -1 ∧ (g2 ∘ f2) 1 = 2 ∧ g2 1 = 2 ∧ (f2 ∘ g2) 1 = 1 ∧ (g2 ∘ f2) 1 ≠ (f2 ∘ g2) 1) ∧
    (∀ x, (g2 ∘ f2) x = (2 * x - 3) ^ 2 + 1 ∧ (2 * x - 3) ^ 2 + 1 = 4 * x ^ 2 - 12 * x + 10) ∧
    (∀ x, (g2 ∘ f2) x = 10 ↔ x = 0 ∨ x = 3) ∧ ((g2 ∘ f2) 0 = 10 ∧ (g2 ∘ f2) 3 = 10 ∧ ¬ Injective (g2 ∘ f2)) ∧
    (StrictMono f2 ∧ ∀ x y, y = f2 x ↔ x = (y + 3) / 2) ∧
    (∀ x, ((2 * x - 3) + 3) / 2 = 2 * x / 2 ∧ 2 * x / 2 = x ∧ (f2 x + 3) / 2 = x ∧ f2 ((x + 3) / 2) = x) := by
  refine ⟨⟨by simp [f2]; norm_num, by simp [f2, g2]; norm_num, by simp [g2]; norm_num, by simp [f2, g2]; norm_num,
    by simp [f2, g2]; norm_num⟩, fun x => ⟨rfl, by ring⟩, fun x => ?_, ⟨by simp [f2, g2]; norm_num,
    by simp [f2, g2]; norm_num, fun h => ?_⟩, ⟨fun a b h => by simp only [f2]; linarith,
    fun x y => ⟨fun h => by rw [h, f2]; ring, fun h => by rw [h, f2]; ring⟩⟩,
    fun x => ⟨by ring, by ring, by simp only [f2]; ring, by simp only [f2]; ring⟩⟩
  · simp only [comp_apply, f2, g2]
    constructor
    · intro h
      have : 4 * x * (x - 3) = 0 := by linear_combination h
      rcases mul_eq_zero.mp this with h1 | h1
      · left; linarith
      · right; linarith
    · rintro (rfl | rfl) <;> norm_num
  · have := @h 0 3 (by simp [f2, g2]; norm_num); norm_num at this

/-- Naloga 2 a): f(1) = 2 − 3 = −1, (g ∘ f)(1) = g(−1) = 1 + 1 = 2.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura2-1
besedilo: »a) $f(1) = 2 - 3 = -1$, zato je $(g \circ f)(1) = g(-1) = 1 + 1 = 2$.« -/
theorem matura2_1 : f2 1 = 2 - 3 ∧ (2:ℝ) - 3 = -1 ∧ (g2 ∘ f2) 1 = g2 (-1) ∧ g2 (-1) = 1 + 1 ∧ (1:ℝ) + 1 = 2 := by
  refine ⟨by norm_num [f2], by norm_num, by norm_num [f2], by norm_num [g2], by norm_num⟩

/-- Naloga 2 a): g(1) = 2, (f ∘ g)(1) = f(2) = 4 − 3 = 1; (g ∘ f)(1) ≠ (f ∘ g)(1), zato g ∘ f ≠ f ∘ g.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura2-2
besedilo: »a) $g(1) = 2$, zato je $(f \circ g)(1) = f(2) = 4 - 3 = 1$. Vrednosti sta različni, vrstni red sestavljanja je pomemben.« -/
theorem matura2_2 : g2 1 = 2 ∧ (f2 ∘ g2) 1 = f2 2 ∧ f2 2 = 4 - 3 ∧ (4:ℝ) - 3 = 1 ∧ (g2 ∘ f2) 1 ≠ (f2 ∘ g2) 1 ∧
    g2 ∘ f2 ≠ f2 ∘ g2 := by
  have n : (g2 ∘ f2) 1 ≠ (f2 ∘ g2) 1 := by norm_num [f2, g2]
  exact ⟨by norm_num [g2], by norm_num [g2], by norm_num [f2], by norm_num, n, fun h => n (congrFun h 1)⟩

/-- Naloga 2 b): 4x² − 12x + 10 = 10 ⇔ 4x² − 12x = 0 ⇔ 4x(x − 3) = 0 ⇔ x = 0 ali x = 3.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura2-4
besedilo: »b) Iz $4x^2 - 12x + 10 = 10$ sledi $4x^2 - 12x = 0$, torej $4x(x - 3) = 0$ in $x = 0$ ali $x = 3$.« -/
theorem matura2_4 (x : ℝ) : (4 * x ^ 2 - 12 * x + 10 = 10 ↔ 4 * x ^ 2 - 12 * x = 0) ∧
    (4 * x ^ 2 - 12 * x = 0 ↔ 4 * x * (x - 3) = 0) ∧ (4 * x * (x - 3) = 0 ↔ x = 0 ∨ x = 3) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, by rw [show 4 * x * (x - 3) = 4 * x ^ 2 - 12 * x by ring], ?_⟩
  rw [mul_eq_zero, sub_eq_zero]; simp

/-- Naloga 2 c): (g ∘ f)(0) = (g ∘ f)(3) = 10, zato g ∘ f ni injektivna in nima (levega) inverza.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura2-5
besedilo: »c) Po b) je $(g \circ f)(0) = (g \circ f)(3) = 10$. Različna $x$ dasta isto vrednost, zato $g \circ f$ ni injektivna in nima inverzne funkcije.« -/
theorem matura2_5 : (g2 ∘ f2) 0 = 10 ∧ (g2 ∘ f2) 3 = 10 ∧ (0:ℝ) ≠ 3 ∧ ¬ Injective (g2 ∘ f2) ∧
    ¬ ∃ h : ℝ → ℝ, ∀ x, h ((g2 ∘ f2) x) = x := by
  obtain ⟨a, b, c⟩ := matura2.2.2.2.1
  exact ⟨a, b, by norm_num, c, fun ⟨h, k⟩ => c (LeftInverse.injective k)⟩

/-- Naloga 2 d): f narašča in je injektivna; y = 2x − 3 ⇔ x = (y + 3)/2; edina funkcija, ki f(x) vrne v x, je (x + 3)/2.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura2-6
besedilo: »d) $f$ je linearna s pozitivnim smernim koeficientom, zato narašča in je injektivna. Iz $y = 2x - 3$ izrazimo $x = \dfrac{y + 3}{2}$ in zamenjamo oznaki: $f^{-1}(x) = \dfrac{x + 3}{2}$.« -/
theorem matura2_6 : StrictMono f2 ∧ Injective f2 ∧ (∀ x y : ℝ, y = 2 * x - 3 ↔ x = (y + 3) / 2) ∧
    ∀ h : ℝ → ℝ, (∀ x, h (f2 x) = x) ↔ ∀ x, h x = (x + 3) / 2 := by
  have m := matura2.2.2.2.2.1
  refine ⟨m.1, m.1.injective, m.2, fun h => ?_⟩
  have := inverz_lin 2 (-3) (by norm_num) h
  simpa only [f2, sub_eq_add_neg, neg_neg] using this

/-- Naloga 2 d): f⁻¹(f(x)) = ((2x − 3) + 3)/2 = 2x/2 = x.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#matura2-7
besedilo: »d) $f^{-1}(f(x)) = \dfrac{(2x - 3) + 3}{2} = \dfrac{2x}{2} = x$.« -/
theorem matura2_7 (x : ℝ) : (fun x : ℝ => (x + 3) / 2) (f2 x) = ((2 * x - 3) + 3) / 2 ∧
    ((2 * x - 3) + 3) / 2 = 2 * x / 2 ∧ 2 * x / 2 = x := ⟨rfl, by ring, by ring⟩

/-- Ustno vprašanje 3: za f(x) = x + 1 in g(x) = x² je (g ∘ f)(x) = (x + 1)², (f ∘ g)(x) = x² + 1; pri x = 1 sta
vrednosti 4 in 2, zato g ∘ f ≠ f ∘ g.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#ustno3
besedilo: »Za $f(x) = x + 1$ in $g(x) = x^2$ je $(g \circ f)(x) = (x + 1)^2$, $(f \circ g)(x) = x^2 + 1$. Pri $x = 1$ je prva vrednost $4$, druga pa $2$. Zato funkciji $g \circ f$ in $f \circ g$ v splošnem nista enaki.« -/
theorem ustno3 : ((fun x : ℝ => x ^ 2) ∘ (fun x : ℝ => x + 1)) 1 = (1 + 1) ^ 2 ∧ ((1:ℝ) + 1) ^ 2 = 4 ∧
    ((fun x : ℝ => x + 1) ∘ (fun x : ℝ => x ^ 2)) 1 = 1 ^ 2 + 1 ∧ (1:ℝ) ^ 2 + 1 = 2 ∧
    (fun x : ℝ => x ^ 2) ∘ (fun x : ℝ => x + 1) ≠ (fun x : ℝ => x + 1) ∘ (fun x : ℝ => x ^ 2) := by
  refine ⟨rfl, by norm_num, rfl, by norm_num, fun h => ?_⟩
  have := congrFun h 1; simp at this; norm_num at this

/-! ## Drugače: Korak za korakom -/

/-- Funkcija iz »Korak za korakom«: f(x) = 2x − 6. -/
def k1 (x : ℝ) : ℝ := 2 * x - 6

/-- Korak 2 (ničla): 2x − 6 = 0 ⇔ x = 3; f(3) = 6 − 6 = 0.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#korak-nicla
besedilo: »$2x - 6 = 0$ da $x = 3$. Preizkus: $f(3) = 6 - 6 = 0$.« -/
theorem korak_nicla : (∀ x : ℝ, 2 * x - 6 = 0 ↔ x = 3) ∧ k1 3 = 6 - 6 ∧ (6:ℝ) - 6 = 0 :=
  ⟨fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num [k1], by norm_num⟩

/-- Korak 3 (naraščanje): f(1) = −4, f(2) = −2, f(5) = 4; večji x ima vedno večjo vrednost.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#korak-narasca
besedilo: »$f(1) = -4$, $f(2) = -2$, $f(5) = 4$: večji $x$, večja vrednost, funkcija narašča.« -/
theorem korak_narasca : k1 1 = -4 ∧ k1 2 = -2 ∧ k1 5 = 4 ∧ StrictMono k1 :=
  ⟨by norm_num [k1], by norm_num [k1], by norm_num [k1], fun a b h => by simp only [k1]; linarith⟩

/-- Korak 4 (sodost): f(1) = −4 in f(−1) = −8 nista ne enaki ne nasprotni; f ni ne soda ne liha.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#korak-sodost
besedilo: »$f(1) = -4$ in $f(-1) = -8$: vrednosti nista enaki ne nasprotni, ni ne soda ne liha.« -/
theorem korak_sodost : k1 1 = -4 ∧ k1 (-1) = -8 ∧ k1 (-1) ≠ k1 1 ∧ k1 (-1) ≠ -k1 1 ∧
    ¬ Soda k1 univ ∧ ¬ Liha k1 univ := by
  have a : k1 1 = -4 := by norm_num [k1]
  have b : k1 (-1) = -8 := by norm_num [k1]
  have c : k1 (-1) ≠ k1 1 := by rw [a, b]; norm_num
  have d : k1 (-1) ≠ -k1 1 := by rw [a, b]; norm_num
  exact ⟨a, b, c, d, ni_soda_liha 1 c d⟩

/-- Korak 6 (preizkus inverzne): f(5) = 4; vsaka inverzna funkcija g (g(f(x)) = x) da g(4) = 10/2 = 5.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#korak-inverz
besedilo: »$f(5) = 4$ in $f^{-1}(4) = \dfrac{10}{2} = 5$. Vrnila se je prvotna vrednost.« -/
theorem korak_inverz : k1 5 = 4 ∧ (∀ g : ℝ → ℝ, (∀ x, g (k1 x) = x) ↔ ∀ x, g x = (x + 6) / 2) ∧
    ((4:ℝ) + 6) / 2 = 10 / 2 ∧ (10:ℝ) / 2 = 5 := by
  refine ⟨by norm_num [k1], fun g => ?_, by norm_num, by norm_num⟩
  have := inverz_lin 2 (-6) (by norm_num) g
  simpa only [k1, sub_eq_add_neg, neg_neg] using this

/-- Korak 7 (graf inverzne): (5, 4) in (3, 0) ležita na grafu f, zrcalni točki (4, 5) in (0, 3) na grafu (x + 6)/2; premica
y = kx + n skozi (4, 5) in (0, 3) je natanko graf te funkcije.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#korak-graf
besedilo: »iz $(5, 4)$ nastane $(4, 5)$, iz ničle $(3, 0)$ pa $(0, 3)$. Skozi dobljeni točki narišeš premico; to je graf $f^{-1}$.« -/
theorem korak_graf : ((5:ℝ), (4:ℝ)) ∈ graf k1 univ ∧ ((3:ℝ), (0:ℝ)) ∈ graf k1 univ ∧
    ((4:ℝ), (5:ℝ)) ∈ graf (fun x => (x + 6) / 2) univ ∧ ((0:ℝ), (3:ℝ)) ∈ graf (fun x => (x + 6) / 2) univ ∧
    ZrcalnaYX (5, 4) (4, 5) ∧ ZrcalnaYX (3, 0) (0, 3) ∧
    ∀ k n : ℝ, (5 = k * 4 + n ∧ 3 = k * 0 + n) ↔ ∀ x, k * x + n = (x + 6) / 2 := by
  refine ⟨⟨mem_univ _, by norm_num [k1]⟩, ⟨mem_univ _, by norm_num [k1]⟩, ⟨mem_univ _, by norm_num⟩,
    ⟨mem_univ _, by norm_num⟩, (zrcalna_yx _ _).2 rfl, (zrcalna_yx _ _).2 rfl, fun k n => ⟨?_, fun h => ?_⟩⟩
  · rintro ⟨a, b⟩ x
    have hn : n = 3 := by linarith
    have hk : k = 1 / 2 := by linarith
    rw [hn, hk]; ring
  · constructor
    · rw [h 4]; norm_num
    · rw [h 0]; norm_num

/-- Korak za korakom: f(x) = 2x − 6; ničla 3 (f(3) = 6 − 6 = 0); f(1) = −4, f(2) = −2, f(5) = 4 (narašča);
f(−1) = −8 (ni ne soda ne liha); f⁻¹(x) = (x + 6)/2, f⁻¹(4) = 10/2 = 5; (5, 4) → (4, 5), (3, 0) → (0, 3);
grafa se sekata v (6, 6).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#korak
besedilo: »Iz $y = 2x - 6$ dobiš $x = \dfrac{y + 6}{2}$, torej $f^{-1}(x) = \dfrac{x + 6}{2}$.« -/
theorem korak :
    (∀ x : ℝ, 2 * x - 6 = 0 ↔ x = 3) ∧ (2:ℝ) * 3 - 6 = 0 ∧ (2:ℝ) * 1 - 6 = -4 ∧ (2:ℝ) * 2 - 6 = -2 ∧
    (2:ℝ) * 5 - 6 = 4 ∧ (2:ℝ) * (-1) - 6 = -8 ∧ StrictMono (fun x : ℝ => 2 * x - 6) ∧
    (∀ x y : ℝ, y = 2 * x - 6 ↔ x = (y + 6) / 2) ∧ ((4:ℝ) + 6) / 2 = 10 / 2 ∧ (10:ℝ) / 2 = 5 ∧
    ((0:ℝ) + 6) / 2 = 3 ∧ (2:ℝ) * 6 - 6 = 6 ∧ ((6:ℝ) + 6) / 2 = 6 := by
  refine ⟨fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, fun a b h => by simp only; linarith,
    fun x y => ⟨fun h => by rw [h]; ring, fun h => by rw [h]; ring⟩, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num⟩

/-! ## Preveri se -/

/-- Preveri se, 1: x + 1 ima f(−1) = 0 in f(1) = 2, ni ne soda ne liha.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri1-x1
besedilo: »ne soda ne liha, na primer $x + 1$: $f(-1) = 0$, $f(1) = 2$.« -/
theorem preveri1_x1 : (fun x : ℝ => x + 1) (-1) = 0 ∧ (fun x : ℝ => x + 1) 1 = 2 ∧
    ¬ Soda (fun x => x + 1) univ ∧ ¬ Liha (fun x => x + 1) univ :=
  ⟨by norm_num, by norm_num, ni_soda_liha 1 (by norm_num) (by norm_num)⟩

/-- Preveri se, 1: x³ − 4x ima ničle −2, 0, 2, zato ni injektivna (liha funkcija nima nujno inverzne).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri1
besedilo: »Liha $x^3 - 4x$ ima ničle $-2$, $0$ in $2$, zato ni injektivna in nima inverzne.« -/
theorem preveri1 : (∀ x : ℝ, x ^ 3 - 4 * x = 0 ↔ x = -2 ∨ x = 0 ∨ x = 2) ∧ (∀ x : ℝ, (-x) ^ 3 - 4 * (-x) = -(x ^ 3 - 4 * x)) ∧
    ¬ Injective (fun x : ℝ => x ^ 3 - 4 * x) := by
  refine ⟨fun x => ?_, fun x => by ring, primer2.2.2.2.2.2.2⟩
  have : x ^ 3 - 4 * x = (x - (-2)) * x * (x - 2) := by ring
  rw [this]
  constructor
  · intro h
    rcases mul_eq_zero.mp h with h | h
    · rcases mul_eq_zero.mp h with h | h
      · left; linarith
      · right; left; exact h
    · right; right; linarith
  · rintro (rfl | rfl | rfl) <;> norm_num

/-- Preveri se, 2: f(x) = 2x − 1. -/
def k2f (x : ℝ) : ℝ := 2 * x - 1

/-- Preveri se, 2: g(x) = x². -/
def k2g (x : ℝ) : ℝ := x ^ 2

/-- Preveri se, 2, napačna pot: f(g(3)) = f(9) = 17 ni (g ∘ f)(3).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri2-zamenjan
besedilo: »To je $f(g(3)) = f(9)$.« -/
theorem preveri2_zamenjan : k2f (k2g 3) = k2f 9 ∧ k2f 9 = 17 ∧ (17:ℝ) ≠ (k2g ∘ k2f) 3 := by
  refine ⟨by norm_num [k2g], by norm_num [k2f], by norm_num [k2f, k2g]⟩

/-- Preveri se, 2, napačna pot: g(3) · f(3) = 9 · 5 = 45 ni (g ∘ f)(3).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri2-produkt
besedilo: »To je produkt $g(3) \cdot f(3) = 9 \cdot 5$.« -/
theorem preveri2_produkt : k2g 3 * k2f 3 = 9 * 5 ∧ (9:ℝ) * 5 = 45 ∧ (45:ℝ) ≠ (k2g ∘ k2f) 3 := by
  refine ⟨by norm_num [k2f, k2g], by norm_num, by norm_num [k2f, k2g]⟩

/-- Preveri se, 2: f(x) = 2x − 1, g(x) = x²: (g ∘ f)(3) = g(5) = 25; f(g(3)) = f(9) = 17; g(3) · f(3) = 45.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri2
besedilo: »$f(3) = 5$, nato $g(5) = 25$.« -/
theorem preveri2 : ((fun x : ℝ => x ^ 2) ∘ (fun x : ℝ => 2 * x - 1)) 3 = 25 ∧
    ((fun x : ℝ => 2 * x - 1) ∘ (fun x : ℝ => x ^ 2)) 3 = 17 ∧ ((3:ℝ) ^ 2) * (2 * 3 - 1) = 45 := by
  simp; norm_num

/-- Preveri se, 3: 1/f(x) za f(x) = 3x + 6 pri x = 1 ne vrne 1 (dobimo 1/9); edina funkcija, ki iz f(x) vrne x, je (x − 6)/3,
1/(3x + 6) pa ni ta funkcija (pri x = 6 je 1/24, ne 0).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri3-obratna
besedilo: »Inverzna funkcija ni obratna vrednost. $\dfrac{1}{f(x)}$ ne vrne prvotnega $x$.« -/
theorem preveri3_obratna : (1:ℝ) / (3 * 1 + 6) ≠ 1 ∧ (¬ ∀ x : ℝ, 1 / (3 * x + 6) = x) ∧
    (∀ g : ℝ → ℝ, (∀ x, g (3 * x + 6) = x) ↔ ∀ x, g x = (x - 6) / 3) ∧ (fun x : ℝ => 1 / (3 * x + 6)) ≠ fun x => (x - 6) / 3 :=
  ⟨by norm_num, fun h => by have := h 1; norm_num at this, inverz_lin 3 6 (by norm_num),
    fun h => by have := congrFun h 6; norm_num at this⟩

/-- Preveri se, 3: korak (2) je pravilen: y = 3x + 6 ⇔ y − 6 = 3x ⇔ x = (y − 6)/3.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri3-korak2
besedilo: »Ko na desni prištejemo $6$, jo na drugi strani odštejemo. Korak (2) je pravilen.« -/
theorem preveri3_korak2 (x y : ℝ) : (y = 3 * x + 6 ↔ y - 6 = 3 * x) ∧ (y - 6 = 3 * x ↔ x = (y - 6) / 3) :=
  ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Preveri se, 3: inverz 3x + 6 je (x − 6)/3 = x/3 − 2 (ne x/3 − 6); f(1) = 9, f⁻¹(9) = 3 − 2 = 1.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri3
besedilo: »Deliti s $3$ moraš oba člena. Preizkus: $f(1) = 9$ in pravilna $f^{-1}(9) = 3 - 2 = 1$.« -/
theorem preveri3 (x : ℝ) : (∀ y : ℝ, y = 3 * x + 6 ↔ x = (y - 6) / 3) ∧ (x - 6) / 3 = x / 3 - 2 ∧
    (3:ℝ) * 1 + 6 = 9 ∧ (9:ℝ) / 3 - 2 = 1 ∧ (9:ℝ) / 3 - 6 ≠ 1 :=
  ⟨fun y => ⟨fun h => by rw [h]; ring, fun h => by rw [h]; ring⟩, by ring, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se, 4: x² za x < 0 pada (za x > 0 narašča), (−2)² = 2², zato na ℝ ni injektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri4-pada
besedilo: »Injektivnost mora veljati na celem $\mathbb{R}$, a $x^2$ za $x < 0$ pada: $(-2)^2 = 2^2$.« -/
theorem preveri4_pada : StrictAntiOn (fun x : ℝ => x ^ 2) (Iio 0) ∧ StrictMonoOn (fun x : ℝ => x ^ 2) (Ioi 0) ∧
    (-2:ℝ) ^ 2 = 2 ^ 2 ∧ ¬ InjOn (fun x : ℝ => x ^ 2) univ := by
  refine ⟨fun a ha b hb h => ?_, fun a ha b hb h => ?_, by norm_num, fun h => ?_⟩
  · simp only [mem_Iio] at *; nlinarith
  · simp only [mem_Ioi] at *; nlinarith
  · have := h (mem_univ (-2)) (mem_univ 2) (by norm_num); norm_num at this

/-- Preveri se, 4: pri sodi funkciji imata različna x in −x (x ≠ 0) isto vrednost, zato na ℝ ni injektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri4-soda
besedilo: »Soda funkcija ima $f(-x) = f(x)$, torej ravno dva različna $x$ z isto vrednostjo.« -/
theorem preveri4_soda (f : ℝ → ℝ) (h : ∀ x, f (-x) = f x) :
    (∀ x, x ≠ 0 → -x ≠ x ∧ f (-x) = f x) ∧ ¬ Injective f := by
  have k : ∀ x : ℝ, x ≠ 0 → -x ≠ x := fun x hx e => hx (by linarith)
  exact ⟨fun x hx => ⟨k x hx, h x⟩, fun i => k 1 one_ne_zero (i (h 1))⟩

/-- Pomožna trditev: x² ima pri −x isto vrednost.
pomozno -/
theorem kv_soda (x : ℝ) : (fun x : ℝ => x ^ 2) (-x) = (fun x : ℝ => x ^ 2) x := by simp
/-- Predpostavke trditve `preveri4_soda` se dajo izpolniti (x², x = 2). -/
example := (preveri4_soda (fun x => x ^ 2) kv_soda).1 2 (by norm_num)

/-- Preveri se, 4: x² ni injektivna ((−2)² = 2²), x³ je injektivna in ima inverz ∛x.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri4
besedilo: »$x^3$ narašča na vsem $\mathbb{R}$ in je injektivna; inverzna je $\sqrt[3]{x}$. Pri $x^2$ je $f(-2) = f(2) = 4$.« -/
theorem preveri4 : StrictMono (fun x : ℝ => x ^ 3) ∧ Bijective (fun x : ℝ => x ^ 3) ∧
    LeftInverse (koren 3) (fun x : ℝ => x ^ 3) ∧ Function.RightInverse (koren 3) (fun x : ℝ => x ^ 3) ∧
    ((-2:ℝ) ^ 2 = 4 ∧ (2:ℝ) ^ 2 = 4) ∧ ¬ Injective (fun x : ℝ => x ^ 2) :=
  ⟨Odd.strictMono_pow ⟨1, rfl⟩, kub_bijektivna, fun x => injektivnost.1 (koren_lih_pot ⟨1, rfl⟩ (x ^ 3)),
    fun y => koren_lih_pot ⟨1, rfl⟩ y, by norm_num, injektivnost.2⟩

/-- Ustno vprašanje 1 in Preveri se, 5: funkcija, ki na vsem D narašča ali na vsem D pada, je na D injektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri5
besedilo: »Funkcija, ki na vsem definicijskem območju narašča ali na vsem pada, je vedno injektivna.« -/
theorem preveri5 (T : ℝ → ℝ) (D : Set ℝ) (h : StrictMonoOn T D ∨ StrictAntiOn T D) : InjOn T D :=
  h.elim (fun m => m.injOn) fun m => m.injOn

/-- Pomožna trditev: 100 − t na [0, ∞) pada.
pomozno -/
theorem pada_100 : StrictAntiOn (fun t : ℝ => 100 - t) (Ici 0) := fun a _ b _ h => by simp only; linarith
/-- Predpostavke trditve `preveri5` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := preveri5 (fun t : ℝ => 100 - t) (Ici 0) (Or.inr pada_100)

/-- Preveri se, 6: x² + 1 ni injektivna (f(−1) = f(1) = 2) ne surjektivna (0 < 1 ni vrednost); |x| ni injektivna
(|−3| = |3|) ne surjektivna (−1); x³ + 1 je bijektivna (x = ∛(y − 1)); konstanta 5 ni injektivna ne surjektivna.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri6
besedilo: »$x^3 + 1$ narašča na vsem $\mathbb{R}$, zato je injektivna. Vsak $y$ je vrednost pri $x = \sqrt[3]{y - 1}$, zato je surjektivna.« -/
theorem preveri6 :
    (¬ Injective (fun x : ℝ => x ^ 2 + 1) ∧ ¬ Surjective (fun x : ℝ => x ^ 2 + 1)) ∧
    (¬ Injective (fun x : ℝ => |x|) ∧ ¬ Surjective (fun x : ℝ => |x|)) ∧ Bijective (fun x : ℝ => x ^ 3 + 1) ∧
    (¬ Injective (fun _ : ℝ => (5:ℝ)) ∧ ¬ Surjective (fun _ : ℝ => (5:ℝ))) ∧ StrictMono (fun x : ℝ => x ^ 3 + 1) ∧
    (∀ y : ℝ, koren 3 (y - 1) ^ 3 + 1 = y) := by
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, ⟨fun h => ?_, fun h => ?_⟩, ⟨?_, fun y => ⟨koren 3 (y - 1), ?_⟩⟩,
    ⟨fun h => ?_, fun h => ?_⟩, (Odd.strictMono_pow (⟨1, rfl⟩ : Odd 3)).add_const 1,
    fun y => by rw [koren_lih_pot (n := 3) ⟨1, rfl⟩]; ring⟩
  · have := @h (-1) 1 (by norm_num); norm_num at this
  · obtain ⟨x, hx⟩ := h 0; simp only at hx; nlinarith [sq_nonneg x]
  · have := @h (-3) 3 (by norm_num); norm_num at this
  · obtain ⟨x, hx⟩ := h (-1); simp only at hx; have := abs_nonneg x; linarith
  · intro a b hab; simp only at hab
    exact injektivnost.1 (by simp only; linarith)
  · simp only; rw [koren_lih_pot (n := 3) ⟨1, rfl⟩]; ring
  · have := @h 0 1 rfl; norm_num at this
  · obtain ⟨x, hx⟩ := h 0; norm_num at hx

/-- Preveri se, 6: x² + 1: f(−1) = f(1) = 2 (ni injektivna), vse vrednosti so ≥ 1 (ni surjektivna).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri6-a
besedilo: »Ni injektivna, ker je $f(-1) = f(1) = 2$, in ni surjektivna, ker vrednosti pod $1$ ne doseže.« -/
theorem preveri6_a : ((-1:ℝ) ^ 2 + 1 = 2 ∧ (1:ℝ) ^ 2 + 1 = 2) ∧ ¬ Injective (fun x : ℝ => x ^ 2 + 1) ∧
    (∀ y : ℝ, y < 1 → y ∉ Set.range (fun x : ℝ => x ^ 2 + 1)) ∧ ¬ Surjective (fun x : ℝ => x ^ 2 + 1) := by
  refine ⟨by norm_num, preveri6.1.1, ?_, preveri6.1.2⟩
  rintro y hy ⟨x, hx⟩; have := sq_nonneg x; simp only at hx; linarith
/-- Predpostavke trditve `preveri6_a` se dajo izpolniti. -/
example := preveri6_a.2.2.1 0 (by norm_num)

/-- Preveri se, 6: |−3| = |3| (|x| ni injektivna), negativnih vrednosti ne doseže (ni surjektivna).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri6-b
besedilo: »Ker je $|-3| = |3|$, ni injektivna; negativnih vrednosti ne doseže, zato ni surjektivna.« -/
theorem preveri6_b : |(-3:ℝ)| = |3| ∧ ¬ Injective (fun x : ℝ => |x|) ∧
    (∀ y : ℝ, y < 0 → y ∉ Set.range (fun x : ℝ => |x|)) ∧ ¬ Surjective (fun x : ℝ => |x|) := by
  refine ⟨abs_neg 3, preveri6.2.1.1, ?_, preveri6.2.1.2⟩
  rintro y hy ⟨x, hx⟩; have := abs_nonneg x; simp only at hx; linarith
/-- Predpostavke trditve `preveri6_b` se dajo izpolniti. -/
example := preveri6_b.2.2.1 (-1) (by norm_num)

/-- Preveri se, 6: konstanta 5 doseže le vrednost 5 (ni surjektivna), vsem x priredi isto vrednost (ni injektivna).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri6-c
besedilo: »Konstanta doseže le vrednost $5$, zato ni surjektivna; vsem $x$ priredi isto vrednost, zato ni injektivna.« -/
theorem preveri6_c : Set.range (fun _ : ℝ => (5:ℝ)) = {5} ∧ ¬ Surjective (fun _ : ℝ => (5:ℝ)) ∧
    (∀ a b : ℝ, (fun _ : ℝ => (5:ℝ)) a = (fun _ : ℝ => (5:ℝ)) b) ∧ ¬ Injective (fun _ : ℝ => (5:ℝ)) :=
  ⟨Set.range_const, preveri6.2.2.2.1.2, fun _ _ => rfl, preveri6.2.2.2.1.1⟩

/-- Preveri se, 7: v = √(2E_k/m) = √(200/8) = √25 = 5 m/s (pri m = 8, E_k = 100); 100 = 8v²/2 ⇔ v = ±5;
napačno: 25 je v², √(100/8) ≈ 3,54.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri7
besedilo: »$v = \sqrt{\dfrac{2E_k}{m}} = \sqrt{\dfrac{200}{8}} = \sqrt{25} = 5\,\mathrm{m/s}$« -/
theorem preveri7 (v : ℝ) : √(2 * 100 / 8 : ℝ) = √25 ∧ √(25:ℝ) = 5 ∧ ((100:ℝ) = 8 * v ^ 2 / 2 ↔ v = -5 ∨ v = 5) ∧
    (0 ≤ v → ((100:ℝ) = 8 * v ^ 2 / 2 ↔ v = 5)) ∧ 3.535 < √((100:ℝ) / 8) ∧ √((100:ℝ) / 8) < 3.545 := by
  have s25 : √(25:ℝ) = 5 := by rw [show (25:ℝ) = 5 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  have key : (100:ℝ) = 8 * v ^ 2 / 2 ↔ v = -5 ∨ v = 5 := by
    rw [show ((100:ℝ) = 8 * v ^ 2 / 2) ↔ v ^ 2 = 5 ^ 2 from ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
      sq_eq_sq_iff_eq_or_eq_neg]
    tauto
  refine ⟨by norm_num, s25, key, fun hv => ?_, (Real.lt_sqrt (by norm_num)).mpr (by norm_num),
    (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩
  rw [key]; constructor
  · rintro (h | h)
    · linarith
    · exact h
  · intro h; right; exact h
/-- Predpostavke trditve `preveri7` se dajo izpolniti (v = 5). -/
example := (preveri7 5).2.2.2.1 (by norm_num)

/-- Preveri se, 7, napačna pot: iz 100 = 8v²/2 je 25 kvadrat hitrosti v², ne v (v ≥ 0 je √25 = 5 ≠ 25).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri7-kvadrat
besedilo: »To je $v^2$. Na koncu moraš še koreniti.« -/
theorem preveri7_kvadrat (v : ℝ) (hv : 0 ≤ v) : (100 = 8 * v ^ 2 / 2 ↔ v ^ 2 = 25) ∧ (v ^ 2 = 25 ↔ v = 5) ∧
    (5:ℝ) ≠ 25 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩, by norm_num⟩
  nlinarith
/-- Predpostavke trditve `preveri7_kvadrat` se dajo izpolniti. -/
example := preveri7_kvadrat 5 (by norm_num)

/-- Preveri se, 7, napačna pot: √(E_k/m) = √(100/8) ≈ 3,54 ni pravilno; pravilno je v = √(2E_k/m) (iz E_k = mv²/2), tu 5.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri7-brez2
besedilo: »Pozabil si pomnožiti z $2$: $v = \sqrt{\dfrac{2E_k}{m}}$, ne $\sqrt{\dfrac{E_k}{m}}$.« -/
theorem preveri7_brez2 : (∀ E m v : ℝ, 0 < m → 0 < v → E = m * v ^ 2 / 2 → v = √(2 * E / m) ∧ v ≠ √(E / m)) ∧
    |√((100:ℝ) / 8) - 3.54| < 0.005 ∧ √((2:ℝ) * 100 / 8) = 5 ∧ √((100:ℝ) / 8) ≠ 5 := by
  obtain ⟨a, b, _, _, c, d⟩ := preveri7 5
  refine ⟨fun E m v hm hv h => ⟨(izrazanje_v E m v hm (by rw [h]; positivity) hv.le).1 h, fun k => ?_⟩, ?_,
    by rw [a, b], fun h => by rw [h] at d; norm_num at d⟩
  · have k2 : v ^ 2 = E / m := by rw [k]; exact Real.sq_sqrt (by rw [h]; positivity)
    rw [h, eq_div_iff hm.ne'] at k2
    have : 0 < m * v ^ 2 := by positivity
    linarith
  · rw [abs_lt]; constructor <;> linarith
/-- Predpostavke trditve `preveri7_brez2` se dajo izpolniti. -/
example := preveri7_brez2.1 100 8 5 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se, 8: αΔT = 1,2 · 10⁻⁵ · 50 = 0,0006, l₀ = l/(1 + αΔT) = 2,0012/1,0006 = 2 m; napačno
2,0012 − 0,0006 = 2,0006 in 2,0012/0,0006 ≈ 3335,33.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri8
besedilo: »$\alpha \Delta T = 1{,}2 \cdot 10^{-5} \cdot 50 = 0{,}0006$, zato $l_0 = \dfrac{l}{1 + \alpha \Delta T} = \dfrac{2{,}0012}{1{,}0006} = 2\,\mathrm{m}$.« -/
theorem preveri8 : (1.2:ℝ) * 10 ^ (-5:ℤ) * 50 = 0.0006 ∧ (2.0012:ℝ) / (1 + 0.0006) = 2 ∧
    (2.0012:ℝ) - 0.0006 = 2.0006 ∧ 3335.325 < (2.0012:ℝ) / 0.0006 ∧ (2.0012:ℝ) / 0.0006 < 3335.335 ∧
    ((2:ℝ) = 2.0012 / (1 + 1.2 * 10 ^ (-5:ℤ) * 50) ↔ (2.0012:ℝ) = 2 + 1.2 * 10 ^ (-5:ℤ) * 2 * 50) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  have h := (izrazanje_l0 2.0012 2 (1.2 * 10 ^ (-5:ℤ)) 50 (by norm_num)).2
  exact h.symm

/-- Preveri se, 8, napačna pot: l − αΔT = 2,0012 − 0,0006 = 2,0006 ni začetna dolžina 2; podaljšek je αl₀ΔT, zato je
l = l₀ + αl₀ΔT = l₀(1 + αΔT).
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri8-odstel
besedilo: »Od $l$ si odštel le $\alpha \Delta T$. Podaljšek je $\alpha l_0 \Delta T$, zato $l_0$ izpostavi: $l = l_0(1 + \alpha \Delta T)$.« -/
theorem preveri8_odstel : (∀ l l₀ α ΔT : ℝ, l = l₀ + α * l₀ * ΔT ↔ l = l₀ * (1 + α * ΔT)) ∧
    (2.0012:ℝ) - 1.2 * 10 ^ (-5:ℤ) * 50 = 2.0006 ∧
    (∀ l₀ : ℝ, 2.0012 = l₀ + 1.2 * 10 ^ (-5:ℤ) * l₀ * 50 ↔ l₀ = 2) ∧ (2.0006:ℝ) ≠ 2 := by
  refine ⟨fun l l₀ α ΔT => by rw [show l₀ + α * l₀ * ΔT = l₀ * (1 + α * ΔT) by ring], by norm_num, fun l₀ => ?_,
    by norm_num⟩
  rw [(izrazanje_l0 2.0012 l₀ (1.2 * 10 ^ (-5:ℤ)) 50 (by norm_num)).2]
  norm_num

/-- Preveri se, 8, napačna pot: l/(αΔT) = 2,0012/0,0006 ≈ 3335,33 ni začetna dolžina 2; l₀ + αl₀ΔT = l₀(1 + αΔT) in za
l₀ ≠ 0 ni l₀ · αΔT.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#preveri8-izgubil
besedilo: »Pri izpostavljanju si izgubil $1$: $l_0 + \alpha l_0 \Delta T = l_0(1 + \alpha \Delta T)$, ne $l_0 \cdot \alpha \Delta T$.« -/
theorem preveri8_izgubil : (∀ l₀ α ΔT : ℝ, l₀ + α * l₀ * ΔT = l₀ * (1 + α * ΔT)) ∧
    (∀ l₀ α ΔT : ℝ, l₀ ≠ 0 → l₀ + α * l₀ * ΔT ≠ l₀ * (α * ΔT)) ∧
    |(2.0012:ℝ) / (1.2 * 10 ^ (-5:ℤ) * 50) - 3335.33| < 0.005 ∧ (2.0012:ℝ) / (1.2 * 10 ^ (-5:ℤ) * 50) ≠ 2 := by
  refine ⟨fun _ _ _ => by ring, fun l₀ α ΔT h e => h (by linarith), ?_, by norm_num⟩
  rw [abs_lt]; constructor <;> norm_num
/-- Predpostavke trditve `preveri8_izgubil` se dajo izpolniti. -/
example := preveri8_izgubil.2.1 2 (12 / 1000000) 50 (by norm_num)

/-! ## RACUN -/

/-- Naloga 2 b): (g ∘ f)(x) = g(2x − 3) = (2x − 3)² + 1 = 4x² − 12x + 10. RACUN: 1/(1/R − 1/R₁) = R R₁/(R₁ − R) (R, R₁ ≠ 0, R ≠ R₁); (l/(1 + ad))(1 + ad) = l (1 + ad ≠ 0);
4x² − 12x + 10 = 10 ⇔ x ∈ {0, 3}; 2((x + 3)/2) − 3 = x.
trditev: MAT-SS-2/funkcije-in-njihove-lastnosti#racun
besedilo: »$(g \circ f)(x) = g(2x - 3) = (2x - 3)^2 + 1 = 4x^2 - 12x + 10$« -/
theorem racun (R R1 l a d x : ℝ) (hR : R ≠ 0) (hR1 : R1 ≠ 0) (hRR : R1 - R ≠ 0) (had : 1 + a * d ≠ 0) :
    1 / (1 / R - 1 / R1) = R * R1 / (R1 - R) ∧ (l / (1 + a * d)) * (1 + a * d) = l ∧
    (4 * x ^ 2 - 12 * x + 10 = 10 ↔ x = 0 ∨ x = 3) ∧ 2 * ((x + 3) / 2) - 3 = x ∧
    ((g2 ∘ f2) x = g2 (2 * x - 3) ∧ g2 (2 * x - 3) = (2 * x - 3) ^ 2 + 1 ∧
      (2 * x - 3) ^ 2 + 1 = 4 * x ^ 2 - 12 * x + 10) := by
  refine ⟨by field_simp, by field_simp, ?_, by ring, rfl, rfl, by ring⟩
  constructor
  · intro h
    have : 4 * x * (x - 3) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h1 | h1
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num
/-- Predpostavke trditve `racun` se dajo izpolniti. -/
example : (1:ℝ) ≠ 0 ∧ (2:ℝ) ≠ 0 ∧ (2:ℝ) - 1 ≠ 0 ∧ (1:ℝ) + 0 * 0 ≠ 0 := by norm_num
/-- Predpostavke trditve `racun` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1:ℝ) ≠ 0 ∧ (2:ℝ) ≠ 0 ∧ (2:ℝ) - 1 ≠ 0 ∧ (1:ℝ) + 0 * 0 ≠ 0 := by norm_num
  racun (hR := w.1) (hR1 := w.2.1) (hRR := w.2.2.1) (had := w.2.2.2)

end Evklid.Lekcije.MAT_SS_2.FunkcijeInNjihoveLastnosti
